// Generates the EazyClinic role avatars (custom SVG illustrations).
//
// Usage (from packages/design_system):
//   dart run tool/generate_role_avatars.dart
//
// Writes `<role>_<variant>.svg` into the repo-level source folder
// `assets/illustrations/avatars/` and the package copy
// `packages/design_system/assets/avatars/` (Flutter packages can only bundle
// their own files). Variants: `male`, `female` (a person in the role's
// working attire) and `neutral` (the role's emblem, used when gender is
// `other`, `undisclosed` or not recorded). `generic.svg` is the fallback for
// an unknown role.
//
// Every avatar is a 128x128 circle. Only plain shapes are used (path, circle,
// ellipse, rect, clipPath) so the files render identically in flutter_svg,
// browsers and design tools.
import 'dart:io';
import 'dart:math' as math;

// ---------------------------------------------------------------- palette

const navy = '#103B64';
const navyLight = '#1D4F82';
const red = '#E92335';
const redDark = '#C21B2B';
const blue = '#087FAF';
const blueLight = '#5DB6DA';
const coatLine = '#D3DAE3';
const white = '#FFFFFF';
const ink = '#1F2937';
const steel = '#94A3B8';
const steelDark = '#475569';
const gold = '#F2C14E';
const goldDark = '#B7861F';
const purple = '#6D5BD0';
const purpleLight = '#8B5CF6';
const green = '#16A34A';
const hairDark = '#2A1E1C';
const hairSoft = '#3B2A26';
const hairGrey = '#9CA3AF';

class Tone {
  const Tone(this.skin, this.shade, this.lips);
  final String skin;
  final String shade;
  final String lips;
}

// Warm skin tones common in the initial market (India); varied across roles.
const toneLight = Tone('#E5B38E', '#C9906B', '#B4584B');
const toneMid = Tone('#CB9169', '#AE7450', '#9E4A3E');
const toneDeep = Tone('#A86F4A', '#8A5636', '#7E3A31');

// ------------------------------------------------------------- primitives

String path(
  String d, {
  String? fill,
  String? stroke,
  double? width,
  double? opacity,
  String? transform,
}) {
  final a = StringBuffer('<path d="$d"');
  a.write(' fill="${fill ?? 'none'}"');
  if (stroke != null) {
    a.write(
      ' stroke="$stroke" stroke-width="${width ?? 1}" '
      'stroke-linecap="round" stroke-linejoin="round"',
    );
  }
  if (opacity != null) a.write(' opacity="$opacity"');
  if (transform != null) a.write(' transform="$transform"');
  a.write('/>');
  return '$a';
}

String circle(
  double cx,
  double cy,
  double r, {
  String? fill,
  String? stroke,
  double? width,
  double? opacity,
}) {
  final a = StringBuffer('<circle cx="$cx" cy="$cy" r="$r"');
  a.write(' fill="${fill ?? 'none'}"');
  if (stroke != null) a.write(' stroke="$stroke" stroke-width="${width ?? 1}"');
  if (opacity != null) a.write(' opacity="$opacity"');
  a.write('/>');
  return '$a';
}

String rect(
  double x,
  double y,
  double w,
  double h, {
  double rx = 0,
  String? fill,
  String? stroke,
  double? width,
  double? fillOpacity,
}) {
  final a = StringBuffer('<rect x="$x" y="$y" width="$w" height="$h" rx="$rx"');
  a.write(' fill="${fill ?? 'none'}"');
  if (fillOpacity != null) a.write(' fill-opacity="$fillOpacity"');
  if (stroke != null) {
    a.write(' stroke="$stroke" stroke-width="${width ?? 1}"');
  }
  a.write('/>');
  return '$a';
}

