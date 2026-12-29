import AustrianLawLean.Grundlagen.Fristende

/-!
# Faire-Wettbewerbsbedingungen-Gesetz (FWBG), 2. Abschnitt: Zahlungsfristen, Stornierung, Anwendungsbereich und Verbot unlauterer Handelspraktiken

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetzesnummer 10002393, Fassung vom 28. Dezember 2026 (Abruf für diese Sitzung), CC BY 4.0. Dokumentnummern (NOR):
§ 5a `NOR40240057`, § 5b `NOR40240058`, § 5c `NOR40240059`, § 5g `NOR40240063`, Anhang I `NOR40240067`, Anhang II `NOR40240068`,
§ 11 `NOR40271391`. Der Abschnitt geht auf die Richtlinie (EU) 2019/633 zurück (Umsetzung; der Richtlinientext ist hier nicht Maßstab).
Die Fassung ist die geltende; § 5a Abs 2 Z 6 ist laut RIS-Anmerkung mit Ablauf des 30. Dezember 2025 außer Kraft. Ihr Wortlaut
und das Außerkrafttreten stehen im Bundesgesetzblatt selbst (BGBl. I Nr. 239/2021, ausgegeben am 31. Dezember 2021): ‚Lieferanten, die einen Jahresumsatz von mehr als 350 Millionen Euro und höchstens 1 Milliarde Euro haben, an Käufer, die einen Jahresumsatz
von mehr als 5 Milliarden Euro haben.‘ und „§ 5a Abs. 2 Z 6 tritt mit 31. Dezember 2025 außer Kraft.“ Eine Übergangsregel für ältere
Liefervereinbarungen enthält § 11 Abs 5 für diese Ziffer nicht; das Modell stellt auf den Tag des Verhaltens ab (Lesart). Die Fassung des
Anhangs I und § 5c stammt aus dem Bundesgesetz BGBl. I Nr. 239/2021; sie gilt nach § 11 Abs 5 seit dem Tag nach der Kundmachung.
Liefervereinbarungen, die davor abgeschlossen wurden, mussten bis zum 1. Mai 2022 angepasst sein (§ 11 Abs 5 Satz 3). Das Modell
rechnet nur Sachverhalte nach dieser Fassung.

## Rechtsprechung

Keine im Modell. Die Abfragen unter dem Gesetzestitel und dem Kürzel ‚FWBG‘ (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte)
ergaben keine Treffer. Das RIS warnt, dass in der Justiz-Suche neuere Entscheidungen fehlen. Kartellgerichtliche Entscheidungen zu § 5c
sind nicht abgefragt. Null Treffer heißen nur, dass unter dieser Abfrage nichts verzeichnet ist.

## Geltungsbeginn

Die Fassung des Anhangs I und des § 5c stammt aus dem Bundesgesetz BGBl. I Nr. 239/2021; sie gilt nach § 11 Abs 5 seit dem Tag nach der
Kundmachung (der Tag steht nicht im hier abgerufenen Text). Liefervereinbarungen, die davor geschlossen wurden, mussten bis zum
1. Mai 2022 angepasst sein (§ 11 Abs 5 Satz 3). Nur `zahlungZulaessigAbStichtag`, `stornoKurzfristig` und `abschnittAnwendbarAm` prüfen
das Datum und geben vor dem 1. Mai 2022 `offen` (Stichtag konservativ gewählt). `zahlungZulaessig` und `verbotNach5c` prüfen keinen
Stichtag; sie gelten für Sachverhalte ab diesem Tag.
Der Anwendungsbereich rechnet die Z 6 (Lieferant über 350 Mio. bis 1 Mrd. Euro, Käufer über 5 Mrd. Euro) bis zum 30. Dezember 2025;
bei einem öffentlichen Käufer, für den Abs 4 nur Lieferanten bis 350 Mio. Euro nennt, ist dieser Fall `offen`.

## Lesarten

* Zahlungsfrist (Anhang I Z 1): Der Text sagt nichts zu freien Tagen. Das Modell rechnet mit der Regel für Zahlungsfristen aus
  `Grundlagen.Fristende` (Voreinstellung `Fristfunktion.zivilrecht`: Art 5 EuFrÜb, § 903 Satz 3 ABGB; beim Karfreitag `offen`). Der
  Rahmen ist ein Parameter.
* Lieferzeitraum (Anhang I Z 1, letzter Teil): „ist … anzunehmen, dass die vereinbarten Lieferzeiträume einen Monat nicht überschreiten“.
  Das Modell liest die Fiktion so, dass der Lieferzeitraum spätestens am Tag vor dem gleichen Tag des Folgemonats endet (Beginn 1. Mai,
  Ende höchstens 31. Mai); die Frist läuft dann von diesem Ende. Liegt die Lieferung nach diesem gekappten Ende, gibt das Modell
  `offen` (dann ist der Zeitraum, in dem geliefert wurde, anzugeben). Ob der Satz so zu lesen ist, ist eine Lesart.
* Stornierung (Anhang I Z 2): Die Regel gilt nur für verderbliche Erzeugnisse. Weniger als 30 Tage vor der Lieferung gilt in jedem Fall als
  kurzfristig. Darüber hinaus entscheidet der Maßstab „nach vernünftigem Ermessen“ (nicht modelliert), das Modell sagt dafür `offen`, nie `nein`.
* § 5g Abs 8: Treffen beide Sätze zu (Auskunft nach einem Bescheid nach Abs 7, die unrichtig ist), gilt im Modell der höhere
  Strafsatz (75 000 Euro). Das ist eine Lesart, weil der Text die beiden Sätze nicht gegeneinander abgrenzt.

## Befunde

* `zahlung_grenze_regelmaessig_verderblich`: Bei regelmäßiger Lieferung verderblicher Erzeugnisse, Lieferzeitraum-Ende 4. Mai 2026,
  endet die Zahlungsfrist am 3. Juni 2026. Am 4. Juni (Fronleichnam) ist die Zahlung verboten, weil die Frist am 3. Juni endet und nicht
  verschoben wird; der Feiertag wirkt darauf nicht.
* `zahlung_spaeterer_zeitpunkt`: Legt der Lieferant den Betrag am 20. Mai fest, ist der spätere Zeitpunkt maßgeblich (Ende am 19. Juni).
  Legt dagegen der Käufer den Betrag fest, zählt diese Festlegung nicht (letzter Satz der Z 1): die Frist endet am 3. Juni.
* `storno_29_tage`: Eine Stornierung 29 Tage vor der Lieferung ist `ja` kurzfristig, 30 Tage vorher `offen`, nie `nein`.
* `abschnitt_grenzen`: Die Umsatzgrenzen sind genau gezogen (Lieferant 2 Mio. Euro und Käufer 2 Mio. Euro: nicht erfasst; ein Cent mehr
  beim Käufer: erfasst). Sind weder Lieferant noch Käufer in der EU niedergelassen (Eingabe), gilt der Abschnitt nicht.
* `verbot_nie_offen`: Das Verbot nach § 5c Abs 1 ist für die Praktiken der Anhänge nie `offen`, sobald die Tatfrage (entspricht dem
  Anhang) beantwortet ist (ausgewiesen: folgt unmittelbar aus der Definition).
* `zahlung_monatsfiktion`: Ein vereinbarter Lieferzeitraum von zwei Monaten ab 1. Mai gilt als am 31. Mai beendet.
* `auskunft_strafe`: Ohne Bescheid nach Abs 7 ist nur eine unrichtige oder irreführende Auskunft strafbar (25 000 Euro); nach einem
  Bescheid jede fehlende, unvollständige oder unrichtige (75 000 Euro).

## Nicht modelliert

