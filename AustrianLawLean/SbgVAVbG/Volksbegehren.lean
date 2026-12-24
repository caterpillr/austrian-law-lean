import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Lesarten

/-!
# Salzburger Volksabstimmungs- und Volksbegehrengesetz: Unterstützung, Gültigkeitsdauer und Fristen (§§ 6, 7, 8, 18, 19, 20 Sbg. VAVbG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 23. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Salzburger Volksabstimmungs- und Volksbegehrengesetz, LGBl. Nr. 61/1985, zuletzt geändert durch LGBl. Nr. 106/2013 (Gesetzesnummer
`10000485`; Stand des RIS: 10. März 2025 für die Gesamtfassung). Dokumentnummern: § 6 `LSB40009710`, § 7 `LSB40009711`, § 8 `LSB40009712`,
§ 18 `LSB40012611`, § 19 `LSB40015526`, § 20 `LSB12005726`, § 23 `LSB40012612`. Das Quorum des Art 21 Abs 2 L-VG (10.000 Stimmberechtigte) steht in `Landesverfassung.Volksrechte`.

Zitate:
* **§ 18 Abs 3 Satz 1:** „Der Antrag muß von wenigstens 10.000 Antragsberechtigten (§ 3 Abs. 2) unterstützt sein.“
* **§ 18 Abs 3 Satz 5 und 6:** „Jeder Antragsteller darf nur eine Unterstützungserklärung abgeben. Es zählen nur solche
  Unterstützungserklärungen, die innerhalb der letzten sechs Monate vor dem Tag der Einbringung des Antrages bestätigt wurden.“
* **§ 18 Abs 4:** „Der Antrag gemäß Abs. 1 hat außer dem Gesetzesantrag die Bezeichnung eines der Antragsteller als bevollmächtigten
  Vertreter sowie zweier weiterer als seiner Stellvertreter zu enthalten.“
* **§ 19 Abs 2 Satz 1:** „Erfüllt der Antrag - allenfalls nach erfolgter Verbesserung - die gesetzlichen Erfordernisse (insbesondere jene
  der §§ 2 und 18), so liegt ein Volksbegehren vor.“
* **§ 7 Abs 4 lit a:** „den Abstimmungstag, der ein Sonntag oder ein anderer öffentlicher Ruhetag zu sein hat.“
* **§ 7 Abs 5 Satz 1:** „Am zwölften Tag vor dem Abstimmungstag ist die Verordnung, mit der die Volksabstimmung ausgeschrieben wurde, in
  jeder Gemeinde ortsüblich, jedenfalls aber durch öffentlichen Anschlag, zu verlautbaren.“
* **§ 8 Abs 3:** „Die Stimmverzeichnisse müssen spätestens am 21. Tag nach dem Stichtag fertiggestellt sein.“
* **§ 20 Abs 1:** „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Sonntage oder andere öffentliche Ruhetage
  nicht behindert. Fällt das Ende einer Frist auf einen Sonntag oder anderen öffentlichen Ruhetag, so haben die mit dem Verfahren nach
  diesem Gesetz befaßten Behörden entsprechend vorzusorgen, daß ihnen die befristeten Handlungen auch an diesen Tagen zur Kenntnis
  gelangen können.“
* **§ 20 Abs 2:** „Die Tage des Postlaufes werden in die Frist eingerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wochentage nach `Datum.wochentag` (6 ist Sonntag).

## Geltungsbeginn

§ 18 (Antrag, Unterstützung, Vertreter) gilt in der jetzigen Fassung seit dem 1. Juni 2011 (RIS: ‚ab 2011-06-01‘; LGBl. Nr. 53/2011,
§ 23 Abs 6 Satz 1: „mit Beginn des auf dessen Kundmachung folgenden Monats“; das Kundmachungsdatum selbst ist nicht geprüft). Für Anträge,
die früher eingebracht wurden, kennt das Modell die frühere Fassung nicht: `antragReichtAm` und `zaehltAm` geben dann `none` aus.
§ 7 und § 8 gelten im RIS seit dem 1. September 2008 (‚ab 2008-09-01‘, für die Bestimmungen als Ganzes); § 23 Abs 4 nennt für die Fassung
LGBl. Nr. 63/2008 ausdrücklich nur § 7 Abs 2 und § 8 Abs 2. Die Abstimmungsfristen `verlautbarungFrist` und `stimmverzeichnisFrist` sind
ohne Geltungssperre modelliert; ob ihre Absätze 4 und 5 bzw. 3 vor 2008 anders lauteten, ist nicht geprüft. § 20 gilt im RIS seit dem
1. September 1985 (‚ab 1985-09-01‘).

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS beim Verwaltungsgerichtshof, beim Verfassungsgerichtshof und bei den Landesverwaltungsgerichten, je
Rechtssätze und Entscheidungstexte getrennt. Suchworte ‚Volksbegehren‘ UND ‚Salzburg‘: Verwaltungsgerichtshof 0 und 2, Verfassungsgerichtshof 0 und 15,
Landesverwaltungsgerichte 7 und 7 Treffer. Suchworte ‚Volksbegehrengesetz‘ UND ‚Salzburg‘: nur 2 Texte des Verfassungsgerichtshofs (WIII1/2019 zum
Volksbegehrengesetz des Bundes und G218/88). Suchworte ‚Volksabstimmungs- und Volksbegehrengesetz‘: 0. Gelesen sind nur die zwei Texte, und zwar
nach den hier gerechneten Regeln durchsucht; die übrigen Treffer sind nicht gelesen. Eine Entscheidung zu den Regeln dieser Datei ist dabei nicht aufgefallen.

