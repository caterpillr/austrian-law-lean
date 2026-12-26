import AustrianLawLean.ArbVG.Mitwirkung

/-!
# Auskunft, Beratung und Information des Betriebsrats (§§ 91, 92, 98, 99, 101, 108, 109 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 91 (`NOR12097063`),
§ 92 (`NOR12097064`), § 98 (`NOR12097071`), § 99 (`NOR40143021`), § 101 (`NOR12097075`), § 108 (`NOR40275623`), § 109 (`NOR40123100`).

Ergänzt `ArbVG.Mitwirkung` (Beratungsabstand, Einstellung, Versetzung, Jahresabschluss, Betriebsänderung).
Übergang (§ 272 Abs 41 ArbVG): § 108 Abs 5 in der Fassung BGBl. I Nr. 6/2026 gilt ab dem Tag nach der Kundmachung dieses Gesetzes (2026); gerechnet ist
die geltende Fassung.

Zitate:
* **§ 91 Abs 1 ArbVG:** „Der Betriebsinhaber ist verpflichtet, dem Betriebsrat über alle Angelegenheiten, welche die wirtschaftlichen, sozialen, gesundheitlichen oder kulturellen Interessen der Arbeitnehmer des Betriebes berühren, Auskunft zu erteilen.“
* **§ 101 Satz 5 ArbVG:** „Das Gericht hat die Zustimmung zu erteilen, wenn die Versetzung sachlich gerechtfertigt ist.“
* **§ 108 Abs 3 Satz 2 ArbVG:** „Geschieht dies nicht innerhalb von sechs Monaten nach dem Ende des Geschäftsjahres, so ist dem Betriebsrat durch Vorlage eines Zwischenabschlusses oder anderer geeigneter Unterlagen vorläufig Aufschluß über die wirtschaftliche und finanzielle Lage des Betriebes zu geben.“
* **§ 109 Abs 3 Satz 4 ArbVG:** „Bei der Entscheidung der Schlichtungsstelle ist eine allfällige verspätete oder mangelhafte Information des Betriebsrates (Abs. 1) bei der Festsetzung der Maßnahmen zugunsten der Arbeitnehmer in der Weise zu berücksichtigen, daß Nachteile, die die Arbeitnehmer durch die verspätete oder mangelhafte Information erleiden, zusätzlich abzugelten sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage; die Rechtssätze zu §§ 101 und 109 stehen im Kopf von `Mitwirkung`. Dieses Modul stützt keinen Satz auf eine Entscheidung.

## Befunde

* **Auskunft (`arbvg_auskunft_beispiele`):** Berührt eine Angelegenheit eines der vier Interessen, ist Auskunft zu geben.
* **Einsicht in Einzeldaten (`arbvg_einsicht_beispiele`):** Ohne unbeschränktes Einsichtsrecht nur mit Zustimmung des Arbeitnehmers.
* **Information bei Betriebsänderung (`arbvg_information_beispiele`):** Bei der meldepflichtigen Auflösung schriftlich nach Z 1 bis 4; Z 5 gehört zum Inhalt, braucht aber keine Schriftform.
* **Fristen (`arbvg_abschluss_fristen`):** Wo der Jahresabschluss zu übermitteln ist, einen Monat nach der Erstellung; vorläufiger Aufschluss, wenn er sechs
  Monate nach Geschäftsjahresende noch fehlt.
* **Umstellung (`arbvg_umstellung_beispiele`):** Bei Übergang oder Zusammenschluss ist ohne Verlangen zu informieren.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* §§ 92 Abs 2 und 108 Abs 2: „Betriebsänderungen oder ähnlich wichtige Angelegenheiten, die erhebliche Auswirkung … haben“ kann die Auswirkung von beiden
  oder nur von den ähnlich wichtigen verlangen (`wichtigMitAuswirkung`).

**Annahmen:** „Spätestens einen Monat nach der Erstellung“ und „innerhalb von sechs Monaten“ werden mit §§ 32, 33 AVG (§ 169 ArbVG) gerechnet. Ob eine Angelegenheit die Interessen berührt oder erhebliche Auswirkungen hat, ist eine Wertung.

## Nicht modelliert

* Inhalt und Form der Beratung, die sinngemäße Anwendung der §§ 89 bis 92b bei Überlassung, Anregungs- und Vorschlagsrechte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 98, 99, 101, 108, 109 ArbVG | `arbvg_auskunft_beispiele`, `arbvg_einsicht_beispiele`, `arbvg_information_beispiele`, `arbvg_abschluss_fristen`

namespace AustrianLawLean.ArbVG.Informationsrechte91

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Mitwirkung

/-! ## § 91 -/

/-- **§ 91 Abs 1:** Besteht die Auskunftspflicht über die Angelegenheit? Sie berührt wirtschaftliche, soziale, gesundheitliche oder kulturelle
Interessen der Arbeitnehmer.
@key p91/abs1 -/
def auskunftGeschuldet (wirtschaftlich sozial gesundheitlich kulturell : Wertung) : Wertung :=
  oder wirtschaftlich (oder sozial (oder gesundheitlich kulturell))

/-- Offene Datenpflichten nach § 91 Abs 2 Satz 1 und 2. -/
inductive DatenPflicht where
  /-- Mitteilen, welche Datenarten automationsunterstützt aufgezeichnet werden und welche Verarbeitungen und Übermittlungen vorgesehen sind. -/
  | mitteilung
  /-- Auf Verlangen die Überprüfung der Grundlagen ermöglichen. -/
  | ueberpruefung
  deriving DecidableEq, Repr

/-- **§ 91 Abs 2 Satz 1 und 2:** Was schuldet der Betriebsinhaber noch zu den Datenarten?
@key p91/abs2/satz1
@key p91/abs2/satz2 -/
def offeneDatenPflichten (mitgeteilt verlangtUeberpruefung ermoeglicht : Bool) : List DatenPflicht :=
  (if mitgeteilt then [] else [.mitteilung]) ++ (if verlangtUeberpruefung && !ermoeglicht then [.ueberpruefung] else [])

/-- **§ 91 Abs 2 Satz 3:** Darf der Betriebsrat in die Daten eines einzelnen Arbeitnehmers Einsicht nehmen? Ohne unbeschränktes Einsichtsrecht (etwa
aus § 89) nur mit Zustimmung des Arbeitnehmers.
@key p91/abs2/satz3 -/
def einsichtEinzeldaten (unbeschraenktesEinsichtsrecht : Wertung) (zugestimmt : Bool) : Wertung :=
  oder unbeschraenktesEinsichtsrecht (ofBool zugestimmt)

/-- **§ 91 Abs 3:** Sind Prüfbericht (oder Kurzfassung) und Rechenschaftsbericht noch zu übermitteln? Nur bei einer Betriebsvereinbarung nach § 97 Abs 1
Z 18a, nach dem Einlangen von der Pensionskasse.
@key p91/abs3 -/
def pensionskassenBerichtSchuldig (bvNachZ18a eingelangt uebermittelt : Bool) : Bool := bvNachZ18a && eingelangt && !uebermittelt

/-! ## § 92 -/

/-- **§ 92 Abs 1 Satz 2:** Sind die Beratungsunterlagen auszuhändigen? Auf Verlangen die zur Beratung erforderlichen.
@key p92/abs1/satz2 -/
def beratungsunterlagen (verlangt : Bool) (zurBeratungErforderlich : Wertung) : Wertung := und (ofBool verlangt) zurBeratungErforderlich

/-- **§ 92 Abs 1 Satz 1 (Information):** Ist bei einer Beratung über diese Angelegenheit zu informieren? Ja, wenn sie wichtig ist, bei jeder Beratung,
ob fällig oder zusätzlich abgehalten. Wann die nächste Beratung spätestens stattzufinden hat, rechnet `Mitwirkung.beratungSpaetestensAm`.
@key p92/abs1/satz1 -/
def informationBeiBeratung (angelegenheitWichtig : Wertung) : Wertung := angelegenheitWichtig

/-- Betriebsänderungen oder ähnlich wichtige Angelegenheiten mit erheblicher Auswirkung (§§ 92 Abs 2, 108 Abs 2): Der Relativsatz kann sich auf beide
oder nur auf die ähnlich wichtigen Angelegenheiten beziehen. Weichen die Lesarten ab, `offen`. -/
def wichtigMitAuswirkung (betriebsaenderung aehnlichWichtig erheblicheAuswirkung : Wertung) : Wertung :=
  let aufBeide := und (oder betriebsaenderung aehnlichWichtig) erheblicheAuswirkung
  let nurAufAehnliche := oder betriebsaenderung (und aehnlichWichtig erheblicheAuswirkung)
  if aufBeide = nurAufAehnliche then aufBeide else offen

/-- **§ 92 Abs 2 Satz 1:** Dürfen Betriebsrat oder Betriebsinhaber ihre Körperschaft um einen Vertreter ersuchen? Nur, wenn über Betriebsänderungen oder
ähnlich wichtige Angelegenheiten mit erheblicher Auswirkung beraten werden soll (beide Lesarten, `wichtigMitAuswirkung`).
@key p92/abs2/satz1 -/
def vertreterErsuchen (betriebsaenderung aehnlichWichtig erheblicheAuswirkung : Wertung) : Wertung :=
  wichtigMitAuswirkung betriebsaenderung aehnlichWichtig erheblicheAuswirkung

