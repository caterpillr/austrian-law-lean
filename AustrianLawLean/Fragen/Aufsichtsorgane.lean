import AustrianLawLean.TirBergwachtG.Befugnisse

/-!
# Fragen: Tiroler Bergwacht (Bergwachtgesetz 2003)

Beispielfragen an die Module `TirBergwachtG.Bestellung` und `TirBergwachtG.Befugnisse`. Die Antworten gelten im Modell (Fassung am
31. Dezember 2026; Geltungsbeginn der Bestellungsregeln 1. Jänner 2024). Beträge in Cent, Daten nach dem Stand der Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aufsichtsorgane

open AustrianLawLean.TirBergwachtG.Bestellung AustrianLawLean.TirBergwachtG.Befugnisse
open Grundlagen Grundlagen.Wertung.Wertung Grundlagen.Fristende

/-- **Frage:** Ich bin in Tirol 17 Jahre alt, österreichische Staatsbürgerin, habe meinen Hauptwohnsitz in Tirol und einen Erste-Hilfe-Kurs mit
16 Stunden gemacht, den ich während meiner Zeit als Anwärterin abgelegt habe. Kann ich als Anwärterin bestellt werden?
    **Antwort:** Offen. Alter, Staatsbürgerschaft und Wohnsitz sind nach § 2 Abs 6 Tiroler Bergwachtgesetz 2003 erfüllt; der Erste-Hilfe-Kurs ist dafür
    nicht nötig. Ob Sie
    zuverlässig und körperlich geeignet sind, prüft die Behörde. Bejaht sie beides,
    erfüllen Sie die Voraussetzungen; einen Anspruch auf die Bestellung haben Sie auch dann nicht. -/
theorem frage_anwaerter_17 :
    anwaerterVoraussetzungen ⟨2026, 6, 1⟩
      { musterBewerber with volljaehrig := false, vollendet16 := true, zuverlaessig := .offen, geeignet := .offen } = .offen ∧
    anwaerterVoraussetzungen ⟨2026, 6, 1⟩
      { musterBewerber with volljaehrig := false, vollendet16 := true, zuverlaessig := .ja, geeignet := .ja } = .ja ∧
    anwaerterVoraussetzungen ⟨2026, 6, 1⟩ { musterBewerber with vollendet16 := false } = .nein := by
  decide +kernel

/-- **Frage:** Vor drei Jahren wurde ich in Tirol rechtskräftig verurteilt, weil ich fremdes Eigentum gestohlen habe. Die Verurteilung ist nicht
getilgt und unterliegt keiner Auskunftsbeschränkung. Darf ich Bergwächter werden?
    **Antwort:** Nein. Wer wegen einer strafbaren Handlung gegen fremdes Vermögen verurteilt worden ist, ist nach § 2 Abs 4 nicht
    zuverlässig, solange die Verurteilung weder getilgt ist noch der Auskunftsbeschränkung nach dem Tilgungsgesetz oder einer
    vergleichbaren Vorschrift unterliegt. Ist sie getilgt, fällt dieser Grund weg. -/
theorem frage_vorstrafe_vermoegen :
    unzuverlaessigFestgestellt ⟨true, false, false, true, false⟩ = true ∧
    unzuverlaessigFestgestellt ⟨true, false, false, true, true⟩ = false ∧
    bergwaechterVoraussetzungen ⟨2026, 6, 1⟩ { musterBewerber with vorstrafen := [⟨true, false, false, true, false⟩] } = .nein := by
  decide +kernel

/-- **Frage:** Ein Bergwächter in Tirol ertappt Sie bei einer Übertretung; er kennt Sie nicht, Sie weisen sich nicht aus, Ihre
Identität ist nicht sofort feststellbar, und er fürchtet begründet, dass Sie sich der Strafe entziehen. Darf er 200 Euro als
Sicherheit verlangen?
    **Antwort:** Nein. Höchstens 180 Euro, und nur, wenn die Bezirksverwaltungsbehörde ihn dazu ermächtigt hat und es einer der
von ihr bestimmten Fälle ist. Zahlen Sie nicht, darf er Ihre Sachen beschlagnahmen; verlangen Sie die Urkunde und die
Bescheinigung. -/
theorem frage_sicherheit_200 :
    betragZulaessig 20000 = .nein ∧ betragZulaessig 18000 = .ja ∧
    vorlaeufigeSicherheitErmaechtigung ⟨true, true, true, true, true, true, .ja⟩ = .ja ∧
    vorlaeufigeSicherheitErmaechtigung ⟨false, true, true, true, true, true, .ja⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ich bin Anwärter in Tirol und habe die Dienstprüfung dreimal nicht bestanden. Erlischt damit meine Bestellung als Anwärter?
    **Antwort:** Ja. Nach § 8 Abs 4 gilt das sofort als Verzicht. Haben Sie nur die Frist für die Prüfung versäumt, ist die Antwort
    offen: Dann wirkt der Verzicht erst nach einer Aufforderung der Behörde mit einer Nachfrist von einem Jahr und deren fruchtlosem Ablauf. -/
theorem frage_verzicht_dreimal :
    verzichtWirksam Regel.avg33 ⟨2026, 6, 1⟩ ⟨true, false, none, false, false⟩ = .ja ∧
    verzichtWirksam Regel.avg33 ⟨2026, 6, 1⟩ ⟨false, true, none, false, false⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Aufsichtsorgane
