import AustrianLawLean.SeilbG.Konzession
import AustrianLawLean.GuetbefG.Gueltigkeitsdauer
import AustrianLawLean.SchFG.Befaehigung

/-!
# Fragen: Befristungen im Verkehrsrecht (Seilbahn, Güterbeförderung, Schifffahrt)

Beispielfragen an die Module `SeilbG/Konzession`, `GuetbefG/Gueltigkeitsdauer` und `SchFG/Befaehigung`. Die Antworten gelten im
Modell (siehe Dateikopf der Module); wo ein Termin auf einen freien Tag fällt oder der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verkehrsrecht

/-! ## Seilbahn-Konzession und Verlängerung -/

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Meine Seilbahnkonzession läuft am 15. Juni 2030 ab. Kann ich den Verlängerungsantrag am 15. Juni 2029 noch rechtzeitig
    stellen? **Antwort:** Ja, das ist der letzte sichere Tag: ein Jahr vor dem Ablauf (§ 28 Abs 1 SeilbG). -/
theorem frage_seilbahn_verlaengerung_jetzt : verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2029, 6, 15⟩ = .rechtzeitig := by decide +kernel

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Ich stelle den Verlängerungsantrag am 20. Juni 2029, die Konzession läuft am 15. Juni 2030 ab. Ist er rechtzeitig?
    **Antwort:** Nein, er ist zulässig, gilt aber als verspätet eingebracht (§ 28 Abs 1 Satz 2 SeilbG). Entscheidet die Behörde
    nicht vor dem Ablauf, gilt die Konzession bis zur Entscheidung als verlängert (§ 28 Abs 3 Satz 3, nicht gerechnet). -/
theorem frage_seilbahn_verlaengerung_spaet : verlaengerungsAntrag ⟨2030, 6, 15⟩ ⟨2029, 6, 20⟩ = .verspaetet := by decide +kernel

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Die Einstellungsfrist meines Seilbahnbetriebs endete am 1. Jänner 2030. Ich nehme den Betrieb am 30. April 2030 wieder
    auf. Ist die Konzession nach § 27 Z 2 zu entziehen? **Antwort:** Ja: die Dreimonatsfrist endete am 1. April 2030, sicher war man
    bis zu diesem Tag. Eine bewilligte Verlängerung ist hier keine. -/
theorem frage_seilbahn_einstellung : einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 4, 30⟩ .keine = .entziehungNachZ2 := by decide +kernel

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Die Einstellungsfrist endete am 1. Jänner 2030, die Frist wurde bis 2. Mai 2030 verlängert, ich nehme am 3. Juni 2030
    wieder auf. Ist die Konzession zu entziehen? **Antwort:** Offen: Es hängt davon ab, ob ‚diese Frist‘ in § 27 Z 2 SeilbG die
    Dreimonatsfrist oder die Einstellungsfrist meint. Sicher war man bis 2. Mai 2030. -/
theorem frage_seilbahn_einstellung_verlaengert :
    einstellungsFolge ⟨2030, 1, 1⟩ ⟨2030, 6, 3⟩ (.gewaehrt ⟨2030, 5, 2⟩) = .offen := by decide +kernel

open AustrianLawLean.SeilbG.Konzession in
/-- **Frage:** Die erste Betriebsbewilligung meiner Seilbahn (kein Schlepplift, nicht verlängert, nicht wiederaufgestellt) ist vom
    6. März 1974. Bis wann muss die erste Generalrevision abgeschlossen sein? **Antwort:** Bis 1. November 2028 (§ 4 Abs 3 Z 2 lit b
    SeilGV, so auch LVwG Tirol, LVwG-2026/15/0885-5; die Revision ist zugelassen). Sicher ist man, wer bis dahin abschließt. -/
theorem frage_seilbahn_generalrevision :
    generalrevisionFaellig (musterAnlage ⟨1974, 3, 6⟩) 0 = .am ⟨2028, 11, 1⟩ := by decide +kernel

/-! ## Gemeinschaftslizenz, Fahrerbescheinigung und Nachweis -/

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Eine Gemeinschaftslizenz wurde am 31. Jänner 2026 ausgestellt, es besteht kein Abgabegrund. Liegt der 1. Jänner 2036
    noch in der Befristung? **Antwort:** Ja, sie wird auf zehn Jahre ausgestellt (§ 7a Abs 2 GütbefG). -/
theorem frage_lizenz_gueltig :
    lizenzStand ⟨⟨2026, 1, 31⟩, none⟩ false ⟨2036, 1, 1⟩ = .innerhalbDerBefristung := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Meine Gemeinschaftslizenz wurde am 1. Februar 2020 ausgestellt und gilt laut Urkunde bis 31. Jänner 2030. Ist sie am
    1. März 2030 noch innerhalb der Befristung, weil Lizenzen zehn Jahre gelten? **Antwort:** Nein, sie behält ihr Gültigkeitsdatum
    (§ 26 Abs 12 GütbefG). -/
theorem frage_altlizenz :
    lizenzStand ⟨⟨2020, 2, 1⟩, some ⟨2030, 1, 31⟩⟩ false ⟨2030, 3, 1⟩ = .ausserhalbDerBefristung := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Eine Fahrerbescheinigung wurde am 31. Jänner 2026 ausgestellt. Liegt der 31. Jänner 2031 noch in der Befristung?
    **Antwort:** Offen: Es ist der Jahrestag. § 902 Abs 2 ABGB spricht dafür, dass sie noch gilt, regelt aber Fristen. Sicher ist
    man bis 30. Jänner 2031. -/
theorem frage_fahrerbescheinigung_abgelaufen :
    befristung ⟨2026, 1, 31⟩ fahrerbescheinigungDauer ⟨2031, 1, 31⟩ = .offen := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Ich brauche keine Abstellplätze nachzuweisen (keine Konzession nach § 1 Abs 1 Z 1). Im Verfahren über meine
    Gemeinschaftslizenz wurden die Voraussetzungen überprüft. Muss ich den fälligen Zehnjahresnachweis trotzdem erbringen?
    **Antwort:** Offen: Die Überprüfung gilt als Überprüfung der Voraussetzungen (§ 5 Abs 1a Satz 2), ob sie den Nachweis
    ersetzt, sagt der Text nicht. -/
theorem frage_konzession_nachweis : nachweisNoetig true false = .offen := by decide

open AustrianLawLean.GuetbefG.Gueltigkeitsdauer in
/-- **Frage:** Meine Konzession wurde am 15. Jänner 2019 erteilt, den Fünfjahresnachweis habe ich 2024 erbracht. Ist der nächste am
    15. Jänner 2029 fällig? **Antwort:** Offen: ab Erteilung zehn Jahre (2029) oder zehn Jahre nach dem Nachweis 2024 (2034), das
    Gesetz sagt es für alte Konzessionen nicht. Wer den Nachweis bis 15. Jänner 2029 erbringt, ist sicher. -/
theorem frage_nachweis_alte_konzession : nachweisFaelligAm ⟨2019, 1, 15⟩ 10 = .offen := by decide

/-! ## Schifferausweis und Befähigungszeugnis -/

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Nach Vorfällen am 1. Jänner 2023 und am 1. Juni 2023 passiert am 1. Jänner 2024 ein dritter Anlass nach § 125 Abs 2.
    Wird das Befähigungszeugnis für zwei Jahre ausgesetzt? **Antwort:** Ja, es ist der zweite Wiederholungsfall innerhalb von fünf
    Jahren ab dem ersten Anlass. Wie lange man danach wirklich nicht fahren darf, hängt auch vom Beginn der Aussetzung und von der
    Wiederausfolgung des Zeugnisses ab (§ 125 Abs 7 und 10). -/
theorem frage_befaehigung_aussetzung :
    aussetzungDauer [⟨2023, 1, 1⟩, ⟨2023, 6, 1⟩] ⟨2024, 1, 1⟩ = .monate 24 := by decide

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Anlässe am 1. Jänner 2023 und am 1. März 2028, der nächste am 1. Juni 2028. Wie lange wird ausgesetzt?
    **Antwort:** Offen: sechs Monate oder ein Jahr, je nachdem, ob mit dem Anlass 2028 ein neuer Beobachtungszeitraum begann
    (§ 125 Abs 2 SchFG; die Materialien sprechen dafür, entschieden ist es nicht). -/
theorem frage_befaehigung_neubeginn :
    aussetzungDauer [⟨2023, 1, 1⟩, ⟨2028, 3, 1⟩] ⟨2028, 6, 1⟩ = .offen := by decide

open AustrianLawLean.SchFG.Befaehigung in
/-- **Frage:** Ich bin Fremder, mein Schifferausweis wird am 1. März 2026 ausgestellt, meine Aufenthaltsberechtigung gilt bis 2033.
    Kann er über den 1. März 2031 hinaus befristet werden? **Antwort:** Nein, längstens auf fünf Jahre (§ 10 Abs 3 SchFG); nach dem
    Wortlaut führen auch die Verlängerungen nicht darüber hinaus. -/
theorem frage_schifferausweis_fremde :
    schifferausweisFremde ⟨2026, 3, 1⟩ (.befristet ⟨2033, 1, 1⟩) = ⟨2031, 3, 1⟩ := by decide

end AustrianLawLean.Fragen.Verkehrsrecht
