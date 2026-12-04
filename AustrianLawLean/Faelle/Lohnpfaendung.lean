import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EO.Unterhaltsexekution
import AustrianLawLean.IO.Schuldenregulierung
import AustrianLawLean.IO.Abschoepfung

/-!
# Fall 19: Lohnpfändung mit zwei Unterhaltspflichten

## Sachverhalt

Jonas ist Angestellter und verdient netto 2 400 Euro im Monat (nach Abzug von Steuer und
Sozialversicherung; das ist die Berechnungsgrundlage nach § 291 EO). Dazu bekommt er im Juni und im
Dezember je eine Sonderzahlung (14. und 13. Monatsbezug) von netto 2 000 Euro. Er zahlt gesetzlichen
Unterhalt für zwei Kinder: Lena (400 Euro im Monat) und Tim (350 Euro im Monat). Für den Konsumkredit
einer Bank (Forderung 60 000 Euro) führt die Bank Exekution auf sein Gehalt. Lena führt Exekution
wegen ihres laufenden Unterhalts (400 Euro) und eines Rückstands von 1 000 Euro. Richtsatz: 2026,
1 308,39 Euro.

Wie viel darf die Bank pfänden, wie viel Lena, und wie ist es bei den Sonderzahlungen? Dann wird Jonas
zahlungsunfähig und beantragt die Schuldenregulierung: Er bietet einen Zahlungsplan über sieben Jahre
an. Die Bank (60 000 von 80 000 Euro der anwesenden Forderungen) stimmt nicht zu. Was folgt? Und wäre
alles anders, wenn er vor zwölf Jahren schon einmal ein Abschöpfungsverfahren hatte?

## Was der Fall zeigt

* **Gewöhnliche Gläubigerin (`jonas_bank`):** Bei 2 400 Euro Berechnungsgrundlage, zwei
  Unterhaltspflichten und Sonderzahlungen bleiben Jonas 2 115 Euro, 285 Euro sind pfändbar.
* **Sonderzahlungen (`jonas_sonderzahlung`):** Jede Sonderzahlung hat nach § 290b EO einen eigenen
  Freibetrag; von 2 000 Euro sind 85 Euro pfändbar, im Juni und im Dezember also 285 + 85 = 370 Euro.
  Der Sechstel-Zuschlag fällt dafür weg (§ 291a Abs 2 Z 1).
* **Unterhaltsgläubigerin (`jonas_lena`):** Bei der Exekution wegen Unterhalt bleiben Jonas nur
  75 % des Freibetrags, ohne Unterhaltsgrund- und -steigerungsbetrag für Lena: 1 426,05 Euro; pfändbar
  sind 973,95 Euro. Der Unterschiedsbetrag zur gewöhnlichen Exekution (688,95 Euro) geht vorweg an die
  laufenden Unterhalte (Lena 400 Euro), der Rest (288,95 Euro) an den Rückstand
  (`jonas_lena_verteilung`). Führen beide Kinder Exekution, sind es 1 173,30 Euro
  (`jonas_beide_kinder`).
* **Schuldenregulierung (`jonas_zahlungsplan`):** Der Zahlungsplan über sieben Jahre ist zulässig. Als
  Mindestquote setzt das Modell die pfändbaren Beträge von drei Jahren an (10 260 Euro, das sind 17,1 %
  der Schulden; eine Anwendung, kein Gesetzeswortlaut). Die Bank hält mehr als die Hälfte der Summe der
  Anwesenden; der Plan ist nicht angenommen, weiter geht es mit dem Abschöpfungsverfahren
  (`jonas_abschoepfung`): Mit Tilgungsplan läuft die Abtretung drei Jahre, danach folgt die
  Restschuldbefreiung; der Treuhänder verteilt 10 770 Euro, nach Kosten von 1 500 Euro bleiben 9 270 Euro
  für die Gläubiger (über 15 % der Schulden).
* **Variante (`jonas_variante_sperre`):** Wurde vor zwölf Jahren ein Abschöpfungsverfahren eingeleitet,
  ist der Zahlungsplan wieder zulässig (Sperre zehn Jahre), das neue Abschöpfungsverfahren aber noch
  nicht (Sperre 20 Jahre, auf Antrag eines Gläubigers).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
EO § 290a (`NOR40234147`), § 290b (`NOR40041590`), § 291 (`NOR40041591`), § 291a (`NOR40233792`),
§ 291b (`NOR40234151`); ASVG § 293 (`NOR40270820`); IO § 194 (`NOR40236981`), § 147 (`NOR40117970`),
§ 199 (`NOR40236984`), § 201 (`NOR40236985`), § 202 (`NOR40236986`), § 203 (`NOR40236987`), § 213
(`NOR40236994`).

## Nicht modelliert

* Die Beträge der Sonderzahlungen sind nach Abzügen angenommen; die Grenzen „ein Monatsbezug“ und
  zwei Sonderzahlungen jährlich (OGH RS0106529) prüft der Aufrufer. Bei der Unterhaltsexekution
  nach § 291b Abs 2 für die Sonderzahlungen wird nicht gerechnet.
* Die Wirkung der Eröffnung des Insolvenzverfahrens auf die Exekution (§ 206 IO) und dass der
  Unterschiedsbetrag für den Unterhaltsrückstand trotzdem pfändbar bleibt (OGH RS0128751), sowie
  Rangordnung und Verteilung unter mehreren gewöhnlichen Gläubigern.
* Die Unterhaltsbemessung (Lenas und Tims Betrag sind angenommen), Herabsetzung nach § 292b EO,
  Insolvenzverfahren selbst (Eröffnung, Verwertung), Masseforderungen (hier null), Treuhänderkosten
  (als Betrag 1 500 Euro angenommen), Obliegenheiten und Restschuldbefreiung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Lohnpfaendung

open EO.Existenzminimum EO.Unterhaltsexekution
open AustrianLawLean.IO

/-- Teil 1: Die Bank als gewöhnliche Gläubigerin. Jonas erhält 13. und 14. Monatsbezug, daher kein
    Sechstel-Zuschlag: allgemeiner Grundbetrag 1 308 Euro, Unterhaltsgrundbetrag zweimal 261 Euro,
    zusammen 1 830 Euro; Mehrbetrag 570 Euro, davon bleiben 30 + 20 = 50 % (285 Euro) unpfändbar. -/
theorem jonas_bank :
    berechnungsgrundlage .monat 240000 0 = 240000 ∧
    grundbetrag richtsatz2026 true 2 = 183000 ∧
    freibetrag .monat richtsatz2026 true 2 240000 = 211500 ∧
    pfaendbar .monat richtsatz2026 true 2 240000 = 28500 := by
  decide

/-- Teil 2: Die Sonderzahlung von 2 000 Euro hat einen eigenen Freibetrag: 85 Euro pfändbar; in den
    Monaten Juni und Dezember zusammen 370 Euro. -/
theorem jonas_sonderzahlung :
    pfaendbarSonderzahlung richtsatz2026 2 200000 = 8500 ∧
    pfaendbarImSonderzahlungsmonat richtsatz2026 2 240000 200000 = 37000 := by
  decide

/-- Teil 3: Lena führt Exekution wegen Unterhalts (eine der zwei Unterhaltsberechtigten):
    Freibetrag 75 % von 1 901,40 Euro = 1 426,05 Euro, pfändbar 973,95 Euro. Mehr als bei der Bank
    (285 Euro). -/
theorem jonas_lena :
    freibetrag291b .monat richtsatz2026 true 2 1 240000 = 142605 ∧
    pfaendbar291b .monat richtsatz2026 true 2 1 240000 = 97395 ∧
    pfaendbar .monat richtsatz2026 true 2 240000 < pfaendbar291b .monat richtsatz2026 true 2 1 240000 := by
  decide

/-- Teil 3b: Der Unterschiedsbetrag (973,95 Euro minus 285 Euro = 688,95 Euro) geht vorweg an Lenas
    laufenden Unterhalt von 400 Euro; der Rest von 288,95 Euro an den Rückstand von 1 000 Euro. Was
    übrig wäre, bekäme niemand mehr aus dem Unterschiedsbetrag. -/
theorem jonas_lena_verteilung :
    unterschiedsbetrag .monat richtsatz2026 true 2 1 240000 = 68895 ∧
    verteile 68895 40000 100000 = { laufend := 40000, uebrige := 28895 } := by
  decide

