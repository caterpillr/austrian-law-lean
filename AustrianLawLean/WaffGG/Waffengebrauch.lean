import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann darf die Polizei Waffen einsetzen? (§§ 1 bis 6, 9 WaffGG)

Fassung: RIS, Waffengebrauchsgesetz 1969 (Gesetzesnummer `10005345`), geltende Fassung am 27. Dezember 2026. §§ 1, 4, 5, 6 und 9 (`NOR12059389`, `NOR12059392`, `NOR12059393`, `NOR12059394`, `NOR12059397`) in Kraft ab 1. September 1969,
§ 3 (`NOR40079558`) in Kraft ab 25. Juli 2006, § 2 (`NOR40185317`) in Kraft ab 1. August 2016.

* **Nur in fünf Fällen:** Notwehr, Widerstand gegen eine rechtmäßige Amtshandlung, rechtmäßige Festnahme, Flucht aus rechtmäßiger Haft und Gefahr durch eine Sache, etwa ein wildes Tier.
* **Zuerst das Mildere:** reden, drohen, nachlaufen, festhalten, Handschellen. Waffen nur, wenn das ungeeignet scheint oder nicht gewirkt hat.
* **Die am wenigsten gefährliche Waffe,** die noch geeignet scheint, und so schonend wie möglich. Der Schaden darf nicht offensichtlich zu groß sein.
* **Schüsse auf Menschen** und anderer lebensgefährlicher Einsatz haben strengere Regeln (`WaffGG.Lebensgefahr`), Hunde und geschlossene Einheiten eigene (`WaffGG.HundUndEinheit`).

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach den §§ 2 bis 14 WaffGG und mit dem Wort ‚Waffengebrauch‘.

* **OGH 14 Os 19/90** (`ECLI:AT:OGH0002:1990:RS0082525`): Waffen, »und damit auch die weniger gefährliche Maßnahme der Anwendung von Körperkraft«, sind »nur in den im § 2 Z 1 bis 5 WaffGG umschriebenen Fällen zulässig«.
* **OGH 12 Os 176/73** (Dokumentnummer `JJR_19740205_OGH0002_0120OS00176_7300000_001`): Wer »weder aktiv gegen Polizeibeamte vorgeht noch versucht, eine Amtshandlung zu vereiteln oder zu behindern«, gegen den fehlt die Grundvoraussetzung.
* **OGH 13 Os 117/86** (Dokumentnummer `JJR_19860116_OGH0002_0130OS00117_8600000_001`): Für den polizeilichen Waffengebrauch gilt nur das WaffGG. § 3 StGB liefert die Definition, wo es »ausdrücklich auf "gerechte Notwehr" Bezug« nimmt.
* **OGH 1 Ob 9/95** (Dokumentnummer `JJR_19950906_OGH0002_0010OB00009_9500000_004`): Ein Waffengebrauch liegt auch vor, wenn sich aus der gezogenen Schusswaffe unabsichtlich »ein Schuß löst«.
* **OGH 1 Ob 9/95** (Dokumentnummer `JJR_19950906_OGH0002_0010OB00009_9500000_003`): Der Wert des Menschenlebens verlangt, »im Zweifel von der Schußwaffe nicht Gebrauch zu machen«.
* **VwGH 2006/01/0182** (Dokumentnummer `JWR_2006010182_20100908X03`): Auch für Körperkraft und Handfesseln gilt: »es darf jeweils nur das gelindeste Mittel, das zum Erfolg« führt, angewendet werden.
* **VwGH 2004/01/0547** (Dokumentnummer `JWR_2004010547_20051213X01`): Aus der Pflicht, sich selbst zu schützen, kann »nicht per se die Befugnis zum Ziehen der Schusswaffen abgeleitet werden«. Bei entsprechender Gefahr, aus der Sicht der Polizisten beurteilt, ist es unbedenklich.
* **VwGH 2003/09/0040** (Dokumentnummer `JWR_2003090040_20060529X04`): Ist die Festnahme von vornherein rechtswidrig, sind es »auch alle nachfolgenden Akte zur Durchsetzung derselben«.
* **VfGH B1156/89** (Dokumentnummer `JFR_10099370_89B01156_01`): Auch eine eingeschlagene Autoscheibe muss einem gesetzlichen Zweck dienen, »notwendig« sein und »maßhaltend vor sich« gehen.

