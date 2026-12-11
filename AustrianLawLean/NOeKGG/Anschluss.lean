import AustrianLawLean.NOeKGG.Strafe

/-!
# Anschluss: Vereinbarung nach Art. 15a B-VG und Übergang zur Schulpflicht (NÖ KG 2006, SchPflG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). Vereinbarung gemäß Art. 15a B-VG
zwischen dem Bund und den Ländern über die Elementarpädagogik für die Kindergartenjahre 2022/23 bis
2026/27, BGBl. I Nr. 148/2022 (Gesetzesnummer 20012012): Art. 5 (`NOR40247071`), Art. 6
(`NOR40247072`), Art. 13 (`NOR40247079`). Die Vereinbarung gilt nach ihrem Titel für die
Kindergartenjahre bis 2026/27; für die Zeit danach (Abfrage mit `--datum 2027-10-01`) ist im RIS
keine Nachfolgevereinbarung zu finden. Das Landesrecht (NÖ KG 2006, § 19a `LNO40064971`) steht in den
Schwestermodulen; die Schulpflicht in `SchPflG/Schulpflicht.lean` (SchPflG § 2 Abs 1, § 24 Abs 4).

Zitate:
* **Art. 5 Abs 1 Vereinbarung:** „Zum Besuch von geeigneten elementaren Bildungseinrichtungen sind
  jene Kinder verpflichtet, die bis zum 31. August des jeweiligen Jahres das fünfte Lebensjahr
  vollendet haben. Die Besuchspflicht dauert bis zum 31. August nach Vollendung des sechsten
  Lebensjahres. Kinder, die die Schule vorzeitig besuchen, sind von der Besuchspflicht ausgenommen.“
* **Art. 5 Abs 3 Satz 1:** „Der verpflichtende Besuch der geeigneten elementaren
  Bildungseinrichtungen hat an mindestens vier Tagen pro Woche für 20 Stunden zu erfolgen.“
* **Art. 5 Abs 5 Satz 1 und 2:** „Die Länder haben die Einhaltung der Besuchspflicht
  sicherzustellen. Bei Verstoß gegen die Besuchspflicht sind Verwaltungsstrafen gegen die
  Erziehungsberechtigten zu verhängen, die sich an der Höhe der Verwaltungsstrafen für
  Schulpflichtverletzungen gemäß § 24 des Schulpflichtgesetzes, BGBl. Nr. 76/1985, zu orientieren
  haben.“
* **Art. 6 Abs 1 Satz 1:** „Die Länder verpflichten sich, einen beitragsfreien Besuch von geeigneten
  elementaren Bildungseinrichtungen im Ausmaß der Besuchspflicht gemäß Art. 5 sicherzustellen.“
* **Art. 13 Abs 2:** „Im Bereich des letzten verpflichtenden Kindergartenjahres verpflichten sich
  die Länder darüber hinaus, den beitragsfreien halbtägigen Besuch von geeigneten elementaren
  Bildungseinrichtungen im Ausmaß von 20 Stunden pro Woche im letzten Jahr vor Beginn der
  Schulpflicht gemäß Art. 6 landesgesetzlich zu gewährleisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026: VfGH `"Elementarpädagogik"` und `"Kindergarten"`, VwGH
`"Kindergartengesetz"`, Lvwg `"Kindergarten"`: null Treffer. Keine Rechtsprechung gefunden. Jede
Aussage hier über das Verhältnis des Landesgesetzes zur Vereinbarung ist ein **Vergleich der
Wortlaute** durch dieses Modell, keine Auslegung; eine Vereinbarung nach Art. 15a B-VG bindet die
Länder, die Eltern lesen den Pflichtbeginn aus dem Landesgesetz.

## Befunde

* **Vereinbarung: genau das letzte Jahr vor der Schule (`vereinbarung_letztes_jahr_vor_schule`):**
  Wer bis 31. August das fünfte Lebensjahr vollendet hat, ist besuchspflichtig; das ist für jedes
  Geburtsdatum das Jahr unmittelbar vor dem Beginn der Schulpflicht nach SchPflG § 2 Abs 1.
* **Niederösterreich und Vereinbarung stimmen überein (`noe_wie_vereinbarung`):** Das NÖ Gesetz
  setzt die Grenze bei „bis inklusive 1. September“, die Vereinbarung bei ‚bis zum 31. August
  vollendet‘. Wer am 1. September geboren ist, vollendet das fünfte Lebensjahr mit Ablauf des 31.
  August (`Datum.vollendetBisAblauf`, `bis_31_august`) und fällt damit unter beide Texte. **Unter der
  Annahme**, dass „vollendet“ den Zeitpunkt mit Ablauf des Vortags des Geburtstags meint (VwGH
  95/08/0240); liest man ‚bis zum 31. August vollendet‘ am Tag des 31. August selbst (Geburtstag am oder
  vor dem 31. August), wäre das Kind vom 1. September nach der Vereinbarung erst ein Jahr später
  verpflichtet und das NÖ Gesetz ginge einen Tag weiter.
