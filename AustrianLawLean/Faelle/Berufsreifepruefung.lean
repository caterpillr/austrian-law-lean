import AustrianLawLean.BRPG.Zugang
import AustrianLawLean.BRPG.Pruefung

/-!
# Fall: Elektrikerin macht die Matura nach (fiktiv)

## Sachverhalt

Eine Elektrikerin (Person A) ist am 20. Mai 2007 geboren, hat im Juni 2025 die Lehrabschlussprüfung bestanden und ist
ohne Reifeprüfung. Am 12. Jänner 2026 wird sie an einer höheren Schule zur Berufsreifeprüfung zugelassen. Am
9. März 2026 tritt sie zur Mathematikklausur an und wird mit „Nicht genügend“ beurteilt, einen Antrag auf
Kompensationsprüfung stellt sie nicht. Deutsch legt sie mit „Gut“ ab, in der Fremdsprache wird ihr eine
Abschlussprüfung an einem anerkannten Vorbereitungslehrgang anerkannt. Die Mathematikklausur will sie so früh wie
möglich wiederholen, danach noch den Fachbereich ablegen, und zwar als letzte Teilprüfung.

Wann kann sie die Mathematikklausur wiederholen? Wann darf sie frühestens zur letzten Teilprüfung antreten? Welche
Vorschriften gelten für ihre Prüfungen, wenn sie erst im Jahr 2031 fertig wird? Und ist die Berufsreifeprüfung dann
bestanden?

## Was der Fall zeigt

* **Zugang (`fall_zugang`):** Mit der Lehrabschlussprüfung hat sie den Zugang nach § 1 Abs 1 Z 1 BRPG; weil sie
  ohne Reifeprüfung ist, ist der Zugang `ja`.
* **Die Mathematikklausur nach zwei Monaten wiederholen (`fall_wiederholung`):** Die negative Beurteilung am
  9. März 2026 lässt das Fristende am 9. Mai 2026 eintreten, die Wiederholung ist ab 10. Mai 2026 möglich, am 9. Mai
  noch nicht (Lesart des Moduls: Ausgangstag ist der Tag der negativen Beurteilung).
* **Die letzte Teilprüfung erst ab dem 19. Geburtstag (`fall_letzte`):** Den Fachbereich darf sie am 19. Mai 2026
  noch nicht antreten, am 20. Mai 2026, ihrem 19. Geburtstag, schon (Konvention des Repositories für „Vollendung des
  19. Lebensjahres“). Die frühere Teilprüfung Mathematik war zulässig, weil sie nicht die letzte war (`fall_mathe`).
* **Vorschriften (`fall_vorschriften`):** Am 12. Jänner 2031, fünf Jahre nach der Zulassung, gelten noch die
  Vorschriften zum Zeitpunkt der Zulassung, am 13. Jänner 2031 die jeweils geltenden.
* **Gesamtbeurteilung (`fall_gesamt`):** Solange die Mathematikklausur wiederholbar ist, läuft die Prüfung;
  mit allen vier positiv beurteilten oder anerkannten Teilprüfungen ist sie bestanden.

## Verwendete Normen

§§ 1, 4 Abs 3, 6 Abs 1a, 7 Abs 4, 8b, 9 Berufsreifeprüfungsgesetz; §§ 902, 903 ABGB (über
`Grundlagen/Lebensalter.lean` und `Grundlagen/Datum.lean`).

## Nicht modelliert

Die Prüfungstermine der zentralen Klausuren (§ 6 Abs 1), die Kosten (§ 11), das Zeugnis (§ 9a), ob der Fachbereich
wirklich zum Beruf passt und wie die Noten zustande kommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Berufsreifepruefung

open AustrianLawLean.BRPG
open AustrianLawLean.Grundlagen

/-- Geburtstag von Person A. -/
def geburt : Datum := ⟨2007, 5, 20⟩

/-- Zulassung. -/
def zulassung : Datum := ⟨2026, 1, 12⟩

theorem fall_zugang : Zugang.zugang true .lehrabschluss = .ja := by decide

/-- Der Antritt zur Mathematikklausur am 9. März 2026 (nicht die letzte Teilprüfung, Zugang erfüllt). -/
theorem fall_mathe :
    Zugang.antrittZulaessig (Zugang.antritt geburt ⟨2026, 3, 9⟩ true .ja 0 false) = .ja := by decide

theorem fall_wiederholung :
    Pruefung.fruehesteWiederholung ⟨2026, 3, 9⟩ = ⟨2026, 5, 10⟩ ∧
    Pruefung.wiederholungZulaessig ⟨2026, 3, 9⟩ ⟨2026, 5, 9⟩ = false ∧
    Pruefung.wiederholungZulaessig ⟨2026, 3, 9⟩ ⟨2026, 5, 10⟩ = true := by decide

theorem fall_letzte :
    Zugang.antrittZulaessig (Zugang.antritt geburt ⟨2026, 5, 19⟩ true .ja 0 true) = .nein ∧
    Zugang.antrittZulaessig (Zugang.antritt geburt ⟨2026, 5, 20⟩ true .ja 0 true) = .ja := by decide

theorem fall_vorschriften :
    Pruefung.anzuwendendeVorschriften zulassung ⟨2031, 1, 12⟩ = .beiZulassung ∧
    Pruefung.anzuwendendeVorschriften zulassung ⟨2031, 1, 13⟩ = .jeweilsGeltende := by decide

/-- Stand nach der ersten Prüfungsrunde: Deutsch „Gut“, Mathematik „Nicht genügend“ (ein Fehlversuch), Fremdsprache
    anerkannt, Fachbereich noch offen. -/
def standNachRunde1 : Pruefung.Pruefungsstand :=
  ⟨⟨.beurteilt .gut, 0⟩, ⟨.beurteilt .nichtGenuegend, 1⟩, ⟨.anerkannt, 0⟩, ⟨.abzulegen, 0⟩⟩

/-- Stand am Ende: Mathematik in der Wiederholung „Genügend“, Fachbereich „Befriedigend“. -/
def standAmEnde : Pruefung.Pruefungsstand :=
  ⟨⟨.beurteilt .gut, 0⟩, ⟨.beurteilt .genuegend, 1⟩, ⟨.anerkannt, 0⟩, ⟨.beurteilt .befriedigend, 0⟩⟩

theorem fall_gesamt :
    Pruefung.gesamt standNachRunde1 = .laeuft ∧ Pruefung.gesamt standAmEnde = .bestanden := by decide

end AustrianLawLean.Faelle.Berufsreifepruefung
