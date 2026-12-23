import AustrianLawLean.ArbVG.Betriebsratsschutz
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Schutz der Betriebsratsmitglieder: Allaussagen statt Einzelwerte (§§ 120 bis 122 ArbVG)

Fassung: wie `ArbVG.Betriebsratsschutz` (RIS, geltende Fassung am 10. Dezember 2026; Arbeitsverfassungsgesetz, Gesetzesnummer `10008329`:
§ 120 `NOR12097095`, § 121 `NOR12097096`, § 122 `NOR12097097`, § 169 `NOR12112274`). Der Wortlaut der Bestimmungen und die Rechtsprechung stehen im Kopf von
`ArbVG.Betriebsratsschutz`; dieses Modul ändert dort nichts, es beweist nur mehr über dieselben Definitionen.

`ArbVG.Betriebsratsschutz` prüft Schutzdauer, Wirkung der Zustimmung und die Voraussetzungen der §§ 121 und 122 an einzelnen Werten (`decide`). Hier stehen
Aussagen für **alle** Eingaben:

* **Schutzdauer (§ 120 Abs 3, mit § 169 ArbVG und §§ 32, 33 AVG; alle Sätze für gültige Daten ab dem Jahr 2000, für jeden Kalender):** `schutzende_nach_erloeschen`
  (die Tageszahl des Endes, `fristEndeMonate`), `schutzende_untergrenze` und `schutzende_obergrenze` (der Schutz endet frühestens 89 Tage und spätestens 92 Tage plus
  Verschiebung nach dem Erlöschen; die Schranken 89 und 92 folgen aus `Grundlagen.Datum.monate_laenge`), `schutz_am_erloeschenstag`, `schutz_mindestens_89_tage`,
  `kein_schutz_nach_obergrenze`, `schutz_bei_einstellung` (bei dauernder Einstellung zählt nur der Ablauf der Tätigkeitsdauer), `schutz_laufend` und `schutz_intervall` (für ein einzelnes Mandat
  hat der Schutz keine Lücke zwischen Annahme der Wahl und Ende; *ausgewiesen*, folgt aus den Definitionen, kein Befund über das Recht).
* **Wirkung der Zustimmung (§ 120 Abs 1, § 122 Abs 3):** `kuendigung_unwirksam_gdw`, `entlassung_nachtraeglich_gdw` (nachträgliche Zustimmung wirkt genau bei Z 2 und Z 5),
  `nachtraeglich_zwei_von_fuenf`, `wirkung_nur_bei_nachtraeglich_vom_grund_abhaengig`, `entlassung_nie_strenger_als_kuendigung`, `entlassung_milder_moeglich`.
* **Voraussetzungen (§ 121, § 122; Kleene-Verknüpfung der Wertungen):** `voraussetzung121_erfuellt_gdw` (genau die drei Gründe, taxativ nach RS0110651),
  `voraussetzung121_nichtErfuellt_gdw`, `klausel_schliesst_z3_aus_auch_bei_offenem_rest` (feststehend schlägt offen), `voraussetzung122_erfuellt_gdw`, `voraussetzung122_kein_grund`,
  `zumutbarkeit_schliesst_entlassung_aus` (Abs 2 schließt aus, auch bei offenen Gründen), `klausel_beruehrt_straftat_nicht`, `klausel_beruehrt_irrtum_nicht`, `klausel_beruehrt_vorteile_nebengeschaeft_nicht`, `klausel_wirkt_bei_z3_z4_z5` (zur Entlassung nach **§ 122 Abs 1**: Die Mandatsschutzklausel des § 120 Abs 1 Satz 3 gilt für Z 3 erster
  Satzteil, Z 4 erster Satzteil und Z 5 des § 122 Abs 1, nicht für Z 1 und Z 2; für die Kündigung nach § 121 Z 3 gilt `klausel_schliesst_z3_aus_auch_bei_offenem_rest`).
* **Monotonie (Schnittstelle `Grundlagen.WertungSchnittstelle`):** `voraussetzung121_monoton` und `voraussetzung122_monoton`: Wer eine offene Wertung entscheidet, verändert
  nichts Entschiedenes (`voraussetzung121_bestimmt_bleibt`, `voraussetzung122_bestimmt_bleibt`).

Annahmen und Lesarten sind die des Moduls `ArbVG.Betriebsratsschutz` (Schutz bis einschließlich des Endtages; Zeitpunkte sind Kalendertage; zwei Wochen sind 14 Tage). Was dort Lesart ist, bleibt es hier; ein Satz
sagt nichts darüber, ob das Gesetz die Frist so zählt.

## Befunde

* **Der Schutz reicht nach dem Erlöschen mindestens 89 Tage und höchstens 92 Tage plus Verschiebung über freie Tage (`schutzende_untergrenze`, `schutzende_obergrenze`; Lesart: Schutz bis einschließlich Endtag).** Die
  Länge von drei Monaten ist 89 bis 92 Tage (Klemmregel, `Grundlagen.Datum.monate_laenge`); dazu kommt die Verschiebung über freie Tage nach § 33 Abs 2 AVG. Das Modell begrenzt
  sie durch `AVG.Fristen.maxVerschiebung` (14 Tage, eine Grenze für den Beweis der Termination, kein Satz des Gesetzes). Ein Beispiel für `kalender2026` steht in `ArbVG.Betriebsratsschutz.mandatsschutz_grenzen`
  (Erlöschen am 31. 3. 2027, Ende am 30. 6. 2027).
* **Für ein einzelnes Mandat hat der Schutz keine Lücke (`schutz_intervall`):** Wer an einem Tag geschützt ist, ist an jedem Tag zwischen Annahme der Wahl und diesem Tag geschützt. *Ausgewiesen:* folgt aus den Definitionen von `brSchutzAm` und `brMandatsschutz` (kein Befund über das Recht). Aussagen über mehrere Mandate derselben Person (Wiederwahl, Ersatzmitglied, neue Annahme nach einer Unterbrechung) trifft der Satz nicht; er sagt auch nicht, dass das Gesetz den Schutz so zählt.
* **Zustimmung nach der Kündigung hilft nie, nach der Entlassung nur bei Z 2 und Z 5 (`kuendigung_unwirksam_gdw`, `entlassung_nachtraeglich_gdw`).** Bei den anderen drei Gründen der Entlassung
  (Irrtum, Untreue oder Vorteile, Geheimnisverrat oder Nebengeschäft) bleibt es bei der Rechtsunwirksamkeit, wenn das Gericht nicht vorher zugestimmt hat. *Ausgewiesen:* Das gibt den
  Wortlaut von § 120 Abs 1 und § 122 Abs 3 wieder und folgt unmittelbar aus den Definitionen; es ist kein neuer Befund über das Recht.
* **Feststehend schlägt offen:** Ist die Weiterbeschäftigung nach § 122 Abs 2 zumutbar, steht die Unzulässigkeit der Zustimmung fest, auch wenn kein Entlassungsgrund geklärt ist
  (`zumutbarkeit_schliesst_entlassung_aus`). Ebenso schließt eine entschuldbare Mandatsausübung die Z 3 des § 121 aus, auch wenn die beharrliche Pflichtverletzung und die Unzumutbarkeit offen sind (`klausel_schliesst_z3_aus_auch_bei_offenem_rest`),
  solange Z 1 und Z 2 verneint sind.
