import 'package:dvas/controller/flow_controller.dart';
import 'package:dvas/page/flow/age_enter.dart';
import 'package:dvas/page/flow/birth_time_enter.dart';
import 'package:dvas/page/flow/birth_enter.dart';
import 'package:dvas/page/flow/check_enter.dart';
import 'package:dvas/page/flow/gender_enter.dart';
import 'package:dvas/page/flow/name_enter.dart';
import 'package:dvas/page/flow/profile_enter.dart';
import 'package:dvas/page/flow/start_enter.dart';
import 'package:dvas/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/base_widget.dart';

class FlowPage extends StatefulWidget {
  const FlowPage({super.key});

  @override
  State<FlowPage> createState() => _FlowPageState();
}

class _FlowPageState extends State<FlowPage> {
  int backIndex = 0;
  final List<String> titleText = [
    '운명을 엿볼 시간이애요.',
    '이름을 입력해주세요.',
    '나이를 입력해주세요.',
    '성별을 선택해주세요.',
    '태어난 날짜를 입력해주세요.',
    '태어난 시간을 입력해주세요.',
    '프로필 사진을 입력해주세요.',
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
      await Future.delayed(Duration(milliseconds: 700));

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
      await Future.delayed(Duration(milliseconds: 650));

      showText = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 900));

      showButton = true;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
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
    right: 0,
    left: 0,
    bottom: 60,
    child: IgnorePointer(
      ignoring: value == 0 || value == 7 ? true : false,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 150),
        opacity: value == 0 || value == 7 ? 0 : 1,
        child: Row(
          spacing: 12,
          mainAxisAlignment: .center,
          children: FlowController.backIndex != null
              ? [button('정보 확인', () => FlowController.back(), leftIcon: false)]
              : [
                  button('이전', () => FlowController.pageIndex.value--),
                  value == 5
                      ? button(
                          '잘 모르겠어요',
                          () => FlowController.pageIndex.value++,
                          leftIcon: false,
                        )
                      : SizedBox(),
                  value == 6
                      ? button(
                          '넘어가기',
                          () => FlowController.pageIndex.value++,
                          leftIcon: false,
                        )
                      : SizedBox(),
                ],
        ),
      ),
    ),
  );

  Widget button(text, ontap, {leftIcon = true}) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(50),
      onTap: ontap,
      child: Container(
        padding: .only(
          top: 12,
          bottom: 12,
          left: leftIcon ? 12 : 25,
          right: leftIcon ? 22 : 12,
        ),
        decoration: BoxDecoration(
          borderRadius: .circular(50),
          color: Colors.white.withAlpha(20),
        ),
        child: Row(
          spacing: 3,
          children: [
            leftIcon
                ? SvgPicture.asset('assets/icons/arrow.svg', width: 25)
                : SizedBox(),
            noto600Text(text, Colors.white, 18),
            !leftIcon
                ? Transform.flip(
                    flipX: true,
                    child: SvgPicture.asset(
                      'assets/icons/arrow.svg',
                      width: 25,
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
          height: 8,
          color: Colors.white.withAlpha(150),
          child: Row(
            spacing: 2,
            children: .generate(
              5,
              (index) => Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: .circular(8),
                    color: index < value ? Colors.white : Colors.transparent,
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
      const AgeEnter(),
      const GenderEnter(),
      const BirthEnter(),
      const BirthTimeEnter(),
      const ProfileEnter(),
      const CheckEnter(),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      backIndex = value;
    });

    return IgnorePointer(
      ignoring: showButton ? false : true,
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 700),
        opacity: showButton ? 1 : 0,
        child: AnimatedSwitcher(
          transitionBuilder: (child, animation) =>
              (value == 0 && backIndex == 1) || (value == 1 && backIndex == 0)
              ? FadeTransition(opacity: animation, child: child)
              : SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: Offset(0.2, 0),
                        end: Offset(0, 0),
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCirc,
                        ),
                      ),
                  child: FadeTransition(opacity: animation, child: child),
                ),
          duration: Duration(milliseconds: 500),
          child: Stack(key: ValueKey(value), children: [widgets[value]]),
        ),
      ),
    );
  }

  Widget title(value) => AnimatedPositioned(
    duration: Duration(milliseconds: 400),
    curve: Curves.easeOutBack,
    left: 0,
    right: 0,
    top: value == 0 ? 245 : 145,
    child: Column(
      children: [
        AnimatedOpacity(
          opacity: showLogo ? 1 : 0,
          duration: Duration(milliseconds: 500),
          child: SizedBox(
            width: 210,
            child: Image.asset('assets/images/Daily Tarot.png'),
          ),
        ),
        AnimatedContainer(
          duration: Duration(milliseconds: 400),
          transform: .translationValues(0, showGraphic ? -15 : 0, 0),
          curve: Curves.easeOutCirc,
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
          curve: Curves.easeOutCirc,
          transform: .translationValues(showText ? 0 : -15, -25, 0),
          child: AnimatedOpacity(
            opacity: showText ? 1 : 0,
            duration: Duration(milliseconds: 150),
            child: nanumText(titleText[value], Colors.white, 18),
          ),
        ),
      ],
    ),
  );

  Widget clouds() => AnimatedPositioned(
    duration: Duration(milliseconds: 450),
    curve: Curves.easeOutCubic,
    left: 0,
    right: 0,
    bottom: showCloud ? 0 : -40,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 200),
      opacity: showCloud ? 1 : 0,
      child: cloudWidget(),
    ),
  );

  Widget moon() => Positioned(
    left: 0,
    top: 0,
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 300),
      opacity: showMoon ? 1 : 0,
      child: SizedBox(width: 145, child: Image.asset('assets/images/moon.png')),
    ),
  );
}
