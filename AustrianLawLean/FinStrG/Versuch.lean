import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Selbstanzeige
import AustrianLawLean.FinStrG.Tatbestand
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Beteiligung

/-!
# Beteiligung, Versuch und Rücktritt im Finanzstrafrecht (§§ 11 bis 14 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 11 `NOR12043042`, § 12 `NOR12043043`, § 13 `NOR12043044`, § 14 `NOR40273557`.

* **§ 11:** „Nicht nur der unmittelbare Täter begeht das Finanzvergehen, sondern auch jeder, der einen anderen dazu bestimmt, es auszuführen, oder der sonst zu seiner Ausführung beiträgt.“
* **§ 12:** „Waren an der Tat mehrere beteiligt, so ist jeder von ihnen nach seiner Schuld zu bestrafen.“
* **§ 13 Abs 1 und 2:** im Kopf von `FinStrG/Tatbestand.lean`. **§ 13 Abs 3:** „Der Versuch und die Beteiligung daran sind nicht strafbar, wenn die Vollendung der Tat nach der Art der Handlung oder des Gegenstands, an dem die Tat begangen
  wurde, unter keinen Umständen möglich war.“
* **§ 14 Abs 1:** „Der Täter wird wegen des Versuches oder der Beteiligung daran nicht bestraft, wenn er die Ausführung aufgibt oder, falls mehrere daran beteiligt sind, verhindert oder wenn er den Erfolg abwendet. Ein Rücktritt vom Versuch
  ist bei Betretung auf frischer Tat ausgeschlossen.“
* **§ 14 Abs 2:** „Straffreiheit tritt nicht ein, wenn zum Zeitpunkt des Rücktritts vom Versuch a) Verfolgungshandlungen (Abs. 3) gesetzt waren und dies dem Täter, einem anderen an der Tat Beteiligten oder einem Hehler bekannt war oder b)
  anläßlich der Durchführung eines Zollverfahrens bereits eine Erklärung über ein- oder auszuführende Waren abgegeben wurde.“
* **§ 14 Abs 3:** „Verfolgungshandlung ist jede nach außen erkennbare Amtshandlung eines Gerichtes, einer Staatsanwaltschaft, einer Finanzstrafbehörde, des Bundesfinanzgerichtes oder der Organe der Abgabenbehörden oder des öffentlichen
  Sicherheitsdienstes, die sich gegen eine bestimmte Person als den eines Finanzvergehens Verdächtigen, Beschuldigten oder Angeklagten richtet, und zwar auch dann, wenn das Gericht, die Staatsanwaltschaft, die Finanzstrafbehörde, das
  Bundesfinanzgericht oder das Organ zu dieser Amtshandlung nicht zuständig war, die Amtshandlung ihr Ziel nicht erreicht oder die Person, gegen die sie gerichtet war, davon keine Kenntnis erlangt hat.“

## Ältere Fassungen

§§ 11 bis 13 lauten seit 1. Jänner 1976 gleich, § 14 Abs 1 und 2 seit 1. Jänner 1986; Taten davor sind nicht verglichen. § 14 Abs 3 nannte die Staatsanwaltschaft erst seit 1. Jänner 2011 (`NOR40123207`) und das Bundesfinanzgericht seit 1. Jänner 2014
(`NOR40144873`); bis Ende 2025 verwies er statt der Organe der Abgabenbehörden und des öffentlichen Sicherheitsdienstes auf die „im § 89 Abs. 2 genannten“ Organe, das sind in der geltenden Fassung des § 89 (`NOR40273576`) dieselben.

## Rechtsprechung

Abfragen am 23. Dezember 2026: ‚FinStrG § 11‘ bis ‚§ 14‘ bei OGH und VwGH, beim VfGH ‚§ 14‘ ohne Treffer. Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **OGH RS0132728:** »§ 14 FinStrG normiert einen persönlichen Strafaufhebungsgrund. Strafbefreiung tritt (bei mehreren Beteiligten) nur für den ein, der selbst vom Versuch zurücktritt.« Jeder Beteiligte wird für sich geprüft.
* **VwGH 93/14/0178:** »Wird eine unrichtige Abgabenerklärung eingereicht, so bedarf es zur Herbeiführung des tatbestandsmäßigen Erfolges keiner weiteren Täterhandlung mehr«: Der Versuch ist beendet, bloßes Nichtstun ist dann kein
  Rücktritt (`eingereichte_erklaerung`). »Als fehlgeschlagen muss ein Versuch spätestens dann beurteilt werden, wenn der tatbestandsmäßige Erfolg nicht mehr eintreten kann, wenn also insb die Abgabenbehörde die Unrichtigkeit der
  Abgabenerklärung bereits erkannt hat.«
* **OGH RS0120544:** »Nachforschungen eines Betriebsprüfers aus Anlass einer Betriebsprüfung sind noch keine Verfolgungshandlungen im Sinne des § 14 Abs 3 FinStrG.« (`betriebspruefung_keine_verfolgungshandlung`)
* **VwGH 2007/15/0094:** Aus der Verfolgungshandlung muss hervorgehen, welche Tat der Person zur Last gelegt wird; auch die Aufforderung zur schriftlichen Rechtfertigung ist eine.
* **OGH RS0086008:** Die Grundsätze des Strafrechts zur Abgrenzung der Täterformen gelten auch hier; deshalb sind es die drei Formen aus `StGB.Beteiligung`. **OGH RS0087110:** »Beim Schmuggel haftet jeder Beteiligte nur für die von seinem
  Vorsatz umfaßte Menge des Schmuggelgutes.« (`jeder_nach_seiner_schuld`)

## Befunde

* **Rücktritt und Selbstanzeige haben verschiedene Sperren** (`verfolgung_unbekannt_ruecktritt_ja_selbstanzeige_nein`): Eine Verfolgungshandlung, von der niemand auf der Seite des Täters weiß, hindert den Rücktritt nicht (§ 14 Abs 2 lit a),
  die Selbstanzeige schon (§ 29 Abs 3 lit a).
* **Freiwilligkeit steht nicht im Text:** § 16 StGB verlangt, dass der Täter freiwillig zurücktritt, § 14 FinStrG nennt das nicht. Das Modell nimmt sie nicht als Voraussetzung auf. **Gegenlesart:** Sie gilt stillschweigend auch hier. Mit
  dem fehlgeschlagenen Versuch und den Sperren des Abs 1 und 2 deckt das Gesetz die meisten dieser Fälle ohnehin ab; eine Entscheidung zu dieser Frage ist unter den gelesenen Rechtssätzen nicht.
* **Bei mehreren Beteiligten genügt es nicht, selbst aufzuhören** (`ruecktritt_faelle`): Man muss die Ausführung verhindern oder den Erfolg abwenden.

## Nicht modelliert

* Wann eine Handlung der Ausführung unmittelbar vorangeht, wann ein Versuch untauglich oder fehlgeschlagen ist: Eingaben.
* Rücktritt durch Selbstanzeige und § 29 im Übrigen (siehe `FinStrG/Selbstanzeige.lean`), Rücktritt für einen Teil eines fortgesetzten Delikts (OGH 11 Os 5/84), Beginn der Verjährung bei Versuch und Beitrag (OGH RS0118617).
* Sonderdelikte: ob ein Beteiligter ohne eigene abgabenrechtliche Pflicht als Täter in Betracht kommt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 bis 14 FinStrG (Beteiligung, Versuch, untauglicher Versuch, Rücktritt, Verfolgungshandlung), OGH RS0132728, RS0120544, RS0086008, RS0087110, VwGH 93/14/0178, 2007/15/0094 | `jeder_nach_seiner_schuld`, `ruecktritt_faelle`, `ruecktritt_sperren`, `verfolgungshandlung_fassungen`, `verfolgung_unbekannt_ruecktritt_ja_selbstanzeige_nein`

namespace AustrianLawLean.FinStrG.Versuch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Beteiligung (Taeterform)
open Geltung
open Tatbestand (Schuldform)

/-! ## Beteiligung (§§ 11, 12) -/

/-- Ein Beteiligter mit seiner Form und seiner eigenen Schuldform. -/
structure Beteiligter where
  form : Taeterform
  schuld : Schuldform
  deriving DecidableEq, Repr

/-- §§ 11, 12: Das Ergebnis eines Beteiligten nach §§ 33, 34: dieselbe Tat, die eigene Schuldform. Die Form der Beteiligung ändert nichts (§ 11). -/
def ergebnisBeteiligter (tat : Tatbestand.Tat) (b : Beteiligter) : Tatbestand.Ergebnis := Tatbestand.ergebnis { tat with schuld := b.schuld }

/-- Ausgewiesen, § 11: Unmittelbarer Täter, Bestimmungs- und Beitragstäter mit derselben Schuldform haben dasselbe Ergebnis. -/
theorem form_unerheblich (tat : Tatbestand.Tat) (f g : Taeterform) (s : Schuldform) : ergebnisBeteiligter tat ⟨f, s⟩ = ergebnisBeteiligter tat ⟨g, s⟩ := rfl

/-- § 12: An derselben Verkürzung haftet der eine wegen Hinterziehung, der grob fahrlässige Zweite nach § 34, der leicht fahrlässige Dritte nach keinem von beiden. Bleibt es beim Versuch, trifft er nur den Vorsätzlichen. -/
theorem jeder_nach_seiner_schuld :
    ergebnisBeteiligter { schuld := .vorsatz } ⟨.unmittelbar, .vorsatz⟩ = .hinterziehung ∧ ergebnisBeteiligter { schuld := .vorsatz } ⟨.beitrag, .grobFahrlaessig⟩ = .grobFahrlaessigeVerkuerzung ∧
    ergebnisBeteiligter { schuld := .vorsatz } ⟨.beitrag, .leichtFahrlaessig⟩ = .tatbestandNichtErfuellt .nurLeichteFahrlaessigkeit ∧
    ergebnisBeteiligter { schuld := .vorsatz, verkuerzungBewirkt := false } ⟨.bestimmung, .vorsatz⟩ = .hinterziehungsversuch ∧
    ergebnisBeteiligter { schuld := .vorsatz, verkuerzungBewirkt := false } ⟨.beitrag, .grobFahrlaessig⟩ = .tatbestandNichtErfuellt .fahrlaessigerVersuchStraflos := by
  decide

/-! ## Verfolgungshandlung (§ 14 Abs 3) -/

/-- Wer die Amtshandlung setzt. -/
inductive Stelle where
  | gericht
  | staatsanwaltschaft
  | finanzstrafbehoerde
  | bundesfinanzgericht
  | organAbgabenbehoerde
  | sicherheitsdienst
  /-- Eine andere Behörde. -/
  | andere
  deriving DecidableEq, Repr

/-- § 14 Abs 3: Nennt die Bestimmung diese Stelle am Tag der Amtshandlung? -/
def Stelle.genannt (s : Stelle) (tag : Datum) : Bool :=
  match s with
  | .gericht | .finanzstrafbehoerde | .organAbgabenbehoerde | .sicherheitsdienst => true
  | .staatsanwaltschaft => seit .novelle2011 tag
  | .bundesfinanzgericht => seit .bundesfinanzgericht2014 tag
  | .andere => false

/-- § 14 Abs 3: Ist die Amtshandlung eine Verfolgungshandlung? `erkennbar`: nach außen erkennbar; `gegenVerdaechtigen`: gegen eine bestimmte Person als Verdächtigen, Beschuldigten oder Angeklagten. Zuständigkeit, Erfolg und Kenntnis der
    Person sind nach dem Text unerheblich und deshalb keine Eingaben. Vor dem 1. Jänner 1986 `offen`. -/
def istVerfolgungshandlung (tag : Datum) (s : Stelle) (erkennbar gegenVerdaechtigen : Wertung) : Wertung :=
  if Datum.lt tag ⟨1986, 1, 1⟩ then .offen else Wertung.und (ofBool (s.genannt tag)) (Wertung.und erkennbar gegenVerdaechtigen)

