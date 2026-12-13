import AustrianLawLean.HbG.Geltung
import AustrianLawLean.HbG.Entgelt
import AustrianLawLean.HbG.Beendigung

/-!
# Fragen: Hausbesorger (Hausbesorgergesetz)

Beispielfragen an die Module `HbG.Geltung`, `HbG.Entgelt` und `HbG.Beendigung`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hausbesorger

/-! ## Hausbesorger: Geltung, Krankenstand, Urlaub, Kündigung und Räumung -/

open HbG.Geltung in
/-- **Frage:** Ich reinige als Hausbesorger ein Wohnhaus, warte es und beaufsichtige es im Auftrag des Eigentümers gegen Entgelt, mein
    privatrechtlicher Dienstvertrag wurde am 30. Juni 2000 geschlossen. Gilt für mich noch das Hausbesorgergesetz, und gilt es auch
    für den Vertrag, den mein Nachbar am 1. Juli 2000 geschlossen hat? **Antwort:** Ja für mich, Nein für den Nachbarn: Nach § 31
    Abs 5 HbG ist das Gesetz auf Dienstverhältnisse, die nach dem 30. Juni 2000 abgeschlossen werden, nicht mehr anzuwenden. -/
theorem frage_stichtag :
    pruefen { abgeschlossenAm := ⟨2000, 6, 30⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .gilt ∧
    pruefen { abgeschlossenAm := ⟨2000, 7, 1⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .nachStichtagGeschlossen := by
  decide

open HbG.Entgelt in
/-- **Frage:** Ich bin Hausbesorger und seit sechs Jahren im Dienst. Wie lange behalte ich bei Krankheit das volle Entgelt, und wie
    lange bei einem Arbeitsunfall? Und wie ist es nach vier Jahren? **Antwort:** Ja, nach fünf Jahren sind es acht Wochen bei
    Krankheit (§ 14 Abs 1) und acht Wochen bei Arbeitsunfall (§ 14 Abs 4); nach vier Jahren nur sechs Wochen bei Krankheit, bei
    Arbeitsunfall aber schon acht. -/
theorem frage_krankenstand :
    volleWochenKrankheit 6 = 8 ∧ volleWochenUnfall 6 = 8 ∧ volleWochenKrankheit 4 = 6 ∧ volleWochenUnfall 4 = 8 := by
  decide

open HbG.Entgelt in
/-- **Frage:** Ich bin seit 24 Jahren Hausbesorger. Wie viele Tage Urlaub habe ich im Jahr, und wie viele nach 25 vollendeten Dienstjahren?
    **Antwort:** Ja, 35 Kalendertage (fünf Wochen), nach 25 vollendeten Dienstjahren 42 Kalendertage (sechs Wochen), § 15 Abs 1 HbG mit § 2
    UrlG. -/
theorem frage_urlaub : urlaubKalendertage 288 = 35 ∧ urlaubKalendertage 300 = 42 := by decide

open HbG.Beendigung in
/-- **Frage:** Mein Hauseigentümer will mir kündigen, ich bin seit zwölf Jahren Hausbesorger. Wie lang ist seine Kündigungsfrist,
    und wie lang meine, wenn ich kündigen will? **Antwort:** Ja, die Frist des Hauseigentümers beträgt nach zehnjähriger Dauer des
    Dienstverhältnisses drei Monate (vorher sechs Wochen), meine einen Monat (§ 18 Abs 4 HbG). -/
theorem frage_kuendigungsfrist :
    gesetzlicheFrist .hauseigentuemer 12 = .monate 3 ∧ gesetzlicheFrist .hausbesorger 12 = .monate 1 := by decide

open HbG.Beendigung in
/-- **Frage:** Ich habe eine Dienstwohnung. Der Hauseigentümer kündigt, nennt keinen Grund und bietet mir gleichzeitig eine andere
    Wohnung an; ob sie entspricht, ist noch nicht entschieden. Darf er kündigen? **Antwort:** Offen: Ohne erheblichen Grund hängt es
    nach § 18 Abs 6 und 7 HbG davon ab, ob die Ersatzwohnung entspricht; steht ein erheblicher Grund fest (etwa Untreue), ist die
    Kündigung zulässig, auch wenn die Ersatzwohnung offen ist. Ob meine Wohnbedürfnisse anderweitig gedeckt sind, ändert nichts. -/
theorem frage_ersatzwohnung :
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := true, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [.untreue] } =
      .zulaessigMitGrund .untreue := by
  decide

open HbG.Beendigung in
/-- **Frage:** Mein Vater, Hausbesorger seit sieben Jahren, ist gestorben. Wie lange dürfen wir in der Dienstwohnung bleiben, und wie
    lange, wenn wir die Hausbesorgerdienste weiter verrichten? **Antwort:** Ja, zwei Monate nach fünf, aber weniger als zehn
    Dienstjahren; bei Weiterarbeit fünf Monate (§ 24 Abs 2 und 3 HbG), gerechnet ab dem Todestag. -/
theorem frage_tod :
    raeumungsfristTodMonate 7 false = 2 ∧ raeumungsfristTodMonate 7 true = 5 := by decide

end AustrianLawLean.Fragen.Hausbesorger
