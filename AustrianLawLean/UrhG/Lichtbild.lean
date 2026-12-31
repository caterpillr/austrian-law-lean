import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.BildUndKunst
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Lichtbilder und Laufbilder: Begriff, Herstellerrecht, Bezeichnung, bestellte Bildnisse (§§ 73, 74, 75 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 73 (`NOR12038419`), § 74 (`NOR40241416`),
§ 75 (`NOR40108952`).

Ergänzend gelesen: § 116 Abs 13 und Abs 17.

* **Lichtbild (§ 73):** Jedes Foto, auch vom Mobiltelefon; Videoaufnahmen folgen denselben Regeln.
* **Hersteller (§ 74):** Wer aufnimmt, bei gewerbsmäßigen Bildern der Unternehmensinhaber; fünfzig Jahre (die Frist rechnet `UrhG.Schutzdauer`).
* **Bezeichnung:** Ein bezeichnetes Bild wird auf Kopien zur Verbreitung mit dem Hinweis versehen.
* **Bestelltes Porträt (§ 75):** Besteller und Abgebildeter dürfen einzelne Abzüge machen, mit Foto-Verfahren nur, wenn es anders nicht geht.

* **Geltung:** Heutige Fassung; § 74 Abs 1 (Ausnahme für Reproduktionen gemeinfreier Kunstwerke) gilt für am 1. Jänner 2022 noch geschützte oder später aufgenommene Bilder
  (§ 116 Abs 13 und 17); Tage davor sind `offen`, soweit es auf diese Ausnahme ankommt.

Zitate:
* **§ 73 Abs 1 UrhG:** „Lichtbilder im Sinne dieses Gesetzes sind durch ein photographisches Verfahren hergestellte Abbildungen. Als photographisches Verfahren ist auch
  ein der Photographie ähnliches Verfahren anzusehen.“
* **§ 74 Abs 1 UrhG:** „Wer ein Lichtbild aufnimmt (Hersteller), hat mit den vom Gesetz bestimmten Beschränkungen das ausschließliche Recht, das Lichtbild zu
  vervielfältigen, zu verbreiten, durch optische Einrichtungen öffentlich vorzuführen, durch Rundfunk zu senden und der Öffentlichkeit zur Verfügung zu stellen, es sei
  denn, das Lichtbild gibt ein Werk der bildenden Künste wieder, für das die Schutzfrist abgelaufen ist. Bei gewerbsmäßig hergestellten Lichtbildern gilt der Inhaber
  des Unternehmens als Hersteller.“
* **§ 74 Abs 3 UrhG:** „Hat der Hersteller ein Lichtbild mit seinem Namen (Decknamen, Firma) bezeichnet, so sind auch die von anderen hergestellten, zur Verbreitung
  bestimmten Vervielfältigungsstücke mit einem entsprechenden Hinweis auf den Hersteller zu versehen. Gibt ein derart bezeichnetes Vervielfältigungsstück das Lichtbild
  mit wesentlichen Änderungen wieder, so ist die Herstellerbezeichnung mit einem entsprechenden Zusatz zu versehen.“
* **§ 75 Abs 1 UrhG:** „Von einem auf Bestellung aufgenommenen Lichtbildnis einer Person dürfen, wenn nichts anderes vereinbart ist, der Besteller und seine Erben sowie
  der Abgebildete und nach seinem Tode die mit ihm in gerader Linie Verwandten und sein überlebender Ehegatte oder Lebensgefährte einzelne Vervielfältigungsstücke
  herstellen oder durch einen anderen, auch gegen Entgelt, herstellen lassen, in einem photographischen Verfahren aber nur dann, wenn sie sich in einem solchen Verfahren
  hergestellte Vervielfältigungsstücke von dem Berechtigten überhaupt nicht oder nur mit unverhältnismäßig großen Schwierigkeiten beschaffen können.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §73"` (12), `§74` (54), `§75` (3) bei der Justiz, `§74` beim VwGH (6, Vergnügungs- und Umsatzsteuer, nichts zu den Rechten). Nur als Rechtssatz:
* **RS0134766:** »Auch mit Hilfe einer Digitalkamera oder eines Mobiltelefons festgehaltene Abbildungen können Lichtbildschutz genießen.«
* **RS0134767:** »Der Leistungsschutz erfordert nicht, dass in der Aufnahme eines Lichtbildes eine eigentümliche Gestaltung liegt. Auch eine rein technische Leistung des
  Lichtbildherstellers genießt Schutz nach § 74 UrhG. Auch das Abfotografieren einer Postkarte (Reproduktionsfoto) kann schutzwürdig sein.«
* **RS0119011:** »Urheberrechtsschutz für Lichtbildwerke und Leistungsschutz nach §§ 73 ff UrhG schließen einander nicht aus, so dass Lichtbildwerken parallel zum
  urheberrechtlichen Schutz auch der Leistungsschutz offen steht.«
* **RS0077143:** »Der gesetzliche Anspruch des Lichtbildherstellers nach § 74 Abs 1 Satz 1 UrhG setzt voraus, dass der Wunsch des Herstellers, auf allen Ausfertigungen
  seine Bezeichnung anzubringen, auf objektive Weise in enger Verbindung mit dem Lichtbild zum Ausdruck gebracht wird.« Im Modell: Eingabe `bezeichnetAmBild`.
* **RS0077147:** »§ 74 Abs 3 UrhG ist allerdings insofern nicht zwingend, als bei Weitergabe der dem Lichtbildhersteller nach § 74 Abs 1 UrhG zustehenden
  Verwertungsrechte zwischen den Parteien auch von § 74 Abs 3 UrhG abweichende Vereinbarungen getroffen werden können.« Eingabe `abweichendVereinbart`.
* **RS0077167:** »Aus dem Wortlaut des § 75 Abs 1 und 2 UrhG ergibt sich zweifelsfrei, daß die hier genannten Ausnahmen vom Leistungsschutzrecht des Lichtbildherstellers
  auf die entgeltliche Veröffentlichung eines Lichtbilds in einer Tageszeitung keine Anwendung finden.«

## Befunde

* **Die Fotografin, nicht die Fotografierte, hält das Recht:** Hersteller ist, wer aufnimmt, bei Gewerbe der Unternehmensinhaber; das Bildnis ändert daran nichts.

## Nicht modelliert

* @nicht-modelliert 10001848/p74/abs2: Vererblichkeit und Veräußerlichkeit: Eigenschaft ohne Rechenfolge.
* @nicht-modelliert 10001848/p74/abs8: Entsprechende Geltung des § 38 Abs 1 (Übergang auf den Filmhersteller); § 38 ist im Bestand noch nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73, 74 Abs 1, 3 bis 5, 7, 75 UrhG: Lichtbild, Hersteller, Bezeichnung, bestellte Bildnisse, OGH RS0134766, RS0134767, RS0077143 | `lichtbild_hersteller`, `bezeichnung_und_abzug`

namespace AustrianLawLean.UrhG.Lichtbild

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UrhG (allesErfuellt)
open AustrianLawLean.UrhG.BildUndKunst (Berechtigter)

/-- § 73 Abs 1: Ist eine Abbildung ein Lichtbild? Photographisches oder der Photographie ähnliches Verfahren. Digitalkamera und Telefon genügen (RS0134766). Ob eine eigentümliche
    Schöpfung vorliegt, ist gleichgültig (RS0134767).
    * @key 10001848/p73/abs1/satz1
    * @key 10001848/p73/abs1/satz2 -/
def istLichtbild (photographischesVerfahren aehnlichesVerfahren : Wertung) : Wertung := oder photographischesVerfahren aehnlichesVerfahren

/-- § 73 Abs 2: Gelten für ein so hergestelltes Laufbild (Video) die Lichtbildregeln? Ja, neben den Urheberregeln für Filmwerke.
    * @key 10001848/p73/abs2 -/
def lichtbildRegelnFuerLaufbild (laufbild lichtbildVerfahren : Wertung) : Wertung := und laufbild lichtbildVerfahren

/-- Wer als Hersteller gilt. -/
inductive Hersteller where
  /-- Die aufnehmende Person. -/
  | aufnehmende
  /-- Der Inhaber des Unternehmens. -/
  | unternehmensinhaber
  deriving DecidableEq, Repr

/-- § 74 Abs 1: Hersteller ist, wer aufnimmt; bei gewerbsmäßig hergestellten Lichtbildern der Inhaber des Unternehmens.
    * @key 10001848/p74/abs1/satz2 -/
def hersteller (gewerbsmaessig : Bool) : Hersteller := if gewerbsmaessig then .unternehmensinhaber else .aufnehmende

/-- § 74 Abs 1 Satz 1: Bestehen die ausschließlichen Rechte am Bild? Nicht, wenn es ein Werk der bildenden Künste mit abgelaufener Schutzfrist wiedergibt. Vor dem 1. Jänner 2022 ist diese
    Ausnahme nicht gegeben; für solche Tage ist das Ergebnis bei einer Wiedergabe `offen`.
    * @key 10001848/p74/abs1/satz1 -/
def herstellerRechtBesteht (tag : Datum) (gibtGemeinfreiesKunstwerkWieder : Wertung) : Wertung :=
  match gibtGemeinfreiesKunstwerkWieder with
  | .nein => ja
  | .ja => if tag.lt ⟨2022, 1, 1⟩ then Wertung.offen else nein
  | .offen => Wertung.offen

/-- **Familienfoto und Gemäldefoto:** Die Aufnehmende ist Herstellerin, beim Studio der Inhaber. Ein Foto eines alten Gemäldes hat seit 2022 kein Herstellerrecht. -/
theorem lichtbild_hersteller :
    hersteller false = .aufnehmende ∧ hersteller true = .unternehmensinhaber ∧ istLichtbild ja nein = ja ∧ istLichtbild nein ja = ja ∧ istLichtbild nein nein = nein ∧
    lichtbildRegelnFuerLaufbild ja ja = ja ∧ lichtbildRegelnFuerLaufbild nein ja = nein ∧
    herstellerRechtBesteht ⟨2027, 1, 1⟩ nein = ja ∧ herstellerRechtBesteht ⟨2027, 1, 1⟩ ja = nein ∧ herstellerRechtBesteht ⟨2022, 1, 1⟩ ja = nein ∧
    herstellerRechtBesteht ⟨2021, 12, 31⟩ ja = Wertung.offen ∧ herstellerRechtBesteht ⟨2027, 1, 1⟩ Wertung.offen = Wertung.offen := by decide

/-- Was auf einer Kopie anzubringen ist. -/
inductive Hinweis where
  | keiner
  | herstellerhinweis
  /-- Mit Zusatz, weil das Bild wesentlich geändert wiedergegeben ist. -/
  | herstellerhinweisMitZusatz
  | offen
  deriving DecidableEq, Repr

/-- § 74 Abs 3: Welcher Hinweis ist auf einem von anderen hergestellten, zur Verbreitung bestimmten Vervielfältigungsstück anzubringen? Nur wenn der Hersteller das Bild objektiv bezeichnet hat
    (RS0077143) und nichts Abweichendes vereinbart ist (RS0077147).
    * @key 10001848/p74/abs3/satz1
    * @key 10001848/p74/abs3/satz2 -/
def herstellerHinweis (bezeichnetAmBild zurVerbreitungBestimmt vonAnderenHergestellt abweichendVereinbart wesentlichGeaendert : Wertung) : Hinweis :=
  match allesErfuellt [bezeichnetAmBild, zurVerbreitungBestimmt, vonAnderenHergestellt, abweichendVereinbart.nicht] with
  | .nein => .keiner
  | .offen => .offen
  | .ja => match wesentlichGeaendert with
    | .ja => .herstellerhinweisMitZusatz
    | .nein => .herstellerhinweis
    | .offen => .offen

/-- § 74 Abs 4: Darf die Gegenstandsbezeichnung auf einem bezeichneten Stück abweichen? Nur soweit es der Übung des redlichen Verkehrs entspricht. Ohne Herstellerbezeichnung sagt Abs 4 nichts (`offen`).
    * @key 10001848/p74/abs4 -/
def gegenstandsAbweichungZulaessig (bezeichnetAmBild entsprichtVerkehrsuebung : Wertung) : Wertung :=
  match bezeichnetAmBild with
  | .ja => entsprichtVerkehrsuebung
  | _ => Wertung.offen

/-- § 74 Abs 5 Satz 1: Wem kommt der Schutz der Abs 3 und 4 nach dem Tod zu? Denen, auf die die Verwertungsrechte übergehen.
    * @key 10001848/p74/abs5/satz1 -/
def schutzAbs3Und4Zu (herstellerTot verwertungsrechteErworben : Bool) : Bool := herstellerTot && verwertungsrechteErworben

/-- § 74 Abs 5 Satz 2 und 3: Gilt der Erwerber der Verwertungsrechte als Hersteller und hat er den Schutz der Abs 3 und 4? Nur wenn ihm das Recht eingeräumt wurde, sich als Hersteller zu bezeichnen,
    und er auf den Stücken genannt ist.
    * @key 10001848/p74/abs5/satz2
    * @key 10001848/p74/abs5/satz3 -/
def erwerberAlsHersteller (bezeichnungsrechtEingeraeumt aufStueckenGenannt : Wertung) : Wertung × Wertung :=
  (bezeichnungsrechtEingeraeumt, und bezeichnungsrechtEingeraeumt aufStueckenGenannt)

/-- § 74 Abs 7 Schlussteil: Gilt die Ausnahme des § 42a Abs 1 Z 1 für ein Lichtbild? Nicht für gewerbsmäßig hergestellte Lichtbilder nach einer photographisch hergestellten Vorlage.
    `nein` heißt: diese Ausnahme trägt die Kopie nicht.
    * @key 10001848/p74/abs7 -/
def kopieAufBestellungLichtbild (gewerbsmaessig photographischeVorlage : Bool) (bestellkopie : Wertung) : Wertung :=
  und (ofBool (!(gewerbsmaessig && photographischeVorlage))) bestellkopie

/-- § 75 Abs 1: Darf jemand einzelne Vervielfältigungsstücke eines bestellten Lichtbildnisses herstellen oder herstellen lassen? Besteller, Erben, Abgebildeter, nach seinem Tod
    gerade Linie und Ehegatte oder Lebensgefährte; wenn nichts anderes vereinbart ist. Im photographischen Verfahren nur, wenn man Abzüge nicht oder nur sehr schwer bekommt.
    * @key 10001848/p75/abs1 -/
def lichtbildnisAbzugGreift (wer : Berechtigter) (verstorben : Bool) (einzelne aufBestellung abweichendesVereinbart photographischesVerfahren beschaffungNichtOderNurSchwer : Wertung) : Wertung :=
  let berechtigt : Bool := match wer with
    | .bestellerOderErbe => true
    | .abgebildeter => !verstorben
    | .angehoeriger => verstorben
    | .andere => false
  allesErfuellt [ofBool berechtigt, einzelne, aufBestellung, abweichendesVereinbart.nicht, oder photographischesVerfahren.nicht beschaffungNichtOderNurSchwer]

/-- § 75 Abs 2: Dürfen die erlaubten Stücke verbreitet werden? Unentgeltlich ja. `nein` heißt nur: diese Erlaubnis hilft nicht.
    * @key 10001848/p75/abs2 -/
def lichtbildnisWeitergabeGreift (zulaessigeKopie : Wertung) (entgeltlich : Bool) : Wertung := und zulaessigeKopie (ofBool (!entgeltlich))

/-- **Name am Foto und Abzug vom Porträt:** Ein bezeichnetes Bild braucht den Hinweis, mit Zusatz bei wesentlicher Änderung. Vom bestellten Porträt darf der Besteller Abzüge machen,
    wenn die Fotografin keine mehr liefert, sonst nicht photographisch. -/
theorem bezeichnung_und_abzug :
    herstellerHinweis ja ja ja nein nein = .herstellerhinweis ∧ herstellerHinweis ja ja ja nein ja = .herstellerhinweisMitZusatz ∧ herstellerHinweis nein ja ja nein ja = .keiner ∧
    herstellerHinweis ja ja ja ja nein = .keiner ∧ herstellerHinweis ja ja ja nein Wertung.offen = .offen ∧ herstellerHinweis Wertung.offen ja ja nein nein = .offen ∧
    gegenstandsAbweichungZulaessig ja ja = ja ∧ gegenstandsAbweichungZulaessig ja nein = nein ∧ gegenstandsAbweichungZulaessig nein ja = Wertung.offen ∧
    schutzAbs3Und4Zu true true = true ∧ schutzAbs3Und4Zu false true = false ∧ schutzAbs3Und4Zu true false = false ∧
    erwerberAlsHersteller ja nein = (ja, nein) ∧ erwerberAlsHersteller ja ja = (ja, ja) ∧ erwerberAlsHersteller nein ja = (nein, nein) ∧
    kopieAufBestellungLichtbild true true ja = nein ∧ kopieAufBestellungLichtbild false true ja = ja ∧ kopieAufBestellungLichtbild true false ja = ja ∧
    lichtbildnisAbzugGreift .bestellerOderErbe false ja ja nein ja ja = ja ∧ lichtbildnisAbzugGreift .bestellerOderErbe false ja ja nein ja nein = nein ∧
    lichtbildnisAbzugGreift .bestellerOderErbe false ja ja nein nein nein = ja ∧ lichtbildnisAbzugGreift .abgebildeter true ja ja nein nein nein = nein ∧
    lichtbildnisAbzugGreift .abgebildeter false ja ja nein nein nein = ja ∧ lichtbildnisAbzugGreift .angehoeriger true ja ja nein nein nein = ja ∧
    lichtbildnisAbzugGreift .angehoeriger false ja ja nein nein nein = nein ∧ lichtbildnisAbzugGreift .andere false ja ja nein nein nein = nein ∧
    lichtbildnisAbzugGreift .bestellerOderErbe false ja ja ja nein nein = nein ∧ lichtbildnisAbzugGreift .bestellerOderErbe false nein ja nein nein nein = nein ∧
    lichtbildnisAbzugGreift .bestellerOderErbe false ja nein nein nein nein = nein ∧
    lichtbildnisWeitergabeGreift ja false = ja ∧ lichtbildnisWeitergabeGreift ja true = nein ∧ lichtbildnisWeitergabeGreift nein false = nein := by decide

end AustrianLawLean.UrhG.Lichtbild
