import AustrianLawLean.Flurverfassung.Plan

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979: Nachbewertung, Zusammenlegungsplan, Ausgleich und Abschluss

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer 10000074), Gesamtfassung abgerufen am
26. Dezember 2026, CC BY 4.0.
Fassung: § 26 (`LKT12000574`), § 27 (`LKT12000575`), § 28 (`LKT12000576`), § 29 (`LKT12000578`), § 30 (`LKT12000579`),
§ 33 (`LKT12000582`), § 37 (`LKT12000586`).

Wortlaut (Auszug):

* § 27 Abs 1 Satz 3: „Treten die Bodenwertänderungen vor der Übernahme der Grundabfindungen ein, sind sie in den Wert der
  Abfindungen einzurechnen, ansonsten gesondert in Geld auszugleichen.“
* § 27 Abs 2: „Eine unvermeidbare, besonders ungünstige Form oder Größe eines Abfindungsgrundstückes ist durch einen Wertabschlag
  zu berücksichtigen, wenn der der Partei daraus entstehende Nachteil nicht durch einen entsprechenden Vorteil ausgeglichen wird.“
* § 28 Satz 2: „Die Anpassung erfolgt zum Zeitpunkt der vorläufigen Übernahme, findet eine solche nicht statt, dann zum
  Zeitpunkt der Erlassung des Zusammenlegungsplanes.“
* § 29 Abs 1: „Nach Absteckung der neuen Flureinteilung in der Natur ist über das Ergebnis der Zusammenlegung ein Bescheid zu
  erlassen (Zusammenlegungsplan).“
* § 30 Abs 1: „Ist die ordnungsgemäße Bewirtschaftung der Grundabfindung oder von Teilen derselben noch nicht oder zunächst nur
  erheblich erschwert möglich, dann hat die Zusammenlegungsgemeinschaft dem Übernehmer der Grundabfindung auf Antrag die
  Nachteile auszugleichen, die er dadurch erleidet.“
* § 33 Abs 1 Satz 1: „Das Eigentum an den Grundabfindungen geht, wenn keine vorläufige Übernahme (§ 31) angeordnet wurde, mit
  der Rechtskraft des Zusammenlegungsplanes auf die Übernehmer über.“
* § 33 Abs 2: „Die Grund- und Geldabfindungen treten hinsichtlich aller Rechtsbeziehungen zu dritten Personen an die Stelle der
  alten Grundstücke, soweit nicht anderes gesetzlich bestimmt oder mit diesen dritten Personen vereinbart ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Alle sieben Bestimmungen nach RIS in Kraft seit 8. August 1979, je eine Fassung. Für einen Stichtag davor geben die
Funktionen `none` oder `offen`.

## Rechtsprechung

Am 28. Dezember 2026 beim VwGH nach `FlVfLG Krnt 1979` gesucht (Rechtssätze): § 27: 10 Treffer, § 30: 0, § 34: 1. Gelesen:

* VwGH 2011/07/0226, 22. Dezember 2011: Rechtskräftige Bewertungen können wegen des Stufenaufbaus des Verfahrens grundsätzlich
  nicht nachträglich überprüft und, »abgesehen vom Fall einer Nachbewertung nach § 27 Krnt FlVfLG 1979«, nicht aktualisiert
  werden. Die Rechnung vor oder nach der Übernahme behandelt der Rechtssatz nicht.
* VwGH 95/07/0034, 2. Oktober 1997 (ECLI:AT:VWGH:1997:1995070034.X01): »Der im § 27 Abs 1 Krnt FlVfLG 1979 verwendete Begriff der
  Übernahme ist - sofern eine solche angeordnet wurde - dem Begriff der vorläufigen Übernahme gleichzusetzen«
  (`massgeblicheUebernahme`). Ebenda RS 2: Bei der Bewertung ist grundsätzlich auf die Verhältnisse vor der vorläufigen
  Übernahme abzustellen.
