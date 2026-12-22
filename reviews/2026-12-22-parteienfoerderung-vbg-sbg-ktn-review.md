# Review PR #1234: Parteienförderung Vorarlberg, Salzburg, Kärnten

Inoffiziell, keine Rechtsauskunft. Stand des Zweigs `pr-1234` (`origin/main...HEAD`), 22. 12. 2026. Nichts geändert.
Normtexte direkt aus dem RIS geladen (`/Dokumente/Landesnormen/<Nr>/<Nr>.html`): Vbg §§ 1, 1a, 2, 3, 4, 5, 6, 12, 14; Sbg §§ 1, 2, 3, 4 (bis/ab 2027), 5, 6, 16; Ktn §§ 1 bis 5.

**Gesamtbild:** Beträge, Faktoren, Schwellen, Fristtage, Wochentage und Rechenbeispiele stimmen am geltenden Text; die wörtlichen Zitate stimmen. Kein K1. Vor dem Merge: Befunde 1 bis 3.

## Befunde

### K2

**1. Kärnten: „der Anspruch erlischt erst, wenn …“ ist falsch.** `AustrianLawLean/Fragen/LandesParteienfoerderung.lean:56-57` (`ktn_bericht_16_juni_verspaetet`).
Norm § 4 Abs 5 K-PFG: „Kommt eine Landtagspartei ihren Verpflichtungen nach Abs. 4 bis zum Ende des der Förderung folgenden Kalenderjahres nicht nach **oder hat das Ergebnis der Überprüfung zu schwerwiegenden Beanstandungen geführt**, so erlischt für das der Überprüfung folgende Kalenderjahr der Anspruch auf die Landesförderung.“
Die Antwort macht aus einem von zwei Gründen eine notwendige Bedingung: Auch bei rechtzeitigem Bericht erlischt der Anspruch bei schwerwiegenden Beanstandungen.
Vorschlag: „… ruhen die Überweisungen (§ 2 Abs 4); der Anspruch für ein Kalenderjahr erlischt, wenn die Pflicht bis zum Ende des Folgejahres nicht erfüllt ist oder die Prüfung zu schwerwiegenden Beanstandungen geführt hat (§ 4 Abs 5, nicht modelliert).“

**2. Vorarlberg: Anwendungsbereich der Wahlwerbungsgrenze fehlt.** `AustrianLawLean/VbgPFG/Foerderung.lean:134-145` (`wahlwerbungInnerhalbGrenze`, `rueckzahlungWahlwerbung`) und Kopf.
Norm § 1 Abs 1 lit a: „die Beschränkung der Wahlwerbung der Parteien bei Landtagswahlen (1a. Abschnitt), **soweit diese Förderungen nach diesem Gesetz erhalten oder in der kommenden Landtagsperiode in Anspruch nehmen**“.
Weder Eingabe noch Annahme: Für eine Partei ohne Förderung meldet das Modell „nicht innerhalb der Grenze“ und eine dreifache Rückzahlung. § 1 steht nur als „§ 1 Abs 5“ unter „Nicht modelliert“ („§ 1 bis § 1d“ meint dort §§ 1b bis 1d samt Bericht).
Vorschlag: als Annahme in Kopf und beiden Docstrings (oder Eingabe `foerderungsbezug`); im Docstring auch „Aufwand zwischen Stichtag und Wahltag (§ 1a Abs 1, § 1 Abs 5)“; § 1 in Fassung und `stand/`.

**3. Fristen: Einlangen oder Postaufgabe ist nicht gesagt, das Ergebnis danach ist „nein“.** `VbgPFG/Foerderung.lean:128-132`, `SbgPFG/Foerderung.lean:103-108`, `KtnPFG/Foerderung.lean:113-115`; Köpfe: nur „Antrags- und Übermittlungstage sind als gültige Kalendertage vorausgesetzt“.
Normen: „einzubringen“ (Vbg § 4 Abs 1), „zu beantragen“ (Sbg § 3 Abs 2), „zu übermitteln“ (K § 4 Abs 4). Ob die Tage des Postlaufs zählen (§ 33 Abs 3 AVG), hängt an derselben offenen Frage wie die Verschiebung (verfahrens- oder materiellrechtliche Frist); das Modul lässt Abs 2 offen, wählt zu Abs 3 aber still eine Seite, wenn das Datum der Zugang ist.
Vorschlag: die Daten als Tag des Einlangens bezeichnen und als Lesart/Annahme „Postlauf nicht berücksichtigt“ ausweisen.

