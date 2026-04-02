import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:job/util/util.dart';

Widget baseFiled(context, TextEditingController controller, label, valid) =>
    TextFormField(
      onTapUpOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      inputFormatters: [
        FilteringTextInputFormatter.deny(RegExp(' '))
      ],
      onEditingComplete: () {
        valid();
        FocusScope.of(context).unfocus();
      },
      controller: controller,
      cursorColor: Colors.white,
      textAlignVertical: .center,
      style: TextStyle(
        color: Colors.white,
        fontFamily: noto,
        fontSize: 15,
        fontWeight: .w600,
      ),
      decoration: InputDecoration(
        border: .none,
        hintText: label,
        hintStyle: TextStyle(
          color: Colors.white.withAlpha(150),
          fontFamily: noto,
          fontSize: 15,
          fontWeight: .w600,
        ),
        contentPadding: .symmetric(horizontal: 25, vertical: 15),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(50),
          borderSide: BorderSide(
            width: pixel(context).clamp(1.2, 1.3),
            color: Colors.white,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(50),
          borderSide: BorderSide(
            width: pixel(context).clamp(1.2, 1.3),
            color: Colors.white.withAlpha(180),
          ),
        ),
      ),
    );

ShowSanckerBar(context, icon, text) =>
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: .only(topLeft: .circular(30), topRight: .circular(30)),
        ),
        backgroundColor: Colors.black,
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

Widget cloudWidget() => SizedBox(
  height: 300,
  child: Stack(
    children: [
      cloudItem(-20, 105),
      cloudItem(-75, 65),
      cloudItem(190, 90, flip: true),
      cloudItem(170, 25, flip: true),
      cloudItem(5, 0),
    ],
  ),
);

Widget cloudItem(double right, double bottom, {flip = false}) => Positioned(
  right: right,
  bottom: bottom,
  child: Transform.flip(
    flipX: flip,
    child: SizedBox(width: 235, child: Image.asset('assets/images/cloud.png')),
  ),
);
