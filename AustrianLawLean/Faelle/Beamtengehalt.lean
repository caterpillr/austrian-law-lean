import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.PG1965.Ruhegenuss
import AustrianLawLean.PG1965.Hinterbliebene

/-!
# Fall: Vom Gehalt einer Beamtin im Jahr 2026 zur Pension nach Ruhestandsversetzung

**Fiktiver Fall.** Alle Personen, Dienststellen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.

## Sachverhalt

Eine Bundesbeamtin der Verwendungsgruppe A 2 im Allgemeinen Verwaltungsdienst ist am 15. Juli 1965 geboren und am 1. März 1992 in das öffentlich-rechtliche Dienstverhältnis aufgenommen worden. Ihr Besoldungsdienstalter hat am 1. März 1992 begonnen
(keine Vordienstzeiten). Sie ist verheiratet (30 Jahre, der Ehemann ist 58 Jahre alt, bezieht ein eigenes Einkommen mit einer Berechnungsgrundlage von 1 800 Euro monatlich); ein Kind von 20 Jahren ist in Ausbildung. Sie fragt sich im Dezember 2026:

1. Gilt für sie das Pensionsgesetz 1965 oder das Pensionskonto?
2. In welcher Gehaltsstufe ist sie am 9. Dezember 2026, wie hoch sind Gehalt und Sonderzahlung für das vierte Quartal, wann rückt sie das nächste Mal vor und wann bekommt sie eine Dienstalterszulage?
3. Sie wird wegen Dienstunfähigkeit (kein Dienstunfall) mit Wirksamkeit vom 1. Jänner 2027 in den Ruhestand versetzt. Um wie viel wird das Prozentausmaß gekürzt, wie lang ist ihre Dienstzeit, wie hoch ist der Ruhegenuss bei einer Ruhegenussberechnungsgrundlage von 4 750,00 Euro,
   und wie viel Pensionssicherungsbeitrag zahlt sie nach der Fassung bis 2026 und nach der Fassung ab 2027?
4. Was bekäme sie, wenn sie bis zum Ablauf des Monats ihres 65. Lebensjahres im Dienst bliebe (mit derselben Berechnungsgrundlage, nur zum Vergleich)?
5. Was bekämen im Fall ihres Todes ihr Ehemann und das Kind?

## Was der Fall zeigt

* **Pensionssystem:** Aufnahme 1992 und Geburt 1965 liegen vor dem 1. Jänner 2005 und dem 1. Jänner 1976: Das Pensionsgesetz 1965 gilt (§ 1 Abs 14 PG, `pensionssystem`).
* **Gehalt:** Beginn des Besoldungsdienstalters am 1. März 1992: 17 Vorrückungen bis 1. März 2026, also Gehaltsstufe 18 mit 5 246,20 Euro; die letzte Stufe 19 ist am 1. März 2028 erreicht, die kleine Dienstalterszulage (352,50 Euro) ab 1. März 2030, die große
  (468,10 Euro) ab 1. März 2032 (`gehalt_stufe_18`, `vorrueckung_und_zulage`). Die Sonderzahlung für das vierte Quartal beträgt 50 % des Monatsbezugs: 2 623,10 Euro (`sonderzahlung_q4`). Ein Gehaltsabschluss für 2027 ist im RIS nicht kundgemacht; die Zahlen gelten deshalb auch für Jänner 2027 (`gehalt_jaenner_2027`).
* **Ruhegenuss bei Versetzung am 1. Jänner 2027 (Grundregel, siehe „Nicht modelliert“: für diese Beamtin gilt § 90 PG):** Das 65. Lebensjahr vollendet sie mit Ablauf des 14. Juli 2030; zwischen dem 1. Jänner 2027 und dem Ablauf des Juli 2030 liegen 43 Monate, die Kürzung beträgt 43 mal 0,28 Prozentpunkte, das Prozentausmaß der Bemessungsgrundlage also 67,96 % statt 80 %. Die Dienstzeit
  von 1. März 1992 bis 31. Dezember 2026 sind 418 Monate, 34 Jahre und 10 Monate; das Ausmaß beträgt 34 mal 2,2222 plus 10 mal 0,1852 Prozent, gerundet 77,41 %. Mit einer Berechnungsgrundlage von 4 750,00 Euro ergibt das 2 498,87 Euro monatlich, etwa 48 % des Monatsbezugs
  (`ruhegenuss_ruhestand_2027`). Der Beitrag nach § 13a Abs 2 und 2a PG beträgt 3,3 %, also 82,46 Euro; weil der Ruhegenuss weit unter der Höchstbeitragsgrundlage (2026: 6 930 Euro im Monat) liegt, ändert die Neufassung des § 13a Abs 2c ab 2027 nichts (`sicherungsbeitrag_gleich`).
