/**
 * Utils.libsonnet
 * 通用工具函数库（最底层，零业务依赖）。
 *
 * 职责：
 *   1. 对象属性提取（extractProperty / extractProperties）；
 *   2. 颜色解析（setColor / setColors / extractColors）——根据 isDark 从
 *      { light, dark } 双色对象中选出实际色值；
 *   3. 样式工厂（newGeometryStyle / newSystemImageStyle / newAssetImageStyle /
 *      newFileImageStyle / newTextStyle）——生成带 buttonStyleType 的样式对象；
 *   4. 背景 / 前景样式包装（newBackgroundStyle / newForegroundStyle）。
 *
 * 被所有其他模块引用，除 Fonts 纯常量外不依赖任何模块（低耦合）。
 */

local fonts = import '../Constants/Fonts.libsonnet';

// 提取对象中指定的属性
local extractProperty(obj, key) =
  if std.objectHas(obj, key) then
    { [key]: obj[key] }
  else
    {};

// 提取对象中多个指定的属性
local extractProperties(obj, keys) =
  { [key]: obj[key] for key in keys if std.objectHas(obj, key) };


// 将单个颜色解析为实际色值：若 color 为字符串则直接使用；
// 若为 { light, dark } 双色对象，则按 isDark 取对应分支。
// @param {string} name - 输出字段名
// @param {string|object} color - 颜色值或 { light, dark } 双色对象
// @param {boolean} isDark - 是否取暗色分支
// @returns {object} { [name]: 实际色值 }，无法解析时为空对象
local setColor(name='', color, isDark=false) =
  if std.type(color) == 'string' then
    { [name]: color }
  else if std.type(color) == 'object' && std.objectHas(color, 'light') && std.objectHas(color, 'dark') then
    if isDark then
      { [name]: color.dark }
    else
      { [name]: color.light }
  else
    {};

// 批量解析颜色：对 colorMap 中每个字段调用 setColor。
// @param {object} colorMap - 字段名 → 颜色值/双色对象 的映射
// @param {boolean} isDark - 是否取暗色分支
// @returns {object} 字段名 → 实际色值 的映射
local setColors(colorMap, isDark=false) =
  local colorKeys = std.objectFields(colorMap);
  std.foldl(
    function(acc, key) acc + setColor(key, colorMap[key], isDark),
    colorKeys,
    {}
  );

// 从样式对象中提取并设置特定的颜色属性
local extractColors(styleObj, colorKeys, isDark=false) =
  local extractedColors = extractProperties(styleObj, colorKeys);
  setColors(extractedColors, isDark);


// 生成几何（背景）样式：buttonStyleType='geometry'，含颜色/内边距/尺寸/圆角/描边/阴影等。
// @param {object} params - 样式参数（颜色字段可为双色对象）
// @param {boolean} isDark - 是否取暗色分支
// @returns {object} 几何样式对象
local newGeometryStyle(params={}, isDark=false) =
  local type = { buttonStyleType: 'geometry' };

  local colors = extractColors(params, [
    'normalColor',
    'highlightColor',
    'normalBorderColor',
    'highlightBorderColor',
    'normalLowerEdgeColor',
    'highlightLowerEdgeColor',
    'normalShadowColor',
    'highlightShadowColor',
  ], isDark);

  type
  + colors
  + extractProperties(
    params,
    [
      'insets',
      'size',
      'colorLocation',
      'colorStartPoint',
      'colorEndPoint',
      'colorGradientType',
      'cornerRadius',
      'borderSize',
      'shadowRadius',
      'shadowOffset',
      'shadowOpacity',
    ]
  );

// 生成 SF Symbol 图标样式：buttonStyleType='systemImage'，必须提供 systemImageName。
// @param {object} params - 样式参数（需含 systemImageName）
// @param {boolean} isDark - 是否取暗色分支
// @returns {object} 图标样式对象
local newSystemImageStyle(params={}, isDark=false) =

  assert std.objectHas(params, 'systemImageName') : 'systemImage style requires systemImageName';

  local type = { buttonStyleType: 'systemImage' };

  local colors = extractColors(params, [
    'normalColor',
    'highlightColor',
  ], isDark);

  type
  + colors
  + extractProperties(
    params,
    [
      'insets',
      'center',
      'systemImageName',
      'highlightSystemImageName',
      'contentMode',
      'fontSize',
      'fontWeight',
    ]
  );

// 生成资源图片样式：buttonStyleType='assetImage'，必须提供 assetImageName。
// @param {object} params - 样式参数（需含 assetImageName）
// @param {boolean} isDark - 是否取暗色分支
// @returns {object} 图片样式对象
local newAssetImageStyle(params={}, isDark=false) =

  assert std.objectHas(params, 'assetImageName') : 'assetImage style requires assetImageName';

  local type = { buttonStyleType: 'assetImage' };

  local colors = extractColors(params, [
    'normalColor',
    'highlightColor',
  ], isDark);


  type
  + colors
  + extractProperties(
    params,
    [
      'insets',
      'assetImageName',
      'contentMode',
    ]
  );


local newFileImageStyle(params={}, isDark=false) =

  local type = { buttonStyleType: 'fileImage' };

  type
  + extractProperties(
    params,
    [
      'insets',
      'contentMode',
      'normalImage',
      'highlightImage',
    ]
  );

// 生成文本样式：buttonStyleType='text'，用于按键文字与提示文本。
// 未显式指定 fontWeight 时，自动注入全局统一字重（见 Fonts.unifiedFontWeight）。
// @param {object} params - 样式参数（text / fontSize / fontWeight 等）
// @param {boolean} isDark - 是否取暗色分支
// @returns {object} 文本样式对象
local newTextStyle(params={}, isDark=false) =

  local type = { buttonStyleType: 'text' };

  local colors = extractColors(params, [
    'normalColor',
    'highlightColor',
  ], isDark);

  type
  + colors
  // 默认字重置于 extractProperties 之前：params 显式指定时仍可覆盖
  + { fontWeight: fonts.unifiedFontWeight }
  + extractProperties(
    params,
    [
      'insets',
      'center',
      'text',
      'fontSize',
      'fontWeight',
    ]
  );

local newBackgroundStyle(styleName='backgroundStyle', style) = { [styleName]: style };
local newForegroundStyle(styleName='foregroundStyle', style) = { [styleName]: style };


{
  extractProperty: extractProperty,
  extractProperties: extractProperties,
  setColor: setColor,
  extractColors: extractColors,
  newGeometryStyle: newGeometryStyle,
  newSystemImageStyle: newSystemImageStyle,
  newAssetImageStyle: newAssetImageStyle,
  newFileImageStyle: newFileImageStyle,
  newTextStyle: newTextStyle,
  newBackgroundStyle: newBackgroundStyle,
  newForegroundStyle: newForegroundStyle,
}
