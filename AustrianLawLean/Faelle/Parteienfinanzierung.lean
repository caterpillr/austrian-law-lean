import AustrianLawLean.PartG.Spenden
import AustrianLawLean.PartG.Meldung
import AustrianLawLean.PartG.Wahlwerbung
import AustrianLawLean.PartG.Sanktionen

/-!
# Fall: Eine Bürgerliste im Jahr 2026: Spenden, Wahlkampf, Bericht und Strafen

**Fiktiver Fall.** Die Partei, die Spender und alle Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Alle Beträge sind die des Jahres 2026 aus der Verlautbarung von Statistik Austria
zum Parteiengesetz (`PartG.Valorisierung.betraege2026`), nicht die ursprünglichen Beträge im Gesetzestext.

## Sachverhalt

Die „Bürgerliste Altenberg“ ist im Landtag vertreten und tritt im Jahr 2026 zu einer Nationalratswahl an. Sie ist eine politische Partei und rechenschaftspflichtig. Sie fragt sich:

1. Ein Bauunternehmen spendet ihr im Jahr 2026 zuerst 8 000 Euro, am 30. Oktober 2026 weitere 3 000 Euro. Darf sie beides behalten?
2. Ein Sympathisant will ihr 700 Euro bar zustecken, ein anderer 200 Euro, ohne seinen Namen zu nennen. Und ein dritter anonym 150 Euro?
3. Bis wann muss sie die Spenden des Jahres 2026 dem Rechnungshof melden, bis wann den Rechenschaftsbericht für 2026, und wann ist er öffentlich?
4. Im Wahlkampf gibt die Partei 9 100 000 Euro aus, die nahestehenden Organisationen 200 000 Euro, und drei Wahlwerber geben für ihre eigene Werbung 25 000, 15 000 und 40 000 Euro aus.
   Hält sie die Höchstsumme ein? Was droht, wenn nicht?
5. Den Rechenschaftsbericht reicht sie erst am 15. Oktober 2027 ein, ohne dass der Rechnungshof eine Nachfrist gewährt hat. Was folgt daraus? Und was bedeutet es für ihre Parteienförderung von
   400 000 Euro jährlich, wenn sie ihn auch nach einer Geldbuße noch 30 Tage nicht abgibt?

## Was der Fall zeigt

* **Jahressumme je Spender:** 8 000 plus 3 000 Euro ergeben 11 000 Euro, über der Höchstsumme von 9 900 Euro je Spender und Jahr; die zweite Spende überschreitet sie, der Betrag über 9 900 Euro (1 100 Euro) ist unzulässig. Rechnerisches Ende der Rückerstattungsfrist ist Sonntag, der 28. Februar 2027; ob sie bis Montag, den 1. März, läuft, ist offen. Sonst an den Rechnungshof
  (`spende_ueber_spendergrenze`, `rueckerstattung_frist`). Nach dem Modell darf die Partei also die ersten 8 000 Euro und 1 900 Euro der zweiten behalten (Lesart: Abs 7 spricht von „unzulässigen Spenden“; siehe „Nicht modelliert“).
* **Bar und anonym:** Die Barspende von 700 Euro liegt über der Schwelle von 580 Euro und darf nicht angenommen werden (Z 7); die anonyme Spende von 200 Euro liegt über 180 Euro und ebenso nicht (Z 8), die von 150 Euro darf angenommen werden
  (`bar_und_anonym`).
* **Fristen:** Die Spenden des Jahres 2026 sind bis 28. Jänner 2027 zu melden, der Rechenschaftsbericht bis 30. September 2027 (mit Nachfrist bis 30. Dezember 2027), die Veröffentlichung geschieht am 1. Jänner 2028 (`fristen`).
* **Wahlwerbung:** Angerechnet werden 9 100 000 plus 200 000 Euro und von den Wahlwerbern je der Mehrbetrag über 19 795 Euro: 5 205 und 0 und 20 205 Euro, zusammen 9 325 410 Euro; das sind 90 730 Euro über der Höchstsumme von 9 234 680 Euro
  (`wahlwerbung_ueberschritten`). Die Überschreitung liegt unter 10 vH der Höchstsumme; die Geldbuße beträgt bis zu 25 vH, höchstens 22 682,50 Euro (`geldbusse_wahlwerbung`).
* **Verspäteter Bericht:** Der 15. Oktober 2027 liegt nach dem 30. September 2027, es gab keine Nachfrist: verspätet, Geldbuße bis 50 000 Euro (`bericht_verspaetet`). Gibt sie den Bericht auch nach der Geldbuße 30 Tage nicht ab, kürzt sich die Auszahlung der
  Parteienförderung um 30 Tage mal den 365. Teil von 400 000 Euro, das sind 32 876,71 Euro (auf ganze Cent abgerundet, `kuerzung_30_tage`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteiengesetz 2012: § 4 Abs 1 und 2, § 5 Abs 7, § 6 Abs 1a, 5, 6 und 7, § 10 Abs 3, § 12 Abs 4 und 5; die NOR-Nummern stehen in den Dateiköpfen von `PartG.Spenden`, `PartG.Meldung`, `PartG.Wahlwerbung`
und `PartG.Sanktionen`.

## Nicht modelliert

* Ob die Spenden Spenden sind (Mitgliedsbeitrag, Sponsoring, Inserat), die Zurechnung zu nahestehenden Organisationen und Komitees, die Höhe der Geldbuße im Einzelfall (der Rahmen ist die Höchstgrenze), die Prüfung durch Wirtschaftsprüfer und Rechnungshof, das
  Verfahren vor dem Unabhängigen Parteien-Transparenz-Senat, Verjährung.
* Ob die ganze zweite Spende oder nur der Mehrbetrag zurückzuerstatten ist: § 6 Abs 7 sagt „unzulässige Spenden“, der Verfall nach § 12a Abs 2 nennt „die den erlaubten Betrag übersteigende Summe“; das Modell rechnet den Überschuss über die Grenze.
* Die Verlängerung der Fristen durch den Rechnungshof im Einzelfall und, bei Melde- und Berichtsfristen, die Berechnung ohne Verschiebung auf einen Werktag (siehe `PartG.Meldung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Bürgerliste Altenberg 2026 (Spende über der Spendergrenze, Bar- und anonyme Spende, Wahlwerbung überschritten, verspäteter Bericht, Kürzung der Förderung; PartG §§ 4, 5, 6, 10, 12) | `spende_ueber_spendergrenze`, `rueckerstattung_frist`, `bar_und_anonym`, `wahlwerbung_ueberschritten`, `geldbusse_wahlwerbung`, `bericht_verspaetet`, `kuerzung_30_tage`

namespace AustrianLawLean.Faelle.Parteienfinanzierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.PartG
open AustrianLawLean.PartG.Valorisierung

/-- Teil 1: Die zweite Spende bringt die Jahressumme des Bauunternehmens (11 000 Euro) über die Grenze von 9 900 Euro je Spender; die erste (Summe 8 000 Euro) nicht. Rechtsfolge: Rückerstattung, sonst Weiterleitung. -/
theorem spende_ueber_spendergrenze :
    (Spenden.pruefe betraege2026 {} false { betrag := 800000 } 800000 10000000).ueberSpendergrenze = false ∧
    (Spenden.pruefe betraege2026 {} false { betrag := 300000 } 1100000 10000000).ueberSpendergrenze = true ∧
    Spenden.abwicklung (Spenden.pruefe betraege2026 {} false { betrag := 300000 } 1100000 10000000) = .rueckerstattenSonstRechnungshof ∧
    1100000 - betraege2026.spenderJahr = 110000 := by
  decide

/-- Die am 30. Oktober 2026 erhaltene Spende: rechnerisches Ende der Rückerstattungsfrist ist Sonntag, der 28. Februar 2027 (Monatsfrist, Lesart). Am 28. Februar ist die Rückerstattung
    rechtzeitig, am 1. März `offen` (ob das Fristende auf den Werktag rückt), am 2. März verspätet. -/
theorem rueckerstattung_frist : Spenden.rueckerstattungBis ⟨2026, 10, 30⟩ = ⟨2027, 2, 28⟩ ∧
    Spenden.spendenRueckgabeRechtzeitig ⟨2026, 10, 30⟩ ⟨2027, 2, 28⟩ = .ja ∧
    Spenden.spendenRueckgabeRechtzeitig ⟨2026, 10, 30⟩ ⟨2027, 3, 1⟩ = .offen ∧
    Spenden.spendenRueckgabeRechtzeitig ⟨2026, 10, 30⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-- Teil 2: Barspende 700 Euro verboten (Z 7), anonyme Spende 200 Euro verboten (Z 8), anonyme Spende 150 Euro erlaubt. -/
theorem bar_und_anonym :
    Spenden.verbotsgruende betraege2026 { betrag := 70000, bar := true } = [.z7Bar] ∧
    Spenden.verbotsgruende betraege2026 { betrag := 20000, anonym := true } = [.z8Anonym] ∧
    Spenden.verbotsgruende betraege2026 { betrag := 15000, anonym := true } = [] := by
  decide

/-- Teil 3: die Fristen für das Berichtsjahr 2026. -/
theorem fristen :
    Meldung.spendenmeldungFrist 2026 = ⟨2027, 1, 28⟩ ∧ Meldung.rechenschaftsberichtFrist 2026 = ⟨2027, 9, 30⟩ ∧
    Meldung.rechenschaftsberichtFristMitNachfrist 2026 3 = ⟨2027, 12, 30⟩ ∧ Meldung.veroeffentlichung 2026 = ⟨2028, 1, 1⟩ := by
  decide +kernel

/-- Die Aufwendungen der Partei im Wahlkampf. -/
def aufwendungen : Wahlwerbung.Aufwendungen :=
  { partei := 910000000, nahestehende := 20000000, komitees := 0, wahlwerber := [2500000, 1500000, 4000000] }

/-- Teil 4: Angerechnet werden 9 325 410 Euro; die Höchstsumme 9 234 680 Euro ist überschritten, um 90 730 Euro. -/
theorem wahlwerbung_ueberschritten :
    Wahlwerbung.angerechnet betraege2026 aufwendungen = 932541000 ∧
    Wahlwerbung.eingehalten betraege2026 aufwendungen = false ∧
    Wahlwerbung.ueberschreitung betraege2026 aufwendungen = 9073000 := by
  decide

/-- Die Überschreitung (90 730 Euro) liegt unter 10 vH der Höchstsumme (923 468 Euro); die Höchstgrenze der Geldbuße ist 25 vH davon: 22 682,50 Euro. -/
theorem geldbusse_wahlwerbung :
    9073000 ≤ betraege2026.wahlwerbungHoechst * 10 / 100 ∧
    Sanktionen.geldbusseWahlwerbung betraege2026.wahlwerbungHoechst (Wahlwerbung.ueberschreitung betraege2026 aufwendungen) = .rahmen 0 2268250 := by
  decide

/-- Teil 5: Der Bericht vom 15. Oktober 2027 ist ohne Nachfrist verspätet; die Geldbuße beträgt bis 50 000 Euro. -/
theorem bericht_verspaetet :
    Meldung.rechenschaftsberichtTermin 2026 0 ⟨2027, 10, 15⟩ = .verspaetet ∧ Sanktionen.geldbusseVerspaetung = .rahmen 0 5000000 := by
  decide

/-- Die Kürzung der Parteienförderung von 400 000 Euro (40 000 000 Cent) um 30 Tage: 32 876,71 Euro. -/
theorem kuerzung_30_tage : Sanktionen.kuerzungFoerderung 40000000 30 = 3287671 := by
  decide

end AustrianLawLean.Faelle.Parteienfinanzierung