/-- Grenztage der genannten Stellen und jede Voraussetzung für sich. -/
theorem verfolgungshandlung_fassungen :
    istVerfolgungshandlung ⟨2011, 1, 1⟩ .staatsanwaltschaft .ja .ja = .ja ∧ istVerfolgungshandlung ⟨2010, 12, 31⟩ .staatsanwaltschaft .ja .ja = .nein ∧
    istVerfolgungshandlung ⟨2014, 1, 1⟩ .bundesfinanzgericht .ja .ja = .ja ∧ istVerfolgungshandlung ⟨2013, 12, 31⟩ .bundesfinanzgericht .ja .ja = .nein ∧
    istVerfolgungshandlung ⟨2026, 12, 23⟩ .finanzstrafbehoerde .ja .ja = .ja ∧ istVerfolgungshandlung ⟨2026, 12, 23⟩ .finanzstrafbehoerde .nein .ja = .nein ∧
    istVerfolgungshandlung ⟨2026, 12, 23⟩ .gericht .ja .ja = .ja ∧ istVerfolgungshandlung ⟨2026, 12, 23⟩ .sicherheitsdienst .ja .ja = .ja ∧
    istVerfolgungshandlung ⟨2026, 12, 23⟩ .organAbgabenbehoerde .ja .ja = .ja ∧ istVerfolgungshandlung ⟨2026, 12, 23⟩ .andere .ja .ja = .nein ∧
    istVerfolgungshandlung ⟨2026, 12, 23⟩ .gericht .ja .offen = .offen ∧
    istVerfolgungshandlung ⟨1986, 1, 1⟩ .gericht .ja .ja = .ja ∧ istVerfolgungshandlung ⟨1985, 12, 31⟩ .gericht .ja .ja = .offen := by
  decide +kernel

/-- OGH RS0120544: Bei der Betriebsprüfung fehlt der Verdacht gegen eine bestimmte Person; keine Verfolgungshandlung, auch wenn die Prüfung nach außen erkennbar ist. -/
theorem betriebspruefung_keine_verfolgungshandlung : istVerfolgungshandlung ⟨2026, 12, 23⟩ .organAbgabenbehoerde .ja .nein = .nein := by
  decide +kernel

/-! ## Rücktritt (§ 14 Abs 1 und 2) -/

/-- Was ein Beteiligter nach dem Beginn des Versuchs getan hat und was ihm entgegensteht. -/
structure Ruecktritt where
  /-- An der Tat sind mehrere beteiligt. -/
  mehrere : Bool
  /-- Der Versuch ist beendet: Zum Erfolg braucht es keine weitere Handlung des Täters (VwGH 93/14/0178). -/
  beendet : Bool
  /-- Er gibt die Ausführung auf. -/
  aufgegeben : Bool
  /-- Er verhindert die Ausführung. -/
  verhindert : Bool
  /-- Er wendet den Erfolg ab. -/
  erfolgAbgewendet : Bool
  /-- Der Versuch war schon fehlgeschlagen. -/
  fehlgeschlagen : Wertung
  /-- Abs 1 Satz 2: Betretung auf frischer Tat. -/
  frischeTat : Bool
  /-- Abs 2 lit a: Eine Verfolgungshandlung war gesetzt. -/
  verfolgungGesetzt : Bool
  /-- Abs 2 lit a: ... und das war dem Täter, einem anderen Beteiligten oder einem Hehler bekannt. -/
  verfolgungBekannt : Bool
  /-- Abs 2 lit b: Im Zollverfahren war schon eine Erklärung über die Waren abgegeben. -/
  zollerklaerungAbgegeben : Bool
  deriving DecidableEq, Repr

/-- Musterfall: Ein Alleintäter hat den Versuch begonnen und noch nichts weiter getan; nichts steht dem Rücktritt entgegen. -/
def musterRuecktritt : Ruecktritt := ⟨false, false, false, false, false, .nein, false, false, false, false⟩

/-- § 14 Abs 1 Satz 1: Liegt eine der drei Rücktrittshandlungen vor? Aufgeben genügt nur dem Alleintäter und nur, solange der Versuch nicht beendet ist. -/
def ruecktrittshandlung (r : Ruecktritt) : Bool := (!r.mehrere && !r.beendet && r.aufgegeben) || (r.mehrere && r.verhindert) || r.erfolgAbgewendet

