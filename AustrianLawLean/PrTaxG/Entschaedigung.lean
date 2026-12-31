import AustrianLawLean.Grundlagen.Datum

/-!
# Bund: Prüfungstaxengesetz (Gesetzesnummer `10009421`): Teilung der Prüfungstaxe, Zuschlag nach § 11 SchPflG, Rundung

@nicht-modelliert p1: Anspruch auf die Beträge der Anlage I, die das Modul nicht führt
@nicht-modelliert p3/abs1/satz1: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Entschädigung je Kandidatin, Teilprüfungen
@nicht-modelliert p3/abs1/satz3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Teilung nach Zeitanteil
@nicht-modelliert p3/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Festsetzung durch die Bundesministerin
@nicht-modelliert p3/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): aliquote Entschädigung je Monat (ein Sechstel)
@nicht-modelliert p3/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): aliquote Entschädigung bei Abbruch
@nicht-modelliert p3/abs6: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Ausschluss bei Vergütung nach § 63b GehG
@nicht-modelliert p4: Verweis auf Beträge für Gutachterkommissionen
@nicht-modelliert p5/abs1: nicht gerechnet, offen (siehe Bericht der Nacharbeit): jährliche Erhöhung mit dem Referenzbetrag
@nicht-modelliert p5/abs2/satz2: der Aufrufer von `runde10` übergibt den ungerundeten Betrag
@nicht-modelliert p6: Inkrafttreten und Übergang
@nicht-modelliert p6a: Anwendung der Anlage auf Reifeprüfungen ab 2014 bis 2016, Übergang
@nicht-modelliert p6b: Anwendung der Anlage auf das Schuljahr 2015/16, Übergang

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 30. Dezember 2026 (`GF_10009421`). Dokumentnummern: § 1 `NOR12128713` (seit 1. 4. 1999),
§ 3 `NOR40250473` (seit 1. 11. 2022), § 4 `NOR12120052`, § 5 `NOR40250474` (seit 1. 11. 2022), § 6 `NOR40250475` (seit 31. 12. 2022), § 6a `NOR40146768`, § 6b `NOR40182237`.
Die Beträge der Anlagen I, Ia und II sind hier nicht eingegeben (siehe unten). Die Zuschläge stehen im Gesetzestext, nicht in den Anlagen.
Wie die Beträge der Anlagen sind sie Grundbeträge nach dem Stand 1976, die nach § 5 Abs 1 erhöht werden.

## Geltungsbeginn

Die Zuschläge des § 3 Abs 7 gelten in der Fassung BGBl. I Nr. 227/2022 seit 1. November 2022 (§ 6 Abs 19 Satz 1);
`zuschlagGrundbetragCent` gibt für einen Stichtag davor `none` aus. Die Rundung des § 5 Abs 2 ist nur für die Fassung seit 1. 11. 2022 gelesen,
ältere Fassungen (ab 2016) sind nicht verglichen.

Modelliert sind hier:
* § 3 Abs 1 Satz 2 und Abs 5: die Prüfungstaxe wird bei mehreren Prüfern nach deren Anzahl geteilt. Das Modell gibt nur dann einen
  Betrag aus, wenn die Teilung in ganzen Cent aufgeht; das Gesetz ordnet keine Rundung an (`teilen`).
* § 3 Abs 7: Zuschlag bei Prüfungen nach § 11 Abs 4 und 5 des Schulpflichtgesetzes 1985 (1,30 Euro für die Prüferin oder den Prüfer,
  je 0,20 Euro für Vorsitz und Schriftführung, Grundbeträge nach dem Stand 1976). Der Absatz nennt nur diese Prüfungen,
  für andere sagt er nichts (`zuschlagGrundbetragCent`).
* § 5 Abs 2 Satz 1: Beträge auf volle 10 Cent, Rest unter 5 Cent weg, 5 Cent und mehr aufwärts (`runde10`, kaufmännische Rundung).

**Valorisierung der Zuschläge:** § 6 Abs 19 Satz 2: „Auf die in der Novelle angeführten Beträge, welche dem Stand des
Jahres 1976 entsprechen, ist § 5 Abs. 1 des Bundesgesetzes BGBl. Nr. 314/1976 anzuwenden.“ BGBl. Nr. 314/1976 ist das
Prüfungstaxengesetz selbst. 1,30 und 0,20 Euro sind daher nicht die gebührenden Beträge, sondern werden wie die Anlagen
erhöht. Den erhöhten Betrag rechnet das Modell nicht.

**Nicht modelliert:** Die Beträge der Anlagen I, Ia, II und III (Tabellen, mit denen gerechnet wird); § 1 und § 2 (wer die Entschädigung erhält);
§ 3 Abs 1 Satz 1 (Taxe je Kandidat) und Satz 3 (schriftliche, grafische und praktische Prüfungen nach dem zeitlichen Anteil); § 3 Abs 2 bis 4 und 6 (Teilprüfungen, Betreuung von Arbeiten, Abbruch der Betreuung,
Verhältnis zu § 63b GehG); § 4 und § 4a (Gutachterkommissionen und Zertifizierungskommission); § 5 Abs 1 (Valorisierung zum 1. September nach dem
Anstieg des Referenzbetrags: Die Kette der ungerundeten Beträge wird nicht gerechnet, siehe § 5 Abs 2 Satz 2); § 6 (Übergangsbestimmungen, Fassungen
ab 1976 bis 2022). Eine Entschädigung im Einzelfall rechnet das Modell nicht; es prüft die Teilung und die Zuschläge an gegebenen Beträgen.
-/

