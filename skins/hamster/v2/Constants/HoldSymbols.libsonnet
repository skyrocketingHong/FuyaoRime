/**
 * HoldSymbols.libsonnet
 * 长按字母键弹出变体符号网格（hintSymbolsGridStyle）。
 *
 * 多行布局：拼音声调独占第一行（中文优先选），
 *           Unicode 变体按每行 8 个排列在下方（英文用）。
 * 背景不透明。大写模式自动映射。
 */

local utils = import '../Components/Utils.libsonnet';
local colors = import 'Colors.libsonnet';

// ── 拼音声调变体（仅含拼音四声）────────────────────────────
local pinyinTones = {
  aButton: ['ā', 'á', 'ǎ', 'à'],
  eButton: ['ē', 'é', 'ě', 'è'],
  iButton: ['ī', 'í', 'ǐ', 'ì'],
  oButton: ['ō', 'ó', 'ǒ', 'ò'],
  uButton: ['ū', 'ú', 'ǔ', 'ù'],
  vButton: ['ǖ', 'ǘ', 'ǚ', 'ǜ'],
  nButton: ['ń', 'ň', 'ǹ'],
  mButton: ['ḿ'],
};

// ── Unicode 拉丁扩展变体（不含拼音声调）────────────────────
local unicodeVariants = {
  aButton: ['â', 'ă', 'ä', 'æ', 'ã', 'å', 'ą', 'ǟ', 'ǡ', 'ǻ', 'ạ', 'ả', 'ấ', 'ầ', 'ẩ', 'ẫ', 'ậ', 'ắ', 'ằ', 'ẳ', 'ẵ', 'ặ', 'ȧ', 'ḁ', 'ȁ', 'ȃ'],
  bButton: ['ḃ', 'ḅ', 'ḇ', 'ƀ', 'ɓ'],
  cButton: ['ç', 'ć', 'ĉ', 'ċ', 'č', 'ƈ', 'ȼ', 'ḉ'],
  dButton: ['ď', 'đ', 'ḋ', 'ḍ', 'ḏ', 'ḑ', 'ḓ', 'ɗ', 'ɖ', 'ƌ'],
  eButton: ['ê', 'ë', 'ė', 'ę', 'ĕ', 'ẹ', 'ẻ', 'ẽ', 'ế', 'ề', 'ể', 'ễ', 'ệ', 'ȩ', 'ɇ', 'ḙ', 'ḛ', 'ȅ', 'ȇ'],
  fButton: ['ḟ', 'ƒ'],
  gButton: ['ĝ', 'ğ', 'ġ', 'ģ', 'ǧ', 'ǵ', 'ḡ', 'ǥ', 'ɠ'],
  hButton: ['ĥ', 'ħ', 'ḣ', 'ḥ', 'ḧ', 'ḩ', 'ḫ', 'ẖ'],
  iButton: ['î', 'ï', 'ĩ', 'ĭ', 'į', 'ỉ', 'ị', 'ḭ', 'ḯ', 'ȉ', 'ȋ', 'ɨ'],
  jButton: ['ĵ', 'ǰ', 'ȷ'],
  kButton: ['ķ', 'ǩ', 'ḱ', 'ḳ', 'ḵ', 'ƙ', 'ⱪ'],
  lButton: ['ĺ', 'ľ', 'ļ', 'ŀ', 'ł', 'ḷ', 'ḹ', 'ḻ', 'ḽ', 'ƚ', 'ɫ'],
  mButton: ['ṁ', 'ṃ', 'ɱ'],
  nButton: ['ñ', 'ṅ', 'ņ', 'ṇ', 'ṉ', 'ṋ', 'ɲ', 'ƞ'],
  oButton: ['ô', 'ö', 'ø', 'ő', 'õ', 'œ', 'ŏ', 'ǫ', 'ǭ', 'ǿ', 'ọ', 'ỏ', 'ố', 'ồ', 'ổ', 'ỗ', 'ộ', 'ớ', 'ờ', 'ở', 'ỡ', 'ợ', 'ṍ', 'ṏ', 'ṑ', 'ṓ', 'ȍ', 'ȏ'],
  pButton: ['ṗ', 'ṕ', 'ƥ', 'ᵽ'],
  qButton: ['ʠ'],
  rButton: ['ŕ', 'ř', 'ŗ', 'ȑ', 'ȓ', 'ṙ', 'ṛ', 'ṝ', 'ṟ', 'ɍ', 'ɽ'],
  sButton: ['ß', 'ś', 'ŝ', 'ş', 'š', 'ṡ', 'ṣ', 'ṥ', 'ṧ', 'ṩ', 'ș'],
  tButton: ['ť', 'ţ', 'þ', 'ŧ', 'ṫ', 'ṭ', 'ṯ', 'ṱ', 'ẗ', 'ț', 'ƭ', 'ʈ'],
  uButton: ['û', 'ü', 'ũ', 'ŭ', 'ů', 'ű', 'ų', 'ụ', 'ủ', 'ứ', 'ừ', 'ử', 'ữ', 'ự', 'ṳ', 'ṵ', 'ṷ', 'ṹ', 'ṻ', 'ȕ', 'ȗ', 'ʉ'],
  vButton: ['ü', 'ṽ', 'ṿ', 'ʋ'],
  wButton: ['ẁ', 'ẃ', 'ŵ', 'ẅ', 'ẇ', 'ẉ', 'ẘ'],
  xButton: ['ẋ', 'ẍ'],
  yButton: ['ÿ', 'ý', 'ŷ', 'ẏ', 'ỳ', 'ỵ', 'ỷ', 'ỹ', 'ỽ', 'ẙ', 'ɏ'],
  zButton: ['ż', 'ź', 'ž', 'ẓ', 'ẕ', 'ƶ', 'ɀ', 'ⱬ'],
};

