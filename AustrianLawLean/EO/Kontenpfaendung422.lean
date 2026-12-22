import AustrianLawLean.EO.Schutzmassnahmen420
import AustrianLawLean.EO.Pfaendung294
import AustrianLawLean.EO.Vermoegensverzeichnis47

/-!
# Begleitregelungen zur EuKoPfVO (§§ 422, 423 und 424 EO)

Der Europäische Beschluss zur vorläufigen Kontenpfändung: Geltung der Bestimmungen über einstweilige Verfügungen, Pfandrecht mit Zustellung an die Bank, Zuständigkeit, Kontoinformation mit Verfügungsverbot, Vermögensverzeichnis und Ordnungsstrafe. §§ 47 und 48 über die Kontoangabe rechnen die Funktionen von `Vermoegensverzeichnis47`, § 387 Abs 1 über `zustaendig387`, die Sprengel-Regel mit Auffangort Wien über `Schutzmassnahmen420.nachPerson420`, der Zeitvergleich des Pfandrechts stimmt mit `Pfaendung294.stand294` überein.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 422 (`NOR40187937`), § 423 (`NOR40187938`), § 424 (`NOR40187939`).

Zitierte Normen außerhalb der Fassung: EO § 47 (`NOR40233559`, über `aufnahmePflicht47` und `abgegeben47`), § 48 (`NOR40233560`, über `vorfuehrung48`, `haftWegenVerweigerung48`, `haftZurVorfuehrung48`), § 294 (`NOR40233800`, über `stand294` in `pfandrecht422_stand294`), § 387 (`NOR40233907`, über `zustaendig387`); JN (Gesetzesnummer `10001697`) § 66 (`NOR12020845`, über `allgemeineGerichtsstaende`). Die EuKoPfVO ist nicht gelesen.

Zitate:
* **§ 422 EO:**
  * § 422 Abs 1: „Soweit in diesem Abschnitt oder in der Verordnung (EU) Nr. 655/2014 zur Einführung eines Verfahrens für einen Europäischen Beschluss zur vorläufigen Kontenpfändung im Hinblick auf die Erleichterung der grenzüberschreitenden Eintreibung von Forderungen in Zivil- und Handelssachen (Europäische Kontenpfändungsverordnung – EuKoPfVO) keine abweichenden Regelungen vorgesehen sind, sind auf einen Europäischen Beschluss zur vorläufigen Kontenpfändung die Bestimmungen über einstweilige Verfügungen anzuwenden.“
  * § 422 Abs 2 Satz 1: „Hat der Gläubiger bereits eine gerichtliche Entscheidung, einen gerichtlichen Vergleich oder eine öffentliche Urkunde auf Zahlung des Betrages, der mit dem Europäischen Beschluss zur vorläufigen Kontenpfändung vorläufig gepfändet werden soll, erwirkt, so wird mit Zustellung dieses Beschlusses an die Bank als Drittschuldner ein Pfandrecht erworben.“
  * § 422 Abs 2 Satz 2: „Dies ist der Bank und dem Schuldner mitzuteilen.“
  * § 422 Abs 3: „Die Regelungen der EuKoPfVO sind auch dann anzuwenden, wenn sich das vorläufig zu pfändende Bankkonto, das zuständige Gericht und der Wohnsitz des Gläubigers im Inland befinden.“
* **§ 423 EO:**
  * § 423 Abs 1: „Für ein Verfahren zur Erlangung eines Europäischen Beschlusses zur vorläufigen Kontenpfändung, der vor Einleitung eines Rechtsstreites in der Hauptsache oder nach dessen rechtskräftigem Abschluss, jedoch vor Beginn der Exekution, beantragt wird, sowie für dessen Vollstreckung und die Entscheidung über Rechtsbehelfe ist das Bezirksgericht Innere Stadt Wien zuständig; sonst gilt § 387 Abs. 1.“
  * § 423 Abs 2 Satz 1: „Für die Vollstreckung eines nicht im Inland erlassenen Europäischen Beschlusses zur vorläufigen Kontenpfändung ist das Bezirksgericht Innere Stadt Wien zuständig.“
  * § 423 Abs 2 Satz 2: „Das Bezirksgericht Innere Stadt Wien ist auch zuständig, um dem Schuldner, allenfalls unter Beifügung einer gemäß Art. 49 Abs. 1 EuKoPfVO erforderlichen Übersetzung oder Transliteration, die in Art. 28 Abs. 3 EuKoPfVO genannten Schriftstücke zuzustellen.“
  * § 423 Abs 3: „Der Schuldner kann Anträge und Rechtsbehelfe nach der EuKoPfVO beim Bezirksgericht seines Aufenthalts mündlich zu Protokoll erklären; dieses Bezirksgericht hat das Protokoll dem zuständigen Gericht unverzüglich zu übersenden.“
* **§ 424 EO:**
  * § 424 Abs 1 Satz 1: „Zur Einholung einer Kontoinformation in einem nicht im Inland anhängigen Verfahren zur Erlangung eines Europäischen Beschlusses zur vorläufigen Kontenpfändung ist das Bezirksgericht, in dessen Sprengel der Schuldner seinen Wohnsitz oder gewöhnlichen Aufenthalt hat, zuständig.“
  * § 424 Abs 1 Satz 2: „Hat der Schuldner im Inland weder seinen Wohnsitz noch seinen gewöhnlichen Aufenthalt, so ist das Bezirksgericht Innere Stadt Wien zuständig.“
  * § 424 Abs 2 Satz 1: „Das Gericht hat mit Beschluss den Schuldner zur Bekanntgabe seiner im Inland geführten Bankkonten aufzufordern.“
  * § 424 Abs 2 Satz 2: „Der Beschluss hat das Verbot an den Schuldner zu enthalten, über die vom Europäischen Beschluss zur vorläufigen Kontenpfändung betroffenen, im Inland geführten Bankkonten bis zu dem Betrag, der mit dem Beschluss vorläufig gepfändet werden soll, zu verfügen.“
  * § 424 Abs 2 Satz 3: „Mit dem Beschluss ist dem Schuldner auch aufzutragen, sämtliche Einzugsermächtigungen und Daueraufträge, aufgrund derer Geldbeträge von dem vorläufig zu pfändenden Konto abgebucht werden, aufzulösen, soweit sie die Einbringlichkeit des Betrages, der mit dem Europäischen Beschluss zur vorläufigen Kontenpfändung vorläufig gepfändet werden soll, gefährden und nicht aus dem unpfändbaren Freibetrag erfüllt werden können.“
  * § 424 Abs 3 Satz 1: „Hat der Schuldner im Inland seinen Wohnsitz oder seinen gewöhnlichen Aufenthalt, so hat er vor dem Gericht oder dem Vollstreckungsorgan in einem Vermögensverzeichnis seine Bankkonten anzugeben oder anzugeben, dass solche nicht vorhanden sind.“
  * § 424 Abs 3 Satz 2: „Das Vollstreckungsorgan hat den Beschluss nach Abs. 2 dem Schuldner zuzustellen und mit dem Schuldner das Vermögensverzeichnis aufzunehmen.“
  * § 424 Abs 3 Satz 3: „Auf die Kontoangabe sind § 47 Abs. 2 über die Belehrung, die Protokolleinsicht und die Bestätigung durch den Schuldner sowie § 48 anzuwenden.“
  * § 424 Abs 4: „Das Gericht hat über den Schuldner, der gegen den Beschluss nach Abs. 2 verstößt, eine Ordnungsstrafe bis zu 5 000 Euro zu verhängen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 422 (1 Treffer), § 423 (0 Treffer), § 424 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 422 (`anwaltspflicht422`), OGH **RS0131872** (`ECLI:AT:OGH0002:2018:RS0131872`, 3Nc3/18y; 3Ob40/19g; 2019-03-20): »In einem Verfahren auf Erlassung eines Beschlusses auf vorläufige Kontenpfändung nach der EuKoPfVO muss der Antragsteller bei einem Ordinationsantrag vor dem Obersten Gerichtshof nicht anwaltlich vertreten sein.«

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 422 Abs 2 Satz 1 sagt nicht, was für einen erst nach Zustellung erwirkten Titel gilt (`pfandrecht422`: nicht geregelt), und nicht, ob ein am Tag der Zustellung erwirkter Titel ‚bereits‘ erwirkt ist (offen).
* § 423 Abs 1 nennt das Verfahren, dessen Vollstreckung und die Rechtsbehelfe und dann ‚sonst gilt § 387 Abs. 1‘; für den bei anhängigem Prozess im Ausland sagt § 387 Abs 1 nichts (`zustaendig423`: nicht geregelt).
* § 424 Abs 2 Satz 2: ‚bis zu dem Betrag … zu verfügen‘ lässt sich als Sperre eines Guthabenteils lesen (so hier) oder als Verbot jeder Verfügung bis zu diesem Betrag.

## Befunde

* Das Pfandrecht nach § 422 Abs 2 besteht nur an Tagen, an denen die Zustellung nach `stand294` schon bewirkt ist (`pfandrecht422_stand294`).
* Anwaltliche Vertretung beim Ordinationsantrag vor dem OGH: nach dem Wortlaut der §§ 422 bis 424 nicht geregelt, nach der Rechtsprechung nicht nötig (`anwaltspflicht422_sichten`).