Zur Verschiebung selbst: „dazwischen offen“ über `rechtzeitigMitOderOhneVerschiebung` ist ehrlich und nutzt die Bausteine. Vbg und Sbg entscheiden mit Bescheid (Vbg § 4 Abs 2, Sbg § 5 Abs 1), also AVG-Verfahren; die Fristen sind aber dem Wortlaut nach eher materiellrechtlich („bei sonstigem Verlust des Anspruchs“), und die Kärntner Berichtspflicht ist gar kein Antrag in einem Verfahren. Ob § 33 Abs 2 AVG greift, sagt der Text nicht.

**4. `anteilZaehler`: Docstring nennt eine Voraussetzung, die der Code nicht prüft.** `VbgPFG/Foerderung.lean:116-118`: „nur der Zähler … (für anspruchsberechtigte Parteien, § 2)“, Code `rest * p.stimmen` ohne `anspruch p` (anders als `sockel`). Eine Partei ohne Wahlvorschlag oder mit 0 Abgeordneten erhält einen positiven Zähler; § 3 Abs 3 verteilt nur auf „alle Parteien nach § 2“.
Vorschlag: `if anspruch p then rest * p.stimmen else 0` (Monotonie dann mit Hypothese), oder „setzt voraus, rechnet nicht nach“.

### K3

**5. Vorarlberg-Sockel wäre rechenbar.** `VbgPFG/Foerderung.lean:44-45` und `:112-114`. § 3 Abs 2: „Sockelbetrag in Höhe von 130.000 Euro; dieser Betrag ändert sich im selben Verhältnis wie sich der Gesamtbetrag nach Abs. 1 im Verhältnis zum Gesamtbetrag des Jahres 2012 ändert.“
Nicht aus dem Gesetz ableitbar sind nur die beiden Budgetzahlen. Die Regel samt 130 000 ist modellierbar (AGENTS.md: „eine Rechenregel ist modellierbar“); derzeit kommt 130 000 in keiner Definition und keinem Satz vor, nur in Prosa und einem `example` mit frei gewähltem Argument.
Vorschlag: `sockelCent (gesamt gesamt2012)` mit 13 000 000 · gesamt / gesamt2012 (Rundung als Lesart). Ebenso möglich: Rest = Gesamtbetrag − Summe der Sockel (§ 3 Abs 3).

**6. Salzburg-Wertsicherung und Kärntner Kürzung sind Rechenregeln, nur „nicht modelliert“.**
Sbg § 4 Abs 4 (ab 2027): VPI Mai des vor- und zweitvorhergegangenen Jahres, „auf eine Dezimalstelle genau“, Rundung auf 10 Cent, mit den Indexwerten als Eingaben rechenbar. Der *Ausgangsbetrag* eines Jahres bleibt wegen der Aussetzungen (§ 16 Abs 7, 10) zu Recht Eingabe; das sagt das Modul deutlich.
K § 3 Abs 6a: aliquote Kürzung mit Gesamtsumme und Höchstrahmen als Eingaben rechenbar (für den Höchstrahmen gibt es `PartG.Foerderung.rahmenEingehalten`). Kann als Nacharbeit folgen.

**7. Die Fristen für neu vertretene Parteien sind rechenbar.** Vbg § 4 Abs 1: „innerhalb von zwei Monaten nach Konstituierung des neuen Landtages“ (`rechtzeitig … true` ist immer `.offen`, auch Jahre später, `VbgPFG/Foerderung.lean:130`); Sbg § 3 Abs 2 Satz 2: „wenn er binnen drei Monaten ab dem Wahltag … einlangt“ (`SbgPFG/Foerderung.lean:108`). Mit Konstituierungs- bzw. Wahltag als Eingabe über die Fristbausteine modellierbar.

**8. Mutationsprüfung: zwei Lücken.** Vbg 42/42 getötet, Sbg 21/22, Ktn 22/28.
- `SbgPFG/Foerderung.lean:108`: `.offen` → `.ja` für neu vertretene Parteien überlebt; `sbgAntragsfrist_neu_vertreten` sagt nur `≠ .nein`. Vorschlag: `rechtzeitig 2027 ⟨2026, 9, 3⟩ true = .offen`.
- `KtnPFG/Foerderung.lean:85-111`: `sockelACent`/`sockelBCent` (±1, A↔B vertauscht) überleben im Modul; gebunden sind sie nur durch `ktn_ein_mitglied_695000` in `Fragen/`. Vorschlag: Beispiel im Modul `jahresbetragVorKuerzungCent ⟨true, 0, 0⟩ = some 46000000`.

