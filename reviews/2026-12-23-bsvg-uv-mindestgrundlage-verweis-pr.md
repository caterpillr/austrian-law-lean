# Semantische Gegenprüfung vor dem PR: BSVG § 30 Abs 1, Mindestgrundlage der Unfallversicherung bei Option

Geprüft: die Änderungen in `BSVG/Beitrag.lean`, `BSVG/Beitragsgrundlage.lean`, `stand/BSVG-10008431.json` und
`site/fehler/bsvg-30-abs-1-verweis-krankenversicherung.md` gegen § 30 (Fassungen 1988, 2002, 2005, 2012 und geltend),
§ 23 (Fassungen 2000 bis geltend), BGBl. I Nr. 73/2020, die Erläuterungen RV 284 d.B. XXVII. GP und VwGH Ro 2014/08/0036
(RIS-Seiten vom 23. Dezember 2026; die Erläuterungen von parlament.gv.at). Die Suchzahlen wurden gegen die gespeicherten
Trefferlisten geprüft. Nichts gebaut, keine neue RIS-Abfrage. Inoffiziell, keine Rechtsauskunft.

## Eigene Antwort aus den Gesetzestexten (vor der Lektüre der Änderung)

Bei Option gilt 2026 nach dem Wortlaut für den Betriebsbeitrag die Mindestgrundlage der Krankenversicherung aus § 23 Abs 10
lit a sublit bb (551,10 Euro), nicht der Betrag der Unfallversicherung (2 050,52 Euro). Beitrag (1,9 Prozent) im
Verlustjahr: 10,47 gegen 38,96 Euro im Monat. Die Lesarten treffen sich bei einer Grundlage von 2 050,52 Euro (beide 38,96
Euro); einen Cent darunter unterscheiden sich noch die Grundlagen, gerundet aber nicht mehr die Beiträge.

Fälle, in denen anderes herauskommen kann als erwartet: die vorläufige Grundlage (§ 23 Abs 4a Z 2 lit a, Versicherungswert)
und eine Person mit Option und weiteren Beitragsgrundlagen (§ 23 Abs 10 vorletzter Unterabsatz, Befund 1).

## Befunde

**Klasse 1:** keine. `uv_option_lesarten` (`w ≤ u`, gleich genau ab 205052, höchstens 2849 = 3896 − 1047) und
`uv_option_wortlaut_unter_ohne_option` (echt kleiner) zeigen in die behauptete Richtung.

**Klasse 2:** keine. Die Normzitate stimmen mit den gespeicherten Texten, die Materialienzitate mit der Seite des
Parlaments; die Suchzahlen (5, 2, 49, 24, zehn, 14) stimmen.

**Klasse 3**

1. **Weitere Beitragsgrundlagen fehlen** (Spannung „Modell“, Befund „Was die Lesart ausmacht“, Fehlerseite „Was daraus
   folgt“). § 23 Abs 10 (`NOR40225019`): „Weist eine pflichtversicherte Person mit Beitragsgrundlagenoption nach Abs. 1a
   weitere Beitragsgrundlagen im Sinne des Abs. 1 auf, so ist die höhere der in Betracht kommenden Mindestbeitragsgrundlagen
   maßgeblich.“ Beispiel: ein Betrieb mit Option und ein zweiter ohne Einheitswert (§ 23 Abs 1 Z 2). Kommt dann die
   Mindestgrundlage der sublit. ab in Betracht, ist die Grundlage auch im Verlustjahr nicht 551,10, sondern mindestens
   1 091,21 Euro. Das Modell rechnet das nicht und nennt es nicht. Ändern: die Aussagen auf eine Person ohne weitere
   Beitragsgrundlagen beschränken und den Fall unter „Nicht modelliert“ nennen.
