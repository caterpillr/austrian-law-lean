# Zweitreview: Bgld. RPG 2019, Planverfahren (§§ 29, 30, 42 bis 45, 48 bis 49, 51)

Gegen den Gesamttext vom 31. Dezember 2026 (`.ris-cache/GF_LrBgld_20001224_2026-12-31.html`), ohne Bau, ohne RIS-Abruf, keine Datei geändert.
Die Docstrings der Fragen waren beim ersten Lesen sichtbar; blind war Schritt 1 daher nur gegenüber den Funktionsrümpfen.

## Eigene Ergebnisse vor dem Modell

Kein abweichendes Ergebnis bei: FWP vollständig 3. 3. 2025 (Fristende Mo 26. 5., erteilt ab 27. 5.); vereinfacht (Ende 14. 4., erteilt ab 15. 4.);
Altfall 3. 6. 2024 (Frist ab 7. 1. 2025, Ende 1. 4., erteilt ab 2. 4.); Konzept nie durch Schweigen; Beschluss ab dem 15. Tag nach der
Kundmachungsfrist; Monatsfrist § 48 Abs 1; Nichtigerklärung 4. 3. 2024 bis 4. 3. 2026, 29. 2. 2024 mit offenem 2. 3. 2026, Frühjahr 2020
offen; § 44 bis 31. 12. 2027; Versagungsgründe §§ 29 Abs 9, 42a Abs 3, 48a Abs 3; Kategorien § 44a Abs 1; § 30 Abs 7; § 49 Abs 5; die sechs Fragen.
LGBl. 87/2026 berichtigt in § 48 Abs 5 nur den Schreibfehler „Wir“ zu „Wird“: keine inhaltliche Folge.

## Funde

Klasse 1: keine.

### Klasse 2

1. `site/beitraege/fristen/BgldRPG-2.md` (Zeile zu § 42). Die Zeile nennt für „Erinnerungen gegen den aufgelegten Entwurf eines
   Flächenwidmungsplans“ ohne Einschränkung 6 Wochen. Im vereinfachten Verfahren sind es zwei Wochen (§ 44 Abs 4 und § 44a Abs 3: „zwei
   Wochen öffentlich aufzulegen“), bei neuerlicher Auflage ebenso (§ 42 Abs 6). Wer sich auf die Zeile verlässt, versäumt die Frist.
   Behebung: „… im ordentlichen Verfahren (im vereinfachten Verfahren und bei neuerlicher Auflage nur 2 Wochen; maßgeblich ist die
   Kundmachung)“ oder eigene Zeile mit 2 Wochen; Docstring in `Alltagsfristen/BgldRPGPlanung.lean` entsprechend.

### Klasse 3

2. `BgldRPG/Widmungsverfahren.lean`, `z2_entfaellt_ohne_schutz`. Docstring: „Ist der Schutz schon bisher nicht gewährleistet, trägt Z 2
   nie.“ Der Satz verlangt zusätzlich `nurArtenschutz = .ja`; sonst liefert `z2` `.offen`. Rest aus der Änderung zu Fund 3 des ersten Reviews.
   Behebung: „Stützt sich Z 2 nur auf den Artenschutz und ist der Schutz … nicht gewährleistet, trägt sie nicht.“
3. `Widmungsverfahren.stellungnahmeBeruecksichtigt`. § 42a Abs 4 (ebenso § 48a Abs 4) nennt neben den fristgerecht eingelangten
   Stellungnahmen „die Informationen und Unterlagen, welche dem Gemeinderat als Entscheidungsgrundlage im Zeitpunkt der Beschlussfassung
   vorgelegen sind“. Ein verspätetes Gutachten, das dem Gemeinderat vorlag, ergibt im Modell `.nein`. Behebung: dritte Eingabe
   `demGemeinderatVorgelegen : Wertung` (Ergebnis `.offen`, ob das eine verspätete Stellungnahme erfasst, als Lesart) oder mindestens im
   Docstring und unter „Nicht modelliert“ ausweisen.

### Klasse 4

