import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Amtswegigkeit, Anzeigepflicht, Zuständigkeit, Absehen, Medieninformation (§§ 25, 26, 27, 28, 29, 29a, 30, 34, 34a VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 25 (`NOR40147709`), § 26
(`NOR40205630`), § 27 (`NOR40205631`), § 28 (`NOR12063111`), § 29 (`NOR12063112`), § 29a (`NOR40139121`), § 30 (`NOR40205632`), § 34 (`NOR40205636`), § 34a (`NOR40270757`).
§ 25 Abs 3 und § 34 in dieser Fassung seit 1. Juli 2013 (§ 69 Abs 19 Z 3), § 26 Abs 3 seit 1. Jänner 2019 (§ 69 Abs 20 Z 2), § 34a Abs 2 und 3
seit 1. September 2025 (§ 69 Abs 24). Gerechnet wird die geltende Fassung; frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 25 Abs 1 VStG:** „Verwaltungsübertretungen sind mit Ausnahme des Falles des § 56 von Amts wegen zu verfolgen.“
* **§ 25 Abs 2 VStG:** „Die der Entlastung des Beschuldigten dienlichen Umstände sind in gleicher Weise zu berücksichtigen wie die belastenden.“
* **§ 25 Abs 3 VStG:** „Die Gerichte und Verwaltungsbehörden sind nicht verpflichtet, der Behörde die Begehung einer Verwaltungsübertretung anzuzeigen, wenn die Bedeutung des strafrechtlich geschützten Rechtsgutes und die Intensität seiner Beeinträchtigung durch die Tat gering sind.“
* **§ 26 Abs 1 VStG:** „Enthalten die Verwaltungsvorschriften über die sachliche Zuständigkeit keine Bestimmungen, so sind in Verwaltungsstrafsachen die Bezirksverwaltungsbehörden zuständig.“
* **§ 26 Abs 2 VStG:** „In Verwaltungsstrafsachen in den Angelegenheiten des sachlichen Wirkungsbereiches der Landespolizeidirektionen ist jedoch im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion zuständig.“
* **§ 26 Abs 3 VStG:** „Ob und inwieweit die Organe des öffentlichen Sicherheitsdienstes durch Ausübung der in diesem Bundesgesetz geregelten Befugnisse am Strafverfahren mitzuwirken haben, bestimmen die Verwaltungsvorschriften.“
* **§ 27 Abs 1 VStG:** „Örtlich zuständig ist die Behörde, in deren Sprengel die Verwaltungsübertretung begangen worden ist, auch wenn der zum Tatbestand gehörende Erfolg in einem anderen Sprengel eingetreten ist.“
* **§ 27 Abs 2 VStG:** „Ist danach die Zuständigkeit mehrerer Behörden begründet oder ist es ungewiß, in welchem Sprengel die Übertretung begangen worden ist, so ist die Behörde zuständig, die zuerst eine Verfolgungshandlung (§ 32 Abs. 2) vorgenommen hat.“
* **§ 27 Abs 2a VStG:** „Ist die Verwaltungsübertretung nicht im Inland begangen worden, so richtet sich die Zuständigkeit 1. in Verwaltungsstrafsachen, die sich auf den Betrieb eines Unternehmens oder die Ausübung einer sonstigen dauernden Tätigkeit beziehen: zunächst nach dem Ort, an dem das Unternehmen betrieben oder die Tätigkeit ausgeübt wird, dann nach dem Hauptwohnsitz des Beschuldigten, dann nach seinem Aufenthalt; 2. in sonstigen Verwaltungsstrafsachen: zunächst nach dem Hauptwohnsitz des Beschuldigten, dann nach seinem Aufenthalt. Wenn keiner dieser Zuständigkeitsgründe in Betracht kommen kann, ist die Behörde zuständig, die zuerst von der Verwaltungsübertretung Kenntnis erlangt (§ 28).“
* **§ 28 VStG:** „Die Behörde, die zuerst von einer Verwaltungsübertretung Kenntnis erlangt, ist zur Verfolgung zuständig, solange nicht ein Umstand hervorgekommen ist, der nach § 27 Abs. 1 die Zuständigkeit einer anderen Behörde begründet.“
* **§ 29 Abs 1 VStG:** „Die Zuständigkeit einer Behörde für das Strafverfahren gegen einen Täter begründet auch ihre örtliche Zuständigkeit gegenüber allen Mitschuldigen.“
* **§ 29 Abs 2 Satz 1 VStG:** „Das Strafverfahren gegen alle diese Personen ist womöglich gleichzeitig durchzuführen.“
* **§ 29 Abs 2 Satz 2 VStG:** „Die Behörde kann jedoch aus Zweckmäßigkeitsgründen, insbesondere zur Beschleunigung des Verfahrens, von der gemeinsamen Durchführung absehen und das Verfahren gegen einzelne Mitbeschuldigte abgesondert zum Abschluß bringen.“
* **§ 29a Satz 1 VStG:** „Wenn hiedurch das Verfahren wesentlich vereinfacht oder beschleunigt wird, kann die zuständige Behörde das Strafverfahren oder den Strafvollzug an die sachlich zuständige Behörde übertragen, in deren Sprengel der Beschuldigte seinen Hauptwohnsitz oder Aufenthalt hat.“
* **§ 29a Satz 2 VStG:** „Das Strafverfahren darf nur an eine Behörde im selben Bundesland, der Strafvollzug nur an eine Bezirksverwaltungsbehörde oder Landespolizeidirektion, insoweit diese zugleich Sicherheitsbehörde erster Instanz ist, übertragen werden.“
* **§ 30 Abs 2 VStG:** „Ist aber eine Tat von den Behörden nur zu ahnden, wenn sie nicht den Tatbestand einer in die Zuständigkeit anderer Verwaltungsbehörden oder der Gerichte fallenden strafbaren Handlung bildet, und ist es zweifelhaft, ob diese Voraussetzung erfüllt ist, so hat die Behörde das Strafverfahren auszusetzen, bis über diese Frage von der sonst in Betracht kommenden Verwaltungsbehörde oder vom Gericht rechtskräftig entschieden ist.“
* **§ 30 Abs 3 VStG:** „Hat die Behörde vor dieser Entscheidung ein Straferkenntnis erlassen, so darf es vorläufig nicht vollstreckt werden. Ergibt sich später, daß das Verwaltungsstrafverfahren nicht hätte durchgeführt werden sollen, so hat die Behörde das Straferkenntnis außer Kraft zu setzen und das Verfahren einzustellen.“
* **§ 30 Abs 4 VStG:** „Die Gerichte und die sonst in Betracht kommenden Verwaltungsbehörden haben eine entgegen Abs. 3 vollstreckte Verwaltungsstrafe auf die von ihnen wegen derselben Tat verhängte Strafe anzurechnen.“
* **§ 34 Satz 1 VStG:** „Die Behörde kann von der Einleitung oder Fortführung des Strafverfahrens vorläufig absehen, solange“
* **§ 34 Z 1 VStG:** „die Strafverfolgung voraussichtlich nicht möglich ist oder“
* **§ 34 Z 2 VStG:** „die Strafverfolgung voraussichtlich einen Aufwand verursachen würde, der gemessen an der Bedeutung des strafrechtlich geschützten Rechtsgutes und der Intensität seiner Beeinträchtigung durch die Tat unverhältnismäßig wäre.“
* **§ 34 Schlussteil VStG:** „Bei einer wesentlichen Änderung der für diese Beurteilung maßgeblichen Umstände ist das Strafverfahren einzuleiten oder fortzuführen.“
* **§ 34a Abs 1 VStG:** „Den Behörden obliegt die Information der Medien (§ 1 des Mediengesetzes – MedienG, BGBl. Nr. 314/1981) über die von ihnen geführten Ermittlungsverfahren nach Maßgabe der nachstehenden Absätze unter Berücksichtigung des Interesses der Öffentlichkeit an sachlicher Information über Verfahren von öffentlicher Bedeutung.“
* **§ 34a Abs 2 Satz 1 VStG:** „Eine Information der Medien gemäß Abs. 1 ist nicht zulässig, soweit und solange eine Geheimhaltung aus den in § 6 Abs. 1 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“
* **§ 34a Abs 2 Satz 2 VStG:** „Insbesondere dürfen durch den Zeitpunkt und den Inhalt der Information die Persönlichkeitsrechte der betroffenen Personen, der Grundsatz der Unschuldsvermutung und der Anspruch auf ein faires Verfahren nicht verletzt sowie der Zweck des Ermittlungsverfahrens nicht gefährdet werden.“
* **§ 34a Abs 3 VStG:** „Die Geheimhaltungsgründe gemäß Abs. 2 zweiter Satz sind auch bei der Erledigung von Informationsbegehren gemäß § 7 IFG zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: OGH (§ 25 zwei Treffer; §§ 26, 28, 29, 29a, 34, 34a keine) und VwGH (§ 34 vier Treffer, alle alt). Gezielt beim VwGH zu § 26 (27 Treffer, nur Kopfzeilen gesehen) und § 34a (kein Treffer); §§ 28, 29: nicht abgefragt. VfGH und LVwG nicht abgefragt.

* **VwGH Ra 2025/01/0221** (`ECLI:AT:VWGH:2025:RA2025010221.L01`): »Ob die Voraussetzungen des § 29a VStG zutreffen, bestimmt sich nach den Verhältnissen im Zeitpunkt der Delegierung.« Einordnung: `uebertragungErlaubt` wird zum Zeitpunkt der Übertragung beurteilt.
* **VwGH Ra 2025/01/0221** (`ECLI:AT:VWGH:2025:RA2025010221.L02`): »läßt grundsätzlich eine wesentliche Vereinfachung und Beschleunigung des Verfahrens iSd § 29a VStG« erwarten. Einordnung: für Übertretungen im Straßenverkehr an die Wohnsitzbehörde; die Wertung `vereinfacht`.
* **VwGH Ro 2018/02/0023** (`ECLI:AT:VWGH:2019:RO2018020023.J02`): »Die Behörde hat daher grundsätzlich ein Verwaltungsstrafverfahren einzuleiten und eine Strafe zu verhängen.« Einordnung: Amtswegigkeit (`vonAmtsWegen`).
* **OGH RS0082082** (`ECLI:AT:OGH0002:1993:RS0082082`): »Das Verwaltungsstrafverfahren ist vom Untersuchungsgrundsatz beherrscht«. Einordnung: zu § 25 Abs 2.
* **OGH RS0129094** (`ECLI:AT:OGH0002:2013:RS0129094`): »so bestand für den Angeklagten eine Pflicht zur Setzung von verwaltungsbehördlichen Verfahrensschritten«. Einordnung: Amtswegigkeit nach § 25 Abs 1, mit § 30 Abs 2.

## Befunde

* **Befund:** Ohne Zuständigkeitsregel im Materiengesetz ist die Bezirksverwaltungsbehörde zuständig, in Polizeiangelegenheiten in Städten mit
  Landespolizeidirektion diese.
* **Befund:** Die Behörde darf vorläufig absehen, wenn die Verfolgung voraussichtlich nicht möglich ist oder unverhältnismäßigen Aufwand
  verursachte; ändert sich das wesentlich, muss sie einschreiten (`absehenErlaubt`, `mussEinschreiten`).

## Spannungen

## Annahmen

* Die Merkmale „gering“, „wesentlich“, „unverhältnismäßig“ und „erforderlich“ sind Wertungen des Aufrufers.

## Nicht modelliert

* § 45 (Einstellung), §§ 56, die Verwaltungsvorschriften über die sachliche Zuständigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26, 27, 28, 29, 29a, 30, 34, 34a VStG | `zustaendig_bvb_oder_lpd`, `anzeigebefreiung_braucht_beides`, `uebertragung_nur_im_bundesland`, `medieninfo_verboten`

namespace AustrianLawLean.VStG.Zustaendigkeit25

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-! ## Von Amts wegen und Anzeige (§ 25) -/

/-- § 25 Abs 1: Von Amts wegen zu verfolgen, ausgenommen der Fall des § 56 (Privatanklage).
    * @key 10005770/p25/abs1
    * @nicht-modelliert 10005770/p25/abs2: Verfahrensgrundsatz zur Berücksichtigung der Entlastung ohne eigenen Tatbestand -/
def vonAmtsWegen (fall56 : Bool) : Bool := !fall56

/-- § 25 Abs 3: Gerichte und Verwaltungsbehörden sind nach diesem Absatz nicht verpflichtet anzuzeigen, wenn die Bedeutung des geschützten
    Rechtsgutes und die Intensität seiner Beeinträchtigung gering sind (beides). `nein` heißt nur: nicht nach Abs 3.
    * @key 10005770/p25/abs3 -/
def anzeigepflichtEntfaelltNach25Abs3 (bedeutungGering intensitaetGering : Wertung) : Wertung := und bedeutungGering intensitaetGering

/-- **§ 25 Abs 3:** Die Befreiung nach Abs 3 braucht beides. -/
theorem anzeigebefreiung_braucht_beides :
    anzeigepflichtEntfaelltNach25Abs3 .ja .ja = .ja ∧ anzeigepflichtEntfaelltNach25Abs3 .ja .nein = .nein ∧
    anzeigepflichtEntfaelltNach25Abs3 .nein .ja = .nein ∧ vonAmtsWegen false = true ∧ vonAmtsWegen true = false := by decide

/-! ## Örtliche Zuständigkeit (§ 27) -/

/-- Wonach sich die örtliche Zuständigkeit richtet. -/
inductive Anknuepfung where
  | tatort
  | ersteVerfolgungshandlung
  | unternehmensort
  | hauptwohnsitz
  | aufenthalt
  | ersteKenntnis
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 2: Im Inland der Tatort (auch wenn der Erfolg in einem anderen Sprengel eingetreten ist); sind mehrere Behörden
    zuständig oder ist der Sprengel ungewiss, die erste Verfolgungshandlung.
    * @key 10005770/p27/abs1
    * @key 10005770/p27/abs2
    * @nicht-modelliert 10005770/p27/abs3/satz1: Zurechnung der Amtshandlungen der Sicherheitsorgane ohne eigenen Tatbestand
    * @nicht-modelliert 10005770/p27/abs3/satz2: Anmerkung zum aufgehobenen Abs 4 -/
def anknuepfungInland (mehrereBehoerdenZustaendig sprengelUngewiss : Bool) : Anknuepfung :=
  if mehrereBehoerdenZustaendig || sprengelUngewiss then .ersteVerfolgungshandlung else .tatort

/-- § 27 Abs 2a: Nicht im Inland begangen. `betriebsbezogen` (Z 1): zuerst der Ort des Unternehmens oder der Tätigkeit; dann
    Hauptwohnsitz, dann Aufenthalt, sonst erste Kenntnis (§ 28). Die Merkmale sagen, welcher Ort im Inland liegt.
    * @key 10005770/p27/abs2a/satz1
    * @key 10005770/p27/abs2a/z1
    * @key 10005770/p27/abs2a/z2
    * @key 10005770/p27/abs2a/s1 -/
def anknuepfungAusland (betriebsbezogen unternehmensortBekannt hauptwohnsitz aufenthalt : Bool) : Anknuepfung :=
  if betriebsbezogen && unternehmensortBekannt then .unternehmensort
  else if hauptwohnsitz then .hauptwohnsitz
  else if aufenthalt then .aufenthalt
  else .ersteKenntnis

theorem oertliche_zustaendigkeit_beispiele :
    anknuepfungInland false false = .tatort ∧ anknuepfungInland true false = .ersteVerfolgungshandlung ∧
    anknuepfungInland false true = .ersteVerfolgungshandlung ∧
    anknuepfungAusland true true true true = .unternehmensort ∧ anknuepfungAusland true false true true = .hauptwohnsitz ∧
    anknuepfungAusland false true true true = .hauptwohnsitz ∧ anknuepfungAusland false true false true = .aufenthalt ∧
    anknuepfungAusland true false false false = .ersteKenntnis := by
  decide

/-! ## Zusammentreffen mit anderen strafbaren Handlungen (§ 30) -/

/-- § 30 Abs 2 VStG: Ist die Tat nur subsidiär strafbar und die Voraussetzung zweifelhaft (Wertung des Aufrufers), ist das
    Verfahren auszusetzen, bis rechtskräftig darüber entschieden ist. `nein`: keine Aussetzung nach Abs 2.
    * @key 10005770/p30/abs2
    * @nicht-modelliert 10005770/p30/abs1: unabhängige Verfolgung; das Verhältnis zum Doppelverfolgungsverbot rechnet `EMRK.Doppelbestrafung.zweiteVerfolgungZulaessig` -/
def aussetzungsPflicht (nurSubsidiaer : Bool) (zweifelhaft : Wertung) (rechtskraeftigEntschieden : Bool) : Wertung :=
  if nurSubsidiaer && !rechtskraeftigEntschieden then zweifelhaft else .nein

/-- § 30 Abs 3 Satz 1 VStG: Ein vor der Entscheidung erlassenes Straferkenntnis darf vorläufig nicht vollstreckt werden. `none`:
    der Satz greift nicht.
    * @key 10005770/p30/abs3/satz1 -/
def vorlaeufigVollstreckbar (vorEntscheidungErlassen entschieden : Bool) : Option Bool :=
  if vorEntscheidungErlassen && !entschieden then some false else none

/-- § 30 Abs 3 Satz 2 VStG: Ergibt sich, dass das Verfahren nicht hätte durchgeführt werden sollen, ist das Straferkenntnis außer
    Kraft zu setzen und das Verfahren einzustellen.
    * @key 10005770/p30/abs3/satz2 -/
def ausserKraftZuSetzen (straferkenntnisErlassen : Bool) (haetteNichtGefuehrtWerdenSollen : Wertung) : Wertung :=
  if straferkenntnisErlassen then haetteNichtGefuehrtWerdenSollen else .nein

/-- § 30 Abs 4 VStG: Eine entgegen Abs 3 vollstreckte Verwaltungsstrafe (Euro) ist auf die Strafe anzurechnen, die Gericht oder
    Behörde wegen derselben Tat verhängen; der Rest ist noch zu vollstrecken.
    * @key 10005770/p30/abs4 -/
def restNachAnrechnung (verhaengt vollstrecktEntgegenAbs3 : Nat) : Nat := verhaengt - vollstrecktEntgegenAbs3

theorem aussetzung_beispiele :
    aussetzungsPflicht true .ja false = .ja ∧ aussetzungsPflicht true .ja true = .nein ∧ aussetzungsPflicht false .ja false = .nein ∧
    aussetzungsPflicht true .nein false = .nein ∧ vorlaeufigVollstreckbar true false = some false ∧
    vorlaeufigVollstreckbar true true = none ∧ vorlaeufigVollstreckbar false false = none ∧
    ausserKraftZuSetzen true .ja = .ja ∧ ausserKraftZuSetzen false .ja = .nein ∧
    restNachAnrechnung 500 200 = 300 ∧ restNachAnrechnung 200 500 = 0 := by
  decide

/-! ## Zuständigkeit (§§ 26, 28, 29, 29a) -/

/-- Die zuständige Stelle. -/
inductive Behoerde where
  | nachVorschrift
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2: `eigeneRegel`: Die Verwaltungsvorschriften bestimmen die Zuständigkeit. `lpdAngelegenheit`: Sachbereich der
    Landespolizeidirektionen; `lpdSicherheitsbehoerde`: in der Gemeinde ist die LPD zugleich Sicherheitsbehörde erster Instanz.
    * @key 10005770/p26/abs1
    * @key 10005770/p26/abs2
    * @nicht-modelliert 10005770/p26/abs3: Verweis auf die Verwaltungsvorschriften ohne eigene Regel -/
def sachlichZustaendig (eigeneRegel lpdAngelegenheit lpdSicherheitsbehoerde : Bool) : Behoerde :=
  if eigeneRegel then .nachVorschrift
  else if lpdAngelegenheit && lpdSicherheitsbehoerde then .landespolizeidirektion
  else .bezirksverwaltungsbehoerde

/-- **§ 26 Abs 1 und 2:** Die Bezirksverwaltungsbehörde ist der Auffang; die LPD braucht beide Merkmale. -/
theorem zustaendig_bvb_oder_lpd :
    sachlichZustaendig false false true = .bezirksverwaltungsbehoerde ∧ sachlichZustaendig false true false = .bezirksverwaltungsbehoerde ∧
    sachlichZustaendig false true true = .landespolizeidirektion ∧ sachlichZustaendig true true true = .nachVorschrift := by decide

/-- § 28: Die zuerst Kenntnis erlangende Behörde ist zuständig, solange kein Umstand nach § 27 Abs 1 die Zuständigkeit einer anderen
    begründet. War die Behörde nicht zuerst in Kenntnis, sagt § 28 nichts (`offen`): sie kann nach § 27 zuständig sein.
    * @key 10005770/p28/t1 -/
def ersteBehoerdeZustaendig (zuerstKenntnis : Bool) (andererOrtBekannt : Wertung) : Wertung :=
  if zuerstKenntnis then nicht andererOrtBekannt else .offen

/-- § 29 Abs 1: Örtlich zuständig für einen Mitschuldigen ist die Behörde auch dann, wenn sie es nur für das Verfahren gegen den Täter ist.
    * @key 10005770/p29/abs1 -/
def oertlichFuerMitschuldige (selbstZustaendig zustaendigGegenTaeter : Bool) : Bool := selbstZustaendig || zustaendigGegenTaeter

/-- § 29 Abs 2: „womöglich gleichzeitig“; die Behörde kann aus Zweckmäßigkeitsgründen trennen. Ergebnis: Besteht die Pflicht zur gemeinsamen
    Durchführung?
    * @key 10005770/p29/abs2 -/
def pflichtGemeinsam (moeglich zweckmaessigAbzusondern : Wertung) : Wertung := und moeglich (nicht zweckmaessigAbzusondern)

/-- **§§ 28, 29:** Die erste Behörde bleibt zuständig, bis der Ort nach § 27 bekannt ist; gemeinsam nur, wenn möglich und nicht zweckmäßig
    zu trennen. -/
theorem erste_behoerde_und_trennung :
    ersteBehoerdeZustaendig true .nein = .ja ∧ ersteBehoerdeZustaendig true .ja = .nein ∧ ersteBehoerdeZustaendig false .nein = .offen ∧
    oertlichFuerMitschuldige false true = true ∧ oertlichFuerMitschuldige true false = true ∧ oertlichFuerMitschuldige false false = false ∧
    pflichtGemeinsam .ja .nein = .ja ∧ pflichtGemeinsam .ja .ja = .nein ∧ pflichtGemeinsam .nein .nein = .nein ∧
    pflichtGemeinsam .offen .nein = .offen := by decide

/-- Was übertragen wird. -/
inductive Uebertragen where
  | strafverfahren
  | strafvollzug
  deriving DecidableEq, Repr

/-- Die Zielbehörde. -/
structure Ziel where
  /-- Sachlich zuständig und im Sprengel des Hauptwohnsitzes oder Aufenthalts des Beschuldigten. -/
  imSprengelWohnsitzOderAufenthalt : Wertung
  imSelbenBundesland : Bool
  /-- Bezirksverwaltungsbehörde oder LPD als Sicherheitsbehörde erster Instanz. -/
  bvbOderLpd : Bool
  deriving DecidableEq, Repr

/-- § 29a: Darf übertragen werden (die Behörde kann)? `vereinfacht`: das Verfahren wird wesentlich vereinfacht oder beschleunigt.
    * @key 10005770/p29a/t1 -/
def uebertragungErlaubt (was : Uebertragen) (vereinfacht : Wertung) (z : Ziel) : Wertung :=
  if (was = .strafverfahren && z.imSelbenBundesland) || (was = .strafvollzug && z.bvbOderLpd) then
    und vereinfacht z.imSprengelWohnsitzOderAufenthalt
  else .nein

/-- **§ 29a Satz 2:** Das Verfahren bleibt im Bundesland, der Vollzug geht nur an BVB oder LPD. -/
theorem uebertragung_nur_im_bundesland :
    uebertragungErlaubt .strafverfahren .ja ⟨.ja, true, false⟩ = .ja ∧ uebertragungErlaubt .strafverfahren .ja ⟨.ja, false, true⟩ = .nein ∧
    uebertragungErlaubt .strafvollzug .ja ⟨.ja, false, true⟩ = .ja ∧ uebertragungErlaubt .strafvollzug .ja ⟨.ja, true, false⟩ = .nein ∧
    uebertragungErlaubt .strafvollzug .nein ⟨.ja, true, true⟩ = .nein := by decide

/-! ## Vorläufiges Absehen (§ 34) -/

/-- § 34 Z 1 und 2: Die Behörde kann vorläufig absehen, solange die Verfolgung voraussichtlich nicht möglich ist oder ein unverhältnismäßiger
    Aufwand entstünde.
    * @key 10005770/p34/t1
    * @key 10005770/p34/z1
    * @key 10005770/p34/z2 -/
def absehenErlaubt (nichtMoeglich unverhaeltnismaessig : Wertung) : Wertung := oder nichtMoeglich unverhaeltnismaessig

/-- § 34 Schlussteil: Nach vorläufigem Absehen ist bei wesentlicher Änderung einzuleiten oder fortzuführen; `none`, wenn nicht abgesehen wurde.
    * @key 10005770/p34/s1 -/
def mussEinschreiten (vorlaeufigAbgesehen : Bool) (wesentlicheAenderung : Wertung) : Option Wertung :=
  if vorlaeufigAbgesehen then some wesentlicheAenderung else none

/-- **§ 34:** Einer der beiden Gründe genügt; nach wesentlicher Änderung Pflicht zum Einschreiten. -/
theorem absehen_und_pflicht :
    absehenErlaubt .nein .ja = .ja ∧ absehenErlaubt .nein .nein = .nein ∧ mussEinschreiten true .ja = some .ja ∧ mussEinschreiten true .nein = some .nein ∧ mussEinschreiten false .ja = none := by decide

/-! ## Information der Medien (§ 34a) -/

/-- Seit diesem Tag gilt § 34a Abs 2 in dieser Fassung (§ 69 Abs 24). -/
def medienAb : Tag := tagNr 2025 9 1

/-- § 34a Abs 2 Satz 1: Geheimhaltung geht vor, soweit und solange sie aus den Gründen des § 6 Abs 1 IFG erforderlich und verhältnismäßig ist.
    `none` vor September 2025.
    * @key 10005770/p34a/abs2/satz1
    * @nicht-modelliert 10005770/p34a/abs3: Verweis auf die Erledigung von Informationsbegehren nach § 7 IFG -/
def geheimhaltungGeht (tag : Tag) (erforderlich verhaeltnismaessig : Wertung) : Option Wertung :=
  if tag < medienAb then none else some (und erforderlich verhaeltnismaessig)

/-- § 34a Abs 1 und 2 Satz 2: Zulässig ist die Information nur ohne Geheimhaltungsgrund und ohne Verletzung von Persönlichkeitsrechten,
    Unschuldsvermutung, fairem Verfahren oder Ermittlungszweck. Ein `ja` setzt außerdem voraus, dass das öffentliche Interesse an sachlicher
    Information über ein Verfahren von öffentlicher Bedeutung berücksichtigt ist (`oeffentlichesInteresse`); sonst ist es offen. `none` vor
    September 2025.
    * @key 10005770/p34a/abs1
    * @key 10005770/p34a/abs2/satz2 -/
def medieninfoZulaessig (tag : Tag) (geheim verletztPersoenlichkeit verletztUnschuld verletztFairness gefaehrdetZweck
    oeffentlichesInteresse : Wertung) : Option Wertung :=
  if tag < medienAb then none
  else
    let frei := und (nicht geheim) (und (nicht verletztPersoenlichkeit) (und (nicht verletztUnschuld)
      (und (nicht verletztFairness) (nicht gefaehrdetZweck))))
    some (match frei with
      | .nein => .nein
      | f => if oeffentlichesInteresse = .ja then f else .offen)

/-- **§ 34a Abs 2:** Eine einzige Verletzung oder das Geheimhaltungsinteresse schließt die Information aus; ein `ja` braucht zudem das
    öffentliche Interesse. -/
theorem medieninfo_verboten :
    medieninfoZulaessig (tagNr 2026 1 1) ((geheimhaltungGeht (tagNr 2026 1 1) .ja .ja).getD .offen) .nein .nein .nein .nein .ja = some .nein ∧
    medieninfoZulaessig (tagNr 2026 1 1) ((geheimhaltungGeht (tagNr 2026 1 1) .ja .nein).getD .offen) .nein .nein .nein .nein .ja = some .ja ∧
    medieninfoZulaessig (tagNr 2026 1 1) .nein .ja .nein .nein .nein .ja = some .nein ∧
    medieninfoZulaessig (tagNr 2026 1 1) .nein .nein .ja .nein .nein .ja = some .nein ∧
    medieninfoZulaessig (tagNr 2026 1 1) .nein .nein .nein .ja .nein .ja = some .nein ∧
    medieninfoZulaessig (tagNr 2026 1 1) .nein .nein .nein .nein .ja .ja = some .nein ∧
    medieninfoZulaessig (tagNr 2026 1 1) .nein .nein .nein .nein .nein .offen = some .offen ∧
    medieninfoZulaessig (tagNr 2026 1 1) .nein .nein .nein .nein .nein .nein = some .offen ∧
    medieninfoZulaessig (tagNr 2025 9 1) .nein .nein .nein .nein .nein .ja = some .ja ∧
    medieninfoZulaessig (tagNr 2025 8 31) .nein .nein .nein .nein .nein .ja = none ∧
    geheimhaltungGeht (tagNr 2025 8 31) .ja .ja = none ∧ geheimhaltungGeht (tagNr 2025 9 1) .ja .ja = some .ja := by decide

end AustrianLawLean.VStG.Zustaendigkeit25