## Befunde

* **Die Unterstützung zählt nur, wenn sie nicht älter als sechs Monate ist (`zaehlt`, `sbg_zaehlt_grenze`).** Eine Bestätigung am 1. Dezember
  2026 zählt für einen Antrag am 1. Juni 2027, nicht für einen am 2. Juni.
* **Am Monatsende kann offen sein, ob sie zählt (`sbg_zaehlt_monatsende`).** Ob man vom Einbringungstag sechs Monate zurück oder von der
  Bestätigung sechs Monate vorwärts rechnet, geht am Monatsende auseinander: Eine Bestätigung am 28. Februar 2027 und ein Antrag am 31. August 2027
  ergeben `offen`.
* **Jede Person zählt höchstens einmal (`antragReichtListe`).** § 18 Abs 3 erlaubt nur eine Unterstützungserklärung. Was bei einer zweiten gilt,
  sagt der Text nicht; hat eine Person mehrere abgegeben, ist offen, ob sie mitzählt.
* **Schwelle 10 000 ist genau gefasst (`sbg_antrag_grenze`).** Der Antrag braucht mindestens 10 000 Unterstützungserklärungen; 9 999 reichen nicht.
* **Ein Fristende am Sonntag bleibt dort (`frist_ohne_verschiebung`).** § 20 Abs 1 verschiebt keine Frist auf einen Werktag; die Behörden müssen nur
  dafür sorgen, dass sie die Handlung an diesem Tag erreicht.

**Annahmen (Lesarten):**
(1) „innerhalb der letzten sechs Monate vor dem Tag der Einbringung des Antrages bestätigt wurden“ wird rückwärts vom Einbringungstag
(`DatumZurueck.monateZurueck`) und vorwärts vom Bestätigungstag (`Datum.plusMonate`) gerechnet, je mit Klemmregel: fehlt der Tag im Zielmonat, gilt der
letzte Tag dieses Monats. Gehen beide auseinander, ist das Ergebnis `offen`. ‚Vor dem Tag‘ heißt: am Einbringungstag selbst bestätigt zählt nicht; der
Tag sechs Monate davor zählt mit.
(2) Der Stichtag der Stimmverzeichnisfrist (§ 8 Abs 3) ist der Tag 0; „am 21. Tag nach dem Stichtag“ ist der Tag, der 21 Tage nach ihm liegt.
(3) Der Abstimmungstag hat die Eigenschaft „öffentlicher Ruhetag“ als Eingabe (Feiertagsliste nicht modelliert).

## Nicht modelliert