**Annahmen:**
* **Übergangsrecht:** Die Gesamtreform 2021 hat diese Bestimmungen im Wortlaut nicht geändert, der Stichtag des § 502 Abs 1 EO (`Uebergang502`) ändert das Ergebnis also nicht. Angenommen ist, dass der das Verfahren einleitende Antrag nach dem 17. Jänner 2017 eingebracht wird (§ 498 Abs 1 EO).
* Gerichte sind durch die Nummer ihres Sprengels bezeichnet; der Sprengel des Bezirksgerichts Innere Stadt Wien ist Eingabe. ‚Wohnsitz oder gewöhnlicher Aufenthalt‘ sind die Sprengel von `allgemeineGerichtsstaende` (§ 66 JN).
* Der ‚Aufenthalt‘ des § 423 Abs 3 ist der gewöhnliche Aufenthalt (`Gerichtsstandslage.aufenthalte`); ob ein bloß vorübergehender genügt, sagt der Text nicht.
* Beim Verfügungsverbot wird ein Konto mit einem Guthaben betrachtet; Beträge in Cent.

## Mutationstest

Lauf am 22. Dezember 2026, nach dem Review (`-j 2`, Verzeichnis `~/scratch/mut/eo/Kontenpfaendung422/`): 70 Mutanten, 54 gültig, 52 getötet, 2 überlebt, 16 ungültig. Beide Überlebenden sind gleichwertig: in `beschlussInhalt424` das vertauschte dreiwertige ‚und‘; in `belehrung424` die andere Wertung an `aufnahmePflicht47`, die Belehrung und Einsicht nicht liest. Ohne gültigen Werkzeug-Mutanten: `evAnwendbar422`, `mitteilung422`, `uebersetzung423`, `organPflicht424`, `haftVorfuehrung424`, `ordnungsstrafe424`; `belehrung424` hatte keinen Killer. Dafür 12 Hand-Mutanten, alle getötet, und nach dem letzten Umbau drei weitere, ebenfalls getötet (`evAnwendbar422` ohne Verneinung, `pfandrecht422` ohne die Schranke für den nicht auf den Betrag lautenden Titel, `beschlussInhalt424` mit Umkehrschluss); unter den ersten zwölf einer, der in `pfandrecht422` die Schranke vor der Zustellung streicht (bricht `pfandrecht422_stand294`). `keineOrte423` ist ein Füllwert, den `zustaendig387` bei anhängigem Verfahren nicht liest (kein Mutant). Nach dem Review ein weiterer Handmutant, getötet: in `zustaendig423` Wien auch für die Vollstreckung eines inländischen Beschlusses bei Prozess im Ausland.

## Nicht modelliert

Alle Stellen der §§ 422 bis 424 sind durch `@key` belegt. Was die EuKoPfVO selbst regelt (Voraussetzungen und Vollstreckung des Beschlusses, Kontoinformation, Rechtsbehelfe, Art. 28 Abs. 3, Art. 49 Abs. 1), ist nicht gelesen und nicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 422–424 EO, OGH RS0131872 | `pfandrecht422_stand294`, `zustaendig423_beispiele`

namespace AustrianLawLean.EO.Kontenpfaendung422

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsstandslage allgemeineGerichtsstaende)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24)
open AustrianLawLean.EO.Schutzmassnahmen420 (nachPerson420)
open AustrianLawLean.EO.Pfaendung294 (stand294)
open AustrianLawLean.EO.Verfuegungsgericht387 (Verfahrensstand387 Orte387 zustaendig387)
open AustrianLawLean.EO.Vermoegensverzeichnis47 (Aufnehmender47 Aufnahmeschritt47 aufnahmePflicht47 abgegeben47
  vorfuehrung48 haftWegenVerweigerung48 haftZurVorfuehrung48)

/-! ## § 422 -/

/-- **§ 422 Abs 1:** Gelten die Bestimmungen über einstweilige Verfügungen für den Europäischen Beschluss? Soweit keine abweichende Regelung vorgesehen ist (Wertung, je Frage); ist eine vorgesehen, sagt der Absatz nichts (‚soweit‘ ohne ‚nur‘).
    * @key 10001700/p422/abs1 -/
def evAnwendbar422 (abweichendeRegelung : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht abweichendeRegelung)

/-- Der Titel, den der Gläubiger erwirkt hat. -/
inductive Titel422 where
  /-- Eine gerichtliche Entscheidung. -/
  | gerichtlicheEntscheidung
  /-- Ein gerichtlicher Vergleich. -/
  | gerichtlicherVergleich
  /-- Eine öffentliche Urkunde. -/
  | oeffentlicheUrkunde
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 422 Abs 2 Satz 1:** Besteht am Tag das Pfandrecht? Mit Zustellung an die Bank, wenn vorher ein Titel der drei Arten auf Zahlung des Betrages erwirkt war (Wertung). Vor der Zustellung, bei anderem oder erst später erwirktem Titel und bei einem, der nicht auf den Betrag lautet, sagt der Satz nichts; ein sonst passender Titel, der erst am Tag der Zustellung erwirkt ist, bleibt offen.
    * @key 10001700/p422/abs2/satz1 -/
