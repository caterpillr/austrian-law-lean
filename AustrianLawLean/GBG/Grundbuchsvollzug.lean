import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vollzug und Berichtigung (GBG §§ 102 bis 104)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 102 (`NOR12025617`), § 103 (`NOR12025618`), § 104 (`NOR12025619`).

Zitate:
* **§ 102 GBG:**
  * § 102 Abs 1: „Eine Eintragung in das Grundbuch darf nur auf Grund eines schriftlichen Auftrages des Grundbuchsgerichtes und nicht anders als nach dem Inhalt dieses Auftrages vorgenommen werden.“
  * § 102 Abs 2: „Wenn sich der Vollzug eines Auftrages nach dem Grundbuchsstand als unausführbar herausstellt, kann der erteilte Auftrag nur durch einen neuen Auftrag des Grundbuchsgerichtes berichtigt werden.“
* **§ 103 GBG:**
  * § 103 Abs 1: „Jede Eintragung (§ 8) hat nebst der Bezeichnung ihrer Art die Angabe des Tages, Monates, Jahres und der Einreichungszahl zu enthalten, unter denen das Ansuchen an das Grundbuchsgericht gelangt ist.“
  * § 103 Abs 2: „Sind bei dem Grundbuchsgericht mehrere denselben Grundbuchskörper betreffende Ansuchen gleichzeitig eingelangt, so sind bei jeder Eintragung auf Grund dieser Ansuchen die Einreichungszahlen der gleichzeitig eingelangten Ansuchen mit einem ihre Gleichzeitigkeit ausdrückenden Beisatz anzumerken.“
* **§ 104 GBG:**
  * § 104 Abs 1: „Im Grundbuch darf nichts radiert und das Eingetragene auch nicht in anderer Weise unleserlich gemacht werden.“
  * § 104 Abs 2: „Wird ein Fehler bei der Eintragung begangen und noch während der Eintragung bemerkt, so ist er ohne Einholung eines Auftrages des Grundbuchsgerichtes zu berichtigen.“
  * § 104 Abs 3 Satz 1: „Ein nach vollendeter Eintragung wahrgenommener Fehler kann nur im Auftrag des Grundbuchsgerichtes berichtigt werden; es hat, wenn der Fehler irgendeine Rechtsfolge nach sich ziehen könnte, die Beteiligten zu vernehmen.“
  * § 104 Abs 3 Satz 2: „Die Einleitung des Verfahrens ist auf dem Blatt, wo die fehlerhafte Eintragung vollzogen worden ist, anzumerken.“
  * § 104 Abs 3 Satz 3: „Die Anmerkung hat die Wirkung, daß spätere Eintragungen der Berichtigung des Fehlers nicht entgegenstehen.“
  * § 104 Abs 3 Satz 4: „Sie ist nach Rechtskraft des über den wahrgenommenen Fehler ergangenen Beschlusses von Amts wegen zu löschen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 102 fünf, § 103 vier, § 104 25 (zehn gelesen).

* § 103, OGH **RS0060694** (`ECLI:AT:OGH0002:1992:RS0060694`): Lesart zu `angaben103`: die Art der Eintragung ist nach § 12 Abs 1 GUG nicht anzugeben (§ 103 Abs 1 insoweit derogiert). »Das Gesetz kennt zwar die Unterscheidung der grundbücherlichen Eintragungen unter anderen in Einverleibung, Vormerkungen und Anmerkungen (§ 8 GBG), doch ist gemäß § 12 Abs 1 GUG in Grundbuchseintragungen die Bezeichnung der Eintragung als Einverleibung, Anmerkung oder Ersichtlichmachung nicht anzugeben; insoweit wurde § 103 Abs 1 GBG derogiert.«
* § 103, OGH **RS0109489** (`ECLI:AT:OGH0002:1998:RS0109489`): Zweck des Abs 2: Gleichrangigkeit sichtbar machen. »§ 103 Abs 2 GBG hat den Zweck, auf die Gleichrangigkeit der Eintragungen aufgrund gleichzeitig eingelangter Anträge hinzuweisen, wie sie in § 29 Abs 2 GBG normiert wird, wobei nicht unterschieden wird, ob der oder die Antragsteller der mehreren Gesuche identisch sind oder ob unterschiedliche Antragsteller einen gemeinsamen Vertreter haben. Wurde durch den oder die Einbringer mehrerer gleichzeitig eingelangter Grundbuchsgesuche die beabsichtigte Rangordnung von Pfandrechtseinverleibungen klargestellt, so ist den Parteien die Gleichrangigkeit der Eintragungen nicht aufzuzwingen; ein Gleichzeitigkeitsvermerk gemäß § 103 Abs 2 GBG hat dann zu unterbleiben. Die Bestimmung einer gewünschten Rangordnung muss in den Grundbuchsgesuchen jedoch unzweifelhaft zum Ausdruck kommen, wofür die bloße Nummerierung gleichzeitig eingelangter Gesuche nicht genügt.«
* § 102, OGH **RS0127762** (`ECLI:AT:OGH0002:2012:RS0127762`): Antragsrücknahme nach Vollzug nicht mehr, nur zitiert. »Die sich aus dem Vollzug einer Eintragung, wofür weder die Zustellung des Bewilligungsbeschlusses noch dessen Rechtskraft erforderlich ist, ergebenden Rechtswirkungen stehen der Zulässigkeit der Antragsrücknahme nach dem Vollzug einer bewilligten Einverleibung entgegen. Das ergibt sich auch nach Inkrafttreten des § 11 AußStrG aus § 102 Abs 2 GBG und § 104 Abs 3 GBG, die weiterhin dem Rechtsbestand angehören.«
* § 102, OGH **RS0119987** (`ECLI:AT:OGH0002:2005:RS0119987`): Rückziehung bis zum Vollzug, nur zitiert. »Die Zurückziehung eines Grundbuchsgesuchs ist bis zum Vollzug der bewilligten Eintragung möglich.«
* § 104, OGH **RS0060702** (`ECLI:AT:OGH0002:1962:RS0060702`): Lesart zu `berichtigung104`: nur Abweichung vom Beschluss. »Der Fall einer Berichtigung im Sinne dieser Gesetzesstelle ist nur dann gegeben, wenn die Eintragung mit dem Inhalt des richterlichen Beschlusses nicht übereinstimmt.«
* § 104, OGH **RS0060713** (`ECLI:AT:OGH0002:1992:RS0060713`): Vollzugsfehler ohne Einigung nur ohne Rechtsfolgen. »Die Behebung bloßer Vollzugsfehler ohne Einigung zwischen den Beteiligten ist nur dann möglich, wenn die Eintragung noch keine Rechtsfolgen nach sich gezogen hat.«
* § 104, OGH **RS0059552** (`ECLI:AT:OGH0002:1992:RS0059552`): Rangfehler im Berichtigungsverfahren, nur zitiert. »Die Verletzung des Rangprinzips kann im Rekursverfahren nicht geprüft werden. § 101 Abs 3 GV in Verbindung mit § 450 Abs 5 Geo (seit 01.09.1991 nur mehr die zuletzt genannte Norm) sieht hiefür die Einleitung des Berichtigungsverfahrens nach § 104 Abs 3 GBG unter Beiziehung der Beteiligten vor. Hat die Eintragung Rechtsfolgen nach sich gezogen und kann auch keine Einigung der Beteiligten erzielt werden, bleibt dem Rechtsmittelwerber nur der Rechtsweg.«
* § 104, OGH **RS0110539** (`ECLI:AT:OGH0002:1998:RS0110539`): Wer Beteiligter ist, nur zitiert. »Beteiligter gemäß § 104 Abs 3 Satz 1 GBG ist neben demjenigen, zu dessen Gunsten oder gegen den die Eintragung erfolgte, nur derjenige, der nachträglich auf die Liegenschaft Rechte erworben hat, aber nur dann, wenn er die Berichtigung nicht jedenfalls gegen sich gelten lassen muss.«
* § 104, OGH **RS0004992** (`ECLI:AT:OGH0002:1953:RS0004992`): Rangstreit nur im Prozess, nur zitiert. »Nicht über jeden Berichtigungsantrag nach § 104 GBG ist im Außerstreitverfahren zu entscheiden. Über die Frage des richtigen Ranges eines konkurrierenden Veräußerungs- und Belastungsverbotes und der Ranganmerkung der Veräußerung kann im Falle mangelnder Einigung nur im streitigen Verfahren entschieden werden. Zum Wesen der Berichtigung nach § 104 GBG.«