/-- § 14 Abs 1 Satz 2 und Abs 2: Schließt etwas die Straffreiheit aus? -/
def gesperrt (r : Ruecktritt) : Bool := r.frischeTat || (r.verfolgungGesetzt && r.verfolgungBekannt) || r.zollerklaerungAbgegeben

/-- § 14: Ist der Täter vom Versuch strafbefreiend zurückgetreten? -/
def zurueckgetreten (r : Ruecktritt) : Wertung := if ruecktrittshandlung r && !gesperrt r then Wertung.nicht r.fehlgeschlagen else .nein

/-- Die drei Wege des Rücktritts: Der Alleintäter kann aufgeben; bei mehreren genügt das nicht, wohl aber Verhindern; den Erfolg abwenden hilft jedem. Nach dem Fehlschlag hilft nichts. -/
theorem ruecktritt_faelle :
    zurueckgetreten { musterRuecktritt with aufgegeben := true } = .ja ∧ zurueckgetreten { musterRuecktritt with mehrere := true, aufgegeben := true } = .nein ∧ zurueckgetreten { musterRuecktritt with mehrere := true, verhindert := true } = .ja ∧
    zurueckgetreten { musterRuecktritt with verhindert := true } = .nein ∧ zurueckgetreten { musterRuecktritt with mehrere := true, erfolgAbgewendet := true } = .ja ∧ zurueckgetreten { musterRuecktritt with beendet := true, erfolgAbgewendet := true } = .ja ∧
    zurueckgetreten musterRuecktritt = .nein ∧ zurueckgetreten { musterRuecktritt with aufgegeben := true, fehlgeschlagen := .ja } = .nein ∧ zurueckgetreten { musterRuecktritt with aufgegeben := true, fehlgeschlagen := .offen } = .offen := by
  decide

/-- Jede Sperre für sich; eine Verfolgungshandlung, die niemandem bekannt ist, sperrt nicht. -/
theorem ruecktritt_sperren :
    zurueckgetreten { musterRuecktritt with aufgegeben := true, frischeTat := true } = .nein ∧ zurueckgetreten { musterRuecktritt with aufgegeben := true, zollerklaerungAbgegeben := true } = .nein ∧
    zurueckgetreten { musterRuecktritt with aufgegeben := true, verfolgungGesetzt := true, verfolgungBekannt := true } = .nein ∧ zurueckgetreten { musterRuecktritt with aufgegeben := true, verfolgungGesetzt := true } = .ja ∧
    zurueckgetreten { musterRuecktritt with aufgegeben := true, verfolgungBekannt := true } = .ja := by
  decide

/-- **VwGH 93/14/0178:** Mit der eingereichten unrichtigen Erklärung ist der Versuch beendet. Nichts weiter zu tun, ist kein Rücktritt; die Berichtigung vor dem Bescheid schon, solange die Behörde den Fehler nicht erkannt hat. -/
theorem eingereichte_erklaerung :
    zurueckgetreten { musterRuecktritt with beendet := true, aufgegeben := true } = .nein ∧ zurueckgetreten { musterRuecktritt with beendet := true, erfolgAbgewendet := true } = .ja ∧
    zurueckgetreten { musterRuecktritt with beendet := true, erfolgAbgewendet := true, fehlgeschlagen := .ja } = .nein := by
  decide

/-! ## Ist der Versuch strafbar? (§§ 13, 14) -/

/-- § 13 mit § 14: Ist der Beteiligte wegen des Versuchs strafbar? Nur bei Vorsatz und einer der Ausführung unmittelbar vorangehenden Handlung; nicht, wenn die Vollendung unter keinen Umständen möglich war (Abs 3) oder er zurückgetreten ist. -/
def versuchStrafbar (schuld : Schuldform) (unmittelbarVorangehend : Wertung) (untauglich : Wertung) (r : Ruecktritt) : Wertung :=
  if schuld.istVorsatz then Wertung.und unmittelbarVorangehend (Wertung.und (Wertung.nicht untauglich) (Wertung.nicht (zurueckgetreten r))) else .nein

