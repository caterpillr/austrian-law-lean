# Review: Familien, Jugend (Rest) – WrTBG, Bgld. JFG 2007, Vlbg. FFG, Fragen (30. 12. 2026)

Nur gelesen (Gesamtfassungen mit Stand 29. 12. 2026), nichts gebaut. Kein `sorry`; die Wörter in „…“ stehen so im Gesetz.

## AustrianLawLean/WrTBG/Gesetz.lean

- **Klasse 1, `einordnungKern` (`verwandt`):** § 1 Abs 1 Z 1: „von anderen als bis zum dritten Grad Verwandten oder Verschwägerten oder in einer eingetragenen Partnerschaft lebenden Person, von Wahleltern oder anderen mit der Pflege und Erziehung betrauten Personen“. Eingabe und Docstring kennen nur Verwandte. Verschwägerte, Partner, Wahl- und Pflegeeltern ergeben `tagesbetreuung`. Alle Gruppen in die Eingabe nehmen.
- **Klasse 1, `einordnungKern` (`pflichtschule`):** § 1 Abs 1 Z 4: „…oder die Betreuung im Auftrag der Stadt Wien an öffentlichen Pflichtschulen erfolgt“. Das ist eine Rückausnahme: Diese Betreuung ist erfasst, das Modell gibt `keineTagesbetreuung`. Schülerheime (Z 4) und Übungshorte (Z 3) fehlen im Docstring und als Eingabe.
- **Klasse 1, `anzeigepflicht`:** § 4 Abs 1: „Jede die Dauer von zwei Monaten überschreitende … Beendigung“. `beginn` ist nicht definiert, `ende` ist laut Docstring der letzte Tag. Ist `beginn` der erste Tag ohne Betreuung, dauert 1. 3. bis einschließlich 1. 5. schon mehr als zwei Monate (zwei Monate enden mit 30. 4.); das Modell sagt `false`. Entweder `ende` als ersten Tag nach der Beendigung führen oder die Grenze um einen Tag ändern.
- **Klasse 2, `anzeigepflichtAm`:** § 4 Abs 1 verlangt auch die Anzeige „jede[r] sonstige[n] Veränderung“ gegenüber dem bewilligten Zustand und jedes Insolvenzeröffnungsverfahrens. Das Modell gibt für eine kurze Unterbrechung `.nein`, obwohl eine dieser Pflichten greifen kann; unter „Nicht modelliert“ stehen sie nicht. Ergebnis enger benennen.
- **Klasse 2, `bewilligung`, `wrTBG_insolvenz_nein`:** § 3 Abs 3 gilt nur „bei einer Rechtsträgerin oder einem Rechtsträger einer Kindergruppe“. Die Funktion hat keine solche Eingabe; für eine Tagesmutter mit Insolvenzverfahren käme `.nein`. Der Satz („schließt sie aus“) nennt die Einschränkung nicht.
- **Klasse 2, `sprachstandFrist`:** § 1a Abs 3: „bis spätestens 31. Oktober“. Für 2026 ist das ein Samstag; das Modell liefert fest `.bis ⟨2026,10,31⟩`, die Frage nennt die Verschiebung dagegen offen. Laut AGENTS.md wäre das Ende über `Grundlagen/Fristende` bzw. als offene Spanne zu führen. Unausgewiesen ist auch die Lesart, dass das „Alter von 4 Jahren“ am Eintrittstag zählt.
- **Klasse 2, `hoechststrafeCent`:** § 8 Abs 1 gilt in der Fassung ab 22. 10. 2024; frühere Fassungen (ab 2022, 2019, 2018 und älter) sind nicht verglichen. Trotzdem gibt die Funktion für jede Tat ab 1. 1. 2002 `some 210000`; § 12 Abs 2 belegt nur den Stand 2002. Als Annahme ausweisen oder `none` liefern.
- **Klasse 3, Kopf „Geltungsbeginn“:** „für § 3 und § 1a ab 10. 12. 2022“ frühere Fassungen ist falsch: Am 10. 12. 2022 beginnt die modellierte Fassung; frühere gibt es ab 23. 10. 2010 (§ 3) bzw. mindestens ab 5. 3. 2016 (§ 1a).
- **Klasse 3, Docstrings:** (a) Der Docstring zu § 7a Abs 9 steht an `jahrSiebtesLebensjahrVortag` statt an `inklusionsdatenAufbewahrungBis` und nennt den Adressaten (Magistrat) nicht. (b) `bewilligung` sagt „wird als hinreichend gelesen“, rechnet die Voraussetzungen aber auch als notwendig. (c) `.offen` heißt laut Typ „Wertung offen“ bzw. „Eintritt nach der Frist“, steht aber auch für ungeprüfte Fassungen. (d) § 11 Abs 1 (alte Pflegebewilligungen gelten als Bewilligungen) ist nicht abgelaufen und fehlt bei „Nicht modelliert“.

## AustrianLawLean/BgldJFG/Gesetz.lean

- **Klasse 2, `altersgrenze`, Befunde:** § 2 Abs 1 Z 1 „bis zum 30. Lebensjahr“. Der Befund sagt, wer das 30. Lebensjahr „vollendet haben darf“, werde bis zum 31. Geburtstag gefördert. Vollendet wird das 30. Lebensjahr aber schon am 30. Geburtstag (bzw. am Vortag). Gemeint ist wohl die Lesart „bis einschließlich Alter 30“. Auch trennen sich die Lesarten nicht nur „am Tag des 30. Geburtstags“, sondern das ganze Jahr bis zum 31. Lesarten neu fassen.
- **Klasse 2, `beschluss`:** § 5 Abs 9: Beschlussfähigkeit und einfache Mehrheit gehören zusammen. `beschluss` kennt die Anwesenheit nicht; `beschluss 0 0 true = angenommen`, und ein nicht beschlussfähiger Beirat kann „annehmen“. Die Annahme der Beschlussfähigkeit nennen oder prüfen.
- **Klasse 3, Kopf:** „Die Regel gilt für Menschen jeden Alters, nicht nur für die Förderungen vor 2023“ ist unverständlich. § 2 Abs 1 Z 5 und 6 enthalten eigene Voraussetzungen; sie sind nicht bloß „den Richtlinien überlassen“.

## AustrianLawLean/VbgFFG/Gesetz.lean

- **Klasse 2, Kopf „Nicht modelliert“:** § 4 Abs 1: „Die Landesregierung hat Familienzuschüsse zu gewähren.“ Der Kopf nennt nur „können“ (Abs 2) und verschweigt die Pflicht aus Abs 1.
- **Klasse 2, Befunde (Familienbegriff):** § 2 Abs 1 lit b: „ein Elternteil“. Der Hinweis, die Lebensgemeinschaft ohne Trauschein stehe nicht im Gesetz, legt nahe, sie sei keine Familie. Lebt dort ein unversorgtes Kind eines Partners, ist lit b erfüllt. Das dazusagen.
- **Klasse 3, Kopf und `vorrangFrei`:** „Die Funktionen sind ohne Stichtag gefasst“ ist falsch (`familieAm`, `abgabenbefreiungAm`). § 3 Abs 5 sagt „Leistungen für gleichartige Zwecke“, nicht „gleichartige Leistungen“; die Eingabe sollte auf den Zweck abstellen.

## AustrianLawLean/Fragen/FamilieJugendRest.lean

- **Klasse 1, `frage_fjr_wien_inklusion_daten`:** § 7a Abs 9: „Der Magistrat ist ermächtigt, … folgende Daten … zu verarbeiten … Diese Daten sind bis zum 31. Dezember jenes Jahres … aufzubewahren“. Die Antwort „Ja“ auf „Muss eine Wiener Kindergruppe … aufbewahren“ ist falsch: Die Frist trifft die Daten beim Magistrat. Die Frage auf den Magistrat umstellen.
- **Klasse 2, `frage_fjr_bgld_jfg_neunundzwanzig`:** „förderfähig … Ja“. § 3 Abs 2 verlangt zusätzlich persönliche und sachliche Förderungswürdigkeit, Abs 3 gibt keinen Anspruch. Belegt ist nur die Altersvoraussetzung.
- **Klasse 3, `frage_fjr_bgld_jfg_dreissig`, `frage_fjr_bgld_jfg_beirat`:** (a) Gefragt ist „mit 30 Jahren“, die Begründung spricht nur vom „Tag des 30. Geburtstags“. (b) „Reichen … für einen Beschluss? Ja“ belegt nur die Beschlussfähigkeit; dazu braucht es die einfache Mehrheit.

