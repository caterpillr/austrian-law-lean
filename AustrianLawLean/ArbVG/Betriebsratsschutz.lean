import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Kündigungs- und Entlassungsschutz der Betriebsratsmitglieder (§§ 120, 121, 122 ArbVG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 120 (`NOR12097095`), § 121 (`NOR12097096`),
§ 122 (`NOR12097097`), § 169 (`NOR12112274`); § 115 Abs 3 (`NOR40123101`) wird nur über § 120 Abs 1 Satz 2 berührt.

Zitate:
* **§ 120 Abs 1 ArbVG:** „Ein Mitglied des Betriebsrates darf bei sonstiger Rechtsunwirksamkeit nur nach vorheriger Zustimmung des Gerichts gekündigt oder
  entlassen werden. Das Gericht hat bei seiner Entscheidung den sich aus § 115 Abs. 3 ergebenden Schutz der Betriebsratsmitglieder wahrzunehmen. In den Fällen
  der §§ 121 Z 3 und 122 Abs. 1 Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5 hat das Gericht die Klage auf Zustimmung zur Kündigung oder Entlassung eines
  Betriebsratsmitgliedes abzuweisen, wenn sie sich auf ein Verhalten des Betriebsratsmitgliedes stützt, das von diesem in Ausübung des Mandates gesetzt wurde
  und unter Abwägung aller Umstände entschuldbar war.“
* **§ 120 Abs 3 ArbVG:** „Der sich aus den §§ 120 bis 122 ergebende Schutz beginnt mit dem Zeitpunkt der Annahme der Wahl durch das Betriebsratsmitglied und endet
  drei Monate nach Erlöschen der Mitgliedschaft zum Betriebsrat, im Falle der dauernden Einstellung des Betriebes mit Ablauf der Tätigkeitsdauer des Betriebsrates.“
* **§ 120 Abs 4 Z 1 ArbVG:** „Die §§ 120 bis 122 gelten sinngemäß für 1. Ersatzmitglieder, die an der Mandatsausübung verhinderte Betriebsratsmitglieder durch
  mindestens zwei Wochen ununterbrochen vertreten haben, bis zum Ablauf von drei Monaten nach Beendigung dieser Tätigkeit, sofern der Betriebsinhaber vom Beginn
  und Ende der Vertretung ohne unnötigen Aufschub in Kenntnis gesetzt wurde; […]“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen
  Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“ (Wortlaut der AVG-Bestimmungen: siehe `AVG.Fristen`.)
* **§ 121 ArbVG:** „Das Gericht darf einer Kündigung unter Bedachtnahme auf die Bestimmungen des § 120 nur zustimmen, wenn 1. der Betriebsinhaber im Falle einer
  dauernden Einstellung oder Einschränkung des Betriebes oder der Stillegung einzelner Betriebsabteilungen den Nachweis erbringt, daß er das betroffene
  Betriebsratsmitglied trotz dessen Verlangens an einem anderen Arbeitsplatz im Betrieb oder in einem anderen Betrieb des Unternehmens ohne erheblichen Schaden nicht
  weiterbeschäftigen kann; 2. das Betriebsratsmitglied unfähig wird, die im Arbeitsvertrag vereinbarte Arbeit zu leisten, sofern in absehbarer Zeit eine
  Wiederherstellung seiner Arbeitsfähigkeit nicht zu erwarten ist und dem Betriebsinhaber die Weiterbeschäftigung oder die Erbringung einer anderen Arbeitsleistung
  durch das Betriebsratsmitglied, zu deren Verrichtung sich dieses bereit erklärt hat, nicht zugemutet werden kann; 3. das Betriebsratsmitglied die ihm auf Grund des
  Arbeitsverhältnisses obliegenden Pflichten beharrlich verletzt und dem Betriebsinhaber die Weiterbeschäftigung aus Gründen der Arbeitsdisziplin nicht zugemutet
  werden kann.“
* **§ 122 Abs 1 bis 3 ArbVG** (gekürzt): „Das Gericht darf unter Bedachtnahme auf die Bestimmungen des § 120 einer Entlassung nur zustimmen, wenn das
  Betriebsratsmitglied 1. absichtlich den Betriebsinhaber über Umstände, die für den Vertragsabschluß oder den Vollzug des in Aussicht genommenen Arbeitsverhältnisses
  wesentlich sind, in Irrtum versetzt hat; 2. sich einer mit Vorsatz begangenen, mit mehr als einjähriger Freiheitsstrafe bedrohten oder einer mit
  Bereicherungsvorsatz begangenen gerichtlich strafbaren Handlung schuldig machte, […]; 3. im Dienste untreu ist oder sich in seiner Tätigkeit ohne Wissen des
  Betriebsinhabers von dritten Personen unberechtigt Vorteile zuwenden läßt; 4. ein Geschäfts- oder Betriebsgeheimnis verrät oder ohne Einwilligung des
  Betriebsinhabers ein der Verwendung im Betrieb abträgliches Nebengeschäft betreibt; 5. sich Tätlichkeiten oder erhebliche Ehrverletzungen gegen den Betriebsinhaber,
  […] zuschulden kommen läßt, sofern durch dieses Verhalten eine sinnvolle Zusammenarbeit zwischen Betriebsratsmitglied und Betriebsinhaber nicht mehr zu erwarten
  ist.“ – „Das Gericht darf der Entlassung nicht zustimmen, wenn nach den besonderen Umständen des Falles dem Betriebsinhaber die Weiterbeschäftigung des
  Betriebsratsmitgliedes zumutbar ist.“ – „In den Fällen des Abs. 1 Z 2 und 5 kann die Entlassung des Betriebsratsmitgliedes gegen nachträgliche Einholung der
  Zustimmung des Gerichts ausgesprochen werden. Weist das Gericht die Klage auf Zustimmung zur Entlassung ab, so ist sie rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): OGH-Rechtssätze zu §§ 120, 121 und 122 ArbVG (Justiz).

