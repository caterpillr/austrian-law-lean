import AustrianLawLean.KOVG.Witwenrente
import AustrianLawLean.KOVG.Waisenrente
import AustrianLawLean.KOVG.Elternrente
import AustrianLawLean.KOVG.Sterbefall
import AustrianLawLean.KOVG.Leistungsbeginn

/-!
# Fragen: Hinterbliebene und Zahlung in der Kriegsopferversorgung

Beispielfragen zum Kriegsopferversorgungsgesetz 1957. Die Antworten gelten im Modell (siehe Dateiköpfe der Module) und für die
am 26. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KriegsopferHinterbliebene

open AustrianLawLean.KOVG

/-- **Frage:** Sie haben mit dem Verstorbenen zusammengelebt, ohne Ehe und ohne eingetragene Partnerschaft. Er ist an seiner
anerkannten Kriegsverletzung gestorben. Bekommen Sie eine Witwenrente?
**Antwort:** Nein. Witwenrente bekommt nur, wer beim Tod in aufrechter Ehe oder eingetragener Partnerschaft gelebt hat. -/
theorem frage_kovg_lebensgefaehrtin :
    Witwenrente.anspruch ⟨2026, 12, 26⟩ true { Witwenrente.musterEhe with stellung := .lebensgefaehrtin } = some .nein ∧
    Witwenrente.anspruch ⟨2026, 12, 26⟩ true { Witwenrente.musterEhe with stellung := .eingetragenerPartner } = some .ja := by
  decide

/-- **Frage:** Sie haben erst nach der Verwundung geheiratet, und Ihr Mann starb neun Monate nach der Hochzeit. Ein gemeinsames Kind
haben Sie nicht, und vorher waren Sie nie miteinander verheiratet. Bekommen Sie eine Witwenrente?
**Antwort:** Nein, die Ehe hätte mindestens ein Jahr dauern müssen. -/
theorem frage_kurze_ehe :
    Witwenrente.anspruch ⟨2026, 12, 26⟩ true
      { Witwenrente.musterSpaet with heirat := ⟨2025, 6, 1⟩, tod := ⟨2026, 3, 1⟩ } = some .nein := by
  decide

/-- **Frage:** Sie beziehen eine Witwenrente nach dem Kriegsopferversorgungsgesetz und heiraten wieder. Verlieren Sie die Rente?
**Antwort:** Ja, und Sie bekommen dafür einmal das 35-Fache der monatlichen Grundrente. Anders ist es, wenn der neue Ehepartner
schwerbeschädigt ist. Dann bleibt die Rente, nur eine Zulage zur Witwenrente entfällt für die Dauer dieser Ehe. -/
theorem frage_wiederheirat :
    Witwenrente.heirat ⟨2026, 1, 1⟩ 16520 false = some (.abfertigung (35 * 16520)) ∧
    Witwenrente.heirat ⟨2026, 1, 1⟩ 16520 true = some .bleibtOhneZulage := by
  decide

/-- **Frage:** Ihre Tochter studiert ernsthaft, bekommt eine Waisenrente und wurde am 15. Mai 2026 18 Jahre alt. Läuft die Rente von
allein weiter?
**Antwort:** Nein, Ihre Tochter muss einen Antrag stellen. Bis Ende Mai 2026 wird noch gezahlt. Mit Antrag läuft die Rente während
des Studiums weiter, höchstens bis 27. -/
theorem frage_waise_studium :
    Waisenrente.voraussetzungenErfuellt ⟨2026, 6, 1⟩ true { Waisenrente.musterWaise with ausbildung := true } = some false ∧
    Waisenrente.voraussetzungenErfuellt ⟨2026, 6, 1⟩ true { Waisenrente.musterWaise with ausbildung := true, antrag := true }
      = some true ∧
    Waisenrente.voraussetzungenErfuellt ⟨2035, 6, 1⟩ true { Waisenrente.musterWaise with ausbildung := true, antrag := true }
      = some false ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 5, 31⟩ (Grundlagen.Datum.vortag ⟨2026, 5, 15⟩) = some true ∧
    Leistungsbeginn.gezahltNachWegfall ⟨2026, 6, 1⟩ (Grundlagen.Datum.vortag ⟨2026, 5, 15⟩) = some false := by
  decide

