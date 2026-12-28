import AustrianLawLean.OoeWBFG.Voraussetzungen
import AustrianLawLean.BgldWFG.Uebernahme

/-!
# Fragen: Wohnbauförderung in Oberösterreich und im Burgenland, wer gefördert werden kann

Beispielfragen an die Module zur förderbaren Person und zu den Fördervoraussetzungen (`OoeWBFG`, `BgldWFG`). Die Antworten
gelten im Modell: Sie sagen nur, was die hier modellierten Voraussetzungen ergeben, nicht, ob eine Förderung tatsächlich
gewährt wird. Richtlinien, Verordnungen und Förderhöhen sind Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungFoerderbar

/-! ## Oberösterreich -/

open AustrianLawLean.OoeWBFG.FoerderbarePerson in
/-- **Frage:** Ich bin Drittstaatsangehörige ohne Staatsvertrag und lebe seit mehr als fünf Jahren in Oberösterreich, habe in
    den letzten fünf Jahren aber nur 40 Monate gearbeitet und 14 Monate Kinderbetreuungsgeld bezogen. Reicht das?
    **Antwort:** Ja. Die Zeiten mit Kinderbetreuungsgeld werden angerechnet (§ 6 Abs 11 Oö. WBFG), zusammen sind es 54
    Monate. Annahme: laufender Bezug, Deutschkenntnisse nachgewiesen, Ansuchen am 11. Jänner 2027. -/
theorem frage_ooe_kinderbetreuungsgeld :
    pruefeAbs9 { muster with letzteFuenfJahre := ⟨40, 14, 0, 0, 0⟩ } musterTag = some .erfuellt := by decide

open AustrianLawLean.OoeWBFG.FoerderbarePerson in
/-- **Frage:** Und wenn ich statt Kinderbetreuungsgeld Notstandshilfe bezogen habe?
    **Antwort:** Nein. Zeiten mit Notstandshilfe werden nach § 6 Abs 11 nicht angerechnet; es bleiben 40 Monate, und ohne
    240 Monate insgesamt fehlt die Voraussetzung. Angenommen ist, dass keine Befreiung nach § 6 Abs 12 oder 13 greift. -/
theorem frage_ooe_notstandshilfe :
    pruefeAbs9 { muster with letzteFuenfJahre := ⟨40, 0, 0, 0, 14⟩ } musterTag = some .nicht := by decide

open AustrianLawLean.OoeWBFG.FoerderbarePerson in
/-- **Frage:** Ich habe den Titel ‚Daueraufenthalt-EU‘ und suche um Wohnbeihilfe an, kann aber keine Deutschkenntnisse
    nachweisen. Bin ich sicher ausgeschlossen?
    **Antwort:** Offen. Nach dem Wortlaut des § 6 Abs 9 Z 3 ja, aber der EuGH (C-94/20) sagt, dass Unionsrecht dem
    entgegensteht, wenn die Wohnbeihilfe eine ‚Kernleistung‘ ist. Das Erstgericht in Linz hat das bejaht, das Berufungsgericht
    hat es offengelassen; eine höchstgerichtliche Entscheidung wurde nicht gefunden. -/
theorem frage_ooe_daueraufenthalt :
    pruefeMitDaueraufenthalt { muster with deutschNachgewiesen := false } true musterTag = some .offen := by decide

open AustrianLawLean.OoeWBFG.Voraussetzungen in
/-- **Frage:** Ich baue als Privatperson ein Eigenheim mit 200 m² Wohnfläche in Oberösterreich. Ist es wegen der Größe
    ausgeschlossen?
    **Antwort:** Nein. Die 150-m²-Grenze des § 6 Abs 2 gilt nicht für Eigenheime natürlicher Personen; die übrigen
    Voraussetzungen sind im Beispiel erfüllt. -/
theorem frage_ooe_grosses_eigenheim :
    errichtung { muster with nutzflaecheQdm := 20000, eigenheim := true } ⟨2027, 1, 11⟩ = some [] := by decide

open AustrianLawLean.OoeWBFG.Voraussetzungen in
/-- **Frage:** Ich habe eine sanierungsgeförderte Wohnung (Förderung als Mieterin oder Eigentümer innerhalb der Wohnung) und
    vermiete sie neu. Muss der neue Mieter unter der Einkommensgrenze bleiben?
    **Antwort:** Nein. Bei Neuvermietungen nach einer Förderung nach § 13 Abs 1 Z 4 gelten § 2 Z 13 lit a und d nicht; er
    muss die Wohnung dauernd selbst bewohnen wollen und volljährig sein (§ 13 Abs 2a). -/
theorem frage_ooe_neuvermietung :
    ueberlassungZulaessig .neuvermietung 4 false ohneAD ⟨2027, 1, 11⟩ = some .ja := by decide

/-! ## Burgenland -/

open AustrianLawLean.BgldWFG.Foerderungswerber in
/-- **Frage:** Ich habe seit sechs Jahren in Österreich steuerpflichtige Einkünfte, meinen Hauptwohnsitz aber erst seit
    kurzem hier. Scheitere ich im Burgenland an den zwei Jahren Hauptwohnsitz?
    **Antwort:** Nein. § 14 Abs 4 Bgld. WFG stellt fünf Jahre steuerpflichtige Einkünfte dem Abs 3 gleich. Annahme: die
    übrigen Voraussetzungen liegen vor. -/
theorem frage_bgld_fuenf_jahre :
    maengel muster ⟨some ⟨2026, 12, 1⟩, false, some ⟨2021, 1, 1⟩⟩ ⟨2027, 1, 11⟩ = some ([], false) := by decide

open AustrianLawLean.BgldWFG.Foerderungswerber in
/-- **Frage:** Ich kaufe im Burgenland ein Eigenheim, mir gehört nur ein Viertel, meiner Lebensgefährtin ein weiteres
    Viertel. Reicht das?
    **Antwort:** Ja. Bei Paaren genügt gemeinsames Hälfteeigentum (§ 14 Abs 5). Annahme: die übrigen Voraussetzungen liegen
    vor. -/
theorem frage_bgld_haelfte :
    maengel muster musterNachweis ⟨2027, 1, 11⟩ = some ([], false) := by decide

open AustrianLawLean.BgldWFG.Uebernahme in
/-- **Frage:** Ich will im Burgenland das laufende Förderungsdarlehen einer Privatperson übernehmen, das Land hat noch nicht
    zugestimmt. Geht das?
    **Antwort:** Nein. Die Übernahme ist nur mit Zustimmung des Landes möglich (§ 7 Abs 1 Bgld. WFG), auch wenn alle
    Einkommensgrenzen passen. -/
theorem frage_bgld_uebernahme :
    uebernahme { muster with zustimmungDesLandes := false } ⟨2027, 1, 11⟩ = some .ohneZustimmung := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungFoerderbar
