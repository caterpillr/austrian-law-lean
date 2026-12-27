import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mutterschutzgesetz 1979: Behörden, Strafen, Übergang und Vollziehung (§§ 35 bis 39)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 35 (`NOR40149477`), § 36 (`NOR40137999`), § 37 (`NOR40052581`), § 38 (`NOR12099249`), § 38a (`NOR12110946`),
§ 38b (`NOR12117716`), § 38c (`NOR12110948`), § 38d (`NOR40022222`), § 39 (`NOR40235155`).

Zitate:
* **§ 35 MSchG 1979:**
  * § 35 Abs 1: „Die nach diesem Bundesgesetz den Arbeitsinspektoraten zustehenden Aufgaben und Befugnisse sind in den vom Wirkungsbereich der Arbeitsinspektion ausgenommenen Betrieben von den zur Wahrnehmung des Dienstnehmerschutzes sonst berufenen Behörden wahrzunehmen.“
  * § 35 Abs 2 Satz 1: „Bescheide gemäß § 6 Abs. 3 und § 7 Abs. 3 sind zu befristen.“
  * § 35 Abs 2 Satz 2: „Bescheide gemäß § 6 Abs. 3 und § 7 Abs. 3 sind zu widerrufen oder abzuändern, wenn die Voraussetzungen nicht mehr vorliegen.“
  * § 35 Abs 2 Satz 3: „Beschwerden gegen Bescheide gemäß § 4 Abs. 2 Z 9, Abs. 4 und 5, § 5 Abs. 4 und § 9 Abs. 3 kommt keine aufschiebende Wirkung zu.“
  * § 35 Abs 3: „Zeugnisse gemäß § 3 Abs. 3, Bestätigungen gemäß den §§ 4a Abs. 1, 15f Abs. 3, 15j Abs. 8 sowie Amtshandlungen gemäß § 3 Abs. 3 und § 31 Abs. 2 letzter Satz sind von Stempelgebühren und Bundesverwaltungsabgaben befreit.“
* **§ 36 MSchG 1979:**
  * § 36: „Zuständige Verwaltungsbehörde im Sinne des § 5 Abs. 4 und § 9 Abs. 3 und 4 ist für die dem Arbeitsinspektionsgesetz 1993 unterliegenden Betriebe und für Privathaushalte die Bezirksverwaltungsbehörde.“
* **§ 37 MSchG 1979:**
  * § 37 Abs 1: „Dienstgeber oder deren Bevollmächtigte, die den § 2a, § 2b, § 3 Abs. 1, 3, 6 und 7, § 4 Abs. 1 bis 3, 5 und 6, § 4a, § 5 Abs. 1 bis 3, §§ 6 bis 8a, § 9 Abs. 1 und 2, § 31 Abs. 2, § 32 oder einem Bescheid nach § 4 Abs. 2 Z 9 und Abs. 5, § 5 Abs. 4, § 9 Abs. 3 und 4 zuwiderhandeln, sind, wenn die Tat nicht nach anderen Vorschriften mit strengerer Strafe bedroht ist, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 70 Euro bis 1 820 Euro, im Wiederholungsfalle von 220 Euro bis 3 630 Euro zu bestrafen.“
  * § 37 Abs 2 Satz 1: „Abs. 1 ist nicht anzuwenden, wenn die Zuwiderhandlung vom Organ einer Gebietskörperschaft begangen worden ist.“
  * § 37 Abs 2 Satz 2: „Besteht bei einer Bezirksverwaltungsbehörde der Verdacht einer Zuwiderhandlung durch ein solches Organ, so hat sie, wenn es sich um ein Organ des Bundes oder eines Landes handelt, eine Anzeige an das oberste Organ, dem das der Zuwiderhandlung verdächtige Organ untersteht (Art. 20 Abs. 1 erster Satz B-VG), zu erstatten, in allen anderen Fällen aber an die Aufsichtsbehörde.“
* **§ 38 MSchG 1979:**
  * § 38 Satz 1: „Bestimmungen in Kollektivverträgen, Betriebsvereinbarungen und Arbeitsordnungen, die den Dienstnehmerinnen vor und nach ihrer Entbindung einen weitergehenden Schutz als dieses Bundesgesetz gewähren, werden durch dieses Bundesgesetz nicht berührt.“
  * § 38 Satz 2: „(BGBl. Nr. 342/1978, Art. I Z 19)“
