import AustrianLawLean.MedienG.Bibliotheksstuecke

/-!
# Pflichtexemplare: Websites und wiederkehrende elektronische Medien (§§ 43b, 43d, 44 MedienG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. MedienG (Gesetzesnummer `10000719`): § 43b (`NOR40277089`), § 43c
(`NOR40104330`), § 43d (`NOR40104331`), § 44 (`NOR40104332`).

Zitate:
* **§ 43b Abs 3 MedienG:** „Medieninhaber eines periodischen elektronischen Mediums gemäß § 1 Abs. 1 Z 5a lit. b oder c haben
  dessen Medieninhalte an die Österreichische Nationalbibliothek abzuliefern, wenn das Medium 1. einer Zugangskontrolle im Sinne des
  Zugangskontrollgesetzes, BGBl. I Nr. 60/2000 unterliegt, oder 2. sich seiner Art nach an die Allgemeinheit richtet und einer
  sonstigen Zugangsbeschränkung unterliegt, die von einer Zugangskontrolle nur dadurch abweicht, dass das Medium auch ohne
  Entrichtung eines Entgelts zugänglich ist, oder 3. zwar keiner Zugangskontrolle oder sonstigen Zugangsbeschränkung unterliegt,
  aber aus technischen Gründen dessen Inhalte von der Österreichischen Nationalbibliothek nicht auf Grund von Abs. 2 gesammelt
  werden können.“
* **§ 43b Abs 4 MedienG:** „Die Berechtigung gemäß Abs. 2 und die Ablieferungspflicht gemäß Abs. 3 bestehen nicht hinsichtlich
  Medieninhalten 1. die in identischer oder weitgehend identischer Form bereits im Rahmen eines Medienwerks, das der
  Anbietungs- und Ablieferungspflicht nach diesem Bundesgesetz unterliegt, abgeliefert werden, oder 2. die überwiegend aus Darbietungen in Ton
  oder Laufbildern bestehen, oder 3. von Medien, die die Voraussetzungen des § 25 Abs. 5 erster Satz erfüllen, oder 4. an deren
  bibliothekarischer Bewahrung kein wissenschaftliches, kulturelles oder sonstiges öffentliches Interesse besteht.“
* **§ 43b Abs 5 Satz 1 MedienG:** „Die Ablieferungspflicht gemäß Abs. 3 entsteht mit der schriftlichen Aufforderung durch die
  Österreichische Nationalbibliothek.“
* **§ 44 Abs 1a MedienG:** „Der Ablieferungspflicht nach § 43b Abs. 3 hat der Medieninhaber binnen eines Monats nach Aufforderung
  durch die Österreichische Nationalbibliothek nachzukommen.“ Und: „Durch eine solche Verständigung verlängert sich die Frist zur
  Ablieferung um einen weiteren Monat.“
* **§ 44 Abs 5 Satz 3 MedienG:** „In diesem Fall hat die Österreichische Nationalbibliothek den diesen Betrag übersteigenden Anteil
  zu tragen.“
* **§ 43d Abs 1 Satz 1 MedienG:** „Medieninhaber eines einer Zugangskontrolle unterliegenden periodischen elektronischen Mediums
  sind berechtigt, anlässlich der Ablieferung eines Medieninhaltes gemäß § 43b Abs. 3 den Ausschluss der Benützung dieses
  Medieninhaltes durch Bibliotheksbenutzer für einen Zeitraum von bis zu einem Jahr ab Ablieferung festzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 24. Dezember 2026 zu §§ 43b und 44 MedienG bei OGH, VwGH, VfGH und LVwG nichts Einschlägiges gefunden (Abfragen wie in
`MedienG/Bibliotheksstuecke`).

## Befunde

* **Ein freier Newsletter muss nicht von selbst abgeliefert werden** (`ohne_aufforderung_keine_pflicht`): Die Pflicht entsteht erst
  mit der schriftlichen Aufforderung der Nationalbibliothek.
* **Die kleine Homepage ist ausgenommen** (`kleine_website_ausgenommen`): Medien ohne meinungsbildenden Gehalt nach § 25 Abs 5 liefern
  nichts ab.

## Nicht modelliert

