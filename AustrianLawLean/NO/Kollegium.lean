import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Notare: Kollegium und Kammer (§§ 124, 125, 127 bis 130, 132, 133 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 124 (`NOR40114722`) seit 1. Jänner 2010, § 125 (`NOR40156008`), § 127 (`NOR40154376`), § 128 (`NOR40015788`), § 129 (`NOR40015789`), § 130 (`NOR40015790`), § 132 (`NOR40156009`), § 133 (`NOR40072218`).
Die Funktionen antworten ab 1. Jänner 2014 (gelesene Fassungen); davor `none`.

Zitate:
* **§ 124 NO:**
  * § 124 Abs 1 Satz 1: „Die Notare, die im Gebiet eines Bundeslandes ihren Amtssitz haben und die im Verzeichnis der Notariatskandidaten dieses Bundeslandes eingetragenen Notariatskandidaten bilden ein Notariatskollegium.“
  * § 124 Abs 1 Satz 2: „Doch bilden die Notare und Notariatskandidaten in Wien, Niederösterreich und im Burgenland sowie die Notare und Notariatskandidaten in Tirol und Vorarlberg je ein gemeinsames Kollegium.“
  * § 124 Abs 1 Satz 3: „Jedes Kollegium besteht aus der Gruppe der Notare und der Gruppe der Notariatskandidaten.“
  * § 124 Abs 2: „Solange die Zahl der in das Verzeichnis eingetragenen Notariatskandidaten fünf nicht erreicht, haben sie am Kollegium nicht teilzunehmen.“
  * § 124 Abs 3 Satz 1: „Die Notariatskollegien und jede ihrer Gruppen sind Körperschaften des öffentlichen Rechtes.“
  * § 124 Abs 3 Satz 2: „Sie haben die ihnen nach diesem Bundesgesetz zukommenden Aufgaben im eigenen Wirkungsbereich zu besorgen.“
  * § 124 Abs 3 Satz 3: „Dem Bundesminister für Justiz kommt ein Aufsichtsrecht (§ 153 NO) zu, in dessen Rahmen ihm die Notariatskollegien und jede ihrer Gruppen die zur Wahrnehmung der Aufsicht erforderlichen Auskünfte zu erteilen haben.“
  * § 124 Abs 3 Satz 4: „Ferner hat der Bundesminister für Justiz gemäß § 125 Abs. 6 das Recht auf die Versagung oder die Erteilung der Genehmigung von Geschäftsordnungen, die eine Gruppe oder die gemeinsame Versammlung für sich oder diese für die Kammer beschließt.“
* **§ 125 NO:**
  * § 125 Abs 1: „Jeder der beiden Gruppen des Notariatskollegiums obliegt die Wahrung der Ehre und Würde des Standes und die Vertretung der Standesinteressen.“
  * § 125 Abs 2 Satz 1: „Zum Wirkungskreise jeder der beiden Gruppen des Notariatskollegiums gehören:“
  * § 125 Abs 2 Z 1: „die Wahl der jeder Gruppe angehörenden Mitglieder der Notariatskammer und je eines Rechnungsprüfers und dessen Stellvertreters; bei Notariatskollegien mit mehr als 100 Mitgliedern aus der Gruppe der Notare sind statt eines Rechnungsprüfers zwei Rechnungsprüfer aus der Gruppe der Notare zu wählen;“
  * § 125 Abs 2 Z 2: „die Erstattung von Berichten über den Zustand der Rechtspflege, von Anträgen zur Abstellung von Mängeln und von Gesetzesvorschlägen;“
  * § 125 Abs 2 Z 3: „die Erstattung von Anträgen und Gutachten über die Vereinigung oder Trennung von Notariatskollegien und von Vorschlägen über die Organisation des Notariats überhaupt;“
  * § 125 Abs 2 Z 4: „die Abschließung von Kollektivverträgen.“
  * § 125 Abs 3 Satz 1: „Die Prüfung der Buch- und Kassaführung und des Rechnungsabschlusses erfolgt durch die Rechnungsprüfer.“
  * § 125 Abs 3 Satz 2: „§ 141g gilt sinngemäß.“
  * § 125 Abs 4 Satz 1: „Der Beschlußfassung einer gemeinsamen Versammlung beider Gruppen unterliegen:“
  * § 125 Abs 4 Z 1: „die Feststellung des Voranschlages der Einnahmen und Ausgaben der Kammer;“
  * § 125 Abs 4 Z 2: „die Festsetzung der Jahresbeiträge der Mitglieder an die Notariatskammer (Kammerbeiträge), wobei die gemeinsame Versammlung beider Gruppen beschließen kann, dass die Beiträge der Notariatskandidaten jeweils von den Notaren zu entrichten sind, bei denen sie eingetragen sind; nähere Vorschriften zur Festsetzung, Vorschreibung, Einhebung und Eintreibung dieser Beiträge sind in der Beitragsordnung (§ 125a) zu erlassen;“
  * § 125 Abs 4 Z 3: „die Prüfung und Genehmigung der Kammerrechnung;“
  * § 125 Abs 4 Z 4: „die Widmung eines Teiles der Kammerbeiträge für Wohlfahrtszwecke des Standes und seiner Angestellten und die Schaffung und Regelung der solchen Zwecken dienenden Einrichtungen;“
  * § 125 Abs 4 Z 5: „die Wahl und Abberufung des Präsidenten der Notariatskammer;“
  * § 125 Abs 4 Z 7: „die Schaffung von und die Beteiligung an Instituten, Einrichtungen, Fonds, Stiftungen, Unternehmen oder Pensionskassen, die geeignet sind, die sozialen, wirtschaftlichen, organisatorischen, ausbildungsmäßigen oder standespolitischen Interessen des Notariats, seiner Standesmitglieder und ehemaligen Standesmitglieder sowie deren Angehörigen und Hinterbliebenen zu fördern, einschließlich der Festsetzung der zur Erfüllung dieser Aufgaben erforderlichen Beiträge; nähere Vorschriften zur Festsetzung, Vorschreibung, Einhebung und Eintreibung dieser Beiträge sind in der Beitragsordnung (§ 125a) zu erlassen.“
  * § 125 Abs 5: „Zur Beschlußfassung über die in Absatz 2, Z 2 und 3, bezeichneten Gegenstände kann eine gemeinsame Versammlung beider Gruppen einberufen werden, wenn deren Vorsitzende (§ 126, Absatz 1 und 2) damit einverstanden sind.“
  * § 125 Abs 6: „Geschäftsordnungen, die eine Gruppe oder die gemeinsame Versammlung für sich oder diese für die Kammer beschließt, bedürfen der Genehmigung des Bundesministeriums für Justiz.“
* **§ 127 NO:**
  * § 127 Abs 1: „Die Mitglieder des Notariatskollegiums sind zur Teilnahme an den Versammlungen ihrer Gruppe und an den gemeinsamen Versammlungen verpflichtet, jedoch während der Dauer einer Suspension oder Einstellung der Substitutionsberechtigung von der Teilnahme ausgeschlossen.“
  * § 127 Abs 2: „Ein Mitglied, das ohne genügende Entschuldigung ausbleibt, macht sich einer Standespflichtverletzung schuldig und ist von der Notariatskammer mit einer der in § 158 Abs. 5 vorgesehenen Ordnungsstrafen zu belegen, wobei im Fall der Ordnungsstrafe des § 158 Abs. 5 Z 3 die mit der schriftlichen Rüge verbundene Geldbuße höchstens 500 Euro betragen darf.“
  * § 127 Abs 3 Satz 1: „Ein Mitglied des Notariatskollegiums darf an einem Beschlusse nicht teilnehmen, wenn der Gegenstand das Mitglied selbst oder eine Person betrifft, die zu ihm in einem der in § 33 bezeichneten Verhältnisse oder in Kanzleigemeinschaft steht.“
  * § 127 Abs 3 Satz 2: „Ein der Kandidatengruppe angehöriges Mitglied darf auch an Beschlüssen nicht teilnehmen, die den Notar, bei dem es als Kandidat eingetragen ist oder der mit diesem Notar in Kanzleigemeinschaft steht, betreffen.“
  * § 127 Abs 4: „Ein Mitglied, dem ein solches Hindernis entgegensteht, ist verpflichtet, das Hindernis rechtzeitig dem Vorsitzenden anzuzeigen.“
* **§ 128 NO:**
  * § 128 Abs 1: „Jedes Notariatskollegium hat aus seinen Mitgliedern eine Notariatskammer zu wählen.“
  * § 128 Abs 2: „Die Kammer hat ihren Sitz in der Landeshauptstadt, die Kammer für Wien, Niederösterreich und Burgenland in Wien, die Kammer für Tirol und Vorarlberg in Innsbruck.“
  * § 128 Abs 3 Satz 1: „Die Notariatskammer besteht aus einem Notar als Präsidenten, sechs Notaren und drei Notariatskandidaten als Mitgliedern, die Notariatskammer in Wien aus einem Notar als Präsidenten, zwölf Notaren und sechs Notariatskandidaten als Mitgliedern.“
  * § 128 Abs 3 Satz 2: „Falls eine Kandidatengruppe nicht gebildet ist (§ 124 Abs. 2), entfallen die Mitglieder aus dem Kandidatenstand.“
  * § 128 Abs 4 Satz 1: „Die Notariatskammern sind Körperschaften des öffentlichen Rechtes; sie sind berechtigt, das Staatswappen zu führen.“
  * § 128 Abs 4 Satz 2: „Das Amtssiegel einer Notariatskammer hat das Staatswappen und als Umschrift die Bezeichnung der Notariatskammer zu enthalten.“
* **§ 129 NO:**
  * § 129 Abs 1: „Der Präsident der Notariatskammer wird auf drei Jahre in der gemeinsamen Versammlung beider Gruppen aus der Gruppe der Notare in geheimer Wahl mit Stimmzetteln gewählt.“
  * § 129 Abs 2: „Die dem Notarenstand angehörenden Mitglieder der Kammer werden in der Versammlung der Notarengruppe des Kollegiums, die dem Kandidatenstand angehörenden Mitglieder der Kammer in der Versammlung der Kandidatengruppe jeweils auf drei Jahre in geheimer Wahl mit Stimmzetteln gewählt.“
  * § 129 Abs 3 Satz 1: „Der Präsident und die Kammermitglieder haben nach Ablauf dieser Zeit ihre Amtstätigkeit bis zur Neuwahl fortzusetzen und sind auch nach Ablauf der Amtsdauer wieder wählbar.“
  * § 129 Abs 3 Satz 2: „Sinkt die Zahl der in einer Liste eingetragenen Kandidaten unter fünf (§ 124 Abs. 2), so bleiben die dem Kandidatenstand angehörenden Mitglieder, sofern ihre Amtsdauer nicht bereits vorher abläuft, bis zum Ende des laufenden Kalenderjahres im Amt.“
  * § 129 Abs 4: „Der Präsident und mindestens die Hälfte der Mitglieder müssen am Orte der Kammer oder in solcher Entfernung von diesem Ort ihren Amtssitz oder Dienstort haben, daß sie mit den vorhandenen Verkehrsmitteln leicht und in kurzer Zeit an den Sitz der Kammer gelangen können.“
  * § 129 Abs 5: „Das Ergebnis der Wahlen (§§ 125, Absatz 2, Z 1, Absatz 4, Z 5, und 126, Absatz 2) ist dem Präsidium des Gerichtshofes erster Instanz am Sitze der Kammer und dem Präsidium des Oberlandesgerichtes sowie dem Bundesministerium für Justiz, das Ergebnis der Wahlen der Kandidatengruppe auch dem Präsidenten der Kammer anzuzeigen.“
* **§ 130 NO:**
  * § 130 Abs 1 Satz 1: „Wählbar sind in der Notarengruppe alle dem Kollegium angehörigen Notare, in der Gruppe der Notariatskandidaten nur Kandidaten, die substitutionsfähig sind (§ 119 Abs. 3).“
  * § 130 Abs 1 Satz 2: „Sind solche Kandidaten nicht vorhanden oder werden sie nicht gewählt, so entfällt für die Wahlperiode die Entsendung von Kammermitgliedern aus dem Stande der Notariatskandidaten ganz oder zum Teile.“
  * § 130 Abs 2: „Das Amt erlischt, wenn die Voraussetzungen der Wählbarkeit entfallen.“
  * § 130 Abs 3: „Im Falle einer Unterbrechung der Praxis wird das Amt wieder erlangt, wenn der Kandidat innerhalb sechs Wochen nach der Streichung wieder in das Verzeichnis der Notariatskandidaten des Kammersprengels eingetragen wird und nicht schon gemäß § 133, Absatz 4, eine Ergänzungswahl stattgefunden hat.“
* **§ 132 NO:**
  * § 132 Abs 1: „Der Gewählte darf die Wahl ohne wichtigen Grund nicht ablehnen, doch kann ein Notar die Wahl ablehnen, wenn er schon ein Amt in der betreffenden Kammer versehen hat und seit seinem Austritt aus der Kammer noch nicht drei Jahre verstrichen sind.“
  * § 132 Abs 2: „Die Bestimmung des Absatzes 1 gilt sinngemäß für die Niederlegung des übernommenen Amtes.“
  * § 132 Abs 3: „Über die Wichtigkeit der geltend gemachten Gründe entscheidet in beiden Fällen die Notariatskammer.“
* **§ 133 NO:**
  * § 133 Abs 1 Satz 1: „Der Präsident wird im Falle der Verhinderung durch einen von der Kammer aus den dem Notarenstand angehörigen Kammermitgliedern gewählten Stellvertreter und, wenn ein solcher nicht gewählt ist, durch jenes dem Notarenstand angehörige Mitglied der Kammer vertreten, das am längsten das Amt eines Notars versieht.“
  * § 133 Abs 1 Satz 2: „Zum Zweck der elektronischen Unterfertigung bei Führung der Geschäfte der Notariatskammer hat sich der Präsident seiner elektronischen Notarsignatur unter Beisetzung einer bildlichen Darstellung des Amtssiegels der Notariatskammer (§ 19 Abs. 3 E-GovG) und des Vermerks … als Präsident der Notariatskammer … zu bedienen; entsprechendes gilt sinngemäß auch für seine Stellvertreter.“
  * § 133 Abs 2: „Wenn der Präsident ausscheidet, hat das Notariatskollegium einen anderen Präsidenten zu wählen.“
  * § 133 Abs 3 Satz 1: „Wenn ein Kammermitglied ausscheidet, kann die Kammer eine Ergänzungswahl für den Rest der Amtsdauer anordnen.“
  * § 133 Abs 3 Satz 2: „Eine solche Ergänzungswahl muß vorgenommen werden, wenn die Mitgliederzahl auf die zur Beschlußfähigkeit der Kammer erforderliche Zahl oder die Zahl der Mitglieder aus dem Kandidatenstande unter die Hälfte sinkt.“
  * § 133 Abs 4 Satz 1: „Für ein Mitglied aus dem Kandidatenstande, das durch Unterbrechung der Praxis ausscheidet, ist eine Ergänzungswahl vorzunehmen.“
  * § 133 Abs 4 Satz 2: „Vor Ablauf der im § 130, Absatz 3, genannten Frist kann eine Ergänzungswahl nur vorgenommen werden, wenn dieses Mitglied sich einem anderen Berufe zuwendet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §124`, `§125`, `§127`, `§128`, `§129`, `§130`, `§132`, `§133` (Justiz, nur Rechtssätze): je 0 Treffer; VfGH zu § 124: 1 Treffer (WI-3/78, Wahlanfechtung; nur Trefferliste, frühere Fassung).

## Befunde

* Wien, Niederösterreich und Burgenland sowie Tirol und Vorarlberg bilden je ein gemeinsames Kollegium (`kollegium_124`).
* Kandidaten nehmen erst ab fünf eingetragenen Kandidaten teil; ohne Kandidatengruppe hat die Kammer keine Kandidatenmitglieder (`groesse_128`).

## Annahmen

* Die Zahl der Kandidaten ist die Zahl im Verzeichnis dieses Kollegiums.
* Ob ein Grund wichtig ist (§ 132), entscheidet die Kammer; hier Eingabe.

## Nicht modelliert

* § 129 Abs 1, 2: Wahlorgan (gemeinsame Versammlung bzw. Gruppenversammlung) und geheime Wahl mit Stimmzetteln sind Verfahrensvorschriften; die Stelle
  nennt für einen Verstoß keine Rechtsfolge, daher nicht gerechnet (nur die Amtsdauer, `amtsdauerEnde129`).
* @nicht-modelliert 10001677/p124/abs1/satz1: Wer das Kollegium bildet (Personenkreis), Inhalt von `kollegium124` mit den Ländern; keine Rechtsfolge.
* @nicht-modelliert 10001677/p124/abs1/satz3: Jedes Kollegium hat zwei Gruppen.
* @nicht-modelliert 10001677/p124/abs3/satz1: Körperschaft öffentlichen Rechtes, Statusaussage.
* @nicht-modelliert 10001677/p124/abs3/satz2: Aufgaben im eigenen Wirkungsbereich, Statusaussage.
* @nicht-modelliert 10001677/p124/abs3/satz3: Aufsichtsrecht (§ 153 NO) und Auskünfte.
* @nicht-modelliert 10001677/p124/abs3/satz4: Genehmigungsrecht nach § 125 Abs 6.
* @nicht-modelliert 10001677/p125/abs1: Aufgabe (Ehre und Würde des Standes, Standesinteressen).
* @nicht-modelliert 10001677/p125/abs2/satz1: Einleitung des Aufgabenkatalogs.
* @nicht-modelliert 10001677/p125/abs2/z2: Berichte und Anträge zur Rechtspflege (Katalog).
* @nicht-modelliert 10001677/p125/abs2/z3: Anträge zu Kollegien und Organisation (Katalog).
* @nicht-modelliert 10001677/p125/abs2/z4: Kollektivverträge (Katalog; in Abs 5 nicht genannt).
* @nicht-modelliert 10001677/p125/abs3/satz1: Prüfung durch die Rechnungsprüfer (Aufgabe).
* @nicht-modelliert 10001677/p125/abs3/satz2: § 141g sinngemäß (Verweis).
* @nicht-modelliert 10001677/p125/abs4/satz1: Einleitung des Katalogs der gemeinsamen Versammlung.
* @nicht-modelliert 10001677/p125/abs4/z1: Voranschlag (Katalog).
* @nicht-modelliert 10001677/p125/abs4/z2: Kammerbeiträge und Beitragsordnung; die Ordnung selbst in `NO.Beitragsordnung`.
* @nicht-modelliert 10001677/p125/abs4/z3: Kammerrechnung (Katalog).
* @nicht-modelliert 10001677/p125/abs4/z4: Wohlfahrtszwecke (Katalog).
* @nicht-modelliert 10001677/p125/abs4/z5: Wahl und Abberufung des Präsidenten; die Mehrheiten in `NO.Beschluesse`.
* @nicht-modelliert 10001677/p125/abs4/z7: Institute und Einrichtungen (Katalog).
* @nicht-modelliert 10001677/p125/abs6: Geschäftsordnungen bedürfen der Genehmigung; keine Voraussetzung.
* @nicht-modelliert 10001677/p128/abs1: Pflicht zur Wahl einer Kammer.
* @nicht-modelliert 10001677/p128/abs4/satz1: Status und Staatswappen.
* @nicht-modelliert 10001677/p128/abs4/satz2: Amtssiegel.
* @nicht-modelliert 10001677/p133/abs1/satz2: elektronische Unterfertigung des Präsidenten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 124, 125, 127 bis 130, 132, 133 NO (Kollegien nach Ländern, Größe der Kammer, Befangenheit, Fehlen bei Versammlungen, Amtsdauer, Wählbarkeit, Ablehnung, Ergänzungswahl) | `kollegium_124`, `groesse_128`, `befangen_127`

namespace AustrianLawLean.NO.Kollegium

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab wann die Funktionen antworten. -/
def abKollegium (stichtag : Datum) : Bool := Datum.le ⟨2014, 1, 1⟩ stichtag

/-- Die Notariatskollegien. -/
inductive Kollegium124 where
  | wienNiederoesterreichBurgenland
  | tirolVorarlberg
  | einzeln (l : Bundesland)
  deriving DecidableEq, Repr

/-- § 124 Abs 1 Satz 2 NO: das Kollegium eines Landes.
    @key 10001677/p124/abs1/satz2 -/
def kollegium124 (stichtag : Datum) (l : Bundesland) : Option Kollegium124 :=
  if !abKollegium stichtag then none
  else some (match l with
    | .wien | .niederoesterreich | .burgenland => .wienNiederoesterreichBurgenland
    | .tirol | .vorarlberg => .tirolVorarlberg
    | x => .einzeln x)

/-- § 124 Abs 2 NO: Nehmen die Kandidaten am Kollegium teil?
    @key 10001677/p124/abs2 -/
def kandidatenGruppe124 (stichtag : Datum) (eingetragen : Nat) : Option Bool :=
  if !abKollegium stichtag then none else some (decide (5 ≤ eingetragen))

/-- Der Sitz; `keinKollegium`: dieses Land hat kein eigenes Kollegium (§ 124 Abs 1). -/
inductive Sitz128 where
  | ort (name : String)
  | keinKollegium
  deriving DecidableEq, Repr

/-- § 128 Abs 2 NO: der Sitz der Kammer.
    @key 10001677/p128/abs2 -/
def sitz128 (stichtag : Datum) (k : Kollegium124) : Option Sitz128 :=
  if !abKollegium stichtag then none
  else some (match k with
    | .wienNiederoesterreichBurgenland => .ort "Wien"
    | .tirolVorarlberg => .ort "Innsbruck"
    | .einzeln l => match l with
      | .kaernten => .ort "Klagenfurt"
      | .oberoesterreich => .ort "Linz"
      | .salzburg => .ort "Salzburg"
      | .steiermark => .ort "Graz"
      | _ => .keinKollegium)

/-- § 128 Abs 3 NO: (Notare samt Präsident, Kandidaten) der Kammer; ohne Kandidatengruppe entfallen deren Mitglieder.
    @key 10001677/p128/abs3/satz1
    @key 10001677/p128/abs3/satz2 -/
def kammerGroesse128 (stichtag : Datum) (wien kandidatenGruppe : Bool) : Option (Nat × Nat) :=
  if !abKollegium stichtag then none
  else some (if wien then (13, if kandidatenGruppe then 6 else 0) else (7, if kandidatenGruppe then 3 else 0))

/-- § 125 Abs 2 Z 1 NO: Zahl der Rechnungsprüfer aus der Gruppe der Notare (je mit Stellvertreter); zwei ab mehr als 100 Mitgliedern dieser Gruppe.
    @key 10001677/p125/abs2/z1 -/
def rechnungspruefer125 (stichtag : Datum) (notareImKollegium : Nat) : Option Nat :=
  if !abKollegium stichtag then none else some (if 100 < notareImKollegium then 2 else 1)

/-- Der Gegenstand einer Versammlung nach § 125 Abs 2. -/
inductive Gegenstand125 where
  | wahlen
  | berichte
  | organisation
  | kollektivvertraege
  deriving DecidableEq, Repr

/-- § 125 Abs 5 NO: Darf eine gemeinsame Versammlung über diesen Gegenstand einberufen werden? Zu Z 2 und 3, wenn beide Vorsitzenden einverstanden sind;
    zu den anderen Gegenständen sagt Abs 5 nichts.
    @key 10001677/p125/abs5 -/
def gemeinsameVersammlungErlaubt125 (stichtag : Datum) (g : Gegenstand125) (beideEinverstanden : Bool) : Option Wertung :=
  if !abKollegium stichtag then none
  else some (match g with
    | .berichte | .organisation => Wertung.ofBool beideEinverstanden
    | .wahlen | .kollektivvertraege => .offen)

/-- § 127 Abs 1 NO: Pflicht zur Teilnahme; bei Suspension oder eingestellter Substitutionsberechtigung ausgeschlossen.
    @key 10001677/p127/abs1 -/
def teilnahmepflicht127 (stichtag : Datum) (suspendiert substitutionEingestellt : Bool) : Option Bool :=
  if !abKollegium stichtag then none else some (!(suspendiert || substitutionEingestellt))

/-- Die Ordnungsstrafe für das Fehlen. -/
structure Ordnungsstrafe127 where
  /-- § 158 Abs 5 NO. -/
  strafeNachParagraph158Abs5 : Bool
  /-- Höchste Geldbuße neben der schriftlichen Rüge (§ 158 Abs 5 Z 3) in Euro. -/
  geldbusseHoechstens : Nat
  deriving DecidableEq, Repr

/-- Die Folge des Ausbleibens. -/
inductive Fehlen127 where
  /-- Keine Teilnahmepflicht. -/
  | keinePflicht
  /-- Genügend entschuldigt: keine Standespflichtverletzung, keine Strafe. -/
  | keineVerletzung
  | verletzung (strafe : Ordnungsstrafe127)
  /-- Offen, ob genügend entschuldigt: offen, ob Verletzung und Strafe. -/
  | offen
  deriving DecidableEq, Repr

/-- § 127 Abs 2 NO: Ohne genügende Entschuldigung ausgeblieben: Standespflichtverletzung mit Ordnungsstrafe; Geldbuße höchstens 500 Euro. Die Strafe
    hängt an der Verletzung.
    @key 10001677/p127/abs2 -/
def fehlen127 (stichtag : Datum) (pflicht : Bool) (genuegendEntschuldigt : Wertung) : Option Fehlen127 :=
  if !abKollegium stichtag then none
  else if !pflicht then some .keinePflicht
  else some (match genuegendEntschuldigt with
    | .ja => .keineVerletzung
    | .nein => .verletzung ⟨true, 500⟩
    | .offen => .offen)

/-- Die Beziehung des Gegenstands zum Mitglied. -/
structure Betroffenheit127 where
  selbst : Bool
  /-- Verhältnis des § 33 (`NO.Befangenheit`). -/
  verhaeltnis33 : Bool
  kanzleigemeinschaft : Bool
  /-- Mitglied der Kandidatengruppe. -/
  kandidat : Bool
  /-- Betrifft den Notar, bei dem es eingetragen ist, oder dessen Kanzleigemeinschaft. -/
  eigenerNotar : Bool

/-- § 127 Abs 3 NO: Darf das Mitglied an dem Beschluss nicht teilnehmen?
    @key 10001677/p127/abs3/satz1
    @key 10001677/p127/abs3/satz2 -/
def ausgeschlossen127 (stichtag : Datum) (b : Betroffenheit127) : Option Bool :=
  if !abKollegium stichtag then none
  else some (b.selbst || b.verhaeltnis33 || b.kanzleigemeinschaft || (b.kandidat && b.eigenerNotar))

/-- § 127 Abs 4 NO: Muss das Mitglied das Hindernis dem Vorsitzenden anzeigen?
    @key 10001677/p127/abs4 -/
def anzeigepflicht127 (stichtag : Datum) (b : Betroffenheit127) : Option Bool := ausgeschlossen127 stichtag b

/-- § 129 Abs 1 und 2 NO: Ende der Amtsdauer von drei Jahren. **Lesart:** Der Text nennt den Beginn nicht (Wahl oder Amtsantritt); er ist Eingabe. Das
    Ende ist der gleich bezeichnete Tag drei Jahre später, ein bloßer Zeitablauf, ohne Verschiebung an freien Tagen.
    @key 10001677/p129/abs1
    @key 10001677/p129/abs2 -/
def amtsdauerEnde129 (stichtag beginn : Datum) : Option Datum :=
  if !abKollegium stichtag then none else some (beginn.plusJahre 3)

/-- § 129 Abs 3 Satz 1 NO: Nach Ablauf der Amtsdauer wird bis zur Neuwahl weiter amtiert; Wiederwahl ist zulässig.
    @key 10001677/p129/abs3/satz1 -/
def imAmt129 (stichtag : Datum) (gewaehltAm heute : Datum) (neuGewaehlt : Bool) : Option Bool :=
  if !abKollegium stichtag then none
  else some (Datum.le gewaehltAm heute && !neuGewaehlt)

/-- Bis wann ein Kandidatenmitglied im Amt bleibt. -/
inductive KandidatenEnde129 where
  | bis (tag : Datum)
  /-- Fünf Kandidaten oder mehr: Satz 2 greift nicht. -/
  | regelGreiftNicht
  deriving DecidableEq, Repr

/-- § 129 Abs 3 Satz 2 NO: Sinkt die Zahl der Kandidaten unter fünf, bleiben die Kandidatenmitglieder bis Jahresende, sofern die Amtsdauer nicht früher abläuft.
    Ergebnis: das letzte Datum im Amt.
    @key 10001677/p129/abs3/satz2 -/
def bisKandidatenMitglied129 (stichtag : Datum) (kandidaten : Nat) (jahr : Nat) (amtsdauerEnde : Datum) : Option KandidatenEnde129 :=
  if !abKollegium stichtag then none
  else if 5 ≤ kandidaten then some .regelGreiftNicht
  else some (.bis (if Datum.lt amtsdauerEnde ⟨jahr, 12, 31⟩ then amtsdauerEnde else ⟨jahr, 12, 31⟩))

/-- § 129 Abs 4 NO: Präsident und mindestens die Hälfte der Mitglieder müssen den Kammerort leicht und kurz erreichen.
    @key 10001677/p129/abs4 -/
def naehe129 (stichtag : Datum) (praesidentNah : Bool) (nahe mitglieder : Nat) : Option Bool :=
  if !abKollegium stichtag then none else some (praesidentNah && decide (mitglieder ≤ 2 * nahe))

/-- Die gewählte Stelle. -/
inductive Wahl129 where
  | praesidentOderNotarmitglieder
  | kandidatenmitglieder
  deriving DecidableEq, Repr

/-- § 129 Abs 5 NO: Wem ist das Wahlergebnis anzuzeigen?
    @key 10001677/p129/abs5 -/
def anzeigeEmpfaenger129 (stichtag : Datum) (w : Wahl129) : Option (List String) :=
  if !abKollegium stichtag then none
  else some (["Präsidium des Gerichtshofs erster Instanz am Sitz der Kammer", "Präsidium des Oberlandesgerichts", "Bundesministerium für Justiz"] ++
    (if w = .kandidatenmitglieder then ["Präsident der Kammer"] else []))

/-- § 130 Abs 1 NO: Wählbar: in der Notarengruppe alle Notare, in der Kandidatengruppe nur substitutionsfähige (§ 119 Abs 3).
    @key 10001677/p130/abs1/satz1 -/
def waehlbar130 (stichtag : Datum) (notar kandidat substitutionsfaehig : Bool) : Option Bool :=
  if !abKollegium stichtag then none else some (notar || (kandidat && substitutionsfaehig))

/-- § 130 Abs 1 Satz 2 NO: Werden keine (oder zu wenige) wählbare Kandidaten gewählt, entfallen für die Periode die Plätze ganz oder teilweise.
    Ergebnis: die Zahl der entsendeten Kandidaten.
    @key 10001677/p130/abs1/satz2 -/
def entsendet130 (stichtag : Datum) (plaetze gewaehlte : Nat) : Option Nat :=
  if !abKollegium stichtag then none else some (min plaetze gewaehlte)

/-- § 130 Abs 2 NO: Erlischt das Amt?
    @key 10001677/p130/abs2 -/
def amtErlischt130 (stichtag : Datum) (waehlbarJetzt : Bool) : Option Bool :=
  if !abKollegium stichtag then none else some (!waehlbarJetzt)

/-- § 130 Abs 3 NO: Wird das Amt nach Unterbrechung der Praxis wiedererlangt? Wiedereintragung binnen sechs Wochen nach der Streichung und noch keine
    Ergänzungswahl; fällt das Fristende auf einen freien Tag, ist die Verschiebung offen.
    @key 10001677/p130/abs3 -/
def amtWieder130 (k : Fristende.Fristkalender) (stichtag streichung wiedereintragung : Datum) (ergaenzungswahl : Bool) : Option Wertung :=
  if !abKollegium stichtag then none
  else if ergaenzungswahl then some .nein
  else
    let ende := streichung.plusTage 42
    some (MaterielleFrist.inFristVerschiebungOffen k ende wiedereintragung)

/-- Der Anlass einer Ablehnung. -/
structure Ablehnung132 where
  wichtigerGrund : Wertung := .offen
  istNotar : Bool
  schonEinAmt : Bool
  austritt : Datum
  erklaertAm : Datum

/-- § 132 Abs 1 und 2 NO: Darf der Gewählte ablehnen (oder sein Amt niederlegen)? Nur aus wichtigem Grund; ein Notar auch ohne, wenn er schon ein Amt versehen hat
    und seit dem Austritt aus der Kammer noch keine drei Jahre verstrichen sind.
    @key 10001677/p132/abs1
    @key 10001677/p132/abs2 -/
def ablehnungZulaessig132 (stichtag : Datum) (a : Ablehnung132) : Option Wertung :=
  if !abKollegium stichtag then none
  else
    let frueher := a.istNotar && a.schonEinAmt && Datum.le a.erklaertAm (a.austritt.plusJahre 3)
    some (if frueher then .ja else a.wichtigerGrund)

/-- § 132 Abs 3 NO: Wer entscheidet über die Wichtigkeit?
    @key 10001677/p132/abs3 -/
def entscheidetWichtigkeit132 (stichtag : Datum) : Option String :=
  if !abKollegium stichtag then none else some "Notariatskammer"

/-- § 133 Abs 1 Satz 1 NO: Wer vertritt den verhinderten Präsidenten? Der gewählte Stellvertreter, sonst das dienstälteste Notarmitglied.
    @key 10001677/p133/abs1/satz1 -/
def vertreter133 (stichtag : Datum) (stellvertreterGewaehlt : Bool) : Option String :=
  if !abKollegium stichtag then none
  else some (if stellvertreterGewaehlt then "gewählter Stellvertreter" else "dienstältestes Notarmitglied der Kammer")

/-- § 133 Abs 2 NO: Wählt das Kollegium nach dem Ausscheiden des Präsidenten einen anderen?
    @key 10001677/p133/abs2 -/
def neuerPraesident133 (stichtag : Datum) (ausgeschieden : Bool) : Option Wertung :=
  if !abKollegium stichtag then none else some (if ausgeschieden then .ja else .offen)

/-- Die Ergänzungswahl. -/
inductive Ergaenzung133 where
  | muss
  | kann
  deriving DecidableEq, Repr

/-- § 133 Abs 3 NO: Nach dem Ausscheiden eines Kammermitglieds kann die Kammer eine Ergänzungswahl anordnen; sie muss, wenn die Mitgliederzahl auf die für die
    Beschlussfähigkeit erforderliche Zahl sinkt oder die Kandidatenmitglieder unter die Hälfte sinken. Die Grenze der Beschlussfähigkeit (§ 135) ist Eingabe.
    @key 10001677/p133/abs3/satz1
    @key 10001677/p133/abs3/satz2 -/
def ergaenzungswahl133 (stichtag : Datum) (mitglieder beschlussfaehigAb kandidaten kandidatenSoll : Nat) : Option Ergaenzung133 :=
  if !abKollegium stichtag then none
  else some (if mitglieder ≤ beschlussfaehigAb || 2 * kandidaten < kandidatenSoll then .muss else .kann)

/-- § 133 Abs 4 NO: Kandidatenmitglied, das durch Unterbrechung der Praxis ausscheidet: Ergänzungswahl ist vorzunehmen; vor Ablauf der sechs Wochen (§ 130 Abs 3)
    nur, wenn sich das Mitglied einem anderen Beruf zuwendet. Ergebnis: darf sie jetzt vorgenommen werden? Dieselbe Fristrechnung wie `amtWieder130`:
    Fällt das Fristende auf einen freien Tag, ist es offen.
    @key 10001677/p133/abs4/satz1
    @key 10001677/p133/abs4/satz2 -/
def ergaenzungJetzt133 (k : Fristende.Fristkalender) (stichtag streichung heute : Datum) (andererBeruf : Bool) : Option Wertung :=
  if !abKollegium stichtag then none
  else some (if andererBeruf then .ja else (MaterielleFrist.inFristVerschiebungOffen k (streichung.plusTage 42) heute).nicht)

/-- Die gemeinsamen Kollegien und die Sitze. -/
theorem kollegium_124 :
    kollegium124 ⟨2026, 1, 1⟩ .burgenland = some .wienNiederoesterreichBurgenland ∧ kollegium124 ⟨2026, 1, 1⟩ .wien = some .wienNiederoesterreichBurgenland ∧
    kollegium124 ⟨2026, 1, 1⟩ .niederoesterreich = some .wienNiederoesterreichBurgenland ∧ kollegium124 ⟨2026, 1, 1⟩ .vorarlberg = some .tirolVorarlberg ∧
    kollegium124 ⟨2026, 1, 1⟩ .tirol = some .tirolVorarlberg ∧ kollegium124 ⟨2026, 1, 1⟩ .salzburg = some (.einzeln .salzburg) ∧
    sitz128 ⟨2026, 1, 1⟩ .wienNiederoesterreichBurgenland = some (.ort "Wien") ∧ sitz128 ⟨2026, 1, 1⟩ .tirolVorarlberg = some (.ort "Innsbruck") ∧
    sitz128 ⟨2026, 1, 1⟩ (.einzeln .kaernten) = some (.ort "Klagenfurt") ∧ sitz128 ⟨2026, 1, 1⟩ (.einzeln .oberoesterreich) = some (.ort "Linz") ∧
    sitz128 ⟨2026, 1, 1⟩ (.einzeln .salzburg) = some (.ort "Salzburg") ∧ sitz128 ⟨2026, 1, 1⟩ (.einzeln .steiermark) = some (.ort "Graz") ∧
    sitz128 ⟨2026, 1, 1⟩ (.einzeln .wien) = some .keinKollegium ∧ sitz128 ⟨2013, 12, 31⟩ (.einzeln .salzburg) = none ∧
    kollegium124 ⟨2013, 12, 31⟩ .wien = none := by
  decide

/-- Kandidaten ab fünf; Größe der Kammer; zwei Rechnungsprüfer ab 101 Notaren. -/
theorem groesse_128 :
    kandidatenGruppe124 ⟨2026, 1, 1⟩ 4 = some false ∧ kandidatenGruppe124 ⟨2026, 1, 1⟩ 5 = some true ∧
    kammerGroesse128 ⟨2026, 1, 1⟩ true true = some (13, 6) ∧ kammerGroesse128 ⟨2026, 1, 1⟩ true false = some (13, 0) ∧
    kammerGroesse128 ⟨2026, 1, 1⟩ false true = some (7, 3) ∧ kammerGroesse128 ⟨2026, 1, 1⟩ false false = some (7, 0) ∧
    rechnungspruefer125 ⟨2026, 1, 1⟩ 100 = some 1 ∧ rechnungspruefer125 ⟨2026, 1, 1⟩ 101 = some 2 := by
  decide

/-- Gemeinsame Versammlung zu Berichten und Organisation nur mit beider Einverständnis. -/
theorem gemeinsam_125 :
    gemeinsameVersammlungErlaubt125 ⟨2026, 1, 1⟩ .berichte true = some .ja ∧ gemeinsameVersammlungErlaubt125 ⟨2026, 1, 1⟩ .organisation false = some .nein ∧
    gemeinsameVersammlungErlaubt125 ⟨2026, 1, 1⟩ .wahlen true = some .offen ∧ gemeinsameVersammlungErlaubt125 ⟨2026, 1, 1⟩ .kollektivvertraege true = some .offen := by
  decide

/-- Befangenheit: selbst, Verhältnis nach § 33, Kanzleigemeinschaft, für Kandidaten auch der eigene Notar. -/
theorem befangen_127 :
    ausgeschlossen127 ⟨2026, 1, 1⟩ ⟨true, false, false, false, false⟩ = some true ∧ ausgeschlossen127 ⟨2026, 1, 1⟩ ⟨false, true, false, false, false⟩ = some true ∧
    ausgeschlossen127 ⟨2026, 1, 1⟩ ⟨false, false, true, false, false⟩ = some true ∧ ausgeschlossen127 ⟨2026, 1, 1⟩ ⟨false, false, false, true, true⟩ = some true ∧
    ausgeschlossen127 ⟨2026, 1, 1⟩ ⟨false, false, false, false, true⟩ = some false ∧ ausgeschlossen127 ⟨2026, 1, 1⟩ ⟨false, false, false, true, false⟩ = some false ∧
    anzeigepflicht127 ⟨2026, 1, 1⟩ ⟨true, false, false, false, false⟩ = some true ∧ anzeigepflicht127 ⟨2026, 1, 1⟩ ⟨false, false, false, false, false⟩ = some false := by
  decide

/-- Teilnahmepflicht und Folgen des Fehlens. -/
theorem fehlen_127 :
    teilnahmepflicht127 ⟨2026, 1, 1⟩ false false = some true ∧ teilnahmepflicht127 ⟨2026, 1, 1⟩ true false = some false ∧
    teilnahmepflicht127 ⟨2026, 1, 1⟩ false true = some false ∧
    fehlen127 ⟨2026, 1, 1⟩ true .nein = some (.verletzung ⟨true, 500⟩) ∧ fehlen127 ⟨2026, 1, 1⟩ true .ja = some .keineVerletzung ∧
    fehlen127 ⟨2026, 1, 1⟩ true .offen = some .offen ∧ fehlen127 ⟨2026, 1, 1⟩ false .nein = some .keinePflicht ∧
    fehlen127 ⟨2013, 12, 31⟩ true .nein = none := by
  decide

/-- Amtsdauer, Jahresende bei zu wenigen Kandidaten, Nähe zum Kammerort, Anzeige der Wahl. -/
theorem amt_129 :
    imAmt129 ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ false = some true ∧ imAmt129 ⟨2026, 1, 1⟩ ⟨2023, 1, 1⟩ ⟨2026, 1, 1⟩ true = some false ∧
    imAmt129 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2026, 1, 1⟩ false = some false ∧
    bisKandidatenMitglied129 ⟨2026, 1, 1⟩ 4 2026 ⟨2028, 1, 1⟩ = some (.bis ⟨2026, 12, 31⟩) ∧ bisKandidatenMitglied129 ⟨2026, 1, 1⟩ 4 2026 ⟨2026, 6, 30⟩ = some (.bis ⟨2026, 6, 30⟩) ∧
    bisKandidatenMitglied129 ⟨2026, 1, 1⟩ 5 2026 ⟨2028, 1, 1⟩ = some .regelGreiftNicht ∧
    amtsdauerEnde129 ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ = some ⟨2029, 3, 2⟩ ∧ amtsdauerEnde129 ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ = some ⟨2027, 2, 28⟩ ∧
    naehe129 ⟨2026, 1, 1⟩ true 5 10 = some true ∧ naehe129 ⟨2026, 1, 1⟩ true 4 10 = some false ∧ naehe129 ⟨2026, 1, 1⟩ false 10 10 = some false ∧
    (anzeigeEmpfaenger129 ⟨2026, 1, 1⟩ .praesidentOderNotarmitglieder).map List.length = some 3 ∧
    (anzeigeEmpfaenger129 ⟨2026, 1, 1⟩ .kandidatenmitglieder).map List.length = some 4 := by
  decide

/-- Wählbar sind Notare und substitutionsfähige Kandidaten; die Wiedereintragung binnen sechs Wochen erhält das Amt. -/
theorem waehlbar_130 :
    waehlbar130 ⟨2026, 1, 1⟩ true false false = some true ∧ waehlbar130 ⟨2026, 1, 1⟩ false true true = some true ∧
    waehlbar130 ⟨2026, 1, 1⟩ false true false = some false ∧ waehlbar130 ⟨2026, 1, 1⟩ false false true = some false ∧
    entsendet130 ⟨2026, 1, 1⟩ 3 1 = some 1 ∧ entsendet130 ⟨2026, 1, 1⟩ 3 5 = some 3 ∧
    amtErlischt130 ⟨2026, 1, 1⟩ false = some true ∧ amtErlischt130 ⟨2026, 1, 1⟩ true = some false ∧
    amtWieder130 Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false = some .ja ∧
    amtWieder130 Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false = some .nein ∧
    amtWieder130 Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ true = some .nein := by
  decide

/-- Ablehnung: wichtiger Grund, oder Notar innerhalb von drei Jahren nach dem Austritt. -/
theorem ablehnung_132 :
    ablehnungZulaessig132 ⟨2026, 1, 1⟩ ⟨.nein, true, true, ⟨2023, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = some .ja ∧
    ablehnungZulaessig132 ⟨2026, 1, 1⟩ ⟨.nein, true, true, ⟨2023, 3, 1⟩, ⟨2026, 3, 2⟩⟩ = some .nein ∧
    ablehnungZulaessig132 ⟨2026, 1, 1⟩ ⟨.nein, false, true, ⟨2025, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = some .nein ∧
    ablehnungZulaessig132 ⟨2026, 1, 1⟩ ⟨.nein, true, false, ⟨2025, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = some .nein ∧
    ablehnungZulaessig132 ⟨2026, 1, 1⟩ ⟨.ja, false, false, ⟨2025, 3, 1⟩, ⟨2026, 3, 1⟩⟩ = some .ja ∧
    entscheidetWichtigkeit132 ⟨2026, 1, 1⟩ = some "Notariatskammer" := by
  decide

/-- Vertretung, neuer Präsident und Ergänzungswahl. -/
theorem ergaenzung_133 :
    vertreter133 ⟨2026, 1, 1⟩ true = some "gewählter Stellvertreter" ∧ vertreter133 ⟨2026, 1, 1⟩ false = some "dienstältestes Notarmitglied der Kammer" ∧
    neuerPraesident133 ⟨2026, 1, 1⟩ true = some .ja ∧ neuerPraesident133 ⟨2026, 1, 1⟩ false = some .offen ∧
    ergaenzungswahl133 ⟨2026, 1, 1⟩ 8 5 3 3 = some .kann ∧ ergaenzungswahl133 ⟨2026, 1, 1⟩ 5 5 3 3 = some .muss ∧
    ergaenzungswahl133 ⟨2026, 1, 1⟩ 8 5 1 3 = some .muss ∧ ergaenzungswahl133 ⟨2026, 1, 1⟩ 8 5 2 3 = some .kann ∧
    ergaenzungJetzt133 Fristende.kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false = some .nein ∧
    ergaenzungJetzt133 Fristende.kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false = some .ja ∧
    ergaenzungJetzt133 Fristende.kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true = some .ja ∧
    amtWieder130 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 2, 23⟩ ⟨2026, 4, 7⟩ false = some .offen ∧
    ergaenzungJetzt133 Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 2, 23⟩ ⟨2026, 4, 7⟩ false = some .offen := by
  decide

/-- Die Stichtage: vor 2014 keine Antwort. -/
theorem stichtage_kollegium :
    abKollegium ⟨2014, 1, 1⟩ = true ∧ abKollegium ⟨2013, 12, 31⟩ = false ∧
    kandidatenGruppe124 ⟨2013, 12, 31⟩ 7 = none ∧ teilnahmepflicht127 ⟨2013, 12, 31⟩ false false = none ∧
    ausgeschlossen127 ⟨2013, 12, 31⟩ ⟨true, false, false, false, false⟩ = none ∧ imAmt129 ⟨2013, 12, 31⟩ ⟨2012, 1, 1⟩ ⟨2013, 1, 1⟩ false = none ∧
    naehe129 ⟨2013, 12, 31⟩ true 5 5 = none ∧ waehlbar130 ⟨2013, 12, 31⟩ true false false = none ∧
    amtErlischt130 ⟨2013, 12, 31⟩ true = none ∧
    ergaenzungJetzt133 Fristende.kalender2026 ⟨2013, 12, 31⟩ ⟨2013, 1, 1⟩ ⟨2013, 3, 1⟩ false = none ∧ amtsdauerEnde129 ⟨2013, 12, 31⟩ ⟨2012, 1, 1⟩ = none := by
  decide

/-- Randfälle: Wahltag zählt als Amtsbeginn; Jahresende; genau die Hälfte der Kandidaten erzwingt keine Ergänzungswahl. -/
theorem raender_129_133 :
    imAmt129 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false = some true ∧
    bisKandidatenMitglied129 ⟨2026, 1, 1⟩ 4 2026 ⟨2026, 12, 30⟩ = some (.bis ⟨2026, 12, 30⟩) ∧
    ergaenzungswahl133 ⟨2026, 1, 1⟩ 8 5 3 6 = some .kann := by
  decide

end AustrianLawLean.NO.Kollegium
