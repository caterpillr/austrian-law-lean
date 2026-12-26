import AustrianLawLean.Betraege.Uebersicht

/-!
# Fragen: Beträge 2027

Beispielfragen zu den Beträgen der Übersichtsseite „Beträge des Jahres“ (`Betraege.Uebersicht`). Die Antworten
gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BetraegeDesJahres

open AustrianLawLean

/-- **Frage:** Sie haben eine Pension von 1 800 Euro brutto im Monat. Wie viel mehr bekommen Sie ab 2027?
    **Antwort:** 53,10 Euro brutto im Monat. Begann die Pension mit Stichtag im Jahr 2026, sind es nur 26,55 Euro.
    Das gilt, wenn diese 1 800 Euro Ihr gesamtes Pensionseinkommen sind. -/
theorem frage_pension_1800 :
    ASVG.Pensionsanpassung2027.erhoehungMitStichtag false 180000 = 5310 ∧
    ASVG.Pensionsanpassung2027.erhoehungMitStichtag true 180000 = 2655 := by decide

/-- **Frage:** Sie verdienen 2027 netto 2 500 Euro im Monat, bekommen Urlaubs- und Weihnachtsgeld und zahlen für
    ein Kind Unterhalt. Ihr Lohn wird wegen Schulden gepfändet. Wie viel bleibt Ihnen?
    **Antwort:** 1 972,60 Euro im Monat, gepfändet werden 527,40 Euro. Gerechnet ist eine gewöhnliche Pfändung,
    keine wegen Unterhaltsschulden; Urlaubs- und Weihnachtsgeld werden für sich berechnet. -/
theorem frage_pfaendung_2027 :
    EO.Existenzminimum.freibetrag .monat EO.Existenzminimum.richtsatz2027 true 1 250000 = 197260 ∧
    EO.Existenzminimum.pfaendbar .monat EO.Existenzminimum.richtsatz2027 true 1 250000 = 52740 := by decide

/-- **Frage:** Bekommen Sie 2027 für Ihr 8-jähriges Kind mehr Familienbeihilfe und Kinderabsetzbetrag als 2026?
    **Antwort:** Nein. Es bleiben 148,00 Euro Familienbeihilfe und 70,90 Euro Kinderabsetzbetrag im Monat; die
    jährliche Anpassung ist für 2026 bis 2028 ausgesetzt. Zuschläge, etwa für Geschwister, kommen dazu. -/
theorem frage_familienbeihilfe_2027 :
    FLAG.Familienbeihilfe.grundbetragCent 8 = 14800 ∧
    Betraege.Uebersicht.familienbeihilfe .j2027 = Betraege.Uebersicht.familienbeihilfe .j2026 ∧
    EStG.Absetzbetraege.kabMonatCent 2026 = some 7090 ∧ EStG.Absetzbetraege.kabMonatCent 2027 = some 7090 := by decide

end AustrianLawLean.Fragen.BetraegeDesJahres
