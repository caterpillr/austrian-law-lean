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
/-- **Frage:** Mein Betrieb ist eine GmbH mit 120 Beschäftigten. Muss sie schon seit dem 25. Februar 2023 eine interne Stelle für Hinweise haben?
    **Antwort:** Nein, erst seit dem 17. Dezember 2023 (HSchG § 11 Abs 1, § 28 Abs 2). -/
theorem frage_interne_stelle_120 :
    internePflicht true 120 false ⟨2023, 2, 25⟩ = false ∧ internePflicht true 120 false ⟨2023, 12, 17⟩ = true := by decide +kernel

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Ich habe meinen Missstand am 1. Dezember 2026 schriftlich gemeldet. Reicht es, wenn die Stelle den Eingang am 9. Dezember
    bestätigt? **Antwort:** Ja, die äußerste Frist läuft bis zum 9. Dezember, weil der siebte Tag (8. Dezember) ein Feiertag ist; unverzüglich
    muss sie aber ohnehin bestätigen (HSchG § 9 Abs 1; die Verschiebung nach Art 5 EuFrÜb ist eine Lesart). -/
theorem frage_bestaetigung_frist :
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = .ja ∧
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein := by decide +kernel

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Kann mich eine wissentlich falsche Meldung mehr als 20 000 Euro kosten? **Antwort:** Ja, bei Wiederholung bis zu 40 000 Euro,
    sonst höchstens 20 000 Euro. Ist die Tat nach einer anderen Bestimmung strenger bedroht, gilt stattdessen diese (HSchG § 24). -/
theorem frage_strafe_falschmeldung :
    verwaltungsstrafeHoechstbetrag false false = some 2000000 ∧
    verwaltungsstrafeHoechstbetrag true false = some 4000000 ∧
    verwaltungsstrafeHoechstbetrag false true = none := by decide +kernel

/-! ## Zahlungen und unlautere Handelspraktiken -/

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Ein Händler bezahlt verderbliche Ware aus regelmäßiger Lieferung, der Lieferzeitraum endet am 4. Mai 2026. Darf er am 4. Juni 2026 zahlen?
    **Antwort:** Nein, wenn der Abschnitt für die beiden gilt, keine Ausnahme des § 5c Abs 3 greift und der Betrag nicht erst später vom
    Lieferanten festgelegt wurde: Die Frist endet nach 30 Tagen am 3. Juni 2026 (FWBG Anhang I Z 1 lit a). -/
theorem frage_zahlungsfrist_verderblich :
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 3⟩ = .ja ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 4⟩ = .nein := by decide +kernel

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Ein Abnehmer storniert verderbliche Ware 29 Tage vor der Lieferung. Gilt das als kurzfristig?
    **Antwort:** Ja, unter 30 Tagen gilt eine Stornierung in jedem Fall als kurzfristig (FWBG Anhang I Z 2). Bei genau 30 Tagen Vorlauf ist es offen. -/
theorem frage_storno :
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 12⟩ = .ja ∧
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 11⟩ = .offen := by decide +kernel

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Gilt der Abschnitt über unlautere Handelspraktiken, wenn der Lieferant 2 Millionen Euro und der Käufer ebenfalls 2 Millionen Euro Jahresumsatz hat?
    **Antwort:** Nein, der Käufer muss mehr als 2 Millionen Euro umsetzen (FWBG § 5a Abs 2 Z 1; die Aufzählung ist nach dem Modell abschließend,
    Lesart). Angenommen ist, dass der Käufer keine Behörde oder öffentliche Einrichtung ist; für diese gilt eine eigene Regel (§ 5a Abs 4). -/
theorem frage_anwendungsbereich_gleich :
    abschnittAnwendbar true false 200000000 200000000 = false ∧
    abschnittAnwendbar true false 200000000 200000001 = true := by decide +kernel

/-! ## Sozialbetrug und Kontosperren -/

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Darf eine Bank meine Geldtransaktionen länger als 30 Tage zurückhalten? **Antwort:** Ja, aber nur, wenn die Transaktion ein
    rechtskräftig als Scheinunternehmen festgestelltes Unternehmen betrifft und das Amt für Betrugsbekämpfung nach Prüfung der Notwendigkeit
    und Verhältnismäßigkeit verlängert hat, höchstens auf 90 Tage (SBBG § 8a Abs 1 Z 1, Abs 2). Sonst sind 30 Tage die Grenze. -/
theorem frage_nichtabwicklung :
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion true 90 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion false 31 = some false ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft true 31 = some false := by decide +kernel

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Darf die Sozialbetrugsdatenbank einen bloßen Verdacht über mich länger als fünf Jahre speichern? **Antwort:** Nein, mit dem
    Jahrestag der ersten Verarbeitung endet die Zeit (SBBG § 5 Abs 7; der Jahrestag zählt noch, Lesart). Stellt sich der Verdacht als
    unbestätigt heraus, sind die Daten sofort zu löschen. -/
theorem frage_verdachtsdaten :
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 10⟩ false = some true ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ false = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ true = some false := by decide +kernel

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Die Mitteilung über den Verdacht wurde am 1. Dezember 2026 zugestellt. Kann ich noch am 9. Dezember widersprechen?
    **Antwort:** Ja, die Wochenfrist endet am 9. Dezember, weil der siebte Tag ein Feiertag ist (SBBG § 8 Abs 7 und 12, § 108 Abs 3 BAO).
    Ein Brief genügt aber nicht: Der Widerspruch ist nur durch persönliche Vorsprache möglich. -/
theorem frage_widerspruch :
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.LohndumpingHinweise
