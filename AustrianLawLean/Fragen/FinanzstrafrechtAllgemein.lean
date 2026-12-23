import AustrianLawLean.FinStrG.Anwendungsbereich
import AustrianLawLean.FinStrG.Schuld
import AustrianLawLean.FinStrG.Versuch

/-!
# Fragen: Finanzstrafrecht, allgemeine Regeln

Beispielfragen zu §§ 1 bis 14 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtAllgemein

open FinStrG

/-- **Frage:** Ich habe eine falsche Einkommensteuererklärung abgegeben, um Steuer zu sparen. Der Bescheid ist noch nicht da. Kann ich noch straffrei werden?
    **Antwort:** Ja, wenn Sie die Erklärung richtigstellen, bevor der Bescheid ergeht und bevor das Finanzamt den Fehler erkennt (§ 14 Abs 1 Finanzstrafgesetz). Abwarten genügt nicht: Mit dem Einreichen haben Sie schon alles getan, was die
    Tat braucht. Zu spät ist es, wenn schon wegen dieser Sache gegen Sie ermittelt wird und das Ihnen, einem anderen Beteiligten oder einem Hehler bekannt ist. Lassen Sie sich vorher beraten, etwa von einer Steuerberatung; für die Selbstanzeige nach dem Bescheid gelten strengere
    Regeln. -/
theorem frage_falsche_erklaerung_berichtigen :
    Versuch.zurueckgetreten { Versuch.musterRuecktritt with beendet := true, erfolgAbgewendet := true } = .ja ∧ Versuch.zurueckgetreten { Versuch.musterRuecktritt with beendet := true, aufgegeben := true } = .nein ∧
    Versuch.zurueckgetreten { Versuch.musterRuecktritt with beendet := true, erfolgAbgewendet := true, fehlgeschlagen := .ja } = .nein ∧
    Versuch.zurueckgetreten { Versuch.musterRuecktritt with beendet := true, erfolgAbgewendet := true, verfolgungGesetzt := true, verfolgungBekannt := true } = .nein := by
  decide

/-- **Frage:** Seit meiner Tat ist die Steuer gesenkt worden, die ich hinterzogen habe. Werde ich deshalb milder bestraft?
    **Antwort:** Nein. Milderes Recht hilft nur, wenn sich das Strafrecht geändert hat und es insgesamt günstiger für Sie ist (§ 4 Abs 2 Finanzstrafgesetz). Eine Änderung der Steuergesetze zählt nach der Rechtsprechung des Obersten
    Gerichtshofs nicht. Ist das neue Strafrecht bei der Entscheidung in erster Instanz insgesamt günstiger, gilt das neue, sonst das alte. -/
theorem frage_milderes_recht :
    Geltung.anzuwendendesRecht .andere ⟨2024, 3, 1⟩ .nein = some .altes ∧ Geltung.anzuwendendesRecht .andere ⟨2024, 3, 1⟩ .ja = some .neues := by
  decide +kernel

/-- **Frage:** Ich bin Österreicher und habe in Deutschland deutsche Einkommensteuer hinterzogen. Kann mich Österreich dafür nach dem Finanzstrafgesetz bestrafen?
    **Antwort:** Nein. Das österreichische Finanzstrafgesetz schützt nur bestimmte Abgaben, und eine ausländische Einkommensteuer gehört nicht dazu (§ 2 Finanzstrafgesetz). In Deutschland können Sie natürlich bestraft werden. Haben Sie im
    Ausland eine österreichische Steuer hinterzogen, gilt das Finanzstrafgesetz, weil die Tat eines Staatsangehörigen als im Inland begangen gilt (§ 5 Abs 2). -/
theorem frage_auslaendische_steuer :
    Anwendungsbereich.erfasst ⟨2024, 3, 1⟩ .sonstigeAuslaendische { Anwendungsbereich.beispielAusland with staatsangehoeriger := true } = .nein ∧
    Anwendungsbereich.erfasst ⟨2024, 3, 1⟩ (.bundesrechtlich true) { Anwendungsbereich.beispielAusland with staatsangehoeriger := true } = .ja := by
  decide +kernel

/-- **Frage:** Ich habe einem Freund wissentlich geholfen, seine Steuer zu hinterziehen, selbst aber nichts davon gehabt. Bin ich auch strafbar?
    **Antwort:** Ja. Das Finanzvergehen begeht auch, wer zu seiner Ausführung beiträgt oder einen anderen dazu bestimmt (§ 11 Finanzstrafgesetz). Bestraft wird jeder nach seiner eigenen Schuld (§ 12), ein eigener Vorteil ist dafür nicht nötig.
    Suchen Sie anwaltlichen Rat, bevor Sie gegenüber der Behörde etwas dazu sagen. -/
theorem frage_beihilfe :
    Versuch.ergebnisBeteiligter { schuld := .vorsatz } ⟨.beitrag, .wissentlich⟩ = .hinterziehung ∧
    Versuch.ergebnisBeteiligter { schuld := .vorsatz } ⟨.beitrag, .leichtFahrlaessig⟩ = .tatbestandNichtErfuellt .nurLeichteFahrlaessigkeit := by
  decide

/-- **Frage:** Ich habe das Unrecht meiner falschen Steuererklärung nicht erkannt, hätte es aber leicht erkennen können. Bin ich wegen Hinterziehung strafbar?
    **Antwort:** Nein, nicht wegen Abgabenhinterziehung, denn bei einem solchen Irrtum wird Ihnen kein Vorsatz zugerechnet (§ 9 Finanzstrafgesetz). War der Irrtum unentschuldbar, bleibt aber grobe Fahrlässigkeit, und das reicht für eine
    Strafe wegen grob fahrlässiger Abgabenverkürzung (§ 34). War er entschuldbar, wird Ihnen nichts zugerechnet. -/
theorem frage_irrtum :
    Schuld.zurechnung ⟨2024, 3, 1⟩ .vorsatz .unentschuldbar .nein = .schuld .grobFahrlaessig ∧ Schuld.zurechnung ⟨2024, 3, 1⟩ .vorsatz .entschuldbar .nein = .keine ∧
    Tatbestand.ergebnis { schuld := .grobFahrlaessig } = .grobFahrlaessigeVerkuerzung := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtAllgemein
