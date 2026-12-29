import AustrianLawLean.BgldLBG.Grab
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Gräber, Urnen, Enterdigung und Bestattungsanlagen (StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024, Fassung vom
25. Dezember 2026, CC BY 4.0. § 16 (`LST40000217`), § 21 (`LST40000222`), § 24 (`LST40000225`), § 29 (`LST40000230`), § 30
(`LST40000231`), § 32 (`LST40000233`), § 33 (`LST40014881`), § 35 (`LST40035727`; Vorfassung `LST40014883`), § 38
(`LST40000239`), § 41 (`LST40035729`; Vorfassung `LST40000242`). Frühjahr 2020: COVID-19-Verwaltungsrechtliches
Begleitgesetz (`NOR40222502`, `NOR40222503`).

**§ 21 Abs 1** Satz 2: „Im Falle der Beerdigung hat die Erddeckung mindestens 1,20 m, bei einem Tiefgrab mindestens 1,80 m,
jeweils ohne Grabhügel zu betragen.“ Abs 3 (Auszug): „Außerhalb von Friedhöfen dürfen Leichen nur ausnahmsweise beigesetzt
werden, wenn eine von der Bezirksverwaltungsbehörde bewilligte Begräbnisstätte vorhanden ist. Diese Bewilligung kann nur
erteilt werden, wenn die Pietät gewahrt wird, gesundheitliche Gefährdungen sowie nachteilige optische Auswirkungen auf
Nachbargrundstücke ausgeschlossen sind und öffentliche Interessen nicht entgegenstehen.“

**§ 24 Abs 1** Satz 3 und 4: „Das Vermischen der Aschenreste mehrerer eingeäscherter Leichen ist verboten. Dieses Verbot
gilt nicht bei einer Sammelbestattung nach § 16 Abs. 2.“ Abs 3 (Auszug): „Mit Bewilligung der Gemeinde des Ortes, an dem die
Urne beigesetzt bzw. verwahrt werden soll, können die Aschenreste (Urne) auch außerhalb eines Friedhofes, eines Urnenhaines
oder einer Urnenhalle beigesetzt bzw. verwahrt werden. Diese Bewilligung ist zu erteilen, wenn mit Sicherheit erwartet
werden kann, dass sie nicht missbraucht wird und die beabsichtigte Beisetzungs- bzw. Verwahrungsart nicht gegen Anstand und
gute Sitten verstößt.“ Abs 2: „Die Bestimmungen des Abs. 1 gelten nicht für Aschenreste von Leichenteilen und abgetrennten
menschlichen Körperteilen. Solche Aschenreste dürfen jedoch nicht mit Aschenresten eingeäscherter Leichen vermischt werden.“
Abs 5: „Das Vergraben oder Verstreuen der Asche von Verstorbenen ist nur in dafür genehmigten Bestattungsanlagen zulässig; dabei
sind die Bestimmungen über die Vermischung von Aschenresten bzw. deren Verwahrung in Urnen nicht anzuwenden.“

**§ 29:** Abs 1: „Die Enterdigung einer bereits beigesetzten Leiche zum Zwecke der Umbettung oder Überführung bedarf einer
Bewilligung der für den Friedhof zuständigen Gemeinde, auf welchem die Leiche bestattet ist; ausgenommen hievon sind
behördlich angeordnete Enterdigungen.“ Abs 2 Satz 1: „Die Gemeinde darf die Enterdigung einer Leiche nur bewilligen, wenn
sanitätspolizeiliche Bedenken nicht entgegenstehen.“ **§ 30:** „Enterdigungen dürfen nur von Bestattungsunternehmen
vorgenommen werden. Grabarbeiten bis zum Sarg dürfen durch vom Rechtsträger beauftragte Personen durchgeführt werden.“

**§ 32 Abs 2:** „Die Gemeinde ist zur Errichtung und zum Betrieb eines Friedhofes verpflichtet, wenn für das Gemeindegebiet
nicht bereits durch andere Träger oder durch eine Nachbargemeinde ein Friedhof zur Verfügung gestellt ist, auf dem für die
Bestattung der im Gemeindegebiet Verstorbenen in ausreichendem Maße Vorsorge getroffen ist.“ **§ 33 Abs 6:** Die Übertragung
der Rechtsträgerschaft ist anzuzeigen; erlässt die Behörde „nicht binnen einer Frist von drei Monaten“ einen anderslautenden
Bescheid, gilt die Weiterführung des Betriebs als genehmigt.

**§ 35 Abs 1:** „Bestattungsanlagen sind regelmäßig, längstens jedoch in siebenjährigen Intervallen, von der
Bezirksverwaltungsbehörde auf ihren bewilligungskonformen Betrieb zu überprüfen.“ Die Vorfassung sagte ‚dreijährigen‘.

**§ 38 Abs 3:** „Bei Auflassung eines Friedhofes ist das Gräberverzeichnis samt Übersichtsplan vom Rechtsträger bzw.
deren/dessen Rechtsnachfolger entweder selbst durch mindestens 30 Jahre weiter zu verwahren oder der örtlich zuständigen
Bezirksverwaltungsbehörde zur Verwahrung zu übergeben.“

**§ 30 Abs 2:** „Die Überführung enterdigter Leichen darf nur von Bestattungsunternehmen durchgeführt werden.“ (Gerechnet in
`StmkLBG/Totenbeschau.lean`, `ueberfuehrung`.)

**§ 2 Abs 1 COVID-19-VwBG:** „Die Zeit vom 22. März 2020 bis zum Ablauf des 30. April 2020 wird nicht eingerechnet:“ (Z 2) „in
Entscheidungsfristen mit Ausnahme von verfassungsgesetzlich festgelegten Höchstfristen und“, und im Schlussteil: „Im
Anwendungsbereich der Z 2 verlängert sich die jeweilige Entscheidungsfrist um sechs Wochen, wenn sie jedoch weniger als sechs
Wochen beträgt, nur im Ausmaß der Entscheidungsfrist selbst.“

**§ 41 Abs 1** Satz 1: „In Verfahren nach § 24 Abs. 3 und § 36 Abs. 1 gilt die Genehmigung eines Antrages von Gesetzes wegen
als erteilt, wenn der Bescheid nicht innerhalb der Entscheidungsfrist von drei Monaten erlassen wurde.“ Die Vorfassung
nannte zusätzlich § 40 Abs 4. Abs 2: einmalige angemessene Verlängerung, mitzuteilen vor Ablauf. Abs 3: die Frist beginnt
erst mit Einlangen eines mängelfreien Antrags. Abs 4: jede Partei kann binnen vier Wochen nach Zustellung der Bestätigung
einen Bescheid begehren.

## Geltungsbeginn

Das Gesetz gilt laut § 46 seit 17. September 2010. § 35 in der Fassung mit sieben Jahren und § 41 in der heutigen Fassung
gelten seit 27. Februar 2026 (§ 46a Abs 5); die Vorfassung des § 35 mit drei Jahren galt vom 1. Jänner 2014 bis 26. Februar
2026 (LGBl. Nr. 87/2013). Jede Funktion sagt für Tage davor nichts (`none`); § 33 Abs 6 lautete schon in der
Stammfassung gleich.

## Rechnung (Lesarten)

* Enterdigung aus anderem Zweck als Umbettung oder Überführung (§ 29 Abs 1 nennt nur diese): `nichtGeregelt`.
* § 17 Abs 1 ist nach § 24 Abs 3 und § 29 Abs 2 sinngemäß anzuwenden: Ob der Antrag dem danach maßgeblichen Willen (der
  verstorbenen Person, sonst der Berechtigten) entspricht, ist eine Wertung (`willeGewahrt`); wer berechtigt ist, steht in
  `StmkLBG/Angehoerige.lean`.
* § 21 Abs 3 Satz 3: § 33 Abs 1 bis 4 gilt sinngemäß; ob diese Voraussetzungen erfüllt sind, ist eine Wertung.
* § 21 Abs 3: „kann nur erteilt werden, wenn“ nennt notwendige Bedingungen; sind sie erfüllt, sagt das Modell nur
  `moeglich`.
* § 24 Abs 3: „ist zu erteilen, wenn“: sind beide Bedingungen erfüllt, ist zu erteilen; sonst sagt das Modell nur, dass
  dieser Anspruch nicht besteht. Dass auch ein entgegenstehender Wille den Anspruch ausschließt, ist unsere Lesart der
  sinngemäßen Anwendung des § 17 Abs 1 (Satz 4).
* Frühjahr 2020: Die Frist des § 41 Abs 1 heißt im Gesetz Entscheidungsfrist (§ 2 Abs 1 Z 2 COVID-19-VwBG): Sie läuft
  jedenfalls sechs Wochen länger. Ob die nicht eingerechnete Zeit (22. März bis 30. April) dazukommt und ob die Verlängerung
  an ein von der Behörde nach Abs 2 verlängertes Ende anschließt, ist offen; dazwischen `offen`.
  Die Frist des § 33 Abs 6 nennt das Gesetz nicht Entscheidungsfrist: dort
  `offen` bis zum verlängerten Ende. Das Bescheidbegehren (§ 41 Abs 4) ist im Frühjahr 2020 ebenfalls `offen` bis zum
  spätesten verlängerten Ende (§ 1 Abs 1 oder § 2 Abs 1 Z 1 COVID-19-VwBG).
* § 41 Abs 4: Die vier Wochen sind eine Verfahrensfrist; ein Ende an einem freien Tag rückt nach § 33 Abs 2 AVG auf den
  nächsten Werktag. `begehren` ist der Tag des Einlangens oder, beim Postweg, der Tag der Aufgabe (§ 33 Abs 3 AVG; den
  Unterschied prüft das Modell nicht).
* Fristende (außer § 41 Abs 4): Ob es nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht (`offen` dazwischen,
  `BgldLBG.Grab.nachFristende`).
* § 35: War bei einer letzten Prüfung vor dem 27. Februar 2026 die dreijährige Frist schon vor diesem Tag abgelaufen, sagt
  das Modell `offen` (keine Übergangsregel).
* § 41: Für Anträge zur Aufbahrungshalle (§ 40 Abs 4) vor dem 27. Februar 2026, deren Frist erst danach abläuft, sagt das
  Modell `offen`: § 45 Abs 2 regelt nur den Übergang von 2010.

## Rechtsprechung

Zum Gesetz 2010 keine Entscheidung zu diesen Bestimmungen gefunden: Abfragen am 25. Dezember 2026 bei Vwgh, Lvwg, Vfgh und
Justiz nach ‚Leichenbestattungsgesetz Steiermark‘ und bei Vwgh nach der Norm ‚LeichenbestattungsG Stmk‘.

Zum **Vorgängergesetz 1992** (nicht zur geltenden Fassung ergangen):

* VwGH 14. Mai 2009, 2008/11/0201 (ECLI:AT:VWGH:2009:2008110201.X01), zu § 23 Abs 4 StLBG 1992 (Urne außerhalb eines
  Friedhofs): »Primär ist also der Wille des Verstorbenen zu respektieren, soweit dies mit den bestehenden
  öffentlich-rechtlichen Vorschriften vereinbar ist.« Der Satz steht dort bei der zivilrechtlichen Totenfürsorge: Diese war
  nach dem Erkenntnis nicht Gegenstand des Bewilligungsbescheids und ist im Streit von den ordentlichen Gerichten zu
  entscheiden.
* VwGH 22. April 2008, 2008/11/0025 (ECLI:AT:VWGH:2008:2008110025.X04), zu § 23 Abs 1 und 3 StLBG 1992: Ein Verstreuen der
  Asche über dem Meer war nicht zulässig. Das Gesetz 2010 regelt Vergraben und Verstreuen nun selbst (§ 24 Abs 5).

## Befunde

* **Urne daheim nur mit Bewilligung (`stmk_urne_voraussetzungen`):** Die Gemeinde muss bewilligen, wenn sicher kein Missbrauch
  zu erwarten ist und Anstand und gute Sitten gewahrt bleiben; steht der Wille der verstorbenen Person entgegen, besteht nach
  unserer Lesart kein Anspruch.
* **Von drei auf sieben Jahre (`pruefintervall_verlaengert`):** Seit 27. Februar 2026 muss eine Bestattungsanlage nur mehr
  längstens alle sieben statt alle drei Jahre geprüft werden.
* **Aufbahrungshalle ohne Genehmigungsfiktion (`halle_seit_2026_keine_fiktion`):** Für die Aufbahrungshalle gibt es nach § 40 Abs 4 seit
  27. Februar 2026 kein Genehmigungsverfahren mehr, nur die Anzeige.

## Nicht modelliert

* § 21 Abs 2, 4 und 5 (Totenbeschauschein vor der Beerdigung, Auflassung und Anzeige privater Begräbnisstätten),
  § 24 Abs 1 Satz 1 und 2 (Material, Kennzeichnung), Abs 3 im Übrigen (Auflagen) und Abs 4. §§ 22, 26 bis 28 und 31
  stehen in Teilen in `StmkLBG/Ueberfuehrung.lean`.
* § 32 Abs 1 und 3, § 33 Abs 1 bis 5 (Bewilligungsverfahren), § 34 (Enteignung), § 35 Abs 2 und 3 (Sperre),
  § 38 Abs 1 und 2, § 41 Abs 3 bis 5 im Übrigen. §§ 36, 37, 39 und 40 stehen in Teilen in `StmkLBG/Friedhof.lean`.
* Eine Teilmenge der Asche zum Gedenken, eine Mindestzeit und eine Zahl zur Ruhezeit nennt das Gesetz nicht (Negativbefund;
  § 36 lässt die Friedhofsordnung den Turnus der Wiederbelegung regeln).
* Ein Benützungsrecht an Gräbern mit fester Dauer regelt das StLBG nicht selbst; es verweist auf die Friedhofsordnung (§ 36 Abs 3).
-/

-- Modultabelle: §§ 16, 21, 24, 29, 30, 32, 33, 35, 38, 41 StLBG (Steiermark) | `pruefintervall_verlaengert`, `halle_seit_2026_keine_fiktion`, `erddeckung_grenzen`, `stmk_urne_voraussetzungen`

namespace AustrianLawLean.StmkLBG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldLBG.Grab (nachFristende)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 verlaengertEntscheidung verlaengertAntrag spaeter offenBis
  covidNeubeginn behoerdenfrist)