## Befunde

* **Wer sich nicht wehrt und nicht flieht, darf nicht mit Waffen angegangen werden** (`waffgg_einsatz_grund`), außer eine rechtmäßige Festnahme lässt sich anders nicht durchsetzen.
* **Eine rechtswidrige Festnahme rechtfertigt keine Waffe** (`waffgg_einsatz_grund`).
* **Offensichtlich zu viel ist verboten, außer bei Notwehr** (`waffgg_einsatz_mass`): Bei ihr nennt § 6 Abs 1 diese Abwägung nicht; dort begrenzt schon § 3 StGB, was notwendig und angemessen ist.
* **Erst auf die Reifen, dann auf den Menschen** (`waffgg_einsatz_mass`): Reicht die Wirkung auf eine Sache, darf die Polizei die Waffe nicht gegen Menschen richten.
* **Elektroschockwaffen stehen nicht in der Liste** (`waffgg_dienstwaffe`): § 3 nennt sie nicht ausdrücklich. Für die Justizwache zählt das Strafvollzugsgesetz ‚Distanz-Elektroimpulswaffen‘, also Taser, seit 1. September 2025 zu den Schusswaffen (§ 105 Abs 2 Z 3 StVG). Geräte, die man an den Körper halten muss, nennt es nicht. Für die Polizei fehlt so ein Satz. Das Modell antwortet `offen`.

## Auslegung

* **Passiver Widerstand:** § 2 Z 2 verlangt keinen aktiven Widerstand. Die Regierungsvorlage 497 der Beilagen, XI. GP, schreibt, die Polizei werde ‚manchmal auch genötigt sein, einen bloß passiven Widerstand durch Waffenanwendung zu überwinden‘. Verhältnismäßig muss es trotzdem sein.
* **Die Liste der Dienstwaffen ist abschließend:** Der Ausschussbericht 1193 der Beilagen, XI. GP, sagt, die Waffenarten seien ‚taxativ aufgezählt‘, damit die Behörden nicht von sich aus gefährlichere einführen. Offen ist beim Taser also nur, ob er unter ‚Schusswaffen‘ fällt.
* **Schonend heißt** nach der Regierungsvorlage zum Beispiel, mit dem Einsatzstock möglichst auf die Arme und nicht auf den Kopf zu schlagen und bei der Verfolgung eines Autos zuerst auf die Reifen zu schießen.
* **Andere Einsätze der Waffe:** Schießübungen und der Gnadenschuss für ein schwer verletztes Tier fallen nach der Regierungsvorlage nicht unter das Gesetz.
* **Wie es damals aussah:** Es zählt, was den Polizisten im Einsatz geeignet scheinen durfte (§§ 4 und 5), nicht das Wissen von später.
* **Beschwerde:** Gegen einen Waffeneinsatz kann man sich binnen sechs Wochen beim Landesverwaltungsgericht beschweren (§ 88 SPG, `VwGVG.Beschwerde`). Handelt die Polizei auf Anordnung der Staatsanwaltschaft, geht gegen das Vorgehen der Einspruch bei der Staatsanwaltschaft (sechs Wochen, § 106 StPO), außer sie überschreitet die Anordnung offenkundig: Dann bleibt es beim Landesverwaltungsgericht (OGH RS0128498, siehe `StPO.EinspruchRechtsverletzung`). Die Beschwerde binnen 14 Tagen richtet sich nur gegen die gerichtliche Bewilligung selbst (`SPG.Beschwerde`). Ersatz für Unbeteiligte: `PolBEG.Anspruch`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Den Personenkreis des § 2 gibt es so seit 1. August 2016. Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* Welche Waffen und Munition die Polizei tatsächlich zugeteilt bekommt.
* Waffengebrauch im Strafvollzug (`StVG.GewaltUndWaffen`), beim Bundesheer und beim Zoll.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 4, 5, 6, 9 WaffGG, OGH RS0082525, 12 Os 176/73, 13 Os 117/86, 1 Ob 9/95, VwGH 2006/01/0182, 2004/01/0547, 2003/09/0040, VfGH B1156/89 | `waffgg_geltung`, `waffgg_dienstwaffe`, `waffgg_ersatzwaffe`, `waffgg_vorgehen`, `waffgg_einsatz_grund`, `waffgg_einsatz_mass`

