import AustrianLawLean.WaffG.Besitzverbot

/-!
# Pistole und Munition weitergeben (§§ 24, 28, 29, 32 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 24 (`NOR40271911`), § 28 (`NOR40271912`), § 29 (`NOR40271913`) in Kraft ab 28. April 2026. § 32 (`NOR40119240`) in Kraft ab 1. Oktober 2012.

* **Wer darf sie bekommen?** Schusswaffen der Kategorie B, etwa Pistolen, nur wer einen passenden Waffenpass oder eine passende Waffenbesitzkarte hat, auf der noch Platz ist. Munition dafür darf auch bekommen, wer eine gültige Jagdkarte hat. Unter 18 und bei einem Waffenverbot geht beides nicht.
* **Borgen:** Dauert es höchstens drei Werktage, heben beide die Daten sechs Monate auf. Dauert es länger, melden beide es sofort schriftlich der Behörde.
* **Verkaufen oder verschenken:** Privat geht das nur mit einem ermächtigten Waffenhändler. Er prüft und meldet.
* **Vernichten oder ins Ausland geben:** Der bisherige Besitzer meldet es sofort und weist nach, wo die Waffe geblieben ist.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 24, 28, 29 und 32 WaffG. Zu §§ 29 und 32 gibt es keine Treffer. Alle Entscheidungen betreffen Fassungen vor dem 28. April 2026.

* **LVwG Niederösterreich LVwG-AV-98/001-2022** (`ECLI:AT:LVWGNI:2022:LVwG.AV.98.001.2022`): Überlassen heißt »Ermöglichen des Hantierens mit Waffen«. »Die Einräumung einer wenn auch nur kurzfristigen Innehabung genügt.«
* **LVwG Burgenland E 050/07/2023.003/002** (`ECLI:AT:LVWGBU:2023:E.050.07.2023.003.002`): Schon wer einem Jugendlichen die Waffe gibt, »damit dieser probieren kann, wie diese Waffe in der Hand liegt«, verstößt gegen § 28 Abs 1.
* **LVwG Niederösterreich LVwG-AV-1363/001-2024** (`ECLI:AT:LVWGNI:2025:LVwG.AV.1363.001.2024`): Beim Geschäft mit einem Händler trifft die Meldepflicht »allein den Waffenhändler« (damals Abs 3, jetzt Abs 4).
* **LVwG Salzburg 405-10/221/1/6-2017** (`ECLI:AT:LVWGSA:2017:405.10.221.1.6.2017`): Wer mehr Waffen erwirbt, als seine Waffenbesitzkarte erlaubt, wird nicht zusätzlich wegen der fehlenden Meldung bestraft. Die Tat ist nach § 50 zu beurteilen.
* **LVwG Niederösterreich LVwG-AV-123/001-2026** (`ECLI:AT:LVWGNI:2026:LVwG.AV.123.001.2026`): »Ein Kaufvertrag über eine Schusswaffe bewirkt für sich genommen noch keine tatsächliche Überlassung« (zu § 25 Abs 4 alte Fassung).

## Befunde

* **Mit der Jagdkarte gibt es Pistolenmunition, aber keine Pistole** (`waffg_jagdkarte_nur_munition`), und das erst ab 18 (`waffg_pistole_bekommen`). Vor dem 28. April 2026 genügte die Jagdkarte für die übliche Pistolenmunition nicht. Nur kleine Munition mit Randfeuerzündung war nicht an ein Papier gebunden (§ 24 alte Fassung).
* **Patronen, die auch ins Gewehr passen** (`waffg_munition_passt_ins_gewehr`), darf auch haben, wer nur Papiere für Kategorie C hat.
* **Nur drei Werktage** (`waffg_borgen_drei_werktage`) kann man eine Pistole ohne Meldung verborgen, und auch das nur an jemanden mit Waffenpass oder Waffenbesitzkarte.
* **Kein privater Verkauf ohne Händler** (`waffg_privatverkauf_ueber_haendler`): Das gilt auch für Geschenke in der Familie. Der Händler darf dafür Geld verlangen.

## Auslegung

