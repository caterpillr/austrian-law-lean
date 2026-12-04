import AustrianLawLean.NAG.Titel
import AustrianLawLean.NAG.Voraussetzungen
import AustrianLawLean.NAG.RWRKarte
import AustrianLawLean.NAG.DauerFamilie
import AustrianLawLean.AuslBG.Punkte
import AustrianLawLean.StbG.Lebensunterhalt

/-!
# Fall 7.5: Eine Elektrikerin zieht nach Österreich

## Sachverhalt

Amira, 33, Staatsangehörige eines Drittstaats, ist Elektrikerin (Lehrabschluss, vier Jahre
Berufserfahrung im Ausland, also acht Halbjahre). Sie spricht Deutsch auf B1 und Englisch auf A2. Ein
Elektrobetrieb in Österreich bietet ihr eine auf 18 Monate befristete Stelle als Elektrotechnikerin an, mit
3 000 Euro brutto im Monat; der Kollektivvertrag verlangt 2 800 Euro, 100 Euro sind betriebsübliche
Überzahlung (die Zahlen sind für den Fall angenommen, keine Daten eines Kollektivvertrags). Der Beruf steht,
so die Annahme, in der Fachkräfteverordnung als Mangelberuf. Amira will mit ihrem Mann Karim und dem
gemeinsamen Sohn nach Österreich ziehen. Sie verdient netto 2 400 Euro im Monat; Miete und Kreditrate
betragen 600 Euro. Karim würde 700 Euro netto dazuverdienen.

Wird Amira als Fachkraft zugelassen? Welche Karte bekommt sie, für wie lange? Kann sie nach zwei Jahren die
„Rot-Weiß-Rot – Karte plus“ haben? Kommen Karim und der Sohn nach, und was müssen sie nachweisen? Was passiert,
wenn sie ihren Verlängerungsantrag nach Ablauf stellt, weil sie im Spital lag? Und wann bekommt sie
„Daueraufenthalt – EU“?

## Was der Fall zeigt

Der Fall führt durch das AuslBG (Punkte, Entgelt) und das NAG (Titel, Voraussetzungen, Karte, Familie,
Dauer).

* **Anlage B:** 30 Punkte für die Berufsausbildung im Mangelberuf, 8 für acht Halbjahre Erfahrung, 15 und 5
  für Deutsch B1 und Englisch A2, 10 fürs Alter (bis 40): 68 Punkte, gefordert sind 55. Mit dem
  Mindestentgelt zuzüglich Überzahlung (2 900 Euro) ist sie zugelassen; mit 2 899,99 Euro scheitert es am
  Entgelt (`amira_fachkraft`). Sprachen entscheiden: Mit nur Deutsch A1 wären es 53 Punkte, mit Deutsch A2
  ohne Englisch 58 (`amira_sprachen`).
* **Karte:** Die „Rot-Weiß-Rot – Karte“ gibt es auch ohne Nachweis von Unterkunft und Unterhalt (§ 41 NAG
  nimmt § 11 Abs 2 Z 2 und 4 aus). Bei 18 Monaten Vertrag gilt sie 21 Monate (`amira_karte`).
* **Karte plus:** Die „Rot-Weiß-Rot – Karte plus“ verlangt zwei Jahre Vorbesitz; mit 21 Monaten ist Amira
  zu früh, und erst nach der Verlängerung der Karte um weitere Zeit und der Mitteilung des AMS (§ 20e AuslBG)
  kann die Karte plus erteilt werden (`amira_karte_plus`).
* **Verlängerung nach Ablauf:** Stellt sie den Antrag nach Ablauf, gilt er nur dann als Verlängerungsantrag,
  wenn das Hindernis (Spitalsaufenthalt) glaubhaft gemacht und der Antrag binnen zwei Wochen nach Wegfall
  gestellt wird; sonst ist es ein Erstantrag (`amira_verlaengerung`).
* **Familie:** Für Karim und den Sohn gibt es die Karte plus ohne Quotenplatz, weil Amira die Karte nach
  § 41 hat (§ 46 Abs 1 Z 1); die Geltungsdauer folgt der von Amiras Karte (§ 46 Abs 1a). Die Familie muss
  aber Unterkunft und Unterhalt nach § 11 Abs 2 Z 2 und 4 nachweisen: Der Richtsatz 2026 für ein Ehepaar mit
  einem Kind ist 2 266 Euro; mit Amiras 2 400 Euro netto abzüglich 600 Euro Aufwendungen (1 800 Euro) reicht es
  nicht, mit Karims 700 Euro schon (2 500 Euro) (`karim_nachzug`).
