import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Vollversicherung und ihre Ausnahmen (§§ 4 bis 6 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 4 (`NOR40242654`), § 5
(`NOR40264322`), § 5a (`NOR40211199`), § 5b (`NOR40211200`), § 6 (`NOR12093441`).

Ergänzt `ASVG/Pflichtversicherung` (Geringfügigkeit, §§ 4, 5): Hier stehen die Personengruppen des § 4 Abs 1, die
Dienstnehmereigenschaft nach § 4 Abs 2 und 4, die Ausnahmen des § 5 Abs 1 und des Abs 3 Z 2 und die Gleichwertigkeit nach § 6.

Zitate:
* **§ 4 Abs 4 ASVG:** „Den Dienstnehmern stehen im Sinne dieses Bundesgesetzes Personen gleich, die sich auf Grund freier
  Dienstverträge auf bestimmte oder unbestimmte Zeit zur Erbringung von Dienstleistungen verpflichten“
* **§ 4 Abs 6 ASVG:** „Eine Pflichtversicherung gemäß Abs. 1 schließt für dieselbe Tätigkeit (Leistung) eine
  Pflichtversicherung gemäß Abs. 4 aus.“
* **§ 6 Satz 3 ASVG:** „Die Gleichwertigkeit ist jedenfalls nicht gegeben, wenn auf die vom Dienstgeber zugesicherten
  Ruhe- und Versorgungsgenüsse nach den hiefür maßgebenden dienstrechtlichen Bestimmungen Leistungen aus der
  Pensions- beziehungsweise Unfallversicherung anzurechnen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* OGH (ECLI:AT:OGH0002:1998:RS0109912): Für § 5 ist das Bruttoeinkommen maßgeblich.
* OGH (ECLI:AT:OGH0002:2002:RS0116469): Geringfügig Beschäftigte sind in der Unfallversicherung geschützt.

## Befunde

* **Neuer Wortlaut ab 1. April 2027:** § 5 Abs 1 Z 18 (Zusteller und Zustellerinnen von Zeitungen und Druckwerken) ist durch
  den VfGH aufgehoben (BGBl. I Nr. 89/2026). Ab diesem Tag greift die Ausnahme nicht mehr
  (`asvg_zusteller_ab_april_2027`).

## Annahmen

* Antworten mit Stichtag (`ausnahmeGreift`) gelten ab dem 1. Jänner 2026, davor `none`. `vollversichert4`,
  `gruppeErfuellt`, `istDienstnehmer`, `freierDienstnehmer`, `gleichwertig` und `geringfuegigMitHausbesorger` haben keinen
  Stichtag: Sie beschreiben nur die modellierte Fassung und sagen über frühere Zeiten nichts.
* Unbestimmte Rechtsbegriffe (persönliche und wirtschaftliche Abhängigkeit, wesentliche Betriebsmittel, hauptberuflich,
  regelmäßig) sind Eingaben.

## Nicht modelliert

@nicht-modelliert p4/abs6/satz2: Anmerkung über den aufgehobenen Absatz 7
@nicht-modelliert p5a/t1/satz1: Inhalt einer Betriebsvereinbarung, keine berechenbare Folge (nur Rahmen)
@nicht-modelliert p5a/t1/satz2: Inhalt einer Betriebsvereinbarung, keine berechenbare Folge (nur Rahmen)
@nicht-modelliert p5a/t1/satz3: Inhalt einer Betriebsvereinbarung, keine berechenbare Folge (nur Rahmen)
@nicht-modelliert p5b/abs1/satz1: Errichtung der Gesundheitseinrichtung, Antragsfrist am 30. September 2019 abgelaufen
@nicht-modelliert p5b/abs1/satz2: Organisationsvorschrift
@nicht-modelliert p5b/abs1/satz3: Inhalt einer Betriebsvereinbarung, keine berechenbare Folge
@nicht-modelliert p5b/abs1/satz4: Verweisung
@nicht-modelliert p5b/abs2/satz1: Antragsfrist am 30. September 2019 abgelaufen
@nicht-modelliert p5b/abs2/satz2: Verordnungsermächtigung
@nicht-modelliert p5b/abs2/satz3: Maßstab einer Verordnung
@nicht-modelliert p5b/abs2/satz4: Verordnungsermächtigung
@nicht-modelliert p5b/abs2/satz5: Vorlagepflicht der Einrichtung gegenüber dem Ministerium, ohne Folge für die Versicherten

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 5a, 5b, 6 ASVG | `asvg_zusteller_ab_april_2027`, `asvg_dienstvertrag_schliesst_freien_aus`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Vollversicherung4

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag seit)
open AustrianLawLean.ASVG.Pflichtversicherung (Beschaeftigung geringfuegig)

