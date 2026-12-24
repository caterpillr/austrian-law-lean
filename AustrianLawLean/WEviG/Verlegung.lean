import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WEviG.Eintragung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wählerevidenz: Festnahme, Verlegung des Hauptwohnsitzes und Auslandsführung (§ 2 Abs 1 Satz 2, Abs 2 und 3 WEviG 2018)

Fassung: RIS, geltende Fassung (Wählerevidenzgesetz 2018, BGBl. I Nr. 106/2016, zuletzt geändert durch
BGBl. I Nr. 7/2023, Gesetzesnummer 20009720), § 2 (`NOR40251002`, in Kraft seit 1. 1. 2024).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 2 Abs 1 Satz 2 WEviG:** „Für Personen, die auf Grund der Entscheidung eines Gerichtes oder einer
  Verwaltungsbehörde festgenommen oder angehalten werden, gilt für die Dauer einer Festnahme oder Anhaltung in
  wahlrechtlichen Angelegenheiten der vor dieser Festnahme oder Anhaltung zuletzt begründete, außerhalb des Ortes
  einer Festnahme oder Anhaltung gelegene Hauptwohnsitz, als Hauptwohnsitz.“
* **§ 2 Abs 2 WEviG:** „Erfasste Personen, die ihren Hauptwohnsitz in eine andere Gemeinde verlegen, sind bei
  Vorliegen der sonstigen Voraussetzungen für die Eintragung in die Wählerevidenz dieser Gemeinde einzutragen. In der
  Wählerevidenz der Gemeinde, in der sie ihren Hauptwohnsitz aufgegeben haben, werden sie durch einen
  automationsunterstützten Vorgang im ZeWaeR unter einem gestrichen.“
* **§ 2 Abs 2 Satz 4 WEviG:** „Wird eine erfasste Person, die aufgrund der Entscheidung eines Gerichts oder einer
  Verwaltungsbehörde festgenommen oder angehalten wird, vom bisherigen Hauptwohnsitz abgemeldet, so bleibt sie in der
  Wählerevidenz jener Gemeinde, in der sie bisher ihren Hauptwohnsitz hatte, weiterhin in der Wählerevidenz dieser
  Gemeinde eingetragen.“
* **§ 2 Abs 5 Satz 1 WEviG:** „Jede Person darf nur einmal in den Wählerevidenzen eingetragen sein.“
* **§ 2 Abs 3 Satz 1 WEviG:** „Erfasste Personen, die ihren Hauptwohnsitz in das Ausland verlegen und diesen Umstand
  der Gemeinde, in der sie ihren Hauptwohnsitz aufgeben, schriftlich anzeigen, sind für die Dauer ihres
  Auslandsaufenthalts, längstens jedoch über einen Zeitraum von zehn Jahren, in der Wählerevidenz dieser Gemeinde zu
  führen.“

## Geltungsbeginn

Die modellierte Fassung ist die des § 2 nach BGBl. I Nr. 7/2023 (Art 7 Z 2 hat Abs 4 aufgehoben; die Fassung
vor dieser Änderung ist nicht modelliert). Das Wählerevidenzgesetz 2018 gilt seit 1. 1. 2018. Die Funktionen
für die Führung nach Abs 3 nehmen den Stichtag als Eingabe (`imAuslandGefuehrt`). Verlegungen vor dem 1. Jänner
2024 sind nicht geprüft; die Funktionen erkennen sie nicht.

## Rechtsprechung

Zu § 2 Abs 1 Satz 2, Abs 2 und 3 WEviG wurde keine Entscheidung gefunden: Die Normabfrage zu § 2 vom 12. 12. 2026
(VfGH, VwGH, BVwG, LVwG; siehe `WEviG/Eintragung.lean`) ergab nur VfGH WIV90/2020 zur Auskunftssperre. Eine
Suche nach ‚Wählerevidenz Auslandsaufenthalt zehn Jahre‘ brachte beim VfGH einen Treffer (WI6/2016), beim VwGH keinen; die Abfrage zum
Wählerevidenzgesetz 1973 ergab beim VfGH 24 und beim VwGH 5 Treffer. Davon wurden nur die Trefferlisten angesehen: nach Titel und
Normenliste betrifft keine den § 2 Abs 3 des geltenden Gesetzes; im Volltext nicht geprüft.

