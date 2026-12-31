import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Aufbewahrung, Anzeige, Verschwiegenheit, Auskunft (§§ 5, 5a, 6, 7, 60)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer `20001744`, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 5 (`NOR40027446`), § 5a (`NOR40218018`), § 6 (`NOR40218017`), § 7 (`NOR40027448`),
§ 60 (`NOR40027501`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 5 Abs 3**: „Die Aufzeichnungen gemäß Abs. 1 sind durch die Einrichtungen gemäß § 23 Abs. 1 mindestens zehn Jahre aufzubewahren.“
* **§ 60**: „Aufzeichnungen von Sanitätern über die von ihnen bis zum Ablauf des 31. Dezember 2011 zu dokumentierenden gesetzten
  sanitätsdienstlichen Maßnahmen gemäß § 5 sind abweichend von § 5 Abs. 3 mindestens sieben Jahre aufzubewahren.“
* **§ 5a Abs 1**: „Sanitäter sind zur Anzeige an die Kriminalpolizei oder die Staatsanwaltschaft verpflichtet, wenn sich in Ausübung der
  beruflichen Tätigkeit der begründete Verdacht ergibt, dass durch eine gerichtlich strafbare Handlung 1. der Tod, eine schwere
  Körperverletzung oder eine Vergewaltigung herbeigeführt wurde oder 2. Kinder oder Jugendliche misshandelt, gequält, vernachlässigt oder
  sexuell missbraucht werden oder worden sind oder 3. nicht handlungs- oder entscheidungsfähige oder wegen Gebrechlichkeit, Krankheit oder
  einer geistigen Behinderung wehrlose Volljährige misshandelt, gequält, vernachlässigt oder sexuell missbraucht werden oder worden sind.“
* **§ 5a Abs 2**: „Eine Pflicht zur Anzeige nach Abs. 1 besteht nicht, wenn 1. die Anzeige dem ausdrücklichen Willen des volljährigen
  handlungs- oder entscheidungsfähigen Patienten widersprechen würde, sofern keine unmittelbare Gefahr für diese oder eine andere Person
  besteht, oder 2. die Anzeige im konkreten Fall die berufliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit eines persönlichen
  Vertrauensverhältnisses bedarf, sofern nicht eine unmittelbare Gefahr für diese oder eine andere Person besteht, oder 3. der Sanitäter eine
  entsprechende Meldung an die Einrichtung gemäß § 23, in der er tätig ist, erstattet hat und durch diese eine Anzeige an die Kriminalpolizei
  oder die Staatsanwaltschaft erfolgt ist.“
* **§ 5a Abs 3**: „Weiters kann in Fällen des Abs. 1 Z 2 die Anzeige unterbleiben, wenn sich der Verdacht gegen einen Angehörigen (§ 72
  Strafgesetzbuch – StGB, BGBl. Nr. 60/1974) richtet, sofern dies das Wohl des Kindes oder Jugendlichen erfordert und eine Mitteilung an die
  Kinder- und Jugendhilfeträger und gegebenenfalls eine Einbeziehung einer Kinderschutzeinrichtung an einer Krankenanstalt erfolgt.“
* **§ 6 Abs 1**: „Sanitäter sind zur Verschwiegenheit über alle ihnen in Ausübung ihrer Tätigkeit anvertrauten oder bekannt gewordenen
  Geheimnisse verpflichtet.“
* **§ 6 Abs 2**: „Die Verschwiegenheitspflicht besteht nicht, wenn 1. nach gesetzlichen Vorschriften eine Meldung über den Gesundheitszustand
  bestimmter Personen vorgeschrieben ist, 2. Mitteilungen oder Befunde an die Sozialversicherungsträger und Krankenfürsorgeanstalten oder
  sonstige Kostenträger zur Wahrnehmung der diesen übertragenen Aufgaben erforderlich sind, 3. der durch die Offenbarung des Geheimnisses
  Betroffene den Sanitäter von der Geheimhaltung entbunden hat oder 4. die Offenbarung des Geheimnisses nach Art und Inhalt zum Schutz
  höherwertiger Interessen der öffentlichen Gesundheitspflege oder der Rechtspflege unbedingt erforderlich ist.“
* **§ 6 Abs 3**: „Weiters besteht die Verschwiegenheitspflicht nicht, soweit der Sanitäter 1. der Anzeigepflicht gemäß § 5a oder 2. der
  Mitteilungspflicht gemäß § 37 Bundes-Kinder- und Jugendhilfegesetz 2013 (B-KJHG 2013), BGBl. I Nr. 69/2013, nachkommt.“
* **§ 7 Abs 1**: Auskunft an „1. den betroffenen Patienten oder den betreuten Personen, 2. deren gesetzlichen Vertretern oder 3. Personen,
  die von den betroffenen Patienten oder betreuten Personen als auskunftsberechtigt benannt wurden“.
* **§ 7 Abs 2**: „Sie haben anderen Angehörigen der Gesundheitsberufe, die die betroffenen Personen betreuen, behandeln oder pflegen, die für
  die Betreuung, Behandlung oder Pflege erforderlichen Auskünfte zu erteilen.“

## Geltungsbeginn

§ 5a und § 6 Abs 3 gelten in der Fassung seit dem 30. Oktober 2019; für frühere Tage geben die Funktionen zu Anzeige und
Verschwiegenheit `none`. Die Aufbewahrungsfristen der §§ 5 und 60 gelten seit dem 1. Juli 2002; § 60 betrifft Maßnahmen bis 31. 12. 2011.

## Lesarten

* **Die Ausnahmen des § 5a Abs 2** gelten je Ziffer unabhängig. Abs 2 Z 1 und Z 2 enden bei unmittelbarer Gefahr („sofern“ … „besteht“), Z 3 nicht.
  Abs 2 Z 1 setzt einen volljährigen und handlungs- oder entscheidungsfähigen Patienten voraus.
* **§ 5a Abs 3 ist „kann“:** `darfUnterbleiben`, keine Pflicht zu schweigen. „gegebenenfalls“ (Kinderschutzeinrichtung) ist keine eigene Eingabe.
* **§ 6 Abs 3:** nachkommt = die Anzeige- bzw. Mitteilungspflicht besteht und wird erfüllt; die Eingabe sagt nur, ob offengelegt wird, um
  sie zu erfüllen.
* **§ 5a Abs 3 neben Z 1 oder 3:** Trifft der Verdacht zugleich Z 1 oder Z 3, sagt der Text nicht, ob die Anzeige unterbleiben darf; das
  Ergebnis ist `offen`.
* **§ 5a Abs 1:** „in Ausübung der beruflichen Tätigkeit“ ist eine Wertung des Aufrufers; ob ein ehrenamtlicher Einsatz darunterfällt, sagt der
  Text nicht.
* **§ 6 Abs 2 Z 4** ist eine Interessenabwägung und als Wertung geführt.

## Rechtsprechung

* **LVwG Niederösterreich 7. 7. 2026, LVwG-S-1187/001-2025** (ECLI:AT:LVWGNI:2026:LVwG.S.1187.001.2025, zu § 6 SanG): »Es besteht in § 6 SanG eine Regel-Ausnahme-Systematik und es ist daher davon auszugehen, dass das Vorliegen der Voraussetzungen für eine im Einzelfall gerechtfertigte Durchbrechung der Verschwiegenheitspflicht im Wege einer Interessenabwägung streng zu prüfen ist.«
* Abfragen am 30. 12. 2026 unter ‚SanG‘ (VwGH 3 Rechtssätze, LVwG 12 Treffer, davon 10 gezeigt, Justiz 0): darin nichts zu §§ 5, 5a, 7 und 60.

## Befunde

* **Bei unmittelbarer Gefahr befreit der Wille des Patienten nicht von der Anzeige** (gezeigt für den Fall der Z 1 ohne andere Ausnahmen) (`gefahr_hebt_willen_auf`).
* **Aufzeichnungen ab 2012 sind zehn, ältere sieben Jahre aufzubewahren** (§ 60, Mindestdauer; `sang_aufbewahrung_grenze`, ausgewiesen).

## Nicht modelliert

* **§ 5 Abs 1 und 2** (Dokumentation, Einsicht und Kopien). § 7 Abs 1 und 2 stehen als Gründe zur Offenlegung in `offenlegungZulaessig`; die Einsicht nach § 5 Abs 2 ist nicht modelliert.
* **Sonstige Anzeige- und Mitteilungspflichten** (§ 37 B-KJHG selbst, § 80 StPO) und die Strafbarkeit (§ 53, in `SanG.Strafen`).
* **Beginn und Ende der Aufbewahrungsfrist:** Der Text nennt die Dauer, nicht den Beginn.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p5/abs1: Dokumentationspflicht ohne Frist oder Betrag; Inhalt der Aufzeichnungen ist Tatfrage.
* @nicht-modelliert p5/abs2: Einsicht und Kopien: Anspruch mit Kostenfolge, in diesem Paket nicht aufgenommen.
* @nicht-modelliert p6/abs1: Grundsatz der Verschwiegenheit; das Modell prüft nur, wann offengelegt werden darf (`offenlegungZulaessig`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5 Abs 3, 5a, 6, 7, 60 SanG (Anzeige, Verschwiegenheit) | `gefahr_hebt_willen_auf`

namespace AustrianLawLean.SanG.Pflichten

open AustrianLawLean.Grundlagen

/-- § 5 Abs 3 und § 60: Mindestdauer der Aufbewahrung in Jahren, je nach Tag der Maßnahme.

@key p5/abs3
@key p60 -/
def aufbewahrungJahre (massnahme : Datum) : Option Nat :=
  if Datum.lt massnahme ⟨2002, 7, 1⟩ then none
  else if Datum.le massnahme ⟨2011, 12, 31⟩ then some 7
  else some 10

/-- Umstände der §§ 5a Abs 1 bis 3. Die drei Ziffern des Abs 1 können zugleich vorliegen. -/
structure Lage where
  /-- Z 1: Durch eine gerichtlich strafbare Handlung wurde der Tod, eine schwere Körperverletzung oder eine Vergewaltigung herbeigeführt. -/
  schwereFolge : Bool
  /-- Z 2: Durch eine gerichtlich strafbare Handlung werden oder wurden Kinder oder Jugendliche misshandelt, gequält, vernachlässigt oder
  sexuell missbraucht. -/
  kinderJugendliche : Bool
  /-- Z 3: Durch eine gerichtlich strafbare Handlung werden oder wurden nicht handlungs- oder entscheidungsfähige oder wehrlose Volljährige
  misshandelt, gequält, vernachlässigt oder sexuell missbraucht. -/
  wehrloseVolljaehrige : Bool
  /-- Ist der Verdacht begründet (§ 5a Abs 1)? -/
  begruendet : Wertung.Wertung
  /-- „in Ausübung der beruflichen Tätigkeit“ (ob ein ehrenamtlicher Einsatz darunterfällt, sagt der Text nicht). -/
  inBeruflicherTaetigkeit : Wertung.Wertung
  /-- Patient ist volljährig und handlungs- oder entscheidungsfähig. -/
  patientVolljaehrigFaehig : Bool
  anzeigeGegenAusdruecklichenWillen : Bool
  unmittelbareGefahr : Wertung.Wertung
  /-- Würde die Anzeige die auf Vertrauen beruhende Tätigkeit beeinträchtigen? -/
  vertrauensverhaeltnisBeeintraechtigt : Wertung.Wertung
  meldungAnEinrichtung : Bool
  einrichtungHatAngezeigt : Bool
  verdaechtigerAngehoeriger : Bool
  kindeswohlErfordert : Wertung.Wertung
  mitteilungAnKinderUndJugendhilfe : Bool

/-- Folge für die Anzeige. -/
inductive Anzeige where
  | pflicht
  | keinePflicht
  | darfUnterbleiben
  | offen
  deriving DecidableEq, Repr

/-- Ausnahmen des § 5a Abs 2 (feststehend: `.ja`).

@key p5a/abs2 -/
def ausnahmeAbs2 (l : Lage) : Wertung.Wertung :=
  let keineGefahr := Wertung.Wertung.nicht l.unmittelbareGefahr
  Wertung.Wertung.oder
    (Wertung.Wertung.oder
      (Wertung.Wertung.und (Wertung.Wertung.ofBool (l.patientVolljaehrigFaehig && l.anzeigeGegenAusdruecklichenWillen)) keineGefahr)
      (Wertung.Wertung.und l.vertrauensverhaeltnisBeeintraechtigt keineGefahr))
    (Wertung.Wertung.ofBool (l.meldungAnEinrichtung && l.einrichtungHatAngezeigt))

/-- § 5a Abs 3: nur bei Verdacht nach Z 2. Liegt zugleich ein Fall der Z 1 oder 3 vor, ist offen, ob die Anzeige
unterbleiben darf.

@key p5a/abs3 -/
def unterbleibenAbs3 (l : Lage) : Wertung.Wertung :=
  let kern := Wertung.Wertung.und
    (Wertung.Wertung.ofBool (l.kinderJugendliche && l.verdaechtigerAngehoeriger && l.mitteilungAnKinderUndJugendhilfe))
    l.kindeswohlErfordert
  if (l.schwereFolge || l.wehrloseVolljaehrige) && kern ≠ .nein then .offen else kern

/-- § 5a: Anzeigepflicht. Seit 30. Oktober 2019.

@key p5a/abs1 -/
def anzeigepflicht (stichtag : Datum) (l : Lage) : Option Anzeige :=
  if Datum.lt stichtag ⟨2019, 10, 30⟩ then none
  else some <|
    if !(l.schwereFolge || l.kinderJugendliche || l.wehrloseVolljaehrige) || l.begruendet = .nein || l.inBeruflicherTaetigkeit = .nein then .keinePflicht
    else match ausnahmeAbs2 l with
      | .ja => .keinePflicht
      | a =>
        match unterbleibenAbs3 l with
        | .ja => .darfUnterbleiben
        | u => if l.begruendet = .ja && l.inBeruflicherTaetigkeit = .ja && a = .nein && u = .nein then .pflicht else .offen

/-- § 6 Abs 2 und 3: Gründe, aus denen offengelegt werden darf. -/
structure Offenlegung where
  gesetzlicheMeldung : Bool
  /-- Z 2: an Sozialversicherungsträger und andere Kostenträger, soweit erforderlich. -/
  kostentraegerErforderlich : Wertung.Wertung
  entbunden : Bool
  hoeherwertigeInteressen : Wertung.Wertung
  /-- Offenlegung, um der Anzeigepflicht (§ 5a) oder der Mitteilungspflicht (§ 37 B-KJHG) nachzukommen. -/
  anzeigeOderMitteilung : Bool
  /-- § 7 Abs 2: für die Betreuung, Behandlung oder Pflege erforderliche Auskunft an andere Gesundheitsberufe. -/
  gesundheitsberufErforderlich : Wertung.Wertung
  /-- § 7 Abs 1: Auskunft an den Patienten, dessen gesetzliche Vertretung oder eine vom Patienten als auskunftsberechtigt benannte Person. -/
  auskunftNachAbs1 : Bool

/-- § 6 und § 7: Darf offengelegt werden? `ja` = ja. `none` vor dem 30. Oktober 2019 (Abs 3 lautete anders).

@key p6/abs2
@key p6/abs3
@key p7/abs2 -/
def offenlegungZulaessig (stichtag : Datum) (o : Offenlegung) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2019, 10, 30⟩ then none
  else some <| Wertung.Wertung.oder
    (Wertung.Wertung.oder (Wertung.Wertung.ofBool (o.gesetzlicheMeldung || o.entbunden || o.anzeigeOderMitteilung || o.auskunftNachAbs1))
      o.hoeherwertigeInteressen)
    (Wertung.Wertung.oder o.kostentraegerErforderlich o.gesundheitsberufErforderlich)

/-- § 7 Abs 1: Wer hat Anspruch auf Auskunft über die gesetzten Maßnahmen? Andere Personen sind nicht geregelt. -/
inductive Anfragende where
  | patient
  | gesetzlicheVertretung
  | benanntePerson
  | andere
  deriving DecidableEq, Repr

/-- § 7 Abs 1. `none` für andere Personen: der Absatz nennt sie nicht (für Gesundheitsberufe siehe Abs 2).

@key p7/abs1 -/
def auskunftsberechtigt : Anfragende → Option Bool
  | .andere => none
  | _ => some true

/-! ## Beispiele an beiden Seiten der Grenzen -/

/-- Muster: Verdacht an einem Kind, begründet, keine Ausnahme. -/
def beispielKind : Lage :=
  ⟨false, true, false, .ja, .ja, false, false, .nein, .nein, false, false, false, .nein, false⟩

example : anzeigepflicht ⟨2027, 1, 1⟩ beispielKind = some .pflicht := by decide
example : anzeigepflicht ⟨2019, 10, 29⟩ beispielKind = none := by decide
example : anzeigepflicht ⟨2019, 10, 30⟩ beispielKind = some .pflicht := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩ { beispielKind with kinderJugendliche := false } = some .keinePflicht := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩ { beispielKind with begruendet := .offen } = some .offen := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩ { beispielKind with inBeruflicherTaetigkeit := .offen } = some .offen := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩ { beispielKind with vertrauensverhaeltnisBeeintraechtigt := .ja } = some .keinePflicht := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩
    { beispielKind with vertrauensverhaeltnisBeeintraechtigt := .ja, unmittelbareGefahr := .ja } = some .pflicht := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩
    { beispielKind with verdaechtigerAngehoeriger := true, kindeswohlErfordert := .ja, mitteilungAnKinderUndJugendhilfe := true } =
      some .darfUnterbleiben := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩ { beispielKind with inBeruflicherTaetigkeit := .nein } = some .keinePflicht := by decide
/-- Zugleich schwere Körperverletzung (Z 1): nicht „darf unterbleiben“. -/
example : anzeigepflicht ⟨2027, 1, 1⟩
    { beispielKind with schwereFolge := true, verdaechtigerAngehoeriger := true, kindeswohlErfordert := .ja,
                        mitteilungAnKinderUndJugendhilfe := true } = some .offen := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩
    { beispielKind with verdaechtigerAngehoeriger := true, kindeswohlErfordert := .ja } = some .pflicht := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩
    { beispielKind with meldungAnEinrichtung := true, einrichtungHatAngezeigt := true } = some .keinePflicht := by decide
example : anzeigepflicht ⟨2027, 1, 1⟩ { beispielKind with meldungAnEinrichtung := true } = some .pflicht := by decide

example : aufbewahrungJahre ⟨2011, 12, 31⟩ = some 7 := by decide
example : aufbewahrungJahre ⟨2012, 1, 1⟩ = some 10 := by decide
example : aufbewahrungJahre ⟨2002, 6, 30⟩ = none := by decide

/-- Muster: kein Ausnahmegrund. -/
def beispielGeheim : Offenlegung := ⟨false, .nein, false, .nein, false, .nein, false⟩

example : offenlegungZulaessig ⟨2027, 1, 1⟩ beispielGeheim = some .nein := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with entbunden := true } = some .ja := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with hoeherwertigeInteressen := .offen } = some .offen := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with gesetzlicheMeldung := true } = some .ja := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with kostentraegerErforderlich := .ja } = some .ja := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with anzeigeOderMitteilung := true } = some .ja := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with gesundheitsberufErforderlich := .ja } = some .ja := by decide
example : offenlegungZulaessig ⟨2027, 1, 1⟩ { beispielGeheim with auskunftNachAbs1 := true } = some .ja := by decide
example : offenlegungZulaessig ⟨2019, 10, 29⟩ { beispielGeheim with entbunden := true } = none := by decide
example : auskunftsberechtigt .patient = some true := by decide
example : auskunftsberechtigt .andere = none := by decide