/-- Die Personengruppen des § 4 Abs 1 Z 1 bis 14.
    @key p4/abs1/satz1, p4/abs1/z1, p4/abs1/z2, p4/abs1/z3, p4/abs1/z4, p4/abs1/z5, p4/abs1/z6, p4/abs1/z7
    @key p4/abs1/z8, p4/abs1/z9, p4/abs1/z10, p4/abs1/z11, p4/abs1/z12, p4/abs1/z13, p4/abs1/z14 -/
inductive Gruppe where
  /-- Z 1: Dienstnehmer. -/
  | dienstnehmer
  /-- Z 2: Lehrlinge. -/
  | lehrling
  /-- Z 3: Kinder, Enkel, Wahl- oder Stiefkinder im Betrieb der Eltern usw.: ohne Entgelt regelmäßig beschäftigt, 17 vollendet,
      keine andere hauptberufliche Erwerbstätigkeit, kein land- oder forstwirtschaftlicher Betrieb (Eingaben). -/
  | kindImElternbetrieb (ohneEntgeltRegelmaessig siebzehnVollendet andereHauptberuflich landForst : Bool)
  /-- Z 4: Ausbildung nach abgeschlossener Hochschulbildung außerhalb eines Dienst- oder Lehrverhältnisses, keine Volontäre. -/
  | hochschulausbildung (imDienstOderLehrverhaeltnis volontaer : Bool)
  /-- Z 5: Gesundheits- und Krankenpflege, MABG, MTD. -/
  | gesundheitsausbildung
  /-- Z 6: Vorstandsmitglieder, soweit nicht schon nach Z 1 mit Abs 2 versichert. -/
  | vorstand (schonDienstnehmer : Bool)
  /-- Z 7: Heimarbeiter und Gleichgestellte. -/
  | heimarbeiter
  /-- Z 8: Rehabilitationsausbildung außerhalb eines Dienst- oder Lehrverhältnisses. -/
  | rehaAusbildung (imDienstOderLehrverhaeltnis : Bool)
  /-- Z 9: Fachkräfte der Entwicklungshilfe. -/
  | entwicklungshilfe
  /-- Z 10: Eignungsausbildung nach dem VBG. -/
  | eignungsausbildung
  /-- Z 11: Freiwilliges Sozialjahr, Umweltschutzjahr, Gedenk-, Friedens- und Sozialdienst. -/
  | freiwilligendienst
  /-- Z 12: Geldleistung nach § 4 Militärberufsförderungsgesetz. -/
  | militaerberufsfoerderung
  /-- Z 13: geistliche Amtsträger der Evangelischen Kirchen und Gleichgestellte; Kirchenleitung nur, wenn nicht ehrenamtlich. -/
  | evangelischeAmtstraeger (kirchenleitungEhrenamtlich : Bool)
  /-- Z 14: Gleichgestellte freie Dienstnehmer (Abs 4). -/
  | freierDienstnehmer
  deriving DecidableEq, Repr

/-- Gehört die Person zur Gruppe? Die Bedingungen der Ziffer müssen erfüllt sein.
    @key p4/abs1/z3, p4/abs1/z4, p4/abs1/z6, p4/abs1/z8, p4/abs1/z13 -/
def gruppeErfuellt : Gruppe → Bool
  | .kindImElternbetrieb ohne siebzehn andere landForst => ohne && siebzehn && !andere && !landForst
  | .hochschulausbildung dienst volontaer => !dienst && !volontaer
  | .vorstand schonDienstnehmer => !schonDienstnehmer
  | .rehaAusbildung dienst => !dienst
  | .evangelischeAmtstraeger ehrenamtlich => !ehrenamtlich
  | _ => true

/-- § 4 Abs 1: Vollversicherung in Kranken-, Unfall- und Pensionsversicherung, wenn die Gruppe erfüllt ist, die
    Beschäftigung nicht nach §§ 5 und 6 ausgenommen ist und § 7 keine bloße Teilversicherung begründet.
    @key p4/abs1/satz1 -/
def vollversichert4 (g : Gruppe) (ausgenommen nurTeil : Bool) : Bool :=
  gruppeErfuellt g && !ausgenommen && !nurTeil

/-- Die Merkmale der Dienstnehmereigenschaft nach § 4 Abs 2. -/
structure Verhaeltnis where
  /-- Persönliche und wirtschaftliche Abhängigkeit gegen Entgelt. -/
  abhaengigGegenEntgelt : Bool
  /-- Bei Beschäftigung gegen Entgelt überwiegen die Merkmale der Abhängigkeit die der Selbständigkeit (Satz 1 zweiter
      Halbsatz). -/
  abhaengigkeitUeberwiegt : Bool
  /-- Entlohnung mit Dienstleistungsscheck. -/
  dienstleistungsscheck : Bool
  /-- Lohnsteuerpflichtig nach § 47 Abs 1 mit 2 EStG 1988. -/
  lohnsteuerpflichtig : Bool
  /-- Einkünfte nach § 25 Abs 1 Z 4 lit a oder b EStG, lit c in öffentlich-rechtlichem Verhältnis, oder Leistungen nach dem
      Freiwilligengesetz (Z 1 bis 3: nehmen nur die Lohnsteuer-Regel aus). -/
  ausgenommeneBezuege : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Ist die Person Dienstnehmer?
    @key p4/abs2/satz1, p4/abs2/satz2, p4/abs2/satz3, p4/abs2/z1, p4/abs2/z2, p4/abs2/z3 -/
def istDienstnehmer (v : Verhaeltnis) : Bool :=
  v.abhaengigGegenEntgelt || v.abhaengigkeitUeberwiegt || v.dienstleistungsscheck ||
    (v.lohnsteuerpflichtig && !v.ausgenommeneBezuege)

/-- Ein freier Dienstvertrag nach § 4 Abs 4. -/
structure FreierVertrag where
  /-- Für einen Dienstgeber im Rahmen seines Unternehmens oder Vereinsziels (Z 1; ohne bäuerliche Nachbarschaftshilfe) oder
      für eine juristische Person des öffentlichen Rechts (Z 2). -/
  fuerUnternehmenOderOeffentlich : Bool
  baeuerlicheNachbarschaftshilfe : Bool
  entgelt : Bool
  imWesentlichenPersoenlich : Bool
  keineWesentlichenEigenenBetriebsmittel : Bool
  /-- lit a: auf Grund dieser Tätigkeit schon nach § 2 Abs 1 Z 1 bis 3 GSVG, § 2 Abs 1 BSVG oder § 2 Abs 1 und 2 FSVG
      versichert. Andere Versicherungen nach diesen Gesetzen (etwa § 2 Abs 1 Z 4 GSVG) zählen nicht. -/
  schonVersichertLitA : Bool
  /-- lit b: Nebentätigkeit nach § 19 Abs 1 Z 1 lit f B-KUVG. -/
  nebentaetigkeitBkuvg : Bool
  /-- lit c: Tätigkeit, die die Zugehörigkeit zu einer Kammer der freien Berufe begründet. -/
  freieBerufeKammer : Bool
  /-- lit d: kunstschaffende Tätigkeit. -/
  kunstschaffend : Bool
  /-- Für dieselbe Tätigkeit schon nach Abs 1 versichert (Abs 6). -/
  schonAbs1 : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 4 und 6: Steht die Person einem Dienstnehmer gleich?
    @key p4/abs4/satz1, p4/abs4/z1, p4/abs4/z2, p4/abs4/s1, p4/abs4/lita, p4/abs4/litb, p4/abs4/litc, p4/abs4/litd
    @key p4/abs6/satz1 -/
def freierDienstnehmer (f : FreierVertrag) : Bool :=
  f.fuerUnternehmenOderOeffentlich && !f.baeuerlicheNachbarschaftshilfe && f.entgelt && f.imWesentlichenPersoenlich &&
    f.keineWesentlichenEigenenBetriebsmittel && !f.schonVersichertLitA && !f.nebentaetigkeitBkuvg && !f.freieBerufeKammer &&
    !f.kunstschaffend && !f.schonAbs1

/-- Befund: Wer für dieselbe Tätigkeit nach § 4 Abs 1 versichert ist, ist nie daneben nach Abs 4 versichert. -/
theorem asvg_dienstvertrag_schliesst_freien_aus (f : FreierVertrag) (h : f.schonAbs1 = true) : freierDienstnehmer f = false := by
  simp [freierDienstnehmer, h]

