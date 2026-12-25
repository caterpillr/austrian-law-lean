import AustrianLawLean.KtnStrG.Enteignung

/-!
# NÖ Straßengesetz 1999: Entschädigung, gerichtliche Neufestsetzung und Rückübereignung (§§ 11, 11a)

Fassung: RIS, Landesrecht Niederösterreich, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000791. § 11 `LNO40007537`, § 11a
`LNO40007538`, beide laut RIS seit 1. 1. 2015 (Erfassungsstichtag).
Zitate (RIS):
* **§ 11 Abs 4:** „Ist dieser Grundstücksrest unter Berücksichtigung seiner bisherigen Verwendung nicht mehr zweckmäßig nutzbar, so ist auf Antrag des Eigentümers das ganze Grundstück einzulösen.“
* **§ 11 Abs 5:** „Binnen 3 Monaten ab Rechtskraft des Bescheides nach Abs. 3 darf sowohl der Enteignete als auch der Straßenerhalter beim Landesgericht , das aufgrund der Lage des betroffenen Grundstücks zuständig ist, die Neufestsetzung der Entschädigung begehren .“
* **§ 11 Abs 6:** „Wenn seit der Rechtskraft der Entscheidung über die Enteignung mindestens 3 Monate vergangen sind und die Entschädigung bezahlt oder bei Gericht hinterlegt worden ist, darf das Eigentumsrecht einverleibt werden.“
* **§ 11a Abs 1:** „Wird der Enteignungsgegenstand ganz oder zum Teil nicht für den Enteignungszweck verwendet, so kann der Enteignete die bescheidmäßige Rückübereignung des ganz oder zum Teil nicht für den Enteignungszweck verwendeten Enteignungsgegenstandes nach Ablauf von drei Jahren ab Rechtskraft der Entscheidung über die Enteignung bei der Landesregierung beantragen.“
* **§ 11a Abs 2:** „Er erlischt , wenn der Enteignete dieses Recht nicht binnen einem Jahr ab nachweislicher Aufforderung durch den Straßenerhalter bei der Landesregierung geltend macht, spätestens jedoch zehn Jahre nach Rechtskraft der Entscheidung über die Enteignung; die Ausführungsfrist nach Abs. 3 wird in diese zehnjährige Frist nicht eingerechnet.“
* **§ 11a Abs 3:** „Macht der Straßenerhalter glaubhaft, dass ihn an der bislang nicht entsprechenden Verwendung des Enteignungsgegenstandes kein Verschulden trifft und die entsprechende Verwendung unmittelbar bevorsteht oder zumindest in absehbarer Zeit erfolgen wird, hat die Landesregierung dem Straßenerhalter eine angemessene Ausführungsfrist zu bestimmen .“
* **§ 11a Abs 6:** „Der zu leistende Betrag darf jedoch die dem Enteigneten geleistete Entschädigungssumme nicht überschreiten.“

Die gemeinsame Zeitrechnung der Rückübereignung (`stand`, `entscheidung`) steht hier und wird von `BgldStrG.Enteignung`,
`SbgStrG.Enteignung` und `VbgStrG.Enteignung` verwendet. Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH und OGH (Rechtssätze), RIS-Normsuche vom 24. 12. 2026: `NÖ StraßenG 1999 §11a` und `§11` je 0 Treffer. Entscheidungstexte nicht
abgefragt.

## Lesarten

* **Drei Jahre (Abs 1):** „nach Ablauf von drei Jahren ab Rechtskraft“: am dritten Jahrestag ist es noch zu früh, ab dem folgenden Tag
  nicht mehr. Der reine Zeitablauf wird nicht verschoben (**Lesart**; nach der Gegenlesart, § 33 Abs 2 AVG oder § 903 ABGB, endete er bei
  einem freien Tag erst am nächsten Werktag).
* **Ende eines Jahres und der zehn Jahre (Abs 2):** An Samstag, Sonntag und Feiertag rückt das Ende wie in `KtnStrG.Enteignung.bisEnde` auf den
  nächsten Werktag (Art 5 EuFrÜb); Karfreitag und 24. Dezember bleiben `offen`. Die Ausführungsfrist wird als Zahl von Tagen an die zehn Jahre angehängt.
* **COVID-19:** Der Zeitraum 22. 3. bis 30. 4. 2020 wird nicht eingerechnet (`fristWahrt`). Für die Anrufung des Gerichts (§ 11 Abs 5:
  Neufestsetzung beim Landesgericht zu ‚begehren‘) gilt § 2 1. COVID-19-JuBG (`NOR40221458`; Überschrift: ‚Hemmung von Fristen für die
  Anrufung des Gerichts‘; das Begehren ist ein Antrag an das Gericht), für die Anträge bei der Landesregierung (§ 11a) § 2 Abs 1 Z 1
  COVID-19-VwBG (`NOR40222503`, verfahrenseinleitende Anträge nach § 13 Abs 8 AVG).
* **Aufforderung, bevor beantragt werden kann:** Nach dem Wortlaut läuft das Jahr ab der Aufforderung, auch wenn das Recht noch nicht
  ausgeübt werden kann (VwGH Ra 2020/03/0037 zum Bahnrecht spricht gegen einen Fristlauf vor diesem Zeitpunkt, **Analogie**). Das Modell
  antwortet nach diesem Jahr `offen`, nie `erloschen`; läuft das Jahr ganz vor dem Antragsrecht ab, immer `offen`.

## Geltungsbeginn

Die Funktionen mit Stichtag sagen für einen Tag vor dem 1. 1. 2015 `none`; frühere Fassungen sind nicht gelesen. § 26 Abs 1 lässt beim
Inkrafttreten des Gesetzes anhängige Verfahren nach der bisherigen Rechtslage zu Ende führen (nicht modelliert).

## Befunde

* **Eine frühe Aufforderung kann nach dem Wortlaut ein Recht treffen, das noch nicht ausgeübt werden kann (`frueheAufforderung_nie_moeglich`).**
* **In Niederösterreich verlängert die Ausführungsfrist die zehn Jahre; die Gesetze Burgenlands und Salzburgs sagen das nicht.**

## Nicht modelliert

* § 11 Abs 1: Zwecke der Enteignung; ob eine Enteignung dafür notwendig ist, ist Wertung der Behörde
* § 11 Abs 2: dingliche Rechte und Eisenbahngrundstücke (Verweis auf Eisenbahnrecht)
* Die Rücknahme des gerichtlichen Antrags (Abs 5: ohne Zustimmung des Antragsgegners, dann gilt der Betrag des Bescheides als vereinbart) und die
  Grundbuchsanmerkung (Abs 6 Satz 1, 2 und 4).
* § 11 Abs 3: Zuständigkeit der Landesregierung, ohne Frist oder Zahl
* § 11a Abs 4: Verständigung der dinglich Berechtigten; die Dreimonatsfrist für die Wiederherstellung ihrer Rechte ist nicht modelliert
* § 11a Abs 6: Ratenzahlung bei unbilligen Härten
* § 11a Abs 5: Veräußerungsverbot und Haftung
* § 11a Abs 7: Wirkung der Rückübereignung und Grundbuch
* Die Höhe der Entschädigung (Abs 4 Satz 1 bis 5) außer der Einlösung des Grundstücksrestes: Verkehrswert und Werterhöhungen sind Gutachtensfragen.
-/

-- Modultabelle: §§ 11, 11a NÖ Straßengesetz 1999 (Neufestsetzung beim Landesgericht, Einverleibung, Rückübereignung nach drei bis zehn Jahren) | `frueheAufforderung_nie_moeglich`, `erloschen_im_elften_jahr_2032`

namespace AustrianLawLean.NOeStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.KtnStrG.Enteignung (bisEnde bisEndeCovid mitHemmung rueckerstattungCent)

