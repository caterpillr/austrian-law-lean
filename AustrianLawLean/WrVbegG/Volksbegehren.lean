import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck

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
20. April 2016 (RIS: ‚ab 2016-04-20‘, LGBl. Nr. 20/2016). Für Anträge, die vor dem 20. April 2016 eingebracht wurden, kennt das Modell die
früheren Fassungen von §§ 7, 8, 11 und 12 nicht (nicht gelesen): `erklaerungZaehltAm` und `pruefeMindestanzahlAm` geben dort `none` aus.
Für Anträge aus 2014 bis April 2016 geben diese beiden Funktionen keine Antwort; die Fassungen vor 2014 sind nicht geprüft.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: Rechtssätze der Landesverwaltungsgerichte und Entscheidungstexte des VwGH zum Wort ‚Volksbegehren‘,
keine Treffer. Die Bestimmungen sind hier aus dem Gesetzeswortlaut modelliert; die Jahresfrist folgt dem AVG nach der Verweisung in § 12 Abs 1.

## Befunde

* **Die Erklärung verliert nach einem Jahr ihre Wirkung, am Jahrestag noch nicht (`erklaerungZaehlt`, `jahresfrist_grenze`).** Eine Bestätigung vom
  1. März 2025 zählt für einen Antrag am 1. März 2026 noch, am 2. März 2026 nicht mehr (Lesart: Annahme 1).
* **Die Jahresfrist ist im Schaltjahr genau gefasst (`jahresfrist_schaltjahr`, `jahresfrist_rueckwaerts`).** Eine am 29. Februar 2024 bestätigte Erklärung
  zählt für einen Antrag am 28. Februar 2025, nicht am 1. März 2025; eine am 28. Februar 2023 bestätigte zählt für einen Antrag am 29. Februar 2024
  (Rückrechnung mit der Klemmregel).
* **Die Mindestanzahl ist eine Verordnungszahl, nicht die Rechnung des Modells (`pruefeMindestanzahl`).** § 6 Abs 1 gibt die Zahl durch Verordnung,
  die Stadtverfassung gibt 5 v. H. vor. Das Modell nimmt die Verordnungszahl als Eingabe und rechnet nur zur Veranschaulichung nach (`mindestanzahlLesart`).
* **Bevollmächtigte: drei bis sechs (`bevollmaechtigteZulaessig`).** Das Modell prüft nur die Anzahl; ob jeder Bevollmächtigte eine eigene
  Erklärung abgegeben hat (§ 4 Abs 1), wird nicht geprüft.

**Annahmen (Lesarten):**
(1) „länger als ein Jahr, gerechnet vom Tag der Einbringung des Antrages beim Magistrat, zurückliegt“ wird vom Einbringungstag zurückgerechnet
(`DatumZurueck.monateZurueck`, zwölf Monate): die Bestätigung zählt, wenn sie nicht vor dem Tag liegt, der ein Jahr vor der Einbringung ist.
Der Jahrestag selbst zählt noch.
Gegenlesart: vorwärts von der Bestätigung gerechnet (28. Februar 2023 plus ein Jahr) wäre am 29. Februar 2024 die Frist schon abgelaufen.
(2) Die Klemmregel des § 32 Abs 2 AVG (über § 12 Abs 1 WVBegG) gibt für einen im Zielmonat fehlenden Tag den letzten Tag dieses Monats.
(4) § 12 Abs 1 nennt nur § 32 Abs 2 AVG; ob nach § 33 Abs 2 AVG ein Jahrestag an einem Samstag, Sonntag oder Feiertag (etwa Sonntag, 1. März 2026)
auf den nächsten Werktag rückt, ist offen. Das Modell verschiebt nicht.
(3) „Dezimalreste sind unbeachtlich“ wird als Abrunden gelesen (`mindestanzahlLesart`: 5 v. H. von 1 999 sind 99,95 und ergeben 99).

## Nicht modelliert

