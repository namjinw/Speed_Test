import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text/page/widget/card_guide.dart';
import 'package:text/page/widget/soul_history.dart';
import 'package:text/utils/util.dart';

import '../../controller/card_controller.dart';
import '../../controller/soul_controller.dart';
import '../../utils/base_widget.dart';

class HomeTapButtons extends StatefulWidget {
  const HomeTapButtons({super.key});

  @override
  State<HomeTapButtons> createState() => _HomeTapButtonsState();
}

class _HomeTapButtonsState extends State<HomeTapButtons> {
  bool buttonsShow = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [mainButton(), cardHistory(), cardInformation(), bestCard()],
    );
  }

  Widget mainButton() => Positioned(
    right: 20,
    bottom: 50,
    child: Container(
      width: 60,
      height: 60,
      clipBehavior: .none,
      decoration: BoxDecoration(
        color: buttonColor.last,
        shape: .circle,
        boxShadow: [BoxShadow(color: buttonColor.first, blurRadius: 8)],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: .circular(60),
          splashColor: buttonColor.first,
          onTap: () {
            buttonsShow = !buttonsShow;
            setState(() {});
          },
          child: Center(
            child: Image.asset('assets/images/graphic.png', width: 50),
          ),
        ),
      ),
    ),
  );

  Widget bestCard() => baseButton(
    () async {
      await SoulController.message('아직 준비중인 기능입니다!');
    },
    'star_border',
    buttonsShow ? 25 : 20,
    buttonsShow ? 130 : 50,
  );

  Widget cardInformation() => baseButton(
    () async {
      buttonsShow = false;
      setState(() {});

      Navigator.pushAndRemoveUntil(
        context,
        CupertinoPageRoute(builder: (context) => CardGuide()),
        (route) => true,
      );
    },
    'book',
    buttonsShow ? 80 : 20,
    buttonsShow ? 110 : 50,
  );

  Widget cardHistory() => baseButton(
    () {
      final cards = CardController.saveCardList;
      if (cards.isEmpty) {
        ShowSnackBar(
          context,
          Icons.notifications_active_outlined,
          '아직 소울 카드 기록이 없습니다.',
        );
        return;
      }
      buttonsShow = false;
      setState(() {});

      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              FadeTransition(opacity: animation, child: SoulHistory()),
        ),
        (route) => true,
      );
    },
    'history',
    buttonsShow ? 100 : 20,
    buttonsShow ? 50 : 50,
  );

  Widget baseButton(ontap, icon, double right, double bottom) =>
      AnimatedPositioned(
        duration: Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        right: right,
        bottom: bottom,
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 120),
          opacity: buttonsShow ? 1 : 0,
          child: IgnorePointer(
            ignoring: buttonsShow ? false : true,
            child: Container(
              width: 50,
              height: 50,
              clipBehavior: .none,
              decoration: BoxDecoration(
                color: buttonColor.first,
                shape: .circle,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: .circular(60),
                  onTap: ontap,
                  child: Stack(
                    alignment: .center,
                    children: [
                      Align(
                        child: SvgPicture.asset(
                          'assets/icons/${icon}.svg',
                          width: 30,
                        ),
                        alignment: .center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}
