import AustrianLawLean.KartG.Kartellverbot
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Welche Fassung gilt für alte Fälle? (§§ 86 bis 96 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 86 (`NOR40277140`), § 87 (`NOR40093916`), § 88 (`NOR40065873`), § 89 (`NOR40065874`), § 90 (`NOR40065875`), § 91 (`NOR40065876`).

Kartellverfahren dauern oft viele Jahre, und das Gesetz wurde mehrmals geändert. Welche Fassung zählt, hängt davon ab, worum es geht:

* **Geldbußen und verbotenes Verhalten:** Es zählt der Tag, an dem jemand etwas getan hat.
* **Zusammenschlüsse:** Es zählt der Tag der Anmeldung.
* **Kleine Kartelle (Bagatellkartelle):** Seit 2013 dürfen auch kleine Unternehmen keine Preise absprechen. Für ältere Kartelle gilt das, wenn sie am 25. April 2017 noch liefen.

Das übrige Übergangsrecht steht bei der jeweiligen Regel: § 86 Abs 4 und 6 zum Verfahren in `KartG.Gerichtsverfahren` und `KartG.Gerichtsgebuehren`, zur Veröffentlichung in `KartG.AntragUndVeroeffentlichung`, § 86 Abs 9 in `KartG.Schadenersatz`, `KartG.SchadenVergleichVerjaehrung` und `KartG.SchadenBeweismittel`, § 86 Abs 6 Satz 3 und 4 und Abs 7 in `KartG.Laienrichter`.

Für alte Kartelle wird § 2 in der Fassung bis 28. Februar 2013 (`NOR40065787`) gerechnet. Die übrigen Schlussbestimmungen sind § 92 (`NOR40192516`), § 93 (`NOR40065878`), § 94 (`NOR40065879`), § 95 (`NOR40277141`) und § 96 (`NOR40236061`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 86 bis 96 (Justiz, VwGH, VfGH). 16 Ok 2/15b, 16 Ok 7/15p, 16 Ok 4/07, 16 Ok 5/10, 16 Ok 5/08, 16 Ok 10/06, 16 Ok 9/06, 16 Ok 11/09, 16 Ok 4/24k und 16 Ok 11/25s sind zu diesen Stellen im Volltext gelesen.

* **OGH RS0121462** (16 Ok 10/06): Dass für alte Fälle §§ 142 bis 143c KartG 1988 weitergelten, »bezieht sich nur auf die materielle Rechtslage«. Das Verfahren richtet sich nach dem neuen Gesetz.
* **OGH 16 Ok 5/08:** Für Taten vor dem 1. Juli 2002 verhängt das Kartellgericht keine Geldbuße. Dafür blieben die Strafgerichte zuständig.
* **OGH 16 Ok 2/15b** (Punkt 5.12.8, Absprachen von Juli 2002 bis März 2012): Die Verjährung von drei Jahren nach § 143c KartG 1988 ist »nicht anzuwenden, weil ein Delikt vorliegt, das über den Wirksamkeitsbeginn des Kartellgesetzes 2005 hinaus fortgesetzt wurde«. Ebenso **16 Ok 7/15p** (Punkt 3.5) für November 2005 bis Dezember 2010. In beiden Fällen gab es eine einzige Geldbuße für die ganze Zeit.
* **OGH 16 Ok 4/07** (Punkt 9): Ein Verstoß, der im Februar 2004 endete, verjährte nach § 143c KartG 1988 in drei Jahren ab seinem Ende.
* **OGH 16 Ok 7/15p:** Ein Kartell, das vor dem 1. März 2013 endete, wurde nach der alten Regel für Bagatellkartelle und nach der alten Bemessung der Geldbuße beurteilt.
* **OGH 16 Ok 11/25s:** Auf einen Zusammenschluss, der nach dem 31. Dezember 2021 angemeldet wurde, ist § 12 in der neuen Fassung anzuwenden. **16 Ok 4/24k** wandte auf einen älteren Verstoß § 29 in der alten Fassung an.
* **OGH 16 Ok 11/09** (Punkt 1): Auf alte Verfahren, »die nach Inkrafttreten des KartG 2005 fortzusetzen sind«, sind »die neuen Gebührenregelungen anzuwenden«. Das erfasst dem Wortlaut nach auch Verfahren nach § 90 Z 2, die nach altem Recht weitergehen; der entschiedene Fall enthielt selbst einen solchen Antrag auf Geldbuße. **16 Ok 9/06** hat dagegen für ein Verfahren nach § 90 Z 2 lit b die Gebühr nach dem KartG 1988 bemessen.
* **OGH RS0120906** (16 Ok 2/06, nur als Rechtssatz gelesen): War die Sache am 1. Jänner 2006 schon entschieden und nur die Gebühr offen, bleibt es beim KartG 1988.

**Materialien** (Auslegungshilfe): ErläutRV 926 BlgNR XXII. GP zu §§ 86 bis 95; ErläutRV 1522 BlgNR XXV. GP zu § 86 Abs 4 bis 9.

## Befunde

* **Eine Preisabsprache unter kleinen Unternehmen konnte bis 2017 erlaubt sein** (`kartg_bagatell_altes_kartell`): Wurde sie vor März 2013 getroffen und vor 25. April 2017 beendet, gilt die alte Ausnahme.
* **Die alte Grenze war enger, aber ohne Tabus** (`kartg_bagatell_alt`): höchstens 5 % in ganz Österreich und 25 % auf einem örtlichen Markt, dafür auch bei Preisabsprachen.
* **In Kraft heißt noch nicht anwendbar** (`kartg_fassung_zusammenschluss`): Neue Regeln zu Zusammenschlüssen gelten seit 10. September 2021, aber erst für Anmeldungen ab 1. Jänner 2022.

## Auslegung

* **§ 87 Abs 2, Verstoß über den 1. Jänner 2006 hinweg:** Für die Verjährung gilt das KartG 2005 (16 Ok 2/15b, 16 Ok 7/15p). Zur Höhe wandte der OGH dort nur §§ 29 und 30 KartG 2005 an, ohne § 87 Abs 2 zu erörtern. In 16 Ok 5/10 stützte sich das Kartellgericht dagegen auf beide Gesetze. Das Ergebnis zur Höhe ist deshalb `offen`.
* **§ 86 Abs 4 Satz 1 und 2:** Die Erläuterungen verstehen unter dem Inkrafttreten hier den »Tag nach der Verlautbarung«. Die Novelle BGBl. I Nr. 56/2017 wurde am 24. April 2017 kundgemacht, gemeint ist also der 25. April 2017. Ein Kartell, das am 25. April 2017 noch bestand, fällt unter die neue Regel. Ob das auch für die Zeit davor gilt, ist `offen`: Der Text sagt es so, die Erläuterungen wollen aber kein Verhalten rückwirkend bestrafen.
* **Verstöße über einen Stichtag hinweg:** Der Text spricht von Verstößen, die ‚nach‘ dem Stichtag begangen werden. Hat ein Verstoß davor begonnen und danach geendet, ist das Ergebnis `offen`.
* **§ 86 Abs 13:** Das Gesetz spricht von Zusammenschlüssen, die nach dem Inkrafttreten angemeldet werden. Es trat am 24. April 2026 um Mitternacht in Kraft. Eine Anmeldung an diesem Tag ist mitgezählt.
* **§ 90 Z 2 und Gebühren:** Wegen der zwei Entscheidungen 16 Ok 9/06 und 16 Ok 11/09 ist das Ergebnis `offen`.

## Zeitlicher Bereich

* Das Gesetz gilt seit 1. Jänner 2006. Für Tage davor geben die Funktionen `none`, außer `bussrecht`, das gerade die alten Taten behandelt.
* § 90 betrifft nur Verfahren, die am 1. Jänner 2006 schon liefen.

## Nicht modelliert

* @nicht-modelliert p86/t1/satz1: Nur eine Anmerkung des RIS; das Gesetz trat am 1. Jänner 2006 in Kraft.
* @nicht-modelliert p86/abs2: Verordnungen gelten frühestens mit dem Gesetz.
* @nicht-modelliert p86/abs3/satz1, p86/abs3/satz2, p86/abs5/satz1, p86/abs5/satz2, p86/abs5/satz3, p86/abs8/satz1, p86/abs8/satz2, p86/abs10, p86/abs11/satz1, p86/abs11/satz2, p86/abs11/satz3, p86/abs11/satz4, p86/abs5/satz6: Tage des Inkrafttretens; sie stehen bei der jeweiligen Regel.
* @nicht-modelliert p86/abs13/z1: §§ 3, 10 Abs 2, 18, 24, 65 und 95 gelten in der neuen Fassung seit 24. April 2026. Eine Regel für alte Fälle gibt es dazu nicht.
* @nicht-modelliert p86/abs5/satz4, p86/abs5/satz5: Anpassung und Evaluierung des Betrags für die Bundeswettbewerbsbehörde.
* @nicht-modelliert p86/abs4/satz4, p86/abs6/satz1, p86/abs6/satz2, p86/abs9/satz1, p86/abs9/satz2, p86/abs9/satz3, p86/abs9/satz4, p86/abs9/satz5: In den oben genannten Modulen gerechnet.
* @nicht-modelliert p87/t1/satz1: Nur eine Anmerkung des RIS.
* @nicht-modelliert p88/abs2: Keine Aufbewahrung alter Verzeichnisse mehr.
* @nicht-modelliert p92/abs1/satz1, p92/abs1/satz2, p93/t1/satz1, p93/t1/satz2, p94/t1, p95/t1/satz1, p95/z1, p95/z2, p95/z3, p96/t1: Weitergeltung alter Ernennungen, sprachliche Gleichbehandlung, Verweise auf die geltende Fassung, zuständige Minister, umgesetzte Richtlinie; keine Bedingung.
* Das KartG 1988 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86 bis 96 KartG, § 2 Abs 2 Z 1 KartG in der Fassung bis 28. Februar 2013, OGH RS0121462, RS0120906, 16 Ok 2/15b, 16 Ok 4/07, 16 Ok 5/08, 16 Ok 5/10, 16 Ok 7/15p, 16 Ok 11/25s, 16 Ok 4/24k, 16 Ok 9/06, 16 Ok 11/09 (Übergangsrecht: alte Bagatellkartelle, Stichtage je Regel, Geldbußen für alte Taten, genehmigte Kartelle, alte Verfahren und ihre Gebühren) | `kartg_bagatell_alt`, `kartg_bagatell_altes_kartell`, `kartg_bagatell_unterschied`, `kartg_fassung_verstoss`, `kartg_fassung_zusammenschluss`, `kartg_verjaehrung_neue_regel`, `kartg_geldbusse_alte_taten`, `kartg_geldbusse_ueber_2006`, `kartg_kartellregister`, `kartg_genehmigtes_kartell`, `kartg_alte_verfahren`, `kartg_alte_verfahren_gebuehr`, `kartg_alte_verfahren_wer_zahlt`

namespace AustrianLawLean.KartG.Uebergangsrecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.KartG.Kartellverbot (Beziehung Kernbeschraenkung bagatellAnteile)

/-! ## Stichtage

Die Module zu §§ 58 bis 96 verwenden diese Tage gemeinsam. -/

/-- 1. Jänner 2006: Das KartG 2005 tritt in Kraft. -/
def inKraft : KalenderTag := kt 2006 1 1

/-- 1. März 2013: Novelle BGBl. I Nr. 13/2013. -/
def novelle2013 : KalenderTag := kt 2013 3 1

/-- 25. April 2017: der Tag nach der Kundmachung der Novelle BGBl. I Nr. 56/2017 (§ 86 Abs 4). -/
def novelle2017 : KalenderTag := kt 2017 4 25

/-- 1. Mai 2017: Dieser Tag gilt für die meisten anderen Änderungen der Novelle 2017 (§ 86 Abs 5). -/
def mai2017 : KalenderTag := kt 2017 5 1

/-- 10. September 2021: Novelle BGBl. I Nr. 176/2021 (§ 86 Abs 11). -/
def novelle2021 : KalenderTag := kt 2021 9 10

/-- 24. April 2026: Novelle BGBl. I Nr. 20/2026 (§ 86 Abs 13). -/
def novelle2026 : KalenderTag := kt 2026 4 24

/-- Eine Antwort gibt es erst ab dem 1. Jänner 2006, davor `none`. -/
def abInkrafttreten {α : Type} (tag : KalenderTag) (antwort : α) : Option α := if tag.val.lt inKraft.val then none else some antwort

/-! ## Bagatellkartelle (§ 86 Abs 4 Satz 1 und 2) -/

/-- § 2 Abs 2 Z 1 bis 28. Februar 2013: War es ein Bagatellkartell? Gemeinsame Marktanteile aller Beteiligten in Promille, in ganz Österreich und auf dem örtlichen Teilmarkt mit dem höchsten Anteil (`none`: kein eigener Teilmarkt). Preisabsprachen waren nicht ausgenommen. -/
def bagatellAlt (inlandPromille : Nat) (teilmarktPromille : Option Nat) : Bool := decide (inlandPromille ≤ 50) && teilmarktPromille.all (· ≤ 250)

/-- Bis 5 % in ganz Österreich und bis 25 % auf dem örtlichen Markt war ein Kartell ausgenommen, darüber nicht. -/
theorem kartg_bagatell_alt :
    bagatellAlt 50 (some 250) = true ∧ bagatellAlt 51 none = false ∧ bagatellAlt 50 (some 251) = false ∧ bagatellAlt 50 none = true := by
  decide

/-- Welche Regel für Bagatellkartelle gilt. -/
inductive Bagatellregel where
  /-- Fassung bis 28. Februar 2013. -/
  | alt
  /-- Fassung seit 1. März 2013, ohne Preisabsprachen, Mengenabsprachen und Aufteilung der Märkte (`KartG.Kartellverbot`). -/
  | neu
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 86 Abs 4 Satz 1 und 2: Welche Regel gilt für das Verhalten am Tag `verhalten`? `gebildet`: Tag, an dem das Kartell entstand. `beendet`: letzter Tag, `none`: Es läuft noch. Das Ergebnis `none` heißt: An diesem Tag bestand das Kartell nicht, oder er liegt vor 2006.
    * @key p86/abs4/satz1, p86/abs4/satz2 -/
def bagatellregel (gebildet : KalenderTag) (beendet : Option KalenderTag) (verhalten : KalenderTag) : Option Bagatellregel :=
  if verhalten.val.lt inKraft.val || verhalten.val.lt gebildet.val || beendet.any (·.val.lt verhalten.val) then none
  else if novelle2013.val.le gebildet.val then some .neu
  else if beendet.any (·.val.lt novelle2017.val) then some .alt
  else if novelle2017.val.le verhalten.val then some .neu
  else some .offen

/-- Ein Kartell aus dem Jahr 2010 wurde am 24. April 2017 beendet: Es gilt die alte Regel. Lief es am 25. April 2017 noch, gilt ab diesem Tag die neue; für die Zeit davor ist es nicht geklärt. Wurde es erst im März 2013 gebildet, gilt immer die neue. -/
theorem kartg_bagatell_altes_kartell :
    bagatellregel (kt 2010 5 3) (some (kt 2017 4 24)) (kt 2016 5 2) = some .alt ∧ bagatellregel (kt 2010 5 3) (some (kt 2017 4 25)) (kt 2017 4 25) = some .neu ∧ bagatellregel (kt 2010 5 3) (some (kt 2017 4 25)) (kt 2017 4 24) = some .offen ∧ bagatellregel (kt 2010 5 3) none (kt 2026 3 2) = some .neu ∧
    bagatellregel (kt 2013 3 1) (some (kt 2016 5 2)) (kt 2013 3 1) = some .neu ∧ bagatellregel (kt 2013 2 28) (some (kt 2016 5 2)) (kt 2016 5 2) = some .alt ∧ bagatellregel (kt 2010 5 3) (some (kt 2016 5 2)) (kt 2016 5 3) = none ∧ bagatellregel (kt 2010 5 3) none (kt 2010 5 2) = none ∧
    bagatellregel (kt 2004 5 3) (some (kt 2007 5 2)) (kt 2005 12 31) = none ∧ bagatellregel (kt 2004 5 3) (some (kt 2007 5 2)) (kt 2006 1 1) = some .alt := by
  decide

/-- Zwei Tischler mit zusammen 4 % sprechen Preise ab: Nach der alten Regel ist das ausgenommen, nach der neuen nicht. Zwei Konkurrenten mit zusammen 8 % ohne solche Absprache sind umgekehrt nur nach der neuen Regel ausgenommen. -/
theorem kartg_bagatell_unterschied :
    let preise : Kernbeschraenkung := ⟨true, false, false⟩
    bagatellAlt 40 none = true ∧ (bagatellAnteile .horizontal [20, 20] && !preise.irgendeine) = false ∧ bagatellAlt 80 none = false ∧ bagatellAnteile .horizontal [40, 40] = true := by
  decide

/-! ## Stichtage für einzelne Regeln (§ 86 Abs 4, 12 und 13) -/

/-- Regeln, die erst für Verhalten oder Anmeldungen ab einem bestimmten Tag gelten. -/
inductive Regel where
  /-- Gemeinsame Marktbeherrschung mehrerer Unternehmen (§ 4 Abs 1a, 2 und 2a) und der Preisvergleich mit anderen Märkten (§ 5 Abs 1 Z 1). -/
  | marktbeherrschung2013
  /-- Bemessung der Geldbuße (§ 30) in der Fassung von 2013. Für § 37a gilt derselbe Tag, gerechnet in `KartG.Schadenersatz`. -/
  | bemessung2013
  /-- Geldbuße gegen Muttergesellschaften, Nachfolger und Verbände (§§ 29, 31) in der Fassung von 2021. -/
  | geldbusse2021
  /-- Schwellen, Anmeldung und Untersagung (§ 9 Abs 1 Z 2, § 10 Abs 1 und 3, § 12 Abs 1 und 2) in der Fassung von 2021. -/
  | zusammenschluss2021
  /-- Medienzusammenschlüsse (§§ 8 bis 11, 13, 14) in der Fassung von 2026. -/
  | medien2026
  deriving DecidableEq, Repr

/-- § 86 Abs 4 Satz 3 und 5, Abs 12 Satz 1 und 2, Abs 13: Der erste Tag, für den die Regel gilt. Bei Zusammenschlüssen zählt der Tag der Anmeldung, sonst der Tag des Verhaltens.
    * @key p86/abs4/satz3, p86/abs4/satz5, p86/abs12/satz1, p86/abs12/satz2, p86/abs13/satz1, p86/abs13/z2, p86/abs13/s1/satz1, p86/abs13/s1/satz2 -/
def Regel.ab : Regel → KalenderTag
  | .marktbeherrschung2013 | .bemessung2013 => novelle2013
  | .geldbusse2021 => novelle2021
  | .zusammenschluss2021 => kt 2022 1 1
  | .medien2026 => novelle2026

/-- Gilt die Regel für ein Verhalten von `beginn` bis `ende`? Bei einer Anmeldung ist beides derselbe Tag. `offen`: Das Verhalten reicht über den Stichtag. -/
def Regel.gilt (r : Regel) (beginn ende : KalenderTag) : Wertung :=
  if r.ab.val.le beginn.val then .ja else if ende.val.lt r.ab.val then .nein else .offen

/-- Die strengeren Regeln für Muttergesellschaften gelten für Verstöße ab 10. September 2021. Endete der Verstoß am Tag davor, gelten sie nicht. Lief er über den Tag hinweg, ist das nicht geklärt. -/
theorem kartg_fassung_verstoss :
    Regel.geldbusse2021.gilt (kt 2021 9 10) (kt 2022 5 2) = .ja ∧ Regel.geldbusse2021.gilt (kt 2020 5 4) (kt 2021 9 9) = .nein ∧ Regel.geldbusse2021.gilt (kt 2020 5 4) (kt 2021 9 10) = .offen ∧
    [Regel.marktbeherrschung2013, .bemessung2013].map (fun r => (r.gilt (kt 2013 2 28) (kt 2013 2 28), r.gilt (kt 2013 3 1) (kt 2013 3 1))) = [(.nein, .ja), (.nein, .ja)] := by
  decide

/-- Für einen Zusammenschluss, der am 31. Dezember 2021 angemeldet wurde, gelten noch die alten Schwellen, ab 1. Jänner 2022 die neuen. Die neuen Regeln für Medien gelten für Anmeldungen ab 24. April 2026. -/
theorem kartg_fassung_zusammenschluss :
    Regel.zusammenschluss2021.gilt (kt 2021 12 31) (kt 2021 12 31) = .nein ∧ Regel.zusammenschluss2021.gilt (kt 2022 1 1) (kt 2022 1 1) = .ja ∧ Regel.medien2026.gilt (kt 2026 4 23) (kt 2026 4 23) = .nein ∧ Regel.medien2026.gilt (kt 2026 4 24) (kt 2026 4 24) = .ja := by
  decide

/-- § 86 Abs 12 Satz 3: Gilt § 33 in der Fassung vom 10. September 2021 für eine ältere Tat? `letzterTag`: letzter Tag der Verjährungsfrist nach altem Recht.
    * @key p86/abs12/satz3 -/
def neueVerjaehrungGilt (letzterTag : KalenderTag) : Bool := novelle2021.val.le letzterTag.val

/-- Was am 10. September 2021 schon verjährt war, bleibt verjährt. -/
theorem kartg_verjaehrung_neue_regel : neueVerjaehrungGilt (kt 2021 9 9) = false ∧ neueVerjaehrungGilt (kt 2021 9 10) = true := by
  decide

/-! ## Taten und Kartelle aus der Zeit vor 2006 (§§ 87 bis 89) -/

/-- Nach welchem Gesetz das Kartellgericht eine Geldbuße beurteilt. -/
inductive Gesetz where
  /-- §§ 142 bis 143c KartG 1988. -/
  | kartG1988
  /-- §§ 29 bis 33 KartG 2005. -/
  | kartG2005
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- Was für einen alten Verstoß gilt. -/
structure Bussrecht where
  /-- Für die Zeit vor dem 1. Juli 2002 sind die Strafgerichte zuständig, das Kartellgericht verhängt für sie keine Geldbuße. -/
  strafgerichteFuerFrueher : Bool
  /-- Verjährung der Geldbuße; `none`: Es gibt keine Geldbuße. -/
  verjaehrung : Option Gesetz
  /-- Höhe der Geldbuße; `none`: Es gibt keine Geldbuße. -/
  hoehe : Option Gesetz
  deriving DecidableEq, Repr

/-- § 87 Abs 2 und 3: Welches Recht gilt für einen Verstoß, der von `beginn` bis `ende` gedauert hat? Gemeint ist ein einziger Verstoß, der andauert oder fortgesetzt wird. Mehrere selbständige Verstöße sind einzeln zu prüfen. `none`: Das Ende liegt vor dem Beginn.
    * @key p87/abs2, p87/abs3 -/
def bussrecht (beginn ende : KalenderTag) : Option Bussrecht :=
  let novelle2002 := kt 2002 7 1
  let frueher := beginn.val.lt novelle2002.val
  if ende.val.lt beginn.val then none
  else if ende.val.lt novelle2002.val then some ⟨frueher, none, none⟩
  else if ende.val.lt inKraft.val then some ⟨frueher, some .kartG1988, some .kartG1988⟩
  else some ⟨frueher, some .kartG2005, some (if beginn.val.lt inKraft.val then .offen else .kartG2005)⟩

/-- Endete ein Kartell im Juni 2002, waren nur die Strafgerichte zuständig. Endete es zwischen Juli 2002 und Ende 2005, gelten Verjährung und Höhe der Geldbuße nach dem alten Gesetz, für die Zeit vor Juli 2002 gibt es keine Geldbuße. Begann es erst 2006, gilt nur das neue Gesetz. -/
theorem kartg_geldbusse_alte_taten :
    bussrecht (kt 2001 3 1) (kt 2002 6 30) = some ⟨true, none, none⟩ ∧ bussrecht (kt 2001 3 1) (kt 2002 7 1) = some ⟨true, some .kartG1988, some .kartG1988⟩ ∧ bussrecht (kt 2002 6 30) (kt 2004 2 27) = some ⟨true, some .kartG1988, some .kartG1988⟩ ∧ bussrecht (kt 2002 7 1) (kt 2005 12 31) = some ⟨false, some .kartG1988, some .kartG1988⟩ ∧
    bussrecht (kt 2006 1 1) (kt 2007 5 4) = some ⟨false, some .kartG2005, some .kartG2005⟩ ∧ bussrecht (kt 2007 5 4) (kt 2007 5 3) = none ∧ bussrecht (kt 2003 5 5) (kt 2003 5 5) = some ⟨false, some .kartG1988, some .kartG1988⟩ := by
  decide

/-- Dauerte ein Kartell über den 1. Jänner 2006 hinaus, verjährt es nach dem neuen Gesetz in fünf Jahren ab seinem Ende, nicht in drei. So war es in den Fällen 16 Ok 2/15b (Juli 2002 bis März 2012) und 16 Ok 7/15p (November 2005 bis Ende 2010). Nach welchem Gesetz sich die Höhe für die Zeit vor 2006 richtet, ist nicht geklärt. -/
theorem kartg_geldbusse_ueber_2006 :
    bussrecht (kt 2002 7 1) (kt 2012 3 31) = some ⟨false, some .kartG2005, some .offen⟩ ∧ bussrecht (kt 2005 11 1) (kt 2010 12 31) = some ⟨false, some .kartG2005, some .offen⟩ ∧ bussrecht (kt 2001 3 1) (kt 2007 5 4) = some ⟨true, some .kartG2005, some .offen⟩ ∧ bussrecht (kt 2005 12 31) (kt 2006 1 1) = some ⟨false, some .kartG2005, some .offen⟩ := by
  decide

/-- § 88 Abs 1: Muss das alte Kartellregister an diesem Tag noch aufbewahrt werden? Es wurde mit 31. Dezember 2005 abgeschlossen und war dann fünf Jahre aufzubewahren. `none`: Der Tag liegt vor 2006.
    * @key p88/abs1/satz1, p88/abs1/satz2 -/
def registerAufzubewahren (tag : KalenderTag) : Option Bool := abInkrafttreten tag (tag.val.le ((kt 2005 12 31).val.plusJahre 5))

/-- Bis Ende 2010 musste das Kartellregister aufgehoben werden. Heute kann man sich nicht mehr darauf verlassen, dass es noch da ist. -/
theorem kartg_kartellregister : registerAufzubewahren (kt 2010 12 31) = some true ∧ registerAufzubewahren (kt 2011 1 1) = some false ∧ registerAufzubewahren (kt 2005 12 31) = none := by
  decide

/-- § 89: Durfte ein Kartell, das nach dem KartG 1988 genehmigt war, an diesem Tag weitergeführt werden, auch wenn es nach dem neuen Gesetz verboten ist? `genehmigtBis`: Ende der Genehmigung. `none`: Der Tag liegt vor 2006.
    * @key p89/t1 -/
def genehmigtesKartell (genehmigtBis tag : KalenderTag) : Option Ausgang :=
  abInkrafttreten tag (if tag.val.le genehmigtBis.val && tag.val.le (kt 2006 12 31).val then .besteht else .nichtGeregelt)

/-- Eine Genehmigung bis 2008 half nur bis Ende 2006. Lief sie früher ab, war früher Schluss. Danach zählt, ob das Kartell nach dem neuen Gesetz verboten ist. -/
theorem kartg_genehmigtes_kartell :
    genehmigtesKartell (kt 2008 6 30) (kt 2006 12 31) = some .besteht ∧ genehmigtesKartell (kt 2008 6 30) (kt 2007 1 1) = some .nichtGeregelt ∧ genehmigtesKartell (kt 2006 6 30) (kt 2006 6 30) = some .besteht ∧ genehmigtesKartell (kt 2006 6 30) (kt 2006 7 1) = some .nichtGeregelt ∧ genehmigtesKartell (kt 2008 6 30) (kt 2005 12 31) = none := by
  decide

/-! ## Verfahren, die am 1. Jänner 2006 schon liefen (§§ 90, 91) -/

/-- Worum es im alten Verfahren ging (Paragraphen des KartG 1988). -/
inductive AltesVerfahren where
  /-- Feststellungsantrag oder Anzeige (§ 19). -/
  | anzeige19
  /-- Genehmigung eines Kartells (§§ 23, 26). -/
  | genehmigung
  /-- Verlängerung (§ 24). -/
  | verlaengerung
  /-- Widerruf der Genehmigung nach § 27 Abs 1 Z 1. -/
  | widerrufZ1
  /-- Anzeige einer Vertriebsbindung (§ 30b). -/
  | vertriebsbindung
  /-- Anzeige oder Widerruf einer unverbindlichen Verbandsempfehlung (§§ 32, 33). -/
  | verbandsempfehlung
  /-- Anzeige nach § 60 Z 5. -/
  | anzeige60
  /-- Richterliche Vertragshilfe (§ 30). -/
  | vertragshilfe
  /-- Feststellung, ob ein Zusammenschluss vorliegt (§ 42a Abs 5). -/
  | feststellung42a
  /-- Anmeldung und Prüfung eines Zusammenschlusses (§§ 42a, 42b). -/
  | zusammenschluss
  /-- Geldbuße (§ 142). -/
  | geldbusse
  /-- Feststellung nach § 8a. -/
  | feststellung8a
  /-- Untersagung eines Kartells oder einer Vertriebsbindung (§§ 25, 30c), Widerruf nach § 27 Abs 1 Z 2, Abstellung von Missbrauch oder Vergeltung (§§ 35, 36). -/
  | abstellung
  /-- Jedes andere Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- Was mit dem alten Verfahren geschieht. -/
inductive Fortsetzung where
  | nichtFortgesetzt
  | nachKartG1988
  /-- Nach dem KartG 2005, als Antrag auf Feststellung nach § 28 Abs 2. -/
  | alsFeststellung28
  /-- Nach dem KartG 2005, als Antrag auf Abstellung nach § 26. -/
  | alsAbstellung26
  | nachKartG2005
  deriving DecidableEq, Repr

/-- § 90: Wie geht ein Verfahren weiter, das am 1. Jänner 2006 anhängig war?
    * @key p90/t1, p90/z1, p90/z1/lita, p90/z1/litb, p90/z1/litc, p90/z1/litd, p90/z1/lite, p90/z1/litf, p90/z1/litg, p90/z1/lith, p90/z2, p90/z2/lita, p90/z2/litb, p90/z2/litc, p90/z2/litd, p90/z3, p90/z3/lita, p90/z3/litb -/
def AltesVerfahren.fortsetzung : AltesVerfahren → Fortsetzung
  | .anzeige19 | .genehmigung | .verlaengerung | .widerrufZ1 | .vertriebsbindung | .verbandsempfehlung | .anzeige60 => .nichtFortgesetzt
  | .vertragshilfe | .feststellung42a | .zusammenschluss | .geldbusse => .nachKartG1988
  | .feststellung8a => .alsFeststellung28
  | .abstellung => .alsAbstellung26
  | .anderes => .nachKartG2005

/-- Seit 2006 werden Kartelle nicht mehr genehmigt, solche Verfahren endeten deshalb. Über angemeldete Zusammenschlüsse und Geldbußen wurde nach altem Recht entschieden, über verbotene Kartelle nach neuem. -/
theorem kartg_alte_verfahren :
    [AltesVerfahren.anzeige19, .genehmigung, .verlaengerung, .widerrufZ1, .vertriebsbindung, .verbandsempfehlung, .anzeige60].map (·.fortsetzung) = List.replicate 7 .nichtFortgesetzt ∧ [AltesVerfahren.vertragshilfe, .feststellung42a, .zusammenschluss, .geldbusse].map (·.fortsetzung) = List.replicate 4 .nachKartG1988 ∧
    AltesVerfahren.feststellung8a.fortsetzung = .alsFeststellung28 ∧ AltesVerfahren.abstellung.fortsetzung = .alsAbstellung26 ∧ AltesVerfahren.anderes.fortsetzung = .nachKartG2005 := by
  decide

/-- § 91 Abs 1: Richten sich die Gerichtsgebühren noch nach dem KartG 1988? `schonEntschieden`: Am 1. Jänner 2006 war nur mehr die Gebühr offen.
    * @key p91/abs1 -/
def AltesVerfahren.alteGebuehr (v : AltesVerfahren) (schonEntschieden : Bool) : Wertung :=
  if schonEntschieden then .ja else match v.fortsetzung with
  | .nichtFortgesetzt => .ja
  | .nachKartG1988 => .offen
  | _ => .nein

/-- Endete das Verfahren mit dem neuen Gesetz, galten die alten Gebühren. Ging es nach neuem Recht weiter, galten die neuen. Wurde es nach altem Recht fortgesetzt, sind die Entscheidungen nicht einheitlich. -/
theorem kartg_alte_verfahren_gebuehr :
    AltesVerfahren.genehmigung.alteGebuehr false = .ja ∧ AltesVerfahren.abstellung.alteGebuehr false = .nein ∧ AltesVerfahren.abstellung.alteGebuehr true = .ja ∧ AltesVerfahren.zusammenschluss.alteGebuehr false = .offen := by
  decide

/-- § 91 Abs 2: Muss der Antragsteller in einem nicht fortgesetzten Verfahren die Gebühr nach § 80 Z 8 KartG 1988 zahlen? Hat eine Amtspartei den Antrag gestellt, zahlt niemand.
    * @key p91/abs2 -/
def antragstellerZahltAlteGebuehr (antragEinerAmtspartei : Bool) : Ausgang := if antragEinerAmtspartei then .ausgeschlossen else .besteht

/-- Nur wer keine Amtspartei ist, zahlt für seinen Antrag. -/
theorem kartg_alte_verfahren_wer_zahlt : antragstellerZahltAlteGebuehr true = .ausgeschlossen ∧ antragstellerZahltAlteGebuehr false = .besteht := by
  decide

end AustrianLawLean.KartG.Uebergangsrecht