/-- § 6: Ist die Anwartschaft auf Ruhe- und Versorgungsgenüsse gleichwertig? `entscheidung` ist der Bescheid des Ministeriums.
    @key p6/t1/satz1, p6/t1/satz2, p6/t1/satz3 -/
def gleichwertig (gesetzlich anrechnungVonSvLeistungen : Bool) (entscheidung : Option Bool) : Wertung :=
  if anrechnungVonSvLeistungen then .nein
  else if gesetzlich then .ja
  else match entscheidung with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Die Ausnahmen von der Vollversicherung nach § 5 Abs 1 (Z 2 ist die Geringfügigkeit, siehe `Pflichtversicherung`). Die
    Bedingungen der Ziffern sind Eingaben. -/
inductive Ausnahme where
  /-- Z 1: Kinder usw. eines selbständigen Landwirtes, hauptberuflich in dessen Betrieb. -/
  | landwirtsKind (hauptberuflichImBetrieb : Bool)
  /-- Z 3 lit a: öffentlich-rechtlich oder unkündbar mit gleichwertiger Anwartschaft und sechs Monaten Fortzahlung. -/
  | beamtenartig (anwartschaftGleichwertig sechsMonateFortzahlung : Bool)
  /-- Z 3 lit b: Krankenversicherung öffentlich Bediensteter mit gleichwertiger Anwartschaft. -/
  | bvaebMitAnwartschaft (anwartschaftGleichwertig : Bool)
  /-- Z 3 lit c: sonstige mit Krankenversicherung öffentlich Bediensteter. -/
  | bvaebSonstige
  /-- Z 3 lit d: Lehrlinge, die dem B-KUVG unterlägen. -/
  | lehrlingBkuvg
  /-- Z 3a: Bundesbedienstete mit nach 1998 begründetem Dienstverhältnis oder nach § 136b Abs 4 BDG. -/
  | bundesbedienstete (nach1998Begruendet oderBdg136b : Bool)
  /-- Z 3b: Landes- und Gemeindebedienstete (nach 2000) und Gleichgestellte. -/
  | landesbedienstete (nach2000Begruendet oderVbGleichartig : Bool)
  /-- Z 3c: Fremdsprachenassistenz. -/
  | fremdsprachenassistenz
  /-- Z 4: Universitätsassistenten außerhalb Z 3, Angestellte des Dorotheums mit Dienstordnung. -/
  | assistentenDorotheum (unterZ3 : Bool)
  /-- Z 5: Arbeitnehmer der Universitäten nach UG 2002. -/
  | universitaetsarbeitnehmer
  /-- Z 6: ständige Arbeiter des Hauptmünzamtes. -/
  | muenzarbeiter
  /-- Z 7: katholische Priester und Orden, Evangelische Diakonie, ohne Dienstverhältnis zu einem anderen. -/
  | priesterOrden (dienstverhaeltnisZuAnderem : Bool)
  /-- Z 8: Notariatskandidaten mit Notarversorgung, Rechtsanwaltsanwärter. -/
  | notariatOderRaa (notarversorgungOderRaa : Bool)
  /-- Z 9: Betrieb mit früherer Betriebskrankenkasse, gleichwertige betriebliche Gesundheitseinrichtung. -/
  | betrieblicheGesundheitseinrichtung (anspruchGleichwertig : Bool)
  /-- Z 10: Zwischenmeister, die in der gewerblichen Selbständigenkrankenversicherung versichert sind. -/
  | zwischenmeister (gewerblichKrankenversichert : Bool)
  /-- Z 11: Präsenz- oder Ausbildungsdienst. -/
  | wehrdienst
  /-- Z 12: Mitglieder eines Landesverwaltungsgerichtes mit befristetem Dienstverhältnis und Karenzurlaub. -/
  | verwaltungsrichter (karenzurlaubFuerRuhegenussWirksam : Bool)
  /-- Z 14: Rechtsanwälte mit Versorgungseinrichtung der Kammer. -/
  | rechtsanwalt
  /-- Z 15: nach § 2 Abs 1 Z 3 FSVG versicherte Ziviltechniker. -/
  | ziviltechnikerFsvg
  /-- Z 16: Ausbildungsverhältnis nach § 4 Abs 1 Z 5 (lit a, b oder c). -/
  | pflegeausbildung (pvTeilversichert imVollversichertenDienst schulischePflegeassistenz : Bool)
  /-- Z 17: nach § 2 Abs 2a Z 3 FSVG versicherte Ärzte. -/
  | aerzteFsvg
  /-- Z 18: Zusteller von Zeitungen und Druckwerken. -/
  | zusteller
  /-- Z 19: Arbeitnehmer nach dem GeoSphere Austria-Gesetz. -/
  | geosphere
  deriving DecidableEq, Repr

