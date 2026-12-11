import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.HGG.Familienunterhalt

/-!
# Fall 7.23: Einrücken mit eigener Wohnung

## Sachverhalt

Lukas hat im Jänner 2026 die Lehrabschlussprüfung bestanden und arbeitet seither als Geselle. Seit 1. März 2026 ist er
Hauptmieter einer kleinen Wohnung und dort mit Hauptwohnsitz gemeldet; Miete samt Betriebskosten 560 Euro im Monat. Sein
monatliches Nettoeinkommen betrug im Februar, März und April 2026 1 850, 1 850 und 1 900 Euro; im Jahr bekommt er dazu
Urlaubs- und Weihnachtsgeld von zusammen 5 200 Euro bei einem Monatsbezug von 2 600 Euro. Der Einberufungsbefehl zum
Grundwehrdienst wird ihm am 4. Mai 2026 zugestellt; er rückt am 6. Juli 2026 ein, der Dienst endet am 5. Jänner 2027. Am
31. Oktober 2026 meldet er sich freiwillig zu Milizübungen. Den Antrag auf Wohnkostenbeihilfe stellt er (Variante A) am
6. Oktober 2026 oder (Variante B) einen Tag später.

## Was der Fall zeigt

* **Bezüge (§§ 3, 5 HGG 2001, Verordnung BGBl. II Nr. 220/2026):** Für einen vollen Monat bekommt Lukas 625,57 Euro, für den
  Juli (26 von 31 Tagen, § 54 Abs 2) 249,93 Euro Monatsgeld und 274,74 Euro Grundvergütung (`lukas_bezuege`). Kommt er
  für die Freiwilligenprämie in Betracht (Annahme: Wertung `ja`), bekommt er sie für Oktober bis Jänner: viermal 523,42 Euro
  = 2 093,68 Euro, wenn der Rumpfmonat Jänner voll zählt, oder 1 654,68 Euro, wenn er nach § 54 Abs 2 anteilig zählt (fünf
  von 31 Tagen; offene Lesart, siehe `HGG/Bezuege.lean`). Hätte er sich am 1. November gemeldet, wäre es ein Monat weniger
  (`lukas_praemie`).
* **Bemessungsgrundlage (§§ 26, 29):** Grundbetrag ist der Durchschnitt der drei Monate vor der Einberufung (Februar bis
  April; die Wirksamkeit der Einberufung ist die Zustellung am 4. Mai, § 23 Abs 3): 1 866,67 Euro. Urlaubs- und
  Weihnachtsgeld sind zwei Monatsbezüge, mehr als eineinhalb: Zuschlag 17 vH, Bemessungsgrundlage 2 184,00 Euro, innerhalb
  der Grenzen des § 29 (`lukas_bemessungsgrundlage`).
* **Wohnkostenbeihilfe (§§ 31, 32):** Die Wohnung ist eine eigene Wohnung (Hauptmiete), gemeldet und bei der Einberufung
  schon entgeltlich bewohnt: Anspruch dem Grunde nach. Kosten 560 Euro und Grundgebührenpauschbetrag 24,66 Euro = 584,66
  Euro; die Grenze von 30 vH (655,20 Euro) greift nicht. Er bekommt 584,66 Euro im Monat (`lukas_wohnkostenbeihilfe`).
* **Ein Tag kostet 2 244,34 Euro (§ 23 Abs 2, `lukas_antrag`):** In Variante A gilt der Anspruch ab dem Antritt; für Juli
  anteilig 490,36 Euro, dann 584,66 Euro je Monat. In Variante B beginnt er erst am 1. November; Lukas verliert den Juli-Anteil
  und August bis Oktober, zusammen 2 244,34 Euro.

## Verwendete Normen

RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: HGG 2001 § 3
(`NOR40249191`), § 5 (`NOR40249193`), § 23 (`NOR40155501`), § 26 (`NOR40262482`), § 29 (`NOR40113024`), § 31
(`NOR40249194`), § 32 (`NOR40155504`), § 54 (`NOR40262484`); Verordnung BGBl. II Nr. 220/2026 (§ 1 `NOR40280188`).

## Nicht modelliert

* Ob Lukas für die Freiwilligenprämie „in Betracht“ kommt (Wertung der Behörde; im Fall angenommen), Dienstgradzulage, Einsatz.
* Ob die Beibehaltung der Wohnung „erforderlich“ ist und die Kosten „nachweislich“ entstehen (§ 31 Abs 1): angenommen.
* Das Nettoeinkommen selbst (der Fall nimmt die drei Monatsbeträge als gegeben), die Kosten der Wohnung als Nachweis und ob
  die Beibehaltung „erforderlich“ ist; der Rumpfmonat Jänner 2027 (fünf Tage) bei der Wohnkostenbeihilfe.
* Der Antrag auf den Durchschnitt von zwölf Monaten (§ 26 Abs 1 Satz 3): Er würde hier nichts ändern, weil die Grenze von
  30 vH nicht erreicht ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Einrueckung

open Grundlagen
open GehG.Bezuege (rundeKaufm)
open HGG.Bezuege
open HGG.Familienunterhalt

/-- Antritt des Grundwehrdienstes. -/
def antritt : Datum := ⟨2026, 7, 6⟩
/-- Letzter Tag des Grundwehrdienstes. -/
def ende : Datum := ⟨2027, 1, 5⟩
/-- Wirksamkeit der Einberufung: Zustellung des Einberufungsbefehls (§ 23 Abs 3 Z 1). -/
def einberufung : Datum := ⟨2026, 5, 4⟩

/-- Die Wohnung von Lukas. -/
def wohnung : Wohnung := { musterWohnung with titel := .hauptmiete }

/-- Monatsbezug 625,57 €; im Juli anteilig 249,93 € und 274,74 €. -/
theorem lukas_bezuege :
    monatsbezug feststellung2026 false .keine = 62557 ∧
    anteil feststellung2026.monatsgeld 26 31 = 24993 ∧ anteil feststellung2026.grundverguetung 26 31 = 27474 := by decide

/-- Freiwilligenprämie: bei Meldung am 31. 10. vier berührte Monate, am 1. 11. drei; 2 093,68 € mit vollem Jänner, 1 654,68 €
    mit anteiligem Jänner (offene Lesart). Annahme: Lukas kommt in Betracht. -/
theorem lukas_praemie :
    freiwilligenpraemie true .ja = .ja ∧
    praemienMonate antritt ende ⟨2026, 10, 31⟩ = 4 ∧ praemienMonate antritt ende ⟨2026, 11, 1⟩ = 3 ∧
    4 * feststellung2026.freiwilligenpraemie = 209368 ∧
    3 * feststellung2026.freiwilligenpraemie + anteil feststellung2026.freiwilligenpraemie 5 31 = 165468 := by decide

/-- Bemessungsgrundlage: Grundbetrag 1 866,67 €, Zuschlag 17 vH (zwei Monatsbezüge), 2 184,00 €; § 29 ändert nichts. -/
theorem lukas_bemessungsgrundlage :
    grundbetrag [185000, 185000, 190000] = 186667 ∧ zuschlagSatz 520000 260000 = 1700 ∧
    bemessungsgrundlageUnselbstaendig 186667 1700 = 218400 ∧
    bemessungsgrundlage feststellung2026 (some 218400) = 218400 := by decide

/-- Wohnkostenbeihilfe: Anspruch dem Grunde nach, 584,66 € im Monat (Kosten unter der Grenze von 655,20 €). -/
theorem lukas_wohnkostenbeihilfe :
    anspruch einberufung wohnung = .ja ∧
    kosten feststellung2026 56000 0 0 1 1 0 = 58466 ∧
    rundeKaufm (30 * 218400) 100 = 65520 ∧
    wohnkostenbeihilfe 218400 58466 (.ohneHaushalt 0) = 58466 := by decide

/-- Variante A: Anspruch ab 6. 7. 2026 (Juli anteilig 490,36 €); Variante B: erst ab 1. 11. 2026; der Unterschied (Juli-Anteil
    und August bis Oktober) sind 2 244,34 €. -/
theorem lukas_antrag :
    anspruchsbeginn antritt ⟨2026, 10, 6⟩ = antritt ∧
    anspruchsbeginn antritt ⟨2026, 10, 7⟩ = ⟨2026, 11, 1⟩ ∧
    anteil 58466 26 31 = 49036 ∧ anteil 58466 26 31 + 3 * 58466 = 224434 := by decide

end AustrianLawLean.Faelle.Einrueckung
