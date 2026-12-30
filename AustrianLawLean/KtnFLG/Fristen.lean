import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# K-FLG: Vorstandswahl, Genehmigungsfiktion und Fristen im Zusammenlegungsverfahren

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer `10000074`), Gesamtfassung abgerufen am
29. Dezember 2026, CC BY 4.0.
Fassung: § 11 (`LKT12000559`), § 17 (`LKT12000565`), § 20a (`LKT40009031`), § 20b (`LKT40009032`),
§ 116 (`LKT12000665`), Gesetzesnummer `10000074`.

Wortlaut (Auszug):

* § 11 Abs 2 lit c: „Jedem Mitglied der Zusammenlegungsgemeinschaft steht eine Stimme zu; Miteigentümern steht gemeinsam jedoch
  nur eine Stimme zu.“ lit d: „Bei Stimmengleichheit sind Stichwahlen durchzuführen; ergeben auch diese keine Mehrheit, so
  entscheidet das Los.“
* § 11 Abs 4 Satz 4: „Die Genehmigung gilt als erteilt, wenn sie nicht binnen einem Monat nach der Mitteilung versagt wird.“
* § 17 Abs 5 Satz 1: „Die Anträge nach Abs. 2 sind binnen zwei Monaten nach dem angeordneten Zeitpunkt der Übernahme der
  Grundabfindungen bei der Agrarbehörde zu stellen.“
* § 20a Abs 4 Satz 2: „Der Umweltanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen, ob für das
  Vorhaben eine UVP durchzuführen ist.“
* § 20b Abs 3 Satz 2: „Diese Stellen dürfen innerhalb von vier Wochen Stellung nehmen.“ Abs 7: „Der Plan der gemeinsamen
  Maßnahmen und Anlagen ist zu begründen und in der Standortgemeinde mindestens zwei Wochen zur allgemeinen Einsicht
  aufzulegen.“
* § 116 Abs 2 Satz 2: „Die Entscheidung kann von der Partei bei der Agrarbehörde binnen zwei Wochen nach Zustellung der
  Zahlungsaufforderung beantragt werden.“

## Geltungsbeginn

§§ 11, 17 und 116 führt das RIS seit dem 8. August 1979, §§ 20a und 20b in der geltenden Fassung seit dem 1. Jänner 2014.
Liegt das auslösende Ereignis davor, antworten die Funktionen `offen`. Übergangsbestimmungen für anhängige Verfahren sind
nicht untersucht.

## Lesarten

* **Ende an einem freien Tag:** Das Gesetz sagt dazu nichts. Die Fristen der Parteien werden mit § 33 Abs 2 AVG und mit Art 5
  EuFrÜb gerechnet, bei Abweichung `offen` (`GrundverkehrFrist.endeAvgOderArt5`); bei Fristen der Behörde ist offen, ob das
  Ende überhaupt rückt (`GrundverkehrFrist.endeMitOderOhne`). Ebenso rechnet `stellungnahme4Wochen`, weil dort kein Antrag
  eingebracht wird.
* **Frühjahr 2020:** Berührt eine Frist den Zeitraum vom 22. März bis 30. April 2020, ist eine sonst verspätete oder zweifelhafte
  Handlung bis zum verlängerten Ende `offen` (`Grundlagen/GrundverkehrFrist.lean`).
* **Versagung der Genehmigung:** Maßgeblich ist der Tag, an dem die Versagung zugestellt ist.
* **Beginn der vier Wochen (§ 20b Abs 3):** Der Text nennt keinen. Innerhalb von vier Wochen ab der Fertigstellung ist jede
  Stellungnahme rechtzeitig, mehr als vier Wochen nach dem Zugang keine; dazwischen `offen`. Vorausgesetzt ist, dass die
  Fertigstellung nicht nach dem Zugang liegt.
* **Anspruchsgegenstände des § 17 Abs 2:** Der Verfall ohne Antrag ist nur für lit b und d des Abs 1 angeordnet; für die
  übrigen Gegenstände sagt das Modell ohne Antrag `nichtGeregelt`.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: `ris.py judikatur "FlVfLG Krnt 1979 §N" --gericht Vwgh` für § 11, § 17, § 20a und § 20b: je
0 Rechtssätze; für § 116: fünf, davon zu § 116 Abs 2 die Rechtssätze zu VwGH 2012/07/0114
(ECLI:AT:VWGH:2013:2012070114.X01 und .X02: Grundlage eines Stundensatzes, Sachverständige), keiner zur Frist. Die Rechtssätze zu VwGH 87/07/0074 und 87/07/0075 (ECLI:AT:VWGH:1987:1987070074.X01) begrenzen § 116:
Bürgerlichrechtliche Nutzungsentgelte und deren Verzugszinsen sind keine Kosten im Sinn des § 116 in Verbindung mit § 114;
die Regeln hier gelten für Kostenbeiträge. LVwG Kärnten
6. Februar 2025, KLVwG-S4-2289/11/2024, wendet § 116 Abs 2 auf einen rechtzeitigen Antrag an, ohne die Frist auszulegen. Abgefragt auch `--gericht Lvwg --text`: LVwG
Kärnten 5. März 2018 zur Frist (siehe `## Spannungen`).

## Spannungen

### Zweiwochenfrist im Kostenstreit: ausdrücklicher Antrag nach Fristablauf und unklarer früherer Eingabe noch rechtzeitig
**Art:** Ergänzung

