import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Was ist ein gefährlicher Angriff? (§§ 16 bis 18 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 16 (`NOR40185353`) in Kraft ab 1. August 2016, § 17 (`NOR40010882`) in Kraft ab 1. Oktober 2000,
§ 18 (`NOR12063320`) in Kraft ab 1. Mai 1993.

* **Warum das wichtig ist:** Viele Befugnisse der Polizei hängen daran, ob ein gefährlicher Angriff vorliegt.
* **Gefährlicher Angriff:** Jemand bedroht ein Rechtsgut durch eine vorsätzliche Straftat nach dem StGB oder einem der anderen Gesetze, die § 16 nennt.
* **Vorbereitung:** Sie zählt schon mit, wenn sie zeitlich eng mit der geplanten Tat zusammenhängt.
* **Nicht dabei:** Verwaltungsübertretungen, fahrlässige Taten, Beleidigungen und Suchtmittel, die man nur für sich selbst erwirbt oder besitzt.
* **Allgemeine Gefahr:** Das ist ein gefährlicher Angriff oder eine kriminelle Verbindung von mindestens drei Menschen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 16 bis 18 SPG; die neuesten Rechtssätze gelesen.

* **VwGH Ra 2025/01/0020** (`ECLI:AT:VWGH:2026:RA2025010020.L01`): Die Polizei darf einen Angriff schon beenden, wenn sie das Verhalten »zumindest vertretbar« dafür halten konnte. Siehe `SPG.Gefahrenabwehr`.
* **VwGH 98/01/0096** (Dokumentnummer `JWR_1998010096_19990308X01`), zur früheren Fassung: Ob wirklich eine Straftat begangen wurde, »ist im darauffolgenden Strafverfahren zu klären«.
* **VwGH Ra 2024/01/0037** (`ECLI:AT:VWGH:2025:RA2024010037.L08`): Eine kriminelle Verbindung kann auch vorliegen, wenn »noch keine gerichtlich strafbare Handlung (außer allenfalls die der §§ 278 bis 278b StGB) begangen wurde«.
* **VwGH Ra 2024/01/0037** (`ECLI:AT:VWGH:2025:RA2024010037.L09`): »Insbesondere ist ein "Bandenführer" nicht erforderlich.«
* **VwGH Ra 2024/01/0037** (`ECLI:AT:VWGH:2025:RA2024010037.L11`): Eine Vereinigung, die nur ein einziges Verbrechen plant, genügt nicht. Die Mitglieder müssen mehrere Taten vorhaben.
* **VwGH 2003/01/0596** (Dokumentnummer `JWR_2003010596_20060321X03`): Dem Lenker war nach seinem Vorbringen vorgeworfen worden, er sei ein »Drogenhändler«. Bei der Suche in seinem Auto ging es dann nicht bloß um Suchtgift für den eigenen Gebrauch.
* **VfGH V119/2024** (`ECLI:AT:VFGH:2025:V119.2024`), Platzverbot in Ischgl: Die Furcht, »Klimaaktivisten könnten sich während der Veranstaltung auf der Bühne festkleben«, reichte mit den übrigen Gründen der Behörde nicht aus, um eine allgemeine Gefahr darzutun. Siehe `SPG.Platzverbot`.

## Befunde

* **Cannabis in der Tasche** (`spg_eigengebrauch`): Wer Suchtmittel nur für sich selbst besitzt, macht sich strafbar, begeht aber keinen gefährlichen Angriff. Beim Weitergeben ist es anders.
* **Die unerlaubte Waffe** (`spg_angriff`): Auch das Waffengesetz steht nicht auf der Liste. Wer eine Waffe nur unerlaubt besitzt, begeht noch keinen gefährlichen Angriff; wer damit jemanden bedroht, schon.
* **Doping seit 2021** (`spg_doping`): § 16 nennt noch das Anti-Doping-Bundesgesetz 2007. Es ist seit 2021 durch ein neues Gesetz ersetzt. Ob der Verweis das neue Gesetz erfasst, ist offen.
* **Zu zweit ist man keine Verbindung** (`spg_verbindung`): Erst ab drei Menschen kann eine kriminelle Verbindung bestehen.
* **Genau ein Jahr genügt nicht** (`spg_betraechtliche_strafe`): „Mit beträchtlicher Strafe bedroht“ ist eine Tat erst, wenn mehr als ein Jahr Freiheitsstrafe droht.

## Auslegung

* **„Auf Verlangen eines Verletzten“:** Das Modell versteht darunter die Privatanklage. So beschreibt § 71 Abs 1 StPO (`NOR40267165`) sie: Straftaten, „deren Begehung nur auf Verlangen des Opfers zu verfolgen sind“.
  Taten, die der Staatsanwalt mit Ermächtigung verfolgt, bleiben daher erfasst.
* **Suchtmittel für sich selbst:** Ausgenommen sind nach dem Wortlaut Erwerb und Besitz. § 27 Abs 2 SMG (`NOR40180743`), auf den die Klammer verweist, umfasst auch den Anbau und die Erzeugung.
  Ob auch sie ausgenommen sind, bleibt `offen`.
* **Verweis auf das Dopinggesetz:** § 95 SPG verweist auf die „jeweils geltende Fassung“ anderer Bundesgesetze. Ob das auch ein Gesetz erfasst, das ein anderes ersetzt, sagt er nicht.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Die Liste der Gesetze in § 16 Abs 2 gilt in dieser Form seit 1. August 2016.

## Nicht modelliert

* @nicht-modelliert p16/abs4: siehe `SPG.Gefahrenabwehr`; Beschreibung der Gefahrenerforschung.
* @nicht-modelliert p18: Auslegungsregel für das ganze Gesetz: Was für Menschen gilt, gilt auch für juristische Personen.
* Ob ein Verhalten einen Straftatbestand erfüllt, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 18 SPG, VwGH Ra 2025/01/0020, 98/01/0096, Ra 2024/01/0037, 2003/01/0596 | `spg_eigengebrauch`, `spg_doping`, `spg_angriff`, `spg_verbindung`, `spg_betraechtliche_strafe`

namespace AustrianLawLean.SPG.GefaehrlicherAngriff

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Nach welchem Gesetz die Tat gerichtlich strafbar ist. -/
inductive Strafgesetz where
  | stgb
  /-- §§ 278, 278a und 278b StGB: Beteiligung an einer kriminellen oder terroristischen Vereinigung. -/
  | stgbVereinigung
  | verbotsgesetz
  | fremdenpolizeigesetz
  /-- Suchtmittelgesetz. `erwerbOderBesitz`: Die Tat besteht nur im Erwerb oder Besitz. `eigengebrauch`: ausschließlich zum persönlichen Gebrauch. -/
  | suchtmittelgesetz (erwerbOderBesitz : Bool) (eigengebrauch : Wertung)
  /-- Gerichtlich strafbares Doping. `vor2021`: Die Tat fällt noch unter das Gesetz von 2007. -/
  | doping (vor2021 : Bool)
  | psychoaktiveSubstanzen
  /-- Ein anderes Gesetz, etwa das Waffengesetz. -/
  | anderes
  /-- Gar nicht gerichtlich strafbar, etwa eine Verwaltungsübertretung. -/
  | keines
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Z 1 bis 6: Steht das Strafgesetz auf der Liste?
    * @key p16/abs2/z1
    * @key p16/abs2/z2
    * @key p16/abs2/z3
    * @key p16/abs2/z4
    * @key p16/abs2/z5
    * @key p16/abs2/z6 -/
def Strafgesetz.erfasst : Strafgesetz → Wertung
  | .stgb | .verbotsgesetz | .fremdenpolizeigesetz | .psychoaktiveSubstanzen => ja
  | .suchtmittelgesetz erwerbOderBesitz eigengebrauch =>
    if erwerbOderBesitz then nicht eigengebrauch else oder (nicht eigengebrauch) offen
  | .doping vor2021 => if vor2021 then ja else offen
  | .stgbVereinigung | .anderes | .keines => nein

/-- Wer die Verfolgung der Tat in der Hand hat. -/
inductive Verfolgung where
  | vonAmtsWegen
  | mitErmaechtigung
  /-- Nur auf Verlangen des Verletzten, etwa bei einer Beleidigung. -/
  | privatanklage
  deriving DecidableEq, Repr

structure Tat where
  gesetz : Strafgesetz
  vorsaetzlich : Wertung
  rechtswidrig : Wertung
  verfolgung : Verfolgung
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Kann die Verwirklichung dieser Tat ein gefährlicher Angriff sein?
    * @key p16/abs2/s1 -/
def Tat.angriffsdelikt (t : Tat) : Wertung :=
  und t.gesetz.erfasst (und t.vorsaetzlich (und t.rechtswidrig (ofBool (t.verfolgung != .privatanklage))))

/-- Wie weit die Tat ist. -/
inductive Stadium where
  /-- Ein Rechtsgut ist durch die Tat bedroht. -/
  | bedrohung
  /-- Vorbereitung. `zieltAbUndGeeignet`: Das Verhalten zielt auf die Tat ab und ist geeignet, sie vorzubereiten. `engerZusammenhang`: zeitlich eng mit der geplanten Tat verbunden. -/
  | vorbereitung (zieltAbUndGeeignet engerZusammenhang : Wertung)
  /-- Die Tat ist vorbei, und nichts ist mehr bedroht. -/
  | vorbei
  deriving DecidableEq, Repr

/-- § 16 Abs 2 und 3: Liegt ein gefährlicher Angriff vor?
    * @key p16/abs2/satz1
    * @key p16/abs3 -/
def gefaehrlicherAngriff (t : Tat) : Stadium → Wertung
  | .bedrohung => t.angriffsdelikt
  | .vorbereitung zieltAb eng => und t.angriffsdelikt (und zieltAb eng)
  | .vorbei => nein

/-- § 16 Abs 1 Z 2: Liegt eine kriminelle Verbindung vor? `vorsatzFortgesetzt`: Alle wollen fortgesetzt gerichtlich strafbare Handlungen begehen.
    * @key p16/abs1/z2 -/
def kriminelleVerbindung (menschen : Nat) (vorsatzFortgesetzt : Wertung) : Wertung :=
  und (ofBool (decide (3 ≤ menschen))) vorsatzFortgesetzt

/-- § 16 Abs 1: Besteht eine allgemeine Gefahr? Sie abzuwehren ist Aufgabe der Polizei (§ 21 Abs 1).
    * @key p16/abs1/satz1
    * @key p16/abs1/z1 -/
def allgemeineGefahr (angriff verbindung : Wertung) : Wertung := oder angriff verbindung

/-- § 17: Ist die Tat mit beträchtlicher Strafe bedroht? `hoechststrafe`: angedrohte Freiheitsstrafe in Monaten; `none` heißt lebenslang.
    * @key p17/t1 -/
def betraechtlicheStrafe (hoechststrafe : Option Nat) : Bool := match hoechststrafe with
  | none => true
  | some monate => decide (12 < monate)

/-- Befund: Erwerb oder Besitz nur für sich selbst ist kein gefährlicher Angriff, Weitergabe schon. Beim Anbau für sich selbst bleibt es offen. -/
theorem spg_eigengebrauch :
    let f : Bool → Wertung → Wertung := fun b e => gefaehrlicherAngriff ⟨.suchtmittelgesetz b e, ja, ja, .vonAmtsWegen⟩ .bedrohung
    f true ja = nein ∧ f true nein = ja ∧ f true offen = offen ∧ f false nein = ja ∧ f false ja = offen := by
  decide

/-- Befund: Der Verweis auf das Dopinggesetz von 2007 trägt für Taten vor 2021; danach ist es offen. -/
theorem spg_doping : (Strafgesetz.doping true).erfasst = ja ∧ (Strafgesetz.doping false).erfasst = offen := by decide

/-- Befund: Beispiele zu Tat und Stadium: Diebstahl, Beleidigung, fahrlässige Tat, Notwehr, Waffengesetz, Verwaltungsübertretung, Vorbereitung und beendete Tat. -/
theorem spg_angriff :
    let t : Tat := ⟨.stgb, ja, ja, .vonAmtsWegen⟩
    gefaehrlicherAngriff t .bedrohung = ja ∧ gefaehrlicherAngriff { t with verfolgung := .privatanklage } .bedrohung = nein ∧
    gefaehrlicherAngriff { t with verfolgung := .mitErmaechtigung } .bedrohung = ja ∧ gefaehrlicherAngriff { t with vorsaetzlich := nein } .bedrohung = nein ∧
    gefaehrlicherAngriff { t with rechtswidrig := nein } .bedrohung = nein ∧ gefaehrlicherAngriff { t with gesetz := .anderes } .bedrohung = nein ∧
    gefaehrlicherAngriff { t with gesetz := .keines } .bedrohung = nein ∧ gefaehrlicherAngriff { t with gesetz := .stgbVereinigung } .bedrohung = nein ∧
    gefaehrlicherAngriff { t with gesetz := .verbotsgesetz } .bedrohung = ja ∧ gefaehrlicherAngriff { t with gesetz := .fremdenpolizeigesetz } .bedrohung = ja ∧
    gefaehrlicherAngriff { t with gesetz := .psychoaktiveSubstanzen } .bedrohung = ja ∧ gefaehrlicherAngriff t (.vorbereitung ja ja) = ja ∧
    gefaehrlicherAngriff t (.vorbereitung ja nein) = nein ∧ gefaehrlicherAngriff t (.vorbereitung nein ja) = nein ∧
    gefaehrlicherAngriff { t with vorsaetzlich := nein } (.vorbereitung ja ja) = nein ∧ gefaehrlicherAngriff t .vorbei = nein := by
  decide

/-- Befund: Zwei Menschen sind keine kriminelle Verbindung, drei können eine sein. Angriff oder Verbindung genügt für eine allgemeine Gefahr. -/
theorem spg_verbindung :
    kriminelleVerbindung 2 ja = nein ∧ kriminelleVerbindung 3 ja = ja ∧ kriminelleVerbindung 3 nein = nein ∧ kriminelleVerbindung 3 offen = offen ∧
    allgemeineGefahr nein (kriminelleVerbindung 3 ja) = ja ∧ allgemeineGefahr ja nein = ja ∧ allgemeineGefahr nein (kriminelleVerbindung 2 ja) = nein := by
  decide

/-- Befund: Ein Jahr Höchststrafe genügt nicht, erst mehr. Lebenslang genügt immer. -/
theorem spg_betraechtliche_strafe :
    betraechtlicheStrafe (some 6) = false ∧ betraechtlicheStrafe (some 12) = false ∧ betraechtlicheStrafe (some 13) = true ∧ betraechtlicheStrafe (some 36) = true ∧
    betraechtlicheStrafe none = true := by
  decide

end AustrianLawLean.SPG.GefaehrlicherAngriff
