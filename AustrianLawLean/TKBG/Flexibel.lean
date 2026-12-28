import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TKBG.Errichtung
import AustrianLawLean.TKBG.Gruppen

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Versuche, alterserweiterte Gruppen, Waldkindergärten (§§ 15, 21, 21a)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), CC BY 4.0.

**Fassung:** § 2 (`LTI40049360`); § 15 (`LTI40047731`, ab 1. September 2022); § 21 (`LTI40051529`, ab 16. November 2024; in den gerechneten Sätzen gleich
wie `LTI40050767`, ab 10. Juli 2024; davor `LTI40047733`, wonach Schulkinder in Kindergartengruppen während des
Kindergartenjahres ‚erst ab 11.30 Uhr‘ aufgenommen werden durften); § 21a (`LTI40047755`, ab 1. September 2022, die einzige
Fassung); § 49 (`LTI40053196`). Die Funktionen mit `stichtag` geben vorher `none`. Die Fassungslisten des RIS
(gespeichert am 28. Dezember 2026) nennen zu §§ 15, 21, 21a und 49 keine spätere Fassung.

§ 15 Abs 2: „Die Landesregierung hat die Genehmigung befristet sowie erforderlichenfalls unter Bedingungen und/oder
Auflagen zu erteilen, wenn“ „a) die Beschreibung von den Bestimmungen dieses Gesetzes nur insoweit abweicht, als dies im
Hinblick auf den Versuchszweck und das Versuchsziel unbedingt erforderlich ist und“ „b) die Durchführung des Versuchs die
Erfüllung der Aufgabe der Kinderbetreuungseinrichtung nicht gefährdet.“

§ 2 Abs 7: „Alterserweiterte Kinderbetreuungsgruppen sind Kinderkrippen-, Kindergarten- oder Hortgruppen, in denen außer
Kindern der nach Abs. 2, 3 und 4 grundsätzlich vorgesehenen Altersgruppen auch Kinder anderer Altersgruppen, und zwar ab
dem vollendeten zweiten Lebensjahr bis zum Ende der allgemeinen Schulpflicht, gefördert und betreut werden. Der Anteil
der alterserweitert geführten Plätze muss in“ „a)“ „Kindergartengruppen, in denen sowohl Krippenkinder als auch Hortkinder
betreut werden, unter einem Drittel,“ „b)“ „in allen anderen Gruppen unter der Hälfte“ „der insgesamt genehmigten Plätze
der Gruppe liegen.“

§ 21 Abs 1: „In Kinderkrippengruppen und Hortgruppen können im Rahmen der Alterserweiterung nur Kinder aufgenommen werden,
deren Alter eine reguläre Betreuung in Kindergartengruppen vorsehen würde. In Kindergartengruppen dürfen im Rahmen der
Alterserweiterung Kinder aufgenommen werden, deren Alter sowohl die Betreuung in einer Kinderkrippe als auch in einem Hort
zulassen würde. Eine Überschreitung der Gruppengröße nach § 10 Abs. 4 ist nicht zulässig.“

§ 21 Abs 5: „Der Erhalter hat der Landesregierung die Einrichtung einer alterserweiterten Kinderbetreuungsgruppe
spätestens zwei Monate vor der beabsichtigten Aufnahme der Betreuungstätigkeit für jedes Kinderbetreuungsjahr gesondert
schriftlich anzuzeigen.“ Abs 6: „Die Landesregierung hat die beabsichtigte Einrichtung binnen zweier Monate nach dem
vollständigen Vorliegen der Anzeige zu prüfen.“ Abs 7: „Erfolgt innerhalb der im Abs. 6 genannten Frist keine
bescheidmäßige Erledigung der Anzeige oder stimmt die Landesregierung schriftlich ausdrücklich zu, so gilt die
Einrichtung der alterserweiterten Kinderbetreuungsgruppe für das betreffende Kinderbetreuungsjahr als genehmigt.“ Abs 9:
„Die Landesregierung hat die Genehmigung zur Einrichtung einer alterserweiterten Kinderbetreuungseinrichtung zu entziehen,
wenn eine der Voraussetzungen für die Einrichtung nachträglich weggefallen ist.“

