import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Tätigkeitsbereich und Aufsicht (§§ 9 bis 12, 23)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer `20001744`, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 9 (`NOR40253490`), § 10 (`NOR40027451`), § 11 (`NOR40027452`), § 12 (`NOR40027453`),
§ 23 (`NOR40027464`), § 51 (`NOR40027492`), § 64 (`NOR40253491`). Quelle aller Zitate:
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
* **§ 23 Abs 1** (Schlussteil zu allen Einrichtungen): „sofern die Aufsicht durch einen Notarzt oder einen sonstigen fachlich geeigneten Arzt
  mit mindestens jeweils fünfjähriger einschlägiger Berufserfahrung gewährleistet ist.“

## Geltungsbeginn

§ 9 Abs 1 Z 3a und 3b (Abstriche, Blut für Antikörpertests) stehen seit dem 1. Juli 2023 unbefristet im Gesetz (§ 64 Abs 12); vorher
galten sie nur befristet im Rahmen der Pandemie, für diese Tage gibt `taetigkeit` `none`. Die übrigen Tätigkeiten gelten seit dem
1. Juli 2002 (§ 64 Abs 1); vorher gibt `taetigkeit` `none`. Die Blutentnahme aus der Kapillare (§ 9 Abs 1 Z 1) kam später in das Gesetz und ist
nicht als eigene Tätigkeit geführt (siehe ‚Nicht modelliert‘). `allgemeine`, `besondere`, `besondereBefristet` und `aufsichtAusreichend` prüfen keinen Geltungsbeginn und gelten für heute.

## Lesarten

* **§ 11 Abs 2 und § 12 Abs 3:** „1. … und 2. … oder 3. …“ wird als 1 und (2 oder 3) gelesen: Z 3 tritt nur an die Stelle der Z 2, wenn kein
  Arzt anwesend ist; ein anwesender Arzt ohne Anweisung genügt nicht.
* **§ 9 Abs 2:** „insbesondere“ lässt weitere Maßnahmen offen; die Grenze „solange und soweit ein … Arzt nicht zur Verfügung steht“ wird für die
  lebensrettenden Sofortmaßnahmen nach Abs 1 Z 4 angewandt. Dass der Notarzt anzufordern ist, ist eine Pflicht, keine Bedingung.
* **§ 12 Abs 2, neuerliche Erteilung:** Die Berechtigung nach einer Rezertifizierung gilt wieder zwei Jahre (§ 51 Abs 4: „zur
  weiteren auf zwei Jahre befristeten Ausübung der besonderen Notfallkompetenz Intubation“). Der Tag der letzten Erteilung ist
  Eingabe.
* **§ 12 Abs 2, Ende der zwei Jahre:** der zahlengleiche Tag (§ 902 Abs 2 ABGB, am 29. Februar der 28.) ist `offen`, davor ja, danach nein.
  Lief die Berechtigung während des 22. März 2020 bis 21. März 2021, ist wegen § 64 Abs 9 (nicht gerechnet) bis ein Jahr nach dem
  rechnerischen Ende `offen` statt `nein` (länger als die ausgenommene Zeit kann die Frist nicht werden). Das ist großzügig: War nur ein kurzer Teil
  der Laufzeit ausgenommen, endet die Berechtigung in Wahrheit früher.
* **Qualifikation ist nicht Berechtigung:** `taetigkeit` fragt nur, ob die Tätigkeit vom Tätigkeitsbereich gedeckt ist. Ruhen, Entziehung und
  Befristung (§§ 14, 25, 26) sind gesondert zu prüfen (`SanG.Ruhen`, `SanG.Berufsberechtigung`).

## Rechtsprechung

* **VwGH 23. 4. 2013, 2012/09/0162** (ECLI:AT:VWGH:2013:2012090162.X01, zu §§ 9 und 10 SanG): »Die Beförderung eines Verletzten in eine
  Krankenanstalt bzw. die Zuführung zu ärztlicher Hilfe ist eine Dienstpflicht des Notfallsanitäters.« Die Entscheidung betrifft ein
  Disziplinarverfahren und ändert am Modell nichts.
