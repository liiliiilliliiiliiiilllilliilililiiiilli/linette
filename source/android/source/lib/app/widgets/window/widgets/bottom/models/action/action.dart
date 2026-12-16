// Window global widget - Bottom - Type model

class ActionModel {

  final String text;
  final ActionTypeModel type;
  final bool isDisabled;
  final void Function () onPress;


  const ActionModel (
    this.text, {
    required this.type,
    this.isDisabled = false,
    required this.onPress
  });

}



enum ActionTypeModel {

  regular,
  secondary,
  important,
  disabled

}