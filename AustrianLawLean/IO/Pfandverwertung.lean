import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.IO.Verwertungsgeschaefte
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Verwertung über das Gericht, Freigabe und Verkauf von Pfandsachen (§§ 119, 120, 120a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 119 (`NOR40236962`), § 120 (`NOR40236963`), § 120a (`NOR40118496`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 90 in `IO.Glaeubigerausschuss` (`ausschussOderGericht`), die Verteilung des Pfanderlöses (§§ 48, 49) in `IO.AussonderungSondermasse`, die Genehmigung des freihändigen Verkaufs (§ 117) in `IO.Verwertungsgeschaefte`.

* **§ 119 Abs 1:** Sachen der Masse sind „nur dann gerichtlich zu veräußern, wenn dies auf Antrag des Insolvenzverwalters vom Insolvenzgericht beschlossen wird“.
* **§ 119 Abs 5:** Der Gläubigerausschuss kann mit Genehmigung des Gerichts Forderungen, „deren Eintreibung keinen ausreichenden Erfolg verspricht“, und „Sachen unbedeutenden Wertes“ dem Schuldner „zur freien Verfügung“ überlassen.
* **§ 120 Abs 1:** Der Verwalter kann Pfandsachen „jederzeit durch Bezahlung der Pfandschuld einlösen“.
* **§ 120 Abs 2:** Freihändig verkauft werden kann eine Pfandsache nur, wenn er den Pfandgläubiger verständigt hat und dieser „nicht innerhalb vierzehn Tagen wirksam Widerspruch erhoben hat“. Wirksam ist der Widerspruch, wenn der Gläubiger glaubhaft macht, dass die gerichtliche Veräußerung „für ihn erheblich vorteilhafter wäre“.
* **§ 120 Abs 3 und 4:** Hat der Pfandgläubiger die Sache bei sich und ist seine Forderung fällig, kann ihm das Gericht „eine angemessene Frist“ zur Verwertung setzen und danach die Herausgabe anordnen.
* **§ 120a:** Will der Verwalter freihändig verkaufen, wird eine laufende Exekution aufgeschoben, höchstens einmal und auf Antrag des Pfandgläubigers nicht länger als „90 Tagen ab Einlangen“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 119 5/92, § 120 6/36, § 120a 0/2; VwGH und VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 2114/96g, 8 Ob 60/13a, 8 Ob 36/15z, 3 Ob 171/03y, 8 Ob 131/12s, 8 Ob 75/26a, 17 Ob 2/26g, LG für ZRS Graz 4 R 360/06z.

* **OGH 8 Ob 2114/96g** (zur KO, 1996): Der Pfandgläubiger, der widerspricht, muss behaupten und bescheinigen, dass die gerichtliche Veräußerung für ihn günstiger ist (so auch 8 Ob 131/12s). **RS0106142** (zuletzt 2012) nennt die Absicht des Gesetzgebers: Wer auch bei einer gerichtlichen Veräußerung nichts bekäme, soll einen günstigeren freien Verkauf nicht verhindern können.
* **OGH RS0065307** (zur KO, zuletzt 1998): Bestrittene Pfandrechte stehen, »solange sie nicht rechtskräftig festgestellt sind«, dem freihändigen Verkauf nicht entgegen.
* **OGH 8 Ob 45/07m, RS0122108** (zur KO, 2007): Gegen die Genehmigung des Kaufvertrags hat der Pfandgläubiger kein Rechtsmittel.
* **OGH 8 Ob 131/12s, RS0128526** (2012): Anordnungen nach § 120 Abs 3 »können nur vom Insolvenzgericht getroffen werden«; klagen kann der Verwalter nicht. Ist die Forderung nicht fällig, bleibt ihm nur die Einlösung nach Abs 1. Die Herausgabe lässt das Pfandrecht bestehen.
* **OGH 3 Ob 171/03y, RS0118936** (zur KO, zuletzt 2008): Will der Verwalter in eine laufende Exekution eintreten, stellt er den Antrag beim Insolvenzgericht. Genehmigt dieses nicht, gibt es keinen Eintritt (RS0119163).
* **OGH 8 Ob 60/13a, RS0128987** (zuletzt 2019): Der Verwalter kann die Freigabe auch dann bekämpfen, wenn er sie selbst beantragt hat; »Voraussetzung ist nur seine materielle Beschwer«.
* **OGH 8 Ob 75/26a, RS0102114** (2026): Ein einzelner Insolvenzgläubiger kann die Freigabe »nur anregen«, auch wenn es keinen Ausschuss gibt. Rechte haben nur der Verwalter, der Schuldner und die einzelnen Mitglieder des Ausschusses.
* **OGH 8 Ob 36/15z, RS0130117** (2015): Einzelne Insolvenzgläubiger können sie auch dann nicht bekämpfen, wenn der Schuldner sich selbst verwaltet. **RS0065271** (zuletzt 2019): Auch der Vermieter kann es nicht, wenn Mietrechte freigegeben werden.
* **OGH 17 Ob 2/26g** (2026): Den Erlös des freihändigen Verkaufs verteilt das Insolvenzgericht nach den Regeln der Exekutionsordnung. Als Tag des Zuschlags gilt der Tag, an dem es den Vertrag genehmigt (RS0115420).
* **LG für ZRS Graz 4 R 360/06z, RGZ0000021** (zur KO, 2006): Nach 90 Tagen ist »keine neuerliche Interessenabwägung anzustellen«.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP zu § 119: Freiwillige Veräußerungen erzielen ‚in aller Regel einen höheren Erlös‘; die gerichtliche soll die Ausnahme sein, etwa wenn der freie Verkauf schon erfolglos versucht wurde.

## Befunde

* **Der Pfandgläubiger kann den freien Verkauf nur mit Belegen aufhalten** (`io_pfand_freihandverkauf`): Ein bloßes Nein reicht nicht.
* **Die Exekution ruht höchstens 90 Tage** (`io_exekution_aufgeschoben`), danach genügt sein Antrag.
* **Wertloses kann der Schuldner zurückbekommen** (`io_freigabe`), aber nur, wenn Ausschuss und Gericht zustimmen. Einen Anspruch darauf gibt § 119 Abs 5 nicht.

## Auslegung

* **14 Tage** (§ 120 Abs 2): gerechnet ab der Verständigung, mit der Verschiebung nach § 126 Abs 2 ZPO (§ 252 IO, `ZPO.Bevollmaechtigte34.tagesfristEnde`), weil bis zum Ende etwas eingebracht werden muss. Verkauft werden darf erst nach ihrem Ablauf.
* **90 Tage** (§ 120a Abs 2): „nach Ablauf“ heißt ab dem 91. Tag. Verschoben wird das Ende nicht, weil bis dahin nichts eingebracht werden muss.
* **Teilfreigabe:** Bei der Freigabe rechnet das Modell mit einer einzelnen Sache oder Forderung.

## Zeitlicher Bereich

* §§ 119, 120 und 120a galten der Sache nach schon in der KO; für Verfahren ab 1. Juli 2010 gilt die IO (§ 273 Abs 1, `NOR40118062`). § 119 Abs 2 verweist seit 1. Juli 2021 auf die neu nummerierte Exekutionsordnung. Die Funktionen kennen diese Stichtage nicht.

**Frühjahr 2020:** Die 14 Tage für den Widerspruch rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Die Sperre nach § 11 Abs 2 und 3 (`IO.Absonderung`): Gefährdet die Verwertung des Pfandes die Fortführung des Unternehmens, kann der Pfandgläubiger bis zu sechs Monate warten müssen. § 120a ist also nicht der einzige Aufschub.
* Die einzelnen Abweichungen von der Exekutionsordnung (§ 119 Abs 2) und die Verlängerung des Pfandrechts nach § 256 Abs 2 EO (§ 120a Abs 1 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 119, 120, 120a IO (gerichtliche Veräußerung, Freigabe an den Schuldner, freihändiger Verkauf von Pfandsachen, Widerspruch, Frist für den Pfandgläubiger, Aufschiebung der Exekution), OGH 8 Ob 2114/96g, 8 Ob 131/12s, 8 Ob 60/13a, 8 Ob 36/15z | `io_gerichtliche_veraeusserung`, `io_freigabe`, `io_freigabe_rekurs`, `io_pfand_freihandverkauf`, `io_pfand_beim_glaeubiger`, `io_exekution_aufschieben`, `io_exekution_aufgeschoben`

namespace AustrianLawLean.IO.Pfandverwertung

open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Verkauf über das Gericht (§ 119 Abs 1, 3, 4) -/

/-- § 119 Abs 1 und 4: Darf gerichtlich veräußert werden, oder darf der Verwalter in eine laufende Exekution eintreten? Beides braucht seinen Antrag und den Beschluss des Insolvenzgerichts (RS0118936).
    * @key p119/abs1
    * @key p119/abs4
    * @nicht-modelliert p119/abs2/satz1: Verweis auf die Exekutionsordnung.
    * @nicht-modelliert p119/abs2/z1: Stellung des Verwalters in der Exekution.
    * @nicht-modelliert p119/abs2/z2: Einzelheiten der Exekutionsordnung.
    * @nicht-modelliert p119/abs2/z3: Einzelheiten der Exekutionsordnung.
    * @nicht-modelliert p119/abs2/z4: Der Kostenersatz steht in `IO.Entlohnung`. -/
def gerichtlicheVeraeusserung (antragVerwalter beschluss : Bool) : Ausgang := if antragVerwalter && beschluss then .besteht else .ausgeschlossen

/-- Welches Gericht den Erlös unter die Pfandgläubiger verteilt. -/
inductive Verteilungsgericht where
  /-- Das Exekutionsgericht. -/
  | exekutionsgericht
  /-- Das Insolvenzgericht. -/
  | insolvenzgericht
  deriving DecidableEq, Repr

/-- § 119 Abs 3; für den freihändigen Verkauf 17 Ob 2/26g.
    * @key p119/abs3 -/
def verteiltErloes (gerichtlichVeraeussert : Bool) : Verteilungsgericht := if gerichtlichVeraeussert then .exekutionsgericht else .insolvenzgericht

/-- Ohne Antrag des Verwalters keine Versteigerung durch die Masse. -/
theorem io_gerichtliche_veraeusserung :
    gerichtlicheVeraeusserung true true = .besteht ∧ gerichtlicheVeraeusserung true false = .ausgeschlossen ∧ gerichtlicheVeraeusserung false true = .ausgeschlossen ∧ verteiltErloes true = .exekutionsgericht ∧ verteiltErloes false = .insolvenzgericht := by
  decide

/-! ## Freigabe an den Schuldner (§ 119 Abs 5) -/

/-- Was freigegeben werden soll. -/
inductive Gegenstand where
  /-- Eine Forderung. `ohneErfolg`: Sie einzutreiben verspricht keinen ausreichenden Erfolg. -/
  | forderung (ohneErfolg : Wertung)
  /-- Eine Sache. `unbedeutend`: Ihr Wert ist unbedeutend. -/
  | sache (unbedeutend : Wertung)
  deriving DecidableEq, Repr

/-- § 119 Abs 5: Dürfen Ausschuss und Gericht freigeben? Ohne Ausschuss genügt das Gericht (§ 90).
    * @key p119/abs5 -/
def freigeben (g : Gegenstand) (ausschuss : Option Bool) (gericht : Bool) : Ausgang :=
  let wertlos := match g with
    | .forderung w | .sache w => w
  befugnis (wertlos.und (Wertung.ofBool (gericht && ausschussOderGericht ausschuss gericht)))

/-- Eine alte Couch: ja. Eine werthaltige Forderung: nein, auch wenn alle zustimmen. -/
theorem io_freigabe :
    freigeben (.sache .ja) (some true) true = .besteht ∧ freigeben (.sache .ja) none true = .besteht ∧ freigeben (.sache .ja) (some false) true = .ausgeschlossen ∧ freigeben (.sache .ja) (some true) false = .ausgeschlossen ∧ freigeben (.sache .ja) none false = .ausgeschlossen ∧ freigeben (.forderung .nein) (some true) true = .ausgeschlossen ∧ freigeben (.forderung .ja) none true = .besteht ∧ freigeben (.sache .offen) none true = .offen := by
  decide

/-- Wer die Freigabe bekämpfen will. -/
inductive Rekurswerber where
  /-- Der Verwalter. `beschwert`: Die Freigabe belastet ihn oder die Masse. -/
  | verwalter (beschwert : Wertung)
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Mitglied des Gläubigerausschusses. -/
  | ausschussmitglied
  /-- Ein einzelner Insolvenzgläubiger, auch bei Eigenverwaltung und auch ohne Ausschuss. -/
  | glaeubiger
  /-- Der Vermieter, wenn Mietrechte freigegeben werden. -/
  | vermieter
  deriving DecidableEq, Repr

/-- RS0128987, RS0130117, RS0065271, 8 Ob 75/26a: Steht ihm der Rekurs gegen die Freigabe offen? -/
def rekursGegenFreigabe : Rekurswerber → Ausgang
  | .verwalter b => befugnis b
  | .schuldner | .ausschussmitglied => .besteht
  | .glaeubiger | .vermieter => .ausgeschlossen

/-- Der Verwalter ja, einzelne Gläubiger und Vermieter nein. -/
theorem io_freigabe_rekurs : rekursGegenFreigabe (.verwalter .ja) = .besteht ∧ rekursGegenFreigabe (.verwalter .nein) = .ausgeschlossen ∧ rekursGegenFreigabe .schuldner = .besteht ∧ rekursGegenFreigabe .ausschussmitglied = .besteht ∧ rekursGegenFreigabe .glaeubiger = .ausgeschlossen ∧ rekursGegenFreigabe .vermieter = .ausgeschlossen := by
  decide

/-! ## Freihändiger Verkauf einer Pfandsache (§ 120 Abs 1 und 2) -/

/-- Wie der Verwalter ohne Verkauf an die Pfandsache kommt: Er zahlt die Pfandschuld. -/
inductive Einloesung where
  /-- Die Sache wird frei. -/
  | pfandfrei
  /-- Die Sache wird frei, oder er tritt in das Pfandrecht ein. -/
  | pfandfreiOderEintritt
  deriving DecidableEq, Repr

/-- § 120 Abs 1: Was die Zahlung der Pfandschuld bringt.
    * @key p120/abs1/satz1
    * @nicht-modelliert p120/abs1/satz2: Gilt sinngemäß für andere Absonderungsrechte. -/
def einloesung (unbeweglich : Bool) : Einloesung := if unbeweglich then .pfandfreiOderEintritt else .pfandfrei

/-- Der Weg zum freihändigen Verkauf. -/
structure Freihandverkauf where
  /-- Tag, an dem der Verwalter den Pfandgläubiger verständigt hat. -/
  verstaendigt : Option Datum
  /-- Tag des Widerspruchs und ob der Gläubiger glaubhaft macht, dass die gerichtliche Veräußerung für ihn erheblich vorteilhafter wäre. -/
  widerspruch : Option (Datum × Wertung)
  /-- Die Sache hat einen Markt- oder Börsenpreis und wird zum laufenden Preis verkauft. -/
  zumMarktpreis : Bool
  /-- Der Fall ist dringend, etwa weil die Sache verdirbt. -/
  dringend : Wertung
  /-- Das Insolvenzgericht hat den dringenden Verkauf genehmigt. -/
  genehmigt : Bool
  deriving DecidableEq, Repr

/-- § 120 Abs 2: Darf am Tag `verkauf` freihändig verkauft werden?
    * @key p120/abs2/satz1
    * @key p120/abs2/satz2
    * @key p120/abs2/satz4
    * @key p120/abs2/satz5
    * @nicht-modelliert p120/abs2/satz3: Zuständigkeit für den Widerspruch.
    * @nicht-modelliert p120/abs2/satz6: Kein Rechtsmittel gegen diese Beschlüsse. -/
def freihandErlaubt (f : Freihandverkauf) (verkauf : Datum) : Ausgang :=
  let nachWiderspruchsfrist : Wertung := match f.verstaendigt with
    | none => .nein
    | some v =>
      let letzter := tagesfristEnde (argKalender .offen) v.toTag 14
      if verkauf.toTag ≤ letzter then .nein else match f.widerspruch with
        | none => .ja
        | some (w, vorteilhafter) => if w.toTag ≤ letzter then vorteilhafter.nicht else .ja
  befugnis ((Wertung.ofBool f.zumMarktpreis).oder ((f.dringend.und (Wertung.ofBool f.genehmigt)).oder nachWiderspruchsfrist))

/-- Verständigt am 1. Juni 2027: Widerspruch bis 15. Juni, Verkauf ab 16. Juni. Verständigt am 5. Juni: Das Ende fällt auf Samstag, 19. Juni, daher Widerspruch bis Montag, 21. Juni. -/
theorem io_pfand_freihandverkauf :
    let f : Freihandverkauf := ⟨some ⟨2027, 6, 1⟩, none, false, .nein, false⟩
    freihandErlaubt f ⟨2027, 6, 15⟩ = .ausgeschlossen ∧ freihandErlaubt f ⟨2027, 6, 16⟩ = .besteht ∧ freihandErlaubt { f with verstaendigt := none } ⟨2027, 6, 16⟩ = .ausgeschlossen ∧
    freihandErlaubt { f with verstaendigt := some ⟨2027, 6, 5⟩, widerspruch := some (⟨2027, 6, 21⟩, .ja) } ⟨2027, 7, 1⟩ = .ausgeschlossen ∧
    freihandErlaubt { f with widerspruch := some (⟨2027, 6, 15⟩, .ja) } ⟨2027, 7, 1⟩ = .ausgeschlossen ∧ freihandErlaubt { f with widerspruch := some (⟨2027, 6, 16⟩, .ja) } ⟨2027, 7, 1⟩ = .besteht ∧ freihandErlaubt { f with widerspruch := some (⟨2027, 6, 10⟩, .nein) } ⟨2027, 7, 1⟩ = .besteht ∧ freihandErlaubt { f with widerspruch := some (⟨2027, 6, 10⟩, .offen) } ⟨2027, 7, 1⟩ = .offen ∧
    freihandErlaubt { f with verstaendigt := none, zumMarktpreis := true } ⟨2027, 6, 2⟩ = .besteht ∧ freihandErlaubt { f with dringend := .ja, genehmigt := true } ⟨2027, 6, 2⟩ = .besteht ∧ freihandErlaubt { f with dringend := .ja } ⟨2027, 6, 2⟩ = .ausgeschlossen ∧ freihandErlaubt { f with genehmigt := true } ⟨2027, 6, 2⟩ = .ausgeschlossen ∧
    einloesung true = .pfandfreiOderEintritt ∧ einloesung false = .pfandfrei := by
  decide +kernel

/-! ## Die Sache ist beim Pfandgläubiger (§ 120 Abs 3 und 4) -/

/-- Ein Pfandgläubiger, der die Sache bei sich hat. -/
structure Besitzer where
  /-- Seine Forderung ist fällig. -/
  faellig : Bool
  /-- Er ist eine Anstalt, die sich nach ihrer gesetzlich festgestellten oder staatlich genehmigten Satzung selbst aus dem Pfand befriedigen darf. -/
  anstalt : Bool
  deriving DecidableEq, Repr

/-- § 120 Abs 3 Satz 1 und Abs 4: Kann ihm das Insolvenzgericht eine Frist zur Verwertung setzen? `antrag`: Der Verwalter beantragt es. `angehoert`: Der Gläubiger wurde gehört. Eine Anstalt muss nur Auskunft geben.
    * @key p120/abs3/satz1
    * @key p120/abs4 -/
def fristSetzen (b : Besitzer) (antrag angehoert : Bool) : Ausgang := if b.faellig && !b.anstalt && antrag && angehoert then .besteht else .ausgeschlossen

/-- § 120 Abs 3 Satz 2: Kann das Gericht die Herausgabe anordnen? `fristEnde`: letzter Tag der gesetzten Frist. `verwertet`: Er hat die Sache bis dahin verwertet.
    * @key p120/abs3/satz2
    * @nicht-modelliert p120/abs3/satz3: Kein Rechtsmittel gegen diesen Beschluss. -/
def herausgabe (fristEnde : Option Datum) (verwertet : Bool) (tag : Datum) : Ausgang := if fristEnde.any (fun e => Datum.lt e tag) && !verwertet then .besteht else .ausgeschlossen

/-- Zuerst die Frist, dann die Herausgabe. -/
theorem io_pfand_beim_glaeubiger :
    fristSetzen ⟨true, false⟩ true true = .besteht ∧ fristSetzen ⟨false, false⟩ true true = .ausgeschlossen ∧ fristSetzen ⟨true, true⟩ true true = .ausgeschlossen ∧ fristSetzen ⟨true, false⟩ false true = .ausgeschlossen ∧ fristSetzen ⟨true, false⟩ true false = .ausgeschlossen ∧
    herausgabe none false ⟨2027, 9, 1⟩ = .ausgeschlossen ∧ herausgabe (some ⟨2027, 8, 31⟩) false ⟨2027, 8, 31⟩ = .ausgeschlossen ∧ herausgabe (some ⟨2027, 8, 31⟩) false ⟨2027, 9, 1⟩ = .besteht ∧ herausgabe (some ⟨2027, 8, 31⟩) true ⟨2027, 9, 1⟩ = .ausgeschlossen := by
  decide

/-! ## Laufende Exekution des Pfandgläubigers (§ 120a) -/

/-- § 120a Abs 1: Muss das Exekutionsgericht aufschieben? `verlangt`: Der Verwalter beantragt es oder das Insolvenzgericht ersucht darum. `schonEinmal`: In dieser Exekution gab es schon einen solchen Antrag. `andereVerwertung`: Ein freihändiger Verkauf ist geplant. `unerlaesslich`: Der Gläubiger braucht die Fortsetzung, um schwere wirtschaftliche Nachteile abzuwenden.
    * @key p120a/abs1/satz1
    * @key p120a/abs1/satz2
    * @nicht-modelliert p120a/abs1/satz3: Verlängerung einer Frist der Exekutionsordnung. -/
def aufschieben (verlangt schonEinmal andereVerwertung : Bool) (unerlaesslich : Wertung) : Ausgang := if schonEinmal then .ausgeschlossen else befugnis ((Wertung.ofBool (verlangt && andereVerwertung)).und unerlaesslich.nicht)

/-- Nur ein Versuch je Exekution. -/
theorem io_exekution_aufschieben :
    aufschieben true false true .nein = .besteht ∧ aufschieben true true true .nein = .ausgeschlossen ∧ aufschieben true false true .ja = .ausgeschlossen ∧ aufschieben true false false .nein = .ausgeschlossen ∧ aufschieben false false true .nein = .ausgeschlossen ∧ aufschieben true false true .offen = .offen := by
  decide

/-- Wie es mit der aufgeschobenen Exekution weitergeht. -/
inductive Fortgang where
  /-- Sie wird eingestellt. -/
  | eingestellt
  /-- Sie wird fortgesetzt. -/
  | fortgesetzt
  /-- Sie bleibt aufgeschoben. -/
  | aufgeschoben
  deriving DecidableEq, Repr

/-- § 120a Abs 2: `ersuchenNachVerkauf`: Die Sache ist verkauft und das Insolvenzgericht ersucht um die Einstellung. `antragGlaeubiger`: Der Pfandgläubiger beantragt die Fortsetzung. `widerspruchWirksam`: Das Insolvenzgericht hat seinen Widerspruch als wirksam erkannt. `einlangen`: Tag, an dem der Antrag auf Aufschiebung beim Exekutionsgericht eingelangt ist.
    * @key p120a/abs2 -/
def fortgang (ersuchenNachVerkauf antragGlaeubiger widerspruchWirksam : Bool) (einlangen tag : Datum) : Fortgang :=
  if ersuchenNachVerkauf then .eingestellt else if antragGlaeubiger && (widerspruchWirksam || Datum.lt (einlangen.plusTage 90) tag) then .fortgesetzt else .aufgeschoben

/-- Eingelangt am 1. Juni 2027: 90 Tage bis 30. August, Fortsetzung ab 31. August. -/
theorem io_exekution_aufgeschoben :
    let e : Datum := ⟨2027, 6, 1⟩
    fortgang false true false e ⟨2027, 8, 30⟩ = .aufgeschoben ∧ fortgang false true false e ⟨2027, 8, 31⟩ = .fortgesetzt ∧ fortgang false false false e ⟨2027, 12, 1⟩ = .aufgeschoben ∧ fortgang false true true e ⟨2027, 6, 20⟩ = .fortgesetzt ∧ fortgang true true true e ⟨2027, 12, 1⟩ = .eingestellt := by
  decide +kernel

end AustrianLawLean.IO.Pfandverwertung
