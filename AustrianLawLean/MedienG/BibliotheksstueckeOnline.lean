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
* **Hilfsmittel und bestimmte Herkunft fallen heraus** (`hilfsmittel_ausgenommen`): § 50 wendet § 43b Abs 3 auf Medien, die als
  Hilfsmittel dienen (etwa im Vereins- oder Wirtschaftsleben), auf amtliche, fremdstaatliche und ausländische Medien nicht an.
* **Die kleine Homepage ist ausgenommen** (`kleine_website_ausgenommen`): Medien ohne meinungsbildenden Gehalt über die Darstellung
  des persönlichen Lebensbereichs oder die Präsentation des Medieninhabers hinaus (§ 25 Abs 5) liefern nichts ab.
* **Teure Ablieferung nur auf wiederholte Aufforderung** (`erst_verstaendigen`): Übersteigen die einmaligen Kosten die Schwelle, ist
  erst abzuliefern, wenn die Nationalbibliothek ihre Aufforderung wiederholt.

## Nicht modelliert

* Die Sammlung durch die Nationalbibliothek (§ 43b Abs 1 und 2), die Weitergabe an andere Stellen (Abs 7), Vereinbarungen (Abs 8),
  Vervielfältigungen (§ 43c), Benützung durch Leser (§ 43d Abs 3 bis 5), Kosten weiterer Ablieferungen (§ 44 Abs 5 Satz 4)
  und der Ersatz zwischen Bibliotheken (§ 44 Abs 7, 8). Ob die Umstände des § 44 Abs 6 glaubhaft gemacht wurden, ist Eingabe `klein`.
* Die Strafe: Sie setzt einen Bescheid voraus (`MedienG/Bibliotheksstuecke`, `strafe`).
* @nicht-modelliert 10000719/p43b/abs1, 10000719/p43b/abs2: Recht der Nationalbibliothek zu sammeln; trifft den Medieninhaber nicht als Pflicht.
* @nicht-modelliert 10000719/p43b/abs6: Form der Ablieferung (ohne technische Schutzmaßnahmen) und Verordnungsermächtigung.
* @nicht-modelliert 10000719/p43b/abs7, 10000719/p43b/abs8, 10000719/p43b/abs9: Weitergabe, abweichende Vereinbarungen, Verschwiegenheit.
* @nicht-modelliert 10000719/p43c: Vervielfältigungsrecht der Bibliotheken.
* @nicht-modelliert 10000719/p43d/abs1/satz2, 10000719/p43d/abs2, 10000719/p43d/abs3, 10000719/p43d/abs4, 10000719/p43d/abs5: Form der Sperrmitteilung, Sammlung ohne Ablieferung und Benützung in den Bibliotheken.
* @nicht-modelliert 10000719/p44/abs5/satz4: Folgekosten weiterer Ablieferungen.
* @nicht-modelliert 10000719/p44/abs7, 10000719/p44/abs8: Ersatz zwischen Bibliotheken, Rechtsweg.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43b, 43d, 44 Abs 1a, 5 und 6, 50 MedienG | `ohne_aufforderung_keine_pflicht`, `hilfsmittel_ausgenommen`, `erst_verstaendigen`, `verlaengerung_nie_kuerzer_beispiele`, `nationalbibliothek_traegt_nie_mehr`

namespace AustrianLawLean.MedienG.BibliotheksstueckeOnline

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.MedienG.Bibliotheksstuecke (monatsfristEnde Herkunft)
open AustrianLawLean.Grundlagen (Datum)

/-- Art des elektronischen Mediums (§ 1 Abs 1 Z 5a). Rundfunkprogramme (lit a) erfasst § 43b nicht. -/
inductive Onlinetyp where
  | rundfunk
  | website
  /-- Newsletter und Ähnliches: mindestens viermal im Kalenderjahr in vergleichbarer Gestaltung verbreitet (lit c). -/
  | wiederkehrend (ausgabenImJahr : Nat) (vergleichbareGestaltung : Wertung)
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 5a lit b und c: Ist es eine Website oder ein wiederkehrendes elektronisches Medium?
@key 10000719/p1/abs1/z5a -/
def periodischElektronisch : Onlinetyp → Wertung
  | .rundfunk => .nein
  | .website => .ja
  | .wiederkehrend n g => if 4 ≤ n then g else .nein

