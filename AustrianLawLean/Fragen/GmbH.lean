import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer
import AustrianLawLean.FlexKapGG.Anteile
import AustrianLawLean.WiEReG.Eigentuemer
import AustrianLawLean.UGB.UebergangSchillingKapital

/-!
# Fragen: GmbH und FlexCo

Beispielfragen an die Module von AP 20. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GmbH

/-! ## GmbH gründen -/

open GmbHG.Gruendung in
/-- **Frage:** Wir gründen eine GmbH mit 10 000 Euro Stammkapital, das ganz in bar zu leisten ist. Reichen
    5 000 Euro Einzahlung zum Start?
    **Antwort:** Ja. Nach § 10 Abs 1 GmbHG müssen auf jede Bareinlage mindestens ein Viertel und auf alle
    Bareinlagen zusammen mindestens 5 000 Euro eingezahlt sein; bei 10 000 Euro ist die Hälfte also
    genug. 4 999 Euro reichen nicht. Bei 30 000 Euro Stammkapital reichen 5 000 Euro nicht mehr, dann
    sind es 7 500 Euro (ein Viertel). Eine Gründungsprivilegierung mit weniger Kapital gibt es nicht
    mehr. -/
theorem frage_einzahlung_10000 :
    einzahlungOk mindestStammeinlage false [bareinlage 1000000 500000] = true ∧
    einzahlungOk mindestStammeinlage false [bareinlage 1000000 499900] = false ∧
    einzahlungOk mindestStammeinlage false [bareinlage 3000000 500000] = false := by
  decide

open FlexKapGG.Anteile GmbHG.Gruendung in
/-- **Frage:** Kann ich bei der FlexCo mit einer Stammeinlage von nur 1 Euro einsteigen, und braucht die
    FlexCo weniger Gründungskapital als die GmbH?
    **Antwort:** Ja zum ersten, nein zum zweiten. Die Stammeinlage darf bei der FlexCo 1 Euro betragen
    (§ 3 FlexKapGG; bei der GmbH mindestens 70 Euro nach § 6 Abs 1 GmbHG). Das Stammkapital von
    10 000 Euro und die Einzahlung von insgesamt 5 000 Euro bleiben aber gleich: Mit 2 500 Euro
    eingezahlt scheitert auch die FlexCo. -/
theorem frage_flexco_einlage :
    stammeinlagenOk mindestStammeinlageFlex [bareinlage 990000 0, bareinlage 100 0] = true ∧
    stammeinlagenOk mindestStammeinlage [bareinlage 990000 0, bareinlage 100 0] = false ∧
    einzahlungOkFlex false [bareinlage 990000 247500, bareinlage 10000 2500] = false := by
  decide

/-! ## Anteil abtreten -/

open GmbHG.Gesellschafter GmbHG.Gruendung FlexKapGG.Anteile in
/-- **Frage:** Ich verkaufe meinen GmbH-Anteil an eine Freundin. Genügt ein schriftlicher Vertrag, oder
    braucht es einen Notariatsakt, und wie ist das bei einer FlexCo?
    **Antwort:** Ja, bei der GmbH braucht es einen Notariatsakt (§ 76 Abs 2 GmbHG); ein schriftlicher
    Vertrag genügt nicht, und ohne Notariatsakt ist die Abtretung nach OGH RS0060256 gar nicht
    vorhanden. Bei der FlexCo genügt stattdessen auch eine Urkunde einer Notarin oder Rechtsanwältin
    (§ 12 FlexKapGG), Unternehmenswert-Anteile brauchen nur die Schriftform (§ 9 Abs 6). -/
theorem frage_abtretung_form :
    wirkung .abtretung .schriftlich = .keinGeschaeft ∧
    wirkung .abtretung .notariatsakt = .wirksam ∧
    formgerechtFlex .geschaeftsanteil .anwaltsurkunde = true ∧
    formgerechtFlex .unternehmenswertAnteil .schriftlich = true := by
  decide

/-! ## Wirtschaftliche Eigentümer -/

open WiEReG.Eigentuemer in
/-- **Frage:** Ich halte 30 % an einer GmbH, mein Partner 70 %. Bin ich wirtschaftliche Eigentümerin, die
    ins Register gemeldet werden muss, und was gilt bei genau 25 %?
    **Antwort:** Ja. Wirtschaftlicher Eigentümer ist nach § 2 Z 1 lit a WiEReG (bis 9. Juli 2027; danach genügen 25 %), wer mehr als 25 % hält. Mit
    genau 25 % ist man es bis dahin nicht, mit 25,01 % schon. Die Gesellschaft muss die Daten binnen vier Wochen
    nach der Eintragung ins Firmenbuch melden (§ 5 WiEReG). -/
theorem frage_wirtschaftliche_eigentuemerin :
    feststellung 10000 [.person 1 3000, .person 2 7000] [] = .eigentuemer [1, 2] ∧
    mehrAlsViertel 2500 10000 = false ∧ mehrAlsViertel 2501 10000 = true ∧
    meldungRechtzeitig 28 = true := by
  decide

