import AustrianLawLean.ASVG.Rehabilitationsgeld143a
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Invaliditätspension und Rehabilitation (§§ 253e, 253f, 254 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 253e (`NOR40191772`), § 253f
(`NOR40147040`), § 254 (`NOR40275020`);
§ 254 gilt in dieser Fassung seit 1. Jänner 2026, davor stand derselbe Inhalt unter dem Namen ‚Teilpension‘.
§ 669 Abs 5: Wer das 50. Lebensjahr vor dem 1. Jänner 2014 vollendet hat, für den gelten §§ 253e und 254 Abs 1 Z 1 und 2 ‚in der am
31. Dezember 2013 geltenden Fassung weiterhin‘ (nicht modelliert, Ergebnis `offen`, die Ausschlüsse nach Z 3, Z 4 und Abs 3 wirken auch
dort). Die Invalidität selbst: `ASVG.Invaliditaet255`. Höhe nach § 261: `ASVG.Witwenpension258`.

Zitate:
* **§ 254 Abs 1 ASVG:** „die Invalidität (§ 255) auf Grund des körperlichen oder geistigen Zustandes voraussichtlich dauerhaft vorliegt,“
  „kein Rechtsanspruch auf zumutbare und zweckmäßige Maßnahmen im Sinne des § 253e besteht,“ „die Wartezeit erfüllt ist (§ 236) und“
  „noch nicht die Voraussetzungen für eine Alterspension nach diesem oder einem anderen Bundesgesetz, mit Ausnahme der Alterspension nach
  § 4 Abs. 2 APG, erfüllt hat.“
* **§ 254 Abs 3 ASVG:** „kann ein Anspruch auf Invaliditätspension nicht mehr entstehen.“
* **§ 254 Abs 4 ASVG:** „er während des Anspruches auf Pension mindestens 36 Beitragsmonate der Pflichtversicherung durch eine
  Beschäftigung erworben hat“
* **§ 254 Abs 6 ASVG:** „das den Betrag gemäß § 5 Abs. 2 übersteigt, so wandelt sich der Anspruch auf die gemäß § 261 ermittelte Pension für
  diesen Kalendermonat in einen Anspruch auf Anteilspension.“
* **§ 254 Abs 7 ASVG:** „Der Anrechnungsbetrag darf jedoch weder 50% der gemäß § 261 ohne den besonderen Steigerungsbetrag (§ 248)
  ermittelten Pension noch das Erwerbseinkommen übersteigen.“ (Beträge 2026 laut Anmerkung im RIS, BGBl. II Nr. 263/2025: 1 599,99 €,
  2 400,09 €, 3 199,99 €; 2025, BGBl. II Nr. 417/2024: 1 557,93 €, 2 336,99 €, 3 115,86 €.)
* **§ 253e Abs 1 ASVG:** „innerhalb der letzten 36 Kalendermonate vor dem Stichtag (§ 223 Abs. 2) in zumindest zwölf
  Pflichtversicherungsmonaten“ „mindestens 36 Pflichtversicherungsmonate auf Grund einer Erwerbstätigkeit nach § 255 Abs. 1 oder als
  Angestellte/r in den letzten 180 Kalendermonaten vor dem Stichtag vorliegen.“
* **§ 253e Abs 4 ASVG:** „dürfen nur mit Zustimmung der versicherten Person durchgeführt werden.“ „so ist eine Rehabilitation auf
  Tätigkeiten, die keine gleichwertige Ausbildung vorsehen, jedenfalls unzulässig.“
* **§ 253f Abs 1 ASVG:** „dass vorübergehende Invalidität im Sinne des § 255 Abs. 1 und 2 oder 3 im Ausmaß von zumindest sechs Monaten
  vorliegt, haben Anspruch auf medizinische Maßnahmen der Rehabilitation“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §254‘: 31 Treffer, die ersten zehn gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0130217** (`ECLI:AT:OGH0002:2015:RS0130217`): »Eine Berufsunfähigkeit liegt voraussichtlich dauerhaft dann vor, wenn eine Besserung des Gesundheitszustands des Versicherten nicht zu erwarten ist.« Er muss nicht ausschließen, dass sie möglich ist (zu § 271, gleiche Worte wie § 254 Abs 1 Z 1; **Analogie**).
* **OGH RS0115250** (`ECLI:AT:OGH0002:2001:RS0115250`): »Eine Erwerbstätigkeit mit einem Einkommen bis zur Geringfügigkeitsgrenze kann ohne Einfluss auf die Pension ausgeübt werden.«

## Annahmen und Lesarten

* Wartezeit, Stichtag, Voraussetzungen einer Alterspension und die Bewertungen (dauerhaft, Rehabilitationsanspruch) sind Eingaben.
* Abs 3 wirkt für den Anspruch, der erst entstehen soll; ein Pensionsbezug aus Alter oder Erwerbsunfähigkeit ist eine Eingabe.
* Der Anrechnungsbetrag wird ungerundet in Hundertstelcent geführt; die Rundung regelt der Absatz nicht.
* Die Beträge für 2027 stehen nicht im Gesetzestext, sondern in der Kundmachung BGBl. II Nr. 386/2026 (Z 47 bis 49 der Liste zum ASVG,
  abgerufen am 29.12.2026, https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html); für andere Jahre `none`.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p254/abs4/s1: Verweis auf § 223 Abs 1 Z 2 lit a (Eintritt des Versicherungsfalls), Stichtagsrecht.
* @nicht-modelliert 10008147/p254/abs8/satz1: Zeitpunkt der ersten Feststellung (mit dem Pensionsantrag), Verfahren.
* @nicht-modelliert 10008147/p253e/abs3/satz2: Erbringung durch den Träger, Programmsatz; die Zumutbarkeit steht in Abs 4.
* @nicht-modelliert 10008147/p253e/abs5: Bestimmung des Qualifikationsniveaus, Bewertung.
* @nicht-modelliert 10008147/p253e/abs6: Verweis auf die §§ 305 bis 307c (Leistungen der Rehabilitation).
* @nicht-modelliert 10008147/p253e/abs7: Prüfpflicht der Träger im Verfahren.
* @nicht-modelliert 10008147/p253f/abs2/satz2: Erbringung durch den Träger, Programmsatz.
* @nicht-modelliert 10008147/p253f/abs3: Verweis auf § 302 Abs 4 (Unterbringung).
-/

-- Modultabelle: §§ 253e, 253f, 254 ASVG (Anspruch, Anteilspension, Rehabilitation), OGH RS0130217, RS0115250 | `asvg_anteilspension_stufen`, `asvg_invpension_ausschluesse`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Invaliditaetspension254

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eingaben zum Anspruch nach § 254 Abs 1 und 3. -/
structure Fall where
  geburtstag : Datum
  stichtag : Datum
  /-- § 255 -/
  invalid : Wertung
  dauerhaft : Wertung
  rechtsanspruchRehabilitation : Wertung
  wartezeitErfuellt : Bool
  /-- Abs 1 Z 4; die Alterspension nach § 4 Abs 2 APG zählt dabei nicht. -/
  alterspensionVoraussetzungenErfuellt : Bool
  /-- Alterspension oder Erwerbsunfähigkeitspension (GSVG, BSVG) schon angefallen (Abs 3). -/
  fruehereEigenpensionAngefallen : Bool

/-- § 254 Abs 1: Z 1 und Z 2 nur für Personen, die nicht mehr unter das alte Recht fallen (§ 669 Abs 5); sonst `offen`.
    @key 10008147/p254/abs1/satz1
    @key 10008147/p254/abs1/z1
    @key 10008147/p254/abs1/z2
    @key 10008147/p254/abs1/z3
    @key 10008147/p254/abs1/z4
    @key 10008147/p254/abs3 -/
def anspruch (f : Fall) : Wertung :=
  if f.stichtag.lt ⟨2014, 1, 1⟩ then offen
  else
    und (ofBool (f.wartezeitErfuellt && !f.alterspensionVoraussetzungenErfuellt && !f.fruehereEigenpensionAngefallen))
      (und f.invalid
        (match Rehabilitationsgeld143a.neuesRecht f.geburtstag with
          | ja => und f.dauerhaft (nicht f.rechtsanspruchRehabilitation)
          | _ => offen))

/-- Muster: 1980 Geborener, alle Voraussetzungen erfüllt. -/
def muster : Fall := ⟨⟨1980, 4, 4⟩, ⟨2026, 3, 1⟩, ja, ja, nein, true, false, false⟩

theorem asvg_invpension_ausschluesse :
    anspruch muster = ja ∧ anspruch { muster with wartezeitErfuellt := false } = nein ∧
    anspruch { muster with alterspensionVoraussetzungenErfuellt := true } = nein ∧
    anspruch { muster with fruehereEigenpensionAngefallen := true } = nein ∧
    anspruch { muster with rechtsanspruchRehabilitation := ja } = nein ∧
    anspruch { muster with dauerhaft := nein } = nein ∧
    anspruch { muster with invalid := nein } = nein ∧
    anspruch { muster with geburtstag := ⟨1960, 1, 1⟩ } = offen ∧
    anspruch { muster with geburtstag := ⟨1960, 1, 1⟩, wartezeitErfuellt := false } = nein := by decide

/-- § 254 Abs 4: Bezieher nach Rehabilitation (Ziel erreicht, zumutbare Tätigkeit nach § 255 Abs 5, 36 Beitragsmonate während des
    Pensionsanspruchs, Befähigung durch die Rehabilitation). Dies ist der Sonderweg für Personen, denen Maßnahmen gewährt wurden.
    @key 10008147/p254/abs4/satz1
    @key 10008147/p254/abs4/z1
    @key 10008147/p254/abs4/z2
    @key 10008147/p254/abs4/z3
    @key 10008147/p254/abs4/z4 -/
def nachRehabilitation (massnahmenGewaehrt zielErreicht befaehigtDurchReha : Bool) (invalidImSinneAbs5 : Wertung) (beitragsmonate : Nat) :
    Wertung :=
  und (ofBool (massnahmenGewaehrt && zielErreicht && befaehigtDurchReha && decide (36 ≤ beitragsmonate))) invalidImSinneAbs5

theorem asvg_nach_reha_36 :
    nachRehabilitation true true true ja 35 = nein ∧ nachRehabilitation true true true ja 36 = ja ∧
    nachRehabilitation false true true ja 36 = nein ∧ nachRehabilitation true false true ja 36 = nein ∧
    nachRehabilitation true true false ja 36 = nein ∧ nachRehabilitation true true true offen 36 = offen := by decide

/-- § 254 Abs 6: Wird der Anspruch in diesem Monat zur Anteilspension? Erst über der Geringfügigkeitsgrenze (§ 5 Abs 2; Cent).
    @key 10008147/p254/abs6 -/
def istAnteilspension (einkommen grenze : Nat) : Bool := decide (grenze < einkommen)

theorem asvg_anteil_ueber_grenze :
    istAnteilspension Pflichtversicherung.grenze2026 Pflichtversicherung.grenze2026 = false ∧
    istAnteilspension (Pflichtversicherung.grenze2026 + 1) Pflichtversicherung.grenze2026 = true := by decide

/-- Die drei Grenzbeträge des § 254 Abs 7 in Cent. -/
structure Grenzen where
  erste : Nat
  zweite : Nat
  dritte : Nat

/-- Anm. 1 bis 3 im RIS-Text, 2027 aus BGBl. II Nr. 386/2026; `none` für nicht belegte Jahre.
    @key 10008147/p254/abs8/z3/satz2 -/
def grenzen : Nat → Option Grenzen
  | 2025 => some ⟨155793, 233699, 311586⟩
  | 2026 => some ⟨159999, 240009, 319999⟩
  | 2027 => some ⟨165439, 248169, 330879⟩
  | _ => none

/-- § 254 Abs 7 Z 3: 30, 40 und 50 vH der Teile des Gesamteinkommens, in Hundertstelcent.
    @key 10008147/p254/abs7/z3/satz1
    @key 10008147/p254/abs7/z3/lita
    @key 10008147/p254/abs7/z3/litb
    @key 10008147/p254/abs7/z3/litc
    @key 10008147/p254/abs7/z3/s1 -/
def stufenbetrag (g : Grenzen) (gesamt : Nat) : Nat :=
  30 * (min gesamt g.zweite - g.erste) + 40 * (min gesamt g.dritte - g.zweite) + 50 * (gesamt - g.dritte)

/-- § 254 Abs 7 Z 1, 2 und 4: Anrechnungsbetrag (Hundertstelcent) aus Pension ohne besonderen Steigerungsbetrag und Erwerbseinkommen
    (Cent je Monat); höchstens die halbe Pension und das Einkommen.
    @key 10008147/p254/abs7/satz1
    @key 10008147/p254/abs7/z1
    @key 10008147/p254/abs7/z2
    @key 10008147/p254/abs7/z4 -/
def anrechnung (g : Grenzen) (pension einkommen : Nat) : Nat :=
  if pension + einkommen ≤ g.erste then 0
  else min (stufenbetrag g (pension + einkommen)) (min (50 * pension) (100 * einkommen))

/-- § 254 Abs 7: die Anteilspension in Hundertstelcent, `none` ohne belegte Beträge für das Jahr.
    @key 10008147/p254/abs7/s1 -/
def anteilspension (jahr pension einkommen : Nat) : Option Nat :=
  (grenzen jahr).map (fun g => 100 * pension - anrechnung g pension einkommen)

theorem asvg_anteilspension_stufen :
    anteilspension 2026 100000 59999 = some 10000000 ∧
    anteilspension 2026 100000 60000 = some 9999970 ∧
    anteilspension 2026 150000 90010 = some (15000000 - (30 * 80010 + 40 * 1)) ∧
    anteilspension 2025 100000 55793 = some 10000000 ∧ anteilspension 2028 100000 60000 = none := by decide

theorem asvg_anteilspension_2027 :
    anteilspension 2027 100000 65439 = some 10000000 ∧
    anteilspension 2027 100000 65440 = some 9999970 ∧
    anteilspension 2027 150000 98170 = some (15000000 - (30 * 82730 + 40 * 1)) ∧
    anteilspension 2027 200000 130880 = some (20000000 - (30 * 82730 + 40 * 82710 + 50 * 1)) := by decide

theorem asvg_anteilspension_deckel :
    -- halbe Pension
    anteilspension 2026 200000 1000000 = some 10000000 ∧
    -- Erwerbseinkommen
    anrechnung ⟨159999, 240009, 319999⟩ 400000 100 = 10000 ∧
    anteilspension 2026 400000 100 = some 39990000 := by decide

/-- § 254 Abs 8 Z 1 bis 3: Anlässe der Neufeststellung des Prozentsatzes; andere nennt der Absatz nicht. -/
inductive Anlass where
  | pensionsanpassung
  | neueErwerbstaetigkeit
  | antrag
  | anderer
  deriving DecidableEq, Repr

/-- @key 10008147/p254/abs8/satz2
    @key 10008147/p254/abs8/z1
    @key 10008147/p254/abs8/z2
    @key 10008147/p254/abs8/z3/satz1 -/
def neufeststellung : Anlass → Wertung
  | .anderer => offen
  | _ => ja

theorem asvg_neufeststellung_anlaesse :
    neufeststellung .pensionsanpassung = ja ∧ neufeststellung .neueErwerbstaetigkeit = ja ∧ neufeststellung .antrag = ja ∧
    neufeststellung .anderer = offen := by decide

/-- § 253e Abs 1 Satz 2 und Schlussteil: Ersatzweg trotz fehlender Monate nach § 255 Abs 2 oder § 273 Abs 1. `in36`: Monate mit
    Erwerbstätigkeit in den letzten 36 Monaten, `in36Teil` die Monate nach § 8 Abs 1 Z 2 lit a, d, e; `in180` die Monate der letzten 180,
    `litG` die nach lit g (höchstens zwölf).
    @key 10008147/p253e/abs1/satz2
    @key 10008147/p253e/abs1/z1
    @key 10008147/p253e/abs1/z2
    @key 10008147/p253e/abs1/s1 -/
def monateFuerRehabilitation (in36 in36Teil in180 litG : Nat) : Bool :=
  decide (12 ≤ in36 + in36Teil) || decide (36 ≤ in180 + min 12 litG)

theorem asvg_reha_monate :
    monateFuerRehabilitation 11 0 0 0 = false ∧ monateFuerRehabilitation 12 0 0 0 = true ∧ monateFuerRehabilitation 6 6 0 0 = true ∧
    monateFuerRehabilitation 0 0 35 0 = false ∧ monateFuerRehabilitation 0 0 36 0 = true ∧ monateFuerRehabilitation 0 0 24 12 = true ∧
    monateFuerRehabilitation 0 0 23 20 = false := by decide

/-- § 253e Abs 1 Satz 1: Gesundheitszustand erfüllt die Voraussetzungen (ohne § 254 Abs 1 Z 2), wahrscheinlich oder in absehbarer Zeit
    (eine Bewertung); Anspruch nur für Personen nach dem neuen Recht (§ 669 Abs 5; für Ältere gilt das Recht vom 31. Dezember 2013, `offen`).
    @key 10008147/p253e/abs1/satz1 -/
def beruflicheRehabilitation (geburtstag : Datum) (voraussetzungenErfuelltOderBald : Wertung) (monateNachAbs2 : Bool)
    (ersatzweg : Bool) : Wertung :=
  match Rehabilitationsgeld143a.neuesRecht geburtstag with
  | ja => und voraussetzungenErfuelltOderBald (if monateNachAbs2 || ersatzweg then ja else offen)
  | _ => offen

theorem asvg_reha_anspruch_jahrgang :
    beruflicheRehabilitation ⟨1975, 1, 1⟩ ja true false = ja ∧ beruflicheRehabilitation ⟨1975, 1, 1⟩ ja false true = ja ∧
    beruflicheRehabilitation ⟨1975, 1, 1⟩ ja false false = offen ∧ beruflicheRehabilitation ⟨1975, 1, 1⟩ nein false true = nein ∧
    beruflicheRehabilitation ⟨1962, 1, 1⟩ ja true true = offen := by decide

/-- § 253e Abs 2 und 3 Satz 1: Zulässige Maßnahmen beseitigen oder verhindern die Invalidität mit hoher Wahrscheinlichkeit auf Dauer,
    sichern so die Wiedereingliederung, sind ausreichend, zweckmäßig und nicht mehr als notwendig.
    @key 10008147/p253e/abs2
    @key 10008147/p253e/abs3/satz1 -/
def geeigneteMassnahme (invaliditaetVermieden wiedereingliederung ausreichendZweckmaessig ueberDasNotwendige : Wertung) : Wertung :=
  und invaliditaetVermieden (und wiedereingliederung (und ausreichendZweckmaessig (nicht ueberDasNotwendige)))

theorem asvg_massnahme_alle_merkmale :
    geeigneteMassnahme ja ja ja nein = ja ∧ geeigneteMassnahme nein ja ja nein = nein ∧ geeigneteMassnahme ja nein ja nein = nein ∧
    geeigneteMassnahme ja ja nein nein = nein ∧ geeigneteMassnahme ja ja ja ja = nein ∧ geeigneteMassnahme ja offen ja nein = offen := by decide

/-- § 253e Abs 4: Zumutbar nur bei Berücksichtigung von Neigung, Eignung, bisheriger Tätigkeit, Ausbildung, Alter, Gesundheit und
    Pensionsdauer (`nurDann`); Ausbildung auf wesentlich niedrigeres Niveau nur mit Zustimmung; wer qualifiziert war, darf auf Tätigkeiten
    ohne gleichwertige Ausbildung nie rehabilitiert werden.
    @key 10008147/p253e/abs4/satz1
    @key 10008147/p253e/abs4/satz2
    @key 10008147/p253e/abs4/satz3 -/
def zumutbar (beruecksichtigt : Bool) (qualifiziertBisher gleichwertigeAusbildung : Bool) (wesentlichUnterschritten : Wertung)
    (zustimmung : Bool) : Wertung :=
  if !beruecksichtigt then nein
  else if qualifiziertBisher && !gleichwertigeAusbildung then nein
  else if zustimmung then ja
  else match wesentlichUnterschritten with
    | ja => nein
    | nein => ja
    | offen => offen

theorem asvg_reha_zumutbarkeit :
    zumutbar true true false nein true = nein ∧ zumutbar true false false ja false = nein ∧ zumutbar true false false ja true = ja ∧
    zumutbar true true true nein false = ja ∧ zumutbar true true true offen false = offen ∧ zumutbar false true true nein true = nein := by decide

/-- § 253f Abs 1 und 2 Satz 1: Anspruch auf medizinische Rehabilitation bei bescheidmäßig festgestellter vorübergehender Invalidität von
    mindestens sechs Monaten, wenn notwendig und zweckmäßig; vor 2014 antwortet das Modell `offen`. Maßnahmen ausreichend, zweckmäßig und
    nicht über das Notwendige hinaus (`massGerecht`).
    @key 10008147/p253f/abs1
    @key 10008147/p253f/abs2/satz1 -/
def medizinischeRehabilitation (tag : Datum) (bescheid : Bool) (voraussichtlicheMonate : Nat) (notwendigUndZweckmaessig massGerecht : Wertung) :
    Wertung :=
  if tag.lt ⟨2014, 1, 1⟩ then offen
  else und (ofBool (bescheid && decide (6 ≤ voraussichtlicheMonate))) (und notwendigUndZweckmaessig massGerecht)

theorem asvg_med_reha_sechs_monate :
    medizinischeRehabilitation ⟨2026, 1, 1⟩ true 5 ja ja = nein ∧ medizinischeRehabilitation ⟨2026, 1, 1⟩ true 6 ja ja = ja ∧
    medizinischeRehabilitation ⟨2026, 1, 1⟩ false 6 ja ja = nein ∧ medizinischeRehabilitation ⟨2026, 1, 1⟩ true 6 ja nein = nein ∧
    medizinischeRehabilitation ⟨2013, 12, 31⟩ true 6 ja ja = offen ∧
    medizinischeRehabilitation ⟨2014, 1, 1⟩ true 6 ja ja = ja := by decide

/-- Die Grenzbeträge 2025 und 2026 an jeder Stufe, einen Cent darüber. -/
theorem asvg_anteilspension_2025 :
    anteilspension 2025 100000 55793 = some 10000000 ∧
    anteilspension 2025 100000 55794 = some 9999970 ∧
    anteilspension 2025 150000 83700 = some (15000000 - (30 * 77906 + 40 * 1)) ∧
    anteilspension 2025 200000 111587 = some (20000000 - (30 * 77906 + 40 * 77887 + 50 * 1)) := by decide

theorem asvg_anteilspension_2026 :
    anteilspension 2026 100000 59999 = some 10000000 ∧
    anteilspension 2026 100000 60000 = some 9999970 ∧
    anteilspension 2026 150000 90010 = some (15000000 - (30 * 80010 + 40 * 1)) ∧
    anteilspension 2026 200000 120000 = some (20000000 - (30 * 80010 + 40 * 79990 + 50 * 1)) := by decide

theorem asvg_invpension_ab_2014 :
    anspruch { muster with stichtag := ⟨2013, 12, 31⟩ } = offen ∧ anspruch { muster with stichtag := ⟨2014, 1, 1⟩ } = ja := by
  decide +kernel

end AustrianLawLean.ASVG.Invaliditaetspension254
