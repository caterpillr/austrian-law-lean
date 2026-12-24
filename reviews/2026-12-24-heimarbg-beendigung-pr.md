# Zweites Review: HeimarbG, Urlaubsende, Auflösung und Abfertigung

Unabhängige Gegenprüfung von HeimarbG §§ 18 Abs 4, 20a, 21, 21a, 22 Abs 6, 23, 27a Abs 8, 27b und 75 (Text aus dem Zwischenspeicher, ohne neue
RIS-Abfrage). Gegenstand: `HeimarbG/UrlaubEnde.lean` (U), `HeimarbG/Aufloesung.lean` (A), `Fragen/Heimarbeit.lean`. Klassen: 1 falsches Ergebnis,
2 irreführend, 3 Kleinigkeit, 4 Prosa.

## Klasse 1

Keine Funde.

## Klasse 2

1. **U `klageImFenster`, `klagefenster`: Die zurückgerechnete Frist rückt nach vorn.** „Nicht weniger als sechs Wochen vor“ ist eine
   Rückwärtsfrist. `Grundlagen/Fristende.lean` sagt dafür: offen zwischen rechnerischem Ende und **vorangehendem** Werktag, „nie der nächste
   Werktag“ (Art 5 EuFrÜb gilt rückwärts nicht; `Fristfunktion.rueckwaerts`). Das Modell gibt nach dem rechnerischen Ende bis zum nächsten
   Werktag `offen`. Antritt 1. 8. 2027: Klage am Montag, 21. 6., gibt `offen`, richtig wäre verspätet (Antritt `ja`); offen ist der 20. 6.
   Antritt Samstag, 31. 7. 2027: Das Ende ist Samstag, 19. 6.; eine Klage am 21. 6. gibt `offen`, obwohl sie nach beiden Lesarten verspätet ist
   (Feststehend schlägt offen). Vorschlag: `Fristfunktion.rueckwaerts` verwenden; Satz `klagefenster`, sein Docstring und die Lesart anpassen.
2. **U `antrittOhneEinigung`, `bekanntgabe_grenze`: Dieselbe Frage bei den drei Monaten fest entschieden.** „Mindestens drei Monate vorher“ ist
   ebenfalls zurückgerechnet. Zum Antritt 1. 8. 2027 ist das Ende der 1. 5. 2027, ein Samstag und Feiertag. Der Satz beweist für eine
   Bekanntgabe an diesem Tag `ja`; nach `rueckwaerts` ist zwischen 30. 4. und 1. 5. `offen`. Außerdem klemmt das Vorwärtsrechnen am Monatsende:
   Bekanntgabe 30. 11. 2026, Antritt 28. 2. 2027 gibt `ja`, zurückgerechnet liegt die Grenze am 28. 11. Die Lesart im Docstring nennt nur die
   Vorwärtsrechnung, nicht diesen Unterschied. Vorschlag: rückwärts über `Fristende` rechnen oder beide Enden mit `offen` dazwischen.

## Klasse 3

3. **A `verliertSonderzahlungen`: wichtiger Grund wird nicht gelesen.** § 27a Abs 8 verlangt „grundlos“. Löst der Heimarbeiter aus wichtigem
   Grund auf (`.erklaerungHeimarbeiter .ja`), gibt die Funktion bei `fristGrundlosVerletzt := .offen` trotzdem `offen`, bei `.ja` den Verlust.
   Vorschlag: bei feststehendem wichtigem Grund `nein`, oder im Docstring sagen, dass beides unabhängig einzugeben ist, und warum.
4. **U `Krankheit`, `nichtAngerechneteWerktage`: unmögliche Eingabe.** `kalendertage := 4, werktageArbeitsunfaehig := 8` liefert `some 8`.
   Vorschlag: `none`, wenn die Werktage die Kalendertage übersteigen.

## Klasse 4

5. **U Befunde:** „eine frühere oder spätere Klage hindert den Antritt … nicht“ passt nicht zu den Tagen, die der Satz `offen` lässt (mit Fund 1
   berichtigen).
6. **A „Nicht modelliert“:** § 23 Abs 3 AngG (kein Anspruch, wenn die Fortsetzung beim Erwerber abgelehnt wird) fehlt neben Abs 2 und 4.

## Ohne Fund geprüft

Stichtage des § 18 Abs 4; Höchstgrenzen des § 20a Abs 3 und die Schwelle 300 Monate; Voraussetzungen des § 21 Abs 4 (zwölf Werktage, Beginn des
Klagefensters); § 21a Abs 1 bis 3 samt Auslandsnachweis; Sätze 10 und 12 vH in § 23 Abs 1; alle Etappengrenzen des § 75 Abs 1; Staffel, Todesfall
und Ausschlussgründe der Abfertigung; 14 vH in § 27b Abs 3; 30 Tage in § 27b Abs 4. „Keine Wirkung“ nachgelesen für § 14, §§ 57 und 58, §§ 64 und 65.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `klageImFenster` rechnet das Ende zurück: offen nur nach dem vorangehenden Werktag bis zum rechnerischen Tag, nie bis zum nächsten Werktag. Satz `klagefenster` angepasst. |
| 2 | Neu `bekanntgabeRechtzeitig` mit beiden Zählweisen; Sonn- oder Feiertag und Monatsende geben `offen`. Satz `bekanntgabe_grenze` angepasst. |
| 3 | `verliertSonderzahlungen` liest den wichtigen Grund (dann nicht grundlos). |
| 4 | Mehr Werktage als Kalendertage geben `none`. |
| 5 | Befundtext angepasst. |
| 6 | § 23 Abs 3 AngG unter „Nicht modelliert“. |