Nicht übernommen: RS0060647, RS0002519, RS0001316, RS0011387, RS0123184, RS0060708, RS0118866, RS0126487.

**VwGH und VfGH:** abgefragt am 22. Dezember 2026: VwGH 2010/06/0229 (`ECLI:AT:VWGH:2011:2010060229.X03`), 2000/16/0890 (`ECLI:AT:VWGH:2001:2000160890.X01`) und 96/05/0280 (`ECLI:AT:VWGH:1998:1996050280.X02`) zu § 102, zu Vermessung, Gebühr und Baurecht; nicht übernommen.

## Spannungen

### § 103 Abs 1: Art der Eintragung
**Art:** Novelle

§ 103 Abs 1 verlangt die Bezeichnung der Art; § 12 Abs 1 GUG hat das nach RS0060694 für Einverleibung, Anmerkung und Ersichtlichmachung derogiert, nicht für die
Vormerkung. `angaben103` listet die Art nur dort.

## Befunde

* **Kein Radieren (§ 104 Abs 1) ist eine Ordnungsregel ohne Ergebnis.**
* **Nachträgliche Berichtigung nur mit Auftrag (`berichtigung_nur_mit_auftrag`).**
* **Kein Gleichzeitigkeitsvermerk bei klargestellter Rangordnung (`gleichzeitige_beisatz`).**

## Annahmen

* Ob ein Fehler Rechtsfolgen haben könnte, ist eine `Wertung`.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`angaben103`): 8 Mutanten, 8 gültig,
8 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

Das Grundbuchsumstellungsgesetz, die Geschäftsordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102 bis 104 GBG, OGH RS0060694, RS0060713 | `vollzug_nur_nach_auftrag`, `gleichzeitige_beisatz`, `berichtigung_nur_mit_auftrag`

/-! @nicht-modelliert 10001941/p104/abs1: Verbot, im Buch zu radieren; Arbeitsregel ohne Rechtsfolge. -/

namespace AustrianLawLean.GBG.Grundbuchsvollzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 102 Abs 1: Darf eingetragen werden? Nur auf schriftlichen Auftrag des Grundbuchsgerichtes und genau nach dessen Inhalt.
    @key 10001941/p102/abs1 -/
def vollzugZulaessig102 (schriftlicherAuftrag nachDemInhalt : Bool) : Bool := schriftlicherAuftrag && nachDemInhalt

/-- Wie ein unausführbarer Auftrag geändert werden kann. -/
inductive Korrektur102 where
  | neuerAuftrag
  | sonst
  deriving DecidableEq, Repr

/-- § 102 Abs 2: Erweist sich der Vollzug als unausführbar, kann nur ein neuer Auftrag berichtigen.
    @key 10001941/p102/abs2 -/
def korrekturZulaessig102 (unausfuehrbar : Bool) (art : Korrektur102) : Wertung :=
  if unausfuehrbar then .ofBool (art = .neuerAuftrag) else .offen

/-- Art der Eintragung (§ 8). -/
inductive Art103 where
  | einverleibung
  | vormerkung
  | anmerkung
  | ersichtlichmachung
  deriving DecidableEq, Repr

/-- Angaben jeder Eintragung. -/
inductive Eintragungsangabe where
  /-- Bezeichnung der Art (nur bei der Vormerkung). -/
  | art
  | tagDesEinlangens
  | einreichungszahl
  | gleichzeitigkeitsBeisatz (zahlen : List Nat)
  deriving DecidableEq, Repr

/-- § 103 Abs 1 und 2: Die Angaben der Eintragung: Tag, Monat, Jahr und Einreichungszahl, bei der Vormerkung auch die Art (bei Einverleibung, Anmerkung und
    Ersichtlichmachung ist sie nach § 12 Abs 1 GUG nicht anzugeben, RS0060694); bei gleichzeitig eingelangten Gesuchen zum selben Körper auch deren Zahlen mit
    Beisatz, außer die Gesuche stellen die gewünschte Rangordnung klar (RS0109489).
    @key 10001941/p103/abs1
    @key 10001941/p103/abs2 -/
