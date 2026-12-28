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

/-- **Frage:** Sie sind 17, und Ihre Eltern sind einverstanden. Kann Sie eine steirische Gemeinde 2027 ohne Weiteres als
Vertragsbedienstete aufnehmen?
**Antwort:** Nein. Sie müssen das 18. Lebensjahr vollendet haben. Die Zustimmung der Eltern hilft nur, wenn der Gemeinderat in einem
besonders begründeten Ausnahmefall vom Alter Nachsicht erteilt. Das ist eine Auslegung von § 2 Abs 1; man kann den Text auch so lesen,
dass die Zustimmung genügt. -/
theorem frage_siebzehn :
    Aufnahme.darfAufgenommenWerden
      { Aufnahme.muster with geburt := ⟨2010, 3, 1⟩, zustimmungVertreter := true } ⟨2027, 9, 1⟩ = some .nein := by decide

/-- **Frage:** Ihre Schwester wäre in einer steirischen Gemeinde als Organ der Gemeinde Ihre unmittelbare Vorgesetzte. Dürfen Sie dort
aufgenommen werden?
**Antwort:** Nein. Geschwister sind Verwandte der Seitenlinie zweiten Grades, und Sie wären ihr unmittelbar unterstellt (§ 4 Abs 1). -/
theorem frage_geschwister : Aufnahme.aufnahmehindernis (.seite 2) true false = true := by decide

/-- **Frage:** Sie sind Mitglied des Gemeinderats einer steirischen Gemeinde. Können Sie während Ihrer Funktionsdauer als
Vertragsbedienstete dieser Gemeinde aufgenommen werden?
**Antwort:** Nein. Wer im Gemeinderat sitzt, kann in dieser Gemeinde nicht aufgenommen werden (§ 4 Abs 3). -/
theorem frage_gemeinderat : Aufnahme.gemeinderatGesperrt true true = true := by decide

/-- **Frage:** Sie vertreten in einer steirischen Gemeinde auf Anordnung 40 Tage lang eine höher bewertete Stelle, die ganze Zeit, weil die
Person auf Erholungsurlaub ist. Bekommen Sie dafür eine Verwendungsabgeltung?
**Antwort:** Nein. Für die Zeit einer Urlaubsvertretung gebührt keine (§ 21a Abs 10). -/
theorem frage_urlaubsvertretung : Zulagen.abgeltungGebuehrt false 40 40 = .nein := by decide

/-- **Frage:** Sie haben in einer steirischen Gemeinde vier Jahre lang eine Verwendungsentschädigung von 1.000 Euro bezogen und werden wegen
einer Organisationsänderung abberufen; für die neue Stelle ist keine vorgesehen. Bekommen Sie eine Ergänzungszulage?
**Antwort:** Ja, 750 Euro, das sind 75 Prozent. Sie wird mit späteren Vorrückungen und Zulagen gegengerechnet (§ 21a Abs 7). Wären Sie
aus Gründen abberufen worden, die Sie selbst zu vertreten haben, gäbe es diese Zulage nicht. -/
theorem frage_ergaenzungszulage :
    Zulagen.nichtZuVertreten .organisation = .ja ∧ Zulagen.mindestensJahre ⟨2023, 1, 1⟩ ⟨2026, 12, 31⟩ 3 = true ∧ Zulagen.mindestensJahre ⟨2023, 1, 1⟩ ⟨2026, 12, 31⟩ 6 = false ∧
    Zulagen.ergaenzung 100000 (Zulagen.nichtZuVertreten .organisation) true false false false = some 75000 := by decide

/-- **Frage:** Sie bezahlen eine Kur in der Steiermark zur Gänze selbst. Muss Ihre steirische Gemeinde Sie dafür vom Dienst befreien?
**Antwort:** Nein, nach § 25 Abs 1 nicht. Dafür muss ein Sozialversicherungsträger oder ein Landesinvalidenamt die Kosten tragen oder
einen Beitrag leisten. -/
theorem frage_kur_selbst :
    Befreiung.kurBefreiung ⟨2027, 1, 4⟩ false .moorbad true true .nein = some .nein := by decide

/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde, die Krankenkasse bezahlt Ihre ärztlich überwachte Kur, aber zwingende dienstliche
Gründe stehen entgegen. Steht Ihnen die Dienstbefreiung trotzdem zu?
**Antwort:** Nein. Stehen zwingende dienstliche Gründe entgegen, besteht kein Anspruch. -/
theorem frage_kur_gruende :
    Befreiung.kurBefreiung ⟨2027, 1, 4⟩ true .kneipp true true .ja = some .nein := by decide

/-- **Frage:** Sie haben Ihren Dienst bei einer steirischen Gemeinde am vereinbarten Tag nicht angetreten und sich auch in den zwei Wochen
danach nicht gerechtfertigt. Gilt Ihr Dienstvertrag noch?
**Antwort:** Nein, er tritt außer Kraft (§ 7 Abs 2). -/
theorem frage_dienstantritt (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) (d : Grundlagen.Datum) :
    Aufnahme.vertragAusserKraft r k true d none .ja = .ja := rfl

/-- **Frage:** Sie haben als Bedienstete einer steirischen Gemeinde die Dienstprüfung auch bei der zweiten Wiederholung nicht bestanden.
Dürfen Sie ein drittes Mal wiederholen?
**Antwort:** Nein. Die Prüfung kann nur zweimal wiederholt werden, innerhalb von zwei Jahren ab dem ersten Antreten (§ 9b Abs 3). -/
theorem frage_dienstpruefung (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) :
    Aufnahme.wiederholungZulaessig r k ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ 2 = some .nein :=
  Aufnahme.keine_dritte_wiederholung r k _ _ 2 (by decide) (by decide) (by decide)

/-- **Frage:** Ihr befristeter Vertrag bei einer steirischen Gemeinde läuft während Ihrer Kur ab. Verlängert sich das Dienstverhältnis
dadurch?
**Antwort:** Nein. Es endet mit dem Ablauf der Zeit, für die es eingegangen wurde, oder früher (§ 34). -/
theorem frage_stmk_befristung_kur (ablauf : Nat) (frueher : Option Nat) : Befreiung.ende ablauf frueher ≤ ablauf :=
  Befreiung.zeitablauf_nie_spaeter ablauf frueher

end AustrianLawLean.Fragen.GemeindedienstStmkAufnahme