* VwGH 85/07/0121, 15. Oktober 1985 (ECLI:AT:VWGH:1985:1985070121.X01): § 27 Abs 2 kann keine Anwendung finden, wenn aus der
  Zusammenlegung insgesamt erhebliche Vorteile erwachsen sind; der ‚entsprechende Vorteil‘ kann also aus der Gesamtabfindung kommen.

Zu §§ 26, 28, 29, 33 und 37 ist keine eigene Abfrage gemacht.

## Lesarten

* **Nachteilsausgleich nur auf Antrag:** § 30 Abs 1 K-FLG verlangt den Antrag; § 27a Abs 1 Bgld. FLG nennt keinen
  (`BgldFLG.Plan.nachteilsausgleich`).
* **Übernahme ohne vorläufige Übernahme:** Ist keine angeordnet, zählt die spätere Übernahme; der Rechtssatz 95/07/0034 sagt dazu
  nichts.
* **Eigentum am Tag der Rechtskraft:** „mit der Rechtskraft“ wird als ‚ab dem Tag des Eintritts der Rechtskraft‘ gelesen.
* **Teilabfindungsausweis:** nur nötig, soweit Teilabfindungen nicht schon im Abfindungsausweis stehen.
* **Abschluss und Kataster:** § 37 nennt nur das Grundbuch; die Richtigstellung des Katasters gehört nach § 36 Abs 1 zum Vollzug.
  Fehlt nur sie, ist das Ergebnis offen.

## Befunde

* **Form oder Größe (`wertabschlag_groesse`):** In Kärnten kann auch eine ungünstige Größe den Wertabschlag auslösen; im
  Burgenland nennt § 23 Abs 2 nur die Form (`BgldFLG.Plan.wertabschlag`).
* **Anpassungszeitpunkt (ausgewiesen, `anpassung_ohne_uebernahme`):** Ohne vorläufige Übernahme zählt die Erlassung des
  Zusammenlegungsplanes.

## Nicht modelliert

* § 26 Abs 2: ob sich aus den Erklärungen (§ 102) etwas anderes ergibt, nur als Tatsache `andersErklaert`.
* § 29 Abs 3 (Behelfe, die anzuschließen sind).
* § 27 Abs 1 Satz 2 (Bewertung sinngemäß nach §§ 16, 17 und 20 Abs 3) und § 28 Satz 1 (Vervielfachung auf den Verkehrswert).
* § 28a (Schadenersatz): `KtnFLG.Abfindung`; § 31 Abs 1: ebenda; § 31 Abs 2 bis 4: nicht modelliert; § 32: `KtnFLG.Abfindung`.
* § 29 Abs 1 (Erlassung nach der Absteckung in der Natur): Reihenfolge ohne eigene Rechnung.
* § 33 Abs 6 (Ablösen auf gesondertem Konto, Auszahlung an die berechtigten Eigentümer nur mit Zustimmung der Behörde).
* § 33 Abs 1 Satz 2 Näheres der Überleitungsbestimmungen; § 33 Abs 4 und 5: `KtnFLG.Wirkungen`.
* § 34: `KtnFLG.Wirkungen`; der Übergang der lagegebundenen Belastungen (Abs 3 und 4) ist nicht modelliert.
* § 35: `KtnFLG.Abfindung`; § 36 (Ausführung): Aufträge an die Behörde ohne Frist.
* Übergangsbestimmungen: nicht untersucht für anhängige Verfahren.
-/

-- Modultabelle: §§ 26 bis 30, 33 und 37 K-FLG (Nachbewertung, Wertabschlag, Zusammenlegungsplan, Nachteilsausgleich, Eigentum) | `wertabschlag_groesse`, `anpassung_ohne_uebernahme`

namespace AustrianLawLean.KtnFLG.Plan

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Plan

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-- Geltungsbeginn der hier verwendeten Fassung. -/
def inKraft : Datum := ⟨1979, 8, 8⟩

/-! ## § 26: Grundstücke mit besonderem Wert -/

/-- § 26 Abs 1: Grundflächen im Sinne des § 16 Abs 6 (nach dem Verkehrswert zu schätzen, etwa bebaute Flächen oder Hausgärten),
die land- und forstwirtschaftliche Grundstücke und keine Hofstellen sind, sind wieder zuzuweisen oder gleichwertig zu ersetzen,
soweit das mit den Zielen vereinbar ist. `none`: für andere Grundstücke (und vor dem Geltungsbeginn) sagt der Satz nichts. -/
def wiederzuweisen (stichtag : Datum) (flaeche16Abs6 landOderForst hofstelle : Bool) (vereinbar : Wertung) : Option Wertung :=
  if gilt inKraft stichtag && flaeche16Abs6 && landOderForst && !hofstelle then some vereinbar else none

/-- § 26 Abs 2: Dasselbe für Grundstücke nach § 2 Abs 3 (nicht land- und forstwirtschaftliche Grundstücke und Hofstellen), wenn
sie der Zusammenlegung unterzogen werden und sich aus den Erklärungen des Eigentümers bis zur Verhandlung über die
Abfindungswünsche nichts anderes ergibt. -/
def wiederzuweisenAbs2 (stichtag : Datum) (grundstueck2Abs3 unterzogen andersErklaert : Bool) (vereinbar : Wertung) :
    Option Wertung :=
  if gilt inKraft stichtag && grundstueck2Abs3 && unterzogen && !andersErklaert then some vereinbar else none

/-- Hofstellen erfasst Abs 1 nie. -/
theorem hofstelle_nicht_erfasst (d : Datum) (f l : Bool) (w : Wertung) : wiederzuweisen d f l true w = none := by
  simp [wiederzuweisen]

/-- Ein gewöhnlicher Acker ohne besonderen Wert fällt nicht unter Abs 1. -/
theorem ohne_besonderen_wert (d : Datum) (l h : Bool) (w : Wertung) : wiederzuweisen d false l h w = none := by
  simp [wiederzuweisen]

example : wiederzuweisen ⟨2026, 12, 28⟩ true true false .ja = some .ja ∧ wiederzuweisen ⟨2026, 12, 28⟩ true true true .ja = none ∧
    wiederzuweisen ⟨2026, 12, 28⟩ false true false .ja = none := by decide
example : wiederzuweisenAbs2 ⟨2026, 12, 28⟩ true true false .offen = some .offen ∧
    wiederzuweisenAbs2 ⟨2026, 12, 28⟩ true false false .ja = none ∧
    wiederzuweisenAbs2 ⟨2026, 12, 28⟩ true true true .ja = none := by decide

/-! ## § 27: Nachbewertung und Wertabschlag -/

/-- § 27 Abs 1 Satz 3: `none` vor dem Geltungsbeginn. -/
def bodenwertaenderung (stichtag aenderung : Datum) (uebernahme : Option Datum) : Option Behandlung :=
  if gilt inKraft stichtag then some (nachbewertung aenderung uebernahme) else none

example : bodenwertaenderung ⟨2026, 12, 28⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 9, 1⟩) = some .imWert ∧
    bodenwertaenderung ⟨2026, 12, 28⟩ ⟨2026, 10, 1⟩ (some ⟨2026, 9, 1⟩) = some .inGeld := by decide

/-- § 27 Abs 2: Wertabschlag bei unvermeidbarer, besonders ungünstiger Form oder Größe, wenn der Nachteil nicht durch einen
Vorteil ausgeglichen wird. Der Vorteil kann aus der Gesamtabfindung im Vergleich zum Altbestand kommen (VwGH 85/07/0121). -/
def wertabschlag (stichtag : Datum) (unvermeidbar formBesondersUnguenstig groesseBesondersUnguenstig vorteilGleichtAus : Wertung) :
    Wertung :=
  if gilt inKraft stichtag then
    (unvermeidbar.und (formBesondersUnguenstig.oder groesseBesondersUnguenstig)).und vorteilGleichtAus.nicht
  else .offen

/-- Auch die Größe allein löst den Abschlag aus. -/
theorem wertabschlag_groesse : wertabschlag ⟨2026, 12, 28⟩ .ja .nein .ja .nein = .ja := by decide

