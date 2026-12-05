import AustrianLawLean.EStG.Lohnsteuer

/-!
# Fall 2.6: Mias Arbeitnehmerveranlagung

## Sachverhalt

Mia, 28, ledig, ohne Kinder, arbeitet das ganze Jahr 2026 als Angestellte bei einem einzigen
Arbeitgeber und verdient 2 800 Euro brutto im Monat, vierzehnmal im Jahr. Auf die zwölf laufenden
Monatsbezüge (33 600 Euro) zahlt sie angenommen 6 000 Euro Sozialversicherungsbeiträge, auf das 13. und
14. Gehalt (5 600 Euro) 1 000 Euro. Sie pendelt 35 Kilometer zur Arbeit (einfach), an 20 Tagen im
Monat; ein Massenverkehrsmittel ist ihr nicht zumutbar. Sie zahlt 420 Euro Kirchenbeitrag, spendet 200
Euro an eine spendenbegünstigte Einrichtung, hat einen Fortbildungskurs für 400 Euro bezahlt und eine
Zahnersatzrechnung von 1 800 Euro. Ihr Arbeitgeber hat im Jahr 2026 angenommen 2 000 Euro Lohnsteuer
einbehalten.

Muss Mia veranlagen? Darf sie, und bis wann? Was bekommt sie fürs Pendeln, wie wird das 13. und 14.
Gehalt besteuert, was setzt sie ab, und bringt der Zahnersatz etwas? Wie viel Steuer bleibt, und
bekommt sie etwas zurück?

## Was der Fall zeigt

* **Keine Pflicht, aber Antrag (`mia_keine_pflicht`):** Mia erfüllt keinen der zwölf Tatbestände des
  § 41 Abs 1 EStG; ohne Antrag gibt es keine Veranlagung. Der Antrag für 2026 ist 2027 bis 2031
  zulässig; bei einem zweiten Arbeitgeber gleichzeitig (Z 2) wäre sie pflichtveranlagt, ohne
  Erklärungspflicht bei einem Einkommen unter 14 769 Euro. Der Antrag für das Veranlagungsjahr 2021 ist
  bis Ende 2026 möglich, der für 2020 nicht mehr (`mia_antrag_und_frist`).
* **Pendeln (`mia_pendeln`):** Bei Unzumutbarkeit des Massenverkehrsmittels bekommt sie das große
  Pendlerpauschale für 35 km, 1 476 Euro im Jahr, und den Pendlereuro (6 Euro je Kilometer, 210 Euro im
  Jahr). Mit zumutbarem Massenverkehrsmittel wären es 696 Euro, mit Dienstwagen nichts. Der erhöhte
  Verkehrsabsetzbetrag (853 Euro) wirkt nur bis 16 056 Euro Einkommen; bei Mia läuft er schon auf den
  normalen Betrag von 496 Euro aus.
* **13. und 14. Gehalt (`mia_sechstel`):** Das Jahressechstel beträgt 5 600 Euro (ein Sechstel von
  33 600 Euro), das 13. und 14. Gehalt liegt genau darin. Nach Abzug der Sozialversicherung (1 000 Euro)
  bleiben 4 600 Euro, davon 620 Euro frei und 3 980 Euro mit 6 %: 238,80 Euro. Bei einer
  Pflichtveranlagung rechnet § 41 Abs 4 die Steuer gleich neu: ebenfalls 238,80 Euro, denn die Grenze von
  30 % des Teils über 2 490 Euro greift erst bei kleineren Bezügen.
* **Werbungskosten (`mia_werbungskosten`):** Der Fortbildungskurs (400 Euro) liegt über dem Pauschbetrag
  von 132 Euro und ersetzt ihn (Analogie zum VwGH-Rechtssatz); Sozialversicherung und Pendlerpauschale
  werden daneben ohne Anrechnung abgesetzt. Einkünfte: 25 724 Euro.
* **Sonderausgaben (`mia_sonderausgaben`):** 420 Euro Kirchenbeitrag und 200 Euro Spende, gesamt 620 Euro; einen
  Pauschbetrag von 60 Euro gibt es seit 2021 nicht mehr (§ 124b Z 285 und 286 EStG). Der Kirchenbeitrag läge erst über 600 Euro nicht mehr voll
  im Abzug.
* **Zahnersatz (`zahnersatz_ohne_wirkung`):** Der Selbstbehalt beträgt bei Mia 10 % von 29 704 Euro
  (Einkommen vor der Belastung 25 104 Euro plus Sechstel-Bezüge 4 600 Euro), 2 970,40 Euro. Die
  Rechnung von 1 800 Euro bleibt darunter und senkt das Einkommen nicht; bei 5 000 Euro Rechnung wären
  2 029,60 Euro absetzbar.
