import AustrianLawLean.StmkVolksrechteG.LandesEinspruch
import AustrianLawLean.StmkVolksrechteG.GemeindeBefragung

/-!
# Steiermärkisches Volksrechtegesetz, Landesebene: Volksbefragung (§§ 82 bis 108)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 82 `LST40017352`, § 83 `LST40009051`, § 84 `LST40009052`, § 85 `LST40021357`,
§ 86 `LST40009054`, § 87 `LST40009055`, § 88 `LST40009056`, § 89 `LST40009057`, § 90 `LST40009058`, § 91 `LST40009059`,
§ 92 `LST40009060`, § 94 `LST40009062`, § 95 `LST40017346`, § 96 `LST40009064`, § 98 `LST40009066`, § 107 `LST40009075`,
§ 108 `LST40009076`, § 190 `LST40009153`.

Wortlaut (Auszug):

* § 82 Abs 1: „Volksbefragungen dienen der Erforschung des Willens der Landesbürger hinsichtlich künftiger, das Land betreffende politische
  Entscheidungen, Planungen und Gegenstände der Gesetzgebung sowie Fragen der Vollziehung aus dem selbständigen Wirkungsbereich des Landes.“
* § 82 Abs 3: „Volksbefragungen über konkrete Personalfragen, Wahlen und Entscheidungen, die bestimmte Personen betreffen, sind
  ausgeschlossen.“
* § 82 Abs 4 lit a: „von mindestens 17.000 der für die Wahl zum Landtag Stimmberechtigten,“
* § 82 Abs 4 lit d: „von mindestens einem Drittel der Mitglieder des Landtages,“
* § 87 Abs 1: „Von mindestens zehn Gemeinden des Landes kann auf Grund gleichlautender Gemeinderatsbeschlüsse der Antrag an die
  Landesregierung auf Durchführung einer Volksbefragung gerichtet werden.“
* § 89 Abs 1: „Hat die Landesregierung die Zulässigkeit des Antrages festgestellt, können die anderen als die antragstellenden Gemeinden
  innerhalb von sechs Monaten nach der Entscheidung den Antrag durch Gemeinderatsbeschlüsse unterstützen.“
* § 89 Abs 3: „Der Gemeinderatsbeschluß einer antragstellenden Gemeinde gemäß § 87 zählt als Unterstützung gemäß Abs. 1.“
* § 89 Abs 4: „Sobald der Antrag hinreichend (§ 82 Abs. 4 lit. f) unterstützt ist, jedenfalls aber nach sechs Monaten, hat die
  Landesregierung festzustellen, ob eine Volksbefragung durchzuführen ist.“
* § 92 Abs 1: „Der Tag der Volksbefragung muß ein Sonntag oder ein gesetzlicher Feiertag innerhalb von drei Monaten nach Kundmachung der
  Verordnung (§ 90) sein.“
* § 95 Abs 2: „Die Stimmlisten sind spätestens am 21. Tag nach Kundmachung der Verordnung über die Durchführung der Volksbefragung gemäß
  § 90 in den Gemeinden zehn Tage lang zur öffentlichen Einsichtnahme aufzulegen.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Laut RIS gilt § 82 in dieser Form seit 1. Jänner 2015 (Abs 4 lit f nennt seither 50
Gemeinden laut LGBl. Nr. 98/2014), § 84 seit 14. Oktober 2005, § 85 seit 1. September 2017, § 95 seit 5. September 2014, § 90, § 94 und § 190 seit 14. Oktober 2005 (§ 195 Abs 5), die übrigen hier modellierten seit 1. Jänner
1987. Die mit `…Ab` gekennzeichneten Funktionen geben vor dem
Datum `none`; die übrigen rechnen nach der heutigen Fassung. Verglichen: § 82 Abs 4 lit f verlangte bis 31. Dezember 2014 80 Gemeinden
(`LST40009050`).

## Lesarten

* **Schwellen:** „mindestens 20 v.H. oder 10.000“ (§ 82 Abs 4 lit b, § 84 Abs 2): die kleinere Zahl genügt (`bezirkSchwelle`). ‚Ein Drittel
  der Mitglieder des Landtages“: die Mitgliederzahl ist Eingabe (`3·verlangende ≥ Mitglieder`).