* **VwGH 21. 8. 2014, Ro 2014/11/0068** (ECLI:AT:VWGH:2014:RO2014110068.J01) nennt § 23 Abs 1 Z 1 SanG im Zusammenhang mit Blaulicht; nichts zur
  Aufsicht.
* Abfragen am 30. 12. 2026 unter ‚SanG‘ (VwGH 3 Rechtssätze, LVwG 12 Treffer, davon 10 gezeigt, Justiz 0): sonst nichts zu den §§ 9 bis 12 und 23.

## Befunde

* **Lebensrettende Sofortmaßnahmen nach § 9 Abs 1 Z 4 sind mit anwesendem, verfügbarem Arzt nicht gedeckt** (`sofortmassnahme_mit_arzt`).
* **Eine Anweisung ersetzt nie die eigene Berechtigung** (`ohne_berechtigung_nie_allgemein`).

## Nicht modelliert

* **§ 9 Abs 1 Z 2 und 5** (Übernahme, Sondertransporte) sind nur als Tätigkeiten ohne besondere Voraussetzungen geführt.
* **§ 9 Abs 1 Z 1, Blutentnahme aus der Kapillare zur Notfalldiagnostik:** eine Lücke. Die Tätigkeit ist im Modell nicht
  geführt; ab wann sie gilt, ist nicht nachgelesen. `taetigkeit` sagt zu ihr nichts.
