import AustrianLawLean.NOeKHG.Entschaedigung
import AustrianLawLean.WrKHG.Entschaedigung
import AustrianLawLean.StmkKSG.Entschaedigung

/-!
# Fragen: Katastrophenhilfe in Niederösterreich, Wien und der Steiermark

Beispielfragen an die Module `NOeKHG.Entschaedigung`, `WrKHG.Entschaedigung` und `StmkKSG.Entschaedigung`. Die Antworten beruhen auf
der Fassung vom 30. Dezember 2026 (Geltungsbeginn im Kopf der Module). Beträge und Fristen aus dem Gesetz; Lesarten sind benannt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KatastrophenhilfeLaender

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.NOeKHG.Entschaedigung AustrianLawLean.WrKHG.Entschaedigung AustrianLawLean.StmkKSG.Entschaedigung

/-- **Frage:** In Niederösterreich hat die Bezirksverwaltungsbehörde mich während einer Katastrophe verpflichtet, mein Grundstück für Schutzmaßnahmen
    zu dulden. Dabei ist ein Schaden entstanden. Habe ich einen Anspruch auf Entschädigung?
    **Antwort:** Ja, wenn die Maßnahme nicht überwiegend dem Schutz von mir oder meinen Angehörigen diente (§ 21 Abs 1 NÖ Katastrophenhilfegesetz 2016).
    Die Entschädigung muss schriftlich innerhalb eines Jahres ab dem Ende der Katastrophe geltend gemacht werden (§ 21 Abs 2). -/
theorem frage_noe_entschaedigung :
    anspruch true .nein = .ja ∧ anspruch true .ja = .nein ∧ anspruch false .nein = .nein := by
  decide

/-- **Frage:** In Niederösterreich ist das Ende der Katastrophe am 1. März 2028. Bis wann muss ich meine Entschädigung spätestens schriftlich
    geltend machen?
    **Antwort:** Ja, bis zum 1. März 2029, dem gleichnamigen Tag im folgenden Jahr (§ 21 Abs 2). Wer am 2. März 2029 anmeldet, ist zu spät. Offen bleibt,
    ob das Ende der Katastrophe der Tag ist, an dem die Verordnung aufgehoben wird (Lesart). -/
theorem frage_katastrophenhilfelaender_noe_frist :
    geltendmachungRechtzeitig ⟨2028, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2028, 3, 1⟩ ⟨2029, 3, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Wien bin ich als Helfer bei einem Einsatz verletzt worden. Der Unfall war am 5. Mai 2021. Ich melde den Schaden am 10. November
    2021 bei der Gemeinde an. Ist das rechtzeitig?
    **Antwort:** Nein, nicht ohne Weiteres. Die sechs Monate endeten am 5. November 2021; danach zählt nur, ob Sie nachweisen können, dass Sie nicht in der
    Lage waren, rechtzeitig anzumelden (§ 23 Abs 2 Wiener Katastrophenhilfe- und Krisenmanagementgesetz). -/
theorem frage_wien_schaden_frist :
    schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 10⟩ .nein = .nein ∧
    schadenFristEingehalten ⟨2021, 5, 5⟩ ⟨2021, 11, 10⟩ .ja = .ja := by
  decide +kernel

/-- **Frage:** In Wien hat die Gemeinde meinen Garten für einen Einsatz genutzt. Ich habe den Schaden am 1. März 2021 angemeldet, wir konnten uns nicht
    einigen. Kann ich schon vor Gericht gehen?
    **Antwort:** Offen bis zum 1. September 2021, weil eine Einigung noch möglich ist. Ab dem 2. September 2021 ist der Gerichtsweg
    offen, sofern keine Einigung zustande kommt (§ 22 Abs 2). -/
theorem frage_wien_gericht :
    AustrianLawLean.WrKHG.Entschaedigung.gerichtsweg ⟨2021, 3, 1⟩ ⟨2021, 9, 1⟩ .nein = .offen ∧
    AustrianLawLean.WrKHG.Entschaedigung.gerichtsweg ⟨2021, 3, 1⟩ ⟨2021, 9, 2⟩ .nein = .ja := by
  decide +kernel

/-- **Frage:** In der Steiermark bin ich Leistungsverpflichteter nach § 11 oder § 12 und habe am 1. Juni 2010 vom Anspruch erfahren. Bis wann muss ich
    ihn anmelden?
    **Antwort:** Bis zum 1. Dezember 2010, dem gleichnamigen Tag im sechsten Monat danach (§ 15 Abs 2 Steiermärkisches Katastrophenschutzgesetz).
    Das gilt, wenn der Tag kein freier Tag ist; der 1. Dezember 2010 ist keiner. -/
theorem frage_stmk_anmeldung :
    anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 1⟩ = .ja ∧ anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** In der Steiermark habe ich den Schaden am 1. Juni 2010 angemeldet, eine Einigung kam nicht zustande. Kann ich das Bezirksgericht anrufen?
    **Antwort:** Offen bis zum 1. Dezember 2010. Ab dem 2. Dezember 2010 ist der Weg zum Bezirksgericht offen, wenn keine Übereinkunft
    zustande kam (§ 15 Abs 2 Satz 2); ist die Anmeldung verspätet, ist der Anspruch verloren. Mit einer Übereinkunft gibt es keinen Gerichtsweg. -/
theorem frage_stmk_gericht :
    AustrianLawLean.StmkKSG.Entschaedigung.gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 11, 30⟩ .ja .nein = .offen ∧
    AustrianLawLean.StmkKSG.Entschaedigung.gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ .ja .nein = .ja ∧
    AustrianLawLean.StmkKSG.Entschaedigung.gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ .ja .ja = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KatastrophenhilfeLaender
