/-!
# Steiermärkisches Veranstaltungsgesetz 2012: Verfahrensart und Fristen (§§ 2, 7, 8, 9, 29)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 14. Dezember 2026, Gesetzesnummer 20000296
(„Stammfassung: LGBl. Nr. 88/2012“, zuletzt geändert durch LGBl. Nr. 19/2026). Dokumentnummern der geltenden Fassung (Einzelansicht,
RIS, 14. Dezember 2026): § 2 LST40013095 (ab 13. Dezember 2013), § 7 LST40004493 (ab 1. November 2012), § 8
LST40013085 und § 9 LST40013086 (ab 1. Jänner 2014), § 29 LST40013093 (ab 1. Jänner 2014). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 2 Z 8: „Großveranstaltungen: Veranstaltungen, zu denen während der Veranstaltungsdauer mehr als 20.000
Personen erwartet werden oder Veranstaltungen, die an einem Veranstaltungstag gleichzeitig von mehr als
20.000 Personen besucht werden können“.

§ 2 Z 9: „Kleinveranstaltungen: Veranstaltungen, zu denen während der Veranstaltungsdauer nicht mehr als 300
Personen erwartet werden oder die an einem Veranstaltungstag gleichzeitig von nicht mehr als 300 Personen
besucht werden können und bei denen keine Gefährdung im Sinn des § 4 Abs. 2 Z 1 zu erwarten ist, die Veranstaltungszeit zwischen 8 und 23 Uhr […] liegt und die
Veranstaltungsdauer nicht mehr als drei Veranstaltungstage beträgt“.

§ 7 Abs 2: „Die Veranstalterin/Der Veranstalter hat die Durchführung meldepflichtiger Veranstaltungen spätestens
zwei Wochen vor ihrem Beginn der Behörde schriftlich zu melden.“ (§ 7 Abs 1 Z 4: Kleinveranstaltungen sind
meldepflichtig.)

§ 8 Abs 1: „Anzeigepflichtig sind alle Veranstaltungen, die nicht melde- oder bewilligungspflichtig sind.“
§ 8 Abs 2: „Die Veranstalterin/Der Veranstalter hat die Durchführung anzeigepflichtiger Veranstaltungen
spätestens sechs Wochen vor ihrem Beginn der Behörde schriftlich anzuzeigen.“

§ 9 Abs 1: Großveranstaltungen sind „bewilligungspflichtig“, sofern sie nicht von einer
Veranstaltungsstättenbewilligung umfasst sind. § 9 Abs 2: „spätestens drei Monate vor ihrem Beginn bei der
Behörde schriftlich zu beantragen“.

§ 29 Abs 2: „Verwaltungsübertretungen nach Abs. 1 sind […] mit Geldstrafen bis zu 15.000 Euro zu bestrafen.“

Rechtsprechung: nicht abgefragt. Landesrechtliche Entscheidungen (Lvwg, VwGH) zu den §§ 2, 7 bis 9 sind nicht gesucht.

## Befunde

* **Drei Verfahren, nach der Größe und nicht nach dem Inhalt:** Melden (§ 7), Anzeigen (§ 8) und Bewilligen (§ 9).
  Eine Kleinveranstaltung ist nie zugleich Großveranstaltung (`klein_nicht_gross`); die Einordnung der Beispiele
  steht in den `example`-Zeilen der Datei. Eine Gefährdung im Sinn des § 4 Abs 2 Z 1 schließt die Kleinveranstaltung
  aus (`klein_gefaehrdung`).
* **Fristen sind verschieden lang:** Meldung zwei Wochen, Anzeige sechs Wochen, Großveranstaltung drei Monate
  (in Tagen nicht gerechnet, siehe `frist`). Die Anzeige ist also früher zu erstatten als die Meldung
  (`fristen_stufen`, ausgewiesen).
* **Grenzen beidseitig:** 300 Personen und 20 000 Personen (`klein_grenze_300`, `gross_grenze_20000`).
  Die Kleinveranstaltung verlangt die Zeit zwischen 8 und 23 Uhr und höchstens drei Veranstaltungstage.

## Annahmen und Lesarten

1. **Lesart „oder“ in § 2 Z 8 und Z 9:** Großveranstaltung, wenn die Gesamtzahl ODER die gleichzeitige Zahl über
   20 000 liegt (Alternative). Kleinveranstaltung nur, wenn BEIDE Zahlen nicht über 300 liegen (das Modell
   wählt die strengere Lesart; die Alternative „Gesamtzahl genügt“ würde eine Veranstaltung mit mehr als 300
   gleichzeitigen Besuchern als klein einstufen. Das ist offen und in den Fragen angesprochen).
