import AustrianLawLean.ABGB.Solidarschuld
import AustrianLawLean.ASVG.Legalzession332
import AustrianLawLean.Grundlagen.Fristende

/-!
# Haftung des Dienstgebers gegenüber der Sozialversicherung (§§ 334, 335, 337 Abs 1 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`):
§ 334 (`NOR12093872`), § 335 (`NOR40123300`), § 337 (`NOR12093875`). Eine Abfrage zum 1. Juli 2027 liefert für §§ 334 und 337
dieselben Dokumentnummern.

Der Dienstgeber (oder wer ihm nach § 333 Abs 4 gleichsteht) haftet dem Verletzten nur bei Vorsatz (§ 333, `ASVG.Dienstgeberhaftung`),
der Sozialversicherung aber schon bei grober Fahrlässigkeit für alle Leistungen.

Zitate:
* **§ 334 Abs 1 ASVG:** „Hat der Dienstgeber oder ein ihm gemäß § 333 Abs. 4 Gleichgestellter den Arbeitsunfall oder die
  Berufskrankheit vorsätzlich oder durch grobe Fahrlässigkeit verursacht, so hat er den Trägern der Sozialversicherung alle nach
  diesem Bundesgesetz zu gewährenden Leistungen zu ersetzen. Dies gilt nicht in den Fällen von Leistungen nach § 213a.“
* **§ 334 Abs 3 ASVG:** „Durch ein Mitverschulden des Versicherten wird die Haftung gemäß Abs. 1 weder aufgehoben noch gemindert.“
* **§ 334 Abs 5 ASVG:** „so kann der Träger der Sozialversicherung auf den Ersatz ganz oder teilweise verzichten, wenn die
  wirtschaftlichen Verhältnisse des Verpflichteten dies begründen.“
* **§ 335 Abs 2 ASVG:** „haften mit der juristischen Person als Dienstgeber die Mitglieder des geschäftsführenden Organes oder die
  zur Geschäftsführung berechtigten Personen zur ungeteilten Hand“.
* **§ 337 Abs 1 ASVG:** „Der Ersatzanspruch des Versicherungsträgers gemäß § 334 verjährt in drei Jahren nach der ersten
  rechtskräftigen Feststellung der Entschädigungspflicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. 12. 2026, Justiz: § 334 (122 Treffer, die ersten 10 gelesen), § 335 (12, 10 gelesen), § 337 (4). VwGH und VfGH
nicht abgefragt.
* RS0030510: »Grobe Fahrlässigkeit nach ASVG ist der auffallenden Sorglosigkeit nach bürgerlichem Recht gleichzusetzen.«
* RS0030644, RS0085373: grob nur bei auffallender Vernachlässigung und wahrscheinlich (nicht bloß möglich) vorhersehbarem Schaden.
* RS0052197: »Die Übertretung von Dienstnehmerschutzbestimmungen und Unfallverhütungsvorschriften muss an sich noch kein grobes
  Verschulden begründen.« Deshalb ist grobe Fahrlässigkeit Eingabe als Wertung, nicht aus einem Verstoß abgeleitet.
* RS0030372: mehrere nicht grobe Fehlhandlungen können zusammen grob sein.
* RS0085010: »Maßgebend für den Beginn des Laufes der Verjährungsfrist ist in diesem Fall der Zeitpunkt in dem über die Feststellung
  der Leistung des Versicherungsträgers eine Entscheidung vorliegt, die keinem weiteren Rechtszug (Klage, Berufung) unterliegt.«
* RS0131898 (2Ob73/17z): § 335 Abs 1 gilt auch bei grobem Verschulden eines Repräsentanten der juristischen Person (über den Wortlaut
  hinaus; siehe Spannungen). RS0121425, RS0114736: Träger der Ausbildung nach Abs 3.
* RS0085409: Abs 3 gilt nicht für Einrichtungen, die nur im Rahmen von Schulveranstaltungen aufgesucht werden.

## Spannungen

### § 335 Abs 1: Repräsentanten

**Art:** Ergänzung. **Wortlaut:** Verursachung durch ein Mitglied des geschäftsführenden Organes oder einen unbeschränkt haftenden
Gesellschafter. **Rechtsprechung:** RS0131898 erstreckt das bei juristischen Personen auf Repräsentanten. **Modell:** Repräsentant
einer juristischen Person zählt; bei OG und KG offen.

