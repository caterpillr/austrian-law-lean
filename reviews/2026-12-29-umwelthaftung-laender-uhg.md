# Review: Bgld. UHG und Stmk. UHG (AP umwelthaftung-laender-uhg)

Gegenprüfung gegen die gespeicherten RIS-Texte (Normtexte und VStG §§ 1, 22, 31), nur gelesen: kein Lean, kein Gate, kein RIS-Abruf.
Dateien: `AustrianLawLean/{Umwelthaftung,BgldUHG,StmkUHG}/Anwendung.lean` (kurz U, B, S), `Fragen/UmwelthaftungLaender.lean` (F).

## Befunde
1. **Klasse 1 – Duldungspflichten in der Steiermark** (U `Pflicht.duldung`, `hoechstbetrag`; `S.strafe`; U Kopf und `## Befunde`).
   Code: `.duldung` = „§ 14 Abs 1 Z 2 bzw. § 15 Abs 1“, `S.strafe … .duldung .nein` = `.bisZu 3500`; „Strafrahmen … gleich“.
   Gesetz: Stmk § 15 Abs 1 nennt nur „wer die nach § 5 Abs. 2 oder die nach § 6 Abs. 1 Z 1 vorgeschriebene Verständigung der Behörde nicht oder nicht unverzüglich vornimmt“ (2012 und heute); Abs 2 und 3 nennen keine Duldung.
   Vorschlag: Stmk liefert für `.duldung` einen eigenen Ausgang „keine Strafdrohung in diesem Gesetz“ (mit Beispiel); Docstrings und „gleich“ berichtigen (die Beträge sind gleich, die Tatbestände nicht).
2. **Klasse 1 – `offen` statt `anwendbar`** (U `taetigkeitVorInkraftBeendet`, `anwendung`).
   Code: `⟨⟨2015,6,1⟩, none, .nein, _⟩` ergibt `.offen`, weil bei `none` die Wertung nicht gelesen wird.
   Gesetz: Ausschluss nur, „sofern sie auf eine Tätigkeit zurückzuführen sind, die unzweifelhaft vor dem Inkrafttreten dieses Gesetzes beendet war“. Steht „nicht unzweifelhaft beendet“ fest, scheidet Z 2 ohne Datum aus.
   Vorschlag: `| none => if f.unzweifelhaft = .nein then .nein else .offen`, mit Beispiel.
3. **Klasse 1 – § 22 Abs 1 VStG in der Steiermark ab 2014** (S `## Befunde`, F `frage_stmk_auskunft_gerichtlich`, U `## Befunde`).
   Code: Für eine gerichtlich strafbare Auskunftsverletzung sei das Ergebnis offen, weil der Entfall „anderes Bestimmen“ sein könnte.
   Gesetz: „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ Das geltende Stmk. UHG bestimmt nichts; der Entfall eines gleichlaufenden Absatzes ist keine Bestimmung. Nach dem Wortlaut: keine Verwaltungsstrafe.
   Vorschlag: bei gerichtlich strafbarer Tat „nein“ (Grund § 22 Abs 1 VStG); die Gegenlesart allenfalls als Hinweis. Wer `offen` behält, braucht einen Beleg (etwa Materialien zu LGBl. 87/2013).
4. **Klasse 2 – Befund widerspricht dem Code** (S `## Befunde`, `strafe`).
   Code: „Das Modell gibt deshalb für eine gerichtlich strafbare Auskunftsverletzung nach 2014 `offen` aus“. Tatsächlich: `gericht = .ja` ergibt `.keineGerichtsvorbehalt` (eigenes Beispiel). `offen` entsteht nur, wenn der Aufrufer die Tatsache selbst als `.offen` eingibt; die Frage „die zugleich gerichtlich strafbar ist“ übergibt `.offen`.
   Vorschlag: Tat- und Rechtsfrage trennen (gerichtlich strafbar; Vorbehalt anwendbar); mit Befund 3 erledigt. Auch den Docstring von `Strafe.keineGerichtsvorbehalt` (nennt nur Bgld) anpassen.
