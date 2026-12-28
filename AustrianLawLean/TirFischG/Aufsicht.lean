import AustrianLawLean.TirFischG.Pacht

/-!
# Tiroler Fischereigesetz 2020: Fischereiaufsicht und Fischereischutzorgane (§§ 39 bis 41, 43)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 39 (`LTI40050115`), § 40 (`LTI40045346`), § 41
(`LTI40046287`), § 43 (`LTI40045349`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 39 Abs 2:** Aufsichtsorgan darf nur werden, wer volljährig ist, „die österreichische Staatsbürgerschaft“ besitzt, „im
  Besitz einer gültigen Tiroler Fischerkarte“ ist, „über Kenntnisse in Erster Hilfe“ verfügt, geeignet und verlässlich ist,
  fachlich geeignet ist und den Fischereischutz „regelmäßig, dauernd und ausreichend ausüben“ kann.
* **§ 39 Abs 3 lit c:** Nicht verlässlich ist, wer wegen einer mit mehr als einjähriger Freiheitsstrafe bedrohten vorsätzlichen
  Handlung oder bestimmter anderer Straftaten rechtskräftig verurteilt wurde, „es sei denn, dass die Verurteilung getilgt ist“
  oder der Auskunftsbeschränkung unterliegt.
* **§ 40 Abs 1:** Die Bestellung ist „binnen einer Woche schriftlich anzuzeigen“; ohne Versagung binnen „vier Wochen nach dem
  Einlangen der vollständigen Unterlagen“ gilt sie als bestätigt.
* **§ 43 Abs 1 lit b:** Bei „dringendem Verdacht einer schwerwiegenden Übertretung“ darf das Organ die Person vom
  Fischereirevier verweisen.

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1). § 39 lautete bis 31. Dezember 2023 anders, aber nur bei den Registerabfragen (abgerufen zum
1. Juni 2023). § 41 wurde mit 25. August 2021 sprachlich geändert. Alte Aufsichtsorgane und Beauftragte gelten nach § 65
Abs 13 und 14 als bestellt (nicht modelliert); Abs 12 lässt frühere Tätigkeit als Nachweis der Eignung zu (`altNachweis`).

## Rechtsprechung

Zu §§ 39 bis 41 und 43 ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG,
Justiz zu ‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Getilgte Verurteilung schadet nicht (`getilgt_schadet_nicht`).**
* **Nur die dringende schwerwiegende Übertretung erlaubt die Verweisung (`verweisung_nur_schwerwiegend`).**
* **§ 39 Abs 2 lit b verlangt die österreichische Staatsbürgerschaft (`ohne_staatsbuergerschaft_nicht`);** ob Unionsrecht anderes
  verlangt, ist hier nicht geprüft.

## Annahmen und Lesarten

* **Lit c, Delikte:** Ob die Verurteilung unter lit c fällt (Strafdrohung oder Rechtsgut), ist Eingabe.
* **Drei Jahre** wie in `inDreiJahren`.
* **Eine Woche** endet am selben Wochentag (§ 32 Abs 2 AVG); ein Ende am Wochenende ist offen (`fristGewahrt`).

Die Funktionen ohne Datum (§ 43) beschreiben nur das geltende Recht.

## Nicht modelliert

* § 39 Abs 1 (Pflicht zur Bestellung, gemeinsames Organ), Abs 5 (Selbstausübung), Abs 6 und 7; § 40 Abs 2 bis 4 und 6; § 41 (Beauftragte); § 43 Abs 2 bis 6.
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 39, 40, 43 (Aufsichtsorgan: Eignung, Bestätigung, Befugnisse) | `getilgt_schadet_nicht`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Person, die zum Aufsichtsorgan bestellt werden soll. -/
structure Aufsichtsbewerber where
  geburt : Datum
  oesterreicher : Bool
  tirolerKarte : Bool
  ersteHilfe : Bool
  /-- geistige und körperliche Eignung. -/
  geeignet : Wertung
  /-- Prüfung nach § 42 oder anerkannte Ausbildung (§ 39 Abs 4). -/
  pruefung : Bool
  /-- Nachweis der Eignung durch frühere Tätigkeit oder Prüfung (§ 65 Abs 12). -/
  altNachweis : Bool
  regelmaessig : Wertung
  /-- Bestrafung nach Abs 3 lit a. -/
  strafe : Option Bestrafung
  /-- Rechtskraft einer Auflösung nach § 14. -/
  aufloesung : Option Datum
  /-- rechtskräftige Verurteilung nach Abs 3 lit c. -/
  verurteiltLitC : Bool
  getilgtOderBeschraenkt : Bool

