import AustrianLawLean.WLSG.Tatbestaende
import AustrianLawLean.OoePolStG.Tatbestaende
import AustrianLawLean.OoePolStG.Tierhaltung
import AustrianLawLean.StLSG.Tatbestaende
import AustrianLawLean.StLSG.Tierhaltung
import AustrianLawLean.Landespolizeistrafrecht.Tatbestaende

/-!
# Fragen: Was verbieten die Polizeistrafgesetze von Wien, Oberösterreich und der Steiermark?

Die Antworten gelten im Modell (siehe die Köpfe von `WLSG.Tatbestaende`, `OoePolStG.Tatbestaende`,
`OoePolStG.Tierhaltung`, `StLSG.Tatbestaende`, `StLSG.Tierhaltung`) und nur für diese drei Länder, Stand 25. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeistrafTatbestaende

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sitzen in Wien ruhig mit einem Becher in der Fußgängerzone, ohne jemanden anzusprechen, nicht gewerbsmäßig, nicht in einer Gruppe und ohne Kind. Ist das als Bettelei strafbar?
**Antwort:** Nein, nach dem Wiener Landes-Sicherheitsgesetz nicht. Der Verfassungsgerichtshof sagt, dass zumindest die stille Bettelei zur Überbrückung einer Notlage erlaubt bleibt. -/
theorem frage_wien_stille_bettelei :
    AustrianLawLean.WLSG.Tatbestaende.bettelei ⟨2026, 3, 1⟩ ⟨true, true, .nein, .nein, .nein, none, false⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie betteln in Wien ruhig und haben Ihre 13-jährige Tochter dabei. Ändert das etwas?
**Antwort:** Ja, eine Person unter 14 Jahren beim Betteln mitzuführen ist in Wien eine Verwaltungsübertretung. -/
theorem frage_wien_bettelei_mit_kind :
    AustrianLawLean.WLSG.Tatbestaende.bettelei ⟨2026, 3, 1⟩ ⟨true, true, .nein, .nein, .nein, some ⟨2012, 6, 1⟩, false⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie wurden in Wien rechtmäßig weggewiesen und kommen elf Stunden später auf 100 Meter an den Ort heran, um Ihre Jacke zu holen. Ist das strafbar, wenn dieser Grund nicht anerkannt wird?
**Antwort:** Ja, die Rückkehr innerhalb von zwölf Stunden in einen Umkreis von 150 Metern ist in Wien eine Übertretung. Ist die Tat auch gerichtlich strafbar, gilt das nicht. -/
theorem frage_wien_rueckkehr :
    AustrianLawLean.WLSG.Tatbestaende.wegweisungMissachtet ⟨.ja, false, true, 660, 100, .nein⟩ = .ja := by decide

/-- **Frage:** Sie haben in Oberösterreich Musik aufgedreht. Ist das schon deshalb strafbar, weil sie laut war?
**Antwort:** Nein, bestraft wird nur störender Lärm, der ungebührlich erregt wird. Verstößt Ihr Verhalten nicht gegen das, was im Zusammenleben verlangt wird, ist es keine Übertretung nach dem Polizeistrafgesetz. -/
theorem frage_ooe_musik :
    AustrianLawLean.OoePolStG.Tatbestaende.laerm ⟨2026, 3, 1⟩ .ja .nein .ja = some .nein := by
  decide +kernel

/-- **Frage:** Sie halten in Oberösterreich im Rahmen eines Gewerbebetriebs ein gefährliches Tier. Brauchen Sie dafür eine Bewilligung nach dem Polizeistrafgesetz?
**Antwort:** Nein, Haltungen im Rahmen von Tätigkeiten nach der Gewerbeordnung sind in Oberösterreich davon ausgenommen. -/
theorem frage_ooe_gewerbe_tier :
    AustrianLawLean.OoePolStG.Tierhaltung.uebertretung6 ⟨2026, 3, 1⟩ .ja .gewerbeordnung false = some .nein := by
  decide +kernel

/-- **Frage:** Ihr Hund hat in Oberösterreich eine Nachbarin angesprungen. Ist das eine Übertretung nach dem Polizeistrafgesetz?
**Antwort:** Nein, dessen Regel über die Tierhaltung gilt seit dem 28. Juli 2017 nicht für Hunde. Für Hunde gilt stattdessen das Oberösterreichische Hundehaltegesetz. Belästigt Ihr Hund jemanden über das zumutbare Maß hinaus, kann das dort eine Verwaltungsübertretung sein. -/
theorem frage_ooe_hund :
    AustrianLawLean.OoePolStG.Tierhaltung.uebertretung5 ⟨2026, 3, 1⟩ ⟨true, .keine, .ja, .ja, false⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie gehen in der Steiermark mit Ihrem Hund in den Park, mit Maulkorb, aber ohne Leine. Dürfen Sie das?