* **Die Klausel des § 120 Abs 1 Satz 3 trifft nur Z 3 und Z 4 je im ersten Satzteil und Z 5 des § 122 Abs 1 (neben § 121 Z 3; `klausel_beruehrt_straftat_nicht`, `klausel_beruehrt_irrtum_nicht`, `klausel_beruehrt_vorteile_nebengeschaeft_nicht`, `klausel_wirkt_bei_z3_z4_z5`):** Bei einer Straftat nach Z 2 und bei Irrtum nach Z 1 ändert sie nichts;
  das folgt aus dem Wortlaut (die Klausel nennt „Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5“), keine Rechtsprechung dazu gelesen.

**Entschiedene Eingaben (Schnittstelle, Issue #948):** `Entschieden` heißt bei beiden Sachverhalten, dass keine Verfeinerung etwas ändert
(`kuendigung121_entschieden_gdw`, `entlassung122_entschieden_gdw`); dann ist auch die Voraussetzung entschieden (`voraussetzung121_vollstaendig`,
`voraussetzung122_vollstaendig`). Das sind Aussagen über das Modell, nicht über das Recht.

**Nicht bewiesen:** Exaktheit des Offen-Ausgangs (`WertungSchnittstelle.Exakt`) von `voraussetzung121` und `voraussetzung122`. Bei § 121 kommt jede Wertung nur einmal vor (read-once); der
Beweis über `einmalig_exakt` brauchte eine Übersetzung der Struktur in einen `Ausdruck` und ist hier nicht geführt. Bei § 122 kommt die Mandatsschutzklausel dreimal vor; `einmalig_exakt` gilt dort nicht.

## Nicht modelliert

Wie in `ArbVG.Betriebsratsschutz`: Beginn des Schutzes bei Wahlvorständen und Wahlwerbern (§ 120 Abs 4 Z 2), Fortführung der Geschäfte (Z 3), Verfahren und Frist der Klage (§ 120 Abs 2), Interessenabwägung,
Beweislast, Lösungserklärung nach dem Zustimmungsurteil. Neu hier nicht hinzugekommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120, 121, 122, 169 ArbVG (Ergänzung zu `ArbVG/Betriebsratsschutz.lean`; Rechtsprechung dort) | `schutzende_untergrenze`, `schutzende_obergrenze`, `schutz_intervall`, `entlassung_nachtraeglich_gdw`, `voraussetzung121_erfuellt_gdw`, `zumutbarkeit_schliesst_entlassung_aus`, `voraussetzung121_monoton`

namespace AustrianLawLean.ArbVG.BetriebsratsschutzAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.ArbVG.Betriebsratsschutz
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Hilfssätze über Daten -/

/-- Hilfssatz: Die kalendarische Ordnung `Datum.le` stimmt auf gültigen Daten ab dem Jahr 2000 mit der Ordnung der Tageszahlen überein. -/
theorem le_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) :
    Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  constructor
  · intro h
    cases Nat.lt_or_ge (Datum.toTag b) (Datum.toTag a) with
    | inl hc =>
      have hlt : Datum.lt b a = true := Datum.lt_of_toTag_lt b a hb ha ha2 hc
      have h2 := Datum.le_eq_false_of_lt a b hlt
      rw [h2] at h
      exact absurd h (by decide)
    | inr hc => exact hc
  · intro h
    cases hf : Datum.le a b with
    | true => rfl
    | false =>
      have hs : ¬ a.schluessel ≤ b.schluessel := fun hh => by
        have := (Datum.le_iff_schluessel a b ha hb).2 hh
        rw [hf] at this
        exact absurd this (by decide)
      have hlt : Datum.lt b a = true := (Datum.lt_iff_schluessel b a hb ha).2 (by omega)
      have := Datum.toTag_lt b a hb ha hb2 hlt
      omega

/-- Hilfssatz: `Datum.le` ist transitiv (für beliebige Werte, ohne Gültigkeit). -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) :
    Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Hilfssatz: Das Verschieben über freie Tage (§ 33 Abs 2 AVG) geht höchstens um die zugelassene Zahl von Tagen weiter. -/
theorem verschiebe_hoechstens (k : AVG.Fristen.Kalender) : ∀ (n t : Nat), AVG.Fristen.verschiebe k n t ≤ t + n := by
  intro n
  induction n with
  | zero => intro t; simp [AVG.Fristen.verschiebe]
  | succ n ih =>
    intro t
    by_cases h : AVG.Fristen.frei k t = true
    · have h1 := ih (t + 1)
      simp only [AVG.Fristen.verschiebe, h, ite_true]
      exact Nat.le_trans h1 (by omega)
    · simp [AVG.Fristen.verschiebe, h]

/-! ## Schutzdauer (§ 120 Abs 3 ArbVG) -/

/-- **Satz (Ende des Schutzes, § 120 Abs 3):** Ist die Mitgliedschaft am Tag `e` erloschen und der Betrieb nicht dauernd eingestellt, endet der Schutz mit dem Tag der Tageszahl
    `fristEndeMonate k e 3` (drei Monate nach dem Erlöschen nach § 32 Abs 2 und § 33 Abs 2 AVG). Ausgewiesen (Auswertung der Definition). -/
theorem schutzende_nach_erloeschen (k : AVG.Fristen.Kalender) (m : BrMandat) (e : Datum)
    (h : m.erloschenAm = some e) (hne : m.betriebDauerndEingestellt = false) :
    brMandatsschutz k m = .bis (Datum.ofTag (AVG.Fristen.fristEndeMonate k e 3)) := by
  simp [brMandatsschutz, h, hne]

/-- **Satz (Untergrenze):** Für jedes gültige Erlöschensdatum ab 2000 und jeden Kalender endet der Schutz frühestens 89 Tage nach dem Erlöschen (drei Monate sind mindestens 89 Tage,
    `Grundlagen.Datum.monate_laenge`; die Verschiebung über freie Tage macht die Frist nie kürzer, `AVG.Fristen.verschiebe_nie_frueher`). -/
theorem schutzende_untergrenze (k : AVG.Fristen.Kalender) (e : Datum) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) :
    Datum.toTag e + 89 ≤ AVG.Fristen.fristEndeMonate k e 3 := by
  have h := (Datum.monate_laenge e 3 he he2).1
  have hu : Datum.monateUntergrenze 3 = 89 := by decide
  have hv := AVG.Fristen.verschiebe_nie_frueher k AVG.Fristen.maxVerschiebung (Datum.plusMonate e 3).toTag
  have hd : AVG.Fristen.fristEndeMonate k e 3 =
      AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung (Datum.plusMonate e 3).toTag := rfl
  rw [hd]
  omega

/-- **Satz (Obergrenze):** Der Schutz endet spätestens 92 Tage plus der zugelassenen Verschiebung (`AVG.Fristen.maxVerschiebung`, 14 Tage) nach dem Erlöschen (drei Monate sind höchstens 92 Tage). Die 14 Tage sind eine
    Grenze des Modells, kein Satz des Gesetzes. -/
