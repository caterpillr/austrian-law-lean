import AustrianLawLean.Grundlagen.Wertung

/-!
# Digitale Plattformen-Meldepflichtgesetz: Freistellung der Anbieter und Meldepflicht (DPMG §§ 5, 14 Abs 1)

Gesetz: Digitale Plattformen-Meldepflichtgesetz – DPMG, Gesetzesnummer 20011970 (RIS), in Kraft seit 1. 1. 2023 (§ 35 Abs 1).
Fassung: RIS, geltende Fassung am 30. Dezember 2026. § 5 (`NOR40246124`) und § 14 (`NOR40246133`) stehen seit 1. 1. 2023 unverändert.

Das Modul rechnet **ob ein Anbieter nach § 5 Abs 4 freigestellt ist** (Z 1 bis Z 4) und **ob ein Anbieter nach § 5 Abs 3 meldepflichtig ist**.
Außerdem sagt es für § 14 Abs 1, ob die Meldepflicht an den Tatsachen scheitert (Lage nicht im teilnehmenden Staat, Rechtsgeschäft nicht
zustande gekommen, Vergütung nicht bezahlt).

**Eingaben** sind Tatsachen (Pflichtfelder ohne Voreinstellung) und eine Wertung für die Börsennotierung (Z 2), deren Begriffe das Gesetz nicht
festlegt. Die Zahlen sind ganze Zahlen und Cent (`vergutungCent`).

**Lesart Z 3:** „mehr als 2 000 relevante Tätigkeiten … im Zusammenhang mit einer inserierten Immobilieneinheit“ wird je Einheit
gezählt (Feld `taetigkeitenJeEinheit`); der Text sagt nicht eindeutig, ob die Zahl über alle Einheiten zusammen gilt. Hier steht die
größte Zahl je Einheit, weil die Summe die Ausnahme sonst leichter auslösen würde. Das ist eine Lesart, kein Befund.

**§ 14 Abs 1 Satz 2** („Die Meldepflicht besteht nur, wenn …“) nennt eine notwendige Bedingung. Fehlt sie, ist die Meldung ausgeschlossen. Ist
sie erfüllt, steht das nur nicht entgegen: Freistellung (§ 5 Abs 4) und Befreiung (§ 16) sind dann noch zu prüfen.

Die Freistellung und die Meldepflicht gelten für Meldezeiträume ab 2023 (§ 35 Abs 1); für frühere gibt `meldepflichtigFuer` `none` aus.

## Geltungsbeginn

Die Fassung seit 1. 1. 2023 (§ 35 Abs 1) gilt für § 5 und § 14 unverändert; `meldepflichtigFuer` gibt für Meldezeiträume vor 2023 `none` aus.

**Lesart Z 4 (offen):** Ob Z 4 nur den Verkauf von Waren betrifft, sagt der Wortlaut nicht. Das Modul folgt dem Wortlaut (Summe aller
Vergütungen); das ist eine Frage für die Auslegung, nicht entschieden.

## Nicht modelliert

* § 14 Abs 2: Ein Betreiber, der im Inland registriert ist, meldet nur in diesem einen Mitgliedstaat und nur Anbieter in einem Mitgliedstaat.
  Das Modul kennt die Betreiberart nicht und prüft nur die Bezüge aus § 14 Abs 1 (`teilnehmenderBezug`). Wo § 14 Abs 2 den Kreis enger
  zieht, gibt das Modul zu viel „nicht ausgeschlossen“ aus.
* § 13 Abs 5 (Meldeumfang bei Registrierung im Inland) und § 13 Abs 1 bis 4 (Inhalt der Meldung; Fassung 2025 ab 1. 1. 2026).
* § 4 Abs 3 bis 5 (Betreiberarten, Freistellung des Betreibers, Drittland), § 16 Abs 2 (Wahl des Mitgliedstaats), § 17 bis 21 (Sorgfalt, Ansässigkeit).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DPMG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Tatsachen und die eine Wertung zu einem Anbieter für die Freistellung (§ 5 Abs 4) und die Meldepflicht (§ 5 Abs 3). Alle Felder
    sind Pflichtangaben; eine Voreinstellung gibt es nicht. -/
structure AnbieterLage where
  /-- § 5 Abs 4 Z 1: ein staatlicher Rechtsträger (§ 6 Z 9). -/
  staatlich : Bool
  /-- § 6 Z 8 (‚eine juristische Person oder ein Rechtsgebilde‘): der Anbieter ist ein Rechtsträger. Z 2 und Z 3 gelten nur für ihn
      („bei dem es sich um einen Rechtsträger handelt“); Z 1 und Z 4 nicht. -/
  rechtstraeger : Bool
  /-- § 5 Abs 4 Z 2: Aktien regelmäßig an einer anerkannten Wertpapierbörse gehandelt, oder ein mit einem solchen verbundener Rechtsträger.
      Eine Wertung, weil „regelmäßig“ und „anerkannt“ im Gesetz nicht festgelegt sind. -/
  boerse : Wertung.Wertung
  /-- § 5 Abs 4 Z 3 (Lesart, siehe Kopf): die größte Zahl der relevanten Tätigkeiten nach § 3 Abs 1 Z 1 im Meldezeitraum, die sich auf eine
      inserierte Immobilieneinheit beziehen. -/
  taetigkeitenJeEinheit : Nat
  /-- § 5 Abs 4 Z 4: Zahl der relevanten Tätigkeiten nach § 3 Abs 1 Z 3 (Verkauf von Waren) im Meldezeitraum. -/
  warenTaetigkeiten : Nat
  /-- § 5 Abs 4 Z 4: Gesamtbetrag der gezahlten oder gutgeschriebenen Vergütung im Meldezeitraum, in Cent (nach § 3 Abs 3 abzüglich der
      einbehaltenen Gebühren, Provisionen und Steuern). -/
  vergutungCent : Nat
  /-- § 5 Abs 2: im Meldezeitraum aktiv (eine relevante Tätigkeit ausgeübt oder eine Vergütung gezahlt oder gutgeschrieben). -/
  aktiv : Bool

/-- § 5 Abs 4 Z 3: mehr als 2 000 relevante Tätigkeiten nach § 3 Abs 1 Z 1 je inserierte Immobilieneinheit (Lesart, siehe Kopf). -/
def immobilienAusnahme (a : AnbieterLage) : Bool := decide (2000 < a.taetigkeitenJeEinheit)

/-- § 5 Abs 4 Z 4: weniger als 30 relevante Tätigkeiten nach § 3 Abs 1 Z 3 **und** höchstens 2 000 Euro (200 000 Cent) Gesamtbetrag der
    Vergütung. Beide Bedingungen gelten zusammen (das Wort „und“ im Gesetz).
    **Lesart:** „Gesamtbetrag der … Vergütung“ wird wörtlich als Summe aller Vergütungen des Anbieters gelesen. Der Wortlaut sagt nicht, ob Z 4
    nur für den Verkauf von Waren gilt. Nach dieser Lesart ist ein Vermieter ohne Verkauf (0 Tätigkeiten, bis 2 000 Euro) freigestellt. Ob das
    so gemeint ist, ist offen (siehe Kopf). -/
def kleinAusnahme (a : AnbieterLage) : Bool :=
  decide (a.warenTaetigkeiten < 30) && decide (a.vergutungCent ≤ 200000)

/-- § 5 Abs 4: freigestellt ist, wer eine der vier Nummern erfüllt. `ja`, sobald eine Nummer feststeht; `nein`, wenn Z 2 verneint und
    die Tatsachen keine Ausnahme tragen; sonst `offen` (nur Z 2 ist offen). -/