* § 1 bis § 4 (Verhaltensweisen unter Unternehmern, Lieferpflicht, Versorgungspflicht): Wertungen (‚sachlich gerechtfertigt‘,
  ‚Nahversorgung gefährdet‘), keine Zahl oder Frist. § 8 Abs 1 (Geldstrafe bis 2 180 Euro für Verstöße gegen § 5 Abs 1 und 2, Verweis auf
  § 370 GewO 1973) ist nicht formalisiert: der Betrag ist in der Fassung des RIS genannt, seine Aktualität ist nicht geprüft.
* § 5a Abs 3 (Dienstleistungen nach den Anhängen) und § 5b (Begriffe, Jahresumsatz nach Empfehlung 2003/361/EG): Eingabe, nicht formalisiert.
* § 5c Abs 3 (Ausnahmen nur zu Anhang I Z 1 lit a: Schulprogramme, Gesundheitsbehörden, Weinmusterverträge) und Anhang I Z 6 Satz 2
  (nur zu Z 6): Eingabe `ausnahme` in `verbotNach5c`, deren Voraussetzungen nicht formalisiert sind. § 5c Abs 2 (Wertaufteilungsklausel, Verzug nach UGB) und Abs 5 (Nichtigkeit): nicht modelliert.
* Anhang I Z 3 bis 11 und Anhang II Z 1 bis 6: Tatbestände, die als Tatfrage in die Eingabe gehen; keine Zahl und keine Frist,
  außer den oben genannten. Die Tatbestände sind nicht formalisiert.
* § 5g Abs 1 bis 7 und 9 (Verfahren vor der Ermittlungsbehörde): nicht modelliert. Nach § 5g Abs 7 hat die Rechtsmittelbehörde auf
  Antrag die aufschiebende Wirkung binnen zwei Wochen nach Vorlage des Rechtsmittels zuzuerkennen, wenn das gerechtfertigt ist.
* § 6 (Kartellgericht, Geldbuße bis 500 000 Euro, Bemessung), § 7 (Verfahren, Gerichtsgebühr 70 bis 3 500 Euro; § 7 Abs 3: Notfristen
  von vier Wochen für Rekurs gegen die Endentscheidung und Rekursgegenschrift), § 5d bis § 5f
  (Erstanlaufstelle, Schlichtung): Organisation und Bemessung; nicht formalisiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 5c, 5g, 11 und Anhang I, II FWBG (Zahlungsfristen, Stornierung, Anwendungsbereich, Verbot unlauterer Praktiken) | `zahlung_grenze_regelmaessig_verderblich`, `abschnitt_grenzen`
namespace AustrianLawLean.FWBG.Wettbewerb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatsachen einer Liefervereinbarung für die Zahlungsfrist (Anhang I Z 1). Alle Felder sind Eingaben. -/
structure Zahlungsfall where
  /-- Regelmäßige Lieferung nach der Liefervereinbarung (lit a) oder keine (lit b). -/
  regelmaessig : Bool
  /-- Verderbliche Agrar- und Lebensmittelerzeugnisse (30 statt 60 Tage). -/
  verderblich : Bool
  /-- Beginn des vereinbarten Lieferzeitraums (lit a; für die Fiktion eines Monats). -/
  lieferzeitraumBeginn : Datum
  /-- Ende des vereinbarten Lieferzeitraums, in dem geliefert wurde (lit a); Beginn und Ende gehören zu diesem Zeitraum. -/
  lieferzeitraumEnde : Datum
  /-- Tag der Lieferung (lit b). -/
  lieferung : Datum
  /-- Tag, an dem der zu zahlende Betrag festgelegt wurde. -/
  festlegung : Datum
  /-- Der Käufer legt den zu zahlenden Betrag fest (letzter Satz der Z 1). -/
  vonKaeuferFestgelegt : Bool

/-- Anhang I Z 1 lit a (30 oder 60 Tage). -/
def zahlungsTage (f : Zahlungsfall) : Nat :=
  if f.verderblich then 30 else 60

/-- Lesart (Anhang I Z 1, letzter Teil): Der Lieferzeitraum gilt als höchstens einen Monat lang, also endet er spätestens am Tag vor dem
    gleichen Tag des Folgemonats. -/