namespace AustrianLawLean.WaffGG.Waffengebrauch

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Für wen das Gesetz gilt (§§ 1, 2) -/

inductive Person where
  /-- Bundespolizei oder Gemeindewachkörper. -/
  | polizist
  /-- Angehöriger des rechtskundigen Dienstes oder sonstiger Angehöriger einer Landespolizeidirektion oder des Innenministeriums. -/
  | bedienstete (zuZwangErmaechtigt : Bool)
  | andere
  deriving DecidableEq, Repr

/-- §§ 1, 2 Einleitung: Gibt das WaffGG dieser Person ein Recht zum Waffengebrauch? `imDienst`: Sie handelt in Ausübung des Dienstes. `polizeilicherZwang`: Es geht um polizeilichen Zwang, nicht etwa um eine Schießübung.
    Für alle anderen sagt das Gesetz nichts; ihr Notwehrrecht steht in § 3 StGB.
    * @key p1/t1
    * @key p2/t1 -/
def Person.vomGesetzErmaechtigt (p : Person) (imDienst polizeilicherZwang : Bool) : Bool := imDienst && polizeilicherZwang && match p with
  | .polizist => true
  | .bedienstete z => z
  | .andere => false

/-! ## Womit (§§ 3, 9) -/

inductive Waffenart where
  /-- Gummiknüppel oder anderer Einsatzstock. -/
  | einsatzstock
  /-- Tränengas, Pfefferspray und andere Reizmittel. `nurKurzfristig`: Sie beeinträchtigen die Gesundheit nur kurzfristig. -/
  | reizmittel (nurKurzfristig : Wertung)
  | wasserwerfer
  /-- Schusswaffe. `verbotenNachStaatsvertrag`: von der Art, die der Staatsvertrag 1955 in Annex I Kategorie I Z 3 nennt. -/
  | schusswaffe (verbotenNachStaatsvertrag : Bool)
  /-- Elektroschockwaffe (Taser). -/
  | elektroschock
  /-- Etwas, das sicher unter keine der vier Arten fällt, etwa ein Messer oder ein Funkgerät. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 3: Ist das eine Dienstwaffe? `zugeteilt`: von der vorgesetzten Behörde oder Dienststelle für die Aufgaben zugeteilt.
    * @key p3/t1
    * @key p3/z1
    * @key p3/z2
    * @key p3/z3
    * @key p3/z4
    * @key p3/s1 -/
def Waffenart.istDienstwaffe (w : Waffenart) (zugeteilt : Bool) : Wertung := und (ofBool zugeteilt) (match w with
  | .einsatzstock | .wasserwerfer => ja
  | .reizmittel k => k
  | .schusswaffe verboten => ofBool (!verboten)
  | .elektroschock => offen
  | .anderes => nein)

/-- Was die §§ 3 und 9 zur Wahl des Mittels sagen. -/
inductive Mittelwahl where
  /-- Die §§ 3 und 9 stehen nicht entgegen. Erlaubt ist der Einsatz damit noch nicht, die §§ 2 und 4 bis 8 gelten genauso. -/
  | nichtGehindert
  /-- Eine geeignet scheinende Dienstwaffe ist da, also darf er nichts anderes nehmen. -/
  | gehindert
  /-- Weder Waffe noch Mittel mit gleicher Wirkung: Davon handelt § 9 nicht. -/
  | keineWaffenwirkung
  | offen
  deriving DecidableEq, Repr

/-- § 9: Darf der Polizist gerade dieses Mittel wählen? Eine Dienstwaffe ja. Eine andere Waffe oder ein Mittel, das wie eine Waffe wirkt (`wirktWieWaffe`), nur, wenn keine geeignet scheinende Dienstwaffe da ist.
    * @key p9/t1 -/
def mittelwahl (istDienstwaffe wirktWieWaffe geeigneteDienstwaffeVorhanden : Wertung) : Mittelwahl := match istDienstwaffe, wirktWieWaffe, geeigneteDienstwaffeVorhanden with
  | ja, _, _ => .nichtGehindert
  | nein, nein, _ => .keineWaffenwirkung
  | _, ja, nein => .nichtGehindert
  | nein, ja, ja => .gehindert
  | _, _, _ => .offen

/-! ## Warum und wie (§§ 2, 4, 5, 6) -/

/-- § 2: Der Grund für den Einsatz. -/
inductive Anlass where
  /-- Z 1: gerechte Notwehr nach § 3 StGB, auch um anderen zu helfen. -/
  | notwehr (gerecht : Wertung)
  /-- Z 2: Widerstand, der eine Amtshandlung vereiteln soll. -/
  | widerstand (sollVereiteln amtshandlungRechtmaessig : Wertung)
  /-- Z 3: eine Festnahme erzwingen. -/
  | festnahme (rechtmaessig : Wertung)
  /-- Z 4: das Entkommen eines Festgehaltenen verhindern. -/
  | entkommen (rechtmaessigFestgehalten : Wertung)
  /-- Z 5: Gefahr, die von einer Sache oder einem Tier droht. -/
  | gefahrDurchSache (droht : Wertung)
  /-- Keiner dieser Fälle. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 2 Z 1 bis 5: Reicht der Grund?
    * @key p2/z1
    * @key p2/z2
    * @key p2/z3
    * @key p2/z4
    * @key p2/z5 -/
def Anlass.traegt : Anlass → Wertung
  | .notwehr w | .festnahme w | .entkommen w | .gefahrDurchSache w => w
  | .widerstand w r => und w r
  | .andererGrund => nein

def Anlass.istNotwehr : Anlass → Bool
  | .notwehr _ => true
  | _ => false

/-- § 4: Was die milderen Mittel (Aufforderung, Drohung, Verfolgung, Körperkraft, Handfesseln, Sperren) erwarten lassen. -/
structure MildereMittel where
  scheinenUngeeignet : Wertung
  warenWirkungslos : Wertung
  deriving DecidableEq, Repr

/-- § 4: Ist der Weg zur Waffe frei? Eines von beiden genügt.
    * @key p4/t1 -/
def MildereMittel.reichenNicht (m : MildereMittel) : Wertung := oder m.scheinenUngeeignet m.warenWirkungslos

/-- Gegen wen oder was sich die Waffe richtet. -/
inductive Ziel where
  | sache
  /-- `nurUnfaehigMachen`: Zweck ist nur, den Menschen angriffs-, widerstands- oder fluchtunfähig zu machen. `sachwirkungReicht`: Der Zweck ist durch Wirkung auf Sachen zu erreichen. -/
  | mensch (nurUnfaehigMachen sachwirkungReicht : Wertung)
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Satz 1 und Abs 2 Satz 2: Passt der Zweck?
    * @key p6/abs1/satz1
    * @key p6/abs2/satz2 -/
def Ziel.zweckErlaubt : Ziel → Wertung
  | .sache => ja
  | .mensch nurUnfaehig sachwirkung => und nurUnfaehig (nicht sachwirkung)

/-- Ein Waffeneinsatz durch jemanden, den § 2 ermächtigt, mit einem erlaubten Mittel. -/
structure Einsatz where
  anlass : Anlass
  mildere : MildereMittel
  /-- § 5: Es ist die am wenigsten gefährliche der verfügbaren Waffen, die noch geeignet scheinen. -/
  schwaechsteGeeigneteWaffe : Wertung
  ziel : Ziel
  /-- § 6 Abs 1 Satz 2: Der zu erwartende Schaden steht offensichtlich außer Verhältnis zum Erfolg. -/
  schadenOffensichtlichZuGross : Wertung
  /-- § 6 Abs 2 Satz 1: möglichst schonend für Menschen und Sachen. -/
  schonend : Wertung
  deriving DecidableEq, Repr

/-- Wie die Waffe gegen einen Menschen eingesetzt wird, ohne den Grund. Die Felder entsprechen denen von `Einsatz`. -/
structure Vorgehen where
  mildere : MildereMittel
  schwaechsteGeeigneteWaffe : Wertung
  /-- § 6 Abs 1 Satz 1: Zweck ist nur, angriffs-, widerstands- oder fluchtunfähig zu machen. -/
  nurUnfaehigMachen : Wertung
  /-- § 6 Abs 2 Satz 2: Der Zweck ist durch Wirkung auf Sachen zu erreichen. -/
  sachwirkungReicht : Wertung
  schadenOffensichtlichZuGross : Wertung
  schonend : Wertung
  deriving DecidableEq, Repr