/-- Die Angaben zu einem Online-Medium und zu dem, was die Nationalbibliothek verlangt. -/
structure OnlineMedium where
  typ : Onlinetyp
  /-- § 50 Z 1 bis 3: ausländisches Medienunternehmen, fremder Staat oder amtlich. -/
  herkunft : Herkunft
  /-- § 50 Z 4: dient das Medium als Hilfsmittel (etwa im Vereins-, Wirtschafts- oder Amtsleben)? -/
  hilfsmittel : Wertung
  /-- Zugangskontrolle nach dem Zugangskontrollgesetz (Z 1), etwa eine Bezahlschranke. -/
  zugangskontrolle : Bool
  /-- Sonstige Zugangsbeschränkung ohne Entgelt (Z 2), etwa eine kostenlose Anmeldung. -/
  sonstigeBeschraenkung : Bool
  /-- Z 2: Richtet sich das Medium seiner Art nach an die Allgemeinheit (kein geschlossener Kreis)? -/
  anDieAllgemeinheit : Wertung
  /-- Z 3: Die Nationalbibliothek kann die Inhalte aus technischen Gründen nicht selbst sammeln. -/
  technischNichtSammelbar : Wertung
  /-- Abs 4 Z 1: weitgehend identisch bereits als Medienwerk abgeliefert. -/
  schonAlsWerkAbgeliefert : Wertung
  /-- Abs 4 Z 2: überwiegend Ton oder Laufbilder. -/
  ueberwiegendTonOderBild : Bool
  /-- Abs 4 Z 3 mit § 25 Abs 5 Satz 1: kein über die Darstellung des persönlichen Lebensbereichs oder die Präsentation des
      Medieninhabers hinausgehender Informationsgehalt, der die öffentliche Meinungsbildung beeinflussen kann. -/
  nurPersoenlichOderSelbstdarstellung : Wertung
  /-- Abs 4 Z 4: kein öffentliches Interesse an der Bewahrung. -/
  keinInteresse : Wertung
  /-- Abs 5 Z 1 und 2: Ablieferung nur mit unangemessenem Aufwand möglich oder Kosten außer Verhältnis zum Wert. -/
  aufwandUnangemessen : Wertung
  /-- Schriftliche Aufforderung durch die Nationalbibliothek. -/
  aufgefordert : Bool
  /-- § 44 Abs 5: geht es um die erstmalige Ablieferung von Medieninhalten dieses Mediums? -/
  erstmalig : Bool
  /-- § 44 Abs 6: unentgeltlich für die Allgemeinheit und ohne Erwerbsabsicht und ohne Zusammenhang mit einer Erwerbstätigkeit,
      oder wirtschaftliche Tätigkeit höchstens zwei Jahre (glaubhaft gemacht). -/
  klein : Wertung
  /-- Einmalige unvermeidliche Kosten der ersten Ablieferung in Cent; `none`: nicht bekannt. -/
  kostenCent : Option Nat
  /-- § 44 Abs 5 Satz 2: Die Nationalbibliothek hat ihre Aufforderung nach der Verständigung wiederholt. -/
  aufforderungWiederholt : Bool

/-- Was der Medieninhaber zu tun hat. -/
inductive Stand where
  /-- § 43b begründet keine Pflicht (§ 50, falscher Medientyp, Ausnahme, keine der Ziffern des Abs 3, oder die Nationalbibliothek hat
      abzusehen). -/
  | keine
  /-- Die Voraussetzungen des Abs 3 liegen vor, aber noch keine schriftliche Aufforderung (Abs 5). -/
  | erstMitAufforderung
  /-- § 44 Abs 5 und 6: Kosten über der Schwelle. Erst die Nationalbibliothek verständigen; abzuliefern nur, wenn sie wiederholt. -/
  | erstVerstaendigen
  | pflicht
  | offen
  deriving DecidableEq, Repr

/-- § 50: Ist § 43b Abs 3 auf dieses Medium überhaupt anzuwenden?
@key 10000719/p50/t1, 10000719/p50/s1 -/
def anwendbar (herkunft : Herkunft) (hilfsmittel : Wertung) : Wertung :=
  (match herkunft with
    | .gewoehnlich => Wertung.ja
    | .auslaendischesMedienunternehmen w => w
    | .fremderStaatOderOrganisation => .nein
    | .amtlich => .nein).und hilfsmittel.nicht

