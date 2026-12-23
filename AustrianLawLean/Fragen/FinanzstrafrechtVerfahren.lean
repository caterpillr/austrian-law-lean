import AustrianLawLean.FinStrG.Befangenheit
import AustrianLawLean.FinStrG.Behoerden
import AustrianLawLean.FinStrG.Verfahrensgrundsaetze

/-!
# Fragen: Finanzstrafrecht, Behörden und Verfahren

Beispielfragen zu §§ 53 bis 74b FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtVerfahren

open FinStrG

/-- **Frage:** Ich habe 2022 vorsätzlich 120 000 Euro Steuern hinterzogen. Damals lag die Grenze für das Strafgericht bei 100 000 Euro. Komme ich vor das Strafgericht, wenn erst jetzt entschieden wird?
    **Antwort:** Nein, wenn es nur um diese Tat geht. Seit 22. Juli 2023 ist das Gericht erst über 150 000 Euro zuständig, und die günstigere neue Grenze gilt auch für ältere Taten (§§ 4 und 53 Finanzstrafgesetz). Es entscheidet ein Spruchsenat der Finanzstrafbehörde.
    Ist über Sie schon vor dem 22. Juli 2023 in erster Instanz entschieden worden, galt noch die alte Grenze. -/
theorem frage_alte_tat_neue_grenze :
    let tat : Zustaendigkeit.Vergehen := { wertCent := 12000000, vorsaetzlich := true }
    Zustaendigkeit.organNachRecht ⟨2026, 12, 23⟩ tat [tat] .ja false = some .spruchsenatWertbetrag ∧ Zustaendigkeit.organNachRecht ⟨2023, 7, 21⟩ tat [tat] .ja false = some .gericht := by
  decide +kernel

/-- **Frage:** Ich habe meinem Chef vorsätzlich bei einer großen Steuerhinterziehung geholfen, mein eigener Anteil ist klein. Muss ich mit ihm vor das Strafgericht?
    **Antwort:** Ja. Ist für den Täter das Gericht zuständig, dann auch für alle, die vorsätzlich mitgemacht haben (§ 53 Abs 4 Finanzstrafgesetz). Wäre für Sie allein die Finanzstrafbehörde zuständig, hat Ihre Verurteilung aber nur die Folgen einer Strafe dieser
    Behörde und nicht die einer gerichtlichen Verurteilung. Achten Sie darauf, dass das im Urteil steht. -/
theorem frage_kleiner_helfer_vor_gericht :
    Zustaendigkeit.organBeteiligter .gericht .finanzstrafbehoerde true false = .gericht ∧ Zustaendigkeit.nurBehoerdlicheFolgen .gericht .finanzstrafbehoerde true false = true := by
  decide

/-- **Frage:** Kann ich der Finanzstrafbehörde einen Einspruch per E-Mail schicken?
    **Antwort:** Nein. Eine E-Mail gilt als nicht eingebracht, auch mit einem unterschriebenen PDF im Anhang, und die Frist läuft weiter (§ 56 Abs 2 Finanzstrafgesetz). Schicken Sie einen Brief oder ein Fax, geben Sie den Einspruch persönlich ab
    oder bringen Sie ihn über FinanzOnline ein. Das sind die Wege, die der Verwaltungsgerichtshof als zugelassen nennt (Ra 2023/16/0016). -/
theorem frage_einspruch_per_email :
    Verfahrensgrundsaetze.eingebracht ⟨2026, 3, 2⟩ .email = .nein ∧ Verfahrensgrundsaetze.eingebracht ⟨2026, 3, 2⟩ .schriftlich = .ja ∧ Verfahrensgrundsaetze.eingebracht ⟨2026, 3, 2⟩ (.elektronisch true) = .ja := by
  decide +kernel

/-- **Frage:** Ich habe eine Strafverfügung vom Amt für Betrugsbekämpfung bekommen und will, dass ein Senat mit einem Richter entscheidet. Bis wann muss ich das verlangen?
    **Antwort:** Gleich im Einspruch gegen die Strafverfügung (§ 58 Abs 2 Finanzstrafgesetz). Wer nur Einspruch erhebt und den Senat erst in der Verhandlung verlangt, ist zu spät. Hat es keine Strafverfügung gegeben, genügt der Antrag bis zum Beginn der mündlichen
    Verhandlung. Übersteigt der hinterzogene Betrag 33 000 Euro, entscheidet der Senat auch ohne Antrag. -/
theorem frage_spruchsenat_beantragen :
    Behoerden.antragRechtzeitig .nachStrafverfuegung ⟨true, true, true⟩ = true ∧ Behoerden.antragRechtzeitig .nachStrafverfuegung ⟨false, true, true⟩ = false ∧ Behoerden.antragRechtzeitig .mitVerhandlung ⟨false, true, false⟩ = true ∧
    Zustaendigkeit.organ { wertCent := 3300001, vorsaetzlich := true } [] true false = .spruchsenatWertbetrag := by
  decide

/-- **Frage:** Im Spruchsenat sitzt jemand, der mich angezeigt hat. Bis wann kann ich diese Person ablehnen? Die Vorladung zur Verhandlung wurde mir am Montag, 2. März 2026, zugestellt.
    **Antwort:** Bis Donnerstag, 5. März 2026, also binnen drei Tagen nach der Zustellung, beim Vorsitzenden des Senates (§ 74 Finanzstrafgesetz). Wer Anzeige erstattet hat, ist befangen (§ 72). Erfahren Sie davon erst nach diesen drei Tagen, müssen Sie die Person
    sofort ablehnen, spätestens bis zum Ende der Beweisaufnahme in der Verhandlung. -/
theorem frage_senatsmitglied_ablehnen :
    Befangenheit.befangen ⟨2026, 3, 2⟩ { Befangenheit.musterOrgan with rolle := .spruchsenat, zeugeOderAnzeiger := true } = some .ja ∧ Befangenheit.dreiTageBis AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 5⟩ ∧
    Befangenheit.rechtzeitigImSenat AVG.Fristen.kalender2026 { Befangenheit.musterZeiten with bekannt := ⟨2026, 3, 20⟩, ablehnung := ⟨2026, 3, 20⟩ } = .ja := by
  decide +kernel

/-- **Frage:** Die Finanzstrafbehörde lässt mein Verfahren seit einem Jahr liegen. Kann ich etwas dagegen tun?
    **Antwort:** Ja, wenn sie mit einem Schritt säumig ist, den sie setzen muss. Dann können Sie bei ihr beantragen, dass das Finanzministerium ihr eine Frist setzt (§ 57 Abs 6 Finanzstrafgesetz). Der Antrag ist nur innerhalb von zwei Jahren möglich, nachdem die Behörde
    hätte handeln müssen. Liegt das Verfahren beim Spruchsenat, gibt es diesen Antrag nicht. -/
theorem frage_verfahren_liegt :
    Verfahrensgrundsaetze.fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩ .finanzstrafbehoerde .ja false = some .ja ∧ Verfahrensgrundsaetze.fristsetzungsantrag ⟨2026, 3, 3⟩ ⟨2024, 3, 2⟩ .finanzstrafbehoerde .ja false = some .nein ∧
    Verfahrensgrundsaetze.fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩ .spruchsenat .ja false = some .nein ∧ Verfahrensgrundsaetze.fristsetzer ⟨2026, 3, 2⟩ = some .bundesministerium := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtVerfahren
