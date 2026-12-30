import AustrianLawLean.SOHAG.Arbeitskraft
import AustrianLawLean.SOHAG.Sanktionen
import AustrianLawLean.SOHAG.Verfahren
import AustrianLawLean.SOHAG.Rueckerstattung

/-!
# Fragen: Sozialhilfe in Oberösterreich (Pflichten, Kürzungen, Verfahren, Rückzahlung)

Beispielfragen an die Module `SOHAG.Arbeitskraft`, `SOHAG.Sanktionen`, `SOHAG.Verfahren` und
`SOHAG.Rueckerstattung` zum Oö. Sozialhilfe-Ausführungsgesetz (Stand 30. Dezember 2026). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeOoe

open AustrianLawLean.SOHAG
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie beziehen in Oberösterreich Sozialhilfe und betreuen zu Hause Ihr zweijähriges Kind, weil es keinen
    Betreuungsplatz gibt. Müssen Sie trotzdem arbeiten gehen?
    **Antwort:** Nein, solange das Kind das dritte Lebensjahr noch nicht vollendet hat, Sie es überwiegend selbst
    betreuen und deshalb keine Arbeit aufnehmen können (§ 12 Abs 3 Z 3 Oö. SOHAG). -/
theorem frage_kind_unter_drei :
    Arbeitskraft.kinderbetreuung ⟨2024, 5, 1⟩ ⟨2026, 12, 30⟩ true true true .ja = .ja := by decide +kernel

/-- **Frage:** Ihnen wird in Oberösterreich im März 2026 erstmals die Sozialhilfe gekürzt, weil Sie im März Einkünfte
    verschwiegen haben. Wie stark und wie lange?
    **Antwort:** Um 30 % für einen Monat, berechnet von den Richtsätzen und Zuschlägen, die Ihnen grundsätzlich zustehen
    (§ 19 Abs 1 und 6 Oö. SOHAG). Im Einzelfall kann stärker gekürzt werden (§ 19 Abs 4). Der Wohnbedarf
    unterhaltsberechtigter Angehöriger in Ihrem Haushalt darf dabei nicht gefährdet werden (§ 19 Abs 7). Zweifeln Sie an der
    ausbezahlten Höhe, können Sie binnen 14 Tagen nach Empfang einen Feststellungsbescheid beantragen (§ 24 Abs 5). -/
theorem frage_sozialhilfeooe_erste_kuerzung :
    Sanktionen.kuerzung 1 ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ false = some ⟨30, 1⟩ ∧
    Sanktionen.betrag (Sanktionen.berechnungsgrundlage 100000 12000) 30 = some 33600 ∧
    Sanktionen.sanktionWahrtWohnbedarf true .ja = .nein ∧
    Verfahren.bescheidantragRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = .ja := by decide +kernel

/-- **Frage:** Ihre Sozialhilfe in Oberösterreich wurde schon 2025 wegen verschwiegener Einkünfte gekürzt, und im Frühjahr 2026 kommt während derselben
    Bewilligung eine zweite Kürzung. Gelten schon die neuen, höheren Sätze?
    **Antwort:** Nein. Für die Dauer der schon zuerkannten Leistung bleibt es bei den alten Sätzen: in der zweiten
    Stufe 20 % für drei Monate (Art III Abs 2 LGBl. Nr. 98/2025). -/
theorem frage_alte_kuerzung :
    Sanktionen.kuerzung 2 ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ true = some ⟨20, 3⟩ := by decide +kernel

/-- **Frage:** Sie liegen in Oberösterreich vom 20. März bis 10. Juni 2026 auf Kosten der Krankenkasse im Spital. Ruht
    Ihre Sozialhilfe im März und im April?
    **Antwort:** Im März nein, im April ja: Im Eintrittsmonat und im Austrittsmonat ruht sie nicht, dazwischen schon
    (§ 17 Z 1 Oö. SOHAG). Melden Sie den Aufenthalt sofort, spätestens binnen zwei Wochen, der Bezirksverwaltungsbehörde,
    die über Ihre Sozialhilfe entschieden hat (§ 28 Abs 1). Sonst müssen Sie zurückzahlen, was Ihnen deshalb zu Unrecht
    zugekommen ist (§ 28 Abs 2). -/
