import AustrianLawLean.Berufsanerkennung.Fristen

/-!
# Berufsanerkennung: partieller Berufszugang und Europäischer Berufsausweis (gemeinsame Bausteine)

Gemeinsam für das Vorarlberger Landes-Dienstleistungs- und Berufsrechtsgesetz (`VbgLDBG`) und das Tiroler
EU-Berufsangelegenheiten-Gesetz (`TirEUBAG`): die Voraussetzungen des partiellen Berufszugangs, der Ausgang eines Antrags auf
den Europäischen Berufsausweis und die kurzen Fristen (Tage, eine Woche, drei Wochen). Die Fassung, die Stichtage und die
Abweichungen jedes Gesetzes stehen in dessen Modul.

## Lesarten

* **Ausweis bei gemeinsamem Ausbildungsrahmen** (Vorarlberg; Tirol hat eigene Bedingungen in `TirEUBAG.Berufsausweis`). Steht fest, dass die Voraussetzungen der Anerkennung erfüllt sind, wird
  der Ausweis ausgestellt, auch wenn offen ist, ob die Ausbildung einem gemeinsamen Rahmen entspricht: Beide Wege
  führen zur Ausstellung.
* **Drei Wochen.** „innerhalb von drei Wochen nach dem Ablauf der“ Frist: Das Modell zählt 21 Tage ab dem Ende der
  Vorfrist. Ob schon die Vorfrist auf den nächsten Werktag rückt, sagt kein Satz ausdrücklich; gerechnet werden beide
  Lagen, sind sie verschieden, ist die Antwort `offen`.
* **Tagesfristen der Behörde.** Ob eine Frist von drei Tagen für eine Meldung an einem Samstag, Sonntag oder Feiertag
  auf den nächsten Werktag rückt, ist nicht belegt (es ist keine Frist eines Verfahrens nach dem AVG); der Tag dazwischen
  ist `offen` (`Grundlagen.GrundverkehrFrist.behoerdenfrist`).

## Geltungsbeginn

Die Bausteine haben keine eigene Fassung. Jedes Gesetzesmodul prüft seinen Stichtag selbst.

Dieser Baustein trägt keine Stellenschlüssel: Sie stehen in den Ländermodulen, die ihn verwenden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Berufsanerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (spaetestesEnde behoerdenfrist)

/-- Partieller Berufszugang: alle Voraussetzungen der lit a bis c (`qualifiziert`: im Herkunftsstaat fachlich voll
    qualifiziert; `vollerAusgleichNoetig`: die Unterschiede sind so groß, dass ein Ausgleich der ganzen Ausbildung
    entspräche; `trennbar`: die Tätigkeit ist objektiv trennbar) und keine Verweigerung aus zwingenden Gründen des
    Allgemeininteresses (`zwingenderGrund`, denen anderweitig nicht ausreichend Rechnung getragen werden kann). -/
def partiellerZugang (qualifiziert vollerAusgleichNoetig trennbar zwingenderGrund : Wertung) : Wertung :=
  Wertung.und (Wertung.und qualifiziert (Wertung.und vollerAusgleichNoetig trennbar)) zwingenderGrund.nicht

/-- Ausgang eines Antrags auf den Europäischen Berufsausweis. -/
inductive Ausweisfolge where
  /-- Der Ausweis ist auszustellen. -/
  | ausstellen
  /-- Die Ausbildung ist unter der Bedingung einer Ausgleichsmaßnahme anzuerkennen. -/
  | anerkennenMitAuflage
  /-- Es ist nach den Vorschriften über den Beruf vorzugehen. -/
  | nachBerufsvorschriften
  /-- Der wesentliche Unterschied ist mit Bescheid festzustellen, eine Eignungsprüfung zu ermöglichen. -/
  | unterschiedFeststellen
  /-- Der Antrag ist abzuweisen. -/
  | abweisen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ausweis zum Nachweis der Qualifikation (Niederlassung), wenn die Behörde prüfen kann: bei gemeinsamem
    Ausbildungsrahmen (`rahmen`) oder erfüllten Anerkennungsvoraussetzungen (`erfuellt`) ausstellen, sonst unter Auflage
    anerkennen. -/
def ausweisNiederlassung (rahmen erfuellt : Wertung) : Ausweisfolge :=
  match Wertung.oder rahmen erfuellt, rahmen, erfuellt with
  | .ja, _, _ => .ausstellen
  | _, .nein, .nein => .anerkennenMitAuflage
  | _, _, _ => .offen

/-- Ausweis für vorübergehende Dienstleistungen in Berufen der öffentlichen Gesundheit oder Sicherheit: bei
    gemeinsamem Ausbildungsrahmen (`rahmen`) oder Berechtigung ohne Ausgleichsmaßnahme (`ohneAusgleich`) ausstellen,
    sonst nach den Vorschriften über den Beruf vorgehen. -/
def ausweisDienstleistung (rahmen ohneAusgleich : Wertung) : Ausweisfolge :=
  match Wertung.oder rahmen ohneAusgleich, rahmen, ohneAusgleich with
  | .ja, _, _ => .ausstellen
  | _, .nein, .nein => .nachBerufsvorschriften
  | _, _, _ => .offen

/-- Begründete Zweifel: Wird dem Ersuchen an den Herkunftsstaat nicht entsprochen (`ersuchenUnerfuellt`) und kann
    anderweitig nicht festgestellt werden, ob die Voraussetzungen vorliegen (`feststellbar` = `nein`), ist abzuweisen.
    Sonst gilt `folge`. -/
