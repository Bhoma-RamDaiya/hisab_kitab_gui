class DropDownResponse {
  int? value;
  String? text;
  int? mappingId;
  int? parentId;
  String? secondaryText;

  DropDownResponse({this.value, this.text, this.mappingId, this.parentId, this.secondaryText});

  DropDownResponse.fromJson(Map<String, dynamic> json) {
    final originalText = json['Text'] ?? '';
    final cleanText = originalText.replaceAll(RegExp(r'[\r\n]+'), '').trim();
    value = json['Value'];
    mappingId = json['mappingId'];
    parentId = json['parentId'];
    secondaryText = json['secondaryText'] ?? '';
    text = cleanText.isEmpty ? null : cleanText; // mark as null if blank
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Value'] = this.value;
    data['Text'] = this.text;
    data['mappingId'] = this.mappingId;
    data['parentId'] = this.parentId;
    data['secondaryText'] = this.secondaryText;
    return data;
  }

  @override
  String toString() {
    return '$text';
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DropDownResponse && other.text == text;
  }

  @override
  int get hashCode => Object.hash(value, text);

  static List<DropDownResponse> fromDecodedJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((item) => DropDownResponse.fromJson(item))
        .where((e) => e.text != null)
        .toList();
  }
}
