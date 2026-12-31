import AustrianLawLean.BgldBZG.Zucht
import AustrianLawLean.BgldBZG.Strafen

/-!
# Burgenland: Schutzgebiete der anerkannten Belegstellen (Verordnungen 20000048 und 20000068)

Fassung: RIS, Landesrecht Burgenland. Zwei Verordnungen über je eine anerkannte Reinzuchtbelegstelle:
* `20000048`, Verordnung über Schutzgebiete für anerkannte Belegstellen des Landesverbandes der Bgld. Bienenzuchtvereine
  (Grundstücke Nr. 1717/145, KG Illmitz, und Nr. 957, KG Deutsch Ehrensdorf); § 1 `LBG40000626`, § 2 `LBG40000627`.
* `20000068`, Verordnung über ein Schutzgebiet für eine anerkannte Belegstelle der Burgenländischen Bienenzuchtvereine
  (Grundstück Nr. 2056, KG Mitterpullendorf); § 1 `LBG40001062`, § 2 `LBG40001063`.

Fassung: § 1 (`LBG40000626`), Gesetzesnummer 20000048, Fassung in Kraft am 31. Dezember 2026.

Fassung: § 2 (`LBG40000627`), Gesetzesnummer 20000048, Fassung in Kraft am 31. Dezember 2026.

Fassung: § 1 (`LBG40001062`), Gesetzesnummer 20000068, Fassung in Kraft am 31. Dezember 2026.

Fassung: § 2 (`LBG40001063`), Gesetzesnummer 20000068, Fassung in Kraft am 31. Dezember 2026.

Zitate (wörtlich, Fassung in Kraft am 31. Dezember 2026; die Texte im RIS haben Schreibfehler, die hier nicht übernommen werden):
* **§ 1 (20000048):** „… werden als Schutzgebiete das jeweilige Gelände festgelegt, das innerhalb eines vom Standort der Belegstelle
  als Mittelpunkt gezogenen Kreises mit einem Radius von 5 km liegt.“
* **§ 1 (20000068):** „… wird als Schutzgebiet das Gelände festgelegt, das innerhalb eines vom Standort der Belegstelle als
  Mittelpunkt gezogenen Kreises mit einem Radius von 5 km liegt.“
* **§ 2 Z 1 (beide):** „Neue Wanderungen in das Schutzgebiet sind unzulässig.“ Davor: die im Zeitpunkt des Inkrafttretens im
  Schutzgebiet befindlichen Wandervölker „sind sofort mit Beendigung der Tracht abzuziehen“.
* **§ 2 Z 2 (beide):** „Standvölker sind innerhalb eines Jahres nach Inkrafttreten dieser Verordnung aus dem Schutzgebiet zu verbringen.“
  (Im Text der Verordnung 20000048 steht „aus den Schutzgebieten zur verbringen“; die Lesart ist dieselbe.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wortlaut im Zwischenspeicher:
`.ris-cache/LBG40000626.txt`, `.ris-cache/LBG40000627.txt`, `.ris-cache/LBG40001062.txt`, `.ris-cache/LBG40001063.txt`.

**Rechtsgrundlage und Strafe:** Schutzgebiet, Radius (4 bis 5 km), Wanderverbot und Jahresfrist stehen auch in § 17 Bgld.
Bienenzuchtgesetz (Gesetzesnummer `10000056`, `BgldBZG.Zucht`); dessen Abs 2 bis 4 zuwiderzuhandeln ist nach § 19 Abs 1 mit Geld bis
220 Euro, bei Uneinbringlichkeit Arrest bis zwei Wochen, zu bestrafen (`BgldBZG.Strafen`). Ob die beiden Verordnungen auf § 17 oder
auf eine Vorgängerregel gestützt wurden, sagt der gelesene Text (§§ 1, 2) nicht.

**Annahmen (Lesarten):**
(1) Die Verordnungen tragen kein Datum des Inkrafttretens im Text. Die Frist nach § 2 Z 2 braucht es deshalb als Eingabe
(`inkraft`); das RIS nennt bei beiden Verordnungen ein Datum der Fassung, das nicht ohne Prüfung als Inkrafttreten gilt.
(2) „Innerhalb eines Jahres“: wie beim NÖ Bienenzuchtgesetz (§ 10 Abs 5), mit dem Jahrestag als letztem Tag (Lesart;
Verschiebung nach § 33 Abs 2 AVG bleibt `offen`, `Grundlagen.Bienenfrist.bisW`).
(3) Der Radius ist die Luftlinie vom Standort der Belegstelle; die Grenze (genau 5 km) zählt zum Schutzgebiet (Lesart).
(4) Die Verpflichtung zur Umweiselung auf Kosten der Belegstelle (§ 2 Z 2 Satz 2 und 3) und die Kontrolle (Z 3) sind nicht modelliert.

## Geltungsbeginn

Der Text der beiden Verordnungen nennt kein Datum des Inkrafttretens. Das RIS führt als Datum der Fassung den 15. Juni 2000 (20000048)
bzw. den 29. November 2000 (20000068). Ob das auch das Inkrafttreten ist, ist ungeprüft; deshalb ist das Datum in
`standvoelkerFrist` eine Eingabe. Fristen vor dem Jahr 2000 antworten `none`.

## Rechtsprechung

Volltextsuche im RIS am 31. Dezember 2026 (LVwG, VwGH, VfGH, Justiz; Suchworte ‚Wanderbienenstand‘, ‚Bienenzuchtgesetz‘,
‚Belegstelle UND Bienen‘): dazu ‚Belegstelle UND Burgenland‘
beim LVwG. Unter den angezeigten Treffern keine Entscheidung zu den beiden Verordnungen.

## Befunde

* Der Text nennt kein Datum des Inkrafttretens; die Ein-Jahres-Frist braucht es deshalb als Eingabe (`standvoelkerFrist`).
* Das Schutzgebiet reicht genau 5 km weit; darüber hinaus gelten die Beschränkungen nicht mehr (`bgld_beispiel_radius`).

## Nicht modelliert

* § 2 Z 2 Satz 2 und 3: Umweiselung in Grenzlagen, Umweiselung auf Kosten der Belegstelle, Zustimmung der Belegstelle zu nachträglichen
  Umweiselungen (Verpflichtungen und Ermessen der Belegstelle).
* § 2 Z 3: ständige Kontrolle durch die Organe der Belegstelle (Befugnis ohne Rechtsfolge im Modell).
* Die Grundstücke und die Lage der Belegstellen: nur als Eingabe (Radius vom Standort), nicht als Karte.

@nicht-modelliert 20000048/p2/t1/satz1: Einleitungssatz der Beschränkungen, ohne eigene Rechtsfolge
@nicht-modelliert 20000048/p2/z2/satz2-4: Umweiselung in Grenzlagen (‚kann‘), kostenlos durch die Belegstelle, nachträglich nur mit ihrer Zustimmung
@nicht-modelliert 20000048/p2/z3: Kontrolle aller Völker durch die Organe der Belegstelle, Befugnis ohne Folge im Modell
@nicht-modelliert 20000068/p2@LBG40001063/t1/satz1: Einleitungssatz der Beschränkungen, ohne eigene Rechtsfolge
@nicht-modelliert 20000068/p2@LBG40001063/z2/satz2-4: Umweiselung in Grenzlagen (‚kann‘), kostenlos durch die Belegstelle, nachträglich nur mit ihrer Zustimmung
@nicht-modelliert 20000068/p2@LBG40001063/z3: Kontrolle aller Völker durch die Organe der Belegstelle, Befugnis ohne Folge im Modell

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verordnungen über die Schutzgebiete der Belegstellen 20000048 und 20000068, Burgenland | `bgld_beispiel_radius`, `bgld_beispiel_wanderung`, `bgld_beispiel_wandervolk`, `bgld_beispiel_standvoelker`

namespace AustrianLawLean.BgldBelegstellen.Schutzgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 beider Verordnungen: der Radius des Schutzgebiets in Metern. -/
def radiusMeter : Nat := 5000

/-- § 1: Liegt ein Gelände im Abstand `abstandM` Metern vom Standort der Belegstelle im Schutzgebiet? Gerechnet wie § 17 Abs 1
Bienenzuchtgesetz (`BgldBZG.Zucht.imSchutzgebiet`) mit dem Radius der Verordnungen; die Grenze zählt mit (Lesart Nr. 3).

@key 20000048/p1@LBG40000626
@key 20000068/p1@LBG40001062 -/
def imSchutzgebiet (abstandM : Nat) : Bool :=
  AustrianLawLean.BgldBZG.Zucht.imSchutzgebiet radiusMeter abstandM == some true

/-- § 2 Z 1 Satz 2: Ist die neue Wanderung nach diesem Verbot unzulässig? `zielImSchutz`: sie endet im Schutzgebiet (Tatsache).
    `false` heißt nur, dass dieses Verbot nicht greift.

@key 20000048/p2/z1/satz2
@key 20000068/p2@LBG40001063/z1/satz2 -/
def neueWanderungVerboten (zielImSchutz : Bool) : Bool :=
  zielImSchutz

/-- § 2 Z 1 Satz 1: Muss ein Wandervolk jetzt abziehen? Die Regel betrifft nur Völker, die bei Inkrafttreten im Schutzgebiet standen
    (sonst `none`: für später eingebrachte gilt das Verbot neuer Wanderungen). Sie ziehen mit Beendigung der Tracht sofort ab.

@key 20000048/p2/z1/satz1
@key 20000068/p2@LBG40001063/z1/satz1 -/
def wandervolkMussAbziehen (beiInkrafttretenDort trachtLaeuft : Bool) : Option Bool :=
  if beiInkrafttretenDort then some (!trachtLaeuft) else none

/-- § 2 Z 2: Standvölker sind innerhalb eines Jahres nach Inkrafttreten aus dem Schutzgebiet zu verbringen. Die Verbringung am Tag
    `verbringung` wahrt die Frist (`ja`), versäumt sie (`nein`), oder ist offen (Verschiebung, Kopf Nr. 2). `inkraft` ist eine
    Eingabe, weil der Text kein Datum nennt (Kopf Nr. 1). Dieselbe Rechnung wie die Frist des § 17 Abs 3 Bienenzuchtgesetz
    (`BgldBZG.Zucht.verbringungRechtzeitig`), mit dem Tag des Inkrafttretens als Tag der Festlegung.

@key 20000048/p2/z2/satz1
@key 20000068/p2@LBG40001063/z2/satz1 -/
def standvoelkerFrist (inkraft verbringung : Datum) : Option Wertung :=
  if inkraft.jahr < 2000 then none else AustrianLawLean.BgldBZG.Zucht.verbringungRechtzeitig inkraft verbringung

/-- § 19 Abs 1 Bienenzuchtgesetz: der Strafrahmen für Zuwiderhandeln gegen § 17 Abs 2 (Wanderverbot im Schutzgebiet). -/
def strafeWanderverbot (tattag : Datum) : Option AustrianLawLean.BgldBZG.Strafen.Rahmen :=
  AustrianLawLean.BgldBZG.Strafen.strafrahmen tattag ⟨17, 2⟩

/-- Die Verordnungen folgen § 17 Abs 2 Bienenzuchtgesetz: Ein neu eingebrachtes Wandervolk im Schutzgebiet ist unzulässig, ein
    bei der Erklärung dort stehendes zieht nach der Tracht ab. -/
theorem bgld_vo_folgt_gesetz :
    AustrianLawLean.BgldBZG.Zucht.anordnung ⟨2027, 4, 1⟩ (imSchutzgebiet 5000) ⟨true, false, false⟩ = some .wanderungUnzulaessig ∧
    neueWanderungVerboten (imSchutzgebiet 5000) = true ∧
    AustrianLawLean.BgldBZG.Zucht.anordnung ⟨2027, 4, 1⟩ (imSchutzgebiet 5000) ⟨true, true, false⟩ = some .nachTrachtAbziehen ∧
    strafeWanderverbot ⟨2027, 4, 1⟩ = some ⟨220, 2⟩ ∧ strafeWanderverbot ⟨2001, 4, 1⟩ = none := by
  decide +kernel

/-- Nicht-Leerheit: 4,99 km liegen im Schutzgebiet, 5 km noch, 5,01 km nicht (5 000 m und 5 001 m). -/
theorem bgld_beispiel_radius :
    imSchutzgebiet 4990 = true ∧ imSchutzgebiet 5000 = true ∧ imSchutzgebiet 5001 = false := by
  decide

/-- Nicht-Leerheit: Das Verbot trifft die Wanderung in das Schutzgebiet, nicht die daran vorbei. -/
theorem bgld_beispiel_wanderung :
    neueWanderungVerboten true = true ∧ neueWanderungVerboten false = false := by
  decide

/-- Nicht-Leerheit: Ein bei Inkrafttreten dort stehendes Volk bleibt während der Tracht und zieht danach ab. -/
theorem bgld_beispiel_wandervolk :
    wandervolkMussAbziehen true true = some false ∧ wandervolkMussAbziehen true false = some true ∧
    wandervolkMussAbziehen false false = none := by
  decide

/-- Nicht-Leerheit: Inkrafttreten am 15. März 2027 — verbracht am 15. März 2028 (Mittwoch, ein Werktag) ist die Frist gewahrt
    nach dem Modell, verbracht am 16. März 2028 versäumt. Ohne Inkrafttreten (Eingabe) gibt es kein Ergebnis. -/
theorem bgld_beispiel_standvoelker :
    standvoelkerFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ = some .ja ∧ standvoelkerFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ = some .nein ∧
    standvoelkerFrist ⟨1999, 3, 15⟩ ⟨2000, 3, 14⟩ = none := by
  decide +kernel

/- Die Frist ist ab dem Jahr 2000 beantwortet. -/
example : standvoelkerFrist ⟨2000, 3, 15⟩ ⟨2001, 3, 14⟩ = some .ja := by decide +kernel

end AustrianLawLean.BgldBelegstellen.Schutzgebiet
