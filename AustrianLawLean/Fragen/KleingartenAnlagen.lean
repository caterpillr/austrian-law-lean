import AustrianLawLean.WKlG.Anlagen
import AustrianLawLean.WKlG.Altbestand
import AustrianLawLean.WKlG.Gemeinschaft
import AustrianLawLean.WKlG.Fristen
import AustrianLawLean.WKlG.Verfahren

/-!
# Fragen: Kleingarten in Wien, Anlagen, Altbestand und Fristen

Beispielfragen an `WKlG/Anlagen.lean`, `WKlG/Altbestand.lean`, `WKlG/Gemeinschaft.lean`, `WKlG/Fristen.lean` und `WKlG/Verfahren.lean`. Die
Antworten gelten im Modell (siehe Dateikopf der Module) und für die heutige Fassung des Wiener Kleingartengesetzes 1996.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenAnlagen

open AustrianLawLean.Grundlagen.Bauen (kubikmeter)

open WKlG.Anlagen in
/-- **Frage:** Sie wollen in Ihrem Wiener Kleingarten eine 1,30 m breite und 3 m lange Kellerstiege bauen. Zählt ein Teil
    davon zur bebauten Fläche?
    **Antwort:** Ja, aber nur 0,3 m². Bis 1,20 m Breite zählt die Stiege nicht. Gezählt wird der Streifen darüber auf der
    ganzen Länge. -/
theorem frage_kellerabgang :
    kellerabgang ⟨2027, 4, 1⟩ 130 300 = some (.flaeche 3000) ∧ kellerabgang ⟨2027, 4, 1⟩ 120 300 = some .nichts := by
  decide

open WKlG.Anlagen in
/-- **Frage:** Vor Ihrem Wiener Kleingartenhaus läuft ein 4 m breiter befahrbarer Weg, und Baufluchtlinien gibt es nicht.
    Reichen 3,20 m Abstand zur Wegmitte?
    **Antwort:** Offen. Bis zum Wegrand sind es 1,20 m, und mindestens 1 m verlangt das Gesetz. Es sagt aber nicht, ob bei
    diesem Weg zusätzlich 3,50 m zur Mitte nötig sind. -/
theorem frage_weg :
    abstandWeg ⟨2027, 4, 1⟩ false true 400 320 = some .offen := by decide

open WKlG.Altbestand WKlG.Verfahren in
/-- **Frage:** Ihr Haus in einem Wiener Kleingartengebiet stand schon am 1. März 1991 so da, hat 200 m³ und steht zu nah an
    der Grenze zum Nachbarn. Hilft Ihnen die Regel für alte Häuser auch ohne seine Zustimmung?
    **Antwort:** Nein. Bei zu wenig Abstand zur Nachbargrenze braucht es die Zustimmung des Nachbarn, auch wenn das Haus klein
    ist. Die Regel gilt nur für Kleingartenhäuser und Kleingartenwohnhäuser, etwa nicht für einen Geräteschuppen; so hat das
    Verwaltungsgericht Wien entschieden. Eine Baubewilligung brauchen Sie trotzdem. -/
theorem frage_altbau :
    bestandsschutz ⟨2027, 4, 1⟩ .kleingartengebiet
      ⟨true, .kleingartenhaus, kubikmeter 200, 500, true, false, false, false⟩ = some .zustimmungFehlt ∧
    bestandsschutz ⟨2027, 4, 1⟩ .kleingartengebiet
      ⟨true, .kleingartenhaus, kubikmeter 200, 500, false, true, false, false⟩ = some .zulaessig ∧
    bestandsschutz ⟨2027, 4, 1⟩ .kleingartengebiet
      ⟨true, .sonstiges, kubikmeter 200, 500, true, false, false, false⟩ = some .keinKleingartenhaus ∧
    verfahren .kleingartengebiet (.gebaeude ⟨true, false, AustrianLawLean.WKlG.Bebauung.quadratmeter 30, 450, 120000⟩) =
      .bewilligungNachAbs8 := by decide

open WKlG.Gemeinschaft in
/-- **Frage:** Die Stadt Wien legt jetzt einen Kanal, 25 m von Ihrem alten Haus mit Senkgrube im Kleingartengebiet. Müssen
    Sie anschließen?
    **Antwort:** Ja, wenn die Leitung nicht über eine andere Liegenschaft außerhalb der Kleingartenanlage führen muss. Bis 30 m
    Entfernung gilt die Pflicht auch für Kanäle, die erst später gebaut werden. -/
theorem frage_kanal :
    entsorgung ⟨2027, 4, 1⟩ .kleingartengebiet ⟨some 2500, false, true, false⟩ = some .kanal ∧
    entsorgung ⟨2027, 4, 1⟩ .kleingartengebiet ⟨some 2500, true, true, false⟩ = some .senkgrube ∧
    entsorgung ⟨2027, 4, 1⟩ .kleingartengebiet ⟨some 3001, false, true, false⟩ = some .senkgrube := by decide

open WKlG.Fristen in
/-- **Frage:** Die Behörde wollte Ihnen am letzten Tag der Frist den Untersagungsbescheid zu Ihrem Bauvorhaben im Wiener
    Kleingarten zustellen, doch er ging als unzustellbar zurück. Ist der Bescheid deshalb verspätet?
    **Antwort:** Nein. Er gilt als rechtzeitig, wenn der Zustellversuch innerhalb der Frist war. Welcher Tag dafür zählt,
    sagt das Gesetz nicht ausdrücklich; gemeint ist hier der Tag des Versuchs. War der Versuch erst nach Fristende, ist die
    Sache offen. -/
theorem frage_unzustellbar :
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.unzustellbar ⟨2027, 6, 15⟩) = some .ja ∧
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.unzustellbar ⟨2027, 6, 16⟩) = some .offen := by decide +kernel

end AustrianLawLean.Fragen.KleingartenAnlagen