* **§ 38a MSchG 1979:**
  * § 38a: „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 38b MSchG 1979:**
  * § 38b Abs 1 Satz 1: „Ansprüche, die durch das Bundesgesetz BGBl. Nr. 833/1992 neu geschaffen wurden, haben nur Eltern, Adoptiv- oder Pflegeeltern, wenn das Kind nach dem 31. Dezember 1992 geboren wurde.“
  * § 38b Abs 1 Satz 2: „Die Meldefristen für die Inanspruchnahme von Karenzurlauben oder von zu vereinbarenden Teilzeitbeschäftigungen verlängern sich nach Geburten, die zwischen dem 1. Jänner 1993 und der Kundmachung des Bundesgesetzes BGBl. Nr. 833/1992 erfolgen, um vier Wochen nach der Kundmachung dieses Bundesgesetzes.“
  * § 38b Abs 1 Satz 3: „Ansprüche von Eltern, Adoptiv- oder Pflegeeltern, deren Kind vor dem 1. Jänner 1993 geboren wurde, richten sich nach den gesetzlichen Bestimmungen, die unmittelbar vor ihrer Änderung durch dieses Bundesgesetz gegolten haben.“
  * § 38b Abs 2: „Bestehende Regelungen in Normen der kollektiven Rechtsgestaltung oder in Einzelvereinbarungen über die Anrechnung von Zeiten eines Karenzurlaubes für Ansprüche, die sich nach der Dauer der Dienstzeit richten, werden auf den Anspruch nach § 15e Abs. 2 letzter Satz angerechnet.“
  * § 38b Abs 3 Satz 1: „Ansprüche, die durch das Bundesgesetz BGBl. I Nr. 153/1999 neu geschaffen wurden, haben nur Mütter (Adoptiv- oder Pflegemütter), wenn das Kind nach dem 31. Dezember 1999 geboren wurde.“
  * § 38b Abs 3 Satz 2: „Ansprüche von Eltern (Adoptiv- oder Pflegeeltern), deren Kind vor dem 1. Jänner 2000 geboren wurde, richten sich nach den gesetzlichen Bestimmungen, die unmittelbar vor ihrer Änderung durch dieses Bundesgesetz gegolten haben.“
* **§ 38c MSchG 1979:**
  * § 38c: „In Arbeitsstätten, die vor Inkrafttreten dieses Bundesgesetzes errichtet wurden und die über keine Ruhemöglichkeiten im Sinne des § 8a verfügen, sind solche Ruhemöglichkeiten bis spätestens 1. Jänner 1996 herzustellen.“
* **§ 38d MSchG 1979:**
  * § 38d Abs 1: „Mütter, deren Kinder nach dem 30. Juni 2000, jedoch vor dem Tag der Kundmachung des Bundesgesetzes BGBl. I Nr. 103/2001 geboren wurden, können, wenn sich entweder Mutter oder Vater am Tag der Kundmachung in Karenz befindet oder einen Teil der Karenz aufgeschoben haben, binnen drei Monaten ab Kundmachung ihrem Dienstgeber bekannt geben, ob sie Karenz bis zum Ablauf des zweiten Lebensjahres des Kindes nach den Bestimmungen dieses Bundesgesetzes in der Fassung BGBl. I Nr. 103/2001 in Anspruch nehmen.“
  * § 38d Abs 2: „Mütter, deren Kinder nach dem 30. Juni 2000, jedoch vor dem 1. Jänner 2002 geboren wurden, können ab 1. Jänner 2002 eine Beschäftigung im Sinne des § 15e Abs. 2 und 3 dieses Bundesgesetzes in der Fassung BGBl. I Nr. 103/2001 vereinbaren.“
  * § 38d Abs 3: „Vor dem 1. Jänner 2002 vereinbarte Teilzeitbeschäftigungen nach den Bestimmungen dieses Bundesgesetzes in der Fassung BGBl. I Nr. 153/1999 bleiben aufrecht, soweit Dienstgeber und Dienstnehmerin nicht anderes vereinbaren.“
  * § 38d Abs 4: „Vor dem 1. Jänner 2002 bescheidmäßig festgelegte Teilzeitbeschäftigungen nach den Bestimmungen dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 153/1999 bleiben aufrecht, soweit nicht auf Antrag der Beamtin durch Bescheid eine Abänderung verfügt wird.“
