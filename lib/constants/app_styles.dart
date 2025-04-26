import 'package:awra_agent/constants/style_constant.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppInsets {
  //   /// [ Zero ]
  //   static EdgeInsetsGeometry get zero => const EdgeInsets.all(0);

  //   /// [ Tiny All ]
  //   static EdgeInsetsGeometry get tinyAll => const EdgeInsets.all(
  //         StyleConstant.baseEdgeInsert * 0.5,
  //       );

  /// [ Tiny Horizontal ]
  static EdgeInsetsGeometry get tinyHorizontal => const EdgeInsets.symmetric(
    horizontal: StyleConstant.baseEdgeInsert * 0.5,
  );

  //   /// [ Tiny Vertical ]
  //   static EdgeInsetsGeometry get tinyVertical => const EdgeInsets.symmetric(
  //         vertical: StyleConstant.baseEdgeInsert * 0.5,
  //       );

  /// [ Small All ]
  static EdgeInsetsGeometry get smallAll =>
      const EdgeInsets.all(StyleConstant.baseEdgeInsert);

  /// [ Small Horizontal ]
  static EdgeInsetsGeometry get smallHorizontal =>
      const EdgeInsets.symmetric(horizontal: StyleConstant.baseEdgeInsert);

  //   /// [ Small Vertical ]
  //   static EdgeInsetsGeometry get smallVertical => const EdgeInsets.symmetric(
  //         vertical: StyleConstant.baseEdgeInsert,
  //       );

  /// [ Medium All ]
  static EdgeInsetsGeometry get mediumAll =>
      const EdgeInsets.all(StyleConstant.baseEdgeInsert * 1.5);

  /// [ Medium Horizontal ]
  static EdgeInsetsGeometry get mediumHorizontal => const EdgeInsets.symmetric(
    horizontal: StyleConstant.baseEdgeInsert * 1.5,
  );

  /// [ Medium Vertical ]
  static EdgeInsetsGeometry get mediumVertical =>
      const EdgeInsets.symmetric(vertical: StyleConstant.baseEdgeInsert * 1.5);

  /// [ Large All ]
  static EdgeInsetsGeometry get largeAll =>
      const EdgeInsets.all(StyleConstant.baseEdgeInsert * 2);

  //   /// [ Large Horizontal ]
  //   static EdgeInsetsGeometry get largeHorizontal => const EdgeInsets.symmetric(
  //         horizontal: StyleConstant.baseEdgeInsert * 2,
  //       );

  /// [ Large Vertical ]
  static EdgeInsetsGeometry get largeVertical =>
      const EdgeInsets.symmetric(vertical: StyleConstant.baseEdgeInsert * 2);

  //   /// [ Huge All ]
  //   static EdgeInsetsGeometry get hugeAll => const EdgeInsets.all(
  //         StyleConstant.baseEdgeInsert * 3,
  //       );

  /// [ Huge Horizontal ]
  static EdgeInsetsGeometry get hugeHorizontal =>
      const EdgeInsets.symmetric(horizontal: StyleConstant.baseEdgeInsert * 3);

  //   /// [ Huge Vertical ]
  //   static EdgeInsetsGeometry get hugeVertical => const EdgeInsets.symmetric(
  //         vertical: StyleConstant.baseEdgeInsert * 3,
  //       );
}

class AppBorderRadius {
  //   /// [ Tiny ]

  //   static BorderRadius get tiny => BorderRadius.circular(
  //         StyleConstant.baseRadiusUnit,
  //       );

  //   /// [ Small ]

  //   static BorderRadius get small => BorderRadius.circular(
  //         StyleConstant.baseRadiusUnit * 2,
  //       );

  /// [ Medium ]

  static BorderRadius get medium =>
      BorderRadius.circular(StyleConstant.baseRadiusUnit * 3);

  /// [ Large ]

  static BorderRadius get large =>
      BorderRadius.circular(StyleConstant.baseRadiusUnit * 4);

  /// [ Extra Large ]

