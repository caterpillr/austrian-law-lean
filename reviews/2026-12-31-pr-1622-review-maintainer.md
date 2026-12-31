# Review PR #1622 (ForstG, Tir. GlBG, WHLKG 2015, Salzburger UUIG)

Inoffiziell, keine Rechtsauskunft.

## Zahl der Funde

| Klasse | Zahl | vor dem Merge |
| --- | --- | --- |
| K1 falsches Rechtsergebnis | 0 | – |
| K2 unehrlich, irreführend, Widerspruch | 2 | beide |
| K3 fehlende Prüfung | 6 | K3-1 bis K3-4 |
| K4 Text | 6 | K4-1 (Befunde-Regel); die übrigen empfohlen |

## K2

### K2-1 Wien: Landesgrenzwerte ohne das Unionsrecht
`AustrianLawLean/Fragen/HeizungPruefungWien.lean:16, 23, 31, 40`; `site/beitraege/befunde/APneu.md:92`.

§ 11b WHLKG: „Durchführungsmaßnahmen zur Richtlinie 2009/125/EG sind ... ergänzende Rechtsvorschriften zu diesem Gesetz. Diese sind zusammen mit diesem Gesetz anzuwenden.“

Das Modul ist ehrlich (Eingabe `union`, sonst `.unionsrecht`/offen). Drei Fragen setzen aber voraus, dass „keine unionsrechtliche Durchführungsmaßnahme gilt“, und zwar gerade für Gerätearten, für die es solche gibt: Holzofen (VO (EU) 2015/1185, seit 1. 1. 2022, per Websuche bestätigt), Pelletskessel 15 kW (VO (EU) 2015/1189; Geltungsbeginn nicht nachgeprüft), Durchlauferhitzer (VO (EU) 814/2013; aus Vorwissen, nicht nachgeprüft). Wer die Frage liest, hält die Wiener Werte für maßgeblich. `frage_pellets_klein` hat gar keinen Vorbehalt. Der Befunde-Punkt (Kessel 200 kW, 89,0 %) nennt das Unionsrecht nicht, obwohl 2015/1189 Festbrennstoffkessel bis 500 kW erfasst.

Vorschlag: `frage_holzofen_co`, `frage_pellets_teillast`, `frage_durchlauf`, `frage_pellets_klein` streichen (sie richten sich an Hersteller und nützen im Alltag kaum). Falls sie bleiben: „Für neue Geräte dieser Art gibt es EU-Ökodesign-Verordnungen, die mit dem Wiener Gesetz anzuwenden sind (§ 11b); ob der Wiener Wert daneben gilt, ist hier offen.“ Im Befunde-Punkt denselben Vorbehalt ergänzen oder den Punkt streichen. Die Verordnungen am EUR-Lex-Text prüfen und im Modulkopf nennen.

### K2-2 Salzburg: „große Industrieanlage“ ohne Bundesvorbehalt
`site/beitraege/fristen/SbgUUIG.md:2-3`; auch die Wortwahl in `AustrianLawLean/Fragen/SalzburgAnlagenUmweltschaden.lean:19-20`.

§ 1 Abs 2 S. UUIG: „Dieser Abschnitt gilt nicht für Angelegenheiten, in denen die Gesetzgebung Bundessache ist.“

Gewerbliche IPPC-Anlagen fallen unter Bundesrecht. Wer einen Industriebetrieb führt, liest die Zeilen als eigene Fristen. Vorschlag: „Salzburg: die Änderung an einer IPPC-Anlage in Landeskompetenz (etwa große Geflügel- oder Schweinehaltung, nicht gewerbliche Betriebsanlagen) der Behörde anzeigen“, Zeile 3 ebenso.

## K3

### K3-1 Waldbrand-Pauschaltarifverordnung fehlt
`AustrianLawLean/ForstG/Waldbrandkosten.lean:58` („Die Höhe der Pauschaltarife (Verordnung nach Abs 4) ...“ nicht modelliert).

Es gibt die Waldbrand-Pauschaltarifverordnung, BGBl. II Nr. 401/2023 (§ 1 `NOR40258236`, § 2 `NOR40258237`, seit 1. 7. 2024). `dauer` und `art` werden schon berechnet, der Betrag fehlt. Werte in Euro:

| Brand | normal ≤24 h / >24 h / >48 h | erschwert ≤24 h / >24 h / >48 h |
| --- | --- | --- |
| Kleinbrand | 1 200 / 1 200 / 1 200 | 2 400 / 2 400 / 2 400 |
| Mittelbrand | 5 000 / 24 000 / 36 000 | 9 000 / 48 000 / 72 000 |
| Großbrand | 24 000 / 24 000 / 36 000 | 48 000 / 48 000 / 72 000 |

Vorschlag: Verordnung im Modul führen, Beträge als Funktion, stand-Eintrag, Zeile auf der Beträge-Seite. Die Zuordnung zum extremen Brand am Verordnungstext prüfen.

### K3-2 Aufbewahrungspflichten: falscher Grund, keine Zeilen
`AustrianLawLean/WHLKG/Inverkehrbringen.lean:662`: `@nicht-modelliert p10/abs3: ... ohne Zahl`.

§ 10 Abs 3 WHLKG: „Die technische Dokumentation ist für die Dauer des Betriebs der Heizungsanlage aufzubewahren.“

Das trifft private Hauseigentümer. „Ohne Zahl“ ist kein Grund. Vorschlag: `site/beitraege/aufbewahrung/WHLKG.md` samt Modul und `verify/beitraege`, mit
- technische Dokumentation der Heizung: Dauer des Betriebs (§ 10 Abs 3),
- technische Unterlagen, Hersteller: 10 Jahre nach dem letzten Stück (§ 11d Abs 4),
- Lieferant: 5 Jahre (§ 11f Abs 2),
- Prüfbetriebe, Prüfberichte der Messgeräte: 3 Jahre (§ 28 Abs 7).

### K3-3 `stellen.py --streng`: 52 unbelegte Sätze
`tools/stellen.py` über das ganze Repo: 0 Fehler. Mit `--streng`:
- ForstG (4 neue Module), 29: § 5 Abs 2 Z 1, Z 2, Schlussteil; § 64 Abs 1 S 2, 3; § 64 Abs 2 S 1, 3; § 115 Abs 1 S 2; § 31 Abs 4 S 1; § 41a Abs 3 S 1 und Schlussteil, Abs 9 S 2 und Schlussteil, Abs 11 S 3; § 70a Abs 1 S 1, Abs 2 S 2 und Z 1–4, Abs 4 S 2, Abs 6 S 1, Z 1, Z 2, Schlussteil, Abs 7 S 2, 5.
- WHLKG (2 neue Module), 23: § 6 Abs 3 S 1; § 10 Abs 1 S 1 und Z 1–5; § 11 Abs 1 S 1 und Z 1–9; § 28 Abs 1 S 2, 3, Abs 7 S 2, 3, Abs 10 S 1; § 31 Abs 3 S 2.
- SbgUIG, TirGlBG: 0.

Vorschlag: je Satz `@key` oder `@nicht-modelliert` mit Grund.

### K3-4 Drei Verweisfehler ohne Fehlerseite
Der Befunde-Punkt behauptet sie, `site/fehler/` hat keine Seite. Alle drei sind am Wortlaut bestätigt. Fertige Texte unten.

### K3-5 § 57 ForstG ohne Dokumentnummer
`AustrianLawLean/ForstG/Fristen.lean:65`: „seine Dokumentnummer fehlt hier; der Abgleich mit dem RIS meldet eine Änderung des § 57 daher nicht.“ Die Nummer ist `NOR12132187`. In die Fassungsangabe und in stand/ aufnehmen, den Satz streichen.

### K3-6 `@nicht-modelliert` ohne sachlichen Grund
- `AustrianLawLean/SbgUIG/Anlagen.lean:413-417` (§ 10 Abs 7, § 12 Abs 4–7): „nicht Teil dieses Pakets“. Vorschlag: z. B. „Befugnis der Behörde zur Schließung; Voraussetzungen sind Wertungen, keine Frist der Partei“.
- `AustrianLawLean/ForstG/Feststellung.lean:102` (§ 5 Abs 1): „Anlass und Antragsberechtigte“. Der Satz hat eine eigene Rechtsfolge: „so hat die Behörde von Amts wegen oder auf Antrag eines gemäß § 19 Abs. 1 Berechtigten ein Feststellungsverfahren durchzuführen“. Wer antragsberechtigt ist, ist nirgends abgebildet. Vorschlag: modellieren (Antragsberechtigung nach § 19 Abs 1 als Eingabe genügt) oder den Grund so benennen.