/-- **§ 92 Abs 2 Satz 2:** Ist die Mitteilung an den anderen Teil noch offen, damit er seine Vertretung beiziehen kann? Bei einer Beratung nach Satz 1
(`beratungNachSatz1`, das Ergebnis von `vertreterErsuchen`), gleich ob man selbst einen Vertreter beiziehen will.
@key p92/abs2/satz2 -/
def mitteilungFuerBeiziehungOffen (beratungNachSatz1 : Wertung) (rechtzeitigMitgeteilt : Wertung) : Wertung :=
  und beratungNachSatz1 (nicht rechtzeitigMitgeteilt)

/-! ## § 98 -/

/-- **§ 98:** Ist die Unterrichtung über Personalbedarf und in Aussicht genommene personelle Maßnahmen ordnungsgemäß? Sie muss erfolgen, und zwar
rechtzeitig.
@key p98/t1 -/
def personalplanungUnterrichtet (unterrichtet : Bool) (rechtzeitig : Wertung) : Wertung := und (ofBool unterrichtet) rechtzeitig

/-! ## § 99 -/

/-- **§ 99 Abs 2:** Ist der Betriebsrat der Gruppe über die Aufnahmen zu informieren? Sobald Zahl, geplante Verwendung und Arbeitsplätze bekannt sind.
@key p99/abs2
@nicht-modelliert p99/abs1: Vorschlagsrecht des Betriebsrats zur Ausschreibung ohne Pflicht oder Rechtsfolge für den Betriebsinhaber. -/
def einstellungInformationFaellig (zahlBekannt verwendungBekannt arbeitsplaetzeBekannt : Bool) : Bool :=
  zahlBekannt && verwendungBekannt && arbeitsplaetzeBekannt

/-- Angaben der Mitteilung über die erfolgte Einstellung (§ 99 Abs 4 Satz 2). -/
inductive EinstellungsAngabe where
  | verwendung
  | einstufung
  | lohnOderGehalt
  | probezeit
  | befristung
  deriving DecidableEq, Repr

/-- **§ 99 Abs 4 Satz 2:** Welche Angaben fehlen? Probezeit und Befristung nur, wenn sie vereinbart sind.
@key p99/abs4/satz2 -/
def fehlendeAngaben (probezeitVereinbart befristet : Bool) (enthalten : List EinstellungsAngabe) : List EinstellungsAngabe :=
  (([.verwendung, .einstufung, .lohnOderGehalt] : List EinstellungsAngabe) ++ (if probezeitVereinbart then [EinstellungsAngabe.probezeit] else []) ++
    (if befristet then [EinstellungsAngabe.befristung] else [])).filter (fun a => !enthalten.contains a)

/-- Offene Pflichten bei Überlassung (§ 99 Abs 5). -/
inductive UeberlassungsPflicht where
  /-- Information vor der Aufnahme. -/
  | vorabInformation
  /-- Beratung auf Verlangen. -/
  | beratung
  /-- Unverzügliche Verständigung von der Aufnahme. -/
  | verstaendigung
  /-- Auf Verlangen die Vereinbarungen über Arbeitseinsatz und Vergütung mitteilen. -/
  | vereinbarungen
  deriving DecidableEq, Repr

/-- Stand einer Überlassung. -/
structure Ueberlassung where
  vorabInformiert : Bool
  beratungVerlangt : Bool
  beraten : Bool
  aufgenommen : Bool
  verstaendigt : Bool
  vereinbarungenVerlangt : Bool
  vereinbarungenMitgeteilt : Bool

/-- **§ 99 Abs 5 Satz 1 bis 3:** Was steht bei überlassenen Arbeitskräften noch aus? Die Vorabinformation vor der Aufnahme kann nachher nicht mehr
rechtzeitig erfüllt werden, sie bleibt offen.
@key p99/abs5/satz1
@key p99/abs5/satz2
@key p99/abs5/satz3
@nicht-modelliert p99/abs5/satz4: Verweis, die §§ 89 bis 92b sinngemäß anzuwenden; welche Befugnisse welche Anpassung brauchen, sagt der Satz nicht. -/
def offenBeiUeberlassung (u : Ueberlassung) : List UeberlassungsPflicht :=
  (if u.vorabInformiert then [] else [.vorabInformation]) ++
  (if u.beratungVerlangt && !u.beraten then [.beratung] else []) ++
  (if u.aufgenommen && !u.verstaendigt then [.verstaendigung] else []) ++
  (if u.vereinbarungenVerlangt && !u.vereinbarungenMitgeteilt then [.vereinbarungen] else [])

/-! ## § 101 -/

/-- **§ 101 Satz 1 und 2:** Ist die Einreihung mitzuteilen (und auf Verlangen zu beraten)? Eine dauernde Einreihung ist mitzuteilen, die Beratung nur auf
Verlangen.
@key p101/t1/satz1
@key p101/t1/satz2 -/
def versetzungMitteilen (v : MwVersetzung) (beratungVerlangt : Bool) : Bool × Bool :=
  (dauerndeEinreihung v, dauerndeEinreihung v && beratungVerlangt)

/-- **§ 101 Satz 4 und 5:** Ersetzt das Gericht die verweigerte Zustimmung? Es hat sie zu erteilen, wenn die Versetzung sachlich gerechtfertigt ist.
Ist keine Zustimmung nötig oder hat der Betriebsrat zugestimmt, ist nichts zu ersetzen (`none`).
@key p101/t1/satz3
@key p101/t1/satz4
@key p101/t1/satz5 -/
def gerichtErsetztZustimmung (v : MwVersetzung) (betriebsratVerweigert : Bool) (sachlichGerechtfertigt : Wertung) : Option Wertung :=
  if !betriebsratVerweigert then none
  else match zustimmungErforderlich101 v with
    | nein => none
    | _ => some sachlichGerechtfertigt

/-! ## § 108 -/

/-- Offene Pflichten nach § 108 Abs 1. -/
inductive WirtschaftsPflicht where
  /-- Information über die wirtschaftliche Lage. -/
  | information
  /-- Beratung auf Verlangen. -/
  | beratung
  /-- Unterlagen auf Verlangen. -/
  | unterlagen
  /-- Unverzügliche Kenntnis von der Anzeige nach § 45a AMFG. -/
  | anzeigeAmfg
  deriving DecidableEq, Repr

/-- Stand der wirtschaftlichen Information. -/
structure Wirtschaftsstand where
  informiert : Bool
  beratungVerlangt : Bool
  beraten : Bool
  unterlagenVerlangt : Bool
  unterlagenUebergeben : Bool
  anzeigeErstattet : Bool
  anzeigeMitgeteilt : Bool

/-- **§ 108 Abs 1 Satz 1, 3 und 4:** Was steht noch aus?
@key p108/abs1/satz1
@key p108/abs1/satz3
@key p108/abs1/satz4
@nicht-modelliert p108/abs1/satz2: Anregungs- und Vorschlagsrecht des Betriebsrats mit Zielbestimmung, ohne Pflicht des Betriebsinhabers. -/
def offenWirtschaftsinfo (s : Wirtschaftsstand) : List WirtschaftsPflicht :=
  (if s.informiert then [] else [.information]) ++
  (if s.beratungVerlangt && !s.beraten then [.beratung] else []) ++
  (if s.unterlagenVerlangt && !s.unterlagenUebergeben then [.unterlagen] else []) ++
  (if s.anzeigeErstattet && !s.anzeigeMitgeteilt then [.anzeigeAmfg] else [])

/-- **§ 108 Abs 2:** Ist im Konzern auf Verlangen Aufschluss zu geben und darüber zu beraten? Nur bei Betriebsänderungen oder ähnlich wichtigen
Angelegenheiten mit erheblicher Auswirkung (beide Lesarten, `wichtigMitAuswirkung`). `nein` heißt: kein Aufschluss nach Abs 2; die Information nach Abs 1
bleibt unberührt.
@key p108/abs2 -/
def verlangterKonzernAufschluss (verlangt : Bool) (betriebsaenderung aehnlichWichtig erheblicheAuswirkung : Wertung) : Wertung :=
  und (ofBool verlangt) (wichtigMitAuswirkung betriebsaenderung aehnlichWichtig erheblicheAuswirkung)

/-- **§ 108 Abs 2a Satz 1 mit Abs 1:** Gelten die Pflichten bei Übergang, rechtlicher Verselbständigung, Zusammenschluss oder Aufnahme? Zu informieren
ist ohne Verlangen, beraten wird auf Verlangen (erster Wert Information, zweiter Beratung). Den Aufschluss im Konzern rechnet `verlangterKonzernAufschluss`.
@key p108/abs2a/satz1 -/
def pflichtenBeiUmstellung (umstellungGeplant beratungVerlangt : Bool) : Bool × Bool :=
  (umstellungGeplant, umstellungGeplant && beratungVerlangt)

/-- Inhalte der Information nach § 108 Abs 2a. -/
inductive Umstellungsinhalt where
  | grund
  | folgen
  | massnahmen
  deriving DecidableEq, Repr

/-- **§ 108 Abs 2a Satz 3 und Z 1 bis 3:** Was fehlt an der Information über Übergang, Verselbständigung, Zusammenschluss oder Aufnahme? Grund, Folgen
und in Aussicht genommene Maßnahmen.
@key p108/abs2a/satz3
@key p108/abs2a/z1
@key p108/abs2a/z2
@key p108/abs2a/z3 -/
def fehltAnUmstellungsinfo (enthalten : List Umstellungsinhalt) : List Umstellungsinhalt :=
  [.grund, .folgen, .massnahmen].filter (fun i => !enthalten.contains i)

/-- **§ 108 Abs 2a Satz 2 (erster Halbsatz):** Ist die Information rechtzeitig und geeignet? Zeitpunkt, Weise und Inhalt müssen dem Zweck angemessen sein
und dem Betriebsrat eingehende Bewertung und Stellungnahme ermöglichen. Die Beratung ist eine eigene Pflicht (`umstellungsBeratungOffen`).
@key p108/abs2a/satz2 -/
def umstellungsinfoGeeignet (angemessen bewertungUndStellungnahmeMoeglich : Wertung) : Wertung :=
  und angemessen bewertungUndStellungnahmeMoeglich

/-- **§ 108 Abs 2a Satz 2 (zweiter Halbsatz):** Ist die verlangte Beratung über die geplante Maßnahme noch offen? -/
def umstellungsBeratungOffen (verlangt beraten : Bool) : Bool := verlangt && !beraten

/-- **§ 108 Abs 3 Satz 1:** Letzter Tag für die Abschrift des Jahresabschlusses: ein Monat nach der Erstellung. `none`: nach Betriebsart und
Beschäftigtenzahl (`Mitwirkung.jahresabschlussUebermitteln`) nicht zu übermitteln.
@key p108/abs3/satz1 -/
def abschlussAbschriftBis (k : AVG.Fristen.Kalender) (art : BetriebsartAbschluss) (dauernd : Nat) (erstellt : Datum) : Option Datum :=
  if jahresabschlussUebermitteln art dauernd then some (Datum.ofTag (AVG.Fristen.fristEndeMonate k erstellt 1)) else none

/-- **§ 108 Abs 3 Satz 2:** Ist vorläufig durch Zwischenabschluss oder andere Unterlagen Aufschluss zu geben? Nur, wo der Jahresabschluss nach Satz 1 zu
übermitteln ist, und wenn die Abschrift sechs Monate nach dem Ende des Geschäftsjahres nicht übermittelt ist.
@key p108/abs3/satz2 -/
def vorlaeufigerAufschlussSchuldig (k : AVG.Fristen.Kalender) (art : BetriebsartAbschluss) (dauernd : Nat) (geschaeftsjahresende : Datum)
    (uebermittelt : Option Datum) (heute : Datum) : Bool :=
  let bis := Datum.ofTag (AVG.Fristen.fristEndeMonate k geschaeftsjahresende 6)
  jahresabschlussUebermitteln art dauernd && bis.lt heute && (match uebermittelt with
    | none => true
    | some u => bis.lt u)

/-- **§ 108 Abs 3 Satz 3:** Stehen erforderliche Erläuterungen und Aufklärungen noch aus?
@key p108/abs3/satz3 -/
def erlaeuterungenOffen (erforderlich gegeben : Wertung) : Wertung := und erforderlich (nicht gegeben)

/-- **§ 108 Abs 4:** Letzter Tag für den Konzernabschluss samt Erläuterungen: ein Monat nach der Erstellung, wenn nach §§ 244 ff. UGB einer zu erstellen
ist; sonst `none`.
@key p108/abs4 -/
def konzernabschlussBis (k : AVG.Fristen.Kalender) (zuErstellen : Bool) (erstellt : Datum) : Option Datum :=
  if zuErstellen then some (Datum.ofTag (AVG.Fristen.fristEndeMonate k erstellt 1)) else none

/-- **§ 108 Abs 5:** Was schuldet, wer nach § 243b oder § 267a UGB berichtspflichtig ist? Unterrichten und beraten, und die schriftliche Stellungnahme des
Betriebsrats auch dem Aufsichtsrat vorlegen; `true` heißt: offen.
@key p108/abs5/satz1
@key p108/abs5/satz2 -/
def nachhaltigkeitOffen (berichtspflichtig unterrichtetUndBeraten schriftlicheStellungnahme vorgelegt : Bool) : Bool × Bool :=
  (berichtspflichtig && !unterrichtetUndBeraten, berichtspflichtig && schriftlicheStellungnahme && !vorgelegt)

/-! ## § 109 -/

/-- Inhalte der Information bei meldepflichtiger Auflösung (§ 109 Abs 1a Z 1 bis 5). -/
inductive Aufloesungsinhalt where
  | gruende
  | betroffene
  | regelmaessigBeschaeftigte
  | zeitraum
  | begleitmassnahmen
  deriving DecidableEq, Repr

/-- **§ 109 Abs 1a Satz 1, Z 1 bis 5 und Schlussteil Satz 1:** Was fehlt? Z 1 bis 4 müssen schriftlich vorliegen (fehlt die Schriftform, gelten sie als
fehlend), Z 5 nur, wenn Begleitmaßnahmen geplant sind.
@key p109/abs1a/satz1
@key p109/abs1a/z1
@key p109/abs1a/z2
@key p109/abs1a/z3
@key p109/abs1a/z4
@key p109/abs1a/z5
@key p109/abs1a/s1/satz1 -/
def fehltBeiMeldepflichtig (begleitmassnahmenGeplant : Bool) (schriftlich : List Aufloesungsinhalt) (muendlich : List Aufloesungsinhalt) :
    List Aufloesungsinhalt :=
  (([.gruende, .betroffene, .regelmaessigBeschaeftigte, .zeitraum] : List Aufloesungsinhalt) ++ (if begleitmassnahmenGeplant then [Aufloesungsinhalt.begleitmassnahmen] else [])).filter
    (fun i => !(schriftlich.contains i || (i == Aufloesungsinhalt.begleitmassnahmen && muendlich.contains i)))

/-- **§ 109 Abs 1a Schlussteil Satz 2:** Trifft die Informations- und Beratungspflicht den Betriebsinhaber auch, wenn ein herrschendes Unternehmen die
Maßnahme veranlasst? Ja; die Veranlassung ändert nichts am Ergebnis.
@key p109/abs1a/s1/satz2 -/
def pflichtBeiVeranlassung (geplant : Bool) (vorhaben : AenderungVorhaben) (_vomHerrschendenUnternehmen : Bool) : Wertung :=
  und (ofBool geplant) (betriebsaenderung vorhaben)

/-- **§ 109 Abs 1a Schlussteil Satz 3:** Darf der Betriebsrat diese Person der Beratung nach diesem Satz beiziehen? Ja für Sachverständige in der
Beratung über eine geplante Änderung; sonst sagt der Satz nichts (`offen`). Die Beiziehung der Interessenvertretung nach § 92 Abs 2 bleibt daneben.
@key p109/abs1a/s1/satz3 -/
def sachverstaendigeBeiziehbar (inBeratungUeberAenderung sachverstaendig : Bool) : Wertung :=
  if inBeratungUeberAenderung && sachverstaendig then ja else offen

/-- **§ 109 Abs 3 Satz 4** (die Schlichtungsstelle nach § 109 Abs 3 Satz 3 rechnet `Betriebsvereinbarung97.schlichtungsstelleEntscheidet`): Sind Nachteile zusätzlich abzugelten? Nur, soweit die Information verspätet oder mangelhaft war und die Arbeitnehmer gerade
dadurch Nachteile erleiden.
@key p109/abs3/satz4
@nicht-modelliert p109/abs2: Vorschlagsrecht des Betriebsrats mit Bedachtnahme auf wirtschaftliche Notwendigkeiten, ohne Rechtsfolge.
@nicht-modelliert p109/abs3/satz2: Soll-Vorschrift zum Inhalt der Betriebsvereinbarung (ältere Arbeitnehmer) ohne genannte Rechtsfolge. -/
def zusatzAbgeltung (verspaetetOderMangelhaft nachteileDadurch : Wertung) : Wertung := und verspaetetOderMangelhaft nachteileDadurch

/-! ## Beispiele -/

theorem arbvg_auskunft_beispiele :
    auskunftGeschuldet ja nein nein nein = ja ∧ auskunftGeschuldet nein ja nein nein = ja ∧ auskunftGeschuldet nein nein ja nein = ja ∧
    auskunftGeschuldet nein nein nein ja = ja ∧ auskunftGeschuldet nein nein nein nein = nein ∧ auskunftGeschuldet offen nein nein nein = offen ∧
    offeneDatenPflichten false false false = [.mitteilung] ∧ offeneDatenPflichten true true false = [.ueberpruefung] ∧
    offeneDatenPflichten true true true = [] ∧ offeneDatenPflichten true false false = [] ∧
    pensionskassenBerichtSchuldig true true false = true ∧ pensionskassenBerichtSchuldig false true false = false ∧
    pensionskassenBerichtSchuldig true false false = false ∧ pensionskassenBerichtSchuldig true true true = false := by
  decide

theorem arbvg_einsicht_beispiele :
    einsichtEinzeldaten nein false = nein ∧ einsichtEinzeldaten nein true = ja ∧ einsichtEinzeldaten ja false = ja ∧
    einsichtEinzeldaten offen false = offen := by
  decide

theorem arbvg_beratung92_beispiele :
    beratungsunterlagen true ja = ja ∧ beratungsunterlagen false ja = nein ∧ beratungsunterlagen true nein = nein ∧
    informationBeiBeratung ja = ja ∧ informationBeiBeratung nein = nein ∧ informationBeiBeratung offen = offen ∧
    vertreterErsuchen ja nein ja = ja ∧ vertreterErsuchen nein ja ja = ja ∧ vertreterErsuchen nein nein ja = nein ∧
    vertreterErsuchen ja nein nein = offen ∧ vertreterErsuchen nein ja nein = nein ∧ vertreterErsuchen nein nein nein = nein ∧
    mitteilungFuerBeiziehungOffen ja nein = ja ∧ mitteilungFuerBeiziehungOffen ja ja = nein ∧ mitteilungFuerBeiziehungOffen nein nein = nein ∧
    mitteilungFuerBeiziehungOffen offen nein = offen := by
  decide

theorem arbvg_einstellung_beispiele :
    personalplanungUnterrichtet true ja = ja ∧ personalplanungUnterrichtet true nein = nein ∧ personalplanungUnterrichtet false ja = nein ∧
    personalplanungUnterrichtet true offen = offen ∧
    einstellungInformationFaellig true true true = true ∧ einstellungInformationFaellig false true true = false ∧
    einstellungInformationFaellig true false true = false ∧ einstellungInformationFaellig true true false = false ∧
    fehlendeAngaben false false [.verwendung, .einstufung, .lohnOderGehalt] = [] ∧
    fehlendeAngaben true true [.verwendung, .einstufung, .lohnOderGehalt] = [.probezeit, .befristung] ∧
    fehlendeAngaben false false [] = [.verwendung, .einstufung, .lohnOderGehalt] ∧
    offenBeiUeberlassung
      { vorabInformiert := false, beratungVerlangt := true, beraten := false, aufgenommen := true, verstaendigt := false,
        vereinbarungenVerlangt := true, vereinbarungenMitgeteilt := false } = [.vorabInformation, .beratung, .verstaendigung, .vereinbarungen] ∧
    offenBeiUeberlassung
      { vorabInformiert := true, beratungVerlangt := true, beraten := true, aufgenommen := true, verstaendigt := true,
        vereinbarungenVerlangt := true, vereinbarungenMitgeteilt := true } = [] ∧
    offenBeiUeberlassung
      { vorabInformiert := true, beratungVerlangt := false, beraten := false, aufgenommen := false, verstaendigt := false,
        vereinbarungenVerlangt := false, vereinbarungenMitgeteilt := false } = [] := by
  decide

/-- Verschlechternde unbefristete Versetzung. -/
def schlechterePosition : MwVersetzung := { voraussichtlicheWochen := none, verschlechterung := ja }

theorem arbvg_versetzung_beispiele :
    versetzungMitteilen schlechterePosition true = (true, true) ∧ versetzungMitteilen schlechterePosition false = (true, false) ∧
    versetzungMitteilen { schlechterePosition with voraussichtlicheWochen := some 12 } true = (false, false) ∧
    gerichtErsetztZustimmung schlechterePosition true ja = some ja ∧ gerichtErsetztZustimmung schlechterePosition true nein = some nein ∧
    gerichtErsetztZustimmung schlechterePosition false ja = none ∧
    gerichtErsetztZustimmung { schlechterePosition with verschlechterung := nein } true ja = none ∧
    gerichtErsetztZustimmung { schlechterePosition with verschlechterung := offen } true ja = some ja := by
  decide

theorem arbvg_wirtschaft_beispiele :
    offenWirtschaftsinfo
      { informiert := false, beratungVerlangt := true, beraten := false, unterlagenVerlangt := true,
        unterlagenUebergeben := false, anzeigeErstattet := true, anzeigeMitgeteilt := false } =
      [.information, .beratung, .unterlagen, .anzeigeAmfg] ∧
    offenWirtschaftsinfo
      { informiert := true, beratungVerlangt := true, beraten := true, unterlagenVerlangt := true,
        unterlagenUebergeben := true, anzeigeErstattet := true, anzeigeMitgeteilt := true } = [] ∧
    offenWirtschaftsinfo
      { informiert := true, beratungVerlangt := false, beraten := false, unterlagenVerlangt := false,
        unterlagenUebergeben := false, anzeigeErstattet := false, anzeigeMitgeteilt := false } = [] ∧
    verlangterKonzernAufschluss true ja nein ja = ja ∧ verlangterKonzernAufschluss true nein ja ja = ja ∧
    verlangterKonzernAufschluss false ja nein ja = nein ∧ verlangterKonzernAufschluss true nein nein ja = nein ∧
    verlangterKonzernAufschluss true ja nein nein = offen ∧ verlangterKonzernAufschluss true nein ja nein = nein ∧
    nachhaltigkeitOffen true false true false = (true, true) ∧ nachhaltigkeitOffen true true true true = (false, false) ∧
    nachhaltigkeitOffen true true false false = (false, false) ∧ nachhaltigkeitOffen false false true false = (false, false) := by
  decide

