import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.EinleitungGeltung
import AustrianLawLean.WGG.Durchsetzung14c
import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Inkrafttreten

/-!
# Anwendungsregeln der Schlussbestimmung des WGG (Art. IV Abs 1b bis 1v)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): Art. 4 (`NOR40268887`).

Zitate:
* **Art. 4 WGG:**
  * Art 4 Abs 1b: „§ 16 Abs. 5a und § 22 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 sind für Abrechnungsperioden anzuwenden, die nach dem 31. Dezember 1997 beginnen.“
  * Art 4 Abs 1c: „§ 22 Abs. 4 Z 2 erster Satz sowie Z 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/1997 sind auf Verfahren anzuwenden, die nach dem 28. Februar 1997 anhängig gemacht worden sind; auf Verfahren, die zu diesem Zeitpunkt anhängig sind, sind die bisherigen Vorschriften anzuwenden.“
  * Art 4 Abs 1d Satz 2: „Diese Bestimmung ist jedoch auch nach dem 31. Dezember 1997 anzuwenden, wenn der Antrag, mit dem die Eintragung begehrt wird, noch vor dem 1. Jänner 1998 bei Gericht eingelangt ist.“
  * Art 4 Abs 1e Satz 2: „Diese Bestimmung ist noch auf alle Schriften und Amtshandlungen anzuwenden, hinsichtlich derer der Anspruch auf die Gebühr vor dem 1. Juni 2000 begründet wird.“
  * Art 4 Abs 1p Satz 2: „Die Bestimmung ist in dieser Fassung auch in gerichtlichen Verfahren anzuwenden, die am 1. Jänner 2015 bereits anhängig geworden, aber noch nicht rechtskräftig entschieden worden sind.“
  * Art 4 Abs 1p Satz 3: „Im Übrigen ist sie in dieser Fassung ab ihrem Inkrafttreten auch auf Mietverträge anzuwenden, die vor dem 1. Jänner 2015 geschlossen wurden.“
  * Art 4 Abs 1q: „§ 1 Abs. 3, § 3, § 6 Abs. 2, § 7 Abs. 1, Abs. 3 Z 6 und Z 10, Abs. 3a, 4 bis 4d, Abs. 5 und 6, § 9 Abs. 1 und 3, § 9a Abs. 2 bis 3 sowie Abs. 5 und 6, § 9b, § 10 Abs. 1, 5 und 6, § 10a Abs. 1 und 2, § 10b, § 13 Abs. 4a und 4b, § 14 Abs. 1, 2 bis 3a, 5 und 8, § 14a, § 14b, § 14c Abs. 1 und 1a, § 14d Abs. 1a, 3 bis 5, § 15g, § 17 Abs. 1 und 3, § 17b, 17c, § 18 Abs. 3, § 19 Abs. 1, § 19d Abs. 1 Z 2, § 20 Abs. 1 Z 1 und Abs. 4, § 22 Abs. 1 Z 12, 12a, 13a und 14, § 23 Abs. 2, 4, 4c und 4e, § 24, § 28 Abs. 3, § 33 Abs. 2, § 36 Abs. 1 bis 3, § 39 Abs. 20 und Abs. 32 bis 35 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2015 treten mit 1. Jänner 2016 in Kraft, § 14c Abs. 1a jedoch mit der Maßgabe, dass die Neuregelung im Hinblick auf Maßnahmen iSd § 14a Abs. 2 Z 2b nur auf Mietverträge anzuwenden ist, die nach dem 31. Dezember 2015 geschlossen worden sind, § 13 Abs. 4a und 4b jedoch mit der Maßgabe, dass die Neuregelungen nur auf Mietverträge anzuwenden sind, die nach dem 31. Dezember 2015 geschlossen worden sind; § 13 Abs. 6, § 14 Abs. 7a, § 14d Abs. 2 und § 39 Abs. 18 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2015 treten mit 1. Juli 2016 – ungeachtet bisheriger vertraglicher Vereinbarungen – in Kraft.“
  * Art 4 Abs 1r Satz 1: „Auf Verfahren gemäß § 22 Abs. 1 Z 1,3,4,6,6c,7,8,10 und 11a, die am 31. Dezember 2015 anhängig sind, sind die bis dahin geltenden Vorschriften weiter anzuwenden.“
  * Art 4 Abs 1r Satz 2: „Auf Verfahren gemäß § 22 Abs. 1 Z 11, die am 30. Juni 2016 anhängig sind, sind nach Maßgabe des § 39 Abs. 32 bis 34 die bis dahin geltenden Vorschriften weiter anzuwenden.“
  * Art 4 Abs 1s: „§ 10a tritt mit xx. xx. xxxx in Kraft, wobei sich der zeitliche Anwendungsbereich gemäß § 8 ABGB bestimmt.“
  * Art 4 Abs 1v: „Die §§ 5 Abs. 1 und 20 Abs. 1 Z 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2022 treten mit dem der Kundmachung folgenden Tag in Kraft, wobei sich der zeitliche Anwendungsbereich gemäß § 8 ABGB bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Den Wortlaut des § 8 ABGB, auf den Abs 1s und 1v verweisen, zitiert
`ABGB.EinleitungGeltung`.

Die Zeitpunkte des Inkrafttretens stehen in `WGG.Inkrafttreten`. Hier steht, welche Fälle die neue Fassung erfasst. Die ‚bisherigen Vorschriften‘
sind meist nicht Teil des Projekts: Das Ergebnis nennt die maßgebliche Fassung, nicht ihren Inhalt. Verbunden sind `WGG.Durchsetzung14c.gefahrenauftrag`,
`WGG.Entgelt.hoechstNachBefristung` und `ABGB.EinleitungGeltung.authentischAnzuwenden`.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): ‚WGG Art4‘ (0 Treffer), Volltextsuchen ‚Art IV WGG Verfahren anhängig bisherige Vorschriften‘ und ‚WGG Art IV Abs 1r anhängig 31. Dezember 2015‘
(je 0 Treffer). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 1b sagt nur, dass die Neuregelung für Perioden nach dem 31. Dezember 1997 gilt; zu früheren Perioden sagt der Absatz nichts.
* Abs 1r Satz 1 nennt die Z 11a, nicht die Z 11; für die Z 11 gilt nur Satz 2 (30. Juni 2016).
* Abs 1q: Zu Verträgen vor dem 1. Jänner 2016 sagt der Satz für die Neuregelungen des § 13 Abs 4a, 4b und des § 14c Abs 1a (Z 2b) nichts Weiteres;
  welche Regel dort gilt, ist nicht gerechnet.

* Abs 1s und 1v verweisen für den zeitlichen Anwendungsbereich auf § 8 ABGB. Gelesen wird das als Anwendung auf alle noch zu entscheidenden
  Rechtsfälle (§ 8 Satz 2) ohne den dort genannten Vorbehalt, weil die Absätze keinen hinzufügen. Vor der Kundmachung gibt es die Erklärung nicht;
  Abs 1s nennt zudem keinen Tag des Inkrafttretens.

## Befunde

* **Authentische Erklärung (`anwendung4_abs1s_abs1v`):** Nach dem Kundmachungstag noch zu entscheidende Fälle erfasst die neue Fassung, auch wenn
  sie frühere Sachverhalte betreffen; am Kundmachungstag selbst und ohne Kundmachungstag ist das offen.
* **Anhängigkeit (`anwendung4_anhaengig`):** Ein am Stichtag erledigtes Verfahren ist nicht anhängig, ein am Stichtag eingebrachtes schon; die Erledigung
  am Stichtag selbst ist offen (Reihenfolge).
* **Verknüpfung (`anwendung4_gefahrenauftrag_alt`, `anwendung4_entgelt_alt`):** Für Verträge bis 31. Dezember 2015 rechnet das Modell die Z-2b-Ausnahme
  des § 14c Abs 1a und den befristeten Höchstbetrag des § 13 Abs 4a nicht.

**Annahmen:** Erledigt heißt beim Stichtag: die in der Zeile genannte Erledigung (bei Abs 1p die Rechtskraft). Geldbeträge in Cent.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026, erster Stand: 114 Mutanten, 105 gültig, 105 getötet, 0 überlebt, 9 ungültig. Nachlauf für
`anwendung1s1v` (`-j 1`): 8 Mutanten, 6 gültig, 3 getötet, 3 überlebt, 2 ungültig. Die drei sind gleichwertig: Ausschluss und frühere Handlung
wirken in `authentischAnzuwenden` nur zusammen, und `≤` statt `<` ändert nichts, weil der Kundmachungstag vorher abgefangen ist.

## Nicht modelliert

* Der Inhalt der bisherigen Vorschriften und des § 39 Abs 32 bis 34 (Maßgabe in Abs 1r Satz 2; dort eigene Module).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 4 Abs 1b bis 1v WGG (Anwendungsregeln) | `anwendung4_abs1s_abs1v`, `anwendung4_anhaengig`, `anwendung4_abs1c`, `anwendung4_abs1r`, `anwendung4_gefahrenauftrag_alt`, `anwendung4_entgelt_alt`

namespace AustrianLawLean.WGG.AnwendungSchlussbestimmung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welche Fassung maßgeblich ist. -/
inductive Massgabe where
  /-- Die neue Fassung. -/
  | neu
  /-- Die bisherigen Vorschriften. -/
  | bisherig
  /-- Die bisherigen Vorschriften nach Maßgabe des § 39 Abs 32 bis 34. -/
  | bisherigNachMassgabe39
  /-- Die Übergangsregel sagt zu diesem Fall nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- War ein Verfahren am Tag `t` anhängig? Eingebracht bis `t` und nicht vorher erledigt (`none`: nicht erledigt). Erledigt am Tag `t` selbst ist offen. -/
def anhaengigAm (eingebracht : Datum) (erledigt : Option Datum) (t : Datum) : Wertung :=
  if Datum.lt t eingebracht then .nein
  else match erledigt with
    | none => .ja
    | some e => if Datum.lt t e then .ja else if e = t then .offen else .nein

/-- Aus der Anhängigkeit am Stichtag: Anhängige Verfahren bekommen die Fassung `dann`, sonst sagt die Regel nichts. -/
def wennAnhaengig (w : Wertung) (dann : Massgabe) : Massgabe :=
  match w with
  | .ja => dann
  | .nein => .nichtGeregelt
  | .offen => .offen

/-! ## Abs 1b, 1c: Novelle 1997 -/

/-- Abs 1b: § 16 Abs 5a und § 22 Abs 3 (idF BGBl. I Nr. 22/1997) für Abrechnungsperioden, die nach dem 31. Dezember 1997 beginnen.

    @key art4@NOR40268887/abs1b -/
def abrechnungsperiode1b (beginn : Datum) : Massgabe :=
  if Datum.lt ⟨1997, 12, 31⟩ beginn then .neu else .nichtGeregelt

/-- Abs 1c: § 22 Abs 4 Z 2 erster Satz und Z 7 (idF 1997) für Verfahren, die nach dem 28. Februar 1997 anhängig gemacht wurden; auf am
    28. Februar 1997 anhängige die bisherigen Vorschriften.

    @key art4@NOR40268887/abs1c -/
def verfahren1c (anhaengigGemacht : Datum) (erledigt : Option Datum) : Massgabe :=
  if Datum.lt ⟨1997, 2, 28⟩ anhaengigGemacht then .neu
  else wennAnhaengig (anhaengigAm anhaengigGemacht erledigt ⟨1997, 2, 28⟩) .bisherig

/-! ## Abs 1d, 1e: Aufhebungen mit Nachwirkung -/

