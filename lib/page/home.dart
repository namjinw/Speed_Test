import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/page/moon.dart';
import 'package:text/page/soul.dart';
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
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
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
          stops: [0.0, 0.5],
        ),
      ),
      child: overlay(),
    ),
  );

  Widget overlay() => Stack(children: [homeContent(), moon()]);

  Widget homeContent() => SingleChildScrollView(
    physics: RangeMaintainingScrollPhysics(),
    child: Stack(
      children: [
        Positioned(
          top: -55,
          left: 0,
          right: 0,
          child: Transform.flip(flipY: true, child: cloudWidget()),
        ),
        Positioned(bottom: -30, left: 0, right: 0, child: cloudWidget()),
        scroll(),
      ],
    ),
  );

  Widget scroll() => Center(
    child: Column(
      children: [
        SizedBox(height: 110),
        title(),
        SizedBox(height: 30),
        soulCard(),
        SizedBox(height: 30),
        tarotList(),
        SizedBox(height: 30),
        masterCard(),
        SizedBox(height: 80),
      ],
    ),
  );

  Widget masterCard() => Padding(
    padding: .symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        nanumText('Daily Master', Colors.white, 20),
        SizedBox(height: 12),
        Container(
          height: 210,
          width: sizew(context),
          decoration: BoxDecoration(
            borderRadius: .circular(12),
            boxShadow: [
              BoxShadow(
                color: buttonColors.first.withAlpha(170),
                blurRadius: 15,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: .circular(12),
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
                          final success = await launchUrl(
                            Uri.parse('https://ko.wikipedia.org/wiki/타로'),
                          );

                          if (!success) {
                            ShowSnackerBar(
                              context,
                              Icons.wifi_off,
                              '페이지를 열지 못햇습니다. 다시 시도해주세요!',
                            );
                            return;
                          }
                        } catch (e) {
                          ShowSnackerBar(
                            context,
                            Icons.wifi_off,
                            '연결을 확인해 주세요!',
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
    left: 15,
    top: 20,
    child: Column(
      crossAxisAlignment: .start,
      children: [
        nanumText('당신만을 위한 상담', Colors.white, 20),
        nanum600Text('당신을 위해 모인 \'데일리마스터\'와', Colors.white.withAlpha(180), 17),
        nanum600Text('직접 이야기를 나누어 보세요.', Colors.white.withAlpha(180), 17),
      ],
    ),
  );

  Widget tarotList() => Column(
    crossAxisAlignment: .start,
    children: [
      Padding(
        padding: .symmetric(horizontal: 20),
        child: nanumText('Daily Tarot List', Colors.white, 20),
      ),
      SizedBox(height: 12),
      SingleChildScrollView(
        scrollDirection: .horizontal,
        physics: PageScrollPhysics(),
        padding: .symmetric(horizontal: 20),
        child: Row(
          children: [tarotCard(.love), SizedBox(width: 15), tarotCard(.fruit)],
        ),
      ),
    ],
  );

  Widget tarotCard(TarotType type) {
    final img = type == .fruit ? 'fruit' : 'love';

    return Container(
      width: 200,
      clipBehavior: .hardEdge,
      decoration: BoxDecoration(borderRadius: .circular(16)),
      child: Stack(
        children: [
          Image.asset('assets/images/${img}_tarot.png'),
          tarotText(type),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () async {
                  await SoulController.Message('아직 준비 중인 기능입니다!');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget tarotText(TarotType type) {
    final title = type == .fruit ? '열매타로' : '인연타로';
    final subtitle = type == .fruit ? '지금 생각하고 있는 일은' : '지금은 힘들지만 그래도,';
    final subtitle2 = type == .fruit ? '어떤 결과로 이어질까?' : '그 삶과 인연이 될 수 있을까?';

    return Positioned(
      left: 15,
      bottom: 15,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          notoText(title, Colors.white, 19),
          SizedBox(height: 2),
          noto600Text(subtitle, Colors.white, 13),
          noto600Text(subtitle2, Colors.white, 13),
        ],
      ),
    );
  }

  Widget soulCard() => Padding(
    padding: .symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        nanumText('Daily Tarot Soul Card', Colors.white, 20),
        SizedBox(height: 12),
        Container(
          width: sizew(context),
          decoration: BoxDecoration(
            borderRadius: .circular(12),
            boxShadow: [
              BoxShadow(
                color: buttonColors.first.withAlpha(170),
                blurRadius: 15,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: .circular(12),
            child: Stack(
              children: [
                Image.asset('assets/images/daily_tarot_soul_card.png'),
                soulText(),
                Positioned.fill(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.pushAndRemoveUntil(
                        context,
                        CupertinoPageRoute(builder: (context) => SoulPage()),
                        (route) => true,
                      ),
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
    right: 15,
    bottom: 20,
    child: Column(
      crossAxisAlignment: .end,
      children: [
        nanumText('Soul Card', Colors.white, 20),
        nanum600Text('운명적인 나만의 데일리 카드!', Colors.white.withAlpha(210), 14),
        nanum600Text('매일 하루를 카운셀링 받으세요.', Colors.white.withAlpha(210), 14),
      ],
    ),
  );

  Widget title() => Column(
    mainAxisSize: .min,
    children: [
      SizedBox(width: 200, child: Image.asset('assets/images/Daily Tarot.png')),
      Transform.translate(
        offset: Offset(0, -10),
        child: SizedBox(
          width: 55,
          child: Image.asset('assets/images/graphic.png'),
        ),
      ),
    ],
  );

  Widget moon() => Positioned(
    right: 20,
    top: 0,
    child: ValueListenableBuilder(
      valueListenable: SoulController.moon,
      builder: (context, value, child) => GestureDetector(
        onTap: () => Navigator.pushAndRemoveUntil(
          context,
          CupertinoPageRoute(builder: (context) => MoonPage()),
          (route) => true,
        ),
        child: SafeArea(
          child: Row(
            mainAxisSize: .min,
            children: [
              Container(
                width: 35,
                decoration: BoxDecoration(
                  borderRadius: .circular(35),
                  boxShadow: [
                    BoxShadow(color: moonColor.withAlpha(70), blurRadius: 20),
                  ],
                ),
                child: Image.asset('assets/images/moon.png'),
              ),
              notoText('${value}', Colors.white, 16),
            ],
          ),
        ),
      ),
    ),
  );
}
