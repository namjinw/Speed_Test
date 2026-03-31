import 'package:flutter/material.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/page/card.dart';

import '../utils/base_widget.dart';
import '../utils/util.dart';

class FruitPage extends StatefulWidget {
  const FruitPage({super.key});

  @override
  State<FruitPage> createState() => _FruitPageState();
}

class _FruitPageState extends State<FruitPage> {
  List<int> cardValues = [0, 1, 2, 3, 4, 5, 6, 7, 8];
  final List<Alignment> baseAlignment = [
    .topLeft,
    .topCenter,
    .topRight,
    .centerLeft,
    .center,
    .centerRight,
    .bottomLeft,
    .bottomCenter,
    .bottomRight,
  ];

  late List<Alignment> currentAlignment;
  int? selected;
  bool shuffle = false;
  Duration time = Duration(milliseconds: 550);

  @override
  void initState() {
    super.initState();
    cardValues.shuffle();
    currentAlignment = baseAlignment;
  }

  Future<void> shuffleCard() async {
    selected = null;
    shuffle = true;
    cardValues.shuffle();
    currentAlignment = .generate(baseAlignment.length, (index) => .center);
    setState(() {});
    await Future.delayed(Duration(milliseconds: 700));

    time = Duration(milliseconds: 400);

    for (int i = 0; i < currentAlignment.length; i++) {
      currentAlignment[i] = baseAlignment[i];
      setState(() {});
      await Future.delayed(Duration(milliseconds: i == 4 ? 0 : 450));
    }

    time = Duration(milliseconds: 550);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      body: back(),
    );
  }

  Widget back() => SizedBox.expand(
    child: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: background,
          begin: .topCenter,
          end: .bottomCenter,
          stops: [0.0, 0.7],
        ),
      ),
      child: content(),
    ),
  );

  Widget content() => Stack(
    children: [
      Positioned(
        left: 0,
        right: 0,
        top: -20,
        child: Transform.flip(flipY: true, child: cloudWidget()),
      ),
      Positioned(left: 0, right: 0, bottom: -30, child: cloudWidget()),
      screenContent(),
    ],
  );

  Widget screenContent() => Center(
    child: Column(
      children: [
        SizedBox(height: 40),
        title(),
        SizedBox(height: 30),
        tarot(),
        SizedBox(height: 45),
        button('셔플', () {
          shuffleCard();
        }),
      ],
    ),
  );

  button(text, ontap) => Row(
    mainAxisAlignment: .center,
    children: [
      Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: .circular(50),
          onTap: ontap,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(20),
              borderRadius: .circular(50),
            ),
            padding: .symmetric(horizontal: 30, vertical: 12),
            child: Center(child: NotoText(text, Colors.white, 16)),
          ),
        ),
      ),
    ],
  );

  Widget tarot() => Container(
    height: 450,
    padding: .symmetric(horizontal: 50),
    width: sizew(context),
    child: Stack(
      children: .generate(currentAlignment.length, (index) => card(index)),
    ),
  );

  Widget card(index) => AnimatedAlign(
    alignment: currentAlignment[index],
    duration: time,
    curve: Curves.easeOutCubic,
    child: GestureDetector(
      onTap: () {
        if (!shuffle) {
          ShowSnackBar(context, Icons.touch_app_outlined, '먼저 셔플을 해주세요!');
          return;
        }

        if (selected == cardValues[index]) {
          CardController.cardType = .fruit;
          CardController.fruitCardNum = selected;
          Navigator.pushAndRemoveUntil(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  FadeTransition(opacity: animation, child: CardPage()),
            ),
            (route) => false
          );
        }

        selected = cardValues[index];
        setState(() {});
      },
      child: AnimatedContainer(
        clipBehavior: .hardEdge,
        decoration: BoxDecoration(borderRadius: .circular(8)),
        transform: .translationValues(
          0,
          selected == cardValues[index] ? -30 : 0,
          0,
        ),
        duration: Duration(milliseconds: 350),
        curve: Curves.easeOutBack,
        width: 90,
        child: Hero(
          tag: cardValues[index],
          child: Image.asset('assets/images/tarot_card_back.png'),
        ),
      ),
    ),
  );

  Widget title() => Column(
    children: [
      SizedBox(width: 60, child: Image.asset('assets/images/graphic.png')),
      Transform.translate(
        offset: Offset(0, -5),
        child: Column(
          children: [
            NaNumText('열매타로를 선택하셨네요.', Colors.white, 18),
            NaNumText('신중하게 카드 1장을 선택해주세요.', Colors.white, 18),
          ],
        ),
      ),
      SizedBox(height: 4),
      Noto600Text(
        '지금 생각하고 있는 일을 어떤 결과로 이어질까요?',
        Colors.white.withAlpha(180),
        13,
      ),
    ],
  );
}