theorem arbvg_umstellung_beispiele :
    fehltAnUmstellungsinfo [] = [.grund, .folgen, .massnahmen] ∧ fehltAnUmstellungsinfo [.grund, .folgen, .massnahmen] = [] ∧
    fehltAnUmstellungsinfo [.grund] = [.folgen, .massnahmen] ∧
    umstellungsinfoGeeignet ja ja = ja ∧ umstellungsinfoGeeignet nein ja = nein ∧ umstellungsinfoGeeignet ja nein = nein ∧
    umstellungsinfoGeeignet ja offen = offen ∧
    umstellungsBeratungOffen true false = true ∧ umstellungsBeratungOffen true true = false ∧ umstellungsBeratungOffen false false = false ∧
    pflichtenBeiUmstellung true false = (true, false) ∧ pflichtenBeiUmstellung true true = (true, true) ∧
    pflichtenBeiUmstellung false true = (false, false) := by
  decide

/-- **Satz (Fristen § 108 Abs 3 und 4):** Erstellt am 10. 3. 2026: Abschrift bis 10. 4.; Geschäftsjahresende 31. 3. 2026: am 30. 9. 2026 noch nichts
geschuldet, am 1. 10. ohne Übermittlung schon; nach rechtzeitiger Übermittlung nicht. Ein sonstiger Betrieb mit 10 Arbeitnehmern schuldet nichts. -/
theorem arbvg_abschluss_fristen :
    abschlussAbschriftBis kalender2026 .sonstige 70 ⟨2026, 3, 10⟩ = some ⟨2026, 4, 10⟩ ∧
    abschlussAbschriftBis kalender2026 .sonstige 69 ⟨2026, 3, 10⟩ = none ∧
    konzernabschlussBis kalender2026 true ⟨2026, 3, 10⟩ = some ⟨2026, 4, 10⟩ ∧ konzernabschlussBis kalender2026 false ⟨2026, 3, 10⟩ = none ∧
    vorlaeufigerAufschlussSchuldig kalender2026 .sonstige 100 ⟨2026, 3, 31⟩ none ⟨2026, 9, 30⟩ = false ∧
    vorlaeufigerAufschlussSchuldig kalender2026 .sonstige 100 ⟨2026, 3, 31⟩ none ⟨2026, 10, 1⟩ = true ∧
    vorlaeufigerAufschlussSchuldig kalender2026 .sonstige 10 ⟨2026, 3, 31⟩ none ⟨2026, 10, 1⟩ = false ∧
    vorlaeufigerAufschlussSchuldig kalender2026 .industrieBergbau 10 ⟨2026, 3, 31⟩ none ⟨2026, 10, 1⟩ = true ∧
    vorlaeufigerAufschlussSchuldig kalender2026 .sonstige 100 ⟨2026, 3, 31⟩ (some ⟨2026, 9, 30⟩) ⟨2026, 10, 1⟩ = false ∧
    vorlaeufigerAufschlussSchuldig kalender2026 .sonstige 100 ⟨2026, 3, 31⟩ (some ⟨2026, 10, 1⟩) ⟨2026, 11, 1⟩ = true ∧
    erlaeuterungenOffen ja nein = ja ∧ erlaeuterungenOffen ja ja = nein ∧ erlaeuterungenOffen nein nein = nein ∧
    erlaeuterungenOffen ja offen = offen := by
  decide +kernel

theorem arbvg_information_beispiele :
    fehltBeiMeldepflichtig true [.gruende, .betroffene, .regelmaessigBeschaeftigte, .zeitraum] [.begleitmassnahmen] = [] ∧
    fehltBeiMeldepflichtig true [] [.gruende, .betroffene, .regelmaessigBeschaeftigte, .zeitraum] =
      [.gruende, .betroffene, .regelmaessigBeschaeftigte, .zeitraum, .begleitmassnahmen] ∧
    fehltBeiMeldepflichtig false [.gruende] [.begleitmassnahmen] = [.betroffene, .regelmaessigBeschaeftigte, .zeitraum] ∧
    fehltBeiMeldepflichtig true [.gruende, .betroffene, .regelmaessigBeschaeftigte, .zeitraum, .begleitmassnahmen] [] = [] ∧
    pflichtBeiVeranlassung true verlegung true = ja ∧ pflichtBeiVeranlassung true verlegung false = ja ∧
    pflichtBeiVeranlassung false verlegung true = nein ∧
    sachverstaendigeBeiziehbar true true = ja ∧ sachverstaendigeBeiziehbar false true = offen ∧ sachverstaendigeBeiziehbar true false = offen ∧
    zusatzAbgeltung ja ja = ja ∧ zusatzAbgeltung ja nein = nein ∧ zusatzAbgeltung nein ja = nein ∧ zusatzAbgeltung offen ja = offen := by
  decide

end AustrianLawLean.ArbVG.Informationsrechte91
