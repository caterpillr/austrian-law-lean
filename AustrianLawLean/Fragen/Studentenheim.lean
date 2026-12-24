import AustrianLawLean.StudHG.Vertrag
import AustrianLawLean.StudHG.Verlaengerung
import AustrianLawLean.StudHG.Heimbetrieb
import AustrianLawLean.StudHG.Ausnahmen

/-!
# Fragen: Wohnen im Studentenheim

Beispielfragen an die Module `StudHG/Vertrag.lean`, `StudHG/Verlaengerung.lean`, `StudHG/Heimbetrieb.lean` und `StudHG/Ausnahmen.lean` (Studentenheimgesetz).
Fassungen (StudHG): § 5a `NOR40212076`, § 5b `NOR40212094`, § 6 `NOR40212077`, § 8 `NOR40212079`, § 12 `NOR40212083`,
§ 14 `NOR40212085`; § 19 ABGB `NOR12017709`.
Die Antworten gelten im Modell (siehe Dateikopf der Module, Abschnitt „Lesarten“). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Studentenheim

open AustrianLawLean.Grundlagen

/-! ## Studentenheim: Vertrag, Kündigung und Zutritt -/

open StudHG.Vertrag in
/-- **Frage:** Ich wohne in einem Studentenheim und kündige am 31. Jänner 2027. Endet der Benützungsvertrag dann am 28. Februar 2027, wenn
    nichts Längeres vereinbart ist?
    **Antwort:** Ja, im Modell. Der Heimbewohner kann nach § 12 Abs 3 StudHG „zum Ablauf des nächstfolgenden
    Kalendermonates“ kündigen; das ist der letzte Tag des Folgemonats. Wer schon am 1. Jänner gekündigt hätte, hätte dasselbe Ende (der
    Tag im Monat ändert nichts), aber 58 statt 28 Tage Wartezeit. Annahme: Kündigung und Zugang fallen auf denselben Tag; eine
    Verschiebung auf einen Werktag ist nicht modelliert. -/
theorem frage_kuendigung_jaenner :
    kuendigungsende ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧ kuendigungsende ⟨2027, 1, 1⟩ = ⟨2027, 2, 28⟩ := by
  decide

open StudHG.Vertrag in
/-- **Frage:** Mein Vertrag hat eine längere Kündigungsfrist (Ende 31. Juli 2027). Kann ich am 30. November 2026 zum Ende des
    Wintersemesters kündigen?
    **Antwort:** Ja, im Modell (am 1. Dezember wäre es nicht mehr so). § 12 Abs 3 Satz 2 StudHG: Eine Kündigung zum Semesterende ist
    „jedenfalls wirksam, wenn diese für das Wintersemester bis zum 30. November“ erfolgt. Das Datum des Semesterendes legt das
    Heimstatut fest; Annahme hier: 31. Jänner 2027. Am 1. Dezember bleibt es beim vereinbarten Ende, außer es liegt ein wichtiger Grund
    vor. -/
theorem frage_semesterkuendigung :
    wirksamesEnde ⟨2026, 11, 30⟩ ⟨2027, 7, 31⟩ ⟨2027, 1, 31⟩ (semesterfristGewahrt .winter 2026 ⟨2026, 11, 30⟩) none
        = ⟨2027, 1, 31⟩ ∧
    wirksamesEnde ⟨2026, 12, 1⟩ ⟨2027, 7, 31⟩ ⟨2027, 1, 31⟩ (semesterfristGewahrt .winter 2026 ⟨2026, 12, 1⟩) none
        = ⟨2027, 7, 31⟩ := by
  decide

open StudHG.Heimbetrieb in
/-- **Frage:** Das Heim will am Dienstag in mein Zimmer, um die Heizung zu reparieren, und hat es mir erst 24 Stunden vorher
    schriftlich angekündigt. Muss ich öffnen?
    **Antwort:** Nein, im Modell nicht. § 6 Abs 1 Z 2 StudHG verlangt für Reinigungs- oder Reparaturarbeiten eine schriftliche
    Ankündigung mindestens 48 Stunden im Voraus; mit 48 Stunden wäre der Zutritt zu gewähren. Bei unmittelbar drohender Gefahr (zum
    Beispiel Wasserrohrbruch) braucht es keine Ankündigung. Annahme: Die Rechtsfolge einer zu kurzen Ankündigung („nicht zu
    gewähren“) ist eine Lesart. -/
theorem frage_zutritt :
    zutritt .reinigungReparatur true 24 = .nichtZuGewaehren ∧ zutritt .reinigungReparatur true 48 = .zuGewaehren ∧
    zutritt .gefahr false 0 = .zuGewaehren := by
  decide

open StudHG.Heimbetrieb in
/-- **Frage:** Das Studentenheim verlangt bei einem Benützungsentgelt von 350 € im Monat eine Kaution von 800 €. Ist das zulässig?
    **Antwort:** Nein, im Modell nicht. Nach § 14 Abs 1 StudHG darf die Kaution „die Höhe des zweifachen Benützungsentgelts nicht
    überschreiten“; das sind 700 €. Annahme: Das Benützungsentgelt ist das Entgelt je Zahlungszeitraum (hier monatlich), das Gesetz
    sagt das nicht ausdrücklich (Lesart). -/
theorem frage_kaution :
    kautionZulaessig 35000 80000 = false ∧ kautionZulaessig 35000 70000 = true := by
  decide

