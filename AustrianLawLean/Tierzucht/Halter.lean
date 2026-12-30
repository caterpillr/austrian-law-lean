import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landes-Tierzuchtgesetze: gemeinsame Regeln für Halter, Besamerinnen und Zuchtverbände

Gemeinsamer Rahmen für Regeln, die in den Tierzuchtgesetzen von Niederösterreich, Kärnten, Vorarlberg und Oberösterreich
gleich oder fast gleich lauten. Die Länder setzen die Werte in ihren Modulen ein; dort stehen die Fundstellen.

* **Verlässlichkeit:** Alle vier Gesetze nennen einen Fall, in dem sie „jedenfalls“ fehlt (Verurteilung in den
  vorangegangenen fünf Jahren). Fehlt dieser Fall, ist die Verlässlichkeit nicht schon gegeben (`verlaesslich`).
* **Nachweise:** Strafregisterbescheinigung und Ersatznachweise sind bei Vorlage höchstens drei Monate alt.
* **Aufzeichnungen:** mindestens fünf Jahre.
* **Schweigen der Behörde:** Ein Zuchtprogramm aus einem anderen Land gilt als genehmigt, wenn die Behörde nicht
  rechtzeitig Einwände erhebt (`durchSchweigen`).

Lesarten: Am fünften Jahrestag der Rechtskraft ist `ausschlussgrund` offen (ob dieser Tag noch in den „vorangegangenen
fünf Jahren“ liegt, sagt der Text nicht). Drei Monate und fünf Jahre werden nach Kalendermonaten mit dem letzten Tag des
Monats gerechnet (`Datum.plusMonate`) und nicht auf einen Werktag verschoben, weil an ihrem Ende keine Handlung hängt.

Geltungsbereich: Die Gesetze gelten für die Zucht von Rindern, Schweinen, Schafen, Ziegen und Equiden (Kärnten über den
Verweis auf die Verordnung (EU) 2016/1012). Ob ein Tier darunter
fällt, prüfen die Funktionen zur Besamung nicht.

## Geltungsbeginn

Jedes Land setzt seinen Tag des Inkrafttretens ein (`inkraft`, Fundstellen in den Modulen der Länder, dort auch das
Übergangsrecht). Die Fristfunktionen, die Belegscheinpflicht und `techniker` bzw. `besamen` antworten für Sachverhalte davor
`offen`; die früheren Gesetze sind nicht gelesen. Keinen Stichtag prüfen die Aufbewahrung, das Alter der Nachweise, die
Verwendung des Samens und `verlaesslich`, in Vorarlberg auch Umlage und Pflicht der Gemeinde. Fortgeltende alte
Aufbewahrungspflichten (§ 23 Abs 2 NÖ TZG 2020, § 27 Abs 3 Tierzuchtgesetz (Vorarlberg)) sind nicht modelliert.

Dieser Baustein trägt keine Stellenschlüssel: Sie stehen in den Ländermodulen, die ihn verwenden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Tierzucht.Halter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Worauf die Verurteilung beruht. -/
inductive Delikt where
  | tierquaelerei
  | tierschutzrecht
  | veterinaerrecht
  | tierzuchtrecht
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer verurteilt hat: ein ordentliches Gericht, ein Verwaltungsgericht oder keines von beiden (etwa eine
    Bezirksverwaltungsbehörde). -/
inductive Instanz where
  | ordentlichesGericht
  | verwaltungsgericht
  | behoerde
  deriving DecidableEq, Repr

/-- Eine rechtskräftige Verurteilung mit dem Tag der Rechtskraft. -/
structure Verurteilung where
  delikt : Delikt
  instanz : Instanz
  rechtskraft : Datum
  deriving DecidableEq, Repr

/-- Wie ein Land den Ausschlussgrund fasst: `tierzuchtrecht` nennt auch Übertretungen tierzuchtrechtlicher
    Bestimmungen; `nurOrdentlich` verlangt ein ordentliches Gericht. -/
structure Fassung where
  tierzuchtrecht : Bool
  nurOrdentlich : Bool
  deriving DecidableEq, Repr