/-- § 43b Abs 3 Z 1 bis 3: Liegt eine der Zugangslagen vor? Z 3 nur ohne jede Beschränkung.
@key 10000719/p43b/abs3 -/
def zugangslage (m : OnlineMedium) : Wertung :=
  if m.zugangskontrolle then .ja
  else if m.sonstigeBeschraenkung then m.anDieAllgemeinheit
  else m.technischNichtSammelbar

/-- § 43b Abs 4 und 5: Greift keine Ausnahme und hat die Nationalbibliothek nicht abzusehen? -/
def ohneAusnahme (m : OnlineMedium) : Wertung :=
  m.schonAlsWerkAbgeliefert.nicht.und
    ((Wertung.ofBool (!m.ueberwiegendTonOderBild)).und
      (m.nurPersoenlichOderSelbstdarstellung.nicht.und (m.keinInteresse.nicht.und m.aufwandUnangemessen.nicht)))

/-- § 44 Abs 5 und 6: Bei einem gewöhnlichen Medieninhaber ist die Schwelle 250 Euro, bei den Medien des Abs 6 null. -/
def schwelleCent (klein : Bool) : Nat := if klein then 0 else 25000

/-- § 44 Abs 5 Satz 1, Abs 6 Satz 1: Muss der Medieninhaber die Nationalbibliothek vor der Ablieferung verständigen?
@key 10000719/p44/abs5/satz1, 10000719/p44/abs6 -/
def verstaendigungNoetig (klein : Bool) (kostenCent : Nat) : Bool := decide (schwelleCent klein < kostenCent)

/-- Dasselbe mit unbekannten Angaben, nur bei der erstmaligen Ablieferung: Stimmen beide Fälle von `klein` überein, steht die Antwort
    fest. -/
def verstaendigung (erstmalig : Bool) (klein : Wertung) (kostenCent : Option Nat) : Wertung :=
  if !erstmalig then .nein
  else
    match kostenCent with
    | none => .offen
    | some k =>
      match klein with
      | .ja => Wertung.ofBool (verstaendigungNoetig true k)
      | .nein => Wertung.ofBool (verstaendigungNoetig false k)
      | .offen =>
        if verstaendigungNoetig true k == verstaendigungNoetig false k then Wertung.ofBool (verstaendigungNoetig false k) else .offen

/-- § 43b Abs 3: alle Voraussetzungen der Pflicht außer der Aufforderung. -/
def tatbestand (m : OnlineMedium) : Wertung :=
  (anwendbar m.herkunft m.hilfsmittel).und ((periodischElektronisch m.typ).und ((zugangslage m).und (ohneAusnahme m)))

/-- §§ 43b Abs 3 bis 5, 44 Abs 5 und 6, 50 MedienG: die Ablieferungspflicht. Eine wiederholte Aufforderung genügt, auch wenn die Kosten
    unbekannt sind.
@key 10000719/p43b/abs4, 10000719/p43b/abs5, 10000719/p44/abs5/satz2 -/
def ablieferung (m : OnlineMedium) : Stand :=
  match tatbestand m with
  | .nein => .keine
  | .offen => .offen
  | .ja =>
    if !m.aufgefordert then .erstMitAufforderung
    else if m.aufforderungWiederholt then .pflicht
    else
      match verstaendigung m.erstmalig m.klein m.kostenCent with
      | .nein => .pflicht
      | .ja => .erstVerstaendigen
      | .offen => .offen

/-- Ohne schriftliche Aufforderung besteht nie eine Pflicht. -/
theorem ohne_aufforderung_keine_pflicht (m : OnlineMedium) (h : m.aufgefordert = false) : ablieferung m ≠ .pflicht := by
  unfold ablieferung
  split <;> simp [h]

/-- Ein Hilfsmittel im Sinn des § 50 Z 4 liefert nichts ab. -/
theorem hilfsmittel_ausgenommen (m : OnlineMedium) (h : m.hilfsmittel = .ja) : ablieferung m = .keine := by
  have : tatbestand m = .nein := by
    unfold tatbestand anwendbar
    rw [h]
    cases m.herkunft with
    | gewoehnlich => rfl
    | auslaendischesMedienunternehmen w => cases w <;> rfl
    | fremderStaatOderOrganisation => rfl
    | amtlich => rfl
  simp [ablieferung, this]

/-- Eine Website ohne meinungsbildenden Gehalt liefert nichts ab, auch wenn sie eine Bezahlschranke hat. -/
theorem kleine_website_ausgenommen (m : OnlineMedium) (h : m.nurPersoenlichOderSelbstdarstellung = .ja) : ablieferung m = .keine := by
  have h1 : ohneAusnahme m = .nein := by
    unfold ohneAusnahme
    rw [h]
    cases m.schonAlsWerkAbgeliefert <;> cases m.ueberwiegendTonOderBild <;> rfl
  have h2 : tatbestand m = .nein := by
    unfold tatbestand
    rw [h1]
    cases anwendbar m.herkunft m.hilfsmittel <;> cases periodischElektronisch m.typ <;> cases zugangslage m <;> rfl
  simp [ablieferung, h2]

/-- Verlangen die Kosten eine Verständigung und hat die Nationalbibliothek nicht wiederholt, ist nichts abzuliefern, bevor verständigt
    wurde. -/
theorem erst_verstaendigen (m : OnlineMedium) (hw : m.aufforderungWiederholt = false)
    (hv : verstaendigung m.erstmalig m.klein m.kostenCent = .ja) : ablieferung m ≠ .pflicht := by
  unfold ablieferung
  split
  · simp
  · simp
  cases m.aufgefordert <;> simp [hw, hv]

/-- § 44 Abs 1a: Ende der um einen Monat verlängerten Frist. Der Wortlaut lässt offen, ob der zweite Monat ab der Aufforderung (zwei
    Monate) oder ab dem verschobenen ersten Ende gerechnet wird: Rechnen beide Lesarten denselben Tag, steht er fest, sonst liegt das Ende
    zwischen dem früheren und dem späteren. `none`: Beginn vor der heutigen Fassung. -/
def verlaengertesEnde (aufforderung : Datum) : Option Ende :=
  match monatsfristEnde aufforderung with
  | none => none
  | some erstes =>
    let abAufforderung := Regel.art5.ende (argKalender .offen) (Datum.plusMonate aufforderung 2).toTag
    let abFruehemEnde := Regel.art5.ende (argKalender .offen) (Datum.plusMonate (Datum.ofTag erstes.frueh) 1).toTag
    let abSpaetemEnde := Regel.art5.ende (argKalender .offen) (Datum.plusMonate (Datum.ofTag erstes.spaet) 1).toTag
    some (Ende.aus (min abAufforderung.frueh abFruehemEnde.frueh) (max abAufforderung.spaet abSpaetemEnde.spaet))

/-- § 44 Abs 1a: ein Monat ab Aufforderung; ist die Ablieferung besonders technisch komplex und verständigt der Medieninhaber die
    Nationalbibliothek vor Ablauf dieser Frist (`verstaendigtAm`, `none`: nicht verständigt), ein weiterer Monat.
@key 10000719/p44/abs1a -/
def ablieferungsfrist (aufforderung : Datum) (besondereKomplexitaet : Wertung) (verstaendigtAm : Option Datum) : Option Ende :=
  match monatsfristEnde aufforderung, verlaengertesEnde aufforderung with
  | some erstes, some laenger =>
    let verlaengert := besondereKomplexitaet.und
      (match verstaendigtAm with
        | none => .nein
        | some d => erstes.rechtzeitig d.toTag)
    match verlaengert with
    | .ja => some laenger
    | .nein => some erstes
    | .offen => some (Ende.aus erstes.frueh laenger.spaet)
  | _, _ => none

/-- Beispiele: Aufforderung am 15. Jänner 2027 (Ende 15. Februar, verlängert 15. März); Verständigung am letzten Tag zählt, am Tag
    danach nicht. Am Monatsende weichen die Lesarten ab: 31. Mai 2027 (30. Juli oder 2. August), 31. Jänner 2028 (29. oder 31. März). -/
