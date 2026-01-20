class Phone {
  final String id;
  final String brand;
  final String model;
  final DateTime? releaseDate;
  final String? ram;
  final String? storage;
  final String? operatingSystem;
  final String? battery;
  final String? processor;
  final String? display;
  final String? camera;
  final double price;
  final int stock;
  final String? imagePath;

  Phone({
    required this.id,
    required this.brand,
    required this.model,
    this.releaseDate,
    this.ram,
    this.storage,
    this.operatingSystem,
    this.battery,
    this.processor,
    this.display,
    this.camera,
    required this.price,
    required this.stock,
    this.imagePath,
  });

  
  factory Phone.fromJson(Map<String, dynamic> json) {
    return Phone(
      id: json['id'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      releaseDate: json['release_date'] != null
          ? DateTime.parse(json['release_date'])
          : null,
      ram: json['ram'] as String?,
      storage: json['storage'] as String?,
      operatingSystem: json['operating_system'] as String?,
      battery: json['battery'] as String?,
      processor: json['processor'] as String?,
      display: json['display'] as String?,
      camera: json['camera'] as String?,
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int,
      imagePath: json['image_path'] as String?,
    );
  }

  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'release_date': releaseDate?.toIso8601String(),
      'ram': ram,
      'storage': storage,
      'operating_system': operatingSystem,
      'battery': battery,
      'processor': processor,
      'display': display,
      'camera': camera,
      'price': price,
      'stock': stock,
      'image_path': imagePath,
    };
  }

  String get formattedReleaseDate {
    if (releaseDate == null) return '';
    return '${_monthName(releaseDate!.month)} ${releaseDate!.year}';
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  String get fullImagePath {
    if (imagePath == null || imagePath!.isEmpty) {
      return 'assets/images/default_phone.png';
    }
    return 'assets/images/phones/$imagePath';
  }
}