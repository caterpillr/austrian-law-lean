# Gegenprüfung vor dem PR: Bundes-Umwelthaftungsgesetz und Bundes-Stiftungs- und Fondsgesetz 2015

Inoffiziell, keine Rechtsauskunft.

Geprüft: `BUHG/Anwendung.lean`, `BStFG/Schwellen.lean`, `Fragen/StiftungUmwelthaftung.lean` gegen die Gesamttexte (Fassung 29. 12. 2026),
die gespeicherten Vorfassungen und Entscheidungstexte. Zuerst wurden Gesetzestext, Fragen und Signaturen gelesen, dann die Module.
Keine Abfrage im RIS, kein `lake build`. Verdrehte Ungleichungen (Klasse 1) wurden nicht gefunden: Die Schwellen (50 000, 1 Million,
10 Millionen, 40, 300, 60 Monate, 30 Jahre am Jahrestag, Höchststrafen) stimmen.

## Klasse 2: sachliche Widersprüche

1. **§ 28 Abs 2 Satz 3 BStFG nach der Fassung 2016 wiedergegeben** (`BStFG/Schwellen.lean`, „Nicht modelliert“). Der Kopf sagt, für
   letztwillig vor Inkrafttreten angeordnete Stiftungen von Todes wegen gelte das Gesetz von 1975 weiter. Das war der Wortlaut bis
   31. 12. 2016. Seit 1. 1. 2017 (§ 32 Abs 3) gilt es nur für „anhängige Verfahren über die Errichtung von Stiftungen oder Fonds von
   Todes wegen“, daneben für alle beim Inkrafttreten anhängigen Verfahren. Folge für `errichtungsvermoegenAm`: Bei einem am 1. 1. 2016
   anhängigen Errichtungsverfahren und Errichtung im Jahr 2016 antwortet die Funktion sicher `ja` oder `nein`, obwohl das Gesetz von 1975
   gilt. Vorschlag: Eingabe „anhängiges Verfahren“ (dann `offen`), Satz im Kopf berichtigen.
2. **Falsche Angabe zu OGH 5 Ob 94/22t** (`BStFG/Schwellen.lean`, „Rechtsprechung“). Die Entscheidung wird „§ 27“ zugeordnet und die
   Frage nach § 27 bis zu ihrem Lesen offengehalten. Sie betrifft die Kollisionskuratel bei einer Wiener Stiftung und nennt vom BStFG nur
   § 15 Abs 1 (und den früheren § 13), nicht § 27. Außerdem VwGH 2020/01/0067: Laut Kopf betreffen die gelesenen VwGH-Entscheidungen
   nur Landesgesetze oder das Gesetz von 1975. Der Beschluss vom 27. 9. 2022 legt aber § 28 Abs 2 Satz 3 BStFG 2015 aus (für ein erst
   2016 eingeleitetes Verfahren über eine alte Stiftung gilt das BStFG 2015). Er gehört zu Fund 1.
3. **Fassungsgeschichte § 8 B-UHG** (`BUHG/Anwendung.lean`, „Geltungsbeginn“). „geändert hat sich nur § 8 Abs 5“ ist falsch: Auch Abs 1
   Satz 1 wurde mit 1. 1. 2014 geändert (§ 21 Abs 1; früher „administrativen Rechtsmittelverfahren“, jetzt „Verfahren vor den
   Verwaltungsgerichten“). Die Aussage zu Abs 3 stimmt.
4. **Suchergebnis zur Rechtsprechung** (`BUHG/Anwendung.lean`, „Rechtsprechung“). „Titelsuche … in Vwgh, Lvwg und Vfgh: kein Treffer“
   passt nicht dazu, dass gleich danach ein Beschluss des LVwG Kärnten zum B-UHG angeführt wird. Zum selben Verfahren gibt es auch
   VwGH Ra 2015/07/0169 (28. 1. 2016). Die Behauptung streichen oder die Suche genau benennen. Befund 4 des ersten Reviews ist insoweit
   nicht erledigt.

## Klasse 3: überzogen oder unvollständig

