import AustrianLawLean.SbgVAG.Anmeldung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Veranstaltungsgesetz 2026: Bewilligung der Landesregierung (§§ 4, 6 bis 8, 10 und 12)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20001596, gelesen am 25. Dezember 2026: § 4 (`LSB40030548`), § 6
(`LSB40030550`), § 7 (`LSB40030551`), § 8 (`LSB40030552`), § 10 (`LSB40030554`), § 12 (`LSB40030556`). CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 4 Abs 1: „Alle Veranstaltungen, die im Umherziehen unter Verwendung betriebstechnischer Einrichtungen abgehalten werden,
und die geeignet sind, Gefahren für das Leben und die Gesundheit von Menschen zu verursachen, bedürfen einer Bewilligung der
Landesregierung.“

§ 6 Abs 3: „Die erforderliche Zuverlässigkeit ist nicht gegeben, wenn die bewilligungswerbende Person“ (lit a) „von einem
ordentlichen Gericht rechtskräftig zu einer Freiheitsstrafe von mehr als drei Monaten oder zu einer Geldstrafe von mehr als
180 Tagessätzen verurteilt worden ist und die Voraussetzungen für eine Tilgung der Verurteilung oder eine Beschränkung der
Auskunft aus dem Strafregister nach dem Tilgungsgesetz 1972 nicht vorliegen“; (lit b) „innerhalb der letzten fünf Jahre mehr
als einmal von einer Behörde oder einem Verwaltungsgericht wegen Übertretungen von jugendschutzrechtlichen,
veranstaltungsrechtlichen oder – bei Zirkusveranstaltungen – tierschutzrechtlichen Bestimmungen bestraft worden ist.“

§ 8 Abs 2 lit b: „Strafregisterbescheinigung oder ein vergleichbarer Nachweis, die bzw der nicht älter als drei Monate sein
darf“; lit c: „ein Auszug aus dem Firmenbuch, der nicht älter als sechs Monate sein darf.“

§ 12: „Vor rechtskräftiger Verleihung der Bewilligung darf mit der Abhaltung der Veranstaltung nicht begonnen werden.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Mai 2026 (§ 33 Abs 1). Die Funktionen mit einem Tag als Eingabe geben für Tage davor `none` (`versicherungSperre` und
`entziehungNachParagraf10` haben keinen Tag und setzen die Geltung voraus): Das Salzburger
Veranstaltungsgesetz 1997 ist nicht gelesen. § 33 Abs 5: Für im Zeitpunkt des Inkrafttretens anhängige Verfahren gilt das Gesetz
von 1997 weiter; solche Verfahren sind hier nicht gemeint (Annahme des Aufrufers).

## Rechtsprechung

Am 25. Dezember 2026 im RIS gesucht (VwGH, LVwG, VfGH; Suchworte ‚Salzburger Veranstaltungsgesetz Zuverlässigkeit‘, ‚… Spielapparate‘
und ‚… Veranstaltungsstätte‘): keine Rechtssätze. Rechtsprechung zum Gesetz von 1997 ist nicht übertragen.

## Annahmen und Lesarten

1. **Umherziehen (§ 4):** Ob eine Veranstaltung im Umherziehen abgehalten wird, ist eine Eingabe; § 4 Abs 2 erfasst auch
   fallweise Veranstaltungen eines auf das Umherziehen abgestellten Unternehmens.
2. **Fünf Jahre (§ 6 Abs 3 lit b):** Zurückgerechnet vom Tag der Beurteilung (**Lesart**; der Wortlaut nennt ihn nicht).
   Maßgeblich ist der Tag der Bestrafung. Eine Bestrafung genau fünf Jahre vorher ist `offen`.
3. **Zuverlässigkeit:** Abs 3 nennt, wann sie fehlt, nicht, dass sie sonst vorliegt. Die übrige Beurteilung ist eine Wertung.
4. **Alter der Nachweise (§ 8):** gemessen am Tag des Antrags (**Lesart**: die Unterlagen sind „mit dem Antrag“ vorzulegen).
   Ein Nachweis, der genau drei bzw. sechs Monate alt ist, ist nicht älter.
