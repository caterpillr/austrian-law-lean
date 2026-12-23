import AustrianLawLean.JGG.Geltung

/-!
# Jugenderhebungen und Jugendgerichtshilfe (§§ 43, 47 bis 50 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 43 (`NOR40221719`), § 47 (`NOR40177411`), § 48 (`NOR40221702`), § 49 (`NOR40177413`), § 50 (`NOR40221720`).

Als frühere Fassungen gelesen (historisch): § 43 `NOR40093036`, `NOR40177420`.

Zitate:
* **§ 43 JGG 1988** (`NOR40221719`):
  * § 43 Abs 1 Satz 1: „Die Jugenderhebungen (§ 48 Z 1) sind von der Staatsanwaltschaft oder dem Gericht ehestmöglich bei der Jugendgerichtshilfe in Auftrag zu geben.“
  * § 43 Abs 1 Satz 2: „Sie können ausnahmsweise unterbleiben, soweit wegen eines in Aussicht genommenen Vorgehens nach dem 11. Hauptstück der Strafprozessordnung ein näheres Eingehen auf die Person des Beschuldigten entbehrlich erscheint.“
  * § 43 Abs 1a Satz 1: „Die Jugenderhebungen sind von qualifiziertem Personal aus den Bereichen der Sozialarbeit, Psychologie und Pädagogik im Rahmen eines multidisziplinären Vorgehens sowie soweit möglich unter Einbeziehung des Beschuldigten, seines gesetzlichen Vertreters sowie etwa seines Lehrers oder Ausbildenden durchzuführen.“
  * § 43 Abs 1a Satz 2: „In Zweifelsfällen ist die Untersuchung des Beschuldigten durch einen Arzt, klinischen Psychologen oder Psychotherapeuten anzuordnen.“
  * § 43 Abs 1b Satz 1: „Liegen zum Zeitpunkt der Anklageeinbringung noch keine Jugenderhebungen vor, so kann die Anklage ausnahmsweise dennoch eingebracht werden, wenn damit keine Nachteile für die Persönlichkeitsentwicklung des Jugendlichen verbunden sind.“
  * § 43 Abs 1b Satz 2: „In jedem Fall darf die Hauptverhandlung erst dann durchgeführt werden, wenn die Jugenderhebungen zur Verfügung stehen.“
  * § 43 Abs 2 Satz 1: „Von der Verlesung der Schriftstücke über diese Erhebungen in der Hauptverhandlung ist im Interesse des Angeklagten ganz oder teilweise abzusehen, soweit dieser, sein gesetzlicher Vertreter, die Staatsanwaltschaft und der Verteidiger auf die Verlesung verzichten.“
  * § 43 Abs 2 Satz 2: „In diesem Umfang dürfen die Schriftstücke bei der Urteilsfällung berücksichtigt werden.“
  * § 43 Abs 2 Satz 3: „Im übrigen ist die Verlesung, soweit davon ein nachteiliger Einfluß auf den jugendlichen Angeklagten zu befürchten ist, in seiner Abwesenheit vorzunehmen (§ 41).“
  * § 43 Abs 3: „Kommt es zu wesentlichen Änderungen der Umstände, die den Jugenderhebungen zugrunde liegen, so sind diese von Amts wegen zu ergänzen.“
* **§ 47 JGG 1988** (`NOR40177411`):
  * § 47 Abs 1: „Die Jugendgerichtshilfe unterstützt nach Maßgabe dieses Abschnittes die Gerichte und Staatsanwaltschaften bei Erfüllung der ihnen durch dieses Bundesgesetz übertragenen Aufgaben.“
  * § 47 Abs 2 Satz 1: „Die in der Jugendgerichtshilfe tätigen Personen erstatten dem Gericht oder der Staatsanwaltschaft mündlich oder schriftlich Bericht.“
  * § 47 Abs 2 Satz 2: „Im Strafverfahren sind sie, wenn sie mündlich berichten, über ihre Wahrnehmungen als Zeugen zu vernehmen.“
  * § 47 Abs 3: „Soweit es möglich und erforderlich ist, sind der Jugendgerichtshilfe im Gerichtsgebäude die nötigen Räume und Telekommunikationseinrichtungen unentgeltlich zur Verfügung zu stellen.“
  * § 47 Abs 4: „Den in der Jugendgerichtshilfe tätigen Personen hat das Gericht auf Verlangen einen Ausweis auszustellen.“
