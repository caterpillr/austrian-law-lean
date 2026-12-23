import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Volksbegehrensgesetz: Bevollmächtigte, Gültigkeit der Erklärungen und Vorlage des Antrags (§§ 3, 4, 6, 9, 10, 11, 12 WVBegG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 23. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Gesetz über die Durchführung von Volksbegehren (Wiener Volksbegehrensgesetz – WVBegG), LGBl. Nr. 07/1980, zuletzt geändert durch
LGBl. Nr. 20/2016 (Gesetzesnummer `20000328`). Dokumentnummern: § 3 `LWI40006265`, § 4 `LWI40006266`, § 6 `LWI40006268`, § 7 `LWI40011077`,
§ 9 `LWI40006271`, § 10 `LWI40006272`, § 11 `LWI40011079`, § 12 `LWI40011080`. Die Stadtverfassung § 131b Abs 1 (`LWI40005779`) setzt die
Grundlage.

Zitate:
* **§ 3 lit c WVBegG:** „die Bezeichnung von mindestens drei, höchstens jedoch sechs Bevollmächtigten (Familien- oder Nachname und Vorname,
  Beruf, Anschrift und eigenhändige Unterschrift), die in dieser Reihenfolge jeweils als ermächtigt anzusehen sind, die Gesamtheit der
  Antragsteller zu vertreten“
* **§ 4 Abs 1 WVBegG:** „Bevollmächtigte können nur Personen sein, die dem Antrag mit einer eigenen Volksbegehrenserklärung beigetreten sind.“
* **§ 6 Abs 1 WVBegG:** „Die Mindestanzahl der für die gültige Einbringung des Antrages erforderlichen Volksbegehrenserklärungen ist im § 131 b
  Abs. 1 der Wiener Stadtverfassung bestimmt und wird durch Verordnung der Landesregierung jeweils nach Abschluß des Wahlverfahrens festgestellt.
  Dezimalreste sind unbeachtlich.“
* **§ 131b Abs 1 WStV (Satz 2):** „Die Mindestanzahl beträgt 5 v. H. der bei der letzten Wahl zum Landtag wahlberechtigt gewesenen Personen.“
* **§ 6 Abs 4 WVBegG:** „Volksbegehrenserklärungen werden unwirksam und nicht mehr angerechnet, wenn die Bestätigung des Magistrates über die
  Eintragung der betreffenden Person in der Wählerevidenz (§ 7) länger als ein Jahr, gerechnet vom Tag der Einbringung des Antrages beim
  Magistrat, zurückliegt.“
* **§ 9 WVBegG:** „Nach Einbringung des Antrages dürfen weitere Volksbegehrenserklärungen nicht mehr beigebracht werden.“
* **§ 10 Abs 1 WVBegG:** „Liegt ein von der erforderlichen Mindestanzahl der zum Landtag wahlberechtigten Personen gestellter Antrag auf
  Erlassung eines Landesgesetzes vor (§ 131 b WStV), hat der Magistrat gemäß § 2 erster Satz vorzugehen.“
* **§ 11 Abs 1 Satz 1 WVBegG:** „Wurde der Antrag im Sinne der Vorschriften dieses Gesetzes über die Gültigkeit und Wirksamkeit der
  Volksbegehrenserklärungen nicht von der erforderlichen Mindestanzahl der zum Landtag wahlberechtigten Personen gestellt, so hat der
  Magistrat denselben als zur weiteren Behandlung ungeeignet mit schriftlichem Bescheid an den Bevollmächtigten abzuweisen.“
* **§ 12 Abs 1 WVBegG:** „Die Jahresfrist (§ 6 Abs. 4) ist in sinngemäßer Anwendung des § 32 Abs. 2 AVG 1991, BGBl. Nr. 51, in der Fassung
  BGBl. I Nr. 161/2013, zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 1 bis 6, 9 und 10 gelten in der jetzigen Fassung seit dem 1. Januar 2014 (RIS: „ab 2014-01-01“), §§ 7, 8, 11 und 12 seit dem
20. April 2016 (RIS: „ab 2016-04-20“, LGBl. Nr. 20/2016). Die Jahresfrist des § 6 Abs 4 wird erst mit § 12 Abs 1 (Verweis auf § 32 Abs 2 AVG,
seit 2016) berechnet. Das Modell gibt deshalb für Erklärungen und Abweisungen, deren Antrag vor dem 20. April 2016 eingebracht wurde,
`none` aus (`erklaerungZaehltAm`, `pruefeMindestanzahlAm`). Die Fassungen vor 2014 sind nicht geprüft.

## Rechtsprechung

Nicht abgefragt in diesem Modul. Die Bestimmungen sind hier aus dem Gesetzeswortlaut modelliert; die Jahresfrist folgt dem AVG nach der Verweisung in § 12 Abs 1.

## Befunde

* **Die Erklärung verliert nach einem Jahr ihre Wirkung, am Jahrestag noch nicht (`erklaerungZaehlt`, `jahresfrist_grenze`).** Eine Bestätigung vom
  1. März 2025 zählt für einen Antrag am 1. März 2026 noch, am 2. März 2026 nicht mehr (Lesart: Annahme 1).
* **Die Jahresfrist ist im Schaltjahr genau gefasst (`jahresfrist_schaltjahr`).** Eine am 29. Februar 2024 bestätigte Erklärung zählt für einen
  Antrag am 28. Februar 2025, nicht am 1. März 2025; die Klemmregel des AVG (§ 32 Abs 2 AVG über § 12 Abs 1) gibt den letzten Tag des Monats.
* **Die Mindestanzahl ist eine Verordnungszahl, nicht die Rechnung des Modells (`pruefeMindestanzahl`).** § 6 Abs 1 gibt die Zahl durch Verordnung,
  die Stadtverfassung gibt 5 v. H. vor. Das Modell nimmt die Verordnungszahl als Eingabe und rechnet nur zur Veranschaulichung nach (`mindestanzahlLesart`).
* **Bevollmächtigte: drei bis sechs, und jeder mit eigener Erklärung (`bevollmaechtigteZulaessig`).** Das Modell prüft die Anzahl; ob jeder Bevollmächtigte
  eine eigene Erklärung abgegeben hat, ist eine Eingabe (§ 4 Abs 1), kein Befund des Modells.

**Annahmen (Lesarten):**
(1) „länger als ein Jahr, gerechnet vom Tag der Einbringung des Antrages beim Magistrat, zurückliegt“ wird mit `Datum.plusJahre` gerechnet: eine Bestätigung zählt, wenn
der Einbringungstag nicht nach dem Tag liegt, der ein Jahr nach ihr ist. Der Tag der Bestätigung zählt nicht mit, der Jahrestag selbst zählt noch.
(2) Die Jahresfrist folgt der Klemmregel des § 32 Abs 2 AVG (über § 12 Abs 1 WVBegG), die das Modell in `Datum.plusJahre` abbildet.
(3) „Dezimalreste sind unbeachtlich“ wird als Abrunden gelesen (`mindestanzahlLesart`: 5 v. H. von 1 999 sind 99,95 und ergeben 99).

## Nicht modelliert

* Die Prüfung der Form und der Gleichförmigkeit der Erklärungen (§ 6 Abs 2, § 8 Abs 1 lit a und Abs 4) und der Verweigerung der Bestätigung (§ 8).
* Der Verbesserungsweg und die Berichterstattung des Magistrats (§ 10 Abs 2 und 3; Kompetenzverstoß, Gleichförmigkeit der Texte).
* Die Verfahrenseinstellung, wenn kein Bevollmächtigter mehr da ist (§ 4 Abs 2), und die Frist für die Sammlung (§ 9 ist als Verbot modelliert, nicht als Fristrechnung).
* Die Wirkung der Abweisung für einen erneuten Antrag und die Beschwerde an das Verwaltungsgericht Wien (§ 11 Abs 2, § 8 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrVbegG.Volksbegehren

open AustrianLawLean.Grundlagen

/-- § 131b Abs 1 WStV: Prozentsatz der letzten Landtagswahl-Wahlberechtigten, den die Mindestanzahl erreichen muss. -/
def mindestProzent : Nat := 5

/-- § 6 Abs 1 (Lesart): die Mindestanzahl aus 5 v. H., Dezimalreste abgerundet. Die amtliche Zahl kommt aus der Verordnung. -/
def mindestanzahlLesart (wahlberechtigte : Nat) : Nat :=
  wahlberechtigte * mindestProzent / 100

/-- § 3 lit c: mindestens drei und höchstens sechs Bevollmächtigte. -/
def bevollmaechtigteZulaessig (anzahl : Nat) : Bool :=
  decide (3 ≤ anzahl ∧ anzahl ≤ 6)

/-- § 6 Abs 4 (Lesart, Jahresfrist nach § 12 Abs 1 mit § 32 Abs 2 AVG): die Erklärung zählt, wenn sie vor der Einbringung bestätigt wurde und
    die Einbringung nicht nach dem Jahrestag der Bestätigung liegt. -/
def erklaerungZaehlt (bestaetigt einbringung : Datum) : Bool :=
  Datum.le bestaetigt einbringung && Datum.le einbringung (Datum.plusJahre bestaetigt 1)

/-- Ergebnis der Prüfung nach § 10 Abs 1 und § 11 Abs 1. -/
inductive Ausgang where
  /-- § 10 Abs 1: der Antrag ist ausreichend unterstützt und wird dem zuständigen Mitglied der Landesregierung vorgelegt. -/
  | vorlage
  /-- § 11 Abs 1: der Antrag wird als zur weiteren Behandlung ungeeignet abgewiesen. -/
  | abweisung
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und § 11 Abs 1: Die Mindestanzahl gültiger Erklärungen entscheidet über Vorlage oder Abweisung. Die Mindestanzahl ist eine Eingabe
    (Verordnung nach § 6 Abs 1). -/
def pruefeMindestanzahl (gueltig mindest : Nat) : Ausgang :=
  if mindest ≤ gueltig then .vorlage else .abweisung

/-- Geltungsbeginn der Verfahrensbestimmungen (§§ 7, 8, 11, 12) in der jetzigen Fassung (RIS „ab 2016-04-20“). -/
def geltungsbeginnVerfahren : Datum := ⟨2016, 4, 20⟩

/-- § 6 Abs 4 und § 12 Abs 1 am Stichtag der Einbringung: `none` vor dem 20. April 2016. -/
def erklaerungZaehltAm (stichtag bestaetigt einbringung : Datum) : Option Bool :=
  if Datum.le geltungsbeginnVerfahren stichtag then some (erklaerungZaehlt bestaetigt einbringung) else none

/-- § 10 Abs 1 und § 11 Abs 1 am Stichtag der Einbringung: `none` vor dem 20. April 2016. -/
def pruefeMindestanzahlAm (stichtag : Datum) (gueltig mindest : Nat) : Option Ausgang :=
  if Datum.le geltungsbeginnVerfahren stichtag then some (pruefeMindestanzahl gueltig mindest) else none

/-! ## Sätze -/

/-- Geltungsbeginn (Grenze): eine Einbringung am 19. April 2016 fällt noch unter die frühere Fassung (`none`), am 20. April 2016 nicht mehr. -/
theorem geltung_grenze :
    erklaerungZaehltAm ⟨2016, 4, 19⟩ ⟨2015, 6, 1⟩ ⟨2016, 4, 19⟩ = none ∧
    erklaerungZaehltAm ⟨2016, 4, 20⟩ ⟨2015, 6, 1⟩ ⟨2016, 4, 20⟩ = some true := by
  decide +kernel

/-- § 3 lit c: 2 Bevollmächtigte sind zu wenig, 3 und 6 reichen, 7 sind zu viele. -/
theorem bevollmaechtigte_grenze :
    bevollmaechtigteZulaessig 2 = false ∧ bevollmaechtigteZulaessig 3 = true ∧
    bevollmaechtigteZulaessig 6 = true ∧ bevollmaechtigteZulaessig 7 = false := by
  decide

/-- § 6 Abs 4 (Grenze): Bestätigung am 1. März 2025 zählt für einen Antrag am 1. März 2026, nicht am 2. März 2026. -/
theorem jahresfrist_grenze :
    erklaerungZaehlt ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ erklaerungZaehlt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ = false := by
  decide +kernel

/-- § 12 Abs 1 mit § 32 Abs 2 AVG (Schaltjahr): Bestätigung am 29. Februar 2024 zählt noch am 28. Februar 2025, nicht am 1. März 2025. -/
theorem jahresfrist_schaltjahr :
    erklaerungZaehlt ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = true ∧ erklaerungZaehlt ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = false := by
  decide +kernel

/-- Nicht-Leerheit: Bestätigung und Einbringung am selben Tag zählt. -/
example : erklaerungZaehlt ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = true := by
  decide +kernel

/-- § 131b Abs 1 WStV (Lesart): 5 v. H. von 100 000 sind 5 000; von 1 999 sind 99 (Dezimalreste abgerundet). -/
theorem mindestanzahl_beispiel :
    mindestanzahlLesart 100000 = 5000 ∧ mindestanzahlLesart 1999 = 99 := by
  decide

/-- § 10 Abs 1 und § 11 Abs 1 (Grenze): 4 999 gültige Erklärungen bei einer Mindestanzahl von 5 000 führen zur Abweisung, 5 000 zur Vorlage. -/
theorem pruefung_grenze :
    pruefeMindestanzahl 4999 5000 = .abweisung ∧ pruefeMindestanzahl 5000 5000 = .vorlage := by
  decide

end AustrianLawLean.WrVbegG.Volksbegehren
