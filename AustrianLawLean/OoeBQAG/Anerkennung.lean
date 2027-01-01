import AustrianLawLean.Berufsanerkennung.Anerkennung
import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Oberösterreich: Voraussetzungen der Anerkennung von Berufsqualifikationen (Oö. BQAG §§ 6 bis 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung am 31. Dezember 2026, Gesetzesnummer 20000917, CC BY 4.0: § 6 (`LOO40017910`), § 7 (`LOO40017911`),
§ 8 (`LOO40017912`), § 9 (`LOO40021595`), § 10 (`LOO40017914`).

Zitate:
* § 6 Abs 4: „wenn die landesrechtliche Regelung ein Qualifikationsniveau gemäß Art. 11 lit. e RL 2005/36/EG vorsieht“
* § 7 Abs 3: „Die antragstellende Person kann zwischen der Absolvierung eines Anpassungslehrgangs oder der Ablegung einer Eignungsprüfung wählen.“
* § 7 Abs 5: „die Absolvierung eines Anpassungslehrgangs und zusätzlich die Ablegung einer Eignungsprüfung vorschreiben“

## Geltungsbeginn

§§ 6, 7, 8 und 10 gelten seit der Kundmachung des Gesetzes (RIS-Fassung 21. Juli 2017), § 9 in der Fassung LGBl. Nr. 94/2020 seit
30. Oktober 2020. Vor dem jeweiligen Tag gibt jede Funktion `none`; die Fassung des § 9 von 2017 ist nicht verglichen. Stichtag
ist der Tag des Antrags.

## Lesarten

* **„kann … vorschreiben“ (§ 7 Abs 1).** Ob überhaupt eine Maßnahme vorgeschrieben wird, steht im Ermessen der Behörde. Die
  Ergebnisse sagen, welche Art möglich ist, wenn vorgeschrieben wird; `keine` steht nur bei fehlendem Bedarf.
* **Sechs Monate für die Eignungsprüfung (§ 7 Abs 7).** Pflicht der Behörde; das Ende verschiebt sich wie bei den Fristen in
  `OoeBQAG.Fristen` (§ 33 Abs 2 AVG).
* **Frühjahr 2020.** Die Sechsmonatsfrist der Behörde läuft über `Berufsanerkennung.verfahrensfrist`, das die Hemmung von
  22. März bis 30. April 2020 (COVID-19-VwBG) mitrechnet. Das Alter einer Bescheinigung und die Höchstdauer des Lehrgangs sind
  keine Verfahrensfristen.
* **Zehn Jahre (§ 9).** Der Wortlaut misst an der Beendigung der Tätigkeit: `Berufsanerkennung.beendigungInnerhalb`.

## Rechtsprechung

Abgefragt am 29. und 31. Dezember 2026 auf der Website des RIS (Gesetzesname und Abkürzung; VwGH, VfGH, OGH, LVwG): keine
Entscheidung, die eine der hier gerechneten Regeln auslegt. Kein Treffer nennt das Gesetz. Nach einzelnen Paragraphen ist nur teilweise gesucht. Deshalb steht
hier kein Rechtssatz; die Lesarten sind Annahmen des Modells, keine Rechtsprechung.

Nicht zu diesem Gesetz: VwGH 17. 11. 2026, Ra 2023/04/0021 (Gleichhaltung nach § 373d GewO 1994) verlangt, im Einzelfall zu prüfen,
ob österreichische Rechtsvorschriften zu den Fächern gehören, die sich wesentlich unterscheiden. Hier ist das die Eingabe
`wesentlich`.

## Befunde

* **Lit a gegen lit e wird verweigert (`lit_a_fuer_lit_e_verweigert`)**; lit a gegen lit d kann beide Maßnahmen tragen.
* **Die Behörde bestimmt die Art nur in den in § 7 Abs 4 genannten Fällen**; bei lit a gegen lit d kann sie beide Maßnahmen
  vorschreiben (Abs 5), sonst wählt die antragstellende Person.

## Nicht modelliert

* § 3 (Sprachkenntnisse), § 5 (Zuordnung zu den Niveaus: Eingabe), § 7 Abs 2, 6, 8, 9 (Verhältnismäßigkeit, Begründung, Begriff
  der wesentlichen Unterschiede, Verordnung): Eingabe `wesentlich` bzw. `ausgeglichen`.
* § 10 Abs 1 bis 5, 7, 8 (vorzulegende Unterlagen; die Übermittlung binnen zwei Monaten in Abs 4 nennt keinen Beginn).

* § 12 (Berufsbezeichnung nach der Anerkennung), § 22 (partieller Zugang, siehe `Berufsanerkennung.partiellerZugang`), § 23
  (Berufspraktika).

Stellen ohne Modell:

@nicht-modelliert 20000917/p6@LOO40017910/abs3: Anerkennung des vom Herkunftsstaat bescheinigten Niveaus und der Gleichwertigkeit: Beweisregel; das Niveau ist die Eingabe `nachweis`.
@nicht-modelliert 20000917/p10@LOO40017914/abs1, 20000917/p10@LOO40017914/abs2: Vorzulegende Unterlagen und Befugnis der Behörde, Informationen zu verlangen: noch nicht modelliert.
@nicht-modelliert 20000917/p10@LOO40017914/abs3, 20000917/p10@LOO40017914/abs4, 20000917/p10@LOO40017914/abs5: Welche Bescheinigungen und Erklärungen hinreichen, samt der Zweimonatsfrist des Abs 4 ohne genannten Beginn: noch nicht modelliert.
@nicht-modelliert 20000917/p10@LOO40017914/abs7, 20000917/p10@LOO40017914/abs8: Bestätigung der Echtheit bei Zweifeln und Übersetzungen: Verfahrensschritte ohne Zahl oder Frist.
@nicht-modelliert 20000917/p7@LOO40017911/abs2: Verhältnismäßigkeit und Ausgleich durch Berufspraxis oder lebenslanges Lernen: Wertung im Einzelfall, Ergebnis als Eingabe `ausgeglichen`.
@nicht-modelliert 20000917/p7@LOO40017911/abs6: Inhalt der Begründung des Bescheides.
@nicht-modelliert 20000917/p7@LOO40017911/abs8: Begriff der wesentlichen Unterschiede: Eingabe `wesentlich`.
@nicht-modelliert 20000917/p7@LOO40017911/abs9: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 10 Oö. BQAG | `ausgleich`, `lit_a_fuer_lit_e_verweigert`

namespace AustrianLawLean.OoeBQAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung der §§ 6, 7, 8 und 10 seit dem 21. Juli 2017. -/
def inkraftBedingungen : Datum := ⟨2017, 7, 21⟩

/-- Fassung des § 9 seit dem 30. Oktober 2020. -/
def inkraftErfahrung : Datum := ⟨2020, 10, 30⟩

/-- § 6 Abs 1, 2 und 4: ob nach § 6 zu genehmigen ist. Abs 1 (im Herkunftsstaat erforderlicher Nachweis) und Abs 2 (nicht
    geregelte Tätigkeit: ein Jahr in den letzten zehn Jahren und ein vorbereitender Nachweis; das Jahr entfällt bei
    reglementiertem Ausbildungsgang). Abs 4 verweigert bei verlangtem Niveau lit e und Nachweis lit a.

    @key 20000917/p6@LOO40017910/abs1, 20000917/p6@LOO40017910/abs2, 20000917/p6@LOO40017910/abs4 -/
def bedingungenNach6 (antrag : Datum) (nachweis verlangt : Niveau)
    (imHerkunftGeregelt erforderlicherNachweis vorbereitungsnachweis : Wertung)
    (monateInZehnJahren : Nat) (reglementierterAusbildungsgang : Wertung) : Option Wertung :=
  if Datum.le inkraftBedingungen antrag then
    let geregelt := erforderlicherNachweis
    let sonst := einJahrPraxisGenuegt vorbereitungsnachweis monateInZehnJahren reglementierterAusbildungsgang
    let w := match imHerkunftGeregelt with
      | .ja => geregelt
      | .nein => sonst
      | .offen => if geregelt = sonst then geregelt else .offen
    some (if nachweis = .a ∧ verlangt = .e then .nein else w)
  else none

/-- Die Angaben zu Ausgleichsmaßnahmen. `selbstaendigNachErfahrung`: Fall des § 7 Abs 4 Z 3 (Anerkennung nach § 9, selbständige
    Tätigkeit oder Betriebsleitung, innerstaatliche Vorschriften nötig und vorgesehen). `ausnahme14`: Z 4. -/
structure Antrag where
  nachweis : Niveau
  verlangt : Niveau
  wesentlich : Wertung
  ausgeglichen : Wertung
  gemeinsameGrundsaetze : Wertung
  selbstaendigNachErfahrung : Wertung
  ausnahme14 : Wertung

/-- § 6 Abs 4 und § 7 Abs 1 bis 5 und § 8: Verweigerung bei lit a gegen lit e; nichts ohne Bedarf; bei lit a gegen lit d beide
    Maßnahmen möglich (Abs 5); in den Fällen des Abs 4 bestimmt die Behörde die Art; sonst wählt die Person (Abs 3).

    @key 20000917/p7@LOO40017911/abs1, 20000917/p7@LOO40017911/abs3, 20000917/p7@LOO40017911/abs4, 20000917/p7@LOO40017911/abs5, 20000917/p8@LOO40017912 -/
def ausgleich (antrag : Datum) (x : Antrag) : Option Massnahme :=
  if Datum.le inkraftBedingungen antrag then
    some (
      if x.nachweis = .a ∧ x.verlangt = .e then .verweigerung
      else match ausgleichsbedarf x.wesentlich x.ausgeglichen x.gemeinsameGrundsaetze with
        | .nein => .keine
        | .offen => .offen
        | .ja =>
          if x.nachweis = .a ∧ x.verlangt = .d then .beidesMoeglich
          else
            match (x.selbstaendigNachErfahrung.oder x.ausnahme14).oder
                (Wertung.ofBool (decide ((x.nachweis = .a ∧ x.verlangt = .c) ∨
                  (x.nachweis = .b ∧ (x.verlangt = .d ∨ x.verlangt = .e))))) with
            | .ja => .behoerdeBestimmt
            | .nein => .antragstellerWaehlt
            | .offen => .offen)
  else none

/-- § 7 Abs 1: der Anpassungslehrgang dauert höchstens drei Jahre.

    @key 20000917/p7@LOO40017911/abs1 -/
def lehrgangDauerGewahrt (antrag : Datum) (monate : Nat) : Option Bool :=
  if Datum.le inkraftBedingungen antrag then some (decide (monate ≤ 36)) else none

/-- § 7 Abs 7: Liegt der Prüfungstermin innerhalb der sechs Monate nach der Vorschreibung?

    @key 20000917/p7@LOO40017911/abs7 -/
def pruefungsterminRechtzeitig (vorschreibung termin : Datum) : Option Wertung :=
  abFassung inkraftBedingungen vorschreibung (verfahrensfrist vorschreibung (vorschreibung.plusMonate 6) termin)

/-- § 9: Anerkennung der Berufserfahrung für die Tätigkeiten des Anhangs IV Verzeichnis III; für andere Tätigkeiten keine
    Antwort.

    @key 20000917/p9@LOO40021595 -/
def erfahrungAnerkannt (antrag : Datum) (verzeichnisDrei : Bool) (e : Erfahrung) : Option Wertung :=
  if Datum.le inkraftErfahrung antrag ∧ verzeichnisDrei then some (berufserfahrungGenuegt e) else none

/-- § 10 Abs 6: Bescheinigungen nach Abs 3 bis 5 dürfen bei der Vorlage nicht älter als drei Monate sein.

    @key 20000917/p10@LOO40017914/abs6 -/
def bescheinigungAlterGewahrt (ausgestellt vorgelegt : Datum) : Option Bool :=
  if Datum.le inkraftBedingungen vorgelegt then bescheinigungNichtZuAlt ausgestellt vorgelegt else none

/-! ## Sätze -/

/-- Beispieleingabe: wesentliche, nicht ausgeglichene Unterschiede, keine Ausnahme. -/
def musterAntrag (nachweis verlangt : Niveau) : Antrag := ⟨nachweis, verlangt, .ja, .nein, .nein, .nein, .nein⟩

/-- Befähigungsnachweis nach lit a genügt nie, wenn lit e verlangt ist, was immer sonst vorliegt. -/
theorem lit_a_fuer_lit_e_verweigert (antrag : Datum) (x : Antrag) (h : Datum.le inkraftBedingungen antrag)
    (hn : x.nachweis = .a) (hv : x.verlangt = .e) : ausgleich antrag x = some .verweigerung := by
  simp [ausgleich, h, hn, hv]

/-- Die Fälle am 1. März 2026. -/
theorem ooebqag_ausgleich_beispiele :
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .d) = some .beidesMoeglich ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .c) = some .behoerdeBestimmt ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .b .e) = some .behoerdeBestimmt ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .c .d) = some .antragstellerWaehlt ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .e) = some .verweigerung ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .c .d with ausnahme14 := .ja } = some .behoerdeBestimmt ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .c .d with selbstaendigNachErfahrung := .offen } = some .offen ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .a .c with ausgeglichen := .ja } = some .keine ∧
    ausgleich ⟨2017, 7, 20⟩ (musterAntrag .a .d) = none := by decide +kernel

