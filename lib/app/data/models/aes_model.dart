class AesModel {
  int? id;
  String? title;
  String? url;
  String? key;
  String? ivector;
  String? encrypt;

  AesModel({this.id, this.title, this.url, this.key, this.ivector, this.encrypt});

  AesModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    url = json['url'];
    key = json['key'];
    ivector = json['ivector'];
    encrypt = json['encrypt'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['url'] = url;
    data['key'] = key;
    data['ivector'] = ivector;
    data['encrypt'] = encrypt;
    return data;
  }

  static List<AesModel> toJsonList(List? data) {
    if (data == null || data.length == 0) return [];
    return data.map((e) => AesModel.fromJson(e)).toList();
  }
}
