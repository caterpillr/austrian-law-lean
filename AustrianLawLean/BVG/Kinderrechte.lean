import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EMRK.Eingriff

/-!
# BVG über die Rechte von Kindern: Kindeswohl (Art 1) und die Schranke des Art 7 (Art 8: Vollziehung)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesverfassungsgesetz über die Rechte von Kindern, BGBl. I Nr. 4/2011 (Gesetzesnummer 20007136, im RIS 9 Bestimmungen: § 0 und Art 1 bis 8, alle gelesen, in Kraft seit 16. 2. 2011;
§ 0 `NOR40126413`, Art 1 `NOR40126405`, Art 2 `NOR40126406`, Art 3 `NOR40126407`, Art 4 `NOR40126408`, Art 5 `NOR40126409`, Art 6 `NOR40126410`, Art 7 `NOR40126411`, Art 8 `NOR40126412`). Die Art 2 bis 6 stehen in `BVG.KinderrechteAnspruch`.
Rechtsprechung am 11. Dezember 2026 im RIS gelesen: `ris.py judikatur "BVG über die Rechte von Kindern Art1" --gericht Vfgh --text` (8 Treffer), zu Art 2 (2 Treffer) und Art 4 (1 Treffer). Der Volltext von VfGH G18/2014 wurde ganz gelesen.

Zitate (wörtlich):
* **Art 1 BVG Kinderrechte:** „Jedes Kind hat Anspruch auf den Schutz und die Fürsorge, die für sein Wohlergehen notwendig sind, auf bestmögliche Entwicklung und Entfaltung sowie auf die Wahrung seiner Interessen auch unter dem Gesichtspunkt der Generationengerechtigkeit.
  Bei allen Kinder betreffenden Maßnahmen öffentlicher und privater Einrichtungen muss das Wohl des Kindes eine vorrangige Erwägung sein.“
* **Art 7 BVG Kinderrechte:** „Eine Beschränkung der in den Artikeln 1, 2, 4 und 6 dieses Bundesverfassungsgesetzes gewährleisteten Rechte und Ansprüche ist nur zulässig, insoweit sie gesetzlich vorgesehen ist und eine Maßnahme darstellt, die in einer demokratischen Gesellschaft für die nationale
  Sicherheit, die öffentliche Ruhe und Ordnung, das wirtschaftliche Wohl des Landes, die Verteidigung der Ordnung und zur Verhinderung von strafbaren Handlungen, zum Schutz der Gesundheit oder zum Schutz der Rechte und Freiheiten anderer notwendig ist.“
* **Art 8 BVG Kinderrechte:** „Mit der Vollziehung dieses Bundesverfassungsgesetzes ist die Bundesregierung betraut.“ (Zuständigkeitsnorm, nicht modelliert.)

## Rechtsprechung (Rechtssatz im Wortlaut)