// ── 合并所有按钮名 ─────────────────────────────────────────
local allButtonNames = std.set(
  std.objectFields(pinyinTones) + std.objectFields(unicodeVariants)
);

// ── 大写映射 ──────────────────────────────────────────────
local uppercaseMap = {
  // 拼音声调
  'ā': 'Ā', 'á': 'Á', 'ǎ': 'Ǎ', 'à': 'À',
  'ē': 'Ē', 'é': 'É', 'ě': 'Ě', 'è': 'È',
  'ī': 'Ī', 'í': 'Í', 'ǐ': 'Ǐ', 'ì': 'Ì',
  'ō': 'Ō', 'ó': 'Ó', 'ǒ': 'Ǒ', 'ò': 'Ò',
  'ū': 'Ū', 'ú': 'Ú', 'ǔ': 'Ǔ', 'ù': 'Ù',
  'ǖ': 'Ǖ', 'ǘ': 'Ǘ', 'ǚ': 'Ǚ', 'ǜ': 'Ǜ',
  'ń': 'Ń', 'ň': 'Ň', 'ǹ': 'Ǹ', 'ḿ': 'Ḿ',
  // A 系 Unicode
  'â': 'Â', 'ă': 'Ă', 'ä': 'Ä', 'æ': 'Æ', 'ã': 'Ã', 'å': 'Å', 'ą': 'Ą',
  'ǟ': 'Ǟ', 'ǡ': 'Ǡ', 'ǻ': 'Ǻ',
  'ạ': 'Ạ', 'ả': 'Ả', 'ấ': 'Ấ', 'ầ': 'Ầ', 'ẩ': 'Ẩ', 'ẫ': 'Ẫ', 'ậ': 'Ậ',
  'ắ': 'Ắ', 'ằ': 'Ằ', 'ẳ': 'Ẳ', 'ẵ': 'Ẵ', 'ặ': 'Ặ',
  'ȧ': 'Ȧ', 'ḁ': 'Ḁ', 'ȁ': 'Ȁ', 'ȃ': 'Ȃ',
  // B 系
  'ḃ': 'Ḃ', 'ḅ': 'Ḅ', 'ḇ': 'Ḇ', 'ƀ': 'Ƀ', 'ɓ': 'Ɓ',
  // C 系
  'ç': 'Ç', 'ć': 'Ć', 'ĉ': 'Ĉ', 'ċ': 'Ċ', 'č': 'Č', 'ƈ': 'Ƈ', 'ȼ': 'Ȼ', 'ḉ': 'Ḉ',
  // D 系
  'ď': 'Ď', 'đ': 'Đ', 'ḋ': 'Ḋ', 'ḍ': 'Ḍ', 'ḏ': 'Ḏ', 'ḑ': 'Ḑ', 'ḓ': 'Ḓ', 'ɗ': 'Ɗ', 'ɖ': 'Ɖ', 'ƌ': 'Ƌ',
  // E 系
  'ê': 'Ê', 'ë': 'Ë', 'ė': 'Ė', 'ę': 'Ę', 'ĕ': 'Ĕ', 'ẹ': 'Ẹ',
  'ẻ': 'Ẻ', 'ẽ': 'Ẽ', 'ế': 'Ế', 'ề': 'Ề', 'ể': 'Ể', 'ễ': 'Ễ', 'ệ': 'Ệ',
  'ȩ': 'Ȩ', 'ɇ': 'Ɇ', 'ḙ': 'Ḙ', 'ḛ': 'Ḛ', 'ȅ': 'Ȅ', 'ȇ': 'Ȇ',
  // F 系
  'ḟ': 'Ḟ', 'ƒ': 'Ƒ',
  // G 系
  'ĝ': 'Ĝ', 'ğ': 'Ğ', 'ġ': 'Ġ', 'ģ': 'Ģ', 'ǧ': 'Ǧ', 'ǵ': 'Ǵ', 'ḡ': 'Ḡ', 'ǥ': 'Ǥ', 'ɠ': 'Ɠ',
  // H 系
  'ĥ': 'Ĥ', 'ħ': 'Ħ', 'ḣ': 'Ḣ', 'ḥ': 'Ḥ', 'ḧ': 'Ḧ', 'ḩ': 'Ḩ', 'ḫ': 'Ḫ', 'ẖ': 'Ḧ',
  // I 系
  'î': 'Î', 'ï': 'Ï', 'ĩ': 'Ĩ', 'ĭ': 'Ĭ', 'į': 'Į', 'ỉ': 'Ỉ', 'ị': 'Ị',
  'ḭ': 'Ḭ', 'ḯ': 'Ḯ', 'ȉ': 'Ȉ', 'ȋ': 'Ȋ', 'ɨ': 'Ɨ',
  // J 系
  'ĵ': 'Ĵ', 'ǰ': 'J̌', 'ȷ': 'J',
  // K 系
  'ķ': 'Ķ', 'ǩ': 'Ǩ', 'ḱ': 'Ḱ', 'ḳ': 'Ḳ', 'ḵ': 'Ḵ', 'ƙ': 'Ƙ', 'ⱪ': 'Ⱪ',
  // L 系
  'ĺ': 'Ĺ', 'ľ': 'Ľ', 'ļ': 'Ļ', 'ŀ': 'Ŀ', 'ł': 'Ł', 'ḷ': 'Ḷ', 'ḹ': 'Ḹ', 'ḻ': 'Ḻ', 'ḽ': 'Ḽ', 'ƚ': 'Ƚ', 'ɫ': 'Ɫ',
  // M 系
  'ṁ': 'Ṁ', 'ṃ': 'Ṃ', 'ɱ': 'Ɱ',
  // N 系
  'ñ': 'Ñ', 'ṅ': 'Ṅ', 'ņ': 'Ņ', 'ṇ': 'Ṇ', 'ṉ': 'Ṉ', 'ṋ': 'Ṋ', 'ɲ': 'Ɲ', 'ƞ': 'Ƞ',
  // O 系
  'ô': 'Ô', 'ö': 'Ö', 'ø': 'Ø', 'ő': 'Ő', 'õ': 'Õ', 'œ': 'Œ',
  'ŏ': 'Ŏ', 'ǫ': 'Ǫ', 'ǭ': 'Ǭ', 'ǿ': 'Ǿ',
  'ọ': 'Ọ', 'ỏ': 'Ỏ', 'ố': 'Ố', 'ồ': 'Ồ', 'ổ': 'Ổ', 'ỗ': 'Ỗ', 'ộ': 'Ộ',
  'ớ': 'Ớ', 'ờ': 'Ờ', 'ở': 'Ở', 'ỡ': 'Ỡ', 'ợ': 'Ợ',
  'ṍ': 'Ṍ', 'ṏ': 'Ṏ', 'ṑ': 'Ṑ', 'ṓ': 'Ṓ', 'ȍ': 'Ȍ', 'ȏ': 'Ȏ',
  // P 系
  'ṗ': 'Ṗ', 'ṕ': 'Ṕ', 'ƥ': 'Ƥ', 'ᵽ': 'Ᵽ',
  // Q 系
  'ʠ': 'Ɋ',
  // R 系
  'ŕ': 'Ŕ', 'ř': 'Ř', 'ŗ': 'Ŗ', 'ȑ': 'Ȑ', 'ȓ': 'Ȓ', 'ṙ': 'Ṙ', 'ṛ': 'Ṛ', 'ṝ': 'Ṝ', 'ṟ': 'Ṟ', 'ɍ': 'Ɍ', 'ɽ': 'ɽ',
  // S 系
  'ß': 'ẞ', 'ś': 'Ś', 'ŝ': 'Ŝ', 'ş': 'Ş', 'š': 'Š', 'ṡ': 'Ṡ', 'ṣ': 'Ṣ', 'ṥ': 'Ṥ', 'ṧ': 'Ṧ', 'ṩ': 'Ṩ', 'ș': 'Ș',
  // T 系
  'ť': 'Ť', 'ţ': 'Ţ', 'þ': 'Þ', 'ŧ': 'Ŧ', 'ṫ': 'Ṫ', 'ṭ': 'Ṭ', 'ṯ': 'Ṯ', 'ṱ': 'Ṱ', 'ẗ': 'Ṱ', 'ț': 'Ț', 'ƭ': 'Ƭ', 'ʈ': 'Ʈ',
  // U 系
  'û': 'Û', 'ü': 'Ü', 'ũ': 'Ũ', 'ŭ': 'Ŭ', 'ů': 'Ů', 'ű': 'Ű', 'ų': 'Ų',
  'ụ': 'Ụ', 'ủ': 'Ủ', 'ứ': 'Ứ', 'ừ': 'Ừ', 'ử': 'Ử', 'ữ': 'Ữ', 'ự': 'Ự',
  'ṳ': 'Ṳ', 'ṵ': 'Ṵ', 'ṷ': 'Ṷ', 'ṹ': 'Ṹ', 'ṻ': 'Ṻ', 'ȕ': 'Ȕ', 'ȗ': 'Ȗ', 'ʉ': 'Ʉ',
  // V 系
  'ṽ': 'Ṽ', 'ṿ': 'Ṿ', 'ʋ': 'Ʋ',
  // W 系
  'ẁ': 'Ẁ', 'ẃ': 'Ẃ', 'ŵ': 'Ŵ', 'ẅ': 'Ẅ', 'ẇ': 'Ẇ', 'ẉ': 'Ẉ', 'ẘ': 'W',
  // X 系
  'ẋ': 'Ẋ', 'ẍ': 'Ẍ',
  // Y 系
  'ÿ': 'Ÿ', 'ý': 'Ý', 'ŷ': 'Ŷ', 'ẏ': 'Ẏ', 'ỳ': 'Ỳ', 'ỵ': 'Ỵ', 'ỷ': 'Ỷ', 'ỹ': 'Ỹ', 'ỽ': 'Ỽ', 'ẙ': 'Y', 'ɏ': 'Ɏ',
  // Z 系
  'ż': 'Ż', 'ź': 'Ź', 'ž': 'Ž', 'ẓ': 'Ẓ', 'ẕ': 'Ẕ', 'ƶ': 'Ƶ', 'ɀ': 'Ɀ', 'ⱬ': 'Ⱬ',
};

