import AustrianLawLean.KrntElWOG.Genehmigung
import AustrianLawLean.KrntElWOG.Strafen
import AustrianLawLean.OoeElWOG.Bewilligung
import AustrianLawLean.OoeElWOG.Strafen
import AustrianLawLean.StmkElWOG.Genehmigung
import AustrianLawLean.StmkElWOG.Strafen

/-!
# Fragen: Erzeugungsanlagen nach den Elektrizitätswirtschaftsgesetzen von Kärnten, Oberösterreich und Steiermark

Beispielfragen an die Module `KrntElWOG` (K-ElWOG 2011, §§ 6, 9, 15, 71), `OoeElWOG` (Oö. ElWOG 2006, §§ 6, 16, 63) und `StmkElWOG`
(StmkElWOG 2005, §§ 5, 17, 64). Fassungen: siehe die Köpfe der Module. Jede Antwort gilt für den Tag oder das Jahr, das die Frage nennt, und setzt
voraus, dass keine weitere Ausnahme vorliegt, die der Text in § 6 Abs 2 lit a bis f (Kärnten), § 6 Abs 2 Z 3 bis 6 (Oberösterreich) oder § 5
Abs 2 Z 1 bis 4 (Steiermark) nennt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ElWOGLaender

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie wollen 2027 in Kärnten eine Stromerzeugungsanlage mit 800 kW errichten, die mit Erdgas läuft und keinem Notstrom dient. Brauchen Sie eine
    Genehmigung nach dem Elektrizitätsrecht des Landes, und wird es ein vereinfachtes Verfahren?
    **Antwort:** Ja. Die Anlage hat mehr als 500 kW, also ist sie nach § 6 Abs 1 genehmigungspflichtig, es sei denn, eine Ausnahme nach
    § 6 Abs 2 trifft zu. Weil sie höchstens 1000 kW hat, gilt das vereinfachte Verfahren (§ 9 Abs 1 lit b K-ElWOG 2011). -/
theorem frage_krnt_800kw_genehmigung :
    AustrianLawLean.KrntElWOG.genehmigungspflicht ⟨2027, 1, 2⟩ 800 nein nein = ja := by decide

/-- Zur selben Frage: es ist das vereinfachte Verfahren (§ 9 Abs 1 lit b K-ElWOG 2011). -/
theorem frage_krnt_800kw_vereinfacht :
    AustrianLawLean.KrntElWOG.vereinfachtesVerfahren ⟨2027, 1, 2⟩ 800 nein nein nein = ja := by decide

/-- **Frage:** Ihre Genehmigung in Kärnten ist am 10. Jänner 2024 rechtskräftig geworden, und Sie haben mit dem Bau noch nicht begonnen.
    Erlischt die Genehmigung am 12. Jänner 2027?
    **Antwort:** Ja, am 12. Jänner 2027 ist sie erloschen, außer die Behörde hat die Frist verlängert (§ 15 Abs 1 lit a und Abs 2
    K-ElWOG 2011). Die Frist von drei Jahren endet am Sonntag 10. Jänner 2027. Ob sie dann am Montag 11. Jänner endet (§ 33 Abs 2 AVG), sagt
    das Landesgesetz nicht; gilt das, ist am 11. Jänner noch nichts erloschen, sonst schon. -/
theorem frage_krnt_baubeginn_erloeschen :
    AustrianLawLean.KrntElWOG.erloeschenLitA ⟨2024, 1, 10⟩ ⟨2027, 1, 12⟩ nein nein = ja := by decide

/-- **Frage:** Sie wollten 2026 in Oberösterreich eine Wasserkraftanlage mit 350 kW bauen. Brauchten Sie eine elektrizitätsrechtliche Bewilligung?
    **Antwort:** Nein, 2026 nicht; für 2027 ist bei erneuerbarer Energie offen, ob daneben Bundesrecht gilt. Wasserkraftanlagen bis 400 kW sind nach § 6 Abs 2 Z 1 Oö. ElWOG 2006 bewilligungsfrei. Vor der Errichtung müssen Sie das
    Einvernehmen mit dem Netzbetreiber herstellen (§ 6 Abs 4). -/