* **Vergleich ohne Kürzung:** Bei Ruhestand ab 1. August 2030 gibt es keine Kürzung (Prozentausmaß 80 %), die Dienstzeit beträgt 38 Jahre und 5 Monate (85,37 %); bei gleicher Berechnungsgrundlage 3 244,06 Euro (`ruhegenuss_ohne_kuerzung`). Die höhere Berechnungsgrundlage bei längerem Dienst ist nicht berücksichtigt.
* **Hinterbliebene:** Der Anteil der Berechnungsgrundlage des Ehemannes (1 800 Euro) an der der Beamtin (4 750 Euro) ist 37,89 %; der Satz ist 70 − 0,3 · 37,89 = 58,63 % des Ruhegenusses, also 1 465,09 Euro. Das Kind (Halbwaise, 20 Jahre, in Ausbildung) erhält 24 %, also 599,73 Euro
  (`hinterbliebene`). Beide beziehen sie vom Ruhegenuss, auf den die Beamtin am Todestag Anspruch hatte; der Anspruch fällt mit dem Ersten des Folgemonats an.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GehG 1956 § 3, § 6, § 7, § 8, § 28, § 29 (die Dokumentnummern stehen im Kopf von `GehG.Bezuege` und `GehG.Gehaltsschema`); PG 1965 § 1 (`NOR40229519`), § 4 (`NOR40265370`), § 5 (`NOR40215185`), § 7 (`NOR40043307`),
§ 13a (`NOR40163046`, ab 1. 1. 2027 `NOR40279740`), § 14 (`NOR40134141`), § 15 (`NOR40229522`), § 17 (`NOR40265371`) und § 18 (`NOR40229525`) in `PG1965.Ruhegenuss` und `PG1965.Hinterbliebene`.

## Nicht modelliert

* **Das Übergangsrecht des PG** (§§ 90, 90a, 91, 92 bis 94): **Das Modell rechnet die Grundregel; der tatsächliche Ruhegenuss dieser Beamtin weicht davon ab.** Sie wurde vor dem 1. Mai 1995 aufgenommen und hatte am 31. Dezember 2003 mehr als zehn Jahre Gesamtdienstzeit (11 Jahre 10 Monate):
  Auf sie trifft **§ 90 Abs 1 PG** zu („Abweichend von § 7“: für die Zeiten vor 2004 gelten 2 % je Dienstjahr, für die Zeiten danach 1,429 % je Dienstjahr, die ersten zehn Jahre zählen mit 50 %), also nicht die 2,2222 % des § 7. Die Zahlen oben zeigen, wie die Grundregel rechnet, nicht ihren Ruhegenuss.
  Ebenso gilt für ihre Berechnungsgrundlage § 91 Abs 3 (bei einem Ruhegenuss, der 2027 erstmals gebührt, 457 statt 480 Beitragsmonate, `PG1965.Ruhegenuss.beitragsmonateGrenze`), und der Beitrag nach § 13a Abs 2 kann nach § 91 Abs 5 und 6 niedriger sein oder entfallen (die 3,3 % unten sind die Grundregel des § 13a).
  Auch das Besoldungsdienstalter einer 1992 Eingetretenen ergibt sich nicht aus zweijährigen Schritten ab Aufnahme, sondern aus der Überleitung nach § 169c GehG (nicht modelliert): Die Stufe 18 oben ist die Rechnung des Modells.
  Nicht berücksichtigt sind ferner Ruhegenussvordienstzeiten, die Aufwertung der Beitragsgrundlagen (die Berechnungsgrundlage ist hier ein erfundener Betrag), Zulagen, der Kinderzuschuss und das Ruhen von Leistungen.
* Ob die Voraussetzungen für die Versetzung in den Ruhestand wegen Dienstunfähigkeit vorliegen (`BDG.Ruhestand` regelt sie; hier vorausgesetzt) und das Verfahren.
* Der Praxisfall: Es gibt dazu keinen Fall mit gefestigter Rechtsprechung mit Zahlen; die Zahlen sind erfunden.
* Lohn- und Einkommensteuer (EStG) und die Sozialversicherung des Ehemannes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Beamtengehalt

open Grundlagen
open GehG.Bezuege
open GehG.Gehaltsschema
open PG1965.Ruhegenuss
open PG1965.Hinterbliebene

/-- Geburtstag der Beamtin. -/
def geburt : Datum := ⟨1965, 7, 15⟩

/-- Beginn des Besoldungsdienstalters und der Aufnahme. -/
def beginn : Datum := ⟨1992, 3, 1⟩

/-- Die Beamtin fällt unter das Pensionsgesetz 1965. -/
theorem pensionssystem : altersvorsorge beginn geburt = .pg1965 := by decide

/-- Gehaltsstufe 18 am 9. Dezember 2026, 5 246,20 Euro, ohne Dienstalterszulage. -/
theorem gehalt_stufe_18 :
    stufeAm beginn ⟨2026, 12, 9⟩ (hoechsteStufe .a2) = 18 ∧ gehalt .a2 18 = some 524620 ∧ dienstalterszulage .a2 beginn ⟨2026, 12, 9⟩ = 0 ∧
    monatsbezug .a2 beginn ⟨2026, 12, 9⟩ = some 524620 := by
  decide

