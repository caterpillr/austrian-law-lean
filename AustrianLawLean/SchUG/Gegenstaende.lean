import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Pflichtgegenstände, Freigegenstände, Förderunterricht, Nachmittagsbetreuung (§§ 11, 12, 12a SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 11 (`NOR40275502`), § 12 (`NOR40275504`), § 12a (`NOR40130084`).

* **Wahl zwischen Pflichtgegenständen**, etwa zwischen zwei Fremdsprachen: bei der Aufnahme oder zu Beginn des zweiten Semesters davor, in einer Frist von drei Tagen bis einer Woche. Wer nicht wählt, bekommt einen Gegenstand zugewiesen.
* **Befreiung vom Turnen oder einem anderen Pflichtgegenstand:** wenn die Teilnahme aus gesundheitlichen Gründen nicht möglich ist. Die Schule kann im Zweifel ein ärztliches Zeugnis verlangen.
* **Freigegenstände** sind freiwillig, die Anmeldung gilt für ein Jahr.
* **Förderunterricht** ist an Volksschulen, Mittelschulen, Polytechnischen Schulen und Berufsschulen Pflicht, wenn die Lehrkraft den Bedarf feststellt.
* **Nachmittagsbetreuung abmelden:** nur zum Ende des ersten Semesters und spätestens drei Wochen davor. Sonst braucht es besonders berücksichtigungswürdige Gründe.
* **Pflichtpraktikum:** Es entfällt, wenn Sie glaubhaft machen, dass es keinen Platz gab. In der Höheren Lehranstalt für Pflege und Sozialbetreuung entfällt es nicht.

Die Sommerschule bei Deutschförderung rechnet `SchUG.AusserordentlicheAufnahme`.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Zu § 11 beim VwGH 12 Treffer, beim VfGH 0, beim BVwG 6; zu §§ 12 und 12a: überall 0.

* **VwGH 93/18/0054, 27. 5. 1993** (`ECLI:AT:VWGH:1993:1993180054.X03`): Pflichtpraktika Jugendlicher sind »"sonstige Ausbildungsverhältnisse"«. Für sie gilt das Kinder- und Jugendlichen-Beschäftigungsgesetz.
* **VwGH 90/10/0217, 28. 1. 1991** (`ECLI:AT:VWGH:1991:1990100217.X01`): Nach der damaligen Fassung entschied die Schulbehörde über die Befreiung nach § 11 Abs 7. Heute entscheidet der Schulleiter.

## Zweifel

* **Drei Wochen vor Semesterende (§ 12a Abs 2):** Das Modell zählt 21 Tage vom letzten Tag des Semesters zurück. Dieser Tag selbst ist noch rechtzeitig.
* **Religionsunterricht:** Die Abmeldung regelt nicht das SchUG, sondern das Religionsunterrichtsgesetz. Sie ist hier nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10009600/p11/abs1/satz5: Wahl und Orientierungsphase an der Polytechnischen Schule.
* @nicht-modelliert 10009600/p11/abs1/satz6: Schwerpunktphase an der Polytechnischen Schule.
* @nicht-modelliert 10009600/p11/abs2: Wahl unter den übrigen Gegenständen, wenn der gewünschte nicht geführt wird.
* @nicht-modelliert 10009600/p11/abs3a: Wahlpflichtgegenstände der Oberstufe.
* @nicht-modelliert 10009600/p11/abs4: Dieselben Regeln für Fremdsprachen und Instrumente.
* @nicht-modelliert 10009600/p11/abs6b: Unterricht in anderen Klassen oder Stufen zur Begabungsförderung.
* @nicht-modelliert 10009600/p11/abs7/satz2: Verordnung der Bildungsdirektion.
* @nicht-modelliert 10009600/p12/abs2: Freigegenstand anstelle eines Pflichtgegenstandes.
* @nicht-modelliert 10009600/p12/abs7/satz2: Für welchen Kurs die Anmeldung zum Förderunterricht gilt.
* @nicht-modelliert 10009600/p12/abs8a: Gilt auch für nicht schulpflichtige außerordentliche Schüler.
* @nicht-modelliert 10009600/p12/abs9: Weniger Förderunterricht, wenn das Kind sonst überlastet ist.
* @nicht-modelliert 10009600/p12/abs10: Anmeldung zur Sommerschule.
* @nicht-modelliert 10009600/p12/abs11: Inhalt der Sommerschule.
* @nicht-modelliert 10009600/p12/abs12: Ältere Schüler helfen in der Sommerschule.
* @nicht-modelliert 10009600/p12a/abs3: Rücksicht auf verschiedene Schularten in der Betreuung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11, 12, 12a SchUG: Wahl und Befreiung bei Pflichtgegenständen, Praktikum, Freigegenstände, Förderunterricht, Nachmittagsbetreuung | `befreiung_gesundheit`, `praktikum_entfaellt`, `foerderunterricht_pflicht`, `betreuung_abmelden`

namespace AustrianLawLean.SchUG.Gegenstaende

open Grundlagen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Wahl eines Pflichtgegenstandes (§ 11 Abs 1 bis 5) -/

/-- §§ 11 Abs 1, 12 Abs 1 und 12a Abs 1: Ist die Frist, die der Schulleiter für Wahl oder Anmeldung setzt, lang genug und nicht zu lang?
    * @key 10009600/p11/abs1/satz2 -/
def fristZulaessig (tage : Nat) : Bool := decide (3 ≤ tage ∧ tage ≤ 7)

/-- Wie ein Schüler zu seinem Pflichtgegenstand kommt. -/
inductive Zuordnung where
  | gewaehlt | zugewiesen
  /-- Der Schulleiter muss den Schüler zuerst anhören. -/
  | anhoerungFehlt
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Was gilt, wenn zwischen Pflichtgegenständen zu wählen ist?
    * @key 10009600/p11/abs1/satz1
    * @key 10009600/p11/abs1/satz3
    * @key 10009600/p11/abs1/satz4 -/
def zuordnung (rechtzeitigGewaehlt angehoert : Bool) : Zuordnung := if rechtzeitigGewaehlt then .gewaehlt else if angehoert then .zugewiesen else .anhoerungFehlt

/-- § 11 Abs 3: Kann der Schulleiter einen späteren Wechsel bewilligen? Er muss nicht, das Ergebnis ist deshalb nie `ja`.
    * @key 10009600/p11/abs3 -/
def wechselBewilligen (ansuchen : Bool) (positiverAbschlussZuErwarten : Wertung) : Wertung := und (ofBool ansuchen) (und positiverAbschlussZuErwarten offen)

/-- § 11 Abs 5: Was gilt, wenn die neue Schule die bisherige Fremdsprache oder den bisherigen Gegenstand nicht führt? -/
inductive NachSchulwechsel where
  | weiterfuehren | wechselnUndNachholen
  deriving DecidableEq, Repr

/-- § 11 Abs 5. `freigegenstandOderExternistenpruefung`: Der Schüler besucht dafür einen Freigegenstand oder legt Externistenprüfungen ab.
    * @key 10009600/p11/abs5/satz1
    * @key 10009600/p11/abs5/satz2 -/
def nachSchulwechsel (freigegenstandOderExternistenpruefung : Bool) : NachSchulwechsel :=
  if freigegenstandOderExternistenpruefung then .weiterfuehren else .wechselnUndNachholen

/-- § 11 Abs 5: Ist der Lehrstoff rechtzeitig nachgeholt? Für jede versäumte Schulstufe höchstens ein halbes Unterrichtsjahr.
    * @key 10009600/p11/abs5/satz3 -/
def rechtzeitigNachgeholt (versaeumteSchulstufen halbeUnterrichtsjahre : Nat) : Bool := decide (halbeUnterrichtsjahre ≤ versaeumteSchulstufen)

/-! ### Befreiung (§ 11 Abs 6 bis 8) -/

/-- Warum jemand von einem Pflichtgegenstand befreit werden will. -/
inductive Befreiungsgrund where
  /-- Die Teilnahme ist aus gesundheitlichen Gründen nicht möglich. -/
  | gesundheit (unmoeglich : Wertung)
  /-- Ein Zeugnis zeigt, dass das Bildungsziel schon auf höherer Stufe erreicht ist. -/
  | schonHoeherwertig (nachgewiesen : Bool)
  /-- Wechsel der Schulart: Derselbe Gegenstand wurde schon mit Erfolg besucht. -/
  | uebertritt (nachgewiesen : Bool)
  /-- Lehrabschlussprüfung und berufsbildende mittlere oder höhere Schule: nur für den praktischen Unterricht in den Werkstätten. -/
  | lehrabschluss (lehrstoffNachgewiesen : Bool)
  deriving DecidableEq, Repr

/-- § 11 Abs 6 bis 8: Muss die Schule befreien? Aus gesundheitlichen Gründen auch ohne Antrag. In der Berufsschule gilt für die Gesundheit das Schulpflichtgesetz (§ 23), das Ergebnis ist hier dann `offen`.
    * @key 10009600/p11/abs6/satz1
    * @key 10009600/p11/abs6a
    * @key 10009600/p11/abs7/satz1
    * @key 10009600/p11/abs7/satz3
    * @key 10009600/p11/abs8 -/
def befreiung (g : Befreiungsgrund) (berufsschule antrag : Bool) : Wertung :=
  match g with
  | .gesundheit unmoeglich => if berufsschule then offen else unmoeglich
  | .schonHoeherwertig n | .uebertritt n | .lehrabschluss n => ofBool (antrag && n)

/-- § 11 Abs 6: Darf die Schule ein ärztliches Zeugnis verlangen? Nur im Zweifel, also wenn offen ist, ob die Teilnahme unmöglich ist.
    * @key 10009600/p11/abs6/satz2 -/
def attestVerlangen (unmoeglich : Wertung) : Bool := unmoeglich == offen

/-! ### Pflichtpraktikum (§ 11 Abs 9 und 10) -/

/-- Was für das Pflichtpraktikum gilt. -/
inductive Praktikum where
  | erledigt
  /-- In der schulfreien Zeit des folgenden Schuljahres, jedenfalls vor Abschluss der letzten Schulstufe. -/
  | nachholen
  | entfaellt
  /-- Der Schüler hat es selbst verschuldet. Der Text regelt dafür nur, dass es vor Abschluss der letzten Schulstufe zurückzulegen ist. -/
  | vorAbschlussDerLetztenStufe
  deriving DecidableEq, Repr

/-- § 11 Abs 9 und 10. `keinPlatzGlaubhaft`: Der Schüler macht glaubhaft, dass es keine Praxismöglichkeit gab. `verhinderungNachgewiesen`: Er weist nach, dass er unvorhersehbar oder unabwendbar verhindert war. `pflegeHla`: Höhere Lehranstalt für Pflege und Sozialbetreuung.
    * @key 10009600/p11/abs9/satz1
    * @key 10009600/p11/abs9/satz2
    * @key 10009600/p11/abs9/satz3
    * @key 10009600/p11/abs10/satz1
    * @key 10009600/p11/abs10/satz2 -/
def praktikum (zurueckgelegt keinPlatzGlaubhaft verhinderungNachgewiesen pflegeHla eigenesVerschulden : Bool) : Praktikum :=
  if zurueckgelegt then .erledigt
  else if (keinPlatzGlaubhaft || verhinderungNachgewiesen) && !pflegeHla then .entfaellt
  else if eigenesVerschulden then .vorAbschlussDerLetztenStufe else .nachholen

/-! ### Freigegenstände und Förderunterricht (§ 12) -/

/-- § 12 Abs 1: Kann man sich zu einem Freigegenstand anmelden? Nach der Frist nur, wenn deshalb keine Gruppe geteilt werden muss. Die Anmeldung gilt nur für das nächste Unterrichtsjahr.
    * @key 10009600/p12/abs1/satz1
    * @key 10009600/p12/abs1/satz2 -/
def freigegenstandAnmelden (fristgerecht teilungNoetig : Bool) : Bool := fristgerecht || !teilungNoetig

/-- § 12 Abs 4 und 5: Darf man im nächsten Jahr die höhere Stufe des Freigegenstandes besuchen? Nach „Nicht genügend“ oder ohne Note nur wiederholen.
    * @key 10009600/p12/abs4
    * @key 10009600/p12/abs5 -/
def freigegenstandHoehereStufe (positivBeurteilt religionAnBerufsschule : Bool) : Bool := positivBeurteilt || religionAnBerufsschule

/-- Schulart, soweit sie für den Förderunterricht zählt. -/
inductive Schulart where
  | volksschule | mittelschule | polytechnische | berufsschule | andere
  deriving DecidableEq, Repr

/-- § 12 Abs 6: Muss das Kind in den Förderunterricht?
    * @key 10009600/p12/abs6 -/
def foerderunterrichtPflicht (a : Schulart) (bedarfFestgestellt : Bool) : Bool := bedarfFestgestellt && a != .andere

/-- § 12 Abs 7: Kann man sich freiwillig anmelden?
    * @key 10009600/p12/abs7/satz1 -/
def foerderunterrichtAnmelden (a : Schulart) (bedarfFestgestellt : Bool) : Bool := !foerderunterrichtPflicht a bedarfFestgestellt

/-- § 12 Abs 8: Kann man sich vom freiwilligen Förderunterricht abmelden? Ist die Förderung nach Feststellung der Lehrkraft noch nötig, muss der Schulleiter zustimmen.
    * @key 10009600/p12/abs8/satz1
    * @key 10009600/p12/abs8/satz2 -/
def foerderunterrichtAbmelden (nochNoetig schulleiterStimmtZu : Bool) : Bool := !nochNoetig || schulleiterStimmtZu

/-! ### Nachmittagsbetreuung (§ 12a) -/

/-- Ganztägige Schulform. -/
inductive Betreuungsform where
  /-- Unterricht am Vormittag, Betreuung danach. -/
  | getrennt
  /-- Unterricht und Betreuung wechseln über den Tag. -/
  | verschraenkt
  deriving DecidableEq, Repr

/-- § 12a Abs 1: Kann man einzelne Tage der Woche wählen?
    * @key 10009600/p12a/abs1/satz1
    * @key 10009600/p12a/abs1/satz2
    * @key 10009600/p12a/abs1/z1/satz1
    * @key 10009600/p12a/abs1/z1/litb
    * @key 10009600/p12a/abs1/z2/satz1
    * @key 10009600/p12a/abs1/z2/litb -/
def Betreuungsform.einzelneTage : Betreuungsform → Bool
  | .getrennt => true
  | .verschraenkt => false

/-- § 12a Abs 1: Muss man jedes Jahr neu anmelden? Bei der verschränkten Form gilt die Anmeldung für die ganze Zeit an der Schule.
    * @key 10009600/p12a/abs1/z1/litc
    * @key 10009600/p12a/abs1/z2/litc -/
def Betreuungsform.jaehrlichAnmelden : Betreuungsform → Bool
  | .getrennt => true
  | .verschraenkt => false

/-- § 12a Abs 1: Ist die Anmeldung zulässig? Nach der Frist nur, wenn keine zusätzliche Gruppe nötig wird.
    * @key 10009600/p12a/abs1/z1/lita
    * @key 10009600/p12a/abs1/z2/lita -/
def betreuungAnmelden (fristgerecht zusaetzlicheGruppeNoetig : Bool) : Bool := fristgerecht || !zusaetzlicheGruppeNoetig

/-- § 12a Abs 2: Letzter Tag, um sich zum Ende des ersten Semesters abzumelden: drei Wochen vor dessen letztem Tag. -/
def abmeldenBis (letzterTagErstesSemester : Datum) : Datum := Datum.ofTag (letzterTagErstesSemester.toTag - 21)

/-- § 12a Abs 2: Kann man das Kind während des Unterrichtsjahres von der Betreuung abmelden?
    * @key 10009600/p12a/abs2/satz1
    * @key 10009600/p12a/abs2/satz2 -/
def betreuungAbmelden (zumEndeDesErstenSemesters : Bool) (letzterTagErstesSemester abmeldung : Datum) (besondereGruende : Wertung) : Wertung :=
  oder (ofBool (zumEndeDesErstenSemesters && Datum.le abmeldung (abmeldenBis letzterTagErstesSemester))) besondereGruende

/-- § 12a Abs 2: Muss man dafür die Schule wechseln? Ja, wenn es dort keine Klasse ohne Betreuung oder ohne verschränkte Form gibt.
    * @key 10009600/p12a/abs2/satz3 -/
def nurAbmeldungVonDerSchule (klasseOhneBetreuungVorhanden : Bool) : Bool := !klasseOhneBetreuungVorhanden

/-! ### Sätze -/

/-- Die Frist dauert mindestens drei Tage und höchstens eine Woche. Wer nicht wählt, bekommt nach Anhörung einen Gegenstand zugewiesen. -/
theorem gegenstand_wahl :
    [2, 3, 7, 8].map fristZulaessig = [false, true, true, false] ∧ zuordnung true false = .gewaehlt ∧ zuordnung false true = .zugewiesen ∧ zuordnung false false = .anhoerungFehlt ∧
    wechselBewilligen true ja = offen ∧ wechselBewilligen true nein = nein ∧ wechselBewilligen false ja = nein := by
  decide

/-- Führt die neue Schule die Fremdsprache nicht, kann man sie weiterführen oder wechseln und nachholen: bei zwei versäumten Schulstufen höchstens ein Unterrichtsjahr. -/
theorem gegenstand_schulwechsel : nachSchulwechsel true = .weiterfuehren ∧ nachSchulwechsel false = .wechselnUndNachholen ∧ rechtzeitigNachgeholt 2 2 = true ∧ rechtzeitigNachgeholt 2 3 = false := by decide

/-- Aus gesundheitlichen Gründen ist auch ohne Antrag zu befreien, in den anderen Fällen nur auf Antrag. -/
theorem befreiung_gesundheit :
    befreiung (.gesundheit ja) false false = ja ∧ befreiung (.gesundheit nein) false true = nein ∧ befreiung (.gesundheit ja) true true = offen ∧
    [Befreiungsgrund.schonHoeherwertig true, .uebertritt true, .lehrabschluss true].map (befreiung · false true) = [ja, ja, ja] ∧
    [Befreiungsgrund.schonHoeherwertig true, .uebertritt true, .lehrabschluss true].map (befreiung · false false) = [nein, nein, nein] ∧
    befreiung (.schonHoeherwertig false) false true = nein ∧ [ja, nein, offen].map attestVerlangen = [false, false, true] := by
  decide

/-- Befund: Wer glaubhaft keinen Praktikumsplatz fand, muss das Pflichtpraktikum nicht nachholen. In der Pflege-Lehranstalt gilt das nicht. -/
theorem praktikum_entfaellt :
    praktikum false true false false false = .entfaellt ∧ praktikum false false true false false = .entfaellt ∧ praktikum false true false true false = .nachholen ∧
    praktikum false false false false false = .nachholen ∧ praktikum false false false false true = .vorAbschlussDerLetztenStufe ∧ praktikum true false false false false = .erledigt := by
  decide

/-- Freigegenstände sind freiwillig. Nach einem „Nicht genügend“ kann man sie nur wiederholen, außer Religion an der Berufsschule. -/
theorem freigegenstand :
    freigegenstandAnmelden true true = true ∧ freigegenstandAnmelden false true = false ∧ freigegenstandAnmelden false false = true ∧
    freigegenstandHoehereStufe false false = false ∧ freigegenstandHoehereStufe false true = true ∧ freigegenstandHoehereStufe true false = true := by
  decide

/-- Befund: An der AHS ist Förderunterricht nie Pflicht, an der Mittelschule schon, wenn die Lehrkraft den Bedarf feststellt. -/
theorem foerderunterricht_pflicht :
    [Schulart.volksschule, .mittelschule, .polytechnische, .berufsschule, .andere].map (foerderunterrichtPflicht · true) = [true, true, true, true, false] ∧ foerderunterrichtPflicht .volksschule false = false ∧
    foerderunterrichtAnmelden .andere true = true ∧ foerderunterrichtAnmelden .volksschule true = false ∧
    foerderunterrichtAbmelden false false = true ∧ foerderunterrichtAbmelden true false = false ∧ foerderunterrichtAbmelden true true = true := by
  decide

/-- Bei getrennter Betreuung wählt man die Tage und meldet jedes Jahr neu an. Bei der verschränkten Form geht beides nicht. -/
theorem betreuung_formen :
    [Betreuungsform.getrennt, .verschraenkt].map (·.einzelneTage) = [true, false] ∧ [Betreuungsform.getrennt, .verschraenkt].map (·.jaehrlichAnmelden) = [true, false] ∧
    betreuungAnmelden true true = true ∧ betreuungAnmelden false true = false ∧ betreuungAnmelden false false = true := by
  decide

/-- Endet das erste Semester am 5. Februar 2027, ist der 15. Jänner der letzte Tag zum Abmelden. Danach braucht es besondere Gründe. -/
theorem betreuung_abmelden :
    abmeldenBis ⟨2027, 2, 5⟩ = ⟨2027, 1, 15⟩ ∧ betreuungAbmelden true ⟨2027, 2, 5⟩ ⟨2027, 1, 15⟩ nein = ja ∧ betreuungAbmelden true ⟨2027, 2, 5⟩ ⟨2027, 1, 16⟩ nein = nein ∧
    betreuungAbmelden true ⟨2027, 2, 5⟩ ⟨2027, 1, 16⟩ ja = ja ∧ betreuungAbmelden false ⟨2027, 2, 5⟩ ⟨2026, 11, 2⟩ nein = nein ∧ nurAbmeldungVonDerSchule false = true ∧ nurAbmeldungVonDerSchule true = false := by
  decide +kernel

end AustrianLawLean.SchUG.Gegenstaende
