import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Pflegeverhältnisse (§§ 29, 31, 32, 36)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20000550 (Stammfassung LGBl. Nr. 150/2013). Dokumentnummern:
§ 2 `LTI40045525` (ab 1. 2. 2021), § 29 `LTI40038087` (ab 30. 12. 2015), § 31 `LTI40045544` (ab 1. 2. 2021), § 32 `LTI40035496` (ab 20. 12. 2013), § 27
`LTI40045542`, § 36 `LTI40035500` (ab 20. 12. 2013), § 50 `LTI40045555`. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 2 Abs 10: „Pflegekinder sind Minderjährige, die nicht nur vorübergehend von anderen Personen als den Eltern, Adoptiveltern oder
von mit der Obsorge betrauten Personen gepflegt und erzogen werden. Minderjährige, die von nahen Angehörigen nicht nur
vorübergehend gepflegt und erzogen werden, gelten nur dann als Pflegekinder, wenn dies im Rahmen der vollen Erziehung geschieht.“

§ 29 Abs 2 Satz 2: „Die Ausbildung hat insbesondere die Fachgebiete Pädagogik und Psychologie, Kommunikation und Familienrecht zu
beinhalten; sie hat mindestens 60 Unterrichtsstunden zu umfassen.“

§ 31 Abs 1: „Die Begründung eines privaten Pflegeverhältnisses bedarf bis zur Vollendung des 14. Lebensjahres des Pflegekindes
einer Bewilligung der Bezirksverwaltungsbehörde. Dies gilt nicht, wenn das Gericht den Pflegepersonen die Obsorge in den
Bereichen Pflege und Erziehung übertragen hat.“

§ 31 Abs 4 (Auszug): „Die Bezirksverwaltungsbehörde hat die Bewilligung zu widerrufen, wenn a) die Voraussetzungen nach Abs. 2
nicht mehr erfüllt sind, b) die Ausübung der Aufsicht durch die Bezirksverwaltungsbehörde wiederholt nicht ermöglicht wurde“.

§ 36: „Ab der Übernahme des Adoptivkindes bis zum rechtskräftigen Abschluss des Adoptionsverfahrens ist auf Antrag der
Adoptiveltern bzw. Adoptivelternteile eine befristete Pflegebewilligung zu erteilen, wenn die Übernahme des Adoptivkindes unter
Einhaltung der Bestimmungen des § 35 erfolgte.“

## Rechtsprechung

* Abfragen `TKJHG §31` (Vwgh, Lvwg, Justiz): 0 Treffer in den Rechtssätzen (25. 12. 2026).

## Lesarten

* **Bewilligung bei fehlender Voraussetzung.** § 31 Abs 2 sagt, wann die Bewilligung „zu erteilen“ ist. Dass sie bei einer
  fehlenden Voraussetzung nicht zu erteilen ist, liest das Modell aus Abs 4 lit a (Widerruf, wenn die Voraussetzungen nicht mehr
  erfüllt sind).
* **Alter.** Das Lebensjahr ist mit Beginn des Geburtstags vollendet (§ 903 Satz 1 ABGB).
* **Stunden.** 60 Stunden sind eine Untergrenze; ob eine Ausbildung mit 60 Stunden genügt, hängt am Inhalt (Verordnung):
  `ausbildungsUmfang` gibt dort `offen`.

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 31 Abs 2 Satz 3 erlaubt, bei nahen Angehörigen von der
Ausbildung abzusehen; nach § 2 Abs 10 Satz 2 sind Kinder bei nahen Angehörigen aber nur in voller Erziehung Pflegekinder, während
§ 31 private Pflegeverhältnisse regelt. Das Modell verneint für nahe Angehörige die Bewilligungspflicht (Wortlaut des § 2) und
führt das Absehen nach § 31 Abs 2 gesondert.

## Befunde

* Anders als bei Einrichtungen (§ 22 Abs 10 lit d) nennt § 31 Abs 4 für private Pflegeverhältnisse keinen Widerrufsgrund für
  wiederholt nicht fristgerecht behobene Mängel, die das Kind nicht erheblich und unmittelbar gefährden
  (`tkjhg_leichte_maengel_kein_widerrufsgrund`, nach dem Wortlaut; Abs 4 lit a bleibt).