5. **Entscheidungsfrist (§ 6 Abs 4):** Drei Monate ab Antrag, Ende nach § 33 Abs 2 AVG verschoben (**Lesart**: Frist der Behörde
   in einem Verwaltungsverfahren).
6. **§ 10:** Die drei Gründe sind die besonderen Fälle dieses Paragraphen. Daneben gelten nach § 9 sinngemäß Vorschriften der
   GewO 1994 (nicht modelliert); `nein` heißt nur, dass § 10 nicht greift.
7. **Verweis in § 7 Abs 1:** Der Text lautet „und die Veranstaltung nicht gemäß § 21 verboten ist“. § 21 regelt
   feuerpolizeiliche Vorschriften und verbietet keine Veranstaltung; verbotene Veranstaltungen stehen in § 22. Das Modell liest
   den Verweis als Verweis auf § 22 (**Lesart** gegen den Wortlaut, mutmaßlicher Verweisfehler). Ein Verstoß gegen § 21 ist nach
   § 30 Abs 1 lit h strafbar.

## Befunde

* Eine Schweizer Bewilligung befreit nach § 6 Abs 5 nicht: Er nennt nur Bewilligungen anderer österreichischer
  Bundesländer und gleichwertige Bewilligungen aus der Europäischen Union oder dem Europäischen Wirtschaftsraum, während für den Wohnsitz (§ 6 Abs 1 lit b) auch die Schweiz genügt.

## Nicht modelliert

* § 5 (Arten und Inhalt der Bewilligung), § 9 (sinngemäße GewO-Vorschriften), § 11 (Anhörung und Verständigung).
* § 7 Abs 2 (Beispiel für Bedenken aus Gründen der Sittlichkeit): in der Wertung `bedenken`.
* § 6 Abs 5 Satz 3 (Bestätigung der Gleichwertigkeit), § 8 Abs 1 und 2 lit a (Angaben und Urkunden).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6 bis 8, 10 und 12 Salzburger Veranstaltungsgesetz 2026 | `zuverlaessigkeit_grenzen`, `sbgvag_fuenf_jahre_grenze`, `beginn_erst_nach_rechtskraft`

namespace AustrianLawLean.SbgVAG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.SbgVAG.Anmeldung (geltungsbeginn)

/-- § 4 Abs 1: Bewilligungspflicht bei Umherziehen, betriebstechnischen Einrichtungen und Gefahrgeeignetheit. -/
def bewilligungspflichtig (tag : Datum) (imUmherziehen betriebstechnischeEinrichtungen : Bool) (gefahrgeeignet : Wertung) :
    Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (if imUmherziehen && betriebstechnischeEinrichtungen then gefahrgeeignet else .nein)
  else none

/-- Eine rechtskräftige Verurteilung eines ordentlichen Gerichts (§ 6 Abs 3 lit a). -/
structure Verurteilung where
  /-- Freiheitsstrafe: volle Monate und zusätzliche Tage. -/
  monate : Nat
  /-- Weniger als ein Monat (die Eingabe ist in Monate und Resttage zerlegt). -/
  tage : Nat
  /-- Geldstrafe in Tagessätzen. -/
  tagessaetze : Nat
  /-- Liegen die Voraussetzungen für Tilgung oder Auskunftsbeschränkung vor? -/
  tilgungOderBeschraenkung : Bool
  deriving Repr

/-- § 6 Abs 3 lit a: mehr als drei Monate Freiheitsstrafe oder mehr als 180 Tagessätze, ohne Tilgung oder Beschränkung. -/
def Verurteilung.schaedlich (v : Verurteilung) : Bool :=
  !v.tilgungOderBeschraenkung && (decide (3 < v.monate) || (v.monate == 3 && decide (0 < v.tage)) || decide (180 < v.tagessaetze))