## K4

1. `site/beitraege/befunde/APneu.md:93`: „die Bibliothek antwortet dort mit „offen““ sagt etwas über das Projekt (PAKET § 6). Vorschlag: „Ob die Strafdrohung in diesen Fällen greift, ist damit offen.“
2. `APneu.md:91` (Tirol): Die Ausnahme für Gemeinden unter 100 Bediensteten fehlt (§ 56 Tir. GlBG; Satz in `TirGlBG/Entgelttransparenz.lean:145`). Ergänzen: „nicht in Gemeinden mit weniger als 100 Bediensteten“.
3. `ForstG/Waldbrandkosten.lean:16`: „Funktionen geben für ein Waldbrandereignis vor diesem Tag `none`“ gilt nicht für `lhAntragRechtzeitig` und `anrufungMoeglich` (Zeile 190, 197; kein Brandtag als Eingabe). Satz einschränken. Das ist auch Punkt 8 des mitgelieferten Reviews, nicht ganz erledigt.
4. `ForstG/Wald.lean:58` und `Waldboden.lean:44, 66`: „Feststellung (§ 5) nicht modelliert“ ist überholt. Auf `ForstG.Feststellung` verweisen.
5. `Fragen/ForstgVerfahren.lean:25`: „Darf ich bauen? Ja“ kann als Gesamtfreigabe gelesen werden. Vorschlag: „Nach dem Forstgesetz ja: ... Ob Bewilligungen nach anderen Gesetzen (etwa Naturschutz) nötig sind, ist damit nicht gesagt.“
6. `Fragen/EntgelttransparenzTirol.lean:49`: „Sie sind seit 2026 Vertrauensperson“; die Regel verlangt das Amt am 12. 11. 2026. Vorschlag: „Sie waren am 12. November 2026 Vertrauensperson ...“.

## Fertige Texte für die Fehlerseiten

`site/fehler/sbg-uuig-45-abs-1-verweise-37-38.md`

```markdown
---
titel: Salzburg, Umweltschutzgesetz § 45 Abs 1 Z 1 und 2 verweisen auf die falsche Ziffer
bestimmung: § 45 Abs 1 Z 1 und 2 Salzburger Umweltschutz- und Umweltinformationsgesetz
art: Verweis auf das falsche Ziel (Fehler im Landesgesetzblatt)
issue: keines
modul: AustrianLawLean/SbgUIG/Strafen.lean
kurz: Die Strafbestimmung nennt für die Information beim eingetretenen Schaden und für die Vermeidungsmaßnahmen jeweils die Z 2; gemeint ist offenbar die Z 1.
---

## Wortlaut vorher und nachher

§ 45 Abs 1 Z 1 (`LSB40011640`): „entgegen seiner Verpflichtung gemäß § 37 Abs. 1 Z 2 oder § 38 Abs. 1 Z 2 die Behörde nicht, nicht wahrheitsgemäß, nicht vollständig oder nicht unverzüglich über alle bedeutsamen Aspekte des Sachverhalts informiert;“

§ 45 Abs 1 Z 2: „entgegen § 37 Abs. 1 Z 2 nicht unverzüglich alle erforderlichen Vermeidungsmaßnahmen ergreift;“

Derselbe Wortlaut steht schon in LGBl. Nr. 45/2010.

## Was ungereimt ist

Nach § 38 Abs 1 ist die Information die Z 1; die Z 2 verlangt Vorkehrungen (die § 45 Abs 1 Z 4 eigens erfasst). Nach § 37 Abs 1 sind die Vermeidungsmaßnahmen die Z 1; die Z 2 ist die Information. Nur der Verweis auf § 37 Abs 1 Z 2 in der Z 1 passt.

## Aussage der Materialien

Nicht gelesen.

## Was das Modell tut

Für die Information beim eingetretenen Schaden und für die unterlassenen Vermeidungsmaßnahmen ist der Strafrahmen `offen`.
```

