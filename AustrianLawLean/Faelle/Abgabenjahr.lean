import AustrianLawLean.Abgaben.Lebenslage

/-!
# Fall: Die Abgaben einer Familie im Jahr

Fassung: RIS, geltende Fassung am 7. Dezember 2026. Die Normen stehen in den Modulen, die `Abgaben.Lebenslage`
aufruft; dieser Fall rechnet nichts selbst, er ruft `abgaben` auf.

## Sachverhalt (frei erfunden)

Familie Leitner (frei erfunden) wohnt 2026 zur Miete in Wien: zwei Erwachsene (41 und 39 Jahre) und ein
Kind (9 Jahre), alle mit Hauptwohnsitz an der Adresse. Eine Person arbeitet nichtselbständig (laufende Bezüge
42 000 Euro, Sozialversicherung 7 600 Euro). Die Familie

* kauft im Jahr für 1 500 Euro brutto (20 Prozent) im Inland ein,
* zahlt Versicherungen: 400 Euro Hausratversicherung und 200 Euro Krankenzusatzversicherung,
* hält einen Hund (30 Monate alt, der erste Hund; der Wiener Satz ist der Höchstbetrag von 72,67 Euro),
* verbraucht 150 Kubikmeter Wasser (Gebühr 2 Euro je Kubikmeter, eingegeben) und 3 500 kWh Strom für
  1 000 Euro ohne Abgabe,
* fährt einen Pkw (Erstzulassung 2024, 90 kW, 120 g/km CO2, 12 Monate haftpflichtversichert, Prämie 600 Euro ohne
  motorbezogene Steuer), tankt im Juni einmal 40 Liter Benzin (Produktpreis 30 Euro, die Verordnung nach § 5aa Preisgesetz
  ist erlassen, `fuellung`), parkt 10 Stunden in der
  Kurzparkzone (Satz 1 Euro je Viertelstunde, eingegeben) und kauft die Jahresvignette 2026,
* beantragt einen Reisepass.

Was trifft die Familie an Abgaben, und was weiß das Modell nicht?

## Was der Fall zeigt

* **Die Liste (`liste_familie`):** 15 der 20 Abgaben von `Name.alle` stehen in der Liste: Lohnsteuer,
  Umsatzsteuer, Mineralölsteuer, CO2-Bepreisung, Versicherungssteuer, motorbezogene Versicherungssteuer,
  Grundsteuer, Hundeabgabe, Wasserbezugsgebühr, Abfallgebühr, ORF-Beitrag, Parkabgabe, Vignette,
  Reisedokumentgebühr, Elektrizitätsabgabe. (Zoll, Einfuhrumsatzsteuer, NoVA, Ortstaxe und Erdgasabgabe nicht:
  keine Bestellung, kein Kauf, kein Urlaub, kein Gas.)
* **Die Summe (`summe_bekannt_2026`):** Die berechenbaren Posten ergeben 6 690,01 Euro. Das ist eine **untere
  Schranke**, kein Gesamtergebnis: Zwei Posten sind nicht berechenbar, die Grundsteuer (die Familie wohnt zur
  Miete, Einheitswert und Hebesatz des Hauses sind keine Eingabe) und die Abfallgebühr (der Gemeindesatz ist nicht
  eingegeben, `luecken_familie`). Die Summe über alle Posten ist deshalb nicht berechenbar
  (`summe_nicht_berechenbar`), nicht null und nicht die untere Schranke.
* **Lesarten von „treffen mich“ (`lesarten_familie`):** Je nach Lesart (Dateikopf von `Abgaben.Lebenslage`,
  Annahme 3) sind es 6 690,01 Euro (alle Posten), 5 901,51 Euro (nur die vom Haushalt selbst geschuldeten), 5 946,21
  Euro (nur die laufenden) und 5 642,71 Euro (laufende und selbst geschuldete). Das Gesetz sagt nicht, welche Summe
  gemeint ist.
* **Das Kalenderjahr entscheidet (`lohnsteuer_2026_2027`, `abgaben_2026_2027`, `vignette_2027`, `lohnsteuer_2028`):** Dieselbe
  Familie (mit den Daten der Vorgänge im Juni 2027, `familie2027`) zahlt 2027 weniger Lohnsteuer (4 754 Euro statt 4 877 Euro),
  aber mehr Elektrizitätsabgabe (52,50 statt 3,50 Euro) und mehr Mineralölsteuer (19,28 statt 18,60 Euro); die berechenbaren
  Posten ergeben ohne Vignette 6 519,83 Euro statt 6 583,21 Euro. Die Jahresvignette 2027 (gültig ab 1. 12. 2026), im Jänner 2027
  gekauft, kostet 108,90 statt 106,80 Euro (§ 12 Abs 6 BStMG; mit ihr 6 628,73 Euro); bis 31. Dezember 2026 gekauft,
  hätte sie noch 106,80 Euro gekostet. Für 2028 liegen Tarif und Absetzbeträge nicht vor.
* **Ohne Pkw (`ohne_pkw`):** Hat die Familie keinen Pkw, fallen die Kfz-Abgaben weg (hier fünf, die NoVA hat die Familie nicht)
  (`Lebenslage.ohne_pkw_keine_kfz_abgaben`); die Summe der berechenbaren Posten sinkt auf 6 045,47 Euro, die
  Versicherungssteuer auf die der beiden anderen Versicherungen.
* **Abgaben auf Abgaben (`ust_auf_abgaben_beispiel`):** Von den 10,71 Euro Umsatzsteuer auf die Tankfüllung entfallen
  mindestens die Umsatzsteuer auf die Mineralölsteuer und die CO2-Kosten dieser einen Füllung (`ust_auf_abgaben_enthalten`).

## Was nicht stimmt, wenn die Annahmen anders sind

Die Eingaben (Gemeindesätze, Preise, Verbrauch) sind erfunden. Die Beträge zeigen den Aufbau der Liste, keine
typischen Kosten einer Familie.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: erfundener Fall: die Abgaben einer Wiener Mieterfamilie mit Pkw, Hund und Urlaub im Jahr 2026 (berechenbare Posten 6.690,01 Euro, je nach Lesart 5.642,71 bis 6.690,01 Euro) und im Jahr 2027 (Lohnsteuer, Elektrizitätsabgabe, Mineralölsteuer, Vignette nach dem Kauftag); erfundene Zahlen | `summe_bekannt_2026`, `lesarten_familie`, `luecken_familie`, `abgaben_2026_2027`, `lohnsteuer_2026_2027`

namespace AustrianLawLean.Faelle.Abgabenjahr

open AustrianLawLean.Abgaben.Lebenslage AustrianLawLean.Grundlagen AustrianLawLean

/-- Die Tankfüllung: 40 Liter Benzin im Juni 2026, Produktpreis 30 Euro. Angenommen (Eingabe): Die Verordnung nach § 5aa
    Preisgesetz ist für den Juni 2026 erlassen, es gilt also der Satz der Treibstoffpreisabfederungsverordnung (465 Euro je
    1 000 Liter, `MinStG.Steuersaetze.abfederung`); ohne sie wären es 482 Euro je 1 000 Liter (19,28 Euro statt 18,60 Euro). -/
def fuellung : NEHG.Literpreis.Tankfuellung :=
  { jahr := 2026, monat := 6, ware := .benzinZ1, beschaffenheit := ⟨100, 10, true⟩, liter := 40, produktCent := 3000,
    preisgesetzVerordnung := true }

/-- Der Pkw der Familie. -/
def pkw : Kfz :=
  { motor := .verbrennerWltp 2024 90 120, zahlweise := .jaehrlich, versicherungsmonate := 12,
    haftpflichtpraemieCent := 60000, tankfuellungen := [fuellung],
    parken := some { ort := .kurzparkzone, fahrzeug := ⟨true, none, false⟩, satzCent := some 100, minuten := 600,
                     tarifEinheitMinuten := 15 },
    vignette := some (BStMG.Vignette.jahresvignette 2026, ⟨2025, 12, 1⟩) }

