import AustrianLawLean.Berufsanerkennung.Anerkennung
import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Kärnten: Voraussetzungen der Anerkennung von Berufsqualifikationen (K-BQAG §§ 6, 7, 9 bis 11)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung am 31. Dezember 2026, Gesetzesnummer 20000212, CC BY 4.0: § 6 (`LKT40010604`), § 7
(`LKT40010605`), § 9 (`LKT40005313`), § 10 (`LKT40005314`), § 11 (`LKT40010607`). Die Fristen der Behörde stehen in
`KBQAG.Fristen`.

Zitate:
* § 6 Abs 4: „Die Aufnahme oder Ausübung eines Berufes ist nicht zu genehmigen, wenn die landesgesetzliche Regelung ein Diplom gemäß § 3 Abs. 1 lit. c erfordert und der Antragsteller nur über den Ausbildungsnachweis gemäß § 3 Abs. 1 lit. a verfügt.“
* § 7 Abs 2: „Der Antragsteller hat die Wahl zwischen einem Anpassungslehrgang und einer Eignungsprüfung.“
* § 7 Abs 2a: „sind sowohl ein Anpassungslehrgang als auch eine Eignungsprüfung vorzuschreiben.“
* § 10 Abs 3: „Die Tätigkeit gemäß Abs. 1 lit. a und lit. b Z 2 darf nicht mehr als zehn Jahre vor Einreichung des vollständigen Antrages gemäß § 12 ausgeübt worden sein.“

## Geltungsbeginn

§§ 6, 7 und 11 gelten in dieser Fassung seit 18. Jänner 2016, §§ 9 und 10 seit 1. März 2009 (RIS). Vor dem jeweiligen Tag gibt
jede Funktion `none`; die früheren Fassungen der §§ 6, 7 und 11 (1. März 2009 bis 17. Jänner 2016) sind nicht verglichen.
Stichtag ist der Tag des Antrags.

## Lesarten

* **§ 6 Abs 4 gegen § 7 Abs 2 lit d.** § 6 Abs 4 verweigert bei verlangtem Diplom nach lit c und bloßem Befähigungsnachweis nach
  lit a; § 7 Abs 2 lit d schreibt für denselben Fall eine Eignungsprüfung vor. Das Modell antwortet `offen`
  (`lit_a_fuer_lit_c_offen`, `lit_a_fuer_lit_c_nie_ja`). Beides steht so schon im authentischen LGBl. Nr. 23/2016; Art. 13
  Abs. 4 der Richtlinie 2005/36/EG (in der Fassung 2013/55/EU) erlaubt die Verweigerung nur bei lit a gegenüber lit e. Siehe die
  Fehlerseite zu § 6 Abs 4.
* **Verlangtes Niveau lit e, Nachweis lit a.** § 6 Abs 4 nennt lit c, nicht lit e; § 7 Abs 2 und 2a nennen diesen Fall nicht.
  Nach dem Wortlaut bleibt die Wahl der antragstellenden Person. Das Oberösterreichische Gesetz (§ 6 Abs 4) verweigert hier.
* **Frühjahr 2020.** Die Sechsmonatsfrist der Behörde läuft über `Berufsanerkennung.verfahrensfrist`, das die Hemmung von
  22. März bis 30. April 2020 (COVID-19-VwBG) mitrechnet. Das Alter einer Bescheinigung und die Höchstdauer des Lehrgangs sind
  keine Verfahrensfristen.
* **Anwendungsbereich (§ 5).** Angenommen ist, dass §§ 6 und 7 auf den Beruf anwendbar sind: Er fällt nicht unter §§ 8, 9 oder
  Titel III Kapitel III der Richtlinie, oder es liegt ein Fall des § 5 lit a oder b vor.
* **Zehn Jahre.** „darf nicht mehr als zehn Jahre vor Einreichung … ausgeübt worden sein“ kann die Beendigung oder die ganze
  Ausübung meinen: `ausuebungInnerhalb` antwortet bei einer Tätigkeit, die früher begann und innerhalb endete, `offen`.
* **Sechs Monate für die Eignungsprüfung.** Es ist eine Pflicht der Behörde; das Ende verschiebt sich wie bei den Fristen in
  `KBQAG.Fristen` (§ 33 Abs 2 AVG).

## Rechtsprechung

Abgefragt am 29. und 31. Dezember 2026 auf der Website des RIS (Gesetzesname und Abkürzung; VwGH, VfGH, OGH, LVwG): keine
Entscheidung, die eine der hier gerechneten Regeln auslegt. Der einzige Treffer mit der Abkürzung (LVwG Kärnten 5. 6. 2015, KLVwG-130/6/2015) betrifft das Wettengesetz und nennt das K-BQAG
nur in einer Verweisung. Nach einzelnen Paragraphen ist nur teilweise gesucht. Deshalb steht
hier kein Rechtssatz; die Lesarten sind Annahmen des Modells, keine Rechtsprechung.

Nicht zu diesem Gesetz: VwGH 17. 11. 2026, Ra 2023/04/0021 (Gleichhaltung nach § 373d GewO 1994) verlangt, im Einzelfall zu prüfen,
ob österreichische Rechtsvorschriften zu den Fächern gehören, die sich wesentlich unterscheiden. Hier ist das die Eingabe
`wesentlich`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 6 Abs 4 (lit c) steht gegen § 7 Abs 2 lit d
(Eignungsprüfung für lit a bei lit c); § 7 Abs 1 gilt „Unbeschadet des § 6“, was für den Vorrang der Verweigerung spricht. Oö. BQAG
§ 6 Abs 4 knüpft die Verweigerung an lit e, wie Art. 13 Abs. 4 der Richtlinie.

## Befunde

* **Niveau lit a für lit c ist offen (`lit_a_fuer_lit_c_offen`).** Kärnten verweigert nach § 6 Abs 4 und verlangt nach § 7 Abs 2
  lit d zugleich eine Eignungsprüfung.
* **Die Wahl zwischen Lehrgang und Prüfung ist der Regelfall (`ohne_ausnahme_wahl`)**, außer in den in § 7 Abs 2 und 2a genannten
  Fällen; bei lit a gegenüber lit d sind beide vorzuschreiben.
* **Zwei Jahre selbständig mit Ausbildung genügen auch, wenn die Tätigkeit lange zurückliegt**
  (`Berufsanerkennung.zehnJahreBeginnUnschaedlich`).

## Nicht modelliert

* § 3 (Qualifikationsniveaus: die Zuordnung eines Nachweises zu lit a bis e ist eine Eingabe), § 4 (Sprachkenntnisse).
* § 5 (Anwendungsbereich): die Fälle lit a und b sind Eingaben.
* § 7 Abs 3 bis 5 (Begriff der wesentlichen Unterschiede, Verhältnismäßigkeit, Inhalt der Begründung): Eingabe `wesentlich`.
* § 9 Abs 2 (Verzeichnisse I und II, Art. 17 und 18 der Richtlinie): nicht gerechnet, die Funktion antwortet `none`.
* § 11 Abs 1 bis 5 (vorzulegende Unterlagen).
* § 4e (Anerkennung von Berufspraktika).

Stellen ohne Modell:

@nicht-modelliert 20000212/p6/abs3: Nachweis des Niveaus durch Bestätigung des Herkunftsstaates: Beweisregel; das Niveau ist die Eingabe `nachweis`.
@nicht-modelliert 20000212/p7/abs3, 20000212/p7/abs4: Begriff der wesentlichen Unterschiede und Verhältnismäßigkeit samt Ausgleich durch Berufspraxis oder lebenslanges Lernen: Wertungen im Einzelfall, Eingaben `wesentlich` und `ausgeglichen`.
@nicht-modelliert 20000212/p7/abs5: Inhalt der Begründung des Bescheides.
@nicht-modelliert 20000212/p9/abs2: Verzeichnisse I und II samt Art. 17 und 18 der Richtlinie: noch nicht gerechnet, `erfahrungAnerkannt` antwortet `none`.
@nicht-modelliert 20000212/p11/abs1, 20000212/p11/abs1a, 20000212/p11/abs2: Vorzulegende Unterlagen und Befugnis der Behörde, Informationen zu verlangen: noch nicht modelliert.
@nicht-modelliert 20000212/p11/abs3, 20000212/p11/abs4, 20000212/p11/abs5: Welche Bescheinigungen und Erklärungen als Nachweis anzuerkennen sind: Beweisregeln, noch nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 9, 10, 11 K-BQAG | `ausgleich`, `lit_a_fuer_lit_c_offen`

namespace AustrianLawLean.KBQAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung der §§ 6, 7 und 11 seit dem 18. Jänner 2016. -/
def inkraftBedingungen : Datum := ⟨2016, 1, 18⟩

/-- Fassung der §§ 9 und 10 seit dem 1. März 2009. -/
def inkraftErfahrung : Datum := ⟨2009, 3, 1⟩

/-- § 6 Abs 1, 2 und 4: ob nach § 6 zu genehmigen ist. Abs 1 (im Herkunftsstaat geregelter Beruf: der dort erforderliche
    Nachweis, von der zuständigen Behörde ausgestellt) und Abs 2 (nicht geregelter Beruf: vorbereitender Nachweis und ein Jahr
    in den letzten zehn Jahren, entfällt bei reglementiertem Ausbildungsgang). Abs 4 verweigert bei verlangtem Diplom nach lit c
    und bloßem Befähigungsnachweis nach lit a; § 7 Abs 2 lit d sieht für denselben Fall eine Eignungsprüfung vor: dann nie
    `ja`, sondern `offen` (bei fehlenden Voraussetzungen nach Abs 1 oder 2 `nein`). Die Ausgleichsmaßnahmen nach § 7 stehen in
    `ausgleich`.

    @key 20000212/p6/abs1, 20000212/p6/abs2, 20000212/p6/abs4 -/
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
    some (if nachweis = .a ∧ verlangt = .c then w.und .offen else w)
  else none

/-- Die Angaben zu Ausgleichsmaßnahmen. `fall5a`: § 5 lit a liegt vor, die Tätigkeit soll selbständig oder als Betriebsleitung
    ausgeübt werden, sie braucht Kenntnis innerstaatlicher Vorschriften und die Ausbildungsvorschriften sehen die Prüfung vor.
    `fall5b`: § 5 lit b. `ausnahme14`: eine Ausnahme nach Art. 14 Abs 2 der Richtlinie ist landesgesetzlich vorgesehen. -/
structure Antrag where
  nachweis : Niveau
  verlangt : Niveau
  wesentlich : Wertung
  ausgeglichen : Wertung
  gemeinsameGrundsaetze : Wertung
  fall5a : Wertung
  fall5b : Wertung
  ausnahme14 : Wertung

/-- § 6 Abs 4, § 7 Abs 1, 2 und 2a, § 8: welche Ausgleichsmaßnahme in Kärnten? Verweigerung und Widerspruch (lit a gegen
    lit c) stehen vor den Maßnahmen; danach nichts ohne Bedarf; sonst beide Maßnahmen (Abs 2a), die Prüfung (Abs 2) oder die
    Wahl der antragstellenden Person.

    Ausbildungen nach gemeinsamen Ausbildungsgrundsätzen brauchen nach § 8 keine Anerkennung und stehen ganz vorne.

    @key 20000212/p7/abs1, 20000212/p7/abs2, 20000212/p7/abs2a -/
def ausgleich (antrag : Datum) (x : Antrag) : Option Massnahme :=
  if Datum.le inkraftBedingungen antrag then
    some (
      if x.gemeinsameGrundsaetze = .ja then .keine
      else if x.nachweis = .a ∧ x.verlangt = .c then .offen
      else match ausgleichsbedarf x.wesentlich x.ausgeglichen x.gemeinsameGrundsaetze with
        | .nein => .keine
        | .offen => .offen
        | .ja =>
          if x.nachweis = .a ∧ x.verlangt = .d then .beidesZwingend
          else
            match (x.fall5a.oder (x.fall5b.oder x.ausnahme14)).oder
                (Wertung.ofBool (decide (x.nachweis = .b ∧ (x.verlangt = .d ∨ x.verlangt = .e)))) with
            | .ja => .pruefungZwingend
            | .nein => .antragstellerWaehlt
            | .offen => .offen)
  else none

/-- § 7 Abs 1: der Anpassungslehrgang dauert höchstens drei Jahre.

    @key 20000212/p7/abs1 -/
def lehrgangDauerGewahrt (antrag : Datum) (monate : Nat) : Option Bool :=
  if Datum.le inkraftBedingungen antrag then some (decide (monate ≤ 36)) else none

/-- § 7 Abs 6: Liegt der Termin der Eignungsprüfung noch innerhalb der sechs Monate nach Erlassung des Bescheides?

    @key 20000212/p7/abs6 -/
def pruefungsterminRechtzeitig (bescheid termin : Datum) : Option Wertung :=
  abFassung inkraftBedingungen bescheid (verfahrensfrist bescheid (bescheid.plusMonate 6) termin)

/-- § 9 Abs 1 und § 10: Anerkennung der Berufserfahrung für die Tätigkeiten des Anhangs IV Verzeichnis III. Ist die Tätigkeit
    nicht in diesem Verzeichnis (`verzeichnisDrei = false`), gibt es keine Antwort: § 9 Abs 2 (Verzeichnisse I und II) ist nicht
    modelliert.

    @key 20000212/p9/abs1, 20000212/p10/abs1, 20000212/p10/abs2, 20000212/p10/abs3 -/
