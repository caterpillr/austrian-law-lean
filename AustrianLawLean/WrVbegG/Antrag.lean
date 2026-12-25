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

§§ 3 bis 5 gelten in der jetzigen Fassung seit dem 1. Jänner 2014, §§ 7 und 8 seit dem 20. April 2016 (LGBl. Nr. 20/2016). `antragVollstaendig`
und `einzustellen` nehmen einen Tag und geben vor dem 1. Jänner 2014 `none`, `bestaetigung` den Tag der Vorlage der Erklärung und gibt vor dem
20. April 2016 `none`. Die früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze und Entscheidungstexte) mit ‚Volksbegehren‘ UND ‚Verbesserung‘, UND ‚Bestätigung‘ UND ‚Wählerevidenz‘, UND ‚Bevollmächtigte‘.
Unter den angezeigten Treffern (höchstens zehn je Abfrage) ist nach Gericht und Geschäftszahl keine Entscheidung zum Wiener Gesetz erkennbar;
die Entscheidungstexte sind nicht gelesen.

## Befunde

* **Die Wählerevidenz kann nachgeholt werden (`eintragung_nachgeholt`).** Wer noch nicht eingetragen ist, aber Belege für die Eintragung vorlegt,
  bekommt die Bestätigung nur zugleich mit der Eintragung (§ 8 Abs 2).

**Annahmen (Lesarten):**
(1) „Belege für die zu veranlassende Eintragung“ beim persönlichen Erscheinen oder mit beglaubigter Erklärung heben nur den Grund des § 8 Abs 1
lit b auf; die anderen Gründe und die Voraussetzungen des § 7 Abs 1 bleiben (§ 8 Abs 2 nennt nur den Zeitpunkt).
(2) Ein Identitätsnachweis mit Lichtbildausweis ist nach § 7 Abs 1 Satz 3 beim persönlichen Erscheinen vorgeschrieben; fehlt er, gibt das Modell
`verweigern` (Lesart, § 8 Abs 1 nennt diesen Grund nicht ausdrücklich).
(3) Ob „begründete Zweifel“ bestehen, ist eine Wertung; ohne Entscheidung darüber bleibt das Ergebnis `offen`.
(4) Ist der Antrag schon eingebracht, dürfen weitere Erklärungen nicht mehr beigebracht werden (§ 9); `bestaetigung` gibt dann
‚nicht mehr beizubringen‘. Ob der Magistrat eine solche Erklärung förmlich verweigert, sagt der Text nicht.
(5) § 3 lit c: dass jede bevollmächtigte Person mit Name, Beruf, Anschrift und eigenhändiger Unterschrift bezeichnet ist, ist vorausgesetzt.

## Nicht modelliert

* § 5: Fehlende Promulgations- oder Vollzugsklauseln und unwesentliche gesetzestechnische Regeln sind unbeachtlich. Das Modell fragt darum
  nicht nach ihnen; `textVollstaendig` meint den Text ohne diese Klauseln.
* Die Anlage (Form der Erklärung), die Sammlung und Verwahrung (§ 7 Abs 3), der Besuch bei Unbeweglichen (§ 7 Abs 2a), der Bescheid nach
  § 8 Abs 3 samt Beschwerde an das Verwaltungsgericht Wien und § 8 Abs 4 (keine Prüfung der Gleichförmigkeit).
* § 1 (Anwendungsbereich) und § 2 (Vorlage an das Mitglied der Landesregierung).
* Die Rechtsfolge, wenn der Antrag nach § 3 unvollständig ist (§ 10 Abs 2 und 3, Verbesserung) ist nicht gerechnet: `antragVollstaendig` sagt nur,
  ob alles da ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 7, 8 WVBegG (Antrag, Bestätigung, Einstellung) | `antrag_grenzen_wvbegg`, `eintragung_nachgeholt`, `bestaetigung_grenzen`, `einstellung_gdw_wvbegg`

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
  /-- lit c: je bevollmächtigter Person, ob sie eine eigene Erklärung abgegeben hat. -/
  bevollmaechtigte : List Bool
  /-- lit d: die Zahl der Erklärungen und die Mindestanzahl (§ 6 Abs 1, Verordnung). -/
  erklaerungen : Nat
  mindest : Nat

/-- Beginn der jetzigen Fassung der §§ 3 bis 5 (RIS „ab 2014-01-01“). -/
def geltungsbeginnAntrag : Datum := ⟨2014, 1, 1⟩

/-- § 3 lit a bis d: ist am `tag` alles da? Die Klauseln des § 5 zählen nicht. Die Mindestanzahl (lit d) wird wie bei der Prüfung nach § 10
    Abs 1 (`pruefeMindestanzahl`) verglichen. `none`: vor dem 1. Jänner 2014 oder bei einer Mindestanzahl von null (die Verordnung stellt
    5 v. H. der Wahlberechtigten fest). -/
def antragVollstaendig (tag : Datum) (a : Antrag) : Option Bool :=
  if Datum.lt tag geltungsbeginnAntrag || a.mindest == 0 then none else
    some (a.begehrenBenannt && a.textVollstaendig && bevollmaechtigteZulaessig a.bevollmaechtigte
      && decide (pruefeMindestanzahl a.erklaerungen a.mindest = .vorlage))

/-- Ein vollständiger Antrag mit drei Bevollmächtigten und 5 000 Erklärungen. -/
def beispielAntrag : Antrag := ⟨true, true, [true, true, true], 5000, 5000⟩

/-- Grenzen: eine Erklärung zu wenig, zwei oder sieben Bevollmächtigte, eine bevollmächtigte Person ohne eigene Erklärung, Titel fehlt,
    Mindestanzahl null, Tag vor 2014. -/
theorem antrag_grenzen_wvbegg :
    antragVollstaendig ⟨2027, 3, 1⟩ beispielAntrag = some true ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with erklaerungen := 4999 } = some false ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with bevollmaechtigte := [true, true] } = some false ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with bevollmaechtigte := List.replicate 7 true } = some false ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with bevollmaechtigte := [true, true, false] } = some false ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with begehrenBenannt := false } = some false ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with textVollstaendig := false } = some false ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with mindest := 0 } = none ∧
    antragVollstaendig ⟨2027, 3, 1⟩ { beispielAntrag with mindest := 1 } = some true ∧
    antragVollstaendig ⟨2013, 12, 31⟩ beispielAntrag = none ∧
    antragVollstaendig ⟨2014, 1, 1⟩ beispielAntrag = some true := by
  decide +kernel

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
  /-- § 9: Der Antrag ist eingebracht; weitere Erklärungen dürfen nicht mehr beigebracht werden. -/
  | nichtMehrBeizubringen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2, § 8 Abs 1 und 2: die Voraussetzungen, die unabhängig von der Identitätswertung feststehen. -/
def formalErfuellt (e : Erklaerung) : Bool :=
  e.angabenVollstaendig && e.inForm && (e.persoenlich && e.lichtbildausweis || !e.persoenlich && e.beglaubigt || e.besuch)
    && (e.inEvidenz || e.belegeVorgelegt) && !e.schonAusgefertigt

/-- § 7 Abs 1 Satz 3 und Abs 2a: Unterschrift beim Besuch ohne Lichtbildausweis und ohne anderen Weg; der Ausweis ist nur für das Erscheinen
    beim Magistrat verlangt, darum ist der Fall offen. -/
def besuchOhneAusweis (e : Erklaerung) : Bool :=
  e.besuch && !e.lichtbildausweis && !(!e.persoenlich && e.beglaubigt)

/-- § 7 bis § 9: Nach Einbringung des Antrags (`antragEingebracht`) keine weiteren Erklärungen (§ 9). Sonst gehen feststehende Mängel offenen
Zweifeln vor. **Lesart:** Beim Besuch (§ 7 Abs 2a) mit Belegen wird wie beim
persönlichen Erscheinen gleichzeitig mit der Eintragung bestätigt, obwohl § 8 Abs 2 den Besuch nicht nennt. -/
def bestaetigung (vorlage : Datum) (antragEingebracht : Bool) (e : Erklaerung) : Option Ausgang :=
  if Datum.le geltungsbeginnVerfahren vorlage then
    some (if antragEingebracht then .nichtMehrBeizubringen
      else if !formalErfuellt e then .verweigern
      else match e.zweifel with
        | .ja => .verweigern
        | .offen => .offen
        | .nein => if besuchOhneAusweis e then .offen else if e.inEvidenz then .bestaetigen else .bestaetigenMitEintragung)
  else none