/-- Fällt das Delikt unter die Aufzählung des Landes? -/
def Fassung.erfasst (f : Fassung) : Delikt → Bool
  | .tierquaelerei => true
  | .tierschutzrecht => true
  | .veterinaerrecht => true
  | .tierzuchtrecht => f.tierzuchtrecht
  | .sonstiges => false

/-- Hat ein Gericht im Sinn des Landes verurteilt? Beim Verwaltungsgericht lässt der Wortlaut „von einem Gericht“ offen,
    ob seine Straferkenntnisse eine Verurteilung sind (Lesart). -/
def Fassung.gericht (f : Fassung) : Instanz → Wertung
  | .ordentlichesGericht => .ja
  | .verwaltungsgericht => if f.nurOrdentlich then .nein else .offen
  | .behoerde => .nein

/-- Liegt die Rechtskraft in den fünf Jahren vor `tag`? Am fünften Jahrestag offen (Lesart im Kopf). -/
def inDenFuenfJahren (rechtskraft tag : Datum) : Wertung :=
  if Datum.lt tag (Datum.plusJahre rechtskraft 5) then .ja
  else if Datum.le tag (Datum.plusJahre rechtskraft 5) then .offen
  else .nein

/-- Greift der Ausschlussgrund ‚jedenfalls nicht verlässlich‘ am Tag `tag`? -/
def ausschlussgrund (f : Fassung) (v : Verurteilung) (tag : Datum) : Wertung :=
  if f.erfasst v.delikt then Wertung.und (f.gericht v.instanz) (inDenFuenfJahren v.rechtskraft tag) else .nein

/-- Die Verlässlichkeit: Greift der Ausschlussgrund, fehlt sie. Sonst entscheidet die Bewertung im Einzelfall
    (`bewertung`); solange der Ausschlussgrund offen ist, kann nur ein „nein“ feststehen. Ohne Verurteilung ist
    `v = none`. -/
def verlaesslich (f : Fassung) (v : Option Verurteilung) (bewertung : Wertung) (tag : Datum) : Wertung :=
  match v with
  | none => bewertung
  | some v =>
    match ausschlussgrund f v tag with
    | .ja => .nein
    | .nein => bewertung
    | .offen => if bewertung = .nein then .nein else .offen

/-- Greift der Ausschlussgrund, ist die Verlässlichkeit nie gegeben, gleich wie die Person sonst bewertet wird. -/
theorem verlaesslich_nein_bei_ausschluss (f : Fassung) (v : Verurteilung) (b : Wertung) (tag : Datum)
    (h : ausschlussgrund f v tag = .ja) : verlaesslich f (some v) b tag = .nein := by
  simp [verlaesslich, h]

/-- Die Verlässlichkeit wird nie allein aus dem Fehlen des Ausschlussgrunds bejaht: `ja` setzt eine bejahende
    Bewertung voraus. -/
theorem verlaesslich_ja_nur_mit_bewertung (f : Fassung) (v : Option Verurteilung) (b : Wertung) (tag : Datum)
    (h : verlaesslich f v b tag = .ja) : b = .ja := by
  cases v with
  | none => exact h
  | some v =>
    simp only [verlaesslich] at h
    cases ha : ausschlussgrund f v tag <;> rw [ha] at h <;> cases b <;> simp at h <;> rfl

example : ausschlussgrund ⟨true, true⟩ ⟨.tierquaelerei, .ordentlichesGericht, ⟨2022, 5, 3⟩⟩ ⟨2027, 5, 2⟩ = .ja ∧
    ausschlussgrund ⟨true, true⟩ ⟨.tierquaelerei, .ordentlichesGericht, ⟨2022, 5, 3⟩⟩ ⟨2027, 5, 3⟩ = .offen ∧
    ausschlussgrund ⟨true, true⟩ ⟨.tierquaelerei, .ordentlichesGericht, ⟨2022, 5, 3⟩⟩ ⟨2027, 5, 4⟩ = .nein := by
  decide +kernel

/-- Ergebnis für eine Besamerin: `hindernis` (so darf nicht besamt werden), `keinHindernis` (die geprüften Bestimmungen
    stehen nicht entgegen; die Bedingungen sind nur notwendig), `offen`. -/
inductive Taetigkeit where
  | hindernis
  | keinHindernis
  | offen
  deriving DecidableEq, Repr