/-- **Frage:** Ihr Kind ist gestorben, und Sie sind ein 62-jähriger Vater. Müssen Sie für die Elternrente noch beweisen, dass Sie
nicht arbeiten können?
**Antwort:** Nein, beim Vater entfällt diese Prüfung ab 60, bei der Mutter ab 55. Sie müssen aber bedürftig sein. -/
theorem frage_arbeitsfaehigkeit :
    Elternrente.pruefungEntfaellt ⟨1964, 1, 1⟩ ⟨2026, 12, 26⟩ true = true ∧
    Elternrente.pruefungEntfaellt ⟨1971, 1, 1⟩ ⟨2026, 12, 26⟩ false = true ∧
    Elternrente.pruefungEntfaellt ⟨1971, 1, 1⟩ ⟨2026, 12, 26⟩ true = false ∧
    Elternrente.renteCent ⟨2026, 1, 1⟩ true false false true 130000 103170 = some 0 := by
  decide

/-- **Frage:** Ihr Angehöriger war kriegsbeschädigt und ist 2026 an der Kriegsverletzung gestorben. Gibt es noch ein Sterbegeld?
**Antwort:** Nein, wenn jemand die Zahlung für das Sterbevierteljahr bekommt. Ist er an der Kriegsverletzung gestorben und bekommt
niemand diese Zahlung, ist es offen. -/
theorem frage_sterbegeld :
    Sterbefall.sterbegeld ⟨2026, 1, 1⟩ .beschaedigterFolge 0 true = some .entfaellt ∧
    Sterbefall.sterbegeld ⟨2026, 1, 1⟩ .beschaedigterFolge 0 false = some .offen := by
  decide

/-- **Frage:** Ihr Mann ist gestorben, bevor eine fällige Leistung an ihn ausgezahlt wurde. Bekommen Sie sie vor den Kindern?
**Antwort:** Ja, wenn Sie beim Tod unterhaltsberechtigt, unterhaltspflichtig oder mit ihm im gemeinsamen Haushalt waren. -/
theorem frage_nachfolge :
    Sterbefall.bezugsberechtigt [(.leiblichesKind, true), (.ehegatte, true)] = some (.ehegatte, 1) ∧
    Sterbefall.bezugsberechtigt [(.leiblichesKind, true), (.ehegatte, false)] = some (.leiblichesKind, 1) := by
  decide

/-- **Frage:** Ihr Mann starb am 15. März 2025, und Sie beantragen die Witwenrente erst im April 2026. Wird rückwirkend ab dem Monat
nach dem Tod gezahlt?
**Antwort:** Nein, erst ab dem Monat nach dem Antrag, weil mehr als ein Jahr vergangen ist. -/
theorem frage_spaeter_antrag :
    Leistungsbeginn.beginnHinterbliebene ⟨2025, 3, 15⟩ ⟨2026, 4, 10⟩ = some (.ab ⟨2026, 5, 1⟩) := by
  decide +kernel

/-- **Frage:** Sie beziehen eine Rente und müssen eine Freiheitsstrafe von mehr als einem Monat verbüßen. Wird die Rente ab dem Monat
nach dem Antritt nicht mehr gezahlt?
**Antwort:** Ja, die Rente ruht dann, und ab dem Monat der Entlassung wird wieder gezahlt. Die ruhende Grundrente kann an
bedürftige Angehörige ausgezahlt werden, für deren Unterhalt Sie gesetzlich sorgen müssen. -/
theorem frage_kovg_ruhen :
    Leistungsbeginn.ruht (.freiheitsstrafe true) = true ∧ Leistungsbeginn.ruhtAb ⟨2026, 3, 20⟩ = ⟨2026, 4, 1⟩ ∧
    Leistungsbeginn.wiederAb ⟨2026, 9, 20⟩ = ⟨2026, 9, 1⟩ := by
  decide

/-- **Frage:** Sie haben zu viel Rente bekommen, in gutem Glauben und ohne eigenes Verschulden. Müssen Sie das zurückzahlen?
**Antwort:** Nein, wenn Sie in gutem Glauben waren und keine Meldepflicht schuldhaft verletzt haben. -/
theorem frage_kovg_guter_glaube :
    Leistungsbeginn.rueckersatz ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ false true = some .nein := by
  decide

end AustrianLawLean.Fragen.KriegsopferHinterbliebene
