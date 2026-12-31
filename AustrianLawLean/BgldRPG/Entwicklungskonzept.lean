import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Bgld. RPG 2019: Örtliches Entwicklungskonzept (§§ 29 und 30), dazu die gemeinsamen Bausteine der Auflage

Fassung: § 29 Verfahren (`LBG40029738`, seit 29. Oktober 2026; davor `LBG40027577` seit 7. Jänner 2025), § 30 (`LBG40023585`, seit
6. Mai 2021). Gesetzesnummer 20001224, abgefragt am 31. Dezember 2026. CC BY 4.0.
Die Fassung vom 29. Oktober 2026 ändert in § 29 nur den Wortlaut des Abs 7 (Vorlage zur Genehmigung); Fristen und
Versagungsgründe sind seit 7. Jänner 2025 gleich.

Zitate (wörtlich, Auszüge):
* **§ 29 Abs 1 (LBG40029738):** „Die Absicht der Aufstellung eines Örtlichen Entwicklungskonzeptes ist in der Gemeinde für
  mindestens einen Monat ortsüblich kundzumachen“
* **§ 29 Abs 2:** „Der Entwurf des Örtlichen Entwicklungskonzeptes ist zur allgemeinen Einsicht im Gemeindeamt acht Wochen
  öffentlich aufzulegen.“
* **§ 29 Abs 5:** „wobei der Gemeinderatsbeschluss frühestens nach Ablauf von zwei Wochen, gerechnet ab dem ersten Tag nach
  Ablauf der Kundmachungsfrist, gefasst werden darf.“
* **§ 29 Abs 10:** „ihr Gelegenheit zur Stellungnahme innerhalb einer mit mindestens acht Wochen festzusetzenden Frist zu
  geben.“
* **§ 30 Abs 2 (LBG40023585):** „Der Gemeinderat hat spätestens bis zum Ablauf des zehnten Jahres nach Inkrafttreten des
  Örtlichen Entwicklungskonzeptes zu prüfen, ob eine Anpassung des Örtlichen Entwicklungskonzeptes erforderlich ist.“
* **§ 30 Abs 7:** „dürfen weitere Änderungen des Flächenwidmungsplanes nicht vorgenommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu den hier modellierten Schritten gefunden: Norm-Suche beim VwGH, VfGH und LVwG zu § 42a ohne Treffer; die
Wortsuche ‚Burgenländisches Raumplanungsgesetz‘ beim VwGH (71 Treffer, gelesen die zehn neuesten) und beim LVwG (21, gelesen die
zehn neuesten) ergab nichts zu §§ 29 und 30 (31. Dezember 2026). Zu §§ 29 und 30 selbst wurde keine Norm-Suche gemacht.

## Geltungsbeginn

§ 29 in der hier modellierten Form seit 7. Jänner 2025 (§ 59 Abs 14 Z 1 lit b), § 30 seit 6. Mai 2021. Anhängige Verfahren am
7. Jänner 2025 laufen nach neuem Recht weiter (§ 56 Abs 16); für die Fristen siehe `Widmungsverfahren.fristbeginn`. Für frühere
Tage liefern die Funktionen `none`.

## Befunde

* **Ein Entwicklungskonzept wird nie durch Schweigen genehmigt** (§ 29 Abs 11: nur mit Bescheid), anders als
  Flächenwidmungsplan und Bebauungsplan (`Widmungsverfahren.oek_nie_durch_fristablauf`).
* **Säumnis beim Konzept sperrt den Flächenwidmungsplan** (§ 30 Abs 7), außer für den Bauplatz eines konkreten Vorhabens auf
  großteils bereits gewidmetem Bauland (`sperre_ausnahme_braucht_beides`).

