# Semantisches Review vom 25. Dezember 2026: Kinder- und Jugendhilfe Steiermark und Tirol (zweite Durchsicht vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Prüfumfang

`AustrianLawLean/StKJHG/Pflege.lean`, `Auskunft.lean`, `Strafen.lean`, `AustrianLawLean/TKJHG/Pflege.lean`, `Auskunft.lean`,
`Einrichtungen.lean`, `Strafen.lean`, `AustrianLawLean/Fragen/PflegeverhaeltnisseStmkTirol.lean`.

* Zuerst Normtexte, Fragen und Signaturen gelesen und eigene Antworten notiert, dann mit den Definitionen verglichen, danach erst das
  frühere Review gelesen.
* Fünf Gegenbeispiele (2.1, 2.2, 3.3, 3.4, 4.3) mit `lake env lean` ausgewertet. Kein voller Bau, kein Gate.
* Nachgelesen: TKJHG § 23 und §§ 37 bis 44, StKJHG §§ 13 bis 18, 45 bis 47, 51 und 51a. An der Einstufung „keine Wirkung“ der Bereiche
  §§ 37 bis 44, 13 bis 18 und 45 bis 47 ist nichts zu ändern.
* Rechtsprechung: LVwG, Suchwort „Pflegebewilligung“: 6 Treffer (Wien, Niederösterreich, Kärnten), keiner zu Tirol oder zur Steiermark;
  `StKJHG §36` (VwGH) und `StKJHG §12` (Justiz): 0 Treffer.

**Funde: Klasse 1: keine, Klasse 2: 2, Klasse 3: 7, Klasse 4: 6.** Die geprüften Grenztage (10., 14. und 18. Geburtstag, Dreitagesfrist
außerhalb 2020, vier Wochen zurück, zwei Jahre, 10, 30 und 50 Jahre) und die Strafrahmen stimmen.

## Klasse 2: Widerspruch zum Text

**2.1 Qualifizierungspflicht auch bei privater Pflege**
`StKJHG/Pflege.lean`, `qualifizierungPflicht`. § 33 steht unter „Pflegeverhältnisse im Rahmen der vollen Erziehung“; für private
Pflegeverhältnisse verweist § 35 Abs 3 nur auf die Eignung nach § 33 Abs 2, nicht auf Abs 3. Die Funktion fragt nicht nach der vollen
Erziehung: `qualifizierungPflicht ⟨2026,1,1⟩ true false false .nein = .ja` auch für die private Pflegeperson.
Vorschlag: Eingabe `volleErziehung`, ohne sie `.offen` oder eigener Ausgang „nicht geregelt“; Docstring anpassen.

**2.2 Rechtzeitiger Antrag im Frühjahr 2020 wird `offen`**
`StKJHG/Pflege.lean`, `antragRechtzeitig`. Aufnahme 1. 4. 2020, Antrag 3. 4. 2020: innerhalb der drei Tage, also in jeder Lesart
rechtzeitig (eine Unterbrechung verlängert nur). Ergebnis ist `.offen`; das Fristenfenster wird vor der Rechtzeitigkeit geprüft.
Vorschlag: zuerst `rechtzeitigAvgOderArt5 … = .ja` ausgeben, erst danach das Fenster; Beispiel dazu.

## Klasse 3: Unvollständig oder weiter als der Beleg

**3.1 Adoptierte Sechzehnjährige: § 12 StKJHG fehlt**
`Fragen/PflegeverhaeltnisseStmkTirol.lean`, `frage_stmk_leibliche_eltern`; `StKJHG/Auskunft.lean`, `auskunftLeiblicheEltern`.
Neben § 36 Abs 6 gibt § 12 Abs 1 und 2 Kindern und Jugendlichen Auskunft über alle dem Träger bekannten Tatsachen ihres Privat- und
Familienlebens, ohne „besonders wichtige Gründe“, aber nur soweit zumutbar und ohne überwiegende Interessen anderer. § 10 Abs 4 nennt
beide Rechte nebeneinander. Die Antwort lässt die Person glauben, es komme nur auf wichtige Gründe an.
Vorschlag: § 12 in Antwort und Satz aufnehmen (Konjunktion mit `auskunftKind`); dass das Verhältnis der beiden Rechte nicht geregelt ist,
dazusagen.