/-- Inkrafttreten des Gesetzes (§ 46). -/
def inKraft : Datum := ⟨2010, 9, 17⟩

/-- Inkrafttreten der Fassung LGBl. Nr. 87/2013. -/
def inKraft2014 : Datum := ⟨2014, 1, 1⟩

/-- Inkrafttreten der Änderungen durch LGBl. Nr. 19/2026 (§ 46a Abs 5). -/
def inKraft2026 : Datum := ⟨2026, 2, 27⟩

/-- Ergebnis nur für Tage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-! ## § 21: Beerdigung -/

/-- § 21 Abs 1 Satz 2: Erddeckung in Zentimetern ohne Grabhügel. -/
def erddeckungGenuegt (stichtag : Datum) (tiefgrab : Bool) (zentimeter : Nat) : Option Bool :=
  ab inKraft stichtag (decide ((if tiefgrab then 180 else 120) ≤ zentimeter))

/-- Ergebnis eines Antrags auf Bewilligung einer Begräbnisstätte außerhalb eines Friedhofs. -/
inductive Privatstaette where
  | zuVersagen
  /-- Die notwendigen Bedingungen sind erfüllt; die Behörde „kann“ bewilligen. -/
  | moeglich
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 2 und 3: Pietät, keine Gesundheitsgefahr, keine nachteiligen optischen Auswirkungen auf Nachbargrundstücke,
keine entgegenstehenden öffentlichen Interessen; `paragraph33`: die sinngemäß anzuwendenden Voraussetzungen des § 33 Abs 1 bis 4. -/
def privatstaette (stichtag : Datum) (pietaet gefahrAusgeschlossen optikAusgeschlossen interessenFrei paragraph33 : Wertung) :
    Option Privatstaette :=
  ab inKraft stichtag <|
    match Wertung.und (Wertung.und pietaet (Wertung.und gefahrAusgeschlossen (Wertung.und optikAusgeschlossen interessenFrei)))
      paragraph33 with
    | .ja => .moeglich
    | .nein => .zuVersagen
    | .offen => .offen