4. `Alltagsfristen/BgldRPGPlanung.lean`, `rpg_erinnerung_sechs_wochen`: Die 6 in `dauer` ist nicht an `Widmungsverfahren.auflageWochen` gebunden
   (nur gewählte Daten). Behebung: Konstante im Satz verwenden. Ebenso bindet das Beispiel in `Widmungsverfahren` die `auflageWochen` nur von
   oben (nur `some true` am 12. 4.; eine 5 bliebe grün). Behebung: `auflageLangGenug auflageWochen ⟨2026,3,2⟩ ⟨2026,4,11⟩ = some false`
   (Fund 12 des ersten Reviews nur teilweise erledigt).
5. `Widmungsverfahren`, Kopf „Annahmen“ und `genehmigung`: „kein Genehmigungsbescheid ergangen“ steht nur beim Altverfahren. Die Funktion
   kennt auch bei neuen Vorlagen keinen Genehmigungsbescheid (§ 42a Abs 6, § 29 Abs 11) und meldet danach `.laeuft`,
   `.genehmigtDurchFristablauf` oder `.bescheidNoetig`. Behebung: Annahme allgemein in den Docstring.
6. `Fragen.grosse_flaeche_offen`: „gibt es daneben ein Verfahren ohne Flächengrenze“. § 44 ist das Verfahren „vor Erlassung“ eines Konzepts
   (das Modell sagt mit Konzept selbst nur `.offen`), und § 44a Abs 1 erfasst nicht jede Baulandart (Z 4, 8, 10 des § 33 Abs 3 fehlen) und
   keinen Widerspruch zum Konzept. Behebung: „… gibt es für bestimmte Baulandarten ein Verfahren ohne Flächengrenze (§ 44a)“.
7. `PRUEFBLATT.md`, Abschnitte ohne Wirkung, nachgelesen: § 45 Abs 1 bis 5 und 7 bestätigt. § 44b Abs 2 lässt bei parallelen Verfahren
   Änderungen gegenüber der Auflage nur ohne kumulative Auswirkungen zu; `neueAuflage` kennt das nicht (unter „Nicht modelliert“ so nennen).
   § 50 Abs 4 wendet § 48a Abs 1 bis 3 und 6 bis 8 auf Bebauungsrichtlinien an, also auch die Zwölf-Wochen-Fiktion, und § 50 Abs 5 den
   § 49 Abs 5: unter `Planart.bebauungsplan` bzw. „Nicht modelliert“ nennen.
8. `VereinfachtesVerfahren`, „Nicht modelliert“: Von § 44a Abs 2 sind nur Katastralmappe und Gemeindegrenzen genannt; es fehlen Eintragungen
   nach § 45 Abs 2, §§ 33a und 40a und Kenntlichmachungen nach § 32.
9. Köpfe „Geltungsbeginn“: § 59 Abs 14 Z 1 lit b nennt bei § 49 nur Abs 4 und 5, bei § 43 nur Abs 2 und 4, bei § 29 Abs 1 bis 3 und 5 bis 7.
   Dass das Modell auch für § 49 Abs 1 und 2 und § 29 Abs 9, 10, 12 vor 2025 `none` liefert, ist vorsichtig, aber „wie hier seit
   7. Jänner 2025“ ist dafür nicht belegt. Behebung: „frühere Fassungen nicht gelesen“.

## Erledigung des ersten Reviews (`reviews/2026-12-31-bgld-rpg-planverfahren.md`)

Funde 1 bis 11, 13, 14 und 16 bis 18 sind im Code bzw. Text umgesetzt (Nachlauf: oben Fund 2 zu 3, Fund 5 zu 4). Fund 12 teilweise (oben
Fund 4). Fund 15 bewusst belassen; vertretbar.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: Zeile auf das ordentliche Verfahren eingeschränkt, zwei Wochen genannt. |
| 2 | Behoben (Docstring). |
| 3 | Behoben: Eingabe `demGemeinderatVorgelegen`, Ergebnis `offen`. |
| 4 | Behoben: Satz an `auflageWochen` gebunden, Beispiel von beiden Seiten. |
| 5 bis 9 | Behoben (Annahme, Frage, „Nicht modelliert“, Geltungsbeginn). |