## Befunde

* **Regress schon bei grober Fahrlässigkeit, ohne Mitschuld-Abzug (`grob_haftet_trotz_kein_ersatz_fuer_verletzte`):** Der Verletzte hat bei grober Fahrlässigkeit des Dienstgebers keinen Schadenersatz, die
  Versicherung kann ihre Leistungen vom Dienstgeber fordern, und ein Mitverschulden des Versicherten mindert das nicht.

## Annahmen

1. Vorsatz und grobe Fahrlässigkeit sind Wertungen (Voreinstellung offen).
2. Die Verjährungsfrist beginnt mit der Rechtskraft der ersten Feststellung (RS0085010); ein Ende an Samstag, Sonntag oder
   Feiertag ist offen.

## Nicht modelliert

* Fristverlängerungen und Hemmungen des Frühjahrs 2020 (COVID-19); ob sie § 337 erfassen, ist nicht geprüft.
* § 334 Abs 4: der Kapitalwert selbst (§ 184) ist Eingabe.
* § 334 Abs 1: ob eine Person dem Dienstgeber nach § 333 Abs 4 gleichsteht, ist Eingabe (`ASVG.Dienstgeberhaftung.Schaediger`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 334, 335, 337 Abs 1 ASVG, OGH RS0131898, RS0085010 | `grob_haftet_trotz_kein_ersatz_fuer_verletzte`, `kein_verzicht_bei_vorsatz`, `regress334_verjaehrt_nach_drei_jahren`

namespace AustrianLawLean.ASVG.DienstgeberRegress334

open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.ASVG.Dienstgeberhaftung (Schaediger)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Haftung (§ 334) -/

/-- § 334 Abs 1 Satz 1: Haftet der Dienstgeber oder ein Gleichgestellter? Vorsätzlich oder grob fahrlässig verursacht. Für andere
    Schädiger und für Ereignisse, die weder Arbeitsunfall noch Berufskrankheit sind, sagt die Bestimmung nichts (offen).
    @key 10008147/p334/abs1/satz1 -/
def haftet334 (arbeitsunfallOderBK : Bool) (schaediger : Schaediger) (vorsatz grobeFahrlaessigkeit : Wertung) : Wertung :=
  if !arbeitsunfallOderBK then offen
  else match schaediger with
  | .anderer => offen
  | _ => vorsatz.oder grobeFahrlaessigkeit

/-- Art der Leistung der Sozialversicherung. -/
inductive Leistungsart where
  | krankenbehandlung
  | rente
  | pension
  | integritaetsabgeltung213a
  | sonstige
  deriving DecidableEq, Repr

/-- § 334 Abs 1: alle Leistungen, ausgenommen die Integritätsabgeltung nach § 213a (Cent).
    @key 10008147/p334/abs1/satz2 -/
def ersatz334 (leistungen : List (Leistungsart × Nat)) : Nat :=
  (leistungen.filter (fun l => l.1 ≠ .integritaetsabgeltung213a)).foldl (fun s l => s + l.2) 0

/-- § 334 Abs 2: § 328 gilt entsprechend (`ASVG.Sozialhilfeersatz324.abgeltung328`).
    @key 10008147/p334/abs2 -/
def pauschale334 (arbeitsunfaehig : Bool) (tage krankengeld : Nat) : Option Rat :=
  Sozialhilfeersatz324.abgeltung328 arbeitsunfaehig tage krankengeld

/-- § 334 Abs 1 und 3: Was nach § 334 geschuldet wird: bei feststehender Haftung die Leistungen (ohne § 213a), ohne Haftung nichts,
    bei offener Haftung keine Angabe. Ein Mitverschulden des Versicherten ändert nichts (Anteil in Prozent).
    @key 10008147/p334/abs3 -/
def geschuldet334 (haftung : Wertung) (_mitverschuldenProzent : Nat) (leistungen : List (Leistungsart × Nat)) : Option Nat :=
  match haftung with
  | .ja => some (ersatz334 leistungen)
  | .nein => some 0
  | .offen => none

/-- § 334 Abs 4: Nur der Unfallversicherungsträger kann statt einer Rente deren Kapitalwert (§ 184) verlangen.
    @key 10008147/p334/abs4 -/
def renteForderung (unfallversicherung verlangtKapitalwert : Bool) (laufend kapitalwert : Nat) : Nat :=
  if unfallversicherung && verlangtKapitalwert then kapitalwert else laufend

/-- § 334 Abs 5: Ganz oder teilweise verzichten kann der Träger nur ohne Vorsatz und bei begründenden wirtschaftlichen
    Verhältnissen; er kann, muss nicht (`ja` heißt möglich).
    @key 10008147/p334/abs5 -/
def verzichtMoeglich (vorsatz wirtschaftlicheVerhaeltnisse : Wertung) : Wertung := vorsatz.nicht.und wirtschaftlicheVerhaeltnisse

/-! ## Juristische Personen (§ 335) -/

/-- Rechtsform des Dienstgebers. -/
inductive Rechtsform where
  | juristischePerson
  | offeneGesellschaft
  | kommanditgesellschaft
  | sonstige
  deriving DecidableEq, Repr

/-- Wer den Unfall verursacht hat. -/
inductive Handelnder where
  | organmitglied
  | unbeschraenktHaftenderGesellschafter
  | repraesentant
  | sonstiger
  deriving DecidableEq, Repr

/-- § 335 Abs 1: Werden §§ 333, 334 auf eine juristische Person, OG oder KG angewendet, weil ein Organmitglied (bei der
    juristischen Person) oder ein unbeschränkt haftender Gesellschafter (bei OG und KG) verursacht hat? Bei juristischen Personen
    zählt nach RS0131898 auch ein Repräsentant.
    @key 10008147/p335/abs1 -/
def zurechnung335 : Rechtsform → Handelnder → Wertung
  | .sonstige, _ => offen
  | .juristischePerson, .organmitglied => ja
  | .juristischePerson, .repraesentant => ja
  | .juristischePerson, _ => nein
  | _, .unbeschraenktHaftenderGesellschafter => ja
  | _, .repraesentant => offen
  | _, _ => nein

/-- § 335 Abs 2: Mit der juristischen Person haften die Organmitglieder oder Geschäftsführer, die selbst vorsätzlich (bei § 334
    auch grob fahrlässig) verursacht haben, zur ungeteilten Hand.
    @key 10008147/p335/abs2 -/
def haftetPersoenlich (fuer334 : Bool) (selbstVorsatz selbstGrob : Wertung) : Wertung :=
  if fuer334 then selbstVorsatz.oder selbstGrob else selbstVorsatz

/-- § 335 Abs 2 mit §§ 891, 893 ABGB: Was nach einer Zahlung noch von allen Mithaftenden zu fordern ist
    (`ABGB.Solidarschuld.restforderungCent`). -/
def restGegenAlle (gesamtCent gezahltCent : Nat) : Nat := ABGB.Solidarschuld.restforderungCent gesamtCent gezahltCent

/-- Versichertenstatus nach § 335 Abs 3. -/
inductive Status where
  /-- § 4 Abs 1 Z 4, 5 oder 8 (Ausbildungsverhältnis). -/
  | ausbildung4
  /-- § 8 Abs 1 Z 3 lit c (Rehabilitation, Gesundheitsvorsorge). -/
  | liteC
  | liteH
  | liteI
  | liteL
  | liteM
  | sonstiger
  deriving DecidableEq, Repr

/-- § 335 Abs 3: Für diese Pflichtversicherten steht der Träger der Einrichtung dem Dienstgeber gleich (§§ 333, 334, Abs 1 und 2).
    @key 10008147/p335/abs3 -/
def traegerStehtDienstgeberGleich : Status → Bool
  | .sonstiger => false
  | _ => true

/-! ## Verjährung (§ 337 Abs 1) -/

/-- § 337 Abs 1: drei Jahre nach der ersten rechtskräftigen Feststellung der Entschädigungspflicht; ohne eine solche läuft die
    Frist nicht (`none`).
    @key 10008147/p337/abs1 -/
def rechtzeitig337 (feststellungRechtskraft : Option Datum) (klage : Datum) : Option Wertung :=
  feststellungRechtskraft.map (fun r => rechtzeitigMitOderOhneVerschiebung (r.plusJahre 3) klage)

/-! ## Sätze -/

/-- § 334 Abs 1 und § 333 Abs 1 nebeneinander: Grobe Fahrlässigkeit des Dienstgebers bei Körperschaden gibt dem Verletzten keinen
    Ersatz (`Dienstgeberhaftung.ergebnis`), der Sozialversicherung aber den Regress. -/
theorem grob_haftet_trotz_kein_ersatz_fuer_verletzte (s u v : Nat) :
    let f : Dienstgeberhaftung.Fall :=
      { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .grob }
    Dienstgeberhaftung.ergebnis f s u v = .keinErsatz ∧ haftet334 true .dienstgeber nein ja = ja := by
  exact ⟨Dienstgeberhaftung.grobe_fahrlaessigkeit_genuegt_nicht s u v, rfl⟩

/-- § 334 Abs 3: Das Mitverschulden ändert den geschuldeten Betrag nicht. -/
theorem mitverschulden_unerheblich (w : Wertung) (q1 q2 : Nat) (l : List (Leistungsart × Nat)) :
    geschuldet334 w q1 l = geschuldet334 w q2 l := rfl

/-- § 334 Abs 5: Bei Vorsatz ist kein Verzicht möglich. -/
theorem kein_verzicht_bei_vorsatz (w : Wertung) : verzichtMoeglich ja w = nein := by
  cases w <;> decide

/-- § 337 Abs 1: Drei Jahre nach Rechtskraft, beide Seiten des Stichtags. -/
theorem regress334_verjaehrt_nach_drei_jahren :
    rechtzeitig337 (some ⟨2026, 3, 2⟩) ⟨2029, 3, 2⟩ = some ja ∧ rechtzeitig337 (some ⟨2026, 3, 2⟩) ⟨2029, 3, 3⟩ = some nein ∧
    rechtzeitig337 none ⟨2035, 1, 1⟩ = none := by decide +kernel

/-! ## Beispiele -/

/-- Haftung: Vorsatz, grob, keines; anderer Schädiger offen; grobe Fahrlässigkeit ungeklärt: offen. -/
example : haftet334 true .dienstgeber ja nein = ja ∧ haftet334 true .vertreterOderAufseher nein ja = ja ∧
    haftet334 true .dienstgeber nein nein = nein ∧ haftet334 true .dienstgeber nein offen = offen ∧
    haftet334 true .anderer ja ja = offen ∧ haftet334 false .dienstgeber ja ja = offen := by
  decide

/-- Integritätsabgeltung fällt heraus; Rente oder Kapitalwert. -/
example : ersatz334 [(.krankenbehandlung, 100), (.rente, 200), (.integritaetsabgeltung213a, 900)] = 300 ∧
    renteForderung true true 100 5000 = 5000 ∧ renteForderung false true 100 5000 = 100 ∧
    renteForderung true false 100 5000 = 100 ∧ pauschale334 true 2 4000 = some 4000 ∧ pauschale334 false 2 4000 = none := by
  decide +kernel

/-- § 334 Abs 3: Geschuldet bei Haftung, nichts ohne, offen bleibt offen. -/
example : geschuldet334 ja 50 [(.rente, 200)] = some 200 ∧ geschuldet334 nein 0 [(.rente, 200)] = some 0 ∧
    geschuldet334 offen 0 [(.rente, 200)] = none := by decide

/-- Verzicht nur bei wirtschaftlichen Gründen und ohne Vorsatz. -/
example : verzichtMoeglich nein ja = ja ∧ verzichtMoeglich nein nein = nein ∧ verzichtMoeglich offen ja = offen := by decide

/-- § 335: Organ, Repräsentant, Gesellschafter; Haftung neben der juristischen Person; Gesamtschuld. -/
example : zurechnung335 .juristischePerson .organmitglied = ja ∧ zurechnung335 .juristischePerson .repraesentant = ja ∧
    zurechnung335 .juristischePerson .sonstiger = nein ∧ zurechnung335 .offeneGesellschaft .unbeschraenktHaftenderGesellschafter = ja ∧
    zurechnung335 .kommanditgesellschaft .repraesentant = offen ∧ zurechnung335 .kommanditgesellschaft .sonstiger = nein ∧
    zurechnung335 .sonstige .organmitglied = offen ∧ haftetPersoenlich true nein ja = ja ∧ haftetPersoenlich false nein ja = nein ∧
    restGegenAlle 1000 400 = 600 := by decide

/-- § 335 Abs 3. -/
example : traegerStehtDienstgeberGleich .ausbildung4 = true ∧ traegerStehtDienstgeberGleich .liteC = true ∧
    traegerStehtDienstgeberGleich .sonstiger = false := by decide

end AustrianLawLean.ASVG.DienstgeberRegress334