/-! ## Gesellschafter-Geschäftsführer: 4 mal 25 % oder 2 mal 50 % -/

open GmbHG.GesellschafterGeschaeftsfuehrer in
/-- **Frage:** Vier Freunde gründen eine GmbH mit je 25 % und sind alle Geschäftsführer. Können sie normal
    angestellt sein, mit Lohnsteuer, ASVG, Arbeitslosenversicherung und Abfertigung neu?
    **Antwort:** Ja, im Modell. Mit genau 25 % ist man nicht wesentlich beteiligt (§ 22 Z 2 EStG: mehr
    als 25 %), also lohnsteuerpflichtig nach § 25 Abs 1 Z 1 lit b EStG, und man kann weder mit einfacher
    noch mit Dreiviertelmehrheit etwas blockieren; damit ist jede ASVG-Dienstnehmerin (VwGH Ra
    2025/08/0025), arbeitslosenversichert und mit Abfertigung neu. Das gilt im Regelfall, vorbehaltlich
    des Gesamtbildes im Einzelfall und der Regeln im Gesellschaftsvertrag. -/
theorem frage_vier_mal_25 :
    folgen 2500 {} = Folgen.mk .nichtselbstaendigLohnsteuer .asvgDienstnehmerin true true := by
  decide

open GmbHG.GesellschafterGeschaeftsfuehrer in
/-- **Frage:** Zwei Freundinnen gründen eine GmbH mit je 50 % und sind beide Geschäftsführerinnen. Sind
    sie auch ASVG-Dienstnehmerinnen mit Lohnsteuer und Arbeitslosenversicherung, und was ändert sich ab
    25,01 %?
    **Antwort:** Nein. Mit 50 % ist man wesentlich beteiligt (Einkünfte aus sonstiger selbständiger Arbeit
    nach § 22 Z 2 EStG) und kann Weisungen blockieren; damit ist man nach dem VwGH nicht
    ASVG-Dienstnehmerin, sondern regelmäßig (bei Überschreiten der Versicherungsgrenze oder auf Antrag
    nach § 2 Abs 1 Z 4 GSVG) nach dem GSVG versichert, ohne Arbeitslosenversicherung und
    Abfertigung neu. Die steuerliche Grenze liegt bei mehr als 25 %: schon mit 25,01 % ist man
    wesentlich beteiligt, bei einfacher Weisungsmehrheit aber weiter ASVG-Dienstnehmerin. Angenommen ist, dass die
    Beschäftigung sonst alle Merkmale eines Dienstverhältnisses aufweist (Wertung
    `dienstverhaeltnisMerkmale := .ja`); bleibt das offen, ist die Einkunftsart `merkmaleOffen`, die Versicherung
    ändert sich nicht. -/
theorem frage_zwei_mal_50 :
    folgen 5000 { dienstverhaeltnisMerkmale := .ja } = Folgen.mk .sonstigeSelbstaendig .gsvgZ4 false false ∧
    (folgen 2501 { dienstverhaeltnisMerkmale := .ja }).einkunftsart = .sonstigeSelbstaendig ∧
    (folgen 2501 {}).versicherung = .asvgDienstnehmerin := by
  decide

open UGB.UebergangSchillingKapital Grundlagen.Wertung ZPO.UebergangRegel in
/-- **Frage:** Das Stammkapital unserer GmbH lautet noch auf Schilling. Müssen wir umstellen?
    **Antwort:** Nein, Ihr Stammkapital darf weiter auf Schilling lauten.
    Wurde Ihre GmbH vor 1999 eingetragen oder angemeldet, trägt das Gericht eine Kapitalerhöhung oder -herabsetzung erst ein, wenn Sie den Gesellschaftsvertrag vorher oder zugleich auf Euro umstellen (Art 10 § 5 UGB).
    Wurde sie 1999 bis 2001 gegründet, gilt das bei jeder Änderung des Vertrags (Art 10 § 6 UGB).
    Bis dahin lesen Sie die Schillingbeträge zum festen Kurs als Euro (OGH 6Ob240/99h). -/
theorem frage_stammkapital_schilling :
    schilling .p5 = .besteht ∧ schilling .p6 = .besteht ∧
    eintragung .p5 .kapitalbeschluss (kt 2026 12 24) .nein = .ausgeschlossen ∧
    eintragung .p5 .kapitalbeschluss (kt 2026 12 24) .ja = .nichtGeregelt ∧
    eintragung .p5 .vertragsaenderung (kt 2026 12 24) .nein = .nichtGeregelt ∧
    eintragung .p6 .vertragsaenderung (kt 2026 12 24) .nein = .ausgeschlossen ∧
    eintragung .p6 .vertragsaenderung (kt 2026 12 24) .ja = .nichtGeregelt := by decide

end AustrianLawLean.Fragen.GmbH