/-- Geregelte und nicht geregelte Tätigkeit im Herkunftsstaat; bei lit a gegen lit e wird nach § 6 Abs 4 verweigert. -/
theorem ooebqag_bedingungen_beispiele :
    bedingungenNach6 ⟨2026, 3, 1⟩ .b .c .ja .ja .nein 0 .nein = some .ja ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .b .nein .ja .ja 12 .nein = some .ja ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .b .nein .ja .ja 11 .nein = some .nein ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .b .offen .ja .nein 0 .nein = some .offen ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .e .ja .ja .nein 0 .nein = some .nein ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .b .e .ja .ja .nein 0 .nein = some .ja ∧
    bedingungenNach6 ⟨2017, 7, 20⟩ .b .c .ja .ja .nein 0 .nein = none := by decide +kernel

/-- **Satz (§ 6 Abs 4):** Wo `ausgleich` die Verweigerung ausgibt, gibt die Prüfung nach § 6 nie `ja`. -/
theorem verweigerung_nie_zu_genehmigen (antrag : Datum) (x : Antrag) (h g v : Wertung) (m : Nat) (r : Wertung)
    (hb : Datum.le inkraftBedingungen antrag) (hv : ausgleich antrag x = some .verweigerung) :
    bedingungenNach6 antrag x.nachweis x.verlangt h g v m r = some .nein := by
  have hae : x.nachweis = .a ∧ x.verlangt = .e := by
    refine Decidable.byContradiction (fun hn => ?_)
    simp only [ausgleich, hb, ↓reduceIte, hn, Option.some.injEq] at hv
    split at hv
    · cases hv
    · cases hv
    · split at hv
      · cases hv
      · split at hv <;> cases hv
  simp [bedingungenNach6, hb, hae]

