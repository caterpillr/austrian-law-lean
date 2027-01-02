import AustrianLawLean.VBG.Dienstpflichten
import AustrianLawLean.VBG.Dienstvertrag
import AustrianLawLean.VBG.Verwendung

/-!
# Fragen: Vertragsbedienstete des Bundes (Befristung, Versetzung, Krankheit)

Beispielfragen an die Module `VBG.Dienstvertrag`, `VBG.Dienstpflichten` und `VBG.Verwendung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundDienstvertrag

/-! ## Befristung -/

open AustrianLawLean.VBG.Dienstvertrag in
/-- **Frage:** Mein befristeter Vertrag beim Bund in Österreich lief bis 31. März 2027 und wurde bis 30. September verlängert. Ich arbeite im Juli
noch. Bin ich jetzt unbefristet angestellt?
**Antwort:** Ja, sofern keine besondere Ausnahme gilt, etwa eine Vertretung oder ein Kabinettsposten. Eine Verlängerung darf nur drei
Monate dauern, danach gilt Ihr Dienstverhältnis als von Anfang an unbefristet. -/
theorem frage_vbgbund_verlaengerung :
    befristungsstand { befristungMuster with verlaengerungBis := some ⟨2027, 9, 30⟩ } ⟨2027, 7, 1⟩ = .unbefristetVonAnfang := by
  decide

open AustrianLawLean.VBG.Dienstvertrag in
/-- **Frage:** Ich habe beim Bund in Österreich nur Vertretungsverträge, zusammen schon mehr als fünf Jahre. Bin ich damit unbefristet?
**Antwort:** Ja, ab dem Überschreiten der fünf Jahre gilt Ihr letzter Vertrag als unbefristet. Genau fünf Jahre reichen noch nicht. -/
theorem frage_vbgbund_vertretung :
    befristungsstand { befristungMuster with ausnahme := some .vertretung, vertretungsMonate := 60, vertretungsResttage := true }
      ⟨2027, 3, 31⟩ = .unbefristetAbFuenfJahren := by
  decide

open AustrianLawLean.VBG.Dienstvertrag in
/-- **Frage:** Mein befristeter Vertrag beim Bund in Österreich wird für dieselbe Arbeit verlängert. Darf der Bund wieder eine Probezeit vereinbaren?
**Antwort:** Nein, bei einer Verlängerung für dieselbe Verwendung ist eine weitere Probezeit unzulässig. -/
theorem frage_vbgbund_probezeit : weiterProbezeitZulaessig true true = some false := by
  decide

/-! ## Versetzung und Zuteilung -/

open AustrianLawLean.VBG.Verwendung in
/-- **Frage:** Darf mich der Bund in Österreich ohne meine schriftliche Zustimmung für 120 Tage in einem Jahr an eine andere Dienststelle zuteilen?
**Antwort:** Nein, mehr als 90 Tage im Kalenderjahr gehen ohne Zustimmung nur ausnahmsweise. Das ist der Fall, wenn der Dienstbetrieb
sonst nicht aufrechtzuerhalten ist oder die Zuteilung der Ausbildung dient. In Dienstbereichen mit regelmäßigem Dienststellenwechsel gilt
die Grenze nicht. -/
theorem frage_vbgbund_zuteilung :
    dienstzuteilungZulaessig { AustrianLawLean.BDG.Zuteilung.zuteilungMuster with neueTage := 120 } = .unzulaessig := by
  decide

open AustrianLawLean.VBG.Verwendung in
/-- **Frage:** Ich soll an einen anderen Dienstort versetzt werden, obwohl der Bund in Österreich daran kein dienstliches Interesse hat. Geht das
auch gegen meinen Willen?
**Antwort:** In der Regel nein: Ohne dienstliches Interesse braucht der Bund für die Versetzung Ihre Zustimmung. Anders ist es in
Dienstbereichen mit regelmäßigem Dienststellenwechsel. Nicht eindeutig geregelt ist der Fall, dass Sie nicht mehr gekündigt werden
dürfen und Ihre Stelle durch eine Umorganisation wegfällt. -/
theorem frage_vbgbund_versetzung :
    versetzungOhneZustimmung { versetzungMuster with dienstlichesInteresse := false } = .unzulaessig := by
  decide

/-! ## Krankheit -/

open AustrianLawLean.VBG.Dienstpflichten in
/-- **Frage:** Ich bin drei Arbeitstage krank. Muss ich dem Bund in Österreich unaufgefordert eine ärztliche Bestätigung bringen?
**Antwort:** Nein, erst wenn Sie länger als drei Arbeitstage fehlen. Verlangt Ihr Vorgesetzter eine Bescheinigung, müssen Sie sie auch
bei kürzerer Abwesenheit bringen. Melden müssen Sie die Verhinderung sofort. Tun Sie das alles nicht, verlieren Sie für die Dauer der
Säumnis das Entgelt, außer ein unabwendbares Hindernis stand entgegen. -/
theorem frage_vbgbund_krankheit : bescheinigungVorzulegen true 3 false = false := by
  decide

end AustrianLawLean.Fragen.VertragsbediensteteBundDienstvertrag
