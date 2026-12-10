import AustrianLawLean.ArbVG.Betriebsvereinbarung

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
/-- **Frage:** Wir wollen eine freiwillige Betriebsvereinbarung kündigen (eine, bei der das Gesetz bei Nichteinigung keine Schlichtungsstelle zulässt) und die nichts über ihre Geltungsdauer sagt.
    Der Betriebsrat bekommt die Kündigung am Donnerstag, 26. November 2026. Wann endet sie, und wann bei Zugang am Montag, 30. November?
    **Antwort:** Mit drei Monaten zum Letzten eines Kalendermonats, schriftlich (§ 32 Abs 1 ArbVG). Die Frist rechnet sich nach §§ 32 und 33 AVG (§ 169 ArbVG): Bei Zugang am 26. November endet sie am Freitag, 26. Februar 2027,
    und die Kündigung wirkt zum 28. Februar 2027. Bei Zugang am 30. November endet sie rechnerisch am Sonntag, 28. Februar, daher am Montag, 1. März (§ 33 Abs 2 AVG), und die Kündigung wirkt erst zum 31. März 2027
    (**Lesart**: ob § 33 Abs 2 AVG auch auf eine Kündigungsfrist vor einem Kündigungstermin wirkt, ist durch gelesene Rechtsprechung nicht belegt). Danach wirkt die Betriebsvereinbarung nach, bis eine neue Betriebsvereinbarung
    oder Einzelvereinbarung gilt (§ 32 Abs 3 zweiter Satz; nach dem Rechtssatz OGH RS0130915 nur, wenn die Geltungsdauer nicht ausdrücklich geregelt ist). Erzwingbare Betriebsvereinbarungen kann man nicht kündigen (Abs 2). -/
theorem frage_bv_kuendigen :
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 26⟩ = .wirktAb ⟨2027, 2, 28⟩ ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 30⟩ = .wirktAb ⟨2027, 3, 31⟩ ∧
    bvNachwirkung .fakultativ .kuendigung nein = .bisNeueRegelung ∧ bvKuendigung kalender2026 .erzwingbar nein true ⟨2026, 11, 26⟩ = .nichtMoeglich := by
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

end AustrianLawLean.Fragen.Betriebsvereinbarung
