import AustrianLawLean.APSG.Kuendigungsschutz

/-!
# Fristenhemmung und Wiederantritt der Arbeit (§§ 6, 7 APSG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. APSG § 6 (`NOR40047444`), § 7
(`NOR12115415`).

Zitate:
* **§ 6 Abs 1 APSG:** „Durch die Leistung des Präsenz- oder Ausbildungs- oder Zivildienst wird der Lauf
  folgender Fristen gehemmt: 1. Fristen für die Geltendmachung von Ansprüchen aus dem Arbeitsverhältnis,
  die auf Gesetz, Normen der kollektiven Rechtsgestaltung oder Einzelvertrag beruhen, 2. die Frist für
  die Weiterverwendung von ausgelernten Lehrlingen […] sowie 3. die Kündigungsfrist bei Kündigung durch
  den Arbeitgeber, die im Zeitpunkt der Erlassung des Einberufungsbefehles, der allgemeinen
  Bekanntmachung der Einberufung oder der Zustellung des Zuweisungsbescheides bereits läuft, wenn der
  Arbeitnehmer seiner Mitteilungspflicht gemäß § 5 Abs. 1 spätestens innerhalb von 14 Tagen oder
  unverzüglich nach Wegfall eines über diese Frist hinaus andauernden Hinderungsgrundes nachkommt.“
* **§ 6 Abs 2 APSG:** „Eine Hemmung der Kündigungsfrist gemäß Abs. 1 Z 3 tritt nicht ein, wenn das
  Gericht auf Grund einer Klage des Arbeitgebers das Vorliegen eines der in § 14 Abs. 1 Z 1 genannten
  Gründe feststellt.“
* **§ 6 Abs 3 APSG:** „Die Hemmung beginnt mit dem Tag, für den der Arbeitnehmer zur Leistung des
  Präsenz- oder Ausbildungs- oder Zivildienstes einberufen (zugewiesen) ist und endet mit dem Tag der
  Entlassung aus dem Präsenz- oder Ausbildungs- oder Zivildienst, bei einem Präsenzdienst als
  Zeitsoldat gemäß § 23 WG 2001 mit dem Ende des Kündigungs- und Entlassungsschutzes gemäß § 13 Abs.
  1.“
* **§ 7 Abs 1 APSG:** „Tritt der Arbeitnehmer aus seinem Verschulden die Arbeit nicht innerhalb von
  sechs Werktagen nach seiner Entlassung aus dem Präsenz- oder Ausbildungs- oder Zivildienst an, so
  stellt dies einen Entlassungsgrund im Sinne des § 15 Z 2 dar.“
