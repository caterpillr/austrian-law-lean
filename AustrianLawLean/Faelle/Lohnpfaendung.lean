import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EO.Unterhaltsexekution
import AustrianLawLean.IO.Schuldenregulierung
import AustrianLawLean.IO.AbschoepfungTreuhaender
import AustrianLawLean.IO.Restschuldbefreiung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Fall 4.2: Lohnpfändung mit zwei Unterhaltspflichten

## Sachverhalt

Jonas ist Angestellter und verdient netto 2 400 Euro im Monat (nach Abzug von Steuer und
Sozialversicherung; das ist die Berechnungsgrundlage nach § 291 EO). Dazu bekommt er im Juni und im
Dezember je eine Sonderzahlung (14. und 13. Monatsbezug) von netto 2 000 Euro. Er zahlt gesetzlichen
Unterhalt für zwei Kinder: Lena (400 Euro im Monat) und Tim (350 Euro im Monat). Für den Konsumkredit
einer Bank (Forderung 60 000 Euro) führt die Bank Exekution auf sein Gehalt. Lena führt Exekution
wegen ihres laufenden Unterhalts (400 Euro) und eines Rückstands von 1 000 Euro. Richtsatz: 2026,
1 308,39 Euro. Jonas betreibt kein Unternehmen, er ist Verbraucher.

Wie viel darf die Bank pfänden, wie viel Lena, und wie ist es bei den Sonderzahlungen? Dann wird Jonas
zahlungsunfähig und beantragt am 4. Dezember 2026 (Rechtsstand dieses Falls; die Exekutionsanträge sind
nach dem 30. Juni 2021 bei Gericht eingelangt, § 502 Abs 1 Satz 2 EO) die Schuldenregulierung: Er
bietet einen Zahlungsplan über sieben Jahre an. Die Gesamtschulden betragen 80 000 Euro (Bank 60 000
Euro, übrige Gläubiger 20 000 Euro); alle vier Gläubiger sind bei der Tagsatzung anwesend. Die Bank und
eine zweite Gläubigerin mit 5 000 Euro stimmen nicht zu. Was folgt, und welche Dauer steht ihm als Verbraucher offen? Wäre alles anders, wenn er vor
zwölf Jahren schon einmal ein Abschöpfungsverfahren hatte?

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
  Mindestquote setzt das Modell die pfändbaren Beträge von drei Jahren an, einschließlich der sechs
  Sonderzahlungen: 36 mal 285 Euro plus 6 mal 85 Euro = 10 770 Euro, das sind 13,4 % der Gesamtschulden
  von 80 000 Euro (eine Anwendung, kein Gesetzeswortlaut). Dagegen stimmen zwei von vier Gläubigern mit
  65 000 von 80 000 Euro; beide Mehrheiten fehlen, der Plan ist nicht angenommen, weiter geht es mit dem
  Abschöpfungsverfahren.
* **Was Jonas als Verbraucher heute offensteht (`jonas_abschoepfung`):** Der Tilgungsplan mit drei Jahren
  ist für Verbraucher mit Ablauf des 16. Juli 2026 außer Kraft getreten und bleibt nur für Anträge, die
  vor dem 17. Juli 2026 eingelangt sind (§ 283 Abs 9 IO). Am 4. Dezember 2026 hat Jonas nur den
  Abschöpfungsplan: Die Abtretung läuft fünf Jahre, der Treuhänder bekommt 60 mal 285 Euro plus 10 mal
  85 Euro = 17 950 Euro; nach Kosten von 1 500 Euro bleiben 16 450 Euro für die Gläubiger (mehr als 20 %,
  nämlich 20,6 % der 80 000 Euro). Nach fünf Jahren folgt die Restschuldbefreiung.
* **Zum Vergleich (`jonas_altfall_tilgungsplan`):** Hätte er den Antrag vor dem 17. Juli 2026 gestellt
  oder wäre er Unternehmer, stünde ihm der Tilgungsplan offen: drei Jahre, 10 770 Euro, nach Kosten
  9 270 Euro (11,6 % der Gesamtschulden).
* **Variante (`jonas_variante_sperre`):** Wurde vor zwölf Jahren ein Abschöpfungsverfahren eingeleitet,
  ist der Zahlungsplan wieder zulässig (Sperre zehn Jahre), das neue Abschöpfungsverfahren aber noch
  nicht (Sperre 20 Jahre, auf Antrag eines Gläubigers), wenn das alte mit einer Restschuldbefreiung endete.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
EO § 290a (`NOR40234147`), § 290b (`NOR40041590`), § 291 (`NOR40041591`), § 291a (`NOR40233792`),
§ 291b (`NOR40234151`); ASVG § 293 (`NOR40270820`); IO § 194 (`NOR40236981`), § 147 (`NOR40117970`),
§ 199 (`NOR40236984`), § 201 (`NOR40236985`), § 202 (`NOR40236986`), § 203 (`NOR40236987`), § 213
(`NOR40236994`), § 283 Abs 9 (`NOR40237003`).

