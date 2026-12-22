import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tierärztinnen und Tierärzte: Befugnis, Eintragung und Fristen (§§ 5, 6, 9, 10 TÄG)

Fassung: RIS, Tierärztegesetz (TÄG, Gesetzesnummer 20011642, BGBl. I Nr. 171/2021, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 16. Dezember 2026, CC BY 4.0. Dokumentnummern: § 5 (`NOR40256772`),
§ 6 (`NOR40243913`), § 9 (`NOR40243915`), § 10 (`NOR40237531`), § 11 (`NOR40237532`), § 42 (`NOR40271097`), § 43 (`NOR40237564`).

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
* **§ 9 Abs 5 TÄG** (Auszug): „Die tierärztliche Tätigkeit darf erst nach Erhalt des Tierärzteausweises […] aufgenommen werden.“
* **§ 10 Abs 1 Z 1 TÄG** (Auszug): „Die Befugnis zur Berufsausübung erlischt, wenn 1. ein rechtskräftiger Bescheid über das
  Erlöschen der Befugnis zur Berufsausübung (Abs. 2) vorliegt […].“
* **§ 10 Abs 2 TÄG** (Satz 1): „Ist bei einer in die Tierärzteliste eingetragenen Person eines der allgemeinen oder besonderen
  Erfordernisse für die Berufsausübung (§ 6) nicht mehr gegeben, so ist die Befugnis zur Ausübung des tierärztlichen Berufes von der
  Kammer nach Anhören des Betroffenen durch Bescheid für erloschen zu erklären.“
* **§ 43 Abs 1 TÄG:** „Personen, die nach den bis zum Inkrafttreten dieses Bundesgesetzes geltenden Vorschriften zur Ausübung der Veterinärmedizin berechtigt waren, behalten diese Berechtigung im bisherigen Umfang bei. Die Eintragung in die Tierärzteliste ist von Amts wegen vorzunehmen.“ (Inkrafttreten: 1. Juni 2021, § 42 Abs 1.)
* **§ 6 Abs 4 Satz 1 TÄG:** „In den Bescheinigungen gemäß Abs. 2 Z 2 darf keine Verurteilung enthalten sein, die eine verlässliche Berufsausübung nicht erwarten lässt.“
* **§ 11 Abs 1 TÄG:** „Die Befugnis zur Ausübung des tierärztlichen Berufes ruht auf Grund: 1. eines dauernden oder zeitweiligen
  Verzichtes der Tierärztin oder des Tierarztes oder 2. eines rechtskräftigen Erkenntnisses der Disziplinarkommission […].“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Tierärztegesetz" --gericht Vwgh --text` (0 Treffer). Eine Rechtsprechung zu den hier modellierten
Bestimmungen ist im RIS nicht gefunden; die Modelle folgen dem Wortlaut.

## Befunde

* **Ohne Eintragung keine Befugnis (`ohne_eintragung_nicht_befugt`):** Wer alle Erfordernisse erfüllt, aber noch nicht in der
  Tierärzteliste steht, darf nach § 5 Abs 1 Z 2 den Beruf nicht ausüben, gleich welche Wertung die Sprachkenntnis hat.
  Ausgenommen davon sind die Personen des § 43 Abs 1 (vor dem 1. Juni 2021 berechtigt): Sie behalten ihre Berechtigung
  im bisherigen Umfang; das Modell bildet sie nicht ab.
* **Ein weggefallenes Erfordernis beendet die Befugnis nicht von selbst (`wegfall_erst_mit_bescheid`):** Wer eingetragen ist,
  verliert die Befugnis erst mit dem rechtskräftigen Bescheid (§ 10 Abs 1 Z 1 und Abs 2). Bis dahin sagt das Modell
  ‚befugt, Erlöschen ist zu erklären‘.
* **Zwei Wertungen (`eintragung_offen_nur_bei_offener_wertung`):** „Ausreichende Kenntnis der deutschen Sprache“
  (§ 6 Abs 1 Z 3) und ob eine eingetragene Verurteilung eine verlässliche Berufsausübung „nicht erwarten lässt“ (§ 6 Abs 4)
  entscheidet das Modell nicht. Für die Eintragung (§ 5 Abs 2) bleibt das Ergebnis dann offen.
* **Offen ist monoton (`ergebnis_monoton`):** Wird die Wertung verfeinert, verfeinert sich das Ergebnis.
  `ergebnis_verschieden_ja_nein`: Bei erfüllten Tatsachen unterscheiden sich `ja` und `nein`.
* **Fristen (§ 9 Abs 4 und 6):** Drei Wochen für die Eintragung, vier Monate für den partiellen Zugang, zwei Wochen für die
  Meldung der Niederlassung. Fällt das Ende auf einen freien Tag, ist die Zeit bis zum nächsten Werktag `offen`
  (`partiell_grenze`).

**Annahmen (Lesarten):** (1) Die Tatsachen werden als feststehend eingegeben; das Modell prüft sie nicht. (2) Die Sprachkenntnis
und die Unbedenklichkeit von Verurteilungen sind Wertungen. (3) Der Tag des Eingangs wird nicht mitgezählt, weil § 9 Abs 4 den Fristbeginn nicht nennt; die Wochen zählen als
21 beziehungsweise 14 Tage, die Monate wie `Datum.plusMonate`. (4) Ob die Verschiebung eines Fristendes nach § 33 Abs 2 AVG hier
gilt, sagen die Bestimmungen nicht; beide Enden werden gerechnet. (5) Aus § 10 Abs 1 Z 1 und Abs 2 schließt das Modell, dass die
Befugnis bis zum rechtskräftigen Bescheid fortbesteht.

## Nicht modelliert

* Das Verfahren der Kammer (§§ 8, 9 Abs 1 bis 3, 9 Abs 7 und 8, Bescheid, Beschwerde) und die Bescheinigung nach § 9 Abs 7.
* Die Berufsqualifikationen nach § 6 Abs 2 Z 1 und Abs 3 (EWR, Richtlinie 2005/36/EG) und der partielle Berufszugang nach
  § 6 Abs 3a im Einzelnen.
* Die grenzüberschreitende Dienstleistung nach § 7 (samt Bestätigung nach § 9 Abs 5) und die Voraussetzungen der Ausnahmen des § 5 Abs 3 im Einzelnen. Für eine
  Dienstleistung und eine Ausnahme nach § 5 Abs 3 sagt das Modell „nicht modelliert“.
* Die Übergangsberechtigung des § 43 Abs 1 (Umfang der bisherigen Berechtigung, Eintragung von Amts wegen).
* Die Inhalte der Strafregisterbescheinigung (§ 6 Abs 2 Z 2), die Drei-Monats-Regel für die Bescheinigungen (§ 6 Abs 4) und die
  Verordnung über den Sprachnachweis (§ 6 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 9, 10, 11 TÄG (Befugnis, Eintragung, Fristen) | `ergebnis`, `ohne_eintragung_nicht_befugt`, `wegfall_erst_mit_bescheid`, `ergebnis_monoton`, `partiell_grenze`

namespace AustrianLawLean.TAeG.Berufsberechtigung

open Grundlagen
open Grundlagen.WertungSchnittstelle

/-- Die Person mit den Merkmalen, auf die es ankommt. Es gibt keine Voreinstellungen: Jede Tatsache wird ausdrücklich
    angegeben, die Sprachkenntnis ist das Argument `w`. -/
structure Bewerber where
  /-- § 5 Abs 1 Z 1: Berufssitz oder Dienstort im Inland. -/
  berufssitzInland : Bool
  /-- § 5 Abs 1 Z 1 zweiter Fall: grenzüberschreitende Tätigkeit im Rahmen der Dienstleistungsfreiheit (§ 7). -/
  dienstleistung : Bool
  /-- § 5 Abs 3: im Herkunftsstaat berechtigt und ausschließlich als Universitätspersonal der Veterinärmedizinischen
  Universität Wien oder in einem internationalen Austauschprogramm tätig (von Abs 1 ausgenommen). -/
  ausnahmeAbs3 : Bool
  /-- § 6 Abs 1 Z 1: Handlungsfähigkeit in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Bool
  /-- § 6 Abs 1 Z 2: rechtmäßiger Aufenthalt im Bundesgebiet mit dem Recht auf Erwerbstätigkeit. -/
  aufenthaltMitErwerb : Bool
  /-- § 6 Abs 2 Z 1: Diplomstudium Veterinärmedizin (Universität Wien) oder gleichwertiger Nachweis. -/
  studium : Bool
  /-- § 6 Abs 2 Z 2: Die Bescheinigungen (Strafregister, Herkunftsstaat) sind vorgelegt. -/
  nachweisVertrauenswuerdigkeit : Bool
  /-- § 6 Abs 4 Satz 1: In den Bescheinigungen ist keine Verurteilung, die eine verlässliche Berufsausübung nicht erwarten
      lässt (Wertung; `ja` auch ohne jede Verurteilung). -/
  verurteilungUnschaedlich : Wertung.Wertung
  /-- § 5 Abs 1 Z 2: Eintragung in die Tierärzteliste ist erfolgt. -/
  eingetragen : Bool
  /-- § 9 Abs 5: Der Tierärzteausweis ist erhalten. -/
  ausweisErhalten : Bool
  /-- § 10 Abs 1: Die Befugnis ist erloschen (rechtskräftiger Bescheid, Streichung als Disziplinarstrafe, Tod). -/
  erloschen : Bool
  /-- § 11 Abs 1: Die Befugnis ruht (Verzicht oder Disziplinarerkenntnis). -/
  ruht : Bool
  deriving Repr

/-- Das Ergebnis: Ist die Person zur Ausübung des tierärztlichen Berufs befugt? -/
inductive Ergebnis where
  /-- Befugt, alle Erfordernisse gegeben. -/
  | befugt
  /-- Befugt, aber ein Erfordernis des § 6 ist nicht (mehr) gegeben: Die Kammer hat die Befugnis für erloschen zu erklären
      (§ 10 Abs 2); bis zum rechtskräftigen Bescheid besteht sie (Lesart, § 10 Abs 1 Z 1). -/
  | befugtErloeschenZuErklaeren
  /-- Befugt; ob ein Erfordernis fehlt (Sprachkenntnis, Verurteilung), ist offen. -/
  | befugtErfordernisOffen
  /-- Nicht befugt (im Augenblick). -/
  | nichtBefugt
  /-- Dienstleistung nach § 7: nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Offen ist nur die Frage nach dem Erfordernis. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach .befugtErfordernisOffen

/-- Die Erfordernisse des § 6, die Tatsachen sind (alle außer der Sprachkenntnis). -/
def tatsachenErfuellt (b : Bewerber) : Bool :=
  b.handlungsfaehig && b.aufenthaltMitErwerb && b.studium && b.nachweisVertrauenswuerdigkeit

/-- § 5 Abs 2, § 6: Liegen die Erfordernisse für die Eintragung vor? Fehlt eine Tatsache, `nein`; sonst entscheidet die
    Sprachkenntnis `w` (§ 6 Abs 1 Z 3) und die Wertung zu Verurteilungen (§ 6 Abs 4). Gilt nicht für die Dienstleistung nach § 7 (§ 5 Abs 2 verweist dort auf § 7). -/
def eintragungErfordernisse (b : Bewerber) (w : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  if tatsachenErfuellt b then Grundlagen.Wertung.Wertung.und w b.verurteilungUnschaedlich else .nein

/-- § 5 Abs 1, § 9 Abs 5, §§ 10 und 11: Befugnis zur Ausübung. Erlöschen und Ruhen gehen vor. Die grenzüberschreitende
    Dienstleistung nach § 7 wird vor Eintragung und Ausweis abgezweigt (§ 9 Abs 2 nimmt § 7 Abs 1 vom Ausweis aus) und ist
    nicht modelliert. -/
def ergebnis (b : Bewerber) (w : Grundlagen.Wertung.Wertung) : Ergebnis :=
  if b.ausnahmeAbs3 then .nichtModelliert
  else if b.erloschen || b.ruht then .nichtBefugt
  else if !b.berufssitzInland && b.dienstleistung then .nichtModelliert
  else if !b.eingetragen || !b.ausweisErhalten || !b.berufssitzInland then .nichtBefugt
  else match eintragungErfordernisse b w with
    | .ja => .befugt
    | .nein => .befugtErloeschenZuErklaeren
    | .offen => .befugtErfordernisOffen

/-- Die Antwort auf „befugt?“ als Wertung. -/
def befugtW : Ergebnis → Grundlagen.Wertung.Wertung
  | .befugt | .befugtErloeschenZuErklaeren | .befugtErfordernisOffen => .ja
  | .nichtBefugt => .nein
  | .nichtModelliert => .offen

/-- Befund (§ 5 Abs 1 Z 2): Außerhalb der Dienstleistung ist ohne Eintragung die Befugnis nicht gegeben, egal wie die Sprachkenntnis zu werten ist. -/
theorem ohne_eintragung_nicht_befugt (b : Bewerber) (h : b.eingetragen = false)
    (hs : b.berufssitzInland = true ∨ b.dienstleistung = false) (ha : b.ausnahmeAbs3 = false)
    (w : Grundlagen.Wertung.Wertung) : ergebnis b w = .nichtBefugt := by
  rcases hs with hs | hs <;> simp [ergebnis, h, hs, ha]

/-- Befund (§ 10 Abs 1 Z 1 und Abs 2): Wer eingetragen ist, Ausweis und inländischen Berufssitz hat und wessen Befugnis weder
    erloschen ist noch ruht, ist auch bei fehlendem Erfordernis befugt, bis der Bescheid ergeht. -/
theorem wegfall_erst_mit_bescheid (b : Bewerber) (h1 : b.eingetragen = true) (h2 : b.ausweisErhalten = true)
    (h3 : b.erloschen = false) (h4 : b.ruht = false) (h5 : b.berufssitzInland = true) (h6 : b.ausnahmeAbs3 = false)
    (w : Grundlagen.Wertung.Wertung) : befugtW (ergebnis b w) = .ja := by
  cases hc : eintragungErfordernisse b w <;> simp [ergebnis, befugtW, hc, h1, h2, h3, h4, h5, h6]

/-- Befund (§ 6 Abs 1 Z 3 und Abs 4): Die Eintragungsfrage ist nur offen, wenn die Tatsachen erfüllt sind und eine der
    beiden Wertungen offen ist. -/
theorem eintragung_offen_nur_bei_offener_wertung (b : Bewerber) (w : Grundlagen.Wertung.Wertung)
    (h : eintragungErfordernisse b w = .offen) :
    tatsachenErfuellt b = true ∧ (w = .offen ∨ b.verurteilungUnschaedlich = .offen) := by
  unfold eintragungErfordernisse at h
  cases hc : tatsachenErfuellt b
  · simp [hc] at h
  · simp only [hc, ite_true] at h
    refine ⟨rfl, ?_⟩
    revert h
    cases w <;> cases b.verurteilungUnschaedlich <;> simp [Grundlagen.Wertung.Wertung.und]

/-- Befund (Monotonie): Verfeinert sich die Sprachkenntnis, verfeinert sich das Ergebnis. -/
theorem ergebnis_monoton (b : Bewerber) : Monoton (fun w => ergebnis b w) := by
  intro v v' h
  obtain hv | hv : v = .offen ∨ v = v' := h
  · subst hv
    by_cases h0 : b.ausnahmeAbs3 = true
    · exact Or.inr (by simp only [ergebnis, ite_eq_left h0])
    by_cases h1 : (b.erloschen || b.ruht) = true
    · exact Or.inr (by simp only [ergebnis, ite_eq_right h0, ite_eq_left h1])
    by_cases h2 : (!b.berufssitzInland && b.dienstleistung) = true
    · exact Or.inr (by simp only [ergebnis, ite_eq_right h0, ite_eq_right h1, ite_eq_left h2])
    by_cases h3 : (!b.eingetragen || !b.ausweisErhalten || !b.berufssitzInland) = true
    · exact Or.inr (by simp only [ergebnis, ite_eq_right h0, ite_eq_right h1, ite_eq_right h2, ite_eq_left h3])
    cases h4 : tatsachenErfuellt b
    · exact Or.inr (by simp [ergebnis, eintragungErfordernisse, h4])
    · cases hu : b.verurteilungUnschaedlich
      · exact Or.inl (show ergebnis b .offen = .befugtErfordernisOffen by
          simp [ergebnis, h0, h1, h2, h3, eintragungErfordernisse, h4, hu, Grundlagen.Wertung.Wertung.und])
      · exact Or.inr (by
          have : ∀ x : Grundlagen.Wertung.Wertung, Grundlagen.Wertung.Wertung.und x .nein = .nein := fun x => by cases x <;> rfl
          simp [ergebnis, eintragungErfordernisse, h4, hu, this])
      · exact Or.inl (show ergebnis b .offen = .befugtErfordernisOffen by
          simp [ergebnis, h0, h1, h2, h3, eintragungErfordernisse, h4, hu, Grundlagen.Wertung.Wertung.und])
  · subst hv
    exact Or.inr rfl

/-- Satz: Bei erfüllten Tatsachen, unbedenklichen Bescheinigungen und ohne Hindernis führen `ja` und `nein` zu
    verschiedenen Ausgängen. -/
theorem ergebnis_verschieden_ja_nein (b : Bewerber) (h : tatsachenErfuellt b = true) (u : b.verurteilungUnschaedlich = .ja) (e : b.eingetragen = true)
    (a : b.ausweisErhalten = true) (x : b.erloschen = false) (r : b.ruht = false) (s : b.berufssitzInland = true) (ha : b.ausnahmeAbs3 = false) :
    ergebnis b .ja ≠ ergebnis b .nein := by
  simp [ergebnis, eintragungErfordernisse, h, u, e, a, x, r, s, ha, Grundlagen.Wertung.Wertung.und]

/-! ## Fristen (§ 9 Abs 4 und Abs 6) -/

/-- Liegt `tag` innerhalb der Frist mit dem rechnerischen Ende `ende`? `ja` bis zum Ende; `offen` bis zum nächsten Werktag,
    wenn das Ende frei ist (Verschiebung nach § 33 Abs 2 AVG eine offene Lesart); `nein` danach. -/
def bisEnde (ende tag : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.le tag ende then .ja
  else if Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende tag = .nein then .nein else .offen

/-- § 9 Abs 4 Satz 1: Die Kammer erledigt den Eintragungsantrag längstens binnen drei Wochen (21 Tage). -/
def eintragungRechtzeitig (antrag erledigung : Datum) : Grundlagen.Wertung.Wertung :=
  bisEnde (Datum.plusTage antrag 21) erledigung

/-- § 9 Abs 4 Satz 2: Der partielle Zugang (§ 6 Abs 3a) wird längstens binnen vier Monaten entschieden. -/
def partiellRechtzeitig (antrag entscheid : Datum) : Grundlagen.Wertung.Wertung :=
  bisEnde (Datum.plusMonate antrag 4) entscheid

/-- § 9 Abs 6: Die Niederlassung ist binnen zwei Wochen (14 Tage) nach Erhalt des Tierärzteausweises zu melden. -/
def niederlassungRechtzeitig (ausweis meldung : Datum) : Grundlagen.Wertung.Wertung :=
  bisEnde (Datum.plusTage ausweis 14) meldung

/-- Beispiele (§ 9 Abs 4): Antrag am 1. Dezember 2026. Die drei Wochen enden am Dienstag, 22. Dezember 2026. -/
theorem eintragung_grenze :
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 22⟩ = .ja ∧
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 23⟩ = .nein := by
  decide +kernel

/-- Beispiele (§ 9 Abs 4 Satz 2): Antrag am 15. Jänner 2027. Die vier Monate enden am Samstag, 15. Mai 2027; danach folgen
    Pfingstsonntag und Pfingstmontag. Bis Dienstag, 18. Mai, ist es offen. -/
theorem partiell_grenze :
    partiellRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 15⟩ = .ja ∧
    partiellRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 16⟩ = .offen ∧
    partiellRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 18⟩ = .offen ∧
    partiellRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide +kernel

/-- Beispiele (§ 9 Abs 6): Ausweis am 1. Dezember 2026, die Meldung ist bis Dienstag, 15. Dezember, rechtzeitig. -/
theorem niederlassung_grenze :
    niederlassungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = .ja ∧
    niederlassungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = .nein := by
  decide +kernel

/-! ## Beispiele für alle Ausgänge -/

/-- Eine Tierärztin mit allen Tatsachen, eingetragen, mit Ausweis. -/
def tierarztin : Bewerber :=
  { berufssitzInland := true, dienstleistung := false, ausnahmeAbs3 := false, handlungsfaehig := true, aufenthaltMitErwerb := true,
    studium := true, nachweisVertrauenswuerdigkeit := true, verurteilungUnschaedlich := .ja, eingetragen := true, ausweisErhalten := true,
    erloschen := false, ruht := false }

/-- Alle Ausgänge von `ergebnis`. -/
example :
    ergebnis tierarztin .ja = .befugt ∧
    ergebnis tierarztin .offen = .befugtErfordernisOffen ∧
    ergebnis tierarztin .nein = .befugtErloeschenZuErklaeren ∧
    ergebnis { tierarztin with eingetragen := false } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with ausweisErhalten := false } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with erloschen := true } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with ruht := true } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with ausnahmeAbs3 := true, eingetragen := false } .ja = .nichtModelliert ∧
    ergebnis { tierarztin with berufssitzInland := false } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with berufssitzInland := false, dienstleistung := true } .ja = .nichtModelliert ∧
    ergebnis
      { tierarztin with berufssitzInland := false, dienstleistung := true, eingetragen := false, ausweisErhalten := false }
      .ja = .nichtModelliert ∧
    ergebnis { tierarztin with studium := false } .ja = .befugtErloeschenZuErklaeren := by
  decide

/-- Eintragung: ohne Studium `nein`, sonst entscheidet die Sprachkenntnis. -/
example : eintragungErfordernisse { tierarztin with studium := false } .ja = .nein ∧
    eintragungErfordernisse tierarztin .offen = .offen ∧ eintragungErfordernisse tierarztin .ja = .ja := by
  decide

/-- Verurteilung (§ 6 Abs 4): offen lässt offen, eine schädliche führt zum Erlöschensfall, wie die Sprachkenntnis auch
    ausfällt. -/
example : ergebnis { tierarztin with verurteilungUnschaedlich := .offen } .ja = .befugtErfordernisOffen ∧
    ergebnis { tierarztin with verurteilungUnschaedlich := .nein } .offen = .befugtErloeschenZuErklaeren ∧
    eintragungErfordernisse { tierarztin with verurteilungUnschaedlich := .nein, eingetragen := false } .ja = .nein := by
  decide

/-- W-Sicht. -/
example : befugtW .befugt = .ja ∧ befugtW .nichtBefugt = .nein ∧ befugtW .nichtModelliert = .offen := by
  decide

end AustrianLawLean.TAeG.Berufsberechtigung
