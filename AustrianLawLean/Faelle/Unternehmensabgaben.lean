import AustrianLawLean.WerbeAbgG.Abgabe
import AustrianLawLean.DigiStG.Steuer

/-!
# Fall: Ein Onlinewerbekonzern und ein Magazin: Digitalsteuer und Werbeabgabe

**Der Fall ist erfunden.** Alle Zahlen und die Beschreibung sind für den Fall angenommen, es sind keine Daten von Personen oder eines
Unternehmens.

## Sachverhalt

Ein Konzern (erfunden) verkauft Werbeplätze auf seinen Internetseiten und in seiner Suchmaschine. Im letzten veröffentlichten Konzernabschluss hat er
12 Milliarden Euro weltweiten Umsatz, davon 40 Millionen Euro im Inland aus Onlinewerbeleistungen; für 5 Millionen Euro davon hat er
Vorleistungen anderer Onlinewerbeleister außerhalb der Gruppe eingekauft. Ein Auftraggeber bucht Bannerwerbung für 2 000 000 Euro, die vom Konzern
dafür aufgewendeten Vorleistungen waren 300 000 Euro; die Werbung wird auf Geräten mit inländischer IP-Adresse gezeigt und richtet sich an inländische
Nutzer. Eine Tochtergesellschaft des Konzerns verlegt außerdem ein gedrucktes Magazin; ein Auftraggeber zahlt dafür im Jahr 12 000 Euro für die Veröffentlichung
seiner Anzeigen und 4 000 Euro für die Gestaltung des Werbemittels (Beträge ohne Umsatzsteuer).

Was kostet die Bannerwerbung an Digitalsteuer? Zahlt der Konzern auch Digitalsteuer für die Magazinanzeigen? Was kostet die Anzeige im Magazin an
Werbeabgabe, und was wäre bei weniger Anzeigen? Und was ändert sich, wenn man die Vorleistungen bei der Schwelle von 25 Millionen Euro nicht abzieht?

## Was der Fall zeigt

* **Digitalsteuer der Bannerwerbung:** Der Konzern erreicht beide Schwellen (12 Milliarden Euro weltweit, 35 Millionen Euro im Inland nach Abzug der
  Vorleistungen); die Bemessungsgrundlage ist das Entgelt abzüglich der Vorleistungen, 1 700 000 Euro, die Steuer 5 %: 85 000 Euro
  (`fall_banner`).
* **Das Magazin unterliegt der Werbeabgabe, nicht der Digitalsteuer:** Das gedruckte Magazin hat keine digitale Schnittstelle, ist also keine
  Onlinewerbeleistung (`nichtSteuerbar keineOnlinewerbeleistung`). Würde dieselbe Einschaltung zugleich auf einer digitalen Schnittstelle (etwa einer
  digitalen Ausgabe) veröffentlicht, gälte, was der Werbeabgabe unterliegt, nach § 1 Abs 2 Satz 2 DiStG 2020 nicht als Onlinewerbeleistung; der Ausgang
  wäre `nichtSteuerbar werbeabgabe`, nicht null Euro Digitalsteuer (Gedankenexperiment, `fall_magazin_digital`).
* **Werbeabgabe des Magazins:** Von der Rechnung zählt nur das Entgelt für die Veröffentlichung, 12 000 Euro (die Gestaltung nicht, Rechtsprechung des
  VwGH zu § 2 WerbeAbgG). Das liegt über der Freigrenze von 10 000 Euro, die Abgabe beträgt 5 %: 600 Euro (`fall_magazin_werbeabgabe`). Bei nur 9 999,99 Euro
  wäre es null, bei 10 000,00 Euro 500 Euro (Lesart der Freigrenze, siehe `WerbeAbgG.Abgabe`, `fall_freigrenze`).
* **Lesart zur Schwelle (nicht geklärt):** Zieht man die Vorleistungen bei der Schwelle von 25 Millionen Euro nicht ab, gilt ein Unternehmen mit 26 Millionen Euro
  Inlandsumsatz und 2 Millionen Euro Vorleistungen als Onlinewerbeleister, nach der hier gewählten Lesart mit Abzug (24 Millionen Euro) nicht
  (`fall_schwelle_lesart`). Der Wortlaut „Ausgaben für Vorleistungen nach § 3 Abs. 1 zweiter Satz sind in Umsätze nach lit. b nicht einzurechnen“ spricht für den Abzug.

## Verwendete Normen

RIS, geltende Fassung am 7./8. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: DiStG 2020 §§ 1 bis 3, WerbeAbgG 2000 §§ 1, 2, 4.

## Nicht modelliert

* Die Steuerschuld und Fälligkeit (§§ 4 und 5 DiStG 2020), die Zuordnung der Umsätze auf Unternehmensgruppen, die Umsatzsteuer und die Frage, wer die Werbeabgabe schuldet
  (siehe `WerbeAbgG.Abgabe`).
* Die Beträge und der Sachverhalt sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Unternehmensabgaben

open DigiStG.Steuer in
/-- Teil 1: Digitalsteuer der Bannerwerbung: 5 % von 1 700 000 Euro = 85 000 Euro (8 500 000 Cent). -/
theorem fall_banner :
    onlinewerbeleister ⟨true, 1200000000000, 4000000000, 500000000⟩ = true ∧
    bemessungsgrundlage ⟨true, none, true, true, true, 200000000, 30000000⟩ = 170000000 ∧
    ergebnis ⟨true, 1200000000000, 4000000000, 500000000⟩ ⟨true, none, true, true, true, 200000000, 30000000⟩
      = .steuer 8500000 := by
  decide

open DigiStG.Steuer WerbeAbgG.Abgabe in
/-- Teil 2: Das gedruckte Magazin (Druckwerk, Inland, gegen Entgelt, 12 000 Euro = 1 200 000 Cent) hat keine digitale Schnittstelle: keine Onlinewerbeleistung,
    keine Digitalsteuer. Gedankenexperiment: Wird dieselbe Einschaltung zugleich auf einer digitalen Schnittstelle veröffentlicht, schließt die Werbeabgabe
    die Digitalsteuer aus (§ 1 Abs 2 Satz 2 DiStG 2020). -/
theorem fall_magazin_digital :
    ergebnis ⟨true, 1200000000000, 4000000000, 500000000⟩
      ⟨false, some ⟨.druckwerk, true, true, false, false, false, false⟩, true, true, true, 1200000, 0⟩
      = .nichtSteuerbar .keineOnlinewerbeleistung ∧
    ergebnis ⟨true, 1200000000000, 4000000000, 500000000⟩
      ⟨true, some ⟨.druckwerk, true, true, false, false, false, false⟩, true, true, true, 1200000, 0⟩
      = .nichtSteuerbar .werbeabgabe := by
  decide

open WerbeAbgG.Abgabe in
/-- Teil 3: Werbeabgabe des Magazins: von 12 000 Euro Veröffentlichung und 4 000 Euro Gestaltung zählen 12 000 Euro; die Abgabe beträgt 600 Euro (60 000 Cent). -/
theorem fall_magazin_werbeabgabe :
    abgabepflichtigesEntgelt [(⟨.druckwerk, true, true, false, false, false, false⟩, ⟨1200000, 400000⟩)] = 1200000 ∧
    abgabeFuer [(⟨.druckwerk, true, true, false, false, false, false⟩, ⟨1200000, 400000⟩)] = 60000 := by
  decide

open WerbeAbgG.Abgabe in
/-- Teil 3b: Bei 9 999,99 Euro keine Abgabe, bei 10 000,00 Euro 500,00 Euro (Lesart der Freigrenze). -/
theorem fall_freigrenze :
    abgabeFuer [(⟨.druckwerk, true, true, false, false, false, false⟩, ⟨999999, 0⟩)] = 0 ∧
    abgabeFuer [(⟨.druckwerk, true, true, false, false, false, false⟩, ⟨1000000, 0⟩)] = 50000 := by
  decide

open DigiStG.Steuer in
/-- Teil 4: Lesart zur Schwelle: 26 Millionen Euro Inlandsumsatz, davon 2 Millionen Euro Vorleistungen: mit Abzug 24 Millionen Euro, nicht Onlinewerbeleister; ohne Abzug ja. -/
theorem fall_schwelle_lesart :
    onlinewerbeleister ⟨true, 1200000000000, 2600000000, 200000000⟩ = false ∧
    onlinewerbeleisterBrutto ⟨true, 1200000000000, 2600000000, 200000000⟩ = true := by
  decide

end AustrianLawLean.Faelle.Unternehmensabgaben
