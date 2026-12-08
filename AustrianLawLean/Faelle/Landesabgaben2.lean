import AustrianLawLean.LandesAbg.JagdFischerei
import AustrianLawLean.LandesAbg.Verwaltungsabgaben
import AustrianLawLean.LandesAbg.Dienstgeberabgabe

/-!
# Fall: Jagd- und Fischerkarte im Burgenland, Verwaltungsabgabe und Dienstgeberabgabe in Wien

**Der Fall ist erfunden.** Alle Zahlen, Orte und Personen sind für den Fall angenommen, es sind keine Daten einer Person oder eines Unternehmens. Der Fall ist **kein Praxisfall**: Er stützt sich nicht auf eine Entscheidung mit Zahlen
(zur Wiener Dienstgeberabgabe wurde kein Rechtssatz mit durchgerechnetem Betrag gefunden).

## Sachverhalt

Teil A (Burgenland, Kalenderjahr 2027): Eine Person löst eine Jahresjagdkarte und eine Jahresfischereikarte. Ihre Gastfreundin jagt einen Tag lang als Gast (Tagesjagdkarte).

Teil B (Wien): Ein Unternehmen beantragt bei der Gemeinde Wien eine Bewilligung (Verleihung einer Berechtigung nach dem Tarif des Wiener Verwaltungsabgabengesetzes 1985 und der Verordnung, angenommen: Tarifpost 1) und eine Bescheinigung (Tarifpost 3).
Das Unternehmen beschäftigt in Wien sechs Dienstnehmer (alle angefangenen Wochen im Jahr 2027 abgabepflichtig, soweit nicht befreit):
A 30 Jahre, 40 Stunden, 52 Wochen; B 58 Jahre, 52 Wochen; C Lehrling, 52 Wochen; D 8 Stunden in der Woche, 52 Wochen; E mit Beschäftigungsort außerhalb Wiens, 52 Wochen; F 25 Jahre, 20 Stunden, 26 Wochen.

## Was der Fall zeigt

* **Burgenland, Jagdkartenabgabe und Fischereikartenabgabe:** Der Grundbetrag der Gesetze ist 57,40 Euro (Jagdkarte) und 25,00 Euro (Fischereikarte), die Verordnungen setzen für 2027 79,90 Euro und 26,10 Euro fest;
  die Tagesjagdkarte kostet 25,10 Euro (`fall_a_betraege`). Zusammen 106,00 Euro für die Person und 25,10 Euro für die Gästin (`fall_a_summe`).