/-! ## § 24: Aschenreste -/

/-- § 24 Abs 1 Satz 3 und 4, Abs 2 und Abs 5: Dürfen Aschenreste vermischt werden? `sammelbestattung`: § 16 Abs 2;
`vergrabenOderVerstreuen`: in einer dafür genehmigten Bestattungsanlage (Abs 5); `nurLeichenteile`: es sind ausschließlich
Aschenreste von Leichenteilen oder abgetrennten Körperteilen (Abs 2). -/
def vermischenZulaessig (stichtag : Datum) (sammelbestattung vergrabenOderVerstreuen nurLeichenteile : Bool) : Option Bool :=
  ab inKraft stichtag (sammelbestattung || vergrabenOderVerstreuen || nurLeichenteile)

/-- § 24 Abs 5: Vergraben oder Verstreuen der Asche ‚nur in‘ dafür genehmigten Bestattungsanlagen. Ohne Anlage verboten; in
der Anlage ist nur diese Voraussetzung erfüllt (`offen`). -/
def vergrabenVerstreuenZulaessig (stichtag : Datum) (genehmigteAnlage : Bool) : Option Wertung :=
  ab inKraft stichtag (if genehmigteAnlage then .offen else .nein)

/-- Ergebnis eines Antrags, die Urne außerhalb von Friedhof, Urnenhain oder Urnenhalle beizusetzen oder zu verwahren. -/
inductive Urnenantrag where
  | zuErteilen
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 3 Satz 3 und 4: `keinMissbrauch`: mit Sicherheit zu erwarten; `anstandGewahrt`: nicht gegen Anstand und gute Sitten;
`willeGewahrt`: entspricht dem nach § 17 Abs 1 maßgeblichen Willen. -/
def urneAusserhalb (stichtag : Datum) (keinMissbrauch anstandGewahrt willeGewahrt : Wertung) : Option Urnenantrag :=
  ab inKraft stichtag <|
    match Wertung.und keinMissbrauch (Wertung.und anstandGewahrt willeGewahrt) with
    | .ja => .zuErteilen
    | .nein => .keinAnspruch
    | .offen => .offen

