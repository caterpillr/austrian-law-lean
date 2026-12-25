import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Anstalten, Strafzeitgrenzen und Vollzugsort (§§ 8 bis 10 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 8 (`NOR12028168`),
§ 9 (`NOR40281186`), seit 1. November 2026, davor `NOR40203086`, und § 10 (`NOR40281187`), seit 1. November 2026, davor `NOR40203087`.
Die Änderungen von 2026 an §§ 9 und 10 betreffen nur die Bezeichnung des Bundesministeriums; an den Rechenregeln ändern sie nichts.

Zitate:
* **§ 8 StVG:**
  * § 8 Abs 1: „Gerichtliche Freiheitsstrafen sind in Strafvollzugsanstalten und gerichtlichen Gefangenenhäusern zu vollziehen, soweit in diesem Bundesgesetz nichts anderes bestimmt wird.“
  * § 8 Abs 2 Satz 1: „Die Strafvollzugsanstalten sind als allgemeine Anstalten oder als Sonderanstalten zu führen.“
  * § 8 Abs 2 Satz 2: „In den allgemeinen Anstalten und den gerichtlichen Gefangenenhäusern ist nach Maßgabe des § 9 der Strafvollzug an allen Strafgefangenen durchzuführen, soweit für diesen Vollzug nicht Sonderanstalten eingerichtet sind.“
  * § 8 Abs 3 Satz 1: „Als Sonderanstalten sind die nachfolgenden Anstalten zu errichten und zu erhalten:“
  * § 8 Abs 3 Z 1: „zur Durchführung des Erstvollzuges (§ 127);“
  * § 8 Abs 3 Z 2: „zur Durchführung des Strafvollzuges an Strafgefangenen, die wegen einer fahrlässig begangenen strafbaren Handlung verurteilt worden sind (§ 128);“
  * § 8 Abs 3 Z 3: „zur Durchführung des Strafvollzuges an Strafgefangenen, die an Lungentuberkulose erkrankt sind;“
  * § 8 Abs 3 Z 4: „zur Durchführung des Strafvollzuges an Strafgefangenen, die sich wegen ihrer psychischen Besonderheiten nicht für den allgemeinen Vollzug eignen (§ 129).“
  * § 8 Abs 4 Satz 1: „Die Anstalten sind als Männer- oder Frauenanstalten oder so zu führen, daß die in derselben Anstalt angehaltenen männlichen und weiblichen Strafgefangenen voneinander getrennt sind.“
  * § 8 Abs 4 Satz 2: „Soweit bestimmte Strafgefangene in besonderen Abteilungen der Anstalten anzuhalten sind, dürfen die Einzelunterbringung in einer besonders gesicherten Zelle (§ 103 Abs. 2 Z. 4), die Anhaltung in einem besonderen Einzelraum (§ 114 Abs. 1) und die Absonderung in einem besonderen Einzelraum (§ 116 Abs. 2) gleichwohl in Räumen vollzogen werden, die sonst auch für andere Strafgefangene bestimmt sind.“
* **§ 9 StVG:**
  * § 9 Abs 1: „Freiheitsstrafen, deren Strafzeit achtzehn Monate übersteigt, sind in der nach § 134 zu bestimmenden Strafvollzugsanstalt zu vollziehen; bis zur Bestimmung der zuständigen Strafvollzugsanstalt ist der Strafvollzug jedoch im Gefangenenhaus (Justizanstalt eines Landesgerichtes) einzuleiten.“
  * § 9 Abs 2 Satz 1: „Freiheitsstrafen, deren Strafzeit achtzehn Monate nicht übersteigt, sind in den Gefangenenhäusern oder in Strafvollzugsanstalten, Freiheitsstrafen, deren Strafzeit drei Monate nicht übersteigt, ausschließlich in den Gefangenenhäusern zu vollziehen.“
  * § 9 Abs 2 Satz 2: „Sind Strafen in einer Strafvollzugsanstalt zu vollziehen, die für die Einleitung des Strafvollzuges nicht eingerichtet ist, so ist der Strafvollzug im Gefangenenhaus eines Gerichtshofes einzuleiten.“
  * § 9 Abs 2 Satz 3: „Das gleiche gilt, wenn es dem Verurteilten im Hinblick auf die Entfernung zwischen seinem Wohnsitz oder Aufenthalt (Abs. 3) und der Strafvollzugsanstalt offenbar nicht zumutbar ist, die Strafe in der Strafvollzugsanstalt anzutreten.“
  * § 9 Abs 3 Satz 1: „Ist der Vollzug einer Freiheitsstrafe im Gefangenenhaus einzuleiten oder durchzuführen, so ist örtlich zuständig das Gefangenenhaus desjenigen Landesgerichtes, in dessen Sprengel der Verurteilte seinen Wohnsitz hat.“
  * § 9 Abs 3 Satz 2: „Hat der Verurteilte keinen inländischen Wohnsitz, so ist der gewöhnliche Aufenthalt des Verurteilten, in Ermangelung eines solchen Aufenthaltes im Inland aber jeder andere Aufenthalt des Verurteilten im Inland maßgebend.“
  * § 9 Abs 3 Satz 3: „Ist der Verurteilte in gerichtlicher Haft, so ist an Stelle des Wohnsitzes, gewöhnlichen Aufenthaltes oder Aufenthaltes der Ort der Haft maßgebend.“
  * § 9 Abs 4 Satz 1: „Besteht für einen Verurteilten kein nach Abs. 3 örtlich zuständiges Gefangenenhaus, so ist der Sitz des Gerichtes maßgebend, das in erster Instanz erkannt hat.“
  * § 9 Abs 4 Satz 2: „Liegt der Wohnsitz oder Aufenthalt im Sprengel des Landesgerichtes Steyr, so ist jedoch das Gefangenenhaus Linz örtlich zuständig.“
  * § 9 Abs 5 Satz 1: „Das Bundesministerium für Justiz hat durch Verordnung die Sprengel der Anstalten zum Vollzug von Freiheitsstrafen unter Bedachtnahme auf die Grundsätze des Strafvollzuges so festzusetzen, daß die zur Verfügung stehenden Einrichtungen am besten ausgenützt werden können.“
  * § 9 Abs 5 Satz 2: „(___________ Anm. 1: Art. III Z 4 lit. b des Strafrechtsänderungsgesetzes 2008, BGBl. I Nr. 109/2007, lautet: … Im Abs. 2 entfallen jeweils die Worte … der Gerichtshöfe … und die Worte … des Gerichtshofes … . … .“
  * § 9 Abs 5 Satz 3: „Der zweite Teil der Novellierungsanordnung konnte nicht eingearbeitet werden.)“
* **§ 10 StVG:**
  * § 10 Abs 1 Satz 1: „Das Bundesministerium für Justiz hat allgemein oder im Einzelfall die Zuständigkeit einer anderen als der nach § 9 zuständigen Anstalt anzuordnen,“
  * § 10 Abs 1 Z 1: „wenn dies unter Bedachtnahme auf die Grundsätze des Strafvollzuges (§ 20) zur besseren Ausnützung der Vollzugseinrichtungen oder aus Gründen der Sicherheit des Strafvollzuges zweckmäßig ist oder“
  * § 10 Abs 1 Z 2: „wenn dadurch die Wiedereingliederung des Verurteilten in die Gesellschaft gefördert wird und weder das Erfordernis einer zweckmäßigen Ausnützung der Vollzugseinrichtungen noch Gründe der Sicherheit des Strafvollzuges entgegenstehen.“
  * § 10 Abs 1a: „Während offener Beschwerdefrist nach Zustellung eines Bescheides über ein Ansuchen um Strafvollzugsortsänderung nach Abs. 1 Z 2 sowie während anhängigen Beschwerdeverfahrens wegen eines solchen Bescheides ist die Einbringung eines weiteren Ansuchens nach Abs. 1 Z 2 nicht zulässig.“
  * § 10 Abs 2 Satz 1: „Freiheitsstrafen, deren Strafzeit drei Monate nicht übersteigt, dürfen nur dann in Strafvollzugsanstalten vollzogen werden, wenn dadurch keine Beeinträchtigung der Zwecke des Strafvollzuges zu besorgen ist und“
  * § 10 Abs 2 Z 1: „der Verurteilte damit einverstanden ist oder“
  * § 10 Abs 2 Z 2: „dies dem Verurteilten auch ohne sein Einverständnis nach seinen persönlichen Verhältnissen und unter Berücksichtigung der Entfernung zwischen seinem Wohnsitz oder Aufenthalt (§ 9 Abs. 3 StVG) und der Strafvollzugsanstalt nicht unzumutbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `StVG §8` (2 Treffer), `§9` (1), `§10` (3) in der Justiz; VwGH zu § 9 (6 Treffer) und § 10 (33 Treffer), VfGH zu § 10 (4 Treffer). Alle VwGH-Sätze stammen aus der Zeit
vor der Einrichtung der Verwaltungsgerichte (bis 2013); seither entscheidet über Beschwerden gegen Bescheide des Bundesministeriums das Oberlandesgericht Wien (§ 16a Abs 1 Z 2).

* **RS0087290 (OGH):** Mehrere Strafen sind für die Wahl der Anstalt zusammenzurechnen (siehe `StVG.Begriffe.strafblockZeit`).
* **RS0087466 und RS0087464 (OGH):** Die Bestimmung und Änderung der Anstalt ist Sache des Bundesministeriums, nicht des Gerichtes; die Einleitung darf nicht davon abhängig gemacht werden.
* **VwGH 95/20/0750 und 2003/20/0222 (frühere Rechtslage):** Ein Strafgefangener mit mehr als einjähriger Strafe hat ein subjektives Recht auf Entscheidung über den Antrag nach § 10 Abs 1 Z 2.
* **VwGH 2005/06/0072 (frühere Rechtslage):** Auf die Erledigung des Antrags auf Vollzugsortsänderung besteht ein Rechtsanspruch; dieser Rechtssatz nennt keine Mindeststrafzeit.
* **VwGH 2003/20/0275 (frühere Rechtslage):** Der bloße Hinweis auf ‚begrenzte Platzkapazität‘ begründet die Ablehnung nicht.
* **VfGH B245/85 und B696/86:** Ein Recht, in einer bestimmten Anstalt angehalten zu werden, gibt es nicht; **VfGH G13/95** betraf ein befristetes Sondergesetz.
* **VwGH 2011/01/0233:** Die nach § 9 zuständige Anstalt wird in der Vollzugsanordnung bestimmt.

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Recht auf Entscheidung, nicht auf eine Anstalt.** Aus § 10 Abs 1 Z 2 folgt ein Anspruch auf Entscheidung, aber kein Anspruch auf eine bestimmte Anstalt. `andereAnstaltAnzuordnen` rechnet nur die Voraussetzungen.

## Befunde

* **Bis drei Monate grundsätzlich nur das Gefangenenhaus, über achtzehn Monate nur die Strafvollzugsanstalt (`stvgStrafzeitGrenzenDerAnstalt`).**
* **Gefangenenhaus des Sprengels Steyr ist Linz (`stvgSteyrNachLinz`).**

**Annahme:** Der Wohnsitz oder Aufenthalt wird als Sprengel eines Landesgerichtes angegeben. Die Steyr-Regel wird auf Wohnsitz und Aufenthalt angewandt, nicht auf den Haftort (Lesart).

## Nicht modelliert

* Die Verordnung über die Sprengel (§ 9 Abs 5), die Klassifizierung (§ 134) und die einzelnen Vollzugsformen der Sonderanstalten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 10 StVG (Anstaltsarten, Strafzeitgrenzen, örtliche Zuständigkeit, Änderung des Vollzugsortes), OGH RS0087290, RS0087466, RS0087464 | `stvgStrafzeitGrenzenDerAnstalt`, `stvgSteyrNachLinz`, `stvgWeiteresAnsuchenGesperrt`

namespace AustrianLawLean.StVG.Anstalten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/-! ## § 8: Anstaltsarten -/

/-- Art der Anstalt.
@key p8/abs1
@key p8/abs2/satz1 -/
inductive Anstaltsart where
  /-- Gerichtliches Gefangenenhaus (Justizanstalt eines Landesgerichtes). -/
  | gefangenenhaus
  /-- Strafvollzugsanstalt (allgemeine oder Sonderanstalt). -/
  | strafvollzugsanstalt
  deriving DecidableEq, Repr

/-- Die Gruppen, für die Sonderanstalten zu führen sind.
@key p8/abs3/satz1
@key p8/abs3/z1
@key p8/abs3/z2
@key p8/abs3/z3
@key p8/abs3/z4 -/
inductive Sondergruppe where
  /-- Erstvollzug (§ 127). -/
  | erstvollzug
  /-- Wegen fahrlässiger Tat verurteilt (§ 128). -/
  | fahrlaessig
  /-- An Lungentuberkulose erkrankt. -/
  | lungentuberkulose
  /-- Wegen psychischer Besonderheiten nicht für den allgemeinen Vollzug geeignet (§ 129). -/
  | psychischeBesonderheiten
  deriving DecidableEq, Repr

/-- Wird an dieser Gruppe in einer allgemeinen Anstalt vollzogen? Soweit für sie keine Sonderanstalt eingerichtet ist.
@key p8/abs2/satz2 -/
def inAllgemeinerAnstalt (_g : Option Sondergruppe) (sonderanstaltEingerichtet : Bool) : Bool :=
  match _g with
  | none => true
  | some _ => !sonderanstaltEingerichtet

/-- Männer und Frauen: entweder getrennte Anstalten oder Trennung innerhalb der Anstalt.
@key p8/abs4/satz1 -/
def geschlechtertrennungGewahrt (anstaltNurEinGeschlecht getrenntInnerhalb : Bool) : Bool :=
  anstaltNurEinGeschlecht || getrenntInnerhalb

/-- Maßnahmen, die trotz einer Abteilung in Räumen für andere vollzogen werden dürfen. -/
inductive Einzelmassnahme where
  /-- Einzelunterbringung in einer besonders gesicherten Zelle (§ 103 Abs 2 Z 4). -/
  | gesicherteZelle
  /-- Anhaltung in einem besonderen Einzelraum (§ 114 Abs 1). -/
  | einzelraum
  /-- Absonderung in einem besonderen Einzelraum (§ 116 Abs 2). -/
  | absonderung
  /-- Eine andere Maßnahme. -/
  | andere
  deriving DecidableEq, Repr

/-- Darf die Maßnahme in Räumen vollzogen werden, die sonst auch für andere Strafgefangene bestimmt sind?
@key p8/abs4/satz2 -/
def inAnderenRaeumenZulaessig (m : Einzelmassnahme) : Bool :=
  match m with
  | .andere => false
  | _ => true

/-! ## § 9: Strafzeitgrenzen und örtliche Zuständigkeit -/

/-- Zulässige Anstaltsarten nach der Strafzeit: über 18 Monate die Strafvollzugsanstalt, bis 18 Monate beide, bis 3 Monate nur das Gefangenenhaus (zur Ausnahme § 10 Abs 2).
@key p9/abs1
@key p9/abs2/satz1 -/
def zulaessigeAnstalten (s : Strafzeit) : List Anstaltsart :=
  if s.uebersteigt 18 then [.strafvollzugsanstalt]
  else if s.uebersteigt 3 then [.gefangenenhaus, .strafvollzugsanstalt]
  else [.gefangenenhaus]

/-- Ist der Vollzug zunächst im Gefangenenhaus einzuleiten? Über 18 Monate, bis die Anstalt bestimmt ist; sonst, wenn die Strafvollzugsanstalt für die Einleitung nicht eingerichtet ist oder
der Antritt dort wegen der Entfernung offenbar nicht zumutbar ist.
@key p9/abs2/satz2
@key p9/abs2/satz3
@nicht-modelliert p9/abs2/satz4: Anmerkung des RIS -/
def einleitungImGefangenenhaus (s : Strafzeit) (inStrafvollzugsanstalt anstaltBestimmt eingerichtetFuerEinleitung : Bool) (entfernungOffenbarUnzumutbar : Wertung) : Wertung :=
  if s.uebersteigt 18 && !anstaltBestimmt then .ja
  else if inStrafvollzugsanstalt then
    Wertung.oder (Wertung.ofBool (!eingerichtetFuerEinleitung)) entfernungOffenbarUnzumutbar
  else .nein

/-- Sprengel eines Landesgerichtes. -/
inductive Sprengel where
  | linz
  | steyr
  /-- Ein anderer, mit Namen. -/
  | anderer (name : String)
  deriving DecidableEq, Repr

/-- Die Steyr-Regel: Wohnsitz oder Aufenthalt im Sprengel Steyr führt nach Linz. -/
def steyrNachLinz (s : Sprengel) : Sprengel :=
  if s = .steyr then .linz else s

/-- Örtlich zuständiges Gefangenenhaus: bei Haft der Ort der Haft; sonst Wohnsitz, dann gewöhnlicher Aufenthalt, dann jeder andere Aufenthalt im Inland; fehlt alles, der Sitz des Erstgerichtes.
@key p9/abs3/satz1
@key p9/abs3/satz2
@key p9/abs3/satz3
@key p9/abs4/satz1
@key p9/abs4/satz2
@nicht-modelliert p9/abs5/satz1: Auftrag zur Sprengelverordnung des Bundesministeriums
@nicht-modelliert p9/abs5/satz2: Anmerkung des RIS zu einer nicht eingearbeiteten Novellierungsanordnung
@nicht-modelliert p9/abs5/satz3: Anmerkung des RIS -/
def zustaendigesGefangenenhaus (haftort wohnsitz gewoehnlicherAufenthalt sonstigerAufenthalt : Option Sprengel) (erstgericht : Sprengel) : Sprengel :=
  match haftort with
  | some h => h
  | none =>
    match wohnsitz.or (gewoehnlicherAufenthalt.or sonstigerAufenthalt) with
    | some o => steyrNachLinz o
    | none => erstgericht

/-! ## § 10: Anordnung einer anderen Zuständigkeit -/

/-- Ist eine andere als die nach § 9 zuständige Anstalt anzuordnen? Z 1: zur Ausnützung der Einrichtungen oder aus Sicherheit zweckmäßig; Z 2: fördert die Wiedereingliederung, ohne dass Ausnützung oder Sicherheit entgegenstehen.
@key p10/abs1/satz1
@key p10/abs1/z1
@key p10/abs1/z2 -/
def andereAnstaltAnzuordnen (zweckmaessig wiedereingliederungGefoerdert ausnuetzungEntgegen sicherheitEntgegen : Wertung) : Wertung :=
  Wertung.oder zweckmaessig
    (Wertung.und wiedereingliederungGefoerdert (Wertung.und (Wertung.nicht ausnuetzungEntgegen) (Wertung.nicht sicherheitEntgegen)))

/-- Darf ein weiteres Ansuchen nach Abs 1 Z 2 eingebracht werden? Nicht während der offenen Beschwerdefrist nach Zustellung eines Bescheides und nicht während des Beschwerdeverfahrens.
@key p10/abs1a -/
def weiteresAnsuchenZulaessig (beschwerdefristOffen beschwerdeverfahrenAnhaengig : Bool) : Bool :=
  !beschwerdefristOffen && !beschwerdeverfahrenAnhaengig

/-- Darf eine Strafe bis drei Monate in einer Strafvollzugsanstalt vollzogen werden? `none`, wenn die Strafzeit länger ist (dann gilt die Regel nicht).
@key p10/abs2/satz1
@key p10/abs2/z1
@key p10/abs2/z2 -/
def kurzeStrafeInVollzugsanstalt (s : Strafzeit) (zweckeBeeintraechtigt : Wertung) (einverstanden : Bool) (unzumutbar : Wertung) : Option Wertung :=
  if s.uebersteigt 3 then none
  else some (Wertung.und (Wertung.nicht zweckeBeeintraechtigt) (Wertung.oder (Wertung.ofBool einverstanden) (Wertung.nicht unzumutbar)))

/-! ## Sätze -/

/-- Genau drei Monate und genau achtzehn Monate zählen zur unteren Gruppe, ein Tag mehr zur höheren. -/
theorem stvgStrafzeitGrenzenDerAnstalt :
    zulaessigeAnstalten ⟨3, 0⟩ = [.gefangenenhaus] ∧ zulaessigeAnstalten ⟨3, 1⟩ = [.gefangenenhaus, .strafvollzugsanstalt]
      ∧ zulaessigeAnstalten ⟨18, 0⟩ = [.gefangenenhaus, .strafvollzugsanstalt] ∧ zulaessigeAnstalten ⟨18, 1⟩ = [.strafvollzugsanstalt] := by decide

/-- Wohnsitz oder Aufenthalt in Steyr führt nach Linz, die Haft in Steyr nicht. -/
theorem stvgSteyrNachLinz :
    zustaendigesGefangenenhaus none (some .steyr) none none (.anderer "Wels") = .linz
      ∧ zustaendigesGefangenenhaus (some .steyr) (some .linz) none none (.anderer "Wels") = .steyr
      ∧ zustaendigesGefangenenhaus none none (some (.anderer "Ried")) (some .steyr) .linz = .anderer "Ried"
      ∧ zustaendigesGefangenenhaus none none none (some .steyr) .linz = .linz
      ∧ zustaendigesGefangenenhaus none none none none (.anderer "Wels") = .anderer "Wels" := by decide

/-- Nach Zustellung eines Bescheides und während des Verfahrens kein weiteres Ansuchen. -/
theorem stvgWeiteresAnsuchenGesperrt :
    weiteresAnsuchenZulaessig true false = false ∧ weiteresAnsuchenZulaessig false true = false ∧ weiteresAnsuchenZulaessig false false = true := by decide

/-- Änderung des Vollzugsortes: ein Grund der Z 1 reicht; die Wiedereingliederung nur ohne entgegenstehende Gründe. -/
theorem stvgVollzugsortAenderungBeispiele :
    andereAnstaltAnzuordnen .ja .nein .ja .ja = .ja ∧ andereAnstaltAnzuordnen .nein .ja .nein .nein = .ja
      ∧ andereAnstaltAnzuordnen .nein .ja .nein .ja = .nein ∧ andereAnstaltAnzuordnen .nein .ja .offen .nein = .offen
      ∧ andereAnstaltAnzuordnen .nein .nein .nein .nein = .nein := by decide

/-- Bis drei Monate in eine Strafvollzugsanstalt nur ohne Beeinträchtigung und mit Einverständnis oder Zumutbarkeit. -/
theorem stvgKurzeStrafeBeispiele :
    kurzeStrafeInVollzugsanstalt ⟨3, 0⟩ .nein true .ja = some .ja ∧ kurzeStrafeInVollzugsanstalt ⟨3, 0⟩ .nein false .nein = some .ja
      ∧ kurzeStrafeInVollzugsanstalt ⟨3, 0⟩ .nein false .ja = some .nein ∧ kurzeStrafeInVollzugsanstalt ⟨3, 0⟩ .ja true .nein = some .nein
      ∧ kurzeStrafeInVollzugsanstalt ⟨3, 1⟩ .ja false .ja = none := by decide

/-- Einleitung: über 18 Monate bis zur Bestimmung im Gefangenenhaus; sonst je nach Einrichtung und Zumutbarkeit. -/
theorem stvgEinleitungBeispiele :
    einleitungImGefangenenhaus ⟨19, 0⟩ true false true .nein = .ja ∧ einleitungImGefangenenhaus ⟨19, 0⟩ true true true .nein = .nein
      ∧ einleitungImGefangenenhaus ⟨12, 0⟩ true true false .nein = .ja ∧ einleitungImGefangenenhaus ⟨12, 0⟩ true true true .ja = .ja
      ∧ einleitungImGefangenenhaus ⟨12, 0⟩ false true true .ja = .nein := by decide

/-- Sonderanstalten: ohne eine solche wird allgemein vollzogen; die drei Einzelmaßnahmen dürfen in anderen Räumen stattfinden. -/
theorem stvgSonderanstaltenBeispiele :
    inAllgemeinerAnstalt (some .erstvollzug) true = false ∧ inAllgemeinerAnstalt (some .erstvollzug) false = true
      ∧ inAllgemeinerAnstalt none true = true ∧ geschlechtertrennungGewahrt false false = false ∧ geschlechtertrennungGewahrt false true = true
      ∧ inAnderenRaeumenZulaessig .absonderung = true ∧ inAnderenRaeumenZulaessig .andere = false := by decide

/-- Genau 18 Monate brauchen keine Bestimmung der Anstalt. -/
theorem stvgEinleitungGenau18Monate : einleitungImGefangenenhaus ⟨18, 0⟩ false false true .nein = .nein := by decide

end AustrianLawLean.StVG.Anstalten
