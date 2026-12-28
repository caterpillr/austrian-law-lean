import AustrianLawLean.Flurverfassung.Plan
import AustrianLawLean.KtnFLG.Plan

/-!
# Burgenländisches Flurverfassungs-Landesgesetz: Nachbewertung, Zusammenlegungsplan, Ausgleich, Abschluss und Plan der Parteien

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz (Burgenland; Gesetzesnummer 10000082), Gesamtfassung abgerufen am 26. Dezember 2026,
CC BY 4.0.
Fassung: § 23 (`LBG40003785`), § 25 (`LBG12001425`), § 27 (`LBG12001426`), § 30 (`LBG40015843`), § 31 (`LBG12001431`),
§ 27a (`LBG12001427`).

Wortlaut (Auszug):

* § 23 Abs 1 Satz 3: „Soweit sie vor der Übernahme der Grundabfindungen eintreten, sind sie dem Wert der Abfindungen
  einzurechnen, ansonsten gesondert in Geld auszugleichen.“
* § 23 Abs 1 Satz 4: „Geldausgleiche bei Bodenwertsteigerungen fließen der Zusammenlegungsgemeinschaft zu, für Geldausgleiche
  bei Bodenwertminderungen hat die Zusammenlegungsgemeinschaft aufzukommen.“
* § 23 Abs 2: „Eine unvermeidbare, besonders ungünstige Form eines Abfindungsgrundstückes ist durch einen Wertabschlag zu
  berücksichtigen, sofern der Eigentümer im alten Besitzstande keine derart ungünstige Grundstücksform hatte.“
* § 27a Abs 1 Satz 1: „Die Zusammenlegungsgemeinschaft hat dem Übernehmer einer Grundabfindung die Nachteile auszugleichen,
  die dieser dadurch erleidet, daß die ordnungsgemäße Bewirtschaftung der Grundabfindung oder einzelner Teile derselben noch
  nicht oder vorerst nur erheblich erschwert möglich ist.“
* § 30 Abs 3: „Nach Vollzug des rechtskräftigen Zusammenlegungsplanes einschließlich der Richtigstellung oder Neuanlegung des
  Grundbuches und des Katasters ist das Zusammenlegungsverfahren mit Verordnung abzuschließen.“
* § 31 Abs 4: „Entspricht der vorgelegte Zusammenlegungsplan nicht den Bestimmungen des Abs. 3 oder ist er nicht geeignet, die
  Ziele des § 1 zu erreichen, hat die Agrarbehörde den Plan abzuweisen und den Antragstellern die Vorlage eines verbesserten
  Planes anheimzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Stammfassung in Kraft seit 22. Oktober 1970. §§ 25, 27 und 31 haben nach RIS eine Fassung; § 30 gilt in der heutigen Fassung seit
1. Jänner 2014 (LGBl. Nr. 79/2013, Entfall des Abs 2, Abs 3 gleich). § 23 hat vier Fassungen:

* 22. Oktober 1970 bis 7. September 1979 (`LBG12006088`): Abs 1 ohne den Satz über die Richtung der Geldausgleiche, Abs 2 über den
  Wertabschlag vorhanden.
* 8. September 1979 bis 26. September 2003 (`LBG40009649`, `LBG40009650`): Die im RIS gezeigten Texte enthalten nur Abs 1. Ob Abs 2
  damals galt, lässt das Modell offen (siehe Lesarten).
* ab 27. September 2003 (`LBG40003785`): Abs 1 und Abs 2.

§ 27a steht seit 8. September 1979 im Text (LGBl. Nr. 55/1979); für frühere Stichtage antworten seine Funktionen mit `offen`.
Für einen Stichtag vor dem 22. Oktober 1970 geben die Funktionen `none` oder `offen`.

## Rechtsprechung

Am 28. Dezember 2026 beim VwGH nach `FlVfLG Bgld 1970` gesucht (Rechtssätze): § 23: 4 Treffer, § 25: 14, § 29: 0. Gelesen
zu § 25:

* VwGH 2005/07/0026, 23. Februar 2006, und 2008/07/0037, 17. Dezember 2009: Fragen eines rechtskräftig abgeschlossenen
  Verfahrensabschnitts werden im Abschnitt des Zusammenlegungsplanes nicht neu aufgerollt.
* VwGH 2009/07/0027, 22. Dezember 2011: Die Zuteilung der Abfindungsflächen ist erst Teil der Stufen nach Besitzstandsausweis,
  Bewertungsplan und Anlagenplan (vorläufige Übernahme, Zusammenlegungsplan).

Zu § 23:

* VwGH 88/07/0106, 3. Juli 1990: »nicht jede unregelmäßige Form aber schon insgesamt als "ungünstig" (für die Nutzung) angesehen werden muß«
  (ECLI:AT:VWGH:1990:1988070106.X04).
* VwGH 94/07/0145, 14. Mai 1997: Ob eine vergleichbar ungünstige Form eines Altgrundstücks (gemessen an der Bewirtschaftung) dem Abschlag
  nach § 23 Abs 2 entgegensteht, ist bei entsprechendem Vorbringen im Bescheid näher darzulegen (ECLI:AT:VWGH:1997:1994070145.X03).
* VwGH 90/07/0143, 12. Oktober 1993: nennt § 23 nur in der Normliste.

## Lesarten

* **Kein Antrag beim Nachteilsausgleich:** § 27a Abs 1 nennt keinen Antrag; Kärnten verlangt ihn (`KtnFLG.Plan.nachteilsausgleich`).
* **Abs 2 zwischen 1979 und 2003 (offen):** Dafür, dass er galt, spricht: Die Anmerkung der geltenden Fassung nennt LGBl. Nr. 55/1979
  und 61/2003 nur bei Abs 1 (LGBl. Nr. 68/1996 fehlt dort), und die VwGH-Rechtssätze von 1990 und 1997 führen § 23 Abs 2 an
  (Entscheidungstexte und angewandte Fassung nicht gelesen; für 1996 bis 2003 kein Beleg). Dagegen: Die RIS-Texte dieser Zeit
  enthalten ihn nicht. Die Novellen selbst sind nicht gelesen. `wertabschlag` gibt dann `offen`, außer ein Abschlag scheidet ohnehin
  aus.
* **Ungünstige Form im alten Besitz:** Hatte der Eigentümer schon eine derart ungünstige Form, gibt es keinen Abschlag.
* **Plan der Parteien:** Bestandteile nach Abs 3 und Eignung nach § 1 sind zwei selbständige Abweisungsgründe.

## Befunde

* **Ohne Antrag (`ausgleich_ohne_antrag`):** Im Burgenland hängt der Nachteilsausgleich nach dem Wortlaut nicht von einem
  Antrag ab, in Kärnten schon.
* **Wer schon schlecht lag, bekommt keinen Abschlag (ausgewiesen, `alte_form_kein_abschlag`).**
* **Nur Änderungen aus dem Verfahren (ausgewiesen, `andere_ursache_nicht_erfasst`):** § 23 erfasst nur Bodenwertänderungen durch
  gemeinsame Anlagen, Maßnahmen oder geänderte Weinbaufluren; § 27 Abs 1 K-FLG nennt keine solche Einschränkung.

## Nicht modelliert

* § 23 Abs 1 Satz 1 (Grundlage der Abfindungsrechnung) und die Feststellung der Änderungen nach § 12 (Satz 2); die Ursache geht
  als Eingabe ein.
* § 25 Abs 3 (Behelfe).
* § 27a Abs 1 Satz 2 (übliche Ausstattung eines vergleichbaren Betriebs).
* § 24 (Anpassung der Geldausgleichungen an den Verkehrswert): ohne Zeitpunkt und Zahl.
* § 27 Abs 4 und § 28 Abs 1 und 2: `BgldFLG.Wirkungen`; § 28 Abs 3 bis 5 (Übergang lagegebundener Belastungen, Mitgliedschaften,
  Bergbauberechtigungen).