def lieferzeitraumEndeWirksam (f : Zahlungsfall) : Datum :=
  let kappe := Datum.vortag (Datum.plusMonate f.lieferzeitraumBeginn 1)
  if Datum.le f.lieferzeitraumEnde kappe then f.lieferzeitraumEnde else kappe

/-- Beginn der Zahlungsfrist. Basis: Ende des Lieferzeitraums (lit a) oder Tag der Lieferung (lit b). Ohne Festlegung durch den Käufer
    zählt der spätere der beiden Zeitpunkte (Basis und Festlegung); legt der Käufer den Betrag fest, bleibt es bei der Basis. -/
def zahlungsBeginn (f : Zahlungsfall) : Datum :=
  let basis := if f.regelmaessig then lieferzeitraumEndeWirksam f else f.lieferung
  if f.vonKaeuferFestgelegt then basis
  else if Datum.le basis f.festlegung then f.festlegung
  else basis

/-- Der rechnerische letzte Tag der Zahlungsfrist: Beginn plus 30 bzw. 60 Tage. -/
def zahlungsRechnerisch (f : Zahlungsfall) : Datum :=
  Datum.plusTage (zahlungsBeginn f) (zahlungsTage f)

/-- Anhang I Z 1: Eine Zahlung ‚mehr als 30 Tage‘ (bzw. 60) nach dem Beginn ist verboten. `ja`: die Zahlung am Tag `zahlung` ist
    rechtzeitig. `nein`: nach dem Ende der Frist. `offen`: Ende am Karfreitag, oder die Lieferung liegt nach dem gekappten
    Lieferzeitraum (lit a). Die Funktion setzt voraus, dass der Abschnitt gilt (`abschnittAnwendbarAm`) und keine Ausnahme des § 5c Abs 3
    greift (Schulprogramme, Gesundheitsbehörden, Weinmusterverträge); sie prüft keinen Stichtag. -/
def zahlungZulaessig (f : Zahlungsfall) (zahlung : Datum) (regel : Fristende.Fristfunktion := .zivilrecht) : Wertung :=
  if zahlung.jahr < 2000 || (zahlungsRechnerisch f).jahr < 2000 then .offen
  else if f.regelmaessig && Datum.lt (lieferzeitraumEndeWirksam f) f.lieferung then .offen
  else (regel.ende (Fristende.argKalender .offen) (zahlungsRechnerisch f).toTag).rechtzeitig zahlung.toTag

/-- Anhang I in der Fassung BGBl. I Nr. 239/2021 gilt für Zahlungen ab dem 1. Mai 2022 (Stichtag der Anpassungsfrist, § 11 Abs 5 Satz 3).
    Lesart: Ältere Vereinbarungen mussten bis dahin angepasst sein; eine Zahlung davor ist `offen`, danach gilt die Antwort aus `zahlungZulaessig`. -/
def zahlungZulaessigAbStichtag (f : Zahlungsfall) (zahlung : Datum) : Wertung :=
  if Datum.lt zahlung ⟨2022, 5, 1⟩ then .offen else zahlungZulaessig f zahlung

/-- Anhang I Z 2 gilt nur für verderbliche Erzeugnisse (`verderblich`), sonst `offen` (nicht geregelt). Eine Stornierung weniger als
    30 Tage vor der Lieferung gilt in jedem Fall als kurzfristig (`ja`). Sonst bleibt der Maßstab „nach vernünftigem Ermessen“ offen.
    Vor dem 1. Mai 2022 `offen` (Stichtag, siehe Dateikopf). -/
def stornoKurzfristig (verderblich : Bool) (lieferung storno : Datum) : Wertung :=
  if !verderblich then .offen
  else if Datum.lt storno ⟨2022, 5, 1⟩ then .offen
  else if Datum.le storno lieferung && Datum.lt lieferung (Datum.plusTage storno 30) then .ja else .offen

/-- § 5a Abs 2 Z 1 bis 5 (Z 6 bis Ende 2025 siehe `abschnittAnwendbarAm`), Beträge in Cent. Die Umsätze sind Eingaben (nach Empfehlung 2003/361/EG).
    `inEU`: Lieferant oder Käufer ist in der EU niedergelassen (Abs 3, eines von beiden genügt; Eingabe).
    `oeffentlicherKaeufer`: Abs 4 erfasst dann alle Lieferanten bis 350 Mio. Euro. -/
def abschnittAnwendbar (inEU oeffentlicherKaeufer : Bool) (lieferant kaeufer : Nat) : Bool :=
  inEU &&
  (if oeffentlicherKaeufer then decide (lieferant ≤ 35000000000)
   else (decide (lieferant ≤ 200000000) && decide (200000000 < kaeufer))
     || (decide (200000000 < lieferant) && decide (lieferant ≤ 1000000000) && decide (1000000000 < kaeufer))
     || (decide (1000000000 < lieferant) && decide (lieferant ≤ 5000000000) && decide (5000000000 < kaeufer))
     || (decide (5000000000 < lieferant) && decide (lieferant ≤ 15000000000) && decide (15000000000 < kaeufer))
     || (decide (15000000000 < lieferant) && decide (lieferant ≤ 35000000000) && decide (35000000000 < kaeufer)))

/-- Zahlungen vor dem 1. Mai 2022 sind `offen` (Geltungsbeginn, oben), auch wenn die neue Frist sonst `ja` sagen würde. -/
theorem zahlung_altvertrag :
    zahlungZulaessigAbStichtag ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2022, 4, 30⟩ = .offen ∧
    zahlungZulaessigAbStichtag ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 4⟩ = .nein := by decide +kernel

/-- Die Praktiken des Anhangs I, soweit für die Ausnahmen wesentlich. -/
inductive PraktikEins where
  /-- Z 1 lit a: Zahlung bei regelmäßiger Lieferung (Ausnahmen nach § 5c Abs 3). -/
  | zahlungRegelmaessig
  /-- Z 6: verweigerte schriftliche Bestätigung (Ausnahme nach Z 6 Satz 2). -/
  | bestaetigungVerweigert
  /-- Alle anderen Praktiken des Anhangs I: keine Ausnahme. -/
  | andere

/-- § 5c Abs 1 und 3: Der Tatbestand (die Praktik entspricht dem Anhang) ist eine Eingabe. Anhang I ist verboten; eine Ausnahme
    (`ausnahme`, Eingabe) wirkt nur bei Z 1 lit a (§ 5c Abs 3) und bei Z 6 (Anhang I Z 6 Satz 2). Anhang II ist verboten, außer die Praktik ist
    klar und eindeutig vereinbart (`vereinbart`). `nein`: nicht verboten nach § 5c Abs 1. -/
inductive Anhang where
  | eins (praktik : PraktikEins)
  | zwei

def verbotNach5c (anhang : Anhang) (vereinbart ausnahme : Bool) : Wertung :=
  match anhang with
  | .eins .zahlungRegelmaessig => if ausnahme then .nein else .ja
  | .eins .bestaetigungVerweigert => if ausnahme then .nein else .ja
  | .eins .andere => .ja
  | .zwei => if vereinbart then .nein else .ja

/-- § 5g Abs 8 (Geldstrafe bei Auskünften, Cent): 75 000 Euro nach einem Bescheid nach Abs 7 bei keiner, unvollständigen oder
    unrichtigen Auskunft; sonst 25 000 Euro bei einer unrichtigen oder irreführenden Auskunft. `none`: dieser Absatz trifft es nicht. -/
def auskunftsStrafeHoechst (nachBescheid keineOderUnvollstaendig unrichtigOderIrrefuehrend : Bool) : Option Nat :=
  if nachBescheid && (keineOderUnvollstaendig || unrichtigOderIrrefuehrend) then some 7500000
  else if unrichtigOderIrrefuehrend then some 2500000
  else none

