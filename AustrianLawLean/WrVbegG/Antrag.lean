import AustrianLawLean.WrVbegG.Volksbegehren

/-!
# Wiener Volksbegehren: Inhalt des Antrags, Bestätigung der Erklärung und Einstellung (§§ 3, 4, 5, 7, 8 WVBegG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 25. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Gesetzesnummer `20000328`. Dokumentnummern: § 3 `LWI40006265`, § 4 `LWI40006266`, § 5 `LWI40006267`, § 7 `LWI40011077`,
§ 8 `LWI40011078`.

Zitate:
* **§ 3 lit a WVBegG:** „das ausdrückliche Begehren auf Erlassung eines Landesgesetzes, welches mit seinem Titel oder seiner Überschrift zu
  benennen ist“
* **§ 3 lit b WVBegG:** „den vollständigen Text des Gesetzentwurfes“
* **§ 4 Abs 2 WVBegG:** „Übt auch der letzte Bevollmächtigte aus welchen Gründen immer seine Funktion nicht mehr aus, hat der Magistrat,
  soferne das Volksbegehren noch dem Verfahren gemäß § 10 Abs. 2 und 3 oder § 11 zu unterziehen gewesen wäre, das Verfahren einzustellen
  und dem zuständigen Mitglied der Landesregierung zu berichten.“
* **§ 5 WVBegG:** „Das Fehlen von Promulgations- oder Vollzugsklauseln oder die Außerachtlassung von den Sinngehalt des Entwurfes nicht
  wesentlich beeinträchtigenden gesetzestechnischen Regeln sind unbeachtlich.“
* **§ 7 Abs 1 WVBegG (Satz 2):** „Diese Bestätigung ist vom Magistrat zu erteilen, wenn die Volksbegehrenserklärung den Vor- und
  Familien- oder Nachnamen, das Geburtsdatum und die Wohnadresse enthält und die eigenhändige Unterschrift der die Erklärung abgebenden Personen
  entweder vor dem Magistrat geleistet wurde oder gerichtlich oder notariell beglaubigt ist.“
* **§ 7 Abs 2 WVBegG (Satz 2):** „Die Bestätigung darf für eine Person und für eine Erklärung bestimmten Inhaltes nur einmal ausgefertigt
  werden […].“
* **§ 8 Abs 1 WVBegG:** „Die Ausfertigung der Bestätigung ist zu verweigern, wenn a) die Volksbegehrenserklärung nicht in der nach Maßgabe
  der Anlage zu diesem Gesetz bestimmten Form abgegeben wurde; b) der Unterstützungswillige in der Wählerevidenz der Gemeinde Wien nicht
  eingetragen ist oder c) begründete Zweifel an der Identität des Unterstützungswilligen mit der in der Wählerevidenz eingetragenen Person
  bestehen.“
* **§ 8 Abs 2 WVBegG:** „Werden anlässlich des persönlichen Erscheinens zur Leistung der Unterschrift oder bei Vorlage gerichtlich oder
  notariell beglaubigter Erklärungen Belege für die zu veranlassende Eintragung des Betreffenden in die Wählerevidenz vorgelegt, ist die
  Bestätigung der Volksbegehrenserklärung nur gleichzeitig mit der Eintragung in die Wählerevidenz auszufertigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 3 bis 5 gelten in der jetzigen Fassung seit dem 1. Jänner 2014, §§ 7 und 8 seit dem 20. April 2016 (LGBl. Nr. 20/2016). `bestaetigung`
nimmt den Tag der Vorlage der Erklärung und gibt davor `none`. Die früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze und Entscheidungstexte) mit ‚Volksbegehren‘ UND ‚Verbesserung‘, UND ‚Bestätigung‘ UND ‚Wählerevidenz‘, UND ‚Bevollmächtigte‘.
Unter den angezeigten Treffern (höchstens zehn je Abfrage) ist nach Gericht und Geschäftszahl keine Entscheidung zum Wiener Gesetz erkennbar;
die Entscheidungstexte sind nicht gelesen.

## Befunde

* **Fehlende Promulgations- oder Vollzugsklauseln schaden nicht (`antrag_grenzen`).**
* **Die Wählerevidenz kann nachgeholt werden (`eintragung_nachgeholt`).** Wer noch nicht eingetragen ist, aber Belege für die Eintragung vorlegt,
  bekommt die Bestätigung nur zugleich mit der Eintragung (§ 8 Abs 2).

**Annahmen (Lesarten):**
(1) „Belege für die zu veranlassende Eintragung“ beim persönlichen Erscheinen oder mit beglaubigter Erklärung heben nur den Grund des § 8 Abs 1
lit b auf; die anderen Gründe und die Voraussetzungen des § 7 Abs 1 bleiben (§ 8 Abs 2 nennt nur den Zeitpunkt).
(2) Ein Identitätsnachweis mit Lichtbildausweis ist nach § 7 Abs 1 Satz 3 beim persönlichen Erscheinen vorgeschrieben; fehlt er, gibt das Modell
`verweigern` (Lesart, § 8 Abs 1 nennt diesen Grund nicht ausdrücklich).
(3) Ob „begründete Zweifel“ bestehen, ist eine Wertung; ohne Entscheidung darüber bleibt das Ergebnis `offen`.
(4) `bestaetigung` gilt für Erklärungen vor der Einbringung des Antrags; danach endet die Pflicht zur Bestätigung (§ 9).
(5) § 3 lit c: dass jede bevollmächtigte Person mit Name, Beruf, Anschrift und eigenhändiger Unterschrift bezeichnet ist, ist vorausgesetzt.

## Nicht modelliert

* Die Anlage (Form der Erklärung), die Sammlung und Verwahrung (§ 7 Abs 3), der Besuch bei Unbeweglichen (§ 7 Abs 2a), der Bescheid nach
  § 8 Abs 3 samt Beschwerde an das Verwaltungsgericht Wien und § 8 Abs 4 (keine Prüfung der Gleichförmigkeit).
* § 1 (Anwendungsbereich) und § 2 (Vorlage an das Mitglied der Landesregierung).
* Die Rechtsfolge, wenn der Antrag nach § 3 unvollständig ist (§ 10 Abs 2 und 3, Verbesserung) ist nicht gerechnet: `antragVollstaendig` sagt nur,
  ob alles da ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 7, 8 WVBegG (Antrag, Bestätigung, Einstellung) | `antrag_grenzen`, `eintragung_nachgeholt`, `bestaetigung_grenzen`, `einstellung_gdw`

namespace AustrianLawLean.WrVbegG.Antrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WrVbegG.Volksbegehren

/-! ## Inhalt des Antrags (§§ 3, 5) -/

/-- Die Angaben eines Antrags nach § 3. -/
structure Antrag where
  /-- lit a: ausdrückliches Begehren auf Erlassung eines Landesgesetzes, mit Titel oder Überschrift benannt. -/
  begehrenBenannt : Bool
  /-- lit b: der vollständige Text des Gesetzentwurfes, ohne die Klauseln des § 5. -/
  textVollstaendig : Bool
  /-- § 5: Promulgations- und Vollzugsklauseln vorhanden. -/
  klauseln : Bool
  /-- lit c: je bevollmächtigter Person, ob sie eine eigene Erklärung abgegeben hat. -/
  bevollmaechtigte : List Bool
  /-- lit d: die Zahl der Erklärungen und die Mindestanzahl (§ 6 Abs 1, Verordnung). -/
  erklaerungen : Nat
  mindest : Nat

/-- § 3 lit a bis d: ist alles da? Die Klauseln zählen nicht (§ 5). -/
def antragVollstaendig (a : Antrag) : Bool :=
  a.begehrenBenannt && a.textVollstaendig && bevollmaechtigteZulaessig a.bevollmaechtigte && decide (a.mindest ≤ a.erklaerungen)

/-- § 5: Ob Promulgations- oder Vollzugsklauseln fehlen, ändert nichts (ausgewiesen: folgt aus der Definition). -/
theorem klausel_unbeachtlich (a : Antrag) (k : Bool) : antragVollstaendig { a with klauseln := k } = antragVollstaendig a := rfl

/-- Ein vollständiger Antrag ohne Klauseln, mit drei Bevollmächtigten und 5 000 Erklärungen. -/
def beispielAntrag : Antrag := ⟨true, true, false, [true, true, true], 5000, 5000⟩

/-- Grenzen: eine Erklärung zu wenig, zwei oder sieben Bevollmächtigte, eine bevollmächtigte Person ohne eigene Erklärung, Titel fehlt. -/
theorem antrag_grenzen :
    antragVollstaendig beispielAntrag = true ∧
    antragVollstaendig { beispielAntrag with erklaerungen := 4999 } = false ∧
    antragVollstaendig { beispielAntrag with bevollmaechtigte := [true, true] } = false ∧
    antragVollstaendig { beispielAntrag with bevollmaechtigte := List.replicate 7 true } = false ∧
    antragVollstaendig { beispielAntrag with bevollmaechtigte := [true, true, false] } = false ∧
    antragVollstaendig { beispielAntrag with begehrenBenannt := false } = false ∧
    antragVollstaendig { beispielAntrag with textVollstaendig := false } = false := by
  decide

/-! ## Bestätigung der Erklärung (§§ 7, 8) -/

/-- Die Angaben zu einer vorgelegten Volksbegehrenserklärung. -/
structure Erklaerung where
  /-- § 7 Abs 1 Satz 2: Vor- und Familienname, Geburtsdatum und Wohnadresse enthalten. -/
  angabenVollstaendig : Bool
  /-- § 7 Abs 1 Satz 2: vor dem Magistrat geleistet (`persoenlich`) oder gerichtlich oder notariell beglaubigt. -/
  persoenlich : Bool
  beglaubigt : Bool
  /-- § 7 Abs 1 Satz 3: beim persönlichen Erscheinen mit Lichtbildausweis. -/
  lichtbildausweis : Bool
  /-- § 7 Abs 2a: die Unterschrift wird bei einem Besuch des Magistrats geleistet. -/
  besuch : Bool
  /-- § 8 Abs 1 lit a: in der Form nach der Anlage abgegeben. -/
  inForm : Bool
  /-- § 7 Abs 1 Satz 1 und § 8 Abs 1 lit b: in der Wählerevidenz als wahlberechtigt eingetragen. -/
  inEvidenz : Bool
  /-- § 8 Abs 2: Belege für die zu veranlassende Eintragung vorgelegt. -/
  belegeVorgelegt : Bool
  /-- § 8 Abs 1 lit c: begründete Zweifel an der Identität. -/
  zweifel : Wertung
  /-- § 7 Abs 2 Satz 2: für diese Person und diesen Inhalt schon ausgefertigt. -/
  schonAusgefertigt : Bool

/-- Ausgang der Bestätigung. -/
inductive Ausgang where
  | bestaetigen
  /-- § 8 Abs 2: nur gleichzeitig mit der Eintragung in die Wählerevidenz. -/
  | bestaetigenMitEintragung
  | verweigern
  /-- Die Identitätszweifel sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2, § 8 Abs 1 und 2: die Voraussetzungen, die unabhängig von der Identitätswertung feststehen. -/
def formalErfuellt (e : Erklaerung) : Bool :=
  e.angabenVollstaendig && e.inForm && (e.persoenlich && e.lichtbildausweis || !e.persoenlich && e.beglaubigt || e.besuch)
    && (e.inEvidenz || e.belegeVorgelegt) && !e.schonAusgefertigt

/-- § 7 Abs 1 Satz 3 und Abs 2a: Unterschrift beim Besuch ohne Lichtbildausweis und ohne anderen Weg; der Ausweis ist nur für das Erscheinen
    beim Magistrat verlangt, darum ist der Fall offen. -/
def besuchOhneAusweis (e : Erklaerung) : Bool :=
  e.besuch && !e.lichtbildausweis && !(!e.persoenlich && e.beglaubigt)