/-- Höchstdauer des Lehrgangs und Sechsmonatsfrist, beide Seiten. -/
theorem lehrgang_und_pruefung_grenze :
    lehrgangDauerGewahrt ⟨2026, 3, 1⟩ 36 = some true ∧ lehrgangDauerGewahrt ⟨2026, 3, 1⟩ 37 = some false ∧
    pruefungsterminRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = some .ja ∧
    pruefungsterminRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = some .nein := by decide +kernel

/-- Berufserfahrung nach § 9 ab dem 30. Oktober 2020. -/
theorem ooebqag_erfahrung_beispiele :
    erfahrungAnerkannt ⟨2026, 3, 1⟩ true ⟨⟨24, .nein⟩, ⟨0, .nein⟩, .ja, .ja⟩ = some .ja ∧
    erfahrungAnerkannt ⟨2026, 3, 1⟩ true ⟨⟨24, .ja⟩, ⟨36, .nein⟩, .nein, .ja⟩ = some .nein ∧
    erfahrungAnerkannt ⟨2020, 10, 29⟩ true ⟨⟨36, .ja⟩, ⟨0, .nein⟩, .nein, .ja⟩ = none ∧
    bescheinigungAlterGewahrt ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some true ∧
    bescheinigungAlterGewahrt ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some false := by decide +kernel

/-- Beispiel zu `lit_a_fuer_lit_e_verweigert`. -/
example : ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .e) = some .verweigerung :=
  lit_a_fuer_lit_e_verweigert _ _ (by decide +kernel) rfl rfl

end AustrianLawLean.OoeBQAG
