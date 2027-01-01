import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: Miturheber, ungenannte Urheber, Besitzer des Werkstücks, Übertragung (§§ 11, 13, 22, 23 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 11 (`NOR12024412`), § 13 (`NOR12024414`),
§ 22 (`NOR12024423`), § 23 (`NOR12024424`).

Zitate:
* **§ 11 Abs 1 UrhG:** „Haben mehrere gemeinsam ein Werk geschaffen, bei dem die Ergebnisse ihres Schaffens eine untrennbare Einheit bilden, so steht das
  Urheberrecht allen Miturhebern gemeinschaftlich zu.“
* **§ 11 Abs 2 UrhG:** „Jeder Miturheber ist für sich berechtigt, Verletzungen des Urheberrechtes gerichtlich zu verfolgen. Zu einer Änderung oder Verwertung des
  Werkes bedarf es des Einverständnisses aller Miturheber. Verweigert ein Miturheber seine Einwilligung ohne ausreichenden Grund, so kann ihn jeder andere
  Miturheber auf deren Erteilung klagen.“
* **§ 11 Abs 3 UrhG:** „Die Verbindung von Werken verschiedener Art - wie die eines Werkes der Tonkunst mit einem Sprachwerk oder einem Filmwerk - begründet an
  sich keine Miturheberschaft.“
* **§ 13 UrhG:** „Solange der Urheber (§ 10, Absatz 1) eines erschienenen Werkes nicht auf eine Art bezeichnet worden ist, die nach § 12 die Vermutung der
  Urheberschaft begründet, gilt der Herausgeber oder, wenn ein solcher auf den Werkstücken nicht angegeben ist, der Verleger als mit der Verwaltung des
  Urheberrechtes betrauter Bevollmächtigter des Urhebers.“
* **§ 22 UrhG:** „Der Besitzer eines Werkstückes hat es dem Urheber auf Verlangen zugänglich zu machen, soweit es notwendig ist, um das Werk vervielfältigen zu
  können; hiebei hat der Urheber die Interessen des Besitzers entsprechend zu berücksichtigen. Der Besitzer ist nicht verpflichtet, dem Urheber das Werkstück zu
  dem angeführten Zwecke herauszugeben; auch ist er dem Urheber gegenüber nicht verpflichtet, für die Erhaltung des Werkstückes zu sorgen.“
* **§ 23 Abs 1 UrhG:** „Das Urheberrecht ist vererblich; in Erfüllung einer auf den Todesfall getroffenen Anordnung kann es auch auf Sondernachfolger übertragen
  werden.“
* **§ 23 Abs 3 UrhG:** „Im übrigen ist das Urheberrecht unübertragbar.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §11" --gericht Justiz` (14 Rechtssätze, zehn geladen), § 13 (5), § 22 (1), § 23 (6); als Rechtssätze gelesen.

* **RS0076693** (4 Ob 409/87): Miturheber ist, wer bewusst zum Zweck der Schöpfung zusammenarbeitet; **RS0076710**: eine Idee oder Anregung begründet kein
  Miturheberrecht.
* **RS0131704**, **RS0131703** (4 Ob 64/17s): Keine untrennbare Einheit, wenn die Teile selbständig bestehen und gesondert verwertet werden können; durch
  Verbindung selbständiger Werke entsteht keine Miturheberschaft, auch wenn sie dafür geschaffen wurden (Wertung `untrennbareEinheit`).
* **RS0076774** (4 Ob 328/86): Die Vollmachtsvermutung des § 13 gilt nur für erschienene Werke.
* **RS0119584** (4 Ob 197/04f): Das Zugangsrecht dient nur der Herstellung von Vervielfältigungsstücken; auf die Interessen des Besitzers ist Rücksicht zu nehmen.
* **RS0117109** (4 Ob 229/02h): Der Verzicht eines Miturhebers ist den anderen gegenüber zu erklären.
* **RS0124598** (4 Ob 242/08d): Das Urheberrecht fällt in den Nachlass, kann aber Verlassenschaftsgläubigern nicht an Zahlungs statt überlassen werden.

## Nicht modelliert

* Die Beteiligungsanteile der Miturheber und Vereinbarungen zwischen ihnen (RS0076425).
* Inhalt und Vertretung der Gesellschaft bürgerlichen Rechts bei Werkverbindungen (RS0131703; 4 Ob 64/17s Punkt 1.4).

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1), der Schutz läuft (§§ 60 ff) und keine freie Werknutzung (§§ 41 ff) und keine
  Einwilligung greift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 13, 22, 23 UrhG, OGH RS0131703, RS0131704, RS0076774 | `urhg_allein_nur_klagen`, `urhg_verkauf_uebertraegt_nicht`, `urhg_besitzer_muss_nicht_herausgeben`

