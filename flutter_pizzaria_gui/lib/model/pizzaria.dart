class Pizzaria {
  static const String pizzariaTable = "pizzariaTable";
  static const String idColumn = "idColumn";
  static const String nameColumn = "nameColumn";
  static const String addressColumn = "addressColumn";
  static const String phoneColumn = "phoneColumn";
  static const String openTimeColumn = "openTimeColumn";
  static const String closeTimeColumn = "closeTimeColumn";
  static const String deliveryColumn = "deliveryColumn";
  static const String ratingColumn = "ratingColumn";
  static const String ovenTypeColumn = "ovenTypeColumn";
  static const String priceRangeColumn = "priceRangeColumn";
  static const String imgColumn = "imgColumn"; 

  int? id;
  String name;
  String address;
  String phone;
  String openTime;
  String closeTime;
  bool hasDelivery;
  double rating;
  String ovenType;
  String priceRange;
  String? img;

  Pizzaria({
    this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.openTime,
    required this.closeTime,
    required this.hasDelivery,
    required this.rating,
    required this.ovenType,
    required this.priceRange,
    this.img, 
  });

  factory Pizzaria.fromMap(Map<String, dynamic> map) {
    return Pizzaria(
      id: map[idColumn],
      name: map[nameColumn],
      address: map[addressColumn],
      phone: map[phoneColumn],
      openTime: map[openTimeColumn],
      closeTime: map[closeTimeColumn],
      hasDelivery: map[deliveryColumn] == 1,
      rating: map[ratingColumn],
      ovenType: map[ovenTypeColumn],
      priceRange: map[priceRangeColumn],
      img: map[imgColumn], 
    );
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      nameColumn: name,
      addressColumn: address,
      phoneColumn: phone,
      openTimeColumn: openTime,
      closeTimeColumn: closeTime,
      deliveryColumn: hasDelivery ? 1 : 0,
      ratingColumn: rating,
      ovenTypeColumn: ovenType,
      priceRangeColumn: priceRange,
      imgColumn: img,
    };
    if (id != null) {
      map[idColumn] = id;
    }
    return map;
  }
}