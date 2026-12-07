import 'package:emotic/core/entities/fancy_text_transform.dart';
import 'package:emotic/core/helper_functions.dart';

abstract class FancyTextSource {
  Future<List<FancyTextTransform>> getFancyTextTransforms();
}

class FancyTextSourceHardcoded extends FancyTextSource {
  @override
  Future<List<FancyTextTransform>> getFancyTextTransforms() async {
    return _hardcodedTransforms;
  }
}
// To Make Any KeyName Here Name (lib/pages/fancy_text_page_widgets/fancy_text_widget.dart) :)

class _UppercaseTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Uppercase";
  @override
  String getTransformedText({required String text}) {
    return text.toUpperCase();
  }
}

class _LowercaseTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Lowercase";
  @override
  String getTransformedText({required String text}) {
    return text.toLowerCase();
  }
}

class _AlternativeCaseTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Alternativecase";
  @override
  String getTransformedText({required String text}) {
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i % 2 == 0) {
        outStringBuffer.write(text[i].toLowerCase());
      } else {
        outStringBuffer.write(text[i].toUpperCase());
      }
    }
    return outStringBuffer.toString();
  }
}

class _StrikeThroughTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Strikethrough";
  @override
  String getTransformedText({required String text}) {
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      outStringBuffer.write(text[i]);
      outStringBuffer.write("\u0336");
    }
    return outStringBuffer.toString();
  }
}

class _SlashThroughTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Slashthrough";
  @override
  String getTransformedText({required String text}) {
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      outStringBuffer.write(text[i]);
      outStringBuffer.write("\u0337");
    }
    return outStringBuffer.toString();
  }
}

class _UnderlineTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Underline";
  @override
  String getTransformedText({required String text}) {
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      outStringBuffer.write(text[i]);
      outStringBuffer.write("\u0332");
    }
    return outStringBuffer.toString();
  }
}

class _DoubleUnderlineTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_DoubleUnderline";
  @override
  String getTransformedText({required String text}) {
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      outStringBuffer.write(text[i]);
      outStringBuffer.write("\u0333");
    }
    return outStringBuffer.toString();
  }
}

class _OverlineTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Overline";
  @override
  String getTransformedText({required String text}) {
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      outStringBuffer.write(text[i]);
      outStringBuffer.write("\u0305");
    }
    return outStringBuffer.toString();
  }
}

class _UpsideDownTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_UpsideDown";
  @override
  String getTransformedText({required String text}) {
    final tempTransform = SimpleMappingTextTranform(
        textTransformerName: "Upside down",
        fromText: "$_lowerCaseEnglish.?\"'!^&`_",
        toText: "ɐqɔpǝɟƃɥᴉɾʞlɯuodbɹsʇnʌʍxʎz˙¿,,¡v⅋,‾");
    final outStringBuffer = StringBuffer();
    for (int i = text.length - 1; i >= 0; i--) {
      outStringBuffer.write(
        tempTransform.getTransformedText(
          text: text[i].toLowerCase(),
        ),
      );
    }
    return outStringBuffer.toString();
  }
}

class _CursedTransform extends FancyTextTransform {
  @override
  String get textTransformerName => "fancyText_Cursed";
  @override
  String getTransformedText({required String text}) {
    final cursedLevel = 3;
    final outStringBuffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final diacritics = getRandomChoice(
        items: _cursedDiacritics,
        n: cursedLevel,
        withReplacement: false,
      );
      outStringBuffer.write(text[i]);
      outStringBuffer.writeAll(diacritics);
    }
    return outStringBuffer.toString();
  }
}

const _lowerCaseEnglish = "abcdefghijklmnopqrstuvwxyz";
const _upperCaseEnglish = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
const _numbers = "0123456789";
final _symbols = r"""`~!@#$%^&*()-_+={}[]|\:;"'<>,.?/""";
const _englishCharsAndNumbers = "$_lowerCaseEnglish$_upperCaseEnglish$_numbers";
final _hardcodedTransforms = <FancyTextTransform>[
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Superscript",
    fromText: "$_englishCharsAndNumbers.,",
    toText: "ᵃᵇᶜᵈᵉᶠᵍʰⁱʲᵏˡᵐⁿᵒᵖ𐞥ʳˢᵗᵘᵛʷˣʸᶻ"
        "ᴬᴮꟲᴰᴱꟳᴳᴴᴵᴶᴷᴸᴹᴺᴼᴾꟴᴿˢᵀᵁⱽᵂˣʸᶻ"
        "⁰¹²³⁴⁵⁶⁷⁸⁹·⸴",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_SmallCaps",
    fromText: _lowerCaseEnglish,
    toText: "ᴀʙᴄᴅᴇꜰɢʜɪᴊᴋʟᴍɴᴏᴘQʀꜱᴛᴜᴠᴡxʏᴢ",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Monospace",
    fromText: _englishCharsAndNumbers,
    toText: "𝚊𝚋𝚌𝚍𝚎𝚏𝚐𝚑𝚒𝚓𝚔𝚕𝚖𝚗𝚘𝚙𝚚𝚛𝚜𝚝𝚞𝚟𝚠𝚡𝚢𝚣"
        "𝙰𝙱𝙲𝙳𝙴𝙵𝙶𝙷𝙸𝙹𝙺𝙻𝙼𝙽𝙾𝙿𝚀𝚁𝚂𝚃𝚄𝚅𝚆𝚇𝚈𝚉"
        "𝟶𝟷𝟸𝟹𝟺𝟻𝟼𝟽𝟾𝟿",
  ),
  _LowercaseTransform(),
  _UppercaseTransform(),
  _AlternativeCaseTransform(),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Vaporwave",
    fromText: "$_englishCharsAndNumbers$_symbols ",
    toText: "ａｂｃｄｅｆｇｈｉｊｋｌｍｎｏｐｑｒｓｔｕｖｗｘｙｚ"
        "ＡＢＣＤＥＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴＵＶＷＸＹＺ"
        "０１２３４５６７８９"
        "｀～！＠＃＄％＾＆＊（）－＿＋＝｛｝［］｜＼：；＂＇＜＞，．？／ ",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Cursive",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝒶𝒷𝒸𝒹ℯ𝒻ℊ𝒽𝒾𝒿𝓀𝓁𝓂𝓃ℴ𝓅𝓆𝓇𝓈𝓉𝓊𝓋𝓌𝓍𝓎𝓏"
        "𝒜ℬ𝒞𝒟ℰℱ𝒢ℋℐ𝒥𝒦ℒℳ𝒩𝒪𝒫𝒬ℛ𝒮𝒯𝒰𝒱𝒲𝒳𝒴𝒵",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_BoldCursive",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝓪𝓫𝓬𝓭𝓮𝓯𝓰𝓱𝓲𝓳𝓴𝓵𝓶𝓷𝓸𝓹𝓺𝓻𝓼𝓽𝓾𝓿𝔀𝔁𝔂𝔃"
        "𝓐𝓑𝓒𝓓𝓔𝓕𝓖𝓗𝓘𝓙𝓚𝓛𝓜𝓝𝓞𝓟𝓠𝓡𝓢𝓣𝓤𝓥𝓦𝓧𝓨𝓩",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Fraktur",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝔞𝔟𝔠𝔡𝔢𝔣𝔤𝔥𝔦𝔧𝔨𝔩𝔪𝔫𝔬𝔭𝔮𝔯𝔰𝔱𝔲𝔳𝔴𝔵𝔶𝔷"
        "𝔄𝔅ℭ𝔇𝔈𝔉𝔊ℌℑ𝔍𝔎𝔏𝔐𝔑𝔒𝔓𝔔ℜ𝔖𝔗𝔘𝔙𝔚𝔛𝔜ℨ",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_BoldFraktur",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝖆𝖇𝖈𝖉𝖊𝖋𝖌𝖍𝖎𝖏𝖐𝖑𝖒𝖓𝖔𝖕𝖖𝖗𝖘𝖙𝖚𝖛𝖜𝖝𝖞𝖟"
        "𝕬𝕭𝕮𝕯𝕰𝕱𝕲𝕳𝕴𝕵𝕶𝕷𝕸𝕹𝕺𝕻𝕼𝕽𝕾𝕿𝖀𝖁𝖂𝖃𝖄𝖅",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_ItalicSerif",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝑎𝑏𝑐𝑑𝑒𝑓𝑔ℎ𝑖𝑗𝑘𝑙𝑚𝑛𝑜𝑝𝑞𝑟𝑠𝑡𝑢𝑣𝑤𝑥𝑦𝑧"
        "𝐴𝐵𝐶𝐷𝐸𝐹𝐺𝐻𝐼𝐽𝐾𝘓𝑀𝑁𝑂𝑃𝑄𝑅𝑆𝑇𝑈𝑉𝑊𝑋𝑌𝑍",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_BoldItalicSerif",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝒂𝒃𝒄𝒅𝒆𝒇𝒈𝒉𝒊𝒋𝒌𝒍𝒎𝒏𝒐𝒑𝒒𝒓𝒔𝒕𝒖𝒗𝒘𝒙𝒚𝒛"
        "𝑨𝑩𝑪𝑫𝑬𝑭𝑮𝑯𝑰𝑱𝑲𝘓𝑴𝑵𝑶𝑷𝑸𝑹𝑺𝑻𝑼𝑽𝑾𝑿𝒀𝒁",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_BoldSerif",
    fromText: _englishCharsAndNumbers,
    toText: "𝐚𝐛𝐜𝐝𝐞𝐟𝐠𝐡𝐢𝐣𝐤𝐥𝐦𝐧𝐨𝐩𝐪𝐫𝐬𝐭𝐮𝐯𝐰𝐱𝐲𝐳"
        "𝐀𝐁𝐂𝐃𝐄𝐅𝐆𝐇𝐈𝐉𝐊𝘓𝐌𝐍𝐎𝐏𝐐𝐑𝐒𝐓𝐔𝐕𝐖𝐗𝐘𝐙"
        "𝟎𝟏𝟐𝟑𝟒𝟓𝟔𝟕𝟖𝟗",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Sans",
    fromText: _englishCharsAndNumbers,
    toText: "𝖺𝖻𝖼𝖽𝖾𝖿𝗀𝗁𝗂𝗃𝗄𝗅𝗆𝗇𝗈𝗉𝗊𝗋𝗌𝗍𝗎𝗏𝗐𝗑𝗒𝗓"
        "𝖠𝖡𝖢𝖣𝖤𝖥𝖦𝖧𝖨𝖩𝖪𝖫𝖬𝖭𝖮𝖯𝖰𝖱𝖲𝖳𝖴𝖵𝖶𝖷𝖸𝖹"
        "𝟢𝟣𝟤𝟥𝟦𝟧𝟨𝟩𝟪𝟫",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_ItalicSans",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝘢𝘣𝘤𝘥𝘦𝘧𝘨𝘩𝘪𝘫𝘬𝘭𝘮𝘯𝘰𝘱𝘲𝘳𝘴𝘵𝘶𝘷𝘸𝘹𝘺𝘻"
        "𝘈𝘉𝘊𝘋𝘌𝘍𝘎𝘏𝘐𝘑𝘒𝘓𝘔𝘕𝘖𝘗𝘘𝘙𝘚𝘛𝘜𝘝𝘞𝘟𝘠𝘡",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_BlackboardBold",
    fromText: _englishCharsAndNumbers,
    toText: "𝕒𝕓𝕔𝕕𝕖𝕗𝕘𝕙𝕚𝕛𝕜𝕝𝕞𝕟𝕠𝕡𝕢𝕣𝕤𝕥𝕦𝕧𝕨𝕩𝕪𝕫"
        "𝔸𝔹ℂ𝔻𝔼𝔽𝔾ℍ𝕀𝕁𝕂𝕃𝕄ℕ𝕆ℙℚℝ𝕊𝕋𝕌𝕍𝕎𝕏𝕐ℤ"
        "𝟘𝟙𝟚𝟛𝟜𝟝𝟞𝟟𝟠𝟡",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_OutlinedCircle",
    fromText: _englishCharsAndNumbers,
    toText: "ⓐⓑⓒⓓⓔⓕⓖⓗⓘⓙⓚⓛⓜⓝⓞⓟⓠⓡⓢⓣⓤⓥⓦⓧⓨⓩ"
        "ⒶⒷⒸⒹⒺⒻⒼⒽⒾⒿⓀⓁⓂⓃⓄⓅⓆⓇⓈⓉⓊⓋⓌⓍⓎⓏ"
        "⓪①②③④⑤⑥⑦⑧⑨",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_FilledCircle",
    fromText: _englishCharsAndNumbers,
    toText: "${'🅐🅑🅒🅓🅔🅕🅖🅗🅘🅙🅚🅛🅜🅝🅞🅟🅠🅡🅢🅣🅤🅥🅦🅧🅨🅩' * 2}"
        "⓿❶❷❸❹❺❻❼❽❾",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_BlackboardBold",
    fromText: _englishCharsAndNumbers,
    toText: "𝕒𝕓𝕔𝕕𝕖𝕗𝕘𝕙𝕚𝕛𝕜𝕝𝕞𝕟𝕠𝕡𝕢𝕣𝕤𝕥𝕦𝕧𝕨𝕩𝕪𝕫"
        "𝔸𝔹ℂ𝔻𝔼𝔽𝔾ℍ𝕀𝕁𝕂𝕃𝕄ℕ𝕆ℙℚℝ𝕊𝕋𝕌𝕍𝕎𝕏𝕐ℤ"
        "𝟘𝟙𝟚𝟛𝟜𝟝𝟞𝟟𝟠𝟡",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_ItalicBold",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "𝙖𝙗𝙘𝙙𝙚𝙛𝙜𝙝𝙞𝙟𝙠𝙡𝙢𝙣𝙤𝙥𝙦𝙧𝙨𝙩𝙪𝙫𝙬𝙭𝙮𝙯"
        "𝘼𝘽𝘾𝘿𝙀𝙁𝙂𝙃𝙄𝙅𝙆𝙇𝙈𝙉𝙊𝙋𝙌𝙍𝙎𝙏𝙐𝙑𝙒𝙓𝙔𝙕",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Bold",
    fromText: _englishCharsAndNumbers,
    toText: "𝗮𝗯𝗰𝗱𝗲𝗳𝗴𝗵𝗶𝗷𝗸𝗹𝗺𝗻𝗼𝗽𝗾𝗿𝘀𝘁𝘂𝘃𝘄𝘅𝘆𝘇"
        "𝗔𝗕𝗖𝗗𝗘𝗙𝗚𝗛𝗜𝗝𝗞𝗟𝗠𝗡𝗢𝗣𝗤𝗥𝗦𝗧𝗨𝗩𝗪𝗫𝗬𝗭"
        "𝟬𝟭𝟮𝟯𝟰𝟱𝟲𝟳𝟴𝟵",
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_OutlinedSquared",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "🄰🄱🄲🄳🄴🄵🄶🄷🄸🄹🄺🄻🄼🄽🄾🄿🅀🅁🅂🅃🅄🅅🅆🅇🅈🅉" * 2,
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_FilledSquared",
    fromText: "$_lowerCaseEnglish$_upperCaseEnglish",
    toText: "🅰🅱🅲🅳🅴🅵🅶🅷🅸🅹🅺🅻🅼🅽🅾🅿🆀🆁🆂🆃🆄🆅🆆🆇🆈🆉" * 2,
  ),
  SimpleMappingTextTranform(
    textTransformerName: "fancyText_Parenthesized",
    fromText: _englishCharsAndNumbers,
    toText: "⒜⒝⒞⒟⒠⒡⒢⒣⒤⒥⒦⒧⒨⒩⒪⒫⒬⒭⒮⒯⒰⒱⒲⒳⒴⒵"
        "🄐🄑🄒🄓🄔🄕🄖🄗🄘🄙🄚🄛🄜🄝🄞🄟🄠🄡🄢🄣🄤🄥🄦🄧🄨🄩"
        "0⑴⑵⑶⑷⑸⑹⑺⑻⑼",
  ),
  _StrikeThroughTransform(),
  _SlashThroughTransform(),
  _UnderlineTransform(),
  _DoubleUnderlineTransform(),
  _OverlineTransform(),
  _UpsideDownTransform(),
  _CursedTransform(),
];