## Befunde

* **Festnahme (Abs 1 Satz 2):** Während einer Anhaltung zählt der vor ihr zuletzt begründete Hauptwohnsitz außerhalb
  des Haftortes, nicht der aktuelle (`wahlrechtsWohnsitz`, `anhalt_gilt_vorher`). Gibt es keinen solchen Hauptwohnsitz,
  ist das Ergebnis `none`, nie der aktuelle.
* **Verlegung (Abs 2):** Die Streichung in der alten Gemeinde folgt der Verlegung, außer bei einer Anhaltung, in der die
  Person vom bisherigen Hauptwohnsitz abgemeldet wird: dann bleibt sie dort eingetragen (Abs 2 Sätze 4 und 5, `verlegung`). Die Eintragung in der neuen
  Gemeinde hängt an den übrigen Voraussetzungen des § 2 Abs 1 (`verlegung_neu_iff`). Ein Ausschluss vom Wahlrecht
  verhindert die Eintragung in der neuen Gemeinde, nicht die Streichung in der alten (`ausschluss_streicht_trotzdem`).
* **Auslandsführung (Abs 3 Satz 1):** Ohne schriftliche Anzeige schweigt der Text: das Ergebnis ist `none`, nicht
  ‚nein‘ (`ohne_anzeige_nichts_geregelt`). Mit Anzeige gilt die Führung höchstens zehn Jahre und nur während des
  Auslandsaufenthalts. Wo die beiden Lesarten zum Fristbeginn verschieden ausgehen, ist das Ergebnis `offen`
  (`ausland_bis_zehn_jahre`, `fristbeginn_offen`).

## Lesarten und Annahmen

* **Lesart (Abs 3, Beginn der Zehnjahresfrist):** Das Gesetz nennt keinen Anfangstag. ‚Für die Dauer ihres
  Auslandsaufenthalts, längstens jedoch über einen Zeitraum von zehn Jahren‘ spricht für den Beginn mit dem Auslandsaufenthalt; die
  schwächere Lesart beginnt mit der schriftlichen Anzeige. Das Modell rechnet beide und gibt bei verschiedenem Ergebnis `offen`.
* **Lesart (Abs 3, Grenztag):** „über einen Zeitraum von zehn Jahren“ wird so gelesen, dass am Tag, an dem zehn Jahre
  vollendet sind, die Führung noch gilt (`le`). Die Gegenlesart (der Tag selbst schon nicht mehr) gäbe am Tag der
  Vollendung `some false`; das Beispiel zeigt nur die gewählte Lesart.
* **Annahme (Abs 2 und 3):** Die Person ist eine der ‚erfassten Personen‘, also vor der Verlegung in der Wählerevidenz
  der alten Gemeinde eingetragen. Das ist eine Voraussetzung der Funktionen `verlegung` und `imAuslandGefuehrt`, kein
  Eingabefeld; für nie erfasste Personen sagen sie nichts. Die Verlegung ist eine Tatsache der Eingabe (`verlegt`).
* **Anhaltung mit Abmeldung (Abs 2 Satz 4):** Die Person bleibt in der alten Gemeinde eingetragen. Dass sie dann in
  der neuen nicht eingetragen wird, sagt Satz 4 nicht ausdrücklich; es folgt aus Abs 5 Satz 1 (nur eine Eintragung) und
  Abs 1 Satz 2 (der frühere Hauptwohnsitz gilt während der Anhaltung).
* **Streichung ohne neue Eintragung (Abs 2 Satz 2):** Die Streichung folgt der Verlegung, auch wenn die Person in der
  neuen Gemeinde nicht eingetragen wird. Gegenlesart: ‚unter einem‘ (mit der Eintragung) setzt eine Eintragung voraus;
  dann bliebe die alte Eintragung bestehen. Das Modell folgt dem ersten Halbsatz von Satz 2, der nur das Aufgeben des
  Hauptwohnsitzes nennt.
* **Annahme (Abs 1 Satz 2):** Der ‚zuletzt begründete Hauptwohnsitz außerhalb des Haftortes‘ ist Eingabe. Ist ein
  solcher nicht vorhanden, gibt das Modell `none` aus.

## Nicht modelliert

* Die Anzeige selbst (Form, Frist, Empfänger) und die Mitteilung der Auslandsadresse und E-Mail-Adresse nach § 2 Abs 3
  Satz 2 (eine Pflicht der erfassten Person; Abs 4 ist aufgehoben); die Anschrift im Ausland ist nicht Voraussetzung
  der Führung im Modell.
* Ein späterer Ausschluss vom Wahlrecht oder der Verlust der Staatsbürgerschaft während der Führung im Ausland:
  `imAuslandGefuehrt` prüft sie nicht. Die Verschiebung des Fristendes an einem freien Tag (§ 13 Abs 1 mit §§ 32, 33
  AVG) wird nicht gerechnet: Am Ende der zehn Jahre hängt keine Handlung.
* Die Wiederholung der Frist nach Ablauf der zehn Jahre (§ 3 Abs 3 zur Erklärung) und die Frage, ob sie neu beginnt
  (siehe `WEviG/Eintragung.lean`, `## Nicht modelliert`).
* Die Wiedereintragung nach der Rückkehr. § 2 Abs 3 letzter Satz verweist dafür auf § 3 Abs 4; ob dieser Verweis das
  richtige Ziel trifft, ist nicht geprüft.
* Das Zentrale Wählerregister als Datenbestand (§ 1 Abs 3, § 4) und die automationsunterstützte Streichung im Ablauf.
* Die melderechtliche Abmeldung selbst; das Modell nimmt sie als Tatsache der Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 Satz 2, Abs 2 und 3 WEviG 2018 | `anhalt_gilt_vorher`, `verlegung_neu_iff`, `ausland_bis_zehn_jahre`

namespace AustrianLawLean.WEviG.Verlegung

open Grundlagen Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.WEviG.Eintragung

/-! ## Festnahme oder Anhaltung (§ 2 Abs 1 Satz 2) -/

/-- Die Wohnsitzlage einer Person für wahlrechtliche Angaben. Gemeinden sind durch ihre Kennzahl dargestellt. -/
structure Wohnsitzlage where
  /-- Der Hauptwohnsitz ohne Anhaltung (Gemeindekennzahl, `none` = keiner). -/
  aktuell : Option Nat
  /-- Die Person ist auf Grund einer Entscheidung festgenommen oder angehalten (§ 2 Abs 1 Satz 2). -/
  angehalten : Bool
  /-- Der vor der Anhaltung zuletzt begründete Hauptwohnsitz außerhalb des Haftortes (Gemeindekennzahl). -/
  vorAnhaltung : Option Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 2 WEviG: Während der Anhaltung gilt der vor ihr zuletzt begründete Hauptwohnsitz als
    Hauptwohnsitz; sonst der aktuelle. Das Ergebnis `none` heißt ‚kein Hauptwohnsitz feststellbar‘. -/
def wahlrechtsWohnsitz (w : Wohnsitzlage) : Option Nat :=
  if w.angehalten then w.vorAnhaltung else w.aktuell

/-- § 2 Abs 1 Satz 2 WEviG: Während der Anhaltung entscheidet allein der vorherige Hauptwohnsitz. -/
theorem anhalt_gilt_vorher (w : Wohnsitzlage) (h : w.angehalten = true) :
    wahlrechtsWohnsitz w = w.vorAnhaltung := by
  simp [wahlrechtsWohnsitz, h]

