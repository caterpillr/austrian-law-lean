import AustrianLawLean.Grundlagen.Wertung

/-!
# Befangenheit, Abgabepflichtige und Parteien (§§ 76 bis 79 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 76 (`NOR40224289`), § 77 (`NOR12043850`), § 78 (`NOR40145052`),
§ 79 (`NOR12043852`), Gesetzesnummer `10003940`.

Zitate:
* **§ 76 Abs 1 (Einleitung):** „Organe der Abgabenbehörden und der Verwaltungsgerichte haben sich der Ausübung ihres Amtes wegen Befangenheit zu
  enthalten und ihre Vertretung zu veranlassen,“
* **§ 76 Abs 1 lit a:** „wenn es sich um ihre eigenen Abgabenangelegenheiten oder um jene eines ihrer Angehörigen (§ 25), oder um jene einer
  Person unter ihrer gesetzlichen Vertretung handelt;“
* **§ 76 Abs 1 lit b:** „wenn sie als Vertreter einer Partei (§ 78) noch bestellt sind oder bestellt waren;“
* **§ 76 Abs 1 lit c:** „wenn sonstige wichtige Gründe vorliegen, die geeignet sind, ihre volle Unbefangenheit in Zweifel zu ziehen;“
* **§ 76 Abs 1 lit d:** „im Beschwerdeverfahren vor den Verwaltungsgerichten überdies, wenn sie an der Erlassung des angefochtenen Bescheides oder
  der Beschwerdevorentscheidung (§ 262) mitgewirkt oder eine Weisung im betreffenden Verfahren erteilt haben oder wenn einer der in lit. a
  genannten Personen dem Beschwerdeverfahren beigetreten ist.“
* **§ 76 Abs 2:** „Bei Gefahr im Verzug hat, wenn die Vertretung durch ein anderes Organ nicht sogleich bewirkt werden kann, auch das befangene
  Organ die unaufschiebbaren Amtshandlungen selbst vorzunehmen. Dies gilt nicht in den in Abs. 1 lit. a bezeichneten Fällen.“
* **§ 77 Abs 1:** „Abgabepflichtiger im Sinne dieses Bundesgesetzes ist, wer nach den Abgabenvorschriften als Abgabenschuldner in Betracht kommt.“
* **§ 78 Abs 1:** „Partei im Abgabenverfahren ist der Abgabepflichtige (§ 77), im Beschwerdeverfahren auch jeder, der eine Beschwerde einbringt
  (Beschwerdeführer), einem Beschwerdeverfahren beigetreten ist (§§ 257 bis 259) oder, ohne Beschwerdeführer zu sein, einen Vorlageantrag
  (§ 264) gestellt hat.“
* **§ 78 Abs 3:** „Andere als die genannten Personen haben die Rechtsstellung einer Partei dann und insoweit, als sie auf Grund abgabenrechtlicher
  Vorschriften die Tätigkeit einer Abgabenbehörde in Anspruch nehmen oder als sich die Tätigkeit einer Abgabenbehörde auf sie bezieht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §76"` abgefragt, die ersten zehn gelesen.

* **VwGH Ra 2021/13/0102** (`ECLI:AT:VWGH:2023:RA2021130102.L03`): »Für die Beurteilung, ob eine Befangenheit iSd § 76 Abs. 1 lit. c BAO
  vorliegt, ist maßgebend, ob ein am Verfahren Beteiligter bei vernünftiger Würdigung aller konkreten Umstände Anlass hat, an der
  Unvoreingenommenheit und objektiven Einstellung des Organwalters zu zweifeln«.
* **VwGH Ro 2021/13/0019** (`ECLI:AT:VWGH:2024:RO2021130019.J08`): »Die Befangenheit eines Mitglieds eines Tribunals ist dann anzunehmen, wenn
  einem Organwalter auch nur der äußere Anschein der Unparteilichkeit mangelt.«
* **OGH RS0115798** (`ECLI:AT:OGH0002:2001:RS0115798`): »Zu den Vertretern gemäß lit b gehören auch Personen, die unzulässigerweise die
  Vertretung der Partei übernehmen und nach außen hin nicht als Vertreter in Erscheinung treten.«

Nicht abgefragt: VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 76 Abs 1 lit a nennt die Angehörigen des § 25; wer das ist, rechnet das Modul nicht (anderes Paket).

## Befunde

* **Befund:** Wer in eigener Sache oder in der Sache eines Angehörigen befangen ist, darf auch bei Gefahr im Verzug nicht selbst handeln
  (`bao_eigene_sache_nie`).
* **Befund:** Wer einmal Vertreter einer Partei war, ist auch nach dem Ende der Vertretung befangen (`bao_frueherer_vertreter`).

**Annahmen:** Die ‚sonstigen wichtigen Gründe‘ sind eine Wertung. Für Beschwerdeverfahren vor dem Verwaltungsgericht gilt lit d zusätzlich zu lit a
bis c.

