import 'package:check2/util/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

AlertDialog baseAlertDialog(context, text, closeText, okText) => AlertDialog(
  constraints: BoxConstraints(minWidth: 300),
  backgroundColor: background.first,
  title: Center(
    child: SizedBox(
      width: 150,
      child: Image.asset('assets/images/Daily Tarot.png'),
    ),
  ),
  content: Column(
    mainAxisSize: .min,
    children: [
      Padding(
        padding: .symmetric(vertical: 15),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: .w600,
              fontSize: 16,
              height: 2,
              fontFamily: noto,
            ),
            textAlign: .center,
          ),
        ),
      ),
    ],
  ),
  actions: [
    dialogButton(context, closeText, false),
    dialogButton(context, okText, true),
  ],
);

Widget dialogButton(context, text, success) => Container(
  width: 120,
  height: 40,
  decoration: BoxDecoration(
    borderRadius: .circular(8),
    color: !success ? null : buttonColor.first,
    boxShadow: [
      BoxShadow(
        color: buttonColor.first.withAlpha(120),
        blurRadius: 8,
        offset: Offset(0, 4),
      ),
    ],
    gradient: !success
        ? LinearGradient(colors: background, begin: .topLeft, end: .bottomRight)
        : null,
  ),
  child: Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(8),
      onTap: () {
        Navigator.pop(context, success);
      },
      child: Center(child: notoText(text, Colors.white, 14)),
    ),
  ),
);

Widget baseFiled(context, TextEditingController controller, label, valid) =>
    TextFormField(
      onTapUpOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      onEditingComplete: () {
        valid();
        FocusScope.of(context).unfocus();
      },
      inputFormatters: [FilteringTextInputFormatter.deny(RegExp(' '))],
      controller: controller,
      textAlignVertical: .center,
      cursorColor: Colors.white,
      style: TextStyle(
        color: Colors.white,
        fontSize: 15,
        fontFamily: noto,
        fontWeight: .w600,
      ),
      decoration: InputDecoration(
        border: .none,
        hintText: label,
        hintStyle: TextStyle(
          color: Colors.white.withAlpha(150),
          fontSize: 15,
          fontFamily: noto,
          fontWeight: .w600,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(50),
          borderSide: BorderSide(
            width: pixel(context).clamp(1.1, 1.3),
            color: Colors.white,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(50),
          borderSide: BorderSide(
            width: pixel(context).clamp(1.1, 1.3),
            color: Colors.white.withAlpha(180),
          ),
        ),
        contentPadding: .symmetric(horizontal: 25, vertical: 15),
      ),
    );

ShowSnackerBar(context, icon, text) =>
    ScaffoldMessenger.of(context).showSnackBar(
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
            noto600Text(text, Colors.white, 12),
          ],
        ),
      ),
    );

Text nanumText(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontWeight: .w700, fontSize: size),
);

Text nanum600Text(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontWeight: .w600, fontSize: size),
);

Text notoText(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontWeight: .w700,
    fontSize: size,
    fontFamily: noto,
  ),
);

Text noto600Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontWeight: .w600,
    fontSize: size,
    fontFamily: noto,
  ),
);

Widget cloudWidget() => SizedBox(
  height: 300,
  child: Stack(
    children: [
      cloudItem(-10, 95),
      cloudItem(-65, 60),
      cloudItem(195, 85, flip: true),
      cloudItem(175, 20, flip: true),
      cloudItem(5, -5),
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