def angaben103 (art : Art103) (gleichzeitigeZahlen : List Nat) (rangordnungKlargestellt : Bool) : List Eintragungsangabe :=
  (if art = .vormerkung then [.art] else []) ++ [.tagDesEinlangens, .einreichungszahl] ++
    (if gleichzeitigeZahlen.isEmpty || rangordnungKlargestellt then [] else [.gleichzeitigkeitsBeisatz gleichzeitigeZahlen])

/-- Weg der Berichtigung. -/
inductive Berichtigung where
  | ohneAuftrag
  | nurMitAuftrag
  | nurMitAuftragUndAnhoerung
  | offen
  deriving DecidableEq, Repr

/-- § 104 Abs 2 und 3 Satz 1: Noch während der Eintragung bemerkt: ohne Auftrag; nach der Eintragung nur im Auftrag, mit Vernehmung der Beteiligten, wenn
    der Fehler irgendeine Rechtsfolge nach sich ziehen könnte.
    @key 10001941/p104/abs2
    @key 10001941/p104/abs3/satz1 -/
def berichtigung104 (waehrendDerEintragungBemerkt : Bool) (rechtsfolgeMoeglich : Wertung) : Berichtigung :=
  if waehrendDerEintragungBemerkt then .ohneAuftrag
  else match rechtsfolgeMoeglich with
    | .ja => .nurMitAuftragUndAnhoerung
    | .nein => .nurMitAuftrag
    | .offen => .offen

/-- § 104 Abs 3 Satz 2 und 3: Die Anmerkung der Einleitung des Berichtigungsverfahrens: spätere Eintragungen stehen der Berichtigung dann nicht entgegen;
    ohne Anmerkung sagt der Satz nichts.
    @key 10001941/p104/abs3/satz2
    @key 10001941/p104/abs3/satz3 -/
def spaetereEintragungHindert104 (einleitungAngemerkt spaeter : Bool) : Wertung := if einleitungAngemerkt && spaeter then .nein else .offen

/-- § 104 Abs 3 Satz 4: Die Anmerkung ist nach Rechtskraft des Beschlusses über den Fehler von Amts wegen zu löschen.
    @key 10001941/p104/abs3/satz4 -/
def anmerkungLoeschen104 (beschlussRechtskraeftig : Bool) : Wertung := if beschlussRechtskraeftig then .ja else .offen

/-- § 102. -/
theorem vollzug_nur_nach_auftrag :
    vollzugZulaessig102 true true = true ∧ vollzugZulaessig102 true false = false ∧ vollzugZulaessig102 false true = false ∧
      korrekturZulaessig102 true .neuerAuftrag = .ja ∧ korrekturZulaessig102 true .sonst = .nein ∧
      korrekturZulaessig102 false .sonst = .offen := by decide

/-- § 103: Art nur bei der Vormerkung; Beisatz bei Gleichzeitigkeit, außer die Rangordnung ist klargestellt. -/
theorem gleichzeitige_beisatz :
    angaben103 .einverleibung [] false = [.tagDesEinlangens, .einreichungszahl] ∧
      angaben103 .vormerkung [] false = [.art, .tagDesEinlangens, .einreichungszahl] ∧
      angaben103 .anmerkung [] false = [.tagDesEinlangens, .einreichungszahl] ∧
      angaben103 .ersichtlichmachung [] false = [.tagDesEinlangens, .einreichungszahl] ∧
      angaben103 .einverleibung [7, 8] false = [.tagDesEinlangens, .einreichungszahl, .gleichzeitigkeitsBeisatz [7, 8]] ∧
      angaben103 .einverleibung [7, 8] true = [.tagDesEinlangens, .einreichungszahl] := by decide

/-- § 104. -/
theorem berichtigung_nur_mit_auftrag :
    berichtigung104 true .ja = .ohneAuftrag ∧ berichtigung104 false .ja = .nurMitAuftragUndAnhoerung ∧ berichtigung104 false .nein = .nurMitAuftrag ∧
      berichtigung104 false .offen = .offen ∧ spaetereEintragungHindert104 true true = .nein ∧ spaetereEintragungHindert104 false true = .offen ∧
      spaetereEintragungHindert104 true false = .offen ∧ anmerkungLoeschen104 true = .ja ∧ anmerkungLoeschen104 false = .offen := by decide

end AustrianLawLean.GBG.Grundbuchsvollzug