/-- Die Lebenslage der Familie im Jahr 2026. -/
def familie : Lebenslage :=
  { jahr := 2026, land := .wien, wohnen := .miete
    personen := [{ alter := 41 }, { alter := 39 }, { alter := 9 }]
    orfMonate := 12
    lohn := some { laufendCent := 4200000, svLaufendCent := 760000 }
    einkaeufe := [(.normal, 120000), (.normal, 30000)]
    versicherungen := [(.andere, 40000), (.kranken, 20000)]
    hunde := [{ hund := { art := .gewoehnlich, nr := 1, grund := none, begleithundepruefung := false,
                          hundekundenachweisFehlt := false },
                alterMonate := 30, fuehrscheinpflichtig := false }]
    hundesatzCent := some 7267
    wasserKubikmeter := some 150
    wassergebuehrJeM3Cent := some 200
    strom := some { kwh := 3500, zeitpunkt := ⟨2026, 6⟩, abnehmer := ⟨true, true, true⟩, preisCent := 100000 }
    pkw := some pkw
    reisedokumente := [.reisepass .normal false] }

/-- Die Namen der Liste: 15 Abgaben. -/
theorem liste_familie :
    namen familie =
      [.lohnsteuerJahresrechnung, .umsatzsteuer, .mineraloelsteuer, .co2Bepreisung, .versicherungssteuer,
       .motorbezogeneVersicherungssteuer, .grundsteuer, .hundeabgabe, .wasserbezugsgebuehr, .abfallgebuehr,
       .orfBeitrag, .parkabgabe, .vignette, .reisedokumentgebuehr, .elektrizitaetsabgabe] := by
  decide

/-- Die Beträge der Posten (in der Reihenfolge der Liste), Cent. -/
theorem betraege_familie :
    (abgaben familie).map (·.betrag) =
      [.cent 487700, .cent 46141, .cent 1860, .cent 499, .cent 11200, .cent 39744,
       .nichtBerechenbar .eingabeFehlt, .cent 7267, .cent 30000, .nichtBerechenbar .eingabeFehlt,
       .cent 18360, .cent 4000, .cent 10680, .cent 11200, .cent 350] := by
  decide

/-- Die Summe der berechenbaren Posten: 6 690,01 Euro, eine untere Schranke. -/
theorem summe_bekannt_2026 : summeBekannt (abgaben familie) = 669001 := by decide

/-- Zwei Posten sind nicht berechenbar: Grundsteuer und Abfallgebühr (Eingabe fehlt). -/
theorem luecken_familie :
    luecken (abgaben familie) = [(.grundsteuer, .eingabeFehlt), (.abfallgebuehr, .eingabeFehlt)] := by
  decide

/-- Die Liste ist nicht vollständig, die Summe über alle Posten nicht berechenbar. -/
theorem summe_nicht_berechenbar :
    vollstaendig (abgaben familie) = false ∧
    summeBetrag ((abgaben familie).map (·.betrag)) = .nichtBerechenbar .eingabeFehlt := by
  decide

/-- Die vier Lesarten von „treffen mich“ geben vier Summen (Cent). -/
theorem lesarten_familie :
    [Lesart.alle, .nurGeschuldete, .nurLaufende, .laufendeGeschuldete].map (summeNach · (abgaben familie)) =
      [669001, 590151, 594621, 564271] := by
  decide

/-- Die Tankfüllung im Juni 2027 (sonst gleich; für 2027 gibt es keine Verordnung nach § 64 MinStG, es gilt der Grundsatz). -/
def fuellung2027 : NEHG.Literpreis.Tankfuellung := { fuellung with jahr := 2027 }

/-- Die Lebenslage im Jahr 2027: Kalenderjahr, Vignette (gültig ab 1. 12. 2026) **und** die Daten der Vorgänge (Tankfüllung und
    Stromlieferung im Juni 2027) umgestellt, sonst gleich. Bliebe der Strom bei Juni 2026, rechnete die Liste weiter mit dem
    Satz von 2026 (Annahme 1 von `Abgaben.Lebenslage`). -/
def familie2027 : Lebenslage :=
  { familie with
    jahr := 2027
    strom := familie.strom.map fun s => { s with zeitpunkt := ⟨2027, 6⟩ }
    pkw := some { pkw with tankfuellungen := [fuellung2027], vignette := some (BStMG.Vignette.jahresvignette 2027, ⟨2027, 1, 15⟩) } }

