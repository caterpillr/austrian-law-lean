import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Schutz des Vermögens und Insolvenz der Vorsorgekasse (§§ 32, 34 bis 38, 41 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 32 (`NOR40094115`), § 34 (`NOR40094117`), § 35 (`NOR40094118`), § 36 (`NOR40118812`), § 37 (`NOR40118813`), § 38 (`NOR40033054`), § 41 (`NOR40162575`).

Zitate:
* **§ 32 BMSVG:**
  * § 32 Abs 1 Satz 1: „Die BV-Kasse hat mit der Verwahrung der zu der Veranlagungsgemeinschaft gehörigen Wertpapiere und mit der Führung der zur Veranlagungsgemeinschaft gehörigen Konten eine Depotbank zu beauftragen.“
  * § 32 Abs 1 Satz 2: „Als Depotbank kann nur ein Kreditinstitut, das zum Betrieb des Depotgeschäftes (§ 1 Abs. 1 Z 5 BWG) berechtigt ist oder eine gemäß § 9 Abs. 4 BWG errichtete inländische Zweigstelle eines EWR-Kreditinstitutes bestellt werden.“
  * § 32 Abs 1 Satz 3: „Die Bestellung und der Wechsel der Depotbank bedarf der Bewilligung der FMA.“
  * § 32 Abs 1 Satz 4: „Sie darf nur erteilt werden, wenn anzunehmen ist, dass das Kreditinstitut die Erfüllung der Aufgaben einer Depotbank gewährleistet.“
  * § 32 Abs 1 Satz 5: „Die Bestellung und der Wechsel der Depotbank ist zu veröffentlichen, die Veröffentlichung hat den Bewilligungsbescheid anzuführen.“
  * § 32 Abs 2 Satz 1: „Der Depotbank ist bei allen für ein Beitragsvermögen abgeschlossenen Geschäften unverzüglich der Gegenwert für die von ihr geführten Depots und Konten der Veranlagungsgemeinschaft zur Verfügung zu stellen.“
  * § 32 Abs 2 Satz 2: „Die Depotbank zahlt die Ansprüche an die Begünstigten aus.“
  * § 32 Abs 2 Satz 3: „Die der BV-Kasse nach den Veranlagungsbestimmungen für die Verwaltung zustehende Vergütung und der Ersatz für die mit der Verwaltung zusammenhängenden Aufwendungen sind von der Depotbank zu Lasten der für die Veranlagungsgemeinschaft geführten Konten zu bezahlen.“
  * § 32 Abs 2 Satz 4: „Die Depotbank darf die ihr für die Verwahrung der Wertpapiere des Beitragsvermögens und für die Kontenführung zustehende Vergütung dem Beitragsvermögen anlasten.“
  * § 32 Abs 2 Satz 5: „Bei diesen Maßnahmen kann die Depotbank nur auf Grund eines Auftrages der BV-Kasse handeln.“
  * § 32 Abs 3: „Die Depotbank ist berechtigt und verpflichtet, im eigenen Namen gemäß § 37 EO durch Klage Widerspruch zu erheben, wenn auf einen zu einer Veranlagungsgemeinschaft gehörigen Vermögenswert Exekution geführt wird, sofern es sich nicht um eine gemäß § 34 begründete Forderung gegen die Veranlagungsgemeinschaft handelt.“
  * § 32 Abs 4 Satz 1: „Die Depotbank hat bei der Wahrnehmung ihrer Aufgaben die Bestimmungen dieses Bundesgesetzes und die Veranlagungsbestimmungen und die Interessen der Begünstigten zu beachten.“
  * § 32 Abs 4 Satz 2: „Die Depotbank haftet gegenüber der BV-Kasse und den Begünstigten für jede Schädigung, die durch ihre schuldhafte Pflichtverletzung verursacht worden ist.“
* **§ 34 BMSVG:**
  * § 34 Abs 1: „Zur Sicherstellung oder zur Hereinbringung von Verbindlichkeiten, die von der BV-Kasse für das der von ihr verwalteten Veranlagungsgemeinschaft zugeordnete Vermögen wirksam begründet wurden, kann nur auf dieses Exekution geführt werden.“
  * § 34 Abs 2: „Zur Sicherstellung oder Hereinbringung von Verbindlichkeiten, die von der BV-Kasse nicht für das der von ihr verwalteten Veranlagungsgemeinschaft zugeordnete Vermögen begründet wurden, kann auf dieses nicht Exekution geführt werden.“
* **§ 35 BMSVG:**
  * § 35 Abs 1: „Die in der Veranlagungsgemeinschaft zusammengefassten Vermögenswerte können rechtswirksam weder verpfändet oder sonst belastet noch zur Sicherung übereignet oder abgetreten werden.“
  * § 35 Abs 2: „Kurssicherungsgeschäfte sind nur zulässig, wenn sie als Nebengeschäfte im Zusammenhang mit Veranlagungen gemäß § 30 zu deren Absicherung dienen.“
  * § 35 Abs 3: „Forderungen gegen die BV-Kasse und Forderungen, die zu der Veranlagungsgemeinschaft gehören, können rechtswirksam nicht gegeneinander aufgerechnet werden.“
* **§ 36 BMSVG:**
  * § 36 Abs 1: „Die einer Veranlagungsgemeinschaft zugeordneten Vermögenswerte bilden im Konkurs eine Sondermasse (§ 48 Abs. 1 IO).“
  * § 36 Abs 2: „Durch die Konkurseröffnung enden die Vertragsverhältnisse aus den Beitrittsverträgen.“
* **§ 37 BMSVG:**
  * § 37 Abs 1 Satz 1: „Das Konkursgericht hat bei Konkurseröffnung einen Kurator zur Geltendmachung der Ansprüche aus den Beitrittsverträgen gegen die BV-Kasse zu bestellen.“
  * § 37 Abs 1 Satz 2: „Ansprüche aus den Beitrittsverträgen gegen die BV-Kasse können nur vom Kurator geltend gemacht werden.“
  * § 37 Abs 1 Satz 3: „Der Kurator ist verpflichtet, die Begünstigten auf ihr Verlangen vor Anmeldung des Anspruches zu hören.“
  * § 37 Abs 1 Satz 4: „Die aus den Büchern der BV-Kasse feststellbaren Ansprüche gelten als angemeldet.“
  * § 37 Abs 2: „Der Masseverwalter hat dem Kurator auf Verlangen der Anwartschaftsberechtigten Einsicht in die Bücher und Aufzeichnungen des Unternehmens zu gewähren.“
  * § 37 Abs 3 Satz 1: „Der Kurator hat gegen die Konkursmasse Anspruch auf Ersatz seiner Barauslagen und auf eine angemessene Vergütung seiner Mühewaltung.“
  * § 37 Abs 3 Satz 2: „§ 125 IO gilt sinngemäß.“
* **§ 38 BMSVG:**
  * § 38 Abs 1: „Das Konkursgericht hat eine abschließende Aufstellung der Konten (§ 25) für den Zeitpunkt der Konkurseröffnung zu veranlassen.“
  * § 38 Abs 2: „Die Anwartschaftsberechtigten haben auf die ihrer Veranlagungsgemeinschaft zugeordneten Vermögenswerte entsprechend dem gemäß Abs. 1 ermittelten Stand ihres Kontos Anspruch.“
  * § 38 Abs 3: „Soweit die den Anwartschaftsberechtigten aus dem Beitrittsvertrag zustehenden Ansprüche gemäß Abs. 2 nicht zur Gänze befriedigt wurden, gehen sie den übrigen Konkursforderungen vor.“
* **§ 41 BMSVG:**
  * § 41 Abs 1 Satz 1: „Die FMA hat das einer Veranlagungsgemeinschaft zugeordnete Vermögen mittels Bescheid auf eine andere BV-Kasse nach Einholung von deren Zustimmung zu übertragen, wenn“
  * § 41 Abs 1 Z 1: „die Konzession der die Veranlagungsgemeinschaft verwaltenden BV-Kasse zurückgenommen wird oder erlischt;“
  * § 41 Abs 1 Z 2: „der Antrag auf Eröffnung des Konkurses der die Veranlagungsgemeinschaft verwaltenden BV-Kasse gestellt wird;“
  * § 41 Abs 1 Z 3: „von der BV-Kasse die Konzession zurückgelegt wird oder“
  * § 41 Abs 1 Z 4: „ein Antrag auf Auflösung der BV-Kasse bewilligt wird.“
  * § 41 Abs 2: „Die Zurücklegung der Konzession ist nur dann rechtswirksam möglich, wenn die BV-Kasse hinsichtlich der Übertragung des einer Veranlagungsgemeinschaft zugeordneten Vermögens eine andere BV-Kasse namhaft gemacht hat und deren Zustimmung der FMA nachgewiesen wurde.“
  * § 41 Abs 3: „Die Auflösung der BV-Kasse und die Übertragung des der Veranlagungsgemeinschaft zugeordneten Vermögens sind im Amtsblatt zur Wiener Zeitung zu verlautbaren.“
  * § 41 Abs 4 Satz 1: „Die Übertragung des einer Veranlagungsgemeinschaft zugeordneten Vermögens auf eine andere BV-Kasse bewirkt deren Eintritt in alle von der früheren BV-Kasse für die Veranlagungsgemeinschaft abgeschlossenen Verträge im Wege der Gesamtrechtsnachfolge.“
  * § 41 Abs 4 Satz 2: „Das einer Veranlagungsgemeinschaft zugeordnete Vermögen kann von der anderen BV-Kasse abweichend von § 28 Abs. 1 und 2 in einer eigenen Veranlagungsgemeinschaft verwaltet werden.“
  * § 41 Abs 4 Satz 3: „Für diese Veranlagungsgemeinschaft ist der Abschluss neuer Beitrittsverträge gemäß § 11 Abs. 1 nicht zulässig; für zum Zeitpunkt der Übertragung bereits abgeschlossene Beitrittsverträge ist die Einbeziehung neuer Anwartschaftsberechtigter jedoch weiterhin zulässig.“
  * § 41 Abs 5: „Die FMA hat bis zur Durchführung der Übertragung des einer Veranlagungsgemeinschaft zugeordneten Vermögens dessen provisorische Verwaltung durch eine andere BV-Kasse nach Einholung deren Zustimmung anzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Sanierungsfrage
beantwortet bis 2027 § 82 Abs 1 BWG: „Über das Vermögen eines Kreditinstitutes kann ein
Sanierungsverfahren nicht eröffnet werden.“ (`NOR40166935`); die BV-Kasse ist als Betreiberin des
Vorsorgekassengeschäfts (§ 1 Abs 1 Z 21 BWG) Kreditinstitut.

## Übergangsregeln und Ausblick

* BGBl. I Nr. 88/2026 (ab 1. Jänner 2028, § 73 Abs 43) fasst u. a. §§ 32, 35 Abs 2 und 4, 36, 37 Abs 1
  und 3, 38 Abs 1 und 3 und 41 Abs 1 bis 3 neu: § 36 schließt dann selbst ein Sanierungsverfahren aus,
  „Konkurs“ heißt „Insolvenzverfahren“, „Konzession“ heißt „Zulassung“, § 35 Abs 2 erlaubt Ausnahmen vom
  Belastungsverbot statt der Regel über Kurssicherungsgeschäfte, § 32 ist neu geschrieben.
* Gelesen ist die am 27. Dezember 2026 geltende Fassung. `sicherungWirksam` und `kurssicherungZulaessig`
  haben ein Datum und geben vor 2003 und ab 2028 keine Antwort; alle anderen Funktionen haben kein
  Datum, und für frühere Zeiten und ab 2028 sagt das Modell mit ihnen nichts.
* § 36 Abs 1 verweist auf § 48 Abs 1 IO; die Sondermasse selbst rechnet `IO.AussonderungSondermasse`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Rechtssätze: `BMSVG §32` bis `§38` und `§41` je 0
Treffer; Suchworte `Vorsorgekasse Konkurs` in den Entscheidungstexten 2 Treffer (OLG Linz 11Rs102/24k
zum IESG, 3Ob188/15s zum Unterhalt), keine zu diesen Bestimmungen. VwGH: nicht zu diesen Paragraphen
abgefragt. VfGH: Normsuche `BMSVG` 0 Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 41 Abs 3 nennt die Verlautbarung im „Amtsblatt zur Wiener Zeitung“. Seit 1. Juli 2023 sind solche
  Verlautbarungen auf EVI zu veröffentlichen (§ 6 Abs 1 und § 12 Abs 2 WZEVI-Gesetz, `NOR40252952`,
  `NOR40269681`); die Neufassung ab 2028 nennt EVI selbst.
* § 38 Abs 2 gibt einen Anspruch „entsprechend dem … Stand ihres Kontos“. Reicht das Vermögen nicht
  für alle, rechnet das Modell anteilig nach den Kontoständen (Lesart, `verteilungCent`).

## Befunde

* **Das Veranlagungsvermögen ist getrennt (`bmsvg_insolvenz_getrennt`):** Schulden der Kasse, die nicht
  dafür begründet wurden, können nicht darauf greifen.
* **Was fehlt, geht vor, ist aber nicht garantiert (`bmsvg_ausfall_vorrang`):** Ein Ausfall geht den
  übrigen Konkursforderungen vor; eine Einlagensicherung nennt das Gesetz nicht.

**Annahmen:** Beträge in Cent. Die Beitrittsverträge enden mit der Eröffnung; Anteile werden auf den
Cent abgerundet.

## Nicht modelliert

* @nicht-modelliert p32/abs1/satz1: Pflicht zur Bestellung einer Depotbank, ohne Frist oder Folge.
* @nicht-modelliert p32/abs1/satz5: Veröffentlichung der Bestellung.
* @nicht-modelliert p32/abs2/satz1: Zurverfügungstellung der Gegenwerte an die Depotbank.
* @nicht-modelliert p32/abs2/satz2: Auszahlung der Ansprüche durch die Depotbank (Zahlstelle).
* @nicht-modelliert p32/abs2/satz3: Vergütung der Kasse von den Konten.
* @nicht-modelliert p32/abs2/satz4: Vergütung der Depotbank vom Beitragsvermögen, Höhe aus Verträgen.
* @nicht-modelliert p32/abs4/satz1: Allgemeine Pflicht, Gesetz, Bestimmungen und Interessen zu beachten.
* @nicht-modelliert p37/abs1/satz1: Bestellung des Kurators durch das Gericht (die Folge rechnet `geltendMachen`).
* @nicht-modelliert p37/abs3/satz1: Ersatz und „angemessene“ Vergütung des Kurators, Höhe offen.
* @nicht-modelliert p37/abs3/satz2: sinngemäße Anwendung des § 125 IO.
* @nicht-modelliert p38/abs1: Veranlassung der Kontenaufstellung; ihr Stichtag ist die Eingabe von `verteilungCent`.
* @nicht-modelliert p41/abs3: Verlautbarung der Auflösung und Übertragung.
* @nicht-modelliert p41/abs4/satz1: Gesamtrechtsnachfolge in die Verträge (Rechtsfolge ohne Voraussetzung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 34 bis 38, 41 BMSVG | `bmsvg_insolvenz_getrennt`, `bmsvg_ausfall_vorrang`, `bmsvg_uebertragung_bei_insolvenz`

namespace AustrianLawLean.BMSVG.KassenInsolvenz34

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag seit)

/-- Beginn der Neufassung (§ 73 Abs 43). -/
def neufassungAb : Datum := ⟨2028, 1, 1⟩

/-- Beginn des Gesetzes (Vorgänger BMVG): davor keine Antwort. -/
def geltungAb : Datum := ⟨2003, 1, 1⟩

/-- Wem eine Verbindlichkeit gilt. -/
inductive Masse where
  | veranlagungsvermoegen
  | eigenvermoegenKasse
  deriving DecidableEq, Repr

/-- § 34 Abs 1 und 2: Exekution nur auf das Veranlagungsvermögen, wenn die Schuld dafür begründet
    wurde; sonst nicht darauf. Ob Schulden, die nicht dafür begründet sind, das Eigenvermögen treffen,
    regelt § 34 nicht (`offen`).
    @key p34/abs1
    @key p34/abs2 -/
def zugriff (fuerVeranlagungsvermoegenBegruendet : Bool) (ziel : Masse) : Wertung :=
  match ziel with
  | .veranlagungsvermoegen => Wertung.ofBool fuerVeranlagungsvermoegenBegruendet
  | .eigenvermoegenKasse => if fuerVeranlagungsvermoegenBegruendet then .nein else .offen

/-- § 32 Abs 3: Die Depotbank erhebt Widerspruch nach § 37 EO (Klage im eigenen Namen), wenn auf einen
    Vermögenswert Exekution geführt wird, außer wegen einer nach § 34 begründeten Forderung.
    @key p32/abs3 -/
def widerspruchPflicht (exekutionAufVermoegenswert forderungNach34 : Bool) : Wertung :=
  if exekutionAufVermoegenswert then Wertung.ofBool (!forderungNach34) else .offen

/-- § 35 Abs 1: Verpfändung, Belastung, Sicherungsübereignung und Sicherungsabtretung sind
    unwirksam (2003 bis 31. Dezember 2027; davor und ab 2028, wo es Ausnahmen gibt, `none`).
    @key p35/abs1 -/
def sicherungWirksam (tag : Datum) : Option Bool :=
  if tag.lt neufassungAb then abStichtag geltungAb tag false else none

/-- § 35 Abs 2: Kurssicherungsgeschäfte „nur zulässig, wenn“ Nebengeschäft zur Absicherung. `tag`:
    Tag des Geschäfts; vor 2003 und ab 2028 (Abs 2 ist neu gefasst) `offen`.
    @key p35/abs2 -/
def kurssicherungZulaessig (tag : Datum) (nebengeschaeftZurAbsicherung : Bool) : Wertung :=
  if tag.lt neufassungAb then seit geltungAb tag (if nebengeschaeftZurAbsicherung then .offen else .nein)
  else .offen

/-- § 35 Abs 3: Forderungen gegen die Kasse und zur Veranlagungsgemeinschaft gehörige lassen sich
    nicht aufrechnen.
    @key p35/abs3 -/
def aufrechnungWirksam (gegenKasse zurVeranlagungsgemeinschaft : Bool) : Wertung :=
  if gegenKasse && zurVeranlagungsgemeinschaft then .nein else .offen

/-- Art des Insolvenzverfahrens. -/
inductive Verfahrensart where
  | konkurs
  | sanierung
  deriving DecidableEq, Repr

/-- Was aus dem Verfahren über die Kasse für das Veranlagungsvermögen folgt. -/
inductive InsolvenzFolge where
  | sondermasse
  | keinSanierungsverfahren
  deriving DecidableEq, Repr

/-- § 36 Abs 1: Im Konkurs ist das Veranlagungsvermögen eine Sondermasse (§ 48 Abs 1 IO). Ein
    Sanierungsverfahren kann über eine BV-Kasse nicht eröffnet werden (§ 82 Abs 1 BWG, ab 2028 § 36
    Abs 1).
    @key p36/abs1 -/
def insolvenzFolge : Verfahrensart → InsolvenzFolge
  | .konkurs => .sondermasse
  | .sanierung => .keinSanierungsverfahren

/-- § 36 Abs 2: Mit der Konkurseröffnung enden die Beitrittsverträge; davor sagt der Satz nichts.
    @key p36/abs2 -/
def beitrittsvertraegeEnden (eroeffnet : Bool) : Wertung := if eroeffnet then .ja else .offen

/-- Wer Ansprüche geltend machen will. -/
inductive Anspruchsteller where
  | kurator
  | anwartschaftsberechtigter
  | arbeitgeber
  deriving DecidableEq, Repr

/-- § 37 Abs 1 Satz 2: Ansprüche aus den Beitrittsverträgen macht nur der Kurator geltend.
    @key p37/abs1/satz2 -/
def geltendMachen (wer : Anspruchsteller) : Bool := wer == .kurator

/-- § 37 Abs 1 Satz 3: Vor der Anmeldung hört der Kurator die Begünstigten auf ihr Verlangen.
    @key p37/abs1/satz3 -/
def anhoerenPflicht (verlangt : Bool) : Wertung := if verlangt then .ja else .offen

/-- § 37 Abs 1 Satz 4: Aus den Büchern feststellbare Ansprüche gelten als angemeldet; andere sagt
    der Satz nicht.
    @key p37/abs1/satz4 -/
def giltAlsAngemeldet (ausBuechernFeststellbar : Bool) : Wertung :=
  if ausBuechernFeststellbar then .ja else .offen

/-- § 37 Abs 2: Der Masseverwalter gibt dem Kurator auf Verlangen der Anwartschaftsberechtigten
    Einsicht.
    @key p37/abs2 -/
def einsichtPflicht (verlangenDerBerechtigten : Bool) : Wertung :=
  if verlangenDerBerechtigten then .ja else .offen

/-- § 38 Abs 2: Anteil an den Vermögenswerten nach dem Kontostand bei Konkurseröffnung; reicht das
    Vermögen nicht, anteilig (abgerundet). `none`: keine Konten oder Kontostand größer als die Summe.
    @key p38/abs2 -/
def verteilungCent (kontostandCent summeKontostaendeCent vermoegenCent : Nat) : Option Nat :=
  if summeKontostaendeCent = 0 ∨ summeKontostaendeCent < kontostandCent then none
  else some (min kontostandCent (kontostandCent * vermoegenCent / summeKontostaendeCent))

/-- § 38 Abs 3: Was nicht befriedigt wurde, geht den übrigen Konkursforderungen vor (Rang, keine
    Zahlungszusage). Betrag des Ausfalls.
    @key p38/abs3 -/
def ausfallCent (kontostandCent summeKontostaendeCent vermoegenCent : Nat) : Option Nat :=
  (verteilungCent kontostandCent summeKontostaendeCent vermoegenCent).map (kontostandCent - ·)

/-- Die Anlässe des § 41 Abs 1. -/
inductive Anlass where
  | konzessionWeg
  | konkursantrag
  | zuruecklegung
  | aufloesungBewilligt
  | sonstiger
  deriving DecidableEq, Repr

/-- § 41 Abs 1: Die FMA überträgt das Vermögen auf eine andere Kasse, wenn einer der vier Fälle
    vorliegt, „nach Einholung von deren Zustimmung“. Ohne Zustimmung noch nicht (`offen`: die FMA
    sucht eine andere).
    @key p41/abs1/satz1
    @key p41/abs1/z1
    @key p41/abs1/z2
    @key p41/abs1/z3
    @key p41/abs1/z4 -/
def uebertragungPflicht (a : Anlass) (uebernehmerStimmtZu : Bool) : Wertung :=
  match a with
  | .sonstiger => .offen
  | _ => if uebernehmerStimmtZu then .ja else .offen

/-- § 41 Abs 2: Die Konzession kann nur zurückgelegt werden, wenn eine andere Kasse namhaft gemacht
    und ihre Zustimmung nachgewiesen ist (notwendig, nicht hinreichend).
    @key p41/abs2 -/
def zuruecklegungWirksam (namhaftGemacht zustimmungNachgewiesen : Bool) : Wertung :=
  if namhaftGemacht && zustimmungNachgewiesen then .offen else .nein

/-- Neue Teilnahme an einer in einer eigenen Gemeinschaft weitergeführten Veranlagung. -/
inductive Zugang where
  | neuerBeitrittsvertrag
  | neuerBerechtigterImAltenVertrag
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Satz 2 und 3: Wird das Vermögen in einer eigenen Veranlagungsgemeinschaft weiter
    verwaltet, sind neue Beitrittsverträge unzulässig, neue Berechtigte in alten Verträgen zulässig.
    Ohne eigene Gemeinschaft sagt der Satz nichts.
    @key p41/abs4/satz2
    @key p41/abs4/satz3 -/
def einbeziehungZulaessig (eigeneGemeinschaft : Bool) (z : Zugang) : Wertung :=
  if !eigeneGemeinschaft then .offen
  else match z with
    | .neuerBeitrittsvertrag => .nein
    | .neuerBerechtigterImAltenVertrag => .ja

/-- § 41 Abs 5: Bis zur Übertragung nach Abs 1 verwaltet eine andere Kasse vorläufig; die FMA hat das
    nach Einholung von deren Zustimmung anzuordnen. Ohne Anlass nach Abs 1 oder nach der Übertragung
    keine Anordnung nach diesem Absatz (`nein`); ohne Zustimmung noch nicht (`offen`).
    @key p41/abs5 -/
def vorlaeufigeVerwaltungAnzuordnen (a : Anlass) (uebertragungDurchgefuehrt uebernehmerStimmtZu : Bool) :
    Wertung :=
  match a with
  | .sonstiger => .nein
  | _ => if uebertragungDurchgefuehrt then .nein else if uebernehmerStimmtZu then .ja else .offen

/-- § 32 Abs 1 Satz 2: Depotbank kann nur ein Kreditinstitut mit Depotgeschäft oder eine
    österreichische Zweigstelle eines EWR-Instituts sein.
    @key p32/abs1/satz2 -/
def depotbankGeeignet (kreditinstitutMitDepotgeschaeft inlaendischeEwrZweigstelle : Bool) : Bool :=
  kreditinstitutMitDepotgeschaeft || inlaendischeEwrZweigstelle

/-- § 32 Abs 1 Satz 3 und 4: Bestellung und Wechsel brauchen die FMA; die Bewilligung nur, wenn
    anzunehmen ist, dass die Bank die Aufgaben gewährleistet.
    @key p32/abs1/satz3
    @key p32/abs1/satz4 -/
def depotbankBewilligung (gewaehrleistet : Wertung) : Wertung :=
  match gewaehrleistet with
  | .nein => .nein
  | _ => .offen

/-- § 32 Abs 2 Satz 5: Die Depotbank handelt bei diesen Zahlungen nur auf Auftrag der Kasse.
    @key p32/abs2/satz5 -/
def depotbankHandelnDarf (auftragDerKasse : Bool) : Wertung :=
  if auftragDerKasse then .offen else .nein

/-- § 32 Abs 4 Satz 2: Die Depotbank haftet für Schäden aus schuldhafter Pflichtverletzung.
    @key p32/abs4/satz2 -/
def depotbankHaftet (schuldhaft verursachtSchaden : Bool) : Wertung :=
  Wertung.ofBool (schuldhaft && verursachtSchaden)

/-! ## Sätze und Beispiele -/

/-- Eine nicht für das Veranlagungsvermögen begründete Schuld greift nicht darauf; eine dafür
    begründete nur darauf. -/
theorem bmsvg_insolvenz_getrennt :
    zugriff false .veranlagungsvermoegen = .nein ∧ zugriff true .veranlagungsvermoegen = .ja ∧
    zugriff true .eigenvermoegenKasse = .nein ∧ zugriff false .eigenvermoegenKasse = .offen ∧
    insolvenzFolge .konkurs = .sondermasse ∧ insolvenzFolge .sanierung = .keinSanierungsverfahren := by
  decide

/-- Anteil und Ausfall ergeben zusammen den Kontostand. -/
theorem bmsvg_ausfall_vorrang (k s v a r : Nat) (ha : verteilungCent k s v = some a)
    (hr : ausfallCent k s v = some r) : a + r = k := by
  unfold ausfallCent at hr
  rw [ha] at hr
  unfold verteilungCent at ha
  split at ha
  · cases ha
  · simp at ha hr
    omega

/-- Schon der Antrag auf Konkurs löst die Übertragung aus, wenn eine andere Kasse zustimmt. -/
theorem bmsvg_uebertragung_bei_insolvenz :
    uebertragungPflicht .konkursantrag true = .ja ∧ uebertragungPflicht .konzessionWeg true = .ja ∧
    uebertragungPflicht .zuruecklegung true = .ja ∧ uebertragungPflicht .aufloesungBewilligt true = .ja ∧
    uebertragungPflicht .konkursantrag false = .offen ∧ uebertragungPflicht .sonstiger true = .offen := by
  decide

example :
    widerspruchPflicht true false = .ja ∧ widerspruchPflicht true true = .nein ∧
    widerspruchPflicht false false = .offen ∧ sicherungWirksam ⟨2027, 12, 31⟩ = some false ∧
    sicherungWirksam ⟨2028, 1, 1⟩ = none ∧ sicherungWirksam ⟨2002, 12, 31⟩ = none ∧
    sicherungWirksam ⟨2003, 1, 1⟩ = some false ∧ kurssicherungZulaessig ⟨2026, 1, 1⟩ false = .nein ∧
    kurssicherungZulaessig ⟨2026, 1, 1⟩ true = .offen ∧ kurssicherungZulaessig ⟨2003, 1, 1⟩ false = .nein ∧
    kurssicherungZulaessig ⟨2002, 12, 31⟩ false = .offen ∧ kurssicherungZulaessig ⟨2027, 12, 31⟩ false = .nein ∧
    kurssicherungZulaessig ⟨2028, 1, 1⟩ false = .offen ∧ aufrechnungWirksam true true = .nein ∧
    aufrechnungWirksam true false = .offen ∧ aufrechnungWirksam false true = .offen ∧
    beitrittsvertraegeEnden true = .ja ∧ beitrittsvertraegeEnden false = .offen ∧
    geltendMachen .kurator = true ∧ geltendMachen .anwartschaftsberechtigter = false ∧
    geltendMachen .arbeitgeber = false ∧ anhoerenPflicht true = .ja ∧ anhoerenPflicht false = .offen ∧
    giltAlsAngemeldet true = .ja ∧ giltAlsAngemeldet false = .offen ∧ einsichtPflicht true = .ja ∧
    einsichtPflicht false = .offen := by decide

example :
    verteilungCent 6000 10000 5000 = some 3000 ∧ ausfallCent 6000 10000 5000 = some 3000 ∧
    verteilungCent 6000 10000 10000 = some 6000 ∧ verteilungCent 6000 10000 20000 = some 6000 ∧
    ausfallCent 6000 10000 10000 = some 0 ∧ verteilungCent 1 3 2 = some 0 ∧ verteilungCent 2 3 2 = some 1 ∧
    verteilungCent 5 0 2 = none ∧ verteilungCent 11 10 2 = none ∧ verteilungCent 10 10 2 = some 2 ∧
    ausfallCent 11 10 2 = none := by decide

example :
    zuruecklegungWirksam true true = .offen ∧ zuruecklegungWirksam false true = .nein ∧
    zuruecklegungWirksam true false = .nein ∧
    einbeziehungZulaessig true .neuerBeitrittsvertrag = .nein ∧
    einbeziehungZulaessig true .neuerBerechtigterImAltenVertrag = .ja ∧
    einbeziehungZulaessig false .neuerBeitrittsvertrag = .offen ∧
    vorlaeufigeVerwaltungAnzuordnen .konkursantrag false true = .ja ∧
    vorlaeufigeVerwaltungAnzuordnen .konzessionWeg false false = .offen ∧
    vorlaeufigeVerwaltungAnzuordnen .zuruecklegung true true = .nein ∧
    vorlaeufigeVerwaltungAnzuordnen .aufloesungBewilligt false true = .ja ∧
    vorlaeufigeVerwaltungAnzuordnen .sonstiger false true = .nein ∧
    depotbankGeeignet true false = true ∧ depotbankGeeignet false true = true ∧
    depotbankGeeignet false false = false ∧ depotbankBewilligung .nein = .nein ∧
    depotbankBewilligung .ja = .offen ∧ depotbankBewilligung .offen = .offen ∧
    depotbankHandelnDarf false = .nein ∧ depotbankHandelnDarf true = .offen ∧
    depotbankHaftet true true = .ja ∧ depotbankHaftet false true = .nein ∧
    depotbankHaftet true false = .nein := by decide

/-- Die Summe von einem Cent ist zulässig. -/
example :
    verteilungCent 1 1 1 = some 1 := by decide

end AustrianLawLean.BMSVG.KassenInsolvenz34