## Geltungsbeginn

§ 31 in dieser Fassung seit 1. 2. 2021, § 29 seit 30. 12. 2015, § 32 seit 20. 12. 2013 (RIS). Frühere Fassungen wurden nicht
gelesen: Vor diesen Tagen geben die Funktionen `offen`. § 50 Abs 1: Bewilligungen nach dem Tiroler Jugendwohlfahrtsgesetz 2002
bleiben aufrecht; sie zählen zur Eingabe `bewilligt`.

## Nicht modelliert

* § 23 bis § 26, § 28, § 30 (Arten der Pflegeverhältnisse, Pflegeerklärung, Pflegeplatzerhebung, Vermittlung).
* § 27 (Eignung) nur als Eingabe; § 29 Abs 3 und 4 (Anerkennung anderer Ausbildungen), § 29 Abs 1 Satz 4 (Fortbildung im
  ersten Jahr).
* § 31 Abs 3 (Mitteilungen) und Abs 5 (Parteistellung); § 32 Abs 2 und 3 (Duldungspflichten: Strafe in `Strafen`).
-/

-- Modultabelle: §§ 29, 31, 32, 36 TKJHG | `tkjhg_obsorge_keine_bewilligung`, `tkjhg_leichte_maengel_kein_widerrufsgrund`

namespace AustrianLawLean.TKJHG.Pflege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Lage eines Pflegekindes (§ 2 Abs 10, § 31 Abs 1). -/
structure PflegeLage where
  geburt : Datum
  /-- Die Pflege ist „nicht nur vorübergehend“ (Wertung). -/
  dauerhaft : Wertung
  /-- Öffentliches Pflegeverhältnis im Rahmen der vollen Erziehung (§ 23 Abs 1). -/
  volleErziehung : Bool
  /-- Eltern, Adoptiveltern oder mit der Obsorge betraute Personen. -/
  elternOderBetraut : Bool
  /-- § 2 Abs 11: nahe Angehörige. -/
  naheAngehoerige : Bool
  /-- § 31 Abs 1 Satz 2: Das Gericht hat den Pflegepersonen die Obsorge in Pflege und Erziehung übertragen. -/
  obsorgeUebertragen : Bool

/-- § 2 Abs 10: Ist das Kind ein Pflegekind? -/
def pflegekind (l : PflegeLage) : Wertung :=
  if l.elternOderBetraut || l.obsorgeUebertragen || (l.naheAngehoerige && !l.volleErziehung) then .nein else l.dauerhaft

/-- § 31 Abs 1: Braucht das private Pflegeverhältnis am Tag `stichtag` eine Bewilligung? Nicht im öffentlichen
Pflegeverhältnis, ab vollendetem 14. Lebensjahr nicht und nicht, wenn das Gericht die Obsorge übertragen hat; sonst nur für ein
Pflegekind. -/
def bewilligungNoetig (stichtag : Datum) (l : PflegeLage) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else if l.volleErziehung || l.obsorgeUebertragen || Datum.vollendetAmAnfang l.geburt stichtag 14 then .nein
  else pflegekind l

/-- Voraussetzungen der Bewilligung (§ 31 Abs 2). -/
structure Bewerbung where
  /-- Ausbildung nach § 29 abgeschlossen. -/
  ausbildung : Bool
  /-- Pflegepersonen sind nahe Angehörige. -/
  naheAngehoerige : Bool
  /-- Die Behörde sieht von der Ausbildung ab. -/
  behoerdeSiehtAb : Bool
  /-- Fachliche Gründe stehen dem Absehen entgegen. -/
  gruendeEntgegen : Wertung
  /-- Geeignet im Sinn des § 27 Abs 1. -/
  geeignet : Wertung
  /-- Nach der Pflegeplatzerhebung (§ 28) besteht die begründete Aussicht, dass das Wohl des Kindes gewährleistet ist. -/
  wohlGewaehrleistet : Wertung

