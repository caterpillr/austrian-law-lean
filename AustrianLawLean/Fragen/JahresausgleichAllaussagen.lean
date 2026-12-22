import AustrianLawLean.EStG.JahresausgleichAllaussagen

/-!
# Fragen: Jahresausgleich (§§ 72 bis 74 EStG 1988)

Beispielfragen an das Modul `EStG.JahresausgleichAllaussagen`. Die Antworten gelten im Modell (Fassung vom 20. Dezember 2026, Beträge in Schilling, wie im Text); sie sind keine Auskunft darüber, wie das
Finanzamt heute vorgeht. Die RIS-Dokumente der §§ 72, 73 und 74 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen). Jahreszahlen wie 2026 sind reine Rechenbeispiele. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JahresausgleichAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open EStG.Jahresausgleich EStG.JahresausgleichAllaussagen

/-- **Frage:** Ich habe im Jahr zwei Arbeitgeber gleichzeitig gehabt und zusammen genau 120 000 S verdient. Liegen die Voraussetzungen für einen Jahresausgleich von Amts wegen vor?
**Antwort:** Nein, nicht wegen der Summe (Abs 1 und Abs 4 sind hier nicht geprüft). § 72 Abs 3 Z 1 verlangt, dass die Summe 120 000 S „übersteigt“. Im Modell gilt das für jede Summe (Fälle, in denen nur Z 1 oder Z 2 in Betracht kommt):
von Amts wegen genau dann, wenn die Summe über 120 000 S liegt. Mit 120 001 S ja. -/
theorem frage_zwei_arbeitgeber_summe :
    (∀ f : Fall, f.freibetragsbescheidNichtInHoehe = false → f.absetzbetragZuUnrecht = false → f.gleichzeitigMehrere = true →
      (amtswegig f = true ↔ 120000 < f.summeEinkuenfteSchilling)) ∧
    amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120000 } = false ∧
    amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120001 } = true :=
  ⟨fun f h1 h2 h3 => amtswegig_grenze_genau f h1 h2 (Or.inl h3), by decide, by decide⟩

/-- **Frage:** Ich habe meinen Antrag auf Jahresausgleich für ein Jahr erst im Dezember des zweitfolgenden Jahres gestellt. Bin ich noch rechtzeitig?
**Antwort:** Ja, im Modell für jeden Tag bis einschließlich 31. Dezember des zweitfolgenden Kalenderjahres („bis zum Ende des zweitfolgenden Kalenderjahres“, § 72 Abs 2); ab 1. Jänner des dritten Folgejahres nein (ohne Verschiebung, siehe unten).
Fällt der 31. Dezember auf einen Sonntag (wie am 31. Dezember 2028 für das Jahr 2026), lässt der Text des EStG offen, ob die Frist erst am nächsten Werktag endet: Das Modell rechnet ohne Verschiebung
(`antragRechtzeitig`: Jänner 2029 zu spät) und führt die Lesart mit Verschiebung getrennt (`antragRechtzeitigW`: 1. und 2. Jänner 2029 `offen`). -/
theorem frage_antrag_zweitfolgendes_jahr :
    (∀ (kj : Nat) (d : Datum), d.monat ≤ 12 → d.tag ≤ 31 → (antragRechtzeitig kj d = true ↔ d.jahr ≤ kj + 2)) ∧
    antragRechtzeitig 2026 ⟨2028, 12, 31⟩ = true ∧ antragRechtzeitig 2026 ⟨2029, 1, 1⟩ = false ∧
    antragRechtzeitigW 2026 ⟨2029, 1, 1⟩ = .offen :=
  ⟨fun kj d hm ht => antragRechtzeitig_gdw_jahr kj d hm ht, by decide,
   (antragRechtzeitigW_beispiel_2026).2.2.2.2.2, (antragRechtzeitigW_beispiel_2026).2.2.1⟩

/-- **Frage:** Beim Jahresausgleich werden Werbungskosten durch das Finanzamt und Kirchenbeiträge durch den Arbeitgeber abgezogen. Macht es für den Betrag einen Unterschied, wer was abzieht?
**Antwort:** Nein, in der Rechenform des Modells nicht (wer abzieht, regelt der Text; es ändert die Summe nicht): Jeder Posten wird genau einer Stelle zugeordnet, und der Unterschiedsbetrag ist der Arbeitslohn abzüglich der Summe aller Posten, gleich welche Stelle sie abzieht (§ 73 Abs 2). Beispiel:
100 000 S Arbeitslohn, 3 000 S Werbungskosten und 500 S Kirchenbeiträge ergeben 96 500 S. -/
theorem frage_wer_kuerzt :
    (∀ (lohn : Nat) (l : List (Kuerzung × Nat)), unterschiedsbetrag lohn l = lohn - (l.map (·.2)).sum) ∧
    unterschiedsbetrag 100000 [(.werbungskosten, 3000), (.kirchenbeitraege, 500)] = 96500 :=
  ⟨unterschiedsbetrag_eq, by decide⟩

end AustrianLawLean.Fragen.JahresausgleichAllaussagen
