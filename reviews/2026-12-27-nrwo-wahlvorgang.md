# Review: Nationalrats-Wahlordnung 1992, Wahlvorgang (§§ 22 bis 83, 91), 27. 12. 2026

Semantische Gegenprüfung von `NRWO/Ausschluss.lean`, `NRWO/Waehlerverzeichnis.lean`, `NRWO/Wahlhandlung.lean`,
`NRWO/Stimmzettel.lean` und `Fragen/NationalratswahlVorgang.lean`. Zuerst wurden die Fragen und Grenzfälle allein am
Normtext beantwortet, dann mit dem Modell verglichen. Keine Datei außer diesem Bericht wurde geändert.

## Geprüft und bestätigt

* Einsicht zum Stichtag 9. 7. 2024: lang 30. 7. bis 8. 8., kurz 2. bis 8. 8.
* Beschwerde bei Zustellung am Tag t: letzter Tag t+2, § 123 verschiebt nicht.
* Wahl am 29. 9. 2024: Wahlzeugen bis 19. 9., Austausch bis 26. 9.; Daten nach § 27 Abs 5 vom 17. bis 26. 8.
* Die Antworten der Fragen stimmen (Einschränkung bei `frage_ohne_ausweis`, siehe unten).
* Wiederholte Abfragen VfGH `NRWO §22`, `§28`, `§81`: Die »…«-Zitate der vier Module stehen wörtlich in den Texten.
* Stichprobe ‚no effect‘: §§ 34, 51, 69 ohne Einwand; § 31 siehe Fund 8.
* Gegenbeispiele unten mit `#eval` nachgerechnet. `tools/hinweise.py --nur-fehler` ohne Fehler; `verify/zitate_gate.py`
  meldet nichts zu den NRWO-Dateien.

## Klasse 1: falsches Ergebnis

1. **`Ausschluss.ausschluss`, Urteile vor dem 1. 10. 2011.** Gerechnet werden allein die neuen Voraussetzungen. Nach VfGH
   WIV4/2016 (im selben Modulkopf angeführt) waren weiter ausgeschlossen nur Personen, die nach der alten Fassung
   **gesetzlich ausgeschlossen waren** und auf die zusätzlich die neuen Gründe zutrafen. Die alte Fassung verlangte eine
   vorsätzliche Tat und eine **mehr als** einjährige Freiheitsstrafe (VfGH B669/02, B1842/06; bedingte Strafen zählten
   nicht). Gegenbeispiele: `ausschluss (inkrafttreten - 1) false .verbotsgesetz ⟨12, 12⟩ = .ja` und
   `… (.stgb 24 false) ⟨24, 24⟩ = .ja` (fahrlässig); richtig ist jeweils `.nein`.
   Vorschlag: für Altfälle zusätzlich `vorsaetzlich d` und `12 < s.unbedingtMonate` verlangen (teilbedingt nach alter
   Fassung gesondert prüfen, sonst `.offen`), beidseitige Sätze bei 12 und 13 Monaten; im Kopf nennen, dass alte Fassung,
   Nachsicht nach § 44 Abs 2 StGB und das damalige Ende des Ausschlusses nicht gerechnet sind.

## Klasse 2: wesentliche Auslassung oder still entschiedene Frage

2. **`Wahlhandlung.identitaetZugelassen`, Satz `ohne_ausweis`.** `identitaetZugelassen true false true = true`: Trotz
   Einspruchs ‚zugelassen‘. Nach § 71 Abs 1 und 2 entscheidet bei Zweifeln über die Identität die Wahlbehörde, auf
   Einspruch und endgültig; ein Ausweis nimmt ihr das nicht. Vorschlag: Ergebnis `Wertung`; mit Einspruch und Ausweis
   `.offen`, ohne Ausweis mit Einspruch `.nein` (§ 67 Abs 3).
3. **`Stimmzettel.vorzugsstimme`, Name in der Spalte einer anderen Partei.** Bei Kreuz für Partei 1 und Eintragung eines
   Bewerbers der Partei 1 im Landesfeld der Spalte 2 ergibt das Modell `some 7`. § 79 Abs 2 verlangt die Eintragung ‚in
   dem hierfür vorgesehenen Feld‘; die Felder stehen je Partei in ihrer Spalte (§ 75 Abs 1: Bewerber ‚der gewählten
   Partei‘). Ob die Stimme zählt, sagt weder Kopf noch Lesart. Vorschlag: nur Eintragungen mit `spalte == p` zählen oder
   den Fall als offen ausweisen, mit Satz und Lesart.

