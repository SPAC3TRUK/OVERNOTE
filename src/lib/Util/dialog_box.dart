import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:overnote1/Util/my_button.dart';

class DialogBox extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;
  final VoidCallback triggerNotification;
  final Color buttonColor;
  final bool isNewTask;
  final String? initialText;

  DialogBox({
    required this.controller,
    required this.onSave,
    required this.onCancel,
    required this.triggerNotification,
    required this.buttonColor,
    required this.isNewTask,
    this.initialText
  });

  @override
  _DialogBoxState createState() => _DialogBoxState();
}

class _DialogBoxState extends State<DialogBox> {
  @override
  void initState() {
    super.initState();
    // Imposta il testo iniziale nella textbox
    widget.controller.text = widget.initialText ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context),
      child: AlertDialog(
        content: Container(
          width: 300,
          height: 220, // Aumento dell'altezza per adattarsi alla nuova UI
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Aggiungi il campo di input del testo
              TextField(
                controller: widget.controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Insert a new note",
                ),
              ),

              // Pulsanti ---> salva + annulla
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Pulsante "Done" per la modifica
                  MyButton(
                    text: "Done",
                    onPressed: () {
                      widget.onSave(); // Chiamata alla funzione onSave
                    },
                  ),

                  const SizedBox(width: 8),

                  // Pulsante "Cancel"
                  MyButton(text: "Cancel", onPressed: widget.onCancel),
                ],
              )
            ],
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