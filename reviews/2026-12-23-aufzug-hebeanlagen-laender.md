# Review: Aufzugs- und Hebeanlagengesetze der Länder (23. 12. 2026)

*Hinweis: In Teilen überholt (Oberösterreich und Niederösterreich, freie Tage, Hubtische, Grenztests, Signaturen); maßgeblich ist `reviews/2026-12-23-pr1306-maintainer.md`.*

Geprüft gegen die gespeicherten RIS-Texte (Z. = Zeile der jeweiligen txt-Datei).

## Prüfung

### Klasse 1 (falsches Ergebnis oder falsches Recht)

1. `AustrianLawLean/TirAufzHG/Pruefung.lean` (ganzes Modul; Kopf, Lesarten 1 und 2, `## Befunde`, `rechtzeitigNachVerordnung`): **Tirol § 10 Abs 3 (Z. 254) legt die Abstände selbst fest**: Aufzüge usw. „zumindest einmal jährlich“, Kleingüteraufzüge alle zwei Jahre, bis 100 kg alle drei Jahre, Überschreitung höchstens drei Monate, Stichtag nach der Abnahmeprüfung. „Das Gesetz legt keinen Zahlenabstand fest“, „Zeitabstand steht nicht im Gesetz“ und „keine Toleranz“ sind falsch. § 8 Abs 3 (Z. 239) betrifft nur die Betriebskontrollen des Wärters. „Nicht modelliert“ beschreibt § 10 als „Betrieb und Sperre, Kommunikation“; § 10 ist die regelmäßige Überprüfung. Auch Modultabelle, Prüfblatt und der Kopf von `Fragen/Aufzuege.lean` sind nachzuziehen.
2. `AustrianLawLean/WrAufzG/Pruefung.lean`, `## Geltungsbeginn` und Lesart 1: Die Übergangsbestimmungen beträfen § 11 Abs 2 nicht. **Wien § 21 Abs 6 (Z. 823)**: „Für bestehende Aufzüge ergibt sich der Stichtag für die nächst fällige regelmäßige Überprüfung gemäß § 11 Abs. 2 nach dem Datum der letzten durchgeführten Überprüfung.“ Das beantwortet für Altanlagen auch die in Lesart 1 offen genannte Herkunft des Stichtags.
3. `WrAufzG/Pruefung.lean`, `## Nicht modelliert` (auch Prüfblatt): „§ 11 Abs 8b“ gibt es dort nicht. Die Bestimmung ist **§ 12 Abs 8b** (Z. 398; § 12 beginnt Z. 284) und erstreckt den Abstand der **Betriebskontrollen**, nicht der regelmäßigen Überprüfung.
4. `KtnAG/Pruefung.lean`, `Anlage.aufzugOderHebeeinrichtung`: Treppenschrägaufzüge stehen ohne Einschränkung bei 12 Monaten. Nach **§ 1 Abs 4 (Z. 85)** gilt für Treppenschrägaufzüge in nicht allgemein zugänglichen Bereichen § 8 nicht („Im Übrigen unterliegen sie nicht“). Auch die Ausnahmen des § 1 Abs 5 (Z. 86 ff., etwa gewerbliche Betriebsanlagen) fehlen in Kopf und „Nicht modelliert“.

### Klasse 2 (Wortlaut oder Behauptung über den Text hinaus)

5. Falsche Paragraphen: Tirol, `## Geltungsbeginn`: Inkrafttreten und Außerkrafttreten sind **§ 24 Abs 1 und 2** (Z. 466 f.), nicht § 1. Wien, „Nicht modelliert“: Die Sicherheitsprüfung und die Maßnahmenfristen stehen in **§ 22**, nicht in § 15.
6. `KtnAG/Pruefung.lean`, Lesart 1 und `## Befunde`: „richtet sich nach der Abnahmeprüfung“, „bleibt unberührt“ und „der Stichtag … bleibt unberührt“ sind nicht wörtlich. Der Text (Z. 225) lautet „der sich nach der Abnahmeprüfung richtet, unberührt bleibt“.
7. `KtnAG`, „Nicht modelliert“: „Verordnung nach § 17 Abs 2“ gibt es nicht. § 17 Abs 2 (Z. 403) legt nur die Fassungen verwiesener Bundesverordnungen fest. Auch „eine Verordnung, die sie ändern könnte, ist nicht gelesen“ hat in § 8 keine Grundlage.
8. `KtnAG`, `intervall`: „zumindest einmal jährlich“ als 12 Monate ab Stichtag (statt etwa je Kalenderjahr) ist eine Lesart und nicht als solche markiert.
9. `naechsterStichtag` (Wien, Kärnten): Wird vom geklemmten Vorstichtag weitergerechnet, wandert der Stichtag (31. 8. 2026 + 6 = 28. 2. 2027, + 6 = 28. 8. 2027; Abnahme am 29. 2. bleibt danach am 28. 2.). Der Text hält den Stichtag fest; die Grenze ist weder genannt noch gelöst.
10. `rechtzeitig` (Wien, Kärnten): Fällt das Toleranzende auf Samstag, Sonntag oder Feiertag, ist der nächste Werktag still `false`. AGENTS.md (Fristen) verlangt offene Lesart oder `Grundlagen/Fristende` samt Grenzbeispiel. Wien nennt es, Kärnten nicht.
11. `Fragen/Aufzuege.lean`, `frage_wien_tragmittel_sechs_monate`: unbedingtes „Ja“, obwohl derselbe Aufzug innerhalb einer Nutzungseinheit nach Lesart 3 offen ist. Der Vorbehalt fehlt in Frage und Antwort.
12. `WrAufzG`, Lesart 3: Die Überschneidung wird nur für Personenaufzüge genannt. Ein Kleingüteraufzug in einer Nutzungseinheit fällt ebenso unter 24 und 36 Monate (`.kleinGueter` liefert still 36). Ein Güteraufzug dort hat eindeutig 24, `.innerhalbNutzungseinheit` liefert aber `none`.
13. `OoeAufzG`: § 8 Abs 1 letzter Satz (Behörde kann kürzere Zeiträume anordnen) ist zitiert, aber weder Eingabe noch unter „Nicht modelliert“. `rechtzeitigNachVerordnung` kann trotz Anordnung `some true` geben.

