# Review vor dem PR: Tiroler Bergsportführergesetz, Ausbildung, Verleihung, Verband, Aufsicht, Aufsichtsorgane (31. 12. 2026)

Keine Rechtsauskunft. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus Gesetzestext,
Fragen und Funktionssignaturen, dann die Modelle und das Prüfblatt, erst danach das frühere Review. Stellen der Tiroler
Bergsportführerverordnung (10000275, §§ 1, 4, 9, 17, 24i, 26) nachgelesen. Geprüft durch Lesen; Gate und Build nicht ausgeführt,
RIS nicht abgerufen.

## Ergebnis

Kein Fund der Klasse 1 oder 2, vier der Klasse 3, drei der Klasse 4. Zahlen und Grenztage stimmen mit den eigenen Antworten überein:
18. Geburtstag, Attest drei Monate, 42 und 14 Tage, zehn Touren, 20 Stunden, 20 Wochen, höchstens ein Jahr Verlängerung, acht weitere
beim Quorum, Gleichstand, zwei Wochen (15. 6. 2026), eine Woche vor der Sitzung, sechs Wochen (13. 7.), zwei Monate (1. 8., Samstag),
eine Woche Verzicht, fünf Jahre Amtsdauer. Die nachgelesenen Zeilen „keine Wirkung“ des Prüfblatts (§§ 8, 36a, 36b) sind bestätigt.
Ob die Novellen eigene Übergangsbestimmungen außerhalb der Gesamtfassung haben, wurde nicht geprüft.

## Funde

### Klasse 3

1. **`TirBSFG/Aufsichtsorgane.lean`, `parteien`, `parteistellung_organ_nicht_bei_litd` und Befund.** § 25n Abs 3: „kommt dem
   Tiroler Bergsportführerverband, in den Fällen des Abs. 2 lit. a bis c auch dem Aufsichtsorgan … Parteistellung zu.“ Zur
   Parteistellung des Organs bei lit d sagt der Satz nichts ausdrücklich. Das Modell gibt ein festes `false`, und der Befund sagt
   „nicht Partei“. Der Umkehrschluss liegt nahe, ist aber eine Lesart; § 8 AVG (der Widerruf trifft das bestellte Organ selbst) ist
   nicht angesprochen. **Behebung:** `organ` bei lit d offen führen, oder den Umkehrschluss samt Gegenlesart unter „Annahmen und
   Lesarten“ nennen und den Befund auf „nennt § 25n Abs 3 nicht“ beschränken.
2. **`TirBSFG/Ausbildung.lean`, `praktikum` (Berg- und Schiführer).** § 10 Abs 1 verlangt Tätigkeiten „als Berg- und
   Schiführeranwärter (§ 14)“; § 14 Abs 3 erlaubt Anwärtern manche Tätigkeiten ohne unmittelbare Aufsicht. Das feste
   `nichtErfuellt` ohne `unterAufsicht` stützt sich allein auf § 4 Abs 3 der Verordnung, der die Ausschreibung der Abschnitte regelt
   („so auszuschreiben, dass … die Möglichkeit haben“). Der Kopf sagt, die Verordnung sei nicht modelliert, und Annahme 4 nennt die
   Aufsicht nicht. **Behebung:** in Annahme 4 als Lesart mit Gegenlesart nennen (und § 4 Abs 3 zitieren), oder ohne Aufsicht offen
   lassen.
3. **`TirBSFG/Verband.lean`, `rechnungspruefer_nicht_enthebbar`.** § 33 Abs 2 Satz 2 nennt die Enthebung nicht; das Modell gibt
   richtig `offen`. Der Name sagt „nicht enthebbar“ und steht so im Befund und in der Modultabelle. **Behebung:** umbenennen, etwa
   `enthebung_rechnungspruefer_offen`.
4. **`TirBSFG/Aufsichtsorgane.lean`, `pruefung_kein_wegfallgrund`.** Der Satz verbindet nichts: `bestellbar` ohne Prüfung ist
   `nein`, und `widerrufGeboten musterLage` ist `nein`, gleich ob die Prüfung vorliegt, denn `Widerrufslage` hat dafür kein Feld.
   Er ist Schlüsselsatz der Modultabelle, und der Doc-Kommentar („bleibt bestellt, auch wenn die Prüfung … gefehlt hätte“) sagt
   mehr als der Beweis; lit d (wichtiger Grund) bleibt möglich. **Behebung:** Satz als Beispiel führen, in der Modultabelle
   `tirbsfg_widerruf_gruende` nennen, die Lesart nur unter „Annahmen“ halten.

### Klasse 4

5. **`TirBSFG/Ausbildung.lean`, Annahme 3.** „für die anderen Lehrgänge ist das nicht gelesen“ trifft nicht zu: § 17 Abs 1
   (Schluchtenführer) und § 24i Abs 1 (Sportkletterlehrer) der Verordnung erklären „§ 1 Abs. 2, 3 und 4“ für sinngemäß anwendbar,
   also berechtigt auch dort erst die bestandene Eignungsprüfung. Das Ergebnis `offen` ist schwächer als nötig, nicht falsch.
6. **`TirBSFG/Befugnis.lean`, „Nicht modelliert“.** „§§ 12, 20, 27, 28, 34, 36a, 36b: Zeugnisse, Aufgaben und Organe …“: Die
   Gesamtfassung hat keinen § 12, und § 20 ist der Umfang der Befugnis der Schluchtenführer (laut `Befugnisse.lean` nicht
   modelliert), passt also weder zur Beschreibung noch zum folgenden „Umfang der Befugnisse … stehen in …“.
7. **Befunde, die nur die Definition wiedergeben** (`attest_nur_bergwander_entbehrlich`, `nachsicht_hilft_nur_dem_anwaerter`,
   `parteistellung_organ_nicht_bei_litd`): in den Doc-Kommentaren als ausgewiesen kennzeichnen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 Parteistellung bei lit d | `Parteien.organ` ist eine Wertung, bei lit d `offen` (§ 8 AVG nicht geprüft); Satz heißt `parteistellung_organ_bei_litd_offen`, Befund und Modultabelle angepasst. |
| 2 Praktikum ohne unmittelbare Aufsicht | Berg- und Schiführer: ohne Aufsicht jetzt `offen`; Annahme 4 ergänzt. |
| 3 Name zur Enthebung der Rechnungsprüfer | Umbenannt in `enthebung_rechnungspruefer_offen`, Befund sagt „bleibt offen“. |
| 4 `pruefung_kein_wegfallgrund` | Doc-Kommentar abgeschwächt, nicht mehr in der Modultabelle. |
| 5 Annahme 3 | §§ 17 Abs 1 und 24i Abs 1 der Verordnung genannt. |
| 6 „Nicht modelliert“ in `Befugnis` | § 12 gestrichen, § 20 als Umfang der Befugnis geführt. |
| 7 Sätze, die nur Definitionen entfalten | Als ausgewiesen gekennzeichnet, aus den Modultabellen genommen. |

Die Änderungen wurden gebaut, aber nicht noch einmal unabhängig geprüft.
