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

/-- **Frage:** Darf ich als Vertragsbedienstete des Landes Oberösterreich einen Werbekalender von geringem Wert annehmen, den eine
Firma ortsüblich verschenkt? **Antwort:** Ja, das ist keine verbotene Geschenkannahme (§ 9a Abs 2), solange du damit keine
fortlaufende Einnahme anstrebst. -/
theorem frage_kalender :
    Geschenke.bewerten ⟨2026, 12, 1⟩ Geschenke.musterKalender = some .nein := by decide

/-- **Frage:** Darf ich in Oberösterreich eine Geldzuwendung eines Antragstellers annehmen? **Antwort:** Nein, § 9a Abs 1 verbietet
es (im Modell: keine der Ausnahmen der Abs 2, 6 und 7). -/
theorem frage_geld : Geschenke.bewerten ⟨2026, 12, 1⟩ Geschenke.musterGeld = some .ja := by decide

/-- **Frage:** Habe ich als unbefristet Vertragsbedienstete des Landes Oberösterreich Anspruch auf ein Freijahr? **Antwort:** Nein,
es gibt keinen Anspruch; der Dienstgeber kann die Freistellung gewähren (§ 25b Abs 1 Oö. LVBG). Vier Jahre Rahmenzeit mit
zwölf Monaten Freistellung nach drei Jahren liegen innerhalb der Grenzen. -/
theorem frage_freijahr :
    Freijahr.gewaehrbar ⟨2026, 12, 1⟩ Freijahr.musterSabbatical = some .imErmessen := by decide

/-- **Frage:** Ich will mein Freijahr in Oberösterreich schon nach drei Monaten einer 48-monatigen Rahmenzeit antreten. Geht das?
**Antwort:** Nein, frühestens nach einem Drittel, außer der Dienstgeber sieht aus dienstlichen oder wichtigen persönlichen Gründen davon ab (§ 25b Abs 2). -/
theorem frage_antritt :
    Freijahr.gewaehrbar ⟨2026, 12, 1⟩ { Freijahr.musterSabbatical with antrittNachMonaten := 3 } =
      some (.ausgeschlossen .zuFrueh) := by decide

/-- **Frage:** Ich habe mit Erlaubnis in Oberösterreich Urlaub aus dem nächsten Jahr verbraucht und kündige selbst, bevor der
Anspruch entsteht. Muss ich zahlen? **Antwort:** Ja, den für diese Tage bezogenen Teil des Entgelts (§ 40 Abs 2 und 3). -/
theorem frage_vorgriff :
    Urlaubsvorgriff.entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true .eigeneKuendigung 150000 = some 150000 := by
  decide

/-- **Frage:** Ich werde aus dem Urlaub zurückgerufen (Land Oberösterreich). Bekomme ich Mehrauslagen ersetzt? **Antwort:** Ja,
die unvermeidlichen, soweit sie nicht schon nach den Reisegebühren zu ersetzen sind (§ 43 Abs 2). -/
theorem frage_rueckruf :
    Urlaubsvorgriff.mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 0 0 .nein = some 30000 := by decide

/-- **Frage:** Bekomme ich in Oberösterreich Karenzurlaub nach § 49 Oö. LVBG für meine Mutter mit Pflegegeld der Stufe 2?
**Antwort:** Nein, § 49 Abs 1a verlangt mindestens Stufe 3. Die Pflegekarenz nach § 49a ist eine andere Bestimmung mit eigenen
Voraussetzungen. -/
theorem frage_stufe :
    KarenzurlaubPflege.anspruchAngehoerige ⟨2026, 12, 1⟩ .ja .geradeLinie 2 .ja .ja = some .nein := by decide

/-- **Frage:** Wird mein Karenzurlaub nach § 49 Oö. LVBG für die Vorrückung berücksichtigt? **Antwort:** Ja, zur Hälfte, ab dem
Wiederantritt; für Rechte, die von der Dauer des Dienstverhältnisses abhängen, nicht (§ 49 Abs 5). -/
theorem frage_vorrueckung : KarenzurlaubPflege.fuerVorrueckung 730 = 365 ∧ KarenzurlaubPflege.dienstzeitTage 2000 730 = 1270 :=
  KarenzurlaubPflege.haelfte_beispiel

/-- **Frage:** Ich mache ein Verwaltungspraktikum beim Land Oberösterreich. Habe ich im zweiten Monat schon 20 Urlaubstage?
**Antwort:** Nein, in den ersten vier Monaten zwei Arbeitstage je begonnenem Monat, im zweiten Monat also vier (§ 72b Abs 3; wer
als Bedienstete für das Praktikum karenziert ist, fällt nicht darunter). -/
theorem frage_praktikum_urlaub : Praktikum.urlaubTage ⟨2026, 3, 1⟩ false 2 = some 4 := by decide

/-- **Frage:** Kann ich als Verwaltungspraktikantin in Oberösterreich Karenzurlaub zur Pflege nach § 49 nehmen? **Antwort:** Nein, § 72a Abs 3
nimmt die §§ 48 bis 50 aus. -/
theorem frage_praktikum_pflegekarenz : Praktikum.ausgenommen 49 "" = .ja := by decide

end AustrianLawLean.Fragen.LandesdienstOoeKarenzPraktikum
