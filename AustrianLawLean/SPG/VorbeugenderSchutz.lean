import AustrianLawLean.SPG.GefaehrlicherAngriff

/-!
# Schutz, bevor etwas geschieht (§§ 22, 26 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 22 (`NOR40217787`) in Kraft ab 1. Jänner 2020, § 26 (`NOR12063328`) in Kraft ab 1. Mai 1993.

* **Vorbeugen:** Die Polizei muss wahrscheinlichen Angriffen auf Leben, Gesundheit, Freiheit, Sittlichkeit, Vermögen oder Umwelt vorbeugen.
* **Warnen:** Rechnet sie mit einem Angriff auf jemanden, muss sie ihn nach Möglichkeit warnen, und wenn er sich nicht selbst schützen kann, muss sie ihn schützen.
* **Fallkonferenz:** Bei erwarteter schwerer Gewalt darf sie sich mit Behörden und Einrichtungen abstimmen, etwa mit Gewaltschutzstellen.
* **Streit:** Sie muss versuchen zu schlichten, damit es nicht zu Angriffen auf Leben, Gesundheit oder Vermögen kommt.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 22 und 26 SPG; zu § 26 gab es keinen Treffer.

* **VwGH Ra 2016/01/0008** (`ECLI:AT:VWGH:2016:RA2016010008.L02`), zu Personenschutz für einen später Ermordeten: Es kommt darauf an, ob die Behörden von der Lebensbedrohung einer bestimmten Person »wussten bzw. hätten wissen müssen«.
* **VfGH B567/11 ua** (Dokumentnummer `JFR_09878799_11B00567_01`), zu einem ermordeten Flüchtling: Dass der Bedrohte nicht selbst um Schutz ersucht hat, »entbindet die Behörden dabei nicht von ihren Verpflichtungen«. Verlangt wird, was vernünftigerweise erwartet werden kann.
* VfGH G105/2023 ua, G590/2023 ua und G3063/2023 ua nennen § 22, betreffen aber das Betretungsverbot. Siehe `SPG.Betretungsverbot` und `SPG.BetretungsverbotAblauf`.

## Befunde

* **Schutz abgelehnt** (`spg_warnen_und_schuetzen`): Verzichtet der Bedrohte ausdrücklich, darf die Polizei den Schutz lassen, außer das Hinnehmen der Gefahr verstößt gegen die guten Sitten. Sie darf ihn aber trotzdem schützen.
* **Vermögen genügt nicht** (`spg_fallkonferenz`): Für eine Fallkonferenz muss eine Tat gegen Leben, Gesundheit, Freiheit oder Sittlichkeit drohen, die mit mehr als einem Jahr Freiheitsstrafe bedroht ist.
* **Einfache Körperverletzung** (`spg_fallkonferenz`): Sie ist nach § 83 Abs 1 StGB nur mit bis zu einem Jahr bedroht und genügt für sich allein nicht.
* **Umwelt bei der Warnung** (`spg_warnen_und_schuetzen`): Vorbeugen muss die Polizei auch Angriffen auf die Umwelt und die Sittlichkeit. Die Pflicht, Betroffene zu warnen, nennt diese beiden nicht.

## Auslegung

* **Verzicht:** „so kann er unterbleiben“ in § 22 Abs 4 versteht das Modell als Erlaubnis, nicht als Verbot, trotzdem zu schützen.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Die Fallkonferenz steht in dieser Form seit 1. Jänner 2020 im Gesetz.

## Nicht modelliert

* @nicht-modelliert p22/abs1a: siehe `SPG.Behoerden`; Fundsachen.
* @nicht-modelliert p22/abs2/satz3: Bezeichnung „Sicherheitspolizeiliche Fallkonferenz“.
* @nicht-modelliert p22/abs3: siehe `SPG.Gefahrenabwehr`; Aufgaben nach dem Angriff.
* Beratung, Interventionsstellen und Beratungsstellen für Gewaltprävention (§ 25): siehe `SPG.Betretungsverbot`.
* Ob ein Mensch, eine Vertretung oder eine Anlage unter § 22 Abs 1 fällt, ist weitgehend Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 26 SPG, VwGH Ra 2016/01/0008 | `spg_besonderer_schutz`, `spg_vorbeugen`, `spg_fallkonferenz`, `spg_warnen_und_schuetzen`, `spg_streit_schlichten`

namespace AustrianLawLean.SPG.VorbeugenderSchutz

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wen oder was die Polizei besonders schützen muss. -/
inductive Schuetzling where
  /-- `hilflos`: tatsächlich hilflos. `deshalbSchutzlos`: deshalb nicht imstande, sich ausreichend vor gefährlichen Angriffen zu schützen. -/
  | mensch (hilflos deshalbSchutzlos : Wertung)
  /-- Verfassungsmäßige Einrichtungen, etwa das Parlament. -/
  | verfassungsorgan
  /-- Vertreter anderer Staaten und internationaler Organisationen samt Räumen und Personal. `voelkerrechtVerlangt`: Eine völkerrechtliche Pflicht sieht diesen Schutz vor. -/
  | auslaendischeVertretung (voelkerrechtVerlangt : Wertung)
  /-- Eine Sache. `ohneWillenGewahrsamsfrei`: Niemand hat sie mehr in der Hand, und der Berechtigte wollte das nicht. `ungeschuetzt`: Sie ist deshalb nicht ausreichend geschützt. -/
  | sache (ohneWillenGewahrsamsfrei ungeschuetzt : Wertung)
  /-- `kannAuskunftGeben`: über einen gefährlichen Angriff oder eine kriminelle Verbindung. `besondersGefaehrdet`: deshalb besonders gefährdet. -/
  | auskunftsperson (kannAuskunftGeben besondersGefaehrdet : Wertung)
  /-- Angehöriger eines solchen Menschen. `auskunftspersonGeschuetzt`: Die Auskunftsperson fällt selbst unter Z 5. -/
  | angehoeriger (auskunftspersonGeschuetzt gefaehrdet : Wertung)
  /-- Kritische Infrastruktur, etwa ein Krankenhaus oder Wasserwerk. `wesentlich`: von wesentlicher Bedeutung für Sicherheit, Gesundheit, Versorgung, öffentlichen Verkehr oder einen anderen Zweck nach Z 6. -/
  | infrastruktur (wesentlich : Wertung)
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Muss die Polizei besonders schützen? Bei Z 3 und Z 6 hängt die Antwort allein an der Eingabe.
    * @key p22/abs1/satz1
    * @key p22/abs1/z1
    * @key p22/abs1/z2
    * @key p22/abs1/z3
    * @key p22/abs1/z4
    * @key p22/abs1/z5
    * @key p22/abs1/z6 -/
def Schuetzling.besondererSchutz : Schuetzling → Wertung
  | .verfassungsorgan => ja
  | .mensch a b | .sache a b | .auskunftsperson a b | .angehoeriger a b => und a b
  | .auslaendischeVertretung w | .infrastruktur w => w

/-- Worauf ein Angriff zielt. -/
inductive Rechtsgut where
  | leben
  | gesundheit
  | freiheit
  | sittlichkeit
  | vermoegen
  | umwelt
  /-- Zum Beispiel die Ehre. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Satz 1: Muss die Polizei dem Angriff vorbeugen? `wahrscheinlich`: Der gefährliche Angriff ist wahrscheinlich.
    * @key p22/abs2/satz1 -/
def mussVorbeugen (gut : Rechtsgut) (wahrscheinlich : Wertung) : Wertung := und (ofBool (gut != .anderes)) wahrscheinlich

/-- § 22 Abs 2 Satz 2: Darf eine Fallkonferenz abgehalten werden? `anzunehmen`: Bestimmte Tatsachen, etwa ein früherer Angriff, lassen annehmen, dass ein bestimmter Mensch die Tat begehen wird.
    `hoechststrafe`: siehe `SPG.GefaehrlicherAngriff.betraechtlicheStrafe`. `erforderlich`: Die Maßnahme ist im Einzelfall erforderlich.
    * @key p22/abs2/satz2 -/
def fallkonferenz (gut : Rechtsgut) (hoechststrafe : Option Nat) (anzunehmen erforderlich : Wertung) : Wertung :=
  und (ofBool ([.leben, .gesundheit, .freiheit, .sittlichkeit].contains gut && GefaehrlicherAngriff.betraechtlicheStrafe hoechststrafe)) (und anzunehmen erforderlich)

structure Drohung where
  /-- Es gibt Grund zur Annahme, dass ein gefährlicher Angriff bevorsteht. -/
  angenommen : Wertung
  gut : Rechtsgut
  /-- Der Bedrohte schützt sich nicht selbst, weil er dazu nicht in der Lage ist. -/
  kannSichNichtSchuetzen : Wertung
  /-- Er verzichtet ausdrücklich auf Schutz. -/
  verzichtet : Bool
  /-- Die Gefahr hinzunehmen verstößt gegen die guten Sitten. -/
  sittenwidrig : Wertung
  deriving DecidableEq, Repr

/-- § 22 Abs 4 Satz 1: Muss die Polizei den Betroffenen nach Möglichkeit warnen?
    * @key p22/abs4/satz1 -/
def Drohung.mussWarnen (d : Drohung) : Wertung :=
  und (ofBool ([.leben, .gesundheit, .freiheit, .vermoegen].contains d.gut)) d.angenommen

/-- § 22 Abs 4 Satz 2 und 3: Muss sie ihn schützen?
    * @key p22/abs4/satz2
    * @key p22/abs4/satz3 -/
def Drohung.mussSchuetzen (d : Drohung) : Wertung :=
  und d.mussWarnen (und d.kannSichNichtSchuetzen (if d.verzichtet then d.sittenwidrig else ja))

/-- Was die Polizei bei einem Streit tun muss. -/
inductive Streitpflicht where
  | schlichten
  /-- Die Gefahr auf andere Weise mindern, etwa die Streitenden trennen. -/
  | gefahrMindern
  deriving DecidableEq, Repr

