import AustrianLawLean.SchBG.Anspruch
import AustrianLawLean.SchBG.Hoehe

/-!
# Fall: Das Internat und der Antrag im Jänner (fiktiv)

## Sachverhalt

Eine Schülerin besucht im Schuljahr 2026/27 die 10. Schulstufe einer höheren Lehranstalt für wirtschaftliche
Berufe. Ihre Eltern wohnen 60 km vom Schulort entfernt; der tägliche Hin- und Rückweg ist nicht zumutbar, und in
einer näher gelegenen gleichartigen öffentlichen Schule bekam sie keinen Platz. Sie wohnt deshalb unter der Woche
im Schülerheim. Sie ist österreichische Staatsbürgerin, 15 Jahre alt, ordentliche Schülerin und hat kein eigenes
Einkommen. Die Eltern leben zusammen; ihre gemeinsame Bemessungsgrundlage nach § 12 Abs 9 und 10 SchBG (Einkommen
abzüglich Absetzbetrag für den jüngeren Bruder und Freibeträge) beträgt 20 000 Euro. Den Antrag auf Schul- und
Heimbeihilfe stellen die Eltern am 12. Jänner 2027.

Steht ihr Schul- und Heimbeihilfe zu? In welcher Höhe? Was hat der Antrag im Jänner gekostet? Und wie war es ein
Jahr früher, im Schuljahr 2025/26 in der 9. Schulstufe, wenn die Bemessungsgrundlage der Eltern damals ebenfalls
20 000 Euro betrug?

## Was der Fall zeigt

* **Beides dem Grunde nach (`fall_grund`):** In der 10. Schulstufe einer höheren Schule, auswärts aus einem Grund
  des § 11 Abs 1 Z 1, stehen Schul- und Heimbeihilfe dem Grunde nach zu (§§ 1a, 2, 9, 11), die
  Fahrtkostenbeihilfe folgt der Heimbeihilfe (§ 11a). Annahme: Die Wertung „Weg nicht zumutbar“ ist `ja`; die
  Bedürftigkeit folgt aus der Rechnung (`Anspruch.beduerftigNachRechnung`).
* **Höhe hängt an einer offenen Lesart (`fall_hoehe`, `fall_hoehe_jeVoll`):** Die zumutbare Unterhaltsleistung der
  Eltern bei 20 000 Euro ist 1 190,90 Euro (bis 18 212 Euro) plus 25 % von 1 788 Euro, also 1 637,90 Euro. Wie sie
  die beiden Grundbeträge mindert, wenn beide Beihilfen zustehen, sagt § 12 Abs 1 nicht ausdrücklich (siehe
  `SchBG/Hoehe.lean`, Annahme 1). Nach der Hauptlesart des Moduls (`jeZurHaelfte`) trägt jede die Hälfte
  (818,95 Euro): Schulbeihilfe 1 895 − 818,95 = 1 076,05, gerundet 1 076 Euro; Heimbeihilfe 2 315 − 818,95 =
  1 496,05, gerundet 1 496 Euro; zusammen 2 572 Euro im Jahr. Nach der Lesart `jeVoll` mindert der volle Betrag
  jede: 257 + 677 = 934 Euro. Die Fahrtkostenbeihilfe ist in beiden Lesarten 178 Euro.
* **Der Jänner kostet vier Zehntel (`fall_jaenner`):** Mit dem Antrag im Jänner gebühren nur die Monate Jänner bis
  Juni, sechs Zehntel (§ 18 Abs 3, der auch die Fahrtkostenbeihilfe nach § 11a nennt): nach `jeZurHaelfte`
  1 543,20 Euro statt 2 572 Euro, dazu 106,80 statt 178 Euro Fahrtkostenbeihilfe. Ein Antrag bis 31. Dezember
  hätte die volle Beihilfe gebracht. Lesart: der Zehntelbetrag wird nicht nochmals gerundet.
* **Ein Jahr früher nur Heimbeihilfe (`fall_neunte_schulstufe`):** Im Schuljahr 2025/26 (Beträge der Verordnung
  2025) gibt es in der 9. Schulstufe keine Schulbeihilfe. Die zumutbare Unterhaltsleistung bei 20 000 Euro ist mit
  der Staffel 2025 1 726,25 Euro; die Heimbeihilfe ist 2 254 Euro minus die Hälfte davon, 1 390,875 Euro, gerundet
  1 391 Euro, dazu 173 Euro Fahrtkostenbeihilfe.

## Verwendete Normen

§§ 1a, 2, 9, 11, 11a, 12, 18 Schülerbeihilfengesetz 1983; Schülerbeihilfen-Valorisierungsverordnungen 2025 und
2026.

## Nicht modelliert

Wie sich die Bemessungsgrundlage der Eltern aus ihren Einkommen ergibt (§§ 4 bis 6 und § 12 Abs 9 und 10 im
Einzelnen), ob das Unterrichtsjahr volle zehn Monate hat (§ 9 Abs 5, § 11 Abs 6), Verfahren und Auszahlung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Schulbeihilfe

open AustrianLawLean.SchBG

/-- Die Schülerin dem Grunde nach, in der angegebenen Schulstufe, Bedürftigkeit aus der Rechnung mit den Beträgen des
    Schuljahres. -/
def antrag (stufe : Nat) (b : Hoehe.Betraege) : Anspruch.Antrag :=
  { stellung := .oesterreicher, elternteilFuenfJahre := false, schulart := .mittlereOderHoehere, schulstufe := stufe,
    ordentlicherSchueler := true, auswaerts := Anspruch.auswaertsNachZ1 .ja false,
    alter := ⟨15 * 12, false, 0, 0⟩,
    beduerftig := Anspruch.beduerftigNachRechnung
      (Hoehe.ergebnis b (Hoehe.elternFall .heim 2000000)) }

/-- Schul- und Heimbeihilfe samt Fahrtkostenbeihilfe stehen dem Grunde nach zu. -/
theorem fall_grund : Anspruch.grund (antrag 10 Hoehe.betraege2026) = ⟨.ja, .ja, .ja⟩ := by decide

/-- Die Höhe mit beiden Beihilfen nach der Lesart `jeZurHaelfte`: 1 076 + 1 496 = 2 572 Euro im Jahr, dazu 178 Euro
    Fahrtkostenbeihilfe. -/
theorem fall_hoehe :
    Hoehe.teilEuro Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeZurHaelfte) 2000000) .schul = 1076 ∧
    Hoehe.teilEuro Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeZurHaelfte) 2000000) .heim = 1496 ∧
    Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeZurHaelfte) 2000000) = .beihilfe 2572 ∧
    Hoehe.fahrtkostenbeihilfe Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeZurHaelfte) 2000000) = 178 := by
  decide +kernel

/-- Dieselbe Höhe nach der Lesart `jeVoll`: 257 + 677 = 934 Euro, Fahrtkostenbeihilfe 178 Euro. -/
theorem fall_hoehe_jeVoll :
    Hoehe.teilEuro Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeVoll) 2000000) .schul = 257 ∧
    Hoehe.teilEuro Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeVoll) 2000000) .heim = 677 ∧
    Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeVoll) 2000000) = .beihilfe 934 ∧
    Hoehe.fahrtkostenbeihilfe Hoehe.betraege2026 (Hoehe.elternFall (.beide .jeVoll) 2000000) = 178 := by
  decide +kernel

/-- Antrag im Jänner: sechs Zehntel, 1 543,20 Euro (Lesart `jeZurHaelfte`) und 106,80 Euro Fahrtkostenbeihilfe;
    mit einem Antrag im Dezember alles. -/
theorem fall_jaenner : Hoehe.gebuehrendCent 2572 (.imMonat 5) = 154320 ∧
    Hoehe.gebuehrendCent 178 (.imMonat 5) = 10680 ∧
    Hoehe.gebuehrendCent 2572 (.imMonat 4) = 257200 := by decide

/-- 9. Schulstufe im Schuljahr 2025/26: keine Schulbeihilfe, Heimbeihilfe 1 391 Euro, Fahrtkostenbeihilfe
    173 Euro (Beträge der Verordnung 2025, über `betraegeFuerSchuljahr`). -/
theorem fall_neunte_schulstufe :
    Anspruch.grund (antrag 9 Hoehe.betraege2025) = ⟨.nein, .ja, .ja⟩ ∧
    (Hoehe.betraegeFuerSchuljahr 2025).map (Hoehe.ergebnis · (Hoehe.elternFall .heim 2000000)) =
      some (.beihilfe 1391) ∧
    (Hoehe.betraegeFuerSchuljahr 2025).map (Hoehe.fahrtkostenbeihilfe · (Hoehe.elternFall .heim 2000000)) =
      some 173 := by decide +kernel

end AustrianLawLean.Faelle.Schulbeihilfe
