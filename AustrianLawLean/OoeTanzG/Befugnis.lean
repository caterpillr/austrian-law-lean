import AustrianLawLean.OoeTanzG.Betrieb

/-!
# Oö. Tanzschulgesetz 2010: Fachkenntnisse, gemeinschaftliche Fortführung und die übrigen Straftatbestände

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000606, Fassung vom 28. Dezember 2026 (LGBl. Nr. 30/2010 in der Fassung LGBl.
Nr. 59/2024). Ergänzt `OoeTanzG.Betrieb`.

Zitate (Dokumentnummern `LOO…`):
* **§ 3 Abs 1 Satz 2** (`LOO40017968`, Auszug): „durch eine Prüfung, die vor zur Abnahme von Tanzprüfungen berufenen und auf gesetzlicher Grundlage
  gebildeten Kommissionen in anderen Bundesländern abgelegt worden ist, oder durch den erfolgreichen Abschluss des im Rahmen der Fachschule des
  Verbands der Tanzlehrer Wiens absolvierten Ausbildungslehrgangs oder eines vergleichbaren Lehrgangs.“
* **§ 10 Abs 2** (`LOO40010425`, Auszug): „so steht es ihnen gemeinschaftlich zu, soweit die Inhaberin bzw. der Inhaber der Berechtigung diesbezüglich
  rechtsgültig nichts anderes verfügt hat. Einzelne Berechtigte können für ihre Person auf ihr Recht verzichten.“
* **§ 13 Abs 1 Z 1** (`LOO40013399`, Auszug): „erwerbsmäßig Tanzunterricht für Gesellschafts- und Volkstanz erteilt, ohne dafür eine Berechtigung
  gemäß § 7 zu besitzen“.
* **§ 13 Abs 1 Z 4** (`LOO40013399`, Auszug): „dem Verbot der Durchführung reiner Unterhaltungsveranstaltungen in Tanzschulen gemäß § 11 Abs. 1
  zuwiderhandelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Wie in `OoeTanzG.Betrieb`: § 3 seit 21. Juli 2017, § 10 seit 1. Mai 2010, § 13 seit 1. Februar 2013; davor `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `ris.py judikatur --suchworte Tanzschule` (Justiz: 5 Treffer; LVwG: 13 Treffer, die 10 gezeigten zu anderen
Gesetzen) und `--suchworte Tanzlehrer --gericht Vwgh` (1 Treffer: VwGH 2013/02/0175 zum NÖ Veranstaltungsgesetz 2007). Zu den modellierten Stellen wurde keine Entscheidung gefunden.

## Befunde

* **Keine eigenen Befunde.** `ooe_verzicht_wirkt_allein` entfaltet nur die Zählung in `gemeinschaftlichBerechtigt` und ist als ausgewiesen geführt.

**Annahmen und Lesarten:**
* *Lesart (§ 3 Abs 1 Satz 2):* Ob ein anderer Lehrgang „vergleichbar“ ist, ist eine Wertung.
* *Lesart (§ 13 Abs 1 Z 4):* ‚reine Unterhaltungsveranstaltung‘ wird mit ‚vorwiegend der reinen Unterhaltung dienend‘ (§ 11 Abs 1) gleichgesetzt.
* *Lesart (§ 10 Abs 2):* Eine wirksame Verfügung der Inhaberin geht vor; ohne sie steht das Recht allen, die es geltend machen und nicht verzichtet
  haben, gemeinsam zu.

## Nicht modelliert

§ 1 (Anzeigepflicht, Formen), § 3 Abs 1 Satz 3 (Qualifikationsniveau), § 5 (Anerkennungsgesetz), § 6 Abs 1 und 2 (Eignung der Räume: eine Wertung; Verordnung), § 7 Abs 3 (Anhörung), § 11 Abs 2, § 12 (Überwachung). Wer als Verfügung des Verstorbenen rechtsgültig ist (Erbrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 10, 13 Oö. Tanzschulgesetz 2010 | `ooe_gemeinschaft_faelle`, `ooe_uebertretung_faelle`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OoeTanzG.Betrieb

namespace AustrianLawLean.OoeTanzG.Befugnis

/-! ## Fachkenntnisse (§ 3 Abs 1 Satz 2) -/

/-- § 3 Abs 1 Satz 2: Der Nachweis der Fachkenntnisse: Prüfung vor einer gesetzlich gebildeten Kommission eines anderen Bundeslandes, der Lehrgang der
Fachschule des Verbands der Tanzlehrer Wiens oder ein vergleichbarer (Wertung). Daneben kann eine Anerkennung nach § 5 (Oö. BAG, Verordnung) den
Nachweis ersetzen (`ersatzNachPar5`, Wertung). -/
def fachkenntnisseNachgewiesen (stichtag : Datum) (pruefungAnderesLand lehrgangWien : Bool) (vergleichbarerLehrgang ersatzNachPar5 : Wertung) :
    Option Wertung :=
  abFassung ab2017 stichtag
    (Wertung.oder (Wertung.ofBool (pruefungAnderesLand || lehrgangWien)) (Wertung.oder vergleichbarerLehrgang ersatzNachPar5))

/-- Jeder Weg genügt. -/
theorem ooe_fachkenntnisse_faelle :
    fachkenntnisseNachgewiesen ⟨2027, 1, 1⟩ true false .nein .nein = some .ja ∧
    fachkenntnisseNachgewiesen ⟨2027, 1, 1⟩ false true .nein .nein = some .ja ∧
    fachkenntnisseNachgewiesen ⟨2027, 1, 1⟩ false false .ja .nein = some .ja ∧
    fachkenntnisseNachgewiesen ⟨2027, 1, 1⟩ false false .nein .ja = some .ja ∧
    fachkenntnisseNachgewiesen ⟨2027, 1, 1⟩ false false .nein .nein = some .nein ∧
    fachkenntnisseNachgewiesen ⟨2027, 1, 1⟩ false false .nein .offen = some .offen ∧
    fachkenntnisseNachgewiesen ⟨2017, 7, 20⟩ true false .nein .nein = none := by decide +kernel

/-! ## Erteilen ohne Berechtigung (§ 13 Abs 1 Z 1, 4) -/

/-- § 13 Abs 1 Z 1: Übertretung, wer erwerbsmäßig Gesellschafts- oder Volkstanz unterrichtet, ohne eine Berechtigung nach § 7 zu haben. -/
def unterrichtOhneBerechtigung (stichtag : Datum) (erwerbsmaessig gesellschaftOderVolkstanz berechtigt : Bool) : Option Bool :=
  abFassung ab2013 stichtag (erwerbsmaessig && gesellschaftOderVolkstanz && !berechtigt)

/-- § 13 Abs 1 Z 4 mit § 11 Abs 1: Übertretung durch eine reine Unterhaltungsveranstaltung. Dient die Veranstaltung vorwiegend der reinen
Unterhaltung, ja; dient sie das nicht und vorwiegend dem Unterricht, nein. Ist sie beides nicht (weder vorwiegend Unterricht noch reine
Unterhaltung), bleibt offen: § 11 Abs 1 ist verletzt, § 13 nennt nur ‚reine Unterhaltungsveranstaltungen‘. -/
def unterhaltungsveranstaltungUebertretung (stichtag : Datum) (vorwiegendUnterricht vorwiegendUnterhaltung : Wertung) : Option Wertung :=
  abFassung ab2013 stichtag <|
    Wertung.oder vorwiegendUnterhaltung (Wertung.und .offen (Wertung.nicht vorwiegendUnterricht))

/-- Nur erwerbsmäßiger Unterricht in diesen Tänzen ohne Berechtigung; eine reine Unterhaltungsveranstaltung ist eine Übertretung, ohne
reine Unterhaltung und ohne Unterricht bleibt es offen. -/
theorem ooe_uebertretung_faelle :
    unterrichtOhneBerechtigung ⟨2027, 1, 1⟩ true true false = some true ∧
    unterrichtOhneBerechtigung ⟨2027, 1, 1⟩ true true true = some false ∧
    unterrichtOhneBerechtigung ⟨2027, 1, 1⟩ false true false = some false ∧
    unterrichtOhneBerechtigung ⟨2027, 1, 1⟩ true false false = some false ∧
    unterrichtOhneBerechtigung ⟨2013, 1, 31⟩ true true false = none ∧
    unterhaltungsveranstaltungUebertretung ⟨2027, 1, 1⟩ .nein .ja = some .ja ∧
    unterhaltungsveranstaltungUebertretung ⟨2027, 1, 1⟩ .ja .nein = some .nein ∧
    unterhaltungsveranstaltungUebertretung ⟨2027, 1, 1⟩ .offen .nein = some .offen ∧
    unterhaltungsveranstaltungUebertretung ⟨2027, 1, 1⟩ .nein .nein = some .offen := by decide +kernel

/-! ## Gemeinschaftliche Fortführung (§ 10 Abs 2) -/

/-- Berechtigte nach § 10 Abs 1, die das Recht geltend machen: je Person, ob sie verzichtet hat. -/
abbrev Verzichte := List Bool

/-- § 10 Abs 2: Wie viele Personen steht das Recht gemeinschaftlich zu? Ohne wirksame Verfügung des Verstorbenen: allen, die nicht verzichtet haben.
Mit Verfügung: `none` (was sie anordnet, ist nicht modelliert). -/
def gemeinschaftlichBerechtigt (stichtag : Datum) (verfuegung : Bool) (verzichtet : Verzichte) : Option Nat :=
  if verfuegung then none else abFassung ab2010 stichtag (verzichtet.filter (fun v => !v)).length

/-- Zwei von drei bleiben, wenn eine Person verzichtet; mit Verfügung sagt das Modell nichts. -/
theorem ooe_gemeinschaft_faelle :
    gemeinschaftlichBerechtigt ⟨2027, 1, 1⟩ false [false, true, false] = some 2 ∧
    gemeinschaftlichBerechtigt ⟨2027, 1, 1⟩ false [true] = some 0 ∧
    gemeinschaftlichBerechtigt ⟨2027, 1, 1⟩ true [false] = none := by decide +kernel

/-- Ausgewiesen (entfaltet nur `gemeinschaftlichBerechtigt`): Ein Verzicht nimmt genau die verzichtende Person heraus: Die Zahl der übrigen ändert sich nicht. -/
theorem ooe_verzicht_wirkt_allein (s : Datum) (v : Verzichte) (hs : Datum.le ab2010 s = true) :
    gemeinschaftlichBerechtigt s false (true :: v) = gemeinschaftlichBerechtigt s false v := by
  simp [gemeinschaftlichBerechtigt, abFassung, hs]

/-- Anwendung: Am 1. Jänner 2027 ändert ein weiterer Verzichtender nichts an der Zahl der übrigen zwei. -/
example : gemeinschaftlichBerechtigt ⟨2027, 1, 1⟩ false [true, false, false] = gemeinschaftlichBerechtigt ⟨2027, 1, 1⟩ false [false, false] :=
  ooe_verzicht_wirkt_allein _ _ (by decide)

end AustrianLawLean.OoeTanzG.Befugnis
