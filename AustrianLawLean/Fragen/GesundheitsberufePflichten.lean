import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.MTDG.Pflichten
import AustrianLawLean.PsychThG.Pflichten

/-!
# Fragen: Pflichten in drei Gesundheitsberufen

Beispielfragen an die Module `HebG.Pflichten`, `MTDG.Pflichten` und `PsychThG.Pflichten`. Stand der Vorschriften: 25. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitsberufePflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie sind Hebamme und betreuen eine Hausgeburt. Eine Ärztin ist nicht rechtzeitig erreichbar und es
    besteht Gefahr. Dürfen Sie ohne ärztliche Anordnung ein wehenhemmendes Mittel geben?
    **Antwort:** Ja. Bei Gefahr im Verzug dürfen Hebammen das, wenn ärztliche Hilfe nicht rechtzeitig erreichbar ist
    (§ 5 Abs 2 Hebammengesetz). Ob Sie die Frau rechtzeitig ins Spital bringen könnten, spielt dann keine Rolle. -/
theorem frage_wehenmittel : HebG.Pflichten.ohneAnordnungAm ⟨2026, 12, 25⟩ (.wehenmittel .ja .nein .offen) = some .ja := by decide +kernel

/-- **Frage:** Ein Kind kommt ohne jedes Lebenszeichen mit 480 Gramm zur Welt. Muss die Hebamme die Geburt beim
    Standesamt anzeigen?
    **Antwort:** Nein. Unter 500 Gramm ist das eine Fehlgeburt, und Fehlgeburten sind nicht anzuzeigen (§ 8 Abs 1
    Hebammengesetz). -/
theorem frage_fehlgeburt : HebG.Pflichten.meldepflichtigAm ⟨2026, 12, 25⟩ (HebG.Pflichten.geburtsfall false 480) = some false := by decide +kernel

/-- **Frage:** Kann die Behörde einer Hebamme allein wegen Suchtmittelmissbrauchs, ohne Erwachsenenvertretung oder
    Strafverfahren, die Arbeit vorläufig für ein halbes Jahr verbieten?
    **Antwort:** Nein. Dieses vorläufige Verbot dauert höchstens sechs Wochen und kann um höchstens sechs weitere
    verlängert werden (§ 22a Abs 2 Hebammengesetz). Beginnt es am 2. März 2026, endet es spätestens am 25. Mai 2026. -/
theorem frage_untersagung : HebG.Pflichten.untersagungHoechstens ⟨2026, 3, 2⟩ true none = some ⟨2026, 5, 25⟩ := by decide +kernel

/-- **Frage:** Sie sind Physiotherapeutin, und Ihr Fünfjahreszeitraum beginnt am 1. Jänner 2025. Reichen bis Ende
    2029 insgesamt 50 Stunden Fortbildung?
    **Antwort:** Nein. Innerhalb von fünf Jahren sind mindestens 60 Stunden nötig (§ 38 Abs 1 MTD-Gesetz 2024). -/
theorem frage_fortbildung_mtd : MTDG.Pflichten.fortbildungErfuellt ⟨2025, 1, 1⟩ 50 = some false := by decide +kernel

/-- **Frage:** Sie machen sich als Logopäde selbständig. Reicht eine Haftpflichtversicherung über 300 000 Euro je
    Schadensfall?
    **Antwort:** Nein. Verlangt sind mindestens 400 000 Euro je Versicherungsfall (§ 40 Abs 2 MTD-Gesetz 2024). -/
theorem frage_versicherung_mtd : MTDG.Pflichten.vertragGenuegtAm ⟨2026, 12, 25⟩ ⟨30000000, none, false⟩ = some false := by decide +kernel

/-- **Frage:** Sie sind Diätologin mit eigener Praxis, und die Aufbewahrungsfrist für eine Akte läuft seit dem 1.
    März 2025. Müssen Sie die Akte am 2. März 2035 noch aufbewahren?
    **Antwort:** Nein. Die zehn Jahre sind dann um, und die Akte ist unwiederbringlich zu vernichten (§ 34 Abs 3
    MTD-Gesetz 2024). Ab welchem Tag die Frist läuft, sagt das Gesetz nicht; hier ist der 1. März 2025 angenommen. -/
theorem frage_aufbewahrung_mtd : MTDG.Pflichten.aufbewahren true ⟨2025, 3, 1⟩ ⟨2035, 3, 2⟩ = some false := by decide +kernel