* **‚künftige‘ (§ 82 Abs 1):** Ob das Wort auch die Fragen der Vollziehung erfasst, ist am Satzbau nicht sicher; ist der Gegenstand nicht
  künftig, ist das Ergebnis bei einer Vollziehungsfrage `offen`, sonst `nein`. Für die Gemeinde hat das Landesverwaltungsgericht
  Steiermark beides als künftig verlangt (LVwG 41.18-3300/2016, ECLI:AT:LVWGST:2017:LVwG.41.18.3300.2016, zu § 155 Abs 1); das ist
  hier **Analogie** und entscheidet nichts.
* **Mehrere Fragen (§ 83 Abs 2):** „Eine Gliederung der Frage in mehrere Unterfragen ist zulässig“; ob zwei selbständige Fragen in einem
  Antrag stehen dürfen, sagt der Text nicht (die Rechtsprechung zu § 156 Abs 2 betrifft die Gemeinde und wird nicht übertragen).
* **Fristen:** wie im Modul `Volksrechte` (§ 190). Die sechs Monate des § 89 Abs 1 werden mit `Datum.plusMonate` und `fristende`
  gerechnet; berührt die Frist das Frühjahr 2020 (auch wenn sie es nur durchläuft), ist nach dem rechnerischen Ende `offen`.
* **Unterstützung nach § 89:** Gezählt werden verschiedene Gemeinden; ein Beschluss der antragstellenden Gemeinden zählt mit (Abs 3).
  Die Landesregierung stellt fest, sobald 50 Gemeinden unterstützen oder die sechs Monate abgelaufen sind.
* **Auflage (§ 91) und Blätter (§ 96 Abs 3):** Rückwärtsfristen (`spaetestensVor`); fällt der letzte Tag auf einen freien Tag, bleibt zwischen dem Werktag davor
  und dem danach `offen` (§ 190 verweist auf § 33 AVG, der nur das Ende einer laufenden Frist vorwärts verschiebt).
* **Gemeinde und Land bei der Auflage:** `auflageVorTagRechtzeitig` (§ 138, § 160) rechnet ohne Verschiebung und sagt dort `false`, wo
  `befragungsAuflageBeginn` bei freiem letzten Tag `offen` lässt.
* **§ 98 Abs 2 (mehrere Befragungsblätter):** dieselbe Rechnung wie § 167 Abs 2 für die Gemeinde (`befragungsKuvert`).
* **Tag (§ 92):** gleichlautend mit § 63 für die Volksabstimmung; es gilt `abstimmungstagStmk`, mehrere Befragungen an einem Tag sind
  zulässig (§ 92 Abs 2 Satz 1).

## Rechtsprechung

Abgefragt am 30. Dezember 2026: ‚VolksrechteG Stmk 1986‘ bei Vwgh (Rechtssätze, alle 12 Treffer gesehen) und Lvwg (21 Treffer), am
28. Dezember 2026 bei Vfgh und Justiz (null Treffer).
Die Treffer zur Volksbefragung betreffen die Gemeindeebene (§§ 155 bis 158), keiner §§ 82 bis 108.

## Nicht modelliert

* § 82 Abs 2 (Land oder Bezirk, nur über die Schwellen), § 84 Abs 3 und 4 (Bestätigungen, Bevollmächtigte: wie § 16 Abs 4 und 5),
  § 85 Abs 1, 3 und 4 außer dem Inhalt (Abs 3), § 87 Abs 2 und § 89 Abs 2 (Protokollabschriften), § 88 Abs 2, § 90 Abs 3 (Kundmachung),
  § 83 Abs 3 und § 86 Abs 2 (Adressat, Zustellung), § 84 Abs 2 Satz 1 (Bezeichnung des Bezirks), § 87 Abs 1 Satz 2 (Nennung der
  zustellungsbevollmächtigten Gemeinde), § 97 (Art des Ankreuzens), § 98 Abs 3 (Beilagen, Zusätze),
  § 93, § 99 (Vertrauenspersonen), § 100 (Landtags-Wahlordnung), §§ 101 bis 104 und 106 (Ermittlung, Niederschriften), § 105 (eine Woche,
  der Text nennt keinen Beginn), § 108 Abs 1 und 2, § 109 (Beratung im Landtag; eine Bindung an das Ergebnis ordnet das Gesetz nicht an).
