import AustrianLawLean.HSchG.Hinweisgeber
import AustrianLawLean.FWBG.Wettbewerb
import AustrianLawLean.SBBG.Sozialbetrug

/-!
# Fragen: Hinweisgeben, Handelspraktiken und Sozialbetrug

Beispielfragen an die Module von AP HSchG, FWBG und SBBG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LohndumpingHinweise

/-! ## Hinweise im Betrieb -/

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Meine GmbH in Österreich hat 120 Beschäftigte. Musste sie schon ab dem 25. Februar 2023 eine interne
    Stelle für Hinweise haben?
    **Antwort:** Nein, erst seit dem 17. Dezember 2023. Seither ist die Stelle Pflicht. -/
theorem frage_interne_stelle_120 :
    internePflicht true 120 false ⟨2023, 2, 25⟩ = false ∧ internePflicht true 120 false ⟨2023, 12, 17⟩ = true := by decide +kernel

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Ich habe in Österreich am 1. Dezember 2026 einen Missstand schriftlich gemeldet. Reicht es, wenn die
    Meldestelle den Eingang am 9. Dezember bestätigt?
    **Antwort:** Ja, der 9. Dezember ist noch rechtzeitig, weil der 8. Dezember ein Feiertag ist. Bestätigen muss die Stelle
    aber so rasch wie möglich. -/
theorem frage_bestaetigung_frist :
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = .ja ∧
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein := by decide +kernel

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Was kann mich in Österreich eine wissentlich falsche Meldung kosten?
    **Antwort:** Bis zu 20 000 Euro Verwaltungsstrafe, im Wiederholungsfall bis zu 40 000 Euro. Ist die Tat anderswo
    strenger bedroht, gilt diese Strafe. -/
theorem frage_strafe_falschmeldung :
    verwaltungsstrafeHoechstbetrag false false = some 2000000 ∧
    verwaltungsstrafeHoechstbetrag true false = some 4000000 ∧
    verwaltungsstrafeHoechstbetrag false true = none := by decide +kernel

open AustrianLawLean.HSchG.Hinweisgeber in
/-- **Frage:** Darf mich mein Arbeitgeber in Österreich kündigen, weil ich einen Verstoß intern gemeldet habe?
    **Antwort:** Nein, wenn Sie gute Gründe hatten, ihn für wahr und vom Gesetz erfasst zu halten, und die Kündigung Vergeltung
    ist. Dann ist sie unwirksam. Auch ohne diesen Schutz kann eine Kündigung aus anderen Gründen unwirksam sein. Lassen Sie
    sich rasch beraten. -/
theorem frage_hinweis_kuendigung :
    (folgen hinweisBeispiel .rechtsgeschaeftlich .ja .nein).unwirksam = .ja := by decide

/-! ## Zahlungen und unlautere Handelspraktiken -/

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Ein Händler in Österreich bezahlt verderbliche Lebensmittel aus regelmäßiger Lieferung, der
    Lieferzeitraum endet am 4. Mai 2026. Darf er erst am 4. Juni zahlen?
    **Antwort:** Nein, die 30 Tage enden am 3. Juni. Das gilt nur in Lieferbeziehungen ab bestimmten Umsatzgrenzen und mit
    wenigen Ausnahmen. Die Frist läuft später, wenn der Lieferant den Betrag erst später festlegt. -/
theorem frage_zahlungsfrist_verderblich :
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 3⟩ = .ja ∧
    zahlungZulaessig ⟨true, true, ⟨2026, 5, 1⟩, ⟨2026, 5, 4⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, false⟩ ⟨2026, 6, 4⟩ = .nein := by decide +kernel

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Ein Abnehmer in Österreich storniert verderbliche Ware 29 Tage vor der Lieferung. Ist das zu kurzfristig?
    **Antwort:** Ja. Unter 30 Tagen gilt eine Stornierung immer als kurzfristig. Bei genau 30 Tagen ist es offen. -/
theorem frage_storno :
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 12⟩ = .ja ∧
    stornoKurzfristig true ⟨2026, 6, 10⟩ ⟨2026, 5, 11⟩ = .offen := by decide +kernel

open AustrianLawLean.FWBG.Wettbewerb in
/-- **Frage:** Gelten die Regeln gegen unfaire Handelspraktiken in Österreich, wenn Lieferant und Käufer je 2 Millionen
    Euro Jahresumsatz haben?
    **Antwort:** Nein. Der Käufer muss mehr als 2 Millionen Euro umsetzen. Für öffentliche Käufer gilt eine eigene Regel. -/
theorem frage_anwendungsbereich_gleich :
    abschnittAnwendbar true false 200000000 200000000 = false ∧
    abschnittAnwendbar true false 200000000 200000001 = true := by decide +kernel

/-! ## Sozialbetrug und Kontosperren -/

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Darf eine Bank in Österreich eine Überweisung wegen eines Scheinunternehmens länger als 30 Tage
    zurückhalten?
    **Antwort:** Ja, bis zu 90 Tage, wenn es um das rechtskräftig festgestellte Scheinunternehmen selbst geht und das
    Finanzamt für Betrugsbekämpfung verlängert hat. Sonst sind bei einer solchen Anordnung 30 Tage die Grenze. Andere
    Gründe für eine Sperre sind damit nicht gemeint. -/
theorem frage_nichtabwicklung :
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion true 90 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion false 31 = some false ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft true 31 = some false := by decide +kernel

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Darf die Sozialbetrugsdatenbank in Österreich einen bloßen Verdacht über mich länger als fünf Jahre
    speichern?
    **Antwort:** Nein. Spätestens nach fünf Jahren endet die Speicherung. Bestätigt sich der Verdacht nicht, muss sofort
    gelöscht werden. -/
theorem frage_verdachtsdaten :
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 10⟩ false = some true ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ false = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ true = some false := by decide +kernel

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Die Mitteilung, mein Unternehmen sei ein Scheinunternehmen, wurde in Österreich am 1. Dezember 2026
    zugestellt. Kann ich am 9. Dezember noch widersprechen?
    **Antwort:** Ja, weil der 8. Dezember ein Feiertag ist. Ein Brief genügt aber nicht. Sie müssen persönlich
    vorsprechen. -/
theorem frage_widerspruch :
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = some .nein := by decide +kernel

open AustrianLawLean.SBBG.Sozialbetrug in
/-- **Frage:** Ich habe in Österreich einen Subunternehmer beauftragt, der sich als Scheinunternehmen herausstellt. Muss ich
    dessen Arbeiter bezahlen?
    **Antwort:** Ja, wenn die Feststellung schon rechtskräftig war und Sie beim Auftrag wussten oder wissen mussten, dass es
    eine Scheinfirma ist. Dann haften Sie zusätzlich für den Lohn. Ob das auch für Aufträge vor der Feststellung gilt, ist
    bis Ende 2026 offen. -/
theorem frage_haftung_scheinunternehmen :
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.LohndumpingHinweise
