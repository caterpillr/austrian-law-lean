import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.IWG.Gemeinsam

/-!
# Tiroler Informationsweiterverwendungsgesetz 2021: Antrag, Erledigungsfrist, Rechtsschutz

Keine Rechtsauskunft. Siehe README.

Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000612; Wortlaut in Kraft am 1. Jänner 2027):

* § 5 Abs 5 Satz 1 (`LTI40037749`): „spätestens aber innerhalb von vier Wochen nach ihrem Einlangen, zu erledigen“.
* § 5 Abs 5 Satz 2 (`LTI40037749`): „spätestens innerhalb von acht Wochen zu erledigen“.
* § 5 Abs 5 Satz 3 (`LTI40037749`): „spätestens aber innerhalb von drei Wochen nach dem Einlangen des Antrages“.
* § 14 Abs 4 Satz 4 (`LTI40037758`): „innerhalb von zwei Wochen nach der Zustellung der Mitteilung über die Ablehnung“.
* § 14 Abs 6 letzter Satz (`LTI40037758`): „spätestens innerhalb von acht Wochen nach dem Einlangen des Verlangens“.

Fassung: § 5 (`LTI40037749`, seit 26. August 2015 unverändert), § 14 (`LTI40037758`, seit 26. August 2015 unverändert). Das
Gesetz selbst hat keine Vorschrift über die Berechnung von Fristen (anders als § 18 Abs 2 des Wiener Gesetzes), deshalb
gilt hier die Verschiebungsregel als Lesart (siehe „Befunde“).

## Geltungsbeginn

Die Fassungen der hier modellierten Fristen (§ 5 Abs 5, § 14) gelten seit 26. August 2015 unverändert (RIS-Stand am 1. Jänner 2027).
Das Modell prüft kein Datum.

Frühjahr 2020 (COVID-19): Im Frühjahr 2020 galt in Wien der Vorgänger (LGBl. Nr. 52/2005 in der Fassung Nr. 29/2015), in Tirol
die Fassung der §§ 5 und 14 seit 26. August 2015. Ob eine Hemmung nach den COVID-19-Gesetzen Fristen verlängert hat, die in dieser Zeit
liefen, ist hier nicht geprüft. Das Modul rechnet nur die Fassung dieses Gesetzes. Für Tirol ist das eine offene Frage.

## Rechtsprechung

RIS-Suche am 31. Dezember 2026 nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): kein Rechtssatz gefunden. Keine Rechtssätze eingebunden.

## Befunde

* Ob das AVG für Tiroler Behörden gilt (Landesrecht oder EGVG), prüft das Modell nicht. Gilt es, ist das Ende der Wochenfrist fest
  und ein Postlauf (§ 33 Abs 3 AVG) wahrt die Frist; das Modell nimmt das nicht an und gibt `offen`.
* Das Gesetz nennt für die Berechnung der Fristen keine Regel. § 5 Abs 5 rechnet die Frist in Wochen („vier Wochen nach ihrem
  Einlangen“); die Regel des Wochenendes und der Feiertage (§ 33 Abs 2 AVG) ist im Gesetz nicht erwähnt. Das Modell rechnet deshalb das
  rechnerische Ende und die Verschiebung nebeneinander und gibt das Ende als `Ende.offen` zwischen beiden Tagen. Das ist dieselbe Lesart wie
  im Steiermärkischen Gesetz.
* Bei der Frist nach § 14 Abs 4 (zwei Wochen nach Zustellung) nennt das Gesetz keine Postlaufregel; bei rechtzeitiger Aufgabe und
  späterem Einlangen ist die Antwort `offen` (`verlangenRechtzeitig`).
* § 7 Abs 3 Satz 1 verweist auf „Abs. 3 lit. a und b“, § 7 Abs 4 auf „Abs. 3 lit. a“. Abs 3 hat keine lit. a und b; gemeint sind offenbar
  die Ausnahmen des Abs 2 lit. a und b (Einnahmen, Bibliotheken). Das Modell liest sie so (`IWG.einnahmenGrenzeGewahrt`). Der
  Verweisfehler steht schon im Landesgesetzblatt (LGBl. Nr. 101/2021); siehe die Fehlerseite zu § 7 Abs 3.

## Annahmen

* Der Tag des Einlangens zählt nicht mit; die Frist endet am gleichen Wochentag, n Wochen später (§ 32 Abs 2 AVG als Lesart).
* Die Verständigung nach § 5 Abs 5 Satz 3 ist fristgerecht, wenn sie bis zum Ende der drei Wochen bei der Person einlangt (Übergabe durch
  die Behörde; kein Postlauf).
* Der Kalender ist der Kalender 2026/2027 (`AVG.Fristen.kalender2026`).
* Der Beginn der Frist nach § 14 Abs 2 Satz 3 (Fristenlauf mit der Rechtskraft der Entscheidung) wird so übernommen, wie der Text ihn nennt.

## Nicht modelliert

* § 5 Abs 1 (Form), Abs 3 (Inhalt der Erledigung), Abs 4 (Rechteinhaber): ohne Frist.
* § 14 Abs 1, 2 Satz 1 und 2, Abs 3 Satz 2, Abs 5: ohne eigene Frist.
* § 14 Abs 6 (Zuständigkeit): ohne Zahl.

## Stellen

@nicht-modelliert 20000612/p5@LTI40037749/abs1: Schriftform und Einbringungsstelle; ohne Frist.
@key 20000612/p5@LTI40037749/abs2/satz1
@nicht-modelliert 20000612/p5@LTI40037749/abs3: Inhalt der Erledigung (Bereitstellung, Angebot, Ablehnung); die Frist dazu steht in Abs 5.
@nicht-modelliert 20000612/p5@LTI40037749/abs4: Verweis auf Rechteinhaber; Pflicht ohne Frist.
@nicht-modelliert 20000612/p14@LTI40037758/abs1: Bescheid auf Verlangen und Abweisung; ohne eigene Frist.
@nicht-modelliert 20000612/p14@LTI40037758/abs2/satz1: Feststellungsbescheid auf Verlangen; ohne eigene Frist.
@nicht-modelliert 20000612/p14@LTI40037758/abs2/satz2: Neuerliches Vertragsangebot; die Frist steht in Satz 3.
@nicht-modelliert 20000612/p14@LTI40037758/abs3/satz2: Bescheid bei teilweiser Entsprechung; ohne Frist.
@nicht-modelliert 20000612/p14@LTI40037758/abs4/satz1: Schriftform des Verlangens; Formvorschrift.
@nicht-modelliert 20000612/p14@LTI40037758/abs4/satz2: Begründung des Verlangens; Formvorschrift.
@nicht-modelliert 20000612/p14@LTI40037758/abs4/satz3: Bezeichnung der Bestimmungen; Formvorschrift.
@nicht-modelliert 20000612/p14@LTI40037758/abs5: Vorlage ohne unnötigen Aufschub; ohne Zahl.
@nicht-modelliert 20000612/p14@LTI40037758/abs6/lita: Zuständige Behörde je Art der Stelle; ohne Zahl.
@nicht-modelliert 20000612/p14@LTI40037758/abs6/litb: Zuständige Behörde je Art der Stelle; ohne Zahl.
@nicht-modelliert 20000612/p14@LTI40037758/abs6/litc: Zuständige Behörde je Art der Stelle; ohne Zahl.
@nicht-modelliert 20000612/p14@LTI40037758/abs6/litd: Zuständige Behörde je Art der Stelle; ohne Zahl.

-/
-- Modultabelle: §§ 5 Abs 5, 14 Abs 2 bis 6 IWG Tirol 2021 (Erledigungsfrist, Rechtsschutz, Säumnis) | `wochenEnde_frueh`, `saeumnis_vor_frist_nein`

namespace AustrianLawLean.TirIWG

open AustrianLawLean.AVG.Fristen (Tag Kalender fristEndeWochen tagNr)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Wochenfrist ab `beginn` über `n` Wochen: das rechnerische Ende `beginn + 7 n` und das Ende nach der Verschiebung
    (`fristEndeWochen`, § 33 Abs 2 AVG als Lesart). Ist beides gleich, steht der Tag fest; sonst ist das Ende `offen`. -/
