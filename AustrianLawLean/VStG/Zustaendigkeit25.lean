import AustrianLawLean.Grundlagen.Wertung

/-!
# Amtswegigkeit, Anzeigepflicht, Zuständigkeit, Absehen, Medieninformation (§§ 25, 26, 28, 29, 29a, 34, 34a VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 25 (`NOR40147709`), § 26
(`NOR40205630`), § 28 (`NOR12063111`), § 29 (`NOR12063112`), § 29a (`NOR40139121`), § 34 (`NOR40205636`), § 34a (`NOR40270757`).
§ 25 Abs 3 und § 34 in dieser Fassung seit 1. Juli 2013 (§ 69 Abs 19 Z 3), § 26 Abs 3 seit 1. Jänner 2019 (§ 69 Abs 20 Z 2), § 34a Abs 2 und 3
seit 1. September 2025 (§ 69 Abs 24). Gerechnet wird die geltende Fassung; frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 25 Abs 1 VStG:** „Verwaltungsübertretungen sind mit Ausnahme des Falles des § 56 von Amts wegen zu verfolgen.“
* **§ 25 Abs 2 VStG:** „Die der Entlastung des Beschuldigten dienlichen Umstände sind in gleicher Weise zu berücksichtigen wie die belastenden.“
* **§ 25 Abs 3 VStG:** „Die Gerichte und Verwaltungsbehörden sind nicht verpflichtet, der Behörde die Begehung einer Verwaltungsübertretung anzuzeigen, wenn die Bedeutung des strafrechtlich geschützten Rechtsgutes und die Intensität seiner Beeinträchtigung durch die Tat gering sind.“
* **§ 26 Abs 1 VStG:** „Enthalten die Verwaltungsvorschriften über die sachliche Zuständigkeit keine Bestimmungen, so sind in Verwaltungsstrafsachen die Bezirksverwaltungsbehörden zuständig.“
* **§ 26 Abs 2 VStG:** „In Verwaltungsstrafsachen in den Angelegenheiten des sachlichen Wirkungsbereiches der Landespolizeidirektionen ist jedoch im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion zuständig.“
* **§ 26 Abs 3 VStG:** „Ob und inwieweit die Organe des öffentlichen Sicherheitsdienstes durch Ausübung der in diesem Bundesgesetz geregelten Befugnisse am Strafverfahren mitzuwirken haben, bestimmen die Verwaltungsvorschriften.“
* **§ 28 VStG:** „Die Behörde, die zuerst von einer Verwaltungsübertretung Kenntnis erlangt, ist zur Verfolgung zuständig, solange nicht ein Umstand hervorgekommen ist, der nach § 27 Abs. 1 die Zuständigkeit einer anderen Behörde begründet.“
* **§ 29 Abs 1 VStG:** „Die Zuständigkeit einer Behörde für das Strafverfahren gegen einen Täter begründet auch ihre örtliche Zuständigkeit gegenüber allen Mitschuldigen.“
* **§ 29 Abs 2 Satz 1 VStG:** „Das Strafverfahren gegen alle diese Personen ist womöglich gleichzeitig durchzuführen.“
* **§ 29 Abs 2 Satz 2 VStG:** „Die Behörde kann jedoch aus Zweckmäßigkeitsgründen, insbesondere zur Beschleunigung des Verfahrens, von der gemeinsamen Durchführung absehen und das Verfahren gegen einzelne Mitbeschuldigte abgesondert zum Abschluß bringen.“
* **§ 29a Satz 1 VStG:** „Wenn hiedurch das Verfahren wesentlich vereinfacht oder beschleunigt wird, kann die zuständige Behörde das Strafverfahren oder den Strafvollzug an die sachlich zuständige Behörde übertragen, in deren Sprengel der Beschuldigte seinen Hauptwohnsitz oder Aufenthalt hat.“
* **§ 29a Satz 2 VStG:** „Das Strafverfahren darf nur an eine Behörde im selben Bundesland, der Strafvollzug nur an eine Bezirksverwaltungsbehörde oder Landespolizeidirektion, insoweit diese zugleich Sicherheitsbehörde erster Instanz ist, übertragen werden.“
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

Abgefragt am 26. Dezember 2026: OGH (§ 25 zwei Treffer; §§ 26, 28, 29, 29a, 34, 34a keine) und VwGH (§ 34 vier Treffer, alle alt). §§ 26 bis 29a, 34a: VwGH nicht abgefragt. VfGH und LVwG nicht abgefragt.

* **OGH RS0082082** (`ECLI:AT:OGH0002:1993:RS0082082`): »Das Verwaltungsstrafverfahren ist vom Untersuchungsgrundsatz beherrscht«. Einordnung: zu § 25 Abs 2.
* **OGH RS0129094** (`ECLI:AT:OGH0002:2013:RS0129094`): »so bestand für den Angeklagten eine Pflicht zur Setzung von verwaltungsbehördlichen Verfahrensschritten«. Einordnung: Amtswegigkeit nach § 25 Abs 1, mit § 30 Abs 2.

## Befunde

* **Befund:** Ohne Zuständigkeitsregel im Materiengesetz ist die Bezirksverwaltungsbehörde zuständig, in Polizeiangelegenheiten in Städten mit
  Landespolizeidirektion diese.
* **Befund:** Eine Behörde darf bei geringem Ertrag oder unverhältnismäßigem Aufwand vorläufig nicht verfolgen; ändert sich das wesentlich, muss
  sie einschreiten.

## Spannungen

## Annahmen

* Die Merkmale „gering“, „wesentlich“, „unverhältnismäßig“ und „erforderlich“ sind Wertungen des Aufrufers.

## Nicht modelliert

* § 27 (örtliche Zuständigkeit, andere Module), § 45 (Einstellung), §§ 56, die Verwaltungsvorschriften über die sachliche Zuständigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26, 28, 29, 29a, 34, 34a VStG | `zustaendig_bvb_oder_lpd`, `anzeigepflicht_entfaellt_nur_bei_beidem`, `uebertragung_nur_im_bundesland`, `medieninfo_verboten`

namespace AustrianLawLean.VStG.Zustaendigkeit25

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-! ## Von Amts wegen und Anzeige (§ 25) -/

/-- § 25 Abs 1: Von Amts wegen zu verfolgen, ausgenommen der Fall des § 56 (Privatanklage).
    * @key 10005770/p25/abs1
    * @nicht-modelliert 10005770/p25/abs2: Verfahrensgrundsatz zur Berücksichtigung der Entlastung ohne eigenen Tatbestand -/
def vonAmtsWegen (fall56 : Bool) : Bool := !fall56

/-- § 25 Abs 3: Gerichte und Verwaltungsbehörden sind nicht verpflichtet anzuzeigen, wenn die Bedeutung des geschützten Rechtsgutes und die
    Intensität seiner Beeinträchtigung gering sind (beides).
    * @key 10005770/p25/abs3 -/
def anzeigepflichtEntfaellt (bedeutungGering intensitaetGering : Wertung) : Wertung := und bedeutungGering intensitaetGering

/-- **§ 25 Abs 3:** Nur beides zusammen lässt die Anzeigepflicht entfallen. -/
theorem anzeigepflicht_entfaellt_nur_bei_beidem :
    anzeigepflichtEntfaellt .ja .ja = .ja ∧ anzeigepflichtEntfaellt .ja .nein = .nein ∧ anzeigepflichtEntfaellt .nein .ja = .nein ∧
    vonAmtsWegen false = true ∧ vonAmtsWegen true = false := by decide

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

/-- § 28: Die zuerst Kenntnis erlangende Behörde ist zuständig, solange kein Umstand nach § 27 Abs 1 die Zuständigkeit einer anderen begründet.
    * @key 10005770/p28/t1 -/
def ersteBehoerdeZustaendig (zuerstKenntnis : Bool) (andererOrtBekannt : Wertung) : Wertung :=
  if zuerstKenntnis then nicht andererOrtBekannt else .nein

/-- § 29 Abs 1: Örtlich zuständig für einen Mitschuldigen ist die Behörde auch dann, wenn sie es nur für das Verfahren gegen den Täter ist.
    * @key 10005770/p29/abs1 -/
def oertlichFuerMitschuldige (selbstZustaendig zustaendigGegenTaeter : Bool) : Bool := selbstZustaendig || zustaendigGegenTaeter

/-- § 29 Abs 2: Womöglich gemeinsam; die Behörde kann aus Zweckmäßigkeitsgründen trennen. Ergebnis: Besteht die Pflicht zur gemeinsamen
    Durchführung?
    * @key 10005770/p29/abs2 -/
def pflichtGemeinsam (zweckmaessigAbzusondern : Wertung) : Wertung := nicht zweckmaessigAbzusondern

/-- **§§ 28, 29:** Die erste Behörde bleibt zuständig, bis der Ort nach § 27 bekannt ist; Trennung nur aus Zweckmäßigkeit. -/
theorem erste_behoerde_und_trennung :
    ersteBehoerdeZustaendig true .nein = .ja ∧ ersteBehoerdeZustaendig true .ja = .nein ∧ ersteBehoerdeZustaendig false .nein = .nein ∧
    oertlichFuerMitschuldige false true = true ∧ oertlichFuerMitschuldige true false = true ∧ oertlichFuerMitschuldige false false = false ∧
    pflichtGemeinsam .nein = .ja ∧ pflichtGemeinsam .ja = .nein := by decide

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

/-- § 34a Abs 2 Satz 1: Geheimhaltung geht vor, soweit und solange sie aus den Gründen des § 6 Abs 1 IFG erforderlich und verhältnismäßig ist.
    * @key 10005770/p34a/abs1
    * @key 10005770/p34a/abs2/satz1
    * @nicht-modelliert 10005770/p34a/abs3: Verweis auf die Erledigung von Informationsbegehren nach § 7 IFG -/
def geheimhaltungGeht (erforderlich verhaeltnismaessig : Wertung) : Wertung := und erforderlich verhaeltnismaessig

/-- § 34a Abs 2 Satz 2: Persönlichkeitsrechte, Unschuldsvermutung, faires Verfahren und Ermittlungszweck.
    * @key 10005770/p34a/abs2/satz2 -/
def medieninfoZulaessig (geheim verletztPersoenlichkeit verletztUnschuld verletztFairness gefaehrdetZweck : Wertung) : Wertung :=
  und (nicht geheim) (und (nicht verletztPersoenlichkeit) (und (nicht verletztUnschuld) (und (nicht verletztFairness) (nicht gefaehrdetZweck))))

/-- **§ 34a Abs 2:** Eine einzige Verletzung oder das Geheimhaltungsinteresse schließt die Information aus. -/
theorem medieninfo_verboten :
    medieninfoZulaessig (geheimhaltungGeht .ja .ja) .nein .nein .nein .nein = .nein ∧
    medieninfoZulaessig (geheimhaltungGeht .ja .nein) .nein .nein .nein .nein = .ja ∧
    medieninfoZulaessig .nein .nein .ja .nein .nein = .nein ∧ medieninfoZulaessig .nein .nein .nein .nein .ja = .nein := by decide

end AustrianLawLean.VStG.Zustaendigkeit25