* **OGH RS0110651** (ECLI:AT:OGH0002:1998:RS0110651, zuletzt 2009-06-02): »Die in den Z 1 bis 3 des § 121 ArbVG angeführten Gründe … sind taxativ aufgezählt. Das bedeutet,
  daß andere Gründe die Kündigung eines Betriebsratsmitgliedes … nicht rechtfertigen können.« Im Modell: `voraussetzung121` kennt nur Z 1 bis 3.
* **OGH RS0115138** (ECLI:AT:OGH0002:2001:RS0115138, zuletzt 2012-02-27): »Für das Vorliegen einer beharrlichen Pflichtverletzung iSd § 121 Z 3 ArbVG ist grundsätzlich
  eine Abmahnung durch den Arbeitgeber erforderlich«. **RS0029746** (ECLI:AT:OGH0002:1976:RS0029746, zuletzt 2025-01-22): Unter „beharrlich“ sei die Nachhaltigkeit, Unnachgiebigkeit oder Hartnäckigkeit des Willens zu verstehen; die Weigerung müsse „wiederholt“ ereignet haben oder »von derart schwerwiegender Art« sein; nur im ersten Fall
  bedürfe es einer vorangegangenen Ermahnung. Im Modell: Parameter `beharrlich` von `Kuendigung121`.
* **OGH RS0051325** (ECLI:AT:OGH0002:1988:RS0051325, zuletzt 1995-06-28): Die klagende Partei treffe die Behauptungs- und Beweislast »auch für das Vorliegen des
  Tatbestandsmerkmales der Unzumutbarkeit der Weiterbeschäftigung«. **RS0051313** (ECLI:AT:OGH0002:1989:RS0051313): Es genüge nicht, dass durch die Weiterbeschäftigung ein Schaden entsteht; es müsse sich »um einen erheblichen Schaden handeln«. **RS0115390** (ECLI:AT:OGH0002:2001:RS0115390, zuletzt 2009-06-02): Von einer Stilllegung einer Betriebsabteilung oder dauernden Einschränkung könne nur gesprochen werden, wenn die Agenden »in Zukunft zur Gänze in Wegfall kommen«.
* **OGH RS0106955** (ECLI:AT:OGH0002:1997:RS0106955, zuletzt 2021-10-22): Zur Mandatsschutzklausel des § 120 Abs 1: Das Verhalten des Betriebsratsmitglieds werde im Verfahren »einer besonderen Prüfung unterzogen«
  und abgewogen, inwieweit besondere Umstände es als kausal und entschuldbar erscheinen lassen; provozierende Äußerungen des Arbeitgebers könnten das Verhalten entschuldbar machen (der Rechtssatz nennt
  auch § 122 Abs 1 Z 5). **RS0106956** (ECLI:AT:OGH0002:1997:RS0106956, zuletzt 2021-10-22): Konnte das Betriebsratsmitglied der Meinung sein, dass eine befugte Mandatsausübung vorliegt, sei die Klausel »auch dann anzuwenden, wenn objektiv gesehen eine Kompetenzüberschreitung vorliegt«. Im Modell: `mandatsklausel` ist eine Wertung.