* Die Antragsberechtigung (§ 3 Abs 2) und was mit den weiteren Erklärungen derselben Person geschieht (§ 18 Abs 3 Satz 5).
* Der Form-Teil der Unterstützungserklärung und des Antrags (§ 18 Abs 2 und 4 Satz 1, Anlagen 3 und 4) sowie der Gegenstand des Antrags (§ 2 Abs 1).
* Die Zulässigkeitsprüfung des § 19 Abs 1 (Verbesserung nach § 13 Abs 3 AVG).
* Der Einspruch gegen den Bescheid über das Abstimmungsergebnis (§ 16 Abs 2, zwei Wochen) und die Einsichtsfrist (§ 7 Abs 5, zehn Tage).
* § 20 Abs 2: die Tage des Postlaufes zählen zur Frist; das Modell kennt keine Postlaufzeit.
* Die Wirkungen der Volksabstimmung (§ 17) und die Entscheidung über Gesamtänderungen der Landesverfassung (§ 6 Z 1, Art 23 L-VG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 18, 20 Sbg. VAVbG (Volksbegehren, Fristen) | `sbg_antrag_grenze`, `sbg_zaehlt_grenze`, `sbg_zaehlt_monatsende`, `frist_ohne_verschiebung`, `verlautbarung_grenze`, `sbg_geltung_grenze`

namespace AustrianLawLean.SbgVAVbG.Volksbegehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 18 Abs 3 Satz 1: Mindestzahl gültiger Unterstützungserklärungen für ein Volksbegehren. -/
def unterstuetzungsMinimum : Nat := 10000

/-- § 18 Abs 3 Satz 6: eine Unterstützung zählt für einen Antrag am Tag `einbringung`, wenn sie vor diesem Tag bestätigt wurde und höchstens sechs
    Monate davor. Rückwärts (`DatumZurueck.monateZurueck`) und vorwärts (`Datum.plusMonate`) gerechnet, je mit Klemmregel; gehen die beiden auseinander,
    ist das Ergebnis `offen`. -/
def zaehlt (bestaetigt einbringung : Datum) : Wertung :=
  if !Datum.lt bestaetigt einbringung then .nein
  else Lesarten.zusammen
    (Wertung.ofBool (Datum.le (DatumZurueck.monateZurueck einbringung 6) bestaetigt))
    (Wertung.ofBool (Datum.le einbringung (bestaetigt.plusMonate 6)))

/-- Die Personen (Nummern) mit einer Erklärung; `erklaerungen`: je Erklärung die Person und der Tag der Bestätigung. -/
def personen (erklaerungen : List (Nat × Datum)) : List Nat :=
  (erklaerungen.map Prod.fst).eraseDups

/-- § 18 Abs 3 Satz 5 und 6: Zahl der Personen, deren Unterstützung sicher zählt: genau eine Erklärung, und die zählt. -/
def sicherGezaehlt (einbringung : Datum) (erklaerungen : List (Nat × Datum)) : Nat :=
  ((personen erklaerungen).filter fun p =>
    let eigene := erklaerungen.filter (·.1 == p)
    eigene.length == 1 && eigene.all (fun x => zaehlt x.2 einbringung == .ja)).length

/-- Zahl der Personen, deren Unterstützung höchstens zählt: mindestens eine Erklärung, die zählt oder offen ist. -/
def hoechstensGezaehlt (einbringung : Datum) (erklaerungen : List (Nat × Datum)) : Nat :=
  ((personen erklaerungen).filter fun p =>
    (erklaerungen.filter (·.1 == p)).any (fun x => zaehlt x.2 einbringung != .nein)).length

/-- § 18 Abs 3 und § 19 Abs 2: Hat der Antrag die Mindestzahl gültiger Unterstützungserklärungen? -/
def antragReicht (gueltig : Nat) : Bool :=
  decide (unterstuetzungsMinimum ≤ gueltig)

/-- § 18 Abs 4: Der Antrag bezeichnet einen Vertreter und zwei Stellvertreter. Weniger als zwei Stellvertreter: nein; ob ein dritter schadet,
    sagt der Text nicht. -/
def stellvertreterZulaessig (anzahl : Nat) : Wertung :=
  if anzahl < 2 then .nein else if anzahl = 2 then .ja else .offen

/-- § 18 Abs 3 Satz 1 aus der sicheren und der höchsten möglichen Zahl. -/
def antragAus (sicher hoechstens : Nat) : Wertung :=
  if antragReicht sicher then .ja else if antragReicht hoechstens then .offen else .nein

/-- § 18 Abs 3 aus der Liste der Erklärungen. -/
def antragReichtListe (einbringung : Datum) (erklaerungen : List (Nat × Datum)) : Wertung :=
  antragAus (sicherGezaehlt einbringung erklaerungen) (hoechstensGezaehlt einbringung erklaerungen)

/-- § 7 Abs 4 lit a: der Abstimmungstag ist ein Sonntag oder ein anderer öffentlicher Ruhetag. Ob der Tag ein Ruhetag ist,
    ist eine Eingabe. -/
def abstimmungstagPassend (abstimmungstag : Datum) (oeffentlicherRuhetag : Bool) : Bool :=
  decide (Datum.wochentag abstimmungstag = 6) || oeffentlicherRuhetag

/-- § 7 Abs 5 Satz 1: die Verlautbarung ist am zwölften Tag vor dem Abstimmungstag (Lesart: `Datum.plusTage` auf den Abstimmungstag). -/
def verlautbarungFrist (verlautbarung abstimmungstag : Datum) : Bool :=
  decide (Datum.plusTage verlautbarung 12 = abstimmungstag)

/-- § 8 Abs 3: Fertigstellung der Stimmverzeichnisse am 21. Tag nach dem Stichtag. Die Frist wird nach § 20 Abs 1 nicht verschoben. -/
def stimmverzeichnisFrist (stichtag : Datum) : Datum :=
  Datum.plusTage stichtag 21

/-- Geltungsbeginn der Fassung des § 18 (RIS „ab 2011-06-01“, LGBl. Nr. 53/2011). -/
def geltungsbeginn : Datum := ⟨2011, 6, 1⟩

/-- § 18 Abs 3 am Tag der Einbringung: `none`, wenn der Antrag vor dem Geltungsbeginn eingebracht wurde. -/
def antragReichtAm (einbringung : Datum) (gueltig : Nat) : Option Bool :=
  if Datum.le geltungsbeginn einbringung then some (antragReicht gueltig) else none

/-- § 18 Abs 3 am Tag der Einbringung, aus der Liste der Erklärungen: `none` vor dem Geltungsbeginn. -/
def antragReichtListeAm (einbringung : Datum) (erklaerungen : List (Nat × Datum)) : Option Wertung :=
  if Datum.le geltungsbeginn einbringung then some (antragReichtListe einbringung erklaerungen) else none

/-- § 18 Abs 3 Satz 6 am Tag der Einbringung: `none` vor dem Geltungsbeginn. -/
def zaehltAm (bestaetigt einbringung : Datum) : Option Wertung :=
  if Datum.le geltungsbeginn einbringung then some (zaehlt bestaetigt einbringung) else none

/-! ## Sätze -/

/-- Geltungsbeginn (Grenze): ein Antrag am 31. Mai 2011 fällt unter die frühere Fassung (`none`), am 1. Juni 2011 gilt die jetzige. -/
theorem sbg_geltung_grenze :
    antragReichtAm ⟨2011, 5, 31⟩ 10000 = none ∧ antragReichtAm ⟨2011, 6, 1⟩ 10000 = some true ∧
    antragReichtAm ⟨2011, 6, 1⟩ 9999 = some false := by
  decide +kernel

/-- § 18 Abs 3: 9 999 gültige Unterstützungserklärungen reichen nicht, 10 000 reichen. -/
theorem sbg_antrag_grenze :
    antragReicht 9999 = false ∧ antragReicht 10000 = true := by
  decide

/-- § 18 Abs 3 (Grenze für die Bestätigung): eine am 1. Dezember 2026 bestätigte Unterstützung zählt für einen Antrag am 1. Juni 2027,
    nicht für einen am 2. Juni 2027. -/
theorem sbg_zaehlt_grenze :
    zaehlt ⟨2026, 12, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ zaehlt ⟨2026, 12, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

/-- Monatsende: Für einen Antrag am 31. August 2027 zählt eine Bestätigung vom 28. Februar 2027 nur nach der Rückrechnung, also offen; eine vom
    27. Februar nach beiden nicht, eine vom 1. März nach beiden. -/
theorem sbg_zaehlt_monatsende :
    zaehlt ⟨2027, 2, 28⟩ ⟨2027, 8, 31⟩ = .offen ∧ zaehlt ⟨2027, 2, 27⟩ ⟨2027, 8, 31⟩ = .nein ∧
    zaehlt ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = .ja := by
  decide +kernel

/-- Eine Unterstützung, die erst nach der Einbringung bestätigt wird, zählt nicht; eine am Einbringungstag selbst bestätigte auch nicht. -/
example : zaehlt ⟨2027, 6, 2⟩ ⟨2027, 6, 1⟩ = .nein ∧ zaehlt ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .nein := by
  decide +kernel

/-- Vier Erklärungen von drei Personen: Person 1 zählt sicher, Person 2 ist zu alt, Person 3 hat zwei abgegeben (offen). -/
theorem sbg_doppelte_erklaerung :
    sicherGezaehlt ⟨2027, 6, 1⟩ [(1, ⟨2026, 12, 1⟩), (2, ⟨2026, 11, 30⟩), (3, ⟨2027, 5, 1⟩), (3, ⟨2027, 5, 2⟩)] = 1 ∧
    hoechstensGezaehlt ⟨2027, 6, 1⟩ [(1, ⟨2026, 12, 1⟩), (2, ⟨2026, 11, 30⟩), (3, ⟨2027, 5, 1⟩), (3, ⟨2027, 5, 2⟩)] = 2 := by
  decide +kernel

/-- Zwei Personen mit je einer Erklärung, die zählt, und eine zu alte: sicher gezählt sind zwei. -/
theorem sbg_sicher_beispiel :
    sicherGezaehlt ⟨2027, 6, 1⟩ [(1, ⟨2027, 5, 1⟩), (2, ⟨2027, 5, 2⟩), (3, ⟨2026, 11, 30⟩)] = 2 := by
  decide +kernel

/-- Aus der Liste: »ja« nur, wenn schon die sicher gezählten Personen reichen. -/
theorem sbg_liste_ja (e : Datum) (l : List (Nat × Datum)) (h : antragReichtListe e l = .ja) :
    antragReicht (sicherGezaehlt e l) = true := by
  unfold antragReichtListe antragAus at h
  by_cases h1 : antragReicht (sicherGezaehlt e l) = true
  · exact h1
  · by_cases h2 : antragReicht (hoechstensGezaehlt e l) = true <;> simp [h1, h2] at h

/-- Aus der Liste: »nein« nur, wenn auch die höchstens gezählten Personen nicht reichen. -/
theorem sbg_liste_nein (e : Datum) (l : List (Nat × Datum)) (h : antragReichtListe e l = .nein) :
    antragReicht (hoechstensGezaehlt e l) = false := by
  unfold antragReichtListe antragAus at h
  by_cases h1 : antragReicht (sicherGezaehlt e l) = true
  · simp [h1] at h
  · by_cases h2 : antragReicht (hoechstensGezaehlt e l) = true
    · simp [h1, h2] at h
    · simpa using h2

/-- Die Liste vor und ab dem Geltungsbeginn (leere Liste). -/
theorem sbg_liste_stichtag :
    antragReichtListeAm ⟨2011, 5, 31⟩ [] = none ∧ antragReichtListeAm ⟨2011, 6, 1⟩ [] = some .nein := by
  decide +kernel

/-- § 18 Abs 3: Reicht die sichere Zahl, ja; reicht nicht einmal die höchste, nein; dazwischen offen. -/
theorem sbg_antrag_aus :
    antragAus 10000 10000 = .ja ∧ antragAus 9999 10000 = .offen ∧ antragAus 9999 9999 = .nein := by
  decide

/-- § 18 Abs 4: ein Stellvertreter ist zu wenig, zwei passen, bei dreien sagt der Text nichts. -/
theorem stellvertreter_beispiel :
    stellvertreterZulaessig 1 = .nein ∧ stellvertreterZulaessig 2 = .ja ∧ stellvertreterZulaessig 3 = .offen := by
  decide

/-- § 7 Abs 4 lit a: der 6. Juni 2027 ist ein Sonntag. Ein Werktag ist nur mit Ruhetag zulässig (Eingabe). -/
theorem abstimmungstag_beispiel :
    abstimmungstagPassend ⟨2027, 6, 6⟩ false = true ∧ abstimmungstagPassend ⟨2027, 6, 1⟩ false = false ∧
    abstimmungstagPassend ⟨2027, 6, 1⟩ true = true := by
  decide

/-- § 7 Abs 5: Verlautbarung am 25. Mai 2027 für einen Abstimmungstag am 6. Juni 2027 (zwölf Tage); am 26. Mai nicht. -/
theorem verlautbarung_grenze :
    verlautbarungFrist ⟨2027, 5, 25⟩ ⟨2027, 6, 6⟩ = true ∧ verlautbarungFrist ⟨2027, 5, 26⟩ ⟨2027, 6, 6⟩ = false := by
  decide +kernel

/-- § 8 Abs 3 und § 20 Abs 1: Stichtag Sonntag, 6. Juni 2027; die Frist endet am 21. Tag danach, Sonntag, 27. Juni 2027, und wird nicht
    auf einen Werktag verschoben. -/
theorem frist_ohne_verschiebung :
    stimmverzeichnisFrist ⟨2027, 6, 6⟩ = ⟨2027, 6, 27⟩ ∧ Datum.wochentag ⟨2027, 6, 27⟩ = 6 := by
  decide +kernel

/-- § 8 Abs 3 (Grenze): Stichtag 1. Juni 2027, Frist bis 22. Juni 2027. -/
example : stimmverzeichnisFrist ⟨2027, 6, 1⟩ = ⟨2027, 6, 22⟩ := by
  decide +kernel
/-- § 18 Abs 3 mit Stichtag: vor dem 1. Juni 2011 keine Antwort. -/
example : zaehltAm ⟨2011, 1, 3⟩ ⟨2011, 5, 31⟩ = none ∧ zaehltAm ⟨2011, 1, 3⟩ ⟨2011, 6, 1⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.SbgVAVbG.Volksbegehren