def wochenEnde (k : Kalender) (beginn : Tag) (n : Nat) : Ende :=
  Ende.aus (beginn + 7 * n) (fristEndeWochen k beginn n)


/-- § 5 Abs 5 Satz 1: „spätestens aber innerhalb von vier Wochen nach ihrem Einlangen“.
@key 20000612/p5@LTI40037749/abs5/satz1 -/
def bearbeitungsFrist (k : Kalender) (einlangen : Tag) : Ende := wochenEnde k einlangen 4

/-- Die Fassung der Frist gilt seit 26. August 2015 (`LTI40037749`); `stichtag` ist dieser Tag. Vor dem Stichtag gibt es keine Aussage
    nach diesem Gesetz (`none`). -/
def bearbeitungsFristAb (stichtag : Tag) (k : Kalender) (einlangen : Tag) : Option Ende :=
  if stichtag ≤ einlangen then some (bearbeitungsFrist k einlangen) else none

/-- § 5 Abs 5 Satz 2: „Kann diese Frist aufgrund des Umfangs oder der Komplexität des Antrages nicht eingehalten werden“
    (`nichtEinhaltbar`), ist spätestens innerhalb von acht Wochen zu erledigen; sonst bleibt es bei vier Wochen. Bei `offen`
    gibt es keine Frist (`none`). Die Verständigung mit Gründen (Satz 3) ist eine eigene Pflicht (`verlaengerungsAnzeige`).
@key 20000612/p5@LTI40037749/abs5/satz2 -/
def bearbeitungsFristVerlaengert (k : Kalender) (einlangen : Tag) (nichtEinhaltbar : Wertung) : Option Ende :=
  match nichtEinhaltbar with
  | .ja => some (wochenEnde k einlangen 8)
  | .nein => some (wochenEnde k einlangen 4)
  | .offen => none

/-- § 5 Abs 5 Satz 3: Die Verlängerung ist „spätestens aber innerhalb von drei Wochen nach dem Einlangen des Antrages“ mitzuteilen.
    Die Mitteilung ist rechtzeitig, wenn sie bis zum Ende dieser drei Wochen bei der Person einlangt; zu spät gibt `nein`, ein
    Tag zwischen den beiden Enden `offen`.
@key 20000612/p5@LTI40037749/abs5/satz3 -/
def verlaengerungsAnzeige (k : Kalender) (einlangen verstaendigung : Tag) : Wertung :=
  (wochenEnde k einlangen 3).rechtzeitig verstaendigung

/-- § 14 Abs 2 Satz 3: Bei einem neuen Vertragsangebot ist § 5 Abs 5 mit der Maßgabe anzuwenden, dass der Fristenlauf „mit dem
    Eintritt der Rechtskraft der Entscheidung“ beginnt: vier Wochen, acht, wenn die vier nicht eingehalten werden können.
@key 20000612/p14@LTI40037758/abs2/satz3 -/
def vertragsangebotBearbeitung (k : Kalender) (rechtskraft : Tag) (nichtEinhaltbar : Wertung) : Option Ende :=
  bearbeitungsFristVerlaengert k rechtskraft nichtEinhaltbar

/-- § 5 Abs 2 Satz 2 und 3: Die Aufforderung vom `aufforderung` setzt `tage` Tage (höchstens zwei Wochen). Wird der Antrag
    rechtzeitig und vollständig (`vollstaendig`) verbessert, beginnt die Erledigungsfrist mit dem Einlangen (`einlangen`) neu; sonst
    gilt er als nicht eingebracht. Das Gesetz nennt keine Regel für die Fristberechnung: Fällt das Ende auf einen freien Tag oder ist
    der Antrag nur rechtzeitig zur Post gegeben (`uebergabe`), ist es `offen`.
@key 20000612/p5@LTI40037749/abs2/satz2
@key 20000612/p5@LTI40037749/abs2/satz3 -/
def praezisierterAntrag (k : Kalender) (aufforderung : Tag) (tage : Nat) (uebergabe einlangen : Tag) (vollstaendig : Wertung) :
    AustrianLawLean.IWG.Praezisierung :=
  let ende := Ende.aus (aufforderung + tage) (AustrianLawLean.AVG.Fristen.fristEndeTage k aufforderung tage)
  let rechtzeitig : Wertung := match ende.rechtzeitig einlangen, ende.rechtzeitig uebergabe with
    | .ja, _ => .ja
    | w, .nein => w
    | _, _ => .offen
  AustrianLawLean.IWG.praezisierung (AustrianLawLean.IWG.praezisierungFristZulaessig tage) rechtzeitig vollstaendig einlangen

/-- § 14 Abs 4 Satz 4: Das Verlangen nach Abs 1 oder 2 ist „innerhalb von zwei Wochen nach der Zustellung der Mitteilung“ einzubringen.
@key 20000612/p14@LTI40037758/abs4/satz4 -/
def verlangenFrist (k : Kalender) (zustellung : Tag) : Ende := wochenEnde k zustellung 2

/-- Rechtzeitigkeit des Verlangens: Langt es rechtzeitig ein, gilt das. Wurde es nur rechtzeitig der Post übergeben, ist es `offen`
(ob § 33 Abs 3 AVG hier gilt, ist nicht geprüft). Sonst `nein`. -/
def verlangenRechtzeitig (k : Kalender) (zustellung aufgabe einlangen : Tag) : Wertung :=
  match (verlangenFrist k zustellung).rechtzeitig einlangen, (verlangenFrist k zustellung).rechtzeitig aufgabe with
  | .ja, _ => .ja
  | w, .nein => w
  | _, _ => .offen

/-- Beispiel: Zustellung 1. Dezember, Post am 15., Einlangen am 17. Dezember: offen. -/
example : verlangenRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 15) (tagNr 2026 12 17) = .offen := by
  decide

/-- § 14 Abs 6 letzter Satz: Der Bescheid ist „spätestens innerhalb von acht Wochen nach dem Einlangen des Verlangens“ zu erlassen.
@key 20000612/p14@LTI40037758/abs6/satz1 -/
def bescheidFrist (k : Kalender) (einlangen : Tag) : Ende := wochenEnde k einlangen 8

/-- § 14 Abs 3 Satz 1: Ist ein Antrag nicht innerhalb der Frist erledigt, kann ein Verlangen gestellt werden. Eingabe ist nur ein Antrag, der nicht erledigt ist. Ein Verlangen nach dem
    Ende der Frist ist `ja` (säumig); am oder vor dem frühesten Ende `nein`; dazwischen `offen`.
@key 20000612/p14@LTI40037758/abs3/satz1 -/
def saeumnis (frist : Ende) (verlangt : Tag) : Wertung :=
  if frist.spaet < verlangt then .ja
  else if verlangt ≤ frist.frueh then .nein
  else .offen

/-! ## Sätze -/

/-- Das frühere Ende ist stets der rechnerische Tag; die Verschiebung nach § 33 Abs 2 AVG betrifft nur das spätere Ende. -/
theorem wochenEnde_frueh (k : Kalender) (beginn : Tag) (n : Nat) : (wochenEnde k beginn n).frueh = beginn + 7 * n := by
  unfold wochenEnde Ende.aus
  split <;> rfl

/-- Nicht-trivial: Ist der Tag des Verlangens am oder vor dem frühesten Ende, ist es nicht säumig (`saeumnis` gibt `nein`); dafür muss
    das frühere Ende nicht nach dem späteren liegen (`hord`). -/
theorem saeumnis_vor_frist_nein (frist : Ende) (verlangt : Tag) (hord : frist.frueh ≤ frist.spaet) (h : verlangt ≤ frist.frueh) :
    saeumnis frist verlangt = .nein := by
  unfold saeumnis
  have h1 : ¬ (frist.spaet < verlangt) := fun hlt => (Nat.not_le.mpr hlt) (Nat.le_trans h hord)
  simp [h1, h]

/-! ## Beispiele -/

/-- Beispiel Stichtag: Einlangen am 25. August 2015 gibt keine Frist, am 26. August 2015 schon. -/
example :
    bearbeitungsFristAb (tagNr 2015 8 26) AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2015 8 25) = none ∧
    (bearbeitungsFristAb (tagNr 2015 8 26) AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2015 8 26)).isSome = true := by
  decide

