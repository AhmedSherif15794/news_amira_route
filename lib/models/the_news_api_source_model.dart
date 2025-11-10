class TheNewsApiSourceModel {
  Meta? meta;
  List<SourcesData>? data;
  ResponseError? error;
  TheNewsApiSourceModel({this.meta, this.data, this.error});

  TheNewsApiSourceModel.fromJson(Map<String, dynamic> json) {
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    error =
        json['error'] != null ? ResponseError.fromJson(json['error']) : null;
    if (json['data'] != null) {
      data = <SourcesData>[];
      json['data'].forEach((v) {
        data!.add(SourcesData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (error != null) {
      data['error'] = error!.toJson();
    }
    return data;
  }
}

class ResponseError {
  String? code;
  String? message;

  ResponseError({this.code, this.message});

  ResponseError.fromJson(Map<String, dynamic> json)
    : this(code: json['code'], message: json['message']);

  Map<String, dynamic> toJson() {
    return {"code": code, "message": message};
  }
}

class Meta {
  int? found;
  int? returned;
  int? limit;
  int? page;

  Meta({this.found, this.returned, this.limit, this.page});

  Meta.fromJson(Map<String, dynamic> json) {
    found = json['found'];
    returned = json['returned'];
    limit = json['limit'];
    page = json['page'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['found'] = found;
    data['returned'] = returned;
    data['limit'] = limit;
    data['page'] = page;
    return data;
  }
}

class SourcesData {
  String? sourceId;
  String? domain;
  String? language;
  String? locale;
  List<String>? categories;

  SourcesData({
    this.sourceId,
    this.domain,
    this.language,
    this.locale,
    this.categories,
  });

  SourcesData.fromJson(Map<String, dynamic> json) {
    sourceId = json['source_id'];
    domain = json['domain'];
    language = json['language'];
    locale = json['locale'];
    categories = json['categories'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['source_id'] = sourceId;
    data['domain'] = domain;
    data['language'] = language;
    data['locale'] = locale;
    data['categories'] = categories;
    return data;
  }
}
