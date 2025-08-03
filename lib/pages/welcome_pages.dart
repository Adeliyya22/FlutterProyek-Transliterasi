part of 'pages.dart';

class WellcomePage extends StatefulWidget {
  const WellcomePage({Key? key}) : super(key: key);

  @override
  _WellcomePageState createState() => _WellcomePageState();
}

class _WellcomePageState extends State<WellcomePage> {
  bool _isHidden = true;
  bool _isHiddenPassword = true;
  bool _isHiddenConfrirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultMargin),
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 333,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 1),

            Text(
              "ᨕᨁᨘᨑᨘᨀᨗ ᨒᨚᨈᨑ – Ayo Belajar Lontara!",
              style: dangerTextStyle,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),

            Text(
              "Lontara adalah aksara tradisional masyarakat Bugis-Makassar yang sarat akan sejarah dan budaya.",
              style: dangerTextStyle.copyWith(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 51),

            // Tombol Buat Akun
            Container(
              height: 60,
              width: MediaQuery.of(context).size.width - 2 * defaultMargin,
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    context: context,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) {
                          return Container(
                            decoration: BoxDecoration(
                              color: secondaryColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(40),
                                topRight: Radius.circular(40),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 24,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'Buat Akun ',
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              TextSpan(
                                                text: 'Yuk!',
                                                style: whiteTextStyle.copyWith(
                                                  color: Color.fromARGB(
                                                    255,
                                                    255,
                                                    255,
                                                    255,
                                                  ),
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.cancel,
                                          color: primaryColor,
                                        ),
                                        iconSize: 30,
                                        padding: EdgeInsets.zero,
                                        constraints: BoxConstraints(),

                                        // ketika close di tekan akan kembali
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 25),

                                  // ISI KONTEN BAGIAN INPUT NA

                                  // KESATUU EMAIL
                                  TextField(
                                    obscureText: _isHidden,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      hintText: "Masukan Email",
                                      labelText: "example@gmail.com",
                                      suffixIcon: InkWell(
                                        onTap: toggleEmailView,
                                        child: Icon(
                                          _isHidden
                                              ? Icons.visibility_outlined
                                              : Icons.visibility_off_outlined,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),

                                  // KEDUAA USERNAME
                                  TextField(
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      hintText: "Username",
                                      // labelText: "example@gmail.com",
                                      suffixIcon: InkWell(
                                        onTap: () {
                                          // KETIKA ICON DI TEKAN
                                        },
                                        child: Icon(Icons.visibility_outlined),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),

                                  // KETIGAA PASSWORDD
                                  TextField(
                                    obscureText: _isHiddenPassword,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      hintText: "Password",
                                      // labelText: "example@gmail.com",
                                      suffixIcon: InkWell(
                                        onTap: togglePasswordView,
                                        child: Icon(
                                          _isHiddenPassword
                                              ? Icons.lock_outline
                                              : Icons.lock_open_outlined,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),

                                  // KEEMPATTTTT ULANGI PASSWORD
                                  TextField(
                                    obscureText: _isHiddenConfrirmPassword,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      hintText: "Repaeat Password",
                                      // labelText: "example@gmail.com",
                                      suffixIcon: InkWell(
                                        onTap: toggleConfirmPasswordView,
                                        child: Icon(
                                          _isHiddenConfrirmPassword
                                              ? Icons.lock_outlined
                                              : Icons.lock_open_outlined,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),

                                  // TOMBOL REGISTERRRR
                                  Container(
                                    height: 60,
                                    width:
                                        MediaQuery.of(context).size.width -
                                        2 * defaultMargin,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: Text(
                                        'Registrasi',
                                        style: whiteTextStyle.copyWith(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                          color: secondaryColor,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Sudah Punya Akun?",
                                        style: whiteTextStyle.copyWith(
                                          color: primaryColor,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        " Login",
                                        style: whiteTextStyle.copyWith(
                                          color: dangerColor,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: defaultMargin),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                child: Text(
                  'Buat Akun',
                  style: whiteTextStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: primaryColor,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: secondaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            SizedBox(height: 15),

            // Tombol Masuk
            Container(
              height: 60,
              width: MediaQuery.of(context).size.width - 2 * defaultMargin,
              child: ElevatedButton(
                onPressed: () {},
                child: Text(
                  'Masuk',
                  style: whiteTextStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: secondaryColor,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: secondaryColor, width: 3),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            Text(
              'By Kelompok 1 @2025',
              textAlign: TextAlign.center,
              style: whiteTextStyle.copyWith(color: dangerColor, fontSize: 11),
            ),
            SizedBox(height: defaultMargin),
          ],
        ),
      ),
    );
  }

  void toggleEmailView() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }

  void togglePasswordView() {
    setState(() {
      _isHiddenPassword = !_isHiddenPassword;
    });
  }

  void toggleConfirmPasswordView() {
    setState(() {
      _isHiddenConfrirmPassword = !_isHiddenConfrirmPassword;
    });
  }
}
