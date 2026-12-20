import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Mitteilungen bei Verdacht der Kindeswohlgefährdung (§ 37 B-KJHG 2013)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Bundes-Kinder- und Jugendhilfegesetz 2013 (B-KJHG 2013),
BGBl. I Nr. 69/2013, Gesetzesnummer `20008375`. § 37 steht im „2. Teil (Unmittelbar anzuwendendes Bundesrecht)“ und gilt
unmittelbar (Dokumentnummer `NOR40218041`, Fassung ab 1. 1. 2020). Der 1. Teil (Grundsatzbestimmungen, §§ 1 bis 36) ist in der
konsolidierten Fassung des RIS nicht abrufbar (Bestimmungsliste: nur § 0 und §§ 37 bis 47); die Ausführungsgesetze der Länder sind
nicht Gegenstand dieses Moduls.

Zitate:
* **§ 37 Abs 1 B-KJHG 2013:** „Ergibt sich in Ausübung einer beruflichen Tätigkeit der begründete Verdacht, dass Kinder oder
  Jugendliche misshandelt, gequält, vernachlässigt oder sexuell missbraucht werden oder worden sind oder ihr Wohl in anderer Weise
  erheblich gefährdet ist, und kann diese konkrete erhebliche Gefährdung eines bestimmten Kindes oder Jugendlichen anders nicht
  verhindert werden, ist von folgenden Einrichtungen unverzüglich schriftlich Mitteilung an den örtlich zuständigen Kinder- und
  Jugendhilfeträger zu erstatten: 1. Gerichten, Behörden und Organen der öffentlichen Aufsicht; 2. Einrichtungen zur Betreuung oder
  zum Unterricht von Kindern und Jugendlichen; 3. Einrichtungen zur psychosozialen Beratung; 4. privaten Einrichtungen der
  Kinder- und Jugendhilfe; 5. Kranken- und Kuranstalten; 6. Einrichtungen der Hauskrankenpflege;“
* **§ 37 Abs 1a B-KJHG 2013:** „Ergibt sich in Ausübung einer beruflichen Tätigkeit im Rahmen der Geburt oder der Geburtsanmeldung
  in einer Krankenanstalt der begründete Verdacht, dass das Wohl eines Kindes, dessen Mutter Opfer von weiblicher
  Genitalverstümmelung geworden ist, erheblich gefährdet ist, und kann diese konkrete erhebliche Gefährdung des Kindes anders nicht
  verhindert werden, ist von der Krankenanstalt unverzüglich schriftlich Mitteilung an den örtlich zuständigen Kinder- und
  Jugendhilfeträger zu erstatten.“
* **§ 37 Abs 2 B-KJHG 2013:** „Die Entscheidung über die Mitteilung gemäß Abs. 1 und 1a ist erforderlichenfalls im Zusammenwirken
  von zumindest zwei Fachkräften zu treffen.“
* **§ 37 Abs 3 B-KJHG 2013:** „Die Mitteilungspflicht gemäß Abs. 1 trifft auch: 1. Personen, die freiberuflich die Betreuung oder
  den Unterricht von Kindern und Jugendlichen übernehmen; 2. von der Kinder- und Jugendhilfe beauftragte freiberuflich tätige
  Personen; 3. Angehörige gesetzlich geregelter Gesundheitsberufe, sofern sie ihre berufliche Tätigkeit nicht in einer im Abs. 1
  genannten Einrichtung ausüben.“
* **§ 37 Abs 4 B-KJHG 2013:** „Die schriftliche Mitteilung hat jedenfalls Angaben über alle relevanten Wahrnehmungen und daraus
  gezogenen Schlussfolgerungen sowie Namen und Adressen der betroffenen Kinder und Jugendlichen und der mitteilungspflichtigen
  Person zu enthalten.“
* **§ 37 Abs 5 B-KJHG 2013:** „Berufsrechtliche Vorschriften zur Verschwiegenheit stehen der Erfüllung der Mitteilungspflicht gemäß
  Abs. 1 und Abs. 3 nicht entgegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (13. 12. 2026): `ris.py judikatur "B-KJHG 2013 §37"` bei `Justiz` und bei `Vwgh` (je 0 Treffer) und eine Volltextsuche
bei `Justiz` nach ‚Mitteilungspflicht Kinder- und Jugendhilfeträger Kindeswohlgefährdung‘ (0 Treffer). Gefunden wurde keine
Rechtsprechung (Vfgh und Landesverwaltungsgerichte wurden nicht abgefragt); daher gibt es keinen Rechtsprechungssatz.

