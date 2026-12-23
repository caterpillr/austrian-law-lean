import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Heimrecht.Rueckfrist

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Anzeigen, Untersagungsfrist, Betriebserlaubnis und Strafen (§ 22, § 23, § 31 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: § 22 `LWI40005175`, § 23 `LWI40005176`,
§ 31 `LWI40005184`. Die Übergangsbestimmungen (§ 32) und das Inkrafttreten (§ 33 Abs 1: drei Monate nach der Kundmachung) sind
nicht gerechnet; keines der Ergebnisse dieses Moduls hängt an ihnen (Annahme 5).

Zitate (wörtlich nach dem RIS-Text):
* **§ 22 Abs 1 WWPG:** „Der Heimträger hat die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes, sonstige wesentliche Änderungen wie insbesondere Änderung des Leistungsangebotes und die Einstellung des Betriebes spätestens drei Monate vor der beabsichtigten Maßnahme dem Magistrat unter Anschluss der erforderlichen Unterlagen schriftlich anzuzeigen.“
* **§ 22 Abs 6 WWPG:** „Im Fall der Anzeige der Aufnahme, der Erweiterung, der wesentlichen Einschränkung des Betriebes oder der sonstigen wesentlichen Änderung hat der Magistrat binnen drei Monaten ab Einlangen der Anzeige und der vollständigen Unterlagen die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung zu untersagen, wenn durch den Betrieb oder Weiterbetrieb des Heimes die Bestimmungen dieses Gesetzes oder die Bestimmungen der Verordnung gemäß § 30 nicht eingehalten werden.“
* **§ 22 Abs 7 WWPG:** „Untersagt der Magistrat nicht binnen drei Monaten ab Einlangen der Anzeige und der vollständigen Unterlagen die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung oder erklärt der Magistrat schriftlich schon vor Ablauf der Frist, dass die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung nicht untersagt wird, darf der Betrieb aufgenommen oder weitergeführt werden.“
* **§ 22 Abs 4 WWPG:** „Im Fall der Einstellung oder der wesentlichen Einschränkung des Betriebes hat der Heimträger dem Magistrat spätestens drei Monate vor der beabsichtigten Einstellung oder Einschränkung des Betriebes schriftlich anzuzeigen, wie die weitere Betreuung und Pflege der Bewohner erfolgt.“
* **§ 23 Abs 1 WWPG:** „Jede beabsichtigte Änderung des Heimträgers ist dem Magistrat spätestens drei Monate vor der Änderung schriftlich durch den bisherigen und den neuen Heimträger anzuzeigen.“
* **§ 23 Abs 2 WWPG (Satz 1 und die beiden Gründe):** „Im Fall der Anzeige der Änderung des Heimträgers hat der Magistrat binnen drei Monaten ab Einlangen der Anzeige und der vollständigen Unterlagen die Änderung des Heimträgers zu untersagen, wenn:“ und als Gründe in der Aufzählung: „der neue Heimträger oder die für ihn handelnde Person nicht verlässlich ist“ sowie „der neue Heimträger kein Eigentumsrecht oder sonstiges Recht zur Benützung des Heimes hat“.
* **§ 31 Abs 1 und 2 WWPG:** „Eine Verwaltungsübertretung begeht und ist vom Magistrat mit einer Geldstrafe bis zu 20 000 Euro … zu bestrafen, wer: …“ und „… mit einer Geldstrafe bis zu 10 000 Euro … zu bestrafen, wer: …“ (die Tatbestände: Anzeigepflichten nach § 22 Abs. 1 bis 3, § 23 Abs. 1 oder § 32 Abs. 2 oder 5 verletzt, Abs 2).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Monatsfristen rechnet das Modell mit `Datum.plusMonate` (Monatsende: Klemmregel). Die Dreimonatsfrist der Untersagung
    beginnt mit dem späteren der beiden Tage „Einlangen der Anzeige“ und „vollständige Unterlagen“ (`fristbeginn`).
(2) Der Rahmen der Verschiebung eines Fristendes auf einen freien Tag ist im Text nicht geregelt (Parameter `Regel`); ohne
    Verschiebung und nach § 33 Abs 2 AVG gerechnet, ist das Ende offen, wo beide auseinandergehen (`untersagungsEndeOffen`).
    Die Anzeigefristen sind zurückberechnet (`Heimrecht/Rueckfrist`).
(3) § 23 Abs 2 nennt zwei Gründe. Der RIS-Text zeigt die Verbindung der beiden Gründe nicht; das Modell rechnet beide Lesarten
    (‚oder‘ und ‚und‘) und stellt den Unterschied fest. Das ist eine Wortlautfrage ohne eigenen Rechtssatz, keine Entscheidung.
(4) Das Ergebnis einer Anzeige der Aufnahme, Erweiterung, wesentlichen Einschränkung oder sonstigen wesentlichen Änderung ist
    nach § 22 Abs 7 ausdrücklich eine Erlaubnis („darf der Betrieb aufgenommen oder weitergeführt werden“). Vor Ablauf der Frist
    ohne Erklärung sagt der Text nichts; das ist `nichtGeregelt`, nie „verboten“ und nie „erlaubt“. Abs 7 nennt die Einstellung und
    den Trägerwechsel nicht: Für beide gibt es keine Erlaubnis nach Fristablauf (`nichtGeregelt`). Untersagen kann der Magistrat den
    Trägerwechsel nach § 23 Abs 2; für die Einstellung nennt weder § 22 Abs 5 noch Abs 6 noch § 23 Abs 2 eine Untersagung, das
    Modell liest eine eingegebene Untersagung dort nicht (`nichtGeregelt`). Die Anzeigefrist des Abs 1 (spätestens drei Monate vor
    der Maßnahme, Strafe nach § 31 Abs 2 Z 4) ist davon getrennt (`anzeigeRechtzeitig`). Liegen eine Erklärung vor Ablauf und eine
    Untersagung vor, sagt der Text nicht, was vorgeht: Abs 7 nennt die Erklärung als eigenen Grund der Erlaubnis; ab ihrem Tag ist
    die Antwort offen (Lesart).
(5) Ein Heim, das beim Inkrafttreten bestand, kann nach § 32 Abs 9 jederzeit untersagt werden, wenn die Anzeige des
    Weiterbetriebs unterblieben ist. Die Funktionen fragen nur nach der Untersagung der angezeigten Maßnahme.

## Rechtsprechung

Rechtsprechung zu § 22, § 23 und § 31 WWPG nicht abgefragt.

## Befunde

* **Die Erlaubnis nach Ablauf der Frist ist ausdrücklich (`betrieb_nach_ablauf_erlaubt`):** § 22 Abs 7 WWPG spricht die Erlaubnis für die Aufnahme, die Erweiterung, die wesentliche Einschränkung und die sonstige wesentliche Änderung aus.
* **Für Einstellung und Trägerwechsel spricht § 22 Abs 7 nichts aus (`einstellung_traegerwechsel_nie_erlaubt`).** Vor Ablauf ohne Erklärung sagt § 22 Abs 7 nichts (`betrieb_vor_ablauf_nicht_geregelt`; die Anzeigefrist des Abs 1 bleibt daneben); eine Erklärung erlaubt ab ihrem Tag (`erklaerung_frueh`). Endet die Frist an Fronleichnam,
  ist der Werktag danach offen (`betrieb_fronleichnam_offen`).
* **Die Frist beginnt mit dem späteren Tag (Annahme 1, `fristbeginn_spaeter`).**
* **§ 23 Abs 2: zwei Lesarten, die zu verschiedenen Ergebnissen führen (`traegerwechsel_lesarten`).** Der RIS-Text verbindet die beiden Gründe nicht sichtbar. Das ist eine Wortlautfrage ohne eigenen Rechtssatz und steht als offen in den Fragen (`traegerwechselUntersagen`).
* **Höchstbeträge: 10 000 Euro für Anzeigepflichten, 20 000 Euro für die Missachtung einer Untersagung oder eines Mangels (`wwpg_strafrahmen_hoechstens`).**

## Nicht modelliert

Die Ersatzfreiheitsstrafen nach § 31 Abs 1 und 2, die Subsidiarität nach § 31 Abs 3 (gerichtlich strafbare Tat), die übrigen Tatbestände des § 31 Abs 1 (Z 1, 2 und 6) und
2 (Z 1 bis 3 und 5 bis 8), der Verfall nach § 31 Abs 4, die Unterlagen nach § 22 Abs 2 und 3 (Aufzählung; sie gehen in „vollständige Unterlagen“ ein), die Untersagung nach fruchtlosem Ablauf der Frist für Unterlagen (§ 22 Abs 5), die Aufträge nach § 22 Abs 8, die Modelle nach § 24, die Aufsicht nach § 28 (nur der Mangel nach Abs 4 als Tatbestand des § 31), die Übergangsbestimmungen des § 32 (Weiterbetrieb bestehender Heime, Untersagung nach Abs 3, 6 und 9) und das Inkrafttreten (§ 33) als Text ohne Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 Abs 1, 4, 6, 7, § 23 Abs 1 und 2, § 31 Abs 1 und 2 WWPG (Landesrecht Wien) | `wwpg_anzeige_monatsende`, `betrieb_nach_ablauf_erlaubt`, `einstellung_traegerwechsel_nie_erlaubt`, `betrieb_fronleichnam_offen`, `erklaerung_frueh`, `betrieb_vor_ablauf_nicht_geregelt`, `fristbeginn_spaeter`, `traegerwechsel_lesarten`, `wwpg_strafrahmen_hoechstens`

namespace AustrianLawLean.WrWWPG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar)
open AustrianLawLean.Heimrecht.Rueckfrist (rechtzeitig)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-! ## Anzeigefrist (§ 22 Abs 1 und 4, § 23 Abs 1) -/