Ergebnis: 4 Befunde der Klasse 1, 9 der Klasse 2, 5 der Klasse 3.

## Erledigung

| Befund | Erledigung |
|---|---|
| WrTBG Z 1: Verschwägerte, Partner, Wahl- und Pflegeeltern (Klasse 1) | Eingabe `ausgenommenePerson` mit allen Fällen von Z 1 im Docstring; `einordnungKern`, `einordnung` angepasst. |
| WrTBG Z 4: Rückausnahme Auftrag der Stadt Wien, Schülerheime, Übungshorte (Klasse 1) | Eingaben `schulisch` und `imAuftragWien`; Bedingung `schulisch && !imAuftragWien`. |
| WrTBG `anzeigepflicht`, Grenze 1. 5. (Klasse 1) | Zählung beider Tage: `le (plusMonate beginn 2) ende`; Beispiele 30. 4. nein, 1. 5. ja. Die Lesart steht im Docstring. |
| Frage Inklusion, Adressat Magistrat (Klasse 1) | Frage auf den Magistrat umgestellt; Docstring des § 7a Abs 9 als Pflicht des Magistrats. |
| `sprachstandFrist` fester Tag 31. 10. 2026, Samstag (Klasse 2) | Nicht geändert: Der Tag selbst steht im Wortlaut; die Verschiebung steht in Frage und Prüfblatt als offen. Die Lesart des Alters am Eintrittstag ist im Docstring nicht gesondert genannt (offen). |
| `hoechststrafeCent`, Fassungsgrenzen (Klasse 2) | Docstring nennt die Lesart: Betrag im heute geltenden Wortlaut, Zwischenfassungen nicht verglichen. |
| `anzeigepflichtAm` nur Beendigung (Klasse 2) | Header „Nicht modelliert“ nennt Veränderungen und Insolvenzverfahren (Satz 2). |
| `bewilligung`, Insolvenz nur bei Kindergruppe (Klasse 2) | Docstring und Satz nennen die Einschränkung; Tagesmütter: Eingabe `false`. |
| Bgld Befund „am Tag des 30. Geburtstags“ (Klasse 2) | Befund korrigiert: Die Lesarten trennen sich während des ganzen Jahres nach dem 30. Geburtstag. |
| `beschluss` ohne Beschlussfähigkeit (Klasse 2) | Docstring: die Beschlussfähigkeit ist vorher nach `beschlussfaehig` zu prüfen. |
| Bgld Z 5/6 „nur Richtlinien“ (Klasse 3) | Header korrigiert. |
| Vlbg § 4 Abs 1 Pflicht (Klasse 2) | Header nennt Abs 1 als Pflicht. |
| Vlbg Lebensgemeinschaft (Klasse 2) | Befund: offen; lit b bleibt davon unberührt. |
| Vlbg „ohne Stichtag“ falsch (Klasse 3) | Geltungsbeginn korrigiert (`familieAm`, `abgabenbefreiungAm`). |
| Vlbg „Leistungen für gleichartige Zwecke“ (Klasse 3) | Docstring nach dem Wortlaut. |
| Fragen Bgld 29 (Klasse 2) | Antwort nennt § 3 Abs 2 und Abs 3. |
| Fragen Bgld Beirat (Klasse 3) | Frage auf die Beschlussfähigkeit beschränkt; Antwort nennt die einfache Mehrheit. |
| Fragen Bgld 30 (Klasse 3) | Frage auf den Tag des 30. Geburtstags. |
