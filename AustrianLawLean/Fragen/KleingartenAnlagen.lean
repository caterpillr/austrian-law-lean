import AustrianLawLean.WKlG.Anlagen
import AustrianLawLean.WKlG.Altbestand
import AustrianLawLean.WKlG.Gemeinschaft
import AustrianLawLean.WKlG.Fristen

/-!
# Fragen: Kleingarten in Wien, Anlagen, Altbestand und Fristen

Beispielfragen an `WKlG/Anlagen.lean`, `WKlG/Altbestand.lean`, `WKlG/Gemeinschaft.lean` und `WKlG/Fristen.lean`. Die
Antworten gelten im Modell (siehe Dateikopf der Module) und für die heutige Fassung des Wiener Kleingartengesetzes 1996.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenAnlagen

open AustrianLawLean.Grundlagen.Bauen (kubikmeter)

open WKlG.Anlagen in
/-- **Frage:** Ich will in meinem Wiener Kleingarten eine 1,30 m breite Kellerstiege bauen, 3 m lang. Zählt sie zur bebauten
    Fläche?
    **Antwort:** Ja, aber nur die 10 cm über 1,20 m, mal 3 m Länge, also 0,3 m². Bis 1,20 m Breite zählt sie nicht (§ 12
    Abs 5 Wiener Kleingartengesetz 1996, Fassung seit 14. 12. 2023; die Rechnung „Überschreitung mal Länge“ ist eine Lesart). -/
theorem frage_kellerabgang :
    kellerabgang ⟨2027, 4, 1⟩ 130 300 = some (.flaeche 3000) ∧ kellerabgang ⟨2027, 4, 1⟩ 120 300 = some .nichts := by
  decide

open WKlG.Anlagen in
/-- **Frage:** Vor meinem Haus in einem Wiener Kleingarten läuft ein 4 m breiter befahrbarer Weg. Reichen 3,20 m Abstand zur Wegmitte?
    **Antwort:** Offen. Bis zum Wegrand sind es 1,20 m, das genügt dem Satz „vom Aufschließungsweg mindestens 1 m“ (§ 14 Abs 2
    Wiener Kleingartengesetz 1996); ob daneben noch 3,50 m zur Achse verlangt sind, sagt der Text nicht. Ein Bebauungsplan
    mit Baufluchtlinien geht vor. -/
theorem frage_weg :
    abstandWeg ⟨2027, 4, 1⟩ false true 400 320 = some .offen := by decide

open WKlG.Altbestand in
/-- **Frage:** Unser Häuschen in einem Wiener Kleingartengebiet stand schon am 1. März 1991 so da, hat 200 m³, ist aber näher als erlaubt an der Grenze zum
    Nachbarn. Darf es ohne dessen Zustimmung bleiben?
    **Antwort:** Nein, nach der Übergangsregel nicht: Fehlt der Abstand zur Nachbargrenze, braucht es nach § 23 Abs 4 die
    Zustimmung des Nachbarn, auch wenn das Haus klein ist. Ob das Haus aus einem anderen Grund bewilligt ist, prüft das Modell
    nicht. Fehlt nur der Abstand zum Weg, braucht es sie bis 250 m³ und 5,50 m Höhe nicht. Was nach 1991 dazugebaut wurde, ist nicht
    erfasst. -/
theorem frage_altbau :
    bestandsschutz ⟨2027, 4, 1⟩ .kleingartengebiet
      ⟨true, kubikmeter 200, 500, true, false, false, false⟩ = some .zustimmungFehlt ∧
    bestandsschutz ⟨2027, 4, 1⟩ .kleingartengebiet
      ⟨true, kubikmeter 200, 500, false, true, false, false⟩ = some .zulaessig := by decide

open WKlG.Gemeinschaft in
/-- **Frage:** Die Stadt Wien legt jetzt einen Kanal, 25 m von meinem alten Haus im Kleingartengebiet. Muss ich anschließen, obwohl das Haus
    seit Jahrzehnten eine Senkgrube hat?
    **Antwort:** Ja, in den beiden Kleingartengebieten, wenn die Verbindung nicht über eine andere Liegenschaft außerhalb der Kleingartenanlage läuft: bis 30 m
    Entfernung gilt die Pflicht auch für später errichtete Kanäle (§ 6 Abs 2 Wiener Kleingartengesetz 1996; VwGH
    2011/05/0086). -/
theorem frage_kanal :
    entsorgung ⟨2027, 4, 1⟩ .kleingartengebiet ⟨some 2500, false, true, false⟩ = some .kanal ∧
    entsorgung ⟨2027, 4, 1⟩ .kleingartengebiet ⟨some 2500, true, true, false⟩ = some .senkgrube := by decide

open WKlG.Fristen in
/-- **Frage:** Bei meinem Bauvorhaben in einem Wiener Kleingarten wollte mir die Behörde den Untersagungsbescheid am letzten Tag der Frist zustellen, er kam als unzustellbar
    zurück. Habe ich damit gewonnen, weil er nicht rechtzeitig ankam?
    **Antwort:** Nein. Er gilt trotzdem als rechtzeitig zugestellt (§ 8 Abs 7 Wiener Kleingartengesetz 1996). Angenommen ist
    dabei, dass es auf den Tag des Zustellversuchs ankommt; das sagt der Text nicht ausdrücklich. Im Beispiel: Unterlagen am
    15. März 2027, Zustellversuch am 15. Juni 2027. War der Versuch erst nach Fristende, ist die Sache offen. -/
theorem frage_unzustellbar :
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.unzustellbar ⟨2027, 6, 15⟩) = some .ja ∧
    bescheidRechtzeitig ⟨2027, 3, 15⟩ (.unzustellbar ⟨2027, 6, 16⟩) = some .offen := by decide +kernel

end AustrianLawLean.Fragen.KleingartenAnlagen
