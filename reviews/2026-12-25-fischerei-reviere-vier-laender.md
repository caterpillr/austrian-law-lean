# Review: Fischereireviere, Pacht und Aufsicht (Wien, Vorarlberg)

Stand 25. 12. 2026. Geprüft: `VbgFischG/{Revier,Aufsicht}.lean`, `WrFischG/{Pacht,Aufsicht}.lean`, `Fragen/FischereiReviere.lean`,
`PRUEFBLATT.md`. Vorgehen: erst die Gesetzestexte und eigene Antworten zu den Fragen und Grenztagen, dann das Modell. Die unter
Klasse 1 und die Zeile zu § 17 Abs 1 (`bisher`) genannten Ergebnisse sowie der 1. 12. bei Vbg § 8 Abs 4 sind mit `#eval` nachgerechnet.
Keine Rechtsauskunft.

Die elf Fragen kommen bis auf die Strafe in Vorarlberg (Fund 5) und die Wiener Aufseherfrage (Fund 6) zum selben Ergebnis wie die
eigene Lösung.

## Klasse 1: falsches Ergebnis

1. **`WrFischG/Pacht.lean`, `begehrenRechtzeitig` und `ausscheidungsantragRechtzeitig` (Z. 164, 181): Pachtende am Monatsende ohne
   31 Tage.** `minusMonate pachtende n` rechnet vom letzten Tag der Pachtzeit und klemmt nur nach unten.
   * Pachtende 30. 6. 2027, § 17 Abs 1: Eingang 31. 3. 2027 ergibt `nein`. April bis Juni sind volle drei Monate, richtig ist `ja`.
   * Pachtende 30. 6. 2027, § 19: Antrag 31. 12. 2026 ergibt `nein`, richtig ist `ja`.
   * Pachtende 28. 2. 2027, § 19: Antrag 31. 8. 2026 ergibt `nein`, richtig ist `ja`.
   Der Docstring des Beispiels („Bei Pachtende am 30. Juni 2027 ist der letzte Tag der 30. Dezember 2026“) ist ebenfalls falsch.
   **Vorschlag:** vom Ablauf rechnen: letzter Tag = (`minusMonate (pachtende + 1 Tag) n`) − 1 Tag. 31. 12. 2027 ergibt weiter
   30. 9. bzw. 30. 6. Dieselbe Rechnung für den Beginn des letzten Pachtjahres (`ab minusMonate (pachtende + 1) 12`). Beispiele für
   30. 6. und 28. 2. beidseitig ergänzen.

2. **`WrFischG/Pacht.lean`, `nachfolge` (Z. 250): `heute` wird nicht beachtet.** `nachfolge kalender2026 musterTod ⟨2026,4,1⟩` ergibt
   `eingetreten`, obwohl die Einantwortung (15. 6.) und die Erbenerklärung (15. 9.) erst später liegen. Am 1. 4. ist das Verhältnis
   vorläufig fortgesetzt. **Vorschlag:** `eingetreten` nur, wenn `d ≤ heute`; eine spätere Erklärung wie `none` behandeln.

3. **`nachfolge`: ausgeschlossene Erben und verspätete Erklärung beenden zu früh.** Mit `erbenAusgeschlossen := .ja` ergibt
   `heute = 1. 8. 2026` schon `erloschen`, obwohl die Erklärungsfrist bis 15. 9. läuft. § 20 Abs 3 Satz 3: „Andernfalls erlischt das
   vorläufig fortgesetzte Pachtverhältnis mit Ablauf dieser Frist.“ **Vorschlag:** `erloschen` nur, wenn `heute` nach dem Ende der
   drei Monate ab Einantwortung liegt, sonst `vorlaeufig`.

## Klasse 2: fehlende Bedingung oder irreführend

4. **`begehrenRechtzeitig`, Parameter `bisher` (Z. 164): der Zehnjahresvertrag.** `bisher = 117` (Zehnjahresvertrag, Eingang
   30. 9. 2027) ergibt `nein`. Liest man `bisher` als am Eingang verstrichene Zeit, kann ein Vertrag über genau zehn Jahre nie
   verlängert werden, weil er drei Monate vor Ablauf noch keine zehn Jahre gedauert hat. „bereits zehn Jahre dauernden“ lässt sich
   auch als Vertragsdauer lesen. Docstring und Kopf sagen „bisherige Vertragsdauer“ und nennen die Frage nicht.
   **Vorschlag:** die Lesart im Kopf nennen (Vertragsdauer oder verstrichene Zeit), den Parameter eindeutig benennen und bei
   abweichendem Ergebnis `offen` liefern.

