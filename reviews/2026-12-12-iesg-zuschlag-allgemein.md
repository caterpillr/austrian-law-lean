# Semantisches Review vom 12. Dezember 2026: IESG-Zuschlag, allgemeine Sätze zu Rundung, Deckel, Wechsel 2027 und Gegenlesart

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/IESG/Zuschlag.lean`: die neuen Befunde-Punkte im Kopf (Zeilen 63–73) und die neuen Sätze `zuschlag_abrundung`, `zuschlag_null_gdw`,
  `erster_cent`, `zuschlag2026_hoechstens`, `zuschlag2026_hoechstens_erreicht`, `zuschlag2027_hoechstens`, `zuschlag_laufend_monoton`, `wechsel_2027`,
  `wechsel_2027_beispiel`, `vomAnteil_klein`, `neu_pflichtig` samt Beispiel (Zeilen 192–292).
* `AustrianLawLean/Fragen/Sozialbeitraege.lean`: `frage_iesg_deckel`, `frage_iesg_verdoppelung`.
* Die Zeile des Moduls in `site/module.md` (alle neu genannten Namen existieren und sind die Hauptsätze; Beispielsätze fehlen dort zu Recht).

## Prüfumfang

* Lean: `lake build AustrianLawLean.IESG.Zuschlag --wfail` grün. Die Fragen-Datei habe ich nicht gebaut (Auftrag); ihre `decide`-Werte sind von Hand nachgerechnet.
* RIS (2 Abrufe über das Gate): § 1 IESG (`NOR40240764`, Abs 6 Z 1 bis 3: öffentliche und immune Dienstgeber, Gesellschafter mit beherrschendem
  Einfluss, Personen nach § 66a AlVG; ein Geschäftsführer ohne beherrschenden Einfluss fällt also nicht darunter) und § 2 AMPFG (`NOR40257466`, Abs 2:
  „Von Sonderzahlungen (§ 49 Abs. 2 ASVG) sind Sonderbeiträge … zu entrichten“; keine Altersausnahme im § 2).
* Mitgelesen: `AMPFG.Arbeitslosenversicherung.bgl`, `beitrag`, `anteilDg`, `satzHaelfte`, `ASVG.Beitragsgrundlage.beitragsgrundlage`,
  `beitragsgrundlage_monoton`, `hbgTag2026`, `hbg2027Euro`, `hbg2027_mindestens_236`; `AlVG/Arbeitslosengeld.lean` (Zitat § 1 Abs 2 lit d AlVG).
* Handrechnung:
  * `zuschlag`: Satz in Tausendstel Prozent, 0,1 vH = 100, Anteil 100/100 000 = 0,001. Richtig.
  * `erster_cent`: 999 · 100 = 99 900 < 100 000 (0), 1 000 · 100 = 100 000 (1); 540 · 185 = 99 900 (0), 541 · 185 = 100 085 (1). Beide Seiten der Grenze stimmen.
  * `zuschlag2026_hoechstens(_erreicht)`: 23 100 · 30 = 693 000 Cent; · 100 / 100 000 = 693. 692 999 → 692,999 → 692; 693 000 → 693; 2 000 000 → min → 693. Richtig.
  * `wechsel_2027`: Ohne Rundung ist 1,85 x ≤ 2 x; mit Abrunden ⌊1,85 y⌋ ≤ 2⌊y⌋ + 1 (y = bgl/1000). `wechsel_2027_beispiel`: 600 · 100 = 60 000 (0),
    600 · 185 = 111 000 (1) = 2 · 0 + 1, die Schranke wird erreicht. 300 000 → 300 und 555, 555 < 600. Ich habe zusätzlich geprüft, dass die Schranke
    auch bei kaufmännischem Runden hielte (y ∈ [0; 0,5): 0 gegen ≤ 1; [0,5; 1,5): 1 gegen ≤ 3; [1,5; 2,5): 2 gegen ≤ 5; ab y ≥ 3,33 gilt 1,85 y + 0,5 ≤ 2 y);
    der Satz ist also nicht bloß ein Erzeugnis von Annahme 2.
  * `vomAnteil_klein`: Anteil = ⌊bgl · 295 / 10 000⌋ ≤ 0,0295 bgl < bgl/10; daraus 10 ⌊A · s / 10⁵⌋ ≤ ⌊10 A s / 10⁵⌋ ≤ ⌊bgl s / 10⁵⌋. Richtig; die Schranke ist bewusst grob
    (dieselbe Rechnung trägt auch den Faktor 33).
  * `neu_pflichtig`: Wahrheitstafel der acht Fälle nachgezählt; genau (false, false, true) erfüllt beide Seiten.
  * `frage_iesg_deckel`: 2 000 000 → 693 000 → 693. Richtig.

## Gesamturteil

Kein Satz beweist die Gegenrichtung seines Docstrings. Alle Ungleichungen lesen sich wörtlich wie beschrieben (`zuschlag_abrundung`: „nie über dem genauen Wert,
weniger als einen Cent darunter“ = `100000 * z ≤ bgl * satz < 100000 * (z + 1)`; `wechsel_2027`: „sinkt nicht“ = `z2026 ≤ z2027`, „höchstens Doppeltes plus ein Cent“
= `z2027 ≤ 2 * z2026 + 1`; `vomAnteil_klein`: „höchstens ein Zehntel“ = `10 * v ≤ z`). Die als erreicht bezeichneten Schranken (6,93 Euro; Doppeltes plus ein Cent) werden in
den Beispielen wirklich erreicht, die Grenzen in `erster_cent` sind beidseitig abgesichert. Die Funde betreffen den Geltungsbereich von Prosa und Fragen:
Zwei Aussagen reichen über das hinaus, was die Sätze zeigen (Sonderzahlungen, steigende Höchstbeitragsgrundlage), eine über den Gegenstand des Satzes (2026).

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 4.**

## Klasse 3: Überzogene Behauptungen

**1. „Nie auf mehr als das Doppelte plus einen Cent“ gilt nur bei gleicher Beitragsgrundlage, nicht für jeden Dienstnehmer mit gleichem Entgelt**
(`AustrianLawLean/Fragen/Sozialbeitraege.lean`, `frage_iesg_verdoppelung`, Zeilen 84–91; Quelle `wechsel_2027`; Kopf von `IESG/Zuschlag.lean`, Zeilen 67–68)

* *Behauptung (Frage):* „Verdoppelt sich 2027 der IESG-Zuschlag für jeden Dienstnehmer, für den ich ihn 2026 gezahlt habe? … er steigt auf das 1,85fache, nie auf mehr
  als das Doppelte plus einen Cent“.
* *Tatsächlich bewiesen:* `wechsel_2027` vergleicht `zuschlag bgl satz2026` mit `zuschlag bgl satz2027` bei **derselben** Beitragsgrundlage; der Fragen-Satz selbst rechnet
  nur 3 000 Euro nach. Für einen Dienstnehmer über der Höchstbeitragsgrundlage 2026 steigt 2027 aber auch die Beitragsgrundlage, weil die Höchstbeitragsgrundlage steigt
  (`hbg2027Euro az`, nach `hbg2027_mindestens_236` mindestens 236 Euro je Tag).
* *Gegenbeispiel (im Modell, nachgerechnet):* Laufendes Entgelt 20 000 Euro, Aufwertungszahl 2027 wie 2026 1,073 (vgl. `hbgFolgejahrEuro 215 1073 = 231`):
  `hbg2027Euro 1073 = 253`, `zuschlag2027 25300 false false 2000000 = 759000 · 185 / 100000 = 1404`, gegen `2 * 693 + 1 = 1387`. Der Zuschlag steigt auf das 2,03fache.
  Die Grenze liegt bei einer Aufwertungszahl von 1,063 (`hbg2027Euro 1063 = 251` ergibt 1 393 Cent; `hbg2027Euro 1062 = 250` ergibt 1 387). Da die Aufwertungszahl 2027 im Modell
  Parameter ist, ist die Antwort für Spitzenverdiener nicht bewiesen und bei jeder Aufwertungszahl ab 1,063 falsch.
* *Vorschlag:* In der Frage „bei gleicher Beitragsgrundlage (bis zur Höchstbeitragsgrundlage 2026)“ ergänzen und den Fall über der Höchstbeitragsgrundlage ausdrücklich
  ausnehmen; im Kopf (Zeile 67) „für keine Beitragsgrundlage“ zu „bei gleicher Beitragsgrundlage“ schärfen. Optional einen Satz
  `∀ az, 1063 ≤ az → 2 * zuschlag2026 false false false 2000000 + 1 < zuschlag2027 (hbg2027Euro az * 100) false false 2000000` (oder ein `decide`-Beispiel mit 1 073) als
  Gegenstück.

**2. „Der Zuschlag eines Monats beträgt 2026 nie mehr als 6,93 Euro“ übergeht die Sonderzahlungen**
(Kopf von `IESG/Zuschlag.lean`, Zeilen 66–67; `frage_iesg_deckel`, Zeilen 75–81 der Fragen-Datei)

* *Behauptung:* Kopf: „Der Zuschlag eines Monats beträgt 2026 nie mehr als 6,93 Euro“. Frage: „Muss der Arbeitgeber dafür 2026 mehr als 7 Euro im Monat an IESG-Zuschlag
  zahlen? Nein, höchstens 6,93 Euro“.
* *Tatsächlich bewiesen:* `zuschlag2026_hoechstens` gilt „für jedes laufende Entgelt“ (so auch sein Docstring, korrekt). Nach § 2 Abs 2 AMPFG sind „Von Sonderzahlungen
  (§ 49 Abs. 2 ASVG) … Sonderbeiträge“ zu entrichten, bis zur Höchstbeitragsgrundlage nach § 54 Abs 1 ASVG; das Modul führt „Der Zuschlag auf Sonderzahlungen“ selbst unter
  „Nicht modelliert“. In einem Monat mit Sonderzahlung (bei der Geschäftsführerin der Frage mit 20 000 Euro Sonderzahlung, gedeckelt auf 13 860 Euro im Jahr) käme nach
  derselben Lesart ein weiterer Zuschlag von bis zu 13,86 Euro dazu. Kopfzeile und Antwort sind deshalb nur für das laufende Entgelt belegt.
* *Vorschlag:* Im Kopf „Der Zuschlag eines Monats auf das laufende Entgelt …“ schreiben; in der Frage „im Monat (ohne Sonderzahlungen, die das Modell nicht rechnet)“
  ergänzen, oder die Frage auf einen Monat ohne Sonderzahlung stellen.

**3. `zuschlag_laufend_monoton` behauptet „in keinem Jahr“, beweist aber nur die Rechnung ab 2027**
(`AustrianLawLean/IESG/Zuschlag.lean`, Zeilen 241–249; Kopf Zeilen 68–69)

* *Behauptung:* „Mehr laufendes Entgelt führt in keinem Jahr zu einem niedrigeren Zuschlag“.
* *Tatsächlich bewiesen:* Der Satz handelt nur von `zuschlag2027` (beliebiges `hbgTag`, aber stets `satz2027` und `frei2027`). `zuschlag2026` ist eine eigene Funktion
  (Satz 0,1 vH, Ausnahme ab 63); für sie gibt es keinen Monotoniesatz. Die Aussage stimmt (aus `zuschlag_monoton` und `beitragsgrundlage_monoton`), ist aber für 2026 nicht
  mitbewiesen. „In keinem Jahr“ trifft zudem nur zu, solange der Satz 0,185 vH bleibt (der Minister kann ihn nach § 12 Abs 3 Satz 2 ändern).
* *Vorschlag:* Ein zweites Konjunkt `zuschlag2026 a l p x ≤ zuschlag2026 a l p y` aufnehmen (gleicher Beweis mit `hbgTag2026`), oder den Docstring auf „ab 2027 (bei jeder
  Höchstbeitragsgrundlage)“ beschränken.

## Klasse 4: Kleinere Unschärfen

**4. Die Cent-Schwellen in `erster_cent` haben keinen Anwendungsfall; der Kopf sagt das nicht**
(Kopf Zeilen 63–65, `zuschlag_null_gdw`, `erster_cent`)

* Beitragsgrundlagen von 9,99 Euro (2026) oder 5,40 Euro (2027) im Monat liegen weit unter der Geringfügigkeitsgrenze; nach § 1 Abs 2 lit d AlVG (zitiert in
  `AlVG/Arbeitslosengeld.lean`) sind geringfügig Beschäftigte von der Arbeitslosenversicherungspflicht ausgenommen, eine Beitragsgrundlage des Arbeitslosenversicherungsbeitrags,
  auf die Annahme 3 den Satz bezieht, gibt es dann nicht. Die Sätze sind formal richtig und als Annahme 2 gekennzeichnet; der Satz „Ein Zuschlag unter einem Cent fällt ganz
  weg“ beschreibt aber nur die Rundungsannahme, keinen Fall des Gesetzes. Dass `zuschlag2026` die Geringfügigkeit nicht prüft (z. B. 500 Euro ergeben 0,50 Euro), steht bisher
  weder unter „Annahmen“ noch unter „Nicht modelliert“ (vorbestehend, aber die neuen Befunde lehnen sich daran an).
* *Vorschlag:* Im Kopf ergänzen: „(reine Folge der Rundungsannahme; solche Beitragsgrundlagen liegen unter der Geringfügigkeitsgrenze, die das Modell nicht prüft)“ und
  die Geringfügigkeit unter „Nicht modelliert“ aufnehmen. Ebenso ist „bis zu 9,99 Euro“ für alle kleineren Beträge nur über `zuschlag_null_gdw` bzw. `zuschlag_monoton`
  gezeigt, nicht in `erster_cent` selbst; der Kopf nennt beide, das genügt.

**5. „Er steigt auf das 1,85fache“ ist wegen der Rundung nicht genau**
(`frage_iesg_verdoppelung`; Kopf Zeile 49 ist vorbestehend und spricht vom Satz)

* Für den Betrag gilt das 1,85fache nur ungefähr (600 Cent Beitragsgrundlage: 0 auf 1 Cent, `wechsel_2027_beispiel`). Die Antwort nennt die Rundung erst beim „plus einen Cent“.
  *Vorschlag:* „der Satz steigt auf das 1,85fache, der Betrag bis auf Rundung ebenso“. Die Beträge 3,00 und 5,55 Euro hängen außerdem an der Lesart der Bezugsgröße
  (Annahme 3: nach der Gegenlesart 0,08 und 0,16 Euro); die Frage nennt nur Annahme 2. Das Verhältnis „höchstens Doppeltes plus ein Cent“ gilt nach derselben Rechnung auch
  in der Gegenlesart (Anteil statt Beitragsgrundlage eingesetzt), nur die Beträge nicht.

**6. Kopf-Bullet „Obergrenze und Wechsel“ nennt Annahme 2 nicht**
(Kopf Zeilen 66–68)

* Das „plus einen Cent“ ist eine Folge des Abrundens je Monat und Person (ohne Rundung wäre es das Doppelte). Der Docstring von `wechsel_2027` nennt Annahme 2, der Kopf-Bullet
  nicht (AGENTS.md 3.2, „Befunde klar abgrenzen“). Der obere Teil („nie mehr als 6,93 Euro“) gilt auch in der Gegenlesart (`vomAnteil_klein`), die Erreichbarkeit nur in der Lesart
  des Modells; auch das könnte der Bullet in einem Halbsatz sagen.

**7. `neu_pflichtig`: „Personen ab dem vollendeten 63. Lebensjahr“ ohne „ab dem folgenden Kalendermonat“**
(Kopf Zeilen 72–73, Docstring Zeilen 279–281)

* Die Eingabe `ab63` steht nach dem Docstring von `frei2026` für Personen, die das 63. Lebensjahr vollendet haben, **ab dem folgenden Kalendermonat** (§ 12 Abs 2 Satz 3 IESG
  in der Fassung bis 31. 12. 2026). Im Monat des 63. Geburtstags zahlte der Dienstgeber auch 2026 schon; neu pflichtig ist also, wer ab dem Folgemonat befreit gewesen wäre.
  *Vorschlag:* „ab dem auf die Vollendung des 63. Lebensjahres folgenden Kalendermonat“ in Kopf und Docstring.

## Nicht beanstandet

* `vomAnteil_klein`: „höchstens ein Zehntel“ ist richtig und nicht als scharf bezeichnet; „weichen nicht nur im Beispiel ab“ folgt für jede Beitragsgrundlage mit Zuschlag ab
  einem Cent (10 v ≤ z und z ≥ 1 ergeben v < z); bei Beträgen unter 10 Euro sind beide 0, das behauptet der Docstring auch nicht anders.
* `zuschlag2027_hoechstens`: Schranke mit Parameter `hbgTag`, nicht als erreicht behauptet; richtig.
* `frage_iesg_deckel`: Die Personengruppe ist sauber abgegrenzt; nach § 1 Abs 6 Z 2 IESG wären nur Gesellschafter mit beherrschendem Einfluss ausgenommen, die Frage schließt
  § 1 Abs 6 ausdrücklich aus und nennt die Lesart der Bezugsgröße.
* `site/module.md`: alle neuen Namen existieren und tragen die beschriebene Aussage.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3, `frage_iesg_verdoppelung`, Kopf) | Frage, Kopf und Docstring von `wechsel_2027` auf gleiche Beitragsgrundlage unter der Höchstbeitragsgrundlage 2026 eingeschränkt; Hinweis, dass darüber auch die Beitragsgrundlage steigt. |
| 2 (Klasse 3, `frage_iesg_deckel`, Kopf) | „laufendes Entgelt“, Sonderzahlungen nicht modelliert, in Kopf und Frage genannt. |
| 3 (Klasse 3, `zuschlag_laufend_monoton`) | Docstring auf „ab 2027“ präzisiert, `zuschlag2026_laufend_monoton` ergänzt und bewiesen. |
| 4 | Hinweis auf Geringfügigkeit (§ 1 Abs 2 lit d AlVG) im Kopf ergänzt. |
| 5 | Frage nennt Lesart zur Bezugsgröße und Annahme 2. |
| 6 | Kopf nennt Annahme 2 für das „plus ein Cent“. |
| 7 | `neu_pflichtig` und Kopf nennen „Monat nach dem vollendeten 63. Lebensjahr“. |