theorem schutzende_obergrenze (k : AVG.Fristen.Kalender) (e : Datum) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) :
    AVG.Fristen.fristEndeMonate k e 3 ≤ Datum.toTag e + 92 + AVG.Fristen.maxVerschiebung := by
  have h := (Datum.monate_laenge e 3 he he2).2
  have hu : Datum.monateObergrenze 3 = 92 := by decide
  have hv := verschiebe_hoechstens k AVG.Fristen.maxVerschiebung (Datum.plusMonate e 3).toTag
  have hd : AVG.Fristen.fristEndeMonate k e 3 =
      AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung (Datum.plusMonate e 3).toTag := rfl
  rw [hd]
  have h' : (Datum.plusMonate e 3).toTag ≤ Datum.toTag e + 92 := by rw [← hu]; exact h
  exact Nat.le_trans hv (Nat.add_le_add_right h' _)

/-- Hilfssatz: Das Mandat, das am Tag `e` erloschen ist, ohne dauernde Einstellung des Betriebes: der Schutz besteht an einem gültigen Tag `t` ab der Annahme genau bis zur Tageszahl des Endes. -/
theorem schutzAm_erloschen_iff (k : AVG.Fristen.Kalender) (m : BrMandat) (e t : Datum)
    (h : m.erloschenAm = some e) (hne : m.betriebDauerndEingestellt = false)
    (ht : t.gueltig = true) (ht2 : 2000 ≤ t.jahr) :
    brSchutzAm k m t = true ↔
      Datum.le m.annahmeDerWahl t = true ∧ Datum.toTag t ≤ AVG.Fristen.fristEndeMonate k e 3 := by
  have hs := Datum.ofTag_spec (AVG.Fristen.fristEndeMonate k e 3)
  unfold brSchutzAm
  rw [schutzende_nach_erloeschen k m e h hne]
  simp only [Bool.and_eq_true]
  rw [le_iff_toTag t _ ht hs.1 ht2 hs.2.1, hs.2.2]

/-- **Satz (Schutz am Tag des Erlöschens; Lesart: Schutz bis einschließlich Endtag, ohne dauernde Einstellung):** Ist die Annahme der Wahl nicht nach dem Erlöschen der Mitgliedschaft am Tag `e`, so ist das Mitglied am Tag des Erlöschens selbst noch geschützt (für jedes gültige Datum
    ab 2000, jeden Kalender). Der Schutz endet also nie vor dem Erlöschen. -/
theorem schutz_am_erloeschenstag (k : AVG.Fristen.Kalender) (m : BrMandat) (e : Datum)
    (h : m.erloschenAm = some e) (hne : m.betriebDauerndEingestellt = false)
    (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) (hann : Datum.le m.annahmeDerWahl e = true) :
    brSchutzAm k m e = true := by
  rw [schutzAm_erloschen_iff k m e e h hne he he2]
  have := schutzende_untergrenze k e he he2
  exact ⟨hann, by omega⟩

/-- **Satz (mindestens 89 Tage Schutz nach dem Erlöschen):** Jeder gültige Tag ab 2000, der von der Annahme der Wahl an höchstens 89 Tage nach dem Erlöschen liegt, ist geschützt. -/
theorem schutz_mindestens_89_tage (k : AVG.Fristen.Kalender) (m : BrMandat) (e t : Datum)
    (h : m.erloschenAm = some e) (hne : m.betriebDauerndEingestellt = false)
    (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) (ht : t.gueltig = true) (ht2 : 2000 ≤ t.jahr)
    (hann : Datum.le m.annahmeDerWahl t = true) (htag : Datum.toTag t ≤ Datum.toTag e + 89) :
    brSchutzAm k m t = true := by
  rw [schutzAm_erloschen_iff k m e t h hne ht ht2]
  have := schutzende_untergrenze k e he he2
  exact ⟨hann, by omega⟩

/-- **Satz (kein Schutz nach der Obergrenze):** Jeder gültige Tag ab 2000, der mehr als 92 Tage plus 14 Tage Verschiebung nach dem Erlöschen liegt, ist nicht mehr geschützt. -/
theorem kein_schutz_nach_obergrenze (k : AVG.Fristen.Kalender) (m : BrMandat) (e t : Datum)
    (h : m.erloschenAm = some e) (hne : m.betriebDauerndEingestellt = false)
    (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) (ht : t.gueltig = true) (ht2 : 2000 ≤ t.jahr)
    (htag : Datum.toTag e + 92 + AVG.Fristen.maxVerschiebung < Datum.toTag t) :
    brSchutzAm k m t = false := by
  have hn : ¬ brSchutzAm k m t = true := by
    rw [schutzAm_erloschen_iff k m e t h hne ht ht2]
    have hob := schutzende_obergrenze k e he he2
    intro hh
    have hh2 := hh.2
    exact absurd (Nat.lt_of_lt_of_le htag (Nat.le_trans hh2 hob)) (Nat.lt_irrefl _)
  simpa using hn

/-- **Satz (dauernde Einstellung des Betriebes, § 120 Abs 3 letzter Halbsatz):** Ist die Mitgliedschaft erloschen und der Betrieb dauernd eingestellt, ist der Schutz an einem Tag `t` genau dann gegeben,
    wenn die Annahme der Wahl nicht nach `t` und `t` nicht nach dem Ablauf der Tätigkeitsdauer liegt; das Datum des Erlöschens und der Kalender spielen keine Rolle (die Aussage gilt für jeden Kalender `k`). *Ausgewiesen:* folgt unmittelbar aus der Definition von `brSchutzAm` (kein Befund über das Recht). -/
theorem schutz_bei_einstellung (k : AVG.Fristen.Kalender) (m : BrMandat) (e t : Datum)
    (h : m.erloschenAm = some e) (hne : m.betriebDauerndEingestellt = true) :
    brSchutzAm k m t = true ↔
      Datum.le m.annahmeDerWahl t = true ∧ Datum.le t m.ablaufTaetigkeitsdauer = true := by
  simp [brSchutzAm, brMandatsschutz, h, hne]

/-- **Satz (laufender Schutz):** Solange die Mitgliedschaft besteht, ist jeder Tag ab der Annahme der Wahl geschützt (kein Ende, kein Kalender nötig). Modellgrenze: Die dauernde Einstellung des Betriebs (§ 120 Abs 3) wird nur bei erloschener Mitgliedschaft berücksichtigt. *Ausgewiesen:* folgt unmittelbar aus der Definition von `brSchutzAm` (kein Befund über das Recht). -/
theorem schutz_laufend (k : AVG.Fristen.Kalender) (m : BrMandat) (t : Datum) (h : m.erloschenAm = none) :
    brSchutzAm k m t = Datum.le m.annahmeDerWahl t := by
  simp [brSchutzAm, brMandatsschutz, h]

/-- **Satz (keine Lücke im Schutz eines einzelnen Mandats):** *Ausgewiesen* (folgt aus den Definitionen, kein Befund über das Recht). Ist das Mitglied an einem Tag `t` geschützt, ist es an jedem Tag `s` geschützt, der nicht vor der Annahme der Wahl und nicht nach `t` liegt (für jeden Kalender, jedes Mandat, beliebige Werte). -/
theorem schutz_intervall (k : AVG.Fristen.Kalender) (m : BrMandat) (s t : Datum)
    (ht : brSchutzAm k m t = true) (hs1 : Datum.le m.annahmeDerWahl s = true) (hs2 : Datum.le s t = true) :
    brSchutzAm k m s = true := by
  unfold brSchutzAm at ht ⊢
  simp only [Bool.and_eq_true] at ht ⊢
  refine ⟨hs1, ?_⟩
  cases hm : brMandatsschutz k m with
  | laufend => simp
  | bis e =>
    rw [hm] at ht
    exact le_trans' s t e hs2 ht.2
  | keinSchutz => rw [hm] at ht; simp at ht
  | offen => rw [hm] at ht; simp at ht

/-- Beispiele (Nicht-Leerheit): Annahme am 10. 1. 2026, Erlöschen am 30. 9. 2026: Ende des Schutzes am 30. 12. 2026 (ein Mittwoch, kein freier Tag; drei Monate nach dem 30. 9.), am 31. 12. 2026 nicht mehr.
    Der Tag des Erlöschens ist geschützt, der Tag vor der Annahme nicht. -/
example :
    let m : BrMandat := { annahmeDerWahl := ⟨2026, 1, 10⟩, erloschenAm := some ⟨2026, 9, 30⟩, betriebDauerndEingestellt := false, ablaufTaetigkeitsdauer := ⟨2031, 1, 9⟩ }
    brSchutzAm AVG.Fristen.kalender2026 m ⟨2026, 9, 30⟩ = true ∧
    brSchutzAm AVG.Fristen.kalender2026 m ⟨2026, 12, 30⟩ = true ∧
    brSchutzAm AVG.Fristen.kalender2026 m ⟨2026, 12, 31⟩ = false ∧
    brSchutzAm AVG.Fristen.kalender2026 m ⟨2027, 1, 1⟩ = false ∧
    brSchutzAm AVG.Fristen.kalender2026 m ⟨2026, 1, 9⟩ = false := by
  decide +kernel

/-! ## Wirkung der Zustimmung (§ 120 Abs 1, § 122 Abs 3 ArbVG) -/

/-- **Satz (Kündigung):** Die Kündigung eines Betriebsratsmitglieds ist wegen § 120 genau dann rechtsunwirksam, wenn das Mitglied geschützt ist und das Gericht nicht vorher zugestimmt hat
    (für jede Zustimmungslage). Eine nachträgliche Zustimmung heilt die Kündigung nicht. *Ausgewiesen:* folgt unmittelbar aus der Definition von `kuendigungWirkung120` (kein Befund über das Recht). -/
theorem kuendigung_unwirksam_gdw (g : Bool) (z : Zustimmung120) :
    kuendigungWirkung120 g z = .rechtsunwirksam ↔ g = true ∧ z ≠ .vorher := by
  cases g <;> cases z <;> simp [kuendigungWirkung120]

/-- **Satz (nachträgliche Zustimmung zur Entlassung, § 122 Abs 3):** Bei einem geschützten Mitglied wirkt eine nachträglich erteilte Zustimmung genau dann, wenn der Grund Z 2 (Straftat) oder Z 5
    (Tätlichkeit oder erhebliche Ehrverletzung) ist. *Ausgewiesen:* folgt unmittelbar aus der Definition von `entlassungWirkung120` (kein Befund über das Recht). -/
theorem entlassung_nachtraeglich_gdw (grund : BrEntlassungsgrund) :
    entlassungWirkung120 true grund .nachtraeglichErteilt = .nichtWegenSchutzUnwirksam ↔
      grund = .straftat ∨ grund = .taetlichkeitOderEhrverletzung := by
  cases grund <;> simp [entlassungWirkung120, nachtraeglichMoeglich]

/-- **Satz (zwei von fünf):** Von den fünf Entlassungsgründen des § 122 Abs 1 lassen genau zwei die nachträgliche Zustimmung zu. *Ausgewiesen:* folgt unmittelbar aus der Definition von `Betriebsratsschutz.nachtraeglichMoeglich` (kein Befund über das Recht). -/
theorem nachtraeglich_zwei_von_fuenf :
    ([BrEntlassungsgrund.irrtum, .straftat, .untreueOderVorteile, .geheimnisverratOderNebengeschaeft,
      .taetlichkeitOderEhrverletzung].filter nachtraeglichMoeglich).length = 2 := by
  decide

/-- **Satz (Wirkung hängt vom Grund nur bei nachträglicher Zustimmung ab):** Außer bei nachträglich erteilter Zustimmung wirkt eine Entlassung bei jedem Grund wie eine Kündigung. *Ausgewiesen:* folgt unmittelbar aus der Definition von `entlassungWirkung120` (kein Befund über das Recht). -/
theorem wirkung_nur_bei_nachtraeglich_vom_grund_abhaengig (g : Bool) (grund : BrEntlassungsgrund) (z : Zustimmung120)
    (h : z ≠ .nachtraeglichErteilt) :
    entlassungWirkung120 g grund z = kuendigungWirkung120 g z := by
  cases g <;> cases z <;> simp_all [entlassungWirkung120, kuendigungWirkung120]

/-- **Satz (Entlassung nie strenger als Kündigung):** Wirkt eine Kündigung bei einer Zustimmungslage nicht als rechtsunwirksam, gilt dasselbe für die Entlassung bei jedem Grund. *Ausgewiesen:* folgt unmittelbar aus der Definition von `entlassungWirkung120` (kein Befund über das Recht). -/
theorem entlassung_nie_strenger_als_kuendigung (g : Bool) (grund : BrEntlassungsgrund) (z : Zustimmung120)
    (h : kuendigungWirkung120 g z = .nichtWegenSchutzUnwirksam) :
    entlassungWirkung120 g grund z = .nichtWegenSchutzUnwirksam := by
  cases g <;> cases z <;> simp_all [entlassungWirkung120, kuendigungWirkung120]

/-- **Satz (Entlassung kann milder sein):** Es gibt eine Lage, in der die Kündigung rechtsunwirksam, die Entlassung aber wirksam ist (nachträglich erteilte Zustimmung bei einer Straftat). *Ausgewiesen:* folgt unmittelbar aus der Definition von `entlassungWirkung120` (kein Befund über das Recht). -/
theorem entlassung_milder_moeglich :
    ∃ (g : Bool) (grund : BrEntlassungsgrund) (z : Zustimmung120),
      kuendigungWirkung120 g z = .rechtsunwirksam ∧ entlassungWirkung120 g grund z = .nichtWegenSchutzUnwirksam :=
  ⟨true, .straftat, .nachtraeglichErteilt, by decide, by decide⟩

/-! ## Voraussetzungen der gerichtlichen Zustimmung (§ 121, § 122 ArbVG) -/

/-- Hilfssatz: `und` ist `ja` genau dann, wenn beide `ja` sind. -/
theorem und_eq_ja (a b : Wertung) : und a b = ja ↔ a = ja ∧ b = ja := by
  cases a <;> cases b <;> simp [und]

/-- Hilfssatz: `oder` ist `ja` genau dann, wenn eines `ja` ist. -/
theorem oder_eq_ja (a b : Wertung) : oder a b = ja ↔ a = ja ∨ b = ja := by
  cases a <;> cases b <;> simp [oder]

/-- Hilfssatz: `und` ist `nein` genau dann, wenn eines `nein` ist. -/
theorem und_eq_nein (a b : Wertung) : und a b = nein ↔ a = nein ∨ b = nein := by
  cases a <;> cases b <;> simp [und]

/-- Hilfssatz: `oder` ist `nein` genau dann, wenn beide `nein` sind. -/
theorem oder_eq_nein (a b : Wertung) : oder a b = nein ↔ a = nein ∧ b = nein := by
  cases a <;> cases b <;> simp [oder]

/-- Hilfssatz: `nicht` ist `ja` genau dann, wenn das Argument `nein` ist. -/
theorem nicht_eq_ja (a : Wertung) : nicht a = ja ↔ a = nein := by
  cases a <;> simp [nicht]

/-- Hilfssatz: `nicht` ist `nein` genau dann, wenn das Argument `ja` ist. -/
theorem nicht_eq_nein (a : Wertung) : nicht a = nein ↔ a = ja := by
  cases a <;> simp [nicht]

/-- **Satz (§ 121, taxativ nach RS0110651):** Die Voraussetzung der Zustimmung zur Kündigung ist genau dann erfüllt, wenn einer der drei Gründe feststeht: Z 1 (Einstellung oder Einschränkung und
    Nachweis, dass keine Weiterbeschäftigung ohne erheblichen Schaden möglich ist), Z 2 (Unfähigkeit, keine absehbare Wiederherstellung, Weiterbeschäftigung nicht zumutbar) oder Z 3 (beharrliche
    Pflichtverletzung, Unzumutbarkeit aus Gründen der Arbeitsdisziplin, Mandatsschutzklausel verneint). Ein anderer Grund kommt nicht vor. *Ausgewiesen:* folgt unmittelbar aus der Definition von `voraussetzung121` (kein Befund über das Recht). -/
theorem voraussetzung121_erfuellt_gdw (k : Kuendigung121) :
    voraussetzung121 k = .erfuellt ↔
      (k.einstellungOderEinschraenkung = ja ∧ k.nachweisKeineWeiterbeschaeftigung = ja) ∨
      (k.arbeitsunfaehig = ja ∧ k.wiederherstellungAbsehbar = nein ∧ k.weiterbeschaeftigungZumutbarKrank = nein) ∨
      (k.beharrlich = ja ∧ k.unzumutbarDisziplin = ja ∧ k.mandatsklausel = nein) := by
  unfold voraussetzung121
  generalize hw : oder (und k.einstellungOderEinschraenkung k.nachweisKeineWeiterbeschaeftigung)
      (oder (und k.arbeitsunfaehig (und (nicht k.wiederherstellungAbsehbar) (nicht k.weiterbeschaeftigungZumutbarKrank)))
        (und k.beharrlich (und k.unzumutbarDisziplin (nicht k.mandatsklausel)))) = w
  have : (voraussetzungAus w = .erfuellt) ↔ w = ja := by cases w <;> simp [voraussetzungAus]
  rw [this, ← hw]
  simp only [oder_eq_ja, und_eq_ja, nicht_eq_ja]

/-- **Satz (§ 121, Ausschluss):** Die Voraussetzung ist genau dann `nichtErfuellt`, wenn jeder der drei Gründe feststehend ausscheidet (bei jedem Grund steht eine seiner Voraussetzungen als verneint fest). *Ausgewiesen:* folgt unmittelbar aus der Definition von `voraussetzung121` (kein Befund über das Recht). -/
theorem voraussetzung121_nichtErfuellt_gdw (k : Kuendigung121) :
    voraussetzung121 k = .nichtErfuellt ↔
      (k.einstellungOderEinschraenkung = nein ∨ k.nachweisKeineWeiterbeschaeftigung = nein) ∧
      (k.arbeitsunfaehig = nein ∨ k.wiederherstellungAbsehbar = ja ∨ k.weiterbeschaeftigungZumutbarKrank = ja) ∧
      (k.beharrlich = nein ∨ k.unzumutbarDisziplin = nein ∨ k.mandatsklausel = ja) := by
  unfold voraussetzung121
  generalize hw : oder (und k.einstellungOderEinschraenkung k.nachweisKeineWeiterbeschaeftigung)
      (oder (und k.arbeitsunfaehig (und (nicht k.wiederherstellungAbsehbar) (nicht k.weiterbeschaeftigungZumutbarKrank)))
        (und k.beharrlich (und k.unzumutbarDisziplin (nicht k.mandatsklausel)))) = w
  have : (voraussetzungAus w = .nichtErfuellt) ↔ w = nein := by cases w <;> simp [voraussetzungAus]
  rw [this, ← hw]
  simp only [oder_eq_nein, und_eq_nein, nicht_eq_nein]

/-- **Satz (feststehend schlägt offen, § 121 Z 3):** Steht die Mandatsschutzklausel fest (entschuldbares Verhalten in Ausübung des Mandats) und scheiden Z 1 und Z 2 aus, ist die Voraussetzung `nichtErfuellt`, auch wenn die
    beharrliche Pflichtverletzung und die Unzumutbarkeit nach Z 3 offen sind. -/
theorem klausel_schliesst_z3_aus_auch_bei_offenem_rest (k : Kuendigung121)
    (hk : k.mandatsklausel = ja) (hz1 : k.einstellungOderEinschraenkung = nein)
    (hz2 : k.arbeitsunfaehig = nein) :
    voraussetzung121 k = .nichtErfuellt := by
  rw [voraussetzung121_nichtErfuellt_gdw]
  exact ⟨Or.inl hz1, Or.inl hz2, Or.inr (Or.inr hk)⟩

/-- **Satz (§ 122 Abs 1 und 2):** Die Voraussetzung der Zustimmung zur Entlassung ist genau dann erfüllt, wenn ein Grund feststeht (Z 1 Irrtum, Z 2 Straftat, Z 3 Untreue ohne Klausel oder Vorteile,
    Z 4 Geheimnisverrat ohne Klausel oder Nebengeschäft, Z 5 Tätlichkeit ohne Klausel) und die Weiterbeschäftigung nicht zumutbar ist. *Ausgewiesen:* folgt unmittelbar aus der Definition von `voraussetzung122` (kein Befund über das Recht). -/
theorem voraussetzung122_erfuellt_gdw (e : Entlassung122) :
    voraussetzung122 e = .erfuellt ↔
      (e.irrtum = ja ∨ e.straftat = ja ∨ (e.untreue = ja ∧ e.mandatsklausel = nein) ∨ e.vorteile = ja ∨
        (e.geheimnisverrat = ja ∧ e.mandatsklausel = nein) ∨ e.nebengeschaeft = ja ∨
        (e.taetlichkeit = ja ∧ e.mandatsklausel = nein)) ∧ e.weiterbeschaeftigungZumutbar = nein := by
  unfold voraussetzung122
  generalize hw : und
      (oder e.irrtum (oder e.straftat (oder (und e.untreue (nicht e.mandatsklausel)) (oder e.vorteile
        (oder (und e.geheimnisverrat (nicht e.mandatsklausel)) (oder e.nebengeschaeft (und e.taetlichkeit (nicht e.mandatsklausel))))))))
      (nicht e.weiterbeschaeftigungZumutbar) = w
  have : (voraussetzungAus w = .erfuellt) ↔ w = ja := by cases w <;> simp [voraussetzungAus]
  rw [this, ← hw]
  simp only [oder_eq_ja, und_eq_ja, nicht_eq_ja]

/-- Hilfssatz: `und` mit `nein` rechts ist `nein`. -/
theorem und_nein_rechts (a : Wertung) : und a nein = nein := by cases a <;> rfl

/-- **Satz (feststehend schlägt offen, § 122 Abs 2):** Ist die Weiterbeschäftigung zumutbar, ist die Voraussetzung `nichtErfuellt`, gleichgültig, ob Entlassungsgründe feststehen, offen oder verneint sind. -/
theorem zumutbarkeit_schliesst_entlassung_aus (e : Entlassung122) (h : e.weiterbeschaeftigungZumutbar = ja) :
    voraussetzung122 e = .nichtErfuellt := by
  have hn : nicht e.weiterbeschaeftigungZumutbar = nein := by rw [h]; rfl
  unfold voraussetzung122
  rw [hn, und_nein_rechts]
  rfl

/-- **Satz (Mandatsschutzklausel, § 120 Abs 1 Satz 3):** Die Klausel berührt die Straftat (Z 2) nicht: Steht eine Straftat fest und ist die Weiterbeschäftigung nicht zumutbar, ist die Voraussetzung
    erfüllt, ob die Klausel `ja`, `nein` oder `offen` ist. -/
theorem klausel_beruehrt_straftat_nicht (e : Entlassung122) (hs : e.straftat = ja)
    (hz : e.weiterbeschaeftigungZumutbar = nein) :
    voraussetzung122 e = .erfuellt := by
  rw [voraussetzung122_erfuellt_gdw]
  exact ⟨Or.inr (Or.inl hs), hz⟩

/-- **Satz (Mandatsschutzklausel):** Auch der Irrtum (Z 1) bleibt von der Klausel unberührt (bei unzumutbarer Weiterbeschäftigung, jede Klausel). -/
theorem klausel_beruehrt_irrtum_nicht (e : Entlassung122) (hs : e.irrtum = ja)
    (hz : e.weiterbeschaeftigungZumutbar = nein) :
    voraussetzung122 e = .erfuellt := by
  rw [voraussetzung122_erfuellt_gdw]
  exact ⟨Or.inl hs, hz⟩

/-- **Satz (Mandatsschutzklausel):** Auch Vorteile (Z 3 zweiter Satzteil) und Nebengeschäft (Z 4 zweiter Satzteil) bleiben unberührt. -/
theorem klausel_beruehrt_vorteile_nebengeschaeft_nicht (e : Entlassung122)
    (h : e.vorteile = ja ∨ e.nebengeschaeft = ja) (hz : e.weiterbeschaeftigungZumutbar = nein) :
    voraussetzung122 e = .erfuellt := by
  rw [voraussetzung122_erfuellt_gdw]
  rcases h with h | h
  · exact ⟨Or.inr (Or.inr (Or.inr (Or.inl h))), hz⟩
  · exact ⟨Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))), hz⟩

/-- **Satz (Mandatsschutzklausel wirkt, § 122 Abs 1):** Bei Untreue (Z 3 erster Satzteil), Geheimnisverrat (Z 4 erster Satzteil) und Tätlichkeit (Z 5) allein, ohne anderen Grund, schließt die feststehende Klausel die Voraussetzung aus. -/
theorem klausel_wirkt_bei_z3_z4_z5 (e : Entlassung122) (hk : e.mandatsklausel = ja)
    (h1 : e.irrtum = nein) (h2 : e.straftat = nein) (h4 : e.vorteile = nein) (h6 : e.nebengeschaeft = nein) :
    voraussetzung122 e = .nichtErfuellt := by
  have hn : nicht e.mandatsklausel = nein := by rw [hk]; rfl
  unfold voraussetzung122
  simp only [hn, und_nein_rechts, h1, h2, h4, h6, oder]
  rfl

/-- **Satz (kein Grund):** Steht kein Grund des § 122 Abs 1 fest (alle verneint), ist die Voraussetzung `nichtErfuellt`, was auch immer Klausel und Zumutbarkeit sind. -/
theorem voraussetzung122_kein_grund (e : Entlassung122) (h1 : e.irrtum = nein) (h2 : e.straftat = nein)
    (h3 : e.untreue = nein) (h4 : e.vorteile = nein) (h5 : e.geheimnisverrat = nein)
    (h6 : e.nebengeschaeft = nein) (h7 : e.taetlichkeit = nein) :
    voraussetzung122 e = .nichtErfuellt := by
  unfold voraussetzung122
  simp [h1, h2, h3, h4, h5, h6, h7, und, oder, voraussetzungAus]

/-! ## Monotonie (Schnittstelle `Grundlagen.WertungSchnittstelle`) -/

/-- Verfeinerung des Sachverhalts einer Kündigung: Jede Wertung wird verfeinert (entschieden oder gleich). -/
def Kuendigung121.Verfeinert (a b : Kuendigung121) : Prop :=
  Wertung.Verfeinert a.einstellungOderEinschraenkung b.einstellungOderEinschraenkung ∧
  Wertung.Verfeinert a.nachweisKeineWeiterbeschaeftigung b.nachweisKeineWeiterbeschaeftigung ∧
  Wertung.Verfeinert a.arbeitsunfaehig b.arbeitsunfaehig ∧
  Wertung.Verfeinert a.wiederherstellungAbsehbar b.wiederherstellungAbsehbar ∧
  Wertung.Verfeinert a.weiterbeschaeftigungZumutbarKrank b.weiterbeschaeftigungZumutbarKrank ∧
  Wertung.Verfeinert a.beharrlich b.beharrlich ∧
  Wertung.Verfeinert a.unzumutbarDisziplin b.unzumutbarDisziplin ∧
  Wertung.Verfeinert a.mandatsklausel b.mandatsklausel

/-- Verfeinerung des Sachverhalts einer Entlassung: Jede Wertung wird verfeinert. -/
def Entlassung122.Verfeinert (a b : Entlassung122) : Prop :=
  Wertung.Verfeinert a.irrtum b.irrtum ∧ Wertung.Verfeinert a.straftat b.straftat ∧
  Wertung.Verfeinert a.untreue b.untreue ∧ Wertung.Verfeinert a.vorteile b.vorteile ∧
  Wertung.Verfeinert a.geheimnisverrat b.geheimnisverrat ∧ Wertung.Verfeinert a.nebengeschaeft b.nebengeschaeft ∧
  Wertung.Verfeinert a.taetlichkeit b.taetlichkeit ∧ Wertung.Verfeinert a.mandatsklausel b.mandatsklausel ∧
  Wertung.Verfeinert a.weiterbeschaeftigungZumutbar b.weiterbeschaeftigungZumutbar

