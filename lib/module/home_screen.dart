import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  TextEditingController licensePlateControler = TextEditingController();
  TextEditingController currentKilometerController = TextEditingController();
  TextEditingController cannotBeMovedReasonController = TextEditingController();

  List<XFile?> vehicleSidesImage = [];
  XFile? speedometerImage;

  bool vehicleCanBeMoved = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: licensePlateControler,
                decoration: const InputDecoration(
                  labelText: 'Nomor Polisi',
                ),
              ),
              SizedBox(
                height: 15
              ),
              TextFormField(
                controller: currentKilometerController,
                decoration: const InputDecoration(
                  labelText: 'Kilometer Saat Ini',
                ),
              ),
              SizedBox(
                height: 15
              ),
              const Text('Foto Kendaraan'),
              SizedBox(
                height: 15
              ),
              Container(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: vehicleSidesImage.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: Image.file(
                        File(vehicleSidesImage[index]!.path),
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                height: 15
              ),
              ElevatedButton(
                onPressed: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? image = await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    setState(() {
                      vehicleSidesImage.add(image);
                    });
                  }
                },
                child: const Text('Pilih Foto Kendaraan'),
              ),
              SizedBox(
                height: 15
              ),
              const Text('Foto Speedometer'),
              SizedBox(
                height: 15
              ),
              speedometerImage != null ? Image.file(
                File(speedometerImage!.path),
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ) : SizedBox.shrink(),
              SizedBox(
                height: 15
              ),
              ElevatedButton(
                onPressed: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? image = await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    setState(() {
                      speedometerImage = image;
                    });
                  }
                },
                child: const Text('Pilih Foto Speedometer'),
              ),
              SizedBox(
                height: 15
              ),
              SwitchListTile(
                title: const Text('Kendaraan Bisa Dipindahkan'),
                value: vehicleCanBeMoved,
                onChanged: (value) {
                  setState(() {
                    vehicleCanBeMoved = value;
                  });
                },
              ),
              SizedBox(
                height: 15
              ),
              vehicleCanBeMoved ? SizedBox.shrink() : TextFormField(
                controller: cannotBeMovedReasonController,
                decoration: const InputDecoration(
                  labelText: 'Alasan Tidak Bisa Dipindahkan',
                ),
              ),
              SizedBox(
                height: 20
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                
                  },
                  child: const Text("Kirim"),
                ),
              )
            ],
          )
        ),
      )
    );
  }
}