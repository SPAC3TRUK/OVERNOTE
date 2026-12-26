import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:overnote1/Util/dialog_box.dart';
import 'package:overnote1/Util/todo_tile.dart';
import 'package:overnote1/data/database.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'Pages/page2.dart';
import 'package:hive/hive.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key});

  @override
  State<HomePage> createState() => _HomePageState();
}

Future<void> _refresh() {
  return Future.delayed(Duration(seconds: 2));
}

class _HomePageState extends State<HomePage> {
  Widget? _currentImage;
  bool showRandomImage = true; // variabile booleana per il toggle disattiva e attiva funzione ambientale
  late SharedPreferences _prefs;
  int _appOpenCounter = 0;


  // riferimento ad Hive.box
  final _myBox = Hive.box('mybox');
  ToDoDataBase db = ToDoDataBase();
  late InterstitialAd interstitialAd;
  final String interstitialAdUnitId = " "; // inserire url google admob interstitialad!!
  int buttonClickCounter = 0;
  int buttonClickCounter2 = 0;
  bool isAdLoaded = false;
  final _controller = TextEditingController();

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          interstitialAd = ad;
          _setFullScreenContentCallback(ad);
          setState(() {
            isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (LoadAdError loadAdError) {
          print("Interstitial ad failed to load: $loadAdError");
        },
      ),
    );
  }

  void _setFullScreenContentCallback(InterstitialAd ad) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) =>
          print("$ad onAdShowedFullScreenContent"),
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        print("$ad onAdDismissedFullScreenContent");
        ad.dispose();
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        print("$ad onAdFailedToShowFullScreenContent: $error");
      },
      onAdImpression: (InterstitialAd ad) => print("$ad Impression occurred"),
    );
  }

  void _showInterstitialAd() {
    if (isAdLoaded) {
      interstitialAd.show();
      isAdLoaded = false; // Imposta la variabile isAdLoaded su false dopo aver mostrato l'annuncio
      _loadInterstitialAd(); // Ricarica l'annuncio per la prossima visualizzazione
    } else {
      print("Interstitial ad not loaded yet");
    }
  }

  @override
  void initState() {
    super.initState();
    _initPrefs().then((_) {
      // Inizializza il SDK di AdMob
      MobileAds.instance.initialize();
      // Carica l'annuncio interstiziale
      _loadInterstitialAd();
      // se questa è la prima volta che si apre l'app,
      if (_myBox.get("TODOLIST") == null) {
        db.createInitialData();
      } else {
        // esistono già dati
        db.loadData();
      }
       // Incrementa il contatore delle aperture dell'app e verifica se è uguale a 5
      _appOpenCounter = _prefs.getInt('appOpenCounter') ?? 0;
      _appOpenCounter++;
      _prefs.setInt('appOpenCounter', _appOpenCounter);

      if (_appOpenCounter == 5) {
        // Mostra l'immagine casuale quando l'app viene aperta per la 5ª volta
        _showRandomImageDialog();
        _appOpenCounter = 0; // Resetta il contatore dopo aver mostrato l'immagine
        _prefs.setInt('appOpenCounter', _appOpenCounter);
      }

    });
  }

  void createNewTask() {
    buttonClickCounter++;

    if (buttonClickCounter % 3 == 0) {
      _showInterstitialAd();
    }

    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: () {
            saveNewTask();
          },
          onCancel: () => Navigator.of(context).pop(),
          triggerNotification: () {},
          buttonColor: Colors.yellow,
          isNewTask: true,
        );
      },
    );
  }

  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDataBase();
  }

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDataBase();
  }

  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();
  }

  void saveEditedTask(int index) {
    buttonClickCounter2++;

    if (buttonClickCounter2 % 4 == 0) {
      _showInterstitialAd();
    }

    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: () {
            setState(() {
              // Aggiorna il testo del compito nella tua lista
              db.toDoList[index][0] = _controller.text;
              _controller.clear();
            });

            Navigator.of(context).pop(); // Chiudi la finestra di dialogo
            db.updateDataBase(); // Aggiorna il database
          },
          onCancel: () => Navigator.of(context).pop(),
          triggerNotification: () {},
          buttonColor: Colors.yellow,
          isNewTask: false, // modifico un'attività esistente
          initialText: db.toDoList[index][0], // visualizzo il testo iniziale solo quando si modifica
        );
      },
    );
  }

  // Inizializza SharedPreferences
  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();

    // Recupera lo stato salvato di showRandomImage
    setState(() {
      showRandomImage = _prefs.getBool('showRandomImage') ?? true;
    });
  }

  List<String> imageArray = [
    'Naturaimmagini/1.png',
    'Naturaimmagini/2.png',
    'Naturaimmagini/3.png',
    'Naturaimmagini/4.png',
    'Naturaimmagini/5.png',
    'Naturaimmagini/6.png',
    'Naturaimmagini/7.png',
    'Naturaimmagini/8.png',
    'Naturaimmagini/9.png',
    'Naturaimmagini/10.png',
    // Aggiungi nuove immagini qui
  ];

  bool _isDialogOpen = false;

  void _showRandomImageDialog() {
    if (!showRandomImage || _isDialogOpen) {
      return;
    }

    int randomIndex = Random().nextInt(imageArray.length);

    _isDialogOpen = true;

    showDialog(
      context: context,
      builder: (context) {
        // Restituisce direttamente il widget che rappresenta il contenuto della finestra di dialogo
        return WillPopScope(
          onWillPop: () async {
            _isDialogOpen = false;
            return true;
          },
          child: Material(
            type: MaterialType.transparency,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: Image.asset(
                        imageArray[randomIndex],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'OVERNOTE X PLANET EARTH\n''SAVING THE PLANET TOGETHER',
                    style: TextStyle(
                      fontFamily: 'CarterOne',
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: Colors.yellowAccent,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 5),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      _isDialogOpen = false;
                    },
                    child: Text('Close'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _saveShowRandomImage(bool value) async {
    // Inizializza le preferenze condivise
    if (_prefs == null) {
      _prefs = await SharedPreferences.getInstance();
    }

    // Salva lo stato di showRandomImage nelle preferenze condivise
    _prefs.setBool('showRandomImage', value);
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context), // Utilizza il tema corrente
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.blue[800]),
          backgroundColor: Colors.yellow, // Imposta il colore
          title: Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Row(
              children: [
                Image.asset(
                  'asset1/ppol.png',  // Percorso dell'asset del logo
                  width: 45,  // Imposta la larghezza desiderata
                  height: 45, // Imposta l'altezza desiderata
                ),
                SizedBox(width: 10),  // Spazio tra l'immagine e il testo
                Text(
                  'OVERNOTE',
                  style: TextStyle(
                    fontFamily: 'CarterOne',
                    fontWeight: FontWeight.w800,
                    fontSize: 30,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
          elevation: 10,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: createNewTask,
          backgroundColor: Colors.yellow,
          child: Icon(Icons.add),
        ),
        body: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView.builder(
            itemCount: db.toDoList.length,
            itemBuilder: (context, index) {
              return ToDoTile(
                taskName: db.toDoList[index][0],
                taskCompleted: db.toDoList[index][1],
                onChanged: (value) => checkBoxChanged(value, index),
                deleteFunction: (context) => deleteTask(index),
                modifyTask: () =>  saveEditedTask(index), // il gestore per la modifica
              );
            },
          ),
        ),

        endDrawer: Theme(
          data: Theme.of(context), // Utilizza il tema corrente
          child: Drawer(
            backgroundColor: Colors.yellow,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    child: ListView(
                      children: [
                        DrawerHeader(
                          child: Center(
                            child: Text(
                              'FUNCTIONS',
                              style: TextStyle(
                                fontSize: 40,
                                fontFamily: 'CarterOne',
                                fontWeight: FontWeight.w800,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                        Divider(
                          color: Colors.blue[800],
                          thickness: 3,
                        ),
                        ListTile(
                          leading: Icon(Icons.calendar_month,color: Colors.black),
                          title: Text('Calendar',style: TextStyle(fontSize: 17,
                            fontWeight: FontWeight.w800,color: Colors.black,),
                          ),
                          onTap: (){
                            Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => Page2())
                            );
                          },
                        ),
                        Row(
                          children: [
                            Switch(
                              value: showRandomImage,
                              onChanged: (value) {
                                setState(() {
                                  showRandomImage = value;
                                  _saveShowRandomImage(value);

                                  // Aggiungi qui eventuali azioni da eseguire quando cambia lo switch
                                  if (showRandomImage) {
                                    _showRandomImageDialog();  // Chiamare la funzione se lo switch è attivato
                                  }
                                });
                              },
                              activeColor: Colors.green,  // Colore quando lo switch è attivo
                              inactiveThumbColor: Colors.red,  // Colore del pollice quando lo switch è spento
                              inactiveTrackColor: Colors.red.withOpacity(0.5),  // Colore della traccia quando lo switch è spento
                              activeTrackColor: Colors.green.withOpacity(0.5),  // Colore della traccia quando lo switch è attivo
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,  // Riduci l'area di tocco
                              // Aggiungi eventuali altri attributi personalizzati qui
                            ),
                            SizedBox(width: 2),  // Aggiunto uno spazio tra lo switch e il testo
                            Text(
                              showRandomImage ? 'Activate Suggestions ♻️' : 'Disattivate Suggestions ♻️',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: showRandomImage ? Colors.green : Colors.red,
                              ),
                            ),
                          ],
                        ),

                        ListTile(
                          leading: Icon(Icons.info_outline_rounded,color: Colors.black,),
                          title: Text('Information',style: TextStyle(fontSize: 17,
                            fontWeight: FontWeight.w800,color: Colors.black,),
                          ),
                          onTap: (){
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('!Information!'),
                                content: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                          '🇮🇹\n\n'
                                              'Ciao e benvenuti su Overnote!\n'
                                              '📝 L’app per prendere note nel modo più facile che esista!\n\n'
                                              '🇮🇹 Overnote è un progetto interamente italiano creato da persone italiane '
                                              'con una voglia immensa di imparare, inventare, creare, prototipare, '
                                              'condividere e migliorare il mondo!!\n\n'
                                              '⚠️ Mosci Software si impegna a rispettare la privacy di ogni singolo utente; per noi '
                                              'la vostra riservatezza è importante. Infatti, Overnote non raccoglierà, '
                                              'invierà e gestirà MAI nessun dato, neanche con il consenso dell\'utente.\n\n'
                                              '💾 Tutte le vostre note verranno salvate automaticamente nel vostro dispositivo.\n\n'
                                              '⚠️ Questa App è stata creata per aiutare le persone nella vita quotidiana '
                                              'e NON per scopi pubblicitari, e raccolta di dati mirati, finalizzati solo '
                                              'a realizzare profitto.\n\n'
                                              '♻️ Mosci Software ha cura per la natura, noi proteggiamo la nostra terra fallo anche tu!! '
                                              'Bastano piccole azioni per salvare e migliorare il nostro futuro.🌍\n\n'
                                              '♻️ Infatti, nel mentre navigherai in questa app, potrai ricevere suggerimenti per ridurre il nostro impatto sulla terra!! \n\n'
                                              'Ovviamente potete disattivarli e attivarli sul menu funzioni!!\n\n'
                                              '📧 Hai domande o suggerimenti?\n\n'
                                              'Scrivici un commento sullo store, siamo qui per aiutarti!\n\n'
                                              'Vi ringraziamo per aver scaricato la nostra app!!.\n\n'
                                      ),
                                      Text('Contattaci via email: ', style: TextStyle(fontSize: 16)),
                                      TextButton(
                                        onPressed: () {
                                          launch('mailto: mosci.software@gmail.com');
                                        },
                                        child: Text('mosci.software@gmail.com', style: TextStyle(color: Colors.blue)),
                                      ),

                                      Text('Visita il nostro profilo GitHub: ', style: TextStyle(fontSize: 16)),
                                      TextButton(
                                        onPressed: () {
                                          launch('https://github.com/SPAC3TRUK');
                                        },
                                        child: Text('github.com/SPAC3TRUK', style: TextStyle(color: Colors.blue)),
                                      ),
                                      SizedBox(height: 5), // Spazio tra i testi italiano e inglese
                                      Text(
                                          '🇬🇧 \n\n'
                                              'Hello and welcome to Overnote!\n'
                                              '📝 The app for taking notes in the easiest way possible!\n\n'
                                              '🇮🇹 Overnote is an entirely Italian project created by Italian people '
                                              'with an immense desire to learn, invent, create, prototype, '
                                              'share, and improve the world!!\n\n'
                                              '⚠️ Mosci Software is committed to respecting the privacy of every single user; '
                                              'for us, your privacy is important. In fact, Overnote will NEVER collect, '
                                              'send, or manage any data, even with the user\'s consent.\n\n'
                                              '💾 All your notes will be automatically saved to your device.\n\n'
                                              '⚠️ This App was created to help people in their daily lives and NOT for '
                                              'advertising purposes or targeted data collection, solely for profit.\n\n'
                                              '♻️ Mosci Software takes care of the environment, we protect our Earth do it too!! '
                                              'Small actions are enough to save and improve our future 🌍.\n\n'
                                              '♻️ In fact, while you browse in this app, you will receive suggestions to reduce our impact on Earth!!\n\n '
                                              'Of course, you can turn them off and activate them from the function menu!! \n\n'
                                              '📧 Do you have any questions or suggestions?\n\n'
                                              'Write us a comment on the store; we are here to help you!\n\n'
                                              'Thank you for downloading our app!!.\n\n'
                                      ),
                                      Text('contact us by email: ', style: TextStyle(fontSize: 16)),
                                      TextButton(
                                        onPressed: () {
                                          launch('mailto: mosci.software@gmail.com');
                                        },
                                        child: Text('mosci.software@gmail.com', style: TextStyle(color: Colors.blue)),
                                      ),

                                      Text('Visit our github profile:', style: TextStyle(fontSize: 16)),
                                      TextButton(
                                        onPressed: () {
                                          launch('https://github.com/SPAC3TRUK');
                                        },
                                        child: Text('github.com/SPAC3TRUK', style: TextStyle(color: Colors.blue)),
                                      ),
                                      Text(
                                          '© 2024 Mosci Software 🇮🇹\n\n'
                                              'OVERNOTE V.1.0.0 \n\n'
                                      ),
                                    ],
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Ok!')
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Divider(
                        color: Colors.blue[800],
                        thickness: 3,
                      ),
                      ListTile(
                        title: Text(
                          'Made with the ❤️ in 🇮🇹',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

      ),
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
