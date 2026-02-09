class ProfileModel {
  bool success;
  String message;
  Data data;

  ProfileModel({
    required this.success,
    required this.message,
    required this.data,
  });

  ProfileModel copyWith({bool? success, String? message, Data? data}) =>
      ProfileModel(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    success: json["success"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  User user;
  Photos photos;
  Places places;
  Travelogue travelogue;

  Data({
    required this.user,
    required this.photos,
    required this.places,
    required this.travelogue,
  });

  Data copyWith({
    User? user,
    Photos? photos,
    Places? places,
    Travelogue? travelogue,
  }) => Data(
    user: user ?? this.user,
    photos: photos ?? this.photos,
    places: places ?? this.places,
    travelogue: travelogue ?? this.travelogue,
  );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: User.fromJson(json["user"]),
    photos: Photos.fromJson(json["photos"]),
    places: Places.fromJson(json["places"]),
    travelogue: Travelogue.fromJson(json["travelogue"]),
  );

  Map<String, dynamic> toJson() => {
    "user": user.toJson(),
    "photos": photos.toJson(),
    "places": places.toJson(),
    "travelogue": travelogue.toJson(),
  };
}

class Photos {
  List<PhotosDatum> data;
  Pagination pagination;

  Photos({required this.data, required this.pagination});

  Photos copyWith({List<PhotosDatum>? data, Pagination? pagination}) => Photos(
    data: data ?? this.data,
    pagination: pagination ?? this.pagination,
  );

  factory Photos.fromJson(Map<String, dynamic> json) => Photos(
    data: List<PhotosDatum>.from(
      json["data"].map((x) => PhotosDatum.fromJson(x)),
    ),
    pagination: Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "pagination": pagination.toJson(),
  };
}

class PhotosDatum {
  int id;
  String media;
  String thumb;
  String placeName;
  String cityName;
  State stateName;

  PhotosDatum({
    required this.id,
    required this.media,
    required this.thumb,
    required this.placeName,
    required this.cityName,
    required this.stateName,
  });

  PhotosDatum copyWith({
    int? id,
    String? media,
    String? thumb,
    String? placeName,
    String? cityName,
    State? stateName,
  }) => PhotosDatum(
    id: id ?? this.id,
    media: media ?? this.media,
    thumb: thumb ?? this.thumb,
    placeName: placeName ?? this.placeName,
    cityName: cityName ?? this.cityName,
    stateName: stateName ?? this.stateName,
  );

  factory PhotosDatum.fromJson(Map<String, dynamic> json) => PhotosDatum(
    id: json["id"],
    media: json["media"],
    thumb: json["thumb"],
    placeName: json["place_name"],
    cityName: json["city_name"],
    stateName: stateValues.map[json["state_name"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "media": media,
    "thumb": thumb,
    "place_name": placeName,
    "city_name": cityName,
    "state_name": stateValues.reverse[stateName],
  };
}

enum State { GUJARAT, MADHYA_PRADESH }

final stateValues = EnumValues({
  "Gujarat": State.GUJARAT,
  "Madhya Pradesh": State.MADHYA_PRADESH,
});

class Pagination {
  int currentPage;
  int from;
  String path;
  int total;
  int count;
  int perPage;
  int to;
  int lastPage;
  bool hasPages;
  bool hasMorePages;

  Pagination({
    required this.currentPage,
    required this.from,
    required this.path,
    required this.total,
    required this.count,
    required this.perPage,
    required this.to,
    required this.lastPage,
    required this.hasPages,
    required this.hasMorePages,
  });

  Pagination copyWith({
    int? currentPage,
    int? from,
    String? path,
    int? total,
    int? count,
    int? perPage,
    int? to,
    int? lastPage,
    bool? hasPages,
    bool? hasMorePages,
  }) => Pagination(
    currentPage: currentPage ?? this.currentPage,
    from: from ?? this.from,
    path: path ?? this.path,
    total: total ?? this.total,
    count: count ?? this.count,
    perPage: perPage ?? this.perPage,
    to: to ?? this.to,
    lastPage: lastPage ?? this.lastPage,
    hasPages: hasPages ?? this.hasPages,
    hasMorePages: hasMorePages ?? this.hasMorePages,
  );

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    currentPage: json["current_page"],
    from: json["from"],
    path: json["path"],
    total: json["total"],
    count: json["count"],
    perPage: json["per_page"],
    to: json["to"],
    lastPage: json["last_page"],
    hasPages: json["hasPages"],
    hasMorePages: json["hasMorePages"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "from": from,
    "path": path,
    "total": total,
    "count": count,
    "per_page": perPage,
    "to": to,
    "last_page": lastPage,
    "hasPages": hasPages,
    "hasMorePages": hasMorePages,
  };
}

class Places {
  List<PlacesDatum> data;
  Pagination pagination;

  Places({required this.data, required this.pagination});

  Places copyWith({List<PlacesDatum>? data, Pagination? pagination}) => Places(
    data: data ?? this.data,
    pagination: pagination ?? this.pagination,
  );

  factory Places.fromJson(Map<String, dynamic> json) => Places(
    data: List<PlacesDatum>.from(
      json["data"].map((x) => PlacesDatum.fromJson(x)),
    ),
    pagination: Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "pagination": pagination.toJson(),
  };
}

class PlacesDatum {
  int id;
  String name;
  String slug;
  String latitude;
  String longitude;
  String bannerImage;
  String bannerThumb;
  String bannerDescription;
  int like;
  int comment;
  int views;
  int clicks;
  int reviewAndRating;
  String city;
  String state;
  CreatedBy createdBy;

  PlacesDatum({
    required this.id,
    required this.name,
    required this.slug,
    required this.latitude,
    required this.longitude,
    required this.bannerImage,
    required this.bannerThumb,
    required this.bannerDescription,
    required this.like,
    required this.comment,
    required this.views,
    required this.clicks,
    required this.reviewAndRating,
    required this.city,
    required this.state,
    required this.createdBy,
  });

  PlacesDatum copyWith({
    int? id,
    String? name,
    String? slug,
    String? latitude,
    String? longitude,
    String? bannerImage,
    String? bannerThumb,
    String? bannerDescription,
    int? like,
    int? comment,
    int? views,
    int? clicks,
    int? reviewAndRating,
    String? city,
    String? state,
    CreatedBy? createdBy,
  }) => PlacesDatum(
    id: id ?? this.id,
    name: name ?? this.name,
    slug: slug ?? this.slug,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    bannerImage: bannerImage ?? this.bannerImage,
    bannerThumb: bannerThumb ?? this.bannerThumb,
    bannerDescription: bannerDescription ?? this.bannerDescription,
    like: like ?? this.like,
    comment: comment ?? this.comment,
    views: views ?? this.views,
    clicks: clicks ?? this.clicks,
    reviewAndRating: reviewAndRating ?? this.reviewAndRating,
    city: city ?? this.city,
    state: state ?? this.state,
    createdBy: createdBy ?? this.createdBy,
  );

  factory PlacesDatum.fromJson(Map<String, dynamic> json) => PlacesDatum(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    bannerImage: json["banner_image"],
    bannerThumb: json["banner_thumb"],
    bannerDescription: json["banner_description"],
    like: json["like"],
    comment: json["comment"],
    views: json["views"],
    clicks: json["clicks"],
    reviewAndRating: json["review_and_rating"],
    city: json["city"],
    state: json["state"],
    createdBy: CreatedBy.fromJson(json["created_by"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "latitude": latitude,
    "longitude": longitude,
    "banner_image": bannerImage,
    "banner_thumb": bannerThumb,
    "banner_description": bannerDescription,
    "like": like,
    "comment": comment,
    "views": views,
    "clicks": clicks,
    "review_and_rating": reviewAndRating,
    "city": city,
    "state": state,
    "created_by": createdBy.toJson(),
  };
}

class CreatedBy {
  int id;
  String firstName;
  String lastName;
  String image;
  String userSlug;
  String? slug;

  CreatedBy({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.image,
    required this.userSlug,
    this.slug,
  });

  CreatedBy copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? image,
    String? userSlug,
    String? slug,
  }) => CreatedBy(
    id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    image: image ?? this.image,
    userSlug: userSlug ?? this.userSlug,
    slug: slug ?? this.slug,
  );

  factory CreatedBy.fromJson(Map<String, dynamic> json) => CreatedBy(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    image: json["image"],
    userSlug: json["user_slug"],
    slug: json["slug"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "image": image,
    "user_slug": userSlug,
    "slug": slug,
  };
}

class Travelogue {
  List<TravelogueDatum> data;
  Pagination pagination;

  Travelogue({required this.data, required this.pagination});

  Travelogue copyWith({List<TravelogueDatum>? data, Pagination? pagination}) =>
      Travelogue(
        data: data ?? this.data,
        pagination: pagination ?? this.pagination,
      );

  factory Travelogue.fromJson(Map<String, dynamic> json) => Travelogue(
    data: List<TravelogueDatum>.from(
      json["data"].map((x) => TravelogueDatum.fromJson(x)),
    ),
    pagination: Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "pagination": pagination.toJson(),
  };
}

class TravelogueDatum {
  int id;
  String name;
  String subTitle;
  String slug;
  String bannerImage;
  String bannerThumb;
  int like;
  int comment;
  int reviewAndRating;
  Location location;
  TravelogueImage travelogueImage;
  CreatedBy createdBy;

  TravelogueDatum({
    required this.id,
    required this.name,
    required this.subTitle,
    required this.slug,
    required this.bannerImage,
    required this.bannerThumb,
    required this.like,
    required this.comment,
    required this.reviewAndRating,
    required this.location,
    required this.travelogueImage,
    required this.createdBy,
  });

  TravelogueDatum copyWith({
    int? id,
    String? name,
    String? subTitle,
    String? slug,
    String? bannerImage,
    String? bannerThumb,
    int? like,
    int? comment,
    int? reviewAndRating,
    Location? location,
    TravelogueImage? travelogueImage,
    CreatedBy? createdBy,
  }) => TravelogueDatum(
    id: id ?? this.id,
    name: name ?? this.name,
    subTitle: subTitle ?? this.subTitle,
    slug: slug ?? this.slug,
    bannerImage: bannerImage ?? this.bannerImage,
    bannerThumb: bannerThumb ?? this.bannerThumb,
    like: like ?? this.like,
    comment: comment ?? this.comment,
    reviewAndRating: reviewAndRating ?? this.reviewAndRating,
    location: location ?? this.location,
    travelogueImage: travelogueImage ?? this.travelogueImage,
    createdBy: createdBy ?? this.createdBy,
  );

  factory TravelogueDatum.fromJson(Map<String, dynamic> json) =>
      TravelogueDatum(
        id: json["id"],
        name: json["name"],
        subTitle: json["sub_title"],
        slug: json["slug"],
        bannerImage: json["banner_image"],
        bannerThumb: json["banner_thumb"],
        like: json["like"],
        comment: json["comment"],
        reviewAndRating: json["review_and_rating"],
        location: Location.fromJson(json["location"]),
        travelogueImage: TravelogueImage.fromJson(json["travelogue_image"]),
        createdBy: CreatedBy.fromJson(json["created_by"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "sub_title": subTitle,
    "slug": slug,
    "banner_image": bannerImage,
    "banner_thumb": bannerThumb,
    "like": like,
    "comment": comment,
    "review_and_rating": reviewAndRating,
    "location": location.toJson(),
    "travelogue_image": travelogueImage.toJson(),
    "created_by": createdBy.toJson(),
  };
}

class Location {
  String city;
  State state;

  Location({required this.city, required this.state});

  Location copyWith({String? city, State? state}) =>
      Location(city: city ?? this.city, state: state ?? this.state);

  factory Location.fromJson(Map<String, dynamic> json) =>
      Location(city: json["city"], state: stateValues.map[json["state"]]!);

  Map<String, dynamic> toJson() => {
    "city": city,
    "state": stateValues.reverse[state],
  };
}

class TravelogueImage {
  int id;
  String bannerImage;
  String bannerThumb;

  TravelogueImage({
    required this.id,
    required this.bannerImage,
    required this.bannerThumb,
  });

  TravelogueImage copyWith({
    int? id,
    String? bannerImage,
    String? bannerThumb,
  }) => TravelogueImage(
    id: id ?? this.id,
    bannerImage: bannerImage ?? this.bannerImage,
    bannerThumb: bannerThumb ?? this.bannerThumb,
  );

  factory TravelogueImage.fromJson(Map<String, dynamic> json) =>
      TravelogueImage(
        id: json["id"],
        bannerImage: json["banner_image"],
        bannerThumb: json["banner_thumb"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "banner_image": bannerImage,
    "banner_thumb": bannerThumb,
  };
}

class User {
  int id;
  String firstName;
  String lastName;
  String email;
  dynamic phone;
  String image;
  String country;
  dynamic website;
  String status;
  int views;
  String slug;
  Role role;
  dynamic notification;
  String description;
  String seoTitle;
  String seoKeywords;
  String seoDescription;
  dynamic facebookUrl;
  dynamic instagramUrl;
  dynamic linkedinUrl;
  String publicPath;
  String city;
  int stateId;
  State state;
  int reviewRating;
  List<dynamic> review;
  int photosCount;
  int placesCount;
  int travelogueCount;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
    required this.country,
    required this.website,
    required this.status,
    required this.views,
    required this.slug,
    required this.role,
    required this.notification,
    required this.description,
    required this.seoTitle,
    required this.seoKeywords,
    required this.seoDescription,
    required this.facebookUrl,
    required this.instagramUrl,
    required this.linkedinUrl,
    required this.publicPath,
    required this.city,
    required this.stateId,
    required this.state,
    required this.reviewRating,
    required this.review,
    required this.photosCount,
    required this.placesCount,
    required this.travelogueCount,
  });

  User copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    dynamic phone,
    String? image,
    String? country,
    dynamic website,
    String? status,
    int? views,
    String? slug,
    Role? role,
    dynamic notification,
    String? description,
    String? seoTitle,
    String? seoKeywords,
    String? seoDescription,
    dynamic facebookUrl,
    dynamic instagramUrl,
    dynamic linkedinUrl,
    String? publicPath,
    String? city,
    int? stateId,
    State? state,
    int? reviewRating,
    List<dynamic>? review,
    int? photosCount,
    int? placesCount,
    int? travelogueCount,
  }) => User(
    id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    image: image ?? this.image,
    country: country ?? this.country,
    website: website ?? this.website,
    status: status ?? this.status,
    views: views ?? this.views,
    slug: slug ?? this.slug,
    role: role ?? this.role,
    notification: notification ?? this.notification,
    description: description ?? this.description,
    seoTitle: seoTitle ?? this.seoTitle,
    seoKeywords: seoKeywords ?? this.seoKeywords,
    seoDescription: seoDescription ?? this.seoDescription,
    facebookUrl: facebookUrl ?? this.facebookUrl,
    instagramUrl: instagramUrl ?? this.instagramUrl,
    linkedinUrl: linkedinUrl ?? this.linkedinUrl,
    publicPath: publicPath ?? this.publicPath,
    city: city ?? this.city,
    stateId: stateId ?? this.stateId,
    state: state ?? this.state,
    reviewRating: reviewRating ?? this.reviewRating,
    review: review ?? this.review,
    photosCount: photosCount ?? this.photosCount,
    placesCount: placesCount ?? this.placesCount,
    travelogueCount: travelogueCount ?? this.travelogueCount,
  );

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    phone: json["phone"],
    image: json["image"],
    country: json["country"],
    website: json["website"],
    status: json["status"],
    views: json["views"],
    slug: json["slug"],
    role: roleValues.map[json["role"]]!,
    notification: json["notification"],
    description: json["description"],
    seoTitle: json["seo_title"],
    seoKeywords: json["seo_keywords"],
    seoDescription: json["seo_description"],
    facebookUrl: json["facebook_url"],
    instagramUrl: json["instagram_url"],
    linkedinUrl: json["linkedin_url"],
    publicPath: json["public_path"],
    city: json["city"],
    stateId: json["state_id"],
    state: stateValues.map[json["state"]]!,
    reviewRating: json["review_rating"],
    review: List<dynamic>.from(json["review"].map((x) => x)),
    photosCount: json["photos_count"],
    placesCount: json["places_count"],
    travelogueCount: json["travelogue_count"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "phone": phone,
    "image": image,
    "country": country,
    "website": website,
    "status": status,
    "views": views,
    "slug": slug,
    "role": roleValues.reverse[role],
    "notification": notification,
    "description": description,
    "seo_title": seoTitle,
    "seo_keywords": seoKeywords,
    "seo_description": seoDescription,
    "facebook_url": facebookUrl,
    "instagram_url": instagramUrl,
    "linkedin_url": linkedinUrl,
    "public_path": publicPath,
    "city": city,
    "state_id": stateId,
    "state": stateValues.reverse[state],
    "review_rating": reviewRating,
    "review": List<dynamic>.from(review.map((x) => x)),
    "photos_count": photosCount,
    "places_count": placesCount,
    "travelogue_count": travelogueCount,
  };
}

class ReviewClass {
  int id;
  String? review;
  int rating;
  Role type;
  Item item;

  ReviewClass({
    required this.id,
    required this.review,
    required this.rating,
    required this.type,
    required this.item,
  });

  ReviewClass copyWith({
    int? id,
    String? review,
    int? rating,
    Role? type,
    Item? item,
  }) => ReviewClass(
    id: id ?? this.id,
    review: review ?? this.review,
    rating: rating ?? this.rating,
    type: type ?? this.type,
    item: item ?? this.item,
  );

  factory ReviewClass.fromJson(Map<String, dynamic> json) => ReviewClass(
    id: json["id"],
    review: json["review"],
    rating: json["rating"],
    type: roleValues.map[json["type"]]!,
    item: Item.fromJson(json["item"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "review": review,
    "rating": rating,
    "type": roleValues.reverse[type],
    "item": item.toJson(),
  };
}

class Item {
  int id;
  String name;
  String slug;
  int views;
  PackageType? packageType;
  String? city;
  String? state;

  Item({
    required this.id,
    required this.name,
    required this.slug,
    required this.views,
    this.packageType,
    this.city,
    this.state,
  });

  Item copyWith({
    int? id,
    String? name,
    String? slug,
    int? views,
    PackageType? packageType,
    String? city,
    String? state,
  }) => Item(
    id: id ?? this.id,
    name: name ?? this.name,
    slug: slug ?? this.slug,
    views: views ?? this.views,
    packageType: packageType ?? this.packageType,
    city: city ?? this.city,
    state: state ?? this.state,
  );

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    views: json["views"],
    packageType: json["package_type"] == null
        ? null
        : PackageType.fromJson(json["package_type"]),
    city: json["city"],
    state: json["state"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "views": views,
    "package_type": packageType?.toJson(),
    "city": city,
    "state": state,
  };
}

class PackageType {
  Type type;
  List<Activity> activities;

  PackageType({required this.type, required this.activities});

  PackageType copyWith({Type? type, List<Activity>? activities}) => PackageType(
    type: type ?? this.type,
    activities: activities ?? this.activities,
  );

  factory PackageType.fromJson(Map<String, dynamic> json) => PackageType(
    type: typeValues.map[json["type"]]!,
    activities: List<Activity>.from(
      json["activities"].map((x) => Activity.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "type": typeValues.reverse[type],
    "activities": List<dynamic>.from(activities.map((x) => x.toJson())),
  };
}

class Activity {
  int id;
  int packageId;
  int activityId;
  DateTime? createdAt;
  DateTime? updatedAt;
  PackageActivity packageActivity;

  Activity({
    required this.id,
    required this.packageId,
    required this.activityId,
    required this.createdAt,
    required this.updatedAt,
    required this.packageActivity,
  });

  Activity copyWith({
    int? id,
    int? packageId,
    int? activityId,
    DateTime? createdAt,
    DateTime? updatedAt,
    PackageActivity? packageActivity,
  }) => Activity(
    id: id ?? this.id,
    packageId: packageId ?? this.packageId,
    activityId: activityId ?? this.activityId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    packageActivity: packageActivity ?? this.packageActivity,
  );

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json["id"],
    packageId: json["package_id"],
    activityId: json["activity_id"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
    packageActivity: PackageActivity.fromJson(json["package_activity"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "package_id": packageId,
    "activity_id": activityId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "package_activity": packageActivity.toJson(),
  };
}

class PackageActivity {
  int id;
  String name;

  PackageActivity({required this.id, required this.name});

  PackageActivity copyWith({int? id, String? name}) =>
      PackageActivity(id: id ?? this.id, name: name ?? this.name);

  factory PackageActivity.fromJson(Map<String, dynamic> json) =>
      PackageActivity(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

enum Type { ACTIVITY, PACKAGE }

final typeValues = EnumValues({
  "activity": Type.ACTIVITY,
  "package": Type.PACKAGE,
});

enum Role { CITY, PACKAGE, PLACE, TRAVELOGUE, USER }

final roleValues = EnumValues({
  "city": Role.CITY,
  "package": Role.PACKAGE,
  "place": Role.PLACE,
  "travelogue": Role.TRAVELOGUE,
  "user": Role.USER,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