**Wortlaut:** § 116 Abs 2 Satz 2: „Die Entscheidung kann von der Partei bei der Agrarbehörde binnen zwei Wochen nach Zustellung der Zahlungsaufforderung beantragt werden.“ (`LKT12000665`)

**Rechtsprechung:** LVwG Kärnten 5. März 2018, KLVwG-S4-2066/6/2017, ECLI:AT:LVWGKA:2018:KLVwG.S4.2066.6.2017: »Das Antragsrecht ist grundsätzlich mit zwei Wochen befristet; nachdem die Behörde in ihrem Schriftverkehr keine förmlichen Verbesserungsaufträge (vgl. § 13 Abs. 3 AVG) erteilt und keine Fristen gesetzt hat, ist wohl der letztlich erst 1 ½ Monate später eingebrachte, dezidiert so bezeichnete, Antrag noch als rechtzeitig zu werten gewesen«

**Modell:** `zahlungsstreitAntrag` folgt dem Wortlaut. Im entschiedenen Fall lag eine erste, unklare Eingabe innerhalb der Frist
und die Behörde erteilte keinen Verbesserungsauftrag; nur dann antwortet es statt `nein` mit `offen`.
Das Gericht formuliert vorsichtig (‚wohl‘) und wies den Antrag in der Sache ab.

## Befunde

* **Schweigen der Agrarbehörde genehmigt (`ktnflg_schweigen_genehmigt`):** Wird der Beschluss des Vorstands am 10. September 2026
  mitgeteilt und nicht versagt, gilt er am 13. Oktober 2026 als genehmigt, wenn er nicht in Ausübung der Parteienrechte
  ergeht.
* **Zwei Monate für Entschädigungsanträge (`antrag17_grenze`):** Nach einer Übernahme am 15. September 2026 ist ein Antrag am
  16. November 2026 rechtzeitig, am 17. November 2026 nicht mehr.
* **Ohne Antrag gehen Bäume und Zäune entschädigungslos über (`ohne_antrag_uebergang`),** wenn nichts anderes vereinbart ist.

## Nicht modelliert

* § 11 Abs 1 Satz 3 (Ausscheiden bei Verlust des Eigentums, Nachrücken des Ersatzmanns) und Satz 4 (Gültigkeit früherer Beschlüsse), Abs 2 lit a,
  b (Ausschreibung, Wahlkörper, Wahlleitung), Abs 3 (Aufgaben).
* § 17 Abs 3 Satz 1 wird nur als Tatsache geführt (`ausgeschlossenAbs3`), Abs 4 Satz 1 und 2 (wer die Entschädigung trägt) nicht.
* § 45 Z 3: Bei der Flurbereinigung gibt es keinen Vorstand; Wahl und Genehmigungsfiktion betreffen nur die Zusammenlegung.
* Übergangsbestimmungen zu §§ 20a, 20b (nicht auf Verfahren mit abgeschlossenem Planverfahren) und zu § 20b Abs 8 bis 10
  (auf noch nicht abgeschlossene Verfahren).
* § 20a Abs 5 und 6, § 20b Abs 1, 2, 6, 8 und 9 (Inhalt der Erklärung, Beteiligte, Parteistellung).
* Die Aufforderung der Parteien nach § 17 Abs 5 Satz 2: Das Gesetz knüpft daran keine Folge für die Frist.
* § 116 Abs 1 und 4 (Mahnung, Vollstreckung), die Höhe der Zinsen.
* @nicht-modelliert 10000074/p11/abs2/litb: Wahlleitung durch ein Organ der Agrarbehörde, Organisation
* @nicht-modelliert 10000074/p11/abs3: Aufgaben des Vorstands (Organisation)
* @nicht-modelliert 10000074/p11/abs4/satz1: Anwesenheit und Mehrheit für Vorstandsbeschlüsse, interne Beschlussregel, noch nicht gerechnet
* @nicht-modelliert 10000074/p11/abs4/satz2: Stichentscheid des Obmanns, interne Beschlussregel, noch nicht gerechnet
* @nicht-modelliert 10000074/p116/abs1: Einmahnung rückständiger Beiträge durch die Gemeinschaft, Verfahrensschritt
* @nicht-modelliert 10000074/p116/abs4: Vollstreckung nach dem VVG, Verfahren
* @nicht-modelliert 10000074/p20a/abs1: Aufgabe der UVP (Zweckbestimmung)
* @nicht-modelliert 10000074/p20a/abs2: Schwellen, ab denen eine UVP nötig ist; Flächen, Höhen und Schutzgebiete noch nicht gerechnet
* @nicht-modelliert 10000074/p20a/abs3: Einbettung in das Planverfahren (Ablauf)
* @nicht-modelliert 10000074/p20a/abs4/satz3: Parteistellung des Umweltanwalts, Verweis auf § 20b Abs 9
* @nicht-modelliert 10000074/p20a/abs4/satz5: Kundmachung der Entscheidung, Behördenpflicht
* @nicht-modelliert 10000074/p20a/abs5: Begriff der mitwirkenden Behörden
* @nicht-modelliert 10000074/p20a/abs6: Besetzung des Umweltanwalts
* @nicht-modelliert 10000074/p20b/abs1: Inhalt der Umweltverträglichkeitserklärung, Behördenpflicht
* @nicht-modelliert 10000074/p20b/abs2: Übermittlung an mitwirkende Behörden, Behördenpflicht
* @nicht-modelliert 10000074/p20b/abs5/satz2: Ziele des Planes (ausgeglichener Naturhaushalt), Wertung der Behörde
* @nicht-modelliert 10000074/p20b/abs5/satz3: Vermeidungsgebot, Wertung der Behörde
* @nicht-modelliert 10000074/p20b/abs6: Berücksichtigungsgebot bei der Entscheidung
* @nicht-modelliert 10000074/p20b/abs8: Parteistellung (Personenkreis); Anerkennung als Eingabe in `umweltorganisationRuegt`
* @nicht-modelliert 10000074/p20b/abs9: Rechte des Umweltanwalts, Rechtsmittelbefugnis
* @nicht-modelliert 10000074/p20b/abs10/satz2: Revisionsrecht der Umweltorganisation
* @nicht-modelliert 10000074/p11/abs1/satz3: Ausscheiden bei Verlust des Eigentums und Nachrücken; die Tatsache „nicht mehr Eigentümer“ ist die
  ganze Voraussetzung, eine Funktion hätte nur die Eingabe zurückgegeben
