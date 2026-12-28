import AustrianLawLean.StmkGVBG.Aufnahme
import AustrianLawLean.StmkGVBG.Zulagen
import AustrianLawLean.StmkGVBG.Befreiung

/-!
# Fragen: Aufnahme, Zulagen und Kuraufenthalt bei Gemeinden in der Steiermark

Beispielfragen zum Vertragsbedienstetengesetz der steirischen Gemeinden. Die Antworten gelten im Modell (siehe die
Dateiköpfe) und für die genannten Zeitpunkte. Die Städte mit eigenem Statut sind nicht erfasst. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.GemeindedienstStmkAufnahme

open AustrianLawLean AustrianLawLean.StmkGVBG
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind 17 und Ihre Eltern sind einverstanden. Kann Sie eine steirische Gemeinde 2027 ohne Weiteres als
Vertragsbedienstete aufnehmen?
**Antwort:** Nein. Vorausgesetzt ist das vollendete 18. Lebensjahr. Die Zustimmung der Eltern zählt nur, wenn der Gemeinderat in
einem besonders begründeten Ausnahmefall vom Alter Nachsicht erteilt. So liest das Modell § 2 Abs 1 lit b und c; nach einer
anderen Lesart genügt die Zustimmung. -/
theorem frage_siebzehn :
    Aufnahme.darfAufgenommenWerden
      { Aufnahme.muster with geburt := ⟨2010, 3, 1⟩, zustimmungVertreter := true } ⟨2027, 9, 1⟩ = some .nein := by decide

/-- **Frage:** Ihre Schwester sitzt an der Spitze einer steirischen Gemeinde und wäre Ihre unmittelbare Vorgesetzte. Dürfen Sie dort
aufgenommen werden?
**Antwort:** Nein. Geschwister sind Seitenverwandte zweiten Grades, und Sie wären ihr unmittelbar untergeordnet. -/
theorem frage_geschwister : Aufnahme.aufnahmehindernis (.seite 2) true false = true := by decide

/-- **Frage:** Sie sind Mitglied des Gemeinderats einer steirischen Gemeinde. Können Sie während Ihrer Funktionsdauer als Vertragsbedienstete derselben
Gemeinde aufgenommen werden?
**Antwort:** Nein. -/
theorem frage_gemeinderat : Aufnahme.gemeinderatGesperrt true true = true := by decide

/-- **Frage:** Sie vertreten in einer steirischen Gemeinde auf Anordnung 40 Tage lang eine höher bewertete Stelle, die ganze Zeit, weil die Person auf
Erholungsurlaub ist. Bekommen Sie dafür eine Verwendungsabgeltung?
**Antwort:** Nein. Für die Zeit der Urlaubsvertretung gebührt keine. -/
theorem frage_urlaubsvertretung : Zulagen.abgeltungGebuehrt false 40 40 = .nein := by decide

/-- **Frage:** Sie haben in einer steirischen Gemeinde vier Jahre lang eine Verwendungsentschädigung von 1.000 Euro bezogen und werden wegen einer
Organisationsänderung abberufen; für die neue Stelle ist keine vorgesehen. Bekommen Sie eine Ergänzungszulage?
**Antwort:** Ja, 750 Euro (75 vH), bis spätere Vorrückungen oder Zulagen sie aufzehren. -/
theorem frage_ergaenzungszulage :
    Zulagen.nichtZuVertreten .organisation = .ja ∧ Zulagen.mindestensJahre ⟨2023, 1, 1⟩ ⟨2026, 12, 31⟩ 3 = true ∧ Zulagen.mindestensJahre ⟨2023, 1, 1⟩ ⟨2026, 12, 31⟩ 6 = false ∧
    Zulagen.ergaenzung 100000 true false false false = 75000 := by decide

/-- **Frage:** Sie bezahlen eine Kur zur Gänze selbst. Muss Ihre steirische Gemeinde Sie dafür vom Dienst befreien?
**Antwort:** Nein, jedenfalls nicht nach § 25 Abs 1: Ein Sozialversicherungsträger oder ein Landesinvalidenamt muss die Kosten
tragen oder einen Beitrag leisten. -/
theorem frage_kur_selbst :
    Befreiung.kurBefreiung ⟨2027, 1, 4⟩ false .moorbad true true .nein = some .nein := by decide

/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde. Ihre Kur wird von der Krankenkasse bezahlt und ärztlich überwacht, und es stehen zwingende
dienstliche Gründe entgegen. Steht die Dienstbefreiung trotzdem zu?
**Antwort:** Nein. Stehen zwingende dienstliche Gründe entgegen, entfällt der Anspruch. -/
theorem frage_kur_gruende :
    Befreiung.kurBefreiung ⟨2027, 1, 4⟩ true .kneipp true true .ja = some .nein := by decide

/-- **Frage:** Sie haben Ihren Dienst in einer steirischen Gemeinde zum vereinbarten Tag nicht angetreten und sich auch in den
zwei Wochen danach nicht gerechtfertigt. Gilt Ihr Dienstvertrag noch?
**Antwort:** Nein, er tritt außer Kraft. -/
theorem frage_dienstantritt (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) (d : Grundlagen.Datum) :
    Aufnahme.vertragAusserKraft r k true d none .ja = .ja := rfl

/-- **Frage:** Sie bestehen als steirische Gemeindebedienstete Person die Dienstprüfung auch bei der zweiten Wiederholung nicht. Dürfen Sie ein drittes Mal wiederholen?
**Antwort:** Nein. Die Prüfung kann zweimal wiederholt werden. -/
theorem frage_dienstpruefung (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) :
    Aufnahme.wiederholungZulaessig r k ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ 2 = some .nein :=
  Aufnahme.keine_dritte_wiederholung r k _ _ 2 (by decide) (by decide)

/-- **Frage:** Ihr befristeter Vertrag bei einer steirischen Gemeinde läuft während Ihrer Kur ab. Verlängert sich das Dienstverhältnis dadurch nach § 34?
**Antwort:** Nein. Es endet mit dem Ablauf der Zeit, für die es eingegangen wurde, oder früher. -/
theorem frage_stmk_befristung_kur (ablauf : Nat) (frueher : Option Nat) : Befreiung.ende ablauf frueher ≤ ablauf :=
  Befreiung.zeitablauf_nie_spaeter ablauf frueher

end AustrianLawLean.Fragen.GemeindedienstStmkAufnahme
