import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Vorarlberger Hinweisgeberschutzgesetz (HSchG): Meldekanäle, Fristen, Schutz und Strafen

Keine Rechtsauskunft. Siehe README.

Stand: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20001698, 1. Jänner 2027 (Dokumentnummern `LVB…`). Nach dem RIS gibt es nur
eine Fassung, in Kraft seit 14. Juni 2022; die hier modellierten Bestimmungen sind unverändert.

Fassung: Gesetzesnummer `20001698`, § 1 (`LVB40042683`), § 2 (`LVB40042684`), § 3 (`LVB40042685`), § 4 (`LVB40042686`), § 5 (`LVB40042687`), § 6 (`LVB40042688`), § 7 (`LVB40042689`), § 8 (`LVB40042690`), § 9 (`LVB40042691`), § 10 (`LVB40042692`), § 11 (`LVB40042693`), § 12 (`LVB40042694`), § 13 (`LVB40042695`), § 14 (`LVB40042696`), § 15 (`LVB40042697`), § 16 (`LVB40042698`), § 17 (`LVB40042699`), § 18 (`LVB40042700`), § 19 (`LVB40042701`), § 20 (`LVB40042702`), § 21 (`LVB40042703`), § 22 (`LVB40042704`).

Zitate (Auszüge, im RIS geprüft, Dokumentnummern der Bestimmung):
* § 4 Abs 1 lit b (`LVB40042686`): „weniger als 10.000 Einwohner oder Einwohnerinnen haben, oder Gemeinden mit weniger als 50 Dienstnehmern oder Dienstnehmerinnen“.
* § 7 Abs 7 (`LVB40042689`): „den Eingang einer Meldung spätestens sieben Tage nach ihrem Eingang zu bestätigen“.
* § 8 Abs 2 (`LVB40042690`): „Spätestens drei Monate nach dem Eingang der Meldung hat die interne Meldestelle der hinweisgebenden Person schriftlich eine Rückmeldung zu erstatten.“
* § 13 Abs 3 (`LVB40042695`): „Spätestens drei Monate nach dem Eingang der Meldung ist der hinweisgebenden Person schriftlich eine Rückmeldung zu erstatten.“ und „In begründeten Fällen kann die Rückmeldung spätestens nach sechs Monaten erfolgen.“
* § 17 (`LVB40042699`): „spätestens binnen sechs Monaten ab Kenntnis der ergriffenen Maßnahme“.
* § 18 Abs 1 (`LVB40042700`): „spätestens binnen einem Monat ab Kenntnis der ergriffenen Maßnahme“.
* § 21 Abs 3 (`LVB40042703`): „mit einer Geldstrafe bis zu 10.000 Euro“.
* § 22 (`LVB40042704`): „erst ab dem 18. Dezember 2023“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Abgrenzung:** Der Bund (HSchG) und private Arbeitgeber ohne Bezug zum Land fallen nicht unter dieses Gesetz. Das Land ist nach § 4 Abs 1 lit a
verpflichtet, außer bei Organen des Landtages und des Landesverwaltungsgerichtes. Der externe Meldekanal ist der Landesvolksanwalt (§ 9).

## Geltungsbeginn

Das Gesetz gilt seit 14. Juni 2022 (RIS). Nur der 2. Abschnitt (interne Meldekanäle, §§ 4 bis 8) gilt für private
juristische Personen mit weniger als 250 Arbeitnehmern erst ab 18. Dezember 2023 (§ 22). Der Schutz (4. Abschnitt) gilt von Anfang an.

## Rechtsprechung

Suchwortabfragen im RIS am 1. Jänner 2027 (Justiz, Vwgh, Vfgh, Lvwg; Rechtssätze und Entscheidungstexte). „Hinweisgeber“ ergibt Treffer, darunter
Justiz Rechtssätze 1 (RS0133423, zur StPO) und Entscheidungstexte 12, Vwgh Entscheidungstexte 7, Vfgh Entscheidungstexte 1, Lvwg 3.
„Hinweisgeberschutzgesetz“ ergibt Justiz Entscheidungstexte 1 (OLG Graz 7 Ra 39/25x) und Lvwg 1 (LVwG NÖ LVwG-AV-1193/002-2025, Normen: VVG § 4).
Gesichtet wurden nur Gericht, Zahl, Datum und angeführte Normen, nicht die Volltexte; keiner dieser Treffer führt dort das Gesetz dieses Moduls
an. Eine Suche nach einzelnen Paragraphen ist nicht erfolgt. Auf keine Entscheidung stützt sich das Modul.

## Befunde