// ── 样式名称常量 ──────────────────────────────────────────
local selectedBgStyleName = 'holdGridSelectedStyle';
local gridBgStyleName = 'holdGridBackgroundStyle';

local cellSize = { width: 38, height: 42 };
local cellFontSize = 20;
local maxPerRow = 6;  // 每行最多 6 个变体（确保边缘按键也能滑到最后一格）
local moveStepValue = { horizontal: 8, vertical: 12 };  // 高灵敏度，边缘按键也能到达

// ── 将一维数组拆为多行的二维数组 ──────────────────────────
local chunk(arr, size) =
  if std.length(arr) == 0 then
    []
  else
    [std.slice(arr, 0, if std.length(arr) < size then std.length(arr) else size, 1)]
    + chunk(std.slice(arr, size, std.length(arr), 1), size);

// ── 获取按钮对应的长按网格样式名 ────────────────────────────
local gridStyleName(btnName) =
  if std.objectHas(pinyinTones, btnName) || std.objectHas(unicodeVariants, btnName) then
    btnName + 'HoldGrid'
  else
    null;

// ── 获取某按钮的拼音 + Unicode 合并列表 ─────────────────────
local getVariants(btnName) =
  local tones = if std.objectHas(pinyinTones, btnName) then pinyinTones[btnName] else [];
  local unicodes = if std.objectHas(unicodeVariants, btnName) then unicodeVariants[btnName] else [];
  tones + unicodes;

