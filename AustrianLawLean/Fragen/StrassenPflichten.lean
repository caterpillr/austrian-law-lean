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
**Antwort:** Offen. Nach dem Straßengesetz der Steiermark brauchen Sie dafür die Zustimmung der Straßenverwaltung, und die haben Sie.
Andere Regeln gelten weiter, etwa das Verbot, den Graben zu verschlammen. Jauche und Hausabwässer wären auch mit Zustimmung verboten. -/
theorem frage_stmk_dachwasser :
    AustrianLawLean.StmkStrG.Pflichten.ableitungZulaessig .dachwasser true true = .offen ∧
    AustrianLawLean.StmkStrG.Pflichten.ableitungZulaessig .dachwasser true false = .nein ∧
    AustrianLawLean.StmkStrG.Pflichten.untersagt false true = true ∧
    AustrianLawLean.StmkStrG.Pflichten.ableitungZulaessig .jauche true true = .nein ∧
    AustrianLawLean.StmkStrG.Pflichten.ableitungZulaessig .hausabwasser true true = .nein :=
  by decide

/-- **Frage:** Sie haben in der Steiermark bei der Straßenverwaltung eine Ausnahme vom Bauverbot neben der Straße beantragt. Der Antrag ist am
2. März 2026 eingelangt und noch unbeantwortet. Können Sie schon am 13. April die Behörde anrufen?
**Antwort:** Nein. Nach dem Straßengesetz der Steiermark hat die Straßenverwaltung sechs Wochen Zeit. Diese enden hier mit dem 13. April, ab
dem 14. April können Sie den Antrag stellen. -/
theorem frage_stmk_strasse_sechs_wochen :
    AustrianLawLean.StmkStrG.Pflichten.ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false false = some .nein ∧
    AustrianLawLean.StmkStrG.Pflichten.ersatzAntraegbar ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false false = some .ja :=
  by decide +kernel

/-- **Frage:** Die Straßenverwaltung stellt in Oberösterreich auf Ihrem Grund Schneezäune auf, 30 Meter neben der Straße. Bekommen Sie
in Oberösterreich Geld dafür?
**Antwort:** Nein, für das Dulden selbst bekommen Sie in Oberösterreich nichts. Entsteht aber durch die Zäune ein Schaden an Ihrem
Grundstück, ist er zu vergüten. -/
theorem frage_ooe_schneezaun :
    AustrianLawLean.OoeStrG.Pflichten.duldungspflichtig 3000 = true ∧
    AustrianLawLean.OoeStrG.Pflichten.vergueteterSchadenCent false 50000 = 0 ∧
    AustrianLawLean.OoeStrG.Pflichten.vergueteterSchadenCent true 50000 = 50000 :=
  by decide

/-- **Frage:** Sie werden in Oberösterreich enteignet und verlieren Ihren Hauptwohnsitz. Kann die Entschädigung niedriger sein als der
Preis einer ausreichend vergleichbaren Wohnung?
**Antwort:** Nein. In Oberösterreich muss die Entschädigung Ihnen zumindest den Erwerb einer nach Größe und Ausstattung ausreichend
vergleichbaren Wohngelegenheit ermöglichen. -/
theorem frage_ooe_hauptwohnsitz (b : AustrianLawLean.OoeStrG.Pflichten.Bemessung) (wohnungCent : Nat) :
    wohnungCent ≤ AustrianLawLean.OoeStrG.Pflichten.entschaedigungCent b true wohnungCent :=
  (AustrianLawLean.OoeStrG.Pflichten.hauptwohnsitz_mindestens b wohnungCent).1

/-- **Frage:** Für eine öffentliche Privatstraße in Tirol verlangt man für Ihren Pkw 10 Euro Benützungsgebühr pro Tag, das Jahr kostet 100 Euro.
Ist dieser Tagestarif zulässig?
**Antwort:** Nein. In Tirol darf der Tagestarif für Pkw höchstens 9 % des Jahrestarifs betragen, hier also 9 Euro. -/
theorem frage_tir_tagestarif :
    AustrianLawLean.TirStrG.Pflichten.tarifGrenzeEingehalten .leicht .tag 1000 10000 = .nein ∧
    AustrianLawLean.TirStrG.Pflichten.tarifGrenzeEingehalten .leicht .tag 900 10000 = .ja :=
  by decide

/-- **Frage:** In Tirol wird ein Teil Ihres Grundstücks enteignet, und Ihr Geschäft verliert Umsatz, weil die Straße verlegt wird. Das wäre
auch ohne die Enteignung bei Ihnen so gekommen. Wird Ihnen dieser Verlust in Tirol vergütet?
**Antwort:** Nein. In Tirol werden nur Nachteile vergütet, die unmittelbar durch die Enteignung verursacht sind. Ein Verlust, der auch
ohne sie eingetreten wäre, gehört nicht dazu. -/
theorem frage_tir_umsatz :
    AustrianLawLean.TirStrG.Enteignungsverfahren.vergueteteNachteile [⟨5000000, false, false, false, false⟩] = 0 ∧
    AustrianLawLean.TirStrG.Enteignungsverfahren.vergueteteNachteile [⟨5000000, true, false, false, false⟩] = 5000000 :=
  by decide

/-- **Frage:** Ihr Grundstück in Tirol ist mit einer Hypothek belastet und soll ganz enteignet werden. Können Sie sich mit dem
Straßenverwalter allein über die Vergütung einigen?
**Antwort:** Nein. In Tirol braucht ein solches Übereinkommen die Zustimmung des Hypothekargläubigers. -/
theorem frage_tir_hypothek :
    AustrianLawLean.TirStrG.Enteignungsverfahren.uebereinkommenNichtAusgeschlossen true true false false false = .nein ∧
    AustrianLawLean.TirStrG.Enteignungsverfahren.uebereinkommenNichtAusgeschlossen true true false false true = .ja :=
  by decide

end AustrianLawLean.Fragen.StrassenPflichten