* **Werktage:** Nach dem Ausschussbericht (AB 204 BlgNR XXVIII. GP) sind ‚lediglich Montag bis Freitag‘ Werktage. Die Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) zählte bei der Wartefrist noch den Samstag mit. Das Modell bekommt die Zahl der Werktage als Eingabe.
* **Erwerb aus einem anderen EU-Staat:** Wer dort lebt und am 28. April 2026 schon ein österreichisches Papier hatte, braucht für eine Pistole die Einwilligung seines Staates (§ 58 Abs 29).
* **Munition unter 18:** Mit einer Ausnahme nach § 11 Abs 2 ist `offen`, ob sie auch Munition für das erlaubte Gewehr deckt; siehe `WaffG.Jugendliche`.
* **Verschenken:** § 28 Abs 3 spricht von Eigentumsübertragung. Darunter fällt auch die Schenkung. Eine Erbschaft überlässt niemand; sie steht in § 43.
* **Im Ausland bekommen:** Wer eine Pistole nur auf einer Reise mit dem Europäischen Feuerwaffenpass mitbringt, muss sie nach der Regierungsvorlage 2018 (ErläutRV 379 BlgNR XXVI. GP) nicht nach Abs 7 melden.
* **§ 29:** Wer ohne Waffenpass und Waffenbesitzkarte erwerben darf, sind nach der Regierungsvorlage 1996 vor allem die Ausnahmen des § 47, etwa Behörden und Waffenhändler.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Bis dahin hatten beide sechs Wochen Zeit für die Meldung, und private Verkäufe gingen ohne Händler. § 24 galt nur für Munition für Faustfeuerwaffen.

## Nicht modelliert

* Was in der Meldung steht (§ 28 Abs 1 Satz 3 und 4, Abs 8 Satz 2), an welche Behörde sie geht, wie der Händler sie schickt und was er dafür bekommt.
* Weisungen an ermächtigte Händler und technische Vorgaben (§ 32 Abs 2 und 3).
* Weitergabe auf Schießstätten; siehe `WaffG.SportschuetzeUndSchiessstaette`.
* Die Wartefrist von vier Wochen (§ 41f) und Munition für Kategorie C (§ 31); siehe `WaffG.Registrierung`.
* Die Ausnahmen des § 47 für Behörden, Dienstwaffen und das Waffengewerbe.
* Die Strafen (§§ 50, 51); siehe `WaffG.Strafen`.

@nicht-modelliert p28/abs1/satz3: Inhalt der Meldung
@nicht-modelliert p28/abs1/satz4: Beilagen der Meldung bei Wohnsitz in einem anderen EU-Staat
@nicht-modelliert p28/abs1/satz5: Mitteilung zwischen Behörden
@nicht-modelliert p28/abs3/satz5: Entgelt des Händlers
@nicht-modelliert p28/abs4/satz2: Form der Meldung des Händlers
@nicht-modelliert p28/abs8/satz2: Inhalt der Meldung
@nicht-modelliert p32/abs2: Weisungen und Verordnung
@nicht-modelliert p32/abs3: Mitteilung an die Gewerbebehörde

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 28, 29, 32 WaffG, LVwG NÖ AV-98/001-2022, AV-1363/001-2024, AV-123/001-2026, LVwG Burgenland E 050/07/2023.003/002, LVwG Salzburg 405-10/221/1/6-2017 | `waffg_pistole_bekommen`, `waffg_jagdkarte_nur_munition`, `waffg_munition_passt_ins_gewehr`, `waffg_waffe_dann_munition`, `waffg_borgen_drei_werktage`, `waffg_privatverkauf_ueber_haendler`, `waffg_haendlerpruefung`, `waffg_lieferung_ins_ausland`, `waffg_eu_staat_verstaendigt`, `waffg_ermaechtigung`

namespace AustrianLawLean.WaffG.UeberlassenKategorieB

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Besitzverbot (Mensch erwachsen)

/-! ### Wer darf Pistole und Munition bekommen? (§§ 24, 28 Abs 1, 29) -/

/-- Das beste Papier, das der Empfänger hat. -/
inductive Papier where
  | waffenpassB
  | waffenbesitzkarteB
  /-- Ausnahmebewilligung für Kriegsmaterial, die sich auf eine Schusswaffe bezieht (§ 18 Abs 2). -/
  | kriegsmaterialbewilligung
  | jagdkarte
  /-- Waffenpass, Waffenbesitzkarte oder Registrierungsbestätigung nur für Kategorie C. -/
  | nurKategorieC
  | keines
  deriving DecidableEq, Repr

/-- Wer Pistole oder Munition bekommen soll. -/
structure Empfaenger extends Mensch where
  papier : Papier
  /-- Auf seinem Waffenpass oder seiner Waffenbesitzkarte ist noch Platz für eine weitere Schusswaffe der Kategorie B. -/
  platzFrei : Bool
  /-- Er lebt in einem anderen EU-Staat, braucht dessen Einwilligung und weist sie nicht nach (§ 58 Abs 29). -/
  einwilligungFehlt : Bool
  deriving DecidableEq, Repr

/-- § 24: Genügt sein Papier für Munition der Kategorie B? `passtInSeineWaffe`: Sie eignet sich auch für sein Gewehr der Kategorie C.
    * @key p24/abs1
    * @key p24/abs2 -/
def Papier.munitionB (p : Papier) (passtInSeineWaffe : Bool) : Bool :=
  match p with
  | .waffenpassB | .waffenbesitzkarteB | .kriegsmaterialbewilligung | .jagdkarte => true
  | .nurKategorieC => passtInSeineWaffe
  | .keines => false

/-- § 28 Abs 1 Satz 1: Ist es die richtige Art von Papier für eine Schusswaffe der Kategorie B? -/
def Papier.schusswaffeB : Papier → Bool
  | .waffenpassB | .waffenbesitzkarteB => true
  | _ => false

/-- § 24 mit §§ 11, 11a, 12: Darf ihm Munition für Kategorie B überlassen werden, und darf er sie besitzen? -/
def Empfaenger.darfMunition (e : Empfaenger) (passtInSeineWaffe : Bool) : Wertung := und (nicht (e.toMensch.verboten (.munition passtInSeineWaffe))) (ofBool (e.papier.munitionB passtInSeineWaffe))

/-- § 28 Abs 1 Satz 1 mit §§ 11, 11a, 12 und § 58 Abs 29: Darf ihm eine Schusswaffe der Kategorie B überlassen werden?
    * @key p28/abs1/satz1
    * @key p58/abs29 -/
def Empfaenger.darfPistole (e : Empfaenger) : Wertung := und (nicht (e.toMensch.verboten (.schusswaffe .b))) (ofBool (e.papier.schusswaffeB && e.platzFrei && !e.einwilligungFehlt))

/-- § 29: Zählt die Weitergabe überhaupt als Überlassen? Nicht, wenn die Ware direkt ins Ausland geht und im Inland niemand sie bekommt,
    oder wenn der Empfänger sie ohne Waffenpass und Waffenbesitzkarte erwerben darf.
    * @key p29/t1 -/
def giltAlsUeberlassen (direktInsAusland imInlandAusgehaendigt empfaengerBrauchtKeinPapier : Bool) : Bool :=
  !((direktInsAusland && !imInlandAusgehaendigt) || empfaengerBrauchtKeinPapier)

/-! ### Wer muss es der Behörde melden? (§ 28) -/

/-- Wie eine Schusswaffe der Kategorie B den Besitzer wechselt. -/
inductive Weg where
  /-- Privat geborgt, das Eigentum bleibt. `werktage`: wie lange. -/
  | geborgt (werktage : Nat)
  /-- Privat verkauft oder verschenkt. -/
  | privatUebereignet
  /-- Geschäft mit einem Gewerbetreibenden im Inland. -/
  | haendler
  | versteigerung
  /-- Im Ausland bekommen und dann nach Österreich gebracht. -/
  | imAuslandBekommen
  /-- Ins Ausland weggegeben oder vernichtet. -/
  | aufgegeben
  deriving DecidableEq, Repr

/-- Wer was tun muss. -/
inductive Pflicht where
  /-- Beide melden unverzüglich und schriftlich. -/
  | beideMelden
  /-- Keine Meldung. Beide heben die Daten sechs Monate auf und zeigen sie der Behörde, wenn sie es verlangt. -/
  | beideHebenDatenAuf
  /-- Ein ermächtigter Waffenhändler muss mitwirken. Er prüft und meldet. -/
  | haendlerPrueftUndMeldet
  | haendlerMeldet
  | versteigererMeldet
  /-- Der bisherige Besitzer meldet unverzüglich und weist nach, wo die Waffe geblieben ist. -/
  | bisherigerBesitzerMeldet
  deriving DecidableEq, Repr

/-- § 28 Abs 1 bis 5, 7 und 8: Wer muss was tun?
    * @key p28/abs1/satz2
    * @key p28/abs2
    * @key p28/abs3/satz1
    * @key p28/abs3/satz4
    * @key p28/abs4/satz1
    * @key p28/abs5
    * @key p28/abs7
    * @key p28/abs8/satz1 -/