* **Daueraufenthalt:** Nach fünf Jahren Niederlassung und Modul 2 kann „Daueraufenthalt – EU“ erteilt werden,
  wenn sie nicht länger als zehn Monate insgesamt und nicht länger als sechs Monate am Stück im Ausland war:
  Mit neun und fünf Monaten geht es, mit elf Monaten insgesamt bricht die Frist ab (`amira_daueraufenthalt`).
* **Vergleich mit der Einbürgerung (Fall 7.1):** Der Richtsatz für den Unterhalt nach § 11 Abs 5 NAG ist der
  des Entscheidungsjahres (2026: 1 308,39 Euro für Alleinstehende), die Einbürgerung nach § 10 Abs 5 StbG
  verlangt dagegen nur den Durchschnitt der Richtsätze der letzten drei Jahre, und der ist niedriger
  (`nag_richtsatz_hoeher_als_stbg_durchschnitt`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: NAG
§ 8 (`NOR40277972`), § 11 (`NOR40239020`), § 20 (`NOR40277977`), § 24 (`NOR40277983`), § 41
(`NOR40277992`), § 41a (`NOR40277993`), § 45 (`NOR40277996`), § 46 (`NOR40277997`); AuslBG § 12a
(`NOR40257948`), § 12b (`NOR40245602`), Anlage B (`NOR40252045`); StbG § 10 (`NOR40278073`, siehe
`StbG/Lebensunterhalt.lean`); ASVG § 293 (`NOR40270820`).

## Nicht modelliert

* Ob der Beruf wirklich in der Fachkräfteverordnung steht und ob die Berufsausbildung einschlägig ist
  (Annahme), die Prüfung des § 4 Abs 1 AuslBG (Annahme: erfüllt), Verfahren und Fristen (§ 20d AuslBG, § 41
  Abs 3 NAG), die Mitteilung nach § 20e AuslBG für die Karte plus (Annahme: liegt vor).
* Die Quote (Niederlassungsverordnung), die Unterhaltsmittel im Einzelnen (Sparguthaben, Haftungserklärung),
  Modul 1 und 2 der Integrationsvereinbarung im Einzelnen (Annahme: erfüllt), Fingerabdruck, Visum,
  Gesundheitszeugnis, die Fremdenpolizei (FPG).
* Der Einbürgerungsweg (StbG) selbst: siehe Fall 7.1.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Elektrikerin

open NAG AuslBG.Punkte

/-- Amira nach Anlage B: Berufsausbildung, acht Halbjahre Erfahrung im Ausland, Deutsch B1,
    Englisch A2, 33 Jahre. -/
def amira : ProfilB :=
  { berufsausbildung := true, erfahrung := { ausland := 8 },
    sprachen := { deutsch := .b1, englisch := .a2 }, alter := 33 }

/-- Teil 1: 68 Punkte; mit 3 000 Euro (Mindestentgelt 2 800 plus Überzahlung 100) zugelassen; mit
    2 899,99 Euro am Entgelt gescheitert. -/
theorem amira_fachkraft :
    punkteB amira = 68 ∧ mindestpunkteB = 55 ∧
    zulassungFachkraft amira true true 300000 280000 10000 true = .zugelassen ∧
    zulassungFachkraft amira true true 289999 280000 10000 true = .abgelehnt .entgeltZuNiedrig := by
  decide

/-- Teil 1, Variante: Nur Deutsch A1 gäbe 53 Punkte (abgelehnt), Deutsch A2 ohne Englisch 58
    (zugelassen). -/
theorem amira_sprachen :
    punkteB { amira with sprachen := { deutsch := .a1 } } = 53 ∧
    zulassungFachkraft { amira with sprachen := { deutsch := .a1 } } true true 300000 280000 10000 true
      = .abgelehnt .punkteFehlen ∧
    punkteB { amira with sprachen := { deutsch := .a2 } } = 58 ∧
    zulassungFachkraft { amira with sprachen := { deutsch := .a2 } } true true 300000 280000 10000 true
      = .zugelassen := by
  decide

/-- Teil 2: Die „Rot-Weiß-Rot – Karte“ (Mitteilung nach § 20d Abs 1 Z 2 AuslBG) wird ohne Nachweis von
    Unterkunft und Unterhalt erteilt, für 18 Monate Vertrag plus drei Monate: 21 Monate. -/
theorem amira_karte :
    RWRKarte.kartePruefen (some .mitteilungZ1) {} ⟨true, false, true, false, true, true, true⟩ false
      (some 18) = .kannErteilt 21 := by
  decide

/-- Teil 3: Mit 21 Monaten Vorbesitz ist es für die Karte plus zu früh; mit 24 Monaten (nach der
    Verlängerung) und Mitteilung geht es. -/
theorem amira_karte_plus :
    RWRKarte.plusPruefen .nachKarte 21 true .erteilbar = .fehltBesitzzeit ∧
    RWRKarte.plusPruefen .nachKarte 24 true .erteilbar = .kannErteilt := by
  decide

/-- Teil 4: Antrag nach Ablauf: mit glaubhaftem Hindernis binnen zwei Wochen ein Verlängerungsantrag
    (rechtmäßiger Aufenthalt bis zur Entscheidung), sonst ein Erstantrag. -/
theorem amira_verlaengerung :
    Titel.antragsart .nachAblauf true true = .verlaengerung ∧
    Titel.rechtmaessigImVerfahren (Titel.antragsart .nachAblauf true true) = some true ∧
    Titel.antragsart .nachAblauf false true = .erstantrag ∧
    Titel.antragsart .rechtzeitig false false = .verlaengerung := by
  decide

/-- Die allgemeinen Voraussetzungen der Familie (Unterkunft angenommen), bei denen der Unterhalt
    nach § 11 Abs 5 NAG mit dem Richtsatz für ein Ehepaar mit einem Kind (2026: 2 266,00 Euro) geprüft
    wird; Einkünfte und Aufwendungen in Cent pro Monat. -/
def teil1Familie (einkuenfte aufwendungen : Nat) : Voraussetzungen.Ergebnis :=
  Voraussetzungen.pruefen {}
    ⟨true, true, true,
     Voraussetzungen.unterhaltGesichert
       (Voraussetzungen.richtsatz { mitEhegatte := true, kinder := 1 }) einkuenfte aufwendungen 0,
     true, true, true⟩ false

/-- Teil 5: Richtsatz 226 600 Cent; Amiras 2 400 Euro netto minus 600 Euro reichen nicht, mit Karims
    700 Euro schon. Mit der Karte plus ohne Quotenplatz und Geltungsdauer wie Amiras Karte. -/
theorem karim_nachzug :
    Voraussetzungen.richtsatz { mitEhegatte := true, kinder := 1 } = 226600 ∧
    teil1Familie 240000 60000 = .voraussetzungFehlt ∧
    DauerFamilie.familiePruefen .rwrKarte true false (teil1Familie 240000 60000) = .allgemeinNein ∧
    teil1Familie 310000 60000 = .erteilbar ∧
    DauerFamilie.familiePruefen .rwrKarte true false (teil1Familie 310000 60000) = .istZuErteilen ∧
    DauerFamilie.geltung .rwrKarte = .wieZusammenfuehrender := by
  decide

/-- Teil 6: Neun Monate insgesamt, fünf am Stück: Frist nicht durchbrochen, Daueraufenthalt kann
    erteilt werden; bei elf Monaten insgesamt ist die Frist durchbrochen. -/
theorem amira_daueraufenthalt :
    DauerFamilie.durchbrochen { gesamtMonate := 9, laengsteMonate := 5 } = false ∧
    DauerFamilie.daueraufenthaltPruefen .erteilbar { gesamtMonate := 9, laengsteMonate := 5 }
      { niederlassung := 60 } true false = .kannErteilt ∧
    DauerFamilie.daueraufenthaltPruefen .erteilbar { gesamtMonate := 11, laengsteMonate := 5 }
      { niederlassung := 60 } true false = .fristDurchbrochen := by
  decide

/-- Teil 7: Der Richtsatz für Alleinstehende 2026 ist höher als der Durchschnitt der Richtsätze 2024
    bis 2026, den § 10 Abs 5 StbG für die Einbürgerung verlangt (Fall 7.1): Das Dreifache des
    Richtsatzes 2026 übersteigt die Summe der drei Jahre. -/
theorem nag_richtsatz_hoeher_als_stbg_durchschnitt :
    let r := StbG.Lebensunterhalt.richtsaetze2024bis2026
    r.jahr1 + r.jahr2 + r.jahr3 < 3 * Voraussetzungen.richtsatzAlleinstehend2026 := by
  decide

end AustrianLawLean.Faelle.Elektrikerin
