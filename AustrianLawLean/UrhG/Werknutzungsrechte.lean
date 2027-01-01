import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: Wirkung, Übertragung, Haftung und Auflösung von Werknutzungsrechten (§§ 26 bis 30 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 26 (`NOR12024427`), § 27 (`NOR12024428`), § 28 (`NOR12024429`), § 29 (`NOR12024430`), § 30 (`NOR12024431`).

Zitate:
* **§ 26 UrhG:**
  * § 26 Satz 1: „Auf welche Art, mit welchen Mitteln und innerhalb welcher örtlichen und zeitlichen Grenzen das Werk von einem Werknutzungsberechtigten (§ 24 Abs. 1 Satz 2) benutzt werden darf, richtet sich nach dem mit dem Urheber abgeschlossenen Vertrag.“
  * § 26 Satz 2: „Soweit hienach das Werknutzungsrecht reicht, hat sich auch der Urheber gleich einem Dritten, jedoch unbeschadet seines Rechtes, Verletzungen des Urheberrechtes gerichtlich zu verfolgen, der Benutzung des Werkes zu enthalten.“
  * § 26 Satz 3: „Mit dem Erlöschen dieser Verpflichtung erlangt das Verwertungsrecht seine frühere Kraft.“
* **§ 27 UrhG:**
  * § 27 Abs 1: „Werknutzungsrechte sind vererblich und veräußerlich.“
  * § 27 Abs 2 Satz 1: „Auf Sondernachfolger kann ein Werknutzungsrecht in der Regel nur mit Einwilligung des Urhebers übertragen werden.“
  * § 27 Abs 2 Satz 2: „Die Einwilligung kann nur aus einem wichtigen Grunde verweigert werden.“
  * § 27 Abs 2 Satz 3: „Sie gilt als erteilt, wenn der Urheber sie nicht binnen zwei Monaten nach dem Empfang der schriftlichen Aufforderung des Werknutzungsberechtigten oder dessen, auf den das Werknutzungsrecht übertragen werden soll, versagt; auf diese Wirkung muß in der Aufforderung ausdrücklich hingewiesen sein.“
  * § 27 Abs 3 Satz 1: „Wer ein Werknutzungsrecht im Wege der Sondernachfolge erwirbt, hat an Stelle des Veräußerers die Verbindlichkeiten zu erfüllen, die diesem nach dem mit dem Urheber geschlossenen Vertrag obliegen.“
  * § 27 Abs 3 Satz 2: „Für das dem Urheber gebührende Entgelt sowie für den Schaden, den der Erwerber im Falle der Nichterfüllung einer der aus diesem Vertrag für ihn entspringenden Pflichten dem Urheber zu ersetzen hat, haftet der Veräußerer dem Urheber wie ein Bürge und Zahler.“
  * § 27 Abs 4: „Vom Veräußerer mit dem Erwerber ohne Einwilligung des Urhebers getroffene Vereinbarungen, die dem Absatz 3 zum Nachteil des Urhebers widersprechen, sind diesem gegenüber unwirksam.“
  * § 27 Abs 5: „Die Haftung des Erwerbers für einen schon vor der Übernahme gegen den Veräußerer entstandenen Schadenersatzanspruch des Urhebers richtet sich nach den allgemeinen Vorschriften.“
* **§ 28 UrhG:**
  * § 28 Abs 1: „Ist nichts anderes vereinbart, so kann ein Werknutzungsrecht mit dem Unternehmen, zu dem es gehört, oder mit einem solchen Zweige des Unternehmens auf einen anderen übertragen werden, ohne daß es der Einwilligung des Urhebers bedarf.“
  * § 28 Abs 2 Satz 1: „Ferner können, wenn der Werknutzungsberechtigte zur Ausübung seines Rechtes nicht verpflichtet ist und mit dem Urheber nichts anderes vereinbart hat, ohne dessen Einwilligung übertragen werden:“
  * § 28 Abs 2 Z 1: „Werknutzungsrechte an Sprachwerken und Werken der im § 2, Z 3, bezeichneten Art, die entweder auf Bestellung des Werknutzungsberechtigten nach seinem den Inhalt und die Art der Behandlung bezeichnenden Plane oder bloß als Hilfs- oder Nebenarbeit für ein fremdes Werk geschaffen werden;“
  * § 28 Abs 2 Z 2: „Werknutzungsrechte an Werken der Lichtbildkunst (Lichtbildwerken) und des Kunstgewerbes, die auf Bestellung oder im Dienst eines gewerblichen Unternehmens für dieses geschaffen werden.“
* **§ 29 UrhG:**
  * § 29 Abs 1: „Wird von einem Werknutzungsrecht ein dem Zwecke seiner Bestellung entsprechender Gebrauch überhaupt nicht oder nur in so unzureichendem Maße gemacht, daß wichtige Interessen des Urhebers beeinträchtigt werden, so kann dieser, wenn ihn kein Verschulden daran trifft, das Vertragsverhältnis, soweit es das Werknutzungsrecht betrifft, vorzeitig lösen.“
  * § 29 Abs 2 Satz 1: „Die Auflösung kann erst nach fruchtlosem Ablauf einer vom Urheber dem Werknutzungberechtigten gesetzten angemessenen Nachfrist erklärt werden.“
  * § 29 Abs 2 Satz 2: „Der Setzung einer Nachfrist bedarf es nicht, wenn die Ausübung des Werknutzungsrechtes dem Erwerber unmöglich ist oder von ihm verweigert wird oder wenn die Gewährung einer Nachfrist überwiegende Interessen des Urhebers gefährdet.“
  * § 29 Abs 3 Satz 1: „Auf das Recht, das Vertragsverhältnis aus den im Absatz 1 bezeichneten Gründen zu lösen, kann im voraus für eine drei Jahre übersteigende Frist nicht verzichtet werden.“
  * § 29 Abs 3 Satz 2: „In diese Frist wird die Zeit nicht eingerechnet, in der der Werknutzungsberechtigte durch Umstände, die auf seiten des Urhebers liegen, daran verhindert war, das Werk zu benutzen.“
  * § 29 Abs 4: „Die Wirksamkeit der vom Urheber abgegebenen Erklärung, das Vertragsverhältnis aufzulösen, kann nicht bestritten werden, wenn der Werknutzungsberechtigte diese Erklärung nicht binnen 14 Tagen nach ihrem Empfang zurückweist.“
* **§ 30 UrhG:**
  * § 30 Abs 1: „Bei den im § 28, Absatz 2, Z 1 und 2, bezeichneten Werknutzungsrechten gelten die Vorschriften des § 29 nur, wenn der Werknutzungsberechtigte zur Ausübung seines Rechtes verpflichtet ist.“
  * § 30 Abs 2: „Durch die Vorschriften des § 29 werden die dem Urheber nach Vertrag oder Gesetz zustehenden Rechte nicht berührt, den Vertrag aus anderen Gründen aufzuheben, vom Vertrag zurückzutreten oder dessen Erfüllung zu begehren sowie Schadenersatz wegen Nichterfüllung zu verlangen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur`: § 26 (28, davon 10 gelesen), § 27 (3), § 28 (2), § 29 (10), § 30 (1), als Rechtssätze gelesen; Volltext: OGH 4 Ob 158/09b und 4 Ob 135/09w.

* **RS0077713**: Der Urheber muss sich der Benutzung enthalten, darf aber Verletzungen verfolgen. **RS0077656**: Nur der Inhaber eines Werknutzungsrechts klagt im eigenen Namen, nicht der bloß Berechtigte
  einer Bewilligung.
* **RS0077736**: »in der Regel« (§ 27 Abs 2) heißt: Eine vorausgehende abweichende Vereinbarung macht die Einwilligung entbehrlich.
* **RS0134578** (4 Ob 158/09b): Die 14 Tage des § 29 Abs 4 sind Fallfrist, auch wenn die Nachfrist noch läuft. **RS0077758**: auch ohne Nachfristsetzung. **RS0134579**: auch wenn der Berechtigte eine
  Ausnahme (§ 30 Abs 1, § 40 Abs 3) geltend macht. **RS0077747**: Der Rücktritt nach allgemeinem Recht bleibt.
* **RS0125288** (4 Ob 135/09w): Bei Übertragung erfüllt der Erwerber die Pflichten; der Veräußerer haftet nur für Entgelt und Nichterfüllungsschaden.

* **RS0112212** (4 Ob 159/99g): Wer ein Logo als Unternehmenszeichen zeichnen lässt, darf es mit dem Unternehmen weiterveräußern (§ 28 Abs 1); bestimmte Änderungen muss die Urheberin nicht hinnehmen.
* **RS0124003**: Wie weit ein Werknutzungsrecht reicht, ist eine Rechtsfrage. **RS0077716**: Entgelt nach § 86 und Schadenersatz nach § 87 wegen eines eingeräumten Rechts macht nur der Berechtigte geltend.
* **RS0134577**: Die Bestreitungsobliegenheit entfällt nicht, weil schon gestritten wird. **RS0077750**: Schon die Erklärung löst den Vertrag; maßgebend sind die Voraussetzungen in diesem Zeitpunkt.

## Lesarten

* § 29 Abs 1 verlangt beeinträchtigte wichtige Interessen sprachlich für den unzureichenden Gebrauch (»in so unzureichendem Maße, dass«). Ob sie auch beim völligen Nichtgebrauch nötig sind, sagt der
  Satz nicht eindeutig: Ohne beeinträchtigte Interessen ist dort `offen`.
* § 40c Satz 2 sperrt § 29 für Programme, die ab dem 1. März 1993 geschaffen wurden (Art II Abs 5 BGBl. Nr. 93/1993). Bei Datenbankwerken (§ 40f Abs 3; Art IV Abs 1 BGBl. I Nr. 25/1998) gilt
  derselbe Stichtag; für ältere ist offen.

## Nicht modelliert

* Inhalt und Auslegung des Werknutzungsvertrags im Einzelfall (§ 26 Satz 1).

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26–30 UrhG, OGH RS0077713, RS0134578 | `urhg_uebertragung_beispiele`, `urhg_aufloesung_beispiele`, `urhg_bestreitung_beispiele`

namespace AustrianLawLean.UrhG.Werknutzungsrechte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Wirkung des Werknutzungsrechts (§ 26) -/

/-- § 26 Satz 2 und 3: Darf der Urheber selbst noch so nutzen, wie das ausschließliche Werknutzungsrecht reicht? Nein, solange es so weit reicht; ist es erloschen, hat das Verwertungsrecht
    seine frühere Kraft. Eine gesetzliche Vorbehaltsregel (§§ 31a, 34 bis 37a) lässt ihm die Nutzung trotzdem (`gesetzlichVorbehalten`).
    @nicht-modelliert p26/t1/satz1: Art, Mittel und Grenzen der Benutzung richten sich nach dem Vertrag.
    @key 10001848/p26/t1/satz2
    @key 10001848/p26/t1/satz3 -/
def urheberDarfNutzen (rechtReichtDarueber erloschen gesetzlichVorbehalten : Wertung) : Wertung := oder erloschen (oder gesetzlichVorbehalten (nicht rechtReichtDarueber))

/-- Wer im eigenen Namen Verletzungen verfolgen will. -/
inductive Klaeger where
  | urheber
  | inhaberWerknutzungsrecht
  | inhaberBewilligung
  deriving DecidableEq, Repr

/-- § 26 Satz 2 mit RS0077713 und RS0077656: Darf er oder sie im eigenen Namen Verletzungen des Rechts gerichtlich verfolgen, soweit das Werknutzungsrecht reicht? Der Urheber trotz der
    Belastung ja, der Inhaber eines Werknutzungsrechts ja, der bloß Bewilligungsberechtigte nein. -/
def klagebefugt : Klaeger → Wertung
  | .urheber => ja
  | .inhaberWerknutzungsrecht => ja
  | .inhaberBewilligung => nein

theorem urhg_wirkung_beispiele :
    urheberDarfNutzen ja nein nein = nein ∧ urheberDarfNutzen ja ja nein = ja ∧ urheberDarfNutzen ja nein ja = ja ∧ urheberDarfNutzen nein nein nein = ja ∧
    urheberDarfNutzen offen nein nein = offen ∧
    klagebefugt .urheber = ja ∧ klagebefugt .inhaberWerknutzungsrecht = ja ∧ klagebefugt .inhaberBewilligung = nein := by decide

/-! ## Übertragung (§§ 27, 28) -/

/-- § 28 Abs 2 Z 1 und 2 mit den Bedingungen jeder Ziffer. -/
inductive Sorte where
  /-- Z 1: Sprachwerk oder Werk der Art des § 2 Z 3, auf Bestellung nach Plan oder bloß als Hilfs- oder Nebenarbeit für ein fremdes Werk. -/
  | sprachwerk (aufBestellungNachPlan hilfsOderNebenarbeit : Wertung)
  /-- Z 2: Lichtbildwerk oder Werk des Kunstgewerbes, auf Bestellung oder im Dienst eines gewerblichen Unternehmens für dieses geschaffen. -/
  | lichtbildOderKunstgewerbe (aufBestellung imDienstEinesGewerblichenUnternehmens : Wertung)
  deriving DecidableEq, Repr

def Sorte.erfuellt : Sorte → Wertung
  | .sprachwerk b h => oder b h
  | .lichtbildOderKunstgewerbe b d => oder b d

/-- Auf welchem Weg das Werknutzungsrecht weitergehen soll. -/
inductive Weg where
  | vererbung
  /-- Veräußerung an einen Sondernachfolger (§ 27 Abs 2). -/
  | sondernachfolge
  /-- Mit dem Unternehmen oder Unternehmenszweig, zu dem es gehört (§ 28 Abs 1). -/
  | mitUnternehmen
  /-- § 28 Abs 2: der Werknutzungsberechtigte ist zur Ausübung nicht verpflichtet, und es geht um ein Werk der in Z 1 oder Z 2 beschriebenen Art. -/
  | sorteDesAbs2 (z : Sorte)
  deriving DecidableEq, Repr

/-- §§ 27 Abs 1, Abs 2 Satz 1 und 28: Braucht die Weitergabe die Einwilligung des Urhebers? Vererbung nein. Sonst nein, wenn freie Weitergabe vereinbart ist (»in der Regel«, RS0077736), oder wenn
    eine Ausnahme greift: mit dem Unternehmen (§ 28 Abs 1) oder nach § 28 Abs 2 (keine Ausübungspflicht, Werk der Z 1 oder 2), jeweils soweit nicht die Einwilligung vorbehalten ist. Greift keine
    Ausnahme, gilt § 27 Abs 2. Widersprechen sich die Abreden, `offen`. Für Filmwerke (§ 40 Abs 2) und Programme und Datenbankwerke (§§ 40c, 40f Abs 3) gelten eigene Regeln (dort).
    @key 10001848/p27/abs1
    @key 10001848/p27/abs2/satz1
    @key 10001848/p28/abs1
    @key 10001848/p28/abs2/satz1
    @key 10001848/p28/abs2/z1
    @key 10001848/p28/abs2/z2 -/
def einwilligungNoetig (w : Weg) (freieWeitergabeVereinbart einwilligungVorbehalten ausuebungspflicht : Wertung) : Wertung :=
  match w with
  | .vererbung => nein
  | _ =>
    let ausnahme : Wertung := match w with
      | .mitUnternehmen => nicht einwilligungVorbehalten
      | .sorteDesAbs2 z => und (nicht ausuebungspflicht) (und (nicht einwilligungVorbehalten) z.erfuellt)
      | _ => nein
    if freieWeitergabeVereinbart = ja ∧ einwilligungVorbehalten = ja then offen else nicht (oder freieWeitergabeVereinbart ausnahme)

theorem urhg_uebertragung_beispiele :
    einwilligungNoetig .vererbung nein nein nein = nein ∧ einwilligungNoetig .sondernachfolge nein nein nein = ja ∧ einwilligungNoetig .sondernachfolge ja nein nein = nein ∧
    einwilligungNoetig .sondernachfolge offen nein nein = offen ∧ einwilligungNoetig .sondernachfolge nein ja nein = ja ∧ einwilligungNoetig .sondernachfolge ja ja nein = offen ∧
    einwilligungNoetig .mitUnternehmen nein nein nein = nein ∧ einwilligungNoetig .mitUnternehmen nein ja nein = ja ∧ einwilligungNoetig .mitUnternehmen ja nein nein = nein ∧
    einwilligungNoetig (.sorteDesAbs2 (.sprachwerk ja nein)) nein nein nein = nein ∧ einwilligungNoetig (.sorteDesAbs2 (.sprachwerk nein ja)) nein nein nein = nein ∧
    einwilligungNoetig (.sorteDesAbs2 (.sprachwerk nein nein)) nein nein nein = ja ∧ einwilligungNoetig (.sorteDesAbs2 (.sprachwerk nein nein)) ja nein nein = nein ∧
    einwilligungNoetig (.sorteDesAbs2 (.sprachwerk ja nein)) nein nein ja = ja ∧ einwilligungNoetig (.sorteDesAbs2 (.sprachwerk ja nein)) nein ja nein = ja ∧
    einwilligungNoetig (.sorteDesAbs2 (.lichtbildOderKunstgewerbe ja nein)) nein nein nein = nein ∧
    einwilligungNoetig (.sorteDesAbs2 (.lichtbildOderKunstgewerbe nein ja)) nein nein nein = nein ∧ einwilligungNoetig (.sorteDesAbs2 (.lichtbildOderKunstgewerbe nein nein)) nein nein nein = ja := by
  decide

/-- Wie eine Aufforderung zur Einwilligung ausgegangen ist (§ 27 Abs 2 Satz 2 und 3). -/
inductive Einwilligung where
  /-- Binnen zwei Monaten aus wichtigem Grund versagt. -/
  | versagt
  /-- Binnen zwei Monaten versagt, aber ohne wichtigen Grund: die Weigerung trägt nicht (Satz 2); mehr sagt die Norm nicht. -/
  | versagtOhneWichtigenGrund
  /-- Durch Schweigen erteilt. -/
  | gilt
  /-- Die Frist läuft noch. -/
  | ausstehend
  /-- Keine Fiktion (kein Hinweis auf die Wirkung oder keine schriftliche Aufforderung). -/
  | keineFiktion
  /-- Nach Ablauf von zwei Monaten versagt, ohne dass eine Fiktion eingetreten war: die Versagung steht. -/
  | versagtNachFristOhneFiktion
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 2 Satz 2 und 3: Stand der Einwilligung nach einer Aufforderung, die den Empfang `zugang` hatte. `versagtAm`: Tag, an dem der Urheber die Einwilligung versagt hat. Die Frist von
    zwei Monaten wird bei Fristende am Wochenende in beiden Lesarten gerechnet. Die Aufforderung ist schriftlich und weist ausdrücklich auf die Wirkung hin (beides Eingabe).
    @key 10001848/p27/abs2/satz2
    @key 10001848/p27/abs2/satz3 -/
def einwilligungNachAufforderung (schriftlich hinweisAufWirkung wichtigerGrund : Wertung) (zugang : Datum) (versagtAm : Option Datum) (heute : Datum) : Einwilligung :=
  let ende := zugang.plusMonate 2
  match versagtAm with
  | some v =>
    match rechtzeitigMitOderOhneVerschiebung ende v, wichtigerGrund with
    | .ja, .ja => .versagt
    | .ja, .nein => .versagtOhneWichtigenGrund
    | .nein, _ =>
      match und schriftlich hinweisAufWirkung with
      | .ja => .gilt
      | .nein => .versagtNachFristOhneFiktion
      | .offen => .offen
    | _, _ => .offen
  | none =>
    match und schriftlich hinweisAufWirkung, rechtzeitigMitOderOhneVerschiebung ende heute with
    | .nein, _ => .keineFiktion
    | _, .ja => .ausstehend
    | .ja, .nein => .gilt
    | _, _ => .offen

/-- **Zwei Monate:** Empfang am 10. März 2027 (Mittwoch), Ende Montag, 10. Mai 2027. -/
theorem urhg_einwilligungsfiktion_beispiele :
    einwilligungNachAufforderung ja ja ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 10⟩ = .ausstehend ∧
    einwilligungNachAufforderung ja ja ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .gilt ∧
    einwilligungNachAufforderung ja nein ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .keineFiktion ∧
    einwilligungNachAufforderung nein ja ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .keineFiktion ∧
    einwilligungNachAufforderung offen ja ja ⟨2027, 3, 10⟩ none ⟨2027, 5, 11⟩ = .offen ∧
    einwilligungNachAufforderung ja ja ja ⟨2027, 3, 10⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 1⟩ = .versagt ∧
    einwilligungNachAufforderung ja ja nein ⟨2027, 3, 10⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 1⟩ = .versagtOhneWichtigenGrund ∧
    einwilligungNachAufforderung ja ja ja ⟨2027, 3, 10⟩ (some ⟨2027, 5, 11⟩) ⟨2027, 6, 1⟩ = .gilt ∧
    einwilligungNachAufforderung ja nein ja ⟨2027, 3, 10⟩ (some ⟨2027, 5, 11⟩) ⟨2027, 6, 1⟩ = .versagtNachFristOhneFiktion ∧
    einwilligungNachAufforderung ja ja offen ⟨2027, 3, 10⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 1⟩ = .offen := by decide

/-! ## Haftung nach der Übertragung (§ 27 Abs 3 bis 5) -/

/-- Wofür der Urheber jemanden in Anspruch nehmen will. -/
inductive Forderung where
  | entgelt
  /-- Schaden, weil der Erwerber eine aus dem Vertrag für ihn entspringende Pflicht nicht erfüllt. -/
  | schadenDurchErwerber
  /-- Ein schon vor der Übernahme gegen den Veräußerer entstandener Schadenersatzanspruch. -/
  | schadenVorUebernahme
  /-- Die zusätzliche Vergütung nach § 37c. -/
  | zusatzverguetung
  deriving DecidableEq, Repr

inductive Beteiligter where
  | erwerber
  | veraeusserer
  deriving DecidableEq, Repr

/-- § 27 Abs 3 und 5: Haftet der Beteiligte dem Urheber? Der Erwerber erfüllt die Pflichten des Veräußerers; der Veräußerer haftet für Entgelt und Schaden aus Nichterfüllung durch den
    Erwerber wie ein Bürge und Zahler. Für früher entstandenen Schadenersatz richtet sich die Haftung des Erwerbers nach den allgemeinen Vorschriften (`offen`), die des Veräußerers
    bleibt ungeregelt (`nichtAusDieser`). Für die zusätzliche Vergütung nach § 37c haftet der Erwerber unmittelbar, der Veräußerer nicht mehr (§ 37c Abs 1 Satz 2 und 3).
    @key 10001848/p37c/abs1/satz2
    @key 10001848/p37c/abs1/satz3
    @key 10001848/p27/abs3/satz1
    @key 10001848/p27/abs3/satz2
    @key 10001848/p27/abs5 -/
def haftet (wer : Beteiligter) (f : Forderung) (anspruchEntstanden : Wertung) : Anspruchsfolge :=
  match wer, f with
  | .erwerber, .schadenVorUebernahme => .offen
  | .veraeusserer, .schadenVorUebernahme => .nichtAusDieser
  | .veraeusserer, .zusatzverguetung => .ausgeschlossen
  | _, _ => folgtWenn anspruchEntstanden

/-- § 27 Abs 4: Ist eine Vereinbarung zwischen Veräußerer und Erwerber dem Urheber gegenüber unwirksam? Ja, wenn sie Abs 3 zu seinem Nachteil widerspricht und er nicht eingewilligt hat.
    @key 10001848/p27/abs4 -/
def abredeUnwirksam (widersprichtZumNachteil urheberEingewilligt : Wertung) : Anspruchsfolge := ausgeschlossenWenn (und widersprichtZumNachteil (nicht urheberEingewilligt))

theorem urhg_erwerberhaftung_beispiele :
    haftet .erwerber .entgelt ja = .besteht ∧ haftet .veraeusserer .entgelt ja = .besteht ∧ haftet .veraeusserer .schadenDurchErwerber ja = .besteht ∧
    haftet .veraeusserer .entgelt nein = .nichtAusDieser ∧
    haftet .veraeusserer .zusatzverguetung ja = .ausgeschlossen ∧ haftet .erwerber .zusatzverguetung ja = .besteht ∧ haftet .erwerber .zusatzverguetung nein = .nichtAusDieser ∧ haftet .erwerber .schadenVorUebernahme ja = .offen ∧ haftet .veraeusserer .schadenVorUebernahme ja = .nichtAusDieser ∧
    abredeUnwirksam ja nein = .ausgeschlossen ∧ abredeUnwirksam ja ja = .nichtAusDieser ∧ abredeUnwirksam nein nein = .nichtAusDieser ∧ abredeUnwirksam offen nein = .offen := by decide

/-! ## Vorzeitige Auflösung (§§ 29, 30) -/

/-- Warum es keiner Nachfrist bedarf (§ 29 Abs 2 Satz 2). -/
structure Nachfrist where
  /-- Eine angemessene Nachfrist gesetzt und fruchtlos abgelaufen. -/
  fruchtlosAbgelaufen : Wertung
  ausuebungUnmoeglich : Wertung
  ausuebungVerweigert : Wertung
  nachfristGefaehrdetUeberwiegendeInteressen : Wertung
  deriving DecidableEq, Repr

def Nachfrist.genuegt (n : Nachfrist) : Wertung :=
  oder n.fruchtlosAbgelaufen (oder n.ausuebungUnmoeglich (oder n.ausuebungVerweigert n.nachfristGefaehrdetUeberwiegendeInteressen))

/-- Wie das Werk genutzt wird. -/
inductive Gebrauch where
  | ueberhauptNicht
  | unzureichend
  | zweckentsprechend
  deriving DecidableEq, Repr

/-- Die Ausschlussgründe, die nicht in § 29 selbst stehen. -/
structure Sonderfall where
  /-- § 30 Abs 1: ein Recht an einem in § 28 Abs 2 Z 1 oder 2 bezeichneten Werk. -/
  sorteDesParagraf28 : Wertung
  zurAusuebungVerpflichtet : Wertung
  /-- § 40c Satz 2. -/
  computerprogramm : Wertung
  /-- § 40f Abs 3 mit § 40c Satz 2. -/
  datenbankwerk : Wertung
  /-- § 40 Abs 3: gewerbsmäßig hergestelltes Filmwerk. -/
  filmwerk : Wertung
  /-- Wann das Programm oder Datenbankwerk geschaffen wurde (Stichtag 1. März 1993). -/
  geschaffen : Datum
  deriving DecidableEq, Repr

/-- § 40c Satz 2 (und § 40f Abs 3): Sperrt die Programm- oder Datenbankregel § 29? Programme ab dem 1. März 1993 ja, ältere nein; Datenbankwerke ab diesem Tag ja, ältere `offen` (Lesart). -/
def Sonderfall.programmSperre (s : Sonderfall) : Wertung :=
  if (Datum.mk 1993 3 1).toTag ≤ s.geschaffen.toTag then oder s.computerprogramm s.datenbankwerk
  else match s.datenbankwerk with
    | .nein => nein
    | _ => offen

def Sonderfall.gesperrt (s : Sonderfall) : Wertung :=
  oder s.programmSperre (oder s.filmwerk (und s.sorteDesParagraf28 (nicht s.zurAusuebungVerpflichtet)))

/-- Ein im Voraus erklärter Verzicht auf die Auflösung. -/
structure Verzicht where
  erklaert : Wertung
  beginn : Datum
  /-- Vereinbarte Dauer in Monaten; `none`: unbefristet. -/
  vereinbarteMonate : Option Nat
  /-- Tage, in denen der Berechtigte durch Umstände auf der Seite des Urhebers an der Nutzung gehindert war. -/
  hinderungstage : Nat
  deriving DecidableEq, Repr

def keinVerzicht : Verzicht := ⟨nein, ⟨2027, 1, 1⟩, none, 0⟩

/-- § 29 Abs 3: Bindet der Verzicht am Tag `heute` noch? Nur ein erklärter, höchstens für die vereinbarte Zeit und höchstens drei Jahre ab `beginn`; die Hinderungszeit zählt nicht mit.
    @key 10001848/p29/abs3/satz1
    @key 10001848/p29/abs3/satz2 -/
def verzichtBindet (v : Verzicht) (heute : Datum) : Wertung :=
  let monate := match v.vereinbarteMonate with
    | some m => if m < 36 then m else 36
    | none => 36
  und v.erklaert (Wertung.ofBool (decide (heute.toTag ≤ ((v.beginn.plusMonate monate).plusTage v.hinderungstage).toTag)))

/-- Liegt der Gebrauchsmangel des § 29 Abs 1 vor? Beim völligen Nichtgebrauch ohne beeinträchtigte Interessen `offen` (Lesart). -/
def gebrauchsmangel (g : Gebrauch) (wichtigeInteressenBeeintraechtigt : Wertung) : Wertung :=
  match g with
  | .ueberhauptNicht => if wichtigeInteressenBeeintraechtigt = ja then ja else offen
  | .unzureichend => wichtigeInteressenBeeintraechtigt
  | .zweckentsprechend => nein

/-- § 29 Abs 1 und 2: Kann der Urheber das Werknutzungsrecht vorzeitig auflösen? Ja, wenn das Recht nicht oder so unzureichend genutzt wird, dass wichtige Interessen leiden, ihn kein
    Verschulden daran trifft, eine Nachfrist fruchtlos abgelaufen ist oder nicht nötig ist, keine Sonderregel sperrt und kein wirksamer Verzicht bindet. Werknutzungsbewilligungen erfasst die
    Norm nicht. Fehlt eine Voraussetzung, bleiben andere Rechte (§ 30 Abs 2).
    @key 10001848/p29/abs1
    @key 10001848/p29/abs2/satz1
    @key 10001848/p29/abs2/satz2
    @key 10001848/p30/abs1
    @nicht-modelliert p30/abs2: Rücktritt, Erfüllung und Schadenersatz aus anderen Gründen bleiben unberührt; das sind die allgemeinen Regeln. -/
def aufloesbar (werknutzungsrecht : Wertung) (g : Gebrauch) (wichtigeInteressenBeeintraechtigt verschuldetVomUrheber : Wertung) (n : Nachfrist) (s : Sonderfall) (v : Verzicht)
    (heute : Datum) : Anspruchsfolge :=
  folgtWenn (und werknutzungsrecht (und (gebrauchsmangel g wichtigeInteressenBeeintraechtigt) (und (nicht verschuldetVomUrheber)
    (und n.genuegt (und (nicht s.gesperrt) (nicht (verzichtBindet v heute)))))))

def nachfristGesetzt : Nachfrist := ⟨ja, nein, nein, nein⟩
def sonderfallFrei : Sonderfall := ⟨nein, nein, nein, nein, nein, ⟨2027, 1, 1⟩⟩

theorem urhg_aufloesung_beispiele :
    aufloesbar ja .unzureichend ja nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar nein .unzureichend ja nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .zweckentsprechend ja nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend nein nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .ueberhauptNicht ja nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar ja .ueberhauptNicht nein nein nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .offen ∧
    aufloesbar ja .unzureichend ja ja nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja offen nachfristGesetzt sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .offen ∧
    aufloesbar ja .unzureichend ja nein ⟨nein, nein, nein, nein⟩ sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja nein ⟨nein, ja, nein, nein⟩ sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar ja .unzureichend ja nein ⟨nein, nein, ja, nein⟩ sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar ja .unzureichend ja nein ⟨nein, nein, nein, ja⟩ sonderfallFrei keinVerzicht ⟨2027, 6, 1⟩ = .besteht := by decide

theorem urhg_aufloesung_sonderfaelle :
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨nein, nein, ja, nein, nein, ⟨2027, 1, 1⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨nein, nein, ja, nein, nein, ⟨1993, 2, 28⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨nein, nein, nein, ja, nein, ⟨1993, 3, 1⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨nein, nein, nein, ja, nein, ⟨1993, 2, 28⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .offen ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨nein, nein, nein, nein, ja, ⟨2027, 1, 1⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨ja, nein, nein, nein, nein, ⟨2027, 1, 1⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt ⟨ja, ja, nein, nein, nein, ⟨2027, 1, 1⟩⟩ keinVerzicht ⟨2027, 6, 1⟩ = .besteht ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt sonderfallFrei ⟨ja, ⟨2027, 3, 1⟩, none, 0⟩ ⟨2029, 1, 1⟩ = .nichtAusDieser ∧
    aufloesbar ja .unzureichend ja nein nachfristGesetzt sonderfallFrei ⟨ja, ⟨2027, 3, 1⟩, none, 0⟩ ⟨2030, 3, 2⟩ = .besteht := by decide

theorem urhg_verzicht_hoechstens_drei_jahre :
    verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, none, 0⟩ ⟨2030, 3, 1⟩ = ja ∧ verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, none, 0⟩ ⟨2030, 3, 2⟩ = nein ∧
    verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, some 60, 10⟩ ⟨2030, 3, 11⟩ = ja ∧ verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, some 60, 10⟩ ⟨2030, 3, 12⟩ = nein ∧
    verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, some 12, 0⟩ ⟨2028, 3, 1⟩ = ja ∧ verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, some 12, 0⟩ ⟨2028, 3, 2⟩ = nein ∧
    verzichtBindet ⟨nein, ⟨2027, 3, 1⟩, none, 0⟩ ⟨2027, 4, 1⟩ = nein ∧
    verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, some 35, 0⟩ ⟨2030, 2, 1⟩ = ja ∧ verzichtBindet ⟨ja, ⟨2027, 3, 1⟩, some 35, 0⟩ ⟨2030, 2, 2⟩ = nein := by decide

/-- § 29 Abs 4 (auch über § 37 Satz 3): Kann der Werknutzungsberechtigte die Auflösungserklärung nicht mehr bestreiten? Ja, wenn er sie nicht binnen 14 Tagen nach ihrem Empfang
    zurückweist (Fallfrist, RS0134578); das gilt auch, wenn keine Nachfrist gesetzt war (RS0077758). Fristende am Wochenende: beide Lesarten.
    @key 10001848/p29/abs4 -/
def unbestreitbar (empfang : Datum) (zurueckgewiesenAm : Option Datum) (heute : Datum) : Wertung :=
  let ende := empfang.plusTage 14
  match zurueckgewiesenAm with
  | some z => nicht (rechtzeitigMitOderOhneVerschiebung ende z)
  | none => nicht (rechtzeitigMitOderOhneVerschiebung ende heute)

/-- **14 Tage:** Empfang am 1. März 2027, letzter Tag Montag, der 15. März 2027. -/
theorem urhg_bestreitung_beispiele :
    unbestreitbar ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) ⟨2027, 4, 1⟩ = nein ∧ unbestreitbar ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) ⟨2027, 4, 1⟩ = ja ∧
    unbestreitbar ⟨2027, 3, 1⟩ none ⟨2027, 3, 15⟩ = nein ∧ unbestreitbar ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ = ja := by decide

end AustrianLawLean.UrhG.Werknutzungsrechte