## Modell

* **Wer ist verpflichtet (Abs 1 und 3):** `Rolle` führt die sechs Einrichtungen des Abs 1 (Z 1 bis 6) und die drei Personengruppen
  des Abs 3 (Z 1 bis 3); alle anderen sind `Rolle.sonstige`. `Lage` trägt die Tatsachen (berufliche Tätigkeit, Kind oder
  Jugendlicher, bestimmtes Kind) als Pflichtfelder, die zwei Wertungen (begründeter Verdacht, „anders nicht verhindert werden“) mit
  der Voreinstellung `offen`.
* **`pflicht`** rechnet nach Kleene: Fehlt eine feststehende Voraussetzung (Rolle, berufliche Tätigkeit, Kind, bestimmtes Kind),
  ist das Ergebnis `nein`, auch wenn eine Wertung offen ist (`pflicht_nein_wenn_rolle_sonstige`, `pflicht_nein_wenn_subsidiaer_nein`).
  `nein` heißt hier nur: **keine Mitteilungspflicht nach § 37**. Es sagt nicht, dass eine Mitteilung verboten oder unnötig ist
  (andere Vorschriften, etwa eine Anzeigepflicht oder die Befugnis zur Offenbarung, bleiben unberührt).
* **Abs 1a** (Genitalverstümmelung der Mutter) steht in `pflichtAbs1a` für sich.
* **Abs 2** (Zusammenwirken von zwei Fachkräften „erforderlichenfalls“): `abs2Eingehalten`. Abs 2 nennt „Abs. 1 und 1a“; ob er auch für die Personen
  des Abs 3 gilt, ist offen (zweite Lesart); die Funktion hat keinen Rollen-Parameter und entscheidet das nicht.
* **Abs 1a neben Abs 1:** Krankenanstalten fallen auch unter Abs 1 Z 5; `pflichtAbs1a` ist die zusätzliche, engere Regel und ersetzt
  `pflicht` nicht.
* **Abs 4** (Inhalt der Mitteilung): `maengel` listet fehlende Angaben, `erfuellt` verbindet das mit „unverzüglich“ (Wertung). **Lesart:**
  Dass eine Mitteilung mit einem Mangel die Pflicht aus Abs 1 nicht erfüllt, sagt Abs 4 nicht ausdrücklich („hat jedenfalls … zu
  enthalten“); `erfuellt` liest das so. Folgen einer Unterlassung sind nicht modelliert.
* **Abs 5** (Verschwiegenheit): `verschwiegenheit`. Abs 5 nennt „Abs. 1 und Abs. 3“, nicht Abs 1a.

## Befunde

* **Feststehend schlägt offen** (`pflicht_nein_wenn_rolle_sonstige`, `pflicht_nein_wenn_subsidiaer_nein`, `pflicht_nein_wenn_kein_kind`):
  Wer nicht zu den genannten Einrichtungen und Personen gehört, ist nach § 37 nicht verpflichtet, auch wenn der Verdacht noch
  offen ist. Genauso entfällt die Pflicht, wenn feststeht, dass die Gefährdung anders verhindert werden kann.
* **Monotonie** (`pflicht_monoton`): Wird eine offene Wertung entschieden, ändert das nur offene Ergebnisse, nie bereits
  entschiedene (`pflicht_bestimmt_bleibt`).
* **Abs 1 und Abs 3 sind getrennte Gruppen** (`rolle_abs1_abs3_disjunkt`); die Pflicht ist für beide gleich geregelt
  (`pflicht_abs1_gleich_abs3`).
* **Abs 5 deckt Abs 1a nicht ausdrücklich** (`verschwiegenheit_abs1a_nicht_in_abs5`): Nach dem Wortlaut der Verschwiegenheitsklausel
  ist die Mitteilung nach Abs 1a von ihr nicht erfasst. Ob berufsrechtliche Verschwiegenheit dort trotzdem zurücktritt, regelt § 37
  nicht (für Ärztinnen und Ärzte nennt § 54 Abs 2 Z 6 ÄrzteG die Mitteilungspflicht nach § 37 insgesamt; siehe `AerzteG/Verschwiegenheit`).
  Das ist eine Feststellung am Wortlaut, keine Auslegung.
* **Abs 2 hängt an der Zahl der Fachkräfte** (`abs2_grenze`): Zwei Fachkräfte genügen, eine genügt nicht, wenn die Mitwirkung
  erforderlich ist.

## Nicht modelliert