/-- § 7 und § 8: Vor der Einbringung `bestaetigen` genau dann, wenn alles erfüllt ist, keine Zweifel bestehen, die Person eingetragen ist und
    kein Besuch ohne Ausweis vorliegt. -/
theorem bestaetigen_gdw (t : Datum) (e : Erklaerung) (h : Datum.le geltungsbeginnVerfahren t = true) :
    bestaetigung t false e = some .bestaetigen ↔
      formalErfuellt e = true ∧ e.zweifel = .nein ∧ e.inEvidenz = true ∧ besuchOhneAusweis e = false := by
  cases hf : formalErfuellt e <;> cases hz : e.zweifel <;> cases hi : e.inEvidenz <;> cases hb : besuchOhneAusweis e <;>
    simp [bestaetigung, h, hf, hz, hi, hb]

/-- Eine vollständige Erklärung, persönlich mit Ausweis, eingetragen, ohne Zweifel. -/
def beispielErklaerung : Erklaerung := ⟨true, true, false, true, false, true, true, false, .nein, false⟩

/-- Grenzen: nach Einbringung, Ausweis fehlt, Unterschrift weder vor dem Magistrat noch beglaubigt, schon ausgefertigt, Zweifel ja oder offen, falsche Form, vor dem
    20. April 2016 keine Antwort. -/
theorem bestaetigung_grenzen :
    bestaetigung ⟨2027, 3, 1⟩ false beispielErklaerung = some .bestaetigen ∧
    bestaetigung ⟨2027, 3, 1⟩ true beispielErklaerung = some .nichtMehrBeizubringen ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with lichtbildausweis := false } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with persoenlich := false, beglaubigt := true, lichtbildausweis := false }
      = some .bestaetigen ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with persoenlich := false, beglaubigt := false } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with schonAusgefertigt := true } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with zweifel := .ja } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with zweifel := .offen } = some .offen ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with inForm := false, zweifel := .offen } = some .verweigern ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with persoenlich := false, besuch := true, lichtbildausweis := false } = some .offen ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with persoenlich := false, besuch := true } = some .bestaetigen ∧
    bestaetigung ⟨2016, 4, 19⟩ false beispielErklaerung = none ∧
    bestaetigung ⟨2016, 4, 20⟩ false beispielErklaerung = some .bestaetigen := by
  decide +kernel

/-- § 8 Abs 2: Wer nicht eingetragen ist und Belege vorlegt, wird nur zugleich mit der Eintragung bestätigt; ohne Belege wird verweigert. -/
theorem eintragung_nachgeholt :
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with inEvidenz := false, belegeVorgelegt := true } = some .bestaetigenMitEintragung ∧
    bestaetigung ⟨2027, 3, 1⟩ false { beispielErklaerung with inEvidenz := false } = some .verweigern := by
  decide +kernel

/-! ## Einstellung (§ 4 Abs 2) -/

/-- § 4 Abs 2: Der Magistrat stellt ein, wenn am `tag` kein Bevollmächtigter mehr seine Funktion ausübt und das Volksbegehren noch dem
    Verfahren nach § 10 Abs 2 und 3 oder § 11 zu unterziehen gewesen wäre. `none` vor dem 1. Jänner 2014. -/
def einzustellen (tag : Datum) (taetigeBevollmaechtigte : Nat) (verfahrenNochOffen : Bool) : Option Bool :=
  if Datum.lt tag geltungsbeginnAntrag then none else some (decide (taetigeBevollmaechtigte = 0) && verfahrenNochOffen)

/-- § 4 Abs 2: genau beide Voraussetzungen. -/
theorem einstellung_gdw_wvbegg (t : Datum) (n : Nat) (v : Bool) (h : Datum.lt t geltungsbeginnAntrag = false) :
    einzustellen t n v = some true ↔ n = 0 ∧ v = true := by
  simp [einzustellen, h]

/-- Ein letzter Bevollmächtigter hält das Verfahren; nach Abschluss der genannten Schritte wird nicht mehr eingestellt; vor 2014 keine
    Antwort. -/
example : einzustellen ⟨2027, 1, 1⟩ 0 true = some true ∧ einzustellen ⟨2027, 1, 1⟩ 1 true = some false ∧
    einzustellen ⟨2027, 1, 1⟩ 0 false = some false ∧ einzustellen ⟨2013, 12, 31⟩ 0 true = none := by
  decide +kernel

end AustrianLawLean.WrVbegG.Antrag
