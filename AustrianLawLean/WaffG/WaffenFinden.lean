import AustrianLawLean.WaffG.AusnahmenVomWaffengesetz
import AustrianLawLean.Grundlagen.Fristende

/-!
# Waffen finden und unbrauchbar machen (§§ 42, 42a, 42b WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 42 (`NOR40271924`) in Kraft ab 28. April 2026. § 42a (`NOR40211503`), § 42b (`NOR40211504`) in Kraft ab 1. Jänner 2019.

* **Schusswaffe oder verbotene Waffe gefunden:** sofort der Polizei anzeigen und abliefern, spätestens binnen zwei Tagen. So lange darf man sie ohne Bewilligung haben.
* **Kriegsmaterial gesehen,** etwa eine Granate: nicht angreifen, sofort der Polizei oder dem Bundesheer melden.
* **Meldet sich ein Jahr lang niemand,** bekommt der Finder die Waffe, wenn er sie haben darf. Sonst wird sie verkauft, und er bekommt den Erlös.
* **Unbrauchbar machen:** Als deaktiviert gilt eine Schusswaffe in der Regel erst, wenn alle wesentlichen Teile endgültig unbrauchbar sind und ein ermächtigter Betrieb sie gekennzeichnet hat.

Die allgemeinen Regeln über Fundsachen stehen in `ABGB.Fund`, das Fundamt in `SPG.Fundamt`.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 42, 42a und 42b WaffG.

* **VwGH 2007/11/0091** (Dokumentnummern `JWR_2007110091_20110131X01`, `JWR_2007110091_20110131X02`): Bei Kriegsmaterial löst schon »jegliche "Wahrnehmung"« die Meldepflicht aus. Wer Kriegsrelikte findet, bekommt sie nur, wenn er etwa sein Eigentum nachweist.
* **VfGH A 4/09** (Dokumentnummer `JFR_09889690_09A00004_01`): Die »bloße Suche nach Fliegerbomben(blindgängern)« fällt nicht unter das Waffengesetz. Wer sie bezahlt, regelt es nicht.
* **VwGH 2013/03/0103** (Dokumentnummer `JWR_2013030103_20131128X04`): Schusswaffen sind »nur dann nicht als Waffen« anzusehen, wenn sie nach § 42b deaktiviert wurden. Funktionsuntüchtig allein genügt nicht.
* **LVwG Steiermark LVwG 70.3-751/2015** (`ECLI:AT:LVWGST:2015:LVwG.70.3.751.2015`): Wer eine geerbte Pumpgun nur als Erinnerungsstück haben will, bekommt keine Ausnahmebewilligung. Er kann sie deaktivieren lassen.

## Befunde

* **Pistole abliefern, Granate liegen lassen** (`waffg_fund_pflicht`).
* **Luftdruckgewehr gefunden:** Unter 6 mm gelten die gewöhnlichen Regeln über Fundsachen (`waffg_fund_pflicht`), weil § 45 den § 42 nicht nennt.
* **Der Fund genügt als Grund** für eine Waffenbesitzkarte (`waffg_fund_besitzkarte`). Der Finder muss EWR-Bürger, verlässlich und alt genug sein und in der Regel ein gutes psychologisches Gutachten haben. Das Alter ist meist 25 für Pistolen und 21 für Gewehre der Kategorie C, für Sportschützen 21 und 18.
* **Unbrauchbar ist noch nicht deaktiviert** (`waffg_deaktiviert`): Ohne Kennzeichnung bleibt es eine Schusswaffe.

## Auslegung

