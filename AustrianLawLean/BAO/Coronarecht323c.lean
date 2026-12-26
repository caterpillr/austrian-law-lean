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

**Verordnungen** (Ermächtigung im früheren § 323c Abs 5, befristet bis 31. Dezember 2020): Zwei Websuchen am 26. Dezember
2026 (Suchform: ‚Verordnung BGBl II 2020 § 323c BAO Verlängerung der Unterbrechung der Fristen Bundesminister für
Finanzen‘) haben keine Verordnung zur Verlängerung der Unterbrechung gezeigt; das Bundesgesetzblatt ist nicht
durchgesehen. Das Modell rechnet nur das Gesetz.

## Befunde

* **Die ganze Frist begann neu (`bao323c_unterbrechung_beispiele`):** Eine Beschwerdefrist, die am 17. März 2020 geendet hätte,
  lief bis 2. Juni 2020.
* **Eine Frist, die am 16. März 2020 endete, ist nicht eindeutig (`bao323c_unterbrechung_beispiele`):** ‚bis zum 16. März noch
  nicht abgelaufen‘ lässt offen, ob der 16. März noch dazuzählt. Das Modell antwortet ‚offen‘.
* **Ein Gutschriftsdatum, zwei Grenzen (`gutschrift_am_jahresende`):** Abs 6 nennt ‚bis 31. Dezember 2021‘, Abs 10 Z 2
  ‚vor dem 31. Dezember 2021 verbucht‘. Eine Gutschrift vom 31. Dezember fällt nicht unter Abs 6.

**Annahmen:** § 323c Abs 11b Satz 2 ist wörtlich gelesen: Er nennt ‚Abgaben‘, die in der Zeit fällig werden, ohne eine
Stundung vorauszusetzen. Ab 1. Mai 2020 wird wie in `FinStrG.CovidFristen` in zwei Lesarten gezählt (der 1. Mai ist der maßgebende
Tag oder zählt schon mit); liegt die Eingabe dazwischen, ist sie ‚offen‘. Eine Frist, die die Behörde nach Abs 2 alter
Fassung festgesetzt hat, geht vor. ‚Überwiegend‘ heißt mehr als die Hälfte. Anordnungen nach Abs 4 Satz 1 und
Verbuchungen der Gutschriften sind Eingaben.

## Nicht modelliert

Abs 8 (sinngemäße Anwendung des § 215) und Abs 9 (Verweis auf §§ 239, 239a), die Verordnung nach § 323e Abs 4, die
Anfechtungsfreiheit der Raten nach § 323e Abs 2 Z 5 und die Höhe der Zinsen (nur der Aufschlag; Berechnung in
`BAO.Verzinsung205a`). Die Säumniszuschläge des Abs 15 rechnet `BAO.Saeumnis.ohneZuschlagCovid`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 323c, 323e BAO | `bao323c_unterbrechung_beispiele`, `gutschrift_am_jahresende`, `zinsen_und_zuschlaege_beispiele`, `bao323c_raten_beispiele`, `bao323c_antrag_mit_beantragung`, `bao323c_gutschriftszinsen_nur_insoweit`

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

/-- § 323c Abs 1 Satz 1 auf Tagen: `anhaengig`: behördliches Verfahren mit einer Frist des Rechtsmittelverfahrens;
    `ereignis`: Tag des fristauslösenden Ereignisses; `ende`: letzter Tag ohne Unterbrechung.
    @key p323c/abs1/satz1 -/
def unterbrochenTage (anhaengig : Bool) (ereignis ende : Tag) : Unterbrechung :=
  if !anhaengig then .nichtAnwendbar
  else if tagNr 2020 4 30 < ereignis then .spaeter
  else if tagNr 2020 3 16 < ereignis then .unterbrochen
  else if ende < tagNr 2020 3 16 then .abgelaufen
  else if ende = tagNr 2020 3 16 then .grenztag
  else .unterbrochen

