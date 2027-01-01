import AustrianLawLean.AVG.Fristen
import AustrianLawLean.IWG.Gemeinsam
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Informationsweiterverwendungsgesetz 2022 (WIWG 2022): Ersuchen, Bearbeitungsfrist, Formate

Keine Rechtsauskunft. Siehe README.

Zitate (RIS, Landesrecht Wien, Gesetzesnummer 20000660; Wortlaut in Kraft am 1. Jänner 2027):

* § 6 Abs 3 Satz 1 (`LWI40015360`): „binnen vier Wochen nach Einlangen des Ersuchens zu bearbeiten“.
* § 6 Abs 5 Satz 1 (`LWI40015360`): „kann die in Abs. 3 genannte Frist um vier Wochen verlängert werden“.
* § 6 Abs 5 Satz 2 (`LWI40015360`): „spätestens jedoch innerhalb von drei Wochen nach Einlangen des Ersuchens“.
* § 7 Abs 6 Satz 1 (`LWI40015361`): „mindestens zwei Monate“ vor dem „Umstellungstermin“.
* § 7 Abs 8 (`LWI40015361`): „drei Monate im Vorhinein im Internet bekannt zu machen“.
* § 18 Abs 2 (`LWI40015372`): „Für die Berechnung der in diesem Gesetz festgelegten Fristen gelten die §§ 32 und 33 des Allgemeinen
  Verwaltungsverfahrensgesetzes 1991“.

Fassung (Wien, Gesetzesnummer 20000660): § 6 (`LWI40015360`), § 7 (`LWI40015361`), § 18 (`LWI40015372`). Seit 9. Juli 2022 in Kraft (alle Paragraphen des
RIS-Standes 1. Jänner 2027 mit diesem Datum). Das Vorgängergesetz (LGBl. für Wien Nr. 52/2005 in der Fassung Nr. 29/2015) ist nach § 23 Abs 2 für
anhängige Verfahren maßgeblich und hier nicht modelliert: `inKraft` gibt für frühere Tage keine Frist.

Frühjahr 2020 (COVID-19): Im Frühjahr 2020 galt in Wien der Vorgänger (LGBl. Nr. 52/2005 in der Fassung Nr. 29/2015), in Tirol
die Fassung der §§ 5 und 14 seit 26. August 2015. Ob eine Hemmung nach den COVID-19-Gesetzen Fristen verlängert hat, die in dieser Zeit
liefen, ist hier nicht geprüft. Das Modul rechnet nur die Fassung dieses Gesetzes. Für Tirol ist das eine offene Frage.

## Geltungsbeginn

Das Gesetz gilt seit 9. Juli 2022: So nennt es der Stand im RIS für alle hier modellierten Paragraphen (§ 23 Abs 1 stellt auf den Tag
nach der Kundmachung ab; die Kundmachung selbst ist nicht gelesen). `bearbeitungsEndeAb` gibt für Ersuchen, die früher eingelangt sind, `none`.

## Rechtsprechung

RIS-Suche am 31. Dezember 2026 nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): kein Rechtssatz gefunden. Keine Rechtssätze eingebunden.

## Befunde

* Die vier Wochen des § 6 Abs 3 laufen ab Einlangen, der Tag des Einlangens zählt nicht mit (§ 32 Abs 2 AVG, nach § 18 Abs 2
  anzuwenden). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, verschiebt § 33 Abs 2 AVG es ausdrücklich, weil § 18 Abs 2
  das auch für dieses Gesetz anordnet. Anders als im Steiermärkischen Gesetz ist das Ende hier deshalb ein fester Tag.
* Eine Zugangsregelung mit einer eigenen Frist („die für die Bearbeitung von Anträgen … nach den geltenden Zugangsregelungen einzuhalten
  ist“) geht vor den vier Wochen. Das Modell nimmt sie als festen Tag (`vorrang`) an; ihre eigene Berechnung liegt außerhalb.
* Die Verlängerung nach Abs 5 ist eine Befugnis („kann“). Sie setzt ein umfangreiches und komplexes Ersuchen voraus; das Modell
  rechnet sie nur, wenn das feststeht und die Verständigung rechtzeitig war.

## Annahmen

* Der Tag des Einlangens zählt nicht mit; das Ende ist der gleiche Wochentag vier Wochen später (§ 32 Abs 2 AVG).
* Die Verständigung über die Verlängerung ist „innerhalb von drei Wochen“ ab Einlangen fristgerecht, wenn sie am letzten Tag dieser Frist
  oder früher bei der ersuchenden Person einlangt (Übergabe durch die Behörde, kein Postlauf).
* Der Kalender ist der Kalender 2026/2027 (`AVG.Fristen.kalender2026`).
* § 7 Abs 6 bis 8: Ein Monatsende wird auf den letzten Tag des Zielmonats gesetzt (Annahme, siehe `IWG.Gemeinsam`).

## Nicht modelliert

* § 3 Abs 2 (für ausgenommene Dokumente gelten § 6 Abs 3 Z 2 und Z 4 sowie Abs 4 bis 6): nicht geprüft.
* § 6 Abs 1 (Form des Ersuchens), Abs 4 (Verweis auf die Rechteinhaber), Abs 6 (elektronische Mittel) und Abs 7 (Ausnahme für Bildungs- und
  Forschungseinrichtungen): Form und Pflichten ohne Zahl.
* § 6 Abs 3 Z 2 bis Z 4 (Inhalt der Mitteilung): ohne Frist; die Frist hängt an Abs 3 Satz 1.
* § 7 Abs 1 bis 5 (Formate, Umfang der Bereitstellung, dynamische Daten ohne Frist): ohne Zahl.
* Die Verständigung nach § 6 Abs 5 bei Ersuchen, die zur Präzisierung zurückgegeben wurden: nicht gesondert gerechnet.

## Stellen

@key 20000660/p6/abs2/satz1
@nicht-modelliert 20000660/p6/abs1: Schriftform und Einbringungsstelle; ohne Frist.
@key 20000660/p6/abs3
@nicht-modelliert 20000660/p6/abs4: Verweis auf die Rechteinhaber; Pflicht ohne Frist.
@key 20000660/p6/abs5
@nicht-modelliert 20000660/p6/abs6: Elektronische Mittel; „soweit möglich und sinnvoll“.
@nicht-modelliert 20000660/p6/abs7: Ausnahme für Bildungs- und Forschungseinrichtungen; Geltungsbereich.
@nicht-modelliert 20000660/p7/abs1: Formate und Metadaten; ohne Frist.
@nicht-modelliert 20000660/p7/abs2: Unverhältnismäßiger Aufwand; ohne Zahl.
@nicht-modelliert 20000660/p7/abs3: Keine Pflicht zur Neuerstellung; ohne Zahl.
@nicht-modelliert 20000660/p7/abs4: Dynamische Daten über API; ohne Frist.
@nicht-modelliert 20000660/p7/abs5: Vorübergehende Beschränkungen; ohne Zahl.
@key 20000660/p7/abs6
@key 20000660/p7/abs7
@key 20000660/p7/abs8
@key 20000660/p18/abs2
@nicht-modelliert 20000660/p18/abs1: Geltung des AVG ab Antragstellung für §§ 15 bis 17; siehe `WienWIWG.Rechtsschutz`.

-/
-- Modultabelle: §§ 6 Abs 2, 3, 5, 7 Abs 6 bis 8, 18 Abs 2 WIWG 2022 (Bearbeitungsfrist, Verlängerung, Formate) | `bearbeitungsEnde_nie_frueher`, `bearbeitungsEnde_werktag`

namespace AustrianLawLean.WienWIWG

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender tagNr fristEndeWochen fristEndeTage plusMonate rechtzeitigOhnePostlauf
  rechtzeitigMitPostlauf)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Gesetz ist seit dem 9. Juli 2022 in Kraft (§ 23 Abs 1). -/
def inKraft : Tag := tagNr 2022 7 9

/-- § 6 Abs 3 Satz 1 (vier Wochen nach Einlangen) und die Frist der geltenden Zugangsregelungen, wenn es eine gibt (`vorrang`, ein
    fester Tag). § 18 Abs 2 macht die Verschiebung nach § 33 Abs 2 AVG verbindlich. -/
def bearbeitungsEnde (k : Kalender) (einlangen : Tag) (vorrang : Option Tag) : Tag :=
  match vorrang with
  | some t => t
  | none => fristEndeWochen k einlangen 4

/-- Die Bearbeitungsfrist, nur für Ersuchen ab `stichtag` (Inkrafttreten, `inKraft`); früher eingelangte Ersuchen nach dem Vorgänger (`none`). -/
def bearbeitungsEndeAb (stichtag : Tag) (k : Kalender) (einlangen : Tag) (vorrang : Option Tag) : Option Tag :=
  if stichtag ≤ einlangen then some (bearbeitungsEnde k einlangen vorrang) else none