* Wer **innerhalb** einer Einrichtung die Pflicht erfüllt (Abs 1 spricht von den „Einrichtungen“, nicht von einzelnen Beschäftigten).
* Die Begriffe „Kind“ und „Jugendlicher“ (§ 4 B-KJHG 2013, Grundsatzbestimmung, im RIS nicht abrufbar): Das Modell führt sie als
  Tatsache `kindOderJugendlicher`.
* Die Wertungen selbst (wann ein Verdacht „begründet“ ist, wann eine Gefährdung „erheblich“ ist und „anders nicht verhindert“
  werden kann) und die Zumutbarkeit der Mitteilung; „unverzüglich“ ist ein Parameter ohne Fristzahl.
* Strafbestimmungen und Folgen einer Unterlassung, Haftung, Datenschutz der Mitteilung (§ 40), die Mitteilung selbst an den
  „örtlich zuständigen“ Träger, die Verfahren der Länder.
* Die Anzeigepflicht nach § 54 Abs 4 ÄrzteG (siehe `AerzteG/Verschwiegenheit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37 B-KJHG 2013 (keine Rechtsprechung im RIS) | `pflicht_nein_wenn_rolle_sonstige`, `pflicht_monoton`, `pflicht_ja_gdw`, `verschwiegenheit_abs1a_nicht_in_abs5`

namespace AustrianLawLean.BKJHG.Mitteilung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Wer ist verpflichtet? -/

/-- Die Stellung, in der jemand den Verdacht erlangt: die sechs Einrichtungen des § 37 Abs 1, die drei Personengruppen des
    Abs 3 und alle anderen (`sonstige`, etwa Nachbarn und Verwandte). -/
inductive Rolle where
  /-- Abs 1 Z 1: Gerichte, Behörden und Organe der öffentlichen Aufsicht. -/
  | gerichtBehoerdeAufsicht
  /-- Abs 1 Z 2: Einrichtungen zur Betreuung oder zum Unterricht von Kindern und Jugendlichen. -/
  | betreuungUnterricht
  /-- Abs 1 Z 3: Einrichtungen zur psychosozialen Beratung. -/
  | psychosozialeBeratung
  /-- Abs 1 Z 4: private Einrichtungen der Kinder- und Jugendhilfe. -/
  | privateJugendhilfe
  /-- Abs 1 Z 5: Kranken- und Kuranstalten. -/
  | krankenanstalt
  /-- Abs 1 Z 6: Einrichtungen der Hauskrankenpflege. -/
  | hauskrankenpflege
  /-- Abs 3 Z 1: Personen, die freiberuflich die Betreuung oder den Unterricht von Kindern und Jugendlichen übernehmen. -/
  | freiberuflichBetreuungUnterricht
  /-- Abs 3 Z 2: von der Kinder- und Jugendhilfe beauftragte freiberuflich tätige Personen. -/
  | beauftragtFreiberuflich
  /-- Abs 3 Z 3: Angehörige gesetzlich geregelter Gesundheitsberufe, die ihre berufliche Tätigkeit nicht in einer Einrichtung des
      Abs 1 ausüben (wer in einer solchen Einrichtung tätig ist, steht in der Rolle der Einrichtung). -/
  | gesundheitsberufAusserhalb
  /-- Alle anderen Personen und Einrichtungen: § 37 nennt sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Abs 1 Z 1 bis 6: Einrichtungen. -/
def Rolle.abs1 : Rolle → Bool
  | .gerichtBehoerdeAufsicht | .betreuungUnterricht | .psychosozialeBeratung | .privateJugendhilfe | .krankenanstalt
  | .hauskrankenpflege => true
  | _ => false

/-- Abs 3 Z 1 bis 3: freiberufliche Personen und Gesundheitsberufe außerhalb einer Einrichtung. -/
def Rolle.abs3 : Rolle → Bool
  | .freiberuflichBetreuungUnterricht | .beauftragtFreiberuflich | .gesundheitsberufAusserhalb => true
  | _ => false

/-- Die Rolle gehört zu Abs 1 oder zu Abs 3. -/
def Rolle.erfasst (r : Rolle) : Bool := r.abs1 || r.abs3

/-- **Satz (Abs 1 und Abs 3 sind getrennte Gruppen):** Keine Rolle gehört zu beiden. -/
theorem rolle_abs1_abs3_disjunkt (r : Rolle) : ¬ (r.abs1 = true ∧ r.abs3 = true) := by
  cases r <;> decide

/-- **Satz (Erfasst genau außer `sonstige`):** Jede Rolle außer `sonstige` ist in Abs 1 oder Abs 3 genannt. -/
theorem rolle_erfasst_gdw (r : Rolle) : r.erfasst = true ↔ r ≠ .sonstige := by
  cases r <;> decide

/-- Die Tatsachen und Wertungen eines Falls nach Abs 1 und Abs 3 (Tatsachen sind Pflichtfelder). -/
structure Lage where
  /-- In welcher Rolle der Verdacht entsteht. -/
  rolle : Rolle
  /-- „in Ausübung einer beruflichen Tätigkeit“ (Tatsache). -/
  beruflicheTaetigkeit : Bool
  /-- Es geht um ein Kind oder einen Jugendlichen (Tatsache; Begriff aus § 4 B-KJHG 2013, hier nicht modelliert). -/
  kindOderJugendlicher : Bool
  /-- „konkrete erhebliche Gefährdung eines bestimmten Kindes oder Jugendlichen“: Es ist ein bestimmtes Kind betroffen
      (Tatsache; keine allgemeine Sorge um Kinder). -/
  bestimmtesKind : Bool
  /-- „begründeter Verdacht“ der Misshandlung, Quälerei, Vernachlässigung, des sexuellen Missbrauchs oder einer sonst erheblichen
      Gefährdung des Wohls (Wertung; Voreinstellung `offen`). -/
  begruendeterVerdacht : Wertung := .offen
  /-- „kann diese konkrete erhebliche Gefährdung … anders nicht verhindert werden“ (Wertung: `ja` heißt, sie kann anders nicht
      verhindert werden; Voreinstellung `offen`). -/
  andersNichtVerhinderbar : Wertung := .offen

/-- **§ 37 Abs 1 und Abs 3:** Mitteilungspflicht. `ja`: Die Pflicht besteht. `nein`: Keine Pflicht **nach dieser Norm** (kein Verbot,
    keine Aussage über andere Vorschriften). `offen`: Es hängt an einer offenen Wertung. Fehlt eine feststehende Voraussetzung,
    ist das Ergebnis `nein`, auch bei offenen Wertungen. -/
def pflicht (l : Lage) : Wertung :=
  if l.rolle.erfasst && l.beruflicheTaetigkeit && l.kindOderJugendlicher && l.bestimmtesKind then
    Wertung.und l.begruendeterVerdacht l.andersNichtVerhinderbar
  else .nein

/-- **Satz (Rolle `sonstige`):** Wer in § 37 nicht genannt ist, hat nach § 37 keine Pflicht, was auch immer sonst offen ist. -/
theorem pflicht_nein_wenn_rolle_sonstige (l : Lage) (h : l.rolle = .sonstige) : pflicht l = .nein := by
  unfold pflicht
  simp [h, Rolle.erfasst, Rolle.abs1, Rolle.abs3]

/-- **Satz (kein Kind):** Geht es nicht um ein Kind oder einen Jugendlichen, besteht keine Pflicht. -/
theorem pflicht_nein_wenn_kein_kind (l : Lage) (h : l.kindOderJugendlicher = false) : pflicht l = .nein := by
  unfold pflicht
  simp [h]

/-- **Satz (nicht beruflich):** Erfährt jemand es privat, besteht keine Pflicht nach § 37. -/
theorem pflicht_nein_wenn_nicht_beruflich (l : Lage) (h : l.beruflicheTaetigkeit = false) : pflicht l = .nein := by
  unfold pflicht
  simp [h]

/-- **Satz (kein bestimmtes Kind):** Betrifft der Verdacht kein bestimmtes Kind (allgemeine Sorge), besteht keine Pflicht. -/
theorem pflicht_nein_wenn_kein_bestimmtes_kind (l : Lage) (h : l.bestimmtesKind = false) : pflicht l = .nein := by
  unfold pflicht
  simp [h]

/-- **Satz (Subsidiarität, feststehend):** Steht fest, dass die Gefährdung anders verhindert werden kann (`nein`), besteht keine
    Pflicht, auch wenn der Verdacht offen ist. -/
theorem pflicht_nein_wenn_subsidiaer_nein (l : Lage) (h : l.andersNichtVerhinderbar = .nein) : pflicht l = .nein := by
  unfold pflicht
  cases hb : (l.rolle.erfasst && l.beruflicheTaetigkeit && l.kindOderJugendlicher && l.bestimmtesKind) <;>
    simp [h, Wertung.und]
  cases l.begruendeterVerdacht <;> rfl

/-- **Satz (Verdacht, feststehend):** Steht fest, dass kein begründeter Verdacht besteht (`nein`), besteht keine Pflicht. -/
theorem pflicht_nein_wenn_kein_verdacht (l : Lage) (h : l.begruendeterVerdacht = .nein) : pflicht l = .nein := by
  unfold pflicht
  cases hb : (l.rolle.erfasst && l.beruflicheTaetigkeit && l.kindOderJugendlicher && l.bestimmtesKind) <;>
    simp [h, Wertung.und]

/-- **Satz (Pflicht nur bei Verdacht und Subsidiarität):** Besteht die Pflicht (`ja`), dann stehen alle vier Tatsachen fest, und
    beide Wertungen sind bejaht. -/
theorem pflicht_ja_gdw (l : Lage) :
    pflicht l = .ja ↔
      (l.rolle.erfasst = true ∧ l.beruflicheTaetigkeit = true ∧ l.kindOderJugendlicher = true ∧ l.bestimmtesKind = true ∧
        l.begruendeterVerdacht = .ja ∧ l.andersNichtVerhinderbar = .ja) := by
  unfold pflicht
  cases h1 : l.rolle.erfasst <;> cases h2 : l.beruflicheTaetigkeit <;> cases h3 : l.kindOderJugendlicher <;>
    cases h4 : l.bestimmtesKind <;> simp
  cases l.begruendeterVerdacht <;> cases l.andersNichtVerhinderbar <;> simp [Wertung.und]

/-- **Satz (Abs 1 und Abs 3 gleich):** Die Pflicht hängt nur an `erfasst`, nicht daran, ob Abs 1 oder Abs 3 einschlägig ist: Zwei
    Lagen, die sich nur in der Rolle unterscheiden und deren Rollen beide erfasst sind, haben dasselbe Ergebnis. -/
theorem pflicht_abs1_gleich_abs3 (l : Lage) (r : Rolle) (h1 : l.rolle.erfasst = true) (h2 : r.erfasst = true) :
    pflicht { l with rolle := r } = pflicht l := by
  unfold pflicht
  simp [h1, h2]

/-- **Satz (Monotonie):** Wird eine offene Wertung entschieden, verfeinert sich das Ergebnis; Entschiedenes ändert sich nie.
    (Die Tatsachen sind fest; Eingabe ist das Paar der beiden Wertungen.) -/
theorem pflicht_monoton (l : Lage) :
    Monoton (fun p : Wertung × Wertung => pflicht { l with begruendeterVerdacht := p.1, andersNichtVerhinderbar := p.2 }) := by
  intro a a' h
  have h1 : Wertung.Verfeinert a.1 a'.1 := h.1
  have h2 : Wertung.Verfeinert a.2 a'.2 := h.2
  show Wertung.Verfeinert (pflicht { l with begruendeterVerdacht := a.1, andersNichtVerhinderbar := a.2 })
    (pflicht { l with begruendeterVerdacht := a'.1, andersNichtVerhinderbar := a'.2 })
  unfold pflicht
  cases (l.rolle.erfasst && l.beruflicheTaetigkeit && l.kindOderJugendlicher && l.bestimmtesKind)
  · exact Or.inr rfl
  · exact Wertung.und_mono h1 h2

/-- **Satz (bestimmt bleibt bestimmt):** Ist die Pflicht schon entschieden, ändert keine Entscheidung der offenen Wertungen sie
    (`ja` bleibt `ja`, `nein` bleibt `nein`). -/
theorem pflicht_bestimmt_bleibt (l : Lage) (a a' : Wertung × Wertung)
    (h : Verfeinerbar.Verfeinert a a')
    (he : pflicht { l with begruendeterVerdacht := a.1, andersNichtVerhinderbar := a.2 } ≠ .offen) :
    pflicht { l with begruendeterVerdacht := a'.1, andersNichtVerhinderbar := a'.2 } =
      pflicht { l with begruendeterVerdacht := a.1, andersNichtVerhinderbar := a.2 } := by
  have hm := pflicht_monoton l a a' h
  rcases hm with hm | hm
  · exact absurd hm he
  · exact hm.symm

/-! ## Abs 1a: Genitalverstümmelung der Mutter bei der Geburt -/

/-- Fall nach § 37 Abs 1a (Tatsachen sind Pflichtfelder). -/
structure LageAbs1a where
  /-- Die Verpflichtete ist die Krankenanstalt, in der die Geburt oder Geburtsanmeldung stattfindet (Tatsache). -/
  krankenanstalt : Bool
  /-- „in Ausübung einer beruflichen Tätigkeit im Rahmen der Geburt oder der Geburtsanmeldung“ (Tatsache). -/
  imRahmenGeburtOderAnmeldung : Bool
  /-- Die Mutter ist Opfer weiblicher Genitalverstümmelung (Tatsache). -/
  mutterOpferVonGenitalverstuemmelung : Bool
  /-- „begründeter Verdacht“, dass das Wohl des Kindes erheblich gefährdet ist (Wertung; Voreinstellung `offen`). -/
  begruendeterVerdacht : Wertung := .offen
  /-- „anders nicht verhindert werden“ (Wertung; Voreinstellung `offen`). -/
  andersNichtVerhinderbar : Wertung := .offen

/-- **§ 37 Abs 1a:** Mitteilungspflicht der Krankenanstalt; Bedeutung von `ja`, `nein`, `offen` wie bei `pflicht`. -/
def pflichtAbs1a (l : LageAbs1a) : Wertung :=
  if l.krankenanstalt && l.imRahmenGeburtOderAnmeldung && l.mutterOpferVonGenitalverstuemmelung then
    Wertung.und l.begruendeterVerdacht l.andersNichtVerhinderbar
  else .nein

/-- **Satz (Abs 1a, feststehend):** Ist die Mutter nicht Opfer einer Genitalverstümmelung, besteht keine Pflicht nach Abs 1a, auch bei
    offenen Wertungen. -/
theorem pflichtAbs1a_nein_ohne_opfer (l : LageAbs1a) (h : l.mutterOpferVonGenitalverstuemmelung = false) :
    pflichtAbs1a l = .nein := by
  unfold pflichtAbs1a
  simp [h]

/-! ## Abs 2: Zusammenwirken von zwei Fachkräften -/

/-- **§ 37 Abs 2:** Ist das Zusammenwirken „erforderlichenfalls“ geboten (`erforderlich`), müssen zumindest zwei Fachkräfte
    mitwirken. `ja`: eingehalten (oder nicht verlangt), `nein`: verlangt und nicht eingehalten, `offen`: ob es verlangt ist, steht
    nicht fest und zwei Fachkräfte haben nicht mitgewirkt. -/
def abs2Eingehalten (erforderlich : Wertung) (fachkraefte : Nat) : Wertung :=
  match erforderlich with
  | .nein => .ja
  | .ja => if 2 ≤ fachkraefte then .ja else .nein
  | .offen => if 2 ≤ fachkraefte then .ja else .offen

/-- **Satz (Grenze beidseitig):** Ist das Zusammenwirken erforderlich, genügen zwei Fachkräfte, eine genügt nicht. -/
theorem abs2_grenze :
    abs2Eingehalten .ja 2 = .ja ∧ abs2Eingehalten .ja 1 = .nein ∧ abs2Eingehalten .ja 0 = .nein := by decide

/-- **Satz (nicht verlangt):** Ist das Zusammenwirken nicht erforderlich, ist Abs 2 immer eingehalten. -/
theorem abs2_nicht_erforderlich (n : Nat) : abs2Eingehalten .nein n = .ja := rfl

/-- **Satz (mehr Fachkräfte schaden nie):** Zwei Fachkräfte genügen in jedem Fall, ob erforderlich oder nicht. -/
theorem abs2_zwei_genuegen (e : Wertung) (n : Nat) (h : 2 ≤ n) : abs2Eingehalten e n = .ja := by
  cases e <;> simp [abs2Eingehalten, h]

/-! ## Abs 4: Inhalt der Mitteilung -/

/-- Angaben der Mitteilung (Tatsachen, Pflichtfelder). -/
structure Inhalt where
  /-- „schriftlich“ (Abs 1, 1a). -/
  schriftlich : Bool
  /-- „Angaben über alle relevanten Wahrnehmungen und daraus gezogenen Schlussfolgerungen“. -/
  wahrnehmungenUndSchluesse : Bool
  /-- „Namen und Adressen der betroffenen Kinder und Jugendlichen“. -/
  nameAdresseKind : Bool
  /-- „Namen und Adressen … der mitteilungspflichtigen Person“. -/
  nameAdressePflichtige : Bool

/-- Eine Art von Mangel der Mitteilung. -/
inductive Mangel where
  | nichtSchriftlich
  | wahrnehmungenFehlen
  | kindAngabenFehlen
  | pflichtigeAngabenFehlen
  deriving DecidableEq, Repr

/-- Die Mängel der Mitteilung nach Abs 4 (und der Schriftform nach Abs 1). -/
def maengel (i : Inhalt) : List Mangel :=
  (if i.schriftlich then [] else [Mangel.nichtSchriftlich]) ++
  (if i.wahrnehmungenUndSchluesse then [] else [Mangel.wahrnehmungenFehlen]) ++
  (if i.nameAdresseKind then [] else [Mangel.kindAngabenFehlen]) ++
  (if i.nameAdressePflichtige then [] else [Mangel.pflichtigeAngabenFehlen])

/-- Die Mitteilung hat den vollständigen Inhalt nach Abs 4 und ist schriftlich. -/
def Inhalt.vollstaendig (i : Inhalt) : Bool :=
  i.schriftlich && i.wahrnehmungenUndSchluesse && i.nameAdresseKind && i.nameAdressePflichtige

/-- **Satz (vollständig genau ohne Mangel):** -/
theorem vollstaendig_gdw_keine_maengel (i : Inhalt) : i.vollstaendig = true ↔ maengel i = [] := by
  obtain ⟨a, b, c, d⟩ := i
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **§ 37 Abs 1 und 4 (Lesart):** Die Mitteilung entspricht Abs 1 und Abs 4, wenn sie vollständig ist (Tatsache) und „unverzüglich“ erfolgt
    (Wertung ohne Fristzahl). Ein feststehender Mangel schlägt die offene Wertung. -/
def erfuellt (i : Inhalt) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool i.vollstaendig) unverzueglich

/-- **Satz (Mangel schlägt offen):** Hat die Mitteilung einen Mangel, entspricht sie Abs 1 und 4 nicht, auch wenn „unverzüglich“ offen
    ist (nach der Lesart oben). -/
theorem erfuellt_nein_bei_mangel (i : Inhalt) (u : Wertung) (h : maengel i ≠ []) : erfuellt i u = .nein := by
  have : i.vollstaendig = false := by
    cases hv : i.vollstaendig
    · rfl
    · exact absurd ((vollstaendig_gdw_keine_maengel i).1 hv) h
  simp [erfuellt, this, Wertung.ofBool, Wertung.und]

/-! ## Abs 5: Verschwiegenheit -/

/-- Auf welchen Absatz die Mitteilung gestützt wird. -/
inductive Grundlage where
  | abs1
  | abs1a
  | abs3
  deriving DecidableEq, Repr

/-- Ergebnis zur Verschwiegenheitsklausel. -/
inductive Verschwiegenheit where
  /-- Abs 5: Berufsrechtliche Verschwiegenheitsvorschriften stehen der Erfüllung der Mitteilungspflicht nicht entgegen. -/
  | stehtNichtEntgegen
  /-- Abs 5 sagt dazu nichts (der Wortlaut nennt nur Abs 1 und Abs 3); das Modell entscheidet nicht. -/
  | nichtInAbs5Geregelt
  deriving DecidableEq, Repr

/-- **§ 37 Abs 5:** „Abs. 1 und Abs. 3“. -/
def verschwiegenheit : Grundlage → Verschwiegenheit
  | .abs1 => .stehtNichtEntgegen
  | .abs3 => .stehtNichtEntgegen
  | .abs1a => .nichtInAbs5Geregelt

/-- **Satz (Wortlaut):** Abs 5 erfasst Abs 1 und Abs 3, nicht Abs 1a (Feststellung am Wortlaut, ohne Auslegung). -/
theorem verschwiegenheit_abs1a_nicht_in_abs5 :
    verschwiegenheit .abs1 = .stehtNichtEntgegen ∧ verschwiegenheit .abs3 = .stehtNichtEntgegen ∧
      verschwiegenheit .abs1a = .nichtInAbs5Geregelt := ⟨rfl, rfl, rfl⟩

/-! ## Beispiele (Nicht-Leerheit und Grenzen) -/

/-- Beispiel: Lehrkraft einer Schule (Einrichtung zur Betreuung oder zum Unterricht), beruflich, bestimmtes Kind, Verdacht und
    Subsidiarität bejaht. Die Wertungen sind hier ausdrücklich als `ja` angenommen. -/
def lehrkraftVerdacht : Lage where
  rolle := .betreuungUnterricht
  beruflicheTaetigkeit := true
  kindOderJugendlicher := true
  bestimmtesKind := true
  begruendeterVerdacht := .ja
  andersNichtVerhinderbar := .ja

/-- **Beispiel (`ja`):** Die Pflicht besteht. -/
example : pflicht lehrkraftVerdacht = .ja := by decide

/-- **Beispiel (`nein`, Nachbarin):** Dieselben Tatsachen, aber privat und `sonstige`: keine Pflicht nach § 37. -/
example : pflicht { lehrkraftVerdacht with rolle := .sonstige, beruflicheTaetigkeit := false } = .nein := by decide

/-- **Beispiel (`offen`):** Verdacht noch nicht entschieden: offen, nicht `nein`. -/
example : pflicht { lehrkraftVerdacht with begruendeterVerdacht := .offen } = .offen := by decide

/-- **Beispiel (feststehend schlägt offen):** Nachbarin mit offenem Verdacht: `nein`, nicht `offen`. -/
example : pflicht { lehrkraftVerdacht with rolle := .sonstige, begruendeterVerdacht := .offen } = .nein := by decide

/-- **Beispiel (Abs 3 Z 3):** Hausärztin außerhalb jeder Einrichtung des Abs 1. -/
example : pflicht { lehrkraftVerdacht with rolle := .gesundheitsberufAusserhalb } = .ja := by decide

/-- Beispiel: Krankenanstalt bei der Geburt, Mutter Opfer einer Genitalverstümmelung, beide Wertungen als `ja` angenommen. -/
def geburtVerdacht : LageAbs1a where
  krankenanstalt := true
  imRahmenGeburtOderAnmeldung := true
  mutterOpferVonGenitalverstuemmelung := true
  begruendeterVerdacht := .ja
  andersNichtVerhinderbar := .ja

/-- **Beispiel (Abs 1a):** Pflicht der Krankenanstalt. -/
example : pflichtAbs1a geburtVerdacht = .ja := by decide

/-- **Beispiel (Abs 1a, `offen`):** Mit einer offenen Wertung bleibt es offen. -/
example : pflichtAbs1a { geburtVerdacht with andersNichtVerhinderbar := .offen } = .offen := by decide

/-- **Beispiel (alle Rollen):** Jede Rolle der Z 1 bis 6 des Abs 1 und der Z 1 bis 3 des Abs 3 hat bei gleichem Sachverhalt die
    Pflicht. -/
example : [Rolle.gerichtBehoerdeAufsicht, .betreuungUnterricht, .psychosozialeBeratung, .privateJugendhilfe, .krankenanstalt,
    .hauskrankenpflege, .freiberuflichBetreuungUnterricht, .beauftragtFreiberuflich, .gesundheitsberufAusserhalb].all
    (fun r => decide (pflicht { lehrkraftVerdacht with rolle := r } = .ja)) = true := by decide

/-- **Beispiel (Abs 1a, Grenzen):** Ohne Krankenanstalt oder ohne Geburt keine Pflicht nach Abs 1a. -/
example : pflichtAbs1a { geburtVerdacht with krankenanstalt := false } = .nein ∧
    pflichtAbs1a { geburtVerdacht with imRahmenGeburtOderAnmeldung := false } = .nein := by decide

/-- **Beispiel (Abs 2, offen):** Ist offen, ob das Zusammenwirken erforderlich ist, und hat nur eine Fachkraft mitgewirkt: offen. -/
example : abs2Eingehalten .offen 1 = .offen := by decide

/-- Beispiel: eine vollständige schriftliche Mitteilung. -/
def vollstaendigeMitteilung : Inhalt where
  schriftlich := true
  wahrnehmungenUndSchluesse := true
  nameAdresseKind := true
  nameAdressePflichtige := true

/-- **Beispiel (Abs 4):** Eine Mitteilung ohne Namen und Adresse der meldenden Person hat genau diesen Mangel. -/
example : maengel { vollstaendigeMitteilung with nameAdressePflichtige := false } = [Mangel.pflichtigeAngabenFehlen] := by
  decide

/-- **Beispiel (Abs 4, alle Mängel):** Jede der vier Angaben für sich fehlt; fehlt alles, stehen die Mängel in dieser Reihenfolge. -/
example : maengel { schriftlich := false, wahrnehmungenUndSchluesse := false, nameAdresseKind := false, nameAdressePflichtige := false } =
    [Mangel.nichtSchriftlich, .wahrnehmungenFehlen, .kindAngabenFehlen, .pflichtigeAngabenFehlen] := by decide

/-- **Beispiel (Abs 4, vollständig):** Alle vier Angaben vorhanden und „unverzüglich“ bejaht: erfüllt. -/
example : erfuellt vollstaendigeMitteilung .ja = .ja := by decide

/-- **Beispiel (Abs 4, offen):** Vollständig, aber „unverzüglich“ offen: offen. -/
example : erfuellt vollstaendigeMitteilung .offen = .offen := by decide

end AustrianLawLean.BKJHG.Mitteilung
