import AustrianLawLean.StPO.Diversion

/-!
# Einstellung und Rechtsmittelfristen (§§ 190, 191, 284, 294, 466 StPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Strafprozeßordnung 1975
(Gesetzesnummer 10002326): § 190 (`NOR40267188`), § 191 (`NOR40092941`), § 284 (`NOR40267192`),
§ 294 (`NOR40267194`), § 466 (`NOR40267205`).

Zitate:
* **§ 190 StPO:** „Die Staatsanwaltschaft hat von der weiteren Verfolgung einer Straftat abzusehen
  und das Ermittlungsverfahren einzustellen, soweit und sobald sich ergibt, dass die dem
  Ermittlungsverfahren zu Grunde liegende Tat nicht mit gerichtlicher Strafe bedroht ist, die
  weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig wäre oder kein
  tatsächlicher Grund zu dessen weiterer Verfolgung besteht.“
* **§ 191 Abs 1 StPO:** „Von der Verfolgung einer Straftat, die nur mit Geldstrafe, mit einer
  Freiheitsstrafe bedroht ist, deren Höchstmaß drei Jahre nicht übersteigt, oder mit einer solchen
  Freiheitsstrafe und Geldstrafe hat die Staatsanwaltschaft abzusehen und das Ermittlungsverfahren
  einzustellen, wenn 1. in Abwägung der Schuld, der Folgen der Tat und des Verhaltens des
  Beschuldigten nach der Tat, insbesondere im Hinblick auf eine allfällige Schadensgutmachung,
  sowie weiterer Umstände, die auf die Strafbemessung Einfluss hätten, der Störwert der Tat als
  gering anzusehen wäre und 2. eine Bestrafung oder ein Vorgehen nach dem 11. Hauptstück nicht
  geboten erscheint, um den Beschuldigten von der Begehung strafbarer Handlungen abzuhalten oder der
  Begehung strafbarer Handlungen durch andere entgegen zu wirken.“
* **§ 284 Abs 1 StPO:** „Die Nichtigkeitsbeschwerde ist binnen drei Tagen nach Verkündung des
  Urteiles beim Landesgericht anzumelden. War der Angeklagte bei der Verkündung des Urteiles nicht
  gegenwärtig (§ 234), so ist sie binnen drei Tagen anzumelden, nachdem er vom Urteile verständigt
  wurde (§ 269).“
* **§ 284 Abs 3 Satz 1 StPO:** „Die Anmeldung der Nichtigkeitsbeschwerde hat aufschiebende
  Wirkung.“
* **§ 294 Abs 1 StPO:** „Die Berufung ist innerhalb der im § 284 bezeichneten Frist beim
  Landesgericht anzumelden. Sie hat aufschiebende Wirkung, es sei denn, daß der Angeklagte selbst
  erklärt, eine Freiheitsstrafe einstweilen antreten zu wollen.“
* **§ 294 Abs 2 Satz 2 StPO:** „Der Beschwerdeführer hat das Recht, binnen vier Wochen nach der
  Anmeldung der Berufung, wenn ihm eine Urteilsabschrift aber erst nach der Anmeldung des
  Rechtsmittels zugestellt wurde, binnen vier Wochen nach der Zustellung eine Ausführung seiner
  Beschwerdegründe beim Gericht in zweifacher Ausfertigung zu überreichen.“
* **§ 466 Abs 1, 2 und 4 StPO:** „Die Berufung ist binnen drei Tagen nach Verkündung des Urteiles
  beim Bezirksgericht anzumelden. […] (2) War der Angeklagte bei der Verkündung des Urteiles nicht
  anwesend, so ist die Berufung binnen drei Tagen anzumelden, nachdem er vom Urteile verständigt
  wurde. […] (4) Die Anmeldung der Berufung hat aufschiebende Wirkung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "StPO §191"` und `"StPO §284"`, je `--gericht Justiz`.
* **OGH RS0124922** (Normen StPO § 8, § 191 Abs 1): „§ 191 StPO normiert ein amtswegig
  wahrzunehmendes, auf verfahrensökonomischen Überlegungen beruhendes prozessuales
  Verfolgungshindernis“. Das Modell führt die Einstellung nach § 191 als eigenen Ausgang
  (`einstellung191`); die weiteren Aussagen des Rechtssatzes (Feststellungen zur Tatbegehung sind
  tunlichst zu vermeiden) sind nicht modelliert.
* **OGH RS0099992** (Normen StPO § 284 Abs 1, § 285a Z 1): Hat der Angeklagte „nach
  Urteilsverkündung lediglich das Rechtsmittel der Berufung angemeldet“, liegt darin kein Verzicht
  auf weitere Rechtsmittel; unterlässt er aber „die fristgerechte Anmeldung auch der
  Nichtigkeitsbeschwerde“, ist eine dennoch ausgeführte Nichtigkeitsbeschwerde zurückzuweisen. Das
  Modell prüft nur die Fristen je Rechtsmittel getrennt (`anmeldungRechtzeitig`).

## Befunde

* **Einstellung geht der Diversion vor (`einstellung_vor_diversion`, `diversion_nur_ohne_einstellung`):**
  Greift ein Grund des § 190 oder die Geringfügigkeit des § 191, gibt es keine Diversion.
* **Die Geringfügigkeit endet bei drei Jahren (`geringfuegig_nie_ueber_3_jahren`):** Bei mehr als
  36 Monaten Höchstmaß gibt es nie eine Einstellung nach § 191, auch bei geringem Störwert. Bei
  genau 36 Monaten noch.
* **Drei Tage, gleich bei Berufung am Landes- und Bezirksgericht (`berufung_frist_gleich`):**
  Die Berufung ist an beiden Gerichten binnen drei Tagen anzumelden (§ 294 Abs 1 verweist auf § 284).
  Für die Nichtigkeitsbeschwerde gegen Urteile des Bezirksgerichts nennen §§ 284, 294, 466 keine
  Frist; das Modell antwortet dort mit `none` (`nichtigkeit_bezirksgericht_ungeregelt`).
* **Die Ausführungsfrist wartet auf die Urteilsabschrift (`ausfuehrungsfrist_mindestens_28_tage`):**
  Vier Wochen ab Anmeldung, bei späterer Zustellung der Urteilsabschrift ab dieser.

**Annahmen:** (1) Fristen werden in ganzen Tagen gezählt; der Tag der Verkündung zählt nicht, die
Anmeldung am dritten Tag danach ist rechtzeitig. Wochenenden, Feiertage und die Regeln der
Fristberechnung der StPO sind nicht modelliert. (2) Vier Wochen sind 28 Tage. (3) Wann kein
tatsächlicher Grund zur Verfolgung besteht, ob der Störwert gering ist und ob eine Bestrafung
geboten ist, sind Parameter.

## Nicht modelliert

* Der Ablauf des Ermittlungsverfahrens (Einstellungsverfügung, Verständigung, Fortführungsantrag,
  §§ 193 bis 195), Einstellung durch das Gericht (§ 191 Abs 2), Absehen von der Verfolgung nach
  §§ 192, 35c StAG.
* Die Nichtigkeitsbeschwerde im Einzelnen (Gründe, Ausführung nach § 285), die Entlassung eines
  Freigesprochenen aus der Haft (§ 284 Abs 3 Satz 2, § 466 Abs 5), der vorzeitige Strafantritt
  (§ 466 Abs 6) und der Verzicht auf Rechtsmittel.
* Die Berufung gegen Urteile des Bezirksgerichts im Übrigen (§§ 467, 468), Rechtsmittel gegen
  Beschlüsse und Strafverfügung (siehe Fall 6.4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Beendigung

open StGB.AllgemeinerTeil Diversion

/-! ## §§ 190, 191: Einstellung -/

/-- § 190 StPO: die drei Einstellungsgründe. -/
structure Einstellungsgruende where
  /-- Die Tat ist nicht mit gerichtlicher Strafe bedroht. -/
  nichtMitGerichtlicherStrafeBedroht : Bool := false
  /-- Die weitere Verfolgung wäre sonst aus rechtlichen Gründen unzulässig. -/
  rechtlichUnzulaessig : Bool := false
  /-- Es besteht kein tatsächlicher Grund zur weiteren Verfolgung. -/
  keinTatsaechlicherGrund : Bool := false
  deriving DecidableEq, Repr

/-- § 190 StPO: Liegt einer der Gründe vor, ist das Ermittlungsverfahren einzustellen. -/
def einstellungGeboten (g : Einstellungsgruende) : Bool :=
  g.nichtMitGerichtlicherStrafeBedroht || g.rechtlichUnzulaessig || g.keinTatsaechlicherGrund

/-- § 191 Abs 1 StPO: Einstellung wegen Geringfügigkeit. Die Straftat muss nur mit Geldstrafe oder mit
    Freiheitsstrafe bis höchstens drei Jahre (allein oder mit Geldstrafe) bedroht sein; dazu Z 1
    (Störwert gering) und Z 2 (Bestrafung oder Diversion nicht geboten; Wertungen, Parameter). -/
def geringfuegig (drohung : Strafdrohung) (stoerwertGering bestrafungOderDiversionGeboten : Bool) : Bool :=
  decide (drohung ≠ .straflos) && !hoechstmassUeber drohung 36 && stoerwertGering &&
    !bestrafungOderDiversionGeboten

/-- Ausgang des Ermittlungsverfahrens in der Reihenfolge §§ 190, 191, 198. -/
inductive Ausgang where
  /-- Einstellung nach § 190. -/
  | einstellung190
  /-- Einstellung wegen Geringfügigkeit nach § 191. -/
  | einstellung191
  /-- Rücktritt von der Verfolgung (Diversion) nach §§ 198 ff. -/
  | diversion
  /-- Keine Einstellung und keine Diversion: Das Verfahren geht weiter (Anklage nicht modelliert). -/
  | weiterVerfolgung
  deriving DecidableEq, Repr

/-- Die Reihenfolge der Beendigungsarten: erst § 190, dann § 191, dann die Diversion nach § 198 (die
    voraussetzt, dass „eine Einstellung des Verfahrens nach den §§ 190 bis 192 nicht in Betracht
    kommt“). Die Diversionsprüfung läuft über `Diversion.ergebnis`. -/
def ausgang (g : Einstellungsgruende) (stoerwertGering bestrafungOderDiversionGeboten : Bool)
    (d : Diversion.Fall) : Ausgang :=
  if einstellungGeboten g then .einstellung190
  else if geringfuegig d.drohung stoerwertGering bestrafungOderDiversionGeboten then .einstellung191
  else if Diversion.ergebnis { d with einstellungKommtInBetracht := false } = .diversionGeboten
    then .diversion
  else .weiterVerfolgung

/-- Befund (§§ 190, 198): Ein Einstellungsgrund des § 190 geht jeder anderen Beendigung vor. -/
theorem einstellung_vor_diversion (g : Einstellungsgruende) (s b : Bool) (d : Diversion.Fall)
    (h : einstellungGeboten g = true) : ausgang g s b d = .einstellung190 := by
  simp [ausgang, h]

/-- Befund (§ 198 Abs 1): Eine Diversion gibt es nur, wenn weder § 190 noch § 191 greift. -/
theorem diversion_nur_ohne_einstellung (g : Einstellungsgruende) (s b : Bool) (d : Diversion.Fall)
    (h : ausgang g s b d = .diversion) :
    einstellungGeboten g = false ∧ geringfuegig d.drohung s b = false := by
  unfold ausgang at h
  cases hg : einstellungGeboten g <;> cases hq : geringfuegig d.drohung s b <;> simp_all

/-- Befund (§ 191 Abs 1): Bei mehr als drei Jahren Höchstmaß gibt es nie eine Einstellung wegen
    Geringfügigkeit. -/
theorem geringfuegig_nie_ueber_3_jahren (d : Strafdrohung) (s b : Bool)
    (h : hoechstmassUeber d 36 = true) : geringfuegig d s b = false := by
  simp [geringfuegig, h]

/-- Nicht-Leerheit: Alle vier Ausgänge kommen vor. Ein Ladendiebstahl (bis 6 Monate) mit geringem
    Störwert wird eingestellt; ohne geringen Störwert, aber ohne schwere Schuld, folgt die Diversion
    (ebenso bei 37 Monaten Höchstmaß, wo § 191 nicht mehr gilt, § 198 aber noch); bei schwerer Schuld
    oder über fünf Jahren geht das Verfahren weiter. -/
theorem beispiele_ausgang :
    ausgang { rechtlichUnzulaessig := true } false false { drohung := .freiheitsstrafeMonate 0 6 }
      = .einstellung190 ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 6 } = .einstellung191 ∧
    ausgang {} false false { drohung := .freiheitsstrafeMonate 0 6 } = .diversion ∧
    ausgang {} true true { drohung := .freiheitsstrafeMonate 0 6 } = .diversion ∧
    ausgang {} false false { drohung := .freiheitsstrafeMonate 0 6, schwereSchuld := true }
      = .weiterVerfolgung ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 37 } = .diversion ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 61 } = .weiterVerfolgung ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 36 } = .einstellung191 ∧
    ausgang {} true false { drohung := .nurGeldstrafe } = .einstellung191 ∧
    ausgang {} true false { drohung := .lebenslang } = .weiterVerfolgung := by
  decide

/-! ## §§ 284, 294, 466: Rechtsmittelfristen -/

/-- Das Gericht, das das Urteil verkündet hat. -/
inductive Gericht where
  | landesgericht
  | bezirksgericht
  deriving DecidableEq, Repr

/-- Das Rechtsmittel gegen das Urteil. -/
inductive Rechtsmittel where
  | nichtigkeitsbeschwerde
  | berufung
  deriving DecidableEq, Repr

/-- Frist zur Anmeldung in Tagen: § 284 Abs 1 (Nichtigkeitsbeschwerde, Landesgericht), § 294 Abs 1
    (Berufung, Landesgericht, „innerhalb der im § 284 bezeichneten Frist“), § 466 Abs 1 (Berufung,
    Bezirksgericht). `none`: In diesen Bestimmungen nicht geregelt (Nichtigkeitsbeschwerde gegen
    Urteile des Bezirksgerichts). -/
def anmeldefristTage : Gericht → Rechtsmittel → Option Nat
  | .landesgericht, _ => some 3
  | .bezirksgericht, .berufung => some 3
  | .bezirksgericht, .nichtigkeitsbeschwerde => none

/-- § 284 Abs 1 Satz 2, § 466 Abs 2: Beginn der Frist (als Tageszahl): die Verkündung des Urteils,
    wenn der Angeklagte dabei anwesend war, sonst die Verständigung vom Urteil. -/
def fristbeginn (anwesend : Bool) (verkuendungTag verstaendigungTag : Nat) : Nat :=
  if anwesend then verkuendungTag else verstaendigungTag

/-- Wurde das Rechtsmittel am Tag `anmeldungTag` angemeldet, ist das rechtzeitig? `none`: das Modell
    kennt die Frist nicht (siehe `anmeldefristTage`). -/
def anmeldungRechtzeitig (g : Gericht) (r : Rechtsmittel) (anwesend : Bool)
    (verkuendungTag verstaendigungTag anmeldungTag : Nat) : Option Bool :=
  (anmeldefristTage g r).map fun f =>
    decide (anmeldungTag ≤ fristbeginn anwesend verkuendungTag verstaendigungTag + f)

/-- § 294 Abs 2 Satz 2: Ende der Frist zur Ausführung der Berufung am Landesgericht: vier Wochen
    (28 Tage) nach der Anmeldung, bei späterer Zustellung der Urteilsabschrift nach dieser. -/
def ausfuehrungsfristEnde (anmeldungTag : Nat) (zustellungAbschriftTag : Option Nat) : Nat :=
  match zustellungAbschriftTag with
  | some z => if anmeldungTag < z then z + 28 else anmeldungTag + 28
  | none => anmeldungTag + 28

/-- Aufschiebende Wirkung der Anmeldung: § 284 Abs 3 (Nichtigkeitsbeschwerde, immer), § 294 Abs 1
    (Berufung am Landesgericht, außer der Angeklagte erklärt, die Freiheitsstrafe einstweilen
    antreten zu wollen), § 466 Abs 4 (Berufung am Bezirksgericht, immer). `none`: nicht geregelt. -/
def aufschiebend (g : Gericht) (r : Rechtsmittel) (angeklagterWillStrafeAntreten : Bool) : Option Bool :=
  match g, r with
  | .landesgericht, .nichtigkeitsbeschwerde => some true
  | .landesgericht, .berufung => some !angeklagterWillStrafeAntreten
  | .bezirksgericht, .berufung => some true
  | .bezirksgericht, .nichtigkeitsbeschwerde => none

/-- Befund (§ 294 Abs 1, § 466 Abs 1): Die Anmeldefrist der Berufung ist an beiden Gerichten gleich. -/
theorem berufung_frist_gleich :
    anmeldefristTage .landesgericht .berufung = anmeldefristTage .bezirksgericht .berufung := by
  rfl

/-- Befund: Für die Nichtigkeitsbeschwerde gegen Urteile des Bezirksgerichts regeln §§ 284, 294, 466
    keine Frist; das Modell sagt nicht „rechtzeitig“ oder „verspätet“, sondern nichts. -/
theorem nichtigkeit_bezirksgericht_ungeregelt (a v n : Nat) (b : Bool) :
    anmeldungRechtzeitig .bezirksgericht .nichtigkeitsbeschwerde b a v n = none ∧
    aufschiebend .bezirksgericht .nichtigkeitsbeschwerde b = none := by
  simp [anmeldungRechtzeitig, anmeldefristTage, aufschiebend]

/-- Befund (§ 294 Abs 2): Zwischen Anmeldung und Ende der Ausführungsfrist liegen nie weniger als 28
    Tage. -/
theorem ausfuehrungsfrist_mindestens_28_tage (a : Nat) (z : Option Nat) :
    a + 28 ≤ ausfuehrungsfristEnde a z := by
  unfold ausfuehrungsfristEnde
  cases z with
  | none => simp
  | some z => simp only []; split <;> omega

/-- Befund (§ 284 Abs 1 Satz 2): War der Angeklagte bei der Verkündung abwesend, läuft die Frist ab
    der Verständigung; die Anmeldung am dritten Tag danach ist rechtzeitig, am vierten nicht. -/
theorem abwesend_frist_ab_verstaendigung :
    anmeldungRechtzeitig .landesgericht .berufung false 0 10 13 = some true ∧
    anmeldungRechtzeitig .landesgericht .berufung false 0 10 14 = some false := by
  decide

/-- Nicht-Leerheit: Beispiele für jede Entscheidung. Urteil am Tag 0 verkündet, anwesender
    Angeklagter. -/
theorem beispiele_rechtsmittel :
    anmeldungRechtzeitig .landesgericht .nichtigkeitsbeschwerde true 0 0 3 = some true ∧
    anmeldungRechtzeitig .landesgericht .nichtigkeitsbeschwerde true 0 0 4 = some false ∧
    anmeldungRechtzeitig .bezirksgericht .berufung true 0 0 3 = some true ∧
    anmeldungRechtzeitig .bezirksgericht .berufung true 0 0 4 = some false ∧
    ausfuehrungsfristEnde 3 none = 31 ∧ ausfuehrungsfristEnde 3 (some 10) = 38 ∧
    ausfuehrungsfristEnde 3 (some 2) = 31 ∧
    aufschiebend .landesgericht .nichtigkeitsbeschwerde false = some true ∧
    aufschiebend .landesgericht .berufung false = some true ∧
    aufschiebend .landesgericht .berufung true = some false ∧
    aufschiebend .bezirksgericht .berufung true = some true := by
  decide

end AustrianLawLean.StPO.Beendigung
