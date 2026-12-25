import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Abfallwirtschaftsgesetz 2004: Anschlusspflicht, Entbindung und Missstandsverordnung (§§ 6 und 8)

Fassung: RIS, Landesrecht Steiermark, abgefragt am 25. Dezember 2026, CC BY 4.0. Steiermärkisches Abfallwirtschaftsgesetz 2004 (`LST`, Gesetzesnummer
`20000937`). § 6: `LST40014016`, § 8: `LST40014018`, je ab 1. November 2004.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 6 Abs 3 Satz 1 Steiermärkisches AWG 2004:** „Die Andienungspflichtigen, welche nicht private Haushalte sind und gemäß § 10 AWG verpflichtet sind ein Abfallwirtschaftskonzept zu erstellen, können unter Vorlage dieses Abfallwirtschaftskonzeptes von der Andienungspflicht entbunden werden, wenn von der Gemeinde die besonderen Anforderungen hinsichtlich der Sammellogistik oder vom Abfallwirtschaftsverband die besonderen Anforderungen an die Abfallbehandlung nicht erfüllt werden können.“
* **§ 6 Abs 5 Steiermärkisches AWG 2004:** „Verordnungen gemäß Abs. 4 treten mit Ablauf eines Jahres vom Tag ihres Inkrafttretens an gerechnet außer Kraft. Eine Verlängerung um ein weiteres Jahr ist zulässig.“
* **§ 8 Abs 3 Steiermärkisches AWG 2004:** „Die Anschlusspflicht entsteht für die innerhalb des Abfuhrbereiches gelegenen Grundstücke mit der Bereitstellung der Abfallsammelbehälter.“ „Der Antrag ist vom Liegenschaftseigentümer/von der Liegenschaftseigentümerin binnen eines Monats ab Zustellung der Verständigung über die Beistellung der Abfallsammelbehälter einzubringen.“
* **§ 8 Abs 4 Steiermärkisches AWG 2004:** „Die Anschlusspflicht entsteht für die außerhalb des Abfuhrbereiches gelegenen Grundstücke mit Inkrafttreten der Verordnung gemäß § 11. Eine bloß zeitweilige Benützung des Grundstückes (z. B. Zweitwohnung, Ferienhaus oder Kleingartenanlage) begründet keine Ausnahme von der Anschlusspflicht.“

## Rechtsprechung

* **VwGH Ra 2021/13/0116 (8. März 2022), ECLI:AT:VWGH:2022:RA2021130116.L01:** »Die Verständigung von der Beistellung ist aber nach dem klaren Wortlaut der Bestimmung keine Voraussetzung für das Entstehen (und Bestehen) der Anschlusspflicht«
* **LVwG Steiermark 61.37-1831/2023 (2. Februar 2024), ECLI:AT:LVWGST:2024:LVwG.61.37.1831.2023:** »Eine bereits entstandene Anschlusspflicht iSd § 8 Abs 3 StAWG 2004 ist nicht durch eigenmächtige Zurückstellung des von der Gemeinde beigestellten Restmüllbehälters erloschen.«

Abgefragt am 25. Dezember 2026: Norm ‚AWG Stmk 2004 §8‘ beim VwGH 6, beim LVwG 6 Treffer, beim VfGH 0. Die Rechtssätze sind gelesen, die Entscheidungstexte nur für die zitierten Stellen.

## Geltungsbeginn

§§ 6 und 8 gelten in der gerechneten Fassung seit dem 1. November 2004; davor geben die Funktionen `none`.

## Befunde

* **Ohne Verständigung entsteht die Pflicht trotzdem (`verstaendigung_unerheblich`):** Die Eingabe `verstaendigt` ändert das Ergebnis nie.
* **Die Zurückstellung des Behälters beendet die Pflicht nicht (`rueckgabe_unerheblich`).**
* **Fehlt im Folgemonat der gleich bezifferte Tag, endet die Antragsfrist an seinem letzten Tag und verschiebt sich dann auf den nächsten Werktag (`antrag_ende_februar`).**
* **Ob die Verordnung nach § 6 Abs 4 am Jahrestag noch gilt, ist offen (`missstand_ende`):** „mit Ablauf eines Jahres vom Tag ihres Inkrafttretens an gerechnet“.

**Frühjahr 2020:** Der Antrag nach § 8 Abs 3 leitet ein Verfahren ein; § 2 Abs 1 Z 1 COVID-19-VwBG ist in `antragRechtzeitig` als
offener Bereich berücksichtigt.

**Annahmen (Lesarten):** (1) Die Antragsfrist ist eine verfahrensrechtliche Frist nach §§ 32 und 33 AVG (Monat endet am gleich bezifferten Tag, Verschiebung nach § 33 Abs 2 AVG). (2) Die Lage im oder außerhalb des Abfuhrbereichs steht fest (Eingabe). (3) `anschlusspflichtBesteht` setzt voraus, dass keine Entbindung nach § 6 Abs 3 ausgesprochen ist.

## Nicht modelliert

Die Aufgabenzuordnung (§ 6 Abs 1 und 2), der Inhalt der Missstandsverordnung (§ 6 Abs 4), der Bescheid über Behälter und Abfuhrintervalle (§ 8 Abs 3), der Antrag auf Anpassung nach § 9 Abs 3 und die Sammelstellen außerhalb des Abfuhrbereiches (§ 8 Abs 2) und die Weitergeltung der Müllabfuhrordnungen nach dem früheren Gesetz bis zur
Abfuhrordnung (§ 24 Abs 1): In dieser Übergangszeit kann eine Pflicht bestehen, wo `anschlusspflichtBesteht` `false` gibt.
-/

-- Modultabelle: §§ 6 Abs 3 und 5, 8 Abs 3 und 4 Steiermärkisches AWG 2004 | `anschlusspflichtBesteht`, `antragEnde`, `entbindung`, `missstandLetzterTag`

namespace AustrianLawLean.StmkAWG.Anschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel)

/-- §§ 6 und 8 gelten ab dem 1. November 2004. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2004, 11, 1⟩ stichtag

/-- Die Tatsachen zu einer Liegenschaft. -/
structure Liegenschaft where
  /-- Liegt das Grundstück im Abfuhrbereich (§ 7 Abs 2)? -/
  imAbfuhrbereich : Bool
  /-- Tag der Bereitstellung der Abfallsammelbehälter, wenn sie erfolgt ist. -/
  bereitstellung : Option Datum
  /-- Tag des Inkrafttretens der Abfuhrordnung nach § 11, wenn sie erlassen ist. -/
  abfuhrordnung : Option Datum
  /-- Wurde die Gemeinde-Verständigung von der Beistellung zugestellt? -/
  verstaendigt : Bool
  /-- Wird das Grundstück nur zeitweilig benützt (Zweitwohnung, Ferienhaus, Kleingarten)? -/
  zeitweilig : Bool
  /-- Hat der Eigentümer den Behälter eigenmächtig zurückgestellt? -/
  behaelterZurueckgestellt : Bool

/-- § 8 Abs 3 und 4: Besteht am `tag` die Anschlusspflicht? Im Abfuhrbereich ab der Bereitstellung der Behälter, außerhalb ab dem Inkrafttreten der
    Abfuhrordnung. `none` vor dem 1. November 2004. -/
def anschlusspflichtBesteht (tag : Datum) (l : Liegenschaft) : Option Bool :=
  if !fassungGilt tag then none
  else
    let beginn := if l.imAbfuhrbereich then l.bereitstellung else l.abfuhrordnung
    some (match beginn with
      | some b => Datum.le b tag
      | none => false)

/-- § 8 Abs 3 letzter Satz: Ende der Frist für den Antrag auf Bescheid: ein Monat ab Zustellung der Verständigung (§ 32 Abs 2 AVG), verschoben
    nach § 33 Abs 2 AVG. `none` vor dem 1. November 2004. Ohne die Ausnahme vom Frühjahr 2020; maßgeblich ist dort `antragRechtzeitig`. -/
def antragEnde (k : Fristkalender) (zustellung : Datum) : Option Ende :=
  if fassungGilt zustellung then some (Regel.avg33.ende k (zustellung.plusMonate 1).toTag) else none

