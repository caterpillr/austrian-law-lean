import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Tierärztinnen und Tierärzte: Befugnis, Eintragung und Fristen (§§ 5, 6, 9, 10 TÄG)

Fassung: RIS, Tierärztegesetz (TÄG, Gesetzesnummer 20011642, BGBl. I Nr. 171/2021, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 16. Dezember 2026, CC BY 4.0. Dokumentnummern: § 5 (`NOR40256772`),
§ 6 (`NOR40243913`), § 9 (`NOR40243915`), § 10 (`NOR40237531`), § 11 (`NOR40237532`).

Zitate (wörtlich, Auszug):
* **§ 5 Abs 1 TÄG:** „Der tierärztliche Beruf darf in Österreich nur ausgeübt werden, wenn 1. ein Berufssitz oder Dienstort im
  Inland vorliegt oder eine grenzüberschreitende Tätigkeit im Rahmen der Dienstleistungsfreiheit (§ 7) erbracht wird und 2. die
  Eintragung in die Tierärzteliste, welche von der Kammer im übertragenen Wirkungsbereich geführt wird, erfolgt ist.“
* **§ 5 Abs 2 TÄG:** „Für die Eintragung in die Tierärzteliste bedarf es des Nachweises der allgemeinen Erfordernisse und der
  besonderen Erfordernisse (§ 6) […].“
* **§ 6 Abs 1 TÄG:** „Allgemeine Erfordernisse im Sinne des § 5 Abs. 2 sind: 1. die Handlungsfähigkeit in allen Belangen im
  Hinblick auf die Berufsausübung; 2. ein rechtmäßiger Aufenthalt im gesamten Bundesgebiet, mit dem das Recht auf Ausübung einer
  selbständigen oder unselbständigen Erwerbstätigkeit verbunden ist; 3. die ausreichende Kenntnis der deutschen Sprache.“
* **§ 6 Abs 2 TÄG:** „Besondere Erfordernisse im Sinne des § 5 Abs. 2 sind: 1. ein an der Veterinärmedizinischen Universität Wien
  abgeschlossenes Diplomstudium der Studienrichtung Veterinärmedizin oder ein […] nostrifizierter ausländischer Studienabschluss
  oder ein gemäß der Richtlinie 2005/36/EG gleichwertiger Ausbildungsnachweis […]; 2. der Nachweis der Vertrauenswürdigkeit im
  Hinblick auf die Berufsausübung durch Vorlage einer Strafregisterbescheinigung […] sowie einer Bescheinigung der zuständigen
  Behörde des Heimat- oder Herkunftsstaates, dass der Person die Ausübung des tierärztlichen Berufes weder vorübergehend noch
  endgültig untersagt wurde.“
* **§ 9 Abs 4 TÄG:** „Ein Antrag auf Eintragung in die Tierärzteliste ist von der Kammer längstens binnen drei Wochen zu erledigen.
  Abweichend davon ist über einen Antrag auf Gewährung eines partiellen Zugangs zu einer tierärztlichen Tätigkeit gemäß § 6 Abs. 3a
  längstens binnen vier Monaten zu entscheiden.“
* **§ 9 Abs 6 TÄG:** „Freiberuflich selbständige Tierärztinnen und Tierärzte haben ihre Niederlassung bei der nach dem Berufssitz
  zuständigen Bezirksverwaltungsbehörde binnen zwei Wochen nach Erhalt des Tierärzteausweises zu melden.“
* **§ 10 Abs 2 TÄG** (Satz 1): „Ist bei einer in die Tierärzteliste eingetragenen Person eines der allgemeinen oder besonderen
  Erfordernisse für die Berufsausübung (§ 6) nicht mehr gegeben, so ist die Befugnis zur Ausübung des tierärztlichen Berufes von der
  Kammer nach Anhören des Betroffenen durch Bescheid für erloschen zu erklären.“
* **§ 11 Abs 1 TÄG:** „Die Befugnis zur Ausübung des tierärztlichen Berufes ruht auf Grund: 1. eines dauernden oder zeitweiligen
  Verzichtes der Tierärztin oder des Tierarztes oder 2. eines rechtskräftigen Erkenntnisses der Disziplinarkommission […].“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Tierärztegesetz" --gericht Vwgh --text` (0 Treffer). Eine Rechtsprechung zu den hier modellierten
Bestimmungen ist im RIS nicht gefunden; die Modelle folgen dem Wortlaut.

## Befunde

* **Ohne Eintragung keine Befugnis (`ohne_eintragung_nicht_befugt`):** Wer alle Erfordernisse erfüllt, aber noch nicht in der
  Tierärzteliste steht, darf nach § 5 Abs 1 Z 2 den Beruf nicht ausüben. Das Modell sagt dann `nichtBefugt`, nicht „befugt“ und nicht
  „offen“, gleich welche Wertung die Sprachkenntnis hat (`ohne_eintragung_egal_wie_deutsch`).
* **Die Sprachkenntnis ist eine Wertung (`offen_nur_bei_offener_wertung`):** „Ausreichende Kenntnis der deutschen Sprache“ (§ 6
  Abs 1 Z 3) entscheidet das Modell nicht. Nur wenn alle Tatsachen feststehen, die Eintragung erfolgt ist und die Sprachkenntnis
  offen bleibt, ist das Ergebnis offen.
* **Offen ist monoton (`ergebnis_monoton`):** Wird eine Wertung verfeinert, verfeinert sich das Ergebnis; ein Ergebnis, das bei
  `offen` schon feststeht, ändert sich bei keiner Entscheidung der Wertung. `ergebnis_verschieden_ja_nein`: Bei erfüllten Tatsachen und
  Eintragung unterscheiden sich `ja` und `nein` (`befugt` gegen `nichtBefugt`). Das ist kein Satz `Exakt` im Sinne der Schnittstelle.
* **Fristen (§ 9 Abs 4 und 6):** Die Kammer hat drei Wochen für die Eintragung; für den partiellen Zugang vier Monate. Freiberufliche
  Tierärztinnen und Tierärzte melden ihre Niederlassung binnen zwei Wochen nach dem Tierärzteausweis. Die Wochen zählen als Tage
  (`Datum.plusTage` mit 21 beziehungsweise 14), die Monate als Monatsfrist mit Klemmregel (`Datum.plusMonate`); beide Grenzen sind am
  letzten Tag und am ersten Tag danach belegt (Lesart, Annahme 3).

**Annahmen:** (1) Die Tatsachen (Handlungsfähigkeit, Aufenthaltsrecht, Studium, Nachweis der Vertrauenswürdigkeit, Berufssitz im
Inland, Eintragung) werden als feststehend eingegeben; das Modell prüft sie nicht. (2) Die „Lesart“ ist, dass die Sprachkenntnis
eine Wertung ist, die das Modell nicht entscheidet. (3) Lesart: Der Tag des Eingangs wird nicht mitgezählt (Ende = Eingang plus 21 Tage), weil § 9 Abs 4 den Fristbeginn nicht
nennt; die Wochen zählen als 21 beziehungsweise 14 Tage, die Monate kalendarisch wie `Datum.plusMonate` es tut.
Ein Ergebnis `nichtBefugt` heißt im Augenblick nicht befugt, nicht Verbot; die Befugnis kann nach Eintragung entstehen.

## Nicht modelliert

* Das Verfahren der Kammer (§§ 8, 9 Abs 1 bis 3, 9 Abs 5 bis 8, Bescheid, Beschwerde), der Tierärzteausweis und die Bescheinigung
  nach § 9 Abs 7.
* Die Berufsqualifikationen nach § 6 Abs 2 Z 1 und Abs 3 (EWR, Richtlinie 2005/36/EG) und der partielle Berufszugang nach
  § 6 Abs 3a im Einzelnen; hier nur als Wahrheitswert „Eintragung erfolgt“.
* Die grenzüberschreitende Dienstleistung nach § 7 und die Ausnahmen des § 5 Abs 3 (universitäres Personal, Austauschprogramme).
  Für eine Person nach § 7 Abs 1 liefert das Modell `nichtBefugt`, obwohl die Tätigkeit zulässig sein kann.
* Ruhen nach § 11 (Verzicht, Disziplinarerkenntnis) und das Erlöschen nach § 10 Abs 1 (Bescheid, Streichung, Tod). Auch der
  Wegfall eines Erfordernisses nach § 10 Abs 2 ist kein Verfahren im Modell: Das Modell prüft nur die Eintragung; eine Person,
  bei der ein Erfordernis weggefallen ist, bekommt `nichtBefugt`, auch bevor eine Bescheid-Entscheidung vorliegt.
* Die Inhalte der Strafregisterbescheinigung (§ 6 Abs 2 Z 2), die Drei-Monats-Regel für die Bescheinigungen (§ 6 Abs 4: bei
  Antragstellung nicht älter als drei Monate), die Verordnung über den Sprachnachweis (§ 6 Abs 5) und die Tätigkeit erst nach
  Erhalt des Tierärzteausweises (§ 9 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 9, 10, 11 TÄG (Befugnis, Eintragung, Fristen) | `ergebnis`, `ohne_eintragung_nicht_befugt`, `ergebnis_monoton`, `eintragung_grenze`

namespace AustrianLawLean.TAeG.Berufsberechtigung

open Grundlagen
open Grundlagen.WertungSchnittstelle

/-- Die Antragstellerin oder der Antragsteller mit den Merkmalen, auf die es ankommt. Es gibt keine
    Voreinstellungen: Jede Tatsache wird ausdrücklich angegeben, die Sprachkenntnis ist das Argument `w` von `ergebnis`. -/
structure Bewerber where
  /-- § 5 Abs 1 Z 1: Berufssitz oder Dienstort im Inland. Die Alternative der grenzüberschreitenden Dienstleistung
      (§ 7) ist nicht modelliert; wer nur so tätig wird, ist hier als `false` einzugeben (Befund: `nichtBefugt`). -/
  berufssitzInland : Bool
  /-- § 6 Abs 1 Z 1: Handlungsfähigkeit in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Bool
  /-- § 6 Abs 1 Z 2: rechtmäßiger Aufenthalt im Bundesgebiet mit dem Recht auf Erwerbstätigkeit. -/
  aufenthaltMitErwerb : Bool
  /-- § 6 Abs 2 Z 1: Diplomstudium Veterinärmedizin (Universität Wien) oder gleichwertiger Nachweis. -/
  studium : Bool
  /-- § 6 Abs 2 Z 2: Nachweis der Vertrauenswürdigkeit, Strafregisterbescheinigung und Bescheinigung, dass die Berufsausübung
      nicht untersagt wurde. -/
  nachweisVertrauenswuerdigkeit : Bool
  /-- § 5 Abs 1 Z 2: Eintragung in die Tierärzteliste ist erfolgt. -/
  eingetragen : Bool
  deriving Repr

/-- Das Ergebnis: Darf die Person den tierärztlichen Beruf ausüben? `offen` nur, wenn die Sprachkenntnis offen ist und
    alles andere feststeht (§ 5 Abs 1, § 6). `nichtBefugt` heißt im Augenblick nicht befugt: ein Erfordernis fehlt,
    die Eintragung fehlt oder die Sprachkenntnis ist verneint. -/
inductive Ergebnis where
  /-- Befugt: alle Tatsachen stehen fest, die Eintragung ist erfolgt, die Sprachkenntnis ist bejaht. -/
  | befugt
  /-- Nicht befugt (im Augenblick). -/
  | nichtBefugt
  /-- Offen: nur die Sprachkenntnis ist als Wertung offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang ist offen oder entschieden; nur `offen` ist offen. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach .offen

/-- Die Tatsachen des § 5 Abs 1 Z 1 und des § 6: Alle stehen fest. -/
def tatsachenErfuellt (b : Bewerber) : Bool :=
  b.berufssitzInland && b.handlungsfaehig && b.aufenthaltMitErwerb && b.studium && b.nachweisVertrauenswuerdigkeit

/-- § 5 Abs 1 und 2, § 6: Befugnis als Funktion der Sprachkenntnis `w`. Ist ein Tatbestand nicht erfüllt oder
    fehlt die Eintragung, ist das Ergebnis `nichtBefugt` ohne Rücksicht auf `w`. Die Sprachkenntnis `w` (§ 6 Abs 1 Z 3,
    Wertung) ist ein Argument, kein Feld des Bewerbers. -/
def ergebnis (b : Bewerber) (w : Grundlagen.Wertung.Wertung) : Ergebnis :=
  if tatsachenErfuellt b && b.eingetragen then
    match w with
    | .ja => .befugt
    | .nein => .nichtBefugt
    | .offen => .offen
  else .nichtBefugt

/-- Die Antwort als Wertung (W-Sicht): `befugt` ist `ja`, `nichtBefugt` ist `nein`, `offen` bleibt offen. -/
def befugtW : Ergebnis → Grundlagen.Wertung.Wertung
  | .befugt => .ja
  | .nichtBefugt => .nein
  | .offen => .offen

/-- Befund (§ 5 Abs 1 Z 2): Ohne Eintragung ist die Befugnis nicht gegeben, egal wie die Sprachkenntnis zu werten ist. -/
theorem ohne_eintragung_nicht_befugt (b : Bewerber) (h : b.eingetragen = false)
    (w : Grundlagen.Wertung.Wertung) : ergebnis b w = .nichtBefugt := by
  simp [ergebnis, h]

/-- Befund (§ 5 Abs 1 Z 2, ausgeschrieben): Ohne Eintragung gilt dasselbe bei jeder Sprachkenntnis, also auch bei offen. -/
theorem ohne_eintragung_egal_wie_deutsch (b : Bewerber) (h : b.eingetragen = false) :
    ergebnis b .ja = ergebnis b .offen ∧ ergebnis b .offen = ergebnis b .nein := by
  simp [ergebnis, h]

/-- Befund (§ 6 Abs 1 Z 3): `offen` entsteht nur bei offener Wertung. -/
theorem offen_nur_bei_offener_wertung (b : Bewerber) (w : Grundlagen.Wertung.Wertung)
    (h : ergebnis b w = .offen) : tatsachenErfuellt b = true ∧ b.eingetragen = true ∧ w = .offen := by
  by_cases hc : (tatsachenErfuellt b && b.eingetragen) = true
  · simp only [Bool.and_eq_true] at hc
    refine ⟨hc.1, hc.2, ?_⟩
    cases w <;> simp [ergebnis, hc] at h ⊢
  · simp [ergebnis, hc] at h

/-- Befund (Monotonie): Verfeinert sich die Sprachkenntnis, verfeinert sich das Ergebnis. -/
theorem ergebnis_monoton (b : Bewerber) : Monoton (fun w => ergebnis b w) := by
  intro v v' h
  obtain hv | hv : v = .offen ∨ v = v' := h
  · subst hv
    by_cases hc : (tatsachenErfuellt b && b.eingetragen) = true
    · left
      simp [ergebnis, hc]
    · right
      cases v' <;> simp [ergebnis, hc]
  · subst hv
    exact Or.inr rfl

/-- Satz (Offen-Ausgang exakt): Ist das Ergebnis offen, führen die Entscheidungen `ja` und `nein` der Wertung zu
    verschiedenen Ausgängen (`befugt` und `nichtBefugt`). -/
theorem ergebnis_verschieden_ja_nein (b : Bewerber) (h : tatsachenErfuellt b = true) (e : b.eingetragen = true) :
    ergebnis b .ja ≠ ergebnis b .nein := by
  simp [ergebnis, h, e]

/-! ## Fristen (§ 9 Abs 4 und Abs 6) -/

/-- § 9 Abs 4 Satz 1: Die Kammer erledigt den Eintragungsantrag längstens binnen drei Wochen (21 Tage). -/
def eintragungRechtzeitig (antrag erledigung : Datum) : Bool :=
  Datum.le erledigung (Datum.plusTage antrag 21)

/-- § 9 Abs 4 Satz 2: Der partielle Zugang (§ 6 Abs 3a) wird längstens binnen vier Monaten entschieden (Monatsfrist mit
    Klemmregel). -/
def partiellRechtzeitig (antrag entscheid : Datum) : Bool :=
  Datum.le entscheid (Datum.plusMonate antrag 4)

/-- § 9 Abs 6: Die Niederlassung ist binnen zwei Wochen (14 Tage) nach Erhalt des Tierärzteausweises zu melden. -/
def niederlassungRechtzeitig (ausweis meldung : Datum) : Bool :=
  Datum.le meldung (Datum.plusTage ausweis 14)

/-- Beispiele (§ 9 Abs 4): Antrag am 1. Dezember 2026. Die drei Wochen enden am 22. Dezember 2026 (letzter Tag noch
    rechtzeitig), am 23. Dezember nicht mehr. -/
theorem eintragung_grenze :
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 22⟩ = true ∧
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 23⟩ = false := by
  decide

/-- Beispiele (§ 9 Abs 4 Satz 2): Antrag am 15. Jänner 2027. Die vier Monate enden am 15. Mai 2027 (noch rechtzeitig),
    am 16. Mai nicht mehr. -/
theorem partiell_grenze :
    partiellRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 15⟩ = true ∧
    partiellRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 16⟩ = false := by
  decide

/-- Beispiele (§ 9 Abs 6): Ausweis am 1. Dezember 2026, die Meldung ist bis 15. Dezember 2026 rechtzeitig, am 16. nicht mehr. -/
theorem niederlassung_grenze :
    niederlassungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = true ∧
    niederlassungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = false := by
  decide

/-! ## Beispiele für alle Ausgänge -/

/-- Eine Tierärztin mit allen Tatsachen, eingetragen, Deutschkenntnisse bejaht. -/
def tierarztin : Bewerber :=
  { berufssitzInland := true, handlungsfaehig := true, aufenthaltMitErwerb := true,
    studium := true, nachweisVertrauenswuerdigkeit := true, eingetragen := true }

/-- Befund-Beispiel (alle Ausgänge): Die Tierärztin ist befugt; mit offener Sprachkenntnis ist das Ergebnis offen;
    ohne Eintragung ist sie nicht befugt. -/
example :
    ergebnis tierarztin .ja = .befugt ∧
    ergebnis tierarztin .offen = .offen ∧
    ergebnis tierarztin .nein = .nichtBefugt ∧
    ergebnis { tierarztin with eingetragen := false } .ja = .nichtBefugt := by
  decide

/-- Beispiel: Fehlt das Studium (§ 6 Abs 2 Z 1), ist sie nicht befugt, auch bei bejahter Sprachkenntnis. -/
example : ergebnis { tierarztin with studium := false } .ja = .nichtBefugt := by
  decide

/-- Beispiel: Fehlt der Berufssitz im Inland und liegt keine Dienstleistung nach § 7 vor (hier nicht modelliert), bleibt
    die Befugnis aus (§ 5 Abs 1 Z 1). -/
example : ergebnis { tierarztin with berufssitzInland := false } .ja = .nichtBefugt := by
  decide

/-- Beispiel (W-Sicht): Befugt heißt `ja`, nicht befugt heißt `nein`, offen bleibt offen. -/
example : befugtW .befugt = .ja ∧ befugtW .nichtBefugt = .nein ∧ befugtW .offen = .offen := by
  decide

end AustrianLawLean.TAeG.Berufsberechtigung
