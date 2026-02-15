import 'package:flutter/material.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'auth.dart';


class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEFEDF4),
      appBar: AppBar(
          backgroundColor: Color(0xFFEFEDF4),
          leading: IconButton(
            onPressed: (){
              Navigator.pop(context, MaterialPageRoute(builder: (context) => MainApp()));
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
            ),
          )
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
    );
  }
}