import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bauarbeiten und schwere Arbeitsunfälle melden (§§ 97, 98 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 97 (`NOR40185952`), § 98 (`NOR40026487`).
Dazu aus der Bauarbeiterschutzverordnung (BGBl. Nr. 340/1994): § 3 (`NOR40079303`).

* **Bauarbeiten über fünf Arbeitstage:** Der Arbeitgeber meldet sie spätestens eine Woche vor dem Beginn. Das geht seit 1. Jänner 2019 nur noch über die Baustellendatenbank im Internet.
* **Eilige Arbeiten:** Bei Katastrophen, unaufschiebbaren Arbeiten und kurzfristigen Aufträgen genügt die Meldung am Tag des Beginns.
* **Innenausbau:** Maler, Fliesenleger, Installateure und einige andere sind ausgenommen, wenn sie im Gebäude arbeiten.
* **Asbest:** Können Beschäftigte mit schwach gebundenem Asbest in Kontakt kommen, ist jede Baustelle zu melden, auch für einen Tag.
* **Unfälle:** Tote und Schwerverletzte bei der Arbeit sind dem Arbeitsinspektorat sofort zu melden, wenn nicht schon die Polizei verständigt wird. Die Meldung an die Unfallversicherung nach § 363 ASVG ist eine eigene Pflicht.
* **Seit wann:** § 97 gilt in dieser Fassung seit 1. April 2017, § 98 seit 1. Jänner 2002, § 3 der Verordnung seit 1. Juli 2006. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §97` und `§98`. Kein Treffer.

## Zweifel

* **Asbest und die Woche davor:** Das Gesetz verlangt die Meldung hier abweichend von der Wochenfrist „jedenfalls“ vor Beginn der Arbeiten. Ob daneben die Woche gilt, ist `offen`. Am sichersten eine Woche vorher melden.
* **Andere besondere Gefahren:** Die Verordnung zählt auf, welche Arbeiten jeder Arbeitgeber gesondert melden muss. Ob § 97 Abs 6 noch weitere Arbeiten erfasst, ist `offen`.
* **Ausgenommene Gewerke mit besonderer Gefahr:** Die Ausnahme für Gewerke steht nur in der Verordnung. § 95 Abs 2 ASchG erlaubt solche Abweichungen von §§ 97 und 98. Arbeiten nach § 3 Abs 5 der Verordnung sind „in jedem Fall“ zu melden. Das Modell wendet das auch auf Maler oder Installateure im Gebäude an.
* **Schwerer Arbeitsunfall:** § 98 sagt nicht, ab wann ein Unfall schwer ist.

## Nicht modelliert

* @nicht-modelliert 10008910/p97/abs1/satz2: Meldung an die Bauarbeiter-Urlaubs- und Abfertigungskasse. Seit 2019 läuft beides über die Baustellendatenbank.
* @nicht-modelliert 10008910/p98/abs3: Meldung gefährlicher Arbeiten, soweit eine Verordnung sie verlangt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 97, 98 ASchG, § 3 BauV: Bauarbeiten und Asbestarbeiten melden, tödliche und schwere Arbeitsunfälle melden | `baustelle_ueber_fuenf_tage_melden`, `asbest_immer_melden`, `schwerer_unfall_sofort_melden`

namespace AustrianLawLean.ASchG.Meldungen

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Art der Bauarbeit. -/
inductive Gewerk where
  | glaser
  | maler
  | anstreicher
  | fliesenleger
  | estrich
  | isolierung
  | gas
  | wasser
  | heizung
  | lueftung
  | elektro
  /-- Alles andere, etwa Rohbau, Abbruch, Zimmerei, Dach oder Gerüst. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 3 Abs 2 BauV: Ist das Gewerk ausgenommen, soweit es im Gebäude arbeitet?
    * @key 10008904/p3/abs2 -/
def ausgenommen (g : Gewerk) (imGebaeude : Bool) : Bool :=
  imGebaeude && match g with
    | .anderes => false
    | .glaser | .maler | .anstreicher | .fliesenleger | .estrich | .isolierung | .gas | .wasser | .heizung | .lueftung | .elektro => true

/-- Besondere Gefahren der Arbeit. -/
inductive Gefahr where
  | keine
  /-- Behälter, Gruben, Schächte, Kanäle oder Rohrleitungen, für die Schutzmaßnahmen schriftlich anzuordnen sind. -/
  | behaelterOderSchacht
  | bleistaub
  | sandstrahlen
  /-- Arbeit auf einem Dach mit dieser Absturzhöhe in Zentimetern. -/
  | dach (absturzhoeheCm : Nat)
  /-- Eine andere besondere Gefahr. -/
  | andere
  deriving DecidableEq, Repr

/-- § 97 Abs 6 ASchG und § 3 Abs 5 BauV: Muss jeder Arbeitgeber diese Arbeiten gesondert melden?
    * @key 10008910/p97/abs6
    * @key 10008904/p3/abs5 -/
def gesondert : Gefahr → Wertung
  | .behaelterOderSchacht | .bleistaub | .sandstrahlen => .ja
  | .dach h => if 500 < h then .ja else .offen
  | .andere => .offen
  | .keine => .nein

/-- Bauarbeiten eines Arbeitgebers. -/
structure Bauarbeit where
  /-- Voraussichtliche Dauer in Arbeitstagen. -/
  arbeitstage : Nat
  gewerk : Gewerk
  imGebaeude : Bool
  gefahr : Gefahr
  /-- Können Beschäftigte schwach gebundenen Asbestprodukten ausgesetzt sein? -/
  asbest : Wertung
  deriving DecidableEq, Repr

/-- § 97 Abs 1 und 7: Sind die Bauarbeiten überhaupt zu melden?
    * @key 10008910/p97/abs1/satz1
    * @key 10008910/p97/abs7/satz1
    * @key 10008904/p3/abs1 -/
def zuMelden (b : Bauarbeit) : Wertung :=
  oder b.asbest (und (ofBool (5 < b.arbeitstage)) (oder (gesondert b.gefahr) (ofBool (!ausgenommen b.gewerk b.imGebaeude))))

/-- § 97 Abs 4 bis 7: Muss dieser Arbeitgeber selbst melden? `auftraggeberHatGemeldet`: Auftraggeber oder Beauftragter hat vor Beginn mit allen nötigen Angaben gemeldet. `andererWarZuerst`: Ein anderer Arbeitgeber hat unmittelbar davor mit meldepflichtigen Bauarbeiten auf der Baustelle begonnen.
    * @key 10008910/p97/abs4
    * @key 10008910/p97/abs5
    * @key 10008904/p3/abs4 -/
def selbstMelden (b : Bauarbeit) (auftraggeberHatGemeldet andererWarZuerst : Bool) : Wertung :=
  if auftraggeberHatGemeldet || andererWarZuerst then oder b.asbest (und (ofBool (5 < b.arbeitstage)) (gesondert b.gefahr))
  else zuMelden b

/-- § 97 Abs 2 Satz 1 und § 3 Abs 6 BauV: letzter Tag für die Meldung. `eilig`: Katastrophenfall, unaufschiebbare Arbeit oder kurzfristig zu erledigender Auftrag.
    * @key 10008910/p97/abs2/satz1
    * @key 10008910/p97/abs2/satz3
    * @key 10008904/p3/abs6 -/
def meldenBis (beginn : Datum) (eilig : Bool) : Datum := if eilig then beginn else Datum.ofTag (beginn.toTag - 7)

/-- § 97 Abs 2 und Abs 7 Satz 3: Kam die Meldung rechtzeitig? `vorArbeitsbeginn`: Sie war erstattet, bevor die Arbeit begann.
    * @key 10008910/p97/abs7/satz3 -/
def rechtzeitig (gemeldet beginn : Datum) (eilig asbest vorArbeitsbeginn : Bool) : Wertung :=
  if asbest then
    if vorArbeitsbeginn then (if gemeldet.le (meldenBis beginn eilig) then .ja else .offen) else .nein
  else ofBool (gemeldet.le (meldenBis beginn eilig))

/-- § 97 Abs 2 Satz 2: Dürfen die Arbeiten beginnen, was die Meldung angeht?
    * @key 10008910/p97/abs2/satz2 -/
def darfBeginnen (meldepflicht : Wertung) (gemeldet : Bool) : Wertung := oder (nicht meldepflicht) (ofBool gemeldet)

/-- Wie gemeldet wird. -/
inductive Weg where
  | baustellendatenbank
  /-- Etwa Brief, Fax oder Mail an das Arbeitsinspektorat. -/
  | andererWeg
  deriving DecidableEq, Repr

/-- § 97 Abs 8: Genügt dieser Weg am Tag der Meldung?
    * @key 10008910/p97/abs8/satz1
    * @key 10008910/p97/abs8/satz2 -/
def wegGenuegt (w : Weg) (tag : Datum) : Bool :=
  match w with
  | .baustellendatenbank => true
  | .andererWeg => tag.lt ⟨2019, 1, 1⟩

/-- Angaben in der Meldung. -/
inductive Angabe where
  | lageDerBaustelle
  | arbeitsbeginn
  | artUndUmfang
  | zahlDerBeschaeftigten
  | aufsichtsperson
  | arbeitsweise
  | schutzmassnahmen
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 97 Abs 3 und Abs 7 Satz 2, § 3 Abs 3 BauV: Muss die Angabe in der Meldung stehen? Das Gesetz verlangt alle Angaben, die der Schutz der Beschäftigten erfordert. Die Verordnung zählt fünf auf.
    * @key 10008910/p97/abs3
    * @key 10008910/p97/abs7/satz2
    * @key 10008904/p3/abs3 -/
def angabeNoetig (asbest : Bool) : Angabe → Wertung
  | .lageDerBaustelle | .arbeitsbeginn | .artUndUmfang | .zahlDerBeschaeftigten | .aufsichtsperson => .ja
  | .arbeitsweise | .schutzmassnahmen => if asbest then .ja else .offen
  | .anderes => .offen

/-- Was passiert ist. -/
inductive Vorfall where
  | toedlicherArbeitsunfall
  | schwererArbeitsunfall
  | leichterArbeitsunfall
  /-- Gefährliches Ereignis nach § 97 des Mineralrohstoffgesetzes in einem Bergbaubetrieb. -/
  | gefaehrlichesEreignisImBergbau
  deriving DecidableEq, Repr

/-- § 98 Abs 1 und 2: Muss der Arbeitgeber das dem Arbeitsinspektorat unverzüglich melden? `polizeiVerstaendigt`: Eine Meldung an die Sicherheitsbehörden erfolgt.
    * @key 10008910/p98/abs1
    * @key 10008910/p98/abs2 -/
def unverzueglichMelden (v : Vorfall) (polizeiVerstaendigt : Bool) : Bool :=
  match v with
  | .toedlicherArbeitsunfall | .schwererArbeitsunfall => !polizeiVerstaendigt
  | .gefaehrlichesEreignisImBergbau => true
  | .leichterArbeitsunfall => false

/-- **Baustelle über fünf Arbeitstage:** Sie ist zu melden. Bei genau fünf Tagen noch nicht. -/
theorem baustelle_ueber_fuenf_tage_melden :
    zuMelden ⟨6, .anderes, false, .keine, .nein⟩ = .ja ∧ zuMelden ⟨5, .anderes, false, .keine, .nein⟩ = .nein ∧ zuMelden ⟨6, .anderes, true, .keine, .nein⟩ = .ja := by decide

/-- **Maler, Fliesenleger, Installateure und Elektriker im Gebäude:** Sie müssen nicht melden, an der Fassade schon. -/
theorem innenausbau_ausgenommen :
    [Gewerk.glaser, .maler, .anstreicher, .fliesenleger, .estrich, .isolierung, .gas, .wasser, .heizung, .lueftung, .elektro].all
      (fun g => zuMelden ⟨20, g, true, .keine, .nein⟩ == .nein && zuMelden ⟨20, g, false, .keine, .nein⟩ == .ja) = true ∧
    zuMelden ⟨20, .maler, true, .bleistaub, .nein⟩ = .ja ∧ zuMelden ⟨20, .maler, true, .andere, .nein⟩ = .offen := by decide

/-- **Asbest:** Auch ein einziger Tag ist zu melden, und zwar von jedem Arbeitgeber selbst. -/
theorem asbest_immer_melden :
    zuMelden ⟨1, .maler, true, .keine, .ja⟩ = .ja ∧ selbstMelden ⟨1, .anderes, false, .keine, .ja⟩ true true = .ja ∧ zuMelden ⟨1, .anderes, false, .keine, .offen⟩ = .offen := by decide

/-- **Wer meldet:** Hat der Auftraggeber alles gemeldet oder ein anderer Betrieb vorher begonnen, entfällt die eigene Meldung. Bei besonderen Gefahren nicht. -/
theorem auftraggeber_nimmt_meldung_ab :
    selbstMelden ⟨20, .anderes, false, .keine, .nein⟩ false false = .ja ∧ selbstMelden ⟨20, .anderes, false, .keine, .nein⟩ true false = .nein ∧ selbstMelden ⟨20, .anderes, false, .keine, .nein⟩ false true = .nein ∧
    [Gefahr.behaelterOderSchacht, .bleistaub, .sandstrahlen, .dach 501].all (fun g => selbstMelden ⟨6, .anderes, false, g, .nein⟩ true true == .ja && selbstMelden ⟨5, .anderes, false, g, .nein⟩ true true == .nein) = true ∧
    selbstMelden ⟨6, .anderes, false, .dach 500, .nein⟩ true false = .offen ∧ selbstMelden ⟨6, .anderes, false, .andere, .nein⟩ true false = .offen := by decide

/-- **Eine Woche vorher:** Beginnt die Arbeit am 12. April 2027, ist bis 5. April zu melden. Eilige Arbeiten spätestens am selben Tag. -/
theorem bauarbeiten_eine_woche_vorher_melden :
    meldenBis ⟨2027, 4, 12⟩ false = ⟨2027, 4, 5⟩ ∧ rechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 4, 12⟩ false false true = .ja ∧ rechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 4, 12⟩ false false true = .nein ∧
    rechtzeitig ⟨2027, 4, 12⟩ ⟨2027, 4, 12⟩ true false true = .ja ∧ rechtzeitig ⟨2027, 4, 13⟩ ⟨2027, 4, 12⟩ true false false = .nein := by decide +kernel

/-- **Asbest, Zeitpunkt:** Ohne Meldung vor Beginn ist es zu spät. Eine Woche vorher ist sicher, dazwischen ist es offen. -/
theorem asbest_vor_beginn_melden :
    rechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 4, 12⟩ false true true = .ja ∧ rechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 4, 12⟩ false true true = .offen ∧ rechtzeitig ⟨2027, 4, 12⟩ ⟨2027, 4, 12⟩ true true false = .nein := by decide +kernel

/-- **Erst melden, dann bauen:** Ohne die nötige Meldung dürfen die Arbeiten nicht beginnen. -/
theorem erst_melden_dann_bauen : darfBeginnen .ja false = .nein ∧ darfBeginnen .ja true = .ja ∧ darfBeginnen .nein false = .ja ∧ darfBeginnen .offen false = .offen := by decide

/-- **Nur noch online:** Eine Mail an das Arbeitsinspektorat genügt seit 1. Jänner 2019 nicht mehr. -/
theorem bauarbeiten_nur_online_melden :
    wegGenuegt .baustellendatenbank ⟨2027, 4, 5⟩ = true ∧ wegGenuegt .andererWeg ⟨2027, 4, 5⟩ = false ∧ wegGenuegt .andererWeg ⟨2019, 1, 1⟩ = false ∧ wegGenuegt .andererWeg ⟨2018, 12, 31⟩ = true := by decide

/-- **Inhalt der Meldung:** Ort, Beginn, Art und Umfang, Zahl der Beschäftigten und Aufsichtsperson. Bei Asbest auch Arbeitsweise und Schutzmaßnahmen. -/
theorem meldung_fuenf_angaben :
    [Angabe.lageDerBaustelle, .arbeitsbeginn, .artUndUmfang, .zahlDerBeschaeftigten, .aufsichtsperson].all (fun a => angabeNoetig false a == .ja && angabeNoetig true a == .ja) = true ∧
    [Angabe.arbeitsweise, .schutzmassnahmen].all (fun a => angabeNoetig true a == .ja && angabeNoetig false a == .offen) = true ∧ angabeNoetig true .anderes = .offen := by decide

/-- **Toter oder Schwerverletzter bei der Arbeit:** Der Arbeitgeber meldet das sofort dem Arbeitsinspektorat, außer die Polizei wird verständigt. -/
theorem schwerer_unfall_sofort_melden :
    unverzueglichMelden .toedlicherArbeitsunfall false = true ∧ unverzueglichMelden .schwererArbeitsunfall false = true ∧ unverzueglichMelden .toedlicherArbeitsunfall true = false ∧ unverzueglichMelden .schwererArbeitsunfall true = false ∧
    unverzueglichMelden .leichterArbeitsunfall false = false ∧ unverzueglichMelden .gefaehrlichesEreignisImBergbau true = true := by decide

end AustrianLawLean.ASchG.Meldungen