* **§ 48 JGG 1988** (`NOR40221702`):
  * § 48 Satz 1: „Die Gerichte und Staatsanwaltschaften können die Organe der Jugendgerichtshilfe insbesondere damit betrauen,“
  * § 48 Z 1: „die Lebens- und Familienverhältnisse eines Unmündigen oder Jugendlichen samt dem wirtschaftlichen und sozialen Hintergrund, seine Entwicklung und seinen Reifegrad sowie alle anderen Umstände zu erheben, die zur Beurteilung der Person und seiner körperlichen, geistigen und seelischen Eigenart dienen können (Jugenderhebungen);“
  * § 48 Z 2: „an einem Tatausgleich oder an der Vermittlung und Durchführung von gemeinnützigen Leistungen, Schulungen und Kursen mitzuwirken;“
  * § 48 Z 3: „über die Beseitigung bestehender Schäden oder Gefahren für die Erziehung oder Gesundheit eines Unmündigen oder Jugendlichen Vorschläge an das Pflegschaftsgericht oder den Kinder- und Jugendhilfeträger zu erstatten und bei Gefahr im Verzug unmittelbar erforderliche Maßnahmen zu treffen (Krisenintervention);“
  * § 48 Z 4 Satz 1: „die für die Entscheidung über die Freilassung des Beschuldigten gemäß § 35 Abs. 1 maßgeblichen Umstände zu erheben (Haftentscheidungshilfe).“
  * § 48 Z 4 Satz 2: „(Anm.: Z 5 aufgehoben durch Art. 3 Z 22 der Novelle BGBl. I Nr. 20/2020)“
* **§ 49 JGG 1988** (`NOR40177413`):
  * § 49 Abs 1 Satz 1: „Für das Bundesland Wien besteht die Wiener Jugendgerichtshilfe.“
  * § 49 Abs 1 Satz 2: „Sie kann neben den in § 48 angeführten Aufgaben auch mit der Betreuung von Untersuchungshäftlingen und Strafgefangenen betraut werden.“
  * § 49 Abs 2: „Für die anderen Bundesländer wird der Bundesminister für Justiz ermächtigt, nach Maßgabe der budgetären, organisatorischen, technischen und personellen Möglichkeiten sowie unter Bedachtnahme auf die wirtschaftliche Vertretbarkeit mit Verordnung anzuordnen, für welche Gerichte eine Jugendgerichtshilfe eingerichtet wird.“
* **§ 50 JGG 1988** (`NOR40221720`):
  * § 50 Abs 1 Satz 1: „Die Jugendgerichtshilfe ist berechtigt, Personen, die über die Lebensumstände eines Jugendlichen Auskünfte erteilen könnten, zu laden und zu befragen, sowie unmittelbaren Kontakt mit dem Jugendlichen herzustellen.“
  * § 50 Abs 1 Satz 2: „Personen, in deren Obhut der Jugendliche steht, sind verpflichtet, einen solchen Kontakt zu dulden.“
  * § 50 Abs 1 Satz 3: „Gegen Personen, die ihre Pflicht zur Mitwirkung an Erhebungen der Jugendgerichtshilfe verletzen, kann das Gericht die zwangsweise Vorführung oder sonst angemessene Zwangsgewalt und Beugemittel (§§ 93f StPO) anordnen.“
  * § 50 Abs 2: „Kriminalpolizei, Staatsanwaltschaften, Gerichte sowie Einrichtungen zur Unterrichtung, Betreuung und Behandlung von Jugendlichen und in diesen Einrichtungen tätige Personen haben den bei der Jugendgerichtshilfe tätigen Personen die erforderlichen Auskünfte zu erteilen und Einsicht in die Akten und Aufzeichnungen zu gewähren; den Kinder- und Jugendhilfeträger trifft nur die Pflicht zur Auskunftserteilung.“
  * § 50 Abs 3 Satz 1: „Bei Wahrnehmung ihrer Aufgaben stehen die in der Jugendgerichtshilfe tätigen Personen den Beamten im Sinne des § 74 Abs. 1 Z 4 StGB gleich.“
  * § 50 Abs 3 Satz 2: „Die Jugendgerichtshilfe darf erhobene personenbezogene Daten den Pflegschaftsgerichten, der Familiengerichtshilfe, dem Leiter einer Geschäftsstelle für Bewährungshilfe, dem Kinder- und Jugendhilfeträger, den Sicherheitsbehörden sowie den Behörden des Strafvollzuges übermitteln, soweit die Daten im Einzelfall eine wesentliche Voraussetzung dafür bilden, dass diese Einrichtungen die ihnen übertragenen Aufgaben wahrnehmen können.“
  * § 50 Abs 3 Satz 3: „Im Übrigen sind sie jedermann gegenüber zur Verschwiegenheit über die in Ausübung ihrer Tätigkeit gemachten, im Interesse eines Beteiligten geheimzuhaltenden Wahrnehmungen verpflichtet.“
  * § 50 Abs 3 Satz 4: „Die Verletzung dieser Pflicht ist als verbotene Veröffentlichung nach § 301 StGB zu ahnden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm (Justiz): §§ 43 und 47 bis 50 ohne Treffer; VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 43 Abs 1b Satz 2 verlangt für die Hauptverhandlung ‚in jedem Fall‘ die Jugenderhebungen, Abs 1 Satz 2 lässt sie ausnahmsweise unterbleiben. Sind sie zulässigerweise unterblieben und kommt es doch zur Hauptverhandlung, ist offen, ob sie nachzuholen sind; `hauptverhandlungZulaessig43` antwortet in diesem Fall offen.