* **Ergebnis (`mia_ergebnis`):** Einkommen 25 104 Euro, Tarifsteuer 2 624,20 Euro; davon gehen der
  Verkehrsabsetzbetrag (496 Euro plus Zuschlag 394,81 Euro, im Modell 890,81 Euro) und der Pendlereuro
  (210 Euro) ab. Dazu kommen die 238,80 Euro auf das 13. und 14. Gehalt: zusammen 1 762 Euro (gerundet).
  Hat der Arbeitgeber 2 000 Euro einbehalten, bekommt Mia 238 Euro zurück.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
EStG 1988 § 2 (`NOR40246516`), § 16 (`NOR40274823`), § 18 (`NOR40263359`), § 33 (`NOR40279893`), § 34
(`NOR40274869`), § 35 (`NOR40274878`), § 39 (`NOR40263365`), § 41 (`NOR40274881`), § 42 (`NOR40274892`),
§ 67 (`NOR40280879`); Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026, § 3 (`NOR40280617`).

## Nicht modelliert

* Die Lohnsteuer des Arbeitgebers selbst (die einbehaltenen 2 000 Euro sind angenommen) und der Lohnzettel;
  die Höhe der Sozialversicherung und ihre Zuordnung auf laufende und sonstige Bezüge im Einzelnen.
* Ob die Einrichtung spendenbegünstigt ist (§ 4a), ob der Kurs Werbungskosten ist (Zusammenhang mit der
  Tätigkeit), Zumutbarkeit des Massenverkehrsmittels (Pendlerrechner) und ob der Zahnersatz zwangsläufig
  und außergewöhnlich ist.
* Familienbonus Plus, Alleinverdienerabsetzbetrag und andere Absetzbeträge (Mia hat keine Kinder und
  keinen Partner), die Rundung der Lohnsteuer des Arbeitgebers, Verfahren, Bescheid und Beschwerde.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Arbeitnehmerveranlagung

open EStG

/-- Mias Jahr 2026 (Beträge in Cent). -/
def mia : Lohnsteuer.Jahresfall where
  laufendCent := 3360000
  svLaufendCent := 600000
  sonstigeCent := 560000
  svSonstigeCent := 100000
  pendlerart := .gross
  meter := 35000
  tageProMonat := Werbungskosten.zwoelfMalVoll
  nachgewiesenCent := 40000
  sa := { kirchenbeitragCent := 42000, spendenCent := 20000 }
  belastungCent := 180000
  einbehaltenCent := 200000

/-- Teil 1: Mia hat keinen der zwölf Tatbestände; ohne Antrag keine Veranlagung, mit Antrag im Jahr 2027
    für 2026 ist er rechtzeitig. Hätte sie zwei Arbeitgeber gleichzeitig gehabt, wäre sie pflichtveranlagt. -/
theorem mia_keine_pflicht :
    Veranlagung.pflichtveranlagung {} = false ∧
    Veranlagung.art {} false 2026 2027 = .keineOhneAntrag ∧
    Veranlagung.art {} true 2026 2027 = .antrag ∧
    Veranlagung.antragRechtzeitig 2026 2031 = true ∧ Veranlagung.antragRechtzeitig 2026 2032 = false ∧
    Veranlagung.art { gleichzeitigGesondert := true } false 2026 2027 = .pflicht := by
  decide

/-- Teil 1b: Stand Dezember 2026: Antrag für 2021 noch möglich, für 2020 nicht mehr. -/
theorem mia_antrag_und_frist :
    Veranlagung.antragRechtzeitig 2021 2026 = true ∧ Veranlagung.antragRechtzeitig 2020 2026 = false := by
  decide

/-- Teil 2: Pendeln. 35 km: großes Pendlerpauschale 1 476 Euro, kleines 696 Euro, mit Dienstwagen nichts;
    Pendlereuro 210 Euro im Jahr; für Mia liegt ein Pendlerpauschale vor (das schaltet den
    erhöhten Verkehrsabsetzbetrag frei, der bei ihrem Einkommen aber ausgelaufen ist). -/
theorem mia_pendeln :
    Lohnsteuer.pendlerCent mia = 147600 ∧
    Werbungskosten.jahrespauschaleCent false .klein 35000 mia.tageProMonat 0 = 69600 ∧
    Werbungskosten.jahrespauschaleCent true .gross 35000 mia.tageProMonat 0 = 0 ∧
    Werbungskosten.pendlereuroJahrCent false .gross 35000 mia.tageProMonat = 21000 ∧
    Werbungskosten.hatPendlerpauschale false .gross 35000 mia.tageProMonat 0 = true := by
  decide

/-- Teil 3: Das 13. und 14. Gehalt. Jahressechstel 5 600 Euro, Basis nach SV 4 600 Euro, Steuer 238,80
    Euro; die Neuberechnung nach § 41 Abs 4 ergibt ebenso 238,80 Euro. -/
theorem mia_sechstel :
    Sonderzahlungen.jahressechstel mia.laufendCent = 560000 ∧
    Sonderzahlungen.aufteilen Sonderzahlungen.werte2026
      { sonstigeCent := mia.sonstigeCent, svCent := mia.svSonstigeCent,
        laufendJahrCent := mia.laufendCent } =
      { festBasis := 460000, festSteuer := 23880, tarifBasis := 0, svAbzug := 100000 } ∧
    Veranlagung.neuberechnung Sonderzahlungen.werte2026 560000 460000 = .neuberechnet 23880 := by
  decide

/-- Teil 4: Werbungskosten. Der Kurs (400 Euro) ersetzt den Pauschbetrag (132 Euro); Einkünfte
    25 724 Euro. Ohne den Kurs wäre es der Pauschbetrag. -/
theorem mia_werbungskosten :
    let e : Werbungskosten.Eingabe :=
      { bezuegeCent := 3360000, ohneAnrechnungCent := 600000 + 147600, nachgewiesenCent := 40000 }
    Werbungskosten.werbungskostenAbzugCent e = 40000 ∧ Werbungskosten.einkuenfteCent e = 2572400 ∧
    Werbungskosten.werbungskostenAbzugCent { e with nachgewiesenCent := 0 } = 13200 := by
  decide

/-- Teil 5: Sonderausgaben bei 25 724 Euro Einkünften: Kirchenbeitrag 420 Euro und Spende 200 Euro,
    zusammen 620 Euro (seit 2021 ohne Pauschbetrag, § 124b Z 285 und 286 EStG); ein Kirchenbeitrag von 750 Euro zählte nur mit 600 Euro. -/
theorem mia_sonderausgaben :
    Sonderausgaben.abzugCent mia.sa 2572400 = 62000 ∧
    Sonderausgaben.kirchenbeitragAbzugCent 75000 = 60000 := by
  decide

/-- Teil 6: Der Zahnersatz. Selbstbehalt 10 % von 29 704 Euro, 2 970,40 Euro; 1 800 Euro: kein Abzug;
    5 000 Euro: 2 029,60 Euro Abzug. -/
theorem zahnersatz_ohne_wirkung :
    Belastung.selbstbehaltCent {} 2970400 = 297040 ∧
    Belastung.abzugCent {} 2970400 180000 = 0 ∧
    Belastung.abzugCent {} 2970400 500000 = 202960 := by
  decide

/-- Teil 7: Das Ergebnis. Einkommen 25 104 Euro, Tarifsteuer 2 624,20 Euro, Absetzbeträge 1 100,81 Euro,
    Steuer auf das 13. und 14. Gehalt 238,80 Euro, Steuer gerundet 1 762 Euro; Gutschrift bei 2 000 Euro
    einbehaltener Lohnsteuer: 238 Euro. -/
theorem mia_ergebnis :
    let r := Lohnsteuer.rechne Tarif.tarif2026 Absetzbetraege.betraege2026 Sonderzahlungen.werte2026 mia
    r.einkuenfte = 2572400 ∧ r.einkommen = 2510400 ∧ r.tarifSteuer = 262420 ∧ r.absetz = 110081 ∧
    r.sechstelSteuer = 23880 ∧ r.steuer = 176200 ∧ r.gutschrift = 23800 := by
  decide

/-- Dasselbe, wenn Mia einen Zahnersatz von 5 000 Euro ansetzt: Das Einkommen sinkt um 2 029,60 Euro,
    die Steuer fällt von 1 762 Euro auf 998 Euro (im Modell). -/
theorem zahnersatz_gross :
    let r := Lohnsteuer.rechne Tarif.tarif2026 Absetzbetraege.betraege2026 Sonderzahlungen.werte2026
      { mia with belastungCent := 500000 }
    r.einkommen = 2510400 - 202960 ∧ r.steuer = 99800 := by
  decide

end AustrianLawLean.Faelle.Arbeitnehmerveranlagung