* Die Sammlung durch die Nationalbibliothek (§ 43b Abs 1 und 2), die Weitergabe an andere Stellen (Abs 7), Vereinbarungen (Abs 8),
  Vervielfältigungen (§ 43c), Benützung durch Leser (§ 43d Abs 3 bis 5), Vorkosten bei wiederholten Aufforderungen (§ 44 Abs 5 Satz 4)
  und der Ersatz zwischen Bibliotheken (§ 44 Abs 7, 8).
* Die Strafe: Sie setzt einen Bescheid voraus (`MedienG/Bibliotheksstuecke`, `strafe`).
* @nicht-modelliert 10000719/p43b/abs1, 10000719/p43b/abs2: Recht der Nationalbibliothek zu sammeln; trifft den Medieninhaber nicht als Pflicht.
* @nicht-modelliert 10000719/p43b/abs6: Form der Ablieferung (ohne technische Schutzmaßnahmen) und Verordnungsermächtigung.
* @nicht-modelliert 10000719/p43b/abs7, 10000719/p43b/abs8, 10000719/p43b/abs9: Weitergabe, abweichende Vereinbarungen, Verschwiegenheit.
* @nicht-modelliert 10000719/p43c: Vervielfältigungsrecht der Bibliotheken.
* @nicht-modelliert 10000719/p43d/abs1/satz2, 10000719/p43d/abs2, 10000719/p43d/abs3, 10000719/p43d/abs4, 10000719/p43d/abs5: Form der Sperrmitteilung, Sammlung ohne Ablieferung und Benützung in den Bibliotheken.
* @nicht-modelliert 10000719/p44/abs5/satz2, 10000719/p44/abs5/satz4: Wiederholung der Aufforderung und Folgekosten.
* @nicht-modelliert 10000719/p44/abs7, 10000719/p44/abs8: Ersatz zwischen Bibliotheken, Rechtsweg.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43b, 43d, 44 Abs 1a, 5 und 6 MedienG | `ohne_aufforderung_keine_pflicht`, `kleine_website_ausgenommen`, `verlaengerung_nie_kuerzer_beispiele`, `nationalbibliothek_traegt_nie_mehr`

namespace AustrianLawLean.MedienG.BibliotheksstueckeOnline

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.MedienG.Bibliotheksstuecke (monatsfristEnde)
open AustrianLawLean.Grundlagen (Datum)

/-- Ein periodisches elektronisches Medium (Website oder wiederkehrendes elektronisches Medium). -/
structure OnlineMedium where
  /-- Zugangskontrolle nach dem Zugangskontrollgesetz (Z 1), etwa eine Bezahlschranke. -/
  zugangskontrolle : Bool
  /-- Zugangsbeschränkung ohne Entgelt, das Medium richtet sich seiner Art nach an die Allgemeinheit (Z 2), etwa eine kostenlose Anmeldung. -/
  kostenloseAnmeldung : Bool
  /-- Die Nationalbibliothek kann die Inhalte aus technischen Gründen nicht selbst sammeln (Z 3). -/
  technischNichtSammelbar : Wertung
  /-- Abs 4 Z 1: weitgehend identisch bereits als Medienwerk abgeliefert. -/
  schonAlsWerkAbgeliefert : Bool
  /-- Abs 4 Z 2: überwiegend Ton oder Laufbilder. -/
  ueberwiegendTonOderBild : Bool
  /-- Abs 4 Z 3: ohne meinungsbildenden Gehalt (§ 25 Abs 5 Satz 1). -/
  ohneMeinungsbildung : Bool
  /-- Abs 4 Z 4: kein öffentliches Interesse an der Bewahrung. -/
  keinInteresse : Wertung
  /-- Abs 5 Z 1 und 2: Ablieferung nur mit unangemessenem Aufwand möglich oder Kosten außer Verhältnis zum Wert. -/
  aufwandUnangemessen : Wertung
  /-- Schriftliche Aufforderung durch die Nationalbibliothek. -/
  aufgefordert : Bool

/-- Was der Medieninhaber zu tun hat. -/
inductive Stand where
  /-- § 43b begründet keine Pflicht (Ausnahme, keine der Ziffern des Abs 3, oder die Nationalbibliothek hat abzusehen). -/
  | keine
  /-- Die Voraussetzungen des Abs 3 liegen vor, aber noch keine schriftliche Aufforderung (Abs 5). -/
  | erstMitAufforderung
  | pflicht
  | offen
  deriving DecidableEq, Repr

