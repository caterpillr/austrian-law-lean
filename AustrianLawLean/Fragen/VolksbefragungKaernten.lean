import AustrianLawLean.KtnVolksbefragung.Anordnung
import AustrianLawLean.KtnVolksbefragung.Antrag
import AustrianLawLean.KtnVolksbefragung.Kosten

/-!
# Fragen: Landesvolksbefragung in Kärnten (K-VbefrG und Bauschbetrag-Verordnung)

Beispielfragen an die Module `KtnVolksbefragung.Anordnung`, `KtnVolksbefragung.Antrag` und `KtnVolksbefragung.Kosten`. Die Antworten gelten
im Modell, mit den dort genannten Lesarten (Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksbefragungKaernten

open AustrianLawLean.KtnVolksbefragung

/-- **Frage:** Ich sammle in Kärnten Unterschriften für eine Landesvolksbefragung. Zählt eine Bestätigung der Gemeinde vom 31. 12. 2025, wenn
    ich den Antrag im Mai 2027 einreiche?
    **Antwort:** Nein. Eine Bestätigung ist nur gültig, wenn sie nicht vor dem 1. Jänner des Vorjahres der Antragstellung erteilt wurde
    (§ 3 Abs 2 K-VbefrG); für einen Antrag 2027 ist das der 1. Jänner 2026. Eine Bestätigung vom 1. 1. 2026 zählt. -/
theorem frage_ktnvbefr_bestaetigung :
    Antrag.bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2025, 12, 31⟩ = false ∧
    Antrag.bestaetigungFruehestens ⟨2027, 5, 10⟩ ⟨2026, 1, 1⟩ = true := by
  decide

/-- **Frage:** Reichen in Kärnten 7 499 gültige Unterstützungserklärungen für den Antrag auf eine Landesvolksbefragung?
    **Antwort:** Nein, mindestens 7 500 sind nötig (§ 3 Abs 2 und 4 K-VbefrG); mit 7 500 reicht es. -/
theorem frage_ktnvbefr_zahl :
    Antrag.antragGenug 7499 = false ∧ Antrag.antragGenug 7500 = true := by
  decide

/-- **Frage:** Darf die Landesvolksbefragung in Kärnten an einem Sonntag stattfinden, an dem zugleich eine Gemeinderatswahl ist?
    **Antwort:** Nein. Der Abstimmungstag ist ein Sonntag oder Feiertag, aber nicht ein Tag mit einer Wahl in einen allgemeinen
    Vertretungskörper (§ 2 Abs 3 K-VbefrG). Ein Sonntag ohne Wahl reicht. -/
theorem frage_ktnvbefr_abstimmungstag :
    Anordnung.abstimmungstagZulaessig ⟨2027, 1, 3⟩ true = false ∧
    Anordnung.abstimmungstagZulaessig ⟨2027, 1, 3⟩ false = true := by
  decide

/-- **Frage:** Wie lange vor der Landesvolksbefragung in Kärnten muss die Verordnung spätestens kundgemacht sein?
    **Antwort:** Ja, wenn sie spätestens sechs Wochen vorher kundgemacht ist (§ 2 Abs 6 K-VbefrG), das sind 42 Tage. Bei einer Abstimmung am
    Mittwoch 10. 3. 2027 ist die Grenze der Mittwoch 27. 1. 2027: Am 27. 1. ist die Kundmachung rechtzeitig, am 28. 1. nicht. Fällt die Grenze
    auf einen Sonntag oder Feiertag, ist es bis zum vorangehenden Werktag rechtzeitig, danach offen bis zur Grenze und nach ihr nicht mehr. -/
theorem frage_ktnvbefr_kundmachung :
    Anordnung.kundmachungRechtzeitig ⟨2027, 1, 27⟩ ⟨2027, 3, 10⟩ = .ja ∧
    Anordnung.kundmachungRechtzeitig ⟨2027, 1, 28⟩ ⟨2027, 3, 10⟩ = .nein ∧
    Anordnung.kundmachungRechtzeitig ⟨2027, 1, 24⟩ ⟨2027, 3, 7⟩ = .offen := by
  decide

/-- **Frage:** Wie viel Geld bekommt eine Gemeinde in Kärnten für eine Landesvolksbefragung, wenn 30 000 Personen im Wählerverzeichnis stehen?
    **Antwort:** Offen. Nach der Verordnung sind es 1,50 Euro je Person, also 45 000 Euro. Ob das der ganze Kostenersatz ist oder nur der
    Drittelanteil des Landes (§ 18 Abs 2 K-VbefrG), sagt der Text nicht. -/
theorem frage_ktnvbefr_bauschbetrag :
    Kosten.bauschbetragCent 30000 = 4500000 := by
  decide

/-- **Frage:** Darf die Frage einer Landesvolksbefragung in Kärnten einen Zusatz wie „zum Schutz der Natur“ enthalten, der für die eine Seite spricht?
    **Antwort:** Nein. Die Frage darf keine wertende Beifügung haben (§ 2 Abs 2 K-VbefrG); der VfGH hat eine Verordnung aufgehoben, deren Frage
    nur den Naturschutz nannte (V218/2025, 9. 12. 2025). Das Modell gibt `nein`, wenn die Frage wertend ist. -/
theorem frage_ktnvbefr_wertung :
    Anordnung.verordnungPruefung { Anordnung.beispielVerordnung with frageOhneWertung := .nein } = .nein := by
  decide

end AustrianLawLean.Fragen.VolksbefragungKaernten
