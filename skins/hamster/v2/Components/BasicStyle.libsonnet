/**
 * BasicStyle.libsonnet
 * 键盘基础样式与按键装配核心模块。
 *
 * 职责：
 *   1. 定义各类按键的背景 / 前景 / 提示样式工厂（字母键、功能键、主题色键、工具栏键等）；
 *   2. 提供按键装配函数 newAlphabeticButton / newSystemButton 及带徽标的组合装配；
 *   3. 集中管理键盘背景与功能键前景样式。
 *
 * 依赖：Colors / Fonts / Keyboard 常量 + Utils 工具；不依赖任何具体键盘组件，
 *       是所有键盘组件共用的底层模块（低耦合）。
 */
local colors = import '../Constants/Colors.libsonnet';
local fonts = import '../Constants/Fonts.libsonnet';
local keyboardParams = import '../Constants/Keyboard.libsonnet';
local utils = import 'Utils.libsonnet';

// 液态玻璃按键圆角：推荐 7 pt（规范 6.7~7.5 pt），全部按键统一，不随宽度增大
local buttonCornerRadius = 7;

local getKeyboardActionText(params={}, key='action', isUppercase=false) =
  {} + (
    if std.objectHas(params, 'text') then
      { text: params.text }
    else if std.objectHas(params, key) then
      local action = params[key];
      if std.type(action) == 'object' then
        if std.objectHas(action, 'character') then
          local text = if isUppercase then std.asciiUpper(action.character) else action.character;
          { text: text }
        else if std.objectHas(action, 'symbol') then
          local text = if isUppercase then std.asciiUpper(action.symbol) else action.symbol;
          { text: text }
        else
          {}
      else
        {}
    else
      {}
  );

local toolbarKeyboardMenuButtonForegroundStyleName = keyboardParams.keyboard.toolbarKeyboardMenuButton.name + 'ForegroundStyle';
local newToolbarKeyboardMenuButtonStyle(isDark=false, params={}) = {
  [keyboardParams.keyboard.toolbarKeyboardMenuButton.name]: {
    size: {
      width: '1/8',
    },
    foregroundStyle: toolbarKeyboardMenuButtonForegroundStyleName,
    action: keyboardParams.keyboard.toolbarKeyboardMenuButton.params.action,
  },
  [toolbarKeyboardMenuButtonForegroundStyleName]: utils.newSystemImageStyle({
    // 图标颜色对齐规范：日间黑、夜间白
    normalColor: colors.toolbarButtonForegroundColor,
    highlightColor: colors.toolbarButtonHighlightedForegroundColor,
    fontSize: fonts.toolbarButtonImageFontSize,
  } + keyboardParams.keyboard.toolbarKeyboardMenuButton.params + params, isDark),
};

local toolbarDismissKeyboardButtonForegroundStyleName = keyboardParams.keyboard.toolbarKeyboardDismissButton.name + 'ForegroundStyle';
local newToolbarDismissKeyboardButtonStyle(isDark=false, params={}) = {
  [keyboardParams.keyboard.toolbarKeyboardDismissButton.name]: {
    size: {
      width: '1/8',
    },
    foregroundStyle: toolbarDismissKeyboardButtonForegroundStyleName,
    action: keyboardParams.keyboard.toolbarKeyboardDismissButton.params.action,
  },
  [toolbarDismissKeyboardButtonForegroundStyleName]: utils.newSystemImageStyle({
    // 收起按钮下箭头：日间黑、夜间白
    normalColor: colors.toolbarButtonForegroundColor,
    highlightColor: colors.toolbarButtonHighlightedForegroundColor,
    fontSize: fonts.toolbarButtonImageFontSize,
  } + keyboardParams.keyboard.toolbarKeyboardDismissButton.params + params, isDark),
};

