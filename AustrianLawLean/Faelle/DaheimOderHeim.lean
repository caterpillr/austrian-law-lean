import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.HBeG.Betreuung
import AustrianLawLean.HBeG.Foerderung
import AustrianLawLean.KSchG.Heimvertrag

/-!
# Fall 2.10: Von der 24-Stunden-Betreuung ins Pflegeheim

## Sachverhalt

Gerti, 83, lebt allein in ihrem Haus. Seit Jahresbeginn 2026 braucht sie durchschnittlich 140 Stunden
Pflege im Monat und ist an Demenz erkrankt; die Entscheidungsfähigkeit für größere Angelegenheiten hat
sie verloren. Ihre Tochter Birgit ist die nächste Angehörige und vertritt sie als gesetzliche
Erwachsenenvertreterin (Wirkungsbereich auch Wohnortänderung und Heimverträge).

Birgit stellt Jana als Betreuungskraft an (Arbeitgeberin ist Birgit selbst, Jana ist 41): 14 Tage bei
Gerti im Haus, dann 14 Tage frei, vereinbart sind 48 Stunden pro Woche, Jana wohnt während der
Arbeitsperiode bei Gerti. Jana arbeitet täglich neun Stunden einschließlich Arbeitsbereitschaft; ihre
Ruhepausen betragen 30, 30 und 120 Minuten. Birgit beantragt die Förderung der 24-Stunden-Betreuung
(Gertis Einkommen: 1 800 Euro im Monat, Kosten der Betreuung 2 000 Euro im Monat; die Zahlen der
Richtlinie sind im Modell Platzhalter).

Nach einem Sturz zieht Gerti in ein Pflegeheim (120 Plätze, Entgelt 3 200 Euro im Monat). Der
Heimvertrag ist vollständig und wird am Tag der Aufnahme schriftlich errichtet; das Heim verlangt
zuerst eine Kaution von 4 000 Euro. Gerti ist zehn Tage im Spital, das Heim erspart sich 15 Euro am
Tag. Später ist das Entgelt zwei Monate im Rückstand, ohne dass das Heim ermahnt hat. Gerti stirbt am
zehnten Tag eines Monats, dessen Entgelt (3 200 Euro, 30 Tage) schon im Voraus bezahlt war.

Gilt für Jana das Hausbetreuungsgesetz? Sind ihre Arbeits- und Ruhezeiten in Ordnung? Welche Stufe hat
Gerti, und was ändert sich, wenn die Betreuerin selbständig wäre? Kann Birgit den Heimvertrag ohne das
Gericht abschließen? Was ist mit Kaution, Spitalsaufenthalt, Kündigung und dem Tod?

## Was der Fall zeigt

Der Fall führt `BPGG.Pflegegeld` (Stufe), `HBeG.Betreuung` (Betreuungsverhältnis), `HBeG.Foerderung`
(Richtlinie als Parameter), `ABGB.Erwachsenenschutz` (Vertretungsart und Wirkung) und
`KSchG.Heimvertrag` zusammen.

* **Stufe und HBeG (`gerti_stufe_und_hbeg`):** 140 Stunden ergeben Stufe 3; damit gilt der zweite
  Abschnitt des HBeG für Janas Arbeitsverhältnis (Angehörige als Arbeitgeberin: HGHAG samt § 3 Abs 2
  bis 4 HBeG). Bei Stufe 2 ohne Demenz fehlte die Pflegevoraussetzung.
* **Arbeitszeit (`jana_arbeitszeit`):** 63 Stunden in einer Woche lägen über der 60-Stunden-Grenze
  des § 9 AZG; das AZG gilt für Janas Arbeitsverhältnis aber nicht (§ 1 Abs 2 Z 4 AZG), der Vergleich
  zeigt nur den Unterschied. Mit 126 Stunden in zwei Wochen bleibt Jana unter den 128 Stunden des
  § 3 Abs 2 HBeG; ein Tag mit neun Stunden und denselben Pausen ist zulässig.
  Zehn Stunden Inanspruchnahme mit den drei Stunden Pausen (zwei davon mit 30 Minuten) sind ein
  zulässiger Tag, zwölf Stunden wären es nicht.
* **Förderung (`gerti_foerderung`):** Mit den Platzhalterwerten der Richtlinie wäre bei
  unselbständiger Betreuung ein Zuschuss von 800 Euro im Monat möglich (kein Rechtsanspruch); bei
  einem Einkommen von 2 600 Euro nicht mehr. Die echten Beträge stehen in der Richtlinie, nicht im RIS.
* **Selbständige Betreuerin (`selbstaendige_betreuerin`):** Dann gelten die Pflichten des § 160 Abs 2
  GewO: Handlungsleitlinien vereinbaren, Haushaltsbuch führen und zwei Jahre aufbewahren.
* **Heimvertrag ohne Gericht (`birgit_heimvertrag`):** Gerti kommt für die gesetzliche
  Erwachsenenvertretung in Betracht. Weil der Heimvertrag vollständig und rechtzeitig schriftlich ist
  und das Entgelt gedeckt ist, entfällt nach § 27d Abs 6 KSchG die gerichtliche Genehmigung; Birgits
  Handeln ist wirksam. Fehlte eine Angabe, bliebe es bei den allgemeinen Regeln; mit der
  Annahme, dass dann das Gericht genehmigen muss, wäre das Geschäft schwebend unwirksam.
* **Kaution und Entgelt (`gerti_kaution_und_entgelt`):** Vier Monatsentgelte sind keine zulässige Kaution
  (höchstens ein Monatsentgelt, § 27g Abs 1); zehn Tage Spital mindern das Entgelt um 150 Euro
  (§ 27f Satz 2, Lesart A: ab mehr als drei Tagen für die ganze Abwesenheit); nach Lesart B (nur die
  Tage ab dem vierten) wären es 7 Tage zu 15 Euro, also 105 Euro. Offen, siehe `KSchG/Heimvertrag.lean`.
* **Kündigung (`gerti_kuendigung`):** Zwei Monate Rückstand reichen für das Heim nicht ohne
  ordnungsgemäße Ermahnung nach § 27e Abs 2; mit ihr kündigt es mit einem Monat Frist zum Monatsende.
* **Tod (`gerti_tod`):** Der Heimvertrag endet mit Gertis Tod, anteilig 2 133,33 Euro (20 von 30 Tagen
  von 3 200 Euro, auf den Cent abgerundet) sind zu erstatten (§ 27h Abs 2). Janas Arbeitsverhältnis endet ebenfalls (§ 3 Abs 6 HBeG, Angehörige als
  Arbeitgeberin).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
HBeG §§ 1, 3, 4, 5 (`NOR40097466`, `NOR40088231`, `NOR40097467`, `NOR40088233`), GewO 1994 § 160
(`NOR40172630`), KSchG §§ 27b, 27d bis 27i (`NOR40050342`, `NOR40204975`, `NOR40050345`,
`NOR40050346`, `NOR40050347`, `NOR40050348`, `NOR40050349`).

## Nicht modelliert

* Die Förderrichtlinie (Wortlaut, Beträge), das HGHAG und das AZG im Detail, die Entlohnung Janas, der
  Befähigungsnachweis für das Gewerbe Personenbetreuung.
* Das Pflegegeld im Heim (Taschengeld, § 13 BPGG), die Kostentragung durch die Sozialhilfe, die
  Landesheimgesetze und das Heimaufenthaltsgesetz.
* Ob das Gericht die Heimunterbringung als Wohnortänderung genehmigen muss (§ 253 ABGB; siehe
  `ABGB.ErwachsenenschutzBehandlung`); die Erwachsenenvertretung selbst (Eintragung, Dauer).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.DaheimOderHeim

open BPGG.Pflegegeld HBeG ABGB.Erwachsenenschutz

/-- Gertis Pflegebedarf: 140 Stunden im Monat. -/
def gertiBedarf : Pflegebedarf := { minutenMonat := stunden 140 }

/-- Janas Arbeitsverhältnis: Arbeitgeberin ist Birgit (Angehörige), Stufe nach Gertis Bedarf. -/
def jana : Betreuung.Verhaeltnis :=
  { arbeitgeber := .angehoeriger, pflegestufe := stufenNr gertiBedarf, alter := 41 }

