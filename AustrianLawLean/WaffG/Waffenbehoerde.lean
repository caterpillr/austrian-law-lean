import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Welche Behörde ist für Waffen zuständig? (§§ 44, 48, 49 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 44 (`NOR40211506`) in Kraft ab 1. Jänner 2019. § 48 (`NOR40139135`) in Kraft ab 1. Oktober 2012. § 49 (`NOR40271947`) in Kraft ab 28. April 2026.

* **Waffenbehörde** ist die Bezirkshauptmannschaft oder der Magistrat. In Wien und anderen Städten, in denen die Landespolizeidirektion Sicherheitsbehörde erster Instanz ist, ist sie es (§ 8 SPG).
* **Es zählt der Hauptwohnsitz,** bei Betrieben der Sitz.
* **Unklare Kategorie:** Die Waffenbehörde stellt auf Antrag fest, zu welcher Kategorie eine Schusswaffe gehört. Bei Kriegsmaterial macht das der Verteidigungsminister.
* **Beschwerde:** In der Regel entscheidet das Landesverwaltungsgericht.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 44, 48 und 49 WaffG.

* **VwGH Ra 2018/11/0205** (`ECLI:AT:VWGH:2020:RA2018110205.L01`): Ob eine Schusswaffe zur Kategorie B gehört, stellt die Bezirksverwaltungsbehörde oder die Landespolizeidirektion fest, nicht das Verteidigungsministerium.
* **VfGH G 46/2017** (`ECLI:AT:VFGH:2017:G46.2017`): Die Zuständigkeit des Verteidigungsministers für Kriegsmaterial ist bestimmt genug geregelt.
* **VwGH Ra 2018/03/0042** (`ECLI:AT:VWGH:2018:RA2018030042.L01`): Für Menschen ohne Wohnsitz in Österreich trifft § 48 »keine Regelung«. Dann gilt § 3 Z 3 AVG: zuerst der letzte Aufenthalt im Inland, sonst der Anlass.
* **LVwG Kärnten KLVwG-48/12/2019** (`ECLI:AT:LVWGKA:2019:KLVwG.48.12.2019`): Schalldämpfer für die Jäger eines Forstbetriebs bewilligt die Behörde am Sitz des Arbeitgebers. Das Gericht wendet § 48 dafür nur sinngemäß an.
* **VwGH 98/20/0454** (Dokumentnummer `JWR_1998200454_19990916X03`): § 48 Abs 2 gilt nicht für Verwaltungsstrafen. Dort richtet sich die Behörde nach dem Verwaltungsstrafgesetz.
* **Verwaltungsgericht Wien VGW-001/016/5174/2022** (`ECLI:AT:LVWGWI:2022:VGW.001.016.5174.2022`): Wer sich über das Waffengesetz erkundigen will, muss die Waffenbehörde fragen. Eine Auskunft des Landesjagdverbands entschuldigt nicht.

## Befunde

* **Zweitwohnsitz:** Er zählt nur, wenn es in Österreich keinen Hauptwohnsitz gibt (`waffg_behoerde`).
* **Zwei Gerichte** (`waffg_beschwerde`): Das Bundesverwaltungsgericht entscheidet nur bei Bescheiden des Verteidigungsministers und bei solchen des Innenministers zur Deaktivierung.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung am 27. Dezember 2026 wieder. Ältere Entscheidungen zu § 49 betreffen die Berufung an die Sicherheitsdirektion, die es nicht mehr gibt.

## Nicht modelliert

* In welchen Städten die Landespolizeidirektion Sicherheitsbehörde erster Instanz ist (§ 8 SPG).
* Eigene Regeln zur Zuständigkeit, etwa für den Verwahrungsort bei 20 oder mehr Schusswaffen (§ 16), für vorläufige Waffenverbote (§ 13) und an der Grenze (§§ 37 bis 39).
* Die Frist für die Beschwerde (§ 7 VwGVG).

@nicht-modelliert p44/t1/satz3: Übermittlung an den Innenminister
@nicht-modelliert p44/t1/satz4: Veröffentlichung im Internet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 48, 49 WaffG, VwGH Ra 2018/11/0205, Ra 2018/03/0042, 98/20/0454, VfGH G 46/2017, LVwG Kärnten KLVwG-48/12/2019, VGW-001/016/5174/2022 | `waffg_behoerde`, `waffg_kategorie_feststellen`, `waffg_beschwerde`

namespace AustrianLawLean.WaffG.Waffenbehoerde

/-! ### Welche Behörde? (§ 48) -/

/-- Behörde für Waffen. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  | verteidigungsminister
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Wer ist die Waffenbehörde? `lpdErsteInstanz`: Im Gebiet der Gemeinde ist die Landespolizeidirektion auch Sicherheitsbehörde erster Instanz, zum Beispiel in Wien (§ 8 SPG).
    * @key p48/abs1 -/
def zustaendig (lpdErsteInstanz : Bool) : Behoerde := if lpdErsteInstanz then .landespolizeidirektion else .bezirksverwaltungsbehoerde

/-- Woran die örtliche Zuständigkeit hängt. -/
inductive Ort where
  | hauptwohnsitz
  | wohnsitz
  | sitz
  | standort
  /-- Das Waffengesetz regelt es nicht. Es gilt § 3 Z 3 AVG: der letzte Aufenthalt im Inland, sonst der Anlass. -/
  | nachAvg
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Wo ist die Behörde für Private?
    * @key p48/abs2 -/
def ortPrivat (hauptwohnsitzImInland wohnsitzImInland : Bool) : Ort := if hauptwohnsitzImInland then .hauptwohnsitz else if wohnsitzImInland then .wohnsitz else .nachAvg

/-- § 48 Abs 3: Wo ist sie für Waffenhändler und andere einschlägige Betriebe?
    * @key p48/abs3 -/
def ortBetrieb (sitzImInland standortImInland : Bool) : Ort := if sitzImInland then .sitz else if standortImInland then .standort else .nachAvg

/-! ### Welche Kategorie hat meine Waffe? (§ 44) -/

/-- § 44: Wer stellt auf Antrag fest, zu welcher Kategorie die Schusswaffe gehört und ob sie minderwirksam ist?
    * @key p44/t1/satz1
    * @key p44/t1/satz2 -/
def werStelltFest (istKriegsmaterial lpdErsteInstanz : Bool) : Behoerde := if istKriegsmaterial then .verteidigungsminister else zustaendig lpdErsteInstanz

/-! ### Beschwerde (§ 49) -/

/-- Wessen Bescheid jemand bekämpft. -/
inductive Bescheid where
  | verteidigungsminister
  /-- Innenminister. `deaktivierung`: nach § 42b. -/
  | innenminister (deaktivierung : Bool)
  | waffenbehoerde
  deriving DecidableEq, Repr

/-- Gericht, das über die Beschwerde entscheidet. -/
inductive Gericht where
  | bundesverwaltungsgericht
  | landesverwaltungsgericht
  deriving DecidableEq, Repr

/-- § 49: Welches Gericht entscheidet?
    * @key p49/abs1
    * @key p49/abs2 -/
def Bescheid.gericht : Bescheid → Gericht
  | .verteidigungsminister | .innenminister true => .bundesverwaltungsgericht
  | .innenminister false | .waffenbehoerde => .landesverwaltungsgericht

/-! ### Sätze -/

/-- Befund: Waffenbehörde ist die Bezirkshauptmannschaft oder der Magistrat, in Wien und einigen anderen Städten die Landespolizeidirektion. Es zählt der Hauptwohnsitz. -/
theorem waffg_behoerde :
    zustaendig true = .landespolizeidirektion ∧ zustaendig false = .bezirksverwaltungsbehoerde ∧ ortPrivat true true = .hauptwohnsitz ∧ ortPrivat true false = .hauptwohnsitz ∧ ortPrivat false true = .wohnsitz ∧ ortPrivat false false = .nachAvg ∧
    ortBetrieb true true = .sitz ∧ ortBetrieb false true = .standort ∧ ortBetrieb false false = .nachAvg := by
  decide

/-- Befund: Die Waffenbehörde stellt auf Antrag fest, zu welcher Kategorie eine Schusswaffe gehört. Nur bei Kriegsmaterial ist es der Verteidigungsminister. -/
theorem waffg_kategorie_feststellen :
    werStelltFest false false = .bezirksverwaltungsbehoerde ∧ werStelltFest false true = .landespolizeidirektion ∧ werStelltFest true true = .verteidigungsminister ∧ werStelltFest true false = .verteidigungsminister := by
  decide

/-- Befund: Gegen Bescheide der Waffenbehörde geht die Beschwerde an das Landesverwaltungsgericht. -/
theorem waffg_beschwerde :
    Bescheid.waffenbehoerde.gericht = .landesverwaltungsgericht ∧ Bescheid.verteidigungsminister.gericht = .bundesverwaltungsgericht ∧ (Bescheid.innenminister true).gericht = .bundesverwaltungsgericht ∧ (Bescheid.innenminister false).gericht = .landesverwaltungsgericht := by
  decide

end AustrianLawLean.WaffG.Waffenbehoerde
