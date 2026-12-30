import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Was Sanitäter tun dürfen (§§ 9 bis 12, 14, 23, 43)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer 20001744, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 9 (`NOR40253490`), § 10 (`NOR40027451`), § 11 (`NOR40027452`), § 12 (`NOR40027453`),
§ 14 (`NOR40221519`), § 23 (`NOR40027464`), § 43 (`NOR40221521`), § 64 (`NOR40253491`). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 9 Abs 1 Z 1**: „die selbständige und eigenverantwortliche Versorgung und Betreuung kranker, verletzter und sonstiger hilfsbedürftiger
  Personen, die medizinisch indizierter Betreuung bedürfen, vor und während des Transports, einschließlich der fachgerechten
  Aufrechterhaltung und Beendigung liegender Infusionen nach ärztlicher Anordnung sowie der Blutentnahme aus der Kapillare zur
  Notfalldiagnostik“.
* **§ 9 Abs 2** (lebensrettende Sofortmaßnahmen, u. a. „die Defibrillation mit halbautomatischen Geräten“, „solange und soweit ein zur
  selbständigen Berufsausübung berechtigter Arzt nicht zur Verfügung steht. Eine unverzügliche Anforderung des Notarztes ist zu
  veranlassen.“).
* **§ 10 Abs 1** Z 3: „die Verabreichung von für die Tätigkeit als Notfallsanitäter erforderlichen Arzneimitteln, soweit diese zuvor durch den
  für die ärztliche Versorgung zuständigen Vertreter der jeweiligen Einrichtung gemäß § 23 Abs. 1 schriftlich zur Anwendung freigegeben
  wurden (Arzneimittelliste 1),“.
* **§ 11 Abs 1**: allgemeine Notfallkompetenzen „jeweils im Rahmen von Maßnahmen zur unmittelbaren Abwehr von Gefahren für das Leben oder die
  Gesundheit eines Notfallpatienten, soweit das gleiche Ziel durch weniger eingreifende Maßnahmen nicht erreicht werden kann.“
* **§ 11 Abs 2**: „Voraussetzung für die Durchführung allgemeiner Notfallkompetenzen ist 1. die Berechtigung des Notfallsanitäters hiezu auf
  Grund der jeweiligen erfolgreich absolvierten Ausbildung gemäß §§ 38 bis 40 und 2. die Anweisung eines anwesenden Arztes oder 3. sofern ein
  Arzt nicht anwesend ist, die vorangehende Verständigung des Notarztes oder die Veranlassung derselben.“
* **§ 12 Abs 2** Schlusssatz: „Die Berechtigung ist vom erfolgreichen Abschluss der Ausbildung an mit zwei Jahren befristet und darf erst nach
  Überprüfung der Kenntnisse gemäß § 51 Abs. 3 (Rezertifizierung) neuerlich erteilt werden.“
* **§ 12 Abs 3**: „Voraussetzung für die Durchführung der Tätigkeiten gemäß Abs. 1 ist 1. eine schriftliche Ermächtigung durch den für die
  ärztliche Versorgung zuständigen Vertreter der jeweiligen Einrichtung gemäß § 23 Abs. 1 und 2. eine entsprechende Anweisung eines
  anwesenden Arztes oder 3. sofern ein Arzt nicht anwesend ist, die vorangehende Verständigung des Notarztes oder die Veranlassung
  derselben.“
* **§ 14 Abs 3**: „Die berufsmäßige Ausübung von Tätigkeiten des Sanitäters gemäß Abs. 1 Z 2 setzt die erfolgreiche Absolvierung der
  Ausbildung zum Rettungssanitäter gemäß §§ 32 bis 34 bzw. zum Notfallsanitäter gemäß §§ 35 bis 37 und des Berufsmoduls gemäß §§ 43 und 44
  voraus.“
* **§ 23 Abs 1** (Schlussteil zu allen Einrichtungen): „sofern die Aufsicht durch einen Notarzt oder einen sonstigen fachlich geeigneten Arzt
  mit mindestens jeweils fünfjähriger einschlägiger Berufserfahrung gewährleistet ist.“
* **§ 23 Abs 2**: „Die Berufsausübung darf nur im Rahmen eines Dienstverhältnisses erfolgen.“
* **§ 64 Abs 10**: § 14 Abs 4 und § 43 Abs 3 „gelten nur im Rahmen der Bekämpfung der Ausbreitung des Erregers SARS-CoV-2 (COVID-19);
  Berechtigungen auf Grund dieser Bestimmungen bestehen noch weiter, längstens bis zum Ablauf des 31. Dezember 2021.“

## Geltungsbeginn

