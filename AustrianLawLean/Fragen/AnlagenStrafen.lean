import AustrianLawLean.BgldIPPC.Strafen
import AustrianLawLean.KrntIPPC.Strafen
import AustrianLawLean.WrIPPC.Strafen

/-!
# Fragen: Strafen nach den IPPC-Anlagengesetzen von Burgenland, Kärnten und Wien

Beispielfragen an die Module `BgldIPPC.Strafen`, `KrntIPPC.Strafen` und `WrIPPC.Strafen`. Die Antworten gelten im Modell (siehe
Dateiköpfe); Tatsachen (Tatbestand, Tatzeit, Wiederholungsfall) und die Frage der gerichtlichen Strafbarkeit gibt der Aufrufer an,
hier jeweils: kein gerichtliches Delikt. Stand: Landesrecht laut RIS am 29. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AnlagenStrafen

open AustrianLawLean.BgldIPPC.Strafen in
/-- **Frage:** Sie betreiben in Burgenland eine IPPC-Anlage ohne die nötige Bewilligung. Wie hoch kann die Geldstrafe sein?
**Antwort:** Bis zu 3 500 Euro, wenn die Tat keine gerichtlich strafbare Handlung ist (§ 29 Abs 1 Burgenländisches IPPC-Anlagen-,
SEVESO III-Betriebe- und Umweltinformationsgesetz, Ziffer 1). -/
theorem frage_bgld_ohne_bewilligung :
    strafe ⟨2026, 6, 1⟩ .ja .nein = .geldstrafeBis 3500 := by
  decide

open AustrianLawLean.BgldIPPC.Strafen in
/-- **Frage:** Sie haben in Burgenland im Jahr 2020 eine Anlage ohne Bewilligung betrieben. Gilt schon die heutige Strafnorm?
**Antwort:** Das ist offen. Für Taten vor dem 27. April 2021 gilt eine Vorfassung des § 29, die nicht gelesen ist. -/
theorem frage_bgld_altfall :
    strafe ⟨2020, 6, 1⟩ .ja .nein = .vorFassung := by
  decide

open AustrianLawLean.KrntIPPC.Strafen in
/-- **Frage:** Sie betreiben in Kärnten eine IPPC-Anlage und zeigen deren Auflassung nicht an. Wie hoch kann die Geldstrafe sein?
**Antwort:** Bis zu 10 000 Euro (§ 10 Abs 1 lit a und Abs 2 Kärntner IPPC-Anlagengesetz). Ersatzfreiheitsstrafe gibt es nicht (Abs 3). -/
theorem frage_ktn_auflassung :
    strafe ⟨2026, 6, 1⟩ .allgemein .ja .nein = .geldstrafeBis 10000 := by
  decide

open AustrianLawLean.KrntIPPC.Strafen in
/-- **Frage:** Sie verletzen in Kärnten die Vermeidungspflichten nach dem Bundes-Umwelthaftungsgesetz für eine IPPC-Anlage.
Wie hoch kann die Strafe sein?
**Antwort:** Bis zu 35 000 Euro (§ 10 Abs 2a lit a Kärntner IPPC-Anlagengesetz). Das gilt nur, wenn die Tat keine gerichtlich
strafbare Handlung ist (§ 22 Abs 1 VStG). -/
theorem frage_ktn_vermeidung :
    strafe ⟨2026, 6, 1⟩ .vermeidung .ja .nein = .geldstrafeBis 35000 := by
  decide

open AustrianLawLean.WrIPPC.Strafen in
/-- **Frage:** Sie betreiben in Wien eine genehmigungspflichtige Anlage ohne Genehmigung und wurden dafür schon einmal bestraft.
Wie hoch kann die Strafe sein?
**Antwort:** Bis zu 35 000 Euro (§ 17 Abs 1 Wiener IPPC-Anlagengesetz 2013, Wiederholungsfall). Ob es ein Wiederholungsfall ist,
bestimmt das Gesetz nicht; das Modell nimmt die Tatsache als Eingabe. -/
theorem frage_wien_wiederholung :
    strafe ⟨2026, 6, 1⟩ .abs1 true .ja .nein = .geldstrafeBis 35000 := by
  decide

open AustrianLawLean.WrIPPC.Strafen in
/-- **Frage:** Sie haben in Wien eine Änderung Ihrer Anlage nicht vier Wochen vor ihrer Ausführung angezeigt, und es ist das erste Mal.
Wie hoch kann die Strafe sein?
**Antwort:** Bis zu 7 000 Euro (§ 17 Abs 2 Z 1 Wiener IPPC-Anlagengesetz 2013). -/
theorem frage_wien_aenderung :
    strafe ⟨2026, 6, 1⟩ .abs2 false .ja .nein = .geldstrafeBis 7000 := by
  decide

end AustrianLawLean.Fragen.AnlagenStrafen