/-- Gleicht ein Vorteil den Nachteil aus, gibt es keinen Abschlag. -/
theorem wertabschlag_ausgeglichen (d u f g : _) (h : gilt inKraft d = true) : wertabschlag d u f g .ja = .nein := by
  simp only [wertabschlag, h, ite_true]
  cases u <;> cases f <;> cases g <;> rfl

example : wertabschlag ⟨2026, 12, 28⟩ .ja .ja .nein .ja = .nein :=
  wertabschlag_ausgeglichen _ _ _ _ (by decide)

/-! ## Rechtsprechung zur Übernahme -/

/-- VwGH 95/07/0034 (ECLI:AT:VWGH:1997:1995070034.X01): Ist eine vorläufige Übernahme angeordnet, ist sie die Übernahme im Sinne
des § 27 Abs 1. Für den Fall ohne Anordnung sagt der Rechtssatz nichts; dass dann die Eingabe `spaeter` gilt, ist eine Lesart
des Modells. -/
def massgeblicheUebernahme (vorlaeufig spaeter : Option Datum) : Option Datum :=
  match vorlaeufig with
  | some v => some v
  | none => spaeter

/-- Rechtsprechungssatz am Beispiel: Eine Änderung nach der vorläufigen und vor der endgültigen Übernahme ist in Geld
auszugleichen. -/
theorem vorlaeufige_zaehlt :
    bodenwertaenderung ⟨2026, 12, 28⟩ ⟨2026, 6, 1⟩ (massgeblicheUebernahme (some ⟨2026, 5, 1⟩) (some ⟨2026, 9, 1⟩)) = some .inGeld := by
  decide

/-- Lesart ohne angeordnete vorläufige Übernahme: Es zählt die spätere Übernahme. -/
example : bodenwertaenderung ⟨2026, 12, 28⟩ ⟨2026, 6, 1⟩ (massgeblicheUebernahme none (some ⟨2026, 9, 1⟩)) = some .imWert := by
  decide

/-! ## § 28: Anpassung der Geldausgleiche -/

/-- § 28 Satz 2: Zeitpunkt der Anpassung an den Verkehrswert. `uebernahme`: Tag der vorläufigen Übernahme, `none`, wenn keine
stattfindet; `plan`: Erlassung des Zusammenlegungsplanes. -/
def anpassungZeitpunkt (stichtag : Datum) (uebernahme : Option Datum) (plan : Datum) : Option Datum :=
  if gilt inKraft stichtag then some (uebernahme.getD plan) else none

/-- Ohne vorläufige Übernahme zählt der Plan. -/
theorem anpassung_ohne_uebernahme (d p : Datum) (h : gilt inKraft d = true) : anpassungZeitpunkt d none p = some p := by
  simp [anpassungZeitpunkt, h]

example : anpassungZeitpunkt ⟨2026, 12, 28⟩ (some ⟨2026, 5, 1⟩) ⟨2027, 3, 1⟩ = some ⟨2026, 5, 1⟩ ∧
    anpassungZeitpunkt ⟨2026, 12, 28⟩ none ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ := by decide

/-! ## § 29: Zusammenlegungsplan -/

/-- Die Bestandteile nach § 29 Abs 2. -/
inductive Planteil where
  /-- lit a. -/
  | lageplan
  /-- lit b. -/
  | abfindungsausweis
  /-- lit c. -/
  | teilabfindungsausweis
  /-- lit d. -/
  | eigentumGemeinsameAnlagen
  /-- lit e. -/
  | anteilsberechnung
  /-- lit f. -/
  | haupturkunde
  deriving DecidableEq, Repr

/-- Was der Plan enthalten muss. `teilabfindungenGesondert`: Teilabfindungen, die nicht schon im Abfindungsausweis stehen. -/
def pflichtteile (teilabfindungenGesondert : Bool) : List Planteil :=
  [.lageplan, .abfindungsausweis] ++ (if teilabfindungenGesondert then [.teilabfindungsausweis] else []) ++
    [.eigentumGemeinsameAnlagen, .anteilsberechnung, .haupturkunde]