**Antwort:** Nein, in öffentlichen Parkanlagen müssen Sie den Hund an der Leine führen. Ausgenommen sind gekennzeichnete und eingezäunte Hundewiesen. Für Hunde zu speziellen Zwecken gilt das nicht, soweit die Leine ihrer Verwendung entgegensteht. -/
theorem frage_stmk_park :
    AustrianLawLean.StLSG.Tierhaltung.hundGesichert ⟨2026, 3, 1⟩ .parkanlage true false false false = some false := by
  decide +kernel

/-- **Frage:** Jemand hat Sie in der Steiermark am 2. Februar 2026 beschimpft, und Sie wissen seither, wer es war. Können Sie am 20. März noch einen Strafantrag wegen Ehrenkränkung stellen?
**Antwort:** Nein, die Frist von sechs Wochen ist am 16. März 2026 abgelaufen. -/
theorem frage_stmk_ehrenkraenkung_frist :
    AustrianLawLean.StLSG.Tatbestaende.verfolgbar ⟨2026, 2, 2⟩ (some ⟨2026, 3, 20⟩) = some false := by decide +kernel

/-- **Frage:** Sie haben im Juni 2025 in Graz mit Ihrem Hund gebettelt, um mehr zu bekommen, ohne jemanden anzusprechen. War das damals verboten?
**Antwort:** Nein, nach dem steirischen Landes-Sicherheitsgesetz nicht. Das Verbot, dafür ein Tier mitzunehmen, gilt erst seit dem 13. August 2025. -/
theorem frage_stmk_tier_vor_2025 :
    AustrianLawLean.StLSG.Tatbestaende.bettelei ⟨2025, 6, 1⟩ ⟨true, .nein, .nein, .nein, none, true, false, .ja, false, false, .nein⟩
      = some .nein := by decide +kernel

/-- **Frage:** Sie sitzen in Graz ruhig und ohne jemanden anzusprechen an einem Ort, an dem eine Verordnung der Gemeinde das Betteln untersagt. Ist das strafbar?
**Antwort:** Ja, wenn die Verordnung gültig ist und den Ort erfasst. Die steirische Gemeinde darf an bestimmten öffentlichen Orten auch stilles Betteln untersagen, wenn dort ein Missstand besteht oder zu befürchten ist. Wer dagegen verstößt, begeht eine Verwaltungsübertretung. -/
theorem frage_stmk_bettelverbot_verordnung :
    AustrianLawLean.StLSG.Tatbestaende.bettelei ⟨2026, 3, 1⟩ ⟨true, .nein, .nein, .nein, none, false, false, .nein, false, false, .ja⟩
      = some .ja := by decide +kernel

/-- **Frage:** Sie sind in der Steiermark als Jugendliche oder Jugendlicher zu einer sozialen Leistung bereit gewesen und haben sie nicht erbracht. Kann die Strafe dann höchstens 218 Euro betragen?
**Antwort:** Offen. Das steirische Gesetz nennt 218 Euro nur für den Fall, dass die Zustimmung oder die Wirkung fehlt. Für die Nichterfüllung sagt es nur, dass das Strafverfahren fortgesetzt wird. -/
theorem frage_stmk_jugend_nichterfuellt :
    AustrianLawLean.StLSG.Tatbestaende.jugendFolge .nichtErbracht = .fortsetzungRahmenOffen := by decide

/-- **Frage:** Sie haben in der Steiermark durch verbotenes Betteln Geld bekommen. Muss die Behörde es für verfallen erklären?
**Antwort:** Ja, in der Steiermark ist der Verfall zwingend. In Wien und Oberösterreich ist er nur möglich. -/
theorem frage_stmk_verfall :
    AustrianLawLean.Landespolizeistrafrecht.Tatbestaende.verfallStmk = .muss ∧
    AustrianLawLean.Landespolizeistrafrecht.Tatbestaende.verfallWien = .kann ∧
    AustrianLawLean.Landespolizeistrafrecht.Tatbestaende.verfallOoe = .kann := by decide

end AustrianLawLean.Fragen.PolizeistrafTatbestaende
