# Zweite Prüfung: Fördertransparenz Tirol und Steiermark (Fristen, Fragen)

Nur gelesen (Gesetzestext vom Themenordner, Diff, Prüfblatt); nichts gebaut oder geändert, RIS und Web nicht abgefragt. `tools/stellen.py` lief: 0 Fehler.
T = `TirFTG/Fristen.lean`, S = `StmkFTG/Fristen.lean`, F = `Fragen/FoerdertransparenzLaender.lean`. Theoreme gibt es keine, nur `example`.

## Klasse 1

1. **T, `leistungsmitteilungPflicht` (`ausgenommen`):** Docstring: »oder eine Leistung an einen bloß Weitergebenden nach § 6 Abs 2«, Ergebnis dann sicher `nein`.
   § 7 Abs 2: „Zahlungen an Leistungsverpflichtete sind insoweit wie Förderungen im Sinn des § 5 zu behandeln, als eine Verpflichtung zur Verwendung … besteht.“
   Wer zum Weitergeben an Begünstigte verpflichtet ist, ist regelmäßig Leistungsverpflichteter (§ 7 Abs 1); § 13 Abs 1 nimmt ihn nicht aus (vgl. auch § 5 Abs 1 lit g).
   Vorschlag: § 6 Abs 2 aus `ausgenommen` streichen; eigene Eingabe „zur Verwendung nach § 7 Abs 1 verpflichtet“, ohne sie bei Weitergebenden höchstens `offen`; Beispiel.
2. **F, Frage 3 (Steiermark):** »Ja, außer es handelt sich um eine Entschädigung.« Es fehlen § 12 Abs 1 („soweit die Daten nicht gemäß § 23 Abs. 1 Z 3 TDBG 2012 übermittelt werden“)
   und § 2 Abs 2 (Gesellschafterzuschüsse, Krankenanstaltenfinanzierung, FAG). Vorschlag: beide in der Antwort nennen.

## Klasse 2

3. **T, `mitteilungRechtzeitigTirol` (`mehrjaehrig`):** `ja`/`offen` liefert `some .offen` vor jeder Prüfung. Mit `ausgenommen = .ja` (Entschädigung) kommt `some .offen` statt `none`,
   gegen den eigenen Docstring („`none`, wenn keine Pflicht besteht“); auch eine Meldung Jahre später bleibt `offen`, obwohl beide Fristen (14 Tage, Monat nach dem Jahr) vorbei sind.
   Vorschlag: zuerst die Pflicht prüfen; bei `mehrjaehrig` `offen` nur bis zum Ende des Jänners (samt Verschiebung) nach dem Gewährungsjahr, danach `nein`.
4. **T, § 3-Funktionen (`aktualisierungFrist`, `zusammenzaehlen`, `veroeffentlichungPflicht`):** § 18 Abs 4: „auf Förderungen anzuwenden, die nach dem 1. Jänner 2022 ausbezahlt werden“.
   `aktualisierungFrist ⟨2021,12,10⟩ .ja` gibt sicher `some (.ja, …)`. Der Kopf nennt nur „vor 2026“ als ungeprüft; das Prüfblatt („Abs 1 bis 4: … ohne offene Frist“) übergeht die Schranke.
   Vorschlag: für Auszahlungen bis 1. 1. 2022 `offen` (Beispiele 1. 1. und 2. 1. 2022); Kopfsatz berichtigen.
5. **T, `zugaenglichPflicht`:** `zugaenglichPflicht ⟨2026,6,1⟩ ⟨2025,1,1⟩ = .ja`. § 3 Abs 4: „vom Zeitpunkt ihrer Veröffentlichung an“. Vorschlag: vor der Veröffentlichung `nein`; Beispiel Vortag/Tag.
6. **S, `leistungsmitteilungPflicht`:** Docstring zählt zu `ausgenommen` nur Entschädigung und § 23 Abs 1 Z 3; der Kopf sagt, § 2 Abs 2 sei darin „zusammengefasst“; das Prüfblatt sagt „nicht modelliert“.
   Wer dem Docstring folgt, bekommt für einen Gesellschafterzuschuss `ja`. Vorschlag: § 2 Abs 2 in den Docstring (auch bei `namensnennungImBericht` erwähnen), Prüfblatt angleichen.

## Klasse 3

