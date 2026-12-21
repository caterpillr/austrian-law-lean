import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.NachtraeglicheStrafmilderung

/-!
# Verfahren bei der Ausschließung vom Wahlrecht (§ 446a StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 446a (`NOR40250247`).

Das Modul rechnet, **in welcher Form über die Ausschließung vom Wahlrecht entschieden wird** (Abs 1 Satz 1: im Strafurteil), **wer die Entscheidung anfechten kann** (Abs 1 Satz 2: sie steht dem Ausspruch über die Strafe gleich, Berufung zugunsten und zum Nachteil des Verurteilten) und **was bei nachträglichen Umständen gilt** (Abs 2: Vorgehen nach § 410). Brücken: Die Berufung rechnet wie die Strafberufung (`RechtsmittelBerechtigte.berufungsausspruch`, `RechtsmittelBerechtigte.berufungWegenStrafe`, `berufung_wie_strafausspruch`); das Vorgehen nach § 410 leitet das Gericht wie dort auf Antrag oder von Amts wegen ein (`NachtraeglicheStrafmilderung.einleitungZulaessig`, `einleitungNachParagraph410`).

Zitate:
* **§ 446a StPO:**
  * § 446a Abs 1 Satz 1: „Über die Ausschließung vom Wahlrecht (§ 22 der Nationalrats-Wahlordnung 1992 – NRWO, BGBl. Nr. 471 und § 3 des Europa-Wählerevidenzgesetzes – EuWEG, BGBl. Nr. 118/1996) ist im Strafurteil zu entscheiden.“
  * § 446a Abs 1 Satz 2: „Die Entscheidung steht dem Ausspruch über die Strafe gleich und kann zugunsten und zum Nachteil des Verurteilten mit Berufung angefochten werden.“
  * § 446a Abs 2: „Wenn nachträglich Umstände eintreten oder bekannt werden, bei deren Vorliegen im Zeitpunkt des Urteils kein Ausspruch nach Abs. 1 gefällt worden wäre, so ist nach § 410 vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text): § 446a: 0. Es gibt keine Rechtssätze zu dieser Bestimmung. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚im Strafurteil zu entscheiden‘ (Abs 1 Satz 1):** Die Form im Strafurteil ist die vorgeschriebene; eine andere Form (etwa ein eigener Beschluss) ist nicht geregelt; für nachträgliche Umstände verweist Abs 2 auf § 410.
* **‚steht dem Ausspruch über die Strafe gleich‘:** gleich behandelt wird die Berufung (Freispruch ohne Strafe: keine Berufung; Privatbeteiligter nicht berechtigt); ob die Gleichstellung darüber hinaus wirkt, sagt der Text nicht.

## Befunde