* **Verwaltungsabgabe in Wien:** 11,00 Euro für die Bewilligung und 5,00 Euro für die Bescheinigung, zusammen 16,00 Euro; beide liegen im Höchstbetrag von 4.000 Euro (`fall_b_verwaltungsabgabe`).
* **Wiener Dienstgeberabgabe:** Abgabepflichtig sind nur A (104 Euro) und F (52 Euro): B ist über 55 Jahre alt, C ist Lehrling, D arbeitet höchstens zehn Stunden, E hat den Beschäftigungsort nicht in Wien. Zusammen 156 Euro (`fall_b_dienstgeberabgabe`).
  Eine Rückerstattung nach § 7 steht dem Unternehmen nicht zu (Entgelt weit über 218,02 Euro im Monat, `fall_b_rueckerstattung`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026 und Kundmachungen im Landesgesetzblatt bis zu diesem Tag (die gelesenen Gesetze sind ab 1. Jänner 2027 gleich; die burgenländischen Verordnungen für 2027 sind kundgemacht).
Der Wortlaut steht in den importierten Modulen `LandesAbg.JagdFischerei` (Burgenländisches Jagdgesetz 2017, Burgenländisches Fischereigesetz 2022, Verordnungen für 2027), `LandesAbg.Verwaltungsabgaben` (Wiener Verwaltungsabgabengesetz 1985)
und `LandesAbg.Dienstgeberabgabe` (Wiener Dienstgeberabgabegesetz).

## Nicht modelliert

* Die Zusatzbeträge (etwa Jagdprüfungs- und Verbandsbeiträge), die Entstehung der Verwaltungsabgabe und weitere Tarifposten, die Bestimmung des Beschäftigungsorts, Fälligkeit (15. des Folgemonats) und Erklärung (31. März) der Dienstgeberabgabe, Haftung.
* Kein Praxisfall angelegt: Sachverhalt und Zahlen dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Landesabgaben2

open LandesAbg

/-- **Frage:** Was kosten Jagdkarte, Fischereikarte und Tagesjagdkarte im Burgenland 2027? **Antwort:** 79,90 Euro, 26,10 Euro und 25,10 Euro (Grundbeträge des Gesetzes: 57,40 und 25,00 Euro). -/
theorem fall_a_betraege :
    JagdFischerei.jagdkartenabgabe .burgenland 2027 .geltend .jahreskarte = .cent 7990 ∧
    JagdFischerei.fischkartenabgabe .burgenland 2027 .geltend .jahreskarte = .cent 2610 ∧
    JagdFischerei.jagdkartenabgabe .burgenland 2027 .geltend .gastKurz = .cent 2510 ∧
    JagdFischerei.jagdkartenabgabe .burgenland 2026 .grundbetrag .jahreskarte = .cent 5740 ∧
    JagdFischerei.fischkartenabgabe .burgenland 2026 .grundbetrag .jahreskarte = .cent 2500 := by decide

/-- **Frage:** Was zahlen die Person und ihre Gästin zusammen? **Antwort:** 106,00 Euro die Person (79,90 und 26,10 Euro) und 25,10 Euro die Gästin. -/
theorem fall_a_summe :
    7990 + 2610 = 10600 ∧ 10600 + 2510 = 13110 := by decide

/-- **Frage:** Was kostet die Verwaltungsabgabe für Bewilligung und Bescheinigung in Wien, und liegt sie im Höchstbetrag? **Antwort:** 11,00 und 5,00 Euro, zusammen 16,00 Euro; der Höchstbetrag im Einzelfall ist 4.000 Euro. -/
theorem fall_b_verwaltungsabgabe :
    Verwaltungsabgaben.tarifbetrag .wien .gemeinde .stichtag2026 .berechtigung = .cent 1100 ∧
    Verwaltungsabgaben.tarifbetrag .wien .gemeinde .stichtag2026 .bescheinigung = .cent 500 ∧
    1100 + 500 = 1600 ∧
    Verwaltungsabgaben.hoechstbetrag .wien .stichtag2026 .geltend = .cent 400000 ∧
    Verwaltungsabgaben.imRahmen .wien .gemeinde .stichtag2026 .berechtigung = true := by decide

/-- **Frage:** Was beträgt die Wiener Dienstgeberabgabe des Unternehmens für 2027? **Antwort:** 156 Euro: A 104 Euro und F 52 Euro; B, C, D und E sind befreit oder haben den Beschäftigungsort nicht in Wien. -/
theorem fall_b_dienstgeberabgabe :
    Dienstgeberabgabe.abgabeBetrieb ⟨false, false⟩
      [ (⟨true, 30, 2400, false, false, false⟩, 52)
      , (⟨true, 58, 2400, false, false, false⟩, 52)
      , (⟨true, 30, 2400, true, false, false⟩, 52)
      , (⟨true, 30, 480, false, false, false⟩, 52)
      , (⟨false, 30, 2400, false, false, false⟩, 52)
      , (⟨true, 25, 1200, false, false, false⟩, 26) ] = 15600 := by decide

/-- **Frage:** Kann sich das Unternehmen die Abgabe nach § 7 rückerstatten lassen? **Antwort:** Nein: Voraussetzung ist ein Entgelt unter 218,02 Euro im Monat; schon A verdient im Beispiel (angenommen) 3.000 Euro im Monat. -/
theorem fall_b_rueckerstattung :
    Dienstgeberabgabe.rueckerstattung 300000 3600000 false 0 = false := by decide

end AustrianLawLean.Faelle.Landesabgaben2