* @nicht-modelliert 20000542/p82/abs2: Land oder Bezirk, ohne eigene Rechtsfolge außer den Schwellen des Abs 4.
* @nicht-modelliert 20000542/p83/abs3: Adressat des Antrags.
* @nicht-modelliert 20000542/p84/abs3: Stimmrechtsbestätigungen, wie § 16 Abs 4.
* @nicht-modelliert 20000542/p84/abs4: Bevollmächtigte, wie § 16 Abs 5 (`bevollmaechtigteBenannt`).
* @nicht-modelliert 20000542/p85/abs1: Form der einzelnen Eintragung.
* @nicht-modelliert 20000542/p85/abs4: kostenlose Formulare.
* @nicht-modelliert 20000542/p86/abs2: Zustellung und Anschlag der Entscheidung.
* @nicht-modelliert 20000542/p87/abs2: Protokollabschriften.
* @nicht-modelliert 20000542/p88/abs2: Mitteilung an die anderen Gemeinden, „unverzüglich“ ohne Zahl.
* @nicht-modelliert 20000542/p89/abs2: Protokollabschriften.
* @nicht-modelliert 20000542/p90/abs1: Anordnung „unverzüglich“ ohne Zahl; die Voraussetzungen stehen in `befragungDurchzufuehren`.
* @nicht-modelliert 20000542/p90/abs3: Kundmachung und Bekanntmachung der Verordnung.
* @nicht-modelliert 20000542/p95/abs3: Verweis auf die Landtags-Wahlordnung 2004.
* @nicht-modelliert 20000542/p96/abs2: Farbe der Blätter und ein Kuvert bei mehreren Befragungen.
* @nicht-modelliert 20000542/p98/abs3: Beilagen und Zusätze bleiben ohne Wirkung.
* @nicht-modelliert 20000542/p108/abs1: Zuständigkeit der Landesregierung und Begründung.
* @nicht-modelliert 20000542/p108/abs2: Richtigstellung eines Ermittlungsfehlers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82 bis 98, 107, 108 Stmk VolksrechteG (Volksbefragung des Landes) | `befragung_land_grenzen`, `stmkvolksrechteg_drittel_genau`, `frage_zulaessig_land_grenze`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Gegenstand (§ 82) und Frage (§ 83) -/

/-- Art des Gegenstands nach § 82 Abs 1. -/
inductive Befragungsgegenstand where
  | entscheidungOderPlanung
  | gesetzgebung
  | vollziehung
  deriving DecidableEq, Repr

/-- § 82 Abs 1 und 3: zulässiger Gegenstand. `betrifftLand` meint bei Entscheidungen, Planungen und Gesetzgebung „das Land betreffend“,
    bei Vollziehung den selbständigen Wirkungsbereich des Landes.
    @key 20000542/p82/abs1
    @key 20000542/p82/abs3 -/
def befragungLandZulaessig (art : Befragungsgegenstand) (kuenftig : Bool) (betrifftLand personenOderWahl : Wertung) : Wertung :=
  let zeit : Wertung := if kuenftig then .ja else if art = .vollziehung then .offen else .nein
  Wertung.und zeit (Wertung.und betrifftLand (Wertung.nicht personenOderWahl))

/-- Eine Personalfrage, Wahl oder Entscheidung über bestimmte Personen ist in jedem Fall ausgeschlossen. -/
theorem befragung_ueber_person_nie (art : Befragungsgegenstand) (k : Bool) (w : Wertung) :
    befragungLandZulaessig art k w .ja = .nein := by
  cases art <;> cases k <;> cases w <;> rfl

example : befragungLandZulaessig .gesetzgebung true .ja .ja = .nein := befragung_ueber_person_nie .gesetzgebung true .ja

/-- § 83 Abs 1 und 2: Antrag mit Gegenstand und Begründung; die Frage möglichst kurz und eindeutig und mit ja oder nein oder durch
    Zustimmung zu einer Möglichkeit beantwortbar.
    @key 20000542/p83/abs1
    @key 20000542/p83/abs2 -/
def frageZulaessigLand (gegenstand begruendung : Bool) (kurzUndEindeutig beantwortbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (gegenstand && begruendung)) (Wertung.und kurzUndEindeutig beantwortbar)

theorem frage_zulaessig_land_grenze :
    frageZulaessigLand true true .ja .ja = .ja ∧ frageZulaessigLand false true .ja .ja = .nein ∧
    frageZulaessigLand true false .ja .ja = .nein ∧ frageZulaessigLand true true .nein .ja = .nein ∧
    frageZulaessigLand true true .ja .nein = .nein ∧ frageZulaessigLand true true .ja .offen = .offen := by decide

/-! ## Wer verlangen kann (§ 82 Abs 4, § 84) -/

/-- § 82 Abs 4: die Verlangenden. -/
inductive Verlangen where
  | landesbuerger (unterschriften : Nat)
  | bezirk (stimmberechtigteImBezirk unterschriften : Nat)
  | landtag
  | drittelLandtag (verlangende mitglieder : Nat)
  | landesregierung
  | gemeinden (zahl : Nat) (gleichlautend : Bool)
  deriving DecidableEq, Repr

/-- § 82 Abs 4: reicht das Verlangen? Unmögliche Zahlen (mehr Unterschriften als Stimmberechtigte, mehr Verlangende als Mitglieder, kein
    Stimmberechtigter, kein Mitglied) geben `none`.
    @key 20000542/p82/abs4
    @key 20000542/p84/abs1
    @key 20000542/p84/abs2 -/
def befragungVerlangtLand : Verlangen → Option Bool
  | .landesbuerger u => some (decide (volksbegehrenSchwelle ≤ u))
  | .bezirk n u => if n = 0 ∨ n < u then none else some (decide (bezirkSchwelle n ≤ u))
  | .landtag => some true
  | .drittelLandtag v m => if m = 0 ∨ m < v then none else some (decide (m ≤ 3 * v))
  | .landesregierung => some true
  | .gemeinden k g => some (g && decide (gemeindenSchwelle ≤ k))

/-- § 82 Abs 4: durchzuführen ist die Befragung, wenn der Gegenstand zulässig ist und das Verlangen reicht. -/
def befragungDurchzufuehren (gegenstandZulaessig : Wertung) (v : Verlangen) : Option Wertung :=
  (befragungVerlangtLand v).map (fun b => Wertung.und gegenstandZulaessig (Wertung.ofBool b))

/-- § 82 Abs 4 lit d: ein Drittel der Mitglieder heißt genau `3 · v ≥ m`. -/
theorem stmkvolksrechteg_drittel_genau (v m : Nat) (hm : 0 < m) (hv : v ≤ m) : befragungVerlangtLand (.drittelLandtag v m) = some true ↔ m ≤ 3 * v := by
  have h : ¬(m = 0 ∨ m < v) := by omega
  simp [befragungVerlangtLand, h]

example : befragungVerlangtLand (.drittelLandtag 16 48) = some true := (stmkvolksrechteg_drittel_genau 16 48 (by omega) (by omega)).2 (by omega)

theorem befragung_land_grenzen :
    befragungVerlangtLand (.landesbuerger 17000) = some true ∧ befragungVerlangtLand (.landesbuerger 16999) = some false ∧
    befragungVerlangtLand (.bezirk 30000 6000) = some true ∧ befragungVerlangtLand (.bezirk 30000 5999) = some false ∧
    befragungVerlangtLand (.bezirk 80000 10000) = some true ∧ befragungVerlangtLand (.bezirk 80000 9999) = some false ∧
    befragungVerlangtLand (.bezirk 0 0) = none ∧ befragungVerlangtLand (.bezirk 5 6) = none ∧
    befragungVerlangtLand .landtag = some true ∧ befragungVerlangtLand .landesregierung = some true ∧
    befragungVerlangtLand (.drittelLandtag 16 48) = some true ∧ befragungVerlangtLand (.drittelLandtag 15 48) = some false ∧
    befragungVerlangtLand (.drittelLandtag 0 0) = none ∧ befragungVerlangtLand (.drittelLandtag 49 48) = none ∧
    befragungVerlangtLand (.gemeinden 50 true) = some true ∧ befragungVerlangtLand (.gemeinden 49 true) = some false ∧
    befragungVerlangtLand (.gemeinden 50 false) = some false ∧
    befragungDurchzufuehren .nein .landtag = some .nein ∧ befragungDurchzufuehren .offen .landtag = some .offen ∧
    befragungDurchzufuehren .ja .landtag = some .ja ∧ befragungDurchzufuehren .ja (.gemeinden 49 true) = some .nein := by decide +kernel

/-! ## Entscheidung über den Antrag (§§ 85 bis 89) -/

/-- § 85 Abs 3: Antragslisten mit Frage, Erklärung und Begründung.
    @key 20000542/p85/abs3 -/
def befragungsListeVollstaendig (frage erklaerung begruendung : Bool) : Bool := frage && erklaerung && begruendung

/-- § 85 Abs 2: Mehrfacheintragungen zählen einmal (entfaltet `unterstuetzungen`, ausgewiesen).
    @key 20000542/p85/abs2 -/
theorem befragungsliste_mehrfach_einmal : unterstuetzungen [3, 3, 3] = 1 := by decide

/-- § 86 Abs 1, § 88 Abs 1: Entscheidung über den Antrag innerhalb von vier Wochen.
    @key 20000542/p86/abs1
    @key 20000542/p88/abs1 -/
theorem befragung_entscheidung_grenze :
    entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- § 86 Abs 3: Nachreichen weiterer Unterstützungen binnen sechs Wochen, wie § 18 Abs 3 (**Analogie** zu § 119 Abs 3).
    @key 20000542/p86/abs3 -/
theorem befragung_nachreichen :
    ergaenzungZulaessig .ja true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = .ja ∧
    ergaenzungZulaessig .ja true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = .nein ∧
    ergaenzungZulaessig .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = .nein := by decide +kernel

/-- § 87 Abs 1: mindestens zehn Gemeinden mit gleichlautenden Gemeinderatsbeschlüssen können den Antrag stellen.
    @key 20000542/p87/abs1 -/
def gemeindeAntragZulaessig (antragstellende : List Nat) (gleichlautend : Bool) : Bool :=
  gleichlautend && decide (10 ≤ antragstellende.eraseDups.length)

/-- § 89 Abs 1 und 3: Zahl der unterstützenden Gemeinden, die antragstellenden zählen mit.
    @key 20000542/p89/abs3 -/
def unterstuetzendeGemeinden (antragstellende weitere : List Nat) : Nat := (antragstellende ++ weitere).eraseDups.length

/-- § 89 Abs 1: ein Unterstützungsbeschluss ist innerhalb von sechs Monaten nach der Entscheidung zu fassen; für Entscheidungen vor
    2000 `offen`. Berührt die Frist das Frühjahr 2020, ist die Antwort nach dem rechnerischen Ende bis zum verlängerten Ende `offen`
    statt `nein`.
    @key 20000542/p89/abs1 -/
def unterstuetzungRechtzeitig (entscheidung beschluss : Datum) : Wertung :=
  if entscheidung.jahr < 2000 then .offen
  else
    let ende := Datum.plusMonate entscheidung 6
    if Datum.lt beschluss entscheidung then .offen
    else mitFruehjahr2020 entscheidung (ende.toTag - entscheidung.toTag)
      (AustrianLawLean.Grundlagen.GrundverkehrFrist.verlaengertAntrag entscheidung ende) beschluss
      (Wertung.ofBool (Datum.le beschluss (fristende ende)))

/-- § 89 Abs 4 mit § 82 Abs 4 lit f: die Landesregierung hat festzustellen, sobald 50 Gemeinden mit gleichlautenden Beschlüssen
    unterstützen, jedenfalls nach sechs Monaten.
    @key 20000542/p89/abs4 -/
