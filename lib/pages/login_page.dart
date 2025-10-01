import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:kuis_124230028/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
 
class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil nilai dari text field
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  // Variabel boolean untuk mengecek status login
  bool isLoginSuccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _usernameField(),
            _passField(),
            _btnLogin(context)
          ],
        )
      ),
    );
  }

  // Widget untuk input username
  Widget _usernameField(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: usernameC, // Controller dihubungkan agar nilainya bisa diambil
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          hintText: "Username. . .",
          hintStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10))
          ),
          fillColor: Colors.blueGrey,
          filled: true
        ),
      ),
    );
  }

  // Widget untuk input password
  Widget _passField(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: passwordC, // Controller dihubungkan agar nilainya bisa diambil
        obscureText: true, // Membuat teks menjadi bintang-bintang (***)
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold
        ),
        decoration: InputDecoration(
          hintText: "Password. . .",
          hintStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10))
          ),
          fillColor: Colors.blueGrey,
          filled: true
        ),
      ),
    );
  }

  // Widget untuk tombol login
  Widget _btnLogin(BuildContext context){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: (){
          // Memanggil fungsi _login saat tombol ditekan
          _login(context); 
        }, 
        style: ElevatedButton.styleFrom(
          // Jika login sukses, warna biru, jika tidak, warna merah
          backgroundColor: (isLoginSuccess) ? Colors.blueGrey : Colors.red, // tanda '?' artinya 'maka', tanda ':' artinya 'jika tidak'
        ),
        child: Text(
          "LOGIN", 
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }

  // Fungsi untuk memproses logika login
  void _login(BuildContext context){
    log("LOGIN"); // Menggunakan log lebih disarankan daripada print untuk debugging
    String username, password;
    String text = "";
    // Mengambil teks dan menghapus spasi di awal/akhir
    username = usernameC.text.trim();
    password = passwordC.text.trim();
    log("Username : $username");
    log("Password : $password");
    // trim() : "   bowo  " -> "bowo"
    if(password == "028"){
      //login berhasil
      setState(() { // setState untuk memberitahu UI agar di-refresh/di-update
        text = "Login Berhasil";
        isLoginSuccess = true;
      });

      // Pindah ke halaman dashboard/home page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context){
            return HomePage(username: username); //kirim data username ke home page
          }
        )
      );
    }
    else{
      //login gagal
      setState(() {
        text = "Login Gagal";
        isLoginSuccess = false;
      });
    }

    // Membuat snackbar (popup bawah) untuk notifikasi berhasil/gagal
    SnackBar snackBar = SnackBar(
      content: Text(
        text, 
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      backgroundColor: (isLoginSuccess) ? Colors.green : Colors.red,
    );
    // Menampilkan snackbar
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}