import AustrianLawLean.BierStG.SchaumweinWein

/-!
# Schaumweinsteuergesetz 1995: Außerkrafttreten mit 31. Dezember 2021 und Weitergeltung für Altfälle (§ 48k SchaumwStG 1995)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Schaumweinsteuergesetz 1995 (SchaumwStG 1995, BGBl. Nr. 702/1994, zuletzt geändert
durch BGBl. I Nr. 227/2021): Gesetzesnummer 10004875 (Gesamtnorm `NOR11004928`), § 3 (`NOR40223545`), § 41 (`NOR40223548`), § 42 (`NOR40217748`), § 45
(`NOR40217751`), § 2 (`NOR40178718`) und § 48k (`NOR40240464`). Das Biersteuergesetz 2022 (`NOR40240606`, § 53 Abs 7 und 8) und BGBl. I Nr. 227/2021
(Artikel 6 Biersteuergesetz, Artikel 7 Schaumweinsteuergesetz) bestätigen die Überleitung.

Hintergrund (Issue Nr. 120): Das RIS führt das SchaumwStG 1995 in der Gesetzesliste ohne Außerkrafttretensdatum, und zugleich stehen dieselben Regeln im
BierStG 2022 (Teil 2 und Teil 3). Welche Fassung gilt? Die Antwort steht in § 48k.

## Zitate

* **§ 48k Abs 1 SchaumwStG 1995:** „Das Schaumweinsteuergesetz 1995, BGBl. Nr. 702/1994, zuletzt geändert durch BGBl. I Nr. 48/2020, tritt mit Ablauf
  des 31. Dezember 2021 außer Kraft. Es ist jedoch weiterhin anzuwenden auf 1. Zwischenerzeugnisse, für die die Steuerschuld vor diesem Zeitpunkt
  entstanden ist oder für die in den Fällen der Einfuhr der Zeitpunkt, der für die Anwendung der zolltarifarischen Bestimmungen maßgebend ist, vor diesem
  Zeitpunkt gelegen ist; 2. Schaumwein oder Wein, die vor diesem Zeitpunkt hergestellt, versandt oder bezogen, eingeführt oder ausgeführt wurden.“
* **§ 48k Abs 2 SchaumwStG 1995:** „Beförderungen von Schaumwein, Zwischenerzeugnissen oder Wein, die vor diesem Zeitpunkt eröffnet werden, sind nach den
  Bestimmungen des Schaumweinsteuergesetzes 1995 in der Fassung des Bundesgesetzes BGBl. I Nr. 48/2020 durchzuführen und zu erledigen.“
* **§ 3 SchaumwStG 1995:** „Die Schaumweinsteuer beträgt 0 Euro je Hektoliter Schaumwein.“
* **§ 41 SchaumwStG 1995:** „Die Zwischenerzeugnissteuer beträgt 80 Euro je Hektoliter.“
* **§ 53 Abs 7 BierStG 2022:** „Die Bestimmungen dieses Bundesgesetzes in der Fassung BGBl. I Nr. 227/2021 sind auf Zwischenerzeugnisse anzuwenden, für die die
  Steuerschuld nach dem 31. Dezember 2021 entsteht.“
