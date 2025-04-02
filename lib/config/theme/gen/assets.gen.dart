/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsImgGen {
  const $AssetsImgGen();

  /// File path: assets/img/bgBottomLeft.png
  AssetGenImage get bgBottomLeft =>
      const AssetGenImage('assets/img/bgBottomLeft.png');

  /// File path: assets/img/bgBottomRight.png
  AssetGenImage get bgBottomRight =>
      const AssetGenImage('assets/img/bgBottomRight.png');

  /// File path: assets/img/bgTopLeft.png
  AssetGenImage get bgTopLeft =>
      const AssetGenImage('assets/img/bgTopLeft.png');

  /// File path: assets/img/btn_nex2t.png
  AssetGenImage get btnNex2t => const AssetGenImage('assets/img/btn_nex2t.png');

  /// File path: assets/img/btn_next1.png
  AssetGenImage get btnNext1 => const AssetGenImage('assets/img/btn_next1.png');

  /// File path: assets/img/ic_nodata.png
  AssetGenImage get icNodata => const AssetGenImage('assets/img/ic_nodata.png');

  /// File path: assets/img/introImg1.png
  AssetGenImage get introImg1 =>
      const AssetGenImage('assets/img/introImg1.png');

  /// File path: assets/img/introImg2.png
  AssetGenImage get introImg2 =>
      const AssetGenImage('assets/img/introImg2.png');

  /// File path: assets/img/introImg3.png
  AssetGenImage get introImg3 =>
      const AssetGenImage('assets/img/introImg3.png');

  /// File path: assets/img/loading.gif
  AssetGenImage get loading => const AssetGenImage('assets/img/loading.gif');

  /// File path: assets/img/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/img/logo.png');

  /// File path: assets/img/logo_label.png
  AssetGenImage get logoLabel =>
      const AssetGenImage('assets/img/logo_label.png');

  /// File path: assets/img/vector_4.png
  AssetGenImage get vector4 => const AssetGenImage('assets/img/vector_4.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        bgBottomLeft,
        bgBottomRight,
        bgTopLeft,
        btnNex2t,
        btnNext1,
        icNodata,
        introImg1,
        introImg2,
        introImg3,
        loading,
        logo,
        logoLabel,
        vector4
      ];
}

class $AssetsTranslationsGen {
  const $AssetsTranslationsGen();

  /// File path: assets/translations/ar-EG.json
  String get arEG => 'assets/translations/ar-EG.json';

  /// File path: assets/translations/en-US.json
  String get enUS => 'assets/translations/en-US.json';

  /// List of all assets
  List<String> get values => [arEG, enUS];
}

class ProjectAssets {
  ProjectAssets._();

  static const $AssetsImgGen img = $AssetsImgGen();
  static const $AssetsTranslationsGen translations = $AssetsTranslationsGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName);

  final String _assetName;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