/-- Vorrückung auf Stufe 19 am 1. März 2028; kleine Dienstalterszulage ab 1. März 2030, große ab 1. März 2032. -/
theorem vorrueckung_und_zulage :
    vorrueckungstermin beginn 18 = ⟨2028, 3, 1⟩ ∧ stufeAm beginn ⟨2028, 3, 1⟩ (hoechsteStufe .a2) = 19 ∧
    dienstalterszulage .a2 beginn ⟨2030, 2, 28⟩ = 0 ∧ dienstalterszulage .a2 beginn ⟨2030, 3, 1⟩ = 35250 ∧ dienstalterszulage .a2 beginn ⟨2032, 3, 1⟩ = 46810 := by
  decide

/-- Sonderzahlung für das vierte Quartal (92 Tage): 2 623,10 Euro. -/
theorem sonderzahlung_q4 : sonderzahlung 524620 92 92 = 262310 := by decide

/-- Im Jänner 2027 gilt (mangels kundgemachten Gehaltsabschlusses) dasselbe Gehalt. -/
theorem gehalt_jaenner_2027 : monatsbezug .a2 beginn ⟨2027, 1, 1⟩ = some 524620 := by decide

/-- Ruhestandsversetzung wegen Dienstunfähigkeit mit Wirksamkeit am 1. Jänner 2027: 43 Kürzungsmonate, Prozentausmaß 67,96 %, Dienstzeit 34 Jahre 10 Monate (418 Monate), Ausmaß 77,41 %, Ruhegenuss 2 498,87 Euro bei einer
    Berechnungsgrundlage von 4 750,00 Euro. -/
theorem ruhegenuss_ruhestand_2027 :
    kuerzungsmonate geburt ⟨2027, 1, 1⟩ = 43 ∧ bemessungsprozent 28 43 0 = 6796 ∧ jahreMonate 418 = (34, 10) ∧ ausmass 34 10 = 7741 ∧
    ruhegenuss 475000 6796 34 10 = 249887 := by
  decide

/-- Der Pensionssicherungsbeitrag beträgt 3,3 % (82,46 Euro) in beiden Fassungen von § 13a Abs 2c, auch für die Sonderzahlung: Die Leistung liegt unter der Schwelle der Staffel. -/
theorem sicherungsbeitrag_gleich :
    sicherungsbeitrag .bis2026 693000 249887 false ⟨2027, 1, 1⟩ = 8246 ∧ sicherungsbeitrag .ab2027 693000 249887 false ⟨2027, 1, 1⟩ = 8246 ∧
    sicherungsbeitrag .ab2027 693000 249887 true ⟨2027, 1, 1⟩ = 8246 := by
  decide

/-- Vergleich: Ruhestand ab 1. August 2030 (Wirksamkeit nach dem Monat der Vollendung des 65. Lebensjahres): weder Kürzung noch Erhöhung (§ 5 Abs 3 zählt erst ab dem auf die Vollendung folgenden Monatsersten, das ist der 1. August 2030 selbst); Dienstzeit 38 Jahre 5 Monate (461 Monate), Ausmaß 85,37 %,
    Ruhegenuss bei gleicher Berechnungsgrundlage 3 244,06 Euro. -/
theorem ruhegenuss_ohne_kuerzung :
    kuerzungsmonate geburt ⟨2030, 8, 1⟩ = 0 ∧ erhoehungsmonate geburt ⟨2030, 8, 1⟩ = 0 ∧ bemessungsprozent 28 0 0 = 8000 ∧ jahreMonate 461 = (38, 5) ∧
    ausmass 38 5 = 8537 ∧ ruhegenuss 475000 8000 38 5 = 324406 := by
  decide

/-- Hinterbliebene: Der Ehemann hat Anspruch (30 Jahre Ehe, 58 Jahre alt, drei Jahre jünger als die Beamtin; die Ehe wurde nicht im Ruhestand geschlossen); Satz 58,63 %, Witwergenuss 1 465,09 Euro; das Kind (20 Jahre, Ausbildung) bekommt als Halbwaise 24 %, 599,73 Euro. Der Versorgungsgenuss fällt bei Tod am 9. 12. 2027 am 1. 1. 2028 an. -/
theorem hinterbliebene :
    witwenAnspruch { ruhegenussAnspruch := true, alterBeiTod := 58, dienstunfallTod := false, eheDauerJahre := 30, kindAusEhe := false, kindImHaushalt := false,
                     eheImRuhestand := false, altersunterschied := 3, wiederImDienststand := false } = true ∧
    witwensatz 180000 475000 = 5863 ∧ witwengenuss 249887 180000 475000 = 146509 ∧
    waisenAnspruch true 20 true false false = true ∧ waisengenuss 249887 false = 59973 ∧
    versorgungBeginn ⟨2027, 12, 9⟩ = ⟨2028, 1, 1⟩ := by
  decide

end AustrianLawLean.Faelle.Beamtengehalt
