import AustrianLawLean.AVRAG.Konkurrenzklausel
import AustrianLawLean.AVRAG.Betriebsuebergang
import AustrianLawLean.AVRAG.Ausbildungskosten

/-!
# Fragen: AVRAG

Beispielfragen an die Module von AP 57. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AVRAG

/-! ## Konkurrenzklausel nach dem Arbeitsverhältnis -/

open AustrianLawLean.AVRAG.Konkurrenzklausel in
/-- **Frage:** Ich bin Kfz-Mechaniker (Arbeiter, kein Angestellter), habe vor einem Jahr als Volljähriger eine
    Konkurrenzklausel für sechs Monate in meiner Branche unterschrieben und verdiene im letzten Monat
    4 300 Euro brutto (ohne Sonderzahlungen). Bin ich nach dem Ausscheiden 2026 an die Klausel gebunden?
    **Antwort:** Nein, die Klausel ist unwirksam, weil das Entgelt des letzten Monats das Zwanzigfache der
    täglichen Höchstbeitragsgrundlage (2026: 20 mal 231 Euro, also 4 620 Euro) nicht übersteigt (§ 2c Abs 2
    AVRAG; für Angestellte gleich nach § 36 Abs 2 AngG). Ob die Klausel das Fortkommen unbillig erschwert (eine Wertung,
    im Beispiel `nein`), ist ohne Belang: Der feststehende Mangel schlägt auch eine offene Unbilligkeit. -/
theorem frage_konkurrenzklausel_unter_grenze :
    pruefe AustrianLawLean.ASVG.Beitragsgrundlage.hbgTag2026
      { grundlage := .avrag, minderjaehrigBeiAbschluss := false, dauerMonate := 6,
        imGeschaeftszweig := true, unbilligeErschwerung := .nein, entgeltLetzterMonat := 430000 }
      = .unwirksamEntgeltgrenze := by
  decide

open AustrianLawLean.AVRAG.Konkurrenzklausel in
/-- **Frage:** Im Arbeitsvertrag steht eine Konventionalstrafe von 30 000 Euro für den Verstoß gegen meine
    Konkurrenzklausel. Mein letztes Nettomonatsentgelt (ohne Sonderzahlungen) beträgt 3 000 Euro. Muss ich
    im Fall des Verstoßes 30 000 Euro zahlen?
    **Antwort:** Nein, die Strafe ist nur bis zum Sechsfachen des letzten Nettomonatsentgelts wirksam, also bis
    18 000 Euro (§ 2c Abs 5, § 37 Abs 3 AngG); das Gericht kann sie noch weiter mäßigen (§ 2e AVRAG, im Modell nicht
    gerechnet). -/
theorem frage_konventionalstrafe :
    wirksameStrafe 300000 3000000 = 1800000 := by
  decide

/-! ## Ausbildungskosten zurückzahlen -/

open AustrianLawLean.AVRAG.Ausbildungskosten in
/-- **Frage:** Mein Arbeitgeber hat mir ein Hochvolt-Zertifikat für 5 400 Euro bezahlt; ich habe vorher schriftlich
    mit Betrag unterschrieben, dass ich bei einem Austritt anteilig zurückzahle, und zwar aliquot über
    36 Monate nach Ende der Ausbildung. Ich kündige selbst, 12 Monate nach Ende der Ausbildung. Muss ich
    etwas zurückzahlen?
    **Antwort:** Ja, 3 600 Euro, nämlich die Kosten mal 24 von 36 Monaten (§ 2d Abs 2 und 3 AVRAG); das Modell
    rundet ab. -/
theorem frage_ausbildung_selbst_gekuendigt :
    rueckersatz
      { schriftlich := true, vorAusbildungMitHoehe := true, ausbildungskosten := true,
        minderjaehrig := false, zustimmungVertreter := false, aliquotVereinbart := true,
        bindungMonate := 36, besondererFall := false, kosten := 540000, freigestellt := false,
        fortgezahltesEntgelt := 0 } .kuendigungDurchAN 12 = .betrag 360000 := by
  decide

open AustrianLawLean.AVRAG.Ausbildungskosten in
/-- **Frage:** Dieselbe Vereinbarung (5 400 Euro, 36 Monate aliquot), aber mein Arbeitgeber kündigt mich nach
    12 Monaten ohne dass ich dazu Anlass gegeben hätte. Muss ich trotzdem zahlen?
    **Antwort:** Nein, bei einer Kündigung durch den Arbeitgeber besteht kein Anspruch auf
    Ausbildungskostenrückersatz, außer der Arbeitnehmer hat schuldhaft Anlass gegeben (§ 2d Abs 4 Z 5 AVRAG). -/
theorem frage_ausbildung_ag_kuendigt :
    rueckersatz
      { schriftlich := true, vorAusbildungMitHoehe := true, ausbildungskosten := true,
        minderjaehrig := false, zustimmungVertreter := false, aliquotVereinbart := true,
        bindungMonate := 36, besondererFall := false, kosten := 540000, freigestellt := false,
        fortgezahltesEntgelt := 0 } (.kuendigungDurchAG false) 12 = .keiner .endeSchliesstAus := by
  decide

/-! ## Betriebsübergang -/

open AustrianLawLean.AVRAG.Betriebsuebergang in
/-- **Frage:** Mein Arbeitgeber ist insolvent und der Betrieb wird im Konkursverfahren an einen neuen Inhaber
    verkauft. Geht mein Arbeitsverhältnis nach § 3 Abs 1 AVRAG automatisch auf den Käufer über?
    **Antwort:** Nein, § 3 Abs 1 AVRAG gilt im Konkursverfahren des Veräußerers nicht (§ 3 Abs 2); was
    stattdessen gilt, regelt § 3 nicht. -/
theorem frage_betriebsuebergang_im_konkurs :
    eintritt true .konkurs = .abs1GiltNicht := by
  decide

open AustrianLawLean.AVRAG.Betriebsuebergang in
/-- **Frage:** Der Erwerber meiner Firma übernimmt den Kollektivvertrag-Bestandschutz, lehnt aber meine
    betriebliche Pensionszusage ab. Ich erfahre das am 10. März 2027 und widerspreche am 20. März. Kann ich dem
    Übergang meines Arbeitsverhältnisses widersprechen?
    **Antwort:** Ja, wenn der Erwerber die betrieblichen Pensionszusagen nicht übernimmt, kann der Arbeitnehmer
    binnen eines Monats ab Ablehnung widersprechen (§ 3 Abs 4 AVRAG); sein Arbeitsverhältnis bleibt dann beim
    Veräußerer. -/
theorem frage_widerspruch_pensionszusage :
    widerspruchMoeglich (AustrianLawLean.Grundlagen.Fristende.argKalender) true false ⟨2027, 3, 10⟩ ⟨2027, 3, 20⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.AVRAG
