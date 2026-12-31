import AustrianLawLean.KtnWBHG.Beihilfe
import AustrianLawLean.OoeWBVO.Beihilfe

/-!
# Fragen: Wohnbeihilfe in Kärnten und Oberösterreich (K-WBHG und Oö. Wohnbeihilfen-Verordnung 2012)

Beispielfragen an die Module `KtnWBHG.Beihilfe` und `OoeWBVO.Beihilfe`. Die Annahmen stehen im Hinweis unten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbeihilfeKaernten

open AustrianLawLean.KtnWBHG.Beihilfe AustrianLawLean.OoeWBVO.Beihilfe AustrianLawLean.Grundlagen

/-! ## Hinweis

Die Antworten nennen nur die Höhe und gelten, wenn Sie die übrigen Voraussetzungen erfüllen (zum Beispiel Staatsbürgerschaft,
Hauptmietvertrag, dauerndes Wohnen und Einkommensnachweis). In Kärnten ist maßgeblich, für welchen Monat die Beihilfe gezahlt
wird: Ab Jänner 2027 gelten neue Werte, auch für schon laufende Beihilfen. In Oberösterreich ist maßgeblich, wann Ihr
Bewilligungszeitraum beginnt: Beginnt er 2026, bleibt es bei den alten Werten. In Oberösterreich ist angenommen, dass Sie selbst
oder Partner oder Kind im Haushalt über der Geringfügigkeitsgrenze verdienen, dass Sie keine halbe Beihilfe als Studierende oder
Schüler bekommen und dass die Wohnung nicht als neu vermietet zählt. Für 2028 und später gibt es noch keine Antwort.
-/

/-- **Frage:** Ich wohne allein in Kärnten in einer Mietwohnung mit 45 m², zahle 400 Euro Miete und 100 Euro Betriebskosten und habe
1.000 Euro im Monat. Bekomme ich Wohnbeihilfe?
**Antwort:** Ja, 325 Euro im Monat für 2026 und 350 Euro im Monat ab Jänner 2027 (K-WBHG § 6). Ihr Einkommen ist so niedrig, dass
nichts davon zumutbar ist; kleinere Wohnungen zählen wie eine mit 50 m². Der Mietzins liegt unter 11,66 Euro je m². -/
theorem frage_ktn_allein_1000 :
    wohnbeihilfe ⟨2026, 1, 1⟩ musterAllein = .leistung 325 ∧ wohnbeihilfe ⟨2027, 1, 1⟩ musterAllein = .leistung 350 := by
  decide +kernel

/-- **Frage:** Ich wohne allein in Kärnten mit 50 m², zahle 400 Euro Miete und 100 Euro Betriebskosten und verdiene 2.000 Euro im
Monat. Bekomme ich Wohnbeihilfe?
**Antwort:** Nein, weder für 2026 noch ab 2027. Zumutbar sind 475,60 Euro (2026) beziehungsweise 449,60 Euro (2027), mehr als die
förderfähigen 325 beziehungsweise 350 Euro. Es wird daher nichts geleistet (K-WBHG §§ 6 und 9 Abs 7). -/
theorem frage_ktn_allein_2000 :
    wohnbeihilfe ⟨2026, 1, 1⟩ { musterAllein with flaeche := 50, einkommen := 2000 } = .unterFuenfEuro ∧
    wohnbeihilfe ⟨2027, 1, 1⟩ { musterAllein with flaeche := 50, einkommen := 2000 } = .unterFuenfEuro := by
  decide +kernel

/-- **Frage:** Ich wohne allein in Oberösterreich mit 40 m², zahle 450 Euro Miete und habe ein Jahreseinkommen von 24.000 Euro. Bekomme
ich Wohnbeihilfe?
**Antwort:** Nein, weder mit Beginn 2026 noch mit Beginn 2027. Ihr zumutbarer Wohnungsaufwand (484,80 Euro, mit Beginn 2027 461,60 Euro)
ist höher als der anrechenbare (148 Euro: 40 m² mal 3,70 Euro, Oö. Wohnbeihilfen-Verordnung §§ 3 und 4). -/
theorem frage_ooe_allein_24000 :
    hoehe ⟨2026, 1, 1⟩ .offen musterHaushalt musterWohnung = .unterSiebenEuro ∧
    hoehe ⟨2027, 1, 1⟩ .offen musterHaushalt musterWohnung = .unterSiebenEuro := by
  decide +kernel

/-- **Frage:** Ich wohne allein in Oberösterreich mit 45 m² für 600 Euro und verdiene 12.000 Euro im Jahr, ohne Eigenpension.
Bekomme ich Wohnbeihilfe?
**Antwort:** Ja, mindestens 166,50 Euro im Monat (45 m² mal 3,70 Euro), mit Beginn 2026 oder 2027. Ob es mehr ist, ist offen: Der
Text sagt nicht, ob der zumutbare Wohnungsaufwand bei so niedrigem Einkommen null ist oder unter null sinkt (Oö.
Wohnbeihilfen-Verordnung § 4 Abs 1). Mit Beginn 2026 sind es höchstens 300 Euro, ab 2027 nennt die Verordnung keine Obergrenze. -/
theorem frage_ooe_allein_12000_offen :
    hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with jahreseinkommen := 12000 } { musterWohnung with flaeche := 45, aufwand := 600 }
      = .mindestens (16650 / 100) ∧
    hoehe ⟨2027, 1, 1⟩ .offen { musterHaushalt with jahreseinkommen := 12000 } { musterWohnung with flaeche := 45, aufwand := 600 }
      = .mindestens (16650 / 100) := by
  decide +kernel

/-- **Frage:** Ich wohne mit meinem Partner und einem Kind in Oberösterreich, 80 m², zahle 1.000 Euro Miete und wir haben
36.000 Euro im Jahr. Bekomme ich Wohnbeihilfe?
**Antwort:** Ja, etwa 68,70 Euro im Monat, wenn Ihr Bewilligungszeitraum 2026 beginnt, und 127,80 Euro, wenn er 2027 beginnt
(Oö. Wohnbeihilfen-Verordnung §§ 3 und 4). Gerechnet ist ein Haushalt mit drei Personen. -/
theorem frage_ooe_dreipersonen_36000 :
    hoehe ⟨2026, 1, 1⟩ .offen { musterHaushalt with personen := 3, jahreseinkommen := 36000 }
      { musterWohnung with flaeche := 80, aufwand := 1000 } = .leistung (6870 / 100) ∧
    hoehe ⟨2027, 1, 1⟩ .offen { musterHaushalt with personen := 3, jahreseinkommen := 36000 }
      { musterWohnung with flaeche := 80, aufwand := 1000 } = .leistung (12780 / 100) := by
  decide +kernel

end AustrianLawLean.Fragen.WohnbeihilfeKaernten
