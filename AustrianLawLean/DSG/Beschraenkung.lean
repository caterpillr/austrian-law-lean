import AustrianLawLean.EMRK.Eingriff

/-!
# Datenschutzgrundrecht: Beschränkung durch Behörden in der Eingriffsschablone (§ 1 Abs 2 und 4 DSG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. DSG Art. 1 § 1 (`NOR40139563`, in Kraft seit 1. Jänner 2014). Das Modul ergänzt `DSG.Grundrecht` (Abs 1 bis 3) und ersetzt es nicht.

Zitate (wörtlich):

* **§ 1 Abs 2 DSG:** „Soweit die Verwendung von personenbezogenen Daten nicht im lebenswichtigen Interesse des Betroffenen oder mit seiner Zustimmung erfolgt, sind Beschränkungen des Anspruchs auf Geheimhaltung nur zur Wahrung überwiegender berechtigter Interessen eines anderen zulässig, und zwar bei Eingriffen einer staatlichen Behörde nur auf Grund von Gesetzen, die aus den in Art. 8 Abs. 2 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten (EMRK), BGBl. Nr. 210/1958, genannten Gründen notwendig sind. Derartige Gesetze dürfen die Verwendung von Daten, die ihrer Art nach besonders schutzwürdig sind, nur zur Wahrung wichtiger öffentlicher Interessen vorsehen und müssen gleichzeitig angemessene Garantien für den Schutz der Geheimhaltungsinteressen der Betroffenen festlegen. Auch im Falle zulässiger Beschränkungen darf der Eingriff in das Grundrecht jeweils nur in der gelindesten, zum Ziel führenden Art vorgenommen werden.“
* **§ 1 Abs 4 DSG:** „Beschränkungen der Rechte nach Abs. 3 sind nur unter den in Abs. 2 genannten Voraussetzungen zulässig.“ (Die Rechte nach Abs 3: Auskunft, Richtigstellung, Löschung.)
* **§ 1 Abs 5 DSG ist aufgehoben** (BGBl. I Nr. 51/2012; die bis 31. Dezember 2013 geltende Fassung, `NOR12017601`, hatte dort die Beschwerde gegen privatrechtlich eingerichtete Rechtsträger vor der Datenschutzkommission; Abs 5 entfällt seit 1. Jänner 2014). Der Auftrag, Abs 5 zu modellieren, geht daher ins Leere; geregelt ist der Rechtsschutz heute in § 24 DSG (siehe `DSG.Grundrecht`).

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze; die Entscheidungen im Volltext, soweit unten genannt):

* **VfGH G352/2021, 14. 12. 2023** (ECLI:AT:VFGH:2023:G352.2021; siehe `StPO.Sicherstellung` und `Praxisfaelle.Handysicherstellung`): Die Sicherstellung von Datenträgern bei bloßem Anfangsverdacht ohne richterliche Bewilligung verstoße gegen § 1 Abs 2 DSG iVm Art 8 Abs 2 EMRK; „Wirksamer Rechtsschutz setzt eine richterliche Kontrolle voraus“.
* **VfGH G223/2016, 29. 11. 2017** (siehe `StGG.Geheimnis`): Verkehrs-, Zugangs- und Standortdaten greifen „in das verfassungsgesetzlich gewährleistete Recht auf Datenschutz gem §1 Abs1 DSG 2000 iVm Art8 EMRK“ ein.
* **VfGH B1031/11, 29. 6. 2012** (Rechtssatz): „Keine Verletzung des Rechts auf Datenschutz gem §1 Abs1 DSG 2000 iVm Art8 EMRK. Ausdrückliche gesetzliche Ermächtigung; Eingriff auf die bloße Auskunftserteilung über die erfragten Daten beschränkt.“

## Modell

