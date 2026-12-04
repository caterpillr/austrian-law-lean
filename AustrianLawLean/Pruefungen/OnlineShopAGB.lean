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
    Rücktrittsfrist des Kunden von 14 auf 379 Tage (12 Monate + 14 Tage), bei gleichzeitigem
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
        ueberRuecktrittsrechtBelehrt := false, ueberRuecksendekostenBelehrt := true } = 379 := by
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

end AustrianLawLean.Pruefungen.OnlineShopAGB