* @nicht-modelliert 10000074/p11/abs1/satz1: Geheime Wahl aus der Mitte der Eigentümer, Ablauf der Wahl
* @nicht-modelliert 10000074/p11/abs1/satz2: Anwesenheit von einem Drittel der Grundeigentümer für die Wahl, noch nicht gerechnet
* @nicht-modelliert 10000074/p11/abs1/satz4: Gültigkeit früherer Beschlüsse nach dem Ausscheiden, noch nicht gerechnet
* @nicht-modelliert 10000074/p11/abs2/satz1: Einleitung der Wahlgrundsätze
* @nicht-modelliert 10000074/p11/abs2/lita: Ausschreibung, Zahl der Sitze und Wahlkörper; Ermessen der Behörde
* @nicht-modelliert 10000074/p17/abs1/satz1: Aufzählung der unberücksichtigten Verhältnisse; Gruppen als Eingabe in `entschaedigung17`
* @nicht-modelliert 10000074/p17/abs1/lita: vorübergehende Mehr- oder Minderwerte, Gruppe in `Gegenstand`
* @nicht-modelliert 10000074/p17/abs1/litb: Obstbäume und Ähnliches, Gruppe in `Gegenstand`
* @nicht-modelliert 10000074/p17/abs1/litc: örtlich gebundene Belastungen, Gruppe in `Gegenstand`
* @nicht-modelliert 10000074/p17/abs1/litd: untrennbare Bestandteile, Gruppe in `Gegenstand`
* @nicht-modelliert 10000074/p17/abs1/lite: nicht landwirtschaftliche Vorrichtungen, Gruppe in `Gegenstand`
* @nicht-modelliert 10000074/p17/abs4: Kostentragung der Entschädigung und Beseitigung, noch nicht gerechnet
* @nicht-modelliert 10000074/p17/abs5/satz2: Hinweispflicht der Behörde ohne Folge für die Frist

-/

-- Modultabelle: § 11 Abs 1, 2, 4, § 17 Abs 2, 3, 5, § 20a Abs 4, § 20b Abs 3 bis 5, 7, 10, § 116 Abs 2, 3 K-FLG | `ktnflg_schweigen_genehmigt`, `antrag17_grenze`, `ohne_antrag_uebergang`, `stellungnahme_band`

namespace AustrianLawLean.KtnFLG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfristAnhaengig behoerdenfrist leistungsfristAnhaengig covidNeubeginn)

/-- Erster Tag der Fassung der §§ 11, 17 und 116. -/
def seit1979 : Datum := ⟨1979, 8, 8⟩

/-- Erster Tag der geltenden Fassung der §§ 20a und 20b. -/
def seit2014 : Datum := ⟨2014, 1, 1⟩

/-! ## Wahl des Vorstands (§ 11 Abs 1 und 2) -/

/-- § 11 Abs 2 lit c: Jedes Mitglied hat eine Stimme, Miteigentümer haben gemeinsam eine. `alleineigentuemer` zählt die
Alleineigentümer, `gemeinschaften` die Miteigentümergemeinschaften (die Zahl ihrer Köpfe ist unerheblich). Annahme: Niemand ist in
beiden Zahlen enthalten; wer allein und zugleich als Miteigentümer beteiligt ist, hat als Mitglied nur eine Stimme.
    @key 10000074/p11/abs2/litc -/
def stimmen (alleineigentuemer gemeinschaften : Nat) : Nat := alleineigentuemer + gemeinschaften

/-- Ergebnis zwischen zwei Bewerbern um den letzten Sitz. -/
inductive Wahlausgang where
  /-- Der erste Bewerber ist gewählt. -/
  | erster
  /-- Der zweite Bewerber ist gewählt. -/
  | zweiter
  /-- Stimmengleichheit: Stichwahl. -/
  | stichwahl
  /-- Auch die Stichwahl ergab keine Mehrheit: Los. -/
  | los
  deriving DecidableEq, Repr

/-- § 11 Abs 2 lit d: die meisten Stimmen; bei Gleichstand Stichwahl (`stich`, `none` = noch nicht durchgeführt), dann Los.
    @key 10000074/p11/abs2/litd -/
def wahl (a b : Nat) (stich : Option (Nat × Nat)) : Wahlausgang :=
  if b < a then .erster
  else if a < b then .zweiter
  else match stich with
    | none => .stichwahl
    | some (c, d) => if d < c then .erster else if c < d then .zweiter else .los

