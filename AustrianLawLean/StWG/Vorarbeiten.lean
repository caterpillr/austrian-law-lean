import AustrianLawLean.StWG.Gesetze

/-!
# Starkstromwege: Vorarbeiten, Baubeginn (§§ 5 und 8)

**Fassungen** (RIS, abgerufen am 28. und 29. Dezember 2026; wo keine Dokumentnummer steht, nach der Gesamtfassung):

* Bund: § 5 `NOR12069356`, § 8 `NOR12069359` (ab 1. März 1968). Wien: § 5 `LWI40001643`, § 8 `LWI40001646` (ab 2014).
* Oö: § 5 `LOO40023763`, § 8 `LOO40023765` (ab 1. Jänner 2023), § 21 `LOO12001061`. Stmk: § 5 `LST40005886`.
* Bgld: § 5 `LBG12001598`, § 8 `LBG12001601` (ab 16. März 1971). Vbg: § 5 `LVB40042499` (ab 1. Juli 2022).

**Wortlaut** (Bund, § 5 Abs 1 Satz 2): „Diese Frist kann verlängert werden, wenn die Vorbereitung des Bauentwurfes dies
erfordert und vor Ablauf der Frist darum angesucht wird.“ § 5 Abs 3: „Die Bewilligung ist von der Behörde in der
Gemeinde, in deren Bereich Vorarbeiten durchgeführt werden sollen, spätestens eine Woche vor Aufnahme der Vorarbeiten
durch Anschlag kundzumachen.“ § 8: „ist der voraussichtliche Beginn der Bauarbeiten spätestens eine Woche vorher vom
Inhaber der Baubewilligung durch Anschlag in der Gemeinde kundzumachen.“

Steiermark § 5 Abs 1: „für eine von der Behörde festzusetzende Frist, die 3 Jahre nicht überschreiten darf,“ und
„Diese Frist kann um ein weiteres Jahr verlängert werden“. § 5 Abs 3: „spätestens vier Wochen vor Aufnahme der
Vorarbeiten durch Anschlag kundzumachen.“

Vorarlberg § 5 Abs 6: „Die Veröffentlichungsfrist beträgt zwei Wochen. Mit den Vorarbeiten darf erst nach Ablauf der
Veröffentlichungsfrist begonnen werden.“ Abs 7: „mindestens zwei Wochen vorher vom beabsichtigten Beginn der
Vorarbeiten in Kenntnis zu setzen.“

Wien § 5 Abs 3: „Vor der Entscheidung der Behörde darf mit den Vorarbeiten nicht begonnen werden.“ § 5 Abs 5: „Wegen
Anbringung oder Setzung von Vermarkungszeichen, welche die bisherige Benützung des Grundes oder Gebäudes nicht
behindern, besteht kein Entschädigungsanspruch.“

## Rechtsprechung

* VfGH 14. 10. 2004, V 129/03, ECLI:AT:VFGH:2004:V129.2003 (§ 5 StWG 1968): Die Bewilligung der Vorarbeiten ist gegenüber
  dem Berechtigten Bescheid und gegenüber den Grundeigentümern Verordnung; die Kundmachung nach § 5 Abs 3 ist abschließend.
  Eine fehlerhafte Kundmachung in einer Gemeinde nimmt die Duldungspflicht dort. Das Modell prüft nur den Zeitpunkt der
  Kundmachung, nicht ihre Form.

## Befunde

* Der Vorlauf der Kundmachung vor den Vorarbeiten ist im Burgenland, in Oberösterreich und beim Bund eine Woche, in
  der Steiermark vier Wochen; Wien kennt keinen, Vorarlberg hat eine zweiwöchige
  Veröffentlichungsfrist (`vorlaufKundmachung`).
* In der Steiermark ist die Frist der Vorarbeiten auf drei Jahre begrenzt (Verlängerung um höchstens ein Jahr); die anderen Gesetze nennen keine Höchstdauer (`stmk_frist_hoechstens_drei_jahre`).

## Lesarten

Der Vorlauf ist eine rückwärts gerechnete Frist („spätestens eine Woche vorher“). Fällt der so gerechnete Tag auf ein
Wochenende oder einen Feiertag, ist offen, ob er bleibt, ob der Werktag davor oder (§ 903 ABGB) der Werktag danach gilt:
Bis zum Werktag davor `ja`, danach bis zum nächsten Werktag `offen`. Für Daten vor 2000 `offen`. Die Unterbrechung der
Verfahrensfristen im Frühjahr 2020 (COVID-19-Gesetze) betrifft einen Vorlauf vor eigenen Arbeiten nicht.

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung (`fassungAb`) antwortet jede Funktion mit `none`.

## Nicht modelliert

Die Auflagen und die Übersichtskarten; die Ausweisleistung (Wien § 5 Abs 3); die Schonung; die Höhe der Entschädigung; die Betriebsbeginnsanzeige (Wien § 8 Satz 2); wer die Entschädigung verlangen
kann (Vbg § 5 Abs 8 nimmt Hypothekargläubiger aus).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5 und 8 Starkstromwegegesetze (Vorarbeiten, Baubeginn) | `stmk_frist_hoechstens_drei_jahre`, `vorlauf_eingehalten`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wie viele Tage vor dem Beginn der Vorarbeiten die Kundmachung spätestens erfolgen muss (§ 5 Abs 3; Oberösterreich verlangt
    keinen Anschlag).
    Wien: keine solche Regel; Vorarlberg: stattdessen eine Veröffentlichungsfrist (`vbgSperreAbgelaufen`). -/
def vorlaufKundmachung : Gesetz → Option Nat
  | .bund => some 7
  | .ooe => some 7
  | .bgld => some 7
  | .stmk => some 28
  | .wien => none
  | .vbg => none

/-- Der letzte Tag für die Kundmachung: `tage` Tage vom Beginn rückwärts gerechnet, ohne Verschiebung auf einen Werktag.
    Für Daten vor 2000 liefert `vorlaufGewahrt` `offen`. -/
def rueckwaerts (beginn : Datum) (tage : Nat) : Datum :=
  if beginn.jahr < 2000 then beginn else Datum.ofTag (beginn.toTag - tage)

/-- Die Kundmachung am Tag `kundgemacht` genügt für einen Beginn am Tag `beginn` mit `tage` Tagen Vorlauf. Für Daten vor
    2000 `offen` (die Tagesrechnung zählt erst ab 2000). -/
def vorlaufGewahrt (tage : Nat) (kundgemacht beginn : Datum) : Wertung :=
  if kundgemacht.jahr < 2000 ∨ beginn.jahr < 2000 then .offen
  else
    let tag := rueckwaerts beginn tage
    let werktag := Fristende.vorangehenderWerktag (Fristende.argKalender .offen) tag.toTag
    if Datum.le kundgemacht tag then
      if werktag != tag.toTag && decide (werktag < kundgemacht.toTag) then .offen else .ja
    else if fristOffen tag kundgemacht = .nein then .nein else .offen

/-- § 5 Abs 3 (Bund, Oö, Stmk, Bgld): Ist die Kundmachung rechtzeitig vor dem Beginn? Wien und
    Vorarlberg kennen diese Regel nicht (`offen`). -/
def kundmachungRechtzeitig (g : Gesetz) (stichtag kundgemacht beginn : Datum) : Option Wertung :=
  if giltAm .vorarbeiten g stichtag = false || giltAm .vorarbeiten g beginn = false then none
  else match vorlaufKundmachung g with
    | some tage => some (vorlaufGewahrt tage kundgemacht beginn)
    | none => some .offen

/-- Steiermark § 5 Abs 3 Satz 2: Hat der Bewilligungswerber die Grundeigentümer spätestens vier Wochen vor Aufnahme der
    Vorarbeiten nachweislich schriftlich von der Erteilung der Bewilligung in Kenntnis gesetzt? `schriftlichNachweislich`:
    die Form (Tatsache). Für andere Länder gibt es diese Funktion nicht. -/
def stmkEigentuemerVerstaendigt (stichtag : Datum) (schriftlichNachweislich : Bool) (verstaendigt beginn : Datum) :
    Option Wertung :=
  if giltAm .vorarbeiten .stmk stichtag = false || giltAm .vorarbeiten .stmk beginn = false then none
  else some (if schriftlichNachweislich then vorlaufGewahrt 28 verstaendigt beginn else .nein)

/-- Vorarlberg § 5 Abs 6 (notwendige Bedingung; die Verständigung nach Abs 7 und die Bewilligung prüft diese Funktion nicht):
    Beginn erst nach Ablauf der zweiwöchigen Veröffentlichungsfrist ab `veroeffentlicht`. Vor dem
    1. Juli 2022 begonnene Kundmachungen laufen nach altem Recht (§ 27 Abs 3), hier `none`. -/
def vbgSperreAbgelaufen (stichtag veroeffentlicht beginn : Datum) : Option Wertung :=
  if giltAm .vorarbeiten .vbg stichtag = false || giltAm .vorarbeiten .vbg veroeffentlicht = false then none
  else some (match fristOffen (veroeffentlicht.plusTage 14) beginn with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen)

/-- Vorarlberg § 5 Abs 7: Bei erheblichen Beschädigungen (Erdbohrungen, Ausästungen) zusätzlich Verständigung mindestens
    zwei Wochen vorher. Ohne solche Beschädigungen ist diese Verständigung nicht verlangt (`ja`). -/
def vbgVerstaendigungGewahrt (stichtag : Datum) (erheblicheBeschaedigung : Wertung) (verstaendigt beginn : Datum) :
    Option Wertung :=
  if giltAm .vorarbeiten .vbg stichtag = false then none
  else some (match erheblicheBeschaedigung with
    | .nein => .ja
    | .ja => vorlaufGewahrt 14 verstaendigt beginn
    | .offen => if vorlaufGewahrt 14 verstaendigt beginn = .ja then .ja else .offen)

/-- Wien § 5 Abs 3: Sind Einwendungen erhoben und ist die Entscheidung der Behörde beantragt, darf vor ihr nicht begonnen
    werden. Ohne Antrag sagt der Text nicht, ob die Sperre schon gilt (`offen`). -/
def wienBeginnZulaessig (stichtag : Datum) (einwendungenErhoben entscheidungBeantragt entschieden : Bool) : Option Wertung :=
  if giltAm .vorarbeiten .wien stichtag = false then none
  else some (if einwendungenErhoben && entscheidungBeantragt && !entschieden then .nein else .offen)

/-- § 5 Abs 1: Sind die Voraussetzungen für eine Verlängerung der Frist erfüllt? Die Verlängerung selbst bleibt eine
    Entscheidung der Behörde („kann“). Wien: keine Regel (`offen`). -/
def verlaengerungVoraussetzungen (g : Gesetz) (stichtag : Datum) (erforderlich : Wertung) (antrag fristEnde : Datum) :
    Option Wertung :=
  if giltAm .vorarbeiten g stichtag = false then none
  else if g = .wien then some .offen
  else some (Wertung.und erforderlich (fristOffen fristEnde antrag))

/-- Steiermark § 5 Abs 1: Die erste Frist darf drei Jahre, die Verlängerung ein weiteres Jahr nicht überschreiten. Die
    anderen Gesetze nennen keine Höchstdauer (`offen`). -/
def fristDauerZulaessig (g : Gesetz) (stichtag beginn ende : Datum) : Option Wertung :=
  if giltAm .vorarbeiten g stichtag = false then none
  else if g = .stmk then some (Wertung.ofBool (Datum.le ende (beginn.plusJahre 3)))
  else some .offen

/-- Steiermark § 5 Abs 1 Satz 2: höchstens ein weiteres Jahr über das bisherige Ende hinaus. -/
def stmkVerlaengerungsendeZulaessig (stichtag bisherigesEnde neuesEnde : Datum) : Option Bool :=
  if giltAm .vorarbeiten .stmk stichtag = false then none
  else some (Datum.le neuesEnde (bisherigesEnde.plusJahre 1))

/-- § 8: Vorlauf der Anzeige oder Kundmachung des Baubeginns in Tagen. Steiermark und Vorarlberg: keine solche Regel. -/
def vorlaufBaubeginn : Gesetz → Option Nat
  | .bund => some 7
  | .ooe => some 14
  | .bgld => some 7
  | .wien => some 7
  | .stmk => none
  | .vbg => none

/-- § 8: Ist der Baubeginn rechtzeitig kundgemacht (Bund, Oö) oder angezeigt (Bgld, Wien)? -/
def baubeginnRechtzeitig (g : Gesetz) (stichtag gemeldet beginn : Datum) : Option Wertung :=
  if giltAm .vorarbeiten g stichtag = false || giltAm .vorarbeiten g beginn = false then none
  else match vorlaufBaubeginn g with
    | some tage => some (vorlaufGewahrt tage gemeldet beginn)
    | none => some .offen

/-- § 5 Abs 4 (Bund, Stmk, Bgld), Wien § 5 Abs 5, Oö § 21 Abs 1, Vbg § 5 Abs 8: Entschädigung für die Vorarbeiten. -/
def vorarbeitenEntschaedigung (g : Gesetz) (stichtag : Datum) (unmittelbareBeschraenkung : Wertung)
    (ausgeuebtBeiBewilligung : Bool) (nurVermarkungszeichenOhneBehinderung : Bool) : Option Wertung :=
  if giltAm .vorarbeiten g stichtag = false then none
  else if g = .wien ∧ nurVermarkungszeichenOhneBehinderung = true then some .nein
  else if ausgeuebtBeiBewilligung = false then some .nein
  else some unmittelbareBeschraenkung

/-- Liegt die Kundmachung nicht nach dem rückwärts gerechneten Tag und ist dieser ein Werktag, ist der Vorlauf gewahrt. -/
theorem vorlauf_eingehalten (tage : Nat) (kundgemacht beginn : Datum) (hj : 2000 ≤ kundgemacht.jahr)
    (hb : 2000 ≤ beginn.jahr) (h : Datum.le kundgemacht (rueckwaerts beginn tage) = true)
    (hw : Fristende.vorangehenderWerktag (Fristende.argKalender .offen) (rueckwaerts beginn tage).toTag =
      (rueckwaerts beginn tage).toTag) :
    vorlaufGewahrt tage kundgemacht beginn = .ja := by
  have h1 : ¬ kundgemacht.jahr < 2000 := by omega
  have h2 : ¬ beginn.jahr < 2000 := by omega
  simp [vorlaufGewahrt, h1, h2, h, hw]

/-- Ausgewiesen (entfaltet die Tabelle): Die Steiermark verlangt den vierfachen Vorlauf des Bundes. -/
theorem vorlaufKundmachung_stmk_viermal :
    vorlaufKundmachung .stmk = (vorlaufKundmachung .bund).map (· * 4) := rfl

/-- Eine Frist der Vorarbeiten von mehr als drei Jahren ist in der Steiermark nie zulässig. -/
theorem stmk_frist_hoechstens_drei_jahre (stichtag beginn ende : Datum) (hs : giltAm .vorarbeiten .stmk stichtag = true)
    (h : Datum.le ende (beginn.plusJahre 3) = false) : fristDauerZulaessig .stmk stichtag beginn ende = some .nein := by
  simp [fristDauerZulaessig, hs, h, Wertung.ofBool]

/-- Kundmachung am Montag 2. März 2026, Beginn eine Woche später. -/
example : kundmachungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja := by decide
/-- Kundmachung am Mittwoch 4. März: Beginn am 10. März ist zu früh, am 11. März eine Woche später. -/
example : kundmachungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 10⟩ = some .nein := by decide
example : kundmachungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ = some .ja := by decide
example : kundmachungRechtzeitig .stmk ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja := by decide
example : kundmachungRechtzeitig .stmk ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .nein := by decide
/-- Beginn am Sonntag, 14. März 2027: sieben Tage davor ist der Sonntag 7. März: bis Freitag sicher, bis Montag offen. -/
example : kundmachungRechtzeitig .bund ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 14⟩ = some .ja := by decide
example : kundmachungRechtzeitig .bund ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ ⟨2027, 3, 14⟩ = some .offen := by decide
example : kundmachungRechtzeitig .bund ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ ⟨2027, 3, 14⟩ = some .nein := by decide
example : vorlaufGewahrt 7 ⟨1999, 3, 1⟩ ⟨1999, 3, 20⟩ = .offen := by decide
example : kundmachungRechtzeitig .wien ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .offen := by decide
example : kundmachungRechtzeitig .bund ⟨1960, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = none := by decide
/-- Steiermark: Verständigung am 2. März 2026, Beginn vier Wochen später; ohne nachweisliche Schriftform nicht. -/
theorem stmk_verstaendigung_vier_wochen :
    stmkEigentuemerVerstaendigt ⟨2026, 3, 2⟩ true ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
      stmkEigentuemerVerstaendigt ⟨2026, 3, 2⟩ true ⟨2026, 3, 3⟩ ⟨2026, 3, 30⟩ = some .nein ∧
      stmkEigentuemerVerstaendigt ⟨2026, 3, 2⟩ false ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .nein ∧
      stmkEigentuemerVerstaendigt ⟨1960, 1, 1⟩ true ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = none := by decide

/-- Veröffentlicht am Mittwoch, 4. März 2026: der 18. März ist der letzte Tag der Frist. -/
example : vbgSperreAbgelaufen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 18⟩ = some .nein := by decide
example : vbgSperreAbgelaufen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 19⟩ = some .ja := by decide
example : vbgSperreAbgelaufen ⟨1970, 1, 1⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 19⟩ = none := by decide
example : vbgVerstaendigungGewahrt ⟨2026, 3, 4⟩ .ja ⟨2026, 3, 4⟩ ⟨2026, 3, 18⟩ = some .ja := by decide
example : vbgVerstaendigungGewahrt ⟨2026, 3, 4⟩ .ja ⟨2026, 3, 4⟩ ⟨2026, 3, 11⟩ = some .nein := by decide
example : vbgVerstaendigungGewahrt ⟨2026, 3, 4⟩ .nein ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩ = some .ja := by decide
example : vbgVerstaendigungGewahrt ⟨2026, 3, 4⟩ .offen ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩ = some .offen := by decide
example : wienBeginnZulaessig ⟨2026, 3, 4⟩ true true false = some .nein := by decide
example : wienBeginnZulaessig ⟨2026, 3, 4⟩ true false false = some .offen := by decide
example : wienBeginnZulaessig ⟨2026, 3, 4⟩ true true true = some .offen := by decide
example : verlaengerungVoraussetzungen .bund ⟨2026, 3, 4⟩ .ja ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = some .ja := by decide
example : verlaengerungVoraussetzungen .bund ⟨2026, 3, 4⟩ .ja ⟨2026, 5, 6⟩ ⟨2026, 5, 4⟩ = some .nein := by decide
example : verlaengerungVoraussetzungen .bund ⟨2026, 3, 4⟩ .nein ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = some .nein := by decide
example : verlaengerungVoraussetzungen .wien ⟨2026, 3, 4⟩ .ja ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = some .offen := by decide
example : fristDauerZulaessig .stmk ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ ⟨2029, 4, 1⟩ = some .ja := by decide
example : fristDauerZulaessig .stmk ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ ⟨2029, 4, 2⟩ = some .nein := by decide
example : fristDauerZulaessig .bund ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ ⟨2040, 4, 1⟩ = some .offen := by decide
example : stmkVerlaengerungsendeZulaessig ⟨2026, 3, 4⟩ ⟨2029, 4, 1⟩ ⟨2030, 4, 1⟩ = some true := by decide
example : stmkVerlaengerungsendeZulaessig ⟨2026, 3, 4⟩ ⟨2029, 4, 1⟩ ⟨2030, 4, 2⟩ = some false := by decide
example : baubeginnRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja := by decide
example : baubeginnRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .nein := by decide
example : baubeginnRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja := by decide
example : baubeginnRechtzeitig .stmk ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = some .offen := by decide
example : vorarbeitenEntschaedigung .wien ⟨2026, 3, 2⟩ .ja true true = some .nein := by decide
example : vorarbeitenEntschaedigung .bund ⟨2026, 3, 2⟩ .ja true true = some .ja := by decide
example : vorarbeitenEntschaedigung .stmk ⟨2026, 3, 2⟩ .ja false false = some .nein := by decide
example : vorarbeitenEntschaedigung .vbg ⟨2026, 3, 2⟩ .offen true false = some .offen := by decide

end AustrianLawLean.StWG
