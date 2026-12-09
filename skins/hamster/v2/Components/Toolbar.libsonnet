/**
 * Toolbar.libsonnet
 * 候选栏（工具栏）组件：横排候选字和内置候选字筛选面板。
 *
 * 职责：
 *   - 提供 new(isDark, params) 生成候选栏全部配置（高度 / 布局 / 样式）；
 *   - 横排候选词列表及打开筛选面板的按钮。
 *
 * 布局尺寸与候选样式参数来自 Keyboard 常量，基础样式来自 BasicStyle。
 */
local colors = import '../Constants/Colors.libsonnet';
local keyboardParams = import '../Constants/Keyboard.libsonnet';
local basicStyle = import 'BasicStyle.libsonnet';
local utils = import 'Utils.libsonnet';

local toolbarLayout = [
  {
    HStack: {
      subviews: [
        {
          Cell: keyboardParams.keyboard.toolbarKeyboardMenuButton.name,
        },
        {
          Cell: 'spacer',
        },
        {
          Cell: keyboardParams.keyboard.toolbarKeyboardDismissButton.name,
        },
      ],
    },
  },
];


local newCandidateStyle(param={}, isDark=false) =
  utils.extractProperties(
    param,
    [
      'insets',
      'backgroundCornerRadius',
      'indexFontSize',
      'indexFontWeight',
      'textFontSize',
      'textFontWeight',
      'commentFontSize',
      'commentFontWeight',
    ]
  )
  + utils.extractColors(
    param,
    [
      'backgroundColor',
      'separatorColor',
      'highlightBackgroundColor',
      'preferredBackgroundColor',
      'preferredIndexColor',
      'preferredTextColor',
      'preferredCommentColor',
      'indexColor',
      'textColor',
      'commentColor',
    ],
    isDark
  );

local toolbarBackgroundStyleName = basicStyle.keyboardBackgroundStyleName;
local horizontalCandidateBackgroundStyleName = basicStyle.keyboardBackgroundStyleName;

// MARK: - 横排候选字

local horizontalCandidatesCollectionViewName = 'horizontalCandidates';
local expandButtonName = 'expandButton';
local horizontalCandidatesLayout = [
  {
    HStack: {
      subviews: [
        {
          Cell: horizontalCandidatesCollectionViewName,
        },
        {
          Cell: expandButtonName,
        },
      ],
    },
  },
];

local newHorizontalCandidatesCollectionView(isDark=false) = {
  [horizontalCandidatesCollectionViewName]: {
    type: 'horizontalCandidates',
    candidateStyle: 'horizontalCandidateStyle',
  },
  horizontalCandidateStyle: newCandidateStyle(keyboardParams.candidateStyle, isDark),
};

local newExpandButton(isDark) = {
  [expandButtonName]:
    {
      // 展开按钮宽 46 pt，沿用 chevron.down 图标
      size: { width: 46 },
      action: { shortcut: '#candidateFilterPanelToggle' },
    }
    + utils.newForegroundStyle(style=expandButtonName + 'ForegroundStyle'),
  [expandButtonName + 'ForegroundStyle']:
    utils.newSystemImageStyle(keyboardParams.horizontalCandidateStyle.expandButton, isDark),
};


local newCandidateFilterPanelStyle(isDark) =
  local foreground = utils.setColor('textColor', colors.candidateForegroundColor, isDark);
  foreground {
    // 省略面板底色，让 iOS 26 及以上沿用系统键盘背景。
    selected:
      { textColor: colors.candidateForegroundColor.light }
      + utils.setColor('backgroundColor', colors.accentButtonBackgroundColor, isDark),
    pressed:
      foreground
      + utils.setColor('backgroundColor', colors.accentButtonHighlightedBackgroundColor, isDark),
  };


local newToolbar(isDark=false, params={}) =
  {
    toolbarHeight: keyboardParams.toolbar.height,
    toolbarStyle: utils.newBackgroundStyle(style=toolbarBackgroundStyleName),
    toolbarLayout: toolbarLayout,
    spacer: {},
    horizontalCandidatesStyle:
      utils.extractProperties(keyboardParams.horizontalCandidateStyle + params, ['insets'])
      {
        backgroundStyle: horizontalCandidateBackgroundStyleName,
      },
    horizontalCandidatesLayout: horizontalCandidatesLayout,
    candidateFilterPanelStyle: newCandidateFilterPanelStyle(isDark),
    candidateContextMenu: [
      // TODO: 长按候选字菜单
      // {
      //   name: '空格',
      //   action: 'space',
      // },
    ],
  }
  + newHorizontalCandidatesCollectionView(isDark)
  + newExpandButton(isDark)
  + basicStyle.newToolbarKeyboardMenuButtonStyle(isDark)
  + basicStyle.newToolbarDismissKeyboardButtonStyle(isDark);

// 导出
{
  new: newToolbar,
}
