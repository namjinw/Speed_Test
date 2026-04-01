import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:text/utils/util.dart';

Dialog baseDialog(context, text, closeText) => Dialog(
  constraints: BoxConstraints(
    maxWidth: 200
  ),
  backgroundColor: Colors.transparent,
  child: Container(
    height: 250,
    padding: .symmetric(vertical: 30, horizontal: 15),
    decoration: BoxDecoration(
      borderRadius: .circular(16),
      gradient: LinearGradient(colors: background, begin: .topCenter, end: .bottomCenter),
    ),
    child: Column(
      mainAxisAlignment: .spaceBetween,
      children: [
        SizedBox(
          width: 120,
          child: Image.asset('assets/images/Daily Tarot.png'),
        ),
        Text(
          text,
          textAlign: .center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontFamily: noto,
            fontWeight: .w600,
          ),
        ),
        closeButton(context, closeText)
      ],
    ),
  ),
);

AlertDialog baseAlertDialog(context, text, closeText, okText) => AlertDialog(
  backgroundColor: background.last,
  title: Center(
    child: SizedBox(
      width: 120,
      child: Image.asset('assets/images/Daily Tarot.png'),
    ),
  ),
  content: SizedBox(
    height: 50,
    child: Center(
      child: Text(
        text,
        textAlign: .center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontFamily: noto,
          fontWeight: .w600,
        ),
      ),
    ),
  ),
  actions: [
    closeButton(context, closeText),
    SizedBox(width: 10),
    okButton(context, okText),
  ],
);

Widget closeButton(context, closeText) => Material(
  color: Colors.transparent,
  child: Ink(
    width: 110,
    height: 40,
    decoration: BoxDecoration(
      borderRadius: .circular(12),
      color: buttonColors.first,
    ),
    child: InkWell(
      borderRadius: .circular(12),
      onTap: () {
        Navigator.pop(context, false);
      },
      child: Center(child: noto600Text(closeText, Colors.white, 15)),
    ),
  ),
);

Widget okButton(context, text) => Material(
  color: Colors.transparent,
  child: Ink(
    width: 110,
    height: 40,
    decoration: BoxDecoration(
      borderRadius: .circular(12),
      gradient: LinearGradient(
        colors: buttonColors,
        begin: .topLeft,
        end: .bottomRight,
      ),
    ),
    child: InkWell(
      borderRadius: .circular(12),
      onTap: () {
        Navigator.pop(context, true);
      },
      child: Center(child: noto600Text(text, Colors.yellow.shade400, 15)),
    ),
  ),
);

Widget baseFiled(context, conroller, label, valid) => TextFormField(
  controller: conroller,
  style: TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontWeight: .w600,
    fontFamily: noto,
  ),
  textAlignVertical: .center,
  cursorColor: Colors.white,
  inputFormatters: [
    FilteringTextInputFormatter.deny(RegExp(' ')), // 공백 입력 불가
  ],
  onTapUpOutside: (event) {
    FocusScope.of(context).unfocus();
  },
  onEditingComplete: () {
    valid();
    FocusScope.of(context).unfocus();
  },
  decoration: InputDecoration(
    border: .none,
    hintText: label,
    hintStyle: TextStyle(
      color: Colors.white.withAlpha(140),
      fontSize: 14,
      fontWeight: .w600,
      fontFamily: noto,
    ),
    contentPadding: .symmetric(horizontal: 20, vertical: 15),
    focusedBorder: OutlineInputBorder(
      borderRadius: .circular(50),
      borderSide: BorderSide(width: pixel(context).clamp(1.2, 1.3), color: Colors.white),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: .circular(50),
      borderSide: BorderSide(width: pixel(context).clamp(1.2, 1.3), color: Colors.white.withAlpha(180)),
    ),
  ),
);

ShowSnackerBar(context, icon, text) =>
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 2),
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: .only(topLeft: .circular(30), topRight: .circular(30)),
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
  style: TextStyle(color: color, fontSize: size, fontWeight: .w700),
);

Text nanum600Text(text, color, double size) => Text(
  text,
  style: TextStyle(color: color, fontSize: size, fontWeight: .w600),
);

Text notoText(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w700,
    fontFamily: noto,
  ),
);

Text noto600Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w600,
    fontFamily: noto,
  ),
);

Text noto500Text(text, color, double size) => Text(
  text,
  style: TextStyle(
    color: color,
    fontSize: size,
    fontWeight: .w500,
    fontFamily: noto,
  ),
);

Widget cloudWidget() => SizedBox(
  height: 300,
  child: Stack(
    children: [
      cloudItem(-15, 100),
      cloudItem(-70, 60),
      cloudItem(190, 85, flip: true),
      cloudItem(175, 20, flip: true),
      cloudItem(5, 0),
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