* **OGH RS0051465** (ECLI:AT:OGH0002:1987:RS0051465, zuletzt 2013-01-29): »Die Bestimmungen der §§ 120 bis 122 ArbVG sind Spezialnormen, welche den Bestandschutz … abschließend und
  somit unter Ausschluss des allgemeinen Kündigungsschutzes des § 105 ArbVG regeln.« Im Modell: `schutzregime`. **RS0102999** (ECLI:AT:OGH0002:1996:RS0102999, zuletzt 2007-10-22):
  Das Zustimmungsurteil sei nicht gleichbedeutend mit der Lösungserklärung (siehe Nicht modelliert). **RS0051226** (ECLI:AT:OGH0002:1989:RS0051226): Die Zustimmung sei eine
  Rechtsgestaltungsentscheidung.

## Befunde

* **Schutzdauer (`mandatsschutz_grenzen`, `ersatzmitglied_grenzen`):** Der Schutz beginnt mit der Annahme der Wahl und endet drei Monate nach dem Erlöschen der Mitgliedschaft (Klemmregel nach § 32 Abs 2
  AVG: Erlöschen am 31. 3. → Ende am 30. 6.); bei dauernder Einstellung des Betriebes mit Ablauf der Tätigkeitsdauer. Ersatzmitglieder nur nach mindestens zwei Wochen
  ununterbrochener Vertretung und nur bei unverzüglicher Kenntnis des Betriebsinhabers.
* **Zustimmung des Gerichts (`kuendigung_wirkung120_faelle`, `entlassung_wirkung120_faelle`):** Ohne vorherige Zustimmung ist eine Kündigung rechtsunwirksam. Entlassungen kommen bei Z 2 und Z 5 mit nachträglicher Zustimmung
  aus; wird sie abgewiesen, ist die Entlassung rechtsunwirksam.
* **Gründe taxativ (`voraussetzung121_faelle`, `voraussetzung121_ohne_grund`):** Nur Z 1 bis 3; ohne einen erfüllten Grund ist die Voraussetzung nie erfüllt. „Erfüllt“ heißt nur, dass das Gericht
  zustimmen darf, nicht, dass es zustimmt oder die Kündigung zulässig ist.
* **Mandatsschutzklausel (`mandatsklausel_schliesst_aus`):** Ein entschuldbares Verhalten in Ausübung des Mandats schließt Z 3 aus; bei offener Klausel bleibt die Voraussetzung offen.
* **Entlassung (`voraussetzung122_faelle`):** Die Zumutbarkeit der Weiterbeschäftigung (Abs 2) schließt die Zustimmung aus.
* **Regime (`schutzregime_geschuetzt`):** Für geschützte Personen gelten §§ 120 bis 122 statt § 105 (RS0051465).

**Annahmen:** Zeitpunkte sind Kalendertage. Das Fristende „drei Monate nach Erlöschen“ wird nach § 169 ArbVG mit §§ 32, 33 AVG berechnet (Klemmregel; fällt das Ende auf einen freien Tag, am nächsten anderen Tag; der Aufrufer
gibt den `Kalender` an); der Schutz besteht bis einschließlich dieses Tages (Annahme; ob das Ende des Schutzes eine „Frist“ im Sinn des § 169 ist, ist nicht durch gelesene Rechtsprechung belegt). Zwei Wochen Vertretung sind 14 Tage (Annahme). Die Wertungen (Beharrlichkeit, Unzumutbarkeit, Erheblichkeit des Schadens, Entschuldbarkeit)
stehen als `Wertung` ohne Voreinstellung; `offen` bleibt `offen`.

## Nicht modelliert

* Verfahren, Partei und Frist der Klage (§ 120 Abs 2), Interessenabwägung des Gerichts, Beweislast (RS0051325), Lösungserklärung nach dem
  Zustimmungsurteil (RS0102999), Folgen einer Zustimmung ohne spätere Lösung, Verhältnis zu den Kündigungsfristen und -terminen.
* Schutz bei Wahl und Geschäftsweiterführung (§ 120 Abs 4 Z 2 und 3) und das Beschränkungsverbot (§ 115 Abs 3) stehen in
  `ArbVG.Betriebsratsmandat115`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120, 121, 122, 169 ArbVG | `mandatsschutz_grenzen`, `ersatzmitglied_grenzen`, `voraussetzung121_faelle`, `mandatsklausel_schliesst_aus`, `voraussetzung122_faelle`

namespace AustrianLawLean.ArbVG.Betriebsratsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Mandat eines Betriebsratsmitglieds. -/
structure BrMandat where
  /-- Tag der Annahme der Wahl (§ 120 Abs 3). -/
  annahmeDerWahl : Datum
  /-- Tag des Erlöschens der Mitgliedschaft; `none`, solange sie besteht. -/
  erloschenAm : Option Datum
  /-- Der Betrieb wurde dauernd eingestellt. -/
  betriebDauerndEingestellt : Bool
  /-- Ablauf der Tätigkeitsdauer des Betriebsrats (maßgeblich bei dauernder Einstellung des Betriebes). -/
  ablaufTaetigkeitsdauer : Datum

/-- Ende des Schutzes. -/
inductive BrSchutzende where
  /-- Die Mitgliedschaft besteht; der Schutz dauert an. -/
  | laufend
  /-- Der Schutz endet mit Ablauf dieses Tages. -/
  | bis (tag : Datum)
  /-- Kein Schutz. -/
  | keinSchutz
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Ende des Schutzes eines Betriebsratsmitglieds (§ 120 Abs 3 ArbVG):** drei Monate nach dem Erlöschen der Mitgliedschaft, bei dauernder Einstellung des Betriebes mit Ablauf der Tätigkeitsdauer.
@key p120/abs3 -/
def brMandatsschutz (k : AVG.Fristen.Kalender) (m : BrMandat) : BrSchutzende :=
  match m.erloschenAm with
  | none => .laufend
  | some e => .bis (if m.betriebDauerndEingestellt then m.ablaufTaetigkeitsdauer else Datum.ofTag (AVG.Fristen.fristEndeMonate k e 3))

/-- Besteht der Schutz am Tag `tag`? Ab der Annahme der Wahl bis zum Ende.
@key p120/abs3 -/
def brSchutzAm (k : AVG.Fristen.Kalender) (m : BrMandat) (tag : Datum) : Bool :=
  m.annahmeDerWahl.le tag &&
    match brMandatsschutz k m with
    | .laufend => true
    | .bis e => tag.le e
    | _ => false

/-- **Ende des Schutzes eines Ersatzmitglieds (§ 120 Abs 4 Z 1 ArbVG):** mindestens zwei Wochen (14 Tage) ununterbrochen vertreten; drei Monate nach Beendigung der Vertretung, wenn der Betriebsinhaber
ohne unnötigen Aufschub von Beginn und Ende in Kenntnis gesetzt wurde (Wertung). `keinSchutz` heißt nur: kein Schutz nach Z 1; andere Schutzgründe (etwa Z 2 und 3 oder ein nachgerücktes Ersatzmitglied, das
Mitglied geworden ist, dann nach Abs 1 und 3) sind nicht erfasst.
@key p120/abs4/z1 -/
def ersatzmitgliedSchutzende (k : AVG.Fristen.Kalender) (vertretungsTage : Nat) (endeDerVertretung : Datum) (betriebsinhaberInformiert : Wertung) : BrSchutzende :=
  if vertretungsTage < 14 then .keinSchutz
  else match betriebsinhaberInformiert with
    | ja => .bis (Datum.ofTag (AVG.Fristen.fristEndeMonate k endeDerVertretung 3))
    | nein => .keinSchutz
    | offen => .offen

/-- Welches Regime gilt? -/
inductive Schutzregime where
  /-- Besonderer Schutz der §§ 120 bis 122 (schließt § 105 aus, RS0051465). -/
  | paragraph120bis122
  /-- Allgemeiner Schutz der §§ 105 bis 107. -/
  | paragraph105bis107
  deriving DecidableEq, Repr

/-- **Regime (RS0051465):** Wer geschützt ist, unterliegt §§ 120 bis 122 statt § 105. -/
def schutzregime (geschuetzt : Bool) : Schutzregime := if geschuetzt then .paragraph120bis122 else .paragraph105bis107

/-- Stand der gerichtlichen Zustimmung. -/
inductive Zustimmung120 where
  /-- Das Gericht hat vor der Kündigung oder Entlassung zugestimmt. -/
  | vorher
  /-- Die Entlassung wurde ausgesprochen und das Gericht hat nachträglich zugestimmt (§ 122 Abs 3). -/
  | nachtraeglichErteilt
  /-- Das Gericht hat die nachträgliche Zustimmung abgewiesen. -/
  | nachtraeglichAbgewiesen
  /-- Keine Zustimmung. -/
  | keine
  deriving DecidableEq, Repr

/-- Wirkung der Kündigung oder Entlassung nach § 120. -/
inductive Wirkung120 where
  /-- Nicht wegen § 120 rechtsunwirksam (andere Gründe bleiben offen). -/
  | nichtWegenSchutzUnwirksam
  /-- Bei sonstiger Rechtsunwirksamkeit: rechtsunwirksam. -/
  | rechtsunwirksam
  deriving DecidableEq, Repr

