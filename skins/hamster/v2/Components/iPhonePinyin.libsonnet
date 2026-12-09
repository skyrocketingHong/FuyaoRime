/**
 * iPhonePinyin.libsonnet
 * iPhone 拼音键盘（26 键，竖屏 / 横屏）。
 *
 * 职责：提供 new(isDark, isPortrait, addSemicolon) 装配完整键盘，
 *       含字母键上滑符号徽标 + 下滑符号提示、长按变体网格、中英切换与回车主题色。
 *
 * 共用部分（滑动快捷虚拟按键、长按网格查询、中英切换样式）由 PinyinCommon 提供；
 * 基础样式与装配函数由 BasicStyle 提供。
 */
local fonts = import '../Constants/Fonts.libsonnet';
local params = import '../Constants/Keyboard.libsonnet';
local holdSymbols = import '../Constants/HoldSymbols.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local pinyinCommon = import 'PinyinCommon.libsonnet';
local preedit = import 'Preedit.libsonnet';
local toolbar = import 'Toolbar.libsonnet';
local utils = import 'Utils.libsonnet';

// 两端拼音键盘共用的滑动快捷虚拟按键、长按网格查询、中英切换样式统一由 PinyinCommon 提供
local holdGridFor = pinyinCommon.holdGridFor;
local swipeDownSymbolButton = pinyinCommon.swipeDownSymbolButton;
local copySwipeDownButton = pinyinCommon.copySwipeDownButton;
local pasteSwipeDownButton = pinyinCommon.pasteSwipeDownButton;
local tabSwipeDownButton = pinyinCommon.tabSwipeDownButton;

local hintStyle = {
  hintStyle: {
    size: { width: 50, height: 50 },
  },
};

