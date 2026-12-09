/**
 * Preedit.libsonnet
 * 预编辑栏组件：显示用户正在拼写的拼音串。
 *
 * 职责：提供 new(isDark, params) 生成预编辑栏配置（高度 / 背景 / 前景文字样式）。
 * 尺寸与字号来自 Keyboard 常量，颜色来自 Colors，基础样式来自 BasicStyle。
 */
local colors = import '../Constants/Colors.libsonnet';
local keyboardParams = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local utils = import 'Utils.libsonnet';

local preeditBackgroundStyleName = basicStyle.keyboardBackgroundStyleName;
local preeditForegroundStyleName = 'preeditForegroundStyle';

local newPreedit(isDark=false, params={}) = {
  preeditHeight: keyboardParams.preedit.height,
  preeditStyle: {
             insets: keyboardParams.preedit.insets,
           }
           + utils.newBackgroundStyle(style=preeditBackgroundStyleName)
           + utils.newForegroundStyle(style=preeditForegroundStyleName)
           + params,
  [preeditForegroundStyleName]: utils.newTextStyle({
    normalColor: colors.preeditForegroundColor,
    fontSize: keyboardParams.preedit.fontSize,
  }, isDark),
};

{
  new: newPreedit,
}
