import AustrianLawLean.FAGG.Verbraucherkauf

/-!
# Prüfung 3: Online-Shop-AGB (AlpenKlang Elektronik GmbH)

Frei erfundener Muster-Entwurf von Online-Shop-AGB eines österreichischen Elektronikhändlers
gegenüber Verbrauchern, zweistufig geprüft gegen zwingendes Verbraucherrecht (FAGG, VGG inkl.
Recht-auf-Reparatur-Novelle 2026, ABGB, KSchG) und OGH-Rechtsprechung — samt fünf gezielten
Gegenbeispielen mit verbreiteten unzulässigen Shop-Klauseln.

## Geprüftes Musterdokument (AlpenKlang Elektronik GmbH, frei erfunden)

* **§ 1 Rücktrittsrecht (§ 11 FAGG):** 14 Tage ohne Angabe von Gründen ab Warenübernahme; klare
  Widerrufsbelehrung und Muster-Widerrufsformular im Bestellprozess.
* **§ 2 Rückzahlung & Rücksendung (§§ 14, 15 FAGG):** Rückzahlung binnen 14 Tagen mit demselben
  Zahlungsmittel (inkl. Standardversandkosten), keine Bearbeitungsgebühr, kein Zwang zur
  ungeöffneten Originalverpackung; klare Information über Rücksendekosten.
* **§ 3 Gewährleistung (§§ 3, 10, 11, 12 VGG, § 9 KSchG):** 2 Jahre gesetzliche Gewährleistung
  (1 Jahr Beweislastumkehr), freie Wahl zwischen Verbesserung und Austausch; im konkreten
  Mangelfall informiert der Shop vor Abhilfe zusätzlich über Wahlrecht und die einmalige
  1-Jahres-Verlängerung bei Verbesserung (§ 10 Abs 2a, § 12 Abs 2a VGG).

## Verwendete Normen

* FAGG § 11 (`NOR40162337`), § 12 (`NOR40162338`), § 14 (`NOR40245433`), § 15 (`NOR40162341`),
  § 18 (`NOR40245435`)
* VGG § 3 (`NOR40237864`), § 10 (`NOR40279639`), § 11 (`NOR40237872`), § 12 (`NOR40279640`)
* ABGB § 922 (`NOR40018128`), § 924 (`NOR40018129`), § 932 (`NOR40237219`), § 933 (`NOR40237220`)
* KSchG § 9 (`NOR40237225`)

## Nicht modelliert

