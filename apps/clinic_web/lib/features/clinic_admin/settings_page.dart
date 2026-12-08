import 'package:app_core/app_core.dart';
import 'package:common_models/common_models.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../control_plane/data/control_plane_repository.dart';
import '../shared/async_body.dart';
import '../shared/ui_kit.dart';
import 'form_kit.dart';
import 'providers.dart';

const _zones = [
  'Asia/Kolkata',
  'Asia/Dubai',
  'Asia/Singapore',
  'Asia/Dhaka',
  'Asia/Colombo',
  'Asia/Kathmandu',
  'Europe/London',
  'America/New_York',
  'Australia/Sydney',
  'UTC',
];
const _languages = {
  'en': 'English',
  'hi': 'Hindi',
  'mr': 'Marathi',
  'ta': 'Tamil',
  'te': 'Telugu',
  'bn': 'Bengali',
  'gu': 'Gujarati',
  'kn': 'Kannada',
  'ml': 'Malayalam',
  'pa': 'Punjabi',
};

/// Name of a clinic language code in the user's language.
String _languageName(AppLocalizations t, String code) => switch (code) {
  'en' => t.languageNameEn,
  'hi' => t.languageNameHi,
  'mr' => t.languageNameMr,
  'ta' => t.languageNameTa,
  'te' => t.languageNameTe,
  'bn' => t.languageNameBn,
  'gu' => t.languageNameGu,
  'kn' => t.languageNameKn,
  'ml' => t.languageNameMl,
  'pa' => t.languageNamePa,
  _ => _languages[code] ?? code,
};

/// Regional settings, default durations, weekly operating hours, holidays and
/// special working days. The time zone is stored explicitly (no default).
class ClinicSettingsPage extends ConsumerStatefulWidget {
  const ClinicSettingsPage({super.key});

  @override
  ConsumerState<ClinicSettingsPage> createState() => _SettingsState();
}

class _SettingsState extends ConsumerState<ClinicSettingsPage> {
  final _form = GlobalKey<FormState>();
  final _f = FormFields(['appt', 'consult']);
  String? _zone;

  /// Set by the backend from the clinic's legal country; shown, never sent.
  String? _currency;
  String _language = 'en';
  bool _regRequired = true;
  Map<String, Object?> _weekly = {};
  List<Map<String, Object?>> _holidays = [];
  List<Map<String, Object?>> _special = [];
  Map<String, Object?>? _initialWeekly;
  bool _loaded = false;
  bool _saving = false;
  String? _error;
  String? _ok;

  /// One name field per holiday, keyed by its ISO date.
  final Map<String, TextEditingController> _holidayNames = {};

  TextEditingController _nameFor(Map<String, Object?> h) =>
      _holidayNames.putIfAbsent(
        '${h['date']}',
        () => TextEditingController(text: '${h['name'] ?? ''}'),
      );

