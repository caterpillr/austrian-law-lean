import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Kostenentscheidung48
import AustrianLawLean.ZPO.TagsatzungAnberaumung

/-!
# Kostenersatz (§ 78 AußStrG)

**Ab wann:** wenn die Sache nach dem 31. Dezember 2004 anhängig wurde (§ 203 Abs 9). Abs 4 Satz 2 (§ 132a Abs 2 ZPO) steht erst in der Fassung ab dem 14. Juli 2023 (`AustrianLawLean.AussStrG.Geltung.fassungAb`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 78 (`NOR40254138`).

Zitate:
* **§ 78 AußStrG:**
  * § 78 Abs 1 Satz 1: „Soweit in diesem Bundesgesetz oder anderen gesetzlichen Vorschriften nicht ausdrücklich etwas anderes angeordnet ist, hat das Gericht ohne weitere Erhebungen und nach sorgfältiger Würdigung aller Umstände auszusprechen, inwieweit ein Kostenersatz auferlegt wird.“
  * § 78 Abs 1 Satz 2: „Darüber ist in jedem die Sache erledigenden Beschluss zu entscheiden, sofern nicht das Erstgericht die Kostenentscheidung bis zur rechtskräftigen Erledigung der Sache vorbehält.“
  * § 78 Abs 2 Satz 1: „Die zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendigen Kosten sind einer Partei zu ersetzen, soweit sie mit ihrer Rechtsverfolgung oder Rechtsverteidigung gegenüber anderen Parteien, die entgegengesetzte Interessen verfolgt haben, Erfolg hatte.“
  * § 78 Abs 2 Satz 2: „Davon ist nur abzuweichen, soweit dies nach Billigkeit, insbesondere wegen der tatsächlichen oder rechtlichen Schwierigkeiten der Sache oder wegen eines dem Verhalten einzelner Parteien zuzurechnenden Aufwands, erforderlich ist.“
  * § 78 Abs 3 Satz 1: „Soweit sich daraus keine Ersatzansprüche ergeben, sind die in § 43 Abs. 1 dritter Satz ZPO genannten Barauslagen den Parteien im Verhältnis ihrer Anteile am Verfahrensgegenstand, mangels Bestimmbarkeit der Anteile zu gleichen Teilen unter Berücksichtigung eines dem Verhalten einzelner Parteien zuzurechnenden Aufwands aufzuerlegen.“
  * § 78 Abs 3 Satz 2: „Im Übrigen haben die Parteien ihre Kosten selbst zu tragen.“
  * § 78 Abs 4 Satz 1: „Auf die Verzeichnung der Kosten und ihre Verzinsung sind die Bestimmungen der ZPO sinngemäß anzuwenden.“
  * § 78 Abs 4 Satz 2: „§ 132a Abs. 2 ZPO gilt ebenso sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, bis zu 50 Treffer (§ 78: 88 Treffer). VfGH zu § 78 abgefragt. Die Rechtssätze sind nur im Wortlaut gelesen. Die Treffer jenseits der ersten 50 sind nicht gelesen.
* § 78, OGH **RS0121741** (`ECLI:AT:OGH0002:2007:RS0121741`, 9Ob149/06m; 5Ob221/11b; 1Ob138/13w; 2026-05-19): »Wenn der Oberste Gerichtshof dem Revisionsrekursgegner die Erstattung einer Revisionsrekursbeantwortung nicht freigestellt hat, ist eine dennoch erstattete Revisionsrekursbeantwortung nicht im Sinn des § 78 Abs 1 AußStrG zur Rechtsverfolgung notwendig. Der Antrag auf Kostenzuspruch für eine solche Revisionsrekursbeantwortung ist daher abzuweisen.« Einordnung: im Modell berücksichtigt: eine nicht freigestellte Revisionsrekursbeantwortung ist nicht notwendig (Eingabe ‚notwendigCent‘, `AussStrG.RevisionsrekursVerfahren.freistellung71`).
* § 78, OGH **RS0035961** (`ECLI:AT:OGH0002:1962:RS0035961`, 5Ob142/62; 1Ob160/70; 4Ob593/74; 2026-05-19): »Der Zuspruch von Kosten findet im Grundbuchverfahren nicht statt.« Einordnung: im Grundbuchverfahren keine Kosten: im Modell als Sondervorschrift (Eingabe), in ‚GBG‘.
* § 78, OGH **RS0120750** (`ECLI:AT:OGH0002:2006:RS0120750`, 10Ob146/05a; 10Ob48/06s; 3Ob140/09y; 2026-01-28): »Ein Kostenzuspruch kommt im Verfahren zur Bestellung eines Sachwalters grundsätzlich nicht in Betracht, da dieses Verfahren nicht für die Durchsetzung oder Abwehr widerstreitender Parteiinteressen konzipiert ist. Damit fehlt es aber an der im § 78 AußStrG vorausgesetzten kontradiktorischen Verfahrenssituation für eine Kostenersatzpflicht in diesem Verfahren.« Einordnung: kein Kostenzuspruch ohne widerstreitende Parteiinteressen (Sachwalterbestellung): im Modell die Eingabe ‚gegnerEntgegengesetzt‘.
{{RS:78:RWZ0000247|zur Billigkeit (Schwierigkeiten gleich verteilt); Entscheidung eines Landesgerichts, nicht modelliert.}}
* § 78, OGH **RS0143688** (`ECLI:AT:OGH0002:2026:RS0143688`, 18ONc1/26f; 2026-04-07): »Eine Einschränkung des Antrags auf Kosten ist auch bei einem Antrag auf Schiedsrichterbestellung im Außerstreitverfahren zulässig. Für den Kostenzuspruch ist darauf abzustellen, ob der Grund für die Einschränkung einem Obsiegen oder Submittieren gleichkommt. Von einem Obsiegen ist auszugehen, wenn der Anspruch während des Verfahrens aufgrund eines Umstands untergeht, der nicht der Sphäre des Anspruchsberechtigten zugeordnet werden kann, insbesondere die Erledigung in der Hauptsache durch eine Disposition des Gegners, beispielsweise Erfüllung.« Einordnung: zum Obsiegen nach Einschränkung; nicht modelliert.
* § 78, OGH **RS0123011** (`ECLI:AT:OGH0002:2007:RS0123011`, 5Ob176/07d; 5Ob58/08b; 5Ob179/08x; 2026-09-08): »Werden in einem Msch-Verfahren in Stattgebung eines Revisionsrekurses die Beschlüsse der Vorinstanzen aufgehoben und dem Erstgericht die Einleitung des gesetzmäßigen Verfahrens über den Sachantrag unter Abstandnahme vom gebrauchten Zurückweisungsgrund aufgetragen, dann ist gemäß § 78 Abs 1 2. Satz AußStrG in Verbindung mit § 52 Abs 2 WEG 2002 und § 37 Abs 3 MRG ein Kostenvorbehalt zu machen. Über die Kosten ist erst in dem die Sache erledigenden Beschluss zu entscheiden.« Einordnung: zum Mietverfahren nach Aufhebung; nicht modelliert.

Gelesen und ohne Beitrag: Schadenersatz und Bemessung (RS0123222), Verlassenschaftskurator (RS0117034), Streitanmerkung im Wohnungseigentum (RWZ0000249, RWZ0000248).

## Spannungen

**Offene Rechtsfrage.** Ein Kostenrekurs mit Wertgrenze (wie § 517 ZPO) steht in diesem Gesetz nicht; das Modell rechnet keine.

## Befunde

* **Ohne Erfolg oder ohne Gegner mit entgegengesetztem Interesse trägt jede Partei ihre Kosten selbst (`ausstr_kosten_selbst`).**
* **Eine Billigkeitsabweichung ist im Gesetz dem Maß nach nicht bestimmt, das Modell lässt sie offen (`ausstr_kosten_billigkeit`).**

## Annahmen

* Der Erfolg wird als Bruch angegeben; eine Verteilung, die nicht in ganzen Cent aufgeht, bleibt offen, weil das Gesetz keine Rundung nennt.
* Die Notwendigkeit der Kosten ist eine Eingabe (nur die notwendigen Kosten werden angegeben).

## Nicht modelliert

* Die Verzinsung und die Verzeichnung der Kosten im Einzelnen (§§ 54, 54a ZPO, `ZPO.Kostenentscheidung48`), die Kostenhöhe (Tarife).
* **§ 78 Abs 2 Satz 2** dem Maß nach, **§ 78 Abs 3** beim Aufwand einzelner Parteien dem Maß nach.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 78 AußStrG, § 203 Abs 9 AußStrG, OGH RS0121741, RS0035961, RS0120750 (Kostenersatz nach Erfolg und Billigkeit, Barauslagen, Verzeichnis) | `ausstr_kosten_selbst`, `ausstr_kosten_billigkeit`, `ausstr_barauslagen`

namespace AustrianLawLean.AussStrG.Kostenersatz

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026 Ende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- **§ 78 Abs 1 Satz 2:** Muss in diesem Beschluss über die Kosten entschieden werden? Wenn er die Sache erledigt und das Erstgericht die Entscheidung nicht vorbehält.
    * @key 20003047/p78/abs1/satz2 -/
def kostenentscheidungPflicht78 (sacheErledigend erstgerichtVorbehaelt : Bool) : Ausgang :=
  if !sacheErledigend then .nichtGeregelt else if erstgerichtVorbehaelt then .ausgeschlossen else .besteht

/-- Die Lage einer Partei zum Ersatzanspruch. -/
structure Ersatzlage78 where
  /-- Eine ausdrückliche andere Anordnung (dieses oder eines anderen Gesetzes) greift. -/
  sondervorschrift : Bool
  /-- Andere Parteien verfolgten entgegengesetzte Interessen. -/
  gegnerEntgegengesetzt : Bool
  /-- Die zur zweckentsprechenden Rechtsverfolgung notwendigen Kosten in Cent. -/
  notwendigCent : Nat
  /-- Der Erfolg als Bruch (Zähler, Nenner); ‚none‘: nicht bestimmt. -/
  erfolg : Option (Nat × Nat)
  /-- Ob die Billigkeit ein Abweichen erfordert (Schwierigkeiten, Verhalten einzelner Parteien). -/
  billigkeitErfordertAbweichen : Wertung

/-- Die Folge für den Ersatzanspruch. -/
inductive Kostenfolge78 where
  /-- Ersatz in Cent. -/
  | ersatz (cent : Nat)
  /-- Kein Ersatz: Die Partei trägt ihre Kosten selbst. -/
  | selbstTragen
  /-- Die andere Anordnung entscheidet. -/
  | sondervorschrift
  | offen
  deriving DecidableEq, Repr

/-- **§ 78 Abs 1 Satz 1, Abs 2, Abs 3 Satz 2:** Ersatz der notwendigen Kosten soweit Erfolg gegenüber Gegnern mit entgegengesetztem Interesse.
    * @key 20003047/p78/abs1/satz1
    * @key 20003047/p78/abs2/satz1
    * @key 20003047/p78/abs2/satz2
    * @key 20003047/p78/abs3/satz2 -/
def ersatz78 (l : Ersatzlage78) : Kostenfolge78 :=
  if l.sondervorschrift then .sondervorschrift
  else if !l.gegnerEntgegengesetzt then .selbstTragen
  else match l.erfolg with
    | none => .offen
    | some (z, n) =>
      if n = 0 || n < z then .offen
      else if z = 0 then
        match l.billigkeitErfordertAbweichen with
        | .nein => .selbstTragen
        | _ => .offen
      else match l.billigkeitErfordertAbweichen with
        | .nein => if l.notwendigCent * z % n = 0 then .ersatz (l.notwendigCent * z / n) else .offen
        | _ => .offen

/-- **§ 78 Abs 3 Satz 1:** Der Anteil an den Barauslagen (in Cent), soweit sich aus Abs 2 kein Ersatz ergibt: nach den Anteilen am Verfahrensgegenstand, sonst zu gleichen Teilen. ‚none‘, wenn ein Aufwand einzelner Parteien zu berücksichtigen ist oder sein kann oder die Teilung nicht in ganzen Cent aufgeht.
    * @key 20003047/p78/abs3/satz1 -/
def barauslagenAnteil78 (restCent : Nat) (anteil : Option (Nat × Nat)) (parteien : Nat) (aufwandEinzelnerZuzurechnen : Wertung) : Option Nat :=
  if aufwandEinzelnerZuzurechnen ≠ .nein then none
  else match anteil with
    | some (z, n) => if n = 0 || n < z || restCent * z % n ≠ 0 then none else some (restCent * z / n)
    | none => if parteien = 0 || restCent % parteien ≠ 0 then none else some (restCent / parteien)

/-- **§ 78 Abs 4 Satz 1:** Letzter Tag der Stellungnahme zum Kostenverzeichnis, sinngemäß nach § 54 Abs 1a ZPO (vierzehn Tage ab Aushändigung).
    * @key 20003047/p78/abs4/satz1 -/
def einwendungsfristEnde78 (k : Fristkalender) (aushaendigung : Tag) : Tag :=
  AustrianLawLean.ZPO.Kostenentscheidung48.einwendungsfristEnde k aushaendigung

/-- **§ 78 Abs 4 Satz 2:** Gilt das nach der mündlichen Verhandlung mit technischen Einrichtungen übermittelte Kostenverzeichnis als rechtzeitig? Nach § 132a Abs 2 ZPO, erst in der Fassung ab dem 14. Juli 2023; davor und ohne Verhandlung ‚none‘.
    * @key 20003047/p78/abs4/satz2 -/
def kostenverzeichnisRechtzeitig78 (k : Fristkalender) (verhandlungGeschlossen : Bool) (verhandlung uebermittelt : Tag) : Option Wertung :=
  if verhandlung < tagNr 2023 7 14 then none
  else AustrianLawLean.ZPO.TagsatzungAnberaumung.kostenverzeichnisRechtzeitig k verhandlungGeschlossen verhandlung uebermittelt

theorem ausstr_kostenentscheidung78 :
    kostenentscheidungPflicht78 true false = .besteht ∧ kostenentscheidungPflicht78 true true = .ausgeschlossen ∧ kostenentscheidungPflicht78 false false = .nichtGeregelt := by decide

theorem ausstr_kosten_erfolg :
    ersatz78 ⟨false, true, 10000, some (1, 2), .nein⟩ = .ersatz 5000 ∧ ersatz78 ⟨false, true, 10000, some (1, 1), .nein⟩ = .ersatz 10000 ∧
    ersatz78 ⟨false, true, 10000, some (1, 3), .nein⟩ = .offen ∧ ersatz78 ⟨false, true, 10000, none, .nein⟩ = .offen ∧
    ersatz78 ⟨false, true, 10000, some (2, 1), .nein⟩ = .offen ∧ ersatz78 ⟨false, true, 10000, some (0, 0), .nein⟩ = .offen ∧
    ersatz78 ⟨true, true, 10000, some (1, 1), .nein⟩ = .sondervorschrift ∧ ersatz78 ⟨false, true, 100, some (2, 8), .nein⟩ = .ersatz 25 := by decide

theorem ausstr_kosten_selbst :
    ersatz78 ⟨false, false, 10000, some (1, 1), .nein⟩ = .selbstTragen ∧ ersatz78 ⟨false, true, 10000, some (0, 1), .nein⟩ = .selbstTragen := by decide

theorem ausstr_kosten_billigkeit :
    ersatz78 ⟨false, true, 10000, some (1, 2), .ja⟩ = .offen ∧ ersatz78 ⟨false, true, 10000, some (1, 2), .offen⟩ = .offen ∧
    ersatz78 ⟨false, true, 10000, some (0, 1), .ja⟩ = .offen := by decide

theorem ausstr_barauslagen :
    barauslagenAnteil78 900 (some (1, 3)) 3 .nein = some 300 ∧ barauslagenAnteil78 900 none 3 .nein = some 300 ∧
    barauslagenAnteil78 100 none 3 .nein = none ∧ barauslagenAnteil78 100 (some (1, 3)) 3 .nein = none ∧ barauslagenAnteil78 900 (some (4, 3)) 3 .nein = none ∧
    barauslagenAnteil78 900 (some (1, 0)) 3 .nein = none ∧ barauslagenAnteil78 900 none 0 .nein = none ∧
    barauslagenAnteil78 900 none 3 .ja = none ∧ barauslagenAnteil78 900 none 3 .offen = none ∧
    barauslagenAnteil78 100 (some (2, 8)) 3 .nein = some 25 ∧ barauslagenAnteil78 900 (some (1, 1)) 3 .nein = some 900 ∧ barauslagenAnteil78 900 none 1 .nein = some 900 := by decide

theorem ausstr_einwendungsfrist78 :
    einwendungsfristEnde78 kalender2026 (tagNr 2026 3 2) = tagNr 2026 3 16 ∧
    kostenverzeichnisRechtzeitig78 kalender2026 true (tagNr 2026 12 10) (tagNr 2026 12 11) = some .ja ∧
    kostenverzeichnisRechtzeitig78 kalender2026 false (tagNr 2026 12 10) (tagNr 2026 12 11) = none ∧
    kostenverzeichnisRechtzeitig78 kalender2026 true (tagNr 2023 7 13) (tagNr 2023 7 14) = none ∧
    kostenverzeichnisRechtzeitig78 kalender2026 true (tagNr 2023 7 14) (tagNr 2023 7 14) ≠ none := by decide

end AustrianLawLean.AussStrG.Kostenersatz