/-- § 22 Abs 1, Abs 4 und § 23 Abs 1: Die Anzeige ist „spätestens drei Monate vor“ der Maßnahme zu erstatten, zurückberechnet
    (Annahmen 1 und 2). -/
def anzeigeRechtzeitig (anzeige massnahme : Datum) : Wertung :=
  rechtzeitig (monateZurueck massnahme 3).toTag anzeige.toTag (decide ((anzeige.plusMonate 3).toTag ≤ massnahme.toTag))

/-- § 23 Abs 1: Die Änderung des Heimträgers ist „durch den bisherigen und den neuen Heimträger“ anzuzeigen; beide Anzeigen müssen
    rechtzeitig sein (eine gemeinsame Anzeige hat für beide denselben Tag). -/
def anzeigeTraegerwechselRechtzeitig (bisher neu massnahme : Datum) : Wertung :=
  und (anzeigeRechtzeitig bisher massnahme) (anzeigeRechtzeitig neu massnahme)

/-- **Monatsende:** Für eine Maßnahme am 28. Februar 2027 ist eine Anzeige am 30. November 2026 offen (vorwärts reicht sie, rückwärts
    wäre der 28. November der letzte Tag), eine am 27. November 2026 rechtzeitig, eine am 1. Dezember 2026 verspätet. Zeigt nur
    einer der beiden Heimträger rechtzeitig an, genügt das beim Trägerwechsel nicht. Der 28. November 2026 ist ein Samstag, eine
    Anzeige an diesem Tag ist darum offen. -/