* **§ 7 Abs 2 APSG:** „Ist der Arbeitnehmer am rechtzeitigen Wiederantritt der Arbeit aus Gründen, die
  nicht von ihm zu vertreten sind, gehindert, so hat er dies dem Arbeitgeber unter Angabe des Grundes ab
  Kenntnis unverzüglich bekanntzugeben. Nach Wegfall des Hinderungsgrundes ist die Arbeit am
  nächstfolgenden Tag, an dem im Betrieb gearbeitet wird, anzutreten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "APSG §6"` beim OGH (Justiz, 1 Treffer).
* **OGH RS0126744** (8ObS7/10b, `ECLI:AT:OGH0002:2011:RS0126744`): „Die durch § 6 Abs 1 Z 1 APSG
  bewirkte Fortlaufhemmung der Frist zur Geltendmachung von Ansprüchen aus dem Arbeitsverhältnis hat auch
  im Anwendungsbereich des § 3a Abs 1 Satz 2 IESG zu gelten.“ (IESG nicht modelliert.) Zu § 7 APSG: keine
  Rechtsprechung abgefragt (nur § 6 und §§ 12, 13 abgefragt, siehe `Kuendigungsschutz`).

## Befunde

* **Die Kündigungsfrist wird um die Dienstdauer gestreckt (`hemmung_verlaengert_um_dienstdauer`),
  nie verkürzt (`hemmung_nie_frueher`).** Läuft eine Kündigungsfrist bis 31. Oktober und beginnt der
  Grundwehrdienst am 1. Juli für sechs Monate, endet sie erst 184 Tage später (`kuendigungsfrist_beispiel`).
* **Ohne rechtzeitige Mitteilung keine Hemmung der Kündigungsfrist
  (`ohne_mitteilung_keine_hemmung`),** aber die Fristen für die Geltendmachung von Ansprüchen werden in
  jedem Fall gehemmt (`anspruchsfrist_immer_gehemmt`): Das Gesetz knüpft nur Z 3 an die Mitteilung.
* **Wer nach der Entlassung schuldhaft länger als sechs Werktage wegbleibt, gibt dem Arbeitgeber einen
  Entlassungsgrund (`wiederantritt_sechs_werktage`),** wer nichts dafür kann, nie
  (`unverschuldet_kein_entlassungsgrund`). Der Entlassungsgrund heißt nicht, dass die Entlassung
  wirksam ist (Voraussetzungen und Verfahren nicht modelliert).

**Annahmen:** (1) Die Hemmung zählt die Tage vom Beginn bis zur Entlassung, beide mitgezählt, und
verlängert das Fristende um diese Zahl (der Fristenlauf selbst wird nicht tageweise nachgebildet).
(2) Wenn die Kündigungsfrist vor dem Dienstbeginn endet, ist nichts zu hemmen. (3) Die
Werktage nach der Entlassung zählt der Aufrufer.

## Nicht modelliert

* Die Weiterverwendungsfrist ausgelernter Lehrlinge (Z 2), die Sonderregel für Zeitsoldaten (Abs 3
  letzter Halbsatz), das Hinderungsgrund-Verfahren (§ 5 Abs 2, § 7 Abs 2 Satz 2), die Fortzahlung des
  Entgelts bei Verhinderung (§ 7 Abs 3) und Urlaub (§ 9 ff).
* Das Verfahren zur Feststellung der Gründe nach § 14 Abs 1 Z 1 (Abs 2): hier nur als Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.APSG.Fristen

open Grundlagen

/-- § 6 Abs 3: Die Hemmung dauert vom Beginn bis zum Tag der Entlassung, beide mitgezählt (Annahme 1):
    so viele Tage verlängert sie eine Frist. -/
def hemmungTage (beginn ende : Datum) : Nat := Datum.toTag ende + 1 - Datum.toTag beginn

/-- § 6 Abs 1: Neues Ende einer gehemmten Frist (als Tageszahl). Endet die Frist vor dem Dienstbeginn,
    bleibt sie; sonst verlängert sie sich um die Dauer der Hemmung. -/
def gehemmtesEnde (fristEnde : Nat) (beginn ende : Datum) : Nat :=
  if fristEnde < Datum.toTag beginn then fristEnde else fristEnde + hemmungTage beginn ende

/-- § 6 Abs 1 Z 1: Fristen für die Geltendmachung von Ansprüchen werden in jedem Fall gehemmt. -/
def anspruchsfristEnde (fristEnde : Nat) (beginn ende : Datum) : Nat := gehemmtesEnde fristEnde beginn ende

/-- Voraussetzungen der Hemmung der Kündigungsfrist (§ 6 Abs 1 Z 3 und Abs 2). -/
structure Kuendigung where
  /-- Ende der Kündigungsfrist (Tageszahl) ohne Hemmung. -/
  fristEnde : Nat
  /-- Die Kündigungsfrist lief im Zeitpunkt der Erlassung des Einberufungsbefehls bereits. -/
  fristLief : Bool
  /-- Tage zwischen Erlassung und der Mitteilung des Arbeitnehmers nach § 5 Abs 1. -/
  mitteilungNachTagen : Nat
  /-- Ein Hinderungsgrund dauerte über 14 Tage hinaus an und die Mitteilung kam unverzüglich nach
      seinem Wegfall. -/
  mitteilungNachHinderung : Bool := false
  /-- § 6 Abs 2: Das Gericht stellte auf Klage des Arbeitgebers einen Grund nach § 14 Abs 1 Z 1
      fest. -/
  gerichtStelltGrundFest : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 3 und Abs 2: Wird die Kündigungsfrist gehemmt? -/
def kuendigungsfristGehemmt (k : Kuendigung) : Bool :=
  k.fristLief && (decide (k.mitteilungNachTagen ≤ 14) || k.mitteilungNachHinderung) &&
    !k.gerichtStelltGrundFest

/-- § 6 Abs 1 Z 3, Abs 3: Ende der Kündigungsfrist (Tageszahl) bei einem Dienst von `beginn` bis
    `ende`. -/
def kuendigungsfristEnde (k : Kuendigung) (beginn ende : Datum) : Nat :=
  if kuendigungsfristGehemmt k then gehemmtesEnde k.fristEnde beginn ende else k.fristEnde

/-- § 7 Abs 1 und 2: Ein Entlassungsgrund nach § 15 Z 2 liegt vor, wenn der Arbeitnehmer aus seinem
    Verschulden die Arbeit nicht innerhalb von sechs Werktagen nach der Entlassung antritt. -/
def wiederantrittEntlassungsgrund (werktageNachEntlassung : Nat) (verschuldet : Bool) : Bool :=
  verschuldet && decide (6 < werktageNachEntlassung)

/-- Eine laufende Kündigungsfrist bis 31. Oktober 2027; Grundwehrdienst vom 1. Juli bis 31. Dezember
    2027 (184 Tage). -/
def beispielKuendigung : Kuendigung :=
  { fristEnde := Datum.toTag ⟨2027, 10, 31⟩, fristLief := true, mitteilungNachTagen := 3 }

/-- Befund: Die Kündigungsfrist endet erst 184 Tage später (Tag nach dem Dienst gerechnet). -/
theorem kuendigungsfrist_beispiel :
    kuendigungsfristEnde beispielKuendigung ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = Datum.toTag ⟨2027, 10, 31⟩ + 184 ∧
    kuendigungsfristEnde { beispielKuendigung with mitteilungNachTagen := 15 } ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩
      = Datum.toTag ⟨2027, 10, 31⟩ ∧
    kuendigungsfristEnde { beispielKuendigung with gerichtStelltGrundFest := true } ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩
      = Datum.toTag ⟨2027, 10, 31⟩ ∧
    kuendigungsfristEnde { beispielKuendigung with fristEnde := Datum.toTag ⟨2027, 6, 30⟩ } ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩
      = Datum.toTag ⟨2027, 6, 30⟩ := by
  decide

/-- Befund: Eine gehemmte Frist verlängert sich um genau die Dienstdauer, wenn sie nicht vor dem
    Dienstbeginn endet. -/
theorem hemmung_verlaengert_um_dienstdauer (fristEnde : Nat) (beginn ende : Datum)
    (h : Datum.toTag beginn ≤ fristEnde) :
    gehemmtesEnde fristEnde beginn ende = fristEnde + hemmungTage beginn ende := by
  have : ¬ fristEnde < Datum.toTag beginn := Nat.not_lt.mpr h
  simp [gehemmtesEnde, this]

/-- Befund: Die Hemmung verkürzt eine Frist nie. -/
theorem hemmung_nie_frueher (k : Kuendigung) (beginn ende : Datum) :
    k.fristEnde ≤ kuendigungsfristEnde k beginn ende := by
  unfold kuendigungsfristEnde gehemmtesEnde
  split
  · split <;> omega
  · exact Nat.le_refl _

/-- Befund: Ohne Mitteilung binnen 14 Tagen (und ohne Hinderungsgrund) wird die Kündigungsfrist nicht
    gehemmt. -/
theorem ohne_mitteilung_keine_hemmung (k : Kuendigung) (h : 14 < k.mitteilungNachTagen)
    (hh : k.mitteilungNachHinderung = false) (beginn ende : Datum) :
    kuendigungsfristEnde k beginn ende = k.fristEnde := by
  have : ¬ k.mitteilungNachTagen ≤ 14 := Nat.not_le.mpr h
  simp [kuendigungsfristEnde, kuendigungsfristGehemmt, this, hh]

/-- Befund: Die Fristen für Ansprüche aus dem Arbeitsverhältnis sind nicht an eine Mitteilung geknüpft:
    eine Frist, die nach dem Dienstbeginn endet, endet um die Dienstdauer später. -/
theorem anspruchsfrist_immer_gehemmt (fristEnde : Nat) (beginn ende : Datum) (h : Datum.toTag beginn ≤ fristEnde) :
    anspruchsfristEnde fristEnde beginn ende = fristEnde + hemmungTage beginn ende :=
  hemmung_verlaengert_um_dienstdauer fristEnde beginn ende h

/-- Befund: Mehr als sechs Werktage nach der Entlassung schuldhaft weggeblieben: Entlassungsgrund. Bei
    genau sechs Werktagen noch nicht; unverschuldet nie. -/
theorem wiederantritt_sechs_werktage :
    wiederantrittEntlassungsgrund 7 true = true ∧ wiederantrittEntlassungsgrund 6 true = false ∧
    wiederantrittEntlassungsgrund 7 false = false := by
  decide

/-- Befund: Wer an der Rückkehr unverschuldet gehindert ist, gibt nie einen Entlassungsgrund. -/
theorem unverschuldet_kein_entlassungsgrund (w : Nat) : wiederantrittEntlassungsgrund w false = false := by
  simp [wiederantrittEntlassungsgrund]

end AustrianLawLean.APSG.Fristen