/-- Die fehlenden Bestandteile. -/
def fehlendeTeile (teilabfindungenGesondert : Bool) (enthalten : List Planteil) : List Planteil :=
  (pflichtteile teilabfindungenGesondert).filter (fun t => !enthalten.contains t)

/-- Ein Plan mit allen sechs Bestandteilen. -/
def beispielPlan : List Planteil :=
  [.lageplan, .abfindungsausweis, .teilabfindungsausweis, .eigentumGemeinsameAnlagen, .anteilsberechnung, .haupturkunde]

example : fehlendeTeile true beispielPlan = [] := by decide
example : fehlendeTeile true (beispielPlan.erase .eigentumGemeinsameAnlagen) = [.eigentumGemeinsameAnlagen] := by decide
example : fehlendeTeile false (beispielPlan.erase .teilabfindungsausweis) = [] ∧
    fehlendeTeile true (beispielPlan.erase .teilabfindungsausweis) = [.teilabfindungsausweis] := by decide

/-! ## § 30: Ausgleichung von Nachteilen und Aufwandersatz -/

/-- § 30 Abs 1: Nachteilsausgleich durch die Zusammenlegungsgemeinschaft. -/
def nachteilsausgleich (stichtag : Datum) (bewirtschaftungErschwert : Wertung) (antrag : Bool) : Wertung :=
  if gilt inKraft stichtag then (Wertung.ofBool antrag).und bewirtschaftungErschwert else .offen

/-- Ohne Antrag kein Ausgleich. -/
theorem ohne_antrag_kein_ausgleich (d : Datum) (w : Wertung) (h : gilt inKraft d = true) :
    nachteilsausgleich d w false = .nein := by
  simp only [nachteilsausgleich, h, ite_true]
  cases w <;> rfl

example : nachteilsausgleich ⟨2026, 12, 28⟩ .ja true = .ja ∧ nachteilsausgleich ⟨2026, 12, 28⟩ .ja false = .nein := by decide

/-- § 30 Abs 2 Satz 1: Ersatz der Aufwendungen an den früheren Übernehmer, wenn die Grundabfindung nachträglich einer anderen
Partei zugewiesen wird, er den Antrag stellt, die Aufwendungen betriebswirtschaftlichen Grundsätzen entsprachen und ihr Erfolg
nur durch die Änderung vereitelt wurde. -/
def aufwandersatz (stichtag : Datum) (neuZugewiesen antrag : Bool) (wirtschaftlich nurDurchAenderungVereitelt : Wertung) : Wertung :=
  if gilt inKraft stichtag then
    (Wertung.ofBool (neuZugewiesen && antrag)).und (wirtschaftlich.und nurDurchAenderungVereitelt)
  else .offen

example : aufwandersatz ⟨2026, 12, 28⟩ true true .ja .ja = .ja ∧ aufwandersatz ⟨2026, 12, 28⟩ true true .ja .nein = .nein ∧
    aufwandersatz ⟨2026, 12, 28⟩ false true .ja .ja = .nein ∧ aufwandersatz ⟨2026, 12, 28⟩ true false .ja .ja = .nein := by decide

/-- § 30 Abs 2 Satz 2: Eine durch die Aufwendungen eingetretene Werterhöhung, die dem neuen Übernehmer zugute kommt, hat dieser
der Zusammenlegungsgemeinschaft zu vergüten. -/
def werterhoehungZuVergueten (stichtag : Datum) (durchAufwendungenErhoeht kommtNeuemZugute : Wertung) : Wertung :=
  if gilt inKraft stichtag then durchAufwendungenErhoeht.und kommtNeuemZugute else .offen

example : werterhoehungZuVergueten ⟨2026, 12, 28⟩ .ja .ja = .ja ∧ werterhoehungZuVergueten ⟨2026, 12, 28⟩ .ja .nein = .nein := by
  decide

/-! ## § 33: Eigentum und Rechtsbeziehungen zu Dritten -/