/-- § 39 Abs 3 lit a bis c. -/
def aufsichtUnzuverlaessig (p : Aufsichtsbewerber) (tag : Datum) : Wertung :=
  (unzuverlaessig p.strafe p.aufloesung tag).oder (if p.verurteiltLitC && !p.getilgtOderBeschraenkt then ja else nein)

/-- § 39 Abs 2 lit a bis g. -/
def aufsichtVoraussetzungen (p : Aufsichtsbewerber) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten tag then none
  else some <|
    if Datum.vollendetAmAnfang p.geburt tag 18 && p.oesterreicher && p.tirolerKarte && p.ersteHilfe && (p.pruefung || p.altNachweis) then
      p.geeignet.und (p.regelmaessig.und (aufsichtUnzuverlaessig p tag).nicht)
    else nein

def musterOrgan : Aufsichtsbewerber :=
  { geburt := ⟨1980, 1, 1⟩, oesterreicher := true, tirolerKarte := true, ersteHilfe := true, geeignet := ja, pruefung := true, altNachweis := false,
    regelmaessig := ja, strafe := none, aufloesung := none, verurteiltLitC := false, getilgtOderBeschraenkt := false }

theorem getilgt_schadet_nicht :
    aufsichtVoraussetzungen { musterOrgan with verurteiltLitC := true, getilgtOderBeschraenkt := true } ⟨2026, 6, 1⟩ = some ja ∧
    aufsichtVoraussetzungen { musterOrgan with verurteiltLitC := true } ⟨2026, 6, 1⟩ = some nein := by decide +kernel

/-- Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem ohne_staatsbuergerschaft_nicht (p : Aufsichtsbewerber) (tag : Datum) (h : p.oesterreicher = false)
    (ht : vorInkrafttreten tag = false) : aufsichtVoraussetzungen p tag = some nein := by
  simp [aufsichtVoraussetzungen, ht, h]

example : aufsichtVoraussetzungen { musterOrgan with oesterreicher := false } ⟨2026, 6, 1⟩ = some nein :=
  ohne_staatsbuergerschaft_nicht _ _ rfl (by decide +kernel)
example : aufsichtVoraussetzungen musterOrgan ⟨2026, 6, 1⟩ = some ja := by decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with geburt := ⟨2008, 6, 2⟩ } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with ersteHilfe := false } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with tirolerKarte := false } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with pruefung := false } ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with pruefung := false, altNachweis := true } ⟨2026, 6, 1⟩ = some ja := by
  decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with geeignet := offen } ⟨2026, 6, 1⟩ = some offen := by decide +kernel
example : aufsichtVoraussetzungen { musterOrgan with strafe := some ⟨⟨2025, 1, 1⟩, ja, false⟩ } ⟨2026, 6, 1⟩ =
    some nein := by decide +kernel
example : aufsichtVoraussetzungen musterOrgan ⟨2020, 6, 1⟩ = none := by decide +kernel

/-- § 40 Abs 1 Satz 1: Anzeige binnen einer Woche nach der Bestellung. -/
def bestellungsAnzeige (bestellung eingang : Datum) : Option Wertung :=
  if vorInkrafttreten bestellung then none else some (fristGewahrt (bestellung.plusTage 7) eingang)

example : bestellungsAnzeige ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = some ja := by decide +kernel
example : bestellungsAnzeige ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = some nein := by decide +kernel
/-- Bestellung am Samstag, 6. Juni: Ende Samstag, 13. Juni. -/
example : bestellungsAnzeige ⟨2026, 6, 6⟩ ⟨2026, 6, 15⟩ = some offen := by decide +kernel