* **Die interne Rückmeldefrist läuft ab dem Eingang, nicht ab der Bestätigung:** § 8 Abs 2 zählt drei Monate ab dem Eingang. Im NÖ Gesetz läuft
  sie erst ab der Bestätigung, ohne Bestätigung gibt es dort keinen Beginn. Das Modul rechnet die Vorarlberger Frist ohne Bestätigung
  (`vbg_intern_rueckmeldung`).
* **Externe Bestätigung nur als Lesart:** § 13 sieht keine Bestätigung des Eingangs vor. Der Verweis in § 12 Abs 1 auf die „sinngemäßer
  Anwendung“ des § 7 kann die Bestätigung einschließen. Das Modul macht das zur Eingabe `lesart` (`vbg_extern_bestaetigung`).
* **Die Frist des Schadenersatzes ist im Vorarlberger Gesetz enthalten**, im NÖ Gesetz nicht (§ 17 gegen fehlende Frist in NÖ § 15).
  Dienstnehmer können stattdessen binnen eines Monats die Unwirksamkeit der Maßnahme geltend machen (§ 18 Abs 1); die Entschädigung bleibt davon unberührt.
* **Strafhöhe:** 10 000 Euro (§ 21 Abs 3), doppelt so viel wie in Niederösterreich. Der Versuch ist strafbar (§ 21 Abs 2). Strafbar ist nur, wer strafmündig ist (§ 4 VStG) und schuldhaft handelt (§ 5 VStG);
  Rechtfertigung und Verjährung sind nicht geprüft.
* **Landesvolksanwalt:** Für Übertretungen durch ihn oder sie gilt Art 61 Abs 5 der Landesverfassung. Das Modul bildet das nicht ab.

**Annahmen und Lesarten:**
* *Lesart (Fristen):* Der Tag des Eingangs oder der Bestätigung zählt nicht mit; eine Frist in Tagen oder Monaten endet am rechnerischen
  Tag, bei Wochenende oder Feiertag am nächsten Werktag (`fristEnde`: beide Enden, dazwischen `offen`).
* *Lesart (§ 18 Abs 1):* Die Frist von einem Monat gilt, wie der Text sie nennt; „nach den für das betreffende Dienstverhältnis geltenden
  Verfahrensvorschriften“ kann sie verschieben. Das Modul rechnet sie mit der allgemeinen Regel (`fristEnde`).
* *Lesart (Schadenersatz § 17):* Das Gesetz sagt nicht, ob die Frist sich nach einem Feiertag verschiebt; die Regel ist dieselbe wie oben.
* *Lesart (§ 12 Abs 1):* Die externe Bestätigung folgt nur, wenn die Verweisung auf § 7 die Bestätigung umfasst (Eingabe `lesart`).
* *Lesart (§ 16 Abs 4):* Der Gegenbeweis ist der Nachweis hinreichender Gründe (Wertung).

## Nicht modelliert

§ 1 (Geltungsbereich, außer § 1 Abs 7 in `schutzberechtigt`), § 2 (Begriffe), § 3 Abs 2 (Meldung an EU-Stellen), § 4 Abs 2 bis 4 (Dritte,
Organisationseinheit, Amt der Landesregierung), § 5 (Zugang zu internen Kanälen), § 6 (Anforderungen an interne Kanäle), § 7 Abs 1 bis 6 und 8
(Vertraulichkeit, Dokumentation, Kontakt), § 9 (Externer Kanal, Landesvolksanwalt), § 10 (Zugang zum externen Kanal), § 11 (Anforderungen an den
externen Kanal), § 12 Abs 2 und 3 (Vertraulichkeit extern, Weiterleitung), § 13 Abs 1 und 2 (Folgemaßnahmen, Betriebsgeheimnisse), § 14 (Information,
Unterstützung), § 15 (Evaluierung, Bericht), § 16 Abs 2, 3 und 5 (Katalog der Benachteiligungen, Personen im Umkreis, Haftung), § 18 Abs 2 (Beamte,
Dienstbehörde), § 19 (Datenschutz), § 20 (Eigener Wirkungsbereich).

@nicht-modelliert 20001698/p1/abs1: Geltungsbereich des Gesetzes, Lebensbereiche
@nicht-modelliert 20001698/p1/abs2: Sachlicher Geltungsbereich, Unionsrecht
@nicht-modelliert 20001698/p1/abs3: Finanzielle Interessen der Union
@nicht-modelliert 20001698/p1/abs4: Binnenmarktvorschriften
@nicht-modelliert 20001698/p1/abs5: Sektorspezifische Rechtsakte
@nicht-modelliert 20001698/p1/abs6: Verschlusssachen, Verschwiegenheit, Strafprozess
@nicht-modelliert 20001698/p2: Begriffe
@nicht-modelliert 20001698/p3/abs2: Meldung an EU-Stellen, gleiche Schutzberechtigung
@nicht-modelliert 20001698/p4/abs2: Einrichtung durch Dritte
@nicht-modelliert 20001698/p4/abs3: Organisationseinheit und Benennung
@nicht-modelliert 20001698/p4/abs4: Amt der Landesregierung als Stelle für das Land
@nicht-modelliert 20001698/p5: Zugang zu internen Kanälen, Information
@nicht-modelliert 20001698/p6: Anforderungen an interne Kanäle, Form der Meldung
@nicht-modelliert 20001698/p7/abs1: Vertraulichkeit der Identität, Offenlegung
@nicht-modelliert 20001698/p7/abs2: Offenlegung im Verfahren, Verständigung
@nicht-modelliert 20001698/p7/abs3: Entgegennahme und Aufbewahrung
@nicht-modelliert 20001698/p7/abs4: Aufzeichnung und Niederschrift
@nicht-modelliert 20001698/p7/abs5: Niederschrift telefonischer Meldungen
@nicht-modelliert 20001698/p7/abs6: Persönliche Vorsprache
@nicht-modelliert 20001698/p7/abs8: Kontakt und Ergänzung
@nicht-modelliert 20001698/p8/abs1: Folgemaßnahmen, ohne Frist
@nicht-modelliert 20001698/p9: Externer Kanal, Landesvolksanwalt
@nicht-modelliert 20001698/p10: Zugang zum externen Kanal
@nicht-modelliert 20001698/p11: Anforderungen an den externen Kanal, Form
@nicht-modelliert 20001698/p12/abs2: Vorrang der internen Kanäle
@nicht-modelliert 20001698/p12/abs3: Weiterleitung an zuständige Stelle
@nicht-modelliert 20001698/p13/abs1: Folgemaßnahmen des Landesvolksanwalts
@nicht-modelliert 20001698/p13/abs2: Betriebs- und Geschäftsgeheimnisse
@nicht-modelliert 20001698/p14: Information, Unterstützung
@nicht-modelliert 20001698/p15: Evaluierung, Statistik, Bericht
@nicht-modelliert 20001698/p16/abs2: Katalog der Benachteiligungen, Wertungen
@nicht-modelliert 20001698/p16/abs3: Personen im Umkreis der hinweisgebenden Person
@nicht-modelliert 20001698/p16/abs5: Haftungsbefreiung bei hinreichendem Grund
@nicht-modelliert 20001698/p18/abs2: Beamte, Dienstbehörde
@nicht-modelliert 20001698/p19: Verarbeitung personenbezogener Daten
@nicht-modelliert 20001698/p20: Eigener Wirkungsbereich der Gemeinde
@nicht-modelliert 20001698/p21/abs1: Tatbestände der Verwaltungsübertretung, nur als Eingabe `vollendet`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 7, 8, 12, 13, 16, 17, 18, 21, 22 Vorarlberger HSchG | `vbg_intern_rueckmeldung`, `vbg_extern_bestaetigung`, `vbg_anspruch_beispiel`

namespace AustrianLawLean.VbgHSchG.Hinweisgeber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Zeitliche Geltung -/

/-- `Datum.toTag` zählt die Tage ab dem 1. Jänner 1600; davor gibt es keine Antwort. -/
def zaehlbar (d : Datum) : Bool := 1600 ≤ d.jahr

/-- In Kraft seit 14. Juni 2022 (RIS). Eingänge davor fallen nicht unter das Gesetz. -/
def inkrafttreten : Datum := ⟨2022, 6, 14⟩

/-- § 22: Der 2. Abschnitt gilt für private juristische Personen mit weniger als 250 Arbeitnehmern erst ab diesem Tag. -/
def privatFristTag : Datum := ⟨2023, 12, 18⟩

/-- § 22: Steht der Zeitpunkt des 2. Abschnitts (§§ 4 bis 8) einer privatrechtlichen Stelle mit weniger als 250 Arbeitnehmern am Tag `tag` entgegen?
    `nein`: vor dem 18. Dezember 2023; `ja`: der Satz steht nicht entgegen; `offen`: der Tag ist nicht zählbar. Die Zahl ist eine Eingabe.
    @key 20001698/p22 -/