/-- § 323c Abs 1: Ist die Frist unterbrochen? Die Frist wird mit dem Kalender 2020 gerechnet.
    @key p323c/abs1/satz1 -/
def unterbrechung (f : Fristfall) : Unterbrechung :=
  unterbrochenTage (f.behoerdlichAnhaengig && f.rechtsmittelfrist) f.ereignis.toTag
    (fristEnde kalender2020 f.dauer f.ereignis)

/-- § 323c Abs 1 Satz 2: neuer letzter Tag, wenn `rechne` ihn aus dem Auslösetag rechnet; `none`, wenn er davon abhängt,
    ob der Neubeginn am 30. April oder am 1. Mai 2020 gerechnet wird.
    @key p323c/abs1/satz2 -/
def neuerLetzterTag (rechne : Tag → Tag) : Option Tag :=
  if rechne (tagNr 2020 5 1) = rechne (tagNr 2020 4 30) then some (rechne (tagNr 2020 5 1)) else none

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
  /-- Bei Selbstberechnung der Tag der Selbstberechnung und Bekanntgabe, bei Prämien, Vergütungen oder Erstattungen der
      Tag ihrer Beantragung: An diesem Tag muss der Antrag gestellt sein. `none`: keiner dieser Fälle. -/
  gleichzeitigMit : Option Datum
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

/-- § 323c Abs 6 Z 2: Rückzahlungsantrag fristgerecht: binnen eines Monats ab Bekanntgabe; bei Selbstberechnung,
    Prämien, Vergütungen und Erstattungen gleichzeitig (`gleichzeitigMit`).
    @key p323c/abs6/z2 -/
def antragFristgerecht (g : Gutschrift) : Bool :=
  match g.rueckzahlungsantrag with
  | none => false
  | some a =>
    match g.gleichzeitigMit with
    | some d => a == d
    | none => decide (a.toTag ≤ fristEnde kalender2020 (.monate 1) g.bekanntgabe)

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

/-- § 323c Abs 11a Satz 2 und 3, 11b Satz 2 und 3: Zahlungsfrist von Abgaben desselben Kontos (`aufStundungskonto`)
    bzw. solcher, die zwischen 1. Oktober 2020 und 31. Mai 2021 fällig werden; `none`: keine Verschiebung. `insolvenz`:
    Tag der Insolvenzeröffnung; mit ihr endet die gesetzliche Zahlungsfrist. Abs 11 erfasst dazu die bis
    25. September 2020 verbuchten (bei Vorauszahlungen bis 27. November 2020).
    @key p323c/abs11a/satz2
    @key p323c/abs11a/satz3
    @key p323c/abs11b/satz2
    @key p323c/abs11b/satz3 -/
def zahlungsfristBis (faellig : Datum) (aufStundungskonto landesabgabe : Bool) (insolvenz : Option Datum) :
    Option Datum :=
  if !landesabgabe &&
      ((aufStundungskonto && Datum.le ⟨2020, 9, 26⟩ faellig && Datum.le faellig ⟨2021, 5, 31⟩) ||
       (Datum.le ⟨2020, 10, 1⟩ faellig && Datum.le faellig ⟨2021, 5, 31⟩))
  then
    match insolvenz with
    | some i =>
      if Datum.le i faellig then none
      else some (if Datum.lt i ⟨2021, 6, 30⟩ then i else ⟨2021, 6, 30⟩)
    | none => some ⟨2021, 6, 30⟩
  else none

/-- § 323c Abs 11b Satz 1 und 3, 11c: Bis wann ist eine beantragte Stundung abweichend von § 212 Abs 1 zu bewilligen?
    Die Insolvenz beendet die Stundung nur im Fenster des Abs 11b; Abs 11c sagt dazu nichts.
    @key p323c/abs11b/satz1
    @key p323c/abs11b/satz3
    @key p323c/abs11c -/
def stundungZuBewilligenBis (antragAm : Datum) (landesabgabe : Bool) (insolvenz : Option Datum) : Option Datum :=
  if landesabgabe then none
  else if Datum.le ⟨2020, 10, 1⟩ antragAm && Datum.le antragAm ⟨2021, 5, 31⟩ then
    match insolvenz with
    | some i =>
      if Datum.le i antragAm then none
      else some (if Datum.lt i ⟨2021, 6, 30⟩ then i else ⟨2021, 6, 30⟩)
    | none => some ⟨2021, 6, 30⟩
  else if Datum.le ⟨2021, 11, 22⟩ antragAm && Datum.le antragAm ⟨2021, 12, 31⟩ then some ⟨2022, 1, 31⟩
  else none

/-- § 323c Abs 12: Zahl der Monatsraten, auf die ein Anspruch besteht: 12, bei erheblichen Härten ohne Terminverlust
    weitere 6 auf Antrag (`antragWeitere`). `ende` ist das Ende der Stundungsfrist.
    @key p323c/abs12/satz1
    @key p323c/abs12/satz2 -/
def ratenAbs12 (antragAm ende : Datum) (fruehererTerminverlust terminverlustDieser : Bool)
    (antragWeitere : Bool) (erheblicheHaerten : Wertung) (landesabgabe : Bool) : Nat × Wertung :=
  if landesabgabe || fruehererTerminverlust || !Datum.le antragAm ende || !Datum.le antragAm ⟨2020, 9, 30⟩ then
    (0, .nein)
  else (12, if terminverlustDieser || !antragWeitere then .nein else erheblicheHaerten)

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

/-- § 323c Abs 14 Z 2: Entfallen die Nachforderungszinsen der Veranlagung eines Jahres?
    @key p323c/abs14/satz1
    @key p323c/abs14/z2
    @key p323c/abs14/s1/satz1 -/
def nachforderungszinsenEntfallen (jahr : Nat) (landesabgabe : Bool) : Bool :=
  !landesabgabe && (jahr == 2019 || jahr == 2020)

/-- § 323c Abs 14 Schlussteil Satz 2: Betrag der Gutschriftszinsen (in Cent), der nicht festzusetzen ist: nur insoweit,
    als Nachforderungszinsen nach Z 2 nicht vorgeschrieben wurden (`nachforderungszinsenNichtVorgeschrieben`).
    @key p323c/abs14/s1/satz2 -/
def gutschriftszinsenNichtFestzusetzen (jahr : Nat) (landesabgabe : Bool)
    (nachforderungszinsenNichtVorgeschrieben gutschriftszinsen : Nat) : Nat :=
  if nachforderungszinsenEntfallen jahr landesabgabe then
    min gutschriftszinsen nachforderungszinsenNichtVorgeschrieben
  else 0

/-- § 323c Abs 14 Z 1: Stundungszinsen aus einer vor dem 15. März 2020 bewilligten Zahlungserleichterung für die
    Zeit nach dem 15. März 2020 bis 30. Juni 2021 werden nicht vorgeschrieben.
    @key p323c/abs14/z1 -/
def stundungszinsenAltEntfallen (bewilligt tag : Datum) (landesabgabe : Bool) : Bool :=
  !landesabgabe && Datum.lt bewilligt ⟨2020, 3, 15⟩ && Datum.lt ⟨2020, 3, 15⟩ tag && Datum.le tag ⟨2021, 6, 30⟩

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

/-- Spätestes Ende der Ratenzahlung, wie das Gesetz es bestimmt. -/
inductive Laengstens where
  /-- Ein fester Tag. -/
  | bis (d : Datum)
  /-- Eine Zahl von Monaten. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 323e Abs 2 Z 3 und Abs 3 Z 4: Phase 1 endet am 30. September 2022, Phase 2 dauert längstens 21 Monate.
    @key p323e/abs2/z3
    @key p323e/abs3/z4 -/
