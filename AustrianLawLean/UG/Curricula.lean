import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Individuelles Studium, Curricula, Abgangsbescheinigung (§§ 55, 58, 69 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`).
§ 55 (`NOR40196451`), § 58 (`NOR40261560`), § 69 (`NOR40196466`).

Zitate:
* **§ 55 Abs 1 UG:** „Fächer aus verschiedenen Diplom-, Bachelor- oder Masterstudien dürfen zu einem
  individuellen Bachelor- oder Masterstudium verbunden werden. Der Antrag auf Zulassung zu einem individuellen
  Studium ist an jener Universität einzubringen, an welcher der Schwerpunkt des geplanten Studiums liegen soll.“
* **§ 55 Abs 3 Satz 1 UG:** „Der Antrag ist vom für die Organisation der Studien zuständigen Organ
  bescheidmäßig zu genehmigen, wenn das beantragte Studium einem facheinschlägigen Studium gleichwertig ist.“
* **§ 58 Abs 6 UG:** „Curricula von ordentlichen Studien und deren Änderungen treten bei Veröffentlichung im
  Mitteilungsblatt vor dem 1. Juli mit dem 1. Oktober desselben Jahres in Kraft; bei Veröffentlichung nach dem
  30. Juni treten sie mit 1. Oktober des nächsten Jahres in Kraft. Werden Studien aufgelassen, treten Curricula
  bei Veröffentlichung im Mitteilungsblatt vor dem 1. Juli mit Ablauf des 30. September desselben Jahres außer
  Kraft; bei Veröffentlichung nach dem 30. Juni treten Curricula mit 30. September des nächsten Jahres außer
  Kraft.“
* **§ 58 Abs 11 UG (Auszug):** „… sind die Anforderungen der Curricula […] durch Bescheid des studienrechtlichen
  Organs zu modifizieren, wobei das Ausbildungsziel des gewählten Studiums erreichbar sein muss.“
* **§ 69 Sätze 1 bis 3 UG:** „Beendet die oder der Studierende ein Studium, ohne das Studium erfolgreich
  abgeschlossen zu haben, so ist auf Antrag eine Abgangsbescheinigung auszustellen. Diese hat alle Prüfungen, zu
  denen die oder der Studierende in diesem Studium angetreten ist, und deren Beurteilungen anzugeben.
  Hinsichtlich der positiv beurteilten Prüfungen ist nur die positive Beurteilung anzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 55 und § 69 in der heutigen Fassung seit 1. Oktober 2017, § 58 seit 1. Mai 2024 (nach § 143
Abs 94 UG änderte die Novelle 2024 Abs 1). Die Funktionen mit Tag antworten für frühere Tage offen; die übrigen
(`antragUnvollstaendig`, `individuellerGrad`, `stellungnahmeVon`, `vorkenntnisseVerlangbar`, `platzregelFehlt`,
`anforderungenModifizieren`, `angabeInBescheinigung` und andere ohne Tag) beschreiben die Fassung vom
31. Dezember 2026.

## Rechtsprechung

* VwGH 21. 1. 2015, ECLI:AT:VWGH:2015:RO2014100028.J00, zu § 55 UG: »Das Erfordernis eines individuellen Ausbildungsbedarfs im dargelegten Sinn gilt auch für die nunmehr in Geltung stehende Regelung des § 55 UG 2002«.
  Die Gleichwertigkeit allein gibt also kein Recht auf Genehmigung. Die Entscheidung betraf die Fassung vor 2017;
  der heutige Wortlaut des Abs 3 Satz 1 ist derselbe.

## Spannungen

### Der Wortlaut des § 55 Abs 3 nennt nur die Gleichwertigkeit
**Art:** Einschränkung

**Wortlaut:** „ist […] zu genehmigen, wenn das beantragte Studium einem facheinschlägigen Studium gleichwertig ist“.

**Rechtsprechung:** VwGH 21. 1. 2015, ECLI:AT:VWGH:2015:RO2014100028.J00: zusätzlich braucht es einen
individuellen Ausbildungsbedarf.

**Modell:** `genehmigungIndividuell` verlangt beides.

## Befunde

* **Gleichwertig genügt nicht (`gleichwertig_allein_genuegt_nicht`).**
* **Inkrafttreten immer zum 1. Oktober (`curriculum_stichtag`).** Wer vor dem 1. Juli veröffentlicht, gilt im
  selben Jahr, danach erst im nächsten.

## Annahmen

1. Ob Gleichwertigkeit, Ausbildungsbedarf, Behinderung oder Ausbildungsziel vorliegen, ist eine Wertung.
2. § 58 Abs 6 nennt „vor dem 1. Juli“ und „nach dem 30. Juni“: das ist dieselbe Grenze.
3. „Modifizieren“ verlangt, dass eine Änderung wegen der Behinderung nötig ist; sonst wäre nichts zu ändern.

## Nicht modelliert

* @nicht-modelliert 20002128/p55/abs2/satz1: Einleitung der Aufzählung, mit Z 1 bis 4 gerechnet.
* @nicht-modelliert 20002128/p55/abs3/satz2: Inhalt der Genehmigung (Zeitpunkt der Zulassung).
* @nicht-modelliert 20002128/p58/abs1: Pflicht zur Erlassung von Curricula (mit der Ausnahme des § 54b Abs 4), Organisation.
* @nicht-modelliert 20002128/p58/abs2: Inhalt der Curricula (Qualifikationsprofil).
* @nicht-modelliert 20002128/p58/abs3: Gestaltung der Lehramtscurricula nach dem HS-QSG.
* @nicht-modelliert 20002128/p58/abs4/satz1: Inhalt von Lehramtscurricula (fachliche Eignung), ohne eigene Rechtsfolge.
* @nicht-modelliert 20002128/p58/abs4/satz2: Inhalt künstlerischer und sportwissenschaftlicher Curricula.
* @nicht-modelliert 20002128/p58/abs7/satz2: Erstreckung der Vorkenntnisregel auf Lehrangebot und individuelles Studium; kein eigener Tatbestand.
* @nicht-modelliert 20002128/p58/abs8/satz2: Zielvorgabe ohne Anspruch.
* @nicht-modelliert 20002128/p58/abs8/satz3: Pflicht zu Parallellehrveranstaltungen „im Bedarfsfall“, Organisation.
* @nicht-modelliert 20002128/p58/abs9/satz1: Gestaltungsziel für Auslandsstudien.
* @nicht-modelliert 20002128/p58/abs9/satz2: Gestaltungsziel ohne Anspruch.
* @nicht-modelliert 20002128/p58/abs10: Zielsetzung der UN-Behindertenrechtskonvention.
* @nicht-modelliert 20002128/p58/abs12: Gestaltungsziel zur Verteilung der ECTS-Punkte.
* @nicht-modelliert 20002128/p69/t1/satz4: Erlaubnis zur Übersetzung; welche Bezeichnungen unübersetzt bleiben, ist Form.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 58, 69 UG | `gleichwertig_allein_genuegt_nicht`, `curriculum_stichtag`, `abgang_nur_positiv`

namespace AustrianLawLean.UG.Curricula

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Individuelles Studium (§ 55) -/

/-- Seit wann § 55 und § 69 in der heutigen Fassung gelten. -/
def fassung55 : Datum := ⟨2017, 10, 1⟩

/-- Seit wann § 58 in der heutigen Fassung gilt. -/
def fassung58 : Datum := ⟨2024, 5, 1⟩

/-- § 55 Abs 2: Was der Antrag jedenfalls enthalten muss. -/
structure Antragsinhalt where
  bezeichnung : Bool
  curriculumMitProfil : Bool
  umfangEcts : Bool
  mehrereUniversitaeten : Bool
  zuordnung : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 2: Fehlt etwas, das der Antrag jedenfalls enthalten muss? Die Zuordnung der Fächer nur bei mehreren
    Universitäten.
    * @key 20002128/p55/abs2/z1
    * @key 20002128/p55/abs2/z2
    * @key 20002128/p55/abs2/z3
    * @key 20002128/p55/abs2/z4 -/
def antragUnvollstaendig (a : Antragsinhalt) : Bool :=
  !(a.bezeichnung && a.curriculumMitProfil && a.umfangEcts && (!a.mehrereUniversitaeten || a.zuordnung))

/-- Ergebnis eines Antrags auf ein individuelles Studium. -/
inductive Genehmigung where
  /-- Zu genehmigen. -/
  | zuGenehmigen
  /-- Für eine Genehmigung ist kein Raum (kein Ausbildungsbedarf). -/
  | keinRaum
  /-- Aus der Gleichwertigkeit folgt keine Pflicht zur Genehmigung. -/
  | keinePflicht
  /-- Falsche Universität: Antrag gehört an die Universität des Schwerpunkts. -/
  | falscheUniversitaet
  | offen
  deriving DecidableEq, Repr

/-- § 55 Abs 1 Satz 2 und Abs 3 Satz 1 mit der Rechtsprechung des VwGH: genehmigt wird bei Gleichwertigkeit und
    individuellem Ausbildungsbedarf, beantragt bei der Universität des Schwerpunkts.
    * @key 20002128/p55/abs1/satz2
    * @key 20002128/p55/abs3/satz1 -/
def genehmigungIndividuell (tag : Datum) (schwerpunktUniversitaet : Bool) (gleichwertig bedarf : Wertung) :
    Genehmigung :=
  if Datum.lt tag fassung55 then .offen
  else if !schwerpunktUniversitaet then .falscheUniversitaet
  else if bedarf = .nein then .keinRaum
  else if gleichwertig = .nein then .keinePflicht
  else if gleichwertig = .ja && bedarf = .ja then .zuGenehmigen
  else .offen

/-- Ziel des individuellen Studiums. -/
inductive Ziel where
  | bachelor
  | master
  | diplom
  | doktorat
  deriving DecidableEq, Repr

/-- § 55 Abs 1 Satz 1: Fächer aus Diplom-, Bachelor- oder Masterstudien dürfen zu einem individuellen Bachelor-
    oder Masterstudium verbunden werden. Zu anderen Zielen sagt der Satz nichts.
    * @key 20002128/p55/abs1/satz1 -/
def verbindenErlaubt : Ziel → Wertung
  | .bachelor | .master => .ja
  | .diplom | .doktorat => .offen

/-- Der akademische Grad eines individuellen Studiums. -/
inductive Grad where
  | bachelorBA
  | masterMA
  | magister
  | dipIng
  | offen
  deriving DecidableEq, Repr

/-- § 55 Abs 4: BA für Bachelor, Mag. für Diplom, MA für Master; überwiegen in Diplom- oder Masterstudien die
    Ingenieurfächer, „Dipl.-Ing.“.
    * @key 20002128/p55/abs4/satz1
    * @key 20002128/p55/abs4/satz2 -/
def individuellerGrad (ingenieurUeberwiegt : Bool) : Ziel → Grad
  | .bachelor => .bachelorBA
  | .diplom => if ingenieurUeberwiegt then .dipIng else .magister
  | .master => if ingenieurUeberwiegt then .dipIng else .masterMA
  | .doktorat => .offen

/-! ## Curricula (§ 58) -/

/-- Stellen, denen ein Entwurf vor dem Beschluss zuzuleiten ist. -/
inductive Stelle where
  | rektorat
  | kirchlicheStellen
  | qualitaetssicherungsrat
  deriving DecidableEq, Repr

/-- § 58 Abs 5: Wem ist ein Curriculum oder seine Änderung vor der Beschlussfassung zur Stellungnahme
    zuzuleiten?
    * @key 20002128/p58/abs5 -/
def stellungnahmeVon (theologisch lehramt : Bool) : List Stelle :=
  [.rektorat] ++ (if theologisch then [.kirchlicheStellen] else []) ++
    (if lehramt then [.qualitaetssicherungsrat] else [])

/-- § 58 Abs 6 Satz 1: Tag, an dem ein Curriculum eines ordentlichen Studiums in Kraft tritt. Für andere
    Curricula und für Veröffentlichungen vor dem 1. Mai 2024 ist nichts bestimmt.
    * @key 20002128/p58/abs6/satz1 -/
def curriculumInKraft (ordentlich : Bool) (veroeffentlicht : Datum) : Option Datum :=
  if !ordentlich || Datum.lt veroeffentlicht fassung58 then none
  else some ⟨if veroeffentlicht.monat ≤ 6 then veroeffentlicht.jahr else veroeffentlicht.jahr + 1, 10, 1⟩

/-- § 58 Abs 6 Satz 2: Letzter Tag der Geltung, wenn Studien aufgelassen werden. Ob Studierende dann
    weiterstudieren dürfen, sagt der Satz nicht.
    * @key 20002128/p58/abs6/satz2 -/
def curriculumLetzterTag (veroeffentlicht : Datum) : Option Datum :=
  if Datum.lt veroeffentlicht fassung58 then none
  else some ⟨if veroeffentlicht.monat ≤ 6 then veroeffentlicht.jahr else veroeffentlicht.jahr + 1, 9, 30⟩

/-- § 58 Abs 7 Satz 1: Darf das Curriculum den Nachweis von Vorkenntnissen als Anmeldevoraussetzung verlangen?
    * @key 20002128/p58/abs7/satz1 -/
def vorkenntnisseVerlangbar (besondereVorkenntnisseErforderlich : Wertung) : Wertung :=
  if besondereVorkenntnisseErforderlich = .ja then .ja else .offen

/-- § 58 Abs 8 Satz 1: Fehlt bei beschränkter Teilnehmerzahl die Zahl der Plätze oder das Vergabeverfahren im
    Curriculum?
    * @key 20002128/p58/abs8/satz1 -/
def platzregelFehlt (beschraenkt zahlFestgelegt verfahrenFestgelegt : Bool) : Bool :=
  beschraenkt && !(zahlFestgelegt && verfahrenFestgelegt)

/-- § 58 Abs 11: Sind die Anforderungen für eine Studierende oder einen Studierenden mit Behinderung durch
    Bescheid zu ändern? `nein`, wenn das Ausbildungsziel dann nicht erreichbar wäre.
    * @key 20002128/p58/abs11 -/
def anforderungenModifizieren (behinderung : Bool) (erforderlich zielErreichbar : Wertung) : Wertung :=
  if zielErreichbar = .nein then .nein
  else Wertung.und (Wertung.ofBool behinderung) (Wertung.und erforderlich zielErreichbar)

/-! ## Abgangsbescheinigung (§ 69) -/

/-- § 69 Satz 1: Wer ein Studium ohne Abschluss beendet, erhält auf Antrag eine Abgangsbescheinigung.
    * @key 20002128/p69/t1/satz1 -/
def abgangsbescheinigung (tag : Datum) (beendet abgeschlossen antrag : Bool) : Wertung :=
  if Datum.le fassung55 tag && beendet && !abgeschlossen && antrag then .ja else .offen

/-- Was die Bescheinigung zu einer angetretenen Prüfung angibt. -/
inductive Angabe where
  /-- Nur „positiv“, ohne Note. -/
  | nurPositiv
  /-- Die Beurteilung. -/
  | beurteilung
  deriving DecidableEq, Repr

/-- § 69 Sätze 2 und 3: Alle angetretenen Prüfungen stehen darin; bei positiven nur die positive Beurteilung.
    * @key 20002128/p69/t1/satz2
    * @key 20002128/p69/t1/satz3 -/
def angabeInBescheinigung (angetreten positiv : Bool) : Option Angabe :=
  if !angetreten then none else some (if positiv then .nurPositiv else .beurteilung)

/-! ## Sätze und Beispiele -/

/-- Gleichwertigkeit ohne Ausbildungsbedarf führt nicht zur Genehmigung. -/
theorem gleichwertig_allein_genuegt_nicht :
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .ja .nein = .keinRaum := by decide

/-- Vor dem 1. Juli veröffentlicht: im selben Jahr; danach ein Jahr später. -/
theorem curriculum_stichtag :
    curriculumInKraft true ⟨2027, 6, 30⟩ = some ⟨2027, 10, 1⟩ ∧
      curriculumInKraft true ⟨2027, 7, 1⟩ = some ⟨2028, 10, 1⟩ ∧
      curriculumLetzterTag ⟨2027, 6, 30⟩ = some ⟨2027, 9, 30⟩ ∧
      curriculumLetzterTag ⟨2027, 7, 1⟩ = some ⟨2028, 9, 30⟩ := by decide

/-- Bei einer positiven Prüfung steht nur „positiv“, bei einer negativen die Beurteilung. -/
theorem abgang_nur_positiv :
    angabeInBescheinigung true true = some .nurPositiv ∧ angabeInBescheinigung true false = some .beurteilung ∧
      angabeInBescheinigung false true = none := by decide

example : genehmigungIndividuell ⟨2027, 3, 1⟩ true .ja .ja = .zuGenehmigen ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ false .ja .ja = .falscheUniversitaet ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .nein .ja = .keinePflicht ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .offen .ja = .offen ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .ja .offen = .offen ∧
    genehmigungIndividuell ⟨2017, 10, 1⟩ true .ja .ja = .zuGenehmigen ∧
    genehmigungIndividuell ⟨2017, 9, 30⟩ true .ja .ja = .offen := by decide

example : antragUnvollstaendig ⟨true, true, true, false, false⟩ = false ∧
    antragUnvollstaendig ⟨true, true, true, true, false⟩ = true ∧
    antragUnvollstaendig ⟨true, true, true, true, true⟩ = false ∧
    antragUnvollstaendig ⟨false, true, true, false, false⟩ = true ∧
    antragUnvollstaendig ⟨true, false, true, false, false⟩ = true ∧
    antragUnvollstaendig ⟨true, true, false, false, false⟩ = true := by decide

example : verbindenErlaubt .bachelor = .ja ∧ verbindenErlaubt .master = .ja ∧ verbindenErlaubt .diplom = .offen ∧
    verbindenErlaubt .doktorat = .offen := by decide

example : individuellerGrad true .bachelor = .bachelorBA ∧ individuellerGrad false .diplom = .magister ∧
    individuellerGrad true .diplom = .dipIng ∧ individuellerGrad false .master = .masterMA ∧
    individuellerGrad true .master = .dipIng ∧ individuellerGrad false .doktorat = .offen := by decide

example : stellungnahmeVon false false = [.rektorat] ∧
    stellungnahmeVon true false = [.rektorat, .kirchlicheStellen] ∧
    stellungnahmeVon false true = [.rektorat, .qualitaetssicherungsrat] := by decide

example : curriculumInKraft false ⟨2027, 6, 30⟩ = none ∧ curriculumInKraft true ⟨2024, 5, 1⟩ = some ⟨2024, 10, 1⟩ ∧
    curriculumInKraft true ⟨2024, 4, 30⟩ = none ∧ curriculumLetzterTag ⟨2024, 5, 1⟩ = some ⟨2024, 9, 30⟩ ∧
    curriculumLetzterTag ⟨2024, 4, 30⟩ = none := by decide

example : vorkenntnisseVerlangbar .ja = .ja ∧ vorkenntnisseVerlangbar .nein = .offen ∧
    vorkenntnisseVerlangbar .offen = .offen := by decide

example : platzregelFehlt true true true = false ∧ platzregelFehlt true false true = true ∧
    platzregelFehlt true true false = true ∧ platzregelFehlt false false false = false := by decide

example : anforderungenModifizieren true .ja .ja = .ja ∧ anforderungenModifizieren true .ja .nein = .nein ∧
    anforderungenModifizieren false .ja .ja = .nein ∧ anforderungenModifizieren true .offen .ja = .offen ∧
    anforderungenModifizieren true .ja .offen = .offen ∧ anforderungenModifizieren false .offen .nein = .nein := by
  decide

example : abgangsbescheinigung ⟨2027, 3, 1⟩ true false true = .ja ∧
    abgangsbescheinigung ⟨2027, 3, 1⟩ true true true = .offen ∧
    abgangsbescheinigung ⟨2027, 3, 1⟩ false false true = .offen ∧
    abgangsbescheinigung ⟨2027, 3, 1⟩ true false false = .offen ∧
    abgangsbescheinigung ⟨2017, 10, 1⟩ true false true = .ja ∧
    abgangsbescheinigung ⟨2017, 9, 30⟩ true false true = .offen := by decide

end AustrianLawLean.UG.Curricula
