import AustrianLawLean.ForstG.Feststellung
import AustrianLawLean.ForstG.Fristen
import AustrianLawLean.ForstG.Genossenschaft
import AustrianLawLean.ForstG.Waldbrandkosten

/-!
# Fragen: Waldfeststellung, Waldbrandkosten, Bannwald, Luftverunreinigungen, Forststraßen und Bringungsgenossenschaften

Beispielfragen zu `ForstG.Feststellung`, `ForstG.Waldbrandkosten`, `ForstG.Fristen` und `ForstG.Genossenschaft`. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.ForstgVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ForstG.Feststellung AustrianLawLean.ForstG.Waldbrandkosten AustrianLawLean.ForstG.Fristen
  AustrianLawLean.ForstG.Genossenschaft

/-- **Frage:** Auf meinem Grundstück in Österreich stand bis vor sieben Jahren Wald, gerodet wurde er ohne Bewilligung und ohne Anmeldung. Ist es rechtlich noch Wald? **Antwort:** Ja, war die Fläche beim Antrag oder in den zehn Jahren davor Wald, stellt die Behörde sie als Wald fest; anders ist es nur bei bewilligter oder angemeldeter dauernder Rodung ohne Neubewaldung (§ 5 Abs 2 ForstG). -/
theorem frage_noch_wald :
    feststellung ⟨2026, 6, 1⟩ { waldImZeitraum := .ja, dauerndeRodung := .nein, neubewaldung := .nein } = some .wald := by
  decide +kernel

/-- **Frage:** Ich will in Österreich eine Forststraße bauen, die keine Bewilligung braucht, habe sie vollständig angemeldet und seit über sechs Wochen nichts gehört. Darf ich bauen? **Antwort:** Nach dem Forstgesetz ja: Sie gilt als genehmigt, wenn die Behörde die Frist nicht wegen der Witterung verlängert hat. Die übrigen Regeln des Forstgesetzes müssen Sie trotzdem einhalten. Ob Sie nach anderen Gesetzen, etwa zum Naturschutz, noch eine Bewilligung brauchen, ist damit nicht gesagt (§ 64 Abs 2 ForstG). -/
theorem frage_forststrasse : stand beispielAnmeldung ⟨2026, 4, 14⟩ = some .genehmigt := by decide +kernel

/-- **Frage:** Unsere Feuerwehr in Österreich hat einen Waldbrand gelöscht, die Löscharbeiten endeten am 12. Juli 2026. Können wir die Kosten noch am 1. Februar 2027 beim Bund geltend machen? **Antwort:** Nein, der Antrag muss binnen sechs Monaten nach dem Ende der Löscharbeiten gestellt werden, sonst geht der Anspruch verloren (§ 41a Abs 9 ForstG). -/
theorem frage_waldbrand_frist : antragRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 7, 12⟩ ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** In Österreich hat die Behörde bei einem Waldbrand in Ihr Eigentum eingegriffen und dabei Schaden verursacht, und der Eingriff diente nur dem Schutz Ihres eigenen Hauses. Bekommen Sie für diesen Eingriff eine Schadloshaltung? **Antwort:** Nein, soweit der Eingriff Schäden von Ihnen oder Ihrem Haushalt abwehrte, gibt es keine Schadloshaltung. Für angeforderte Dienst- oder Sachleistungen gilt dieser Ausschluss nicht (§ 41a Abs 6 und 7 ForstG). -/
theorem frage_waldbrand_eigenschutz : schadloshaltung .ja .ja .nein = .nein := abwehr_eigen_nein .ja .nein

/-- **Frage:** In Österreich wurde Ihr Wald zum Bannwald erklärt und Sie haben schon einen Entschädigungsbescheid. Können Sie noch 13 Monate nach dessen Rechtskraft das Bezirksgericht anrufen, um die Höhe neu festzusetzen? **Antwort:** Nein, dafür bleibt nur ein Jahr ab Rechtskraft; bei einer Entschädigung als Rente kann das Gericht aber jederzeit angerufen werden (§ 31 Abs 8 ForstG). -/
theorem frage_bannwald_gericht :
    antragGerichtRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 4, 10⟩ = some .nein ∧
      neufestsetzungRente true ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Abgase einer Industrieanlage (kein Bergbau) haben in Österreich Ihren Wald geschädigt, Sie wissen seit vier Monaten vom Schaden und wer die Anlage betreibt, und haben nichts gemeldet. Haben Sie den Ersatzanspruch nach dem Forstgesetz noch? **Antwort:** Nein, ohne Anzeige binnen drei Monaten geht er verloren, außer Sie konnten ohne eigenes Verschulden nicht anzeigen oder der Betreiber wusste in dieser Zeit anderweitig davon. Ansprüche nach dem ABGB bleiben davon unberührt (§§ 53 Abs 5 und 56 Abs 1 ForstG). -/
theorem frage_luftschaden :
    anspruchErhalten { kenntnis := ⟨2026, 3, 10⟩, anzeige := none, ohneVerschulden := .nein, anderweitigeKenntnis := .nein }
      ⟨2026, 7, 10⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihre Bringungsgenossenschaft in Österreich hat elf Mitglieder. Braucht sie einen Vorstand? **Antwort:** Ja, sobald die Mitgliederzahl zehn übersteigt, ist ein Vorstand einzurichten (§ 70a Abs 1 ForstG). -/
theorem frage_vorstand : vorstandPflicht 11 = true := vorstand_ab_elf.2

/-- **Frage:** Reicht in Österreich in der Mitgliederversammlung einer Bringungsgenossenschaft bei einer Wahl genau die Hälfte aller Stimmanteile, wenn die Satzung nichts anderes sagt? **Antwort:** Nein, für eine Wahl ist mehr als die Hälfte aller Stimmanteile nötig. Für Satzungsänderungen gelten eigene Regeln (§§ 70 Abs 5 und 70a Abs 4 ForstG). -/
theorem frage_haelfte : versammlungsbeschluss ⟨2026, 1, 1⟩ 50 100 .nein = some .nein := by decide +kernel

end AustrianLawLean.Fragen.ForstgVerfahren
