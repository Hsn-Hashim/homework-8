class Beauty {
  String? title;
  String? description;
  double? price;
  double? rating;
  List<dynamic>? reviews;
  List<String>? images;

  Beauty({
    this.title,
    this.description,
    this.price,
    this.rating,
    this.reviews,
    this.images,
  });

  factory Beauty.fromjson(Map<String, dynamic> json) {
    return Beauty(
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      price: json["price"] ?? 0.0,
      rating: json["rating"] ?? 0.0,
      reviews: json["reviews"],
      images: 
          (json["images"] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
