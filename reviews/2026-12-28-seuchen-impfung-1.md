# Semantische Prüfung: seuchen-impfung-1 (CHlG, TBG, TBG-MeldeV, AIDSG, GeschlKG, Fragen)

Ergebnis: nicht freigeben, bevor die Klasse 1 behoben ist. Ohne Build und ohne RIS-Abruf; Pfade unter `AustrianLawLean/`. Die Fragen-Docstrings enthalten die Antworten, die eigenen Antworten unten sind daher nicht ganz blind.

| # | Kl. | Stelle | Text bzw. Quelle | Code bzw. Docstring |
|---|---|---|---|---|
| 1 | 1 | `TBG/Tuberkulose.lean` Z. 18-22 | J1a: die antragstellenden Gerichte nannten den Verweis unklar; der VfGH hob § 7 Abs 1a Satz 2 EpiG auf (G 380/2020, 10.3.2021, BGBl I 2021/64) | OGH habe ihn „als unklar beschrieben“, „wird hier nicht entschieden“, „ohne eigenen Rechtssatz“. Falsch: entschieden und aufgehoben |
| 2 | 1 | ebd. Z. 18 | J1a ist 9 Ob 24/21a (ECLI-Kennung `0090OB00024`) | „19 Ob 24/21a“ (einen 19. Senat gibt es nicht) |
| 3 | 1 | `AIDSG/AIDS.lean` Z. 34-36 | 14 Os 19/16z führt HIV mit „§ 2 Abs 1 AIDS-Gesetz“ als beschränkt meldepflichtig an; in 14 Os 106/23d steht „AIDS (vgl § 2 …)“ im Vorbringen der Rechtsrüge, der OGH verwirft es | Beide OGH-Entscheidungen sagten, nur die manifeste Erkrankung sei meldepflichtig. So sagt es nur LG Feldkirch 2 R 382/01v |
| 4 | 1 | `ConHG/Hilfeleistungen.lean` Z. 33-35, `jahresfrist`, `rentenBeginn`, `frage_contergan_antrag_nach_frist` | „innerhalb eines Jahres ab dem Inkrafttreten“ (1.7.2015); nach § 32 Abs 2 AVG / § 902 Abs 2 ABGB endet eine Jahresfrist am gleich bezeichneten Tag, also Fr 1.7.2016 | 30.6.2016 fest verdrahtet, Gegenlesart nicht genannt; Antrag am 1.7.2016 ergibt „Nein“, Leistung erst ab 1.8.2016. Mindestens offen, eher rechtzeitig |
| 5 | 1 | `TBG/Meldeverordnung.lean` `meldung`, Z. 23-24 (Kopf), `vor_inkraft_offen`; `Tuberkulose.lean` Z. 24 | § 5 Abs 1 TBG: „Die Meldung ist innerhalb von drei Tagen nach Stellung der Diagnose …“ (Fassung BGBl I 63/2016, § 54 Abs 6, ab 31.7.2016) | „Die Meldefrist steht … in § 1 der MeldeV“; § 5 TBG fehlt ganz. Diagnosen 31.7.2016 bis 30.4.2017 liefern `offen`, obwohl das Gesetz die 3 Tage anordnet |
| 6 | 1 | `GeschlKG/…` `kostentraeger`, `frage_gkg_mittellos` | § 10 Abs 1: Person, die „an einer anzeigepflichtigen Geschlechtskrankheit“ erkrankt ist | Voraussetzung „anzeigepflichtig“ fehlt (weder Eingabe noch Annahme); die Frage sagt „Fürsorgeverband“ für jede Geschlechtskrankheit |
| 7 | 2 | `ConHG/…` Z. 27-28 | V14: VfGH „keine Treffer“ | „beim VwGH und VfGH nur Aufzählungen“ |
| 8 | 2 | `GeschlKG/…` Z. 30 | J3a (17 Os 5/12g): Drohung mit Anzeige „wegen Überschreitung nach dem Geschlechtskrankheitengesetz“ im Sachverhalt | „nennt das Gesetz nur in einer Aufzählung“ |
| 9 | 2 | `GeschlKG/…` Z. 67 | § 12a: „§ 393 des Strafgesetzes“ (StG 1852) | „§ 393 StGB“ |
| 10 | 2 | `GeschlKG/…` Z. 62 | `Meldefall` hat kein Feld zur Krankheitsart | „die Liste ist Eingabe der Krankheitsart“ |
| 11 | 2 | `AIDSG/AIDS.lean` Z. 65 | § 9 Abs 1 Z 2 | „strafbar (siehe unten)“: weder Definition noch Satz zu Z 2; `gewerblichVerboten false .keineUntersuchung = false` liest sich wie erlaubt |
| 12 | 2 | `AIDSG/AIDS.lean` Z. 61-62 | § 2 Abs 2 Z 3 verpflichtet auch Totenbeschauer und Prosektor, die in Anstalten tätig sein können | „in Krankenanstalten nur der ärztliche Leiter“ |
| 13 | 2 | `TBG/Tuberkulose.lean` Z. 48 | §§ 48, 49 sind Strafbestimmungen; § 48 Z 1 erfasst §§ 4, 5 (Meldung): bis 5 000 €, im Wiederholungsfall 10 000 € | „§§ 47 bis 56 (Kostentragung, Zuständigkeit, Vollziehung): nicht gelesen“; die Strafe für unterlassene Meldung fehlt |
| 14 | 2 | `Fragen/Seuchen.lean` Z. 21 | Theorem zeigt nur `keinHindernis`; Schädigung und 80 vH sind nicht geprüft | „Bekomme ich die Rente?“ → „Ja, dem Grunde nach …“ |
| 15 | 2 | `TBG/Meldeverordnung.lean` Z. 40-41 | `freitag_ende_nein_am_samstag` prüft Samstag, 13.6. | Befund: „Am Sonntag danach“ |
| 16 | 3 | `ConHG/…` `anspruchslage` | § 3 Abs 2: Leistung kann bei anhängigem Rechtsmittel/Klage nach deutscher Ablehnung im Einvernehmen gewährt werden | Ergibt nur `.offen`; die Gewährungsmöglichkeit steht nur im Zitat, weder modelliert noch unter „Nicht modelliert“; ebenso § 2 Satz 2 (kein Einkommen) |
| 17 | 3 | `TBG/…` Nicht modelliert | § 4 (wer meldet, inkl. Labor bei Z 4, Tierärzte Abs 3), § 5 (Adressat, Form), § 35 (2 Wochen Ausschlussfrist Reisekosten) sind rechenbar | nur pauschal bzw. „nicht gelesen“, obwohl W1 den Volltext hat |
| 18 | 3 | `GeschlKG/…` `meldepflicht`, `strafrahmenVerbot`, Z. 66 | § 11 Abs 1 (weitergehende Meldung per Verordnung); § 12: „sofern nicht … strengere Bestrafung“, bei Erschwerung Arrest und Geld nebeneinander | § 11 „nicht gelesen“ (W3 enthält ihn), `.nein` ohne Vorbehalt; beide Regeln des § 12 fehlen ohne Hinweis |
| 19 | 3 | `AIDSG/AIDS.lean` Z. 72 | § 4 Abs 3 Z 1-3: Ausweis nicht ausstellen oder einziehen; aus dem Text rechenbar | weggelassen, weil die Verordnung „nicht gelesen“ sei |
| 20 | 3 | Paket, Bäderhygienegesetz (W2) | Rechenbar: § 1 Abs 3 (über 30 l), Abs 6 (unter 6 Wohneinheiten), § 2 Abs 5 (unter 1,5 ha), § 9a Abs 10 (5 Jahre „mangelhaft“), § 10 Abs 1 (Bescheid binnen 2 Wochen, sonst Maßnahme aufgehoben), Abs 2 (1 Jahr), § 16 (bis 3 600 €) | Ganz weggelassen; eine Begründung liegt im geprüften Material nicht vor |
| 21 | 4 | `ConHG/…` Z. 29, 51, 86, 98, 137, 147, 153; `GeschlKG/…` Z. 68 | AGENTS.md: „…“ nur für Normwortlaut | „gültig ab …“, „Kein Hindernis“, „anspruchsberechtigt“, „feststehend schlägt offen“, „Berufung“: ‚…‘ verwenden |
| 22 | 4 | `Fragen/Seuchen.lean` Z. 105, 113 | Fragen „Welche Strafe“, „Wer zahlt“ | Antwort beginnt mit „Ja“ |
| 23 | 4 | `AIDS.lean` `zweite_bestrafung_freiheitsstrafe`; `GeschlKG` Z. 50; `ConHG` Z. 53 | § 9 Abs 2: dritte Tat; 30.6. zählt noch zur Frist | Name sagt „zweite Bestrafung“; Befundtitel „gilt auch ohne Ende an einem Wochenende“ unverständlich; „Vor dem 30. Juni“ statt „bis einschließlich“ |

