# Review: SprengmG/Besitz, FGasG/Strafen, Fragen/ChemieGefahrgut (30. 12. 2026)

Methode: erst Gesetzestext (20006570, 20006451), dann Code. Nur gelesen, nicht gebaut.

## Befunde

**1. Klasse 1: Alter fehlt beim Schein** (`SprengmG/Besitz.lean:151-169`; `Fragen:37-42`)
§ 4 Abs 1: „Erwerb und Besitz von Sprengmitteln sind Personen vor Vollendung des 21. Lebensjahres … verboten.“
`Antrag` hat kein Alter, § 4 fehlt auch unter „Nicht modelliert“. Fall: 19 Jahre, alle vier Voraussetzungen → `.ja` („Schein ist auszustellen“).
Abhilfe: Alter als Eingabe (mit § 4 Abs 2/3 als Ausnahmen der Innehabung) oder ausdrückliche Annahme in Funktion, Befund und Frage.

**2. Klasse 1: „ohne erforderliche Bewilligung“ wird zu „ohne Schein“** (`Besitz.lean:211-214`; `Fragen:17-22`)
§ 43 Abs 1 Z 2: „ohne erforderliche Bewilligung Sprengmittel besitzt“. Keine oder erlaubte Bewilligung: § 2 Abs 2, 4, 5 (etwa „Beschäftigte von Unternehmen hinsichtlich des Besitzes im Rahmen der Geschäftstätigkeit“), § 6 Abs 6 („Der Erbe … ist … zum Besitz berechtigt“), § 48 Abs 1 (alte Bewilligungen gelten weiter).
Fall: Sprengbefugter Arbeitnehmer oder Erbe ohne eigenen Schein, `besitzt = .ja`, `scheinVorhanden = .nein` → `.strafbar`. Abhilfe: Eingabe `bewilligungErforderlich` (Wertung) oder Umdeutung des Felds samt Docstring; Frage um die Annahme ergänzen.

**3. Klasse 1: offen wird in der Frage zu „Nein“** (`Fragen:30-35`)
§ 43 Abs 2: „Nach Abs. 1 ist nicht zu bestrafen …“. Die Antwort „Nein“ auf „Werden Sie bestraft?“ sagt mehr: `verwaltung` liefert für `.straflosFreiwillig` selbst `.offen` (`Besitz.lean:267`); dazu Verfall (§ 43 Abs 3). Antwort auf „nicht nach § 43“ beschränken.

**4. Klasse 1: Frage zur Treibhausgas-Strafe zu weit** (`Fragen:71-76`)
§ 7 Abs 2: „… ist mit Geldstrafe bis zu 9 000 €“, wenn die Tat nicht nach Abs 1 strafbar ist. Die Frage nennt nur „gegen eine Pflicht der Verordnung verstoßen“, die Antwort gibt den Abs-1-Rahmen (360 bis 19 000 €). Ein nicht in Abs 1 genannter Verstoß hat höchstens 9 000 € ohne Untergrenze. Zudem verunglückt: „und das ist eine Wiederholung nicht“, „**Antwort:** Ja“ auf „Wie hoch“.

**5. Klasse 1: Prämisse der Verwaltungsstraf-Frage widersprüchlich** (`Fragen:51-55`)
„Sprengmittel ohne die nötige Bewilligung weitergegeben … kein Gerichtsdelikt“: Handel ohne Bewilligung (§ 43 Abs 1 Z 1) oder Überlassen an Unbefugte (Z 3) sind Gerichtsdelikte, Verbringen ohne Bewilligung ist § 44 Abs 1 Z 5 (mit Freiheitsstrafe bis sechs Wochen), nicht Abs 1a. Besser ein echter Abs-1a-Fall (etwa fehlender Vermerk nach § 28 Abs 2). Außerdem steht „**Ja**“ statt „**Antwort:** Ja“.

