import AustrianLawLean.StPO.EntscheidungOgh
import AustrianLawLean.StPO.GerichtstagOgh
import AustrianLawLean.StPO.NichtoeffentlicheBeratungOgh
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.Rechtsmittelschranken
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Entscheidung über die Berufung (§§ 295, 296 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 295 (`NOR40093289`), § 296 (`NOR40267195`).

Das Modul rechnet, **woran das Oberlandesgericht bei der Berufung gebunden ist** (§ 295 Abs 1: die der Berufung unterzogenen Punkte, der Ausspruch über die Schuld und das anzuwendende Strafgesetz; die Berufung zugunsten Mitschuldiger von Amts wegen), **das Verschlechterungsverbot und die Geldstrafe an Stelle einer bedingten Freiheitsstrafe** (§ 295 Abs 2), **den Ausschluss von Rechtsmitteln** (§ 295 Abs 3) und **wie der Oberste Gerichtshof über eine mit der Nichtigkeitsbeschwerde verbundene Berufung entscheidet** (§ 296: Akten, Zuständigkeit, nichtöffentliche Sitzung, Gerichtstag, Ladung und Vorführung, Privatbeteiligter). Brücken: Das Verschlechterungsverbot rechnet über `EntscheidungOgh.verschlimmerungsverbot` und `EntscheidungOgh.strengereStrafeNachParagraph16` (also über § 16), die Vorführung über `GerichtstagOgh.vorfuehrungNach286Abs2` und `GerichtstagOgh.vorgehenNach153Abs4`, die Z 11 über `Nichtigkeitsgruende.Nichtigkeitsgrund`, die Zuständigkeit nach § 285i über `NichtoeffentlicheBeratungOgh.berufungZustaendigkeit285i` (ein Satz belegt für alle Eingaben, dass `oghEntscheidetUeberBerufung` und diese Funktion übereinstimmen).

Zitate:
* **§ 295 StPO:**
  * § 295 Abs 1 Satz 1: „Das Oberlandesgericht hat sich bei seiner Entscheidung auf die der Berufung unterzogenen Punkte zu beschränken und dabei den Ausspruch des Gerichtes über die Schuld des Angeklagten und über das anzuwendende Strafgesetz zugrunde zu legen.“
  * § 295 Abs 1 Satz 2: „Setzt es die Strafe zugunsten eines oder mehrerer Mitschuldiger aus Gründen herab, die auch anderen zustatten kommen, so hat es von Amts wegen so vorzugehen, als hätten auch diese Mitschuldigen die Berufung ergriffen.“
  * § 295 Abs 2 Satz 1: „Ist die Berufung lediglich zugunsten des Angeklagten ergriffen worden, so kann das Oberlandesgericht keine strengere Strafe über den Angeklagten verhängen, als das erste Urteil ausgesprochen hatte.“
  * § 295 Abs 2 Satz 2: „Auf Antrag des Angeklagten oder mit seiner Zustimmung kann jedoch an Stelle einer bedingt nachgesehenen Freiheitsstrafe eine Geldstrafe verhängt werden, die nicht bedingt nachgesehen wird.“
  * § 295 Abs 3: „Gegen seine Entscheidung ist kein Rechtsmittel zulässig.“
* **§ 296 StPO:**
  * § 296 Abs 1 Satz 1: „Ist außer über die Berufung auch über eine Nichtigkeitsbeschwerde zu entscheiden, die von der einen oder der anderen Seite ergriffen worden ist, so sind bei Vorlegung der Akten an den Obersten Gerichtshof auch die Aktenstücke beizulegen, die die Berufung betreffen.“
  * § 296 Abs 1 Satz 2: „In diesem Fall entscheidet der Oberste Gerichtshof, sofern er nicht nach § 285i vorgeht, auch über die Berufung.“
  * § 296 Abs 2: „Der Oberste Gerichtshof berät über die Berufung nur dann in nichtöffentlicher Sitzung, wenn der Berichterstatter oder der Generalprokurator die Zurückweisung der Berufung aus einem der im § 294 Abs. 4 angeführten Gründe beantragt und nicht über die Nichtigkeitsbeschwerde bei einem Gerichtstag zur öffentlichen Verhandlung über die Nichtigkeitsbeschwerde entschieden werden muß.“
  * § 296 Abs 3 Satz 1: „Wird über die Berufung nicht schon in der nichtöffentlichen Sitzung entschieden, so entscheidet der Oberste Gerichtshof über die Berufung beim Gerichtstag zur öffentlichen Verhandlung über die Nichtigkeitsbeschwerde.“
  * § 296 Abs 3 Satz 2: „In diesem Fall ist zum Gerichtstag der nicht verhaftete Angeklagte vorzuladen und die Vorführung des verhafteten Angeklagten zu veranlassen, es sei denn, dieser hätte durch seinen Verteidiger ausdrücklich darauf verzichtet oder es liegt ein Fall des § 286 Abs. 2 zweiter Satz vor.“
  * § 296 Abs 3 Satz 3: „Ist die Berufung gegen den Ausspruch über die privatrechtlichen Ansprüche gerichtet, so ist auch der Privatbeteiligte vorzuladen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 295: 74 Treffer, § 296: 80 Treffer; je 10 gelesen, **die übrigen Treffer nicht abgefragt**). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0130617** (`ECLI:AT:OGH0002:2016:RS0130617`): »Richtet sich die Berufung nur gegen den Ausspruch über die Freiheitsstrafe (§ 294 Abs 2 vierter Satz StPO), ist dem Berufungsgericht die amtswegige Wahrnehmung einer das Konfiskationserkenntnis betreffenden Nichtigkeit - zufolge Beschränkung seiner Entscheidung auf die der Berufung unterzogenen Punkte (§ 295 Abs 1 erster Satz StPO) – verwehrt.« Gerechnet in `nichtigkeitImBerufungsverfahren` (Beschränkung auf die der Berufung unterzogenen Punkte).
* **OGH RS0109969** (`ECLI:AT:OGH0002:1998:RS0109969`): »Dem Berufungsgericht ist es möglich, eine Nichtigkeit nach § 281 Abs 1 Z 11 StPO bei der Entscheidung über die gegen den Strafausspruch gerichtete Berufung, also ohne Aufhebung des Strafausspruches, zu berücksichtigen.« Gerechnet in `nichtigkeitImBerufungsverfahren` (Z 11 beim Strafausspruch berücksichtigen, ohne ihn aufzuheben), ebenso RS0119220 (Modul `EntscheidungOgh`).
* **OGH RS0116586** (`ECLI:AT:OGH0002:2002:RS0116586`): »Gegenstand der Bindung des Berufungsgerichtes an den "Ausspruch über die Schuld des Angeklagten und über das anzuwendende Strafgesetz" ist die regelmäßig im Ausspruch nach § 260 Abs 1 Z 1 StPO zum Ausdruck kommende Feststellung der sogenannten entscheidenden Tatsachen und das darauf angewendete Strafgesetz (§ 260 Abs 1 Z 2 StPO), nicht aber ein für die vorgenommene rechtliche Unterstellung unwesentliches Tatsachensubstrat, selbst wenn es das Erstgericht rechtsirrig als dafür ausschlaggebend erachtet hätte.« Gerechnet in `bindungAnAusspruch` (Gegenstand der Bindung sind die entscheidenden Tatsachen und das angewendete Strafgesetz, nicht ein unwesentliches Tatsachensubstrat).
* **OGH RS0100300** (`ECLI:AT:OGH0002:1963:RS0100300`): »Im Verfahren über die Berufung gegen Urteile der Gerichtshöfe erster Instanz besteht kein Neuerungsverbot (Neue Milderungsgründe).« Gerechnet in `neuerungsverbotBeiBerufung` (kein Neuerungsverbot bei der Berufung gegen Urteile der Gerichtshöfe erster Instanz), ebenso RS0120232 (soweit sie das Fehlen des Neuerungsverbots bei der Berufung festhält).
* **OGH RS0100700** (`ECLI:AT:OGH0002:1989:RS0100700`): »Das Verschlimmerungsverbot erstreckt sich seit dem StRÄG 1987 punktuell auf jedes einzelne Übelskriterium einer Sanktion, also auf Strafart, Strafmaß und bedingte Strafnachsicht, in jeweils gesonderter Bewertung, wobei aber dem Angeklagten die Möglichkeit eingeräumt ist, im Interesse einer von ihm angestrebten Milderung der Strafart (Freiheitsstrafe) prozessual ausnahmsweise auch eine teilweise Verschärfung der über ihn verhängten Sanktion (bedingte Freiheitsstrafe), jedoch nur in Bezug auf deren sofortige Vollstreckbarkeit (unbedingte Geldstrafe), zu beantragen oder in Kauf zu nehmen.« Gerechnet in `strafeImBerufungsverfahren` über `EntscheidungOgh.verschlimmerungsverbot` (Ausnahme: Milderung der Strafart auf Antrag).
* **OGH RS0133326** (`ECLI:AT:OGH0002:2020:RS0133326`): »Die StPO, insbesondere deren § 296 Abs 1, bietet keine Grundlage für eine Kompetenz des Obersten Gerichtshofs zur Entscheidung über eine Berufung des Angeklagten im Rahmen der Erledigung einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes.« Gerechnet in `oghEntscheidetUeberBerufung` (keine Kompetenz des Obersten Gerichtshofs bei der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes).
* **OGH RS0097250** (`ECLI:AT:OGH0002:1966:RS0097250`): »Wird eine Nichtigkeitsbeschwerde zurückgezogen und entfällt hiedurch jegliche Sachentscheidung des OGH über eine solche, ist er zur Entscheidung über eine zugleich erhobene Berufung nicht mehr zuständig (Hier: Rückziehung der Nichtigkeitsbeschwerde noch vor der Anberaumung des Gerichtstages). In sinngemäßer Anwendung des § 285 b Abs 6 StPO sind die Akten an den Gerichtshof zweiter Instanz zu leiten.« Rechtssatz zu § 285b Abs 6 aF (aufgehoben durch BGBl Nr 605/1987), ebenso RS0100008, RS0100095 und RS0100101. Gerechnet in `oghEntscheidetUeberBerufung` für die Rückziehung vor dem Gerichtstag (unstrittig: der Oberste Gerichtshof ist nicht zuständig, die Akten gehen an den Gerichtshof zweiter Instanz); für die Rückziehung im Gerichtstag nur als Lesart (RS0100008 und RS0100095 gegen RS0100101, siehe Spannungen).
* **OGH RS0100243** (`ECLI:AT:OGH0002:1989:RS0100243`): »Ist nur eine Nichtigkeitsbeschwerde angemeldet, aber auch eine Berufung ausgeführt worden, so weist der OGH die Berufung zurück.« Gerechnet in `berufungZurueckzuweisen`.
* **OGH RS0099894** (`ECLI:AT:OGH0002:1976:RS0099894`): »Eine gegen den Ausspruch über die Schuld ausgeführte Berufung wird (arg e contr § 283 Abs 1 StPO) gemäß §§ 294 Abs 4, 296 Abs 2 StPO bereits in nicht öffentlicher Sitzung zurückgewiesen.« Gerechnet in `nichtoeffentlicheBeratungUeberBerufung` (die Schuldberufung ist ein Grund nach § 294 Abs 4 und wird nichtöffentlich zurückgewiesen), ebenso RS0100080 (sofortige Zurückweisung der unzulässigen Schuldberufung).

Gelesen und nicht übernommen: RS0090610 (§ 31 StGB: Rücksicht auf das zwischenzeitig rechtskräftige frühere Urteil: Strafzumessung), RS0129614 und RS0118870 (Bindung des Erstgerichts und des Berufungsgerichts an den Ausspruch über das Strafgesetz bei verfehlter Subsumtion ohne Nachteil: Einzelfall zu § 290 Abs 1), RS0089977 (Haftbeschwerde: § 114), RS0100543 (Einspruch gegen die Anklageschrift nach früherem Recht), RS0100545 (Vorlage jeder angemeldeten Berufung an das Rechtsmittelgericht: Verfahren der Vorlage nach § 294 Abs 3), RS0100042 (Zuständigkeit bei der Zurückweisung nach § 294 Abs 4: im Modul `NichtoeffentlicheBeratungOgh` gerechnet), RS0099919 (angemeldete, nicht ausgeführte Strafberufung der Staatsanwaltschaft bei Zurückverweisung nach § 285e: Einzelfall zur Erklärung nach § 283 Abs 2), RS0100163 (Gerichtstag über die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ohne Vorführung: im Modul `GerichtstagOgh` gerechnet), RS0120232 (soweit sie die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes gegen eine willkürliche Lösung der Tatfrage und die analoge Anwendung des § 362 betrifft: Modul `Wahrung`).

## Spannungen

* **Rückziehung der Nichtigkeitsbeschwerde im Gerichtstag (RS0100101 gegen RS0100008 und RS0100095):** Alle vier Rechtssätze zur Rückziehung (auch RS0097250, vor dem Gerichtstag) nennen den 1987 aufgehobenen § 285b Abs 6 (Rechtssätze zu früherer Fassung); das geltende Gesetz sagt zur Rückziehung nichts. Für die Rückziehung vor dem Gerichtstag sind die Rechtssätze einig (RS0097250: Akten an das Oberlandesgericht): `ausgeschlossen`. Für die Rückziehung im Gerichtstag widersprechen sie einander: Nach RS0100101 (1959) hat der Oberste Gerichtshof auch bei Rückziehung der Nichtigkeitsbeschwerde im Gerichtstag in nichtöffentlicher Sitzung über die Berufung zu entscheiden; nach RS0100008 (1980) und RS0100095 (1978) fehlt es bei Rückziehung im Gerichtstag an seiner Zuständigkeit, die Akten gehen an das Oberlandesgericht. Das RIS führt beide Linien mit Fundstellen bis 1993; ‚der spätere folgt‘ trägt nicht. Das Modell macht daraus eine Lesart-Eingabe (`oghEntscheidetUeberBerufung`): bei Divergenz `offen`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Beschränken‘ (§ 295 Abs 1 Satz 1):** als notwendige Bedingung gelesen: Ein Punkt, der der Berufung nicht unterzogen ist, wird nicht entschieden (`ausgeschlossen`); die Unterziehung allein bestimmt nichts weiter.
* **‚Kann jedoch … verhängt werden‘ (§ 295 Abs 2 Satz 2):** als Befugnis gelesen (`besteht`), die an den Antrag oder die Zustimmung des Angeklagten anknüpft.
* **‚Nur dann … wenn‘ (§ 296 Abs 2):** als notwendige Bedingung (Antrag des Berichterstatters oder des Generalprokurators, Grund nach § 294 Abs 4, kein Gerichtstag nötig); wann sie hinreicht, sagt das Gesetz nicht (`nichtGeregelt`).

## Befunde

