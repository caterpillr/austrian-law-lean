import AustrianLawLean.KtnSHG.Notlage
import AustrianLawLean.KtnSHG.Sonderleistungen
import AustrianLawLean.KtnSHG.Antrag
import AustrianLawLean.KtnSHG.Kosten
import AustrianLawLean.KtnSHG.Ersatz

/-!
# Fragen: Sozialhilfe in Kärnten, Antrag, Zuständigkeit und Kosten (K-SHG 2021)

Beispielfragen zu den Modulen über Notlage, Antrag und Bescheid, Sonderleistungen, Zuständigkeit und Kostentragung sowie den
Ersatzwegen. Die Antworten gelten für Fälle in Kärnten zum genannten Datum; die Wertungen (etwa ob der Lebensunterhalt gefährdet ist)
sind als gegeben angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnSHGVerfahren

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Notlage AustrianLawLean.KtnSHG.Sonderleistungen AustrianLawLean.KtnSHG.Antrag
open AustrianLawLean.KtnSHG.Kosten

/-- **Frage:** Sie leben in Kärnten, und nur wegen einer erlaubten Pfändung liegt Ihr Geld unter dem Sozialhilfeniveau. Liegt bei
    Ihnen eine soziale Notlage vor (Jänner 2026)?
    **Antwort:** Nein. In Kärnten gibt es keine soziale Notlage, wenn ein Gesetz diesen Zugriff erlaubt und Ihnen nur deshalb etwas
    fehlt. Offen ist der Fall, in dem auch ohne die Pfändung etwas fehlen würde. -/
theorem frage_pfaendung :
    sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with zugriffZugelassen := ja, nurWegenZugriffUngedeckt := ja } = some nein ∧
    sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with zugriffZugelassen := ja } = some offen := by decide

/-- **Frage:** Sie sind in Kärnten im Pensionsalter und suchen keine Arbeit. Geht Ihnen Sozialhilfe deshalb verloren (Jänner 2026)?
    **Antwort:** Nein, in Kärnten nicht, wenn alles andere erfüllt ist. Wer das Regelpensionsalter erreicht hat, muss nicht
    arbeiten. Zu nötigen Integrationsmaßnahmen müssen Sie aber bereit sein. -/
theorem frage_pension :
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with arbeitBereit := nein, befreit := ja } = some ja := by decide

/-- **Frage:** Sie haben in Kärnten keinen Antrag gestellt, aber die Behörde will helfen. Darf sie das von Amts wegen (Jänner 2026)?
    **Antwort:** Ja, in Kärnten mit Ihrer Zustimmung. Bei Gefahr in Verzug oder fehlender Geschäftsfähigkeit gilt Ihre Zustimmung
    als gegeben. Ob Ihnen die Leistung zusteht, hängt von weiteren Voraussetzungen ab. Bis April 2023 verlangte das Gesetz einen
    Antrag. -/
theorem frage_amtswegig :
    antragOderAmtswegig ⟨2026, 1, 1⟩ { musterAnlauf with zustimmungAmtswegig := true } = some true ∧
    antragOderAmtswegig ⟨2023, 4, 30⟩ { musterAnlauf with zustimmungAmtswegig := true } = some false := by decide

/-- **Frage:** Sie haben in Kärnten den Antrag bei der Gemeinde Ihres Aufenthalts abgegeben, obwohl sie nicht entscheiden darf. Ist
    er verloren (Jänner 2026)?
    **Antwort:** Nein. In Kärnten muss diese Gemeinde den Antrag unverzüglich an die zuständige Behörde weiterleiten. -/
theorem frage_falsche_gemeinde : einbringen (.gemeinde true) false = .weiterleiten := by decide

/-- **Frage:** Ihre Dauerleistung in Kärnten wird nur wegen der jährlichen Anpassung höher. Bekommen Sie von selbst einen Bescheid
    (Jänner 2026)?
    **Antwort:** Nein. In Kärnten bekommen Sie ihn von selbst, wenn dabei gekürzt oder eingestellt wird. Sonst können Sie ihn
    binnen zwei Monaten ab der Mitteilung verlangen. -/
theorem frage_bescheid_anpassung :
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true false false false = some false ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true false true false = some true := by decide

/-- **Frage:** Ihre Waschmaschine in Kärnten ist kaputt und die Pauschale reicht nicht. Haben Sie Anspruch auf eine Zusatzleistung
    (Jänner 2026)?
    **Antwort:** Nein, einen Anspruch haben Sie in Kärnten nicht. Die Behörde darf die Leistung aber gewähren, wenn sie besondere
    Härten vermeidet und der Bedarf nachgewiesen ist. -/
theorem frage_haertefall :
    rechtsanspruch ⟨2026, 1, 1⟩ .haertefall15 false = some false ∧ haertefall ⟨2026, 1, 1⟩ .geld ja false true = some ja := by decide

/-- **Frage:** Sie sind in Kärnten im Bezirk 1 mit Hauptwohnsitz gemeldet, leben aber im Bezirk 2. Entscheidet die
    Bezirkshauptmannschaft des Hauptwohnsitzes (Jänner 2026)?
    **Antwort:** Ja, in Kärnten zählt bei Abweichung der Hauptwohnsitz. Bei Gefahr in Verzug muss auch die Behörde handeln, in
    deren Bezirk Sie sich aufhalten. -/
theorem frage_ktn_bezirk :
    oertlich ⟨2026, 1, 1⟩ 1 2 = some 1 ∧ mussEingreifen ⟨2026, 1, 1⟩ true true = some true := by decide

/-- **Frage:** Zählt Ihre Kärntner Gemeinde bei der Aufteilung der Sozialhilfekosten stärker, wenn sie finanzstärker ist (2026)?
    **Antwort:** Ja, in Kärnten bei gleicher Einwohnerzahl. Eine Gemeinde mit doppelter durchschnittlicher Finanzkraft zählt
    eineinhalbmal so viel wie eine durchschnittliche. -/
theorem frage_finanzkraft (n : Nat) (hn : 0 < n) :
    gewicht ⟨1, n⟩ < gewicht ⟨2, n⟩ ∧ gewicht ⟨2, n⟩ = 3 / 2 * gewicht ⟨1, n⟩ := by
  refine ⟨ktn_gewicht_monoton 1 2 n (by decide) hn, ?_⟩
  unfold gewicht
  grind

/-- **Frage:** Sie haben in Kärnten in einem gerichtlichen Vergleich auf Unterhalt verzichtet. Sie können nicht glaubhaft machen,
    dass es Ihnen dabei nicht um Sozialhilfe ging. Bindet der Verzicht die Behörde (Jänner 2026)?
    **Antwort:** Nein. In Kärnten bindet er die Behörde nur, wenn Sie das glaubhaft machen. -/
theorem frage_ktn_verzicht :
    AustrianLawLean.KtnSHG.Ersatz.verzichtBindet ⟨2026, 1, 1⟩ true nein = some nein := by decide

/-- **Frage:** Müssen Sie in Kärnten für eine Bestätigung, die Sie für den Sozialhilfeantrag brauchen, Verwaltungsabgaben zahlen
    (Jänner 2026)?
    **Antwort:** Nein, in Kärnten keine Verwaltungsabgaben des Landes oder der Gemeinde. Zu Gebühren des Bundes sagt das Gesetz
    nichts. -/
theorem frage_abgaben : abgabenfrei ⟨2026, 1, 1⟩ true false true = some true := by decide

end AustrianLawLean.Fragen.KtnSHGVerfahren