* **Zwei Tage:** Man muss „unverzüglich“ anzeigen, die zwei Tage sind nur die Grenze. Endet die Frist an einem Samstag, Sonntag oder Feiertag, ist unklar, ob der nächste Werktag noch reicht; das Modell sagt `offen`. Die Polizei nimmt Anzeigen jeden Tag entgegen.
* **Wer in den zwei Tagen trödelt:** „innerhalb dieser Frist“ könnte auch die vollen zwei Tage meinen. Das Modell erlaubt den Besitz nur, solange der Finder nicht unnötig wartet. So sagt es die Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP): ‚Bis zur unverzüglichen Anzeige – aber höchstens für zwei Tage – ist dem Finder der Besitz der gefundenen Waffe erlaubt.‘
* **Mindestalter für den Finder:** § 42 Abs 3 verlangt „das entsprechende Mindestalter“. Das Modell zählt die niedrigeren Alter für Sportschützen, Soldaten und Jäger dazu. Wer die Waffe für den Beruf braucht, bekommt die Karte sonst schon ab 18, aber nur nach Ermessen; ob das hier genügt, ist `offen`.
* **Gutachten:** § 42 Abs 3 ersetzt nur den Grund. Das Gutachten nach § 41 Abs 1 verlangt das Modell auch vom Finder.
* **Finder unter 18 oder mit Waffenverbot:** § 42 Abs 2 erlaubt den Besitz „ohne behördliche Bewilligung“. Ob das auch die Verbote der §§ 11 und 12 für den Weg zur Polizei aufhebt, sagt er nicht. Die Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) will dem Finder ermöglichen, seine Pflicht zu erfüllen, ‚ohne selbst straffällig zu werden‘. Das Modell sagt `offen`. Wer die Waffe liegen lässt und die Polizei ruft, vermeidet die Frage.
* **Verbotene Waffen:** § 42 Abs 3 nennt für den Finder nur die Waffenbesitzkarte. Ob sie auch eine Ausnahme nach § 17 Abs 3 ersetzt, sagt er nicht; das Modell sagt `offen`. Der Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP) spricht von den Mindestaltern für Kategorie A, B und C.
* **Kriegsmaterial liegen lassen:** Nach der Regierungsvorlage 1996 soll man den Gegenstand ‚nicht an sich nehmen‘.
* **Ausnahmen beim Deaktivieren:** Früheres Heeresgut können auch Fachorgane des Verteidigungsministeriums kennzeichnen (§ 42b Abs 3). Für manche vor dem Inkrafttreten des BGBl I 63/2012 unbrauchbar gemachte Schusswaffen gilt § 58 Abs 5. Beides rechnet das Modell nicht.
* **Drei Jahre:** Kriegsmaterial geht ohne Zutun auf den Bund über. Das Modell zählt Kalenderjahre ohne Verschiebung.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Davor lag das Mindestalter für den Finder nach der Regierungsvorlage 2018 (ErläutRV 379 BlgNR XXVI. GP) bei 21 Jahren. Für Funde vor dem 28. April 2026 sagt das Modell bei der Anzeige und beim Besitz `offen`.

## Nicht modelliert

* Die Jahresfrist des § 395 ABGB und der Finderlohn; siehe `ABGB.Fund`.
* Was das Bundesheer mit eigenen Waffen macht (§ 42a), und die technischen Vorgaben für das Deaktivieren (EU-Verordnung 2015/2403 und Verordnung nach § 42b Abs 2).

@nicht-modelliert p42/abs4/satz2: Befugnis der Polizei zur Sicherstellung
@nicht-modelliert p42/abs4/satz4: Verweis auf § 50 SPG
@nicht-modelliert p42/abs5/satz1: Zuständigkeit für Sicherung und Vernichtung
@nicht-modelliert p42/abs5a/satz3: Betretungsrecht der Polizei
@nicht-modelliert p42/abs5a/satz4: Verweis auf § 50 SPG
@nicht-modelliert p42/abs5b: Kundmachung der Verordnung
@nicht-modelliert p42/abs6: Betretungsrecht der Fachorgane
@nicht-modelliert p42a: Umgang des Bundesheeres mit eigenen und verfallenen Waffen
@nicht-modelliert p42b/abs2: Verordnungsermächtigung
@nicht-modelliert p42b/abs3/satz4: Kennzeichnung von Heeresgut durch Fachorgane
@nicht-modelliert p42b/abs4: Weisungen und Meldungen ermächtigter Betriebe
@nicht-modelliert p42b/abs5: Entziehung der Ermächtigung
@nicht-modelliert p42b/abs6/satz2: Inhalt der Meldung
@nicht-modelliert p42b/abs7: Entgelt des Betriebs

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42, 42a, 42b WaffG, VwGH 2007/11/0091, 2013/03/0103, VfGH A 4/09, LVwG Steiermark 70.3-751/2015 | `waffg_fund_pflicht`, `waffg_fund_zwei_tage`, `waffg_fund_nach_einem_jahr`, `waffg_fund_besitzkarte`, `waffg_fund_mindestalter`, `waffg_fund_kriegsmaterial`, `waffg_deaktiviert`

namespace AustrianLawLean.WaffG.WaffenFinden

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)
open Kategorien (Kategorie)
open Besitzverbot (Mensch erwachsen nachNeuerFassung)
open AusnahmenVomWaffengesetz (Bewerber bewerberin)
open GewehreKategorieC (Gruppe)

/-! ### Finden (§ 42 Abs 1, 2 und 4) -/

/-- Was jemand findet. -/
inductive Fund where
  /-- Schusswaffe, zum Beispiel eine Pistole oder ein Jagdgewehr. -/
  | schusswaffe (kategorie : Kategorie)
  /-- Andere verbotene Waffe, zum Beispiel ein Schlagring. -/
  | verboteneWaffe
  /-- Kriegsmaterial, etwa eine Granate. -/
  | kriegsmaterial
  /-- Minderwirksame Waffe nach § 45, etwa ein Luftdruckgewehr unter 6 mm. § 42 gilt für sie nicht. -/
  | minderwirksam
  /-- Andere Waffe oder gewöhnliche Munition. -/
  | anderes
  deriving DecidableEq, Repr

/-- Was der Finder tun muss. -/
inductive Pflicht where
  /-- Anzeigen und die Waffe abliefern, spätestens binnen zwei Tagen. -/
  | anzeigenUndAbliefern
  /-- Ohne unnötigen Aufschub melden. Mitnehmen soll man es nicht. -/
  | nurMelden
  /-- Es bleibt bei den allgemeinen Regeln über das Finden. -/
  | allgemeineRegeln
  deriving DecidableEq, Repr

/-- § 42 Abs 1, 2 und 4: Was muss der Finder tun?
    * @key p42/abs1
    * @key p42/abs2/satz1
    * @key p42/abs4/satz1 -/
def Fund.pflicht : Fund → Pflicht
  | .schusswaffe _ | .verboteneWaffe => .anzeigenUndAbliefern
  | .kriegsmaterial => .nurMelden
  | .minderwirksam | .anderes => .allgemeineRegeln

/-- § 42 Abs 2: Ist die Anzeige noch rechtzeitig? `ohneVerzug`: Der Finder hat nicht unnötig gewartet. Auch wer in den zwei Tagen kommt, darf nicht trödeln.
    Endet die Frist an einem freien Tag, ist der nächste Werktag `offen` (siehe „Auslegung“), ebenso alles bei Funden vor dem 28. April 2026. -/
def anzeigeRechtzeitig (gefundenAm heute : Datum) (ohneVerzug : Wertung) : Wertung :=
  nachNeuerFassung gefundenAm (und ohneVerzug (rechtzeitigMitOderOhneVerschiebung (gefundenAm.plusTage 2) heute))

/-- § 42 Abs 2 Satz 2: Darf der Finder die Schusswaffe oder verbotene Waffe ohne Bewilligung bei sich haben, um sie abzuliefern? Nur, solange er nicht unnötig wartet (siehe „Auslegung“).
    Unter 18 oder mit einem Waffenverbot ist es `offen` (siehe „Auslegung“).
    * @key p42/abs2/satz2 -/
def besitzErlaubt (finder : Mensch) (gefundenAm heute : Datum) (ohneVerzug : Wertung) : Wertung :=
  und (anzeigeRechtzeitig gefundenAm heute ohneVerzug) (oder (nicht (finder.verboten (.schusswaffe .c))) offen)

/-! ### Der Verlierer wird nicht gefunden (§ 42 Abs 3, 7 und 8) -/

/-- Lage nach Ablauf der Jahresfrist des § 395 ABGB, siehe `ABGB.Fund`. -/
structure NachEinemJahr where
  /-- Der Finder darf die Waffe besitzen, etwa mit Waffenbesitzkarte. -/
  finderBerechtigt : Bool
  /-- Er hat jemanden genannt, der sie besitzen darf. -/
  benannterBerechtigt : Bool
  deriving DecidableEq, Repr

/-- Wer am Ende etwas bekommt. -/
inductive Ausgang where
  | waffeAnFinder
  | waffeAnBenannten
  /-- Die Waffe wird versteigert oder verkauft, der Finder bekommt den Erlös. -/
  | erloesAnFinder
  deriving DecidableEq, Repr

/-- § 42 Abs 3: Was geschieht mit der Waffe?
    * @key p42/abs3/satz1
    * @key p42/abs3/z1
    * @key p42/abs3/z2 -/
def NachEinemJahr.ausgang (n : NachEinemJahr) : Ausgang :=
  if n.benannterBerechtigt then .waffeAnBenannten else if n.finderBerechtigt then .waffeAnFinder else .erloesAnFinder

/-- Ab welchem Alter man eine Waffe dieser Kategorie in der Regel haben kann (§§ 17, 21, 35, § 47 Abs 4b und 4c). Für verbotene Waffen hilft es nicht, Sportschütze zu sein. -/
def mindestalter : Kategorie → Gruppe → Nat
  | .a, .militaer => 18
  | .a, _ => 25
  | .b, g => AusnahmenVomWaffengesetz.besitzkarteBAb g
  | .c, g => g.anspruchAb

/-- § 42 Abs 3 Z 1: Hat der Finder „das entsprechende Mindestalter“ erreicht? Mit Jagdkarte sind es für Kategorie B 21, wenn er die Waffe für die Jagd braucht. Beim beruflichen Bedarf ab 18 ist es `offen` (siehe „Auslegung“). -/
def mindestalterErreicht (k : Kategorie) (b : Bewerber) : Wertung :=
  oder (ofBool (decide (mindestalter k b.gruppe ≤ b.alter)))
    (oder (und (ofBool (k = .b && b.jagdkarte && decide (21 ≤ b.alter))) b.fuerJagd)
      (und (ofBool (k ≠ .a && decide (18 ≤ b.alter))) (und b.fuerBeruf offen)))

/-- § 42 Abs 3 Z 1: Muss die Behörde dem Finder auf Antrag eine passende Waffenbesitzkarte geben? Einen weiteren Grund braucht er nicht, in der Regel aber ein gutes Gutachten. Für verbotene Waffen ist es `offen` (siehe „Auslegung“). -/
def finderBekommtBesitzkarte (k : Kategorie) (b : Bewerber) : Wertung :=
  und (ofBool (b.verlaesslich && b.ewr && b.gutachten)) (und (mindestalterErreicht k b) (if k = .a then offen else ja))

/-- § 42 Abs 8: Muss der Finder das Gewehr registrieren lassen? Erst, wenn es ihm gehört.
    * @key p42/abs8 -/
def finderRegistriert (k : Kategorie) (eigentumErworben : Bool) : Bool := k = .c && eigentumErworben

/-! ### Kriegsmaterial (§ 42 Abs 4 bis 7) -/

/-- § 42 Abs 4, 5a und 6: Wo stehen Sie, und wer schickt Sie weg? `einsatz`: Polizei sichert die Fundstelle, die Behörde hat noch nichts verfügt. `verordnung`: Die Behörde hat einen Gefahrenbereich festgelegt.
    * @key p42/abs4/satz3
    * @key p42/abs5a/satz1
    * @key p42/abs5a/satz2 -/
def mussWeggehen (imGefahrenbereich einsatz verordnung : Bool) : Bool := imGefahrenbereich && (einsatz || verordnung)

/-- Höchstbetrag des Ersatzes in Euro (§ 42 Abs 5). -/
def hoechstbetrag : Nat := 72600

/-- § 42 Abs 5: So viel Euro ersetzt der Bund, wenn beim Sichern oder Vernichten ein Schaden entsteht.
    * @key p42/abs5/satz2 -/
def ersatzInEuro (schaden : Nat) : Nat := min schaden hoechstbetrag

/-- § 42 Abs 7: Gehört das Kriegsmaterial jetzt dem Bund, weil drei Jahre vorbei sind? `vernichten`: Es war zu vernichten. `berechtigter`: Es war jemandem auszufolgen.
    * @key p42/abs7 -/
def gehoertDemBund (sichergestelltAm heute : Datum) (vernichten berechtigter : Bool) : Bool := !vernichten && !berechtigter && Datum.lt (sichergestelltAm.plusMonate 36) heute

/-! ### Unbrauchbar machen (§ 42b) -/

/-- § 42b Abs 1: Gilt die Schusswaffe als deaktiviert?
    * @key p42b/abs1/satz1
    * @key p42b/abs1/z1
    * @key p42b/abs1/z2 -/
def deaktiviert (alleTeileEndgueltigUnbrauchbar gekennzeichnet : Bool) : Bool := alleTeileEndgueltigUnbrauchbar && gekennzeichnet

/-- § 42b Abs 3: Darf der Betrieb die Kennzeichnung anbringen? `waffengewerbe`, `militaerwaffengewerbe`: Gewerbeberechtigungen nach § 139 GewO.
    `ermaechtigtInneres`, `ermaechtigtVerteidigung`: Ermächtigung durch diesen Bundesminister.
    * @key p42b/abs3/satz1
    * @key p42b/abs3/satz2
    * @key p42b/abs3/satz3 -/
def darfKennzeichnen (istKriegsmaterial waffengewerbe militaerwaffengewerbe ermaechtigtInneres ermaechtigtVerteidigung : Bool) : Bool :=
  if istKriegsmaterial then waffengewerbe && militaerwaffengewerbe && ermaechtigtVerteidigung else waffengewerbe && (ermaechtigtInneres || ermaechtigtVerteidigung)

/-- § 42b Abs 6: Hat der Betrieb die Kennzeichnung rechtzeitig gemeldet?
    * @key p42b/abs6/satz1 -/
def kennzeichnungRechtzeitigGemeldet (gekennzeichnetAm gemeldetAm : Datum) : Wertung := rechtzeitigAvgOderArt5 (gekennzeichnetAm.plusTage 42) gemeldetAm

/-! ### Sätze -/

/-- Befund: Eine gefundene Pistole muss man abliefern, eine Granate nur melden. Für ein Luftdruckgewehr gelten die gewöhnlichen Regeln über Fundsachen. -/
theorem waffg_fund_pflicht :
    (Fund.schusswaffe .b).pflicht = .anzeigenUndAbliefern ∧ (Fund.schusswaffe .c).pflicht = .anzeigenUndAbliefern ∧ Fund.verboteneWaffe.pflicht = .anzeigenUndAbliefern ∧ Fund.kriegsmaterial.pflicht = .nurMelden ∧ Fund.minderwirksam.pflicht = .allgemeineRegeln ∧ Fund.anderes.pflicht = .allgemeineRegeln := by
  decide

/-- Befund: Der Finder hat höchstens zwei Tage und darf auch in dieser Zeit nicht unnötig warten. So lange darf er die Waffe ohne Bewilligung haben. -/
theorem waffg_fund_zwei_tage :
    anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ ja = ja ∧ anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ ja = nein ∧ anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ nein = nein ∧
    anzeigeRechtzeitig ⟨2027, 3, 4⟩ ⟨2027, 3, 6⟩ ja = ja ∧ anzeigeRechtzeitig ⟨2027, 3, 4⟩ ⟨2027, 3, 8⟩ ja = offen ∧ anzeigeRechtzeitig ⟨2027, 3, 4⟩ ⟨2027, 3, 9⟩ ja = nein ∧
    besitzErlaubt erwachsen ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ ja = ja ∧ besitzErlaubt erwachsen ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ ja = nein ∧ besitzErlaubt erwachsen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ nein = nein ∧ besitzErlaubt erwachsen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ offen = offen ∧ besitzErlaubt erwachsen ⟨2026, 4, 27⟩ ⟨2026, 4, 27⟩ ja = offen ∧ besitzErlaubt { erwachsen with alter := 17 } ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ja = offen ∧
    besitzErlaubt { erwachsen with waffenverbot := true } ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ja = offen ∧ besitzErlaubt { erwachsen with waffenverbot := true } ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ ja = nein := by
  decide +kernel

/-- Befund: Meldet sich ein Jahr lang niemand, bekommt der Finder die Waffe nur, wenn er sie haben darf. Sonst bekommt er den Erlös. -/
theorem waffg_fund_nach_einem_jahr :
    NachEinemJahr.ausgang ⟨true, false⟩ = .waffeAnFinder ∧ NachEinemJahr.ausgang ⟨false, true⟩ = .waffeAnBenannten ∧ NachEinemJahr.ausgang ⟨true, true⟩ = .waffeAnBenannten ∧ NachEinemJahr.ausgang ⟨false, false⟩ = .erloesAnFinder := by
  decide

/-- Befund: Ein verlässlicher Finder aus dem EWR bekommt im richtigen Alter mit gutem Gutachten eine Waffenbesitzkarte, ohne einen weiteren Grund zu nennen. -/
theorem waffg_fund_besitzkarte :
    finderBekommtBesitzkarte .b bewerberin = ja ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 24 } = nein ∧ finderBekommtBesitzkarte .c { bewerberin with alter := 21 } = ja ∧ finderBekommtBesitzkarte .c { bewerberin with alter := 20 } = nein ∧
    finderBekommtBesitzkarte .b { bewerberin with verlaesslich := false } = nein ∧ finderBekommtBesitzkarte .b { bewerberin with ewr := false } = nein ∧ finderBekommtBesitzkarte .b { bewerberin with gutachten := false } = nein ∧ finderBekommtBesitzkarte .a bewerberin = offen ∧ finderBekommtBesitzkarte .a { bewerberin with alter := 24 } = nein ∧
    finderRegistriert .c true = true ∧ finderRegistriert .c false = false ∧ finderRegistriert .b true = false := by
  decide

/-- Befund: Für Sportschützen, Soldaten und Jäger gilt auch beim Fund das niedrigere Mindestalter. -/
theorem waffg_fund_mindestalter :
    finderBekommtBesitzkarte .b { bewerberin with alter := 21, gruppe := .sportschuetze } = ja ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 20, gruppe := .sportschuetze } = nein ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 18, gruppe := .militaer } = ja ∧ finderBekommtBesitzkarte .c { bewerberin with alter := 18, gruppe := .sportschuetze } = ja ∧
    finderBekommtBesitzkarte .b { bewerberin with alter := 21, jagdkarte := true, fuerJagd := ja } = ja ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 20, jagdkarte := true, fuerJagd := ja } = nein ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 22, jagdkarte := true } = nein ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 22, fuerJagd := ja } = nein ∧ finderBekommtBesitzkarte .c { bewerberin with alter := 20, jagdkarte := true, fuerJagd := ja } = nein ∧
    finderBekommtBesitzkarte .b { bewerberin with alter := 18, fuerBeruf := ja } = offen ∧ finderBekommtBesitzkarte .b { bewerberin with alter := 17, fuerBeruf := ja } = nein ∧
    mindestalterErreicht .a { bewerberin with alter := 18, gruppe := .militaer } = ja ∧ mindestalterErreicht .a { bewerberin with alter := 17, gruppe := .militaer } = nein ∧ mindestalterErreicht .a { bewerberin with alter := 24, gruppe := .sportschuetze } = nein ∧ mindestalterErreicht .a { bewerberin with alter := 24, fuerBeruf := ja } = nein := by
  decide

/-- § 42 Abs 4 bis 7: Der Bund ersetzt höchstens 72 600 Euro. Nicht abgeholtes Kriegsmaterial gehört ihm nach drei Jahren. -/
theorem waffg_fund_kriegsmaterial :
    ersatzInEuro 10000 = 10000 ∧ ersatzInEuro 100000 = 72600 ∧
    mussWeggehen true true false = true ∧ mussWeggehen true false true = true ∧ mussWeggehen true false false = false ∧ mussWeggehen false true true = false ∧
    gehoertDemBund ⟨2027, 5, 1⟩ ⟨2030, 5, 2⟩ false false = true ∧ gehoertDemBund ⟨2027, 5, 1⟩ ⟨2030, 5, 1⟩ false false = false ∧
    gehoertDemBund ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ true false = false ∧ gehoertDemBund ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ false true = false := by
  decide +kernel

/-- Befund: Unbrauchbar allein genügt nicht. Nach § 42b Abs 1 ist eine Waffe erst mit der Kennzeichnung deaktiviert. -/
theorem waffg_deaktiviert :
    deaktiviert true true = true ∧ deaktiviert true false = false ∧ deaktiviert false true = false ∧
    darfKennzeichnen false true false true false = true ∧ darfKennzeichnen false true false false true = true ∧ darfKennzeichnen false true false false false = false ∧ darfKennzeichnen false false true true true = false ∧
    darfKennzeichnen true true true false true = true ∧ darfKennzeichnen true true true true false = false ∧ darfKennzeichnen true true false false true = false ∧ darfKennzeichnen true false true false true = false ∧
    kennzeichnungRechtzeitigGemeldet ⟨2027, 3, 2⟩ ⟨2027, 4, 13⟩ = ja ∧ kennzeichnungRechtzeitigGemeldet ⟨2027, 3, 2⟩ ⟨2027, 4, 14⟩ = nein := by
  decide +kernel

end AustrianLawLean.WaffG.WaffenFinden