/-- § 6 Abs 5 Sätze 1 und 2: Bei „umfangreichen und komplexen Ersuchen“ (`umfangreichUndKomplex`) kann die Frist um vier Wochen
    verlängert werden (acht Wochen ab Einlangen), wenn die Verständigung spätestens drei Wochen nach Einlangen erfolgt. Ist das
    Merkmal erfüllt nicht (`nein`), bleibt es bei der Frist des Abs 3 (samt `vorrang`); ist es `offen`, sagt die Funktion nichts
    (`none`). Für eine spätere Verständigung nennt der Text keine Folge: `none`. Ist das Vier-Wochen-Ende nach § 33 Abs 2 AVG
    verschoben, ist offen, ob die Verlängerung ab dem verschobenen Ende zählt (`none`). Ob verlängert wird, ist eine Befugnis
    („kann“) der Behörde; gerechnet ist der Fall, dass sie es tut. Bei einer Zugangsregelung mit eigener Frist (`vorrang`) ist die
    Verlängerung nicht gerechnet (`none`). -/
def verlaengerteBearbeitungsEnde (k : Kalender) (einlangen verstaendigung : Tag) (vorrang : Option Tag)
    (umfangreichUndKomplex : Wertung) : Option Tag :=
  match umfangreichUndKomplex with
  | .offen => none
  | .nein => some (bearbeitungsEnde k einlangen vorrang)
  | .ja =>
    if vorrang.isSome then none
    else if fristEndeWochen k einlangen 4 ≠ einlangen + 28 then none
    else if rechtzeitigOhnePostlauf (fristEndeWochen k einlangen 3) verstaendigung then some (fristEndeWochen k einlangen 8) else none

/-- § 6 Abs 2 Satz 1 (Zeitraum für die Präzisierung, in Tagen): Ende der Frist ab der Aufforderung `aufforderung`. Die Frist ist
    nach § 32 AVG in Tagen gerechnet, danach § 33 Abs 2 AVG. -/
def praezisierungsEnde (k : Kalender) (aufforderung : Tag) (tage : Nat) : Tag := fristEndeTage k aufforderung tage

/-- § 6 Abs 2 Satz 2 und 3: Wird die Aufforderung zur Präzisierung fristgerecht erfüllt (`erfuellt`), beginnt die Frist des
    Abs 3 mit dem Einlangen (`einlangen`) neu, sonst gilt das Ersuchen als nicht eingebracht. Die Aufforderung vom `aufforderung`
    setzt eine Frist von `tage` Tagen; rechtzeitig ist das verbesserte Ersuchen, wenn es bis zum Fristende eingelangt oder der Post
    übergeben ist (`uebergabe`; § 18 Abs 2 mit § 33 Abs 3 AVG).
@key 20000660/p6/abs2/satz2
@key 20000660/p6/abs2/satz3 -/
def praezisiertesErsuchen (k : Kalender) (aufforderung : Tag) (tage : Nat) (uebergabe einlangen : Tag) (erfuellt : Wertung) :
    IWG.Praezisierung :=
  IWG.praezisierung (IWG.praezisierungFristZulaessig tage)
    (if rechtzeitigMitPostlauf (praezisierungsEnde k aufforderung tage) uebergabe then .ja else .nein) erfuellt einlangen

/-- § 7 Abs 6 Satz 1: Bei einer Änderung des Datenmodells ist „mindestens zwei Monate“ vor dem Umstellungstermin zu informieren. -/
def umstellungAngekuendigt (ankuendigung umstellung : Datum) : Bool := IWG.mindestensMonateVorher 2 ankuendigung umstellung

/-- § 7 Abs 8: Wird die Erstellung bestimmter dynamischer Daten eingestellt, „drei Monate im Vorhinein“ bekannt zu machen. -/
def einstellungAngekuendigt (ankuendigung einstellung : Datum) : Bool := IWG.mindestensMonateVorher 3 ankuendigung einstellung

/-- § 7 Abs 7: Bei einer neuen API laufen beide Zugänge „für mindestens zwei Monate“ parallel. `umstellung` ist der Beginn der neuen
    API, `ende` das Ende des Parallelbetriebs. -/
def parallelbetriebZulaessig (umstellung ende : Datum) : Bool :=
  -- Datum.toTag zählt ab 2000; alle Daten hier liegen danach.
  decide ((plusMonate umstellung 2).toTag ≤ ende.toTag)

/-! ## Sätze -/

/-- Nicht-trivial: Die Bearbeitungsfrist endet nie vor dem rechnerischen Tag (vier Wochen nach Einlangen). -/
theorem bearbeitungsEnde_nie_frueher (k : Kalender) (einlangen : Tag) :
    einlangen + 7 * 4 ≤ bearbeitungsEnde k einlangen none := by
  unfold bearbeitungsEnde fristEndeWochen
  exact AustrianLawLean.AVG.Fristen.verschiebe_nie_frueher k _ _