/-- § 40 Abs 1 Satz 3 und 4: Versagung nur bei fehlender Voraussetzung, mangels Verlässlichkeit nicht, wenn außer
Verhältnis. -/
def aufsichtVersagungZulaessig (andereVoraussetzungenErfuellt unzuverl unverhaeltnis : Wertung) : Wertung :=
  versagungZulaessig andereVoraussetzungenErfuellt unzuverl unverhaeltnis

/-- § 40 Abs 1 letzter Satz. -/
def organGiltBestaetigt (vollstaendig : Datum) (versagung : Option Datum) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten vollstaendig then none else some (fiktion (vollstaendig.plusTage 28) versagung tag)

example : organGiltBestaetigt ⟨2026, 6, 1⟩ none ⟨2026, 6, 30⟩ = some ja := by decide +kernel
example : organGiltBestaetigt ⟨2026, 6, 1⟩ (some ⟨2026, 6, 15⟩) ⟨2026, 6, 30⟩ = some nein := by decide +kernel
example : aufsichtVersagungZulaessig nein ja ja = ja := by decide

/-- § 40 Abs 5 lit a bis c. -/
def organWiderruf (nachtraeglich : Wertung) (bestellungWiderrufenOderZurueckgelegt pachtendeOhneNeubestellung : Bool) :
    Wertung :=
  nachtraeglich.oder (if bestellungWiderrufenOderZurueckgelegt || pachtendeOhneNeubestellung then ja else nein)

example : organWiderruf nein false false = nein := by decide
example : organWiderruf nein false true = ja := by decide
example : organWiderruf offen false false = offen := by decide

/-- § 43 Abs 1: Wen das Fischereischutzorgan antrifft. -/
structure Antreffen where
  /-- übt den Fischfang im Revier aus, hat ihn unmittelbar vorher ausgeübt oder führt Gerät mit (lit a). -/
  beimFischfang : Bool
  dringenderVerdacht : Bool
  schwerwiegend : Bool
  verdacht : Bool

/-- § 43 Abs 1 lit a: anhalten und Unterlagen verlangen. -/
def darfKontrollieren (a : Antreffen) : Bool := a.beimFischfang

/-- § 43 Abs 1 lit a und b: anhalten darf das Organ beim Fischfang oder bei dringendem Verdacht. -/
def darfAnhalten (a : Antreffen) : Bool := a.beimFischfang || a.dringenderVerdacht

/-- § 43 Abs 1 lit b erster Halbsatz: Identitätsnachweis und Einstellung des Fischfangs verlangen. -/
def darfZurEinstellungAuffordern (a : Antreffen) : Bool := a.dringenderVerdacht

/-- § 43 Abs 1 lit b zweiter Halbsatz: vom Revier verweisen. -/
def darfVerweisen (a : Antreffen) : Bool := a.dringenderVerdacht && a.schwerwiegend

/-- § 43 Abs 1 lit c: vorläufig beschlagnahmen und untersuchen. -/
def darfBeschlagnahmen (a : Antreffen) : Bool := a.verdacht || a.dringenderVerdacht

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem verweisung_nur_schwerwiegend (a : Antreffen) (h : darfVerweisen a = true) :
    a.schwerwiegend = true ∧ darfAnhalten a = true := by
  simp only [darfVerweisen, Bool.and_eq_true] at h
  exact ⟨h.2, by simp [darfAnhalten, h.1]⟩

example : darfVerweisen ⟨true, true, true, true⟩ = true := by decide
example : darfVerweisen ⟨true, true, false, true⟩ = false := by decide
example : darfAnhalten ⟨false, false, true, true⟩ = false := by decide
example : darfAnhalten ⟨true, false, false, false⟩ = true ∧ darfZurEinstellungAuffordern ⟨true, false, false, false⟩ = false := by
  decide
example : darfKontrollieren ⟨true, false, false, false⟩ = true := by decide
example : darfBeschlagnahmen ⟨false, false, false, true⟩ = true := by decide
example : darfBeschlagnahmen ⟨true, false, false, false⟩ = false := by decide
example : darfBeschlagnahmen ⟨true, true, false, false⟩ = true := by decide
example : (verweisung_nur_schwerwiegend ⟨true, true, true, true⟩ (by decide)).1 = rfl := rfl

end AustrianLawLean.TirFischG
