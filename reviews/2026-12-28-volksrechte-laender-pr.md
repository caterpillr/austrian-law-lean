# Review: Volksbegehren und Volksabstimmung Burgenland und Steiermark, Stand zum PR (28. 12. 2026)

Zweite unabhängige Prüfung gegen die lokalen Texte (`.ris-cache/`, gespeicherte Gesamtfassungen samt beiden Landesverfassungen), ohne
RIS-Abfragen und ohne Lean-Bau. Keine Rechtsauskunft. Klassen: 1 falsches Ergebnis; 2 ungenau oder überzogen; 3 kosmetisch.
Geprüft: `BgldVolksabstG/Abstimmung.lean`, `StmkVolksrechteG/Volksrechte.lean`, `Fragen/Volksrechte.lean`. Vorarlberg ist nicht im Paket.

## Klasse 1

**1.1 Burgenland: Die Fristenverschiebung ist nicht offen.** `entscheidungRechtzeitig`, `aufschubAngezeigtRechtzeitig`,
`anfechtungRechtzeitig` (samt `…Ab`), `entscheidung_sonntag_offen`, Kopf „Lesarten / Fristen“ und „Nicht modelliert“. § 24 des Gesetzes
erklärt die §§ 88 bis 91 LTWO 1995 „über Fristen“ für sinngemäß anwendbar. § 88 LTWO 1995 (`LBG40024405`, liegt im Zwischenspeicher):
„Der Beginn und der Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Samstage, Sonntage, Feiertage oder den Karfreitag nicht
behindert. Fällt das Ende einer Frist auf einen solchen Tag, ist der nächste Werktag als letzter Tag der Frist anzusehen.“ Abs 2 verweist
auf § 32 AVG, Abs 3 rechnet den Postlauf ein. Folge: Eingang 13. 12. 2026, Entscheidung 11. 1. 2027 ist `ja`, nicht `offen`. Der
24. Dezember ist dort nicht genannt: Kundmachung 17. 12. 2026, Anfechtung 28. 12. 2026 ist `nein`, das Modell gibt `offen`.
Fix: Fristende mit Samstag, Sonntag, Feiertag, Karfreitag (ohne 24. Dezember) verschieben, `ja`/`nein`; § 24 und § 88 LTWO in Kopf und
Stand aufnehmen. Ob § 24 auch die Behördenfrist des § 6 erfasst, als Lesart nennen. Für § 21 (VfGH) kommt man auch über § 35 VfGG mit
der ZPO zu einer Verschiebung; § 33 Abs 2 AVG ist dort nicht die Grundlage.

**1.2 Steiermark: ebenso, hier ausdrücklich AVG.** `entscheidungRechtzeitig`, `verlangenRechtzeitig`,
`antragNachJahresfristRechtzeitig`, `auflageRechtzeitig`, Kopf „Lesarten“. § 190 StVRG: „Soweit nicht anderes bestimmt ist, gelten für
die Berechnung von Fristen die §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991 – AVG, BGBl. Nr. 51, in der Fassung
BGBl. I Nr. 10/2004.“ Der Kopf führt „§§ 82 bis 195“ pauschal als nicht modelliert. Gegenbeispiel: Gesetzesbeschluss 25. 3. 2027, der
42. Tag ist Christi Himmelfahrt (6. 5.); Verlangen am 7. 5. ist rechtzeitig, das Modell gibt `offen`. Fix: Verschiebung nach § 33 Abs 2
AVG anwenden (statische Fassung 2004 beachten, insbesondere beim 24. Dezember), § 190 im Kopf nennen, Postlauf (§ 33 Abs 3) als Annahme.
Ob § 190 auch das Fenster des § 63 Abs 1 verlängert, als Lesart führen.

**1.3 Steiermark, Gleichstand.** `unbedingteMehrheit`, `gleichstand_nein`, Befund „Gleichstand“, `frage_stmk_gleichstand`
(„angenommen? Nein“). Art 72 Abs 7 L-VG (gespeichert, im Kopf nicht gelesen): „Gesetzesbeschlüsse, die durch die Volksabstimmung
abgelehnt wurden, dürfen nicht kundgemacht werden. Gesetzesbeschlüsse, die nicht abgelehnt wurden, sind unter Berufung auf das Ergebnis
der Volksabstimmung kundzumachen.“ Bei 50 zu 50 gibt es auch keine Mehrheit für „nein“: Nach der Verfassung ist der Beschluss
kundzumachen. § 81 StVRG spricht nur vom angenommenen Beschluss. Fix: Ergebnistyp `Wertung` (oder `angenommen`/`abgelehnt`/`weder`),
Gleichstand nicht als „nicht kundzumachen“ ausgeben, Frage und Befund mit Art 72 Abs 7 neu fassen, Spannung eintragen.