**Annahmen:** Wochen sind sieben Tage. Ob eine Änderung ‚wesentlich‘ ist, ob ein Versagungsgrund vorliegt und ob eine Befugte
oder ein Befugter die Erklärung abgegeben hat, sind Eingaben. Das Ende einer Frist an einem Samstag, Sonntag oder Feiertag ist
offen (§ 33 Abs 2 AVG ist für die Gemeinderatsverordnung nicht angeordnet; das Modell rechnet beide Enden).
**Lesarten:** Die ‚Kundmachungsfrist‘ des Abs 5 ist eine Eingabe (ihr letzter Tag); die zwei Wochen sind die vierzehn Tage danach,
beschlossen werden darf ab dem fünfzehnten. Eine längere Auflage als vorgeschrieben schadet nicht.

**Frühjahr 2020:** Die Zehnjahresfrist des § 30 Abs 2 ist eine materielle Frist des Gemeinderats, keine Frist eines anhängigen
Verfahrens; eine Hemmung durch die COVID-19-Gesetze rechnet das Modell nicht.

## Nicht modelliert

* § 29 Abs 1 (Beschluss und Kundmachung der Absicht für mindestens einen Monat), Abs 4 (wer berechtigt ist: Gemeindebewohner,
  Grundeigentümer, Personen mit berechtigtem Interesse, Nachbargemeinden; hier nur die Zeit), Abs 2 Satz 3 bis 5 (Kundmachung auf der Homepage, Mitteilung an das Amt und die Nachbargemeinden), Abs 4 Satz 2,
  Abs 7 (Vorlage), Abs 8 (Raumplanungsbeirat), Abs 11 Satz 2, Abs 13.
* § 30 Abs 1, 3, 4 (Planungszeitraum, Aufforderung durch die Landesregierung, Gründe einer Abänderung), Abs 5 und 6.
* §§ 26 bis 28 (Inhalt und Aufstellung des Konzepts).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29 Abs 2 bis 6, 9, 10 und 12, 30 Abs 2 und 7 Bgld. RPG 2019 (Örtliches Entwicklungskonzept, Auflage) | `sperre_ausnahme_braucht_beides`, `beschluss_nie_in_den_vierzehn_tagen`

namespace AustrianLawLean.BgldRPG.Entwicklungskonzept

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist

/-- Seit diesem Tag gilt die Verfahrensordnung der Novelle LGBl. Nr. 108/2024 (§ 59 Abs 14). -/
def ab2025 : Datum := ⟨2025, 1, 7⟩

/-- Ist `t` nicht früher als `beginn`? Vor dem Jahr 2000 zählt `Datum.toTag` nicht richtig; alle Beginnzeiten liegen danach. -/
def zaehlbarAb (beginn t : Datum) : Bool := !Datum.lt t beginn

/-- Wertet `x` nur für Tage seit dem 7. Jänner 2025 aus; für frühere Tage (andere Fassung) `none`. -/
def seit2025 {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab2025 then none else some x

/-- Ist die Auflage mindestens `wochen` Wochen lang (erster und letzter Tag eingeschlossen)? Gemeinsam für §§ 29, 42, 44, 44a
    und 48. -/
def auflageLangGenug (wochen : Nat) (erster letzter : Datum) : Option Bool :=
  if zaehlbarAb ab2025 erster && !Datum.lt letzter erster then some (decide (7 * wochen + erster.toTag ≤ letzter.toTag + 1)) else none

/-- Vorgeschriebene Auflage in Wochen für den Entwurf des Entwicklungskonzepts (§ 29 Abs 2). -/
def auflageWochen : Nat := 8

example : auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 4, 26⟩ = some true
    ∧ auflageLangGenug auflageWochen ⟨2026, 3, 2⟩ ⟨2026, 4, 25⟩ = some false := by decide +kernel

/-- Ist eine Erinnerung am `tag` innerhalb der Auflagefrist eingelangt (§§ 29 Abs 4, 42 Abs 4, 44 Abs 4, 44a Abs 3, 48 Abs 3)?
    Vor dem ersten Tag offen; endet die Auflage an einem freien Tag, ist der nächste Werktag offen. -/
def erinnerungRechtzeitig (erster letzter tag : Datum) : Option Wertung :=
  if zaehlbarAb ab2025 erster && !Datum.lt letzter erster then
    some (if Datum.lt tag erster then .offen else (endeMitOderOhne letzter).rechtzeitig tag.toTag)
  else none

/-- § 29 Abs 5 (ebenso §§ 42 Abs 5 und 48 Abs 4): Darf der Gemeinderat am `tag` beschließen, wenn die Kundmachungsfrist am
    `ablauf` geendet hat? -/
def beschlussFruehestensAb (ablauf tag : Datum) : Option Bool :=
  if zaehlbarAb ab2025 ablauf then some (decide (ablauf.toTag + 15 ≤ tag.toTag)) else none

/-- In den vierzehn Tagen nach dem Ablauf darf nie beschlossen werden. -/
theorem beschluss_nie_in_den_vierzehn_tagen (ablauf tag : Datum) (h : tag.toTag ≤ ablauf.toTag + 14) :
    beschlussFruehestensAb ablauf tag ≠ some true := by
  unfold beschlussFruehestensAb; split <;> simp; omega

example : beschlussFruehestensAb ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some false
    ∧ beschlussFruehestensAb ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some true
    ∧ beschlussFruehestensAb ⟨2024, 3, 2⟩ ⟨2024, 4, 2⟩ = none
    ∧ auflageLangGenug 6 ⟨2026, 3, 2⟩ ⟨2026, 4, 12⟩ = some true
    ∧ auflageLangGenug 6 ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = some false := by decide +kernel

/-- Folge einer Änderung des aufgelegten Entwurfs. -/
inductive NeueAuflage where
  /-- Nicht geändert: keine neue Auflage. -/
  | keine
  /-- Zwei Wochen neu auflegen. -/
  | zweiWochen
  /-- Die neue Auflage kann entfallen (§ 48 Abs 5 Satz 2, seit 29. Oktober 2026). -/
  | kannEntfallen
  /-- Das Gesetz sagt an dieser Stelle nichts. -/
  | nichtGeregelt
  /-- Offen, ob die Änderung wesentlich ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 6 (ebenso §§ 42 Abs 6 und 44a Abs 6): neuerliche Auflage nach einer Änderung auf Grund von Stellungnahmen oder
    Erinnerungen ohne wesentliche Veränderung der Festlegungen. Für wesentliche Änderungen sagt Abs 6 nichts. -/
def neueAuflage (tag : Datum) (geaendert aufGrundEingaben : Bool) (wesentlich : Wertung) : Option NeueAuflage :=
  seit2025 tag <|
  if geaendert = false then .keine
  else if aufGrundEingaben = false then .nichtGeregelt
  else match wesentlich with
    | .nein => .zweiWochen
    | .ja => .nichtGeregelt
    | .offen => .offen

example : neueAuflage ab2025 true true .nein = some .zweiWochen ∧ neueAuflage ab2025 true true .ja = some .nichtGeregelt
    ∧ neueAuflage ab2025 false true .ja = some .keine ∧ neueAuflage ab2025 true false .nein = some .nichtGeregelt
    ∧ neueAuflage ab2025 true true .offen = some .offen ∧ neueAuflage ⟨2025, 1, 6⟩ true true .nein = none := by
  decide +kernel

/-- Frist für Stellungnahmen und Gutachten der Sachverständigen. -/
inductive GutachtenFrist where
  | wochen (n : Nat)
  /-- Spätestens bis zum Ende der Auflagefrist. -/
  | bisAuflageEnde
  | offen
  deriving DecidableEq, Repr

/-- §§ 29 Abs 3 und 42 Abs 3: Grundfrist in Wochen; sind Kundmachung und Unterlagen spätestens am ersten Auflagetag übermittelt
    und liegt die Erklärung eines Befugten bei, endet die Frist mit der Auflage. -/
def gutachtenFrist (wochenZahl : Nat) (uebermittelt ersterTag : Datum) (erklaerung : Wertung) : Option GutachtenFrist :=
  seit2025 ersterTag <|
  if Datum.le uebermittelt ersterTag then
    match erklaerung with
    | .ja => .bisAuflageEnde
    | .nein => .wochen wochenZahl
    | .offen => .offen
  else .wochen wochenZahl

example : gutachtenFrist 8 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ .ja = some .bisAuflageEnde
    ∧ gutachtenFrist 8 ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ .ja = some (.wochen 8)
    ∧ gutachtenFrist 6 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ .nein = some (.wochen 6)
    ∧ gutachtenFrist 6 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ .offen = some .offen
    ∧ gutachtenFrist 6 ⟨2024, 3, 4⟩ ⟨2024, 3, 4⟩ .ja = none := by decide +kernel

/-- Versagungsgründe des § 29 Abs 9 für das Entwicklungskonzept. -/
structure Gruende where
  /-- Z 1: widerspricht dem Gesetz, dem Landesraumordnungsplan, dem Entwicklungsprogramm oder ist sonst rechtswidrig. -/
  rechtswidrig : Wertung := .offen
  /-- Z 2: verletzt überörtliche Interessen. -/
  ueberoertlich : Wertung := .offen
  /-- Z 3: verhindert oder beeinträchtigt eine überörtliche Entwicklung der Gemeinde oder der Nachbargemeinde. -/
  entwicklung : Wertung := .offen
  /-- Z 4: finanzieller Aufwand, der den Haushalt oder die Aufgaben der Gemeinde gefährdet. -/
  finanzen : Wertung := .offen

/-- § 29 Abs 9: Ist die Genehmigung zu versagen? -/
def versagen (tag : Datum) (g : Gruende) : Option Wertung :=
  seit2025 tag <| g.rechtswidrig.oder (g.ueberoertlich.oder (g.entwicklung.oder g.finanzen))

example : versagen ab2025 ⟨.nein, .nein, .nein, .ja⟩ = some .ja ∧ versagen ab2025 ⟨.nein, .nein, .nein, .nein⟩ = some .nein
    ∧ versagen ab2025 ⟨.nein, .offen, .nein, .nein⟩ = some .offen
    ∧ versagen ⟨2024, 3, 4⟩ ⟨.ja, .nein, .nein, .nein⟩ = none := by decide +kernel

/-- § 29 Abs 10: Reicht die für die Stellungnahme zur beabsichtigten Versagung gesetzte Frist (in Tagen)? -/
def versagungsfristGenuegt (tag : Datum) (tage : Nat) : Option Bool := seit2025 tag (decide (56 ≤ tage))

example : versagungsfristGenuegt ab2025 56 = some true ∧ versagungsfristGenuegt ab2025 55 = some false := by
  decide +kernel

/-- § 29 Abs 12: Kundmachung binnen zwei Wochen nach dem Einlangen des genehmigten Konzepts. -/
def kundmachungRechtzeitig (einlangen tag : Datum) : Option Wertung :=
  if zaehlbarAb ab2025 einlangen && !Datum.lt tag einlangen then some ((endeMitOderOhne (einlangen.plusTage 14)).rechtzeitig tag.toTag) else none

example : kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja
    ∧ kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein
    ∧ kundmachungRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = some .offen
    ∧ kundmachungRechtzeitig ⟨2025, 1, 6⟩ ⟨2025, 1, 8⟩ = none := by decide +kernel

/-! ## § 30: Prüfung nach zehn Jahren und Sperre -/

/-- § 30 Abs 2: Wurde am `tag` noch rechtzeitig geprüft, ob das am `inkraft` in Kraft getretene Konzept anzupassen ist? `none`
    vor dem 6. Mai 2021 (ältere Fassung) und vor dem Inkrafttreten des Konzepts. -/
def pruefungRechtzeitig (inkraft tag : Datum) : Option Wertung :=
  if Datum.le ⟨2021, 5, 6⟩ tag && zaehlbarAb ⟨2000, 1, 1⟩ inkraft && zaehlbarAb inkraft tag then some ((endeMitOderOhne (inkraft.plusJahre 10)).rechtzeitig tag.toTag) else none

example : pruefungRechtzeitig ⟨2017, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja
    ∧ pruefungRechtzeitig ⟨2017, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein
    ∧ pruefungRechtzeitig ⟨2016, 3, 2⟩ ⟨2021, 5, 5⟩ = none
    ∧ pruefungRechtzeitig ⟨1999, 3, 2⟩ ⟨2026, 3, 2⟩ = none
    ∧ pruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- § 30 Abs 7: die Säumnisgründe. -/
structure Saeumnis where
  anpassungUnterblieben : Bool
  aufforderungNichtBefolgt : Bool
  abaenderungAbs4Unterblieben : Bool
  genehmigungVersagt : Bool

/-- § 30 Abs 7 Satz 2: die Ausnahme. Beides ist nötig: die Änderung ist für einen ausreichend großen Bauplatz eines konkreten
    Vorhabens erforderlich, und die Fläche war bereits großteils Bauland. -/
structure Ausnahme where
  fuerKonkretenBauplatz : Wertung := .offen
  grossteilsSchonBauland : Wertung := .offen

/-- § 30 Abs 7: Sind weitere Änderungen des Flächenwidmungsplanes am `tag` gesperrt? `none` vor dem 6. Mai 2021. -/
def fwpGesperrt (tag : Datum) (s : Saeumnis) (a : Ausnahme) : Option Wertung :=
  if Datum.lt tag ⟨2021, 5, 6⟩ then none else some <|
  if s.anpassungUnterblieben || s.aufforderungNichtBefolgt || s.abaenderungAbs4Unterblieben || s.genehmigungVersagt then
    (a.fuerKonkretenBauplatz.und a.grossteilsSchonBauland).nicht
  else .nein

/-- Ist die Anpassung unterblieben, hebt nur das Zusammentreffen beider Voraussetzungen die Sperre auf. -/
theorem sperre_ausnahme_braucht_beides (tag : Datum) (s : Saeumnis) (a : Ausnahme) (ht : Datum.lt tag ⟨2021, 5, 6⟩ = false)
    (h : s.anpassungUnterblieben = true) :
    fwpGesperrt tag s a = some .nein ↔ a.fuerKonkretenBauplatz = .ja ∧ a.grossteilsSchonBauland = .ja := by
  unfold fwpGesperrt
  rw [h, ht]
  cases hb : a.fuerKonkretenBauplatz <;> cases hg : a.grossteilsSchonBauland <;> simp [Wertung.und, Wertung.nicht]

example : fwpGesperrt ab2025 ⟨true, false, false, false⟩ ⟨.ja, .nein⟩ = some .ja
    ∧ fwpGesperrt ab2025 ⟨false, false, false, true⟩ ⟨.ja, .ja⟩ = some .nein
    ∧ fwpGesperrt ab2025 ⟨false, false, false, false⟩ ⟨.nein, .nein⟩ = some .nein
    ∧ fwpGesperrt ab2025 ⟨false, true, false, false⟩ ⟨.offen, .ja⟩ = some .offen
    ∧ fwpGesperrt ⟨2021, 5, 5⟩ ⟨true, false, false, false⟩ ⟨.nein, .nein⟩ = none := by decide +kernel

set_option maxRecDepth 100000 in
/-- Ränder der Fristfunktionen: vor dem 7. Jänner 2025 und bei verkehrter Reihenfolge keine Antwort; der erste Tag zählt. -/
theorem entwicklungskonzept_fristraender :
    auflageLangGenug 8 ⟨2024, 12, 2⟩ ⟨2025, 3, 3⟩ = none ∧
    auflageLangGenug 8 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    auflageLangGenug 8 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some false ∧
    erinnerungRechtzeitig ⟨2024, 12, 2⟩ ⟨2025, 3, 3⟩ ⟨2025, 2, 3⟩ = none ∧
    erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = none ∧
    erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    erinnerungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ ⟨2026, 4, 28⟩ = some .nein ∧
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.BgldRPG.Entwicklungskonzept
