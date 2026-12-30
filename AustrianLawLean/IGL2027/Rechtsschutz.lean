import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Zugang zum Gericht und Schadenersatz (§§ 43, 44)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 43 (`NOR40283387`), § 44 (`NOR40283388`). Amtshaftungsgesetz (Gesetzesnummer `10000227`): § 6 (`NOR40153328`). In Kraft seit 29. Dezember 2026.

Ergänzend gelesen: § 2 Abs 47 IG-L 2027 (Begriff der betroffenen Öffentlichkeit): Natürliche Personen sind betroffen, wenn sie im betroffenen Untersuchungsgebiet oder in der betroffenen Gebietseinheit entweder wohnen und regelmäßig ihre sozialen Kontakte pflegen oder arbeiten; nach § 19 Abs 7 UVP-G anerkannte Umweltorganisationen zählen im Rahmen ihrer örtlichen Anerkennung dazu.

Zitate:
* **§ 43 Abs 1:** „Mitglieder der betroffenen Öffentlichkeit (§ 2 Abs. 47) können beim Landeshauptmann einen begründeten Antrag auf“ 1. „Erstellung eines Luftqualitätsplans gemäß § 16 oder § 17 oder“ 2. „soweit ein Luftqualitätsplan gemäß § 21 Abs. 5 innerhalb der letzten acht Wochen veröffentlicht wurde, Überprüfung des Luftqualitätsplans in Hinblick auf die Eignung der darin enthaltenen Maßnahmen in ihrer Gesamtheit, den Zeitraum der Überschreitung der jeweiligen Luftqualitätsnormen so kurz wie möglich zu halten oder“ 3. „soweit ein Luftqualitätsplan gemäß § 16 oder § 17 bereits erstellt wurde, Aktualisierung des Luftqualitätsplans gemäß § 19 oder Anordnung von im Luftqualitätsplan grundgelegten Maßnahmen gemäß dem 7. Abschnitt mit Verordnung gemäß § 25“ „stellen.“ „Der Landeshauptmann hat über den Antrag mit Bescheid zu entscheiden.“
* **§ 43 Abs 4:** „Mitgliedern der betroffenen Öffentlichkeit (§ 2 Abs. 47) steht das Recht zu, gegen Bescheide gemäß Abs. 1 bis 3 eine Beschwerde beim Landesverwaltungsgericht zu erheben.“ **Abs 5:** „Bei der Stellung eines Antrags gemäß Abs. 1 bis 3 sowie bei der Erhebung einer Beschwerde gemäß Abs. 4 haben natürliche und juristische Personen ihre Betroffenheit glaubhaft zu machen.“
* **§ 44 Abs 1:** „Ansprüche aus vorsätzlich oder fahrlässig begangenen Verstößen des Landeshauptmanns oder des Bundesministers für Land- und Forstwirtschaft, Klima- und Umweltschutz, Regionen und Wasserwirtschaft gegen die Vorgaben der §§ 16, 17, 19, 20 Abs. 6 oder 7 oder § 37 Abs. 1 oder Abs. 4 bis 6 können von natürlichen Personen, deren Gesundheit durch einen solchen Verstoß geschädigt wurde, nach dem Amtshaftungsgesetz (AHG), BGBl. Nr. 20/1949, geltend gemacht werden.“
* **§ 44 Abs 2:** „Abweichend von § 6 AHG beginnt die jeweilige Frist für die Verjährung der Ersatzansprüche nicht zu laufen, solange der Verstoß gemäß Abs. 1 andauert.“ „Die Fristen beginnen abweichend von § 6 AHG erst zu laufen, wenn die geschädigte Person weiß oder nach vernünftigem Ermessen hätte wissen müssen, dass sie durch den Verstoß gemäß Abs. 1 geschädigt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Zum neuen Gesetz ist keine Entscheidung ausgewertet. Die Rechtsprechung zur Verjährung nach § 6 AHG steht in `AHG.Haftung`; § 44 Abs 2 ändert den Fristbeginn, dort gerechnet ist nur die Frist ab dem hier bestimmten Tag.

## Spannungen

**Offene Wortlautfragen:**
* § 44 Abs 2 verschiebt den Beginn ‚der jeweiligen Frist‘. Das Modell liest das so, dass auch die zehnjährige Frist des § 6 Abs 1 AHG erst an diesem Tag beginnt.
* Ob jemand, der im Untersuchungsgebiet weder wohnt noch arbeitet, ‚ein Interesse‘ im Sinn des § 2 Abs 47 hat und damit antragsberechtigt ist, sagt der Text nicht.

## Befunde

* **Wer im betroffenen Gebiet wohnt und Kontakte pflegt oder dort arbeitet, kann die Erstellung eines Luftqualitätsplans beantragen und gegen den Bescheid Beschwerde erheben (`igl27_antrag`).**
* **Schadenersatz nach § 44 gibt es nur für natürliche Personen, deren Gesundheit geschädigt wurde, und nur bei Verstößen gegen die genannten Bestimmungen (`igl27_schadenersatz`).**
* **Die Verjährung beginnt nicht, solange der Verstoß andauert (`igl27_verjaehrung`).**

**Annahmen:** (1) ‚Innerhalb der letzten acht Wochen‘ zählt ab der Veröffentlichung (Eingabe); bis zum 56. Tag ist der Antrag rechtzeitig. Ob ein Ende an einem freien Tag nach § 33 AVG oder Art 5 EuFrÜb verschoben wird, ist offen. (2) Die übrigen Voraussetzungen des AHG (Kausalität, Rechtswidrigkeit, kein Ausschluss nach § 2) sind, soweit hier nicht Eingabe, mit ‚dem Grunde nach‘ nicht geprüft. (3) Der Tag, an dem der Verstoß endete, und der Tag der Kenntnis sind Eingaben.

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 55 gültige Mutanten, 52 getötet; die drei überlebenden sind ohne Wirkung (in `fristBeginn` und seinem Aufruf zählt der spätere der beiden Tage, das Beispiel `anwohnerin` ist auch mit Arbeitsplatz im Gebiet betroffen).

## Nicht modelliert

* Anträge auf Probenahmestellen (§ 43 Abs 3, nur die Berechtigung), die Übermittlungspflichten der Behörde (§ 46), die Amtsrevision (§ 47), das Verfahren vor dem Landesverwaltungsgericht (VwGVG), die Höhe des Ersatzes (ABGB), die Aufforderung nach § 8 AHG (`AHG.Haftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 44 IG-L 2027, § 6 AHG | `igl27_antrag`, `igl27_schadenersatz`, `igl27_verjaehrung`, `igl27_ueberpruefungsfrist`

namespace AustrianLawLean.IGL2027.Rechtsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5 Regel argKalender)

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Natürliche Person: wohnt im betroffenen Gebiet und pflegt dort regelmäßig soziale Kontakte; oder arbeitet dort. -/
  | person (wohnt sozialeKontakte arbeitet : Bool)
  /-- Nach § 19 Abs 7 UVP-G anerkannte Umweltorganisation für Gesundheits- oder Umweltschutz im Rahmen ihrer örtlichen Anerkennung. -/
  | ngo (anerkannt oertlichErfasst : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- Gehört der Antragsteller zur betroffenen Öffentlichkeit (§ 2 Abs 47)? Wer die genannten Merkmale nicht erfüllt, kann ein Interesse haben: offen. -/
def betroffeneOeffentlichkeit : Antragsteller → Wertung
  | .person wohnt kontakte arbeitet => if (wohnt && kontakte) || arbeitet then .ja else .offen
  | .ngo anerkannt oertlich => if anerkannt && oertlich then .ja else .offen
  | .sonstige => .offen

/-- Die Anträge des § 43. -/
inductive Antrag where
  | planErstellen
  | planUeberpruefen
  | aktualisierenOderMassnahmen
  | aktionsplan
  | probenahmestellen
  deriving DecidableEq, Repr

/-- Das späteste denkbare Ende der acht Wochen für den Überprüfungsantrag: 56 Tage nach der Veröffentlichung, verschoben nach § 33 AVG oder Art 5 EuFrÜb. Ob eine Verschiebung gilt, sagt § 43 Abs 1 Z 2 (‚innerhalb der letzten acht Wochen‘) nicht; `antragZulaessig` sagt deshalb nach dem 56. Tag `offen`. -/
def ueberpruefungsfristEnde (veroeffentlicht : Datum) : Ende := endeAvgOderArt5 (Datum.plusTage veroeffentlicht 56)

/-- § 43 Abs 1 bis 3 und 5: Ist der Antrag zulässig? `glaubhaft`: die Betroffenheit ist glaubhaft gemacht; `begruendet`: der Antrag legt begründet dar, was Satz 2 und 3 verlangen. `planVorhanden`: ein Plan nach § 16 oder § 17 wurde schon erstellt (Z 3). `veroeffentlicht`: Veröffentlichung nach § 21 Abs 5 (Z 2).

@key 20013372/p43/abs1/satz1
@key 20013372/p43/abs1/z1
@key 20013372/p43/abs1/z2
@key 20013372/p43/abs1/z3
@key 20013372/p43/abs2/satz1
@key 20013372/p43/abs3/satz1
@key 20013372/p43/abs3/z1
@key 20013372/p43/abs3/z2
@key 20013372/p43/abs5
@key 20013372/p43/abs1/s1/satz1
@key 20013372/p43/abs1/s1/satz3
@key 20013372/p43/abs2/satz2
@key 20013372/p43/abs3/s1/satz1 -/
def antragZulaessig (a : Antrag) (wer : Antragsteller) (glaubhaft begruendet : Wertung) (planVorhanden : Bool) (veroeffentlicht : Option Datum) (antragstag : Datum) : Wertung :=
  let person := ((betroffeneOeffentlichkeit wer).und glaubhaft).und begruendet
  match a with
  | .planErstellen => person
  | .planUeberpruefen =>
    match veroeffentlicht with
    | some v => person.und (if Datum.lt antragstag v then .nein
      else if Datum.le antragstag (Datum.plusTage v 56) then .ja
      else if (ueberpruefungsfristEnde v).rechtzeitig antragstag.toTag = .nein then .nein else .offen)
    | none => .nein
  | .aktualisierenOderMassnahmen => if planVorhanden then person else .nein
  | .aktionsplan => person
  | .probenahmestellen => person

/-- § 43 Abs 1 und 2: Folge für den Landeshauptmann (oder Bundesminister), wenn über den Antrag entschieden wird. -/
inductive Entscheidung where
  /-- Unverzüglich mit der Erstellung oder Aktualisierung beginnen. -/
  | beginnen
  /-- Das Nichtvorliegen der gesetzlichen Voraussetzungen feststellen. -/
  | feststellenNichtVorliegen
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 1 Satz 5 und 7: Liegen die Voraussetzungen für Erstellung oder Aktualisierung vor?

@key 20013372/p43/abs1/s1/satz2
@key 20013372/p43/abs1/s1/satz4
@key 20013372/p43/abs2/satz3
@key 20013372/p43/abs1/s1/satz5
@key 20013372/p43/abs1/s1/satz7
@key 20013372/p43/abs2/satz4
@key 20013372/p43/abs2/satz5 -/
def entscheidung (voraussetzungen : Wertung) : Entscheidung :=
  match voraussetzungen with
  | .ja => .beginnen
  | .nein => .feststellenNichtVorliegen
  | .offen => .offen

/-- § 43 Abs 1 Satz 6: Maßnahmen nach dem 7. Abschnitt sind anzuordnen, oder es ist festzustellen, dass sie nicht erforderlich sind. -/
inductive Massnahmenentscheidung where
  | anordnen
  | feststellenNichtErforderlich
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 1 Satz 6.

@key 20013372/p43/abs1/s1/satz6 -/
def massnahmenEntscheidung (erforderlich : Wertung) : Massnahmenentscheidung :=
  match erforderlich with
  | .ja => .anordnen
  | .nein => .feststellenNichtErforderlich
  | .offen => .offen

/-- § 43 Abs 1 Satz 8 und Abs 2 Satz 6: Ist der Antrag beim Bundesminister (statt beim Landeshauptmann) zu stellen? Bei Plänen, wenn die Verordnung nur ein Untersuchungsgebiet ausweist; beim Aktionsplan, wenn er nach § 37 zuständig ist.

@key 20013372/p43/abs1/s1/satz8
@key 20013372/p43/abs2/satz6 -/
def antragBeimBundesminister (a : Antrag) (nurEinGebiet bundesministerNachPar37 : Bool) : Bool :=
  match a with
  | .planErstellen | .planUeberpruefen | .aktualisierenOderMassnahmen => nurEinGebiet
  | .aktionsplan => bundesministerNachPar37
  | .probenahmestellen => false

/-- § 43 Abs 4: Beschwerde an das Landesverwaltungsgericht steht den Mitgliedern der betroffenen Öffentlichkeit zu.

@key 20013372/p43/abs4 -/
def beschwerdeBerechtigt (wer : Antragsteller) (glaubhaft : Wertung) : Wertung := (betroffeneOeffentlichkeit wer).und glaubhaft

/-- Die Bestimmungen, gegen deren Verletzung § 44 Abs 1 gerichtet ist. -/
inductive Verstossnorm where
  | par16
  | par17
  | par19
  | par20Abs6
  | par20Abs7
  | par37Abs1
  | par37Abs4
  | par37Abs5
  | par37Abs6
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis zu § 44 Abs 1. -/
inductive Anspruch where
  /-- § 44 gewährt diesen Anspruch nicht; ob ein anderer besteht, sagt er nicht. -/
  | nichtUeberPar44
  /-- Nach dem AHG ausgeschlossen: Der Schaden hätte durch Rechtsmittel abgewendet werden können (§ 2 Abs 2 AHG). -/
  | ausgeschlossenAHG
  /-- Dem Grunde nach nach dem AHG geltend zu machen. -/
  | demGrundeNach
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1: `gesundheitsschaden`: die Gesundheit wurde durch den Verstoß geschädigt; `verschuldet`: vorsätzlich oder fahrlässig; `abwendbar`: durch Rechtsmittel abwendbar (§ 2 Abs 2 AHG).

@key 20013372/p44/abs1 -/
def anspruch44 (natuerlichePerson : Bool) (verstoss : Verstossnorm) (verschuldet gesundheitsschaden abwendbar : Wertung) : Anspruch :=
  if !natuerlichePerson || verstoss = .andere then .nichtUeberPar44
  else match (verschuldet.und gesundheitsschaden), abwendbar with
    | .nein, _ => .nichtUeberPar44
    | _, .ja => .ausgeschlossenAHG
    | .ja, .nein => .demGrundeNach
    | _, _ => .offen

/-- § 44 Abs 2: Fristbeginn. `verstossEnde`: Tag, an dem der Verstoß endete (`none`: er dauert an); `wissenAb`: erster Tag, an dem die Person weiß oder hätte wissen müssen (`none`: noch nicht). `none`: Die Frist läuft nicht.

@key 20013372/p44/abs2/satz1
@key 20013372/p44/abs2/satz2 -/
def fristBeginn (verstossEnde wissenAb : Option Datum) : Option Datum :=
  match verstossEnde, wissenAb with
  | some e, some w => some (if Datum.le e w then w else e)
  | _, _ => none

/-- § 44 Abs 2 mit § 6 Abs 1 AHG: Die Klagefrist ab dem Fristbeginn (`AHG.Haftung.klagefrist`, Kenntnis und Entstehung an diesem Tag); `none`: Die Frist läuft noch nicht.

@key 10000227/p6/abs1/satz1
@key 10000227/p6/abs1/satz2 -/
def verjaehrungsEnde (verstossEnde wissenAb : Option Datum) (strafbar : Wertung) : Option Ende :=
  (fristBeginn verstossEnde wissenAb).bind fun b =>
    AustrianLawLean.AHG.Haftung.klagefrist { kenntnis := some b, entstehung := b, strafbar := strafbar } .zivilrecht (argKalender .offen)

/-! ## Sätze -/

private def anwohnerin : Antragsteller := .person true true false

/-- Antragsrecht: wohnen und Kontakte pflegen oder arbeiten; sonst offen. Ohne Glaubhaftmachung nicht. -/
theorem igl27_antrag :
    antragZulaessig .planErstellen anwohnerin .ja .ja false none ⟨2030, 1, 7⟩ = .ja ∧
    antragZulaessig .planErstellen (.person false false true) .ja .ja false none ⟨2030, 1, 7⟩ = .ja ∧
    antragZulaessig .planErstellen (.person true false false) .ja .ja false none ⟨2030, 1, 7⟩ = .offen ∧
    antragZulaessig .planErstellen (.person false true false) .ja .ja false none ⟨2030, 1, 7⟩ = .offen ∧
    antragZulaessig .planErstellen anwohnerin .nein .ja false none ⟨2030, 1, 7⟩ = .nein ∧
    antragZulaessig .aktionsplan (.ngo true true) .ja .ja false none ⟨2030, 1, 7⟩ = .ja ∧
    antragZulaessig .probenahmestellen (.ngo true false) .ja .ja false none ⟨2030, 1, 7⟩ = .offen ∧
    antragZulaessig .aktualisierenOderMassnahmen anwohnerin .ja .ja false none ⟨2030, 1, 7⟩ = .nein ∧
    antragZulaessig .aktualisierenOderMassnahmen anwohnerin .ja .ja true none ⟨2030, 1, 7⟩ = .ja ∧
    beschwerdeBerechtigt anwohnerin .ja = .ja ∧ beschwerdeBerechtigt .sonstige .ja = .offen ∧
    antragZulaessig .planErstellen anwohnerin .ja .nein false none ⟨2030, 1, 7⟩ = .nein ∧
    antragZulaessig .planErstellen anwohnerin .ja .offen false none ⟨2030, 1, 7⟩ = .offen := by decide

/-- Überprüfung innerhalb von acht Wochen: Veröffentlichung am 2. März 2030, der 56. Tag ist Samstag, 27. April: an diesem Tag ja, am Sonntag und am Montag, 29. April (verschobenes Ende) offen, ab 30. April nein; vor der Veröffentlichung und ohne sie nein. -/
theorem igl27_ueberpruefungsfrist :
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 2⟩) ⟨2030, 4, 27⟩ = .ja ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 2⟩) ⟨2030, 4, 28⟩ = .offen ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 2⟩) ⟨2030, 4, 29⟩ = .offen ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 2⟩) ⟨2030, 4, 30⟩ = .nein ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 2⟩) ⟨2030, 3, 1⟩ = .nein ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true none ⟨2030, 3, 5⟩ = .nein := by decide +kernel

/-- Veröffentlichung am Montag, 4. März 2030: 56 Tage enden am Montag, 29. April; am Veröffentlichungstag selbst ist der Antrag möglich, am 57. Tag nicht mehr. -/
theorem igl27_ueberpruefung_stichtage :
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 4⟩) ⟨2030, 3, 4⟩ = .ja ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 4⟩) ⟨2030, 4, 29⟩ = .ja ∧
    antragZulaessig .planUeberpruefen anwohnerin .ja .ja true (some ⟨2030, 3, 4⟩) ⟨2030, 4, 30⟩ = .nein := by decide +kernel

/-- Entscheidung über den Antrag. -/
theorem igl27_entscheidung :
    entscheidung .ja = .beginnen ∧ entscheidung .nein = .feststellenNichtVorliegen ∧ entscheidung .offen = .offen := by decide

/-- Maßnahmenentscheidung und Antragsstelle. -/
theorem igl27_antragsstelle :
    massnahmenEntscheidung .ja = .anordnen ∧ massnahmenEntscheidung .nein = .feststellenNichtErforderlich ∧
    massnahmenEntscheidung .offen = .offen ∧ antragBeimBundesminister .planErstellen true false = true ∧
    antragBeimBundesminister .planUeberpruefen false true = false ∧ antragBeimBundesminister .aktualisierenOderMassnahmen true false = true ∧
    antragBeimBundesminister .aktionsplan true false = false ∧ antragBeimBundesminister .aktionsplan false true = true ∧
    antragBeimBundesminister .probenahmestellen true true = false := by decide

/-- § 44: nur natürliche Personen mit Gesundheitsschaden, nur die genannten Bestimmungen, Verschulden nötig; § 2 Abs 2 AHG kann ausschließen. -/
theorem igl27_schadenersatz :
    anspruch44 true .par16 .ja .ja .nein = .demGrundeNach ∧ anspruch44 true .par37Abs5 .ja .ja .nein = .demGrundeNach ∧
    anspruch44 false .par16 .ja .ja .nein = .nichtUeberPar44 ∧ anspruch44 true .andere .ja .ja .nein = .nichtUeberPar44 ∧
    anspruch44 true .par19 .nein .ja .nein = .nichtUeberPar44 ∧ anspruch44 true .par17 .ja .nein .nein = .nichtUeberPar44 ∧
    anspruch44 true .par20Abs6 .ja .ja .ja = .ausgeschlossenAHG ∧ anspruch44 true .par20Abs7 .ja .offen .nein = .offen ∧
    anspruch44 true .par37Abs1 .ja .ja .offen = .offen ∧ anspruch44 true .par37Abs4 .offen .ja .nein = .offen ∧
    anspruch44 true .par37Abs6 .ja .ja .nein = .demGrundeNach := by decide

/-- Dauert der Verstoß an oder fehlt die Kenntnis, läuft keine Frist; sonst zählt der spätere Tag. -/
theorem igl27_verjaehrung :
    fristBeginn none (some ⟨2030, 1, 1⟩) = none ∧ fristBeginn (some ⟨2030, 1, 1⟩) none = none ∧
    fristBeginn (some ⟨2030, 1, 1⟩) (some ⟨2032, 3, 15⟩) = some ⟨2032, 3, 15⟩ ∧
    fristBeginn (some ⟨2033, 1, 1⟩) (some ⟨2032, 3, 15⟩) = some ⟨2033, 1, 1⟩ ∧
    verjaehrungsEnde none (some ⟨2030, 1, 1⟩) .nein = none := by decide +kernel

/-- Drei Jahre ab dem Fristbeginn 15. März 2032: Die Frist endet am 15. März 2035 (ein Donnerstag). -/
theorem igl27_dreijahre :
    verjaehrungsEnde (some ⟨2030, 1, 1⟩) (some ⟨2032, 3, 15⟩) .nein = some (.am (Datum.toTag ⟨2035, 3, 15⟩)) := by decide +kernel

/-- Die Strafbarkeit des Verstoßes (§ 6 Abs 1 Satz 2 AHG) wird an die Frist weitergegeben: Sie ändert das Ergebnis. -/
theorem igl27_verjaehrung_strafbar :
    verjaehrungsEnde (some ⟨2030, 1, 1⟩) (some ⟨2032, 3, 15⟩) .ja ≠ verjaehrungsEnde (some ⟨2030, 1, 1⟩) (some ⟨2032, 3, 15⟩) .nein := by decide +kernel

/-- Fällt das Ende auf den Karfreitag 2035, bleibt offen, ob es auf den nächsten Werktag (Dienstag nach Ostern) rückt. -/
theorem igl27_ende_karfreitag :
    verjaehrungsEnde (some ⟨2030, 1, 1⟩) (some ⟨2032, 3, 23⟩) .nein = some (.offen (Datum.toTag ⟨2035, 3, 23⟩) (Datum.toTag ⟨2035, 3, 27⟩)) := by decide +kernel

/-! ## Stellen ohne Rechenregel

@nicht-modelliert 10000227/p6/abs1/satz3: Hemmung durch Aufforderung nach § 8 AHG, gerechnet in `AHG.Haftung`
@nicht-modelliert 10000227/p6/abs2: Rückersatzansprüche des Rechtsträgers, nicht Gegenstand des § 44 IG-L 2027
@nicht-modelliert 20013372/p43/abs3/s1/satz2-3: Prüf- und Einrichtungspflicht der Behörde nach einem Antrag; kein rechenbares Ergebnis
-/

end AustrianLawLean.IGL2027.Rechtsschutz
