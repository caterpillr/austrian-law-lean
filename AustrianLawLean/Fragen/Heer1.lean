import AustrianLawLean.HDG.Verjaehrung
import AustrianLawLean.HDG.Strafrahmen
import AustrianLawLean.MBFG.Geldleistungen
import AustrianLawLean.MBFG.Verjaehrung

/-!
# Fragen: Bundesheer, Disziplin und Geldleistungen

Beispielfragen an die Module `HDG.Verjaehrung`, `HDG.Strafrahmen`, `MBFG.Geldleistungen` und `MBFG.Verjaehrung` (Fassung am 30. Dezember
2026). Die Antworten gelten im Modell; die Fassungsgrenzen stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heer1

open AustrianLawLean.HDG.Verjaehrung AustrianLawLean.HDG.Strafrahmen
open AustrianLawLean.MBFG.Geldleistungen AustrianLawLean.MBFG.Verjaehrung
open AustrianLawLean.Grundlagen

/-- **Frage:** Die Disziplinarbehörde in Österreich hat am 10. Jänner 2020 von einer Pflichtverletzung erfahren, die am 1. Dezember 2019
    geendet hat. Ein Einsatz läuft nicht. Kann sie das Disziplinarverfahren am 10. Juli 2020 noch fristgerecht einleiten?
    **Antwort:** Ja. Die Halbjahresfrist des § 3 Abs 1 Z 1 HDG 2014 endet am 10. Juli 2020, und die Dreijahresfrist des Z 2 läuft bis 2022. -/
theorem frage_einleitung_halbjahr :
    einleitungRechtzeitig ⟨2020, 1, 10⟩ ⟨2019, 12, 1⟩ ⟨2020, 7, 10⟩ = Grundlagen.Wertung.Wertung.ja := by
  decide

/-- **Frage:** Kann in Österreich ein Soldat im Grundwehrdienst außerhalb eines Einsatzes mit einem Ausgangsverbot von 15 Tagen bestraft werden?
    **Antwort:** Nein. Nach § 48 Abs 1 HDG 2014 ist ein Ausgangsverbot mindestens für einen Tag und höchstens für 14 Tage zu verhängen. -/
theorem frage_ausgang_fuenfzehn :
    ausgangsverbotTage .grundwehr 15 = Grundlagen.Wertung.Wertung.nein ∧ ausgangsverbotTage .grundwehr 14 = Grundlagen.Wertung.Wertung.ja := by
  decide

/-- **Frage:** In Österreich wird im Oktober 2024 gegen einen Soldaten im Grundwehrdienst außerhalb eines Einsatzes eine Geldbuße von 150 Euro verhängt, seine Bemessungsgrundlage
    beträgt 1.000 Euro. Ist das zulässig?
    **Antwort:** Ja. Nach § 47 Abs 1 HDG 2014 darf die Geldbuße höchstens 15 vH der Bemessungsgrundlage betragen. Bei 150,01 Euro wäre es nein. -/
theorem frage_geldbusse_oktober_2024 :
    geldbusseZulaessig .grundwehr ⟨2024, 10, 15⟩ 100000 15000 = Grundlagen.Wertung.Wertung.ja ∧
      geldbusseZulaessig .grundwehr ⟨2024, 10, 15⟩ 100000 15001 = Grundlagen.Wertung.Wertung.nein := by
  decide

/-- **Frage:** Wie hoch ist die Beihilfe in Österreich nach dem Militärberufsförderungsgesetz, wenn der letzte Monatsbezug 2.000 Euro war?
    **Antwort:** 1.500 Euro im Monat, das sind 75 vH nach § 6 Abs 1 MBFG 2004, solange die Berufsförderung läuft und kein entgeltliches Dienstverhältnis besteht; Erhöhungen nach § 6 Abs 4 sind nicht berücksichtigt. Ein Zuschuss von 20 vH (400 Euro) kommt nur bei mehr als 50 km
    Entfernung und regelmäßiger Fahrt oder Wohnen am Ort hinzu (§ 6 Abs 2). -/
theorem frage_beihilfe_2000 :
    beihilfe 200000 = some 150000 ∧ zuschuss 200000 = some 40000 := by
  decide

/-- **Frage:** Ich habe in Österreich am 1. März 2016 einen Anspruch nach dem Militärberufsförderungsgesetz erworben und mache ihn am
    1. März 2019 geltend. Ist er verjährt?
    **Antwort:** Das ist nicht der Fall: Die Dreijahresfrist des § 13a Abs 1 MBFG 2004 ist eingehalten. Wird der Anspruch später geltend
    gemacht, ist das offen, weil Hemmung und Unterbrechung nicht gerechnet sind. -/
theorem frage_verjaehrung_2019 :
    anspruchGeltendGemacht ⟨2016, 3, 1⟩ ⟨2019, 3, 1⟩ = Grundlagen.Wertung.Wertung.ja := by
  decide

end AustrianLawLean.Fragen.Heer1