/-- § 43b Abs 3 und 4: Liegt eine der Zugangslagen vor? Feststehendes geht vor Offenem.
@key 10000719/p43b/abs3, 10000719/p43b/abs4 -/
def zugangslage (m : OnlineMedium) : Wertung :=
  if m.zugangskontrolle || m.kostenloseAnmeldung then .ja else m.technischNichtSammelbar

/-- § 43b Abs 3 bis 5: die Ablieferungspflicht.
@key 10000719/p43b/abs5 -/
def ablieferung (m : OnlineMedium) : Stand :=
  if m.schonAlsWerkAbgeliefert || m.ueberwiegendTonOderBild || m.ohneMeinungsbildung || m.keinInteresse == .ja ||
      zugangslage m == .nein || m.aufwandUnangemessen == .ja then .keine
  else if zugangslage m == .offen || m.keinInteresse == .offen || m.aufwandUnangemessen == .offen then .offen
  else if m.aufgefordert then .pflicht else .erstMitAufforderung

/-- Ohne schriftliche Aufforderung besteht nie eine Pflicht. -/
theorem ohne_aufforderung_keine_pflicht (m : OnlineMedium) (h : m.aufgefordert = false) : ablieferung m ≠ .pflicht := by
  unfold ablieferung
  split
  · simp
  split
  · simp
  simp [h]

/-- Eine Website ohne meinungsbildenden Gehalt liefert nichts ab, auch wenn sie eine Bezahlschranke hat. -/
theorem kleine_website_ausgenommen (m : OnlineMedium) (h : m.ohneMeinungsbildung = true) : ablieferung m = .keine := by
  unfold ablieferung
  simp [h]

/-- § 44 Abs 1a: ein Monat ab Aufforderung; bei rechtzeitiger Verständigung über besondere technische Komplexität ein weiterer Monat.
    Ob der zweite Monat ab dem verschobenen ersten Ende oder ab der Aufforderung gerechnet wird, lässt der Wortlaut offen: Rechnen beide
    Lesarten denselben Tag, steht das Ende fest, sonst offen.
@key 10000719/p44/abs1a -/
def ablieferungsfrist (aufforderung : Datum) (verstaendigtBeiKomplexitaet : Bool) : Option Ende :=
  if !verstaendigtBeiKomplexitaet then monatsfristEnde aufforderung
  else
    match monatsfristEnde aufforderung with
    | none => none
    | some erstes =>
      some (Ende.aus
        (Regel.art5.ende (argKalender .offen) (Datum.plusMonate aufforderung 2).toTag).frueh
        (max (Regel.art5.ende (argKalender .offen) (Datum.plusMonate aufforderung 2).toTag).spaet
          (Regel.art5.ende (argKalender .offen) (Datum.plusMonate (Datum.ofTag erstes.spaet) 1).toTag).spaet))

/-- Beispiele: Aufforderung am 15. Jänner 2027: Ende 15. Februar, verlängert bis 15. März; Aufforderung am 26. November 2026: erstes Ende
    Montag, 28. Dezember, verlängert zwischen 26. und 28. Jänner 2027. -/
