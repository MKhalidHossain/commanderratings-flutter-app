class GetTopFiveReviewsResponseModel {
  bool? status;
  String? message;
  Data? data;

  GetTopFiveReviewsResponseModel({this.status, this.message, this.data});

  GetTopFiveReviewsResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<TopCommanders>? topCommanders;

  Data({this.topCommanders});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['topCommanders'] != null) {
      topCommanders = <TopCommanders>[];
      json['topCommanders'].forEach((v) {
        topCommanders!.add(TopCommanders.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (topCommanders != null) {
      data['topCommanders'] =
          topCommanders!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TopCommanders {
  String? sId;
  String? name;
  double? yearOfExperience;
  String? serviceBroad;
  String? unit;
  String? base;
  String? rank;
  String? image;
  String? createdAt;
  String? updatedAt;
  double? iV;
  double? sumRating;

  TopCommanders(
      {this.sId,
        this.name,
        this.yearOfExperience,
        this.serviceBroad,
        this.unit,
        this.base,
        this.rank,
        this.image,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.sumRating});

  TopCommanders.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    yearOfExperience = (json['yearOfExperience'] as num?)?.toDouble();
    serviceBroad = json['serviceBroad'];
    unit = json['unit'];
    base = json['base'];
    rank = json['rank'];
    image = json['image'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = (json['__v'] as num?)?.toDouble();
    sumRating = (json['sumRating'] as num?)?.toDouble(); // ✅ fix for int/double
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['yearOfExperience'] = yearOfExperience;
    data['serviceBroad'] = serviceBroad;
    data['unit'] = unit;
    data['base'] = base;
    data['rank'] = rank;
    data['image'] = image;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['sumRating'] = sumRating;
    return data;
  }
}
