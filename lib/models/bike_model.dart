enum BikeBrand {
  YAMAHA,
  Ducati,
  BMW,
  KAWASAKI,
  Honda,
  KTM
}

class Bike {
  Bike({
    required this.modelName,
    required this.brand,
    required this.cc,
    required this.price,
    required this.imagePath,
  });

  final String modelName;
  final BikeBrand brand;

  final int cc;
  final double price; 
  final String imagePath;
}

List<Bike> availableBikes = [
  Bike(
    modelName: "YZF-R1",
    brand: BikeBrand.YAMAHA,
    cc: 998,
    price: 849000,
    imagePath: "assets/images/yamaha_r1.png",
  ),
  Bike(
    modelName: "Panigale V4",
    brand: BikeBrand.Ducati,
    cc: 1103,
    price: 999000,
    imagePath: "assets/images/ducati_panigale.png",
  ),
  Bike(
    modelName: "S 1000 RR",
    brand: BikeBrand.BMW,
    cc: 999,
    price: 905000,
    imagePath: "assets/images/bmw_s1000rr.png",
  ),
  Bike(
    modelName: "Ninja ZX-10R",
    brand: BikeBrand.KAWASAKI,
    cc: 998,
    price: 699000,
    imagePath: "assets/images/kawasaki_zx10r.png",
  ),
  Bike(
    modelName: "CBR1000RR-R",
    brand: BikeBrand.Honda,
    cc: 1000,
    price: 999000,
    imagePath: "assets/images/honda_cbr1000rrr.png",
  ),
  Bike(
    modelName: "1290 Super Duke R",
    brand: BikeBrand.KTM,
    cc: 1301,
    price: 1200000,
    imagePath: "assets/images/ktm_superduke.png",
  ),
];