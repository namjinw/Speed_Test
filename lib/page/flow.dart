import 'package:check2/controller/flow_controller.dart';
import 'package:check2/page/flow/age_enter.dart';
import 'package:check2/page/flow/birth_enter.dart';
import 'package:check2/page/flow/birth_time_enter.dart';
import 'package:check2/page/flow/check_enter.dart';
import 'package:check2/page/flow/gender_enter.dart';
import 'package:check2/page/flow/name_enter.dart';
import 'package:check2/page/flow/profile_enter.dart';
import 'package:check2/page/flow/start_enter.dart';
import 'package:check2/util/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    '이름을 입력해주세요',
    '나이를 입력해주세요',
    '성별을 선택해주세요',
    '태어난 날짜를 입력해주세요',
    '태어난 시간을 입력해주세요',
    '프로필을 선택해주세요',
    '입력한 정보가 맞는지 확인해주세요',
  ];

  bool showMoon = false;
  bool showCloud = false;
  bool showLogo = false;
  bool showGraphic = false;
  bool showText = false;
  bool showButton = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(milliseconds: 500));

      showMoon = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 700));

      showCloud = true;
      setState(() {});
      await Future.delayed(Duration(seconds: 1));

      showLogo = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 700));

      showGraphic = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 500));

      showText = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 600));

      showButton = true;
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final bool success = await showDialog(
          context: context,
          builder: (context) =>
              baseAlertDialog(context, '정말로 종료 하시겠습니까?', '닫기', '종료하기'),
        );

        if (!success) return;

        SystemNavigator.pop();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        body: back(),
      ),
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
    bottom: 85,
    child: IgnorePointer(
      ignoring: value == 0 || value == 7 ? true : false,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 150),
        opacity: value == 0 || value == 7 ? 0 : 1,
        child: Row(
          spacing: 10,
          mainAxisAlignment: .center,
          children: FlowController.backIndex != null ? [
            button('돌아가기', () => FlowController.back(), true),
          ] : [
            button('이전', () => FlowController.pageIndex.value--, true),
            value == 5 ? button('잘 모르겠어요', () => FlowController.pageIndex.value++, false) : SizedBox(),
            value == 6 ? button('넘어가기', () => FlowController.pageIndex.value++, false) : SizedBox(),
          ],
        ),
      ),
    ),
  );

  Widget button(text, ontap, leftIcon) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(40),
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: .circular(40),
          color: Colors.white.withAlpha(15),
        ),
        padding: .only(
          right: leftIcon ? 28 : 12,
          left: leftIcon ? 12 : 28,
          bottom: 11,
          top: 11,
        ),
        child: Row(
          spacing: 2,
          mainAxisAlignment: .center,
          children: [
            leftIcon
                ? SvgPicture.asset('assets/icons/arrow.svg', width: 28)
                : SizedBox(),
            notoText(text, Colors.white, 17),
            !leftIcon
                ? Transform.flip(
                    flipX: true,
                    child: SvgPicture.asset(
                      'assets/icons/arrow.svg',
                      width: 28,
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
      opacity: value == 0 || value >= 6 ? 0 : 1,
      child: SafeArea(
        child: Container(
          height: 10,
          color: Colors.white.withAlpha(120),
          child: Row(
            spacing: 2,
            children: .generate(
              5,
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
    final widget = [
      const StartEnter(),
      const NameEnter(),
      const AgeEnter(),
      const GenderEnter(),
      const BirthEnter(),
      const BirthTimeEnter(),
      const ProfileEnter(),
      const CheckEnter()
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      prevIndex = value;
    });

    return IgnorePointer(
      ignoring: showButton ? false : true,
      child: AnimatedOpacity(
        opacity: showButton ? 1 : 0,
        duration: Duration(milliseconds: 800),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 450),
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
          child: Stack(key: ValueKey(value), children: [widget[value]]),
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
          duration: Duration(milliseconds: 450),
          opacity: showLogo ? 1 : 0,
          child: SizedBox(
            width: 210,
            child: Image.asset('assets/images/Daily Tarot.png'),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          transform: .translationValues(0, showGraphic ? -15 : 0, 0),
          child: AnimatedOpacity(
            duration: Duration(milliseconds: 150),
            opacity: showGraphic ? 1 : 0,
            child: SizedBox(
              width: 60,
              child: Image.asset('assets/images/graphic.png'),
            ),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 400),
          transform: .translationValues(showText ? 0 : 15, -25, 0),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            duration: Duration(milliseconds: 100),
            opacity: showText ? 1 : 0,
            child: nanumText(titleText[value], Colors.white, 18),
          ),
        ),
      ],
    ),
    duration: Duration(milliseconds: 400),
    curve: Curves.easeOutBack,
  );

  Widget clouds() => AnimatedPositioned(
    duration: Duration(milliseconds: 650),
    curve: Curves.easeOutCubic,
    left: 0,
    right: 0,
    bottom: showCloud ? 0 : -40,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 350),
      opacity: showCloud ? 1 : 0,
      child: cloudWidget(),
    ),
  );

  Widget moon() => Positioned(
    left: -5,
    top: -5,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 450),
      opacity: showMoon ? 1 : 0,
      child: SizedBox(width: 150, child: Image.asset('assets/images/moon.png')),
    ),
  );
}