const _cursedDiacritics = [
  '̀',
  '́',
  '̂',
  '̃',
  '̄',
  '̅',
  '̆',
  '̇',
  '̈',
  '̉',
  '̊',
  '̋',
  '̌',
  '̍',
  '̎',
  '̏',
  '̐',
  '̑',
  '̒',
  '̓',
  '̔',
  '̕',
  '̖',
  '̗',
  '̘',
  '̙',
  '̚',
  '̛',
  '̜',
  '̝',
  '̞',
  '̟',
  '̠',
  '̡',
  '̢',
  '̣',
  '̤',
  '̥',
  '̦',
  '̧',
  '̨',
  '̩',
  '̪',
  '̫',
  '̬',
  '̭',
  '̮',
  '̯',
  '̰',
  '̱',
  '̲',
  '̳',
  '̴',
  '̵',
  '̶',
  '̷',
  '̸',
  '̹',
  '̺',
  '̻',
  '̼',
  '̽',
  '̾',
  '̿',
  '̀',
  '́',
  '͂',
  '̓',
  '̈́',
  'ͅ',
  '͆',
  '͇',
  '͈',
  '͉',
  '͊',
  '͋',
  '͌',
  '͍',
  '͎',
  '͏',
  '͐',
  '͑',
  '͒',
  '͓',
  '͔',
  '͕',
  '͖',
  '͗',
  '͘',
  '͙',
  '͚',
  '͛',
  '͜',
  '͝',
  '͞',
  '͟',
  '͠',
  '͡',
  '͢',
  'ͣ',
  'ͤ',
  'ͥ',
  'ͦ',
  'ͧ',
  'ͨ',
  'ͩ',
  'ͪ',
  'ͫ',
  'ͬ',
  'ͭ',
  'ͮ',
  'ͯ',
  '᪰',
  '᪱',
  '᪲',
  '᪳',
  '᪴',
  '᪵',
  '᪶',
  '᪷',
  '᪸',
  '᪹',
  '᪺',
  '᪻',
  '᪼',
  '᪽',
  '',
  '᷀',
  '᷁',
  '᷂',
  '᷃',
  '᷄',
  '᷅',
  '᷆',
  '᷇',
  '᷈',
  '᷉',
  '᷊',
  '᷋',
  '᷌',
  '᷍',
  '᷎',
  '᷏',
  '᷐',
  '᷑',
  '᷒',
  'ᷓ',
  'ᷔ',
  'ᷕ',
  'ᷖ',
  'ᷗ',
  'ᷘ',
  'ᷙ',
  'ᷚ',
  'ᷛ',
  'ᷜ',
  'ᷝ',
  'ᷞ',
  'ᷟ',
  'ᷠ',
  'ᷡ',
  'ᷢ',
  'ᷣ',
  'ᷤ',
  'ᷥ',
  'ᷦ',
  'ᷧ',
  'ᷨ',
  'ᷩ',
  'ᷪ',
  'ᷫ',
  'ᷬ',
  'ᷭ',
  'ᷮ',
  'ᷯ',
  'ᷰ',
  'ᷱ',
  'ᷲ',
  'ᷳ',
  'ᷴ',
  '᷵',
  '᷻',
  '᷼',
  '᷽',
  '᷾',
  '᷿',
];