* Die Ergänzung von Erklärungen nach § 6 Abs 3.
* Die Prüfung der Form und der Gleichförmigkeit der Erklärungen (§ 6 Abs 2, § 8 Abs 1 lit a und Abs 4) und der Verweigerung der Bestätigung (§ 8).
* Der Antrag nach § 3 lit a (Titel und Wortlaut), lit b (vollständiger Entwurf) und lit d sowie § 2 (Vorlage durch den Magistrat): `pruefeMindestanzahl` prüft nur die Zahl.
* Der Verbesserungsweg und die Berichterstattung des Magistrats (§ 10 Abs 2 und 3; Kompetenzverstoß, Gleichförmigkeit der Texte).
* Die Verfahrenseinstellung, wenn kein Bevollmächtigter mehr da ist (§ 4 Abs 2). § 9 (keine weiteren Erklärungen nach der Einbringung) steht im Text, ist aber nicht als Funktion modelliert.
* Die Wirkung der Abweisung für einen erneuten Antrag und die Beschwerde an das Verwaltungsgericht Wien (§ 11 Abs 2, § 8 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 6, 10, 11, 12 WVBegG, § 131b Abs 1 WStV | `bevollmaechtigte_grenze`, `jahresfrist_grenze`, `jahresfrist_schaltjahr`, `pruefung_grenze`, `mindestanzahl_beispiel`, `geltung_grenze`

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

/-- § 6 Abs 4 (Lesart, rückwärts vom Einbringungstag gerechnet; die Klemmregel des § 32 Abs 2 AVG über § 12 Abs 1 gilt entsprechend):
    die Erklärung zählt, wenn sie nicht vor dem Tag bestätigt wurde, der ein Jahr vor der Einbringung ist
    (`DatumZurueck.monateZurueck` mit zwölf Monaten), und nicht nach der Einbringung. -/
def erklaerungZaehlt (bestaetigt einbringung : Datum) : Bool :=
  Datum.le (DatumZurueck.monateZurueck einbringung 12) bestaetigt && Datum.le bestaetigt einbringung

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

/-- § 6 Abs 4 und § 12 Abs 1 am Tag der Einbringung: `none` vor dem 20. April 2016. -/
def erklaerungZaehltAm (bestaetigt einbringung : Datum) : Option Bool :=
  if Datum.le geltungsbeginnVerfahren einbringung then some (erklaerungZaehlt bestaetigt einbringung) else none

/-- § 10 Abs 1 und § 11 Abs 1 am Tag der Einbringung: `none` vor dem 20. April 2016. -/
def pruefeMindestanzahlAm (einbringung : Datum) (gueltig mindest : Nat) : Option Ausgang :=
  if Datum.le geltungsbeginnVerfahren einbringung then some (pruefeMindestanzahl gueltig mindest) else none

/-! ## Sätze -/

/-- Geltungsbeginn (Grenze): eine Einbringung am 19. April 2016 fällt noch unter die frühere Fassung (`none`), am 20. April 2016 nicht mehr. -/
theorem geltung_grenze :
    erklaerungZaehltAm ⟨2015, 6, 1⟩ ⟨2016, 4, 19⟩ = none ∧
    erklaerungZaehltAm ⟨2015, 6, 1⟩ ⟨2016, 4, 20⟩ = some true := by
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

/-- § 6 Abs 4 (Rückrechnung, Schaltjahr): Bestätigung am 28. Februar 2023 zählt für einen Antrag am 29. Februar 2024. -/
theorem jahresfrist_rueckwaerts :
    erklaerungZaehlt ⟨2023, 2, 28⟩ ⟨2024, 2, 29⟩ = true := by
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
/-- § 10 Abs 1 mit Stichtag: vor dem 20. April 2016 keine Antwort. -/
example : pruefeMindestanzahlAm ⟨2016, 4, 19⟩ 5000 5000 = none ∧
    pruefeMindestanzahlAm ⟨2016, 4, 20⟩ 5000 5000 = some .vorlage := by
  decide +kernel

end AustrianLawLean.WrVbegG.Volksbegehren
