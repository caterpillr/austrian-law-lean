import AustrianLawLean.ArbVG.Zentralorgane76
import AustrianLawLean.ArbVG.ZentralbetriebsratGeschaeft83
import AustrianLawLean.LAG.Betriebsratsmandat
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Zentralbetriebsrat, Umlage und Fonds (§§ 325 bis 333 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 325 (`NOR40232944`), § 326 (`NOR40232945`), § 327 (`NOR40232946`), § 328 (`NOR40232947`), § 329 (`NOR40232948`), § 330 (`NOR40232949`), § 331 (`NOR40232950`), § 332 (`NOR40232951`), § 333 (`NOR40232952`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert.

Zitate:
* **§ 330 Abs 1 Satz 2:** „Sie darf höchstens 25% der Betriebsratsumlage betragen.“
* **§ 325 Abs 1 Satz 1:** „Der Zentralbetriebsrat besteht in Unternehmen bis zu 1 000 Arbeitnehmerinnen und Arbeitnehmern aus vier Mitgliedern.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 325 bis 333. VwGH und VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 325 mit § 80 Abs 1, § 326 mit § 81 Abs 1, 2 und 4, § 327 Abs 2 bis 5 mit § 82 Abs 2 bis 5, § 329 mit § 84, § 330 Abs 2 und 3 mit § 85 Abs 2 und 3, § 331 mit § 86, § 333 mit § 88.
Abweichend: Höchstsatz der Umlage 25 Prozent statt zehn (§ 85 Abs 1 ArbVG; 30 Prozent nach § 134a Abs 3 ArbVG in Betrieben der Gebietskörperschaften); keine Konzernvertretung unter den Zwecken; das Verbot geschäftsführender Ausschüsse (§ 83 Satz 2 ArbVG) fehlt; § 332 verweist auf § 319 Abs 2, 4 und 8; § 87 ArbVG verweist auf § 74 Abs 2, 4 bis 6 und 12, denen im LAG § 319 Abs 2, 4 bis 6 und 11 entsprechen.

## Nicht modelliert

* `@nicht-modelliert 20011524/p329/abs1: Sacherfordernisse nach § 317, gerechnet in `LAG.Betriebsratsfuehrung``

* `@nicht-modelliert 20011524/p333/abs1/satz3: Verweis auf § 300 Z 4 (Wahlgänge), gerechnet in `LAG.Betriebsratswahl``
* `@nicht-modelliert 20011524/p333/abs1/satz4: Anlass der erstmaligen Wahl, ohne Bedingung`
* `@nicht-modelliert 20011524/p333/abs2/satz2: Wiederwahl zulässig, ohne Bedingung`

* `@nicht-modelliert 20011524/p325/abs1/satz4: Verweis auf § 292 Abs 2 (Stichtag), gerechnet in `LAG.Betriebsratswahl``
* `@nicht-modelliert 20011524/p325/abs2: Sollvorschrift über die Vertretung`
* `@nicht-modelliert 20011524/p326/abs3: Sollvorschrift über die Wahlvorschläge`
* `@nicht-modelliert 20011524/p326/abs5: Verweis auf §§ 293 Abs 3, 296 Abs 2, 298 Abs 1, 299, 301 und 302, gerechnet in `LAG.Betriebsratswahl``
* `@nicht-modelliert 20011524/p327/abs1/satz2: Verweis auf § 303 Abs 1 Satz 2 und Abs 2, gerechnet in `LAG.Betriebsratsmandat``
* `@nicht-modelliert 20011524/p327/abs5/satz1: Verweis auf § 310 (Ersatzmitglieder), gerechnet in `LAG.Betriebsratsmandat``
* `@nicht-modelliert 20011524/p327/abs6: Verweis auf §§ 305 bis 307, gerechnet in `LAG.Betriebsratsmandat``
* `@nicht-modelliert 20011524/p332/t1/satz4: Verweis auf § 319 Abs 2, 4 und 8, gerechnet in `LAG.Betriebsratsfonds``

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 325 bis 333 LAG (Zentralbetriebsrat, Umlage, Fonds, Rechnungsprüfung) | `lag_zbrUmlage_grenzen`, `lag_zbrGroesse_grenzen`

namespace AustrianLawLean.LAG.Zentralbetriebsrat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.Zentralorgane76 (Ende)
open AustrianLawLean.ArbVG.ZentralbetriebsratGeschaeft83 (ZbrTraeger ZbrZweck ZbrBrFonds)

/-- § 325 Abs 1: Mitgliederzahl nach der Zahl der Arbeitnehmerinnen und Arbeitnehmer im Unternehmen.
    @key 20011524/p325/abs1/satz1
    @key 20011524/p325/abs1/satz2
    @key 20011524/p325/abs1/satz3 -/
def lag_zbrGroesse (arbeitnehmer : Nat) : Nat := ArbVG.Zentralorgane76.arbvgZbrGroesse arbeitnehmer

/-- § 326 Abs 1 Satz 2: Wie die Stimmen der Wählenden gewichtet werden (Wahlberechtigte geteilt durch Gewählte).
    @key 20011524/p326/abs1/satz1
    @key 20011524/p326/abs1/satz2 -/
def lag_wahlStimmen (l : List ArbVG.Zentralorgane76.Stimmen) : (Nat × Nat) × (Nat × Nat) := ArbVG.Zentralorgane76.arbvgGewichtet l

/-- § 326 Abs 2: Stimmzettel, persönlich oder im Postweg.
    @key 20011524/p326/abs2 -/
def lag_stimmabgabeZbr (mitStimmzettel persoenlich postweg : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgStimmabgabeZbr mitStimmzettel persoenlich postweg

/-- § 326 Abs 4 Satz 1 bis 3: Ist die Größe des Wahlvorstands zulässig?
    @key 20011524/p326/abs4/satz1
    @key 20011524/p326/abs4/satz2
    @key 20011524/p326/abs4/satz3 -/
def lag_wahlvorstandGroesseZulaessig (betriebsraete groesse : Nat) (alleBetriebsraeteStimmenZu : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgWahlvorstandGroesseZulaessig betriebsraete groesse alleBetriebsraeteStimmenZu

/-- § 326 Abs 4 Satz 4: Wie viele Mitglieder entsendet der größere Betrieb, wenn es nur zwei Betriebsräte gibt?
    @key 20011524/p326/abs4/satz4 -/
def lag_wahlvorstandAusGroesserem (betriebsraete : Nat) : Nat := ArbVG.Zentralorgane76.arbvgWahlvorstandAusGroesserem betriebsraete

/-- § 326 Abs 4 Satz 5: Ist die Wahl innerhalb von vier Wochen ab der Bestellung durchgeführt?
    @key 20011524/p326/abs4/satz5 -/
def lag_zbrWahlInFrist (bestellt wahltag : Datum) : Wertung := Betriebsuebergang.abBis bestellt (bestellt.plusTage 28) wahltag

/-- § 327 Abs 1: Läuft die fünfjährige Tätigkeitsdauer am Tag `tag`? Am fünften Jahrestag `offen`.
    @key 20011524/p327/abs1/satz1 -/
def lag_zbrDauerLaeuft (beginn tag : Datum) : Wertung := Betriebsratsmandat.lag_taetigkeitLaeuft beginn tag

/-- § 327 Abs 2: Endet die Tätigkeit vorzeitig?
    @key 20011524/p327/abs2/satz1
    @key 20011524/p327/abs2/z1
    @key 20011524/p327/abs2/z2
    @key 20011524/p327/abs2/z3
    @key 20011524/p327/abs2/z4
    @key 20011524/p327/abs2/z5
    @key 20011524/p327/abs2/z6 -/
def lag_zbrEndet (e : Ende) : Bool := ArbVG.Zentralorgane76.arbvgZbrEndet e

/-- § 327 Abs 3: Erlischt die Mitgliedschaft?
    @key 20011524/p327/abs3/satz1
    @key 20011524/p327/abs3/z1
    @key 20011524/p327/abs3/z2
    @key 20011524/p327/abs3/z3 -/
def lag_zbrMitgliedschaftEndet (dauerEndet ruecktritt betriebsratsMitgliedschaftEndet : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgZbrMitgliedschaftEndet dauerEndet ruecktritt betriebsratsMitgliedschaftEndet

/-- § 327 Abs 4: Darf die Fortsetzung beschlossen werden? `beschluss308`: Fortsetzungsbeschluss im wieder aufgenommenen Betrieb.
    @key 20011524/p327/abs4/satz1
    @key 20011524/p327/abs4/z1
    @key 20011524/p327/abs4/z2 -/
def lag_zbrFortsetzung (endeWegenStilllegung wiederaufgenommen beschlossen dauerOffen beschluss308 : Bool) (mitglieder mandate : Nat) : Bool :=
  ArbVG.Zentralorgane76.arbvgZbrFortsetzung endeWegenStilllegung wiederaufgenommen beschlossen dauerOffen beschluss308 mitglieder mandate

/-- § 327 Abs 5 Satz 2: Wer rückt nach? Ohne passendes Ersatzmitglied entsendet die Gruppe ein anderes Betriebsratsmitglied.
    @key 20011524/p327/abs5/satz2 -/
def lag_zbrNachfolger (ersatzAufVorschlag : Option Nat) (entsandt : Nat) : Nat := ArbVG.Zentralorgane76.arbvgZbrErsatz ersatzAufVorschlag entsandt

/-- Ausschüsse des Zentralbetriebsrats nach § 328. -/
inductive Ausschuss where
  | einzelfall
  | geschaeftsordnung
  | geschaeftsfuehrend
  deriving DecidableEq, Repr

/-- § 328: Welche Ausschüsse gibt es? Zum geschäftsführenden Ausschuss schweigt das LAG (das ArbVG verbietet ihn ausdrücklich): `offen`.
    @key 20011524/p328/t1 -/
def lag_zbrAusschuss (a : Ausschuss) : Wertung :=
  match a with
  | .einzelfall | .geschaeftsordnung => .ja
  | .geschaeftsfuehrend => .offen

/-- § 329 Abs 1 und 2: Aus welchem Fonds kommen die Barauslagen?
    @key 20011524/p329/abs2 -/
def lag_zbrBarauslagenTraeger (zbrFondsErrichtet : Bool) : ZbrTraeger :=
  ArbVG.ZentralbetriebsratGeschaeft83.zbrBarauslagenTraeger zbrFondsErrichtet

/-- § 330 Abs 1 Satz 2: Höchstens 25 Prozent der Betriebsratsumlage.
    @key 20011524/p330/abs1/satz2 -/
def lag_zbrUmlageZulaessig (betriebsratsumlageCent zbrUmlageCent : Nat) : Bool := decide (100 * zbrUmlageCent ≤ 25 * betriebsratsumlageCent)

/-- § 330 Abs 1 Satz 1 und § 331: Darf die Umlage diesem Zweck dienen? Geschäftsführung des Zentralbetriebsrats oder Wohlfahrtseinrichtung; eine Konzernvertretung
    nennt das LAG nicht.
    @key 20011524/p330/abs1/satz1
    @key 20011524/p331/t1/satz2 -/
def lag_zbrZweckZulaessig (z : ZbrZweck) : Bool :=
  match z with
  | .geschaeftsfuehrungZbr | .wohlfahrtseinrichtung => true
  | .geschaeftsfuehrungKonzern | .wohlfahrtsmassnahme => false

/-- § 330 Abs 2: Beschluss der Betriebsräteversammlung auf Antrag des Zentralbetriebsrates oder eines Betriebsrates.
    @key 20011524/p330/abs2/satz1
    @key 20011524/p330/abs2/satz2 -/
def lag_zbrUmlageBeschluss (antragZbrOderBr versammlungBeschliesst : Bool) : Bool := antragZbrOderBr && versammlungBeschliesst

/-- § 330 Abs 3: Wie viel behält der Fonds des Betriebs, wie viel geht an den Zentralbetriebsratsfonds? Ergebnis: (Zentralbetriebsratsfonds, Betriebsratsfonds); `none`, wenn die Zentralbetriebsratsumlage
    die 25 Prozent des Abs 1 übersteigt.
    @key 20011524/p330/abs3 -/
def lag_zbrAbfuehrung (einbehaltenCent zbrUmlageCent : Nat) : Option (Nat × Nat) :=
  if lag_zbrUmlageZulaessig einbehaltenCent zbrUmlageCent then some (zbrUmlageCent, einbehaltenCent - zbrUmlageCent) else none

/-- § 331 Satz 1: Ist der Fonds entstanden (Eingänge aus der Umlage oder gewidmetes Vermögen)?
    @key 20011524/p331/t1/satz1 -/
def lag_zbrFondsEntstanden (gewidmetCent : Nat) : Bool := decide (0 < gewidmetCent)

/-- § 332 Satz 1: Ist der Fonds aufzulösen? Wenn die Voraussetzungen für den Zentralbetriebsrat dauernd weggefallen sind.
    @key 20011524/p332/t1/satz1 -/
def lag_zbrFondsAufzuloesen (voraussetzungenWeggefallen : Bool) (dauernd : Wertung) : Wertung :=
  (Wertung.ofBool voraussetzungenWeggefallen).und dauernd

/-- § 332 Satz 2 und 3: Anteil eines Betriebsratsfonds (Zähler, Nenner) nach der Zahl der beitragspflichtigen Arbeitnehmerinnen und Arbeitnehmer; nur Fonds, aus deren
    Umlage Beiträge geleistet wurden.
    @key 20011524/p332/t1/satz2
    @key 20011524/p332/t1/satz3 -/
def lag_zbrAnteil (alle : List ZbrBrFonds) (f : ZbrBrFonds) : Nat × Nat := ArbVG.ZentralbetriebsratGeschaeft83.zbrAnteil alle f

/-- § 333 Abs 1 Satz 1, 2 und 4: Darf die Person Rechnungsprüferin oder Rechnungsprüfer sein?
    @key 20011524/p333/abs1/satz1
    @key 20011524/p333/abs1/satz2 -/
def lag_zbrPrueferWaehlbar (inVersammlung imZentralbetriebsrat : Bool) : Bool := inVersammlung && !imZentralbetriebsrat

/-- § 333 Abs 1 Satz 1: Gewählt mit der Mehrheit der abgegebenen Stimmen? `none` bei unmöglichen Zahlen. -/
def lag_zbrPrueferGewaehlt (stimmen abgegeben : Nat) : Option Bool := ArbVG.ZentralbetriebsratGeschaeft83.zbrPrueferGewaehlt stimmen abgegeben

/-- § 333 Abs 2 Satz 1: Läuft die Tätigkeit der Rechnungsprüfung (fünf Jahre) am Tag `tag`?
    @key 20011524/p333/abs2/satz1 -/
def lag_zbrPrueferLaeuft (gewaehlt tag : Datum) : Wertung := Betriebsratsmandat.lag_taetigkeitLaeuft gewaehlt tag

/-! ## Sätze -/

/-- Ränder: persönliche Stimmabgabe allein genügt; der achtundzwanzigste Tag (Bestellung am Dienstag, 8. Juni 2027). -/
theorem lag_zbrWahl_raender :
    lag_stimmabgabeZbr true true false = true ∧ lag_zbrWahlInFrist ⟨2027, 6, 8⟩ ⟨2027, 7, 6⟩ = .ja ∧
    lag_zbrWahlInFrist ⟨2027, 6, 8⟩ ⟨2027, 7, 7⟩ = .nein := by decide +kernel

/-- Zentralbetriebsrat: 4 Mitglieder bis 1 000, dann je 500, ab 5 000 je 1 000. -/
theorem lag_zbrGroesse_grenzen :
    lag_zbrGroesse 1000 = 4 ∧ lag_zbrGroesse 1001 = 5 ∧ lag_zbrGroesse 5000 = 12 ∧ lag_zbrGroesse 5001 = 13 ∧ lag_zbrGroesse 6000 = 13 := by decide

/-- Umlage höchstens 25 Prozent; das ArbVG erlaubt nur zehn. -/
theorem lag_zbrUmlage_grenzen :
    lag_zbrUmlageZulaessig 1000 250 = true ∧ lag_zbrUmlageZulaessig 1000 251 = false ∧
    ArbVG.ZentralbetriebsratGeschaeft83.zbrUmlageZulaessig false 1000 250 = false ∧
    lag_zbrZweckZulaessig .wohlfahrtseinrichtung = true ∧ lag_zbrZweckZulaessig .geschaeftsfuehrungKonzern = false ∧
    lag_zbrZweckZulaessig .geschaeftsfuehrungZbr = true ∧ lag_zbrUmlageBeschluss true false = false ∧
    lag_zbrUmlageBeschluss true true = true ∧ lag_zbrAbfuehrung 100 25 = some (25, 75) ∧ lag_zbrAbfuehrung 100 26 = none ∧
    lag_zbrAbfuehrung 24 25 = none ∧ lag_zbrFondsEntstanden 0 = false ∧ lag_zbrFondsEntstanden 1 = true ∧
    lag_zbrFondsAufzuloesen true .ja = .ja ∧ lag_zbrFondsAufzuloesen true .offen = .offen ∧ lag_zbrFondsAufzuloesen false .ja = .nein := by decide

/-- Wahl, Wahlvorstand, Dauer und Ende. -/
theorem lag_zbrWahl_und_ende :
    lag_stimmabgabeZbr true false true = true ∧ lag_stimmabgabeZbr false true true = false ∧
    lag_wahlvorstandGroesseZulaessig 5 5 false = true ∧ lag_wahlvorstandGroesseZulaessig 5 3 false = false ∧
    lag_wahlvorstandGroesseZulaessig 5 3 true = true ∧ lag_wahlvorstandAusGroesserem 2 = 2 ∧ lag_wahlvorstandAusGroesserem 3 = 1 ∧
    lag_zbrWahlInFrist ⟨2027, 6, 7⟩ ⟨2027, 7, 5⟩ = .ja ∧ lag_zbrWahlInFrist ⟨2027, 6, 7⟩ ⟨2027, 7, 6⟩ = .nein ∧
    lag_zbrWahlInFrist ⟨2027, 6, 7⟩ ⟨2027, 6, 6⟩ = .offen ∧ lag_zbrDauerLaeuft ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = .ja ∧
    lag_zbrDauerLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = .offen ∧ lag_zbrDauerLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = .nein ∧
    lag_zbrEndet (.wenigerAlsDrei 2) = true ∧ lag_zbrEndet (.wenigerAlsDrei 3) = false ∧
    lag_zbrMitgliedschaftEndet false false false = false ∧ lag_zbrMitgliedschaftEndet false false true = true ∧
    lag_zbrFortsetzung true true true true true 2 4 = true ∧ lag_zbrFortsetzung true true true true true 1 4 = false ∧
    lag_zbrNachfolger (some 2) 5 = 2 ∧ lag_zbrNachfolger none 5 = 5 := by decide +kernel

/-- Rechnungsprüfung, Ausschüsse, Träger und Aufteilung. -/
theorem lag_zbrPruefung_und_fonds :
    lag_zbrPrueferWaehlbar true false = true ∧ lag_zbrPrueferWaehlbar true true = false ∧
    lag_zbrPrueferGewaehlt 3 5 = some true ∧ lag_zbrPrueferGewaehlt 2 4 = some false ∧ lag_zbrPrueferGewaehlt 5 4 = none ∧
    lag_zbrPrueferLaeuft ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ lag_zbrPrueferLaeuft ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    lag_zbrAusschuss .einzelfall = .ja ∧ lag_zbrAusschuss .geschaeftsfuehrend = .offen ∧
    (lag_zbrBarauslagenTraeger true matches .zentralbetriebsratsfonds) = true ∧ (lag_zbrBarauslagenTraeger false matches .betriebsratsfondsEntsendend) = true ∧
    lag_zbrAnteil [⟨true, 30⟩, ⟨true, 10⟩, ⟨false, 60⟩] ⟨true, 30⟩ = (30, 40) := by decide +kernel

end AustrianLawLean.LAG.Zentralbetriebsrat