/-- Ob der Antrag, aufgegeben am `tag` (§ 33 Abs 3 AVG: Übergabe an den Zustelldienst), fristgerecht ist. Ein Antrag vor der Zustellung der
    Verständigung ist offen (der Text rechnet „ab Zustellung“). Berührt die Frist die Zeit vom 22. März bis 30. April 2020, die nach
    § 2 Abs 1 Z 1 COVID-19-VwBG (BGBl. I Nr. 16/2020) nicht eingerechnet wird, ist eine sonst verspätete Aufgabe bis zum um diese 40 Tage
    verlängerten Ende offen. -/
def antragRechtzeitig (k : Fristkalender) (zustellung tag : Datum) : Option Wertung :=
  (antragEnde k zustellung).map fun e =>
    let rechnerisch := zustellung.plusMonate 1
    let grenze := Regel.avg33.ende k (rechnerisch.toTag + 40)
    if Datum.lt tag zustellung then .offen
    else if e.rechtzeitig tag.toTag = .nein ∧ Grundlagen.GrundverkehrFrist.beruehrt2020 zustellung rechnerisch = true ∧
        grenze.rechtzeitig tag.toTag ≠ .nein then .offen
    else e.rechtzeitig tag.toTag

/-- Das Ergebnis eines Antrags auf Entbindung von der Andienungspflicht (§ 6 Abs 3). -/
inductive Entbindung where
  /-- Eine Voraussetzung fehlt. -/
  | ausgeschlossen
  /-- Die Voraussetzungen liegen vor; die Gemeinde „kann“ entbinden (kein Anspruch). -/
  | moeglich
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 3 Satz 1: nicht private Haushalte, Konzeptpflicht nach § 10 AWG, Vorlage des Konzepts und Anforderungen, die Gemeinde (Sammellogistik) oder
    Abfallwirtschaftsverband (Behandlung) nicht erfüllen können. -/
def entbindung (privatHaushalt konzeptPflichtig konzeptVorgelegt : Bool) (logistikNichtErfuellbar behandlungNichtErfuellbar : Wertung) : Entbindung :=
  if privatHaushalt || !konzeptPflichtig || !konzeptVorgelegt then .ausgeschlossen
  else match logistikNichtErfuellbar.oder behandlungNichtErfuellbar with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- § 6 Abs 5: der letzte Tag, an dem eine Missstandsverordnung nach Abs 4 gilt, mit `verlaengert`: die eine zulässige Verlängerung um ein Jahr.
    Ob der Jahrestag noch dazugehört, ist offen (Ende zwischen dem Vortag und dem Jahrestag). `none` vor dem 1. November 2004. -/
def missstandLetzterTag (inkraft : Datum) (verlaengert : Bool) : Option Ende :=
  if !fassungGilt inkraft then none
  else
    let jahrestag := (inkraft.plusJahre (if verlaengert then 2 else 1)).toTag
    some (.offen (jahrestag - 1) jahrestag)

/-! ## Sätze -/

/-- Die Verständigung von der Beistellung ist für die Anschlusspflicht ohne Bedeutung (VwGH Ra 2021/13/0116). -/
theorem verstaendigung_unerheblich (tag : Datum) (l : Liegenschaft) :
    anschlusspflichtBesteht tag { l with verstaendigt := true } = anschlusspflichtBesteht tag { l with verstaendigt := false } := rfl

/-- Die Zurückstellung des Behälters ändert nichts (LVwG Steiermark 61.37-1831/2023). -/
theorem rueckgabe_unerheblich (tag : Datum) (l : Liegenschaft) :
    anschlusspflichtBesteht tag { l with behaelterZurueckgestellt := true } =
      anschlusspflichtBesteht tag { l with behaelterZurueckgestellt := false } := rfl

/-- § 8 Abs 4 Satz 2: Die zeitweilige Benützung begründet keine Ausnahme. -/
theorem zeitweilig_keine_ausnahme (tag : Datum) (l : Liegenschaft) :
    anschlusspflichtBesteht tag { l with zeitweilig := true } = anschlusspflichtBesteht tag { l with zeitweilig := false } := rfl

