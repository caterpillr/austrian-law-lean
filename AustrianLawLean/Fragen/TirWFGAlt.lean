import AustrianLawLean.TirWFG.Altfoerderungen
import AustrianLawLean.TirWFG.Kreditbedingungen
import AustrianLawLean.TirWFG.Buergschaft
import AustrianLawLean.TirWFG.Gremien

/-!
# Fragen zur Tiroler Wohnbauförderung: Altförderungen, Kredit, Bürgschaft, Beirat

Tiroler Wohnbauförderungsgesetz 1991 in der Fassung vom 28. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirWFGAlt

open AustrianLawLean.TirWFG
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Meine Wohnung wurde 1985 gefördert, mit Eigenmittelersatzdarlehen. Der Förderungskredit ist zurückgezahlt, das Darlehen noch nicht.
    Bekomme ich in Tirol die Einwilligung zur Löschung des Veräußerungsverbotes? **Nein** (Förderung nach dem Wohnbauförderungsgesetz 1984;
    § 45 Abs 2). -/
theorem frage_loeschung_mit_emd :
    Altfoerderungen.loeschungAlt Altfoerderungen.heute2026 .wfg1984 true false Altfoerderungen.musterLoeschung = some .nein := by decide

/-- Gelten für eine 1980 in Tirol nach dem Wohnbauförderungsgesetz 1968 zugesicherte Förderung heute noch die alten Regeln über die
    Kündigung des Kredits? **Ja**, für die Kündigungsgründe (Abs 1 bis 3 des § 23): Sie stehen nicht in der Liste des § 45 Abs 9. Für die Abs 4 bis 6
    des § 23 (etwa Zinsen nach der Kündigung) gilt dagegen das neue Gesetz. -/
theorem frage_altfoerderung_kuendigung :
    Altfoerderungen.regelQuelle Altfoerderungen.heute2026 .wfg1968 true .par23Abs1bis3 = some .frueher ∧
    Altfoerderungen.regelQuelle Altfoerderungen.heute2026 .wfg1968 true .par23Abs4bis6 = some .dieses := by decide

/-- Gilt in Tirol für meine alte Förderung die Wohnbeihilfe nach dem alten Gesetz? **Nein**: An ihre Stelle tritt § 11 des Gesetzes 1991
    (Förderung nach dem Wohnbauförderungsgesetz 1984, § 45 Abs 1). -/
theorem frage_altfoerderung_wohnbeihilfe :
    Altfoerderungen.regelQuelle Altfoerderungen.heute2026 .wfg1984 true .wohnbeihilfe = some .dieses := by decide

/-- Ich will in Tirol ein Eigenheim errichten; mein variabler, hypothekarisch gesicherter Kredit hat 15 Jahre
    Laufzeit. Erfüllt er die Kreditbedingung des § 6 Abs 5? **Ja**, als natürliche Person genügen 10 Jahre (angenommen: Euribor 2,100 %, Sollzins 3,500 %, dekursive Zinsen, vereinbarte Anpassung). -/
theorem frage_kreditlaufzeit :
    Kreditbedingungen.kreditZulaessig Kreditbedingungen.heute2026
      { Kreditbedingungen.musterKredit with art := .sonstig 3500 2100, laufzeitMonate := 180, zehnJahreGenuegen := true,
                                            errichtungEigentumswohnungen := false } = some true := by decide

/-- Ich habe 4,100 % Sollzins bei einem variablen, hypothekarisch gesicherten Kredit einer gewöhnlichen Bank (keine Bausparkasse, nicht die Wohnbauinvestitionsbank), der Euribor steht bei 2,100 %. Ist der Kredit für die Tiroler Förderung
    geeignet? **Nein**: Höchstens 3,850 % (1,75 Prozentpunkte über dem Euribor). -/
theorem frage_sollzins :
    Kreditbedingungen.kreditZulaessig Kreditbedingungen.heute2026
      { Kreditbedingungen.musterKredit with art := .sonstig 4100 2100 } = some false := by decide

/-- Die Sanierung meines Hauses in Tirol soll gefördert werden; die Baubewilligung ist genau 20 Jahre alt. Geht das? **Nein**, sie muss länger als
    20 Jahre zurückliegen (angenommen: keine der ausgenommenen Maßnahmen). -/
theorem frage_sanierung_zwanzig_jahre :
    Kreditbedingungen.sanierungBedingungen Kreditbedingungen.heute2026
      { Kreditbedingungen.musterSanierung with baubewilligtAm := ⟨2006, 5, 4⟩, ansuchenAm := ⟨2026, 5, 4⟩ } = some .nein := by decide

/-- Darf das Land Tirol aus seiner Bürgschaft schon sechs Monate genau nach der Vollstreckbarkeit zahlen? **Nein**: Die sechs Monate
    müssen verstrichen sein; ab dem Tag danach (angenommen: Titel und Bedingungen der Bürgschaftserklärung erfüllt). -/
theorem frage_buergschaft_sechs_monate :
    Buergschaft.zahlungNachBedingung ⟨2026, 9, 10⟩ Buergschaft.musterVerlangen = some .nein := by decide

/-- Deckt die Bürgschaft des Landes Tirol eine Rate, die vor mehr als drei Jahren fällig war, wenn der Anspruch erst heute erhoben wird?
    **Nein** (§ 12 Abs 2; angenommen: fällig am 9. März 2023, erhoben am 7. Mai 2026). -/
theorem frage_buergschaft_alte_rate :
    Buergschaft.rueckstandGedeckt AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2023, 3, 9⟩ ⟨2026, 5, 7⟩ = some .nein := by decide

/-- Der Vorsitzende des Fachausschusses der Tiroler Wohnbauförderung ist krank. Kann der Ausschuß in einer Sitzung mit allen anderen
    Mitgliedern beschließen? **Nein** nach dem Wortlaut des § 42 Abs 5, der keinen Stellvertreter nennt (angenommen: alle eingeladen).
    Der Umlaufweg (§ 42 Abs 7) ist davon nicht erfasst. -/
theorem frage_fachausschuss :
    Gremien.beschlussfaehig Gremien.sitzung2026 .fachausschuss ⟨true, false, true, 9⟩ = some false := by decide

/-- Drei Mitglieder des Tiroler Wohnbauförderungsbeirats verlangen eine Sitzung. Muss der Vorsitzende binnen zwei Wochen einberufen? **Ja**. -/
theorem frage_beirat_einberufung :
    Gremien.einberufungAufVerlangen Gremien.sitzung2026 .beirat false 3 = some true := by decide

end AustrianLawLean.Fragen.TirWFGAlt
