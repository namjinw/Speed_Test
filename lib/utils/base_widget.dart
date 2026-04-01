import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/utils/util.dart';

Dialog baseDialog(context, text, closeText) => Dialog(
  constraints: BoxConstraints(maxWidth: 220),
  backgroundColor: Colors.transparent,
  child: Container(
    height: 220,
    padding: .symmetric(vertical: 15, horizontal: 25),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: background,
        begin: .topLeft,
        end: .bottomRight,
      ),
      borderRadius: .circular(20),
    ),
    child: Column(
      mainAxisAlignment: .spaceBetween,
      children: [
        SizedBox(
          width: 120,
          child: Image.asset('assets/images/Daily Tarot.png'),
        ),
        SizedBox(
          height: 80,
          child: Center(
            child: Text(
              text,
              textAlign: .center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: .w600,
              ),
            ),
          ),
        ),

        Container(
          width: sizew(context),
          height: 40,
          decoration: BoxDecoration(
            borderRadius: .circular(8),
            gradient: LinearGradient(colors: buttonColor),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: .circular(8),
              onTap: () {
                Navigator.pop(context);
              },
              child: Center(child: NotoText(closeText, Colors.white, 18)),
            ),
          ),
        ),
      ],
    ),
  ),
);

AlertDialog baseAlertDialog(context, text, closeText, okText) => AlertDialog(
  backgroundColor: background.last,
  title: Center(
    child: SizedBox(
      width: 160,
      child: Image.asset('assets/images/Daily Tarot.png'),
    ),
  ),
  content: SizedBox(
    height: 50,
    child: Center(child: NaNumText(text, Colors.white, 16)),
  ),
  actions: [
    TextButton(
      onPressed: () {
        Navigator.pop(context, false);
      },
      child: NotoText(closeText, Colors.white, 14),
    ),
    TextButton(
      onPressed: () {
        Navigator.pop(context, true);
      },
      child: NotoText(okText, Colors.yellow.shade700, 16),
    ),
  ],
);

Widget baseFlied(context, TextEditingController controller, label, valid) =>
    TextFormField(
      controller: controller,
      // 이거 빼먹지 말라고
      style: TextStyle(
        color: Colors.white,
        fontFamily: noto,
        fontWeight: .w700,
        fontSize: 14,
      ),
      inputFormatters: [FilteringTextInputFormatter.deny(RegExp(' '))],
      onEditingComplete: () {
        valid();
        FocusScope.of(context).unfocus();
      },
      onTapUpOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      cursorColor: Colors.white,
      decoration: InputDecoration(
        border: .none,
        hintText: label,
        hintStyle: TextStyle(
          color: Colors.white.withAlpha(150),
          fontFamily: noto,
          fontWeight: .w700,
          fontSize: 14,
        ),
        contentPadding: .symmetric(horizontal: 25, vertical: 16),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(40),
          borderSide: BorderSide(color: Colors.white, width: pixel(context).clamp(1.2, 1.5)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(40),
          borderSide: BorderSide(color: Colors.white.withAlpha(180), width: pixel(context).clamp(1.2, 1.5)),
        ),
      ),
    );

ShowSnackBar(context, icon, text) => ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    duration: Duration(seconds: 2),
    backgroundColor: Colors.black,
    shape: RoundedRectangleBorder(
      borderRadius: .only(topRight: .circular(30), topLeft: .circular(30)),
    ),
    content: Row(
      children: [
        Icon(icon, size: 20, color: Colors.white),
        SizedBox(width: 10),
        Noto600Text(text, Colors.white, 12),
      ],
    ),
  ),
);

Widget cloudWidget() => SizedBox(
  height: 300,
  child: Stack(
    children: [
      cloudItem(-20, 90),
      cloudItem(-80, 50),
      cloudItem(190, 75, flip: true),
      cloudItem(175, 10, flip: true),
      cloudItem(0, -10),
    ],
  ),
);

Widget cloudItem(double right, double bottom, {flip = false}) => Positioned(
  right: right,
  bottom: bottom,
  child: Transform.flip(
    flipX: flip,
    child: SizedBox(width: 240, child: Image.asset('assets/images/cloud.png')),
  ),
);

Text NaNumText(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontSize: size, fontWeight: .w700),
);

Text NaNum600Text(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontSize: size, fontWeight: .w600),
);

Text Noto500Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontFamily: noto,
    fontWeight: .w500,
  ),
);

Text NotoText(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w700,
    fontFamily: noto,
  ),
);

Text Noto600Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w600,
    fontFamily: noto,
  ),
);