/-- Ein Lieferzeitraum-Ende am 4. Mai 2026 (Montag), verderbliche Ware, regelmäßige Lieferung: die Frist endet am 3. Juni 2026. -/
theorem zahlung_grenze_regelmaessig_verderblich :
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 3⟩ = .ja ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 4⟩ = .nein := by decide +kernel

/-- Legt der Lieferant am 20. Mai fest, endet die Frist am 19. Juni. Legt der Käufer fest, bleibt das Ende am 3. Juni. -/
theorem zahlung_spaeterer_zeitpunkt :
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 20⟩, false⟩ ⟨2026, 6, 19⟩ = .ja ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 20⟩, false⟩ ⟨2026, 6, 20⟩ = .nein ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 20⟩, true⟩ ⟨2026, 6, 4⟩ = .nein := by decide +kernel

/-- Lieferzeitraum ab 1. Mai 2026 bis 30. Juni 2026 vereinbart, Lieferung am 1. Mai: er gilt als am 31. Mai beendet, die Frist endet am
    30. Juni. Bei einer Lieferung am 1. Juni ist der Zeitraum falsch angegeben: `offen`. -/
theorem zahlung_monatsfiktion :
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 6, 30⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 30⟩ = .ja ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 6, 30⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 7, 1⟩ = .nein ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 6, 30⟩, ⟨2026, 6, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 7, 1⟩ = .offen := by decide +kernel

/-- Lit b (keine regelmäßige Lieferung, nicht verderblich): 60 Tage ab der Lieferung am 4. Mai 2026 enden am 3. Juli 2026. -/
theorem zahlung_lit_b :
    zahlungZulaessig ⟨false, false, ⟨2026, 5, 4⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 7, 3⟩ = .ja ∧
    zahlungZulaessig ⟨false, false, ⟨2026, 5, 4⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 7, 4⟩ = .nein := by decide +kernel

/-- Stornierung 29 Tage vor der Lieferung ist kurzfristig, 30 Tage vorher ist es `offen`, nie `nein`. -/
theorem storno_29_tage :
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 12⟩ = .ja ∧
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 11⟩ = .offen ∧
    stornoKurzfristig false ⟨2026, 6, 10⟩ ⟨2026, 5, 12⟩ = .offen := by decide +kernel

/-- § 5a Abs 2 Z 6 (bis 30. Dezember 2025 in Kraft, BGBl. I Nr. 239/2021): Lieferant über 350 Mio. bis 1 Mrd. Euro, Käufer über
    5 Mrd. Euro (Cent). -/
def z6Erfasst (lieferant kaeufer : Nat) : Bool :=
  decide (35000000000 < lieferant) && decide (lieferant ≤ 100000000000) && decide (500000000000 < kaeufer)

/-- Anwendungsbereich mit Stichtag: vor dem 1. Mai 2022 `offen`; bis zum 30. Dezember 2025 auch Z 6 (bei öffentlichem Käufer `offen`,
    weil Abs 4 nur Lieferanten bis 350 Mio. Euro nennt); danach nur Z 1 bis 5 und Abs 4. -/
