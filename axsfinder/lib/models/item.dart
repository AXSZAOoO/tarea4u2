class Item {
  String id;
  String name;
  String description;
  String storageId;
  String? image;

  Item({
    required this.id,
    required this.name,
    required this.description,
    required this.storageId,
    this.image,
  });
}
