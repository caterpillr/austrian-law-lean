import AustrianLawLean.AUG.Verfahren

/-!
# Fragen: Unterhalt aus dem Ausland

Beispielfragen an die Module des Auslandsunterhaltsgesetzes 2014, für Ersuchen, die ab dem 1. August 2014 eingelangt sind. Lesarten: siehe Dateikopf
des Moduls. Nicht für den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AuslandBeglaubigung

open AustrianLawLean.AUG.Verfahren in
/-- **Frage:** Ihr 20-jähriges Kind lebt im Ausland und verlangt über die Zentrale Behörde eines anderen EU-Staats von Ihnen in
Österreich Unterhalt. Bekommt es Verfahrenshilfe, ohne dass sein Einkommen geprüft wird?
**Antwort:** Ja, bis zum 21. Geburtstag, solange der Antrag nicht offenbar mutwillig oder aussichtslos ist (§ 10 Abs 2
Auslandsunterhaltsgesetz). -/
theorem frage_verfahrenshilfe_20_jaehrig :
    ohneEinkommenspruefungNachAbs2 (beispielKind 20) = .ja := by
  decide

open AustrianLawLean.AUG.Verfahren in
/-- **Frage:** Ihr Unterhaltsschuldner zahlt 1 000 Euro, und der Anwalt, den Ihnen ein Gericht in Österreich nach Ihrem Antrag aus dem
Ausland beigegeben hat, behält 300 Euro für seine Kosten. Darf er das?
**Antwort:** Nein. Er darf höchstens ein Viertel einbehalten, also 250 Euro (§ 9 Abs 2 Auslandsunterhaltsgesetz). -/
theorem frage_einbehalt_300_von_1000 :
    einbehaltInnerhalbGrenze 100000 30000 = false := by
  decide

end AustrianLawLean.Fragen.AuslandBeglaubigung
