import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.DSG.Grundrecht
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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
* **Zustimmung und lebenswichtiges Interesse (`beschraenkung`, `Lage.istBeschraenkung`; AP 208, Issue #752):** Erfolgt die Verwendung mit Zustimmung oder im lebenswichtigen Interesse (Wertung `ja`), liegt keine Beschränkung vor (`keinEingriff`). `istBeschraenkung` ist eine dreiwertige Wertung (Kleene: „nicht (Zustimmung oder lebenswichtig)“): `ja` bei beiden `nein`, `nein` bei einem `ja`, sonst `offen`. Ist sie `offen` und das schutzwürdige Interesse bejaht, ist das Ergebnis der eigene Ausgang `Ergebnis.offenBeschraenkung`: Eine offene Zustimmung gilt weder als erteilt noch als nicht erteilt (Offen wirkt nie wie Zustimmung und nie wie fehlende Zustimmung), auch nicht bei feststehend fehlendem Gesetz, denn mit Zustimmung gäbe es keinen Eingriff (`offene_zustimmung_offen`). Bei fehlendem oder offenem schutzwürdigem Interesse hängt das Ergebnis nicht am Eingriff (`nichtBetroffen`, `offen` am Schutzbereich). Bisher (bis 11. 12. 2026) wurde die offene Zustimmung wie eine nicht erteilte behandelt; das war nicht monoton (Beschränkung, Gesetz `nein`: `verletzt`, nach Verfeinerung auf Zustimmung `ja`: `keinEingriff`). Bei entschiedener Zustimmung und entschiedenem lebenswichtigem Interesse ist alles wie bisher (`istBeschraenkung_wie_bisher`, `beschraenkung_wie_bisher`); Monotonie, Bestimmtheitserhalt und Exaktheit sind bewiesen (`Lage.istBeschraenkung_monoton`, `beschraenkung_bestimmt_bleibt`, `beschraenkung_exakt`), in der Sprache der Schnittstelle `Grundlagen.WertungSchnittstelle` als `beschraenkung_monoton` und `Lage.istBeschraenkung_exakt` (Exaktheit der Gesamtfunktion `beschraenkung` ist nur für den Ausgang `offenBeschraenkung` bewiesen, nicht für `offen` je Stufe der Schablone).
* **Abs 4 (`pruefeAbs4`):** Die Beschränkung der Rechte nach Abs 3 (`Recht`: Auskunft, Richtigstellung, Löschung) prüft dieselbe Schablone mit denselben Voraussetzungen wie Abs 2 (Wortlaut: „unter den in Abs. 2 genannten Voraussetzungen“).
* **Private** als Eingreifer sind hier nicht modelliert (Abs 2 Satz 1 verlangt für sie kein Gesetz; siehe `DSG.Grundrecht.beurteile`). Das `Ergebnis` dieses Moduls ist ein eigener Typ (die Ausgänge der Schablone plus `offenBeschraenkung`; `Ergebnis.ofSchablone`): Seit AP 204 ist `EMRK.Eingriff.Sachverhalt.eingriff` eine `Wertung` und die Schablone hat die Stufe `eingriff` (`Ergebnis.offen .eingriff`); dieses Modul reicht der Schablone aber weiter nur `ja` oder `nein` (`sachverhalt l (decide (b ≠ .nein))`) und behält `offenBeschraenkung` für die offene Beschränkung: Der Ausgang ist derselbe wie `offen .eingriff` bei bejahtem Schutzbereich (`offenBeschraenkung_gdw`); ihn auf die Stufe der Schablone zurückzuführen ist eine mögliche Vereinfachung, die hier nicht vorgenommen wurde (Verhalten und Aufrufer bleiben unverändert).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Alle Wertungen (`schutzwuerdigesInteresse`, `zustimmung`, `lebenswichtig`, `gesetz`, `zielVerfolgt`, `ueberwiegend`, `gelindestesMittel`) haben die Voreinstellung `offen`. Das Ergebnis ist das der Schablone (`EMRK.Eingriff.Ergebnis`), also mit Offen-Ausgang an der ersten offenen Stufe; ein feststehender Mangel schlägt das Offen (`gesetz_nein_verletzt`, `gelindestes_nein_verletzt`). **Offen ist nie gerechtfertigt** (`EMRK.Eingriff.gerechtfertigt_iff`); `offenBeschraenkung` ist es ebenso wenig.

## Befunde

* **Ein Gesetz ist unverzichtbar (`gesetz_nein_verletzt`):** Fehlt bei einer Behörde das Gesetz feststehend, ist der Eingriff verletzt, gleich wie die Interessenabwägung ausfällt.
* **Das gelindeste Mittel ist eigene Stufe der Verhältnismäßigkeit (`gelindestes_nein_verletzt`):** Ist es feststehend verneint, ist der Eingriff unverhältnismäßig, auch bei überwiegenden Interessen.
* **Zustimmung ist keine Beschränkung (`zustimmung_keine_beschraenkung`, `lebenswichtig_keine_beschraenkung`).**
* **Offene Zustimmung (`offene_zustimmung_offen`, `offenBeschraenkung_gdw`):** `offenBeschraenkung` kommt genau bei bejahtem schutzwürdigem Interesse und offenem `istBeschraenkung` heraus.

## Nicht modelliert

* Die besonders schutzwürdigen Daten und die Garantien des Satzes 2 (Wertungen des Gesetzgebers; hier nur in die Verhältnismäßigkeit eingerechnet, nicht als eigene Stufe).
* Die Beschwerde und die Fristen (`DSG.Grundrecht`, § 24), die Rechte nach Abs 3 selbst (`DSGVO.Betroffenenrechte`), die Verarbeitung durch Private und durch den Arbeitgeber.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DSG.Beschraenkung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (entscheideWertung entscheideWertung_ne_offen entscheideWertung_verfeinert)
open AustrianLawLean.DSG
open AustrianLawLean.EMRK.Eingriff (Sachverhalt Ziel Mangel Stufe art8 pruefe)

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

/-- Informationsordnung auf `Lage`: jede Wertung von `l` ist in `l'` entweder geblieben oder, wenn sie offen war, entschieden; das genannte Ziel bleibt gleich. -/
def Lage.Verfeinert (l l' : Lage) : Prop :=
  Wertung.Verfeinert l.schutzwuerdigesInteresse l'.schutzwuerdigesInteresse ∧
  Wertung.Verfeinert l.zustimmung l'.zustimmung ∧
  Wertung.Verfeinert l.lebenswichtig l'.lebenswichtig ∧
  Wertung.Verfeinert l.gesetz l'.gesetz ∧
  l.ziel = l'.ziel ∧
  Wertung.Verfeinert l.zielVerfolgt l'.zielVerfolgt ∧
  Wertung.Verfeinert l.ueberwiegend l'.ueberwiegend ∧
  Wertung.Verfeinert l.gelindestesMittel l'.gelindestesMittel

/-- Liegt eine Beschränkung vor? Dreiwertig nach Kleene: keine Beschränkung (`nein`), wenn die Verwendung mit Zustimmung oder im lebenswichtigen Interesse erfolgt (eine der beiden Wertungen `ja`);
    Beschränkung (`ja`), wenn beide `nein` sind; sonst `offen` (eine der beiden Wertungen ist offen und keine ist `ja`). Eine offene Zustimmung gilt weder als erteilt noch als nicht erteilt. -/
def Lage.istBeschraenkung (l : Lage) : Wertung :=
  Wertung.nicht (Wertung.oder l.zustimmung l.lebenswichtig)

/-- Der Sachverhalt der Eingriffsschablone bei angenommenem Eingriff (`eingriff`): Schutzbereich ist das schutzwürdige Interesse, die Verhältnismäßigkeit ist das Kleene-„und“ von überwiegendem Interesse und gelindestem Mittel (Lesart, siehe Modulkopf). -/
def sachverhalt (l : Lage) (eingriff : Bool) : Sachverhalt Ziel :=
  { schutzbereich := l.schutzwuerdigesInteresse, eingriff := Wertung.ofBool eingriff, gesetzlicheGrundlage := l.gesetz,
    ziel := l.ziel, zielVerfolgt := l.zielVerfolgt,
    verhaeltnismaessig := Wertung.und l.ueberwiegend l.gelindestesMittel }

/-- Das Ergebnis der Prüfung: die Ausgänge der Schablone (`EMRK.Eingriff.Ergebnis`) und zusätzlich `offenBeschraenkung`: Ob überhaupt eine Beschränkung vorliegt, hängt an einer offenen Zustimmung oder einem offenen lebenswichtigen Interesse (`Lage.istBeschraenkung = Wertung.offen`)
    bei eröffnetem Schutzbereich. Dieser Ausgang ist weder „keine Beschränkung“ noch „Beschränkung“, nie „gerechtfertigt“ und nie „verletzt“. -/
inductive Ergebnis where
  | nichtBetroffen
  | keinEingriff
  | verletzt (grund : Mangel)
  | gerechtfertigt
  /-- Nicht entschieden: die Stufe der Schablone, an der es hängt. -/
  | offen (stufe : Stufe)
  /-- Nicht entschieden: Zustimmung oder lebenswichtiges Interesse (Abs 2 Satz 1) sind offen, ob eine Beschränkung vorliegt. -/
  | offenBeschraenkung
  deriving DecidableEq, Repr

/-- Die Ausgänge der Schablone als Ausgänge dieses Moduls. -/
def Ergebnis.ofSchablone : EMRK.Eingriff.Ergebnis → Ergebnis
  | .nichtBetroffen => .nichtBetroffen
  | .keinEingriff => .keinEingriff
  | .verletzt m => .verletzt m
  | .gerechtfertigt => .gerechtfertigt
  | .offen st => .offen st

/-- Zwei Ergebnisse gleich bis auf den Grund einer Verletzung (wie `EMRK.Eingriff.Ergebnis.GleichBisAufGrund`). -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  e = e' ∨ ∃ m m', e = .verletzt m ∧ e' = .verletzt m'

/-- § 1 Abs 2: Die Beschränkung durch eine Behörde, geprüft mit der Schablone zu Art 8 EMRK. Ob eine Beschränkung vorliegt, richtet sich nach `Lage.istBeschraenkung`: `ja` prüft mit Eingriff, `nein` ohne Eingriff (`keinEingriff`).
    Ist sie `offen` und das schutzwürdige Interesse bejaht, ist das Ergebnis `offenBeschraenkung` (auch bei feststehend fehlendem Gesetz: mit Zustimmung gäbe es gar keinen Eingriff).
    Ist das schutzwürdige Interesse `nein` oder `offen`, hängt das Ergebnis nicht am Eingriff und die Schablone entscheidet (`nichtBetroffen` oder `offen` am Schutzbereich). -/
def beschraenkung (l : Lage) : Ergebnis :=
  match l.schutzwuerdigesInteresse, l.istBeschraenkung with
  | .ja, .offen => .offenBeschraenkung
  | _, b => .ofSchablone (pruefe art8 (sachverhalt l (decide (b ≠ .nein))))

/-- § 1 Abs 4: Die Beschränkung eines Rechts nach Abs 3 ist „nur unter den in Abs. 2 genannten Voraussetzungen“ zulässig: dieselbe Prüfung. -/
def pruefeAbs4 (_ : Recht) (l : Lage) : Ergebnis := beschraenkung l

/-! ## Sätze -/

/-- **Satz (Abs 4 wie Abs 2):** Für jedes Recht des Abs 3 gelten die Voraussetzungen des Abs 2. Das ist eine Setzung des Modells (`pruefeAbs4` ist als `beschraenkung` des Abs 2 definiert), `rfl`. -/
theorem abs4_wie_abs2 (r : Recht) (l : Lage) : pruefeAbs4 r l = beschraenkung l := rfl

/-- Hilfssatz: Bei bejahtem schutzwürdigem Interesse und feststehender Beschränkung ist das Ergebnis das der Schablone mit Eingriff. -/
theorem beschraenkung_ja (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hb : l.istBeschraenkung = .ja) :
    beschraenkung l = .ofSchablone (pruefe art8 (sachverhalt l true)) := by
  simp [beschraenkung, hs, hb]

/-- Hilfssatz: Bei bejahtem schutzwürdigem Interesse und feststehend fehlender Beschränkung ist das Ergebnis das der Schablone ohne Eingriff. -/
theorem beschraenkung_nein (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hb : l.istBeschraenkung = .nein) :
    beschraenkung l = .ofSchablone (pruefe art8 (sachverhalt l false)) := by
  simp [beschraenkung, hs, hb]

/-- **Satz (Verhaltenserhalt):** Sind Zustimmung und lebenswichtiges Interesse entschieden (nicht `offen`), ist `istBeschraenkung` genau der frühere Wahrheitswert (kein `ja` bei beiden: Beschränkung). -/
theorem istBeschraenkung_wie_bisher (l : Lage) (hz : l.zustimmung ≠ .offen) (hl : l.lebenswichtig ≠ .offen) :
    l.istBeschraenkung = Wertung.ofBool (!(decide (l.zustimmung = .ja) || decide (l.lebenswichtig = .ja))) := by
  cases h1 : l.zustimmung <;> cases h2 : l.lebenswichtig <;>
    simp_all [Lage.istBeschraenkung, Wertung.oder, Wertung.nicht, Wertung.ofBool]

/-- **Satz (Verhaltenserhalt, `beschraenkung`):** Sind Zustimmung und lebenswichtiges Interesse entschieden, liefert `beschraenkung` das Ergebnis der Schablone mit dem früheren Eingriffs-Wahrheitswert (nie `offenBeschraenkung`). -/
theorem beschraenkung_wie_bisher (l : Lage) (hz : l.zustimmung ≠ .offen) (hl : l.lebenswichtig ≠ .offen) :
    beschraenkung l = .ofSchablone
      (pruefe art8 (sachverhalt l (!(decide (l.zustimmung = .ja) || decide (l.lebenswichtig = .ja))))) := by
  have h := istBeschraenkung_wie_bisher l hz hl
  unfold beschraenkung
  rw [h]
  cases hs : l.schutzwuerdigesInteresse <;>
    cases h1 : l.zustimmung <;> cases h2 : l.lebenswichtig <;> simp_all [Wertung.ofBool]

/-- **Satz (Monotonie, `istBeschraenkung`):** Eine Verfeinerung von Zustimmung und lebenswichtigem Interesse verfeinert die Wertung, ob eine Beschränkung vorliegt: Eine offene Zustimmung kippt nie von „Beschränkung“ auf „keine Beschränkung“ ohne dass `istBeschraenkung` offen war. -/
theorem Lage.istBeschraenkung_monoton {l l' : Lage} (h : l.Verfeinert l') :
    Wertung.Verfeinert l.istBeschraenkung l'.istBeschraenkung := by
  obtain ⟨_, hz, hl, _⟩ := h
  exact Wertung.nicht_mono (Wertung.oder_mono hz hl)

/-- **Satz (Gesetz ist unverzichtbar):** Besteht ein schutzwürdiges Interesse, liegt eine Beschränkung vor (`istBeschraenkung = ja`) und fehlt das Gesetz feststehend, ist der Eingriff verletzt, gleich wie die übrigen Wertungen ausfallen. -/
theorem gesetz_nein_verletzt (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hb : l.istBeschraenkung = .ja)
    (hg : l.gesetz = .nein) : beschraenkung l = .verletzt .keineGesetzlicheGrundlage := by
  rw [beschraenkung_ja l hs hb]
  have := EMRK.Eingriff.ohne_grundlage_verletzt art8 (sachverhalt l true) hs rfl hg
  rw [this]; rfl

/-- **Satz (gelindestes Mittel):** Sind Interesse, Beschränkung (`istBeschraenkung = ja`), Gesetz, Ziel (im Katalog) und Zielverfolgung gegeben, aber das gelindeste Mittel feststehend verneint, ist der Eingriff unverhältnismäßig, auch bei überwiegendem Interesse. -/
theorem gelindestes_nein_verletzt (l : Lage) (z : Ziel) (hz : l.ziel = some z) (hk : z ∈ art8.ziele)
    (hs : l.schutzwuerdigesInteresse = .ja) (hb : l.istBeschraenkung = .ja) (hg : l.gesetz = .ja)
    (hv : l.zielVerfolgt = .ja) (hm : l.gelindestesMittel = .nein) :
    beschraenkung l = .verletzt .unverhaeltnismaessig := by
  have hzz : EMRK.Eingriff.zielZulaessig art8 (sachverhalt l true) = true := by
    simp [EMRK.Eingriff.zielZulaessig, sachverhalt, hz, hk]
  have hvm : (sachverhalt l true).verhaeltnismaessig = .nein := by
    simp only [sachverhalt, hm]
    cases l.ueberwiegend <;> rfl
  have h1 : (sachverhalt l true).gesetzlicheGrundlage = .ja := hg
  have h2 : (sachverhalt l true).zielVerfolgt = .ja := hv
  have h3 : (sachverhalt l true).schutzbereich = .ja := hs
  have h4 : (sachverhalt l true).eingriff = .ja := rfl
  have hmg : EMRK.Eingriff.mangel? art8 (sachverhalt l true) = some .unverhaeltnismaessig := by
    unfold EMRK.Eingriff.mangel?
    simp [h1, h2, hzz, hvm]
  rw [beschraenkung_ja l hs hb]
  have : pruefe art8 (sachverhalt l true) = .verletzt .unverhaeltnismaessig := by
    unfold EMRK.Eingriff.pruefe
    simp [h3, h4, hmg]
  rw [this]; rfl

/-- **Satz (Zustimmung ist keine Beschränkung):** Mit Zustimmung (`ja`) und schutzwürdigem Interesse liegt kein Eingriff vor, gleich wie die übrigen Wertungen ausfallen. -/
theorem zustimmung_keine_beschraenkung (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hz : l.zustimmung = .ja) :
    beschraenkung l = .keinEingriff := by
  have hb : l.istBeschraenkung = .nein := by simp [Lage.istBeschraenkung, hz, Wertung.oder, Wertung.nicht]
  rw [beschraenkung_nein l hs hb]
  simp [pruefe, EMRK.Eingriff.pruefe, sachverhalt, hs, Ergebnis.ofSchablone, Wertung.ofBool]

/-- **Satz (lebenswichtiges Interesse ist keine Beschränkung):** Wie die Zustimmung (§ 1 Abs 2 Satz 1: „im lebenswichtigen Interesse des Betroffenen oder mit seiner Zustimmung“). -/
theorem lebenswichtig_keine_beschraenkung (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hz : l.lebenswichtig = .ja) :
    beschraenkung l = .keinEingriff := by
  have hb : l.istBeschraenkung = .nein := by simp [Lage.istBeschraenkung, hz, Wertung.oder, Wertung.nicht]; cases l.zustimmung <;> rfl
  rw [beschraenkung_nein l hs hb]
  simp [pruefe, EMRK.Eingriff.pruefe, sachverhalt, hs, Ergebnis.ofSchablone, Wertung.ofBool]

/-- **Satz (offene Zustimmung ist weder Zustimmung noch fehlende Zustimmung):** Ist bei bejahtem schutzwürdigem Interesse die Zustimmung offen und das lebenswichtige Interesse nicht bejaht,
    ist das Ergebnis `offenBeschraenkung`: weder `keinEingriff` (offen wirkt nie wie Zustimmung) noch `verletzt` (offen wirkt nie wie fehlende Zustimmung), auch bei feststehend fehlendem Gesetz.
    (Bis AP 208 war das Ergebnis dort `verletzt .keineGesetzlicheGrundlage`; bei Verfeinerung auf `zustimmung = ja` wäre es zu `keinEingriff` gekippt: nicht monoton, Issue #752.) -/
theorem offene_zustimmung_offen (l : Lage) (hs : l.schutzwuerdigesInteresse = .ja) (hz : l.zustimmung = .offen)
    (hl : l.lebenswichtig ≠ .ja) : beschraenkung l = .offenBeschraenkung := by
  cases h : l.lebenswichtig <;> simp_all [beschraenkung, Lage.istBeschraenkung, Wertung.oder, Wertung.nicht]

/-- **Satz (ohne schutzwürdiges Interesse nicht betroffen):** Fehlt das schutzwürdige Interesse feststehend, ist das Grundrecht nicht betroffen (nicht: der Eingriff ist erlaubt), gleich wie Zustimmung und lebenswichtiges Interesse ausfallen. -/
theorem ohne_interesse_nicht_betroffen (l : Lage) (h : l.schutzwuerdigesInteresse = .nein) :
    beschraenkung l = .nichtBetroffen := by
  simp [beschraenkung, pruefe, EMRK.Eingriff.pruefe, sachverhalt, h, Ergebnis.ofSchablone]

/-- **Satz (offen genau bei offener Beschränkung und bejahtem Interesse):** `offenBeschraenkung` kommt nur heraus, wenn das schutzwürdige Interesse `ja` und `istBeschraenkung` `offen` ist (und dann immer). -/
theorem offenBeschraenkung_gdw (l : Lage) :
    beschraenkung l = .offenBeschraenkung ↔ (l.schutzwuerdigesInteresse = .ja ∧ l.istBeschraenkung = .offen) := by
  unfold beschraenkung
  cases hs : l.schutzwuerdigesInteresse <;> cases hb : l.istBeschraenkung <;>
    simp <;> (cases (pruefe art8 (sachverhalt l _)) <;> simp [Ergebnis.ofSchablone])

/-- Hilfssatz: Aus `Lage.Verfeinert` folgt die Verfeinerung der Sachverhalte (gleicher Eingriff). -/
theorem sachverhalt_verfeinert {l l' : Lage} (h : l.Verfeinert l') (e : Bool) :
    (sachverhalt l e).Verfeinert (sachverhalt l' e) := by
  obtain ⟨hs, _, _, hg, hz, hv, hu, hm⟩ := h
  exact ⟨hs, Wertung.verfeinert_refl _, hg, by simp [sachverhalt, hz], hv, Wertung.und_mono hu hm⟩

/-- Hilfssatz: Eine Verfeinerung von `ist`/`ist'` mit `ist = ja` (`nein`) bleibt `ja` (`nein`). -/
theorem verfeinert_bestimmt {a b : Wertung} (h : Wertung.Verfeinert a b) (ha : a ≠ .offen) : b = a := by
  rcases h with h | h
  · exact absurd h ha
  · exact h.symm

/-- **Satz (Monotonie und Bestimmtheitserhalt, `beschraenkung`):** Ist das Ergebnis bei offenen Wertungen schon entschieden (weder `offen` an einer Stufe noch `offenBeschraenkung`), ergibt jede Verfeinerung
    der Wertungen dasselbe Ergebnis; nur der Grund einer Verletzung kann wechseln (wie `EMRK.Eingriff.pruefe_bestimmt_bleibt`). Eine offene Zustimmung kippt das Ergebnis nie. -/
theorem beschraenkung_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l')
    (hb1 : beschraenkung l ≠ .offenBeschraenkung) (hb2 : ∀ st, beschraenkung l ≠ .offen st) :
    (beschraenkung l).GleichBisAufGrund (beschraenkung l') := by
  have hsv := sachverhalt_verfeinert h
  have hist := Lage.istBeschraenkung_monoton h
  have hs := h.1
  have key : ∀ e : Bool, beschraenkung l = .ofSchablone (pruefe art8 (sachverhalt l e)) →
      beschraenkung l' = .ofSchablone (pruefe art8 (sachverhalt l' e)) →
      (beschraenkung l).GleichBisAufGrund (beschraenkung l') := by
    intro e h1 h2
    have h3 := EMRK.Eingriff.pruefe_bestimmt_bleibt art8 (hsv e) (fun st h' => hb2 st (by rw [h1, h']; rfl))
    rw [h1, h2]
    rcases h3 with h3 | ⟨m, m', h3, h4⟩
    · left; rw [h3]
    · right; exact ⟨m, m', by rw [h3]; rfl, by rw [h4]; rfl⟩
  cases hso : l.schutzwuerdigesInteresse with
  | ja =>
      have hs' : l'.schutzwuerdigesInteresse = .ja := by rw [hso] at hs; exact verfeinert_bestimmt hs (by simp)
      cases hb : l.istBeschraenkung with
      | ja =>
          have hb' : l'.istBeschraenkung = .ja := by rw [hb] at hist; exact verfeinert_bestimmt hist (by simp)
          exact key true (beschraenkung_ja l hso hb) (beschraenkung_ja l' hs' hb')
      | nein =>
          have hb' : l'.istBeschraenkung = .nein := by rw [hb] at hist; exact verfeinert_bestimmt hist (by simp)
          exact key false (beschraenkung_nein l hso hb) (beschraenkung_nein l' hs' hb')
      | offen => exact absurd ((offenBeschraenkung_gdw l).2 ⟨hso, hb⟩) hb1
  | nein =>
      have hs' : l'.schutzwuerdigesInteresse = .nein := by rw [hso] at hs; exact verfeinert_bestimmt hs (by simp)
      left
      rw [ohne_interesse_nicht_betroffen l hso, ohne_interesse_nicht_betroffen l' hs']
  | offen =>
      exfalso
      apply hb2 .schutzbereich
      unfold beschraenkung
      cases hb : l.istBeschraenkung <;>
        simp [hso, pruefe, EMRK.Eingriff.pruefe, sachverhalt, Ergebnis.ofSchablone]

/-- **Satz (Exaktheit, `beschraenkung`):** Liefert `beschraenkung l` den Ausgang `offenBeschraenkung`, gibt es zwei Verfeinerungen mit verschiedenen bestimmten Ergebnissen: eine mit Zustimmung oder lebenswichtigem
    Interesse (`keinEingriff`) und eine ohne beides und mit allen übrigen Wertungen entschieden (weder `offen` an einer Stufe noch `offenBeschraenkung` noch `keinEingriff`: `verletzt` oder `gerechtfertigt`). -/
theorem beschraenkung_exakt (l : Lage) (ho : beschraenkung l = .offenBeschraenkung) :
    ∃ l1 l2 : Lage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ beschraenkung l1 = .keinEingriff ∧
      (∀ st, beschraenkung l2 ≠ .offen st) ∧ beschraenkung l2 ≠ .offenBeschraenkung ∧
      beschraenkung l2 ≠ .keinEingriff := by
  obtain ⟨hs, hb⟩ := (offenBeschraenkung_gdw l).1 ho
  have hnj : l.zustimmung ≠ .ja ∧ l.lebenswichtig ≠ .ja ∧ (l.zustimmung = .offen ∨ l.lebenswichtig = .offen) := by
    cases hz : l.zustimmung <;> cases hl : l.lebenswichtig <;>
      simp_all [Lage.istBeschraenkung, Wertung.oder, Wertung.nicht]
  obtain ⟨hz, hl, hoff⟩ := hnj
  have r := Wertung.verfeinert_refl
  -- Verfeinerung l1: Zustimmung (oder lebenswichtiges Interesse) bejaht
  have h1 : ∃ l1 : Lage, l.Verfeinert l1 ∧ beschraenkung l1 = .keinEingriff := by
    rcases hoff with h | h
    · exact ⟨{ l with zustimmung := .ja },
        ⟨r _, by rw [h]; exact Wertung.offen_verfeinert _, r _, r _, rfl, r _, r _, r _⟩,
        zustimmung_keine_beschraenkung _ hs rfl⟩
    · exact ⟨{ l with lebenswichtig := .ja },
        ⟨r _, r _, by rw [h]; exact Wertung.offen_verfeinert _, r _, rfl, r _, r _, r _⟩,
        lebenswichtig_keine_beschraenkung _ hs rfl⟩
  obtain ⟨l1, hl1, he1⟩ := h1
  -- Verfeinerung l2: weder Zustimmung noch lebenswichtiges Interesse, alle übrigen Wertungen entschieden
  let l2 : Lage :=
    { l with zustimmung := .nein, lebenswichtig := .nein,
             gesetz := entscheideWertung l.gesetz .ja,
             zielVerfolgt := entscheideWertung l.zielVerfolgt .ja,
             ueberwiegend := entscheideWertung l.ueberwiegend .ja,
             gelindestesMittel := entscheideWertung l.gelindestesMittel .ja }
  have hv2 : l.Verfeinert l2 := by
    refine ⟨r _, ?_, ?_, entscheideWertung_verfeinert _ _, rfl,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _⟩
    · show Wertung.Verfeinert l.zustimmung .nein
      cases h : l.zustimmung <;> simp_all [Wertung.Verfeinert]
    · show Wertung.Verfeinert l.lebenswichtig .nein
      cases h : l.lebenswichtig <;> simp_all [Wertung.Verfeinert]
  have hb2 : l2.istBeschraenkung = .ja := by simp [l2, Lage.istBeschraenkung, Wertung.oder, Wertung.nicht]
  have hs2 : l2.schutzwuerdigesInteresse = .ja := hs
  have hres : beschraenkung l2 = .ofSchablone (pruefe art8 (sachverhalt l2 true)) := beschraenkung_ja l2 hs2 hb2
  have hne : ∀ st, pruefe art8 (sachverhalt l2 true) ≠ .offen st := by
    intro st
    apply EMRK.Eingriff.pruefe_entschieden_nie_offen
    · show l2.schutzwuerdigesInteresse ≠ .offen; rw [hs2]; decide
    · show Wertung.ofBool true ≠ .offen; decide
    · exact entscheideWertung_ne_offen _ _ (by decide)
    · exact entscheideWertung_ne_offen _ _ (by decide)
    · show Wertung.und l2.ueberwiegend l2.gelindestesMittel ≠ .offen
      have h1 := entscheideWertung_ne_offen l.ueberwiegend .ja (by decide)
      have h2 := entscheideWertung_ne_offen l.gelindestesMittel .ja (by decide)
      show Wertung.und (entscheideWertung l.ueberwiegend .ja) (entscheideWertung l.gelindestesMittel .ja) ≠ .offen
      revert h1 h2
      cases entscheideWertung l.ueberwiegend .ja <;> cases entscheideWertung l.gelindestesMittel .ja <;>
        simp [Wertung.und]
  have hke : pruefe art8 (sachverhalt l2 true) ≠ .keinEingriff := by
    have h3 : (sachverhalt l2 true).schutzbereich = .ja := hs2
    exact (EMRK.Eingriff.eingriff_offen_entscheidet art8 (sachverhalt l2 true) h3).2
  refine ⟨l1, l2, hl1, hv2, he1, ?_, ?_, ?_⟩
  · intro st; rw [hres]
    intro h; apply hne st
    cases hp : pruefe art8 (sachverhalt l2 true) <;> simp_all [Ergebnis.ofSchablone]
  · rw [hres]
    cases hp : pruefe art8 (sachverhalt l2 true) <;> simp [Ergebnis.ofSchablone]
  · rw [hres]
    cases hp : pruefe art8 (sachverhalt l2 true) <;> simp_all [Ergebnis.ofSchablone]

/-! ## Anschluss an die Schnittstelle `Grundlagen.WertungSchnittstelle` (AP 209b)

Die Sätze oben in der Sprache der Schnittstelle: `beschraenkung` ist `Monoton` (bis auf den Grund einer Verletzung, wie
`beschraenkung_bestimmt_bleibt`), `Lage.istBeschraenkung` ist monoton und exakt (read-once: `nicht (zustimmung oder lebenswichtig)`). -/

/-- Die Lage als Eingabe: verfeinert nach `Lage.Verfeinert`, entschieden, wenn keine der sieben Wertungen offen ist. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Lage :=
  ⟨Lage.Verfeinert, fun l => l.schutzwuerdigesInteresse ≠ .offen ∧ l.zustimmung ≠ .offen ∧ l.lebenswichtig ≠ .offen ∧
    l.gesetz ≠ .offen ∧ l.zielVerfolgt ≠ .offen ∧ l.ueberwiegend ≠ .offen ∧ l.gelindestesMittel ≠ .offen⟩

/-- Das Ergebnis: offen sind `offenBeschraenkung` und `offen` an jeder Stufe; ein offenes Ergebnis wird durch jedes verfeinert,
    ein entschiedenes nur durch ein gleiches bis auf den Grund einer Verletzung (`Ergebnis.GleichBisAufGrund`). -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  ⟨fun e e' => (e = .offenBeschraenkung ∨ ∃ st, e = .offen st) ∨ e.GleichBisAufGrund e',
   fun e => e ≠ .offenBeschraenkung ∧ ∀ st, e ≠ .offen st⟩

/-- **Satz (Monotonie, `beschraenkung`, Schnittstelle):** Verfeinert man die Lage, verfeinert sich das Ergebnis: Ein offenes
    Ergebnis darf sich entscheiden, ein entschiedenes bleibt bis auf den Grund einer Verletzung gleich. Folgt aus
    `beschraenkung_bestimmt_bleibt`. -/
theorem beschraenkung_monoton : Grundlagen.WertungSchnittstelle.Monoton beschraenkung := by
  intro l l' h
  cases hb : beschraenkung l with
  | offen st => exact Or.inl (Or.inr ⟨st, rfl⟩)
  | offenBeschraenkung => exact Or.inl (Or.inl rfl)
  | nichtBetroffen | keinEingriff | verletzt _ | gerechtfertigt =>
      exact Or.inr (hb ▸ beschraenkung_bestimmt_bleibt h (by rw [hb]; simp) (fun st => by rw [hb]; simp))

/-- **Satz (Exaktheit, `Lage.istBeschraenkung`):** Ist offen, ob eine Beschränkung vorliegt, gibt es zwei Verfeinerungen der
    Lage mit entschiedenem, verschiedenem Ergebnis: Zustimmung und lebenswichtiges Interesse, soweit offen, verneint
    (Beschränkung `ja`) oder bejaht (Beschränkung `nein`). Der Ausdruck ist read-once. -/
theorem Lage.istBeschraenkung_exakt : Grundlagen.WertungSchnittstelle.Exakt Lage.istBeschraenkung := by
  intro l ho
  have ho' : l.istBeschraenkung = .offen := Decidable.of_not_not ho
  have r := Wertung.verfeinert_refl
  let l1 : Lage := { l with zustimmung := entscheideWertung l.zustimmung .nein,
                            lebenswichtig := entscheideWertung l.lebenswichtig .nein }
  let l2 : Lage := { l with zustimmung := entscheideWertung l.zustimmung .ja,
                            lebenswichtig := entscheideWertung l.lebenswichtig .ja }
  have e1 : l1.istBeschraenkung = .ja := by
    show Wertung.nicht (Wertung.oder (entscheideWertung l.zustimmung .nein) (entscheideWertung l.lebenswichtig .nein)) = .ja
    rw [← Grundlagen.WertungSchnittstelle.entscheideWertung_oder_nein,
      ← Grundlagen.WertungSchnittstelle.entscheideWertung_nicht_ja]
    show entscheideWertung l.istBeschraenkung .ja = .ja
    rw [ho']; rfl
  have e2 : l2.istBeschraenkung = .nein := by
    show Wertung.nicht (Wertung.oder (entscheideWertung l.zustimmung .ja) (entscheideWertung l.lebenswichtig .ja)) = .nein
    rw [← Grundlagen.WertungSchnittstelle.entscheideWertung_oder_ja,
      ← Grundlagen.WertungSchnittstelle.entscheideWertung_nicht_nein]
    show entscheideWertung l.istBeschraenkung .nein = .nein
    rw [ho']; rfl
  refine ⟨l1, l2, ⟨r _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, r _, rfl, r _, r _, r _⟩,
    ⟨r _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, r _, rfl, r _, r _, r _⟩, ?_, ?_, ?_⟩
  · show l1.istBeschraenkung ≠ .offen; rw [e1]; decide
  · show l2.istBeschraenkung ≠ .offen; rw [e2]; decide
  · show ¬ Wertung.Verfeinert l1.istBeschraenkung l2.istBeschraenkung; rw [e1, e2]; decide

/-- **Satz (Monotonie und Exaktheit, `Lage.istBeschraenkung`, Schnittstelle):** `Lage.istBeschraenkung_monoton` und
    `Lage.istBeschraenkung_exakt` zusammen; damit ist offen genau dann, wenn zwei Verfeinerungen verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem Lage.istBeschraenkung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton Lage.istBeschraenkung ∧
      Grundlagen.WertungSchnittstelle.Exakt Lage.istBeschraenkung :=
  ⟨fun _ _ h => Lage.istBeschraenkung_monoton h, Lage.istBeschraenkung_exakt⟩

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

/-- Beispiel (offene Zustimmung, AP 208, Issue #752): Ist die Zustimmung offen (und das lebenswichtige Interesse nicht bejaht), ist das Ergebnis bei schutzwürdigem Interesse `offenBeschraenkung`, auch bei feststehend fehlendem Gesetz;
    mit bejahtem lebenswichtigem Interesse ist es `keinEingriff`; ohne schutzwürdiges Interesse bleibt es `nichtBetroffen`; bei offenem schutzwürdigem Interesse `offen` am Schutzbereich. -/
example :
    beschraenkung { beispiel with zustimmung := .offen } = .offenBeschraenkung ∧
    beschraenkung { beispiel with zustimmung := .offen, lebenswichtig := .offen } = .offenBeschraenkung ∧
    beschraenkung { beispiel with zustimmung := .offen, gesetz := .nein } = .offenBeschraenkung ∧
    beschraenkung { beispiel with zustimmung := .offen, lebenswichtig := .ja } = .keinEingriff ∧
    beschraenkung { beispiel with zustimmung := .offen, schutzwuerdigesInteresse := .nein } = .nichtBetroffen ∧
    beschraenkung { beispiel with zustimmung := .offen, schutzwuerdigesInteresse := .offen } = .offen .schutzbereich ∧
    beschraenkung {} = .offen .schutzbereich := by decide

/-- Beispiel (Ziel): Ein Ziel außerhalb des Katalogs (Ansehen der Rechtsprechung steht nicht in Art 8 Abs 2) ergibt `keinLegitimesZiel`; kein Ziel genannt ebenso. -/
example :
    beschraenkung { beispiel with ziel := some .ansehenDerRechtsprechung } = .verletzt .keinLegitimesZiel ∧
    beschraenkung { beispiel with ziel := none } = .verletzt .keinLegitimesZiel := by decide

/-- Beispiel (Abs 4): Die Löschung wird unter denselben Voraussetzungen beschränkt wie die Auskunft. -/
example : pruefeAbs4 .loeschung beispiel = pruefeAbs4 .auskunft beispiel := rfl

end AustrianLawLean.DSG.Beschraenkung