/-- Ohne Anhaltung gilt der aktuelle Hauptwohnsitz. -/
theorem ohne_anhalt_gilt_aktuell (w : Wohnsitzlage) (h : w.angehalten = false) :
    wahlrechtsWohnsitz w = w.aktuell := by
  simp [wahlrechtsWohnsitz, h]

/-- Nicht-Leerheit: Ein aktueller Hauptwohnsitz in Gemeinde 1001 wird während einer Anhaltung durch den
    vorherigen Hauptwohnsitz 2002 ersetzt, ohne Anhaltung nicht. Ohne vorherigen Hauptwohnsitz bleibt es
    bei `none`, auch wenn ein aktueller da ist (keine Rückkehr auf den aktuellen). -/
example :
    wahlrechtsWohnsitz ⟨some 1001, true, some 2002⟩ = some 2002 ∧
    wahlrechtsWohnsitz ⟨some 1001, false, some 2002⟩ = some 1001 ∧
    wahlrechtsWohnsitz ⟨some 1001, true, none⟩ = none := by
  decide

/-! ## Verlegung des Hauptwohnsitzes in eine andere Gemeinde (§ 2 Abs 2) -/

/-- Die Wirkung einer Verlegung des Hauptwohnsitzes in eine andere Gemeinde. -/
structure Verlegungswirkung where
  /-- Eintragung in der Wählerevidenz der neuen Gemeinde (§ 2 Abs 2 Satz 1). -/
  neuEingetragen : Bool
  /-- Streichung in der Wählerevidenz der alten Gemeinde (§ 2 Abs 2 Satz 2). -/
  altGestrichen : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 2 WEviG. `verlegt` ist die Tatsache, dass der Hauptwohnsitz in eine andere Gemeinde verlegt wurde
    (Eingabe), `angehalten`, dass die Person festgenommen oder angehalten ist und dabei vom bisherigen Hauptwohnsitz
    abgemeldet wird (Satz 4). `p` ist eine erfasste Person (Annahme, siehe Dateikopf). Nach der Verlegung hat die Person in der neuen Gemeinde den Hauptwohnsitz; die übrigen
    Voraussetzungen prüft `eintragbarImInland` (§ 2 Abs 1 Satz 1). Die Streichung in der alten Gemeinde folgt
    der Verlegung und ist an keine weitere Voraussetzung gebunden (Lesart, siehe Dateikopf). `eintragung` ist der Tag der Eintragung. -/
def verlegung (p : Inlandsperson) (eintragung : Datum) (verlegt angehalten : Bool) : Verlegungswirkung where
  neuEingetragen := verlegt && !angehalten && eintragbarImInland { p with hauptwohnsitzInGemeinde := true } eintragung
  altGestrichen := verlegt && !angehalten

/-- Ohne Verlegung ändert sich nichts: weder Eintragung noch Streichung. -/
theorem verlegung_ohne_verlegung (p : Inlandsperson) (d : Datum) :
    verlegung p d false false = ⟨false, false⟩ := by
  simp [verlegung]

/-- § 2 Abs 2 Satz 1 WEviG: Nach einer Verlegung wird die Person in der neuen Gemeinde eingetragen genau dann,
    wenn sie die Staatsbürgerschaft besitzt, das 14. Lebensjahr (Lesart, siehe `WEviG/Eintragung.lean`)
    vollendet hat und nicht vom Wahlrecht ausgeschlossen ist. Der Hauptwohnsitz in der neuen Gemeinde ist durch
    die Verlegung gegeben. -/
