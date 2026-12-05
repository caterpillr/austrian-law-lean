import AustrianLawLean.AVRAG.Weiterbildung
import AustrianLawLean.AlVG.Weiterbildungsgeld
import AustrianLawLean.AlVG.Arbeitslosengeld
import AustrianLawLean.AMSG.Weiterbildungsbeihilfe

/-!
# Fall 2.13: Katharina will sich weiterbilden, aber das AMS muss nicht zahlen

## Sachverhalt

Katharina (34) arbeitet seit vier Jahren als Buchhalterin in einem Betrieb mit 30 Beschäftigten, 40
Stunden pro Woche. Ab 1. Jänner 2027 möchte sie einen Lehrgang zur Bilanzbuchhalterin besuchen (zwölf
Wochenstunden, ein Jahr) und ihre Arbeitszeit dafür auf 25 Stunden senken. Sie hat gehört, dass es für
eine „Bildungsteilzeit“ ein Bildungsteilzeitgeld vom AMS gibt, weil das ihre Kollegin Eva 2025 bekommen
hat: Eva hat die Bildungsteilzeit am 20. Februar 2025 vereinbart, die Maßnahme begann am 1. Mai 2025,
sie reduzierte um 15 Stunden. Ihr Kollege Jonas hat dagegen am 10. März 2025 vereinbart, mit Beginn der
Maßnahme am 1. April 2025, und bekam kein Bildungsteilzeitgeld mehr. Katharina bekommt zwei Gehälter als Sonderzahlungen, bei
Vollzeit zusammen 4 800 Euro im Jahr.

Kann Katharina die Bildungsteilzeit mit ihrem Arbeitgeber vereinbaren? Bekommt sie Bildungsteilzeitgeld,
oder kommt eine Weiterbildungsbeihilfe in Frage? Ab wann wird die Vereinbarung wirksam?
Wie war das bei Eva und bei Jonas? Was wäre, wenn sie auf 15 Stunden gehen wollte, oder statt der
Teilzeit eine Bildungskarenz nähme? Was bekommt sie an Sonderzahlungen, und wie lange könnte sie nach
einem Jahr Teilzeit noch in Bildungskarenz wechseln?

## Was der Fall zeigt

Die **arbeitsrechtliche** Bildungsteilzeit (§ 11a AVRAG) besteht weiter. Das Bildungsteilzeitgeld des
AlVG (§ 26a) ist seit dem 1. April 2025 außer Kraft, nur das Übergangsrecht (§ 81 Abs 19 AlVG) trägt
Altfälle. An seine Stelle ist die Weiterbildungsbeihilfe nach § 37e AMSG getreten: eine **Kann-Leistung**
des AMS, an die auch die Wirksamkeit der Vereinbarung geknüpft ist (§ 11 Abs 1 Satz 6 AVRAG).

* **Die Vereinbarung geht:** Katharina erfüllt § 11a AVRAG (vier Jahre im Betrieb, 12 Monate, Reduktion
  um 37,5 Prozent, 25 Stunden Rest, `katharina_vereinbarung`). Wirksam wird sie aber frühestens mit dem Tag
  nach der Zustellung der Zuerkennung der Weiterbildungsbeihilfe (`wirksam_nach_zuerkennung`).
* **Kein Bildungsteilzeitgeld, und die Beihilfe scheitert am Kurs:** Für Jänner 2027 ist die Rechtslage
  `nurBeihilfe`, das alte Geld gibt es nicht (`katharina_kein_altes_geld`). Die Beihilfe nach § 37e
  AMSG verlangt mindestens 20 Wochenstunden Weiterbildungsmaßnahme (bei Betreuungspflicht 16); Katharinas
  Lehrgang hat zwölf. Im Modell ist die Beihilfe damit nicht möglich (`katharina_beihilfe_kurs_zu_klein`);
  mit einem 20-Stunden-Lehrgang wäre sie möglich, aber nur als Ermessen des AMS, nie als Anspruch
  (`katharina_beihilfe_variante`).
* **Eva und Jonas, nur 18 Tage Unterschied:** Eva vereinbarte spätestens am 28. Februar 2025 und
  begann bis 31. Mai 2025: Übergangsrecht, 15 Stunden mal 76 Cent sind 11,40 Euro täglich (Grundbetrag
  ohne Aufwertung). Jonas vereinbarte am 10. März 2025, sein Bezug begann nicht bis 31. März: kein
  Geld nach altem Recht (`eva_uebergangsrecht`, `jonas_nur_beihilfe`).