namespace AustrianLawLean.PrTaxG.Entschaedigung

/-- Rolle im Prüfungsverfahren: Prüferin oder Prüfer, Vorsitz, Schriftführung (§ 3 Abs 7). -/
inductive Rolle where
  | pruefer
  | vorsitz
  | schriftfuehrung
  deriving DecidableEq, Repr

/-- Teilung der Prüfungstaxe nach der Anzahl der beteiligten Personen in Cent: § 3 Abs 1 Satz 2 für mündliche Prüfungen ohne Sonderbestimmung der Anlage I oder Ia,
Abs 5 für die Korrektur abschließender Arbeiten. Die Zeitteilung des § 3 Abs 1 Satz 3 ist nicht hier.
`none`, wenn die Teilung nicht in ganzen Cent aufgeht oder keine Person beteiligt ist: das Gesetz ordnet keine Rundung an.
    @key p3/abs1/satz2 @key p3/abs5 -/
def teilen (taxe n : Nat) : Option Nat :=
  if 0 < n ∧ taxe % n = 0 then some (taxe / n) else none

/-- Grundbetrag des Zuschlags nach § 3 Abs 7 in Cent, Stand 1976: 130 Cent für die Prüferin oder den Prüfer, 20 Cent für
Vorsitz und Schriftführung. Der gebührende Betrag ist nach § 5 Abs 1 erhöht (§ 6 Abs 19 Satz 2) und wird nicht gerechnet.
`stichtag` ist der Tag der Prüfung (Geltung seit 1. 11. 2022). `schulpflichtPruefung` ist das Tatbestandsmerkmal ‚Prüfungen gemäß § 11 Abs 4 und 5 SchPflG‘ (Tatsache, ohne Voreinstellung).
`none`: der Absatz regelt diese Prüfung nicht.
    @key p3/abs7 -/
def zuschlagGrundbetragCent (stichtag : AustrianLawLean.Grundlagen.Datum) (schulpflichtPruefung : Bool) (r : Rolle) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2022, 11, 1⟩ then none
  else if schulpflichtPruefung then
    some (match r with
      | .pruefer => 130
      | .vorsitz => 20
      | .schriftfuehrung => 20)
  else none

/-- Kaufmännische Rundung auf volle 10 Cent nach § 5 Abs 2 Satz 1: Rest unter 5 Cent fällt weg, ab 5 Cent wird aufgerundet.
    @key p5/abs2/satz1 -/
def runde10 (c : Nat) : Nat := ((c + 5) / 10) * 10

/-- Die gerundete Summe ist durch 10 teilbar. -/
theorem prtaxg_runde10_durch_zehn (c : Nat) : runde10 c % 10 = 0 := by
  unfold runde10
  omega

/-- Die Rundung verschiebt um höchstens 4 Cent nach unten und um höchstens 5 Cent nach oben; beides ist scharf
(1.234 Cent werden 1.230, 1.235 Cent werden 1.240). -/
theorem prtaxg_runde10_abstand (c : Nat) : c ≤ runde10 c + 4 ∧ runde10 c ≤ c + 5 := by
  unfold runde10
  omega

/-- Ausgewiesen: die Rundung ist monoton, sie dreht eine Reihenfolge von Beträgen nie um. -/
theorem prtaxg_runde10_monoton (a b : Nat) (h : a ≤ b) : runde10 a ≤ runde10 b := by
  unfold runde10
  omega

/-- Beispiele für die Rundung nach § 5 Abs 2: 1.235 Cent auf 1.240 Cent aufgerundet, 1.234 Cent auf 1.230 Cent abgerundet. -/
example : runde10 1235 = 1240 ∧ runde10 1234 = 1230 ∧ runde10 0 = 0 := by
  decide

/-- Beispiel: 120 Euro Prüfungstaxe, zwei Prüfer: je 60 Euro. Drei Prüfer teilen 1.000 Cent nicht in ganze Cent: kein Betrag. -/
example : teilen 12000 2 = some 6000 ∧ teilen 1000 3 = none ∧ teilen 1000 0 = none := by
  decide

/-- Eine geteilte Taxe ergibt, mit der Anzahl multipliziert, die ungeteilte Taxe zurück. -/
theorem prtaxg_teilen_exakt (taxe n q : Nat) (h : teilen taxe n = some q) : q * n = taxe := by
  unfold teilen at h
  split at h
  · rename_i hc
    cases h
    exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hc.2)
  · cases h

/-- Beispiel für § 3 Abs 7: Grundbetrag (Stand 1976) 1,30 Euro für die Prüferin oder den Prüfer, je 0,20 Euro für
Vorsitz und Schriftführung. Eine andere Prüfung hat keinen Zuschlag nach diesem Absatz; vor dem 1. 11. 2022 keiner. -/
example : zuschlagGrundbetragCent ⟨2026, 3, 1⟩ true .pruefer = some 130 ∧
    zuschlagGrundbetragCent ⟨2026, 3, 1⟩ true .vorsitz = some 20 ∧
    zuschlagGrundbetragCent ⟨2026, 3, 1⟩ true .schriftfuehrung = some 20 ∧
    zuschlagGrundbetragCent ⟨2026, 3, 1⟩ false .pruefer = none ∧
    zuschlagGrundbetragCent ⟨2022, 10, 31⟩ true .pruefer = none ∧
    zuschlagGrundbetragCent ⟨2022, 11, 1⟩ true .pruefer = some 130 := by
  decide

end AustrianLawLean.PrTaxG.Entschaedigung