* **Anschluss an die Schablone (`sachverhalt`):** Ein Eingriff einer staatlichen Behörde nach § 1 Abs 2 wird als `EMRK.Eingriff.Sachverhalt` mit `art8` geprüft: Schutzbereich ist das schutzwürdige Interesse (Abs 1), die gesetzliche Grundlage ist die Wertung „auf Grund von Gesetzen“, das Ziel ist ein Ziel des Art 8 Abs 2 EMRK, und die Verhältnismäßigkeit ist die Verbindung der Wertungen überwiegende berechtigte Interessen und „in der gelindesten, zum Ziel führenden Art“ (Satz 3). **Lesart:** das gelindeste Mittel ist ein Teil der Verhältnismäßigkeit; kein Rechtssatz sagt es so (VfGH G352/2021 prüft die Verhältnismäßigkeit insgesamt).
* **Zustimmung und lebenswichtiges Interesse (`beschraenkung`):** Erfolgt die Verwendung mit Zustimmung oder im lebenswichtigen Interesse (Wertung `ja`), liegt keine Beschränkung vor (`keinEingriff`). Ist die Zustimmung offen, gilt sie **nicht** als erteilt: Die Prüfung läuft als Eingriff weiter und kann höchstens `offen` ergeben (Offen wirkt nie wie Zustimmung).
* **Abs 4 (`pruefeAbs4`):** Die Beschränkung der Rechte nach Abs 3 (`Recht`: Auskunft, Richtigstellung, Löschung) prüft dieselbe Schablone mit denselben Voraussetzungen wie Abs 2 (Wortlaut: „unter den in Abs. 2 genannten Voraussetzungen“).
* **Private** als Eingreifer sind hier nicht modelliert (Abs 2 Satz 1 verlangt für sie kein Gesetz; siehe `DSG.Grundrecht.beurteile`). Dieses Modul bleibt in AP 177 Teil 6 unverändert, obwohl `DSG.Grundrecht.Eingriff` dort auf dreiwertige Wertungen umgestellt wurde. Offen bleibt hier ein Punkt: `Lage.istBeschraenkung` behandelt eine offene `zustimmung` wie eine nicht erteilte und ist deshalb bei Verfeinerung nicht monoton (Kandidat für ein Folge-Issue zur Angleichung).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Alle Wertungen (`schutzwuerdigesInteresse`, `zustimmung`, `lebenswichtig`, `gesetz`, `zielVerfolgt`, `ueberwiegend`, `gelindestesMittel`) haben die Voreinstellung `offen`. Das Ergebnis ist das der Schablone (`EMRK.Eingriff.Ergebnis`), also mit Offen-Ausgang an der ersten offenen Stufe; ein feststehender Mangel schlägt das Offen (`gesetz_nein_verletzt`, `gelindestes_nein_verletzt`). **Offen ist nie gerechtfertigt** (`EMRK.Eingriff.gerechtfertigt_iff`).

## Befunde

* **Ein Gesetz ist unverzichtbar (`gesetz_nein_verletzt`):** Fehlt bei einer Behörde das Gesetz feststehend, ist der Eingriff verletzt, gleich wie die Interessenabwägung ausfällt.
* **Das gelindeste Mittel ist eigene Stufe der Verhältnismäßigkeit (`gelindestes_nein_verletzt`):** Ist es feststehend verneint, ist der Eingriff unverhältnismäßig, auch bei überwiegenden Interessen.
* **Zustimmung ist keine Beschränkung (`zustimmung_keine_beschraenkung`).**

## Nicht modelliert

* Die besonders schutzwürdigen Daten und die Garantien des Satzes 2 (Wertungen des Gesetzgebers; hier nur in die Verhältnismäßigkeit eingerechnet, nicht als eigene Stufe).
* Die Beschwerde und die Fristen (`DSG.Grundrecht`, § 24), die Rechte nach Abs 3 selbst (`DSGVO.Betroffenenrechte`), die Verarbeitung durch Private und durch den Arbeitgeber.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DSG.Beschraenkung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Eingriff (Sachverhalt Ziel Ergebnis Mangel Stufe art8 pruefe)

/-- Die Rechte des § 1 Abs 3 DSG, deren Beschränkung Abs 4 regelt. -/
inductive Recht where
  /-- Auskunft (Abs 3 Z 1). -/
  | auskunft
  /-- Richtigstellung (Abs 3 Z 2). -/
  | richtigstellung
  /-- Löschung (Abs 3 Z 2). -/
  | loeschung
  deriving DecidableEq, Repr

/-- Die Lage eines Eingriffs einer staatlichen Behörde in das Geheimhaltungsinteresse. -/
structure Lage where
  /-- Abs 1: Es besteht ein schutzwürdiges Interesse an der Geheimhaltung. -/
  schutzwuerdigesInteresse : Wertung := .offen
  /-- Abs 2 Satz 1: Die Verwendung erfolgt mit Zustimmung des Betroffenen. -/
  zustimmung : Wertung := .offen
  /-- Abs 2 Satz 1: Die Verwendung liegt im lebenswichtigen Interesse des Betroffenen. -/
  lebenswichtig : Wertung := .offen
  /-- Abs 2 Satz 1: Der Eingriff geschieht „auf Grund von Gesetzen“. -/
  gesetz : Wertung := .offen
  /-- Abs 2 Satz 1: Das Ziel des Gesetzes (Katalog des Art 8 Abs 2 EMRK); `none`: keines genannt. -/
  ziel : Option Ziel := none
  /-- Das Gesetz ist aus dem genannten Grund notwendig (Zielverfolgung). -/
  zielVerfolgt : Wertung := .offen
  /-- Abs 2 Satz 1: Die Beschränkung dient der Wahrung überwiegender berechtigter Interessen eines anderen. -/
  ueberwiegend : Wertung := .offen
  /-- Abs 2 Satz 3: Der Eingriff geschieht „in der gelindesten, zum Ziel führenden Art“. -/
  gelindestesMittel : Wertung := .offen

