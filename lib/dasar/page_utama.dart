import 'package:flutter/material.dart';
import 'package:tess/pages/form_register.dart';
import 'package:tess/pages/page_gambar1.dart';
import 'package:tess/pages/page_gambar2.dart';
import 'package:tess/pages/page_home_movie.dart';
import 'package:tess/pages/page_list_berita.dart';
import 'package:tess/pages/page_listview.dart';
import 'package:tess/pages/page_maps.dart';
import 'package:tess/pages/page_movie_grid.dart';
import 'package:tess/pages/page_photos_json.dart';
import 'package:tess/pages/page_row_column.dart';
import 'package:tess/pages/page_search_listview.dart';
import 'package:tess/pages/page_simple_form.dart';
import 'package:tess/pages/page_stack.dart';
import 'package:tess/pages/page_users.json.dart';

class PageUtama extends StatelessWidget {
  const PageUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MI 2 A PNP",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white
          ),

        ),
        backgroundColor: Colors.deepOrange,
      ),
      drawer: SizedBox(
        width: 250,
        child: Drawer(
          child: ListView(
            children: [
              UserAccountsDrawerHeader(accountName: Text("Alvika Fradisi"),
                accountEmail: Text("alvika@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  radius: 55,
                  child: Icon(
                    Icons.person,
                    color: Colors.green,
                    size: 65,
                  ),
                ),
              ),

              ListTile(
                title: Text("Photo 1"),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageGambar1())
                  );
                },
              ),

              ListTile(
                title: Text("Photo 2"),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageGambar2())
                  );
                },
              )
            ],
          ),
        ),
      ),
      body: Center(
        child: Container(
          width: double.infinity, //lebih flwksibel
          height: double.infinity,
          margin: EdgeInsets.all(20), //atas kanan kiri bawah
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: NetworkImage(
                "https://img.freepik.com/free-vector/reggae-style-background_23-2147970790.jpg?t=st=1772852743~exp=1772856343~hmac=dc139e0ffb9393cdd3eec8c093ad0f23c524e26c1d70e42000a4bc7ca66d591a&w=1480", // contoh gambar random dari internet
              ),
              fit: BoxFit.cover, // agar gambar menyesuaikan ukuran container
            ),
          ),
          child: Column(
            children: [
              Text(
                'Selamat Datang di Apps Pertama MI 2A by PIKA GANTENG',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Colors.black
                ),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.red,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageStack())); //dari class A ke class B
                },
                child: Text('Page Stack'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.yellow,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageRowColumn())); //dari class A ke class B
                },
                child: Text('Page Row'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.green,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageColumn())); //dari class A ke class B
                },
                child: Text('Page Column'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.blue,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageListview())); //dari class A ke class B
                },
                child: Text('Page List View'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageSimpleForm())); //dari class A ke class B
                },
                child: Text('Page Simple Form'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> FormRegister())); //dari class A ke class B
                },
                child: Text('Register Form'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageMovieGrid())); //dari class A ke class B
                },
                child: Text('Page Movie Grid'),
              ),

              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageSearchListview())); //dari class A ke class B
                },
                child: Text('Page Search Listview'),
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PagePhotosJson())); //dari class A ke class B
                },
                child: Text('Page Photo'),
              ),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageUsersJson())); //dari class A ke class B
                },
                child: Text('Page User'),
              ),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageMainMaps())); //dari class A ke class B
                },
                child: Text('Page User'),

              ),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageListBerita())); //dari class A ke class B
                },
                child: Text('Page Model Berita'),

              ),
            ],
          ),
        ),
      ),
    );
  }
}