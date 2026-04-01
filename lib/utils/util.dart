import 'package:flutter/material.dart';

const noto = 'NotoSansKR';
const nanum = 'NaNum';
const background = [Color(0xff3B1362), Color(0xff260B3F)];
const buttonColor = [Color(0xff806279), Color(0xff3C1463)];
const moonColor = Color(0xfffdf6d3);

double pixel(context) => MediaQuery.of(context).devicePixelRatio; // 디바이스 pixel밀도 가져옴
double sizew(context) => MediaQuery.sizeOf(context).width;
double sizeh(context) => MediaQuery.sizeOf(context).height;