def nachErsuchen (ersuchenUnerfuellt : Bool) (feststellbar : Wertung) (folge : Ausweisfolge) : Ausweisfolge :=
  if ersuchenUnerfuellt then
    match feststellbar with
    | .nein => .abweisen
    | .ja => folge
    | .offen => if folge = .abweisen then .abweisen else .offen
  else folge

/-- Ist die Handlung am Tag `tag` noch in der Frist von drei Wochen nach Ablauf der Vorfrist, die am Tag `vorfristEnde`
    (rechnerisch) endet? Gerechnet mit dem rechnerischen und dem auf den Werktag gerückten Ende der Vorfrist. -/
def dreiWochenNach (vorfristEnde tag : Datum) : Wertung :=
  let frueh := verfahrensfrist vorfristEnde (vorfristEnde.plusTage 21) tag
  let spaet := verfahrensfrist (spaetestesEnde vorfristEnde) ((spaetestesEnde vorfristEnde).plusTage 21) tag
  if frueh = spaet then frueh else .offen

/-- Ist die Frist von drei Tagen ab `ereignis` (Entscheidung, Aufhebung) am Tag `tag` noch offen? -/
def dreiTage (ereignis tag : Datum) : Wertung :=
  behoerdenfrist ereignis (ereignis.plusTage 3) tag

/-! ## Sätze -/

/-- Ein fehlendes Merkmal schließt den partiellen Zugang aus, auch wenn die übrigen offen sind. -/
theorem partiell_nicht_trennbar (q v z : Wertung) : partiellerZugang q v .nein z = .nein := by
  cases q <;> cases v <;> cases z <;> rfl

example : partiellerZugang .offen .ja .nein .offen = .nein :=
  partiell_nicht_trennbar .offen .ja .offen

/-- Zwingende Gründe des Allgemeininteresses verweigern den Zugang trotz aller Voraussetzungen. -/
theorem partiell_zwingender_grund (q v t : Wertung) : partiellerZugang q v t .ja = .nein := by
  cases q <;> cases v <;> cases t <;> rfl

example : partiellerZugang .ja .ja .ja .ja = .nein := partiell_zwingender_grund .ja .ja .ja

/-- Stehen alle Merkmale fest, ist der Zugang anzuerkennen. -/
example : partiellerZugang .ja .ja .ja .nein = .ja ∧ partiellerZugang .ja .nein .ja .nein = .nein ∧
    partiellerZugang .ja .ja .ja .offen = .offen := by decide

/-- Ausgestellt wird genau dann, wenn der Rahmen oder die Voraussetzungen feststehen. -/
theorem ausweis_ausstellen_gdw (r e : Wertung) :
    ausweisNiederlassung r e = .ausstellen ↔ r = .ja ∨ e = .ja := by
  cases r <;> cases e <;> simp [ausweisNiederlassung, Wertung.oder]

example : ausweisNiederlassung .offen .ja = .ausstellen :=
  (ausweis_ausstellen_gdw .offen .ja).mpr (Or.inr rfl)

/-- Jeder Ausgang kommt vor. -/
example : ausweisNiederlassung .nein .nein = .anerkennenMitAuflage ∧ ausweisNiederlassung .offen .nein = .offen ∧
    ausweisDienstleistung .nein .nein = .nachBerufsvorschriften ∧ ausweisDienstleistung .ja .nein = .ausstellen ∧
    ausweisDienstleistung .nein .offen = .offen ∧
    nachErsuchen true .nein .ausstellen = .abweisen ∧ nachErsuchen true .ja .ausstellen = .ausstellen ∧
    nachErsuchen true .offen .ausstellen = .offen ∧ nachErsuchen false .nein .ausstellen = .ausstellen := by decide

/-- Drei Wochen nach dem 9. März 2026 (Montag) ist der 30. März der letzte Tag; danach ist es verspätet. Endet die
    Vorfrist am 6. Jänner 2027 (Feiertag, Mittwoch), endet die Frist am 27. oder am 28. Jänner: Der 28. ist `offen`. -/
example : dreiWochenNach ⟨2026, 3, 9⟩ ⟨2026, 3, 30⟩ = .ja ∧ dreiWochenNach ⟨2026, 3, 9⟩ ⟨2026, 3, 31⟩ = .nein ∧
    dreiWochenNach ⟨2027, 1, 6⟩ ⟨2027, 1, 27⟩ = .ja ∧ dreiWochenNach ⟨2027, 1, 6⟩ ⟨2027, 1, 28⟩ = .offen ∧
    dreiWochenNach ⟨2027, 1, 6⟩ ⟨2027, 1, 29⟩ = .nein := by
  decide +kernel

/-- Drei Tage nach einer Entscheidung am Montag, dem 9. März 2026: bis Donnerstag, den 12. März; nach einer Entscheidung am
    Donnerstag, dem 12. März, bleibt nach dem Sonntag (15. März) der Montag `offen`. -/
example : dreiTage ⟨2026, 3, 9⟩ ⟨2026, 3, 12⟩ = .ja ∧ dreiTage ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = .nein ∧
    dreiTage ⟨2026, 3, 12⟩ ⟨2026, 3, 16⟩ = .offen ∧ dreiTage ⟨2026, 3, 12⟩ ⟨2026, 3, 17⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Berufsanerkennung
