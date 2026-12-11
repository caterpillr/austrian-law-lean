import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Obsorge
import AustrianLawLean.KJBG.Altersgrenzen
import AustrianLawLean.BVG.Gleichheit

/-!
# BVG über die Rechte von Kindern: Kontakt, Kinderarbeit, Beteiligung, Gewaltverbot, Behinderung (Art 2 bis 6)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesverfassungsgesetz über die Rechte von Kindern, BGBl. I Nr. 4/2011 (Gesetzesnummer 20007136; alle Bestimmungen gelesen).
Art 2 `NOR40126406`, Art 3 `NOR40126407`, Art 4 `NOR40126408`, Art 5 `NOR40126409`, Art 6 `NOR40126410`. Art 1 und die Schranke des Art 7 stehen in `BVG.Kinderrechte`.
Rechtsprechung am 11. Dezember 2026 im RIS gelesen (Rechtssätze zu Art 2 und Art 4, Fundstelle jeweils unten). ABGB § 187 ist im Modul `ABGB.Obsorge`, ABGB § 137 und das KJBG sind nur als Brücke genannt.

Zitate (wörtlich):
* **Art 2 BVG Kinderrechte:** „(1) Jedes Kind hat Anspruch auf regelmäßige persönliche Beziehungen und direkte Kontakte zu beiden Elternteilen, es sei denn, dies steht seinem Wohl entgegen.
  (2) Jedes Kind, das dauernd oder vorübergehend aus seinem familiären Umfeld, welches die natürliche Umgebung für das Wachsen und Gedeihen aller ihrer Mitglieder, insbesondere der Kinder ist, herausgelöst ist, hat Anspruch auf besonderen Schutz und Beistand des Staates.“
* **Art 3 BVG Kinderrechte:** „Kinderarbeit ist verboten. Abgesehen von gesetzlich vorgesehenen begrenzten Ausnahmen darf das Mindestalter für den Eintritt in das Arbeitsleben das Alter, in dem die Schulpflicht endet, nicht unterschreiten.“
* **Art 4 BVG Kinderrechte:** „Jedes Kind hat das Recht auf angemessene Beteiligung und Berücksichtigung seiner Meinung in allen das Kind betreffenden Angelegenheiten, in einer seinem Alter und seiner Entwicklung entsprechenden Weise.“
* **Art 5 BVG Kinderrechte:** „(1) Jedes Kind hat das Recht auf gewaltfreie Erziehung. Körperliche Bestrafungen, die Zufügung seelischen Leides, sexueller Missbrauch und andere Misshandlungen sind verboten. Jedes Kind hat das Recht auf Schutz vor wirtschaftlicher und sexueller Ausbeutung.
  (2) Jedes Kind als Opfer von Gewalt oder Ausbeutung hat ein Recht auf angemessene Entschädigung und Rehabilitation. Das Nähere bestimmen die Gesetze.“
* **Art 6 BVG Kinderrechte:** „Jedes Kind mit Behinderung hat Anspruch auf den Schutz und die Fürsorge, die seinen besonderen Bedürfnissen Rechnung tragen. Im Sinne des Artikel 7 Abs. 1 B-VG ist die Gleichbehandlung von behinderten und nicht behinderten Kindern in allen Bereichen des täglichen Lebens zu gewährleisten.“
* **§ 137 Abs 2 ABGB** (`NOR40146724`): „Die Anwendung jeglicher Gewalt und die Zufügung körperlichen oder seelischen Leides sind unzulässig.“

## Rechtsprechung (Rechtssatz im Wortlaut)

* **VfGH G494/2015** (13. 12. 2016, ECLI:AT:VFGH:2016:G494.2015, Rechtssatz JFR_20161213_15G00494_01, Normen u.a. „BVG über die Rechte von Kindern Art2“): „Gesetzliche Maßnahmen, die den persönlichen Kontakt zwischen Eltern und Kindern an Voraussetzungen knüpfen, können einen Eingriff in das Recht auf Familienleben darstellen“.
  Das Antragsrecht Dritter bei der Regelung der Kontakte (§ 188 Abs 2 ABGB) hat der VfGH unter dem Gesichtspunkt des Art 8 EMRK geprüft und nicht aufgehoben.
* **VfGH E1993/2014** (10. 3. 2015, ECLI:AT:VFGH:2015:E1993.2014, Rechtssatz JFR_20150310_14E01993_01, zu Art 4): „Art4 BVG Kinderrechte ist nicht dahingehend zu verstehen, dass das Kind ein Recht hätte, der Anwendung von es treffenden, zwingenden gesetzlichen Bestimmungen zu widersprechen, die mit dem BVG Kinderrechte in Einklang stehen.“
* Zu Art 3, 5 und 6 hat der VfGH im RIS (Normenzeile „BVG über die Rechte von Kindern Art…“) keinen gelesenen Rechtssatz, auf den das Modell gestützt wäre; der OGH wurde nicht abgefragt.

## Modell

* **Art 2 Abs 1 (`kontaktAnspruch`, `Kontakt.deckung`):** Der Anspruch auf Kontakt zu beiden Elternteilen besteht, „es sei denn, dies steht seinem Wohl entgegen“. Die Ausnahme ist als Wertung `wohlEntgegen` (Voreinstellung offen) geführt; `kontaktAnspruch` ist ihre Verneinung (Kleene-nicht).
  Die Brücke zum ABGB (`ABGB.Obsorge.Kontakt`): Regelt man die Kontakte einvernehmlich oder gerichtlich, bleibt der Kontakt bestehen; ist er eingeschränkt oder untersagt, trägt das nur dann die Ausnahme des Art 2 Abs 1, wenn das Wohl entgegensteht. Ob die Einschränkung nach § 187 Abs 2 ABGB (Gewalt, Pflichtverletzung) sich **allein** auf diese Ausnahme stützen lässt, entscheidet das Modell nicht (`Deckung.nurDurchArt7`,
  Lesart: eine Beschränkung ohne Wohlgefährdung bräuchte die Schranke des Art 7).
* **Art 3 (`kinderarbeit`):** Ist die Schulpflicht nicht beendet (Status `kind` nach § 2 KJBG), ist der Eintritt ins Arbeitsleben verboten, außer eine gesetzlich vorgesehene **begrenzte** Ausnahme trägt ihn; ob die Ausnahme „begrenzt“ ist, ist eine Wertung (`ausnahmeOffen`, nie „gedeckt“ von selbst). Die Brücke zum KJBG ist reine Zuordnung (`kjbgAusnahme`), ändert dort nichts.
* **Art 4 (`widerspruchsrecht`):** Aus E1993/2014 folgt kein Recht, zwingenden, mit dem BVG vereinbaren Gesetzen zu widersprechen. Alles andere (etwa wie weit die Beteiligung reicht, wenn das Gesetz nicht zwingend ist) bleibt offen.
* **Art 5 (`Handlung.wirkung`):** Verbote (körperliche Bestrafung, seelisches Leid, sexueller Missbrauch, andere Misshandlungen) und Schutzrechte (wirtschaftliche und sexuelle Ausbeutung) trennt der Wortlaut; das Modell folgt ihm. § 137 Abs 2 ABGB wiederholt das Gewaltverbot auf einfachgesetzlicher Ebene (die Einordnung „körperliche Bestrafung ist ‚körperliches Leid‘“ ist eine Lesart).
* **Art 6 (`gleichbehandlung`):** Art 6 Satz 2 verweist auf Art 7 Abs 1 B-VG; das Modell setzt das Merkmal Behinderung in `BVG.Gleichheit.pruefe` ein. Der Personenkreis ist unabhängig von der Staatsbürgerschaft (`gleichbehandlung_unabhaengig_von_staatsbuergerschaft`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Alle Abwägungen sind `Wertung` mit der Voreinstellung `offen` (`wohlEntgegen`, „begrenzt“, `konform`, Rechtfertigung). Ein offener Ausgang ist nie „zulässig“: `Deckung.offen`, `Eintritt.ausnahmeOffen`, `Gleichheit.Ergebnis.offen`. Wo etwas feststeht, schlägt es das Offene: Ohne gesetzliche Ausnahme und bei nicht beendeter Schulpflicht ist die Kinderarbeit `verboten`.

## Befunde

* **Ein Kontaktausschluss trägt nur die Ausnahme des Art 2 Abs 1 oder Art 7 (`einschraenkung_traegt_ausnahme`, `Deckung.nurDurchArt7`):** Die Ausnahme „es sei denn, dies steht seinem Wohl entgegen“ deckt die Einschränkung nach § 187 Abs 2 ABGB nur, wenn das Wohl entgegensteht; steht das Gegenteil fest, bleibt nur die Schranke des Art 7.
* **Art 3 hat kein „Ende der Schulpflicht“ im BVG selbst (`kinderarbeit_ohne_ausnahme_verboten`):** Das Mindestalter hängt vom Ende der Schulpflicht ab, das einfachgesetzlich bestimmt ist (`SchPflG.Schulpflicht`); das Modell nimmt den Zustand „Schulpflicht beendet“ als Eingabe.
* **Die Leichte-Arbeit-Ausnahme des KJBG (§ 5a) ist nicht von selbst „begrenzt“ (`kjbg_5a_ist_nur_offen`):** Für ein Kind von 13 Jahren, das nach § 5a KJBG zulässig arbeitet, ergibt das Modell `ausnahmeOffen`: Die Ausnahme ist gesetzlich vorgesehen, ihre Begrenztheit ist Wertung.
* **Art 4 gibt kein Widerspruchsrecht gegen zwingendes, vereinbares Recht (`kein_widerspruch_gegen_zwingendes`):** Nach E1993/2014 nein; im Übrigen offen (`widerspruch_sonst_offen`).
* **Art 6 gilt für „jedes Kind mit Behinderung“, gleich welcher Staatsbürgerschaft (`gleichbehandlung_unabhaengig_von_staatsbuergerschaft`):** Im Modell ändert die Staatsbürgerschaft am Ergebnis von `BVG.Gleichheit.pruefe` nichts, wenn das Merkmal Behinderung angeknüpft wird (das folgt aus der Definition dort, kein Rechtssatz dazu).

## Nicht modelliert

* **Offene Frage, keine Spannung (kein Rechtssatz):** Art 7 nennt die Artikel 3 und 5 nicht („in den Artikeln 1, 2, 4 und 6“, `NOR40126411`), und Art 5 Abs 1 Satz 2 nennt Verbote („Körperliche Bestrafungen, die Zufügung seelischen Leides, sexueller Missbrauch und andere Misshandlungen sind verboten.“, `NOR40126409`). Ob Art 3 und Art 5 deshalb ohne jede Ausnahme gelten, entscheidet kein gelesener Rechtssatz; das Modell setzt für Art 5 kein Rechtfertigungsschema an (`Handlung.wirkung` gibt nur das Verbot oder Schutzrecht des Wortlauts an).
* Art 2 Abs 2 (besonderer Schutz und Beistand des Staates für herausgelöste Kinder) und Art 5 Abs 2 (Entschädigung, Rehabilitation, „Das Nähere bestimmen die Gesetze“), Art 3 Satz 1 im Einzelnen (Begriff „Kinderarbeit“), Art 6 Satz 1.
* Die Abwägung des Kindeswohls im Einzelfall, die Rechtsprechung des OGH und des EGMR, das Recht der Obsorge im Einzelnen (`ABGB.Obsorge`) und das Verhältnis zu Art 8 EMRK (`EMRK.Schutzgueter`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.KinderrechteAnspruch

open Grundlagen.Wertung

/-- **Art 2 Abs 1:** Der Anspruch auf Kontakt zu beiden Elternteilen besteht, es sei denn, das Wohl steht entgegen. `wohlEntgegen` ist die Wertung der Ausnahme. -/
def kontaktAnspruch (wohlEntgegen : Wertung) : Wertung := Wertung.nicht wohlEntgegen

/-- Brücke zu § 187 ABGB: Wie trägt der Ausgang der Kontaktregelung die Schranke des Art 2 Abs 1? -/
inductive Deckung where
  /-- Der Kontakt wird nicht beschränkt (einvernehmliche oder gerichtliche Regelung). -/
  | keineBeschraenkung
  /-- Die Ausnahme „es sei denn, dies steht seinem Wohl entgegen“ trägt die Einschränkung. -/
  | durchAusnahme
  /-- Das Wohl steht nicht entgegen: Nur die Schranke des Art 7 könnte die Einschränkung tragen (nicht entschieden). -/
  | nurDurchArt7
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Deckung des Kontaktausgangs nach § 187 ABGB durch Art 2 Abs 1 (Lesart, siehe Kopf). -/
def Deckung.von (k : ABGB.Obsorge.Kontakt) (wohlEntgegen : Wertung) : Deckung :=
  match k with
  | .einvernehmlich => .keineBeschraenkung
  | .gerichtlicheRegelung => .keineBeschraenkung
  | .eingeschraenktOderUntersagt =>
    match wohlEntgegen with
    | .ja => .durchAusnahme
    | .nein => .nurDurchArt7
    | .offen => .offen

/-- Ein Kontaktausschluss trägt die Ausnahme nur, wenn das Wohl entgegensteht. -/
theorem einschraenkung_traegt_ausnahme (w : Wertung) :
    Deckung.von .eingeschraenktOderUntersagt w = .durchAusnahme ↔ w = .ja := by
  cases w <;> simp [Deckung.von]

/-- Kontakt ohne Beschränkung braucht keine Ausnahme. -/
theorem ohne_einschraenkung_keine_ausnahme (k : ABGB.Obsorge.Kontakt) (h : k ≠ .eingeschraenktOderUntersagt) (w : Wertung) :
    Deckung.von k w = .keineBeschraenkung := by
  cases k <;> simp_all [Deckung.von]

/-- Nicht-Leerheit: Der Anspruch besteht (`ja`), ist verneint (`nein`) oder offen. -/
theorem kontaktAnspruch_ausgaenge :
    kontaktAnspruch .nein = .ja ∧ kontaktAnspruch .ja = .nein ∧ kontaktAnspruch .offen = .offen := by
  decide

/-! ## Art 3: Kinderarbeit -/

/-- Ausgang der Prüfung des Art 3 für den Eintritt ins Arbeitsleben. -/
inductive Eintritt where
  /-- Die Person ist nicht (mehr) Kind im Sinn des KJBG: Das Mindestalter ist erreicht. -/
  | mindestalterErreicht
  /-- Keine Kinderarbeit nach § 4 Abs 2 KJBG (Unterricht, Erziehung, eigenes Kind im Haushalt); ob das dem Verfassungsbegriff entspricht, ist offen und nicht modelliert. -/
  | keineKinderarbeit
  /-- Eine gesetzliche Ausnahme besteht; ob sie „begrenzt“ ist, ist eine Wertung (nicht entschieden). -/
  | ausnahmeOffen
  /-- Kinderarbeit ohne gesetzliche Ausnahme: verboten. -/
  | verboten
  deriving DecidableEq, Repr

/-- Art 3: `schulpflichtBeendet`, `ausnahme`: besteht eine gesetzlich vorgesehene Ausnahme? `ausnahme = false` heißt: Es steht fest, dass keine besteht (der Aufrufer hat das Gesetz geprüft), nicht „unbekannt“;
    nur dann ist das Ergebnis `verboten`. Ob die Tätigkeit „Kinderarbeit“ im Sinn des Art 3 ist (Gegenbeispiel § 4 Abs 2 KJBG), prüft diese Funktion nicht (dazu `kjbgAusnahme`). -/
def kinderarbeit (schulpflichtBeendet : Bool) (alter : Nat) (ausnahme : Bool) : Eintritt :=
  if KJBG.Altersgrenzen.status alter schulpflichtBeendet = .kind then
    if ausnahme then .ausnahmeOffen else .verboten
  else .mindestalterErreicht

/-- Brücke zum KJBG: Eine Beschäftigung nach § 5a KJBG als gesetzliche Ausnahme (Einordnung des Aufrufers). -/
def kjbgAusnahme (schulpflichtBeendet : Bool) (b : KJBG.Altersgrenzen.Beschaeftigung) : Eintritt :=
  if KJBG.Altersgrenzen.status b.alter schulpflichtBeendet = .kind then
    if b.keineKinderarbeitNach4Abs2 then .keineKinderarbeit
    else if b.zulaessig then .ausnahmeOffen
    else .verboten
  else .mindestalterErreicht

/-- Ohne gesetzliche Ausnahme ist Kinderarbeit (Schulpflicht nicht beendet, minderjährig) verboten. -/
theorem kinderarbeit_ohne_ausnahme_verboten :
    kinderarbeit false 13 false = .verboten ∧ kinderarbeit false 17 false = .verboten := by
  decide

/-- Nach Ende der Schulpflicht (ab 15, minderjährig) oder bei Volljährigkeit ist das Mindestalter erreicht. -/
theorem schulpflicht_beendet_erreicht :
    kinderarbeit true 15 false = .mindestalterErreicht ∧ kinderarbeit true 20 false = .mindestalterErreicht := by
  decide

/-- Eine Ausnahme macht die Arbeit nie von selbst zulässig (`offen`, nicht „gedeckt“). -/
theorem ausnahme_ist_nur_offen : kinderarbeit false 13 true = .ausnahmeOffen := by decide

/-- Ein 13-Jähriger, der nach § 5a KJBG zulässig arbeitet (15 Uhr, eine Stunde, Zustimmung): `ausnahmeOffen`. Um 20:30 Uhr: `verboten`. -/
theorem kjbg_5a_ist_nur_offen :
    kjbgAusnahme false ⟨13, false, true, 1, 5, false, Grundlagen.Uhrzeit.um 15 0, true⟩ = .ausnahmeOffen ∧
    kjbgAusnahme false ⟨13, false, true, 1, 5, false, Grundlagen.Uhrzeit.um 20 30, true⟩ = .verboten := by
  decide

/-! ## Art 4: Beteiligung -/

/-- Folgt aus Art 4 ein Recht, einer das Kind treffenden Bestimmung zu widersprechen? Nach VfGH E1993/2014 **nein**, wenn die Bestimmung zwingend ist und mit dem BVG in Einklang steht; sonst nicht entschieden. -/
def widerspruchsrecht (zwingend : Bool) (konform : Wertung) : Wertung :=
  match zwingend, konform with
  | true, .ja => .nein
  | _, _ => .offen

/-- E1993/2014: Kein Widerspruchsrecht gegen zwingende, konforme Bestimmungen. -/
theorem kein_widerspruch_gegen_zwingendes : widerspruchsrecht true .ja = .nein := by decide

/-- Sonst bleibt es offen (nicht „besteht“, nicht „besteht nicht“). -/
theorem widerspruch_sonst_offen (z : Bool) (k : Wertung) (h : ¬(z = true ∧ k = .ja)) : widerspruchsrecht z k = .offen := by
  cases z <;> cases k <;> simp_all [widerspruchsrecht]

/-! ## Art 5: Gewaltfreie Erziehung -/

/-- Handlungen, die Art 5 Abs 1 nennt. -/
inductive Handlung where
  | koerperlicheBestrafung
  | seelischesLeid
  | sexuellerMissbrauch
  | andereMisshandlung
  | wirtschaftlicheAusbeutung
  | sexuelleAusbeutung
  deriving DecidableEq, Repr

/-- Wirkung nach dem Wortlaut des Art 5 Abs 1. -/
inductive Wirkung where
  /-- „… sind verboten.“ -/
  | verboten
  /-- „Jedes Kind hat das Recht auf Schutz vor …“ -/
  | schutzrecht
  deriving DecidableEq, Repr

/-- Art 5 Abs 1: Satz 2 nennt die ersten vier als verboten, Satz 3 die Ausbeutung als Gegenstand eines Schutzrechts. -/
def Handlung.wirkung : Handlung → Wirkung
  | .koerperlicheBestrafung | .seelischesLeid | .sexuellerMissbrauch | .andereMisshandlung => .verboten
  | .wirtschaftlicheAusbeutung | .sexuelleAusbeutung => .schutzrecht

/-- Körperliche Bestrafung ist verboten (Art 5 Abs 1 Satz 2). **Setzung (`rfl`):** `Handlung.wirkung` ordnet die Handlungen nach dem Wortlaut zu; der Satz beweist keine Rechtsfrage. -/
theorem koerperliche_bestrafung_verboten : Handlung.koerperlicheBestrafung.wirkung = .verboten := rfl

/-- Ausbeutung ist nach dem Wortlaut ein Schutzrecht, kein „Verbot“ im Satz 2. **Setzung (`rfl`):** Zuordnung nach dem Wortlaut, kein Beweis einer Rechtsfrage. -/
theorem ausbeutung_schutzrecht :
    Handlung.wirtschaftlicheAusbeutung.wirkung = .schutzrecht ∧ Handlung.sexuelleAusbeutung.wirkung = .schutzrecht := ⟨rfl, rfl⟩

/-! ## Art 6: Kind mit Behinderung -/

/-- Art 6 Satz 2 iVm Art 7 Abs 1 B-VG: Gleichbehandlung behinderter und nicht behinderter Kinder, geprüft mit dem Merkmal Behinderung in `BVG.Gleichheit`. -/
def gleichbehandlung (staatsbuerger differenziert : Bool) (vergleichbar rechtfertigung : Wertung) : Gleichheit.Ergebnis :=
  Gleichheit.pruefe { staatsbuerger := staatsbuerger, anknuepfung := some .behinderung, differenziert := differenziert,
                       vergleichbar := vergleichbar, rechtfertigung := rechtfertigung }

/-- Die Staatsbürgerschaft ändert beim Merkmal Behinderung nichts am Ergebnis. -/
theorem gleichbehandlung_unabhaengig_von_staatsbuergerschaft (d : Bool) (v r : Wertung) :
    gleichbehandlung true d v r = gleichbehandlung false d v r := by
  cases d <;> cases v <;> cases r <;> rfl

/-- Nicht-Leerheit: Eine Differenzierung bei vergleichbarer Lage ohne Rechtfertigung ist verboten (Quelle: Satz 3), offen, solange die Rechtfertigung offen ist. -/
example : gleichbehandlung true true .ja .nein = .verboten .satz3 ∧ gleichbehandlung true true .ja .offen = .offen .rechtfertigung := by
  decide

end AustrianLawLean.BVG.KinderrechteAnspruch
