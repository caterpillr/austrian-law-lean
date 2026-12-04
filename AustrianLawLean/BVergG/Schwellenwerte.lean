/-!
# Schwellenwerte und geschätzter Auftragswert (§§ 12, 13 BVergG 2018)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. BVergG 2018 § 12 (`NOR40206713`), § 13
(`NOR40206714`). Das Gesetz heißt im RIS „BVergG 2018“ (Gesetzesnummer 20010295).

Zitate:
* **§ 12 Abs 1 BVergG 2018:** „Verfahren von öffentlichen Auftraggebern zur Vergabe von Aufträgen
  erfolgen im Oberschwellenbereich, wenn der geschätzte Auftragswert 1. bei Liefer- und
  Dienstleistungsaufträgen, die von in Anhang III genannten öffentlichen Auftraggebern vergeben werden,
  mindestens 144 000 Euro (Anm. 1) beträgt; […] oder 2. bei Dienstleistungsaufträgen gemäß Anhang XVI
  mindestens 750 000 Euro beträgt, oder 3. bei allen übrigen Liefer- und Dienstleistungsaufträgen
  mindestens 221 000 Euro (Anm. 2) beträgt, oder 4. bei Bauaufträgen mindestens 5 548 000 Euro (Anm. 3)
  beträgt.“
* **§ 12 Abs 3 Satz 1 BVergG 2018:** „Verfahren von öffentlichen Auftraggebern zur Vergabe von Aufträgen
  erfolgen im Unterschwellenbereich, wenn der geschätzte Auftragswert die in Abs. 1 genannten Beträge
  nicht erreicht.“
* **Anmerkungen zu § 12 BVergG 2018** (im RIS-Text; die EU-Schwellen ändern sich per Kundmachung, hier
  BGBl. II Nr. 358/2019, Nr. 560/2021, Nr. 374/2023 und Nr. 214/2026): „Anm. 1: gemäß K, BGBl. II
  Nr. 358/2019, ab 1.1.2020: 139 000 Euro gemäß K, BGBl. II Nr. 560/2021, ab 1.1.2022: 140 000 Euro
  gemäß K, BGBl. II Nr. 374/2023, ab 1.1.2024: 143 000 Euro gemäß K, BGBl. II Nr. 214/2026, ab
  1.1.2026: 140 000 Euro Anm. 2: ab 1.1.2020: 214 000 Euro ab 1.1.2022: 215 000 Euro ab 1.1.2024:
  221 000 Euro ab 1.1.2026: 216 000 Euro Anm. 3: ab 1.1.2020: 5 350 000 Euro ab 1.1.2022: 5 382 000 Euro
  ab 1.1.2024: 5 538 000 Euro ab 1.1.2026: 5 404 000 Euro“
* **§ 13 Abs 1 und 2 BVergG 2018:** „Grundlage für die Berechnung des geschätzten Auftragswertes eines
  Auftrages ist der Gesamtwert ohne Umsatzsteuer, der vom öffentlichen Auftraggeber voraussichtlich zu
  zahlen ist. Bei dieser Berechnung ist der geschätzte Gesamtwert aller der zum Vorhaben gehörigen
  Leistungen einschließlich aller Optionen und etwaiger Vertragsverlängerungen, die in der Ausschreibung
  ausdrücklich vorgesehen werden sollen, zu berücksichtigen.“ „Sieht der öffentliche Auftraggeber
  Prämien oder Zahlungen an Bewerber oder Bieter vor, so hat er diese bei der Berechnung des geschätzten
  Auftragswertes zu berücksichtigen.“