/-- Liegt eine Beschränkung vor? Mit Zustimmung oder im lebenswichtigen Interesse (`ja`) nicht; Offen oder `nein` gilt als Beschränkung (die Prüfung läuft weiter). -/
def Lage.istBeschraenkung (l : Lage) : Bool :=
  !(decide (l.zustimmung = .ja) || decide (l.lebenswichtig = .ja))

/-- Der Sachverhalt der Eingriffsschablone: Schutzbereich ist das schutzwürdige Interesse, Eingriff ist die Beschränkung, die Verhältnismäßigkeit ist das Kleene-„und“ von überwiegendem Interesse und gelindestem Mittel (Lesart, siehe Modulkopf). -/
def sachverhalt (l : Lage) : Sachverhalt Ziel :=
  { schutzbereich := l.schutzwuerdigesInteresse, eingriff := l.istBeschraenkung, gesetzlicheGrundlage := l.gesetz,
    ziel := l.ziel, zielVerfolgt := l.zielVerfolgt,
    verhaeltnismaessig := Wertung.und l.ueberwiegend l.gelindestesMittel }

/-- § 1 Abs 2: Die Beschränkung durch eine Behörde, geprüft mit der Schablone zu Art 8 EMRK. -/
def beschraenkung (l : Lage) : Ergebnis := pruefe art8 (sachverhalt l)

/-- § 1 Abs 4: Die Beschränkung eines Rechts nach Abs 3 ist „nur unter den in Abs. 2 genannten Voraussetzungen“ zulässig: dieselbe Prüfung. -/
def pruefeAbs4 (_ : Recht) (l : Lage) : Ergebnis := beschraenkung l

/-! ## Sätze -/

/-- **Satz (Abs 4 wie Abs 2):** Für jedes Recht des Abs 3 gelten die Voraussetzungen des Abs 2. Das ist eine Setzung des Modells (`pruefeAbs4` ist als `pruefe` des Abs 2 definiert), `rfl`. -/
theorem abs4_wie_abs2 (r : Recht) (l : Lage) : pruefeAbs4 r l = beschraenkung l := rfl

/-- **Satz (Gesetz ist unverzichtbar):** Besteht ein schutzwürdiges Interesse, liegt eine Beschränkung vor und fehlt das Gesetz feststehend, ist der Eingriff verletzt, gleich wie die übrigen Wertungen ausfallen. -/
theorem gesetz_nein_verletzt (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hb : l.istBeschraenkung = true)
    (hg : l.gesetz = .nein) : beschraenkung l = .verletzt .keineGesetzlicheGrundlage := by
  exact EMRK.Eingriff.ohne_grundlage_verletzt art8 (sachverhalt l) hs hb hg

/-- **Satz (gelindestes Mittel):** Sind Interesse, Beschränkung, Gesetz, Ziel (im Katalog) und Zielverfolgung gegeben, aber das gelindeste Mittel feststehend verneint, ist der Eingriff unverhältnismäßig, auch bei überwiegendem Interesse. -/
theorem gelindestes_nein_verletzt (l : Lage) (z : Ziel) (hz : l.ziel = some z) (hk : z ∈ art8.ziele)
    (hs : l.schutzwuerdigesInteresse = .ja) (hb : l.istBeschraenkung = true) (hg : l.gesetz = .ja)
    (hv : l.zielVerfolgt = .ja) (hm : l.gelindestesMittel = .nein) :
    beschraenkung l = .verletzt .unverhaeltnismaessig := by
  have hzz : EMRK.Eingriff.zielZulaessig art8 (sachverhalt l) = true := by
    simp [EMRK.Eingriff.zielZulaessig, sachverhalt, hz, hk]
  have hvm : (sachverhalt l).verhaeltnismaessig = .nein := by
    simp only [sachverhalt, hm]
    cases l.ueberwiegend <;> rfl
  have h1 : (sachverhalt l).gesetzlicheGrundlage = .ja := hg
  have h2 : (sachverhalt l).zielVerfolgt = .ja := hv
  have h3 : (sachverhalt l).schutzbereich = .ja := hs
  have h4 : (sachverhalt l).eingriff = true := hb
  have hmg : EMRK.Eingriff.mangel? art8 (sachverhalt l) = some .unverhaeltnismaessig := by
    unfold EMRK.Eingriff.mangel?
    simp [h1, h2, hzz, hvm]
  unfold beschraenkung EMRK.Eingriff.pruefe
  simp [h3, h4, hmg]

/-- **Satz (Zustimmung ist keine Beschränkung):** Mit Zustimmung (`ja`) und schutzwürdigem Interesse liegt kein Eingriff vor, gleich wie die übrigen Wertungen ausfallen. -/
theorem zustimmung_keine_beschraenkung (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hz : l.zustimmung = .ja) :
    beschraenkung l = .keinEingriff := by
  simp [beschraenkung, pruefe, EMRK.Eingriff.pruefe, sachverhalt, hs, Lage.istBeschraenkung, hz]

/-- **Satz (offene Zustimmung ist keine Zustimmung):** Ist die Zustimmung offen und das Gesetz verneint, ist der Eingriff trotzdem verletzt: Offen wirkt nie wie Zustimmung. -/
theorem offene_zustimmung_nicht_zustimmung (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hz : l.zustimmung = .offen)
    (hl : l.lebenswichtig = .offen) (hg : l.gesetz = .nein) : beschraenkung l = .verletzt .keineGesetzlicheGrundlage := by
  apply gesetz_nein_verletzt l hs _ hg
  simp [Lage.istBeschraenkung, hz, hl]

/-- **Satz (ohne schutzwürdiges Interesse nicht betroffen):** Fehlt das schutzwürdige Interesse feststehend, ist das Grundrecht nicht betroffen (nicht: der Eingriff ist erlaubt). -/
theorem ohne_interesse_nicht_betroffen (l : Lage) (h : l.schutzwuerdigesInteresse = .nein) :
    beschraenkung l = .nichtBetroffen := by
  simp [beschraenkung, pruefe, EMRK.Eingriff.pruefe, sachverhalt, h]

/-! ## Beispiele -/

/-- Ein vollständig bejahter Fall einer Behörde (für die Beispiele): Gesetz, Ziel Verbrechensverhütung, Zielverfolgung, überwiegendes Interesse und gelindestes Mittel `ja`. -/
def beispiel : Lage :=
  { schutzwuerdigesInteresse := .ja, zustimmung := .nein, lebenswichtig := .nein, gesetz := .ja,
    ziel := some .verbrechensverhuetung, zielVerfolgt := .ja, ueberwiegend := .ja, gelindestesMittel := .ja }

/-- Beispiel: Alles `ja`: gerechtfertigt; gelindestes Mittel `nein`: verletzt; gelindestes Mittel offen: offen an der Verhältnismäßigkeit; Gesetz `nein`: verletzt (auch bei offenem gelindestem Mittel); Zustimmung: kein Eingriff; kein Interesse: nicht betroffen. -/
example :
    beschraenkung beispiel = .gerechtfertigt ∧
    beschraenkung { beispiel with gelindestesMittel := .nein } = .verletzt .unverhaeltnismaessig ∧
    beschraenkung { beispiel with gelindestesMittel := .offen } = .offen .verhaeltnismaessigkeit ∧
    beschraenkung { beispiel with gesetz := .nein, gelindestesMittel := .offen } = .verletzt .keineGesetzlicheGrundlage ∧
    beschraenkung { beispiel with zustimmung := .ja } = .keinEingriff ∧
    beschraenkung { beispiel with schutzwuerdigesInteresse := .nein } = .nichtBetroffen := by decide

/-- Beispiel (Ziel): Ein Ziel außerhalb des Katalogs (Ansehen der Rechtsprechung steht nicht in Art 8 Abs 2) ergibt `keinLegitimesZiel`; kein Ziel genannt ebenso. -/
example :
    beschraenkung { beispiel with ziel := some .ansehenDerRechtsprechung } = .verletzt .keinLegitimesZiel ∧
    beschraenkung { beispiel with ziel := none } = .verletzt .keinLegitimesZiel := by decide

/-- Beispiel (Abs 4): Die Löschung wird unter denselben Voraussetzungen beschränkt wie die Auskunft. -/
example : pruefeAbs4 .loeschung beispiel = pruefeAbs4 .auskunft beispiel := rfl

end AustrianLawLean.DSG.Beschraenkung