def freigestelltW (a : AnbieterLage) : Wertung.Wertung :=
  oder (ofBool a.staatlich)
    (oder (und (ofBool a.rechtstraeger) a.boerse)
      (ofBool ((a.rechtstraeger && immobilienAusnahme a) || kleinAusnahme a)))

/-- § 5 Abs 3: meldepflichtig ist, wer aktiv und nicht freigestellt ist. -/
def meldepflichtigW (a : AnbieterLage) : Wertung.Wertung :=
  und (ofBool a.aktiv) (nicht (freigestelltW a))

/-- Die Tatsachen für § 14 Abs 1: der Anbieter (oder das unbewegliche Vermögen) ist mit einem teilnehmenden Staat verbunden, das
    Rechtsgeschäft ist zustande gekommen, und die Vergütung ist bezahlt oder gutgeschrieben. -/
structure MeldungLage where
  /-- § 14 Abs 1 Satz 1: der Anbieter ist in einem teilnehmenden Staat ansässig (§ 21), oder das unbewegliche Vermögen liegt dort. -/
  teilnehmenderBezug : Bool
  /-- § 14 Abs 1 Satz 2: das Rechtsgeschäft ist zustande gekommen. -/
  zustandegekommen : Bool
  /-- § 14 Abs 1 Satz 2: die Vergütung ist bezahlt oder gutgeschrieben. -/
  bezahlt : Bool

/-- § 14 Abs 1 Satz 2 („Die Meldepflicht besteht nur, wenn …“): `false`, wenn eine der drei Tatsachen fehlt, sonst `true`. `true` heißt nur,
    dass diese Stelle nicht entgegensteht; Freistellung (§ 5 Abs 4) und Befreiung (§ 16) sind dann noch zu prüfen. -/
def meldungNach14NichtAusgeschlossen (m : MeldungLage) : Bool :=
  m.teilnehmenderBezug && m.zustandegekommen && m.bezahlt

/-- § 5 Abs 3 für den Meldezeitraum `jahr`: das Gesetz gilt für Meldezeiträume ab 2023 (§ 35 Abs 1); davor `none`. -/
def meldepflichtigFuer (jahr : Nat) (a : AnbieterLage) : Option Wertung.Wertung :=
  if decide (2023 ≤ jahr) then some (meldepflichtigW a) else none

/-! ## Sätze und Beispiele -/

/-- **Satz:** Wer eine staatliche Stelle ist, ist nach § 5 Abs 4 Z 1 freigestellt, gleich wie hoch die übrigen Zahlen sind und was die
    Börsenfrage ergibt. -/
theorem staatlich_freigestellt (a : AnbieterLage) (h : a.staatlich = true) :
    freigestelltW a = Wertung.Wertung.ja := by
  unfold freigestelltW
  simp [h, ofBool, oder]

set_option linter.unusedSimpArgs false in
/-- **Satz:** Ohne Börsennotierung (`nein`), ohne staatlichen Rechtsträger und ohne Z 3 und Z 4 ist der Anbieter nicht freigestellt; er ist
    dann meldepflichtig, wenn er aktiv ist. Das ist der Umkehrschluss aus der Definition in § 5 Abs 4 (‚freigestellt ist jeder Anbieter, bei dem eine der Nummern erfüllt ist‘) und
    gilt nur, weil alle Nummern als Tatsachen feststehen. -/
theorem ohne_ausnahme_meldepflichtig (a : AnbieterLage) (h1 : a.staatlich = false) (h2 : a.boerse = Wertung.Wertung.nein)
    (h3 : immobilienAusnahme a = false) (h4 : kleinAusnahme a = false) (h5 : a.aktiv = true) :
    meldepflichtigW a = Wertung.Wertung.ja := by
  unfold meldepflichtigW freigestelltW
  cases hr : a.rechtstraeger <;> simp [h1, h2, h3, h4, h5, hr, ofBool, oder, und, nicht]

