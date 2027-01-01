import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Mitwirkung in wirtschaftlichen Angelegenheiten (§§ 357 bis 359 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 357 (`NOR40232976`), § 358 (`NOR40232977`), § 359 (`NOR40232978`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 357 Abs 3 Satz 1:** „In Betrieben, in denen dauernd mindestens 50 Arbeitnehmerinnen und Arbeitnehmer beschäftigt sind, hat die Betriebsinhaberin bzw. der Betriebsinhaber dem Betriebsrat alljährlich spätestens einen Monat nach Vorlage an die Steuerbehörde eine Abschrift der Bilanz für das verflossene Geschäftsjahr einschließlich des Gewinn- und Verlustausweises zu übermitteln.“
* **§ 358 Abs 4 Satz 1:** „Bringt eine Betriebsänderung im Sinne des Abs. 1 Z 1 bis 7 wesentliche Nachteile für alle oder erhebliche Teile der Arbeitnehmerschaft mit sich, so können in Betrieben, in denen dauernd mindestens 20 Arbeitnehmerinnen und Arbeitnehmer beschäftigt sind, Maßnahmen zur Verhinderung, Beseitigung oder Milderung dieser Folgen durch Betriebsvereinbarung geregelt werden.“
* **§ 359 Abs 7:** „Die Abs. 1 bis 6 über die Vertretung der Arbeitnehmerinnen und Arbeitnehmer im Aufsichtsrat von Aktiengesellschaften sind sinngemäß anzuwenden auf Gesellschaften mit beschränkter Haftung sowie auf Genossenschaften, die dauernd mindestens 40 Arbeitnehmerinnen und Arbeitnehmer beschäftigen.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 357 bis 359. VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 359 Abs 7 hängt „die dauernd mindestens 40 … beschäftigen“ an die Genossenschaften an; ob die Schwelle auch für Gesellschaften mit beschränkter Haftung gilt, sagt der Satz nicht eindeutig. Das ArbVG führt die Rechtsformen in Ziffern und nennt die Schwelle nur bei den Genossenschaften. **Modell:** GmbH unter 40 `offen`.
* **Art:** Wortlaut. **Wortlaut:** § 357 Abs 3 Satz 3 verlangt eine Zwischenbilanz, wenn die „Vorlage der Bilanz“ nicht binnen sechs Monaten erfolgt; Satz 1 und 2 meinen mit Vorlage die an die Steuerbehörde, Satz 3 kann auch die an den Betriebsrat meinen. **Modell:** `offen`, wenn die Lesarten auseinandergehen.

## Annahmen

* Am Beginntag selbst ist die Drei-Monats-Frist nie abgelaufen; ob der Vergleich dort streng ist, ändert kein Ergebnis (Mutationsprüfung).
* Die Monatsfrist zur Übermittlung und die Sechsmonatsfrist sind Fristen für Handlungen (Europäisches Fristenübereinkommen).

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 357 Abs 1 und 2 mit § 108 Abs 1 und 2a; § 358 mit § 109 (LAG Z 2 ist ArbVG Z 1a); § 359 Abs 1 bis 4 mit § 110 Abs 1 bis 4.
Abweichend: Bilanzabschrift ab 50 Beschäftigten ohne Unterschied nach Betriebsart (§ 108 Abs 3: 30, 70 oder Industrie und Bergbau); im LAG fehlen die Konzernvorschriften des § 108 Abs 2, 4 und 5, der Wirtschaftseinspruch (§§ 111, 112),
die Geschlechterquoten des § 110 Abs 2a bis 2e, die Konzernentsendung des § 110 Abs 6 bis 7, die vom herrschenden Unternehmen veranlassten Maßnahmen (§ 109 Abs 1a) und die übrigen Rechtsformen des § 110 Abs 5. Abs 1 spricht von „bestellten“, das ArbVG von „zu bestellenden“ Aufsichtsratsmitgliedern.

## Nicht modelliert

* `@nicht-modelliert 20011524/p357/abs1/satz3: Anregungsrecht, ohne Bedingung`
* `@nicht-modelliert 20011524/p357/abs1/satz4: Unterlagen auf Verlangen, wie `LAG.Befugnisse` (§ 337 Abs 1)`
* `@nicht-modelliert 20011524/p357/abs2/satz2: Anforderungen an Zeitpunkt und Inhalt der Information ohne bestimmte Merkmale`
* `@nicht-modelliert 20011524/p357/abs3/satz4: Erläuterungspflicht ohne Bedingung`
* `@nicht-modelliert 20011524/p358/abs3/satz1: Vorschlagsrecht`
* `@nicht-modelliert 20011524/p358/abs3/satz2: Auftrag an den Betriebsrat, ohne Rechtsfolge`
* `@nicht-modelliert 20011524/p358/abs4/satz2: Sollvorschrift zugunsten Älterer`
* `@nicht-modelliert 20011524/p359/abs2/satz3: Listenkoppelung zulässig`
* `@nicht-modelliert 20011524/p359/abs2/satz4: Sollvorschrift über die Nominierungsvorschläge`
* `@nicht-modelliert 20011524/p359/abs5/satz1: Bestimmungen des Aktiengesetzes, die für Arbeitnehmervertreterinnen und -vertreter nicht gelten; das Aktiengesetz ist hier nicht gerechnet`
* `@nicht-modelliert 20011524/p359/abs6/satz1: gleiche Rechte und Pflichten wie die übrigen Mitglieder, ohne eigenes Tatbestandsmerkmal`
* `@nicht-modelliert 20011524/p359/abs6/satz3: Pflicht zur Abberufung und Neuentsendung bei geänderter Zahl; das Mandat endet erst mit der Abberufung`
* `@nicht-modelliert 20011524/p359/abs3: Ehrenamt und Auslagenersatz, ohne Tatbestandsmerkmal`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 357 bis 359 LAG (Information, Bilanz, Betriebsänderungen, Aufsichtsrat) | `lag_bilanz_und_aenderung`, `lag_aufsichtsrat_grenzen`

namespace AustrianLawLean.LAG.Wirtschaftsmitwirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 357 Abs 1 Satz 1, 2 und 5: Welche Pflichten bestehen? Information, Beratung auf Verlangen, Kenntnis von der Anzeige nach § 45a AMFG.
    @key 20011524/p357/abs1/satz1
    @key 20011524/p357/abs1/satz2
    @key 20011524/p357/abs1/satz5 -/
def lag_wirtschaftsPflichten (beratungVerlangt anzeige45a : Bool) : List String :=
  ["informieren"] ++ (if beratungVerlangt then ["beraten"] else []) ++ (if anzeige45a then ["anzeigeMitteilen"] else [])

/-- § 357 Abs 2: Welche Angaben (Z 1 bis 3) fehlen in der Information über Übergang, rechtliche Verselbständigung, Zusammenschluss oder Aufnahme von Betrieben oder Betriebsteilen?
    @key 20011524/p357/abs2/satz1
    @key 20011524/p357/abs2/satz3
    @key 20011524/p357/abs2/satz4
    @key 20011524/p357/abs2/z1
    @key 20011524/p357/abs2/z2
    @key 20011524/p357/abs2/z3
    @key 20011524/p357/abs2/s1 -/
def lag_angabenFehlen (grund folgen massnahmen : Bool) : List Nat :=
  (if grund then [] else [1]) ++ (if folgen then [] else [2]) ++ (if massnahmen then [] else [3])

/-- § 357 Abs 3 Satz 1: Ist die Pflicht zur Bilanzabschrift erfüllt? `dauernd`: dauernd Beschäftigte, `vorlageSteuer`: Tag der Vorlage an die Steuerbehörde.
    Unter 50 besteht diese Pflicht nicht, sie ist dann nicht verletzt (`ja`).
    @key 20011524/p357/abs3/satz1 -/
def lag_bilanzRechtzeitig (dauernd : Nat) (vorlageSteuer uebermittelt : Datum) : Wertung :=
  if dauernd < 50 then .ja else Betriebsuebergang.abBis vorlageSteuer (vorlageSteuer.plusMonate 1) uebermittelt

/-- § 357 Abs 3 Satz 2: Ist der voraussichtliche Vorlagetermin mitzuteilen?
    @key 20011524/p357/abs3/satz2 -/
def lag_fristerstreckungMitteilen (dauernd : Nat) (erstreckt : Bool) : Bool := decide (50 ≤ dauernd) && erstreckt

/-- § 357 Abs 3 Satz 3: Ist eine Zwischenbilanz oder andere Unterlage zu geben? `steuer`: Bilanz binnen sechs Monaten der Steuerbehörde vorgelegt, `betriebsrat`: binnen sechs Monaten dem Betriebsrat.
    @key 20011524/p357/abs3/satz3 -/
def lag_zwischenbilanz (dauernd : Nat) (steuer betriebsrat : Bool) : Wertung :=
  if dauernd < 50 then .nein
  else if !steuer && !betriebsrat then .ja
  else if steuer && betriebsrat then .nein else .offen

/-- Die Betriebsänderungen des § 358 Abs 1. -/
inductive Aenderung where
  | einschraenkungStilllegung
  | meldepflichtigeAufloesung
  | verlegung
  | zusammenschluss
  | zweckAnlagenOrganisation
  | neueArbeitsmethoden
  | rationalisierung (erheblich : Wertung)
  | rechtsformEigentum
  | andere
  deriving DecidableEq, Repr

/-- § 358 Abs 1 Satz 3: Ist es eine Betriebsänderung? Die Aufzählung ist ‚insbesondere‘; anderes bleibt `offen`.
    @key 20011524/p358/abs1/satz3
    @key 20011524/p358/abs1/z1
    @key 20011524/p358/abs1/z2
    @key 20011524/p358/abs1/z3
    @key 20011524/p358/abs1/z4
    @key 20011524/p358/abs1/z5
    @key 20011524/p358/abs1/z6
    @key 20011524/p358/abs1/z7
    @key 20011524/p358/abs1/z8 -/
def lag_betriebsaenderung : Aenderung → Wertung
  | .rationalisierung e => e
  | .andere => .offen
  | _ => .ja

/-- § 358 Abs 1 Satz 1 und 2: Sind Informations- und Beratungspflicht erfüllt? Die Information muss Bewertung und Stellungnahme ermöglichen; zu beraten ist auf Verlangen.
    @key 20011524/p358/abs1/satz1
    @key 20011524/p358/abs1/satz2 -/
def lag_informationReicht (bewertungMoeglich stellungnahmeMoeglich : Wertung) (beratungVerlangt beraten : Bool) : Wertung :=
  (bewertungMoeglich.und stellungnahmeMoeglich).und (.ofBool (!beratungVerlangt || beraten))

/-- § 358 Abs 2: Was fehlt bei der Information über eine meldepflichtige Auflösung? `angegeben` und `schriftlich` enthalten die Nummern 1 bis 5; schriftlich müssen Z 1 bis 4 sein.
    @key 20011524/p358/abs2/satz1
    @key 20011524/p358/abs2/z1
    @key 20011524/p358/abs2/z2
    @key 20011524/p358/abs2/z3
    @key 20011524/p358/abs2/z4
    @key 20011524/p358/abs2/z5
    @key 20011524/p358/abs2/s1/satz1
    @key 20011524/p358/abs2/s1/satz2 -/
def lag_angabenAufloesungFehlen (angegeben schriftlich : List Nat) : List Nat :=
  [1, 2, 3, 4, 5].filter fun n => !angegeben.contains n || (n ≤ 4 && !schriftlich.contains n)

/-- § 358 Abs 4 Satz 1: Ist eine Betriebsvereinbarung über Folgenmilderung möglich? Nur bei Z 1 bis 7; Z 8 (Rechtsform und Eigentum) und nicht genannte Änderungen sind nicht erfasst.
    @key 20011524/p358/abs4/satz1 -/
def lag_sozialplanMoeglich (a : Aenderung) (wesentlicheNachteile : Wertung) (dauernd : Nat) : Wertung :=
  match a with
  | .rechtsformEigentum | .andere => .nein
  | _ => ((lag_betriebsaenderung a).und wesentlicheNachteile).und (.ofBool (decide (20 ≤ dauernd)))

/-- § 358 Abs 4 Satz 3 und 4: Entscheidet die Schlichtungsstelle, und sind durch verspätete Information erlittene Nachteile zusätzlich abzugelten?
    `moeglich`: Ergebnis von `lag_sozialplanMoeglich`.
    @key 20011524/p358/abs4/satz3
    @key 20011524/p358/abs4/satz4 -/
def lag_schlichtungSozialplan (moeglich : Wertung) (einigung antrag kvOderSatzungRegelt verspaeteteInformationMitNachteilen : Bool) : Wertung × Wertung :=
  let s := moeglich.und (.ofBool (!einigung && antrag && !kvOderSatzungRegelt))
  (s, s.und (.ofBool verspaeteteInformationMitNachteilen))

/-- § 359 Abs 1: Wie viele Arbeitnehmervertreter? Je eines für zwei Aufsichtsratsmitglieder, bei ungerader Zahl eines mehr.
    @key 20011524/p359/abs1/satz1
    @key 20011524/p359/abs1/satz2 -/
def lag_arbeitnehmerVertreter (kapitalVertreter : Nat) : Nat := (kapitalVertreter + 1) / 2

/-- § 359 Abs 2 Satz 2: Wie viele Sitze darf eine wahlwerbende Gruppe nominieren? Verhältnis der Vorschlagsberechtigten zu allen Mitgliedern; Bruch (Zähler, Nenner).
    @key 20011524/p359/abs2/satz1
    @key 20011524/p359/abs2/satz2 -/
def lag_nominierungsAnteil (sitze vorschlagsberechtigte mitglieder : Nat) : Nat × Nat := (sitze * vorschlagsberechtigte, mitglieder)

/-- § 359 Abs 2 Satz 5 und 6: Wer entsendet den Sitz? `mitVorschlag`: rechtzeitiger Vorschlag; sonst nach drei Monaten das Organ durch Mehrheitsbeschluss.
    @key 20011524/p359/abs2/satz5
    @key 20011524/p359/abs2/satz6 -/
def lag_organEntsendetSelbst (mitVorschlag : Bool) (beginn tag : Datum) : Wertung :=
  if mitVorschlag then .nein else (Betriebsuebergang.abBis beginn (beginn.plusMonate 3) tag).nicht.und (.ofBool (!Datum.lt tag beginn))

/-- § 359 Abs 4: Wie viele Arbeitnehmervertreter sitzen in einem Ausschuss mit `kapital` Kapitalvertretern? Im selben Verhältnis, in Ausschüssen über die Beziehungen zum Vorstand keine.
    @key 20011524/p359/abs4/satz1
    @key 20011524/p359/abs4/satz2 -/
def lag_ausschussSitze (kapital : Nat) (vorstandsbeziehungen : Bool) : Nat := if vorstandsbeziehungen then 0 else lag_arbeitnehmerVertreter kapital

/-- § 359 Abs 5 Satz 2: Bericht vom Vorstand verlangen: auch zwei Arbeitnehmervertreter genügen.
    @key 20011524/p359/abs5/satz2 -/
def lag_berichtVerlangen (arbeitnehmerVertreter : Nat) : Wertung := if 2 ≤ arbeitnehmerVertreter then .ja else .offen

/-- § 359 Abs 5 Satz 3 und 4: Vorstandsbestellung und Vorsitzwahl brauchen zusätzlich die Mehrheit der nach AktG oder Satzung bestellten Mitglieder.
    @key 20011524/p359/abs5/satz3
    @key 20011524/p359/abs5/satz4 -/
def lag_vorstandsBeschlussWirksam (allgemeineMehrheit : Bool) (jaKapital kapitalMitglieder : Nat) : Bool :=
  allgemeineMehrheit && decide (kapitalMitglieder < 2 * jaKapital)

/-- § 359 Abs 6: Endet die Mitgliedschaft? Mit der Betriebsratsmitgliedschaft oder der Abberufung.
    @key 20011524/p359/abs6/satz2 -/
def lag_aufsichtsratsMandatEndet (betriebsratsMitgliedschaftEndet abberufen : Bool) : Bool :=
  betriebsratsMitgliedschaftEndet || abberufen

/-- Rechtsform für die Mitbestimmung im Aufsichtsrat. -/
inductive Rechtsform where
  | aktiengesellschaft
  | gmbh
  | genossenschaft
  | andere
  deriving DecidableEq, Repr

/-- § 359 Abs 1 und 7: Gibt es die Vertretung im Aufsichtsrat? Bei einem Aufsichtsrat; andere Rechtsformen nennt das LAG nicht (`offen`).
    @key 20011524/p359/abs7 -/
def lag_aufsichtsratsMitwirkung (r : Rechtsform) (aufsichtsrat : Bool) (dauernd : Nat) : Wertung :=
  if !aufsichtsrat then .nein
  else match r with
    | .aktiengesellschaft => .ja
    | .gmbh => if 40 ≤ dauernd then .ja else .offen
    | .genossenschaft => .ofBool (decide (40 ≤ dauernd))
    | .andere => .offen

/-! ## Sätze -/

/-- Ohne Angaben fehlen alle fünf; Z 4 muss schriftlich sein. -/
theorem lag_angabenAufloesung_raender :
    lag_angabenAufloesungFehlen [] [] = [1, 2, 3, 4, 5] ∧ lag_angabenAufloesungFehlen [1, 2, 3, 4, 5] [1, 2, 3] = [4] := by decide


/-- Information, Bilanz und Betriebsänderung mit den Schwellen 50 und 20. -/
theorem lag_bilanz_und_aenderung :
    lag_wirtschaftsPflichten false false = ["informieren"] ∧ lag_wirtschaftsPflichten true true = ["informieren", "beraten", "anzeigeMitteilen"] ∧
    lag_angabenFehlen true false true = [2] ∧ lag_angabenFehlen false false false = [1, 2, 3] ∧
    lag_bilanzRechtzeitig 50 ⟨2027, 6, 7⟩ ⟨2027, 7, 7⟩ = .ja ∧ lag_bilanzRechtzeitig 50 ⟨2027, 6, 7⟩ ⟨2027, 7, 8⟩ = .nein ∧
    lag_bilanzRechtzeitig 49 ⟨2027, 6, 7⟩ ⟨2027, 7, 8⟩ = .ja ∧ lag_bilanzRechtzeitig 50 ⟨2027, 6, 7⟩ ⟨2027, 6, 6⟩ = .offen ∧
    lag_fristerstreckungMitteilen 50 true = true ∧ lag_fristerstreckungMitteilen 49 true = false ∧
    lag_zwischenbilanz 50 false false = .ja ∧ lag_zwischenbilanz 50 true true = .nein ∧ lag_zwischenbilanz 50 true false = .offen ∧
    lag_zwischenbilanz 49 false false = .nein ∧
    lag_betriebsaenderung .verlegung = .ja ∧ lag_betriebsaenderung .andere = .offen ∧ lag_betriebsaenderung (.rationalisierung .nein) = .nein ∧
    lag_informationReicht .ja .nein false false = .nein ∧ lag_informationReicht .ja .ja false false = .ja ∧
    lag_informationReicht .ja .ja true false = .nein ∧ lag_informationReicht .ja .ja true true = .ja ∧
    lag_angabenAufloesungFehlen [1, 2, 3, 4, 5] [1, 2, 3, 4] = [] ∧ lag_angabenAufloesungFehlen [1, 2, 3, 4] [1, 2, 4] = [3, 5] ∧
    lag_sozialplanMoeglich .verlegung .ja 20 = .ja ∧ lag_sozialplanMoeglich .verlegung .ja 19 = .nein ∧
    lag_sozialplanMoeglich .rechtsformEigentum .ja 100 = .nein ∧ lag_sozialplanMoeglich .andere .ja 100 = .nein ∧ lag_sozialplanMoeglich .verlegung .offen 100 = .offen ∧
    lag_schlichtungSozialplan .ja false true false true = (.ja, .ja) ∧ lag_schlichtungSozialplan .ja true true false true = (.nein, .nein) ∧
    lag_schlichtungSozialplan .ja false true true true = (.nein, .nein) ∧ lag_schlichtungSozialplan .ja false true false false = (.ja, .nein) ∧
    lag_schlichtungSozialplan .ja false false false true = (.nein, .nein) ∧ lag_schlichtungSozialplan .nein false true false true = (.nein, .nein) := by decide +kernel

/-- Aufsichtsrat: Aufrunden, Drei-Monats-Frist, Vorstandsmehrheit, Rechtsformen. -/
theorem lag_aufsichtsrat_grenzen :
    lag_arbeitnehmerVertreter 4 = 2 ∧ lag_arbeitnehmerVertreter 5 = 3 ∧ lag_arbeitnehmerVertreter 1 = 1 ∧
    lag_nominierungsAnteil 4 3 6 = (12, 6) ∧
    lag_organEntsendetSelbst false ⟨2027, 6, 7⟩ ⟨2027, 9, 7⟩ = .nein ∧ lag_organEntsendetSelbst false ⟨2027, 6, 7⟩ ⟨2027, 9, 8⟩ = .ja ∧
    lag_organEntsendetSelbst true ⟨2027, 6, 7⟩ ⟨2027, 12, 1⟩ = .nein ∧ lag_organEntsendetSelbst false ⟨2027, 6, 7⟩ ⟨2027, 6, 6⟩ = .nein ∧
    lag_ausschussSitze 4 true = 0 ∧ lag_ausschussSitze 3 false = 2 ∧ lag_berichtVerlangen 2 = .ja ∧ lag_berichtVerlangen 1 = .offen ∧
    lag_vorstandsBeschlussWirksam true 3 5 = true ∧ lag_vorstandsBeschlussWirksam true 2 4 = false ∧
    lag_vorstandsBeschlussWirksam false 5 5 = false ∧
    lag_aufsichtsratsMandatEndet false false = false ∧ lag_aufsichtsratsMandatEndet false true = true ∧
    lag_aufsichtsratsMandatEndet true false = true ∧
    lag_aufsichtsratsMitwirkung .aktiengesellschaft true 1 = .ja ∧ lag_aufsichtsratsMitwirkung .aktiengesellschaft false 100 = .nein ∧
    lag_aufsichtsratsMitwirkung .gmbh true 39 = .offen ∧ lag_aufsichtsratsMitwirkung .gmbh true 40 = .ja ∧
    lag_aufsichtsratsMitwirkung .genossenschaft true 39 = .nein ∧ lag_aufsichtsratsMitwirkung .genossenschaft true 40 = .ja ∧
    lag_aufsichtsratsMitwirkung .andere true 100 = .offen := by decide +kernel

end AustrianLawLean.LAG.Wirtschaftsmitwirkung