5. **Klasse 2 – Tatzeit** (U Kopf, S Kopf und `strafe`).
   Code: Die Tatzeit sei keine Eingabe nötig; „Hier ändert das nichts“.
   Gesetz: VStG § 1 Abs 2 „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn …“. Unter der Lesart des Moduls unterscheidet die Tatzeit: Tat 2012 sicher straflos (§ 15 Abs 4), Tat 2015 angeblich offen.
   Vorschlag: Nach Befund 3 ist das Ergebnis für beide Zeiten gleich; dann so begründen (§ 15 Abs 4 bzw. § 22 Abs 1 VStG), sonst Tatzeit als Eingabe.
6. **Klasse 2 – Frage und Eingabe passen nicht** (F `frage_stmk_offen`).
   Frage: „Stilllegung im Jahr 2009 nicht geklärt, ob sie unzweifelhaft war“; Eingabe: `taetigkeitEnde = none`. Der Satz beweist nur „ohne Angabe offen“.
   Vorschlag: `some ⟨2009, 12, 31⟩` mit `.offen`.
7. **Klasse 2 – Antwort zu weit** (F `frage_bgld_altschaden`).
   Frage: „Muss … ein Schaden saniert werden …?“ Antwort: „Nein“. Bewiesen ist nur die Nichtanwendung des Bgld. UHG; § 2 Abs 3: „Weitergehende Verpflichtungen auf Grund von … Gesetzen … bleiben unberührt.“
   Vorschlag: „Nicht nach diesem Gesetz; andere Vorschriften sind nicht geprüft.“
8. **Klasse 2 – Satzname** (U `strafe_nie_hoeher`). Bewiesen ist nur die Gleichheit für `.anwendbar` per `rfl`, kein „nie höher“. Vorschlag: `strafe_anwendbar_eq` (ausgewiesen).
9. **Klasse 3 – widersprüchliche Vergleichsaussagen** (U Zitate, B `## Nicht modelliert`).
   „ob Abs 2 in der Stammfassung … gleich lautete, ist noch nicht verglichen“ und „die Fassung 2010 ist noch nicht verglichen“ gegen „Geltungsbeginn“ (gleich in 2010, 2012, 2014). Die gespeicherten Fassungen ab 12. 1. 2010 stimmen in § 16 Abs 2 und in den Beträgen überein. Vorschlag: die „nicht verglichen“-Sätze streichen.
10. **Klasse 3 – falscher Absatz** (U `## Nicht modelliert`). „etwa Bgld. § 5 Abs 4“ verweise aufs B-UHG; der Verweis steht in § 5 Abs 7 („Anordnung … nach § 5 Abs. 4 B-UHG“). Vorschlag: „§ 5 Abs 7“.
11. **Klasse 3 – Grenzbeispiele** (U `## Befunde`). „Grenzbeispiele der Module (12. und 13. Jänner 2040)“: nur das gemeinsame Modul hat sie, keine zum 11./12. 2. 2040. Vorschlag: zwei Beispiele in S ergänzen.
12. **Klasse 4** – B Kopf „in der Sache gleich“: 2010 bis 2013 „gerichtlich strafbaren Handlung“, seit 2014 „in die Zuständigkeit der ordentlichen Gerichte fallenden“; als Lesart kennzeichnen. § 2 Abs 2 (ursächlicher Zusammenhang) steht auch im Bgld. UHG, erwähnt ist nur Stmk.

Wortlautzitate in „…“ (§ 16 Abs 1 und 2, § 14 Abs 4, § 17, § 18, § 19 Abs 1, § 15 Abs 4 alt, § 2 Abs 2): keine Abweichung gefunden.

