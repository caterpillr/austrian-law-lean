import AustrianLawLean.SbgJagdrAbgG.Abgabe
import AustrianLawLean.StmkKanalG.Anschluss
import AustrianLawLean.VbgAbgG.Strafen

/-!
# Fragen: Jagdrechtsabgabe Salzburg, Kanalanschluss Steiermark, Strafen nach dem Vorarlberger Abgabengesetz

Beispielfragen an die Module `SbgJagdrAbgG.Abgabe`, `StmkKanalG.Anschluss` und `VbgAbgG.Strafen`.
Die Antworten gelten in der Fassung vom 31. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AbgabenKanalJagdVbg

open AustrianLawLean.SbgJagdrAbgG
open AustrianLawLean.StmkKanalG
open AustrianLawLean.VbgAbgG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie haben in Salzburg eine Eigenjagd mit 120 Hektar. Zahlen Sie mehr als 162 Euro Jagdrechtsabgabe?
    **Antwort:** Nein. Die Abgabe beträgt 0,64 Euro je Hektar, das wären 76,80 Euro. Sie zahlen den Mindestbetrag von 162 Euro (§ 2 Abs 2 Sbg. Jagdrechtsabgabegesetz). Die Landesregierung kann die Beträge durch Verordnung anpassen. -/
theorem frage_sbg_jagd_mindestbetrag :
    abgabeFuerJahr gesetzText ⟨2026, 1, 1⟩ false false 1200000 = some 16200 := by decide

/-- **Frage:** Sie pachten in der Stadt Salzburg ein Gemeinschaftsjagdgebiet mit 1 000 Hektar. Was zahlen Sie pro Jahr?
    **Antwort:** Sie zahlen 320 Euro: 0,32 Euro je Hektar (§ 2 Abs 2 Sbg. Jagdrechtsabgabegesetz). Die Landesregierung kann die Beträge durch Verordnung anpassen. -/
theorem frage_sbg_jagd_stadt_gemeinschaft :
    abgabeFuerJahr gesetzText ⟨2026, 1, 1⟩ true true 10000000 = some 32000 := by decide

/-- **Frage:** Sie besitzen in der Stadt Salzburg eine Eigenjagd mit 1 000 Hektar. Zahlen Sie dann 0,32 Euro je Hektar?
    **Antwort:** Das ist offen. § 2 Abs 2 nennt den Satz von 0,32 Euro nur „in der Stadt Salzburg“ neben den Gemeinschaftsjagdgebieten, und der Wortlaut sagt nicht, ob er auch für Eigenjagden gilt. -/
theorem frage_sbg_jagd_stadt_eigenjagd :
    abgabeFuerJahr gesetzText ⟨2026, 1, 1⟩ false true 10000000 = none := by decide

/-- **Frage:** Sie müssen in Salzburg die Jagdrechtsabgabe für 2028 zahlen. Können Sie am 17. Juli 2028 noch zahlen?
    **Antwort:** Ja. Der 15. Juli 2028 ist ein Samstag, daher ist Montag, der 17. Juli, der letzte Tag (§ 4 Abs 4 Sbg. Jagdrechtsabgabegesetz, § 108 Abs 3 Bundesabgabenordnung). -/
theorem frage_sbg_jagd_frist_wochenende :
    zahlungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 17⟩ = some .ja := by decide

/-- **Frage:** Ihr bebautes Grundstück in der Steiermark liegt 80 Meter vom Kanalstrang. Müssen Sie anschließen?
    **Antwort:** Ja, wenn die Gemeinde eine öffentliche Kanalanlage betreibt oder errichtet. Das Schmutzwasser müssen Sie dann über den Kanal ableiten (§ 4 Abs 1 Steiermärkisches Kanalgesetz 1988). Regenwasser leiten Sie nur ab, wenn eine Regenwasser- oder Mischwasserkanalisation vorhanden ist (§ 4 Abs 2). Das gilt nicht, wenn die Baubehörde eine Ausnahme erteilt hat (§ 4 Abs 5) oder der Anschluss nur mit unverhältnismäßig hohen Kosten möglich wäre (§ 4 Abs 5a). -/
theorem frage_stmk_kanal_80_meter :
    anschlussPflicht ⟨2026, 12, 31⟩
      { bebaut := true, abstandCm := 8000, bauland := false, baulandErschlossen := false,
        kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .ja := by decide

/-- **Frage:** Ihr bebautes Grundstück in der Steiermark liegt 300 Meter vom Kanalstrang außerhalb des Baulands. Die Gemeinde zahlt den Mehraufwand nicht. Müssen Sie anschließen?
    **Antwort:** Das ist offen. Außerhalb von 100 Metern besteht eine Pflicht jedenfalls dann, wenn die Gemeinde den Mehraufwand trägt und die Leitung Teil der öffentlichen Kanalanlage wird (§ 4 Abs 3). Dass es sonst keine gibt, sagt das Gesetz nicht ausdrücklich. -/
theorem frage_stmk_kanal_300_meter :
    anschlussPflicht ⟨2026, 12, 31⟩
      { bebaut := true, abstandCm := 30000, bauland := false, baulandErschlossen := false,
        kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .offen := by decide

/-- **Frage:** Ihr bebautes Grundstück in der Steiermark liegt 150 Meter vom Kanalstrang, in einem durch einen Kanalstrang erschlossenen zusammenhängenden Baulandbereich. Müssen Sie anschließen, und wer zahlt die Hausleitung?
    **Antwort:** Ja, der Abstand spielt dann keine Rolle (§ 4 Abs 1 Satz 3). Die Kosten der Hauskanalanlage tragen Sie nur bis 100 Meter (§ 4 Abs 1 Satz 4). Das gilt nicht, wenn die Baubehörde eine Ausnahme erteilt hat (§ 4 Abs 5) oder der Anschluss nur mit unverhältnismäßig hohen Kosten möglich wäre (§ 4 Abs 5a). -/
theorem frage_stmk_kanal_bauland_kosten :
    anschlussPflicht ⟨2026, 12, 31⟩
      { bebaut := true, abstandCm := 15000, bauland := true, baulandErschlossen := true,
        kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .ja ∧
    kostenLaengeCm ⟨2026, 12, 31⟩
      { bebaut := true, abstandCm := 15000, bauland := true, baulandErschlossen := true,
        kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } 15000 = some 10000 := by
  decide

/-- **Frage:** Sie haben in Vorarlberg vorsätzlich 40 000 Euro Landesabgabe verkürzt. Wie hoch kann die Geldstrafe sein, und droht Haft?
    **Antwort:** Die Geldstrafe kann bis zu 60 000 Euro betragen, weil das Zweifache (80 000 Euro) über dem Höchstbetrag liegt (§ 10 Abs 2 Vlbg. Abgabengesetz). Eine Freiheitsstrafe von bis zu vier Wochen ist möglich, weil die Verkürzung über 30 000 Euro liegt (§ 10 Abs 3). Das gilt, soweit die einzelnen Abgabenvorschriften nichts anderes bestimmen (§ 3). -/
theorem frage_vlbg_hinterziehung_haft :
    hinterziehungRahmen ⟨2026, 12, 31⟩ 4000000 false = some { geldMaxCent := 6000000, freiheit := true } := by decide

/-- **Frage:** Sie haben in Vorarlberg fahrlässig 20 000 Euro Abgaben zu wenig angegeben. Kann gegen Sie eine Freiheitsstrafe verhängt werden?
    **Antwort:** Nein. Die Geldstrafe kann bis zu 20 000 Euro betragen, eine Freiheitsstrafe als Strafe ist nicht vorgesehen (§ 11 Abs 3 Vlbg. Abgabengesetz). Wird die Geldstrafe nicht bezahlt, kann aber eine Ersatzfreiheitsstrafe folgen (§ 16 VStG). Das gilt, soweit die einzelnen Abgabenvorschriften nichts anderes bestimmen (§ 3). -/
theorem frage_vlbg_fahrlaessig :
    fahrlaessigRahmen ⟨2026, 12, 31⟩ 2000000 = some { geldMaxCent := 2000000, freiheit := false } := by decide

/-- **Frage:** Sie sind Steuerberaterin oder Steuerberater in Vorarlberg und haben fahrlässig die Abgabe eines Klienten verkürzt. Sind Sie strafbar?
    **Antwort:** Das ist offen. Als berufsmäßiger Parteienvertreter sind Sie nur strafbar, wenn Sie ein schweres Verschulden trifft (§ 11 Abs 2 Vlbg. Abgabengesetz); ob es vorliegt, hängt vom Einzelfall ab. Haben die einzelnen Abgabenvorschriften eine andere Regel, geht diese vor (§ 3). -/
theorem frage_vlbg_berufsvertreter :
    fahrlaessigVerstoss .ja true .offen true true = .offen := by decide

end AustrianLawLean.Fragen.AbgabenKanalJagdVbg
