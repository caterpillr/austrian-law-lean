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

/-- **Frage:** Sie haben mit dem Verstorbenen nur zusammengelebt, ohne verheiratet oder eingetragene Partner zu sein, und er ist an seiner anerkannten
Kriegsverletzung gestorben. Bekommen Sie eine Witwenrente? **Antwort:** Nein. Witwe ist nur, wer beim Tod in aufrechter Ehe
lebte; eingetragene Partner sind gleichgestellt (§§ 34 und 111 Abs 2 KOVG, VwGH 91/09/0178). -/
theorem frage_lebensgefaehrtin :
    Witwenrente.anspruch ⟨2026, 12, 26⟩ true { Witwenrente.musterEhe with stellung := .lebensgefaehrtin } = some .nein := by
  decide

/-- **Frage:** Sie haben erst nach der Verwundung geheiratet, und Ihr Mann starb neun Monate nach der Hochzeit; ein Kind haben
Sie nicht und früher waren Sie nicht miteinander verheiratet. Gibt es Witwenrente? **Antwort:** Nein, die Ehe hätte ein Jahr
dauern müssen (§ 37 Abs 2 Z 2 KOVG). -/
theorem frage_kurze_ehe :
    Witwenrente.anspruch ⟨2026, 12, 26⟩ true
      { Witwenrente.musterSpaet with heirat := ⟨2025, 6, 1⟩, tod := ⟨2026, 3, 1⟩ } = some .nein := by
  decide

/-- **Frage:** Verlieren Sie die Witwenrente, wenn Sie wieder heiraten? **Antwort:** Ja, und Sie bekommen dafür einmal das
35fache der Grundrente dieses Monats, außer der neue Ehepartner ist schwerbeschädigt: Dann bleibt die Rente (§ 38 Abs 1 und
3 KOVG). -/
theorem frage_wiederheirat :
    Witwenrente.heirat ⟨2026, 1, 1⟩ 16520 false = some (.abfertigung (35 * 16520)) ∧
    Witwenrente.heirat ⟨2026, 1, 1⟩ 16520 true = some .bleibtOhneZulage := by
  decide

/-- **Frage:** Ihre Tochter studiert ernsthaft und wurde 18. Läuft die Waisenrente von allein weiter? **Antwort:** Nein, nur
auf Antrag (§ 41 Abs 1 KOVG; bei Ausbildung längstens bis 27). -/
theorem frage_waise_studium :
    Waisenrente.anspruch ⟨2026, 5, 15⟩ true { Waisenrente.musterWaise with ausbildung := true } = some false ∧
    Waisenrente.anspruch ⟨2026, 5, 15⟩ true { Waisenrente.musterWaise with ausbildung := true, antrag := true } = some true := by
  decide

/-- **Frage:** Ihr Kind, für dessen Verlust Sie Elternrente bekämen, ist gestorben. Sie sind 62 und Vater. Müssen Sie noch
beweisen, dass Sie nicht arbeiten können? **Antwort:** Nein, beim Vater ab 60 (bei der Mutter ab 55) entfällt die Prüfung
(§ 45 Abs 2 KOVG). Bedürftig müssen Sie trotzdem sein. -/
theorem frage_arbeitsfaehigkeit :
    Elternrente.pruefungEntfaellt ⟨1964, 1, 1⟩ ⟨2026, 12, 26⟩ true = true := by
  decide

/-- **Frage:** Gibt es nach dem Tod eines Kriegsbeschädigten im Jahr 2026 noch ein Sterbegeld? **Antwort:** Nein, wenn jemand
die Zahlung für das Sterbevierteljahr bekommt (§ 113k KOVG). Bekommt sie niemand, ist es offen. -/
theorem frage_sterbegeld :
    Sterbefall.sterbegeld ⟨2026, 1, 1⟩ .beschaedigterFolge 0 true = some .entfaellt ∧
    Sterbefall.sterbegeld ⟨2026, 1, 1⟩ .beschaedigterFolge 0 false = some .offen := by
  decide

/-- **Frage:** Ein Angehöriger ist vor dem Ausbezahlen einer fälligen Leistung gestorben. Bekommt sie zuerst der Ehepartner?
**Antwort:** Ja, wenn er beim Tod unterhaltsberechtigt, unterhaltspflichtig oder im gemeinsamen Haushalt war
(§ 48a Abs 1 KOVG). -/
theorem frage_nachfolge :
    Sterbefall.bezugsberechtigt [(.leiblichesKind, true), (.ehegatte, true)] = some (.ehegatte, 1) := by
  decide

/-- **Frage:** Ihr Mann starb am 15. März 2025 und Sie beantragen die Witwenrente erst im April 2026. Zahlt man rückwirkend
ab dem Todesmonat? **Antwort:** Nein, erst ab dem Monat nach dem Antrag, weil mehr als ein Jahr vergangen ist (§ 51 Abs 2
KOVG). -/
theorem frage_spaeter_antrag :
    Leistungsbeginn.beginnHinterbliebene ⟨2025, 3, 15⟩ ⟨2026, 4, 10⟩ = some (.ab ⟨2026, 5, 1⟩) := by
  decide +kernel

/-- **Frage:** Wird eine Rente, die wegen Freiheitsstrafe ruht, ab dem Monat nach dem Antritt der Strafe nicht mehr gezahlt?
**Antwort:** Ja, wenn die Strafe länger als einen Monat dauert; ab dem Monat der Entlassung wird wieder gezahlt. Die
ruhende Grundrente kann aber an bedürftige Angehörige ausgezahlt werden (§ 61 KOVG).
-/
theorem frage_ruhen :
    Leistungsbeginn.ruht (.freiheitsstrafe true) = true ∧ Leistungsbeginn.ruhtAb ⟨2026, 3, 20⟩ = ⟨2026, 4, 1⟩ ∧
    Leistungsbeginn.wiederAb ⟨2026, 9, 20⟩ = ⟨2026, 9, 1⟩ := by
  decide

/-- **Frage:** Sie haben zu viel Rente bekommen, ohne es zu merken und ohne Verschulden. Müssen Sie sie zurückzahlen?
**Antwort:** Nein, wenn Sie die Leistung in gutem Glauben empfangen und Ihre Anzeigepflicht nicht verletzt haben
(§ 54 Abs 1 KOVG, VwGH 92/09/0117). -/
theorem frage_guter_glaube :
    Leistungsbeginn.rueckersatz ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ false true = some .nein := by
  decide

end AustrianLawLean.Fragen.KriegsopferHinterbliebene