* **Übergang zur Schulpflicht (`uebergang_zur_schulpflicht`):** Wer in Niederösterreich im Jahr `y`
  besuchspflichtig ist, wird im Jahr `y + 1` schulpflichtig (genau ein Pflichtjahr, siehe
  `Pflichtjahr.pflichtjahre_ein_jahr`).
* **Ausmaß und Beitragsfreiheit sind mindestens wie vereinbart (`ausmass_wie_vereinbarung`,
  `noe_beitragsfrei_mehr_als_pflichtausmass`):** Vier Tage und 20 Stunden pro Woche stimmen
  überein; die kostenlose Zeit nach § 25 Abs 1 (Montag bis Freitag, 7.00 bis 13.00 Uhr: 30 Stunden)
  ist größer als das Pflichtausmaß von 20 Stunden.
* **Strafe höher als bei der Schulpflicht (`hoechststrafe_ueber_schulpflicht`):** Die Obergrenze
  von 2.500 Euro nach § 37 Abs 2 NÖ KG 2006 liegt über der des § 24 Abs 4 SchPflG (440 Euro bis
  31. August 2026, 800 Euro ab 1. September 2026). Ob das der „Orientierung“ nach Art. 5 Abs 5 der
  Vereinbarung genügt, ist eine Wertung, die das Modell nicht trifft; der Vergleich der Obergrenzen
  ist nur nominal (das Landesgesetz nennt keine Untergrenze, SchPflG ab 1. September 2026 150 Euro).

**Annahmen:** (1) Die Gleichsetzung der „Besuchspflicht“ der Vereinbarung mit dem
Kindergartenbesuch nach § 19a ist eine Lesart (beide Texte verwenden verschiedene Wörter,
geeignete elementare Bildungseinrichtung gegen Kindergarten). (2) Es gilt der Wortlaut der
Vereinbarung für die Kindergartenjahre 2022/23 bis 2026/27.

## Nicht modelliert

* Die weiteren Länder (Wien, das Burgenland und andere), die ihre Umsetzung eigens geregelt haben.
  Im Wiener Kindergartengesetz (Gesetzesnummer 20000263) ist bei einer Stichwortsuche nach „pflicht“
  und „verpflichtend“ im Text aller 27 Bestimmungen (Abfrage am 5. Dezember 2026) keine Besuchspflicht
  der Eltern zu finden; wo Wien sie regelt, wurde nicht ermittelt (offen).
* Befreiung auf Antrag (Art. 5 Abs 7 Vereinbarung), häusliche Erziehung (Abs 6), Zweckzuschuss des
  Bundes (Art. 14), Mahlzeiten und Spezialangebote (Art. 6 Abs 2), Sprachförderung.
* Die Frage, ob die Pflicht über zwei Jahre ausgebaut wird: In der Fassung nach dem Ende der
  Vereinbarung ist im RIS nichts kundgemacht (offen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeKGG.Anschluss

open AustrianLawLean.Grundlagen Pflichtjahr Besuch Strafe

/-! ## Beginn der Besuchspflicht nach der Vereinbarung -/

/-- Art. 5 Abs 1 Satz 1: Das Kind hat „bis zum 31. August des jeweiligen Jahres“ das fünfte
    Lebensjahr vollendet, das heißt spätestens mit Ablauf des 31. August (`Datum.vollendetBisAblauf`):
    der fünfte Geburtstag liegt am oder vor dem 1. September des Jahres `y`. -/
def vereinbarungPflicht (geb : Datum) (y : Nat) : Bool :=
  Datum.vollendetBisAblauf geb ⟨y, 8, 31⟩ 5

/-- Das erste Jahr der Besuchspflicht nach Art. 5 Abs 1 Satz 1 der Vereinbarung. -/
def vereinbarungErsterJahr (geb : Datum) : Nat :=
  if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1) then geb.jahr + 5 else geb.jahr + 6

/-- Hilfssatz: Die Bedingung der Vereinbarung ist gleichwertig mit `vereinbarungErsterJahr ≤ y` (für
    ein gültiges Geburtsdatum). -/
theorem vereinbarungPflicht_iff (geb : Datum) (y : Nat) (hg : geb.gueltig = true) :
    vereinbarungPflicht geb y = true ↔ vereinbarungErsterJahr geb ≤ y := by
  have h1 : 1 ≤ geb.tag := by
    have := hg; simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at this; omega
  have h9 : geb.monat = 9 → (Datum.geburtstag geb 5).tag = geb.tag :=
    fun h => Datum.geburtstag_tag_eq geb 5 hg (by omega)
  unfold vereinbarungPflicht
  rw [Datum.bis_31_august]
  unfold Datum.vollendetAmAnfang vereinbarungErsterJahr Datum.le Datum.geburtstag at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  split <;> omega

/-- Befund: Nach der Vereinbarung ist das erste Pflichtjahr genau das Jahr vor dem Beginn der
    Schulpflicht (SchPflG § 2 Abs 1, aus `SchPflG.Schulpflicht.beginn`). -/
theorem vereinbarung_letztes_jahr_vor_schule (geb : Datum) :
    vereinbarungErsterJahr geb + 1 = schulbeginnJahr geb := by
  unfold vereinbarungErsterJahr schulbeginnJahr SchPflG.Schulpflicht.beginn
  split <;> simp only <;> omega