/-- Gebiete der Übertretungen in § 6 Abs 3 lit b. -/
inductive Gebiet where
  | jugendschutz
  | veranstaltungsrecht
  | tierschutz
  | andere
  deriving DecidableEq, Repr

/-- Eine Bestrafung durch Behörde oder Verwaltungsgericht. -/
structure Bestrafung where
  gebiet : Gebiet
  tag : Datum
  deriving Repr

/-- Zählt die Bestrafung nach dem Gebiet? Tierschutz nur bei Zirkusveranstaltungen. -/
def Bestrafung.einschlaegig (b : Bestrafung) (zirkus : Bool) : Bool :=
  match b.gebiet with
  | .jugendschutz | .veranstaltungsrecht => true
  | .tierschutz => zirkus
  | .andere => false

/-- § 6 Abs 3 lit b: mehr als eine einschlägige Bestrafung in den letzten fünf Jahren vor `heute`. `.offen`, wenn es von einer
Bestrafung genau am Tag fünf Jahre vorher abhängt. -/
def mehrAlsEinmalBestraft (heute : Datum) (zirkus : Bool) (bs : List Bestrafung) : Wertung :=
  let grenze : Datum := { heute with jahr := heute.jahr - 5 }
  -- Am 29. Februar gibt es den Tag fünf Jahre vorher nicht: Auch der 28. Februar bleibt offen.
  let grenzeFrueh : Datum := if heute.monat == 2 && heute.tag == 29 then { grenze with tag := 28 } else grenze
  let sicher := bs.countP (fun b => b.einschlaegig zirkus && Datum.lt grenze b.tag && Datum.le b.tag heute)
  let moeglich := bs.countP (fun b => b.einschlaegig zirkus && Datum.le grenzeFrueh b.tag && Datum.le b.tag heute)
  if 2 ≤ sicher then .ja else if 2 ≤ moeglich then .offen else .nein

/-- § 6 Abs 3: Fehlt die Zuverlässigkeit nach lit a oder lit b? `.nein` heißt nur: nicht nach Abs 3. -/
def unzuverlaessigNachAbs3 (heute : Datum) (zirkus : Bool) (vs : List Verurteilung) (bs : List Bestrafung) : Wertung :=
  Wertung.oder (Wertung.ofBool (vs.any Verurteilung.schaedlich)) (mehrAlsEinmalBestraft heute zirkus bs)

/-- Angaben zu einer natürlichen Person (§ 6 Abs 1, 6). -/
structure Person where
  eigenberechtigt : Bool
  /-- Wohnsitz in einem Mitgliedstaat der EU, einem EWR-Vertragsstaat oder der Schweiz. -/
  wohnsitzEwrOderSchweiz : Bool
  /-- Zustellung bei Verwaltungsstrafen durch Übereinkommen sichergestellt. -/
  zustellungGesichert : Bool
  zirkus : Bool
  verurteilungen : List Verurteilung
  bestrafungen : List Bestrafung
  /-- Ist die Person eine ausländische natürliche Person? -/
  auslaender : Bool
  /-- Voraussetzungen des § 14 GewO 1994, sinngemäß (nur bei Ausländern, § 6 Abs 6). -/
  gewo14 : Wertung := .offen
  /-- Die Zuverlässigkeit nach der übrigen Beurteilung (§ 6 Abs 1 lit c). -/
  sonstZuverlaessig : Wertung := .offen
  deriving Repr

/-- § 6 Abs 1 und 6: Erfüllt die natürliche Person die persönlichen Voraussetzungen? `.ja` heißt nur das; § 7 ist gesondert. -/
def persoenlich (heute : Datum) (p : Person) : Option Wertung :=
  if Datum.le geltungsbeginn heute then
    some (if !p.eigenberechtigt || !(p.wohnsitzEwrOderSchweiz || p.zustellungGesichert) then .nein
      else Wertung.und (Wertung.und (Wertung.nicht (unzuverlaessigNachAbs3 heute p.zirkus p.verurteilungen p.bestrafungen))
        p.sonstZuverlaessig) (if p.auslaender then p.gewo14 else .ja))
  else none

