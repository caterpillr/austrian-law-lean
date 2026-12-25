import AustrianLawLean.StRegG.Aufnahme
import AustrianLawLean.StRegG.Auskunft
import AustrianLawLean.StRegG.Loeschung

/-!
# Fragen: Strafregisterauskunft, Strafregisterbescheinigung, Löschung

Beispielfragen an die Module `StRegG/Aufnahme`, `StRegG/Auskunft` und `StRegG/Loeschung` (Strafregistergesetz 1968). Die
Antworten gelten im Modell und für den 25. Dezember 2026; die Annahmen stehen in jeder Frage, Tatsachen sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrafregisterAuskunft

open AustrianLawLean.Grundlagen

open AustrianLawLean.StRegG.Aufnahme in
/-- **Frage:** Sie haben keine österreichische Staatsbürgerschaft, leben nicht in Österreich und wurden im Ausland verurteilt. Kommt das
    Urteil ins österreichische Strafregister?
    **Antwort:** Nein, wenn die Tat unter keines der drei Abkommen fällt, die das Gesetz nennt. Sonst werden ausländische Urteile bei
    Österreicherinnen und Österreichern und bei Personen aufgenommen, die hier wohnen oder sich gewöhnlich hier aufhalten. -/
theorem frage_auslandsurteil_ohne_bezug :
    aufnahme ⟨2026, 12, 25⟩
      { rechtskraeftig := true,
        gericht := .sonstigesAusland,
        oesterreicher := false,
        wohnsitzOderAufenthalt := false,
        abkommensTat := false,
        altGetilgt := false,
        istVerurteilung := .ja } = some .keiner ∧
    aufnahme ⟨2026, 12, 25⟩ { musterFall with gericht := .sonstigesAusland, wohnsitzOderAufenthalt := false } = some .ordentlich ∧
    aufnahme ⟨2026, 12, 25⟩ { musterFall with gericht := .sonstigesAusland, oesterreicher := false } = some .ordentlich := by decide

open AustrianLawLean.StRegG.Aufnahme in
/-- **Frage:** Ihr Urgroßvater wurde im März 1945 in Österreich zu zehn Jahren Haft verurteilt. Gilt das Urteil als getilgt?
    **Antwort:** Ja. Urteile von vor dem 27. April 1945 gelten als getilgt, außer sie lauten auf Todesstrafe oder lebenslange Haft. -/
theorem frage_urteil_1945 :
    giltAlsGetilgt
      { tag := ⟨1945, 3, 1⟩,
        ausland := false,
        militaer := false,
        oesterreicher := true,
        strafe := .zeitlich 120 } = true ∧
    giltAlsGetilgt
      { tag := ⟨1945, 3, 1⟩,
        ausland := false,
        militaer := false,
        oesterreicher := true,
        strafe := .todOderLebenslang } = false := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Sie haben keine im Register besonders markierte Verurteilung, aber ein rechtskräftiges Tätigkeitsverbot. Steht in Ihrer
    Bescheinigung für die Kinder- und Jugendfürsorge, dass nichts aufscheint?
    **Antwort:** Nein, denn auch das Tätigkeitsverbot wird dort genannt. -/
theorem frage_taetigkeitsverbot_in_bescheinigung : inhalt .kinderJugend 0 0 0 1 = .nichtLeer 0 1 := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Müssen Sie dem Antrag auf die Bescheinigung für die Kinder- und Jugendfürsorge ein Schreiben des Vereins beilegen?
    **Antwort:** Ja, Sie müssen die schriftliche Aufforderung beilegen, die an Sie ergangen ist. -/
theorem frage_aufforderung_noetig : aufforderungNoetig ⟨2026, 12, 25⟩ .kinderJugend = some true := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Sie sind am 10. März 2026 neunzig Jahre alt geworden. Darf am 25. Dezember 2026 noch eine alte Verurteilung in Ihrer
    Strafregisterauskunft stehen?
    **Antwort:** Nein. Ab dem vollendeten 90. Lebensjahr wird sie nicht mehr aufgenommen. -/
theorem frage_neunzig_gesperrt : gesperrt ⟨2026, 12, 25⟩ ⟨1936, 3, 10⟩ none = some .ja := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Eine Person ist mit 89 Jahren gestorben und wäre heute über 90, der Tod liegt noch keine fünf Jahre zurück. Ist ihre
    Verurteilung trotzdem gesperrt?
    **Antwort:** Offen. Das Gesetz sagt nicht, ob das Alter nach dem Tod weiterzählt. -/
theorem frage_alter_nach_tod : gesperrt ⟨2026, 12, 25⟩ ⟨1935, 1, 1⟩ (some ⟨2024, 6, 1⟩) = some .offen := by decide

open AustrianLawLean.StRegG.Loeschung in
/-- **Frage:** Ihre Verurteilung ist am 15. März 2025 getilgt worden. Muss sie am 15. März 2027 schon gelöscht sein?
    **Antwort:** Nein, erst ab dem 16. März 2027, weil zwei Jahre ganz abgelaufen sein müssen. -/
theorem frage_loeschung_zweiter_jahrestag :
    zuLoeschen ⟨2027, 3, 15⟩ ⟨2025, 3, 15⟩ = some false ∧ zuLoeschen ⟨2027, 3, 16⟩ ⟨2025, 3, 15⟩ = some true := by decide

open AustrianLawLean.StRegG.Loeschung in
/-- **Frage:** Sie wurden 1987 rechtskräftig von einem gewöhnlichen österreichischen Strafgericht zu acht Monaten verurteilt, und die
    Strafe wurde nie vollstreckt. Gilt sie als erlassen?
    **Antwort:** Ja. Eine solche Strafe bis zu einem Jahr gilt mit 1. Jänner 2005 als nachgesehen, also erlassen. -/
theorem frage_bereinigung_1987 :
    let s : Altstrafe :=
      { inlaendischesOrdentlichesGericht := true,
        vollzug := .nichtVollstreckt,
        rechtskraftAm := ⟨1987, 5, 4⟩,
        strafe := .zeitlich ⟨8, 0⟩ ⟨0, 0⟩ }
    alsNachgesehen s = .ganzeStrafe ∧ beginnTilgungsfrist s = .am ⟨2005, 1, 1⟩ := by decide

open AustrianLawLean.StRegG.Auskunft in
/-- **Frage:** Sie beantragen die Bescheinigung in Innsbruck online mit E-ID über das dafür eingerichtete System. Stellt sie der
    Bürgermeister oder die örtliche Polizeidirektion aus?
    **Antwort:** Nein, dann ist die Landespolizeidirektion Wien zuständig. -/
theorem frage_eid_zustaendigkeit : zustaendig ⟨2026, 12, 25⟩ .lpdGebiet true = some .lpdWien := by decide

end AustrianLawLean.Fragen.StrafregisterAuskunft