local topBadgeLabelUpParams = {
  center: {
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

local leftBadgeLabelUpParams = {
  center: {
    x: 0.25,
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

local rightBadgeLabelUpParams = {
  center: {
    x: 0.75,
    y: 0.2,
  },
  fontSize: fonts.iPhone.button.doubleLabelSmallFontSize,
};

// 底部徽标参数：用于展示下滑功能的可见字符（如下滑复制/粘贴/Tab）
local bottomBadgeLabelDownParams = {
  center: {
    y: 0.8,
  },
  fontSize: fonts.badgeTextChineseFontSize,
};

// 逗号键的上滑/下滑符号徽标虚拟按键（仅用于生成徽标与滑动提示文本）
local commaSwipeUpBadgeButton = { name: 'commaSwipeUpBadgeButton', params: { text: '.' } };
local commaSwipeDownBadgeButton = { name: 'commaSwipeDownBadgeButton', params: { text: '?' } };

// 拼音键盘使用的多层级徽章及各向滑动提示配置代理系列函数
// 所有核心生成逻辑统一交给 basicStyle 进行装配，避免因局部配置冗长导致的文件体积激增
local createSwipeUpHintStyle(isDark, params={}) = basicStyle.createSwipeUpHintStyle(isDark, params);
local createSwipeDownHintStyle(isDark, params={}) = basicStyle.createSwipeDownHintStyle(isDark, params);
local createButtonForegroundStyle(isDark, params={}) = basicStyle.createButtonForegroundStyle(isDark, params);
local createTopBadgeForegroundStyle(isDark, params={}) = basicStyle.createBadgeForegroundStyle(isDark, params, topBadgeLabelUpParams);
local createLeftTopBadgeForegroundStyle(isDark, params={}) = basicStyle.createBadgeForegroundStyle(isDark, params, leftBadgeLabelUpParams);
local createRightTopBadgeForegroundStyle(isDark, params={}) = basicStyle.createBadgeForegroundStyle(isDark, params, rightBadgeLabelUpParams);
local createBottomBadgeForegroundStyle(isDark, params={}) = basicStyle.createBadgeForegroundStyle(isDark, params, bottomBadgeLabelDownParams);

// 字母键通用装配：上滑符号顶部徽标 + 下滑符号底部徽标与提示
local newLetterButton(isDark, btn, upBadgeBtn, extraParams={}) =
  local downBtn = swipeDownSymbolButton(btn);
  basicStyle.newAlphabeticButton(
    btn.name,
    isDark,
    extraParams
    + btn.params {
      hintStyle: hintStyle.hintStyle +
        { swipeUpForegroundStyle: upBadgeBtn.name + 'SwipeUpHintForegroundStyle' }
        + (if downBtn != null then { swipeDownForegroundStyle: downBtn.name + 'SwipeDownHintForegroundStyle' } else {}),
    }
    + holdGridFor(btn.name)
    + {
      foregroundStyleName:
        [btn.name + 'ForegroundStyle', upBadgeBtn.name + 'BadgeForegroundStyle']
        + (if downBtn != null then [downBtn.name + 'BadgeForegroundStyle'] else []),
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, btn)
        + createTopBadgeForegroundStyle(isDark, upBadgeBtn)
        + (if downBtn != null then createBottomBadgeForegroundStyle(isDark, downBtn) else {}),
    }
  )
  + createSwipeUpHintStyle(isDark, upBadgeBtn)
  + (if downBtn != null then createSwipeDownHintStyle(isDark, downBtn) else {});


// 标准26键布局（液态玻璃）：
// - 四排全部使用直接 Cell（不嵌套），保证每排行高一致、键帽高度统一
// - 第二排 a/l 拉伸 + bounds 对齐实现居中缩进观感
// - 第三排 Shift/退格 15% 宽，bounds 对齐两端
// - 第四排恢复原有按键：123、#+=、逗号、空格、中英切换、功能键
local alphabeticKeyboardLayout(addSemicolon = false) = {
  keyboardLayout: [
    {
      HStack: {
        style: 'keyRowStyle',
        subviews: [
          {
            Cell: params.keyboard.qButton.name,
          },
          {
            Cell: params.keyboard.wButton.name,
          },
          {
            Cell: params.keyboard.eButton.name,
          },
          {
            Cell: params.keyboard.rButton.name,
          },
          {
            Cell: params.keyboard.tButton.name,
          },
          {
            Cell: params.keyboard.yButton.name,
          },
          {
            Cell: params.keyboard.uButton.name,
          },
          {
            Cell: params.keyboard.iButton.name,
          },
          {
            Cell: params.keyboard.oButton.name,
          },
          {
            Cell: params.keyboard.pButton.name,
          },
        ],
      },
    },
    {
      HStack: {
        style: 'keyRowStyle',
        subviews: [
          {
            Cell: params.keyboard.aButton.name,
          },
          {
            Cell: params.keyboard.sButton.name,
          },
          {
            Cell: params.keyboard.dButton.name,
          },
          {
            Cell: params.keyboard.fButton.name,
          },
          {
            Cell: params.keyboard.gButton.name,
          },
          {
            Cell: params.keyboard.hButton.name,
          },
          {
            Cell: params.keyboard.jButton.name,
          },
          {
            Cell: params.keyboard.kButton.name,
          },
          {
            Cell: params.keyboard.lButton.name,
          },
          (
            if addSemicolon == true then
              {
                Cell: params.keyboard.semicolonButton.name,
              }
            else {}
          ),
        ],
      },
    },
    {
      HStack: {
        style: 'keyRowStyle',
        subviews: [
          {
            Cell: params.keyboard.shiftButton.name,
          },
          {
            Cell: params.keyboard.zButton.name,
          },
          {
            Cell: params.keyboard.xButton.name,
          },
          {
            Cell: params.keyboard.cButton.name,
          },
          {
            Cell: params.keyboard.vButton.name,
          },
          {
            Cell: params.keyboard.bButton.name,
          },
          {
            Cell: params.keyboard.nButton.name,
          },
          {
            Cell: params.keyboard.mButton.name,
          },
          {
            Cell: params.keyboard.backspaceButton.name,
          },
        ],
      },
    },
    {
      HStack: {
        style: 'keyRowStyle',
        subviews: [
          {
            Cell: params.keyboard.numericButton.name,
          },
          {
            Cell: params.keyboard.symbolicButton.name,
          },
          {
            Cell: params.keyboard.emojiButton.name,
          },
          {
            Cell: params.keyboard.commaButton.name,
          },
          {
            Cell: params.keyboard.spaceButton.name,
          },
          {
            Cell: params.keyboard.asciiModeButton.name,
          },
          {
            Cell: params.keyboard.enterButton.name,
          },
        ],
      },
    },
  ],
};


local newKeyLayout(isDark=false, isPortrait=true, addSemicolon=true) =
  local keyboardHeight = if isPortrait then params.keyboard.height.iPhone.portrait else params.keyboard.height.iPhone.landscape;
  {
    keyboardHeight: keyboardHeight,
    keyboardStyle: utils.newBackgroundStyle(style=basicStyle.keyboardBackgroundStyleName),
  }
  + alphabeticKeyboardLayout(addSemicolon)

  // 行高定义：行高 56 pt（键帽 45 pt + 排间距 11 pt），仅声明尺寸，四排统一
  + {
    keyRowStyle: params.keyboard.keyRowStyle,
  }

  // First Row
  + newLetterButton(isDark, params.keyboard.qButton, params.keyboard.oneButton)

  + newLetterButton(isDark, params.keyboard.wButton, params.keyboard.twoButton)

  + newLetterButton(isDark, params.keyboard.eButton, params.keyboard.threeButton)

  + newLetterButton(isDark, params.keyboard.rButton, params.keyboard.fourButton)

  + newLetterButton(isDark, params.keyboard.tButton, params.keyboard.fiveButton)

  + newLetterButton(isDark, params.keyboard.yButton, params.keyboard.sixButton)

  + newLetterButton(isDark, params.keyboard.uButton, params.keyboard.sevenButton)

  + newLetterButton(isDark, params.keyboard.iButton, params.keyboard.eightButton)

  + newLetterButton(isDark, params.keyboard.oButton, params.keyboard.nineButton)

  + newLetterButton(isDark, params.keyboard.pButton, params.keyboard.zeroButton)

  // Second Row
  + newLetterButton(isDark, params.keyboard.aButton, params.keyboard.graveButton,
    if addSemicolon == false then
      {
        size:
          { width: '168.75/1125' },
        bounds:
          { width: '111/168.75', alignment: 'right' },
      }
    else {})

  + newLetterButton(isDark, params.keyboard.sButton, params.keyboard.forwardSlashButton)

  + newLetterButton(isDark, params.keyboard.dButton, params.keyboard.colonButton)

  + newLetterButton(isDark, params.keyboard.fButton, params.keyboard.semicolonButton)

  + newLetterButton(isDark, params.keyboard.gButton, params.keyboard.leftParenthesisButton)

  + newLetterButton(isDark, params.keyboard.hButton, params.keyboard.rightParenthesisButton)

  + newLetterButton(isDark, params.keyboard.jButton, params.keyboard.tildeButton)

  + newLetterButton(isDark, params.keyboard.kButton, params.keyboard.leftCurlyQuoteButton)

  + newLetterButton(isDark, params.keyboard.lButton, params.keyboard.rightCurlyQuoteButton,
    if addSemicolon == false then
      {
        size:
          { width: '168.75/1125' },
        bounds:
          { width: '111/168.75', alignment: 'left' },
      }
    else {})

  + (
    if addSemicolon == true then
      basicStyle.newAlphabeticButton(
        params.keyboard.semicolonButton.name,
        isDark,
        params.keyboard.semicolonButton.params {
          hintStyle: hintStyle.hintStyle {
            swipeUpForegroundStyle: params.keyboard.colonButton.name + 'SwipeUpHintForegroundStyle',
          },
        }
        + {
          foregroundStyleName: [
            params.keyboard.semicolonButton.name + 'ForegroundStyle',
            params.keyboard.colonButton.name + 'BadgeForegroundStyle',
          ],
        }
        + {
          foregroundStyle:
            createButtonForegroundStyle(isDark, params.keyboard.semicolonButton)
            + createTopBadgeForegroundStyle(isDark, params.keyboard.colonButton),
        }
      ) + createSwipeUpHintStyle(isDark, params.keyboard.colonButton)
    else {}
  )


  // Third Row

  + basicStyle.newSystemButton(
    params.keyboard.shiftButton.name,
    isDark,
    {
      // 15% 宽，可见区域靠左
      size:
        { width: { percentage: 0.15 } },
      bounds:
        { width: '151/168.75', alignment: 'left' },
    }
    + params.keyboard.shiftButton.params
    + {
      hintStyle: hintStyle.hintStyle {
        swipeDownForegroundStyle: tabSwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.shiftButton.name + 'ForegroundStyle',
        tabSwipeDownButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      uppercased: { foregroundStyle: params.keyboard.shiftButton.name + 'UppercasedForegroundStyle' },
    }
    + {
      capsLocked: { foregroundStyle: params.keyboard.shiftButton.name + 'CapsLockedForegroundStyle' },
    }
  )
  + {
    [params.keyboard.shiftButton.name + 'UppercasedForegroundStyle']:
      basicStyle.newImageSystemButtonForegroundStyle(isDark, params.keyboard.shiftButton.uppercasedParams),
    [params.keyboard.shiftButton.name + 'CapsLockedForegroundStyle']:
      basicStyle.newImageSystemButtonForegroundStyle(isDark, params.keyboard.shiftButton.capsLockedParams),
    // 下滑 Tab 的可见标识
    [tabSwipeDownButton.name + 'BadgeForegroundStyle']:
      basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, tabSwipeDownButton.params + bottomBadgeLabelDownParams),
  }
  + createSwipeDownHintStyle(isDark, tabSwipeDownButton)

  + newLetterButton(isDark, params.keyboard.zButton, params.keyboard.atButton)

  + newLetterButton(isDark, params.keyboard.xButton, params.keyboard.periodButton)


  + basicStyle.newAlphabeticButton(
    params.keyboard.cButton.name,
    isDark,
    params.keyboard.cButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.hashButton.name + 'SwipeUpHintForegroundStyle',
        swipeDownForegroundStyle: copySwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + holdGridFor(params.keyboard.cButton.name)
    + {
      foregroundStyleName: [
        params.keyboard.cButton.name + 'ForegroundStyle',
        params.keyboard.hashButton.name + 'BadgeForegroundStyle',
        copySwipeDownButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.cButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.hashButton)
        + createBottomBadgeForegroundStyle(isDark, copySwipeDownButton),
    }
  ) + createSwipeUpHintStyle(isDark, params.keyboard.hashButton)
  + createSwipeDownHintStyle(isDark, copySwipeDownButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.vButton.name,
    isDark,
    params.keyboard.vButton.params {
      hintStyle: hintStyle.hintStyle {
        swipeUpForegroundStyle: params.keyboard.ideographicCommaButton.name + 'SwipeUpHintForegroundStyle',
        swipeDownForegroundStyle: pasteSwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + holdGridFor(params.keyboard.vButton.name)
    + {
      foregroundStyleName: [
        params.keyboard.vButton.name + 'ForegroundStyle',
        params.keyboard.ideographicCommaButton.name + 'BadgeForegroundStyle',
        pasteSwipeDownButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle:
        createButtonForegroundStyle(isDark, params.keyboard.vButton)
        + createTopBadgeForegroundStyle(isDark, params.keyboard.ideographicCommaButton)
        + createBottomBadgeForegroundStyle(isDark, pasteSwipeDownButton),
    },
  ) + createSwipeUpHintStyle(isDark, params.keyboard.ideographicCommaButton)
  + createSwipeDownHintStyle(isDark, pasteSwipeDownButton)

  + newLetterButton(isDark, params.keyboard.bButton, params.keyboard.questionMarkButton)

  + newLetterButton(isDark, params.keyboard.nButton, params.keyboard.exclamationMarkButton)

  + newLetterButton(isDark, params.keyboard.mButton, params.keyboard.ellipsisButton)

  + basicStyle.newSystemButton(
    params.keyboard.backspaceButton.name,
    isDark,
    {
      // 15% 宽，可见区域靠右
      size:
        { width: { percentage: 0.15 } },
      bounds:
        { width: '151/168.75', alignment: 'right' },
    } + params.keyboard.backspaceButton.params,
  )

  // Fourth Row

  + basicStyle.newSystemButton(
    params.keyboard.numericButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.1 } },
    }
    + params.keyboard.numericButton.params
  )

  // 符号键盘切换键（#+=）
  + basicStyle.newSystemButton(
    params.keyboard.symbolicButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.1 } },
    }
    + params.keyboard.symbolicButton.params
  )

  // 表情键：切换到内置 emoji 键盘
  + basicStyle.newSystemButton(
    params.keyboard.emojiButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.1 } },
    }
    + params.keyboard.emojiButton.params
  )

  // 逗号键：主文本 + 上滑「.」顶部徽标 + 下滑「?」底部徽标与提示
  + basicStyle.newSystemButton(
    params.keyboard.commaButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.1 } },
      hintStyle: hintStyle.hintStyle + {
        swipeUpForegroundStyle: commaSwipeUpBadgeButton.name + 'SwipeUpHintForegroundStyle',
        swipeDownForegroundStyle: commaSwipeDownBadgeButton.name + 'SwipeDownHintForegroundStyle',
      },
      foregroundStyleName: [
        params.keyboard.commaButton.name + 'ForegroundStyle',
        commaSwipeUpBadgeButton.name + 'BadgeForegroundStyle',
        commaSwipeDownBadgeButton.name + 'BadgeForegroundStyle',
      ],
    }
    + params.keyboard.commaButton.params
  )
  // 徽标前景样式需显式输出（newSystemButton 不会自动输出 foregroundStyle 参数）
  + createTopBadgeForegroundStyle(isDark, commaSwipeUpBadgeButton)
  + createBottomBadgeForegroundStyle(isDark, commaSwipeDownBadgeButton)
  + createSwipeUpHintStyle(isDark, commaSwipeUpBadgeButton)
  + createSwipeDownHintStyle(isDark, commaSwipeDownBadgeButton)

  + basicStyle.newAlphabeticButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params,
    needHint=false
  )

  // 中英切换键在 states 中引用中、英两种前景。
  + basicStyle.newSystemButton(
    params.keyboard.asciiModeButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.1 } },
    }
    + params.keyboard.asciiModeButton.params
  )
  // 中英切换目标样式，由 PinyinCommon 统一定义
  + pinyinCommon.asciiModeForegroundStyles(isDark)

  // 回车图标随宿主输入框类型和预编辑状态切换。
  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    {
      size:
        { width: { percentage: 0.2 } },
    } + params.keyboard.enterButton.params
  )
;

{
  new(isDark, isPortrait, addSemicolon):
    local insets = if isPortrait then params.keyboard.button.backgroundInsets.iPhone.portrait else params.keyboard.button.backgroundInsets.iPhone.landscape;

    local extraParams = {
      insets: insets,
    };

    preedit.new(isDark)
    + toolbar.new(isDark)
    + basicStyle.newKeyboardBackgroundStyle(isDark)
    + basicStyle.newAlphabeticButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAlphabeticButtonHintStyle(isDark)
    + basicStyle.newSystemButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newAccentButtonBackgroundStyle(isDark, extraParams)
    + basicStyle.newEnterButtonIconForegroundStyles(isDark)
    + basicStyle.newAlphabeticHintBackgroundStyle(isDark, { cornerRadius: 10 })
    + newKeyLayout(isDark, isPortrait, addSemicolon)
    // 长按字母变体网格样式
    + holdSymbols.generateAll(isDark),
}