def feststellungFaellig (entscheidung heute : Datum) (unterstuetzer : Nat) (gleichlautend : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool (gleichlautend && decide (gemeindenSchwelle ≤ unterstuetzer))) (Wertung.nicht (unterstuetzungRechtzeitig entscheidung heute))

theorem gemeinden_antrag_grenze :
    gemeindeAntragZulaessig (List.range 10) true = true ∧ gemeindeAntragZulaessig (List.range 9) true = false ∧
    gemeindeAntragZulaessig (List.range 10) false = false ∧ gemeindeAntragZulaessig [1, 1, 1, 1, 1, 1, 1, 1, 1, 1] true = false ∧
    unterstuetzendeGemeinden (List.range 10) [0, 1, 20] = 11 ∧ unterstuetzendeGemeinden (List.range 10) [] = 10 := by decide +kernel

theorem stmkvolksrechteg_sechs_monate_grenze :
    unterstuetzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = .ja ∧ unterstuetzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = .nein ∧
    unterstuetzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen ∧ unterstuetzungRechtzeitig ⟨1999, 1, 4⟩ ⟨1999, 2, 1⟩ = .offen ∧
    unterstuetzungRechtzeitig ⟨2019, 10, 1⟩ ⟨2020, 5, 30⟩ = .offen ∧
    unterstuetzungRechtzeitig ⟨2019, 10, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    feststellungFaellig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ 50 true = .ja ∧ feststellungFaellig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ 49 true = .nein ∧
    feststellungFaellig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ 50 false = .nein ∧
    feststellungFaellig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ 49 true = .ja := by decide +kernel

/-! ## Anordnung und Durchführung (§§ 90 bis 98) -/

/-- § 90 Abs 2: Inhalt der Verordnung (Frage, Befragungsgebiet, Tag).
    @key 20000542/p90/abs2 -/
def befragungsVerordnungVollstaendig (frage gebiet tag : Bool) : Bool := frage && gebiet && tag

/-- Rückwärtsfrist: `handlung` spätestens `tage` Tage vor `tag`. Ist dieser letzte Tag kein Werktag, sind die beiden Lesarten (zurück
    auf den Werktag davor, vor auf den danach) offen. -/
def spaetestensVor (tage : Nat) (handlung tag : Datum) : Wertung :=
  if handlung.jahr < 2000 ∨ tag.jahr < 2000 then .offen
  else
    let letzter := Datum.ofTag (tag.toTag - tage)
    if Datum.le (fristende handlung) letzter then .ja
    else if Datum.le handlung (fristende letzter) then .offen
    else .nein

/-- § 91 Satz 1: während der letzten vier Wochen vor dem Tag aufliegen, also Beginn spätestens 28 Tage davor.
    @key 20000542/p91/t1/satz1 -/
def befragungsAuflageBeginn (beginn tag : Datum) : Wertung := spaetestensVor 28 beginn tag

/-- § 91 Satz 2: am Tag selbst in jedem Befragungslokal, wie §§ 138 und 160 für die Gemeinde.
    @key 20000542/p91/t1/satz2 -/
theorem befragung_auflage_grenze :
    befragungsAuflageBeginn ⟨2027, 4, 8⟩ ⟨2027, 5, 6⟩ = .ja ∧ befragungsAuflageBeginn ⟨2027, 4, 9⟩ ⟨2027, 5, 6⟩ = .nein ∧
    befragungsAuflageBeginn ⟨2027, 3, 5⟩ ⟨2027, 4, 4⟩ = .ja ∧ befragungsAuflageBeginn ⟨2027, 3, 8⟩ ⟨2027, 4, 4⟩ = .offen ∧
    befragungsAuflageBeginn ⟨2027, 3, 9⟩ ⟨2027, 4, 4⟩ = .nein ∧
    lokaleErfuellt 12 12 = some true ∧ lokaleErfuellt 12 11 = some false := by decide +kernel

/-- § 92: Sonntag oder Feiertag innerhalb von drei Monaten, kein Wahltag (wie § 63).
    @key 20000542/p92/abs1
    @key 20000542/p92/abs2 -/
