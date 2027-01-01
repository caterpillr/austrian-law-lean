import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: mündliche Disziplinarverhandlung, Zeugenschutz, Öffentlichkeit und Veröffentlichung (§§ 124, 125, 125b, 128, 128a BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 124 (`NOR40215912`), § 125 (`NOR12112482`), § 125b (`NOR40250369`), § 128 (`NOR40133732`), § 128a (`NOR40215917`).

Geltung: Text, wie er am 1. Jänner 2027 gilt. Personenkreis: Beamtinnen und Beamte des Bundes; nicht Vertragsbedienstete, Landes- und
Gemeindebeamte und Richterinnen und Richter. §§ 125a und 126 stehen in `Disziplinar`.

Zitate:
* **§ 124 Abs 1 Satz 2 BDG:** „Die Ladung ist den Parteien spätestens zwei Wochen vor dem Verhandlungstermin zuzustellen.“
* **§ 124 Abs 2 BDG:** „Auf Verlangen der oder des Beschuldigten dürfen bei der mündlichen Verhandlung bis zu drei Bedienstete als Vertrauenspersonen
  anwesend sein.“
* **§ 124 Abs 7 BDG:** „Der Beschuldigte darf zur Beantwortung der an ihn gestellten Fragen nicht gezwungen werden.“
* **§ 124 Abs 12 BDG:** „Unmittelbar nach dem Beschluß des Senates ist das Erkenntnis samt den wesentlichen Gründen mündlich zu verkünden.“
* **§ 125 Satz 3 BDG:** „Die Verhandlung ist jedoch zu wiederholen, wenn sich die Zusammensetzung des Senates geändert hat oder seit der Vertagung mehr
  als sechs Monate verstrichen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 124, 125, 125b, 128 und 128a wurde nicht abgefragt.

**Annahmen und Lesarten:**
* **Ladung (§ 124 Abs 1):** spätestens zwei Wochen vor dem Termin ist mit Kalendertagen gerechnet, ohne Verschiebung eines Tages, der auf ein
  Wochenende fällt.
* **Wiederholung (§ 125 Satz 3):** „mehr als sechs Monate“ nach der Vertagung mit `Datum.plusMonate`.

## Nicht modelliert

* Der Ablauf der Verhandlung im Einzelnen (Verlesung, Reihenfolge der Beweise, Protokolltechnik, Anträge der Disziplinaranwaltschaft); bei den
  Stellen je mit Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 124, 125, 125b, 128, 128a BDG (Verhandlung, Zeugenschutz, Öffentlichkeit, Veröffentlichung) | `bdg_ohne_ausschluss_oeffentlich`

namespace AustrianLawLean.BDG.DisziplinarVerhandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ladung, Vertrauenspersonen, Öffentlichkeit (§ 124 Abs 1 bis 4) -/

/-- § 124 Abs 1 Satz 2: Die Ladung ist den Parteien spätestens zwei Wochen vor dem Termin zuzustellen. @key p124/abs1/satz2 -/
def ladungRechtzeitig (zustellung termin : Datum) : Bool := (zustellung.plusTage 14).le termin

/-- Wer in § 124 Abs 1 genannt ist. -/
inductive Teilnehmer where
  /-- Partei. -/
  | partei
  /-- Zeugin oder Zeuge. -/
  | zeuge
  /-- Sachverständige Person. -/
  | sachverstaendiger
  /-- Dienstbehörde. -/
  | dienstbehoerde
  deriving DecidableEq, Repr

/-- § 124 Abs 1 Satz 1 und 3: Zu laden sind die Parteien, Zeugen und Sachverständige; die Dienstbehörde ist nur zu verständigen.
    @key p124/abs1/satz1 @key p124/abs1/satz3 -/
def zuLaden : Teilnehmer → Bool
  | .partei | .zeuge | .sachverstaendiger => true
  | .dienstbehoerde => false

/-- § 124 Abs 2: Auf Verlangen bis zu drei Bedienstete als Vertrauenspersonen. @key p124/abs2 -/
def vertrauenspersonenZulaessig (verlangt : Bool) (anzahl : Nat) (alleBedienstet : Bool) : Bool :=
  verlangt && decide (anzahl ≤ 3) && alleBedienstet

/-- Gründe für den Ausschluss der Öffentlichkeit (§ 124 Abs 3 Z 1 bis 3). -/
inductive Ausschlussgrund where
  /-- Z 1: öffentliche Ordnung oder nationale Sicherheit. -/
  | ordnungOderSicherheit
  /-- Z 2: vor Erörterung des persönlichen Lebens- oder Geheimnisbereichs. -/
  | persoenlicherBereich
  /-- Z 3: Schutz der Identität einer Zeugin, eines Zeugen oder Dritter. -/
  | identitaetsschutz
  /-- Kein genannter Grund. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 124 Abs 3: Die Verhandlung ist öffentlich, außer der Senat beschließt auf Antrag oder von Amts wegen den Ausschluss; zulässig nur aus den drei
    Gründen. @key p124/abs3/satz1 @key p124/abs3/satz2 @key p124/abs3/z1 @key p124/abs3/z2 @key p124/abs3/z3 -/
def oeffentlich (ausschlussBeschlossen : Bool) (grund : Ausschlussgrund) : Bool :=
  !(ausschlussBeschlossen && grund != .keiner)

/-- Befund: Ohne Beschluss des Senats bleibt die Verhandlung öffentlich. -/
theorem bdg_ohne_ausschluss_oeffentlich (g : Ausschlussgrund) : oeffentlich false g = true := by simp [oeffentlich]

/-- § 124 Abs 3 Schlussteil: Fernseh-, Hörfunk-, Film- und Fotoaufnahmen sind unzulässig. @key p124/abs3/s1 -/
def aufnahmenZulaessig : Bool := false

/-- § 124 Abs 4: Beratung und Abstimmung sind vertraulich. @key p124/abs4 -/
def beratungVertraulich : Bool := true

/-! ## Beweisverfahren und Schlusswort (§ 124 Abs 5 bis 12) -/

/-- § 124 Abs 7: Niemand darf zur Antwort gezwungen werden. @key p124/abs7 -/
def antwortzwang (_beschuldigter : Bool) : Option Bool := if _beschuldigter then some false else none

/-- Wer über einen Beweisantrag entscheidet. -/
inductive Beweisentscheider where
  /-- Vorsitz. -/
  | vorsitz
  /-- Senat. -/
  | senat
  deriving DecidableEq, Repr

/-- § 124 Abs 6 Satz 3: Über Beweisanträge entscheidet die oder der Vorsitzende; verlangen die übrigen Mitglieder einen Senatsbeschluss, der Senat.
    @key p124/abs6/satz3 -/
def beweisantragEntscheider (mitgliederVerlangenBeschluss : Bool) : Beweisentscheider :=
  if mitgliederVerlangenBeschluss then .senat else .vorsitz

/-- § 124 Abs 6 Satz 2 und 4: Beweisanträge stehen den Parteien zu; ein abgesondertes Rechtsmittel gegen die Entscheidung gibt es nicht.
    @key p124/abs6/satz2 @key p124/abs6/satz4 -/
def abgesondertesRechtsmittel : Bool := false

/-- § 124 Abs 10: Das Schlusswort hat die beschuldigte Person, auch wenn die Disziplinaranwaltschaft noch erwidert.
    @key p124/abs10/satz1 @key p124/abs10/satz2 -/
def schlusswortBeschuldigter (_anwaltErwidert : Bool) : Bool := true

/- @nicht-modelliert p124/abs11: Nach Schluss der Verhandlung berät der Senat; Ablaufregel ohne Rechtsfolge
   @nicht-modelliert p124/abs12: Mündliche Verkündung samt wesentlichen Gründen unmittelbar nach dem Beschluss; Form, ohne Bedingung -/

/- @nicht-modelliert p124/abs5/satz1: Beginn mit Verlesung des Einleitungsbeschlusses; Ablaufregel ohne Rechtsfolge
   @nicht-modelliert p124/abs5/satz2: dann Vernehmung des Beschuldigten; Ablaufregel
   @nicht-modelliert p124/abs6/satz1: Beweisaufnahme in der vom Vorsitz bestimmten Reihenfolge; Ablaufregel
   @nicht-modelliert p124/abs8: Unterbrechung wegen des Gangs der Beweisaufnahme beschließt der Senat; Ermessen
   @nicht-modelliert p124/abs9/satz1: Wort an die Disziplinaranwaltschaft nach der Beweisaufnahme; Ablaufregel
   @nicht-modelliert p124/abs9/satz2: Zusammenfassung und Anträge der Disziplinaranwaltschaft; Ablaufregel -/

/-! ## Verhandlungsschrift (§ 124 Abs 13 bis 15) -/

/-- § 124 Abs 13 Satz 2 und 3: Vor der Beratung ist die Verhandlungsschrift zu verlesen oder die Aufnahme wiederzugeben, wenn die Parteien nicht
    verzichtet haben. @key p124/abs13/satz2 @key p124/abs13/satz3 -/
def verlesungNoetig (parteienVerzichtet : Bool) : Bool := !parteienVerzichtet

/-- § 124 Abs 13 Satz 4: Aufnahmen in Kurzschrift oder auf Schallträger sind binnen einer Woche in Vollschrift zu übertragen.
    @key p124/abs13/satz4 -/
def uebertragungsfristEnde (aufnahme : Datum) : Datum := aufnahme.plusTage 7

/-- § 124 Abs 13 Satz 5: Der Schallträger ist mindestens drei Monate ab der Übertragung aufzubewahren. @key p124/abs13/satz5 -/
def schalltraegerAufbewahrenBis (uebertragung : Datum) : Datum := uebertragung.plusMonate 3

/-- § 124 Abs 14 Satz 1 und 2: Einwendungen sind bis spätestens unmittelbar nach der Verlesung zu erheben; nicht berücksichtigte werden als
    Nachtrag aufgenommen. @key p124/abs14/satz1 @key p124/abs14/satz2 -/
def alsNachtragAufzunehmen (rechtzeitigErhoben beruecksichtigt : Bool) : Option Bool :=
  if rechtzeitigErhoben then some (!beruecksichtigt) else none

/- @nicht-modelliert p124/abs13/satz1: Unterfertigung der Verhandlungsschrift durch Vorsitz und Schriftführung; Form
   @nicht-modelliert p124/abs14/satz3: Verkündung am Ende der Verhandlungsschrift protokollieren; Form
   @nicht-modelliert p124/abs14/satz4: § 14 Abs 3, 4 letzter Satz und 5 AVG sind auf die Verhandlungsschrift nicht anzuwenden; betrifft nur die Niederschrift
   @nicht-modelliert p124/abs15: Beratungsprotokoll; Form -/

/-! ## Unterbrechung, Vertagung, Wiederholung (§ 125) -/

/- @nicht-modelliert p125/t1/satz1: Unterbrechen oder Vertagen bei besonderen Gründen; Ermessen des Vorsitzes, ohne Rechtsfolge im Modul -/

/-- § 125 Satz 3: Wiederholung bei geänderter Senatsbesetzung oder mehr als sechs Monaten seit der Vertagung; sonst trägt der Vorsitz die
    wesentlichen Vorgänge vor (Satz 2). @key p125/t1/satz2 @key p125/t1/satz3 -/
def verhandlungZuWiederholen (senatGeaendert : Bool) (vertagung wiederaufnahme : Datum) : Bool :=
  senatGeaendert || !(wiederaufnahme.le (vertagung.plusMonate 6))

/-! ## Zeugenschutz (§ 125b) -/

/-- Ergebnis zur Vertrauensperson einer Zeugin oder eines Zeugen. -/
inductive Vertrauensbeiziehung where
  /-- Ist zu gestatten oder beizuziehen. -/
  | mussDabeiSein
  /-- Kann ausgeschlossen werden. -/
  | kannAusgeschlossenWerden
  /-- Das Gesetz verlangt keine. -/
  | nichtVerlangt
  deriving DecidableEq, Repr

/-- § 125b Abs 1: Auf Verlangen ist eine Vertrauensperson zu gestatten; bei noch nicht Vierzehnjährigen ist, soweit zweckmäßig, jedenfalls eine
    beizuziehen. Ausgeschlossen werden kann, wer der Mitwirkung verdächtig, am Verfahren beteiligt ist oder die Aussage beeinflussen könnte.
    @key p125b/abs1/satz1 @key p125b/abs1/satz2 @key p125b/abs1/satz4 -/
def vertrauensperson (verlangt : Bool) (alter : Nat) (zweckmaessigFuerKind verdaechtigBeteiligtOderBeeinflussend : Bool) : Vertrauensbeiziehung :=
  if verlangt || (decide (alter < 14) && zweckmaessigFuerKind) then
    if verdaechtigBeteiligtOderBeeinflussend then .kannAusgeschlossenWerden else .mussDabeiSein
  else .nichtVerlangt

/-- § 125b Abs 1 Satz 3: Auf diese Rechte ist in der Vorladung hinzuweisen. @key p125b/abs1/satz3 -/
def hinweisInVorladung : Bool := true

/- @nicht-modelliert p125b/abs2/satz1: Beschränkung auf das Mitverfolgen mit Bild und Ton im Zeugeninteresse; Ermessen des Vorsitzes -/

/- @nicht-modelliert p125b/abs2/satz2: Anmerkung über die Aufhebung des Abs 3; kein Normtext -/

/-! ## Mitteilungsverbot und Veröffentlichung (§§ 128, 128a) -/

/-- § 128: Soweit die Öffentlichkeit ausgeschlossen wurde, sind Mitteilungen an sie untersagt. Sonst sagt die Bestimmung nichts.
    @key p128/t1 -/
def mitteilungAnOeffentlichkeitVerboten (ausgeschlossenFuerDiesenTeil : Bool) : Option Bool :=
  if ausgeschlossenFuerDiesenTeil then some true else none

/-- Entscheidungsart für die Veröffentlichung. -/
inductive Entscheidungsart where
  /-- Disziplinarerkenntnis. -/
  | erkenntnis
  /-- Einstellungsbeschluss. -/
  | einstellung
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 128a: Rechtskräftige Erkenntnisse und Einstellungsbeschlüsse sind unverzüglich anonymisiert im RIS zu veröffentlichen. @key p128a/t1 -/
def imRisZuVeroeffentlichen (a : Entscheidungsart) (rechtskraeftig : Bool) : Bool := a != .andere && rechtskraeftig

example :
    ladungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧ ladungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 15⟩ = false ∧ zuLaden .partei = true ∧
    zuLaden .zeuge = true ∧ zuLaden .sachverstaendiger = true ∧ zuLaden .dienstbehoerde = false ∧ vertrauenspersonenZulaessig true 3 true = true ∧ vertrauenspersonenZulaessig true 4 true = false ∧
    vertrauenspersonenZulaessig false 1 true = false ∧ vertrauenspersonenZulaessig true 1 false = false ∧
    oeffentlich false .ordnungOderSicherheit = true ∧ oeffentlich true .ordnungOderSicherheit = false ∧
    oeffentlich true .persoenlicherBereich = false ∧ oeffentlich true .identitaetsschutz = false ∧ oeffentlich true .keiner = true ∧
    aufnahmenZulaessig = false ∧ beratungVertraulich = true ∧ antwortzwang true = some false ∧ antwortzwang false = none ∧
    beweisantragEntscheider true = .senat ∧ beweisantragEntscheider false = .vorsitz ∧ abgesondertesRechtsmittel = false ∧
    schlusswortBeschuldigter true = true := by
  decide

example :
    verlesungNoetig false = true ∧ verlesungNoetig true = false ∧ uebertragungsfristEnde ⟨2027, 3, 1⟩ = ⟨2027, 3, 8⟩ ∧
    schalltraegerAufbewahrenBis ⟨2027, 3, 31⟩ = ⟨2027, 6, 30⟩ ∧ alsNachtragAufzunehmen true false = some true ∧
    alsNachtragAufzunehmen true true = some false ∧ alsNachtragAufzunehmen false false = none ∧ verhandlungZuWiederholen false ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = false ∧
    verhandlungZuWiederholen false ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = true ∧ verhandlungZuWiederholen true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = true := by
  decide +kernel

example :
    vertrauensperson true 30 false false = .mussDabeiSein ∧ vertrauensperson true 30 false true = .kannAusgeschlossenWerden ∧
    vertrauensperson false 13 true false = .mussDabeiSein ∧ vertrauensperson false 14 true false = .nichtVerlangt ∧
    vertrauensperson false 13 false false = .nichtVerlangt ∧ hinweisInVorladung = true ∧ mitteilungAnOeffentlichkeitVerboten true = some true ∧
    mitteilungAnOeffentlichkeitVerboten false = none ∧ imRisZuVeroeffentlichen .erkenntnis true = true ∧
    imRisZuVeroeffentlichen .einstellung true = true ∧ imRisZuVeroeffentlichen .erkenntnis false = false ∧
    imRisZuVeroeffentlichen .andere true = false := by
  decide

/- Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): 69 Mutanten, alle gültig und getötet. -/

end AustrianLawLean.BDG.DisziplinarVerhandlung