/-! ## §§ 29 und 30: Enterdigung -/

/-- Ergebnis zur Enterdigung. -/
inductive Enterdigung where
  /-- Behördlich angeordnet: keine Bewilligung der Gemeinde. -/
  | behoerdlich
  | zuVersagen
  /-- Keine sanitätspolizeilichen Bedenken: die Gemeinde darf bewilligen. -/
  | moeglich
  | offen
  /-- Anderer Zweck als Umbettung oder Überführung. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 29 Abs 1 und 2. `bedenken`: sanitätspolizeiliche Bedenken (Wertung); `willeGewahrt`: entspricht dem nach § 17 Abs 1
maßgeblichen Willen (Abs 2 Satz 2). -/
def enterdigung (stichtag : Datum) (behoerdlich umbettungOderUeberfuehrung : Bool) (bedenken willeGewahrt : Wertung) :
    Option Enterdigung :=
  ab inKraft stichtag <|
    if behoerdlich then .behoerdlich
    else if !umbettungOderUeberfuehrung then .nichtGeregelt
    else match Wertung.und (Wertung.nicht bedenken) willeGewahrt with
      | .ja => .moeglich
      | .nein => .zuVersagen
      | .offen => .offen

/-- § 30 Abs 1: Wer darf enterdigen? `grabarbeitenBisZumSarg`: nur Grabarbeiten, `beauftragt`: vom Rechtsträger beauftragt. -/
def enterdigenDarf (stichtag : Datum) (bestattungsunternehmen grabarbeitenBisZumSarg beauftragt : Bool) : Option Bool :=
  ab inKraft stichtag (bestattungsunternehmen || (grabarbeitenBisZumSarg && beauftragt))