// 通用键盘背景样式：保持近似全透明，仅维持背景透明度。
// 液态玻璃的圆角、模糊、描边、阴影均由 iOS 27 系统浮动键盘层提供，皮肤不自绘外壳。
local keyboardBackgroundStyleName = 'keyboardBackgroundStyle';
local newKeyboardBackgroundStyle(isDark=false, params={}) = {
  [keyboardBackgroundStyleName]: utils.newGeometryStyle({
    normalColor: colors.keyboardBackgroundColor,
  } + params, isDark),
};

// 字母键按钮背景样式
local alphabeticButtonBackgroundStyleName = 'alphabeticButtonBackgroundStyle';
local newAlphabeticButtonBackgroundStyle(isDark=false, params={}) = {
  [alphabeticButtonBackgroundStyleName]: utils.newGeometryStyle({
    insets: keyboardParams.keyboard.button.backgroundInsets.iPhone.portrait,
    normalColor: colors.standardButtonBackgroundColor,
    highlightColor: colors.standardButtonHighlightedBackgroundColor,
    cornerRadius: buttonCornerRadius,
    // 不绘制描边：同色描边仍会因抗锯齿混合产生可见轮廓，
    // 键帽边缘完全由背景色与圆角自然截止
    normalLowerEdgeColor: colors.lowerEdgeOfButtonNormalColor,
    highlightLowerEdgeColor: colors.lowerEdgeOfButtonHighlightColor,
  } + params, isDark),
};

// 字母键按钮前景样式
local newAlphabeticButtonForegroundStyle(isDark=false, params={}) =
  if std.objectHas(params, 'systemImageName') then
    utils.newSystemImageStyle({
      normalColor: colors.standardButtonForegroundColor,
      highlightColor: colors.standardButtonHighlightedForegroundColor,
      fontSize: fonts.standardButtonImageFontSize,
    } + params, isDark)
  else if std.objectHas(params, 'assetImageName') then
    utils.newAssetImageStyle({
      normalColor: colors.standardButtonForegroundColor,
      highlightColor: colors.standardButtonHighlightedForegroundColor,
      fontSize: fonts.standardButtonImageFontSize,
    } + params, isDark)
  else
    utils.newTextStyle({
      normalColor: colors.standardButtonForegroundColor,
      highlightColor: colors.standardButtonHighlightedForegroundColor,
      fontSize: fonts.standardButtonTextFontSize,
    } + params, isDark) + getKeyboardActionText(params);

// 字母键按钮前景样式
local newAlphabeticButtonSwipeForegroundStyle(isDark=false, params={}) =
  if std.objectHas(params, 'systemImageName') then
    utils.newSystemImageStyle({
      normalColor: colors.labelColor.secondary,
      highlightColor: colors.labelColor.secondary,
      fontSize: fonts.standardButtonImageFontSize,
    } + params, isDark)
  else
    utils.newTextStyle({
      normalColor: colors.labelColor.secondary,
      highlightColor: colors.labelColor.secondary,
      fontSize: fonts.standardButtonTextFontSize,
    } + params, isDark) + getKeyboardActionText(params);

// 大写字母键按钮前景样式
local newAlphabeticButtonUppercaseForegroundStyle(isDark=false, params={}) =
  utils.newTextStyle({
    normalColor: colors.standardButtonForegroundColor,
    highlightColor: colors.standardButtonHighlightedForegroundColor,
    fontSize: fonts.standardButtonUppercasedTextFontSize,
  } + params, isDark);

// 字母提示背景样式
local alphabeticHintBackgroundStyleName = 'alphabeticHintBackgroundStyle';
local newAlphabeticHintBackgroundStyle(isDark=false, params={}) = {
  [alphabeticHintBackgroundStyleName]: utils.newGeometryStyle({
    normalColor: colors.standardCalloutBackgroundColor,
    normalBorderColor: colors.standardCalloutBorderColor,
    borderSize: 0.5,
  } + params, isDark),
};

// 字母提示前景样式
local newAlphabeticButtonHintStyle(isDark=false, params={}) =
  utils.newTextStyle({
    normalColor: colors.standardCalloutForegroundColor,
    fontSize: fonts.hintTextFontSize,
  } + params, isDark);