* **VfGH G18/2014** (11. 12. 2014, VfSlg 19941, ECLI:AT:VFGH:2014:G18.2014, Rechtssatz JFR_20141211_14G00018_01; Aufhebung der Wortfolge „mindestens sechzehn Jahre“ in § 193 Abs 2 ABGB idF BGBl. I Nr. 15/2013, Aufhebung mit Ablauf des 31. 12. 2015): „Art1 des BVG über die Rechte von Kindern (BGBl I 4/2011) normiert nicht nur einen
  Bereich grundrechtlichen Schutzes, in den unter den Voraussetzungen des Art7 BVG über die Rechte von Kindern eingegriffen werden darf, sondern auch einen Auftrag an die Gesetzgebung und - insbesondere im Rahmen seines zweiten Satzes - an die Vollziehung, das Kindeswohl vorrangig zu wahren.“ Weiter: „Das Kindeswohl genießt - ebenso wie der Anspruch auf bestmögliche
  Entwicklung und Entfaltung - nicht absoluten Vorrang, sondern steht unter dem Vorbehalt von nach Art7 BVG über die Rechte von Kindern zulässigen Beschränkungen. Eine gesetzliche Regelung, die zu Maßnahmen ermächtigt, welche die Entwicklung und Entfaltung und mithin das Kindeswohl beeinträchtigen können, muss zur Erreichung der in Art7 genannten Ziele notwendig sein,
  mithin einem dieser Ziele dienen und verhältnismäßig sein.“ Und: „Mit der Verankerung auf Verfassungsebene wird er nun auch zu einem Prüfungsmaßstab und zu einer Auslegungsleitlinie für die Berücksichtigung der Interessen von Kindern und Jugendlichen in der Rechtsordnung.“ Die Entscheidung: „Die Bestimmung des §193 Abs2 ABGB, die, ohne das konkrete Kindeswohl
  zu berücksichtigen, alleine auf das Erfordernis des Mindestaltersabstands von sechzehn Jahren abzielt, ohne die Möglichkeit einer Unterschreitung in bestimmten Fällen vorzusehen, verstößt daher gegen Art1 BVG über die Rechte von Kindern.“ (Sachverhalt und Zahlen: Praxisfall 26.)
* **VfGH G308/2018** (1. 12. 2018, ECLI:AT:VFGH:2018:G308.2018, zum Bgld. MindestsicherungsG): „Die verfassungsrechtliche Vorgabe, bei Kinder betreffenden Maßnahmen das Kindeswohl als vorrangige Erwägung zu berücksichtigen, bindet auch den Gesetzgeber, wenn er die Grundlagen für solche Maßnahmen normiert (VfSlg 20018/2015).“
* **VfGH G152/2015** (9. 10. 2015, VfSlg 20018): Der VfGH legt die Bestimmungen des ABGB über die hauptsächliche Betreuung bei gemeinsamer Obsorge im Einklang mit Art 8 EMRK so aus, dass sie einer zeitlich gleichteiligen Betreuung nicht entgegenstehen, „in jenen Fällen, in denen dies aus der Sicht des Gerichtes dem Kindeswohl am besten entspricht“; „bei diesem Verständnis erweisen sich die
  angefochtenen Bestimmungen als verhältnismäßige Beschränkungen der Rechte des Art8 EMRK und Art1 BVG über die Rechte von Kindern.“

## Modell

* **`art7`:** Die Ziele des Art 7 als `EMRK.Eingriff.Schema`: dieselben wie Art 8 Abs 2 EMRK **ohne** „zum Schutz der Moral“ (Wortlaut: „zum Schutz der Gesundheit oder zum Schutz der Rechte und Freiheiten anderer“). Die Eingriffsschablone `EMRK.Eingriff.pruefe` wird mit diesem Schema wiederverwendet, nichts davon ist verdoppelt.
  Das Gewicht dieser Wahl: Der Schutz der Moral rechtfertigt keine Beschränkung der Kinderrechte nach Art 7 (`moral_rechtfertigt_nicht`), wohl aber nach Art 8 Abs 2 EMRK.
* **`Artikel.inArt7Genannt`:** Art 7 nennt die Artikel 1, 2, 4 und 6, nicht Art 3 und Art 5 (`art7_nennt_genau_1_2_4_6`). Das ist Wortlaut; ob die Art 3 und 5 deshalb schrankenlos sind, ist eine Auslegungsfrage, die das Modell nicht entscheidet („nicht genannt“ heißt nicht „schrankenlos“).
* **`Massnahme` und `Massnahme.pruefe`:** Eine Maßnahme, die ein Recht des Kindes beeinträchtigt (Art 1: Entwicklung und Entfaltung, Kindeswohl), wird nach dem Maßstab von G18/2014 an Art 7 gemessen: gesetzliche Grundlage, Ziel aus dem Katalog des Art 7, Verfolgung des Ziels, Verhältnismäßigkeit
  („notwendig“). Gesetzliche Grundlage, Zielverfolgung und Verhältnismäßigkeit sind Wertungen mit der Voreinstellung `offen`. Die Maßnahme kann auch ein Gesetz sein (G18/2014, G308/2018 prüfen Gesetze).
