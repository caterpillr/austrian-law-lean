import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Wohnbauförderungsbeitrag: Allaussagen (§§ 1, 2 WFBG 2018, Tarife der Länder)

Fassung: wie `WFBG.Wohnbaufoerderungsbeitrag` (RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0; WFBG 2018 § 1 `NOR40198320`,
§ 2 `NOR40218260`; Tarife der Länder wie dort, Wien `LWI40017920`: „jeweils 0,75 % der Bemessungsgrundlage“, Tirol `LTI40042083`:
„0,5 % der Bemessungsgrundlage“). Dieses Modul fügt nur Sätze hinzu, es ändert keine Definition.

Das Hauptmodul prüft einzelne Werte (3 000 Euro, die Höchstbeitragsgrundlage 2026). Hier stehen Aussagen für **alle** Bemessungsgrundlagen
und alle Länder.

Zitat § 2 Abs 1 letzter Satz WFBG 2018: „Die Bemessungsgrundlage ist je Dienstverhältnis mit der jeweiligen Höchstbeitragsgrundlage in der
Krankenversicherung nach dem Allgemeinen Sozialversicherungsgesetz, BGBl. Nr. 189/1955, begrenzt.“

## Befunde

* **Mehr Entgelt, nie weniger Beitrag (`beitrag_monoton`, `beitrag_bemessung_monoton`):** Für jedes Land und jede Höchstbeitragsgrundlage sinkt der
  Beitrag nicht, wenn das laufende Entgelt steigt. Wie jede Abrundung ist das nur schwach monoton: Eine Steigerung um einen Cent ändert den
  Beitrag meist nicht.
* **Über der Höchstbeitragsgrundlage kein Mehrbeitrag (`beitrag_ueber_deckel_gleich`):** Wer 30 mal die tägliche Höchstbeitragsgrundlage oder mehr
  verdient, zahlt im Monat denselben Beitrag wie auf der Höchstbeitragsgrundlage; der Höchstbeitrag ist `hoechstbeitrag`.
* **Rundung (`beitrag_abrundung`):** Der Beitrag ist nie mehr als der genaue Satz und um weniger als einen Cent kleiner. **Annahme des Modells**
  (Rundung ist im Normtext nicht geregelt, siehe Hauptmodul).
* **Wiener Mehrbelastung (`wien_mindestens_andere`, `wien_gleich_gdw`, `wien_mehrbelastung_hoechstens`):** Wien zahlt in keinem Fall weniger
  als ein anderes Land. Beide Beträge sind gleich genau dann, wenn die Bemessungsgrundlage unter 134 Cent liegt (beide 0) oder zwischen 200 und 266 Cent
  (beide 1 Cent); ab 267 Cent zahlt Wien immer mehr (`wien_ab_267_mehr`), dazwischen (134 bis 199 Cent) 1 Cent gegen 0. Die Mehrbelastung ist höchstens ein Viertel Prozent der Bemessungsgrundlage, also höchstens `bgl / 400 + 1` Cent (abgerundetes Viertel plus ein Cent).
* **Dienstverhältnisse nebeneinander (`bemessung_zwei_dienstverhaeltnisse`, `bemessung_zwei_gleich`; Aussagen über die Bemessungsgrundlage, nicht über den Beitrag; Annahme: eine Höchstbeitragsgrundlage, nur laufendes Entgelt):** Weil der Deckel je Dienstverhältnis
  gilt, ist die Summe der beiden Bemessungsgrundlagen mindestens so groß wie die Bemessungsgrundlage des zusammengerechneten Entgelts. Liegt die
  Summe der Entgelte nicht über der Höchstbeitragsgrundlage, sind beide gleich; darüber kann die Summe größer sein (Beispiel 2 · 5 000 Euro).

**Annahmen:** wie im Hauptmodul (Beträge in Cent, Tarif in Hundertstel Prozent, Rundung nach unten, laufendes Entgelt ohne Sonderzahlungen).

## Nicht modelliert

Wie im Hauptmodul; zusätzlich: Die Aussagen gelten für den Tarif der Landesgesetze im Stand vom 7. Dezember 2026 (`tarif`); ändert ein Land
seinen Tarif, gelten sie für Wien nur, solange Wien mehr verlangt als jedes andere Land (`wien_mindestens_andere` benutzt die gelesenen Werte).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WFBG.BeitragAllaussagen

open AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-- Die Beträge, auf die sich die Sätze beziehen, als Zahl: der Tarif in Hundertstel Prozent, `0` wenn nicht gelesen. -/
def satz (l : Land) : Nat := (tarif l).getD 0

/-- Der Beitrag einer Seite ist (bei gelesenem Tarif) `bgl * satz / 10000`, abgerundet (§ 2 Abs 2 WFBG 2018 mit dem Landestarif;
    Rundung: Annahme). -/