// 系统功能键按钮背景样式（与字母键同一玻璃材质，不设传统深色功能键底色）
local systemButtonBackgroundStyleName = 'systemButtonBackgroundStyle';
local newSystemButtonBackgroundStyle(isDark=false, params={}) = {
  [systemButtonBackgroundStyleName]: utils.newGeometryStyle({
    insets: keyboardParams.keyboard.button.backgroundInsets.iPhone.portrait,
    normalColor: colors.systemButtonBackgroundColor,
    highlightColor: colors.systemButtonHighlightedBackgroundColor,
    cornerRadius: buttonCornerRadius,
    // 同字母键：不绘制描边，避免可见轮廓
    normalLowerEdgeColor: colors.lowerEdgeOfButtonNormalColor,
    highlightLowerEdgeColor: colors.lowerEdgeOfButtonHighlightColor,
  } + params, isDark),
};

// 功能键不可用状态背景样式：
// 日间比普通白键明显更暗（约 16% 黑遮罩），夜间更亮更雾化（约 40% 白遮罩）
local disabledButtonBackgroundStyleName = 'disabledButtonBackgroundStyle';
local newDisabledButtonBackgroundStyle(isDark=false, params={}) = {
  [disabledButtonBackgroundStyleName]: utils.newGeometryStyle({
    insets: keyboardParams.keyboard.button.backgroundInsets.iPhone.portrait,
    normalColor: colors.disabledButtonBackgroundColor,
    highlightColor: colors.disabledButtonBackgroundColor,
    cornerRadius: buttonCornerRadius,
    normalLowerEdgeColor: colors.lowerEdgeOfButtonNormalColor,
    highlightLowerEdgeColor: colors.lowerEdgeOfButtonHighlightColor,
  } + params, isDark),
};

// 功能键不可用状态前景样式：低对比度图标/文字
local disabledButtonForegroundStyleName = 'disabledButtonForegroundStyle';
local newDisabledButtonForegroundStyle(isDark=false, params={}) = {
  [disabledButtonForegroundStyleName]: utils.newTextStyle({
    normalColor: colors.disabledButtonForegroundColor,
    highlightColor: colors.disabledButtonForegroundColor,
    fontSize: fonts.systemButtonTextFontSize,
  } + params, isDark) + getKeyboardActionText(params),
};

local enterButtonForegroundStyleName = 'enterButtonForegroundStyle';
local newEnterButtonForegroundStyle(isDark=false, params={}) = {
  [enterButtonForegroundStyleName]: utils.newTextStyle({
    normalColor: colors.systemButtonForegroundColor,
    highlightColor: colors.systemButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonTextFontSize,
  } + params, isDark) + getKeyboardActionText(params),
};


// 主题色按键背景样式（主提交操作可用状态，不使用渐变/阴影/描边）
local accentButtonBackgroundStyleName = 'accentButtonBackgroundStyle';
local newAccentButtonBackgroundStyle(isDark=false, params={}) = {
  [accentButtonBackgroundStyleName]: utils.newGeometryStyle({
    insets: keyboardParams.keyboard.button.backgroundInsets.iPhone.portrait,
    normalColor: colors.accentButtonBackgroundColor,
    highlightColor: colors.accentButtonHighlightedBackgroundColor,
    cornerRadius: buttonCornerRadius,
    normalLowerEdgeColor: colors.lowerEdgeOfButtonNormalColor,
    highlightLowerEdgeColor: colors.lowerEdgeOfButtonHighlightColor,
  } + params, isDark),
};

local accentButtonForegroundStyleName = 'accentButtonForegroundStyle';
local newAccentButtonForegroundStyle(isDark=false, params={}) = {
  [accentButtonForegroundStyleName]: utils.newTextStyle({
    normalColor: colors.accentButtonForegroundColor,
    highlightColor: colors.accentButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonTextFontSize,
  } + params, isDark) + getKeyboardActionText(params),
};