* § 27 Abs 1 Satz 2 (Nutzungsrecht bis zur Überleitung).
* § 26, § 27b und § 29: `BgldFLG.Abfindung`.
* § 30 Abs 1 (Aufträge an die Behörde ohne Frist); § 31 Abs 2 (Ermächtigung nach § 6 Abs 4).
* Übergangsbestimmungen: nicht untersucht für anhängige Verfahren.
-/

-- Modultabelle: §§ 23, 25, 27 Abs 1 bis 3, 27a, 30 Abs 3 und 31 Bgld. FLG (Nachbewertung, Zusammenlegungsplan, Ausgleich, Plan der Parteien) | `ausgleich_ohne_antrag`, `alte_form_kein_abschlag`

namespace AustrianLawLean.BgldFLG.Plan

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Plan

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-- Geltungsbeginn der hier verwendeten Fassungen. -/
def inKraft : Datum := ⟨1970, 10, 22⟩

/-- § 27a wurde mit LGBl. Nr. 55/1979 eingefügt (RIS: gültig ab 8. September 1979). -/
def inKraft27a : Datum := ⟨1979, 9, 8⟩

/-! ## § 23: Nachbewertung und Wertabschlag -/

/-- Wer einen gesonderten Geldausgleich aus der Nachbewertung zahlt oder bekommt. -/
inductive Geldfluss where
  /-- Die Partei zahlt an die Zusammenlegungsgemeinschaft (Bodenwertsteigerung). -/
  | anGemeinschaft
  /-- Die Gemeinschaft zahlt an die Partei (Bodenwertminderung). -/
  | vonGemeinschaft
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Sätze 2 und 3: Erfasst sind nur Bodenwertänderungen, die durch gemeinsame Anlagen und Maßnahmen oder durch
Änderungen der Weinbaufluren im Zuge des Verfahrens bewirkt werden (`anlagenMassnahmen`, `weinbaufluren`; die Weinbaufluren
zählen erst seit 8. September 1979). `none` für andere Ursachen und vor dem Geltungsbeginn. -/
def bodenwertaenderung (stichtag : Datum) (anlagenMassnahmen weinbaufluren : Bool) (aenderung : Datum) (uebernahme : Option Datum) :
    Option Behandlung :=
  if gilt inKraft stichtag && (anlagenMassnahmen || (weinbaufluren && gilt ⟨1979, 9, 8⟩ stichtag)) then some (nachbewertung aenderung uebernahme) else none

/-- § 23 Abs 1 Satz 4: Richtung eines gesondert in Geld auszugleichenden Wertunterschieds. `none` vor dem 8. September 1979 (die
Stammfassung hat den Satz nicht) und für andere Ursachen. -/
def geldfluss (stichtag : Datum) (ursacheVerfahren steigerung : Bool) : Option Geldfluss :=
  if gilt ⟨1979, 9, 8⟩ stichtag && ursacheVerfahren then
    some (if steigerung then .anGemeinschaft else .vonGemeinschaft)
  else none

/-- Eine Änderung aus anderer Ursache, etwa eine Umwidmung, erfasst § 23 nicht. -/
theorem andere_ursache_nicht_erfasst (d a : Datum) (u : Option Datum) (s : Bool) :
    bodenwertaenderung d false false a u = none ∧ geldfluss d false s = none := by
  simp [bodenwertaenderung, geldfluss]

example : bodenwertaenderung ⟨1979, 9, 7⟩ false true ⟨1975, 3, 1⟩ none = none ∧
    bodenwertaenderung ⟨1979, 9, 8⟩ false true ⟨1979, 9, 8⟩ none = some .imWert := by decide

example : bodenwertaenderung ⟨2026, 12, 28⟩ true false ⟨2026, 10, 1⟩ (some ⟨2026, 9, 1⟩) = some .inGeld ∧
    geldfluss ⟨2026, 12, 28⟩ true true = some .anGemeinschaft ∧ geldfluss ⟨2026, 12, 28⟩ true false = some .vonGemeinschaft := by
  decide

/-- Ob § 23 Abs 2 am Stichtag im RIS-Text steht: `offen` vom 8. September 1979 bis 26. September 2003. -/
def abs2Belegt (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨1979, 9, 8⟩ || gilt ⟨2003, 9, 27⟩ stichtag then .ja else .offen

/-- § 23 Abs 2: Wertabschlag bei unvermeidbarer, besonders ungünstiger Form, wenn der Eigentümer im alten Besitzstand keine
derart ungünstige Form hatte. Die Größe nennt der Text nicht; ein `nein` heißt nur: kein Abschlag nach diesem Absatz
wegen der Form, nichts über die Größe. Nicht jede unregelmäßige Form ist ‚ungünstig‘ (VwGH 88/07/0106). Vom 8. September 1979 bis 26. September 2003 ist offen, ob der Absatz galt (die RIS-Texte
enthalten ihn nicht). -/
def wertabschlag (stichtag : Datum) (unvermeidbar formBesondersUnguenstig : Wertung) (alteFormEbensoUnguenstig : Wertung) :
    Wertung :=
  if gilt inKraft stichtag then
    (abs2Belegt stichtag).und ((unvermeidbar.und formBesondersUnguenstig).und alteFormEbensoUnguenstig.nicht)
  else .offen

/-- Wer schon eine derart ungünstige Form hatte, bekommt keinen Abschlag. -/
theorem alte_form_kein_abschlag (d : Datum) (u f : Wertung) (h : gilt inKraft d = true) : wertabschlag d u f .ja = .nein := by
  simp only [wertabschlag, h, ite_true]
  cases abs2Belegt d <;> cases u <;> cases f <;> rfl

example : wertabschlag ⟨2026, 12, 28⟩ .ja .ja .nein = .ja := by decide
example : wertabschlag ⟨1979, 9, 7⟩ .ja .ja .nein = .ja ∧ wertabschlag ⟨1979, 9, 8⟩ .ja .ja .nein = .offen ∧
    wertabschlag ⟨2003, 9, 26⟩ .ja .ja .nein = .offen ∧ wertabschlag ⟨2003, 9, 27⟩ .ja .ja .nein = .ja ∧
    wertabschlag ⟨1990, 7, 3⟩ .ja .ja .ja = .nein ∧ wertabschlag ⟨1970, 10, 21⟩ .ja .ja .nein = .offen := by decide
example : geldfluss ⟨1979, 9, 7⟩ true true = none ∧ geldfluss ⟨1979, 9, 8⟩ true true = some .anGemeinschaft := by decide

/-! ## § 25: Zusammenlegungsplan -/

/-- Die Bestandteile nach § 25 Abs 2. -/
inductive Planteil where
  /-- lit a. -/
  | lageplan
  /-- lit b. -/
  | abfindungsausweis
  /-- lit c. -/
  | teilabfindungsausweis
  /-- lit d. -/
  | anteilsberechnung
  /-- lit e. -/
  | haupturkunde
  deriving DecidableEq, Repr

/-- Was der Plan enthalten muss; der Teilabfindungsausweis nur, soweit Teilabfindungen nicht im Abfindungsausweis stehen. -/
def pflichtteile (teilabfindungenGesondert : Bool) : List Planteil :=
  [.lageplan, .abfindungsausweis] ++ (if teilabfindungenGesondert then [.teilabfindungsausweis] else []) ++
    [.anteilsberechnung, .haupturkunde]

/-- Die fehlenden Bestandteile. -/
def fehlendeTeile (teilabfindungenGesondert : Bool) (enthalten : List Planteil) : List Planteil :=
  (pflichtteile teilabfindungenGesondert).filter (fun t => !enthalten.contains t)

/-- Ein Plan mit allen fünf Bestandteilen. -/
def beispielPlan : List Planteil :=
  [.lageplan, .abfindungsausweis, .teilabfindungsausweis, .anteilsberechnung, .haupturkunde]

example : fehlendeTeile true beispielPlan = [] ∧ fehlendeTeile true (beispielPlan.erase .haupturkunde) = [.haupturkunde] ∧
    fehlendeTeile false (beispielPlan.erase .teilabfindungsausweis) = [] := by decide

/-! ## § 27 Abs 1 bis 3: Eigentum und Rechtsbeziehungen -/

/-- § 27 Abs 1 Satz 1: Eigentum mit der Rechtskraft, wenn keine vorläufige Übernahme angeordnet wurde; Lesart wie in
`KtnFLG.Plan.eigentumMitRechtskraft`. -/
def eigentumMitRechtskraft (tag : Datum) (vorlaeufigeUebernahme : Bool) (rechtskraft : Option Datum) : Option Bool :=
  if gilt inKraft tag && !vorlaeufigeUebernahme then
    some (match rechtskraft with | none => false | some r => Datum.le r tag)
  else none

/-- § 27 Abs 2: Abfindungen und Geldausgleiche treten an die Stelle der alten Grundstücke, soweit weder das Gesetz noch eine
Vereinbarung mit den Dritten etwas anderes sagt. -/
def abfindungTrittAnStelle (stichtag : Datum) (gesetzlichAnders vereinbartAnders : Bool) : Option Bool :=
  if gilt inKraft stichtag then some (!gesetzlichAnders && !vereinbartAnders) else none

/-- § 27 Abs 3: Teilabfindungen bei verschieden belasteten alten Grundstücken desselben Eigentümers, soweit erforderlich. -/
def teilabfindungenFestzustellen (stichtag : Datum) (verschiedenBelastet : Bool) (erforderlich : Wertung) : Wertung :=
  if gilt inKraft stichtag then (Wertung.ofBool verschiedenBelastet).und erforderlich else .offen

example : eigentumMitRechtskraft ⟨2026, 6, 1⟩ false (some ⟨2026, 6, 1⟩) = some true ∧
    abfindungTrittAnStelle ⟨2026, 12, 28⟩ true false = some false ∧
    teilabfindungenFestzustellen ⟨2026, 12, 28⟩ true .nein = .nein := by decide

/-! ## § 27a: Ausgleichungen und Aufwandersatz -/

/-- § 27a Abs 1: Nachteilsausgleich durch die Zusammenlegungsgemeinschaft. Der Text nennt keinen Antrag. -/
def nachteilsausgleich (stichtag : Datum) (bewirtschaftungErschwert : Wertung) : Wertung :=
  if gilt inKraft27a stichtag then bewirtschaftungErschwert else .offen

/-- § 27a Abs 2 Satz 1: Aufwandersatz an den früheren Übernehmer; auch hier nennt der Text keinen Antrag. -/
def aufwandersatz (stichtag : Datum) (neuZugewiesen : Bool) (wirtschaftlich nurDurchAenderungVereitelt : Wertung) : Wertung :=
  if gilt inKraft27a stichtag then (Wertung.ofBool neuZugewiesen).und (wirtschaftlich.und nurDurchAenderungVereitelt) else .offen

/-- Was in Kärnten am fehlenden Antrag scheitert, gilt im Burgenland. -/
theorem ausgleich_ohne_antrag :
    nachteilsausgleich ⟨2026, 12, 28⟩ .ja = .ja ∧ KtnFLG.Plan.nachteilsausgleich ⟨2026, 12, 28⟩ .ja false = .nein := by
  decide

example : nachteilsausgleich ⟨1979, 9, 7⟩ .ja = .offen ∧ nachteilsausgleich ⟨1979, 9, 8⟩ .ja = .ja := by decide

example : aufwandersatz ⟨2026, 12, 28⟩ true .ja .ja = .ja ∧ aufwandersatz ⟨2026, 12, 28⟩ false .ja .ja = .nein := by decide

/-- § 27a Abs 2 Satz 2: Eine durch die Aufwendungen eingetretene Werterhöhung, die dem neuen Übernehmer zugute kommt, hat dieser
der Zusammenlegungsgemeinschaft zu vergüten. -/
def werterhoehungZuVergueten (stichtag : Datum) (durchAufwendungenErhoeht kommtNeuemZugute : Wertung) : Wertung :=
  if gilt inKraft27a stichtag then durchAufwendungenErhoeht.und kommtNeuemZugute else .offen

example : werterhoehungZuVergueten ⟨2026, 12, 28⟩ .ja .ja = .ja ∧ werterhoehungZuVergueten ⟨2026, 12, 28⟩ .nein .ja = .nein := by
  decide

/-! ## § 30 Abs 3: Abschluss -/

/-- § 30 Abs 3: Abschluss erst nach Vollzug einschließlich Grundbuch und Kataster. -/
def abschlussReif (stichtag : Datum) (planRechtskraeftig vollzogen grundbuchRichtig katasterRichtig : Bool) : Option Bool :=
  if gilt inKraft stichtag then some (planRechtskraeftig && vollzogen && grundbuchRichtig && katasterRichtig) else none

/-- Ohne berichtigten Kataster ist das Verfahren im Burgenland nicht abzuschließen. -/
theorem ohne_kataster_kein_abschluss (d : Datum) (r v g : Bool) (h : gilt inKraft d = true) :
    abschlussReif d r v g false = some false := by
  simp [abschlussReif, h]

example : abschlussReif ⟨2026, 12, 28⟩ true true true true = some true ∧
    abschlussReif ⟨2026, 12, 28⟩ false true true true = some false := by decide

/-! ## § 31: Zusammenlegungsplan der Parteien -/

/-- § 31 Abs 3: Was ein von den Grundeigentümern vorbereiteter Plan zusätzlich zu § 25 Abs 2 bezeichnen und enthalten muss. -/
structure ParteienplanBeilagen where
  /-- Bezeichnung des Zusammenlegungsgebietes. -/
  gebiet : Bool
  /-- Besitzstandsausweis. -/
  besitzstandsausweis : Bool
  /-- Bewertungsplan. -/
  bewertungsplan : Bool
  /-- Plan der gemeinsamen Anlagen. -/
  anlagenplan : Bool

/-- Ob Abs 3 erfüllt ist. -/
def beilagenVollstaendig (teilabfindungenGesondert : Bool) (enthalten : List Planteil) (b : ParteienplanBeilagen) : Bool :=
  (fehlendeTeile teilabfindungenGesondert enthalten).isEmpty && b.gebiet && b.besitzstandsausweis && b.bewertungsplan &&
    b.anlagenplan

/-- Was die Behörde nach Abs 4 und 5 zu tun hat. -/
inductive Parteienplan where
  /-- Abweisen und die Vorlage eines verbesserten Planes anheimstellen (Abs 4). -/
  | abweisen
  /-- Das Verfahren mit Verordnung einleiten und die Auflage des Planes anordnen (Abs 5). -/
  | einleiten
  /-- Die Eignung nach § 1 steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 4 und 5: `geeignet` ist die Eignung, die Ziele des § 1 zu erreichen. `none` vor dem Geltungsbeginn. -/
def parteienplan (stichtag : Datum) (vollstaendig : Bool) (geeignet : Wertung) : Option Parteienplan :=
  if gilt inKraft stichtag then
    some (if !vollstaendig then .abweisen else match geeignet with | .ja => .einleiten | .nein => .abweisen | .offen => .offen)
  else none

/-- Ein unvollständiger Plan wird abgewiesen, wie auch immer seine Eignung ausfällt. -/
theorem unvollstaendig_abweisen (d : Datum) (w : Wertung) (h : gilt inKraft d = true) :
    parteienplan d false w = some .abweisen := by
  simp [parteienplan, h]

/-- Alle vier Beilagen. -/
def beispielBeilagen : ParteienplanBeilagen := ⟨true, true, true, true⟩

example : beilagenVollstaendig true beispielPlan beispielBeilagen = true ∧
    beilagenVollstaendig true beispielPlan { beispielBeilagen with bewertungsplan := false } = false ∧
    beilagenVollstaendig true (beispielPlan.erase .lageplan) beispielBeilagen = false := by decide
example : parteienplan ⟨2026, 12, 28⟩ true .ja = some .einleiten ∧ parteienplan ⟨2026, 12, 28⟩ true .nein = some .abweisen ∧
    parteienplan ⟨2026, 12, 28⟩ true .offen = some .offen := by decide

end AustrianLawLean.BgldFLG.Plan