def laengstens (phase2 : Bool) : Laengstens := if phase2 then .monate 21 else .bis ⟨2022, 9, 30⟩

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
      !Datum.lt antragAm ⟨2022, 8, 31⟩ || decide (21 < dauerMonate) then .nein
  else match glaubhaft with
    | .ja => .moeglich
    | .nein => .nein
    | .offen => .offen

/-! ## Sätze -/

/-- Beschwerdefrist (ein Monat): Zustellung 17. Februar 2020 endete gewöhnlich am 17. März, also unterbrochen; neue
    Frist bis 2. Juni. Zustellung 16. Februar: Ende Montag 16. März, offen. Zustellung 14. Februar: Ende Samstag
    14. März, also ebenfalls 16. März, offen. Zustellung 13. Februar: abgelaufen.
    Zustellung 1. Mai: gewöhnlich. -/
theorem bao323c_unterbrechung_beispiele :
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
  { verbuchtAm := ⟨2020, 6, 1⟩, bekanntgabe := ⟨2020, 5, 25⟩, gleichzeitigMit := none,
    rueckzahlungsantrag := some ⟨2020, 6, 25⟩, rueckstandMitZahlungserleichterung := true,
    verrechnungOderAbschreibung := false, betrag := 100000, einfuhrumsatzsteuer := 0 }

/-- Abs 6, 7 und 10 an den Grenzen: Antrag am 25. Juni 2020 rechtzeitig, am 26. verspätet; EUSt mindert den Betrag. -/
theorem bao323c_gutschrift_beispiele :
    ohneTilgung gutschriftMuster = 100000 ∧
    ohneTilgung { gutschriftMuster with rueckzahlungsantrag := some ⟨2020, 6, 26⟩ } = 0 ∧
    ohneTilgung { gutschriftMuster with rueckzahlungsantrag := none } = 0 ∧
    ohneTilgung { gutschriftMuster with rueckstandMitZahlungserleichterung := false } = 0 ∧
    ohneTilgung { gutschriftMuster with verrechnungOderAbschreibung := true } = 0 ∧
    ohneTilgung { gutschriftMuster with einfuhrumsatzsteuer := 30000 } = 70000 ∧
    ohneTilgung { gutschriftMuster with bekanntgabe := ⟨2020, 5, 10⟩, rueckzahlungsantrag := some ⟨2020, 5, 10⟩ } = 0 ∧
    ohneTilgung { gutschriftMuster with verbuchtAm := ⟨2020, 10, 1⟩ } = 0 ∧
    ohneTilgung { gutschriftMuster with gleichzeitigMit := some ⟨2020, 5, 25⟩, rueckzahlungsantrag := some ⟨2020, 5, 25⟩ }
      = 100000 ∧
    ohneTilgung { gutschriftMuster with gleichzeitigMit := some ⟨2020, 5, 25⟩ } = 0 := by
  decide +kernel

/-- § 323c Abs 6 Z 2: Bei einer Prämie zählt der Tag ihrer Beantragung, nicht die Bekanntgabe: Antrag am Tag der
    Beantragung (10. Juni) ist rechtzeitig, am Tag der Bekanntgabe (25. Mai) nicht. -/
theorem bao323c_antrag_mit_beantragung :
    let g := { gutschriftMuster with gleichzeitigMit := some ⟨2020, 6, 10⟩ }
    ohneTilgung { g with rueckzahlungsantrag := some ⟨2020, 6, 10⟩ } = 100000 ∧
    ohneTilgung { g with rueckzahlungsantrag := some ⟨2020, 5, 25⟩ } = 0 := by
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
    nachforderungszinsenEntfallen 2019 false = true ∧ nachforderungszinsenEntfallen 2020 false = true ∧
    nachforderungszinsenEntfallen 2018 false = false ∧ nachforderungszinsenEntfallen 2021 false = false ∧
    nachforderungszinsenEntfallen 2019 true = false ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2020, 3, 16⟩ false = true ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 15⟩ ⟨2020, 3, 16⟩ false = false ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2021, 7, 1⟩ false = false := by
  decide +kernel

