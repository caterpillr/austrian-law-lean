import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Registerzählung: Stichtag und Hauptwohnsitz (§§ 1 Abs 1, 7 Abs 2 bis 4 RZG)

Fassung: RIS, Registerzählungsgesetz (RZG, Gesetzesnummer 20004583, BGBl. I Nr. 33/2006, zuletzt geändert durch BGBl. I Nr. 233/2021),
geltende Fassung am 31. Dezember 2026, CC BY 4.0. Dokumentnummern: § 1 (`NOR40240740`), § 7 (`NOR40240745`). Die Abs 2 bis 4 des § 7
sind gegenüber der Fassung vom 1. Jänner 2020 (`NOR40112700`) wörtlich gleich; die Fassung 2006 ist nicht verglichen.
Der Abs 1 des § 7 (Frist „innerhalb eines Jahres“) und die Feststellung nach § 7 Abs 1 sind nicht modelliert.

Dieses Modul rechnet nur die Zählbedingungen, nicht die Zählung. Die Eingaben sind Tageszahlen eines Zeitraums mit Hauptwohnsitz, den
die Meldedaten liefern; ob ein Hauptwohnsitz nach § 1 Abs 7 MeldeG bestand, ist eine Eingabe, keine Rechnung.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich)

* **§ 1 Abs 1 RZG:** „an der Wende eines jeden Jahrzehnts zum Stichtag 31. Oktober, erstmals zum Stichtag 31. Oktober 2011,“
* **§ 7 Abs 2 RZG:** „nicht mindestens über 180 aufeinander folgende Tage, welche den Stichtag einschließen, in der Stichtagsgemeinde
  hatten.“
* **§ 7 Abs 3 RZG:** „mindestens über 90 aufeinander folgende Tage, welche den Stichtag einschließen, ihren Hauptwohnsitz im Inland
  hatten.“
* **§ 7 Abs 4 RZG:** „vor und nach dem Stichtag in Österreich jeweils mindestens 90 aufeinander folgende Tage einen Hauptwohnsitz
  hatten und zwischen der Aufgabe und der Begründung dieser Hauptwohnsitze weniger als 90 Tage liegen.“
* **§ 7 Abs 4 Satz 2 RZG:** „bei gleich langem Abstand jener, bei der die Begründung des Hauptwohnsitzes nach dem Stichtag erfolgte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **„mindestens über 90“ (Abs 3) und „über 180“ (Abs 2).** Der Wortlaut sagt „mindestens über“. Gelesen als „mehr als 90“ (91 Tage und
  mehr), wie der Wortlaut „über“ sagt, und als „mindestens 90“, wie „mindestens“ sagt, ist bei genau 90 Tagen offen. Abs 4 sagt ohne „über“
  „mindestens 90“; dort zählen 90 Tage. Die Modelle geben bei genau 90 bzw. 180 Tagen `offen` (Abs 3, Abs 2), nie eine Entscheidung.
* **Tage zählen.** Die Länge eines Zeitraums wird in ganzen Kalendertagen gezählt, der Stichtag mitgezählt. Der Stichtag selbst bleibt in der
  Eingabe, die Modelle rechnen mit der Länge.
* **Lücke (Abs 4).** Die Lücke zwischen Aufgabe und Begründung zählt die Tage dazwischen (Lesart).
* **Abstände (Abs 4 Satz 2).** Die Abstände sind Kalendertage vom Stichtag bis zum Datum der Aufgabe bzw. der Begründung (Lesart).
* **Stichtage (Abs 1).** „an der Wende eines jeden Jahrzehnts“ mit „erstmals … 2011“: gezählt werden die Jahre 2011, 2021, 2031 usw.
  (Lesart: die Jahre, die auf 1 enden). Im Gesetzestext steht die Zählung 2021 nicht als Jahr; sie folgt aus der Wende des Jahrzehnts (Lesart).

## Geltungsbeginn

Die Abs 2 bis 4 des § 7 gelten in der Fassung der Registerzählung 2021 (BGBl. I Nr. 233/2021) und vorher in der Fassung 2020 gleich.
Ältere Stichtage (2001 und davor) liegen außerhalb des Moduls; `stichtagFuer` gibt für Jahre vor 2011 `none` zurück.

## Befunde

