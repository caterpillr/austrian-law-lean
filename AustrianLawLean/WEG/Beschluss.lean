/-!
# Beschlüsse der Eigentümergemeinschaft (§ 24 Abs 4 WEG 2002)

Fassung: RIS, geltende Fassung am 3. Dezember 2026, NOR40240614 (in Kraft seit 1. Juli 2022).

§ 24 Abs 4 WEG 2002: „Für die Mehrheit der Stimmen der Wohnungseigentümer ist entweder die Mehrheit
aller Miteigentumsanteile oder die Mehrheit von zwei Dritteln der abgegebenen Stimmen, ebenfalls
berechnet nach dem Verhältnis der Miteigentumsanteile, erforderlich. Im zweitgenannten Fall muss die
Mehrheit überdies zumindest ein Drittel aller Miteigentumsanteile erreichen. Bei Stimmengleichheit kann
jeder Wohnungseigentümer die nach pflichtgemäßem Ermessen zu treffende Entscheidung des Gerichts
beantragen. Wer den Wohnungseigentümern einen Vorschlag für einen Beschluss zur Abstimmung unterbreitet,
hat darin über die gesetzlichen Regelungen über die Stimmenmehrheit zu informieren und darauf
hinzuweisen, dass demnach ein auch mehrheitliches Unterbleiben der Stimmabgabe eine wirksame
Beschlussfassung nicht jedenfalls verhindert.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Modell

Stimmen werden nach Miteigentumsanteilen gezählt, als ganze Zahlen (etwa Nutzwerte): `gesamt` sind alle
Anteile, `ja` und `nein` die Anteile, die so abgestimmt haben. Der Rest hat nicht abgestimmt.

## Befunde

* Zwei Wege zum Ja: Die Mehrheit aller Anteile, oder zwei Drittel der abgegebenen Stimmen, die zugleich
  ein Drittel aller Anteile sind. Keiner der beiden Wege umfasst den anderen (`beide_wege_noetig`).
* Das Drittel aller Anteile ist die Untergrenze für jeden Beschluss (`mindestens_ein_drittel`), und es
  reicht auch, wenn sonst niemand abstimmt (`ein_drittel_reicht`). Davor warnt der letzte Satz:
  Wegbleiben verhindert keinen Beschluss.
* Wer dagegen ist, muss Nein stimmen. Nicht abzustimmen kann den Beschluss durchgehen lassen, den ein
  Nein verhindert hätte (`nein_statt_schweigen`).
* Mehr Ja schadet nie: Wechselt jemand von Nein oder vom Nichtabstimmen zu Ja, bleibt ein gefasster
  Beschluss gefasst (`mehr_ja_schadet_nie`, `nein_zu_ja_schadet_nie`).
* Ein Antrag und sein Gegenteil können nie beide beschlossen werden (`nie_beides`): Die zwei Wege
  widersprechen einander nicht.
* Stimmengleichheit öffnet den Weg zum Gericht, ein knapper Vorsprung der Ja-Stimmen nicht: Bei 45 zu 44
  (von 100 Anteilen) ist der Antrag abgelehnt, bei 45 zu 45 kann das Gericht entscheiden. Eine
  zusätzliche Nein-Stimme kann also die Chance auf einen Beschluss erhöhen (`ein_nein_mehr_oeffnet_gericht`).
* Vergleich mit Art 44 B-VG (Verfassungsgesetze): Dort verlangt das Gesetz die Anwesenheit der Hälfte der
  Mitglieder und zwei Drittel der abgegebenen Stimmen, aber kein Mindestmaß an Ja-Stimmen. Das WEG
  verlangt statt der Anwesenheit ein Drittel aller Anteile als Ja (siehe `Fragen`).

## Nicht modelliert

* „Mehrheit“ heißt im Modell „mehr als die Hälfte“, „Mehrheit von zwei Dritteln“ heißt „mindestens zwei
  Drittel“. „Stimmengleichheit“ heißt: gleich viele Anteile Ja und Nein, und mindestens eine Stimme.
* Die Entscheidung des Gerichts bei Stimmengleichheit (Ermessen), die Gelegenheit zur Äußerung für alle
  (Abs 1), Vertretung (Abs 2), Stimmrechtsausschluss bei Befangenheit (Abs 3; ob die Anteile des
  Ausgeschlossenen dann bei „allen Miteigentumsanteilen“ mitzählen, sagt der Text nicht), Bekanntmachung
  und Anfechtung (Abs 5, 6), Einstimmigkeit und Sonderregeln anderer Bestimmungen, die
  Eigentümerpartnerschaft (§ 13).
