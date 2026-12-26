import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Pensionsanpassung 2027 (§ 823 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 823 (`NOR40279636`), § 108h (`NOR40270809`).
§ 823 kommt aus BGBl. I Nr. 62/2026.

Zitate:
* **§ 823 Abs 1 ASVG:** „Abweichend von § 108h Abs. 1 erster Satz sowie Abs. 2 und 2a ist die
  Pensionserhöhung für das bzw. im Kalenderjahr 2027 nicht mit dem Anpassungsfaktor, sondern wie folgt
  vorzunehmen: Das Gesamtpensionseinkommen (Abs. 2) ist zu erhöhen 1. wenn es nicht mehr als 6 930 €
  monatlich beträgt, um 2,95%; 2. wenn es über 6 930 € monatlich beträgt, um 204,44 €. Auf den so
  ermittelten Erhöhungsbetrag ist § 108h Abs. 1a erster Satz entsprechend anzuwenden.“
* **§ 823 Abs 5 ASVG:** „Abweichend von § 293 Abs. 2 sind die Ausgleichszulagenrichtsätze einschließlich
  der Richtsatzerhöhung für Kinder für das Kalenderjahr 2027 mit dem Faktor 1,033 zu vervielfachen.“
  (Siehe `ASVG.Beitragsgrundlage.werte2027_nach_formel`.)
* **§ 108h Abs 1a erster Satz ASVG:** „Die erstmalige Anpassung hat abweichend von Abs. 1 so zu erfolgen,
  dass Pensionen, deren Stichtag (§ 223 Abs. 2) in dem der Anpassung vorangegangenen Kalenderjahr liegt,
  mit 50% jenes Erhöhungsbetrages zu erhöhen sind, der sich aus der Anwendung des Anpassungsfaktors
  ergeben würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 823 ASVG, einer Vorschrift für das Jahr 2027, wurde keine Rechtsprechung abgefragt.

## Befunde

* **An der Grenze kein Sprung (`an_der_grenze`):** 2,95 % von 6 930 Euro sind 204,435 Euro, kaufmännisch
  gerundet 204,44 Euro; knapp darüber sind es fix 204,44 Euro.
* **Nie mehr als 204,44 Euro (`hoechstens_204_44`, für jedes Gesamtpensionseinkommen).**

## Mutationstest

`tools/mutiere.py` (26. Dezember 2026): drei Mutanten an der Grenze 6 930 Euro und an der Rundung der
2,95 % überleben und sind gleichwertig: Bei 6 930 bis 6 930,01 Euro liefern beide Zweige 204,44 Euro, und
ein Rest von 4 999 Zehntausendstel kommt bei Vielfachen von 295 nicht vor.

**Annahmen:** Beträge in Cent; die Rundung auf Cent ist als kaufmännisch gelesen, der Wortlaut sagt dazu
nichts.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Witwen- und Waisenpensionen: § 823 Abs 1 verweist für die halbe Erhöhung nur auf § 108h Abs 1a erster Satz und weicht vom
  zweiten Satz nicht ausdrücklich ab („Für die erstmalige Anpassung von Hinterbliebenenpensionen, die aus einer bereits
  zuerkannten Leistung abgeleitet sind, ist der Stichtag dieser Leistung maßgebend.“). Ob der Satz 2027 weiter gilt, sagt
  der Text nicht ausdrücklich. `erhoehungMitStichtag` nimmt den maßgeblichen Stichtag als Eingabe.

## Nicht modelliert

* Was zum Gesamtpensionseinkommen zählt (Abs 2), die Aufteilung auf mehrere Pensionen (Abs 3), die
  Hinterbliebenenpensionen ohne Auszahlungsbetrag (Abs 4: Faktor 1,0295), die Beträge nach § 299a (Abs 6)
  und die Sonderpensionen (Abs 7 ff).

* @nicht-modelliert 10008147/p108h/abs1: Regelanpassung mit dem Anpassungsfaktor; für 2027 weicht § 823 Abs 1 ab.
* @nicht-modelliert 10008147/p108h/abs1a/satz2: Maßgeblicher Stichtag bei Hinterbliebenenpensionen; Eingabe, Wortlautfrage oben.
* @nicht-modelliert 10008147/p108h/abs1a/satz3: Stichtag der Teilpension nach § 4a APG; der Stichtag ist Eingabe.
* @nicht-modelliert 10008147/p108h/abs2: Bemessung der anzupassenden Pension; für 2027 weicht § 823 ab, das Gesamtpensionseinkommen ist Eingabe.
* @nicht-modelliert 10008147/p108h/abs2a: Hinterbliebenenpensionen ohne Auszahlungsbetrag; für 2027 gilt § 823 Abs 4.
* @nicht-modelliert 10008147/p108h/abs3: Zuschüsse und Ausgleichszulage treten zur Pension hinzu; nicht gerechnet.
* @nicht-modelliert 10008147/p108h/abs4: Anpassung der Bemessungsgrundlage aus einem früheren Versicherungsfall.
* @nicht-modelliert 10008147/p108h/abs5: Verweis auf § 267 für Abs 4.
* @nicht-modelliert 10008147/p823/abs2: Zusammensetzung des Gesamtpensionseinkommens; es ist Eingabe.
* @nicht-modelliert 10008147/p823/abs3: Aufteilung der Erhöhung auf mehrere Pensionen.
* @nicht-modelliert 10008147/p823/abs4: Faktor 1,0295 für Hinterbliebenenpensionen ohne Auszahlungsbetrag; nicht gerechnet.
* @nicht-modelliert 10008147/p823/abs5: Richtsätze 2027; gerechnet in `ASVG.Beitragsgrundlage.werte2027_nach_formel`.
* @nicht-modelliert 10008147/p823/abs6: Faktor für die Beträge nach § 299a; nicht gerechnet.
* @nicht-modelliert 10008147/p823/abs7: Meldungen zwischen Rechtsträgern und Pensionsversicherung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 823 Abs 1, § 108h Abs 1a ASVG | `an_der_grenze`, `hoechstens_204_44`, `haelfte_bei_stichtag2026`

namespace AustrianLawLean.ASVG.Pensionsanpassung2027

/-- Die Grenze des § 823 Abs 1 ASVG in Cent: 6 930 Euro Gesamtpensionseinkommen im Monat. -/
def grenze : Nat := 693000

/-- Der Fixbetrag des § 823 Abs 1 Z 2 ASVG in Cent: 204,44 Euro. -/
def fixbetrag : Nat := 20444

/-- § 823 Abs 1 Z 1 ASVG: der Prozentsatz bis zur Grenze, in Hundertsteln Prozent (2,95 %). -/
def satzHundertstelProzent : Nat := 295

/-- Erhöhung des Gesamtpensionseinkommens 2027 in Cent (§ 823 Abs 1 Z 1 und 2): bis zur Grenze 2,95 %
    (kaufmännisch auf Cent, Annahme), darüber der Fixbetrag.

    @key 10008147/p823/abs1 -/
def erhoehung (gesamt : Nat) : Nat :=
  if gesamt ≤ grenze then (gesamt * satzHundertstelProzent + 5000) / 10000 else fixbetrag

/-- Erhöhung mit der Aliquotierung des § 108h Abs 1a erster Satz (§ 823 Abs 1 letzter Satz): Liegt der
    Stichtag im Jahr 2026 (`stichtag2026`), ist es die Hälfte des Erhöhungsbetrags (kaufmännisch,
    Annahme).

    @key 10008147/p108h/abs1a/satz1 -/
def erhoehungMitStichtag (stichtag2026 : Bool) (gesamt : Nat) : Nat :=
  if stichtag2026 then (erhoehung gesamt + 1) / 2 else erhoehung gesamt

/-- **Satz (kein Sprung an der Grenze):** Genau 6 930 Euro bekommen 204,44 Euro, ein Cent darüber auch. -/
theorem an_der_grenze : erhoehung grenze = fixbetrag ∧ erhoehung (grenze + 1) = fixbetrag := by
  decide

/-- **Satz (Höchstbetrag, für jedes Einkommen):** Die Erhöhung ist nie größer als 204,44 Euro. -/
theorem hoechstens_204_44 (g : Nat) : erhoehung g ≤ fixbetrag := by
  unfold erhoehung fixbetrag grenze satzHundertstelProzent
  split <;> omega

/-- **Satz (Hälfte bei Stichtag 2026):** 1 500 Euro steigen um 44,25 Euro, mit Stichtag 2026 um die Hälfte
    (22,13 Euro); 10 000 Euro um 204,44 Euro, mit Stichtag 2026 um 102,22 Euro. -/
theorem haelfte_bei_stichtag2026 : erhoehung 150000 = 4425 ∧ erhoehungMitStichtag true 150000 = 2213 ∧
    erhoehungMitStichtag false 1000000 = 20444 ∧ erhoehungMitStichtag true 1000000 = 10222 := by
  decide

end AustrianLawLean.ASVG.Pensionsanpassung2027