§ 21a Abs 3: „Waldkindergärten und Waldkindergartengruppen müssen über ein feststehendes und überdachtes Gebäude verfügen.
Abweichend von § 12 Abs. 2 haben sie folgende räumliche Mindestausstattung aufzuweisen:“ „a) einen Innenraum mit einer
Mindestfläche vom 46 m 2, davon eine Rückzugsmöglichkeit mit einer Fläche von mindestens 6 m 2,“ „b) eine Garderobe mit
einer Fläche von mindestens 15 m 2,“ „c) einen Küchen- und Essbereich mit einer Mindestfläche von 12 m 2,“ „d) einen
überdachten und nach drei Seiten geschlossenen Außenbereich in der Größe von mindestens 20 m 2,“ „e) ein WC mit einer
Fläche von mindestens 8 m 2 mit jeweils einem Erwachsenen-WC-Sitz und einem Kinder-WC-Sitz,“ „f) einem
Mitarbeitergarderobenbereich sowie einem Bürobereich bei mehrgruppigen Einrichtungen.“ „Die Erfordernisse der lit. a, b, d
und e müssen für jede Gruppe erfüllt werden.“

§ 21a Abs 4: „Abweichend von § 10 Abs. 1 beträgt die zulässige Zahl der Kinder höchstens 16, abweichend davon können bis
zu 20 Kinder aufgenommen werden, wenn ab dem 17. Kind eine dritte Betreuungsperson vorhanden ist. Eine Überschreitung der
Kinderhöchstzahl nach § 10 Abs. 4 und 5 ist nicht zulässig.“ Abs 5: „Abweichend von § 21 Abs. 1 ist eine
Alterserweiterung nur mit schulpflichtigen Kindern zulässig.“

§ 49 Abs 16: „Waldkindergärten und Waldkindergartengruppen, die als Kinderbetreuungsversuch nach § 15 genehmigt sind und
die zum 31. August 2022 geführt werden, gelten als nach § 21a genehmigt.“

## Geltungsbeginn

§ 21 ab 10. Juli 2024, § 21a ab 1. September 2022; § 49 Abs 16 leitet die bis 31. August 2022 geführten Versuche über. Gelesen sind § 49 (Übergang) und § 51 (In- und Außerkrafttreten) des Gesetzes und die Inkrafttretensdaten der einzelnen
Fassungen im RIS; die Übergangs- und Inkrafttretensbestimmungen der Novellen selbst sind nicht gelesen.

## Rechtsprechung

Entscheidungen zu §§ 15, 21 und 21a wurden nicht gefunden. Stand der Suche (28. Dezember 2026): LVwG mit ‚Kinderbildungs- und
Kinderbetreuungsgesetz‘ (20 Treffer, davon 16 aus Tirol, nach Titel und Stichwort gesichtet, sechs Volltexte gelesen) und mit
‚Stützstunden‘ (ein Treffer, zu einer Strafsache); VwGH mit dem Gesetzestitel (drei Treffer, keiner zum TKBG in diesen
Bestimmungen) und mit ‚Stützstunden‘ (keiner); VfGH mit dem Gesetzestitel (keiner). Nach der Norm wurde nur zu § 18 und nur mit dem
Langtitel und mit ‚TKBG‘ gefragt (keine Treffer), mit der Kurzbezeichnung der
Rechtsdatenbank (‚KinderbetreuungsG Tir‘, LVwG, 28. Dezember 2026) kamen 10 Treffer, nach den Normangaben keiner zu den hier behandelten
Paragraphen (Volltexte nicht gelesen).

## Befunde

* **Der Waldkindergarten nimmt keine Unterdreijährigen auf.** Eine Kindergartengruppe darf im Rahmen der Alterserweiterung
  Hortkinder und Krippenkinder ab dem vollendeten zweiten Lebensjahr aufnehmen (§ 2 Abs 7); die Waldkindergartengruppe nach
  § 21a Abs 5 nur schulpflichtige (`wald_altersregel`).
* **Anzeige am letzten Tag, Start noch schwebend.** Zum Beispiel: Wird die alterserweiterte Gruppe für den 1. September
  2027 erst am 1. Juli 2027 vollständig angezeigt, ist die Anzeige rechtzeitig, am geplanten ersten Tag besteht aber ohne
  Bescheid und ohne schriftliche Zustimmung noch keine Genehmigung: die Prüffrist läuft bis zu diesem Tag
  (`anzeige_am_letzten_tag`).

## Nicht modelliert

* § 15 Abs 1 (Inhalt der Beschreibung), Abs 3 (Förderung, ‚kann‘); der Entzug eines Versuchs (§ 42 Abs 4).
* § 21 Abs 2 und 3 (Aufgaben, ‚nach Möglichkeit‘), Abs 8 (gemeindeübergreifende Gruppen ohne weitere Genehmigung).
* § 21 Abs 1 letzter Satz (keine Überschreitung der Gruppengröße nach § 10 Abs 4), Abs 6 letzter Satz (Auflage einer
  zusätzlichen Assistenzkraft) und Abs 9 (Entzug nach Wegfall einer Voraussetzung).
* § 21 Abs 5 Satz 2 (Inhalt der Anzeige) und Satz 3: Werden es während des Jahres mehr alterserweitert aufgenommene Kinder, ist das
  der Landesregierung unverzüglich schriftlich mitzuteilen.
* § 21a Abs 2 (im Übrigen Kindergartenrecht); die Personaleinsatzregeln außer der dritten Person ab dem 17. Kind; bei
  Wald-Integrationsgruppen die Grenze von drei Kindern mit erhöhtem Förderbedarf (§ 10 Abs 1 lit d).
* **Lesart zu § 21a Abs 3 lit f:** ‚bei mehrgruppigen Einrichtungen‘ wird nur auf den Bürobereich bezogen, nicht auf den
  Mitarbeitergarderobenbereich.