* **Schwelle 90 Tage (Abs 3).** Für 89 Tage und weniger ist ein Zuzug aus dem Ausland nicht zu berücksichtigen (`nein`), für 91 Tage und mehr
  ist er zu berücksichtigen (`ja`), bei genau 90 Tagen ist es `offen`. Beim Gemeindewechsel (Abs 2) ist die Richtung umgekehrt:
  bis 179 Tage in der Stichtagsgemeinde wird der früheren Gemeinde zugerechnet (`ja`), ab 181 Tagen nicht (`nein`), bei 180 `offen`.
* **Ohne Hauptwohnsitz am Stichtag (Abs 4).** Die drei Bedingungen sind unabhängig: Jede einzelne verfehlt, und die Person zählt nicht nach Abs 4.
* **Zuordnung (Abs 4 Satz 2).** Bei gleichem Abstand gewinnt die Gemeinde mit der Begründung nach dem Stichtag.
* Das Modell bildet nur Abs 2 bis 4 mit ihren Zahlen. Die Frage, wer nach Abs 1 zu zählen ist, hängt von § 3 und § 4 ab, nicht modelliert.

## Rechtsprechung

Für § 7 RZG ist im RIS keine Entscheidung mit Rechtssatz hinterlegt (Abfrage „Registerzählungsgesetz“ bei Vwgh, Lvwg und Vfgh ohne Treffer).
Die Modelle folgen dem Wortlaut.

## Nicht modelliert

* § 1 Abs 2 und 3: Zwischenzählung durch Verordnung und Erhebung der Umgangssprache (Bundesregierung, Bundesminister; Ermessen).
* §§ 2 bis 5: Begriffe, Erhebungsgegenstände, Erhebungsart, Qualitätssicherung (Wohnsitzanalyse, Gemeindebekanntgabe).
* § 6: Mitwirkungspflichten, bPK und Datenübermittlung. Die Fristen des § 6 Abs 4 (sechs Monate nach dem Stichtag, sieben Monate beim Melderegister)
  und des § 6 Abs 5 (ein Monat nach Verlangen) richten sich an die Bundesanstalt und die Dateninhaber, nicht an die Person; sie sind hier nicht gerechnet.
* § 5 Abs 4 (Wohnsitzanalyse bei Zweifeln am Hauptwohnsitz) und § 5 Abs 6 (Bekanntgabe an die Gemeinden): die Abklärung, die einen Zuzug
  noch aus der Zählung nehmen kann, ist nicht modelliert (auch nicht der Einwand der Gemeinden gegen Ergebnisse nach § 7 Abs 2 und 3
  binnen drei Monaten); die Zahlen dieses Moduls sind nur die Zählbedingungen, nicht das Ergebnis.
* § 7 Abs 1: Feststellung innerhalb eines Jahres nach der letzten Datenlieferung; Abs 5: Kundmachung der Bürgerzahl.
* § 8, § 9 (Abgrenzung), §§ 10 bis 13 (Verweise, Vollziehung), Anlage 1 (Merkmale).

-/
-- Modultabelle: §§ 1 Abs 1, 7 Abs 2 bis 4 RZG (Stichtag, Hauptwohnsitz bei Zuzug und Gemeindewechsel) | `stichtagFuer`, `zuzugAusAuslandZaehlt`, `frühereGemeindeZurechnen`, `ohneStichtagHauptwohnsitzZaehlt`, `zuordnungAbs4`

namespace AustrianLawLean.RZG.Stichtag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Abs 1 RZG: Stichtag der Volks-, Arbeitsstätten-, Gebäude- und Wohnungszählung. Gezählt werden die Jahre 2011, 2021, 2031 usw.
    (Lesart zur Wende des Jahrzehnts: die Jahre, die auf 1 enden, ab 2011), jeweils am 31. Oktober. Vor 2011 gibt es keinen Stichtag nach diesem
    Gesetz; `none`.
    @key 20004583/p1/abs1
    @nicht-modelliert 20004583/p1/abs2: Zwischenzählung durch Verordnung der Bundesregierung (Ermessen über den Bedarf, keine Rechnung der Person)
    @nicht-modelliert 20004583/p1/abs3: Umgangssprache und Religionsbekenntnis durch Verordnung (Ermessen) -/
def stichtagFuer (jahr : Nat) : Option Datum :=
  if 2011 ≤ jahr ∧ jahr % 10 = 1 then some ⟨jahr, 10, 31⟩ else none