namespace AustrianLawLean.UrhG.Urheber

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- § 11 Abs 1 mit RS0076693: Miturheber sind, die bewusst zusammen ein Werk geschaffen haben, dessen Beiträge eine untrennbare Einheit bilden.
    @key 10001848/p11/abs1 -/
def miturheber (bewusstZusammengeschaffen untrennbareEinheit : Wertung) : Wertung := und bewusstZusammengeschaffen untrennbareEinheit

/-- Ergebnis des Zusammenwirkens mehrerer. -/
inductive Zusammenwirken where
  /-- Das Urheberrecht steht allen gemeinschaftlich zu (§ 11 Abs 1). -/
  | miturheberschaft
  /-- Selbständige Werke sind nur verbunden: jeder ist Urheber seines Teils (Teilurheberschaft, 4 Ob 64/17s Punkt 1.4). -/
  | teilurheberschaft
  /-- Weder das eine noch das andere nach § 11. -/
  | weder
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 1 und 3: Bilden die Beiträge eine untrennbare Einheit und wurde bewusst zusammengearbeitet, besteht Miturheberschaft, auch wenn die Beiträge
    verschiedener Art sind (die Verbindung „an sich“ begründet sie nicht, schließt sie aber nicht aus). Sind selbständige Werke nur verbunden, entsteht keine
    Miturheberschaft.
    @key 10001848/p11/abs3 -/
def zusammenwirken (bewusstZusammengeschaffen untrennbareEinheit werkeVerbunden : Wertung) : Zusammenwirken :=
  match untrennbareEinheit with
  | .ja =>
    match bewusstZusammengeschaffen with
    | .ja => .miturheberschaft
    | .nein => .weder
    | .offen => .offen
  | .nein =>
    match werkeVerbunden with
    | .ja => .teilurheberschaft
    | .nein => .weder
    | .offen => .offen
  | .offen => .offen

theorem urhg_miturheber_beispiele :
    miturheber ja ja = ja ∧ miturheber nein ja = nein ∧ miturheber ja nein = nein ∧ miturheber ja offen = offen ∧
    zusammenwirken ja ja ja = .miturheberschaft ∧ zusammenwirken nein ja ja = .weder ∧ zusammenwirken offen ja ja = .offen ∧
    zusammenwirken ja nein ja = .teilurheberschaft ∧ zusammenwirken nein nein ja = .teilurheberschaft ∧ zusammenwirken ja nein nein = .weder ∧
    zusammenwirken ja nein offen = .offen ∧ zusammenwirken ja offen ja = .offen := by decide

/-- Wozu die Erlaubnis gesucht wird. -/
inductive Gegenstand where
  /-- Das verbundene oder gemeinsame Ganze (etwa Text und Musik eines Liedes). -/
  | ganzes
  /-- Nur der eigene Beitrag. -/
  | eigenerTeil
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2 und Abs 3: Braucht ein Beteiligter zum Verwerten die Erlaubnis der anderen? Bei Miturheberschaft immer. Bei bloß verbundenen Werken für das
    Ganze ja (der fremde Teil ist ein fremdes Werk); für den eigenen Teil nur, wenn etwas anderes vereinbart ist (`vereinbarungDagegen`). Was die
    Gesellschaft bürgerlichen Rechts der Beteiligten (4 Ob 64/17s Punkt 1.4) dazu verlangt, ist nicht gerechnet und steckt in `vereinbarungDagegen`.
    Bei `weder` und `offen` sagt die Regel nichts. -/
