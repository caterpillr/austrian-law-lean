# Review Gemeindeordnungen, Sitzungen: NÖ, Tirol, Oberösterreich, Steiermark

Gegenstand: `AustrianLawLean/{NOeGO,TirGO,OoeGO,StmkGO}/Sitzung.lean`, `GemeindeOrdnung/Sitzungsfristen.lean`, in
`Fragen/GemeindeSitzung.lean` die Fragen zu diesen vier Ländern. Semantische Prüfung nach
`.agents/skills/semantische-pruefung/SKILL.md`. Fragen und Grenztage wurden zuerst nur aus Gesetzestext, Fragetext und
Signaturen beantwortet, danach mit den Modellen verglichen. Keine Rechtsauskunft.

## Befunde

1. **Klasse 2**, § 52 lit c mit § 48 Abs 2 NÖ GdO, `NOeGO/Sitzung.lean`, `aufzuhebenWegenBefangenheit`: Die Funktion prüft die
   Beschlussfähigkeit immer mit zwei Dritteln (`Gemeinderat.beschlussfaehig`, § 48 Abs 1). In der zweiten Sitzung über denselben
   Gegenstand genügt mehr als die Hälfte (§ 48 Abs 2; `beschlussfaehigZweiteSitzung` gibt es schon). Gegenbeispiel:
   19 Mitglieder, zweite Sitzung, 12 anwesend, 12 Zustimmungen, darunter die befangene:
   `aufzuhebenWegenBefangenheit 12 19 12 true` gibt `ja`; ohne das befangene Mitglied wären 11 da, also mehr als die Hälfte, und
   11 Zustimmungen: nicht aufzuheben. Weder Kopf noch „Nicht modelliert“ nennt das. Richtig: Eingabe „zweite Sitzung“.
2. **Klasse 2**, § 52 lit c NÖ GdO, dieselbe Funktion: „die erforderliche Stimmenmehrheit“ ist fest die einfache Mehrheit. Das
   Gesetz kennt Zweidrittelmehrheiten (etwa § 68 Abs 2, § 69d Abs 4, § 17). Gegenbeispiel: wirtschaftliche Unternehmung
   (§ 68 Abs 2), 19 Mitglieder, 15 anwesend, 10 dafür, darunter die befangene: ohne sie 9 von 14, keine zwei Drittel, also
   aufzuheben; `aufzuhebenWegenBefangenheit 15 19 10 true` gibt `nein`. Richtig: die erforderliche Mehrheit als Eingabe, oder
   `offen`, wo nur die einfache Mehrheit scheitern kann und eine höhere nicht ausgeschlossen ist. Der Doc-Kommentar und die
   Frage `frage_noe_beschluss_trotz_befangenem` nennen die Einschränkung nicht (deren Antwort stimmt für die einfache Mehrheit).
3. **Klasse 3**, § 54 Abs 4 Stmk GemO, `StmkGO/Sitzung.lean`, `fragestundeZulaessig`: Für eine nicht öffentliche Sitzung ist das
   Ergebnis `some false`. Der Text ordnet nur an, dass in öffentlichen Sitzungen eine Fragestunde abzuhalten ist; er verbietet
   sie sonst nicht (Schweigen ist nicht „nein“, AGENTS.md 3.2). Richtig: dort `none`.
4. **Klasse 3**, § 54 Abs 3 OÖ GemO und § 60 Abs 6 Stmk GemO, `OoeGO.Sitzung.reinschriftRechtzeitig` und
   `StmkGO.Sitzung.ausfertigungRechtzeitig`: Die erste Voraussetzung fällt weg („unverzüglich, längstens aber binnen vier Wochen“
   bzw. „ohne unnötigen Aufschub, längstens aber binnen zwei Wochen“). Am 28. bzw. 14. Tag gibt die Funktion `ja`, obwohl die
   Übertragung trotzdem verspätet sein kann. Richtig: eine Wertung `unverzueglich`, oder der Name und Doc-Kommentar sagen, dass
   nur die Höchstfrist geprüft ist (`ja` heißt dann nicht „rechtzeitig“).
5. **Klasse 3**, § 60 Abs 6 Stmk GemO, `ausfertigungRechtzeitig`: Die Pflicht gilt nur für die Verhandlungsschrift „der
   öffentlichen Gemeinderatssitzung“. Weder Eingabe noch Doc-Kommentar noch Kopf nennen das.