theorem verlegung_neu_iff (p : Inlandsperson) (d : Datum) :
    (verlegung p d true false).neuEingetragen = true ↔
      p.oesterreichischeStaatsbuergerschaft = true ∧ vierzehnVorJahresbeginn p.geburt d = true ∧
        p.vomWahlrechtAusgeschlossen = false := by
  show (true && !false && eintragbarImInland { p with hauptwohnsitzInGemeinde := true } d) = true ↔ _
  rw [Bool.true_and, Bool.not_false, Bool.true_and, eintragbar_iff]
  constructor
  · rintro ⟨a, b, c, _⟩
    exact ⟨a, b, c⟩
  · rintro ⟨a, b, c⟩
    exact ⟨a, b, c, rfl⟩

/-- § 2 Abs 2 Satz 4 mit Abs 5 Satz 1 WEviG (Lesart, siehe Dateikopf): Bei Anhaltung mit Abmeldung wird die Person weder
    in der neuen Gemeinde eingetragen noch in der alten gestrichen. -/
theorem anhaltung_bleibt (p : Inlandsperson) (d : Datum) (verlegt : Bool) :
    verlegung p d verlegt true = ⟨false, false⟩ := by
  simp [verlegung]

/-- § 2 Abs 2 Satz 2 WEviG (Lesart; ausgewiesen, der zweite Teil entfaltet die Definition): Die Streichung in der alten Gemeinde findet auch dann statt, wenn die Person in der
    neuen Gemeinde nicht eingetragen wird (etwa wegen eines Ausschlusses vom Wahlrecht). Es ist eine
    Folge der Verlegung, keine Folge der Eintragung. -/
theorem ausschluss_streicht_trotzdem (p : Inlandsperson) (d : Datum) (h : p.vomWahlrechtAusgeschlossen = true) :
    (verlegung p d true false).neuEingetragen = false ∧ (verlegung p d true false).altGestrichen = true := by
  constructor
  · simp [verlegung, eintragbarImInland, h]
  · simp [verlegung]

/-- Nicht-Leerheit und beide Seiten: Eine Frau, am 20. Mai 2010 geboren, Staatsbürgerin, ohne Ausschluss, zieht
    im Februar 2025 von der alten in die neue Gemeinde: dort eingetragen, hier gestrichen. Ist sie vom Wahlrecht
    ausgeschlossen, bleibt sie in der neuen Gemeinde ungetragen, die alte Streichung bleibt. Ohne Verlegung
    geschieht beides nicht. Wird die Person während einer Anhaltung abgemeldet, bleibt sie in der alten Gemeinde
    eingetragen und wird in der neuen nicht eingetragen. -/
example :
    let p : Inlandsperson := ⟨⟨2010, 5, 20⟩, true, false, false, false⟩
    let q : Inlandsperson := ⟨⟨2010, 5, 20⟩, true, true, false, false⟩
    verlegung p ⟨2025, 2, 2⟩ true false = ⟨true, true⟩ ∧
    verlegung q ⟨2025, 2, 2⟩ true false = ⟨false, true⟩ ∧
    verlegung p ⟨2025, 2, 2⟩ false false = ⟨false, false⟩ ∧
    verlegung p ⟨2025, 2, 2⟩ true true = ⟨false, false⟩ := by
  decide

/-! ## Auslandsverlegung und Führung in der alten Gemeinde (§ 2 Abs 3 Satz 1) -/

/-- Die Zehnjahresgrenze des § 2 Abs 3 Satz 1: der Tag, an dem zehn Jahre ab `beginn` vollendet sind. Der Text nennt keinen
    Beginn (`imAuslandGefuehrt` rechnet beide Lesarten). -/
def zehnJahreEnde (beginn : Datum) : Datum := plusJahre beginn 10