theorem wwpg_anzeige_monatsende :
    anzeigeRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .offen ∧
      anzeigeRechtzeitig ⟨2026, 11, 28⟩ ⟨2027, 2, 28⟩ = .offen ∧
      anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2027, 2, 28⟩ = .ja ∧
      anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2027, 2, 28⟩ = .nein ∧
      anzeigeTraegerwechselRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 1⟩ ⟨2027, 2, 28⟩ = .nein := by
  decide +kernel

/-! ## Untersagungsfrist (§ 22 Abs 6 und 7, § 23 Abs 2) -/

/-- Der Beginn der Dreimonatsfrist: der spätere Tag von „Einlangen der Anzeige“ und „vollständige Unterlagen“ (Annahme 1). -/
def fristbeginn (einlangen vollstaendig : Datum) : Datum :=
  if einlangen.toTag ≤ vollstaendig.toTag then vollstaendig else einlangen

/-- **Der spätere Tag zählt:** Liegen Einlangen und vollständige Unterlagen auseinander, beginnt die Frist am späteren der beiden Tage,
    gleich in welcher Reihenfolge sie eingehen. -/
theorem fristbeginn_spaeter :
    fristbeginn ⟨2026, 3, 4⟩ ⟨2026, 3, 9⟩ = ⟨2026, 3, 9⟩ ∧ fristbeginn ⟨2026, 3, 9⟩ ⟨2026, 3, 4⟩ = ⟨2026, 3, 9⟩ := by
  decide

