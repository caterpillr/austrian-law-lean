import AustrianLawLean.DSG.Grundrecht
import AustrianLawLean.DSGVO.Betroffenenrechte
import AustrianLawLean.MeldeG.Meldepflicht
import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.StbG.Verlust

/-!
# Fragen: Datenschutz, Meldung und Staatsbürgerschaft

Beispielfragen an die Module von AP 19. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Datenschutz

/-! ## Meine Daten bei einer Firma -/

open DSGVO.Betroffenenrechte in
/-- **Frage:** Ich habe meinen Auskunftsantrag nach Art 15 DSGVO am 11. Jänner 2027 eingebracht. Die Firma antwortet erst
    am 11. März, obwohl der Antrag einfach war und sie nichts von einer Verlängerung geschrieben hat. Ist sie zu spät?
    **Antwort:** Ja, die Regelfrist ist ein Monat (hier bis zum 11. Februar); nur wenn Komplexität oder Anzahl der Anträge es
    erfordern, kann sie auf höchstens drei Monate verlängern, und sie muss das im ersten Monat mit
    Gründen mitteilen (Art 12 Abs 3 DSGVO). Teilt sie es nicht mit, obwohl die Verlängerung
    erforderlich wäre, sagt das Modell nicht, ob die Verlängerung trotzdem wirkt. -/
theorem frage_auskunft_frist :
    innerhalbFrist { verlaengerungErforderlich := false, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = some false ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := true } ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = some true ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := true } ⟨2027, 1, 11⟩ ⟨2027, 5, 11⟩ = some false ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = none := by
  decide +kernel

open DSGVO.Betroffenenrechte in
/-- **Frage:** Muss eine Firma meine Daten löschen, wenn ich das einfach verlange?
    **Antwort:** Nein, nicht allein auf Verlangen: Nach Art 17 DSGVO braucht es einen Grund, etwa den
    Widerruf meiner Einwilligung ohne andere Rechtsgrundlage, und es darf keine Ausnahme greifen,
    zum Beispiel ein Rechtsstreit oder eine gesetzliche Aufbewahrungspflicht. -/
theorem frage_loeschung :
    loeschpflicht keinGrund keineAusnahme = false ∧
    loeschpflicht { keinGrund with einwilligungWiderrufenOhneAndereGrundlage := true }
      keineAusnahme = true ∧
    loeschpflicht { keinGrund with einwilligungWiderrufenOhneAndereGrundlage := true }
      { keineAusnahme with rechtlichePflichtOderOeffentlicheAufgabe := true } = false := by
  decide

open DSG.Grundrecht in
/-- **Frage:** Ich habe vor 14 Monaten erfahren, dass ein Unternehmen meine Daten unzulässig
    verwendet hat. Kann ich noch bei der Datenschutzbehörde Beschwerde einbringen?
    **Antwort:** Nein, nach § 24 Abs 4 DSG erlischt der Anspruch auf Behandlung, wenn man nicht binnen
    eines Jahres ab Kenntnis vom beschwerenden Ereignis (und längstens drei Jahren ab dem Ereignis)
    beschwert; nach zwölf Monaten ginge es noch. -/
theorem frage_beschwerde_frist :
    beschwerdeRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ ⟨2027, 5, 10⟩ = some .nein ∧
    beschwerdeRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja := by
  decide +kernel

/-! ## Umzug und Meldung -/

open MeldeG.Meldepflicht in
/-- **Frage:** Ich bin am 1. des Monats in meine neue Wohnung eingezogen und melde mich am 5. an. Bin ich
    noch in der Frist?
    **Antwort:** Nein, nach § 3 Abs 1 MeldeG ist die Anmeldung innerhalb von drei Tagen nach der
    Unterkunftnahme fällig (hier bis zum 4.); am 4. wäre sie noch rechtzeitig gewesen, die
    Verspätung ist eine Verwaltungsübertretung mit Geldstrafe bis 726 Euro. -/
theorem frage_ummelden :
    anmeldung 1 5 = .verspaetet ∧ anmeldung 1 4 = .rechtzeitig ∧ hoechststrafeCent false = 72600 := by
  decide

/-! ## Staatsbürgerschaft -/

open StbG.Verleihung in
/-- **Frage:** Ich lebe seit genau zehn Jahren rechtmäßig in Österreich, davon sechs Jahre mit
    Niederlassung, und war nie länger im Ausland. Genügt die Aufenthaltsdauer für die Einbürgerung,
    und wären es bei fünf Jahren Ehe mit einem Staatsbürger im gemeinsamen Haushalt nur sechs Jahre?
    **Antwort:** Ja, zehn Jahre mit mindestens fünf Jahren Niederlassung (hier sechs) genügen für die
    Aufenthaltsdauer nach § 10 Abs 1 Z 1 StbG (die übrigen Voraussetzungen wie Lebensunterhalt, Deutsch und die Prüfung
    sind damit nicht geprüft); mit der Ehe nach § 11a Abs 1 StbG reichen im Modell sechs Jahre. -/
theorem frage_einbuergerung :
    aufenthaltErfuellt .regulaer
      { rechtmaessigMonate := 120, niedergelassenMonate := 72, auslandMonate := 0 } = true ∧
    kuerzesteFrist { grundPerson with
      ehegatteStaatsbuerger := true, eheJahre := 5, gemeinsamerHaushalt := true }
      keineNachweise = 72 := by
  decide

open StbG.Verlust in
/-- **Frage:** Ich bin österreichischer Staatsbürger und beantrage die Staatsbürgerschaft eines anderen
    Landes, ohne dass mir vorher die Beibehaltung bewilligt wurde. Verliere ich die österreichische?
    **Antwort:** Ja, nach § 27 Abs 1 StbG verliert die Staatsbürgerschaft, wer auf Grund seines
    Antrags eine fremde Staatsangehörigkeit erwirbt, sofern ihm nicht vorher die Beibehaltung bewilligt
    wurde; mit Bewilligung bleibt sie. -/
theorem frage_verlust :
    verliert erwachsenerAntrag = true ∧
    verliert { erwachsenerAntrag with beibehaltungBewilligt := true } = false := by
  decide

end AustrianLawLean.Fragen.Datenschutz
