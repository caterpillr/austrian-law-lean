import AustrianLawLean.LAG.Arbeitszeit
import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.LAG.Kuendigung
import AustrianLawLean.LAG.Abfertigung
import AustrianLawLean.LAG.Dienstwohnung
import AustrianLawLean.LAG.Ruhezeit

/-!
# Fragen: Landarbeitsgesetz (Land- und Forstwirtschaft)

Beispielfragen an die Module von AP 163 (`LAG/`). Die Antworten gelten im Modell (siehe Dateikopf der Module); das LAG 2021 ist ein unmittelbar anwendbares Bundesgesetz. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitsG

open AustrianLawLean.Grundlagen

/-! ## Arbeitszeit -/

/-- **Frage:** Ich arbeite auf einem Gutsbetrieb in der Landwirtschaft. Darf mich der Betrieb ohne besondere Vereinbarung an einem Tag zehn Stunden normal arbeiten lassen, wenn ich in der Woche
    insgesamt 40 Stunden arbeite?
    **Antwort:** Nein. Nach dem LAG beträgt die tägliche Normalarbeitszeit grundsätzlich höchstens neun Stunden (§ 153 Abs 3); zehn Stunden gehen nur auf einer besonderen Grundlage, etwa einem Kollektivvertrag oder
    einer Einarbeitung (so das Modell). Neun Stunden bei 40 Wochenstunden sind zulässig. -/
theorem frage_zehn_stunden_ohne_grundlage :
    LAG.Arbeitszeit.normalarbeitszeitZulaessig .regel 10 40 = false ∧
    LAG.Arbeitszeit.normalarbeitszeitZulaessig .regel 9 40 = true ∧
    LAG.Arbeitszeit.normalarbeitszeitZulaessig .kollektivvertragZehn 10 40 = true := by
  decide

/-! ## Urlaub -/

/-- **Frage:** Ich arbeite seit genau 25 Jahren im selben Landwirtschaftsbetrieb. Habe ich 36 Werktage Urlaub?
    **Antwort:** Ja. Das Urlaubsausmaß beträgt 30 Werktage und erhöht sich nach Vollendung des 25. Jahres auf 36 (§ 98 Abs 1 LAG). Das ist nach 300 Monaten Dienstzeit der Fall; nach 24 Jahren und
    11 Monaten (299 Monate) sind es noch 30. Auch Vordienstzeiten bei anderen können die Schwelle früher erreichen (§ 99 Abs 2 und 3, Lesart des Modells). -/
theorem frage_urlaub_nach_25_jahren :
    LAG.Urlaub.ausmass 300 = 36 ∧ LAG.Urlaub.ausmass 299 = 30 := by
  decide

/-- **Frage:** Mein Urlaubsjahr in einem Landwirtschaftsbetrieb endete am 31. Dezember 2026, danach war ich zwölf Monate in Karenz. Kann
    mein restlicher Urlaub wegen der Karenz früher verjähren als ohne sie?
    **Antwort:** Nein. Die Frist von zwei Jahren ab dem Ende des Urlaubsjahres „verlängert sich bei Inanspruchnahme einer Karenz gemäß den §§ 35
    bis 39 um den Zeitraum der Karenz“ (§ 100 Abs 7 LAG). Im Modell gilt für jedes gültige Ende des Urlaubsjahres ab 2000 und jeden gültigen Stichtag: Ist die
    Frist mit Karenz abgelaufen, dann auch ohne. Hier: Ohne Karenz endet die Frist am Sonntag, 31. Dezember 2028; wegen Neujahr
    genügt die Klage am 2. Jänner 2029, am 3. Jänner ist der Anspruch verjährt. Mit zwölf Monaten Karenz ist er am 31. Dezember 2029 noch nicht verjährt, erst am 1. Jänner 2030.
    Das gilt, wenn der Betrieb zum Verbrauch aufgefordert und auf die Verjährung hingewiesen hat; hat er das nie getan, ist nach dem Ende der Frist offen, ob der Urlaub verjährt ist, weil die
    Gerichte das für die Landarbeit noch nicht entschieden haben. Nicht entschieden ist auch, ob beim Urlaub ein freier letzter Tag die Frist verlängert: Wer sichergehen will, klagt vorher. -/
theorem frage_urlaub_verjaehrung_karenz (stichtag : Datum) (hs : stichtag.gueltig = true)
    (h : LAG.Urlaub.rechnerischAbgelaufen ⟨2026, 12, 31⟩ stichtag 12 = true) :
    LAG.Urlaub.rechnerischAbgelaufen ⟨2026, 12, 31⟩ stichtag 0 = true ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ none false true = .nein ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none false true = .ja ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none false false = .offen ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ (some ⟨12, false, 365, none⟩) false true = .nein ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ (some ⟨12, false, 365, none⟩) false true = .ja :=
  ⟨LAG.Urlaub.karenz_nie_frueher _ _ 0 12 (by decide) (by decide) (by decide) hs h, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel⟩

/-! ## Kündigung -/

