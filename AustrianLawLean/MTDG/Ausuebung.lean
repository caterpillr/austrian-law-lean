import AustrianLawLean.MTDG.Berechtigung
import AustrianLawLean.HebG.Pflichten

/-!
# Berufsberechtigung, Berufssitz, Verschwiegenheit, Werbung und Logopädie-Ausnahme (§§ 27 bis 30, 35, 36, 39, 57 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummern: § 27 (`NOR40264032`),
§ 28 (`NOR40264033`), § 29 (`NOR40264034`), § 30 (`NOR40264035`), § 35 (`NOR40264040`), § 36 (`NOR40264041`), § 39 (`NOR40264044`),
§ 45 (`NOR40264050`), § 57 (`NOR40264062`), § 59 (`NOR40264064`), § 60 (`NOR40264065`).

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 27 Abs 1 Z 5 MTD-Gesetz 2024:** „in das Gesundheitsberuferegister gemäß Gesundheitsberuferegister-Gesetz (GBRG), BGBl. I Nr. 87/2016, eingetragen ist.“
* **§ 27 Abs 2 Z 2 MTD-Gesetz 2024:** „wenn nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen strafbaren Handlung bei Ausübung des MTD-Berufs zu befürchten ist.“
* **§ 28 Abs 2 MTD-Gesetz 2024:** „Die freiberufliche Berufsausübung hat persönlich und unmittelbar zu erfolgen.“
* **§ 29 Abs 2 MTD-Gesetz 2024:** „Studierende in Ausbildung zu einem MTD-Beruf sind nur zur unselbständigen Durchführung der entsprechenden fachlich-methodischen Kompetenzen ihres Berufsbildes unter Anleitung und Aufsicht einer fachkompetenten Person berechtigt.“
* **§ 30 Abs 2 MTD-Gesetz 2024:** „Jede / Jeder freiberuflich tätige Angehörige eines MTD-Berufs hat einen oder höchstens zwei Berufssitze in Österreich zu bestimmen.“
* **§ 30 Abs 3 MTD-Gesetz 2024:** „Die freiberufliche Ausübung eines MTD-Berufs ohne Berufssitz ist verboten.“
* **§ 30 Abs 6 MTD-Gesetz 2024:** „Kommt bei der Überprüfung gemäß Abs. 5 zu Tage, dass Missstände vorliegen, die für das Leben oder die Gesundheit von Patientinnen / Patienten eine Gefahr mit sich bringen, ist die Sperre des Berufssitzes bis zur Behebung dieser Missstände durch die Bezirksverwaltungsbehörde zu verfügen.“
* **§ 59 Abs 4 MTD-Gesetz 2024:** „Berufsangehörige, die mit Ablauf des 31. August 2024 mehr als zwei Berufssitze haben, dürfen diese entgegen der Bestimmung des § 30 Abs. 2 behalten.“
* **§ 36 Abs 1 MTD-Gesetz 2024:** „Angehörige der MTD-Berufe sind zur Verschwiegenheit über alle ihnen in Ausübung ihres Berufs anvertrauten oder bekannt gewordenen Geheimnisse verpflichtet.“
* **§ 39 Abs 1 MTD-Gesetz 2024:** „Im Zusammenhang mit der freiberuflichen Berufsausübung ist eine dem beruflichen Ansehen abträgliche, insbesondere jede vergleichende, diskriminierende oder unsachliche Anpreisung oder Werbung verboten.“
* **§ 39 Abs 2 MTD-Gesetz 2024:** „Rechtsgeschäfte, die gegen dieses Verbot verstoßen, sind nichtig. Leistungen aus solchen Rechtsgeschäften können zurückgefordert werden.“
* **§ 60 Abs 5 MTD-Gesetz 2024:** „§ 57 Abs. 3 und 4 treten mit Ablauf des 1. Jänner 2035 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. September 2024 (§ 60 Abs 1). Die Funktionen mit einem Tag geben für frühere Tage `none`; die übrigen
formulieren nur die Regel der gelesenen Fassung. § 57 Abs 3 und 4 (Logopädie) treten mit Ablauf des 1. Jänner 2035 außer Kraft
(§ 60 Abs 5): am 1. Jänner 2035 gelten sie noch, danach nicht. Das MTD-Gesetz 1992 ist nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026: `ris.py judikatur "MTDG 2024 §27"`, `"§30"`, `"§36"`, `"§39"` bei Vwgh und Justiz, je 0 Treffer;
keine Entscheidung ist eingearbeitet.

## Befunde

* **Ein Regelbeispiel entscheidet nur in eine Richtung (`regelbeispiel_schliesst_aus`):** Treffen beide Ziffern des § 27 Abs 2 zu, ist
  die Vertrauenswürdigkeit ausgeschlossen. Fehlt eine, sagt der Absatz nichts („insbesondere“), und es entscheidet die Gesamtwertung.
* **Bestandsschutz beim Berufssitz hat eine Grenze (`bestand_ohne_neuen_sitz`, `neuer_sitz_nur_bis_zwei`):** § 59 Abs 4 erlaubt,
  „diese“ Berufssitze zu behalten. Lesart: Ein neu begründeter Sitz zählt nicht zu „diesen“; mit ihm gelten wieder höchstens zwei.
* **Die Logopädie-Ausnahme läuft aus (`logopaedie_nach_2035_nicht`):** Ab 2. Jänner 2035 ist eine Tätigkeit ohne Berechtigung auch dann
  keine Ausnahme mehr, wenn alle Voraussetzungen des § 57 Abs 3 vorliegen.

## Annahmen

‚Mehr als einjährig‘ ist länger als zwölf Monate (Monate und Resttage, mehr als zwölf Monate). Ob die Verurteilung getilgt ist, die
Eignung, die Sprachkenntnisse und die Handlungsfähigkeit sind Eingaben. Beim Bestandsschutz (§ 59 Abs 4) zählt, wie viele Sitze am
31. August 2024 bestanden. „Die Verschwiegenheitspflicht besteht nicht“ wird als Ausnahme für die konkrete Offenbarung gelesen.

## Nicht modelliert

* @nicht-modelliert 20012653/p28/abs1: Umschreibung der Berufsausübung durch Verweis auf die Berufsbilder (§§ 4 bis 24): die Ziffern und die Anordnung in `MTDG/Kompetenzen.lean` und `MTDG/Anordnung.lean`.
* @nicht-modelliert 20012653/p28/abs3: Telemedizin: „kann erfolgen“ unter der Bedingung der Vertretbarkeit, Aufklärung; keine Zahl und keine Frist.
* @nicht-modelliert 20012653/p30/abs1: Begriff des Berufssitzes (Ort); Tatsachenfrage, Eingabe.
* @nicht-modelliert 20012653/p30/abs5/satz1: Pflicht, den Berufssitz hygienisch zu halten; die Folge eines Mangels steht in `massnahme`.
* @nicht-modelliert 20012653/p30/abs5/satz2: Regelmäßige Überprüfung durch die Amtsärztin oder den Amtsarzt: Vollzug.
* @nicht-modelliert 20012653/p30/abs5/satz3: Anlass für eine Überprüfung: Vollzug.
* @nicht-modelliert 20012653/p35/abs3: Informationen über die Berufshaftpflichtversicherung bereitstellen: Informationspflicht ohne Voraussetzung.
* @nicht-modelliert 20012653/p39/abs3: Aufklärung über Behandlungsablauf, Kosten und Versicherungsschutz: Inhalte ohne Schwelle.
* @nicht-modelliert 20012653/p57/abs2: Versuch.
* @nicht-modelliert 20012653/p45/abs1: Beschreibung des Anpassungslehrgangs (Ort, Zusatzausbildung, Bewertung).
* @nicht-modelliert 20012653/p45/abs2/satz2: Aufzeichnungen über die Tätigkeiten und ihre Abzeichnung.
* @nicht-modelliert 20012653/p45/abs2/z1: Abzeichnung der Aufzeichnungen mit Kurzbeurteilung: Aufzeichnungspflicht.
* @nicht-modelliert 20012653/p45/abs2/z2: Vorlage der Aufzeichnungen zur Bewertung: Aufzeichnungspflicht.
* @nicht-modelliert 20012653/p45/abs2/s1: Schlusswort ‚sind‘ der Aufzeichnungspflicht.
* @nicht-modelliert 20012653/p59/abs1: Fortbestand alter Berufsberechtigungen: Eingabe `altberechtigt` in `berechtigt`.
* @nicht-modelliert 20012653/p59/abs2: Fortbestand alter Bescheide.
* @nicht-modelliert 20012653/p59/abs3: Anhängige Verfahren: Eingabe `anhaengig` in `MTDG/Anerkennung.lean`.
* @nicht-modelliert 20012653/p59/abs5: in `MTDG/Pflichten.lean`.
* @nicht-modelliert 20012653/p60/abs1: Inkrafttreten am 1. September 2024: als `inkrafttreten` geführt.
* @nicht-modelliert 20012653/p60/abs2: §§ 4 ff Z 4 (Verordnung von Arzneimitteln) erst ab 1. September 2025: in `MTDG/Kompetenzen.lean`.
* @nicht-modelliert 20012653/p60/abs3: Außerkrafttreten des MTD-Gesetzes 1992 mit Ausnahme seines § 3 Abs 5: Folge für das alte Gesetz.
* @nicht-modelliert 20012653/p60/abs4: Außerkrafttreten von § 3 Abs 5 MTD-Gesetz 1992 am 31. August 2027: das alte Gesetz ist nicht gelesen.
* @nicht-modelliert 20012653/p57/abs1/satz1: Strafrahmen bis 5 000 Euro: `MTDG.Berechtigung.hoechststrafeMTDG`.
* @nicht-modelliert 20012653/p57/abs1/z3: Titelführung: `MTDG/Berechtigung.lean`.
* § 25 (allgemeine Kompetenzen: Katalog). § 26 und die §§ 32 und 33 stehen in `MTDG/Notfall.lean`.
* §§ 57 Abs 1 Z 1 in Verbindung mit anderen Gesetzen: ob eine andere gesetzliche Vorschrift berechtigt, ist Teil der Eingabe `berechtigt`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27 bis 30, 35, 36, 39, 45 Abs 2, 57 Abs 1, 3 und 4 MTD-Gesetz 2024 | `regelbeispiel_schliesst_aus`, `neuer_sitz_nur_bis_zwei`, `logopaedie_nach_2035_nicht`

namespace AustrianLawLean.MTDG.Ausuebung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-- Inkrafttreten (§ 60 Abs 1). -/
def inkrafttreten : Datum := ⟨2024, 9, 1⟩

/-! ## § 27: Berufsberechtigung -/

/-- Eine Verurteilung im Sinn des § 27 Abs 2 Z 1: vorsätzlich, Freiheitsstrafe in Monaten und Resttagen, nicht getilgt. -/
structure Verurteilung where
  vorsatz : Bool
  monate : Nat
  tage : Nat
  getilgt : Bool

/-- § 27 Abs 2 Z 1: vorsätzlich, mehr als ein Jahr, nicht getilgt.
@key 20012653/p27/abs2/z1 -/
def schwereVerurteilung (v : Verurteilung) : Bool :=
  v.vorsatz && !v.getilgt && (decide (12 < v.monate) || (v.monate == 12 && decide (0 < v.tage)))

/-- § 27 Abs 2: Vertrauenswürdigkeit. `allgemein` ist die Gesamtwertung, `befuerchtet` die Prognose der Z 2. Trifft das Regelbeispiel
zu, ist sie ausgeschlossen; sonst entscheidet die Gesamtwertung, weil der Absatz mit „insbesondere“ nur ein Beispiel nennt. Bei offener
Prognose und schwerer Verurteilung bleibt ein `ja` der Gesamtwertung offen.
@key 20012653/p27/abs2/satz1
@key 20012653/p27/abs2/z2 -/
def vertrauenswuerdig (allgemein befuerchtet : Wertung) (strafe : Verurteilung) : Wertung :=
  Wertung.und allgemein (Wertung.nicht (Wertung.und (Wertung.ofBool (schwereVerurteilung strafe)) befuerchtet))

/-- Liegen beide Ziffern vor, ist die Vertrauenswürdigkeit ausgeschlossen, was auch immer die Gesamtwertung sagt. -/
theorem regelbeispiel_schliesst_aus (a : Wertung) (v : Verurteilung) (h : schwereVerurteilung v = true) :
    vertrauenswuerdig a .ja v = .nein := by
  cases a <;> simp [vertrauenswuerdig, h, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Ohne schwere Verurteilung entscheidet allein die Gesamtwertung. -/
theorem ohne_regelbeispiel_gesamtwertung (a b : Wertung) (v : Verurteilung) (h : schwereVerurteilung v = false) :
    vertrauenswuerdig a b v = a := by
  cases a <;> cases b <;> simp [vertrauenswuerdig, h, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Die Grenze: genau ein Jahr genügt nicht, ein Tag mehr genügt. -/
theorem ausuebung_ein_jahr_grenze :
    schwereVerurteilung ⟨true, 12, 0, false⟩ = false ∧ schwereVerurteilung ⟨true, 12, 1, false⟩ = true ∧
    schwereVerurteilung ⟨false, 24, 0, false⟩ = false ∧ schwereVerurteilung ⟨true, 24, 0, true⟩ = false := by
  decide

/-- Die Qualifikationsnachweise des § 27 Abs 3 Z 1 bis 7 mit den dort genannten Bedingungen. -/
inductive Nachweis where
  /-- Z 1: FH-Bachelorurkunde; sie muss die Berufsbezeichnung nach § 1 Abs 1 enthalten. -/
  | fhBachelor (enthaeltBezeichnung : Bool)
  /-- Z 2: Diplom einer Akademie nach dem MTD-Gesetz 1992. -/
  | akademie
  /-- Z 3: Diplom einer medizinisch-technischen Schule (BGBl. Nr. 102/1961). -/
  | medizinischTechnischeSchule
  /-- Z 4: ausländische Urkunde, deren FH-Grad nostrifiziert wurde. -/
  | auslandNostrifiziert (nostrifiziert : Bool)
  /-- Z 5: ausländische Urkunde mit festgestellter Gleichwertigkeit und erfüllten Bedingungen. -/
  | auslandGleichwertig (gleichwertigkeitFestgestellt bedingungenErfuellt : Bool)
  /-- Z 6 und 7: EWR- oder Schweizer Urkunde mit Anerkennung (§ 44 oder §§ 6b ff. MTD-Gesetz) und erfüllten Ausgleichsmaßnahmen. -/
  | ewrAnerkannt (anerkannt ausgleichErfuellt : Bool)

/-- § 27 Abs 3: zählt die Urkunde als Qualifikationsnachweis?
@key 20012653/p27/abs3 -/
def nachweisZaehlt : Nachweis → Bool
  | .fhBachelor b => b
  | .akademie => true
  | .medizinischTechnischeSchule => true
  | .auslandNostrifiziert n => n
  | .auslandGleichwertig g e => g && e
  | .ewrAnerkannt a e => a && e

example : nachweisZaehlt (.fhBachelor false) = false ∧ nachweisZaehlt (.auslandGleichwertig true false) = false ∧
    nachweisZaehlt (.ewrAnerkannt true true) = true ∧ nachweisZaehlt .akademie = true ∧
    nachweisZaehlt (.auslandNostrifiziert true) = true ∧ nachweisZaehlt .medizinischTechnischeSchule = true := by decide

/-- Die Voraussetzungen des § 27 Abs 1 Z 1 bis 5. -/
structure Voraussetzungen where
  handlungsfaehig : Wertung
  gesundheitlichGeeignet : Wertung
  vertrauenswuerdig : Wertung
  nachweis : Nachweis
  sprachkenntnisse : Wertung
  imRegister : Bool

/-- § 27 Abs 1: alle fünf Voraussetzungen (`nein` heißt nur „nicht nach § 27“; §§ 49 und 50 berechtigen ohne ihn); ein feststehender Mangel entscheidet vor offenen Wertungen.
@key 20012653/p27/abs1 -/
def berechtigt27 (v : Voraussetzungen) : Wertung :=
  Wertung.und v.handlungsfaehig (Wertung.und v.gesundheitlichGeeignet (Wertung.und v.vertrauenswuerdig
    (Wertung.und (Wertung.ofBool (nachweisZaehlt v.nachweis))
      (Wertung.und v.sprachkenntnisse (Wertung.ofBool v.imRegister)))))

/-- § 27 Abs 1 mit § 59 Abs 1: Berechtigungen nach dem alten MTD-Gesetz „bleiben aufrecht“. Mit Registereintrag ist das `ja` (die
Entziehung nach § 31 bleibt möglich, `MTDG/Pflichten.lean`). Ohne Eintrag ist offen, ob § 59 Abs 1 auch von § 27 Abs 1 Z 5 befreit
(*Lesart*: der Text sagt es nicht). `none` vor dem 1. September 2024. -/
def berechtigt (stichtag : Datum) (altberechtigt : Bool) (v : Voraussetzungen) : Option Wertung :=
  abStichtag inkrafttreten stichtag
    (if altberechtigt then (if v.imRegister then .ja else .offen) else berechtigt27 v)

/-- Ohne Eintrag im Register ist niemand neu berechtigt, gleich wie die Wertungen ausgehen. -/
theorem ohne_register_nicht (v : Voraussetzungen) (h : v.imRegister = false) : berechtigt27 v = .nein := by
  obtain ⟨a, b, c, n, s, r⟩ := v
  subst h
  cases a <;> cases b <;> cases c <;> cases s <;> cases hn : nachweisZaehlt n <;>
    simp [berechtigt27, hn, Wertung.und, Wertung.ofBool]

/-- Beispiel: alle Voraussetzungen erfüllt. -/
def musterVoll : Voraussetzungen := ⟨.ja, .ja, .ja, .fhBachelor true, .ja, true⟩

example : berechtigt27 musterVoll = .ja ∧ berechtigt27 { musterVoll with sprachkenntnisse := .offen } = .offen ∧
    berechtigt27 { musterVoll with sprachkenntnisse := .offen, imRegister := false } = .nein := by decide
example : berechtigt ⟨2024, 8, 31⟩ false musterVoll = none ∧ berechtigt ⟨2024, 9, 1⟩ false musterVoll = some .ja ∧
    berechtigt ⟨2024, 9, 1⟩ true musterVoll = some .ja ∧
    berechtigt ⟨2024, 9, 1⟩ true { musterVoll with imRegister := false } = some .offen := by decide +kernel

/-! ## §§ 28, 29 und 45: Tätigkeit unter Aufsicht und Hilfspersonen -/

/-- Einsatz im Anpassungslehrgang. -/
structure Anpassungseinsatz where
  unselbstaendig : Bool
  unterAnleitungUndAufsicht : Bool
  durchQualifizierteBerufsangehoerige : Bool
  inOesterreich : Bool
  /-- § 45 Abs 2: unmittelbarer Zusammenhang mit den zu erlernenden Fähigkeiten und Fertigkeiten. -/
  unmittelbarerZusammenhang : Bool

/-- § 29 Abs 1 mit § 45 Abs 2 Satz 1. Alle dort genannten Bedingungen sind Eingaben; `false` heißt, dass eine fehlt.
@key 20012653/p29/abs1
@key 20012653/p45/abs2/satz1 -/
def anpassungsEinsatzZulaessig (e : Anpassungseinsatz) : Bool :=
  e.unselbstaendig && e.unterAnleitungUndAufsicht && e.durchQualifizierteBerufsangehoerige && e.inOesterreich && e.unmittelbarerZusammenhang

/-- Einsatz von Studierenden. -/
structure Studierendeneinsatz where
  unselbstaendig : Bool
  kompetenzenDesBerufsbildes : Bool
  unterAnleitungUndAufsicht : Bool
  fachkompetentePerson : Bool

/-- § 29 Abs 2.
@key 20012653/p29/abs2 -/
def studierendenEinsatzZulaessig (e : Studierendeneinsatz) : Bool :=
  e.unselbstaendig && e.kompetenzenDesBerufsbildes && e.unterAnleitungUndAufsicht && e.fachkompetentePerson

example : anpassungsEinsatzZulaessig ⟨true, true, true, true, true⟩ = true ∧ anpassungsEinsatzZulaessig ⟨true, true, true, true, false⟩ = false ∧
    studierendenEinsatzZulaessig ⟨true, true, true, true⟩ = true ∧ studierendenEinsatzZulaessig ⟨false, true, true, true⟩ = false ∧
    studierendenEinsatzZulaessig ⟨true, true, true, false⟩ = false := by decide

/-- § 28 Abs 2: die freiberufliche Ausübung ist persönlich; Hilfspersonen dürfen helfen, wenn sie nach genauen Anordnungen **und** unter
Aufsicht handeln. `none`: keine freiberufliche Ausübung (Satz 1 und 2 gelten dafür nicht).
@key 20012653/p28/abs2 -/
def hilfspersonZulaessig (freiberuflich nachGenauenAnordnungen unterAufsicht : Bool) : Option Bool :=
  if freiberuflich then some (nachGenauenAnordnungen && unterAufsicht) else none

example : hilfspersonZulaessig true true true = some true ∧ hilfspersonZulaessig true true false = some false ∧
    hilfspersonZulaessig false true true = none := by decide

/-- § 28 Abs 4: Mit partiellem Berufszugang ist der Tätigkeitsbereich auf die anerkannten Tätigkeiten beschränkt. `true` heißt
nur, dass diese Beschränkung nicht entgegensteht (die übrigen Berufspflichten sind damit nicht geprüft).
@key 20012653/p28/abs4 -/
def partiellErlaubt (imHerkunftsstaatBefaehigt anerkanntNach49 : Bool) : Bool := imHerkunftsstaatBefaehigt && anerkanntNach49

example : partiellErlaubt true true = true ∧ partiellErlaubt true false = false := by decide

/-! ## § 30: Berufssitz (mit § 59 Abs 4) -/

/-- Lage der Berufssitze einer freiberuflich tätigen Person in Österreich. -/
structure Sitze where
  /-- Zahl der am 31. August 2024 bestehenden Sitze (0, wenn damals nicht freiberuflich). -/
  am31August2024 : Nat
  /-- Von diesen heute noch behalten. -/
  behalten : Nat
  /-- Seither neu begründet. -/
  neu : Nat
  /-- Nur vorübergehende Dienstleistung nach § 50. -/
  nurDienstleistung50 : Bool

/-- § 30 Abs 2 bis 4 mit § 59 Abs 4 (Lesart: der Bestandsschutz gilt für „diese“ Sitze, nicht für neue). `none` vor dem 1. September 2024,
wenn mehr behalten würden, als es gab, oder wenn jemand nur vorübergehende Dienstleistungen erbringt (§ 30 Abs 4) und doch
Sitze in Österreich führt (unmögliche Eingaben).
@key 20012653/p30/abs2
@key 20012653/p30/abs3
@key 20012653/p30/abs4
@key 20012653/p59/abs4 -/
def sitzeZulaessig (tag : Datum) (s : Sitze) : Option Bool :=
  if Datum.lt tag inkrafttreten || decide (s.am31August2024 < s.behalten) ||
      (s.nurDienstleistung50 && decide (0 < s.behalten + s.neu)) then none
  else if s.nurDienstleistung50 then some true
  else if s.neu == 0 && decide (2 < s.am31August2024) then some (decide (0 < s.behalten))
  else some (decide (0 < s.behalten + s.neu) && decide (s.behalten + s.neu ≤ 2))

/-- Mit Bestandsschutz dürfen mehr als zwei Sitze bleiben, solange kein neuer dazukommt. -/
theorem bestand_ohne_neuen_sitz (tag : Datum) (h : Datum.lt tag inkrafttreten = false) (n b : Nat) (hn : 2 < n) (hb : b ≤ n)
    (hp : 0 < b) : sitzeZulaessig tag ⟨n, b, 0, false⟩ = some true := by
  have : ¬ n < b := by omega
  simp [sitzeZulaessig, h, this, hn, hp]

/-- Wer einen neuen Sitz begründet, darf insgesamt höchstens zwei haben, auch mit Bestandsschutz. -/
theorem neuer_sitz_nur_bis_zwei (tag : Datum) (s : Sitze) (hn : 0 < s.neu) (h : 2 < s.behalten + s.neu)
    (hd : s.nurDienstleistung50 = false) : sitzeZulaessig tag s ≠ some true := by
  have h0 : (s.neu == 0) = false := by simp; omega
  have h2 : ¬ s.behalten + s.neu ≤ 2 := by omega
  unfold sitzeZulaessig
  split
  · simp
  · simp [hd, h0, h2]

example : sitzeZulaessig ⟨2026, 1, 1⟩ ⟨3, 3, 0, false⟩ = some true ∧ sitzeZulaessig ⟨2026, 1, 1⟩ ⟨3, 2, 1, false⟩ = some false ∧
    sitzeZulaessig ⟨2026, 1, 1⟩ ⟨0, 0, 2, false⟩ = some true ∧ sitzeZulaessig ⟨2026, 1, 1⟩ ⟨0, 0, 3, false⟩ = some false ∧
    sitzeZulaessig ⟨2026, 1, 1⟩ ⟨0, 0, 0, false⟩ = some false ∧ sitzeZulaessig ⟨2026, 1, 1⟩ ⟨0, 0, 0, true⟩ = some true ∧
    sitzeZulaessig ⟨2024, 8, 31⟩ ⟨0, 0, 1, false⟩ = none ∧ sitzeZulaessig ⟨2026, 1, 1⟩ ⟨1, 2, 0, false⟩ = none ∧
    sitzeZulaessig ⟨2026, 1, 1⟩ ⟨0, 0, 1, true⟩ = none ∧ sitzeZulaessig ⟨2026, 1, 1⟩ ⟨1, 1, 0, true⟩ = none := by
  decide +kernel

/-- Nach einem Verlust aller alten Sitze bleibt kein Bestand; ein einzelner Sitz genügt. -/
example : sitzeZulaessig ⟨2026, 1, 1⟩ ⟨3, 0, 0, false⟩ = some false ∧ sitzeZulaessig ⟨2026, 1, 1⟩ ⟨1, 1, 0, false⟩ = some true := by
  decide +kernel

/-! ## § 30 Abs 5 und 6: Überprüfung des Berufssitzes -/

/-- Was die Behörde nach der Überprüfung zu tun hat; beides kann nebeneinander stehen. -/
structure Massnahmen where
  /-- Abs 6: Sperre bis zur Behebung. -/
  sperre : Wertung
  /-- Abs 5: Aufforderung, die Mängel in angemessener Frist zu beheben. -/
  aufforderung : Wertung
  deriving DecidableEq, Repr

/-- § 30 Abs 5 Satz 4 und Abs 6.
@key 20012653/p30/abs5/satz4
@key 20012653/p30/abs6 -/
def massnahme (hygienisch gefahrDurchMissstaende : Wertung) : Massnahmen :=
  ⟨gefahrDurchMissstaende, Wertung.nicht hygienisch⟩

/-- Fehlt die Hygiene, ist aufzufordern, auch wenn die Gefahr noch offen ist. -/
theorem aufforderung_steht_fest (g : Wertung) : (massnahme .nein g).aufforderung = .ja := by cases g <;> rfl

example : massnahme .nein .offen = ⟨.offen, .ja⟩ ∧ massnahme .ja .nein = ⟨.nein, .nein⟩ ∧ (massnahme .offen .ja).sperre = .ja := by
  decide

/-! ## §§ 35 und 36: Auskunft und Verschwiegenheit -/

/-- An wen Auskunft erteilt werden soll. -/
inductive Empfaenger where
  | betroffene
  | vertretung
  /-- Andere Angehörige der Gesundheitsberufe, die behandeln oder pflegen; `erforderlich`: die Auskunft ist dafür erforderlich. -/
  | gesundheitsberuf (behandelt : Bool) (erforderlich : Wertung)
  | sonstige

/-- § 35 Abs 1 und 2: besteht eine Auskunftspflicht über die gesetzten Maßnahmen? `none`: § 35 nennt den Empfänger nicht (die
Verschwiegenheit des § 36 bleibt).
@key 20012653/p35/abs1
@key 20012653/p35/abs2 -/
def auskunftsPflicht : Empfaenger → Option Wertung
  | .betroffene => some .ja
  | .vertretung => some .ja
  | .gesundheitsberuf true e => some e
  | .gesundheitsberuf false _ => none
  | .sonstige => none

example : auskunftsPflicht .betroffene = some .ja ∧ auskunftsPflicht .sonstige = none ∧
    auskunftsPflicht (.gesundheitsberuf true .offen) = some .offen ∧
    auskunftsPflicht (.gesundheitsberuf false .ja) = none ∧ auskunftsPflicht .vertretung = some .ja := by decide

/-- Die Gründe des § 36 Abs 2 und 3 für eine Offenbarung. -/
structure Offenbarungsgruende where
  /-- Abs 2 Z 1: die betroffene Person hat entbunden. -/
  entbunden : Bool
  /-- Abs 2 Z 2: notwendig für die dort genannten öffentlichen Interessen und Schutzgüter. -/
  notwendig : Wertung
  /-- Abs 2 Z 3: erforderlich zur Honorarabrechnung mit Sozialversicherung oder Krankenfürsorgeanstalt. -/
  abrechnung : Wertung
  /-- Abs 3: soweit damit eine Anzeige nach § 37 oder eine Mitteilung nach § 37 B-KJHG 2013 erfüllt wird. -/
  anzeigeOderMitteilung : Wertung
  /-- Die Offenbarung ist gesetzlich geboten: Auskunft nach § 35 Abs 1 (Betroffene und Vertretung) oder Abs 2
  (Behandelnde), Einsicht nach § 34 Abs 2 oder Information nach § 33 Abs 2. -/
  gebotenNachGesetz : Wertung

/-- § 36 Abs 1 bis 3: verletzt die Offenbarung eines beruflich anvertrauten Geheimnisses die Verschwiegenheit? `nein` heißt nur, dass
§ 36 nicht entgegensteht (andere Gesetze sind nicht geprüft). § 36 Abs 2 und 3 nennen die nach §§ 33 bis 35 gebotene
Auskunft nicht; greift kein genannter Grund, ist in diesem Fall offen, ob die gebotene Auskunft verletzt (*Lesart*: ein Gebot und ein
Verbot zugleich soll das Modell nicht behaupten).
@key 20012653/p36/abs1
@key 20012653/p36/abs2
@key 20012653/p36/abs3 -/
def verletztVerschwiegenheit (g : Offenbarungsgruende) : Wertung :=
  match Wertung.nicht (Wertung.oder (Wertung.ofBool g.entbunden) (Wertung.oder g.notwendig (Wertung.oder g.abrechnung g.anzeigeOderMitteilung))) with
  | .ja => if g.gebotenNachGesetz = .nein then .ja else .offen
  | w => w

/-- Keiner der Gründe und keine gebotene Auskunft: die Offenbarung verletzt die Verschwiegenheit. -/
theorem ohne_grund_verletzt : verletztVerschwiegenheit ⟨false, .nein, .nein, .nein, .nein⟩ = .ja := by decide

/-- Die Entbindung genügt, auch wenn alles andere offen ist. -/
theorem entbindung_genuegt (a b c d : Wertung) : verletztVerschwiegenheit ⟨true, a, b, c, d⟩ = .nein := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : verletztVerschwiegenheit ⟨false, .offen, .nein, .nein, .nein⟩ = .offen ∧
    verletztVerschwiegenheit ⟨false, .nein, .nein, .ja, .nein⟩ = .nein ∧
    verletztVerschwiegenheit ⟨false, .nein, .nein, .nein, .ja⟩ = .offen := by decide

/-! ## § 39: Werbung, Provision, Rechnung -/

/-- Eigenschaften einer Anpreisung oder Werbung im Zusammenhang mit der freiberuflichen Ausübung. -/
structure Werbung where
  abtraeglich : Wertung
  vergleichend : Wertung
  diskriminierend : Wertung
  unsachlich : Wertung

/-- § 39 Abs 1: „Im Zusammenhang mit der freiberuflichen Berufsausübung“ ist eine dem Ansehen abträgliche Werbung
verboten, „insbesondere jede“ vergleichende, diskriminierende oder unsachliche (die drei sind darum immer verboten).
`none`: kein Zusammenhang mit freiberuflicher Ausübung, § 39 sagt dazu nichts.
@key 20012653/p39/abs1 -/
def werbungVerboten (freiberuflich : Bool) (w : Werbung) : Option Wertung :=
  if freiberuflich then
    some (Wertung.oder w.abtraeglich (Wertung.oder w.vergleichend (Wertung.oder w.diskriminierend w.unsachlich)))
  else none

/-- Vergleichende Werbung ist verboten, auch wenn sie dem Ansehen nicht abträglich wäre. -/
theorem vergleichende_immer_verboten (w : Werbung) (h : w.vergleichend = .ja) : werbungVerboten true w = some .ja := by
  obtain ⟨a, v, d, u⟩ := w
  subst h
  cases a <;> cases d <;> cases u <;> rfl

example : werbungVerboten true ⟨.nein, .nein, .nein, .nein⟩ = some .nein ∧ werbungVerboten true ⟨.ja, .nein, .nein, .nein⟩ = some .ja ∧
    werbungVerboten true ⟨.nein, .nein, .offen, .nein⟩ = some .offen ∧
    werbungVerboten false ⟨.ja, .ja, .ja, .ja⟩ = none := by decide

/-- § 39 Abs 2: Vergütungen „für die Zuweisung von Personen an sie oder durch sie“ sind verboten; das Rechtsgeschäft ist nichtig und
Leistungen daraus können zurückgefordert werden. `fuerZuweisung`: die Vergütung ist für eine Zuweisung; `vonOderAnAngehoerige`: die
zugewiesene Person wird an die Angehörigen des MTD-Berufs oder durch sie zugewiesen.
@key 20012653/p39/abs2 -/
def nichtigWegenProvision (fuerZuweisung vonOderAnAngehoerige : Wertung) : Wertung := Wertung.und fuerZuweisung vonOderAnAngehoerige

example : nichtigWegenProvision .ja .ja = .ja ∧ nichtigWegenProvision .nein .offen = .nein ∧ nichtigWegenProvision .ja .offen = .offen := by
  decide

/-- § 39 Abs 4: Rechnung nach erbrachter Leistung, sofern nicht direkt mit Sozialversicherung, Krankenfürsorge oder anderem
Kostenträger verrechnet wird. `none`: nicht freiberuflich (*Lesart*: Abs 4 nennt „freiberuflich“ nicht, wohl aber der Abs 3, an den er
anschließt; eine angestellte Person stellt keine eigene Rechnung aus).
@key 20012653/p39/abs4 -/
def rechnungPflicht (freiberuflich direktVerrechnet : Bool) : Option Bool :=
  if freiberuflich then some (!direktVerrechnet) else none

example : rechnungPflicht true false = some true ∧ rechnungPflicht true true = some false ∧ rechnungPflicht false false = none := by
  decide

/-! ## § 57: Tätigkeit ohne Berechtigung, Logopädie-Ausnahme, Pflichtverletzungen -/

/-- Die Lage nach § 57 Abs 3 Z 1 und 2. -/
structure Logopaedieausnahme where
  taetigkeitDerLogopaedie : Bool
  /-- Beginn des Dienstverhältnisses zu einer Krankenanstalt in Österreich (`none`: keines). -/
  dienstverhaeltnisSeit : Option Datum
  /-- Besteht das Dienstverhältnis am geprüften Tag? -/
  besteht : Bool
  konkreteAnordnung : Bool
  aufsicht : Bool
  /-- Studium der Klinischen Linguistik oder sprachwissenschaftliches Studium mit diesem Schwerpunkt an einer österreichischen Universität. -/
  klinischeLinguistik : Bool

/-- § 57 Abs 3 mit § 60 Abs 5: ausgenommen von § 57 Abs 1 Z 1 ist, wer alle Voraussetzungen erfüllt; das Dienstverhältnis besteht
„spätestens seit dem 1. Jänner 2025“. `none` vor dem 1. September 2024 und bei einem angeblich bestehenden Dienstverhältnis,
das keinen Beginn hat oder erst nach dem geprüften Tag beginnt (unmögliche Eingabe); nach dem 1. Jänner 2035 ist die
Ausnahme außer Kraft.
@key 20012653/p57/abs3
@key 20012653/p60/abs5 -/
def logopaedieAusgenommen (tag : Datum) (a : Logopaedieausnahme) : Option Bool :=
  if Datum.lt tag inkrafttreten ||
      (a.besteht && (match a.dienstverhaeltnisSeit with | none => true | some d => Datum.lt tag d)) then none
  else some (Datum.le tag ⟨2035, 1, 1⟩ && a.taetigkeitDerLogopaedie && a.besteht &&
    (match a.dienstverhaeltnisSeit with | none => false | some d => Datum.le d ⟨2025, 1, 1⟩) &&
    a.konkreteAnordnung && a.aufsicht && a.klinischeLinguistik)

/-- Nach dem 1. Jänner 2035 gibt es die Ausnahme nicht mehr. -/
theorem logopaedie_nach_2035_nicht (a : Logopaedieausnahme) (tag : Datum) (h : Datum.le tag ⟨2035, 1, 1⟩ = false) :
    logopaedieAusgenommen tag a ≠ some true := by
  unfold logopaedieAusgenommen
  split
  · simp
  · simp [h]

/-- Beispiel: alle Voraussetzungen. -/
def musterLogopaedie : Logopaedieausnahme := ⟨true, some ⟨2025, 1, 1⟩, true, true, true, true⟩

/-- Die Grenzen: das Dienstverhältnis spätestens am 1. Jänner 2025, die Ausnahme bis einschließlich 1. Jänner 2035. -/
theorem logopaedie_grenzen :
    logopaedieAusgenommen ⟨2035, 1, 1⟩ musterLogopaedie = some true ∧
    logopaedieAusgenommen ⟨2035, 1, 2⟩ musterLogopaedie = some false ∧
    logopaedieAusgenommen ⟨2026, 1, 1⟩ { musterLogopaedie with dienstverhaeltnisSeit := some ⟨2025, 1, 2⟩ } = some false ∧
    logopaedieAusgenommen ⟨2024, 8, 31⟩ musterLogopaedie = none ∧
    logopaedieAusgenommen ⟨2026, 1, 1⟩ { musterLogopaedie with dienstverhaeltnisSeit := some ⟨2027, 1, 1⟩ } = none ∧
    logopaedieAusgenommen ⟨2026, 1, 1⟩ { musterLogopaedie with dienstverhaeltnisSeit := none } = none ∧
    logopaedieAusgenommen ⟨2026, 1, 1⟩ { musterLogopaedie with dienstverhaeltnisSeit := some ⟨2026, 1, 1⟩ } = some false ∧
    logopaedieAusgenommen ⟨2026, 1, 1⟩ { musterLogopaedie with aufsicht := false } = some false := by
  decide +kernel

/-- Am Tag des Inkrafttretens gilt die Ausnahme schon. -/
example : logopaedieAusgenommen ⟨2024, 9, 1⟩ { musterLogopaedie with dienstverhaeltnisSeit := some ⟨2024, 1, 1⟩ } = some true := by
  decide +kernel

/-- § 57 Abs 1 Z 1 und Abs 3: eine Tätigkeit ohne Berechtigung in der Humanmedizin ist Übertretung, außer bei den §§ 25 und 26 oder der
Logopädie-Ausnahme. `false` heißt nur, dass Z 1 nicht greift.
@key 20012653/p57/abs1/z1 -/
def uebertretungZ1 (tag : Datum) (humanmedizin berechtigtFuerTaetigkeit unter25oder26 : Bool) (a : Logopaedieausnahme) : Option Bool :=
  (logopaedieAusgenommen tag a).map fun ausg => humanmedizin && !berechtigtFuerTaetigkeit && !unter25oder26 && !ausg

/-- § 57 Abs 1 Z 2 und Abs 4: das Heranziehen einer nicht berechtigten Person, außer wenn sie nach Abs 3 ausgenommen ist.
@key 20012653/p57/abs1/z2
@key 20012653/p57/abs4 -/
def uebertretungZ2 (tag : Datum) (herangezogenBerechtigt : Bool) (a : Logopaedieausnahme) : Option Bool :=
  (logopaedieAusgenommen tag a).map fun ausg => !herangezogenBerechtigt && !ausg

example : uebertretungZ1 ⟨2026, 1, 1⟩ true false false musterLogopaedie = some false ∧
    uebertretungZ1 ⟨2036, 1, 1⟩ true false false musterLogopaedie = some true ∧
    uebertretungZ1 ⟨2036, 1, 1⟩ true false true musterLogopaedie = some false ∧
    uebertretungZ1 ⟨2036, 1, 1⟩ false false false musterLogopaedie = some false ∧
    uebertretungZ2 ⟨2026, 1, 1⟩ false musterLogopaedie = some false ∧
    uebertretungZ2 ⟨2036, 1, 1⟩ false musterLogopaedie = some true := by decide +kernel

/-- Die in § 57 Abs 1 Z 4 genannten Bestimmungen; `true`: ein Verstoß ist Verwaltungsübertretung nach Z 4.
@key 20012653/p57/abs1/z4 -/
def nachZ4Strafbar (paragraph : Nat) (absatz : Nat) : Bool :=
  (paragraph == 3 && absatz == 5) || paragraph == 30 || paragraph == 32 || (decide (34 ≤ paragraph) && decide (paragraph ≤ 40)) ||
    (paragraph == 49 && absatz == 3) || (paragraph == 50 && (absatz == 2 || absatz == 3))

/-- § 31 (Entziehung) und § 33 (Zusammenarbeit) stehen nicht in der Aufzählung; § 39 (Werbung, Provision) und § 36 schon. -/
theorem z4_aufzaehlung :
    nachZ4Strafbar 31 1 = false ∧ nachZ4Strafbar 33 1 = false ∧ nachZ4Strafbar 36 1 = true ∧ nachZ4Strafbar 39 2 = true ∧
    nachZ4Strafbar 3 5 = true ∧ nachZ4Strafbar 3 1 = false ∧ nachZ4Strafbar 49 3 = true ∧ nachZ4Strafbar 49 1 = false ∧
    nachZ4Strafbar 50 2 = true ∧ nachZ4Strafbar 50 3 = true ∧ nachZ4Strafbar 50 5 = false ∧ nachZ4Strafbar 40 1 = true ∧
    nachZ4Strafbar 34 1 = true ∧ nachZ4Strafbar 41 1 = false := by decide

/-- § 59 Abs 6: Sonderausbildungen, die nach § 32 MTD-Gesetz 1992 bewilligt worden sind, dürfen bis 31. Dezember 2029 nach den alten
Regeln durchgeführt und abgeschlossen werden. `none` vor dem 1. September 2024.
@key 20012653/p59/abs6 -/
def alteSonderausbildungZulaessig (tag : Datum) (bewilligtNach32 : Bool) : Option Bool :=
  abStichtag inkrafttreten tag (bewilligtNach32 && Datum.le tag ⟨2029, 12, 31⟩)

example : alteSonderausbildungZulaessig ⟨2029, 12, 31⟩ true = some true ∧ alteSonderausbildungZulaessig ⟨2030, 1, 1⟩ true = some false ∧
    alteSonderausbildungZulaessig ⟨2029, 1, 1⟩ false = some false := by decide +kernel

end AustrianLawLean.MTDG.Ausuebung