/-- Ein Muster für Beispiele: ein Rechtsträger ohne Börsennotierung, aktiv, mit den genannten Zahlen. -/
def beispielAnbieter (waren cent je : Nat) : AnbieterLage :=
  { staatlich := false, rechtstraeger := true, boerse := .nein, taetigkeitenJeEinheit := je, warenTaetigkeiten := waren,
    vergutungCent := cent, aktiv := true }

/-- **Beispiel:** Verkauf von 29 Waren für 2 000 Euro (200 000 Cent): Nummer 4 greift, also ist der Anbieter freigestellt. -/

example : freigestelltW (beispielAnbieter 29 200000 0) = Wertung.Wertung.ja := by decide

/-- **Beispiel (Grenze der Zahl):** 30 Warenverkäufe nehmen Nummer 4 weg; ohne Z 3 ist der Anbieter meldepflichtig. -/
example : freigestelltW (beispielAnbieter 30 200000 0) = Wertung.Wertung.nein := by decide
example : meldepflichtigW (beispielAnbieter 30 200000 0) = Wertung.Wertung.ja := by decide

/-- **Beispiel (Grenze des Betrags):** 200 001 Cent sind mehr als 2 000 Euro: Nummer 4 greift nicht. -/
example : freigestelltW (beispielAnbieter 29 200001 0) = Wertung.Wertung.nein := by decide

/-- **Beispiel (Grenze von Z 3):** 2 000 Tätigkeiten je Einheit sind nicht „mehr als 2 000“; 2 001 schon. -/
example : freigestelltW (beispielAnbieter 30 200001 2000) = Wertung.Wertung.nein := by decide
example : freigestelltW (beispielAnbieter 30 200001 2001) = Wertung.Wertung.ja := by decide

/-- **Beispiel (natürliche Person):** Z 3 gilt nur für Rechtsträger: 2 001 Vermietungen einer Einheit machen eine natürliche Person nicht frei. -/
example : freigestelltW { beispielAnbieter 30 200001 2001 with rechtstraeger := false } = Wertung.Wertung.nein := by decide

/-- **Beispiel (Lesart Z 4):** ein Vermieter ohne Verkauf mit 1 500 Euro ist nach dem Wortlaut von Z 4 freigestellt (siehe Lesart). -/
example : freigestelltW { beispielAnbieter 0 150000 0 with rechtstraeger := false } = Wertung.Wertung.ja := by decide

/-- **Beispiel (Börse offen):** Ohne Tatsache zu Z 2 bleibt die Freistellung offen, wenn Z 3 und Z 4 nicht greifen. -/
example : freigestelltW { beispielAnbieter 30 200001 0 with boerse := .offen } = Wertung.Wertung.offen := by decide

/-- **Beispiel:** Ein Anbieter, der im Meldezeitraum nichts gemacht und nichts bekommen hat, ist nicht aktiv und daher nicht meldepflichtig. -/
example : meldepflichtigW { beispielAnbieter 30 200001 0 with aktiv := false } = Wertung.Wertung.nein := by decide

/-- **Beispiel:** Im Meldezeitraum 2022 gilt das Gesetz nicht: `none`. -/
example : meldepflichtigFuer 2022 (beispielAnbieter 30 200001 0) = none := by decide

/-- **Beispiel:** Liegt die Vergütung nicht vor (nicht bezahlt), steht § 14 Abs 1 der Meldung entgegen. -/
example : meldungNach14NichtAusgeschlossen ⟨true, true, false⟩ = false := by decide
example : meldungNach14NichtAusgeschlossen ⟨true, true, true⟩ = true := by decide

/-! ## Rechtsprechung

Abfrage am 30. 12. 2026 nach dem Titel („Digitale Plattformen-Meldepflichtgesetz“): keine Treffer (Vwgh, Vfgh, Lvwg, Justiz).
Zu § 5 und § 14 gibt es keinen Rechtssatz. -/

end AustrianLawLean.DPMG
