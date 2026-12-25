import AustrianLawLean.StmkStrG.Pflichten
import AustrianLawLean.OoeStrG.Pflichten
import AustrianLawLean.TirStrG.Pflichten
import AustrianLawLean.TirStrG.Enteignungsverfahren

/-!
# Fragen: Pflichten der Anrainer und Enteignung nach den Straßengesetzen von Steiermark, Oberösterreich und Tirol

Beispielfragen an die Module `Pflichten` und `Enteignungsverfahren`. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit
den dort genannten Lesarten, und für den Rechtsstand Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenPflichten

/-- **Frage:** Sie wohnen an einer Straße in der Steiermark und leiten seit einer Änderung im Jahr 2020 Ihr Dachwasser in den Straßengraben. Die
Straßenverwaltung hat zugestimmt. Ist das nach dem Straßengesetz in Ordnung?
**Antwort:** Ja, für Dachwasser genügt nach § 26 Abs 2 die Zustimmung; andere nötige Genehmigungen bleiben unberührt. Jauche oder
Hausabwässer wären auch mit Zustimmung verboten. -/
theorem frage_stmk_dachwasser :
    AustrianLawLean.StmkStrG.Pflichten.ableitungZulaessig .dachwasser true true = .ja ∧
    AustrianLawLean.StmkStrG.Pflichten.ableitungZulaessig .jauche true true = .nein :=
  by decide

/-- **Frage:** Ihr Antrag an die Straßenverwaltung in der Steiermark auf eine Ausnahme vom Bauverbot an der Straße (§ 24) ist am 2. März
2026 eingelangt und noch unbeantwortet. Können Sie schon am 13. April die Behörde anrufen?
**Antwort:** Nein. Die sechs Wochen sind erst mit dem 13. April um; ab dem 14. April geht der Antrag. -/
theorem frage_stmk_sechs_wochen :
    AustrianLawLean.StmkStrG.Pflichten.ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false false = some .nein ∧
    AustrianLawLean.StmkStrG.Pflichten.ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false false = some .ja :=
  by decide +kernel

/-- **Frage:** Die Straßenverwaltung in Oberösterreich stellt Schneezäune auf Ihrem Grund auf, 30 Meter neben der Straße. Bekommen Sie
Geld dafür?
**Antwort:** Nein, für das Dulden selbst nicht. Entsteht aber durch die Vorkehrung ein Schaden an Ihrem Grundstück, ist er zu vergüten. -/
theorem frage_ooe_schneezaun :
    AustrianLawLean.OoeStrG.Pflichten.duldungspflichtig 3000 = true ∧
    AustrianLawLean.OoeStrG.Pflichten.vergueteterSchadenCent false 50000 = 0 ∧
    AustrianLawLean.OoeStrG.Pflichten.vergueteterSchadenCent true 50000 = 50000 :=
  by decide

/-- **Frage:** Sie werden in Oberösterreich enteignet und verlieren Ihren Hauptwohnsitz. Kann die Entschädigung niedriger sein als der
Preis einer vergleichbaren Wohnung?
**Antwort:** Nein. Sie ist mindestens so zu bemessen, dass Sie eine nach Größe und Ausstattung vergleichbare Wohngelegenheit erwerben
können. -/
theorem frage_ooe_hauptwohnsitz (b : AustrianLawLean.OoeStrG.Pflichten.Bemessung) (wohnungCent : Nat) :
    wohnungCent ≤ AustrianLawLean.OoeStrG.Pflichten.entschaedigungCent b true wohnungCent :=
  (AustrianLawLean.OoeStrG.Pflichten.hauptwohnsitz_mindestens b wohnungCent).1

/-- **Frage:** Für eine öffentliche Privatstraße in Tirol wird für den Pkw eine Benützungsgebühr von 10 Euro pro Tag bei 100 Euro im Jahr
verlangt. Ist das zulässig?
**Antwort:** Nein. Der Tagestarif für Pkw darf höchstens 9 v.H. des Jahrestarifs betragen, hier also 9 Euro. -/
theorem frage_tir_tagestarif :
    AustrianLawLean.TirStrG.Pflichten.tarifGrenzeEingehalten .leicht .tag 1000 10000 = .nein ∧
    AustrianLawLean.TirStrG.Pflichten.tarifGrenzeEingehalten .leicht .tag 900 10000 = .ja :=
  by decide

/-- **Frage:** In Tirol wird ein Teil Ihres Grundstücks enteignet, und Ihr Geschäft macht weniger Umsatz, weil die Straße verlegt wird: Das
wäre auch ohne die Enteignung bei Ihnen so gekommen. Wird der Umsatzverlust vergütet?
**Antwort:** Nein. Vergütet werden nur unmittelbar durch die Enteignung verursachte Nachteile (VwGH Ra 2021/06/0164). Ein Nachteil, den
gerade die Entziehung selbst verursacht, zählt dagegen. -/
theorem frage_tir_umsatz :
    AustrianLawLean.TirStrG.Enteignungsverfahren.vergueteteNachteile [⟨5000000, false, false, false, false⟩] = 0 ∧
    AustrianLawLean.TirStrG.Enteignungsverfahren.vergueteteNachteile [⟨5000000, true, false, false, false⟩] = 5000000 :=
  by decide

/-- **Frage:** Ihre Grundfläche in Tirol ist mit einer Hypothek belastet und soll ganz enteignet werden. Können Sie sich mit dem
Straßenverwalter allein über die Vergütung einigen?
**Antwort:** Nein, nicht ohne Zustimmung des Hypothekargläubigers. -/
theorem frage_tir_hypothek :
    AustrianLawLean.TirStrG.Enteignungsverfahren.uebereinkommenNichtAusgeschlossen true true false false false = false ∧
    AustrianLawLean.TirStrG.Enteignungsverfahren.uebereinkommenNichtAusgeschlossen true true false false true = true :=
  by decide

end AustrianLawLean.Fragen.StrassenPflichten
