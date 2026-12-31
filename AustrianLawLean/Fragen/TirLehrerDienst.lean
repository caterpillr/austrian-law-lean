import AustrianLawLean.TirLDHG.Stellvertretung
import AustrianLawLean.TirLDHG.Gleichbehandlung
import AustrianLawLean.TirLDHG.Sicherheit
import AustrianLawLean.TirLDHG.Naturalwohnungen
import AustrianLawLean.TirLDHG.Daten

/-!
# Fragen: Lehrerinnen und Lehrer im Tiroler Landesdienst

Beispielfragen an die Module `TirLDHG.Stellvertretung`, `TirLDHG.Gleichbehandlung`, `TirLDHG.Sicherheit`, `TirLDHG.Naturalwohnungen` und
`TirLDHG.Daten` (Tiroler Lehrer-Diensthoheitsgesetz 2014). Die Antworten gelten im Modell; Geltungsbeginn und Lesarten stehen in den
Dateiköpfen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirLehrerDienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirLDHG

/-! ## Stellvertretung der Schulleitung -/

/-- **Frage:** Ich leite eine Volksschule in Tirol, für die drei Lehrer Stammschule sind, die nicht in einem Schulcluster geführt wird, und es gibt keinen ständigen Stellvertreter. Muss für
    mich ein Stellvertreter bestellt werden? **Antwort:** Ja. Ab drei Lehrern, für die die Volksschule Stammschule ist, ist ein Lehrer als
    Stellvertreter zu bestellen (§ 3 Abs 1 Tiroler LDHG 2014). -/
theorem frage_tir_stellvertreter_volksschule :
    stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule none 3 false = .angeordnet := by decide

/-- **Frage:** Ich leite eine Tiroler Schule und wurde am 1. Juni 2026 um einen Vorschlag für meinen Stellvertreter ersucht. Bis 29. Juni habe ich
    nichts geschickt. Wird ab dem 30. Juni ohne meinen Vorschlag bestellt? **Antwort:** Ja. Sie haben vier Wochen; wird der Vorschlag nicht
    rechtzeitig erstattet, ist ohne ihn zu bestellen (§ 3 Abs 3 Tiroler LDHG 2014). -/
theorem frage_tir_vorschlag_versaeumt :
    ohneVorschlag ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ none = .ja := by decide +kernel

/-! ## Gleichbehandlung -/

/-- **Frage:** In der Tiroler Gleichbehandlungskommission für Landeslehrer stimmen bei einer Abstimmung zwei Mitglieder mit Ja, eines mit Nein
    und eines enthält sich. Kommt es auf die Stimme der Vorsitzenden an? **Antwort:** Ja. Eine Enthaltung gilt als Ablehnung, damit steht es zwei
    zu zwei, und dann entscheidet die Stimme des Vorsitzes (§ 20 Abs 9 Tiroler LDHG 2014). -/
theorem frage_tir_enthaltung_vorsitz :
    beschlussGleichbehandlung ⟨2026, 3, 1⟩ 2 1 1 true = some true ∧ beschlussGleichbehandlung ⟨2026, 3, 1⟩ 2 1 1 false = some false := by decide

/-- **Frage:** Ich habe in Tirol am 15. Mai 2024 eine Disziplinarstrafe erhalten. Kann ich am 1. März 2027 Kontaktperson für Gleichbehandlung
    werden? **Antwort:** Nein. Wer innerhalb der letzten drei Jahre eine Disziplinarstrafe bekommen hat, darf diese Funktion nicht übernehmen
    (§ 23 Tiroler LDHG 2014). -/
theorem frage_tir_kontaktperson_strafe :
    strafSperreGleichbehandlung ⟨2024, 5, 15⟩ ⟨2027, 3, 1⟩ = .nein := by decide

/-! ## Sicherheit -/

/-- **Frage:** Ich bin Sicherheitsvertrauensperson an einer Tiroler Mittelschule und falle neun Wochen aus. Bleibe ich trotzdem in der Funktion?
    **Antwort:** Nein. Bei einer Verhinderung von mehr als acht Wochen endet die Funktion, und eine neue Person ist zu bestellen (§ 30 Abs 3 und 4
    Tiroler LDHG 2014). -/
theorem frage_tir_svp_verhindert :
    endetSvp ⟨false, false, false, false, false, false, 63⟩ = true := by decide

/-- **Frage:** Kann in Tirol eine Volksschule und eine Berufsschule zusammen eine gemeinsame Sicherheitsvertrauensperson bekommen?
    **Antwort:** Nein. Eine gemeinsame Person gibt es nur für mehrere Pflichtschulen oder für mehrere Berufsschulen, jeweils für sich
    (§ 30 Abs 1 Tiroler LDHG 2014). -/
theorem frage_tir_svp_gemischt :
    gemeinsamePerson [.volksschule, .berufsschule] .ja .ja = .nein := by decide

/-! ## Naturalwohnung -/

/-- **Frage:** Mir wurde in Tirol die Naturalwohnung als Landeslehrer entzogen, mit Wirkung vom 1. Juni 2026. Muss ich bis 1. September 2026
    ausgezogen sein? **Antwort:** Ja, wenn die Frist weder verkürzt noch verlängert wurde und keine Benützungsbewilligung nach § 33 Abs 8 erteilt ist: Es sind drei Monate (§ 33 Abs 6 Tiroler LDHG 2014). -/
theorem frage_tir_wohnung_raeumen :
    raeumungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 3 = some .ja ∧ raeumungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ 3 = some .nein := by
  decide +kernel

/-- **Frage:** Ich habe als Tiroler Landeslehrer keine andere Wohnung gefunden. Kann die Räumungsfrist für meine Naturalwohnung auf achtzehn
    Monate verlängert werden? **Antwort:** Nein. Verlängert werden kann höchstens bis zu einem Jahr, und nur, wenn Sie glaubhaft machen, dass Sie
    keine andere Wohnmöglichkeit bekommen haben (§ 33 Abs 6 Tiroler LDHG 2014). -/
theorem frage_tir_wohnung_verlaengern :
    raeumungsfristZulaessig 18 .nein .ja = .nein := by decide

/-! ## Daten -/

/-- **Frage:** Ich bin Lehrerin in Tirol. Darf die Bildungsdirektion meine Wohnadresse an eine Ausbildungseinrichtung weitergeben, wenn ich als
    Erst-Helferin vorgesehen bin? **Antwort:** Das ist offen. § 36 Abs 5 erlaubt dafür nur die Identifikationsdaten, wie Name und Geburtsdatum;
    ob eine andere Rechtsgrundlage die Adresse erlaubt, sagt er nicht (§ 36 Abs 5 Tiroler LDHG 2014). -/
theorem frage_tir_daten_adresse :
    darfUebermitteln ⟨2026, 3, 1⟩ (.ausbildungseinrichtung true true true) .erreichbarkeit .ja = .nichtGeregelt := by decide

/-- **Frage:** Wie lange bewahrt das Land Tirol Daten aus einem Verfahren der Hoheitsverwaltung zu einer Lehrperson auf, die am 15. März 2026
    zuletzt inhaltlich bearbeitet wurden und nicht mehr gebraucht werden? **Antwort:** Bis 15. März 2036, also zehn Jahre, wenn kein anderes
    Gesetz etwas anderes bestimmt (§ 36 Abs 4 Tiroler LDHG 2014). -/
theorem frage_tir_daten_dauer :
    aufbewahrenBis ⟨2026, 12, 31⟩ .hoheit ⟨2026, 3, 15⟩ false false = some ⟨2036, 3, 15⟩ := by decide

end AustrianLawLean.Fragen.TirLehrerDienst