`site/fehler/sbg-uuig-15-abs-1-z-4-verweis-10-abs-2.md`

```markdown
---
titel: Salzburg, Umweltschutzgesetz § 15 Abs 1 Z 4 verweist für die Anpassung noch auf § 10 Abs 2
bestimmung: § 15 Abs 1 Z 4 Salzburger Umweltschutz- und Umweltinformationsgesetz
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/SbgUIG/Strafen.lean
kurz: Strafbar ist, wer die Anpassung „gemäß § 10 Abs 2“ nicht vornimmt; die Anpassungspflicht steht seit 7. 4. 2021 in § 10 Abs 2b, Abs 2 regelt die Überprüfung durch die Behörde.
---

## Wortlaut vorher und nachher

§ 15 Abs 1 Z 4 (`LSB40024894`): „... oder die Anpassung gemäß § 10 Abs 2 nicht oder nicht fristgerecht vornimmt;“

§ 10 Abs 2 Satz 1 heute (`LSB40024885`): „Innerhalb von vier Jahren nach der Veröffentlichung von BVT-Schlussfolgerungen ... hat die Bezirksverwaltungsbehörde die Genehmigung zu überprüfen ...“

§ 10 Abs 2b: „Der Inhaber oder die Inhaberin einer Anlage hat regelmäßig, jedenfalls innerhalb von vier Jahren ... die erforderlichen Anpassungsmaßnahmen an den Stand der Technik zu treffen.“

## Was ungereimt ist

§ 10 Abs 2 verpflichtet nur die Behörde. Die Novelle LGBl. Nr. 33/2021 hat die Anpassungspflicht in Abs 2b gefasst und § 15 Abs 1 nur in der Z 7 geändert.

## Aussage der Materialien

Nicht gelesen.

## Was das Modell tut

Für die unterlassene Anpassung ab 7. 4. 2021 ist der Strafrahmen `offen`.
```

## Übersichtsseiten (Vorschläge)

1. Aufbewahrung: die Zeilen aus K3-2.
2. Beträge: Waldbrand-Pauschaltarife (K3-1).
3. Meldepflichten/Fristen: Wahlergebnis der Waldbrand-Bekämpfungs- bzw. Forstgenossenschaft an die Behörde binnen vier Wochen (§ 70a Abs 4 Satz 3 ForstG).
4. Schaden und Verjährung: Verjährung der Ersatzansprüche wegen forstschädlicher Luftverunreinigung, 3 bzw. 30 Jahre (§ 55 Abs 1 ForstG).
5. Fristen: keine weitere nötig. `ersteStatistikRechtzeitigTir` ist eine Behördenfrist, `antragPruefnummerRechtzeitig` ist 2017 abgelaufen.

Die acht neuen Fristenzeilen stimmen mit dem Gesetz überein (Salzburg mit dem Vorbehalt K2-2).

## Fragen

Nützlich: Forststraße, „ist das noch Wald“, Tiroler Gehaltsfragen, Umweltschaden (Ersatz, Verkehrswert). Entbehrlich: die Herstellerfragen aus Wien (Holzofen, Pellets klein und Teillast, Durchlauferhitzer, Unterlagen). Alle sechs Tiroler Fragen nennen den Personenkreis. Die Ich-Form ist kein Fund.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| ForstG `waldImZeitraum`, `feststellung`, `meldungRechtzeitig`, `stand` | §§ 5, 64 | stimmt. `waldImZeitraum` speist `feststellung` nicht (dort Wertung) |
| ForstG `bestellungRechtzeitig`, `forstorganMeldung` | § 115 | stimmt (Lesart) |
| ForstG `klasse`, `dauer`, `art`, `abgeltung`, `schadloshaltung`, `antragRechtzeitig`, `lhAntragRechtzeitig`, `anrufungMoeglich`, `antragsteller` | §§ 41a, 179 Abs 11 | stimmt; Betrag fehlt (K3-1) |
| ForstG `anspruch`, `abloesung`, `anteil`, `auszahlungRechtzeitig`, `antragGerichtRechtzeitig`, `neufestsetzungRente`, `anspruchErhalten`, `unverjaehrt` | §§ 31, 53, 55, 57 | stimmt |
| ForstG Genossenschaft | §§ 70 Abs 5, 70a | stimmt |
| Tirol `entgeltgefaelleTir`, `schwelle5Tir`, `entgeltbewertungTir`, `abhilfeAusBerichtTir`, `erhebungUnzulaessigTir`, `fehltInAusschreibungTir`, `informationspflichtTir`, `auskunftswegTir`, `statistikJahrTir`, Organe | §§ 5, 7, 11a, 11b, 11e, 28, 47, 53, 54, 56, 88 | stimmt (Gefälle nach unten ab 5 %: offen als Lesart); in Kraft 12. 11. 2026 |
| WHLKG Grenzwerttabellen | §§ 4, 5 | Zahl für Zahl richtig, samt Fußnoten und Formeln |
| WHLKG Nachweise, Teillast, Pufferhinweis, Unterlagen, Datenblatt | §§ 6, 7, 10, 11, 11d, 11f | stimmt; Aufbewahrung siehe K3-2 |
| WHLKG Prüfberechtigte | §§ 27, 28, 31 | stimmt |
| S. UUIG `erfasstNachAbs1`, `anwendbar`, `aenderung`, `aenderungErreicht` | §§ 1 bis 3 | stimmt |
| S. UUIG `anzeigeRechtzeitig`, `stellungnahmeRechtzeitig`, `auslandsfristZulaessig`, `genehmigung` | §§ 3 bis 6 | stimmt |
| S. UUIG `bodenueberwachungHoechstabstand`, `zukunftstechnikDauerZulaessig` | §§ 7, 8 | stimmt |
| S. UUIG `mitteilungRechtzeitig`, `ueberpruefungsfristOffen`, `anpassungRechtzeitig`, `zusaetzlichZuUeberpruefen` | § 10 | stimmt |
| S. UUIG `berichtRechtzeitig`, `inspektionsHoechstabstand`, `nachpruefungsfristOffen`, `berichtsfristOffen`, `rechtsmittelEingeraeumt` | §§ 4, 12, 13 | stimmt; die Fassung des § 12 vor 2021 (31. Mai) nicht gelesen |
| S. UUIG `strafe15`, `strafe45` | §§ 15, 45 | Rahmen stimmen; Verweisfehler offen, richtig |
| S. UUIG Umweltschaden (`tatbestand35`, Ausschluss, `abschnitt4`, Information, Ersatz, Kosten, `berechtigt`, Erklärung) | §§ 35 bis 40, 42, 43, 52 | stimmt; „kann“ nicht als Anspruch |

## Stichprobe der als behoben geführten Punkte (ForstG-Review)

Behoben: 1 (`anspruchErhalten` mit `heute`), 2 (`funktionsdauerEnde`), 3 (Eigenschutz-Frage), 4 (Frage „bei einer Wahl“), 5 (Antragsfrist § 115), 7 (`inKraft`), 13, 18 (unmögliche Eingabe). Nicht ganz behoben: 8 (siehe K4-3).

## Werkzeuge und stand/

`vorpruefung.py`: 3 Hinweise (nicht verlinkte Funktionen, siehe oben). `hinweise.py`: 0 Fehler, 1 belangloser Hinweis (`ziviltechnik_keine_inspektion`). `zitate.py --offline`: ohne Befund, aber ein Teil der Dokumente lag beim Lauf nicht im Zwischenspeicher. `kernlogik.py`: keine harten Verstöße. In stand/ ging nichts verloren; die auch von NÖ verwendete Gesetzesnummer 20001057 liegt in getrennten Dateien.

## Nicht geprüft

- Zitierte Entscheidungen (VwGH/OGH/VfGH) nicht neu abgerufen.
- RL (EU) 2023/970 nicht im Wortlaut verglichen; Module anderer Länder nur überflogen.
- Ökodesign-Verordnungen nicht im Wortlaut.
- S. UUIG § 41 und § 42 Abs 5 nicht neu gelesen.
- Künftige Fassungen ab 1. 1. 2027 nicht gesondert gesucht.
- Wien: Es gibt eine Heizungs- und Klimaanlagen-Überprüfungsentgeltverordnung 2026 (Entgelte, 100 % Zuschlag sonntags und nachts); sie betrifft die Überprüfung, nicht dieses Paket, und fehlt im Repo.