/-- Jede Voraussetzung für sich, auch offene Wertungen. -/
theorem versuch_strafbar_faelle :
    versuchStrafbar .vorsatz .ja .nein musterRuecktritt = .ja ∧ versuchStrafbar .wissentlich .ja .nein musterRuecktritt = .ja ∧ versuchStrafbar .grobFahrlaessig .ja .nein musterRuecktritt = .nein ∧
    versuchStrafbar .vorsatz .nein .nein musterRuecktritt = .nein ∧ versuchStrafbar .vorsatz .ja .ja musterRuecktritt = .nein ∧ versuchStrafbar .vorsatz .ja .nein { musterRuecktritt with aufgegeben := true } = .nein ∧
    versuchStrafbar .vorsatz .ja .offen musterRuecktritt = .offen ∧ versuchStrafbar .vorsatz .offen .nein musterRuecktritt = .offen ∧ versuchStrafbar .vorsatz .ja .offen { musterRuecktritt with aufgegeben := true } = .nein := by
  decide

/-- **Satz (Verbindung zu §§ 33, 34):** Ist der Versuch einer Abgabenhinterziehung nach dem Tatbestandsmodul gegeben, so ist er hier strafbar, wenn er tauglich war und der Täter nicht zurückgetreten ist. `Tatbestand.ergebnis` prüft § 13
    Abs 3 und § 14 nicht. -/
theorem hinterziehungsversuch_strafbar (t : Tatbestand.Tat) (h : Tatbestand.ergebnis t = .hinterziehungsversuch) (r : Ruecktritt) :
    versuchStrafbar t.schuld (ofBool t.unmittelbarAngesetzt) .nein r = Wertung.nicht (zurueckgetreten r) := by
  obtain ⟨w, p, s, b, u⟩ := t
  cases hz : zurueckgetreten r <;> revert h <;> cases w <;> cases p <;> cases s <;> cases b <;> cases u <;>
    simp [Tatbestand.ergebnis, Tatbestand.Weg.istAbs2, Schuldform.istVorsatz, versuchStrafbar, hz, ofBool, Wertung.und, Wertung.nicht]

/-- **Satz (Verbindung zum StGB):** Sind alle Wertungen entschieden, stimmt das Ergebnis mit `StGB.AllgemeinerTeil.pruefeVersuch` überein, wenn man dort den Rücktritt nach § 14 FinStrG einsetzt. Der Aufbau ist derselbe, verschieden sind nur
    die Voraussetzungen des Rücktritts. -/
theorem versuch_wie_stgb_aufbau (s : Schuldform) (nah untauglich : Bool) (r : Ruecktritt) (hr : zurueckgetreten r ≠ .offen) :
    versuchStrafbar s (ofBool nah) (ofBool untauglich) r = .ja ↔
      StGB.AllgemeinerTeil.pruefeVersuch
        { vorsaetzlich := s.istVorsatz, ausfuehrungsnah := nah, vollendet := false, absolutUntauglich := untauglich, fehlgeschlagen := false,
          freiwilligerRuecktritt := decide (zurueckgetreten r = .ja) } = .strafbarVersuch := by
  cases hz : zurueckgetreten r <;> simp_all <;> cases s <;> cases nah <;> cases untauglich <;>
    simp [versuchStrafbar, hz, Schuldform.istVorsatz, ofBool, Wertung.und, Wertung.nicht, StGB.AllgemeinerTeil.pruefeVersuch]

/-- **Befund (§ 14 Abs 2 lit a gegen § 29 Abs 3 lit a):** Eine Verfolgungshandlung am Tag 100, von der auf der Täterseite niemand weiß: Der Rücktritt am Tag 110 befreit noch, die Selbstanzeige am Tag 110 nicht mehr. -/
theorem verfolgung_unbekannt_ruecktritt_ja_selbstanzeige_nein :
    zurueckgetreten { musterRuecktritt with beendet := true, erfolgAbgewendet := true, verfolgungGesetzt := true } = .ja ∧
    Selbstanzeige.ergebnis { einlangen := 110, verfolgungshandlung := some 100, schuld := .vorsatz } = .nichtStraffrei .verfolgungshandlungGesetzt := by
  decide

end AustrianLawLean.FinStrG.Versuch