Hinweis ohne Wertung (nicht aus den Dateien belegt): beim Arrest „bis sechs Monate“ (§ 12 Abs 1 GeschlKG) die Höchstdauer für Freiheitsstrafen von Verwaltungsbehörden (PersFrBVG, VStG) prüfen.

## Geprüft und in Ordnung

- Normzitate in „…“ (maschinell gegen die NOR-Texte, Auslassungen getrennt): abgesehen von Fund 21 keine Abweichung.
- `meldepflichtig` (TBG § 3 Z 1-4) und `meldepflichtigZu`; AIDS `meldepflichtig`, `meldeberechtigtePflicht` (Wortlaut), `gewerblichVerboten` (§ 4 Abs 1), Beträge und `strafrahmenAbs1` (§ 9 Abs 1-3); GeschlKG `meldepflicht` (§ 4), Beträge § 12.
- Fristen an Samstag/Sonntag/Feiertag bleiben in `meldung`, `meldungRechtzeitig`, `untersuchungRechtzeitig`, `militaerNachweisRechtzeitig` offen; Wochentage nachgerechnet.

## Eigene Antworten (Schritt 1) neben dem Modell

| Fall | eigene Antwort | Modell |
|---|---|---|
| Contergan: kein dt. Anspruch / dt. Anspruch / ohne Zuwendung | dem Grunde nach möglich / nein / nein | gleich (Wortlaut der ersten Antwort: Fund 14) |
| `rentenBeginn` Antrag 1.7.2016; `letzterLeistungstag` 14.2.2030 | ab 1.7.2015 (oder offen); 28.2.2030 | 1.8.2016 (Fund 4); 28.2.2030 |
| TBC Verdacht ohne Entzug / Erreger allein | nein / ja | gleich |
| `meldung` Diagnose 10.6.2026, Eingang 15.6. | offen (Ende Sa 13.6.) | offen; Rechtsgrundlage auch § 5 TBG |
| HIV ohne AIDS / angestellter Spitalsarzt | keine Meldung / nicht er, der ärztliche Leiter | gleich |
| `meldungRechtzeitig` 1.6.2026, Eingang 8.6. / 9.6. | ja / nein | gleich |
| `untersuchungRechtzeitig` 1.3.2027, heute 2.6. | nein (Ende Di 1.6.) | gleich |
| `strafrahmenAm` 31.12.2001 / dritte Tat ab 2002 | nicht gelesen / 6 Wochen oder 7 260 € | gleich |
| mittellos, unversichert / mitversichert | Fürsorgeverband, nur bei anzeigepflichtiger Krankheit / Versicherung | Fund 6 / gleich |
| `militaerNachweisRechtzeitig` 1.10.2026, 16.10. | nein | gleich |