**6. Klasse 3: „Nein“ zur befugten Weitergabe** (`Fragen:24-28`)
Bewiesen ist nur `keinTatbestand` (§ 43); das heißt laut Modul nicht „erlaubt“, und § 44 (etwa § 44 Abs 1a bei Verstoß gegen § 28 Abs 2) ist nicht geprüft. Zudem setzt das Beispiel `besitzt = .nein` bei einer Person, die Sprengmittel weitergibt und einen Schein hat.

**7. Klasse 3: Befund nennt nicht vorhandenen Satz und Beträge** (`Besitz.lean:36-37, 46-48`)
`verlaesslichkeit_feststehend_schlaegt_offen` gibt es nicht; das Modul hat keinen einzigen `theorem` (nur `example`), der Namens-Link-Check dürfte scheitern. „Beide Rahmen sind in ganzen Cent“: `VerwErgebnis` und `GerichtsErgebnis` tragen keine Beträge; 3 600 €, sechs Wochen, ein Jahr, 360 Tagessätze stehen nur in Kommentaren (auch `Fragen:52` behauptet sie).

**8. Klasse 4: Subsidiarität falsch belegt** (`Besitz.lean:46-47, 261-266`)
„sofern das Verhalten nicht nach § 43 oder § 44 Abs. 1 zu ahnden ist“ steht nur in § 44 Abs 1a. Abs 1 hat keine solche Klausel; dass `.strafbar` auch bei `abs1Liste = .ja` § 44 verdrängt, braucht eine eigene Begründung (vermutlich § 22 VStG, hier nicht geprüft). Ohne sie ginge z. B. eine zusätzliche Lagerübertretung (Z 9) verloren.

**9. Klasse 4: Versuch bei § 43** (`Besitz.lean:49-50`)
Aus dem Schweigen folgt nicht, dass der Versuch nicht zählt: § 43 ist ein Gerichtsdelikt, nach meiner Kenntnis (nicht am Text geprüft) gilt § 15 StGB für Vorsatz. Als „nicht geprüft“ formulieren.

**10. Klasse 4: § 5 Abs 3 Z 4** (`Besitz.lean:102-106`)
„wegen einer in Z 1 genannten strafbaren Handlung“: Die Strafhöhe der Z 1 gehört nicht zur Handlung. Docstring soll sagen „gleich welche Strafhöhe“ (sonst setzt man `verurteilungZ1 := gewaltVerurteilung`) und „nicht getilgt“ (Abs 4).

**11. Klasse 4: FGasG-Kopf** (`FGasG/Strafen.lean:13, 20-21, 67-68`)
Der Abschnitt „Nicht modelliert“, auf den verwiesen wird, fehlt (auch „Befunde“, „Rechtsprechung“). § 9 Abs 1 betrifft BGBl. I Nr. 118/2017, dessen Folgetag nicht der 23. 12. 2020 ist; aus BGBl. I Nr. 140/2020 (§ 9 Abs 2 Satz 2) stammen nur § 6b und § 7 Abs 1 Z 1 lit h. Der Stichtag ist der Beginn der RIS-Fassung, Docstring entsprechend fassen.

**12. Klasse 4: Fragen-Kleinigkeiten** (`Fragen:31, 57-62, 64-66`)
§ 43 Abs 2 sagt „der Behörde“, die Frage „der Polizei“. `frage_tat_2015` rechnet mit 2013. § 6b betrifft „Die in Anhang III … angeführten Erzeugnisse“, die Frage spricht vom Verkauf von Treibhausgasen.

Klasse 2: keine weiteren Funde über 1 und 2 hinaus.

## Schritt 1 gegen Schritt 2

