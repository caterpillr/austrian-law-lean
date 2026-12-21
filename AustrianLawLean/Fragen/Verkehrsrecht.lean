import AustrianLawLean.SeilbG.Konzession
import AustrianLawLean.GuetbefG.Gueltigkeitsdauer
import AustrianLawLean.SchFG.Befaehigung

/-!
# Fragen: Befristungen im Verkehrsrecht (Seilbahn, Güterbeförderung)

Beispielfragen an die Module `SeilbG/Konzession` und `GuetbefG/Gueltigkeitsdauer`. Die Antworten gelten im Modell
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
/-- **Frage:** Die Einstellungsfrist meines Seilbahnbetriebs endete im 10. Monat. Ich nehme den Betrieb im 13. Monat wieder auf. Droht die Entziehung der Konzession nach § 27 Z 2?
    **Antwort:** Nein: die Wiederaufnahme liegt drei Monate nach dem Ende der Einstellungsfrist, also noch rechtzeitig (§ 27 Z 2 SeilbG). -/
theorem frage_seilbahn_einstellung : einstellungsFolge 10 13 false = .keineEntziehung := by decide

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Gilt nach der gesetzlichen Grundregel des § 49a Abs 2 SeilbG für eine Seilbahn, die im Monat 0 erstmals bewilligt wurde, eine erste Generalrevision innerhalb von 40 Jahren?
    **Antwort:** Ja, als Grundfrist des Gesetzes: 480 Monate nach der Betriebsbewilligung. Die SeilGV (BGBl. II Nr. 224/2024, § 4) setzt für bestimmte Seilbahnen andere Fälligkeiten; die Frage beantwortet das nicht. -/
theorem frage_seilbahn_generalrevision : generalrevisionFrist true 0 0 = some 480 := by decide

/-! ## Gemeinschaftslizenz und Fahrerbescheinigung -/

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Eine Gemeinschaftslizenz wurde im Monat 0 ausgestellt. Ist sie im 100. Monat noch gültig?
    **Antwort:** Ja, die Gemeinschaftslizenz gilt zehn Jahre (§ 7a Abs 2 GütbefG). -/
theorem frage_lizenz_gueltig : gueltig 0 gemeinschaftslizenzDauer 100 = true := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Eine Fahrerbescheinigung wurde im Monat 0 ausgestellt. Ist sie im 60. Monat noch gültig?
    **Antwort:** Nein, die Fahrerbescheinigung gilt fünf Jahre (§ 7b Abs 2 GütbefG); im 60. Monat ist sie abgelaufen (Lesart am Jahrestag). -/
theorem frage_fahrerbescheinigung_abgelaufen : gueltig 0 fahrerbescheinigungDauer 60 = false := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Muss der Konzessionär die Voraussetzungen des § 5 Abs 1 GütbefG nach zehn Jahren erneut nachweisen?
    **Antwort:** Ja, der erste Nachweis ist zehn Jahre (120 Monate) nach der Erteilung fällig (§ 5 Abs 1a GütbefG). -/
theorem frage_konzession_nachweis : nachweisFaellig 0 1 = 120 := by decide

/-! ## Schifferausweis und Befähigungszeugnis -/

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Mein Befähigungszeugnis wurde nach einem ersten Vorfall im Monat 0 und einem zweiten im Monat 5 ausgesetzt. Der dritte Vorfall passiert im Monat 10. Wie lange ist es dann ausgesetzt?
    **Antwort:** Zwei Jahre (24 Monate): es ist der zweite Wiederholungsfall innerhalb von fünf Jahren (§ 125 Abs 2 SchFG). -/
theorem frage_befaehigung_aussetzung : aussetzungDauer [0, 5] 10 = some 24 := by decide

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Gilt der Schifferausweis eines Fremden mit siebenjähriger Aufenthaltsberechtigung über fünf Jahre hinaus?
    **Antwort:** Nein, er ist höchstens auf fünf Jahre (60 Monate) befristet (§ 10 Abs 3 SchFG). -/
theorem frage_schifferausweis_fremde : ¬ (60 < schifferausweisFremde 84) := by decide

end AustrianLawLean.Fragen.Verkehrsrecht