theorem beitrag_eq (l : Land) (bgl : Nat) : beitrag l bgl = some (bgl * satz l / 10000) := by
  cases l <;> simp [beitrag, tarif, satz]

/-- Alle Länder haben einen gelesenen Tarif (`tarif l ≠ none`), daher ist `beitrag` nie `none`. -/
theorem beitrag_gelesen (l : Land) (bgl : Nat) : (beitrag l bgl).isSome = true := by
  rw [beitrag_eq]; rfl

/-- Befund: Mehr Bemessungsgrundlage ergibt für jedes Land nie weniger Beitrag (§ 2 Abs 2 mit den Tarifen der Länder; Abrundung ist
    schwach monoton). -/
theorem beitrag_monoton (l : Land) (a b : Nat) (h : a ≤ b) :
    ∃ x y, beitrag l a = some x ∧ beitrag l b = some y ∧ x ≤ y := by
  refine ⟨a * satz l / 10000, b * satz l / 10000, beitrag_eq l a, beitrag_eq l b, ?_⟩
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Befund: Mehr laufendes Entgelt ergibt (nach dem Deckel des § 2 Abs 1) nie weniger Beitrag, für jede Höchstbeitragsgrundlage `hbgTag`. -/
theorem beitrag_bemessung_monoton (l : Land) (hbgTag a b : Nat) (h : a ≤ b) :
    ∃ x y, beitrag l (bemessung hbgTag a) = some x ∧ beitrag l (bemessung hbgTag b) = some y ∧ x ≤ y := by
  apply beitrag_monoton
  unfold bemessung
  exact (ASVG.Beitragsgrundlage.beitragsgrundlage_monoton hbgTag 30 { laufend := a } { laufend := b } h).1

/-- Der Höchstbeitrag einer Seite in Cent: der Beitrag auf der Höchstbeitragsgrundlage `30 * hbgTag`. -/
def hoechstbeitrag (l : Land) (hbgTag : Nat) : Nat := 30 * hbgTag * satz l / 10000

/-- Befund: Über der Höchstbeitragsgrundlage ändert sich der Beitrag nicht mehr (§ 2 Abs 1 letzter Satz): Wer `30 * hbgTag` oder mehr
    verdient, zahlt den Höchstbeitrag. -/
theorem beitrag_ueber_deckel_gleich (l : Land) (hbgTag laufend : Nat) (h : 30 * hbgTag ≤ laufend) :
    beitrag l (bemessung hbgTag laufend) = some (hoechstbeitrag l hbgTag) := by
  have : bemessung hbgTag laufend = 30 * hbgTag := by
    unfold bemessung ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.beitragsgrundlage
    simp only [Nat.min_def]
    split <;> omega
  rw [this, beitrag_eq]; rfl

/-- Beispiel zu `beitrag_ueber_deckel_gleich`: Mit 8 000 Euro und mit 20 000 Euro Entgelt zahlt man in Wien im Monat 2026 jeweils 51,97 Euro
    (der Höchstbeitrag); in Tirol 34,65 Euro. -/
example :
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 800000) = some 5197 ∧
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 2000000) = some 5197 ∧
    hoechstbeitrag .wien ASVG.Beitragsgrundlage.hbgTag2026 = 5197 ∧
    hoechstbeitrag .tirol ASVG.Beitragsgrundlage.hbgTag2026 = 3465 := by
  decide

/-- Beispiel zu `beitrag_ueber_deckel_gleich`, beide Seiten der Grenze: Bei 6 930,00 Euro (Grenze) zahlt man in Wien 51,97 Euro, bei 6 929,99 Euro
    noch 51,97 Euro abgerundet (51,9749), bei 6 900 Euro 51,75 Euro. -/
example :
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 693000) = some 5197 ∧
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 692999) = some 5197 ∧
    beitrag .wien (bemessung ASVG.Beitragsgrundlage.hbgTag2026 690000) = some 5175 := by
  decide

/-- Befund (Rundung, Annahme des Modells): Der Beitrag ist höchstens der genaue Satz und um weniger als einen Cent kleiner: für jedes
    Land und jede Bemessungsgrundlage `x` mit `beitrag = some x` gilt `x * 10000 ≤ bgl * satz` und `bgl * satz < (x + 1) * 10000`. -/
theorem beitrag_abrundung (l : Land) (bgl x : Nat) (h : beitrag l bgl = some x) :
    x * 10000 ≤ bgl * satz l ∧ bgl * satz l < (x + 1) * 10000 := by
  rw [beitrag_eq] at h
  have hx : x = bgl * satz l / 10000 := (Option.some.inj h).symm
  subst hx
  constructor <;> omega

/-- Beispiel zu `beitrag_abrundung`: 3 001,99 Euro in Wien: genau 22,5149 Euro, gezahlt 22,51 Euro. -/
example : beitrag .wien 300199 = some 2251 ∧ 2251 * 10000 ≤ 300199 * 75 ∧ 300199 * 75 < 2252 * 10000 := by
  decide

/-- Befund: Wien zahlt für jede Bemessungsgrundlage mindestens so viel wie jedes andere Land (nach den gelesenen Tarifen). -/
theorem wien_mindestens_andere (l : Land) (bgl : Nat) :
    ∃ x y, beitrag l bgl = some x ∧ beitrag .wien bgl = some y ∧ x ≤ y := by
  refine ⟨bgl * satz l / 10000, bgl * satz .wien / 10000, beitrag_eq l bgl, beitrag_eq .wien bgl, ?_⟩
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  cases l <;> decide

/-- Hilfssatz: Jedes Land außer Wien hat den Satz 50 (0,5 Prozent), Wien 75 (nach den gelesenen Tarifen, `tarif`). -/
theorem satz_andere (l : Land) (hl : l ≠ .wien) : satz l = 50 := by
  cases l <;> simp_all [satz, tarif]

/-- Hilfssatz: Ab 400 Cent liegt Wien um mindestens einen Cent über einem Land mit 0,5 Prozent (die Differenz der Sätze, 25 Hundertstel Prozent
    von 400 Cent, ist ein ganzer Cent). -/
theorem wien_ab_400_mehr (bgl : Nat) (h : 400 ≤ bgl) : bgl * 50 / 10000 < bgl * 75 / 10000 := by
  have e : bgl * 75 = bgl * 50 + (bgl * 25 - 10000) + 10000 := by omega
  have h1 : (bgl * 50 + (bgl * 25 - 10000) + 10000) / 10000 = (bgl * 50 + (bgl * 25 - 10000)) / 10000 + 1 :=
    Nat.add_div_right _ (by decide)
  have h2 : bgl * 50 / 10000 ≤ (bgl * 50 + (bgl * 25 - 10000)) / 10000 := Nat.div_le_div_right (by omega)
  rw [e, h1]; omega

/-- Hilfssatz (reine Zahlenaussage): Die abgerundeten Beträge zu 0,75 und 0,5 Prozent sind gleich genau dann, wenn die Bemessungsgrundlage
    unter 134 Cent oder zwischen 200 und 266 Cent liegt. -/
theorem rechnung_gleich_gdw (bgl : Nat) :
    bgl * 75 / 10000 = bgl * 50 / 10000 ↔ (bgl < 134 ∨ (200 ≤ bgl ∧ bgl < 267)) := by
  by_cases hb : bgl < 400
  · have key : ∀ b : Nat, b < 400 →
        (b * 75 / 10000 = b * 50 / 10000 ↔ (b < 134 ∨ (200 ≤ b ∧ b < 267))) := by
      decide +kernel
    exact key bgl hb
  · have := wien_ab_400_mehr bgl (by omega)
    constructor
    · intro h; omega
    · intro h; omega

/-- Befund (genau, beide Seiten): Für jedes andere Land als Wien (0,5 Prozent) sind der Beitrag in Wien und der im anderen Land gleich genau
    dann, wenn die Bemessungsgrundlage unter 134 Cent liegt (beide 0) oder zwischen 200 und 266 Cent (beide 1 Cent). Grund: Wien erreicht
    1 Cent bei 134 Cent (134 · 75 = 10050), 2 Cent bei 267; ein Land mit 0,5 Prozent 1 Cent bei 200, 2 Cent bei 400. -/
theorem wien_gleich_gdw (l : Land) (hl : l ≠ .wien) (bgl : Nat) :
    beitrag .wien bgl = beitrag l bgl ↔ (bgl < 134 ∨ (200 ≤ bgl ∧ bgl < 267)) := by
  rw [beitrag_eq, beitrag_eq, satz_andere l hl, ← rechnung_gleich_gdw]
  have : satz .wien = 75 := rfl
  rw [this]
  exact ⟨fun h => Option.some.inj h, fun h => by rw [h]⟩

/-- Ab 267 Cent Bemessungsgrundlage zahlt Wien in jedem Fall mehr als jedes andere Land (Folge aus `wien_gleich_gdw` und `wien_mindestens_andere`;
    der Abstand wird nie wieder null). -/