def abschnitt2Zeitlich (privat : Bool) (arbeitnehmer : Nat) (tag : Datum) : Wertung :=
  if !zaehlbar tag then .offen
  else if privat && arbeitnehmer < 250 && tag.toTag < privatFristTag.toTag then .nein
  else .ja

/-- Beispiel: Eine private Einrichtung mit 249 Arbeitnehmern ist am 17. Dezember 2023 noch nicht an den 2. Abschnitt gebunden (`nein`), am
    18. Dezember 2023 steht der Satz nicht mehr entgegen (`ja`). Für öffentlich-rechtliche Stellen gilt er nicht. -/
theorem vbg_abschnitt2_zeitlich :
    abschnitt2Zeitlich true 249 ⟨2023, 12, 17⟩ = .nein ∧
    abschnitt2Zeitlich true 249 ⟨2023, 12, 18⟩ = .ja ∧
    abschnitt2Zeitlich false 249 ⟨2023, 12, 17⟩ = .ja ∧
    abschnitt2Zeitlich true 250 ⟨2023, 12, 17⟩ = .ja := by decide +kernel

/-! ## Interne Meldekanäle: wer ist verpflichtet (§ 4 Abs 1) -/

/-- Rechtsträger nach § 4 Abs 1. Die Zahlen sind Eingaben (Tatsachen, kein Standardwert). -/
inductive Rechtstraeger where
  /-- Das Land (lit a): verpflichtet, außer für Organe des Landtages und des Landesverwaltungsgerichtes (`landtagOderLvwg`). -/
  | land (landtagOderLvwg : Bool)
  /-- Eine Gemeinde (lit b), mit Einwohnerzahl (Registerzählung) und Zahl der Dienstnehmer. -/
  | gemeinde (einwohner dienstnehmer : Nat)
  /-- Ein Gemeindeverband (lit c), mit Zahl der Dienstnehmer. -/
  | gemeindeverband (dienstnehmer : Nat)
  /-- Sonstige juristische Personen (lit d): `landesgesetz` sagt, ob sie landesgesetzlich eingerichtet sind (Tatsache), mit Zahl
      der Arbeitnehmer. Eine gewöhnliche GmbH nach Bundesrecht ist das nicht; für sie kommt das Bundesgesetz in Betracht
      (nicht geprüft). -/
  | sonstige (landesgesetz : Bool) (arbeitnehmer : Nat)

/-- § 4 Abs 1: Ist der Rechtsträger verpflichtet, einen internen Meldekanal einzurichten? Gemeinden sind ausgenommen, wenn sie weniger als 10 000
    Einwohner *oder* weniger als 50 Dienstnehmer haben; Gemeindeverbände und sonstige Stellen nur bei weniger als 50 Dienstnehmern beziehungsweise
    Arbeitnehmern. Lit d verlangt außerdem die landesgesetzliche Einrichtung; `nein` heißt bei der Befreiung oder ohne diese nur:
    nicht nach diesem Gesetz.
    @key 20001698/p4/abs1 -/
def internePflicht : Rechtstraeger → Wertung
  | .land b => if b then .nein else .ja
  | .gemeinde e d => if e < 10000 ∨ d < 50 then .nein else .ja
  | .gemeindeverband d => if d < 50 then .nein else .ja
  | .sonstige l a => if !l || a < 50 then .nein else .ja

/-- Schwellen des § 4 Abs 1: Eine Gemeinde mit 9 999 Einwohnern ist frei, eine mit 10 000 Einwohnern und 50 Dienstnehmern nicht. Organe des Landtages
    sind frei. -/
theorem vbg_pflicht_grenzen :
    internePflicht (.gemeinde 9999 60) = .nein ∧
    internePflicht (.gemeinde 10000 49) = .nein ∧
    internePflicht (.gemeinde 10000 50) = .ja ∧
    internePflicht (.gemeindeverband 49) = .nein ∧
    internePflicht (.gemeindeverband 50) = .ja ∧
    internePflicht (.sonstige true 49) = .nein ∧
    internePflicht (.sonstige true 50) = .ja ∧
    internePflicht (.sonstige false 50) = .nein ∧
    internePflicht (.land true) = .nein ∧
    internePflicht (.land false) = .ja := by decide +kernel

/-! ## Eingang, Bestätigung und Rückmeldung -/

/-- Eine eingegangene Meldung. `bestaetigt` ist der Tag der Bestätigung, `none` heißt: nicht bestätigt (Tatsache). Die interne Rückmeldefrist
    hängt nicht an der Bestätigung (§ 8 Abs 2), die Eingangsbestätigung ist ein eigener Schritt. -/
