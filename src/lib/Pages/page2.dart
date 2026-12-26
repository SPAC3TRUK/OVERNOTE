import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(MaterialApp(home: Page2()));
}

class Page2 extends StatefulWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  _Page2State createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  late BannerAd _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _initBannerAd();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context),
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.blue[800]),
          backgroundColor: Colors.yellow,
          title: Row(
            children: <Widget>[
              Icon(
                Icons.calendar_month,
                size: 30,
                color: Colors.black,
              ),
              SizedBox(width: 10),
              Text(
                'CALENDAR',
                style: TextStyle(
                  fontFamily: 'CarterOne',
                  fontWeight: FontWeight.w800,
                  fontSize: 30,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          elevation: 10,
        ),
        body: Content(
          isAdLoaded: _isAdLoaded,
          bannerAd: _bannerAd,
        ),
      ),
    );
  }

  void _initBannerAd() {
    _bannerAd = BannerAd(
      size: AdSize(width: 320, height: 50),
      adUnitId: '', // Inserire Url Google admob bannerAD!!
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          // Gestisco il fallimento del caricamento dell'annuncio
        },
      ),
      request: AdRequest(),
    );

    _bannerAd.load();
  }
}

class Content extends StatefulWidget {
  final bool isAdLoaded;
  final BannerAd bannerAd;

  Content({required this.isAdLoaded, required this.bannerAd});

  @override
  _ContentState createState() => _ContentState();
}

class _ContentState extends State<Content> {
  DateTime today = DateTime.now();

  String formatItalianDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year.toString()}";
  }

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      today = day;
    });
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = formatItalianDate(today);

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Text("SELECTED DAY = $formattedDate"),
                Container(
                  child: TableCalendar(
                    locale: "en_US",
                    rowHeight: 43,
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                    ),
                    availableGestures: AvailableGestures.all,
                    selectedDayPredicate: (day) => isSameDay(day, today),
                    focusedDay: today,
                    firstDay: DateTime.utc(2023, 1, 1),
                    lastDay: DateTime.utc(2123, 12, 31),
                    onDaySelected: _onDaySelected,
                    calendarStyle: CalendarStyle(
                      defaultTextStyle: TextStyle().copyWith(fontSize: 16.0),
                      todayDecoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      weekendTextStyle: TextStyle().copyWith(color: Colors.red),
                      outsideDaysVisible: true,
                      weekendDecoration: BoxDecoration(
                        color: Colors.transparent,
                      ),
                      outsideTextStyle: TextStyle().copyWith(color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        widget.isAdLoaded
            ? Container(
          height: widget.bannerAd.size.height.toDouble(),
          width: widget.bannerAd.size.width.toDouble(),
          child: AdWidget(ad: widget.bannerAd),
        )
            : SizedBox(),
      ],
    );
  }
}


/*
 * Copyright (c) 2026 Christian Mosci – Mosci Software.
 * Tutti i diritti riservati.
 *
 * Questo file è parte di OVERNOTE.
 * È distribuito sotto la licenza PolyForm Noncommercial License 1.0.0.
 *
 * L'utilizzo, la modifica e la redistribuzione sono consentiti
 * esclusivamente nel rispetto dei termini della licenza.
 *
 * L'utilizzo commerciale richiede un'autorizzazione separata
 * da parte del titolare dei diritti.
 *
 * Licenza: https://polyformproject.org/licenses/noncommercial/1.0.0
 */

/*
 * Copyright (c) 2026 Christian Mosci – Mosci Software.
 * All rights reserved.
 *
 * This file is part of OVERNOTE.
 * It is distributed under the PolyForm Noncommercial License 1.0.0.
 *
 * Use, modification and redistribution are permitted
 * only in accordance with the terms of the license.
 *
 * Commercial use requires separate permission
 * from the copyright holder.
 *
 * License: https://polyformproject.org/licenses/noncommercial/1.0.0
 */
