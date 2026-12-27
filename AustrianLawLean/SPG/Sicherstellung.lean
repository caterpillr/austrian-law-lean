import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Die Polizei nimmt mir etwas weg oder braucht mein Auto (§§ 42, 43, 44 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 42 (`NOR40032747`) in Kraft ab 1. Februar 2003, § 43 (`NOR12063345`) und § 44 (`NOR12063346`) in Kraft ab 1. Mai 1993.

* **Sicherstellen:** Die Polizei darf Sachen an sich nehmen, um einen Angriff zu verhindern, bei Festgenommenen, zum Schutz vor Diebstahl oder wenn sie niemandem gehören dürften.
* **Zurückbekommen:** Sobald der Grund wegfällt, bekommt man die Sache wieder.
* **Verfall:** Bleibt die Sache gefährlich oder meldet sich niemand, verfällt sie nach sechs Monaten.
* **Ausborgen:** Die Polizei darf fremde Sachen benützen, wenn das zur Abwehr eines Angriffs oder für erste Hilfe unerlässlich scheint.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 42 bis 44 SPG. Zu §§ 43 und 44 gab es keine Treffer.

* **VwGH 98/01/0096** (Dokumentnummer `JWR_1998010096_19990308X04`): Sowohl beim Beenden eines Angriffs als auch beim Sicherstellen »ist notfalls auch eine den Umständen angemessene Gewaltanwendung - § 29 SPG 1991 - zulässig«.
* **VwGH 2005/03/0068** (Dokumentnummer `JWR_2005030068_20060912X01`): Stützt die Polizei die Sicherstellung ausdrücklich auf das Waffengesetz, lässt sie sich nicht nachträglich mit § 42 SPG rechtfertigen.

## Befunde

* **Bestätigung nur in zwei Fällen** (`spg_sicherstellung_bestaetigung`): § 42 verlangt sie bei der Abwehr eines Angriffs und bei Festgenommenen, nicht beim Schutz vor Diebstahl und bei gefundenen Sachen.
* **Rechtzeitig melden lohnt sich** (`spg_verfall`, `spg_erloes`): Der Antrag verhindert den Verfall nicht: Lässt sich die Gefahr nicht beseitigen, erklärt die Behörde die Sache mit Bescheid für verfallen. Wer diesen Bescheid bekommt, erhält einen Erlös ohne eigene Frist, sonst nur auf Verlangen binnen drei Jahren.
* **Das Auto fürs Verfolgen** (`spg_inanspruchnahme`): Die Polizei darf es nehmen, wenn es unerlässlich scheint, nicht schon, weil es praktisch wäre.

## Auslegung

* **Beginn der sechs Monate:** Das Gesetz rechnet ab der Sicherstellung. Am letzten Tag der Frist ist die Sache noch nicht verfallen.
* **Rechtzeitiger Antrag, Gefahr besteht noch, lässt sich aber beseitigen:** Nach Satz 1 verfällt die Sache mit Fristablauf. Satz 2 regelt den Antrag nur für Gefahren, die bleiben. Ob der Antrag sonst den Verfall aufhält, sagt § 43 nicht; das Modell antwortet nach Fristablauf `offen`.
* **Ende der Frist am Wochenende:** Ob der Antrag dann noch am nächsten Werktag rechtzeitig ist (§ 33 Abs 2 AVG, `NOR40254631`), ist nicht geklärt; das Modell antwortet `offen`. Sicher ist nur der Antrag bis zum rechnerischen Ende.
* **Antrag vor der Sicherstellung:** Er zählt nicht.
* **Verfall ohne Bescheid:** Er tritt nach dem Wortlaut von selbst ein.
* **Drei Jahre für den Erlös:** Sie laufen „nach Eintritt des Verfalls“. Der letzte Tag zählt noch mit.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 43 gilt so seit 1. Mai 1993, § 42 seit 1. Februar 2003. Für frühere Sicherstellungen ist es nicht gedacht.

## Nicht modelliert

* @nicht-modelliert p42/abs2/satz3: Beschlagnahmte Sachen folgen den Regeln des anderen Gesetzes.
* @nicht-modelliert p43/abs2/satz1: Verwertung oder Vernichtung verfallener Sachen.
* Ersatz für Schäden an der ausgeborgten Sache (§ 92 SPG); siehe `SPG.Kostenersatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42, 43, 44 SPG, VwGH 98/01/0096, 2005/03/0068 | `spg_sicherstellung`, `spg_sicherstellung_bestaetigung`, `spg_sicherstellung_verbleib`, `spg_verfall`, `spg_verfall_wochenende`, `spg_erloes`, `spg_inanspruchnahme`

namespace AustrianLawLean.SPG.Sicherstellung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-- Warum die Polizei eine Sache an sich nimmt. -/
inductive Grund where
  /-- Bei einem gefährlichen Angriff. `verhindertBedrohung`: Es verhindert, dass Leben, Gesundheit, Freiheit oder Eigentum (weiter) bedroht werden. -/
  | angriff (verhindertBedrohung : Wertung)
  /-- Bei einem Festgenommenen. `gefaehrlichOderFluchthilfe`: Die Sache ist besonders geeignet, ihn oder andere unmittelbar zu gefährden oder die Flucht zu erleichtern. -/
  | festgenommener (gefaehrlichOderFluchthilfe : Wertung)
  /-- Schutz vor Beschädigung oder Wegnahme. `besitzerKannSelbstSchuetzen`: Eigentümer oder rechtmäßiger Besitzer kann selbst dafür sorgen. -/
  | schutz (drohtSchaden besitzerKannSelbstSchuetzen : Wertung)
  /-- Gefunden; niemand hat die Sache in Gewahrsam. -/
  | gefunden (inNiemandesGewahrsam : Wertung)
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Darf die Polizei die Sache sicherstellen?
    * @key p42/abs1/satz1
    * @key p42/abs1/z1
    * @key p42/abs1/z2
    * @key p42/abs1/z3
    * @key p42/abs1/z4 -/
def Grund.erlaubt : Grund → Wertung
  | .angriff w | .festgenommener w | .gefunden w => w
  | .schutz droht selbst => und droht (nicht selbst)

/-- § 42 Abs 1 letzter Satz: Muss sie eine Bestätigung ausstellen?
    * @key p42/abs1/s1 -/
def Grund.bestaetigung : Grund → Bool
  | .angriff _ | .festgenommener _ => true
  | .schutz .. | .gefunden _ => false

inductive Verbleib where
  /-- An den Eigentümer oder rechtmäßigen Besitzer. -/
  | ausfolgen
  | verwahrungDurchBehoerde
  /-- An den Bürgermeister als Fundbehörde. -/
  | fundbehoerde
  /-- Nach einem anderen Gesetz beschlagnahmt. -/
  | beschlagnahme
  deriving DecidableEq, Repr

/-- § 42 Abs 2 und 3: Wohin kommt die Sache? `grundWeggefallen`: Der Grund der Sicherstellung ist weggefallen, bei einer gefundenen Sache: Der Berechtigte steht fest und kann sie bekommen.
    * @key p42/abs2/satz1
    * @key p42/abs2/satz2
    * @key p42/abs3 -/
def Grund.verbleib (g : Grund) (anderweitigBeschlagnahmt grundWeggefallen : Bool) : Verbleib :=
  if anderweitigBeschlagnahmt then .beschlagnahme
  else if grundWeggefallen then .ausfolgen
  else match g with
    | .gefunden _ => .fundbehoerde
    | _ => .verwahrungDurchBehoerde

/-- Warum eine wegen eines Angriffs sichergestellte Sache nicht zurückgegeben wurde. -/
structure Hindernis where
  /-- Die Gefahr besteht weiter. -/
  gefahrBesteht : Bool
  /-- Der Behörde ist kein Eigentümer oder rechtmäßiger Besitzer bekannt. -/
  niemandBekannt : Bool
  /-- An diesem Tag hat der Berechtigte die Ausfolgung beantragt. -/
  antrag : Option Datum
  /-- Die Gefahr kann voraussichtlich nicht beseitigt werden. -/
  gefahrBleibt : Bool
  deriving DecidableEq, Repr

inductive Verfall where
  | keiner
  /-- Von selbst durch Zeitablauf. -/
  | durchZeitablauf
  /-- Die Behörde muss mit Bescheid für verfallen erklären. -/
  | bescheidNoetig
  /-- Das Gesetz lässt zwei Lesarten zu (siehe Auslegung). -/
  | offen
  deriving DecidableEq, Repr

/-- Letzter Tag der Frist von sechs Monaten. -/
def fristende (sichergestellt : Datum) : Datum := plusMonate sichergestellt 6

/-- Wurde die Ausfolgung bis zum Tag `tag` rechtzeitig beantragt? Am nächsten Werktag nach einem Fristende am Wochenende `offen`. -/
def Hindernis.rechtzeitigBeantragt (h : Hindernis) (sichergestellt tag : Datum) : Wertung := match h.antrag with
  | some d => und (ofBool (le sichergestellt d && le d tag)) (inFristVerschiebungOffen {} (fristende sichergestellt) d)
  | none => nein

/-- § 43 Abs 1: Ist die Sache an diesem Tag verfallen? Nur für Sachen, die wegen eines Angriffs sichergestellt wurden.
    * @key p43/abs1/satz1
    * @key p43/abs1/satz2 -/
def Hindernis.verfall (h : Hindernis) (sichergestellt tag : Datum) : Verfall :=
  if !(h.gefahrBesteht || h.niemandBekannt) then .keiner
  else match h.rechtzeitigBeantragt sichergestellt tag with
    | .ja =>
      if !h.gefahrBesteht then .keiner
      else if h.gefahrBleibt then .bescheidNoetig
      else if lt (fristende sichergestellt) tag then .offen else .keiner
    | .offen => .offen
    | .nein => match inFristVerschiebungOffen {} (fristende sichergestellt) tag with
      | .ja => .keiner
      | .offen => .offen
      | .nein => .durchZeitablauf

/-- § 43 Abs 2 Satz 2: Bekommt der Eigentümer den Erlös? `warAdressat`: Der Verfallsbescheid ging an ihn. `verlangt`: Tag, an dem er den Erlös verlangt.
    * @key p43/abs2/satz2 -/
def erloesAusfolgen (warAdressat : Bool) (verfallenAm : Datum) (verlangt : Option Datum) : Bool :=
  warAdressat || match verlangt with
    | some d => le d (plusJahre verfallenAm 3)
    | none => false

/-- § 44 Abs 1: Darf die Polizei eine fremde Sache benützen? `fuerAufgabe`: zur Abwehr eines gefährlichen Angriffs oder für die erste allgemeine Hilfeleistung. `unerlaesslich`: Der Gebrauch erscheint unerlässlich.
    * @key p44/abs1 -/
def darfBenuetzen (fuerAufgabe : Bool) (unerlaesslich : Wertung) : Wertung := und (ofBool fuerAufgabe) unerlaesslich

/-- Was die Polizei dem Berechtigten danach schuldet. -/
inductive Nachher where
  | verstaendigen
  | zurueckstellen
  | bestaetigungGeben
  /-- Über Schäden durch den Gebrauch informieren. -/
  | schaedenMitteilen
  deriving DecidableEq, Repr

/-- § 44 Abs 2 und 3.
    * @key p44/abs2
    * @key p44/abs3/satz1
    * @key p44/abs3/satz2
    * @key p44/abs3/satz3 -/
def nachher (schadenEntstanden : Bool) : List Nachher := [.verstaendigen, .zurueckstellen, .bestaetigungGeben] ++ if schadenEntstanden then [.schaedenMitteilen] else []

/-- Vier Gründe für die Sicherstellung. -/
theorem spg_sicherstellung :
    (Grund.angriff ja).erlaubt = ja ∧ (Grund.angriff nein).erlaubt = nein ∧ (Grund.festgenommener ja).erlaubt = ja ∧ (Grund.festgenommener offen).erlaubt = offen ∧
    (Grund.schutz ja nein).erlaubt = ja ∧ (Grund.schutz ja ja).erlaubt = nein ∧ (Grund.schutz nein nein).erlaubt = nein ∧ (Grund.gefunden ja).erlaubt = ja ∧ (Grund.gefunden nein).erlaubt = nein := by
  decide

/-- Befund: Eine Bestätigung verlangt § 42 nur bei der Abwehr eines Angriffs und bei Festgenommenen. -/
theorem spg_sicherstellung_bestaetigung :
    (Grund.angriff ja).bestaetigung = true ∧ (Grund.festgenommener ja).bestaetigung = true ∧ (Grund.schutz ja nein).bestaetigung = false ∧ (Grund.gefunden ja).bestaetigung = false := by
  decide

/-- Fällt der Grund weg, bekommt man die Sache zurück. Gefundenes geht sonst an die Fundbehörde. -/
theorem spg_sicherstellung_verbleib :
    (Grund.angriff ja).verbleib false false = .verwahrungDurchBehoerde ∧ (Grund.angriff ja).verbleib false true = .ausfolgen ∧ (Grund.gefunden ja).verbleib false false = .fundbehoerde ∧
    (Grund.gefunden ja).verbleib false true = .ausfolgen ∧ (Grund.angriff ja).verbleib true true = .beschlagnahme := by
  decide

/-- Befund: Ohne Antrag verfällt eine am 10. Jänner 2026 sichergestellte Sache mit Ablauf des 10. Juli. Nach einem rechtzeitigen Antrag braucht es einen Bescheid, wenn die Gefahr bleibt. Lässt sie sich beseitigen, ist nach Fristablauf `offen`, ob die Sache verfallen ist. -/
theorem spg_verfall :
    let h : Hindernis := ⟨true, false, none, true⟩
    let s : Datum := ⟨2026, 1, 10⟩
    h.verfall s ⟨2026, 7, 10⟩ = .keiner ∧ h.verfall s ⟨2026, 7, 11⟩ = .durchZeitablauf ∧ { h with antrag := some ⟨2026, 7, 10⟩ }.verfall s ⟨2026, 7, 11⟩ = .bescheidNoetig ∧
    { h with antrag := some ⟨2026, 7, 11⟩ }.verfall s ⟨2026, 7, 12⟩ = .durchZeitablauf ∧ { h with antrag := some ⟨2026, 3, 1⟩, gefahrBleibt := false }.verfall s ⟨2026, 8, 1⟩ = .offen ∧
    { h with antrag := some ⟨2026, 3, 1⟩, gefahrBleibt := false }.verfall s ⟨2026, 7, 10⟩ = .keiner ∧ { h with antrag := some ⟨2026, 1, 9⟩ }.verfall s ⟨2026, 7, 11⟩ = .durchZeitablauf ∧
    { h with antrag := some ⟨2026, 1, 10⟩ }.verfall s ⟨2026, 7, 11⟩ = .bescheidNoetig ∧
    { h with antrag := some ⟨2026, 3, 1⟩ }.verfall s ⟨2026, 2, 1⟩ = .keiner ∧ { h with antrag := some ⟨2026, 3, 1⟩, gefahrBesteht := false, niemandBekannt := true }.verfall s ⟨2026, 8, 1⟩ = .keiner ∧
    Hindernis.verfall ⟨false, true, none, false⟩ s ⟨2026, 7, 11⟩ = .durchZeitablauf ∧ Hindernis.verfall ⟨false, false, none, false⟩ s ⟨2026, 7, 11⟩ = .keiner := by
  decide +kernel

/-- Befund: Sichergestellt am 11. Jänner 2026, endet die Frist am Samstag, dem 11. Juli. Ein Antrag am Montag danach ist `offen`, einer am Dienstag zu spät. -/
theorem spg_verfall_wochenende :
    let h : Hindernis := ⟨true, false, none, true⟩
    let s : Datum := ⟨2026, 1, 11⟩
    h.verfall s ⟨2026, 7, 11⟩ = .keiner ∧ h.verfall s ⟨2026, 7, 13⟩ = .offen ∧ h.verfall s ⟨2026, 7, 14⟩ = .durchZeitablauf ∧
    { h with antrag := some ⟨2026, 7, 13⟩ }.verfall s ⟨2026, 8, 1⟩ = .offen ∧ { h with antrag := some ⟨2026, 7, 14⟩ }.verfall s ⟨2026, 8, 1⟩ = .durchZeitablauf ∧
    { h with antrag := some ⟨2026, 7, 11⟩ }.verfall s ⟨2026, 8, 1⟩ = .bescheidNoetig := by
  decide +kernel

/-- Befund: Wer den Bescheid bekommen hat, erhält den Erlös ohne diese Frist, sonst muss er ihn binnen drei Jahren verlangen. -/
theorem spg_erloes :
    erloesAusfolgen true ⟨2026, 7, 10⟩ none = true ∧ erloesAusfolgen false ⟨2026, 7, 10⟩ none = false ∧ erloesAusfolgen false ⟨2026, 7, 10⟩ (some ⟨2029, 7, 10⟩) = true ∧
    erloesAusfolgen false ⟨2026, 7, 10⟩ (some ⟨2029, 7, 11⟩) = false := by
  decide +kernel

/-- Befund: Fremde Sachen darf die Polizei nur benützen, wenn es unerlässlich scheint. Danach muss sie sie zurückgeben und den Gebrauch bestätigen. -/
theorem spg_inanspruchnahme :
    darfBenuetzen true ja = ja ∧ darfBenuetzen true nein = nein ∧ darfBenuetzen false ja = nein ∧ darfBenuetzen true offen = offen ∧
    nachher false = [.verstaendigen, .zurueckstellen, .bestaetigungGeben] ∧ nachher true = [.verstaendigen, .zurueckstellen, .bestaetigungGeben, .schaedenMitteilen] := by
  decide

end AustrianLawLean.SPG.Sicherstellung