/-- § 7 Abs 3 RZG: Ein Zuzug aus dem Ausland wird bei der Feststellung nur dann berücksichtigt (notwendige Bedingung), wenn „mindestens über 90 aufeinander folgende Tage,
    welche den Stichtag einschließen, ihren Hauptwohnsitz im Inland hatten“. `tage` ist die Länge dieses Zeitraums (0, wenn am Stichtag kein
    Hauptwohnsitz im Inland besteht). `ja` ab 91 Tagen, `nein` bis 89 Tagen, bei genau 90 Tagen `offen` (Lesart, siehe Kopf). Gilt nur für
    Zuzug aus dem Ausland; ob der Fall vorliegt, prüft der Aufrufer.
    @key 20004583/p7/abs3
    @nicht-modelliert 20004583/p7/abs1: Feststellung innerhalb eines Jahres, eine Frist der Bundesanstalt ohne Rechtsfolge für Personen
    @nicht-modelliert 20004583/p7/abs5: Kundmachung der Zahlen im Bundesgesetzblatt (Pflicht des Ministers, keine Zählregel) -/
def zuzugAusAuslandZaehlt (tage : Nat) : Wertung :=
  if tage ≤ 89 then .nein else if tage = 90 then .offen else .ja

/-- § 7 Abs 2 RZG: Wer den Hauptwohnsitz vor dem Stichtag von einer Gemeinde in eine andere verlegt und nach dem Stichtag zurückverlegt, wird der
    früheren Gemeinde zugerechnet, wenn er seinen Hauptwohnsitz nicht „mindestens über 180 aufeinander folgende Tage, welche den Stichtag
    einschließen, in der Stichtagsgemeinde hatten“. `tage` ist die Länge des Zeitraums in der Stichtagsgemeinde. `ja` = der früheren Gemeinde
    zurechnen; `nein` ab 181 Tagen; bei genau 180 Tagen `offen` (Lesart wie in Abs 3).
    @key 20004583/p7/abs2 -/
def frühereGemeindeZurechnen (tage : Nat) : Wertung :=
  if tage ≤ 179 then .ja else if tage = 180 then .offen else .nein

/-- § 7 Abs 4 RZG: Personen ohne Hauptwohnsitz im Inland am Stichtag werden berücksichtigt, wenn „vor und nach dem Stichtag in Österreich jeweils
    mindestens 90 aufeinander folgende Tage einen Hauptwohnsitz hatten und zwischen der Aufgabe und der Begründung dieser Hauptwohnsitze
    weniger als 90 Tage liegen“. `vor` und `nach` sind die Längen der beiden Zeiträume, `luecke` sind die Tage zwischen Aufgabe und Begründung.
    `ja` = Abs 4 erfasst die Person; `nein` = eine der drei Bedingungen fehlt, Abs 4 erfasst sie nicht (ob ein anderer Abschnitt gilt, regelt
    das Modul nicht). Hier steht „mindestens 90“ ohne „über“: 90 Tage zählen.
    @key 20004583/p7/abs4 -/
def ohneStichtagHauptwohnsitzZaehlt (vor nach luecke : Nat) : Wertung :=
  if 90 ≤ vor ∧ 90 ≤ nach ∧ luecke < 90 then .ja else .nein

/-- Zu welcher Gemeinde eine Person nach § 7 Abs 4 Satz 2 RZG gehört. -/
inductive Zuordnung where
  /-- Die Gemeinde der Aufgabe des Hauptwohnsitzes. -/
  | aufgabegemeinde
  /-- Die Gemeinde der Begründung des Hauptwohnsitzes. -/
  | begruendungsgemeinde
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 2 RZG: Die Person gehört zu der Gemeinde, bei der das Datum der Begründung bzw. der Aufgabe „näher zum Stichtag liegt“; bei
    gleich langem Abstand zu der Gemeinde, bei der „die Begründung des Hauptwohnsitzes nach dem Stichtag erfolgte“. `abstandAufgabe` und
    `abstandBegruendung` sind die Kalendertage vom Stichtag. Die Funktion gilt für die Lage Aufgabe vor oder am Stichtag und Begründung nach
    dem Stichtag (Abs 4 Satz 1).
    @key 20004583/p7/abs4/satz2 -/
