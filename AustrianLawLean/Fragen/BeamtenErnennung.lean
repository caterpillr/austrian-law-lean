import AustrianLawLean.BDG.Anlage1Verwaltung

/-!
# Fragen: Beamte des Bundes: Ausbildung und Ernennung in der Allgemeinen Verwaltung

Beispielfragen zu Anlage 1 Z 1 bis 3 BDG 1979. Gefragt wird für Beamtinnen und Beamte des Bundes, nicht für
Vertragsbedienstete, Landes- oder Gemeindebedienstete und Richter. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Drei Fragen zu Hochschulabschluss, Matura-Ersatz und Grundausbildung bei der Ernennung von Bundesbeamten | `bdg_frage_bachelor_a1`, `bdg_frage_a2_ohne_matura`, `bdg_frage_grundausbildung_wann`

namespace AustrianLawLean.Fragen.BeamtenErnennung

open BDG.Anlage1Schema BDG.Anlage1Verwaltung

/-! ## Ausbildung -/

/-- **Frage:** Reicht mir beim Bund in Österreich für eine Ernennung in die höchste Verwaltungsgruppe A 1 ein Bachelor?
    **Antwort:** In vielen Verwendungen ja, wenn er einschlägig ist. Wo die Anlage ausdrücklich ein Diplom, einen Master oder ein Doktorat
    verlangt, genügt er nicht. Im auswärtigen Dienst braucht es neben dem Bachelor die Diplomatische Akademie, im
    rechtskundigen Dienst ein rechtswissenschaftliches Studium, für das ein Bachelor allein nicht reicht (Z 1.19).
    Dazu kommen die allgemeinen Ernennungserfordernisse (Anlage 1 Z 1.12 und 1.12a BDG). -/
theorem bdg_frage_bachelor_a1 :
    let p (m : List Merkmal) : Person := ⟨m, [], .offen, []⟩
    pruefe (a1 .allgemein) (p [.bachelor]) = .ja ∧
    pruefe (a1 .auswaertigerDienst) (p [.bachelor]) = .nein ∧
    pruefe (a1 .auswaertigerDienst) (p [.bachelor, .diplomatischeAkademie]) = .ja ∧
    pruefe (a1 .rechtskundig) (p [.bachelor]) = .nein := by decide

/-- **Frage:** Ich habe keine Matura, möchte aber beim Bund in Österreich in die Verwendungsgruppe A 2. Geht das?
    **Antwort:** Ja, mit Lehrabschluss, Fachakademie und Studienberechtigungsprüfung zusammen. In der Regel
    reicht es ohne die Studienberechtigungsprüfung nicht; für einzelne Verwendungen gelten andere Wege, etwa im
    sozialen Betreuungsdienst eine Lehranstalt für gehobene Sozialberufe. Dazu kommen die allgemeinen Ernennungserfordernisse
    (Anlage 1 Z 2.11 und 2.12 BDG). -/
theorem bdg_frage_a2_ohne_matura :
    let p (m : List Merkmal) : Person := ⟨m, [], .offen, []⟩
    pruefe (a2Mit .a2 .allgemein) (p [.lehrabschluss, .fachakademie, .studienberechtigung]) = .ja ∧
    pruefe (a2Mit .a2 .allgemein) (p [.lehrabschluss, .fachakademie]) = .nein ∧
    pruefe (a2Mit .a2 .sozialerBetreuungsdienst) (p [.sozialeLehranstalt]) = .ja := by decide

/-! ## Grundausbildung -/

/-- **Frage:** Brauche ich in Österreich beim Bund die Grundausbildung schon für die Ernennung? **Antwort:** Das kommt
    auf die Gruppe an. In A 1 in der Regel erst für die Definitivstellung, also für das Ende des provisorischen
    Dienstverhältnisses. In A 3 braucht sie, wer über vier Jahre Dienst kommt, schon für die Ernennung. Ohne sie geht
    es auf anderen Wegen: mit Meisterprüfung und Leitungs- oder Spezialfunktion oder als Spezialarbeiter, wenn keine
    Meisterprüfung vorgesehen ist (Anlage 1 Z 1.20, 3.11, 3.12 und 3.28 BDG). -/
theorem bdg_frage_grundausbildung_wann :
    let p (m : List Merkmal) (z : Nat) : Person := ⟨m, [(.mittlererDienst, z)], .offen, []⟩
    pruefe (a1 .allgemein) (p [.hochschulbildung] 0) = .ja ∧
    wert (p [.hochschulbildung] 0) (definitivA1 .allgemein) = .nein ∧
    pruefe (a3Mit .a3 .allgemein) (p [] 48) = .nein ∧
    pruefe (a3Mit .a3 .allgemein) (p [.grundausbildung .a3] 48) = .ja ∧
    pruefe (a3Mit .a3 .allgemein)
      (p [.meisterpruefung, .lehrberufErlernt, .leitungsfunktion, .arbeitsplatzDerGruppeImLehrberuf] 0) = .ja ∧
    pruefe (a3Mit .a3 .spezialarbeiter)
      (p [.lehrberufErlernt, .arbeitsplatzDerGruppeImLehrberuf, .keineMeisterpruefungVorgesehen] 0) = .ja := by decide

end AustrianLawLean.Fragen.BeamtenErnennung