/-- Nicht-trivial: Fällt der vierte Wochentag auf einen Werktag, ist er das Ende (§ 33 Abs 2 AVG verschiebt nichts). -/
theorem bearbeitungsEnde_werktag (einlangen : Tag)
    (h : AustrianLawLean.AVG.Fristen.frei AustrianLawLean.AVG.Fristen.kalender2026 (einlangen + 7 * 4) = false) :
    bearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 einlangen none = einlangen + 7 * 4 := by
  unfold bearbeitungsEnde fristEndeWochen AustrianLawLean.AVG.Fristen.maxVerschiebung
  exact AustrianLawLean.AVG.Fristen.werktag_bleibt _ 13 _ h

/-! ## Beispiele -/

/-- Beispiel: Einlangen Donnerstag, 3. Dezember 2026, vier Wochen: Donnerstag, 31. Dezember 2026. -/
example : bearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 3) none = tagNr 2026 12 31 := by
  decide

/-- Beispiel Wochenende: Einlangen Sonntag, 6. Dezember 2026, vier Wochen: Sonntag, 3. Jänner 2027; § 33 Abs 2 AVG (§ 18 Abs 2)
    verschiebt auf Montag, 4. Jänner 2027. Anders als im Steiermärkischen Gesetz ist das Ende ein fester Tag. -/
example : bearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 6) none = tagNr 2027 1 4 := by
  decide

/-- Beispiel Zugangsregelung: Eine vorrangige Frist bis 15. Jänner 2027 ersetzt die vier Wochen. -/
example :
    bearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 3) (some (tagNr 2027 1 15)) = tagNr 2027 1 15 := by
  decide

/-- Beispiel Geltungsbeginn: Einlangen am 8. Juli 2022 gibt keine Frist nach diesem Gesetz, am 9. Juli 2022 schon. -/
example :
    bearbeitungsEndeAb inKraft AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2022 7 8) none = none ∧
    (bearbeitungsEndeAb inKraft AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2022 7 9) none).isSome = true := by
  decide

/-- Beispiel Verlängerung: Einlangen am 1. Dezember 2026. Die Verständigung am 22. Dezember ist rechtzeitig (drei Wochen), dann gilt
    das Ende nach acht Wochen, Dienstag, 26. Jänner 2027. Am 23. Dezember ist sie zu spät. -/
example :
    verlaengerteBearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none .ja
      = some (tagNr 2027 1 26) ∧
    verlaengerteBearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 23) none .ja = none ∧
    verlaengerteBearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none .offen = none ∧
    verlaengerteBearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none .nein
      = some (tagNr 2026 12 29) ∧
    verlaengerteBearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22)
      (some (tagNr 2027 1 15)) .ja = none ∧
    verlaengerteBearbeitungsEnde AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22)
      (some (tagNr 2027 1 15)) .nein = some (tagNr 2027 1 15) := by
  decide

/-- Beispiel Präzisierung: Aufforderung am 1. Dezember 2026 mit 14 Tagen (Ende 15. Dezember). Übergabe an die Post am 15. und
    Einlangen am 17. Dezember mit erfüllter Aufforderung: Die Frist beginnt mit dem 17. neu; Übergabe am 16.: nicht eingebracht. -/
example :
    praezisiertesErsuchen AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 15) (tagNr 2026 12 17) .ja
      = .neuBeginn (tagNr 2026 12 17) ∧
    praezisiertesErsuchen AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 16) (tagNr 2026 12 17) .ja
      = .nichtEingebracht ∧
    praezisiertesErsuchen AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 15) (tagNr 2026 12 17) .nein
      = .nichtEingebracht ∧
    praezisiertesErsuchen AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 15 (tagNr 2026 12 15) (tagNr 2026 12 17) .ja
      = .offen := by
  decide

/-- Beispiel Zwei-Monats-Grenze bei der Umstellung: am 31. Dezember 2026 angekündigt, Umstellung am 28. Februar 2027 (Monatsende
    geklemmt, Annahme): zulässig; am 27. Februar 2027 nicht. -/
example :
    umstellungAngekuendigt ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧ umstellungAngekuendigt ⟨2026, 12, 31⟩ ⟨2027, 2, 27⟩ = false := by
  decide

example : parallelbetriebZulaessig ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = true ∧ parallelbetriebZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = false := by
  decide

-- Einstellung genau drei Monate vorher
example : einstellungAngekuendigt ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = true := by decide
example : einstellungAngekuendigt ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false := by decide

end AustrianLawLean.WienWIWG