## Nicht modelliert

* Ob Jonas „Verbraucher“ im Sinn des § 283 Abs 9 IO ist, ist als Parameter (`true`) angenommen. Die
  Treuhänderkosten von 1 500 Euro sind für drei und fünf Jahre gleich angesetzt.
* Die Beträge der Sonderzahlungen sind nach Abzügen angenommen; die Grenzen „ein Monatsbezug“ und
  zwei Sonderzahlungen jährlich (OGH RS0106529) prüft der Aufrufer. Bei der Unterhaltsexekution
  nach § 291b Abs 2 für die Sonderzahlungen wird nicht gerechnet.
* Die Wirkung der Eröffnung des Insolvenzverfahrens auf die Exekution (§ 10 IO; im Abschöpfungsverfahren
  § 206 Abs 1 IO) und dass der Unterschiedsbetrag für den Unterhaltsrückstand trotzdem pfändbar bleibt (OGH RS0128751), sowie
  Rangordnung und Verteilung unter mehreren gewöhnlichen Gläubigern.
* Die Unterhaltsbemessung (Lenas und Tims Betrag sind angenommen), Herabsetzung nach § 292b EO,
  Insolvenzverfahren selbst (Eröffnung, Verwertung), Masseforderungen (hier null), Treuhänderkosten
  (als Betrag 1 500 Euro angenommen), Obliegenheiten und Restschuldbefreiung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.2: EO §§ 290b, 291a, 291b, IO §§ 194, 199 ff, 283 Abs 9 | `jonas_bank`, `jonas_sonderzahlung`, `jonas_lena`, `jonas_zahlungsplan`, `jonas_abschoepfung`, `jonas_altfall_tilgungsplan`

namespace AustrianLawLean.Faelle.Lohnpfaendung

open EO.Existenzminimum EO.Unterhaltsexekution
open AustrianLawLean.IO
open AustrianLawLean.IO.Abschoepfung (Plan)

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

/-- Der Zahlungsplan: Jonas bietet 10 770 Euro an, die letzte Rate am 1. März 2034. Abgestimmt wird am
    1. März 2027. `abschoepfung`: Tag, an dem früher ein Abschöpfungsverfahren eingeleitet wurde, das mit einer Restschuldbefreiung endete. -/
def zahlungsplan (abschoepfung : Option Grundlagen.Datum) : Schuldenregulierung.Antrag where
  fluechtig := false
  verzeichnisFehlt := false
  verbotenerInhalt := .nein
  quoteGenuegt := (⟨1077000, Schuldenregulierung.mindestbetrag ⟨2026, 12, 4⟩ 28500 17000, .nein⟩ : Schuldenregulierung.Angebot).genuegt
  fristEingehalten := Schuldenregulierung.inSiebenJahren ⟨2027, 3, 1⟩ ⟨2034, 3, 1⟩
  abschoepfungZuNahe := Schuldenregulierung.inZehnJahren (abschoepfung.map fun d => (d, .restschuldbefreiung)) ⟨2026, 12, 4⟩ ⟨2027, 3, 1⟩

/-- Die Abstimmung: Die Bank mit 60 000 Euro und eine zweite Gläubigerin mit 5 000 Euro sind dagegen, zwei
    Gläubiger mit zusammen 15 000 Euro dafür. -/
def abstimmung : Sanierung.Abstimmung :=
  Sanierung.abstimmung [⟨6000000, true, false, false⟩, ⟨500000, true, false, false⟩, ⟨1000000, true, true, false⟩, ⟨500000, true, true, false⟩]

/-- Jonas' Antrag auf Durchführung des Abschöpfungsverfahrens: 4. Dezember 2026. -/
def antragsdatum : Grundlagen.Datum := { jahr := 2026, monat := 12, tag := 4 }

/-- Gesamtschulden: Bank 60 000 Euro plus übrige Gläubiger 20 000 Euro, in Cent. -/
def gesamtschulden : Nat := 8000000

/-- Teil 4: Der Zahlungsplan ist zulässig (sieben Jahre, § 194 Abs 1). Drei Jahre pfändbares Einkommen
    sind 36 mal 285 Euro plus dreimal 170 Euro aus den Sonderzahlungen = 10 770 Euro, das sind
    134 Promille (13,4 %) der Gesamtschulden von 80 000 Euro; einen Cent weniger dürfte Jonas nicht
    bieten. Die Bank lehnt ab, zwei von vier Gläubigern stimmen zu: weder die Kopf- noch die
    Summenmehrheit ist erreicht. Weg: Abschöpfungsverfahren. -/