/-- § 5 Abs 1 ohne Stichtag: Sind die Bedingungen der Ziffer erfüllt? -/
def ausnahmeBedingung (tag : Datum) : Ausnahme → Bool
  | .landwirtsKind h => h
  | .beamtenartig a s => a && s
  | .bvaebMitAnwartschaft a => a
  | .bundesbedienstete n o => n || o
  | .landesbedienstete n o => n || o
  | .assistentenDorotheum z3 => !z3
  | .priesterOrden anderer => !anderer
  | .notariatOderRaa v => v
  | .betrieblicheGesundheitseinrichtung a => a
  | .zwischenmeister g => g
  | .verwaltungsrichter k => k
  | .pflegeausbildung pv dienst schule => pv || dienst || schule
  | .zusteller => tag.lt ⟨2027, 4, 1⟩
  | _ => true

/-- § 5 Abs 1: Greift die Ausnahme am Tag `tag` (ab 2026)? Unbeschadet einer Teilversicherung nach §§ 7, 8.
    @key p5/abs1/satz1, p5/abs1/z1, p5/abs1/z3/lita/satz1, p5/abs1/z3/lita/litaa, p5/abs1/z3/lita/litbb
    @key p5/abs1/z3/litb, p5/abs1/z3/litc, p5/abs1/z3/litd, p5/abs1/z3a/satz1, p5/abs1/z3a/lita, p5/abs1/z3a/litb
    @key p5/abs1/z3b/satz1, p5/abs1/z3b/lita, p5/abs1/z3b/litb, p5/abs1/z3c, p5/abs1/z4, p5/abs1/z5, p5/abs1/z6
    @key p5/abs1/z7, p5/abs1/z8, p5/abs1/z9, p5/abs1/z10, p5/abs1/z11, p5/abs1/z12, p5/abs1/z14, p5/abs1/z15
    @key p5/abs1/z16/satz1, p5/abs1/z16/lita, p5/abs1/z16/litb, p5/abs1/z16/litc, p5/abs1/z17, p5/abs1/z18, p5/abs1/z19 -/
def ausnahmeGreift (tag : Datum) (a : Ausnahme) : Option Bool :=
  abStichtag ⟨2026, 1, 1⟩ tag (ausnahmeBedingung tag a)

/-- § 5 Abs 3: Kein geringfügiges Beschäftigungsverhältnis, wenn eine Hausbesorgerbeschäftigung vorliegt, außer während
    eines Beschäftigungsverbots, einer Karenz oder bei Anspruch auf Wochen- oder Sonderwochengeld (Z 2); sonst gilt die
    Prüfung der Grenze mit Z 1.
    @key p5/abs1/z2, p5/abs2/satz1, p5/abs2/satz2, p5/abs3/satz1, p5/abs3/z1, p5/abs3/z2/satz1, p5/abs3/z2/satz2 -/
def geringfuegigMitHausbesorger (grenze : Nat) (b : Beschaeftigung) (andere : Nat) (hausbesorger schutzzeit : Bool) : Bool :=
  if hausbesorger && !schutzzeit then false else geringfuegig grenze b andere

/-- Befund: Ab dem 1. April 2027 sind Zusteller nicht mehr ausgenommen. -/
theorem asvg_zusteller_ab_april_2027 :
    ausnahmeGreift ⟨2027, 3, 31⟩ .zusteller = some true ∧ ausnahmeGreift ⟨2027, 4, 1⟩ .zusteller = some false := by
  decide

/-- Befund: Ein Hausbesorger ist außerhalb der Schutzzeiten nie geringfügig beschäftigt. -/
theorem asvg_hausbesorger_nie_geringfuegig (grenze : Nat) (b : Beschaeftigung) (andere : Nat) :
    geringfuegigMitHausbesorger grenze b andere true false = false := by
  simp [geringfuegigMitHausbesorger]

/-- Befund: Die Anrechnung von Versicherungsleistungen schließt die Gleichwertigkeit aus, was immer sonst gilt. -/
theorem asvg_anrechnung_schliesst_gleichwertigkeit_aus (g : Bool) (e : Option Bool) : gleichwertig g true e = .nein := by
  simp [gleichwertig]

