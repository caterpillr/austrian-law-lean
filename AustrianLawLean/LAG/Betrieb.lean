import AustrianLawLean.ArbVG.Betriebsbegriff33
import AustrianLawLean.ArbVG.Belegschaft37

/-!
# Landarbeitsgesetz 2021: Betrieb, Gleichstellung, Arbeitnehmerbegriff, Rechte und Grundsätze (§§ 276 bis 281 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 276 (`NOR40232895`), § 277 (`NOR40232896`), § 278 (`NOR40232897`), § 279 (`NOR40232898`), § 280 (`NOR40232899`), § 281 (`NOR40232900`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Die Betriebsverfassung älterer Landarbeitsordnungen ist nicht modelliert; am 1. Juli 2021 eingerichtete Organe bleiben bis zum Ablauf ihrer Tätigkeitsdauer bestehen (§ 428 Abs 13).

Zitate:
* **§ 277 Abs 1:** „Das Gericht hat aufgrund einer Klage eine Arbeitsstätte, in der dauernd mehr als zehn Arbeitnehmerinnen und Arbeitnehmer beschäftigt sind und die nicht alle Merkmale eines Betriebes im Sinne des § 276 Abs. 1 aufweist, einem selbständigen Betrieb gleichzustellen, …“
* **§ 278 Abs 1:** „Arbeitnehmerinnen und Arbeitnehmer im Sinne dieses Abschnittes sind alle im Rahmen eines Betriebes beschäftigten Personen einschließlich der Lehrlinge ohne Unterschied des Alters.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet den Wortlaut und übernimmt bei gleichem Wortlaut die Rechnung aus den Modulen zum ArbVG. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 276 bis 281; VwGH und VfGH nicht abgefragt.

Zum Vorläufer: 4 Ob 51/85 (27. Mai 1986) hält fest, dass die dortigen Fragen (Betriebsbegriff, zuständiger Betriebsrat) im Landarbeitsgesetz und im ArbVG gleichlautend geregelt sind, und beurteilt sie nach dem ArbVG. Ein Betrieb braucht danach eine organisatorische Einheit mit einem Mindestmaß an Selbständigkeit; eine gemeinsame Personalverwaltung schadet nicht.

## Spannungen

Keine eigene.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen aus `ArbVG.Betriebsbegriff33` und `ArbVG.Belegschaft37`): Betriebsbegriff und Bindung des Urteils (§ 34 ArbVG), Klageberechtigte (§ 34 Abs 3), Beendigung der Gleichstellung (§ 35 Abs 2), Benachteiligungsverbot und Anregungen (§ 37), Verbot selbständiger Anordnungen (§ 39 Abs 3), Zutritt (§ 39 Abs 4).
Abweichend: Gleichstellung ab mehr als zehn dauernd Beschäftigten (§ 35 Abs 1 ArbVG: mehr als 50); keine Arbeitnehmer sind auch Zivildienstleistende (§ 36 Abs 2 ArbVG nennt sie nicht); Heimarbeiter nennt § 278 nicht (§ 36 Abs 1 ArbVG zählt sie ausdrücklich zu den Arbeitnehmern); Anschluss an die Kollektivvertragsfähigkeit nach § 118 Abs 2 LAG statt § 5 ArbVG.

## Nicht modelliert

