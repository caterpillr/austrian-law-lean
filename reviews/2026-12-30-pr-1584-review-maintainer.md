# Review PR #1584 (MMHmG/MABG, ADBG 2021, Salzburger Wettunternehmergesetz), 30. Dezember 2026

**Funde:** K1: 4 · K2: 1 · K3: 4 · K4: 3. **Vor dem Merge zu beheben: K1-1 bis K1-4.** Inoffiziell, keine Rechtsauskunft.

Alle vier K1 haben eine Ursache: Das **ADBG 2027 (BGBl. I Nr. 132/2026, ausgegeben am 28. Dezember 2026)** kommt im PR nicht vor.
§ 35: „Dieses Bundesgesetz tritt mit 1. Jänner 2027 in Kraft. Zugleich tritt das Anti-Doping-Bundesgesetz 2021 – ADBG 2021,
BGBl. I Nr. 152/2020, außer Kraft.“ Das konsolidierte RIS zeigt zum 2. Jänner 2027 noch die alten Paragraphen; der Text oben ist
aus der authentischen Kundmachung.

Übergang (§ 36): (1) am 31. 12. 2026 anhängige Verfahren richten sich nach dem Recht zur Tatzeit, außer das neue ist günstiger;
(2) „Verfahren wegen Verstößen gegen das ADBG 2021 … richten sich nach den zum Zeitpunkt des Verstoßes gültigen
Verfahrensbestimmungen, es sei denn …“ günstiger. Die alten Verfahrenswerte bleiben also für Verstöße bis 31. 12. 2026 richtig.
Für Verstöße, Anträge und laufende Pflichten ab 1. 1. 2027 gilt das neue Gesetz.

Vorschlag für alle vier: je Funktion eine Datumsweiche (Verstoß, Antrag oder Stichtag ab 1. 1. 2027: neuer Wert oder `offen`),
Modulköpfe unter „Geltungsbeginn“ um das Außerkrafttreten ergänzen, Fragen, Fristenzeilen und Befund umschreiben.

## K1

### K1-1 Überprüfungsfrist: 21 Tage statt vier Wochen
`AustrianLawLean/ADBG/Verfahren.lean` (`begehrensfristTage` = 28, `begehrenRechtzeitig` prüft nur „Verstoß ab 2021“);
`Fragen/AntiDopingVerfahren.lean` (`frage_ueberpruefung_frist`, Verstoß 1. 1. 2027); `Alltagsfristen/ADBG.lean`;
`site/beitraege/fristen/ADBG.md` („Verstöße ab 2021 | 4 Wochen“); `site/beitraege/befunde/APneu.md` („Doping: vier Wochen“).

§ 21 Abs 1 ADBG 2027: „… können die Parteien gemäß Abs. 2 innerhalb von 21 Tagen ab Zustellung deren Überprüfung durch die USK
begehren.“ Ebenso § 12 Abs 7 (Ausnahmegenehmigung nicht gewährt) und § 19 Abs 1 (Kostenbestimmung).

Folge: Verstoß 2027, Zustellung 3. März 2027: Ende 24. März. Das Modell sagt bis 31. März `ja`. Versäumte Frist.
Vorschlag: ab Verstoß 1. 1. 2027 21 Tage; Zeile „4 Wochen (Verstöße bis 31. 12. 2026), 21 Tage (ab 2027)“; Befund ebenso.

### K1-2 Wirkung der Ausnahmegenehmigung: andere Ziffern
`ADBG/Ausnahmegenehmigung.lean` (`ausnahmeSchliesstVerstossAus`: Z 1, 2, 3, 6; Satz `ausnahme_nur_ziffern`);
`Fragen/AntiDopingVerfahren.lean` (`frage_ausnahme_kontrolle`).

§ 1 Abs 3 ADBG 2027: „Ein Verstoß gegen Anti-Doping-Regelungen gemäß Abs. 2 Z 1, 2, 6 sowie 8 liegt nicht vor, soweit eine
medizinische Ausnahmegenehmigung gemäß § 12 vorliegt oder nachträglich gewährt wird.“

Folge: Stichtag 2027, Ziffer 3: Modell und Antwort („Verabreichung … ausgeschlossen“) geben Entwarnung, die Z 3 steht nicht mehr
in der Aufzählung. Für Z 8 sagt das Modell `nein`, obwohl die Genehmigung wirkt. Ziffernfolge des neuen Abs 2 vor dem Rechnen
neu vergleichen.

