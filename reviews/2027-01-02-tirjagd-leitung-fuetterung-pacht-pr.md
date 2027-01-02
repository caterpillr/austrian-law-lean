# Semantische Gegenprüfung: TJG 2004, Jagdleiter, Fütterung, Versteigerung (2. 1. 2027)

Gegenstand: `TirJagdG/Leitung.lean`, `TirJagdG/Versteigerung.lean`, `TirJagdG/Fuetterung.lean`,
`Fragen/TirJagdLeitungFuetterung.lean`; §§ 11a, 12, 12a, 14, 15, 22 bis 26, 46, 46a, 47 TJG 2004, dazu §§ 8, 21, 69,
Sechste Durchführungsverordnung und Rotwild-Tbc-Bekämpfungsplan-Verordnung. Methode: zuerst Gesetzestext und eigene
Antworten, dann Vergleich mit dem Modell. Kein Lean-Build. Klassen: 1 falsches Rechtsergebnis, 2 Prosa behauptet mehr
als bewiesen oder Quelle falsch wiedergegeben, 3 und 4 gering.

## Funde

### 1. Reinerlös: ruhende Flächen und Gletscher zählen mit (Klasse 1)
`Versteigerung.anteil`. § 26 Abs 2 Satz 4: „Bei der Aufteilung des Reinerlöses und bei der Feststellung des anteiligen
Pachtzinses oder Pachtwertes ist § 8 Abs. 8 sinngemäß anzuwenden“; § 8 Abs 8: Gebiete, auf denen die Jagd ruht, und
Gletscherflächen sind bei der Ermittlung der Anteile nicht zu berücksichtigen. Das gilt für die Aufteilung überhaupt,
nicht nur für angegliederte Flächen. Beispiel: Ein Mitglied, dessen 250 von 1 000 Einheiten ganz ruhen, erhält nichts;
`anteil … 400000 250 1000` gibt ein Viertel. Der Vermerk `@nicht-modelliert …/p26/abs2/satz4` und „Nicht modelliert“
geben den Satz als Regel nur „bei angegliederten Flächen“ wieder (Klasse 2).
Vorschlag: `anteil` nimmt ruhende und Gletscherflächen von Anteil und Gesamtfläche auf (`zaehlFlaeche`), Satz dazu,
Vermerk berichtigen.

### 2. Jagderlaubnis trotz Beschränkung der Pachtwerber (Klasse 1)
`Leitung.erlaubnisZulaessig`. § 21 Abs 2: Ist der Kreis der Anbotsteller nach Abs 1 beschränkt, „darf auch eine
Jagderlaubnis nur an zur Anbotstellung berechtigte Personen erteilt werden, unbeschadet einer an Jagdschutzorgane
erteilten Jagderlaubnis“. `Erlaubnis` hat dafür kein Feld; eine Erlaubnis an ein Nichtmitglied bei Beschränkung auf
Mitglieder ergibt `ja`. Auch `Pacht` modelliert § 21 Abs 2 nicht, und „Nicht modelliert“ nennt ihn hier nicht.
Vorschlag: Feld (beschränkt; im Kreis oder Jagdschutzorgan) und Satz.

### 3. Jagdleiter schon bei jeder noch nicht durchgeführten Verpachtung (Klasse 1)
`Versteigerung.jagdleiterUebergang`. § 25 Abs 2 verlangt den Jagdleiter, wenn die beschlossene Verpachtung „vorerst
nicht durchgeführt werden“ kann. Das Merkmal fehlt: Beschluss gefasst, Versteigerung fristgerecht angesetzt, alte
Pachtzeit läuft noch, ergibt `true`. Vorschlag: dritte Eingabe „kann vorerst nicht durchgeführt werden“.

### 4. Verlässlichkeitsmangel „schließt aus“ (Klasse 2)
`Leitung`, Befund zu `bestraft_im_fenster_nein` („schließt den Jagdleiter aus“) und `voraussetzungen` (`nein`), auch
Docstring von `tirjagdg_voraussetzungen_beispiele` („unverlässlich geht es nicht“). § 11a Abs 5 Satz 4 verbietet die
Versagung mangels Verlässlichkeit, wenn sie außer Verhältnis stünde; dann wird die Person Jagdleiter. Genau deshalb
antwortet `frage_jagdleiter_strafe` „offen“. Bewiesen ist nur, dass die Verlässlichkeit nach Abs 3 fehlt.
Vorschlag: Befund und Docstrings so fassen („gilt als nicht verlässlich; die Versagung steht noch unter Abs 5 Satz 4“).

### 5. Gering
* (3) `Fuetterung.auflagenNachtraeglich`: Die Voraussetzung „Haben sich jene Verhältnisse geändert …“ (§ 46a Abs 8) ist
  keine Eingabe; bei unveränderten Verhältnissen kann `ja` herauskommen. Nur der Docstring nennt sie.
* (4) `Versteigerung.aufzuheben`: Die als Lesart geführte Trennung stützt VwGH 90/19/0455 (`…X02`, zur gleichlautenden
  Regel in § 13 Abs 2 Tir JagdG 1983: Relevanz nur bei Wahlen). Das kann dort zitiert werden.
* (4) `Fuetterung`, „Nicht modelliert“: „außer § 11“ und „§§ 8 bis 12“ der Sechsten Durchführungsverordnung, obwohl der
  Kopf auch § 10 als herangezogen nennt.
* (4) `Fuetterung.salzVerboten`: Mit Stein- oder Gamswild ergibt eine Fütterungsanlage im Winter `nein`; § 46 Abs 8
  stellt auf Anlage und Fütterungszeit ab, nicht auf das Wild, dem das Salz gilt.
* (4) `frage_fuetterungsanlage`: Für „Dürfen Sie sie jetzt bauen?“ fehlt der Hinweis auf die Einzäunung (§ 46a Abs 7),
  wenn weitere Schalenwildarten vorkommen.

## Ohne Befund

Stimmengrenzen (§ 15 Abs 1), Beschlussfähigkeit samt der genauen Hälfte, Mehrheiten, Fristen der §§ 11a, 14, 22, 24, 25,
26 an den Randtagen, Frühjahr 2020 bei § 14, Fütterungszeiten, Tbc-Zonen, Untersagungsfrist und 300-m-Regel, Altbestand
(§ 69 Abs 5), § 12a, § 47, übrige Antworten der Fragen. VwGH Ra 2019/03/0123 (`…L06`) ist richtig wiedergegeben; die
Zitatprüfung der drei Module ist grün. Die Abfrage VwGH zu § 15 (0 Rechtssätze) wurde wiederholt und bestätigt.
§§ 1, 11b und 71 haben auf die geprüften Antworten keinen Einfluss.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, `anteil` | Ruhende Flächen und Gletscher werden beim Anteil und bei der Summe abgezogen. |
| 2, § 21 Abs 2 | Zwei Eingaben in `Erlaubnis`, Beispiele, `@key`. |
| 3, `jagdleiterUebergang` | Dritte Eingabe ‚vorerst nicht durchführbar‘. |
| 4, Befund | Auf die fehlende Verlässlichkeit beschränkt, § 11a Abs 5 Satz 4 genannt. |
| kleinere Funde | `auflagenNachtraeglich` mit der Eingabe geänderter Verhältnisse, Frage um die Einzäunung ergänzt, Kopf zur Verordnung berichtigt. `salzVerboten` bei Stein- und Gamswild und der zusätzliche Rechtssatz zu § 14 bleiben. |