/-- Welche Wahl die Agrarbehörde ausschreiben muss. -/
inductive Neubestellung where
  /-- Neuwahl des Vorstands. -/
  | neuwahl
  /-- Ergänzungswahl oder Neuwahl. -/
  | ergaenzungOderNeuwahl
  /-- § 11 Abs 2 lit e verlangt keine Wahl. -/
  | keine
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 2 lit e: Neuwahl bei Funktionsunfähigkeit oder Rücktritt, sonst Ergänzungs- oder Neuwahl bei wesentlichen
Änderungen des Gebiets.
    @key 10000074/p11/abs2/lite -/
def neubestellung (funktionsunfaehig : Wertung) (zurueckgetreten : Bool) (gebietWesentlichGeaendert : Wertung) :
    Neubestellung :=
  match funktionsunfaehig.oder (.ofBool zurueckgetreten), gebietWesentlichGeaendert with
  | .ja, _ => .neuwahl
  | .nein, .ja => .ergaenzungOderNeuwahl
  | .nein, .nein => .keine
  | _, _ => .offen

/-! ## Genehmigung der Vorstandsbeschlüsse (§ 11 Abs 4) -/

/-- § 11 Abs 4 Satz 5: Versagungsgründe (lit a gesetzwidrig, lit b erschwert die Durchführung, lit c übersteigt die
Leistungsfähigkeit); einer genügt.
    @key 10000074/p11/abs4/satz5
    @key 10000074/p11/abs4/lita
    @key 10000074/p11/abs4/litb
    @key 10000074/p11/abs4/litc -/
def versagungsgrund (gesetzwidrig erschwert uebersteigtLeistung : Wertung) : Wertung :=
  gesetzwidrig.oder (erschwert.oder uebersteigtLeistung)

/-- Stand der Genehmigung eines Vorstandsbeschlusses. -/
inductive Genehmigung where
  /-- Der Beschluss ergeht in Ausübung der Parteienrechte: keine Genehmigung nötig. -/
  | nichtNoetig
  /-- Ausdrücklich erteilt. -/
  | erteilt
  /-- Fristgerecht versagt. -/
  | versagt
  /-- Gilt wegen Fristablaufs als erteilt. -/
  | giltAlsErteilt
  /-- Die Monatsfrist läuft noch. -/
  | schwebend
  /-- Nach dem Modell nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 4 Satz 3 und 4. `mitgeteilt` ist der Tag der Mitteilung, `versagt` der Tag, an dem eine Versagung zugestellt
wurde, `stichtag` der Tag der Frage. Eine Versagung vor der Mitteilung oder nach dem Stichtag ist `offen`.
    @key 10000074/p11/abs4/satz3
    @key 10000074/p11/abs4/satz4 -/
def genehmigung (parteienrechte erteilt : Bool) (mitgeteilt : Datum) (versagt : Option Datum) (stichtag : Datum) :
    Genehmigung :=
  if parteienrechte then .nichtNoetig
  else if Datum.lt mitgeteilt seit1979 || Datum.lt stichtag mitgeteilt then .offen
  else if erteilt then (if versagt.isNone then .erteilt else .offen)
  else match versagt with
    | some v =>
      if Datum.lt v mitgeteilt || Datum.lt stichtag v then .offen
      else match behoerdenfrist mitgeteilt (Datum.plusMonate mitgeteilt 1) v with
        | .ja => .versagt
        | .nein => .giltAlsErteilt
        | .offen => .offen
    | none =>
      match behoerdenfrist mitgeteilt (Datum.plusMonate mitgeteilt 1) stichtag with
      | .ja => .schwebend
      | .nein => .giltAlsErteilt
      | .offen => .offen

/-! ## Entschädigung bei nicht berücksichtigten Gegenständen (§ 17) -/

/-- § 17 Abs 5 Satz 1: Antrag binnen zwei Monaten nach dem angeordneten Zeitpunkt der Übernahme. Ein Antrag davor ist
`offen`.
    @key 10000074/p17/abs5/satz1 -/
def antrag17 (uebernahme antrag : Datum) : Wertung :=
  if Datum.lt uebernahme seit1979 || Datum.lt antrag uebernahme then .offen
  else antragsfristAnhaengig uebernahme (Datum.plusMonate uebernahme 2) (Datum.plusMonate covidNeubeginn 2) antrag

/-- Die Gruppen des § 17 Abs 1. -/
inductive Gegenstand where
  /-- lit a: vorübergehende Mehr- oder Minderwerte. -/
  | voruebergehend
  /-- lit b: Obstbäume, Beerensträucher, Grenzbäume und dergleichen. -/
  | baeume
  /-- lit c: örtlich gebundene Belastungen und Einschränkungen. -/
  | belastungen
  /-- lit d: andere untrennbare Bestandteile (Heustadel, Zäune). -/
  | bestandteile
  /-- lit e: nicht landwirtschaftliche Vorrichtungen und Erschwernisse. -/
  | vorrichtungen
  deriving DecidableEq, Repr

