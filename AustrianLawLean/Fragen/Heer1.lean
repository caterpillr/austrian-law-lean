import AustrianLawLean.HDG.Verjaehrung
import AustrianLawLean.HDG.Strafrahmen
import AustrianLawLean.MBFG.Geldleistungen
import AustrianLawLean.MBFG.Verjaehrung

/-!
# Fragen: Bundesheer, Disziplin und Geldleistungen

Beispielfragen an die Module `HDG.Verjaehrung`, `HDG.Strafrahmen`, `MBFG.Geldleistungen` und `MBFG.Verjaehrung` (Fassung am 30. Dezember
2026). Die Fassungsgrenzen stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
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
    beträgt 1.000 Euro. Ist diese Höhe zulässig?
    **Antwort:** Ja. Nach § 47 Abs 1 HDG 2014 darf die Geldbuße höchstens 15 vH der Bemessungsgrundlage betragen. Bei 150,01 Euro wäre es nein. -/
theorem frage_geldbusse_oktober_2024 :
    geldbusseZulaessig .grundwehr ⟨2024, 10, 15⟩ 100000 15000 = Grundlagen.Wertung.Wertung.ja ∧
      geldbusseZulaessig .grundwehr ⟨2024, 10, 15⟩ 100000 15001 = Grundlagen.Wertung.Wertung.nein := by
  decide

/-- **Frage:** Ihr letzter Monatsbezug als Militärperson auf Zeit war 2.000 Euro. Wie hoch ist Ihre Beihilfe nach dem
    Militärberufsförderungsgesetz?
    **Antwort:** 1.500 Euro im Monat, das sind 75 vH (§ 6 Abs 1 MBFG 2004), solange die Berufsförderung läuft und kein entgeltliches
    Dienstverhältnis besteht. Bei Erhöhungen der Bezüge vergleichbarer Beamter steigt der Betrag mit (§ 6 Abs 4). Ein Zuschuss von 20 vH
    (400 Euro) kommt nur bei mehr als 50 km Entfernung und regelmäßiger Fahrt oder Wohnen am Ort hinzu (§ 6 Abs 2). -/
theorem frage_beihilfe_2000 :
    beihilfe 200000 = some 150000 ∧ zuschuss 200000 = some 40000 := by
  decide

/-- **Frage:** Ihr Anspruch nach dem Militärberufsförderungsgesetz ist am 1. März 2016 entstanden, und Sie machen ihn am 1. März 2019
    geltend. Ist das rechtzeitig?
    **Antwort:** Ja. Die Dreijahresfrist des § 13a Abs 1 MBFG 2004 ist eingehalten. Wenn Sie später kommen, ist das offen: Hemmung und
    Unterbrechung der Verjährung können die Frist verlängern (§ 13a Abs 4). Machen Sie den Anspruch daher schriftlich und rechtzeitig geltend. -/
theorem frage_verjaehrung_2019 :
    anspruchGeltendGemacht ⟨2016, 3, 1⟩ ⟨2019, 3, 1⟩ = Grundlagen.Wertung.Wertung.ja := by
  decide

/-- **Frage:** Während eines Einsatzes wurde gegen Sie als Soldat eine Strafe rechtskräftig verhängt, die nur im Einsatz zulässig ist.
    Der Einsatz endete am 1. März 2021. Bis wann können Sie die Überprüfung beantragen?
    **Antwort:** Bis 29. März 2021, also binnen vier Wochen nach Ende des Einsatzes (§ 82 Abs 5 und 6 HDG 2014). Bringen Sie den Antrag
    bei der zuständigen Disziplinarbehörde ein. -/
theorem frage_ueberpruefung_einsatz :
    ueberpruefbar true true true false false = true ∧
      ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 29⟩ = Grundlagen.Wertung.Wertung.ja ∧
      ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 30⟩ = Grundlagen.Wertung.Wertung.nein := by
  decide +kernel

end AustrianLawLean.Fragen.Heer1
