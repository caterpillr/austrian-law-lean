import AustrianLawLean.WrSBBG.Berufsberechtigung
import AustrianLawLean.WrSBBG.Ausbildung
import AustrianLawLean.WrSBBG.Anerkennung
import AustrianLawLean.WrSBBG.Uebergang

/-!
# Fragen: Sozialbetreuungsberufe in Wien (WSBBG)

Beispielfragen an die Module `WrSBBG.Berufsberechtigung`, `WrSBBG.Ausbildung`, `WrSBBG.Anerkennung` und
`WrSBBG.Uebergang`. Die Antworten gelten in Wien nach dem Wiener Sozialbetreuungsberufegesetz
(WSBBG, Gesetzesnummer 20000248) in der Fassung ab 1. Jänner 2027 (RIS-Abruf am 31. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrSBBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.WrSBBG

/-- **Frage:** Sie sind am 1. März 2027 siebzehn Jahre alt. Dürfen Sie in Wien die Berufsbezeichnung „Heimhelferin“ führen?
    **Antwort:** Nein. Heimhelferinnen müssen das 18. Lebensjahr vollendet haben (§ 3 Abs 2 WSBBG). -/
theorem frage_wien_heimhelferin_mit_17 :
    berechtigt .heimhelfer
      { geburt := { jahr := 2009, monat := 6, tag := 1 }, qualifikation := ja,
        gesundheitlichGeeignet := ja, vertrauenswuerdig := ja }
      { jahr := 2027, monat := 3, tag := 1 } = nein := by
  decide

/-- **Frage:** Eine Fach-Ausbildung in Wien hat 1 200 Unterrichtseinheiten und 1 200 Praktikumsstunden, aber alles in einem
    einzigen Ausbildungsjahr. Erfüllt sie das Gesetz?
    **Antwort:** Nein. Die Theorie muss auf mindestens zwei Ausbildungsjahre aufgeteilt sein (§ 11 Abs 1 WSBBG). -/
theorem frage_wien_fach_ein_jahr :
    umfangErfuellt .fach { jahr := 2027, monat := 1, tag := 1 } ⟨1200, 1200, 1⟩ = nein := by
  decide

/-- **Frage:** Sie sind Heimhelferin in Wien und haben in den letzten zwei Jahren 16 Stunden fachspezifische Fortbildung
    besucht. Reicht das?
    **Antwort:** Ja. Heimhelferinnen müssen im Zeitraum von zwei Jahren mindestens 16 Stunden fachspezifische Fortbildung
    absolvieren (§ 13 Abs 1 WSBBG). -/
theorem frage_wien_fortbildung_heimhelferin :
    fortbildungErfuellt .heimhelfer 16 = ja := by
  decide

/-- **Frage:** Ihr ärztliches Zeugnis über die gesundheitliche Eignung stammt vom 31. März 2026. Sie legen es im Anerkennungs-
    verfahren in Wien am 30. Juni 2026 vor. Ist es noch zulässig?
    **Antwort:** Ja. Solche Nachweise dürfen bei der Vorlage nicht älter als drei Monate sein (§ 16 Abs 4 WSBBG). Die drei Monate
    enden am 30. Juni, weil es keinen 31. Juni gibt: Am 1. Juli 2026 wäre das Zeugnis zu alt. -/
theorem frage_wien_nachweis_alter :
    nachweisFrisch { jahr := 2027, monat := 1, tag := 1 } { jahr := 2026, monat := 3, tag := 31 } { jahr := 2026, monat := 6, tag := 30 } = ja := by
  decide

/-- **Frage:** Sie haben am 15. Jänner 2027 in Wien alle Unterlagen für die Anerkennung Ihrer ausländischen Ausbildung
    vollständig abgegeben und bis 1. Juni 2027 keinen Bescheid bekommen. War die Frist für die Entscheidung eingehalten?
    **Antwort:** Nein. Über den Antrag ist spätestens vier Monate nach vollständiger Vorlage der Unterlagen zu entscheiden
    (§ 16 Abs 10 WSBBG). Sie können beim Magistrat eine Säumnisbeschwerde an das Verwaltungsgericht einbringen (§§ 8 und 12
    VwGVG). Sie wird abgewiesen, wenn die Behörde an der Verzögerung nicht überwiegend schuld ist. -/
theorem frage_wien_anerkennung_saeumig :
    entscheidungFristGewahrt { jahr := 2027, monat := 6, tag := 1 } { jahr := 2027, monat := 1, tag := 15 }
      { jahr := 2027, monat := 6, tag := 1 } = nein := by
  decide

/-- **Frage:** Sie haben Ihre Ausbildung zur Heimhelferin in Wien im Juni 2025 begonnen, also vor der Novelle 2025. Dürfen Sie
    sie nach dem alten Gesetz fortführen und abschließen?
    **Antwort:** Ja. Ausbildungen, die vor dem Inkrafttreten der Novelle begonnen wurden, können nach den Bestimmungen des
    Wiener Sozialbetreuungsberufegesetzes LGBl. für Wien Nr. 4/2008 in der Fassung LGBl. für Wien Nr. 49/2018, fortgeführt und abgeschlossen werden
    (§ 18a WSBBG). Ob der Abschluss dann als Qualifikationsnachweis gilt, ist damit noch nicht gesagt. -/
theorem frage_wien_altes_recht :
    altesRechtFortfuehrbar { jahr := 2025, monat := 6, tag := 1 } = ja := by
  decide

end AustrianLawLean.Fragen.WrSBBG
