import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KtnRDG.Rettungsdienst

/-!
# Kärntner Rettungsdienstgesetz: Entschädigung, Endabrechnung, Valorisierung, gewichtete Volkszahl (§§ 7, 9, 9a, 9b, 10 K-RDG)

Fassung: RIS, Landesrecht Kärnten, abgefragt am 25. Dezember 2026 (Gesetzesnummer `10000150`), CC BY 4.0. Dokumentnummern:
§ 7 (`LKT40016692`, seit 28. Juni 2022; davor `LKT40007146`), § 9 (`LKT40019796`, seit 7. August 2024; davor `LKT40016694`),
§ 9a (`LKT40019797`), § 9b (`LKT40019795`, seit 1. Juli 2024), § 10 (`LKT40016695`, seit 28. Juni 2022; davor `LKT12002248`),
Anlage 1 (`LKT40019798`).

## Geltungsbeginn

§ 7 und § 10 werden ab dem 28. Juni 2022 beantwortet: In der früheren Fassung des § 7 leistete das Land nur bei
Flugrettungseinsätzen, nicht bei bodengebundenen Notarztdiensten. §§ 9 und 9a werden ab dem 7. August 2024 beantwortet
(`Rettungsdienst.geltungsbeginn`), § 9b ebenfalls erst ab diesem Tag, obwohl die Fassung seit 1. Juli 2024 gilt (Vereinfachung).

Zitate:
* **§ 7 Abs 1 Kärntner Rettungsdienstgesetz:** „Erwachsen einem gemäß § 6 Abs. 3 Verpflichteten durch einen ordnungsgemäß
  durchgeführten Rettungseinsatz Schäden, so gebührt ihm eine angemessene, von der Gemeinde (bei Flugrettungseinsätzen und Einsätzen
  der bodengebundenen Notarztdienste vom Land) zu leistende Entschädigung (Schadloshaltung), sofern ihm nicht nach bürgerlichem Recht
  Schadenersatzansprüche gegenüber einem Dritten zustehen. Entgangener Gewinn ist nicht zu ersetzen.“
* **§ 7 Abs 2 Kärntner Rettungsdienstgesetz:** „Ein Entschädigungsanspruch besteht nicht, wenn die im Zuge eines ordnungsgemäßen
  Rettungseinsatzes gesetzte schädigende Maßnahme a) ausschließlich oder doch überwiegend der Abwehr von Schäden von dem gemäß § 6
  Abs. 3 Verpflichteten oder den mit ihm im gemeinsamen Haushalt lebenden Personen diente oder sonst in deren Interesse lag oder b) mit
  Zustimmung von Personen nach lit. a gesetzt wurde.“
* **§ 7 Abs 4 Kärntner Rettungsdienstgesetz:** „Der Gemeinde (dem Land) steht ein Regreßanspruch gegenüber demjenigen zu, der durch ein
  rechtswidriges und schuldhaftes Verhalten, wie durch die mißbräuchliche Inanspruchnahme eines Rettungsdienstes, Anlaß für den
  Hilfs- oder Rettungseinsatz gab.“
* **§ 9 Abs 1b Kärntner Rettungsdienstgesetz (Satz 1):** „Die Endabrechnung hat spätestens im zweiten Quartal des Folgejahres zu
  erfolgen.“
* **§ 9 Abs 4 lit. a und b Kärntner Rettungsdienstgesetz (Auszug):** „a) der Personalkostenanteil in der Höhe von 57,66 v.H. ist
  entsprechend dem Erhöhungsfaktor des jeweiligen Kollektivvertragsabschlusses der Berufsvereinigung von Arbeitgebern für
  Gesundheits- und Sozialberufe (BAGS) für das folgende Jahr zuzüglich 0,5 v.H. für die Biennalsprünge, anzuheben; b) der Sachkostenanteil in der
  Höhe von 32,97 v.H. ist entsprechend der von der Statistik Austria veröffentlichten durchschnittlichen Jahresinflationsrate“
* **§ 9a Abs 2 Satz 3 Kärntner Rettungsdienstgesetz:** „Der Mittelwert zwischen dem Faktor eins und dem Finanzkraftfaktor einer
  Gemeinde ist mit der Volkszahl gemäß § 11 Abs. 8 FAG 2024 der jeweiligen Gemeinde zu multiplizieren (gewichtete Volkszahl).“
* **§ 10 Abs 3 Kärntner Rettungsdienstgesetz (Satz 1, Auszug):** „Zum Nachweis der widmungsgemäßen Verwendung der Mittel nach § 9 Abs. 5
  haben die anerkannten Rettungsorganisationen jeweils bis zum 30. Juni des Folgejahres ordnungsgemäß geprüfte Einnahmen- und
  Ausgabenrechnungen“
* **Art. II Abs 2 LGBl. Nr. 58/2022 (Anlage 1):** „Die zum Nachweis der widmungsgemäßen Verwendung der Mittel gemäß § 9 Abs. 5 K-RFG zu
  übermittelnden Unterlagen sind erstmals zum 30. Juni 2023 für das Jahr 2022 vorzulegen.“

Nicht gelesen und nicht zitiert: die Materialien, die Verordnungen nach § 9 Abs 4 und die Verträge.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS mit der Norm ‚RettungsdienstG Krnt‘ (Justiz, Vwgh, Lvwg): keine Treffer.

## Befunde

* **9,37 v.H. des Beitrags nennt die Valorisierung nicht (`anteile_nicht_vollstaendig`):** Personalkosten 57,66 v.H. und Sachkosten
  32,97 v.H. ergeben 90,63 v.H. (ausgewiesen, reine Addition). Wie der Rest fortgeschrieben wird, sagt § 9 Abs 4 nicht; das Modell lässt ihn unverändert (Lesart).
* **Die Biennalsprünge heben zum Beispiel auch ohne Lohnabschluss (`valorisiert_ohne_erhoehung`):** Mit null Kollektivvertrags- und
  Inflationserhöhung steigt der Beitrag dennoch um 0,5 v.H. des Personalanteils.

## Nicht modelliert

* § 7: ob ein Einsatz ‚ordnungsgemäß‘ war (Eingabe), die Höhe der ‚angemessenen‘ Entschädigung, der Rechtsweg (Abs 3); die
  Haftung nach bürgerlichem Recht selbst.
* § 9 Abs 5 Z 1, Abs 7, 8 und 10: die Aufteilung nach Kilometern, Personen und Einsätzen hat keine Gewichte; § 9 Abs 9 kein Rechtsanspruch.
* § 9 Abs 4: die Verordnung, mit der die Beträge festgesetzt werden, und die rückwirkende Kundmachung; die Jahre 2015 bis 2017 mit dem
  Zuschlag des Art. II Abs. 3 LGBl. Nr. 5/2015.
* § 9a Abs 3 und § 9b Abs 3: die Berechnung der Finanzkraft nach dem FAG 2024 (Eingabe); Abs 4 die Höhe der Vorschüsse.
* § 10 Abs 1 und 2 (Aufsichtsrechte), § 11, § 8 (Verständigungspflicht, siehe § 12 Abs 1 lit b, nicht modelliert).
-/
-- Modultabelle: §§ 7, 9, 9a, 9b, 10 K-RDG (Entschädigung, Endabrechnung, Valorisierung, gewichtete Volkszahl) | `entschaedigung_ausschluesse`, `endabrechnung_ausgleich`, `valorisiert_ohne_erhoehung`, `gewichtet_durchschnitt`

namespace AustrianLawLean.KtnRDG.Beitraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnRDG.Rettungsdienst

/-! ## Entschädigung (§ 7) -/

/-- Seit diesem Tag gilt § 7 in der verwendeten Fassung (`LKT40016692`); davor zahlte das Land nur bei Flugrettung. -/
def geltungsbeginnEntschaedigung : Datum := ⟨2022, 6, 28⟩

/-- Art des Einsatzes für die Zahlerin der Entschädigung. -/
inductive Einsatzart where
  | rettung
  | flugrettung
  | notarztdienst
  deriving DecidableEq, Repr

/-- Wer leistet. -/
inductive Zahlerin where
  | gemeinde
  | land
  deriving DecidableEq, Repr