open Grundlagen.WertungSchnittstelle in
/-- Der Sachverhalt einer Kündigung als verfeinerbare Eingabe: entschieden heißt, keine Wertung ist offen. -/
instance : Verfeinerbar Kuendigung121 :=
  ⟨Kuendigung121.Verfeinert, fun k =>
    k.einstellungOderEinschraenkung ≠ offen ∧ k.nachweisKeineWeiterbeschaeftigung ≠ offen ∧ k.arbeitsunfaehig ≠ offen ∧
    k.wiederherstellungAbsehbar ≠ offen ∧ k.weiterbeschaeftigungZumutbarKrank ≠ offen ∧ k.beharrlich ≠ offen ∧
    k.unzumutbarDisziplin ≠ offen ∧ k.mandatsklausel ≠ offen⟩

open Grundlagen.WertungSchnittstelle in
/-- Der Sachverhalt einer Entlassung als verfeinerbare Eingabe. -/
instance : Verfeinerbar Entlassung122 :=
  ⟨Entlassung122.Verfeinert, fun e =>
    e.irrtum ≠ offen ∧ e.straftat ≠ offen ∧ e.untreue ≠ offen ∧ e.vorteile ≠ offen ∧ e.geheimnisverrat ≠ offen ∧
    e.nebengeschaeft ≠ offen ∧ e.taetlichkeit ≠ offen ∧ e.mandatsklausel ≠ offen ∧ e.weiterbeschaeftigungZumutbar ≠ offen⟩

