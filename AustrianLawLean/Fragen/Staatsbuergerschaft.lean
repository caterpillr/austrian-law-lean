import AustrianLawLean.StbG.Lebensunterhalt

/-!
# Fragen: Lebensunterhalt bei der Einbürgerung

Beispielfragen an `StbG/Lebensunterhalt.lean` (§ 10 Abs 1 Z 7, Abs 1b und Abs 5 StbG). Die Antworten gelten
im Modell (siehe Dateikopf des Moduls): Antrag im Jahr 2026, Richtsätze 2024 bis 2026 für Alleinstehende,
Wert der vollen freien Station 2026, kein Sozialhilfebezug im geltend gemachten Zeitraum. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Staatsbuergerschaft

/-! ## Lebensunterhalt bei der Einbürgerung -/

open StbG.Lebensunterhalt in
/-- **Frage:** Ich lebe allein, zahle 600 Euro Miete und verdiene seit drei Jahren gleichbleibend 1 480,35 Euro
    netto im Monat. Reicht das 2026 für den Lebensunterhalt bei der Einbürgerung?
    **Antwort:** Ja, nach dem Modell knapp: Von der Miete bleiben nach § 10 Abs 5 Satz 4 StbG 386,43 Euro
    unberücksichtigt (Wert der vollen freien Station 2026), es zählen 213,57 Euro. Übrig bleiben 1 266,78 Euro,
    genau der Durchschnitt der Richtsätze 2024 bis 2026. Mit einem Cent weniger reicht es nicht. Annahmen: keine
    Sozialhilfe, die Miete ist die einzige regelmäßige Aufwendung, Abs 1b kommt nicht in Betracht; Satz 4 einmal je
    Monat und der Wert 2026 für alle Monate (Lesart des Moduls, mit anderen Jahren ergibt sich eine andere Grenze). -/
theorem frage_miete_600 :
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 (monate36 148035 60000) = true ∧
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 (monate36 148034 60000) = false := by
  decide

open StbG.Lebensunterhalt in
/-- **Frage:** Meine Miete beträgt nur 350 Euro. Muss ich deshalb mehr verdienen als jemand ohne Miete?
    **Antwort:** Nein, nach dem Modell: eine regelmäßige Aufwendung bis 386,43 Euro im Monat (2026) bleibt nach
    § 10 Abs 5 Satz 4 StbG unberücksichtigt (Lesart des Moduls: der Betrag einmal je Monat); mit und ohne diese Miete reichen 1 266,78 Euro bei gleichbleibendem
    Einkommen. -/
theorem frage_miete_350 :
    mindesteinkommen richtsaetze2024bis2026 freieStation2026 35000 =
      mindesteinkommen richtsaetze2024bis2026 freieStation2026 0 ∧
    mindesteinkommen richtsaetze2024bis2026 freieStation2026 0 = 126678 := by
  decide

open StbG.Lebensunterhalt in
/-- **Frage:** Ich habe kein eigenes Einkommen; mein Unterhaltsanspruch gegen meinen Vater beträgt 500 Euro im
    Monat. Er lebt nicht mit mir im gemeinsamen Haushalt, verdient 1 300 Euro (Berechnungsgrundlage nach der
    Exekutionsordnung) und bekommt 13. und 14. Gehalt. Zählt der Unterhalt für die Einbürgerung?
    **Antwort:** Nein, nach § 10 Abs 5 Satz 5 StbG zählt nur der Teil seines Einkommens über dem
    pfändungsfreien Existenzminimum (§ 291a EO); bei 1 300 Euro liegt er nicht einmal über dem Richtsatz von
    1 308,39 Euro, es bleibt nichts (mit dem Unterhaltsgrundbetrag für Sie nach § 291a Abs 2 Z 2 EO liegt die Grenze
    noch höher). Annahme: Lesart des Moduls (anrechenbar ist höchstens der pfändbare
    Teil), Sie sind die einzige Person, der er Unterhalt leistet. Im gemeinsamen Haushalt rechnet der
    Verwaltungsgerichtshof dagegen mit dem Haushaltsrichtsatz; das ist nicht modelliert. -/
theorem frage_unterhalt_vater :
    anrechenbarerUnterhalt 50000 EO.Existenzminimum.richtsatz2026 true 1 130000 = 0 := by
  decide

open StbG.Lebensunterhalt in
/-- **Frage:** In den letzten sechs Monaten vor dem Antrag habe ich Kinderbetreuungsgeld bezogen und nur
    500 Euro verdient, in den 30 Monaten davor 1 300 Euro, ohne Miete. Reicht das?
    **Antwort:** Ja, in den Monaten mit Kinderbetreuungsgeld gilt der Lebensunterhalt nach § 10 Abs 5 Satz 6
    StbG jedenfalls als gesichert, und die übrigen 30 Monate erreichen den Durchschnitt der Richtsätze. Das
    gilt in beiden Lesarten des Modells (die Monate zählen mit dem Durchschnitt der Richtsätze, oder sie
    fallen aus dem Durchschnitt heraus). Ohne Kinderbetreuungsgeld reichte es nicht. Annahme: das
    Kinderbetreuungsgeld selbst ist nicht als Einkunft gerechnet (nicht modelliert). -/
theorem frage_kinderbetreuungsgeld :
    pruefen richtsaetze2024bis2026 freieStation2026 [1, 2, 3, 4, 5, 6] monateKbgNiedrig true .nein
      = .gesichert ∧
    pruefen richtsaetze2024bis2026 freieStation2026 [] monateKbgNiedrig true .nein = .nichtGesichert := by
  decide

open StbG.Lebensunterhalt in
/-- **Frage:** Ich habe 18 Monate lang 1 600 Euro und 18 Monate lang 1 000 Euro verdient, keine Miete. Reicht
    der Durchschnitt von 1 300 Euro, obwohl ich in der Hälfte der Monate unter 1 266,78 Euro lag?
    **Antwort:** Ja, nach dem Wortlaut („im Durchschnitt von 36 Monaten“) und nach VwGH Ra 2017/01/0127
    („durchschnittlichen Einkommens“) zählt der Durchschnitt, und so rechnet das Modell. Rechtssätze des
    Verwaltungsgerichtshofs (etwa Ra 2017/01/0013) sprechen aber von einem Einkommen, das den Durchschnitt der
    Richtsätze „durchgehend“ erreicht hat; das Modell liest das als Aussage über den Sozialhilfebezug (Lesart,
    siehe Spannung im Modul), und eine Entscheidung nach 2013, die Monat für Monat prüft, wurde nicht gefunden. Nach der strengeren Lesart
    „jeder Monat“ reichte es nicht. Annahme: keine Sozialhilfe im Zeitraum. -/
theorem frage_schwankendes_einkommen :
    pruefen richtsaetze2024bis2026 freieStation2026 [] monateSchwankend true .nein = .gesichert ∧
    schwelleErreichtMit richtsaetze2024bis2026 freieStation2026 monateSchwankend = true ∧
    jederMonatErreicht richtsaetze2024bis2026 freieStation2026 monateSchwankend = false := by
  decide

end AustrianLawLean.Fragen.Staatsbuergerschaft
