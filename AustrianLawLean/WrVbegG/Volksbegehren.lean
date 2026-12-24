import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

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

Abgefragt am 24. Dezember 2026 im RIS beim Verwaltungsgerichtshof, beim Verfassungsgerichtshof und bei den Landesverwaltungsgerichten, je
Rechtssätze und Entscheidungstexte getrennt. Suchworte ‚Wiener Volksbegehrensgesetz‘ und ‚WVBegG‘: 0 Treffer in allen Abfragen. Suchworte
‚Volksbegehren‘ UND ‚Wien‘: Verwaltungsgerichtshof 0 und 37, Verfassungsgerichtshof 3 und 39, Landesverwaltungsgerichte 36 und 36 Treffer. Suchworte
‚Volksbegehrensgesetz‘ UND ‚Wien‘: 2 Texte des Verwaltungsgerichtshofs und 2 Entscheidungen der Landesverwaltungsgerichte. Gelesen sind davon nur der
Anfang von VwGH 99/01/0430 (3. Mai 2000, Kostenersatz bei Volksbegehren des Bundes) sowie LVwG NÖ LVwG-S-1133/004-2022 und LVwG Kärnten
KLVwG-337/6/2022, nach dem Wiener Gesetz durchsucht; keine betrifft es. Die übrigen Treffer sind nicht gelesen. Die Bestimmungen sind aus dem
Gesetzeswortlaut modelliert; die Jahresfrist folgt dem AVG nach der Verweisung in § 12 Abs 1.

## Befunde

* **Die Erklärung verliert nach einem Jahr ihre Wirkung, am Jahrestag noch nicht (`erklaerungZaehlt`, `jahresfrist_grenze`).** Eine Bestätigung vom
  3. März 2025 zählt für einen Antrag am 3. März 2026 (Dienstag) noch, am 4. März 2026 nicht mehr.
* **Fällt der Jahrestag auf einen freien Tag, ist der nächste Werktag offen (`jahrestag_am_sonntag_offen`).** Bestätigung am 1. März 2025, Jahrestag am
  Sonntag, dem 1. März 2026: Für einen Antrag am Montag, dem 2. März, gibt das Modell `offen`, am 3. März `nein` (Annahme 4).
* **Im Schaltjahr gehen die Zählweisen auseinander (`jahresfrist_schaltjahr`, `jahresfrist_rueckwaerts`).** Eine am 29. Februar 2024 bestätigte Erklärung
  zählt für einen Antrag am 28. Februar 2025, nicht am 1. März 2025; für eine am 28. Februar 2023 bestätigte und einen Antrag am 29. Februar 2024
  ist das Ergebnis `offen` (vom Antrag zurückgerechnet zählt sie, von der Bestätigung vorwärts gerechnet nicht mehr; Annahme 1).
* **Die Mindestanzahl ist eine Verordnungszahl, nicht die Rechnung des Modells (`pruefeMindestanzahl`).** § 6 Abs 1 gibt die Zahl durch Verordnung,
  die Stadtverfassung gibt 5 v. H. vor. Das Modell nimmt die Verordnungszahl als Eingabe und rechnet nur zur Veranschaulichung nach (`mindestanzahlLesart`).
* **Bevollmächtigte: drei bis sechs, jede Person mit eigener Erklärung (`bevollmaechtigteZulaessig`).** Nach § 4 Abs 1 kann nur bevollmächtigt
  sein, wer dem Antrag mit einer eigenen Volksbegehrenserklärung beigetreten ist.

**Annahmen (Lesarten):**
(1) „länger als ein Jahr, gerechnet vom Tag der Einbringung des Antrages beim Magistrat, zurückliegt“ lässt sich vom Einbringungstag zurück
(`DatumZurueck.monateZurueck`, zwölf Monate) oder von der Bestätigung vorwärts rechnen (`Datum.plusJahre`). Der Jahrestag selbst zählt nach beiden
noch. Wo sie auseinandergehen (Bestätigung am 28. Februar 2023, Antrag am 29. Februar 2024), gibt das Modell `offen`.
(2) Die Klemmregel des § 32 Abs 2 AVG (über § 12 Abs 1 WVBegG) gibt für einen im Zielmonat fehlenden Tag den letzten Tag dieses Monats.
(4) § 12 Abs 1 nennt nur § 32 Abs 2 AVG; ob nach § 33 Abs 2 AVG ein Jahrestag an einem Samstag, Sonntag oder Feiertag (etwa Sonntag, 1. März 2026)
auf den nächsten Werktag rückt, ist offen; das Modell gibt für die Tage dazwischen `offen`.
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

-- Modultabelle: §§ 3, 6, 10, 11, 12 WVBegG, § 131b Abs 1 WStV | `bevollmaechtigte_grenze`, `jahresfrist_grenze`, `jahrestag_am_sonntag_offen`, `jahresfrist_schaltjahr`, `pruefung_grenze`, `mindestanzahl_beispiel`, `wien_geltung_grenze`

namespace AustrianLawLean.WrVbegG.Volksbegehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 131b Abs 1 WStV: Prozentsatz der letzten Landtagswahl-Wahlberechtigten, den die Mindestanzahl erreichen muss. -/
def mindestProzent : Nat := 5

/-- § 6 Abs 1 (Lesart): die Mindestanzahl aus 5 v. H., Dezimalreste abgerundet. Die amtliche Zahl kommt aus der Verordnung. -/
def mindestanzahlLesart (wahlberechtigte : Nat) : Nat :=
  wahlberechtigte * mindestProzent / 100

/-- § 3 lit c und § 4 Abs 1: mindestens drei und höchstens sechs Bevollmächtigte, jede Person mit eigener Volksbegehrenserklärung.
    `eigeneErklaerung`: je bevollmächtigter Person, ob sie eine abgegeben hat. -/
def bevollmaechtigteZulaessig (eigeneErklaerung : List Bool) : Bool :=
  decide (3 ≤ eigeneErklaerung.length ∧ eigeneErklaerung.length ≤ 6) && eigeneErklaerung.all id

/-- § 6 Abs 4 mit § 12 Abs 1 (§ 32 Abs 2 AVG): Zählt eine Erklärung, die am Tag `bestaetigt` bestätigt wurde, für einen Antrag am Tag `einbringung`?
    `ja` bis zum Jahrestag der Bestätigung (Klemmregel). `offen`, wenn der Jahrestag auf einen freien Tag fällt, bis zum nächsten Werktag (§ 33 Abs 2 AVG
    ist in § 12 Abs 1 nicht genannt), und wenn nur die Rückrechnung vom Einbringungstag (`DatumZurueck.monateZurueck`) die Erklärung noch zählt.
    Sonst `nein`, auch bei einer Bestätigung nach der Einbringung (§ 9). -/
def erklaerungZaehlt (bestaetigt einbringung : Datum) : Wertung :=
  if Datum.lt einbringung bestaetigt then .nein
  else match Fristende.rechtzeitigMitOderOhneVerschiebung (bestaetigt.plusJahre 1) einbringung with
    | .ja => .ja
    | .offen => .offen
    | .nein => if Datum.le (DatumZurueck.monateZurueck einbringung 12) bestaetigt then .offen else .nein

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
def erklaerungZaehltAm (bestaetigt einbringung : Datum) : Option Wertung :=
  if Datum.le geltungsbeginnVerfahren einbringung then some (erklaerungZaehlt bestaetigt einbringung) else none

/-- § 10 Abs 1 und § 11 Abs 1 am Tag der Einbringung: `none` vor dem 20. April 2016. -/
def pruefeMindestanzahlAm (einbringung : Datum) (gueltig mindest : Nat) : Option Ausgang :=
  if Datum.le geltungsbeginnVerfahren einbringung then some (pruefeMindestanzahl gueltig mindest) else none

/-! ## Sätze -/

/-- Geltungsbeginn (Grenze): eine Einbringung am 19. April 2016 fällt noch unter die frühere Fassung (`none`), am 20. April 2016 nicht mehr. -/
theorem wien_geltung_grenze :
    erklaerungZaehltAm ⟨2015, 6, 1⟩ ⟨2016, 4, 19⟩ = none ∧
    erklaerungZaehltAm ⟨2015, 6, 1⟩ ⟨2016, 4, 20⟩ = some .ja := by
  decide +kernel

/-- § 3 lit c und § 4 Abs 1: zwei Bevollmächtigte sind zu wenig, drei und sechs reichen, sieben sind zu viele; eine Person ohne eigene
    Erklärung macht die Liste unzulässig. -/
theorem bevollmaechtigte_grenze :
    bevollmaechtigteZulaessig (List.replicate 2 true) = false ∧ bevollmaechtigteZulaessig (List.replicate 3 true) = true ∧
    bevollmaechtigteZulaessig (List.replicate 6 true) = true ∧ bevollmaechtigteZulaessig (List.replicate 7 true) = false ∧
    bevollmaechtigteZulaessig [true, true, false] = false := by
  decide

/-- § 6 Abs 4 (Grenze): Bestätigung am 3. März 2025 zählt für einen Antrag am 3. März 2026 (Dienstag), nicht am 4. März 2026. -/
theorem jahresfrist_grenze :
    erklaerungZaehlt ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ = .ja ∧ erklaerungZaehlt ⟨2025, 3, 3⟩ ⟨2026, 3, 4⟩ = .nein := by
  decide +kernel

/-- Jahrestag am Sonntag, 1. März 2026: an diesem Tag zählt die Erklärung, am Montag ist es offen (Verschiebung nach § 33 Abs 2 AVG?), am Dienstag nicht mehr. -/
theorem jahrestag_am_sonntag_offen :
    erklaerungZaehlt ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ erklaerungZaehlt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
    erklaerungZaehlt ⟨2025, 3, 1⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-- § 6 Abs 4 (Schaltjahr): Bestätigung am 28. Februar 2023, Antrag am 29. Februar 2024: zurückgerechnet zählt sie, vorwärts gerechnet nicht mehr, also offen. -/
theorem jahresfrist_rueckwaerts :
    erklaerungZaehlt ⟨2023, 2, 28⟩ ⟨2024, 2, 29⟩ = .offen := by
  decide +kernel

/-- § 12 Abs 1 mit § 32 Abs 2 AVG (Schaltjahr): Bestätigung am 29. Februar 2024 zählt noch am 28. Februar 2025, nicht am 1. März 2025. -/
theorem jahresfrist_schaltjahr :
    erklaerungZaehlt ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = .ja ∧ erklaerungZaehlt ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = .nein := by
  decide +kernel

/-- Nicht-Leerheit: Bestätigung und Einbringung am selben Tag zählt, eine Bestätigung danach nicht. -/
example : erklaerungZaehlt ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .ja ∧ erklaerungZaehlt ⟨2026, 1, 16⟩ ⟨2026, 1, 15⟩ = .nein := by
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