/-! ## § 32 und § 33: Träger und Betrieb -/

/-- § 32 Abs 2: Muss die Gemeinde einen Friedhof errichten und betreiben? `anderweitigAusreichend`: ein anderer Träger oder die
Nachbargemeinde stellt ausreichend einen Friedhof für das Gemeindegebiet zur Verfügung (Wertung). -/
def gemeindeMussFriedhof (stichtag : Datum) (anderweitigAusreichend : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.nicht anderweitigAusreichend)

/-- § 33 Abs 6: Gilt die Weiterführung durch den neuen Rechtsträger als genehmigt? `andersBescheid`: die Behörde hat binnen drei
Monaten ab der Anzeige einen anderslautenden Bescheid erlassen. Frühjahr 2020: bis zum verlängerten Ende `offen`. Anzeigen
vor dem Inkrafttreten: `none`. -/
def uebertragungGenehmigt (stichtag anzeige : Datum) (andersBescheid : Bool) : Option Wertung :=
  ab inKraft anzeige
    (if andersBescheid then .nein else Wertung.nicht (behoerdenfrist anzeige (anzeige.plusMonate 3) stichtag))

/-! ## § 35: Überprüfung -/

/-- § 35 Abs 1: Ist die Prüfung am Tag `naechste` nach der letzten am Tag `letzte` rechtzeitig? Sieben Jahre seit dem
27. Februar 2026, davor drei Jahre. Liegt `naechste` vor `letzte`, sagt das Modell nichts (`none`). -/
def pruefungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt naechste letzte then none else ab inKraft2014 naechste <|
    if Datum.lt naechste inKraft2026 then Wertung.nicht (nachFristende (letzte.plusJahre 3) naechste)
    else if Datum.lt (letzte.plusJahre 3) inKraft2026 && Datum.lt (letzte.plusJahre 3) naechste then .offen
    else Wertung.nicht (nachFristende (letzte.plusJahre 7) naechste)

/-! ## § 38 Abs 3 und § 41: Aufbewahrung und Genehmigungsfiktion -/

/-- § 38 Abs 3: Endet die Verwahrungspflicht des Rechtsträgers am Tag `stichtag`? `uebergeben`: der Bezirksverwaltungsbehörde
übergeben (die Auflassung ist erfolgt). Auflassungen vor dem Inkrafttreten und eine Übergabe an einem Tag vor der Auflassung:
`none`. -/
def verwahrungEndet (stichtag auflassung : Datum) (uebergeben : Bool) : Option Wertung :=
  if uebergeben && Datum.lt stichtag auflassung then none else ab inKraft auflassung (if uebergeben then .ja else nachFristende (auflassung.plusJahre 30) stichtag)

/-- Die Verfahren, für die § 41 gilt (oder galt). -/
inductive Verfahren where
  /-- § 24 Abs 3: Urne außerhalb eines Friedhofs. -/
  | urneAusserhalb
  /-- § 36 Abs 1: Friedhofsordnung (nicht-kommunale Friedhöfe). -/
  | friedhofsordnung
  /-- § 40 Abs 4: Aufbahrungshalle (nur Vorfassung). -/
  | aufbahrungshalle
  deriving DecidableEq, Repr

/-- Ist die Entscheidungsfrist, die mit dem Einlangen am `antrag` beginnt, am Tag `stichtag` abgelaufen? `regel`: das Ende ohne
Verlängerung der Behörde, `ende`: das Ende mit ihr. Berührt die Frist den 22. März bis 30. April 2020, verlängert sie sich
jedenfalls um sechs Wochen (§ 2 Abs 1 Z 2 COVID-19-VwBG). Bis zum spätesten Ende (samt nicht eingerechneter Zeit und nach
einer Verlängerung der Behörde) ist danach `offen`. -/
def fristAbgelaufen (antrag regel ende stichtag : Datum) : Wertung :=
  if beruehrt2020 antrag ende then
    match nachFristende (spaeter (Datum.plusTage regel (min 42 (regel.toTag - antrag.toTag))) ende) stichtag,
        nachFristende (verlaengertEntscheidung antrag ende) stichtag with
    | .nein, _ => .nein
    | _, .ja => .ja
    | _, _ => .offen
  else nachFristende ende stichtag