7. **Überlebende Mutanten (ohne Beispiel, das sie festhält):**
   `pflichtStichtag .privatwirtschaft` und `spaetestensAb .privatwirtschaft` (nirgends ein `ja` für Privatwirtschaft; ein späterer Stichtag bricht nichts; das Beispiel-Doc „wie Privatwirtschaft“ ist unbelegt);
   `veroeffentlichungAusgeschlossen` (nur `integritaet = .offen` geprüft, die drei anderen Gründe sind streichbar); `berichtsausnahme` z2 und z4;
   `vollstaendigkeitStmk`, Zweig `some (.ja, …)` (2026 nie geprüft); `mitteilungRechtzeitigTirol`, Ausgang `none` und `mehrjaehrig = .offen`; die Zweige `jahr < 2000`.
   Vorschlag: je ein Beispiel.
8. **T und S, Kopf „Annahmen“:** „am Jahrestag, der auf einen freien Tag fällt, ist die Pflicht `offen`“. Der Code gibt an jedem Jahrestag `offen` (Beispiel 1. Juni 2026, Montag). Satz angleichen.
9. **T, `zusammenzaehlen`:** `@key …/abs1/satz1`; lit c steht in Satz 3 (Satz 1 ist die Bereitstellung der Anwendung). Im Kopf unter „Nicht modelliert“: „§ 3 Abs 1 Satz 1 (Aktualisierung …)“, Aktualisierung ist Satz 2 und modelliert.
10. **S, `berichtsausnahme`:** Z 1 heißt im Docstring „Gesundheitsdaten“; der Text sagt „Daten im Sinne der Art. 9 und 10 DSGVO“ (auch Strafdaten). S § 13 und § 17 Abs 2 (`spaetestensAb`) ohne `@key`.
11. **T, `vollstaendigkeitTirol`:** liefert auch für 2012 oder 2024 ein festes Ende, S für 2024 `none`. Docstring: gilt nur für Jahre unter der heutigen Fassung.
12. **Prüfblatt, drei „no effect“ nachgelesen:** (a) Stmk § 11 ist keine „Ermächtigung“, sondern eine Pflicht („haben … jedenfalls vor Gewährung … vorzunehmen“).
    (b) Tir § 7 ist nicht bloß „Begriff“: Abs 2 ändert ein Ergebnis (Fund 1); ebenso § 6 Abs 2, den das Modell selbst verwendet.
    (c) Tir § 14: eigene Pflicht mit Zeitpunkt („spätestens vor Gewährung“); „keine Tagesfrist“ stimmt, „no effect“ nur als „nicht modelliert“.

## Geprüft und richtig

Zitate „…“ in T und S stimmen mit dem Text überein. Stichtage 28. 2./28. 8. 2026 und 28. 8. 2025; 14 Tage ab 2. 3. 2026; Folgemonat (30. 4. 2026, 31. 1./1. 2. 2027); 1. März 2026 (Sonntag) und 2027;
Zweijahresgrenze (31. 5./1. 6./2. 6. 2028, als Lesart benannt); sieben Jahre bis zur Löschung, zehn Jahre nach Abwicklung; F Fragen 2 und 4. F Frage 1 trägt mit „oder eine andere Ausnahme“ und Hoheits-/Privatwirtschaft.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Eingabe `nurWeitergabe`, höchstens `offen`; § 7 im Docstring; § 6 Abs 2 aus `ausgenommen` gestrichen |
| 2 | Antwort nennt § 23 Abs 1 Z 3 TDBG 2012 und § 2 Abs 2 |
| 3 | Pflicht zuerst geprüft (`none` ohne Pflicht); mehrjährige Leistung bleibt `offen`, ohne spätes `nein`, weil § 13 Abs 2 je Kalenderjahr eigene Jahresbeträge kennt |
| 4 | `paragraf3Anwendbar` (§ 18 Abs 4 Satz 1) in Aktualisierung, Zusammenrechnung und Veröffentlichung |
| 5 | Vor der Veröffentlichung `nein` |
| 6 | § 2 Abs 2 im Docstring, Prüfblatt angeglichen |
| 7 | Beispiele für die genannten Zweige ergänzt |
| 8 | Satz zum Jahrestag in beiden Köpfen berichtigt |
| 9 | `@key` auf Satz 3, Satz 1 als nicht modelliert |
| 10 | Z 1 als Art 9 und 10 DSGVO; `@key` zu § 13 |
| 11 | Docstring ergänzt |
| 12 | Prüfblatt berichtigt |
