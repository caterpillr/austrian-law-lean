import AustrianLawLean.Grundlagen.Datum

/-!
# Aufzeichnung und Aufbewahrung (§ 33 WAG 2018) und Kundengelder im Konzern (§ 40 Abs 8 und 9 WAG 2018)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wertpapieraufsichtsgesetz 2018 (WAG 2018), Gesetzesnummer `20009943`: § 33 (`NOR40203229`), § 40 (`NOR40195436`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser zwei Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 33 Abs 5 Satz 2 WAG 2018:** „Es ist ausreichend, dies Neu- und Altkunden einmal vor Erbringung der Wertpapierdienstleistungen mitzuteilen, zumindest aber einmal pro Jahr.“
* **§ 33 Abs 6 WAG 2018:** „ist es nicht gestattet, für diese telefonische Wertpapierdienstleistungen zu erbringen oder telefonische Anlagetätigkeiten auszuüben“
* **§ 33 Abs 9 Satz 1 WAG 2018:** „die gemäß Abs. 2 bis 8 gespeicherten Aufzeichnungen den betreffenden Kunden auf Anfrage kostenlos zur Verfügung zu stellen und fünf Jahre aufzubewahren“
* **§ 33 Abs 9 Satz 2 und 3 WAG 2018:** „Die FMA kann längere Aufbewahrungsfristen mit Verordnung nach einer eingehenden Prüfung ihrer Erforderlichkeit und Verhältnismäßigkeit anordnen“ und „Die Aufbewahrungsfristen dürfen sieben Jahre nicht überschreiten.“
* **§ 40 Abs 8 WAG 2018:** „dürfen die bei einem solchen Unternehmen der Gruppe oder bei einer Gemeinschaft von solchen Unternehmen der Gruppe hinterlegten Gelder die Grenze von 20 vH aller Kundengelder des Rechtsträgers nicht übersteigen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `WAG.Kosten` (§ 60 Abs 5 Satz 2: Erklärungen professioneller Kunden sind aufzuzeichnen), `WAG.Beratung` (§ 56 Abs 4 Satz 2).

## Rechtsprechung

Abgefragt: `ris.py judikatur "WAG 2018 §33"` und `"WAG 2018 §40"` beim OGH (`Justiz`); jeweils 0 Treffer, kein Rechtssatz. Es wird keine Rechtsprechung zitiert.

## Befunde

* **Aufbewahrung fünf Jahre, Verordnung bis sieben (`aufbewahrung`, `aufbewahrung_zwischen_fuenf_und_sieben`):** Ohne Verordnung der FMA gilt die Frist von fünf Jahren. Ordnet die FMA nach § 33 Abs 9 eine längere Frist an, darf sie sieben Jahre nicht überschreiten. Das Modell gibt dafür einen ehrlichen Ergebnistyp (`Aufbewahrung`): eine Frist in Jahren oder die Feststellung, dass die Verordnung die Grenze von sieben Jahren überschreitet.
  Eine Verordnung mit höchstens fünf Jahren ordnet keine „längere“ Frist an; dann bleibt es bei fünf Jahren.
* **Beginn und Ende der Frist (`aufbewahrenBis`):** Das Gesetz sagt nicht, ab wann die fünf Jahre laufen. **Lesart:** ab dem Tag der Speicherung; das Ende rechnet `plusJahre` mit Klemmregel (29. Februar zu 28. Februar). Das Modell nennt den Tag, bis zu dem aufzubewahren ist (einschließlich).
* **Mitteilung über die Aufzeichnung (`mitteilungFaellig`):** Die Mitteilung genügt einmal vor Erbringung der Dienstleistung, „zumindest aber“ einmal pro Jahr. **Lesart:** Eine neue Mitteilung ist spätestens ein Jahr nach der letzten fällig; ob „einmal pro Jahr“ das Kalenderjahr meint, sagt das Gesetz nicht.
* **Telefonische Dienstleistung ohne vorherige Information (`telefon_ohne_information_verboten`):** Abs 6 betrifft nur die Annahme, Übermittlung und Ausführung von Kundenaufträgen; ohne vorherige Information des Kunden über die Aufzeichnung ist das telefonische Erbringen dieser Dienstleistungen nicht gestattet.
  Für andere telefonische Dienstleistungen sagt Abs 6 nichts. Hat der Rechtsträger vorab informiert, steht Abs 6 nicht entgegen (`Telefonie.keinVerbotNachAbs6`); das ist keine Aussage, dass die Dienstleistung sonst erlaubt wäre (ehrlicher Ergebnistyp).