**1.4 Keine Untergrenze bei „nach“/„vom Tag an“.** `anfechtungRechtzeitig` (§ 21: „vom Tag der Kundmachung (§ 20 Absatz 2) an“),
`verlangenRechtzeitig` (§ 52 Abs 2: „binnen sechs Wochen nach Fassung“), `antragNachJahresfristRechtzeitig` (§ 40: „nach Ablauf der
Jahresfrist oder nach der Beschlußfassung“), `aufschubAngezeigtRechtzeitig` (§ 9: „nach Fassung“), `beharrungFristEingehalten` (§ 8:
Abstimmung vor dem Beharrungsbeschluss). Beispiel: `antragNachJahresfristRechtzeitig ⟨2027,1,11⟩ ⟨2026,1,1⟩ = .ja`;
`beharrungFristEingehalten ⟨2027,3,1⟩ ⟨2027,1,1⟩ = .ja`. Fix: Untergrenze wie in `abstimmungstagStmk`, je ein Grenzsatz.

## Klasse 2

**2.1** `StmkVolksrechteG.eintragung_ende_grenze`, Docstring: „Ein Beginn am Samstag 22. Mai 2027 ist … zulässig“. Das Modell gibt für
den 22. 5. `offen`, der Satz prüft den 22. 5. nicht. Docstring auf 24. 4. `ja`, 1. 5. `offen`, 29. 5. `nein` umschreiben.
**2.2** `eintragungsbeginnZulaessig`, Docstring: nennt nur den frühesten Beginn als Bezug und „notwendig … sind sie alle erfüllt, `ja`;
sonst `nein`“. Der Code hat zwei Lesarten und `offen`. Neu fassen.
**2.3** Steiermark §§ 78 bis 81 fehlen ganz (weder modelliert noch unter „Nicht modelliert“; das Prüfblatt zählt „§§ 78 bis 195“ als
Befragung und Gemeindeebene). § 79: Einspruch innerhalb von vier Wochen, mindestens 200 Stimmberechtigte; § 81: Kundmachung. Gegenstück
zu Bgld §§ 21, 22. Modellieren oder ausdrücklich nennen. Weitere „ohne Wirkung“ mit Rechtsfolge: § 57 (Unterschriften mehrerer Anträge
zusammenzählen), § 64 (Anordnung unterbleibt), § 22 Abs 2 (Unterstützung des Einleitungsantrags zählt als Eintragung); Bgld § 11 Abs 3
(Auflage spätestens am 21. Tag; in der Steiermark ist dieselbe Frist modelliert).
**2.4** Burgenland, zwei Mehrheiten: Art 33 Abs 1 Bgld L-VG (gespeichert) wiederholt § 1 Abs 1 („Mehrheit der abgegebenen Stimmen“) und
kennt kein Mehr der Stimmberechtigten. § 22 nennt nur eine hinreichende Bedingung. Befund, `frage_bgld_mehrheit` und Kopf sagen „der
Wortlaut entscheidet nicht“, ohne die Verfassung zu nennen. Mindestens Art 33 Abs 1 und 4 anführen und `offen` damit begründen (oder
dem Verfassungswortlaut folgen).
**2.5** `antragsSchwelle`, Docstring: „auch § 1 Abs 1 und § 9 Abs 1 nennen diese Zahl“. § 9 Abs 1 nennt 1.500, nicht 12 000.
**2.6** Burgenland „Nicht modelliert“: „Die Quoren des § 8 … und des § 9 haben keinen eigenen Grenzsatz“. Sie sind gar nicht modelliert.
`anfechtungZulaessig` gibt `ja` ohne Unterstützungserklärungen, Bevollmächtigten und Anfechtungsgrund (§ 21); als Annahme nennen oder
`…Zulaessig` umbenennen.
**2.7** Burgenland `gueltig`: § 16 Abs 1 Z 1 (nichtamtlicher Zettel ist ungültig) ist nicht darstellbar und nirgends als nicht
modelliert genannt; `gueltig .ja = true` sagt zu viel.
**2.8** Steiermark Lesarten: „Die Stimmberechtigten, nicht die abgegebenen Stimmen, sind nicht Maßstab“ sagt das Gegenteil oder nichts.
Richtig: Maßstab sind die abgegebenen gültigen Stimmen, nicht die Stimmberechtigten.
**2.9** Steiermark Modultabelle nennt § 16 (nicht modelliert) und lässt §§ 18, 42, 58, 67 (modelliert) weg; Burgenland lässt §§ 12, 16 weg.
**2.10** `abstimmungstagStmk`: `le kundmachung tag` lässt den Kundmachungstag selbst zu; „nach Kundmachung“ verlangt `lt`.
**2.11** Burgenland „Geltungsbeginn“: „für Abstimmungen vor diesen Daten sagen sie nichts“ gilt nur für die `…Ab`-Funktionen. „§ 7 …
davor die Fassung von 1982“ ist nicht belegt. „Landesgesetz vom 4. Oktober 1982“: das ist nach § 25 Abs 1 das Inkrafttreten (LGBl. 44/1981).

