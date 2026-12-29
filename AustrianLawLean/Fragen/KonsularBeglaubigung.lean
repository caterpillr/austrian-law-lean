import AustrianLawLean.ApostilleG.Ausstellung
import AustrianLawLean.KBeglG.Vermerke

/-!
# Fragen: Apostille und Beglaubigung durch die Vertretungsbehörden

Beispielfragen an das Apostillegesetz und das Konsularbeglaubigungsgesetz in der Fassung vom
29. Dezember 2026. Nicht für den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KonsularBeglaubigung

open AustrianLawLean.ApostilleG.Ausstellung in
/-- **Frage:** Muss eine Urkunde, die mit einer Apostille versehen ist, noch weiter beglaubigt werden?
**Antwort:** Nein. Eine Urkunde mit Apostille bedarf nach § 5 Apostillegesetz keiner weiteren Beglaubigung. -/
theorem frage_apostille_keine_weitere_beglaubigung :
    weitereBeglaubigungNoetig true = some false := rfl

open AustrianLawLean.ApostilleG.Ausstellung in
/-- **Frage:** Stellt der Bundesminister für Europa, Integration und Äußeres die Apostille für eine Urkunde der Präsidentschaftskanzlei aus?
**Antwort:** Ja. Für Urkunden der Präsidentschaftskanzlei ist der Bundesminister für Europa, Integration und Äußeres zuständig
(§ 3 Z 1 lit a Apostillegesetz). -/
theorem frage_praesidentschaftskanzlei_minister :
    zustaendig beispielBundespraesident = .bundesminister := rfl

open AustrianLawLean.ApostilleG.Ausstellung in
/-- **Frage:** Wer stellt die Apostille für eine Urkunde des Handelsgerichts Wien aus?
**Antwort:** Das ist nicht ausdrücklich geregelt: § 3 Z 3 Apostillegesetz nimmt das Handelsgericht Wien aus. Das Modell sagt dort
„offen“. -/
theorem frage_handelsgericht_offen :
    zustaendig beispielHandelsgericht = .offen := rfl

open AustrianLawLean.KBeglG.Vermerke in
/-- **Frage:** Kann die österreichische Botschaft eine Kopie einer in Österreich ausgestellten Urkunde für eine Verwendung in
Österreich bestätigen (Vidimierung)?
**Antwort:** Nein. Eine Vidimierung ist nur für den Amtsbereich der Vertretungsbehörde zulässig (§ 4 Abs 1 Z 1 Konsularbeglaubigungsgesetz).
Für die Verwendung in Österreich gibt es die bestätigte elektronische Kopie (§ 4 Abs 2). -/
theorem frage_vidimierung_nur_amtsbereich :
    vermerkNichtAusgeschlossen (beispielVidimierung false true) = false :=
  vidimierung_ausserhalb_amtsbereich _ rfl rfl

end AustrianLawLean.Fragen.KonsularBeglaubigung