* **Kundengelder im Konzern (`konzernGrenze`, `konzern_grenze_genau_20_vH`):** Bei einem Kreditinstitut oder Geldmarktfonds derselben Unternehmensgruppe dürfen höchstens 20 vH aller Kundengelder des Rechtsträgers liegen (§ 40 Abs 8). Genau 20 vH ist noch erlaubt, mehr als 20 vH nicht („nicht übersteigen“). Die Überschreitung ist nach Abs 9 nur zulässig, wenn der Rechtsträger die Unverhältnismäßigkeit der Anforderungen nachweisen kann; das Modell gibt dafür einen eigenen Ausgang (`Konzerngrenze.ueberschrittenNachweisNoetig`).
* **Ausgewiesen:** `aufbewahrung_zwischen_fuenf_und_sieben`, `telefon_ohne_information_verboten` und `konzern_grenze_genau_20_vH` entfalten die Definitionen; `aufzeichnung_beispiele` sind Rechenbeispiele.

**Annahmen:** Beträge in Cent. Die Gelder aller Kunden und der im Konzern hinterlegte Betrag sind Angaben des Aufrufers. Der Vergleich rechnet in ganzen Cent: Der Konzernbetrag mal fünf steht gegen die Summe aller Kundengelder, damit 20 vH ohne Rundung geprüft werden (`konzernCent * 5 ≤ gesamtCent`).

## Nicht modelliert

* Inhalt der Aufzeichnungspflicht (Abs 1 bis 4, 7, 8: welche Gespräche und Mitteilungen aufzuzeichnen sind, Geräte der Mitarbeiter), die Pflicht, Aufzeichnungen dem Kunden kostenlos zur Verfügung zu stellen, und die Kontrolle bei Zweigstellen (Abs 10).
* Die Voraussetzungen der Hinterlegung nach § 40 Abs 5 bis 7, die regelmäßige Überprüfung und Meldung an die FMA nach Abs 9 Satz 2 und die übrigen Schutzpflichten für Kundengelder und Finanzinstrumente (§§ 38 bis 44).
* Aufbewahrungsfristen nach anderen Gesetzen (zum Beispiel UGB, BAO) und der Datenschutz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WAG.Aufzeichnung

open Grundlagen
open Grundlagen.Datum

/-- Ergebnis der Frist nach § 33 Abs 9: Jahre der Aufbewahrung oder eine Verordnung der FMA, die die Obergrenze von sieben Jahren überschreitet. -/
inductive Aufbewahrung where
  /-- Aufzubewahren für so viele Jahre. -/
  | jahre (n : Nat)
  /-- Die Verordnung der FMA ordnet mehr als sieben Jahre an; das lässt § 33 Abs 9 nicht zu. -/
  | verordnungUeberSiebenJahre
  deriving DecidableEq, Repr

/-- Die Aufbewahrungsfrist nach § 33 Abs 9: fünf Jahre; eine Verordnung der FMA kann eine längere Frist bis höchstens sieben Jahre anordnen (Verordnung mit höchstens fünf Jahren ordnet keine längere Frist an). -/
def aufbewahrung (verordnungJahre : Option Nat) : Aufbewahrung :=
  match verordnungJahre with
  | none => .jahre 5
  | some n => if n ≤ 5 then .jahre 5 else if n ≤ 7 then .jahre n else .verordnungUeberSiebenJahre

/-- Der Tag, bis zu dem aufzubewahren ist (einschließlich): Speicherungstag plus Frist in Jahren. **Lesart:** Die Frist läuft ab der Speicherung. -/
def aufbewahrenBis (gespeichert : Datum) (n : Nat) : Datum := plusJahre gespeichert n

/-- Ist die Mitteilung über die Aufzeichnung von Telefongesprächen und elektronischer Kommunikation fällig? Ohne frühere Mitteilung vor Erbringung der Dienstleistung; sonst spätestens ein Jahr nach der letzten (Lesart). -/
def mitteilungFaellig (letzteMitteilung : Option Datum) (heute : Datum) : Bool :=
  match letzteMitteilung with
  | none => true
  | some d => le (plusJahre d 1) heute

/-- Ergebnis der Prüfung des § 33 Abs 6: verboten oder nur „Abs 6 steht nicht entgegen“ (keine Aussage über andere Voraussetzungen). -/
inductive Telefonie where
  /-- Abs 6: Der Rechtsträger hat die Kunden nicht im Voraus über die Aufzeichnung informiert; telefonische Annahme, Übermittlung und Ausführung von Kundenaufträgen ist ihm nicht gestattet. -/
  | verbotenNachAbs6
  /-- Abs 6 steht nicht entgegen (die Kunden wurden vorab informiert); andere Anforderungen sind nicht geprüft. -/
  | keinVerbotNachAbs6
  deriving DecidableEq, Repr