structure Meldung where
  /-- Tag des Eingangs. -/
  einlangen : Datum
  /-- Anonyme Meldungen: § 1 Abs 7 lässt das Gesetz für sie nur für den Schutz nach dem 4. Abschnitt gelten; die Fristen der §§ 7, 8 und 13 gelten dann nicht (`none`). -/
  anonym : Bool
  /-- Tag der Bestätigung des Eingangs, falls erfolgt. -/
  bestaetigt : Option Datum

/-- Das Ende einer Frist ab dem rechnerischen Tag `rechnerisch`: beide möglichen Enden, dazwischen `offen` (Lesart, siehe Kopf). -/
def fristEnde (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- Der Eingang ist zählbar, nicht anonym und liegt nach dem Inkrafttreten. -/
def eingangGilt (m : Meldung) : Bool :=
  !m.anonym && zaehlbar m.einlangen && !(m.einlangen.toTag < inkrafttreten.toTag)

/-- § 7 Abs 7: Die interne Meldestelle bestätigt den Eingang spätestens sieben Tage danach. Davon ist abzusehen, wenn die hinweisgebende Person
    sich ausdrücklich dagegen ausgesprochen hat (`verzicht`) oder die Bestätigung ihre Identität gefährden würde (`identitaetGefaehrdet`).
    `ja`: zu bestätigen; `nein`: davon ist abzusehen; `none`: nicht geregelt.
    @key 20001698/p7/abs7 -/
def interneBestaetigungPflicht (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Wertung :=
  if eingangGilt m then some (Wertung.und (Wertung.ofBool (!verzicht)) (Wertung.nicht identitaetGefaehrdet)) else none

/-- Das Ende der Bestätigungsfrist (sieben Tage ab Eingang), wenn zu bestätigen ist. -/
def interneBestaetigungEnde (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Ende :=
  match interneBestaetigungPflicht m verzicht identitaetGefaehrdet with
  | some .ja | some .offen => some (fristEnde (m.einlangen.plusTage 7))
  | _ => none

/-- § 8 Abs 2: Die interne Meldestelle erstattet spätestens drei Monate nach dem Eingang eine Rückmeldung (keine Verlängerung). `none`: anonym
    oder nicht zählbar. Der Tag der Bestätigung spielt keine Rolle.
    @key 20001698/p8/abs2 -/
def interneRueckmeldungEnde (m : Meldung) : Option Ende :=
  if eingangGilt m then some (fristEnde (m.einlangen.plusMonate 3)) else none

/-- Vorarlberg, intern: Eingang Montag, 2. März 2026. Die Rückmeldung ist bis Dienstag, 2. Juni 2026 fällig, am 3. Juni zu spät. Die Bestätigung
    ist dafür ohne Belang; ohne Bestätigung läuft die Frist trotzdem. -/
theorem vbg_intern_rueckmeldung :
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, true, none⟩ = none := by decide +kernel

/-- Wochenende: Eingang Freitag, 6. März 2026, Rückmeldung rechnerisch am Samstag, 6. Juni 2026. Das Ende liegt zwischen Samstag, 6. Juni und Montag, 8. Juni
    (Lesart: beide Enden). Am 6. Juni ist es rechtzeitig, am 9. Juni zu spät; dazwischen bleibt es `offen`. -/
theorem vbg_intern_rueckmeldung_wochenende :
    (interneRueckmeldungEnde ⟨⟨2026, 3, 6⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 6⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 6⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 7⟩ : Datum).toTag) = some .offen ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 6⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 9⟩ : Datum).toTag) = some .nein := by
  decide +kernel

/-- Bestätigung intern: Eingang am 2. März 2026, bis Montag, 9. März 2026 zu bestätigen. Mit Verzicht entfällt die Pflicht. -/
theorem vbg_intern_bestaetigung :
    (interneBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    (interneBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some .nein ∧
    interneBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ true .nein = none := by decide +kernel

/-- Feiertag: Eingang Mittwoch, 25. Februar 2026. Die drei Monate enden rechnerisch am Pfingstmontag, 25. Mai. Am 25. Mai ist die Rückmeldung
    rechtzeitig, am 26. Mai bleibt es `offen` (Verschiebung ist Lesart), am 27. Mai ist es zu spät. -/
theorem vbg_intern_rueckmeldung_feiertag :
    (interneRueckmeldungEnde ⟨⟨2026, 2, 25⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 5, 25⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 2, 25⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 5, 26⟩ : Datum).toTag) = some .offen ∧
    (interneRueckmeldungEnde ⟨⟨2026, 2, 25⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 5, 27⟩ : Datum).toTag) = some .nein := by
  decide +kernel

