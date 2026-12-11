import AustrianLawLean.AUeG.Begriff
import AustrianLawLean.AUeG.Entgelt
import AustrianLawLean.AUeG.Vereinbarung
import AustrianLawLean.AUeG.Pflichten
import AustrianLawLean.AUeG.Haftung
import AustrianLawLean.AUeG.Grenzueberschreitend
import AustrianLawLean.EFZG.Krankenstand

/-!
# Fall 2.8: Lena, die Leiharbeiterin in der Metallwerkstatt

## Sachverhalt

Lena ist Arbeiterin bei der Zeitarbeit GmbH (Überlasserin), seit sechs Monaten (also im ersten
Dienstjahr), und war zuletzt fünf Monate lang an die Metallbau Huber GmbH (Beschäftigerin) überlassen. Der Kollektivvertrag der Überlasserin sieht für
ihre Tätigkeit 15,20 Euro je Stunde vor; im Kollektivvertrag der Beschäftigerin gilt für vergleichbare
Arbeitnehmer ein Mindestlohn von 18,50 Euro. Lena bekommt 16,50 Euro je Stunde. Im Dienstzettel fehlen
die Angaben zu Grundlohn (Z 9) und zur vereinbarten Probezeit (Z 14); eine Probezeit ist vereinbart.
Wegen Auftragsmangel kann die Beschäftigerin sie an einzelnen Tagen nicht einsetzen (vereinbart sind
30 Wochenstunden, in den letzten 13 Wochen waren es überwiegend 38). Das Ende dieser Überlassung hat
die Überlasserin Lena 10 Tage vorher mitgeteilt. Später erkrankt Lena neun Wochen.
Die Überlasserin wird zahlungsunfähig: offen sind 2450 Euro Entgelt und 900 Euro Sozialversicherungsbeiträge,
das Insolvenz-Entgelt deckt 1800 Euro. Ein Subunternehmer „Montage KG“ schickt außerdem Leute auf
Werkvertrag in die Werkstatt; sie arbeiten mit Huber-Werkzeug nach Anweisung der Huber-Meister und
haften nicht für den Erfolg.

Wie viel Lohn steht Lena zu? Was fehlt im Dienstzettel, war die Mitteilung vom Ende rechtzeitig? Was
bekommt sie an Auftragsmangel-Tagen? Wer zahlt im Krankenstand und wie viel? Wofür haftet die Beschäftigerin bei der
Insolvenz der Überlasserin? Und ist die „Montage KG“ ein Werkunternehmer?

## Was der Fall zeigt

* **Das höhere Mindestentgelt gewinnt:** Während der Überlassung zählt das Größere aus 15,20 Euro
  (Überlasserin) und 18,50 Euro (Beschäftigerin); 16,50 Euro sind zu wenig, 18,50 Euro genügen
  (`lena_entgelt`, `AUeG.Entgelt.mindestentgelt`, RS0050789).
* **Dienstzettel und Mitteilung:** Es fehlen Z 9 und Z 14; die Mitteilung vom Ende der Überlassung
  10 Tage vorher ist zu spät, denn bei einer Überlassung ab drei Monaten sind 14 Tage vorgeschrieben
  (`lena_dienstzettel`).
* **Auftragsmangel:** In den ersten 14 Tagen gebührt der Durchschnitt der letzten 13 Wochen (38 Stunden),
  danach die vereinbarte Arbeitszeit (30 Stunden) (`lena_auftragsmangel`, § 10 Abs 2).
* **Krankenstand beim Überlasser:** Vertragspartnerin und damit Arbeitgeberin für Entgelt ist die
  Überlasserin; ihr Anspruch auf Entgeltfortzahlung folgt dem EFZG (acht Wochen voll ab dem
  vollendeten ersten Dienstjahr, davor sechs; die neunte Woche in beiden Fällen halb)
  (`lena_krankenstand`).
  Der Beschäftiger ist nur für Arbeitnehmerschutz und Fürsorge zusätzlich Arbeitgeber.
