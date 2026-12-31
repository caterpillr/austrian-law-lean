import AustrianLawLean.ASVG.Rezeptgebuehr
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Heilmittel auf Kassenrezept (§§ 136 Abs 1 und 2, 350 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 136 (`NOR40269464`), § 350
(`NOR40259100`), § 351a (`NOR40211123`), § 351b (`NOR40121052`), § 792 (`NOR40275030`). Vorfassungen wurden nicht gelesen. Die Rezeptgebühr (§ 136
Abs 3 bis 6) rechnet `ASVG.Rezeptgebuehr`.

Zitate:
* **§ 136 Abs 1 ASVG:** „Die Heilmittel umfassen a) die notwendigen Arzneien und b) die sonstigen Mittel, die zur
  Beseitigung oder Linderung der Krankheit oder zur Sicherung des Heilerfolges dienen.“
* **§ 350 Abs 1 Z 1 bis 4 ASVG** (Auszug): „Heilmittel (§ 136) und Heilbehelfe (§ 137) usw. dürfen für Rechnung der
  Krankenversicherungsträger von Apothekern und Hausapotheken führenden Ärzten nur unter folgenden Voraussetzungen abgegeben
  werden: 1. Bestehen eines Vertragsverhältnisses mit dem Krankenversicherungsträger,“
* **§ 350 Abs 2 ASVG** (Auszug): „Verschreibungen von Heilmitteln durch Wahlärzte/Wahlärztinnen […] sind, wenn die
  Anspruchsberechtigung gegeben und die Verordnung nach den Richtlinien über die ökonomische Verschreibweise zugelassen ist,
  im Falle der Bestätigung durch den Versicherungsträger den […] ausgestellten Rezepten gleichzustellen.“
* **§ 350 Abs 3 Satz 2 ASVG:** „Die Einholung der Bewilligung darf nicht auf den Patienten (die Patientin) übertragen werden.“
* **§ 350 Abs 4 ASVG:** „Die Wahl der Apotheke nach Abs. 1 obliegt dem (der) Anspruchsberechtigten; die Zuweisung an eine
  bestimmte Apotheke ist unzulässig.“

* **§ 792 Abs 2 ASVG** (Auszug): „350 Abs. 1 Z 2 lit. c und Z 3 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr.
  200/2023 treten mit 1. Jänner 2024 in Kraft und mit Ablauf des 31. Dezember 2029 außer Kraft.“

Geltung je Modul: § 350 Abs 1 Z 2 lit c, Z 3 und 4 von 1. Jänner 2024 bis 31. Dezember 2029; der Tag der Abgabe ist Eingabe,
außerhalb `none`. Für die übrigen Stellen wurde keine Befristung gefunden.

## Rechtsprechung

RIS Justiz abgefragt am 29. Dezember 2026 (‚ASVG §350‘: 6 Treffer; § 351a: 0; § 351b: 1).
* **OGH RS0131370** (`ECLI:AT:OGH0002:2017:RS0131370`): »Die Dokumentation, die nach § 350 Abs 3 ASVG die im voraus
  einzuholende Bewilligung des chef‑ und kontrollärztlichen Dienstes ersetzt, hat den Zweck, dem Sozialversicherungsträger
  wenigstens eine nachträgliche, stichprobenartige Kontrolle darüber zu ermöglichen, ob die Voraussetzungen für die
  Einhaltung der bestimmten Verwendungen bei einer Verschreibung auf ihre Kosten vorgelegen sind.«
* **OGH RS0131369** (`ECLI:AT:OGH0002:2017:RS0131369`): Das bewusst pflichtwidrige Ausstellen eines Kassenrezepts trotz
  fehlender Voraussetzungen wird von § 350 Abs 3 nicht erfasst; die Sanktion dort gilt nur für die Dokumentation
  (`dokumentationsSanktion`).
* **OGH RS0083776** (`ECLI:AT:OGH0002:1989:RS0083776`): Eine chefärztliche Bewilligung ist im Gesetz als Voraussetzung des
  Anspruchs auf Heilbehandlung nicht vorgesehen (zu älterer Fassung, vor dem Erstattungskodex; nicht auf den gelben Bereich
  übertragen).

## Befunde

* **Die Bewilligung holt der Arzt, nicht der Patient** (`asvg_bewilligung_nie_patient`).
* **Die Wahl der Apotheke bleibt beim Versicherten** (`asvg_apothekenzuweisung_unzulaessig`).
* **Auch ein Wahlarztrezept kann gelten** (`asvg_wahlarztrezept_nur_mit_bestaetigung`): mit Anspruchsberechtigung, ökonomischer
  Verschreibweise und Bestätigung der Kasse.

## Annahmen

* „Heilmittel“ nach Abs 1 lit a und b: die notwendigen Arzneien oder sonstige Mittel mit dem genannten Zweck; die
  Notwendigkeit ist eine Wertung.
* Für § 350 Abs 1 werden Vertragsverhältnis, Verordner, Verschreibbarkeit und Parallelimport als Eingaben geführt; fehlt eine
  Voraussetzung, ist die Abgabe auf Kassenrechnung ausgeschlossen. Sind alle erfüllt, ist damit nur die Abgabe nicht
  ausgeschlossen.

## Nicht modelliert

* @nicht-modelliert 10008147/p136/abs2/z1-2: Datenübermittlung der Apotheken an den Dachverband.
* @nicht-modelliert 10008147/p350/abs1a: Ermächtigung zu Regeln in der Krankenordnung.
* @nicht-modelliert 10008147/p350/abs3/satz3: Dokumentation statt Bewilligung im gelben Bereich; welche Verwendungen, steht im Kodex.
* @nicht-modelliert 10008147/p351a: Verträge über Vorsorgeuntersuchungen mit Ländern, Gemeinden und Krankenanstalten, Vertragsabschluss.
* @nicht-modelliert 10008147/p351b: Verträge über medizinische Begutachtung zwischen Pensionsversicherung und Körperschaften, Verfahren.
* @nicht-modelliert 10008147/p136/abs3-6: Rezeptgebühr, Befreiungen und Obergrenze; gerechnet in `ASVG.Rezeptgebuehr`.

Mutationsprüfung (`tools/mutiere.py`): alle 81 gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136 Abs 1 und 2, 350 ASVG, OGH RS0131370 | `asvg_bewilligung_nie_patient`, `asvg_apothekenzuweisung_unzulaessig`, `asvg_wahlarztrezept_nur_mit_bestaetigung`

namespace AustrianLawLean.ASVG.Heilmittelabgabe350

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Was ein Heilmittel ist (§ 136 Abs 1) -/

/-- § 136 Abs 1: Heilmittel sind die notwendigen Arzneien und die sonstigen Mittel zur Beseitigung oder Linderung der Krankheit
    oder zur Sicherung des Heilerfolges.
    @key p136/abs1/satz1
    @key p136/abs1/lita
    @key p136/abs1/litb -/
def istHeilmittel (arznei : Bool) (notwendig sonstigesMittelMitZweck : Wertung) : Wertung :=
  oder (und (ofBool arznei) notwendig) sonstigesMittelMitZweck

example : istHeilmittel true ja nein = ja ∧ istHeilmittel true nein nein = nein ∧ istHeilmittel false ja ja = ja ∧
    istHeilmittel false ja nein = nein ∧ istHeilmittel true offen nein = offen := by decide

/-! ## Wer bezahlt (§ 136 Abs 2) -/

/-- § 136 Abs 2: Die Kasse übernimmt die Kosten durch Abrechnung mit Apotheke oder Hausapotheke. Unterschreitet der
    Kassenverkaufspreis die Rezeptgebühr, erfolgt keine Abgabe auf Kassenrechnung (`none`: dann gilt die Meldung, nicht die
    Abrechnung).
    @key p136/abs2/satz1
    @key p136/abs2/satz2 -/
def abrechnungMitKasse (kassenverkaufspreis rezeptgebuehr : Nat) : Option Bool :=
  if Rezeptgebuehr.aufRechnung kassenverkaufspreis rezeptgebuehr then some true else none

example : abrechnungMitKasse 755 755 = some true ∧ abrechnungMitKasse 754 755 = none := by decide

/-! ## Abgabe auf Kassenrechnung (§ 350 Abs 1) -/

/-- Wer verordnet hat. -/
inductive Verordner where
  /-- Nach dem Rezeptpflichtgesetz befugt und Vertragspartner oder in Vertrags-Gruppenpraxis oder Primärversorgung (lit a). -/
  | vertragsarzt (befugt inVertrag : Bool)
  /-- Ermächtigter Arzt einer Vertragskrankenanstalt mit Vereinbarung (lit b): bei Entlassung oder außerhalb der Öffnungszeiten. -/
  | spitalsarzt (ermaechtigt vereinbarung entlassung nachtsWochenendeFeiertag unaufschiebbar : Bool)
  /-- Gehobener Dienst für Gesundheits- und Krankenpflege im Rahmen der Befugnis (lit c). -/
  | pflege (imRahmenDerBefugnis : Bool)
  /-- Wahlarzt (Abs 2): Anspruchsberechtigung, ökonomische Verschreibweise und Bestätigung der Kasse. -/
  | wahlarzt (anspruchsberechtigt oekonomisch bestaetigt : Bool)
  deriving DecidableEq, Repr

/-- § 350 Abs 1 Z 2 lit c, Z 3 und 4 in der Fassung BGBl. I Nr. 200/2023 gelten von 1. Jänner 2024 bis 31. Dezember 2029
    (§ 792 Abs 2 ASVG).
    @key p792/abs2 -/
def befristeteFassung (tag : Datum) : Bool := (⟨2024, 1, 1⟩ : Datum).le tag && tag.le ⟨2029, 12, 31⟩

example : befristeteFassung ⟨2023, 12, 31⟩ = false ∧ befristeteFassung ⟨2024, 1, 1⟩ = true ∧
    befristeteFassung ⟨2029, 12, 31⟩ = true ∧ befristeteFassung ⟨2030, 1, 1⟩ = false := by decide

/-- § 350 Abs 1 Z 2 und Abs 2: Erfüllt die Verordnung die Voraussetzung? `none`: die Verordnung durch die Pflege (lit c) außerhalb
    ihrer Geltungszeit.
    @key p350/abs1/z2 -/
def verordnungZulaessig (tag : Datum) : Verordner → Option Bool
  | .vertragsarzt b v => some (b && v)
  | .spitalsarzt e v ent nwf un => some (e && v && (ent || (nwf && un)))
  | .pflege b => if befristeteFassung tag then some b else none
  | .wahlarzt a o best => some (a && o && best)

example : verordnungZulaessig ⟨2027, 3, 1⟩ (.vertragsarzt true true) = some true ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.vertragsarzt true false) = some false ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.spitalsarzt true true true false false) = some true ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.spitalsarzt true true false true true) = some true ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.spitalsarzt true true false true false) = some false ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.spitalsarzt true false true false false) = some false ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.pflege true) = some true ∧ verordnungZulaessig ⟨2030, 1, 1⟩ (.pflege true) = none ∧
    verordnungZulaessig ⟨2027, 3, 1⟩ (.wahlarzt true true true) = some true := by decide

/-- § 350 Abs 2: Rezept eines Wahlarztes gilt nur mit Bestätigung des Trägers.
    @key p350/abs2 -/
theorem asvg_wahlarztrezept_nur_mit_bestaetigung (tag : Datum) (a o : Bool) :
    verordnungZulaessig tag (.wahlarzt a o false) = some false ∧
    verordnungZulaessig tag (.wahlarzt true true true) = some true := by
  cases a <;> cases o <;> exact ⟨rfl, rfl⟩

/-- Voraussetzungen der Abgabe auf Kassenrechnung. -/
structure Abgabe where
  /-- Vertragsverhältnis der Apotheke oder Hausapotheke mit der Kasse (Z 1). -/
  abgebendeStelleInVertrag : Bool
  verordner : Verordner
  /-- Verschreibbar nach Erstattungskodex und Richtlinien über ökonomische Verschreibweise (Z 3). -/
  verschreibbar : Bool
  /-- Vorgaben für parallel importierte Heilmittel erfüllt (Z 4). -/
  parallelimportErfuellt : Bool
  deriving DecidableEq, Repr

/-- § 350 Abs 1: Die Abgabe ist ohne jede der Voraussetzungen ausgeschlossen. `none`: außerhalb der Geltungszeit von Z 3 und
    4 (und lit c), wenn Vertrag und Verordnung nicht schon ausschließen.
    @key p350/abs1/satz1
    @key p350/abs1/z1
    @key p350/abs1/z3
    @key p350/abs1/z4 -/
def abgabeAusgeschlossen (tag : Datum) (a : Abgabe) : Option Bool :=
  if !a.abgebendeStelleInVertrag || verordnungZulaessig tag a.verordner == some false then some true
  else if befristeteFassung tag then some (!(a.verschreibbar && a.parallelimportErfuellt))
  else none

/-- Eine vollständige Abgabe. -/
def abgabeBeispiel : Abgabe := ⟨true, .vertragsarzt true true, true, true⟩