theorem anschluss_beispiele :
    anschlusspflichtBesteht ⟨2026, 3, 9⟩ ⟨true, some ⟨2026, 3, 10⟩, none, true, true, false⟩ = some false ∧
      anschlusspflichtBesteht ⟨2026, 3, 10⟩ ⟨true, some ⟨2026, 3, 10⟩, none, false, true, true⟩ = some true ∧
      anschlusspflichtBesteht ⟨2026, 3, 10⟩ ⟨false, some ⟨2026, 3, 1⟩, none, true, false, false⟩ = some false ∧
      anschlusspflichtBesteht ⟨2026, 3, 10⟩ ⟨false, none, some ⟨2026, 3, 1⟩, false, false, false⟩ = some true ∧
      anschlusspflichtBesteht ⟨2004, 10, 31⟩ ⟨true, some ⟨2004, 1, 1⟩, none, true, false, false⟩ = none := by
  decide

/-- Zustellung am 31. Jänner 2026: Der Monat endet am 28. Februar, einem Samstag; die Frist endet am Montag, dem 2. März. -/
theorem antrag_ende_februar :
    antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2026, 1, 31⟩ ⟨2026, 3, 2⟩ = some .ja ∧
      antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2026, 1, 31⟩ ⟨2026, 3, 3⟩ = some .nein ∧
      antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2004, 1, 31⟩ ⟨2004, 3, 1⟩ = none := by
  decide +kernel

theorem antrag_ende_wochentag :
    antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2026, 6, 10⟩ ⟨2026, 7, 10⟩ = some .ja ∧
      antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2026, 6, 10⟩ ⟨2026, 7, 11⟩ = some .nein ∧
      antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2026, 6, 10⟩ ⟨2026, 6, 9⟩ = some .offen := by
  decide +kernel

/-- Zustellung am 10. März 2020: Die Frist berührt das Frühjahr 2020, der 4. Mai ist darum offen; nach dem verlängerten Ende ist die
Aufgabe verspätet. Zustellung am 21. Februar 2020 (Ende vor dem 22. März) ist nicht berührt. -/
theorem antrag_2020 :
    antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2020, 3, 10⟩ ⟨2020, 5, 4⟩ = some .offen ∧
      antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2020, 3, 10⟩ ⟨2020, 6, 2⟩ = some .nein ∧
      antragRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2020, 2, 21⟩ ⟨2020, 3, 24⟩ = some .nein := by
  decide +kernel

theorem entbindung_beispiele :
    entbindung false true true .ja .nein = .moeglich ∧ entbindung false true true .nein .ja = .moeglich ∧
      entbindung false true true .nein .nein = .ausgeschlossen ∧ entbindung false true true .offen .nein = .offen ∧
      entbindung true true true .ja .ja = .ausgeschlossen ∧ entbindung false false true .ja .ja = .ausgeschlossen ∧
      entbindung false true false .ja .ja = .ausgeschlossen := by
  decide

/-- Feststehend schlägt offen: Fehlt eine Voraussetzung aus den Tatsachen, ist die Entbindung ausgeschlossen, auch bei offenen Wertungen. -/
theorem entbindung_ausgeschlossen (h k g : Bool) (w v : Wertung) (hf : h = true ∨ k = false ∨ g = false) :
    entbindung h k g w v = .ausgeschlossen := by
  rcases hf with rfl | rfl | rfl <;> simp [entbindung]

theorem missstand_ende :
    missstandLetzterTag ⟨2026, 3, 1⟩ false = some (.offen (Datum.toTag ⟨2027, 2, 28⟩) (Datum.toTag ⟨2027, 3, 1⟩)) ∧
      missstandLetzterTag ⟨2026, 3, 1⟩ true = some (.offen (Datum.toTag ⟨2028, 2, 29⟩) (Datum.toTag ⟨2028, 3, 1⟩)) ∧
      missstandLetzterTag ⟨2004, 1, 1⟩ false = none := by
  decide +kernel

end AustrianLawLean.StmkAWG.Anschluss