## Klasse 3: kleinere Punkte

4. **`Ausschluss.aufnahmeBegehrbar`.** `none` (dauert an) gibt `.nein`, `some 125` am Tag 120 (dauert an) gibt `.offen`.
   Der Kopf nennt das bevorstehende Ende offen; `none` sollte ebenfalls `.offen` sein oder die Lesart begründet werden.
5. **`Ausschluss.ausschluss`** setzt `inlaendischesGericht` und `rechtskraeftig` still auf `true`. Als Eingaben
   durchreichen oder im Docstring als Annahme nennen.
6. **`Stimmzettel.pruefe`, zwei Bewerber derselben Partei auf derselben Liste ohne Kreuz:** `gueltig`. Vertretbar (§ 78
   Abs 2: ‚mindestens eines Bewerbers‘), aber § 79 Abs 5 lässt die Bezeichnung ‚als nicht beigesetzt‘ gelten. Als Lesart
   mit Gegenlesart und Satz aufnehmen.
7. **`Stimmzettel.kuvertStimme`:** `[.gueltig 1, .sonst (some 2) false]` ergibt `nichtGeregelt`. § 81 Abs 2 Satz 2
   (verschiedene Parteien: ein ungültiger Stimmzettel) spricht für ungültig. Übernahme aus der EuWO; die Lesart im
   NRWO-Kopf nennen oder ändern.
8. **§ 31 Abs 2** (Eintragung in die Wählerevidenz auf Antrag nach § 3 Abs 1 WEviG vor Ablauf des Einsichtszeitraums:
   auch ins Wählerverzeichnis) ist eine eigene Regel; das Prüfblatt führt § 31 als ‚no effect‘, der Kopf nennt nur die
   ‚Richtigstellung‘. Modellieren oder als `@nicht-modelliert 10001199/p31/abs2` mit Grund führen.
9. **`Fragen.frage_ohne_ausweis`:** Die Antwort ‚Ja, wenn niemand Einspruch erhebt‘ gilt nicht für Wahlkartenwähler
   (§ 70 Abs 1, `wahlkartenwaehlerZugelassen`). Die Einschränkung in Frage oder Antwort nennen.
10. **`Stimmzettel.ohneZ6`:** Bei mehreren Bewerbern entscheidet die Reihenfolge zwischen Z 4 und Z 5
    (`[(2,.bund),(2,.land)]` → 5, umgekehrt → 4). Z 5 nur, wenn alle von Bundeslisten sind.
11. **`Wahlhandlung.einspruchZulaessig`:** ‚nur so lange … als‘ ist eine notwendige Bedingung; `some true` prüft weder den
    Kreis der Berechtigten noch Identitätszweifel. Umbenennen (etwa `einspruchNochMoeglich`) oder Eingaben ergänzen.

## Klasse 4: Prosa

12. `Ausschluss.inkrafttreten`: Docstring nennt § 22 Abs 2, gemeint ist § 129 Abs 2.
13. `Waehlerverzeichnis`, Rechtsprechung: WIV1/2016 erging zur Bundespräsidentenwahl (§§ 28 bis 32 NRWO über § 5
    BPräsWG). Das dazusagen.
14. `Ausschluss.besteht`: `nurVorhaft` gibt `.nein`, auch wenn eine Maßnahme noch läuft. Wortlaut vertretbar, als Lesart
    nennen.
15. `Stimmzettel`, `## Befunde`: ‚Liste des Feldes‘; `nur_unveroeffentlicht_ungueltig` zeigt nur das Landesfeld (im
    Regionalfeld gilt Z 8).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `ausschluss` verlangt für Urteile vor dem 1. Oktober 2011 alte (`NOR12013919`) und neue Voraussetzungen; `alte_schwellen`, `altes_ende`; sechs Monate Nachlauf `offen`, Nachsicht nach altem Recht unter „Nicht modelliert“. |
| 2 | `identitaetZugelassen` liefert eine `Wertung`; Ausweis mit Einspruch `offen`. |
| 3 | `vorzugsstimme` zählt nur Felder der Spalte der gewählten Partei; `fremde_spalte`, Lesart im Kopf. |
| 4 | `aufnahmeBegehrbar` gibt ohne Ende `offen`. |
| 5 | `ausschluss` hat die Eingabe `inlaendischesGericht`; `urteil` ist der Tag der Rechtskraft. |
| 6, 7 | Als Lesarten mit Gegenlesart im Kopf von `NRWO/Stimmzettel.lean`. |
| 8 | Neu `ausEvidenzZuErfassen` (§ 31 Abs 2). |
| 9 | Frage `frage_ohne_ausweis` setzt „ohne Wahlkarte“ voraus. |
| 10 | Z 5 nur bei ausschließlich Bundeslisten-Bewerbern, Beispiel ergänzt. |
| 11 | Umbenannt in `einspruchFristOffen`, Grenze im Docstring. |
| 12 bis 15 | Docstring, Kopf zu WIV1/2016, Lesart zur Vorhaft, Befund auf das Landesfeld eingeschränkt. |