/-- Beispiel: Einlangen am Dienstag, 1. Dezember 2026, zwei Wochen: Dienstag, 15. Dezember 2026 (kein freier Tag). -/
example : verlangenFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) = .am (tagNr 2026 12 15) := by
  decide

/-- Beispiel Wochenende: Einlangen am Sonntag, 6. Dezember 2026, vier Wochen: rechnerisch Sonntag, 3. Jänner 2027. Ob das Ende auf den
    Montag, 4. Jänner 2027, verschoben wird, sagt das Gesetz nicht: `offen`. -/
example :
    bearbeitungsFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 6)
      = Ende.offen (tagNr 2027 1 3) (tagNr 2027 1 4) := by
  decide

/-- Beispiel Verlängerung: Einlangen am 1. Dezember 2026; die Mitteilung am 22. Dezember ist rechtzeitig (`ja`), am 23. nicht (`nein`). -/
example :
    verlaengerungsAnzeige AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) = .ja ∧
    verlaengerungsAnzeige AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 23) = .nein := by
  decide

/-- Beispiel Säumnis: Das Ende ist Dienstag, 15. Dezember 2026. Ein Verlangen am 15. ist nicht säumig (`nein`), am 16. ja. -/
example :
    saeumnis (.am (tagNr 2026 12 15)) (tagNr 2026 12 15) = .nein ∧
    saeumnis (.am (tagNr 2026 12 15)) (tagNr 2026 12 16) = .ja := by
  decide

/-- Beispiel Säumnis bei offenem Ende: Am Tag zwischen den beiden Enden bleibt es `offen`. -/
example :
    saeumnis (Ende.offen (tagNr 2027 1 3) (tagNr 2027 1 4)) (tagNr 2027 1 4) = .offen := by
  decide

/-- Beispiel Verlängerung: Einlangen am 1. Dezember 2026. Ohne Hinderungsgrund vier Wochen (29. Dezember), mit ihm acht
    (26. Jänner 2027), offen ohne Frist; bei neuem Vertragsangebot ab der Rechtskraft dasselbe. -/
example :
    bearbeitungsFristVerlaengert AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) .nein = some (.am (tagNr 2026 12 29)) ∧
    bearbeitungsFristVerlaengert AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) .ja = some (.am (tagNr 2027 1 26)) ∧
    bearbeitungsFristVerlaengert AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) .offen = none ∧
    vertragsangebotBearbeitung AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) .ja = some (.am (tagNr 2027 1 26)) := by
  decide

/-- Beispiel Präzisierung: Aufforderung am 1. Dezember 2026 mit 14 Tagen (Ende 15. Dezember, ein Dienstag). Einlangen am 15.
    mit vollständigem Antrag: Die Frist beginnt neu; Einlangen und Übergabe am 16.: nicht eingebracht; Übergabe am 15., Einlangen
    am 16.: offen. -/
example :
    praezisierterAntrag AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 15) (tagNr 2026 12 15) .ja
      = .neuBeginn (tagNr 2026 12 15) ∧
    praezisierterAntrag AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 16) (tagNr 2026 12 16) .ja
      = .nichtEingebracht ∧
    praezisierterAntrag AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 15) (tagNr 2026 12 16) .ja
      = .offen ∧
    praezisierterAntrag AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 14 (tagNr 2026 12 15) (tagNr 2026 12 15) .nein
      = .nichtEingebracht ∧
    praezisierterAntrag AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) 15 (tagNr 2026 12 15) (tagNr 2026 12 15) .ja
      = .offen := by
  decide

/-- Beispiel: Fristende am Samstag, 5. Dezember 2026; Einlangen erst am Montag ist offen. -/
example : praezisierterAntrag AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 11 21) 14 (tagNr 2026 12 7) (tagNr 2026 12 7) .ja
    = .offen := by decide
example : verlangenRechtzeitig AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 15) (tagNr 2026 12 15) = .ja := by
  decide
example : bescheidFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) = .am (tagNr 2027 1 26) := by decide

end AustrianLawLean.TirIWG