/-- **Frage:** Sie sind Psychotherapeut mit eigener Praxis. Eine erwachsene Patientin erzählt von einer schweren
    Körperverletzung und will keine Anzeige. Eine Anzeige würde das nötige Vertrauen beeinträchtigen, und es besteht
    unmittelbare Gefahr. Müssen Sie nach dem Psychotherapiegesetz anzeigen?
    **Antwort:** Nein. Wegen des beeinträchtigten Vertrauens entfällt die Anzeigepflicht dort auch bei unmittelbarer
    Gefahr. Die Erläuterungen zum Gesetz verlangen dann aber, abzuwägen, ob Sie jemanden informieren müssen. Ob
    andere Pflichten greifen, etwa zur Verhinderung bevorstehender Straftaten, ist hier nicht geprüft. -/
theorem frage_anzeige_psychotherapie :
    PsychThG.Pflichten.anzeigepflichtAm ⟨2026, 12, 25⟩
      { inBerufsausuebung := .ja, begruendet := .ja, fall := .todOderSchwereVerletzung, zugleichZ1 := false, volljaehrig := true, entscheidungsfaehig := true,
        widerspricht := true, gefahr := .ja, vertrauenBeeintraechtigt := .ja, dienstgeberHatAngezeigt := false,
        gegenAngehoerige := false, wohlErfordert := .nein, mitteilungErfolgt := false } = some .nein := by decide +kernel

/-- **Frage:** Sie sind Physiotherapeutin mit eigener Praxis. Eine erwachsene Patientin erzählt von einer schweren
    Körperverletzung, will keine Anzeige, und eine Anzeige würde das nötige Vertrauen beeinträchtigen. Es besteht
    aber unmittelbare Gefahr. Müssen Sie anzeigen?
    **Antwort:** Ja. Wegen ihres Willens oder des Vertrauens entfällt die Pflicht nach dem MTD-Gesetz 2024 nur, wenn
    keine unmittelbare Gefahr besteht. Arbeiten Sie angestellt, genügt Ihre Meldung an den Dienstgeber, wenn dieser
    anzeigt. -/
theorem frage_anzeige_mtd :
    MTDG.Pflichten.anzeigepflichtAm ⟨2026, 12, 25⟩
      { inBerufsausuebung := .ja, begruendet := .ja, fall := .todOderSchwereVerletzung, zugleichZ1 := false, volljaehrig := true, entscheidungsfaehig := true,
        widerspricht := true, gefahr := .ja, vertrauenBeeintraechtigt := .ja, dienstgeberHatAngezeigt := false,
        gegenAngehoerige := false, wohlErfordert := .nein, mitteilungErfolgt := false } = some .ja := by decide +kernel

/-- **Frage:** Ihr 16-jähriges Kind ist in Psychotherapie, versteht die Behandlung und kann selbst darüber
    entscheiden. Dürfen Sie als Mutter die Aufzeichnungen ohne seine Einwilligung ansehen?
    **Antwort:** Nein. Dafür ist die Einwilligung Ihres Kindes nötig (§ 46 Abs 5 Psychotherapiegesetz 2024). -/
theorem frage_einsicht_eltern : PsychThG.Pflichten.einsichtAm ⟨2026, 12, 25⟩ ⟨true, false, .nein, true, false⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre Berechtigung als Psychotherapeutin wurde am 3. März 2026 wegen fehlender Vertrauenswürdigkeit
    rechtskräftig entzogen. Können Sie sich 2030 wieder eintragen lassen?
    **Antwort:** Nein. Nach so einer Entziehung geht das frühestens nach fünf Jahren, also erst nach dem 3. März
    2031 (§ 54 Abs 11 Psychotherapiegesetz 2024). -/
theorem frage_wiedereintragung : PsychThG.Pflichten.wiedereintragungNach54Abs11 true false ⟨2026, 3, 3⟩ ⟨2030, 12, 31⟩ .ja = some .nein := by
  decide +kernel

/-- **Frage:** Sie wurden 2025 in die Liste der Psychotherapeuten eingetragen. Reichen in den ersten fünf Jahren 6
    ECTS-Punkte Fortbildung ohne Supervision?
    **Antwort:** Nein. In den ersten fünf Jahren sind mindestens 2 ECTS-Punkte Supervision nötig (§ 41 Abs 3
    Psychotherapiegesetz 2024). -/
theorem frage_supervision :
    PsychThG.Pflichten.fortbildungErfuellt ⟨2025, 1, 1⟩ ⟨40, 0, 20, 0, true, false, 0, true⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.GesundheitsberufePflichten