* **Die Bindung des Berufungsgerichts betrifft die entscheidenden Tatsachen und das Strafgesetz (`bindungAnAusspruch`)**, nicht ein für die rechtliche Unterstellung unwesentliches Tatsachensubstrat.
* **Geldstrafe an Stelle der bedingten Freiheitsstrafe (`strafeImBerufungsverfahren`):** Sie ist bei einer nur zugunsten des Angeklagten ergriffenen Berufung nur auf Antrag oder mit Zustimmung zulässig; sonst gilt das Verschlechterungsverbot für die bedingte Nachsicht.

**Annahmen:** Die Wertungen und Tatsachen (Grund nach § 294 Abs 4, Antrag, verbundene Berufung, Verhaftung, Verzicht) sind Eingaben; § 294 selbst ist in diesem Paket nicht modelliert.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 51 Mutanten, 49 gültig, 49 getötet, 0 überlebt, 2 ungültig. Definition ohne gültigen Mutanten: `bindungAnAusspruch`.

## Nicht modelliert

Keine Stelle ausgenommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 295, 296 StPO, OGH RS0130617, RS0109969, RS0116586, RS0100300, RS0100700, RS0133326, RS0097250, RS0100243, RS0099894 | `berufung_295_beispiele`, `strafe_295_beispiele`, `berufung_296_beispiele`, `gerichtstag_296_beispiele`, `oghEntscheidet_stimmt_mit_285i`

namespace AustrianLawLean.StPO.BerufungOberlandesgericht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.EntscheidungOgh (strengereStrafeNachParagraph16 verschlimmerungsverbot Uebelskriterium)
open AustrianLawLean.StPO.GerichtstagOgh (vorfuehrungNach286Abs2 vorgehenNach153Abs4)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund)
open AustrianLawLean.StPO.NichtoeffentlicheBeratungOgh (berufungZustaendigkeit285i)
open AustrianLawLean.StPO.Rechtsmittelschranken (Strafe)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 295 Abs 1: Bindung des Oberlandesgerichts -/

/-- § 295 Abs 1 Satz 1 (erster Teil): Das Oberlandesgericht hat sich bei seiner Entscheidung auf die der Berufung unterzogenen Punkte zu beschränken: Ein Punkt, der der Berufung nicht unterzogen ist, wird nicht entschieden (`ausgeschlossen`); ein unterzogener Punkt wird durch den Satz für sich nicht entschieden (`nichtGeregelt`).
    * @key p295/abs1/satz1 -/
def beschraenkungAufBerufungspunkte (punktDerBerufungUnterzogen : Bool) : Ausgang :=
  if punktDerBerufungUnterzogen then .nichtGeregelt else .ausgeschlossen

/-- Woran das Oberlandesgericht beim Ausspruch über die Schuld gebunden ist (§ 295 Abs 1 Satz 1, RS0116586). -/
inductive Bindungsgegenstand295 where
  /-- Die entscheidenden Tatsachen (Ausspruch nach § 260 Abs 1 Z 1) und das darauf angewendete Strafgesetz (Z 2). -/
  | entscheidendeTatsachenUndStrafgesetz
  /-- Ein für die vorgenommene rechtliche Unterstellung unwesentliches Tatsachensubstrat. -/
  | unwesentlichesTatsachensubstrat
  deriving DecidableEq, Repr

/-- § 295 Abs 1 Satz 1 (zweiter Teil) und RS0116586: Das Oberlandesgericht hat den Ausspruch des Gerichts über die Schuld des Angeklagten und über das anzuwendende Strafgesetz zugrunde zu legen. Gegenstand der Bindung sind die entscheidenden Tatsachen und das darauf angewendete Strafgesetz (`besteht`), nicht aber ein für die rechtliche Unterstellung unwesentliches Tatsachensubstrat (`ausgeschlossen`; es ist als Berufungsgrund nach seiner Bedeutung für die Strafbemessung geltend zu machen).
    * @key p295/abs1/satz1 -/
def bindungAnAusspruch (g : Bindungsgegenstand295) : Ausgang :=
  match g with
  | .entscheidendeTatsachenUndStrafgesetz => .besteht
  | .unwesentlichesTatsachensubstrat => .ausgeschlossen

/-- § 295 Abs 1 Satz 1 mit RS0130617 und RS0109969: Eine Nichtigkeit, die einen nicht der Berufung unterzogenen Punkt betrifft, wird nicht wahrgenommen (`ausgeschlossen`: zufolge Beschränkung auf die Berufungspunkte). Eine Nichtigkeit nach § 281 Abs 1 Z 11 beim bekämpften Strafausspruch kann bei der Entscheidung über die Berufung berücksichtigt werden, ohne den Strafausspruch aufzuheben (`besteht`). Für andere Gründe sagt der Satz nichts (`nichtGeregelt`).
    * @key p295/abs1/satz1 -/
def nichtigkeitImBerufungsverfahren (g : Nichtigkeitsgrund) (betrifftBerufungspunkt : Bool) : Ausgang :=
  if beschraenkungAufBerufungspunkte betrifftBerufungspunkt = .ausgeschlossen then .ausgeschlossen
  else if g = .z11 then .besteht
  else .nichtGeregelt

/-- RS0100300: Im Verfahren über die Berufung gegen Urteile der Gerichtshöfe erster Instanz besteht kein Neuerungsverbot (`ausgeschlossen`: Neue Milderungsgründe sind zulässig); für andere Urteile sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 295. -/
def neuerungsverbotBeiBerufung (urteilDesGerichtshofsErsterInstanz : Bool) : Ausgang :=
  if urteilDesGerichtshofsErsterInstanz then .ausgeschlossen else .nichtGeregelt

/-- § 295 Abs 1 Satz 2: Setzt das Oberlandesgericht die Strafe zugunsten eines oder mehrerer Mitschuldiger aus Gründen herab, die auch anderen zustatten kommen, hat es von Amts wegen so vorzugehen, als hätten auch diese Mitschuldigen die Berufung ergriffen (`besteht`). Hat der Mitschuldige selbst Berufung ergriffen, ist nichts nachzuholen (`nichtGeregelt`); ohne Herabsetzung sagt der Satz nichts (`nichtGeregelt`).
    * @key p295/abs1/satz2 -/
def berufungFuerMitschuldigeVonAmtsWegen (strafeHerabgesetzt : Bool) (gruendeKommenAuchAnderenZustatten : Wertung) (mitschuldigerHatBerufungErgriffen : Bool) : Ausgang :=
  if !strafeHerabgesetzt || mitschuldigerHatBerufungErgriffen then .nichtGeregelt
  else vonWertungHinreichend gruendeKommenAuchAnderenZustatten

/-- Beispiele zu § 295 Abs 1: Beschränkung auf die Berufungspunkte; Bindung an entscheidende Tatsachen und Strafgesetz; Z 11 im Berufungsverfahren; kein Neuerungsverbot; Mitschuldige. -/
theorem berufung_295_beispiele :
    beschraenkungAufBerufungspunkte true = .nichtGeregelt ∧ beschraenkungAufBerufungspunkte false = .ausgeschlossen ∧
    bindungAnAusspruch .entscheidendeTatsachenUndStrafgesetz = .besteht ∧ bindungAnAusspruch .unwesentlichesTatsachensubstrat = .ausgeschlossen ∧
    nichtigkeitImBerufungsverfahren .z11 true = .besteht ∧ nichtigkeitImBerufungsverfahren .z11 false = .ausgeschlossen ∧
    nichtigkeitImBerufungsverfahren .z10 false = .ausgeschlossen ∧ nichtigkeitImBerufungsverfahren .z10 true = .nichtGeregelt ∧
    neuerungsverbotBeiBerufung true = .ausgeschlossen ∧ neuerungsverbotBeiBerufung false = .nichtGeregelt ∧
    berufungFuerMitschuldigeVonAmtsWegen true .ja false = .besteht ∧ berufungFuerMitschuldigeVonAmtsWegen true .ja true = .nichtGeregelt ∧
    berufungFuerMitschuldigeVonAmtsWegen false .ja false = .nichtGeregelt ∧ berufungFuerMitschuldigeVonAmtsWegen true .nein false = .nichtGeregelt ∧
    berufungFuerMitschuldigeVonAmtsWegen true .offen false = .offen := by
  decide

/-! ## § 295 Abs 2 und 3: Verschlechterungsverbot, kein Rechtsmittel -/

/-- § 295 Abs 2 mit RS0100700: Ist die Berufung lediglich zugunsten des Angeklagten ergriffen worden, kann das Oberlandesgericht keine strengere Strafe verhängen, als das erste Urteil ausgesprochen hatte (Satz 1; Brücke zu `EntscheidungOgh.strengereStrafeNachParagraph16` und damit zu § 16: `ausgeschlossen`, wenn die neue Strafe schlechter stellt; unvergleichbare Strafen bleiben `offen`). Auf Antrag des Angeklagten oder mit seiner Zustimmung kann jedoch an Stelle einer bedingt nachgesehenen Freiheitsstrafe eine nicht bedingt nachgesehene Geldstrafe verhängt werden (Satz 2: `besteht` bei einer nur zugunsten ergriffenen Berufung). Ohne Antrag oder Zustimmung ist der Ersatz der bedingten Freiheitsstrafe durch eine unbedingte Geldstrafe eine Verschärfung der bedingten Nachsicht und `ausgeschlossen` (Brücke zu `EntscheidungOgh.verschlimmerungsverbot`). Bei einer auch zu Ungunsten ergriffenen Berufung sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p295/abs2/satz1, p295/abs2/satz2 -/
def strafeImBerufungsverfahren (nurZugunstenErgriffen : Bool) (neu alt : Strafe)
    (bedingteFreiheitsstrafeDurchUnbedingteGeldstrafeErsetzt antragOderZustimmungDesAngeklagten : Bool) : Ausgang :=
  if !bedingteFreiheitsstrafeDurchUnbedingteGeldstrafeErsetzt then strengereStrafeNachParagraph16 nurZugunstenErgriffen neu alt
  else if antragOderZustimmungDesAngeklagten then (if nurZugunstenErgriffen then .besteht else .nichtGeregelt)
  else verschlimmerungsverbot nurZugunstenErgriffen Uebelskriterium.bedingteNachsicht true false

/-- § 295 Abs 3: Gegen die Entscheidung des Oberlandesgerichts über die Berufung ist kein Rechtsmittel zulässig (`ausgeschlossen`); gegen andere Entscheidungen sagt die Bestimmung nichts (`nichtGeregelt`). Die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ist kein Rechtsmittel dieser Art (Modul `Wahrung`).
    * @key p295/abs3 -/
def rechtsmittelGegenEntscheidung (entscheidungDesOberlandesgerichtsUeberBerufung : Bool) : Ausgang :=
  if entscheidungDesOberlandesgerichtsUeberBerufung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 295 Abs 2 und 3: strengere Strafe ausgeschlossen; Geldstrafe an Stelle der bedingten Freiheitsstrafe nur auf Antrag oder mit Zustimmung; kein Rechtsmittel. -/
theorem strafe_295_beispiele :
    strafeImBerufungsverfahren true ⟨10, 100⟩ ⟨5, 100⟩ false false = .ausgeschlossen ∧
    strafeImBerufungsverfahren true ⟨4, 50⟩ ⟨5, 100⟩ false false = .nichtGeregelt ∧
    strafeImBerufungsverfahren false ⟨10, 100⟩ ⟨5, 100⟩ false false = .nichtGeregelt ∧
    strafeImBerufungsverfahren true ⟨0, 5000⟩ ⟨30, 0⟩ true true = .besteht ∧
    strafeImBerufungsverfahren true ⟨0, 5000⟩ ⟨30, 0⟩ true false = .ausgeschlossen ∧
    strafeImBerufungsverfahren false ⟨0, 5000⟩ ⟨30, 0⟩ true false = .nichtGeregelt ∧
    strafeImBerufungsverfahren false ⟨0, 5000⟩ ⟨30, 0⟩ true true = .nichtGeregelt ∧
    rechtsmittelGegenEntscheidung true = .ausgeschlossen ∧ rechtsmittelGegenEntscheidung false = .nichtGeregelt := by
  decide

/-! ## § 296: Berufung beim Obersten Gerichtshof -/

