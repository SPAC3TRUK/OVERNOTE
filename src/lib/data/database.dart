import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase{

List toDoList = [];

// fa riferimento alla casella

final _myBox = Hive.box('mybox');

// esegue questo metodo se questo è il tempo ist aprendo l'applicazione
  void createInitialData(){

 toDoList = [
   ["hello! and welcome to OVERNOTE", false],
   ["Let’s go now!!",false],
 ];
}
// carica i dati dal database

void loadData(){
 toDoList = _myBox.get("TODOLIST");
}
//aggiorna il database

void updateDataBase(){
_myBox.put("TODOLIST", toDoList);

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