* Ob ein Kind nach Alter in einer Krippe, einem Kindergarten oder einem Hort regulär betreut würde (Eingabe `Altersstufe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 21, 21a TKBG (Tirol): Versuche, Alterserweiterung mit Anzeige und Fiktion, Waldkindergarten (Räume, Kinderzahl, Alter) | `aufnahmeZulaessig`, `waldHoechstzahl`, `anzeige_am_letzten_tag`

namespace AustrianLawLean.TKBG.Flexibel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.TKBG.Errichtung (Stand fiktion angabenUnmoeglich spaetestens)

/-- § 21 in der gerechneten Gestalt gilt ab diesem Tag. -/
def beginn21 : Datum := ⟨2024, 7, 10⟩

/-- § 21a gilt ab diesem Tag. -/
def beginn21a : Datum := ⟨2022, 9, 1⟩

/-! ## Kinderbetreuungsversuch (§ 15 Abs 2) -/

/-- § 15 Abs 2: Ist die (befristete) Genehmigung zu erteilen? `nurSoweitErforderlich`: lit a; `aufgabeNichtGefaehrdet`:
lit b. Beide Eingaben berücksichtigen mögliche Bedingungen und Auflagen. **Lesart:** `nein` heißt, dass aus diesem Satz keine Pflicht zur Genehmigung folgt (die Voraussetzungen werden
auch als notwendig gelesen); ob die Behörde dann versagen muss, sagt der Satz nicht. -/
def versuchZuGenehmigen (nurSoweitErforderlich aufgabeNichtGefaehrdet : Wertung) : Wertung :=
  Wertung.und nurSoweitErforderlich aufgabeNichtGefaehrdet

/-! ## Alterserweiterung (§ 21) -/

/-- Die Altersstufe nach der regulären Betreuung. -/
inductive Altersstufe where
  /-- Vor dem vollendeten zweiten Lebensjahr. -/
  | unterZwei
  /-- Alter für eine Kinderkrippe, ab dem vollendeten zweiten Lebensjahr (bis zum vollendeten dritten). -/
  | krippenalter
  /-- Alter für eine Kindergartengruppe. -/
  | kindergartenalter
  /-- Schulpflichtiges Alter (Hort). -/
  | schulalter
  deriving DecidableEq, Repr

/-- Die Art der Gruppe, die alterserweitert geführt wird. -/
inductive Stammgruppe where
  | krippe
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- Die Altersstufe, für die die Gruppe regulär da ist. -/
def Stammgruppe.eigeneStufe : Stammgruppe → Altersstufe
  | .krippe => .krippenalter
  | .kindergarten => .kindergartenalter
  | .hort => .schulalter

/-- § 21 Abs 1 mit § 2 Abs 7: Lässt das Alter die Aufnahme zu (in der eigenen Stufe oder im Rahmen der
Alterserweiterung)? Fremde Altersgruppen erst ab dem vollendeten zweiten Lebensjahr. Die Anteilsgrenze steht in
`anteilZulaessig`, die Anzeige unten. -/
def aufnahmeZulaessig (g : Stammgruppe) (a : Altersstufe) : Bool :=
  match g with
  | .krippe => a != .schulalter
  | .kindergarten => a != .unterZwei
  | .hort => a == .kindergartenalter || a == .schulalter

/-- § 2 Abs 7 lit a und b: Liegt der Anteil der alterserweitert geführten Plätze unter der Grenze? `beide`:
Kindergartengruppe, in der sowohl Krippen- als auch Hortkinder betreut werden. -/
def anteilZulaessig (beide : Bool) (erweitert genehmigt : Nat) : Bool :=
  if beide then decide (3 * erweitert < genehmigt) else decide (2 * erweitert < genehmigt)

/-- § 21a Abs 5: in einer Waldkindergartengruppe (Kindergartenrecht) ist eine Alterserweiterung nur mit
schulpflichtigen Kindern zulässig. -/
def waldAufnahmeZulaessig (a : Altersstufe) : Bool := a == .kindergartenalter || a == .schulalter

/-- § 21 Abs 4: Ist die Einrichtung zulässig? `aufgaben`: lit a; `raeume`: lit b. -/
def einrichtungZulaessig (aufgaben raeume : Wertung) : Wertung := Wertung.und aufgaben raeume

/-- § 21 Abs 5: Ist die Anzeige rechtzeitig? Spätestens zwei Monate vor der beabsichtigten Aufnahme der
Betreuungstätigkeit. -/
def anzeigeRechtzeitig (beginn anzeige : Datum) : Wertung :=
  if beginn.jahr < 2000 then .offen else spaetestens (monateZurueck beginn 2) anzeige

/-- § 21 Abs 6 und 7: Stand der Anzeige, zwei Monate nach vollständigem Vorliegen. `none`: vor `beginn21` oder bei
unmöglichen Angaben. `zustimmung` steht auch für einen genehmigenden Bescheid. -/
def anzeigeStand (vollstaendig : Datum) (untersagung : Option Datum) (zustimmung : Bool) (heute : Datum) :
    Option Stand :=
  if Datum.lt vollstaendig beginn21 || angabenUnmoeglich vollstaendig untersagung zustimmung heute then none
  else if zustimmung then some .genehmigt
  else some (fiktion (vollstaendig.plusMonate 2) untersagung heute)

/-! ## Waldkindergärten (§ 21a) -/

/-- § 21a Abs 4: die höchste Kinderzahl einer Waldkindergartengruppe. -/
def waldHoechstzahl (dritteBetreuungsperson : Bool) : Nat := if dritteBetreuungsperson then 20 else 16

/-- § 21a Abs 4: Ist die Kinderzahl zulässig? Eine Überschreitung nach § 10 Abs 4 und 5 ist ausgeschlossen. Unter 10
Kindern sagt § 21a nichts, ob die Untergrenze des § 10 Abs 1 lit b mitgilt: `offen`. In einer Integrationsgruppe ist über
15 Kindern `offen`, ob § 21a Abs 4 auch die Höchstzahl des § 10 Abs 1 lit d verdrängt. -/
def waldKinderzahl (dritteBetreuungsperson integrationsgruppe : Bool) (n : Nat) : Wertung :=
  if waldHoechstzahl dritteBetreuungsperson < n then .nein
  else if integrationsgruppe && decide (15 < n) then .offen
  else if n < AustrianLawLean.TKBG.Gruppen.untergrenze .kindergarten then .offen
  else .ja

/-- § 21a Abs 3 lit a bis f: die Räume. Flächen in dm² (1 m² = 100 dm²); für lit a, b, d und e die kleinste Fläche, die
eine der Gruppen hat. -/
structure Waldraeume where
  /-- Feststehendes und überdachtes Gebäude. -/
  gebaeude : Bool
  /-- lit a: Innenraum je Gruppe. -/
  innenraum : Nat
  /-- lit a: Rückzugsmöglichkeit (davon). -/
  rueckzug : Nat
  /-- lit b: Garderobe je Gruppe. -/
  garderobe : Nat
  /-- lit c: Küchen- und Essbereich. -/
  kueche : Nat
  /-- lit d: Außenbereich je Gruppe. -/
  aussen : Nat
  /-- lit d: überdacht und nach drei Seiten geschlossen. -/
  aussenUeberdachtGeschlossen : Bool
  /-- lit e: WC je Gruppe. -/
  wc : Nat
  /-- lit e: je ein Erwachsenen- und ein Kinder-WC-Sitz. -/
  wcSitze : Bool
  /-- lit f: Mitarbeitergarderobenbereich. -/
  mitarbeitergarderobe : Bool
  /-- lit f: Bürobereich. -/
  buero : Bool

/-- § 21a Abs 3: Sind alle räumlichen Mindestanforderungen erfüllt? `gruppen`: Zahl aller Gruppen der Einrichtung (mindestens 1). Büro
nur bei mehr als einer Gruppe. Die Flächen der lit a, b, d, e gelten je Gruppe: die Eingaben sind die kleinsten. -/
def waldraeumeErfuellt (gruppen : Nat) (r : Waldraeume) : Bool :=
  r.gebaeude && decide (4600 ≤ r.innenraum) && decide (600 ≤ r.rueckzug) && decide (r.rueckzug ≤ r.innenraum) &&
    decide (1500 ≤ r.garderobe) && decide (1200 ≤ r.kueche) && decide (2000 ≤ r.aussen) &&
    r.aussenUeberdachtGeschlossen && decide (800 ≤ r.wc) && r.wcSitze && r.mitarbeitergarderobe &&
    (decide (gruppen ≤ 1) || r.buero)

/-- § 49 Abs 16: Gilt ein Waldkindergarten oder eine Waldkindergartengruppe als nach § 21a genehmigt? `versuch`: als
Kinderbetreuungsversuch nach § 15 genehmigt; `gefuehrtAm31August2022`: an diesem Tag geführt. Sonst sagt Abs 16 nichts
(`offen`: eine Genehmigung kann auf anderem Weg bestehen). -/
def altversuchGenehmigt (versuch gefuehrtAm31August2022 : Bool) : Wertung :=
  if versuch && gefuehrtAm31August2022 then .ja else .offen

/-- Beispiel einer Anlage, die alle Mindestmaße gerade erreicht. -/
def beispielRaeume : Waldraeume :=
  { gebaeude := true, innenraum := 4600, rueckzug := 600, garderobe := 1500, kueche := 1200, aussen := 2000,
    aussenUeberdachtGeschlossen := true, wc := 800, wcSitze := true, mitarbeitergarderobe := true, buero := false }

/-- § 21 Abs 1 am Stichtag; `none` vor `beginn21`. -/
def aufnahmeAm (stichtag : Datum) (g : Stammgruppe) (a : Altersstufe) : Option Bool :=
  if Datum.lt stichtag beginn21 then none else some (aufnahmeZulaessig g a)

/-- § 21a Abs 4 am Stichtag; `none` vor `beginn21a`. -/
def waldKinderzahlAm (stichtag : Datum) (dritteBetreuungsperson integrationsgruppe : Bool) (n : Nat) : Option Wertung :=
  if Datum.lt stichtag beginn21a then none else some (waldKinderzahl dritteBetreuungsperson integrationsgruppe n)

/-! ## Sätze -/

/-- Grenztage: § 21 ab 10. Juli 2024, § 21a ab 1. September 2022. -/
theorem stichtage_21_21a :
    aufnahmeAm ⟨2024, 7, 9⟩ .kindergarten .schulalter = none ∧
      aufnahmeAm ⟨2024, 7, 10⟩ .kindergarten .schulalter = some true ∧
      waldKinderzahlAm ⟨2022, 8, 31⟩ false false 12 = none ∧ waldKinderzahlAm ⟨2022, 9, 1⟩ false false 12 = some .ja := by
  decide

/-- § 15 Abs 2: beide Voraussetzungen, dann ist zu genehmigen; steht fest, dass eine fehlt, folgt keine Pflicht (Lesart). -/
theorem versuch_wertungen :
    versuchZuGenehmigen .ja .ja = .ja ∧ versuchZuGenehmigen .ja .nein = .nein ∧
      versuchZuGenehmigen .nein .offen = .nein ∧ versuchZuGenehmigen .ja .offen = .offen := by
  decide

/-- § 21 Abs 4: Aufgaben und Räume sind beide nötig. -/
theorem alterserweiterung_beide_voraussetzungen :
    einrichtungZulaessig .ja .ja = .ja ∧ einrichtungZulaessig .ja .nein = .nein ∧
      einrichtungZulaessig .nein .offen = .nein ∧ einrichtungZulaessig .ja .offen = .offen := by
  decide

/-- § 21 Abs 1: Krippe nimmt keine Schulkinder, Hort keine Krippenkinder, der Kindergarten beide. -/
theorem tkbg_aufnahme_grenzen :
    aufnahmeZulaessig .krippe .kindergartenalter = true ∧ aufnahmeZulaessig .krippe .schulalter = false ∧
      aufnahmeZulaessig .hort .kindergartenalter = true ∧ aufnahmeZulaessig .hort .krippenalter = false ∧
      aufnahmeZulaessig .kindergarten .krippenalter = true ∧ aufnahmeZulaessig .kindergarten .schulalter = true := by
  decide

/-- § 2 Abs 7: Unter zwei Jahren kommt ein Kind nur in die Krippe, nicht in eine fremde Gruppe. -/
theorem unter_zwei_nur_krippe :
    aufnahmeZulaessig .krippe .unterZwei = true ∧ aufnahmeZulaessig .kindergarten .unterZwei = false ∧
      aufnahmeZulaessig .hort .unterZwei = false := by
  decide

/-- § 2 Abs 7 lit a und b auf beiden Seiten der Grenze: 6 oder 7 von 20 Plätzen (unter einem Drittel), 9 oder 10 von 20
(unter der Hälfte). -/
theorem tkbg_anteil_grenzen :
    anteilZulaessig true 6 20 = true ∧ anteilZulaessig true 7 20 = false ∧ anteilZulaessig false 9 20 = true ∧
      anteilZulaessig false 10 20 = false := by
  decide

/-- Die eigene Altersstufe darf immer in ihre Gruppe. -/
theorem eigene_stufe_zulaessig (g : Stammgruppe) : aufnahmeZulaessig g g.eigeneStufe = true := by
  cases g <;> rfl

example : aufnahmeZulaessig .hort Stammgruppe.hort.eigeneStufe = true := eigene_stufe_zulaessig .hort

/-- **§ 21a Abs 5 gegen § 21 Abs 1:** Ein Krippenkind darf in die Kindergartengruppe, nicht in die
Waldkindergartengruppe; ein Schulkind in beide. -/
theorem wald_altersregel :
    aufnahmeZulaessig .kindergarten .krippenalter = true ∧ waldAufnahmeZulaessig .krippenalter = false ∧
      waldAufnahmeZulaessig .unterZwei = false ∧ waldAufnahmeZulaessig .schulalter = true ∧ waldAufnahmeZulaessig .kindergartenalter = true := by
  decide

/-- Die Waldgruppe: 16 Kinder, mit dritter Person 20; 17 ohne sie und 21 mit ihr sind unzulässig. -/
theorem wald_kinderzahl_grenzen :
    waldKinderzahl false false 16 = .ja ∧ waldKinderzahl false false 17 = .nein ∧ waldKinderzahl true false 17 = .ja ∧
      waldKinderzahl true false 20 = .ja ∧ waldKinderzahl true false 21 = .nein ∧ waldKinderzahl false false 10 = .ja ∧
      waldKinderzahl false false 9 = .offen ∧ waldKinderzahl false true 15 = .ja ∧
      waldKinderzahl false true 16 = .offen ∧ waldKinderzahl false true 17 = .nein := by
  decide

/-- Die Höchstzahl der Waldgruppe liegt nie über der Grundgrenze 20 des Kindergartens. -/
theorem wald_hoechstens_kindergarten (d : Bool) :
    waldHoechstzahl d ≤ AustrianLawLean.TKBG.Gruppen.obergrenze .kindergarten := by
  cases d <;> decide

example : waldHoechstzahl true ≤ AustrianLawLean.TKBG.Gruppen.obergrenze .kindergarten :=
  wald_hoechstens_kindergarten true

/-- Jedes Mindestmaß zählt: unter 46 m², 6 m², 15 m², 12 m², 20 m² oder 8 m² sind die Räume ungenügend. -/
theorem waldraeume_grenzen :
    waldraeumeErfuellt 1 beispielRaeume = true ∧
      waldraeumeErfuellt 1 { beispielRaeume with innenraum := 4599 } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with rueckzug := 599 } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with garderobe := 1499 } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with kueche := 1199 } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with aussen := 1999 } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with wc := 799 } = false := by
  decide

/-- Gebäude, Überdachung, WC-Sitze, Mitarbeitergarderobe sind Pflicht; der Bürobereich erst ab der zweiten Gruppe. -/
theorem waldraeume_ausstattung :
    waldraeumeErfuellt 1 { beispielRaeume with gebaeude := false } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with aussenUeberdachtGeschlossen := false } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with wcSitze := false } = false ∧
      waldraeumeErfuellt 1 { beispielRaeume with mitarbeitergarderobe := false } = false ∧
      waldraeumeErfuellt 2 beispielRaeume = false ∧
      waldraeumeErfuellt 2 { beispielRaeume with buero := true } = true := by
  decide

/-- Anzeige vollständig am 1. Juli 2027, Start am 1. September 2027: Die Anzeige ist rechtzeitig, die Prüffrist läuft
noch am Starttag, am 2. September gilt die Gruppe als genehmigt. -/
theorem anzeige_am_letzten_tag :
    anzeigeRechtzeitig ⟨2027, 9, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
      anzeigeStand ⟨2027, 7, 1⟩ none false ⟨2027, 9, 1⟩ = some .schwebend ∧
      anzeigeStand ⟨2027, 7, 1⟩ none false ⟨2027, 9, 2⟩ = some .genehmigt := by
  decide

/-- Einen Tag später angezeigt ist die Anzeige verspätet. -/
example : anzeigeRechtzeitig ⟨2027, 9, 1⟩ ⟨2027, 7, 2⟩ = .nein := by decide

/-- § 49 Abs 16: beide Bedingungen nötig; sonst `offen`. -/
theorem altversuch_grenzen :
    altversuchGenehmigt true true = .ja ∧ altversuchGenehmigt true false = .offen ∧
      altversuchGenehmigt false true = .offen := by
  decide

end AustrianLawLean.TKBG.Flexibel
