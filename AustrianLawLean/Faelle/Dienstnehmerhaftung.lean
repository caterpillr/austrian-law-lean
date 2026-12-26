import AustrianLawLean.DHG.Haftung
import AustrianLawLean.DHG.Rueckgriff
import AustrianLawLean.DHG.Fristen
import AustrianLawLean.DHG.Arbeitsgericht
import AustrianLawLean.BUAG.Geltung
import AustrianLawLean.BUAG.Urlaubsentgelt
import AustrianLawLean.BUAG.Abfertigung

/-!
# Fall: Ein Baggerfahrer, ein beschädigter Zaun und die Abfertigung aus der Urlaubs- und Abfertigungskasse

**Fiktiver Fall.** Alle Personen, Firmen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.

## Sachverhalt

Emil (65) arbeitet seit 800 Beschäftigungswochen als Baggerfahrer bei der Baufirma von Dagmar, einem Baubetrieb nach dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz. Sein kollektivvertraglicher Stundenlohn beträgt 20,00 Euro bei 39 Wochenstunden.
Am 15. Jänner 2026 beschädigt er bei Erdarbeiten aus Unachtsamkeit (leichte Fahrlässigkeit) einen Bagger der Firma; der Schaden beträgt 12.000 Euro, Dagmar trifft wegen einer fehlenden Absicherung ein Mitverschulden von einem Viertel.
Außerdem beschädigt er dabei den Zaun der Nachbarin Kamila. Dagmar ersetzt Kamila nach einem rechtskräftigen Urteil 3.000 Euro Schaden und 400 Euro Verfahrenskosten. Später fragt sich Emil:

1. Gilt für ihn überhaupt das Bauarbeiter-Urlaubs- und Abfertigungsgesetz?
2. Muss er Dagmar die 12.000 Euro für den Bagger ersetzen?
3. Was kann Dagmar von ihm für den Zaun zurückverlangen?
4. Bis wann muss Dagmar den Bagger-Schaden einklagen? Sie klagt am 15. Juli 2026, ein Prozess am 16. Juli wäre zu spät gewesen.
5. Bei welchem Gericht wird geklagt, wenn Dagmar ihn verklagt, und wenn er die Urlaubs- und Abfertigungskasse auf Abfertigung verklagen müsste?
6. Wie viel Urlaubsentgelt bekommt er in diesem Jahr für sechs Werktage Urlaub aus der Kasse, wenn er 52 Wochen gearbeitet hat?
7. Mit 65 kündigt er selbst, um in Pension zu gehen. Hat er Anspruch auf Abfertigung, und wie hoch ist sie, wenn sein Monatsentgelt 4.556,00 Euro beträgt?

## Was der Fall zeigt

* **Geltung:** Ein privatrechtlicher Vertrag in einem Baubetrieb ohne Ausnahme: das Gesetz gilt (`geltung_buag`).
* **Mäßigung:** Der Schaden von 12.000 Euro wird um das Mitverschulden auf 9.000 Euro gekürzt; davon kann das Gericht bei leichter Fahrlässigkeit mäßigen oder alles erlassen (`bagger_schaden`).
  Eine bestimmte Summe nennt das Gesetz nicht.