/-- § 2 Abs 3 Satz 1 WEviG: Führung in der Wählerevidenz der alten Gemeinde am `stichtag`. `aufenthaltAb` ist der Beginn des
    Auslandsaufenthalts, `angezeigt` der Tag der schriftlichen Anzeige. Ohne schriftliche Anzeige regelt der Text den Fall nicht:
    `none` (kein Umkehrschluss zu ‚nein‘). Mit Anzeige gilt die Führung nur, solange der Auslandsaufenthalt dauert (`imAusland`)
    und der Stichtag nicht nach der Zehnjahresgrenze liegt (Lesart: am Tag der Vollendung noch innerhalb). Weichen die Grenzen ab
    Aufenthaltsbeginn und ab Anzeige am Stichtag im Ergebnis ab, ist es `offen`. -/
def imAuslandGefuehrt (anzeigeSchriftlich : Bool) (aufenthaltAb angezeigt stichtag : Datum) (imAusland : Bool) :
    Option Wertung :=
  if anzeigeSchriftlich then
    let abAufenthalt := stichtag.le (zehnJahreEnde aufenthaltAb)
    let abAnzeige := stichtag.le (zehnJahreEnde angezeigt)
    some (if !imAusland then .nein
      else if abAufenthalt && abAnzeige then .ja
      else if abAufenthalt || abAnzeige then .offen
      else .nein)
  else none

/-- Ohne schriftliche Anzeige schweigt der Text: das Ergebnis ist `none`, nicht `some .nein`. -/
theorem ohne_anzeige_nichts_geregelt (a b stichtag : Datum) (imAusland : Bool) :
    imAuslandGefuehrt false a b stichtag imAusland = none := by
  simp [imAuslandGefuehrt]

/-- § 2 Abs 3 Satz 1 WEviG: Mit Anzeige steht die Führung nur fest, wenn die Person im Ausland ist und der Stichtag nach beiden
    Lesarten vor oder am Tag der Vollendung der zehn Jahre liegt. -/
theorem ausland_bis_zehn_jahre (a b stichtag : Datum) (imAusland : Bool) :
    imAuslandGefuehrt true a b stichtag imAusland = some .ja ↔
      imAusland = true ∧ stichtag.le (zehnJahreEnde a) = true ∧ stichtag.le (zehnJahreEnde b) = true := by
  unfold imAuslandGefuehrt
  cases imAusland <;> cases stichtag.le (zehnJahreEnde a) <;> cases stichtag.le (zehnJahreEnde b) <;> simp

/-- Aufenthalt ab 1. März, Anzeige am 17. März 2026: zwischen dem 1. März und dem 17. März 2036 ist offen. -/
theorem fristbeginn_offen :
    imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 1⟩ true = some .ja ∧
      imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 2⟩ true = some .offen ∧
      imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 17⟩ true = some .offen ∧
      imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 18⟩ true = some .nein ∧
      imAuslandGefuehrt true ⟨2026, 3, 17⟩ ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ true = some .offen ∧
      imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2030, 6, 1⟩ false = some .nein := by
  decide

/-- Grenzfälle, wenn beide Tage zusammenfallen (Lesart: der Tag der Vollendung zählt noch). Beginn 17. März 2026: die Grenze ist der
    17. März 2036. -/
example :
    imAuslandGefuehrt true ⟨2026, 3, 17⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 17⟩ true = some .ja ∧
    imAuslandGefuehrt true ⟨2026, 3, 17⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 18⟩ true = some .nein ∧
    imAuslandGefuehrt false ⟨2026, 3, 17⟩ ⟨2026, 3, 17⟩ ⟨2030, 6, 1⟩ true = none := by
  decide

/-- Gegenlesart am Grenztag: Gälte der Tag der Vollendung schon nicht mehr (`lt` statt `le`), fiele der 17. März 2036
    anders aus als im Modell. -/
example :
    Datum.lt ⟨2036, 3, 17⟩ (zehnJahreEnde ⟨2026, 3, 17⟩) = false ∧
    Datum.le ⟨2036, 3, 17⟩ (zehnJahreEnde ⟨2026, 3, 17⟩) = true := by
  decide

end AustrianLawLean.WEviG.Verlegung