/-- Teil 3c: Führen beide Kinder Exekution wegen Unterhalt (`k = 2`), bleibt Jonas der Freibetrag ohne
    Unterhaltspflichten (1 308 Euro plus 30 % von 1 092 Euro = 1 635,60 Euro), davon 75 %: 1 226,70 Euro;
    pfändbar 1 173,30 Euro. Die Zahl der Unterhaltsgläubiger verändert den Unterschiedsbetrag. -/
theorem jonas_beide_kinder :
    freibetrag291b .monat richtsatz2026 true 2 2 240000 = 122670 ∧
    pfaendbar291b .monat richtsatz2026 true 2 2 240000 = 117330 ∧
    pfaendbar291b .monat richtsatz2026 true 2 1 240000 ≤ pfaendbar291b .monat richtsatz2026 true 2 2 240000 := by
  decide

/-- Der Zahlungsplan: sieben Jahre Zahlungsfrist, kein Hindernis. -/
def zahlungsplan : Schuldenregulierung.Antrag := { fristJahre := 7 }

/-- Teil 4: Der Zahlungsplan ist zulässig (sieben Jahre, § 194 Abs 1). Mindestquote nach der
    Anwendung drei Jahre pfändbares Einkommen: 36 mal 285 Euro = 10 260 Euro, das sind 17,1 % von
    60 000 Euro (171 Promille). Köpfe und Summen: Die Bank mit 60 000 von 80 000 Euro der anwesenden
    Forderungen lehnt ab (zustimmend: 2 von 4 Gläubigern, 20 000 von 80 000 Euro); nicht angenommen.
    Weg: Abschöpfungsverfahren. -/
theorem jonas_zahlungsplan :
    Schuldenregulierung.zahlungsplanZulaessig zahlungsplan = true ∧
    Schuldenregulierung.mindestquote 28500 = 1026000 ∧
    Schuldenregulierung.mindestquote 28500 * 1000 / 6000000 = 171 ∧
    Schuldenregulierung.angenommen 2 4 2000000 8000000 = false ∧
    Schuldenregulierung.weg zahlungsplan false = .abschoepfungPruefen := by
  decide

/-- Teil 5: Abschöpfungsverfahren mit Tilgungsplan: drei statt fünf Jahre Laufzeit; nach drei Jahren
    Restschuldbefreiung; der Treuhänder erhält 36 mal 285 Euro und sechsmal 85 Euro, zusammen
    10 770 Euro; nach Kosten von 1 500 Euro (ohne Masseforderungen) bleiben 9 270 Euro für die
    Insolvenzgläubiger, mehr als 15 % der Schulden. -/
theorem jonas_abschoepfung :
    Abschoepfung.entscheide {} true true = .eingeleitet ∧
    Abschoepfung.Plan.laufzeitJahre .tilgungsplan = 3 ∧
    Abschoepfung.restschuldbefreiung .tilgungsplan 3 false false = true ∧
    Abschoepfung.restschuldbefreiung .abschoepfungsplan 3 false false = false ∧
    36 * 28500 + 6 * 8500 = 1077000 ∧
    Abschoepfung.verteile 1077000 0 150000
      = { masse := 0, kosten := 150000, glaeubiger := 927000 } ∧
    15 * 6000000 < 100 * 927000 := by
  decide

/-- Variante: Vor zwölf Jahren wurde ein Abschöpfungsverfahren eingeleitet. Der Zahlungsplan ist
    zulässig (mehr als zehn Jahre), ein neues Abschöpfungsverfahren wird aber auf Antrag eines
    Gläubigers abgewiesen (weniger als 20 Jahre). -/
theorem jonas_variante_sperre :
    Schuldenregulierung.zahlungsplanZulaessig { fristJahre := 7, jahreSeitAbschoepfung := some 12 } = true ∧
    Abschoepfung.entscheide { jahreSeitAbschoepfung := some 12 } true true = .abgewiesen ∧
    Abschoepfung.entscheide { jahreSeitAbschoepfung := some 12 } false true = .eingeleitet := by
  decide

end AustrianLawLean.Faelle.Lohnpfaendung