/-- Dieses Vorgehen aus einem bestimmten Grund. Das Ziel ist immer ein Mensch. -/
def Vorgehen.alsEinsatz (v : Vorgehen) (a : Anlass) : Einsatz := ⟨a, v.mildere, v.schwaechsteGeeigneteWaffe, .mensch v.nurUnfaehigMachen v.sachwirkungReicht, v.schadenOffensichtlichZuGross, v.schonend⟩

/-- § 6 Abs 1 Satz 2: Bleibt der Schaden im Verhältnis? Bei Notwehr prüft das schon § 3 StGB.
    * @key p6/abs1/satz2 -/
def Einsatz.verhaeltnisGewahrt (e : Einsatz) : Wertung := if e.anlass.istNotwehr then ja else nicht e.schadenOffensichtlichZuGross

/-- §§ 2, 4, 5, 6: Ist der Einsatz nach den allgemeinen Regeln erlaubt? Bei Lebensgefahr für einen Menschen müssen zusätzlich die §§ 7 und 8 erfüllt sein.
    * @key p5/t1
    * @key p6/abs2/satz1 -/
def Einsatz.erlaubt (e : Einsatz) : Wertung :=
  und e.anlass.traegt (und e.mildere.reichenNicht (und e.schwaechsteGeeigneteWaffe (und e.ziel.zweckErlaubt (und e.verhaeltnisGewahrt e.schonend))))

/-- Beispiel: Ein Mann schlägt auf eine Frau ein und hört trotz Aufforderung nicht auf. Ein Polizist setzt den Einsatzstock gegen seinen Arm ein. -/
def beispielEinsatz : Einsatz := ⟨.notwehr ja, ⟨nein, ja⟩, ja, .mensch ja nein, nein, ja⟩

/-- Dasselbe Vorgehen ohne den Grund. -/
def beispielVorgehen : Vorgehen := ⟨⟨nein, ja⟩, ja, ja, nein, nein, ja⟩

/-- Das Gesetz ermächtigt Polizisten im Dienst, andere Bedienstete nur mit eigener Ermächtigung zum Zwang, Private gar nicht. -/
theorem waffgg_geltung :
    Person.polizist.vomGesetzErmaechtigt true true = true ∧ Person.polizist.vomGesetzErmaechtigt false true = false ∧ Person.polizist.vomGesetzErmaechtigt true false = false ∧
    (Person.bedienstete true).vomGesetzErmaechtigt true true = true ∧ (Person.bedienstete false).vomGesetzErmaechtigt true true = false ∧ Person.andere.vomGesetzErmaechtigt true true = false := by
  decide

/-- Befund: Einsatzstock, Reizmittel mit kurzer Wirkung, Wasserwerfer und Schusswaffen sind Dienstwaffen, wenn sie zugeteilt sind. Bei Elektroschockwaffen ist es `offen`. -/
theorem waffgg_dienstwaffe :
    Waffenart.einsatzstock.istDienstwaffe true = ja ∧ Waffenart.einsatzstock.istDienstwaffe false = nein ∧ Waffenart.wasserwerfer.istDienstwaffe true = ja ∧ (Waffenart.reizmittel ja).istDienstwaffe true = ja ∧
    (Waffenart.reizmittel nein).istDienstwaffe true = nein ∧ (Waffenart.schusswaffe false).istDienstwaffe true = ja ∧ (Waffenart.schusswaffe true).istDienstwaffe true = nein ∧
    Waffenart.elektroschock.istDienstwaffe true = offen ∧ Waffenart.elektroschock.istDienstwaffe false = nein ∧ Waffenart.anderes.istDienstwaffe true = nein := by
  decide

/-- Hat der Polizist keine geeignete Dienstwaffe zur Hand, darf er zu etwas anderem greifen, etwa zur Waffe des Angreifers. Ob er sie einsetzen darf, sagen erst die übrigen Regeln. -/
theorem waffgg_ersatzwaffe :
    mittelwahl nein ja nein = .nichtGehindert ∧ mittelwahl nein ja ja = .gehindert ∧ mittelwahl ja ja ja = .nichtGehindert ∧ mittelwahl nein nein nein = .keineWaffenwirkung ∧
    mittelwahl offen ja ja = .offen ∧ mittelwahl offen ja nein = .nichtGehindert ∧ mittelwahl nein offen nein = .offen ∧ mittelwahl nein ja offen = .offen := by
  decide

/-- Jede Angabe des Vorgehens kommt an der richtigen Stelle der allgemeinen Regeln an. -/
theorem waffgg_vorgehen :
    beispielVorgehen.alsEinsatz (.notwehr ja) = beispielEinsatz ∧ (∀ a, (beispielVorgehen.alsEinsatz a).anlass = a) ∧
    { beispielVorgehen with nurUnfaehigMachen := nein }.alsEinsatz (.festnahme ja) = { beispielEinsatz with anlass := .festnahme ja, ziel := .mensch nein nein } ∧
    { beispielVorgehen with sachwirkungReicht := ja }.alsEinsatz (.festnahme ja) = { beispielEinsatz with anlass := .festnahme ja, ziel := .mensch ja ja } ∧
    { beispielVorgehen with schadenOffensichtlichZuGross := ja, schwaechsteGeeigneteWaffe := offen, schonend := nein }.alsEinsatz (.festnahme ja) =
      { beispielEinsatz with anlass := .festnahme ja, schadenOffensichtlichZuGross := ja, schwaechsteGeeigneteWaffe := offen, schonend := nein } := by
  refine ⟨by decide, fun _ => rfl, by decide, by decide, by decide⟩

/-- Befund: Ohne einen der fünf Gründe ist jeder Einsatz verboten. Bei Widerstand und Festnahme muss die Polizei selbst rechtmäßig handeln. -/
theorem waffgg_einsatz_grund :
    beispielEinsatz.erlaubt = ja ∧ { beispielEinsatz with anlass := .andererGrund }.erlaubt = nein ∧ { beispielEinsatz with anlass := .notwehr nein }.erlaubt = nein ∧
    { beispielEinsatz with anlass := .widerstand ja ja }.erlaubt = ja ∧ { beispielEinsatz with anlass := .widerstand ja nein }.erlaubt = nein ∧ { beispielEinsatz with anlass := .widerstand nein ja }.erlaubt = nein ∧
    { beispielEinsatz with anlass := .festnahme ja }.erlaubt = ja ∧ { beispielEinsatz with anlass := .festnahme nein }.erlaubt = nein ∧ { beispielEinsatz with anlass := .entkommen ja }.erlaubt = ja ∧
    { beispielEinsatz with anlass := .entkommen nein }.erlaubt = nein ∧ { beispielEinsatz with anlass := .gefahrDurchSache ja, ziel := .sache }.erlaubt = ja ∧ { beispielEinsatz with anlass := .gefahrDurchSache nein, ziel := .sache }.erlaubt = nein := by
  decide

/-- Befund: Reicht ein milderes Mittel, eine schwächere Waffe oder die Wirkung auf eine Sache, ist der Einsatz verboten. Ein offensichtlich zu großer Schaden verbietet ihn außer bei Notwehr. Strafen oder einschüchtern ist kein erlaubter Zweck. -/
theorem waffgg_einsatz_mass :
    { beispielEinsatz with mildere := ⟨nein, nein⟩ }.erlaubt = nein ∧ { beispielEinsatz with mildere := ⟨ja, nein⟩ }.erlaubt = ja ∧ { beispielEinsatz with mildere := ⟨offen, nein⟩ }.erlaubt = offen ∧
    { beispielEinsatz with schwaechsteGeeigneteWaffe := nein }.erlaubt = nein ∧ { beispielEinsatz with ziel := .mensch ja ja }.erlaubt = nein ∧ { beispielEinsatz with ziel := .mensch nein nein }.erlaubt = nein ∧
    { beispielEinsatz with schonend := nein }.erlaubt = nein ∧ { beispielEinsatz with schadenOffensichtlichZuGross := ja }.erlaubt = ja ∧
    { beispielEinsatz with anlass := .festnahme ja, schadenOffensichtlichZuGross := ja }.erlaubt = nein ∧ { beispielEinsatz with anlass := .festnahme ja, schadenOffensichtlichZuGross := offen }.erlaubt = offen := by
  decide

end AustrianLawLean.WaffGG.Waffengebrauch