String svg(String id, String bg, List<String> layers) {
  return '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
<defs><clipPath id="clip-$id"><circle cx="64" cy="64" r="64"/></clipPath></defs>
<g clip-path="url(#clip-$id)">
${circle(64, 64, 64, fill: bg)}
${circle(40, 30, 46, fill: white, opacity: 0.28)}
${layers.join('\n')}
</g>
</svg>
''';
}

// ------------------------------------------------------------ body parts

const _shoulders =
    'M14 128 C16 104 32 92 52 89 L76 89 C96 92 112 104 114 128 Z';

String body(String fill, {String? stroke}) =>
    path(_shoulders, fill: fill, stroke: stroke, width: 1.2);

List<String> neck(Tone t) => [
  path('M55 66 H73 L74.5 92 H53.5 Z', fill: t.skin),
  path(
    'M55 73 C60 79 68 79 73 73 L73.6 82 C68 86 60 86 54.4 82 Z',
    fill: t.shade,
  ),
];

List<String> ears(Tone t) => [
  circle(45, 57, 5, fill: t.skin),
  circle(83, 57, 5, fill: t.skin),
  circle(45, 57.5, 2.2, fill: t.shade),
  circle(83, 57.5, 2.2, fill: t.shade),
];

String head(Tone t) =>
    '<ellipse cx="64" cy="54" rx="19" ry="22" fill="${t.skin}"/>';

List<String> face(Tone t, {required bool female, String brow = hairDark}) => [
  path('M53.5 49.6 Q57 47.4 60.6 49', stroke: brow, width: 1.8),
  path('M67.4 49 Q71 47.4 74.5 49.6', stroke: brow, width: 1.8),
  '<ellipse cx="57" cy="55.5" rx="2" ry="2.4" fill="$ink"/>',
  '<ellipse cx="71" cy="55.5" rx="2" ry="2.4" fill="$ink"/>',
  circle(57.7, 54.6, 0.65, fill: white),
  circle(71.7, 54.6, 0.65, fill: white),
  if (female) ...[
    path('M55.2 54 L53.6 52.8', stroke: ink, width: 1),
    path('M72.8 54 L74.4 52.8', stroke: ink, width: 1),
  ],
  path('M64 57.5 Q62.2 62 64.7 62.7', stroke: t.shade, width: 1.6),
  circle(53.5, 63, 3.2, fill: '#F08C7A', opacity: 0.28),
  circle(74.5, 63, 3.2, fill: '#F08C7A', opacity: 0.28),
  if (female)
    path('M59 66.2 Q64 71.6 69 66.2 Q64 67.9 59 66.2 Z', fill: t.lips)
  else
    path('M59.5 66.6 Q64 70.6 68.5 66.6', stroke: t.lips, width: 2),
];

// Hair ----------------------------------------------------------------------

String maleHair(String color) => path(
  'M45 56 C42.5 38 51 27.5 64.5 27.5 C78 27.5 86 37 83 56 '
  'C82 49 80.5 45 77.5 42.5 C71 45.5 58 45 50 41.5 '
  'C47.5 45 46.5 50 46.5 56 Z',
  fill: color,
);

String maleHairWavy(String color) => path(
  'M44.5 56 C41 36 50 24 63 24.5 C70 22 80 25 84 33 C87 40 85 48 83 56 '
  'C82 49 80 45 78 43 C70 46 57 45.5 50 41 C47.5 45 46.5 50 46 56 Z',
  fill: color,
);

String sidePart() =>
    path('M57 29.5 C55.5 33.5 54.6 37.5 54 42', stroke: '#4A3833', width: 1.2);

List<String> greyTemples() => [
  path('M45 56 C44.5 51 45 47 46.5 45 L47.4 56 Z', fill: hairGrey),
  path('M83 56 C83.5 51 83 47 81.5 45 L80.6 56 Z', fill: hairGrey),
];

String longHairBack(String color) => path(
  'M40 54 C39 33 50 24 64 24 C78 24 89 33 88 54 L91 100 '
  'C80 106 48 106 37 100 Z',
  fill: color,
);

String bobHairBack(String color) => path(
  'M40 54 C39 33 50 24 64 24 C78 24 89 33 88 54 L89.5 80 '
  'C83 84 45 84 38.5 80 Z',
  fill: color,
);

String femaleFringe(String color) => path(
  'M64 26 C49 26 40.5 36 40.5 53 L40.5 80 C43 82 46.5 82 48 79 '
  'L47.2 54 C53 50 63 45 69.5 37.5 C73 43 78.5 48 81 52 L80.5 79 '
  'C82 82 85.5 82 87.5 80 L87.5 53 C87.5 36 79 26 64 26 Z',
  fill: color,
);

/// Front hair for tied-back styles (bun, under a cap): side locks stop at
/// the cheek so the ears stay visible.
String femaleFringeTied(String color) => path(
  'M64 27 C49 27 41.5 37 42 54 L43.5 61 L47 60.5 L47.2 54 '
  'C53 50 63 45 69.5 37.5 C73 43 78.5 48 81 52 L81 60.5 L84.5 61 '
  'L86 54 C86.5 37 79 27 64 27 Z',
  fill: color,
);

String bun(String color) => circle(64, 25, 9.5, fill: color);

List<String> earrings() => [
  circle(45, 63.5, 1.7, fill: gold),
  circle(83, 63.5, 1.7, fill: gold),
];

String moustache(String color) => path(
  'M58 64.6 C61 62.4 63 63.4 64 64.5 C65 63.4 67 62.4 70 64.6 '
  'C67 66.6 61 66.6 58 64.6 Z',
  fill: color,
);

String beard(String color) => path(
  'M45.6 58 C46 76 55 80.5 64 80.5 C73 80.5 82 76 82.4 58 '
  'C80.5 68 75.5 71.5 70 71 C67 69.5 61 69.5 58 71 C52.5 71.5 47.5 68 45.6 58 Z',
  fill: color,
);

// Shared garment pieces ------------------------------------------------------

/// Open white coat over a coloured shirt (doctor, pharmacist).
List<String> whiteCoat(String shirt, String collar, String collarLine) => [
  body(shirt),
  path(
    'M14 128 C16 104 32 92 52 89 L54 89 L63 116 L59 128 Z',
    fill: white,
    stroke: coatLine,
    width: 1.2,
  ),
  path(
    'M114 128 C112 104 96 92 76 89 L74 89 L65 116 L69 128 Z',
    fill: white,
    stroke: coatLine,
    width: 1.2,
  ),
  path('M54 89 L58.5 101 L55.5 104.5 L62 114', stroke: coatLine, width: 1.3),
  path('M74 89 L69.5 101 L72.5 104.5 L66 114', stroke: coatLine, width: 1.3),
  path(
    'M55 88.5 L64 96 L59.5 100 Z',
    fill: collar,
    stroke: collarLine,
    width: 0.8,
  ),
  path(
    'M73 88.5 L64 96 L68.5 100 Z',
    fill: collar,
    stroke: collarLine,
    width: 0.8,
  ),
];

/// Blazer with a white shirt and notched lapels (reception, admin, owner).
List<String> blazer(String cloth, String lapel) => [
  body(cloth),
  path('M53 89 L75 89 L64 110 Z', fill: white),
  path('M53 89 L64 110 L57 107 L52.5 100 L55.5 97 Z', fill: lapel),
  path('M75 89 L64 110 L71 107 L75.5 100 L72.5 97 Z', fill: lapel),
];

String tie(String color, {double end = 117.5}) => path(
  'M61.8 96.5 H66.2 L65.6 99.5 L67.6 ${end - 4.5} L64 $end '
  'L60.4 ${end - 4.5} L62.4 99.5 Z',
  fill: color,
);

String shirtCollar() => [
  path(
    'M56 88.8 L64 95 L59.5 98.5 Z',
    fill: white,
    stroke: coatLine,
    width: 0.8,
  ),
  path(
    'M72 88.8 L64 95 L68.5 98.5 Z',
    fill: white,
    stroke: coatLine,
    width: 0.8,
  ),
].join('\n');

// ---------------------------------------------------------------- persons

class Person {
  Person({
    required this.tone,
    required this.female,
    required this.behind,
    required this.outfit,
    required this.hair,
    this.overFace = const [],
    this.brow = hairDark,
    this.showEars = true,
  });

  final Tone tone;
  final bool female;

  /// Drawn before the neck and body (long hair, bun).
  final List<String> behind;
  final List<String> outfit;

  /// Front hair, drawn after the face.
  final List<String> hair;

  /// Caps, headsets, glasses, goggles: drawn last.
  final List<String> overFace;
  final String brow;
  final bool showEars;

  List<String> layers() => [
    ...behind,
    ...neck(tone),
    ...outfit,
    if (showEars) ...ears(tone),
    head(tone),
    ...face(tone, female: female, brow: brow),
    ...hair,
    ...overFace,
  ];
}

// Role accessories -------------------------------------------------------

List<String> stethoscope() => [
  path('M54.5 90 C47 99 47.5 109 55 113', stroke: '#1F3A5F', width: 2.6),
  circle(55.4, 113.2, 1.9, fill: steel),
  path('M73.5 90 C80 100 79 108 75.5 112', stroke: '#1F3A5F', width: 2.6),
  circle(75, 116, 4.3, fill: '#CBD5E1', stroke: steelDark, width: 1.4),
  circle(75, 116, 1.8, fill: steel),
];

List<String> coatPocketWithPens() => [
  rect(80, 106, 14, 11, rx: 1, stroke: coatLine, width: 1.2, fill: white),
  rect(83, 101, 2.4, 9, rx: 1.2, fill: blue),
  rect(86.8, 102, 2.4, 8, rx: 1.2, fill: red),
  rect(80, 106, 14, 11, rx: 1, stroke: coatLine, width: 1.2, fill: white),
];

List<String> nameBadge({String stripe = red}) => [
  rect(35, 104, 13, 8, rx: 1.5, fill: white, stroke: coatLine, width: 1),
  rect(35, 104, 13, 2.6, rx: 1, fill: stripe),
  path('M37.5 109 H45.5', stroke: steel, width: 1),
];

List<String> headset() => [
  path('M43 54 C41 27 87 27 85 54', stroke: '#263241', width: 3.2),
  rect(39.5, 50, 8, 13, rx: 3.5, fill: '#263241'),
  rect(80.5, 50, 8, 13, rx: 3.5, fill: '#263241'),
  path('M45 62 C46 70 51 72.5 56 72', stroke: '#263241', width: 2),
  '<ellipse cx="57.6" cy="72" rx="2.6" ry="2.2" fill="$red"/>',
];

List<String> glasses() => [
  rect(
    50.5,
    50.5,
    12,
    10,
    rx: 3.5,
    fill: white,
    fillOpacity: 0.18,
    stroke: ink,
    width: 1.7,
  ),
  rect(
    65.5,
    50.5,
    12,
    10,
    rx: 3.5,
    fill: white,
    fillOpacity: 0.18,
    stroke: ink,
    width: 1.7,
  ),
  path('M62.5 54.5 Q64 53 65.5 54.5', stroke: ink, width: 1.5),
  path('M50.5 54 L46 53', stroke: ink, width: 1.5),
  path('M77.5 54 L82 53', stroke: ink, width: 1.5),
];

List<String> goggles() => [
  path('M46.5 55.5 H42', stroke: purple, width: 2.6),
  path('M81.5 55.5 H86', stroke: purple, width: 2.6),
  rect(
    46.5,
    48.5,
    35,
    14,
    rx: 6.5,
    fill: '#A8DCF2',
    fillOpacity: 0.45,
    stroke: purple,
    width: 2,
  ),
  path('M50 51.5 L54 51.5', stroke: white, width: 1.4),
];

List<String> rupeeCoin(double cx, double cy, double r, double s) {
  // ₹ drawn as strokes (no fonts in the SVG), [s] = stroke width.
  String p(double x, double y) =>
      '${(cx + x * r).toStringAsFixed(2)} ${(cy + y * r).toStringAsFixed(2)}';
  return [
    circle(cx, cy, r, fill: gold, stroke: goldDark, width: s * 0.8),
    path(
      'M${p(-0.45, -0.52)} H${(cx + 0.45 * r).toStringAsFixed(2)} '
      'M${p(-0.45, -0.18)} H${(cx + 0.45 * r).toStringAsFixed(2)} '
      'M${p(-0.36, -0.52)} C${p(0.32, -0.52)} ${p(0.32, 0.22)} ${p(-0.36, 0.22)} '
      'L${p(0.32, 0.6)}',
      stroke: '#7A5A12',
      width: s,
    ),
  ];
}

List<String> nurseCap() => [
  path(
    'M47 36 L49.5 25.5 C58 22.5 70 22.5 78.5 25.5 L81 36 C72 33 56 33 47 36 Z',
    fill: white,
    stroke: '#D1D5DB',
    width: 1.2,
  ),
  rect(62.8, 25.4, 2.4, 7, rx: 0.4, fill: red),
  rect(60.5, 27.7, 7, 2.4, rx: 0.4, fill: red),
];

List<String> fobWatch() => [
  path('M42 96 V100.5', stroke: white, width: 1.5),
  circle(42, 105, 4.5, fill: white, stroke: '#CBD5E1', width: 1.2),
  path('M42 105 V102.6 M42 105 H44', stroke: steelDark, width: 1),
];

List<String> redCrossPocket() => [
  rect(79.5, 104, 15, 13, rx: 1.5, fill: '#0A6F99'),
  rect(82, 106.5, 10, 8, rx: 1.5, fill: white),
  rect(86.1, 107.4, 1.8, 6.2, rx: 0.3, fill: red),
  rect(83.9, 109.6, 6.2, 1.8, rx: 0.3, fill: red),
];

List<String> scrubs(Tone t) => [
  body(blue),
  path('M54.5 89 L73.5 89 L64 103 Z', fill: t.skin),
  path('M53.5 89 L64 104.5 L74.5 89', stroke: blueLight, width: 2.4),
];

List<String> labCoat() => [
  body(white, stroke: coatLine),
  path(
    'M51 88 C57 93 71 93 77 88 L78.5 93.5 C71 99 57 99 49.5 93.5 Z',
    fill: purple,
  ),
  path('M64 97 C67 105 70 114 74 128', stroke: coatLine, width: 1.3),
  circle(66.6, 105, 1.3, fill: '#B8B2E8'),
  circle(69.3, 114, 1.3, fill: '#B8B2E8'),
  circle(71.8, 122, 1.3, fill: '#B8B2E8'),
  rect(34, 96, 3.6, 15, rx: 1.8, fill: white, stroke: steel, width: 1),
  rect(34, 103, 3.6, 8, rx: 1.8, fill: purpleLight),
  rect(39, 98, 3.6, 13, rx: 1.8, fill: white, stroke: steel, width: 1),
  rect(39, 104, 3.6, 7, rx: 1.8, fill: red),
  rect(31, 106, 14, 11, rx: 1, fill: white, stroke: coatLine, width: 1.2),
];

List<String> greenCrossBadge() => [
  rect(35, 102, 12, 12, rx: 3, fill: green),
  rect(39.6, 104.5, 2.8, 7, rx: 0.5, fill: white),
  rect(37.5, 106.6, 7, 2.8, rx: 0.5, fill: white),
];

List<String> capsulePocket() => [
  '<g transform="rotate(-35 87 104)">'
      '${rect(82, 101.5, 10, 5, rx: 2.5, fill: white, stroke: steel, width: 0.8)}'
      '${path('M87 101.5 H84.5 A2.5 2.5 0 0 0 84.5 106.5 H87 Z', fill: red)}'
      '</g>',
  rect(80, 106, 14, 11, rx: 1, fill: white, stroke: coatLine, width: 1.2),
];

List<String> lanyardBadge() => [
  path('M56.5 90 L61.6 108', stroke: blue, width: 2.2),
  path('M71.5 90 L66.4 108', stroke: blue, width: 2.2),
  rect(62.5, 106, 3, 3, fill: steel),
  rect(57.5, 108.5, 13, 16, rx: 2, fill: white, stroke: '#CBD5E1', width: 1),
  rect(60.5, 111, 7, 6.5, rx: 1, fill: navy),
  circle(64, 113.4, 1.6, fill: white),
  path('M61.5 117.5 C61.5 115.5 66.5 115.5 66.5 117.5', fill: white),
  path('M60 120.5 H68 M61.5 122.6 H66.5', stroke: hairGrey, width: 1),
];

List<String> pearlNecklace() => [
  for (final (x, y) in const [
    (56.5, 92.0),
    (59.0, 94.8),
    (61.5, 96.4),
    (64.0, 97.0),
    (66.5, 96.4),
    (69.0, 94.8),
    (71.5, 92.0),
  ])
    circle(x, y, 1.35, fill: '#F8FAFC', stroke: '#CBD5E1', width: 0.5),
];

String starBrooch(double cx, double cy, double r) {
  final pts = <String>[];
  for (var i = 0; i < 10; i++) {
    final a = -math.pi / 2 + i * math.pi / 5;
    final rr = i.isEven ? r : r * 0.45;
    pts.add(
      '${(cx + rr * math.cos(a)).toStringAsFixed(2)} '
      '${(cy + rr * math.sin(a)).toStringAsFixed(2)}',
    );
  }
  return path('M${pts.join(' L')} Z', fill: gold, stroke: goldDark, width: 0.6);
}

// ------------------------------------------------------------------ roles

class RoleArt {
  const RoleArt(this.id, this.bg, this.male, this.female, this.emblem);
  final String id;
  final String bg;
  final Person Function() male;
  final Person Function() female;
  final List<String> Function() emblem;
}

final roles = <RoleArt>[
  RoleArt(
    'doctor',
    '#DCEEF7',
    () => Person(
      tone: toneMid,
      female: false,
      behind: const [],
      outfit: [
        ...whiteCoat('#CFE6F3', '#EAF4FA', '#B9D7E8'),
        tie(navy),
        ...coatPocketWithPens(),
        ...nameBadge(),
        ...stethoscope(),
      ],
      hair: [maleHair(hairDark), sidePart()],
    ),
    () => Person(
      tone: toneLight,
      female: true,
      showEars: false,
      behind: [longHairBack(hairDark)],
      outfit: [
        ...whiteCoat('#CFE6F3', '#EAF4FA', '#B9D7E8'),
        ...coatPocketWithPens(),
        ...nameBadge(),
        ...stethoscope(),
      ],
      hair: [femaleFringe(hairDark)],
    ),
    () => [
      path(
        'M48 40 V58 C48 70 56 76 64 76 C72 76 80 70 80 58 V40',
        stroke: navy,
        width: 5,
      ),
      circle(48, 38, 3.6, fill: navy),
      circle(80, 38, 3.6, fill: navy),
      path('M64 76 V84 C64 93 73 96 79 92', stroke: navy, width: 5),
      circle(84, 88, 7.5, fill: blue, stroke: navy, width: 3),
      circle(84, 88, 2.6, fill: white),
    ],
  ),
  RoleArt(
    'nurse',
    '#DDF3EF',
    () => Person(
      tone: toneDeep,
      female: false,
      behind: const [],
      outfit: [...scrubs(toneDeep), ...fobWatch(), ...redCrossPocket()],
      hair: [maleHairWavy(hairDark)],
    ),
    () => Person(
      tone: toneMid,
      female: true,
      behind: [bun(hairDark)],
      outfit: [...scrubs(toneMid), ...fobWatch(), ...redCrossPocket()],
      hair: [femaleFringeTied(hairDark), ...earrings()],
      overFace: nurseCap(),
    ),
    () => [
      path(
        'M36 76 L42 46 C56 40 72 40 86 46 L92 76 C74 70 54 70 36 76 Z',
        fill: white,
        stroke: blue,
        width: 4,
      ),
      rect(60, 46, 8, 20, rx: 2, fill: red),
      rect(54, 52, 20, 8, rx: 2, fill: red),
      path('M40 86 H88', stroke: blue, width: 4),
    ],
  ),
  RoleArt(
    'receptionist',
    '#FBE6E9',
    () => Person(
      tone: toneLight,
      female: false,
      behind: const [],
      outfit: [
        ...blazer(navy, navyLight),
        shirtCollar(),
        tie(red, end: 110),
        rect(80, 102, 13, 5.5, rx: 1, fill: white),
        path('M82 104.75 H91', stroke: navy, width: 1),
      ],
      hair: [maleHairWavy(hairSoft)],
      overFace: headset(),
    ),
    () => Person(
      tone: toneMid,
      female: true,
      showEars: false,
      behind: [longHairBack(hairSoft)],
      outfit: [
        ...blazer(navy, navyLight),
        path(
          'M57 89 C60 93 68 93 71 89 L72 92 C68 96 60 96 56 92 Z',
          fill: red,
        ),
        path('M64 96 L59 106 L62.5 107 L64.5 99 Z', fill: red),
        path('M64 96 L69.5 105 L66 106.5 Z', fill: redDark),
        circle(64, 95, 2.8, fill: redDark),
        rect(80, 102, 13, 5.5, rx: 1, fill: white),
        path('M82 104.75 H91', stroke: navy, width: 1),
      ],
      hair: [femaleFringe(hairSoft)],
      overFace: headset(),
    ),
    () => [
      path('M40 70 C40 36 88 36 88 70', stroke: navy, width: 6),
      rect(33, 62, 14, 22, rx: 6, fill: navy),
      rect(81, 62, 14, 22, rx: 6, fill: navy),
      path('M40 84 C42 94 52 98 59 97', stroke: navy, width: 4),
      circle(62, 97, 4.8, fill: red),
    ],
  ),
  RoleArt(
    'accountant',
    '#E2F3E8',
    () => Person(
      tone: toneMid,
      female: false,
      behind: const [],
      outfit: [
        body('#F3F6FA'),
        shirtCollar(),
        tie(navy),
        ..._vest('#2F6B58'),
        ...rupeeCoin(86, 106, 6.5, 1.4),
      ],
      hair: [maleHair(hairDark), sidePart()],
      overFace: glasses(),
    ),
    () => Person(
      tone: toneDeep,
      female: true,
      showEars: false,
      behind: [longHairBack(hairDark)],
      outfit: [
        body('#F3F6FA'),
        shirtCollar(),
        ..._vest('#2F6B58'),
        circle(64, 101, 1.6, fill: gold),
        ...rupeeCoin(86, 106, 6.5, 1.4),
      ],
      hair: [femaleFringe(hairDark)],
      overFace: glasses(),
    ),
    () => rupeeCoin(64, 64, 26, 4.2),
  ),
  RoleArt(
    'lab_technician',
    '#ECE8FA',
    () => Person(
      tone: toneLight,
      female: false,
      behind: const [],
      outfit: labCoat(),
      hair: [maleHair(hairSoft)],
      overFace: goggles(),
    ),
    () => Person(
      tone: toneMid,
      female: true,
      behind: [bun(hairDark)],
      outfit: labCoat(),
      hair: [femaleFringeTied(hairDark), ...earrings()],
      overFace: goggles(),
    ),
    () => [
      path(
        'M60 38 V56 L46 82 C44 86 47 90 51 90 H77 C81 90 84 86 82 82 '
        'L68 56 V38 Z',
        fill: white,
        stroke: purple,
        width: 4.5,
      ),
      path(
        'M51.5 76 H76.5 L81 84 C82 87 80 88 77 88 H51 C48 88 46 87 47 84 Z',
        fill: purpleLight,
        opacity: 0.85,
      ),
      path('M56 38 H72', stroke: purple, width: 4.5),
      circle(60, 70, 2.6, fill: purpleLight),
      circle(67, 63, 1.9, fill: purpleLight),
    ],
  ),
  RoleArt(
    'pharmacist',
    '#E1F4EC',
    () => Person(
      tone: toneDeep,
      female: false,
      behind: const [],
      outfit: [
        ...whiteCoat('#BFE7D7', '#E6F6EF', '#9FD3BE'),
        ...greenCrossBadge(),
        ...capsulePocket(),
      ],
      hair: [maleHair(hairDark), moustache(hairDark)],
    ),
    () => Person(
      tone: toneLight,
      female: true,
      showEars: false,
      behind: [bobHairBack(hairSoft)],
      outfit: [
        ...whiteCoat('#BFE7D7', '#E6F6EF', '#9FD3BE'),
        ...greenCrossBadge(),
        ...capsulePocket(),
      ],
      hair: [femaleFringe(hairSoft)],
    ),
    () => [
      path(
        'M56 36 H72 V52 H88 V68 H72 V84 H56 V68 H40 V52 H56 Z',
        fill: green,
        stroke: green,
        width: 4,
      ),
      '<g transform="rotate(-40 80 86)">'
          '${rect(68, 80, 24, 12, rx: 6, fill: white, stroke: '#0F766E', width: 2.5)}'
          '${path('M80 80 H74 A6 6 0 0 0 74 92 H80 Z', fill: red)}'
          '</g>',
    ],
  ),
  RoleArt(
    'clinic_admin',
    '#FCEFD8',
    () => Person(
      tone: toneDeep,
      female: false,
      behind: const [],
      outfit: [...blazer('#3E5A7A', '#4C6B8F'), ...lanyardBadge()],
      hair: [maleHair(hairDark), sidePart()],
    ),
    () => Person(
      tone: toneLight,
      female: true,
      showEars: false,
      behind: [longHairBack(hairSoft)],
      outfit: [...blazer('#3E5A7A', '#4C6B8F'), ...lanyardBadge()],
      hair: [femaleFringe(hairSoft)],
    ),
    () => [
      path('M52 30 L60 48', stroke: blue, width: 4),
      path('M76 30 L68 48', stroke: blue, width: 4),
      rect(45, 46, 38, 46, rx: 6, fill: white, stroke: '#3E5A7A', width: 4),
      circle(64, 61, 6.5, fill: '#3E5A7A'),
      path('M52.5 77 C52.5 68.5 75.5 68.5 75.5 77 Z', fill: '#3E5A7A'),
      path('M54 84 H74', stroke: hairGrey, width: 3),
    ],
  ),
  RoleArt(
    'clinic_owner',
    '#E2E9F3',
    () => Person(
      tone: toneMid,
      female: false,
      behind: const [],
      brow: '#3A3236',
      outfit: [
        ...blazer('#0E2F50', navyLight),
        shirtCollar(),
        tie(red, end: 110),
        path('M80 101.5 H92', stroke: navyLight, width: 1.4),
        path('M82 101 L90 101 L88.5 97.6 L86.2 100.2 L84 97 Z', fill: red),
      ],
      hair: [
        maleHair('#3A3236'),
        ...greyTemples(),
        beard('#3A3236'),
        moustache('#3A3236'),
      ],
    ),
    () => Person(
      tone: toneDeep,
      female: true,
      behind: [bun(hairDark)],
      outfit: [
        ...blazer('#0E2F50', navyLight),
        ...pearlNecklace(),
        starBrooch(85, 104, 4.2),
      ],
      hair: [femaleFringeTied(hairDark), ...earrings()],
    ),
    () => [
      path(
        'M38 88 V56 L64 38 L90 56 V88 Z',
        fill: white,
        stroke: navy,
        width: 4,
      ),
      rect(60.5, 51, 7, 18, rx: 1.5, fill: red),
      rect(55, 56.5, 18, 7, rx: 1.5, fill: red),
      rect(58, 75, 12, 13, rx: 1.5, fill: navy),
      path('M32 88 H96', stroke: navy, width: 4),
    ],
  ),
];

List<String> _vest(String color) => [
  path('M14 128 C16 104 32 92 52 89 L55 89 L64 112 L64 128 Z', fill: color),
  path('M114 128 C112 104 96 92 76 89 L73 89 L64 112 L64 128 Z', fill: color),
  circle(64, 117, 1.2, fill: '#1F4D3F'),
  circle(64, 123, 1.2, fill: '#1F4D3F'),
];

List<String> emblemFrame(List<String> emblem) => [
  circle(64, 64, 44, fill: white, opacity: 0.9),
  ...emblem,
];

List<String> genericEmblem() => [
  circle(64, 52, 12, fill: navy),
  path('M40 90 C40 74 52 68 64 68 C76 68 88 74 88 90 Z', fill: navy),
];

// ------------------------------------------------------------------- main

void main() {
  final toolDir = File(Platform.script.toFilePath()).parent;
  final pkg = toolDir.parent;
  final repo = pkg.parent.parent;
  final targets = [
    Directory('${repo.path}/assets/illustrations/avatars'),
    Directory('${pkg.path}/assets/avatars'),
  ];
  final files = <String, String>{};
  for (final r in roles) {
    files['${r.id}_male.svg'] = svg('${r.id}-m', r.bg, r.male().layers());
    files['${r.id}_female.svg'] = svg('${r.id}-f', r.bg, r.female().layers());
    files['${r.id}_neutral.svg'] = svg(
      '${r.id}-n',
      r.bg,
      emblemFrame(r.emblem()),
    );
  }
  files['generic.svg'] = svg(
    'generic',
    '#E6ECF3',
    emblemFrame(genericEmblem()),
  );

  for (final dir in targets) {
    dir.createSync(recursive: true);
    for (final e in files.entries) {
      File('${dir.path}/${e.key}').writeAsStringSync(e.value);
    }
    stdout.writeln('Wrote ${files.length} avatars to ${dir.path}');
  }
}