/-- Aus den Wertungen „fachlich geeignet“, „verlässlich“, der Anzeige und einer Untersagung mit Bescheid. -/
def taetigkeit (geeignet verlaesslichW : Wertung) (angezeigt untersagt : Bool) : Taetigkeit :=
  if untersagt || !angezeigt then .hindernis
  else match Wertung.und geeignet verlaesslichW with
    | .ja => .keinHindernis
    | .nein => .hindernis
    | .offen => .offen

/-- Ohne Anzeige steht immer ein Hindernis im Weg. -/
theorem taetigkeit_ohne_anzeige (g v : Wertung) (u : Bool) : taetigkeit g v false u = .hindernis := by
  simp [taetigkeit]

/-- Ein Nachweis ist bei der Vorlage höchstens drei Monate alt. -/
def nachweisFrisch (ausgestellt vorgelegt : Datum) : Bool :=
  Datum.le ausgestellt vorgelegt && Datum.le vorgelegt (Datum.plusMonate ausgestellt 3)

example : nachweisFrisch ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧ nachweisFrisch ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false ∧
    nachweisFrisch ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ = true ∧ nachweisFrisch ⟨2025, 11, 30⟩ ⟨2026, 3, 1⟩ = false ∧
    nachweisFrisch ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = false := by
  decide +kernel

/-- Verlangt die Aufbewahrungsregel am Tag `tag` noch, die Aufzeichnung zum Ereignis am Tag `ereignis` zu behalten?
    Fünf Jahre „mindestens“: bis einschließlich des fünften Jahrestags. Danach verlangt es diese Bestimmung nicht mehr
    (andere Gesetze können länger verlangen). -/
def aufzubewahren (ereignis tag : Datum) : Bool :=
  Datum.le tag (Datum.plusJahre ereignis 5)

example : aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false ∧
    aufzubewahren ⟨2024, 2, 29⟩ ⟨2029, 2, 28⟩ = true ∧ aufzubewahren ⟨2024, 2, 29⟩ ⟨2029, 3, 1⟩ = false := by
  decide +kernel

/-- Gilt ein Zuchtprogramm durch Schweigen der Behörde als genehmigt (Stand am Tag `heute`)? `eingelangt`: Tag, an dem die
    Anzeige bei der Behörde einlangte; `ende`: rechnerisches Ende der Frist; `einwand`: Tag, an dem **begründete** Einwände
    (oder die Verweigerung) mitgeteilt wurden, unbegründete zählen nicht. Lesart: Die Frist wirkt nur bei vollständigen
    Unterlagen, auch wo der Text das nicht sagt; `vollstaendig`: Lagen die Unterlagen vollständig vor? Ob die Frist der Behörde an einem
    freien Tag rückt und wie sie im Frühjahr 2020 lief, rechnet `GrundverkehrFrist.behoerdenfrist`. -/
def durchSchweigen (eingelangt ende heute : Datum) (einwand : Option Datum) (vollstaendig : Wertung) : Wertung :=
  let abgelaufen := Wertung.nicht (GrundverkehrFrist.behoerdenfrist eingelangt ende heute)
  let ohneEinwand := match einwand with
    | none => Wertung.ja
    | some t => Wertung.nicht (GrundverkehrFrist.behoerdenfrist eingelangt ende t)
  Wertung.und (Wertung.und abgelaufen ohneEinwand) (if vollstaendig = .ja then .ja else .offen)

/-- Ohne nachweislich vollständige Unterlagen wird die Genehmigung durch Schweigen nie bejaht. -/
theorem durchSchweigen_braucht_unterlagen (e ende heute : Datum) (einwand : Option Datum) (v : Wertung)
    (h : durchSchweigen e ende heute einwand v = .ja) : v = .ja := by
  have offenBleibt : ∀ x : Wertung, Wertung.und x .offen ≠ .ja := by
    intro x; cases x <;> decide
  cases v with
  | ja => rfl
  | nein => exact absurd h (offenBleibt _)
  | offen => exact absurd h (offenBleibt _)

/-- Der Antrag auf Überprüfung einer verweigerten Genehmigung: vier Wochen ab der Unterrichtung bzw. Zustellung
    (Frist in einem anhängigen Verfahren; Frühjahr 2020 mit Neubeginn am 1. Mai 2020). -/
def ueberpruefungRechtzeitig (inkraft unterrichtet antrag : Datum) : Wertung :=
  if Datum.lt unterrichtet inkraft then .offen
  else GrundverkehrFrist.antragsfristAnhaengig unterrichtet (Datum.plusTage unterrichtet 28)
    (if Datum.le unterrichtet GrundverkehrFrist.covidEnde then ⟨2020, 5, 29⟩ else Datum.plusTage unterrichtet 28) antrag

/-- Fachlich geeignet: mit abgeschlossener (oder gleichgestellter) Ausbildung bzw. anerkanntem Nachweis
    (`nachgewiesen`) ja; sonst hängt es an der Gleichwertigkeit (Wertung). -/
def fachlichGeeignet (nachgewiesen : Bool) (gleichwertig : Wertung) : Wertung :=
  if nachgewiesen then .ja else gleichwertig

/-- Angaben zu einer Person, die als Besamungstechnikerin oder Eigenbestandsbesamerin tätig sein will. `bisherTaetig`:
    Sie war beim Inkrafttreten rechtmäßig auf Grund des früheren Gesetzes tätig. -/
structure Techniker where
  nachgewiesen : Bool
  gleichwertig : Wertung
  verurteilung : Option Verurteilung
  bewertung : Wertung
  angezeigt : Bool
  untersagt : Bool
  bisherTaetig : Bool
  deriving DecidableEq, Repr

/-- Darf diese Person am Tag `tag` tätig sein? Vor dem Inkrafttreten: offen. Wer beim Inkrafttreten rechtmäßig tätig war,
    darf nach der Übergangsbestimmung weitermachen; ob dann noch die Verlässlichkeit verlangt ist, sagt der Text nicht,
    deshalb offen, wenn sie nicht feststeht (Lesart). -/
def techniker (f : Fassung) (inkraft tag : Datum) (p : Techniker) : Taetigkeit :=
  if Datum.lt tag inkraft then .offen
  else if p.untersagt then .hindernis
  else
    let v := verlaesslich f p.verurteilung p.bewertung tag
    if p.bisherTaetig then (if v = .ja then .keinHindernis else .offen)
    else taetigkeit (fachlichGeeignet p.nachgewiesen p.gleichwertig) v p.angezeigt false

/-- Ohne Anzeige steht ein Hindernis im Weg, außer die Übergangsbestimmung greift. -/
theorem techniker_ohne_anzeige (f : Fassung) (inkraft tag : Datum) (p : Techniker) (h : Datum.lt tag inkraft = false)
    (ha : p.angezeigt = false) (hb : p.bisherTaetig = false) : techniker f inkraft tag p = .hindernis := by
  cases hu : p.untersagt <;> simp [techniker, h, ha, hb, hu, taetigkeit]

/-- Wer besamen will (§ 9 Abs 2 bzw. § 12 Abs 2 der Gesetze). -/
inductive Person where
  | tierarzt (berufsberechtigt : Bool)
  | besamungstechniker (p : Techniker)
  | eigenbestand (eigenerBestand : Bool) (p : Techniker)
  deriving DecidableEq, Repr

/-- Darf diese Person ein Tier künstlich besamen? Tierärztinnen brauchen nur die Berufsberechtigung; die
    Eigenbestandsbesamung ist auf den eigenen Bestand beschränkt (je nach Land Eigentümer, Halter und
    Betriebsangehörige; in Vorarlberg nur Tierhalter und deren Betriebsangehörige). -/
def besamen (f : Fassung) (inkraft tag : Datum) : Person → Taetigkeit
  | .tierarzt b => if Datum.lt tag inkraft then .offen else if b then .keinHindernis else .hindernis
  | .besamungstechniker p => techniker f inkraft tag p
  | .eigenbestand eigen p =>
    if Datum.lt tag inkraft then .offen else if eigen then techniker f inkraft tag p else .hindernis

/-- Ist es nicht der eigene Bestand (`eigenerBestand = false`: weder Eigentümer noch Halter noch Betriebsangehörige, in
    Vorarlberg weder Halter noch Betriebsangehörige), steht der Eigenbestandsbesamung ab Inkrafttreten ein Hindernis entgegen. -/
theorem eigenbestand_fremd (f : Fassung) (inkraft tag : Datum) (p : Techniker) (h : Datum.lt tag inkraft = false) :
    besamen f inkraft tag (.eigenbestand false p) = .hindernis := by
  simp [besamen, h]

/-- Verwendung von Samen zur künstlichen Besamung: Er muss den Anforderungen an das Inverkehrbringen entsprechen
    (`entspricht`), außer das besamte Tier wird im selben Betrieb gehalten wie das Spendertier (`selberBetrieb`).
    `veterinaer`: Sind die veterinärrechtlichen Bestimmungen eingehalten? Die Gesetze lassen sie unberührt
    („unbeschadet“) bzw. verlangen sie in der Ausnahme; Lesart: Ein Verstoß steht der Verwendung in beiden Fällen
    entgegen. Die Bedingungen sind nur notwendig, deshalb nie ‚erlaubt‘, sondern `keinHindernis`. -/
def samenVerwendbar (entspricht veterinaer : Wertung) (selberBetrieb : Bool) : Taetigkeit :=
  match Wertung.und (Wertung.oder entspricht (Wertung.ofBool selberBetrieb)) veterinaer with
  | .ja => .keinHindernis
  | .nein => .hindernis
  | .offen => .offen

/-- Ist das Veterinärrecht nicht geprüft, ist die Verwendung nie ohne Hindernis. -/
theorem samenVerwendbar_ungeprueft (e : Wertung) (b : Bool) : samenVerwendbar e .offen b ≠ .keinHindernis := by
  cases e <;> cases b <;> decide

/- Mutation: Das Vertauschen der Argumente von `Wertung.oder` überlebt, weil `oder` kommutativ ist
(gleichwertige Fassung). -/
example : samenVerwendbar .ja .ja false = .keinHindernis ∧ samenVerwendbar .nein .ja true = .keinHindernis ∧
    samenVerwendbar .nein .ja false = .hindernis ∧ samenVerwendbar .ja .nein false = .hindernis ∧
    samenVerwendbar .offen .ja false = .offen := by
  decide

/-- Die vorübergehende Tätigkeit einer anderswo niedergelassenen Besamungstechnikerin (Niederösterreich, Vorarlberg).
    `niedergelassen`: rechtmäßig niedergelassen an einem Ort, den das Land nennt (Niederösterreich: anderer Mitgliedstaat,
    Vertragsstaat oder gleichgestellter Drittstaat, kein Bundesland; Vorarlberg auch anderes Bundesland). `monate`: Monate der Ausübung in den letzten zehn Jahren; `meldung`: letzte schriftliche Meldung;
    `andereMeldung`: eine Meldung in einem anderen Bundesland wurde der Behörde vorher bekannt gegeben bzw. vorgelegt.
    `geeignet`, `verlaesslichW`: fachliche Eignung und Verlässlichkeit; Lesart: Das allgemeine Erfordernis beider gilt auch für
    die vorübergehende Tätigkeit.
    Am Tag der Meldung selbst offen („im Vorhinein“), am zweiten Jahrestag noch gedeckt (Lesart). -/
def voruebergehend (niedergelassen reglementiert : Bool) (monate : Nat) (meldung : Option Datum) (andereMeldung : Bool)
    (geeignet verlaesslichW : Wertung) (tag : Datum) : Taetigkeit :=
  if !niedergelassen || (!reglementiert && monate < 12) || Wertung.und geeignet verlaesslichW = .nein then .hindernis
  else
    let ja : Taetigkeit := if Wertung.und geeignet verlaesslichW = .ja then .keinHindernis else .offen
    if andereMeldung then ja
    else match meldung with
    | none => .hindernis
    | some m =>
      if Datum.lt tag m then .hindernis
      else if tag = m then .offen
      else if Datum.le tag (Datum.plusJahre m 2) then ja
      else .hindernis

/-- Ohne Niederlassung in einem anderen Land gibt es die vorübergehende Tätigkeit nicht. -/
theorem voruebergehend_ohne_niederlassung (r : Bool) (n : Nat) (m : Option Datum) (a : Bool) (g v : Wertung)
    (t : Datum) : voruebergehend false r n m a g v t = .hindernis := by
  simp [voruebergehend]

end AustrianLawLean.Tierzucht.Halter