// 回车键图标前景样式（白色图标，配合主题色背景使用）
// 预编辑存在时显示 return 图标（提交候选词）
local enterButtonReturnIconForegroundStyleName = 'enterButtonReturnIconForegroundStyle';
local newEnterButtonReturnIconForegroundStyle(isDark=false) = {
  [enterButtonReturnIconForegroundStyleName]: utils.newSystemImageStyle({
    systemImageName: 'return',
    normalColor: colors.accentButtonForegroundColor,
    highlightColor: colors.accentButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonImageFontSize,
  }, isDark),
};

// 发送/前往/加入：arrow.up 图标
local enterButtonArrowUpForegroundStyleName = 'enterButtonArrowUpForegroundStyle';
local newEnterButtonArrowUpForegroundStyle(isDark=false) = {
  [enterButtonArrowUpForegroundStyleName]: utils.newSystemImageStyle({
    systemImageName: 'arrow.up',
    normalColor: colors.accentButtonForegroundColor,
    highlightColor: colors.accentButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonImageFontSize,
  }, isDark),
};

// 搜索：magnifyingglass 图标
local enterButtonMagnifyingGlassForegroundStyleName = 'enterButtonMagnifyingGlassForegroundStyle';
local newEnterButtonMagnifyingGlassForegroundStyle(isDark=false) = {
  [enterButtonMagnifyingGlassForegroundStyleName]: utils.newSystemImageStyle({
    systemImageName: 'magnifyingglass',
    normalColor: colors.accentButtonForegroundColor,
    highlightColor: colors.accentButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonImageFontSize,
  }, isDark),
};

// 确定/完成：checkmark 图标
local enterButtonCheckmarkForegroundStyleName = 'enterButtonCheckmarkForegroundStyle';
local newEnterButtonCheckmarkForegroundStyle(isDark=false) = {
  [enterButtonCheckmarkForegroundStyleName]: utils.newSystemImageStyle({
    systemImageName: 'checkmark',
    normalColor: colors.accentButtonForegroundColor,
    highlightColor: colors.accentButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonImageFontSize,
  }, isDark),
};

// 一次性创建回车键全部图标前景样式
local newEnterButtonIconForegroundStyles(isDark=false) =
  newEnterButtonReturnIconForegroundStyle(isDark)
  + newEnterButtonArrowUpForegroundStyle(isDark)
  + newEnterButtonMagnifyingGlassForegroundStyle(isDark)
  + newEnterButtonCheckmarkForegroundStyle(isDark);

// 文本文字系统功能键按钮前景样式
local newTextSystemButtonForegroundStyle(isDark=false, params={}) =
  utils.newTextStyle({
    normalColor: colors.systemButtonForegroundColor,
    highlightColor: colors.systemButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonTextFontSize,
    fontWeight: fonts.systemButtonTextFontWeight,
  } + params, isDark);

local newImageSystemButtonForegroundStyle(isDark=false, params={}) =
  utils.newSystemImageStyle({
    normalColor: colors.systemButtonForegroundColor,
    highlightColor: colors.systemButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonImageFontSize,
  } + params, isDark);

