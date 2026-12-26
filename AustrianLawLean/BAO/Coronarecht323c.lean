import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.CovidFristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sonderregeln wegen COVID-19 (§§ 323c und 323e BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 323c
(`NOR40254854`), § 323e (`NOR40241328`).

Für die später aufgehobenen Abs 2 und 3 die Fassung des § 323c vom 1. April 2020 (`NOR40221537`). Kalender 2020 aus
`FinStrG.CovidFristen` (§ 108 Abs 3 BAO).

Zitate:
* **§ 323c Abs 1 BAO:** „In anhängigen behördlichen Verfahren der Abgabenbehörden werden alle im ordentlichen
  Rechtsmittelverfahren (7. Abschnitt Unterabschnitt A) vorgesehenen Fristen, deren fristauslösendes Ereignis in die Zeit
  nach dem 16. März 2020 fällt, sowie Fristen, die bis zum 16. März noch nicht abgelaufen sind, bis zum Ablauf des
  30. April 2020 unterbrochen.“ „Sie beginnen mit 1. Mai 2020 neu zu laufen.“
* **§ 323c Abs 2 BAO, Fassung April 2020:** Die Abgabenbehörde konnte aussprechen, „dass eine Frist nicht für die in
  Abs. 1 festgelegte Dauer unterbrochen wird“; dann hatte sie „gleichzeitig eine neue angemessene Frist festzusetzen“.
* **§ 323c Abs 4 BAO:** „Ein Verstoß gegen diese Maßnahmen gilt als Störung der Amtshandlung gemäß § 112 Abs. 2.“ Bei
  Verstoß in einer mündlichen Verhandlung „hat der Ausschluss der betreffenden Person unter sinngemäßer Anwendung des
  § 274 Abs. 4 zweiter Satz zu erfolgen.“
* **§ 323c Abs 6 BAO:** „Bis 30. September 2020 sowie von 22. November 2021 bis 31. Dezember 2021 erfüllt eine sonstige
  Gutschrift oder ein Teil einer sonstigen Gutschrift keinen Tilgungstatbestand gemäß § 211 BAO“, wenn ein Rückstand
  besteht, für den ein Ansuchen nach § 212 über FinanzOnline eingebracht oder eine Zahlungserleichterung zuerkannt ist,
  und binnen eines Monats (bei Selbstberechnung oder Prämien gleichzeitig) die Rückzahlung beantragt wurde.
* **§ 323c Abs 12 BAO:** „zwölf angemessenen Monatsraten“, wenn kein Terminverlust vorliegt und der Antrag „bis zum Ende
  der Stundungsfrist, spätestens jedoch am 30. September 2020“ eingebracht wird; bei erheblichen Härten „für weitere sechs
  Monate“.
* **§ 323c Abs 13 BAO:** „ab 15. März 2020 bis 30. Juni 2021 sowie ab 22. November 2021 bis 31. Jänner 2022 keine
  Stundungszinsen“; „Ab 1. Juli 2021 bis 21. November 2021 sowie ab 1. Februar 2022 bis 30. Juni 2024 betragen die
  Stundungszinsen zwei Prozent über dem jeweils geltenden Basiszinssatz pro Jahr.“
* **§ 323c Abs 14 BAO:** Stundungszinsen aus vor dem 15. März 2020 bewilligten Zahlungserleichterungen (Zeit bis
  30. Juni 2021) und Anspruchszinsen für Nachforderungen der Veranlagungszeiträume 2019 oder 2020: „ist von der
  Vorschreibung abzusehen.“
* **§ 323c Abs 15 BAO:** „Für Abgaben mit Fälligkeit zwischen dem 15. März 2020 und 30. Juni 2021 sind abweichend von § 217
  Abs. 2 und 3 keine Säumniszuschläge zu entrichten.“
* **§ 323c Abs 16 BAO:** „Die Abs. 11 bis 15 gelten nicht für Landes- und Gemeindeabgaben.“
* **§ 323e BAO:** Ratenzahlung eines „überwiegend COVID-19-bedingten Abgabenrückstandes“ in zwei Phasen, „längstens
  sechsunddreißig Monate“. Phase 1: Fälligkeit überwiegend zwischen 15. März 2020 und 30. Juni 2021, Antrag vom 10. bis
  30. Juni 2021, Ende 30. September 2022, „zweimal“ Neuverteilung. Phase 2: „zumindest 40%“ entrichtet, kein
  Terminverlust, Antrag „vor dem 31. August 2022“, „längstens einundzwanzig Monate“, glaubhaft, „einmal“ Neuverteilung.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage (26. Dezember 2026, VwGH, Rechtssätze, Suchworte ‚323c BAO‘): kein Treffer. Die Entscheidungstexte sind nicht
durchsucht, BFG und VfGH nicht abgefragt. § 323e: nicht abgefragt.

**Verordnungen** (Ermächtigung im früheren § 323c Abs 5, befristet bis 31. Dezember 2020): Eine Websuche am 26. Dezember
2026 hat keine Verordnung zur Verlängerung der Unterbrechung gezeigt; das Bundesgesetzblatt ist nicht durchgesehen. Das
Modell rechnet nur das Gesetz.

## Befunde

* **Die ganze Frist begann neu (`unterbrechung_beispiele`):** Eine Beschwerdefrist, die am 17. März 2020 geendet hätte,
  lief bis 2. Juni 2020.
* **Eine Frist, die am 16. März 2020 endete, ist nicht eindeutig (`unterbrechung_beispiele`):** ‚bis zum 16. März noch
  nicht abgelaufen‘ lässt offen, ob der 16. März noch dazuzählt. Das Modell antwortet ‚offen‘.
* **Ein Gutschriftsdatum, zwei Grenzen (`gutschrift_am_jahresende`):** Abs 6 nennt ‚bis 31. Dezember 2021‘, Abs 10 Z 2
  ‚vor dem 31. Dezember 2021 verbucht‘. Eine Gutschrift vom 31. Dezember fällt nicht unter Abs 6.

**Annahmen:** Ab 1. Mai 2020 wird wie in `FinStrG.CovidFristen` in zwei Lesarten gezählt (der 1. Mai ist der maßgebende
Tag oder zählt schon mit); liegt die Eingabe dazwischen, ist sie ‚offen‘. Eine Frist, die die Behörde nach Abs 2 alter
Fassung festgesetzt hat, geht vor. ‚Überwiegend‘ heißt mehr als die Hälfte. Anordnungen nach Abs 4 Satz 1 und
Verbuchungen der Gutschriften sind Eingaben.

## Nicht modelliert

Abs 8 (sinngemäße Anwendung des § 215) und Abs 9 (Verweis auf §§ 239, 239a), die Verordnung nach § 323e Abs 4, die
Anfechtungsfreiheit der Raten nach § 323e Abs 2 Z 5 und die Höhe der Zinsen (nur der Aufschlag; Berechnung in
`BAO.Saeumnis`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 323c, 323e BAO | `unterbrechung_beispiele`, `gutschrift_am_jahresende`, `zinsen_und_zuschlaege_beispiele`, `raten_beispiele`

-- @nicht-modelliert p323c/abs1/satz3: Anmerkung zur Aufhebung der Abs 2 und 3
-- @nicht-modelliert p323c/abs4/satz1: Befugnis, Maßnahmen anzuordnen, ohne Voraussetzungen außer der Gefährdungslage
-- @nicht-modelliert p323c/abs4/satz2: Sorgepflicht des Leiters, ohne eigene Rechtsfolge
-- @nicht-modelliert p323c/abs4/satz5: Anmerkung zur Aufhebung des Abs 5
-- @nicht-modelliert p323c/abs8: sinngemäße Anwendung des § 215 Abs 1 bis 3; die Verrechnung ist nicht modelliert
-- @nicht-modelliert p323c/abs9/satz1: sinngemäße Anwendung des § 239 auf Rückzahlungsanträge, reiner Verweis
-- @nicht-modelliert p323c/abs9/satz2: § 239a bleibt unberührt
-- @nicht-modelliert p323c/abs16/satz2: Anmerkung zu den aufgehobenen Abs 17 und 18
-- @nicht-modelliert p323e/abs2/z5: Anfechtungsfreiheit der Ratenzahlungen nach IO und AnfO
-- @nicht-modelliert p323e/abs2/s1: Verweis auf § 212 für das Übrige
-- @nicht-modelliert p323e/abs3/s1: Verweis auf § 212 für das Übrige
-- @nicht-modelliert p323e/abs4: Verordnungsermächtigung zur Form der Glaubhaftmachung

namespace AustrianLawLean.BAO.Coronarecht323c

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BAO.Fristen (Frist fristEnde)
open AustrianLawLean.FinStrG.CovidFristen (kalender2020)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Unterbrechung der Fristen im Rechtsmittelverfahren (Abs 1) -/

/-- Stand einer Frist. -/
inductive Unterbrechung where
  /-- Kein anhängiges behördliches Verfahren oder keine Frist des Rechtsmittelverfahrens. -/
  | nichtAnwendbar
  /-- Die Frist war vor dem 16. März 2020 abgelaufen. -/
  | abgelaufen
  /-- Die Frist endete am 16. März 2020: offen. -/
  | grenztag
  /-- Unterbrochen; sie begann mit 1. Mai 2020 neu. -/
  | unterbrochen
  /-- Das fristauslösende Ereignis liegt nach dem 30. April 2020. -/
  | spaeter
  deriving DecidableEq, Repr

/-- Eine Frist, die die Pandemie treffen konnte. -/
structure Fristfall where
  /-- Anhängiges behördliches Verfahren einer Abgabenbehörde. -/
  behoerdlichAnhaengig : Bool
  /-- Frist des ordentlichen Rechtsmittelverfahrens. -/
  rechtsmittelfrist : Bool
  /-- Fristauslösendes Ereignis. -/
  ereignis : Datum
  /-- Dauer der Frist. -/
  dauer : Frist

/-- § 323c Abs 1: Ist die Frist unterbrochen?
    @key p323c/abs1/satz1 -/
def unterbrechung (f : Fristfall) : Unterbrechung :=
  if !f.behoerdlichAnhaengig || !f.rechtsmittelfrist then .nichtAnwendbar
  else if Datum.lt ⟨2020, 4, 30⟩ f.ereignis then .spaeter
  else if fristEnde kalender2020 f.dauer f.ereignis < tagNr 2020 3 16 then .abgelaufen
  else if fristEnde kalender2020 f.dauer f.ereignis = tagNr 2020 3 16 then .grenztag
  else .unterbrochen

/-- § 323c Abs 1 Satz 2: Ende der neuen Frist, wenn der 1. Mai 2020 der maßgebende Tag ist.
    @key p323c/abs1/satz2 -/
def neuesEnde (d : Frist) : Tag := fristEnde kalender2020 d ⟨2020, 5, 1⟩

/-- Dasselbe, wenn der 1. Mai schon mitzählt. -/
def neuesEndeStreng (d : Frist) : Tag := fristEnde kalender2020 d ⟨2020, 4, 30⟩

/-- Ist die Eingabe rechtzeitig? `festgesetzt`: letzter Tag einer nach Abs 2 alter Fassung neu gesetzten Frist. -/
def rechtzeitig323c (f : Fristfall) (festgesetzt : Option Tag) (eingebracht : Tag) : Wertung :=
  let alt := Wertung.ofBool (decide (eingebracht ≤ fristEnde kalender2020 f.dauer f.ereignis))
  let neu : Wertung := match festgesetzt with
    | some bis => Wertung.ofBool (decide (eingebracht ≤ bis))
    | none => if eingebracht ≤ neuesEndeStreng f.dauer then .ja else if eingebracht ≤ neuesEnde f.dauer then .offen else .nein
  match unterbrechung f with
  | .nichtAnwendbar | .abgelaufen | .spaeter => alt
  | .unterbrochen => neu
  | .grenztag => if alt = neu then alt else .offen

/-! ## Verhandlungen (Abs 4) -/

/-- Folgen eines Verstoßes gegen angeordnete Maßnahmen. -/
inductive Verstossfolge where
  /-- Gilt als Störung der Amtshandlung (§ 112 Abs 2). -/
  | stoerung
  /-- Dazu Ausschluss der Person aus der mündlichen Verhandlung. -/
  | stoerungUndAusschluss
  deriving DecidableEq, Repr

/-- § 323c Abs 4 Satz 3 und 4: Folge eines Verstoßes.
    @key p323c/abs4/satz3
    @key p323c/abs4/satz4 -/
def verstoss (inVerhandlung : Bool) : Verstossfolge :=
  if inVerhandlung then .stoerungUndAusschluss else .stoerung

/-! ## Sonstige Gutschriften (Abs 6 bis 10) -/

/-- Eine sonstige Gutschrift. -/
structure Gutschrift where
  /-- Tag der Verbuchung. -/
  verbuchtAm : Datum
  /-- Bekanntgabe des auslösenden Bescheides oder Erkenntnisses, bei Selbstberechnung die Bekanntgabe. -/
  bekanntgabe : Datum
  /-- Selbstberechnung, Prämie, Vergütung oder Erstattung (Antrag muss gleichzeitig sein). -/
  gleichzeitigNoetig : Bool
  /-- Tag des Rückzahlungsantrags über FinanzOnline; `none`: keiner. -/
  rueckzahlungsantrag : Option Datum
  /-- Rückstand, für den ein Ansuchen nach § 212 über FinanzOnline eingebracht oder eine Zahlungserleichterung
      zuerkannt ist. -/
  rueckstandMitZahlungserleichterung : Bool
  /-- Verrechnung nach § 214 Abs 8 oder Abschreibung (§§ 235, 236). -/
  verrechnungOderAbschreibung : Bool
  /-- Betrag der Gutschrift in Cent. -/
  betrag : Nat
  /-- Auf dem Abgabenkonto verbuchte Einfuhrumsatzsteuer in den Fällen des § 26 Abs 3 und 5 UStG, in Cent. -/
  einfuhrumsatzsteuer : Nat

/-- § 323c Abs 10: Fällt die Gutschrift in ein Zeitfenster?
    @key p323c/abs10/satz1
    @key p323c/abs10/z1
    @key p323c/abs10/z2 -/
def imZeitfenster (g : Gutschrift) : Bool :=
  (Datum.lt g.verbuchtAm ⟨2020, 10, 1⟩ && Datum.lt ⟨2020, 5, 10⟩ g.bekanntgabe) ||
  (Datum.lt g.verbuchtAm ⟨2021, 12, 31⟩ && Datum.lt ⟨2021, 11, 21⟩ g.bekanntgabe)

/-- § 323c Abs 6 Z 2: Rückzahlungsantrag fristgerecht: binnen eines Monats ab Bekanntgabe, bei Selbstberechnung und
    Prämien gleichzeitig.
    @key p323c/abs6/z2 -/
def antragFristgerecht (g : Gutschrift) : Bool :=
  match g.rueckzahlungsantrag with
  | none => false
  | some a =>
    if g.gleichzeitigNoetig then a == g.bekanntgabe
    else decide (a.toTag ≤ fristEnde kalender2020 (.monate 1) g.bekanntgabe)

/-- § 323c Abs 6 und 7: Betrag in Cent, der keinen Tilgungstatbestand nach § 211 erfüllt.
    @key p323c/abs6/satz1
    @key p323c/abs6/z1
    @key p323c/abs7/satz1
    @key p323c/abs7/satz2 -/
def ohneTilgung (g : Gutschrift) : Nat :=
  if imZeitfenster g && g.rueckstandMitZahlungserleichterung && antragFristgerecht g &&
      !g.verrechnungOderAbschreibung then g.betrag - g.einfuhrumsatzsteuer
  else 0

/-! ## Stundungen und Raten (Abs 11 bis 12) -/

/-- § 323c Abs 11 und 11a: Ende einer nach dem 15. März 2020 bewilligten Stundung, die am 30. September oder 1. Oktober
    2020 geendet hätte. `none`: nicht erfasst (auch Landes- und Gemeindeabgaben, Abs 16). `insolvenz`: Tag der
    Insolvenzeröffnung, falls vor dem Ende.
    @key p323c/abs11
    @key p323c/abs11a/satz1
    @key p323c/abs11a/satz3 -/
def stundungVerlaengert (bewilligt altesEnde : Datum) (insolvenz : Option Datum) (landesabgabe : Bool) :
    Option Datum :=
  if !landesabgabe && Datum.lt ⟨2020, 3, 15⟩ bewilligt && (altesEnde == ⟨2020, 9, 30⟩ || altesEnde == ⟨2020, 10, 1⟩)
  then
    some (match insolvenz with
      | some i => if Datum.lt i ⟨2021, 6, 30⟩ then i else ⟨2021, 6, 30⟩
      | none => ⟨2021, 6, 30⟩)
  else none

/-- § 323c Abs 11a Satz 2 und 11b Satz 2: Zahlungsfrist von Abgaben desselben Kontos (`aufStundungskonto`) bzw. solcher,
    die zwischen 1. Oktober 2020 und 31. Mai 2021 fällig werden; `none`: keine Verschiebung. Abs 11 erfasst dazu
    die bis 25. September 2020 verbuchten (bei Vorauszahlungen bis 27. November 2020).
    @key p323c/abs11a/satz2
    @key p323c/abs11b/satz2
    @key p323c/abs11b/satz3 -/
def zahlungsfristBis (faellig : Datum) (aufStundungskonto landesabgabe : Bool) : Option Datum :=
  if !landesabgabe &&
      ((aufStundungskonto && Datum.le ⟨2020, 9, 26⟩ faellig && Datum.le faellig ⟨2021, 5, 31⟩) ||
       (Datum.le ⟨2020, 10, 1⟩ faellig && Datum.le faellig ⟨2021, 5, 31⟩))
  then some ⟨2021, 6, 30⟩ else none

/-- § 323c Abs 11b Satz 1 und 11c: Bis wann ist eine beantragte Stundung abweichend von § 212 Abs 1 zu bewilligen?
    @key p323c/abs11b/satz1
    @key p323c/abs11c -/
def stundungZuBewilligenBis (antragAm : Datum) (landesabgabe : Bool) : Option Datum :=
  if landesabgabe then none
  else if Datum.le ⟨2020, 10, 1⟩ antragAm && Datum.le antragAm ⟨2021, 5, 31⟩ then some ⟨2021, 6, 30⟩
  else if Datum.le ⟨2021, 11, 22⟩ antragAm && Datum.le antragAm ⟨2021, 12, 31⟩ then some ⟨2022, 1, 31⟩
  else none

/-- § 323c Abs 12: Zahl der Monatsraten, auf die ein Anspruch besteht: 12, bei erheblichen Härten ohne Terminverlust
    weitere 6. `ende` ist das Ende der Stundungsfrist.
    @key p323c/abs12/satz1
    @key p323c/abs12/satz2 -/
def ratenAbs12 (antragAm ende : Datum) (fruehererTerminverlust terminverlustDieser : Bool)
    (erheblicheHaerten : Wertung) (landesabgabe : Bool) : Nat × Wertung :=
  if landesabgabe || fruehererTerminverlust || !Datum.le antragAm ende || !Datum.le antragAm ⟨2020, 9, 30⟩ then
    (0, .nein)
  else (12, if terminverlustDieser then .nein else erheblicheHaerten)

/-! ## Zinsen und Säumniszuschläge (Abs 13 bis 16) -/

/-- Stundungszinsen an einem Tag. -/
inductive Stundungszins where
  /-- Keine. -/
  | keine
  /-- Prozentpunkte über dem Basiszinssatz in Basispunkten. -/
  | ueberBasis (bp : Nat)
  /-- Die allgemeine Regel des § 212 Abs 2. -/
  | allgemein
  deriving DecidableEq, Repr

/-- § 323c Abs 13 und 16: Stundungszinsen an einem Tag.
    @key p323c/abs13/satz1
    @key p323c/abs13/satz2
    @key p323c/abs16/satz1 -/
def stundungszins (tag : Datum) (landesabgabe : Bool) : Stundungszins :=
  if landesabgabe then .allgemein
  else if (Datum.le ⟨2020, 3, 15⟩ tag && Datum.le tag ⟨2021, 6, 30⟩) ||
      (Datum.le ⟨2021, 11, 22⟩ tag && Datum.le tag ⟨2022, 1, 31⟩) then .keine
  else if (Datum.le ⟨2021, 7, 1⟩ tag && Datum.le tag ⟨2021, 11, 21⟩) ||
      (Datum.le ⟨2022, 2, 1⟩ tag && Datum.le tag ⟨2024, 6, 30⟩) then .ueberBasis 200
  else .allgemein

/-- § 323c Abs 14 Z 2 und Schlussteil: Anspruchszinsen der Veranlagung eines Jahres: ob die Nachforderungszinsen und
    die Gutschriftszinsen entfallen (Gutschriftszinsen nur, soweit Nachforderungszinsen nicht vorgeschrieben wurden).
    @key p323c/abs14/satz1
    @key p323c/abs14/z2
    @key p323c/abs14/s1/satz1
    @key p323c/abs14/s1/satz2 -/
def anspruchszinsenEntfallen (jahr : Nat) (landesabgabe : Bool) : Bool :=
  !landesabgabe && (jahr == 2019 || jahr == 2020)

/-- § 323c Abs 14 Z 1: Stundungszinsen aus einer vor dem 15. März 2020 bewilligten Zahlungserleichterung für die
    Zeit nach dem 15. März 2020 bis 30. Juni 2021 werden nicht vorgeschrieben.
    @key p323c/abs14/z1 -/
def stundungszinsenAltEntfallen (bewilligt tag : Datum) (landesabgabe : Bool) : Bool :=
  !landesabgabe && Datum.lt bewilligt ⟨2020, 3, 15⟩ && Datum.lt ⟨2020, 3, 15⟩ tag && Datum.le tag ⟨2021, 6, 30⟩

/-- § 323c Abs 15: Entfallen die Säumniszuschläge nach § 217 Abs 2 und 3?
    @key p323c/abs15 -/
def keinSaeumniszuschlag (faellig : Datum) (landesabgabe : Bool) : Bool :=
  !landesabgabe && Datum.le ⟨2020, 3, 15⟩ faellig && Datum.le faellig ⟨2021, 6, 30⟩

/-! ## Ratenzahlungsmodell (§ 323e) -/

/-- § 323e Abs 1 und Abs 2 Z 1: Ist der Rückstand überwiegend zwischen 15. März 2020 und 30. Juni 2021 fällig geworden
    (mehr als die Hälfte)?
    @key p323e/abs1/satz1 -/
def ueberwiegendCovid (covidAnteil gesamt : Nat) : Bool := decide (gesamt < 2 * covidAnteil)

/-- Ergebnis eines Antrags. -/
inductive Ratenergebnis where
  /-- Voraussetzungen erfüllt, mit dem spätesten Ende. -/
  | moeglich
  /-- Nicht nach § 323e. -/
  | nein
  /-- Die Glaubhaftmachung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 323e Abs 1 Satz 3 und Abs 2: Phase 1: Antrag vom 10. bis 30. Juni 2021, keine gleichzeitige
    Zahlungserleichterung nach § 212.
    @key p323e/abs1/satz3
    @key p323e/abs2/satz1
    @key p323e/abs2/z1
    @key p323e/abs2/z2 -/
def phase1 (covidAnteil gesamt : Nat) (antragAm : Datum) (andereZahlungserleichterung : Bool) : Ratenergebnis :=
  if ueberwiegendCovid covidAnteil gesamt && Datum.le ⟨2021, 6, 10⟩ antragAm && Datum.le antragAm ⟨2021, 6, 30⟩ &&
      !andereZahlungserleichterung then .moeglich else .nein

/-- § 323e Abs 2 Z 3 und Abs 3 Z 4: spätestes Ende der Ratenzahlung: Phase 1 am 30. September 2022, Phase 2 höchstens
    21 Monate.
    @key p323e/abs2/z3
    @key p323e/abs3/z4 -/
def laengstensMonate (phase2 : Bool) : Nat := if phase2 then 21 else 15

/-- § 323e Abs 1 Satz 2: Zinsen nach § 323c Abs 13.
    @key p323e/abs1/satz2 -/
def ratenzins (tag : Datum) : Stundungszins := stundungszins tag false

/-- § 323e Abs 2 Z 4 und Abs 3 Z 6: Zahl der Neuverteilungsanträge.
    @key p323e/abs2/z4
    @key p323e/abs3/z6 -/
def neuverteilungen (phase2 : Bool) : Nat := if phase2 then 1 else 2

/-- § 323e Abs 3: Phase 2: Phase 1 gewährt, mindestens 40 Prozent entrichtet, kein Terminverlust, Antrag vor dem
    31. August 2022, Dauer höchstens 21 Monate, Glaubhaftmachung.
    @key p323e/abs3/satz1
    @key p323e/abs3/z1
    @key p323e/abs3/z2
    @key p323e/abs3/z3
    @key p323e/abs3/z5 -/
def phase2 (phase1Gewaehrt : Bool) (entrichtet rueckstand : Nat) (terminverlust : Bool) (antragAm : Datum)
    (dauerMonate : Nat) (glaubhaft : Wertung) : Ratenergebnis :=
  if !phase1Gewaehrt || decide (100 * entrichtet < 40 * rueckstand) || terminverlust ||
      !Datum.lt antragAm ⟨2022, 8, 31⟩ || decide (laengstensMonate true < dauerMonate) then .nein
  else match glaubhaft with
    | .ja => .moeglich
    | .nein => .nein
    | .offen => .offen

/-! ## Sätze -/

/-- Beschwerdefrist (ein Monat): Zustellung 17. Februar 2020 endete gewöhnlich am 17. März, also unterbrochen; neue
    Frist bis 2. Juni. Zustellung 16. Februar: Ende Montag 16. März, offen. Zustellung 14. Februar: Ende Samstag
    14. März, also ebenfalls 16. März, offen. Zustellung 13. Februar: abgelaufen.
    Zustellung 1. Mai: gewöhnlich. -/
theorem unterbrechung_beispiele :
    let f := fun (e : Datum) => ({ behoerdlichAnhaengig := true, rechtsmittelfrist := true, ereignis := e,
                                   dauer := Frist.monate 1 } : Fristfall)
    unterbrechung (f ⟨2020, 2, 17⟩) = .unterbrochen ∧ unterbrechung (f ⟨2020, 2, 16⟩) = .grenztag ∧
    unterbrechung (f ⟨2020, 2, 14⟩) = .grenztag ∧ unterbrechung (f ⟨2020, 2, 13⟩) = .abgelaufen ∧ unterbrechung (f ⟨2020, 5, 1⟩) = .spaeter ∧
    unterbrechung { f ⟨2020, 2, 17⟩ with rechtsmittelfrist := false } = .nichtAnwendbar ∧
    rechtzeitig323c (f ⟨2020, 2, 17⟩) none (tagNr 2020 6 2) = .ja ∧
    rechtzeitig323c (f ⟨2020, 2, 17⟩) none (tagNr 2020 6 3) = .nein ∧
    rechtzeitig323c (f ⟨2020, 2, 16⟩) none (tagNr 2020 3 16) = .ja ∧
    rechtzeitig323c (f ⟨2020, 2, 16⟩) none (tagNr 2020 4 1) = .offen ∧
    rechtzeitig323c (f ⟨2020, 2, 17⟩) (some (tagNr 2020 4 24)) (tagNr 2020 4 25) = .nein := by
  decide +kernel

/-- Muster: Gutschrift verbucht am 1. Juni 2020 aus einem am 25. Mai 2020 bekanntgegebenen Bescheid. -/
def gutschriftMuster : Gutschrift :=
  { verbuchtAm := ⟨2020, 6, 1⟩, bekanntgabe := ⟨2020, 5, 25⟩, gleichzeitigNoetig := false,
    rueckzahlungsantrag := some ⟨2020, 6, 25⟩, rueckstandMitZahlungserleichterung := true,
    verrechnungOderAbschreibung := false, betrag := 100000, einfuhrumsatzsteuer := 0 }

/-- Abs 6, 7 und 10 an den Grenzen: Antrag am 25. Juni 2020 rechtzeitig, am 26. verspätet; EUSt mindert den Betrag. -/
theorem gutschrift_beispiele :
    ohneTilgung gutschriftMuster = 100000 ∧
    ohneTilgung { gutschriftMuster with rueckzahlungsantrag := some ⟨2020, 6, 26⟩ } = 0 ∧
    ohneTilgung { gutschriftMuster with rueckzahlungsantrag := none } = 0 ∧
    ohneTilgung { gutschriftMuster with rueckstandMitZahlungserleichterung := false } = 0 ∧
    ohneTilgung { gutschriftMuster with verrechnungOderAbschreibung := true } = 0 ∧
    ohneTilgung { gutschriftMuster with einfuhrumsatzsteuer := 30000 } = 70000 ∧
    ohneTilgung { gutschriftMuster with bekanntgabe := ⟨2020, 5, 10⟩, rueckzahlungsantrag := some ⟨2020, 5, 10⟩ } = 0 ∧
    ohneTilgung { gutschriftMuster with verbuchtAm := ⟨2020, 10, 1⟩ } = 0 ∧
    ohneTilgung { gutschriftMuster with gleichzeitigNoetig := true, rueckzahlungsantrag := some ⟨2020, 5, 25⟩ }
      = 100000 ∧
    ohneTilgung { gutschriftMuster with gleichzeitigNoetig := true } = 0 := by
  decide +kernel

/-- Befund: Eine am 31. Dezember 2021 verbuchte Gutschrift fällt nicht unter Abs 6, eine am 30. Dezember schon. -/
theorem gutschrift_am_jahresende :
    let g := { gutschriftMuster with bekanntgabe := ⟨2021, 12, 1⟩, rueckzahlungsantrag := some ⟨2021, 12, 30⟩,
                                     verbuchtAm := ⟨2021, 12, 30⟩ }
    ohneTilgung g = 100000 ∧ ohneTilgung { g with verbuchtAm := ⟨2021, 12, 31⟩ } = 0 := by
  decide +kernel

/-- Abs 13 bis 16 an den Grenztagen. -/
theorem zinsen_und_zuschlaege_beispiele :
    stundungszins ⟨2020, 3, 14⟩ false = .allgemein ∧ stundungszins ⟨2020, 3, 15⟩ false = .keine ∧
    stundungszins ⟨2021, 6, 30⟩ false = .keine ∧ stundungszins ⟨2021, 7, 1⟩ false = .ueberBasis 200 ∧
    stundungszins ⟨2021, 11, 22⟩ false = .keine ∧ stundungszins ⟨2022, 2, 1⟩ false = .ueberBasis 200 ∧
    stundungszins ⟨2024, 6, 30⟩ false = .ueberBasis 200 ∧ stundungszins ⟨2024, 7, 1⟩ false = .allgemein ∧
    stundungszins ⟨2020, 6, 1⟩ true = .allgemein ∧ ratenzins ⟨2021, 8, 1⟩ = .ueberBasis 200 ∧
    anspruchszinsenEntfallen 2019 false = true ∧ anspruchszinsenEntfallen 2020 false = true ∧
    anspruchszinsenEntfallen 2018 false = false ∧ anspruchszinsenEntfallen 2021 false = false ∧
    anspruchszinsenEntfallen 2019 true = false ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2020, 3, 16⟩ false = true ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 15⟩ ⟨2020, 3, 16⟩ false = false ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2021, 7, 1⟩ false = false ∧
    keinSaeumniszuschlag ⟨2020, 3, 15⟩ false = true ∧ keinSaeumniszuschlag ⟨2021, 6, 30⟩ false = true ∧
    keinSaeumniszuschlag ⟨2021, 7, 1⟩ false = false ∧ keinSaeumniszuschlag ⟨2020, 6, 1⟩ true = false := by
  decide +kernel

/-- Stundungen und Raten (Abs 11 bis 12). -/
theorem raten_beispiele :
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ none false = some ⟨2021, 6, 30⟩ ∧
    stundungVerlaengert ⟨2020, 3, 15⟩ ⟨2020, 9, 30⟩ none false = none ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 10, 1⟩ (some ⟨2021, 1, 5⟩) false = some ⟨2021, 1, 5⟩ ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ none true = none ∧
    zahlungsfristBis ⟨2020, 9, 26⟩ true false = some ⟨2021, 6, 30⟩ ∧ zahlungsfristBis ⟨2020, 9, 26⟩ false false = none ∧
    zahlungsfristBis ⟨2021, 5, 31⟩ false false = some ⟨2021, 6, 30⟩ ∧ zahlungsfristBis ⟨2021, 6, 1⟩ true false = none ∧
    stundungZuBewilligenBis ⟨2020, 10, 1⟩ false = some ⟨2021, 6, 30⟩ ∧ stundungZuBewilligenBis ⟨2021, 6, 1⟩ false = none ∧
    stundungZuBewilligenBis ⟨2021, 11, 22⟩ false = some ⟨2022, 1, 31⟩ ∧
    stundungZuBewilligenBis ⟨2022, 1, 1⟩ false = none ∧ stundungZuBewilligenBis ⟨2020, 10, 1⟩ true = none ∧
    ratenAbs12 ⟨2020, 9, 30⟩ ⟨2021, 1, 15⟩ false false .ja false = (12, .ja) ∧
    ratenAbs12 ⟨2020, 10, 1⟩ ⟨2021, 1, 15⟩ false false .ja false = (0, .nein) ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2021, 1, 15⟩ false true .ja false = (12, .nein) ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2021, 1, 15⟩ true false .ja false = (0, .nein) := by
  decide +kernel

/-- § 323e: Fälle an den Grenzen und die festen Zahlen. -/
theorem raten323e_beispiele :
    phase1 51 100 ⟨2021, 6, 10⟩ false = .moeglich ∧ phase1 50 100 ⟨2021, 6, 10⟩ false = .nein ∧
    phase1 51 100 ⟨2021, 6, 9⟩ false = .nein ∧ phase1 51 100 ⟨2021, 6, 30⟩ false = .moeglich ∧
    phase1 51 100 ⟨2021, 7, 1⟩ false = .nein ∧ phase1 51 100 ⟨2021, 6, 15⟩ true = .nein ∧
    phase2 true 40 100 false ⟨2022, 8, 30⟩ 21 .ja = .moeglich ∧
    phase2 true 39 100 false ⟨2022, 8, 30⟩ 21 .ja = .nein ∧
    phase2 true 40 100 false ⟨2022, 8, 31⟩ 21 .ja = .nein ∧
    phase2 true 40 100 false ⟨2022, 8, 30⟩ 22 .ja = .nein ∧
    phase2 true 40 100 true ⟨2022, 8, 30⟩ 21 .ja = .nein ∧ phase2 false 40 100 false ⟨2022, 8, 30⟩ 21 .ja = .nein ∧
    phase2 true 40 100 false ⟨2022, 8, 30⟩ 21 .offen = .offen ∧ phase2 true 40 100 false ⟨2022, 8, 30⟩ 21 .nein = .nein ∧
    laengstensMonate false = 15 ∧ laengstensMonate true = 21 ∧ neuverteilungen false = 2 ∧ neuverteilungen true = 1 := by
  decide +kernel

/-- Abs 4: In der Verhandlung kommt zum Störungsfall der Ausschluss. -/
theorem verstoss_beispiele : verstoss true = .stoerungUndAusschluss ∧ verstoss false = .stoerung := by decide

/-- Ereignis am 30. April noch unterbrochen; neue Fristen für eine Woche und drei Monate; Ränder der neuen Frist. -/
theorem unterbrechung_grenztage :
    unterbrechung ⟨true, true, ⟨2020, 4, 30⟩, .monate 1⟩ = .unterbrochen ∧
    neuesEnde (.wochen 1) = tagNr 2020 5 8 ∧
    neuesEndeStreng (.wochen 1) = tagNr 2020 5 7 ∧
    neuesEnde (.monate 3) = tagNr 2020 8 3 ∧
    neuesEndeStreng (.monate 3) = tagNr 2020 7 30 ∧
    rechtzeitig323c ⟨true, true, ⟨2020, 3, 12⟩, .wochen 1⟩ none (tagNr 2020 5 7) = .ja ∧
    rechtzeitig323c ⟨true, true, ⟨2020, 3, 12⟩, .wochen 1⟩ none (tagNr 2020 5 8) = .offen ∧
    rechtzeitig323c ⟨true, true, ⟨2020, 3, 12⟩, .wochen 1⟩ none (tagNr 2020 5 9) = .nein ∧
    rechtzeitig323c ⟨true, true, ⟨2020, 3, 12⟩, .wochen 1⟩ (some (tagNr 2020 5 8)) (tagNr 2020 5 8) = .ja := by
  decide +kernel

/-- Abs 10: beide Zeitfenster an den Rändern. -/
theorem fenster_grenztage :
    imZeitfenster { gutschriftMuster with verbuchtAm := ⟨2020, 9, 30⟩ } = true ∧
    imZeitfenster { gutschriftMuster with bekanntgabe := ⟨2020, 5, 10⟩ } = false ∧
    imZeitfenster { gutschriftMuster with bekanntgabe := ⟨2020, 5, 11⟩ } = true ∧
    imZeitfenster { gutschriftMuster with verbuchtAm := ⟨2021, 12, 1⟩, bekanntgabe := ⟨2021, 11, 21⟩ } = false ∧
    imZeitfenster { gutschriftMuster with verbuchtAm := ⟨2021, 12, 1⟩, bekanntgabe := ⟨2021, 11, 22⟩ } = true ∧
    imZeitfenster { gutschriftMuster with verbuchtAm := ⟨2021, 3, 2⟩, bekanntgabe := ⟨2021, 3, 1⟩ } = false := by
  decide +kernel

/-- Abs 11 bis 12 an den Rändern. -/
theorem stundungen_grenztage :
    stundungVerlaengert ⟨2020, 3, 16⟩ ⟨2020, 9, 30⟩ none false = some ⟨2021, 6, 30⟩ ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ (some ⟨2021, 6, 29⟩) false = some ⟨2021, 6, 29⟩ ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ (some ⟨2021, 6, 30⟩) false = some ⟨2021, 6, 30⟩ ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ (some ⟨2021, 7, 1⟩) false = some ⟨2021, 6, 30⟩ ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ (some ⟨2022, 1, 1⟩) false = some ⟨2021, 6, 30⟩ ∧
    zahlungsfristBis ⟨2020, 9, 25⟩ true false = none ∧
    zahlungsfristBis ⟨2021, 5, 31⟩ true false = some ⟨2021, 6, 30⟩ ∧
    zahlungsfristBis ⟨2020, 9, 30⟩ false false = none ∧
    zahlungsfristBis ⟨2020, 10, 1⟩ false false = some ⟨2021, 6, 30⟩ ∧
    stundungZuBewilligenBis ⟨2020, 9, 30⟩ false = none ∧
    stundungZuBewilligenBis ⟨2021, 5, 31⟩ false = some ⟨2021, 6, 30⟩ ∧
    stundungZuBewilligenBis ⟨2021, 11, 21⟩ false = none ∧
    stundungZuBewilligenBis ⟨2021, 12, 31⟩ false = some ⟨2022, 1, 31⟩ ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2020, 9, 1⟩ false false .ja false = (12, .ja) := by
  decide +kernel

/-- Abs 13 bis 15 an den Rändern. -/
theorem zinsen_grenztage :
    stundungszins ⟨2021, 11, 21⟩ false = .ueberBasis 200 ∧
    stundungszins ⟨2022, 1, 31⟩ false = .keine ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 14⟩ ⟨2020, 3, 16⟩ false = true ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2020, 3, 15⟩ false = false ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2021, 6, 30⟩ false = true ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2019, 6, 30⟩ false = false ∧
    keinSaeumniszuschlag ⟨2020, 3, 14⟩ false = false ∧
    phase2 true 397 1000 false ⟨2022, 8, 30⟩ 21 .ja = .nein := by
  decide +kernel

end AustrianLawLean.BAO.Coronarecht323c