* § 43 Abs 2 Satz 1 verlangt den Verzicht der angeklagten Person, des gesetzlichen Vertreters, der Staatsanwaltschaft und der Verteidigung. Gibt es keinen gesetzlichen Vertreter oder keine Verteidigung, sagt der Text nichts; dann offen.
* § 48 ist mit ‚insbesondere‘ keine abschließende Liste.

## Annahmen

* § 43 Abs 1, § 48 Z 1 und 4, § 49 und § 50 gelten nach § 46a Abs 2 auch für Taten vor dem 21. Geburtstag (§ 50 seit 2016). § 43 Abs 1b und 2 nennen ‚Jugendliche‘; für sie zählt das Alter bei der Handlung.
* Die Jugenderhebungen und § 48 rechnen die Fassung seit 1. Juni 2020 (BGBl I 20/2020), § 47 Abs 2 die Stammfassung.

## Nicht modelliert

* Die Fassungen von § 43 (bis 31. Mai 2020), § 48 und § 50 vor 2020. Die Zahl der Personen und Räume (§ 47 Abs 3 und 4), die Verordnung nach § 49 Abs 2 und die Stellung als Beamte (§ 50 Abs 3 Satz 1, § 74 Abs 1 Z 4 StGB) sowie die Strafe nach § 301 StGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 47, 48, 49, 50 JGG 1988, §§ 93f StPO, § 301 StGB | `jggErhebungen_hauptverhandlung`, `jggVerschwiegenheit_faelle`

namespace AustrianLawLean.JGG.Jugendgerichtshilfe

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/- @nicht-modelliert p43/abs1a/satz1: Anforderung an Personal und Vorgehen ohne Rechtsfolge im Einzelfall. -/
/- @nicht-modelliert p43/abs1a/satz2: Anordnung einer Untersuchung ‚in Zweifelsfällen‘; der Satz nennt kein Merkmal, woran oder wann ein Zweifel besteht, das sich als Eingabe von der Rechtsfolge unterscheiden ließe. -/
/- @nicht-modelliert p43/abs3: Ergänzung bei wesentlicher Änderung; der Tatbestand ist die Änderung selbst. -/
/- @nicht-modelliert p47/abs1: Aufgabenbeschreibung ohne eigene Rechtsfolge. -/
/- @nicht-modelliert p47/abs2/satz1: Art der Berichterstattung; keine Voraussetzung. -/
/- @nicht-modelliert p47/abs3: Organisation (Räume und Telekommunikation). -/
/- @nicht-modelliert p47/abs4: Ausweis; Organisation. -/
/- @nicht-modelliert p49/abs2: Verordnungsermächtigung; welche Gerichte eine Jugendgerichtshilfe haben, regelt die Verordnung. -/
/- @nicht-modelliert p50/abs3/satz1: Gleichstellung mit Beamten (§ 74 Abs 1 Z 4 StGB); Verweis ohne eigene Entscheidung. -/
/- @nicht-modelliert p50/abs3/satz4: Strafbarkeit nach § 301 StGB; Verweis. -/
/- @nicht-modelliert p48/z4/satz2: Anmerkung zur Aufhebung der Z 5, kein Rechtssatz. -/

/-! ## § 43: Jugenderhebungen -/