open StudHG.Verlaengerung in
/-- **Frage:** Mein Studium hat eine studienrechtlich vorgesehene Studiendauer von vier Semestern, ich habe sieben Semester gebraucht. Habe ich in einem Heim ohne
    Bundesförderung und ohne besondere Kriterien im Heimstatut noch Anspruch auf Verlängerung?
    **Antwort:** Nein, im Modell nicht. Nach § 5a Abs 7 StudHG besteht „nach Überschreitung der eineinhalbfachen studienrechtlich
    vorgesehenen Studiendauer“ (hier sechs Semester) kein Anspruch auf Verlängerung; mit sechs Semestern bestünde er noch. Das Heim
    kann aber trotzdem verlängern. Annahme: Maßgeblich sind die Semester zu Beginn des Verlängerungszeitraums (Lesart). -/
theorem frage_verlaengerung :
    anspruch ⟨4, 7, false, false, 0, false⟩ .offen .offen .offen = .nein ∧
    anspruch ⟨4, 6, false, false, 0, false⟩ .offen .offen .offen = .ja := by
  decide

open StudHG.Ausnahmen in
/-- **Frage:** Im Studentenheim wurde ein Bewohner bei einer strafbaren Handlung gegen einen Mitbewohner erwischt. Darf der Betreiber den
    Vertrag sofort auflösen, wenn die Heimvertretung vorher nicht angehört wurde, obwohl es eine gibt?
    **Antwort:** Nein, im Modell nicht, außer die Heimvertretung kann in dieser Zeit nicht zusammentreten und es liegt Gefahr in
    Verzug vor. Dasselbe gilt für eine Kündigung, die eine Anhörung braucht. Auflösen ist nicht räumen: Wer sich
    „der eigenmächtigen Hülfe bedienet“, ist dafür verantwortlich (§ 19 ABGB, `NOR12017709`). Nach § 12 Abs 5 StudHG kann der Betreiber „nach Anhörung der Heimvertretung“ auflösen; § 12 Abs 6 StudHG erlaubt die
    Auflösung ohne Anhörung nur „in Zeiten, in denen die Heimvertretung nicht zusammentreten kann“, „bei Gefahr in Verzug“. Annahmen:
    Der Grund (die Tat) steht fest; ob Gefahr in Verzug vorliegt, ist hier als Tatsache angenommen. Die schriftliche Verständigung
    nach Abs 6 Satz 2 ist nicht modelliert (eine Pflicht ohne eigene Rechtsfolge). Ist keine Heimvertretung eingerichtet, kann die
    Anhörung nach § 8 Abs 2 StudHG entfallen (etwa ab zwei Monaten nach Beginn des Studentenheimjahres). -/
theorem frage_sofortaufloesung :
    aufloesungZulaessig ⟨.ja, .nein, false, .ja, .nein⟩ = .nein ∧
    aufloesungZulaessig ⟨.ja, .nein, true, .ja, .nein⟩ = .ja ∧
    aufloesungZulaessig ⟨.ja, .nein, false, .nein, .ja⟩ = .ja := by
  decide

open StudHG.Ausnahmen in
/-- **Frage:** Das Studentenheim hat im Moment freie Plätze. Kann es einer Person, die nicht studiert, einen kurzfristigen Gastvertrag
    anbieten, und ist das bei vollem Heim auch möglich?
    **Antwort:** Ja bei freien Plätzen, bei vollem Heim nein. Nach § 5b Abs 1 Satz 1 StudHG „können kurzfristige
    Gastverträge“ mit Personen abgeschlossen werden, „die keine Studierenden gemäß § 4 Abs. 1 sind“, und das „Wenn ein
    Studentenheim nicht ausgelastet ist“. Dass es bei vollem Heim nicht geht, folgern wir aus diesem Satz; das Wort ‚nur‘ steht
    dort nicht. Der Vertrag läuft längstens bis zum Ende des Studentenheimjahres. Davon unabhängig darf das Heim in der
    lehrveranstaltungsfreien Zeit als Beherbergungsbetrieb geführt werden (§ 10 Abs 1 StudHG). -/
theorem frage_gastvertrag :
    gastvertragZulaessig false false = true ∧ gastvertragZulaessig true false = false := by
  decide

open StudHG.Ausnahmen in
/-- **Frage:** Ich bin Studienanfänger und möchte einen Vertrag über 24 Monate. Muss ich das ausdrücklich verlangen?
    **Antwort:** Ja, im Modell (für Studienanfänger). Nach § 5a Abs 2 Satz 1 StudHG ist der Vertrag mit Studienanfängern „auf 24 Monate abzuschließen, wenn
    dies vom Studierenden ausdrücklich verlangt wird“. Ohne Verlangen gilt Abs 1 (12 Monate). Für andere Studierende nennt der Text
    keine 24-Monats-Form; das Modell gibt dafür „nein“ (Lesart: Abs 2 ist die einzige Abweichung von Abs 1). Wird der Vertrag erst während des
    Studentenheimjahres geschlossen, kann er nach § 5a Abs 3 kürzer als 24 Monate laufen.
    Die Information nach Satz 2 ist nicht modelliert. -/
theorem frage_zweijahresvertrag :
    zweijahresvertragZulaessig true true = .ja ∧ zweijahresvertragZulaessig true false = .nein ∧
    zweijahresvertragZulaessig false true = .nein := by
  decide

end AustrianLawLean.Fragen.Studentenheim