local newAlphabeticButton(name, isDark=false, params={}, needHint=true) =
  local uppercased = std.get(params, 'uppercased');
  {
    [name]: utils.newBackgroundStyle(style=alphabeticButtonBackgroundStyleName)
            + (
              if std.objectHas(params, 'foregroundStyleName') then
                { foregroundStyle: params.foregroundStyleName }
              else
                utils.newForegroundStyle(style=name + 'ForegroundStyle')
            )
            + (
              if uppercased != null then
                { uppercased: uppercased + { foregroundStyle: name + 'UppercaseForegroundStyle' } }
              else {}
            )
            + (
              if needHint then
                utils.newForegroundStyle('hintStyle', name + 'HintStyle')
              else {

              }
            )
            + utils.extractProperties(
              params,
              [
                'size',
                'bounds',
                'action',
                'repeatAction',
                'swipeUpAction',
                'swipeDownAction',
                'swipeLeftAction',
                'swipeRightAction',
                'hintSymbolsGridStyle',
              ]
            ),
  }
  + (
    if std.objectHas(params, 'foregroundStyle') then
      params.foregroundStyle
    else
      { [name + 'ForegroundStyle']: newAlphabeticButtonForegroundStyle(isDark, params) }
  )
  + (
    if uppercased != null then
      {

        [name + 'UppercaseForegroundStyle']: newAlphabeticButtonUppercaseForegroundStyle(isDark, params) + getKeyboardActionText(uppercased),
      }
    else {}
  )
  + (
    if needHint then
      {

        [name + 'HintStyle']:
          (
            if std.objectHas(params, 'hintStyle') then
              params.hintStyle
            else
              {}
          )
          + utils.newBackgroundStyle(style=alphabeticHintBackgroundStyleName)
          + utils.newForegroundStyle(style=name + 'HintForegroundStyle'),
        [name + 'HintForegroundStyle']: newAlphabeticButtonHintStyle(isDark, params) + getKeyboardActionText(params, isUppercase=true),
      }
    else
      {}
  );

local newSystemButton(name, isDark=false, params={}) =
  {
    [name]: (
              if std.objectHas(params, 'backgroundStyle') then
                { backgroundStyle: params.backgroundStyle }
              else
                utils.newBackgroundStyle(style=systemButtonBackgroundStyleName)

            )
            + (
              if std.objectHas(params, 'foregroundStyleName') then
                { foregroundStyle: params.foregroundStyleName }
              else
                if std.objectHas(params, 'foregroundStyle') then
                  { foregroundStyle: params.foregroundStyle }
                else
                  utils.newForegroundStyle(style=name + 'ForegroundStyle')
            )
            + utils.extractProperties(
              params,
              [
                'size',
                'bounds',
                'action',
                'repeatAction',
                'swipeUpAction',
                'swipeDownAction',
                'swipeLeftAction',
                'swipeRightAction',
                'hintStyle',
                'uppercased',
                'capsLocked',
                'states',
                'preediting',
              ]
            ),
  }
  + {
    [name + 'ForegroundStyle']: (
      if std.objectHas(params, 'systemImageName') then
        newImageSystemButtonForegroundStyle(isDark, params)
      else
        newTextSystemButtonForegroundStyle(isDark, params) + getKeyboardActionText(params)
    ),
  }
;


local newCommitCandidateForegroundStyle(isDark=false, params={}) = {
  commitCandidateForegroundStyle: utils.newTextStyle({
    normalColor: colors.standardButtonForegroundColor,
    highlightColor: colors.standardButtonHighlightedForegroundColor,
    fontSize: fonts.systemButtonTextFontSize,
    fontWeight: fonts.systemButtonTextFontWeight,
  } + params, isDark) + params,
};

/**
 * 根据滑动类型创建统一的按键滑动提示样式
 * @param {boolean} isDark - 是否为暗黑模式
 * @param {string} swipeType - 提示触发的滑动方向，如 'SwipeUp', 'SwipeDown'
 * @param {object} params - 包含名称与行为设定的参数对象
 * @returns {object} 生成对应提示名称与样式的 Jsonnet 对象
 */
local createSwipeHintStyle(isDark, swipeType, params={}) = {
  [params.name + swipeType + 'HintForegroundStyle']:
    newAlphabeticButtonHintStyle(isDark) + getKeyboardActionText(params.params)
    + utils.extractProperties(params.params, ['fontSize', 'fontWeight']),
};

/**
 * 包装函数：创建上滑提示样式
 */
local createSwipeUpHintStyle(isDark, params={}) = createSwipeHintStyle(isDark, 'SwipeUp', params);

/**
 * 包装函数：创建下滑提示样式
 */
local createSwipeDownHintStyle(isDark, params={}) = createSwipeHintStyle(isDark, 'SwipeDown', params);

/**
 * 创建按键前景基本样式
 * @param {boolean} isDark - 是否为暗黑模式
 * @param {object} params - 配置参数
 * @param {object} extraPrimaryParams - 额外配置选项，主要用于适配不同键盘特定需求
 * @returns {object} 带有 ForegroundStyle 属性的对象
 */
local createButtonForegroundStyle(isDark, params={}, extraPrimaryParams={}) = {
  [params.name + 'ForegroundStyle']:
    newAlphabeticButtonForegroundStyle(isDark, params.params + extraPrimaryParams),
};

/**
 * 创建徽章（如上角次级符号）的前景样式
 * @param {boolean} isDark - 是否为暗黑模式
 * @param {object} params - 徽章配置参数
 * @param {object} badgeParams - 诸如位置(center)、字号等自定义布局参数
 * @returns {object} 带有 BadgeForegroundStyle 属性的对象
 */
local createBadgeForegroundStyle(isDark, params={}, badgeParams={}) = {
  [params.name + 'BadgeForegroundStyle']:
    newAlphabeticButtonSwipeForegroundStyle(isDark, params.params + badgeParams),
};

/**
 * 组合生成带提示徽记与多重前景样式的完整按键
 * @param {boolean} isDark - 是否为暗黑模式
 * @param {object} primaryBtn - 主按键数据对象
 * @param {object} badgeBtn - 徽标（次级符号）数据对象
 * @param {object} badgeParams - 特定徽记的字体与位置布局参数
 * @param {object} extraPrimaryParams - 主按键的额外定制参数（如特定大小尺寸 bounds）
 * @returns {object} 组装完毕的完整字母键配置区块与对应的上滑提示属性
 */
local buttonWithBadge(isDark, primaryBtn, badgeBtn, badgeParams={}, extraPrimaryParams={}) =
  newAlphabeticButton(
    primaryBtn.name,
    isDark,
    extraPrimaryParams
    + primaryBtn.params + {
      hintStyle: (if std.objectHas(primaryBtn.params, 'hintStyle') then primaryBtn.params.hintStyle else {})
                 + (if std.objectHas(extraPrimaryParams, 'hintStyle') then extraPrimaryParams.hintStyle else {})
                 + { swipeUpForegroundStyle: badgeBtn.name + 'SwipeUpHintForegroundStyle' },
    }
    + {
      foregroundStyleName: [
        primaryBtn.name + 'ForegroundStyle',
        badgeBtn.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, primaryBtn, extraPrimaryParams)
        + createBadgeForegroundStyle(isDark, badgeBtn, badgeParams),
    },
    needHint=false
  ) + createSwipeUpHintStyle(isDark, badgeBtn);

/**
 * 组合生成同时带上滑/下滑双徽标与双滑动提示的完整按键（数字键盘数字键专用）
 * @param {boolean} isDark - 是否为暗黑模式
 * @param {object} primaryBtn - 主按键数据对象（action/swipeUpAction/swipeDownAction 齐备）
 * @param {object} upBadgeBtn - 上滑内容徽标虚拟按键
 * @param {object} downBadgeBtn - 下滑内容徽标虚拟按键
 * @param {object} upBadgeParams - 上滑徽标的位置与字号参数
 * @param {object} downBadgeParams - 下滑徽标的位置与字号参数
 * @param {object} extraPrimaryParams - 主按键的额外定制参数（如尺寸）
 * @returns {object} 组装完毕的完整按键配置区块与上滑/下滑提示样式
 */
