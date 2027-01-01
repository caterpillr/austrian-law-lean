# Review vor dem PR: Pflanzenschutzgesetz 2018 und Rebenverkehrsverordnung, 1. 1. 2027

Unabhängige Gegenprüfung: zuerst eigene Antworten aus den Gesetzestexten, dann Vergleich mit den Modulen und Fragen. Lean
nicht gebaut. Art 69 der Verordnung (EU) 2016/2031 über CELLAR gelesen, RIS nur aus dem Zwischenspeicher. Klassen 1 bis 4.
Keine Rechtsauskunft.

## Klasse 1

Kein Fund. Beträge, Punkte, Rundung (Rest 4 ab, Rest 5 auf), angefangene halbe Stunden (30/31 Minuten), Jahrestag samt
29. Februar (`Datum.plusJahre` klemmt auf den 28. Februar), 13./14. Dezember 2019 und 31. 12. 2001/1. 1. 2002 stimmen.

## Klasse 2

1. `Fragen/Saatgut.lean`, `frage_geldstrafe_wiederholung`. Die Frage setzt den Wiederholungsfall als Tatsache („ist dieselbe
   Tat … ein Wiederholungsfall. Darf die Behörde dann mehr als 30 000 Euro verhängen?“), die Antwort ist „Offen“. § 14 Abs 1:
   „im Wiederholungsfalle bis zu 60 000 €“. Offen ist nur, wann ein Wiederholungsfall vorliegt, nicht die gestellte Frage.
   Richtig: „Ja, nach dem Strafrahmen bis 60 000 Euro (Verjährung nicht geprüft). Wann ein Wiederholungsfall vorliegt, sagt
   das Gesetz nicht.“ Satz: `hoechstbetragCent ⟨2020, 3, 1⟩ .ja = some 6000000`. Soll „Offen“ bleiben, muss die Frage lauten,
   ob bei ungeklärter Wiederholung mehr als 30 000 Euro verhängt werden dürfen. Der erste Bericht (Fund 1) führt das als
   erledigt; geändert wurde nur das Datum.

## Klasse 3

2. `PflSchG/Aufzeichnungen.lean` (Kopf, `## Befunde`, `## Nicht modelliert`, `aufbewahrungStehtNichtEntgegen`) und
   `frage_aufbewahrung_elf_monate`. Art 69 Abs 4 der Verordnung (EU) 2016/2031 gilt unmittelbar: Die
   Rückverfolgbarkeits-Aufzeichnungen nach Abs 1 bis 3 sind ab Lieferung bzw. Auslieferung „mindestens drei Jahre lang“
   aufzubewahren (Abweichungen nach Abs 5 möglich, nicht geprüft). Das Modell sagt nach 13 Monaten `.ja` und nennt die längere
   Pflicht nirgends; wer danach vernichtet, kann gegen § 14 Abs 1 Z 1 verstoßen. Richtig: unter `## Nicht modelliert` und im
   `.ja`-Befund Art 69 Abs 4 mit drei Jahren nennen („`.ja` heißt nur: § 7 steht nicht entgegen“), ein Satz dazu auch in der
   Antwort der Frage.
3. `frage_aufbewahrung_elf_monate`. Gefragt wird nach den „Aufzeichnungen“, die Antwort spricht von „sachdienlichen
   Unterlagen“. § 7 Abs 3 Z 2 knüpft das Jahr ausdrücklich nur an die Unterlagen („zu führen und sachdienliche Unterlagen
   mindestens ein Jahr lang aufzubewahren“). Richtig: „seine sachdienlichen Unterlagen“ in der Frage, „Ob die Aufzeichnungen
   vollständig waren“ kann bleiben. Der erste Bericht (Fund 7) führt das als übernommen; der Fragetext ist unverändert.
4. `frage_ausfuhr_gebuehr`. „Dürfen dafür mehr als 40 Euro verlangt werden? Nein“ ist zu weit: Das Modell rechnet nur die
   Gebühr nach § 6 RebenVV. § 10 Abs 1 PflSchG sieht für Tätigkeiten der Behörden nach § 4 (auch Ausfuhr in Drittländer) eine
   eigene Gebühr nach Tarif vor; ob sie bei dieser Untersuchung dazukommt, ist nicht geprüft. Richtig: „Darf die Gebühr nach
   § 6 der Rebenverkehrsverordnung mehr als 40 Euro betragen?“ und in der Antwort den Tarif nach § 10 PflSchG als nicht
   modelliert nennen.
5. `frage_ausfuhr_ohne_vorfuehrung` und `RebenVV/Gebuehren.lean`, Lesart „Ausfuhr ohne Vorführung“. „regelt die Verordnung
   nicht“ bzw. „ist nicht geregelt“ ist zu sicher: § 6 Abs 1 gilt nach dem Wortlaut „Für Untersuchungen“ allgemein, die
   Gegenlesart ist Abs 6 („sonstige Untersuchungen“, nach Aufwand). `none` ist vertretbar. Richtig: „Offen. Nach dem Wortlaut
   liegt die allgemeine Gebühr nach Abs 1 nahe; ob stattdessen Abs 6 gilt, ist nicht entschieden.“ Im Modulkopf den Satz
   „Dass die Regel des Abs 1 dann *nicht* gilt, ist Lesart“ entsprechend fassen (das Modell behauptet keine Nichtgeltung).

## Klasse 4

6. `RebenVV/Gebuehren.lean`, `## Befunde`: `halbeStunden_grenze` gibt es nicht (nur ein namenloses `example`). Der Bau der
   Webseite löst Namen in Code-Schrift auf (`verify/check_links.sh`). Richtig: das Beispiel als
   `theorem halbeStunden_grenze` benennen oder den Klammerzusatz streichen.
7. `PflSchG/Strafen.lean`: (a) „Ob § 1 VStG 1991 diesen Zeitpunkt vorschreibt, ist hier nicht nachgelesen“ ist laut
   Prüfblatt überholt (§ 1 Abs 2: Recht der Tatzeit, außer das spätere ist günstiger; Beträge unverändert). (b) Unter
   `## Nicht modelliert` fehlen die Verstöße gegen die EU-Verordnungen (§ 14 Abs 1 Z 1) und die Subsidiarität nach § 22
   Abs 1 VStG. Beides ergänzen (VStG vorher nachlesen).
8. Modultabellen-Zeile in `RebenVV/Gebuehren.lean`: `punkteUntersuchung_eq` (`rfl`) und `punkteAusfuhr_ohne_vorfuehrung`
   entfalten nur die Definition und stehen als Schlüsselsätze. Richtig: `rundeZehnCent_vielfach`,
   `rundeZehnCent_abweichung` nennen, danach `python3 tools/module_erzeugen.py`.
9. `RebenVV/Gebuehren.lean`, `## Nicht modelliert`: §§ 1 bis 5 und Anlagen 1 bis 7 fehlen (nur § 2 genannt). Anlage 7 enthält
   „die Begleitdokumente sind mindestens 18 Monate aufzubewahren“, eine eigene Aufbewahrungsfrist. Nennen.
10. `site/beitraege/befunde/APneu.md`, „Strafrahmen und Gebühren im Pflanzenschutz“: „ob ein Wiederholungsfall vorliegt, sagt
    das Gesetz nicht“ sollte „wann“ heißen; anders als bei anderen Einträgen fehlt der Link auf die Module.

## Prüfblatt: „no effect“ nachgelesen

* PflSchG § 9 (Ausfuhr): Pflichten und Zeugnis ohne Zahl oder Frist; trägt.
* PflSchG § 10 (Gebühren): Für Frist und Höchstbetrag ohne Wirkung; für die Antwort in `frage_ausfuhr_gebuehr` nicht (Fund 4).
* RebenVV § 5 Abs 2 samt Anlage 7: für die drei Module ohne Wirkung; die 18 Monate sind aber Regelungsgehalt (Fund 9).
  Anlage 3 (PDF) ist weiterhin ungelesen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Frage zum Wiederholungsfall antwortet mit Ja (bis 60 000 Euro), Satz angepasst. |
| 2 | Art 69 Abs 4 (gelesen über CELLAR) im Befund, unter „Nicht modelliert“ und in der Antwort genannt. |
| 3 | Fragetext spricht von sachdienlichen Unterlagen. |
| 4 | Frage auf die Gebühr nach § 6 beschränkt, Tarif nach § 10 PflSchG genannt. |
| 5 | Antwort und Lesart neu gefasst (Abs 1 liegt nahe, Gegenlesart Abs 6). |
| 6 | `halbeStunden_grenze` ist jetzt ein Satz. |
| 7 | Kopf zu § 1 VStG berichtigt; Z 1, § 22 Abs 1 und § 55 VStG unter „Nicht modelliert“. |
| 8 | Modultabelle nennt die Rundungssätze. |
| 9 | §§ 1 bis 5, Anlagen und die 18 Monate genannt. |
| 10 | Eintrag auf der Befundseite berichtigt. |