def pfandrecht422 (t : Titel422) (titelAufDenBetrag : Wertung) (titelErwirkt zustellungBank tag : KalenderTag) : Ausgang :=
  if t = .andere ∨ titelAufDenBetrag = .nein ∨ tag.val.toTag < zustellungBank.val.toTag ∨ zustellungBank.val.toTag < titelErwirkt.val.toTag then .nichtGeregelt
  else if titelErwirkt.val.toTag = zustellungBank.val.toTag then .offen
  else folgeWenn titelAufDenBetrag

/-- Wem mitgeteilt werden soll. -/
inductive Empfaenger422 where
  /-- Die Bank. -/
  | bank
  /-- Der Schuldner. -/
  | schuldner
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 422 Abs 2 Satz 2:** Ist das Pfandrecht mitzuteilen? Der Bank und dem Schuldner, wenn es erworben wurde; ist offen, ob, so offen.
    * @key 10001700/p422/abs2/satz2 -/
def mitteilung422 (pfandrecht : Ausgang) (e : Empfaenger422) : Ausgang :=
  if e = .andere then .nichtGeregelt
  else match pfandrecht with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 422 Abs 3:** Ordnet der Absatz die Geltung der EuKoPfVO an, obwohl Konto, Gericht und Wohnsitz des Gläubigers im Inland liegen? Nur für diesen reinen Inlandsfall; sonst nicht geregelt.
    * @key 10001700/p422/abs3 -/
def inlandsfall422 (kontoImInland gerichtImInland wohnsitzImInland : Bool) : Ausgang :=
  if kontoImInland && gerichtImInland && wohnsitzImInland then .besteht else .nichtGeregelt

/-- **Anwaltliche Vertretung beim Ordinationsantrag** (OGH RS0131872): Muss der Antragsteller vertreten sein? Die §§ 422 bis 424 sagen nichts; nach der Rechtsprechung nein. Andere Schritte: nicht geregelt. Kein Teil des Gesetzestexts. -/
def anwaltspflicht422 (s : Sicht5b) (ordinationsantragVorOgh : Bool) : Ausgang :=
  if !ordinationsantragVorOgh then .nichtGeregelt
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen

/-! ## § 423 -/

/-- Die Angelegenheit nach § 423 Abs 1 und 2. -/
inductive Angelegenheit423 where
  /-- Erlangung des Beschlusses. -/
  | erlangung
  /-- Vollstreckung des Beschlusses, mit der Angabe, ob er im Inland erlassen ist. -/
  | vollstreckung (imInlandErlassen : Bool)
  /-- Entscheidung über Rechtsbehelfe. -/
  | rechtsbehelf
  deriving DecidableEq, Repr

/-- Die Anknüpfungen ohne Bedeutung für § 387 Abs 1. -/
def keineOrte423 : Orte387 :=
  { gegner := {}, partei := {}, sache := [], drittschuldner := [], vollzug := [], hauptsache := [] }

/-- **§ 423 Abs 1 und Abs 2 Satz 1:** Ist das Bezirksgericht `g` zuständig (`wien`: Innere Stadt Wien)? `stand` ist der Stand der Hauptsache, wenn der Beschluss beantragt wird (‚beantragt wird‘); er gilt auch für Vollstreckung und Rechtsbehelfe. Für die Vollstreckung eines nicht im Inland erlassenen Beschlusses immer Wien. Sonst vor Einleitung oder nach rechtskräftigem Abschluss vor Exekution Wien; bei anhängigem Prozess oder Exekutionsverfahren § 387 Abs 1; Prozess im Ausland: nicht geregelt.
    * @key 10001700/p423/abs1
    * @key 10001700/p423/abs2/satz1 -/
def zustaendig423 (a : Angelegenheit423) (stand : Verfahrensstand387) (wien g : Nat) : Ausgang :=
  if a = .vollstreckung false then (if g = wien then .besteht else .ausgeschlossen)
  else match stand with
    | .vorEinleitung => if g = wien then .besteht else .ausgeschlossen
    | .nachAbschlussVorExekution => if g = wien then .besteht else .ausgeschlossen
    | .prozessAnhaengig _ => zustaendig387 .gleichrangig .wortlaut .geld379 stand keineOrte423 g
    | .exekutionAnhaengig _ => zustaendig387 .gleichrangig .wortlaut .geld379 stand keineOrte423 g
    | .prozessImAusland => .nichtGeregelt

/-- **§ 423 Abs 2 Satz 2:** Darf das Gericht die Schriftstücke nach Art. 28 Abs. 3 zustellen? Wien ‚auch‘; über andere sagt der Satz nichts.
    * @key 10001700/p423/abs2/satz2 -/
def zustellung423 (wien g : Nat) : Ausgang := if g = wien then .besteht else .nichtGeregelt

/-- **§ 423 Abs 2 Satz 2:** Ist eine Übersetzung oder Transliteration beizufügen? Soweit sie nach Art. 49 Abs. 1 erforderlich ist (Wertung).
    * @key 10001700/p423/abs2/satz2 -/
