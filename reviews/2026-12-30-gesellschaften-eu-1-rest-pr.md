# Review 30. 12. 2026 (vor PR): GenSpaltG.Spaltung, GenInsG.Beitraege, Fragen

Gelesen: die drei Dateien, die Normtexte im Zwischenspeicher, das frühere Review `2026-12-30-gesellschaften-eu-1-rest.md`. Grenztage wurden in einer Testdatei mit den Definitionen nachgerechnet (kein Projektbau, keine RIS-Abfrage). Keine Rechtsauskunft.

Klasse 1: falsche Rechtsfolge. Klasse 2: fehlende Voraussetzung oder überzogene Behauptung. Klasse 3/4: klein.

## Funde

| Nr. | Stelle | Kl. | Befund | Änderung |
|---|---|---|---|---|
| 1 | `nichtVorSechsMonaten`, `auszahlungZulaessig`, `barZuzahlungZulaessig` | 1 | Die Wartefrist wird wie eine Handlungsfrist verschoben. Veröffentlichung 31. 8. 2026, Auszahlung 1. 3. 2027: `nein`, obwohl die sechs Monate mit 28. 2. 2027 (Sonntag) abgelaufen sind. Der Docstring verspricht „`offen` zwischen den beiden Enden“; diesen Ausgang gibt es nicht. Nr. 7 des früheren Reviews ist nicht behoben. | `Wertung.nicht (innerhalbMonate Regel.keine veroeffentlichung t 6)`; Parameter `r` bei allen drei Funktionen streichen; Docstring: bloßer Zeitablauf, keine Verschiebung (Lesart). `auszahlung_beispiel`: 28. 2. 2027 `nein`, 1. 3. 2027 `ja` zu V = 31. 8. 2026. |
| 2 | `GenInsG` Kopf („Lesarten“, erster Punkt), Docstring `erinnerungRechtzeitig` | 2 | „Fällt das Ende auf einen freien Tag, ist es `offen`, nicht der nächste Werktag.“ Der Code verschiebt: Bekanntmachung 7. 3. 2026, Erinnerung am 23. 3. `ja`; `vollstreckbarAb` am 23. 3. `nein`, am 24. 3. `ja`. | Text berichtigen: Das Ende rückt nach `r`. Bei § 8 Abs 3 die Gegenlesart nennen („nach Ablauf des 14. Tages“ ohne Verschiebung, hier ab 22. 3.). |
| 3 | `schlussbilanzRechtzeitig` (freier Grenztag) | 2 | Die Grenze für den Stichtag wird auf den Werktag davor gelegt, obwohl am Stichtag nichts zu tun ist. Stichtag 28. 3. 2026, Anmeldung 29. 12. 2026: `offen`, obwohl beide Rechenrichtungen `nein` ergeben. Umgekehrt: Stichtag 31. 3. 2023, Anmeldung 2. 1. 2024 (31. 12. 2023 ist Sonntag, 1. 1. Feiertag): `nein`, obwohl die Vorwärtsfrist ab Stichtag die Anmeldung noch zuließe. Docstring („entscheidet der Werktag davor“) und Befund („mehr als neun Monate … ist ein `nein`“) stimmen nicht; der Verweis „Lesart, Kopf“ geht ins Leere. | `ja`, wenn `g ≤ stichtag`; sonst `offen`, wenn die Anmeldung nicht nach dem nach `Regel.zivilrecht` verschobenen Ende von `stichtag.plusMonate 9` liegt; sonst `nein`. Lesart und Monatsklemme in den Kopf. Achtung: Dann ist 27. 3./28. 12. 2026 `offen` (27. 12. ist Sonntag). Beispiele und `frage_schlussbilanz` auf Anmeldung 29. 12. 2026 umstellen (29. 3. `ja`, 28. 3. `nein`). |
| 4 | `GenInsG` Haftungsbestand (§ 3 Abs 3) | 2 | Weder Eingabe noch ausgewiesene Annahme, dass die Haftung bei Auflösung nicht erloschen war; auch kein `@nicht-modelliert` zu Abs 3 Satz 1. Die Erledigung von Nr. 13 („Kopf“) fehlt im Kopf. | In Docstring, Kopf und `frage_nachschuss`: „Annahme: Haftung bei Auflösung nicht erloschen, kein Ausscheiden durch Übertragung (Abs 3); Ergebnis vor Anrechnung nach Abs 4.“ Die Notizen „Eingabe des Erwerberbetrags“ (p3/abs3/satz2) und „Rechenposten der Eingabe“ (p3/abs4) nennen Eingaben, die es nicht gibt. |
| 5 | `klageNichtVerjaehrt` | 2 | Bei Bekanntmachung bis 30. 4. 2020 ist jeder Tag `offen`: 3. 6. 2019 mit Klage am 1. 1. 2020 und am 1. 1. 2031. Eine Hemmung verlängert nur um Wochen. Der Docstring („ohne Verschiebung ist das Ende fest, mit ihr gelten beide Enden“) beschreibt den Code nicht. | Im COVID-Zweig: `ja`, wenn `innerhalbMonate r b t 60 = .ja`; `nein`, wenn `innerhalbMonate r b t 63 = .nein`; sonst `offen` (vor 2019 weiter `offen`). Docstring: „Das Ende rückt nach `r`“. |
| 6 | `erinnerungRechtzeitig` (COVID-Zweig) | 2 | Auch ein Tag vor dem rechnerischen Ende ist `offen` (Bekanntmachung 16. 3. 2020, Erinnerung 17. 3. 2020), obwohl eine Verlängerung nichts verkürzt. | Im COVID-Zweig `ja`, wenn `t` nicht nach dem Ende liegt; sonst `offen`. Ob die Unterbrechungsregel für Insolvenzverfahren überhaupt gilt, ist nicht nachgelesen. |
| 7 | `einreichungRechtzeitig`; Kopf „Keine Frist wird still … nicht verschoben“ | 3 | Die Rückwärtsfrist wird nie verschoben; die Kopfaussage trifft hier nicht zu. Der in Nr. 17 zugesagte Hinweis, dass die Veröffentlichung (§ 7 Abs 1) nicht modelliert ist, steht nicht im Docstring. | Lesart „ohne Verschiebung“ und die Gegenlesart nennen; Satz zur Veröffentlichung ergänzen. |
| 8 | `GenSpaltG` Kopf | 3 | „Beispiele: `Regel.zivilrecht`, § 903 ABGB“: `zivilrecht` ist `art5` (Art 5 EuFrÜb). | „`Regel.zivilrecht` (Art 5 EuFrÜb)“. |
| 9 | `nachschussNachVerhaeltnis` | 3 | `anteil > summe` ist unmöglich, liefert aber ein Ergebnis (900, 5, 3 → 1500). | `if summe = 0 ∨ summe < anteil then none`; Beweis `nachschuss_hoechstens_haftung` bleibt in der Form. |
| 10 | `vetoBeschluss` Docstring | 3 | Es fehlt: nur beim Widerspruch des Revisors aus den Gründen des § 5 Abs 1 oder Abs 2 Z 1 bis 3; die Versammlungen folgen aufeinander; bei nicht verhältniswahrender Spaltung gilt Abs 3 zusätzlich. | Als Annahmen nennen. |
| 11 | Docstrings `vollstreckbar_schliesst_erinnerung_aus`, `genspaltg_mehrheit_grenzen`; `GenSpaltG` Kopf | 4 | Der erste Docstring ist verworren und nennt „dasselbe Datum“ nicht; „eins von zwei nicht“ hat kein Beispiel; „§ 2 Abs 2 Z 4“ muss „§ 2 Abs 1 Z 4“ heißen. | „Bei demselben Bekanntmachungsdatum schließt `vollstreckbarAb = ja` ein `ja` der Erinnerung aus.“; Halbsatz streichen; Fundstelle berichtigen. |