**9. Tragende Fassungen fehlen im Rechtsstand.** `stand/Sbg-PFG-10000389.json` ohne § 16 (`LSB40030174`), auf dem die Lesart zur Wertsicherung, der Befund und „seit Beginn der 16. Gesetzgebungsperiode“ beruhen; `stand/K-PFG-10000130.json` ohne § 2 (`LKT40008806`, Frage zum Bericht) und § 1 (`LKT40011625`). AGENTS.md: „Jede zitierte RIS-Fassung steht im Rechtsstand in `stand/`“. Vorschlag: Einträge und Dokumentnummern im Kopf ergänzen.

### K4

**10.** `SbgPFG/Foerderung.lean:94`: Feld `mitglieder` sagt „Mitglieder des Landtages, die in einem Wahlvorschlag der Partei enthalten waren“; § 4 Abs 3 verlangt „je **ihr zugehörigem** Mitglied … das in einem ihrer Wahlvorschläge … enthalten war“ (Kopf hat es richtig).

**11.** `site/befunde.md:528`: „Salzburg gibt jeder Landtagspartei denselben, wertgesicherten Sockel und je Mitglied das 1,11-Fache dazu“. Nach § 4 Abs 2a erhält ihn bei Mehrfachmitgliedschaft nur eine Partei; „je Mitglied“ meint nur die im Wahlvorschlag enthaltenen. Kein Lean-Satz genannt, obwohl es welche gibt (`vbgSockel_grenze`, `jahresbetrag_je_mitglied`).

**12.** `Fragen/LandesParteienfoerderung.lean:37-39` (363 699 Euro „im Jahr“): Vorbehalte nennen § 4 Abs 2a, 4, 5, nicht § 5 Abs 2 (geringerer Jahresbetrag auf Antrag) und § 6 Abs 5 (Verminderung um das Doppelte/Dreifache). Auch der Modulkopf nennt § 6 Abs 5 nur pauschal („§ 5 bis § 14 (… Rückzahlung …)“). Vorschlag: „gebührt nach § 4“ statt „sind das im Jahr“ und beide nennen.

**13.** `stand/Sbg-PFG-10000389.json`: Kurzname „Sbg. PFG“; das RIS führt „S.PartfördG“ (vgl. S.SHG). Verzeichnisname `SbgPFG` und Dateiname prüfen/angleichen oder so lassen; Geschmacksfrage.

## Land × Regel

| Land | Regel | Ergebnis |
|---|---|---|
| Vbg | Anspruch § 2 Abs 1 (Wahlvorschlag, ≥ 1) | stimmt |
| Vbg | Sockel ≥ 3 (0, 2, 3) | stimmt; Betrag als Eingabe: Befund 5 |
| Vbg | Anteil § 3 Abs 3 (nur Zähler) | Befund 4 |
| Vbg | 30. 9. Förderjahr, Verschiebung offen | stimmt; Befunde 3, 7 |
| Vbg | 90 % / Rest (§ 4 Abs 2 Satz 2), Cent abgerundet als Lesart | stimmt |
| Vbg | 2,85 Euro je Wahlberechtigtem | Betrag stimmt; Befund 2 |
| Vbg | Rückzahlung lit a (dreifach), lit b (≤ 10 %) | stimmt (Grenzen exakt); lit a: Befund 2 |
| Vbg | § 14 Abs 4, Wahljahr § 5 als Annahme | stimmt |
| Sbg | 112 950 €, 1,11-fach, 363 699 € | stimmt; Befunde 10 bis 12 |
| Sbg | ohne Vertretung `none` | stimmt |
| Sbg | 1. 9. des Vorjahres; Satz 2 nie „nein“ | stimmt; Befunde 3, 7, 8 |
| Sbg | § 4 ab 1. 1. 2027 (`LSB40030177`, Abs 1 bis 3 wortgleich), § 16 Abs 6, 7, 10 | stimmt; Befunde 6, 9 |
| Ktn | 100 000 / 360 000 / 7 / 40, Jännerentgelt, 695 000 € | stimmt; Befund 8 |
| Ktn | vor Kürzung, ohne Wahljahr | ausgewiesen; Befund 6 |
| Ktn | 15. 6. Folgejahr | stimmt; Befunde 1, 3 |

Weitere Punkte ohne Fund: keine Doppelung (PartG-Module behandeln die Bundesförderung), keine zwei Eingaben zur selben Tatsache, Einheiten (Cent, Hundertstel Cent) stimmig, `rueckzahlung_null_gdw` ist auf lit a beschränkt, Satznamen eindeutig, `site/build.py` (Gruppe 7) und `site/module.md` passen, Verzeichniskürzel im Projektstil.

Werkzeuge: `lake build --wfail` der Fragen samt drei Modulen grün; `zitate.py` OK; `hinweise.py` 0/0; `kernlogik.py` 0 harte Verstöße (2 Warnungen in anderen Dateien); `stellen.py` greift nicht (keine Stellen-Tags). Mutationskopien gelöscht.

## Nicht geprüft

- VfGH E 1406/2016 und G 62/2017: nicht im Zwischenspeicher, Aussagen im Modul nicht geprüft. Ebenso VfGH B 1302/2013, G 255/07, VwGH Ra 2019/03/0003, 2009/04/0034, die LVwG-Entscheidungen, die Angabe „Rechtssätze gelesen“ und die Vollständigkeit der Suche.
- EGVG, § 33 AVG samt Rechtsprechung zu materiellrechtlichen Fristen, EuFrÜb (Art 5) auf diese Fristen: nicht gelesen.
- Hashes in `stand/`, Webseitenbau, Gate, Vollbau, `Axioms.lean`.

## Behebung

22. 12. 2026, Befunde am Normtext (RIS) geprüft.

1. Behoben: die Antwort in `Fragen/` nennt beide Erlöschensgründe des § 4 Abs 5 K-PFG (nicht modelliert) und das Ruhen nach § 2 Abs 4.
2. Behoben: Eingabe `erfasst` (§ 1 Abs 1 lit a Vbg) in `wahlwerbungInnerhalbGrenze` und `rueckzahlungWahlwerbung`; § 1 in Fassung, Zitaten und `stand/`.
3. Behoben: Daten sind Tage des Einlangens; Postlauf nicht berücksichtigt, als offen ausgewiesen (keine Aussage zur Natur der Frist).
4. Behoben: `anteilZaehler` ist ohne Anspruch null; Monotonie mit Hypothese, neuer Satz `vbgAnteil_ohne_anspruch`.
5. Behoben: `sockelbetragCent` rechnet 130 000 Euro mal Gesamtbetrag durch Gesamtbetrag 2012 (abgerundet als Lesart; `none` bei Gesamtbetrag 2012 gleich 0).
6. Offen: die Salzburger Wertsicherung legt Ausgangsbasis und Verkettung nicht eindeutig fest; die Kärntner Kürzung bräuchte die Summen aller Landtagsparteien und den Höchstrahmen nach dem PartG (nicht nur klein). Beides Nacharbeit.
7. Behoben: Zweimonatsfrist (Vbg) und Dreimonatsfrist (Sbg) über `Datum.plusMonate` und `rechtzeitigMitOderOhneVerschiebung`. Neue Lesart Vbg: Zweimonatsfrist versäumt, 30. September eingehalten ist offen.
8. Behoben: Mutation Vbg 67/67, Sbg 29/29, Ktn 28/28 getötet (ungültig 4, 2, 2).
9. Behoben: `stand/` um Vbg § 1, Sbg §§ 5, 6, 16 und K §§ 1, 2 ergänzt, Dokumentnummern in den Köpfen.
10. Behoben: Docstring von `mitglieder` folgt § 4 Abs 3.
11. Behoben: `site/befunde.md` nennt Mehrfachmitgliedschaft, Wahlvorschlag und zwei Lean-Sätze.
12. Behoben: die Frage spricht von „gebühren nach § 4“ und nennt § 5 Abs 2 und § 6 Abs 5 (am Text geprüft).
13. Belassen: `kurz` ist der interne Name im Rechtsstand, gleich gebaut wie „Vbg. PFG“; eine Umbenennung ändert inhaltlich nichts.

VfGH E 1406/2016 und G 62/2017 (Rechtssätze am 22. 12. 2026 mit `tools/ris.py judikatur` gelesen): die Aussagen im Salzburg-Modul tragen; ergänzt wurden
die mitaufgehobene Wortfolge „und 3“ in § 16 Abs 5, der Gleichheitssatz als Grund und die Rückwirkung.

## Gate

22. 12. 2026, Stand 03e26b7b: alle 18 Prüfungen grün, Negativkontrollen 31 von 31 abgelehnt.