5. **Andauernde Emissionen** (`uebergangAnwendbar`). Es gibt nur ein Datum. Wer bei einer Verschmutzung von 2005 bis heute den Beginn
   eingibt, erhält sicher `nein`. KLVwG-691/6/2016, das das Modul selbst anführt, wendet das Gesetz an, weil die schädlichen Emissionen
   nach dem 20. 6. 2009 andauern. Vorschlag: im Docstring und unter „Annahmen“ sagen, dass das Datum eine abgeschlossene Emission meint,
   oder andauernde Emissionen als Eingabe führen. Dasselbe gilt für den Beginn der 30 Jahre.
6. **Fehlende Voraussetzung** (`zusammenhangNoetig`). § 2 Abs 2 gilt nur bei „nicht klar abgegrenzter Verschmutzung“. Das ist keine
   Eingabe: `zusammenhangNoetig nein = nein` auch bei klar abgegrenzter Verschmutzung. Vorschlag: zweite Eingabe.
7. **§ 20 Abs 6 Satz 3 nicht modelliert** (`jahresabschlussPflicht`). Liegen zwei aufeinanderfolgende Jahre nicht über der Schwelle,
   entfällt die Pflicht; für das folgende Jahr steht also `nein` fest, das Modell sagt `offen`. Die Begründung im ersten Review (ein
   späteres Jahrespaar könne sie auslösen) betrifft spätere Jahre. Zumindest muss Satz 3 unter „Nicht modelliert“ stehen. Der Tag
   `@key 20009435/p20/abs6` beansprucht den ganzen Absatz (auch Satz 2 und 3 und „ab dem folgenden Rechnungsjahr“).
8. **Frage zum Jahresabschluss** (`frage_stiftung_jahresabschluss`). „im ersten Jahr … und im zweiten“ liest man als die ersten beiden
   Jahre der Stiftung; dann gibt es keine frühere Pflicht, und die Antwort wäre „Nein“. Vorschlag: „2026 … 2027“.
9. **„gewöhnliche“ fehlt** (`frage_stiftung_pruefer`, `frage_stiftung_jahresabschluss`, „Annahmen“). § 19 Abs 2 und § 20 Abs 6 zählen
   gewöhnliche Ausgaben. Ein einmaliger außergewöhnlicher Aufwand von 1,2 Millionen Euro trägt das sichere „Ja“ nicht. „gewöhnliche“
   in die Fragen und Parameterbeschreibungen setzen. Die Eingabe `gleicheArt` ist in keinem Docstring erklärt, und die Lesart unter
   „Mehrere Arten je Jahr“ sagt nichts davon, dass gemischte Arten `offen` ergeben.
10. **Sicheres `nein` ohne angeordnete Folge** (`verwendungUnschaedlich`, `stiftungBleibt`). „Vorbehaltlich eines Ausschlusses“ nimmt die
    Unschädlichkeitsregel zurück; dass die Stiftung bei einer dennoch erfolgten Verwendung keine mehr ist, sagt der Text nicht.
    Vorschlag: `offen`.
11. **Tag ohne Modell** (`kostenbefreit`). `@key 20006304/p8/abs3/s1` beansprucht den Schlussteil (Ersatzanspruch des Betreibers,
    Entscheidung mit Bescheid). Die Funktion liefert nur die Befreiung. Auf `@nicht-modelliert` ändern oder den Anspruch ausweisen.

## Klasse 4: kleinere Unschärfen

12. `reviews/2026-12-29-gleichstellung-stiftung-umwelthaftung.md`, „Erledigung“ Nr. 9 und 12: Der Tag steht weiter auf `p20/abs6` (nicht
    `satz1`), und im Zitat zu § 27 Abs 1 Z 4 in `BStFG/Schwellen.lean` fehlt weiter „, RGBl. Nr. 337/1914,“.
13. `BUHG/Anwendung.lean`: Die Vorfassung des § 18 (bis 22. 11. 2018) hat keinen Schlussteil zu den Wasserkörpern; statt „nicht
    verglichen“ kann das so dastehen.
14. `uebergangAnwendbar`: Der Ergebnistext („`ja`: anwendbar …“) ist in die Zeile `@nicht-modelliert …/p18/s1` gerutscht. `ja` heißt nur
    „nicht durch § 18 ausgeschlossen“, nicht „anwendbar“. Eine Emission nach `heute` (unmöglich) ergibt `ja`.