/-! ## Externe Meldestelle (§ 9, § 12, § 13) -/

/-- § 12 Abs 1 iVm § 7 Abs 7: Ob die externe Stelle den Eingang bestätigen muss, sagt der Text nur über die Formel „unter sinngemäßer Anwendung“. Die Wertung
    `lesart` ist die Entscheidung, ob die Verweisung die Bestätigung umfasst (Lesart). Dann folgen Verzicht und Gefährdung wie in § 7 Abs 7.
    `nein` der Lesart heißt: keine Bestätigungspflicht; `offen`: die Pflicht bleibt offen.
    @key 20001698/p12/abs1 -/
def externeBestaetigungPflicht (m : Meldung) (lesart : Wertung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Wertung :=
  if eingangGilt m then some (Wertung.und lesart (Wertung.und (Wertung.ofBool (!verzicht)) (Wertung.nicht identitaetGefaehrdet))) else none

/-- § 13 Abs 3: Die externe Rückmeldung ist spätestens drei Monate nach dem Eingang zu erstatten, in begründeten Fällen spätestens nach sechs
    Monaten (`begruendet`: Wertung der Begründung). Wie intern, anders als in Niederösterreich, zählt hier der Eingang; `offen` ergibt ein Ende
    zwischen beiden Fristen.
    @key 20001698/p13/abs3 -/
def externeRueckmeldungEnde (m : Meldung) (begruendet : Wertung) : Option Ende :=
  if !eingangGilt m then none else some <|
  match begruendet with
  | .ja => fristEnde (m.einlangen.plusMonate 6)
  | .nein => fristEnde (m.einlangen.plusMonate 3)
  | .offen => Ende.offen (fristEnde (m.einlangen.plusMonate 3)).frueh (fristEnde (m.einlangen.plusMonate 6)).spaet

/-- Extern: Eingang Montag, 2. März 2026. Ohne Begründung bis Dienstag, 2. Juni 2026; mit Begründung bis Mittwoch, 2. September 2026. -/
theorem vbg_extern_rueckmeldung :
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 7, 1⟩ : Datum).toTag) = some .offen := by
  decide +kernel

/-- Externe Bestätigung nur als Lesart: Ist die Lesart `nein`, gibt es keine Pflicht; `offen` bleibt offen. Verzicht hebt die Pflicht auf. -/
theorem vbg_extern_bestaetigung :
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ .nein false .nein = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ .ja false .nein = some .ja ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ .offen false .nein = some .offen ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ .ja true .nein = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, true, none⟩ .ja false .nein = none := by decide +kernel

/-! ## Schutz der hinweisgebenden Person (§ 1 Abs 7, § 3) -/

/-- § 3 Abs 1 und § 1 Abs 7: Schutz hat, wer im beruflichen Zusammenhang informiert ist (`beruflich`), zum Zeitpunkt der Meldung hinreichenden Grund
    zur Annahme hat, dass die Informationen wahr sind (`wahrAnzunehmen`), und der Verstoß in den Geltungsbereich fällt (`geltungAnzunehmen`).
    Bei anonymen Meldungen gilt das Gesetz nur, wenn die Identität ohne Zutun bekannt wird: fehlt das, ist es `nein`.
    `identitaetOhneZutunBekannt` ist nur wahr, wenn die Identität ohne Zutun der Person bekannt wurde. Die Ausnahmen des § 1 Abs 6 prüft die
    Funktion nicht.
    @key 20001698/p1/abs7
    @key 20001698/p3/abs1 -/
def schutzberechtigt (beruflich wahrAnzunehmen geltungAnzunehmen : Wertung) (anonym identitaetOhneZutunBekannt : Bool) : Wertung :=
  if anonym && !identitaetOhneZutunBekannt then .nein
  else Wertung.und beruflich (Wertung.und wahrAnzunehmen geltungAnzunehmen)

/-- Alle drei Voraussetzungen tragen den Schutz; eine fehlende verneint ihn; anonym ohne bekannte Identität gibt es keinen Schutz. -/
theorem vbg_schutz :
    schutzberechtigt .ja .ja .ja false false = .ja ∧
    schutzberechtigt .nein .ja .ja false false = .nein ∧
    schutzberechtigt .ja .offen .ja false false = .offen ∧
    schutzberechtigt .ja .ja .ja true false = .nein ∧
    schutzberechtigt .ja .ja .ja true true = .ja := by decide +kernel

/-! ## Benachteiligung, Vermutung und Schadenersatz (§ 16 bis § 18) -/