def Weg.pflicht : Weg → Pflicht
  | .geborgt werktage => if 3 < werktage then .beideMelden else .beideHebenDatenAuf
  | .privatUebereignet => .haendlerPrueftUndMeldet
  | .haendler => .haendlerMeldet
  | .versteigerung => .versteigererMeldet
  | .imAuslandBekommen => .beideMelden
  | .aufgegeben => .bisherigerBesitzerMeldet

/-- § 28 Abs 2: So viele Monate sind die Daten beim kurzen Verborgen mindestens aufzuheben. -/
def aufbewahrungMonate : Nat := 6

/-- Was der Händler beim privaten Verkauf prüft. -/
structure Haendlerpruefung where
  identitaetBeider : Bool
  /-- Die Wartefrist nach § 41f ist eingehalten oder gilt nicht. -/
  wartefristEingehalten : Bool
  darfErwerben : Bool
  waffenverbot : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 3 Satz 2: Spricht nach der Prüfung nichts gegen die Übergabe?
    * @key p28/abs3/satz2 -/
def Haendlerpruefung.inOrdnung (h : Haendlerpruefung) : Bool := h.identitaetBeider && h.wartefristEingehalten && h.darfErwerben && !h.waffenverbot

/-- § 28 Abs 3 Satz 3: Muss der Händler die Behörde verständigen?
    * @key p28/abs3/satz3 -/
def Haendlerpruefung.behoerdeVerstaendigen (h : Haendlerpruefung) : Bool := h.waffenverbot

/-- § 28 Abs 6: Verständigt die Behörde einen anderen EU-Staat? Wenn eine Meldung kam und der Erwerber dort lebt.
    * @key p28/abs6 -/
def euStaatVerstaendigen (gemeldet lebtInAnderemEuStaat : Bool) : Bool := gemeldet && lebtInAnderemEuStaat

/-! ### Ermächtigte Händler (§ 32) -/

/-- § 32 Abs 1: Kann der Innenminister den Betrieb zur Registrierung ermächtigen?
    * @key p32/abs1 -/
def kannErmaechtigtWerden (imInlandNiedergelassen darfMitZivilenWaffenHandeln antrag : Bool) : Bool := imInlandNiedergelassen && darfMitZivilenWaffenHandeln && antrag

/-- § 32 Abs 4: Muss er die Ermächtigung entziehen? `versagungsgrund`: Erst später tritt ein Grund zutage, der gegen die Ermächtigung spricht.
    `weisungTrotzAbmahnungMissachtet`, `andererMissbrauch`: Der Betrieb verwendet sie rechtswidrig.
    * @key p32/abs4 -/
def entziehen (versagungsgrund andererMissbrauch : Wertung) (weisungTrotzAbmahnungMissachtet : Bool) : Wertung :=
  oder (ofBool weisungTrotzAbmahnungMissachtet) (oder versagungsgrund andererMissbrauch)

/-! ### Sätze -/

/-- Eine Erwachsene mit Waffenbesitzkarte, auf der noch Platz ist. -/
def mitBesitzkarte : Empfaenger := { erwachsen with papier := .waffenbesitzkarteB, platzFrei := true, einwilligungFehlt := false }

/-- Befund: Eine Pistole bekommt nur, wer ein Papier mit freiem Platz hat. Unter 18 und bei einem Waffenverbot gibt es weder Pistole noch Munition, auch nicht mit Jagdkarte. -/
theorem waffg_pistole_bekommen :
    mitBesitzkarte.darfPistole = ja ∧ { mitBesitzkarte with platzFrei := false }.darfPistole = nein ∧ { mitBesitzkarte with einwilligungFehlt := true }.darfPistole = nein ∧ { mitBesitzkarte with papier := .jagdkarte }.darfPistole = nein ∧
    { mitBesitzkarte with waffenverbot := true }.darfPistole = nein ∧ { mitBesitzkarte with verbot11a := offen }.darfPistole = offen ∧
    { mitBesitzkarte with papier := .jagdkarte, alter := 18 }.darfMunition false = ja ∧ { mitBesitzkarte with papier := .jagdkarte, alter := 17 }.darfMunition false = nein ∧ { mitBesitzkarte with papier := .jagdkarte, waffenverbot := true }.darfMunition false = nein ∧
    { mitBesitzkarte with papier := .jagdkarte, alter := 17, ausnahme := some .jagd }.darfMunition true = offen ∧ { mitBesitzkarte with papier := .jagdkarte, alter := 17, ausnahme := some .jagd }.darfMunition false = nein ∧
    { mitBesitzkarte with papier := .keines }.darfMunition true = nein ∧ { mitBesitzkarte with papier := .nurKategorieC }.darfMunition true = ja ∧ { mitBesitzkarte with papier := .nurKategorieC }.darfMunition false = nein := by
  decide