/-- § 7 Abs 1: die Gemeinde, bei Flugrettung und bodengebundenen Notarztdiensten das Land. -/
def zahlerin : Einsatzart → Zahlerin
  | .rettung => .gemeinde
  | .flugrettung => .land
  | .notarztdienst => .land

/-- Ein Schadensfall nach § 7. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Schadensfall where
  /-- Die geschädigte Person ist nach § 6 Abs 3 zur Duldung verpflichtet. -/
  duldungspflichtig : Bool
  ordnungsgemaesserEinsatz : Bool
  schadenEntstanden : Bool
  /-- Schadenersatzansprüche nach bürgerlichem Recht gegen einen Dritten. -/
  anspruchGegenDritten : Bool
  /-- Abs 2 lit a: ausschließlich oder überwiegend im Interesse der verpflichteten Person oder ihres Haushalts. -/
  imEigenenInteresse : Bool
  /-- Abs 2 lit b: mit Zustimmung dieser Personen gesetzt. -/
  mitZustimmung : Bool

/-- Ergebnis zum Grund nach: Höhe ist ‚angemessen‘ und entgangener Gewinn ist ausgeschlossen. -/
inductive Entschaedigung where
  | gebuehrt (zahlerin : Zahlerin)
  | ausgeschlossen
  | keinAnspruch
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2. -/
def entschaedigung (tag : Datum) (art : Einsatzart) (f : Schadensfall) : Option Entschaedigung :=
  if Datum.le geltungsbeginnEntschaedigung tag then
    some <|
      if !(f.duldungspflichtig && f.ordnungsgemaesserEinsatz && f.schadenEntstanden) || f.anspruchGegenDritten then .keinAnspruch
      else if f.imEigenenInteresse || f.mitZustimmung then .ausgeschlossen
      else .gebuehrt (zahlerin art)
  else none

/-- § 7 Abs 1 Satz 2: ersatzfähig ist der Schaden ohne entgangenen Gewinn (in Cent, ‚angemessen‘ bleibt offen). -/
def ersatzfaehigCent (schadenCent gewinnCent : Nat) : Nat := schadenCent - gewinnCent

def musterfall : Schadensfall :=
  { duldungspflichtig := true, ordnungsgemaesserEinsatz := true, schadenEntstanden := true, anspruchGegenDritten := false,
    imEigenenInteresse := false, mitZustimmung := false }

/-- Gemeinde bei Rettung, Land bei Flugrettung und Notarztdienst. -/
theorem entschaedigung_zahlerin :
    entschaedigung ⟨2026, 6, 1⟩ .rettung musterfall = some (.gebuehrt .gemeinde) ∧
      entschaedigung ⟨2026, 6, 1⟩ .flugrettung musterfall = some (.gebuehrt .land) ∧
      entschaedigung ⟨2026, 6, 1⟩ .notarztdienst musterfall = some (.gebuehrt .land) := by decide

/-- § 7 Abs 1 und 2: Ein Anspruch gegen Dritte, das eigene Interesse und die Zustimmung schließen jeweils allein aus. -/
theorem entschaedigung_ausschluesse :
    entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with anspruchGegenDritten := true } = some .keinAnspruch ∧
      entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with imEigenenInteresse := true } = some .ausgeschlossen ∧
      entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with mitZustimmung := true } = some .ausgeschlossen := by decide

/-- § 7 Abs 1: Ohne Duldungspflicht, ohne ordnungsgemäßen Einsatz oder ohne Schaden gibt es keinen Anspruch. -/
theorem entschaedigung_voraussetzungen :
    entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with duldungspflichtig := false } = some .keinAnspruch ∧
      entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with ordnungsgemaesserEinsatz := false } = some .keinAnspruch ∧
      entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with schadenEntstanden := false } = some .keinAnspruch := by decide

/-- Geltungsbeginn, beide Seiten. -/
example : entschaedigung ⟨2022, 6, 27⟩ .rettung musterfall = none ∧
    entschaedigung ⟨2022, 6, 28⟩ .rettung musterfall = some (.gebuehrt .gemeinde) := by decide
example : ersatzfaehigCent 10000 3000 = 7000 := by decide

/-- § 7 Abs 4: Rückgriff gegen die Person, die durch rechtswidriges und schuldhaftes Verhalten Anlass gab (Wertungen). Ohne geleistete Entschädigung (`geleistet`) gibt es nichts zurückzufordern. -/
def regress (tag : Datum) (geleistet anlassGegeben : Bool) (rechtswidrig schuldhaft : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginnEntschaedigung tag then
    some (if !(geleistet && anlassGegeben) then .nein else rechtswidrig.und schuldhaft)
  else none

/-- Ohne Rechtswidrigkeit oder ohne Schuld kein Rückgriff, auch wenn das andere offen ist. -/
theorem regress_braucht_beides :
    regress ⟨2026, 6, 1⟩ true true .nein .offen = some .nein ∧ regress ⟨2026, 6, 1⟩ true true .offen .nein = some .nein ∧
      regress ⟨2026, 6, 1⟩ true true .ja .ja = some .ja ∧ regress ⟨2026, 6, 1⟩ true true .ja .offen = some .offen ∧
      regress ⟨2026, 6, 1⟩ true false .ja .ja = some .nein ∧
      regress ⟨2026, 6, 1⟩ false true .ja .ja = some .nein := by decide

/-! ## Endabrechnung (§ 9 Abs 1b, § 9a Abs 5, § 9b Abs 5) -/

/-- Folge der Endabrechnung für eine Gemeinde. -/
inductive Abrechnung where
  | einbehalten (cent : Nat)
  | auszahlen (cent : Nat)
  | ausgeglichen
  deriving DecidableEq, Repr

/-- § 9 Abs 1b Z 1 und 2: zu wenig geleistet, das Land behält den Unterschied ein; zu viel geleistet, er wird ausbezahlt. -/
def endabrechnung (geschuldetCent geleistetCent : Nat) : Abrechnung :=
  if geleistetCent < geschuldetCent then .einbehalten (geschuldetCent - geleistetCent)
  else if geschuldetCent < geleistetCent then .auszahlen (geleistetCent - geschuldetCent)
  else .ausgeglichen

/-- Was die Gemeinde nach der Abrechnung getragen hat. -/
def getragenCent (geleistetCent : Nat) : Abrechnung → Nat
  | .einbehalten c => geleistetCent + c
  | .auszahlen c => geleistetCent - c
  | .ausgeglichen => geleistetCent

/-- Nach der Endabrechnung hat jede Gemeinde genau den geschuldeten Betrag getragen. -/
theorem endabrechnung_ausgleich (s g : Nat) : getragenCent g (endabrechnung s g) = s := by
  unfold endabrechnung
  split
  · simp only [getragenCent]; omega
  · split
    · simp only [getragenCent]; omega
    · simp only [getragenCent]; omega

example : getragenCent 700 (endabrechnung 1000 700) = 1000 := endabrechnung_ausgleich 1000 700
example : endabrechnung 1000 700 = .einbehalten 300 ∧ endabrechnung 1000 1200 = .auszahlen 200 ∧
    endabrechnung 1000 1000 = .ausgeglichen := by decide

/-- § 9 Abs 1b Satz 1: Ende des zweiten Quartals des Jahres nach dem Abrechnungsjahr. -/
def abrechnungsEnde (jahr : Nat) : Datum := ⟨jahr + 1, 6, 30⟩

/-- Ob die Endabrechnung für `jahr` am Tag `tag` noch rechtzeitig ist. Fällt der 30. Juni auf einen freien Tag, ist zwischen diesem
und dem nächsten Werktag offen, ob die Frist rückt (der Text sagt nichts). Ab der Fassung seit 7. August 2024. -/
def abrechnungRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  geltend tag (rechtzeitigMitOderOhneVerschiebung (abrechnungsEnde jahr) tag)

/-- 30. Juni 2029 ist ein Samstag: am Montag, 2. Juli 2029, offen. -/
theorem abrechnung_grenze :
    abrechnungRechtzeitig 2028 ⟨2029, 6, 30⟩ = some .ja ∧ abrechnungRechtzeitig 2028 ⟨2029, 7, 2⟩ = some .offen ∧
      abrechnungRechtzeitig 2028 ⟨2029, 7, 3⟩ = some .nein ∧ abrechnungRechtzeitig 2025 ⟨2026, 6, 30⟩ = some .ja ∧
      abrechnungRechtzeitig 2025 ⟨2026, 7, 1⟩ = some .nein := by decide +kernel

/-! ## Valorisierung (§ 9 Abs 4) -/

/-- § 9 Abs 4 lit a und b: Anteile in Hundertsteln eines Prozents (10 000 = 100 v.H.). -/
def personalAnteil : Nat := 5766
def sachAnteil : Nat := 3297

/-- Die beiden genannten Anteile ergeben nicht den ganzen Beitrag (ausgewiesen). -/
theorem anteile_nicht_vollstaendig : personalAnteil + sachAnteil = 9063 := by decide

/-- Der neue Beitrag in Cent: Der Personalanteil steigt um den Abschluss und 0,5 Prozentpunkte, der Sachanteil um die Inflation, der
Rest bleibt (Lesart). Eine negative Inflation lässt sich mit `Nat` nicht eingeben (Grenze des Modells). Erhöhungen in Hundertsteln eines Prozents (`kvErhoehung = 300` heißt 3 v.H.); Ergebnis abgerundet (Lesart). -/
def valorisiertCent (tag : Datum) (altCent kvErhoehung inflation : Nat) : Option Nat :=
  geltend tag
    (altCent + altCent * (personalAnteil * (kvErhoehung + 50) + sachAnteil * inflation) / 100000000)

/-- Ohne Lohnabschluss und Inflation steigt der Beitrag um die Biennalsprünge. -/
theorem valorisiert_ohne_erhoehung : valorisiertCent ⟨2026, 1, 1⟩ 1000000 0 0 = some 1002883 := by decide

/-- Eine höhere Inflation oder ein höherer Abschluss senkt den neuen Beitrag nie. -/
theorem valorisiert_monoton (tag : Datum) (alt k k' i i' x y : Nat) (hk : k ≤ k') (hi : i ≤ i')
    (hx : valorisiertCent tag alt k i = some x) (hy : valorisiertCent tag alt k' i' = some y) : x ≤ y := by
  unfold valorisiertCent geltend at hx hy
  split at hx
  · rename_i h
    simp only [h, ↓reduceIte] at hy
    injection hx with hx
    injection hy with hy
    subst hx hy
    exact Nat.add_le_add_left
      (Nat.div_le_div_right (Nat.mul_le_mul_left alt
        (Nat.add_le_add (Nat.mul_le_mul_left _ (by omega)) (Nat.mul_le_mul_left _ hi)))) _
  · cases hx

example : (1002883 : Nat) ≤ 1023148 :=
  valorisiert_monoton ⟨2026, 1, 1⟩ 1000000 0 300 0 90 1002883 1023148 (by decide) (by decide) (by decide) (by decide)
/-- Beispiel: 10 000,00 Euro, Abschluss 3 v.H., Inflation 2 v.H. -/
example : valorisiertCent ⟨2026, 1, 1⟩ 1000000 300 200 = some 1026775 := by decide
example : valorisiertCent ⟨2024, 8, 6⟩ 1000000 300 200 = none := by decide

/-! ## Gewichtete Volkszahl (§ 9a Abs 2, § 9b Abs 2) -/

/-- § 9a Abs 2: (1 + Finanzkraftfaktor) / 2 × Volkszahl, wobei der Faktor die Finanzkraft je Einwohner der Gemeinde im Verhältnis zum
Kärntner Durchschnitt ist. Zurückgegeben wird Zähler und Nenner: `(durchschnitt + eigene) * volkszahl` durch `2 * durchschnitt`.
Ohne Durchschnitt ist der Faktor unbestimmt. -/
def gewichtet (tag : Datum) (durchschnitt eigene volkszahl : Nat) : Option (Nat × Nat) :=
  if durchschnitt = 0 then none
  else geltend tag ((durchschnitt + eigene) * volkszahl, 2 * durchschnitt)

/-- Eine Gemeinde mit durchschnittlicher Finanzkraft zählt genau ihre Volkszahl: Zähler gleich Volkszahl mal Nenner. -/
theorem gewichtet_durchschnitt (tag : Datum) (d v z n : Nat) (h : gewichtet tag d d v = some (z, n)) : z = v * n := by
  unfold gewichtet geltend at h
  split at h
  · cases h
  · split at h
    · injection h with h
      injection h with h1 h2
      subst h1 h2
      rw [Nat.two_mul, Nat.mul_comm]
    · cases h

/-- Die gewichtete Volkszahl ist nie kleiner als die halbe Volkszahl (`z / n ≥ v / 2`). -/
theorem gewichtet_mindestens_halb (tag : Datum) (d e v z n : Nat) (h : gewichtet tag d e v = some (z, n)) : v * n ≤ 2 * z := by
  unfold gewichtet geltend at h
  split at h
  · cases h
  · split at h
    · injection h with h
      injection h with h1 h2
      subst h1 h2
      have h3 : v * (2 * d) = 2 * (d * v) := by rw [Nat.mul_left_comm, Nat.mul_comm v d]
      rw [h3]
      exact Nat.mul_le_mul_left 2 (Nat.mul_le_mul_right v (Nat.le_add_right d e))
    · cases h

/-- Mehr Finanzkraft je Einwohner senkt die gewichtete Volkszahl nie (gleicher Nenner). -/
theorem gewichtet_monoton (tag : Datum) (d e e' v z n z' n' : Nat) (he : e ≤ e') (h : gewichtet tag d e v = some (z, n))
    (h' : gewichtet tag d e' v = some (z', n')) : z ≤ z' ∧ n = n' := by
  unfold gewichtet geltend at h h'
  split at h
  · cases h
  · rename_i hd
    simp only [hd, ↓reduceIte] at h'
    split at h
    · rename_i hg
      simp only [hg, ↓reduceIte] at h'
      injection h with h
      injection h with h1 h2
      injection h' with h'
      injection h' with h3 h4
      subst h1 h2 h3 h4
      exact ⟨Nat.mul_le_mul_right v (Nat.add_le_add_left he d), rfl⟩
    · cases h

example : gewichtet ⟨2026, 1, 1⟩ 1000 1000 500 = some (1000000, 2000) := by decide
/-- Halbe Finanzkraft: drei Viertel der Volkszahl (375 von 500). -/
example : gewichtet ⟨2026, 1, 1⟩ 1000 500 500 = some (750000, 2000) := by decide
example : gewichtet ⟨2026, 1, 1⟩ 0 500 500 = none := by decide
example : (500000 : Nat) * 2 = 500 * 2000 := by decide
example : (1000000 : Nat) = 500 * 2000 := gewichtet_durchschnitt ⟨2026, 1, 1⟩ 1000 500 1000000 2000 (by decide)
example : 500 * 2000 ≤ 2 * 750000 := gewichtet_mindestens_halb ⟨2026, 1, 1⟩ 1000 500 500 750000 2000 (by decide)
example : (750000 : Nat) ≤ 1250000 ∧ (2000 : Nat) = 2000 :=
  gewichtet_monoton ⟨2026, 1, 1⟩ 1000 500 1500 500 750000 2000 1250000 2000 (by decide) (by decide) (by decide)

/-! ## Nachweis der Mittelverwendung (§ 10 Abs 3) -/

/-- § 10 Abs 3: bis zum 30. Juni des Folgejahres, erstmals für das Jahr 2022 (Art. II Abs 2 LGBl. Nr. 58/2022); für frühere Jahre
`none`. Fällt der Tag auf einen freien Tag, ist bis zum nächsten Werktag offen. -/
def nachweisRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if 2022 ≤ jahr then
    some (rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 6, 30⟩ tag)
  else none

theorem nachweis_grenze :
    nachweisRechtzeitig 2028 ⟨2029, 7, 2⟩ = some .offen ∧ nachweisRechtzeitig 2025 ⟨2026, 6, 30⟩ = some .ja ∧
      nachweisRechtzeitig 2025 ⟨2026, 7, 1⟩ = some .nein ∧ nachweisRechtzeitig 2022 ⟨2023, 6, 30⟩ = some .ja ∧
      nachweisRechtzeitig 2021 ⟨2022, 7, 1⟩ = none := by decide +kernel

end AustrianLawLean.KtnRDG.Beitraege