* **`vorrangigeErwaegung`:** Art 1 Satz 2: Bei einer Kinder betreffenden Maßnahme muss das Wohl des Kindes „eine vorrangige Erwägung sein“. `gewahrt`, wenn es als solche bedacht ist (Wertung), `verletzt`, wenn feststeht, dass es nicht bedacht ist, sonst `offen`. Das Modell trennt zwei Dinge, die der Rechtssatz trennt: das Gebot, das Kindeswohl vorrangig zu erwägen, und
  den Schutz des Art 1 Satz 1, in den nur unter den Voraussetzungen des Art 7 eingegriffen werden darf. **Das Kindeswohl hat keinen absoluten Vorrang** (`kein_absoluter_vorrang`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Die Abwägung des Kindeswohls ist nie `Bool := true`: `kindBetroffen`, `gesetzlicheGrundlage`, `zielVerfolgt` und `verhaeltnismaessig` sind `Wertung` mit der Voreinstellung `offen`, ebenso `bedacht`. Der Ergebnistyp `EMRK.Eingriff.Ergebnis` hat den Offen-Ausgang (`offen` mit der Stufe), `Gebot` hat `offen`; beide sind nie „zulässig“. Ein feststehender Mangel (kein
Gesetz, ein Ziel außerhalb des Katalogs, feststehend unverhältnismäßig) schlägt ein offenes anderes Merkmal (`ohne_grundlage_verletzt` in `EMRK.Eingriff`, hier `unverhaeltnismaessig_verletzt`).

## Befunde

* **Der Schutz der Moral ist kein Ziel, das eine Beschränkung der Kinderrechte nach Art 7 trägt (`moral_rechtfertigt_nicht`, `art7_ohne_moral`, `art7_teil_von_art8`):** Anders als Art 8 Abs 2 EMRK nennt Art 7 BVG Kinderrechte „Moral“ nicht (Wortlaut; der VfGH nennt ihn im Volltext von G18/2014 den „(Art8 Abs2 EMRK nachgebildeten) Art7 BVG über die Rechte von Kindern“). Dieselbe Maßnahme, die nach Art 8 Abs 2 EMRK mit dem Ziel „Moral“ gerechtfertigt wäre, ist nach Art 7 BVG
  mit diesem Ziel `verletzt` (`keinLegitimesZiel`). Das heißt nicht, dass eine solche Maßnahme nie zu rechtfertigen wäre: Sie könnte sich auf ein anderes Ziel des Art 7 stützen (etwa „öffentliche Ruhe und Ordnung“ oder „Rechte und Freiheiten anderer“); ob sie das trägt, ist die Wertung des Einzelfalls. Alle anderen sieben Ziele sind genau die des Art 8 Abs 2 (`art7_teil_von_art8`).
* **Art 7 nennt Art 3 und Art 5 nicht (`art7_nennt_genau_1_2_4_6`):** Die Beschränkungsvoraussetzungen des Art 7 beziehen sich nach dem Wortlaut auf die Artikel 1, 2, 4 und 6.
* **Die bloße Erwägung heilt keine Unverhältnismäßigkeit (`erwaegung_heilt_nicht`, `unverhaeltnismaessig_verletzt`):** Ist das Kindeswohl als vorrangige Erwägung bedacht, aber die Beschränkung feststehend unverhältnismäßig, ist die Maßnahme `verletzt` (`unverhaeltnismaessig`). G18/2014 hebt § 193 Abs 2 ABGB auf, weil die starre
  Grenze „ohne die Möglichkeit einer Unterschreitung in bestimmten Fällen“ das Kindeswohl unverhältnismäßig beeinträchtigt („der Eingriff mithin unverhältnismäßig ist“). Der Rechtssatz beschreibt die Bestimmung zugleich als eine, die „ohne das konkrete Kindeswohl zu berücksichtigen, alleine auf das Erfordernis des Mindestaltersabstands“ abziele; ob der Gesetzgeber das Kindeswohl erwogen hat, prüft der VfGH nicht, entscheidend ist die Verhältnismäßigkeit. Dass die bloße Erwägung nicht heilt (`erwaegung_heilt_nicht`), ist die Aussage des Modells, gestützt auf diesen Aufbau der Prüfung.
* **Das Kindeswohl hat keinen absoluten Vorrang (`kein_absoluter_vorrang`):** Eine Maßnahme, die das Kindeswohl beeinträchtigt, kann zu einem Ziel des Art 7 gerechtfertigt sein, wenn Grundlage, Zielverfolgung und Verhältnismäßigkeit `ja` sind (G18/2014: „nicht absoluten Vorrang“).

## Spannungen

### Art 1 Satz 2 nennt „Maßnahmen öffentlicher und privater Einrichtungen“, der VfGH liest auch einen Auftrag an die Gesetzgebung
**Art:** Ergänzung

**Wortlaut:** Art 1 Satz 2: „Bei allen Kinder betreffenden Maßnahmen öffentlicher und privater Einrichtungen muss das Wohl des Kindes eine vorrangige Erwägung sein.“ (`NOR40126405`)

**Rechtsprechung:** VfGH G18/2014, 11. 12. 2014: „… sondern auch einen Auftrag an die Gesetzgebung und - insbesondere im Rahmen seines zweiten Satzes - an die Vollziehung, das Kindeswohl vorrangig zu wahren.“ VfGH G308/2018: Die Vorgabe „bindet auch den Gesetzgeber, wenn er die Grundlagen für solche Maßnahmen normiert“.

**Modell:** `Massnahme` kann eine Einzelmaßnahme oder ein Gesetz sein; der Aufrufer entscheidet nicht über den Adressaten, das Modell prüft beides mit demselben Maßstab (Art 7, G18/2014).

## Nicht modelliert

* Art 1 Satz 1 im Einzelnen (Schutz und Fürsorge „für sein Wohlergehen notwendig“, „bestmögliche Entwicklung und Entfaltung“, Generationengerechtigkeit): Was ein Kind braucht, ist Tatsache und Wertung im Einzelfall; das Modell prüft nur, ob eine Beschränkung gerechtfertigt ist.
* Die Begriffe „Kind“ (das BVG definiert sie nicht; die Altersgrenzen stehen in anderen Gesetzen), „öffentlicher und privater Einrichtungen“ und die Frage, ob Art 1 unmittelbar zwischen Privaten wirkt.
* Die Abwägung selbst, wie das Kindeswohl im Einzelfall zu bestimmen ist (das Modell kennt `bedacht` und `verhaeltnismaessig` als Parameter), die Rechtsprechung des EGMR und die UN-Kinderrechtekonvention.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Kinderrechte

open Grundlagen.Wertung
open AustrianLawLean.EMRK.Eingriff (Schema Ziel Sachverhalt Ergebnis Mangel Stufe art8 pruefe vollstaendig)

/-- **Art 7 BVG Kinderrechte:** nationale Sicherheit, öffentliche Ruhe und Ordnung, wirtschaftliches Wohl des Landes, Verteidigung der Ordnung, Verhinderung von strafbaren Handlungen, Schutz der Gesundheit, Schutz der Rechte und Freiheiten anderer.
    Das sind die Ziele des Art 8 Abs 2 EMRK ohne den Schutz der Moral. -/
def art7 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .oeffentlicheRuheUndOrdnung, .wirtschaftlichesWohl, .verteidigungDerOrdnung,
    .verbrechensverhuetung, .gesundheit, .rechteAnderer]⟩