def erlaubnisDerAnderenNoetig (z : Zusammenwirken) (g : Gegenstand) (vereinbarungDagegen : Wertung) : Wertung :=
  match z, g with
  | .miturheberschaft, _ => ja
  | .teilurheberschaft, .ganzes => ja
  | .teilurheberschaft, .eigenerTeil => vereinbarungDagegen
  | _, _ => offen

theorem urhg_verbundene_werke_beispiele (v : Wertung) :
    erlaubnisDerAnderenNoetig (zusammenwirken ja nein ja) .ganzes v = ja ∧
    erlaubnisDerAnderenNoetig (zusammenwirken ja nein ja) .eigenerTeil v = v ∧
    erlaubnisDerAnderenNoetig (zusammenwirken ja ja ja) .eigenerTeil v = ja ∧
    erlaubnisDerAnderenNoetig .weder .ganzes v = offen ∧ erlaubnisDerAnderenNoetig .offen .ganzes v = offen := by
  cases v <;> decide

/-- Was ein Miturheber tun will. -/
inductive Handlung where
  | verletzungVerfolgen
  | aendern
  | verwerten
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 1 und 2: Darf ein Miturheber das? Klagen darf jeder für sich; ändern und verwerten nur mit Einverständnis aller.
    @key 10001848/p11/abs2/satz1
    @key 10001848/p11/abs2/satz2 -/
def darfMiturheber (h : Handlung) (istMiturheber einverstaendnisAller : Wertung) : Wertung :=
  match h with
  | .verletzungVerfolgen => istMiturheber
  | .aendern | .verwerten => und istMiturheber einverstaendnisAller

theorem urhg_allein_nur_klagen :
    darfMiturheber .verletzungVerfolgen ja nein = ja ∧ darfMiturheber .verwerten ja nein = nein ∧ darfMiturheber .aendern ja nein = nein ∧
    darfMiturheber .verwerten ja ja = ja ∧ darfMiturheber .aendern ja ja = ja ∧ darfMiturheber .aendern ja offen = offen ∧
    darfMiturheber .verletzungVerfolgen nein ja = nein := by decide

/-- § 11 Abs 2 Satz 3: Klage auf Erteilung der Einwilligung gegen den Miturheber, der ohne ausreichenden Grund verweigert.
    @key 10001848/p11/abs2/satz3 -/
def klageAufEinwilligung (klaegerMiturheber beklagterMiturheber verweigert ohneAusreichendenGrund : Wertung) : Anspruchsfolge :=
  folgtWenn (und klaegerMiturheber (und beklagterMiturheber (und verweigert ohneAusreichendenGrund)))

theorem urhg_klage_einwilligung_beispiele :
    klageAufEinwilligung ja ja ja ja = .besteht ∧ klageAufEinwilligung nein ja ja ja = .nichtAusDieser ∧ klageAufEinwilligung ja nein ja ja = .nichtAusDieser ∧
    klageAufEinwilligung ja ja nein ja = .nichtAusDieser ∧ klageAufEinwilligung ja ja ja nein = .nichtAusDieser ∧ klageAufEinwilligung ja ja ja offen = .offen := by decide

/-- § 11 Abs 2 Satz 4: Sind die Gerichte für den ersten Wiener Gemeindebezirk zuständig? Nur, wenn der Beklagte im Inland keinen allgemeinen Gerichtsstand hat;
    sonst gilt die allgemeine Regel. `nein` heißt nur: nicht nach dieser Regel.
    @key 10001848/p11/abs2/satz4 -/
def gerichteInnereStadt (inlaendischerAllgemeinerGerichtsstand : Wertung) : Wertung := nicht inlaendischerAllgemeinerGerichtsstand

theorem urhg_gerichtsstand_beispiele : gerichteInnereStadt nein = ja ∧ gerichteInnereStadt ja = nein ∧ gerichteInnereStadt offen = offen := by decide

/-- Wer als Bevollmächtigter gilt. -/
inductive Bevollmaechtigter where
  | herausgeber
  | verleger
  | keinerNachDieserNorm
  | offen
  deriving DecidableEq, Repr

/-- § 13 Satz 1: Wer verwaltet das Urheberrecht eines ungenannten Urhebers? Nur bei erschienenem Werk (RS0076774), solange keine Bezeichnung nach § 12 vorliegt.
    @key 10001848/p13/t1/satz1 -/
def verwaltungsvollmacht (erschienen urheberNachP12Bezeichnet herausgeberAngegeben : Wertung) : Bevollmaechtigter :=
  match und erschienen (nicht urheberNachP12Bezeichnet) with
  | .nein => .keinerNachDieserNorm
  | .offen => .offen
  | .ja =>
    match herausgeberAngegeben with
    | .ja => .herausgeber
    | .nein => .verleger
    | .offen => .offen

theorem urhg_verwaltung_beispiele :
    verwaltungsvollmacht ja nein ja = .herausgeber ∧ verwaltungsvollmacht ja nein nein = .verleger ∧ verwaltungsvollmacht ja ja ja = .keinerNachDieserNorm ∧
    verwaltungsvollmacht nein nein ja = .keinerNachDieserNorm ∧ verwaltungsvollmacht ja offen ja = .offen ∧ verwaltungsvollmacht ja nein offen = .offen := by decide

/-- § 13 Satz 2: Wer Bevollmächtigter nach Satz 1 ist, darf Verletzungen im eigenen Namen gerichtlich verfolgen. `keinerNachDieserNorm`: aus § 13 folgt kein
    Klagerecht.
    @key 10001848/p13/t1/satz2 -/
def klageImEigenenNamen : Bevollmaechtigter → Anspruchsfolge
  | .herausgeber => .besteht
  | .verleger => .besteht
  | .keinerNachDieserNorm => .nichtAusDieser
  | .offen => .offen

theorem urhg_klage_eigener_name_beispiele :
    klageImEigenenNamen .herausgeber = .besteht ∧ klageImEigenenNamen .verleger = .besteht ∧ klageImEigenenNamen .keinerNachDieserNorm = .nichtAusDieser ∧
    klageImEigenenNamen .offen = .offen := by decide

/-- Was der Urheber vom Besitzer eines Werkstücks will. -/
inductive Besitzerpflicht where
  | zugaenglichMachen
  | herausgeben
  | erhalten
  deriving DecidableEq, Repr

/-- § 22: Zugang auf Verlangen, soweit zur Vervielfältigung notwendig und unter Rücksicht auf den Besitzer; keine Herausgabe, keine Erhaltungspflicht.
    `interessenBeruecksichtigt`: Verlangt der Urheber den Zugang so, dass er die Interessen des Besitzers wahrt?
    @key 10001848/p22/t1/satz1
    @key 10001848/p22/t1/satz2 -/
def besitzerPflicht (p : Besitzerpflicht) (verlangt notwendigZurVervielfaeltigung interessenBeruecksichtigt : Wertung) : Anspruchsfolge :=
  match p with
  | .herausgeben => .ausgeschlossen
  | .erhalten => .ausgeschlossen
  | .zugaenglichMachen => folgtWenn (und verlangt (und notwendigZurVervielfaeltigung interessenBeruecksichtigt))