### K1-3 Rückkehr nach dem Laufbahnende nur noch für das Topsegment
`ADBG/Pflichten.lean` (`rueckkehrNachLaufbahnende`, Eingabe `warImTestpool`); `frage_rueckkehr_testpool`.

§ 25 Abs 8 ADBG 2027: „Sportlerinnen und Sportler, die zum Zeitpunkt der Beendigung der aktiven Laufbahn dem Topsegment des
Nationalen Testpools gemäß § 9 Abs. 4 angehört haben, haben sechs Monate vor dem ersten … Wettkampf die Wiederaufnahme …
zu melden …“

Folge: Die Frage (2027, „im Nationalen Testpool“) verneint den Start auch für das Basissegment, das § 25 Abs 8 nicht nennt.
`startNachSperreVorlauf` steht jetzt in § 25 Abs 9; auch das Verbot während Suspendierung und Sperre (Abs 10) ist neu gefasst.

### K1-4 Weitere Werte, die ab 2027 falsch ausgegeben werden
| Funktion | im PR | ADBG 2027 |
|---|---|---|
| `aeusserungRechtzeitig` | 4 Wochen | § 18 Abs 4: zwei Wochen ab Einleitung (zu spät als `ja`) |
| `ersterSchrittRechtzeitig` (Rechtskommission) | 6 Wochen ab Einleitung | § 18 Abs 7: acht Wochen ab Einbringung des Prüfantrages |
| `uskHoechstdauerTage` `.kostenbestimmung` | 84 Tage | § 21 Abs 10 Z 2: acht Wochen; `.versaeumnis` wird in Abs 10 nicht mehr genannt |
| `kostenersatzCent`, `antragszeit` | 95 Euro, kein freiwilliger Vorab-Antrag | § 12 Abs 2: Nationale Sportler (§ 2 Z 26 lit a bis c) können vorab gegen 360 Euro beantragen |
| `quartalsangabeNoetig` | Z 4 = Zeitfenster; Basis Z 1 bis 3 | § 25 Abs 3: Z 1 = Zeitfenster; Abs 4 Basis: „Abs. 3 mit Ausnahme der Z 1“; Meldung bis 15. 3., 15. 6., 15. 9., 15. 12. |
| `informationDarfUnterbleiben*`, `offenlegungsZiffern` | [3, 9, 10, 11] | § 19 Abs 3, § 21 Abs 14: individuelle Abwägung im Gesetz; Ziffern 7 bis 9 und 11 |

Auch die Zitate in den übrigen Fragen (§§ 23, 24, 25, 12 ADBG 2021) stimmen ab 2027 nicht mehr; die Ergebnisse zu Kostendeckel
(6 500 Euro, § 21 Abs 7 neu) und zur Betreuersperre (§ 24 Abs 2 Z 1 neu) bleiben nach Stichprobe gleich.
Die schon auf main vorhandenen `ADBG/Fristen.lean` und `Fragen/AntiDoping.lean` kennen das neue Gesetz ebenfalls nicht
(nicht Teil dieses PR, eigenes Folgepaket; § 20 ADBG 2027: zehn Jahre).

## K2

### K2-1 `heilmasseurTaetigW`: Name und `ja` sagen mehr als geprüft wird
`MMHmG/Ergaenzung.lean` (`heilmasseurTaetigW`). Geprüft wird die Berechtigung nach § 36 bzw. § 84 Abs 7. Nicht geprüft: ärztliche
Anordnung, Form nach § 45, bei freiberuflicher Ausübung Meldung und Nichtuntersagung (§ 46 Abs 1 und 2: „… die freiberufliche
Berufsausübung … zu untersagen, sofern eine oder mehrere Voraussetzungen … nicht vorliegen“).
Vorschlag: umbenennen (`heilmasseurBerechtigtW`) oder im Docstring: „`ja` heißt Berufsberechtigung, nicht Zulässigkeit der
konkreten Tätigkeit“.

## K3

1. **Stellen ohne Zuordnung im ADBG.** `tools/stellen.py --streng` über die geänderten Module meldet nach dem Holen der Texte
   28 Fehler, alle ADBG (z. B. § 1 Abs 3 Satz 2, § 10 Abs 2 Satz 1, § 12 Abs 1 Z 1 bis 5, § 20 Abs 5 Satz 2 bis 8, § 21 Abs 1
   Satz 1, § 23 Abs 4 Satz 4 bis 8). Teils stehen sie nur in Prosa unter „Nicht modelliert“. Vorschlag: Schlüssel nachtragen.