/-- Entlassungsgrund (Kurzform der Z 1 bis 5 des § 122 Abs 1) für die nachträgliche Zustimmung. -/
inductive BrEntlassungsgrund where
  | irrtum
  | straftat
  | untreueOderVorteile
  | geheimnisverratOderNebengeschaeft
  | taetlichkeitOderEhrverletzung
  deriving DecidableEq, Repr

/-- Ist eine nachträgliche Zustimmung möglich? Nur bei Z 2 und Z 5 (§ 122 Abs 3). -/
def nachtraeglichMoeglich : BrEntlassungsgrund → Bool
  | .straftat => true
  | .taetlichkeitOderEhrverletzung => true
  | _ => false

/-- **Wirkung einer Kündigung (§ 120 Abs 1):** Ein geschütztes Mitglied darf nur nach vorheriger Zustimmung des Gerichts gekündigt werden, sonst rechtsunwirksam.
@key p120/abs1/satz1
@nicht-modelliert p120/abs1/satz2: Auftrag an das Gericht, den Schutz des § 115 Abs 3 wahrzunehmen, ohne eigenes Tatbestandsmerkmal; die Klausel des Satzes 3 ist in `voraussetzung121` und `voraussetzung122` gerechnet. -/
def kuendigungWirkung120 (geschuetzt : Bool) (z : Zustimmung120) : Wirkung120 :=
  if !geschuetzt || z == .vorher then .nichtWegenSchutzUnwirksam else .rechtsunwirksam

/-- **Wirkung einer Entlassung (§ 120 Abs 1, § 122 Abs 3):** vorherige Zustimmung genügt; nachträgliche nur bei Z 2 und Z 5 und nur, wenn erteilt.
@key p120/abs1/satz1
@key p122/abs3/satz1
@key p122/abs3/satz2 -/
def entlassungWirkung120 (geschuetzt : Bool) (grund : BrEntlassungsgrund) (z : Zustimmung120) : Wirkung120 :=
  if !geschuetzt || z == .vorher || (z == .nachtraeglichErteilt && nachtraeglichMoeglich grund) then .nichtWegenSchutzUnwirksam else .rechtsunwirksam

/-- Voraussetzung für die gerichtliche Zustimmung. -/
inductive GerichtsVoraussetzung where
  /-- Ein Grund ist erfüllt: das Gericht darf zustimmen (das heißt nicht, dass es zustimmt). -/
  | erfuellt
  /-- Kein Grund ist erfüllt: das Gericht darf nicht zustimmen. -/
  | nichtErfuellt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus einer Wertung die Voraussetzung. -/
def voraussetzungAus : Wertung → GerichtsVoraussetzung
  | ja => .erfuellt
  | nein => .nichtErfuellt
  | offen => .offen

/-- Sachverhalt einer Kündigung nach § 121 (Wertungen ohne Voreinstellung). -/
structure Kuendigung121 where
  /-- Z 1: dauernde Einstellung oder Einschränkung des Betriebes oder Stilllegung einer Abteilung (RS0115390: Agenden fallen zur Gänze weg). -/
  einstellungOderEinschraenkung : Wertung
  /-- Z 1: Der Betriebsinhaber weist nach, dass er das Mitglied trotz Verlangens ohne erheblichen Schaden nicht anderswo weiterbeschäftigen kann (RS0051313). -/
  nachweisKeineWeiterbeschaeftigung : Wertung
  /-- Z 2: Das Mitglied ist unfähig geworden, die vereinbarte Arbeit zu leisten. -/
  arbeitsunfaehig : Wertung
  /-- Z 2: Eine Wiederherstellung der Arbeitsfähigkeit ist in absehbarer Zeit zu erwarten. -/
  wiederherstellungAbsehbar : Wertung
  /-- Z 2: Dem Betriebsinhaber ist die Weiterbeschäftigung oder eine andere Arbeitsleistung zumutbar. -/
  weiterbeschaeftigungZumutbarKrank : Wertung
  /-- Z 3: beharrliche Pflichtverletzung (RS0115138, RS0029746). -/
  beharrlich : Wertung
  /-- Z 3: Dem Betriebsinhaber ist die Weiterbeschäftigung aus Gründen der Arbeitsdisziplin nicht zumutbar (Beweislast beim Betriebsinhaber, RS0051325). -/
  unzumutbarDisziplin : Wertung
  /-- Mandatsschutzklausel (§ 120 Abs 1 Satz 3): in Ausübung des Mandats gesetzt und entschuldbar (RS0106956). -/
  mandatsklausel : Wertung

