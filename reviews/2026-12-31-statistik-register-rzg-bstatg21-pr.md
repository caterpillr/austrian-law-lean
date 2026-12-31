# Review vor dem PR: RZG §§ 1, 7 und BStatG § 21 (`RZG/Stichtag.lean`, `BStatG/Klassifikation.lean`, `Fragen/StatistikRegister.lean`)

Gegenprüfung gegen den RIS-Wortlaut aus dem Zwischenspeicher (`NOR40240740`, `NOR40240745`, `NOR40112700`, `NOR40112758`, `NOR40042663`),
ohne RIS-Abfrage und ohne Lean-Lauf. Die Antworten auf die Fragen und die Grenztage wurden vor dem Lesen der Modelle bestimmt.

Klassen: 1 = verdrehte Ungleichung oder Richtung, 2 = direkter Widerspruch zwischen Text, Code und Prosa, 3 = überzogene oder nicht
mitbewiesene Behauptung, 4 = kleinere Unschärfe. Kein Fund der Klasse 1.

## Funde

1. **[2] `BStatG/Klassifikation.lean`, Kopf, Lesart „Abänderung (Abs 6)“, gegen `abaenderungMoeglich`.** Der Kopf sagt: „Nach dem
   rechnerischen Ende ist es `offen`“. Der Code gibt `ja` bis zum frühesten Ende **nach** der Verschiebung. Gegenbeispiel: Einbringung
   1. 3. 2026, rechnerisches Ende Sonntag 29. 3., `abaenderungMoeglich ⟨2026,3,1⟩ ⟨2026,3,30⟩` ist `ja`, nicht `offen`. Es ist eine
   Höchstfrist der Behörde („spätestens jedoch nach Ablauf dieser Frist“); dafür gibt es `rechtzeitigMitOderOhneVerschiebung`
   (30. 3. wäre `offen`). Entweder diese Funktion verwenden oder den Kopf an den Code angleichen und die Verschiebung als Lesart nennen.
2. **[2] `BStatG/Klassifikation.lean`, Befund „Abänderung und Wirksamkeit gehen am selben Tag auseinander“.** Die beiden Lagen schließen
   einander aus: Abs 6 setzt einen eingebrachten Antrag voraus, Abs 7 Z 1 setzt voraus, dass keiner gestellt wird. Auch die Fristen
   laufen ab verschiedenen Ereignissen (Einbringung bzw. Zusendung). Es gibt keinen Fall, in dem „am letzten Tag“ beides gilt, und kein
   Satz belegt den Befund. Befund streichen.
3. **[2] `frage_einspruch_bis_30_maerz` gegen Kopf, Lesarten „Anfangsdatum“ und „Eingabedatum“.** Der Kopf lässt offen, ob „Zusendung“
   Absendung oder Zugang ist und ob der Postlauf zählt. Die Frage stellt auf den Versand am 1. 3. ab und antwortet ohne Vorbehalt „Am
   Dienstag, 31. März 2026, ist der Antrag zu spät“. Geht die Mitteilung erst am 3. 3. zu und zählt der Zugang, endet die Frist am
   31. 3. Dasselbe gilt für „nach dem 28. Dezember 2026 zu spät“ in `frage_einspruch_heiligabend`. Vorschlag: in den Antworten
   „wenn die Frist ab dem Versand läuft und der Antrag an diesem Tag erst aufgegeben und eingebracht wird“ ergänzen.
4. **[3] `wirksamOhneAntrag`, Docstring von `wirksam_erst_nach_spaetestem_ende`, Modulzeile.** „Die Wirkung ohne Antrag tritt nie vor dem
   spätesten Ende der Frist ein“: Die Funktion bildet nur Abs 7 Z 1 ab. Nach Z 4 wird die Zuordnung schon „mit Einlangen der
   schriftlichen Zustimmung“ wirksam, also auch ohne Antrag und vor Fristablauf. Das `nein` der Funktion heißt nur „nicht nach Z 1“. Z 4
   steht unter „Nicht modelliert“, der Docstring und der Satz schränken aber nicht ein. „nach Z 1“ ergänzen. Der Satz folgt außerdem
   unmittelbar aus den Zweigen der Definition und ist nicht als solcher ausgewiesen.
5. **[4] `RZG/Stichtag.lean`, Befund „Schwelle 90 Tage“.** „Gleiches gilt für den Gemeindewechsel mit 180 Tagen“ liest sich als „darüber
   `ja`“. Bei Abs 2 ist die Richtung umgekehrt: bis 179 Tage `ja` (frühere Gemeinde), ab 181 `nein`. Ausschreiben.