/-- Telefonische Wertpapierdienstleistungen zur Annahme, Übermittlung oder Ausführung von Kundenaufträgen nach § 33 Abs 6: verboten, wenn der Rechtsträger die Kunden nicht im Voraus über die Aufzeichnung informiert hat. -/
def telefonie (kundenVorabInformiert : Bool) : Telefonie :=
  if kundenVorabInformiert then .keinVerbotNachAbs6 else .verbotenNachAbs6

/-- Ergebnis der Prüfung der Konzerngrenze nach § 40 Abs 8 und 9. -/
inductive Konzerngrenze where
  /-- Die Gelder im Konzern übersteigen 20 vH nicht. -/
  | eingehalten
  /-- Mehr als 20 vH: nur zulässig, wenn der Rechtsträger die Unverhältnismäßigkeit nachweist (§ 40 Abs 9). -/
  | ueberschrittenNachweisNoetig
  deriving DecidableEq, Repr

/-- Die Konzerngrenze: höchstens 20 vH aller Kundengelder (Cent) liegen bei Unternehmen der Gruppe, gerechnet ohne Rundung als `konzernCent * 5 ≤ gesamtCent`. -/
def konzernGrenze (konzernCent gesamtCent : Nat) : Konzerngrenze :=
  if konzernCent * 5 ≤ gesamtCent then .eingehalten else .ueberschrittenNachweisNoetig

/-! ## Sätze -/

/-- Die Aufbewahrungsfrist beträgt nie weniger als fünf und nie mehr als sieben Jahre, sofern es überhaupt eine zulässige Frist ist; ausgewiesen: entfaltet `aufbewahrung`. -/
theorem aufbewahrung_zwischen_fuenf_und_sieben (v : Option Nat) (n : Nat) (h : aufbewahrung v = .jahre n) :
    5 ≤ n ∧ n ≤ 7 := by
  unfold aufbewahrung at h
  cases v with
  | none => simp at h; omega
  | some m =>
    simp only at h
    by_cases h1 : m ≤ 5
    · simp [h1] at h; omega
    · by_cases h2 : m ≤ 7
      · simp [h1, h2] at h; omega
      · simp [h1, h2] at h

/-- Ordnet die FMA mehr als sieben Jahre an, ist die Verordnung unzulässig. -/
theorem verordnung_ueber_sieben (n : Nat) (h : 7 < n) : aufbewahrung (some n) = .verordnungUeberSiebenJahre := by
  unfold aufbewahrung
  have h1 : ¬ n ≤ 5 := by omega
  have h2 : ¬ n ≤ 7 := by omega
  simp [h1, h2]

/-- Ohne vorherige Information der Kunden ist die telefonische Dienstleistung nicht gestattet; ausgewiesen. -/
theorem telefon_ohne_information_verboten : telefonie false = .verbotenNachAbs6 ∧ telefonie true = .keinVerbotNachAbs6 := ⟨rfl, rfl⟩

/-- Genau 20 vH aller Kundengelder im Konzern sind noch erlaubt, ein Cent mehr nicht („nicht übersteigen“); ausgewiesen. -/
theorem konzern_grenze_genau_20_vH :
    konzernGrenze 20000 100000 = .eingehalten ∧ konzernGrenze 20001 100000 = .ueberschrittenNachweisNoetig := by decide

/-- Fünf Jahre ab dem 29. Februar 2024 enden am 28. Februar 2029 (Klemmregel). -/
theorem aufbewahren_bis_klemmt : aufbewahrenBis ⟨2024, 2, 29⟩ 5 = ⟨2029, 2, 28⟩ := by decide

/-! ## Beispiele; jeder Ausgang wird erreicht -/

theorem aufzeichnung_beispiele :
    aufbewahrung none = .jahre 5 ∧
    aufbewahrung (some 4) = .jahre 5 ∧
    aufbewahrung (some 7) = .jahre 7 ∧
    aufbewahrung (some 8) = .verordnungUeberSiebenJahre ∧
    aufbewahrenBis ⟨2026, 12, 9⟩ 5 = ⟨2031, 12, 9⟩ ∧
    mitteilungFaellig none ⟨2026, 12, 9⟩ = true ∧
    mitteilungFaellig (some ⟨2025, 12, 10⟩) ⟨2026, 12, 9⟩ = false ∧
    mitteilungFaellig (some ⟨2025, 12, 9⟩) ⟨2026, 12, 9⟩ = true := by
  decide

end AustrianLawLean.WAG.Aufzeichnung