/-- **Frage:** Ich arbeite seit zwölf Jahren in einem Forstbetrieb und bekomme am 20. November 2026 die Kündigung des Betriebs. Endet mein Arbeitsverhältnis erst am 31. März 2027?
    **Antwort:** Ja. Nach zwölf vollendeten Arbeitsjahren beträgt die Frist drei Monate (§ 107 Abs 2 LAG); sie endet am 20. Februar 2027, und die Arbeitgeberin kann nur zum Ende eines Kalendervierteljahres kündigen,
    also zum 31. März 2027 (Lesart der Fristberechnung). Ein Kollektivvertrag kann nach den Regeln des § 107 abweichen (nicht modelliert). Nur bei weniger als zwei vollendeten Arbeitsjahren genügen sechs Wochen: Dann wäre bei Zugang bis 19. November 2026 der 31. Dezember 2026 der Termin gewesen. -/
theorem frage_kuendigung_zwoelf_jahre :
    LAG.Kuendigung.agFrist 12 = .monate 3 ∧
    LAG.Kuendigung.fruehesterTermin ⟨2026, 11, 20⟩ (.monate 3) .kalendervierteljahr = ⟨2027, 3, 31⟩ ∧
    LAG.Kuendigung.fruehesterTermin ⟨2026, 11, 19⟩ (.wochen 6) .kalendervierteljahr = ⟨2026, 12, 31⟩ := by
  decide +kernel

/-! ## Ruhezeiten -/

/-- **Frage:** Wegen eines Unwetters musste ich in der Erntezeit bis tief in die Nacht arbeiten und hatte nur sieben Stunden ununterbrochene Nachtruhe. Muss der Betrieb mir das ausgleichen?
    **Antwort:** Ja, wenn die Verkürzung aus den in § 159 Abs 3 letzter Satz genannten Gründen erfolgte (hier als gegeben angenommen): Die Nachtruhe von mindestens elf Stunden (§ 161 Abs 1) kann dann ausnahmsweise verkürzt werden, und die
    Verkürzung ist durch eine entsprechend längere Ruhezeit in den nächsten Tagen auszugleichen (Abs 3); das Modell liest „entsprechend“ als vier Stunden (7 + 4 = 11), eine Lesart ohne Rechtsprechung. Ohne einen solchen Grund wäre die Nachtruhe verletzt. -/
theorem frage_nachtruhe_unwetter :
    LAG.Ruhezeit.nachtruhe 7 true = .verkuerztMitAusgleich 4 ∧ LAG.Ruhezeit.nachtruhe 7 false = .verletzt := by
  decide

/-- **Frage:** Ich arbeite neun Stunden am Tag und habe zwei Pausen zu je 15 Minuten. Reicht das für die vorgeschriebene Ruhepause?
    **Antwort:** Nein, wenn kein Grund nach Satz 2 vorliegt und keine andere Teilung zugelassen ist. Ab mehr als sechs Stunden Tagesarbeitszeit ist eine Ruhepause von mindestens einer halben Stunde vorgeschrieben (§ 162 Satz 1 LAG).
    Das Modell rechnet kürzere Pausen nicht zusammen (**Lesart**: Satz 1 nennt „eine Ruhepause von mindestens einer halben Stunde“, und Satz 2 lässt zwei Viertelstunden nur unter den dort genannten Bedingungen zu; Rechtsprechung dazu im RIS nicht gefunden).
    Zwei Pausen von je einer Viertelstunde lässt Satz 2 anstelle der halbstündigen Pause zu, wenn es im Interesse der Arbeitnehmerinnen und Arbeitnehmer des Betriebes gelegen oder aus betrieblichen Gründen notwendig ist (im zweiten Teil des Satzes unten als gegeben angenommen); dann genügen sie.
    Eine andere Teilung durch Kollektivvertrag oder Betriebsvereinbarung (Satz 3) ist nicht modelliert. -/
theorem frage_ruhepause_zwei_mal_15 :
    LAG.Ruhezeit.ruhepauseGenuegt 540 false [15, 15] = false ∧ LAG.Ruhezeit.ruhepauseGenuegt 540 true [15, 15] = true := by
  decide

