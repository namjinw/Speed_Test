import 'package:dvas/utils/base_widget.dart';
import 'package:flutter/material.dart';

const noto = 'NotoSanKR';
const nanum = 'NaNum';
const background = [Color(0xff3C1363), Color(0xff250B3F)];
const buttonColor = [Color(0xff85677B), Color(0xff3C1463)];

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
            Icon(icon, size: 25, color: Colors.white),
            SizedBox(width: 10),
            noto600Text(text, Colors.white, 12),
          ],
        ),
      ),
    );

double pixel(context) => MediaQuery.of(context).devicePixelRatio;

double sizew(context) => MediaQuery.sizeOf(context).width;

double sizeh(context) => MediaQuery.sizeOf(context).height;
