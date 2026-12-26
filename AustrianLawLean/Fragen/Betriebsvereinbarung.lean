import AustrianLawLean.ArbVG.Betriebsvereinbarung
import AustrianLawLean.ArbVG.Betriebsvereinbarung97

/-!
# Fragen: Betriebsvereinbarung

Beispielfragen an das Modul `ArbVG.Betriebsvereinbarung` (§§ 29 bis 32, 96, 97 ArbVG). Die Antworten gelten im Modell (siehe Dateikopf des Moduls); ob eine Angelegenheit der
Betriebsvereinbarung vorbehalten ist und ob eine Regelung günstiger ist, sind Parameter des Sachverhalts. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Betriebsvereinbarung

open AustrianLawLean.ArbVG.Betriebsvereinbarung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Die Betriebsvereinbarung gibt mir mehr als mein Arbeitsvertrag. Was gilt? Und was, wenn mein Arbeitsvertrag mehr gibt?
    **Antwort:** Die Betriebsvereinbarung ist unmittelbar rechtsverbindlich und kann durch Einzelvereinbarung weder aufgehoben noch beschränkt werden; eine Einzelvereinbarung ist nur gültig, soweit sie für mich
    günstiger ist oder eine Angelegenheit betrifft, die die Betriebsvereinbarung nicht regelt (§ 31 Abs 1 und 3 ArbVG, OGH RS0051094). Gibt mir die Betriebsvereinbarung mehr, ist die ungünstigere
    Einzelvereinbarung insoweit ungültig; gibt mir mein Vertrag mehr, ist er nach § 31 Abs 3 nicht ausgeschlossen (ob er aus anderen Gründen unwirksam ist, sagt das Modell nicht). Ob etwas „günstiger“ ist,
    ist ein Günstigkeitsvergleich, den das Modell als Parameter nimmt. -/
theorem frage_bv_gegen_arbeitsvertrag :
    einzelvereinbarungGilt nein ja = nein ∧ einzelvereinbarungGilt ja ja = ja ∧ einzelvereinbarungGilt nein nein = ja := by
  decide

open AustrianLawLean.ArbVG.Betriebsvereinbarung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Wir haben eine Betriebsvereinbarung schriftlich unterschrieben, aber nirgends aufgelegt oder ausgehängt. Gilt sie schon?
    **Antwort:** Nach der Rechtsprechung ist die Kundmachung Voraussetzung für die normative Wirkung für die Arbeitnehmer (OGH RS0114617); ohne sie hat die Vereinbarung nach dem Modell keine normative
    Wirkung. Ist sie zum Wirkungsbeginn aufgelegt oder angeschlagen (so nimmt es das Modell an), wirkt sie mangels anderer Bestimmung ab dem Tag nach der Unterzeichnung (§ 30 Abs 2 ArbVG). Wird sie erst später
    kundgemacht, sagt der Rechtssatz nicht ausdrücklich, ab wann sie wirkt; ob die Wirkung zurückreicht, ist offen. -/
theorem frage_bv_ohne_kundmachung :
    bvWirkung { unterzeichnet := ⟨2026, 3, 10⟩, vereinbarterBeginn := none, schriftlich := true, mitBetriebsrat := true, vorbehalten := ja, kundgemacht := nein } =
      .keineNormativeWirkung ∧
    bvWirkung { unterzeichnet := ⟨2026, 3, 10⟩, vereinbarterBeginn := none, schriftlich := true, mitBetriebsrat := true, vorbehalten := ja, kundgemacht := ja } =
      .ab ⟨2026, 3, 11⟩ := by
  decide

open AustrianLawLean.ArbVG.Betriebsvereinbarung AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie wollen eine freiwillige Betriebsvereinbarung ohne Regel zur Dauer kündigen. Die schriftliche Kündigung geht am Donnerstag, 26. November 2026 zu. Endet sie zum 28. Februar 2027?
    **Antwort:** Ja. Die drei Monate enden am 26. Februar, also rechtzeitig. Fällt das Ende auf ein Wochenende, etwa bei Zugang am 30. November, ist offen, ob es erst am 31. März endet. Kündigen Sie dann lieber einen Monat früher. Freiwillige Vereinbarungen wirken nach der Kündigung weiter, bis eine neue Regelung gilt. -/
theorem frage_bv_kuendigen :
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 26⟩ = .wirktAb ⟨2027, 2, 28⟩ ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 30⟩ = .offen ∧
    bvNachwirkung .fakultativ .kuendigung nein = .bisNeueRegelung := by
  decide +kernel

open AustrianLawLean.ArbVG.Betriebsvereinbarung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Der Arbeitgeber will eine Kamera mit Gesichtserkennung bei der Zugangstür einführen. Braucht er den Betriebsrat?
    **Antwort:** Ja, wenn die Kontrollmaßnahme die Menschenwürde berührt: dann bedarf sie zu ihrer Rechtswirksamkeit der Zustimmung des Betriebsrates (§ 96 Abs 1 Z 3 ArbVG), die nicht durch die Schlichtungsstelle
    ersetzt werden kann. Die Rechtsprechung hat das für die Zugangskontrolle des Krankenhauspersonals mit Fingerscan bejaht (OGH RS0121602); ob es hier so ist, ist eine Wertung, die das Modell als Parameter nimmt. Berührt sie die
    Menschenwürde nicht, kann trotzdem § 96a (Datensystem) eine ersetzbare Zustimmung verlangen. -/
theorem frage_kontrolle_zustimmung :
    zustimmungsbedarf (.kontrollsystem ja) = .nichtErsetzbar ∧ zustimmungsbedarf (.kontrollsystem nein) = .nichtNachDiesenParagraphen ∧
    zustimmungsbedarf (.kontrollsystem offen) = .offen := by
  decide

open AustrianLawLean.ArbVG.Betriebsvereinbarung97 AustrianLawLean.ArbVG.Mitwirkung AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** In unserem Betrieb arbeiten 30 Leute, und ein ganzer Standort wird geschlossen. Können wir als Betriebsrat einen Sozialplan durchsetzen?
    **Antwort:** Ja, wenn die Schließung für alle oder einen erheblichen Teil der Belegschaft wesentliche Nachteile bringt. Einigen Sie sich mit dem Arbeitgeber nicht, können Sie die Schlichtungsstelle anrufen. Sie entscheidet aber nur, soweit die Sache nicht schon im Kollektivvertrag geregelt ist. In Betrieben mit weniger als 20 dauernd Beschäftigten gibt es diesen Anspruch nicht. -/
theorem frage_sozialplan :
    betriebsvereinbarung109Moeglich
      { art := .einschraenkungOderStilllegung, ausmass := ja, nurDrohendeInsolvenz := false,
        alleGekuendigtMitNeuemAngebot := false } ja 30 = ja ∧
    betriebsvereinbarung109Moeglich
      { art := .einschraenkungOderStilllegung, ausmass := ja, nurDrohendeInsolvenz := false,
        alleGekuendigtMitNeuemAngebot := false } ja 19 = nein ∧
    schlichtungsstelleEntscheidet true false true nein = ja ∧ schlichtungsstelleEntscheidet true false true ja = nein := by
  decide

end AustrianLawLean.Fragen.Betriebsvereinbarung