/-- Teil 1: 140 Stunden sind Stufe 3; der zweite Abschnitt des HBeG gilt, mit HGHAG. Bei Stufe 2 ohne
    Demenz fehlte die Pflegevoraussetzung, mit Demenz nicht. -/
theorem gerti_stufe_und_hbeg :
    stufenNr gertiBedarf = 3 ∧
    Betreuung.gilt jana = true ∧
    Betreuung.regelung jana = .hghagMitHbegSonderregeln ∧
    Betreuung.fehlendes { jana with pflegestufe := 2 } = [Betreuung.Fehlt.pflegebedarf] ∧
    Betreuung.gilt { jana with pflegestufe := 2, demenzStaendigerBedarf := true } = true := by
  decide

/-- Teil 2: Neun Stunden täglich, eine Woche 63 Stunden, zwei Wochen 126 Stunden. Der AZG-Maßstab
    (der hier nicht gilt, § 1 Abs 2 Z 4 AZG) wäre überschritten, der des HBeG nicht. Ein Tag mit zehn Stunden Inanspruchnahme und Pausen von 30, 30
    und 120 Minuten ist zulässig, mit zwölf Stunden nicht. -/
theorem jana_arbeitszeit :
    AZG.Arbeitszeit.hoechstgrenzenVerstoesse [9, 9, 9, 9, 9, 9, 9]
      = [AZG.Arbeitszeit.Verstoss.wochenarbeitszeit] ∧
    Betreuung.zweiWochenZulaessig (2 * 63 * 60) 0 = true ∧
    Betreuung.tagZulaessig { inanspruchnahme := 9 * 60, pausen := [30, 30, 120] } = true ∧
    Betreuung.tagZulaessig { inanspruchnahme := 10 * 60, pausen := [30, 30, 120] } = true ∧
    Betreuung.tagZulaessig { inanspruchnahme := 12 * 60, pausen := [30, 30, 120] } = false := by
  decide

/-- Der Antrag auf Förderung (Platzhalter-Richtlinie). -/
def antrag : Foerderung.Antrag :=
  { pflegestufe := 3, einkommenCent := 180000, art := .unselbstaendig, aufwandCent := 200000,
    rechtmaessig := true }

/-- Teil 3: Mit den Platzhalterwerten 800 Euro Zuschuss (kein Rechtsanspruch), bei 2 600 Euro
    Einkommen keiner; ein selbständiger Betreuer hätte den Satz von 400 Euro. -/
theorem gerti_foerderung :
    Foerderung.pruefe Foerderung.beispielRichtlinie antrag = .voraussetzungenErfuellt 80000 ∧
    Foerderung.pruefe Foerderung.beispielRichtlinie { antrag with einkommenCent := 260000 } = .einkommenZuHoch ∧
    Foerderung.pruefe Foerderung.beispielRichtlinie { antrag with art := .selbstaendig }
      = .voraussetzungenErfuellt 40000 := by
  decide

/-- Teil 4: Wäre die Betreuerin selbständig: Handlungsleitlinien vereinbart, Haushaltsbuch geführt und
    24 Monate aufbewahrt erfüllen § 160 Abs 2 GewO, weniger Aufbewahrung nicht. -/
theorem selbstaendige_betreuerin :
    Betreuung.pflichtenErfuellt
      { leitlinienVereinbart := true, haushaltsbuchGefuehrt := true, aufbewahrungMonate := 24 } = true ∧
    Betreuung.pflichtenErfuellt
      { leitlinienVereinbart := true, haushaltsbuchGefuehrt := true, aufbewahrungMonate := 12 } = false := by
  decide

/-- Gertis Lage: volljährig, beeinträchtigt, ohne Vertreter, nächste Angehörige vorhanden. -/
def gertiLage : Lage := { naechsterAngehoeriger := true }

/-- Der Heimvertrag: vollständig, am Tag der Aufnahme (Tag 100) schriftlich errichtet. -/
def heim : KSchG.Heimvertrag.Inhalt := KSchG.Heimvertrag.vollerInhalt

