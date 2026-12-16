// Window global widget - Bottom - Action model

class ActionModel {

  final String text;
  final ActionCharacterModel character;
  final bool isDisabled;
  final void Function () onPress;


  const ActionModel (
    this.text, {
    required this.character,
    this.isDisabled = false,
    required this.onPress
  });

}



enum ActionCharacterModel {

  regular,
  secondary,
  important,
  disabled

}