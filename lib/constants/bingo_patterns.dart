class BingoPatterns {
  static const anyHorizontal = {
    0: [0, 1, 2, 3, 4],
    1: [5, 6, 7, 8, 9],
    2: [10, 11, 12, 13, 14],
    3: [15, 16, 17, 18, 19],
    4: [20, 21, 22, 23, 24],
  };
  static const anyVertical = {
    0: [0, 5, 10, 15, 20],
    1: [1, 6, 11, 16, 21],
    2: [2, 7, 12, 17, 22],
    3: [3, 8, 13, 18, 23],
    4: [4, 9, 14, 19, 24],
  };
  static final any2Horizontal = {
    0: [
      ...anyHorizontal.values.elementAt(0),
      ...anyHorizontal.values.elementAt(1),
    ],
    1: [
      ...anyHorizontal.values.elementAt(0),
      ...anyHorizontal.values.elementAt(2),
    ],
    2: [
      ...anyHorizontal.values.elementAt(0),
      ...anyHorizontal.values.elementAt(3),
    ],
    3: [
      ...anyHorizontal.values.elementAt(0),
      ...anyHorizontal.values.elementAt(4),
    ],
    4: [
      ...anyHorizontal.values.elementAt(1),
      ...anyHorizontal.values.elementAt(2),
    ],
    5: [
      ...anyHorizontal.values.elementAt(1),
      ...anyHorizontal.values.elementAt(3),
    ],
    6: [
      ...anyHorizontal.values.elementAt(1),
      ...anyHorizontal.values.elementAt(4),
    ],
    7: [
      ...anyHorizontal.values.elementAt(2),
      ...anyHorizontal.values.elementAt(3),
    ],
    8: [
      ...anyHorizontal.values.elementAt(2),
      ...anyHorizontal.values.elementAt(4),
    ],
    9: [
      ...anyHorizontal.values.elementAt(3),
      ...anyHorizontal.values.elementAt(4),
    ],
  };

  static final any2Vertical = {
    0: [...anyVertical.values.elementAt(0), ...anyVertical.values.elementAt(1)],
    1: [...anyVertical.values.elementAt(0), ...anyVertical.values.elementAt(2)],
    2: [...anyVertical.values.elementAt(0), ...anyVertical.values.elementAt(3)],
    3: [...anyVertical.values.elementAt(0), ...anyVertical.values.elementAt(4)],
    4: [...anyVertical.values.elementAt(1), ...anyVertical.values.elementAt(2)],
    5: [...anyVertical.values.elementAt(1), ...anyVertical.values.elementAt(3)],
    6: [...anyVertical.values.elementAt(1), ...anyVertical.values.elementAt(4)],
    7: [...anyVertical.values.elementAt(2), ...anyVertical.values.elementAt(3)],
    8: [...anyVertical.values.elementAt(2), ...anyVertical.values.elementAt(4)],
    9: [...anyVertical.values.elementAt(3), ...anyVertical.values.elementAt(4)],
  };

  static const anyDiagonal = {
    0: [0, 6, 12, 18, 24],
    1: [4, 8, 12, 16, 20],
  };

  static const anyCornerSquare = {
    0: [0, 1, 5, 6],
    1: [3, 4, 8, 9],
    2: [15, 16, 20, 21],
    3: [18, 19, 23, 24],
  };

  static final any2CornerSquaer = {
    0: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(1),
    ],
    1: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(2),
    ],
    2: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(3),
    ],
    3: [
      ...anyCornerSquare.values.elementAt(1),
      ...anyCornerSquare.values.elementAt(2),
    ],
    4: [
      ...anyCornerSquare.values.elementAt(1),
      ...anyCornerSquare.values.elementAt(3),
    ],
    5: [
      ...anyCornerSquare.values.elementAt(2),
      ...anyCornerSquare.values.elementAt(3),
    ],
  };

  static final any3CornerSquaer = {
    0: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(1),
      ...anyCornerSquare.values.elementAt(2),
    ],
    1: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(1),
      ...anyCornerSquare.values.elementAt(3),
    ],
    2: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(2),
      ...anyCornerSquare.values.elementAt(3),
    ],
    3: [
      ...anyCornerSquare.values.elementAt(1),
      ...anyCornerSquare.values.elementAt(2),
      ...anyCornerSquare.values.elementAt(3),
    ],
  };

  static final allCornerSquaer = {
    0: [
      ...anyCornerSquare.values.elementAt(0),
      ...anyCornerSquare.values.elementAt(1),
      ...anyCornerSquare.values.elementAt(2),
      ...anyCornerSquare.values.elementAt(3),
    ],
  };

  static final anyLine = {
    0: [...anyHorizontal.values.elementAt(0)],
    1: [...anyHorizontal.values.elementAt(1)],
    2: [...anyHorizontal.values.elementAt(2)],
    3: [...anyHorizontal.values.elementAt(3)],
    4: [...anyHorizontal.values.elementAt(4)],
    5: [...anyVertical.values.elementAt(0)],
    6: [...anyVertical.values.elementAt(1)],
    7: [...anyVertical.values.elementAt(2)],
    8: [...anyVertical.values.elementAt(3)],
    9: [...anyVertical.values.elementAt(4)],
    10: [...anyDiagonal.values.elementAt(0)],
    11: [...anyDiagonal.values.elementAt(1)],
  };
  int index = 0;

  static final Map<int, List<int>> anyTwoLines = _generateAnyTwoLines();

  static Map<int, List<int>> _generateAnyTwoLines() {
    final Map<int, List<int>> result = {};
    int index = 0;

    for (int i = 0; i < anyLine.length; i++) {
      for (int j = i + 1; j < anyLine.length; j++) {
        result[index] = [...anyLine[i]!, ...anyLine[j]!];
        index++;
      }
    }

    return result;
  }

  static final Map<int, List<int>> anyThreeLines = _generateAnyThreeLines();

  static Map<int, List<int>> _generateAnyThreeLines() {
    final Map<int, List<int>> result = {};
    int index = 0;

    for (int i = 0; i < anyLine.length; i++) {
      for (int j = i + 1; j < anyLine.length; j++) {
        for (int k = j + 1; k < anyLine.length; k++) {
          result[index] = [...anyLine[i]!, ...anyLine[j]!, ...anyLine[k]!];
          index++;
        }
      }
    }

    return result;
  }

  static const single4Corner = {
    0: [0, 4, 20, 24],
  };

  static const middle4Corner = {
    0: [6, 8, 16, 18],
  };

  static final anyLineOrCorner = {
    0: [
      ...anyHorizontal.values.elementAt(0),
      ...single4Corner.values.elementAt(0),
    ],
    1: [
      ...anyHorizontal.values.elementAt(1),
      ...single4Corner.values.elementAt(0),
    ],
    2: [
      ...anyHorizontal.values.elementAt(2),
      ...single4Corner.values.elementAt(0),
    ],
    3: [
      ...anyHorizontal.values.elementAt(3),
      ...single4Corner.values.elementAt(0),
    ],
    4: [
      ...anyHorizontal.values.elementAt(4),
      ...single4Corner.values.elementAt(0),
    ],
    5: [
      ...anyVertical.values.elementAt(0),
      ...single4Corner.values.elementAt(0),
    ],
    6: [
      ...anyVertical.values.elementAt(1),
      ...single4Corner.values.elementAt(0),
    ],
    7: [
      ...anyVertical.values.elementAt(2),
      ...single4Corner.values.elementAt(0),
    ],
    8: [
      ...anyVertical.values.elementAt(3),
      ...single4Corner.values.elementAt(0),
    ],
    9: [
      ...anyVertical.values.elementAt(4),
      ...single4Corner.values.elementAt(0),
    ],
    10: [
      ...anyDiagonal.values.elementAt(0),
      ...single4Corner.values.elementAt(0),
    ],
    11: [
      ...anyDiagonal.values.elementAt(1),
      ...single4Corner.values.elementAt(0),
    ],
    12: [
      ...anyHorizontal.values.elementAt(0),
      ...middle4Corner.values.elementAt(0),
    ],
    13: [
      ...anyHorizontal.values.elementAt(1),
      ...middle4Corner.values.elementAt(0),
    ],
    14: [
      ...anyHorizontal.values.elementAt(2),
      ...middle4Corner.values.elementAt(0),
    ],
    15: [
      ...anyHorizontal.values.elementAt(3),
      ...middle4Corner.values.elementAt(0),
    ],
    16: [
      ...anyHorizontal.values.elementAt(4),
      ...middle4Corner.values.elementAt(0),
    ],
    17: [
      ...anyVertical.values.elementAt(0),
      ...middle4Corner.values.elementAt(0),
    ],
    18: [
      ...anyVertical.values.elementAt(1),
      ...middle4Corner.values.elementAt(0),
    ],
    19: [
      ...anyVertical.values.elementAt(2),
      ...middle4Corner.values.elementAt(0),
    ],
    20: [
      ...anyVertical.values.elementAt(3),
      ...middle4Corner.values.elementAt(0),
    ],
    21: [
      ...anyVertical.values.elementAt(4),
      ...middle4Corner.values.elementAt(0),
    ],
    22: [
      ...anyDiagonal.values.elementAt(0),
      ...middle4Corner.values.elementAt(0),
    ],
    23: [
      ...anyDiagonal.values.elementAt(1),
      ...middle4Corner.values.elementAt(0),
    ],
    24: [
      ...single4Corner.values.elementAt(0),
      ...middle4Corner.values.elementAt(0),
    ],
  };

  static final allSingleOrMiddleCorners = {
    0: single4Corner.values.elementAt(0),
    1: middle4Corner.values.elementAt(0),
  };

  static final lPattern = {
    0: [0, 5, 10, 15, 20, 21, 22, 23, 24],
  };

  static final zPattern = {
    0: [0, 1, 2, 3, 4, 8, 12, 16, 20, 21, 22, 23, 24],
  };

  static final tPattern = {
    0: [0, 1, 2, 3, 4, 7, 12, 17, 22],
  };

  static final xPattern = {
    0: [0, 6, 12, 18, 24, 4, 8, 16, 20],
  };

  static final iPattern = {
    0: [0, 1, 2, 3, 4, 7, 12, 17, 20, 21, 22, 23, 24],
  };

  static final hPattern = {
    0: [0, 4, 5, 9, 10, 11, 12, 13, 14, 15, 19, 20, 24],
  };

  static final spiderPattern = {
    0: [0, 2, 4, 6, 7, 8, 18, 24, 16, 20, 17, 22, 10, 11, 12, 13, 14],
  };

  static final tplusPattern = {
    0: [0, 1, 2, 3, 4, 7, 10, 11, 12, 13, 14, 17, 22],
  };

  static final tplusReversedPattern = {
    0: [2, 7, 10, 11, 12, 13, 14, 17, 20, 21, 22, 23, 24],
  };

  static final lxztPattern = {
    0: lPattern.values.elementAt(0),
    1: xPattern.values.elementAt(0),
    2: zPattern.values.elementAt(0),
    3: tPattern.values.elementAt(0),
  };

  static const fullPattern = {
    0: [
      0,
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      9,
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      20,
      21,
      22,
      23,
      24,
    ],
  };

  toMap(List pattern) => pattern.asMap();

  static String getPatternKey(Map<int, List<int>> pattern) =>
      patterns.entries.where((element) => element.value == pattern).first.key;

  static Map<int, List<int>> getPatternByKey(String value) =>
      patterns.entries.where((element) => element.key == value).first.value;

  static Map<String, Map<int, List<int>>> get patterns => {
    'anyhorizontal': anyHorizontal,
    'anyvertical': anyVertical,
    'any2horizontal': any2Horizontal,
    'any2vertical': any2Vertical,
    'anydiagonal': anyDiagonal,
    'anycornersquare': anyCornerSquare,
    'any2cornersquare': any2CornerSquaer,
    'any3cornersquare': any3CornerSquaer,
    'all4cornersquare': allCornerSquaer,
    'anyline': anyLine,
    'any2line': anyTwoLines,
    'any3line': anyThreeLines,
    'anyLineOrCorner': anyLineOrCorner,
    'allSingleOrMiddleCorners': allSingleOrMiddleCorners,
    'single4corners': single4Corner,
    'middle4corners': middle4Corner,
    'fullpattern': fullPattern,
    'lpattern': lPattern,
    'xpattern': xPattern,
    'zpattern': zPattern,
    'tpattern': tPattern,
    'ipattern': iPattern,
    'hpattern': hPattern,
    'tplusPattern': tplusPattern,
    'tplusReversedPattern': tplusReversedPattern,
    'spiderpattern': spiderPattern,
    'lxztpattern': lxztPattern,
  };
}
