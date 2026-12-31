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
geht es nur, wenn Ihnen das Land spätestens drei Monate vorher nachweislich schriftlich mitteilt, dass es Sie weiter bestellen will (§ 16 Abs 2c K-OG). -/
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

/-- **Frage:** Ihre Leitungsfunktion in Kärnten endet am 14. Juni 2027. Reicht es, wenn die Mitteilung am 15. März 2027 kommt?
**Antwort:** Nein, in Kärnten ist das zu spät. Sicher rechtzeitig ist die Mitteilung bis Freitag, den 12. März; für das Wochenende
13. und 14. März ist das offen (§ 16 Abs 2c K-OG). -/
theorem frage_ktn_mitteilung_spaet :
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 15⟩) true = some .endet ∧
    betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 12⟩) true = some .weiterbestellungMoeglich ∧
    mitteilungsfristGewahrt 3 ⟨2027, 6, 14⟩ ⟨2027, 3, 13⟩ = .offen ∧
    mitteilungsfristGewahrt 3 ⟨2027, 6, 14⟩ ⟨2027, 3, 14⟩ = .offen := by decide +kernel

/-- **Frage:** Haben Sie in Kärnten mindestens vier Wochen Zeit, sich um eine ausgeschriebene Leitungsfunktion des Landes zu bewerben?
**Antwort:** Ja, in Kärnten muss die Frist mindestens vier Wochen sein (§ 14 Abs 5 K-OG). Bei einer gewöhnlichen Stelle im Landesdienst
genügen zwei Wochen. -/
theorem frage_ktn_vier_wochen :
    bewerbungsfristLeitungMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some true ∧
    bewerbungsfristLeitungMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some false ∧
    AustrianLawLean.KtnOG.Objektivierung.bewerbungsfristMindestens ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true := by decide +kernel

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

/-- **Frage:** Sie wurden in Kärnten ohne Auswahlverfahren in das Sekretariat eines Regierungsmitglieds aufgenommen. Können Sie nach
fünf Jahren ohne Verfahren auf eine andere Stelle wechseln?
**Antwort:** Nein, in Kärnten brauchen Sie dafür sieben Jahre erfolgreiche Verwendung im Landesdienst und die Dienstprüfung oder eine
gleichwertige Prüfung. Anderes gilt, wenn die neue Stelle ohnehin ohne Ausschreibung besetzt wird (§ 6 Abs 1 und 1a K-OG). -/
theorem frage_ktn_sekretariat :
    wechselOhneVerfahren .sekretariat false true .ja ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ false = some .nein ∧
    wechselOhneVerfahren .sekretariat false true .ja ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ false = some .ja := by decide +kernel

/-- **Frage:** Darf der Landeshauptmann in Kärnten anregen, dass die Leitung einer Abteilung überprüft wird, die nicht zu seinem Referat gehört?
**Antwort:** Nein, in Kärnten dürfen das bei Abteilungsleitern das zuständige Regierungsmitglied, der Landesamtsdirektor und die
Zentralpersonalvertretung; der Landeshauptmann darf nur vor einer Weiterbestellung Stellung nehmen (§ 16 Abs 2b und § 17 Abs 2 K-OG). -/
theorem frage_ktn_anregung :
    anregungZulaessig .abteilungsleiter .landeshauptmann false .ja ⟨2027, 1, 1⟩ = some .nein ∧
    Organ.landeshauptmann ∈ stellungnahmeOrgane .abteilungsleiter := by decide

end AustrianLawLean.Fragen.LeitungsfunktionenKaernten