/-- Ab diesem Tag gelten die modellierten Fassungen der §§ 11 und 11a. -/
def giltAb : Datum := ⟨2015, 1, 1⟩

/-- Frist für eine Anrufung des Gerichts oder einen verfahrenseinleitenden Antrag vom `beginn` bis `ende`, gefragt am `tag`: ohne den
    Zeitraum 22. 3. bis 30. 4. 2020, Ende an freien Tagen verschoben (`KtnStrG.Enteignung.bisEndeCovid`; § 2 1. COVID-19-JuBG, § 2 Abs 1
    Z 1 COVID-19-VwBG). -/
def fristWahrt (k : Fristkalender) (beginn ende tag : Datum) : Wertung :=
  bisEndeCovid k beginn ende tag

/-- Frist, bei der nicht feststeht, ob eines der Begleitgesetze sie erfasst: Ende an freien Tagen wie oben; lief sie über den Zeitraum
    22. 3. bis 30. 4. 2020, wird ein ‚verspätet‘ für 44 Tage zu `offen` (`KtnStrG.Enteignung.mitHemmung`). -/
def fristWahrtOffen (k : Fristkalender) (beginn ende tag : Datum) : Wertung :=
  mitHemmung beginn ende tag (bisEnde k ende tag)

/-- Zeitliche Lage eines Rückübereignungsanspruchs am Tag der Geltendmachung. -/
inductive Stand where
  /-- Der Anspruch kann noch nicht geltend gemacht werden. -/
  | zuFrueh
  /-- Der Anspruch ist durch Fristablauf erloschen. -/
  | erloschen
  /-- Vom Wortlaut nicht sicher entschieden. -/
  | offen
  /-- Zeitlich kann der Anspruch geltend gemacht werden. -/
  | moeglich
  deriving DecidableEq, Repr

/-- **Gemeinsame Zeitrechnung.** `anspruchAb` ist der letzte Tag, an dem noch nicht beantragt werden darf; `zehnEnde` das Ende der
    Höchstfrist (`none`: keine); `aufforderung` der Tag der nachweislichen Aufforderung (zählt nur, wenn sie bis `tag` erfolgt ist).
    Eine Aufforderung, die ergeht, bevor beantragt werden kann, führt nie allein zum Erlöschen (siehe `## Lesarten`). -/
def stand (k : Fristkalender) (rechtskraft anspruchAb : Datum) (zehnEnde aufforderung : Option Datum) (tag : Datum) : Stand :=
  if tag.le anspruchAb then .zuFrueh
  else
    let zehn : Wertung := match zehnEnde with
      | none => .ja
      | some e => fristWahrt k rechtskraft e tag
    let jahr : Wertung := match aufforderung with
      | none => .ja
      | some a =>
        if tag.lt a then .ja
        else if (a.plusJahre 1).le anspruchAb then .offen
        else if a.le anspruchAb then
          if fristWahrt k a (a.plusJahre 1) tag = .ja then .ja else .offen
        else fristWahrt k a (a.plusJahre 1) tag
    match zehn.und jahr with
    | .ja => .moeglich
    | .nein => .erloschen
    | .offen => .offen

/-- Ergebnis eines Antrags auf Rückübereignung. -/
inductive Ergebnis where
  /-- Kein Anspruch: Der Gegenstand wird für den Enteignungszweck verwendet. -/
  | keinAnspruch
  /-- Der Antrag kann noch nicht gestellt werden. -/
  | zuFrueh
  /-- Der Anspruch ist erloschen. -/
  | erloschen
  /-- Die Ausführungsfrist wurde eingehalten: Der Antrag ist abzuweisen. -/
  | abzuweisen
  /-- Die zeitlichen und sachlichen Voraussetzungen liegen vor. -/
  | stattzugeben
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Gemeinsame Entscheidung** über den Antrag: feststehende Gründe gegen den Anspruch zuerst. `nichtVerwendet`: Der Gegenstand wird ganz
    oder zum Teil nicht für den Enteignungszweck verwendet. `ausfuehrung`: `none`, wenn keine Ausführungsfrist bestimmt ist; sonst, ob
    sie eingehalten wurde. -/