6. **Klasse 3**, § 50 Abs 1 Z 1 NÖ GdO, `NOeGO.Sitzung.Beteiligter`, `z1`: „folgende Personen oder deren Ehegattin, Ehegatte
   oder … eingetragene Partner“ steht vor der ganzen Aufzählung, also auch vor der Lebensgemeinschaft und den Nachkommen. Nur
   `.liste` hat `ueberEhe`; der Ehegatte eines Kindes der Lebensgefährtin oder der (andere) Ehegatte der Lebensgefährtin ist nicht
   ausdrückbar, und wer dafür `.liste .sonstige true` wählt, bekommt `nein`. Außerdem liest `.nachkommeEinerGenannten` „einer
   dieser Personen“ als „jeder aufgezählten“; die engere Lesart (nur der Lebensgemeinschaft) ist möglich und nicht genannt.
7. **Klasse 3**, `TirGO/Sitzung.lean`, Kopf, `## Rechtsprechung`: „Ebenso VwGH 8. September 2014, 2013/06/0001“. Der Rechtssatz
   X02 sagt nur, dass der Vorstand beschlussunfähig ist, wenn **mehr als die Hälfte** befangen ist, also den Fall des Wortlauts.
   Er trägt die im Modell gezeigte Abweichung (die Hälfte genügt) nicht. Richtig: „zum Übergang bei befangener Mehrheit“, nicht
   „ebenso“. Die Abfrage „GdO Tir 2001 §29“ wurde wiederholt (10 Rechtssätze); die beiden Zitate aus Ra 2014/06/0024 und
   `vorstandUnfaehig 2 4` stimmen mit L01 bis L03.
8. **Klasse 3**, § 36 Abs 3 Satz 1 TGO, `oeffentlichkeitAusschliessbar`: Der Ausschluss kraft Gesetzes bei Maßnahmen nach dem
   Epidemiegesetz (alles außer Voranschlag und Rechnungsabschluss) ist weder modelliert noch unter „Nicht modelliert“ genannt.
   Für Abgaben und Bezüge steht er zudem in Spannung zu Satz 3, den das Modell allein anwendet.
9. **Klasse 3**, § 46 Abs 2 NÖ GdO, `NOeGO.Sitzung.absetzbar`: Absetzen darf der Bürgermeister nur „zu Beginn der
   Gemeinderatssitzung“. Die Bedingung fehlt; `absetzbar false t = some true` gilt auch mitten in der Sitzung. Die
   oberösterreichische Funktion führt dafür `vorEintritt`.
10. **Klasse 4**, § 58 Abs 2a Z 5 Stmk GemO, `angehoerig .lebensgemeinschaft false = .offen` und
    `frage_stmk_ex_lebensgefaehrtin`: `offen` ist vertretbar. Kopf und Antwort sollten aber die naheliegende Gegenlesart nennen:
    Z 5 erfasst Personen, die in Lebensgemeinschaft „leben“, und nur Abs 2b und 2c ordnen ein Fortwirken an; danach wäre die
    Antwort „nein“. Die Steiermark sagt zu diesem Fall also nicht einfach „nichts“, wie es unter `## Befunde` steht.
11. **Klasse 4**, `NOeGO/Sitzung.lean`, Doc-Kommentar von `dringlichkeit`: „einfache Mehrheit nach § 51 Abs 2“. Die Mehrheit
    steht in § 51 Abs 1; Abs 2 schließt nur die Stimmenthaltung aus.
12. **Klasse 4**, `GemeindeOrdnung/Sitzungsfristen.lean`, `binnenTagen`, `binnenMonaten`: Eine Handlung vor dem Ereignis ist
    `ja`, etwa `TirGO.Sitzung.sitzungRechtzeitig ⟨2027,3,1⟩ ⟨2027,2,1⟩`: eine Sitzung einen Monat vor dem Verlangen gilt als
    rechtzeitig. Richtig: `offen` oder `nein` für `handlung < ereignis`.
13. **Klasse 4**, `TirGO.Sitzung.aufzunehmen`: Ohne Ausschuss (`ausschuss = 0`, `ausschussGroesse = 0`) ist das Ergebnis für
    2 von 9 Gemeinderäten `offen` statt `nein`, weil `pruefeZahl 0 0` offen ist.
14. **Klasse 4**, Grenztage in den Beispielen: Es fehlen der siebte Tag vor der Sitzung bei `NOeGO.aufzunehmen` (geprüft sind
    8 und 6), der 84. und 85. Tag bei `abstimmungstagZulaessig` (der Kommentar nennt den 24. Mai, geprüft ist erst der 30.), der
    letzte Tag bei `aufhebungZulaessig` und `niederschriftRechtzeitig`. Für den Tag vor dem Beginn (`none`) hat die Steiermark
    kein Beispiel, Tirol nur § 46, Oberösterreich nur § 64. Der Kommentar „(Donnerstag, 16. März 2028 liegt darin)“ bei
    `aufhebungZulaessig` ist unverständlich.
