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

/-- **Frage:** Ich bin Hebamme. Bei einer Hausgeburt ist eine Ärztin nicht rechtzeitig erreichbar und es besteht Gefahr. Darf ich ohne
    ärztliche Anordnung ein wehenhemmendes Mittel geben?
    **Antwort:** Ja. Bei Gefahr im Verzug genügt nach § 5 Abs 2 HebG, dass ärztliche Hilfe nicht rechtzeitig erreichbar ist. Auf die
    Einweisung in eine Krankenanstalt kommt es dann nicht an. -/
theorem frage_wehenmittel : HebG.Pflichten.ohneAnordnungAm ⟨2026, 12, 25⟩ (.wehenmittel .ja .nein .offen) = some .ja := by decide +kernel

/-- **Frage:** Ein Kind kommt ohne jedes Lebenszeichen mit 480 Gramm zur Welt. Muss die Hebamme die Geburt beim Standesamt anzeigen?
    **Antwort:** Nein. Unter 500 Gramm ist es eine Fehlgeburt, und Fehlgeburten sind nach § 8 Abs 1 HebG nicht anzuzeigen. -/
theorem frage_fehlgeburt : HebG.Pflichten.meldepflichtigAm ⟨2026, 12, 25⟩ (HebG.Pflichten.geburtsfall false 480) = some false := by decide +kernel

/-- **Frage:** Kann eine vorläufige Untersagung allein wegen Suchtmittelmissbrauchs (ohne Erwachsenenvertretung oder Strafverfahren)
    ein halbes Jahr dauern?
    **Antwort:** Nein. Die Untersagung nach § 22a Abs 2 HebG dauert höchstens sechs Wochen und kann um höchstens weitere sechs Wochen
    verlängert werden. Bei Beginn am 2. März 2026 ist spätestens am 25. Mai 2026 Schluss. Anders bei der Untersagung nach § 22a Abs 1:
    Sie gilt bis zum rechtskräftigen Abschluss des Verfahrens. -/
theorem frage_untersagung : HebG.Pflichten.untersagungHoechstens ⟨2026, 3, 2⟩ true none = some ⟨2026, 5, 25⟩ := by decide +kernel

/-- **Frage:** Ich bin Physiotherapeutin, mein Fünfjahreszeitraum beginnt am 1. Jänner 2025. Reicht es, wenn ich bis zu seinem Ende
    (Ende 2029) 50 Stunden Fortbildung besucht habe?
    **Antwort:** Nein. Nach § 38 Abs 1 MTD-Gesetz 2024 sind innerhalb von fünf Jahren mindestens 60 Stunden nötig. -/
theorem frage_fortbildung_mtd : MTDG.Pflichten.fortbildungErfuellt ⟨2025, 1, 1⟩ 50 = some false := by decide +kernel

/-- **Frage:** Ich mache mich als Logopäde selbständig. Reicht eine Haftpflichtversicherung über 300 000 Euro je Schadensfall?
    **Antwort:** Nein. § 40 Abs 2 Z 1 MTD-Gesetz 2024 verlangt mindestens 400 000 Euro je Versicherungsfall. -/
theorem frage_versicherung_mtd : MTDG.Pflichten.vertragGenuegtAm ⟨2026, 12, 25⟩ ⟨30000000, none, false⟩ = some false := by decide +kernel

/-- **Frage:** Ich bin Diätologin mit eigener Praxis. Ein Befund liegt seit mehr als zehn Jahren im Archiv (Beginn der Aufbewahrung am
    1. März 2025 angenommen, gefragt am 2. März 2035). Muss ich ihn noch aufbewahren?
    **Antwort:** Nein, die Aufbewahrungspflicht nach § 34 Abs 3 MTD-Gesetz 2024 ist dann abgelaufen, und die Dokumentation ist zu
    vernichten. Ab welchem Tag die zehn Jahre laufen, sagt das Gesetz nicht. -/
theorem frage_aufbewahrung_mtd : MTDG.Pflichten.aufbewahren true ⟨2025, 3, 1⟩ ⟨2035, 3, 2⟩ = some false := by decide +kernel

/-- **Frage:** Ich bin Psychotherapeut in eigener Praxis. Eine erwachsene Patientin erzählt, dass sie körperlich schwer verletzt wurde,
    will aber keine Anzeige. Die Behandlung braucht ihr Vertrauen, eine Anzeige würde sie beeinträchtigen, und es besteht unmittelbare
    Gefahr. Muss ich nach dem Psychotherapiegesetz anzeigen?
    **Antwort:** Nein, eine Anzeigepflicht besteht nach dem Wortlaut von § 45 Abs 6 Z 2 PThG 2024 nicht: Anders als bei Hebammen und
    MTD-Berufen steht dort keine Ausnahme für unmittelbare Gefahr. Frei von Verantwortung sind Sie damit nicht: Nach den Erläuterungen
    zum Gesetz müssen Sie bei unmittelbarer Gefahr abwägen, ob eine Anzeige oder eine andere Information Dritter nötig ist. Andere
    Pflichten, etwa zur Verhinderung bevorstehender Straftaten (§ 286 StGB), sind hier nicht geprüft. -/
theorem frage_anzeige_psychotherapie :
    PsychThG.Pflichten.anzeigepflichtAm ⟨2026, 12, 25⟩
      { begruendet := .ja, fall := .todOderSchwereVerletzung, zugleichZ1 := false, volljaehrig := true, entscheidungsfaehig := true,
        widerspricht := true, gefahr := .ja, vertrauenBeeintraechtigt := .ja, dienstgeberHatAngezeigt := false,
        gegenAngehoerige := false, wohlErfordert := .nein, mitteilungErfolgt := false } = some .nein := by decide +kernel

/-- **Frage:** Und wenn mir das als Physiotherapeutin in eigener Praxis passiert: Muss ich dann anzeigen?
    **Antwort:** Ja. Nach § 37 Abs 2 MTD-Gesetz 2024 entfällt die Pflicht wegen des Willens oder des Vertrauensverhältnisses nur, wenn
    keine unmittelbare Gefahr besteht. Im Dienstverhältnis genügt stattdessen die Meldung an den Dienstgeber, wenn dieser anzeigt. -/
theorem frage_anzeige_mtd :
    MTDG.Pflichten.anzeigepflichtAm ⟨2026, 12, 25⟩
      { begruendet := .ja, fall := .todOderSchwereVerletzung, zugleichZ1 := false, volljaehrig := true, entscheidungsfaehig := true,
        widerspricht := true, gefahr := .ja, vertrauenBeeintraechtigt := .ja, dienstgeberHatAngezeigt := false,
        gegenAngehoerige := false, wohlErfordert := .nein, mitteilungErfolgt := false } = some .ja := by decide +kernel

/-- **Frage:** Darf ich als Mutter die Aufzeichnungen über die Psychotherapie meines 16-jährigen Kindes ohne dessen Einwilligung sehen,
    wenn es die Behandlung selbst versteht und darüber entscheiden kann?
    **Antwort:** Nein. Dafür ist nach § 46 Abs 5 PThG 2024 die Einwilligung des Kindes nötig. -/
theorem frage_einsicht_eltern : PsychThG.Pflichten.einsichtAm ⟨2026, 12, 25⟩ ⟨true, false, .nein, true, false⟩ = some .nein := by decide +kernel

/-- **Frage:** Meine Berufsberechtigung als Psychotherapeutin wurde am 3. März 2026 wegen fehlender Vertrauenswürdigkeit rechtskräftig
    entzogen. Kann ich mich 2030 wieder in die Berufsliste eintragen lassen?
    **Antwort:** Nein. Nach § 54 Abs 11 PThG 2024 geht das frühestens nach Ablauf von fünf Jahren, also erst nach dem 3. März 2031. -/
theorem frage_wiedereintragung : PsychThG.Pflichten.wiedereintragungNach54Abs11 true ⟨2026, 3, 3⟩ ⟨2030, 12, 31⟩ .ja = some .nein := by
  decide +kernel

/-- **Frage:** Ich wurde 2025 in die Berufsliste eingetragen. Reicht es, wenn ich in den ersten fünf Jahren 6 ECTS Fortbildung nur aus
    Intervision und Seminaren sammle, ohne Supervision?
    **Antwort:** Nein. In den ersten fünf Jahren sind nach § 41 Abs 3 PThG 2024 mindestens 2 ECTS Supervision nötig. -/
theorem frage_supervision :
    PsychThG.Pflichten.fortbildungErfuellt ⟨2025, 1, 1⟩ ⟨40, 0, 20, 0, true, false, 0, true⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.GesundheitsberufePflichten