def entscheidung (nichtVerwendet : Wertung) (lage : Stand) (ausfuehrung : Option Wertung) : Ergebnis :=
  if nichtVerwendet = .nein then .keinAnspruch
  else match lage with
    | .zuFrueh => .zuFrueh
    | .erloschen => .erloschen
    | l =>
      match ausfuehrung with
      | some .ja => .abzuweisen
      | a =>
        if l = .moeglich ∧ nichtVerwendet = .ja ∧ (a = none ∨ a = some .nein) then .stattzugeben else .offen

/-- Ende der zehn Jahre des § 11a Abs 2, um die Tage der Ausführungsfrist verlängert. -/
def zehnEnde (rechtskraft : Datum) (ausfuehrungsTage : Nat) : Datum :=
  if ausfuehrungsTage = 0 then rechtskraft.plusJahre 10 else (rechtskraft.plusJahre 10).plusTage ausfuehrungsTage

/-- **§ 11a Abs 1 bis 3**: Antrag auf Rückübereignung am `tag`. `rechtskraft` der Entscheidung über die Enteignung, `ausfuehrungsTage`
    die Dauer einer bestimmten Ausführungsfrist; `ausfuehrung = none` heißt, dass keine bestimmt und nach Abs 3 keine zu bestimmen ist
    (dann `ausfuehrungsTage = 0`). `none` vor dem 1. 1. 2015. -/
def rueckuebereignung (k : Fristkalender) (nichtVerwendet : Wertung) (rechtskraft : Datum) (aufforderung : Option Datum)
    (ausfuehrungsTage : Nat) (ausfuehrung : Option Wertung) (tag : Datum) : Option Ergebnis :=
  if tag.lt giltAb then none
  else some (entscheidung nichtVerwendet
    (stand k rechtskraft (rechtskraft.plusJahre 3) (some (zehnEnde rechtskraft ausfuehrungsTage)) aufforderung tag) ausfuehrung)

/-- **§ 11a Abs 3**: Die Ausführungsfrist ist zu bestimmen, wenn den Straßenerhalter kein Verschulden trifft und die Verwendung unmittelbar
    bevorsteht oder wenigstens in absehbarer Zeit erfolgt. -/
def ausfuehrungsfristZuBestimmen (verschulden bevorstehend absehbar : Wertung) : Wertung :=
  verschulden.nicht.und (bevorstehend.oder absehbar)

/-- **§ 11a Abs 6**: Rückersatz in Cent, `none`, wenn offen ist, ob die Obergrenze auch die Beträge für weggefallene Nebenrechte und
    sonstige Nachteile erfasst. Werterhöhungen zählen nur, soweit ein Aufwand des Straßenerhalters sie herbeigeführt hat. -/
def rueckersatzCent (entschaedigung minderung erhoehungAufwand weitere : Nat) : Option Nat :=
  rueckerstattungCent entschaedigung minderung erhoehungAufwand weitere

/-- **§ 11 Abs 4**: Ganzes Grundstück einlösen: auf Antrag des Eigentümers, wenn der Rest nicht mehr zweckmäßig nutzbar ist. -/
def restEinzuloesen (antrag : Bool) (nichtMehrNutzbar : Wertung) : Wertung :=
  if antrag then nichtMehrNutzbar else .nein

/-- **§ 11 Abs 5**: Neufestsetzung der Entschädigung beim Landesgericht binnen drei Monaten ab Rechtskraft (COVID: § 2 1. COVID-19-JuBG).
    `none` vor dem 1. 1. 2015. -/
def neufestsetzungRechtzeitig (k : Fristkalender) (rechtskraft tag : Datum) : Option Wertung :=
  if rechtskraft.lt giltAb then none else some (fristWahrt k rechtskraft (rechtskraft.plusMonate 3) tag)