2. **Das stärkste Argument für ein Versehen fehlt** (Spannung, Fehlerseite „Warum vermutlich ein Fehler“). Die
   Fassung bis Ende 2019 (`NOR40178511`, Anm. 3) nennt für den gemeinsamen Betrag der sublit. bb „für 2019: 1 549,35 €“.
   Genau dieser Betrag steht seit 2020 als Betrag der Unfallversicherung im Gesetz. Vor 2020 führte der Verweis des § 30
   beim Betriebsbeitrag also auf diesen Wert; nach dem Wortlaut fiel er 2020 auf den Betrag nach § 5 Abs 2 ASVG, während die
   Erläuterungen nur die Absenkung in der Krankenversicherung begründen und den Betrag der Unfallversicherung nur aufwerten.
3. **Das stärkste Gegenargument fehlt auf der Fehlerseite.** Beim Einfügen des Verweises 2005 (`NOR40055182`) standen bei
   Option zwei verschiedene Beträge (Pensionsversicherung 1 950,70, Krankenversicherung 1 096,42 Euro), und § 30 wählte
   ausdrücklich den der Krankenversicherung. Die Seite sagt nur „Solange ein Betrag für beide galt“; 2005 nannte die
   Bestimmung keinen Betrag der Unfallversicherung. Die Spannung im Modul hat diese Geschichte, die Seite nicht.
4. **Die Spannung zeigt kein Auseinandergehen** (`## Spannungen`, „Auseinander gehen beide darin“). Die Erläuterungen
   nennen den für 2020 aufgewerteten Betrag der sublit. bb, sagen aber nichts über den Betriebsbeitrag und § 30. Das
   widerspricht dem Wortlaut nicht. Nach AGENTS.md, Abschnitt 4, Punkt 8, gehört der Eintrag eher unter „Wortlautfragen
   ohne eigenen Rechtssatz“; die Materialien können dort stehen bleiben.

**Klasse 4**

5. „ab 2006, 2016 und 2019“ (Spannung): `NOR40178511` gilt ab 1. April 2018; 2019 ist nur das Datum der Abfrage.
6. Docstring von `uv_option_wortlaut_unter_ohne_option`: „Einkünfte samt Beiträgen und Abzug“ liest sich, als würde der
   Abzug addiert. Richtig: „samt Beiträgen, abzüglich des Gewinnabzugs“.
7. Befund „Was die Lesart ausmacht“ und Fehlerseite „Was daraus folgt“: Die Aussagen gelten für die endgültige Grundlage
   (der Befund nennt außerdem das Jahr 2026 nicht). Beides dazuschreiben.
8. Fehlerseite „Rechtsprechung“: „keiner entscheidet die Frage“ ist stärker als die Textsuche trägt; wie im Modul „keine
   Stelle gefunden, die entscheidet“.
9. Fehlerseite „Wortlaut vorher“: Das Zitat enthält den RIS-Vermerk „(Anm. 3)“, das Zitat „nachher“ lässt ihn weg.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (weitere Beitragsgrundlagen) | In Spannungen-Abschnitt, Befund, Docstring, „Nicht modelliert“ und Fehlerseite ausgeschrieben; das Modell rechnet sie nicht. |
| 2 (gemeinsamer Betrag 2019) | 1 549,35 € für 2019 (Anmerkung 3 zu `NOR40178511`) in Modulkopf und Fehlerseite. |
| 3 (Wahl 2005) | Als Gegengrund auf der Fehlerseite. |
| 4 (kein Auseinandergehen) | Nicht mehr als Spannung geführt, sondern unter „Wortlautfragen ohne eigenen Rechtssatz“. |
| 5 bis 9 | Datum April 2018, Docstring, Zusatz „endgültige Grundlage, 2026“, Formulierung zur Rechtsprechung, Zitat ohne RIS-Vermerk berichtigt. |

## Nachtrag zur Erledigung

* BVwG 14. 10. 2025, W229 2277974-1 (Option, Beitragsjahr 2020) in der Begründung nachgelesen und in Modulkopf und
  Fehlerseite genannt: Das Gericht behandelt nur die Mindestbeitragsgrundlagen der Kranken- und der Pensionsversicherung.
* Die Wortlautfrage steht jetzt als Aufzählung unter dem Einleitungssatz (AGENTS.md, Abschnitt 4, Punkt 8).