/-- § 41 Abs 1 bis 3: Gilt der Antrag am Tag `stichtag` als genehmigt? `antrag`: Einlangen des mängelfreien Antrags;
`bescheid`: innerhalb der Frist wurde ein Bescheid erlassen; `verlaengertBis`: rechtzeitig mitgeteilte einmalige
Verlängerung (Abs 2); `zustellbar`: Abgabestelle im Inland oder eine der Alternativen des Abs 1 Satz 2. -/
def genehmigt (v : Verfahren) (stichtag antrag : Datum) (bescheid zustellbar : Bool) (verlaengertBis : Option Datum) :
    Option Wertung :=
  ab inKraft antrag <|
    -- Abs 2 erlaubt nur eine Verlängerung: ein früheres Datum verkürzt die Frist nicht.
    let regel := antrag.plusMonate 3
    let ende := match verlaengertBis with
      | some v => spaeter regel v
      | none => regel
    let lauf : Wertung := if bescheid || !zustellbar then .nein else fristAbgelaufen antrag regel ende stichtag
    match v with
    | .aufbahrungshalle =>
      if Datum.le inKraft2026 antrag then .nein
      else if Datum.lt ende inKraft2026 then lauf
      else Wertung.und lauf .offen
    | _ => lauf

/-- § 41 Abs 4: Bescheidbegehren binnen vier Wochen nach Zustellung der Bestätigung. Das Ende an einem freien Tag rückt nach
§ 33 Abs 2 AVG; im Frühjahr 2020 bis zum spätesten verlängerten Ende `offen`. -/
def bescheidbegehrenRechtzeitig (zustellung begehren : Datum) : Option Wertung :=
  ab inKraft zustellung <|
    let ende := zustellung.plusTage 28
    let spaet := Fristende.fristendeAvg33 (spaeter (verlaengertAntrag zustellung ende) (covidNeubeginn.plusTage 28))
    Wertung.und (Wertung.ofBool (Datum.le zustellung begehren))
      (offenBis (Wertung.ofBool (Datum.le begehren (Fristende.fristendeAvg33 ende))) (beruehrt2020 zustellung ende)
        (.am spaet.toTag) begehren)

/-! ## Sätze und Beispiele -/

/-- Grenztage: Prüfung, Übergabe und Bescheidbegehren am selben Tag. -/
example : pruefungRechtzeitig ⟨2025, 3, 3⟩ ⟨2025, 3, 3⟩ = some .ja ∧
    verwahrungEndet ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true = some .ja ∧
    bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja := by decide +kernel

/-- § 21 Abs 1: 120 cm im Grab, 180 cm im Tiefgrab, jeweils an der Grenze. -/
theorem erddeckung_grenzen :
    erddeckungGenuegt ⟨2026, 12, 25⟩ false 119 = some false ∧ erddeckungGenuegt ⟨2026, 12, 25⟩ false 120 = some true ∧
    erddeckungGenuegt ⟨2026, 12, 25⟩ true 179 = some false ∧ erddeckungGenuegt ⟨2026, 12, 25⟩ true 180 = some true := by decide

/-- Ohne ausgeschlossene Gesundheitsgefahr wird die private Begräbnisstätte versagt. -/
theorem gefahr_versagt_privatstaette (d : Datum) (p o i : Wertung) (h : Datum.le inKraft d = true) :
    privatstaette d p .nein o i .ja = some .zuVersagen := by
  have e : Wertung.und (Wertung.und p (Wertung.und .nein (Wertung.und o i))) .ja = .nein := by
    cases p <;> cases o <;> cases i <;> rfl
  simp [privatstaette, ab, h, e]

/-- Private Begräbnisstätte, Aschenreste und Urne. -/
example : privatstaette ⟨2026, 3, 1⟩ .ja .ja .ja .ja .ja = some .moeglich ∧
    privatstaette ⟨2026, 3, 1⟩ .ja .ja .nein .ja .ja = some .zuVersagen ∧
    privatstaette ⟨2026, 3, 1⟩ .ja .offen .ja .ja .ja = some .offen ∧
    privatstaette ⟨2026, 3, 1⟩ .ja .ja .ja .ja .nein = some .zuVersagen ∧
    vermischenZulaessig ⟨2026, 3, 1⟩ false false false = some false ∧
    vermischenZulaessig ⟨2026, 3, 1⟩ true false false = some true ∧
    vermischenZulaessig ⟨2026, 3, 1⟩ false true false = some true ∧
    vermischenZulaessig ⟨2026, 3, 1⟩ false false true = some true ∧
    vergrabenVerstreuenZulaessig ⟨2026, 3, 1⟩ false = some .nein ∧ vergrabenVerstreuenZulaessig ⟨2026, 3, 1⟩ true = some .offen ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .ja = some .zuErteilen ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .ja .nein .ja = some .keinAnspruch ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .nein = some .keinAnspruch ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .offen .ja .ja = some .offen ∧
    urneAusserhalb ⟨2010, 9, 16⟩ .ja .ja .ja = none := by decide

