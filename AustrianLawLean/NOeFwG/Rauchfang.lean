import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NOeFwG.Feuerbeschau

/-!
# NÖ Feuerwehrgesetz 2015: Überprüfen und Kehren, Ausbrennen, Mängel (§§ 17 bis 21)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 27. Dezember 2026. Dokumente:
§ 17 `LNO40015094`, § 18 `LNO40015095`, § 19 `LNO40015096`, § 20 `LNO40015097`, § 21 `LNO40015098`.

## Geltungsbeginn

§§ 17 bis 21 seit 1. Jänner 2016 (§ 88 Abs 1; dieselben Dokumente in der Fassung vom 2. Jänner 2016). Die Funktionen geben
davor `none`.

**§ 17 Abs 1 NÖ FG 2015 (Auszug):** „Luftschächte sind im Hinblick auf sich darin sammelnde brennbare Rückstände zu
überprüfen und bei Gefahr gegebenenfalls zu kehren, wenn sie sich in Gebäuden befinden, die mehr als zwei oberirdische
Geschoße oder mehr als zwei Wohnungen aufweisen.“
**§ 18 Abs 2 NÖ FG 2015 (Auszug):** „Überprüfungsgegenstände, die länger als ein Jahr unbenützt sind, unterliegen nicht der
Überprüfungspflicht.“
**§ 18 Abs 3 NÖ FG 2015:** „Der Rauchfangkehrer hat dem Eigentümer oder Nutzungsberechtigten des Bauwerks die
Überprüfungstermine spätestens zwei Wochen vorher bekannt zu geben .“
**§ 19 Abs 2 NÖ FG 2015:** „Das Ausbrennen ist verboten , wenn damit eine erhöhte Brandgefahr verbunden ist, so insbesondere
bei Dunkelheit, starkem Wind oder anhaltend trockener Witterung.“

## Lesarten

* **§ 18 Abs 2:** „länger als ein Jahr“: die Pflicht entfällt erst nach dem gleich bezeichneten Tag ein Jahr nach dem letzten
  Gebrauch.
* **§ 17 Abs 3 Satz 2:** Wer die Bekanntgabe schuldet, sagt der passive Satz nicht; nach Satz 1 und 3 der Eigentümer oder
  Nutzungsberechtigte. § 85 Abs 1 nennt dafür keine eigene Ziffer.
* **§ 18 Abs 2 Satz 2:** Die Anzeige betrifft die Gegenstände des Satz 1 (länger als ein Jahr unbenützt). Sie ist eine
  eigene Pflicht und ändert die Pflichtfreiheit nicht (Rechtsprechung unten). Eine Frist nennt der Satz nicht.
* **§ 18 Abs 3:** zwei Wochen sind 14 Tage zwischen Bekanntgabe und Termin; an freien Tagen rückwärts offen.
* **§ 19 Abs 1 Z 1:** Ansätze, die nicht mehr entfernbar sind, und Selbstentzündungsgefahr müssen zusammen vorliegen.
* **§ 19 Abs 2:** Dunkelheit, starker Wind und anhaltende Trockenheit genügen als Beispiele für erhöhte Brandgefahr
  (‚insbesondere‘). Das Verbot gilt ohne Rücksicht auf den Grund zum Ausbrennen.
* **§ 20 Abs 2:** die Bestätigung durch Unterschrift ist nach jeder erfolgten Überprüfung oder Kehrung geschuldet; eine
  Verwaltungsübertretung dazu nennt § 85 nicht.

## Nicht modelliert

* § 18 Abs 1: die Überprüfungsperioden stehen in einer Verordnung der Landesregierung.
* § 17 Abs 5 (Schonung der Benützer), § 18 Abs 4 (neuer Termin; die Strafbarkeit in `NOeFwG.Strafen`), § 19 Abs 3 und 4,
  § 20 Abs 1 (Aufzeichnungen des Rauchfangkehrers) und Abs 2 Satz 2 (Aushändigen der Ergebnisse), § 21 Abs 1 (Bekanntgabe an den Eigentümer) und Abs 2, soweit er auf § 15 Abs 3 und 4 verweist
  (diese in `NOeFwG.Feuerbeschau`).
* § 17 Abs 2: welche Rauchfangkehrer berechtigt sind (§ 120 GewO 1994).

@nicht-modelliert 20001094/p17/abs1/satz1: Zweck der Überprüfung und Kehrung (Ablagerungen, Abgase), ohne Rechengröße.
@nicht-modelliert 20001094/p17/abs3/satz1: Pflicht, einen Rauchfangkehrer zu beauftragen, ohne weitere Rechengröße; die Folge versäumter Arbeiten in `NOeFwG.Strafen`.
@nicht-modelliert 20001094/p17/abs3/satz3: Pflicht, die Termine zu veranlassen und den Rauchfangkehrer ungehindert arbeiten zu lassen; die Folge der Säumnis in `NOeFwG.Strafen`.
@nicht-modelliert 20001094/p17/abs5: Schonung der Benützer, ohne Rechtsfolge.
@nicht-modelliert 20001094/p18/abs1: Überprüfungsperioden durch Verordnung der Landesregierung.
@nicht-modelliert 20001094/p18/abs4: Neuer Termin bei Verhinderung; die Folge in `NOeFwG.Strafen`.
@nicht-modelliert 20001094/p20/abs1: Inhalt der Aufzeichnungen des Rauchfangkehrers, ohne Rechtsfolge im Modell.
@nicht-modelliert 20001094/p20/abs2/satz2: Anspruch auf Aushändigung der Ergebnisse, ohne weiteres Merkmal.
@nicht-modelliert 20001094/p21/abs1: Pflicht zur Bekanntgabe an den Eigentümer.
@nicht-modelliert 20001094/p19/abs3: Verständigungspflicht des Rauchfangkehrers vor dem Ausbrennen.
@nicht-modelliert 20001094/p19/abs4: Untersuchung und Befund bei der Errichtung (Baurecht).

## Rechtsprechung

Abfrage ‚NÖ Feuerwehrgesetz Rauchfangkehrer‘ im RIS am 27. Dezember 2026 (LVwG 29 Treffer).

* LVwG Niederösterreich LVwG-S-1094/001-2026, 4. 8. 2026: »Somit bestand nach dem eindeutigen Wortlaut des § 18 Abs. 2 NÖ FG 2015 keine Überprüfungspflicht.« (ECLI:AT:LVWGNI:2026:LVwG.S.1094.001.2026), obwohl die Nichtbenützung nicht
  schriftlich angezeigt war. `unbenuetztOhnePflicht` hängt darum nicht von der Anzeige ab.
-/

-- Modultabelle: §§ 17 bis 21 NÖ FG 2015 (Kehrpflicht, Luftschächte, unbenützte Feuerstätten, Kehrtermine, Ausbrennen, Mängel) | `luftschacht_gdw`, `ausbrennen_nie_bei_witterung`

namespace AustrianLawLean.NOeFwG.Rauchfang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 88 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2016, 1, 1⟩

/-- § 17 Abs 1 Satz 2: Luftschächte sind nur in Gebäuden mit mehr als zwei oberirdischen Geschoßen oder mehr als zwei
Wohnungen zu überprüfen.
@key 20001094/p17/abs1/satz2 -/
def luftschachtPflicht (tag : Datum) (geschosse wohnungen : Nat) : Option Bool :=
  if Datum.lt tag giltAb then none else some (decide (2 < geschosse) || decide (2 < wohnungen))

/-- Die Pflicht besteht genau bei mehr als zwei Geschoßen oder mehr als zwei Wohnungen. -/
theorem luftschacht_gdw (geschosse wohnungen : Nat) :
    luftschachtPflicht ⟨2026, 1, 1⟩ geschosse wohnungen = some true ↔ 2 < geschosse ∨ 2 < wohnungen := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide
  simp [luftschachtPflicht, hd]

/-- Die Arbeit, um die es geht. -/
inductive Arbeit where
  /-- Überprüfung. -/
  | ueberpruefen
  /-- Kehren. -/
  | kehren
  deriving DecidableEq, Repr

