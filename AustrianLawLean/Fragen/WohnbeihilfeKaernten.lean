import AustrianLawLean.KtnWBHG.Beihilfe
import AustrianLawLean.OoeWBVO.Beihilfe

/-!
# Fragen: Wohnbeihilfe in Kärnten und Oberösterreich (K-WBHG und Oö. Wohnbeihilfen-Verordnung 2012)

Beispielfragen an die Module `KtnWBHG.Beihilfe` und `OoeWBVO.Beihilfe`. Die Antworten gelten für Bewilligungen, die im Jahr 2026
beginnen. Geprüft ist nur die Höhe (in Oberösterreich dazu das Mindesteinkommen als Annahme: Jemand im Haushalt verdient über
der Geringfügigkeitsgrenze; Sie sind nicht Studentin, Student, Schülerin oder Schüler mit nur halber Wohnbeihilfe); ob Sie die übrigen Voraussetzungen erfüllen (Staatsbürgerschaft, Hauptmietverhältnis,
Wohnbedürfnis, Einkommensnachweis), ist nicht geprüft. Die Beträge werden jedes Jahr angepasst: Die Antworten für Kärnten gelten für Monate
bis Dezember 2026, ab 1. Jänner 2027 wird neu bemessen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbeihilfeKaernten

open AustrianLawLean.KtnWBHG.Beihilfe AustrianLawLean.OoeWBVO.Beihilfe AustrianLawLean.Grundlagen

/-- **Frage:** Ich wohne allein in Kärnten in einer Mietwohnung mit 45 m², zahle 400 Euro Miete und 100 Euro Betriebskosten und habe
1.000 Euro im Monat. Bekomme ich Wohnbeihilfe?
**Antwort:** Ja, 325 Euro im Monat, wenn Sie die übrigen Voraussetzungen erfüllen (K-WBHG § 6). Ihr Einkommen ist so niedrig, dass
nichts davon zumutbar ist; gerechnet wird mit 50 m², weil kleinere Wohnungen wie eine mit 50 m² zählen. Der Mietzins liegt unter 11,66 Euro je m². -/
theorem frage_ktn_allein_1000 :
    wohnbeihilfe ⟨2026, 1, 1⟩
      { personen := 1, kinderUndBehinderte := 0, flaeche := 45, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
        einkommen := 1000 } = .leistung 325 := by
  decide +kernel

/-- **Frage:** Ich wohne allein in Kärnten mit 50 m², zahle 400 Euro Miete und 100 Euro Betriebskosten und verdiene 2.000 Euro im
Monat. Bekomme ich Wohnbeihilfe?
**Antwort:** Nein. Von Ihrem Einkommen gelten 475,60 Euro als zumutbar für Wohnung und Betriebskosten; dann bleibt weniger als 5 Euro
übrig, also wird nichts geleistet (K-WBHG §§ 6 und 9 Abs 7). -/
theorem frage_ktn_allein_2000 :
    wohnbeihilfe ⟨2026, 1, 1⟩
      { personen := 1, kinderUndBehinderte := 0, flaeche := 50, wohnkosten := 400, betriebskosten := 100, zuschuesse := 0,
        einkommen := 2000 } = .unterFuenfEuro := by
  decide +kernel

/-- **Frage:** Ich wohne allein in Oberösterreich mit 40 m², zahle 450 Euro Miete und habe ein Jahreseinkommen von 24.000 Euro. Bekomme
ich Wohnbeihilfe?
**Antwort:** Nein. Ihr zumutbarer Wohnungsaufwand (484,80 Euro) ist höher als der anrechenbare (148 Euro: 40 m² mal 3,70 Euro, Oö.
Wohnbeihilfen-Verordnung §§ 3 und 4). Daran scheitert die Förderung. -/
theorem frage_ooe_allein_24000 :
    hoehe ⟨2026, 1, 1⟩ .offen
      { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 24000, eigenpension := false, mindesteinkommen := true }
      { flaeche := 40, aufwand := 450, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .unterSiebenEuro := by
  decide +kernel

/-- **Frage:** Ich wohne allein in Oberösterreich und verdiene 12.000 Euro im Jahr. Bekomme ich Wohnbeihilfe?
**Antwort:** Das ist offen. Die Rechnung (45 m², 600 Euro, keine Eigenpension, keine Neuvermietung) hängt davon ab. Der Verordnungstext sagt nicht, ob der zumutbare Wohnungsaufwand bei so niedrigem Einkommen null ist
oder unter null sinkt (Oö. Wohnbeihilfen-Verordnung § 4 Abs 1). Bei null bekämen Sie 166,50 Euro im Monat (45 m² mal 3,70 Euro), sonst
den Höchstbetrag von 300 Euro. -/
theorem frage_ooe_allein_12000_offen :
    hoehe ⟨2026, 1, 1⟩ .offen
      { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
      { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .nichtGeregelt ∧
    hoehe ⟨2026, 1, 1⟩ .ja
      { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
      { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .leistung (16650 / 100) ∧
    hoehe ⟨2026, 1, 1⟩ .nein
      { personen := 1, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 12000, eigenpension := false, mindesteinkommen := true }
      { flaeche := 45, aufwand := 600, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .leistung 300 := by
  decide +kernel

/-- **Frage:** Ich wohne mit meinem Partner und einem Kind in Oberösterreich, 80 m², zahle 1.000 Euro Miete und wir haben
36.000 Euro im Jahr. Bekomme ich Wohnbeihilfe?
**Antwort:** Ja, etwa 68,70 Euro im Monat, wenn Sie die übrigen Voraussetzungen erfüllen. Es handelt sich um keine Neuvermietung. Gerechnet ist ein Haushalt mit drei Personen
(Oö. Wohnbeihilfen-Verordnung §§ 3 und 4). -/
theorem frage_ooe_dreipersonen_36000 :
    hoehe ⟨2026, 1, 1⟩ .offen
      { personen := 3, erheblichBehinderteKinder := 0, erwerbsgemindert := 0, jahreseinkommen := 36000, eigenpension := false, mindesteinkommen := true }
      { flaeche := 80, aufwand := 1000, neuvermietung := false, gemeinnuetzig := false, neuvermietungAb2023 := false } = .leistung (6870 / 100) := by
  decide +kernel

end AustrianLawLean.Fragen.WohnbeihilfeKaernten