* Die Information über die Mehrheitsregeln im Beschlussvorschlag (letzter Satz) ist eine Pflicht des
  Vorschlagenden, ihre Verletzung ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEG.Beschluss

/-- Erster Weg: die Mehrheit aller Miteigentumsanteile. -/
def mehrheitAller (gesamt ja : Nat) : Bool := gesamt < 2 * ja

/-- Zweiter Weg: zwei Drittel der abgegebenen Stimmen, und diese Mehrheit erreicht zumindest ein
    Drittel aller Miteigentumsanteile. -/
def zweiDrittel (gesamt ja nein : Nat) : Bool := 2 * (ja + nein) ≤ 3 * ja && gesamt ≤ 3 * ja

/-- Der Beschluss ist gefasst, wenn einer der beiden Wege trägt. -/
def beschlossen (gesamt ja nein : Nat) : Bool := mehrheitAller gesamt ja || zweiDrittel gesamt ja nein

/-- Wie eine Abstimmung ausgeht. -/
inductive Ergebnis
  | beschlossen
  /-- Stimmengleichheit: Jeder Wohnungseigentümer kann die Entscheidung des Gerichts beantragen. -/
  | gericht
  | abgelehnt
  deriving DecidableEq, Repr

def ergebnis (gesamt ja nein : Nat) : Ergebnis :=
  if beschlossen gesamt ja nein then .beschlossen
  else if ja = nein ∧ 0 < ja then .gericht
  else .abgelehnt

/-- Keiner der beiden Wege umfasst den anderen: 51 zu 49 trägt nur über die Mehrheit aller Anteile,
    34 zu 0 nur über die zwei Drittel der abgegebenen Stimmen. -/
theorem beide_wege_noetig :
    mehrheitAller 100 51 = true ∧ zweiDrittel 100 51 49 = false ∧
    zweiDrittel 100 34 0 = true ∧ mehrheitAller 100 34 = false := by decide

/-- Kein Beschluss mit weniger als einem Drittel aller Anteile als Ja. -/
theorem mindestens_ein_drittel (g j n : Nat) (h : beschlossen g j n = true) : g ≤ 3 * j := by
  simp [beschlossen, mehrheitAller, zweiDrittel] at h
  omega

/-- Ein Drittel aller Anteile (aufgerundet) als Ja reicht, wenn niemand sonst abstimmt. -/
theorem ein_drittel_reicht (g : Nat) : beschlossen g ((g + 2) / 3) 0 = true := by
  simp [beschlossen, zweiDrittel]
  omega

/-- Wer dagegen ist, muss Nein stimmen: 40 Ja, 10 Nein, 50 stimmen nicht ab: beschlossen. Stimmen
    die 50 mit Nein: abgelehnt. -/
theorem nein_statt_schweigen : beschlossen 100 40 10 = true ∧ beschlossen 100 40 60 = false := by
  decide

/-- Wer nicht abgestimmt hat und nun Ja stimmt, kann einen gefassten Beschluss nicht kippen. -/
theorem mehr_ja_schadet_nie (g j n : Nat) (h : beschlossen g j n = true) :
    beschlossen g (j + 1) n = true := by
  simp [beschlossen, mehrheitAller, zweiDrittel] at *
  omega

/-- Ebenso, wer von Nein zu Ja wechselt. -/
theorem nein_zu_ja_schadet_nie (g j n : Nat) (h : beschlossen g j (n + 1) = true) :
    beschlossen g (j + 1) n = true := by
  simp [beschlossen, mehrheitAller, zweiDrittel] at *
  omega

/-- Ein Antrag und sein Gegenteil (Ja und Nein vertauscht) werden nie beide beschlossen. -/
theorem nie_beides (g j n : Nat) (hg : 0 < g) (hs : j + n ≤ g) :
    ¬ (beschlossen g j n = true ∧ beschlossen g n j = true) := by
  simp [beschlossen, mehrheitAller, zweiDrittel]
  omega

/-- 45 zu 44 ist abgelehnt, 45 zu 45 geht zum Gericht. -/
theorem ein_nein_mehr_oeffnet_gericht :
    ergebnis 100 45 44 = .abgelehnt ∧ ergebnis 100 45 45 = .gericht := by decide

/-- Bei Stimmengleichheit ist nie schon beschlossen (wenn es überhaupt Anteile gibt). -/
theorem gleichstand_nie_beschlossen (g j : Nat) (hg : 0 < g) (hs : j + j ≤ g) :
    beschlossen g j j = false := by
  simp [beschlossen, mehrheitAller, zweiDrittel]
  omega

end AustrianLawLean.WEG.Beschluss
