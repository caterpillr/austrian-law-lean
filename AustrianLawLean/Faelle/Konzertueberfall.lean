import AustrianLawLean.VOG.Anspruch
import AustrianLawLean.VOG.Leistungen
import AustrianLawLean.VOG.Ausschluss
import AustrianLawLean.VOG.Antrag
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.ABGB.Schadenersatz

/-!
# Fall 6.13: Der Überfall nach dem Konzert

## Sachverhalt

Nora, österreichische Staatsbürgerin, wird im März 2026 nach einem Konzert in Graz von einem Unbekannten
niedergeschlagen. Er wollte sie verletzen (Verletzungsvorsatz). Diagnose: Kieferbruch, 40 Tage
Heilungsdauer; Beschwerden hat sie länger als drei Monate. Nora zeigt die Tat sofort an, hilft der Polizei bei
der Befragung und erklärt, sich dem Strafverfahren als Privatbeteiligte anzuschließen. Der Täter wird nicht
ausgeforscht. Im Dezember 2026 (neun Monate nach der Tat) stellt sie beim Bundesamt für Soziales und
Behindertenwesen einen Antrag auf Verdienstentgang und die Pauschalentschädigung für Schmerzengeld.

Fragen dazu: Ist Nora Opfer im Sinn der Strafprozessordnung, und gehört sie zum Kreis des
Verbrechensopfergesetzes, obwohl der Täter unbekannt ist? Was bekommt sie als Pauschale? Was wäre, wenn
sie den Antrag erst vier Jahre nach der Tat gestellt hätte? Was ändert sich, wenn der Täter später ausgeforscht
wird und schon 1 500 Euro Schmerzengeld gezahlt hat? Und wie wäre es, wenn Nora selbst an einer Rauferei
beteiligt gewesen wäre, oder wenn ein Radfahrer sie fahrlässig verletzt hätte?

## Was der Fall zeigt

Der Fall verbindet das Verbrechensopfergesetz mit dem Opferbegriff der StPO (`StPO.Rechte`), der
Körperverletzung im StGB (`StGB.Delikte`) und dem zivilen Schmerzengeld (`ABGB.Schadenersatz`).

* **Opfer nach StPO und Kreis nach VOG:** Nora ist Opfer nach § 65 Z 1 lit a StPO (vorsätzliche Straftat
  mit Gewalt) und mit der Erklärung Privatbeteiligte. Die Hilfe nach dem VOG hängt davon aber nicht ab: Sie
  braucht eine Handlung nach § 1 Abs 1 Z 1 VOG, hier die vorsätzliche schwere Körperverletzung (§ 84 Abs 4
  StGB, sechs Monate bis fünf Jahre), und der unbekannte Täter schadet nach § 1 Abs 2 Z 3 nicht
  (`nora_anspruch`).
* **Pauschale 4 000 Euro:** Der Kieferbruch ist eine schwere Körperverletzung (mehr als 24 Tage), die
  Gesundheitsschädigung dauert länger als drei Monate: 4 000 Euro nach § 6a Abs 1 VOG. Ein leichter
  Faustschlag wäre dagegen eine VOG-Tat, aber ohne Pauschale (`nora_pauschale`).
* **Die Frist:** Im Monat 9 ist der Antrag binnen drei Jahren; der Verdienstentgang beginnt mit dem Monat, in dem
  die Voraussetzungen erfüllt sind. Nach vier Jahren (Monat 48) gäbe es ihn erst ab Monat 49; die Pauschale
  ist dann im Gesetz nicht geregelt (`nora_frist`).
* **Der Täter zahlt vorweg:** Hat der Täter schon 1 500 Euro gezahlt, zahlt der Bund 2 500 Euro
  (VwGH 2011/11/0102), und diese Summe geht nach § 12 VOG als Forderung auf den Bund über. Im Zivilrecht
  bleibt das Schmerzengeld nach § 1325 ABGB der Anspruch gegen den Täter; das Modell zählt die Summe der
  Posten (`nora_taeter_zahlt`).
* **Raufhandel und Fahrlässigkeit:** Hätte Nora an einer Rauferei teilgenommen, wäre sie von allen
  Leistungen ausgeschlossen (§ 8 Abs 1 Z 3); eine bloß fahrlässige Verletzung ist keine Tat nach § 1
  Abs 1 Z 1, auch wenn sie schwere Folgen hat (`nora_varianten`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
VOG §§ 1, 2, 6a, 12, 16 (`NOR40218026`, `NOR40170135`, `NOR40149735`, `NOR40149746`, `NOR40278485`),
§ 8 (`NOR40218027`), § 10 (`NOR40218028`); die Opferrechte der StPO in `StPO.Rechte`, die
Körperverletzung in `StGB.Delikte` (§§ 83, 84, 88 StGB), das Schmerzengeld in `ABGB.Schadenersatz`
(§ 1325 ABGB).

## Nicht modelliert

* Verfahren beim Bundesamt für Soziales und Behindertenwesen (§ 9), Sachverständigenbeweis, Beweismaß
  „mit Wahrscheinlichkeit“, Höhe des Verdienstentganges und der übrigen Leistungen (§§ 3 bis 7), die
  einkommensabhängige Zusatzleistung.
* Krisenintervention (§ 4a) und die Kosten psychotherapeutischer Behandlung (§ 4 Abs 5, ohne Frist nach § 10 Abs 1 Satz 4), Handlungen vor dem 1. April 2013
  (§ 16 Abs 13), die tatsächliche Höhe des zivilen Schmerzengeldes (Ermessen des Gerichts).
* Dass im Strafverfahren ein Privatbeteiligtenanschluss zugleich das zivile Schmerzengeld sichert; die
  Folgen des Anschlusses für § 12 VOG im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.13: §§ 1, 2, 6a, 8, 10, 12 VOG mit § 65 StPO, §§ 83, 84, 88 StGB, § 1325 ABGB | `nora_anspruch`, `nora_pauschale`, `nora_frist`, `nora_taeter_zahlt`, `nora_varianten`

namespace AustrianLawLean.Faelle.Konzertueberfall

open VOG VOG.Anspruch VOG.Leistungen

/-- Noras Verletzung: Verletzungsvorsatz, 40 Tage Heilungsdauer, schwere Körperverletzung (§ 84). -/
def verletzung : StGB.Delikte.Koerperverletzung := schwereKv

/-- Nora: österreichische Staatsbürgerin seit jeher, Tat im Inland. -/
def nora : Person := { staat := .oesterreich false, tatort := .inland }

/-- Nora als Betroffene im Sinn der StPO: Gewalt durch vorsätzliche Straftat, Erklärung wirksam. -/
def noraStpo : StPO.Rechte.Betroffener :=
  { gewaltDrohungSexuellAbhaengigkeit := true, erklaerungWirksam := true }

/-- Teil 1: Nora ist Opfer und Privatbeteiligte nach der StPO; die Strafdrohung ist sechs Monate bis fünf Jahre
    (§ 84 Abs 4 StGB), also mehr als sechs Monate; sie gehört zum Kreis des VOG (Körperverletzung durch
    eine VOG-Tat, Inlandstat, Staatsbürgerin), auch wenn der Täter unbekannt ist (kein Merkmal der Prüfung). -/
theorem nora_anspruch :
    StPO.Rechte.istOpfer noraStpo = true ∧ StPO.Rechte.istPrivatbeteiligter noraStpo = true ∧
    StGB.Delikte.strafrahmenKv verletzung = .freiheitsstrafeMonate 6 60 ∧
    (handlungKv verletzung).istVogTat = true ∧
    anspruchsberechtigt nora .koerperverletzung (handlungKv verletzung) = true := by
  decide

/-- Teil 2: Pauschale 4 000 Euro (schwere Körperverletzung, länger als drei Monate); ein Faustschlag mit vier
    Tagen Heilungsdauer ist eine VOG-Tat, bekommt aber keine Pauschale. -/
theorem nora_pauschale :
    StGB.Delikte.istSchwereKv verletzung = true ∧
    pauschaleCent verletzung true false 0 = some 400000 ∧
    (handlungKv faustschlag).istVogTat = true ∧ pauschaleCent faustschlag false false 0 = none := by
  decide

/-- Der Antrag auf Verdienstentgang: Tat im Monat 0 (März 2026), Voraussetzungen ab Monat 1, Antrag im
    Monat 9 (Dezember 2026). -/
def antrag : Antrag.Antrag :=
  { leistung := .verdienstentgang, monatEreignis := 0, monatAntrag := 9, monatVoraussetzungen := 1,
    kostenNach4Abs5 := false, tattag := ⟨2026, 3, 15⟩ }

/-- Teil 3: Der Antrag im Monat 9 beginnt im Monat 1; im Monat 48 gestellt, erst im Monat 49; die Pauschale ist
    bei verspätetem Antrag nicht geregelt. -/
theorem nora_frist :
    Antrag.beginn antrag = .abMonat 1 ∧
    Antrag.beginn { antrag with monatAntrag := 48 } = .abMonat 49 ∧
    Antrag.beginn { antrag with leistung := .pauschalentschaedigung } = .abMonat 1 ∧
    Antrag.beginn { antrag with leistung := .pauschalentschaedigung, monatAntrag := 48 }
      = .nichtGeregelt := by
  decide

/-- Zivilrechtliche Seite: Schmerzengeld 1 500 Euro vom Täter verlangt und gezahlt (ABGB § 1325). -/
def zivil : ABGB.Schadenersatz.Koerperverletzung :=
  { heilungskosten := 0, entgangenerVerdienst := 0, kuenftigerVerdienst := 0, erwerbsunfaehig := false,
    schmerzengeld := 150000, schmerzengeldVerlangt := true }

/-- Teil 4: Hat der Täter 1 500 Euro gezahlt, leistet der Bund 2 500 Euro und fordert höchstens diese vom
    Täter. Täter und Bund zusammen ergeben genau die Pauschale. -/
theorem nora_taeter_zahlt :
    zivil.summe = 150000 ∧ bundLeistungCent betrag4000 zivil.summe = 250000 ∧
    zivil.summe + bundLeistungCent betrag4000 zivil.summe = betrag4000 ∧
    uebergangCent 250000 betrag4000 = 250000 := by
  decide

/-- Teil 5 (Varianten): Mit Beteiligung an einer Rauferei ist Nora von allen Leistungen ausgeschlossen
    (§ 8 Abs 1 Z 3); bei bloß fahrlässiger Verletzung gibt es auch bei schwerer Folge keine VOG-Tat (und
    daher keine Pauschale). **Annahme:** Nora hat sich nicht grob fahrlässig der Gefahr ausgesetzt
    (`grobAusgesetzt := .nein`); ohne diese Entscheidung bliebe der Ausschluss ohne Raufhandel `offen`
    (nicht entschieden), nie „nicht ausgeschlossen“. Die Rauferei schließt auch bei offener Wertung aus. -/
theorem nora_varianten :
    Ausschluss.opferAusgeschlossenW { raufhandel := true } .pauschalentschaedigung = .ja ∧
    Ausschluss.opferAusgeschlossenW { grobAusgesetzt := .nein } .pauschalentschaedigung = .nein ∧
    Ausschluss.opferAusgeschlossenW {} .pauschalentschaedigung = .offen ∧
    (handlungKv { verletzung with schuld := .grobeFahrlaessigkeit }).istVogTat = false ∧
    pauschaleCent { verletzung with schuld := .grobeFahrlaessigkeit } true false 0 = none := by
  decide

end AustrianLawLean.Faelle.Konzertueberfall
