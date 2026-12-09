/**
 * iPadPinyin.libsonnet
 * iPad 拼音键盘（全键盘布局，竖屏 / 横屏）。
 *
 * 职责：提供 new(isDark, isPortrait) 装配完整键盘，
 *       含字母键上下滑动符号徽标、长按变体网格、中英切换与回车主题色。
 *
 * 与 iPhonePinyin 的差异：iPad 使用 doubleLabel 双行标签方案（上/下徽标），
 * 字号与按键宽度占比独立定义；竖屏布局额外包含左侧数字符号区。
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

local normalButtonSize = {
  size: { width: '1.1/16' },
};

local doubleLabelUpParams = {
  center: {
    y: 0.3,
  },
  fontSize: fonts.ipad.button.doubleLabelSmallFontSize,
};

local doubleLabelDownParams = {
  center: {
    y: 0.65,
  },
  fontSize: fonts.ipad.button.doubleLabelSmallFontSize,
};

local leftSystemButtonImageOffset = {
  center: {
    x: 0.25,
    y: 0.6,
  },
};

local rightSystemButtonImageOffset = {
  center: {
    x: 0.75,
    y: 0.6,
  },
};

// 底部徽标参数：用于展示下滑功能的可见字符（如下滑复制/粘贴/Tab）
local swipeDownBadgeParams = {
  center: {
    y: 0.8,
  },
  fontSize: fonts.ipad.button.doubleLabelSmallFontSize,
};

local hintStyle = {
  // hintStyle: {
  //   size: { width: 50, height: 50 },
  // },
};

// 字母键通用装配：无下滑符号时保持原样；有下滑符号时追加底部徽标与下滑提示
local newLetterButton(isDark, btn) =
  local downBtn = swipeDownSymbolButton(btn);
  if downBtn == null then
    basicStyle.newAlphabeticButton(btn.name, isDark, normalButtonSize + btn.params + hintStyle + holdGridFor(btn.name))
  else
    basicStyle.newAlphabeticButton(
      btn.name,
      isDark,
      normalButtonSize + btn.params
      + holdGridFor(btn.name)
      + {
        hintStyle: {
          swipeDownForegroundStyle: downBtn.name + 'SwipeDownHintForegroundStyle',
        },
      }
      + {
        foregroundStyleName: [
          btn.name + 'ForegroundStyle',
          downBtn.name + 'BadgeForegroundStyle',
        ],
      }
      + {
        foregroundStyle: {
          [btn.name + 'ForegroundStyle']:
            basicStyle.newAlphabeticButtonForegroundStyle(isDark, btn.params),
          [downBtn.name + 'BadgeForegroundStyle']:
            basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, downBtn.params + swipeDownBadgeParams),
        },
      }
    ) + basicStyle.createSwipeDownHintStyle(isDark, downBtn);

local candidateInsets = {
  insets: { top: 0, bottom: 0, left: 200, right: 200 },
};

local extraParams(isPortrait) =
  local insets = if isPortrait then params.keyboard.button.backgroundInsets.ipad.portrait else params.keyboard.button.backgroundInsets.ipad.landscape;
  {
    insets: insets,
  };

local firstRowStyleName = 'firstRowStyle';
local firstRowStyle(isPortrait=false) =
  local height = if isPortrait then 55 else 70;
  {
    firstRowStyle: {
      size: { height: height },
    },
  };


local keyboardLayout = {
  keyboardLayout: [
    {
      HStack: {
        style: firstRowStyleName,
        subviews: [
          { Cell: params.keyboard.graveButton.name },
          { Cell: params.keyboard.oneButton.name },
          { Cell: params.keyboard.twoButton.name },
          { Cell: params.keyboard.threeButton.name },
          { Cell: params.keyboard.fourButton.name },
          { Cell: params.keyboard.fiveButton.name },
          { Cell: params.keyboard.sixButton.name },
          { Cell: params.keyboard.sevenButton.name },
          { Cell: params.keyboard.eightButton.name },
          { Cell: params.keyboard.nineButton.name },
          { Cell: params.keyboard.zeroButton.name },
          { Cell: params.keyboard.hyphenButton.name },
          { Cell: params.keyboard.equalButton.name },
          { Cell: params.keyboard.backspaceButton.name },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: params.keyboard.tabButton.name },
          { Cell: params.keyboard.qButton.name },
          { Cell: params.keyboard.wButton.name },
          { Cell: params.keyboard.eButton.name },
          { Cell: params.keyboard.rButton.name },
          { Cell: params.keyboard.tButton.name },
          { Cell: params.keyboard.yButton.name },
          { Cell: params.keyboard.uButton.name },
          { Cell: params.keyboard.iButton.name },
          { Cell: params.keyboard.oButton.name },
          { Cell: params.keyboard.pButton.name },
          { Cell: params.keyboard.leftChineseBracketButton.name },
          { Cell: params.keyboard.rightChineseBracketButton.name },
          { Cell: params.keyboard.ideographicCommaButton.name },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: params.keyboard.asciiModeButton.name },
          { Cell: params.keyboard.aButton.name },
          { Cell: params.keyboard.sButton.name },
          { Cell: params.keyboard.dButton.name },
          { Cell: params.keyboard.fButton.name },
          { Cell: params.keyboard.gButton.name },
          { Cell: params.keyboard.hButton.name },
          { Cell: params.keyboard.jButton.name },
          { Cell: params.keyboard.kButton.name },
          { Cell: params.keyboard.lButton.name },
          { Cell: params.keyboard.chineseSemicolonButton.name },
          { Cell: params.keyboard.leftSingleQuoteButton.name },
          { Cell: params.keyboard.enterButton.name },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: 'left' + params.keyboard.shiftButton.name },
          { Cell: params.keyboard.zButton.name },
          { Cell: params.keyboard.xButton.name },
          { Cell: params.keyboard.cButton.name },
          { Cell: params.keyboard.vButton.name },
          { Cell: params.keyboard.bButton.name },
          { Cell: params.keyboard.nButton.name },
          { Cell: params.keyboard.mButton.name },
          { Cell: params.keyboard.chineseCommaButton.name },
          { Cell: params.keyboard.chinesePeriodButton.name },
          { Cell: params.keyboard.forwardSlashButton.name },
          { Cell: 'right' + params.keyboard.shiftButton.name },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: params.keyboard.otherKeyboardButton.name },
          { Cell: params.keyboard.numericButton.name },
          { Cell: params.keyboard.spaceButton.name },
          { Cell: params.keyboard.numericButton.name },
          { Cell: params.keyboard.dismissButton.name },
        ],
      },
    },
  ],
};


local newKeyLayout(isDark=false, isPortrait=false) =
  local keyboardHeight = if isPortrait then params.keyboard.height.iPad.portrait else params.keyboard.height.iPad.landscape;

  {
    keyboardHeight: keyboardHeight,
    keyboardStyle: utils.newBackgroundStyle(style=basicStyle.keyboardBackgroundStyleName),
  }
  + keyboardLayout
  + firstRowStyle(isPortrait)

  // First Row
  + basicStyle.newAlphabeticButton(
    params.keyboard.graveButton.name,
    isDark,
    normalButtonSize
    + params.keyboard.graveButton.params
    + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.graveButton.name + 'ForegroundStyle',
        params.keyboard.tildeButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.tildeButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.tildeButton.params + doubleLabelUpParams),
        [params.keyboard.graveButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.graveButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.oneButton.name,
    isDark,
    normalButtonSize
    + params.keyboard.oneButton.params
    + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.exclamationMarkButton.name + 'ForegroundStyle',
        params.keyboard.oneButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.exclamationMarkButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.exclamationMarkButton.params + doubleLabelUpParams),
        [params.keyboard.oneButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.oneButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.twoButton.name,
    isDark,
    normalButtonSize
    + params.keyboard.twoButton.params
    + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.atButton.name + 'ForegroundStyle',
        params.keyboard.twoButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.atButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.atButton.params + doubleLabelUpParams),
        [params.keyboard.twoButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.twoButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.threeButton.name,
    isDark,
    normalButtonSize
    + params.keyboard.threeButton.params
    + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.hashButton.name + 'ForegroundStyle',
        params.keyboard.threeButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.hashButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.hashButton.params + doubleLabelUpParams),
        [params.keyboard.threeButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.threeButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.fourButton.name,
    isDark,
    normalButtonSize + params.keyboard.fourButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.dollarButton.name + 'ForegroundStyle',
        params.keyboard.fourButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.dollarButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.dollarButton.params + doubleLabelUpParams),
        [params.keyboard.fourButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.fourButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.fiveButton.name,
    isDark,
    normalButtonSize + params.keyboard.fiveButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.percentButton.name + 'ForegroundStyle',
        params.keyboard.fiveButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.percentButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.percentButton.params + doubleLabelUpParams),
        [params.keyboard.fiveButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.fiveButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.sixButton.name,
    isDark,
    normalButtonSize + params.keyboard.sixButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.caretButton.name + 'ForegroundStyle',
        params.keyboard.sixButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.caretButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.caretButton.params + doubleLabelUpParams),
        [params.keyboard.sixButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.sixButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.sevenButton.name,
    isDark,
    normalButtonSize + params.keyboard.sevenButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.ampersandButton.name + 'ForegroundStyle',
        params.keyboard.sevenButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.ampersandButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.ampersandButton.params + doubleLabelUpParams),
        [params.keyboard.sevenButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.sevenButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.eightButton.name,
    isDark,
    normalButtonSize + params.keyboard.eightButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.asteriskButton.name + 'ForegroundStyle',
        params.keyboard.eightButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.asteriskButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.asteriskButton.params + doubleLabelUpParams),
        [params.keyboard.eightButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.eightButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.nineButton.name,
    isDark,
    normalButtonSize + params.keyboard.nineButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.leftParenthesisButton.name + 'ForegroundStyle',
        params.keyboard.nineButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.leftParenthesisButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.leftParenthesisButton.params + doubleLabelUpParams),
        [params.keyboard.nineButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.nineButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.zeroButton.name,
    isDark,
    normalButtonSize + params.keyboard.zeroButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.rightParenthesisButton.name + 'ForegroundStyle',
        params.keyboard.zeroButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.rightParenthesisButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.rightParenthesisButton.params + doubleLabelUpParams),
        [params.keyboard.zeroButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.zeroButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.hyphenButton.name,
    isDark,
    normalButtonSize + params.keyboard.hyphenButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.emDashButton.name + 'ForegroundStyle',
        params.keyboard.hyphenButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.emDashButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.emDashButton.params + doubleLabelUpParams),
        [params.keyboard.hyphenButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.hyphenButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.equalButton.name,
    isDark,
    normalButtonSize + params.keyboard.equalButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.plusButton.name + 'ForegroundStyle',
        params.keyboard.equalButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.plusButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.plusButton.params + doubleLabelUpParams),
        [params.keyboard.equalButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.equalButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newSystemButton(
    params.keyboard.backspaceButton.name,
    isDark,
    {
      size: { width: '1.7/16' },

    } + rightSystemButtonImageOffset + params.keyboard.backspaceButton.params,
  )

  // Second Row
  + basicStyle.newSystemButton(
    params.keyboard.tabButton.name,
    isDark,
    {
      size: { width: '1.7/16' },
    } + leftSystemButtonImageOffset + params.keyboard.tabButton.params,
  )
  + newLetterButton(isDark, params.keyboard.qButton)
  + newLetterButton(isDark, params.keyboard.wButton)
  + newLetterButton(isDark, params.keyboard.eButton)
  + newLetterButton(isDark, params.keyboard.rButton)
  + newLetterButton(isDark, params.keyboard.tButton)
  + newLetterButton(isDark, params.keyboard.yButton)
  + newLetterButton(isDark, params.keyboard.uButton)
  + newLetterButton(isDark, params.keyboard.iButton)
  + newLetterButton(isDark, params.keyboard.oButton)
  + newLetterButton(isDark, params.keyboard.pButton)
  + basicStyle.newAlphabeticButton(
    params.keyboard.leftChineseBracketButton.name,
    isDark,
    normalButtonSize + params.keyboard.leftChineseBracketButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.leftChineseAngleQuoteButton.name + 'ForegroundStyle',
        params.keyboard.leftChineseBracketButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.leftChineseAngleQuoteButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.leftChineseAngleQuoteButton.params + doubleLabelUpParams),
        [params.keyboard.leftChineseBracketButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.leftChineseBracketButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.rightChineseBracketButton.name,
    isDark,
    normalButtonSize + params.keyboard.rightChineseBracketButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.rightChineseAngleQuoteButton.name + 'ForegroundStyle',
        params.keyboard.rightChineseBracketButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.rightChineseAngleQuoteButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.rightChineseAngleQuoteButton.params + doubleLabelUpParams),
        [params.keyboard.rightChineseBracketButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.rightChineseBracketButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.ideographicCommaButton.name,
    isDark,
    normalButtonSize + params.keyboard.ideographicCommaButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.verticalBarButton.name + 'ForegroundStyle',
        params.keyboard.ideographicCommaButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.verticalBarButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.verticalBarButton.params + doubleLabelUpParams),
        [params.keyboard.ideographicCommaButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.ideographicCommaButton.params + doubleLabelDownParams),
      },
    }
  )

  // three Row
  // 中英切换键在 states 中引用中、英两种前景。
  + basicStyle.newSystemButton(
    params.keyboard.asciiModeButton.name,
    isDark,
    {
      size:
        { width: '3.9/32' },
    } + params.keyboard.asciiModeButton.params
  )
  // 中英切换目标样式，由 PinyinCommon 统一定义
  + pinyinCommon.asciiModeForegroundStyles(isDark)
  + newLetterButton(isDark, params.keyboard.aButton)
  + newLetterButton(isDark, params.keyboard.sButton)
  + newLetterButton(isDark, params.keyboard.dButton)
  + newLetterButton(isDark, params.keyboard.fButton)
  + newLetterButton(isDark, params.keyboard.gButton)
  + newLetterButton(isDark, params.keyboard.hButton)
  + newLetterButton(isDark, params.keyboard.jButton)
  + newLetterButton(isDark, params.keyboard.kButton)
  + newLetterButton(isDark, params.keyboard.lButton)
  + basicStyle.newAlphabeticButton(
    params.keyboard.chineseSemicolonButton.name,
    isDark,
    normalButtonSize + params.keyboard.chineseSemicolonButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.chineseColonButton.name + 'ForegroundStyle',
        params.keyboard.chineseSemicolonButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.chineseColonButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.chineseColonButton.params + doubleLabelUpParams),
        [params.keyboard.chineseSemicolonButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.chineseSemicolonButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.leftSingleQuoteButton.name,
    isDark,
    normalButtonSize + params.keyboard.leftSingleQuoteButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.rightCurlyQuoteButton.name + 'ForegroundStyle',
        params.keyboard.rightSingleQuoteButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.rightCurlyQuoteButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.rightCurlyQuoteButton.params + doubleLabelUpParams),
        [params.keyboard.rightSingleQuoteButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.rightSingleQuoteButton.params + doubleLabelDownParams),
      },
    }
  )
  // 回车键：默认普通系统键外观，主提交型文本框/有预编辑时由通知切换为系统蓝
  + basicStyle.newSystemButton(
    params.keyboard.enterButton.name,
    isDark,
    {
      size: { width: '3.9/32' },
    } + params.keyboard.enterButton.params
  )

  // fourth Row
  + basicStyle.newSystemButton(
    'left' + params.keyboard.shiftButton.name,
    isDark,
    {
      size: { width: '2.5/16' },
    }
    + params.keyboard.shiftButton.params
    + {
      hintStyle: {
        swipeDownForegroundStyle: tabSwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        'left' + params.keyboard.shiftButton.name + 'ForegroundStyle',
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
      basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, tabSwipeDownButton.params + swipeDownBadgeParams),
  }
  + basicStyle.createSwipeDownHintStyle(isDark, tabSwipeDownButton)

  + newLetterButton(isDark, params.keyboard.zButton)
  + newLetterButton(isDark, params.keyboard.xButton)
  + basicStyle.newAlphabeticButton(
    params.keyboard.cButton.name,
    isDark,
    normalButtonSize + params.keyboard.cButton.params
    + holdGridFor(params.keyboard.cButton.name)
    + {
      hintStyle: {
        swipeDownForegroundStyle: copySwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.cButton.name + 'ForegroundStyle',
        copySwipeDownButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.cButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.cButton.params),
        [copySwipeDownButton.name + 'BadgeForegroundStyle']:
          basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, copySwipeDownButton.params + swipeDownBadgeParams),
      },
    }
  ) + basicStyle.createSwipeDownHintStyle(isDark, copySwipeDownButton)
  + basicStyle.newAlphabeticButton(
    params.keyboard.vButton.name,
    isDark,
    normalButtonSize + params.keyboard.vButton.params
    + holdGridFor(params.keyboard.vButton.name)
    + {
      hintStyle: {
        swipeDownForegroundStyle: pasteSwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        params.keyboard.vButton.name + 'ForegroundStyle',
        pasteSwipeDownButton.name + 'BadgeForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.vButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.vButton.params),
        [pasteSwipeDownButton.name + 'BadgeForegroundStyle']:
          basicStyle.newAlphabeticButtonSwipeForegroundStyle(isDark, pasteSwipeDownButton.params + swipeDownBadgeParams),
      },
    }
  ) + basicStyle.createSwipeDownHintStyle(isDark, pasteSwipeDownButton)
  + newLetterButton(isDark, params.keyboard.bButton)
  + newLetterButton(isDark, params.keyboard.nButton)
  + newLetterButton(isDark, params.keyboard.mButton)
  + basicStyle.newAlphabeticButton(
    params.keyboard.chineseCommaButton.name,
    isDark,
    normalButtonSize + params.keyboard.chineseCommaButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.leftBookTitleMarkButton.name + 'ForegroundStyle',
        params.keyboard.chineseCommaButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.leftBookTitleMarkButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.leftBookTitleMarkButton.params + doubleLabelUpParams),
        [params.keyboard.chineseCommaButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.chineseCommaButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.chinesePeriodButton.name,
    isDark,
    normalButtonSize + params.keyboard.chinesePeriodButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.rightBookTitleMarkButton.name + 'ForegroundStyle',
        params.keyboard.chinesePeriodButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.rightBookTitleMarkButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.rightBookTitleMarkButton.params + doubleLabelUpParams),
        [params.keyboard.chinesePeriodButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.chinesePeriodButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.forwardSlashButton.name,
    isDark,
    normalButtonSize + params.keyboard.forwardSlashButton.params + hintStyle
    + {
      foregroundStyleName: [
        params.keyboard.questionMarkButton.name + 'ForegroundStyle',
        params.keyboard.forwardSlashButton.name + 'ForegroundStyle',
      ],
    }
    + {
      foregroundStyle: {
        [params.keyboard.questionMarkButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.questionMarkButton.params + doubleLabelUpParams),
        [params.keyboard.forwardSlashButton.name + 'ForegroundStyle']:
          basicStyle.newAlphabeticButtonForegroundStyle(isDark, params.keyboard.forwardSlashButton.params + doubleLabelDownParams),
      },
    }
  )
  + basicStyle.newSystemButton(
    'right' + params.keyboard.shiftButton.name,
    isDark,
    {
      size: { width: '2.5/16' },
    }
    + params.keyboard.shiftButton.params
    + {
      hintStyle: {
        swipeDownForegroundStyle: tabSwipeDownButton.name + 'SwipeDownHintForegroundStyle',
      },
    }
    + {
      foregroundStyleName: [
        'right' + params.keyboard.shiftButton.name + 'ForegroundStyle',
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
  }


  // five Row
  + basicStyle.newSystemButton(
    params.keyboard.otherKeyboardButton.name,
    isDark,
    {
      size: { width: '1.65/16' },
    }
    + params.keyboard.otherKeyboardButton.params
  )
  + basicStyle.newSystemButton(
    params.keyboard.numericButton.name,
    isDark,
    {
      size: { width: '1.65/16' },
    }
    + params.keyboard.numericButton.params
  )
  + basicStyle.newAlphabeticButton(
    params.keyboard.spaceButton.name,
    isDark,
    params.keyboard.spaceButton.params,
    needHint=false
  )
  + basicStyle.newSystemButton(
    params.keyboard.numericButton.name,
    isDark,
    {
      size: { width: '1.65/16' },
    } + params.keyboard.numericButton.params
  )
  + basicStyle.newSystemButton(
    params.keyboard.dismissButton.name,
    isDark,
    {
      size: { width: '1.65/16' },
    } + params.keyboard.dismissButton.params
  )
;


{
  new(isDark, isPortrait):
    preedit.new(isDark, candidateInsets)
    + toolbar.new(isDark, candidateInsets)
    + basicStyle.newKeyboardBackgroundStyle(isDark)
    + basicStyle.newAlphabeticButtonBackgroundStyle(isDark, extraParams(isPortrait))
    + basicStyle.newAlphabeticButtonHintStyle(isDark)
    + basicStyle.newSystemButtonBackgroundStyle(isDark, extraParams(isPortrait))
    + basicStyle.newAccentButtonBackgroundStyle(isDark)
    + basicStyle.newEnterButtonIconForegroundStyles(isDark)
    + basicStyle.newAlphabeticHintBackgroundStyle(isDark, { cornerRadius: 10 })
    + newKeyLayout(isDark, isPortrait)
    // 长按字母变体网格样式
    + holdSymbols.generateAll(isDark)
    + basicStyle.newCommitCandidateForegroundStyle(isDark, { text: '选定' }),
}