theorem jonas_zahlungsplan :
    Schuldenregulierung.mindestbetrag antragsdatum 28500 (2 * 8500) = 1077000 ∧
    1077000 * 1000 / gesamtschulden = 134 ∧
    (⟨1076999, 1077000, .nein⟩ : Schuldenregulierung.Angebot).genuegt = .nein ∧
    (zahlungsplan none).unzulaessig = .nein ∧
    abstimmung = .abgelehnt ∧
    Schuldenregulierung.weg (zahlungsplan none) .ja [] .nein .nein abstimmung = .abschoepfungPruefen := by
  decide +kernel

/-- Antrag und Eröffnung; angenommen ist, dass das Gericht am 14. Dezember 2026 eröffnet. -/
def tage : Abschoepfung.Tage := ⟨⟨2026, 12, 14⟩, antragsdatum⟩

/-- Teil 5: Was Jonas als Verbraucher am 4. Dezember 2026 offensteht (§ 283 Abs 9 IO): nur der
    Abschöpfungsplan mit fünf Jahren; der Tilgungsplan ist für Verbraucher seit dem 17. Juli 2026 nicht
    mehr möglich. Der Treuhänder erhält 60 mal 285 Euro und zehnmal 85 Euro, zusammen 17 950 Euro; nach
    Kosten von 1 500 Euro (ohne Masseforderungen) bleiben 16 450 Euro für die Insolvenzgläubiger, mehr
    als 20 % der Gesamtschulden. Angenommen ist, dass die Einleitung am 1. März 2027 rechtskräftig wird: Bis
    1. März 2032 läuft das Verfahren, am Tag danach ist er zu befreien. -/
theorem jonas_abschoepfung :
    let lage : Restschuldbefreiung.Lage := ⟨antragsdatum, Restschuldbefreiung.laufzeitEnde ⟨2027, 3, 1⟩ .abschoepfungsplan, [(gesamtschulden, 1645000)], .keiner⟩
    Abschoepfung.offenePlaene true antragsdatum = [.abschoepfungsplan] ∧
    Abschoepfung.entscheide true tage .abschoepfungsplan [] .ja = some .eingeleitet ∧
    Abschoepfung.Plan.laufzeitJahre .abschoepfungsplan = 5 ∧
    lage.ergebnis ⟨2032, 3, 1⟩ = some .laeuft ∧
    lage.ergebnis ⟨2032, 3, 2⟩ = some .befreit ∧
    60 * 28500 + 10 * 8500 = 1795000 ∧
    AbschoepfungTreuhaender.verteile 1795000 0 150000
      = { masse := 0, kosten := 150000, glaeubiger := 1645000 } ∧
    20 * gesamtschulden < 100 * 1645000 := by
  decide

/-- Zum Vergleich: Wäre der Antrag am 16. Juli 2026 eingelangt (oder wäre Jonas Unternehmer), stünde der
    Tilgungsplan offen: drei Jahre, 36 mal 285 Euro plus sechsmal 85 Euro = 10 770 Euro; nach Kosten von
    1 500 Euro bleiben 9 270 Euro, das sind 11,6 % der Gesamtschulden (nicht ganz 12 %). Der Verbraucher,
    der heute beantragt, bekommt also zwei Jahre länger Abtretung, dafür mehr für die Gläubiger. -/
theorem jonas_altfall_tilgungsplan :
    Plan.tilgungsplan ∈ Abschoepfung.offenePlaene true { jahr := 2026, monat := 7, tag := 16 } ∧
    Plan.tilgungsplan ∈ Abschoepfung.offenePlaene false antragsdatum ∧
    Restschuldbefreiung.laufzeitEnde ⟨2027, 3, 1⟩ .tilgungsplan = ⟨2030, 3, 1⟩ ∧
    36 * 28500 + 6 * 8500 = 1077000 ∧
    AbschoepfungTreuhaender.verteile 1077000 0 150000
      = { masse := 0, kosten := 150000, glaeubiger := 927000 } ∧
    11 * gesamtschulden < 100 * 927000 ∧ 100 * 927000 < 12 * gesamtschulden := by
  decide

/-- Variante: Vor zwölf Jahren wurde ein Abschöpfungsverfahren eingeleitet. Der Zahlungsplan ist
    zulässig (mehr als zehn Jahre; nach acht Jahren wäre er es nicht), ein neues Abschöpfungsverfahren wird aber auf Antrag eines
    Gläubigers abgewiesen (weniger als 20 Jahre). -/
theorem jonas_variante_sperre :
    (zahlungsplan (some ⟨2014, 12, 4⟩)).unzulaessig = .nein ∧
    (zahlungsplan (some ⟨2018, 12, 4⟩)).unzulaessig = .ja ∧
    Abschoepfung.entscheide true tage .abschoepfungsplan [⟨.frueher ⟨2014, 12, 4⟩ .restschuldbefreiung, true, .ja⟩] .ja = some .abgewiesen ∧
    Abschoepfung.entscheide true tage .abschoepfungsplan [⟨.frueher ⟨2014, 12, 4⟩ .restschuldbefreiung, false, .ja⟩] .ja = some .eingeleitet := by
  decide +kernel

end AustrianLawLean.Faelle.Lohnpfaendung