theorem befragungstag_land_grenze :
    abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .nein = .ja ∧ abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 11⟩ .offen .nein = .nein ∧
    abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .ja = .nein ∧ abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ .nein .nein = .nein := by
  decide +kernel

/-- § 94: stimmberechtigt für die Wahl zum Landtag am Tag; bei einer Bezirksbefragung Hauptwohnsitz im Bezirk; nur einmal. Die
    Stimmlisten erfassen den Stand am Tag der Anordnung (§ 95 Abs 1); wer am Tag stimmberechtigt ist, aber in keiner Liste steht: `offen`.
    @key 20000542/p94/abs1
    @key 20000542/p94/abs2
    @key 20000542/p95/abs1 -/
def befragungsStimmrecht (stimmberechtigtAmTag inStimmliste : Wertung)
    (bezirksbefragung hauptwohnsitzImBezirk schonTeilgenommen : Bool) : Wertung :=
  Wertung.und (Wertung.und stimmberechtigtAmTag (Wertung.oder inStimmliste .offen))
    (Wertung.ofBool (!schonTeilgenommen && (!bezirksbefragung || hauptwohnsitzImBezirk)))

/-- § 95 Abs 2: spätestens am 21. Tag nach der Kundmachung, zehn Tage lang.
    @key 20000542/p95/abs2 -/
def stimmlistenAuflage (kundmachung beginn : Datum) (tage : Nat) : Wertung :=
  Wertung.und (auflageRechtzeitig kundmachung beginn) (Wertung.ofBool (decide (10 ≤ tage)))

/-- § 96 Abs 1 lit a bis c: Bezeichnung mit Gebiet und Tag, die Frage, und die Kreise für Ja/Nein oder für jede Möglichkeit.
    @key 20000542/p96/abs1 -/
def blattVollstaendig (bezeichnung gebiet tag frage kreise : Bool) : Bool := bezeichnung && gebiet && tag && frage && kreise

/-- § 96 Abs 3: die Blätter sind den Befragungsbehörden spätestens eine Woche vor dem Tag zur Verfügung zu stellen.
    @key 20000542/p96/abs3 -/
def blaetterRechtzeitig (lieferung tag : Datum) : Wertung := spaetestensVor 7 lieferung tag

/-- § 98 Abs 1 und 2: ein Kuvert mit mehreren Blättern zählt nach derselben Rechnung wie in der Gemeinde.
    @key 20000542/p98/abs1
    @key 20000542/p98/abs2 -/
theorem befragungsblaetter_land_grenze :
    befragungsKuvert [some 1, some 1] = .gueltig 1 ∧ befragungsKuvert [some 1, some 2] = .ungueltig ∧
    befragungsKuvert [some 2, none] = .gueltig 2 ∧ befragungsKuvert [none] = .ungueltig := by decide

theorem durchfuehrung_grenzen :
    befragungsVerordnungVollstaendig true true true = true ∧ befragungsVerordnungVollstaendig false true true = false ∧
    befragungsVerordnungVollstaendig true false true = false ∧ befragungsVerordnungVollstaendig true true false = false ∧
    befragungsStimmrecht .ja .ja true false false = .nein ∧ befragungsStimmrecht .ja .ja true true false = .ja ∧
    befragungsStimmrecht .ja .ja false false false = .ja ∧ befragungsStimmrecht .ja .ja false false true = .nein ∧
    befragungsStimmrecht .ja .nein false false false = .offen ∧ befragungsStimmrecht .nein .ja false true false = .nein ∧
    befragungsStimmrecht .offen .ja false true false = .offen ∧
    stimmlistenAuflage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 10 = .ja ∧ stimmlistenAuflage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 9 = .nein ∧
    stimmlistenAuflage ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 10 = .nein ∧
    blattVollstaendig true true true true true = true ∧ blattVollstaendig false true true true true = false ∧
    blattVollstaendig true false true true true = false ∧ blattVollstaendig true true false true true = false ∧
    blattVollstaendig true true true false true = false ∧ blattVollstaendig true true true true false = false ∧
    befragungsListeVollstaendig true true true = true ∧ befragungsListeVollstaendig false true true = false ∧
    befragungsListeVollstaendig true false true = false ∧ befragungsListeVollstaendig true true false = false ∧
    blaetterRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 5, 6⟩ = .ja ∧ blaetterRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 5, 6⟩ = .nein ∧
    blaetterRechtzeitig ⟨2027, 3, 25⟩ ⟨2027, 4, 4⟩ = .ja ∧ blaetterRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 4, 4⟩ = .offen ∧
    blaetterRechtzeitig ⟨2027, 3, 30⟩ ⟨2027, 4, 4⟩ = .offen ∧ blaetterRechtzeitig ⟨2027, 3, 31⟩ ⟨2027, 4, 4⟩ = .nein ∧
    blaetterRechtzeitig ⟨1999, 3, 1⟩ ⟨2027, 4, 4⟩ = .offen := by
  decide +kernel