/-- Befund: Mit einer Jagdkarte bekommt man Pistolenmunition, aber keine Pistole. -/
theorem waffg_jagdkarte_nur_munition (b : Bool) :
    Papier.jagdkarte.munitionB b = true ∧ Papier.jagdkarte.schusswaffeB = false ∧ Papier.kriegsmaterialbewilligung.munitionB b = true ∧ Papier.kriegsmaterialbewilligung.schusswaffeB = false ∧
    Papier.keines.munitionB b = false ∧ Papier.keines.schusswaffeB = false ∧ Papier.waffenpassB.schusswaffeB = true ∧ Papier.waffenbesitzkarteB.schusswaffeB = true := by
  cases b <;> decide

/-- Befund: Wer nur Papiere für Kategorie C hat, bekommt Pistolenmunition, wenn sie auch in sein Gewehr passt. -/
theorem waffg_munition_passt_ins_gewehr :
    Papier.nurKategorieC.munitionB true = true ∧ Papier.nurKategorieC.munitionB false = false ∧ Papier.nurKategorieC.schusswaffeB = false := by
  decide

/-- Wer die Waffe haben darf, darf auch die Munition haben. -/
theorem waffg_waffe_dann_munition (p : Papier) (b : Bool) (h : p.schusswaffeB = true) : p.munitionB b = true := by
  cases p <;> simp_all [Papier.schusswaffeB, Papier.munitionB]

/-- Befund: Drei Werktage borgen geht ohne Meldung, ab dem vierten müssen beide melden. -/
theorem waffg_borgen_drei_werktage :
    (Weg.geborgt 3).pflicht = .beideHebenDatenAuf ∧ (Weg.geborgt 4).pflicht = .beideMelden ∧ aufbewahrungMonate = 6 := by
  decide

/-- Befund: Privat verkaufen oder verschenken geht nur über einen ermächtigten Waffenhändler. -/
theorem waffg_privatverkauf_ueber_haendler :
    Weg.privatUebereignet.pflicht = .haendlerPrueftUndMeldet ∧ Weg.haendler.pflicht = .haendlerMeldet ∧ Weg.versteigerung.pflicht = .versteigererMeldet ∧
    Weg.imAuslandBekommen.pflicht = .beideMelden ∧ Weg.aufgegeben.pflicht = .bisherigerBesitzerMeldet := by
  decide

/-- Der Händler gibt die Waffe nur frei, wenn alles stimmt. -/
theorem waffg_haendlerpruefung (h : Haendlerpruefung) :
    h.inOrdnung = true ↔ h.identitaetBeider = true ∧ h.wartefristEingehalten = true ∧ h.darfErwerben = true ∧ h.behoerdeVerstaendigen = false := by
  rcases h with ⟨a, b, c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- § 29: Direkt ins Ausland geliefert ist kein Überlassen, außer jemand bekommt die Ware vorher im Inland. -/
theorem waffg_lieferung_ins_ausland :
    giltAlsUeberlassen true false false = false ∧ giltAlsUeberlassen true true false = true ∧ giltAlsUeberlassen false true true = false ∧ giltAlsUeberlassen false true false = true ∧ giltAlsUeberlassen false false false = true := by
  decide

/-- § 28 Abs 6: Der andere EU-Staat erfährt es nur nach einer Meldung. -/
theorem waffg_eu_staat_verstaendigt :
    euStaatVerstaendigen true true = true ∧ euStaatVerstaendigen true false = false ∧ euStaatVerstaendigen false true = false := by
  decide

/-- § 32: Ermächtigt werden nur Waffenhändler im Inland. Ein Grund genügt für den Entzug. -/
theorem waffg_ermaechtigung :
    kannErmaechtigtWerden true true true = true ∧ kannErmaechtigtWerden false true true = false ∧ kannErmaechtigtWerden true false true = false ∧ kannErmaechtigtWerden true true false = false ∧
    entziehen nein nein true = ja ∧ entziehen ja nein false = ja ∧ entziehen nein ja false = ja ∧ entziehen nein nein false = nein ∧ entziehen offen nein false = offen := by
  decide

end AustrianLawLean.WaffG.UeberlassenKategorieB