/-- § 323c Abs 14 Schlussteil Satz 2: Ohne nicht vorgeschriebene Nachforderungszinsen sind Gutschriftszinsen 2019
    festzusetzen; sonst nur bis zur Höhe des Nichtvorgeschriebenen nicht. -/
theorem bao323c_gutschriftszinsen_nur_insoweit :
    nachforderungszinsenEntfallen 2019 false = true ∧
    gutschriftszinsenNichtFestzusetzen 2019 false 0 8000 = 0 ∧
    gutschriftszinsenNichtFestzusetzen 2019 false 3000 8000 = 3000 ∧
    gutschriftszinsenNichtFestzusetzen 2020 false 9000 8000 = 8000 ∧
    gutschriftszinsenNichtFestzusetzen 2021 false 3000 8000 = 0 ∧
    gutschriftszinsenNichtFestzusetzen 2019 true 3000 8000 = 0 := by
  decide

/-- Stundungen und Raten (Abs 11 bis 12). -/
theorem bao323c_raten_beispiele :
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ none false = some ⟨2021, 6, 30⟩ ∧
    stundungVerlaengert ⟨2020, 3, 15⟩ ⟨2020, 9, 30⟩ none false = none ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 10, 1⟩ (some ⟨2021, 1, 5⟩) false = some ⟨2021, 1, 5⟩ ∧
    stundungVerlaengert ⟨2020, 4, 1⟩ ⟨2020, 9, 30⟩ none true = none ∧
    zahlungsfristBis ⟨2020, 9, 26⟩ true false none = some ⟨2021, 6, 30⟩ ∧ zahlungsfristBis ⟨2020, 9, 26⟩ false false none = none ∧
    zahlungsfristBis ⟨2021, 5, 31⟩ false false none = some ⟨2021, 6, 30⟩ ∧ zahlungsfristBis ⟨2021, 6, 1⟩ true false none = none ∧
    stundungZuBewilligenBis ⟨2020, 10, 1⟩ false none = some ⟨2021, 6, 30⟩ ∧ stundungZuBewilligenBis ⟨2021, 6, 1⟩ false none = none ∧
    stundungZuBewilligenBis ⟨2021, 11, 22⟩ false none = some ⟨2022, 1, 31⟩ ∧
    stundungZuBewilligenBis ⟨2022, 1, 1⟩ false none = none ∧ stundungZuBewilligenBis ⟨2020, 10, 1⟩ true none = none ∧
    ratenAbs12 ⟨2020, 9, 30⟩ ⟨2021, 1, 15⟩ false false true .ja false = (12, .ja) ∧
    ratenAbs12 ⟨2020, 10, 1⟩ ⟨2021, 1, 15⟩ false false true .ja false = (0, .nein) ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2021, 1, 15⟩ false true true .ja false = (12, .nein) ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2021, 1, 15⟩ true false true .ja false = (0, .nein) ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2021, 1, 15⟩ false false false .ja false = (12, .nein) := by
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
    laengstens false = .bis ⟨2022, 9, 30⟩ ∧ laengstens true = .monate 21 ∧ neuverteilungen false = 2 ∧ neuverteilungen true = 1 := by
  decide +kernel

/-- Abs 4: In der Verhandlung kommt zum Störungsfall der Ausschluss. -/
theorem bao323c_verstoss_beispiele : verstoss true = .stoerungUndAusschluss ∧ verstoss false = .stoerung := by decide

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

/-- Der 16. März und der Tag davor als letzter Tag; § 323c Abs 1 Satz 2 rechnet nur mit dem 30. April und dem 1. Mai 2020;
    die Insolvenz endet die Frist auch noch am 29. Juni 2021, danach bleibt der 30. Juni. -/