**3.2 „Tatsachen ihres Privat- und Familienlebens“ wird nicht gefragt**
`StKJHG/Auskunft.lean`, `auskunftKind`, `auskunftEltern`; `TKJHG/Auskunft.lean`, `auskunftEltern`, `akteneinsicht`.
§ 12 Abs 1 und 4 StKJHG und § 14 Abs 2 und 3 TKJHG beschränken das Recht auf diese (dem Träger bekannten) Tatsachen. Ein `.ja` gilt im
Modell für jede Information, etwa über fremde Verhältnisse, wenn keine Interessen gefährdet sind.
Vorschlag: Eingabe (etwa `eigenesPrivatUndFamilienleben : Wertung`) oder die Annahme im Docstring und in den Antworten nennen.

**3.3 Ausnahmen für besondere Pflegeformen nur bei den Pauschalen**
`StKJHG/Pflege.lean`, `pflegekindergeld`, `zusatzbeitrag`. § 34 Abs 3 Z 3 erlaubt der Verordnung „Ausnahmen von einzelnen Leistungen“,
also auch beim Pflegekindergeld und beim Zusatzbeitrag. `pauschalen` berücksichtigt das, die beiden anderen antworten mit `.ja`.
Vorschlag: Eingabe `besondereForm`, dann `.offen`.

**3.4 Alte Dokumentationen ohne Übergangsfrage**
`StKJHG/Auskunft.lean`, `aufzubewahren`: Endete die Leistung am 1. 1. 2005 (Jugendwohlfahrtsgesetz 1991, vor dem 31. 12. 2013), ist die
Antwort `.ja`. § 10 Abs 6 und § 50 sagen dazu nichts. Ebenso in `TKJHG/Auskunft.lean`, `aufzubewahren`, für Leistungen nach dem
Jugendwohlfahrtsgesetz 2002.
Vorschlag: Steiermark: `ende` vor dem 31. 12. 2013 gibt `.offen`; Tirol: die Annahme „Leistung nach dem TKJHG“ nennen.

**3.5 Sätze zu Antworten belegen weniger als die Antwort**
`frage_stmk_strafe` wertet nur die Drohung für einen vorgegebenen Tatbestand aus; Pflegekind, nahe Angehörige und Kindeswohl, von denen
die Antwort „Ja, wenn“ abhängt, stehen nicht im Satz. `frage_tirol_versuch` wertet `TKJHG.Strafen.strafe` aus, das keinen Versuch kennt:
Der Satz sagt nichts zum Versuch. In `frage_stmk_bewilligung` sind Übernahme vor Rechtskraft und Dreitagesfrist unbelegt.
Vorschlag: Konjunktionen mit `aufnahmeOhneBewilligung` (Fälle `.nein` und Kindeswohl), `uebernahmeZulaessig`, `antragRechtzeitig`; für den
Versuch eine Eingabe `vollendet : Bool` mit Satz `strafe … true = strafe … false` (§ 48 Abs 2) oder im Docstring sagen, dass nur die
Drohung belegt ist.

**3.6 „Leichte Mängel“ kommen im Satz nicht vor**
`TKJHG/Pflege.lean`, `tkjhg_leichte_maengel_kein_widerrufsgrund`, `## Befunde`, Zeile `-- Modultabelle:`. `WiderrufLage` hat kein Feld für
nicht erheblich gefährdende Mängel; der Satz ist `widerrufPflicht ⟨.nein, false, false⟩ = .nein`, also die ausgerechnete Definition.
Vorschlag: aus Modultabelle und Befund nehmen (stattdessen als Wortlautbeobachtung führen) und den Satz als Entfaltung kennzeichnen, oder
die Mängel als Lage modellieren, sodass der Satz etwas über sie sagt.

**3.7 Entscheidende Annahme fehlt in der Antwort**
`frage_tirol_leerstand`: „Nein“ setzt voraus, dass die leer stehende Wohngruppe „nicht mehr betrieben“ wurde (§ 22 Abs 12); eine
betriebsbereite Einrichtung ohne Bewohner ist damit nicht ohne weiteres gemeint. Die Annahme gehört in die Antwort.
`frage_tirol_kurs`: „Nein“ gilt für die erstmalige Aufnahme (§ 29 Abs 1) und ohne anerkannte gleichwertige Ausbildung (§ 29 Abs 3); beides
nennen.

