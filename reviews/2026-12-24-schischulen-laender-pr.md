# Review vor dem PR: Schischulbewilligung Salzburg und Kärnten (24. 12. 2026)

Geprüft gegen die gespeicherten RIS-Texte und Trefferlisten, ohne Netz und ohne Build. Sbg = `AustrianLawLean/SbgSSchG/Schischulbewilligung.lean`,
Ktn = `AustrianLawLean/KtnSSchG/Schischulbewilligung.lean`.

## Eigene Antworten (vor Lektüre der Modelle)
- (a) Fehlt nur die Unternehmerprüfung und sieht die Behörde nach § 7 Abs 6 ab (lit a bis c erfüllt): zu erteilen. Ohne staatliche Schilehrerprüfung: nie.
- (b) Verurteilung der in § 7 Abs 2 genannten Art: nicht zu erteilen; Abs 6 erfasst lit c nicht.
- (c) Prognose offen: offen. § 8 Abs 5 versagt nur bei zu erwartender grober Beeinträchtigung, sonst ist zu erteilen.
- (d) Am 1. 12. 2018 anhängig: bisheriges Recht (§ 37 Abs 9).
- (e) 23. 12. 2024: nein (23 Jahre); 24. 12. 2024: ja.
- (f) Außerhalb jedes Schigebiets: nein (§ 4 Abs 4 Satz 3; der erste Auszug war gekürzt, gelesen in der gespeicherten Gesamtfassung).
- (g) Aus dem Gesetzestext allein nicht zu beantworten; nach LGBl 69/2022 Art IV (Kundmachung 8. 8. 2022): 8. 8. alte, 9. 8. neue Fassung.
- Gegenfälle: Sbg § 9 Abs 2a (ohne Bescheid binnen drei Monaten gilt die Bewilligung als erteilt, auch bei fehlender Prüfung); Ktn § 4 Abs 4 Satz 4
  (Flächen außerhalb Kärntens genügen, wenn sie zum Schigebiet des Standorts gehören würden).

Die Modelle stimmen mit (a), (c), (d) (`offen`), (e), (f), (g) überein. Bei (b) stimmt die Verurteilung, nicht aber der Rest desselben Satzes (K1-1).

## Klasse 1
- **K1-1, Sbg `verlaesslich`, Theorem `entzug_bleibt_offen`, `## Befunde` (zweiter Punkt), § 7 Abs 2 Satz 1.** Text: „nicht gegeben, wenn der
  Bewilligungswerber … gerichtlich verurteilt ist, wenn ihm die Schischulbewilligung entzogen (§ 15 Abs 3) oder die Tätigkeit als Lehrkraft …
  vorübergehend untersagt worden ist.“ Das ist eine Aufzählung „wenn A, wenn B oder C“; jeder Fall schließt aus. Die Lesart, nach der Entziehung
  oder Untersagung offen bleibt, trägt nicht (kumulativ gelesen schlösse eine Verurteilung nur nach Entziehung aus). Modell:
  `erteilung { beispielBewerber with entzogenOderUntersagt := true } = offen`, richtig `nein`. Vorschlag: `if verurteilt || entzogen then nein
  else uebrige`; Theorem, Doc-Kommentare und Befund anpassen.

## Klasse 2
- **K2-1, Sbg `Bewerber.ausnahme6`, § 7 Abs 6.** Eine Wertung sieht zugleich von lit b (Hauptwohnsitz) und lit d (Befähigung, Praxis) ab. Abs 6 lit c
  gilt aber nur für lit d; wer nur vom Hauptwohnsitz absieht, erhält im Modell bei fehlender Unternehmerprüfung `ja`. Vorschlag: zwei Wertungen
  (Wohnsitz, Befähigung und Praxis).

## Klasse 3
- **K3-1, Ktn `## Nicht modelliert`, erster Punkt:** § 2 heißt ‚Ausnahmen‘ (Bundesheer, Schulen, Vereine, Trainingskurse), nicht „Schischulen als
  Unternehmen“. § 1a steht zudem zweimal in der Liste.
- **K3-2, Sbg `## Rechtsprechung`:** „in der damaligen Fassung des Verfahrens“ führt irre: Ro 2020/10/0024 wendet das SSchG idF LGBl 76/2018 an,
  also den geltenden Text. Klammer ersetzen.
- **K3-3, Sbg `raeumeGeeignet`, § 8 Abs 1 lit a:** Dasselbe Erkenntnis (Rechtssätze 1 und 3) sagt zur Eignung: § 8 Abs 2 ist nicht abschließend;
  Lawinengefahr ist kein Versagungsgrund. Das betrifft die Wertung unmittelbar und fehlt; unter `## Rechtsprechung` ergänzen.