theorem bao323c_weitere_grenztage :
    unterbrochenTage true (tagNr 2020 3 16) (tagNr 2020 3 16) = .grenztag ∧
    unterbrochenTage true (tagNr 2020 2 10) (tagNr 2020 3 15) = .abgelaufen ∧
    neuerLetzterTag (fun t => if t = tagNr 2020 4 30 ∨ t = tagNr 2020 5 1 then 100 else t) = some 100 ∧
    neuerLetzterTag (fun t => t + 10) = none ∧
    zahlungsfristBis ⟨2020, 11, 2⟩ false false (some ⟨2021, 6, 29⟩) = some ⟨2021, 6, 29⟩ ∧
    stundungZuBewilligenBis ⟨2020, 11, 2⟩ false (some ⟨2021, 6, 29⟩) = some ⟨2021, 6, 29⟩ ∧
    stundungZuBewilligenBis ⟨2020, 11, 2⟩ false (some ⟨2022, 1, 5⟩) = some ⟨2021, 6, 30⟩ := by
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
    zahlungsfristBis ⟨2020, 9, 25⟩ true false none = none ∧
    zahlungsfristBis ⟨2021, 5, 31⟩ true false none = some ⟨2021, 6, 30⟩ ∧
    zahlungsfristBis ⟨2020, 9, 30⟩ false false none = none ∧
    zahlungsfristBis ⟨2020, 10, 1⟩ false false none = some ⟨2021, 6, 30⟩ ∧
    stundungZuBewilligenBis ⟨2020, 9, 30⟩ false none = none ∧
    stundungZuBewilligenBis ⟨2021, 5, 31⟩ false none = some ⟨2021, 6, 30⟩ ∧
    stundungZuBewilligenBis ⟨2021, 11, 21⟩ false none = none ∧
    stundungZuBewilligenBis ⟨2021, 12, 31⟩ false none = some ⟨2022, 1, 31⟩ ∧
    ratenAbs12 ⟨2020, 9, 1⟩ ⟨2020, 9, 1⟩ false false true .ja false = (12, .ja) ∧
    zahlungsfristBis ⟨2020, 11, 2⟩ false false (some ⟨2020, 11, 2⟩) = none ∧
    zahlungsfristBis ⟨2020, 11, 2⟩ false false (some ⟨2021, 1, 5⟩) = some ⟨2021, 1, 5⟩ ∧
    zahlungsfristBis ⟨2020, 11, 2⟩ false false (some ⟨2022, 1, 5⟩) = some ⟨2021, 6, 30⟩ ∧
    stundungZuBewilligenBis ⟨2020, 11, 2⟩ false (some ⟨2020, 11, 2⟩) = none ∧
    stundungZuBewilligenBis ⟨2020, 11, 2⟩ false (some ⟨2021, 1, 5⟩) = some ⟨2021, 1, 5⟩ ∧
    stundungZuBewilligenBis ⟨2021, 12, 1⟩ false (some ⟨2021, 11, 30⟩) = some ⟨2022, 1, 31⟩ := by
  decide +kernel

/-- Abs 13 bis 15 an den Rändern. -/
theorem zinsen_grenztage :
    stundungszins ⟨2021, 11, 21⟩ false = .ueberBasis 200 ∧
    stundungszins ⟨2022, 1, 31⟩ false = .keine ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 14⟩ ⟨2020, 3, 16⟩ false = true ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2020, 3, 15⟩ false = false ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2021, 6, 30⟩ false = true ∧
    stundungszinsenAltEntfallen ⟨2020, 3, 1⟩ ⟨2019, 6, 30⟩ false = false ∧
    phase2 true 397 1000 false ⟨2022, 8, 30⟩ 21 .ja = .nein := by
  decide +kernel

end AustrianLawLean.BAO.Coronarecht323c