/-- Abs 1d Satz 2: § 30 Abs 3 ist bis zum Ablauf des 31. Dezember 1997 anwendbar, danach noch, wenn der Eintragungsantrag vor dem 1. Jänner 1998
    bei Gericht eingelangt ist.

    @key art4@NOR40268887/abs1d/satz2 -/
def par30Abs3Anwendbar (zeitpunkt antragEingelangt : Datum) : Bool :=
  Datum.le zeitpunkt ⟨1997, 12, 31⟩ || Datum.lt antragEingelangt ⟨1998, 1, 1⟩

/-- Abs 1e Satz 2: § 30 ist auf Schriften und Amtshandlungen noch anzuwenden, deren Gebührenanspruch vor dem 1. Juni 2000 begründet wird.

    @key art4@NOR40268887/abs1e/satz2 -/
def par30Anwendbar (anspruchBegruendet : Datum) : Bool := Datum.lt anspruchBegruendet ⟨2000, 6, 1⟩

/-! ## Abs 1p: § 14a Abs 2 Z 2a (Novelle 2014) -/

/-- Abs 1p Satz 2: auch in gerichtlichen Verfahren, die am 1. Jänner 2015 anhängig und noch nicht rechtskräftig entschieden waren; ab diesem Tag
    anhängig gemachte fallen unter das Inkrafttreten (Satz 1).

    @key art4@NOR40268887/abs1p/satz2 -/
def verfahren1p (anhaengigGemacht : Datum) (rechtskraeftig : Option Datum) : Massgabe :=
  if Datum.le ⟨2015, 1, 1⟩ anhaengigGemacht then .neu
  else wennAnhaengig (anhaengigAm anhaengigGemacht rechtskraeftig ⟨2015, 1, 1⟩) .neu

/-- Abs 1p Satz 3: Ab dem 1. Jänner 2015 gilt die Bestimmung auch für ältere Mietverträge; der Vertragstag ist dafür unerheblich und darum keine Eingabe.

    @key art4@NOR40268887/abs1p/satz3 -/
def vertrag1p (zeitpunkt : Datum) : Massgabe :=
  if Datum.lt zeitpunkt ⟨2015, 1, 1⟩ then .nichtGeregelt else .neu

/-! ## Abs 1q: Novelle 2015, Ausnahmen -/

/-- Abs 1q: Die Neuregelung des § 14c Abs 1a zu Maßnahmen iSd § 14a Abs 2 Z 2b und die Neuregelungen des § 13 Abs 4a und 4b gelten nur für
    Mietverträge, die nach dem 31. Dezember 2015 geschlossen worden sind.

    @key art4@NOR40268887/abs1q -/
def neuregelung1q (vertragGeschlossen : Datum) : Massgabe :=
  if Datum.lt ⟨2015, 12, 31⟩ vertragGeschlossen then .neu else .nichtGeregelt

/-- § 14c Abs 1a mit Abs 1q: Bei einer Maßnahme nach Z 2b und älterem Vertrag rechnet das Modell den Auftrag nicht (`none`), sonst
    `Durchsetzung14c.gefahrenauftrag`.

    @key art4@NOR40268887/abs1q -/
def gefahrenauftrag1q (vertragGeschlossen : Datum) (abwendbarDurchZumutbares : Wertung) (massnahmeZ2b : Bool) :
    Option AustrianLawLean.WGG.Durchsetzung14c.Gefahrenauftrag :=
  if massnahmeZ2b && neuregelung1q vertragGeschlossen != .neu then none
  else some (AustrianLawLean.WGG.Durchsetzung14c.gefahrenauftrag abwendbarDurchZumutbares massnahmeZ2b)

/-- § 13 Abs 4a mit Abs 1q: Für ältere Verträge rechnet das Modell keinen befristeten Höchstbetrag (`none`), sonst
    `Entgelt.hoechstNachBefristung`.

    @key art4@NOR40268887/abs1q -/
def befristeterHoechstbetrag1q (vertragGeschlossen : Datum) (hoechstAbs4 : Nat) (befristet umgewandelt ausgewiesen : Bool) : Option Nat :=
  if neuregelung1q vertragGeschlossen == .neu then
    some (AustrianLawLean.WGG.Entgelt.hoechstNachBefristung hoechstAbs4 befristet umgewandelt ausgewiesen)
  else none

/-! ## Abs 1r: anhängige Verfahren nach § 22 -/

/-- Die Angelegenheiten des § 22 Abs 1, die Abs 1r unterscheidet. -/
inductive Ziffer1r where
  | z1 | z3 | z4 | z6 | z6c | z7 | z8 | z10 | z11a
  | z11
  /-- Jede andere Ziffer. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 1r: Verfahren gemäß § 22 Abs 1 Z 1, 3, 4, 6, 6c, 7, 8, 10 und 11a, die am 31. Dezember 2015 anhängig sind: die bisherigen Vorschriften
    (Satz 1); Verfahren nach Z 11, die am 30. Juni 2016 anhängig sind: die bisherigen nach Maßgabe des § 39 Abs 32 bis 34 (Satz 2).

    @key art4@NOR40268887/abs1r/satz1 art4@NOR40268887/abs1r/satz2 -/
def verfahren1r (z : Ziffer1r) (eingebracht : Datum) (erledigt : Option Datum) : Massgabe :=
  match z with
  | .z11 => wennAnhaengig (anhaengigAm eingebracht erledigt ⟨2016, 6, 30⟩) .bisherigNachMassgabe39
  | .andere => .nichtGeregelt
  | .z1 | .z3 | .z4 | .z6 | .z6c | .z7 | .z8 | .z10 | .z11a =>
    wennAnhaengig (anhaengigAm eingebracht erledigt ⟨2015, 12, 31⟩) .bisherig

/-! ## Abs 1s, 1v: zeitlicher Anwendungsbereich nach § 8 ABGB -/

/-- Abs 1s (§ 10a) und Abs 1v (§ 5 Abs 1, § 20 Abs 1 Z 2a idF BGBl. I Nr. 88/2022): Nach § 8 ABGB ist die neue Fassung auf alle noch zu
    entscheidenden Rechtsfälle anzuwenden (`authentischAnzuwenden` ohne Vorbehalt, den die Absätze nicht hinzufügen). `entscheidung`: der Tag, an dem
    über den Rechtsfall entschieden wird. Noch zu entscheiden ist er, wenn das nach dem Kundmachungstag geschieht; für frühere Entscheidungen sagt die
    Regel nichts, am Kundmachungstag selbst und ohne Kundmachungstag ist das offen. Der in Abs 1s offene Tag des Inkrafttretens (‚xx. xx. xxxx‘) ist
    davon nicht berührt; hier zählt die Kundmachung.

    @key art4@NOR40268887/abs1s art4@NOR40268887/abs1v -/
def anwendung1s1v (kundmachung : Option Datum) (entscheidung : Datum) : Massgabe :=
  match kundmachung with
  | none => .offen
  | some k =>
    if k = entscheidung then .offen
    else if AustrianLawLean.ABGB.EinleitungGeltung.authentischAnzuwenden true false false (Datum.lt k entscheidung) then .neu
    else .nichtGeregelt

/-! ## Sätze -/

/-- Abs 1s und 1v: vor, am und nach dem Kundmachungstag und ohne Kundmachungstag. -/
theorem anwendung4_abs1s_abs1v :
    anwendung1s1v (some ⟨2022, 5, 30⟩) ⟨2022, 5, 29⟩ = .nichtGeregelt ∧ anwendung1s1v (some ⟨2022, 5, 30⟩) ⟨2022, 5, 30⟩ = .offen ∧
    anwendung1s1v (some ⟨2022, 5, 30⟩) ⟨2022, 5, 31⟩ = .neu ∧ anwendung1s1v (some ⟨2022, 5, 30⟩) ⟨2026, 12, 22⟩ = .neu ∧
    anwendung1s1v none ⟨2026, 12, 22⟩ = .offen := by decide

