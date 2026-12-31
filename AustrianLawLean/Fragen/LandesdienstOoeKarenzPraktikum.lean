import AustrianLawLean.OoeLVBG.Geschenke
import AustrianLawLean.OoeLVBG.Freijahr
import AustrianLawLean.OoeLVBG.Urlaubsvorgriff
import AustrianLawLean.OoeLVBG.KarenzurlaubPflege
import AustrianLawLean.OoeLVBG.Praktikum

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Geschenke, Freijahr, Urlaubsvorgriff, Karenzurlaub zur Pflege, Praktikum)

Beispielfragen an die Module des Oö. Landes-Vertragsbedienstetengesetzes. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesdienstOoeKarenzPraktikum

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.OoeLVBG

/-- **Frage:** Dürfen Sie als Vertragsbedienstete des Landes Oberösterreich einen Werbekalender von geringem Wert annehmen, den eine
Firma ortsüblich verschenkt?
**Antwort:** Ja, in Oberösterreich ist das keine verbotene Geschenkannahme (§ 9a Abs 2 Oö. LVBG), solange Sie damit keine
fortlaufende Einnahme anstreben. -/
theorem frage_kalender :
    Geschenke.bewerten ⟨2026, 12, 1⟩ Geschenke.musterKalender = some .nein := by decide

/-- **Frage:** Dürfen Sie als Vertragsbedienstete des Landes Oberösterreich eine Geldzuwendung eines Antragstellers annehmen?
**Antwort:** Nein, § 9a Abs 1 Oö. LVBG verbietet es, und keine der Ausnahmen des Gesetzes passt. -/
theorem frage_geld : Geschenke.bewerten ⟨2026, 12, 1⟩ Geschenke.musterGeld = some .ja := by decide

/-- **Frage:** Haben Sie als unbefristet Vertragsbedienstete des Landes Oberösterreich Anspruch auf ein Freijahr?
**Antwort:** Nein, es gibt keinen Anspruch; der Dienstgeber kann die Freistellung gewähren (§ 25b Abs 1 Oö. LVBG). Vier Jahre
Rahmenzeit mit zwölf Monaten Freistellung nach drei Jahren liegen innerhalb der Grenzen. -/
theorem frage_freijahr :
    Freijahr.gewaehrbar ⟨2026, 12, 1⟩ Freijahr.musterSabbatical = some .imErmessen := by decide

/-- **Frage:** Sie wollen in Oberösterreich Ihr Freijahr schon nach drei Monaten einer 48-monatigen Rahmenzeit antreten. Geht das?
**Antwort:** Nein, frühestens nach einem Drittel der Rahmenzeit (§ 25b Abs 2 Oö. LVBG). Der Dienstgeber kann aus dienstlichen oder
wichtigen persönlichen Gründen davon absehen. -/
theorem ooe_frage_antritt :
    Freijahr.gewaehrbar ⟨2026, 12, 1⟩ { Freijahr.musterSabbatical with antrittNachMonaten := 3 } =
      some (.ausgeschlossen .zuFrueh) := by decide

/-- **Frage:** Sie haben mit Erlaubnis in Oberösterreich Urlaub aus dem nächsten Jahr verbraucht und kündigen selbst, bevor der
Anspruch entsteht. Müssen Sie zahlen?
**Antwort:** Ja, in Oberösterreich den für diese Tage bezogenen Teil des Entgelts (§ 40 Abs 2 und 3 Oö. LVBG). -/
theorem frage_vorgriff :
    Urlaubsvorgriff.entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true .eigeneKuendigung 150000 = some 150000 := by
  decide

/-- **Frage:** Sie werden im Landesdienst Oberösterreich aus dem Urlaub zurückgerufen. Bekommen Sie Mehrauslagen ersetzt?
**Antwort:** Ja, die unvermeidlichen, soweit sie nicht schon nach den Reisegebühren zu ersetzen sind (§ 43 Abs 2 Oö. LVBG). -/
theorem frage_rueckruf :
    Urlaubsvorgriff.mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 0 0 .nein = some 30000 := by decide

/-- **Frage:** Bekommen Sie in Oberösterreich Karenzurlaub nach § 49 Oö. LVBG für Ihre Mutter mit Pflegegeld der Stufe 2?
**Antwort:** Nein, § 49 Abs 1a Oö. LVBG verlangt mindestens Stufe 3. Die Pflegekarenz nach § 49a ist eine andere Bestimmung mit
eigenen Voraussetzungen. -/
theorem frage_stufe :
    KarenzurlaubPflege.anspruchAngehoerige ⟨2026, 12, 1⟩ .ja .geradeLinie 2 .ja .ja = some .nein := by decide

/-- **Frage:** Zählt Ihr Karenzurlaub nach § 49 Oö. LVBG für die Vorrückung?
**Antwort:** Ja, im Landesdienst Oberösterreich zur Hälfte, ab dem Wiederantritt (§ 49 Abs 5). Für Rechte, die von der Dauer des
Dienstverhältnisses abhängen, zählt er nicht. -/
theorem ooe_frage_vorrueckung : KarenzurlaubPflege.fuerVorrueckung 730 = 365 ∧ KarenzurlaubPflege.dienstzeitTage 2000 730 = 1270 :=
  KarenzurlaubPflege.haelfte_beispiel

/-- **Frage:** Sie machen ein Verwaltungspraktikum beim Land Oberösterreich. Haben Sie im zweiten Monat schon 20 Urlaubstage?
**Antwort:** Nein, in Oberösterreich sind es in den ersten vier Monaten zwei Arbeitstage je begonnenem Monat, im zweiten Monat also
vier (§ 72b Abs 3 Oö. LVBG). Wer für das Praktikum karenziert ist, fällt nicht darunter. -/
theorem frage_praktikum_urlaub : Praktikum.urlaubTage ⟨2026, 3, 1⟩ false 2 = some 4 := by decide

/-- **Frage:** Können Sie als Verwaltungspraktikantin in Oberösterreich Karenzurlaub zur Pflege nach § 49 nehmen?
**Antwort:** Nein, § 72a Abs 3 Oö. LVBG nimmt die §§ 48 bis 50 aus. -/
theorem frage_praktikum_pflegekarenz : Praktikum.ausgenommen 49 "" = .ja := by decide

end AustrianLawLean.Fragen.LandesdienstOoeKarenzPraktikum