def uebersetzung423 (erforderlich : Wertung) : Ausgang := folgeWenn erforderlich

/-- **§ 423 Abs 3:** Kann der Schuldner bei diesem Bezirksgericht mündlich zu Protokoll erklären? Beim Gericht seines Aufenthalts; sonst nicht geregelt.
    * @key 10001700/p423/abs3 -/
def protokoll423 (schuldner : Gerichtsstandslage) (muendlich : Bool) (g : Nat) : Ausgang :=
  if muendlich && schuldner.aufenthalte.contains g then .besteht else .nichtGeregelt

/-- **§ 423 Abs 3:** Muss dieses Gericht das Protokoll übersenden? Ja, wenn die Erklärung dort zu Protokoll genommen werden kann und ein anderes Gericht (`zust`) zuständig ist.
    * @key 10001700/p423/abs3 -/
def uebersendung423 (schuldner : Gerichtsstandslage) (muendlich : Bool) (g zust : Nat) : Ausgang :=
  if protokoll423 schuldner muendlich g = .besteht ∧ g ≠ zust then .besteht else .nichtGeregelt

/-! ## § 424 -/

/-- **§ 424 Abs 1:** Ist das Bezirksgericht `g` für die Einholung einer Kontoinformation zuständig? Nur bei einem nicht im Inland anhängigen Verfahren: Sprengel von Wohnsitz oder gewöhnlichem Aufenthalt des Schuldners, ohne inländischen Innere Stadt Wien.
    * @key 10001700/p424/abs1/satz1
    * @key 10001700/p424/abs1/satz2 -/
def zustaendig424 (imInlandAnhaengig : Bool) (schuldner : Gerichtsstandslage) (wien g : Nat) : Ausgang :=
  if imInlandAnhaengig then .nichtGeregelt else nachPerson420 schuldner wien g

/-- Ein Inhalt des Beschlusses nach § 424 Abs 2. -/
inductive Inhalt424 where
  /-- Aufforderung zur Bekanntgabe der Konten (Satz 1). -/
  | bekanntgabeAufforderung
  /-- Verfügungsverbot (Satz 2). -/
  | verfuegungsverbot
  /-- Auftrag zur Auflösung einer Einzugsermächtigung oder eines Dauerauftrags (Satz 3). -/
  | aufloesungsauftrag (gefaehrdet ausFreibetragErfuellbar : Wertung)
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 424 Abs 2:** Muss der Beschluss diesen Inhalt haben? Aufforderung und Verbot ja; den Auflösungsauftrag, soweit die Einzugsermächtigung oder der Dauerauftrag die Einbringlichkeit gefährdet und nicht aus dem unpfändbaren Freibetrag erfüllt werden kann. Außerhalb dieses ‚soweit‘ und für andere Inhalte: nicht geregelt.
    * @key 10001700/p424/abs2/satz1
    * @key 10001700/p424/abs2/satz2
    * @key 10001700/p424/abs2/satz3 -/
def beschlussInhalt424 (i : Inhalt424) : Ausgang :=
  match i with
  | .bekanntgabeAufforderung => .besteht
  | .verfuegungsverbot => .besteht
  | .aufloesungsauftrag g f => folgeWenn (Wertung.und g (Wertung.nicht f))
  | .andere => .nichtGeregelt

/-- **§ 424 Abs 2 Satz 2:** Darf der Schuldner über diesen Teil des Guthabens verfügen? Verboten, soweit die Verfügung das Guthaben unter den vorläufig zu pfändenden Betrag bringt; sonst sagt der Satz nichts. Ohne Betrag oder Verfügung: keine Antwort.
    * @key 10001700/p424/abs2/satz2 -/
def verbot424 (guthaben betrag verfuegung : Nat) : Option Ausgang :=
  if betrag = 0 ∨ verfuegung = 0 then none
  else if guthaben - betrag < verfuegung then some .ausgeschlossen else some .nichtGeregelt

/-- **§ 424 Abs 3 Satz 1:** Muss der Schuldner seine Bankkonten angeben? Wenn er im Inland Wohnsitz oder gewöhnlichen Aufenthalt hat.
    * @key 10001700/p424/abs3/satz1 -/
def angabePflicht424 (schuldner : Gerichtsstandslage) : Ausgang :=
  if (allgemeineGerichtsstaende schuldner).isEmpty then .nichtGeregelt else .besteht

/-- Was der Schuldner angibt. -/
inductive Angabe424 where
  /-- Bankkonten, mit ihrer Zahl. -/
  | konten (anzahl : Nat)
  /-- Dass keine vorhanden sind. -/
  | keineVorhanden
  /-- Nichts. -/
  | nichts
  deriving DecidableEq, Repr

/-- **§ 424 Abs 3 Satz 1:** Ist die Angabepflicht erfüllt? Konten angeben oder, dass keine vorhanden sind. ‚Konten‘ mit Zahl null gibt es nicht.
    * @key 10001700/p424/abs3/satz1 -/
def angabeErfuellt424 (a : Angabe424) : Option Wertung :=
  match a with
  | .konten 0 => none
  | .konten _ => some .ja
  | .keineVorhanden => some .ja
  | .nichts => some .nein

/-- Eine Handlung des Vollstreckungsorgans. -/
inductive Handlung424 where
  /-- Den Beschluss zustellen. -/
  | zustellen
  /-- Das Vermögensverzeichnis aufnehmen. -/
  | aufnehmen
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 424 Abs 3 Satz 2:** Trifft den Aufnehmenden diese Pflicht? Zustellen und Aufnehmen obliegen dem Vollstreckungsorgan (`Mitwirkung27a.alsOrgan27a`); über das Gericht sagt der Satz nichts.
    * @key 10001700/p424/abs3/satz2 -/
def organPflicht424 (a : Aufnehmender47) (h : Handlung424) : Ausgang :=
  if h = .andere then .nichtGeregelt
  else match a with
    | .gericht => .nichtGeregelt
    | .organ b f g => AustrianLawLean.EO.Mitwirkung27a.alsOrgan27a b f g .besteht

/-- **§ 424 Abs 3 Satz 3 mit § 47 Abs 2:** Trifft den Aufnehmenden die Belehrung oder die Einsichtgewährung? Verwiesen wird nur auf Belehrung, Einsicht und Bestätigung; Protokoll und Formular nicht.
    * @key 10001700/p424/abs3/satz3 -/
def belehrung424 (a : Aufnehmender47) (s : Aufnahmeschritt47) : Ausgang :=
  match s with
  | .belehrung | .einsicht => aufnahmePflicht47 a .nein s
  | _ => .nichtGeregelt

/-- **§ 424 Abs 3 Satz 3 mit § 47 Abs 2:** Ist die Kontoangabe abgegeben (Bestätigung durch Unterschrift)?
    * @key 10001700/p424/abs3/satz3 -/
def bestaetigt424 (angabenAufgenommen unterschrieben : Bool) : Wertung := abgegeben47 angabenAufgenommen unterschrieben

/-- § 48 gilt für die Kontoangabe nur, wo die Angabepflicht besteht. Ebenso lassen sich die übrigen Funktionen zu § 48 (`weitererVersuch48`, `verhaftung48` und weitere) einsetzen. -/
def nurBeiPflicht424 (schuldner : Gerichtsstandslage) (x : Ausgang) : Ausgang :=
  if angabePflicht424 schuldner = .besteht then x else .nichtGeregelt

/-- **§ 424 Abs 3 Satz 3 mit § 48 Abs 1 Satz 1:** Vorführung bei unentschuldigtem Nichterscheinen.
    * @key 10001700/p424/abs3/satz3 -/
def vorfuehrung424 (schuldner : Gerichtsstandslage) (geladen erschienen : Bool) (entschuldigt : Wertung) : Ausgang :=
  nurBeiPflicht424 schuldner (vorfuehrung48 geladen erschienen entschuldigt)

/-- **§ 424 Abs 3 Satz 3 mit § 48 Abs 2:** Haft bei ungerechtfertigter Verweigerung vor Gericht.
    * @key 10001700/p424/abs3/satz3 -/
def haftVerweigerung424 (schuldner : Gerichtsstandslage) (vorGericht verweigert : Bool) (ungerechtfertigt : Wertung) : Ausgang :=
  nurBeiPflicht424 schuldner (haftWegenVerweigerung48 vorGericht verweigert ungerechtfertigt)

/-- **§ 424 Abs 3 Satz 3 mit § 48 Abs 2 Satz 4:** Haft, um die Vorführung zu ermöglichen.
    * @key 10001700/p424/abs3/satz3 -/
def haftVorfuehrung424 (schuldner : Gerichtsstandslage) (gescheitert erforderlich : Wertung) : Ausgang :=
  nurBeiPflicht424 schuldner (haftZurVorfuehrung48 gescheitert erforderlich)

/-- **§ 424 Abs 4:** Ist eine Ordnungsstrafe zu verhängen? Bei Verstoß des Schuldners gegen den Beschluss (Wertung), Pflicht.
    * @key 10001700/p424/abs4 -/
def ordnungsstrafe424 (verstoss : Wertung) : Ausgang := folgeWenn verstoss

/-- **§ 424 Abs 4:** Ist diese Höhe zulässig? Bis zu 5 000 Euro; null ist keine Strafe.
    * @key 10001700/p424/abs4 -/
def strafHoehe424 (cent : Nat) : Option Ausgang :=
  if cent = 0 then none else if cent ≤ 500000 then some .besteht else some .ausgeschlossen

/-! ## Sätze -/

theorem evAnwendbar422_beispiele :
    evAnwendbar422 .ja = .nichtGeregelt ∧ evAnwendbar422 .nein = .besteht ∧ evAnwendbar422 .offen = .offen := by decide

/-- Titel am 1. Dezember, Zustellung an die Bank am 10. Dezember 2026. -/
theorem pfandrecht422_beispiele :
    pfandrecht422 .gerichtlicheEntscheidung .ja (kt 2026 12 1) (kt 2026 12 10) (kt 2026 12 10) = .besteht ∧
    pfandrecht422 .gerichtlicherVergleich .ja (kt 2026 12 1) (kt 2026 12 10) (kt 2026 12 11) = .besteht ∧
    pfandrecht422 .oeffentlicheUrkunde .offen (kt 2026 12 1) (kt 2026 12 10) (kt 2026 12 10) = .offen ∧
    pfandrecht422 .gerichtlicheEntscheidung .nein (kt 2026 12 1) (kt 2026 12 10) (kt 2026 12 10) = .nichtGeregelt ∧
    pfandrecht422 .gerichtlicheEntscheidung .ja (kt 2026 12 1) (kt 2026 12 10) (kt 2026 12 9) = .nichtGeregelt ∧
    pfandrecht422 .gerichtlicheEntscheidung .ja (kt 2026 12 10) (kt 2026 12 10) (kt 2026 12 10) = .offen ∧
    pfandrecht422 .gerichtlicheEntscheidung .nein (kt 2026 12 10) (kt 2026 12 10) (kt 2026 12 10) = .nichtGeregelt ∧
    pfandrecht422 .gerichtlicheEntscheidung .ja (kt 2026 12 11) (kt 2026 12 10) (kt 2026 12 12) = .nichtGeregelt ∧
    pfandrecht422 .andere .ja (kt 2026 12 1) (kt 2026 12 10) (kt 2026 12 10) = .nichtGeregelt := by decide

/-- Wo das Pfandrecht besteht, ist die Zustellung an diesem Tag schon bewirkt. -/
theorem pfandrecht422_stand294 (t : Titel422) (w : Wertung) (e z tag : KalenderTag)
    (h : pfandrecht422 t w e z tag = .besteht) : stand294 (some z) tag = .ja := by
  unfold pfandrecht422 at h
  split at h
  · exact absurd h (by decide)
  · rename_i hn
    have hz : z.val.toTag ≤ tag.val.toTag := by omega
    simp [stand294, hz, Wertung.ofBool]

theorem mitteilung422_beispiele :
    mitteilung422 .besteht .bank = .besteht ∧ mitteilung422 .besteht .schuldner = .besteht ∧ mitteilung422 .besteht .andere = .nichtGeregelt ∧
    mitteilung422 .offen .bank = .offen ∧ mitteilung422 .nichtGeregelt .schuldner = .nichtGeregelt := by decide

theorem inlandsfall422_beispiele :
    inlandsfall422 true true true = .besteht ∧ inlandsfall422 false true true = .nichtGeregelt ∧
    inlandsfall422 true false true = .nichtGeregelt ∧ inlandsfall422 true true false = .nichtGeregelt := by decide

theorem anwaltspflicht422_sichten :
    anwaltspflicht422 .wortlaut true = .nichtGeregelt ∧ anwaltspflicht422 .rechtsprechung true = .ausgeschlossen ∧
    anwaltspflicht422 .rechtsprechung false = .nichtGeregelt := by decide

theorem zustaendig423_beispiele :
    zustaendig423 .erlangung .vorEinleitung 1 1 = .besteht ∧ zustaendig423 .erlangung .vorEinleitung 1 3 = .ausgeschlossen ∧
    zustaendig423 .rechtsbehelf .nachAbschlussVorExekution 1 1 = .besteht ∧
    zustaendig423 .rechtsbehelf .nachAbschlussVorExekution 1 3 = .ausgeschlossen ∧
    zustaendig423 .erlangung (.prozessAnhaengig 3) 1 3 = .besteht ∧ zustaendig423 .erlangung (.prozessAnhaengig 3) 1 1 = .ausgeschlossen ∧
    zustaendig423 (.vollstreckung true) (.exekutionAnhaengig 4) 1 4 = .besteht ∧
    zustaendig423 (.vollstreckung false) (.exekutionAnhaengig 4) 1 4 = .ausgeschlossen ∧
    zustaendig423 (.vollstreckung false) (.prozessAnhaengig 4) 1 1 = .besteht ∧
    zustaendig423 .erlangung .prozessImAusland 1 1 = .nichtGeregelt ∧
    zustaendig423 .rechtsbehelf .prozessImAusland 1 1 = .nichtGeregelt ∧
    zustaendig423 (.vollstreckung true) .prozessImAusland 1 1 = .nichtGeregelt ∧
    zustaendig423 (.vollstreckung true) .prozessImAusland 1 3 = .nichtGeregelt ∧
    zustaendig423 (.vollstreckung false) .prozessImAusland 1 1 = .besteht ∧
    zustaendig423 (.vollstreckung false) .prozessImAusland 1 3 = .ausgeschlossen := by decide