* **§ 53 Abs 8 BierStG 2022:** „Die Bestimmungen dieses Bundesgesetzes in der Fassung BGBl. I Nr. 227/2021 sind auf Schaumwein und Wein anzuwenden, die nach dem
  31. Dezember 2021 hergestellt, versandt oder bezogen, eingeführt oder ausgeführt werden.“ und „Bis zum Ablauf des 12. Februars 2023 finden auf Wein die
  Bestimmungen von § 45 des Schaumweinsteuergesetzes 1995 in der Fassung BGBl. I Nr. 48/2020 weiter Anwendung. Dies gilt auch für Schaumwein nach § 47 Abs. 2
  dieses Bundesgesetzes in der Fassung BGBl. I Nr. 227/2021.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "SchaumwStG" --gericht Vwgh`, `"Schaumweinsteuergesetz"`, `"SchaumwStG §48k"` und `"Schaumweinsteuergesetz 1995"`.
**Keine Rechtsprechung gefunden.** Auch BGBl. I Nr. 227/2021 (Artikel 7) wurde im Wortlaut gelesen.

## Befunde

* **Das SchaumwStG 1995 ist mit Ablauf des 31. Dezember 2021 außer Kraft getreten (`altes_gesetz_bis_2021`):** Für Neufälle gilt seit 1. Jänner 2022 das
  BierStG 2022. Das SchaumwStG 1995 gilt nur noch für Zwischenerzeugnisse, deren Steuerschuld bis 31. Dezember 2021 entstanden ist, und für Schaumwein und Wein,
  die bis zu diesem Tag hergestellt, versandt, bezogen, eingeführt oder ausgeführt wurden.
* **Die Steuersätze blieben gleich (`saetze_gleich`):** 0 Euro für Schaumwein, 80 Euro je hl für Zwischenerzeugnisse und 0 Euro für Wein in beiden Gesetzen; die
  Überleitung ändert für keine Menge den Steuerbetrag (`betrag_unabhaengig_von_fassung`).
* **Für Wein und Schaumwein gilt bis 12. Februar 2023 eine Sonderregel (`verbringen_wein_uebergang`):** Auf die Verbringung außerhalb des Steueraussetzungsverfahrens
  gilt bis zu diesem Tag noch § 45 SchaumwStG 1995.
* **Das RIS führt das Gesetz weiter ohne Außerkrafttretensdatum:** Die Auskunft steht in § 48k (`NOR40240464`) und in BGBl. I Nr. 227/2021, nicht in der
  Gesetzesliste; wer nur dort nachsieht, hält das SchaumwStG 1995 für geltend (Issue Nr. 120).

## Annahmen

**Annahme 1 (Datum):** Zeitpunkte sind Datumsangaben `JJJJMMTT`; „vor diesem Zeitpunkt“ ist als bis einschließlich 31. Dezember 2021 gelesen („mit Ablauf“); das
stimmt mit § 53 Abs 7 BierStG 2022 („nach dem 31. Dezember 2021“) überein.

## Nicht modelliert

* Die Bewilligungen (§ 53 Abs 9: bis 12. Februar 2023 als Bewilligungen nach dem BierStG), die Beförderungen im Einzelnen (§ 48k Abs 2, § 53 Abs 3) und der Inhalt
  des SchaumwStG 1995 außer den Sätzen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchaumwStG.Aufhebung

open AustrianLawLean.BierStG.SchaumweinWein

/-- Das anzuwendende Gesetz. -/
inductive Gesetz where
  | schaumwStG1995
  | bierStG2022
  deriving DecidableEq, Repr

/-- Der letzte Tag des SchaumwStG 1995 (§ 48k Abs 1: „mit Ablauf des 31. Dezember 2021“). -/
def letzterTag : Nat := 20211231

/-- § 48k Abs 1 Z 1 und Z 2: Für den Vorgang (Entstehung der Steuerschuld, Herstellung, Versand, Bezug, Einfuhr oder Ausfuhr, Beförderungseröffnung) zum Datum
    `datum` gilt das SchaumwStG 1995 bis einschließlich 31. Dezember 2021, danach das BierStG 2022. -/
def gesetz (datum : Nat) : Gesetz := if datum ≤ letzterTag then .schaumwStG1995 else .bierStG2022

/-- Der Steuersatz je Hektoliter in Cent nach dem SchaumwStG 1995: § 3 (Schaumwein 0 Euro), § 41 (Zwischenerzeugnis 80 Euro); Wein ist im alten Gesetz
    nicht besteuert (0). -/
def altSatzCentJeHl (k : Klasse) : Nat :=
  match k with
  | .schaumwein => 0
  | .wein => 0
  | .zwischenerzeugnis => 8000
  | .keine => 0

/-- Die Steuer nach dem anzuwendenden Gesetz in Tausendstel Cent für `ml` Milliliter bei einem Vorgang zum Datum `datum`. -/
def steuerMilliCentNach (datum : Nat) (k : Klasse) (ml : Nat) : Nat :=
  match gesetz datum with
  | .schaumwStG1995 => ml * altSatzCentJeHl k / 100
  | .bierStG2022 => steuerMilliCent k ml

/-- § 53 Abs 8 zweiter Satz BierStG 2022: Welche Regel gilt für die Verbringung von Wein (und Schaumwein) außerhalb des Steueraussetzungsverfahrens? -/
inductive VerbringenRegel where
  | altParagraph45
  | neuParagraphen25Bis30a
  deriving DecidableEq, Repr

/-- Bis zum Ablauf des 12. Februar 2023 gilt für Wein (und Schaumwein nach § 47 Abs 2) § 45 SchaumwStG 1995 in der Fassung BGBl. I Nr. 48/2020 weiter. -/
def verbringenWein (datum : Nat) : VerbringenRegel :=
  if datum ≤ 20230212 then .altParagraph45 else .neuParagraphen25Bis30a

/-! ## Sätze und Beispiele -/

/-- Das SchaumwStG 1995 gilt bis einschließlich 31. Dezember 2021, vom 1. Jänner 2022 an das BierStG 2022; heute (7. Dezember 2026) gilt es nicht mehr für
    Neufälle. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem altes_gesetz_bis_2021 :
    gesetz 20211231 = .schaumwStG1995 ∧ gesetz 20220101 = .bierStG2022 ∧ gesetz 20261207 = .bierStG2022 ∧ gesetz 20190101 = .schaumwStG1995 := by
  decide

/-- Der Satz ist in beiden Gesetzen für jede Steuerklasse gleich: Schaumwein 0, Wein 0, Zwischenerzeugnis 8000 Cent je hl. -/
theorem saetze_gleich (k : Klasse) : altSatzCentJeHl k = satzCentJeHl k := by
  cases k <;> rfl

/-- Der Steuerbetrag hängt nicht davon ab, ob das alte oder das neue Gesetz angewandt wird: die Überleitung zum 1. Jänner 2022 ändert für keine Menge und
    keinen Zeitpunkt den Betrag. -/
theorem betrag_unabhaengig_von_fassung (d1 d2 : Nat) (k : Klasse) (ml : Nat) :
    steuerMilliCentNach d1 k ml = steuerMilliCentNach d2 k ml := by
  unfold steuerMilliCentNach steuerMilliCent
  cases h1 : gesetz d1 <;> cases h2 : gesetz d2 <;> simp [saetze_gleich]

/-- Für Wein und Schaumwein gilt der alte § 45 bis 12. Februar 2023, ab 13. Februar 2023 das neue Verfahren. (Definitionssatz, ausgewiesen: wertet die
    Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verbringen_wein_uebergang :
    verbringenWein 20230212 = .altParagraph45 ∧ verbringenWein 20230213 = .neuParagraphen25Bis30a ∧ verbringenWein 20220101 = .altParagraph45 := by
  decide

/-- Für den Dessertwein im Alltag: 0,75 l Zwischenerzeugnis kosten 60 Cent Steuer, gleichgültig ob der Vorgang im Dezember 2021 (altes Gesetz) oder im Dezember
    2026 (neues Gesetz) stattfand. -/
example : inCent (steuerMilliCentNach 20211215 .zwischenerzeugnis 750) = 60 ∧ inCent (steuerMilliCentNach 20261207 .zwischenerzeugnis 750) = 60 := by
  decide

end AustrianLawLean.SchaumwStG.Aufhebung