2. **Scheinparameter.** `MMHmG/Ergaenzung.lean` `hoechststrafe (_t)`, `MABG/Ergaenzung.lean` `hoechststrafe (_t, _versuch)`,
   `ADBG/Verfahren.lean` `abschlussRechtzeitig (_verzoegerungTage)` (PAKET: „Keine Scheinparameter“). Zudem trägt das MMHmG den
   Schlüssel `p78/abs1`, rechnet Satz 2 („Der Versuch ist strafbar.“) aber nicht. Vorschlag: Parameter streichen, Versuch als
   `@nicht-modelliert` oder wie beim MABG benennen.
3. **§ 32b S.WuG ohne Personenkreis.** `SlbgWettUG/Bewilligung.lean` `zustellungFingiert` gibt `ja`, ohne dass die Person
   „Rechtserwerber und Beteiligte eines Verfahrens“ sein muss. Vorschlag: Eingabe oder ausgewiesene Annahme.
4. **§ 38 MABG ohne Verlust der Berechtigung.** `MABG/Ergaenzung.lean` `fachdienstTaetigW` gibt mit Bewilligung `ja`, ohne
   Eingabe oder Annahme dazu, ob die Berufsberechtigung oder die ausgestellte Berechtigung noch besteht.
   Vorschlag: Eingabe oder ein Satz „`ja` heißt, dass § 38 nicht entgegensteht“ samt dieser Annahme.

## K4

1. `frage_fortbildung_training`: Das Ergebnis `nein` gilt nur für einen Zeitraum, der ab 31. 12. 2029 endet; die Frage sagt
   „in fünf Jahren“. Vorschlag: „in den fünf Jahren bis Ende 2029“.
2. Amateurfußball (der wichtigste neue Salzburg-Punkt) hat keine Frage. Vorschlag: „Darf ein Wettbüro in Salzburg eine Wette auf
   ein Spiel der dritten Liga annehmen, in dem überwiegend Amateure spielen? Nein. …“ (§ 15 Z 7 S.WuG).
3. `karteVerwendbar` und `karteAusgebbar`: `ja` betrifft nur Angaben bzw. Alter und Personenbezug; eine Sperre (§ 21 Abs 7:
   Karten einzuziehen) bleibt außen vor. Bei `karteVerwendbar` steht das nur teilweise im Docstring.

## Geprüft und in Ordnung

- **§ 84 Abs 7 MMHmG:** VwGH 28. 6. 2005, 2005/11/0002 im Volltext gelesen. Er verlangt neben dem Leistungsnachweis die
  Voraussetzungen des § 84 Abs 1 oder 2 und stützt sich auf den VfGH (G 21/04). Entschieden zur Fassung mit 31. 12. 2007; seither
  hat sich nur dieses Datum (jetzt 2009) geändert, der Satz des Abs 7 entspricht der bereinigten Fassung. Die Lesart trägt.
- **EuGH C-474/24:** im BVwG-Erkenntnis W108 2250401-1 vom 30. 10. 2026 wiedergegeben (Urteil vom 14. 7. 2026, Spruchpunkt 3 mit
  Abwägung außerhalb der Ausnahmen). Der PR gibt das richtig wieder.
- **VwGH Ra 2024/02/0240:** Rechtssatz (Amateurspiele auch beim Fußball) und Entscheidungstext (U23-Ligen sind kein eigener
  Strang) bestätigt.
- **MMHmG/MABG/S.WuG ab 2027:** Volltextsuche in BGBl und LGBl ergab seit Juni 2026 keine Novelle.
- **Stichprobe „behoben“ (alle im Code):** `durchfuehrung` hängt an `spezialW`; `pruefung81`; `anerkennungW` offen statt nein;
  Gips-Antrag ab 25. 4. 2014; `verbandsantrag`; `verzichtet`; `nachSperreNichtAusgeschlossen`; Listen in § 7 S.WuG;
  `vollstaendig` bei § 21 Abs 8; Geschäftsbeziehung bei § 24l.
