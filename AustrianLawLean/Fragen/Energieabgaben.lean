import AustrianLawLean.ElAbgG.Abgabe
import AustrianLawLean.EnAbgVergG.Verguetung
import AustrianLawLean.ErdgasAbgG.Abgabe
import AustrianLawLean.KohleAbgG.Abgabe

/-!
# Fragen: Energieabgaben (Strom, Erdgas, Kohle, Vergütung)

Beispielfragen an die Module `ElAbgG.Abgabe`, `ErdgasAbgG.Abgabe`, `KohleAbgG.Abgabe` und `EnAbgVergG.Verguetung` (AP 116). Die Antworten
gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung vom 7. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ElAbgG, ErdgasAbgG, KohleAbgG, EnAbgVergG: fünf Fragen (Strom und Gas im Haushalt, Eigenerzeugung, Kohle je Tonne, Vergütung im Hotel) | `frage_strom_haushalt`, `frage_gas_haushalt`, `frage_eigenerzeugung`, `frage_kohle_tonne`, `frage_hotel_verguetung`

namespace AustrianLawLean.Fragen.Energieabgaben

open Energieabgaben.Gemeinsam

open ElAbgG.Abgabe in
/-- **Frage:** Wie viel Elektrizitätsabgabe zahle ich als Haushalt im Jahr 2026, und was ändert sich im Jänner 2027?
    **Antwort:** Für Vorgänge im Jahr 2026 beträgt die Abgabe bei der Lieferung an natürliche Personen mit Haushalts-Lastprofil (H0, HA
    oder HF) 0,001 Euro je kWh (§ 7 Abs 16 Z 1 ElAbgG), sonst 0,0082 Euro. Ab 1. Jänner 2027 gilt wieder der Satz des § 4 Abs 2 von
    0,015 Euro je kWh, das ist das Fünfzehnfache. Bei 3 500 kWh sind das 3,50 Euro im Jahr 2026 und 52,50 Euro bei gleichem Verbrauch im Jahr
    2027 (jeweils zuzüglich 20 % Umsatzsteuer). Schuldner ist der Lieferer; Sie ersetzen ihm die weiterverrechnete Abgabe. Annahme: Der Verweis
    auf die Voraussetzungen des SKZG, das Ende 2025 ausgelaufen ist, gilt als Verweis auf dessen letzte Fassung (siehe `ElAbgG.Abgabe`,
    Annahme 1); ob Ihr Zählpunkt ein Haushalts-Lastprofil hat, steht auf Ihrer Stromrechnung. -/
theorem frage_strom_haushalt :
    satz ⟨2026, 6⟩ .lieferung true = some 100 ∧ satz ⟨2026, 6⟩ .lieferung false = some 820 ∧ satz ⟨2027, 1⟩ .lieferung true = some 1500 ∧
    inCentGerundet (abgabe 3500 100) = 350 ∧ inCentGerundet (abgabe 3500 1500) = 5250 := by
  decide

open ErdgasAbgG.Abgabe in
/-- **Frage:** Zahle ich als Haushalt auch Erdgasabgabe, und gibt es eine Freigrenze oder eine Absenkung wie beim Strom?
    **Antwort:** Ja, die Erdgasabgabe von 0,066 Euro je m³ (§ 5 Abs 2 ErdgasAbgG) fällt 2026 bei der Lieferung an Sie an, ab 1. Jänner 2027 sind es 5,722 Euro je MWh;
    der Lieferer schuldet sie und gibt sie weiter. Eine Absenkung für Haushalte oder eine Bagatellgrenze kennt das Gesetz nicht (die Absenkung auf 0,01196 Euro
    galt nur bis 31. Dezember 2024). Heizen ist nicht befreit und nicht vergütungsfähig. Bei 1 400 m³ sind das 92,40 Euro im Jahr 2026; 2027
    sind es bei 15 000 kWh 85,83 Euro (die Umrechnung von m³ in kWh hängt vom Brennwert ab). -/
theorem frage_gas_haushalt :
    satz ⟨2026, 6⟩ .erdgas = some 6600 ∧ satz ⟨2024, 6⟩ .erdgas = some 1196 ∧ inCentGerundet (abgabe 1400 6600) = 9240 ∧
    satzMWh ⟨2027, 1⟩ .erdgas = some 572200 ∧ inCentGerundet (abgabeKwh 15000 572200) = 8583 ∧
    befreiungen { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true } = [] := by
  decide