/-- § 43 Abs 1 Satz 1: Sind die Jugenderhebungen ‚ehestmöglich‘ bei der Jugendgerichtshilfe in Auftrag zu geben (§ 46a Abs 2: auch junge Erwachsene)? Seit 1. Juni 2020.
    @key p43/abs1/satz1 -/
def erhebungenBeauftragen43 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendOderJunge .p43abs1 alterBeiTat alterBeiHandlung tag) true)

/-- § 43 Abs 1 Satz 2: Dürfen sie ausnahmsweise unterbleiben? Nur wegen eines in Aussicht genommenen Vorgehens nach dem 11. Hauptstück der StPO (Diversion), soweit deshalb ein näheres Eingehen auf die Person entbehrlich erscheint.
    @key p43/abs1/satz2 -/
def erhebungenUnterbleiben43 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (vorgehenNach11Hauptstueck : Bool) (naeheresEingehenEntbehrlich : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendOderJunge .p43abs1 alterBeiTat alterBeiHandlung tag)
    (Wertung.und (Wertung.ofBool vorgehenNach11Hauptstueck) naeheresEingehenEntbehrlich))

/-- § 43 Abs 1b Satz 1: Darf die Anklage vor den Jugenderhebungen eingebracht werden? Ausnahmsweise, wenn damit keine Nachteile für die Persönlichkeitsentwicklung verbunden sind; liegen sie vor, stellt sich die Frage nicht (`ja`).
    @key p43/abs1b/satz1 -/
def anklageEinbringbar43 (alterBeiHandlung : Option Nat) (tag : Datum) (erhebungenLiegenVor : Bool) (keineNachteile : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) (if erhebungenLiegenVor then .ja else keineNachteile))

/-- § 43 Abs 1b Satz 2: Darf die Hauptverhandlung durchgeführt werden? Erst, wenn die Erhebungen zur Verfügung stehen; waren sie nach Abs 1 Satz 2 zulässigerweise unterblieben, offen.
    @key p43/abs1b/satz2 -/
def hauptverhandlungZulaessig43 (alterBeiHandlung : Option Nat) (tag : Datum) (erhebungenLiegenVor zulaessigUnterblieben : Bool) : Option (Jgg Wertung) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung)
    (if erhebungenLiegenVor then .ja else if zulaessigUnterblieben then .offen else .nein))

/-- Verzicht auf die Verlesung; `none` heißt: eine solche Person gibt es in diesem Verfahren nicht. -/
structure Verzicht43 where
  angeklagte : Bool
  gesetzlicherVertreter : Option Bool
  staatsanwaltschaft : Bool
  verteidiger : Option Bool
  deriving DecidableEq, Repr

/-- § 43 Abs 2 Satz 1: Ist von der Verlesung abzusehen? Alle vier Verzichte nötig (im Umfang des Verzichts); fehlt eine Person, sagt der Text nichts (offen), außer eine vorhandene verzichtet nicht.
    @key p43/abs2/satz1 -/
def absehenVonVerlesung43 (alterBeiHandlung : Option Nat) (tag : Datum) (v : Verzicht43) : Option (Jgg Wertung) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung)
    (Wertung.und (Wertung.ofBool (v.angeklagte && v.staatsanwaltschaft))
      (Wertung.und (match v.gesetzlicherVertreter with | some b => Wertung.ofBool b | none => .offen)
        (match v.verteidiger with | some b => Wertung.ofBool b | none => .offen))))

/-- § 43 Abs 2 Satz 2: Dürfen die nicht verlesenen Schriftstücke bei der Urteilsfällung berücksichtigt werden? Im Umfang, in dem von der Verlesung abzusehen war.
    @key p43/abs2/satz2 -/
def verwertbarOhneVerlesung43 (alterBeiHandlung : Option Nat) (tag : Datum) (v : Verzicht43) : Option (Jgg Wertung) :=
  absehenVonVerlesung43 alterBeiHandlung tag v

/-- § 43 Abs 2 Satz 3: Ist die (übrige) Verlesung in Abwesenheit vorzunehmen (§ 41)? Soweit davon ein nachteiliger Einfluss auf die angeklagte Person zu befürchten ist.
    @key p43/abs2/satz3 -/
def verlesungInAbwesenheit43 (alterBeiHandlung : Option Nat) (tag : Datum) (nachteiligerEinflussBefuerchtet : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) nachteiligerEinflussBefuerchtet)