/-- Die Ausbildung liegt vor oder die Behörde darf und will von ihr absehen (§ 31 Abs 2 Satz 3: nur bei nahen Angehörigen
und wenn fachliche Gründe nicht entgegenstehen). -/
def ausbildungErledigt (b : Bewerbung) : Wertung :=
  if b.ausbildung then .ja
  else if b.naheAngehoerige && b.behoerdeSiehtAb then Wertung.nicht b.gruendeEntgegen
  else .nein

/-- § 31 Abs 2: Ist die Bewilligung zu erteilen? -/
def bewilligungZuErteilen (stichtag : Datum) (b : Bewerbung) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else Wertung.und (ausbildungErledigt b) (Wertung.und b.geeignet b.wohlGewaehrleistet)

/-- Gründe für einen Widerruf (§ 31 Abs 4). -/
structure WiderrufLage where
  /-- lit a: Die Voraussetzungen nach Abs 2 sind nicht mehr erfüllt. -/
  voraussetzungenWeggefallen : Wertung
  /-- lit b: Die Ausübung der Aufsicht wurde wiederholt nicht ermöglicht. -/
  aufsichtWiederholtVerhindert : Bool
  /-- lit c: Ein Auftrag zur Behebung erheblich und unmittelbar gefährdender Mängel wurde nicht fristgerecht erfüllt. -/
  gefaehrlicherMangelNichtBehoben : Bool

/-- § 31 Abs 4: Muss die Bewilligung widerrufen werden? -/
def widerrufPflicht (stichtag : Datum) (l : WiderrufLage) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else Wertung.oder l.voraussetzungenWeggefallen
    (Wertung.ofBool (l.aufsichtWiederholtVerhindert || l.gefaehrlicherMangelNichtBehoben))

