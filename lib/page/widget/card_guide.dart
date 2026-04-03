import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text/controller/card_controller.dart';
import 'package:text/controller/soul_controller.dart';
import 'package:text/model/tarot_card.dart';

import '../../utils/base_widget.dart';
import '../../utils/util.dart';

class CardGuide extends StatefulWidget {
  const CardGuide({super.key});

  @override
  State<CardGuide> createState() => _CardGuideState();
}

class _CardGuideState extends State<CardGuide>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late List<TarotCard> cardInfos;
  int currentPage = 0;
  final PageController _controller = PageController(viewportFraction: 0.55);

  void setList() {
    cardInfos = switch (CardController.cardType) {
          .soul => CardController.soulList,
          .love => CardController.loveList,
          .fruit => CardController.fruitList,
      _ => CardController.soulList,
    };
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
    setList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _controller.dispose();
    super.dispose();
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
      cardList(),
      prev(),
    ],
  );

  Widget cardList() => Center(
    child: Column(
      children: [
        SizedBox(height: 100),
        title(),
        SizedBox(height: 45),
        cardScroll(),
        SizedBox(height: 85),
        button(),
      ],
    ),
  );

  Widget button() => Container(
    width: 180,
    height: 55,
    decoration: BoxDecoration(
      borderRadius: .circular(55),
      boxShadow: [
        BoxShadow(
          color: buttonColor.first.withAlpha(80),
          offset: Offset(0, 10),
          blurRadius: 18,
        ),
      ],
      gradient: LinearGradient(
        colors: buttonColor,
        stops: [0.0, 0.9],
        begin: .topLeft,
        end: .bottomCenter,
      ),
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: .circular(55),
        onTap: () async {
          showModalBottomSheet(
            context: context,
            constraints: BoxConstraints(maxHeight: sizeh(context) / 0.8),
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => cardSection(),
          );
        },
        child: Row(
          mainAxisAlignment: .center,
          children: [NaNumText('카드 내용 보기', Colors.white, 17)],
        ),
      ),
    ),
  );

  Widget cardSection() => StatefulBuilder(
    builder: (context, bottomSetState) =>  Container(
      width: sizew(context),
      padding: .symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: .only(topLeft: .circular(30), topRight: .circular(30)),
        gradient: LinearGradient(
          colors: [background.first, background.first.withAlpha(250)],
          begin: .topCenter,
          end: .bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          SizedBox(height: 10),
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(100),
              borderRadius: .circular(10),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(child: Image.asset('assets/images/graphic.png'), width: 60),
          SizedBox(height: 5),
          NaNumText('카드 풀이', Colors.white, 22),
          Container(
            width: 100,
            height: 2,
            margin: EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.white.withAlpha(150),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          cardType(bottomSetState),
          SizedBox(height: 10),
          cardStory(),
          SizedBox(height: 80),
        ],
      ),
    ),
  );

  Widget cardType(bottomSetState) {
    final List title = ['소울', '인연', '열매'];

    return Container(
      width: sizew(context),
      height: 50,
      child: TabBar(
        physics: PageScrollPhysics(),
        indicatorColor: Colors.white,
        dividerHeight: 3,
        indicatorSize: .tab,
        onTap: (value) {
          CardController.cardType = switch (_tabController.index) {
            0 => .soul,
            1 => .love,
            2 => .fruit,
            _ => .soul,
          };

          setList();
          bottomSetState(() {});
          print(cardInfos.first.storytelling);
        },
        labelColor: Colors.white,
        labelStyle: TextStyle(
          fontSize: 20,
          fontWeight: .w700,
          fontFamily: noto,
        ),
        dividerColor: Colors.transparent,
        controller: _tabController,
        unselectedLabelColor: Colors.white.withAlpha(100),
        tabs: .generate(3, (index) => tapItem(title[index])),
      ),
    );
  }

  Widget tapItem(text) => Tab(text: text);

  Widget cardStory() => Container(
    height: 300,
    decoration: BoxDecoration(
      color: Colors.white.withAlpha(30),
      borderRadius: .circular(16),
    ),
    child: SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20),
      physics: BouncingScrollPhysics(),
      child: Column(
        children: [
          SizedBox(height: 10),
          Text(
            cardInfos[currentPage].storytelling
                .split('.')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .join('.\n\n'),
            textAlign: .center,
            style: TextStyle(
              color: Colors.white.withAlpha(220),
              fontWeight: .w600,
              fontSize: 16,
              fontFamily: noto,
              height: 1.8,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: 40),
        ],
      ),
    ),
  );

  Widget cardScroll() => Container(
    width: sizew(context),
    height: 300,
    child: PageView(
      onPageChanged: (value) {
        currentPage = value;
        setState(() {});
      },
      controller: _controller,
      physics: PageScrollPhysics(),
      children: .generate(cardInfos.length, (index) {
        final double scale = currentPage - index == 0 ? 1.2 : 0.9;

        return card(cardInfos[index], scale);
      }),
    ),
  );

  Widget card(TarotCard card, double scale) => TweenAnimationBuilder(
    duration: Duration(milliseconds: 500),
    curve: Curves.easeOutCirc,
    tween: Tween(begin: 0.9, end: scale),
    builder: (context, value, child) => Transform.scale(
      scale: value,
      child: Center(
        child: Container(
          height: 250,
          decoration: BoxDecoration(borderRadius: .circular(8)),
          clipBehavior: .hardEdge,
          child: Image.asset('assets/images/tarot_cards/${card.image}'),
        ),
      ),
    ),
  );

  Widget title() => Center(
    child: Column(
      children: [
        NaNum600Text('카드 정보', Colors.white, 26),
        SizedBox(height: 25),
        AnimatedSwitcher(
          duration: Duration(milliseconds: 250),
          transitionBuilder: (child, animation) =>
              FadeTransition(opacity: animation, child: child),
          child: SizedBox(
            key: ValueKey(currentPage),
            child: NaNum600Text(
              '${cardInfos[currentPage].number}번 ${cardInfos[currentPage].name}',
              Colors.white,
              22,
            ),
          ),
        ),
      ],
    ),
  );

  Widget prev() => Positioned(
    left: 0,
    top: 0,
    child: SafeArea(
      child: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: SvgPicture.asset('assets/icons/arrow.svg', width: 25),
      ),
    ),
  );
}
