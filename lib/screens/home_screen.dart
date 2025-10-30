import 'package:flutter/material.dart';
import 'package:tugas5/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ✅ Data sudah dikelompokkan berdasarkan kategori
    final Map<String, List<Map<String, String>>> productCategories = {
      "Smartphone": [
        {
          "title": "Samsung Galaxy S23",
          "image": "assets/images/s23.jpg",
          "desc": "HP flagship Samsung dengan performa kencang dan kamera canggih."
        },
        {
          "title": "Xiaomi 14T",
          "image": "assets/images/14t.png",
          "desc": "Produk Xiaomi semi Flagship mantap untuk main game."
        },
      ],
      "Laptop": [
        {
          "title": "ASUS ROG Laptop",
          "image": "assets/images/rog.webp",
          "desc": "Laptop gaming dengan performa tinggi untuk game AAA dan editing."
        },
        {
          "title": "MacBook Air M2",
          "image": "assets/images/macbookm2.webp",
          "desc": "Laptop ringan dengan performa tinggi dan daya tahan baterai lama."
        },
      ],
      "Televisi": [
        {
          "title": "Samsung Smart TV",
          "image": "assets/images/tv.jpeg",
          "desc": "Televisi layar besar dengan kualitas gambar jernih dan tajam."
        },
      ],
    };

    return Scaffold(
      appBar: AppBar(
        title: Text("Produk Kami", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        children: productCategories.entries.map((category) {
          return ExpansionTile(
            title: Text(
              category.key,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            children: category.value.map((product) {
              return ListTile(
                leading: Image.asset(product["image"]!, width: 45, height: 45, fit: BoxFit.cover),
                title: Text(product["title"]!),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(
                        title: product["title"]!,
                        image: product["image"]!,
                        desc: product["desc"]!,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
