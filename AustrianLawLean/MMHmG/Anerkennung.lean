import AustrianLawLean.GesundheitsAnerkennung.Gemeinsam

/-!
# Anerkennung ausländischer Qualifikationen als medizinischer Masseur, Heilmasseur und für Lehraufgaben (§§ 10, 39, 40 MMHmG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Medizinischer Masseur- und Heilmasseurgesetz (MMHmG),
Gesetzesnummer `20002351`. Dokumentnummern: § 10 (`NOR40179781`), § 39 (`NOR40179784`), § 40 (`NOR40179785`) (jeweils seit 18. 1. 2016).

Zitate (am 31. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 10 Abs 5:** „Die Wahl zwischen dem Anpassungslehrgang und der Eignungsprüfung steht dem Antragsteller zu.“
* **§ 39 Abs 3:** „§ 10 Abs. 2 und 5 bis 13 ist anzuwenden.“
* **§ 40 Abs 1:** „Voraussetzung für eine Anerkennung ist eine Berufsberechtigung als Heilmasseur.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen nehmen den Tag des Antrags (`antrag`) und antworten `none` vor dem 18. 1. 2016 (§ 89 Abs 9 MMHmG, BGBl. I
Nr. 8/2016). Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Flucht.** Für Asylberechtigte, subsidiär Schutzberechtigte und Vertriebene gilt neben diesem Gesetz § 8 AuBG
  (`GesundheitsAnerkennung.mitAubg`): Können sie Unterlagen wegen der Flucht nicht vorlegen, ist die Unvollständigkeit nur `offen`.
* **Gleichwertigkeit und Ausgleichsmaßnahme.** § 10 Abs 1 erteilt die Anerkennung, „sofern“ die Qualifikation gleichwertig
  ist; Abs 5 ist als Weg gelesen, der sie trotz wesentlicher Unterschiede ermöglicht. `wesentlichVerschieden` schließt die
  durch Berufserfahrung erworbenen Kenntnisse schon ein.
* **Anwendung des § 10 auf Heilmasseure und Lehraufgaben.** § 39 Abs 3 und § 40 Abs 3 wenden § 10 Abs 2 und 5 bis 13 an.
  Wo § 10 vom „medizinischen Masseur“ spricht, ist im Modell der jeweilige Beruf gemeint.
* **Keine Gleichwertigkeit in § 39 Abs 1.** Anders als § 10 Abs 1 verlangt § 39 Abs 1 keine Gleichwertigkeit; die Regel über
  wesentliche Unterschiede (§ 10 Abs 5) gilt aber durch den Verweis. Beide Wege führen im Modell zum selben Ausgang.

## Rechtsprechung

Eine RIS-Abfrage nach dem Gesetzestitel ‚Medizinischer Masseur- und Heilmasseurgesetz‘ (VwGH, Verwaltungsgerichte, VfGH; 29. Dezember 2026) ergab keinen Rechtssatz zu diesem
Gesetz; die ordentlichen Gerichte wurden nicht abgefragt. Ein Rechtsprechungssatz fehlt daher.

## Nicht modelliert

* Ob die Ausbildung gleichwertig oder wesentlich verschieden ist: Wertung, Eingabe.
* @nicht-modelliert 20002351/p10/abs7: Begriff der Eignungsprüfung.
* @nicht-modelliert 20002351/p10/abs8: Verordnungsermächtigung.
* @nicht-modelliert 20002351/p10/abs13: Amtshilfe.
* @nicht-modelliert 20002351/p10/abs10/satz3: Anwendung des § 6 Dienstleistungsgesetz.
* @nicht-modelliert 20002351/p10/abs11/satz1: Recht, die Aussetzung zu beantragen.
* @nicht-modelliert 20002351/p10/abs11/satz2: Fortsetzung auf Antrag.
* @nicht-modelliert 20002351/p10/abs12/satz2: Unterrichtung und Überprüfung der Meldung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 39, 40 MMHmG | `lehraufgaben_nur_als_heilmasseur`, `aufsicht_nur_qualifiziert`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.MMHmG.Anerkennung

open AustrianLawLean.GesundheitsAnerkennung

/-- Beginn der Fassung der §§ 10, 39 und 40 (§ 89 Abs 9 MMHmG). -/
def geltungsbeginn : Datum := ⟨2016, 1, 18⟩

/-- Wessen Qualifikation anerkannt werden soll. -/
inductive Beruf where
  | medizinischerMasseur
  | heilmasseur
  | lehraufgaben
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 5, § 39 Abs 1 und 3, § 40 Abs 1 und 3: Ausgang des Antrags. Für Lehraufgaben ist eine Berufsberechtigung
    als Heilmasseur Voraussetzung; fehlt sie, ist der Antrag nicht anzuerkennen (`none` im inneren `Option`). Annahme: Es liegt ein
    Qualifikationsnachweis aus dem EWR oder der Schweiz oder ein gleichgestellter vor.
    @key 20002351/p10/abs1
    @key 20002351/p10/abs5
    @key 20002351/p39/abs1
    @key 20002351/p39/abs3
    @key 20002351/p40/abs1
    @key 20002351/p40/abs3 -/
def ausgang (beruf : Beruf) (antrag : Datum) (heilmasseurBerechtigt : Bool) (wesentlichVerschieden : Wertung) :
    Option (Option Ausgang) :=
  Berufsanerkennung.abFassung geltungsbeginn antrag
    (match beruf with
      | .lehraufgaben => if heilmasseurBerechtigt then some (anerkennungsAusgang wesentlichVerschieden) else none
      | _ => some (anerkennungsAusgang wesentlichVerschieden))

/-- § 10 Abs 5 letzter Satz (§ 39 Abs 3, § 40 Abs 3): Die Wahl zwischen Lehrgang und Prüfung steht der antragstellenden
    Person zu. -/
def wahlBeimAntragsteller (antrag : Datum) : Option Bool := Berufsanerkennung.abFassung geltungsbeginn antrag true

/-- § 10 Abs 2: Drittlanddiplom: Berechtigung in einem EWR-Staat oder der Schweiz und drei Jahre ausgeübter Beruf dort.
    @key 20002351/p10/abs2 -/
def drittlanddiplom (antrag : Datum) (berechtigtDort : Wertung) (monateBescheinigt : Nat) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn antrag (drittlandGleichgestellt berechtigtDort monateBescheinigt)

/-- § 10 Abs 5: Ein Anpassungslehrgang darf höchstens drei Jahre dauern. -/
def lehrgangZulaessigLang (antrag : Datum) (monate : Nat) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn antrag (lehrgangsDauerInGrenze monate)

/-- Wer den Anpassungslehrgang verantwortet (§ 10 Abs 6). -/
inductive Aufsicht where
  | qualifizierterHeilmasseur
  | physiotherapeutischerDienst
  | qualifizierterArzt
  | sonstige
  deriving DecidableEq, Repr

/-- § 10 Abs 6: Berufsausübung in Österreich unter der Verantwortung eines qualifizierten Heilmasseurs, eines Angehörigen des
    physiotherapeutischen Dienstes oder eines entsprechend qualifizierten Arztes; bei fachlicher Erforderlichkeit mit
    Zusatzausbildung; bewertet.
    @key 20002351/p10/abs6 -/
def lehrgangOrdnungsgemaess (antrag : Datum) (aufsicht : Aufsicht) (inOesterreich zusatzausbildungErforderlich
    zusatzausbildungDabei bewertet : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn antrag
    (inOesterreich && aufsicht != .sonstige && (!zusatzausbildungErforderlich || zusatzausbildungDabei) && bewertet)

/-- Die Nachweise des § 10 Abs 9. -/
structure Unterlagen where
  staatsangehoerigkeit : Bool
  qualifikation : Bool
  gesundheit : Bool
  vertrauenswuerdigkeit : Bool
  keineUntersagung : Bool
  wohnsitzOderZustellungsbevollmaechtigter : Bool

/-- § 10 Abs 9: Ändern sich während des Verfahrens Wohnsitz oder Zustellungsbevollmächtigter (`geaendert`), ist die Behörde umgehend zu
    benachrichtigen. `true`: es ist zu melden.
    @key 20002351/p10/abs9/s1/satz3 -/
def aenderungMelden (antrag : Datum) (geaendert : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn antrag geaendert

/-- § 10 Abs 9: Alle sechs Nachweise sind vorgelegt.
    Daneben gilt für Flüchtlinge § 8 AuBG (`GesundheitsAnerkennung.mitAubg`).
    @key 20002351/p10/abs9
 -/
def unterlagenVollstaendig (antrag : Datum) (schutz : Schutz) (nichtBeibringbar : Wertung) (u : Unterlagen) :
    Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn antrag
    (mitAubg antrag schutz nichtBeibringbar
      (Wertung.ofBool (u.staatsangehoerigkeit && u.qualifikation && u.gesundheit && u.vertrauenswuerdigkeit && u.keineUntersagung &&
        u.wohnsitzOderZustellungsbevollmaechtigter)))

/-- § 10 Abs 9: Nachweise nach Z 3 und 4 sind bei der Vorlage nicht älter als drei Monate. -/
def nachweiseFrisch (antrag gesundheit vertrauen vorlage : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn antrag (PsychThG.Anerkennung.nachweiseFrisch gesundheit vertrauen vorlage)

/-- § 10 Abs 10: Empfangsbestätigung binnen eines Monats ab Eingang.
    @key 20002351/p10/abs10/satz1 -/
def empfangsbestaetigungOffen (eingang tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn eingang (bestaetigungsfrist eingang tag)

/-- § 10 Abs 10: Entscheidung binnen vier Monaten ab den vollständigen Unterlagen.
    @key 20002351/p10/abs10/satz2 -/
def entscheidungOffen (antrag vollstaendig tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn antrag (entscheidungsfrist vollstaendig tag)

/-- § 10 Abs 11: Neue Nachweise mit dem Fortsetzungsantrag nach einer Aussetzung von mehr als sechs Monaten.
    @key 20002351/p10/abs11/satz3
    @key 20002351/p10/abs11/z1
    @key 20002351/p10/abs11/z2 -/
def neueNachweiseNoetig (antrag aussetzungsantrag fortsetzungsantrag : Datum) : Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn antrag (neueNachweise aussetzungsantrag fortsetzungsantrag)).join

/-- § 10 Abs 11 letzter Satz: Ist das Verfahren am Tag `tag` einzustellen?
    @key 20002351/p10/abs11/s1 -/
def verfahrenEinzustellen (antrag aussetzungsantrag tag : Datum) (fortsetzungsantrag : Option Datum) : Option Wertung :=
  (Berufsanerkennung.abFassung geltungsbeginn antrag (einzustellen aussetzungsantrag tag fortsetzungsantrag)).join

/-- § 10 Abs 12: Meldung gefälschter Nachweise binnen drei Tagen ab der rechtskräftigen gerichtlichen Entscheidung.
    @key 20002351/p10/abs12/satz1 -/
def meldungOffen (antrag rechtskraft tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn antrag (meldefrist rechtskraft tag)

/-! ## Sätze -/

example : wahlBeimAntragsteller ⟨2027, 1, 4⟩ = some true ∧ wahlBeimAntragsteller ⟨2016, 1, 17⟩ = none := by decide

/-- Ohne Berufsberechtigung als Heilmasseur wird die ausländische Lehraufgabenqualifikation nicht anerkannt, gleich wie die
    Ausbildung beschaffen ist. -/
theorem lehraufgaben_nur_als_heilmasseur (antrag : Datum) (h : Datum.le geltungsbeginn antrag = true) (w : Wertung) :
    ausgang .lehraufgaben antrag false w = some none := by
  simp [ausgang, Berufsanerkennung.abFassung, h]

/-- Andere als die in § 10 Abs 6 genannten Personen können den Anpassungslehrgang nicht verantworten. -/
theorem aufsicht_nur_qualifiziert (antrag : Datum) (h : Datum.le geltungsbeginn antrag = true) (o e d b : Bool) :
    lehrgangOrdnungsgemaess antrag .sonstige o e d b = some false := by
  simp [lehrgangOrdnungsgemaess, Berufsanerkennung.abFassung, h]

example : ausgang .medizinischerMasseur ⟨2027, 1, 4⟩ false .ja = some (some .mitAusgleich) ∧
    ausgang .heilmasseur ⟨2027, 1, 4⟩ false .nein = some (some .anerkennen) ∧
    ausgang .lehraufgaben ⟨2027, 1, 4⟩ true .offen = some (some .offen) ∧
    ausgang .heilmasseur ⟨2016, 1, 17⟩ false .nein = none := by decide
example : ausgang .lehraufgaben ⟨2027, 1, 4⟩ false .nein = some none :=
  lehraufgaben_nur_als_heilmasseur ⟨2027, 1, 4⟩ (by decide) .nein
example : drittlanddiplom ⟨2027, 1, 4⟩ .ja 36 = some .ja ∧ drittlanddiplom ⟨2027, 1, 4⟩ .nein 36 = some .nein := by decide
example : lehrgangZulaessigLang ⟨2027, 1, 4⟩ 36 = some true ∧ lehrgangZulaessigLang ⟨2027, 1, 4⟩ 37 = some false := by
  decide
example : lehrgangOrdnungsgemaess ⟨2027, 1, 4⟩ .physiotherapeutischerDienst true false false true = some true ∧
    lehrgangOrdnungsgemaess ⟨2027, 1, 4⟩ .qualifizierterArzt true true false true = some false := by decide
example : aenderungMelden ⟨2027, 1, 4⟩ true = some true ∧ aenderungMelden ⟨2027, 1, 4⟩ false = some false ∧
    aenderungMelden ⟨2016, 1, 17⟩ true = none := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein ⟨true, true, true, true, true, true⟩ = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .ja ⟨true, true, true, true, true, false⟩ = some .nein ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .subsidiaer .ja ⟨true, true, true, true, true, false⟩ = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .asylberechtigt .nein ⟨true, true, true, true, true, false⟩ = some .nein := by decide
example : nachweiseFrisch ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ = some .ja := by decide +kernel
example : empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein := by decide +kernel
example : entscheidungOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    entscheidungOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = some .nein := by decide +kernel
example : neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = some false ∧
    neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = some true := by decide +kernel
example : verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ none = some .ja ∧
    verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ none = some .nein := by decide +kernel
example : meldungOffen ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 5⟩ = some .ja ∧
    meldungOffen ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 6⟩ = some .nein := by decide +kernel

example : lehrgangOrdnungsgemaess ⟨2027, 1, 4⟩ .sonstige true false false true = some false :=
  aufsicht_nur_qualifiziert ⟨2027, 1, 4⟩ (by decide) true false false true

end AustrianLawLean.MMHmG.Anerkennung
