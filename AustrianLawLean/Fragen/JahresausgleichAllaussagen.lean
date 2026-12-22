import AustrianLawLean.EStG.JahresausgleichAllaussagen

/-!
# Fragen: Jahresausgleich (§§ 72 bis 74 EStG 1988)

Beispielfragen an das Modul `EStG.JahresausgleichAllaussagen`. Die Antworten gelten im Modell (Fassung vom 20. Dezember 2026, Beträge in Schilling, wie im Text); sie sind keine Auskunft darüber, wie das
Finanzamt heute vorgeht. Die RIS-Dokumente der §§ 72, 73 und 74 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen). Die Fragen betreffen Fälle aus den Jahren bis 1993. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JahresausgleichAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open EStG.Jahresausgleich EStG.JahresausgleichAllaussagen

/-- **Frage:** Ich hatte 1992 zwei Arbeitgeber gleichzeitig und zusammen genau 120 000 S verdient. Lagen die Voraussetzungen für einen Jahresausgleich von Amts wegen vor?
**Antwort:** Nein, nicht wegen der Summe; das ist altes Recht (Bezugszeitraum bis 31. 12. 1993), heute ist bei gleichzeitigen, gesondert versteuerten lohnsteuerpflichtigen Einkünften nach § 41 Abs 1 Z 2 EStG zu veranlagen.
§ 72 Abs 3 Z 1 verlangt, dass die Summe 120 000 S „übersteigt“. Im Modell gilt das für jede Summe (Fälle, in denen nur Z 1 oder Z 2 in Betracht kommt): von Amts wegen genau dann, wenn die Summe über
120 000 S liegt. Mit 120 001 S ja. Abs 1 und Abs 4 sind hier nicht geprüft. -/
theorem frage_zwei_arbeitgeber_summe :
    (∀ f : Fall, f.freibetragsbescheidNichtInHoehe = false → f.absetzbetragZuUnrecht = false → f.gleichzeitigMehrere = true →
      (amtswegig f = true ↔ 120000 < f.summeEinkuenfteSchilling)) ∧
    amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120000 } = false ∧
    amtswegig { leererFall with gleichzeitigMehrere := true, summeEinkuenfteSchilling := 120001 } = true :=
  ⟨fun f h1 h2 h3 => amtswegig_grenze_genau f h1 h2 (Or.inl h3), by decide, by decide⟩

/-- **Frage:** Ich habe meinen Antrag auf Jahresausgleich für 1993 erst im Dezember 1995 gestellt. War ich noch rechtzeitig?
**Antwort:** Ja, nach altem Recht (Bezugszeitraum bis 31. 12. 1993; heute gilt für die Antragsveranlagung § 41 Abs 2 EStG: fünf Jahre ab dem Ende des Veranlagungszeitraums).
Der Antrag konnte „bis zum Ende des zweitfolgenden Kalenderjahres“ gestellt werden (§ 72 Abs 2). Das Modell ist hier ohne Verschiebung gerechnet (bis 31. Dezember 1995); nach § 108 Abs 3 BAO rückt ein Fristende
an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag. Der 31. Dezember 1995 war ein Sonntag und der 1. Jänner 1996 ein Feiertag: Auch ein Antrag am 2. Jänner 1996
war danach noch rechtzeitig, obwohl `antragRechtzeitig` für diesen Tag nein ergibt. -/
theorem frage_antrag_zweitfolgendes_jahr :
    (∀ (kj : Nat) (d : Datum), d.monat ≤ 12 → d.tag ≤ 31 → (antragRechtzeitig kj d = true ↔ d.jahr ≤ kj + 2)) ∧
    antragRechtzeitig 1993 ⟨1995, 12, 31⟩ = true ∧ antragRechtzeitig 1993 ⟨1996, 1, 1⟩ = false :=
  ⟨fun kj d hm ht => antragRechtzeitig_gdw_jahr kj d hm ht, by decide, by decide⟩

end AustrianLawLean.Fragen.JahresausgleichAllaussagen