Übereinstimmend: § 5 (Abs 2 „keinesfalls“, „ja“ vor „offen“), § 24 Abs 2 (notwendige Voraussetzungen), § 24 Abs 3 (höchstens fünf Jahre, Grenzen beidseitig), § 43 Abs 2, Stichtage 1. 1. 2014 und 1. 1. 2017, § 7 Abs 1 und 2 (Beträge, Wiederholung, Subsidiarität), § 6b (Nachweislast).
Abweichend: § 4 (Befund 1), Ausnahmen vom Bewilligungserfordernis (2), § 44 Abs 1 neben § 43 (8). `strafrahmen` gibt `offen`, wenn nur die Wiederholung offen ist, obwohl die Strafbarkeit feststeht; vertretbar, weil der Rahmen offen ist.
Grenzfälle: Alter 20/21 (fehlt), Erbe ohne Schein (falsch), Befristung Jahrestag + 1 (richtig), Übergabe nach Kenntnis (richtig: `strafbar`), Wiederholung nach § 7 Abs 1 (richtig: 360 bis 38 000 €).

## Nicht geprüft

Kein Build, kein RIS- oder Internetabruf; Dokumentnummern, frühere Fassungen, Rechtsprechungsangaben und das Datum 23. 12. 2020 nicht verifiziert. VStG und StGB nicht gelesen.
Aus eigener Kenntnis, bitte über CELLAR prüfen: Die VO (EU) Nr. 517/2014 wurde durch die VO (EU) 2024/573 aufgehoben; die Module und Fragen für 2026 sollten das zumindest offenlegen.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: `Antrag.mindestalter21` (§ 4 Abs 1), im Ergebnis `anspruchSprengmittelschein` und in den Beispielen. |
| 2 | Behoben: `GerichtsTat.unter21` (§ 4 Abs 1, Besitz verboten auch mit Schein) und `GerichtsTat.ausnahme` (§ 2 Abs 2, 4, 5, 6; § 4 Abs 2 und 3) als Eingaben; `tatbestand` verneint die Ausnahme. § 6 Abs 6 und § 48 Abs 1 als nicht modelliert genannt. |
| 3 | Behoben: Frage auf § 43 eingeschränkt („nach § 43 gerichtlich bestraft“), Antwort „Nein“ bezieht sich nur darauf. |
| 4 | Behoben: Frage zur Dichtheitsprüfung nach § 7 Abs 1 Z 1 lit b; Antwort „Ja“ mit Rahmen Abs 1. |
| 5 | Behoben: widersprüchliche Prämisse entfernt; Frage auf Verstoß außerhalb § 44 Abs 1 umgestellt; Antwort mit „Ja“. |
| 6 | Behoben: Antwort auf § 43 begrenzt. |
| 7 | Behoben: nicht existierender Satzname aus dem Befund gestrichen. |
| 8 | Als Lesart gekennzeichnet (Subsidiarität auch für Abs 1). Begründung nicht am Text belegt, daher offen. |
| 9 | Als Lesart gekennzeichnet (Versuch bei § 43 nicht angenommen). |
| 10 | Docstring § 5 Abs 3 Z 4 ergänzt (Strafhöhe und Tilgung in den Eingaben). |
| 11 | Abschnitt „Nicht modelliert“ im FGasG-Kopf ergänzt; Stichtag-Herleitung aus § 9 Abs 2 Satz 2 präzisiert. |
| 12 | Behoben: „Polizei“ → „Behörde“; Frage zu 2013 bleibt bei 2013 (Stichtag 2014); Erzeugnisse statt Treibhausgase. |
| Offen | Verordnung (EU) Nr. 517/2014 durch 2024/573 ersetzt: nicht am Text und nicht über CELLAR geprüft; als offen im Modul und im PR. |

## Nachtrag (30. 12. 2026)

Die Tabellen oben beschreiben den ersten Entwurf. Die Felder `unter21` und `ausnahme` gibt es im Code nicht mehr; an ihre Stelle
sind `ausgenommen` und `besitzAusnahme` getreten. Siehe `reviews/2026-12-30-chemie-sprengmg-fgasg-1-fertig.md`.