/-- **Satz (§ 43):** Die Hauptverhandlung wartet auf die Erhebungen; unterbleiben dürfen sie nur bei Diversionsvorhaben; Verlesung entfällt nur bei allen Verzichten. -/
theorem jggErhebungen_hauptverhandlung :
    erhebungenBeauftragen43 17 (some 17) ⟨2024, 1, 1⟩ = some (.geregelt true) ∧
    erhebungenBeauftragen43 19 (some 19) ⟨2024, 1, 1⟩ = some (.geregelt true) ∧
    erhebungenBeauftragen43 17 (some 17) ⟨2020, 5, 31⟩ = none ∧
    erhebungenUnterbleiben43 17 (some 17) ⟨2024, 1, 1⟩ false .ja = some (.geregelt .nein) ∧
    erhebungenUnterbleiben43 17 (some 17) ⟨2024, 1, 1⟩ true .ja = some (.geregelt .ja) ∧
    erhebungenUnterbleiben43 17 (some 17) ⟨2024, 1, 1⟩ true .offen = some (.geregelt .offen) ∧
    anklageEinbringbar43 (some 17) ⟨2024, 1, 1⟩ false .nein = some (.geregelt .nein) ∧
    anklageEinbringbar43 (some 17) ⟨2024, 1, 1⟩ true .nein = some (.geregelt .ja) ∧
    hauptverhandlungZulaessig43 (some 17) ⟨2024, 1, 1⟩ false false = some (.geregelt .nein) ∧
    hauptverhandlungZulaessig43 (some 17) ⟨2024, 1, 1⟩ false true = some (.geregelt .offen) ∧
    hauptverhandlungZulaessig43 (some 17) ⟨2024, 1, 1⟩ true false = some (.geregelt .ja) := by
  decide

/-- **Satz (§ 43 Abs 2):** Ein Verzicht fehlt: kein Absehen; fehlt die Verteidigung ganz: offen; Verlesung in Abwesenheit je nach Befürchtung. -/
theorem jggVerlesung43_faelle :
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, some true, true, some true⟩ = some (.geregelt .ja) ∧
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, some false, true, some true⟩ = some (.geregelt .nein) ∧
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, some true, true, some false⟩ = some (.geregelt .nein) ∧
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨false, some true, true, some true⟩ = some (.geregelt .nein) ∧
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, some true, false, some true⟩ = some (.geregelt .nein) ∧
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, some true, true, none⟩ = some (.geregelt .offen) ∧
    absehenVonVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, none, true, some true⟩ = some (.geregelt .offen) ∧
    verwertbarOhneVerlesung43 (some 16) ⟨2024, 1, 1⟩ ⟨true, some true, true, some true⟩ = some (.geregelt .ja) ∧
    verlesungInAbwesenheit43 (some 16) ⟨2024, 1, 1⟩ .ja = some (.geregelt .ja) ∧
    verlesungInAbwesenheit43 (some 19) ⟨2024, 1, 1⟩ .ja = some .nichtGeregelt := by
  decide

/-! ## § 47 Abs 2: Bericht -/

/-- § 47 Abs 2 Satz 2: Sind die in der Jugendgerichtshilfe tätigen Personen über ihre Wahrnehmungen als Zeugen zu vernehmen? Im Strafverfahren, wenn sie mündlich berichten.
    @key p47/abs2/satz2 -/
def alsZeugeVernehmen47 (tag : Datum) (imStrafverfahren muendlichBerichtet : Bool) : Option Bool :=
  if !gilt .stammfassung tag then none else some (imStrafverfahren && muendlichBerichtet)

/-! ## § 48: Aufgaben -/

/-- Aufgaben, mit denen Gericht oder Staatsanwaltschaft die Organe betrauen können. -/
inductive Aufgabe48 where
  /-- Z 1: Jugenderhebungen. -/
  | jugenderhebungen
  /-- Z 2: Tatausgleich, gemeinnützige Leistungen, Schulungen und Kurse. -/
  | tatausgleichMitwirkung
  /-- Z 3: Vorschläge zur Beseitigung von Schäden oder Gefahren, Krisenintervention. -/
  | krisenintervention
  /-- Z 4: Haftentscheidungshilfe. -/
  | haftentscheidungshilfe
  /-- Eine nicht genannte Aufgabe (‚insbesondere‘). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 48: Ist die Betrauung möglich? Z 1 bei Unmündigen und Jugendlichen (nach § 46a Abs 2 auch junge Erwachsene), Z 2 nennt keine Person: Sie gilt in Jugendstrafsachen (Tat unter 18, § 1 Abs 1 Z 4), auch wenn der Beschuldigte inzwischen 18 ist; bei einer Tat ab 18 nicht nach dieser Bestimmung (§ 46a Abs 2 erstreckt von § 48 nur Z 1 und 4), Z 3 nur bei Unmündigen und Jugendlichen, Z 4 bei Beschuldigten nach § 35 Abs 1; nicht Genanntes offen. Nach den Aufgaben ‚kann‘: Ermessen.
    @key p48/t1/satz1, p48/z1, p48/z2, p48/z3, p48/z4/satz1 -/