/-- **§ 11 Abs 6**: Einverleibung des Eigentums. Drei Monate „vergangen“ sind erst nach dem Tag, an dem sie enden (Lesart). -/
def einverleibbar (rechtskraft tag : Datum) (bezahlt hinterlegt : Bool) : Option Bool :=
  if rechtskraft.lt giltAb then none else some ((rechtskraft.plusMonate 3).lt tag && (bezahlt || hinterlegt))

/-- **Kommt die Aufforderung so früh, dass ihr Jahr spätestens mit den drei Jahren endet, ist kein Antrag je sicher möglich.** -/
theorem frueheAufforderung_nie_moeglich (k : Fristkalender) (rk ab a tag : Datum) (z : Option Datum)
    (h : (a.plusJahre 1).le ab = true) (ha : tag.lt a = false) :
    stand k rk ab z (some a) tag ≠ .moeglich := by
  unfold stand
  split
  · simp
  · simp only [ha, h, ite_true, Bool.false_eq_true, ite_false]
    cases (match z with | none => Wertung.ja | some e => fristWahrt k rk e tag) <;> simp [Wertung.und]

/-- **Vor dem Ablauf der drei Jahre wird nie stattgegeben**, was immer sonst gilt. -/
theorem vor_drei_jahren_nie (k : Fristkalender) (v : Wertung) (rk tag : Datum) (a : Option Datum) (n : Nat) (w : Option Wertung)
    (h : tag.le (rk.plusJahre 3) = true) :
    rueckuebereignung k v rk a n w tag ≠ some .stattzugeben := by
  have hs : stand k rk (rk.plusJahre 3) (some (zehnEnde rk n)) a tag = .zuFrueh := by
    simp [stand, h]
  unfold rueckuebereignung
  split
  · simp
  · rw [hs]
    cases v <;> simp [entscheidung]

/-- **Wird der Gegenstand für den Zweck verwendet, gibt es zu keinem Zeitpunkt einen Anspruch.** -/
theorem verwendet_kein_anspruch (l : Stand) (w : Option Wertung) : entscheidung .nein l w = .keinAnspruch := by
  simp [entscheidung]

/-- **Stattgegeben wird nur, wenn die Nichtverwendung feststeht und keine eingehaltene oder offene Ausführungsfrist entgegensteht.** -/
theorem stattzugeben_gdw (v : Wertung) (l : Stand) (w : Option Wertung) :
    entscheidung v l w = .stattzugeben ↔ v = .ja ∧ l = .moeglich ∧ (w = none ∨ w = some .nein) := by
  cases v <;> cases l <;> rcases w with _ | (_ | _ | _) <;> simp [entscheidung]

/-- **Die Ausführungsfrist ist bei feststehendem Verschulden nie zu bestimmen.** -/
theorem noe_verschulden_keine_frist (b c : Wertung) : ausfuehrungsfristZuBestimmen .ja b c = .nein := by
  cases b <;> cases c <;> rfl

/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

/-- Die Höchstfrist von zehn Jahren läuft ab: Ein Antrag im elften Jahr ist erloschen. -/
theorem erloschen_im_elften_jahr_2032 :
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 0 none ⟨2032, 3, 1⟩ = some .erloschen := by decide