/-- § 29 und § 30. -/
example : enterdigung ⟨2026, 3, 1⟩ false true .nein .ja = some .moeglich ∧
    enterdigung ⟨2026, 3, 1⟩ false true .ja .ja = some .zuVersagen ∧
    enterdigung ⟨2026, 3, 1⟩ false true .nein .nein = some .zuVersagen ∧
    enterdigung ⟨2026, 3, 1⟩ false true .offen .ja = some .offen ∧
    enterdigung ⟨2026, 3, 1⟩ false false .nein .ja = some .nichtGeregelt ∧
    enterdigung ⟨2026, 3, 1⟩ true false .ja .nein = some .behoerdlich ∧
    enterdigenDarf ⟨2026, 3, 1⟩ false true true = some true ∧
    enterdigenDarf ⟨2026, 3, 1⟩ false false true = some false ∧
    gemeindeMussFriedhof ⟨2026, 3, 1⟩ .nein = some .ja ∧
    gemeindeMussFriedhof ⟨2026, 3, 1⟩ .ja = some .nein := by decide

/-- § 33 Abs 6: Anzeige am 2. März 2026, drei Monate bis 2. Juni 2026. -/
example : uebertragungGenehmigt ⟨2026, 6, 2⟩ ⟨2026, 3, 2⟩ false = some .nein ∧
    uebertragungGenehmigt ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false = some .ja ∧
    uebertragungGenehmigt ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ true = some .nein := by decide +kernel

/-- § 35 Abs 1: Die Prüfung nach dem 3. Mai 2022: am 3. Mai 2025 (Samstag) noch rechtzeitig, am 6. Mai 2025 nicht mehr,
dazwischen `offen` (Verschiebung auf den Werktag); nach dem 27. Februar
2026 ist die alte Frist schon abgelaufen (`offen`). Liegt die letzte Prüfung am 27. Februar 2023 oder später, gelten für
Prüfungen ab dem 27. Februar 2026 sieben Jahre (Beispiel: letzte Prüfung 3. März 2025). -/
theorem pruefintervall_verlaengert :
    pruefungRechtzeitig ⟨2022, 5, 3⟩ ⟨2025, 5, 3⟩ = some .ja ∧
    pruefungRechtzeitig ⟨2022, 5, 3⟩ ⟨2025, 5, 5⟩ = some .offen ∧
    pruefungRechtzeitig ⟨2022, 5, 3⟩ ⟨2025, 5, 6⟩ = some .nein ∧
    pruefungRechtzeitig ⟨2022, 5, 3⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    pruefungRechtzeitig ⟨2025, 3, 3⟩ ⟨2032, 3, 3⟩ = some .ja ∧
    pruefungRechtzeitig ⟨2025, 3, 3⟩ ⟨2032, 3, 4⟩ = some .nein ∧
    pruefungRechtzeitig ⟨2009, 3, 3⟩ ⟨2013, 3, 3⟩ = none ∧
    pruefungRechtzeitig ⟨2025, 3, 3⟩ ⟨2025, 3, 2⟩ = none := by decide +kernel

/-- § 38 Abs 3: 30 Jahre oder Übergabe. -/
example : verwahrungEndet ⟨2057, 1, 4⟩ ⟨2027, 1, 4⟩ false = some .nein ∧
    verwahrungEndet ⟨2057, 1, 5⟩ ⟨2027, 1, 4⟩ false = some .ja ∧
    verwahrungEndet ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ true = some .ja ∧
    verwahrungEndet ⟨2027, 1, 3⟩ ⟨2027, 1, 4⟩ true = none := by decide +kernel

/-- § 41: Antrag am 2. März 2026, drei Monate bis 2. Juni 2026. -/
example : genehmigt .urneAusserhalb ⟨2026, 6, 2⟩ ⟨2026, 3, 2⟩ false true none = some .nein ∧
    genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false true none = some .ja ∧
    genehmigt .friedhofsordnung ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ true true none = some .nein ∧
    genehmigt .friedhofsordnung ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false false none = some .nein ∧
    genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false true (some ⟨2026, 8, 3⟩) = some .nein ∧
    genehmigt .aufbahrungshalle ⟨2025, 6, 4⟩ ⟨2025, 3, 3⟩ false true none = some .ja ∧
    genehmigt .aufbahrungshalle ⟨2026, 3, 3⟩ ⟨2025, 12, 1⟩ false true none = some .offen ∧
    genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false true (some ⟨2026, 4, 1⟩) = some .ja ∧
    genehmigt .urneAusserhalb ⟨2026, 6, 2⟩ ⟨2026, 3, 2⟩ false true (some ⟨2026, 4, 1⟩) = some .nein ∧
    genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2010, 9, 16⟩ false true none = none := by decide +kernel