/-- Was mit einem Gegenstand des § 17 Abs 1 geschieht. -/
inductive Entschaedigung where
  /-- Es gilt, was die Parteien vereinbart haben. -/
  | nachVereinbarung
  /-- Keine Entschädigung nach Abs 3 (versetzbare, unveredelte, unfruchtbare oder überalterte Bäume, verpflanzbare
  Sträucher). -/
  | keineNachAbs3
  /-- Gesonderte Feststellung, Bewertung und Entschädigung in Geld. -/
  | geld
  /-- Geht entschädigungslos auf den neuen Eigentümer über. -/
  | entschaedigungslos
  /-- § 17 Abs 2 regelt die Folge für diese Lage nicht. -/
  | nichtGeregelt
  /-- Nach dem Modell nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 2 und 3. `ausgeschlossenAbs3`: Gegenstand nach Abs 3; `antrag`: rechtzeitiger Antrag (`antrag17`), `nein`,
wenn keiner gestellt wurde.
    @key 10000074/p17/abs2
    @key 10000074/p17/abs3 -/
def entschaedigung17 (g : Gegenstand) (vereinbart ausgeschlossenAbs3 : Bool) (antrag : Wertung) : Entschaedigung :=
  if vereinbart then .nachVereinbarung
  else if ausgeschlossenAbs3 && g == .baeume then .keineNachAbs3
  else match antrag with
    | .ja => .geld
    | .offen => .offen
    | .nein => if g == .baeume || g == .bestandteile then .entschaedigungslos else .nichtGeregelt

/-- § 17 Abs 2 lit b: Der neue Eigentümer hat die Gegenstände der lit b und die Belastungen der lit c und e zu
übernehmen (mangels anderer Vereinbarung). Gegenstände der lit d muss er nicht übernehmen: Was er „nicht übernehmen will“,
beseitigt die Gemeinschaft (Abs 4 Satz 3). Zu lit a sagt das Gesetz dazu nichts.
    @key 10000074/p17/abs2/litb -/
def neuerEigentuemerUebernimmt (g : Gegenstand) (vereinbart : Bool) : Wertung :=
  if vereinbart then .offen
  else match g with
    | .baeume | .belastungen | .vorrichtungen => .ja
    | .bestandteile => .nein
    | .voruebergehend => .offen

/-! ## Umweltverträglichkeitsprüfung (§§ 20a, 20b) -/

/-- § 20a Abs 4 Satz 1 und 2: Antrag des Umweltanwalts binnen sechs Wochen (42 Tagen) ab Zustellung der Information.
`unterlagen`: Die Information hatte die Unterlagen nach Satz 1 angeschlossen; fehlen sie, ist eine sonst verspätete Eingabe
`offen`. `antrag` ist der Tag, an dem der Antrag als eingebracht gilt (Postlauf nicht gerechnet).
    @key 10000074/p20a/abs4/satz1
    @key 10000074/p20a/abs4/satz2 -/
def umweltanwaltAntrag (zustellung : Datum) (unterlagen : Bool) (antrag : Datum) : Wertung :=
  if Datum.lt zustellung seit2014 || Datum.lt antrag zustellung then .offen
  else match antragsfristAnhaengig zustellung (Datum.plusTage zustellung 42) (Datum.plusTage covidNeubeginn 42) antrag with
    | .nein => if unterlagen then .nein else .offen
    | w => w

/-- § 20a Abs 4 Satz 4: Läuft am `stichtag` die Frist von drei Monaten, über den Antrag zu entscheiden, noch?
    @key 10000074/p20a/abs4/satz4 -/
def entscheidungsfristOffen (antrag stichtag : Datum) : Wertung :=
  if Datum.lt antrag seit2014 || Datum.lt stichtag antrag then .offen
  else behoerdenfrist antrag (Datum.plusMonate antrag 3) stichtag

/-- § 20b Abs 3 Satz 2 (Lesart, siehe Dateikopf): Stellungnahme des Umweltanwalts oder der Standortgemeinde.
    @key 10000074/p20b/abs3 -/
def stellungnahme4Wochen (fertigstellung zugang tag : Datum) : Wertung :=
  if Datum.lt fertigstellung seit2014 || Datum.lt zugang fertigstellung || Datum.lt tag fertigstellung then .offen
  else if leistungsfristAnhaengig fertigstellung (Datum.plusTage fertigstellung 28) (Datum.plusTage covidNeubeginn 28)
      tag = .ja then .ja
  else if leistungsfristAnhaengig zugang (Datum.plusTage zugang 28) (Datum.plusTage covidNeubeginn 28) tag = .nein then .nein
  else .offen

/-- § 20b Abs 4 Satz 3: Schriftliche Stellungnahme von jedermann innerhalb der Auflagefrist. `beginn` und `ende` sind
erster und letzter Tag der Auflage. Eine nicht schriftliche oder verfrühte Stellungnahme ist `nein`; eine Auflage von weniger
als sechs Wochen ist `offen`. Berührt die Auflage den Zeitraum vom 22. März bis 30. April 2020, bleibt eine rechtzeitige
Stellungnahme rechtzeitig, eine sonst verspätete ist `offen`. Vor der Fassung 2014 ist alles `offen`. Endet die
Auflage an einem freien Tag, wird mit beiden Regeln gerechnet (`GrundverkehrFrist.endeAvgOderArt5`, **Lesart**).
    @key 10000074/p20b/abs4 -/
def stellungnahmeAuflage (beginn ende tag : Datum) (schriftlich : Bool) : Wertung :=
  if Datum.lt beginn seit2014 then .offen
  else if !schriftlich || Datum.lt tag beginn then .nein
  else if ende.jahr < 2000 || ende.toTag - beginn.toTag + 1 < 42 then .offen
  else if GrundverkehrFrist.beruehrt2020 beginn ende then
    (if (GrundverkehrFrist.endeAvgOderArt5 ende).rechtzeitig tag.toTag = .ja then .ja else .offen)
  else (GrundverkehrFrist.endeAvgOderArt5 ende).rechtzeitig tag.toTag

