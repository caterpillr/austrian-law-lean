import AustrianLawLean.SchBG.Anspruch
import AustrianLawLean.SchBG.Hoehe

/-!
# Fall 2.22: Das Internat und der Antrag im Jänner

## Sachverhalt

Eine Schülerin besucht im Schuljahr 2026/27 die 10. Schulstufe einer höheren Lehranstalt für wirtschaftliche
Berufe. Ihre Eltern wohnen 60 km vom Schulort entfernt; der tägliche Hin- und Rückweg ist nicht zumutbar, und in
einer näher gelegenen gleichartigen öffentlichen Schule bekam sie keinen Platz. Sie wohnt deshalb unter der Woche
im Schülerheim. Sie ist österreichische Staatsbürgerin, 15 Jahre alt, ordentliche Schülerin und hat kein eigenes
Einkommen. Die Eltern leben zusammen; ihre gemeinsame Bemessungsgrundlage nach § 12 Abs 9 und 10 SchBG (Einkommen
abzüglich Absetzbetrag für den jüngeren Bruder und Freibeträge) beträgt 20 000 Euro. Den Antrag auf Schul- und
Heimbeihilfe stellen die Eltern am 12. Jänner 2027.

Steht ihr Schul- und Heimbeihilfe zu? In welcher Höhe? Was hat der Antrag im Jänner gekostet? Und wie wäre es ein
Jahr früher, in der 9. Schulstufe, gewesen?

## Was der Fall zeigt

* **Beides dem Grunde nach (`fall_grund`):** In der 10. Schulstufe einer höheren Schule, auswärts aus einem Grund
  des § 11 Abs 1 Z 1, stehen Schul- und Heimbeihilfe dem Grunde nach zu (§§ 1a, 2, 9, 11), die
  Fahrtkostenbeihilfe folgt der Heimbeihilfe (§ 11a). Annahme: Die Wertung „Weg nicht zumutbar“ ist `ja`.
* **Höhe (`fall_hoehe`):** Die Grundbeträge betragen zusammen 1 895 + 2 315 = 4 210 Euro. Die zumutbare
  Unterhaltsleistung der Eltern bei 20 000 Euro ist 1 190,90 Euro (bis 18 212 Euro) plus 25 % von 1 788 Euro, also
  1 637,90 Euro. Weil beide Beihilfen zustehen, mindert sie den Grundbetrag voll (§ 12 Abs 1): 2 572,10 Euro,
  gerundet 2 572 Euro im Jahr.
* **Der Jänner kostet vier Zehntel (`fall_jaenner`):** Mit dem Antrag im Jänner gebühren nur die Monate Jänner bis
  Juni, sechs Zehntel: 1 543,20 Euro statt 2 572 Euro (§ 18 Abs 3). Ein Antrag bis 31. Dezember hätte die volle
  Beihilfe gebracht.
* **Ein Jahr früher nur Heimbeihilfe (`fall_neunte_schulstufe`):** In der 9. Schulstufe gibt es keine
  Schulbeihilfe; die Heimbeihilfe allein ist 2 315 Euro minus die Hälfte von 1 637,90 Euro, also 1 496,05 Euro,
  gerundet 1 496 Euro. Allein betrachtet ist die Schulbeihilfe in der 10. Schulstufe 1 076 Euro; zusammen mit der
  Heimbeihilfe ergibt sich 2 572 = 1 496 + 1 076 Euro.
* **Fahrtkostenbeihilfe:** In der 9. Schulstufe (nur Heimbeihilfe) 178 Euro. Bei beiden Beihilfen lässt das Modell
  sie offen (`none`), weil es den gemeinsamen Betrag nicht aufteilt (siehe Kopf von `SchBG/Hoehe.lean`).

## Verwendete Normen

§§ 1a, 2, 9, 11, 11a, 12, 18 Schülerbeihilfengesetz 1983; Schülerbeihilfen-Valorisierungsverordnung 2026.

## Nicht modelliert

Wie sich die Bemessungsgrundlage der Eltern aus ihren Einkommen ergibt (§§ 4 bis 6 und § 12 Abs 9 und 10 im
Einzelnen), ob das Unterrichtsjahr volle zehn Monate hat (§ 9 Abs 5, § 11 Abs 6), Verfahren und Auszahlung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Schulbeihilfe

open AustrianLawLean.SchBG

/-- Die Schülerin dem Grunde nach (10. Schulstufe). -/
def antrag (stufe : Nat) : Anspruch.Antrag :=
  { stellung := .oesterreicher, schulart := .mittlereOderHoehere, schulstufe := stufe,
    ordentlicherSchueler := true, auswaerts := Anspruch.auswaertsNachZ1 .ja false,
    alter := ⟨15 * 12, false, 0, 0⟩, beduerftig := true }

/-- Schul- und Heimbeihilfe samt Fahrtkostenbeihilfe stehen dem Grunde nach zu. -/
theorem fall_grund : Anspruch.grund (antrag 10) = ⟨.ja, .ja, .ja⟩ := by decide

/-- Die Höhe mit beiden Beihilfen: 2 572 Euro im Jahr. -/
theorem fall_hoehe :
    Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .beide 2000000) = .beihilfe 2572 := by decide +kernel

/-- Antrag im Jänner: sechs Zehntel, 1 543,20 Euro. -/
theorem fall_jaenner : Hoehe.gebuehrendCent 2572 (.imMonat 5) = 154320 ∧
    Hoehe.gebuehrendCent 2572 (.imMonat 4) = 257200 := by decide

/-- 9. Schulstufe: keine Schulbeihilfe, Heimbeihilfe 1 496 Euro, Fahrtkostenbeihilfe 178 Euro; die Schulbeihilfe
    allein wäre 1 076 Euro. -/
theorem fall_neunte_schulstufe :
    Anspruch.grund (antrag 9) = ⟨.nein, .ja, .ja⟩ ∧
    Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .heim 2000000) = .beihilfe 1496 ∧
    Hoehe.fahrtkostenbeihilfe Hoehe.betraege2026 (Hoehe.elternFall .heim 2000000) = some 178 ∧
    Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .schul 2000000) = .beihilfe 1076 := by decide +kernel

end AustrianLawLean.Faelle.Schulbeihilfe