## Zweite Durchsicht vor dem PR

Zuerst wurden Fragen und Signaturen am Normtext beantwortet, dann mit dem Modell verglichen; das obige Review wurde erst
danach gelesen. Geprüft ohne neuen Build und ohne RIS-Abruf (nur `.ris-cache/`).

1. **Klasse 1, `Fragen.frage_ohne_ausweis`.** Die Frage sagt „keinen Ausweis und keine Wahlkarte dabei“, die Antwort „Ja“.
   Wer eine Wahlkarte ausgestellt bekommen und zu Hause gelassen hat, fällt darunter und darf so nicht wählen: § 70 Abs 1
   „Wähler, denen eine Wahlkarte ausgestellt wurde, haben neben der Wahlkarte auch noch eine der … Urkunden … vorzuweisen“.
   Vorschlag: „Sie haben keine Wahlkarte beantragt und am Wahltag keinen Ausweis dabei“. Dazu nennen, dass § 67 Abs 3 nach
   dem Wortlaut für Wähler gilt, die eine solche Urkunde nicht „besitzen“ (Vergessen ist nicht ausdrücklich geregelt).
2. **Klasse 3, `Fragen.frage_ohne_ausweis`.** Der Satz „Mit Wahlkarte brauchen Sie immer einen Ausweis“ ist nicht bewiesen:
   Das zweite Konjunkt `identitaetZugelassen false true true = .nein` setzt das dritte Argument `einspruch`, nicht die
   Wahlkarte. Vorschlag: `wahlkartenwaehlerZugelassen (…2024 9 29) true false = some false` als Konjunkt aufnehmen und
   den Einspruch in der Antwort eigens nennen.
3. **Klasse 2, `Ausschluss.aufnahmeBegehrbar`.** Bei `erledigt = some stichtag` kommt sicher `.nein`, mit der Begründung im
   Docstring, die Person sei dann „nicht mehr ausgeschlossen“. `besteht` gibt für denselben Tag `.offen` (§ 22 Abs 2
   „sobald“), und der Stichtag ist nach § 21 Abs 2 maßgeblich. Vorschlag: `e = stichtag` ergibt `.offen`, `e < stichtag`
   bleibt `.nein`; im Docstring sagen, dass dann der Berichtigungsantrag (§ 28) bleibt.
4. **Klasse 2, `Ausschluss.besteht`.** Die Funktion kennt weder Ausspruch noch Delikt und gibt ohne `erledigt` `.ja`, auch
   für ein Urteil, das nach `ausschluss` niemanden ausschließt (§ 22 Abs 1 „kann vom Gericht … ausgeschlossen werden“).
   Vorschlag: im Docstring voraussetzen, dass `ausschluss` für dieses Urteil `.ja` ergibt (oder als Eingabe verlangen).
5. **Klasse 4, Kopf `Wahlhandlung` und `Waehlerverzeichnis`, Geltungsbeginn.** §§ 29 und 61 sind in Fassungen vom
   1. September 2025 zitiert (BGBl. I Nr. 50/2025); der Abschnitt nennt das nicht, `wahlzeugeZulaessig` und
   `einwendungRechtzeitig` antworten auch für Wahltage davor. Vorschlag: nennen, was geändert wurde, oder dass es
   ungeprüft ist.

### Erledigung der zweiten Durchsicht

| Befund | Was geschah |
|---|---|
| 1 | Frage `frage_ohne_ausweis` neu gefasst: keine Wahlkarte beantragt; Besitz und Vergessen genannt. |
| 2 | Wahlkartenwähler ohne Ausweis als Konjunkt bewiesen. |
| 3 | `aufnahmeBegehrbar`: Ende am Stichtag ist `offen`. |
| 4 | Docstring von `besteht` nennt den Ausspruch des Gerichts als Voraussetzung. |
| 5 | Köpfe: §§ 29 und 61 in der Fassung ab 1. September 2025, früher nicht verglichen. |