  static BorderRadius get extraLarge =>
      BorderRadius.circular(StyleConstant.baseRadiusUnit * 5);

  /// [ Huge ]

  static BorderRadius get huge =>
      BorderRadius.circular(StyleConstant.baseRadiusUnit * 6);
}

class AppTextSstyle {
  static final TextStyle _textStyle = GoogleFonts.nunito();

  /// [ XL9 ]
  // #region XL9

  static TextStyle get _xl9 => _textStyle.copyWith(
    fontSize: StyleConstant.xl9FontSize,
    height: StyleConstant.xl9LineHeight / StyleConstant.xl9FontSize,
  );

  // static TextStyle get xl9Regular => _xl9.copyWith(fontWeight: FontWeight.w400);

  // static TextStyle get xl9Medium => _xl9.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get xl9SemiBold =>
      _xl9.copyWith(fontWeight: FontWeight.w600);

  // static TextStyle get xl9Bold => _xl9.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  /// [ XL8 ]
  // #region XL8

  static TextStyle get _xl8 => _textStyle.copyWith(
    fontSize: StyleConstant.xl8FontSize,
    height: StyleConstant.xl8LineHeight / StyleConstant.xl8FontSize,
  );

  static TextStyle get xl8Regular => _xl8.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get xl8Medium => _xl8.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get xl8SemiBold =>
      _xl8.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get xl8Bold => _xl8.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  // /// [ XL7 ]
  // // #region XL7

  // static TextStyle get _xl7 => _textStyle.copyWith(
  //       fontSize: StyleConstant.xl7FontSize,
  //       height: StyleConstant.xl7LineHeight / StyleConstant.xl7FontSize,
  //     );

  // static TextStyle get xl7Regular => _xl7.copyWith(fontWeight: FontWeight.w400);

  // static TextStyle get xl7Medium => _xl7.copyWith(fontWeight: FontWeight.w500);

  // static TextStyle get xl7SemiBold =>
  //     _xl7.copyWith(fontWeight: FontWeight.w600);

  // static TextStyle get xl7Bold => _xl7.copyWith(fontWeight: FontWeight.w700);

  // // #endregion

  // /// [ XL6 ]
  // // #region XL6

  // static TextStyle get _xl6 => _textStyle.copyWith(
  //       fontSize: StyleConstant.xl6FontSize,
  //       height: StyleConstant.xl6LineHeight / StyleConstant.xl6FontSize,
  //     );

  // static TextStyle get xl6Regular => _xl6.copyWith(fontWeight: FontWeight.w400);

  // static TextStyle get xl6Medium => _xl6.copyWith(fontWeight: FontWeight.w500);

  // static TextStyle get xl6SemiBold =>
  //     _xl6.copyWith(fontWeight: FontWeight.w600);

  // static TextStyle get xl6Bold => _xl6.copyWith(fontWeight: FontWeight.w700);

  // // #endregion

  // /// [ XL5 ]
  // // #region XL5

  // static TextStyle get _xl5 => _textStyle.copyWith(
  //       fontSize: StyleConstant.xl5FontSize,
  //       height: StyleConstant.xl5LineHeight / StyleConstant.xl5FontSize,
  //     );

  // static TextStyle get xl5Regular => _xl5.copyWith(fontWeight: FontWeight.w400);

  // static TextStyle get xl5Medium => _xl5.copyWith(fontWeight: FontWeight.w500);

  // static TextStyle get xl5SemiBold =>
  //     _xl5.copyWith(fontWeight: FontWeight.w600);

  // static TextStyle get xl5Bold => _xl5.copyWith(fontWeight: FontWeight.w700);

  // // #endregion

  /// [ XL4 ]
  // #region XL4

  static TextStyle get _xl4 => _textStyle.copyWith(
    fontSize: StyleConstant.xl4FontSize,
    height: StyleConstant.xl4LineHeight / StyleConstant.xl4FontSize,
  );

  static TextStyle get xl4Regular => _xl4.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get xl4Medium => _xl4.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get xl4SemiBold =>
      _xl4.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get xl4Bold => _xl4.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  /// [ XL3 ]
  // #region XL3

