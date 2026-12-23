import AustrianLawLean.WrAufzG.Pruefung
import AustrianLawLean.KtnAG.Pruefung
import AustrianLawLean.OoeAufzG.Pruefung
import AustrianLawLean.NOeAufzO.Pruefung
import AustrianLawLean.TirAufzHG.Pruefung

/-!
# Fragen: Aufzüge und Hebeanlagen der Länder

Beispielfragen an die Module der Aufzugsgesetze von Wien, Kärnten, Tirol, Oberösterreich und Niederösterreich. Die Antworten
gelten im Modell (siehe Dateikopf der Module) für die dort genannte Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aufzuege

open AustrianLawLean.Grundlagen.Wertung

/-! ## Aufzüge: Prüfpflicht und Prüffristen -/

open AustrianLawLean.WrAufzG.Pruefung in
/-- **Frage:** In Wien hängt der Fahrkorb meines Personenaufzugs an einem einzigen Tragmittel, und der Aufzug liegt nicht
    innerhalb einer Nutzungseinheit. Muss er alle sechs Monate überprüft werden (Stichtag 2026)?
    **Antwort:** Ja, nach § 11 Abs 2 des Wiener Aufzugsgesetzes 2006 beträgt der Abstand sechs Monate. -/
theorem frage_wien_tragmittel_sechs_monate :
    intervall ⟨2026, 1, 15⟩ .personenMitEinemTragmittel false = some 6 := by decide

open AustrianLawLean.WrAufzG.Pruefung in
/-- **Frage:** Der Stichtag für die Überprüfung meines Wiener Aufzugs, der durchgehend in Betrieb ist, war der 15. Jänner 2026. Ist eine Überprüfung am
    16. April 2026 noch rechtzeitig?
    **Antwort:** Nein, die Frist darf um höchstens drei Monate überschritten werden; am 15. April 2026, einem Mittwoch, wäre sie
    noch rechtzeitig gewesen. -/
theorem frage_wien_drei_monate_und_ein_tag :
    rechtzeitig false ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .nein ∧ rechtzeitig false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .ja := by decide +kernel

open AustrianLawLean.KtnAG.Pruefung in
/-- **Frage:** Ein Kleingüteraufzug in Kärnten hat 90 kg Nutzmasse. Genügt eine Überprüfung alle drei Jahre (Stichtag 2026)?
    **Antwort:** Ja, nach § 8 Abs 3 des Kärntner Aufzugsgesetzes ist er zumindest alle drei Jahre (36 Monate) zu überprüfen,
    weil die Nutzmasse höchstens 100 kg beträgt. -/
theorem frage_kaernten_kleingueter_drei_jahre :
    intervall ⟨2026, 1, 15⟩ (kleinGueterGruppe 90) = some 36 := by decide

/-- **Frage:** Darf ein Güteraufzug (kein Kleingüteraufzug) in Wien seltener überprüft werden als in Tirol?
    **Antwort:** Ja. Wien verlangt die Überprüfung alle 24 Monate (§ 11 Abs 2), Tirol zumindest einmal jährlich (§ 10 Abs 3). -/
theorem frage_gueteraufzug_wien_tirol :
    WrAufzG.Pruefung.intervall ⟨2027, 1, 15⟩ .gueterUndHubtisch false = some 24 ∧
      TirAufzHG.Pruefung.intervall ⟨2027, 1, 15⟩ .aufzugOderHebeeinrichtung = some 12 := by decide

open AustrianLawLean.OoeAufzG.Pruefung in
/-- **Frage:** Ist in Oberösterreich eine Überprüfung ein Jahr nach der letzten noch rechtzeitig?
    **Antwort:** Offen. Das Oö. Aufzugsgesetz 1998 nennt in § 8 Abs 1 keine Zeitabstände; die Landesregierung kann sie durch
    Verordnung regeln, und eine solche Verordnung ist nicht gelesen. -/
theorem frage_ooe_ohne_verordnung_offen :
    rechtzeitig none none ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = .offen := by decide +kernel

open AustrianLawLean.NOeAufzO.Pruefung in
/-- **Frage:** Ist in Niederösterreich eine Überprüfung ein Jahr nach der letzten noch rechtzeitig, wenn keine Verordnungsfrist
    bekannt ist?
    **Antwort:** Offen. § 7 Abs 1 der NÖ Aufzugsordnung 2016 lässt die Zeitabstände von der Landesregierung durch Verordnung
    festlegen; ohne sie bleibt die Rechtzeitigkeit im Modell offen. -/
theorem frage_noe_ohne_verordnung_offen :
    rechtzeitig none ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = .offen := by decide +kernel

end AustrianLawLean.Fragen.Aufzuege
