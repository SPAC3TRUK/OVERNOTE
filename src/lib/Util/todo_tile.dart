import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';


class ToDoTile extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  Function(bool?)? onChanged;
  Function(BuildContext)? deleteFunction;
  Function()?modifyTask; // per la modifica del testo

  ToDoTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
    required this.deleteFunction,
    required this.modifyTask,
  });


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, right: 25, top: 25),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: deleteFunction,
              icon: Icons.delete,
              backgroundColor: Colors.red.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                // Checkbox
                Checkbox(
                  value: taskCompleted,
                  onChanged: onChanged,
                  activeColor: Colors.green, // Colore di sfondo quando la casella è selezionata
                  checkColor: Colors.white, // Colore del segno di spunta quando la casella è selezionata
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // riduce l'area di tocco alla dimensione della casella
                  side: BorderSide(
                    color: Colors.blueAccent, // Colore del bordo della casella
                    width: 2.0, // Larghezza del bordo della casella
                  ),
                ),

                // Nome della task
                Expanded(
                  child: Text(
                    taskName,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      decoration: taskCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor:
                      taskCompleted ? Colors.red : Colors.transparent,
                      decorationThickness:
                      taskCompleted ? 3.0 : 0.0,
                    ),
                  ),
                ),

                // Pulsante Modifica
                IconButton(
                  icon: Icon(
                    Icons.edit,
                    color: Colors.blueAccent,
                  ),
                  onPressed: modifyTask,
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