/-- § 20b Abs 10 Satz 1: Eine Umweltorganisation darf Umweltschutzvorschriften geltend machen, soweit sie während der
Auflagefrist schriftliche Einwendungen erhoben hat. `parteistellung` ist die Anerkennung nach Abs 8.
    @key 10000074/p20b/abs10/satz1 -/
def umweltorganisationRuegt (stichtag : Datum) (parteistellung : Bool) (einwendungInDerFrist : Wertung) : Wertung :=
  if Datum.lt stichtag seit2014 then .offen else (Wertung.ofBool parteistellung).und einwendungInDerFrist

/-- § 20b Abs 5 Satz 1: Vor Abschluss der UVP darf der Plan nicht erlassen werden. `ja` heißt nur, dass diese Vorschrift
nicht entgegensteht.
    @key 10000074/p20b/abs5/satz1 -/
def planNichtGesperrt (stichtag : Datum) (uvpPflichtig : Wertung) (abgeschlossen : Bool) : Wertung :=
  if Datum.lt stichtag seit2014 then .offen else if abgeschlossen then .ja else uvpPflichtig.nicht

/-- § 20b Abs 7: Der fertige Plan liegt mindestens zwei Wochen (14 Tage) auf.
    @key 10000074/p20b/abs7 -/
def planauflageGenuegt (stichtag : Datum) (tage : Nat) : Wertung :=
  if Datum.lt stichtag seit2014 then .offen else Wertung.ofBool (decide (14 ≤ tage))

/-! ## Streit über die Zahlungspflicht (§ 116) -/

/-- § 116 Abs 2 Satz 2: Antrag auf Entscheidung binnen zwei Wochen nach Zustellung der Zahlungsaufforderung. `antrag` ist der
Tag, an dem der Antrag als eingebracht gilt (Postlauf nicht gerechnet). `fruehereEingabeUnklar`: Die Partei hat sich schon
innerhalb der zwei Wochen an die Behörde gewendet, ob das ein Antrag war, blieb unklar, und die Behörde hat keinen
Verbesserungsauftrag erteilt (LVwG Kärnten KLVwG-S4-2066/6/2017, siehe `## Spannungen`); dann ist ein sonst verspäteter
Antrag `offen`.
    @key 10000074/p116/abs2 -/
def zahlungsstreitAntrag (zustellung antrag : Datum) (fruehereEingabeUnklar : Bool) : Wertung :=
  if Datum.lt zustellung seit1979 || Datum.lt antrag zustellung then .offen
  else match antragsfristAnhaengig zustellung (Datum.plusTage zustellung 14) (Datum.plusTage covidNeubeginn 14) antrag with
    | .nein => if fruehereEingabeUnklar then .offen else .nein
    | w => w

/-- § 116 Abs 3: Für rückständige Kostenbeiträge können Verzugszinsen von dem sich aus der Zahlungsaufforderung ergebenden
Zahlungstermin an berechnet werden. `rueckstaendig`: Der Beitrag ist nicht rechtzeitig bezahlt.
    @key 10000074/p116/abs3 -/
def zinsenBerechenbar (rueckstaendig : Bool) (zahlungstermin tag : Datum) : Bool :=
  rueckstaendig && Datum.le zahlungstermin tag

/-! ## Sätze -/

/-- § 11 Abs 2 lit c: Eine Miteigentümergemeinschaft zählt wie ein Alleineigentümer (ausgewiesen). -/
theorem miteigentum_eine_stimme (a g : Nat) : stimmen a (g + 1) = stimmen (a + 1) g := by
  unfold stimmen; omega

/-- § 11 Abs 2 lit d, ohne Stichwahl: Gewinnt der erste, gewinnt nach Vertauschen der zweite. -/
theorem wahl_tausch (a b : Nat) (h : wahl a b none = .erster) : wahl b a none = .zweiter := by
  unfold wahl at h ⊢
  split at h
  · rename_i hab
    rw [ite_eq_right (by omega), ite_eq_left hab]
  · split at h <;> simp at h

/-- Stichwahl bei Gleichstand, Los erst nach einer Stichwahl ohne Mehrheit. -/
theorem gleichstand_los (a : Nat) (c : Nat) : wahl a a none = .stichwahl ∧ wahl a a (some (c, c)) = .los := by
  simp [wahl]

/-- Beispiel zu `gleichstand_los`: 12 zu 12, Stichwahl 9 zu 9. -/
example : wahl 12 12 none = .stichwahl ∧ wahl 12 12 (some (9, 9)) = .los := gleichstand_los 12 9

/-- Beispiele für die übrigen Ausgänge der Wahl. -/
example : wahl 13 12 none = .erster ∧ wahl 12 13 none = .zweiter ∧ wahl 5 5 (some (6, 4)) = .erster
    ∧ wahl 5 5 (some (4, 6)) = .zweiter ∧ stimmen 7 2 = 9 := by decide

/-- Beispiele für § 11 Abs 2 lit e. -/
example : neubestellung .ja false .nein = .neuwahl ∧ neubestellung .nein true .ja = .neuwahl
    ∧ neubestellung .nein false .ja = .ergaenzungOderNeuwahl ∧ neubestellung .nein false .nein = .keine
    ∧ neubestellung .offen false .nein = .offen := by decide