- **stand/:** nichts verloren (nur erweiterte Listen).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `fortbildungErfuellt`, `aufzubewahrenW` | MMHmG § 2 Abs 2, § 3 Abs 3 | stimmt |
| `heilmasseurTaetigW`, `gewerblichBefaehigt` | § 36, § 84 Abs 1, 2, 7 | stimmt (Abs 7 nach VwGH); Name: K2-1 |
| `aufschulungZulaessigW`, `...UmfangGenug`, `modulUmfangGenug` | § 84 Abs 1 bis 3, § 52 | stimmt |
| `spezialUmfangGenug`, `spezialBeginnZulaessig`, `auszubildendeNichtEntgegen` | §§ 69 bis 70a | stimmt (§ 69 verglichen) |
| `spezialW`, `durchfuehrung` | § 62 Abs 1 bis 4, §§ 67, 80, 81, 85 | stimmt |
| `elektroOhnePruefungW`, `lehraufgabenOhneAusbildungW` | §§ 81 Abs 5, 86 | stimmt |
| `fortbildungNichtEntgegenW`, `fortbildungLaeuftW` | § 44 Abs 1, 3, 6 | stimmt |
| `nachweisAktuell`, `untersagungsfristLaeuftW`, `berufssitzeZulaessig`, `formZulaessig` | §§ 45, 46 | stimmt |
| `dienstleisterNichtEntgegen`, `beginnDienstleistungW`, `bescheinigungAuszustellen` | § 46a | stimmt |
| `hoechststrafe` (MMHmG, MABG) | § 78; § 41 | Betrag stimmt; K3-2 |
| `drittlandGleichgestelltW`, `anerkennungW`, Fristen § 16 | MABG § 16 | stimmt |
| `ota…`, `trainingstherapie…`, `fachdienstFortbildung…` | §§ 26f, 29h, 38 Abs 10 | stimmt |
| `gipsAntragW`, `fachdienstTaetigW`, `sport…W` | §§ 36, 38, 40 | stimmt; K3-4 |
| ADBG (`Verfahren`, `Ausnahmegenehmigung`, `Pflichten`) | ADBG 2021 §§ 1, 12, 23 bis 25 (Stichprobe) | bis 31. 12. 2026 ohne Fund; ab 2027: K1 |
| `verboteneWette` | S.WuG § 15 Z 1 bis 12 | stimmt |
| `karte…`, `ausschlussPflicht`, `aufhebungMoeglich`, `zustimmungsfiktion` | §§ 20, 21, 40 Abs 2 | stimmt |
| `loeschbar`, `aufbewahrenNoetig`, `sorgfaltNoetig`, `uebergangsbetrieb` | §§ 16 Abs 4, 24l, 24c, 18 Abs 1 | stimmt |
| `ausschlussgrund`, `grundZ1/Z3/Mehrfach/Z9` | § 7 | stimmt |
| `befaehigungNachweis`, `befristungJahrestag`, `nachweisAktuell`, `auslandsNachweisNoetig` | §§ 10, 11 | stimmt |
| `weiterAusueben`, `erloschen`, `mussEntziehen`, `zustellungFingiert` | §§ 12 bis 14, 32b | stimmt; K3-3 |

## Fehlende Übersichtszeilen (Vorschläge)

1. Fristen: Doping ab 2027, Überprüfung binnen 21 Tagen ab Zustellung (§ 21 Abs 1, § 12 Abs 7 ADBG 2027).
2. Altersgrenzen: In Salzburg keine Wetten mit unter 18-Jährigen (§ 15 Z 12 S.WuG).
3. Meldepflichten: Wettunternehmen Salzburg, Ausscheiden des Betriebsleiters binnen einer Woche (§ 12 Abs 1 S.WuG).
4. Aufbewahren: Dokumentation der Masseure und Heilmasseure mindestens zehn Jahre (§ 3 Abs 3 MMHmG).
5. Fristen: Bei nicht untersagter freiberuflicher Aufnahme zählen Nachweise, die bei der Meldung höchstens drei Monate alt sind
   (§ 46 Abs 1 Z 2 und 3 MMHmG).

## Werkzeuge

`vorpruefung.py`: 4 Hinweise (Übersicht). `stellen.py`: 4 Fehler, alle BAO § 86 und nicht aus diesem PR. `--streng`: K3-1.
`hinweise.py`: 0 Fehler. `zitate.py --offline`: OK, 18 Dokumente ohne Text nicht geprüft. `kernlogik.py`: 0 harte Verstöße.
`doppelte-saetze.py`: ohne Meldung.

## Nicht geprüft

Kein Bau, keine Mutation. ADBG 2027 nur in den oben genannten Stellen gelesen, nicht vollständig. ADBG 2021 §§ 5, 7, 8, 10, 20
nicht Wort für Wort nachgelesen. MABG §§ 26f Abs 2, 29h nur stichprobenweise; MMHmG §§ 70, 70a nicht neu geholt. LVwG-Rechtsprechung
nicht durchsucht.