## Nicht modelliert

* Die Rechtsfolge eines Verstoßes (Verfahrensmangel, Wiederaufnahme), die Ablehnung durch die Partei und die Befangenheit nach dem FinStrG
  oder dem AVG (eigene Regeln).

## Stellen

@nicht-modelliert p79/t1/satz1: Rechts- und Handlungsfähigkeit nach bürgerlichem Recht: Verweis.
@nicht-modelliert p79/t1/satz2: § 2 ZPO sinngemäß: Verweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76 bis 79 BAO | `bao_eigene_sache_nie`, `bao_frueherer_vertreter`, `bao_partei_beispiele`

namespace AustrianLawLean.BAO.Befangenheit76

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Befangenheit (§ 76) -/

/-- Die Umstände um ein Organ (§ 76 Abs 1). -/
structure Lage where
  /-- Eigene Abgabenangelegenheit. -/
  eigene : Bool
  /-- Angelegenheit eines Angehörigen (§ 25) oder einer Person unter gesetzlicher Vertretung des Organs. -/
  angehoerigeOderVertretene : Bool
  /-- Als Vertreter einer Partei bestellt oder bestellt gewesen. -/
  vertreterBestelltGewesen : Bool
  /-- Sonstige wichtige Gründe, die die volle Unbefangenheit in Zweifel ziehen (lit c). -/
  wichtigeGruende : Wertung
  /-- Das Verfahren ist eine Beschwerde vor dem Verwaltungsgericht. -/
  beschwerdeVerwaltungsgericht : Bool
  /-- An Bescheid oder Beschwerdevorentscheidung mitgewirkt oder Weisung im Verfahren erteilt. -/
  mitgewirkt : Bool
  /-- Eine der in lit a genannten Personen ist der Beschwerde beigetreten. -/
  angehoerigerBeigetreten : Bool

/-- § 76 Abs 1 lit a: eigene Sache, Sache eines Angehörigen oder einer vertretenen Person.
    @key p76/abs1/lita -/
def litA (l : Lage) : Bool := l.eigene || l.angehoerigeOderVertretene

/-- § 76 Abs 1: Ist das Organ befangen? Die Aufzählung der Gründe ist eine Oder-Verknüpfung; lit d nur vor dem Verwaltungsgericht.
    @key p76/abs1/satz1, p76/abs1/litb, p76/abs1/litc, p76/abs1/litd -/
def befangen (l : Lage) : Wertung :=
  Wertung.oder
    (if litA l || l.vertreterBestelltGewesen ||
        (l.beschwerdeVerwaltungsgericht && (l.mitgewirkt || l.angehoerigerBeigetreten)) then .ja else .nein)
    l.wichtigeGruende

/-- Was ein befangenes Organ tun muss (§ 76 Abs 1 und 2). -/
inductive Folge where
  /-- Nicht befangen: Das Organ handelt. -/
  | handelt
  /-- Befangen: Das Organ enthält sich und veranlasst die Vertretung. -/
  | enthaelt
  /-- Befangen, aber Gefahr im Verzug ohne sofortige Vertretung: unaufschiebbare Amtshandlungen selbst. -/
  | unaufschiebbaresSelbst
  /-- Offen, ob befangen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 1 und 2: Folge für das Organ. `gefahrImVerzug`; `vertretungSofort`: die Vertretung durch ein anderes Organ kann sogleich
    bewirkt werden; `unaufschiebbar`: die Amtshandlung ist unaufschiebbar. In den Fällen der lit a gilt die Ausnahme nie.
    @key p76/abs2/satz1, p76/abs2/satz2 -/
def folge (l : Lage) (gefahrImVerzug vertretungSofort unaufschiebbar : Bool) : Folge :=
  match befangen l with
  | .nein => .handelt
  | b =>
    if !litA l && gefahrImVerzug && !vertretungSofort && unaufschiebbar then .unaufschiebbaresSelbst
    else match b with
      | .offen => .offen
      | _ => .enthaelt

/-- Ein Organ ohne jeden Grund (Beispiel). -/
def musterLage : Lage := ⟨false, false, false, .nein, false, false, false⟩

/-- Befund: In eigener Sache und in der eines Angehörigen oder einer vertretenen Person enthält sich das Organ immer; die Ausnahme
    bei Gefahr im Verzug gilt nicht. -/
theorem bao_eigene_sache_nie (l : Lage) (gefahrImVerzug vertretungSofort unaufschiebbar : Bool) (h : litA l = true) :
    folge l gefahrImVerzug vertretungSofort unaufschiebbar = .enthaelt := by
  have hb : befangen l = .ja := by simp [befangen, h, Wertung.oder]
  simp [folge, hb, h]

theorem bao_gefahr_im_verzug :
    folge { musterLage with vertreterBestelltGewesen := true } true false true = .unaufschiebbaresSelbst := by decide

theorem bao_frueherer_vertreter :
    befangen { musterLage with vertreterBestelltGewesen := true } = .ja ∧
    folge { musterLage with vertreterBestelltGewesen := true } false false true = .enthaelt := by decide

theorem bao_befangen_beispiele :
    befangen musterLage = .nein ∧ folge musterLage true false true = .handelt ∧
    befangen { musterLage with wichtigeGruende := .ja } = .ja ∧ befangen { musterLage with wichtigeGruende := .offen } = .offen ∧
    folge { musterLage with wichtigeGruende := .offen } false false false = .offen ∧
    befangen { musterLage with mitgewirkt := true } = .nein ∧
    befangen { musterLage with beschwerdeVerwaltungsgericht := true, mitgewirkt := true } = .ja ∧
    befangen { musterLage with beschwerdeVerwaltungsgericht := true, angehoerigerBeigetreten := true } = .ja ∧
    befangen { musterLage with angehoerigerBeigetreten := true } = .nein ∧
    befangen { musterLage with eigene := true, wichtigeGruende := .offen } = .ja ∧
    folge { musterLage with wichtigeGruende := .ja } true true true = .enthaelt ∧
    folge { musterLage with wichtigeGruende := .ja } false false true = .enthaelt ∧
    folge { musterLage with wichtigeGruende := .ja } true false false = .enthaelt ∧
    folge { musterLage with wichtigeGruende := .offen } true false true = .unaufschiebbaresSelbst := by decide

/-! ## Abgabepflichtige und Parteien (§§ 77, 78) -/

/-- § 77: Abgabepflichtiger ist, wer als Abgabenschuldner in Betracht kommt; die Anordnungen für ihn gelten sinngemäß für die
    persönlich Haftenden, soweit nicht anderes bestimmt ist.
    @key p77/abs1, p77/abs2 -/
def anordnungGilt (alsSchuldnerInBetracht haftet andersBestimmt : Bool) : Bool :=
  alsSchuldnerInBetracht || (haftet && !andersBestimmt)

/-- Die Merkmale eines Beteiligten im Sinn des § 78. -/
structure Beteiligte where
  /-- Ist Abgabepflichtiger (§ 77). -/
  abgabepflichtig : Bool
  /-- Bringt eine Beschwerde ein. -/
  beschwerdefuehrer : Bool
  /-- Ist einem Beschwerdeverfahren beigetreten. -/
  beigetreten : Bool
  /-- Hat ohne Beschwerdeführer zu sein einen Vorlageantrag gestellt. -/
  vorlageantrag : Bool
  /-- Empfänger eines vorgesehenen Feststellungsbescheids. -/
  feststellungsbescheid : Bool
  /-- Körperschaft mit Zerlegungsanteil oder Anspruch auf Zuteilung. -/
  zerlegungsanteil : Bool
  /-- Nimmt die Tätigkeit der Abgabenbehörde in Anspruch oder sie bezieht sich auf die Person. -/
  behoerdentaetigkeitBezogen : Bool

/-- § 78: Hat die Person Parteistellung? `beschwerdeverfahren`: Es geht um ein Beschwerdeverfahren.
    @key p78/abs1, p78/abs2/satz1, p78/abs2/lita, p78/abs2/litb, p78/abs3 -/
def partei (b : Beteiligte) (beschwerdeverfahren : Bool) : Bool :=
  b.abgabepflichtig || (beschwerdeverfahren && (b.beschwerdefuehrer || b.beigetreten || b.vorlageantrag)) ||
    b.feststellungsbescheid || b.zerlegungsanteil || b.behoerdentaetigkeitBezogen

/-- Eine Person ohne jedes Merkmal (Beispiel). -/
def musterBeteiligte : Beteiligte := ⟨false, false, false, false, false, false, false⟩

theorem bao_partei_beispiele :
    anordnungGilt true false false = true ∧ anordnungGilt false true false = true ∧ anordnungGilt false true true = false ∧
    anordnungGilt false false false = false ∧
    partei musterBeteiligte false = false ∧ partei musterBeteiligte true = false ∧
    partei { musterBeteiligte with abgabepflichtig := true } false = true ∧
    partei { musterBeteiligte with beschwerdefuehrer := true } true = true ∧
    partei { musterBeteiligte with beschwerdefuehrer := true } false = false ∧
    partei { musterBeteiligte with beigetreten := true } true = true ∧
    partei { musterBeteiligte with vorlageantrag := true } true = true ∧
    partei { musterBeteiligte with feststellungsbescheid := true } false = true ∧
    partei { musterBeteiligte with zerlegungsanteil := true } false = true ∧
    partei { musterBeteiligte with behoerdentaetigkeitBezogen := true } false = true := by decide

end AustrianLawLean.BAO.Befangenheit76