/-- Anhängigkeit am Stichtag: davor, am Stichtag, und Erledigung davor, am Tag und danach. -/
theorem anwendung4_anhaengig :
    anhaengigAm ⟨2015, 12, 31⟩ none ⟨2015, 12, 31⟩ = .ja ∧ anhaengigAm ⟨2016, 1, 1⟩ none ⟨2015, 12, 31⟩ = .nein ∧
    anhaengigAm ⟨2015, 1, 1⟩ (some ⟨2015, 12, 30⟩) ⟨2015, 12, 31⟩ = .nein ∧
    anhaengigAm ⟨2015, 1, 1⟩ (some ⟨2015, 12, 31⟩) ⟨2015, 12, 31⟩ = .offen ∧
    anhaengigAm ⟨2015, 1, 1⟩ (some ⟨2016, 1, 1⟩) ⟨2015, 12, 31⟩ = .ja := by decide

/-- Abs 1b: erst ab dem 1. Jänner 1998 beginnende Perioden. -/
theorem anwendung4_abs1b :
    abrechnungsperiode1b ⟨1997, 12, 31⟩ = .nichtGeregelt ∧ abrechnungsperiode1b ⟨1998, 1, 1⟩ = .neu := by decide

/-- Abs 1c: nach dem 28. Februar 1997 anhängig gemacht: neu; am 28. Februar anhängig: bisherig; früher erledigt: nicht geregelt. -/
theorem anwendung4_abs1c :
    verfahren1c ⟨1997, 3, 1⟩ none = .neu ∧ verfahren1c ⟨1997, 2, 28⟩ none = .bisherig ∧
    verfahren1c ⟨1997, 1, 1⟩ (some ⟨1997, 2, 27⟩) = .nichtGeregelt ∧ verfahren1c ⟨1997, 1, 1⟩ (some ⟨1997, 2, 28⟩) = .offen ∧
    verfahren1c ⟨1997, 1, 1⟩ (some ⟨1997, 3, 1⟩) = .bisherig := by decide

/-- Abs 1d und 1e: die Nachwirkung der aufgehobenen Bestimmungen. -/
theorem anwendung4_aufhebungen :
    par30Abs3Anwendbar ⟨1997, 12, 31⟩ ⟨1998, 6, 1⟩ = true ∧ par30Abs3Anwendbar ⟨1998, 1, 1⟩ ⟨1997, 12, 31⟩ = true ∧
    par30Abs3Anwendbar ⟨1998, 1, 1⟩ ⟨1998, 1, 1⟩ = false ∧ par30Anwendbar ⟨2000, 5, 31⟩ = true ∧
    par30Anwendbar ⟨2000, 6, 1⟩ = false := by decide

/-- Abs 1p: anhängige Verfahren und alte Verträge. -/
theorem anwendung4_abs1p :
    verfahren1p ⟨2014, 1, 1⟩ none = .neu ∧ verfahren1p ⟨2014, 1, 1⟩ (some ⟨2014, 12, 31⟩) = .nichtGeregelt ∧
    verfahren1p ⟨2014, 1, 1⟩ (some ⟨2015, 1, 1⟩) = .offen ∧ verfahren1p ⟨2015, 1, 2⟩ none = .neu ∧
    verfahren1p ⟨2015, 1, 1⟩ none = .neu ∧ verfahren1p ⟨2015, 1, 1⟩ (some ⟨2015, 1, 1⟩) = .neu ∧
    verfahren1p ⟨2014, 12, 31⟩ (some ⟨2014, 12, 31⟩) = .nichtGeregelt ∧ vertrag1p ⟨2014, 12, 31⟩ = .nichtGeregelt ∧
    vertrag1p ⟨2015, 1, 1⟩ = .neu := by decide

