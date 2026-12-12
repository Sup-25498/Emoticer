import 'package:equatable/equatable.dart';
import 'package:characters/characters.dart';

abstract class FancyTextTransform extends Equatable {
  String get textTransformerName;
  const FancyTextTransform();
  String getTransformedText({required String text});
  @override
  List<Object?> get props => [textTransformerName];
}

class SimpleMappingTextTranform extends FancyTextTransform {
  @override
  final String textTransformerName;
  late final Map<String, String> transformMapping;

  SimpleMappingTextTranform({
    required this.textTransformerName,
    required String fromText,
    required String toText,
  }) {
    final fromCharacters = fromText.characters;
    final toCharacters = toText.characters;
    if (fromCharacters.length != toCharacters.length) {
      throw ArgumentError(
        "For $textTransformerName, fromText "
        "length was ${fromCharacters.length} and "
        "toText length was ${toCharacters.length}",
      );
    }
    transformMapping = Map.fromIterables(
      fromCharacters,
      toCharacters,
    );
  }

  @override
  String getTransformedText({required String text}) {
    final outString = StringBuffer();
    for (final character in text.characters) {
      outString.write(transformMapping[character] ?? character);
    }
    return outString.toString();
  }

  @override
  List<Object?> get props => [
        ...super.props,
        transformMapping,
      ];
}