open Grundlagen.WertungSchnittstelle in
/-- Die Voraussetzung der gerichtlichen Zustimmung als flacher Ergebnistyp: `offen` wird von jedem Wert verfeinert. -/
instance : Verfeinerbar GerichtsVoraussetzung := Verfeinerbar.flach GerichtsVoraussetzung.offen

/-- Hilfssatz: Aus einer verfeinerten Wertung folgt die verfeinerte Voraussetzung. -/
theorem voraussetzungAus_mono {a b : Wertung} (h : Wertung.Verfeinert a b) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert (voraussetzungAus a) (voraussetzungAus b) := by
  rcases h with h | h
  · subst h; exact Or.inl rfl
  · subst h; exact Or.inr rfl

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie, § 121):** Verfeinert man den Sachverhalt der Kündigung (entscheidet man offene Wertungen), verfeinert sich die Voraussetzung: Ein entschiedenes Ergebnis ändert sich nicht, ein offenes
    wird höchstens entschieden. -/
theorem voraussetzung121_monoton : Monoton voraussetzung121 := by
  intro a b h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  unfold voraussetzung121
  refine voraussetzungAus_mono ?_
  exact Wertung.oder_mono (Wertung.und_mono h1 h2)
    (Wertung.oder_mono (Wertung.und_mono h3 (Wertung.und_mono (Wertung.nicht_mono h4) (Wertung.nicht_mono h5)))
      (Wertung.und_mono h6 (Wertung.und_mono h7 (Wertung.nicht_mono h8))))

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie, § 122):** wie `voraussetzung121_monoton` für die Entlassung. -/
theorem voraussetzung122_monoton : Monoton voraussetzung122 := by
  intro a b h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  unfold voraussetzung122
  refine voraussetzungAus_mono ?_
  exact Wertung.und_mono
    (Wertung.oder_mono h1 (Wertung.oder_mono h2 (Wertung.oder_mono (Wertung.und_mono h3 (Wertung.nicht_mono h8))
      (Wertung.oder_mono h4 (Wertung.oder_mono (Wertung.und_mono h5 (Wertung.nicht_mono h8))
        (Wertung.oder_mono h6 (Wertung.und_mono h7 (Wertung.nicht_mono h8))))))))
    (Wertung.nicht_mono h9)

open Grundlagen.WertungSchnittstelle in
/-- **Satz (bestimmt bleibt bestimmt, § 121):** Ist die Voraussetzung bei einem Sachverhalt entschieden, bleibt sie bei jeder Verfeinerung dieselbe (aus der Monotonie und der Maximalität entschiedener Werte). -/
theorem voraussetzung121_bestimmt_bleibt (a b : Kuendigung121) (h : Verfeinerbar.Verfeinert a b)
    (he : Verfeinerbar.Entschieden (voraussetzung121 a)) : voraussetzung121 b = voraussetzung121 a :=
  Monoton.bestimmt_bleibt (Verfeinerbar.flach_maximal GerichtsVoraussetzung.offen) voraussetzung121_monoton h he

open Grundlagen.WertungSchnittstelle in
/-- **Satz (bestimmt bleibt bestimmt, § 122):** wie `voraussetzung121_bestimmt_bleibt` für die Entlassung. -/
theorem voraussetzung122_bestimmt_bleibt (a b : Entlassung122) (h : Verfeinerbar.Verfeinert a b)
    (he : Verfeinerbar.Entschieden (voraussetzung122 a)) : voraussetzung122 b = voraussetzung122 a :=
  Monoton.bestimmt_bleibt (Verfeinerbar.flach_maximal GerichtsVoraussetzung.offen) voraussetzung122_monoton h he

/-! ## Entschiedene Eingaben (Schnittstelle, Issue #948) -/

open Grundlagen.WertungSchnittstelle in
/-- Ist keine der acht Wertungen zur Kündigung offen, ändert keine Verfeinerung den Sachverhalt (§ 121 ArbVG). -/
theorem kuendigung121_entschiedenMaximal : EntschiedenMaximal Kuendigung121 := by
  refine ⟨fun x => ?_, fun x y hx hxy => ?_⟩
  · exact ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩
  obtain ⟨x0, x1, x2, x3, x4, x5, x6, x7⟩ := x
  obtain ⟨y0, y1, y2, y3, y4, y5, y6, y7⟩ := y
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7⟩ := hx
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩ := hxy
  obtain rfl : y0 = x0 := wertung_maximal.2 _ _ d0 h0
  obtain rfl : y1 = x1 := wertung_maximal.2 _ _ d1 h1
  obtain rfl : y2 = x2 := wertung_maximal.2 _ _ d2 h2
  obtain rfl : y3 = x3 := wertung_maximal.2 _ _ d3 h3
  obtain rfl : y4 = x4 := wertung_maximal.2 _ _ d4 h4
  obtain rfl : y5 = x5 := wertung_maximal.2 _ _ d5 h5
  obtain rfl : y6 = x6 := wertung_maximal.2 _ _ d6 h6
  obtain rfl : y7 = x7 := wertung_maximal.2 _ _ d7 h7
  rfl

open Grundlagen.WertungSchnittstelle in
/-- Die Umkehrung dazu: Entschieden ist `Kuendigung121` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem kuendigung121_entschieden_gdw (x : Kuendigung121) :
    Verfeinerbar.Entschieden x ↔ ∀ y, Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => kuendigung121_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h ⟨(entscheideWertung x.einstellungOderEinschraenkung .ja),
      (entscheideWertung x.nachweisKeineWeiterbeschaeftigung .ja), (entscheideWertung x.arbeitsunfaehig .ja),
      (entscheideWertung x.wiederherstellungAbsehbar .ja),
      (entscheideWertung x.weiterbeschaeftigungZumutbarKrank .ja), (entscheideWertung x.beharrlich .ja),
      (entscheideWertung x.unzumutbarDisziplin .ja), (entscheideWertung x.mandatsklausel .ja)⟩
    ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg Kuendigung121.einstellungOderEinschraenkung he),
    ne (congrArg Kuendigung121.nachweisKeineWeiterbeschaeftigung he), ne (congrArg Kuendigung121.arbeitsunfaehig he),
    ne (congrArg Kuendigung121.wiederherstellungAbsehbar he),
    ne (congrArg Kuendigung121.weiterbeschaeftigungZumutbarKrank he), ne (congrArg Kuendigung121.beharrlich he),
    ne (congrArg Kuendigung121.unzumutbarDisziplin he), ne (congrArg Kuendigung121.mandatsklausel he)⟩

