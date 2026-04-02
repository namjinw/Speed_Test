import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:job/controller/flow_controller.dart';
import 'package:job/page/flow/age_enter.dart';
import 'package:job/page/flow/birth_enter.dart';
import 'package:job/page/flow/birth_time_enter.dart';
import 'package:job/page/flow/blood_enter.dart';
import 'package:job/page/flow/check_enter.dart';
import 'package:job/page/flow/gender_enter.dart';
import 'package:job/page/flow/name_enter.dart';
import 'package:job/page/flow/profile.dart';
import 'package:job/page/flow/start_enter.dart';
import 'package:job/util/util.dart';

import '../util/base_widget.dart';

class FlowPage extends StatefulWidget {
  const FlowPage({super.key});

  @override
  State<FlowPage> createState() => _FlowPageState();
}

class _FlowPageState extends State<FlowPage> {
  int prevIndex = 0;
  final List<String> titleText = [
    '운명을 엿볼 시간이에요.',
    '이름을 입력해주세요.',
    '프로필 사진을 선택해주세요.',
    '나이를 입력해주세요.',
    '성별을 선택해주세요.',
    '혈액형를 선택해주세요.',
    '태어난 날짜를 입력해주세요.',
    '태어난 시간을 입력해주세요.',
    '입력한 정보가 맞는지 확인해주세요.',
  ];

  bool showMoon = false;
  bool showCloud = false;
  bool showLogo = false;
  bool showGraphic = false;
  bool showText = false;
  bool showButton = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(seconds: 1));

      showMoon = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 600));

      showCloud = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 900));

      showLogo = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 700));

      showGraphic = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 500));

      showText = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 800));

      showButton = true;
      setState(() {});
    });
  }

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
          stops: [0.1, 0.7],
        ),
      ),
      child: content(),
    ),
  );

  Widget content() => ValueListenableBuilder(
    valueListenable: FlowController.pageIndex,
    builder: (context, value, child) => Stack(
      children: [
        moon(),
        clouds(),
        title(value),
        pages(value),
        gauge(value),
        prev(value),
      ],
    ),
  );

  Widget prev(value) => Positioned(
    left: 0,
    right: 0,
    bottom: 90,
    child: IgnorePointer(
      ignoring: value == 0 || value == 8 ? true : false,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 150),
        opacity: value == 0 || value == 8 ? 0 : 1,
        child: Row(
          mainAxisAlignment: .center,
          children: FlowController.backIndex != null
              ? [button(() => FlowController.back(), '돌아가기', false)]
              : [
                  button(() => FlowController.pageIndex.value--, '이전', true),
                  value == 7
                      ? button(
                          () => FlowController.pageIndex.value++,
                          '잘 모르겠어요',
                          false,
                        )
                      : SizedBox(),
                ],
        ),
      ),
    ),
  );

  Widget button(ontap, text, iconleft) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(40),
      onTap: ontap,
      child: Container(
        padding: .only(
          left: iconleft ? 15 : 28,
          right: iconleft ? 28 : 15,
          top: 12,
          bottom: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(15),
          borderRadius: .circular(40),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            iconleft
                ? SvgPicture.asset('assets/icons/arrow.svg', width: 30)
                : SizedBox(),
            noto600Text(text, Colors.white, 18),
            !iconleft
                ? Transform.flip(
                    flipX: true,
                    child: SvgPicture.asset(
                      'assets/icons/arrow.svg',
                      width: 30,
                    ),
                  )
                : SizedBox(),
          ],
        ),
      ),
    ),
  );

  Widget gauge(value) => Positioned(
    left: 0,
    right: 0,
    bottom: 0,
    child: Opacity(
      opacity: value == 0 || value == 8 ? 0 : 1,
      child: SafeArea(
        child: Container(
          height: 10,
          child: Row(
            spacing: 2,
            children: .generate(
              7,
              (index) => Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: index < value ? Colors.white : Colors.transparent,
                    borderRadius: .circular(10),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget pages(value) {
    final widgets = [
      const StartEnter(),
      const NameEnter(),
      const ProfileEnter(),
      const AgeEnter(),
      const GenderEnter(),
      const BloodEnter(),
      const BirthEnter(),
      const BirthTimeEnter(),
      const CheckEnter(),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      prevIndex = value;
    });

    return IgnorePointer(
      ignoring: showButton ? false : true,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 700),
        opacity: showButton ? 1 : 0,
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 600),
          transitionBuilder: (child, animation) =>
              (value == 0 && prevIndex == 1) || (value == 1 && prevIndex == 0)
              ? FadeTransition(opacity: animation, child: child)
              : SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: Offset(0.08, 0),
                        end: Offset(0, 0),
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                  child: FadeTransition(opacity: animation, child: child),
                ),
          child: Stack(key: ValueKey(value), children: [widgets[value]]),
        ),
      ),
    );
  }

  Widget title(value) => AnimatedPositioned(
    left: 0,
    right: 0,
    top: value == 0 ? 245 : 145,
    curve: Curves.easeOutBack,
    duration: Duration(milliseconds: 400),
    child: Column(
      children: [
        AnimatedOpacity(
          duration: Duration(milliseconds: 400),
          opacity: showLogo ? 1 : 0,
          child: SizedBox(
            width: 210,
            child: Image.asset('assets/images/Daily Tarot.png'),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          transform: .translationValues(0, showGraphic ? -15 : 0, 0),
          child: AnimatedOpacity(
            duration: Duration(milliseconds: 200),
            opacity: showGraphic ? 1 : 0,
            child: SizedBox(
              width: 60,
              child: Image.asset('assets/images/graphic.png'),
            ),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 500),
          curve: Curves.easeOutBack,
          transform: .translationValues(showText ? 0 : 15, -25, 0),
          child: AnimatedOpacity(
            opacity: showText ? 1 : 0,
            duration: Duration(milliseconds: 250),
            child: nanumText(titleText[value], Colors.white, 18),
          ),
        ),
      ],
    ),
  );

  Widget clouds() => AnimatedPositioned(
    duration: Duration(milliseconds: 600),
    curve: Curves.easeOutCubic,
    left: 0,
    right: 0,
    bottom: showCloud ? 0 : -40,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 400),
      opacity: showCloud ? 1 : 0,
      child: cloudWidget(),
    ),
  );

  Widget moon() => Positioned(
    left: -5,
    top: -5,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 400),
      opacity: showMoon ? 1 : 0,
      child: SizedBox(width: 140, child: Image.asset('assets/images/moon.png')),
    ),
  );
}