/-- Befund: Das NÖ Gesetz („bis inklusive 1. September“) und die Vereinbarung (‚bis zum 31. August
    vollendet‘, gelesen als Vollendung spätestens mit Ablauf des 31. August) lassen die Pflicht für
    jedes Geburtsdatum im selben Jahr beginnen. -/
theorem noe_wie_vereinbarung (geb : Datum) :
    ersterPflichtjahr geb = vereinbarungErsterJahr geb := by
  unfold ersterPflichtjahr vereinbarungErsterJahr
  rfl

/-- Befund (Übergang zur Schulpflicht): Wer in Niederösterreich im Kindergartenjahr `y`
    besuchspflichtig ist, wird im Jahr `y + 1` schulpflichtig (genau ein Pflichtjahr, siehe
    `Pflichtjahr`). -/
theorem uebergang_zur_schulpflicht (k : Kind) (y : Nat) (ht : 1 ≤ k.geb.tag)
    (h : status k y = .verpflichtet) :
    schulbeginnJahr k.geb = y + 1 := by
  obtain ⟨hlt, hbis⟩ := verpflichtet_vor_schulpflicht k y ht h
  rw [hatFuenftenBis_iff _ _ ht] at hbis
  unfold ersterPflichtjahr at hbis
  unfold schulbeginnJahr SchPflG.Schulpflicht.beginn at hlt ⊢
  split at hbis <;> split at hlt <;> split <;> (try simp only at hlt ⊢) <;> omega

/-! ## Ausmaß, Beitragsfreiheit, Strafe -/

/-- Art. 5 Abs 3 Satz 1: mindestens vier Tage pro Woche für 20 Stunden. -/
def vereinbarungAusmass (tage stunden : Nat) : Bool :=
  decide (4 ≤ tage ∧ 20 ≤ stunden)

/-- Befund: § 19a Abs 5 NÖ KG 2006 und Art. 5 Abs 3 der Vereinbarung verlangen dasselbe Ausmaß. -/
theorem ausmass_wie_vereinbarung (tage stunden : Nat) :
    ausmassErfuellt tage stunden = vereinbarungAusmass tage stunden := rfl

/-- Die kostenlosen Stunden einer Woche nach § 25 Abs 1: Montag bis Freitag, je 7.00 bis 13.00 Uhr. -/
def kostenloseStundenWoche : Nat :=
  ([Wochentag.mo, .di, .mi, .do, .fr].map fun w => Besuchstag.freiStunden ⟨w, 7, 13⟩).sum

/-- Befund: Die kostenlose Zeit (30 Stunden) übertrifft das Pflichtausmaß von 20 Stunden
    (Art. 6 Abs 1 und Art. 13 Abs 2 der Vereinbarung verlangen Beitragsfreiheit im Ausmaß der
    Besuchspflicht). -/
theorem noe_beitragsfrei_mehr_als_pflichtausmass :
    kostenloseStundenWoche = 30 ∧ 20 < kostenloseStundenWoche := by
  decide

/-- Befund: Die Obergrenze der Geldstrafe nach § 37 Abs 2 NÖ KG 2006 liegt über der des § 24 Abs 4
    SchPflG, in beiden Fassungen (nur nominal: Obergrenzen in Cent). -/
theorem hoechststrafe_ueber_schulpflicht :
    (SchPflG.Schulpflicht.strafrahmen .bis31Aug2026).2 < hoechststrafeCent ∧
    (SchPflG.Schulpflicht.strafrahmen .ab1Sep2026).2 < hoechststrafeCent := by
  decide

/-- Beispiele: Geburtstag am 31. August, 1. und 2. September 2021 nach NÖ Gesetz und Vereinbarung,
    Beginn der Schulpflicht dazu. **Annahme:** Keine Gefährdung oder Störung (Z 3, eine Wertung): `gefaehrdung := .nein`. -/
example :
    ersterPflichtjahr ⟨2021, 8, 31⟩ = 2026 ∧ vereinbarungErsterJahr ⟨2021, 8, 31⟩ = 2026 ∧
    ersterPflichtjahr ⟨2021, 9, 1⟩ = 2026 ∧ vereinbarungErsterJahr ⟨2021, 9, 1⟩ = 2026 ∧
    ersterPflichtjahr ⟨2021, 9, 2⟩ = 2027 ∧ vereinbarungErsterJahr ⟨2021, 9, 2⟩ = 2027 ∧
    schulbeginnJahr ⟨2021, 8, 31⟩ = 2027 ∧ schulbeginnJahr ⟨2021, 9, 1⟩ = 2027 ∧
    vereinbarungPflicht ⟨2021, 9, 1⟩ 2026 = true ∧ vereinbarungPflicht ⟨2021, 9, 2⟩ 2026 = false ∧
    vereinbarungPflicht ⟨2021, 8, 31⟩ 2026 = true ∧
    status { geb := ⟨2021, 9, 1⟩, gefaehrdung := .nein } 2026 = .verpflichtet := by
  decide

end AustrianLawLean.NOeKGG.Anschluss