local buttonWithTwoBadges(isDark, primaryBtn, upBadgeBtn, downBadgeBtn, upBadgeParams={}, downBadgeParams={}, extraPrimaryParams={}) =
  newAlphabeticButton(
    primaryBtn.name,
    isDark,
    extraPrimaryParams
    + primaryBtn.params + {
      hintStyle: (if std.objectHas(primaryBtn.params, 'hintStyle') then primaryBtn.params.hintStyle else {})
                 + (if std.objectHas(extraPrimaryParams, 'hintStyle') then extraPrimaryParams.hintStyle else {})
                 + {
                   swipeUpForegroundStyle: upBadgeBtn.name + 'SwipeUpHintForegroundStyle',
                   swipeDownForegroundStyle: downBadgeBtn.name + 'SwipeDownHintForegroundStyle',
                 },
    }
    + {
      foregroundStyleName: [
        primaryBtn.name + 'ForegroundStyle',
        upBadgeBtn.name + 'BadgeForegroundStyle',
        downBadgeBtn.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, primaryBtn, extraPrimaryParams)
        + createBadgeForegroundStyle(isDark, upBadgeBtn, upBadgeParams)
        + createBadgeForegroundStyle(isDark, downBadgeBtn, downBadgeParams),
    },
    needHint=false
  )
  + createSwipeUpHintStyle(isDark, upBadgeBtn)
  + createSwipeDownHintStyle(isDark, downBadgeBtn);

{
  keyboardBackgroundStyleName: keyboardBackgroundStyleName,
  newKeyboardBackgroundStyle: newKeyboardBackgroundStyle,

  alphabeticButtonBackgroundStyleName: alphabeticButtonBackgroundStyleName,
  newAlphabeticButtonBackgroundStyle: newAlphabeticButtonBackgroundStyle,

  newAlphabeticButtonForegroundStyle: newAlphabeticButtonForegroundStyle,
  newAlphabeticButtonSwipeForegroundStyle: newAlphabeticButtonSwipeForegroundStyle,

  newAlphabeticButtonUppercaseForegroundStyle: newAlphabeticButtonUppercaseForegroundStyle,

  alphabeticHintBackgroundStyleName: alphabeticHintBackgroundStyleName,
  newAlphabeticHintBackgroundStyle: newAlphabeticHintBackgroundStyle,

  newAlphabeticButtonHintStyle: newAlphabeticButtonHintStyle,

  systemButtonBackgroundStyleName: systemButtonBackgroundStyleName,
  newSystemButtonBackgroundStyle: newSystemButtonBackgroundStyle,

  disabledButtonBackgroundStyleName: disabledButtonBackgroundStyleName,
  newDisabledButtonBackgroundStyle: newDisabledButtonBackgroundStyle,

  disabledButtonForegroundStyleName: disabledButtonForegroundStyleName,
  newDisabledButtonForegroundStyle: newDisabledButtonForegroundStyle,

  accentButtonBackgroundStyleName: accentButtonBackgroundStyleName,
  newAccentButtonBackgroundStyle: newAccentButtonBackgroundStyle,

  accentButtonForegroundStyleName: accentButtonForegroundStyleName,
  newAccentButtonForegroundStyle: newAccentButtonForegroundStyle,

  newTextSystemButtonForegroundStyle: newTextSystemButtonForegroundStyle,
  newImageSystemButtonForegroundStyle: newImageSystemButtonForegroundStyle,

  newEnterButtonIconForegroundStyles: newEnterButtonIconForegroundStyles,

  newAlphabeticButton: newAlphabeticButton,
  getKeyboardActionText: getKeyboardActionText,

  newSystemButton: newSystemButton,

  newEnterButtonForegroundStyle: newEnterButtonForegroundStyle,
  newCommitCandidateForegroundStyle: newCommitCandidateForegroundStyle,

  newToolbarKeyboardMenuButtonStyle: newToolbarKeyboardMenuButtonStyle,
  newToolbarDismissKeyboardButtonStyle: newToolbarDismissKeyboardButtonStyle,

  createSwipeHintStyle: createSwipeHintStyle,
  createSwipeUpHintStyle: createSwipeUpHintStyle,
  createSwipeDownHintStyle: createSwipeDownHintStyle,
  createButtonForegroundStyle: createButtonForegroundStyle,
  createBadgeForegroundStyle: createBadgeForegroundStyle,
  buttonWithBadge: buttonWithBadge,
  buttonWithTwoBadges: buttonWithTwoBadges,
}
