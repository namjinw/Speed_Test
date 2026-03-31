import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/page/flow/age_enter.dart';
import 'package:text/page/flow/birth_enter.dart';
import 'package:text/page/flow/birth_time_enter.dart';
import 'package:text/page/flow/check_enter.dart';
import 'package:text/page/flow/gender_enter.dart';
import 'package:text/page/flow/name_enter.dart';
import 'package:text/page/flow/start_enter.dart';
import 'package:text/utils/util.dart';

import '../utils/base_widget.dart';

class DailyFlowPage extends StatefulWidget {
  const DailyFlowPage({super.key});

  @override
  State<DailyFlowPage> createState() => _DailyFlowPageState();
}

class _DailyFlowPageState extends State<DailyFlowPage> {
  bool showMoon = false;
  bool showCloud = false;
  bool showLogo = false;
  bool showGraphic = false;
  bool showText = false;
  bool showButton = false;
  int prevIndex = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(milliseconds: 800));

      showMoon = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 600));

      showCloud = true;
      setState(() {});
      await Future.delayed(Duration(seconds: 1));

      showLogo = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 800));

      showGraphic = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 500));

      showText = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 750));

      showButton = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 600));
    });
  }

  final List<String> titleText = [
    '운명을 엿볼 시간이에요.',
    '이름을 입력해주세요.',
    '나이를 입력해주세요.',
    '성별을 선택해주세요.',
    '태어난 날짜를 입력해주세요.',
    '태어난 시간을 입력해주세요.',
    '입력한 정보가 맞는지 확인해주세요.',
  ];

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
      child: flow(),
    ),
  );

  Widget flow() => ValueListenableBuilder(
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
      ignoring: value == 0 || value == 6 ? true : false,
      child: AnimatedOpacity(
        opacity: value == 0 || value == 6 ? 0 : 1,
        duration: Duration(milliseconds: 150),
        child: Row(
          mainAxisAlignment: .center,
          spacing: 10,
          children: FlowController.backIndex != null ? [
            button('돌아가기', () => FlowController.back(), true)
          ] : [
            button('이전', () => FlowController.pageIndex.value--, true),
            value == 5
                ? button('잘 모르겠어요', () => FlowController.pageIndex.value++, false)
                : SizedBox(),
          ],
        ),
      ),
    ),
  );

  Widget button(text, ontap, leftIcon) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: ontap,
      borderRadius: .circular(40),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: .circular(40),
          color: Colors.white.withAlpha(20),
        ),
        padding: .only(right: leftIcon ? 26 : 10, left: leftIcon ? 10 : 26, top: 12, bottom: 12),
        child: Row(
          spacing: 4,
          children: [
            leftIcon ? SvgPicture.asset('assets/icons/arrow.svg', width: 25) : SizedBox(),
            noto600Text(text, Colors.white, 18),
            !leftIcon ? Transform.flip(flipX: true, child: SvgPicture.asset('assets/icons/arrow.svg', width: 25)) : SizedBox(),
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
      opacity: value == 0 || value == 6 ? 0 : 1,
      child: SafeArea(
        child: Container(
          height: 8,
          color: Colors.white.withAlpha(150),
          child: Row(
            spacing: 2,
            children: .generate(
              5,
              (index) => Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: index < value ? Colors.white : Colors.transparent,
                    borderRadius: .circular(8),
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
      StartEnter(),
      NameEnter(),
      AgeEnter(),
      GenderEnter(),
      BirthEnter(),
      BirthTimeEnter(),
      CheckEnter()
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      prevIndex = value;
    });

    return IgnorePointer(
      ignoring: showButton ? false : true,
      child: AnimatedOpacity(
        opacity: showButton ? 1 : 0,
        duration: Duration(milliseconds: 750),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 400),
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
    top: value == 0 ? 245 : 150,
    child: Column(
      children: [
        AnimatedOpacity(
          duration: Duration(milliseconds: 500),
          opacity: showLogo ? 1 : 0,
          child: SizedBox(
            width: 200,
            child: Image.asset('assets/images/Daily Tarot.png'),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: .translationValues(0, showGraphic ? -15 : 0, 0),
          child: AnimatedOpacity(
            opacity: showGraphic ? 1 : 0,
            duration: Duration(milliseconds: 150),
            child: SizedBox(
              width: 60,
              child: Image.asset('assets/images/graphic.png'),
            ),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: .translationValues(showText ? 0 : 15, -25, 0),
          child: AnimatedOpacity(
            duration: Duration(milliseconds: 200),
            opacity: showText ? 1 : 0,
            child: nanumText(titleText[value], Colors.white, 17),
          ),
        ),
      ],
    ),
    duration: Duration(milliseconds: 400),
    curve: Curves.easeOutBack,
  );

  Widget clouds() => AnimatedPositioned(
    left: 0,
    right: 0,
    bottom: showCloud ? 0 : -40,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 200),
      opacity: showCloud ? 1 : 0,
      child: cloudWidget(),
    ),
    duration: Duration(milliseconds: 700),
    curve: Curves.easeOutBack,
  );

  Widget moon() => Positioned(
    left: 0,
    top: 0,
    child: AnimatedOpacity(
      opacity: showMoon ? 1 : 0,
      duration: Duration(milliseconds: 350),
      child: SizedBox(width: 140, child: Image.asset('assets/images/moon.png')),
    ),
  );
}