  @override
  void dispose() {
    _f.dispose();
    for (final c in _holidayNames.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _fill(Json s) {
    _zone = s['timezone'] as String?;
    _currency = s['currency'] as String?;
    _language = (s['language'] as String?) ?? 'en';
    _regRequired = s['doctorRegistrationRequired'] != false;
    _f
      ..set('appt', s['appointmentDurationMinutes'])
      ..set('consult', s['consultationDurationMinutes']);
    _initialWeekly = (s['weeklyHours'] as Map?)?.cast<String, Object?>();
    _weekly = {...?_initialWeekly};
    _holidays = [
      for (final h
          in ((s['holidays'] as List?) ?? const [])
              .cast<Map<String, Object?>>())
        {...h},
    ]..sort((a, b) => '${a['date']}'.compareTo('${b['date']}'));
    _special = [
      for (final h
          in ((s['specialDays'] as List?) ?? const [])
              .cast<Map<String, Object?>>())
        {...h},
    ];
    _loaded = true;
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    if (_zone == null) {
      setState(() => _error = context.l10n.settingsTimeZoneRequired);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
      _ok = null;
    });
    try {
      await ref.read(controlPlaneRepositoryProvider).sendMap(
        'PATCH',
        '/clinics/current/settings',
        {
          'timezone': _zone,
          // No currency: it follows the clinic's country on the backend.
          'language': _language,
          'appointmentDurationMinutes': int.parse(_f.text('appt')),
          'consultationDurationMinutes': int.parse(_f.text('consult')),
          'doctorRegistrationRequired': _regRequired,
          'weeklyHours': _weekly,
          'holidays': [
            for (final h in _holidays)
              {
                'date': h['date'],
                if (_nameFor(h).text.trim().isNotEmpty)
                  'name': _nameFor(h).text.trim(),
              },
          ],
          'specialDays': _special,
        },
      );
      ref.invalidate(clinicSettingsProvider);
      if (mounted) {
        setState(() {
          _saving = false;
          _ok = context.l10n.settingsSaved;
        });
      }
    } on ApiFailure catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = failureText(e, context.l10n);
        });
      }
    }
  }

  Future<void> _addDate({required bool special}) async {
    final d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (d == null) return;
    final date = fmtDate(d);
    setState(() {
      if (special) {
        _special = [
          ..._special,
          {
            'date': date,
            'open': true,
            'from': '10:00',
            'to': '13:00',
            'breaks': <Object?>[],
          },
        ];
      } else {
        if (_holidays.any((h) => h['date'] == date)) return;
        _holidays = [
          ..._holidays,
          {'date': date, 'name': ''},
        ]..sort((a, b) => '${a['date']}'.compareTo('${b['date']}'));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = can(ref, ClinicPermission.clinicSettingsManage);
    if (!_loaded) {
      return AsyncBody(
        value: ref.watch(clinicSettingsProvider),
        onRetry: () => ref.invalidate(clinicSettingsProvider),
        builder: (s) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_loaded) setState(() => _fill(s));
          });
          return const EcLoadingIndicator();
        },
      );
    }
    final t = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(EcSpacing.lg),
      children: [
        PageHeader(
          title: t.navClinicSettings,
          subtitle: canEdit ? t.settingsSubtitleEdit : t.settingsSubtitleView,
        ),
        if (_zone == null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: EcInlineMessage(
              tone: EcStatusTone.warning,
              message: t.settingsChooseTimeZone,
            ),
          ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: EcInlineMessage(message: _error!),
          ),
        if (_ok != null)
          Padding(
            padding: const EdgeInsets.only(bottom: EcSpacing.lg),
            child: EcInlineMessage(message: _ok!, tone: EcStatusTone.success),
          ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Section(
                title: t.settingsRegional,
                child: Wrap(
                  spacing: EcSpacing.lg,
                  runSpacing: EcSpacing.lg,
                  children: [
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: t.branchTimeZone,
                        items: [
                          ..._zones,
                          if (_zone != null && !_zones.contains(_zone)) _zone!,
                        ],
                        value: _zone,
                        onChanged: canEdit
                            ? (v) => setState(() => _zone = v)
                            : null,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      // Read-only value, not a disabled field: a disabled
                      // field with a label hides its hint and looks empty.
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: t.settingsCurrency,
                          helperText: t.settingsCurrencyHelp,
                        ),
                        child: Text(
                          _currency == null
                              ? '—'
                              : '$_currency (${RegionalDisplay.currencyLabel(_currency)})',
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: EcDropdown<String>(
                        label: t.language,
                        items: _languages.keys.toList(),
                        value: _language,
                        itemLabel: (k) => _languageName(t, k),
                        onChanged: canEdit
                            ? (v) => setState(() => _language = v ?? _language)
                            : null,
                      ),
                    ),
                    TextRow(
                      label: t.settingsDefaultAppointment,
                      controller: _f['appt'],
                      enabled: canEdit,
                      validator: (v) => wholeNumber(v, max: 240, t: t),
                      width: 220,
                      maxLength: 3,
                    ),
                    TextRow(
                      label: t.settingsDefaultConsultation,
                      controller: _f['consult'],
                      enabled: canEdit,
                      validator: (v) => wholeNumber(v, max: 240, t: t),
                      width: 220,
                      maxLength: 3,
                    ),
                  ],
                ),
              ),
              Section(
                title: t.settingsDoctorPolicy,
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(t.settingsRequireRegistration),
                  value: _regRequired,
                  onChanged: canEdit
                      ? (v) => setState(() => _regRequired = v)
                      : null,
                ),
              ),
              Section(
                title: t.settingsWeeklyHours,
                child: WeeklyHoursEditor(
                  initial: _initialWeekly,
                  enabled: canEdit,
                  onChanged: (w) => _weekly = w,
                ),
              ),
              Section(
                title: t.settingsHolidays,
                trailing: canEdit
                    ? TextButton.icon(
                        onPressed: () => _addDate(special: false),
                        icon: const Icon(Icons.add),
                        label: Text(t.settingsAddHoliday),
                      )
                    : null,
                child: _holidays.isEmpty
                    ? Text(t.settingsNoHolidays)
                    : Column(
                        children: [
                          for (final h in _holidays)
                            Padding(
                              key: ValueKey('holiday-${h['date']}'),
                              padding: const EdgeInsets.symmetric(
                                vertical: EcSpacing.xs,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 200,
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        top: EcSpacing.md,
                                      ),
                                      child: Text(
                                        canEdit
                                            ? _readableDate(h['date'])
                                            : _holidayLabel(h),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: EcTypography.bodyStrong,
                                      ),
                                    ),
                                  ),
                                  if (canEdit)
                                    Flexible(
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 360,
                                        ),
                                        child: EcTextField(
                                          label: t.settingsHolidayName,
                                          hint: t.settingsHolidayNameHint,
                                          controller: _nameFor(h),
                                          maxLength: 80,
                                        ),
                                      ),
                                    ),
                                  if (canEdit)
                                    IconButton(
                                      tooltip: t.settingsRemoveHoliday,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => setState(() {
                                        final c = _holidayNames.remove(
                                          '${h['date']}',
                                        );
                                        // Still attached this frame.
                                        WidgetsBinding.instance
                                            .addPostFrameCallback(
                                              (_) => c?.dispose(),
                                            );
                                        _holidays = _holidays
                                            .where(
                                              (x) => x['date'] != h['date'],
                                            )
                                            .toList();
                                      }),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
              ),
              Section(
                title: t.settingsSpecialDays,
                trailing: canEdit
                    ? TextButton.icon(
                        onPressed: () => _addDate(special: true),
                        icon: const Icon(Icons.add),
                        label: Text(t.settingsAddDay),
                      )
                    : null,
                child: _special.isEmpty
                    ? Text(t.settingsNoSpecialDays)
                    : Column(
                        children: [
                          for (final h in _special)
                            ListTile(
                              dense: true,
                              title: Text(_readableDate(h['date'])),
                              subtitle: Text(
                                RegionalDisplay.clockRange(h['from'], h['to']),
                              ),
                              trailing: canEdit
                                  ? IconButton(
                                      tooltip: t.settingsRemoveSpecialDay,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => setState(
                                        () => _special = _special
                                            .where(
                                              (x) => x['date'] != h['date'],
                                            )
                                            .toList(),
                                      ),
                                    )
                                  : null,
                            ),
                        ],
                      ),
              ),
              if (canEdit)
                SizedBox(
                  width: 220,
                  child: EcPrimaryButton(
                    label: t.settingsSave,
                    isLoading: _saving,
                    onPressed: _save,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// `2027-01-26` → `Tue, 26 Jan 2027` in the clinic's locale. A calendar
/// date: never shifted by a time zone.
String _readableDate(Object? iso) => RegionalDisplay.calendarDate(iso);

/// `Tue, 26 Jan 2027 · Republic Day` (the name only when there is one).
String _holidayLabel(Map<String, Object?> h) {
  final name = '${h['name'] ?? ''}'.trim();
  final date = _readableDate(h['date']);
  return name.isEmpty ? date : '$date · $name';
}