theorem frage_ooe_wasserkraft_350kw :
    AustrianLawLean.OoeElWOG.bewilligungspflicht ⟨2026, 1, 2⟩ .wasserkraft 350 nein nein nein = nein := by decide

/-- **Frage:** Sie wollten 2026 in Oberösterreich eine Photovoltaikanlage mit 1 200 kW auf dem Dach eines bestehenden Parkdecks errichten.
    Brauchten Sie eine Bewilligung?
    **Antwort:** Nein, 2026 nicht, wenn das Parkdeck eine künstliche Struktur ist, deren Hauptziel nicht die Solarenergie ist. Dann befreit § 6 Abs 2
    Z 1a Oö. ElWOG 2006 auch Anlagen über 1 000 kW. Ohne diese Befreiung brauchen Sie eine Bewilligung. -/
theorem frage_ooe_pv_parkdeck :
    AustrianLawLean.OoeElWOG.bewilligungspflicht ⟨2026, 1, 2⟩ .photovoltaik 1200 nein ja nein = nein := by decide

/-- **Frage:** Ein Verteilernetzbetreiber in Oberösterreich mit 60 000 angeschlossenen Kunden betreibt ein Netz ohne Konzession. Welche Strafe
    droht ihm?
    **Antwort:** Bis zu 20.000 Euro. § 63 Abs 3 Z 5 Oö. ElWOG 2006 nennt den Betrieb ohne Konzession ohne Kundenschwelle; die Schwelle von
    100 000 Kunden gilt in Abs 1 Z 4 für 50 000 bis 100 000 Euro und hier nicht. -/
theorem frage_ooe_netz_ohne_konzession_klein :
    AustrianLawLean.OoeElWOG.Strafen.strafe ⟨2026, 1, 2⟩ 60000 .verteilerGrossUeberlappung ja = .geldstrafe ⟨0, AustrianLawLean.Elektrizitaet.euro 20000⟩ := by decide

/-- **Frage:** Sie wollten 2026 in der Steiermark eine Photovoltaikanlage mit 800 kWp errichten. Brauchten Sie eine Genehmigung?
    **Antwort:** Nein, 2026 nicht. Photovoltaikanlagen mit weniger als 1 000 kWp sind nach § 5 Abs 2 Z 5 StmkElWOG 2005 ausgenommen. Schon bei genau
    1 000 kWp brauchten Sie eine Genehmigung. -/
theorem frage_stmk_pv_800kwp :
    AustrianLawLean.StmkElWOG.genehmigungspflicht ⟨2026, 1, 2⟩ 800 true nein nein = nein := by decide

/-- **Frage:** Ihre Erzeugungsanlage in der Steiermark steht seit dem 20. Mai 2020 still. Erlischt die Genehmigung am 1. Juli 2025?
    **Antwort:** Ja, wenn der Betrieb bis dahin nicht wieder aufgenommen ist, Sie keine Verlängerung beantragt haben und die Behörde die Frist
    nicht verlängert hat. Nach § 17 Abs 1
    Z 2 StmkElWOG 2005 erlischt die Genehmigung, wenn der Betrieb der gesamten Anlage mehr als fünf Jahre unterbrochen ist. Eine Verlängerung
    müssen Sie vor dem Ablauf der Frist am 20. Mai 2025 beantragen (§ 17 Abs 2). -/
theorem frage_stmk_stillstand_erloeschen :
    AustrianLawLean.StmkElWOG.erloeschenZ2 ⟨2020, 5, 20⟩ ⟨2025, 7, 1⟩ nein nein nein = ja := by decide

end AustrianLawLean.Fragen.ElWOGLaender