/-- Art 7 nennt sieben Ziele (Art 8 Abs 2 EMRK acht). -/
theorem art7_ziele_laenge : art7.ziele.length = 7 ∧ art8.ziele.length = 8 := by decide

/-- **Kein Schutz der Moral in Art 7:** „Moral“ steht nicht unter den Zielen des Art 7. -/
theorem art7_ohne_moral : Ziel.moral ∉ art7.ziele := by decide

/-- Art 8 Abs 2 EMRK kennt die Moral (Nicht-Leerheit des Unterschieds). -/
theorem art8_kennt_moral : Ziel.moral ∈ art8.ziele := by decide

/-- Jedes Ziel des Art 7 steht auch im Art 8 Abs 2 EMRK: Art 7 ist der Katalog des Art 8 Abs 2 ohne die Moral. -/
theorem art7_teil_von_art8 : ∀ z ∈ art7.ziele, z ∈ art8.ziele := by decide

/-- **Der Schutz der Moral rechtfertigt keine Beschränkung der Kinderrechte:** Dieselbe sonst vollständig bejahte Maßnahme ist nach Art 8 Abs 2 EMRK gerechtfertigt, nach Art 7 BVG Kinderrechte aber `verletzt` (`keinLegitimesZiel`). -/
theorem moral_rechtfertigt_nicht :
    pruefe art8 (vollstaendig .moral) = .gerechtfertigt ∧ pruefe art7 (vollstaendig .moral) = .verletzt .keinLegitimesZiel := by
  decide

/-- Nicht-Leerheit: Jedes der sieben Ziele des Art 7 trägt die sonst vollständig bejahte Maßnahme (`gerechtfertigt`). -/
theorem jedes_ziel_traegt : ∀ z ∈ art7.ziele, pruefe art7 (vollstaendig z) = .gerechtfertigt := by decide

/-- Die Artikel des BVG, deren Rechte ein Kind hat (Art 1 bis 6; Art 7 ist die Schranke, Art 8 die Vollziehung). -/
inductive Artikel where
  | art1
  | art2
  | art3
  | art4
  | art5
  | art6
  deriving DecidableEq, Repr

/-- Nennt Art 7 den Artikel? **Wortlaut:** „in den Artikeln 1, 2, 4 und 6“. `false` heißt nur „von Art 7 nicht genannt“, nicht „schrankenlos“ (Auslegungsfrage, nicht modelliert). -/
def Artikel.inArt7Genannt : Artikel → Bool
  | .art1 => true
  | .art2 => true
  | .art4 => true
  | .art6 => true
  | .art3 => false
  | .art5 => false

/-- Art 7 nennt genau die Artikel 1, 2, 4 und 6, nicht 3 und 5. -/
theorem art7_nennt_genau_1_2_4_6 :
    ([Artikel.art1, .art2, .art3, .art4, .art5, .art6].filter Artikel.inArt7Genannt) = [.art1, .art2, .art4, .art6] := by decide

/-- Eine Maßnahme (Einzelakt oder Gesetz), die ein in Art 7 genanntes Recht des Kindes beschränkt, nach dem Maßstab von VfGH G18/2014 (Art 1 iVm Art 7). Jede Wertung hat die Voreinstellung `offen`. -/
structure Massnahme where
  /-- Betrifft die Maßnahme ein Kind und sein Recht (Schutzbereich des Art 1)? Wertung. -/
  kindBetroffen : Wertung := .offen
  /-- Tatsache (Einordnung des Aufrufers): Die Maßnahme beeinträchtigt die Entwicklung und Entfaltung oder das Kindeswohl („Maßnahmen ermächtigt, welche die Entwicklung und Entfaltung und mithin das Kindeswohl beeinträchtigen können“, G18/2014). -/
  beeintraechtigt : Bool
  /-- „gesetzlich vorgesehen“ (Art 7). Wertung. -/
  gesetzlicheGrundlage : Wertung := .offen
  /-- Das Ziel des Art 7, auf das die Maßnahme gestützt wird (`none`: keines genannt). -/
  ziel : Option Ziel
  /-- Dient die Maßnahme dem genannten Ziel tatsächlich? Wertung. -/
  zielVerfolgt : Wertung := .offen
  /-- „notwendig“ und verhältnismäßig (G18/2014: „muss … notwendig sein … und verhältnismäßig sein“). Wertung. -/
  verhaeltnismaessig : Wertung := .offen
  deriving DecidableEq, Repr