* **Bürgenhaftung:** Von 3350 Euro Hauptschuld deckt das Insolvenz-Entgelt 1800 Euro; für 1550 Euro
  bleibt die Beschäftigerin als Bürge haftbar (`lena_haftung`, § 14 Abs 3 nur „soweit“).
* **Werkvertrag zum Schein:** Bei der „Montage KG“ trifft § 4 Abs 2 Z 2, 3 und 4 zu: Arbeitskräfte-
  überlassung, die Beschäftigerin wäre Beschäftigerin mit allen Folgen (`montage_kg`).
* **Variante:** Eine Überlassung innerhalb des EWR braucht keine Bewilligung nach § 16; eine nach
  Österreich aus einem Drittstaat nur mit Bewilligung, und nicht bei einem Verstoß der Beschäftigerin
  gegen das AÜG (`variante_ausland`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
AÜG § 3 (`NOR12103808`), § 4 (`NOR12103809`), § 6 (`NOR40029988`), § 10 (`NOR40235198`), § 11
(`NOR40260828`), § 12 (`NOR40142951`), § 14 (`NOR40142954`), § 15 (`NOR40142955`), § 16
(`NOR12103821`), § 16a (`NOR12117647`); zum Krankenstand siehe `EFZG.Krankenstand`.

## Nicht modelliert

* Die tatsächlichen Kollektivvertragslöhne (die 15,20 und 18,50 Euro sind erfundene Parameter, es gibt
  keinen Kollektivvertrag im RIS), die Beurteilung der Vergleichbarkeit nach § 10 Abs 4, Höhe des
  Entgelts im Krankenstand (Wochenentgelt), Insolvenz-Entgelt nach dem IESG im Einzelnen, Rückgriff des
  Bürgen, Verwaltungsstrafen (§ 22 AÜG), Sachverhaltsfragen bei der „Montage KG“.
* Dass im Beispiel eine Probezeit nach RS0029094 zulässig vereinbart sein kann.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Leiharbeit

open AUeG EFZG

/-- Teil 1: Mindestentgelt 1850 Cent je Stunde (Beschäftigerin vor Überlasserin). 1650 Cent sind zu
    wenig, 1850 genügen. Ohne Kollektivvertrag der Beschäftigerin bliebe es beim Grundentgelt. -/
theorem lena_entgelt :
    Entgelt.mindestentgelt 1520 (some 1850) = 1850 ∧
    Entgelt.entgeltAngemessen 1650 1520 (some 1850) = false ∧
    Entgelt.entgeltAngemessen 1850 1520 (some 1850) = true ∧
    Entgelt.mindestentgelt 1520 none = 1520 := by
  decide

/-- Teil 2: Im Dienstzettel fehlen Z 9 und Z 14 (Probezeit vereinbart, Rest vollständig). Die Mitteilung
    vom Ende nach fünf Monaten Überlassung ist mitteilungspflichtig, 10 Tage vorher ist zu spät. -/
theorem lena_dienstzettel :
    Vereinbarung.fehlende { probezeitVereinbart := true } (fun z => z != 9 && z != 14) = [9, 14] ∧
    Vereinbarung.verweisungZulaessig 9 true = false ∧
    Pflichten.endeMitteilungspflichtig 5 false = true ∧
    Pflichten.endeMitteilungRechtzeitig 10 = false ∧
    Pflichten.endeMitteilungRechtzeitig 14 = true := by
  decide

/-- Teil 3: Ein Tag Auftragsmangel am 5. Tag: 38 Stunden (Durchschnitt, überwiegend höher), am
    20. Tag 30 (vereinbart). -/
theorem lena_auftragsmangel :
    Entgelt.entgeltstunden 30 38 5 true false = 38 ∧
    Entgelt.entgeltstunden 30 38 20 true false = 30 := by
  decide

/-- Teil 4: Im Krankenstand: Arbeitgeberin für Entgelt und Kündigung ist die Überlasserin, für
    Arbeitnehmerschutz der Beschäftiger, für Fürsorge beide. Nach dem EFZG: Lena ist im ersten
    Dienstjahr (0 vollendete Jahre), also sechs Wochen voll, dann vier halb; die Woche 9 wird daher nur
    zur Hälfte entlohnt. Mit einem vollendeten Dienstjahr wären es acht Wochen voll und die neunte halb. -/
theorem lena_krankenstand :
    Pflichten.arbeitgeberImSinneDes .entgeltUndKuendigung = [.ueberlasser] ∧
    Pflichten.arbeitgeberImSinneDes .arbeitnehmerschutz = [.beschaeftiger] ∧
    Pflichten.arbeitgeberImSinneDes .fuersorge = [.ueberlasser, .beschaeftiger] ∧
    Krankenstand.anspruchInWoche { dienstjahre := 0 } 6 = .voll ∧
    Krankenstand.anspruchInWoche { dienstjahre := 0 } 9 = .halb ∧
    Krankenstand.anspruchInWoche { dienstjahre := 1 } 8 = .voll ∧
    Krankenstand.anspruchInWoche { dienstjahre := 1 } 9 = .halb := by
  decide

/-- Teil 5: Hauptschuld 3350 Euro; Insolvenz-Entgelt deckt 1800 Euro; es bleiben 1550 Euro, für die
    die Beschäftigerin als Bürge haftet. Hätte sie der Überlasserin nachweislich schon bezahlt, wäre
    sie nur Ausfallsbürgin. -/
theorem lena_haftung :
    Haftung.hauptschuld ⟨245000, 90000⟩ = 335000 ∧
    Haftung.haftungsbetrag ⟨245000, 90000⟩ 0 false 180000 = 155000 ∧
    Haftung.artDerHaftung false = .buerge ∧
    Haftung.artDerHaftung true = .ausfallsbuerge := by
  decide

/-- Teil 6: Die „Montage KG“ arbeitet mit Huber-Werkzeug (Z 2), ist eingegliedert und untersteht der
    Aufsicht (Z 3) und haftet nicht für den Erfolg (Z 4), stellt aber ein eigenes Werk her: Z 2, 3 und
    4 treffen zu, es ist Arbeitskräfteüberlassung. -/
theorem montage_kg :
    Begriff.beurteilung ⟨true, false, true, false⟩ = .ueberlassung [2, 3, 4] := by
  decide

/-- Variante: Innerhalb des EWR ist § 16 nicht anzuwenden (keine Bewilligung nach § 16 nötig, ob sonst
    zulässig, sagt § 16 nicht); in einen Drittstaat ohne Verordnung wäre sie ohne Bewilligung nicht zulässig; aus dem Drittstaat nach
    Österreich nur mit Bewilligung, und nicht bei einem Verstoß gegen das AÜG. **Annahme:** Im vierten Satz steht die Wertung der Z 3
    (erhebliche Verletzung) auf `nein`; sie ist dort ohne Belang, denn der Verstoß nach Z 1 schließt allein aus (feststehend schlägt offen).
    Im letzten Satz bleibt sie `offen` (und kein anderer Grund steht fest): Das Ergebnis ist `ausschlussOffen`, nicht `erteilbar`. -/
theorem variante_ausland :
    Grenzueberschreitend.pruefe16 { richtung := .insAusland, innerhalbEwr := true } = .nichtAnwendbar ∧
    Grenzueberschreitend.pruefe16 { richtung := .insAusland } = .unzulaessig ∧
    Grenzueberschreitend.pruefe16 { richtung := .insInland } = .unzulaessig ∧
    Grenzueberschreitend.pruefeBewilligung ⟨true, true, true, true, false, .nein⟩ = .ausgeschlossen ∧
    Grenzueberschreitend.pruefeBewilligung ⟨true, true, true, false, false, .offen⟩ = .ausschlussOffen := by
  decide

end AustrianLawLean.Faelle.Leiharbeit