/-- Das Ende der Untersagungsfrist: drei Monate nach dem Fristbeginn, rechnerisch, mit der Regel `r` für freie Tage (Annahme 2). -/
def untersagungsEnde (r : Regel) (einlangen vollstaendig : Datum) : Ende :=
  r.ende (argKalender .offen) ((fristbeginn einlangen vollstaendig).plusMonate 3).toTag

/-- Das Ende ohne Verschiebung und nach § 33 Abs 2 AVG; gehen sie auseinander, ist es offen (Annahme 2). -/
def untersagungsEndeOffen (einlangen vollstaendig : Datum) : Ende :=
  let a := untersagungsEnde .keine einlangen vollstaendig
  let b := untersagungsEnde .avg33 einlangen vollstaendig
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- Die Arten der Maßnahmen, die § 22 Abs 1 und § 23 Abs 1 anzuzeigen verlangen. -/
inductive Massnahme where
  /-- § 22 Abs 1: Aufnahme des Betriebes. -/
  | aufnahme
  /-- § 22 Abs 1: Erweiterung. -/
  | erweiterung
  /-- § 22 Abs 1: wesentliche Einschränkung des Betriebes. -/
  | wesentlicheEinschraenkung
  /-- § 22 Abs 1: sonstige wesentliche Änderung. -/
  | sonstigeAenderung
  /-- § 22 Abs 1: Einstellung des Betriebes; § 22 Abs 7 nennt sie nicht. -/
  | einstellung
  /-- § 23 Abs 1: Änderung des Heimträgers; § 22 Abs 7 nennt sie nicht. -/
  | traegerwechsel
  deriving DecidableEq, Repr

/-- Der Ausgang der Anzeige für eine Maßnahme am Tag `tag`, nach § 22 Abs 7. -/
inductive Betrieb where
  /-- Der Betrieb darf aufgenommen oder weitergeführt werden (§ 22 Abs 7). -/
  | erlaubt
  /-- Die Maßnahme ist untersagt (§ 22 Abs 6, beim Trägerwechsel § 23 Abs 2). -/
  | untersagt
  /-- Der Text sagt nichts: vor Ablauf der Frist ohne Erklärung, und immer bei Einstellung und Trägerwechsel ohne Untersagung
      (Annahme 4). -/
  | nichtGeregelt
  /-- Das Ende der Frist ist offen (Annahme 2) und der Tag liegt dazwischen, oder Erklärung und Untersagung liegen beide vor
      (Annahme 4). -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Betrieb := Verfeinerbar.flach .offen

/-- § 22 Abs 7 (Aufnahme, Erweiterung, wesentliche Einschränkung, sonstige wesentliche Änderung): Ist die Maßnahme untersagt (Tatsache
    innerhalb der Frist), gilt `untersagt`. Ist eine schriftliche Erklärung „schon vor Ablauf der Frist“ ergangen (`erklaertAm`: ihr
    Tag), darf der Betrieb ab diesem Tag; gibt es daneben eine Untersagung, ist das Ergebnis offen (Annahme 4). Nach Ablauf der Frist
    ohne Untersagung darf er ebenso. Vor dem Ablauf ohne Erklärung sagt Abs 7 nichts. -/
def betriebDarfAbs7 (e : Ende) (untersagt : Bool) (erklaertAm : Option Nat) (tag : Nat) : Betrieb :=
  if untersagt then (if erklaertAm.any (fun d => decide (d ≤ tag)) then .offen else .untersagt)
  else if erklaertAm.any (fun d => decide (d ≤ tag)) then .erlaubt
  else if tag ≤ e.frueh then .nichtGeregelt
  else if e.spaet < tag then .erlaubt
  else .offen

/-- Die Antwort nach Art der Maßnahme: die vier in § 22 Abs 7 genannten nach `betriebDarfAbs7`; beim Trägerwechsel gibt es nur die
    Untersagung nach § 23 Abs 2 oder nichts, bei der Einstellung nichts (Annahme 4). -/
def betriebDarf (m : Massnahme) (e : Ende) (untersagt : Bool) (erklaertAm : Option Nat) (tag : Nat) : Betrieb :=
  match m with
  | .einstellung => .nichtGeregelt
  | .traegerwechsel => if untersagt then .untersagt else .nichtGeregelt
  | .aufnahme | .erweiterung | .wesentlicheEinschraenkung | .sonstigeAenderung => betriebDarfAbs7 e untersagt erklaertAm tag

/-- **Einstellung und Trägerwechsel:** Nie eine Erlaubnis, weder nach Ablauf noch nach einer Erklärung. Untersagt wird nur der
    Trägerwechsel (§ 23 Abs 2). -/
theorem einstellung_traegerwechsel_nie_erlaubt (e : Ende) (u : Bool) (erk : Option Nat) (tag : Nat) :
    betriebDarf .einstellung e u erk tag = .nichtGeregelt ∧ betriebDarf .traegerwechsel e u erk tag ≠ .erlaubt ∧
      betriebDarf .traegerwechsel e false erk tag = .nichtGeregelt ∧ betriebDarf .traegerwechsel e true erk tag = .untersagt := by
  cases u <;> simp [betriebDarf]

/-- **Die vier in § 22 Abs 7 genannten Maßnahmen:** Nach Ablauf der Frist ohne Untersagung ist jede erlaubt. -/
theorem abs7_massnahmen_erlaubt :
    betriebDarf .aufnahme (.am 10) false none 11 = .erlaubt ∧ betriebDarf .erweiterung (.am 10) false none 11 = .erlaubt ∧
      betriebDarf .wesentlicheEinschraenkung (.am 10) false none 11 = .erlaubt ∧
      betriebDarf .sonstigeAenderung (.am 10) false none 11 = .erlaubt := by
  decide

/-- **Nach Ablauf erlaubt:** Ist die Frist abgelaufen, ohne dass untersagt wurde, darf der Betrieb (Beispiel: Anzeige und
    vollständige Unterlagen am 4. März 2026; am 6. Juni 2026 darf er unter beiden Rahmen). -/
theorem betrieb_nach_ablauf_erlaubt :
    betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false none (⟨2026, 6, 6⟩ : Datum).toTag = .erlaubt := by
  decide +kernel

/-- **Fronleichnam:** Drei Monate nach dem 4. März 2026 ist der 4. Juni 2026, ein Feiertag. Ohne Verschiebung endet die Frist dort,
    nach § 33 Abs 2 AVG am 5. Juni; ob der Betrieb am 5. Juni aufgenommen werden darf, ist offen. -/
theorem betrieb_fronleichnam_offen :
    untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ = .offen (⟨2026, 6, 4⟩ : Datum).toTag (⟨2026, 6, 5⟩ : Datum).toTag ∧
      betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false none (⟨2026, 6, 5⟩ : Datum).toTag = .offen := by
  decide +kernel

/-- **Erklärung vor Ablauf:** Eine schriftliche Erklärung vom 20. März 2026 erlaubt den Betrieb ab diesem Tag, nicht schon davor. -/
theorem erklaerung_frueh :
    betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false (some (⟨2026, 3, 20⟩ : Datum).toTag)
        (⟨2026, 3, 20⟩ : Datum).toTag = .erlaubt ∧
      betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false (some (⟨2026, 3, 20⟩ : Datum).toTag)
        (⟨2026, 3, 19⟩ : Datum).toTag = .nichtGeregelt := by
  decide +kernel

/-- **Monotonie (Schnittstelle für Offen-Ausgänge):** Steht das Ende der Frist fest (`d` zwischen den beiden offenen Tagen), ändert sich
    kein schon entschiedener Ausgang. -/
theorem betrieb_verfeinert (m : Massnahme) (f s d tag : Nat) (u : Bool) (erk : Option Nat) (h1 : f ≤ d) (h2 : d ≤ s) :
    Verfeinerbar.Verfeinert (betriebDarf m (.offen f s) u erk tag) (betriebDarf m (.am d) u erk tag) := by
  have abs7 : Verfeinerbar.Verfeinert (betriebDarfAbs7 (.offen f s) u erk tag) (betriebDarfAbs7 (.am d) u erk tag) := by
    show betriebDarfAbs7 (.offen f s) u erk tag = .offen ∨ betriebDarfAbs7 (.offen f s) u erk tag = betriebDarfAbs7 (.am d) u erk tag
    cases u
    · cases hx : erk.any (fun x => decide (x ≤ tag))
      · by_cases a : tag ≤ f
        · have b : tag ≤ d := Nat.le_trans a h1
          right; simp [betriebDarfAbs7, hx, Ende.frueh, a, b]
        · by_cases c : s < tag
          · have e : d < tag := Nat.lt_of_le_of_lt h2 c
            have e' : ¬ tag ≤ d := Nat.not_le_of_lt e
            right; simp [betriebDarfAbs7, hx, Ende.frueh, Ende.spaet, a, c, e, e']
          · left; simp [betriebDarfAbs7, hx, Ende.frueh, Ende.spaet, a, c]
      · right; simp [betriebDarfAbs7, hx]
    · right; simp [betriebDarfAbs7]
  cases m
  case einstellung => exact Or.inr rfl
  case traegerwechsel => exact Or.inr rfl
  all_goals exact abs7

example : Verfeinerbar.Verfeinert (betriebDarf .aufnahme (.offen 10 12) false none 13) (betriebDarf .aufnahme (.am 11) false none 13) :=
  betrieb_verfeinert .aufnahme 10 12 11 13 false none (by decide) (by decide)

/-- **Vor Ablauf ohne Erklärung:** § 22 Abs 7 sagt nichts, ausdrücklich erlaubt ist der Betrieb dann nicht (anders als nach Ablauf). -/
theorem betrieb_vor_ablauf_nicht_geregelt :
    betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false none (⟨2026, 4, 1⟩ : Datum).toTag = .nichtGeregelt := by
  decide +kernel

/-- Ausgewiesen (entfaltet die Definition): Ohne Erklärung bleibt eine Untersagung bestehen, auch nach dem Ablauf. -/
theorem untersagt_bleibt (e : Ende) (tag : Nat) : betriebDarf .aufnahme e true none tag = .untersagt := by
  simp [betriebDarf, betriebDarfAbs7]

/-- **Erklärung und Untersagung:** Ab dem Tag der Erklärung ist offen, was vorgeht (Annahme 4). -/
theorem erklaerung_und_untersagung_offen (e : Ende) (d tag : Nat) (h : d ≤ tag) :
    betriebDarf .aufnahme e true (some d) tag = .offen := by
  simp [betriebDarf, betriebDarfAbs7, h]

/-! ## Die beiden Lesarten des § 23 Abs 2 (Annahme 3) -/

/-- `verlaesslich` meint „der neue Heimträger oder die für ihn handelnde Person“ (Z 1).
    Lesart ‚oder‘: Der Wechsel ist zu untersagen, wenn der neue Träger nicht verlässlich ist oder kein Recht am Heim hat. -/
def traegerwechselUntersagenOder (verlaesslich eigentumsrecht : Wertung) : Wertung :=
  oder (nicht verlaesslich) (nicht eigentumsrecht)

/-- Lesart ‚und‘: Die Pflicht zur Untersagung besteht erst, wenn beides zutrifft. -/
def traegerwechselUntersagenUnd (verlaesslich eigentumsrecht : Wertung) : Wertung :=
  und (nicht verlaesslich) (nicht eigentumsrecht)

/-- § 23 Abs 2: Besteht die Pflicht zur Untersagung? Wo beide Lesarten dasselbe ergeben, steht es fest, sonst ist es offen.
    `nein` heißt nur: keine Pflicht nach Abs 2. -/
def traegerwechselUntersagen (verlaesslich eigentumsrecht : Wertung) : Wertung :=
  if traegerwechselUntersagenOder verlaesslich eigentumsrecht = traegerwechselUntersagenUnd verlaesslich eigentumsrecht then
    traegerwechselUntersagenOder verlaesslich eigentumsrecht
  else .offen

/-- **Die Lesarten unterscheiden sich:** Ist der neue Träger nicht verlässlich, hat aber ein Recht am Heim, untersagt die ‚oder‘-Lesart
    und die ‚und‘-Lesart nicht. Der Text entscheidet das nicht; das Modell zeigt nur den Unterschied. -/
theorem traegerwechsel_lesarten :
    traegerwechselUntersagenOder .nein .ja = .ja ∧ traegerwechselUntersagenUnd .nein .ja = .nein ∧
      traegerwechselUntersagen .nein .ja = .offen ∧ traegerwechselUntersagen .ja .ja = .nein ∧
      traegerwechselUntersagen .nein .nein = .ja := by
  decide

/-! ## Strafen (§ 31) -/

/-- Die Verwaltungsübertretungen, die diese Teilmenge des § 31 erfasst. -/
inductive Uebertretung where
  /-- § 31 Abs 2: Anzeigepflichten nach § 22 Abs 1 bis 3, § 23 Abs 1 oder § 32 Abs 2 oder 5 verletzt. -/
  | anzeigepflicht
  /-- § 31 Abs 1: eine anzeigepflichtige Maßnahme trotz rechtskräftiger Untersagung vorgenommen. -/
  | trotzUntersagung
  /-- § 31 Abs 1 Z 4: ein Heim trotz rechtskräftiger Untersagung betrieben. -/
  | heimTrotzUntersagung
  /-- § 31 Abs 1: einen Mangel nicht innerhalb der nach § 28 Abs 4 gesetzten Frist behoben. -/
  | mangelNichtBehoben

/-- Der Höchstbetrag der Geldstrafe in Euro („bis zu“, keine Mindeststrafe). -/
def hoechstbetragEuro : Uebertretung → Nat
  | .anzeigepflicht => 10000
  | .trotzUntersagung => 20000
  | .heimTrotzUntersagung => 20000
  | .mangelNichtBehoben => 20000

/-- **Strafrahmen:** Keine der erfassten Übertretungen ist höher bedroht als die Maßnahme trotz Untersagung (20 000 Euro), und die
    Verletzung einer Anzeigepflicht ist niedriger bedroht. -/
theorem wwpg_strafrahmen_hoechstens :
    (∀ u, hoechstbetragEuro u ≤ hoechstbetragEuro .trotzUntersagung) ∧
      hoechstbetragEuro .anzeigepflicht < hoechstbetragEuro .trotzUntersagung := by
  exact ⟨fun u => by cases u <;> decide, by decide⟩

/-- Ausgewiesen (entfaltet die Definition): die Höchstbeträge der erfassten Übertretungen. -/
theorem wwpg_hoechstbetraege :
    hoechstbetragEuro .anzeigepflicht = 10000 ∧ hoechstbetragEuro .trotzUntersagung = 20000 ∧
      hoechstbetragEuro .heimTrotzUntersagung = 20000 ∧ hoechstbetragEuro .mangelNichtBehoben = 20000 := by decide

end AustrianLawLean.WrWWPG.Anzeige
