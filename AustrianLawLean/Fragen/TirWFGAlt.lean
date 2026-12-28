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

/-- **Frage:** Ihre Wohnung in Tirol wurde 1985 mit Eigenmittelersatzdarlehen gefördert. Der Förderungskredit ist zurückgezahlt, das Darlehen noch nicht.
Bekommen Sie die Einwilligung zur Löschung des Veräußerungsverbotes?
**Antwort:** Nein, in Tirol erst, wenn auch das Darlehen ganz zurückgezahlt ist. Das gilt für Förderungen nach dem Wohnbauförderungsgesetz 1984 (§ 45 Abs 2). -/
theorem frage_loeschung_mit_emd :
    Altfoerderungen.loeschungAlt Altfoerderungen.heute2026 .wfg1984 true false Altfoerderungen.musterLoeschung = some .nein := by decide

/-- **Frage:** Ihre Förderung wurde 1980 nach dem Wohnbauförderungsgesetz 1968 in Tirol zugesichert. Gelten für die Kündigung des Kredits noch die alten Regeln?
**Antwort:** Ja, für die Gründe der Kündigung gilt in Tirol noch das frühere Recht. Für die Folgen, etwa die Zinsen nach der Kündigung, gilt das neue Gesetz. -/
theorem frage_altfoerderung_kuendigung :
    Altfoerderungen.regelQuelle Altfoerderungen.heute2026 .wfg1968 true .par23Abs1bis3 = some .frueher ∧
    Altfoerderungen.regelQuelle Altfoerderungen.heute2026 .wfg1968 true .par23Abs4bis6 = some .dieses := by decide

/-- **Frage:** Sie haben in Tirol eine alte Förderung nach dem Wohnbauförderungsgesetz 1984. Richtet sich Ihre Wohnbeihilfe noch nach dem alten Gesetz?
**Antwort:** Nein, in Tirol gilt dafür § 11 des Gesetzes von 1991. -/
theorem frage_altfoerderung_wohnbeihilfe :
    Altfoerderungen.regelQuelle Altfoerderungen.heute2026 .wfg1984 true .wohnbeihilfe = some .dieses := by decide

/-- **Frage:** Sie wollen in Tirol ein Eigenheim errichten. Ihr variabler Kredit ist im Grundbuch gesichert und läuft 15 Jahre. Reicht diese Laufzeit für die Förderung?
**Antwort:** Ja, als natürliche Person genügen in Tirol 10 Jahre. Auch die übrigen Bedingungen müssen stimmen, etwa der Zinssatz. -/
theorem frage_kreditlaufzeit :
    Kreditbedingungen.kreditZulaessig Kreditbedingungen.heute2026
      { Kreditbedingungen.musterKredit with art := .sonstig 3500 2100, laufzeitMonate := 180, zehnJahreGenuegen := true,
                                            errichtungEigentumswohnungen := false } = some true := by decide

/-- **Frage:** Ihr variabler Kredit einer gewöhnlichen Bank kostet 4,100 % Sollzinsen, der Euribor steht bei 2,100 %. Ist er für die Tiroler Förderung geeignet?
**Antwort:** Nein, in Tirol sind höchstens 3,850 % erlaubt. Das sind 1,75 Prozentpunkte über dem Euribor. -/
theorem frage_sollzins :
    Kreditbedingungen.kreditZulaessig Kreditbedingungen.heute2026
      { Kreditbedingungen.musterKredit with art := .sonstig 4100 2100 } = some false := by decide

/-- **Frage:** Sie wollen die Sanierung Ihres Hauses in Tirol fördern lassen. Die Baubewilligung ist genau 20 Jahre alt. Geht das?
**Antwort:** Nein, in Tirol muss die Baubewilligung länger als 20 Jahre zurückliegen. Für einzelne Maßnahmen gibt es Ausnahmen. -/
theorem frage_sanierung_zwanzig_jahre :
    Kreditbedingungen.sanierungBedingungen Kreditbedingungen.heute2026
      { Kreditbedingungen.musterSanierung with baubewilligtAm := ⟨2006, 5, 4⟩, ansuchenAm := ⟨2026, 5, 4⟩ } = some .nein := by decide

/-- **Frage:** Darf das Land Tirol aus seiner Bürgschaft genau sechs Monate nach der Vollstreckbarkeit zahlen?
**Antwort:** Nein, in Tirol müssen die sechs Monate verstrichen sein. Gezahlt werden kann also erst ab dem Tag danach. Endet die Frist an einem freien Tag, ist das erst nach dem nächsten Werktag sicher. -/
theorem frage_buergschaft_sechs_monate :
    Buergschaft.zahlungNachBedingung AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 9, 10⟩ Buergschaft.musterVerlangen = some .nein := by decide

/-- **Frage:** Sie verlangen heute Zahlung aus der Bürgschaft des Landes Tirol für eine Rate, die vor mehr als drei Jahren fällig war. Ist sie gedeckt?
**Antwort:** Nein, in Tirol deckt die Bürgschaft Rückstände nur bis zu drei Jahre vor der Geltendmachung. -/
theorem frage_buergschaft_alte_rate :
    Buergschaft.rueckstandGedeckt AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2023, 3, 9⟩ ⟨2026, 5, 7⟩ = some .nein := by decide

/-- **Frage:** Der Vorsitzende des Fachausschusses der Tiroler Wohnbauförderung ist krank. Kann der Ausschuss in einer Sitzung mit allen anderen Mitgliedern beschließen?
**Antwort:** Nein, der Wortlaut des § 42 Abs 5 nennt in Tirol keinen Stellvertreter. Der Weg über einen Umlaufbeschluss bleibt möglich. -/
theorem frage_fachausschuss :
    Gremien.beschlussfaehig Gremien.sitzung2026 .fachausschuss ⟨true, false, true, 9⟩ = some false := by decide

/-- **Frage:** Drei Mitglieder des Tiroler Wohnbauförderungsbeirats verlangen eine Sitzung. Muss der Vorsitzende sie binnen zwei Wochen einberufen?
**Antwort:** Ja, in Tirol muss er das. -/
theorem frage_beirat_einberufung :
    Gremien.einberufungAufVerlangen Gremien.sitzung2026 .beirat false 3 = some true := by decide

end AustrianLawLean.Fragen.TirWFGAlt