/-- **Voraussetzung der gerichtlichen Zustimmung zur Kündigung (§ 121 ArbVG, taxativ nach RS0110651):** Z 1, Z 2 oder Z 3; Z 3 nicht bei der Mandatsschutzklausel.
@key p120/abs1/satz3
@key p121/t1/satz1
@key p121/z1
@key p121/z2
@key p121/z3 -/
def voraussetzung121 (k : Kuendigung121) : GerichtsVoraussetzung :=
  voraussetzungAus
    (oder (und k.einstellungOderEinschraenkung k.nachweisKeineWeiterbeschaeftigung)
      (oder (und k.arbeitsunfaehig (und (nicht k.wiederherstellungAbsehbar) (nicht k.weiterbeschaeftigungZumutbarKrank)))
        (und k.beharrlich (und k.unzumutbarDisziplin (nicht k.mandatsklausel)))))

/-- Sachverhalt einer Entlassung nach § 122 (Wertungen ohne Voreinstellung). -/
structure Entlassung122 where
  irrtum : Wertung
  straftat : Wertung
  untreue : Wertung
  vorteile : Wertung
  geheimnisverrat : Wertung
  nebengeschaeft : Wertung
  /-- Z 5: Tätlichkeit oder erhebliche Ehrverletzung, sodass eine sinnvolle Zusammenarbeit nicht mehr zu erwarten ist. -/
  taetlichkeit : Wertung
  /-- Mandatsschutzklausel (§ 120 Abs 1 Satz 3), anwendbar bei Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5. -/
  mandatsklausel : Wertung
  /-- Abs 2: Die Weiterbeschäftigung ist dem Betriebsinhaber zumutbar. -/
  weiterbeschaeftigungZumutbar : Wertung

/-- **Voraussetzung der gerichtlichen Zustimmung zur Entlassung (§ 122 Abs 1 und 2 ArbVG):** ein Grund der Z 1 bis 5 (mit Mandatsschutzklausel bei Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5), und die
Weiterbeschäftigung ist nicht zumutbar (Abs 2).
@key p122/abs1/satz1
@key p122/abs1/z1
@key p122/abs1/z2
@key p122/abs1/z3
@key p122/abs1/z4
@key p122/abs1/z5
@key p122/abs2 -/
def voraussetzung122 (e : Entlassung122) : GerichtsVoraussetzung :=
  voraussetzungAus
    (und
      (oder e.irrtum (oder e.straftat (oder (und e.untreue (nicht e.mandatsklausel)) (oder e.vorteile
        (oder (und e.geheimnisverrat (nicht e.mandatsklausel)) (oder e.nebengeschaeft (und e.taetlichkeit (nicht e.mandatsklausel))))))))
      (nicht e.weiterbeschaeftigungZumutbar))

/-- Beispiel: Betriebsratsmitglied seit 10. 1. 2026, Mitgliedschaft erloschen am 31. 3. 2027. -/
def beispielMandat : BrMandat :=
  { annahmeDerWahl := ⟨2026, 1, 10⟩, erloschenAm := some ⟨2027, 3, 31⟩, betriebDauerndEingestellt := false, ablaufTaetigkeitsdauer := ⟨2031, 1, 9⟩ }

/-- **Satz (Schutzdauer, Grenzen beidseitig, § 120 Abs 3):** Annahme am 10. 1. 2026: am 9. 1. kein Schutz, am 10. 1. Schutz; Erlöschen am 31. 3. 2027: Ende am 30. 6. 2027 (Klemmregel), am 1. 7. kein Schutz mehr;
besteht die Mitgliedschaft noch, laufender Schutz; bei dauernder Einstellung Ende mit Ablauf der Tätigkeitsdauer. -/
theorem mandatsschutz_grenzen :
    brMandatsschutz kalender2026 beispielMandat = .bis ⟨2027, 6, 30⟩ ∧
    brSchutzAm kalender2026 beispielMandat ⟨2026, 1, 9⟩ = false ∧ brSchutzAm kalender2026 beispielMandat ⟨2026, 1, 10⟩ = true ∧
    brSchutzAm kalender2026 beispielMandat ⟨2027, 6, 30⟩ = true ∧ brSchutzAm kalender2026 beispielMandat ⟨2027, 7, 1⟩ = false ∧
    brMandatsschutz kalender2026 { beispielMandat with erloschenAm := none } = .laufend ∧
    brMandatsschutz kalender2026 { beispielMandat with betriebDauerndEingestellt := true } = .bis ⟨2031, 1, 9⟩ := by
  decide +kernel