- **K3-4, Ktn `## Rechtsprechung`:** „kein Rechtssatz gefunden, der sich auf §§ 1, 3 oder 4 bezieht“ sagt mehr als die Suche. Die Listen nennen
  u. a. VwGH 2004/09/0135 (‚Schischule Kärnten‘, mit Rechtssätzen) und KUVS-1926/8/2013 (‚Verein, Schilehrer, Bewilligung, Entgelt‘); gespeichert sind
  dazu keine Dokumente. Vorschlag: diese als „nicht gelesen“ nennen.
- **K3-5, Ktn `imSchigebiet`:** Doc und `## Nicht modelliert` nennen § 4 Abs 4 Satz 4 nicht; wer nur ein Kärntner Schigebiet prüft, gibt zu Unrecht
  `false` ein. `zweiSaisonen` ohne ‚an einer inländischen Schischule nach Ablegung‘, `raeume` ohne sanitäre Anlagen.
- **K3-6, Fragen `frage_kaernten_alter`:** „wird am 24. Dezember 2000 geboren“ → „wurde … geboren“. `alter_grenze` prüft nur
  `lebensalter`, nicht `alterGenug`, steht aber als Schlüsselsatz in der Modultabelle.

## Prüfblatt
- Nachgelesen: Ktn § 7 (Vertretung), Ktn § 13 (Zurücknahme), Sbg §§ 10 und 11 (Standort, Filiale, Stellvertreter). „Kein Einfluss“ auf die
  Erteilung trifft zu (Filiale und Stellvertreter nur über § 8 Abs 1 lit c, dort erfasst).
- Rechtsprechung wiederholt: Trefferzahlen (Justiz 22/82, VwGH 34/226 mit 1 bis 100, VfGH 42/68, LVwG 35/75) stimmen. Das Zitat aus Rechtssatz 3 und
  VfGH G 69/99 (16. 12. 1999, Ablauf 30. 9. 2000) stimmen. „Zu K-SSchG §§ 1, 3, 4 nichts gefunden“: siehe K3-4.

## Erledigung

Dazu die Funde einer zweiten Prüfung nur der Lean-Aussagen (L-1 ff).

| Befund | Erledigung |
| --- | --- |
| K1-1 Entziehung und Untersagung `offen` | `nein` (`verlaesslich`), Satz `entzug_schliesst_aus`, die Lesart der Aufzählung steht in den Befunden |
| K2-1 eine Wertung für das Absehen | `absehenWohnsitz` und `absehenBefaehigung` getrennt |
| K3-1, K3-2, K3-3, K3-4, K3-5, K3-6 | § 2 richtig benannt, Doppel entfernt; Klammer zur Fassung gestrichen; Rechtssatz 1 genannt; Suche zu Kärnten eingeschränkt formuliert; Satz 4 zum Schigebiet und Doc-Kommentare ergänzt; Frage und `alter_grenze` neu |
| L-1 `mangel_schlaegt_offen` ohne offene Wertung | Beispiel mit offener Verläßlichkeit, ebenso ein Satz für Kärnten |
| L-2 „bedroht“ | in Frage und Doc-Kommentar ergänzt |
| L-4 bis L-10 fehlende Beispiele | ergänzt, samt `unbeschraenkt_gesamt` |
| L-11, L-12 `rfl`-Sätze als Schlüsselsätze | Befunde und Modultabelle nennen Sätze über die Erteilung; die `rfl`-Sätze sind gekennzeichnet oder entfernt |
| L-13 Geltungsbeginn | Satz berichtigt |

## Letzte Durchsicht vor dem PR

Alle modellierten Bestimmungen und die Übergangsbestimmungen beider Gesetze noch einmal gegen die gespeicherten Gesamtfassungen gelesen.

- **D-1 (Klasse 1), Ktn `persoenlich`:** Anlage 1, Art II Abs 3 der Novelle LGBl Nr 34/2010 verlangt von Antragstellern, die ihre
  Diplomschilehrerausbildung vor dem 31. 12. 1996 abgeschlossen haben, zusätzlich eine Snowboardausbildung, ohne Endtermin. Das Modell gab
  für sie ohne diesen Nachweis `ja`, und der Modulkopf sagte, die Anlage betreffe nur alte Bewilligungen. Erledigt: Eingaben
  `ausbildungAbschluss` und `snowboardAusbildung`, Satz `alte_ausbildung_snowboard` mit dem Grenztag, Kopf berichtigt.
- **D-2 (Klasse 3), Sbg:** § 35 Abs 3 (Prüfungen nach früherem Recht), § 9 Abs 2 (Auflagen, Befristung) und die Bedeutung von `nein` beim
  unbeschränkten Antrag (Rechtssatz 2) waren nicht genannt. Ergänzt.
- **D-3 (Klasse 3), Fragen:** Die Erteilung ordnet § 6 Abs 1 an, dazu § 8 Abs 5 letzter Satz („Ist der Eintritt solcher nachteiliger Folgen zufolge der
  Erteilung der beantragten Schischulbewilligung nicht zu erwarten, ist diese zu erteilen.“); Frage 1 nennt jetzt die Art der Bewilligung. Berichtigt.
