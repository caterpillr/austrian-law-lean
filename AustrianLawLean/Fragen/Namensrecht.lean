import AustrianLawLean.ABGB.Name
import AustrianLawLean.NAeG.Namensaenderung

/-!
# Fragen: Namensrecht

Beispielfragen an die Module von AP 61. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Namensrecht

/-! ## Name bei Heirat und Geburt -/

open ABGB.Name in
/-- **Frage:** Ich heiße Berger, mein künftiger Mann heißt Wieser-Hofer. Wir wollen heiraten und beide
    „Berger-Wieser“ heißen. Geht das?
    **Antwort:** Ja, im Modell: Ein Doppelname aus je einem Teil beider Namen mit insgesamt zwei Teilen ist als
    gemeinsamer Familienname zulässig (§ 93 Abs 2 ABGB). Mit drei Teilen („Berger-Wieser-Hofer“) ginge es nicht. -/
theorem frage_doppelname_ehe :
    ehenamen ["Berger"] ["Wieser", "Hofer"] (.gemeinsam ["Berger", "Wieser"]) =
      some (["Berger", "Wieser"], ["Berger", "Wieser"]) ∧
    ehenamen ["Berger"] ["Wieser", "Hofer"] (.gemeinsam ["Berger", "Wieser", "Hofer"]) = none := by
  decide

open ABGB.Name in
/-- **Frage:** Wir haben bei der Hochzeit nichts erklärt. Muss einer von uns seinen Namen aufgeben?
    **Antwort:** Nein, im Modell: Ohne Bestimmung behalten beide ihren bisherigen Familiennamen (§ 93 Abs 1
    ABGB); eingetragene Partner behalten den Namen ohnehin (§ 7 EPG). -/
theorem frage_ohne_erklaerung :
    ehenamen ["Berger"] ["Huber"] .keine = some (["Berger"], ["Huber"]) ∧
    epgNamen ["Berger"] ["Huber"] = (["Berger"], ["Huber"]) := by
  decide

open ABGB.Name in
/-- **Frage:** Wir sind nicht verheiratet, die Mutter heißt Berger, der Vater Wieser. Wir haben nichts
    bestimmt. Heißt unser Kind dann wie die Mutter?
    **Antwort:** Ja, im Modell: Es heißt Berger (§ 155 Abs 3 ABGB). Wir könnten auch
    „Berger-Wieser“ bestimmen (§ 155 Abs 2 ABGB). -/
theorem frage_kind_unverheiratet :
    kindName none [] ["Berger"] ["Wieser"] none = some ["Berger"] ∧
    kindName none [] ["Berger"] ["Wieser"] (some ["Berger", "Wieser"]) = some ["Berger", "Wieser"] := by
  decide

open ABGB.Name in
/-- **Frage:** Wir haben den Namen unseres Kindes schon einmal bestimmt, jetzt heiraten wir. Können wir ihn
    noch einmal ändern?
    **Antwort:** Ja, im Modell: Die Heirat der Eltern ist ein Anlass für eine erneute Bestimmung (§ 157 Abs 2
    ABGB). Ohne Anlass wäre die Bestimmung nur einmalig zulässig (§ 157 Abs 1 ABGB). -/
theorem frage_kind_neu_bestimmen :
    kindNeubestimmungZulaessig true false true false = true ∧
    kindNeubestimmungZulaessig true false false false = false := by
  decide

/-! ## Namensänderung auf Antrag -/

open NAeG.Namensaenderung in
/-- **Frage:** Ich bin österreichische Staatsbürgerin und möchte meinen Familiennamen einfach ändern, weil er mir
    nicht gefällt. Der neue Name wäre ein üblicher Name und nicht aus mehreren Namen zusammengesetzt. Wird das
    bewilligt?
    **Antwort:** Ja, im Modell: Der Wunsch ist ein Grund (§ 2 Abs 1 Z 11 NÄG), und kein Versagungsgrund des § 3
    steht entgegen. Hätte ich meinen Familiennamen aber vor sechs Jahren auf eigenen Antrag erhalten, wäre der
    Antrag nach § 3 Abs 1 Z 8 NÄG zu versagen. -/
theorem frage_namenswunsch :
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11] } = .bewilligen ∧
    entscheide { zugehoerigkeit := .staatsbuerger, gruende := [.z11],
                 hindernisse := { monateSeitEigenerAenderung := some 72 } } =
      .versagt [Versagung.z8] := by
  decide

end AustrianLawLean.Fragen.Namensrecht