/-- **Satz (Ersatzmitglied, Grenzen beidseitig, § 120 Abs 4 Z 1):** 13 Tage Vertretung: kein Schutz; 14 Tage: Schutz bis drei Monate nach dem Ende (Ende 31. 12. 2026: bis 31. 3. 2027); Betriebsinhaber nicht informiert: kein
Schutz; offen: offen. -/
theorem ersatzmitglied_grenzen :
    ersatzmitgliedSchutzende kalender2026 13 ⟨2026, 12, 31⟩ ja = .keinSchutz ∧ ersatzmitgliedSchutzende kalender2026 14 ⟨2026, 12, 31⟩ ja = .bis ⟨2027, 3, 31⟩ ∧
    ersatzmitgliedSchutzende kalender2026 14 ⟨2026, 12, 31⟩ nein = .keinSchutz ∧ ersatzmitgliedSchutzende kalender2026 14 ⟨2026, 12, 31⟩ offen = .offen := by
  decide +kernel

/-- **Ausgewiesen (Definition, kein Befund):** **Satz (Regime, RS0051465):** Geschützte unterliegen §§ 120 bis 122, andere §§ 105 bis 107; die Aussage steckt in `schutzregime`. -/
theorem schutzregime_geschuetzt :
    schutzregime true = .paragraph120bis122 ∧ schutzregime false = .paragraph105bis107 := by
  decide

/-- **Satz (Kündigung, § 120 Abs 1):** Geschütztes Mitglied: nur mit vorheriger Zustimmung wirksam; nachträgliche Zustimmung, Abweisung oder keine Zustimmung: rechtsunwirksam; ohne Schutz kein Mangel nach § 120. -/
theorem kuendigung_wirkung120_faelle :
    kuendigungWirkung120 true .vorher = .nichtWegenSchutzUnwirksam ∧ kuendigungWirkung120 true .nachtraeglichErteilt = .rechtsunwirksam ∧
    kuendigungWirkung120 true .nachtraeglichAbgewiesen = .rechtsunwirksam ∧ kuendigungWirkung120 true .keine = .rechtsunwirksam ∧
    kuendigungWirkung120 false .keine = .nichtWegenSchutzUnwirksam := by
  decide

/-- **Satz (Entlassung, § 120 Abs 1 und § 122 Abs 3):** Vorher zugestimmt: kein Mangel. Nachträglich erteilt: nur bei Straftat (Z 2) und Tätlichkeit (Z 5); bei Irrtum, Untreue, Geheimnisverrat rechtsunwirksam. Abgewiesen
oder keine Zustimmung: rechtsunwirksam. -/
theorem entlassung_wirkung120_faelle :
    entlassungWirkung120 true .irrtum .vorher = .nichtWegenSchutzUnwirksam ∧
    entlassungWirkung120 true .straftat .nachtraeglichErteilt = .nichtWegenSchutzUnwirksam ∧
    entlassungWirkung120 true .taetlichkeitOderEhrverletzung .nachtraeglichErteilt = .nichtWegenSchutzUnwirksam ∧
    entlassungWirkung120 true .irrtum .nachtraeglichErteilt = .rechtsunwirksam ∧
    entlassungWirkung120 true .untreueOderVorteile .nachtraeglichErteilt = .rechtsunwirksam ∧
    entlassungWirkung120 true .straftat .nachtraeglichAbgewiesen = .rechtsunwirksam ∧
    entlassungWirkung120 true .straftat .keine = .rechtsunwirksam ∧ entlassungWirkung120 false .straftat .keine = .nichtWegenSchutzUnwirksam := by
  decide

/-- Kündigung ohne jeden Grund (Beispiel: kein Grund erfüllt; bei Z 2 sind Wiederherstellung absehbar und Weiterbeschäftigung zumutbar). -/
def ohneGrund : Kuendigung121 :=
  { einstellungOderEinschraenkung := nein, nachweisKeineWeiterbeschaeftigung := nein, arbeitsunfaehig := nein, wiederherstellungAbsehbar := ja,
    weiterbeschaeftigungZumutbarKrank := ja, beharrlich := nein, unzumutbarDisziplin := nein, mandatsklausel := nein }