def betrauung48 (tag : Datum) (aufgabe : Aufgabe48) (alterBeiTat alterBeiHandlung : Nat) : Option Wertung :=
  if !gilt .bgbl20_2020 tag then none
  else some (
    match aufgabe with
    | .jugenderhebungen => if alterBeiHandlung < 14 then .ja else jugendOderJunge .p48z1und4 alterBeiTat (some alterBeiHandlung) tag
    | .tatausgleichMitwirkung => Wertung.ofBool (decide (alterBeiTat < 18))
    | .krisenintervention => Wertung.ofBool (decide (alterBeiHandlung < 18))
    | .haftentscheidungshilfe => jugendOderJunge .p48z1und4 alterBeiTat (some alterBeiHandlung) tag
    | .sonstige => .offen)

/-! ## § 49: Organe -/

/-- § 49 Abs 1: Hat das Bundesland eine Jugendgerichtshilfe kraft Gesetzes? Nur Wien; für die anderen Länder entscheidet die Verordnung nach Abs 2 (`offen`).
    @key p49/abs1/satz1 -/
def jugendgerichtshilfeKraftGesetzes49 (tag : Datum) (wien : Bool) : Option Wertung :=
  if !gilt .bgbl154_2015 tag then none else some (if wien then .ja else .offen)

/-- § 49 Abs 1 Satz 2: Darf die Wiener Jugendgerichtshilfe auch mit der Betreuung von Untersuchungshäftlingen und Strafgefangenen betraut werden? Für andere sagt der Satz nichts (`offen`).
    @key p49/abs1/satz2 -/
def haeftlingsbetreuung49 (tag : Datum) (wienerJugendgerichtshilfe : Bool) : Option Wertung :=
  if !gilt .bgbl154_2015 tag then none else some (if wienerJugendgerichtshilfe then .ja else .offen)

/-! ## § 50: Stellung -/

/-- § 50 Abs 1 Satz 1: Darf die Jugendgerichtshilfe Personen laden und befragen, die über die Lebensumstände Auskunft geben könnten, und unmittelbar Kontakt herstellen? Seit 1. Juni 2020 (bei Jugendlichen).
    @key p50/abs1/satz1 -/
def ladenUndKontakt50 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (kannAuskunftGeben : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendOderJunge .p50 alterBeiTat alterBeiHandlung tag) kannAuskunftGeben)

/-- § 50 Abs 1 Satz 2: Müssen Personen den Kontakt dulden? Die, in deren Obhut der Jugendliche steht.
    @key p50/abs1/satz2 -/
def duldungspflicht50 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (jugendlicherInObhut : Bool) : Option (Jgg Bool) :=
  if !gilt .bgbl20_2020 tag then none
  else some (Jgg.aus (jugendOderJunge .p50 alterBeiTat alterBeiHandlung tag) jugendlicherInObhut)

/-- § 50 Abs 1 Satz 3: Darf das Gericht Vorführung, Zwangsgewalt und Beugemittel (§§ 93f StPO) anordnen? Gegen Personen, die ihre Mitwirkungspflicht verletzen (‚kann‘); Grenze ist die Angemessenheit.
    @key p50/abs1/satz3 -/
def zwangsmittel50 (tag : Datum) (mitwirkungspflichtVerletzt : Bool) (angemessen : Wertung) : Option Wertung :=
  if !gilt .bgbl20_2020 tag then none else some (Wertung.und (Wertung.ofBool mitwirkungspflichtVerletzt) angemessen)