/-- § 296 Abs 1 Satz 1: Ist außer über die Berufung auch über eine Nichtigkeitsbeschwerde zu entscheiden, die von der einen oder der anderen Seite ergriffen wurde, sind bei Vorlegung der Akten an den Obersten Gerichtshof auch die Aktenstücke beizulegen, die die Berufung betreffen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p296/abs1/satz1 -/
def aktenstueckeDerBerufungBeilegen (nichtigkeitsbeschwerdeZuEntscheiden berufungZuEntscheiden : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeZuEntscheiden && berufungZuEntscheiden then .besteht else .nichtGeregelt

/-- Ob und wann die Nichtigkeitsbeschwerde zurückgezogen wurde. -/
inductive Rueckziehung where
  /-- Die Nichtigkeitsbeschwerde wurde nicht zurückgezogen. -/
  | keine
  /-- Sie wurde vor dem Gerichtstag zurückgezogen. -/
  | vorDemGerichtstag
  /-- Sie wurde im Gerichtstag zurückgezogen. -/
  | imGerichtstag
  deriving DecidableEq, Repr

/-- § 296 Abs 1 Satz 2 mit RS0133326 und den Rechtssätzen zur Rückziehung (RS0097250, RS0100008, RS0100095, RS0100101; Rechtssätze zu § 285b Abs 6 aF): Ist außer über die Berufung auch über eine Nichtigkeitsbeschwerde zu entscheiden, entscheidet der Oberste Gerichtshof, sofern er nicht nach § 285i vorgeht, auch über die Berufung (`besteht`). Geht er nach § 285i vor, entscheidet nach der Zuständigkeit des § 285i (Eingabe: Ergebnis von `NichtoeffentlicheBeratungOgh.berufungZustaendigkeit285i`) das Oberlandesgericht (dann `ausgeschlossen`), bei einer Berufung nach § 294 Abs 4 der Oberste Gerichtshof (`besteht`). Keine Zuständigkeit hat er bei der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes (RS0133326, `ausgeschlossen`). Wurde die Nichtigkeitsbeschwerde vor dem Gerichtstag zurückgezogen, entfällt die Sachentscheidung: `ausgeschlossen` (RS0097250: die Akten gehen an das Oberlandesgericht). Bei Rückziehung im Gerichtstag widersprechen sich die Rechtssätze (RS0100008 und RS0100095: die Sachentscheidung entfällt, `ausgeschlossen`; RS0100101: der Oberste Gerichtshof entscheidet nichtöffentlich über die Berufung, `besteht`); die Lesart ist Eingabe, bei Divergenz `offen`. Fehlt die Nichtigkeitsbeschwerde oder die Berufung, sagt der Satz nichts (`nichtGeregelt`).
    * @key p296/abs1/satz2 -/
def oghEntscheidetUeberBerufung (nichtigkeitsbeschwerdeZuEntscheiden berufungZuEntscheiden nichtigkeitsbeschwerdeZurWahrungDesGesetzes : Bool)
    (rueckziehung : Rueckziehung) (sachentscheidungEntfaelltBeiRueckziehungImGerichtstag : Wertung)
    (zustaendigkeitNach285i : Option Gerichtsstufe) : Ausgang :=
  if nichtigkeitsbeschwerdeZurWahrungDesGesetzes then .ausgeschlossen
  else if !berufungZuEntscheiden then .nichtGeregelt
  else
    match rueckziehung with
    | .vorDemGerichtstag => .ausgeschlossen
    | .imGerichtstag =>
      match sachentscheidungEntfaelltBeiRueckziehungImGerichtstag with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen
    | .keine =>
      if !nichtigkeitsbeschwerdeZuEntscheiden then .nichtGeregelt
      else if zustaendigkeitNach285i = some .oberlandesgericht then .ausgeschlossen
      else .besteht

/-- Die Zuständigkeit nach § 285i und die Entscheidung des § 296 Abs 1 Satz 2 stimmen für alle Eingaben überein: Ohne Rückziehung und bei Nichtigkeitsbeschwerde und Berufung (nicht zur Wahrung des Gesetzes) ist der Oberste Gerichtshof nach § 296 genau dann nicht zuständig, wenn nach § 285i das Oberlandesgericht über die Berufung entscheidet. -/
theorem oghEntscheidet_stimmt_mit_285i (l : Wertung) (a b c d : Bool) :
    (oghEntscheidetUeberBerufung true true false .keine l (berufungZustaendigkeit285i a b c d) = .ausgeschlossen) ↔
      berufungZustaendigkeit285i a b c d = some .oberlandesgericht := by
  cases l <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- RS0100243: Ist nur eine Nichtigkeitsbeschwerde angemeldet, aber auch eine Berufung ausgeführt worden, weist der Oberste Gerichtshof die Berufung zurück (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 296. -/
def berufungZurueckzuweisen (berufungAngemeldet nichtigkeitsbeschwerdeAngemeldet berufungAusgefuehrt : Bool) : Ausgang :=
  if !berufungAngemeldet && nichtigkeitsbeschwerdeAngemeldet && berufungAusgefuehrt then .besteht else .nichtGeregelt

/-- § 296 Abs 2 mit RS0099894, RS0100080: Der Oberste Gerichtshof berät über die Berufung nur dann in nichtöffentlicher Sitzung, wenn der Berichterstatter oder der Generalprokurator die Zurückweisung der Berufung aus einem der in § 294 Abs 4 angeführten Gründe beantragt und nicht über die Nichtigkeitsbeschwerde bei einem Gerichtstag zur öffentlichen Verhandlung entschieden werden muss (notwendige Bedingung: fehlt eine, ist die nichtöffentliche Beratung `ausgeschlossen`; sind alle erfüllt, sagt das Gesetz nichts weiter: `nichtGeregelt`). Die Berufung gegen den Ausspruch über die Schuld ist ein Grund nach § 294 Abs 4.
    * @key p296/abs2 -/
def nichtoeffentlicheBeratungUeberBerufung (antragDesBerichterstattersOderGeneralprokurators grundNach294Abs4 berufungGegenSchuldausspruch
    gerichtstagUeberNichtigkeitsbeschwerdeNoetig : Bool) : Ausgang :=
  if antragDesBerichterstattersOderGeneralprokurators && (grundNach294Abs4 || berufungGegenSchuldausspruch) && !gerichtstagUeberNichtigkeitsbeschwerdeNoetig
  then .nichtGeregelt else .ausgeschlossen

/-- § 296 Abs 3 Satz 1: Wird über die Berufung nicht schon in der nichtöffentlichen Sitzung entschieden, entscheidet der Oberste Gerichtshof über die Berufung beim Gerichtstag zur öffentlichen Verhandlung über die Nichtigkeitsbeschwerde (`besteht`); wurde schon entschieden, ist nichts mehr zu entscheiden (`nichtGeregelt`).
    * @key p296/abs3/satz1 -/
def berufungImGerichtstag (inNichtoeffentlicherSitzungEntschieden : Bool) : Ausgang :=
  if inNichtoeffentlicherSitzungEntschieden then .nichtGeregelt else .besteht

/-- § 296 Abs 3 Satz 2 (erster Teil): Zum Gerichtstag ist der nicht verhaftete Angeklagte vorzuladen (`besteht`); der verhaftete wird vorgeführt (`nichtGeregelt` für die Vorladung).
    * @key p296/abs3/satz2 -/
def vorladungDesNichtVerhafteten (angeklagterVerhaftet : Bool) : Ausgang :=
  if angeklagterVerhaftet then .nichtGeregelt else .besteht

/-- § 296 Abs 3 Satz 2 (zweiter Teil) und § 286 Abs 2 (Brücke zu `GerichtstagOgh.vorfuehrungNach286Abs2` und `GerichtstagOgh.vorgehenNach153Abs4`): Die Vorführung des verhafteten Angeklagten ist zu veranlassen (`besteht`), es sei denn, er hätte durch seinen Verteidiger ausdrücklich darauf verzichtet oder es liegt ein Fall des § 286 Abs 2 zweiter Satz (Vorgehen nach § 153 Abs 4) vor (dann `nichtGeregelt`). Ist der Angeklagte nicht verhaftet, sagt der Satz dazu nichts (`nichtGeregelt`).
    * @key p296/abs3/satz2 -/
def vorfuehrungDesVerhafteten (angeklagterVerhaftet verzichtDurchVerteidigerAusdruecklich fallDes286Abs2Satz2 : Bool) : Ausgang :=
  if vorgehenNach153Abs4 fallDes286Abs2Satz2 = .besteht then .nichtGeregelt
  else vorfuehrungNach286Abs2 angeklagterVerhaftet verzichtDurchVerteidigerAusdruecklich false

/-- § 296 Abs 3 Satz 3: Ist die Berufung gegen den Ausspruch über die privatrechtlichen Ansprüche gerichtet, ist auch der Privatbeteiligte vorzuladen (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p296/abs3/satz3 -/
def privatbeteiligterVorzuladen (berufungGegenPrivatrechtlicheAnsprueche : Bool) : Ausgang :=
  if berufungGegenPrivatrechtlicheAnsprueche then .besteht else .nichtGeregelt

/-- Beispiele zu § 296 Abs 1 und 2: Akten; Zuständigkeit des Obersten Gerichtshofs und ihre Ausschlüsse (nach § 285i, bei Rückziehung vor dem Gerichtstag und mit der Lesart bei Rückziehung im Gerichtstag); Zurückweisung; nichtöffentliche Beratung. -/
theorem berufung_296_beispiele :
    aktenstueckeDerBerufungBeilegen true true = .besteht ∧ aktenstueckeDerBerufungBeilegen true false = .nichtGeregelt ∧
    aktenstueckeDerBerufungBeilegen false true = .nichtGeregelt ∧
    oghEntscheidetUeberBerufung true true false .keine .nein none = .besteht ∧
    oghEntscheidetUeberBerufung true true false .keine .nein (some .oberlandesgericht) = .ausgeschlossen ∧
    oghEntscheidetUeberBerufung true true false .keine .nein (some .obersterGerichtshof) = .besteht ∧
    oghEntscheidetUeberBerufung true true true .keine .nein none = .ausgeschlossen ∧
    oghEntscheidetUeberBerufung false true false .vorDemGerichtstag .nein none = .ausgeschlossen ∧
    oghEntscheidetUeberBerufung false true false .imGerichtstag .ja none = .ausgeschlossen ∧
    oghEntscheidetUeberBerufung false true false .imGerichtstag .nein none = .besteht ∧
    oghEntscheidetUeberBerufung false true false .imGerichtstag .offen none = .offen ∧
    oghEntscheidetUeberBerufung false false false .imGerichtstag .ja none = .nichtGeregelt ∧
    oghEntscheidetUeberBerufung true false false .keine .nein none = .nichtGeregelt ∧
    oghEntscheidetUeberBerufung false true false .keine .nein none = .nichtGeregelt ∧
    oghEntscheidetUeberBerufung true true false .keine .nein (berufungZustaendigkeit285i true true false false) = .ausgeschlossen ∧
    oghEntscheidetUeberBerufung true true false .keine .nein (berufungZustaendigkeit285i true true false true) = .besteht ∧
    oghEntscheidetUeberBerufung true true false .keine .nein (berufungZustaendigkeit285i false false false false) = .besteht ∧
    berufungZurueckzuweisen false true true = .besteht ∧ berufungZurueckzuweisen true true true = .nichtGeregelt ∧
    berufungZurueckzuweisen false true false = .nichtGeregelt ∧
    nichtoeffentlicheBeratungUeberBerufung true true false false = .nichtGeregelt ∧
    nichtoeffentlicheBeratungUeberBerufung true false true false = .nichtGeregelt ∧
    nichtoeffentlicheBeratungUeberBerufung false true false false = .ausgeschlossen ∧
    nichtoeffentlicheBeratungUeberBerufung true false false false = .ausgeschlossen ∧
    nichtoeffentlicheBeratungUeberBerufung true true false true = .ausgeschlossen := by
  decide

/-- Beispiele zu § 296 Abs 3: Entscheidung beim Gerichtstag; Vorladung und Vorführung; Verzicht; Fall des § 286 Abs 2 zweiter Satz; Privatbeteiligter. -/
theorem gerichtstag_296_beispiele :
    berufungImGerichtstag false = .besteht ∧ berufungImGerichtstag true = .nichtGeregelt ∧
    vorladungDesNichtVerhafteten false = .besteht ∧ vorladungDesNichtVerhafteten true = .nichtGeregelt ∧
    vorfuehrungDesVerhafteten true false false = .besteht ∧ vorfuehrungDesVerhafteten true true false = .nichtGeregelt ∧
    vorfuehrungDesVerhafteten true false true = .nichtGeregelt ∧ vorfuehrungDesVerhafteten false false false = .nichtGeregelt ∧
    privatbeteiligterVorzuladen true = .besteht ∧ privatbeteiligterVorzuladen false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.BerufungOberlandesgericht