## Klasse 3

**3.1** „§ 40 Abs 1“ gibt es nicht (§ 40 hat keine Absätze): Docstrings `antragSchwelle`, `antragNachJahresfrist…`, `antrag_drei_wochen`.
**3.2** `Fragen/Volksrechte`: „in allen drei Ländern“ (es sind zwei), Titel nennt „Volksbefragung“ ohne Frage.
**3.3** `anfechtung_grenze_verschiebung` prüft keine Verschiebung (beide Tage Werktage); der Befund dazu ist unverständlich.
`entscheidung_sonntag_offen`: „offen, wenn die Verschiebung gilt“ widerspricht sich.
**3.4** `zusammenzaehlen_reicht` beweist nur 7000 + 5000 = 12000; das Modell addiert nichts („das Modell addiert“ streichen oder Funktion).
**3.5** Burgenland „Nicht modelliert“ führt § 12 als ohne Rechtsfolge, `kundmachungAmVierzehnTage` modelliert § 12 Abs 1; dazu fehlt ein
Gegenbeispiel.
**3.6** `kundmachungWortlaut 10 6 7` (mehr Stimmen als Stimmberechtigte) wird nicht abgefangen.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1.1 | Behoben: `fristende` nach § 24 mit § 88 LTWO 1995 (ohne 24. Dezember); § 88 in Kopf und Stand; Sätze `entscheidung_sonntag`, `anfechtung_grenze`. Dass § 24 auch §§ 6 und 21 erfasst, steht als Lesart. |
| 1.2 | Behoben: § 190 mit AVG-Fassung BGBl. I Nr. 10/2004; `verlangen_feiertag`; bei § 63 Abs 1 `offen` zwischen beiden Enden. |
| 1.3 | Behoben: `ergebnis` (angenommen, abgelehnt, weder) und `kundzumachen`; bei Gleichstand `offen` statt „nein“, weil keine der Bestimmungen sagt, ob der Beschluss dann abgelehnt ist (so auch `Landesverfassung.Volksrechte`). Als Wortlautfrage ohne eigenen Rechtssatz geführt. |
| 1.4 | Behoben: Untergrenzen mit Grenzsätzen. |
| 2.1, 2.2 | Docstrings berichtigt. |
| 2.3 | §§ 78 bis 81, 57, 64, 22 Abs 2 und Bgld § 11 Abs 3 unter „Nicht modelliert“. |
| 2.4 | Art 33 Abs 1 und 4 L-VG angeführt; Ergebnis bleibt, `offen` damit begründet. |
| 2.5, 2.8, 2.9, 2.11 | Berichtigt. |
| 2.6 | Quoren als nicht modelliert genannt; `anfechtungZulaessig` heißt jetzt `anfechtungFristUndUnterstuetzung`, Annahmen genannt. |
| 2.7 | Stimmzettel `nichtamtlich` (in beiden Modulen). |
| 2.10 | Behoben. |
| 3.1 bis 3.6 | Behoben. |