* `@nicht-modelliert 20011524/p276/abs3/satz2: Parteistellung jedes Wahlvorstands, ohne Bedingung`
* `@nicht-modelliert 20011524/p279/abs3: Individualrechte bleiben unberührt`
* `@nicht-modelliert 20011524/p280: Aufgabenbeschreibung der Organe`
* `@nicht-modelliert 20011524/p281/abs1: Zielbestimmung`
* `@nicht-modelliert 20011524/p281/abs2: Sollvorschrift über das Einvernehmen`
* `@nicht-modelliert 20011524/p281/abs3/satz1: „tunlichst“ ohne Störung`
* `@nicht-modelliert 20011524/p281/abs4/satz1: Beiziehen ist ein Recht ohne Bedingung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 276 bis 281 LAG (Betrieb, Gleichstellung ab elf, Arbeitnehmerbegriff) | `lag_gleichstellung_ab_elf`, `lag_zivildiener_kein_arbeitnehmer`

namespace AustrianLawLean.LAG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG

/-- § 276 Abs 1: Ist die Arbeitsstätte ein Betrieb? Wie § 34 Abs 1 ArbVG; ohne Rücksicht auf Erwerbsabsicht.
    @key 20011524/p276/abs1 -/
def lag_istBetrieb (arbeitsstaette organisatorischeEinheit rechtstraeger mittel bestimmteErgebnisse fortgesetzt : Wertung)
    (erwerbsabsicht : Bool) : Wertung :=
  Betriebsbegriff33.istBetrieb arbeitsstaette organisatorischeEinheit rechtstraeger mittel bestimmteErgebnisse fortgesetzt erwerbsabsicht

/-- § 276 Abs 2: Bindet das Feststellungsurteil noch? Bis in einem neuen Verfahren eine wesentliche Änderung festgestellt ist.
    @key 20011524/p276/abs2/satz1
    @key 20011524/p276/abs2/satz2 -/
def lag_urteilBindet (wesentlichGeaendert : Wertung) (neuFestgestellt : Bool) : Wertung :=
  Betriebsbegriff33.urteilBindet wesentlichGeaendert neuFestgestellt

/-- § 276 Abs 3 Satz 1: Wer darf auf Feststellung klagen? Bei rechtlichem Interesse Inhaber, Betriebsrat, genug wahlberechtigte Arbeitnehmer, Berufsvereinigung und Interessenvertretung.
    @key 20011524/p276/abs3/satz1 -/
def lag_klageFeststellung (interesse : Wertung) (k : Betriebsbegriff33.Klaeger) : Wertung :=
  Betriebsbegriff33.klageFeststellung interesse k

/-- § 277 Abs 1: Gleichstellung einer Arbeitsstätte, die nicht alle Merkmale eines Betriebes hat: auf Klage, bei dauernd mehr als zehn Arbeitnehmern, räumlich weit entfernt und mit betriebsähnlicher Eigenständigkeit.
    @key 20011524/p277/abs1 -/
def lag_gleichstellung (klage : Bool) (dauerndBeschaeftigte : Nat) (alleBetriebsmerkmale weitEntfernt eigenstaendig : Wertung) :
    Betriebsbegriff33.Gleichstellung :=
  match alleBetriebsmerkmale with
  | .ja => .istSchonBetrieb
  | _ =>
    if !klage || dauerndBeschaeftigte ≤ 10 then .nichtGleichzustellen else
    match (alleBetriebsmerkmale.nicht).und (weitEntfernt.und eigenstaendig) with
    | .ja => .gleichzustellen
    | .nein => .nichtGleichzustellen
    | .offen => .offen

/-- § 277 Abs 2: Ist die Gleichstellung auf Klage zu beenden? Wenn die Voraussetzungen nicht mehr gegeben sind.
    @key 20011524/p277/abs2 -/
def lag_gleichstellungBeenden (klage : Bool) (voraussetzungenNochGegeben : Wertung) : Wertung :=
  Betriebsbegriff33.gleichstellungBeenden klage voraussetzungenNochGegeben

/-- § 277 Abs 3: Wer darf klagen? Der Inhaber nur zur Beendigung.
    @key 20011524/p277/abs3/satz1
    @key 20011524/p277/abs3/satz2 -/
def lag_klageGleichstellung (beendigung : Bool) (k : Betriebsbegriff33.Klaeger) : Wertung := Betriebsbegriff33.klage35 beendigung k

/-- § 278: Arbeitnehmer im Sinne der Betriebsverfassung. Die Ausnahmen Z 1 bis 6 wie § 36 Abs 2 ArbVG, dazu Z 7: Zivildienstleistende. Ob Heimarbeiter „im Rahmen eines Betriebes“ beschäftigt sind, sagt § 278 nicht; das ist Eingabe (`imBetrieb`).
    @key 20011524/p278/abs1
    @key 20011524/p278/abs2/satz1
    @key 20011524/p278/abs2/z1-7 -/
def lag_arbeitnehmerImSinn (p : Betriebsbegriff33.Beschaeftigte) (zivildienst : Bool) : Wertung :=
  if zivildienst then .nein else Betriebsbegriff33.arbeitnehmerImTeil2 p

/-- § 279 Abs 1: Ist das Benachteiligungs- oder Beschränkungsverbot verletzt?
    @key 20011524/p279/abs1 -/
def lag_benachteiligungsVerstoss (beschraenkung nachteil wegenBefugnisausuebung : Wertung) : Wertung :=
  Belegschaft37.verstossPara37 beschraenkung nachteil wegenBefugnisausuebung

/-- § 279 Abs 2: Kann man sich dort vorbringen? Beim Betriebsrat, jedem Mitglied und beim Betriebsinhaber.
    @key 20011524/p279/abs2 -/
def lag_vorbringenMoeglich (a : Belegschaft37.Adressat) : Wertung := Belegschaft37.vorbringenMoeglich a

/-- § 281 Abs 3 Satz 2: Darf ein Organ der Arbeitnehmerschaft selbständig anordnen? Nein; sonst sagt die Bestimmung nichts.
    @key 20011524/p281/abs3/satz2 -/
def lag_organDarfAnordnen (selbststaendigeAnordnung : Bool) : Wertung := Belegschaft37.organDarf selbststaendigeAnordnung

/-- § 281 Abs 4 Satz 2: Ist der Vertretung der Zutritt zum Betrieb zu gewähren? Bei Beiziehung oder wenn es zur Ausübung ihrer Befugnisse erforderlich ist, nach Unterrichtung des Inhabers.
    @key 20011524/p281/abs4/satz2 -/
def lag_zutrittZuGewaehren (v : Belegschaft37.Vertretung) (beigezogen : Bool) (sonstErforderlich : Wertung) (unterrichtet : Bool) : Wertung :=
  Belegschaft37.zutrittZuGewaehren v beigezogen sonstErforderlich unterrichtet

/-- § 281 Abs 5: Hat die freiwillige Berufsvereinigung die Befugnisse? Nur mit zuerkannter Kollektivvertragsfähigkeit (§ 118 Abs 2 LAG).
    @key 20011524/p281/abs5 -/
def lag_berufsvereinigungBefugt (status : Kollektivvertragsfaehigkeit4.Status) : Bool := Belegschaft37.befugnisseFreiwilliger status

/-! ## Sätze -/

/-- Abweichung: Bei elf dauernd Beschäftigten ist in der Landwirtschaft gleichzustellen, nach dem ArbVG erst über 50. -/
theorem lag_gleichstellung_ab_elf :
    lag_gleichstellung true 11 .nein .ja .ja = .gleichzustellen ∧ lag_gleichstellung true 10 .nein .ja .ja = .nichtGleichzustellen ∧
    Betriebsbegriff33.gleichstellung true 11 .nein .ja .ja = .nichtGleichzustellen ∧
    lag_gleichstellung false 11 .nein .ja .ja = .nichtGleichzustellen ∧ lag_gleichstellung true 11 .ja .nein .nein = .istSchonBetrieb ∧
    lag_gleichstellung true 11 .nein .nein .ja = .nichtGleichzustellen ∧ lag_gleichstellung true 11 .nein .offen .ja = .offen ∧
    lag_gleichstellungBeenden true .nein = .ja ∧ lag_gleichstellungBeenden true .ja = .nein ∧
    lag_klageGleichstellung false .betriebsinhaber = .nein ∧ lag_klageGleichstellung true .betriebsinhaber = .ja ∧
    lag_klageGleichstellung false .betriebsrat = .ja := by decide

/-- Zivildienstleistende sind keine Arbeitnehmer, Lehrlinge im Betrieb schon. -/
theorem lag_zivildiener_kein_arbeitnehmer :
    lag_arbeitnehmerImSinn Betriebsbegriff33.musterBeschaeftigte true = .nein ∧
    lag_arbeitnehmerImSinn Betriebsbegriff33.musterBeschaeftigte false = .ja ∧
    lag_arbeitnehmerImSinn { Betriebsbegriff33.musterBeschaeftigte with organmitglied := true } false = .nein := by decide

/-- Betrieb, Urteil, Klage. -/
theorem lag_betrieb_und_klage :
    lag_istBetrieb .ja .ja .ja .ja .ja .ja false = .ja ∧ lag_istBetrieb .ja .nein .ja .ja .ja .ja true = .nein ∧
    lag_urteilBindet .ja false = .ja ∧ lag_urteilBindet .ja true = .nein ∧ lag_klageFeststellung .ja .betriebsrat = .ja ∧
    lag_klageFeststellung .nein .betriebsrat = .nein ∧ lag_klageFeststellung .ja .sonstige = .nein := by decide

/-- Rechte und Grundsätze. -/
theorem lag_rechte_und_grundsaetze :
    lag_benachteiligungsVerstoss .nein .ja .ja = .ja ∧ lag_benachteiligungsVerstoss .nein .ja .nein = .nein ∧
    lag_vorbringenMoeglich .betriebsinhaber = .ja ∧ lag_vorbringenMoeglich .sonstige = .offen ∧
    lag_organDarfAnordnen true = .nein ∧ lag_organDarfAnordnen false = .offen ∧
    lag_zutrittZuGewaehren .gesetzlich true .nein true = .ja ∧ lag_zutrittZuGewaehren .gesetzlich true .nein false = .nein ∧
    lag_zutrittZuGewaehren .gesetzlich false .nein true = .nein ∧ lag_berufsvereinigungBefugt .faehig = true ∧
    lag_berufsvereinigungBefugt .offen = false := by decide

end AustrianLawLean.LAG.Betrieb
