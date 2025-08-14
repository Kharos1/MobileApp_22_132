import 'package:flutter/material.dart';
import 'package:bigbike/models/bike_model.dart';

class AddBikeForm extends StatefulWidget {
  const AddBikeForm({super.key});

  @override
  State<AddBikeForm> createState() => _AddBikeFormState();
}

class _AddBikeFormState extends State<AddBikeForm> {
  final _formKey = GlobalKey<FormState>();
  final _modelNameController = TextEditingController();
  final _ccController = TextEditingController();
  final _priceController = TextEditingController();
  BikeBrand? _selectedBrand;
  String? _selectedImagePath;

  String getBrandName(BikeBrand brand) {
    return brand.toString().split('.').last;
  }


  final List<String> _availableImages = [
    'assets/images/yamaha_r1.png',
    'assets/images/ducati_panigale.png',
    'assets/images/bmw_s1000rr.png',
    'assets/images/kawasaki_zx10r.png',
    'assets/images/honda_cbr1000rrr.png',
    'assets/images/ktm_superduke.png',

  ];

  @override
  void dispose() {
    _modelNameController.dispose();
    _ccController.dispose();
    _priceController.dispose();

    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newBike = Bike(
        brand: _selectedBrand!,
        modelName: _modelNameController.text,
        cc: int.parse(_ccController.text),
        price: double.parse(_priceController.text),
        imagePath: _selectedImagePath!,
      );
      availableBikes.add(newBike);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มรถใหม่"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<BikeBrand>(
                value: _selectedBrand,
                hint: const Text('เลือกยี่ห้อ'),
                decoration: const InputDecoration(
                  labelText: 'ยี่ห้อ',
                  border: OutlineInputBorder(),
                ),
                items: BikeBrand.values.map((brand) {
                  return DropdownMenuItem(
                    value: brand,
                    child: Text(getBrandName(brand)),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedBrand = value;
                  });
                },
                validator: (value) => value == null ? 'กรุณาเลือกยี่ห้อ' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _modelNameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อรุ่น',
                  hintText: 'e.g., Ninja ZX-10R',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อรุ่น';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ccController,
                decoration: const InputDecoration(
                  labelText: 'CC',
                  hintText: 'e.g., 998',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอก CC';
                  }
                  if (int.tryParse(value) == null) {
                    return 'กรุณากรอกตัวเลขเท่านั้น';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'ราคา',
                  hintText: 'e.g., 899000',
                  border: OutlineInputBorder(),
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกราคา';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกตัวเลขเท่านั้น';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedImagePath,
                hint: const Text('เลือกรูปภาพ'),
                decoration: const InputDecoration(
                  labelText: 'รูปภาพ',
                  border: OutlineInputBorder(),
                ),
                items: _availableImages.map((path) {
                  return DropdownMenuItem<String>(
                    value: path,
                    child: Text(path.split('/').last), // Display only the filename
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedImagePath = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'กรุณาเลือกรูปภาพ' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}