/-- Verträge bis 31. Dezember 2015: keine Neuregelung; ab 1. Jänner 2016 schon. -/
theorem anwendung4_abs1q :
    neuregelung1q ⟨2015, 12, 31⟩ = .nichtGeregelt ∧ neuregelung1q ⟨2016, 1, 1⟩ = .neu ∧
    gefahrenauftrag1q ⟨2015, 12, 31⟩ .ja true = none ∧
    gefahrenauftrag1q ⟨2016, 1, 1⟩ .ja true = some (AustrianLawLean.WGG.Durchsetzung14c.gefahrenauftrag .ja true) ∧
    befristeterHoechstbetrag1q ⟨2016, 1, 1⟩ 10000 true false false = some 7500 ∧
    befristeterHoechstbetrag1q ⟨2016, 1, 1⟩ 10000 true true true = some 10000 ∧
    befristeterHoechstbetrag1q ⟨2016, 1, 1⟩ 10000 true true false = some 7500 ∧
    befristeterHoechstbetrag1q ⟨2016, 1, 1⟩ 10000 true false true = some 7500 ∧
    befristeterHoechstbetrag1q ⟨2015, 12, 31⟩ 10000 true false false = none := by decide

/-- Ohne Z 2b ist der Vertragstag für den Gefahrenauftrag ohne Bedeutung: Es gilt `Durchsetzung14c.gefahrenauftrag`; für ältere Verträge mit Z 2b
    ergibt das Modell nichts. -/
theorem anwendung4_gefahrenauftrag_alt (v : Datum) (w : Wertung) (h : Datum.lt ⟨2015, 12, 31⟩ v = false) :
    gefahrenauftrag1q v w false = some (AustrianLawLean.WGG.Durchsetzung14c.gefahrenauftrag w false) ∧
    gefahrenauftrag1q v w true = none := by
  have e : neuregelung1q v = .nichtGeregelt := by simp [neuregelung1q, h]
  have n : (Massgabe.nichtGeregelt != Massgabe.neu) = true := by decide
  exact ⟨by simp [gefahrenauftrag1q], by simp [gefahrenauftrag1q, e, n]⟩

/-- Für ältere Verträge gibt es keinen berechneten befristeten Höchstbetrag, für jeden Betrag und jede Vertragsgestaltung. -/
theorem anwendung4_entgelt_alt (v : Datum) (h : Datum.lt ⟨2015, 12, 31⟩ v = false) (x : Nat) (b u a : Bool) :
    befristeterHoechstbetrag1q v x b u a = none := by
  have e : neuregelung1q v = .nichtGeregelt := by simp [neuregelung1q, h]
  have n : (Massgabe.nichtGeregelt == Massgabe.neu) = false := by decide
  simp [befristeterHoechstbetrag1q, e, n]

/-- Abs 1r: die beiden Stichtage, die Ziffern und die Erledigung. -/
theorem anwendung4_abs1r :
    (∀ z ∈ [Ziffer1r.z1, .z3, .z4, .z6, .z6c, .z7, .z8, .z10, .z11a],
      verfahren1r z ⟨2015, 12, 31⟩ none = .bisherig ∧ verfahren1r z ⟨2016, 1, 1⟩ none = .nichtGeregelt) ∧
    verfahren1r .z1 ⟨2015, 1, 1⟩ (some ⟨2015, 12, 31⟩) = .offen ∧
    verfahren1r .z11 ⟨2016, 6, 30⟩ none = .bisherigNachMassgabe39 ∧ verfahren1r .z11 ⟨2016, 7, 1⟩ none = .nichtGeregelt ∧
    verfahren1r .z11 ⟨2015, 1, 1⟩ (some ⟨2016, 6, 29⟩) = .nichtGeregelt ∧
    verfahren1r .andere ⟨2015, 1, 1⟩ none = .nichtGeregelt := by decide

end AustrianLawLean.WGG.AnwendungSchlussbestimmung