15. **Klasse 4**, nicht ausgewiesene Auslassungen: § 51 Abs 4 Satz 3 Stmk (Zustellung 48 Stunden vorher bei Dringlichkeit);
    § 54 Abs 1, 4a und 5 Stmk; § 34 Abs 1 TGO „unter Angabe der Tagesordnung“ (nirgends Eingabe); § 46 Abs 4 TGO
    (Unterfertigung, auch ob sie in die zwei Monate fällt); § 53 Abs 3 Satz 2 bis 4 NÖ. Der Konstruktor
    `StmkGO.Sitzung.Anlass.misstrauensvotum` sagt nicht, dass § 58 Abs 4 Z 3 nur das Misstrauensvotum gegen den Bürgermeister und
    den Obmann des Prüfungsausschusses meint.

Keine Befunde der Klasse 1.

## Fragen

Die acht Fragen zu den vier Ländern wurden unabhängig beantwortet. Sieben Antworten stimmen überein (NÖ: 22. März 2027 ist der
letzte Tag; Befangenheit ohne Folge; Tirol: Vorstand, Verordnung; OÖ: 16 Unterschriften, ein Mitglied genügt; Steiermark: Wahl).
Abweichung nur bei der früheren Lebensgefährtin (Befund 10).

## Sonst geprüft

* Die Anführungen aus den Gesetzen in den vier Köpfen stehen wörtlich in den Texten (maschinell verglichen; nicht gefunden nur
  Abfragenamen, ein Zitat der früheren Fassung und der Anfang einer Lesart). § 52 NÖ, § 54 Stmk, § 35 TGO und § 46 OÖ stimmen
  mit der zwischengespeicherten Gesamtfassung überein.
* Fristlängen und Richtung in allen vier Modulen (8/21 Tage, 7/14 Tage, 2 Monate, 56 und 42 bis 84 Tage, 1 Monat, 28 und
  14 Tage, 3 Jahre, 24 Stunden bzw. eine Woche): in Ordnung. Die freien Tage am Fristende führen zu `offen`.
* Angaben zum Geltungsbeginn gegen die früheren Fassungen (NÖ §§ 45, 53; TGO §§ 29, 46; OÖ §§ 31, 45, 54, 64; Stmk §§ 51, 58,
  60): in Ordnung.
* § 36a Abs 3 AVG (Lebensgemeinschaft wirkt fort) wie in `AVG/Angehoerige.lean` zitiert; nicht erneut im RIS gelesen.
* Rechtssätze: NÖ § 50 (3) und die zitierten Stellen 86/03/0099 und 2000/03/0145 stimmen. OÖ 2004/05/0089 nicht nachgelesen.
* Nicht gelaufen: Build, Zitat-Gate, Mutationstest.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | `NOeGO.Sitzung.aufzuhebenWegenBefangenheit` hat die Eingabe `zweiteSitzung` (§ 48 Abs 2), mit Beispiel. |
| 2 | Eingabe `zweiDrittel` für die erforderliche Mehrheit, mit Beispiel. |
| 3 | `StmkGO.Sitzung.fragestundeZulaessig` gibt für nicht öffentliche Sitzungen `none`. |
| 4 | Doc-Kommentare beider Funktionen sagen, dass nur die Höchstfrist geprüft ist. |
| 5 | `StmkGO.Sitzung.ausfertigungRechtzeitig` hat die Eingabe `oeffentlich`; sonst `none`. |
| 6 | Unter „Lesarten“ ausgewiesen: Lesart der Nachkommen, Ehegatten der Lebensgefährtin und der Nachkommen nicht modelliert. |
| 7 | Kopf: die Entscheidung 2013/06/0001 nur noch für den Fall der befangenen Mehrheit. |
| 8 | § 36 Abs 3 Satz 1 TGO unter „Nicht modelliert“. |
| 9 | `absetzbar` hat die Eingabe `zuBeginn`. |
| 10 | Gegenlesart unter „Lesarten“ genannt; das Ergebnis bleibt `offen`. |
| 11 | Verweis auf § 51 Abs 1 berichtigt. |
| 12 | Handlung vor dem Ereignis ergibt `offen`. |
| 13 | `TirGO.Sitzung.aufzunehmen`: ohne Ausschuss `nein`, mit Beispiel. |
| 14 | Kommentar bei `aufhebungZulaessig` berichtigt; Beispiele zu den genannten Grenztagen und zum Tag vor dem Beginn ergänzt. |
| 15 | Auslassungen unter „Nicht modelliert“ ergänzt. |