theorem urhg_besitzer_muss_nicht_herausgeben (v n i : Wertung) :
    besitzerPflicht .herausgeben v n i = .ausgeschlossen ∧ besitzerPflicht .erhalten v n i = .ausgeschlossen := ⟨rfl, rfl⟩

theorem urhg_zugang_beispiele :
    besitzerPflicht .zugaenglichMachen ja ja ja = .besteht ∧ besitzerPflicht .zugaenglichMachen nein ja ja = .nichtAusDieser ∧
    besitzerPflicht .zugaenglichMachen ja nein ja = .nichtAusDieser ∧ besitzerPflicht .zugaenglichMachen ja ja nein = .nichtAusDieser ∧
    besitzerPflicht .zugaenglichMachen ja offen ja = .offen := by decide

/-- Wie das Urheberrecht übergehen soll. -/
inductive Uebergang where
  | erbfolge
  /-- Sondernachfolger in Erfüllung einer auf den Todesfall getroffenen Anordnung (etwa Vermächtnis). -/
  | sondernachfolgeVonTodesWegen
  /-- Verkauf, Schenkung oder sonstige Übertragung unter Lebenden. -/
  | unterLebenden
  /-- Abs 2 Satz 1: Verlassenschaft eines Miturhebers, die niemand erwirbt und die auch der Staat nicht als erbloses Gut übernimmt. -/
  | unerworbeneVerlassenschaftMiturheber
  /-- Abs 2 Satz 2: Verzicht eines Miturhebers (`wirkt`: soweit der Verzicht wirkt; zu erklären gegenüber den anderen Miturhebern, RS0117109). -/
  | verzichtMiturheber (wirkt : Wertung)
  deriving DecidableEq, Repr

inductive Folge where
  /-- Das Urheberrecht geht auf den Erben oder Nachfolger über. -/
  | gehtUeber
  /-- Das Miturheberrecht geht auf die anderen Miturheber über. -/
  | aufAndereMiturheber
  /-- Unübertragbar: kein Übergang. -/
  | keinUebergang
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1 bis 3: Das Urheberrecht ist vererblich, sonst unübertragbar.
    @key 10001848/p23/abs1
    @key 10001848/p23/abs2/satz1
    @key 10001848/p23/abs2/satz2
    @key 10001848/p23/abs3 -/
def uebergang : Uebergang → Folge
  | .erbfolge => .gehtUeber
  | .sondernachfolgeVonTodesWegen => .gehtUeber
  | .unterLebenden => .keinUebergang
  | .unerworbeneVerlassenschaftMiturheber => .aufAndereMiturheber
  | .verzichtMiturheber .ja => .aufAndereMiturheber
  | .verzichtMiturheber .nein => .keinUebergang
  | .verzichtMiturheber .offen => .offen

theorem urhg_verkauf_uebertraegt_nicht : uebergang .unterLebenden = .keinUebergang := rfl

theorem urhg_uebergang_beispiele :
    uebergang .erbfolge = .gehtUeber ∧ uebergang .sondernachfolgeVonTodesWegen = .gehtUeber ∧ uebergang .unerworbeneVerlassenschaftMiturheber = .aufAndereMiturheber ∧
    uebergang (.verzichtMiturheber ja) = .aufAndereMiturheber ∧ uebergang (.verzichtMiturheber nein) = .keinUebergang ∧
    uebergang (.verzichtMiturheber offen) = .offen := by decide

/-- § 23 Abs 4: Geht das Urheberrecht auf mehrere Personen über, gelten die Vorschriften über Miturheber (§ 11) entsprechend.
    @key 10001848/p23/abs4 -/
def miturheberRegelnGelten (anzahlNachfolger : Nat) : Bool := 2 ≤ anzahlNachfolger

theorem urhg_mehrere_erben : miturheberRegelnGelten 2 = true ∧ miturheberRegelnGelten 1 = false ∧ miturheberRegelnGelten 3 = true := by decide

end AustrianLawLean.UrhG.Urheber