/-- § 29 Abs 2: Genügt der Umfang der Ausbildung? Unter 60 Unterrichtsstunden nein; darüber `offen` (Inhalt nach Verordnung). -/
def ausbildungsUmfang (stichtag : Datum) (unterrichtsstunden : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2015, 12, 30⟩ then .offen
  else if unterrichtsstunden < 60 then .nein else .offen

/-- § 29 Abs 1 Satz 2: In die Ausbildung dürfen nur Personen aufgenommen werden, deren Eignung festgestellt wurde. -/
def aufnahmeInAusbildungZulaessig (stichtag : Datum) (eignungFestgestellt : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2015, 12, 30⟩ then .offen else Wertung.ofBool eignungFestgestellt

/-- § 32 Abs 1: Die Behörde hat Pflegekinder bis zum vollendeten 14. Lebensjahr in einem Pflegeverhältnis nach § 23 Abs 1 in
angemessenen Abständen, mindestens einmal jährlich, zu prüfen. -/
def aufsichtPflicht (stichtag : Datum) (l : PflegeLage) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen
  else if Datum.vollendetAmAnfang l.geburt stichtag 14 then .nein else pflegekind l

/-- § 36: Ist auf Antrag die befristete Pflegebewilligung während des Adoptionsverfahrens zu erteilen? Ohne Antrag und nach dem
rechtskräftigen Abschluss nicht. -/
def adoptionspflegeZuErteilen (stichtag : Datum) (antrag verfahrenAbgeschlossen uebernahmeNach35 : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen
  else Wertung.ofBool (antrag && !verfahrenAbgeschlossen && uebernahmeNach35)

/-! ## Sätze und Beispiele -/

example :
    adoptionspflegeZuErteilen ⟨2026, 1, 1⟩ true false true = .ja ∧ adoptionspflegeZuErteilen ⟨2026, 1, 1⟩ false false true = .nein ∧
    adoptionspflegeZuErteilen ⟨2026, 1, 1⟩ true true true = .nein ∧ adoptionspflegeZuErteilen ⟨2026, 1, 1⟩ true false false = .nein ∧
    adoptionspflegeZuErteilen ⟨2013, 12, 19⟩ true false true = .offen := by decide +kernel


/-- Mit übertragener Obsorge braucht das Pflegeverhältnis keine Bewilligung, gleich wie alt das Kind ist. -/
theorem tkjhg_obsorge_keine_bewilligung (stichtag : Datum) (l : PflegeLage) (h : Datum.lt stichtag ⟨2021, 2, 1⟩ = false)
    (ho : l.obsorgeUebertragen = true) : bewilligungNoetig stichtag l = .nein := by
  simp [bewilligungNoetig, h, ho]

/-- **Befund:** Bleiben nur nicht erheblich gefährdende Mängel wiederholt unbehoben, nennt § 31 Abs 4 keinen Widerrufsgrund
(Voraussetzungen erfüllt, Aufsicht ermöglicht). -/
theorem tkjhg_leichte_maengel_kein_widerrufsgrund (stichtag : Datum) (h : Datum.lt stichtag ⟨2021, 2, 1⟩ = false) :
    widerrufPflicht stichtag ⟨.nein, false, false⟩ = .nein := by
  simp [widerrufPflicht, h, Wertung.oder, Wertung.ofBool]

/-- Grenztage: geboren am 15. 6. 2012. Nahe Angehörige und Obsorgebetraute brauchen keine Bewilligung. -/
example :
    let l : PflegeLage := ⟨⟨2012, 6, 15⟩, .ja, false, false, false, false⟩
    bewilligungNoetig ⟨2026, 6, 14⟩ l = .ja ∧ bewilligungNoetig ⟨2026, 6, 15⟩ l = .nein ∧
    bewilligungNoetig ⟨2021, 1, 31⟩ l = .offen ∧ bewilligungNoetig ⟨2021, 2, 1⟩ l = .ja ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ { l with naheAngehoerige := true } = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ { l with elternOderBetraut := true } = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ { l with volleErziehung := true } = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ { l with dauerhaft := .nein } = .nein ∧
    pflegekind { l with naheAngehoerige := true, volleErziehung := true } = .ja ∧
    aufsichtPflicht ⟨2026, 6, 14⟩ l = .ja ∧ aufsichtPflicht ⟨2026, 6, 15⟩ l = .nein ∧
    aufsichtPflicht ⟨2013, 12, 19⟩ l = .offen ∧
    aufsichtPflicht ⟨2026, 6, 14⟩ { l with naheAngehoerige := true } = .nein := by decide +kernel

example :
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨true, false, false, .nein, .ja, .ja⟩ = .ja ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨false, true, true, .nein, .ja, .ja⟩ = .ja ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨false, true, true, .ja, .ja, .ja⟩ = .nein ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨false, false, true, .nein, .ja, .ja⟩ = .nein ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨false, true, false, .nein, .ja, .ja⟩ = .nein ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨true, false, false, .nein, .nein, .ja⟩ = .nein ∧
    bewilligungZuErteilen ⟨2026, 1, 1⟩ ⟨true, false, false, .nein, .ja, .offen⟩ = .offen ∧
    bewilligungZuErteilen ⟨2021, 1, 31⟩ ⟨true, false, false, .nein, .ja, .ja⟩ = .offen := by decide +kernel

example :
    widerrufPflicht ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ = .ja ∧ widerrufPflicht ⟨2026, 1, 1⟩ ⟨.nein, true, false⟩ = .ja ∧
    widerrufPflicht ⟨2026, 1, 1⟩ ⟨.nein, false, true⟩ = .ja ∧ widerrufPflicht ⟨2026, 1, 1⟩ ⟨.offen, false, false⟩ = .offen ∧
    widerrufPflicht ⟨2021, 1, 31⟩ ⟨.ja, false, false⟩ = .offen := by decide +kernel

example :
    ausbildungsUmfang ⟨2026, 1, 1⟩ 59 = .nein ∧ ausbildungsUmfang ⟨2026, 1, 1⟩ 60 = .offen ∧
    ausbildungsUmfang ⟨2015, 12, 29⟩ 0 = .offen ∧ aufnahmeInAusbildungZulaessig ⟨2026, 1, 1⟩ false = .nein ∧
    aufnahmeInAusbildungZulaessig ⟨2026, 1, 1⟩ true = .ja ∧ aufnahmeInAusbildungZulaessig ⟨2015, 12, 29⟩ true = .offen := by
  decide +kernel

end AustrianLawLean.TKJHG.Pflege