* **Zu weit gesenkt:** 15 statt 25 Stunden ist mehr als die Hälfte der Normalarbeitszeit, daher nicht
  nach § 11a zulässig (`variante_zu_weit`). Bildungskarenz geht arbeitsrechtlich (`variante_karenz`),
  gefördert nur durch die Beihilfe.
* **Wechsel:** Nach zwölf Monaten Teilzeit ist ein Wechsel zur Karenz von höchstens sechs Monaten
  zulässig (`wechsel_nach_einem_jahr`).
* **Sonderzahlungen:** 4 800 Euro im Jahr bei Vollzeit werden bei zwölf Monaten Teilzeit mit 25 von
  40 Stunden auf 3 000 Euro aliquotiert (`sonderzahlung_katharina`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
AVRAG § 11 (`NOR40272333`), § 11a (`NOR40272334`); AMSG § 37e (`NOR40272313`); AlVG § 80 (`NOR40280227`), § 81 (`NOR40269865`),
§ 26 (`NOR40182408`) und § 26a (`NOR40190607`) in der Fassung vom 31. März 2025.

## Nicht modelliert

* Ob Katharinas Arbeitgeber der Vereinbarung zustimmt (die Vereinbarung ist freiwillig), Bildungsstand,
  Bildungsziel und Beiziehung des Betriebsrats (§ 11a Abs 2), Ausbildungskostenrückersatz (siehe
  `AVRAG.Ausbildungskosten`).
* Der Betrag für 2025 aufgewertet um den Anpassungsfaktor (§ 26a Abs 2): das Modell rechnet nur mit dem
  Gesetzesbetrag von 76 Cent. Evas Anwartschaft wird mit 100 Wochen im Rahmen angenommen.
* Die Richtlinie des AMS (Höhe der Beihilfe bei Bildungsteilzeit) und die Ermessensentscheidung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Bildungsteilzeit

open AVRAG.Weiterbildung AlVG.Weiterbildungsgeld

/-- Katharinas Vereinbarung: zwölf Monate, vier Jahre (48 Monate) im Betrieb, von 40 auf 25 Stunden
    (400 auf 250 Zehntelstunden), schriftlich. -/
def vereinbarung : Vereinbarung := { dauer := 12, arbeitsverhaeltnis := 48 }

/-- Die Zeiten vor und nach der Herabsetzung. -/
def zeit : Zeit := { vorher := 400, nachher := 250 }

/-- Evas Antrag auf Bildungsteilzeitgeld: 15 Stunden Reduktion, Betrieb mit 30 Beschäftigten. -/
def eva : AlVG.Weiterbildungsgeld.BtzAntrag :=
  { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
    belegschaft := 30, reduktionZehntelstunden := 150 }

/-- Teil 1: Katharinas Bildungsteilzeit ist nach § 11a AVRAG zulässig. -/
theorem katharina_vereinbarung : teilzeit vereinbarung zeit true = .zulaessig := by decide

/-- Teil 2: Für Jänner 2027 gilt `nurBeihilfe`; es gibt kein Bildungsteilzeitgeld nach § 26a AlVG,
    auch wenn alles andere (Anwartschaft, Stunden, Betrieb) erfüllt wäre. -/
theorem katharina_kein_altes_geld :
    rechtslage ⟨2027, 1, 1⟩ {} = .nurBeihilfe ∧
    bildungsteilzeitgeld (rechtslage ⟨2027, 1, 1⟩ {}) eva 76 = .keiner .aufgehoben := by decide

/-- Teil 3: Eva fällt unter das Übergangsrecht (vereinbart 20. 2. 2025, Maßnahme ab 1. 5. 2025) und
    bekommt 11,40 Euro täglich (Grundbetrag). -/
theorem eva_uebergangsrecht :
    rechtslage ⟨2025, 5, 1⟩ { vereinbart := some ⟨2025, 2, 20⟩, massnahmeBeginn := some ⟨2025, 5, 1⟩ }
      = .uebergangsrecht ∧
    bildungsteilzeitgeld
      (rechtslage ⟨2025, 5, 1⟩ { vereinbart := some ⟨2025, 2, 20⟩, massnahmeBeginn := some ⟨2025, 5, 1⟩ })
      eva 76 = .gebuehrt 1140 := by decide

/-- Teil 3: Jonas vereinbarte am 10. 3. 2025, die Maßnahme begann am 1. April 2025: kein
    Übergangsrecht, also kein Bildungsteilzeitgeld nach § 26a AlVG (möglich bleibt nur die
    Weiterbildungsbeihilfe nach § 37e AMSG als Ermessensleistung). -/
theorem jonas_nur_beihilfe :
    rechtslage ⟨2025, 4, 1⟩ { vereinbart := some ⟨2025, 3, 10⟩, massnahmeBeginn := some ⟨2025, 4, 1⟩ }
      = .nurBeihilfe ∧
    bildungsteilzeitgeld
      (rechtslage ⟨2025, 4, 1⟩ { vereinbart := some ⟨2025, 3, 10⟩, massnahmeBeginn := some ⟨2025, 4, 1⟩ })
      eva 76 = .keiner .aufgehoben := by decide

/-- Teil 4: 15 statt 25 Stunden sind mehr als die Hälfte der Normalarbeitszeit. -/
theorem variante_zu_weit :
    teilzeit vereinbarung { vorher := 400, nachher := 150 } true = .herabsetzungZuGross := by decide

/-- Teil 4: Bildungskarenz von drei Monaten ist arbeitsrechtlich möglich, aber ohne Weiterbildungsgeld
    (Anwartschaft vorhanden, trotzdem kein Weiterbildungsgeld nach § 26 AlVG; gefördert werden kann nur
    mit der Weiterbildungsbeihilfe nach § 37e AMSG). -/
theorem variante_karenz :
    karenz { dauer := 3, arbeitsverhaeltnis := 48 } = .zulaessig ∧
    weiterbildungsgeld (rechtslage ⟨2027, 1, 1⟩ {})
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 48 } 3000
      = .keiner .aufgehoben := by decide