/-- **Satz (Gründe taxativ, § 121, RS0110651):** Ohne einen erfüllten Grund ist die Voraussetzung nicht erfüllt. Z 1 mit Nachweis, Z 2 mit Unfähigkeit ohne Aussicht auf Wiederherstellung und ohne zumutbare Weiterbeschäftigung, Z 3
mit beharrlicher Verletzung und Unzumutbarkeit sind je für sich erfüllt; fehlt bei Z 1 der Nachweis oder bei Z 3 die Unzumutbarkeit, nicht. -/
theorem voraussetzung121_faelle :
    voraussetzung121 ohneGrund = .nichtErfuellt ∧
    voraussetzung121 { ohneGrund with einstellungOderEinschraenkung := ja, nachweisKeineWeiterbeschaeftigung := ja } = .erfuellt ∧
    voraussetzung121 { ohneGrund with einstellungOderEinschraenkung := ja } = .nichtErfuellt ∧
    voraussetzung121 { ohneGrund with arbeitsunfaehig := ja } = .nichtErfuellt ∧
    voraussetzung121 { ohneGrund with beharrlich := ja, unzumutbarDisziplin := ja } = .erfuellt ∧
    voraussetzung121 { ohneGrund with beharrlich := ja } = .nichtErfuellt ∧
    voraussetzung121 { ohneGrund with beharrlich := ja, unzumutbarDisziplin := offen } = .offen := by
  decide

/-- **Satz (Z 2, Unzumutbarkeit):** Ist das Mitglied arbeitsunfähig, ist eine Wiederherstellung nicht zu erwarten und ist die Weiterbeschäftigung nicht zumutbar, ist Z 2 erfüllt; bei zumutbarer Weiterbeschäftigung nicht. -/
theorem voraussetzung121_krankheit :
    voraussetzung121 { ohneGrund with arbeitsunfaehig := ja, wiederherstellungAbsehbar := nein, weiterbeschaeftigungZumutbarKrank := nein } = .erfuellt ∧
    voraussetzung121 { ohneGrund with arbeitsunfaehig := ja, wiederherstellungAbsehbar := nein, weiterbeschaeftigungZumutbarKrank := ja } = .nichtErfuellt := by
  decide

/-- **Satz (Mandatsschutzklausel, § 120 Abs 1 Satz 3):** Beharrliche Pflichtverletzung in Ausübung des Mandats und entschuldbar: Z 3 ausgeschlossen; offene Klausel: offen. -/
theorem mandatsklausel_schliesst_aus :
    voraussetzung121 { ohneGrund with beharrlich := ja, unzumutbarDisziplin := ja, mandatsklausel := ja } = .nichtErfuellt ∧
    voraussetzung121 { ohneGrund with beharrlich := ja, unzumutbarDisziplin := ja, mandatsklausel := offen } = .offen := by
  decide

/-- **Satz (offen ist nicht „erfüllt“):** Ist bei Z 1 der Nachweis offen und sonst kein Grund gegeben, ist das Ergebnis `offen`, nicht `erfuellt`. -/
theorem voraussetzung121_offen_nie_erfuellt :
    voraussetzung121 { ohneGrund with einstellungOderEinschraenkung := ja, nachweisKeineWeiterbeschaeftigung := offen } = .offen := by
  decide

/-- Entlassung ohne jeden Grund, Weiterbeschäftigung unzumutbar (Beispiel). -/
def ohneEntlassungsgrund : Entlassung122 :=
  { irrtum := nein, straftat := nein, untreue := nein, vorteile := nein, geheimnisverrat := nein, nebengeschaeft := nein, taetlichkeit := nein,
    mandatsklausel := nein, weiterbeschaeftigungZumutbar := nein }

/-- **Satz (Entlassung, § 122 Abs 1 und 2):** Ohne Grund nicht erfüllt; Straftat bei unzumutbarer Weiterbeschäftigung erfüllt, bei zumutbarer nicht (Abs 2); Tätlichkeit in Ausübung des Mandats und entschuldbar: ausgeschlossen;
Vorteile (Z 3 zweiter Satzteil) von der Klausel nicht erfasst. -/
theorem voraussetzung122_faelle :
    voraussetzung122 ohneEntlassungsgrund = .nichtErfuellt ∧
    voraussetzung122 { ohneEntlassungsgrund with straftat := ja } = .erfuellt ∧
    voraussetzung122 { ohneEntlassungsgrund with straftat := ja, weiterbeschaeftigungZumutbar := ja } = .nichtErfuellt ∧
    voraussetzung122 { ohneEntlassungsgrund with taetlichkeit := ja, mandatsklausel := ja } = .nichtErfuellt ∧
    voraussetzung122 { ohneEntlassungsgrund with vorteile := ja, mandatsklausel := ja } = .erfuellt ∧
    voraussetzung122 { ohneEntlassungsgrund with straftat := ja, weiterbeschaeftigungZumutbar := offen } = .offen := by
  decide

end AustrianLawLean.ArbVG.Betriebsratsschutz