## Früheres Review

Behoben: Nr. 1 bis 4, 8 bis 11, 14 bis 16, 18, 19. Offen wie vermerkt: Nr. 5 (Rahmen der Erinnerung, § 126 ZPO), 6, 12 (siehe Nr. 5 oben). Nicht wie vermerkt behoben: Nr. 7 (oben Nr. 1), 13 (oben Nr. 4), 17 (oben Nr. 7).

## Ohne Befund

Zwei Drittel und neun Zehntel (Richtung, Grenzen), Gruppenmehrheiten nach § 8 Abs 3, Monatsende beim Veto, Einreichung an den Monatsenden, Fristen der §§ 9, 10, 17, 18 an Monatsende und Wochenende, `mindestkapitalSteht`, `unterbleibenMoeglich`, Haftungsdeckel beim Nachschuss und Verzicht auf Rundung, Geltungsbeginn 2019 und 2010, Daten der Fragen zu Kündigung, Gläubigern und Erinnerung. Die Haftung nach § 18 Abs 1 und 3 GenSpaltG ist ausgewiesen nicht modelliert.

Nicht geprüft: Rechtsprechungsabfragen, COVID- und IO-Texte, alte Fassungen außer § 7 GenSpaltG (nur Anfang).

## Erledigung

| Nr. | Behandlung |
|---|---|
| 1 | Behoben: `nichtVorSechsMonaten` rechnet mit `Regel.keine`, der Rahmenparameter ist bei den drei Auszahlungsfunktionen entfallen; Beispiel 28. 2./1. 3. 2027. |
| 2 | Behoben: Kopf und Docstring sagen, dass das Ende nach dem Rahmen rückt; Gegenlesart zu § 8 Abs 3 genannt. |
| 3 | Behoben wie vorgeschlagen (`ja` ab der Grenze, sonst `offen` nach der Vorwärtsfrist, sonst `nein`); Beispiele, Frage, Kopf und Befund angepasst. |
| 4 | Behoben: Annahme in Kopf, Docstring und Frage; die Notizen zu § 3 Abs 3 und 4 nennen keine Eingaben mehr. |
| 5 | Behoben: `ja` bis zum ungehemmten Ende, `nein` nach 63 Monaten, sonst `offen`; neues Beispiel `verjaehrung_hemmung_beispiel`. |
| 6 | Behoben: bis zum rechnerischen Ende `ja`, danach `offen`. |
| 7 | Behoben: Fällt die Grenze auf einen Sonn- oder Feiertag, ist der Zeitraum nach dem Werktag davor jetzt `offen`; der Satz zur Veröffentlichung steht im Docstring. |
| 8 | Behoben. |
| 9 | Behoben: Anteil über der Summe gibt `none`. |
| 10 | Behoben: Annahmen im Docstring. |
| 11 | Behoben. |

## Nachtrag: letzte Durchsicht

* § 8 Abs 3 GenInsG: Zwischen dem 14. Tag und dem verschobenen Ende ist `vollstreckbarAb` jetzt `offen` statt `nein`; Satz `vollstreckbar_feiertag_offen`.
* § 2 Abs 3 GenSpaltG: Berühren die neun Monate das Frühjahr 2020, ist `schlussbilanzRechtzeitig` bis zu 40 Tage länger `offen` statt `nein` (§ 2 1. COVID-19-JuBG); Satz `schlussbilanz_hemmung_2020`.
* Kopf GenSpaltG: Die Hemmung nennt nur Schritte bei einem Gericht; für Kündigung und Gläubigermeldung steht das jetzt als Grund da.
