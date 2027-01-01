import AustrianLawLean.KtnOG.Leitungsfunktionen

/-!
# Fragen: Leitungsposten im Land Kärnten und bei der KABEG

Beispielfragen an das Modul `KtnOG.Leitungsfunktionen`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls), mit den dort
genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LeitungsfunktionenKaernten

open AustrianLawLean.KtnOG.Leitungsfunktionen

/-- **Frage:** Sie leiten in Kärnten befristet eine Abteilung der Landesregierung und hören nichts über Ihre Zukunft. Bleiben Sie nach
Ablauf der fünf Jahre im Amt?
**Antwort:** Nein, in Kärnten endet Ihre Leitung dann mit dem Ablauf, wenn es Ihre erste oder zweite Bestellung war. Weiter
geht es nur, wenn Ihnen das Land spätestens drei Monate vorher nachweislich schriftlich mitteilt, dass es Sie weiter bestellen will. Fragen Sie rechtzeitig nach; ob sich ein Ende an einem freien Tag verschiebt, ist offen (§ 16 Abs 2c
K-OG). -/
theorem frage_ktn_keine_mitteilung :
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ none true = some .endet ∧
    betrauungNachAblauf 2 ⟨2027, 6, 14⟩ none true = some .endet := by decide +kernel

/-- **Frage:** Das Land Kärnten hat Ihnen rechtzeitig geschrieben, dass es Sie als Leiter weiter bestellen will. Sind Sie damit schon
weiter bestellt?
**Antwort:** Nein, in Kärnten braucht es dafür noch Ihre schriftliche Zustimmung und die Bestellung durch die Landesregierung (§ 16 Abs 3
K-OG). -/
theorem frage_ktn_mitteilung_allein :
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 1⟩) false = some .zustimmungFehlt ∧
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 1⟩) true = some .weiterbestellungMoeglich := by decide +kernel

/-- **Frage:** Sie haben nach Ihrer Lehre beim Land Kärnten, in die Sie über ein Auswahlverfahren gekommen sind, die
Lehrabschlussprüfung bestanden. Können Sie sich ohne neues Auswahlverfahren um eine Stelle beim Land (außerhalb der
Krankenanstalten-Gesellschaft KABEG) bewerben?
**Antwort:** Ja, in Kärnten, wenn Sie sich während der Weiterverwendungszeit oder binnen sechs Monaten danach bewerben. Ein Präsenz-,
Ausbildungs- oder Zivildienst hält die Frist an. Das gilt nicht für Stellen, die ohnehin ohne Ausschreibung besetzt werden (§ 6 Abs 1b
und 1c K-OG). -/
theorem frage_ktn_lehre :
    lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ 0 = some .ja ∧
    lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ 0 = some .nein ∧
    lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ 30 = some .ja := by decide +kernel

end AustrianLawLean.Fragen.LeitungsfunktionenKaernten
