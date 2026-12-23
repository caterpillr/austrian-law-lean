import AustrianLawLean.EheG.Eheverbote
import AustrianLawLean.EheG.Aufhebung
import AustrianLawLean.EheG.ScheidungsrechtAusschluss
import AustrianLawLean.EheG.UnterhaltUnabhaengig
import AustrianLawLean.EheG.UnterhaltWegfall
import AustrianLawLean.EheG.UnterhaltVergangenheit
import AustrianLawLean.EheG.Aufteilung
import AustrianLawLean.EheG.AufteilungAnordnungen
import AustrianLawLean.EheG.Geltung

/-!
# Fragen: Ehe schließen, anfechten, verzeihen, nach der Scheidung

Fragen an die Module zum Ehegesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Stand: 23. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Eherecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open EheG.Eheverbote in
/-- **Frage:** Darf ich meine Cousine heiraten? **Antwort:** Nein, im Modell, wenn die Eheschließung ab dem 1. August 2025 ist: Seither
    sind auch Cousins und Cousinen verboten (Verwandte bis zum vierten Grad, § 6 EheG), und bei Blutsverwandtschaft wäre eine
    trotzdem geschlossene Ehe nichtig. Für Ehen, die davor geschlossen wurden, gilt das alte Recht: damals war es erlaubt. Ob man
    wirklich Cousins sind (gemeinsame Großeltern), lässt sich mit Geburtsurkunden klären; das Standesamt prüft es. -/
theorem frage_cousine_heiraten :
    verbotVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (2, 2))) true = true ∧
    nichtigVerwandtschaft .ab2025 (verwandtschaftNachZeugungen (some (2, 2))) true = .ja ∧
    verbotVerwandtschaft .vor2025 (verwandtschaftNachZeugungen (some (2, 2))) true = false := by
  decide

open EheG.Aufhebung in
/-- **Frage:** Ich habe nach der Hochzeit erfahren, dass ich über etwas Wichtiges getäuscht wurde. Kann ich die Ehe aufheben
    lassen, und bis wann? **Antwort:** Möglich, wenn die Täuschung arglistig war, etwas betraf, ohne das Sie nicht geheiratet
    hätten, und nicht von einem Dritten ohne Wissen Ihres Ehemanns oder Ihrer Ehefrau kam (§ 38 EheG). Eine Täuschung über
    Geld und Vermögen zählt nicht. Wer danach zeigt, dass die Ehe weitergehen soll, verliert das Recht. Die Ehe endet nicht von
    selbst: Die Aufhebung muss man bei Gericht einklagen, innerhalb eines Jahres ab dem Tag, an dem Sie es erfahren haben
    (§ 40 EheG). Wie ein Umstand einzuordnen ist,
    entscheidet das Gericht. Ein Gespräch mit einer Anwältin, einem Anwalt oder einer Familienberatungsstelle noch vor Ablauf
    der Frist ist sinnvoll; die Scheidung bleibt daneben möglich. -/
theorem frage_taeuschung :
    aufhebbar38 true .ja .ehegatte false false = .ja ∧ aufhebbar38 true .ja .ehegatte true false = .nein ∧
    aufhebbar38 true .ja .ehegatte false true = .nein ∧
    jahresfristEnde ⟨2027, 3, 1⟩ = ⟨2028, 3, 1⟩ := by
  decide

open EheG.ScheidungsrechtAusschluss in
/-- **Frage:** Mein Mann hat mir meinen Fehler damals verziehen. Kann er sich jetzt trotzdem deswegen scheiden lassen?
    **Antwort:** Nein, im Modell, nicht allein deswegen: Wer verziehen hat, hat wegen dieser Verfehlung kein Recht mehr auf eine
    Verschuldensscheidung (§ 56 EheG). Kommt eine neue, nicht belanglose Verfehlung dazu, kann die alte dabei unterstützend
    mitberücksichtigt werden (§ 59 Abs 2 EheG), außer sie wurde schon in einer rechtskräftig abgewiesenen Klage ohne Erfolg
    vorgebracht. Andere Wege bleiben davon unberührt, etwa die Scheidung nach längerer Trennung
    (§ 55 EheG). Ob wirklich verziehen wurde, ist eine Frage des Beweises. -/
theorem frage_verziehen :
    verschuldensrechtBesteht true false = false ∧ unterstuetzendVerwertbar true .ja false false = .ja ∧
    EheG.Scheidung.zerruettung 80 false false false false = .stattgeben := by
  decide

open EheG.UnterhaltUnabhaengig EheG.UnterhaltVergangenheit in
/-- **Frage:** Niemand ist schuld an der Scheidung, und ich betreue unser kleines Kind. Bekomme ich Unterhalt? **Antwort:** Im
    Modell ja, wenn das Kind gemeinsam ist und Sie wegen der Betreuung nicht selbst für sich sorgen können (§ 68a EheG). Das gilt
    auch bei einer Scheidung wegen Trennung (§ 55), wegen einer Krankheit oder seelischen Störung (§§ 50, 52) und im Einvernehmen
    ohne Vereinbarung (§ 69b EheG). Bis das Kind fünf ist, wird die Unzumutbarkeit vermutet. Das Gericht befristet den Unterhalt,
    danach jeweils um höchstens drei Jahre; ist nicht abzusehen, wann Sie selbst sorgen können, kann es davon absehen. Verlangen
    Sie ihn früh: für die Vergangenheit gibt es ihn erst ab Ihrer Mahnung oder Klage (§ 72 EheG). Lassen Sie sich vor der
    Scheidung beraten (Anwältin, Anwalt oder Familienberatungsstelle), bevor Sie auf Unterhalt verzichten. -/
theorem frage_betreuungsunterhalt :
    anwendbar69b ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .p55 .offen = .ja ∧ anwendbar69b ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .p50 .offen = .ja ∧
    anwendbar69b ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .p52 .offen = .ja ∧ anwendbar69b ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .einvernehmen .nein = .ja ∧
    unzumutbar ⟨2024, 3, 1⟩ ⟨2026, 12, 23⟩ .offen = .ja ∧
    betreuungsunterhalt ⟨2026, 1, 1⟩ true .ja (some 130000) (some 50000) = some 80000 ∧
    befristungZwingend true .ja = .offen ∧ forderbar ⟨2026, 1, 31⟩ (some ⟨2026, 2, 1⟩) none .nein = .nein := by
  decide

open EheG.UnterhaltWegfall in
/-- **Frage:** Ich bekomme nach der Scheidung Unterhalt. Endet er, wenn ich wieder heirate oder mit jemandem zusammenziehe?
    **Antwort:** Heiraten Sie oder gehen eine eingetragene Partnerschaft ein, erlischt er (§ 75 EheG) und lebt nicht wieder auf.
    Ziehen Sie ohne Heirat mit jemandem zusammen, ruht er nach der Rechtsprechung; endet die Lebensgemeinschaft, gibt es ihn erst
    wieder, wenn Sie ihn neu verlangen. Melden Sie sich in diesem Fall also schriftlich bei Ihrem früheren Ehemann oder Ihrer
    früheren Ehefrau. Steht in einem Vertrag, dass auch dann gezahlt wird, gilt das. Ob eine Lebensgemeinschaft vorliegt,
    entscheidet im Streit das Gericht. -/
theorem frage_unterhalt_neue_beziehung :
    erloschen (some ⟨2026, 5, 2⟩) ⟨2026, 5, 2⟩ = true ∧ ruht ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ none none = true ∧
    ruht ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ (some ⟨2025, 1, 1⟩) none = true ∧
    ruht ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ (some ⟨2025, 1, 1⟩) (some ⟨2025, 5, 1⟩) = false ∧
    zahlungRuht true ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ none none = false := by
  decide