example :
    ablieferungsfrist ⟨2027, 1, 15⟩ .nein none = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 15⟩ .ja (some ⟨2027, 2, 15⟩) = some (.am (Datum.toTag ⟨2027, 3, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 15⟩ .ja (some ⟨2027, 2, 16⟩) = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 15⟩ .ja none = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 15⟩ .nein (some ⟨2027, 2, 1⟩) = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 15⟩ .offen (some ⟨2027, 2, 1⟩) =
      some (.offen (Datum.toTag ⟨2027, 2, 15⟩) (Datum.toTag ⟨2027, 3, 15⟩)) ∧
    ablieferungsfrist ⟨2027, 5, 31⟩ .ja (some ⟨2027, 6, 1⟩) =
      some (.offen (Datum.toTag ⟨2027, 7, 30⟩) (Datum.toTag ⟨2027, 8, 2⟩)) ∧
    ablieferungsfrist ⟨2028, 1, 31⟩ .ja (some ⟨2028, 2, 1⟩) =
      some (.offen (Datum.toTag ⟨2028, 3, 29⟩) (Datum.toTag ⟨2028, 3, 31⟩)) ∧
    ablieferungsfrist ⟨2026, 11, 26⟩ .ja (some ⟨2026, 12, 1⟩) =
      some (.offen (Datum.toTag ⟨2027, 1, 26⟩) (Datum.toTag ⟨2027, 1, 28⟩)) ∧
    ablieferungsfrist ⟨2027, 1, 26⟩ .ja (some ⟨2027, 2, 1⟩) =
      some (.offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩)) ∧
    ablieferungsfrist ⟨2030, 1, 31⟩ .ja (some ⟨2030, 2, 1⟩) =
      some (.offen (Datum.toTag ⟨2030, 3, 28⟩) (Datum.toTag ⟨2030, 4, 1⟩)) ∧
    ablieferungsfrist ⟨2024, 1, 31⟩ .ja (some ⟨2024, 2, 1⟩) =
      some (.offen (Datum.toTag ⟨2024, 3, 29⟩) (Datum.toTag ⟨2024, 4, 2⟩)) ∧
    ablieferungsfrist ⟨2010, 3, 26⟩ .ja none = none := by
  decide

/-- An vier Beispieltagen liegt das verlängerte Ende nie vor dem unverlängerten. -/
theorem verlaengerung_nie_kuerzer_beispiele :
    ([(⟨2027, 1, 15⟩ : Datum), ⟨2026, 11, 26⟩, ⟨2027, 2, 26⟩, ⟨2027, 5, 31⟩].all fun d =>
      match ablieferungsfrist d .nein none, verlaengertesEnde d with
      | some e, some f => decide (e.spaet ≤ f.frueh)
      | _, _ => false) = true := by
  decide

/-! ## Kosten und Sperre -/

/-- § 44 Abs 5 Satz 3, Abs 6 Satz 2: Anteil der Nationalbibliothek, wenn sie die Aufforderung wiederholt (Cent); `klein` wie in
    `schwelleCent`.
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

/-- Muster: ein kostenlos abonnierbarer Newsletter mit Meinungsinhalt, zwölfmal im Jahr, ohne Aufforderung. -/
def musterNewsletter : OnlineMedium :=
  { typ := .wiederkehrend 12 .ja, herkunft := .gewoehnlich, hilfsmittel := .nein, zugangskontrolle := false,
    sonstigeBeschraenkung := true, anDieAllgemeinheit := .ja, technischNichtSammelbar := .offen, schonAlsWerkAbgeliefert := .nein,
    ueberwiegendTonOderBild := false, nurPersoenlichOderSelbstdarstellung := .nein, keinInteresse := .nein,
    aufwandUnangemessen := .nein, aufgefordert := false, erstmalig := true, klein := .nein, kostenCent := some 0,
    aufforderungWiederholt := false }

/-- Der Newsletter, aufgefordert. -/
def aufgeforderterNewsletter : OnlineMedium := { musterNewsletter with aufgefordert := true }

/-- Nur eine Bezahlschranke, weder an die Allgemeinheit gerichtet noch technisch unsammelbar (Z 1). -/
def nurBezahlschranke : OnlineMedium :=
  { aufgeforderterNewsletter with
    sonstigeBeschraenkung := false, zugangskontrolle := true,
    anDieAllgemeinheit := .nein, technischNichtSammelbar := .nein }

/-- § 43b Abs 3: je Ziffer und je Voraussetzung ein Ausgang. -/
example :
    ablieferung musterNewsletter = .erstMitAufforderung ∧
    ablieferung aufgeforderterNewsletter = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with sonstigeBeschraenkung := false } = .offen ∧
    ablieferung { aufgeforderterNewsletter with sonstigeBeschraenkung := false, technischNichtSammelbar := .nein } = .keine ∧
    ablieferung { aufgeforderterNewsletter with sonstigeBeschraenkung := false, technischNichtSammelbar := .ja } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with anDieAllgemeinheit := .nein } = .keine ∧
    ablieferung { aufgeforderterNewsletter with anDieAllgemeinheit := .offen } = .offen ∧
    ablieferung { aufgeforderterNewsletter with anDieAllgemeinheit := .nein, technischNichtSammelbar := .ja } = .keine ∧
    ablieferung nurBezahlschranke = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with typ := .website } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with typ := .rundfunk } = .keine ∧
    ablieferung { aufgeforderterNewsletter with typ := .wiederkehrend 4 .ja } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with typ := .wiederkehrend 3 .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with typ := .wiederkehrend 4 .offen } = .offen := by
  decide

/-- § 50 und § 43b Abs 4 und 5: Ausnahmen. -/
example :
    ablieferung { aufgeforderterNewsletter with herkunft := .amtlich } = .keine ∧
    ablieferung { aufgeforderterNewsletter with herkunft := .fremderStaatOderOrganisation } = .keine ∧
    ablieferung { aufgeforderterNewsletter with herkunft := .auslaendischesMedienunternehmen .nein } = .keine ∧
    ablieferung { aufgeforderterNewsletter with herkunft := .auslaendischesMedienunternehmen .offen } = .offen ∧
    ablieferung { aufgeforderterNewsletter with herkunft := .auslaendischesMedienunternehmen .ja } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with hilfsmittel := .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with hilfsmittel := .offen } = .offen ∧
    ablieferung { aufgeforderterNewsletter with ueberwiegendTonOderBild := true } = .keine ∧
    ablieferung { aufgeforderterNewsletter with schonAlsWerkAbgeliefert := .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with schonAlsWerkAbgeliefert := .offen } = .offen ∧
    ablieferung { aufgeforderterNewsletter with nurPersoenlichOderSelbstdarstellung := .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with nurPersoenlichOderSelbstdarstellung := .offen } = .offen ∧
    ablieferung { aufgeforderterNewsletter with keinInteresse := .offen } = .offen ∧
    ablieferung { aufgeforderterNewsletter with keinInteresse := .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with aufwandUnangemessen := .ja } = .keine ∧
    ablieferung { aufgeforderterNewsletter with aufwandUnangemessen := .offen } = .offen := by
  decide

/-- § 44 Abs 5 und 6: Kostenschwelle beidseitig, wiederholte Aufforderung, unbekannte Angaben, spätere Ablieferung. -/
example :
    ablieferung { aufgeforderterNewsletter with kostenCent := some 25000 } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with kostenCent := some 25001 } = .erstVerstaendigen ∧
    ablieferung { aufgeforderterNewsletter with kostenCent := some 25001, aufforderungWiederholt := true } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with klein := .ja, kostenCent := some 1 } = .erstVerstaendigen ∧
    ablieferung { aufgeforderterNewsletter with klein := .ja, kostenCent := some 0 } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with klein := .offen, kostenCent := some 1 } = .offen ∧
    ablieferung { aufgeforderterNewsletter with klein := .offen, kostenCent := some 0 } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with klein := .offen, kostenCent := some 25001 } = .erstVerstaendigen ∧
    ablieferung { aufgeforderterNewsletter with kostenCent := none } = .offen ∧
    ablieferung { aufgeforderterNewsletter with kostenCent := none, aufforderungWiederholt := true } = .pflicht ∧
    ablieferung { aufgeforderterNewsletter with erstmalig := false, kostenCent := some 99999 } = .pflicht ∧
    ablieferung { musterNewsletter with kostenCent := some 99999 } = .erstMitAufforderung := by
  decide

end AustrianLawLean.MedienG.BibliotheksstueckeOnline