def abschnittAnwendbarAm (stichtag : Datum) (inEU oeffentlicherKaeufer : Bool) (lieferant kaeufer : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2022, 5, 1⟩ then .offen
  else if abschnittAnwendbar inEU oeffentlicherKaeufer lieferant kaeufer then .ja
  else if Datum.le stichtag ⟨2025, 12, 30⟩ && inEU && z6Erfasst lieferant kaeufer then
    (if oeffentlicherKaeufer then .offen else .ja)
  else .nein

theorem abschnitt_am :
    abschnittAnwendbarAm ⟨2021, 12, 1⟩ true false 200000000 200000001 = .offen ∧
    abschnittAnwendbarAm ⟨2025, 12, 30⟩ true false 35000000001 500000000001 = .ja ∧
    abschnittAnwendbarAm ⟨2025, 12, 30⟩ true false 35000000001 500000000000 = .nein ∧
    abschnittAnwendbarAm ⟨2025, 12, 30⟩ true false 100000000001 500000000001 = .nein ∧
    abschnittAnwendbarAm ⟨2025, 12, 30⟩ true true 35000000001 500000000001 = .offen ∧
    abschnittAnwendbarAm ⟨2025, 12, 31⟩ true false 35000000001 500000000001 = .nein ∧
    abschnittAnwendbarAm ⟨2026, 1, 1⟩ true false 35000000001 1000000001 = .nein ∧
    abschnittAnwendbarAm ⟨2026, 1, 1⟩ true false 200000001 1000000001 = .ja := by decide +kernel

/-- Stichtage und Grenzen der Z 6: am 30. April 2022 `offen`, ab 1. Mai nicht mehr; der Lieferant mit genau 350 Mio. Euro fällt nicht
    unter Z 6 (öffentlicher Käufer: Abs 4, `ja`), einen Cent darüber bis genau 1 Mrd. Euro schon. -/
theorem abschnitt_stichtag_grenzen :
    abschnittAnwendbarAm ⟨2022, 4, 30⟩ true false 200000000 200000001 = .offen ∧
    abschnittAnwendbarAm ⟨2022, 5, 1⟩ true false 200000000 200000001 = .ja ∧
    abschnittAnwendbarAm ⟨2022, 5, 1⟩ true false 200000000 200000000 = .nein ∧
    z6Erfasst 35000000000 500000000001 = false ∧ z6Erfasst 35000000001 500000000001 = true ∧
    z6Erfasst 100000000000 500000000001 = true := by decide +kernel

/-- Die Umsatzgrenzen sind genau gezogen: 2 Mio. Euro beim Lieferanten und 2 Mio. Euro beim Käufer sind nicht erfasst; ein Cent mehr
    beim Käufer ist erfasst. Ein Lieferant über 2 Mio. Euro und ein Käufer über 10 Mio. Euro sind erfasst (Z 2). -/
theorem abschnitt_grenzen :
    abschnittAnwendbar true false 200000000 200000001 = true ∧
    abschnittAnwendbar true false 200000000 200000000 = false ∧
    abschnittAnwendbar true false 200000001 1000000001 = true ∧
    abschnittAnwendbar true false 200000001 1000000000 = false ∧
    abschnittAnwendbar true true 35000000000 0 = true ∧
    abschnittAnwendbar true true 35000000001 0 = false ∧
    abschnittAnwendbar false false 200000000 200000001 = false := by decide +kernel

/-- Das Verbot nach § 5c Abs 1 ist nie `offen`, sobald die Tatfrage beantwortet ist. -/
theorem verbot_nie_offen (a : Anhang) (v w : Bool) : verbotNach5c a v w ≠ .offen := by
  cases a with
  | eins p => cases p <;> cases v <;> cases w <;> decide
  | zwei => cases v <;> cases w <;> decide

/-- § 5c Abs 1: Anhang I ist verboten, Anhang II nur ohne klare Vereinbarung. -/
theorem verbot_beispiele :
    verbotNach5c (.eins .zahlungRegelmaessig) false false = .ja ∧
    verbotNach5c (.eins .zahlungRegelmaessig) false true = .nein ∧
    verbotNach5c (.eins .bestaetigungVerweigert) false true = .nein ∧
    verbotNach5c (.eins .andere) false true = .ja ∧
    verbotNach5c .zwei true false = .nein ∧
    verbotNach5c .zwei false false = .ja := by decide +kernel

/-- § 5g Abs 8: ohne Bescheid nur unrichtige oder irreführende Auskünfte (25 000 Euro); nach einem Bescheid auch fehlende oder
    unvollständige (75 000 Euro). -/
theorem auskunft_strafe :
    auskunftsStrafeHoechst false true false = none ∧
    auskunftsStrafeHoechst false false true = some 2500000 ∧
    auskunftsStrafeHoechst true true false = some 7500000 ∧
    auskunftsStrafeHoechst true false false = none := by decide +kernel

end AustrianLawLean.FWBG.Wettbewerb