* **Rückgriff:** Weil Dagmar auf Grund eines rechtskräftigen Urteils gezahlt hat, kann sie höchstens 3.400 Euro verlangen, davon bei leichter Fahrlässigkeit auch nichts; bei grobem Versehen mindestens einen Cent (`zaun_rueckgriff`).
* **Frist:** Die Klage am 15. Juli 2026 wahrt die sechs Monate ab 15. Jänner 2026, die vom 16. Juli nicht (`bagger_frist`).
* **Gericht:** Ein Streit des Arbeitgebers gegen den Arbeitnehmer ist eine Arbeitsrechtssache nach Z 1 und kann unter anderem am Arbeitsort geführt werden; ein Streit des Arbeitnehmers gegen die Kasse nach Z 5 nur am Sitz der Kasse oder am Wohnsitz des Klägers (`gericht_arbeitgeber`, `gericht_kasse`).
* **Urlaubsentgelt:** Zuschläge von 14.414,40 Euro für 52 Wochen, daraus eine Anwartschaft von 9.359,99 Euro für 30 Werktage, für sechs Werktage 1.872,00 Euro (`urlaub_emil`).
* **Abfertigung:** Mit 65 liegt ein Anlass vor; weil er nach Z 1 selbst kündigt, zählen die Zeiten trotz der Kündigung durch ihn weiter (Abs 5). Nach 800 Wochen sind es sechs Monatsentgelte, also 27.336,00 Euro (`abfertigung_emil`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: §§ 1 bis 7 DHG; §§ 4 und 50 ASGG; §§ 1, 3, 8, 13a, 13b, 13c, 13d BUAG; BUAG-Zuschlagsverordnung §§ 1 und 2.
Die NOR-Nummern stehen in den Dateiköpfen von `DHG.Haftung`, `DHG.Rueckgriff`, `DHG.Fristen`, `DHG.Arbeitsgericht`, `BUAG.Geltung`, `BUAG.Urlaubsentgelt` und `BUAG.Abfertigung`.

## Nicht modelliert

* Ob Emils Versehen ein minderer Grad war, ob der Schaden „bei Erbringung“ der Dienstleistung entstand und wie das Gericht mäßigt (Wertungen, Parameter); der Betrag der Mäßigung, die Umstände nach § 2 Abs 2 DHG.
* Das Mitverschulden bei mehreren Schädigern, die Streitverkündung an Emil im Prozess mit Kamila (§ 4 Abs 4 DHG), die Aufrechnung mit dem Lohn (§ 7 DHG).
* Die Nummern der Gerichtssprengel sind frei gewählt; die Einordnung nach anderen Ziffern des § 50 ASGG und die Gerichtsstandsvereinbarung.
* Der Anspruch auf Urlaub selbst (Ausmaß, Verbrauch, Verfall), die Anrechnung früherer Arbeitsverhältnisse bei der Abfertigung, die Berechnung des Monatsentgelts aus Stundenlohn, Stundenzahl und Sonderzahlungen im Einzelnen (hier ist die Summe von 4.556,00 Euro vorgegeben) und die Auszahlung durch die Kasse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Baggerfahrer, beschädigter Zaun, Abfertigung aus der Kasse (Geltung, Mäßigung, Rückgriff, Frist, Gericht, Urlaubsentgelt, Abfertigung) | `geltung_buag`, `bagger_schaden`, `zaun_rueckgriff`, `bagger_frist`, `gericht_arbeitgeber`, `gericht_kasse`, `urlaub_emil`, `abfertigung_emil`

namespace AustrianLawLean.Faelle.Dienstnehmerhaftung

open AustrianLawLean

/-- Teil 1: Privatrechtlicher Vertrag, Baubetrieb, keine Ausnahme: das Bauarbeiter-Urlaubs- und Abfertigungsgesetz gilt. -/
theorem geltung_buag : BUAG.Geltung.geltung true none .baubetrieb = .gilt := by
  decide

/-- Der Schaden am Bagger: leichte Fahrlässigkeit, 12.000 Euro, Mitverschulden der Dienstgeberin ein Viertel. -/
def bagger : DHG.Haftung.Sachverhalt :=
  { person := .dienstnehmer, organInVollziehung := false, beiDienstleistung := true, grad := .mindererGrad, schadenCent := 1200000, quote := some (1, 4) }

/-- Teil 2: Der Anspruch ist 9.000 Euro; zulässig sind alle Beträge von 0 bis 9.000 Euro, mehr nicht. -/
theorem bagger_schaden :
    DHG.Haftung.pruefe bagger = .erlassOderMaessigung 900000 ∧ DHG.Haftung.zulaessig (DHG.Haftung.pruefe bagger) 0 = some true ∧
    DHG.Haftung.zulaessig (DHG.Haftung.pruefe bagger) 900000 = some true ∧ DHG.Haftung.zulaessig (DHG.Haftung.pruefe bagger) 900001 = some false := by
  decide

/-- Der Rückgriff wegen des Zauns: Dagmar zahlte auf Grund eines rechtskräftigen Urteils 3.000 Euro und 400 Euro Kosten. -/
def zaun : DHG.Rueckgriff.Regress :=
  { geltung := .unmittelbar, grad := .mindererGrad, zahlungsgrund := .rechtskraeftigesUrteil, geleistetCent := 300000, kostenCent := 40000 }

/-- Teil 3: Zwischen 0 und 3.400 Euro; bei grobem Versehen mindestens ein Cent; ohne Urteil oder Einverständnis nichts. -/
theorem zaun_rueckgriff :
    DHG.Rueckgriff.rueckgriff zaun = .zwischen 0 340000 ∧ DHG.Rueckgriff.rueckgriff { zaun with grad := .groberGrad } = .zwischen 1 340000 ∧
    DHG.Rueckgriff.rueckgriff { zaun with zahlungsgrund := .ohneEinverstaendnisOderUrteil } = .keiner .ohneEinverstaendnisOderUrteil := by
  decide

open AustrianLawLean.AVG.Fristen (Datum tagNr) in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- Teil 4: Erhebbar am 15. Jänner 2026, die sechs Monate enden am 15. Juli 2026 (ein Mittwoch): die Klage vom 15. Juli wahrt die Frist, die vom 16. Juli nicht. -/
theorem bagger_frist :
    DHG.Fristen.ausgang argKalender .mindererGrad ⟨2026, 1, 15⟩ none (some (⟨2026, 7, 15⟩ : Datum).toTag) (⟨2026, 12, 9⟩ : Datum).toTag = .bestehtNachParagraph6 ∧
    DHG.Fristen.ausgang argKalender .mindererGrad ⟨2026, 1, 15⟩ none (some (⟨2026, 7, 16⟩ : Datum).toTag) (⟨2026, 12, 9⟩ : Datum).toTag = .erloschen := by
  decide

/-- Die Anknüpfungen (Sprengelnummern frei gewählt): Emil wohnt im Sprengel 1, die Firma sitzt im Sprengel 2 (dort wird auch gezahlt), gearbeitet wird im Sprengel 3, die Kasse sitzt im Sprengel 4; Dagmar als Klägerin wohnt im Sprengel 2. -/
def anknuepfung : DHG.Arbeitsgericht.Anknuepfung :=
  { wohnsitzArbeitnehmer := 1, unternehmenssitz := 2, arbeitsort := 3, zahlungsort := 2, allgemeinerGerichtsstand := 1, sitzKasse := 4, wohnsitzKlaeger := 2 }

/-- Teil 5a: Dagmar klagt Emil im Zusammenhang mit dem Arbeitsverhältnis: Arbeitsrechtssache nach Z 1; zuständig ist unter anderem das Gericht am Arbeitsort (3), nicht ein fremdes (9). -/
theorem gericht_arbeitgeber :
    let s : DHG.Arbeitsgericht.Streit :=
      { klaeger := .arbeitgeber, beklagter := .arbeitnehmer, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false }
    DHG.Arbeitsgericht.einordnung s = .arbeitsrechtssache 1 ∧ DHG.Arbeitsgericht.zustaendig (DHG.Arbeitsgericht.einordnung s) anknuepfung 3 = some true ∧
    DHG.Arbeitsgericht.zustaendig (DHG.Arbeitsgericht.einordnung s) anknuepfung 9 = some false := by
  decide

/-- Teil 5b: Emil klagt die Kasse im Zusammenhang mit dem Gesetz: Arbeitsrechtssache nach Z 5; zuständig nur das Gericht am Sitz der Kasse (4) oder an seinem Wohnsitz (1), nicht am Arbeitsort (3). -/
theorem gericht_kasse :
    let s : DHG.Arbeitsgericht.Streit :=
      { klaeger := .arbeitnehmer, beklagter := .urlaubskasse, imZusammenhang := true, buergerlicheRechtsstreitigkeit := true, zuschlagsverfahrenParagraph25 := false }
    let a : DHG.Arbeitsgericht.Anknuepfung := { anknuepfung with wohnsitzKlaeger := 1 }
    DHG.Arbeitsgericht.einordnung s = .arbeitsrechtssache 5 ∧ DHG.Arbeitsgericht.zustaendig (DHG.Arbeitsgericht.einordnung s) a 4 = some true ∧
    DHG.Arbeitsgericht.zustaendig (DHG.Arbeitsgericht.einordnung s) a 1 = some true ∧ DHG.Arbeitsgericht.zustaendig (DHG.Arbeitsgericht.einordnung s) a 3 = some false := by
  decide

/-- Teil 6: 52 Wochen bei 39 Wochenstunden und 20,00 Euro Stundenlohn: Zuschläge 14.414,40 Euro, Anwartschaft 9.359,99 Euro, Urlaubsentgelt für sechs von 30 Werktagen 1.872,00 Euro. -/
theorem urlaub_emil :
    BUAG.Urlaubsentgelt.zuschlagCent 2000 39 52 0 = 1441440 ∧ BUAG.Urlaubsentgelt.anwartschaftCent 1441440 false = 935999 ∧
    BUAG.Urlaubsentgelt.urlaubsentgeltCent 935999 30 6 = 187200 := by
  decide

/-- Teil 7: Mann mit 65, 800 Beschäftigungswochen, eigene Kündigung zur Pension: Anlass Alter, Wartezeit erfüllt, die Kündigung schadet nicht (Abs 5), sechs Monatsentgelte zu 4.556,00 Euro: 27.336,00 Euro. -/
theorem abfertigung_emil :
    BUAG.Abfertigung.pruefe { BUAG.Abfertigung.lageOhneAnlass with alterJahre := 65 } ⟨800, 800, 0, true, none⟩ ⟨.kuendigungArbeitnehmer, false, false⟩ 800 =
      .anspruch 6 [.alter] ∧
    BUAG.Abfertigung.abfertigungCent 800 455600 = 2733600 := by
  decide

end AustrianLawLean.Faelle.Dienstnehmerhaftung
