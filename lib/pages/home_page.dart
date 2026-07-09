import 'package:flutter/material.dart';
import '../models/wisata_model.dart';
import '../widgets/wisata_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
bool isExpanded = false;

String selectedKategori = "Semua";
String keyword = "";

final List<String> kategori = [
"Semua",
"Sejarah",
"Alam",
"Hiburan",
"Religi",
"Edukasi",
];

@override
Widget build(BuildContext context) {

List<Wisata> data = wisataList.where((item) {

final cocokKategori =
selectedKategori == "Semua" ||
item.kategori == selectedKategori;

final cocokNama =
item.nama.toLowerCase().contains(
keyword.toLowerCase(),
);

return cocokKategori && cocokNama;

}).toList();

return Scaffold(

appBar: AppBar(
title: const Text("Jalanin di Sumatera Utara"),
centerTitle: true,
elevation: 0,
),

drawer: Drawer(
child: ListView(
children: const [

UserAccountsDrawerHeader(
accountName: Text("Annisa"),
accountEmail: Text("annisacahyani@email.com"),
currentAccountPicture: CircleAvatar(
child: Icon(Icons.person),
),
),

ListTile(
leading: Icon(Icons.home),
title: Text("Home"),
),

ListTile(
leading: Icon(Icons.place),
title: Text("Destinasi"),
),

ListTile(
leading: Icon(Icons.info),
title: Text("Tentang"),
),

],
),
),

body: Column(

children: [

Container(

width: double.infinity,

padding: const EdgeInsets.fromLTRB(
20,
16,
20,
14,
),

decoration: const BoxDecoration(

color: Colors.blue,

borderRadius: BorderRadius.only(
bottomLeft: Radius.circular(24),
bottomRight: Radius.circular(24),
),

),

child: Column(

crossAxisAlignment: CrossAxisAlignment.start,

children: [

const Text(
"Selamat Datang",
style: TextStyle(
color: Colors.white70,
fontSize: 15,
),
),

const SizedBox(height: 5),

const Text(
"Temukan Wisata Favoritmu",
style: TextStyle(
color: Colors.white,
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 12),

TextField(

onChanged: (value) {

setState(() {
keyword = value;
});

},

decoration: InputDecoration(

hintText: "Cari destinasi...",

prefixIcon: const Icon(Icons.search),

filled: true,

fillColor: Colors.white,

border: OutlineInputBorder(

borderRadius: BorderRadius.circular(30),

borderSide: BorderSide.none,

),

),

),

const SizedBox(height: 12),

SizedBox(

height: 40,

child: ListView.separated(

scrollDirection: Axis.horizontal,

itemBuilder: (context, index) {

return ChoiceChip(

selected:
kategori[index] == selectedKategori,

label: Text(kategori[index]),

onSelected: (_) {

setState(() {

selectedKategori =
kategori[index];

});

},

);

},

separatorBuilder: (_, __) =>
const SizedBox(width: 8),

itemCount: kategori.length,

),

),

],

),

),
  Expanded(
    child: OrientationBuilder(
      builder: (context, orientation) {

        final int column =
        orientation == Orientation.portrait ? 1 : 2;

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(
            16,
            16,
            16,
            20,
          ),

          itemCount: data.length,

          gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: column,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,

            // Tinggi card lebih stabil
            mainAxisExtent:
            isExpanded ? 430 : 390,
          ),

          itemBuilder: (context, index) {

            return WisataCard(

              nama: data[index].nama,
              lokasi: data[index].lokasi,
              deskripsi: data[index].deskripsi,
              harga: data[index].harga,
              gambar: data[index].gambar,
              rating: data[index].rating.toString(),

              isExpanded: isExpanded,

              onBooking: () {

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  SnackBar(

                    content: Text(
                      "Booking ${data[index].nama} berhasil",
                    ),

                  ),

                );

              },

            );

          },

        );

      },

    ),

  ),

],

),

  floatingActionButton: FloatingActionButton(

    onPressed: () {

      setState(() {

        isExpanded = !isExpanded;

      });

    },

    child: Icon(

      isExpanded
          ? Icons.close
          : Icons.auto_awesome,

    ),

  ),

);

}

}