/-- § 16 Abs 1: Wer im Geltungsbereich dieses Gesetzes oder gleichartiger Vorschriften in Umsetzung der Richtlinie (EU) 2019/1937 zulässigerweise
    vom Melderecht oder vom Offenlegungsrecht Gebrauch gemacht hat, darf durch Organe des Landes, der Gemeinden, der Gemeindeverbände und sonstiger
    landesgesetzlich eingerichteter juristischer Personen nicht benachteiligt werden, in Angelegenheiten der Landesgesetzgebung und als Reaktion auf
    die Meldung. `zulaessig` ist die Wertung der Zulässigkeit (§ 3), `organ` ob der Verpflichtete zu diesen Organen gehört, `landesangelegenheit` ob
    die Sache in der Landesgesetzgebung liegt, `alsReaktion` ob die Maßnahme als Reaktion erfolgt. Alle Voraussetzungen müssen gelten, die Benachteiligung muss also als Reaktion auf die Meldung oder Offenlegung
    erfolgen. `nein` heißt nur: nicht nach § 16 untersagt; andere Verbote bleiben unberührt.
    @key 20001698/p16/abs1 -/
def benachteiligungUntersagt (zulaessig organ landesangelegenheit alsReaktion : Wertung) : Wertung :=
  Wertung.und zulaessig (Wertung.und organ (Wertung.und landesangelegenheit alsReaktion))

/-- Alle vier Voraussetzungen zusammen tragen das Verbot; fehlt eine, ist die Benachteiligung nicht nach § 16 untersagt. -/
theorem vbg_benachteiligung :
    benachteiligungUntersagt .ja .ja .ja .ja = .ja ∧ benachteiligungUntersagt .nein .ja .ja .ja = .nein ∧
    benachteiligungUntersagt .ja .nein .ja .ja = .nein ∧ benachteiligungUntersagt .ja .ja .nein .ja = .nein ∧
    benachteiligungUntersagt .ja .ja .ja .nein = .nein ∧ benachteiligungUntersagt .ja .ja .ja .offen = .offen := by decide +kernel

/-- § 16 Abs 4: In einem Verfahren, in dem die benachteiligte Person die Benachteiligung als Reaktion auf eine Meldung geltend macht, wird vermutet,
    dass sie eine Repressalie war. Die Person, der die Maßnahme zuzurechnen ist, muss beweisen, dass hinreichende Gründe sie rechtfertigten.
    Ohne Geltendmachung greift die Vermutung nicht (`nein`). `ja`: die Vermutung gilt; `nein`: der Beweis der Rechtfertigung ist gelungen.
    @key 20001698/p16/abs4 -/
def repressalieVermutet (geltendGemacht : Bool) (gerechtfertigt : Wertung) : Wertung :=
  if !geltendGemacht then .nein else Wertung.nicht gerechtfertigt

/-- § 17: Der Anspruch auf Schadenersatz (und Entschädigung) ist spätestens sechs Monate ab Kenntnis der Maßnahme geltend zu machen. Der Tag der
    Kenntnis zählt nicht mit (Lesart). Vor dem Inkrafttreten gibt es keine Antwort (`none`).
    @key 20001698/p17 -/
def anspruchEnde (kenntnis : Datum) : Option Ende :=
  if !zaehlbar kenntnis || kenntnis.toTag < inkrafttreten.toTag then none
  else some (fristEnde (kenntnis.plusMonate 6))

/-- § 18 Abs 1: Dienstnehmer können anstelle des Schadenersatzes (§ 17) die Unwirksamkeit der Maßnahme binnen eines Monats ab Kenntnis geltend machen,
    nach den Verfahrensvorschriften des Dienstverhältnisses (Lesart, siehe Kopf). Die Entschädigung für persönliche Beeinträchtigung bleibt davon
    unberührt. Die Regel gilt nur für Dienstverhältnisse, deren Regelung Landessache ist (`landessache`, Tatsache); sonst `none`.
    @key 20001698/p18/abs1 -/
def unwirksamkeitEnde (landessache : Bool) (kenntnis : Datum) : Option Ende :=
  if !landessache || !zaehlbar kenntnis || kenntnis.toTag < inkrafttreten.toTag then none
  else some (fristEnde (kenntnis.plusMonate 1))

/-- Beispiel: Kenntnis am 2. März 2026. Schadenersatz bis Mittwoch, 2. September 2026 (am 3. September zu spät). Unwirksamkeit bis
    Donnerstag, 2. April 2026 (am 3. April zu spät). -/
