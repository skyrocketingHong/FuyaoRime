/**
 * Keyboard.libsonnet
 * 键盘全局常量：垂直布局尺寸、候选栏样式与全部按键定义。
 *
 * 分三大区块：
 *   1. 垂直布局尺寸 —— preedit（预编辑栏）/ toolbar（候选栏）/ keyboard（按键区）
 *      的高度与内边距，集中管理，改一处全局生效；
 *   2. 候选栏样式 —— candidateStyle / horizontalCandidateStyle；
 *   3. 按键定义（keyboard.*）—— 26 字母键、数字键、功能键、标点符号键及集合视图。
 *      按键为纯数据（name + params），由 Components 层装配成具体布局。
 *
 * 依赖：颜色引用 Colors，字号引用 Fonts；本文件不含任何具体键盘布局。
 */
local colors = import 'Colors.libsonnet';
local fonts = import 'Fonts.libsonnet';
local symbols = import '../Components/Symbols.libsonnet';

{
  local root = self,

  // ══════════════════════════════════════════════════════
  // MARK: 1. 垂直布局尺寸（预编辑栏 / 候选栏 / 按键区）
  // ══════════════════════════════════════════════════════
  preedit: {
    height: 27,
    insets: {
      top: 2,
      left: 4,
    },
    fontSize: fonts.preeditFontSize,
  },

  toolbar: {
    // 候选栏高度：原 52 pt 的 3/4 = 39 pt，现调整为 46 pt
    height: 46,
  },

  // ══════════════════════════════════════════════════════
  // MARK: 2. 候选栏样式
  // ══════════════════════════════════════════════════════
  candidateStyle: {
    highlightBackgroundColor: colors.candidateHighlightColor,
    preferredBackgroundColor: colors.candidateHighlightColor,
    preferredIndexColor: colors.candidateForegroundColor,
    preferredTextColor: colors.candidateForegroundColor,
    preferredCommentColor: colors.candidateForegroundColor,
    indexColor: colors.candidateForegroundColor,
    textColor: colors.candidateForegroundColor,
    commentColor: colors.candidateForegroundColor,
    indexFontSize: fonts.candidateIndexFontSize,
    // 候选栏序号 / 候选字 / 注释字重统一为全局字重（semibold）
    indexFontWeight: fonts.unifiedFontWeight,
    textFontSize: fonts.candidateTextFontSize,
    textFontWeight: fonts.unifiedFontWeight,
    commentFontSize: fonts.candidateCommentFontSize,
    commentFontWeight: fonts.unifiedFontWeight,
  },

  horizontalCandidateStyle:
    {
      insets: {
        top: 0,
        left: 12,
        bottom: 0,
      },
      // 候选项动态排列，不使用胶囊选中块，分隔线不可见
      backgroundCornerRadius: 0,
      expandButton: {
        systemImageName: 'chevron.down',
        normalColor: colors.toolbarButtonForegroundColor,
        highlightColor: colors.toolbarButtonHighlightedForegroundColor,
        fontSize: fonts.candidateStateButtonFontSize,
      },
    },

  // ══════════════════════════════════════════════════════
  // MARK: 3. 按键区参数与按键定义
  // ══════════════════════════════════════════════════════
  keyboard: {
    height: {
      iPhone: {
        // 液态玻璃布局：四排按键区 = 4 排 × 56 pt 行高（含排间距，键帽 45 pt）
        portrait: 224,
        landscape: 224,
      },
      iPad: {
        portrait: 311,  // 64 * 4 + 55
        landscape: 414,  // 86 * 4 + 70
      },
    },

    // 按键行高：键帽 45 pt + 上下 insets 5.5 pt = 56 pt，排间距 11 pt
    // 仅声明尺寸，不带 buttonStyleType，避免行容器渲染出多余背景
    keyRowStyle: {
      size: { height: 56 },
    },

    button: {
      backgroundInsets: {
        iPhone: {
          // 行高 56 pt 中居中 45 pt 键帽：(56-45)/2 = 5.5
          portrait: { top: 5.5, left: 3, bottom: 5.5, right: 3 },
          landscape: { top: 4, left: 3, bottom: 4, right: 3 },
        },
        ipad: {
          portrait: { top: 3, left: 3, bottom: 3, right: 3 },
          landscape: { top: 4, left: 6, bottom: 4, right: 6 },
        },
      },
    },

    // ── 按键定义（纯数据 name + params，由 Components 层装配）────
    // 第一行字母键 (QWERTY)
    qButton: {
      name: 'qButton',
      params: {
        action: { character: 'q' },
        uppercased: { action: { character: 'Q' } },
        swipeUpAction: { character: '1' },
        swipeDownAction: { symbol: '"' },
      },
    },
    wButton: {
      name: 'wButton',
      params: {
        action: { character: 'w' },
        uppercased: { action: { character: 'W' } },
        swipeUpAction: { character: '2' },
        swipeDownAction: { symbol: '\\' },
      },
    },
    eButton: {
      name: 'eButton',
      params: {
        action: { character: 'e' },
        uppercased: { action: { character: 'E' } },
        swipeUpAction: { character: '3' },
        swipeDownAction: { symbol: '|' },
      },
    },
    rButton: {
      name: 'rButton',
      params: {
        action: { character: 'r' },
        uppercased: { action: { character: 'R' } },
        swipeUpAction: { character: '4' },
        swipeDownAction: { symbol: '[' },
      },
    },
    tButton: {
      name: 'tButton',
      params: {
        action: { character: 't' },
        uppercased: { action: { character: 'T' } },
        swipeUpAction: { character: '5' },
        swipeDownAction: { symbol: ']' },
      },
    },
    yButton: {
      name: 'yButton',
      params: {
        action: { character: 'y' },
        uppercased: { action: { character: 'Y' } },
        swipeUpAction: { character: '6' },
        swipeDownAction: { symbol: '{' },
      },
    },
    uButton: {
      name: 'uButton',
      params: {
        action: { character: 'u' },
        uppercased: { action: { character: 'U' } },
        swipeUpAction: { character: '7' },
        swipeDownAction: { symbol: '}' },
      },
    },
    iButton: {
      name: 'iButton',
      params: {
        action: { character: 'i' },
        uppercased: { action: { character: 'I' } },
        swipeUpAction: { character: '8' },
        swipeDownAction: { symbol: '<' },
      },
    },
    oButton: {
      name: 'oButton',
      params: {
        action: { character: 'o' },
        uppercased: { action: { character: 'O' } },
        swipeUpAction: { character: '9' },
        swipeDownAction: { symbol: '>' },
      },
    },
    pButton: {
      name: 'pButton',
      params: {
        action: { character: 'p' },
        uppercased: { action: { character: 'P' } },
        swipeUpAction: { character: '0' },
        swipeDownAction: { symbol: '¥' },
      },
    },

    // 第二行字母键 (ASDF)
    aButton: {
      name: 'aButton',
      params: {
        action: { character: 'a' },
        uppercased: { action: { character: 'A' } },
        swipeUpAction: { character: '`' },
        swipeDownAction: { symbol: '$' },
      },
    },
    sButton: {
      name: 'sButton',
      params: {
        action: { character: 's' },
        uppercased: { action: { character: 'S' } },
        swipeUpAction: { character: '/' },
        swipeDownAction: { symbol: '&' },
      },
    },
    dButton: {
      name: 'dButton',
      params: {
        action: { character: 'd' },
        uppercased: { action: { character: 'D' } },
        swipeUpAction: { character: ':' },
        swipeDownAction: { symbol: '*' },
      },
    },
    fButton: {
      name: 'fButton',
      params: {
        action: { character: 'f' },
        uppercased: { action: { character: 'F' } },
        swipeUpAction: { character: ';' },
        swipeDownAction: { symbol: '+' },
      },
    },
    gButton: {
      name: 'gButton',
      params: {
        action: { character: 'g' },
        uppercased: { action: { character: 'G' } },
        swipeUpAction: { character: '(' },
        swipeDownAction: { symbol: '=' },
      },
    },
    hButton: {
      name: 'hButton',
      params: {
        action: { character: 'h' },
        uppercased: { action: { character: 'H' } },
        swipeUpAction: { character: ')' },
        swipeDownAction: { symbol: '^' },
      },
    },
    jButton: {
      name: 'jButton',
      params: {
        action: { character: 'j' },
        uppercased: { action: { character: 'J' } },
        swipeUpAction: { character: '~' },
        swipeDownAction: { symbol: '%' },
      },
    },
    kButton: {
      name: 'kButton',
      params: {
        action: { character: 'k' },
        uppercased: { action: { character: 'K' } },
        swipeUpAction: { character: '“' },
        swipeDownAction: { symbol: '·' },
      },
    },

    lButton: {
      name: 'lButton',
      params: {
        action: { character: 'l' },
        uppercased: { action: { character: 'L' } },
        swipeUpAction: { character: '”' },
        swipeDownAction: { symbol: '_' },
      },
    },

    // 第三行字母键 (ZXCV)
    zButton: {
      name: 'zButton',
      params: {
        action: { character: 'z' },
        uppercased: { action: { character: 'Z' } },
        swipeUpAction: { character: '@' },
        swipeDownAction: { symbol: '—' },
      },
    },
    xButton: {
      name: 'xButton',
      params: {
        action: { character: 'x' },
        uppercased: { action: { character: 'X' } },
        // 用 symbol 直接上屏小数点，绕过 RIME 标点转换（character 类型在中文模式会被转成句号）
        swipeUpAction: { symbol: '.' },
        swipeDownAction: { symbol: '×' },
      },
    },
    cButton: {
      name: 'cButton',
      params: {
        action: { character: 'c' },
        uppercased: { action: { character: 'C' } },
        swipeUpAction: { character: '#' },
        swipeDownAction: { shortcut: '#copy' },
      },
    },
    vButton: {
      name: 'vButton',
      params: {
        action: { character: 'v' },
        uppercased: { action: { character: 'V' } },
        swipeUpAction: { character: '、' },
        swipeDownAction: { shortcut: '#paste' },
      },
    },
    bButton: {
      name: 'bButton',
      params: {
        action: { character: 'b' },
        uppercased: { action: { character: 'B' } },
        swipeUpAction: { character: '?' },
        swipeDownAction: { symbol: '÷' },
      },
    },
    nButton: {
      name: 'nButton',
      params: {
        action: { character: 'n' },
        uppercased: { action: { character: 'N' } },
        swipeUpAction: { character: '!' },
        swipeDownAction: { symbol: '±' },
      },
    },
    mButton: {
      name: 'mButton',
      params: {
        action: { character: 'm' },
        uppercased: { action: { character: 'M' } },
        swipeUpAction: { character: '…' },
        swipeDownAction: { symbol: '°' },
      },
    },

    // 数字键
    oneButton: {
      name: 'oneButton',
      params: {
        action: { character: '1' },
        swipeUpAction: { character: '!' },
        // 下滑输入全角数字
        swipeDownAction: { character: '１' },
      },
    },
    twoButton: {
      name: 'twoButton',
      params: {
        action: { character: '2' },
        swipeUpAction: { character: '@' },
        swipeDownAction: { character: '２' },
      },
    },
    threeButton: {
      name: 'threeButton',
      params: {
        action: { character: '3' },
        swipeUpAction: { character: '#' },
        swipeDownAction: { character: '３' },
      },
    },
    fourButton: {
      name: 'fourButton',
      params: {
        action: { character: '4' },
        swipeUpAction: { character: '$' },
        swipeDownAction: { character: '４' },
      },
    },
    fiveButton: {
      name: 'fiveButton',
      params: {
        action: { character: '5' },
        swipeUpAction: { character: '%' },
        swipeDownAction: { character: '５' },
      },
    },
    sixButton: {
      name: 'sixButton',
      params: {
        action: { character: '6' },
        swipeUpAction: { character: '^' },
        swipeDownAction: { character: '６' },
      },
    },
    sevenButton: {
      name: 'sevenButton',
      params: {
        action: { character: '7' },
        swipeUpAction: { character: '&' },
        swipeDownAction: { character: '７' },
      },
    },
    eightButton: {
      name: 'eightButton',
      params: {
        action: { character: '8' },
        swipeUpAction: { character: '*' },
        swipeDownAction: { character: '８' },
      },
    },
    nineButton: {
      name: 'nineButton',
      params: {
        action: { character: '9' },
        swipeUpAction: { character: '(' },
        swipeDownAction: { character: '９' },
      },
    },
    zeroButton: {
      name: 'zeroButton',
      params: {
        action: { character: '0' },
        swipeUpAction: { character: ')' },
        swipeDownAction: { character: '０' },
      },
    },

    // 特殊功能键
    spaceButton: {
      name: 'spaceButton',
      params: {
        action: 'space',
        // swipeUpAction: { shortcut: '#中英切换' },
        swipeUpAction: { shortcut: '#次选上屏' },
      },
    },

    // 表情键使用符号字体中的笑脸图标，不设圆形底色
    emojiButton: {
      name: 'emojiButton',
      params: {
        action: { keyboardType: 'emojis' },
        text: symbols.emoji,
        fontSize: 20,
        fontWeight: 'regular',
      },
    },

    tabButton: {
      name: 'tabButton',
      params: {
        action: 'tab',
        systemImageName: 'arrow.right.to.line',
      },
    },

    backspaceButton: {
      name: 'backspaceButton',
      params: {
        action: 'backspace',
        repeatAction: 'backspace',
        systemImageName: 'delete.left',
        highlightSystemImageName: 'delete.left.fill',
      },
    },

    shiftButton: {
      name: 'shiftButton',
      params: {
        systemImageName: 'shift',
        action: 'shift',
        swipeUpAction: { sendKeys: 'Tab' },
        swipeDownAction: { sendKeys: 'Tab' },
        swipeUpStyle: {
          name: 'shiftButtonSwipeUp',
          params: {
            text: '⇥',
            badgeFontSize: fonts.badgeTextChineseFontSize,
            hintFontSize: fonts.hintTextChineseFontSize,
          },
        },
      },
      uppercasedParams: {
        systemImageName: 'shift.fill',
      },
      capsLockedParams: {
        systemImageName: 'capslock.fill',
      },
    },

    asciiModeButton: {
      name: 'asciiModeButton',
      params: {
        action: { shortcut: '#中英切换' },
        text: symbols.chinese,
        fontSize: 24,
        fontWeight: 'regular',
        // 显式禁用短按气泡；App 的“显示按键气泡”全局设置若开启仍会优先显示。
        hintStyle: {},
        states: [
          {
            when: { rimeOption: 'ascii_mode', value: false },
            backgroundStyle: 'alphabeticButtonBackgroundStyle',
            foregroundStyle: 'asciiModeIsFalseForegroundStyle',
          },
          {
            when: { rimeOption: 'ascii_mode', value: true },
            backgroundStyle: 'alphabeticButtonBackgroundStyle',
            foregroundStyle: 'asciiModeIsTrueForegroundStyle',
          },
        ],
      },
    },

    dismissButton: {
      name: 'dismissButton',
      params: {
        action: 'dismissKeyboard',
        systemImageName: 'keyboard.chevron.compact.down',
      },
    },

    enterButton: {
      name: 'enterButton',
      params: {
        action: 'enter',
        // 使用 SF Symbol 图标替代 $returnKeyType 文字
        systemImageName: 'return',
        swipeUpAction: { shortcut: '#Enter' },
        preediting: {
          backgroundStyle: 'accentButtonBackgroundStyle',
          foregroundStyle: 'enterButtonReturnIconForegroundStyle',
        },
        states: [
          {
            when: { returnKeyType: [1, 3, 5, 7, 10, 11] },
            backgroundStyle: 'accentButtonBackgroundStyle',
            foregroundStyle: 'enterButtonArrowUpForegroundStyle',
          },
          {
            when: { returnKeyType: [2, 6, 8] },
            backgroundStyle: 'accentButtonBackgroundStyle',
            foregroundStyle: 'enterButtonMagnifyingGlassForegroundStyle',
          },
          {
            when: { returnKeyType: [9] },
            backgroundStyle: 'accentButtonBackgroundStyle',
            foregroundStyle: 'enterButtonCheckmarkForegroundStyle',
          },
        ],
      },
    },

    symbolicButton: {
      name: 'symbolicButton',
      params: {
        action: { keyboardType: 'symbolic' },
        text: '#+=',
      },
    },

    pinyinButton: {
      name: 'pinyinButton',
      params: {
        action: { keyboardType: 'pinyin' },
        assetImageName: 'englishState2',
      },
    },

    alphabeticButton: {
      name: 'alphabeticButton',
      params: {
        action: { keyboardType: 'alphabetic' },
        assetImageName: 'chineseState2',
      },
    },

    numericButton: {
      name: 'numericButton',
      params: {
        action: { keyboardType: 'numeric' },
        text: '123',
      },
    },

    otherKeyboardButton: {
      name: 'otherKeyboardButton',
      params: {
        action: 'nextKeyboard',
        systemImageName: 'globe',
      },
    },

    // 标点符号键

    // 连接号(减号)
    hyphenButton: {
      name: 'hyphenButton',
      params: {
        action: { character: '-' },
        swipeUpAction: { character: '——' },
      },
    },
    // 斜杠
    forwardSlashButton: {
      name: 'forwardSlashButton',
      params: {
        action: { character: '/' },
        // swipeUpAction: { character: '?' },
        // swipeDownAction: { shortcut: '#简繁切换' },
        // swipeDownStyle: {
        //   name: 'forwardSlashButtonSwipeDown',
        //   params: {
        //     text: '简繁',
        //     badgeFontSize: fonts.badgeTextChineseFontSize,
        //     hintFontSize: fonts.hintTextChineseFontSize,
        //   },
        // },
      },
    },
    // 冒号
    colonButton: {
      name: 'colonButton',
      params: {
        action: { character: ':' },
      },
    },

    // 中文冒号
    chineseColonButton: {
      name: 'chineseColonButton',
      params: {
        action: { character: '：' },
      },
    },

    // 分号
    semicolonButton: {
      name: 'semicolonButton',
      params: {
        action: { character: ';' },
        swipeUpAction: { character: ':' },
      },
    },

    // 中文分号
    chineseSemicolonButton: {
      name: 'chineseSemicolonButton',
      params: {
        action: { character: '；' },
        swipeUpAction: { symbol: '：' },
      },
    },

    // 左括号
    leftParenthesisButton: {
      name: 'leftParenthesisButton',
      params: {
        action: { character: '(' },
      },
    },

    // 右括号
    rightParenthesisButton: {
      name: 'rightParenthesisButton',
      params: {
        action: { character: ')' },
      },
    },

    // 中文左括号
    leftChineseParenthesisButton: {
      name: 'leftChineseParenthesisButton',
      params: {
        action: { character: '（' },
      },
    },

    // 中文右括号
    rightChineseParenthesisButton: {
      name: 'rightChineseParenthesisButton',
      params: {
        action: { character: '）' },
      },
    },

    // 美元符号
    dollarButton: {
      name: 'dollarButton',
      params: {
        action: { character: '$' },
      },
    },

    // 地址符号
    atButton: {
      name: 'atButton',
      params: {
        action: { character: '@' },
      },
    },

    // “ 双引号(有方向性的引号)
    leftCurlyQuoteButton: {
      name: 'leftCurlyQuoteButton',
      params: {
        action: { character: '“' },
      },
    },
    // ” 双引号(有方向性的引号)
    rightCurlyQuoteButton: {
      name: 'rightCurlyQuoteButton',
      params: {
        action: { character: '”' },
      },
    },
    // " 直引号(没有方向性的引号)
    straightQuoteButton: {
      name: 'straightQuoteButton',
      params: {
        action: { character: '"' },
      },
    },
    chineseCommaButton: {
      name: 'chineseCommaButton',
      params: {
        action: { character: '，' },
        swipeUpAction: { symbol: '《' },
      },
    },
    commaButton: {
      name: 'commaButton',
      params: {
        action: { character: ',' },
        // 上滑输入中文句号，用 symbol 直接上屏
        swipeUpAction: { symbol: '。' },
        // 下滑常用符号：问号
        swipeDownAction: { symbol: '?' },
        // 皮肤不携带 asset 图片资源，改用文本显示逗号
        text: ',',
      },
    },
    chinesePeriodButton: {
      name: 'chinesePeriodButton',
      params: {
        action: { character: '。' },
        swipeUpAction: { symbol: '》' },
      },
    },
    periodButton: {
      name: 'periodButton',
      params: {
        // 用 symbol 直接上屏，绕过 RIME 引擎的标点自动转换，避免中文模式下小数点 . 被转成句号 。
        action: { symbol: '.' },
      },
    },
    // 顿号(只在中文中使用)
    ideographicCommaButton: {
      name: 'ideographicCommaButton',
      params: {
        action: { character: '、' },
        // swipeUpAction: { symbol: '|' },
      },
    },
    // 中文问号
    chineseQuestionMarkButton: {
      name: 'questionMarkButton',
      params: {
        action: { character: '？' },
      },
    },
    // 英文问号
    questionMarkButton: {
      name: 'questionMarkEnButton',
      params: {
        action: { character: '?' },
      },
    },
    // 中文感叹号
    chineseExclamationMarkButton: {
      name: 'chineseExclamationMarkButton',
      params: {
        action: { character: '！' },
      },
    },
    // 英文感叹号
    exclamationMarkButton: {
      name: 'exclamationMarkButton',
      params: {
        action: { character: '!' },
      },
    },
    // ' 直撇号(单引号)
    apostropheButton: {
      name: 'apostropheButton',
      params: {
        action: { character: "'" },
        swipeUpAction: { character: '"' },
      },
    },
    // 中文左单引号(有方向性的单引号)
    leftSingleQuoteButton: {
      name: 'leftSingleQuoteButton',
      params: {
        action: { character: '‘' },
        swipeUpAction: { symbol: '“' },
      },
    },
    // 中文右单引号(有方向性的单引号)
    rightSingleQuoteButton: {
      name: 'rightSingleQuoteButton',
      params: {
        action: { character: '’' },
      },
    },
    // 等号
    equalButton: {
      name: 'equalButton',
      params: {
        action: { character: '=' },
        swipeUpAction: { character: '+' },
      },
    },
    // 乘号
    multiplicationButton: {
      name: 'multiplicationButton',
      params: {
        action: { character: '×' },
      },
    },
    // 除号
    divisionButton: {
      name: 'divisionButton',
      params: {
        action: { character: '÷' },
      },
    },
    // '↓'
    downArrowButton: {
      name: 'downArrowButton',
      params: {
        action: { character: '↓' },
      },
    },
    // '↑'
    upArrowButton: {
      name: 'upArrowButton',
      params: {
        action: { character: '↑' },
      },
    },
    // '←'
    leftArrowButton: {
      name: 'leftArrowButton',
      params: {
        action: { character: '←' },
      },
    },
    // '→'
    rightArrowButton: {
      name: 'rightArrowButton',
      params: {
        action: { character: '→' },
      },
    },


    leftBracketButton: {
      name: 'leftBracketButton',
      params: {
        action: { character: '[' },
      },
    },
    rightBracketButton: {
      name: 'rightBracketButton',
      params: {
        action: { character: ']' },
      },
    },

    // 中文左中括号
    leftChineseBracketButton: {
      name: 'leftChineseBracketButton',
      params: {
        action: { character: '【' },
        swipeUpAction: { symbol: '「' },
      },
    },

    // 中文右中括号
    rightChineseBracketButton: {
      name: 'rightChineseBracketButton',
      params: {
        action: { character: '】' },
        swipeUpAction: { symbol: '」' },
      },
    },

    // 英文左大括号
    leftBraceButton: {
      name: 'leftBraceButton',
      params: {
        action: { character: '{' },
      },
    },

    // 英文右大括号
    rightBraceButton: {
      name: 'rightBraceButton',
      params: {
        action: { character: '}' },
      },
    },

    // 中文左大括号
    leftChineseBraceButton: {
      name: 'leftChineseBraceButton',
      params: {
        action: { character: '｛' },
      },
    },

    // 中文右大括号
    rightChineseBraceButton: {
      name: 'rightChineseBraceButton',
      params: {
        action: { character: '｝' },
      },
    },


    // 井号
    hashButton: {
      name: 'hashButton',
      params: {
        action: { character: '#' },
      },
    },

    // 百分号
    percentButton: {
      name: 'percentButton',
      params: {
        action: { character: '%' },
      },
    },

    // ^符号
    caretButton: {
      name: 'caretButton',
      params: {
        action: { character: '^' },
      },
    },

    // '*' 符号
    asteriskButton: {
      name: 'asteriskButton',
      params: {
        action: { character: '*' },
      },
    },

    // + 符号
    plusButton: {
      name: 'plusButton',
      params: {
        action: { character: '+' },
        swipeUpAction: { character: '=' },
      },
    },

    // _ 符号(下划线)
    underscoreButton: {
      name: 'underscoreButton',
      params: {
        action: { character: '_' },
      },
    },

    // —— 符号(破折号)
    emDashButton: {
      name: 'emDashButton',
      params: {
        action: { character: '—' },
      },
    },

    // \ 符号(反斜杠)
    backslashButton: {
      name: 'backslashButton',
      params: {
        action: { character: '\\' },
      },
    },

    // | 符号(竖线)
    verticalBarButton: {
      name: 'verticalBarButton',
      params: {
        action: { character: '|' },
      },
    },

    // ~ 符号
    tildeButton: {
      name: 'tildeButton',
      params: {
        action: { character: '~' },
      },
    },

    // < 符号(小于号)
    lessThanButton: {
      name: 'lessThanButton',
      params: {
        action: { character: '<' },
      },
    },

    // > 符号(大于号)
    greaterThanButton: {
      name: 'greaterThanButton',
      params: {
        action: { character: '>' },
      },
    },

    // 中文左书名号
    leftBookTitleMarkButton: {
      name: 'leftBookTitleMarkButton',
      params: {
        action: { character: '《' },
      },
    },

    // 中文右书名号
    rightBookTitleMarkButton: {
      name: 'rightBookTitleMarkButton',
      params: {
        action: { character: '》' },
      },
    },

    // € 符号(欧元符号)
    euroButton: {
      name: 'euroButton',
      params: {
        action: { character: '€' },
      },
    },

    // £ 符号(英镑符号)
    poundButton: {
      name: 'poundButton',
      params: {
        action: { character: '£' },
      },
    },

    // 人民币符号
    rmbButton: {
      name: 'rmbButton',
      params: {
        action: { character: '¥' },
      },
    },

    // & 符号(和号)
    ampersandButton: {
      name: 'ampersandButton',
      params: {
        action: { character: '&' },
      },
    },

    // · 中点符号
    middleDotButton: {
      name: 'middleDotButton',
      params: {
        action: { character: '·' },
      },
    },

    // …… 符号(省略号)
    ellipsisButton: {
      name: 'ellipsisButton',
      params: {
        action: { character: '…' },
      },
    },

    // ` 符号(重音符)
    graveButton: {
      name: 'graveButton',
      params: {
        action: { character: '`' },
        // swipeUpAction: { character: '~' },
      },
    },

    // ± 符号(正负号)
    plusMinusButton: {
      name: 'plusMinusButton',
      params: {
        action: { character: '±' },
      },
    },

    // 「 中文左引号
    leftChineseAngleQuoteButton: {
      name: 'leftChineseAngleQuoteButton',
      params: {
        action: { character: '「' },
      },
    },

    // 」 中文右引号
    rightChineseAngleQuoteButton: {
      name: 'rightChineseAngleQuoteButton',
      params: {
        action: { character: '」' },
      },
    },

    toolbarKeyboardMenuButton: {
      name: 'toolbarKeyboardMenuButton',
      params: {
        action: {
          shortcut: '#keyboardMenu',
        },
        // systemImageName: 'house.circle',
        systemImageName: 'command',
      },
    },

    toolbarKeyboardDismissButton: {
      name: 'toolbarKeyboardDismissButton',
      params: {
        action: 'dismissKeyboard',
        systemImageName: 'chevron.down',
      },
    },

    // 返回上一个使用的键盘
    returnLastKeyboardButton: {
      name: 'returnLastKeyboardButton',
      params: {
        text: '返回',
        action: 'returnLastKeyboard',
      },
    },

    // 数字键盘符号列表
    numericSymbolsCollection: {
      name: 'numericSymbolsCollection',
      params: {
        type: 'numericSymbols',
        insets: { top: 8, left: 4, bottom: 4, right: 4 },
        backgroundStyle: 'systemButtonBackgroundStyle',
      },
    },

    // 数字键盘横向时全部部分视图
    numericCategorySymbolCollection: {
      name: 'numericCategorySymbolCollection',
      params: {
        type: 'categorySymbols',
        insets: { top: 4, left: 4, bottom: 4, right: 4 },
        backgroundStyle: 'systemButtonBackgroundStyle',
      },
    },
  },
}
