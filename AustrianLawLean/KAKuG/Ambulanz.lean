import AustrianLawLean.Grundlagen.Wertung

/-!
# Behandlung in der Spitalsambulanz (§§ 24 Abs 5, 26 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 24 (`NOR40211928`), § 26 (`NOR40258577`), § 40 (`NOR40211933`).

* **Pflicht zur Behandlung:** Die Ambulanz muss in acht Fällen behandeln, etwa bei erster ärztlicher Hilfe, zur nötigen Nachbehandlung oder wenn es die Untersuchung in der Nähe nicht ausreichend gibt.
* **Vorsorge:** Vorsorgeuntersuchungen darf das Spital anbieten, muss aber nicht.
* **Auslagern:** Das Spital darf die Aufgabe durch Vertrag anderen Spitälern oder Gruppenpraxen übertragen, das Land muss zustimmen.
* **Befund:** Der Abschlussbericht der Ambulanz gilt als Entlassungsbrief.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 26 gilt in dieser Fassung seit 1. Jänner 2024, § 24 seit 1. Jänner 2020. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §26`, dazu Entscheidungstexte der Landesverwaltungsgerichte (keine Treffer).

* **VwGH 19. 1. 2017, Ra 2016/08/0114, und 13. 12. 2005, 2003/11/0055:** Spitalsambulanzen ergänzen die niedergelassenen Ärzte und kommen erst nach ihnen. Unpassende Ordinationszeiten, schlechte Ausstattung oder fehlende Arztwahl können die Ambulanz nach Abs 1 Z 3 rechtfertigen.

## Zweifel

* **Private Spitäler:** § 40 Abs 1 lit c erklärt § 26 für anwendbar. Das Modell liest das so, dass auch private allgemeine und Sonderkrankenanstalten in diesen Fällen behandeln müssen. § 26 selbst spricht nur von öffentlichen.
* **Andere Anlässe:** Abs 1 sagt nicht, dass die Ambulanz sonst niemanden behandeln darf. Das Ergebnis ist `offen`.
* **Vertrag mit einer Einzelordination:** Abs 3 nennt sie nicht. Das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p26/abs2/satz2: Anzeige an die Landesregierung, wenn das Spital mit Vorsorgeuntersuchungen beginnt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 24 Abs 5, 26 KAKuG: Wann die Spitalsambulanz behandeln muss, Vorsorge, Auslagerung, Abschlussbericht, VwGH Ra 2016/08/0114 | `ambulanz_muss_behandeln`, `ambulanz_nachbehandlung`, `ambulanz_auslagern`

namespace AustrianLawLean.KAKuG.Ambulanz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Warum jemand in die Ambulanz kommt, der nicht stationär aufgenommen werden muss. -/
inductive Anlass where
  /-- Erste ärztliche Hilfe (Z 1). -/
  | ersteHilfe
  /-- Behandlung nach erster Hilfe oder nach einem Aufenthalt in diesem Spital (Z 2). `hierNoetig`: Sie muss im Interesse des Patienten in diesem Spital stattfinden. -/
  | nachbehandlung (hierNoetig : Wertung)
  /-- Untersuchung oder Behandlung mit besonderer Ausstattung (Z 3). `sonstUnzureichend`: In angemessener Entfernung vom Wohnort gibt es sie außerhalb des Spitals nicht geeignet oder nicht ausreichend. -/
  | besondereAusstattung (sonstUnzureichend : Wertung)
  /-- Befunde vor einer Aufnahme (Z 4). `zugewiesen`: Ein Arzt oder Zahnarzt hat zugewiesen. -/
  | befundVorAufnahme (zugewiesen : Bool)
  /-- Im Zusammenhang mit einer Spende von Organen, Gewebe oder Blut (Z 5). -/
  | spende
  /-- Klinische Prüfung eines Arzneimittels oder Medizinprodukts (Z 6). -/
  | klinischePruefung
  | fortpflanzungsmedizin
  /-- Weitere Aufgabe aus der Verordnung zum Strukturplan (Z 8). -/
  | aufgabeLautPlan
  /-- Vorsorgeuntersuchung (Abs 2). -/
  | vorsorge
  | anderer
  deriving DecidableEq, Repr

/-- Was für die Ambulanz gilt. -/
inductive Pflicht where
  | muss
  /-- Sie darf. Dass sie damit beginnt, zeigt sie der Landesregierung an. -/
  | darf
  /-- § 26 regelt es nicht, oder es hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2: Muss die Ambulanz behandeln? `passendesSpital`: allgemeine Krankenanstalt oder Sonderkrankenanstalt. Vorausgesetzt ist, dass die Behandlung für den Zweck notwendig ist und keine stationäre Aufnahme nötig ist.
    * @key 10010285/p26/abs1/satz1
    * @key 10010285/p26/abs1/z1
    * @key 10010285/p26/abs1/z2
    * @key 10010285/p26/abs1/z3
    * @key 10010285/p26/abs1/z4
    * @key 10010285/p26/abs1/z5
    * @key 10010285/p26/abs1/z6
    * @key 10010285/p26/abs1/z7
    * @key 10010285/p26/abs1/z8
    * @key 10010285/p26/abs1/s1
    * @key 10010285/p26/abs2/satz1 -/
def behandeln (passendesSpital : Bool) (a : Anlass) : Pflicht :=
  if passendesSpital then (match a with
    | .ersteHilfe | .spende | .klinischePruefung | .fortpflanzungsmedizin | .aufgabeLautPlan => .muss
    | .nachbehandlung noetig | .besondereAusstattung noetig => if noetig = .ja then .muss else .offen
    | .befundVorAufnahme zugewiesen => if zugewiesen then .muss else .offen
    | .vorsorge => .darf
    | .anderer => .offen)
  else .offen

/-- **Wann die Ambulanz behandeln muss:** erste Hilfe, Spenden, klinische Prüfungen, Fortpflanzungsmedizin, Aufgaben aus dem Plan und Befunde vor einer Aufnahme, wenn ein Arzt zugewiesen hat. Vorsorge darf sie anbieten. -/
theorem ambulanz_muss_behandeln :
    [Anlass.ersteHilfe, .spende, .klinischePruefung, .fortpflanzungsmedizin, .aufgabeLautPlan, .befundVorAufnahme true].all (fun a => behandeln true a == .muss && behandeln false a == .offen) = true ∧
    behandeln true (.befundVorAufnahme false) = .offen ∧ behandeln true .vorsorge = .darf ∧ behandeln true .anderer = .offen := by decide

/-- **Nachbehandlung und besondere Geräte:** Die Ambulanz muss behandeln, wenn es in diesem Spital sein muss oder wenn es die Untersuchung sonst in der Nähe nicht ausreichend gibt. -/
theorem ambulanz_nachbehandlung :
    behandeln true (.nachbehandlung .ja) = .muss ∧ behandeln true (.nachbehandlung .nein) = .offen ∧ behandeln true (.besondereAusstattung .ja) = .muss ∧ behandeln true (.besondereAusstattung .nein) = .offen := by decide

/-- Mit wem das Spital einen Vertrag schließt. -/
inductive Partner where
  | anderesSpital
  | gruppenpraxis
  /-- Andere Form der Zusammenarbeit von Ärzten. -/
  | aerztlicheKooperation
  /-- Einzelner Arzt oder jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 26 Abs 3: Kann das Spital die Aufgabe der Ambulanz durch diesen Vertrag erfüllen? `vorschriftenGesichert`: Der Vertrag stellt sicher, dass das KAKuG eingehalten wird. `genehmigt`: Die Landesregierung hat ihn genehmigt.
    * @key 10010285/p26/abs3/satz1
    * @key 10010285/p26/abs3/satz2
    * @key 10010285/p26/abs3/satz3 -/
def auslagern (vorschriftenGesichert : Wertung) (genehmigt : Bool) (p : Partner) : Wertung :=
  und (ofBool genehmigt) <| und vorschriftenGesichert <| if p = .anderer then .offen else .ja

/-- **Ambulanz auslagern:** Möglich ist das mit anderen Spitälern, Gruppenpraxen und ähnlichen Zusammenschlüssen von Ärzten, wenn das Land den Vertrag genehmigt. -/
theorem ambulanz_auslagern :
    [Partner.anderesSpital, .gruppenpraxis, .aerztlicheKooperation].all (fun p => auslagern .ja true p == .ja && auslagern .ja false p == .nein && auslagern .nein true p == .nein) = true ∧ auslagern .ja true .anderer = .offen := by decide

/-- § 24 Abs 5: Gilt der Abschlussbericht der Ambulanz als Entlassungsbrief? Dann gelten die Regeln über Inhalt, Empfänger und die Warnung bei vorzeitigem Abbruch sinngemäß. § 40 nennt Abs 5 für private Spitäler nicht, dort ist es `offen`.
    * @key 10010285/p24/abs5/satz1
    * @key 10010285/p24/abs5/satz2 -/
def abschlussberichtIstEntlassungsbrief (oeffentlich : Bool) : Wertung := if oeffentlich then .ja else .offen

/-- **Bericht der Ambulanz:** Im öffentlichen Spital zählt er wie ein Entlassungsbrief. -/
theorem ambulanzbericht : abschlussberichtIstEntlassungsbrief true = .ja ∧ abschlussberichtIstEntlassungsbrief false = .offen := by decide

end AustrianLawLean.KAKuG.Ambulanz