6. **[4] `RZG/Stichtag.lean`, Sätze gegen Prosa.** Der Docstring von `zuzug_ja_erst_ab_91` nennt „beide Seiten der Grenze“, der Satz
   beweist nur `ja → 91 ≤ t`. Der Docstring von `fruehere_gemeinde_ja_bis_179` nennt „`nein` ab 181“ ohne allgemeinen Satz (nur das
   Beispiel 181). Für `nach < 90` in Abs 4 gibt es weder Satz noch Beispiel, obwohl der Befund jede der drei Bedingungen nennt. Die
   Sätze entfalten nur die Definitionen und sind nicht so gekennzeichnet.
7. **[4] `frage_zuzug_ab_91_tagen`.** Antwort „Ja, ab 91 Tagen“ ohne Vorbehalt. Nach § 7 Abs 1 und § 5 Abs 4 kann die Qualitätssicherung
   eine Person dennoch von der Zählung ausschließen. Der Kopf nennt das, die Antwort nicht.
8. **[4] `RZG/Stichtag.lean`, „Nicht modelliert“.** Zu § 5 Abs 6 steht nur „Bekanntgabe an die Gemeinden“. Dort steht auch der Einspruch
   der Gemeinden „innerhalb von drei Monaten“ gerade gegen die Zurechnung nach § 7 Abs 2 und 3. Frist nennen.
9. **[4] `BStatG/Klassifikation.lean`, „Rechtsprechung“.** „keine Entscheidung zu § 21 erfasst; die Treffer betreffen § 9 und § 66“:
   Laut Prüfblatt wurden von 5 (VwGH) und 71 (LVwG) Treffern nur die 14 neuesten Rechtssätze angesehen. Die Aussage darauf beschränken.
10. **[4] `BStatG/Klassifikation.lean`, Lesart „Freier Tag“.** Die Aufzählung „Samstag, Sonntag, Feiertag oder 24. Dezember“ lässt den
    Karfreitag aus, den § 33 Abs 2 AVG nennt und bei dem das Ende `offen` werden kann.

## Geprüft und ohne Fund

* Schwellen 89/90/91 (Abs 3), 179/180/181 (Abs 2), 90 eingeschlossen und Lücke unter 90 (Abs 4), Zuordnung samt Gleichstand.
* Stichtage 2011, 2021, 2031 als ausgewiesene Lesart; die Zwischenzählung nach § 1 Abs 2 ist beim Satz zu 2026 vorbehalten.
* Zusendung Sonntag 1. 3. 2026: Ende Montag 30. 3.; Zusendung 26. 11. 2026: Ende zwischen 24. und 28. 12.
* § 7 Abs 2 bis 4 sind in `NOR40112700` und `NOR40240745` gleich. § 21 Abs 4 und 6 lauten schon in `NOR40042663` (2003 bis 2009) wie
  heute, Abs 7 war anders gefasst; `offen` vor 2010 ist vorsichtig und kein Fehler.
* Verordnungen mit Ausnahmen: § 7 RZG und § 21 Abs 4, 6 und 7 BStatG verweisen auf keine. § 21 Abs 1 nennt Rechtsakte nach § 4 Abs 1 Z 1
  nur als Anlass der Klassifizierung. Ob eine Verordnung nach § 1 Abs 2 oder 3 RZG erlassen wurde, ist ohne RIS nicht geprüft.
* Prüfblatt: Es trägt keine Bestimmung als „ohne Wirkung“ ein (Tabelle 1 fehlt ganz und ist dort so ausgewiesen). Ersatzweise gelesen:
  RZG § 5 (Fund 7 und 8), RZG § 9 und § 12, BStatG § 73 (§ 21 in der Fassung BGBl. I Nr. 125/2009 gilt seit 1. 1. 2010, keine
  Übergangsregel zu § 21).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Lesart der Verschiebung im Kopf benannt, Gegenlesart genannt. |
| 2 | Befund gestrichen. |
| 3 | Antworten nennen die Bedingung (Einlangen, Postweg offen). |
| 4 | Doc-Kommentar „nach Z 1“, als ausgewiesen gekennzeichnet. |
| 5 | Befund zu Abs 2 ausgeschrieben. |
| 6 | Doc-Kommentare auf die Aussage der Sätze zurückgenommen, Beispiel für `nach < 90`. |
| 7 | Vorbehalt der Prüfung nach § 5 Abs 4 in der Antwort. |
| 8 | Einwand der Gemeinden unter „Nicht modelliert“. |
| 9 | Umfang der Sichtung genannt. |
| 10 | Karfreitag ergänzt. |
