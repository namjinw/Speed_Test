import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text/controller/flow_controller.dart';
import 'package:text/model/user.dart';
import 'package:text/page/flows/age_enter.dart';
import 'package:text/page/flows/birth_enter.dart';
import 'package:text/page/flows/birth_time_enter.dart';
import 'package:text/page/flows/check_enter.dart';
import 'package:text/page/flows/gender_enter.dart';
import 'package:text/page/flows/name_enter.dart';
import 'package:text/page/flows/profile_enter.dart';
import 'package:text/page/flows/start_enter.dart';
import 'package:text/utils/base_widget.dart';
import 'package:text/utils/util.dart';

import '../controller/soul_controller.dart';

class FlowPage extends StatefulWidget {
  const FlowPage({super.key});

  @override
  State<FlowPage> createState() => _FlowPageState();
}

class _FlowPageState extends State<FlowPage> {
  int prevIndex = 0;
  final List titleText = [
    '운명을 엿볼 시간이에요.',
    '이름을 입력해주세요.',
    '나이를 입력해주세요.',
    '성별을 선택해주세요.',
    '태어난 날짜를 입력해주세요.',
    '태어난 시간을 입력해주세요.',
    '프로필 이미지를 선택해주세요.',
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
      await Future.delayed(Duration(milliseconds: 1200));

      showMoon = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 600));

      showCloud = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 750));

      showCloud = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 800));

      showLogo = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 600));

      showGraphic = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 800));

      showText = true;
      setState(() {});
      await Future.delayed(Duration(milliseconds: 700));

      showButton = true;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // 뒤로 가기 X
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return; // 이미 pop 되었다면 무시
        // 뒤로 가기 시 작동하는 함수?
        final bool success = await showDialog(
          context: context,
          builder: (context) =>
              baseAlertDialog(context, '정말 종료하시겠습니까?', '닫기', '종료하기'),
        );

        if (!success) return;

        SystemNavigator.pop(); // 앱 자체 닫기
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: false,
        extendBodyBehindAppBar: true,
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
          stops: [0.0, 0.7],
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
        gauge(value),
        pages(value),
        prev(value),
      ],
    ),
  );

  Widget prev(value) => Positioned(
    bottom: 90,
    left: 0,
    right: 0,
    child: IgnorePointer(
      ignoring: value == 0 || value == 7 ? true : false,
      child: AnimatedOpacity(
        opacity: value == 0 || value == 7 ? 0 : 1,
        duration: Duration(milliseconds: 150),
        child: Row(
          spacing: 10,
          mainAxisAlignment: .center,
          children: FlowController.backIndex != null
              ? [button('돌아가기', () => FlowController.back(), false)]
              : [
                  button('이전', () => FlowController.pageIndex.value--, true),
                  value == 5
                      ? button(
                          '잘 모르겠어요',
                          () => FlowController.pageIndex.value++,
                          false,
                        )
                      : SizedBox(),
                  value == 6
                      ? button(
                          '넘어가기',
                          () => FlowController.pageIndex.value++,
                          false,
                        )
                      : SizedBox(),
                ],
        ),
      ),
    ),
  );

  button(text, ontap, leftIcon) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: .circular(50),
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(20),
          borderRadius: .circular(50),
        ),
        padding: .only(
          left: leftIcon ? 12 : 22,
          right: leftIcon ? 22 : 12,
          bottom: 12,
          top: 12,
        ),
        child: Row(
          spacing: 3,
          children: [
            leftIcon
                ? SvgPicture.asset('assets/icons/arrow.svg', width: 25)
                : SizedBox(),
            NotoText(text, Colors.white, 17),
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
    child: SafeArea(
      child: Opacity(
        opacity: value == 0 || value == 6 || value == 7 ? 0 : 1,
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
      ProfileEnter(),
      CheckEnter(),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      prevIndex = value;
    });

    return IgnorePointer(
      ignoring: showButton ? false : true,
      child: AnimatedOpacity(
        opacity: showButton ? 1 : 0,
        duration: Duration(milliseconds: 700),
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
    top: value == 0 ? 255 : 155,
    child: titleContent(value),
    duration: Duration(milliseconds: 400),
    curve: Curves.easeOutBack,
  );

  Widget titleContent(value) => Column(
    children: [
      AnimatedOpacity(
        opacity: showLogo ? 1 : 0,
        duration: Duration(milliseconds: 300),
        child: SizedBox(
          width: 200,
          child: Image.asset('assets/images/Daily Tarot.png'),
        ),
      ),
      AnimatedContainer(
        width: 60,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        transform: .translationValues(0, showGraphic ? -15 : 0, 0),
        child: AnimatedOpacity(
          opacity: showGraphic ? 1 : 0,
          duration: Duration(milliseconds: 150),
          child: Image.asset('assets/images/graphic.png'),
        ),
      ),
      AnimatedContainer(
        duration: Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
        transform: .translationValues(showText ? 0 : -10, -20, 0),
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 400),
          opacity: showText ? 1 : 0,
          child: NaNumText(titleText[value], Colors.white, 17),
        ),
      ),
    ],
  );

  Widget clouds() => AnimatedPositioned(
    duration: Duration(milliseconds: 600),
    curve: Curves.easeOutBack,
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
    child: AnimatedOpacity(
      duration: Duration(milliseconds: 300),
      opacity: showMoon ? 1 : 0,
      child: SizedBox(width: 145, child: Image.asset('assets/images/moon.png')),
    ),
  );
}
