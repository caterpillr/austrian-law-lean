import AustrianLawLean.NOeHSchG.Hinweisgeber
import AustrianLawLean.VbgHSchG.Hinweisgeber

/-!
# Fragen: Hinweisgeberschutz in Niederösterreich und Vorarlberg

Beispielfragen an die Module `NOeHSchG` und `VbgHSchG`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HinweisgeberLaender2

open AustrianLawLean.Grundlagen

/-! ## Niederösterreich -/

open AustrianLawLean.NOeHSchG.Hinweisgeber in
/-- **Frage:** Eine Gemeinde in Niederösterreich hat 12 000 Einwohner und 40 Arbeitnehmer. Muss sie eine interne Meldestelle einrichten?
    **Antwort:** Nein. Eine Gemeinde ist nur verpflichtet, wenn sie mindestens 10 000 Einwohner und mindestens 50 Arbeitnehmer hat (§ 9 Abs 1 Z 2 NÖ HSchG). Mit 40 Arbeitnehmern bleibt sie frei. -/
theorem frage_noe_gemeinde :
    internePflicht (.gemeinde 12000 40) = .nein ∧ internePflicht (.gemeinde 12000 50) = .ja := by decide +kernel

open AustrianLawLean.NOeHSchG.Hinweisgeber in
/-- **Frage:** Ihre Meldung an die interne Stelle in Niederösterreich ist am Montag, 2. März 2026, eingegangen und am Donnerstag, 5. März 2026 bestätigt worden. Bis wann muss die Stelle Ihnen eine Rückmeldung geben?
    **Antwort:** Bis Freitag, 5. Juni 2026. Die Frist läuft drei Monate ab der Bestätigung (§ 10 Abs 1 Z 4 NÖ HSchG). Am Samstag, 6. Juni, ist es zu spät. -/
theorem frage_noe_rueckmeldung :
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 5⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 6⟩ : Datum).toTag) = some .nein := by
  decide +kernel

open AustrianLawLean.NOeHSchG.Hinweisgeber in
/-- **Frage:** Sie haben in Niederösterreich anonym gemeldet, und niemand hat Ihre Identität ohne Ihr Zutun erfahren. Sind Sie nach dem Landesgesetz geschützt?
    **Antwort:** Nein. Bei anonymen Meldungen gilt das Gesetz nur, wenn Ihre Identität ohne Ihr Zutun bekannt wird (§ 5 Abs 2 NÖ HSchG). Fehlt das, gibt es keinen Schutz, auch wenn die übrigen Voraussetzungen erfüllt sind. -/
theorem frage_noe_anonym :
    schutzberechtigt .ja .ja .ja true false = .nein ∧ schutzberechtigt .ja .ja .ja true true = .ja := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VbgHSchG.Hinweisgeber in
/-- **Frage:** Eine Gemeinde in Vorarlberg hat 9 000 Einwohner und 80 Dienstnehmer. Muss sie einen internen Meldekanal einrichten?
    **Antwort:** Nein. Gemeinden mit weniger als 10 000 Einwohnern sind ausgenommen (§ 4 Abs 1 lit b HSchG Vorarlberg), auch wenn sie mehr als 50 Dienstnehmer haben. -/
theorem frage_vbg_gemeinde :
    internePflicht (.gemeinde 9000 80) = .nein ∧ internePflicht (.gemeinde 10000 80) = .ja := by
  decide +kernel

open AustrianLawLean.VbgHSchG.Hinweisgeber in
/-- **Frage:** Sie haben am Montag, 2. März 2026, in Vorarlberg intern gemeldet, eine Bestätigung haben Sie nicht erhalten. Bis wann muss die interne Stelle Ihnen eine Rückmeldung geben?
    **Antwort:** Bis Dienstag, 2. Juni 2026. Die Frist läuft drei Monate ab dem Eingang, nicht ab einer Bestätigung (§ 8 Abs 2 HSchG Vorarlberg). Am 3. Juni ist es zu spät. -/
theorem frage_vbg_rueckmeldung :
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein := by
  decide +kernel

open AustrianLawLean.VbgHSchG.Hinweisgeber in
/-- **Frage:** Sie haben in Vorarlberg am Montag, 2. März 2026, davon erfahren, dass Ihre Gemeinde Sie in einer Landesangelegenheit wegen Ihrer Meldung benachteiligt hat. Können Sie am Donnerstag, 3. September 2026, noch Schadenersatz nach dem Vorarlberger Hinweisgeberschutzgesetz verlangen?
    **Antwort:** Nein, nach § 17 nicht mehr. Der Anspruch muss spätestens sechs Monate ab Kenntnis geltend gemacht werden (§ 17 HSchG Vorarlberg). Am Mittwoch, 2. September 2026, wäre es noch rechtzeitig gewesen. -/
theorem frage_vbg_anspruch :
    (anspruchEnde ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (anspruchEnde ⟨2026, 3, 2⟩).map (fun e => e.rechtzeitig (⟨2026, 9, 3⟩ : Datum).toTag) = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.HinweisgeberLaender2