// ── 构建多行 symbolRows 的样式名列表 ───────────────────────
// 拼音声调独占第一行（中文优先选），Unicode 变体按 maxPerRow 排列在下方
local buildSymbolRows(btnName) =
  local tones = if std.objectHas(pinyinTones, btnName) then pinyinTones[btnName] else [];
  local unicodes = if std.objectHas(unicodeVariants, btnName) then unicodeVariants[btnName] else [];
  // 所有变体的一维列表（拼音在前），用于全局索引
  local allChars = tones + unicodes;
  // 拼音声调独占第一行，其后的 Unicode 按行拆分
  local toneRowLen = std.length(tones);
  local totalLen = std.length(allChars);
  // 计算全局索引 i 对应的样式名
  local symFor(i) = btnName + 'HoldSym' + i;
  // 拼音行
  local row0 = if toneRowLen > 0 then [symFor(i) for i in std.range(0, toneRowLen - 1)] else [];
  // Unicode 行
  local uniStart = toneRowLen;
  local uniCount = std.length(unicodes);
  local numUniRows = if uniCount == 0 then 0 else std.floor((uniCount + maxPerRow - 1) / maxPerRow);
  local uniRow(r) =
    local start = uniStart + r * maxPerRow;
    local end = if start + maxPerRow > totalLen then totalLen else start + maxPerRow;
    [symFor(i) for i in std.range(start, end - 1)];
  local uniRows = if numUniRows > 0 then [uniRow(r) for r in std.range(0, numUniRows - 1)] else [];
  // 组合（跳过空行）
  (if std.length(row0) > 0 then [row0] else []) + uniRows;