/-- Setzt die Maßnahme in die Eingriffsschablone ein (`EMRK.Eingriff.Sachverhalt`). -/
def Massnahme.sachverhalt (m : Massnahme) : Sachverhalt Ziel :=
  { schutzbereich := m.kindBetroffen, eingriff := Wertung.ofBool m.beeintraechtigt, gesetzlicheGrundlage := m.gesetzlicheGrundlage,
    ziel := m.ziel, zielVerfolgt := m.zielVerfolgt, verhaeltnismaessig := m.verhaeltnismaessig }

/-- **Art 1 iVm Art 7 BVG Kinderrechte:** Prüfung nach der Eingriffsschablone mit dem Katalog des Art 7 (`art7`). `offen` ist nie „gerechtfertigt“. -/
def Massnahme.pruefe (m : Massnahme) : Ergebnis := EMRK.Eingriff.pruefe art7 m.sachverhalt

/-- Ausgang der Prüfung des Gebots aus Art 1 Satz 2. `nichtBetroffen` heißt: keine Kinder betreffende Maßnahme, nicht „gewahrt“. `offen` ist weder `gewahrt` noch `verletzt`. -/
inductive Gebot where
  /-- Die Maßnahme betrifft kein Kind (Art 1 Satz 2 nicht anwendbar). -/
  | nichtBetroffen
  /-- Das Wohl des Kindes ist als vorrangige Erwägung bedacht. -/
  | gewahrt
  /-- Das Wohl des Kindes ist feststehend nicht als vorrangige Erwägung bedacht. -/
  | verletzt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Art 1 Satz 2:** „Bei allen Kinder betreffenden Maßnahmen … muss das Wohl des Kindes eine vorrangige Erwägung sein.“ `betrifftKind`: Wertung, ob die Maßnahme Kinder betrifft; `bedacht`: Wertung, ob das Kindeswohl als vorrangige Erwägung bedacht wurde. -/
def vorrangigeErwaegung (betrifftKind bedacht : Wertung) : Gebot :=
  match betrifftKind with
  | .nein => .nichtBetroffen
  | .offen => .offen
  | .ja => match bedacht with
    | .ja => .gewahrt
    | .nein => .verletzt
    | .offen => .offen

/-- Ein offenes Gebot ist weder gewahrt noch verletzt (Nicht-Leerheit: alle Ausgänge sind erreichbar). -/
theorem gebot_ausgaenge :
    vorrangigeErwaegung .nein .ja = .nichtBetroffen ∧ vorrangigeErwaegung .ja .ja = .gewahrt ∧
    vorrangigeErwaegung .ja .nein = .verletzt ∧ vorrangigeErwaegung .ja .offen = .offen ∧ vorrangigeErwaegung .offen .ja = .offen := by
  decide

/-- **Die bloße Erwägung heilt keine Unverhältnismäßigkeit:** Eine Maßnahme, die ein Kind betrifft und das Kindeswohl beeinträchtigt, mit Grundlage und Ziel im Katalog, ist bei feststehender Unverhältnismäßigkeit `verletzt`, auch wenn das Kindeswohl als
    vorrangige Erwägung bedacht ist (das Gebot ist `gewahrt`). -/