/-- Beispiele (Nicht-Leerheit) zu allen Gruppen und Ausnahmen. -/
example :
    vollversichert4 .dienstnehmer false false = true ∧
    vollversichert4 .dienstnehmer true false = false ∧
    vollversichert4 .dienstnehmer false true = false ∧
    gruppeErfuellt (.kindImElternbetrieb true true false false) = true ∧
    gruppeErfuellt (.kindImElternbetrieb false true false false) = false ∧
    gruppeErfuellt (.kindImElternbetrieb true false false false) = false ∧
    gruppeErfuellt (.kindImElternbetrieb true true true false) = false ∧
    gruppeErfuellt (.kindImElternbetrieb true true false true) = false ∧
    gruppeErfuellt (.hochschulausbildung false false) = true ∧
    gruppeErfuellt (.hochschulausbildung true false) = false := by
  decide

example :
    gruppeErfuellt (.hochschulausbildung false true) = false ∧
    gruppeErfuellt (.vorstand false) = true ∧
    gruppeErfuellt (.vorstand true) = false ∧
    gruppeErfuellt (.rehaAusbildung false) = true ∧
    gruppeErfuellt (.rehaAusbildung true) = false ∧
    gruppeErfuellt (.evangelischeAmtstraeger false) = true ∧
    gruppeErfuellt (.evangelischeAmtstraeger true) = false ∧
    gruppeErfuellt .freiwilligendienst = true ∧
    istDienstnehmer ⟨true, false, false, false, false⟩ = true ∧
    istDienstnehmer ⟨false, true, false, false, false⟩ = true := by
  decide

example :
    istDienstnehmer ⟨false, false, true, false, false⟩ = true ∧
    istDienstnehmer ⟨false, false, false, true, false⟩ = true ∧
    istDienstnehmer ⟨false, false, false, true, true⟩ = false ∧
    freierDienstnehmer ⟨true, false, true, true, true, false, false, false, false, false⟩ = true ∧
    freierDienstnehmer ⟨false, false, true, true, true, false, false, false, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, true, true, true, true, false, false, false, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, false, false, true, true, false, false, false, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, false, true, false, true, false, false, false, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, false, true, true, false, false, false, false, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, false, true, true, true, true, false, false, false, false⟩ = false := by
  decide

example :
    freierDienstnehmer ⟨true, false, true, true, true, false, true, false, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, false, true, true, true, false, false, true, false, false⟩ = false ∧
    freierDienstnehmer ⟨true, false, true, true, true, false, false, false, true, false⟩ = false ∧
    gleichwertig true false none = .ja ∧
    gleichwertig false false none = .offen ∧
    gleichwertig false false (some true) = .ja ∧
    gleichwertig false false (some false) = .nein ∧
    ausnahmeGreift ⟨2025, 12, 31⟩ .wehrdienst = none ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ .wehrdienst = some true ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.landwirtsKind false) = some false := by
  decide

example :
    ausnahmeGreift ⟨2026, 1, 1⟩ (.beamtenartig true false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.beamtenartig true true) = some true ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.bvaebMitAnwartschaft false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.bundesbedienstete false true) = some true ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.bundesbedienstete false false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.landesbedienstete true false) = some true ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.landesbedienstete false false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.assistentenDorotheum true) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.priesterOrden true) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.notariatOderRaa false) = some false := by
  decide

example :
    ausnahmeGreift ⟨2026, 1, 1⟩ (.betrieblicheGesundheitseinrichtung false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.zwischenmeister false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.verwaltungsrichter false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.pflegeausbildung false false false) = some false ∧
    ausnahmeGreift ⟨2026, 1, 1⟩ (.pflegeausbildung false false true) = some true ∧
    geringfuegigMitHausbesorger 55110 { art := .dienstnehmer, entgelt := 100 } 0 true true = true ∧
    geringfuegigMitHausbesorger 55110 { art := .dienstnehmer, entgelt := 100 } 0 false false = true := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    ausnahmeBedingung ⟨2026, 1, 1⟩ (.pflegeausbildung true false false) = true ∧
    ausnahmeBedingung ⟨2026, 1, 1⟩ (.pflegeausbildung false true false) = true ∧
    ausnahmeBedingung ⟨2026, 1, 1⟩ (.pflegeausbildung false false true) = true := by
  decide

end AustrianLawLean.ASVG.Vollversicherung4