// ── 生成单个字母的长按样式 ──────────────────────────────────
local generateButtonStyles(isDark, btnName) =
  local variants = getVariants(btnName);
  local gridName = btnName + 'HoldGrid';
  local indices = std.range(0, std.length(variants) - 1);

  local symName(i) = btnName + 'HoldSym' + i;
  local fgName(i) = symName(i) + 'FG';
  local ufgName(i) = symName(i) + 'UppercaseFG';

  local symStyle(i) =
    local char = variants[i];
    local upper = uppercaseMap[char];
    {
      [symName(i)]: {
        foregroundStyle: fgName(i),
        action: { symbol: char },
        uppercased: {
          foregroundStyle: ufgName(i),
          action: { symbol: upper },
        },
      },
      [fgName(i)]: utils.newTextStyle({
        text: char,
        normalColor: colors.standardCalloutForegroundColor,
        highlightColor: colors.standardCalloutForegroundColor,
        fontSize: cellFontSize,
      }, isDark),
      [ufgName(i)]: utils.newTextStyle({
        text: upper,
        normalColor: colors.standardCalloutForegroundColor,
        highlightColor: colors.standardCalloutForegroundColor,
        fontSize: cellFontSize,
      }, isDark),
    };

  // 多行网格：拼音声调第一行 selected(col=0)，Unicode 变体后续行
  local toneCount = if std.objectHas(pinyinTones, btnName) then std.length(pinyinTones[btnName]) else 0;
  local hasTones = toneCount > 0;

  local gridStyle = {
    [gridName]: {
      size: cellSize,
      selected: { row: 0, col: 0 },
      backgroundStyle: gridBgStyleName,
      selectedBackgroundStyle: selectedBgStyleName,
      moveStep: moveStepValue,
      symbolRows: buildSymbolRows(btnName),
    },
  };

  local allSymStyles = std.foldl(
    function(accum, i) accum + symStyle(i),
    indices,
    {}
  );

  gridStyle + allSymStyles;

// ── 生成所有长按样式 ────────────────────────────────────────
local generateAll(isDark) =
  local btnNames = std.objectFields(
    {
      [name]: true
      for name in allButtonNames
    }
  );

  local opaqueBg = {
    light: '#F2F2F7',
    dark: '#1C1C1E',
  };

  local sharedStyles = {
    [gridBgStyleName]: utils.newGeometryStyle({
      normalColor: opaqueBg,
      highlightColor: opaqueBg,
      cornerRadius: 10,
    }, isDark),
    [selectedBgStyleName]: utils.newGeometryStyle({
      normalColor: colors.standardCalloutSelectedBackgroundColor,
      highlightColor: colors.standardCalloutSelectedBackgroundColor,
      cornerRadius: 8,
    }, isDark),
  };

  local allGridStyles = std.foldl(
    function(accum, btnName) accum + generateButtonStyles(isDark, btnName),
    btnNames,
    {}
  );

  sharedStyles + allGridStyles;

// ══ 数字键长按变体 ══════════════════════════════════════════
// 全量 Unicode 数字编码块（15 种，每键最多 15 个变体）
//   汉字 → 大写汉字 → 全角 → 上标 → 下标
//   → 圈码 → 无衬线圈码 → 括号码 → 点码
//   → 实心圆码 → 无衬线实心圆码
//   → 罗马大写 → 罗马小写
//   → 圈汉字 → 括号汉字
local numberVariants = {
  oneButton:   ['一', '壹', '１', '¹', '₁', '①', '➀', '⑴', '⒈', '❶', '➊', 'Ⅰ', 'ⅰ', '㊀', '㈠'],
  twoButton:   ['二', '贰', '２', '²', '₂', '②', '➁', '⑵', '⒉', '❷', '➋', 'Ⅱ', 'ⅱ', '㊁', '㈡'],
  threeButton: ['三', '叁', '３', '³', '₃', '③', '➂', '⑶', '⒊', '❸', '➌', 'Ⅲ', 'ⅲ', '㊂', '㈢'],
  fourButton:  ['四', '肆', '４', '⁴', '₄', '④', '➃', '⑷', '⒋', '❹', '➍', 'Ⅳ', 'ⅳ', '㊃', '㈣'],
  fiveButton:  ['五', '伍', '５', '⁵', '₅', '⑤', '➄', '⑸', '⒌', '❺', '➎', 'Ⅴ', 'ⅴ', '㊄', '㈤'],
  sixButton:   ['六', '陆', '６', '⁶', '₆', '⑥', '➅', '⑹', '⒍', '❻', '➏', 'Ⅵ', 'ⅵ', '㊅', '㈥'],
  sevenButton: ['七', '柒', '７', '⁷', '₇', '⑦', '➆', '⑺', '⒎', '❼', '➐', 'Ⅶ', 'ⅶ', '㊆', '㈦'],
  eightButton: ['八', '捌', '８', '⁸', '₈', '⑧', '➇', '⑻', '⒏', '❽', '➑', 'Ⅷ', 'ⅷ', '㊇', '㈧'],
  nineButton:  ['九', '玖', '９', '⁹', '₉', '⑨', '➈', '⑼', '⒐', '❾', '➒', 'Ⅸ', 'ⅸ', '㊈', '㈨'],
  // 0 无罗马数字和无衬线圈码变体
  zeroButton:  ['零', '０', '⁰', '₀', '⓪', '°'],
};

// 数字键不需要大写映射，所有字符直接使用
local numberGridStyleName(btnName) =
  if std.objectHas(numberVariants, btnName) then
    btnName + 'HoldGrid'
  else
    null;

// 生成单个数字键的长按样式
local generateNumberButtonStyles(isDark, btnName) =
  local variants = numberVariants[btnName];
  local gridName = btnName + 'HoldGrid';
  local indices = std.range(0, std.length(variants) - 1);

  local symName(i) = btnName + 'HoldSym' + i;
  local fgName(i) = symName(i) + 'FG';

  local symStyle(i) =
    local char = variants[i];
    {
      [symName(i)]: {
        foregroundStyle: fgName(i),
        action: { symbol: char },
      },
      [fgName(i)]: utils.newTextStyle({
        text: char,
        normalColor: colors.standardCalloutForegroundColor,
        highlightColor: colors.standardCalloutForegroundColor,
        fontSize: cellFontSize,
      }, isDark),
    };

  local gridStyle = {
    [gridName]: {
      size: cellSize,
      selected: { row: 0, col: 0 },
      backgroundStyle: gridBgStyleName,
      selectedBackgroundStyle: selectedBgStyleName,
      moveStep: moveStepValue,
      symbolRows: chunk([symName(i) for i in indices], maxPerRow),
    },
  };

  local allSymStyles = std.foldl(
    function(accum, i) accum + symStyle(i),
    indices,
    {}
  );

  gridStyle + allSymStyles;

// 生成所有数字键长按样式（复用共享背景）
local generateAllNumbers(isDark) =
  local opaqueBg = { light: '#F2F2F7', dark: '#1C1C1E' };

  local sharedStyles = {
    [gridBgStyleName]: utils.newGeometryStyle({
      normalColor: opaqueBg,
      highlightColor: opaqueBg,
      cornerRadius: 10,
    }, isDark),
    [selectedBgStyleName]: utils.newGeometryStyle({
      normalColor: colors.standardCalloutSelectedBackgroundColor,
      highlightColor: colors.standardCalloutSelectedBackgroundColor,
      cornerRadius: 8,
    }, isDark),
  };

  local btnNames = std.objectFields(numberVariants);
  local allGridStyles = std.foldl(
    function(accum, btnName) accum + generateNumberButtonStyles(isDark, btnName),
    btnNames,
    {}
  );

  sharedStyles + allGridStyles;

{
  generateAll: generateAll,
  generateAllNumbers: generateAllNumbers,
  gridStyleName: gridStyleName,
  numberGridStyleName: numberGridStyleName,
}
