import AustrianLawLean.KliBG.Anspruch
import AustrianLawLean.KliBG.Hoehe
import AustrianLawLean.WHKZG.Zuschuss
import AustrianLawLean.GebBremseG.Zuschuss

/-!
# Fragen: Teuerungszuschüsse des Bundes 2022 bis 2024

Beispielfragen an die Module von `KliBG` (Klimabonus), `WHKZG` (Wohn- und Heizkostenzuschuss) und
`GebBremseG` (Gebührenbremse). Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den
Eingaben, die im Modell angegeben sind. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Teuerungszuschuesse

/-! ## Klimabonus -/

open AustrianLawLean.KliBG.Hoehe in
/-- **Frage:** Bekommt eine erwachsene, nicht mobilitätseingeschränkte Person mit Hauptwohnsitz in
Kategorie 2 für das Jahr 2024 mehr als 190 Euro Klimabonus?
    **Antwort:** Ja, 192,85 Euro (145 Euro Sockelbetrag und 33 Prozent davon als Regionalausgleich), wenn
    die Anspruchsvoraussetzungen vorliegen. -/
theorem frage_klimabonus_kategorie2 :
    auszahlung2024 (erwachsen .kat2) = some 1928500 ∧ 1928500 > euro 190 := by decide

open AustrianLawLean.KliBG.Hoehe in
/-- **Frage:** Eine nicht mobilitätseingeschränkte Person mit Hauptwohnsitz in Kategorie 4 ist am 31. Dezember 2024 noch
nicht 18 Jahre alt (hier: geboren am 15. Mai 2007). Bekommt sie für 2024 den vollen Betrag von 290 Euro? Zum Vergleich: Wer
im Jahr 2024 18 wird, bekommt 290 Euro.
    **Antwort:** Nein, sie bekommt 145 Euro: Sockelbetrag und Regionalausgleich werden je halbiert (bei der im Jahr 2024
    18 gewordenen Person nicht). Wer am 1. Jänner 2007 geboren ist, liegt auf der Grenze; dort bleibt das Ergebnis offen.
    Für Mobilitätseingeschränkte gilt § 3 Abs 3; nach den Erläuterungen entfällt die Halbierung dann ganz (Lesart im Kopf
    von `KliBG.Hoehe`). -/
theorem frage_klimabonus_minderjaehrig_halbiert :
    auszahlung2024 (minderjaehrig17 .kat4) = some (euro 145) ∧
    auszahlung2024 (kategorie4 ⟨2006, 5, 15⟩) = some (euro 290) := by decide

open AustrianLawLean.KliBG.Anspruch in
/-- **Frage:** Entsteht ein Anspruch auf den Klimabonus für 2024, wenn der Hauptwohnsitz nur an 182 Tagen
gemeldet war und kein Nachweis nach § 19a Meldegesetz vorliegt?
    **Antwort:** Nein. 183 Tage sind die Grenze. -/
theorem frage_klimabonus_182_tage :
    anspruch 2024 { muster with hauptwohnsitzTage := 182 } = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.KliBG.Anspruch in
/-- **Frage:** Kann ein nicht ausgezahlter Klimabonus für 2024 noch im Jahr 2028 nachträglich geltend
gemacht werden?
    **Antwort:** Nein, die Geltendmachung ist bis zum 31. Dezember 2027 möglich, danach erlischt der
    Anspruch. -/
theorem frage_klimabonus_2028 :
    geltendmachungFristgerecht 2024 2028 = some false := by decide

/-! ## Wohn- und Heizkostenzuschuss

Der Zweckzuschuss geht an die Länder. Haushalte haben aus dem WHKZG selbst keinen Anspruch; die Beihilfen richten sich nach
Landesrecht (nicht modelliert). -/

open AustrianLawLean.WHKZG.Zuschuss in
/-- **Frage:** Erhält das Land Wien vom Zweckzuschuss des Bundes an die Länder von 450 Millionen Euro (2023) mehr als 96 Millionen Euro?
    **Antwort:** Ja, 96 588 000 Euro (21,464 Prozent nach § 2), sofern die Voraussetzungen des § 1 Abs 3 erfüllt
    sind. Das ist Geld für das Land, kein Anspruch eines Haushalts. -/
theorem frage_heizkostenzuschuss_wien :
    zuschuss 450000000 .wien > 96000000 ∧ zuschuss 450000000 .wien = 96588000 := by decide

open AustrianLawLean.WHKZG.Zuschuss in
/-- **Frage:** Bekommt ein Land die Mittel auch dann, wenn es Mindestsicherungsbezieher vom Zuschuss
ausschließt?
    **Antwort:** Nein, nach § 1 Abs 3 wird der Zweckzuschuss nur unter der Voraussetzung gewährt, dass diese
    Bezieher nicht ausgeschlossen sind und die Zuschüsse nicht als Einkommen berücksichtigt werden. -/
theorem frage_heizkostenzuschuss_ausschluss :
    zweckzuschussZulaessig ⟨false, true⟩ = false := by decide

/-! ## Gebührenbremse -/

open AustrianLawLean.GebBremseG.Zuschuss in
/-- **Frage:** Ändern sich die Anteile der Länder an den 150 Millionen Euro der Gebührenbremse, wenn sich die Volkszahl für
die Ertragsanteile des Jahres 2024 ändert?
    **Antwort:** Nein. Nach § 2 richten sich die Anteile nach der Volkszahl, die für die Verteilung der Ertragsanteile für das
    Jahr 2023 heranzuziehen ist (Lesart Verhältnis, ohne Rundung). Die 150 Millionen Euro gehen an die Länder; wie sie den
    Gemeinden und Gebührenzahlern zukommen, regeln die Länder (nicht modelliert). -/
theorem frage_gebuehrenbremse_volkszahl (v w : Nat → AustrianLawLean.WHKZG.Zuschuss.Land → Nat) (h : v 2023 = w 2023)
    (l : AustrianLawLean.WHKZG.Zuschuss.Land) : anteilZaehler v l = anteilZaehler w l :=
  volkszahl_2023_allein v w h l

end AustrianLawLean.Fragen.Teuerungszuschuesse