def erfahrungAnerkannt (antrag : Datum) (verzeichnisDrei : Bool) (e : Erfahrung) : Option Wertung :=
  if Datum.le inkraftErfahrung antrag ∧ verzeichnisDrei then some (berufserfahrungGenuegt e) else none

/-- § 11 Abs 6: Bescheinigungen nach Abs 3 bis 5 dürfen bei der Vorlage nicht älter als drei Monate sein.

    @key 20000212/p11/abs6 -/
def bescheinigungAlterGewahrt (ausgestellt vorgelegt : Datum) : Option Bool :=
  if Datum.le inkraftBedingungen vorgelegt then bescheinigungNichtZuAlt ausgestellt vorgelegt else none

/-! ## Sätze -/

/-- Beispieleingabe: wesentliche, nicht ausgeglichene Unterschiede, keine Ausnahme. -/
def musterAntrag (nachweis verlangt : Niveau) : Antrag :=
  ⟨nachweis, verlangt, .ja, .nein, .nein, .nein, .nein, .nein⟩

/-- Verlangt das Landesrecht ein Diplom nach lit c und liegt nur lit a vor, sagt der Wortlaut zweierlei. -/
theorem lit_a_fuer_lit_c_offen (antrag : Datum) (x : Antrag) (h : Datum.le inkraftBedingungen antrag)
    (hg : x.gemeinsameGrundsaetze ≠ .ja) (hn : x.nachweis = .a) (hv : x.verlangt = .c) : ausgleich antrag x = some .offen := by
  simp [ausgleich, h, hg, hn, hv]

/-- Ohne wesentliche Unterschiede gibt es keine Maßnahme (außer im offenen Fall lit a gegen lit c). -/
theorem ohne_unterschied_keine (antrag : Datum) (x : Antrag) (h : Datum.le inkraftBedingungen antrag)
    (hw : x.wesentlich = .nein) (hac : ¬ (x.nachweis = .a ∧ x.verlangt = .c)) : ausgleich antrag x = some .keine := by
  have hb : ausgleichsbedarf x.wesentlich x.ausgeglichen x.gemeinsameGrundsaetze = .nein := by
    rw [hw]
    cases x.ausgeglichen <;> cases x.gemeinsameGrundsaetze <;> rfl
  cases hg : x.gemeinsameGrundsaetze <;> rw [hg] at hb <;> simp [ausgleich, h, hg, hac, hb]

/-- Ohne die Fälle des § 7 Abs 2 und 2a wählt die antragstellende Person zwischen Lehrgang und Prüfung. -/
theorem ohne_ausnahme_wahl (antrag : Datum) (n v : Niveau) (h : Datum.le inkraftBedingungen antrag)
    (hac : ¬ (n = .a ∧ v = .c)) (had : ¬ (n = .a ∧ v = .d)) (hb : ¬ (n = .b ∧ (v = .d ∨ v = .e))) :
    ausgleich antrag (musterAntrag n v) = some .antragstellerWaehlt := by
  cases n <;> cases v <;>
    first
    | exact absurd ⟨rfl, rfl⟩ hac
    | exact absurd ⟨rfl, rfl⟩ had
    | exact absurd ⟨rfl, Or.inl rfl⟩ hb
    | exact absurd ⟨rfl, Or.inr rfl⟩ hb
    | (simp [ausgleich, h, musterAntrag, ausgleichsbedarf]; decide)

/-- Die Fälle am 1. März 2026: beide Maßnahmen bei lit a gegen lit d, Prüfung bei lit b gegen lit e, Wahl bei lit a gegen
    lit e, offen bei lit a gegen lit c, keine bei ausgeglichenen Unterschieden. -/
theorem kbqag_ausgleich_beispiele :
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .d) = some .beidesZwingend ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .b .e) = some .pruefungZwingend ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .e) = some .antragstellerWaehlt ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .c) = some .offen ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .c .d) = some .antragstellerWaehlt ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .c .d with fall5b := .ja } = some .pruefungZwingend ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .c .d with ausnahme14 := .offen } = some .offen ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .b .e with ausgeglichen := .ja } = some .keine ∧
    ausgleich ⟨2016, 1, 17⟩ (musterAntrag .a .d) = none := by decide +kernel

/-- Geregelter Beruf: es zählt der erforderliche Nachweis; nicht geregelter Beruf: Vorbereitung und ein Jahr; bei lit a gegen
    lit c nie `ja` (§ 6 Abs 4 gegen § 7 Abs 2 lit d). -/
theorem kbqag_bedingungen_beispiele :
    bedingungenNach6 ⟨2026, 3, 1⟩ .b .c .ja .ja .nein 0 .nein = some .ja ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .b .nein .nein .ja 12 .nein = some .ja ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .b .nein .ja .ja 11 .nein = some .nein ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .b .offen .ja .nein 0 .nein = some .offen ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .c .ja .ja .nein 0 .nein = some .offen ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .a .c .ja .nein .nein 0 .nein = some .nein ∧
    bedingungenNach6 ⟨2026, 3, 1⟩ .c .c .ja .ja .nein 0 .nein = some .ja ∧
    bedingungenNach6 ⟨2016, 1, 17⟩ .b .c .ja .ja .nein 0 .nein = none := by decide +kernel

/-- **Satz (§ 6 Abs 4, § 7 Abs 2 lit d):** Bei lit a gegen lit c gibt das Modell nie `ja` aus. -/
theorem lit_a_fuer_lit_c_nie_ja (antrag : Datum) (h g v : Wertung) (m : Nat) (r : Wertung) :
    bedingungenNach6 antrag .a .c h g v m r ≠ some .ja := by
  unfold bedingungenNach6
  split
  · simp only [and_self, ↓reduceIte]
    intro heq
    injection heq with heq
    revert heq
    generalize (match h with | .ja => g | .nein => einJahrPraxisGenuegt v m r | .offen => if g = einJahrPraxisGenuegt v m r then g else .offen) = w
    cases w <;> decide
  · simp

/-- Drei Jahre Lehrgang, beide Seiten. -/
theorem lehrgang_grenze :
    lehrgangDauerGewahrt ⟨2026, 3, 1⟩ 36 = some true ∧ lehrgangDauerGewahrt ⟨2026, 3, 1⟩ 37 = some false := by decide +kernel

/-- Bescheid am 15. Jänner 2026: der 15. Juli 2026 liegt noch in den sechs Monaten, der 16. nicht. -/
theorem pruefungstermin_grenze :
    pruefungsterminRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = some .ja ∧
    pruefungsterminRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = some .nein := by decide +kernel

/-- Berufserfahrung: drei Jahre selbständig genügen; die Verzeichnisse I und II beantwortet das Modell nicht. -/
theorem kbqag_erfahrung_beispiele :
    erfahrungAnerkannt ⟨2026, 3, 1⟩ true ⟨⟨36, .ja⟩, ⟨0, .nein⟩, .nein, .ja⟩ = some .ja ∧
    erfahrungAnerkannt ⟨2026, 3, 1⟩ false ⟨⟨36, .ja⟩, ⟨0, .nein⟩, .nein, .ja⟩ = none ∧
    erfahrungAnerkannt ⟨2009, 2, 28⟩ true ⟨⟨36, .ja⟩, ⟨0, .nein⟩, .nein, .ja⟩ = none := by decide +kernel

/-- Bescheinigung: drei Monate genau sind noch in Ordnung. -/
theorem kbqag_bescheinigung_beispiel :
    bescheinigungAlterGewahrt ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some true ∧
    bescheinigungAlterGewahrt ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some false := by decide +kernel

/-- Beispiel zu `lit_a_fuer_lit_c_offen`, `ohne_unterschied_keine` und `ohne_ausnahme_wahl`. -/
example : ausgleich ⟨2026, 3, 1⟩ (musterAntrag .a .c) = some .offen ∧
    ausgleich ⟨2026, 3, 1⟩ { musterAntrag .c .d with wesentlich := .nein } = some .keine ∧
    ausgleich ⟨2026, 3, 1⟩ (musterAntrag .d .e) = some .antragstellerWaehlt :=
  ⟨lit_a_fuer_lit_c_offen _ _ (by decide +kernel) (by decide) rfl rfl,
    ohne_unterschied_keine _ _ (by decide +kernel) rfl (by decide),
    ohne_ausnahme_wahl _ _ _ (by decide +kernel) (by decide) (by decide) (by decide)⟩

/-- Schon am ersten Tag der Fassung gilt § 6. -/
example : bedingungenNach6 inkraftBedingungen .c .c .ja .ja .nein 0 .nein = some .ja := by decide +kernel

end AustrianLawLean.KBQAG