§ 9 Abs 1 Z 3a und 3b (Abstriche, Blut für Antikörpertests) stehen seit dem 1. Juli 2023 unbefristet im Gesetz (§ 64 Abs 12); vorher
galten sie nur befristet im Rahmen der Pandemie, für diese Tage gibt `taetigkeit` `none`. Alles Übrige: seit dem 1. Juli 2002
(§ 64 Abs 1). Vor diesem Tag `none`. Die Ausnahme vom Berufsmodul bei einer Pandemie (§ 14 Abs 4) stand vom 22. März 2020
an im Gesetz und wirkt nach § 64 Abs 10 längstens bis zum 31. Dezember 2021.

## Lesarten

* **§ 11 Abs 2 und § 12 Abs 3:** „1. … und 2. … oder 3. …“ wird als 1 und (2 oder 3) gelesen: Z 3 tritt nur an die Stelle der Z 2, wenn kein
  Arzt anwesend ist; ein anwesender Arzt ohne Anweisung genügt nicht.
* **§ 9 Abs 2:** „insbesondere“ lässt weitere Maßnahmen offen; die Grenze „solange und soweit ein … Arzt nicht zur Verfügung steht“ wird für die
  lebensrettenden Sofortmaßnahmen nach Abs 1 Z 4 angewandt. Dass der Notarzt anzufordern ist, ist eine Pflicht, keine Bedingung.
* **§ 12 Abs 2, Ende der zwei Jahre:** der zahlengleiche Tag (§ 902 Abs 2 ABGB, am 29. Februar der 28.) ist `offen`, davor ja, danach nein.
  Lief die Berechtigung während des 22. März 2020 bis 21. März 2021, ist wegen § 64 Abs 9 (nicht gerechnet) `offen` statt `nein`.
* **Qualifikation ist nicht Berechtigung:** `taetigkeit` fragt nur, ob die Tätigkeit vom Tätigkeitsbereich gedeckt ist. Ruhen, Entziehung und
  Befristung (§§ 14, 25, 26) sind gesondert zu prüfen (`SanG.Ruhen`, `SanG.Berufsberechtigung`).

## Rechtsprechung

* **VwGH 23. 4. 2013, 2012/09/0162** (ECLI:AT:VWGH:2013:2012090162.X01, zu §§ 9 und 10 SanG): »Die Beförderung eines Verletzten in eine
  Krankenanstalt bzw. die Zuführung zu ärztlicher Hilfe ist eine Dienstpflicht des Notfallsanitäters.« Die Entscheidung betrifft ein
  Disziplinarverfahren und ändert am Modell nichts.
* **VwGH 21. 8. 2014, Ro 2014/11/0068** (ECLI:AT:VWGH:2014:RO2014110068.J01) nennt § 23 Abs 1 Z 1 SanG im Zusammenhang mit Blaulicht; nichts zur
  Aufsicht.
* Abfragen am 30. 12. 2026 unter ‚SanG‘ (VwGH 3 Rechtssätze, LVwG, Justiz 0): sonst nichts zu den §§ 9 bis 12 und 23.

## Befunde

* **Lebensrettende Sofortmaßnahmen nach § 9 Abs 1 Z 4 sind mit anwesendem, verfügbarem Arzt nicht gedeckt** (`sofortmassnahme_mit_arzt`).
* **Eine Anweisung ersetzt nie die eigene Berechtigung** (`ohne_berechtigung_nie_allgemein`).

## Nicht modelliert

* **§ 9 Abs 1 Z 2 und 5** (Übernahme, Sondertransporte) sind nur als Tätigkeiten ohne besondere Voraussetzungen geführt.
* **§ 10 Abs 2** (Begriff Notfallpatient) ist eine Wertung `notfallpatient` des Aufrufers; **§ 13** (Verordnung über weitere Kompetenzen).
* **§ 14 Abs 1** (ehrenamtlich, berufsmäßig, Bundesheer und andere) und **§ 26a** (Großereignisse).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9 bis 12, 14 Abs 3, 23 SanG (Tätigkeitsbereich) | `sofortmassnahme_mit_arzt`, `ohne_berechtigung_nie_allgemein`

namespace AustrianLawLean.SanG.Kompetenzen

open AustrianLawLean.Grundlagen

/-- Antwort auf die Frage, ob eine Tätigkeit gedeckt ist. -/
inductive Antwort where
  | gedeckt
  | nichtGedeckt
  | offen
  deriving DecidableEq, Repr

/-- Qualifikation und Berechtigungen. -/
structure Sanitaeter where
  notfall : Bool
  nka : Bool
  nkv : Bool

