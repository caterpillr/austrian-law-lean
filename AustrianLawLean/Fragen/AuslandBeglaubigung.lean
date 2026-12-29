import AustrianLawLean.AUG.Verfahren

/-!
# Fragen: Unterhalt aus dem Ausland

Beispielfragen an die Module des Auslandsunterhaltsgesetzes 2014. Die Antworten gelten im Modell (siehe Dateikopf des
Moduls), nicht für den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AuslandBeglaubigung

open AustrianLawLean.AUG.Verfahren in
/-- **Frage:** Mein Sohn ist 20 Jahre alt und lebt im Ausland. Er verlangt von mir als Vater Unterhalt aus unserer
Eltern-Kind-Beziehung und stellt den Antrag über die Zentrale Behörde eines anderen EU-Staats. Muss das Gericht ihm die
Verfahrenshilfe ohne Prüfung seines Einkommens gewähren, wenn der Antrag nicht offenbar mutwillig oder aussichtslos ist?
**Antwort:** Ja, nach § 10 Abs 2 muss es das, solange er das 21. Lebensjahr nicht vollendet hat (Annahme: es geht um
Unterhalt, nicht um Anerkennung oder Vollstreckung eines Titels; die übrigen Voraussetzungen des Modells sind erfüllt). -/
theorem frage_verfahrenshilfe_20_jaehrig :
    ohneEinkommenspruefungNachAbs2 (beispielKind 20) = true := by
  decide

open AustrianLawLean.AUG.Verfahren in
/-- **Frage:** Ein Rechtsanwalt, den mir das Gericht nach einem Antrag aus dem Ausland beigegeben hat, hat von einer Zahlung
des Unterhaltsschuldners von 1 000 Euro gleich 300 Euro für seine Kosten einbehalten. Darf er das?
**Antwort:** Nein, nach § 9 Abs 2 Satz 6 dürfen höchstens 25 v. H., also 250 Euro, einbehalten werden. -/
theorem frage_einbehalt_300_von_1000 :
    einbehaltZulaessig 100000 30000 = false := by
  decide

end AustrianLawLean.Fragen.AuslandBeglaubigung