open Grundlagen.WertungSchnittstelle in
/-- Sind alle acht Wertungen entschieden, ist auch die Voraussetzung nach § 121 nicht offen. -/
theorem voraussetzung121_vollstaendig : Vollstaendig voraussetzung121 := by
  have hu : ∀ {v w : Wertung}, v ≠ .offen → w ≠ .offen → und v w ≠ .offen :=
    fun hv hw => und_vollstaendig (_, _) ⟨hv, hw⟩
  have ho : ∀ {v w : Wertung}, v ≠ .offen → w ≠ .offen → oder v w ≠ .offen :=
    fun hv hw => oder_vollstaendig (_, _) ⟨hv, hw⟩
  have hn : ∀ {v : Wertung}, v ≠ .offen → nicht v ≠ .offen := fun hv => nicht_vollstaendig _ hv
  have hg : ∀ {v : Wertung}, v ≠ .offen → voraussetzungAus v ≠ .offen := by
    intro v hv; cases v <;> first | exact absurd rfl hv | decide
  rintro ⟨x0, x1, x2, x3, x4, x5, x6, x7⟩ ⟨d0, d1, d2, d3, d4, d5, d6, d7⟩
  exact hg (ho (hu d0 d1) (ho (hu d2 (hu (hn d3) (hn d4))) (hu d5 (hu d6 (hn d7)))))

open Grundlagen.WertungSchnittstelle in
/-- Nicht-Leerheit: Ein Sachverhalt, in dem jede Wertung verneint ist, ist entschieden. -/
example : Verfeinerbar.Entschieden (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Kuendigung121) :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

open Grundlagen.WertungSchnittstelle in
/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : Kuendigung121) (h : Verfeinerbar.Verfeinert
    (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Kuendigung121) y) :
    y = (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Kuendigung121) :=
  (kuendigung121_entschieden_gdw _).1 ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩ y h

open Grundlagen.WertungSchnittstelle in
/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Verfeinerbar.Entschieden (voraussetzung121
    (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Kuendigung121)) :=
  voraussetzung121_vollstaendig _ ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

open Grundlagen.WertungSchnittstelle in
/-- Ist keine der neun Wertungen zur Entlassung offen, ändert keine Verfeinerung den Sachverhalt (§ 122 ArbVG). -/
theorem entlassung122_entschiedenMaximal : EntschiedenMaximal Entlassung122 := by
  refine ⟨fun x => ?_, fun x y hx hxy => ?_⟩
  · exact ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩
  obtain ⟨x0, x1, x2, x3, x4, x5, x6, x7, x8⟩ := x
  obtain ⟨y0, y1, y2, y3, y4, y5, y6, y7, y8⟩ := y
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8⟩ := hx
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := hxy
  obtain rfl : y0 = x0 := wertung_maximal.2 _ _ d0 h0
  obtain rfl : y1 = x1 := wertung_maximal.2 _ _ d1 h1
  obtain rfl : y2 = x2 := wertung_maximal.2 _ _ d2 h2
  obtain rfl : y3 = x3 := wertung_maximal.2 _ _ d3 h3
  obtain rfl : y4 = x4 := wertung_maximal.2 _ _ d4 h4
  obtain rfl : y5 = x5 := wertung_maximal.2 _ _ d5 h5
  obtain rfl : y6 = x6 := wertung_maximal.2 _ _ d6 h6
  obtain rfl : y7 = x7 := wertung_maximal.2 _ _ d7 h7
  obtain rfl : y8 = x8 := wertung_maximal.2 _ _ d8 h8
  rfl

open Grundlagen.WertungSchnittstelle in
/-- Die Umkehrung dazu: Entschieden ist `Entlassung122` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem entlassung122_entschieden_gdw (x : Entlassung122) :
    Verfeinerbar.Entschieden x ↔ ∀ y, Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => entlassung122_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h ⟨(entscheideWertung x.irrtum .ja), (entscheideWertung x.straftat .ja), (entscheideWertung x.untreue .ja),
      (entscheideWertung x.vorteile .ja), (entscheideWertung x.geheimnisverrat .ja),
      (entscheideWertung x.nebengeschaeft .ja), (entscheideWertung x.taetlichkeit .ja),
      (entscheideWertung x.mandatsklausel .ja), (entscheideWertung x.weiterbeschaeftigungZumutbar .ja)⟩
    ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg Entlassung122.irrtum he), ne (congrArg Entlassung122.straftat he),
    ne (congrArg Entlassung122.untreue he), ne (congrArg Entlassung122.vorteile he),
    ne (congrArg Entlassung122.geheimnisverrat he), ne (congrArg Entlassung122.nebengeschaeft he),
    ne (congrArg Entlassung122.taetlichkeit he), ne (congrArg Entlassung122.mandatsklausel he),
    ne (congrArg Entlassung122.weiterbeschaeftigungZumutbar he)⟩

open Grundlagen.WertungSchnittstelle in
/-- Sind alle neun Wertungen entschieden, ist auch die Voraussetzung nach § 122 nicht offen. -/
theorem voraussetzung122_vollstaendig : Vollstaendig voraussetzung122 := by
  have hu : ∀ {v w : Wertung}, v ≠ .offen → w ≠ .offen → und v w ≠ .offen :=
    fun hv hw => und_vollstaendig (_, _) ⟨hv, hw⟩
  have ho : ∀ {v w : Wertung}, v ≠ .offen → w ≠ .offen → oder v w ≠ .offen :=
    fun hv hw => oder_vollstaendig (_, _) ⟨hv, hw⟩
  have hn : ∀ {v : Wertung}, v ≠ .offen → nicht v ≠ .offen := fun hv => nicht_vollstaendig _ hv
  have hg : ∀ {v : Wertung}, v ≠ .offen → voraussetzungAus v ≠ .offen := by
    intro v hv; cases v <;> first | exact absurd rfl hv | decide
  rintro ⟨x0, x1, x2, x3, x4, x5, x6, x7, x8⟩ ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8⟩
  exact hg (hu (ho d0 (ho d1 (ho (hu d2 (hn d7)) (ho d3 (ho (hu d4 (hn d7)) (ho d5 (hu d6 (hn d7)))))))) (hn d8))

open Grundlagen.WertungSchnittstelle in
/-- Nicht-Leerheit: Ein Sachverhalt, in dem jede Wertung verneint ist, ist entschieden. -/
example : Verfeinerbar.Entschieden (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Entlassung122) :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

open Grundlagen.WertungSchnittstelle in
/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : Entlassung122) (h : Verfeinerbar.Verfeinert
    (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Entlassung122) y) :
    y = (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Entlassung122) :=
  (entlassung122_entschieden_gdw _).1 ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩ y h

open Grundlagen.WertungSchnittstelle in
/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Verfeinerbar.Entschieden (voraussetzung122
    (⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Entlassung122)) :=
  voraussetzung122_vollstaendig _ ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

end AustrianLawLean.ArbVG.BetriebsratsschutzAllaussagen
