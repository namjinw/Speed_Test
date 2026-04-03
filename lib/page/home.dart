import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/tarot_card.dart';
import 'package:text/page/fruit.dart';
import 'package:text/page/love.dart';
import 'package:text/page/moon.dart';
import 'package:text/page/soul.dart';
import 'package:text/page/widget/soul_history.dart';
import 'package:text/utils/base_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/util.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
      child: overlay(),
    ),
  );

  Widget overlay() => Stack(children: [content(), moon(), cardHistory()]);

  Widget cardHistory() {
    final cards = CardController.saveCardList;

    return Positioned(
      right: 20,
      bottom: 50,
      child: GestureDetector(
        onDoubleTap: () {},
        child: Container(
          width: 60,
          height: 60,
          clipBehavior: .none,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(100),
            shape: .circle
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: .circular(60),
              onTap: () {
                if (cards.isEmpty) {
                  ShowSnackBar(
                    context,
                    Icons.notifications_active_outlined,
                    '아직 소울 카드 기록이 없습니다.',
                  );
                  return;
                }

                Navigator.pushAndRemoveUntil(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        FadeTransition(
                          opacity: animation,
                          child: SoulHistory(),
                        ),
                  ),
                  (route) => true,
                );
              },
              child: Stack(
                alignment: .center,
                children: [
                  Align(
                    child: SvgPicture.asset('assets/icons/history.svg', width: 30,),
                    alignment: .center,
                  ),
                  ...List.generate(
                    cards.length,
                    (index) => cardItem(cards[index], index * 10),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget cardItem(TarotCard e, double y) => Positioned(
    bottom: y - 180,
    left: - sizew(context) / 2 + 50,
    child: Hero(
      tag: e.number,
      child: Container(
        width: 80,
        child: Image.asset('assets/images/tarot_card_back.png'),
      ),
    ),
  );

  Widget content() => SingleChildScrollView(
    physics: RangeMaintainingScrollPhysics(),
    child: Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: -20,
          child: Transform.flip(flipY: true, child: cloudWidget()),
        ),
        Positioned(left: 0, right: 0, bottom: -30, child: cloudWidget()),
        homeContent(),
      ],
    ),
  );

  Widget homeContent() => Column(
    children: [
      SizedBox(height: 100),
      title(),
      SizedBox(height: 40),
      soulCard(),
      SizedBox(height: 30),
      tarotList(),
      SizedBox(height: 30),
      masterCard(),
      SizedBox(height: 120),
    ],
  );

  Widget masterCard() => Padding(
    padding: .symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        NaNumText('Daily Master', Colors.white, 22),
        SizedBox(height: 12),
        Container(
          width: sizew(context),
          height: 210,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: buttonColor.first.withAlpha(120),
                blurRadius: 20,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: .circular(16),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/daily_master.png',
                    fit: .cover,
                  ),
                ),
                masterText(),
                Positioned.fill(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () async {
                        try {
                          final bool success = await launchUrl(
                            Uri.parse('https://ko.wikipedia.org/wiki/타로'),
                          );

                          if (!success) {
                            ShowSnackBar(
                              context,
                              Icons.error_outline,
                              '잠시 후 다시 시도해주십시오.',
                            );
                            return;
                          }
                        } catch (e) {
                          ShowSnackBar(
                            context,
                            Icons.wifi_off,
                            '연결을 다시 확인해주세요.',
                          );
                          return;
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  Widget masterText() => Positioned(
    top: 25,
    left: 20,
    child: Column(
      crossAxisAlignment: .start,
      children: [
        NaNumText('당신만을 위한 상담', Colors.white, 20),
        NaNum600Text('당신을 위해 모인 ‘데일리마스터’와', Colors.white.withAlpha(190), 16),
        NaNum600Text('직접 이야기를 나누어 보세요.', Colors.white.withAlpha(190), 16),
      ],
    ),
  );

  tarotList() => Column(
    crossAxisAlignment: .start,
    children: [
      Padding(
        padding: .symmetric(horizontal: 20),
        child: NaNumText('Daily Tarot Soul Card', Colors.white, 22),
      ),
      SizedBox(height: 12),
      SingleChildScrollView(
        padding: .symmetric(horizontal: 20),
        scrollDirection: .horizontal,
        physics: PageScrollPhysics(),
        child: Row(
          children: [tarotCard(.love), SizedBox(width: 15), tarotCard(.fruit)],
        ),
      ),
    ],
  );

  Widget tarotCard(TarotType type) {
    final img = type == .fruit ? 'fruit' : 'love';
    final page = type == .fruit ? FruitPage() : LovePage();

    return Container(
      width: 200,
      clipBehavior: .hardEdge,
      decoration: BoxDecoration(
        borderRadius: .circular(16),
        boxShadow: [
          BoxShadow(color: buttonColor.first.withAlpha(120), blurRadius: 20),
        ],
      ),
      child: Stack(
        children: [
          Image.asset('assets/images/${img}_tarot.png'),
          tarotText(type),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () async {
                  Navigator.pushAndRemoveUntil(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          ScaleTransition(
                            scale: Tween<double>(begin: 1.1, end: 1).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutCubic,
                              ),
                            ),
                            child: FadeTransition(
                              opacity: animation,
                              child: page,
                            ),
                          ),
                    ),
                    (route) => true,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget tarotText(TarotType type) {
    final titleText = type == .fruit ? '열매타로' : '인연타로';
    final subText1 = type == .fruit ? '지금 생각하고 있는 일은' : '지금은 힘들지만 그래도,';
    final subText2 = type == .fruit ? '어던 결과로 이어질까?' : '그 사람과 인연이 될 수 있을까?';

    return Positioned(
      left: 15,
      bottom: 15,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          NotoText(titleText, Colors.white, 19),
          SizedBox(height: 2),
          Noto600Text(subText1, Colors.white, 13),
          Noto600Text(subText2, Colors.white, 13),
        ],
      ),
    );
  }

  Widget soulCard() => Padding(
    padding: .symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        NaNumText('Daily Tarot Soul Card', Colors.white, 22),
        SizedBox(height: 12),
        Container(
          width: sizew(context),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: buttonColor.first.withAlpha(120),
                blurRadius: 20,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: .circular(16),
            child: Stack(
              children: [
                Image.asset('assets/images/daily_tarot_soul_card.png'),
                soulText(),
                Positioned.fill(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          CupertinoPageRoute(builder: (context) => SoulPage()),
                          (route) => true,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );

  Widget soulText() => Positioned(
    right: 25,
    bottom: 20,
    child: Column(
      crossAxisAlignment: .end,
      children: [
        NaNumText('Soul Card', Colors.white, 20),
        NaNum600Text('운명적인 나만의 데일리 카드!', Colors.white.withAlpha(190), 14),
        NaNum600Text('매일 하루를 카운셀링 받으세요', Colors.white.withAlpha(190), 14),
      ],
    ),
  );

  Widget title() => Center(
    child: Column(
      children: [
        SizedBox(
          width: 220,
          child: Image.asset('assets/images/Daily Tarot.png'),
        ),
        Transform.translate(
          offset: Offset(0, -15),
          child: SizedBox(
            width: 60,
            child: Image.asset('assets/images/graphic.png'),
          ),
        ),
      ],
    ),
  );

  Widget moon() => Positioned(
    right: 15,
    top: 0,
    child: ValueListenableBuilder(
      valueListenable: SoulController.moon,
      builder: (context, value, child) => SafeArea(
        child: GestureDetector(
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              CupertinoPageRoute(builder: (context) => MoonPage()),
              (route) => true,
            );
          },
          child: Row(
            mainAxisAlignment: .end,
            children: [
              Container(
                width: 35,
                child: Image.asset('assets/images/moon.png'),
                decoration: BoxDecoration(
                  borderRadius: .circular(35),
                  boxShadow: [
                    BoxShadow(blurRadius: 18, color: moonColor.withAlpha(50)),
                  ],
                ),
              ),

              NotoText('${value}', Colors.white, 16),
            ],
          ),
        ),
      ),
    ),
  );
}
