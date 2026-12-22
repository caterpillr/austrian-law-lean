import AustrianLawLean.SeilbG.Konzession
import AustrianLawLean.GuetbefG.Gueltigkeitsdauer
import AustrianLawLean.SchFG.Befaehigung

/-!
# Fragen: Befristungen im Verkehrsrecht (Seilbahn, Güterbeförderung, Schifffahrt)

Beispielfragen an die Module `SeilbG/Konzession`, `GuetbefG/Gueltigkeitsdauer` und `SchFG/Befaehigung`. Die Antworten gelten im Modell
(siehe Dateikopf der Module); Monate sind ganze Monate, die Gültigkeit endet am Jahrestag (Lesart). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verkehrsrecht

/-! ## Seilbahn-Konzession und Verlängerung -/

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Die Seilbahnkonzession läuft in 30 Monaten ab. Darf ich den Verlängerungsantrag schon jetzt stellen?
    **Antwort:** Ja, der Antrag ist rechtzeitig: er liegt höchstens 36 und mindestens 12 Monate vor dem Ablauf (§ 28 Abs 1 und 4 SeilbG). -/
theorem frage_seilbahn_verlaengerung_jetzt : verlaengerungsAntrag 30 0 = .rechtzeitig := by decide

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Ich stelle den Verlängerungsantrag acht Monate vor Ablauf. Ist er rechtzeitig?
    **Antwort:** Nein, er ist zulässig, gilt aber als verspätet eingebracht (§ 28 Abs 1 Satz 2 SeilbG). -/
theorem frage_seilbahn_verlaengerung_spaet : verlaengerungsAntrag 100 92 = .verspaetet := by decide

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Die Einstellungsfrist meines Seilbahnbetriebs endete im 10. Monat. Ich nehme den Betrieb im 13. Monat wieder auf. Muss die Konzession nach § 27 Z 2 entzogen werden?
    **Antwort:** Nein, nicht nach Z 2: die Wiederaufnahme liegt drei Monate nach dem Ende der Einstellungsfrist. Die Gründe der Z 1 und 3 sind damit nicht geprüft. -/
theorem frage_seilbahn_einstellung : einstellungsFolge 10 13 .keine = .keineEntziehungNachZ2 := by decide

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Die Frist wurde einmal bis Monat 14 verlängert, die Einstellungsfrist lief ursprünglich bis Monat 10. Ich nehme im Monat 15 wieder auf. Muss die Konzession entzogen werden?
    **Antwort:** Offen: Es hängt davon ab, ob ‚diese Frist‘ in § 27 Z 2 SeilbG, die verlängert werden darf, die Dreimonatsfrist oder die Einstellungsfrist meint. -/
theorem frage_seilbahn_einstellung_verlaengert : einstellungsFolge 10 15 (.gewaehrt 14) = .offen := by decide

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Beträgt die Grundfrist des § 49a Abs 2 SeilbG für die erste Generalrevision 40 Jahre ab der erstmaligen Betriebsbewilligung, wenn die Seilbahn kein Schlepplift ist?
    **Antwort:** Ja, 480 Monate, wenn die Verordnung nach § 49a Abs 8 in Kraft ist. Ob das für eine bestimmte Seilbahn die Fälligkeit ist, sagt das nicht: § 4 SeilGV setzt für viele Fälle andere Fristen. -/
theorem frage_seilbahn_generalrevision : generalrevisionGrundfrist true false 0 0 = some 480 := by decide

/-! ## Gemeinschaftslizenz und Fahrerbescheinigung -/

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Eine Gemeinschaftslizenz wurde nach der Novelle 2025 im Monat 0 ausgestellt, es besteht kein Abgabegrund. Liegt der 100. Monat noch in der Befristung?
    **Antwort:** Ja, sie wird auf zehn Jahre ausgestellt (§ 7a Abs 2 GütbefG). -/
theorem frage_lizenz_gueltig : lizenzStand (.nachNovelle 0) false 100 = .innerhalbDerBefristung := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Meine Gemeinschaftslizenz stammt aus der Zeit vor der Novelle 2025 und endet laut Urkunde mit Beginn des Monats 60. Ist sie im Monat 70 noch innerhalb der Befristung, weil Lizenzen zehn Jahre gelten?
    **Antwort:** Nein, sie behält ihr Gültigkeitsdatum (§ 26 Abs 12 GütbefG). -/
theorem frage_altlizenz : lizenzStand (.vorNovelle 0 (some 60)) false 70 = .ausserhalbDerBefristung := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Eine Fahrerbescheinigung wurde im Monat 0 ausgestellt. Liegt der 60. Monat noch in der Befristung?
    **Antwort:** Nein, sie wird auf fünf Jahre ausgestellt (§ 7b Abs 2 GütbefG); am Jahrestag ist sie nach der Lesart des Modells abgelaufen. -/
theorem frage_fahrerbescheinigung_abgelaufen : imBefristungszeitraum 0 fahrerbescheinigungDauer 60 = false := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Ich brauche keine Abstellplätze nachzuweisen (keine Konzession nach § 1 Abs 1 Z 1). Im Verfahren über meine Gemeinschaftslizenz wurden die Voraussetzungen überprüft. Muss ich den fälligen Zehnjahresnachweis trotzdem erbringen?
    **Antwort:** Offen: Die Überprüfung gilt als Überprüfung der Voraussetzungen (§ 5 Abs 1a Satz 2), ob sie den Nachweis ersetzt, sagt der Text nicht. -/
theorem frage_konzession_nachweis : nachweisNoetig true false = .offen := by decide

/-! ## Schifferausweis und Befähigungszeugnis -/

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Nach Vorfällen in den Monaten 0 und 5 passiert im Monat 10 ein dritter Anlass nach § 125 Abs 2. Wird das Befähigungszeugnis für zwei Jahre ausgesetzt?
    **Antwort:** Ja, es ist der zweite Wiederholungsfall innerhalb von fünf Jahren ab dem ersten Anlass. -/
theorem frage_befaehigung_aussetzung : aussetzungDauer [0, 5] 10 = .monate 24 := by decide

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Anlässe in den Monaten 0 und 70, der nächste im Monat 75. Wie lange wird ausgesetzt?
    **Antwort:** Offen: sechs Monate oder ein Jahr, je nachdem, ob mit dem Anlass im Monat 70 ein neuer Beobachtungszeitraum begann (§ 125 Abs 2 SchFG). -/
theorem frage_befaehigung_neubeginn : aussetzungDauer [0, 70] 75 = .offen := by decide

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Gilt der Schifferausweis eines Fremden mit siebenjähriger Aufenthaltsberechtigung zunächst über fünf Jahre hinaus?
    **Antwort:** Nein, er ist längstens auf fünf Jahre zu befristen (§ 10 Abs 3 SchFG; Verlängerungen sind hier nicht geprüft). -/
theorem frage_schifferausweis_fremde : schifferausweisFremde (.befristet 84) = 60 := by decide

end AustrianLawLean.Fragen.Verkehrsrecht