/-- Stelle, von der die Jugendgerichtshilfe Auskunft oder Einsicht verlangt. -/
inductive Stelle50 where
  | kriminalpolizei | staatsanwaltschaft | gericht
  /-- Einrichtungen zur Unterrichtung, Betreuung und Behandlung Jugendlicher und dort tätige Personen. -/
  | jugendeinrichtung
  | kinderUndJugendhilfetraeger
  | sonstige
  deriving DecidableEq, Repr

/-- Was die Stelle schuldet. -/
structure Pflicht50 where
  auskunft : Bool
  akteneinsicht : Bool
  deriving DecidableEq, Repr

/-- § 50 Abs 2: Auskunft und Einsicht; den Kinder- und Jugendhilfeträger trifft nur die Auskunft; andere Stellen nennt der Absatz nicht.
    @key p50/abs2 -/
def pflicht50 (tag : Datum) (stelle : Stelle50) : Option Pflicht50 :=
  if !gilt .bgbl20_2020 tag then none
  else some (match stelle with
    | .kriminalpolizei | .staatsanwaltschaft | .gericht | .jugendeinrichtung => ⟨true, true⟩
    | .kinderUndJugendhilfetraeger => ⟨true, false⟩
    | .sonstige => ⟨false, false⟩)

/-- Empfänger personenbezogener Daten nach § 50 Abs 3 Satz 2. -/
inductive Empfaenger50 where
  | pflegschaftsgericht | familiengerichtshilfe | leiterBewaehrungshilfe | kinderUndJugendhilfetraeger | sicherheitsbehoerde | strafvollzugsbehoerde
  /-- Gericht, dem nach § 47 Abs 2 Bericht zu erstatten ist. -/
  | berichtsgericht
  /-- Staatsanwaltschaft, der nach § 47 Abs 2 Bericht zu erstatten ist. -/
  | berichtsstaatsanwaltschaft
  | sonstige
  deriving DecidableEq, Repr

/-- § 50 Abs 3 Satz 2: Darf die Jugendgerichtshilfe Daten übermitteln? An die genannten Stellen, soweit die Daten im Einzelfall wesentliche Voraussetzung ihrer Aufgaben sein können; an andere nicht nach diesem Satz. Gericht und Staatsanwaltschaft erhalten den Bericht nach § 47 Abs 2 (‚Im Übrigen‘ in Satz 3 nimmt ihn aus): `ja`.
    @key p50/abs3/satz2 -/
def uebermittlung50 (tag : Datum) (e : Empfaenger50) (wesentlicheVoraussetzung : Wertung) : Option Wertung :=
  if !gilt .bgbl20_2020 tag then none
  else some (match e with
    | .berichtsgericht | .berichtsstaatsanwaltschaft => .ja
    | .sonstige => .nein
    | _ => wesentlicheVoraussetzung)

/-- § 50 Abs 3 Satz 3: Verschwiegenheit gegenüber jedermann ‚im Übrigen‘: über Wahrnehmungen aus der Tätigkeit, deren Geheimhaltung im Interesse eines Beteiligten liegt, soweit nicht Satz 2 die Übermittlung erlaubt.
    @key p50/abs3/satz3 -/
def verschwiegen50 (tag : Datum) (e : Empfaenger50) (wesentlicheVoraussetzung geheimhaltungImInteresse : Wertung) : Option Wertung :=
  (uebermittlung50 tag e wesentlicheVoraussetzung).map fun erlaubt => Wertung.und geheimhaltungImInteresse (Wertung.nicht erlaubt)

/-- **Sätze (§§ 47 bis 49):** Zeugen nur beim mündlichen Bericht im Strafverfahren; Krisenintervention nur unter 18; Wien kraft Gesetzes. -/
theorem jggAufgaben48_faelle :
    alsZeugeVernehmen47 ⟨2024, 1, 1⟩ true true = some true ∧ alsZeugeVernehmen47 ⟨2024, 1, 1⟩ true false = some false ∧
    alsZeugeVernehmen47 ⟨2024, 1, 1⟩ false true = some false ∧ alsZeugeVernehmen47 ⟨1988, 12, 31⟩ true true = none ∧
    betrauung48 ⟨2024, 1, 1⟩ .jugenderhebungen 12 12 = some .ja ∧ betrauung48 ⟨2024, 1, 1⟩ .jugenderhebungen 19 19 = some .ja ∧
    betrauung48 ⟨2024, 1, 1⟩ .jugenderhebungen 30 30 = some .nein ∧ betrauung48 ⟨2024, 1, 1⟩ .krisenintervention 17 17 = some .ja ∧
    betrauung48 ⟨2024, 1, 1⟩ .krisenintervention 18 18 = some .nein ∧ betrauung48 ⟨2024, 1, 1⟩ .tatausgleichMitwirkung 30 30 = some .nein ∧ betrauung48 ⟨2024, 1, 1⟩ .tatausgleichMitwirkung 17 17 = some .ja ∧
    betrauung48 ⟨2024, 1, 1⟩ .tatausgleichMitwirkung 17 18 = some .ja ∧ betrauung48 ⟨2024, 1, 1⟩ .tatausgleichMitwirkung 18 18 = some .nein ∧ betrauung48 ⟨2024, 1, 1⟩ .jugenderhebungen 13 13 = some .ja ∧
    betrauung48 ⟨2024, 1, 1⟩ .jugenderhebungen 17 14 = some .ja ∧
    betrauung48 ⟨2024, 1, 1⟩ .haftentscheidungshilfe 19 19 = some .ja ∧ betrauung48 ⟨2024, 1, 1⟩ .haftentscheidungshilfe 30 30 = some .nein ∧ betrauung48 ⟨2024, 1, 1⟩ .sonstige 16 16 = some .offen ∧
    betrauung48 ⟨2020, 5, 31⟩ .jugenderhebungen 16 16 = none ∧
    jugendgerichtshilfeKraftGesetzes49 ⟨2024, 1, 1⟩ true = some .ja ∧ jugendgerichtshilfeKraftGesetzes49 ⟨2024, 1, 1⟩ false = some .offen ∧
    haeftlingsbetreuung49 ⟨2024, 1, 1⟩ true = some .ja ∧ haeftlingsbetreuung49 ⟨2024, 1, 1⟩ false = some .offen ∧
    jugendgerichtshilfeKraftGesetzes49 ⟨2015, 12, 31⟩ true = none := by
  decide

/-- **Satz (§ 50):** Zwang nur bei Pflichtverletzung und Angemessenheit; der Kinder- und Jugendhilfeträger gibt nur Auskunft; Verschwiegenheit, wo nicht übermittelt werden darf. -/
theorem jggVerschwiegenheit_faelle :
    ladenUndKontakt50 16 (some 16) ⟨2024, 1, 1⟩ true = some (.geregelt true) ∧
    ladenUndKontakt50 16 (some 16) ⟨2024, 1, 1⟩ false = some (.geregelt false) ∧
    duldungspflicht50 16 (some 16) ⟨2024, 1, 1⟩ true = some (.geregelt true) ∧
    duldungspflicht50 16 (some 16) ⟨2024, 1, 1⟩ false = some (.geregelt false) ∧
    zwangsmittel50 ⟨2024, 1, 1⟩ true .ja = some .ja ∧ zwangsmittel50 ⟨2024, 1, 1⟩ false .ja = some .nein ∧
    zwangsmittel50 ⟨2024, 1, 1⟩ true .offen = some .offen ∧
    pflicht50 ⟨2024, 1, 1⟩ .kinderUndJugendhilfetraeger = some ⟨true, false⟩ ∧ pflicht50 ⟨2024, 1, 1⟩ .gericht = some ⟨true, true⟩ ∧
    pflicht50 ⟨2024, 1, 1⟩ .sonstige = some ⟨false, false⟩ ∧
    uebermittlung50 ⟨2024, 1, 1⟩ .sicherheitsbehoerde .ja = some .ja ∧ uebermittlung50 ⟨2024, 1, 1⟩ .sonstige .ja = some .nein ∧
    verschwiegen50 ⟨2024, 1, 1⟩ .sonstige .ja .ja = some .ja ∧ verschwiegen50 ⟨2024, 1, 1⟩ .pflegschaftsgericht .ja .ja = some .nein ∧
    verschwiegen50 ⟨2024, 1, 1⟩ .pflegschaftsgericht .ja .nein = some .nein ∧
    uebermittlung50 ⟨2024, 1, 1⟩ .berichtsgericht .nein = some .ja ∧ verschwiegen50 ⟨2024, 1, 1⟩ .berichtsgericht .nein .ja = some .nein ∧
    verschwiegen50 ⟨2024, 1, 1⟩ .berichtsstaatsanwaltschaft .nein .ja = some .nein ∧
    verschwiegen50 ⟨2024, 1, 1⟩ .pflegschaftsgericht .nein .ja = some .ja := by
  decide

end AustrianLawLean.JGG.Jugendgerichtshilfe