* **§ 13 Abs 5 BVergG 2018:** „Die Wahl der angewandten Berechnungsmethode darf nicht den Zweck
  verfolgen, die Anwendung der Vorschriften dieses Bundesgesetzes zu umgehen. Sofern nicht sachliche
  Gründe vorliegen, darf ein Auftrag nicht so unterteilt werden, dass er nicht den Vorschriften dieses
  Bundesgesetzes für den Oberschwellenbereich unterliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "BVergG 2018 §12" --gericht Vwgh` (1 Treffer). Nur was im Wortlaut steht:
* **Ra 2021/04/0127 (VwGH, 25.6.2024, Rechtssatz, Stammrechtssatz Ro 2016/04/0053 RS 2):** „Bei
  Auftragsvergaben im Unterschwellenbereich sind (unter der Voraussetzung eines eindeutigen
  grenzüberschreitenden Interesses) die allgemeinen Grundregeln des AEUV sowie die daraus folgenden
  Grundsätze der Gleichbehandlung, der Nichtdiskriminierung und der Transparenz zu berücksichtigen
  […]“ Das Modell kennt weder das grenzüberschreitende Interesse noch die Grundregeln des AEUV (nicht
  modelliert); es sagt nur, in welchem Bereich ein Auftrag liegt.

## Befunde

* **Die Schwellenwerte 2026 liegen unter denen von 2024 (`schwellen_2026_unter_2024`):** Der Gesetzestext
  nennt 144 000, 221 000 und 5 548 000 Euro; die Anmerkungen weisen ab 1. Jänner 2026 140 000, 216 000
  und 5 404 000 Euro aus, ab 1. Jänner 2024 waren es 143 000, 221 000 und 5 538 000 Euro. Das Modell
  rechnet mit den Werten ab 2026 (Parameter `schwellen2026`), die Werte sind austauschbar.
* **Oberschwelle ist monoton im Wert (`oberschwelle_monoton`):** Wächst der geschätzte Auftragswert, kann
  ein Auftrag nie vom Ober- in den Unterschwellenbereich zurückfallen.
* **Bau hat die höchste Schwelle (`bau_schwelle_hoechste`):** Mit den Werten ab 2026 und mit denen ab 2024
  ist die Schwelle für Bauaufträge höher als jede andere.
* **Teilen ohne sachlichen Grund hilft nicht (`teilung_ohne_grund_nie_niedriger`):** Ohne sachlichen Grund
  zählt für jedes Los der Gesamtwert; ein Los kommt so nie in einen niedrigeren Bereich als der
  Auftrag insgesamt.

**Annahmen:** (1) Die Werte sind ganze Euro ohne Umsatzsteuer. (2) Für Dienstleistungsaufträge nach
Anhang XVI gilt im Modell nur Z 2 (750 000 Euro), nicht zusätzlich Z 1; der Wortlaut der Z 1 nimmt sie
nicht ausdrücklich aus. (3) Ob ein Auftraggeber in Anhang III genannt ist, ist ein Parameter. (4) Die
Verteilung nach § 13 Abs 5 gilt im Modell für alle Lose eines Vorhabens; der Wortlaut spricht nur vom
Oberschwellenbereich.

## Nicht modelliert

* Wettbewerbe (§ 12 Abs 2 und 3 Satz 2), die Sonderregel für Lieferaufträge des Bundesministeriums für
  Landesverteidigung (§ 12 Abs 1 Z 1 Halbsatz 2), die Anhänge III, IV und XVI selbst.
* § 13 Abs 3 und 4 (sachkundige Ermittlung, maßgeblicher Zeitpunkt, mehrere Organisationseinheiten),
  §§ 14 bis 19 (Sonderregeln der Berechnung, Rahmenvereinbarungen, wiederkehrende Aufträge).
* § 8 (Abgrenzung der Leistungsarten): ob ein gemischter Auftrag Bau, Lieferung oder Dienstleistung ist,
  gibt der Aufrufer als `Leistung` vor.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVergG.Schwellenwerte

/-- Die Leistungsart des Auftrags (§§ 5 bis 8 BVergG 2018; die Abgrenzung nach § 8 gibt der Aufrufer
    vor). -/
inductive Leistung where
  /-- Bauauftrag. -/
  | bau
  /-- Lieferauftrag. -/
  | lieferung
  /-- Dienstleistungsauftrag (nicht Anhang XVI). -/
  | dienstleistung
  /-- Dienstleistungsauftrag gemäß Anhang XVI (§ 12 Abs 1 Z 2). -/
  | dienstleistungAnhangXVI
  deriving DecidableEq, Repr

/-- Die Schwellenwerte des § 12 Abs 1 in ganzen Euro, ohne Umsatzsteuer. -/
structure Schwellen where
  /-- § 12 Abs 1 Z 1: Liefer- und Dienstleistungsaufträge von Auftraggebern des Anhangs III. -/
  anhangIIILD : Nat
  /-- § 12 Abs 1 Z 2: Dienstleistungsaufträge gemäß Anhang XVI. -/
  anhangXVI : Nat
  /-- § 12 Abs 1 Z 3: alle übrigen Liefer- und Dienstleistungsaufträge. -/
  uebrigeLD : Nat
  /-- § 12 Abs 1 Z 4: Bauaufträge. -/
  bau : Nat
  deriving DecidableEq, Repr

/-- Die Werte ab 1. Jänner 2026 laut Anmerkungen 1 bis 3 zu § 12 (Kundmachung BGBl. II Nr. 214/2026),
    Z 2 aus dem Gesetzestext. -/
def schwellen2026 : Schwellen := ⟨140000, 750000, 216000, 5404000⟩

/-- Die Werte ab 1. Jänner 2024 laut Anmerkungen (Kundmachung BGBl. II Nr. 374/2023). -/
def schwellen2024 : Schwellen := ⟨143000, 750000, 221000, 5538000⟩

/-- Die Zahlen im Gesetzestext selbst (vor den Kundmachungen der Anmerkungen). -/
def schwellenGesetzestext : Schwellen := ⟨144000, 750000, 221000, 5548000⟩

/-- § 12 Abs 1: Der Schwellenwert für eine Leistungsart; `anhangIII`: der Auftraggeber ist in Anhang III
    genannt. Anhang XVI geht der Z 1 im Modell vor (Annahme 2). -/
def schwelle (s : Schwellen) (art : Leistung) (anhangIII : Bool) : Nat :=
  match art with
  | .bau => s.bau
  | .dienstleistungAnhangXVI => s.anhangXVI
  | .lieferung | .dienstleistung => if anhangIII then s.anhangIIILD else s.uebrigeLD

/-- Ober- oder Unterschwellenbereich (§ 12 Abs 1 und 3). -/
inductive Bereich where
  /-- Der geschätzte Auftragswert erreicht die Schwelle (§ 12 Abs 1). -/
  | ober
  /-- Er erreicht sie nicht (§ 12 Abs 3). -/
  | unter
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 3: Der Bereich eines Auftrags nach dem geschätzten Auftragswert (ganze Euro, ohne
    Umsatzsteuer). -/
def bereich (s : Schwellen) (art : Leistung) (anhangIII : Bool) (wert : Nat) : Bereich :=
  if schwelle s art anhangIII ≤ wert then .ober else .unter

/-- Befund: Wächst der Auftragswert, fällt ein Auftrag nie vom Ober- in den Unterschwellenbereich. -/
theorem oberschwelle_monoton (s : Schwellen) (art : Leistung) (a : Bool) (w w' : Nat) (h : w ≤ w')
    (ho : bereich s art a w = .ober) : bereich s art a w' = .ober := by
  unfold bereich at ho ⊢
  split at ho <;> simp_all
  omega

/-- Befund: Die Schwelle für Bauaufträge ist höher als jede andere (mit den Werten ab 2026, ab 2024 und
    des Gesetzestextes). -/
theorem bau_schwelle_hoechste :
    ∀ s ∈ [schwellen2026, schwellen2024, schwellenGesetzestext],
      s.anhangIIILD ≤ s.bau ∧ s.uebrigeLD ≤ s.bau ∧ s.anhangXVI ≤ s.bau := by
  decide

/-- Befund: Die Werte ab 2026 liegen unter denen ab 2024 (Z 1, Z 3, Z 4). -/
theorem schwellen_2026_unter_2024 :
    schwellen2026.anhangIIILD < schwellen2024.anhangIIILD ∧
    schwellen2026.uebrigeLD < schwellen2024.uebrigeLD ∧
    schwellen2026.bau < schwellen2024.bau ∧
    schwellen2026.anhangXVI = schwellen2024.anhangXVI := by
  decide

/-- Beispiele (Nicht-Leerheit): beide Bereiche an der Schwelle. 139 999 Euro Lieferung eines
    Auftraggebers des Anhangs III: unter; 140 000: ober; derselbe Wert bei einem anderen Auftraggeber:
    unter; Bau mit 5 404 000 Euro: ober. -/
example :
    bereich schwellen2026 .lieferung true 139999 = .unter ∧
    bereich schwellen2026 .lieferung true 140000 = .ober ∧
    bereich schwellen2026 .lieferung false 140000 = .unter ∧
    bereich schwellen2026 .lieferung false 216000 = .ober ∧
    bereich schwellen2026 .bau false 5403999 = .unter ∧
    bereich schwellen2026 .bau false 5404000 = .ober ∧
    bereich schwellen2026 .dienstleistungAnhangXVI true 749999 = .unter := by
  decide

/-- § 13 Abs 1 und 2: Der geschätzte Auftragswert ist die Summe aller zum Vorhaben gehörigen Leistungen
    (ohne Umsatzsteuer) einschließlich der in der Ausschreibung vorgesehenen Optionen, Vertragsver-
    längerungen sowie Prämien oder Zahlungen an Bewerber oder Bieter. -/
def geschaetzterWert (leistungen : List Nat) (optionen verlaengerungen praemien : Nat) : Nat :=
  leistungen.sum + optionen + verlaengerungen + praemien

/-- Befund: Optionen, Verlängerungen und Prämien lassen den geschätzten Wert nie sinken. -/
theorem optionen_nie_weniger (l : List Nat) (o v p : Nat) :
    l.sum ≤ geschaetzterWert l o v p := by
  unfold geschaetzterWert
  omega

/-- § 13 Abs 5: Der für das Los maßgebliche Wert. Ohne sachlichen Grund für die Unterteilung zählt
    der Gesamtwert aller Lose; mit sachlichem Grund der Wert des Loses (Annahme 4). -/
def massgeblicherWert (sachlicherGrund : Bool) (lose : List Nat) (los : Nat) : Nat :=
  if sachlicherGrund then los else lose.sum

private theorem le_sum_of_mem (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ l.sum := by
  induction l with
  | nil => simp at h
  | cons a t ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have := ih h
      omega

/-- Befund: Ohne sachlichen Grund kommt ein Los nie in einen niedrigeren Bereich als der Auftrag
    insgesamt: wäre das Los im Oberschwellenbereich, ist es mit dem maßgeblichen Wert auch. -/
theorem teilung_ohne_grund_nie_niedriger (s : Schwellen) (art : Leistung) (a : Bool)
    (lose : List Nat) (los : Nat) (hm : los ∈ lose)
    (ho : bereich s art a los = .ober) :
    bereich s art a (massgeblicherWert false lose los) = .ober := by
  have h := le_sum_of_mem lose los hm
  exact oberschwelle_monoton s art a los _ h ho

/-- Beispiele: zwei Lose zu je 120 000 Euro (Lieferung, Auftraggeber des Anhangs III): einzeln unter
    der Schwelle; ohne sachlichen Grund zählt der Gesamtwert 240 000 Euro (ober); mit sachlichem Grund
    bleibt das Los unter der Schwelle. Beispiel für § 13 Abs 1: 100 000 Euro Grundauftrag mit Option
    von 50 000 Euro ergeben 150 000 Euro. -/
example :
    bereich schwellen2026 .lieferung true (massgeblicherWert true [120000, 120000] 120000) = .unter ∧
    bereich schwellen2026 .lieferung true (massgeblicherWert false [120000, 120000] 120000) = .ober ∧
    geschaetzterWert [100000] 50000 0 0 = 150000 := by
  decide

end AustrianLawLean.BVergG.Schwellenwerte