2. **Lesart Monate:** Drei Monate werden nicht in Tagen umgerechnet; `frist` liefert für die Bewilligung `none`.
3. **Tatsachen als Eingabe:** Gesamtzahl, gleichzeitige Zahl, Beginn- und Endstunde und Dauer in Tagen sind
   Pflichtfelder.

## Nicht modelliert

* § 1 (Ausnahmen: Gastgewerbe, Lichtspielgesetz, Tanzschulgesetz, Schischulgesetz, Wettgesetz, Brauchtum).
* § 7 Abs 1 Z 1 bis Z 3 (Gastgewerbebetrieb, mobile Veranstaltungen, Veranstaltung in einer Veranstaltungsstätte mit Bewilligung): hier
  nicht eingeordnet; die Einordnung nach Größe gilt nur für die Fälle ohne diese Zusatzmerkmale.
* § 8 Abs 3 bis § 8 Abs 9 (Inhalt der Anzeige, Auflagen, Untersagung, Bestätigung vier Tage vor Beginn).
* § 9 Abs 3 bis § 9 Abs 9 (Verfahren der Großveranstaltung), § 15 bis § 22 (Veranstaltungsstätten), § 29 Abs 1.
* Die Strafhöhe wird nur als Zahl festgehalten (`hoechstStrafeEuro`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkVAG.Anzeige

/-- Verfahrensart: Melden (§ 7), Anzeigen (§ 8), Bewilligen (§ 9). -/
inductive Verfahren where
  | melden
  | anzeigen
  | bewilligen
  deriving DecidableEq, Repr

/-- Tatsachen einer Veranstaltung. Alle Felder sind Pflicht, ohne Voreinstellung. -/
structure Veranstaltung where
  /-- § 2 Z 8 und Z 9: erwartete Gesamtzahl der Personen während der Dauer. -/
  gesamtPersonen : Nat
  /-- § 2 Z 8 und Z 9: Zahl der Personen, die an einem Tag gleichzeitig besucht werden können. -/
  gleichzeitig : Nat
  /-- § 2 Z 9: Beginn der Veranstaltungszeit (volle Stunde). -/
  beginnStunde : Nat
  /-- § 2 Z 9: Ende der Veranstaltungszeit (volle Stunde). -/
  endeStunde : Nat
  /-- § 2 Z 9: Dauer in Veranstaltungstagen. -/
  dauerTage : Nat
  /-- § 2 Z 9 lit a: ist eine Gefährdung im Sinn des § 4 Abs 2 Z 1 zu erwarten? Pflichtfeld. -/
  gefaehrdungZuErwarten : Bool

/-- § 2 Z 8: Großveranstaltung (Lesart: eine der beiden Zahlen über 20 000). -/
def grossveranstaltung (v : Veranstaltung) : Prop :=
  20000 < v.gesamtPersonen ∨ 20000 < v.gleichzeitig

/-- § 2 Z 9: Kleinveranstaltung (Lesart: beide Zahlen höchstens 300, Zeit 8 bis 23 Uhr, höchstens drei Tage). -/
def kleinveranstaltung (v : Veranstaltung) : Prop :=
  v.gesamtPersonen ≤ 300 ∧ v.gleichzeitig ≤ 300 ∧ v.gefaehrdungZuErwarten = false ∧ 8 ≤ v.beginnStunde ∧
    v.endeStunde ≤ 23 ∧ v.dauerTage ≤ 3

instance (v : Veranstaltung) : Decidable (grossveranstaltung v) := by
  unfold grossveranstaltung; infer_instance

instance (v : Veranstaltung) : Decidable (kleinveranstaltung v) := by
  unfold kleinveranstaltung; infer_instance

/-- Verfahrensart: Großveranstaltung bewilligen (§ 9), Kleinveranstaltung melden (§ 7 Abs 1 Z 4),
sonst anzeigen (§ 8 Abs 1). -/
def verfahren (v : Veranstaltung) : Verfahren :=
  if grossveranstaltung v then .bewilligen
  else if kleinveranstaltung v then .melden
  else .anzeigen

/-- Frist in Tagen vor Beginn: Meldung zwei Wochen (§ 7 Abs 2), Anzeige sechs Wochen (§ 8 Abs 2).
Die Bewilligung hat drei Monate (§ 9 Abs 2); Monate werden hier nicht in Tage gerechnet, daher `none`. -/
def frist : Verfahren → Option Nat
  | .melden => some 14
  | .anzeigen => some 42
  | .bewilligen => none

/-- § 2 Z 9 und § 7 Abs 1 Z 4: eine Kleinveranstaltung ist nie zugleich Großveranstaltung. -/
theorem klein_nicht_gross (v : Veranstaltung) (h : kleinveranstaltung v) :
    ¬ grossveranstaltung v := by
  unfold kleinveranstaltung at h
  unfold grossveranstaltung
  omega

/-- § 2 Z 9: Grenze bei 300 Personen. Mit 300 gleichzeitigen Besuchern (und sonst passend) ist es klein,
mit 301 nicht mehr. -/
def beispielKlein : Veranstaltung :=
  ⟨100, 300, 10, 22, 1, false⟩

theorem klein_grenze_300 :
    kleinveranstaltung beispielKlein ∧
      ¬ kleinveranstaltung { beispielKlein with gleichzeitig := 301 } := by
  decide

/-- § 2 Z 9: Grenze bei 300 Personen insgesamt, beidseitig. -/
theorem klein_gesamt_grenze_300 :
    kleinveranstaltung { beispielKlein with gesamtPersonen := 300 } ∧
      ¬ kleinveranstaltung { beispielKlein with gesamtPersonen := 301 } := by
  decide

/-- § 2 Z 9: die Zeit bis 23 Uhr, beidseitig. -/
theorem klein_ende_grenze :
    kleinveranstaltung { beispielKlein with endeStunde := 23 } ∧
      ¬ kleinveranstaltung { beispielKlein with endeStunde := 24 } := by
  decide

/-- § 2 Z 9 lit a: eine zu erwartende Gefährdung schließt die Kleinveranstaltung aus. -/
theorem klein_gefaehrdung :
    kleinveranstaltung beispielKlein ∧
      ¬ kleinveranstaltung { beispielKlein with gefaehrdungZuErwarten := true } := by
  decide

/-- § 2 Z 8: Grenze bei 20 000 Personen, gesamt und gleichzeitig, beidseitig. -/
theorem gross_gleichzeitig_grenze_20000 :
    ¬ grossveranstaltung { beispielKlein with gleichzeitig := 20000 } ∧
      grossveranstaltung { beispielKlein with gleichzeitig := 20001 } := by
  decide

theorem gross_grenze_20000 :
    ¬ grossveranstaltung { beispielKlein with gesamtPersonen := 20000 } ∧
      grossveranstaltung { beispielKlein with gesamtPersonen := 20001 } := by
  decide

/-- § 2 Z 9: die Zeit zwischen 8 und 23 Uhr. Beginn um 7 Uhr: nicht klein. -/
theorem klein_zeit_grenze :
    kleinveranstaltung { beispielKlein with beginnStunde := 8 } ∧
      ¬ kleinveranstaltung { beispielKlein with beginnStunde := 7 } := by
  decide

/-- § 2 Z 9: höchstens drei Veranstaltungstage. Am vierten Tag nicht mehr klein. -/
theorem klein_dauer_grenze :
    kleinveranstaltung { beispielKlein with dauerTage := 3 } ∧
      ¬ kleinveranstaltung { beispielKlein with dauerTage := 4 } := by
  decide

/-- § 7 Abs 2 (zwei Wochen, 14 Tage) und § 8 Abs 2 (sechs Wochen, 42 Tage) als Werte; die Meldung ist die kürzere Frist. Definitionsentfaltung (ausgewiesen). -/
theorem fristen_stufen :
    frist .melden = some 14 ∧ frist .anzeigen = some 42 ∧ frist .bewilligen = none := by
  decide

/-- Drei Verfahrensarten, je ein Beispiel, damit keine leer ist. -/
example : verfahren beispielKlein = .melden := by decide

example : verfahren { beispielKlein with gleichzeitig := 301, gesamtPersonen := 301 } = .anzeigen := by
  decide

example : verfahren { beispielKlein with gleichzeitig := 20001, gesamtPersonen := 20001 } =
    .bewilligen := by
  decide

/-- § 29 Abs 2: Geldstrafe bis zu 15 000 Euro. -/
def hoechstStrafeEuro : Nat := 15000

example : hoechstStrafeEuro = 15000 := by decide

end AustrianLawLean.StmkVAG.Anzeige