/-- Teil 5: Nach zwölf Monaten Teilzeit wäre eine Karenz von höchstens sechs Monaten möglich (§ 11a
    Abs 3). -/
theorem wechsel_nach_einem_jahr :
    wechselTeilzeitZuKarenz 12 6 = true ∧ wechselTeilzeitZuKarenz 12 7 = false := by decide

/-- Teil 6: Bei Teilzeit auf 25 von 40 Stunden (625 Promille) im ganzen Jahr 2027 sind aus 4 800 Euro
    Sonderzahlungen 3 000 Euro (§ 11a Abs 4). -/
theorem sonderzahlung_katharina : sonderzahlung 480000 0 12 625 = 300000 := by decide

/-- Teil 2: Die Weiterbildungsbeihilfe (§ 37e AMSG) scheitert bei zwölf Wochenstunden Lehrgang an
    Abs 3. -/
theorem katharina_beihilfe_kurs_zu_klein :
    AMSG.Weiterbildungsbeihilfe.pruefe
      { wochenstunden := 12, monateBeschaeftigt := 48, bruttoMonat := 400000, hbgMonat := 900000,
        karenz := false }
      = .nichtMoeglich .kursZuKlein := by decide

/-- Teil 2 (Variante): Mit 20 Wochenstunden, 48 Monaten Beschäftigung und Bildungsberatung (Entgelt
    unter der Hälfte der Höchstbeitragsgrundlage, Zahlen angenommen) ist die Beihilfe möglich; mehr
    sagt das Modell nicht (Kann-Leistung, Ermessen des AMS). Ohne Bildungsberatung nicht. -/
theorem katharina_beihilfe_variante :
    AMSG.Weiterbildungsbeihilfe.pruefe
      { wochenstunden := 20, monateBeschaeftigt := 48, bruttoMonat := 400000, hbgMonat := 900000,
        bildungsberatung := true, karenz := false } = .moeglich ∧
    AMSG.Weiterbildungsbeihilfe.pruefe
      { wochenstunden := 20, monateBeschaeftigt := 48, bruttoMonat := 400000, hbgMonat := 900000,
        karenz := false } = .nichtMoeglich .bildungsberatungFehlt := by decide

/-- Teil 1: Die Vereinbarung wird frühestens am Tag nach der Zustellung der Zuerkennung wirksam
    (§ 11 Abs 1 Satz 6, § 11a Abs 1 letzter Satz AVRAG). Wird sie am Tag 100 zugestellt, geht der Beginn
    am Tag 101, nicht am Tag 100. -/
theorem wirksam_nach_zuerkennung :
    beginnMoeglich 100 101 = true ∧ beginnMoeglich 100 100 = false := by decide

end AustrianLawLean.Faelle.Bildungsteilzeit
