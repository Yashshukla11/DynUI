class UIComponent {

  final String type;
  final String? url;
  final String? value;

  UIComponent({required this.type, this.url, this.value});


  factory UIComponent.fromJson(Map<String, dynamic> json) {

    return UIComponent(
      type: json['type'],
      url: json['url'],
      value: json['value'],
    );
  }

}