theorem vbg_anspruch_beispiel :
    (anspruchEnde ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (anspruchEnde ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (⟨2026, 9, 3⟩ : Datum).toTag) = some .nein ∧
    (unwirksamkeitEnde true ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (⟨2026, 4, 2⟩ : Datum).toTag) = some .ja ∧
    (unwirksamkeitEnde true ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (⟨2026, 4, 3⟩ : Datum).toTag) = some .nein ∧
    unwirksamkeitEnde false ⟨2026, 3, 2⟩ = none := by decide +kernel

/-- Vermutung: Wird die Benachteiligung geltend gemacht und gelingt der Beweis der Rechtfertigung nicht, gilt die Vermutung. Ohne Geltendmachung nicht. -/
theorem vbg_vermutung :
    repressalieVermutet true .nein = .ja ∧
    repressalieVermutet true .ja = .nein ∧
    repressalieVermutet true .offen = .offen ∧
    repressalieVermutet false .nein = .nein := by decide +kernel

/-! ## Strafen (§ 21) -/

/-- § 21 Abs 1 und 2: Eine Übertretung begeht, wer einen der Tatbestände des Abs 1 erfüllt (`vollendet`); der Versuch ist strafbar (`versucht`).
    Dazu braucht es Strafmündigkeit (`geboren`, § 4 Abs 1 VStG) und Verschulden (`verschulden`, § 5 VStG). Welche Handlung einen
    Tatbestand erfüllt, ist nicht modelliert.
    @key 20001698/p21/abs2 -/
def strafbar (vollendet versucht : Wertung) (geboren tattag : Datum) (verschulden : Wertung) : Wertung :=
  if !Datum.vollendetNachAblauf geboren tattag 14 then .nein
  else Wertung.und verschulden (Wertung.oder vollendet versucht)

/-- § 21 Abs 3: Geldstrafe bis zu 10 000 Euro, von der Bezirkshauptmannschaft, in Cent. Für den Landesvolksanwalt gilt Art 61 Abs 5 der
    Landesverfassung (nicht modelliert).
    @key 20001698/p21/abs3 -/
def hoechststrafeCent : Nat := 1000000

/-- Der Versuch ist strafbar, auch wenn die Tat nicht vollendet ist; ohne Tat und Versuch, ohne Verschulden und am oder vor dem
    14. Geburtstag ist nichts strafbar. 10 000 Euro sind 1 000 000 Cent. -/
theorem vbg_strafbar :
    strafbar .nein .ja ⟨1980, 1, 1⟩ ⟨2027, 3, 1⟩ .ja = .ja ∧
    strafbar .nein .nein ⟨1980, 1, 1⟩ ⟨2027, 3, 1⟩ .ja = .nein ∧
    strafbar .offen .nein ⟨1980, 1, 1⟩ ⟨2027, 3, 1⟩ .ja = .offen ∧
    strafbar .ja .nein ⟨1980, 1, 1⟩ ⟨2027, 3, 1⟩ .nein = .nein ∧
    strafbar .ja .nein ⟨2013, 3, 1⟩ ⟨2027, 3, 1⟩ .ja = .nein ∧
    strafbar .ja .nein ⟨2013, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = .ja ∧
    hoechststrafeCent = 1000000 := by decide +kernel

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: die Grenze 1600 in `zaehlbar` (technische Sperre, weil `Datum.toTag` erst ab 1600 zählt; kein
Geltungsfall liegt dort) und vertauschte Argumente von `Wertung.und` und `Wertung.oder`.
-/

/-- Inkrafttreten: am Tag selbst gilt das Gesetz, am Tag davor nicht. -/
example : eingangGilt ⟨⟨2022, 6, 14⟩, false, none⟩ = true ∧
    eingangGilt ⟨⟨2022, 6, 13⟩, false, none⟩ = false ∧
    abschnitt2Zeitlich true 10 ⟨1500, 1, 1⟩ = .offen ∧
    (anspruchEnde ⟨2022, 6, 14⟩).isSome = true ∧
    (anspruchEnde ⟨2022, 6, 13⟩).isSome = false ∧
    (unwirksamkeitEnde true ⟨2022, 6, 14⟩).isSome = true ∧
    (unwirksamkeitEnde true ⟨2022, 6, 13⟩).isSome = false := by
  decide +kernel

/-- Rückmeldung der externen Stelle: drei oder sechs Monate. -/
example : (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .offen ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .offen ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 9, 3⟩ : Datum).toTag) = some .nein := by
  decide +kernel

end AustrianLawLean.VbgHSchG.Hinweisgeber