theorem wien_ab_267_mehr (l : Land) (hl : l ≠ .wien) (bgl : Nat) (h : 267 ≤ bgl) :
    ∃ x y, beitrag l bgl = some x ∧ beitrag .wien bgl = some y ∧ x < y := by
  refine ⟨bgl * satz l / 10000, bgl * satz .wien / 10000, beitrag_eq l bgl, beitrag_eq .wien bgl, ?_⟩
  have : satz .wien = 75 := rfl
  rw [satz_andere l hl, this]
  have h1 := rechnung_gleich_gdw bgl
  have h2 : bgl * 50 / 10000 ≤ bgl * 75 / 10000 := Nat.div_le_div_right (by omega)
  omega

/-- Beispiel zu `wien_gleich_gdw`: bei 133 Cent beide 0 Cent; bei 134 Cent Wien 1 Cent, Tirol 0; bei 200 und 266 Cent beide 1 Cent;
    bei 267 Cent Wien 2 Cent, Tirol 1 Cent. -/
example :
    beitrag .wien 133 = some 0 ∧ beitrag .tirol 133 = some 0 ∧
    beitrag .wien 134 = some 1 ∧ beitrag .tirol 134 = some 0 ∧
    beitrag .wien 200 = some 1 ∧ beitrag .tirol 200 = some 1 ∧
    beitrag .wien 266 = some 1 ∧ beitrag .tirol 266 = some 1 ∧
    beitrag .wien 267 = some 2 ∧ beitrag .tirol 267 = some 1 := by
  decide

/-- Befund: Die Mehrbelastung in Wien gegenüber einem anderen Land beträgt höchstens `bgl / 400 + 1` Cent (ein Viertel Prozent der
    Bemessungsgrundlage, abgerundet, plus ein Cent). -/
theorem wien_mehrbelastung_hoechstens (l : Land) (hl : l ≠ .wien) (bgl : Nat) :
    ∃ x y, beitrag l bgl = some x ∧ beitrag .wien bgl = some y ∧ y ≤ x + (bgl / 400 + 1) := by
  refine ⟨bgl * satz l / 10000, bgl * satz .wien / 10000, beitrag_eq l bgl, beitrag_eq .wien bgl, ?_⟩
  have : satz .wien = 75 := rfl
  rw [satz_andere l hl, this]
  omega

/-- Beispiel zu `wien_mehrbelastung_hoechstens`: bei 3 000 Euro Mehrbelastung 7,50 Euro (750 Cent; Schranke 751); bei 134 Cent wird die
    Schranke `134 / 400 + 1 = 1` erreicht. -/
example :
    beitrag .wien 300000 = some 2250 ∧ beitrag .tirol 300000 = some 1500 ∧ 2250 - 1500 ≤ 300000 / 400 + 1 ∧
    beitrag .wien 134 = some 1 ∧ beitrag .tirol 134 = some 0 ∧ 1 - 0 ≤ 134 / 400 + 1 := by
  decide

/-- Befund: Weil der Deckel des § 2 Abs 1 je Dienstverhältnis gilt, ist die Summe der Bemessungsgrundlagen zweier Dienstverhältnisse
    mindestens die Bemessungsgrundlage des zusammengerechneten Entgelts. -/
theorem bemessung_zwei_dienstverhaeltnisse (hbgTag a b : Nat) :
    bemessung hbgTag (a + b) ≤ bemessung hbgTag a + bemessung hbgTag b := by
  unfold bemessung ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.beitragsgrundlage
  simp only [Nat.min_def]
  repeat' split
  all_goals omega

/-- Befund: Liegt die Summe der beiden Entgelte nicht über der Höchstbeitragsgrundlage (`30 * hbgTag`), kürzt der Deckel nichts: Die Summe der
    Bemessungsgrundlagen ist gleich der Bemessungsgrundlage des zusammengerechneten Entgelts. -/
theorem bemessung_zwei_gleich (hbgTag a b : Nat) (h : a + b ≤ 30 * hbgTag) :
    bemessung hbgTag a + bemessung hbgTag b = bemessung hbgTag (a + b) := by
  unfold bemessung ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.beitragsgrundlage
  simp only [Nat.min_def]
  repeat' split
  all_goals omega

/-- Beispiel zu `bemessung_zwei_dienstverhaeltnisse`: zwei Dienstverhältnisse mit je 5 000 Euro (2026): Summe der Bemessungsgrundlagen
    10 000 Euro, aber das zusammengerechnete Entgelt von 10 000 Euro wäre nur bis 6 930 Euro Bemessungsgrundlage; echt größer. -/
example :
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 + bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 = 1000000 ∧
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 693000 ∧
    bemessung ASVG.Beitragsgrundlage.hbgTag2026 300000 + bemessung ASVG.Beitragsgrundlage.hbgTag2026 200000 =
      bemessung ASVG.Beitragsgrundlage.hbgTag2026 500000 := by
  decide

end AustrianLawLean.WFBG.BeitragAllaussagen