/-- **Frage:** Ich arbeite neun Stunden am Tag und habe eine Pause von 20 und eine von 10 Minuten. Das sind zusammen 30 Minuten: Reicht das?
    **Antwort:** Nein, nach der Lesart des Modells (**Lesart**, Issue #927): § 162 Satz 1 LAG verlangt „eine Ruhepause von mindestens einer halben Stunde“, Satz 2 lässt (Lesart) nur zwei Pausen von je einer Viertelstunde zu, und
    eine andere Teilung kann nach Satz 3 durch Kollektivvertrag oder Betriebsvereinbarung zugelassen werden (nicht modelliert; dass sonst keine andere Teilung gilt, ist Lesart). Eine Entscheidung zu § 162 LAG 2021 wurde im RIS nicht gefunden; auch zu § 11 AZG fand sich keine zur Zusammenrechnung (RS0102995 verlangt nur, dass die Pausen im Voraus umfangmäßig feststehen, und trägt diese Antwort nicht). Mit einer abweichenden Regelung nach Satz 3 kann es anders sein.
    Zum Vergleich die andere Lesart (`LAG.Ruhezeit.ruhepauseGenuegtSumme`: Pausen werden zusammengezählt, die Summe von 30 Minuten genügt): Nach ihr genügte 20 + 10, nach dem Modell nicht; das Beispiel zeigt nur den Unterschied und entscheidet ihn nicht. -/
theorem frage_ruhepause_zwanzig_zehn :
    LAG.Ruhezeit.ruhepauseGenuegt 540 false [20, 10] = false ∧ LAG.Ruhezeit.ruhepauseGenuegt 540 true [20, 10] = false ∧
    LAG.Ruhezeit.ruhepauseGenuegtSumme 540 false [20, 10] = true := by
  decide

/-- **Frage:** Im Schichtbetrieb auf einem Gutsbetrieb habe ich in vier Wochen zweimal nur 24 Stunden Wochenruhe, dafür zweimal 48 Stunden. Ist das zulässig?
    **Antwort:** Ja. Die wöchentliche Ruhezeit darf in den Fällen des § 163 Abs 4 bis auf 24 Stunden gekürzt werden, wenn (Fall des Abs 4 als gegeben angenommen) in einem Durchrechnungszeitraum von vier Wochen im Durchschnitt 36 Stunden gesichert sind (Abs 5): 24 + 24 + 48 + 48 = 144 Stunden, Durchschnitt genau 36.
    Nur eine Stunde weniger (24, 24, 48, 47) genügt nicht. -/
theorem frage_schicht_wochenruhe :
    LAG.Ruhezeit.schichtRuheOk [24, 24, 48, 48] = true ∧ LAG.Ruhezeit.schichtRuheOk [24, 24, 48, 47] = false := by
  decide

/-! ## Dienstwohnung -/

/-- **Frage:** Ich wohne mit meiner Familie in einer Dienstwohnung des Betriebs, mein Arbeitsverhältnis endet am 31. März 2027. Muss ich die Wohnung schon nach einem Monat räumen?
    **Antwort:** Nein. Wer einen eigenen Haushalt führt, hat drei Monate nach Beendigung Zeit (§ 21 Abs 2 LAG), hier bis zum 30. Juni 2027; nur wer keinen eigenen Haushalt führt, muss binnen einem Monat räumen
    (bis zum 30. April 2027). Droht Obdachlosigkeit, hat das Exekutionsgericht einen Aufschub der zwangsweisen Räumung von höchstens drei Monaten zu bewilligen (Abs 3); das ist nicht modelliert. -/
theorem frage_dienstwohnung_raeumung :
    LAG.Dienstwohnung.raeumungsfrist false true false = .binnenMonaten 3 ∧
    LAG.Dienstwohnung.raeumungEnde ⟨2027, 3, 31⟩ (.binnenMonaten 3) = some ⟨2027, 6, 30⟩ ∧
    LAG.Dienstwohnung.raeumungEnde ⟨2027, 3, 31⟩ (.binnenMonaten 1) = some ⟨2027, 4, 30⟩ := by
  decide +kernel

/-! ## Abfertigung -/

/-- **Frage:** Mein Arbeitsverhältnis in der Landwirtschaft (NÖ) hat im März 2014 begonnen. Habe ich nach 13 Jahren bei Kündigung durch den Betrieb Anspruch auf Abfertigung nach § 111 LAG (52 Prozent des Jahresentgelts)?
    **Antwort:** Nein. § 111 LAG (Abfertigung alt) gilt nur für Arbeitsverhältnisse, auf die bis zum Ablauf des 31. Dezember 2019 die Ausführungsbestimmung zu § 31 LAG 1984 anwendbar war, solange kein Übertritt nach § 96 erfolgt ist; das waren
    nach § 285 Abs 17 Z 2 LAG 1984 nur Arbeitsverhältnisse mit Beginn vor dem Stichtag des Landesausführungsgesetzes (NÖ: 1. Jänner 2003, Art. VIII Abs 2 der Übergangsbestimmungen zur 19. NÖ Landarbeitsordnungs-Novelle). Wer 2014 oder 2021 beginnt,
    hat die Abfertigung neu (betriebliche Mitarbeitervorsorge, §§ 93 ff LAG, § 86 Abs 1) und kann nach der Beendigung über sie verfügen (§ 95). Für ein Arbeitsverhältnis seit 2002 wären es nach 25 vollen Arbeitsjahren 100 Prozent
    (Ausnahmen in Abs 2; die Stichtage der anderen Länder sind im Modell Parameter). -/
theorem frage_abfertigung_beginn_2021 :
    LAG.Abfertigung.system ⟨2021, 1, 1⟩ ⟨2003, 1, 1⟩ false false = .mitarbeitervorsorge ∧
    LAG.Abfertigung.system ⟨2014, 3, 1⟩ ⟨2003, 1, 1⟩ false false = .mitarbeitervorsorge ∧
    LAG.Abfertigung.system ⟨2002, 3, 1⟩ ⟨2003, 1, 1⟩ false false = .abfertigungAlt ∧
    LAG.Abfertigung.prozent 25 = 100 := by
  decide

end AustrianLawLean.Fragen.LandarbeitsG
