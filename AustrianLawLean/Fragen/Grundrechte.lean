import AustrianLawLean.BVG.Gesetzgebung
import AustrianLawLean.Faelle.Versammlung

/-!
# Fragen: Gesetzgebung und Grundrechte

Beispielfragen an die Module von AP 18. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundrechte

/-! ## Gesetzgebung: Nationalrat und Bundesrat -/

open BVG.Gesetzgebung in
/-- **Frage:** Der Bundesrat erhebt gegen ein einfaches Gesetz fristgerecht einen begründeten
    Einspruch. Kann er das Gesetz damit endgültig verhindern, wenn der Nationalrat danach bei 92
    Anwesenden seinen Beschluss wiederholt?
    **Antwort:** Nein, der Einspruch ist nur aufschiebend: Wiederholt der Nationalrat seinen Beschluss
    bei Anwesenheit von mindestens der Hälfte der Mitglieder (92 von 183), ist das Gesetz zu beurkunden
    (Art 42 Abs 4 B-VG). Wiederholt er den Beschluss nicht oder nur bei 91 Anwesenden, bleibt der
    Einspruch bestehen. -/
theorem frage_bundesrat_einspruch :
    stand { anwesend := 100, ja := 60, nein := 40 }
      { haltung := .einspruch ⟨30, true⟩, beharrung := some 92 } {} = .beurkundbar ∧
    stand { anwesend := 100, ja := 60, nein := 40 }
      { haltung := .einspruch ⟨30, true⟩, beharrung := some 91 } {} = .einspruchHindert ∧
    stand { anwesend := 100, ja := 60, nein := 40 }
      { haltung := .einspruch ⟨30, true⟩ } {} = .einspruchHindert := by
  decide

open BVG.Gesetzgebung in
/-- **Frage:** Der Nationalrat beschließt eine Verfassungsbestimmung, die die Zuständigkeit der Länder
    in der Gesetzgebung einschränkt, mit 110 zu 40 Stimmen bei 150 Anwesenden. Kann der Bundesrat sie
    verhindern, wenn er nicht mit Zweidrittelmehrheit zustimmt?
    **Antwort:** Ja, hier hilft keine Wiederholung durch den Nationalrat: Ohne Zustimmung des Bundesrates
    (Präsenz von mindestens der Hälfte, Zweidrittelmehrheit der abgegebenen Stimmen) ist der Beschluss
    nicht beurkundbar (Art 44 Abs 2 B-VG), gleich ob der Bundesrat gar nicht abstimmt oder die
    Zweidrittelmehrheit verfehlt (hier 20 zu 20). Im Modell mit 60 Mitgliedern des Bundesrates
    (Parameter) genügen 40 Anwesende mit 30 zu 10. -/
theorem frage_bundesrat_zustimmung :
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true }
      { laenderzustaendigkeitEingeschraenkt := true, beharrung := some 150 } {}
        = .zustimmungBundesratFehlt ∧
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true }
      { laenderzustaendigkeitEingeschraenkt := true, zustimmung := some (40, 20, 20) } {}
        = .zustimmungBundesratFehlt ∧
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true }
      { laenderzustaendigkeitEingeschraenkt := true, zustimmung := some (40, 30, 10) } {}
        = .beurkundbar := by
  decide

open BVG.Gesetzgebung in
/-- **Frage:** Reichen 92 anwesende Abgeordnete, damit der Nationalrat ein Verfassungsgesetz
    beschließen kann (183 Mitglieder), und wie viele Ja-Stimmen braucht es dann?
    **Antwort:** Ja, 92 genügen (mindestens die Hälfte der Mitglieder) und bei 92 abgegebenen Stimmen
    braucht es 62 Ja-Stimmen (zwei Drittel); mit 91 Anwesenden geht es auch bei Einstimmigkeit nicht
    (Art 44 Abs 1 B-VG). -/
theorem frage_verfassungsgesetz_anwesenheit :
    beschlussVerfassung 92 62 30 = true ∧ beschlussVerfassung 92 61 31 = false ∧
    beschlussVerfassung 91 91 0 = false := by
  decide

open BVG.Gesetzgebung in
/-- **Frage:** Genügt es für ein gewöhnliches Bundesgesetz, wenn nur 61 der 183 Abgeordneten anwesend
    sind und 40 mit Ja und 21 mit Nein stimmen?
    **Antwort:** Ja, anwesend sein müssen mindestens ein Drittel der Mitglieder (61) und es entscheidet
    die unbedingte Mehrheit der abgegebenen Stimmen; mit 60 Anwesenden gilt der Beschluss nicht
    (Art 31 B-VG, soweit die Geschäftsordnung nichts anderes festlegt, was hier nicht modelliert ist). -/
theorem frage_einfaches_gesetz_anwesenheit :
    beschlussEinfach 61 40 21 = true ∧ beschlussEinfach 60 40 20 = false := by
  decide

/-! ## Grundrechte: Versammlung -/

open Faelle.Versammlung in
/-- **Frage:** Darf die Behörde eine friedliche Versammlung, die 72 Stunden vorher angezeigt wurde,
    verbieten, nur weil sie den Verkehr stört?
    **Antwort:** Nein, solange die Störung nicht die öffentliche Sicherheit oder das öffentliche Wohl
    gefährdet: Eine bloße Störung nennt § 6 Abs 1 Versammlungsgesetz nicht, es braucht einen
    strafgesetzwidrigen Zweck oder eine solche Gefährdung. Ohne diese Grundlage ist die Untersagung
    nach Art 11 EMRK verletzt. Ob eine erhebliche Verkehrsbehinderung schon das öffentliche Wohl
    gefährdet, ist ein unbestimmter Rechtsbegriff und im Modell eine Wertung (hier angenommen: nein; bliebe sie offen, bliebe auch
    das Ergebnis offen, solange die Untersagung nicht schon unverhältnismäßig ist). -/
theorem frage_versammlung_stoerung :
    pruefeArt11 hauptfall = .verletzt .keineGesetzlicheGrundlage := by
  decide

open Faelle.Versammlung in
/-- **Frage:** Kann sich ein Drittstaatsangehöriger gegen die Untersagung seiner Versammlung auf das
    Versammlungsrecht des Staatsgrundgesetzes (Art 12 StGG) berufen?
    **Antwort:** Nein, Art 12 StGG gilt für „die österreichischen Staatsbürger“; auf Art 11 EMRK
    („Alle Menschen“) kann er sich aber berufen, und dort hängt das Ergebnis an der Verhältnismäßigkeit. -/
theorem frage_versammlung_drittstaat :
    pruefeArt12 false varianteB = .nichtBetroffen ∧
    pruefeArt11 varianteB = .gerechtfertigt ∧
    pruefeArt11 { varianteB with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig := by
  decide

end AustrianLawLean.Fragen.Grundrechte