/-- Beispiele zu § 17 Abs 2 lit b. -/
example : neuerEigentuemerUebernimmt .baeume false = .ja ∧ neuerEigentuemerUebernimmt .bestandteile false = .nein
    ∧ neuerEigentuemerUebernimmt .baeume true = .offen := by decide

/-- Ein einziger Versagungsgrund genügt, auch wenn die anderen offen sind. -/
theorem ktnflg_grund_genuegt (e u : Wertung) : versagungsgrund .ja e u = .ja := by
  cases e <;> cases u <;> decide

/-- Beispiel zu `ktnflg_grund_genuegt` und die übrigen Ausgänge. -/
example : versagungsgrund .ja .offen .nein = .ja ∧ versagungsgrund .nein .nein .nein = .nein
    ∧ versagungsgrund .nein .offen .nein = .offen := by decide

/-- § 11 Abs 4 Satz 4: Mitteilung am 10. September 2026 (Ende des Monats Samstag, 10. Oktober): am 13. Oktober gilt die
Genehmigung als erteilt. -/
theorem ktnflg_schweigen_genehmigt : genehmigung false false ⟨2026, 9, 10⟩ none ⟨2026, 10, 13⟩ = .giltAlsErteilt := by
  decide +kernel

/-- Grenzen: Am 9. Oktober läuft die Frist noch; am 12. Oktober (Montag nach dem Samstag) ist offen, ob sie gerückt ist. Eine
Versagung am 9. Oktober wirkt, eine am 13. Oktober nicht mehr. -/
theorem genehmigung_grenzen :
    genehmigung false false ⟨2026, 9, 10⟩ none ⟨2026, 10, 9⟩ = .schwebend
    ∧ genehmigung false false ⟨2026, 9, 10⟩ none ⟨2026, 10, 12⟩ = .offen
    ∧ genehmigung false false ⟨2026, 9, 10⟩ (some ⟨2026, 10, 9⟩) ⟨2026, 11, 2⟩ = .versagt
    ∧ genehmigung false false ⟨2026, 9, 10⟩ (some ⟨2026, 10, 13⟩) ⟨2026, 11, 2⟩ = .giltAlsErteilt := by
  decide +kernel

/-- Die übrigen Ausgänge: Parteienrechte, ausdrückliche Erteilung, Versagung vor der Mitteilung. -/
example : genehmigung true false ⟨2026, 9, 10⟩ none ⟨2026, 9, 11⟩ = .nichtNoetig
    ∧ genehmigung false true ⟨2026, 9, 10⟩ none ⟨2026, 9, 11⟩ = .erteilt
    ∧ genehmigung false false ⟨2026, 9, 10⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 9, 11⟩ = .offen := by decide +kernel

/-- § 17 Abs 5: Übernahme am 15. September 2026 (Ende Sonntag, 15. November): Antrag am 16. November rechtzeitig, am
17. November nicht mehr. -/
theorem antrag17_grenze : antrag17 ⟨2026, 9, 15⟩ ⟨2026, 11, 16⟩ = .ja ∧ antrag17 ⟨2026, 9, 15⟩ ⟨2026, 11, 17⟩ = .nein := by
  decide +kernel

/-- Ein Antrag vor der Übernahme ist offen; Frühjahr 2020: nach Übernahme am 2. März 2020 ist ein Antrag am 1. Juni 2020 nicht
ausgeschlossen. -/
example : antrag17 ⟨2026, 9, 15⟩ ⟨2026, 9, 14⟩ = .offen ∧ antrag17 ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩ = .offen := by
  decide +kernel

/-- § 17 Abs 2 lit a: Ohne rechtzeitigen Antrag und ohne Vereinbarung gehen Bäume und Zäune entschädigungslos über. -/
theorem ohne_antrag_uebergang :
    entschaedigung17 .baeume false false .nein = .entschaedigungslos
    ∧ entschaedigung17 .bestandteile false false .nein = .entschaedigungslos
    ∧ entschaedigung17 .vorrichtungen false false .nein = .nichtGeregelt := by decide

/-- § 17 Abs 3 nimmt nur Gegenstände der lit b aus; eine Vereinbarung geht vor. -/
example : entschaedigung17 .baeume false true .ja = .keineNachAbs3 ∧ entschaedigung17 .bestandteile false true .ja = .geld
    ∧ entschaedigung17 .baeume true true .nein = .nachVereinbarung
    ∧ entschaedigung17 .voruebergehend false false .offen = .offen
    ∧ entschaedigung17 .belastungen false false .ja = .geld := by decide

/-- § 20a Abs 4: Zustellung am 1. September 2026: Antrag am 13. Oktober rechtzeitig, am 14. Oktober nicht mehr. -/
theorem umweltanwalt_grenze : umweltanwaltAntrag ⟨2026, 9, 1⟩ true ⟨2026, 10, 13⟩ = .ja
    ∧ umweltanwaltAntrag ⟨2026, 9, 1⟩ true ⟨2026, 10, 14⟩ = .nein
    ∧ umweltanwaltAntrag ⟨2026, 9, 1⟩ false ⟨2026, 10, 14⟩ = .offen := by decide +kernel