/-- § 17 Abs 2: Muss ein Rauchfangkehrer beigezogen werden? Nur das Kehren von raumluftabhängigen Öfen und lösbaren
Verbindungsstücken darf ohne ihn geschehen.
@key 20001094/p17/abs2 -/
def rauchfangkehrerNoetig (tag : Datum) (arbeit : Arbeit) (ofenOderLoesbaresStueck : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else
  some (!(decide (arbeit = .kehren) && ofenOderLoesbaresStueck))

/-- § 17 Abs 3 Satz 2: Ist die Bekanntgabe an die Gemeinde erfüllt? Auftrag und Wechsel des Rauchfangkehrers sind
‚unverzüglich‘ bekannt zu geben; ohne beides ist nichts zu melden.
@key 20001094/p17/abs3/satz2 -/
def bekanntgabeErfuellt (tag : Datum) (auftragErteilt kehrerGewechselt : Bool) (unverzueglich : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (if auftragErteilt || kehrerGewechselt then unverzueglich else .ja)

/-- § 18 Abs 2 Satz 2: Ist die Nichtbenützung dem Rauchfangkehrer schriftlich angezeigt, soweit sie anzuzeigen ist
(länger als ein Jahr unbenützt)?
@key 20001094/p18/abs2/satz2 -/
def nichtbenuetzungAngezeigt (tag : Datum) (laengerAlsEinJahrUnbenuetzt schriftlichAngezeigt : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (!laengerAlsEinJahrUnbenuetzt || schriftlichAngezeigt)

/-- § 17 Abs 4: Ablagerungen nach Bedarf, mindestens aber einmal jährlich ausräumen; `monate` seit dem letzten Ausräumen.
@key 20001094/p17/abs4 -/
def ausraeumenNoetig (tag : Datum) (monate : Nat) (bedarf : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (Wertung.oder (Wertung.ofBool (decide (12 ≤ monate))) bedarf)

/-- § 18 Abs 2: Entfällt die Überprüfungspflicht für einen länger als ein Jahr unbenützten Gegenstand am Tag `tag`?
@key 20001094/p18/abs2/satz1 -/
def unbenuetztOhnePflicht (letzteBenuetzung tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb then none else some (Datum.lt (Datum.plusJahre letzteBenuetzung 1) tag)

/-- § 18 Abs 2 Satz 3: Nur ein länger als ein Jahr unbenützter Gegenstand ist vor der Wiederbenützung zu prüfen. Ergebnis:
Ist diese Prüfpflicht erfüllt? (Was bei schlechtem Befund gilt, sagt der Satz nicht.)
@key 20001094/p18/abs2/satz3 -/
def pruefungVorWiederbenuetzungErfuellt (tag : Datum) (laengerAlsEinJahrUnbenuetzt geprueft : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (!laengerAlsEinJahrUnbenuetzt || geprueft)

/-- § 18 Abs 3: Wurde der Überprüfungstermin mindestens zwei Wochen vorher bekannt gegeben? Rückwärtsfrist: fällt der
vierzehnte Tag davor auf einen freien Tag und liegt die Bekanntgabe zwischen dem vorangehenden Werktag und ihm, ist es offen. Bekanntgaben vor 2000: `none` (Kalender).
@key 20001094/p18/abs3 -/
def terminRechtzeitigBekannt (bekanntgabe termin : Datum) : Option Wertung :=
  if Datum.lt termin giltAb || decide (bekanntgabe.jahr < 2000) then none else
  some ((Fristfunktion.rueckwaerts.ende argKalender (termin.toTag - 14)).rechtzeitig bekanntgabe.toTag)

/-- Zustand der Abgasanlage. -/
structure Anlage where
  belagErkennbar : Bool
  mitKehrwerkzeugNichtEntfernbar : Bool
  selbstentzuendungsgefahr : Bool
  zuEng : Bool
  dunkel : Bool
  starkerWind : Bool
  anhaltendTrocken : Bool
  sonstErhoehteBrandgefahr : Wertung
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Z 1 und 2: Gründe, eine Abgasanlage auszubrennen.
@key 20001094/p19/abs1 -/
def ausbrennenGeboten (tag : Datum) (a : Anlage) : Option Bool :=
  if Datum.lt tag giltAb then none else
  some ((a.belagErkennbar && a.mitKehrwerkzeugNichtEntfernbar && a.selbstentzuendungsgefahr) || a.zuEng)

/-- § 19 Abs 2: Ausbrennen ist verboten, wenn damit eine erhöhte Brandgefahr verbunden ist.
@key 20001094/p19/abs2 -/
def ausbrennenVerboten (tag : Datum) (a : Anlage) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.oder (Wertung.ofBool (a.dunkel || a.starkerWind || a.anhaltendTrocken)) a.sonstErhoehteBrandgefahr)

/-- § 19 Abs 1 und 2: Darf jetzt ausgebrannt werden? Vorausgesetzt ist die Verständigung nach Abs 3. Das Verbot des Abs 2 wird
zuerst ausgewertet: Steht die erhöhte Brandgefahr fest, `nein`. Sonst ohne Grund nach Abs 1 `offen` (der Text sagt dazu
nichts). -/
def ausbrennenJetzt (tag : Datum) (a : Anlage) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.und
    (if (a.belagErkennbar && a.mitKehrwerkzeugNichtEntfernbar && a.selbstentzuendungsgefahr) || a.zuEng then .ja
      else .offen)
    (Wertung.nicht (Wertung.oder (Wertung.ofBool (a.dunkel || a.starkerWind || a.anhaltendTrocken))
      a.sonstErhoehteBrandgefahr)))

/-- Bei Dunkelheit, starkem Wind oder anhaltender Trockenheit ist die Antwort zum Ausbrennen ab Inkrafttreten immer `nein`,
auch ohne Grund zum Ausbrennen. -/
theorem ausbrennen_nie_bei_witterung (tag : Datum) (a : Anlage) (hd : Datum.lt tag giltAb = false)
    (h : (a.dunkel || a.starkerWind || a.anhaltendTrocken) = true) : ausbrennenJetzt tag a = some .nein := by
  unfold ausbrennenJetzt
  rw [hd, h]
  simp only [Bool.false_eq_true, ite_false]
  split <;> cases a.sonstErhoehteBrandgefahr <;> rfl

/-- § 20 Abs 2 Satz 1: Eine erfolgte Überprüfung oder Kehrung ist mit Datum und Uhrzeit durch Unterschrift zu bestätigen
(Eigentümer, Nutzungsberechtigter oder Beauftragter).
@key 20001094/p20/abs2/satz1 -/
def bestaetigungErfuellt (tag : Datum) (erfolgt unterschriebenMitDatumUhrzeit : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (!erfolgt || unterschriebenMitDatumUhrzeit)

/-- § 21 Abs 2 mit § 15 Abs 2 (sinngemäß): Muss der Rauchfangkehrer der Gemeinde schriftlich anzeigen? Gerechnet wird wie bei
der feuerpolizeilichen Beschau (`Feuerbeschau.anzeigePflicht`): bei einem Mangel, der nicht in angemessener Frist behoben
wurde (`inFristBehoben := false`; Frist abgelaufen, bei ihrem Ablauf nicht behoben; solange sie läuft `true`) oder eine
unmittelbare Gefahr ist, und bei Verweigerung.
@key 20001094/p21/abs2 -/
def mangelAnzeige (tag : Datum) (mangel inFristBehoben unmittelbareGefahr verweigert : Bool) : Option Bool :=
  AustrianLawLean.NOeFwG.Feuerbeschau.anzeigePflicht tag ⟨mangel, inFristBehoben, unmittelbareGefahr, verweigert⟩

/-! ## Beispiele -/

def beispielAnlage : Anlage := ⟨true, true, true, false, false, false, false, .nein⟩

example : luftschachtPflicht ⟨2026, 1, 1⟩ 3 1 = some true := (luftschacht_gdw _ _).2 (Or.inl (by decide))
example : luftschachtPflicht ⟨2026, 1, 1⟩ 2 2 = some false := by decide +kernel
example : luftschachtPflicht ⟨2026, 1, 1⟩ 1 3 = some true := by decide +kernel
example : luftschachtPflicht ⟨2015, 1, 1⟩ 5 5 = none := by decide +kernel
example : rauchfangkehrerNoetig ⟨2026, 1, 1⟩ .kehren true = some false := by decide +kernel
example : rauchfangkehrerNoetig ⟨2026, 1, 1⟩ .kehren false = some true := by decide +kernel
example : rauchfangkehrerNoetig ⟨2026, 1, 1⟩ .ueberpruefen true = some true := by decide +kernel
example : ausraeumenNoetig ⟨2026, 1, 1⟩ 11 .nein = some .nein := by decide +kernel
example : ausraeumenNoetig ⟨2026, 1, 1⟩ 12 .nein = some .ja := by decide +kernel
example : unbenuetztOhnePflicht ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = some false := by decide +kernel
example : unbenuetztOhnePflicht ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ = some true := by decide +kernel
example : pruefungVorWiederbenuetzungErfuellt ⟨2026, 1, 1⟩ true false = some false := by decide +kernel
example : pruefungVorWiederbenuetzungErfuellt ⟨2026, 1, 1⟩ false false = some true := by decide +kernel
example : terminRechtzeitigBekannt ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja := by decide +kernel
example : terminRechtzeitigBekannt ⟨2026, 3, 3⟩ ⟨2026, 3, 16⟩ = some .nein := by decide +kernel
example : terminRechtzeitigBekannt ⟨1999, 3, 1⟩ ⟨2016, 3, 1⟩ = none := by decide +kernel
-- Vierzehn Tage vor dem 15. März 2026 ist ein Sonntag.
example : terminRechtzeitigBekannt ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = some .offen := by decide +kernel
example : ausbrennenGeboten ⟨2026, 1, 1⟩ beispielAnlage = some true := by decide +kernel
example : ausbrennenGeboten ⟨2026, 1, 1⟩ { beispielAnlage with selbstentzuendungsgefahr := false } = some false := by
  decide +kernel
example : ausbrennenGeboten ⟨2026, 1, 1⟩ { beispielAnlage with mitKehrwerkzeugNichtEntfernbar := false } =
    some false := by decide +kernel
example : ausbrennenGeboten ⟨2026, 1, 1⟩ { beispielAnlage with belagErkennbar := false, zuEng := true } = some true := by
  decide +kernel
example : ausbrennenVerboten ⟨2026, 1, 1⟩ { beispielAnlage with dunkel := true } = some .ja := by decide +kernel
example : ausbrennenVerboten ⟨2026, 1, 1⟩ { beispielAnlage with starkerWind := true } = some .ja := by decide +kernel
example : ausbrennenVerboten ⟨2026, 1, 1⟩ { beispielAnlage with anhaltendTrocken := true } = some .ja := by
  decide +kernel
example : ausbrennenVerboten ⟨2026, 1, 1⟩ beispielAnlage = some .nein := by decide +kernel
example : ausbrennenVerboten ⟨2026, 1, 1⟩ { beispielAnlage with sonstErhoehteBrandgefahr := .offen } = some .offen := by
  decide +kernel
example : ausbrennenJetzt ⟨2026, 1, 1⟩ beispielAnlage = some .ja := by decide +kernel
example : ausbrennenJetzt ⟨2026, 1, 1⟩ { beispielAnlage with belagErkennbar := false } = some .offen := by decide +kernel
example : ausbrennenJetzt ⟨2026, 1, 1⟩ { beispielAnlage with dunkel := true } = some .nein :=
  ausbrennen_nie_bei_witterung _ _ (by decide) rfl
example : ausbrennenJetzt ⟨2026, 1, 1⟩ { beispielAnlage with belagErkennbar := false, starkerWind := true } =
    some .nein := by decide +kernel
example : bestaetigungErfuellt ⟨2026, 1, 1⟩ true false = some false := by decide +kernel
example : bestaetigungErfuellt ⟨2026, 1, 1⟩ true true = some true := by decide +kernel
example : bestaetigungErfuellt ⟨2026, 1, 1⟩ false false = some true := by decide +kernel
example : mangelAnzeige ⟨2026, 1, 1⟩ true true false false = some false := by decide +kernel
-- Verspätet behoben (in der Frist nicht behoben) bleibt anzuzeigen.
example : mangelAnzeige ⟨2026, 1, 1⟩ true false false false = some true := by decide +kernel
example : mangelAnzeige ⟨2026, 1, 1⟩ true true true false = some true := by decide +kernel
example : mangelAnzeige ⟨2026, 1, 1⟩ false true false true = some true := by decide +kernel
example : mangelAnzeige ⟨2026, 1, 1⟩ false false true false = some false := by decide +kernel
example : mangelAnzeige ⟨2015, 1, 1⟩ true false false false = none := by decide +kernel
example : bekanntgabeErfuellt ⟨2026, 1, 1⟩ true false .nein = some .nein := by decide +kernel
example : bekanntgabeErfuellt ⟨2026, 1, 1⟩ false true .ja = some .ja := by decide +kernel
example : bekanntgabeErfuellt ⟨2026, 1, 1⟩ false true .offen = some .offen := by decide +kernel
example : bekanntgabeErfuellt ⟨2026, 1, 1⟩ false false .nein = some .ja := by decide +kernel
example : bekanntgabeErfuellt ⟨2015, 1, 1⟩ true false .ja = none := by decide +kernel
example : bekanntgabeErfuellt ⟨2016, 1, 1⟩ true false .ja = some .ja := by decide +kernel
example : nichtbenuetzungAngezeigt ⟨2016, 1, 1⟩ true true = some true := by decide +kernel
example : nichtbenuetzungAngezeigt ⟨2026, 1, 1⟩ true false = some false := by decide +kernel
example : nichtbenuetzungAngezeigt ⟨2026, 1, 1⟩ true true = some true := by decide +kernel
example : nichtbenuetzungAngezeigt ⟨2026, 1, 1⟩ false false = some true := by decide +kernel
example : nichtbenuetzungAngezeigt ⟨2015, 1, 1⟩ true true = none := by decide +kernel

end AustrianLawLean.NOeFwG.Rauchfang