5. **`VbgFischG/Aufsicht.lean`, `hoechststrafe` (Z. 204) und `frage_vbg_strafe` (`Fragen` Z. 51): Subsidiarität fehlt.** § 22 Abs 1
   VStG (im Repo zitiert in `WEviG/Berichtigung.lean`): Eine Verwaltungsübertretung liegt nur vor, wenn die Tat keine gerichtlich
   strafbare Handlung ist. Fischen unter Verletzung fremden Fischereirechts ist bei Vorsatz nach § 137 StGB gerichtlich strafbar
   (§ 139 StGB setzt das voraus, `StGB/Wilderei.lean`). Für diesen Regelfall des Fischens ohne Erlaubnis ist die Antwort „Ja, bis
   5 000 Euro“ nicht richtig. Das Wiener Modul hat dafür `gerichtlich`. **Vorschlag:** dieselbe Eingabe in Vorarlberg
   (`none` bei gerichtlicher Zuständigkeit), Frage und Antwort um die Bedingung ergänzen; gilt auch für `verfallMoeglich`.

6. **`WrFischG/Aufsicht.lean`, `vertrauenswuerdig` (Z. 163), Befund `dreimal_ohne_zeitraum`, `frage_wien_aufseher`: Tilgung von
   Verwaltungsstrafen.** Der Kopf behandelt die Tilgung nur für gerichtliche Verurteilungen (Analogie). Bei Verwaltungsstrafen zählt
   das Modell auch getilgte („gleichgültig wie alt“). § 55 VStG (Tilgung nach fünf Jahren; hier nicht im RIS nachgelesen) macht
   genau den Fall „vor vielen Jahren“ zu einer offenen Lesart. **Vorschlag:** § 55 VStG nachlesen; `umweltStrafen` als „nicht
   getilgte“ Bestrafungen ausweisen und die Gegenlesart nennen, die Frage entsprechend `offen` oder mit Bedingung beantworten.

7. **`VbgFischG/Aufsicht.lean`, `verfallMoeglich` (Z. 227): Eigentum fehlt.** `some true` allein bei „herrührt oder benützt“.
   § 17 Abs 1 VStG verlangt, soweit nichts anderes bestimmt ist, Eigentum des Täters oder Mitschuldigen oder Überlassung an ihn;
   § 30 Abs 4 bestimmt nichts anderes. **Vorschlag:** Eingabe ergänzen oder die Annahme im Docstring nennen.

## Klasse 3: schwach oder Lesart nicht ausgewiesen

8. **`VbgFischG/Revier.lean`, `vorlageRechtzeitig` (Z. 179):** Beginn 1. 1. 2027, Vorlage 1. 12. 2026 ergibt fest `ja`. Rechnet man
   wie bei den Wiener Fristen vom Ablauf vor dem Beginn (31. 12.), wäre der letzte Tag der 30. 11. Die Wiener Funktionen behandeln
   „vor Ablauf“ am letzten Tag, hier wird „vor Beginn“ am ersten Tag angesetzt. **Vorschlag:** Gegenlesart nennen; 1. 12. `offen`
   oder die Wahl begründen.

9. **`VbgFischG/Revier.lean`, `vertragEntspricht` (Z. 164):** Name und Docstring („entspricht dem Gesetz“) sagen mehr als geprüft:
   Die Pachtfähigkeit (§ 8 Abs 2) fehlt. `@key p8/abs3` deckt auch den Satz „Nicht im Pachtvertrag enthaltene Vereinbarungen gelten
   als nicht abgeschlossen“, der nicht modelliert ist. **Vorschlag:** Docstring auf Form, Dauer und Umfang beschränken; Schlüssel
   auf die Sätze 1 bis 3 und Satz 4 als `@nicht-modelliert`.

10. **`WrFischG/Pacht.lean`, `verlaengerungOhneGenehmigung` (Z. 126):** `veraenderungen = ja` ergibt `nein`. § 13 Abs 3 Satz 2
    („ist mangels eines Übereinkommens … der Pachtzins … neu festzusetzen“) ist nicht modelliert und lässt offen, ob der Vertrag bei
    Veränderungen mit neuem Zins weiterläuft. `@key p13/abs3` deckt beide Sätze. Außerdem sagt der Text „kann“. **Vorschlag:**
    Satz 2 nennen; bei Veränderungen `offen` oder die Lesart ausweisen.

11. **`WrFischG/Pacht.lean`, `mindestdauerErfuellt` (Z. 96):** „Ausnahmen hievon“ kann den ganzen Satz 1 betreffen (auch ungeteilt
    und ohne Sonderung). Das Modell beschränkt die Ausnahme auf die Dauer; der Kopf nennt die Lesart, der Docstring und ein Satz mit
    der Gegenlesart fehlen, und `ungeteilt = false` ergibt fest `nein`. Über § 16 gilt § 13 nur „sinngemäß“ für Pachtreviere, und
    § 15 Abs 1 lässt dort die Sonderung zu („in der Regel“).

12. **`WrFischG/Aufsicht.lean`, `kenntnisseNachgewiesen` (Z. 197):** `some false`, obwohl der Text „insbesondere“ sagt und der
    Docstring selbst schreibt, `false` heiße nicht „nein“ (AGENTS.md: Schweigen ist nicht „nein“). **Vorschlag:** `Wertung` mit
    `offen` in den übrigen Fällen.