/-! ## Sätze -/

/-- § 5a Abs 2 Z 1: Besteht unmittelbare Gefahr, befreit der ausdrückliche Wille des Patienten nicht von der Anzeige
(Fall der Z 1, ohne die anderen Ausnahmen). -/
theorem gefahr_hebt_willen_auf (stichtag : Datum) (h : Datum.lt stichtag ⟨2019, 10, 30⟩ = false) (f w : Bool) :
    anzeigepflicht stichtag ⟨true, false, false, .ja, .ja, f, w, .ja, .nein, false, false, false, .nein, false⟩ =
      some .pflicht := by
  cases f <;> cases w <;> simp [anzeigepflicht, h, ausnahmeAbs2, unterbleibenAbs3, Wertung.Wertung.ofBool,
    Wertung.Wertung.oder, Wertung.Wertung.und, Wertung.Wertung.nicht]

example : anzeigepflicht ⟨2027, 1, 1⟩ ⟨true, false, false, .ja, .ja, true, true, .ja, .nein, false, false, false, .nein, false⟩ =
    some .pflicht :=
  gefahr_hebt_willen_auf ⟨2027, 1, 1⟩ (by decide) true true

/-- Ausgewiesen (entfaltet die Definition). § 60: die Grenze zwischen sieben und zehn Jahren liegt am Jahreswechsel 2011/2012. -/
theorem sang_aufbewahrung_grenze (t : Datum) (h1 : Datum.lt t ⟨2002, 7, 1⟩ = false) :
    aufbewahrungJahre t = some (if Datum.le t ⟨2011, 12, 31⟩ then 7 else 10) := by
  unfold aufbewahrungJahre
  cases h2 : Datum.le t ⟨2011, 12, 31⟩ <;> simp [h1]

example : aufbewahrungJahre ⟨2008, 3, 3⟩ = some 7 := sang_aufbewahrung_grenze ⟨2008, 3, 3⟩ (by decide)

end AustrianLawLean.SanG.Pflichten