/-- § 26: Was muss die Polizei tun, wenn aus dem Streit ein gefährlicher Angriff werden kann? § 26 nennt nur Angriffe auf Leben, Gesundheit oder Vermögen; `gut`: worauf der Angriff zielen würde. `beilegbar`: Der Streit lässt sich beilegen.
    * @key p26/t1/satz1
    * @key p26/t1/satz2 -/
def mussImStreit (gut : Rechtsgut) (angriffDroht beilegbar : Wertung) (p : Streitpflicht) : Wertung :=
  und (ofBool ([.leben, .gesundheit, .vermoegen].contains gut)) (und angriffDroht (match p with
    | .schlichten => ja
    | .gefahrMindern => nicht beilegbar))

/-- Hilflose, Verfassungsorgane und gefährdete Zeugen samt Angehörigen, unbewachte verlorene Sachen und wichtige Infrastruktur muss die Polizei besonders schützen. -/
theorem spg_besonderer_schutz :
    (Schuetzling.mensch ja ja).besondererSchutz = ja ∧ (Schuetzling.mensch ja nein).besondererSchutz = nein ∧ (Schuetzling.mensch nein ja).besondererSchutz = nein ∧ Schuetzling.verfassungsorgan.besondererSchutz = ja ∧
    (Schuetzling.auslaendischeVertretung nein).besondererSchutz = nein ∧ (Schuetzling.sache ja ja).besondererSchutz = ja ∧ (Schuetzling.sache nein ja).besondererSchutz = nein ∧
    (Schuetzling.sache ja nein).besondererSchutz = nein ∧ (Schuetzling.auskunftsperson ja ja).besondererSchutz = ja ∧ (Schuetzling.auskunftsperson ja nein).besondererSchutz = nein ∧ (Schuetzling.angehoeriger ja ja).besondererSchutz = ja ∧ (Schuetzling.angehoeriger nein ja).besondererSchutz = nein ∧
    (Schuetzling.infrastruktur ja).besondererSchutz = ja := by
  decide

/-- Vorbeugen muss die Polizei nur wahrscheinlichen Angriffen auf eines der genannten Rechtsgüter. -/
theorem spg_vorbeugen : mussVorbeugen .umwelt ja = ja ∧ mussVorbeugen .vermoegen nein = nein ∧ mussVorbeugen .anderes ja = nein := by decide

/-- Befund: Eine Fallkonferenz gibt es bei erwarteter Tat gegen Leben, Gesundheit, Freiheit oder Sittlichkeit mit mehr als einem Jahr Strafdrohung, nicht beim Vermögen. -/
theorem spg_fallkonferenz :
    fallkonferenz .leben none ja ja = ja ∧ fallkonferenz .gesundheit (some 36) ja ja = ja ∧ fallkonferenz .gesundheit (some 12) ja ja = nein ∧
    fallkonferenz .freiheit (some 36) ja ja = ja ∧ fallkonferenz .sittlichkeit (some 24) ja ja = ja ∧ fallkonferenz .vermoegen (some 120) ja ja = nein ∧
    fallkonferenz .leben none nein ja = nein ∧ fallkonferenz .leben none ja nein = nein := by
  decide

/-- Befund: Die Polizei warnt, und sie schützt den, der es selbst nicht kann. Ein ausdrücklicher Verzicht befreit sie, außer er ist sittenwidrig. Bei Umwelt und Sittlichkeit gibt es keine Pflicht zur Warnung. -/
theorem spg_warnen_und_schuetzen :
    let d : Drohung := ⟨ja, .leben, ja, false, nein⟩
    d.mussWarnen = ja ∧ d.mussSchuetzen = ja ∧ { d with kannSichNichtSchuetzen := nein }.mussSchuetzen = nein ∧ { d with verzichtet := true }.mussSchuetzen = nein ∧
    { d with verzichtet := true }.mussWarnen = ja ∧ { d with verzichtet := true, sittenwidrig := ja }.mussSchuetzen = ja ∧ { d with angenommen := nein }.mussWarnen = nein ∧
    { d with gut := .gesundheit }.mussWarnen = ja ∧ { d with gut := .freiheit }.mussWarnen = ja ∧ { d with gut := .vermoegen }.mussWarnen = ja ∧
    { d with gut := .umwelt }.mussWarnen = nein ∧ { d with gut := .sittlichkeit }.mussSchuetzen = nein := by
  decide

/-- Zuerst schlichten; gelingt das nicht, die Gefahr anders mindern. Droht kein Angriff auf Leben, Gesundheit oder Vermögen, verlangt § 26 nichts. -/
theorem spg_streit_schlichten :
    mussImStreit .gesundheit ja ja .schlichten = ja ∧ mussImStreit .leben ja ja .gefahrMindern = nein ∧ mussImStreit .leben ja nein .gefahrMindern = ja ∧
    mussImStreit .vermoegen ja nein .schlichten = ja ∧ mussImStreit .leben nein nein .schlichten = nein ∧ mussImStreit .leben nein nein .gefahrMindern = nein ∧
    mussImStreit .freiheit ja nein .schlichten = nein ∧ mussImStreit .anderes ja nein .gefahrMindern = nein := by
  decide

end AustrianLawLean.SPG.VorbeugenderSchutz