## Stichproben (selbst gerechnet)
* Bgld Emission 11. 1. 2010: ausgeschlossen (Z 1); 12. 1. 2010: nicht vor dem Inkrafttreten. Modell stimmt (Datum 12. 1. laut RIS-Metadaten).
* Stmk 10. 2. 2010: ausgeschlossen; 11. 2. 2010 (§ 18): nicht. Modell stimmt.
* 30 Jahre, Emission 12. 1. 2010: am 12. 1. 2040 nicht „mehr als“, ab 13. 1. 2040 ja. Stmk 11. 2.: ab 12. 2. 2040. Modell stimmt; das Gesetz nennt keinen Stichtag (Prüftag ist ausgewiesene Lesart).
* Emission nach Beginn, Ende davor, „unzweifelhaft“ unbekannt: offen; Modell stimmt. Ohne Enddatum und „nein“: anwendbar; Modell weicht ab (Befund 2).
* Strafen 3 500 / 15 000 / 35 000: Bgld stimmt; Stmk ohne Duldung (Befund 1). Gerichtsklausel: Bgld in allen Fassungen, Stmk bis 31. 12. 2013.

## Verdict
Klasse 1: 3 (Befunde 1 bis 3). Klasse 2: 5 (Befunde 4 bis 8). Klasse 3: 3. Klasse 4: 1. Befunde 1 bis 3 vor dem Commit beheben.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Duldung Stmk. | behoben: `Strafe.nichtGeregelt` (W-Sicht offen) für die Duldung im Stmk.-Modul; Kopf und Docstrings berichtigt, „gleich“ nur für Beträge |
| 2 Tätigkeitsende ohne Datum | behoben: `taetigkeitVorInkraftBeendet` gibt `nein`, wenn die Wertung `nein` ist; Beispiel ergänzt |
| 3 § 22 Abs 1 VStG | übernommen (zweite Durchsicht): Das Stmk. UHG bestimmt seit 2014 nichts anderes, also gilt der Vorbehalt des § 22 Abs 1 VStG; der Parameter `lesart` ist entfallen, die Frage wird mit „Nein“ beantwortet. Die Materialien zu LGBl. Nr. 87/2013 sind nicht gelesen |
| 4 Befund widerspricht Code | behoben: Tat- und Rechtsfrage getrennt (`tat`, `gerichtlich`, `lesart`); Befund neu gefasst |
| 5 Tatzeit | behoben: Tatzeit wirkt im Stmk. über `vorbehaltGilt`; Kopf nennt § 1 Abs 2 VStG |
| 6 Frage „Stilllegung nicht geklärt“ | behoben: Eingabe `some ⟨2009,12,31⟩` mit `.offen` |
| 7 Antwort zu weit | behoben: „nach diesem Gesetz nicht“; § 2 Abs 3 als nicht geprüft genannt |
| 8 Satzname | behoben: `strafe_anwendbar_eq` (ausgewiesen) |
| 9 widersprüchliche Vergleichsaussagen | behoben: „nicht verglichen“ gestrichen, Fassungen 2010/2012/2014 verglichen |
| 10 § 5 Abs 4 statt Abs 7 | behoben: „§ 5 Abs 7“ |
| 11 Grenzbeispiele Stmk. 2040 | behoben: zwei Beispiele im Stmk.-Modul |
| 12 „in der Sache gleich“, § 2 Abs 2 Bgld. | „Lesart“ ergänzt; § 2 Abs 2 steht auch im Bgld. UHG (mit „oder eine nicht klar abgegrenzte sonstige Schädigung“), jetzt für beide unter „Nicht modelliert“ genannt |

Die Zeilen 4 und 5 sind durch die geänderte Erledigung von Befund 3 überholt: `lesart` und `vorbehaltGilt` gibt es nicht mehr, der Tag der Tat ist ohne Bedeutung.

Nachtrag der Schlussprüfung: `taetigkeitVorInkraftBeendet` gab ohne Enddatum bei der Wertung `ja` noch `offen`; steht die unzweifelhafte
Beendigung fest, schließt Z 2 aber auch ohne genauen Tag aus. Jetzt entscheidet ohne Datum allein die Wertung (Beispiel ergänzt). Die
Geschäftszahl des VwGH lautet Ra 2018/07/0453 (vorher „1Ra“).