/-- Dieselbe Familie zahlt 2027 weniger Lohnsteuer (4 754 Euro statt 4 877 Euro). -/
theorem lohnsteuer_2026_2027 :
    betrag .lohnsteuerJahresrechnung familie = .cent 487700 ∧ betrag .lohnsteuerJahresrechnung familie2027 = .cent 475400 := by
  decide

/-- Dieselbe Familie zahlt 2027 weniger Lohnsteuer, aber mehr Elektrizitätsabgabe (52,50 Euro statt 3,50 Euro: ab 1. 1. 2027
    wieder 0,015 Euro je kWh) und mehr Mineralölsteuer (19,28 Euro statt 18,60 Euro: der Grundsatz von 482 Euro je 1 000 Liter
    statt der Abfederung von 465 Euro); die CO2-Kosten bleiben (55 Euro je Tonne). Die Summe der berechenbaren Posten ist 2027
    6 628,73 Euro (mit der Vignette, ohne sie 6 519,83 Euro), 2026 ohne Vignette 6 583,21 Euro (mit Vignette 6 690,01 Euro). -/
theorem abgaben_2026_2027 :
    betrag .elektrizitaetsabgabe familie = .cent 350 ∧ betrag .elektrizitaetsabgabe familie2027 = .cent 5250 ∧
    betrag .mineraloelsteuer familie = .cent 1860 ∧ betrag .mineraloelsteuer familie2027 = .cent 1928 ∧
    betrag .co2Bepreisung familie = .cent 499 ∧ betrag .co2Bepreisung familie2027 = .cent 499 ∧
    summeBekannt (abgaben familie2027) = 662873 ∧
    summeBekannt (abgaben { familie with pkw := some { pkw with vignette := none } }) = 658321 := by
  decide

/-- Die Jahresvignette 2027, am 15. 1. 2027 gekauft, kostet 108,90 Euro; am 31. 12. 2026 gekauft 106,80 Euro. -/
theorem vignette_2027 :
    betrag .vignette familie2027 = .cent 10890 ∧
    betrag .vignette { familie2027 with pkw := some { pkw with vignette := some (BStMG.Vignette.jahresvignette 2027, ⟨2026, 12, 31⟩) } } = .cent 10680 := by
  decide

/-- Für das Jahr 2028 liegen Tarif und Absetzbeträge nicht vor. -/
theorem lohnsteuer_2028 :
    betrag .lohnsteuerJahresrechnung { familie with jahr := 2028 } = .nichtBerechenbar .satzNichtGelesen := by
  decide

/-- Die Familie ohne Pkw. -/
def familieOhnePkw : Lebenslage := { familie with pkw := none }

/-- Ohne Pkw steht keine der Kfz-Abgaben in der Liste, die Summe sinkt auf 6 045,47 Euro; die Versicherungssteuer
    ist die der beiden anderen Versicherungen. -/
theorem ohne_pkw :
    (∀ n ∈ kfzAbgaben, n ∉ namen familieOhnePkw) ∧
    summeBekannt (abgaben familieOhnePkw) = 604547 ∧
    betrag .versicherungssteuer familieOhnePkw = .cent 4600 := by
  refine ⟨ohne_pkw_keine_kfz_abgaben _ rfl, ?_⟩
  decide

/-- Die Umsatzsteuer auf die Tankfüllung beträgt 10,71 Euro, die auf Produkt, Mineralölsteuer und CO2-Kosten für
    sich abgerundet höchstens so viel (`ust_auf_abgaben_enthalten`). -/
theorem ust_auf_abgaben_beispiel :
    NEHG.Literpreis.ustCent fuellung = 1071 ∧
    UStG.Steuersatz.steuer .normal fuellung.produktCent +
      UStG.Steuersatz.steuer .normal (NEHG.Literpreis.abgabenCent fuellung) ≤ NEHG.Literpreis.ustCent fuellung :=
  ⟨by decide, ust_auf_abgaben_enthalten fuellung⟩

end AustrianLawLean.Faelle.Abgabenjahr