* Vollständige AGB-Inhaltskontrolle nach § 879 Abs 3 ABGB und § 6 KSchG jenseits der hier
  abgebildeten Rücktritts- und Gewährleistungsklauseln (z. B. Lieferfristen, Gerichtsstand,
  Datenschutzerklärung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 3: Online-Shop-AGB (FAGG, VGG, KSchG & OGH) | `muster_agb_zulaessig`, `gegenbeispiel_gutschein_und_gebuehr`, `gegenbeispiel_ohne_belehrung`, `gegenbeispiel_ohne_kosteninfo_und_spaete_rueckzahlung`

namespace AustrianLawLean.Pruefungen.OnlineShopAGB

open FAGG.Verbraucherkauf

/-- Rechtskonforme Muster-AGB der frei erfundenen „AlpenKlang Elektronik GmbH“. -/
def musterAGB : OnlineShopAGB where
  hatRuecktrittsbelehrung := true
  regeltRuecksendekosten := true
  ruecktrittsfristTage := 14
  rueckzahlungsfristTage := 14
  erstattungNurAlsGutschein := false
  bearbeitungsgebuehrBeiRuecktritt := false
  originalverpackungZwingend := false
  gewaehrleistungVerkuerztOderAusgeschlossen := false
  wahlrechtEingeschraenkt := false
  ruecktrittWegenProduktinfoAusgeschlossen := false

/-- Die Muster-AGB bestehen beide Prüfstufen ohne jeden Mangel. -/
theorem muster_agb_zulaessig :
    fehlendePflichtinhalte musterAGB = [] ∧
    rechtsverstoesse musterAGB = [] ∧
    zulaessig musterAGB = true := by
  decide

/-! ## Gegenbeispiele: verbreitete unzulässige Online-Shop-Klauseln -/

/-- Gegenbeispiel 1 („Gutschein statt Geld, 15 € Wiedereinlagerungsgebühr & Originalverpackung“):
    Verstößt dreifach gegen §§ 14 Abs 1 und 15 Abs 5 FAGG. -/
def entwurfGutscheinUndGebuehr : OnlineShopAGB :=
  { musterAGB with
    erstattungNurAlsGutschein := true,
    bearbeitungsgebuehrBeiRuecktritt := true,
    originalverpackungZwingend := true }

theorem gegenbeispiel_gutschein_und_gebuehr :
    pruefeAGB entwurfGutscheinUndGebuehr =
      [.gutscheinZwangUnzulaessig, .bearbeitungsgebuehrUnzulaessig, .originalverpackungUnzulaessig] ∧
    zulaessig entwurfGutscheinUndGebuehr = false := by
  decide

/-- Gegenbeispiel 2 (Fehlende Rücktrittsbelehrung): Fällt in Stufe 1 durch — und verlängert die
    Rücktrittsfrist des Kunden um zwölf Monate (bei Lieferung am 2. November 2026 auf 379 Tage, mit einem 29. Februar dazwischen 380), bei gleichzeitigem
    Wegfall jeder Wertersatzhaftung (§§ 12 Abs 1 und 15 Abs 4 Satz 2 FAGG). Die Rücksendekosten
    (§ 15 Abs 2) entfallen erst, wenn auch die Kosteninformation (§ 4 Abs 1 Z 9) fehlt. -/
def entwurfOhneBelehrung : OnlineShopAGB :=
  { musterAGB with hatRuecktrittsbelehrung := false }

theorem gegenbeispiel_ohne_belehrung :
    fehlendePflichtinhalte entwurfOhneBelehrung = [.fehltRuecktrittsbelehrung] ∧
    zulaessig entwurfOhneBelehrung = false ∧
    ruecktrittsfristTage
      { verbraucher := true, ort := .fernabsatz, erstabschluss := true,
        unerbetenerBesuchUnterDruck := false, ausnahme := .keine,
        ueberRuecktrittsrechtBelehrt := false, ueberRuecksendekostenBelehrt := true } ⟨2026, 11, 2⟩ = (379, 379) := by
  decide

/-- Gegenbeispiel 3 („Auf B-Ware/Gebrauchtware nur 1 Jahr Gewährleistung“ in AGB + „nur Reparatur“):
    Verstößt gegen § 3, § 10 Abs 4, § 12 Abs 2 VGG und § 9 KSchG (OGH RS0065562). -/
def entwurfGewaehrleistungGekuerzt : OnlineShopAGB :=
  { musterAGB with
    gewaehrleistungVerkuerztOderAusgeschlossen := true,
    wahlrechtEingeschraenkt := true }

theorem gegenbeispiel_gewaehrleistung_gekuerzt :
    pruefeAGB entwurfGewaehrleistungGekuerzt =
      [.gewaehrleistungUnzulaessigBeschraenkt, .wahlrechtUnzulaessigEingeschraenkt] ∧
    zulaessig entwurfGewaehrleistungGekuerzt = false := by
  decide

/-- Gegenbeispiel 4 („Ausführliche Produktbeschreibungen — daher kein Rücktrittsrecht“):
    Unzulässig nach OGH RS0135514 (5Ob168/24b, 2025). -/
def entwurfProduktinfoAusschluss : OnlineShopAGB :=
  { musterAGB with ruecktrittWegenProduktinfoAusgeschlossen := true }

theorem gegenbeispiel_produktinfo_ausschluss :
    pruefeAGB entwurfProduktinfoAusschluss = [.ruecktrittAusschlussWegenInfoUnzulaessig] ∧
    zulaessig entwurfProduktinfoAusschluss = false := by
  decide

/-- Gegenbeispiel 5 (Fehlende Rücksendekosten-Information & 30 Tage Rückzahlungsfrist):
    Verstößt gegen § 4 Abs 1 Z 9 / § 15 Abs 2 FAGG (Stufe 1) und gegen die 14-Tage-Rückzahlungsfrist
    des § 14 Abs 1 FAGG (Stufe 2). -/
def entwurfOhneKosteninfoUndSpaeteRueckzahlung : OnlineShopAGB :=
  { musterAGB with
    regeltRuecksendekosten := false,
    rueckzahlungsfristTage := 30 }

theorem gegenbeispiel_ohne_kosteninfo_und_spaete_rueckzahlung :
    fehlendePflichtinhalte entwurfOhneKosteninfoUndSpaeteRueckzahlung = [.fehltRuecksendekostenRegelung] ∧
    rechtsverstoesse entwurfOhneKosteninfoUndSpaeteRueckzahlung = [.rueckzahlungsfristZuLang] ∧
    zulaessig entwurfOhneKosteninfoUndSpaeteRueckzahlung = false := by
  decide

/-! ## Prüfbericht als Text (Seite „Ausprobieren“) -/

/-- Text und Norm zu jedem Mangel der Online-Shop-AGB. -/
def mangelBeschreibung : AgbMangel → String × String × String
  | .fehltRuecktrittsbelehrung =>
      ("Stufe 1 (Pflichtinhalt)", "§ 4 Abs 1 Z 8, § 12 Abs 1 FAGG (NOR40162338)",
       "Widerrufsbelehrung fehlt: Rücktrittsfrist verlängert sich auf 12 Monate + 14 Tage, Wertersatz entfällt (§ 15 Abs 4 Satz 2 FAGG).")
  | .fehltRuecksendekostenRegelung =>
      ("Stufe 1 (Pflichtinhalt)", "§ 4 Abs 1 Z 9, § 15 Abs 2 FAGG (NOR40162341)",
       "Information über die Tragung der Rücksendekosten fehlt: Verbraucher muss Rücksendekosten nicht tragen.")
  | .ruecktrittsfristZuKurz =>
      ("Stufe 2 (Rechtskonformität)", "§ 11 Abs 1 FAGG (NOR40162337)",
       "Rücktrittsfrist liegt unter der zwingenden gesetzlichen Frist von 14 Tagen.")
  | .rueckzahlungsfristZuLang =>
      ("Stufe 2 (Rechtskonformität)", "§ 14 Abs 1 FAGG (NOR40245433)",
       "Rückzahlungsfrist überschreitet die gesetzliche Höchstfrist von 14 Tagen.")
  | .gutscheinZwangUnzulaessig =>
      ("Stufe 2 (Rechtskonformität)", "§ 14 Abs 1 Satz 2 FAGG (NOR40245433)",
       "Erstattung nur als Gutschein, ohne ausdrückliche Vereinbarung mit dem Verbraucher, verstößt gegen die Pflicht zur Rückzahlung mit demselben Zahlungsmittel; die Vereinbarung prüft das Modell nicht.")
  | .bearbeitungsgebuehrUnzulaessig =>
      ("Stufe 2 (Rechtskonformität)", "§ 14 Abs 1, § 15 Abs 5 FAGG (NOR40245433, NOR40162341)",
       "Bearbeitungs- oder Wiedereinlagerungsgebühr bei Rücktritt ist unzulässig.")
  | .originalverpackungUnzulaessig =>
      ("Stufe 2 (Rechtskonformität)", "§ 11, § 15 Abs 4 FAGG (NOR40162337, NOR40162341)",
       "Bindung des Rücktrittsrechts an ungeöffnete Originalverpackung ist unzulässig.")
  | .gewaehrleistungUnzulaessigBeschraenkt =>
      ("Stufe 2 (Rechtskonformität)", "§ 3, § 10 Abs 4 VGG; § 9 KSchG (NOR40237864, NOR40279639, NOR40237225)",
       "Verkürzung oder Ausschluss der gesetzlichen Gewährleistung gegenüber Verbrauchern ist unzulässig.")
  | .wahlrechtUnzulaessigEingeschraenkt =>
      ("Stufe 2 (Rechtskonformität)", "§ 12 Abs 2 VGG; § 9 KSchG (NOR40279640, NOR40237225; einschlägig: OGH RS0065562)",
       "Einschränkung des Wahlrechts zwischen Verbesserung und Austausch ist unzulässig.")
  | .ruecktrittAusschlussWegenInfoUnzulaessig =>
      ("Stufe 2 (Rechtskonformität)", "§ 11, § 18 FAGG (NOR40162337, NOR40245435; OGH RS0135514)",
       "Ausschluss des Rücktrittsrechts wegen ausführlicher Produktbeschreibungen ist unzulässig.")

/-- Erzeugt die lesbare Fassung eines `OnlineShopAGB`-Werts direkt aus den Feldern (kein Auseinanderlaufen zwischen Text und Wert). -/
def formularText (titel : String) (a : OnlineShopAGB) : String :=
  String.intercalate "\n" [
    s!"ONLINE-SHOP-AGB: {titel}",
    "",
    s!"§ 1 Rücktrittsrecht: Frist {a.ruecktrittsfristTage} Tage; Widerrufsbelehrung: " ++
      (if a.hatRuecktrittsbelehrung then "vorhanden" else "FEHLT") ++
      "; Rücksendekosten-Information: " ++ (if a.regeltRuecksendekosten then "vorhanden" else "FEHLT") ++ ".",
    s!"§ 2 Rückzahlung: Frist {a.rueckzahlungsfristTage} Tage; Erstattung nur als Gutschein: " ++
      (if a.erstattungNurAlsGutschein then "ja" else "nein") ++
      "; Bearbeitungsgebühr bei Rücktritt: " ++ (if a.bearbeitungsgebuehrBeiRuecktritt then "ja" else "nein") ++
      "; Originalverpackung zwingend: " ++ (if a.originalverpackungZwingend then "ja" else "nein") ++ ".",
    "§ 3 Gewährleistung: Verkürzung/Ausschluss: " ++
      (if a.gewaehrleistungVerkuerztOderAusgeschlossen then "ja" else "nein") ++
      "; Wahlrecht eingeschränkt: " ++ (if a.wahlrechtEingeschraenkt then "ja" else "nein") ++ ".",
    "§ 4 Ausschluss wegen Produktinformationen: " ++
      (if a.ruecktrittWegenProduktinfoAusgeschlossen then "ja" else "nein") ++ "."
  ]

/-- Ein Mangel als nummerierter Block. -/
private def mangelBlock (nr : Nat) (m : AgbMangel) : String :=
  let (stufe, norm, text) := mangelBeschreibung m
  s!"[{nr}] {stufe} — {norm}\n    {text}"

/-- „1 Mangel“, sonst „n Mängel“. -/
def maengelText (n : Nat) : String := if n == 1 then "1 Mangel" else s!"{n} Mängel"

/-- Vollständiger Prüfbericht als Text (Stufe 1 und Stufe 2). -/
def bericht (titel : String) (a : OnlineShopAGB) : String :=
  let p := fehlendePflichtinhalte a
  let r := rechtsverstoesse a
  let alle := pruefeAGB a
  let ergebnis := if alle.isEmpty then "ZULÄSSIG im Modell (kein Mangel)" else s!"NICHT ZULÄSSIG im Modell ({maengelText alle.length})"
  let kopf := [
    s!"PRÜFBERICHT: {titel}",
    s!"Stufe 1 (Pflichtinhalte): {maengelText p.length}; Stufe 2 (Rechtskonformität): {maengelText r.length}.",
    s!"Ergebnis: {ergebnis}."
  ]
  let bloecke := alle.zipIdx.map fun (m, i) => mangelBlock (i + 1) m
  String.intercalate "\n" (kopf ++ (if bloecke.isEmpty then [] else [""] ++ bloecke) ++
    ["", "Keine Rechtsauskunft. Gilt nur im Modell."])

/-- Kombinierter Entwurf mit den übrigen fünf Mängeln (fehlende Belehrung, fehlende Kosteninfo,
    Rücktrittsfrist 7 Tage, Rückzahlungsfrist 30 Tage, Rücktritt wegen Produktinfo ausgeschlossen),
    damit alle zehn Mangelarten in den Berichten vorkommen. -/
def entwurfWeitere : OnlineShopAGB :=
  { musterAGB with
    hatRuecktrittsbelehrung := false,
    regeltRuecksendekosten := false,
    ruecktrittsfristTage := 7,
    rueckzahlungsfristTage := 30,
    ruecktrittWegenProduktinfoAusgeschlossen := true }

theorem entwurf_weitere_fuenf_maengel :
    pruefeAGB entwurfWeitere =
      [.fehltRuecktrittsbelehrung, .fehltRuecksendekostenRegelung, .ruecktrittsfristZuKurz,
       .rueckzahlungsfristZuLang, .ruecktrittAusschlussWegenInfoUnzulaessig] := by
  decide

/-- Befund: Die drei Entwürfe `entwurfGutscheinUndGebuehr`, `entwurfGewaehrleistungGekuerzt` und
    `entwurfWeitere` zeigen zusammen jede der zehn Mangelarten des Prüfers. -/
theorem entwuerfe_alle_mangelarten (m : AgbMangel) :
    m ∈ pruefeAGB entwurfGutscheinUndGebuehr ++ pruefeAGB entwurfGewaehrleistungGekuerzt ++
        pruefeAGB entwurfWeitere := by
  cases m <;> decide

#eval IO.println (formularText "AlpenKlang Elektronik GmbH (Entwurf mit unzulässigen Klauseln)" entwurfGutscheinUndGebuehr)
#eval IO.println (bericht "Entwurf mit Gutscheinzwang, Bearbeitungsgebühr und Originalverpackung" entwurfGutscheinUndGebuehr)
#eval IO.println (bericht "Muster-AGB (AlpenKlang Elektronik GmbH)" musterAGB)
#eval IO.println (bericht "Entwurf mit verkürzter Gewährleistung und eingeschränktem Wahlrecht" entwurfGewaehrleistungGekuerzt)
#eval IO.println (bericht "Weitere Mängel: Belehrung, Kosteninfo, Fristen und Produktinfo-Ausschluss" entwurfWeitere)

end AustrianLawLean.Pruefungen.OnlineShopAGB
