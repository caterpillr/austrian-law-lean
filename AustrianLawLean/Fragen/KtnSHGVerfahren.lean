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

/-- **Frage:** Sie leben in Kärnten, und eine Pfändung drückt Ihr Geld unter das Sozialhilfeniveau. Haben Sie deshalb eine soziale
    Notlage (Jänner 2026)?
    **Antwort:** Nein, wenn das Gesetz diesen Zugriff erlaubt und der Bedarf nur deshalb offen ist. § 7 Abs 1 sagt nicht, was gilt, wenn auch
    ohne die Pfändung etwas fehlen würde; das Modell nimmt den Zugriff als Tatsache für die ganze Lage. -/
theorem frage_pfaendung :
    sozialeNotlage ⟨2026, 1, 1⟩ { musterLage with zugriffZugelassen := ja } = some nein := by decide

/-- **Frage:** Sie sind in Kärnten im Pensionsalter und suchen keine Arbeit. Geht Ihnen Sozialhilfe deshalb verloren (Jänner 2026)?
    **Antwort:** Nein, wenn alles andere erfüllt ist: Wer das Regelpensionsalter erreicht hat, muss die Arbeitskraft nicht einsetzen
    (§ 10 Abs 5 Z 2). Verlangt wird nach § 7 Abs 2 Z 3 aber auch die Bereitschaft zu Integrationsmaßnahmen. -/
theorem frage_pension :
    voraussetzungen ⟨2026, 1, 1⟩ { musterLage with arbeitBereit := nein, befreit := ja } = some ja := by decide

/-- **Frage:** Sie haben in Kärnten keinen Antrag gestellt, aber die Behörde will helfen. Darf sie das von Amts wegen (Jänner 2026)?
    **Antwort:** Ja, mit Ihrer Zustimmung; bei Gefahr in Verzug oder mangelnder Geschäftsfähigkeit gilt die Zustimmung als gegeben
    (§ 27 Abs 1). Bis April 2023 verlangte das Gesetz einen Antrag. -/
theorem frage_amtswegig :
    einleitung ⟨2026, 1, 1⟩ { musterAnlauf with zustimmungAmtswegig := true } = some true ∧
    einleitung ⟨2023, 4, 30⟩ { musterAnlauf with zustimmungAmtswegig := true } = some false := by decide

/-- **Frage:** Sie haben in Kärnten den Antrag bei der Gemeinde Ihres Aufenthalts abgegeben, obwohl sie nicht entscheiden darf. Ist
    er verloren (Jänner 2026)?
    **Antwort:** Nein. Die Gemeinde muss ihn unverzüglich an die zuständige Behörde weiterleiten (§ 27 Abs 2). -/
theorem frage_falsche_gemeinde : einbringen (.gemeinde true) false = .weiterleiten := by decide

/-- **Frage:** Ihre Dauerleistung in Kärnten wird nur wegen der jährlichen Anpassung höher. Bekommen Sie von selbst einen Bescheid
    (Jänner 2026)?
    **Antwort:** Nein, solange nichts gekürzt oder eingestellt wird. Sie können binnen zwei Monaten ab der Mitteilung einen
    schriftlichen Bescheid verlangen (§ 31 Abs 5). -/
theorem frage_bescheid_anpassung :
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true false false false = some false ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true false true false = some true := by decide

/-- **Frage:** Ihre Waschmaschine in Kärnten ist kaputt und die Pauschale reicht nicht. Haben Sie Anspruch auf eine Zusatzleistung
    (Jänner 2026)?
    **Antwort:** Nein, einen Anspruch nicht. Die Behörde darf sie gewähren, wenn sie zur Vermeidung besonderer Härten nötig und der
    Bedarf nachgewiesen ist (§§ 15 und 21 Abs 1). -/
theorem frage_haertefall :
    rechtsanspruch .haertefall15 false = false ∧ haertefall ⟨2026, 1, 1⟩ .geld ja false true = some ja := by decide

/-- **Frage:** Sie sind in Kärnten im Bezirk 1 mit Hauptwohnsitz gemeldet, leben aber im Bezirk 2. Entscheidet die
    Bezirkshauptmannschaft des Hauptwohnsitzes (Jänner 2026)?
    **Antwort:** Ja (§ 35 Abs 4). Bei Gefahr in Verzug muss auch die Behörde im Bezirk 2 handeln. -/
theorem frage_ktn_bezirk :
    oertlich ⟨2026, 1, 1⟩ 1 2 = some 1 ∧ mussEingreifen ⟨2026, 1, 1⟩ true true = some true := by decide

/-- **Frage:** Zählt Ihre Kärntner Gemeinde bei der Aufteilung der Sozialhilfekosten stärker, wenn sie finanzstärker ist (2026)?
    **Antwort:** Ja, bei gleicher Volkszahl: Eine Gemeinde mit doppelter Finanzkraft zählt eineinhalbmal so viel wie eine
    durchschnittliche (§ 37 Abs 3). -/
theorem frage_finanzkraft (n : Nat) (hn : 0 < n) : gewicht ⟨1, n⟩ < gewicht ⟨2, n⟩ :=
  gewicht_monoton 1 2 n (by decide) hn

/-- **Frage:** Sie haben in Kärnten in einem gerichtlichen Vergleich auf Unterhalt verzichtet und machen nicht glaubhaft, dass
    Sie damit keine Sozialhilfe bekommen oder erhöhen wollten. Bindet der Verzicht die Behörde (Jänner 2026)?
    **Antwort:** Nein. Er bindet sie „nur“, wenn Sie das glaubhaft machen (§ 24 Abs 3). -/
theorem frage_ktn_verzicht :
    AustrianLawLean.KtnSHG.Ersatz.verzichtBindet ⟨2026, 1, 1⟩ true nein = some nein := by decide

/-- **Frage:** Müssen Sie in Kärnten für eine Bestätigung, die Sie für den Sozialhilfeantrag brauchen, Verwaltungsabgaben zahlen
    (Jänner 2026)?
    **Antwort:** Nein, keine Landes- oder Gemeindeverwaltungsabgaben (§ 38). Für Bundesgebühren sagt das Gesetz nichts. -/
theorem frage_abgaben : abgabenfrei ⟨2026, 1, 1⟩ true false true = some true := by decide

end AustrianLawLean.Fragen.KtnSHGVerfahren