/-- § 41 Abs 1: Für Anträge zur Aufbahrungshalle seit dem 27. Februar 2026 gibt es keine Genehmigungsfiktion. -/
theorem halle_seit_2026_keine_fiktion (s a : Datum) (b z : Bool) (v : Option Datum) (h : Datum.le inKraft2026 a = true)
    (h' : Datum.le inKraft a = true) : genehmigt .aufbahrungshalle s a b z v = some .nein := by
  simp [genehmigt, ab, h, h']

/-- § 41 Abs 4: vier Wochen nach Zustellung am 2. März 2026 (30. März, Montag). Zustellung am 7. März: Ende am Samstag,
4. April, rückt über Ostern auf Dienstag, 7. April. Im Frühjahr 2020 (Zustellung 10. März) bis 29. Mai 2020 `offen`. -/
example : bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    bescheidbegehrenRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    bescheidbegehrenRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    bescheidbegehrenRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 4, 7⟩ = some .ja ∧
    bescheidbegehrenRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 29⟩ = some .offen ∧
    bescheidbegehrenRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 6, 2⟩ = some .nein := by decide +kernel

/-- § 2 Abs 1 Z 2 COVID-19-VwBG: Antrag am 1. Februar 2020, drei Monate bis 1. Mai 2020, um sechs Wochen bis Freitag, 12. Juni 2020:
am 5. Mai noch nicht genehmigt; mit der nicht eingerechneten Zeit bis 22. Juli 2020, dazwischen `offen`, am 23. Juli genehmigt.
Ein Antrag am 20. Dezember 2019 (Frist bis 20. März 2020) ist nicht berührt;
ein Antrag am 1. April 2020 läuft jedenfalls bis 12. August 2020. -/
example : genehmigt .urneAusserhalb ⟨2020, 5, 5⟩ ⟨2020, 2, 1⟩ false true none = some .nein ∧
    genehmigt .urneAusserhalb ⟨2020, 6, 12⟩ ⟨2020, 2, 1⟩ false true none = some .nein ∧
    genehmigt .urneAusserhalb ⟨2020, 6, 13⟩ ⟨2020, 2, 1⟩ false true none = some .offen ∧
    genehmigt .urneAusserhalb ⟨2020, 7, 22⟩ ⟨2020, 2, 1⟩ false true none = some .offen ∧
    genehmigt .urneAusserhalb ⟨2020, 7, 23⟩ ⟨2020, 2, 1⟩ false true none = some .ja ∧
    genehmigt .urneAusserhalb ⟨2020, 3, 23⟩ ⟨2019, 12, 20⟩ false true none = some .ja ∧
    genehmigt .urneAusserhalb ⟨2020, 8, 12⟩ ⟨2020, 4, 1⟩ false true none = some .nein ∧
    genehmigt .urneAusserhalb ⟨2020, 8, 13⟩ ⟨2020, 4, 1⟩ false true none = some .offen ∧
    genehmigt .urneAusserhalb ⟨2020, 9, 14⟩ ⟨2020, 4, 1⟩ false true none = some .ja ∧
    genehmigt .urneAusserhalb ⟨2020, 6, 13⟩ ⟨2020, 2, 1⟩ false true (some ⟨2020, 6, 15⟩) = some .nein ∧
    genehmigt .urneAusserhalb ⟨2020, 6, 16⟩ ⟨2020, 2, 1⟩ false true (some ⟨2020, 6, 15⟩) = some .offen := by decide +kernel

/-- § 33 Abs 6 im Frühjahr 2020: Anzeige am 2. März 2020, drei Monate bis 2. Juni 2020, spätestens verlängert bis 24. August 2020. -/
example : uebertragungGenehmigt ⟨2020, 6, 3⟩ ⟨2020, 3, 2⟩ false = some .offen ∧
    uebertragungGenehmigt ⟨2020, 8, 24⟩ ⟨2020, 3, 2⟩ false = some .offen ∧
    uebertragungGenehmigt ⟨2020, 8, 25⟩ ⟨2020, 3, 2⟩ false = some .ja := by decide +kernel

/-- § 24 Abs 3: Ohne Sicherheit gegen Missbrauch, gegen Anstand oder gegen den Willen besteht kein Anspruch. -/
theorem stmk_urne_voraussetzungen :
    urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .ja = some .zuErteilen ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .nein .ja .ja = some .keinAnspruch ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .ja .nein .ja = some .keinAnspruch ∧
    urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .nein = some .keinAnspruch := by decide

end AustrianLawLean.StmkLBG.Grab