## Erledigung

| # | Befund | Erledigung |
| --- | --- | --- |
| 1 | OGH „unklar“ statt VfGH-Aufhebung | bestätigt (VfGH G 380/2020 hob § 7 Abs 1a Satz 2 EpiG auf); Kopf von `TBG/Tuberkulose.lean` neu gefasst |
| 2 | 19 Ob statt 9 Ob 24/21a | bestätigt (ECLI `0090OB00024`); korrigiert |
| 3 | AIDS: OGH-Entscheidungen bestätigen Wortlaut nicht | teilweise bestätigt: 14 Os 19/16z nennt HIV als beschränkt meldepflichtig; als offene Spannung im Kopf, nicht als Bestätigung gezählt; 14 Os 106/23d nur als Bezug zu § 2 Abs 1 Z 1 |
| 4 | Jahresfrist: § 32 Abs 2 AVG | bestätigt (RIS-Text § 32 AVG gelesen): `rentenBeginn` jetzt `Beginn` mit `offen` am 1. Juli 2016; Sätze und Fragen angepasst; ABGB § 902 nicht gelesen |
| 5 | MeldeV: § 5 Abs 1 TBG hat drei Tage | bestätigt (`NOR40185411`, ab 31. Juli 2016); nicht als gleich gerechnet, sondern als offene Lesart im Kopf und in `meldung` begründet |
| 6 | GeschlKG: anzeigepflichtig fehlt | bestätigt; Eingabe `anzeigepflichtig` in `kostentraeger`, eigener Satz `kosten_nicht_anzeigepflichtig`; Fragen angepasst |
| 7 | VfGH-Treffer bei CHlG | bestätigt (VfGH 0 Treffer); korrigiert |
| 8 | GeschlKG-Fundstelle 17 Os 5/12g | bestätigt; korrigiert (nur im Sachverhalt) |
| 9 | § 393 „StGB“ | bestätigt; korrigiert auf „des Strafgesetzes“ |
| 10 | Krankheitsart ohne Feld | bestätigt; Lesart beschrieben, Feld „anzeigepflichtig“ |
| 11 | „siehe unten“ bei § 9 Z 2 | bestätigt; ersetzt |
| 12 | § 2 Abs 2 Z 3 (Totenbeschauer) | bestätigt; Befund präzisiert |
| 13 | TBG § 48 Strafen | bestätigt; in „Nicht modelliert“ genannt, nicht gerechnet |
| 14 | Contergan-Frage „Rente“ | bestätigt; Frage umformuliert (Ausschlussgrund, nicht Rentenanspruch) |
| 15 | Befund „Sonntag“ statt Samstag | bestätigt; korrigiert |
| 16 | § 3 Abs 2 CHlG, § 2 Satz 2 | bestätigt; in „Nicht modelliert“ |
| 17 | TBG § 4, § 5, § 35 | teilweise: genannt in „Nicht modelliert“, nicht gerechnet (Zeitbudget) |
| 18 | GeschlKG § 11 und § 12 | bestätigt; in „Nicht modelliert“ |
| 19 | AIDS § 4 Abs 3 | bestätigt; in „Nicht modelliert“ mit Grund |
| 20 | Bäderhygienegesetz | nicht modelliert; Grund im PR: Bewilligung hängt an einer Wertung und einem Gutachten, Zeit für saubere Prüfung fehlte. Eigenes Paket nötig |
| 21 | „…“ für Nicht-Normwörter | bestätigt; auf ‚…‘ oder »…« umgestellt |
| 22 | Fragen-Antworten | kein Befund (die Antworten beginnen mit Ja oder Nein) |
| 23 | Theorem- und Befundnamen | Name `dritte_tat_freiheitsstrafe`; Befundtitel umformuliert |
