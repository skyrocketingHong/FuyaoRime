/**
 * Fonts.libsonnet
 * 全局字号与字重常量。集中管理各区域文字尺寸，改一处全局生效。
 *
 * 分组：
 *   - 预编辑 / 候选栏 / 工具栏文字；
 *   - 字母键与功能键的文字 / 图标字号；
 *   - iPad / iPhone 双标签（主字符 + 角标）字号；
 *   - 长按提示（hint）与徽标（badge）字号。
 */
{
  // 全局统一字重：所有按键文字 / 提示 / 候选词 / 预编辑一律使用此字重，
  // 由 Utils.newTextStyle 作为默认值注入，改此处即可全局生效
  unifiedFontWeight: 'semibold',

  preeditFontSize: 17,

  toolbarButtonTextFontSize: 16,
  // 候选栏收起下箭头等工具栏图标：适配 39 pt 候选栏高度
  toolbarButtonImageFontSize: 18,

  candidateStateButtonFontSize: 18,

  // 字母键字号：规范推荐 20 pt
  standardButtonTextFontSize: 20,
  standardButtonUppercasedTextFontSize: 20,
  standardButtonImageFontSize: 20,

  // 123/#+= 等功能文字键：17~18 pt
  systemButtonTextFontSize: 17,
  systemButtonTextFontWeight: self.unifiedFontWeight,
  // Shift/退格等功能图标：缩小避免符号过大
  systemButtonImageFontSize: 18,

  hintTextFontSize: 26,

  candidateIndexFontSize: 12,
  // 中文候选字号：适配 39 pt 候选栏高度
  candidateTextFontSize: 17,
  candidateCommentFontSize: 13,

  ipad: {
    button: {
      doubleLabelFontSize: 18,
      doubleLabelSmallFontSize: 14,
    },
  },
  iPhone: {
    button: {
      doubleLabelFontSize: 16,
      doubleLabelSmallFontSize: 8,
    },
  },

  hintTextChineseFontSize: 22,
  badgeTextChineseFontSize: 8,

  // 空格键右下角方案提示「拼」：14~15 pt
  spaceButtonLabelFontSize: 14,
}