theorem erwaegung_heilt_nicht (m : Massnahme) (z : Ziel) (hz : z ∈ art7.ziele) (h1 : m.kindBetroffen = .ja) (h2 : m.beeintraechtigt = true)
    (h3 : m.gesetzlicheGrundlage = .ja) (h4 : m.ziel = some z) (h5 : m.zielVerfolgt = .ja) (h6 : m.verhaeltnismaessig = .nein) :
    vorrangigeErwaegung m.kindBetroffen .ja = .gewahrt ∧ m.pruefe = .verletzt .unverhaeltnismaessig := by
  refine ⟨by simp [vorrangigeErwaegung, h1], ?_⟩
  exact (EMRK.Eingriff.entscheidet_verhaeltnismaessig art7 m.sachverhalt z h1 (by simp [Massnahme.sachverhalt, Wertung.ofBool, h2]) h3 h4 hz h5).2.1 h6

/-- Ist die Beschränkung feststehend unverhältnismäßig, ist die Maßnahme `verletzt`, gleich wie Grundlage und Zielverfolgung offen sind, sofern das Ziel im Katalog steht und die Grundlage nicht fehlt: ein feststehender Mangel schlägt Offen. -/
theorem unverhaeltnismaessig_verletzt (m : Massnahme) (z : Ziel) (hz : z ∈ art7.ziele) (h1 : m.kindBetroffen = .ja) (h2 : m.beeintraechtigt = true)
    (h3 : m.gesetzlicheGrundlage ≠ .nein) (h4 : m.ziel = some z) (h5 : m.zielVerfolgt ≠ .nein) (h6 : m.verhaeltnismaessig = .nein) :
    m.pruefe = .verletzt .unverhaeltnismaessig := by
  have hzz : EMRK.Eingriff.zielZulaessig art7 m.sachverhalt = true :=
    (EMRK.Eingriff.zielZulaessig_iff art7 m.sachverhalt).2 ⟨z, h4, hz⟩
  obtain ⟨a, b, c, d, e, f⟩ := m
  simp only at h1 h2 h3 h4 h5 h6
  subst h1 h2 h4 h6
  cases c <;> cases e <;> simp_all [Massnahme.pruefe, Massnahme.sachverhalt, Wertung.ofBool, EMRK.Eingriff.pruefe, EMRK.Eingriff.mangel?]

/-- **Das Kindeswohl hat keinen absoluten Vorrang (G18/2014):** Eine Maßnahme, die das Kindeswohl beeinträchtigt, ist zu einem Ziel des Art 7 gerechtfertigt, wenn Grundlage, Zielverfolgung und Verhältnismäßigkeit `ja` sind. -/
theorem kein_absoluter_vorrang :
    ({ kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit, zielVerfolgt := .ja,
       verhaeltnismaessig := .ja } : Massnahme).pruefe = .gerechtfertigt := by
  decide

/-- Alle Ausgänge der Prüfung an Beispielen: gerechtfertigt, verletzt (kein Gesetz; Moral als Ziel), offen (Verhältnismäßigkeit offen), nicht betroffen, kein Eingriff. -/
example :
    ({ kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .nein, ziel := some .gesundheit } : Massnahme).pruefe = .verletzt .keineGesetzlicheGrundlage ∧
    ({ kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .moral, zielVerfolgt := .ja, verhaeltnismaessig := .ja } : Massnahme).pruefe =
      .verletzt .keinLegitimesZiel ∧
    ({ kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit, zielVerfolgt := .ja } : Massnahme).pruefe =
      .offen .verhaeltnismaessigkeit ∧
    ({ kindBetroffen := .nein, beeintraechtigt := true, ziel := none } : Massnahme).pruefe = .nichtBetroffen ∧
    ({ kindBetroffen := .ja, beeintraechtigt := false, ziel := none } : Massnahme).pruefe = .keinEingriff := by
  decide

end AustrianLawLean.BVG.Kinderrechte