13. **`tools/stellen.py` scheitert an allen vier neuen Modulen:** „Kurzform 'p20/abs1', aber der Kopf nennt 0 Gesetzesnummern“. Das
    Werkzeug erkennt die Nummer nur in Backticks. **Vorschlag:** in den Köpfen Gesetzesnummer `` `20000571` `` bzw. `` `20000446` ``
    schreiben und den Lauf wiederholen.

## Klasse 4: Prosa und Kleinigkeiten

* `Fragen`, `frage_wien_statistik`: Die Frage ist verstümmelt („Bis wann muss ich …, wenn ich sie am 2. Februar 2026 abgebe: war das
  noch rechtzeitig?“). Vorschlag: „War die Abgabe meiner Fangstatistik für 2025 am 2. Februar 2026 noch rechtzeitig?“
* `VbgFischG/Revier.lean` Z. 345: Die Klammer „500 000 Zehntelcent sind 500 Euro Zins“ ist unverständlich; der Satz betrifft den
  Beitrag (50 000 Zehntelcent = 50 Euro).
* `WrFischG/Aufsicht.lean`, `gastkarteGilt`: prüft nur die Dauer, nicht Fischwasser, Vollständigkeit (§ 29 Abs 3) oder
  Ungültigerklärung (Abs 5); im Docstring sagen.
* `WrFischG/Pacht.lean`, `aenderungGenehmigungspflichtig` ist eine Konstante, `sicherstellung` eine Identität; als ausgewiesen
  kennzeichnen oder streichen. `ergaenzung` rechnet bis zum Jahreszins, § 18 sagt „auf die ursprüngliche Höhe“.
* COVID-19-Fristenunterbrechung 2020: `nachfolge` und `ansuchenEnde` antworten für 2020 fest; im PRUEFBLATT als offen genannt, in
  den Modulköpfen nicht.
* `PRUEFBLATT.md`, Stichprobe der K-Zeilen: (a) Vbg §§ 16, 17, 19 „ohne Schwellen“: bestätigt. (b) Wien §§ 32-55 „Verbote ohne
  Schwellen“: stimmt nicht durchgehend, etwa § 43 Abs 2 (Anzeige der Trockenlegung zwei Wochen vorher) und § 32 Abs 2 (24 Jahre,
  2 500 m², fünf Jahre). (c) Wien §§ 22-28b „A / K“: § 26 (vier bzw. zwei Wochen, über 2 500 m²) steht weder im Altmodul noch im
  Paket. Kein Fund ändert deshalb ein modelliertes Ergebnis; die Begründungen berichtigen.
* Rechtsprechung: Die Abfrage VwGH, Suchwort „Fischereiaufseher“, wurde wiederholt: 0 Treffer in den Rechtssätzen, wie angegeben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Monatsende | `WrFischG/Pacht.lean`: `letzterTagVorAblauf` rechnet vom Ablauf; Beispiele für 30. 6. und 28. 2. beidseitig. |
| 2 `heute` | `nachfolge` beachtet nur Erklärungen und Einantwortung bis `heute`; vor dem Tod `none`. |
| 3 Fristablauf | Ausgeschlossene Erben und verspätete Erklärung: `erloschen` erst nach Ablauf der drei Monate. |
| 4 Zehnjahresvertrag | `zehnJahre` mit Vertragsdauer und verstrichener Zeit; gehen die Lesarten auseinander, offen; im Kopf genannt. |
| 5 Subsidiarität | Eingabe `gerichtlich` in `hoechststrafe`, `verfallMoeglich`, `hoechststrafeVersuch`; Frage mit Bedingung; § 22 Abs 1 VStG nachgelesen. |
| 6 Tilgung | § 55 VStG und VwGH 2011/03/0099 gelesen; `getilgteStrafen`, offen wenn erst sie die Zahl drei erreichen; Satz und Frage angepasst. |
| 7 Eigentum | Eingabe `taeterSphaere` nach § 17 Abs 1 VStG (nachgelesen); Rechte Dritter als nicht modelliert genannt. |
| 8 Vorlagefrist | Beide Zählungen; dazwischen offen (1. 12. 2026 bei Beginn 1. 1. 2027). |
| 9 Pachtvertrag | Umbenannt in `vertragFormEntspricht`, Docstring beschränkt, Schlüssel Satz 1 bis 3, Satz 4 nicht modelliert. |
| 10 § 13 Abs 3 | Bei Veränderungen offen; „kann“ im Docstring. |
| 11 Ausnahmen | Bei Teilung im besonderen Fall offen; Lesart im Kopf. |
| 12 „insbesondere“ | `kenntnisseNachgewiesen` liefert `Wertung`, sonst offen. |
| 13 Stellen | Gesetzesnummern in den Köpfen in Code-Schrift. |
| Klasse 4 | Frage zur Statistik neu gefasst; Kommentar zum Beitrag; Docstring `gastkarteGilt`; Konstante und Identität gestrichen; `ergaenzung` mit ursprünglicher Höhe; COVID-19 in den Köpfen; Prüfblatt berichtigt. |