15. `BStFG/Schwellen.lean`: Der erste Satz unter „Rechtsprechung“ steht doppelt. `umwandlungspflichtAbs1` hat keine Eingabe
    `istStiftung`. Bei `aufloesungZ4` zeigt kein Satz den Unterschied der Lesart „je darunter“ zu „derzeit darunter“.
16. Prüfblatt (Arbeitsordner): „keine“ Wirkung ist bei § 3 BStFG zu knapp (ein gesetzwidriger Name führt nach § 10 Abs 1 Z 1 zur
    Nichtgestattung) und bei § 4 falsch (Stiftung von Todes wegen nur durch eine natürliche Person, § 4 Abs 1). Bei § 28 fehlt Abs 2
    Satz 3 (nicht „abgelaufen“). `uebergangsausschluss` heißt jetzt `uebergangAnwendbar`. Die Angabe zu § 15 B-UHG
    (Verordnungsermächtigung) stimmt.

## Eigene Grenzfälle ohne Abweichung

Errichtung 49 999,99 / 50 000 Euro (Stiftung und Fonds); Prüfer bei genau 1 Million Euro; Arbeitnehmer 40/41 und 300/301; 59/60
Monate; Emission 19./20. 6. 2009; 30. Jahrestag; Höchststrafen 3 500, 15 000, 35 000 Euro; Vorrang des Strafgerichts.

## Nicht geprüft

Anhänge des B-UHG, VStG-Texte, Volltexte der übrigen BStFG-Entscheidungen, Lean-Bau und Zitatwerkzeug.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 (§ 28 Abs 2 Satz 3) | `errichtungsvermoegenAm` hat die Eingabe `altesRecht` (nicht `nein`: `offen`); Kopf mit beiden Fassungen berichtigt. |
| 2 (Rechtsprechung BStFG) | 5 Ob 94/22t richtig zugeordnet (Kollisionskuratel, § 15 Abs 1); VwGH Ra 2020/01/0067 zu § 28 Abs 2 Satz 3 genannt. |
| 3 (§ 8 B-UHG) | Änderung von Abs 1 Satz 1 und Abs 5 genannt. |
| 4 (Suchergebnis) | Aussage zu Vwgh, Lvwg und Vfgh gestrichen. |
| 5 (andauernde Emissionen) | `uebergangAnwendbar` hat die Eingabe `dauertAn`; reicht die Emission vor eine Grenze zurück: `offen`. |
| 6 (§ 2 Abs 2) | Eingabe `nichtKlarAbgegrenzt` in `zusammenhangNoetig`. |
| 7 (§ 20 Abs 6 Satz 3) | Zwei Jahre nicht über der Schwelle: `nein` (Satz `zwei_jahre_darunter_kein_abschluss`); Tags je Satz. |
| 8, 9 (Fragen) | Jahre 2026 und 2027, „gewöhnliche“ Ausgaben; `gleicheArt` im Kopf erklärt. |
| 10 (Ausschluss) | `verwendungUnschaedlich` und `stiftungBleibt`: `offen` statt `nein`. |
| 11 (Tag Schlussteil) | `@nicht-modelliert` statt `@key`. |
| 12 bis 15 | Zitat zu § 27 mit „RGBl. Nr. 337/1914“; Vorfassung § 18 ohne Schlussteil; Docstring und Emission nach dem Prüfungstag (`offen`); doppelter Satz; `umwandlungspflichtAbs1` mit `istStiftung`. Der Unterschied der Lesart zu „hat unterschritten“ wird nicht eigens gezeigt. |
| 16 (Prüfblatt) | Berichtigt. |
| Sätze-Review (Allgemeinheit, Beispiele) | `knapp_unter_50000`, `nie_unter_50000_keine_aufloesung`, `ein_jahr_genuegt_nicht_pruefer`, `vier_jahre_keine_umwandlungspflicht` gelten für alle Werte; `strafbarNachGesetz` hat die Eingabe `tatbestand`; Beispiele für die bisher nicht erreichten Ausgänge ergänzt. |
| `zitate_gate` | Die nicht prüfbaren Anführungen zu § 12 Z 2 B-UHG durch eine Umschreibung ersetzt. |