## Klasse 4: Kleinere Unschärfen

* **4.1** `StKJHG/Pflege.lean`, `## Geltungsbeginn`: § 51a Abs 2 Z 1 setzt zum 31. 1. 2018 nur § 35 **Abs 3** in Kraft. Abs 1, 4, 5 und 6
  wurden damit nicht als neu in Kraft gesetzt; „§ 35 seit 31. 1. 2018“ ist zu weit. Sagen: Dokumentfassung ab diesem Tag, frühere nicht
  gelesen. Entsprechend bei § 48 (§ 51a Abs 3 nennt nur Abs 1 Z 3; `Strafen.lean` erwähnt das nur in der Klammer).
* **4.2** `frage_stmk_strafe`: Auf „Welche Geldstrafe droht?“ antwortet der Text „Ja, wenn“. Mit dem Betrag beginnen und die volle
  Erziehung als Ausschluss nennen.
* **4.3** `TKJHG/Auskunft.lean`, `akteneinsicht`: Erwachsene ohne Erziehungshilfe erhalten `.nein`. § 14 Abs 3 gibt ihnen nichts, schließt
  aber Einsicht aus anderem Grund nicht aus; im Docstring auf „nach § 14 Abs 3“ beschränken.
* **4.4** `frage_tirol_versuch`: nennt nicht, dass die Tat kein Gerichtsdelikt sein darf (§ 22 Abs 1 VStG), obwohl der Satz `.nein`
  voraussetzt.
* **4.5** `TKJHG/Einrichtungen.lean`, `## Befunde`: „knüpft das an keinen Antrag und keinen Bescheid“ ist eine Wortlautbeobachtung; der
  genannte `erloschen` zeigt sie nicht.
* **4.6** `tkjhg_aufbewahrung_nicht_deckungsgleich`, `tkjhg_hoechststrafe`, `stkjhg_hoechststrafe`: Sätze über eine selbst geschriebene
  Tabelle; im Docstring als Entfaltung kennzeichnen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | `qualifizierungPflicht` fragt `volleErziehung`; ohne sie `offen`. Beispiele ergänzt. |
| 2.2 | `antragRechtzeitig` gibt ein rechtzeitiges Ergebnis vor der COVID-19-Prüfung zurück; Beispiel 1. 4. 2020. |
| 3.1 | Frage zu den leiblichen Eltern nennt § 12 und belegt es mit `auskunftKind`. |
| 3.2 | Die Annahme „Tatsache des Privat- und Familienlebens“ bzw. „von § 14 erfasst“ steht in den Docstrings. |
| 3.3 | `pflegekindergeld` und `zusatzbeitrag` fragen `besondereForm` und geben dann `offen`. |
| 3.4 | Stmk: Leistungsende vor dem 31. 12. 2013 ergibt `offen`. Tirol: Annahme im Docstring genannt. |
| 3.5 | Die drei Antworten sind an die Sätze angeglichen (Übernahme und Dreitagesfrist, Kindeswohl und Angehörige belegt; beim Versuch ist die Lesart genannt und dass das Modell Vorsatz nicht prüft). |
| 3.6 | Aus Befunden und Modultabelle genommen, Satz als Entfaltung gekennzeichnet. |
| 3.7 | Annahmen in beiden Antworten genannt. |
| 4.1 | Kopf präzisiert. |
| 4.2 | Frage lautet „Droht mir eine Geldstrafe?“. |
| 4.3, 4.4 | Docstring bzw. Antwort ergänzt. |
| 4.5 | Befund auf den belegten Inhalt gekürzt. |
| 4.6 | Sätze als Entfaltung gekennzeichnet. |

**Nachtrag (letzte Durchsicht vor dem PR, KI-Modell):** § 12 Abs 3 StKJHG beschränkt die Auskunft nach der Volljährigkeit nicht auf das
eigene Privat- und Familienleben; die Annahme im Docstring von `auskunftKind` ist entsprechend eingeschränkt (Klasse 4).