* **Form und Berufung (`wahlrecht_beispiele`, `berufung_wie_strafausspruch`):** im Strafurteil; die Berufung wie gegen den Strafausspruch, der Privatbeteiligte nie.
* **Nachträgliche Umstände (`wahlrecht_beispiele`):** Vorgehen nach § 410, wenn Umstände nachträglich eintreten oder bekannt werden, bei deren Vorliegen kein Ausspruch gefällt worden wäre.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen). Der Inhalt der Ausschließung (§ 22 NRWO, § 3 EuWEG) ist nicht gerechnet.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 4 Mutanten, 4 gültig, 3 getötet, 1 überlebt, 0 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.und` in `vorgehenNach410` (gleichwertig). Keine Sätze ohne brechenden Mutanten (0 von 2); für `formDerEntscheidung` hat das Werkzeug keinen gültigen Mutanten, ein Mutant von Hand (Ergebnis `besteht` gegen `nichtGeregelt` getauscht) wurde getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-17.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt der Ausschließung vom Wahlrecht (§ 22 NRWO, § 3 EuWEG) und die Voraussetzungen des § 410.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 446a StPO, § 410 StPO, § 283 StPO | `wahlrecht_beispiele`, `berufung_wie_strafausspruch`

namespace AustrianLawLean.StPO.AusschliessungWahlrecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.NachtraeglicheStrafmilderung (Einleitung einleitungZulaessig)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber berufungsausspruch berufungWegenStrafe Urteilsausspruch)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- In welcher Form über die Ausschließung vom Wahlrecht entschieden wird. -/
inductive Entscheidungsform where
  /-- Im Strafurteil. -/
  | imStrafurteil
  /-- Mit einem eigenen Beschluss, außerhalb des Strafurteils. -/
  | eigenerBeschluss
  deriving DecidableEq, Repr

/-- § 446a Abs 1 Satz 1: Über die Ausschließung vom Wahlrecht ist im Strafurteil zu entscheiden. Die Entscheidung im Strafurteil ist die vorgeschriebene Form (`besteht`); für einen eigenen Beschluss sagt der Satz nichts (`nichtGeregelt`): Abs 2 lässt für nachträgliche Umstände ausdrücklich das Vorgehen nach § 410 zu.
    * @key p446a/abs1/satz1 -/
def formDerEntscheidung (f : Entscheidungsform) : Ausgang :=
  match f with
  | .imStrafurteil => .besteht
  | .eigenerBeschluss => .nichtGeregelt

/-- § 446a Abs 1 Satz 2: Die Entscheidung über die Ausschließung steht dem Ausspruch über die Strafe gleich und kann zugunsten und zum Nachteil des Verurteilten mit Berufung angefochten werden. Sie wird deshalb wie der Ausspruch über die Strafe behandelt: Gegen einen Freispruch gibt es keine Berufung (`berufungsausspruch` für die Strafe ist `ausgeschlossen`), sonst entscheidet, wer wegen der Strafe zur Berufung berechtigt ist (`berufungWegenStrafe`): der Privatbeteiligte nicht.
    * @key p446a/abs1/satz2 -/
def berufungGegenAusschliessung (b : Rechtsmittelwerber) (u : Urteilsart) : Ausgang :=
  if berufungsausspruch .strafe u = .ausgeschlossen then .ausgeschlossen else berufungWegenStrafe b

/-- Die Berufung gegen die Ausschließung besteht nur, wo auch die Berufung wegen der Strafe besteht; der Privatbeteiligte hat sie nie. -/
theorem berufung_wie_strafausspruch (b : Rechtsmittelwerber) (u : Urteilsart) :
    (berufungGegenAusschliessung b u = .besteht → berufungsausspruch .strafe u = .besteht ∧ berufungWegenStrafe b = .besteht) ∧
    berufungGegenAusschliessung .privatbeteiligter u = .ausgeschlossen := by
  cases b <;> cases u <;> decide

/-- § 446a Abs 2: Treten nachträglich Umstände ein oder werden sie bekannt, bei deren Vorliegen im Zeitpunkt des Urteils kein Ausspruch nach Abs 1 gefällt worden wäre, ist nach § 410 vorzugehen (`besteht`). Dass kein Ausspruch gefällt worden wäre, ist eine Wertung; fehlt es, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p446a/abs2 -/
def vorgehenNach410 (umstaendeNachtraeglichEingetretenOderBekannt keinAusspruchWaereGefaellt : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und umstaendeNachtraeglichEingetretenOderBekannt keinAusspruchWaereGefaellt)

/-- Das Vorgehen nach § 410 leitet das Gericht auf Antrag oder von Amts wegen ein (`NachtraeglicheStrafmilderung.einleitungZulaessig`, § 410 Abs 1 Satz 1), wenn nach Abs 2 nach § 410 vorzugehen ist; andernfalls sagt § 446a nichts. -/
def einleitungNachParagraph410 (vorgehen : Ausgang) (e : Einleitung) : Ausgang :=
  if vorgehen = .besteht then einleitungZulaessig e else .nichtGeregelt

/-- Beispiele zu § 446a: Die Entscheidung im Strafurteil; die Berufung (Staatsanwaltschaft, Privatankläger und Angeklagter ja, Privatbeteiligter nie, nicht gegen Freispruch); das Vorgehen nach § 410 bei nachträglichen Umständen und seine Einleitung. -/
theorem wahlrecht_beispiele :
    formDerEntscheidung .imStrafurteil = .besteht ∧ formDerEntscheidung .eigenerBeschluss = .nichtGeregelt ∧
    berufungGegenAusschliessung .angeklagter .schuldspruch = .besteht ∧ berufungGegenAusschliessung .staatsanwaltschaft .schuldspruch = .besteht ∧
    berufungGegenAusschliessung .privatanklaeger .schuldspruch = .besteht ∧ berufungGegenAusschliessung .privatbeteiligter .schuldspruch = .ausgeschlossen ∧
    berufungGegenAusschliessung .angeklagter .freispruch = .ausgeschlossen ∧
    vorgehenNach410 .ja .ja = .besteht ∧ vorgehenNach410 .ja .nein = .nichtGeregelt ∧ vorgehenNach410 .nein .ja = .nichtGeregelt ∧
    vorgehenNach410 .ja .offen = .offen ∧
    einleitungNachParagraph410 .besteht .aufAntrag = .besteht ∧ einleitungNachParagraph410 .besteht .vonAmtsWegen = .besteht ∧
    einleitungNachParagraph410 .besteht .andere = .nichtGeregelt ∧ einleitungNachParagraph410 .nichtGeregelt .aufAntrag = .nichtGeregelt := by decide

end AustrianLawLean.StPO.AusschliessungWahlrecht