/-- Tätigkeiten nach §§ 9 und 10. -/
inductive Grundtaetigkeit where
  | versorgung
  | infusionWeiterfuehren
  | uebernahme
  | sauerstoff
  | abstrich
  | antikoerperBlut
  | sofortmassnahme
  | sondertransport
  | arztUnterstuetzung
  | arzneimittelListe1
  deriving DecidableEq, Repr

/-- Umstände des Einsatzes. -/
structure Lage where
  aerztlicheAnordnung : Bool
  /-- Steht ein zur selbständigen Berufsausübung berechtigter Arzt zur Verfügung? -/
  arztVerfuegbar : Bool
  /-- Arzneimittel schriftlich freigegeben (Liste 1 bzw. 2). -/
  freigegeben : Bool

/-- §§ 9 und 10: Ist die Tätigkeit vom Tätigkeitsbereich gedeckt? -/
def taetigkeit (stichtag : Datum) (s : Sanitaeter) (l : Lage) : Grundtaetigkeit → Option Antwort := fun t =>
  if Datum.lt stichtag ⟨2002, 7, 1⟩ then none
  else
    let j (b : Bool) : Antwort := if b then .gedeckt else .nichtGedeckt
    match t with
    | .versorgung => some .gedeckt
    | .uebernahme => some .gedeckt
    | .sauerstoff => some .gedeckt
    | .sondertransport => some .gedeckt
    | .infusionWeiterfuehren => some (j l.aerztlicheAnordnung)
    | .abstrich => if Datum.lt stichtag ⟨2023, 7, 1⟩ then none else some .gedeckt
    | .antikoerperBlut => if Datum.lt stichtag ⟨2023, 7, 1⟩ then none else some .gedeckt
    | .sofortmassnahme => some (j (!l.arztVerfuegbar))
    | .arztUnterstuetzung => some (j s.notfall)
    | .arzneimittelListe1 => some (j (s.notfall && l.freigegeben))

/-- Die allgemeinen Notfallkompetenzen (§ 11 Abs 1). -/
inductive Allgemein where
  | arzneimittel
  | venenzugang
  deriving DecidableEq, Repr

/-- Umstände einer Notfallkompetenz. -/
structure Einsatz where
  notfallpatient : Wertung.Wertung
  /-- Unmittelbare Abwehr einer Gefahr, die weniger eingreifende Maßnahmen nicht erreichen (§ 11 Abs 1). -/
  erforderlich : Wertung.Wertung
  arztAnwesend : Bool
  arztWeistAn : Bool
  notarztVerstaendigtOderVeranlasst : Bool
  freigegeben : Bool

/-- Ärztliche Seite der § 11 Abs 2 Z 2 und 3 bzw. § 12 Abs 3 Z 2 und 3. -/
def aerztlicherRahmen (e : Einsatz) : Bool :=
  if e.arztAnwesend then e.arztWeistAn else e.notarztVerstaendigtOderVeranlasst

/-- § 11: Durchführung einer allgemeinen Notfallkompetenz. Feststehende Mängel gehen offenen Wertungen vor. -/
def allgemeine (s : Sanitaeter) (k : Allgemein) (e : Einsatz) : Antwort :=
  let berechtigt := s.notfall && (match k with | .arzneimittel => s.nka | .venenzugang => s.nkv)
  let liste := match k with | .arzneimittel => e.freigegeben | .venenzugang => true
  if !berechtigt || !liste || !aerztlicherRahmen e || e.notfallpatient = .nein || e.erforderlich = .nein then .nichtGedeckt
  else if e.notfallpatient = .ja && e.erforderlich = .ja then .gedeckt
  else .offen

/-- § 12 Abs 2: Ist die Berechtigung zur besonderen Notfallkompetenz (Abschluss am `abschluss`) am Tag `stichtag`
noch gültig? Ohne Berücksichtigung einer neuerlichen Erteilung nach Rezertifizierung. -/
def besondereBefristet (abschluss stichtag : Datum) : Wertung.Wertung :=
  let ende := Datum.plusJahre abschluss 2
  if Datum.lt stichtag abschluss then .nein
  else if Datum.lt stichtag ende then .ja
  else if stichtag = ende then .offen
  else if Datum.le abschluss ⟨2021, 3, 21⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen
  else .nein

/-- § 12 Abs 3: Durchführung der Tätigkeiten der besonderen Notfallkompetenz. `berechtigung` ist die nach § 12 Abs 2
bestehende (und nicht ruhende, § 51 Abs 5) Berechtigung. -/
def besondere (s : Sanitaeter) (berechtigung : Wertung.Wertung) (ermaechtigungSchriftlich : Bool) (e : Einsatz) : Antwort :=
  if !(s.notfall && s.nka && s.nkv) || !ermaechtigungSchriftlich || !aerztlicherRahmen e || berechtigung = .nein then
    .nichtGedeckt
  else if berechtigung = .ja then .gedeckt
  else .offen