/-- Die Errichtung des Heimvertrags. -/
def errichtung : KSchG.Heimvertrag.Errichtung :=
  { aufnahmeTag := 100, dreiMonateTag := 191, errichtetTag := some 100, unbefristet := true }

/-- Birgits Handeln für Gerti: Gerti ist nicht entscheidungsfähig, Birgit ist vertretungsbefugt und
    genehmigt. Ob das Gericht genehmigen muss, hängt von § 27d Abs 6 ab: Entfällt die Genehmigung, ist
    keine nötig; sonst nimmt das Modell die Genehmigung als nötig an (konservativ). -/
def birgitHandelt (g : KSchG.Heimvertrag.Genehmigung) : Handeln :=
  { entscheidungsfaehig := false, vertretungsbefugt := true, vertreterGenehmigt := true,
    gerichtGenehmigungNoetig := decide (g = .richtetSichNachAllgemeinenRegeln) }

/-- Teil 5: Gerti hat nach dem Modell eine gesetzliche Erwachsenenvertreterin (Birgit). Der Heimvertrag
    ist vollständig und rechtzeitig schriftlich, das Entgelt gedeckt: Die Genehmigung entfällt, das
    Handeln ist wirksam. Mit einem lückenhaften Vertrag bliebe es bei den allgemeinen Regeln, und mit
    der Annahme einer nötigen, aber fehlenden Gerichtsgenehmigung wäre das Handeln schwebend unwirksam. -/
theorem birgit_heimvertrag :
    welcheArt gertiLage = some .gesetzlich ∧
    KSchG.Heimvertrag.genehmigung heim errichtung true false = .entfaellt ∧
    (birgitHandelt (KSchG.Heimvertrag.genehmigung heim errichtung true false)).wirkung = .wirksam ∧
    KSchG.Heimvertrag.genehmigung { heim with abs1 := [1, 2, 3] } errichtung true false
      = .richtetSichNachAllgemeinenRegeln ∧
    (birgitHandelt (KSchG.Heimvertrag.genehmigung { heim with abs1 := [1, 2, 3] } errichtung true false)).wirkung
      = .schwebendBisGenehmigung := by
  decide

/-- Teil 6: Vier Monatsentgelte sind keine zulässige Kaution, ein Monatsentgelt ist zulässig; zehn Tage
    Spital mindern das Entgelt um 150 Euro (Lesart A) oder 105 Euro (Lesart B). -/
theorem gerti_kaution_und_entgelt :
    KSchG.Heimvertrag.kautionZulaessig false 320000 400000 = false ∧
    KSchG.Heimvertrag.kautionZulaessig false 320000 320000 = true ∧
    KSchG.Heimvertrag.abwesenheitsMinderung 10 1500 = 15000 ∧
    KSchG.Heimvertrag.abwesenheitsMinderungAbVierterTag 10 1500 = 10500 := by
  decide

/-- Teil 7: Zwei Monate Rückstand ohne Ermahnung: kein wichtiger Grund; mit ordnungsgemäßer Ermahnung
    kündigt das Heim im Monat 7 mit einem Monat Frist zum Ende des Monats 8. -/
theorem gerti_kuendigung :
    KSchG.Heimvertrag.pruefeKuendigung
      { grund := .zahlungsverzug, abhilfeErgriffen := false, verzugMonate := 2, kuendigungsMonat := 7 } = .keinWichtigerGrund ∧
    KSchG.Heimvertrag.pruefeKuendigung
      { grund := .zahlungsverzug, abhilfeErgriffen := false, ermahnung := some KSchG.Heimvertrag.ermahnungOk, verzugMonate := 2,
        kuendigungsMonat := 7 } = .zulaessigZumEnde 8 := by
  decide

/-- Teil 8: Tod am zehnten Tag eines 30-Tage-Zeitraums: 2 133,33 Euro Erstattung
    (213 333 Cent, abgerundet); Janas
    Arbeitsverhältnis endet nach § 3 Abs 6 HBeG. -/
theorem gerti_tod :
    KSchG.Heimvertrag.erstattungBeiTod 320000 30 10 = 213333 ∧
    Betreuung.endetMitTod jana.arbeitgeber = some true := by
  decide

end AustrianLawLean.Faelle.DaheimOderHeim
