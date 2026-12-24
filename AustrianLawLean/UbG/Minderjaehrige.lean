import AustrianLawLean.UbG.Aufnahme
import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Verfahren
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Unterbringung Minderjähriger: Anhörung, Verfahrensfähigkeit, Zeugnis und Sachverständige (§§ 40 bis 40c UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 40 (`NOR40245893`), § 40a (`NOR40245894`), § 40b (`NOR40245895`), § 40c (`NOR40245896`).

Zitate:
* **§ 40 UbG:** „Soweit im Folgenden nicht anderes bestimmt ist, sind auf die Unterbringung Minderjähriger die bisherigen Abschnitte anzuwenden“
* **§ 40a UbG:** Abs 1: „Im Rahmen der Abklärung des Arztes (§ 8 Abs. 1), ob ein Minderjähriger in anderer Weise ausreichend medizinisch behandelt oder betreut werden kann (§ 8 Abs. 3), kann, soweit dies zweckmäßig und verhältnismäßig ist, auch der Kinder- und Jugendhilfeträger angehört werden.“ Abs 2: „Der Abteilungsleiter hat im Zuge der Abklärung der Unterbringungsvoraussetzungen den Minderjährigen einschließlich seiner Familie mit seinen Problemen und seinem Lebensraum kennenzulernen; soweit zweckmäßig und verhältnismäßig hat er hierbei den Kinder- und Jugendhilfeträger anzuhören.“
* **§ 40b UbG:** Abs 1: „Mündige Minderjährige können in Verfahren über die Zulässigkeit der Unterbringung, der Beschränkung der Bewegungsfreiheit, der Einschränkung der Kontakte zur Außenwelt, der Beschränkung eines sonstigen Rechts oder der medizinischen Behandlung selbständig vor Gericht handeln.“ Abs 2: „Die Befugnis des Vertreters des Minderjährigen, auch in dessen Namen Verfahrenshandlungen zu setzen, bleibt unberührt. Stimmen Anträge, die der Minderjährige und der Vertreter gestellt haben, nicht überein, so sind bei der Entscheidung alle Anträge inhaltlich zu berücksichtigen.“
* **§ 40c UbG:** Abs 1: „Verlangt dies der Minderjährige oder sein Vertreter, so hat ein Facharzt für Kinder- und Jugendpsychiatrie den aufgenommenen Minderjährigen zu untersuchen und ein zweites ärztliches Zeugnis über das Vorliegen der Voraussetzungen der Unterbringung zu erstellen.“ Abs 2: „Das Gericht kann zur Abklärung der Behandlungs- und Betreuungsmöglichkeiten des Minderjährigen außerhalb der psychiatrischen Abteilung den Träger der Kinder- und Jugendhilfe anhören.“ Abs 3: „§ 19 Abs. 3 gilt mit der Maßgabe, dass das Gericht der Anhörung des Minderjährigen tunlichst einen Facharzt für Kinder- und Jugendpsychiatrie beizuziehen hat.“ Abs 4: „Auf Verlangen des Minderjährigen, dessen Vertreters oder des Abteilungsleiters hat das Gericht als zweiten Sachverständigen im Sinn des § 22 Abs. 1 tunlichst einen Facharzt für Kinder- und Jugendpsychiatrie zu bestellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 40: grundsätzlich gelten die Bestimmungen für Erwachsene, die §§ 40a, 40c, 40f und 40g ergänzen, die §§ 40b, 40d und 40e sind spezielle
Bestimmungen. Zu § 40c: auch die Voraussetzungen des § 10 Abs 3 (Untersuchung nur, solange keine Anhörung oder Aufhebung erfolgt ist).

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm und im Volltext „§ 40b UbG“ (0 Treffer); VwGH, VfGH, LVwG nach den Normen §§ 40a, 40b ohne Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zweites Zeugnis nach Anhörung.** § 40c Abs 1 nennt die Schranke des § 10 Abs 3 nicht; sie gilt über § 40 und nach den ErläutRV.
* **Unmündige Minderjährige.** § 40b Abs 1 spricht nur mündige an; über unmündige sagt er nichts (`.offen`).

## Befunde

* **Verlangt das Kind oder die Vertretung das zweite Zeugnis, muss es ein Facharzt für Kinder- und Jugendpsychiatrie erstellen** (`ubgMinderjaehrige_zweites_zeugnis`); verlangen können Patient und Vertretung es schon nach § 10 Abs 3, neu ist nur die Fachrichtung.
* **Beim zweiten Sachverständigen zählt bei Minderjährigen auch das Verlangen des Abteilungsleiters** (`ubgMinderjaehrige_abteilungsleiter_zaehlt`), bei Volljährigen nicht (§ 22 Abs 1).

**Annahmen:**

* § 40c steht unter der Überschrift „Unterbringung ohne Verlangen“: Für eine Unterbringung auf Verlangen gibt `zweitesZeugnisFacharzt` keine Antwort.
* „Mündig“ heißt 14 bis unter 18 Jahre (§ 21 Abs 2 ABGB); `alter` in vollendeten Jahren.
* §§ 40, 40a, 40c knüpfen an den Beginn der Unterbringung an (§ 42 Abs 5 Z 2), § 40b an das Anhängigwerden des Verfahrens (Z 3).

## Nicht modelliert

* § 40b Abs 2 Satz 2: Die Pflicht, alle Anträge inhaltlich zu berücksichtigen (auch wenn sie nicht übereinstimmen), hat kein weiteres Merkmal; eine Funktion würde nur die Eingaben weiterreichen.
* § 40 als Verweisung: Die Antworten für Minderjährige werden in den §§ 40a bis 40g und über die Funktionen der älteren Module gerechnet.
* Die Anhörung des Kinder- und Jugendhilfeträgers durch das Gericht (§ 40c Abs 2, Ermessen) und die Beiziehung eines Facharztes bei der Anhörung (§ 40c Abs 3, tunlichst).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40a bis 40c UbG (Anhörung der Jugendhilfe, Verfahrensfähigkeit, zweites Zeugnis, Sachverständige) | `ubgMinderjaehrige_anhoerung`, `ubgMinderjaehrige_selbstaendig`, `ubgMinderjaehrige_zweites_zeugnis`, `ubgMinderjaehrige_abteilungsleiter_zaehlt`

namespace AustrianLawLean.UbG.Minderjaehrige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.Geschaeftsfaehigkeit (minderjaehrig unmuendig)
open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Voraussetzungen (Aufnahmeart)

/-- § 40a Abs 1: Kann der Arzt den Kinder- und Jugendhilfeträger anhören? `.ja`: er kann; `.nein`: die Bestimmung erlaubt es nicht.

    @key 10002936/p40a/abs1 -/
def arztAnhoerung (l : Lage) (zweckmaessig verhaeltnismaessig : Wertung) : Zeitlich Wertung :=
  anwenden .ereignis l (Wertung.und zweckmaessig verhaeltnismaessig)

/-- Die Pflichten des Abteilungsleiters nach § 40a Abs 2. -/
structure Abklaerung where
  /-- Er hat den Minderjährigen samt Familie, Problemen und Lebensraum kennenzulernen. -/
  kennenlernen : Bool
  /-- Er hat den Kinder- und Jugendhilfeträger anzuhören. -/
  jugendhilfeAnhoeren : Wertung
  deriving DecidableEq, Repr

/-- § 40a Abs 2: Das Kennenlernen ist Pflicht ohne Vorbehalt, die Anhörung soweit zweckmäßig und verhältnismäßig.

    @key 10002936/p40a/abs2 -/
def abklaerungPflichten (l : Lage) (zweckmaessig verhaeltnismaessig : Wertung) : Zeitlich Abklaerung :=
  anwenden .ereignis l ⟨true, Wertung.und zweckmaessig verhaeltnismaessig⟩

/-- § 40b Abs 1: Kann der Minderjährige selbständig vor Gericht handeln? `none`: die Person ist volljährig, die Bestimmung gilt nicht.

    @key 10002936/p40b/abs1 -/
def handeltSelbstaendig (l : Lage) (alter : Nat) : Zeitlich (Option Wertung) :=
  anwenden .verfahren l (if minderjaehrig alter = false then none else if unmuendig alter = true then some .offen else some .ja)

/-- § 40c Abs 1: Ist ein Facharzt für Kinder- und Jugendpsychiatrie zur Untersuchung und zum zweiten Zeugnis heranzuziehen? Nach erfolgter Anhörung oder Aufhebung nicht mehr
    (§ 10 Abs 3 über § 40). `none`: Unterbringung auf Verlangen, die Bestimmung (Abschnitt „Unterbringung ohne Verlangen“) gilt nicht.

    @key 10002936/p40c/abs1 -/
def zweitesZeugnisFacharzt (l : Lage) (art : Aufnahmeart) (verlangtMinderjaehriger verlangtVertreter anhoerungSchonErfolgt schonAufgehoben : Bool) : Zeitlich (Option Bool) :=
  anwenden .ereignis l (match art with
    | .aufVerlangen => none
    | .ohneVerlangen => some ((verlangtMinderjaehriger || verlangtVertreter) && !(anhoerungSchonErfolgt || schonAufgehoben)))

/-- § 40c Abs 4 iVm § 22 Abs 1: Mindestzahl der Sachverständigen bei einem Minderjährigen; auf Verlangen des Minderjährigen, des Vertreters oder des Abteilungsleiters zwei.
    Für Volljährige: `UbG.Verfahren.mindestzahlSachverstaendige`.

    @key 10002936/p40c/abs4 -/
def mindestzahlSachverstaendigeMj (l : Lage) (verlangtMinderjaehriger verlangtVertreter verlangtAbteilungsleiter : Bool) : Zeitlich Nat :=
  anwenden .ereignis l (if verlangtMinderjaehriger = true ∨ verlangtVertreter = true ∨ verlangtAbteilungsleiter = true then 2 else 1)

/-! ## Sätze und Beispiele -/

/-- § 40a: Arzt nach Zweck und Verhältnis; Abteilungsleiter muss immer kennenlernen. -/
theorem ubgMinderjaehrige_anhoerung :
    arztAnhoerung Geltung.neu .ja .ja = .geprueft .ja ∧ arztAnhoerung Geltung.neu .ja .nein = .geprueft .nein ∧
    arztAnhoerung Geltung.neu .offen .ja = .geprueft .offen ∧
    abklaerungPflichten Geltung.neu .nein .nein = .geprueft ⟨true, .nein⟩ ∧ abklaerungPflichten Geltung.neu .ja .ja = .geprueft ⟨true, .ja⟩ ∧
    abklaerungPflichten Geltung.neu .ja .nein = .geprueft ⟨true, .nein⟩ ∧
    arztAnhoerung ⟨some ⟨2023, 6, 30⟩, none⟩ .ja .ja = .nichtNeueFassung := by
  decide

/-- § 40b Abs 1: mündig ab 14, unmündig offen, volljährig nicht erfasst. -/
theorem ubgMinderjaehrige_selbstaendig :
    handeltSelbstaendig Geltung.neu 14 = .geprueft (some .ja) ∧ handeltSelbstaendig Geltung.neu 17 = .geprueft (some .ja) ∧
    handeltSelbstaendig Geltung.neu 13 = .geprueft (some .offen) ∧ handeltSelbstaendig Geltung.neu 18 = .geprueft none ∧
    handeltSelbstaendig ⟨none, some ⟨2023, 6, 30⟩⟩ 15 = .nichtNeueFassung := by
  decide

/-- § 40c Abs 1: Verlangen eines der beiden; nach Anhörung oder Aufhebung nicht mehr. -/
theorem ubgMinderjaehrige_zweites_zeugnis :
    zweitesZeugnisFacharzt Geltung.neu .ohneVerlangen true false false false = .geprueft (some true) ∧
    zweitesZeugnisFacharzt Geltung.neu .ohneVerlangen false true false false = .geprueft (some true) ∧
    zweitesZeugnisFacharzt Geltung.neu .ohneVerlangen false false false false = .geprueft (some false) ∧
    zweitesZeugnisFacharzt Geltung.neu .ohneVerlangen true true true false = .geprueft (some false) ∧
    zweitesZeugnisFacharzt Geltung.neu .ohneVerlangen true true false true = .geprueft (some false) ∧
    zweitesZeugnisFacharzt Geltung.neu .aufVerlangen true true false false = .geprueft none := by
  decide

/-- § 40c Abs 4: Das Verlangen des Abteilungsleiters zählt bei Minderjährigen; bei Volljährigen rechnet `Verfahren` die Zahl ohne ihn. -/
theorem ubgMinderjaehrige_abteilungsleiter_zaehlt :
    mindestzahlSachverstaendigeMj Geltung.neu false false true = .geprueft 2 ∧ mindestzahlSachverstaendigeMj Geltung.neu true false false = .geprueft 2 ∧
    mindestzahlSachverstaendigeMj Geltung.neu false true false = .geprueft 2 ∧ mindestzahlSachverstaendigeMj Geltung.neu false false false = .geprueft 1 ∧
    UbG.Verfahren.mindestzahlSachverstaendige Geltung.neu true false false = .geprueft 1 := by
  decide

/- @nicht-modelliert 10002936/p40/t1: Verweisung auf die übrigen Abschnitte; die Funktionen für Minderjährige rechnen die Abweichungen
   @nicht-modelliert 10002936/p40b/abs2/satz1: Befugnis des Vertreters bleibt unberührt, ohne weiteres Merkmal
   @nicht-modelliert 10002936/p40b/abs2/satz2: Pflicht zur inhaltlichen Berücksichtigung aller Anträge ohne Merkmal; eine Funktion würde nur die Eingaben weiterreichen
   @nicht-modelliert 10002936/p40c/abs2: Ermessen des Gerichts zur Anhörung der Jugendhilfe
   @nicht-modelliert 10002936/p40c/abs3: Beiziehung tunlichst, ohne weiteres Merkmal -/

end AustrianLawLean.UbG.Minderjaehrige