* **§ 10 Abs 2** (Begriff Notfallpatient) ist eine Wertung `notfallpatient` des Aufrufers; **§ 13** (Verordnung über weitere Kompetenzen).
* **§ 14** (ehrenamtlich oder berufsmäßig, Berufsmodul), **§ 23 Abs 1** (Liste der Einrichtungen) und **Abs 2** (Dienstverhältnis), **§ 26a**.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p10/abs1/satz1: Einleitung der Aufzählung.
* @nicht-modelliert p10/abs1/z4: Betreuung der Geräte und Mitarbeit in der Forschung: keine Tätigkeit am Patienten, keine Bedingung im Text.
* @nicht-modelliert p10/abs1/z5: Betreuung der Geräte und Mitarbeit in der Forschung: keine Tätigkeit am Patienten, keine Bedingung im Text.
* @nicht-modelliert p10/abs2: Begriff Notfallpatient: Wertung `notfallpatient` des Aufrufers.
* @nicht-modelliert p12/abs1: Umschreibung der besonderen Notfallkompetenz; das Modell unterscheidet ihre Maßnahmen nicht.
* @nicht-modelliert p12/abs2/satz1: Einleitung der Aufzählung der Erwerbsvoraussetzungen.
* @nicht-modelliert p23/abs1/satz1: Einleitung der Aufzählung der Einrichtungen.
* @nicht-modelliert p12/abs2/z1: Voraussetzungen des Erwerbs: die Berechtigung ist hier Eingabe; der Zugang zur Ausbildung steht in `SanG.Zulassung`.
* @nicht-modelliert p12/abs2/z2: Voraussetzungen des Erwerbs: die Berechtigung ist hier Eingabe; der Zugang zur Ausbildung steht in `SanG.Zulassung`.
* @nicht-modelliert p23/abs1/z1: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs1/z2: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs1/z3: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs1/z4: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs1/z5: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs1/z6: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs1/z7: Liste der Einrichtungen (Organisationen ohne eigene Bedingung).
* @nicht-modelliert p23/abs2: Dienstverhältnis bei berufsmäßiger Ausübung: die berufsmäßige Ausübung ist nicht aufgenommen.
* @nicht-modelliert p64/abs2: Vorabverordnungen ab Kundmachung: betrifft nur den Verordnungsgeber.
* @nicht-modelliert p64/abs3: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs4: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs5: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs6: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs7: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs8: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs10: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs9: Betrifft § 26 Abs 4, siehe `SanG.Ruhen`.
* @nicht-modelliert p64/abs11: Frühere Fassung zu § 9 Abs 1 Z 3b; vor dem 1. 7. 2023 gibt das Modell für die Abstriche und Blutentnahmen `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9 bis 12, 23 Abs 1 SanG (Tätigkeitsbereich) | `sofortmassnahme_mit_arzt`, `ohne_berechtigung_nie_allgemein`, `neuerlich_erteilt_gilt`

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
  /-- Nach § 55 Abs 1 oder § 58 Abs 1 ohne Defibrillation berechtigt. -/
  ohneDefibrillation : Bool

/-- Tätigkeiten nach §§ 9 und 10. -/
inductive Grundtaetigkeit where
  | versorgung
  | infusionWeiterfuehren
  | uebernahme
  | sauerstoff
  | abstrich
  | antikoerperBlut
  /-- Lebensrettende Sofortmaßnahmen außer der Defibrillation. -/
  | sofortmassnahme
  /-- Defibrillation mit halbautomatischen Geräten (§ 9 Abs 2 Z 2). -/
  | defibrillation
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

/-- §§ 9 und 10: Ist die Tätigkeit vom Tätigkeitsbereich gedeckt?

@key p9/abs1
@key p9/abs2
@key p10/abs1/z1
@key p10/abs1/z2
@key p10/abs1/z3
@key p64/abs1
@key p64/abs12 -/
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
    | .defibrillation => some (j (!l.arztVerfuegbar && !s.ohneDefibrillation))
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

/-- § 11: Durchführung einer allgemeinen Notfallkompetenz. Feststehende Mängel gehen offenen Wertungen vor.

@key p11/abs1
@key p11/abs2 -/
def allgemeine (s : Sanitaeter) (k : Allgemein) (e : Einsatz) : Antwort :=
  let berechtigt := s.notfall && (match k with | .arzneimittel => s.nka | .venenzugang => s.nkv)
  let liste := match k with | .arzneimittel => e.freigegeben | .venenzugang => true
  if !berechtigt || !liste || !aerztlicherRahmen e || e.notfallpatient = .nein || e.erforderlich = .nein then .nichtGedeckt
  else if e.notfallpatient = .ja && e.erforderlich = .ja then .gedeckt
  else .offen

/-- Ergebnis für eine Berechtigung, die am `beginn` erteilt wurde und zwei Jahre gilt, am Tag `stichtag` ab `beginn`. -/
def zweiJahre (beginn stichtag : Datum) : Wertung.Wertung :=
  let ende := Datum.plusJahre beginn 2
  if Datum.lt stichtag ende then .ja
  else if stichtag = ende then .offen
  else if Datum.le beginn ⟨2021, 3, 21⟩ && Datum.le ⟨2020, 3, 22⟩ ende &&
      Datum.le stichtag (Datum.plusJahre ende 1) then .offen
  else .nein

/-- § 12 Abs 2 Schlussteil (mit § 51 Abs 4): Ist die Berechtigung zur besonderen Notfallkompetenz am Tag `stichtag` noch
gültig? `abschluss`: erfolgreicher Abschluss der Ausbildung. `letzteErteilung`: Tag der letzten Erteilung, also der Abschluss
selbst oder eine neuerliche Erteilung nach Rezertifizierung; `none`, wenn nicht angegeben. In den ersten zwei Jahren kommt es
darauf nicht an. Danach ist ohne die Angabe nichts entschieden (`offen`). Liegt die angegebene Erteilung nach dem Stichtag oder
vor dem Abschluss, ist die Lage am Stichtag nicht bekannt (`offen`).

@key p12/abs2/s1 -/
def besondereBefristet (abschluss : Datum) (letzteErteilung : Option Datum) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag abschluss then .nein
  else if Datum.lt stichtag (Datum.plusJahre abschluss 2) then .ja
  else match letzteErteilung with
    | none => .offen
    | some e =>
      if Datum.lt e abschluss || Datum.lt stichtag e then .offen else zweiJahre e stichtag

/-- § 12 Abs 3: Durchführung der Tätigkeiten der besonderen Notfallkompetenz. `berechtigung` ist die nach § 12 Abs 2
bestehende (und nicht ruhende, § 51 Abs 5) Berechtigung.

@key p12/abs3 -/
def besondere (s : Sanitaeter) (berechtigung : Wertung.Wertung) (ermaechtigungSchriftlich : Bool) (e : Einsatz) : Antwort :=
  if !(s.notfall && s.nka && s.nkv) || !ermaechtigungSchriftlich || !aerztlicherRahmen e || berechtigung = .nein then
    .nichtGedeckt
  else if berechtigung = .ja then .gedeckt
  else .offen

/-! ## Aufsicht -/

/-- § 23 Abs 1 Schlussteil, eine notwendige Bedingung für jede Einrichtung: Die Aufsicht eines Notarztes oder
geeigneten Arztes mit mindestens fünfjähriger einschlägiger Berufserfahrung ist gewährleistet. `erfahrungMonate`:
einschlägige Berufserfahrung in Monaten. `true` heißt nicht, dass die Tätigkeit zulässig ist.

@key p23/abs1/s1 -/
def aufsichtAusreichend (aufsichtGewaehrleistet : Bool) (erfahrungMonate : Nat) : Bool :=
  aufsichtGewaehrleistet && decide (60 ≤ erfahrungMonate)

/-! ## Beispiele an beiden Seiten der Grenzen -/

def rettungssanitaeter : Sanitaeter := ⟨false, false, false, false⟩
def notfallsanitaeter : Sanitaeter := ⟨true, true, true, false⟩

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
example : allgemeine ⟨true, false, true, false⟩ .arzneimittel beispielEinsatz = .nichtGedeckt := by decide
example : allgemeine ⟨true, true, false, false⟩ .venenzugang beispielEinsatz = .nichtGedeckt := by decide
example : allgemeine notfallsanitaeter .venenzugang { beispielEinsatz with erforderlich := .offen } = .offen := by decide
example : allgemeine notfallsanitaeter .venenzugang { beispielEinsatz with notfallpatient := .nein } = .nichtGedeckt := by decide

/-- Abschluss 1. März 2025 ohne neuerliche Erteilung: am 28. Februar 2027 noch gültig, am 1. März 2027 offen, danach nicht. -/
example : besondereBefristet ⟨2025, 3, 1⟩ (some ⟨2025, 3, 1⟩) ⟨2027, 2, 28⟩ = .ja := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ (some ⟨2025, 3, 1⟩) ⟨2027, 3, 1⟩ = .offen := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ (some ⟨2025, 3, 1⟩) ⟨2027, 3, 2⟩ = .nein := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ (some ⟨2025, 3, 1⟩) ⟨2025, 2, 28⟩ = .nein := by decide
/-- Ohne Angabe zur letzten Erteilung: in den ersten zwei Jahren ja, danach offen. -/
example : besondereBefristet ⟨2025, 3, 1⟩ none ⟨2027, 2, 28⟩ = .ja := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ none ⟨2027, 3, 1⟩ = .offen := by decide
/-- Angabe nach dem Stichtag oder vor dem Abschluss: offen. -/
example : besondereBefristet ⟨2018, 3, 1⟩ (some ⟨2026, 2, 1⟩) ⟨2023, 6, 1⟩ = .offen := by decide
example : besondereBefristet ⟨2025, 3, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2028, 1, 1⟩ = .offen := by decide
/-- Abschluss 29. Februar 2024: Der 28. Februar 2026 ist der Grenztag. -/
example : besondereBefristet ⟨2024, 2, 29⟩ (some ⟨2024, 2, 29⟩) ⟨2026, 2, 27⟩ = .ja := by decide
example : besondereBefristet ⟨2024, 2, 29⟩ (some ⟨2024, 2, 29⟩) ⟨2026, 2, 28⟩ = .offen := by decide
example : besondereBefristet ⟨2024, 2, 29⟩ (some ⟨2024, 2, 29⟩) ⟨2026, 3, 1⟩ = .nein := by decide
/-- Abschluss 2019: die Zeit 2020/2021 wird nicht gerechnet (`offen` statt `nein`). -/
example : besondereBefristet ⟨2019, 1, 1⟩ (some ⟨2019, 1, 1⟩) ⟨2021, 6, 1⟩ = .offen := by decide
/-- Abschluss 2019, ein Jahr nach dem Ende vorbei: `nein`. -/
example : besondereBefristet ⟨2019, 1, 1⟩ (some ⟨2019, 1, 1⟩) ⟨2022, 1, 2⟩ = .nein := by decide
example : besondereBefristet ⟨2019, 1, 1⟩ (some ⟨2019, 1, 1⟩) ⟨2030, 1, 1⟩ = .nein := by decide
/-- Ende 1. März 2020, vor dem 22. März 2020: kein Aufschub. -/
example : besondereBefristet ⟨2018, 3, 1⟩ (some ⟨2018, 3, 1⟩) ⟨2021, 6, 1⟩ = .nein := by decide

/-- Die Zeit 2020/2021 an ihren Rändern: Erteilung bis 21. März 2021 und Ablauf ab 22. März 2020 gibt `offen`. -/
example : zweiJahre ⟨2021, 3, 21⟩ ⟨2023, 6, 1⟩ = .offen := by decide
example : zweiJahre ⟨2021, 3, 22⟩ ⟨2023, 6, 1⟩ = .nein := by decide
example : zweiJahre ⟨2021, 9, 1⟩ ⟨2023, 10, 1⟩ = .nein := by decide
example : zweiJahre ⟨2018, 3, 22⟩ ⟨2020, 6, 1⟩ = .offen := by decide
example : zweiJahre ⟨2018, 3, 21⟩ ⟨2020, 6, 1⟩ = .nein := by decide
example : zweiJahre ⟨2017, 6, 1⟩ ⟨2019, 8, 1⟩ = .nein := by decide
example : zweiJahre ⟨2019, 1, 1⟩ ⟨2022, 1, 1⟩ = .offen := by decide
/-- Am Tag des Abschlusses und am Tag der neuerlichen Erteilung besteht die Berechtigung. -/
example : besondereBefristet ⟨2025, 3, 1⟩ none ⟨2025, 3, 1⟩ = .ja := by decide
example : besondereBefristet ⟨2018, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ = .ja := by decide

/-- § 12 Abs 2: Wer 2018 abgeschlossen hat und dem die Berechtigung am 1. März 2026 neuerlich erteilt wurde, hat sie am
1. März 2027. Ohne die Angabe zur neuerlichen Erteilung ist das offen. -/
theorem neuerlich_erteilt_gilt :
    besondereBefristet ⟨2018, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2027, 3, 1⟩ = .ja ∧
    besondereBefristet ⟨2018, 3, 1⟩ none ⟨2027, 3, 1⟩ = .offen := by decide
/-- § 55, § 58: ohne Defibrillationsberechtigung nicht. -/
example : taetigkeit ⟨2027, 1, 1⟩ ⟨false, false, false, true⟩ ⟨false, false, false⟩ .defibrillation = some .nichtGedeckt := by decide
example : taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, false, false⟩ .defibrillation = some .gedeckt := by decide
example : besondere notfallsanitaeter .ja true beispielEinsatz = .gedeckt := by decide
example : besondere notfallsanitaeter .ja false beispielEinsatz = .nichtGedeckt := by decide
example : besondere notfallsanitaeter .offen true beispielEinsatz = .offen := by decide
example : besondere notfallsanitaeter .nein true beispielEinsatz = .nichtGedeckt := by decide
example : besondere ⟨true, true, false, false⟩ .ja true beispielEinsatz = .nichtGedeckt := by decide

example : aufsichtAusreichend true 60 = true := by decide
example : aufsichtAusreichend true 59 = false := by decide
example : aufsichtAusreichend false 240 = false := by decide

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
theorem ohne_berechtigung_nie_allgemein (e : Einsatz) (nkv nka nf od : Bool) :
    allgemeine ⟨nf, false, nkv, od⟩ .arzneimittel e = .nichtGedeckt ∧
      allgemeine ⟨nf, nka, false, od⟩ .venenzugang e = .nichtGedeckt := by
  simp [allgemeine]

example : allgemeine ⟨true, false, true, false⟩ .arzneimittel beispielEinsatz = .nichtGedeckt :=
  (ohne_berechtigung_nie_allgemein beispielEinsatz true true true false).1

end AustrianLawLean.SanG.Kompetenzen