open ElAbgG.Abgabe in
/-- **Frage:** Ich erzeuge mit meiner Anlage selbst Strom und verbrauche ihn selbst. Muss ich dafür Elektrizitätsabgabe zahlen?
    **Antwort:** Nach § 2 Abs 1 Z 3 ElAbgG ist von Elektrizitätserzeugern selbst erzeugte Energie, die nicht in das Netz eingespeist, sondern
    selbst verbraucht wird, befreit, wenn die Menge nicht größer als 5 000 kWh im Jahr ist; bei 5 001 kWh gilt Z 3 für keine kWh (Lesart des
    Wortlauts als Freigrenze, siehe `ElAbgG.Abgabe`, Annahme 3; die Lesart als Freibetrag ist nicht ausgeschlossen). Aus erneuerbaren Energieträgern selbst erzeugter und selbst verbrauchter Strom ist nach Z 4 ohne
    Mengengrenze befreit. -/
theorem frage_eigenerzeugung :
    (Befreiung.eigenerzeugungKlein ∈
        befreiungen { Verwendung.keine with eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := 5000 }) ∧
    (Befreiung.eigenerzeugungKlein ∉
        befreiungen { Verwendung.keine with eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := 5001 }) ∧
    (Befreiung.erneuerbarEigenverbrauch ∈
        befreiungen { Verwendung.keine with erneuerbarEigenverbrauch := true, selbstVerbrauchtKwhJahr := 20000 }) := by
  decide

open KohleAbgG.Abgabe in
/-- **Frage:** Ich heize mit Kohle und bekomme eine Tonne geliefert. Wie hoch ist die Kohleabgabe darauf?
    **Antwort:** 0,05 Euro je kg, also 50 Euro für eine Tonne (§ 5 Abs 2 KohleAbgG, seit 2004 unverändert, auch 2022 bis 2025 ohne Absenkung).
    Zum Verheizen gibt es keine Befreiung (§ 3 Abs 1 Z 3 nennt das Verheizen als Ausschluss). Der Lieferer schuldet die Abgabe; er muss
    Beträge unter 50 Euro nicht entrichten (§ 6 Abs 1 Satz 2; das Modell liest das je Kalendermonat, siehe `KohleAbgG.Abgabe`,
    Annahme 4). Ob und wie der Lieferer die Abgabe an Sie weiterverrechnet, regelt das KohleAbgG nicht (anders als § 6 Abs 3 ElAbgG
    und § 7 Abs 3 ErdgasAbgG); das ist eine Frage Ihres Vertrags. -/
theorem frage_kohle_tonne :
    inCentGerundet (abgabe 1000) = 5000 ∧ befreiungen .verheizen = [] ∧ zuEntrichten 4999 = 0 ∧ zuEntrichten 5000 = 5000 := by
  decide

open EnAbgVergG.Verguetung in
/-- **Frage:** Ich führe ein Hotel mit hohem Energieverbrauch. Kann ich die Energieabgabenvergütung beantragen?
    **Antwort:** Nein, wenn der Schwerpunkt Ihres Betriebs nicht in der Herstellung körperlicher Wirtschaftsgüter liegt: Seit 1. Februar 2011
    besteht der Anspruch nach § 2 Abs 1 EnAbgVergG nur für solche Betriebe (VwGH Ro 2016/15/0041, 18. Dezember 2019: Die Einschränkung
    ist mit 1. Februar 2011 in Kraft getreten). Ein Produktionsbetrieb erhält Abgaben abzüglich des größeren Betrags aus 0,5 % des
    Nettoproduktionswerts und den Selbstbehalten je Energieträger, abzüglich 400 Euro (Lesart des Wortlauts, siehe Dateikopf);
    bei Abgaben von 30 000 Euro, 2 000 000 kWh Strom und einem Nettoproduktionswert von 2 Millionen Euro sind das 19 600 Euro. Der
    Antrag ist binnen fünf Jahren zu stellen. Annahme: Dass die Einschränkung auf Produktionsbetriebe auch für Zeiträume nach 2013 gilt,
    ist eine Fortschreibung des Modells; die Rechtsprechung nennt Zeiträume bis 2013 (2014), siehe `EnAbgVergG.Verguetung`, Annahme 4. -/
theorem frage_hotel_verguetung :
    anspruch genehmigungVwGH ⟨2026, 6⟩ false = false ∧ anspruch genehmigungVwGH ⟨2026, 6⟩ true = true ∧
    EnAbgVergG.Verguetung.antragRechtzeitig 2026 2031 = true ∧ EnAbgVergG.Verguetung.antragRechtzeitig 2026 2032 = false ∧
    verguetungCent .niedrigererVerguetungsbetrag (euro 30000) (2000000 * 100) beispielBetrieb = 1960000 := by
  decide

end AustrianLawLean.Fragen.Energieabgaben
