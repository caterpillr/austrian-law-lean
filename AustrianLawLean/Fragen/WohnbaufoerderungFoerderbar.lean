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
/-- **Frage:** Ich bin Drittstaatsangehörige ohne Staatsvertrag und lebe seit mehr als fünf Jahren in Oberösterreich. In den
    letzten fünf Jahren habe ich 40 Monate gearbeitet und 14 Monate Kinderbetreuungsgeld bezogen. Reicht das für die
    Wohnbauförderung?
    **Antwort:** Ja, für die 54 Monate, weil Zeiten mit Kinderbetreuungsgeld mitzählen. Sie brauchen noch den laufenden
    Bezug, Deutschkenntnisse und den rechtmäßigen Aufenthalt aller im Haushalt. Ein Anspruch auf Förderung folgt daraus
    nicht. -/
theorem frage_ooe_kinderbetreuungsgeld :
    pruefeAbs9 { muster with letzteFuenfJahre := ⟨40, 14, 0, 0, 0⟩ } musterTag = some .erfuellt := by decide

open AustrianLawLean.OoeWBFG.FoerderbarePerson in
/-- **Frage:** Und wenn ich in Oberösterreich statt Kinderbetreuungsgeld Notstandshilfe bekommen habe?
    **Antwort:** Nein, dann reicht es nicht. Diese Zeit zählt nicht, es bleiben 40 Monate. Ausreichen würden sonst nur mehr
    als 240 Monate insgesamt oder eine gesetzliche Ausnahme. -/
theorem frage_ooe_notstandshilfe :
    pruefeAbs9 { muster with letzteFuenfJahre := ⟨40, 0, 0, 0, 14⟩ } musterTag = some .nicht := by decide

open AustrianLawLean.OoeWBFG.FoerderbarePerson in
/-- **Frage:** Ich habe den Titel ‚Daueraufenthalt-EU‘ und suche in Oberösterreich um Wohnbeihilfe an, kann aber keine
    Deutschkenntnisse nachweisen. Bin ich sicher ausgeschlossen?
    **Antwort:** Offen. Das Landesgesetz verlangt den Nachweis. Ist die Wohnbeihilfe aber eine Kernleistung, darf man ihn
    nach dem Europäischen Gerichtshof von Ihnen nicht verlangen. Ob sie das ist, ist nicht abschließend geklärt. -/
theorem frage_ooe_daueraufenthalt :
    pruefeAbs9 { muster with deutschNachgewiesen := false, daueraufenthaltEU := true } musterTag = some .offen := by decide

open AustrianLawLean.OoeWBFG.Voraussetzungen in
/-- **Frage:** Ich baue in Oberösterreich privat ein Eigenheim mit 200 m² Wohnfläche. Bin ich wegen der Größe von der
    Förderung ausgeschlossen?
    **Antwort:** Nein. Die Grenze von 150 m² gilt nicht für Eigenheime von Privatpersonen. Die übrigen Voraussetzungen
    müssen trotzdem erfüllt sein. -/
theorem frage_ooe_grosses_eigenheim :
    errichtung { muster with nutzflaecheQdm := 20000, eigenheim := true } ⟨2027, 1, 11⟩ = some [] := by decide

open AustrianLawLean.OoeWBFG.Voraussetzungen in
/-- **Frage:** Meine Wohnung in Oberösterreich wurde mit Sanierungsförderung saniert und ich vermiete sie neu. Muss der neue
    Mieter unter der Einkommensgrenze bleiben?
    **Antwort:** Nein. Bei dieser Neuvermietung zählt sein Einkommen nicht. Er muss volljährig sein und die Wohnung dauernd
    selbst bewohnen wollen. -/
theorem frage_ooe_neuvermietung :
    ueberlassungZulaessig .neuvermietung 4 false ohneAD ⟨2027, 1, 11⟩ = some .ja := by decide

/-! ## Burgenland -/

open AustrianLawLean.BgldWFG.Foerderungswerber in
/-- **Frage:** Ich habe seit sechs Jahren in Österreich steuerpflichtige Einkünfte, meinen Hauptwohnsitz aber erst seit
    Kurzem hier. Scheitere ich im Burgenland an den zwei Jahren Hauptwohnsitz?
    **Antwort:** Nein. Seit mindestens fünf Jahren steuerpflichtige Einkünfte ersetzen sie. Die anderen Voraussetzungen
    müssen trotzdem erfüllt sein. -/
theorem frage_bgld_fuenf_jahre :
    maengel muster ⟨some ⟨2026, 12, 1⟩, false, some ⟨2021, 1, 1⟩⟩ ⟨2027, 1, 11⟩ = some ([], false) := by decide

open AustrianLawLean.BgldWFG.Foerderungswerber in
/-- **Frage:** Ich kaufe im Burgenland ein Eigenheim. Mir gehört ein Viertel, meiner Lebensgefährtin ein weiteres Viertel.
    Reicht das für die Förderung?
    **Antwort:** Ja, für diese Voraussetzung. Bei Paaren genügt es, wenn beide zusammen die Hälfte haben. Die anderen
    Voraussetzungen müssen trotzdem erfüllt sein. -/
theorem frage_bgld_haelfte :
    maengel muster musterNachweis ⟨2027, 1, 11⟩ = some ([], false) := by decide

open AustrianLawLean.BgldWFG.Uebernahme in
/-- **Frage:** Ich will im Burgenland das laufende Förderungsdarlehen einer Privatperson übernehmen, das Land hat noch nicht
    zugestimmt. Geht das?
    **Antwort:** Nein, noch nicht. Die Übernahme ist nur mit Zustimmung des Landes möglich, auch wenn Ihr Einkommen passt. -/
theorem frage_bgld_uebernahme :
    uebernahme { muster with zustimmungDesLandes := false } ⟨2027, 1, 11⟩ = some .ohneZustimmung := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungFoerderbar
