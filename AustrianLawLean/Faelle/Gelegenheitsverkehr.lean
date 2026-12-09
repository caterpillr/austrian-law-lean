import AustrianLawLean.GelverkG.Konzession
import AustrianLawLean.GelverkG.Tarif
import AustrianLawLean.GelverkG.Strafen
import AustrianLawLean.GelverkG.Betriebsordnung
import AustrianLawLean.KflG.Konzession

/-!
# Fall: Ein Taxiunternehmen in Wien, vom vierten Fahrzeug bis zur Kraftfahrlinie

**Fiktiver Fall.** Alle Personen, Unternehmen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Die Tarifbeträge sind ausgedacht: Die Wiener Taxitarifverordnung konnte im RIS nicht
gelesen werden und ist nicht modelliert.

## Sachverhalt

Nora betreibt in Wien ein Taxiunternehmen. Ihre Konzession stammt aus 2018 für das Mietwagen-Gewerbe mit Pkw und deckt drei Fahrzeuge. Sie fragt sich:

1. Sie kauft im Februar 2026 ein viertes Fahrzeug (ein Hybridfahrzeug, 4 700 mm lang, 1 830 mm breit, vier Türen, Euro 6, am 15. März 2026 erstmals zugelassen, Verwendungsbestimmung 25) und setzt es ein.
   Braucht sie dafür etwas? Entspricht das Fahrzeug der Landesbetriebsordnung?
2. Ein Fahrgast bestellt über eine App eine Fahrt; Fahrpreis, Abfahrts- und Zielort werden vereinbart. Das Grundentgelt beträgt 4,00 Euro, die Zuschläge 1,50 Euro, die Verordnung legt kein Mindestentgelt und
   ein Höchstentgelt von 15 Euro fest. Sind 5,00 Euro, 7,00 Euro oder 16,00 Euro zulässig?
3. Eine Fahrt vom Standplatz nach Schwechat (Niederösterreich) wird für eine Pauschale von 45 Euro abgerechnet, der einstündige Zeittarif beträgt 30 Euro. Gilt der Tarif? Darf sie bei einer gewöhnlichen
   Stadtfahrt Vereinsmitgliedern einen Rabatt geben?
4. Ein Fahrzeug fällt aus; sie setzt ab 1. Dezember 2026 ein Ersatzfahrzeug ein. Bis wann darf es verwendet werden?
5. Sie verrechnet in einer Stadtfahrt mehr als den Tarif und wird mit 200 Euro bestraft. Reicht das, und was geschieht mit dem Mehrbetrag? Was gälte, wäre ein Lenker beschuldigt?
6. Nora will ab 1. Jänner 2028 auch eine Kraftfahrlinie betreiben und stellt den Konzessionsantrag am 2. Juli 2027. Ist das rechtzeitig, und wie lange gälte die Konzession höchstens?

## Was der Fall zeigt

* **Vier Fahrzeuge bei Konzession für drei:** Das vierte Fahrzeug braucht eine Genehmigung der Behörde (§ 4 Abs 2 GelverkG), sonst ist es eine Verwaltungsübertretung nach § 15 Abs 1 Z 1 mit einer Mindeststrafe von
  363 Euro (`viertes_fahrzeug`).
* **Neu zugelassenes Taxi muss rein elektrisch fahren:** Das Hybridfahrzeug mit Erstzulassung am 15. März 2026 und Verwendungsbestimmung 25 hat den Mangel „kein reiner Elektroantrieb“ nach § 4 Abs 1a LBO; die
  Euro-6-Prüfung entfällt für diese Fahrzeuge (`hybrid_mangel`).
* **App-Fahrt:** Die Abweichung vom Tarif ist bei Bestellung über einen Kommunikationsdienst mit vereinbartem Fahrpreis möglich; zulässig sind Preise zwischen 5,50 Euro (Grundentgelt plus Zuschläge) und 15,00 Euro:
  5,00 Euro sind zu wenig, 7,00 Euro zulässig, 16,00 Euro zu viel (`app_preise`).
* **Schwechat und Rabatt:** Die Fahrt über die Landesgrenze ist vom Tarif ausgenommen; bei einer gewöhnlichen Stadtfahrt wären Preisnachlässe unzulässig (`schwechat_und_rabatt`). Die Pauschale von 45 Euro läge auch
  über dem Zeittarif; auf sie kommt es hier nicht an, weil die Landesgrenze genügt (`pauschale_ueber_zeittarif`).
* **Ersatzfahrzeug:** Bis zum 29. Dezember 2026 (Lesart: 28 Tage ab dem ersten Tag, entsprechend vier Wochen; nicht entschieden) (`ersatzfahrzeug_frist`).
* **Strafe:** Bei Tarifverstoß liegt die Mindeststrafe bei 363 Euro: 200 Euro sind zu wenig, 500 Euro im Rahmen; der Verfall des unzulässigen Entgelts ist auszusprechen. Für einen Lenker liegt die Höchststrafe bei
  726 Euro (`tarifverstoss_strafe`).
* **Kraftfahrlinie:** Der Antrag vom 2. Juli 2027 liegt später als sechs Monate vor Beginn: zurückzuweisen, außer die Verspätung geht auf unabwendbare Umstände zurück (Lesart zur Monatszählung); die Konzession
  gälte höchstens zehn Jahre, das wäre bis 31. Dezember 2037 (`kraftfahrlinie_antrag`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen; die NOR-Nummern stehen in den Dateiköpfen von `GelverkG.Konzession` (§§ 2, 3, 4, 16, 19, 21), `GelverkG.Tarif` (§ 14),
`GelverkG.Strafen` (§§ 15, 15a), `GelverkG.Betriebsordnung` (Wiener Landesbetriebsordnung, Landesrecht) und `KflG.Konzession` (§§ 2, 5, 7, 15, 18, 25).

## Nicht modelliert

* Ob die Behörde das vierte Fahrzeug genehmigen würde, das Verfahren und die Tarifverordnung selbst; die Strafbemessung im Einzelfall (§ 19 VStG), die Verjährung.
* Welche Wiener Tarifsätze gelten (die Verordnung ist nicht modelliert), die Höhe des Verfalls (Lesart), der Wiederholungsfall.
* Den Flughafenzubringer- und -abholverkehr, wenn Stadt und Flughafen in verschiedenen Bundesländern liegen (§ 14 Abs 2 GelverkG: Der Bundesminister legt den Tarif fest); die Fahrt nach Schwechat ist hier
  nur als Fahrt über die Landesgrenze nach Abs 1a Z 6 behandelt.
* Ob die Kraftfahrlinie konzessionierbar ist (§ 7 KflG im Einzelnen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Gelegenheitsverkehr

/-- Noras Konzession: Taxi (Umwandlung zum 1. Jänner 2021) für drei Fahrzeuge. -/
def konzession : GelverkG.Konzession.Konzession := { art := .taxi, umfang := 3 }

/-- Teil 1a: Ein viertes Fahrzeug braucht eine Genehmigung; die Strafe dafür beträgt mindestens 363 Euro. -/
theorem viertes_fahrzeug :
    konzession.pruefeFahrzeugzahl 3 = .imUmfang ∧ konzession.pruefeFahrzeugzahl 4 = .genehmigungNoetig ∧
    GelverkG.Strafen.pruefeStrafe .fahrzeugzahl false 20000 = .unterMindeststrafe ∧
    GelverkG.Strafen.pruefeStrafe .fahrzeugzahl false 36300 = .imRahmen := by
  decide

/-- Das vierte Fahrzeug. -/
def fahrzeug : GelverkG.Betriebsordnung.Fahrzeug where
  laenge := 4700
  breite := 1830
  tueren := 4
  schiebetueren := 0
  euro6 := true
  antrieb := .andere
  erstzulassung := ⟨2026, 3, 15⟩
  verwendungsbestimmung25 := true
  befoerdertMitRollstuhlFahrzeug := false

/-- Teil 1b: Das Hybridfahrzeug hat nur den Mangel „kein reiner Elektroantrieb“. -/
theorem hybrid_mangel :
    GelverkG.Betriebsordnung.maengel fahrzeug = [.keinReinerElektroantrieb] ∧
    GelverkG.Betriebsordnung.maengel { fahrzeug with antrieb := .reinElektrisch } = [] := by
  decide

/-- Das Preisband der Fahrt: Grundentgelt 400, Zuschläge 150, kein festgelegtes Mindestentgelt, Höchstentgelt 1 500 Cent. -/
def band : GelverkG.Tarif.Preisband := { grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := some 1500 }

/-- Teil 2: 500 Cent sind zu wenig, 700 zulässig, 1 600 zu viel. -/
theorem app_preise :
    GelverkG.Tarif.tarifbindung { GelverkG.Tarif.Fahrt.gewoehnlich with perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := true } = .abweichungNachAbs1bMoeglich ∧
    band.pruefe 500 = .unterMindestentgelt ∧ band.pruefe 700 = .zulaessig ∧ band.pruefe 1600 = .ueberHoechstentgelt := by
  decide

/-- Die Fahrt nach Schwechat: Landesgrenze, Pauschale 4 500 Cent bei Zeittarif 3 000 Cent. -/
def schwechat : GelverkG.Tarif.Fahrt :=
  { GelverkG.Tarif.Fahrt.gewoehnlich with ueberTarifgebietOderLandesgrenze := true, pauschale := some 4500, einstuendigerZeittarif := 3000 }

/-- Teil 3a: Die Fahrt über die Landesgrenze ist vom Tarif ausgenommen; die Pauschale läge ebenfalls über dem Zeittarif. -/
theorem pauschale_ueber_zeittarif :
    GelverkG.Tarif.tarifbindung schwechat = .ausgenommenNachAbs1a ∧
    GelverkG.Tarif.tarifbindung { schwechat with ueberTarifgebietOderLandesgrenze := false } = .ausgenommenNachAbs1a ∧
    GelverkG.Tarif.tarifbindung { schwechat with ueberTarifgebietOderLandesgrenze := false, pauschale := some 3000 } = .verbindlicherTarif := by
  decide

/-- Teil 3b: Bei einer gewöhnlichen Stadtfahrt sind Preisnachlässe unzulässig, bei der Fahrt über die Landesgrenze nicht verboten. -/
theorem schwechat_und_rabatt :
    GelverkG.Tarif.preisnachlass (GelverkG.Tarif.tarifbindung GelverkG.Tarif.Fahrt.gewoehnlich) = .unzulaessig ∧
    GelverkG.Tarif.preisnachlass (GelverkG.Tarif.tarifbindung schwechat) = .durchAbs4NichtVerboten := by
  decide

/-- Teil 4: Ersatzfahrzeug ab 1. Dezember 2026: bis 29. Dezember 2026 (Lesart: 28 Tage). -/
theorem ersatzfahrzeug_frist :
    GelverkG.Betriebsordnung.ersatzfahrzeugBis ⟨2026, 12, 1⟩ = ⟨2026, 12, 29⟩ ∧
    GelverkG.Betriebsordnung.ersatzfahrzeugZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ = true ∧
    GelverkG.Betriebsordnung.ersatzfahrzeugZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = false := by
  set_option maxRecDepth 20000 in decide

/-- Teil 5: Tarifverstoß: 200 Euro (20 000 Cent) unter der Mindeststrafe von 363 Euro, 500 Euro im Rahmen; Verfall; für den Lenker höchstens 726 Euro. -/
theorem tarifverstoss_strafe :
    GelverkG.Strafen.pruefeStrafe .tarifverstoss false 20000 = .unterMindeststrafe ∧
    GelverkG.Strafen.pruefeStrafe .tarifverstoss false 50000 = .imRahmen ∧
    GelverkG.Strafen.verfallZuErklaeren .tarifverstoss = true ∧
    GelverkG.Strafen.pruefeStrafe .lenker false 72601 = .ueberHoechststrafe := by
  decide

/-- Teil 6: Der Antrag am 2. Juli 2027 für eine Konzession ab 1. Jänner 2028 ist zu spät; zehn Jahre Höchstdauer, Ende 31. Dezember 2037. -/
theorem kraftfahrlinie_antrag :
    KflG.Konzession.pruefeAntragsfrist true ⟨2027, 7, 2⟩ ⟨2028, 1, 1⟩ false = .zuSpaetZurueckzuweisen ∧
    KflG.Konzession.pruefeAntragsfrist true ⟨2027, 7, 2⟩ ⟨2028, 1, 1⟩ true = .zuSpaetZulassbar ∧
    KflG.Konzession.hoechstdauerJahre false false = 10 ∧
    KflG.Konzession.letzterTag ⟨2028, 1, 1⟩ 10 = ⟨2037, 12, 31⟩ := by
  decide

end AustrianLawLean.Faelle.Gelegenheitsverkehr