-- Am dritten Jahrestag (1. 3. 2024) zu früh, am Tag danach möglich.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 0 none ⟨2024, 3, 1⟩ = some .zuFrueh := by decide
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 0 none ⟨2024, 3, 2⟩ = some .stattzugeben := by decide
-- Zehn Jahre: Der 1. 3. 2031 ist ein Samstag; am 3. 3. 2031 noch rechtzeitig, am 4. 3. 2031 nicht mehr.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 0 none ⟨2031, 3, 3⟩ = some .stattzugeben := by decide
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 0 none ⟨2031, 3, 4⟩ = some .erloschen := by decide
-- Eine Ausführungsfrist von 365 Tagen verlängert die zehn Jahre bis zum 1. 3. 2032.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 365 (some .nein) ⟨2032, 3, 1⟩ = some .stattzugeben := by decide
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 365 (some .ja) ⟨2032, 3, 1⟩ = some .abzuweisen := by decide
-- Aufforderung am 10. 5. 2027: bis 10. 5. 2028 rechtzeitig, am 11. 5. 2028 erloschen.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 5, 10⟩) 0 none ⟨2028, 5, 10⟩ = some .stattzugeben := by decide
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 5, 10⟩) 0 none ⟨2028, 5, 11⟩ = some .erloschen := by decide
-- Zehn Jahre enden am 6. 4. 2020, in der Zeit nach § 2 Abs 1 COVID-19-VwBG: 40 Tage länger, der 16. 5. ist ein Samstag, also noch
-- am 18. 5. möglich, am 19. 5. erloschen.
example : rueckuebereignung beispielKalender .ja ⟨2010, 4, 6⟩ none 0 none ⟨2020, 5, 18⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨2010, 4, 6⟩ none 0 none ⟨2020, 5, 19⟩ = some .erloschen := by decide +kernel
-- Aufforderung kurz vor dem Antragsrecht (3. 4. 2023, Recht ab 2. 3. 2024): bis 3. 4. 2024 möglich, danach offen.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2023, 4, 3⟩) 0 none ⟨2024, 4, 3⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2023, 4, 3⟩) 0 none ⟨2024, 4, 4⟩ = some .offen := by decide
-- Aufforderung schon im ersten Jahr: offen. Vor dem 1. 1. 2015: keine Aussage.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2022, 1, 10⟩) 0 none ⟨2024, 3, 4⟩ = some .offen := by decide
example : rueckuebereignung beispielKalender .ja ⟨2010, 3, 1⟩ none 0 none ⟨2014, 12, 31⟩ = none := by decide
example : rueckuebereignung beispielKalender .offen ⟨2021, 3, 1⟩ none 0 none ⟨2024, 3, 4⟩ = some .offen := by decide
example : rueckuebereignung beispielKalender .nein ⟨2021, 3, 1⟩ none 0 none ⟨2024, 3, 4⟩ = some .keinAnspruch := by decide
example : ausfuehrungsfristZuBestimmen .nein .nein .ja = .ja ∧ ausfuehrungsfristZuBestimmen .nein .nein .nein = .nein ∧
    ausfuehrungsfristZuBestimmen .offen .ja .nein = .offen := by decide
example : rueckersatzCent 100000 20000 0 0 = some 80000 ∧ rueckersatzCent 100000 0 30000 0 = some 100000 ∧
    rueckersatzCent 100000 0 0 1 = none := by decide
example : restEinzuloesen true .ja = .ja ∧ restEinzuloesen false .ja = .nein ∧ restEinzuloesen true .offen = .offen := by decide
example : neufestsetzungRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    neufestsetzungRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    neufestsetzungRechtzeitig beispielKalender ⟨2014, 1, 7⟩ ⟨2014, 4, 7⟩ = none := by decide
example : einverleibbar ⟨2026, 1, 7⟩ ⟨2026, 4, 7⟩ true false = some false ∧ einverleibbar ⟨2026, 1, 7⟩ ⟨2026, 4, 8⟩ false true = some true ∧
    einverleibbar ⟨2026, 1, 7⟩ ⟨2026, 4, 8⟩ false false = some false ∧ einverleibbar ⟨2014, 1, 7⟩ ⟨2014, 5, 8⟩ true false = none := by decide
example : stand beispielKalender ⟨2016, 3, 1⟩ ⟨2019, 3, 1⟩ none (some ⟨2017, 1, 10⟩) ⟨2019, 3, 4⟩ ≠ .moeglich :=
  frueheAufforderung_nie_moeglich _ _ _ _ _ _ (by decide) (by decide)
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none 0 none ⟨2023, 1, 1⟩ ≠ some .stattzugeben :=
  vor_drei_jahren_nie _ _ _ _ _ _ _ (by decide)

end AustrianLawLean.NOeStrG.Enteignung
