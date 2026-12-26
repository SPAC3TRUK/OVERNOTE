import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String text;
  VoidCallback onPressed;
  MyButton({super.key,
  required this.text,
  required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
        onPressed: onPressed,
        color: Colors.yellow,
        child:Text(text,style: TextStyle(color: Colors.black,),)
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
