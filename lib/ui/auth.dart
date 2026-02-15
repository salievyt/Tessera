import 'package:flutter/material.dart';

import 'codeVerification.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: Container(
          margin: EdgeInsets.only(top: 60, right: 16, left: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => VerificationPage()));
                      },
                      child: Text("Пропустить", style: TextStyle(color: Color(0xFF6D6D6D)),)
                  )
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
    );
  }
}