/-! ## Einrichtung, Dienstverhältnis, Berufsmodul -/

/-- § 23 Abs 1: die Einrichtungen. -/
inductive Einrichtung where
  | samariterbund
  | johanniter
  | malteser
  | rotesKreuz
  | bundesheer
  | gebietskoerperschaft
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Schlussteil: In jeder Einrichtung nur, wenn die Aufsicht eines Notarztes oder geeigneten Arztes mit
mindestens fünfjähriger Berufserfahrung gewährleistet ist. `erfahrungMonate` = einschlägige Berufserfahrung in Monaten. -/
def inEinrichtungZulaessig (_ : Einrichtung) (aufsichtGewaehrleistet : Bool) (erfahrungMonate : Nat) : Bool :=
  aufsichtGewaehrleistet && decide (60 ≤ erfahrungMonate)

/-- § 14 Abs 3 und § 23 Abs 2: berufsmäßige Ausübung. `berufsmodul` = absolviert oder nach § 44 befreit;
`pandemie` = Einsatz bei einer Pandemie (§ 14 Abs 4, § 64 Abs 10: nur COVID-19, längstens bis 31. 12. 2021). -/
def berufsmaessig (stichtag : Datum) (ausbildung berufsmodul dienstverhaeltnis pandemie : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2002, 7, 1⟩ then none
  else
    let ausnahme := pandemie && Datum.le ⟨2020, 3, 22⟩ stichtag && Datum.le stichtag ⟨2021, 12, 31⟩
    some (ausbildung && (berufsmodul || ausnahme) && dienstverhaeltnis)

/-! ## Beispiele an beiden Seiten der Grenzen -/

def rettungssanitaeter : Sanitaeter := ⟨false, false, false⟩
def notfallsanitaeter : Sanitaeter := ⟨true, true, true⟩

example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, false, false⟩ .versorgung = some .gedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨true, false, false⟩ .infusionWeiterfuehren = some .gedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, false, false⟩ .infusionWeiterfuehren = some .nichtGedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, true, false⟩ .sofortmassnahme = some .nichtGedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, false, false⟩ .sofortmassnahme = some .gedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, false, true⟩ .arzneimittelListe1 = some .nichtGedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ notfallsanitaeter ⟨false, false, true⟩ .arzneimittelListe1 = some .gedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ notfallsanitaeter ⟨false, false, false⟩ .arzneimittelListe1 = some .nichtGedeckt := by decide
/-- Abstriche: ab 1. Juli 2023, davor keine Antwort. -/
example : taetigkeit ⟨2023, 7, 1⟩ rettungssanitaeter ⟨false, false, false⟩ .abstrich = some .gedeckt := by decide
example : taetigkeit ⟨2023, 6, 30⟩ rettungssanitaeter ⟨false, false, false⟩ .abstrich = none := by decide
example : taetigkeit ⟨2023, 6, 30⟩ rettungssanitaeter ⟨false, false, false⟩ .antikoerperBlut = none := by decide
example : taetigkeit ⟨2002, 6, 30⟩ rettungssanitaeter ⟨false, false, false⟩ .versorgung = none := by decide

def beispielEinsatz : Einsatz := ⟨.ja, .ja, true, true, false, true⟩

example : allgemeine notfallsanitaeter .arzneimittel beispielEinsatz = .gedeckt := by decide
example : allgemeine notfallsanitaeter .venenzugang { beispielEinsatz with freigegeben := false } = .gedeckt := by decide
example : allgemeine notfallsanitaeter .arzneimittel { beispielEinsatz with freigegeben := false } = .nichtGedeckt := by decide
/-- Arzt anwesend ohne Anweisung: nicht gedeckt, auch wenn der Notarzt verständigt ist. -/
example : allgemeine notfallsanitaeter .arzneimittel
    { beispielEinsatz with arztWeistAn := false, notarztVerstaendigtOderVeranlasst := true } = .nichtGedeckt := by decide
example : allgemeine notfallsanitaeter .arzneimittel
    { beispielEinsatz with arztAnwesend := false, arztWeistAn := false, notarztVerstaendigtOderVeranlasst := true } = .gedeckt := by decide
example : allgemeine notfallsanitaeter .arzneimittel
    { beispielEinsatz with arztAnwesend := false, arztWeistAn := false } = .nichtGedeckt := by decide
example : allgemeine ⟨true, false, true⟩ .arzneimittel beispielEinsatz = .nichtGedeckt := by decide
example : allgemeine ⟨true, true, false⟩ .venenzugang beispielEinsatz = .nichtGedeckt := by decide
example : allgemeine notfallsanitaeter .venenzugang { beispielEinsatz with erforderlich := .offen } = .offen := by decide
example : allgemeine notfallsanitaeter .venenzugang { beispielEinsatz with notfallpatient := .nein } = .nichtGedeckt := by decide

/-- Abschluss 1. März 2025: am 28. Februar 2027 noch gültig, am 1. März 2027 offen, danach nicht. -/
example : besondereBefristet ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ = .ja := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ ⟨2025, 2, 28⟩ = .nein := by decide
/-- Abschluss 29. Februar 2024: Der 28. Februar 2026 ist der Grenztag. -/
example : besondereBefristet ⟨2024, 2, 29⟩ ⟨2026, 2, 27⟩ = .ja := by decide
example : besondereBefristet ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = .offen := by decide
example : besondereBefristet ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = .nein := by decide
/-- Abschluss 2019: die Zeit 2020/2021 wird nicht gerechnet (`offen` statt `nein`). -/
example : besondereBefristet ⟨2019, 1, 1⟩ ⟨2021, 6, 1⟩ = .offen := by decide
/-- Ende 1. März 2020, vor dem 22. März 2020: kein Aufschub. -/
example : besondereBefristet ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ = .nein := by decide

example : besondere notfallsanitaeter .ja true beispielEinsatz = .gedeckt := by decide
example : besondere notfallsanitaeter .ja false beispielEinsatz = .nichtGedeckt := by decide
example : besondere notfallsanitaeter .offen true beispielEinsatz = .offen := by decide
example : besondere notfallsanitaeter .nein true beispielEinsatz = .nichtGedeckt := by decide
example : besondere ⟨true, true, false⟩ .ja true beispielEinsatz = .nichtGedeckt := by decide

example : inEinrichtungZulaessig .rotesKreuz true 60 = true := by decide
example : inEinrichtungZulaessig .rotesKreuz true 59 = false := by decide
example : inEinrichtungZulaessig .sonstige false 240 = false := by decide

example : berufsmaessig ⟨2027, 1, 1⟩ true true true false = some true := by decide
example : berufsmaessig ⟨2027, 1, 1⟩ true false true true = some false := by decide
example : berufsmaessig ⟨2021, 12, 31⟩ true false true true = some true := by decide
example : berufsmaessig ⟨2022, 1, 1⟩ true false true true = some false := by decide
example : berufsmaessig ⟨2020, 3, 21⟩ true false true true = some false := by decide
example : berufsmaessig ⟨2027, 1, 1⟩ true true false false = some false := by decide
example : berufsmaessig ⟨2002, 6, 30⟩ true true true false = none := by decide

/-! ## Sätze -/

/-- § 9 Abs 2: Steht ein Arzt zur Verfügung, deckt Abs 1 Z 4 keine lebensrettende Sofortmaßnahme, für keine Person und an
keinem Tag seit dem 1. Juli 2002. -/
theorem sofortmassnahme_mit_arzt (stichtag : Datum) (h : Datum.lt stichtag ⟨2002, 7, 1⟩ = false) (s : Sanitaeter) (a f : Bool) :
    taetigkeit stichtag s ⟨a, true, f⟩ .sofortmassnahme = some .nichtGedeckt := by
  simp [taetigkeit, h]

example : taetigkeit ⟨2027, 5, 5⟩ notfallsanitaeter ⟨true, true, true⟩ .sofortmassnahme = some .nichtGedeckt :=
  sofortmassnahme_mit_arzt ⟨2027, 5, 5⟩ (by decide) _ _ _

/-- § 11 Abs 2 Z 1: Ohne die eigene Berechtigung zur jeweiligen Kompetenz ist sie nie gedeckt, gleich wie der
ärztliche Rahmen und die Wertungen aussehen. -/
theorem ohne_berechtigung_nie_allgemein (e : Einsatz) (nkv nka : Bool) (nf : Bool) :
    allgemeine ⟨nf, false, nkv⟩ .arzneimittel e = .nichtGedeckt ∧
      allgemeine ⟨nf, nka, false⟩ .venenzugang e = .nichtGedeckt := by
  simp [allgemeine]

example : allgemeine ⟨true, false, true⟩ .arzneimittel beispielEinsatz = .nichtGedeckt :=
  (ohne_berechtigung_nie_allgemein beispielEinsatz true true true).1

end AustrianLawLean.SanG.Kompetenzen
