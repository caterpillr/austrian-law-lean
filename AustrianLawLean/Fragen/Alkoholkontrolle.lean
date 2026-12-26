import AustrianLawLean.StVO.AlkoholKontrolle

/-!
# Fragen: Alkohol- und Drogenkontrolle im Verkehr

Beispielfragen zu `StVO.AlkoholKontrolle` (§§ 5, 5a und 5b StVO). Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf des Moduls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Alkoholkontrolle

open AustrianLawLean.Grundlagen.Wertung.Wertung
open StVO.AlkoholKontrolle

/-- **Frage:** Darf die Polizei Sie ohne jeden Verdacht zum Alkotest auffordern? **Antwort:** Ja, solange Sie in Österreich ein Fahrzeug lenken, es starten oder das gerade versuchen, auch mit dem Fahrrad. Dasselbe gilt für Fahrlehrer und Begleiter bei Übungsfahrten. Sind Sie nicht mehr unterwegs, braucht die Polizei einen Verdacht: dass Sie betrunken gefahren sind oder dass Ihr Verhalten mit einem Unfall zusammenhängt. Wer den Test am Alkomaten verweigert, für den gilt derselbe Strafrahmen wie für jemanden mit 1,6 Promille. -/
theorem frage_kontrolle_ohne_verdacht :
    untersuchungErlaubt (.bundespolizei true) .lenktOderVersucht = true ∧ untersuchungErlaubt (.bundespolizei true) .begleitetOderBildetAus = true ∧
    untersuchungErlaubt (.bundespolizei true) .verdachtGelenkt = true ∧ untersuchungErlaubt (.bundespolizei true) .verhaltenAmUnfallsort = true ∧
    untersuchungErlaubt (.bundespolizei true) .keiner = false ∧ mussAlkomattestDulden (.bundespolizei true) .lenktOderVersucht true = true ∧
    StVO.Alkohol.strafeVerweigerung true = StVO.Alkohol.sanktion {} (.blut 160) := by decide

/-- **Frage:** Können Sie statt des Alkomaten eine Blutabnahme verlangen? **Antwort:** Nein, den Test am Alkomaten müssen Sie in Österreich trotzdem machen. Danach können Sie aber in einem öffentlichen Spital verlangen, dass man Ihnen Blut abnimmt, wenn der Test eine Beeinträchtigung ergeben hat. Der Arzt schickt die Probe an die Polizei; selbst hinbringen dürfen Sie sie nicht. Bestätigt das Blut die Beeinträchtigung, zahlen Sie die Untersuchung. -/
theorem frage_kontrolle_blut_verlangen :
    mussAlkomattestDulden (.bundespolizei true) .lenktOderVersucht true = true ∧ spitalMussBlutAbnehmen (.verlangtSelbst true) = true ∧
    spitalMussBlutAbnehmen (.verlangtSelbst false) = false ∧ uebermittlungOrdnungsgemaess .probandSelbst ja = nein ∧
    kostenTraegtUntersuchter true true = true ∧ kostenTraegtUntersuchter true false = false := by decide

/-- **Frage:** Müssen Sie nach einer Verkehrskontrolle eine Blutabnahme dulden? **Antwort:** Nein, außer in zwei Fällen, die das Gesetz in Österreich nennt. Entweder sind Sie verdächtig, betrunken zu sein, und können aus gesundheitlichen oder ähnlichen Gründen nicht in den Alkomaten blasen. Oder ein Arzt hat Sie wegen des Verdachts auf Drogen untersucht und eine passende Beeinträchtigung festgestellt. -/
theorem frage_kontrolle_blut_dulden (t : Atemtest) (v : AustrianLawLean.Grundlagen.Wertung.Wertung) (g : Bool) :
    (mussBlutabnahmeAlkoholDulden t v g = ja → t = .personNichtMoeglich ∧ v = ja ∧ g = true) ∧ (mussBlutabnahmeSuchtgiftDulden g v = ja → g = true ∧ v = ja) ∧
    mussBlutabnahmeAlkoholDulden .personNichtMoeglich ja true = ja ∧ mussBlutabnahmeSuchtgiftDulden true ja = ja :=
  ⟨(blutabnahme_nur_ueber_abs4a_oder_abs10 t v g).1, (blutabnahme_nur_ueber_abs4a_oder_abs10 t v g).2, by decide, by decide⟩

/-- **Frage:** Die Polizei hat Ihnen nach einem Alkotest den Autoschlüssel abgenommen. Wann bekommen Sie ihn zurück? **Antwort:** Sobald Sie wieder nüchtern sind und Ihren Führerschein noch haben. Hat die Polizei auch den Führerschein abgenommen, reicht Nüchternwerden allein nicht. In Österreich muss die Polizei den Schlüssel aber auch dann sofort herausgeben, wenn eine andere, geeignete Person mit dem Auto fahren will. -/
theorem frage_kontrolle_schluessel :
    aufzuheben ja false nein = ja ∧ aufzuheben ja true nein = nein ∧ aufzuheben nein true ja = ja ∧ aufzuheben nein false nein = nein := by decide

/-- **Frage:** Darf die Polizei Sie mit 0,6 Promille am Weiterfahren mit dem Fahrrad hindern? **Antwort:** Ja. Das darf sie in Österreich ab 0,5 Promille bei jedem Fahrzeug, und schon bei weniger, wenn man Ihnen die Beeinträchtigung ansieht. Eine Strafe ist damit nicht automatisch verbunden. Am Rad gelten Sie erst ab 0,8 Promille in jedem Fall als beeinträchtigt; darunter kommt es darauf an, ob Sie es wirklich waren. -/
theorem frage_kontrolle_fahrrad :
    fahrtVerhindern ⟨nein, some (.blut 60)⟩ = ja ∧ fahrtVerhindern ⟨nein, some (.blut 49)⟩ = nein ∧ fahrtVerhindern ⟨ja, some (.blut 30)⟩ = ja ∧
    StVO.Alkohol.stufe { fahrzeug := .sonstigesFahrzeug } (.blut 60) = .keinVerstoss := by decide

end AustrianLawLean.Fragen.Alkoholkontrolle
