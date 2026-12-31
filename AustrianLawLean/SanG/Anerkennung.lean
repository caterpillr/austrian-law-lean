import AustrianLawLean.GesundheitsAnerkennung.Gemeinsam

/-!
# Anerkennung ausländischer Ausbildungen als Sanitäterin oder Sanitäter (§§ 18, 18a SanG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Sanitätergesetz (SanG), Gesetzesnummer `20001744`.
Dokumentnummern: § 18 (`NOR40179793`) (seit 18. 1. 2016), § 18a (`NOR40231551`) (seit 25. 3. 2021).

Zitate (am 31. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 18 Abs 5:** „Die Anerkennung ist an die Bedingung der erfolgreichen Absolvierung eines höchstens dreijährigen
  Anpassungslehrgangs oder einer Eignungsprüfung zu knüpfen“; „Die Wahl zwischen dem Anpassungslehrgang und der Eignungsprüfung
  steht dem Antragsteller zu.“
* **§ 18 Abs 9:** „Nachweise gemäß Z 3 und 4 dürfen bei ihrer Vorlage nicht älter als drei Monate sein.“
* **§ 18 Abs 11:** „Unterbleibt ein Antrag auf Fortsetzung des Verfahrens, ist das Anerkennungsverfahren nach Ablauf von zwei
  Jahren ab Einbringung des Aussetzungsantrags ohne weiteres Verfahren formlos einzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen nehmen den Tag des Antrags (`antrag`) und antworten `none` vor dem Beginn der modellierten Fassung:
§ 18 ab 18. 1. 2016 (§ 64 Abs 5, BGBl. I Nr. 8/2016), § 18a ab 25. 3. 2021 (laut Fassungsliste des RIS). Frühere Fassungen
sind nicht modelliert. Eine Übergangsregel für bei Beginn anhängige Verfahren wurde nicht gefunden.

## Lesarten

* **Flucht.** Für Asylberechtigte, subsidiär Schutzberechtigte und Vertriebene gilt neben diesem Gesetz § 8 AuBG
  (`GesundheitsAnerkennung.mitAubg`): Können sie Unterlagen wegen der Flucht nicht vorlegen, ist die Unvollständigkeit nur `offen`.
* **Gleichwertigkeit und Ausgleichsmaßnahme.** Abs 1 erteilt die Anerkennung, „sofern“ die Qualifikation gleichwertig ist;
  Abs 5 knüpft sie bei wesentlichen Unterschieden an einen Lehrgang oder eine Prüfung. Gelesen wird Abs 5 als Weg, der
  die Anerkennung trotz wesentlicher Unterschiede ermöglicht; die Eingabe `wesentlichVerschieden` schließt die durch
  Berufserfahrung erworbenen Kenntnisse schon ein („unter Berücksichtigung“).

## Rechtsprechung

Eine RIS-Abfrage nach dem Gesetzestitel ‚Sanitätergesetz‘ (VwGH, Verwaltungsgerichte, VfGH; 30. Dezember 2026) ergab keinen Rechtssatz zu diesem
Gesetz; die ordentlichen Gerichte wurden nicht abgefragt. Ein Rechtsprechungssatz fehlt daher.

## Nicht modelliert

* Ob die Ausbildung gleichwertig oder wesentlich verschieden ist: Wertung, Eingabe.
* @nicht-modelliert 20001744/p18/abs6: Gestalt und Bewertung des Anpassungslehrgangs.
* @nicht-modelliert 20001744/p18/abs7: Begriff der Eignungsprüfung.
* @nicht-modelliert 20001744/p18/abs8: Verordnungsermächtigung.
* @nicht-modelliert 20001744/p18/abs13: Amtshilfe.
* @nicht-modelliert 20001744/p18/abs10/satz3: Anwendung des § 6 Dienstleistungsgesetz.
* @nicht-modelliert 20001744/p18/abs11/satz1: Recht, die Aussetzung zu beantragen.
* @nicht-modelliert 20001744/p18/abs11/satz2: Fortsetzung auf Antrag.
* @nicht-modelliert 20001744/p18/abs12/satz2: Unterrichtung und Überprüfung der Meldung.
* @nicht-modelliert 20001744/p18a/abs2: Verweis; die Funktionen dieses Moduls gelten auch für den partiellen Zugang.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 18a SanG | `gesundheitsnachweis_drei_monate`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.SanG.Anerkennung

open AustrianLawLean.GesundheitsAnerkennung

/-- Beginn der Fassung des § 18 (§ 64 Abs 5 SanG, BGBl. I Nr. 8/2016). -/
def geltungsbeginn18 : Datum := ⟨2016, 1, 18⟩

/-- Beginn der Fassung des § 18a. -/
def geltungsbeginn18a : Datum := ⟨2021, 3, 25⟩

/-- § 18 Abs 1 und 5: Die Anerkennung wird erteilt; bei wesentlichem Unterschied unter der Bedingung eines höchstens
    dreijährigen Anpassungslehrgangs oder einer Eignungsprüfung. Annahme: Es liegt ein Qualifikationsnachweis aus dem EWR oder der
    Schweiz oder ein gleichgestellter vor.
    @key 20001744/p18/abs1
    @key 20001744/p18/abs5 -/
def ausgang (antrag : Datum) (wesentlichVerschieden : Wertung) : Option Ausgang :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag (anerkennungsAusgang wesentlichVerschieden)

/-- § 18 Abs 5 letzter Satz: Die Wahl zwischen Lehrgang und Prüfung steht immer der antragstellenden Person zu. -/
def wahlBeimAntragsteller (antrag : Datum) : Option Bool := Berufsanerkennung.abFassung geltungsbeginn18 antrag true

/-- § 18 Abs 5: Ein vorgeschriebener Anpassungslehrgang darf höchstens drei Jahre dauern. -/
def lehrgangZulaessigLang (antrag : Datum) (monate : Nat) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag (lehrgangsDauerInGrenze monate)

/-- § 18 Abs 2: Drittlanddiplom: Berechtigung in einem EWR-Staat oder der Schweiz und drei Jahre ausgeübte Tätigkeiten dort.
    @key 20001744/p18/abs2 -/
def drittlanddiplom (antrag : Datum) (berechtigtDort : Wertung) (monateBescheinigt : Nat) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag (drittlandGleichgestellt berechtigtDort monateBescheinigt)

/-- Die Nachweise des § 18 Abs 9. -/
structure Unterlagen where
  staatsangehoerigkeit : Bool
  qualifikation : Bool
  gesundheit : Bool
  vertrauenswuerdigkeit : Bool
  keineUntersagung : Bool
  wohnsitzOderZustellungsbevollmaechtigter : Bool

/-- § 18 Abs 9: Ändern sich während des Verfahrens Wohnsitz oder Zustellungsbevollmächtigter (`geaendert`), ist die Behörde umgehend zu
    benachrichtigen. `true`: es ist zu melden.
    @key 20001744/p18/abs9/s1/satz3 -/
def aenderungMelden (antrag : Datum) (geaendert : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag geaendert

/-- § 18 Abs 9: Alle sechs Nachweise sind vorgelegt.
    Daneben gilt für Flüchtlinge § 8 AuBG (`GesundheitsAnerkennung.mitAubg`).
    @key 20001744/p18/abs9
 -/
def unterlagenVollstaendig (antrag : Datum) (schutz : Schutz) (nichtBeibringbar : Wertung) (u : Unterlagen) :
    Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag
    (mitAubg antrag schutz nichtBeibringbar
      (Wertung.ofBool (u.staatsangehoerigkeit && u.qualifikation && u.gesundheit && u.vertrauenswuerdigkeit && u.keineUntersagung &&
        u.wohnsitzOderZustellungsbevollmaechtigter)))

/-- § 18 Abs 9: Die Nachweise zur Gesundheit (Z 3) und Vertrauenswürdigkeit (Z 4) sind bei der Vorlage nicht älter als drei
    Monate. -/
def nachweiseFrisch (antrag gesundheit vertrauen vorlage : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag (PsychThG.Anerkennung.nachweiseFrisch gesundheit vertrauen vorlage)

/-- § 18 Abs 10: Ist die Behörde am Tag `tag` noch in der Frist zur Empfangsbestätigung (ein Monat ab Eingang)?
    @key 20001744/p18/abs10/satz1 -/
def empfangsbestaetigungOffen (eingang tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18 eingang (bestaetigungsfrist eingang tag)

/-- § 18 Abs 10: Ist die Behörde am Tag `tag` noch in der Entscheidungsfrist (vier Monate ab den vollständigen Unterlagen)?
    @key 20001744/p18/abs10/satz2 -/
def entscheidungOffen (antrag vollstaendig tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag (entscheidungsfrist vollstaendig tag)

/-- § 18 Abs 11: Neue Nachweise mit dem Fortsetzungsantrag nach einer Aussetzung von mehr als sechs Monaten.
    @key 20001744/p18/abs11/satz3
    @key 20001744/p18/abs11/z1
    @key 20001744/p18/abs11/z2 -/
def neueNachweiseNoetig (antrag aussetzungsantrag fortsetzungsantrag : Datum) : Option Bool :=
  (Berufsanerkennung.abFassung geltungsbeginn18 antrag (neueNachweise aussetzungsantrag fortsetzungsantrag)).join

/-- § 18 Abs 11 letzter Satz: Ist das Verfahren am Tag `tag` einzustellen?
    @key 20001744/p18/abs11/s1 -/
def verfahrenEinzustellen (antrag aussetzungsantrag tag : Datum) (fortsetzungsantrag : Option Datum) : Option Wertung :=
  (Berufsanerkennung.abFassung geltungsbeginn18 antrag (einzustellen aussetzungsantrag tag fortsetzungsantrag)).join

/-- § 18 Abs 12: Ist die Meldung gefälschter Nachweise am Tag `tag` noch binnen drei Tagen ab der rechtskräftigen
    gerichtlichen Entscheidung?
    @key 20001744/p18/abs12/satz1 -/
def meldungOffen (antrag rechtskraft tag : Datum) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18 antrag (meldefrist rechtskraft tag)

/-- § 18a Abs 1: Partieller Zugang zu einer Tätigkeit als Sanitäter (nach Abs 2 gelten § 18 Abs 2 bis 13).
    @key 20001744/p18a/abs1 -/
def partiellerZugangZuGewaehren (antrag : Datum) (qualifiziertOhneEinschraenkung ganzeAusbildungNoetig trennbar
    keineZwingendenGruende : Wertung) : Option Wertung :=
  Berufsanerkennung.abFassung geltungsbeginn18a antrag
    (partiellerZugang qualifiziertOhneEinschraenkung ganzeAusbildungNoetig trennbar keineZwingendenGruende)

/-- § 18a Abs 3: Bezeichnung des Herkunftsstaats (gegebenenfalls zusätzlich die deutsche) und Information der Patienten und
    der Einrichtungen nach § 23.
    @key 20001744/p18a/abs3 -/
def partiellPflichtenErfuellt (antrag : Datum) (herkunftsbezeichnung deutscheErforderlich deutscheGefuehrt
    umfangInformiert : Bool) : Option Bool :=
  Berufsanerkennung.abFassung geltungsbeginn18a antrag
    (herkunftsbezeichnung && (!deutscheErforderlich || deutscheGefuehrt) && umfangInformiert)

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet nur die Definition): Die Wahl zwischen Anpassungslehrgang und Eignungsprüfung steht ab dem 18. 1. 2016 ohne Niveauvoraussetzung der
    antragstellenden Person zu (anders als bei der Musiktherapie, `MusThG.Anerkennung.wahlrecht`). -/
theorem wahlrecht_immer (antrag : Datum) (h : Datum.le geltungsbeginn18 antrag = true) :
    wahlBeimAntragsteller antrag = some true := by
  simp [wahlBeimAntragsteller, Berufsanerkennung.abFassung, h]

/-- Die Grenze von drei Monaten an einem Beispiel: Ein Gesundheitszeugnis, ausgestellt am
    4. 1. 2027, wahrt es am 4. 4. 2027 (Sonntag) die Grenze, am 5. 4. ist es `offen` (Verschiebung wegen des Sonntags), am
    6. 4. nicht mehr. -/
theorem gesundheitsnachweis_drei_monate :
    nachweiseFrisch ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ = some .ja ∧
    nachweiseFrisch ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = some .offen ∧
    nachweiseFrisch ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ = some .nein := by decide +kernel

example : wahlBeimAntragsteller ⟨2027, 1, 4⟩ = some true := wahlrecht_immer ⟨2027, 1, 4⟩ (by decide)
example : ausgang ⟨2027, 1, 4⟩ .ja = some .mitAusgleich ∧ ausgang ⟨2027, 1, 4⟩ .nein = some .anerkennen ∧
    ausgang ⟨2027, 1, 4⟩ .offen = some .offen ∧ ausgang ⟨2016, 1, 17⟩ .nein = none := by decide
example : lehrgangZulaessigLang ⟨2027, 1, 4⟩ 36 = some true ∧ lehrgangZulaessigLang ⟨2027, 1, 4⟩ 37 = some false := by
  decide
example : drittlanddiplom ⟨2027, 1, 4⟩ .ja 36 = some .ja ∧ drittlanddiplom ⟨2027, 1, 4⟩ .ja 35 = some .nein := by decide
example : aenderungMelden ⟨2027, 1, 4⟩ true = some true ∧ aenderungMelden ⟨2027, 1, 4⟩ false = some false ∧
    aenderungMelden ⟨2016, 1, 17⟩ true = none := by decide
example : unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .nein ⟨true, true, true, true, true, true⟩ = some .ja ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .keiner .ja ⟨true, false, true, true, true, true⟩ = some .nein ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .subsidiaer .ja ⟨true, false, true, true, true, true⟩ = some .offen ∧
    unterlagenVollstaendig ⟨2027, 1, 4⟩ .asylberechtigt .nein ⟨true, false, true, true, true, true⟩ = some .nein := by decide
example : empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein := by decide +kernel
example : entscheidungOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    entscheidungOffen ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = some .nein := by decide +kernel
example : neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = some false ∧
    neueNachweiseNoetig ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = some true := by decide +kernel
example : verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ none = some .nein ∧
    verfahrenEinzustellen ⟨2027, 1, 4⟩ ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ none = some .ja := by decide +kernel
example : meldungOffen ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 5⟩ = some .ja ∧
    meldungOffen ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 6⟩ = some .nein := by decide +kernel
example : partiellerZugangZuGewaehren ⟨2027, 1, 4⟩ .ja .ja .ja .ja = some .ja ∧
    partiellerZugangZuGewaehren ⟨2027, 1, 4⟩ .ja .nein .ja .ja = some .nein ∧
    partiellerZugangZuGewaehren ⟨2021, 3, 24⟩ .ja .ja .ja .ja = none := by decide
example : partiellPflichtenErfuellt ⟨2027, 1, 4⟩ true true false true = some false ∧
    partiellPflichtenErfuellt ⟨2027, 1, 4⟩ true false false true = some true := by decide

-- Erster Tag der Fassung des § 18.
example : aenderungMelden ⟨2016, 1, 18⟩ true = some true ∧
    unterlagenVollstaendig ⟨2016, 1, 18⟩ .keiner .nein ⟨true, true, true, true, true, true⟩ = some .ja := by decide

end AustrianLawLean.SanG.Anerkennung