theorem zustellung423_beispiele :
    zustellung423 1 1 = .besteht ∧ zustellung423 1 3 = .nichtGeregelt ∧ uebersetzung423 .ja = .besteht ∧
    uebersetzung423 .offen = .offen ∧ uebersetzung423 .nein = .nichtGeregelt := by decide

theorem protokoll423_beispiele :
    protokoll423 { aufenthalte := [3] } true 3 = .besteht ∧ protokoll423 { aufenthalte := [3] } false 3 = .nichtGeregelt ∧
    protokoll423 { wohnsitze := [3] } true 3 = .nichtGeregelt ∧
    uebersendung423 { aufenthalte := [3] } true 3 1 = .besteht ∧ uebersendung423 { aufenthalte := [3] } true 3 3 = .nichtGeregelt ∧
    uebersendung423 { aufenthalte := [3] } true 4 1 = .nichtGeregelt := by decide

theorem zustaendig424_beispiele :
    zustaendig424 false { wohnsitze := [3] } 1 3 = .besteht ∧ zustaendig424 false { wohnsitze := [3] } 1 1 = .ausgeschlossen ∧
    zustaendig424 false {} 1 1 = .besteht ∧ zustaendig424 true { wohnsitze := [3] } 1 3 = .nichtGeregelt := by decide

theorem beschlussInhalt424_beispiele :
    beschlussInhalt424 .bekanntgabeAufforderung = .besteht ∧ beschlussInhalt424 .verfuegungsverbot = .besteht ∧
    beschlussInhalt424 (.aufloesungsauftrag .ja .nein) = .besteht ∧ beschlussInhalt424 (.aufloesungsauftrag .ja .ja) = .nichtGeregelt ∧
    beschlussInhalt424 (.aufloesungsauftrag .nein .nein) = .nichtGeregelt ∧
    beschlussInhalt424 (.aufloesungsauftrag .offen .nein) = .offen ∧ beschlussInhalt424 .andere = .nichtGeregelt := by decide

/-- Guthaben 1 000 Cent, zu pfändender Betrag 600. -/
theorem verbot424_beispiele :
    verbot424 1000 600 400 = some .nichtGeregelt ∧ verbot424 1000 600 401 = some .ausgeschlossen ∧
    verbot424 500 600 1 = some .ausgeschlossen ∧ verbot424 1000 0 5 = none ∧ verbot424 1000 600 0 = none := by decide

theorem angabe424_beispiele :
    angabePflicht424 { aufenthalte := [3] } = .besteht ∧ angabePflicht424 {} = .nichtGeregelt ∧
    angabeErfuellt424 (.konten 2) = some .ja ∧ angabeErfuellt424 (.konten 0) = none ∧
    angabeErfuellt424 .keineVorhanden = some .ja ∧ angabeErfuellt424 .nichts = some .nein := by decide

theorem organ424_beispiele :
    organPflicht424 (.organ .gerichtsvollzieher .nein .nein) .zustellen = .besteht ∧
    organPflicht424 (.organ .gerichtsvollzieher .nein .nein) .aufnehmen = .besteht ∧
    organPflicht424 (.organ .gerichtsvollzieher .nein .nein) .andere = .nichtGeregelt ∧
    organPflicht424 .gericht .zustellen = .nichtGeregelt ∧
    belehrung424 .gericht .belehrung = .besteht ∧ belehrung424 .gericht .einsicht = .besteht ∧
    belehrung424 .gericht .protokoll = .nichtGeregelt ∧ belehrung424 .gericht .formular = .nichtGeregelt ∧
    bestaetigt424 true true = .ja ∧ bestaetigt424 true false = .offen ∧ bestaetigt424 false true = .nein := by decide

theorem sanktion424_beispiele :
    vorfuehrung424 { wohnsitze := [3] } true false .nein = .besteht ∧ vorfuehrung424 {} true false .nein = .nichtGeregelt ∧
    haftVerweigerung424 { wohnsitze := [3] } true true .ja = .besteht ∧ haftVerweigerung424 {} true true .ja = .nichtGeregelt ∧
    haftVorfuehrung424 { wohnsitze := [3] } .ja .ja = .besteht ∧ haftVorfuehrung424 {} .ja .ja = .nichtGeregelt := by decide

theorem ordnungsstrafe424_beispiele :
    ordnungsstrafe424 .ja = .besteht ∧ ordnungsstrafe424 .offen = .offen ∧ ordnungsstrafe424 .nein = .nichtGeregelt ∧
    strafHoehe424 500000 = some .besteht ∧ strafHoehe424 500001 = some .ausgeschlossen ∧ strafHoehe424 1 = some .besteht ∧
    strafHoehe424 0 = none := by decide

end AustrianLawLean.EO.Kontenpfaendung422