/-- § 6 Abs 2: juristische Person oder eingetragene Personengesellschaft. Jede zur Vertretung nach außen befugte Person muss die
Voraussetzungen erfüllen. Ohne Vertreter `none`. -/
def juristisch (heute : Datum) (vertreter : List Person) : Option Wertung :=
  if vertreter.isEmpty || !Datum.le geltungsbeginn heute then none
  else some (vertreter.foldr (fun p w => Wertung.und ((persoenlich heute p).getD .offen) w) .ja)

/-- § 6 Abs 5: Ist neben einer vorhandenen Bewilligung eine eigene Salzburger Bewilligung erforderlich? Voraussetzung ist, dass die
Veranstaltung nach § 4 Abs 1 bewilligungspflichtig ist (`bewilligungspflichtig`, das Ergebnis von `bewilligungspflichtig`); sonst
ist keine erforderlich. `anderesBundesland`: Bewilligung eines anderen österreichischen Landes; `ewr`: Bewilligung eines EU- oder EWR-Staates, `gleichwertig` die Wertung dazu. -/
def gesonderteBewilligungNoetig (tag : Datum) (bewilligungspflichtig : Wertung) (anderesBundesland ewr : Bool)
    (gleichwertig : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (Wertung.und bewilligungspflichtig
      (if anderesBundesland then .nein else if ewr then Wertung.nicht gleichwertig else .ja))
  else none

/-- Ergebnis der besonderen Voraussetzungen (§ 7). -/
structure Auflagen where
  /-- Steht Abs 1 der Verleihung nicht entgegen? `.ja` heißt nur das; die übrigen Voraussetzungen (§§ 6, 8) sind nicht geprüft. -/
  nichtNachAbs1Gehindert : Wertung
  /-- Ist eine Haftpflichtversicherung vorzuschreiben (Abs 3 Satz 1)? -/
  versicherungVorzuschreiben : Wertung
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 3: keine Bedenken aus Ruhe, Ordnung, Sicherheit und Sittlichkeit, kein Verbot (§ 22, Annahme 7: der Text nennt
§ 21); Versicherung bei besonderer Unfallgefahr. -/
def besondere (tag : Datum) (bedenken verboten unfallgefahr : Wertung) : Option Auflagen :=
  if Datum.le geltungsbeginn tag then
    some { nichtNachAbs1Gehindert := Wertung.und (Wertung.nicht bedenken) (Wertung.nicht verboten),
           versicherungVorzuschreiben := unfallgefahr }
  else none

/-- § 7 Abs 3 Satz 2: Ist die Versicherung vorgeschrieben und besteht nicht aufrecht, darf die Veranstaltung nicht abgehalten werden.
`false` heißt nur: nicht deswegen. -/
def versicherungSperre (vorgeschrieben aufrecht : Bool) : Bool := vorgeschrieben && !aufrecht

/-- § 8 Abs 2 lit b und c: Sind die Nachweise am Antragstag nicht zu alt? `firmenbuch` ist `none` bei natürlichen Personen (lit c
gilt nur für juristische Personen und Personengesellschaften). -/
def nachweiseFrisch (antrag strafregister : Datum) (juristischePerson : Bool) (firmenbuch : Option Datum) : Option Bool :=
  if Datum.le geltungsbeginn antrag then
    some (Datum.le antrag (Datum.plusMonate strafregister 3) &&
      (!juristischePerson || (match firmenbuch with
        | some f => Datum.le antrag (Datum.plusMonate f 6)
        | none => false)))
  else none

/-- § 6 Abs 4: letzter Tag der dreimonatigen Entscheidungsfrist (verschoben nach § 33 Abs 2 AVG, Annahme 5). -/
def entscheidungBis (antrag : Datum) : Option Datum :=
  if Datum.le geltungsbeginn antrag then some (fristendeAvg33 (Datum.plusMonate antrag 3)) else none

/-- Die besonderen Entziehungsgründe des § 10. -/
structure Entzug where
  /-- lit a: Voraussetzungen nachträglich weggefallen. -/
  voraussetzungWeggefallen : Wertung
  /-- lit a: Bedingungen oder Auflagen nicht innerhalb der gesetzten Frist eingehalten. -/
  auflageNachFristNichtErfuellt : Wertung
  /-- lit b: Missbrauch zu unsittlichen Handlungen, verbotenen, nicht bewilligten oder nicht angemeldeten Veranstaltungen oder sonst. -/
  missbrauch : Wertung
  /-- lit c: Mängel der Stätte, die dem Gesetz oder einer Verordnung widersprechen. -/
  maengel : Wertung
  /-- lit c: aus Verschulden der veranstaltenden Person. -/
  verschulden : Wertung
  /-- lit c: nicht innerhalb der gesetzten Frist behoben. -/
  nichtBehoben : Wertung
  deriving Repr

/-- § 10: Muss die Landesregierung die Bewilligung entziehen? -/
def entziehungNachParagraf10 (e : Entzug) : Wertung :=
  Wertung.oder (Wertung.oder e.voraussetzungWeggefallen e.auflageNachFristNichtErfuellt)
    (Wertung.oder e.missbrauch (Wertung.und (Wertung.und e.maengel e.verschulden) e.nichtBehoben))

/-- § 12: Steht § 12 dem Beginn nicht entgegen? `rechtskraftTag` ist der Tag der rechtskräftigen Verleihung. Vorausgesetzt ist, dass die Veranstaltung nach § 4
bewilligungspflichtig ist und keine nach § 6 Abs 5 anerkannte Bewilligung vorliegt. `false` heißt:
verboten; `true` heißt nur: nicht wegen § 12 verboten. -/
def beginnNichtGehindert (beginn : Datum) (rechtskraftTag : Option Datum) : Option Bool :=
  if Datum.le geltungsbeginn beginn then
    some (match rechtskraftTag with
      | some r => Datum.le r beginn
      | none => false)
  else none

/-! ## Beispiele und Sätze -/

/-- Der Tag der Beispiele. -/
def heute : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Eine Person ohne Vorstrafen und ohne Bedenken. -/
def beispielPerson : Person :=
  { eigenberechtigt := true, wohnsitzEwrOderSchweiz := true, zustellungGesichert := false, zirkus := false,
    verurteilungen := [], bestrafungen := [], auslaender := false, sonstZuverlaessig := .ja }

/-- § 4: nur Umherziehen mit betriebstechnischen Einrichtungen und Gefahr braucht die Bewilligung. -/
theorem sbgvag_bewilligungspflicht_faelle :
    bewilligungspflichtig heute true true .ja = some .ja ∧
    bewilligungspflichtig heute false true .ja = some .nein ∧
    bewilligungspflichtig heute true false .ja = some .nein ∧
    bewilligungspflichtig heute true true .offen = some .offen ∧
    bewilligungspflichtig { jahr := 2026, monat := 4, tag := 30 } true true .ja = none := by
  decide +kernel

/-- § 6 Abs 3 lit a an den Grenzen: drei Monate und 180 Tagessätze genügen nicht, ein Tag mehr oder 181 Tagessätze schon; bei
Tilgung oder Beschränkung schadet keine Verurteilung. -/
theorem zuverlaessigkeit_grenzen :
    (Verurteilung.mk 3 0 0 false).schaedlich = false ∧ (Verurteilung.mk 3 1 0 false).schaedlich = true ∧
    (Verurteilung.mk 4 0 0 false).schaedlich = true ∧ (Verurteilung.mk 0 0 180 false).schaedlich = false ∧
    (Verurteilung.mk 0 0 181 false).schaedlich = true ∧ (Verurteilung.mk 12 0 0 true).schaedlich = false := by
  decide

/-- § 6 Abs 3 lit b: eine Bestrafung genügt nicht, zwei schon; genau fünf Jahre zurück ist offen, ein Tag länger zählt nicht;
Tierschutz zählt nur beim Zirkus. -/
theorem sbgvag_fuenf_jahre_grenze :
    mehrAlsEinmalBestraft heute false [⟨.jugendschutz, ⟨2025, 1, 10⟩⟩] = .nein ∧
    mehrAlsEinmalBestraft heute false [⟨.jugendschutz, ⟨2025, 1, 10⟩⟩, ⟨.veranstaltungsrecht, ⟨2022, 6, 16⟩⟩] = .ja ∧
    mehrAlsEinmalBestraft heute false [⟨.jugendschutz, ⟨2025, 1, 10⟩⟩, ⟨.veranstaltungsrecht, ⟨2022, 6, 15⟩⟩] = .offen ∧
    mehrAlsEinmalBestraft heute false [⟨.jugendschutz, ⟨2025, 1, 10⟩⟩, ⟨.veranstaltungsrecht, ⟨2022, 6, 14⟩⟩] = .nein ∧
    mehrAlsEinmalBestraft heute false [⟨.jugendschutz, ⟨2025, 1, 10⟩⟩, ⟨.tierschutz, ⟨2025, 2, 10⟩⟩] = .nein ∧
    mehrAlsEinmalBestraft heute true [⟨.jugendschutz, ⟨2025, 1, 10⟩⟩, ⟨.tierschutz, ⟨2025, 2, 10⟩⟩] = .ja ∧
    mehrAlsEinmalBestraft heute false [⟨.andere, ⟨2025, 1, 10⟩⟩, ⟨.andere, ⟨2025, 2, 10⟩⟩] = .nein := by
  decide +kernel

/-- § 6 Abs 1 und 2: die Muster-Person wird bewilligt; ohne Eigenberechtigung, ohne Wohnsitz und Zustellung oder mit einer
schädlichen Verurteilung nicht; für eine juristische Person zählt jeder Vertreter. -/
theorem sbgvag_persoenliche_voraussetzungen :
    persoenlich heute beispielPerson = some .ja ∧
    persoenlich heute { beispielPerson with eigenberechtigt := false } = some .nein ∧
    persoenlich heute { beispielPerson with wohnsitzEwrOderSchweiz := false } = some .nein ∧
    persoenlich heute { beispielPerson with wohnsitzEwrOderSchweiz := false, zustellungGesichert := true } = some .ja ∧
    persoenlich heute { beispielPerson with verurteilungen := [⟨6, 0, 0, false⟩] } = some .nein ∧
    persoenlich heute { beispielPerson with auslaender := true } = some .offen ∧
    juristisch heute [beispielPerson, { beispielPerson with eigenberechtigt := false }] = some .nein ∧
    juristisch heute [beispielPerson] = some .ja ∧
    juristisch heute [] = none := by
  decide +kernel

/-- § 6 Abs 5: Bewilligung eines anderen Landes befreit; eine EWR-Bewilligung nur, wenn gleichwertig; ohne Bewilligungspflicht
nach § 4 ist keine nötig. -/
theorem fremde_bewilligung :
    gesonderteBewilligungNoetig heute .ja true false .nein = some .nein ∧
    gesonderteBewilligungNoetig heute .ja false true .ja = some .nein ∧
    gesonderteBewilligungNoetig heute .ja false true .nein = some .ja ∧
    gesonderteBewilligungNoetig heute .ja false false .ja = some .ja ∧
    gesonderteBewilligungNoetig heute .nein false false .ja = some .nein ∧
    gesonderteBewilligungNoetig heute .offen false false .ja = some .offen ∧
    gesonderteBewilligungNoetig heute .offen true false .ja = some .nein := by
  decide +kernel

/-- § 7: Bedenken oder Verbot stehen der Verleihung entgegen; die Versicherung sperrt nur, wenn sie vorgeschrieben ist und fehlt. -/
theorem besondere_voraussetzungen :
    besondere heute .nein .nein .ja = some ⟨.ja, .ja⟩ ∧ besondere heute .ja .nein .nein = some ⟨.nein, .nein⟩ ∧
    besondere heute .nein .ja .nein = some ⟨.nein, .nein⟩ ∧ besondere heute .offen .nein .nein = some ⟨.offen, .nein⟩ ∧
    versicherungSperre true false = true ∧ versicherungSperre true true = false ∧ versicherungSperre false false = false := by
  decide +kernel

/-- § 8 Abs 2: genau drei bzw. sechs Monate alt ist nicht zu alt, ein Tag mehr schon; ohne Firmenbuchauszug fehlt bei
juristischen Personen ein Nachweis. -/
theorem nachweise_grenze :
    nachweiseFrisch ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ false none = some true ∧
    nachweiseFrisch ⟨2027, 6, 16⟩ ⟨2027, 3, 15⟩ false none = some false ∧
    nachweiseFrisch ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ true (some ⟨2026, 12, 15⟩) = some true ∧
    nachweiseFrisch ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ true (some ⟨2026, 12, 14⟩) = some false ∧
    nachweiseFrisch ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ true none = some false := by
  decide +kernel

/-- § 6 Abs 4: Antrag am 15. März 2027, Fristende 15. Juni 2027 (Dienstag); Antrag am 12. März 2027, das rechnerische Ende
12. Juni ist ein Samstag und rückt auf Montag, den 14. Juni. -/
theorem sbgvag_entscheidungsfrist_beispiele :
    entscheidungBis ⟨2027, 3, 15⟩ = some ⟨2027, 6, 15⟩ ∧ entscheidungBis ⟨2027, 3, 12⟩ = some ⟨2027, 6, 14⟩ := by
  decide +kernel

/-- § 10: Mängel führen nur mit Verschulden und unterbliebener Behebung zur Entziehung; ein offenes Verschulden bleibt offen. -/
theorem sbgvag_entzug_faelle :
    entziehungNachParagraf10 ⟨.nein, .nein, .nein, .ja, .ja, .ja⟩ = .ja ∧
    entziehungNachParagraf10 ⟨.nein, .nein, .nein, .ja, .nein, .ja⟩ = .nein ∧
    entziehungNachParagraf10 ⟨.nein, .nein, .nein, .ja, .offen, .ja⟩ = .offen ∧
    entziehungNachParagraf10 ⟨.nein, .nein, .nein, .ja, .ja, .nein⟩ = .nein ∧
    entziehungNachParagraf10 ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧
    entziehungNachParagraf10 ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ = .ja ∧
    entziehungNachParagraf10 ⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ = .ja ∧
    entziehungNachParagraf10 ⟨.nein, .nein, .nein, .nein, .ja, .ja⟩ = .nein := by
  decide

/-- § 12 am Tag der Rechtskraft und davor. -/
theorem beginn_erst_nach_rechtskraft :
    beginnNichtGehindert heute (some heute) = some true ∧ beginnNichtGehindert heute (some ⟨2027, 6, 16⟩) = some false ∧
    beginnNichtGehindert heute none = some false ∧ beginnNichtGehindert ⟨2026, 4, 30⟩ (some ⟨2026, 1, 1⟩) = none := by
  decide +kernel

/-- Am ersten Tag der Geltung, dem 1. Mai 2026, wird schon geantwortet. -/
example : gesonderteBewilligungNoetig geltungsbeginn .ja false false .ja = some .ja ∧
    besondere geltungsbeginn .nein .nein .nein = some ⟨.ja, .nein⟩ ∧ beginnNichtGehindert geltungsbeginn none = some false := by
  decide +kernel

end AustrianLawLean.SbgVAG.Bewilligung