/-- § 33 Abs 1 Satz 1: Ist das Eigentum an der Grundabfindung am Tag `tag` mit der Rechtskraft übergegangen? `none`, wenn eine
vorläufige Übernahme angeordnet war (dann gilt § 31 Abs 2) und vor dem Geltungsbeginn. `rechtskraft` ist `none`, solange der
Plan nicht rechtskräftig ist. -/
def eigentumMitRechtskraft (tag : Datum) (vorlaeufigeUebernahme : Bool) (rechtskraft : Option Datum) : Option Bool :=
  if gilt inKraft tag && !vorlaeufigeUebernahme then
    some (match rechtskraft with | none => false | some r => Datum.le r tag)
  else none

/-- Solange der Plan nicht rechtskräftig ist, geht ohne vorläufige Übernahme kein Eigentum über. -/
theorem ohne_rechtskraft_kein_eigentum (t : Datum) (h : gilt inKraft t = true) :
    eigentumMitRechtskraft t false none = some false := by
  simp [eigentumMitRechtskraft, h]

example : eigentumMitRechtskraft ⟨2026, 6, 1⟩ false (some ⟨2026, 6, 1⟩) = some true ∧
    eigentumMitRechtskraft ⟨2026, 5, 31⟩ false (some ⟨2026, 6, 1⟩) = some false ∧
    eigentumMitRechtskraft ⟨2026, 6, 2⟩ true (some ⟨2026, 6, 1⟩) = none := by decide

/-- § 33 Abs 2: Die Abfindung tritt für eine Rechtsbeziehung zu Dritten an die Stelle der alten Grundstücke, soweit weder das
Gesetz noch eine Vereinbarung mit diesen Dritten etwas anderes sagt. -/
def abfindungTrittAnStelle (stichtag : Datum) (gesetzlichAnders vereinbartAnders : Bool) : Option Bool :=
  if gilt inKraft stichtag then some (!gesetzlichAnders && !vereinbartAnders) else none

example : abfindungTrittAnStelle ⟨2026, 12, 28⟩ false false = some true ∧
    abfindungTrittAnStelle ⟨2026, 12, 28⟩ false true = some false := by decide

/-- § 33 Abs 3: Teilabfindungen sind festzustellen, wenn alte Grundstücke desselben Eigentümers verschieden belastet sind und
das zur Wahrung der Rechtsbeziehungen erforderlich ist. -/
def teilabfindungenFestzustellen (stichtag : Datum) (verschiedenBelastet : Bool) (erforderlich : Wertung) : Wertung :=
  if gilt inKraft stichtag then (Wertung.ofBool verschiedenBelastet).und erforderlich else .offen

example : teilabfindungenFestzustellen ⟨2026, 12, 28⟩ true .ja = .ja ∧
    teilabfindungenFestzustellen ⟨2026, 12, 28⟩ false .ja = .nein := by decide

/-! ## § 37: Abschluss des Verfahrens -/

/-- § 37: Das Verfahren ist mit Verordnung abzuschließen, wenn der rechtskräftige Plan vollständig vollzogen ist, einschließlich
des Grundbuchs. `katasterRichtig`: die nach § 36 Abs 1 zu veranlassende Richtigstellung des Katasters. -/
def abschlussReif (stichtag : Datum) (planRechtskraeftig vollzogen grundbuchRichtig katasterRichtig : Bool) : Wertung :=
  if gilt inKraft stichtag then
    if planRechtskraeftig && vollzogen && grundbuchRichtig then (if katasterRichtig then .ja else .offen) else .nein
  else .offen

/-- Ohne berichtigtes Grundbuch ist das Verfahren nicht abzuschließen. -/
theorem ohne_grundbuch_kein_abschluss (d : Datum) (r v k : Bool) (h : gilt inKraft d = true) :
    abschlussReif d r v false k = .nein := by
  simp [abschlussReif, h]

example : abschlussReif ⟨2026, 12, 28⟩ true true true true = .ja ∧ abschlussReif ⟨2026, 12, 28⟩ true true true false = .offen ∧
    abschlussReif ⟨2026, 12, 28⟩ false true true true = .nein := by decide

end AustrianLawLean.KtnFLG.Plan