### Klasse 3 (Darstellung)

14. Fundstellen: NÖ und Tirol zitieren Zeilennummern statt § (NÖ § 7 Abs 1; Tirol § 8 Abs 2 und 3). Oö „Satz 2 und 3“ sind Satz 3 und 4. Wien „§ 0 … Z. 895“ ist § 23; „§§ 16a bis 16n“ reicht bis 16q. Kärnten: Die Übergangsbestimmungen sind § 18. Tirol „Verordnung nach § 17 (Z. 163, 366, 376)“: Z. 163 ist § 3 Abs 2, Z. 376 ist § 18 Abs 2.
15. `Fragen/Aufzuege.lean`: Der Kopf verweist für das Fehlen von NÖ und Tirol auf Dateiköpfe, die dazu nichts sagen. Die Kärnten-Antwort beginnt auf „Wie oft“ mit „Ja“ und lässt „zumindest“ weg.
16. `ohne_eingabe_kein_ja` (Oö, NÖ, Tirol) entfaltet nur die Definition. Der Docstring nennt das „Nicht-Leerheit“, und der Satz steht als Schlüsselsatz in der Modultabelle.
17. Alle Köpfe: „Dokumentnummer noch nicht ermittelt“, obwohl die `*par1-dokumentnummer*`-Dateien Nummern enthalten (z. B. LWI40000533, LKT40009756, LNO40022140, LOO40009920, LTI40034395; Zuordnung vor Übernahme prüfen).

## Schritt 1 (ohne Modell)

- Wien § 11 Abs 2: Personenaufzug an einem Tragmittel 6 Monate, Güteraufzug 24, Kleingüteraufzug 36; höchstens 3 Monate Überschreitung, Stichtag bleibt. Vorbehalte: Nutzungseinheit (24); ein betretbarer Güterlift mit Innensteuerung ist nach § 2 Abs 1 Z 1 lit c ein Personenaufzug; Altanlagen § 21 Abs 6.
- Kärnten § 8 Abs 3: 90 kg alle drei Jahre, 150 kg alle zwei Jahre, je „zumindest“, +3 Monate.
- Oö: kein gesetzlicher Abstand (Verordnung „kann“). NÖ: keiner (Verordnung „hat“). **Tirol: ja, § 10 Abs 3.**
- Stichtag 15. 1. 2026 + 3 Monate: 15. 4. 2026 (Mittwoch) letzter Tag. 31. 8. 2026 + 3 Monate: 30. 11. 2026 (Montag), Klemmregel als Lesart.

## Nicht geprüft

- Kein Lean-Build, kein RIS-Abruf; Verordnungen der Länder und HBV 2009 nicht gelesen; Rechtsprechungsdateien nicht gelesen.
- Frühere Fassungen und Kundmachungstage; `site/build.py`, `site/module.md` (nur die sechs Zeilenanfänge) und `stand/`.
- Zitate: nur die „…“-Stellen der fünf Modulköpfe maschinell gegen die txt-Dateien verglichen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Tirol § 10 Abs 3 | Modul neu gefasst: Intervalle 12, 24, 36 Monate, Toleranz drei Monate, Stichtag unberührt; § 8 Abs 3 (Betriebskontrolle, HBV 2009) bleibt Verweis |
| 2 Wien § 21 Abs 6 | Im Modul und im Kopf aufgenommen; Lesart 1 auf neue Anlagen beschränkt |
| 3 Wien § 12 Abs 8b statt § 11 | korrigiert |
| 4 Kärnten § 1 Abs 4 | als Lesart 4 offen benannt, nicht herausgerechnet |
| 5 Paragraphen (Tirol § 24, Wien § 23, § 22, §§ 16a bis 16q) | korrigiert |
| 6 Wortlaut Kärnten Stichtag | Zitat und Lesart 1 nach dem Text |
| 7 Verordnung § 17 Abs 2 Kärnten | korrigiert (Verweisungsliste) |
| 8 „zumindest“ als Lesart | als Lesart 3 markiert |
| 9 Folgestichtag Klemmregel | offen; im Kopf nicht gelöst |
| 10 Toleranzende auf Wochenende oder Feiertag | offen, nicht verschoben (Parameter), im Kopf benannt |
| 11 Frage Wien ohne Vorbehalt | Frage auf „nicht innerhalb einer Nutzungseinheit“ eingeschränkt |
| 12 Nutzungseinheit für Kleingüter | offen gelassen (Lesart 3), in dieser Runde nicht weiter modelliert |
| 13 Oö § 8 Abs 1 Satz 4 | als offen in „Nicht modelliert“ |
| 14 Fundstellen | Oö-Sätze und Wien § 23 korrigiert; NÖ- und Tirol-Fundstellen teils noch Zeilen |
| 15 Fragen-Kopf | angepasst |
| 16 `ohne_eingabe_kein_ja` | nicht als Kernsatz ausgewiesen; bleibt im Modul |
| 17 Dokumentnummern | § 1-Nummern nicht übernommen (sie gelten nicht für die zitierten Paragraphen); Nummern der zitierten Paragraphen angefragt |