/-- § 20a Abs 4: Antrag am 13. Oktober 2026: am 13. Jänner 2027 läuft die Entscheidungsfrist noch, am 14. nicht mehr. -/
theorem entscheidung_grenze : entscheidungsfristOffen ⟨2026, 10, 13⟩ ⟨2027, 1, 13⟩ = .ja
    ∧ entscheidungsfristOffen ⟨2026, 10, 13⟩ ⟨2027, 1, 14⟩ = .nein := by decide +kernel

/-- Vor der Fassung 2014 und vor der Zustellung sagt das Modell nichts. -/
example : umweltanwaltAntrag ⟨2013, 12, 31⟩ true ⟨2014, 1, 7⟩ = .offen
    ∧ entscheidungsfristOffen ⟨2026, 10, 13⟩ ⟨2026, 10, 12⟩ = .offen := by decide +kernel

/-- § 20b Abs 3: Fertigstellung am 1. September, Zugang am 8. September 2026: bis 29. September sicher rechtzeitig, bis
6. Oktober offen, danach nicht mehr. -/
theorem stellungnahme_band :
    stellungnahme4Wochen ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ ⟨2026, 9, 29⟩ = .ja
    ∧ stellungnahme4Wochen ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ ⟨2026, 9, 30⟩ = .offen
    ∧ stellungnahme4Wochen ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ ⟨2026, 10, 6⟩ = .offen
    ∧ stellungnahme4Wochen ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ ⟨2026, 10, 7⟩ = .nein := by decide +kernel

/-- § 20b Abs 4: Auflage vom 1. September bis 12. Oktober 2026 (42 Tage): innerhalb und schriftlich; eine Auflage von 41
Tagen ist offen. -/
theorem auflage_stellungnahme :
    stellungnahmeAuflage ⟨2026, 9, 1⟩ ⟨2026, 10, 12⟩ ⟨2026, 10, 12⟩ true = .ja
    ∧ stellungnahmeAuflage ⟨2026, 9, 1⟩ ⟨2026, 10, 12⟩ ⟨2026, 10, 13⟩ true = .nein
    ∧ stellungnahmeAuflage ⟨2026, 9, 1⟩ ⟨2026, 10, 12⟩ ⟨2026, 9, 1⟩ false = .nein
    ∧ stellungnahmeAuflage ⟨2026, 9, 1⟩ ⟨2026, 10, 11⟩ ⟨2026, 9, 2⟩ true = .offen
    ∧ stellungnahmeAuflage ⟨2020, 3, 2⟩ ⟨2020, 4, 30⟩ ⟨2020, 3, 3⟩ true = .ja
    ∧ stellungnahmeAuflage ⟨2020, 3, 2⟩ ⟨2020, 4, 30⟩ ⟨2020, 6, 30⟩ true = .offen
    ∧ stellungnahmeAuflage ⟨2020, 3, 2⟩ ⟨2020, 4, 30⟩ ⟨2020, 3, 3⟩ false = .nein := by decide +kernel

/-- Endet die Auflage an einem Samstag (17. Oktober 2026), ist eine Stellungnahme am Montag rechtzeitig, am Dienstag
nicht mehr. -/
theorem ktnflg_auflage_wochenende :
    stellungnahmeAuflage ⟨2026, 9, 5⟩ ⟨2026, 10, 17⟩ ⟨2026, 10, 19⟩ true = .ja
    ∧ stellungnahmeAuflage ⟨2026, 9, 5⟩ ⟨2026, 10, 17⟩ ⟨2026, 10, 20⟩ true = .nein := by decide +kernel

/-- Beispiele zu § 20b Abs 5, 7 und 10. -/
example : umweltorganisationRuegt ⟨2026, 9, 1⟩ true .ja = .ja ∧ umweltorganisationRuegt ⟨2026, 9, 1⟩ false .ja = .nein
    ∧ umweltorganisationRuegt ⟨2026, 9, 1⟩ true .offen = .offen ∧ umweltorganisationRuegt ⟨2013, 9, 1⟩ true .ja = .offen
    ∧ planNichtGesperrt ⟨2026, 9, 1⟩ .ja false = .nein ∧ planNichtGesperrt ⟨2026, 9, 1⟩ .ja true = .ja
    ∧ planNichtGesperrt ⟨2026, 9, 1⟩ .nein false = .ja ∧ planNichtGesperrt ⟨2026, 9, 1⟩ .offen false = .offen
    ∧ planNichtGesperrt ⟨2013, 9, 1⟩ .nein false = .offen
    ∧ planauflageGenuegt ⟨2026, 9, 1⟩ 14 = .ja ∧ planauflageGenuegt ⟨2026, 9, 1⟩ 13 = .nein
    ∧ planauflageGenuegt ⟨2013, 9, 1⟩ 14 = .offen := by decide +kernel

/-- § 116 Abs 2: Zustellung am 1. September 2026: Antrag am 15. September rechtzeitig, am 16. nicht mehr; Zinsen ab dem
Zahlungstermin. -/
theorem zahlungsstreit_grenze : zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ false = .ja
    ∧ zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ false = .nein
    ∧ zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 10, 15⟩ true = .offen
    ∧ zinsenBerechenbar true ⟨2026, 9, 15⟩ ⟨2026, 9, 14⟩ = false ∧ zinsenBerechenbar true ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ = true
    ∧ zinsenBerechenbar false ⟨2026, 9, 15⟩ ⟨2026, 9, 16⟩ = false := by
  decide +kernel

end AustrianLawLean.KtnFLG.Fristen