open EheG.AufteilungAnordnungen EheG.Aufteilung in
/-- **Frage:** Unsere Mietwohnung läuft nur auf den Namen meines Ehemanns oder meiner Ehefrau. Kann ich nach der Scheidung dort
    bleiben? **Antwort:** Möglich: Das Gericht kann anordnen, dass Sie an seiner oder ihrer Stelle in den Mietvertrag eintreten
    (§ 87 Abs 2 EheG), auch ohne Zustimmung des Vermieters. Zusätzlich neben ihm oder ihr aufgenommen werden können Sie nicht.
    Hat die andere Person die Wohnung schon in die Ehe mitgebracht (etwa vorher gemietet), geerbt oder geschenkt bekommen, wird sie
    nur aufgeteilt, wenn das vereinbart ist, Sie darauf angewiesen sind oder ein gemeinsames Kind sie braucht (§ 82 Abs 2 EheG).
    Wer die Wohnung dann bekommt, entscheidet das Gericht nach Billigkeit. Den Antrag auf Aufteilung müssen Sie innerhalb eines
    Jahres ab Rechtskraft der Scheidung stellen (§ 95 EheG). Will die andere Person vorher kündigen, lassen Sie sich rasch von
    einer Anwältin, einem Anwalt oder der Mietervereinigung beraten. -/
theorem frage_mietwohnung :
    zulaessig87 ⟨2026, 1, 1⟩ false false false .eintritt .offen = .ja ∧
    zulaessig87 ⟨2026, 1, 1⟩ false false false .beitritt .offen = .nein ∧
    aufteilbarNach81 ⟨2026, 1, 1⟩ none ⟨2025, 6, 1⟩ { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true } =
      some false ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, einbeziehungVereinbart := true } = true ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, anderer_angewiesen := true } = true ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, kindBedarf := true } = true := by
  decide

open EheG.Geltung EheG.Aufhebung EheG.Eheverbote in
/-- **Frage:** Wir haben vor dem August 2025 geheiratet. Gelten für unsere Ehe jetzt die neuen Regeln? **Antwort:** Bei
    Scheidung, Unterhalt und Aufteilung hat die Novelle 2025 nichts geändert. Anders bei Fragen zur Hochzeit selbst: Wer
    heiraten durfte und welche Verwandten einander nicht heiraten durften, richtet sich bei Ihrer Ehe weiter nach dem alten
    Recht. Eine Ehe zwischen Cousin und Cousine aus der Zeit davor bleibt erlaubt. Auch die Frist für eine Aufhebungsklage und
    die Folgen einer Aufhebung richten sich nach der alten Fassung, ebenso die Aufhebung, weil bei einer minderjährigen Person
    die Zustimmung fehlte. Wer eine Ehe für nichtig erklären lassen darf (§ 28 EheG) und welche Aufhebungsgründe es gibt
    (§ 33 EheG), regelt dagegen die neue Fassung, auch für ältere Ehen. Im Zweifel hilft das Bezirksgericht am Amtstag oder
    eine Familienberatungsstelle. -/
theorem frage_alte_ehe_neue_regeln :
    ehefassung ⟨2025, 7, 31⟩ = .vor2025 ∧ ehefassung ⟨2025, 8, 1⟩ = .ab2025 ∧
    (∀ p, 46 ≤ p → geaendert2025 p = false) ∧
    [1, 6, 10, 22, 35, 40, 42].map altfassungFuerAltehen = [true, true, true, true, true, true, true] ∧
    altfassungFuerAltehen 28 = false ∧ altfassungFuerAltehen 33 = false ∧
    verbotVerwandtschaft (ehefassung ⟨2019, 6, 1⟩) (verwandtschaftNachZeugungen (some (2, 2))) true = false ∧
    grundZulaessig (ehefassung ⟨2019, 6, 1⟩) .ohneZustimmungVertreter = true ∧
    grundZulaessig (ehefassung ⟨2025, 8, 1⟩) .ohneZustimmungVertreter = false := by
  refine ⟨by decide, by decide, ehegNovelle2025OhneScheidungsfolgen, by decide, by decide, by decide, by decide, by decide,
    by decide⟩

end AustrianLawLean.Fragen.Eherecht