/-! ## Einspruch (§§ 107, 108) -/

/-- § 107 Abs 2: 200 Stimmberechtigte; dazu der Zustellungsbevollmächtigte (Antrag von Landesbürgern), der Landtag (sein Beschluss), das
    Drittel (Antrag des Drittels) oder die zustellungsbevollmächtigte Gemeinde (Antrag von Gemeinden).
    @key 20000542/p107/abs2 -/
def einspruchBefragungLegitimiert : Einsprecher → Grundlage → Bool
  | .drittelLandtag, .drittelLandtag => true
  | .drittelLandtag, _ => false
  | wer, g => einspruchAbstimmungLegitimiert wer g

/-- § 107 Abs 1 und 2: Einspruch gegen das Ergebnis einer Volksbefragung.
    @key 20000542/p107/abs1 -/
def einspruchBefragung (wer : Einsprecher) (g : Grundlage) (verlautbarung einspruch : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (einspruchBefragungLegitimiert wer g)) (einspruchFrist verlautbarung einspruch)

/-- Die Befragung gibt gegenüber der Abstimmung (§ 79) genau ein Recht mehr: das des Drittels nach seinem eigenen Antrag. -/
theorem befragung_gegen_abstimmung (wer : Einsprecher) (g : Grundlage) :
    einspruchBefragungLegitimiert wer g = (einspruchAbstimmungLegitimiert wer g || decide (wer = .drittelLandtag ∧ g = .drittelLandtag)) := by
  cases wer <;> cases g <;> simp [einspruchBefragungLegitimiert, einspruchAbstimmungLegitimiert]

example : einspruchBefragungLegitimiert .drittelLandtag .drittelLandtag = true := by rw [befragung_gegen_abstimmung]; decide

theorem einspruch_befragung_grenzen :
    einspruchBefragung (.stimmberechtigte 200) .landesregierung ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchBefragung (.stimmberechtigte 199) .landesregierung ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchBefragung .drittelLandtag .drittelLandtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchBefragung .drittelLandtag .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchBefragung .landtag .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    einspruchBefragung .bevollmaechtigter .landesbuerger ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel

/-- § 108 Abs 3: aufgehoben wird nur, soweit die Rechtswidrigkeit auf das Ergebnis Einfluss haben konnte.
    @key 20000542/p108/abs3 -/
theorem befragung_aufhebung_nur_mit_einfluss : verfahrenAufzuheben .ja .nein = .nein ∧ verfahrenAufzuheben .ja .ja = .ja := by decide

/-! ## Fassungsgrenzen -/

/-- § 82 Abs 4 in der Fassung seit 1. Jänner 2015. -/
def befragungVerlangtLandAb (stichtag : Datum) (v : Verlangen) : Option Bool :=
  (mitFassung ⟨2015, 1, 1⟩ stichtag (befragungVerlangtLand v)).join

theorem befragung_land_fassung_grenze :
    befragungVerlangtLandAb ⟨2014, 12, 31⟩ (.gemeinden 50 true) = none ∧ befragungVerlangtLandAb ⟨2015, 1, 1⟩ (.gemeinden 50 true) = some true := by
  decide +kernel

end AustrianLawLean.StmkVolksrechteG