theorem frage_spital :
    Verfahren.ruhtStationaer ⟨2026, 3, 20⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 3, 25⟩ true false = .nein ∧
    Verfahren.ruhtStationaer ⟨2026, 3, 20⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 4, 25⟩ true false = .ja ∧
    Rueckerstattung.anzeigeRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 3⟩ .ja = .ja ∧
    Rueckerstattung.rueckerstattung { Rueckerstattung.musterUnbewusst with anzeigeVerletzt := .ja, verschwiegenOderFalsch := .nein }
      ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben in Oberösterreich am 10. Februar 2026 Sozialhilfe beantragt. Ist die Behörde säumig, wenn
    am 1. Juni 2026 noch kein Bescheid da ist, und was können Sie tun?
    **Antwort:** Ja, die drei Monate sind abgelaufen (§ 25 Abs 1 Oö. SOHAG). Sie können jetzt Säumnisbeschwerde erheben und
    reichen sie bei dieser Behörde ein; abgewiesen wird sie, wenn die Behörde die Verzögerung nicht überwiegend verschuldet
    hat (§§ 8 und 12 VwGVG). Machen Sie glaubhaft, dass Ihr Lebensunterhalt oder Ihr Wohnen unmittelbar gefährdet ist, muss
    der regionale Träger der Sozialhilfe die nötige Soforthilfe leisten, auch schon vor Ablauf der drei Monate
    (§ 25 Abs 4). -/
theorem frage_saeumig :
    Verfahren.hoechstfristUeberschritten ⟨2026, 2, 10⟩ ⟨2026, 6, 1⟩ = .ja ∧
    Verfahren.soforthilfePflicht .nein .ja = .ja := by decide +kernel

/-- **Frage:** Sie haben in Oberösterreich im März 2026 versehentlich falsche Angaben zu Ihrem Einkommen gemacht und
    deshalb zu viel Sozialhilfe bekommen. Müssen Sie zurückzahlen, obwohl es keine Absicht war?
    **Antwort:** Ja. Seit Februar 2026 genügt die fehlerhafte oder unvollständige Angabe wesentlicher Tatsachen, sie muss nicht bewusst sein (§ 28 Abs 2
    Oö. SOHAG). -/
theorem frage_versehen :
    Rueckerstattung.rueckerstattung Rueckerstattung.musterUnbewusst ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ihre Mutter hat in Oberösterreich Sozialhilfe bezogen. Kann das Land die Kosten von Ihnen als ihrem Kind
    allein wegen Ihrer Unterhaltspflicht zurückverlangen?
    **Antwort:** Nein, wegen der Unterhaltspflicht dürfen Kinder nicht zum Ersatz herangezogen werden (§ 31 Abs 2
    Oö. SOHAG). Anderes gilt für Ansprüche, die Ihre Mutter gegen Sie hat (§ 32 Abs 1, etwa aus einem
    Übergabsvertrag), und für das, was Sie von ihr erben (§ 30 Abs 3). -/
theorem frage_kind_ersatz :
    Rueckerstattung.angehoerigenErsatzVerboten .kind true = true := rfl

/-- **Frage:** Sie haben in Oberösterreich 2023 Sozialhilfe bezogen und inzwischen geerbt. Kann das Land den Ersatz
    im Jahr 2027 noch verlangen, wenn Ihnen vorher nichts zugegangen ist und nichts sichergestellt wurde?
    **Antwort:** Nein. Der Anspruch verjährt, wenn seit dem Ende des Jahres der Hilfe mehr als drei Jahre vergangen
    sind, für 2023 also mit Ablauf des Jahres 2026 (§ 33 Abs 1 Oö. SOHAG). Das betrifft nur den Kostenersatz. Für die
    Rückzahlung von Leistungen, die Ihnen zu Unrecht zugekommen sind, gilt diese Frist nicht (§ 28 Abs 2). -/
theorem frage_sozialhilfeooe_verjaehrung :
    Rueckerstattung.geltendmachungRechtzeitig 2023 ⟨2027, 1, 15⟩ false = .nein ∧
    Rueckerstattung.rueckerstattungVerjaehrt Rueckerstattung.musterUnbewusst ⟨2026, 2, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.SozialhilfeOoe
