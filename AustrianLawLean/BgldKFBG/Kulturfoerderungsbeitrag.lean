import AustrianLawLean.ORFBeitrG.Beitragspflicht

/-!
# Burgenländischer Kulturförderungsbeitrag (§§ 1 bis 3 Bgld. Kulturförderungsbeitragsgesetz 2024)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Burgenländisches
Kulturförderungsbeitragsgesetz 2024 (Gesetzesnummer 20001438): § 1 (`LBG40026007`), § 2 (`LBG40026008`),
§ 3 (`LBG40029592`, ab 1. 1. 2025).

Zitate:
* **§ 1 KFBG:** „Das Land Burgenland erhebt von Personen, die zur Entrichtung von ORF-Beiträgen gemäß dem
  ORF-Beitrags-Gesetz 2024 verpflichtet sind, eine ausschließliche Landesabgabe (Kulturförderungsbeitrag),
  insoweit die ORF-Beiträge aufgrund eines Wohnsitzes (§ 3 des ORF-Beitrags-Gesetzes 2024) oder aufgrund von
  Betriebsstätten (§ 4 des ORF-Beitrags-Gesetzes 2024) im Burgenland zu entrichten sind.“
* **§ 2 KFBG:** „(1) Der Kulturförderungsbeitrag ist von den ORF-Beitragspflichtigen im privaten Bereich
  (§ 3 ORF-Beitrags-Gesetz 2024) und im betrieblichen Bereich (§ 4 ORF-Beitrags-Gesetz 2024) zu entrichten.
  (2) Keine Beitragspflicht besteht für Personen, für die eine Beitragspflicht nach dem ORF-Beitrags-Gesetz
  2024 nicht besteht, oder die gemäß §§ 4a bis 6 ORF-Beitrags-Gesetz 2024 von der Beitragspflicht befreit
  sind.“
* **§ 3 Abs 1 KFBG:** „Bemessungsgrundlage für die Berechnung der Abgabe im privaten Bereich gemäß § 3 des
  ORF-Beitrags-Gesetzes 2024 sind die monatlich aufgrund eines Hauptwohnsitzes im Burgenland zu
  entrichtenden ORF-Beiträge nach dem ORF-Beitrags-Gesetz 2024.“
* **§ 3 Abs 2 Satz 1 KFBG:** „Bemessungsgrundlage für die Berechnung der Abgabe im betrieblichen Bereich
  gemäß § 4 des ORF-Beitrags-Gesetzes 2024 sind die monatlich aufgrund von Betriebsstätten im Burgenland zu
  entrichtenden ORF-Beiträge nach dem ORF-Beitrags-Gesetz 2024.“
* **§ 3 Abs 2 Z 2 KFBG** (Auszug): „Für Jahre, in denen Unternehmer ORF-Beiträge auf Basis einer bundesweit
  ermittelten Summe der Arbeitslöhne entrichten müssen […], wird die bundesweite Anzahl an ORF-Beiträgen auf
  die Länder im Verhältnis der Arbeitslöhne für Betriebsstätten in den einzelnen Ländern aliquot aufgeteilt,
  wobei a) die sich daraus für jedes Land ergebende Anzahl an ORF-Beiträgen kaufmännisch auf ganze Zahlen
  gerundet wird, […]“
* **§ 3 Abs 3 Satz 1 KFBG:** „Die Höhe der Abgabe beträgt monatlich 30% der Bemessungsgrundlage.“
* **§ 3 Abs 4 KFBG:** „Die Abgabenbeträge sind auf volle zehn Cent auf- oder abzurunden; Beträge unter
  fünf Cent sind abzurunden, Beträge ab fünf Cent sind aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Burgenland, CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "ORF-Beitrags-Gesetz 2024 §3" --gericht Vwgh` (die Treffer zum Kulturförderungsbeitrag).
* VwGH 7. 10. 2025, Ra 2025/15/0014, RS 1 (ECLI:AT:VWGH:2025:RA2025150014.L01): „Der burgenländische
  Kulturförderungsbeitrag ist eine Landesabgabe, die an die ORF-Beitragspflicht anknüpft. Eine Beitragspflicht
  besteht für jene Beitragspflichtigen im privaten Bereich, die auf Grund eines Hauptwohnsitzes im Burgenland
  ORF-beitragspflichtig sind (§ 2 Abs. 1 iVm § 1 KFBG 2024 iVm § 3 Abs. 1 ORF-Beitrags-Gesetz 2024).“
* VwGH 7. 10. 2025, Ra 2025/15/0014, RS 2 (ECLI:AT:VWGH:2025:RA2025150014.L02): Gegenstand der Rundung
  nach § 3 Abs 4 KFBG 2024 ist „der monatliche Abgabenanspruch und nicht die zusammengefasst eingehobene
  Summe mehrerer Beiträge“. Daher rundet `abgabeMonat` je Monat.

## Befunde

* **Privat 4,60 Euro (`abgabe_privat`):** 30 % von 15,30 Euro sind 4,59 Euro, gerundet auf volle zehn Cent
  4,60 Euro; ORF-Beitrag und Kulturförderungsbeitrag zusammen 19,90 Euro im Monat.
* **Rundung höchstens fünf Cent (`rundung_hoechstens_fuenf_cent`):** Die gerundete Abgabe weicht von 30 %
  der Bemessungsgrundlage um höchstens fünf Cent ab, und sie ist ein Vielfaches von zehn Cent
  (`abgabe_vielfaches_von_zehn`).
* **Monatlich runden (`monatsrundung_vs_jahr`):** Zwölf gerundete Monatsabgaben (55,20 Euro) sind mehr als
  30 % der Jahresbeiträge, auf zehn Cent gerundet (55,10 Euro); nach dem Rechtssatz zählt die Monatsabgabe.
* **Ohne ORF-Beitrag keine Abgabe (`ohne_orf_beitrag_keine_abgabe`, § 2 Abs 2):** Wer nach dem ORFBeitrG nicht
  zahlt (keine Pflicht oder befreit), zahlt auch den Kulturförderungsbeitrag nicht.
* **Nie weniger bei mehr Beitrag (`abgabe_monoton`).**

**Annahmen:** (1) Beträge sind Cent je Monat. (2) Die Aufteilung der bundesweiten Anzahl nach § 3 Abs 2 Z 2
wird mit kaufmännischer Rundung des Anteils gerechnet (`anteilBurgenland`); der Rundungsausgleich nach lit b
und c ist nicht modelliert.

## Nicht modelliert

* Der Rundungsausgleich zwischen den Ländern (§ 3 Abs 2 Z 2 lit b und c) und die Verringerung der Abgabe
  im Fall der Deckelung nach § 4 Abs 4 ORFBeitrG in der Fassung mit Gemeindestaffel (§ 3 Abs 2 Z 1 und
  Abs 3 Satz 2).
* Behörden, Verfahren, Einhebungsvergütung und Zweckwidmung (§§ 4 bis 6), die Beschwerde an das
  Landesverwaltungsgericht.
* Ob ein Wohnsitz im Burgenland liegt, ist ein Eingabewert (der Beitrag richtet sich nach der Adresse des
  Hauptwohnsitzes).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldKFBG.Kulturfoerderungsbeitrag

open ORFBeitrG

/-- § 3 Abs 3 und 4 KFBG: 30 % der Bemessungsgrundlage `b` (monatlich zu entrichtende ORF-Beiträge in
    Cent), auf volle zehn Cent auf- oder abgerundet (ab fünf Cent auf). Die Rechnung ist
    `(b * 30 / 100)` Cent, kaufmännisch auf zehn Cent: `(b * 30 + 500) / 1000 * 10`. -/
def abgabeMonat (b : Nat) : Nat := (b * 30 + 500) / 1000 * 10

/-- § 2 Abs 2 mit § 3 Abs 1: Der Kulturförderungsbeitrag im privaten Bereich je Monat. `orfBeitrag` ist der
    aufgrund eines Hauptwohnsitzes im Burgenland monatlich zu entrichtende ORF-Beitrag (null, wenn keine
    Pflicht besteht oder Befreiung). -/
def privatMonat (orfBeitrag : Nat) : Nat := abgabeMonat orfBeitrag

/-- § 3 Abs 2 Satz 1: Der Kulturförderungsbeitrag im betrieblichen Bereich je Monat bei `anzahl`
    ORF-Beiträgen aufgrund von Betriebsstätten im Burgenland. -/
def betriebMonat (anzahl : Nat) : Nat := abgabeMonat (anzahl * Beitragspflicht.beitragMonat)

/-- § 3 Abs 2 Z 2 lit a: Der Anteil des Landes an der bundesweiten Anzahl `gesamt` der ORF-Beiträge im
    Verhältnis der Arbeitslöhne (`lohnLand` zu `lohnGesamt`), kaufmännisch auf ganze Zahlen gerundet.
    Ohne den Rundungsausgleich nach lit b und c. -/
def anteilBurgenland (gesamt lohnLand lohnGesamt : Nat) : Nat :=
  if lohnGesamt = 0 then 0 else (gesamt * lohnLand * 2 + lohnGesamt) / (2 * lohnGesamt)

/-- Befund: Die Abgabe ist immer ein Vielfaches von zehn Cent (§ 3 Abs 4). -/
theorem abgabe_vielfaches_von_zehn (b : Nat) : abgabeMonat b % 10 = 0 := by
  unfold abgabeMonat
  omega

/-- Befund: Die gerundete Abgabe weicht von 30 % der Bemessungsgrundlage um höchstens fünf Cent ab
    (in Hundertstelcent gerechnet: `abgabe * 100` liegt höchstens 500 neben `b * 30`). -/
theorem rundung_hoechstens_fuenf_cent (b : Nat) :
    abgabeMonat b * 100 ≤ b * 30 + 500 ∧ b * 30 ≤ abgabeMonat b * 100 + 500 := by
  unfold abgabeMonat
  omega

/-- Befund: Mit mehr ORF-Beitrag steigt die Abgabe nie ab. -/
theorem abgabe_monoton {a b : Nat} (h : a ≤ b) : abgabeMonat a ≤ abgabeMonat b := by
  unfold abgabeMonat
  omega

/-- Befund (§ 2 Abs 2): Ohne ORF-Beitrag keine Abgabe. -/
theorem ohne_orf_beitrag_keine_abgabe : privatMonat 0 = 0 := by decide

/-- Befund: 30 % von 15,30 Euro sind 4,59 Euro, gerundet 4,60 Euro; zusammen mit dem ORF-Beitrag
    19,90 Euro im Monat. -/
theorem abgabe_privat :
    privatMonat Beitragspflicht.beitragMonat = 460 ∧
    Beitragspflicht.beitragMonat + privatMonat Beitragspflicht.beitragMonat = 1990 := by
  decide

/-- Befund: Rundung je Monat (VwGH Ra 2025/15/0014): zwölf Monatsabgaben 55,20 Euro, dagegen 30 % von
    zwölf ORF-Beiträgen (183,60 Euro: 55,08 Euro) auf zehn Cent gerundet nur 55,10 Euro. -/
theorem monatsrundung_vs_jahr :
    12 * privatMonat Beitragspflicht.beitragMonat = 5520 ∧
    abgabeMonat (12 * Beitragspflicht.beitragMonat) = 5510 := by
  decide

/-- Beispiel Betrieb: sieben ORF-Beiträge im Burgenland: 30 % von 107,10 Euro sind 32,13 Euro, gerundet
    32,10 Euro. -/
theorem beispiel_betrieb : betriebMonat 7 = 3210 := by decide

/-- Beispiel Aufteilung: Von 7 bundesweiten Beiträgen entfallen bei einem Lohnanteil des Burgenlands von
    einem Viertel (1,75, gerundet 2) zwei auf das Burgenland; bei einem Lohnanteil von 10 % (0,7) einer. -/
theorem beispiel_anteil :
    anteilBurgenland 7 25 100 = 2 ∧ anteilBurgenland 7 10 100 = 1 ∧ anteilBurgenland 7 0 100 = 0 ∧
    anteilBurgenland 7 0 0 = 0 := by
  decide

end AustrianLawLean.BgldKFBG.Kulturfoerderungsbeitrag
