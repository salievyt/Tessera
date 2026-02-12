import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

void main() {
  runApp(const MainPage());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Container(
            margin: EdgeInsets.only(top: 60, right: 16, left: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Пропустить", style: TextStyle(color: Color(0xFF6D6D6D)),)
                  ],
                ),
                SizedBox(height: 28,),
                Image.asset("assets/image/login.png"),
                SizedBox(height: 12,),
                Text("Авторизация", style: TextStyle(fontSize: 32, color: Colors.black, fontWeight: FontWeight.bold),),
                SizedBox(height: 6,),
                Text("Введите номер телефона, чтобы\n получить код подтверждения", style: TextStyle(color: Color(0xFF797979)),),
                Padding(
                  padding: EdgeInsetsGeometry.all(16),
                  child: TextField(
                    onSubmitted: (t){
                      print("Введённый номер: ");
                    },
                    decoration: InputDecoration(
                        labelText: "Введите номер телефона",
                        hintText: '+996 999 99 99 99',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(width: 1, color: Color(0xFFCACACA))
                        ),
                        prefixIcon: Icon(Icons.phone),
                    ),
                  ),
                ),
                RichText(
                  textAlign: TextAlign.center,
                    text: TextSpan(style: TextStyle(color: Color(0xFF797979)),
                  children: [
                    TextSpan(text: "Нажимая кнопку “Получить код”, вы принимаете \nусловия"),
                    TextSpan(text: "Политики конфиденциальности", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),

                  ])
                ),
                SizedBox(height: 380,),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: (){},
                    child: Text("Получить код", style: TextStyle(color: Colors.white, fontSize: 18),),
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xff1E88E5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)
                        )
                    )
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFEFEDF4),
        appBar: AppBar(
          backgroundColor: Color(0xFFEFEDF4),
          leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios, color: Colors.black,),)
        ),
        body: Center(
          child: Container(
            margin: EdgeInsets.only(right: 16, left: 16),
            child: Column(
              children: [
                SizedBox(height: 26,),
                Text("Введите код", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 32),),
                SizedBox(height: 6,),
                Padding(
                  padding: EdgeInsets.only(left: 16, right: 16),
                  child: Text("Введите код, который был отправлен на номер +996 999 99 99",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF797979)
                    ),
                  ),
                ),
                SizedBox(height: 34,),
                Column(
                  children: [
                    PinCodeTextField(
                      autofocus: true,
                      pinBoxBorderWidth: 2,
                      pinBoxWidth: 80,
                      pinBoxHeight: 100,
                      maxLength: 4,
                      wrapAlignment: WrapAlignment.center,
                      pinBoxDecoration: ProvidedPinBoxDecoration.defaultPinBoxDecoration,
                      pinBoxRadius: 12,
                      pinTextAnimatedSwitcherDuration: Duration(milliseconds: 300),
                      highlightColor: Colors.blue,
                      defaultBorderColor: Color(0xFFD5D5D5),
                      hasTextBorderColor: Color(0xFF1E88E5),
                      onTextChanged: (t){
                        print("Введённый код: $t");
                      },
                      pinTextStyle: TextStyle(fontSize: 34),
                      highlight: true,
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      height: 60,
                      width: 240,
                      child: TextButton(
                        onPressed: (){
                        },
                        child: Text(
                          "Отправить код повторно",
                          style: TextStyle(
                              color: Color(0xFF1E88E5),
                              fontSize: 16
                          ),
                        )
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 400,),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                      onPressed: (){},
                      child: Text("Подтвердить", style: TextStyle(color: Colors.white, fontSize: 18),),
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xff1E88E5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)
                          )
                      )
                  ),
                )
              ]
            ),
          )
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            children: [

            ],
          ),
        ),
      )
    );
  }
}