example : abgabeAusgeschlossen ⟨2027, 3, 1⟩ abgabeBeispiel = some false ∧
    abgabeAusgeschlossen ⟨2027, 3, 1⟩ { abgabeBeispiel with abgebendeStelleInVertrag := false } = some true ∧
    abgabeAusgeschlossen ⟨2027, 3, 1⟩ { abgabeBeispiel with verordner := .pflege false } = some true ∧
    abgabeAusgeschlossen ⟨2027, 3, 1⟩ { abgabeBeispiel with verschreibbar := false } = some true ∧
    abgabeAusgeschlossen ⟨2027, 3, 1⟩ { abgabeBeispiel with parallelimportErfuellt := false } = some true ∧
    abgabeAusgeschlossen ⟨2030, 1, 1⟩ abgabeBeispiel = none ∧
    abgabeAusgeschlossen ⟨2030, 1, 1⟩ { abgabeBeispiel with abgebendeStelleInVertrag := false } = some true := by decide

/-! ## Chefärztliche Bewilligung (§ 350 Abs 3) -/

/-- Wer eine Bewilligung einholt. -/
inductive Einholer where
  | verordner
  | patient
  deriving DecidableEq, Repr

/-- § 350 Abs 3 Satz 1 und 2: Braucht ein Mittel die Bewilligung, holt sie der Verordner ein; auf den Patienten darf sie nicht
    übertragen werden. `none`: keine Bewilligung nötig.
    @key p350/abs3/satz1
    @key p350/abs3/satz2 -/
def bewilligungEinholen (bewilligungNoetig : Bool) : Option Einholer :=
  if bewilligungNoetig then some .verordner else none

theorem asvg_bewilligung_nie_patient (b : Bool) : bewilligungEinholen b ≠ some .patient ∧
    bewilligungEinholen true = some .verordner := by
  cases b <;> decide

/-- Folge eines Verstoßes gegen die Dokumentationspflicht im gelben Bereich. -/
inductive Sanktion where
  | keine
  | verwarnung
  /-- Ersatz der Kosten an die Kasse. -/
  | kostenersatz
  deriving DecidableEq, Repr

/-- § 350 Abs 3 Satz 4: Erster Verstoß Verwarnung, bei Wiederholung Ersatz der Kosten. Satz 5: Danach kann die Bewilligungspflicht
    für den gelben Bereich befristet bis drei Jahre auferlegt werden.
    @key p350/abs3/satz4 -/
def dokumentationsSanktion (verstoesse : Nat) : Sanktion :=
  if verstoesse == 0 then .keine else if verstoesse == 1 then .verwarnung else .kostenersatz

/-- § 350 Abs 3 Satz 5: Zulässig ist die ausnahmslose Bewilligungspflicht für höchstens drei Jahre, wenn der Ersatz nicht
    stattfindet oder nach wiederholtem Verstoß. `none`: unterbliebener Ersatz ohne jeden Verstoß ist nicht möglich.
    @key p350/abs3/satz5 -/
def bewilligungspflichtZulaessig (ersatzUnterblieben : Bool) (verstoesse jahre : Nat) : Option Bool :=
  if ersatzUnterblieben && verstoesse == 0 then none
  else some ((ersatzUnterblieben || decide (2 ≤ verstoesse)) && decide (jahre ≤ 3))

example : dokumentationsSanktion 0 = .keine ∧ dokumentationsSanktion 1 = .verwarnung ∧
    dokumentationsSanktion 2 = .kostenersatz ∧ bewilligungspflichtZulaessig false 2 3 = some true ∧
    bewilligungspflichtZulaessig false 2 4 = some false ∧ bewilligungspflichtZulaessig false 1 3 = some false ∧
    bewilligungspflichtZulaessig true 1 1 = some true ∧ bewilligungspflichtZulaessig true 0 1 = none ∧
    bewilligungspflichtZulaessig false 0 1 = some false := by decide

/-! ## Freie Apothekenwahl (§ 350 Abs 4) -/

/-- § 350 Abs 4: Die Zuweisung an eine bestimmte Apotheke ist unzulässig. `none`: eine freie Wahl ohne Zuweisung.
    @key p350/abs4 -/
def apothekenzuweisungZulaessig (zuweisungAnBestimmte : Bool) : Option Bool :=
  if zuweisungAnBestimmte then some false else none

theorem asvg_apothekenzuweisung_unzulaessig :
    apothekenzuweisungZulaessig true = some false ∧ apothekenzuweisungZulaessig false = none := by decide

end AustrianLawLean.ASVG.Heilmittelabgabe350