def zuordnungAbs4 (abstandAufgabe abstandBegruendung : Nat) : Zuordnung :=
  if abstandAufgabe < abstandBegruendung then .aufgabegemeinde else .begruendungsgemeinde

/-! ## Sätze -/

/-- Am Stichtag 2021 (31. Oktober) beginnt eine Zählung; für 2026 gibt es ohne Verordnung nach § 1 Abs 2 keinen Stichtag (`none`). -/
theorem stichtag_2021_und_nicht_2026 :
    stichtagFuer 2021 = some ⟨2021, 10, 31⟩ ∧ stichtagFuer 2026 = none := by
  decide

/-- Ausgewiesen: Ein `ja` nach Abs 3 setzt mindestens 91 Tage mit Hauptwohnsitz im Inland voraus. -/
theorem zuzug_ja_erst_ab_91 (t : Nat) (h : zuzugAusAuslandZaehlt t = .ja) : 91 ≤ t := by
  unfold zuzugAusAuslandZaehlt at h
  split at h
  · cases h
  · split at h
    · cases h
    · omega

/-- Ausgewiesen: Bei höchstens 89 Tagen ergibt Abs 3 `nein`. -/
theorem zuzug_nein_bis_89 (t : Nat) (h : t ≤ 89) : zuzugAusAuslandZaehlt t = .nein := by
  unfold zuzugAusAuslandZaehlt
  split
  · rfl
  · exfalso
    omega

/-- Ausgewiesen: Bis 179 Tage wird nach Abs 2 der früheren Gemeinde zugerechnet. -/
theorem fruehere_gemeinde_ja_bis_179 (t : Nat) (h : t ≤ 179) : frühereGemeindeZurechnen t = .ja := by
  unfold frühereGemeindeZurechnen
  split
  · rfl
  · exfalso
    omega

theorem fruehere_gemeinde_ja_nur_bis_179 (t : Nat) (h : frühereGemeindeZurechnen t = .ja) : t ≤ 179 := by
  unfold frühereGemeindeZurechnen at h
  split at h
  · omega
  · split at h
    · cases h
    · cases h

/-- Eine Lücke von 90 Tagen oder mehr schließt Abs 4 aus (`nein`), auch wenn beide Zeiträume reichen. Gegenstück: Lücke 89 mit je 90 Tagen
    ist `ja` (Beispiel unten). -/
theorem abs4_lucke_90_nein (vor nach : Nat) (luecke : Nat) (h : 90 ≤ luecke) :
    ohneStichtagHauptwohnsitzZaehlt vor nach luecke = .nein := by
  unfold ohneStichtagHauptwohnsitzZaehlt
  split
  · exfalso
    omega
  · rfl

/-- Die Zuordnung nach Abs 4 Satz 2 bei gleichem Abstand: die Begründung nach dem Stichtag gewinnt. -/
theorem zuordnung_gleicher_abstand (a : Nat) : zuordnungAbs4 a a = .begruendungsgemeinde := by
  unfold zuordnungAbs4
  split
  · exfalso
    omega
  · rfl

/-! ## Beispiele -/

example : zuzugAusAuslandZaehlt 89 = .nein := by decide
example : zuzugAusAuslandZaehlt 90 = .offen := by decide
example : zuzugAusAuslandZaehlt 91 = .ja := by decide
example : zuzugAusAuslandZaehlt 0 = .nein := by decide
example : frühereGemeindeZurechnen 179 = .ja := by decide
example : frühereGemeindeZurechnen 180 = .offen := by decide
example : frühereGemeindeZurechnen 181 = .nein := by decide
example : ohneStichtagHauptwohnsitzZaehlt 90 90 0 = .ja := by decide
example : ohneStichtagHauptwohnsitzZaehlt 89 90 0 = .nein := by decide
example : ohneStichtagHauptwohnsitzZaehlt 90 89 0 = .nein := by decide
example : ohneStichtagHauptwohnsitzZaehlt 90 90 89 = .ja := by decide
example : ohneStichtagHauptwohnsitzZaehlt 90 90 90 = .nein := by decide
example : zuordnungAbs4 3 5 = .aufgabegemeinde := by decide
example : zuordnungAbs4 5 5 = .begruendungsgemeinde := by decide
example : zuordnungAbs4 6 5 = .begruendungsgemeinde := by decide

end AustrianLawLean.RZG.Stichtag
