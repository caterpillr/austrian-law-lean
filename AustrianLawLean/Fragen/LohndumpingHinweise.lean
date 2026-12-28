import AustrianLawLean.HSchG.Hinweisgeber
import AustrianLawLean.FWBG.Wettbewerb
import AustrianLawLean.SBBG.Sozialbetrug

/-!
# Fragen: Hinweisgeben, Lohndumping und Sozialbetrug

Beispielfragen an die Module von AP HSchG, FWBG und SBBG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LohndumpingHinweise

/-! ## Hinweise im Betrieb -/

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Mein Betrieb hat 120 Beschäftigte. Muss er schon seit dem 25. Februar 2023 eine interne Stelle für Hinweise haben?
    **Antwort:** Nein, erst seit dem 17. Dezember 2023 (HSchG § 11 Abs 1, § 28 Abs 2). -/
theorem frage_interne_stelle_120 :
    internePflicht 120 false ⟨2023, 2, 25⟩ = false ∧ internePflicht 120 false ⟨2023, 12, 17⟩ = true := by decide

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Ich habe meinen Missstand am 1. Dezember 2026 schriftlich gemeldet. Bis wann muss die Stelle den Eingang bestätigen?
    **Antwort:** Ja, spätestens bis zum 8. Dezember 2026; unverzüglich muss sie es ohnehin (HSchG § 9 Abs 1). Der 8. Dezember ist ein Feiertag;
    ob die Frist dann bis zum 9. Dezember läuft, ist offen. -/
theorem frage_bestaetigung_frist :
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = .ja ∧
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = .offen := by decide

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Was droht, wenn jemand wissentlich eine falsche Meldung macht?
    **Antwort:** Ja, bis zu 20 000 Euro, bei Wiederholung bis zu 40 000 Euro. Gilt eine strengere Strafe, trifft der Satz des § 24 die Tat nicht. -/
theorem frage_strafe_falschmeldung :
    verwaltungsstrafeHoechstbetrag false false = some 2000000 ∧
    verwaltungsstrafeHoechstbetrag true false = some 4000000 ∧
    verwaltungsstrafeHoechstbetrag false true = none := by decide

/-! ## Zahlungen und unlautere Handelspraktiken -/

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Ein Händler bezahlt verderbliche Ware aus regelmäßiger Lieferung, der Lieferzeitraum endet am 4. Mai 2026. Darf er am 4. Juni 2026 zahlen?
    **Antwort:** Nein. Die Frist endet nach 30 Tagen am 3. Juni 2026 (FWBG Anhang I Z 1 lit a Doppelbuchstabe i); am 3. Juni ist die Zahlung zulässig. -/
theorem frage_zahlungsfrist_verderblich :
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 3⟩ = .ja ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 4⟩ = .nein := by decide

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Ein Abnehmer storniert verderbliche Ware 29 Tage vor der Lieferung. Gilt das als kurzfristig?
    **Antwort:** Ja, unter 30 Tagen gilt eine Stornierung in jedem Fall als kurzfristig (FWBG Anhang I Z 2). Bei genau 30 Tagen Vorlauf ist es offen. -/
theorem frage_storno :
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 12⟩ = .ja ∧
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 11⟩ = .offen := by decide

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Gilt der Abschnitt über unlautere Handelspraktiken, wenn der Lieferant 2 Millionen Euro und der Käufer ebenfalls 2 Millionen Euro Jahresumsatz hat?
    **Antwort:** Nein, der Käufer muss mehr als 2 Millionen Euro umsetzen (FWBG § 5a Abs 2 Z 1; die Aufzählung ist nach dem Modell abschließend, Lesart). -/
theorem frage_anwendungsbereich_gleich :
    abschnittAnwendbar true false 200000000 200000000 = false ∧
    abschnittAnwendbar true false 200000000 200000001 = true := by decide

/-! ## Sozialbetrug und Kontosperren -/

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Wie lange darf eine Bank meine Geldtransaktionen nach einer Mitteilung des Amtes für Betrugsbekämpfung zurückhalten?
    **Antwort:** Ja, höchstens 30 Tage (SBBG § 8a Abs 2). Bis zu 90 Tage sind nur möglich, wenn die Transaktion selbst ein rechtskräftig als
    Scheinunternehmen festgestelltes Unternehmen betrifft (§ 8a Abs 1 Z 1). -/
theorem frage_nichtabwicklung :
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft 30 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft 31 = some false ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion 90 = some true := by decide

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Wie lange darf die Sozialbetrugsdatenbank einen bloßen Verdacht über mich speichern?
    **Antwort:** Ja, bis zum Jahrestag der ersten Verarbeitung, danach sind die Daten zu löschen (SBBG § 5 Abs 7; der Jahrestag zählt noch, Lesart).
    Stellt sich der Verdacht als unbestätigt heraus, sind die Daten sofort zu löschen. -/
theorem frage_verdachtsdaten :
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 10⟩ false = some true ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ false = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ true = some false := by decide

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Die Mitteilung über den Verdacht wurde am 1. Dezember 2026 zugestellt. Bis wann kann ich widersprechen?
    **Antwort:** Offen. Der siebte Tag ist der 8. Dezember, ein Feiertag. Ob die BAO-Verschiebung auf den 9. Dezember gilt, sagt der Text nicht
    (SBBG § 8 Abs 7, Abs 12 mit § 108 BAO). -/
theorem frage_widerspruch_offen :
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = some .ja ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .offen := by decide

end AustrianLawLean.Fragen.LohndumpingHinweise
