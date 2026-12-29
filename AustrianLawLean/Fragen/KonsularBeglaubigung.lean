import AustrianLawLean.ApostilleG.Ausstellung
import AustrianLawLean.KBeglG.Vermerke

/-!
# Fragen: Apostille und Beglaubigung durch die Vertretungsbehörden

Beispielfragen an das Apostillegesetz, das Konsularbeglaubigungsgesetz und die Konsularbeglaubigungsverordnung in der Fassung vom
29. Dezember 2026. Nicht für den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KonsularBeglaubigung

open AustrianLawLean.ApostilleG.Ausstellung in
/-- **Frage:** Muss eine Urkunde, die mit einer Apostille versehen ist, im Gebiet eines Vertragsstaats des Übereinkommens von 1968
noch beglaubigt werden?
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
/-- **Frage:** Stellt der Präsident des Handelsgerichts Wien eine Apostille aus?
**Antwort:** Nein. Das Gesetz nimmt ihn aus (§ 3 Z 3 Apostillegesetz). Welche Stelle für die Urkunden dieses Gerichts zuständig ist,
ist nicht ausdrücklich geregelt; das Modell sagt dort „offen“. -/
theorem frage_handelsgericht_offen :
    zustaendig beispielHandelsgericht = .offen := rfl

open AustrianLawLean.KBeglG.Vermerke in
/-- **Frage:** Kann die österreichische Botschaft eine Kopie einer in Österreich ausgestellten Urkunde für eine Verwendung in
Österreich bestätigen (Vidimierung)?
**Antwort:** Nein. Eine Vidimierung ist nur für den Amtsbereich der Vertretungsbehörde zulässig (§ 4 Abs 1 Z 1 Konsularbeglaubigungsgesetz). -/
theorem frage_vidimierung_nur_amtsbereich :
    vermerkNichtAusgeschlossen (beispielVidimierung false true) = false :=
  vidimierung_ausserhalb_amtsbereich _ rfl rfl

end AustrianLawLean.Fragen.KonsularBeglaubigung