* **§ 39 MSchG 1979:**
  * § 39 Abs 1 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind betraut:“
  * § 39 Abs 1 Z 1: „für Dienstverhältnisse zum Bund der Bundeskanzler, soweit jedoch der Wirkungsbereich der Arbeitsinspektion betroffen ist, im Einvernehmen mit dem Bundesminister für Arbeit; in Angelegenheiten, die nur den Wirkungsbereich eines Bundesministers betreffen, dieser Bundesminister, soweit jedoch der Wirkungsbereich der Arbeitsinspektion betroffen ist, im Einvernehmen mit dem Bundesminister für Arbeit; soweit finanzielle Angelegenheiten betroffen sind, ist im Einvernehmen mit dem Bundesminister für Finanzen vorzugehen;“
  * § 39 Abs 1 Z 2: „für Dienstverhältnisse zu den Ländern, Gemeinden und Gemeindeverbänden, soweit es sich um Bedienstete handelt, die in Betrieben tätig sind, der Bundesminister für Arbeit; soweit finanzielle Angelegenheiten betroffen sind, ist im Einvernehmen mit dem Bundesminister für Finanzen vorzugehen;“
  * § 39 Abs 1 Z 3: „für Dienstverhältnisse der Lehrer und Erzieher für die in Art. 14a Abs. 2 lit. a bis d B-VG genannten Einrichtungen der Bundesminister für Landwirtschaft, Regionen und Tourismus im Einvernehmen mit dem Bundeskanzler; soweit finanzielle Angelegenheiten betroffen sind, ist im Einvernehmen mit dem Bundesminister für Finanzen vorzugehen;“
  * § 39 Abs 1 Z 4: „für sonstige Dienstverhältnisse der Bundesminister für Arbeit.“
  * § 39 Abs 2: „Für Dienstverhältnisse der Lehrer für öffentliche Pflichtschulen (Art. 14 Abs. 2 B-VG) sowie der Lehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen und der Erzieher für öffentliche Schülerheime, die ausschließlich oder vorwiegend für Schüler der öffentlichen land- und forstwirtschaftlichen Berufs- und Fachschulen bestimmt sind (Art. 14a Abs. 3 B-VG), obliegt die Vollziehung dieses Bundesgesetzes, soweit nicht die Erlassung von Durchführungsverordnungen dem Bund vorbehalten ist, den Ländern.“
  * § 39 Abs 3: „Verordnungen auf Grund dieses Bundesgesetzes sind für die Dienstverhältnisse der Lehrer für öffentliche Pflichtschulen (Art. 14 Abs. 2 B-VG) vom Bundesminister für Bildung, Wissenschaft und Forschung im Einvernehmen mit dem Bundeskanzler, für die Dienstverhältnisse der Lehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen und der Erzieher für öffentliche Schülerheime, die ausschließlich oder vorwiegend für Schüler der öffentlichen land- und forstwirtschaftlichen Berufs- und Fachschulen bestimmt sind (Art. 14a Abs. 3 B-VG), vom Bundesminister für Landwirtschaft, Regionen und Tourismus im Einvernehmen mit dem Bundeskanzler zu erlassen; soweit finanzielle Angelegenheiten betroffen sind, ist im Einvernehmen mit dem Bundesminister für Finanzen vorzugehen.“
  * § 39 Abs 4 Satz 1: „Mit der Wahrnehmung der dem Bund gemäß Art. 14 Abs. 8 B-VG zustehenden Rechte ist der Bundesminister für Bildung, Wissenschaft und Forschung im Einvernehmen mit dem Bundeskanzler betraut.“
  * § 39 Abs 4 Satz 2: „Mit der Wahrnehmung der dem Bund gemäß Art. 14a Abs. 6 B-VG zustehenden Rechte ist für die im Art. 14a Abs. 3 lit. b B-VG genannten Personen der Bundesminister für Landwirtschaft, Regionen und Tourismus betraut.“
  * § 39 Abs 5: „Soweit § 35 Abs. 3 eine Befreiung von den Stempelgebühren vorsieht, ist der Bundesminister für Finanzen und soweit diese Bestimmung eine Befreiung von den Bundesverwaltungsabgaben vorsieht, der Bundesminister für Arbeit im Einvernehmen mit dem Bundesminister für Finanzen mit der Vollziehung betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 37 wird ab dem 23. Juni 2004 beantwortet, dem Inkrafttreten der heutigen Fassung (`NOR40052581`); seit 1. Jänner 2002 gelten die Euro-Beträge
(§ 40 Abs 12). § 32 ist mit 1. Juli 2017 entfallen (BGBl I 40/2017, § 40 Abs 27).

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `Justiz` `MuttSchG §37` und `MSchG 1979 §35` bis `§39` (je 0 Treffer), `VwGH`
`MSchG 1979 §37` (4 Treffer).
* **VwGH 90/19/0250** (ECLI:AT:VWGH:1990:1990190250.X01): »Ein Verstoß gegen § 12 MSchG 1979 fällt nicht unter die Strafsanktion des § 37 Abs 1 dieses Gesetzes.«
* **VwGH 90/19/0250** (ECLI:AT:VWGH:1990:1990190250.X02): § 37 Abs 1 erfasst den Inhalt des Gesetzes »nur insoweit«, »als dieses eine übertretbare Norm enthält, was auf § 12 MSchG 1979 nicht zutrifft«.
* **VwGH 88/08/0154** (ECLI:AT:VWGH:1990:1988080154.X02): Dass die Schwangere selbst zur verbotenen Arbeit drängt, macht die Gefährdung nicht unerheblich (Strafbemessung).
* **VwGH 86/08/0073** (ECLI:AT:VWGH:1988:1986080073.X02): Wird eine werdende Mutter nur auf ihren Wunsch am Feiertag beschäftigt, bleibt
  das Verhalten nicht erheblich hinter dem typischen Unrechts- und Schuldgehalt zurück: kein Absehen von der Strafe nach
  § 21 Abs 1 VStG (damalige Fassung).

## Befunde

* **§ 37 verweist auf einen aufgehobenen Paragrafen (`mschg_p32_leer`):** § 37 Abs 1 nennt noch § 32, der seit
  1. Juli 2017 nicht mehr besteht.
* **§ 38b Abs 2 verweist an die alte Stelle:** Der „§ 15e Abs. 2 letzter Satz“ über die Anrechnung steht seit der
  Aufteilung durch BGBl I 103/2001 nicht mehr in § 15e Abs 2 (dort heute die Beschäftigung während der Karenz), sondern
  in § 15f Abs 1. Die Regel wird deshalb nicht nachgebildet.
* **Kein Verwaltungsstraftatbestand für Kündigung und Entlassung (`mschg_strafe_verstoesse`):** § 37 nennt die
  §§ 10, 12, 14 und 15 ff nicht. Ihre Folgen sind zivilrechtlich; andere Strafvorschriften prüft das Modell nicht.

## Nicht modelliert

* Strafbemessung (VStG), Verjährung und das Zusammentreffen mit anderen Strafdrohungen.
* Die verlängerten Meldefristen für Geburten im ersten Halbjahr 1993 (§ 38b Abs 1 Satz 2, Kundmachungstag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35 bis 39 MSchG 1979 | `mschg_strafe_hoehe`, `mschg_strafe_verstoesse`, `mschg_p32_leer`

set_option autoImplicit false

/-! @nicht-modelliert 10008464/p38/t1/satz2: Fundstellenangabe ohne Inhalt.
    @nicht-modelliert 10008464/p38a/t1: Dynamische Verweisung auf andere Bundesgesetze (Auslegungsregel).
    @nicht-modelliert 10008464/p38b/abs1/satz2: Verlängerte Meldefristen für Geburten ab 1. Jänner 1993 bis zur Kundmachung von BGBl 833/1992.
    @nicht-modelliert 10008464/p38b/abs2: Verweis auf § 15e Abs 2 letzter Satz, dort seit BGBl I 103/2001 nicht mehr vorhanden. -/

namespace AustrianLawLean.MSchG.StrafenUebergang35

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Behörden und Bescheide (§§ 35, 36) -/

/-- Wer die Aufgaben der Arbeitsinspektorate wahrnimmt. -/
inductive Behoerde35 where
  | arbeitsinspektorat
  /-- Die zur Wahrnehmung des Dienstnehmerschutzes sonst berufene Behörde. -/
  | sonstige
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 1.
    @key 10008464/p35/abs1 -/
def aufsichtsbehoerde (vonArbeitsinspektionAusgenommen : Wertung) : Behoerde35 :=
  match vonArbeitsinspektionAusgenommen with
  | .ja => .sonstige
  | .nein => .arbeitsinspektorat
  | .offen => .offen

/-- Bescheide, die § 35 Abs 2 nennt. -/
inductive Bescheid where
  | p4Abs2Z9 | p4Abs4 | p4Abs5 | p5Abs4 | p6Abs3 | p7Abs3 | p9Abs3 | p9Abs4
  deriving DecidableEq, Repr

/-- § 35 Abs 2 Satz 1: Bescheide nach § 6 Abs 3 und § 7 Abs 3 sind zu befristen.
    @key 10008464/p35/abs2/satz1 -/
def zuBefristen : Bescheid → Bool
  | .p6Abs3 | .p7Abs3 => true
  | _ => false

/-- § 35 Abs 2 Satz 2: Fallen die Voraussetzungen weg, ist zu widerrufen oder abzuändern. `none`: § 35 sagt nichts.
    @key 10008464/p35/abs2/satz2 -/
def zuWiderrufen (b : Bescheid) (voraussetzungenLiegenVor : Bool) : Option Bool :=
  if zuBefristen b then some (!voraussetzungenLiegenVor) else none

/-- § 35 Abs 2 Satz 3: Keine aufschiebende Wirkung der Beschwerde gegen diese Bescheide. `none`: nicht genannt.
    @key 10008464/p35/abs2/satz3 -/
def aufschiebendeWirkung : Bescheid → Option Bool
  | .p4Abs2Z9 | .p4Abs4 | .p4Abs5 | .p5Abs4 | .p9Abs3 => some false
  | _ => none

/-- Schriften und Amtshandlungen. -/
inductive Schrift where
  | zeugnis3Abs3
  | bestaetigung4aAbs1
  | bestaetigung15fAbs3
  | bestaetigung15jAbs8
  | amtshandlung3Abs3
  | amtshandlung31Abs2
  | andere
  deriving DecidableEq, Repr

/-- § 35 Abs 3: befreit von Stempelgebühren und Bundesverwaltungsabgaben. `none`: § 35 nennt sie nicht.
    @key 10008464/p35/abs3 -/
def gebuehrenfrei : Schrift → Option Bool
  | .andere => none
  | _ => some true

/-- § 36: Die Bezirksverwaltungsbehörde ist für § 5 Abs 4 und § 9 Abs 3 und 4 zuständig, für Betriebe unter dem
    ArbIG und für Privathaushalte. `none`: § 36 sagt nichts.
    @key 10008464/p36/t1 -/
def zustaendig36 (b : Bescheid) (arbIGBetriebOderPrivathaushalt : Bool) : Option Bool :=
  match b with
  | .p5Abs4 | .p9Abs3 | .p9Abs4 => if arbIGBetriebOderPrivathaushalt then some true else none
  | _ => none

theorem mschg_behoerden :
    aufsichtsbehoerde .ja = .sonstige ∧ aufsichtsbehoerde .nein = .arbeitsinspektorat ∧
    aufsichtsbehoerde .offen = .offen ∧ zuBefristen .p6Abs3 = true ∧ zuBefristen .p7Abs3 = true ∧
    zuBefristen .p5Abs4 = false ∧ zuWiderrufen .p6Abs3 false = some true ∧ zuWiderrufen .p6Abs3 true = some false ∧
    zuWiderrufen .p5Abs4 false = none ∧ aufschiebendeWirkung .p4Abs4 = some false ∧
    aufschiebendeWirkung .p9Abs3 = some false ∧ aufschiebendeWirkung .p9Abs4 = none ∧
    gebuehrenfrei .zeugnis3Abs3 = some true ∧ gebuehrenfrei .andere = none ∧
    zustaendig36 .p9Abs4 true = some true ∧ zustaendig36 .p9Abs4 false = none ∧
    zustaendig36 .p6Abs3 true = none := by decide

/-! ## Strafen (§ 37) -/

/-- Zuwiderhandlungen: die in § 37 Abs 1 genannten und vier nicht genannte Vorschriften. -/
inductive Verstoss where
  | p2a | p2b | p3Abs1 | p3Abs3 | p3Abs6 | p3Abs7 | p4Abs1 | p4Abs2 | p4Abs3 | p4Abs5 | p4Abs6 | p4a
  | p5Abs1 | p5Abs2 | p5Abs3 | p6 | p7 | p8 | p8a | p9Abs1 | p9Abs2 | p31Abs2 | p32
  | bescheid4Abs2Z9 | bescheid4Abs5 | bescheid5Abs4 | bescheid9Abs3 | bescheid9Abs4
  | p10 | p12 | p14 | p15ff
  deriving DecidableEq, Repr

/-- Nennt § 37 Abs 1 die Vorschrift, und besteht sie am Tag noch? -/
def genannt (v : Verstoss) (am : Datum) : Bool :=
  match v with
  | .p10 | .p12 | .p14 | .p15ff => false
  | .p32 => Datum.lt am ⟨2017, 7, 1⟩
  | _ => true

/-- Wer zuwidergehandelt hat. -/
inductive Taeter where
  | dienstgeber
  | bevollmaechtigter
  /-- Organ des Bundes oder eines Landes. -/
  | organBundOderLand
  /-- Organ einer anderen Gebietskörperschaft. -/
  | organAndereKoerperschaft
  | andere
  deriving DecidableEq, Repr

/-- Die Rechtsfolge. -/
inductive Folge where
  /-- Geldstrafe der Bezirksverwaltungsbehörde, Rahmen in Cent. -/
  | geldstrafe (minCent maxCent : Nat)
  /-- § 37 Abs 1 erfasst es nicht (andere Vorschriften bleiben möglich). -/
  | keineNachParagraph37
  /-- Nach anderen Vorschriften mit strengerer Strafe bedroht: § 37 tritt zurück. -/
  | strengereStrafeGehtVor
  /-- Anzeige an das oberste Organ (Art 20 Abs 1 B-VG). -/
  | anzeigeOberstesOrgan
  /-- Anzeige an die Aufsichtsbehörde. -/
  | anzeigeAufsichtsbehoerde
  | offen
  deriving DecidableEq, Repr

/-- § 37: Rechtsfolge einer Zuwiderhandlung (beim Organ: des Verdachts) am Tag `am`. Vor dem 23. Juni 2004 `none`.
    @key 10008464/p37/abs1, 10008464/p37/abs2/satz1, 10008464/p37/abs2/satz2 -/
def folge37 (v : Verstoss) (am : Datum) (t : Taeter) (strengereStrafe : Wertung) (wiederholung : Bool) : Option Folge :=
  if Datum.lt am ⟨2004, 6, 23⟩ then none
  else some
    (if !genannt v am then .keineNachParagraph37
    else match t with
      | .organBundOderLand => .anzeigeOberstesOrgan
      | .organAndereKoerperschaft => .anzeigeAufsichtsbehoerde
      | .andere => .keineNachParagraph37
      | _ => match strengereStrafe with
        | .ja => .strengereStrafeGehtVor
        | .offen => .offen
        | .nein => if wiederholung then .geldstrafe 22000 363000 else .geldstrafe 7000 182000)

theorem mschg_strafe_hoehe :
    folge37 .p3Abs1 ⟨2026, 1, 1⟩ .dienstgeber .nein false = some (.geldstrafe 7000 182000) ∧
    folge37 .p6 ⟨2026, 1, 1⟩ .bevollmaechtigter .nein true = some (.geldstrafe 22000 363000) ∧
    folge37 .p6 ⟨2026, 1, 1⟩ .dienstgeber .ja false = some .strengereStrafeGehtVor ∧
    folge37 .p6 ⟨2026, 1, 1⟩ .dienstgeber .offen false = some .offen ∧
    folge37 .p6 ⟨2026, 1, 1⟩ .organBundOderLand .nein false = some .anzeigeOberstesOrgan ∧
    folge37 .p6 ⟨2026, 1, 1⟩ .organAndereKoerperschaft .nein true = some .anzeigeAufsichtsbehoerde ∧
    folge37 .p6 ⟨2026, 1, 1⟩ .andere .nein false = some .keineNachParagraph37 ∧
    folge37 .p6 ⟨2004, 6, 23⟩ .dienstgeber .nein false = some (.geldstrafe 7000 182000) ∧
    folge37 .p6 ⟨2004, 6, 22⟩ .dienstgeber .nein false = none := by decide +kernel

theorem mschg_strafe_verstoesse :
    folge37 .p10 ⟨2026, 1, 1⟩ .dienstgeber .nein false = some .keineNachParagraph37 ∧
    folge37 .p12 ⟨2026, 1, 1⟩ .dienstgeber .nein false = some .keineNachParagraph37 ∧
    folge37 .p14 ⟨2026, 1, 1⟩ .dienstgeber .nein false = some .keineNachParagraph37 ∧
    folge37 .p15ff ⟨2026, 1, 1⟩ .dienstgeber .nein false = some .keineNachParagraph37 ∧
    folge37 .p8a ⟨2026, 1, 1⟩ .dienstgeber .nein false = some (.geldstrafe 7000 182000) ∧
    folge37 .bescheid9Abs4 ⟨2026, 1, 1⟩ .dienstgeber .nein false = some (.geldstrafe 7000 182000) := by
  decide +kernel

/-- § 32 ist mit 1. Juli 2017 entfallen; der Verweis in § 37 Abs 1 läuft seither leer. -/
theorem mschg_p32_leer :
    genannt .p32 ⟨2017, 6, 30⟩ = true ∧ genannt .p32 ⟨2017, 7, 1⟩ = false ∧
    folge37 .p32 ⟨2026, 1, 1⟩ .dienstgeber .nein false = some .keineNachParagraph37 := by decide +kernel

/-! ## Günstigere Regeln (§ 38) -/

/-- Woher die weitergehende Regel stammt. -/
inductive Quelle where
  | kollektivvertrag | betriebsvereinbarung | arbeitsordnung | einzelvertrag
  deriving DecidableEq, Repr

/-- § 38 Satz 1: Weitergehender Schutz aus Kollektivvertrag, Betriebsvereinbarung oder Arbeitsordnung bleibt
    (`gesetz` und `regel` als Ausmaß des Schutzes, größer ist mehr). `none`: § 38 nennt den Einzelvertrag nicht.
    @key 10008464/p38/t1/satz1 -/
def schutzausmass (q : Quelle) (gesetz regel : Nat) : Option Nat :=
  match q with
  | .einzelvertrag => none
  | _ => some (max gesetz regel)

theorem mschg_guenstiger :
    schutzausmass .kollektivvertrag 16 20 = some 20 ∧ schutzausmass .betriebsvereinbarung 16 8 = some 16 ∧
    schutzausmass .arbeitsordnung 16 16 = some 16 ∧ schutzausmass .einzelvertrag 16 20 = none := by decide

/-! ## Übergang (§§ 38b bis 38d) -/

/-- Welches Recht gilt. -/
inductive Recht where
  | neu
  /-- Die Bestimmungen unmittelbar vor der Änderung. -/
  | bisherig
  deriving DecidableEq, Repr

/-- § 38b Abs 1 Satz 1 und 3: Ansprüche durch BGBl 833/1992 nur bei Geburt nach dem 31. Dezember 1992.
    @key 10008464/p38b/abs1/satz1, 10008464/p38b/abs1/satz3 -/
def recht1992 (geburt : Datum) : Recht := if Datum.lt ⟨1992, 12, 31⟩ geburt then .neu else .bisherig

/-- § 38b Abs 3: Ansprüche durch BGBl I 153/1999 nur bei Geburt nach dem 31. Dezember 1999.
    @key 10008464/p38b/abs3/satz1, 10008464/p38b/abs3/satz2 -/
def recht1999 (geburt : Datum) : Recht := if Datum.lt ⟨1999, 12, 31⟩ geburt then .neu else .bisherig

/-- § 38c: Ruhemöglichkeiten in alten Arbeitsstätten bis 1. Jänner 1996. `none`: nicht betroffen (neuer als das
    Gesetz oder mit Ruhemöglichkeit); `some true`: am Tag säumig.
    @key 10008464/p38c/t1 -/
def ruhemoeglichkeitSaeumig (vorInkrafttretenErrichtet vorhanden : Bool) (am : Datum) : Option Bool :=
  if !vorInkrafttretenErrichtet || vorhanden then none else some (Datum.lt ⟨1996, 1, 1⟩ am)

/-- Kundmachung von BGBl I 103/2001. -/
def kundmachung103 : Datum := ⟨2001, 8, 7⟩

/-- § 38d Abs 1: Wahl der Karenz bis zum zweiten Geburtstag nach neuem Recht.
    @key 10008464/p38d/abs1 -/
def wahl38d (geburt bekanntgabe : Datum) (elternteilInKarenzOderAufgeschoben : Bool) : Bool :=
  Datum.lt ⟨2000, 6, 30⟩ geburt && Datum.lt geburt kundmachung103 && elternteilInKarenzOderAufgeschoben &&
    Datum.le kundmachung103 bekanntgabe && Datum.le bekanntgabe (Datum.plusMonate kundmachung103 3)

/-- § 38d Abs 2: Beschäftigung neben der Karenz nach neuem Recht ab 1. Jänner 2002.
    @key 10008464/p38d/abs2 -/
def beschaeftigung38d (geburt am : Datum) : Bool :=
  Datum.lt ⟨2000, 6, 30⟩ geburt && Datum.lt geburt ⟨2002, 1, 1⟩ && Datum.le ⟨2002, 1, 1⟩ am

/-- Wie die alte Teilzeit zustande kam. -/
inductive Alt where
  | vereinbart
  | bescheid
  deriving DecidableEq, Repr

/-- § 38d Abs 3 und 4: Eine vor 2002 vereinbarte Teilzeit bleibt, soweit nichts anderes vereinbart wird; eine
    bescheidmäßig festgelegte, soweit nicht auf Antrag der Beamtin ein Bescheid sie ändert. `none`: erst ab 2002.
    @key 10008464/p38d/abs3, 10008464/p38d/abs4 -/
def alteTeilzeitBleibt (art : Alt) (festgelegt : Datum) (andersVereinbart abaenderungsBescheidAufAntrag : Bool) :
    Option Bool :=
  if Datum.le ⟨2002, 1, 1⟩ festgelegt then none
  else match art with
    | .vereinbart => some (!andersVereinbart)
    | .bescheid => some (!abaenderungsBescheidAufAntrag)

theorem mschg_uebergang38 :
    recht1992 ⟨1992, 12, 31⟩ = .bisherig ∧ recht1992 ⟨1993, 1, 1⟩ = .neu ∧
    recht1999 ⟨1999, 12, 31⟩ = .bisherig ∧ recht1999 ⟨2000, 1, 1⟩ = .neu ∧
    ruhemoeglichkeitSaeumig true false ⟨1996, 1, 1⟩ = some false ∧
    ruhemoeglichkeitSaeumig true false ⟨1996, 1, 2⟩ = some true ∧
    ruhemoeglichkeitSaeumig true true ⟨1996, 1, 2⟩ = none ∧
    ruhemoeglichkeitSaeumig false false ⟨1996, 1, 2⟩ = none ∧
    wahl38d ⟨2000, 7, 1⟩ ⟨2001, 11, 7⟩ true = true ∧ wahl38d ⟨2000, 7, 1⟩ ⟨2001, 11, 8⟩ true = false ∧
    wahl38d ⟨2000, 6, 30⟩ ⟨2001, 9, 1⟩ true = false ∧ wahl38d ⟨2001, 8, 7⟩ ⟨2001, 9, 1⟩ true = false ∧
    wahl38d ⟨2000, 7, 1⟩ ⟨2001, 9, 1⟩ false = false ∧ wahl38d ⟨2000, 7, 1⟩ ⟨2001, 8, 6⟩ true = false ∧
    wahl38d ⟨2000, 7, 1⟩ ⟨2001, 8, 7⟩ true = true ∧ beschaeftigung38d ⟨2000, 7, 1⟩ ⟨2002, 1, 1⟩ = true ∧
    beschaeftigung38d ⟨2001, 12, 31⟩ ⟨2002, 1, 1⟩ = true ∧ beschaeftigung38d ⟨2002, 1, 1⟩ ⟨2002, 2, 1⟩ = false ∧
    beschaeftigung38d ⟨2001, 1, 1⟩ ⟨2001, 12, 31⟩ = false ∧ beschaeftigung38d ⟨2000, 6, 30⟩ ⟨2002, 1, 1⟩ = false ∧
    alteTeilzeitBleibt .vereinbart ⟨2001, 12, 31⟩ false true = some true ∧
    alteTeilzeitBleibt .vereinbart ⟨2001, 12, 31⟩ true false = some false ∧
    alteTeilzeitBleibt .bescheid ⟨2001, 12, 31⟩ true false = some true ∧
    alteTeilzeitBleibt .bescheid ⟨2001, 12, 31⟩ false true = some false ∧
    alteTeilzeitBleibt .vereinbart ⟨2002, 1, 1⟩ false false = none := by decide +kernel

/-! ## Vollziehung (§ 39) -/

/-- Die Dienstverhältnisse, nach denen § 39 unterscheidet. -/
inductive Dienstverhaeltnis39 where
  | bund
  | landGemeindeImBetrieb
  /-- Lehrer und Erzieher der Einrichtungen nach Art 14a Abs 2 lit a bis d B-VG. -/
  | art14aAbs2
  | pflichtschulLehrer
  | luFSchulLehrer
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer vollzieht (ohne die Einvernehmensregeln). -/
inductive Vollzug where
  | bundeskanzler
  | ministerArbeit
  | ministerLandwirtschaft
  | laender
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und 2, als kurzer Katalog; Einvernehmen, Verordnungen (Abs 3), Rechte des Bundes nach Art 14 und 14a
    B-VG (Abs 4) und Gebührenbefreiung (Abs 5) sind nicht abgebildet.
    @key 10008464/p39/abs1/satz1, 10008464/p39/abs1/z1, 10008464/p39/abs1/z2, 10008464/p39/abs1/z3, 10008464/p39/abs1/z4, 10008464/p39/abs2 -/
def vollziehung : Dienstverhaeltnis39 → Vollzug
  | .bund => .bundeskanzler
  | .landGemeindeImBetrieb => .ministerArbeit
  | .art14aAbs2 => .ministerLandwirtschaft
  | .pflichtschulLehrer | .luFSchulLehrer => .laender
  | .sonstiges => .ministerArbeit

/-! @nicht-modelliert 10008464/p39/abs3: Zuständigkeit für Verordnungen (Behördenorganisation).
    @nicht-modelliert 10008464/p39/abs4/satz1: Wahrnehmung der Rechte des Bundes nach Art 14 Abs 8 B-VG.
    @nicht-modelliert 10008464/p39/abs4/satz2: Wahrnehmung der Rechte des Bundes nach Art 14a Abs 6 B-VG.
    @nicht-modelliert 10008464/p39/abs5: Vollziehung der Gebührenbefreiung des § 35 Abs 3. -/

theorem mschg_vollziehung :
    vollziehung .bund = .bundeskanzler ∧ vollziehung .landGemeindeImBetrieb = .ministerArbeit ∧
    vollziehung .art14aAbs2 = .ministerLandwirtschaft ∧ vollziehung .pflichtschulLehrer = .laender ∧
    vollziehung .luFSchulLehrer = .laender ∧ vollziehung .sonstiges = .ministerArbeit := by decide

end AustrianLawLean.MSchG.StrafenUebergang35