/-- § 7 und § 8: Feststehende Mängel gehen offenen Zweifeln vor. **Lesart:** Beim Besuch (§ 7 Abs 2a) mit Belegen wird wie beim
persönlichen Erscheinen gleichzeitig mit der Eintragung bestätigt, obwohl § 8 Abs 2 den Besuch nicht nennt. -/
def bestaetigung (vorlage : Datum) (e : Erklaerung) : Option Ausgang :=
  if Datum.le geltungsbeginnVerfahren vorlage then
    some (if !formalErfuellt e then .verweigern
      else match e.zweifel with
        | .ja => .verweigern
        | .offen => .offen
        | .nein => if besuchOhneAusweis e then .offen else if e.inEvidenz then .bestaetigen else .bestaetigenMitEintragung)
  else none

/-- § 7 und § 8: `bestaetigen` genau dann, wenn alles erfüllt ist, keine Zweifel bestehen, die Person eingetragen ist und kein Besuch ohne
    Ausweis vorliegt. -/
theorem bestaetigen_gdw (t : Datum) (e : Erklaerung) (h : Datum.le geltungsbeginnVerfahren t = true) :
    bestaetigung t e = some .bestaetigen ↔
      formalErfuellt e = true ∧ e.zweifel = .nein ∧ e.inEvidenz = true ∧ besuchOhneAusweis e = false := by
  cases hf : formalErfuellt e <;> cases hz : e.zweifel <;> cases hi : e.inEvidenz <;> cases hb : besuchOhneAusweis e <;>
    simp [bestaetigung, h, hf, hz, hi, hb]

/-- Eine vollständige Erklärung, persönlich mit Ausweis, eingetragen, ohne Zweifel. -/
def beispielErklaerung : Erklaerung := ⟨true, true, false, true, false, true, true, false, .nein, false⟩

/-- Grenzen: Ausweis fehlt, Unterschrift weder vor dem Magistrat noch beglaubigt, schon ausgefertigt, Zweifel ja oder offen, falsche Form, vor dem
    20. April 2016 keine Antwort. -/
theorem bestaetigung_grenzen :
    bestaetigung ⟨2027, 3, 1⟩ beispielErklaerung = some .bestaetigen ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with lichtbildausweis := false } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with persoenlich := false, beglaubigt := true, lichtbildausweis := false }
      = some .bestaetigen ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with persoenlich := false, beglaubigt := false } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with schonAusgefertigt := true } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with zweifel := .ja } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with zweifel := .offen } = some .offen ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with inForm := false, zweifel := .offen } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with persoenlich := false, besuch := true, lichtbildausweis := false } = some .offen ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with persoenlich := false, besuch := true } = some .bestaetigen ∧
    bestaetigung ⟨2016, 4, 19⟩ beispielErklaerung = none ∧
    bestaetigung ⟨2016, 4, 20⟩ beispielErklaerung = some .bestaetigen := by
  decide +kernel

/-- § 8 Abs 2: Wer nicht eingetragen ist und Belege vorlegt, wird nur zugleich mit der Eintragung bestätigt; ohne Belege wird verweigert. -/
theorem eintragung_nachgeholt :
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with inEvidenz := false, belegeVorgelegt := true } = some .bestaetigenMitEintragung ∧
    bestaetigung ⟨2027, 3, 1⟩ { beispielErklaerung with inEvidenz := false } = some .verweigern := by
  decide +kernel

/-! ## Einstellung (§ 4 Abs 2) -/

/-- § 4 Abs 2: Der Magistrat stellt ein, wenn kein Bevollmächtigter mehr seine Funktion ausübt und das Volksbegehren noch dem Verfahren
    nach § 10 Abs 2 und 3 oder § 11 zu unterziehen gewesen wäre. -/
def einzustellen (taetigeBevollmaechtigte : Nat) (verfahrenNochOffen : Bool) : Bool :=
  decide (taetigeBevollmaechtigte = 0) && verfahrenNochOffen

/-- § 4 Abs 2: genau beide Voraussetzungen. -/
theorem einstellung_gdw (n : Nat) (v : Bool) : einzustellen n v = true ↔ n = 0 ∧ v = true := by
  simp [einzustellen]

/-- Ein letzter Bevollmächtigter hält das Verfahren; nach Abschluss der genannten Schritte wird nicht mehr eingestellt. -/
example : einzustellen 0 true = true ∧ einzustellen 1 true = false ∧ einzustellen 0 false = false := by
  decide

end AustrianLawLean.WrVbegG.Antrag