  static TextStyle get _xl3 => _textStyle.copyWith(
    fontSize: StyleConstant.xl3FontSize,
    height: StyleConstant.xl3LineHeight / StyleConstant.xl3FontSize,
  );

  static TextStyle get xl3Regular => _xl3.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get xl3Medium => _xl3.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get xl3SemiBold =>
      _xl3.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get xl3Bold => _xl3.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  /// [ XL2 ]
  // #region XL2

  static TextStyle get _xl2 => _textStyle.copyWith(
    fontSize: StyleConstant.xl2FontSize,
    height: StyleConstant.xl2LineHeight / StyleConstant.xl2FontSize,
  );

  static TextStyle get xl2Regular => _xl2.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get xl2Medium => _xl2.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get xl2SemiBold =>
      _xl2.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get xl2Bold => _xl2.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  // /// [ XL ]
  // // #region XL

  // static TextStyle get _xl => _textStyle.copyWith(
  //       fontSize: StyleConstant.xlFontSize,
  //       height: StyleConstant.xlLineHeight / StyleConstant.xlFontSize,
  //     );

  // static TextStyle get xlRegular => _xl.copyWith(fontWeight: FontWeight.w400);

  // static TextStyle get xlMedium => _xl.copyWith(fontWeight: FontWeight.w500);

  // static TextStyle get xlSemiBold => _xl.copyWith(fontWeight: FontWeight.w600);

  // static TextStyle get xlBold => _xl.copyWith(fontWeight: FontWeight.w700);

  // // #endregion

  /// [ LG ]
  // #region LG

  static TextStyle get _lg => _textStyle.copyWith(
    fontSize: StyleConstant.lgFontSize,
    height: StyleConstant.lgLineHeight / StyleConstant.lgFontSize,
  );

  static TextStyle get lgRegular => _lg.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get lgMedium => _lg.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get lgSemiBold => _lg.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get lgBold => _lg.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  /// [ Base ]
  // #region Base

  static TextStyle get _base => _textStyle.copyWith(
    fontSize: StyleConstant.baseFontSize,
    height: StyleConstant.baseLineHeight / StyleConstant.baseFontSize,
  );

  static TextStyle get baseRegular =>
      _base.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get baseMedium =>
      _base.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get baseSemiBold =>
      _base.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get baseBold => _base.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  /// [ SM ]
  // #region SM

  static TextStyle get _sm => _textStyle.copyWith(
    fontSize: StyleConstant.smFontSize,
    height: StyleConstant.smLineHeight / StyleConstant.smFontSize,
  );

  static TextStyle get smRegular => _sm.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get smMedium => _sm.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get smSemiBold => _sm.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get smBold => _sm.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  /// [ XS ]
  // #region XS

  static TextStyle get _xs => _textStyle.copyWith(
    fontSize: StyleConstant.xsFontSize,
    height: StyleConstant.xsLineHeight / StyleConstant.xsFontSize,
  );

  static TextStyle get xsRegular => _xs.copyWith(fontWeight: FontWeight.w400);

  static TextStyle get xsMedium => _xs.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get xsSemiBold => _xs.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get xsBold => _xs.copyWith(fontWeight: FontWeight.w700);

  // #endregion

  // /// [ XXS ]
  // // #region XXS

  // static TextStyle get _xxs => _textStyle.copyWith(
  //       fontSize: StyleConstant.xxsFontSize,
  //       height: StyleConstant.xxsLineHeight / StyleConstant.xxsFontSize,
  //     );

  // static TextStyle get xxsRegular => _xxs.copyWith(fontWeight: FontWeight.w400);

  // static TextStyle get xxsMedium => _xxs.copyWith(fontWeight: FontWeight.w500);

  // static TextStyle get xxsSemiBold =>
  //     _xxs.copyWith(fontWeight: FontWeight.w600);

  // static TextStyle get xxsBold => _xxs.copyWith(fontWeight: FontWeight.w700);

  // // #endregion
}