example :
    ablieferungsfrist ⟨2027, 1, 15⟩ false = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 15⟩ true = some (.am (Datum.toTag ⟨2027, 3, 15⟩)) ∧
    ablieferungsfrist ⟨2026, 11, 26⟩ true = some (.offen (Datum.toTag ⟨2027, 1, 26⟩) (Datum.toTag ⟨2027, 1, 28⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 26⟩ true = some (.offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩)) ∧
    ablieferungsfrist ⟨2030, 1, 31⟩ true = some (.am (Datum.toTag ⟨2030, 4, 1⟩)) ∧
    ablieferungsfrist ⟨2010, 3, 26⟩ true = none := by
  decide

/-- An vier Beispieltagen liegt das verlängerte Ende nie vor dem unverlängerten. -/
theorem verlaengerung_nie_kuerzer_beispiele :
    ([(⟨2027, 1, 15⟩ : Datum), ⟨2026, 11, 26⟩, ⟨2027, 2, 26⟩, ⟨2027, 3, 26⟩].all fun d =>
      match ablieferungsfrist d false, ablieferungsfrist d true with
      | some e, some f => decide (e.spaet ≤ f.frueh)
      | _, _ => false) = true := by
  decide

/-! ## Kosten und Sperre -/

/-- § 44 Abs 5 und 6: Bei einem gewöhnlichen Medieninhaber ist die Schwelle 250 Euro, bei unentgeltlich und ohne Erwerbsabsicht
    betriebenen Medien oder höchstens zwei Jahre wirtschaftlicher Tätigkeit (`klein`) null. `kostenCent`: einmalige unvermeidliche
    Kosten. -/
def schwelleCent (klein : Bool) : Nat := if klein then 0 else 25000

/-- § 44 Abs 5 Satz 1, Abs 6 Satz 1: Muss der Medieninhaber die Nationalbibliothek vor der Ablieferung verständigen?
@key 10000719/p44/abs5/satz1, 10000719/p44/abs6 -/
def verstaendigungNoetig (klein : Bool) (kostenCent : Nat) : Bool := decide (schwelleCent klein < kostenCent)

/-- § 44 Abs 5 Satz 3, Abs 6 Satz 2: Anteil der Nationalbibliothek, wenn sie die Aufforderung wiederholt (Cent).
@key 10000719/p44/abs5/satz3 -/
def anteilNationalbibliothek (klein : Bool) (kostenCent : Nat) : Nat := kostenCent - schwelleCent klein

/-- Die Nationalbibliothek trägt nie mehr als die Kosten. -/
theorem nationalbibliothek_traegt_nie_mehr (klein : Bool) (k : Nat) : anteilNationalbibliothek klein k ≤ k := by
  unfold anteilNationalbibliothek
  omega

example :
    verstaendigungNoetig false 25000 = false ∧ verstaendigungNoetig false 25001 = true ∧ verstaendigungNoetig true 1 = true ∧
    verstaendigungNoetig true 0 = false ∧ anteilNationalbibliothek false 40000 = 15000 ∧
    anteilNationalbibliothek true 40000 = 40000 := by
  decide

/-- § 43d Abs 1: Wer eine Zugangskontrolle hat, kann die Benützung in den Bibliotheken bis zu einem Jahr ab Ablieferung ausschließen.
@key 10000719/p43d/abs1/satz1 -/
def sperreZulaessig (zugangskontrolle : Bool) (monate : Nat) : Bool := zugangskontrolle && decide (monate ≤ 12)

/-- Die Sperre endet spätestens nach zwölf Monaten. -/
theorem sperre_hoechstens_ein_jahr (z : Bool) (m : Nat) (h : sperreZulaessig z m = true) : z = true ∧ m ≤ 12 := by
  simpa [sperreZulaessig] using h

example : sperreZulaessig true 12 = true ∧ sperreZulaessig true 13 = false ∧ sperreZulaessig false 1 = false := by
  decide

/-- Muster: ein kostenlos abonnierbarer Newsletter mit Meinungsinhalt, ohne Aufforderung. -/
def musterNewsletter : OnlineMedium :=
  { zugangskontrolle := false, kostenloseAnmeldung := true, technischNichtSammelbar := .offen, schonAlsWerkAbgeliefert := false,
    ueberwiegendTonOderBild := false, ohneMeinungsbildung := false, keinInteresse := .nein, aufwandUnangemessen := .nein,
    aufgefordert := false }

example :
    ablieferung musterNewsletter = .erstMitAufforderung ∧
    ablieferung { musterNewsletter with aufgefordert := true } = .pflicht ∧
    ablieferung { musterNewsletter with kostenloseAnmeldung := false } = .offen ∧
    ablieferung { musterNewsletter with kostenloseAnmeldung := false, technischNichtSammelbar := .nein } = .keine ∧
    ablieferung { musterNewsletter with kostenloseAnmeldung := false, zugangskontrolle := true } = .erstMitAufforderung ∧
    ablieferung { musterNewsletter with ueberwiegendTonOderBild := true, aufgefordert := true } = .keine ∧
    ablieferung { musterNewsletter with schonAlsWerkAbgeliefert := true } = .keine ∧
    ablieferung { musterNewsletter with keinInteresse := .offen } = .offen ∧
    ablieferung { musterNewsletter with keinInteresse := .ja } = .keine ∧
    ablieferung { musterNewsletter with aufwandUnangemessen := .ja } = .keine ∧
    ablieferung { musterNewsletter with aufwandUnangemessen := .offen } = .offen := by
  decide

end AustrianLawLean.MedienG.BibliotheksstueckeOnline
