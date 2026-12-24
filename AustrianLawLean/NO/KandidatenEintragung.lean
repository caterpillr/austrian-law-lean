import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Notariatskandidaten: Eintragung in das Verzeichnis (§ 117a NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 117a (`NOR40277142`, in Kraft seit 24. April 2026).
Die Funktionen antworten für Eintragungen, die ab dem 1. Jänner 2017 wirksam werden; davor `none`. Gelesene Vorfassungen: ab 1. Jänner 2017 (sieben Monate Gerichtspraxis, Grenze 35),
ab 1. Juli 2025 (fünf Monate, Grenze 35), ab 24. April 2026 (fünf Monate, Grenze 50), dazu die Fassung 2014 bis 2016 für die Übergangsregel (fünf Monate).
Die Fassung vor dem 1. August 2024 (`NOR40180961`) nennt in Abs 3 die soziale Eignung nicht als Beispiel (‚besonders‘ mangelnde Vertrauenswürdigkeit, Lebenswandel,
Vermögen, Ausbildungsmöglichkeit).

Zitate:
* **§ 117a NO:**
  * § 117a Abs 1: „Die Notariatskammer hat ein Verzeichnis über sämtliche Notariatskandidaten ihres Sprengels zu führen.“
  * § 117a Abs 2 Satz 1: „Auf Anzeige des Notars (§ 117 Abs. 2) darf als Notariatskandidat in dieses Verzeichnis nur eingetragen werden, wer nachweist, dass er Staatsangehöriger eines Mitgliedstaats der Europäischen Union oder eines anderen Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum oder der Schweizerischen Eidgenossenschaft und von ehrenhaftem Vorleben ist, ein Studium des österreichischen Rechts (§ 6a) abgeschlossen und mindestens fünf Monate bei Gericht oder einer Staatsanwaltschaft in rechtsberuflicher Tätigkeit verbracht hat.“
  * § 117a Abs 2 Satz 2: „Außerdem darf er an dem Tag, mit dem seine erstmalige Eintragung wirksam würde, das 50. Lebensjahr nicht vollendet haben; eine neuerliche Eintragung in ein Verzeichnis nach dem 50. Lebensjahr ist nur zulässig, wenn der Betreffende bereits insgesamt mindestens ein Jahr als Notariatskandidat in einem Verzeichnis eingetragen gewesen ist.“
  * § 117a Abs 2 Satz 3: „Der Nachweis der mindestens fünfmonatigen Gerichtspraxis ist nur bei der erstmaligen Eintragung zu erbringen.“
  * § 117a Abs 2a: „Ist fraglich, ob das vom Bewerber abgeschlossene Studium des österreichischen Rechts den Voraussetzungen des § 6a entspricht, kann die Notariatskammer vor ihrer Entscheidung auf Kosten des Bewerbers im Wege des Präses der gemäß § 5 Abs. 4 ABAG zuständigen Ausbildungsprüfungskommission ein Gutachten eines oder mehrerer Prüfungskommissäre aus dem Kreis der Universitätsprofessoren (§ 3 Abs. 3 ABAG) einholen.“
  * § 117a Abs 3 Satz 1: „Auch bei Vorliegen der Voraussetzungen des Abs. 2 kann die Eintragung aus einem wichtigen Grund verweigert werden; solche sind besonders mangelhafte persönliche Eignung in Bezug auf die erforderlichen sozialen Fähigkeiten für die mit der Ausübung des Berufs des Notars verbundenen Aufgaben, mangelnde Vertrauenswürdigkeit, anstößiger oder liederlicher Lebenswandel, zerrüttete Vermögensverhältnisse oder unzureichende Ausbildungsmöglichkeit.“
  * § 117a Abs 3 Satz 2: „Bei der Beurteilung des Eintragungsverweigerungsgrunds der mangelhaften persönlichen Eignung in Bezug auf die erforderlichen sozialen Fähigkeiten für die mit der Ausübung des Berufs des Notars verbundenen Aufgaben kann zur Verbreiterung der Entscheidungsgrundlagen auf anerkannte Methoden der Personalauswahl, wie etwa psychologische Eignungsuntersuchungen, zurückgegriffen werden.“
  * § 117a Abs 3 Satz 3: „Im Rahmen psychologischer Eignungsuntersuchungen dürfen dabei zur Beurteilung des Vorliegens der für die mit der notariellen Berufsausübung verbundenen Aufgaben erforderlichen sozialen Fähigkeiten im Einzelfall auch personenbezogene Daten, die sich auf die geistige Gesundheit der getesteten Person beziehen und aus denen Informationen über deren Gesundheitszustand hervorgehen, im unbedingt erforderlichen Ausmaß verarbeitet werden; eine Verarbeitung dieser Daten zu anderen Zwecken ist unzulässig.“
  * § 117a Abs 4 Satz 1: „Über die Eintragung hat die Notariatskammer zu entscheiden.“
  * § 117a Abs 4 Satz 2: „Soll die Eintragung verweigert werden, so hat die Notariatskammer den Bewerber und den Notar zu hören.“
  * § 117a Abs 4 Satz 3: „Gegen die Entscheidung über die Eintragung steht sowohl dem Bewerber als auch dem anzeigenden Notar die Berufung an das Oberlandesgericht als Dienstgericht (§ 183 Abs. 3) zu.“
* **§ 189 Abs 2, 19 und 21 NO** (sinngemäß, nicht wörtlich; **Lesart**: aus Abs 2 werden für Zulassungsanträge bis Ende 2016 fünf Monate gerechnet): Abs 2 lässt für Anträge auf Zulassung zur Gerichtspraxis bis 31. Dezember 2016 den ersten und letzten Satz des § 117a Abs 2 in der bis dahin geltenden Fassung weiter gelten; Abs 19 für Anträge bis 30. Juni 2025 den ganzen § 117a Abs 2 in der Fassung vor BGBl. I Nr. 25/2025; Abs 21 setzt die Grenze 50 (BGBl. I Nr. 23/2026) am Tag nach der Kundmachung in Kraft.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §117a` bei Justiz (1 Treffer, Rechtssätze), VwGH (8 Treffer, Rechtssätze), VfGH und BVwG (je 0 Treffer, Rechtssätze); Suchwort ‚Notariatskandidat‘ beim VfGH (2 Treffer). Die Entscheidungstexte wurden hier nicht durchsucht.
* **RS0131246** (`ECLI:AT:OGH0002:2017:RS0131246`): »Nur für das dienstgerichtliche Verfahren gilt § 183 Abs 3 NO und damit sinngemäße Anwendung der §§ 93 bis 95, 97 und 98 RStDG.« Zum Verfahren über die Berufung (`NO.Rechtsmittel`).
* VwGH 2013/01/0168 (`ECLI:AT:VWGH:2014:2013010168.X01`): »Diese Vorschrift gilt auch für eine (von der Erstbeschwerdeführerin betonte) "Wiedereintragung"«. Darum prüft `eintragungSchritt117a` den wichtigen Grund auch bei neuerlicher Eintragung.
* VwGH 2013/01/0168 (`ECLI:AT:VWGH:2014:2013010168.X02`): »Dabei ist ein strenger Maßstab anzulegen.« Zur Vertrauenswürdigkeit; die Beurteilung bleibt Wertung.
* VwGH 90/18/0047 (`ECLI:AT:VWGH:1990:1990180047.X01`): unzureichende Ausbildungsmöglichkeit kann in der Person des anmeldenden Notars liegen; auf seine Beweggründe kommt es nicht an. Ergangen zu § 117a Abs 3 vor den späteren Änderungen.
* VwGH 98/10/0238 (`ECLI:AT:VWGH:1998:1998100238.X02`): nennt eine neunmonatige Gerichtspraxis; frühere Fassung, nicht mehr maßgeblich.
* VwGH AW 2013/01/0048: aufschiebende Wirkung einer Beschwerde gegen die Verweigerung; keine Aussage zum Rechtsstand heute.
* VwGH 2808/80 (`ECLI:AT:VWGH:1983:1980002808.X01`, § 117a Abs 3 NO 1945): nicht gelesen über die Trefferliste hinaus, nicht verwendet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 189 Abs 19 hält für Personen mit Zulassungsantrag bis 30. Juni 2025 den § 117a Abs 2 in der Fassung vor BGBl. I Nr. 25/2025 fest (Grenze 35), BGBl. I Nr. 23/2026 hebt die Grenze im geltenden Text auf 50 und regelt Abs 19 nicht mit. Ob für diese Personen 35 oder 50 gilt, ist offen; das Modell gibt nur übereinstimmende Ergebnisse aus.
* Der Tag der Vollendung eines Lebensjahres hat zwei Lesarten (`Grundlagen/Vollendung`); am Vortag des 50. Geburtstags ist das Ergebnis offen.

## Befunde

* Seit dem 24. April 2026 liegt die Altersgrenze bei 50 statt 35 Jahren, seit dem 1. Juli 2025 genügen fünf statt sieben Monate Gerichtspraxis (`grenze_neu_117a`).
* Die Gerichtspraxis ist nur bei der erstmaligen Eintragung nachzuweisen, die Altersgrenze gilt für die neuerliche Eintragung nur bei weniger als einem Jahr Eintragungszeit (`neuerlich_ohne_praxis_117a`).

## Annahmen

* Die Eintragungsdauer wird in vollen Monaten gezählt; ‚insgesamt mindestens ein Jahr‘ sind zwölf Monate.
* Der Zulassungsantrag zur Gerichtspraxis zählt nur, wenn zum Antragszeitpunkt alle Zulassungsvoraussetzungen nach dem Rechtspraktikantengesetz erfüllt waren.
* Staatsangehörigkeit (EU, EWR, Schweiz) ist Tatsache, ehrenhaftes Vorleben und Studium nach § 6a Wertung (Studium siehe `NO.Studium`).

## Nicht modelliert

* @nicht-modelliert 10001677/p117a/abs2a: Befugnis der Notariatskammer zur Einholung eines Gutachtens auf Kosten des Bewerbers; kein Betrag, keine Frist, keine Rechtsfolge für die Eintragung.
* @nicht-modelliert 10001677/p117a/abs1: Pflicht zur Führung eines Verzeichnisses ohne Tatbestand.
* @nicht-modelliert 10001677/p117a/abs3/satz2: Befugnis der Kammer, anerkannte Methoden der Personalauswahl heranzuziehen; keine Voraussetzung, Frist oder Folge.
* @nicht-modelliert 10001677/p117a/abs4/satz1: Zuständigkeit der Notariatskammer für die Entscheidung; keine Voraussetzung oder Folge.
* Das Verfahren der Kammer und der Berufung (§ 117a Abs 4 Satz 3 steht in `NO.Rechtsmittel`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 117a NO (Verzeichnis der Notariatskandidaten: Voraussetzungen, Altersgrenze 35 bzw. 50 samt Übergang, Gerichtspraxis 5 bzw. 7 Monate, Verweigerungsgründe) | `grenze_neu_117a`, `neuerlich_ohne_praxis_117a`, `alter_am_vortag_offen_117a`

namespace AustrianLawLean.NO.KandidatenEintragung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Der Antrag auf Zulassung zur Gerichtspraxis, zu dem alle Zulassungsvoraussetzungen erfüllt waren (§ 189 Abs 2, 19). -/
inductive Zulassungsantrag where
  /-- Antrag am angegebenen Tag. -/
  | am (tag : Datum)
  /-- Nicht bekannt. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Art der Eintragung. -/
inductive Eintragungsart where
  /-- Erstmalige Eintragung. -/
  | erstmalig
  /-- Neuerliche Eintragung mit den bisher eingetragenen Monaten. -/
  | neuerlich (monate : Nat)
  deriving DecidableEq, Repr

/-- Ein Bewerber. -/
structure Bewerber where
  geburt : Datum
  art : Eintragungsart
  /-- EU-, EWR-Staat oder Schweiz. -/
  staatsangehoerig : Bool
  ehrenhaft : Wertung := .offen
  studium6a : Wertung := .offen
  praxisMonate : Nat
  zulassung : Zulassungsantrag

/-- § 189 Abs 2, 19: die möglichen Mindestmonate der Gerichtspraxis für eine Eintragung, die am Tag `wirksam` wirksam wird. Bei unbekanntem Antrag beide
    in Frage kommenden Werte. -/
def praxisMoeglich117a (wirksam : Datum) (z : Zulassungsantrag) : List Nat :=
  let neu : Nat := if Datum.le ⟨2025, 7, 1⟩ wirksam then 5 else 7
  match z with
  | .am t => [if Datum.le t ⟨2016, 12, 31⟩ then 5 else if Datum.le t ⟨2025, 6, 30⟩ then 7 else neu]
  | .unbekannt => [5, 7, neu]

/-- § 117a Abs 2 Satz 1, 3 NO: Ist die Gerichtspraxis nachgewiesen? Bei neuerlicher Eintragung ist kein Nachweis zu erbringen.
    @key 10001677/p117a/abs2/satz3 -/
def praxisErfuellt117a (wirksam : Datum) (b : Bewerber) : Wertung :=
  match b.art with
  | .neuerlich _ => .ja
  | .erstmalig =>
    let w := praxisMoeglich117a wirksam b.zulassung
    if w.all (fun m => decide (m ≤ b.praxisMonate)) then .ja
    else if w.all (fun m => decide (b.praxisMonate < m)) then .nein
    else .offen

/-- § 117a Abs 2 Satz 2 NO: die möglichen Altersgrenzen. Vor dem 24. April 2026 35, seither 50; bei Zulassungsantrag bis 30. Juni 2025 offen
    (§ 189 Abs 19 hält die ältere Fassung mit 35 fest, die neue nennt 50). -/
def altersgrenzeMoeglich117a (wirksam : Datum) (z : Zulassungsantrag) : List Nat :=
  if Datum.lt wirksam ⟨2026, 4, 24⟩ then [35]
  else match z with
    | .am t => if Datum.le t ⟨2025, 6, 30⟩ then [35, 50] else [50]
    | .unbekannt => [35, 50]

/-- Hat die Person am Tag `wirksam` das `n`-te Lebensjahr noch nicht vollendet? Zwei Lesarten des Vollendungstags. -/
def nichtVollendet117a (wirksam geburt : Datum) (n : Nat) : Wertung :=
  Vollendung.einig (fun l => Datum.lt wirksam (Vollendung.tag l geburt n))

/-- § 117a Abs 2 Satz 2 NO: Altersvoraussetzung. Erstmalig: nicht vollendet. Neuerlich nach der Grenze nur mit insgesamt mindestens zwölf Monaten.
    @key 10001677/p117a/abs2/satz2 -/
def alterErfuellt117a (wirksam : Datum) (b : Bewerber) : Wertung :=
  let w := (altersgrenzeMoeglich117a wirksam b.zulassung).map (fun n =>
    match b.art with
    | .erstmalig => nichtVollendet117a wirksam b.geburt n
    | .neuerlich m => if 12 ≤ m then .ja else nichtVollendet117a wirksam b.geburt n)
  if w.all (fun x => decide (x = .ja)) then .ja
  else if w.all (fun x => decide (x = .nein)) then .nein
  else .offen

/-- § 117a Abs 2 NO: Liegen die Voraussetzungen der Eintragung vor? Vor 2017 `none`. Die Anzeige des Notars (§ 117 Abs 2) wird vorausgesetzt.
    @key 10001677/p117a/abs2/satz1 -/
def voraussetzungen117a (wirksam : Datum) (b : Bewerber) : Option Wertung :=
  if Datum.lt wirksam ⟨2017, 1, 1⟩ then none
  else some (Wertung.und (Wertung.und (Wertung.und (Wertung.und (Wertung.ofBool b.staatsangehoerig) b.ehrenhaft) b.studium6a)
    (praxisErfuellt117a wirksam b)) (alterErfuellt117a wirksam b))

/-- Die wichtigen Gründe des § 117a Abs 3 Satz 1 NO, je als Wertung; `andererGrund` ist jeder sonstige wichtige Grund (‚besonders‘). -/
structure Gruende117a where
  soziale : Wertung := .offen
  vertrauen : Wertung := .offen
  lebenswandel : Wertung := .offen
  vermoegen : Wertung := .offen
  ausbildung : Wertung := .offen
  andererGrund : Wertung := .offen

/-- § 117a Abs 3 Satz 1 NO: Liegt ein wichtiger Grund vor? Die mangelhafte persönliche Eignung ist seit 1. August 2024 als Beispiel genannt; davor ist
    sie noch nicht als Beispiel, kann aber trotzdem ein wichtiger Grund sein: die Aufzählung ist eine Beispielsliste (‚besonders‘), Nicht-Genanntes ist
    `offen`, nicht `nein`.
    @key 10001677/p117a/abs3/satz1 -/
def wichtigerGrund117a (wirksam : Datum) (g : Gruende117a) : Wertung :=
  let basis := Wertung.oder (Wertung.oder (Wertung.oder (Wertung.oder g.vertrauen g.lebenswandel) g.vermoegen) g.ausbildung) g.andererGrund
  if Datum.le ⟨2024, 8, 1⟩ wirksam then Wertung.oder basis g.soziale else Wertung.oder basis (Wertung.und g.soziale .offen)

/-- Ergebnis der Eintragungsprüfung. -/
inductive Schritt117a where
  /-- Die Voraussetzungen des Abs 2 fehlen: Eintragung ausgeschlossen. -/
  | ausgeschlossen
  /-- Wichtiger Grund: Die Kammer darf verweigern (‚kann‘). -/
  | darfVerweigern
  /-- Voraussetzungen erfüllt, kein wichtiger Grund festgestellt. -/
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 117a Abs 2 und 3 NO zusammen (nur Voraussetzungen und Verweigerungsgrund). -/
def eintragungSchritt117a (wirksam : Datum) (b : Bewerber) (g : Gruende117a) : Option Schritt117a :=
  (voraussetzungen117a wirksam b).map (fun v =>
    match v with
    | .nein => .ausgeschlossen
    | .offen => .offen
    | .ja => match wichtigerGrund117a wirksam g with
      | .ja => .darfVerweigern
      | .nein => .keinGrund
      | .offen => .offen)

/-- § 117a Abs 3 Satz 3 NO: Verarbeitung von Gesundheitsdaten bei psychologischen Eignungsuntersuchungen. Erlaubt nur im Rahmen der
    Eignungsbeurteilung und nur im unbedingt erforderlichen Ausmaß; für andere Zwecke unzulässig. Vor dem 1. August 2024 `none`.
    @key 10001677/p117a/abs3/satz3 -/
def gesundheitsdaten117a (stichtag : Datum) (zurEignungsbeurteilung : Bool) (unbedingtErforderlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then none
  else if zurEignungsbeurteilung then some unbedingtErforderlich else some .nein

/-- § 117a Abs 4 Satz 2 NO: Wen die Kammer vor der Verweigerung hören muss. Die Pflicht hängt an der Absicht zu verweigern.
    @key 10001677/p117a/abs4/satz2 -/
def anzuhoeren117a (sollVerweigert : Bool) : List String :=
  if sollVerweigert then ["Bewerber", "Notar"] else []

/-- Ein Muster: erstmalig, 30 Jahre, alles erfüllt, Zulassungsantrag 2026. -/
def musterBewerber117a : Bewerber :=
  ⟨⟨1996, 6, 1⟩, .erstmalig, true, .ja, .ja, 5, .am ⟨2026, 1, 15⟩⟩

/-- Die Fassung ab April 2026 gilt für Anträge ab Juli 2025: 49 Jahre gehen, 50 nicht; fünf Monate genügen, vier nicht. -/
theorem grenze_neu_117a :
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with geburt := ⟨1976, 6, 3⟩ } = some .ja ∧
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with geburt := ⟨1976, 6, 1⟩ } = some .nein ∧
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with praxisMonate := 4 } = some .nein ∧
    voraussetzungen117a ⟨2026, 4, 23⟩ { musterBewerber117a with geburt := ⟨1980, 1, 1⟩ } = some .nein ∧
    voraussetzungen117a ⟨2026, 4, 24⟩ { musterBewerber117a with geburt := ⟨1980, 1, 1⟩ } = some .ja ∧
    voraussetzungen117a ⟨2016, 12, 31⟩ musterBewerber117a = none := by
  decide

/-- Am Vortag des 50. Geburtstags hängt die Antwort an der Lesart der Vollendung. -/
theorem alter_am_vortag_offen_117a :
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with geburt := ⟨1976, 6, 2⟩ } = some .offen := by
  decide

/-- Wer bis Ende 2016 die Gerichtspraxis beantragt hatte, braucht fünf Monate, wer bis Juni 2025 beantragt hatte, sieben; bei dieser Gruppe ist die Altersgrenze zwischen 35 und 50 offen. -/
theorem uebergang_117a :
    praxisErfuellt117a ⟨2026, 6, 1⟩ { musterBewerber117a with zulassung := .am ⟨2025, 6, 30⟩, praxisMonate := 6 } = .nein ∧
    praxisErfuellt117a ⟨2026, 6, 1⟩ { musterBewerber117a with zulassung := .am ⟨2025, 7, 1⟩, praxisMonate := 6 } = .ja ∧
    praxisErfuellt117a ⟨2026, 6, 1⟩ { musterBewerber117a with zulassung := .am ⟨2016, 12, 31⟩, praxisMonate := 5 } = .ja ∧
    praxisErfuellt117a ⟨2026, 6, 1⟩ { musterBewerber117a with zulassung := .unbekannt, praxisMonate := 5 } = .offen ∧
    praxisErfuellt117a ⟨2025, 6, 30⟩ { musterBewerber117a with praxisMonate := 7 } = .ja ∧
    praxisErfuellt117a ⟨2025, 6, 30⟩ { musterBewerber117a with praxisMonate := 6 } = .nein ∧
    altersgrenzeMoeglich117a ⟨2026, 6, 1⟩ (.am ⟨2025, 6, 30⟩) = [35, 50] ∧
    alterErfuellt117a ⟨2026, 6, 1⟩ { musterBewerber117a with geburt := ⟨1986, 1, 1⟩, zulassung := .am ⟨2025, 6, 30⟩ } = .offen := by
  decide

/-- Die neuerliche Eintragung braucht keinen Praxisnachweis; nach der Grenze braucht sie zwölf Monate bisheriger Eintragung. -/
theorem neuerlich_ohne_praxis_117a :
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with art := .neuerlich 12, praxisMonate := 0, geburt := ⟨1960, 1, 1⟩ } = some .ja ∧
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with art := .neuerlich 11, praxisMonate := 0, geburt := ⟨1960, 1, 1⟩ } = some .nein ∧
    voraussetzungen117a ⟨2026, 6, 1⟩ { musterBewerber117a with art := .neuerlich 0, praxisMonate := 0 } = some .ja := by
  decide

/-- Der wichtige Grund erlaubt die Verweigerung; die soziale Eignung ist ab August 2024 eigenes Beispiel, davor offen. -/
theorem verweigerung_117a :
    eintragungSchritt117a ⟨2026, 6, 1⟩ musterBewerber117a ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ = some .darfVerweigern ∧
    eintragungSchritt117a ⟨2024, 7, 31⟩ { musterBewerber117a with praxisMonate := 7 } ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ = some .offen ∧
    eintragungSchritt117a ⟨2024, 7, 31⟩ { musterBewerber117a with praxisMonate := 7 } ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = some .keinGrund ∧
    eintragungSchritt117a ⟨2024, 7, 31⟩ { musterBewerber117a with praxisMonate := 7 } ⟨.offen, .nein, .nein, .nein, .nein, .nein⟩ = some .offen ∧
    eintragungSchritt117a ⟨2024, 8, 1⟩ { musterBewerber117a with praxisMonate := 7 } ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ = some .darfVerweigern ∧
    eintragungSchritt117a ⟨2026, 6, 1⟩ musterBewerber117a ⟨.nein, .nein, .nein, .nein, .nein, .offen⟩ = some .offen ∧
    eintragungSchritt117a ⟨2026, 6, 1⟩ { musterBewerber117a with staatsangehoerig := false } {} = some .ausgeschlossen ∧
    eintragungSchritt117a ⟨2026, 6, 1⟩ { musterBewerber117a with ehrenhaft := .offen } {} = some .offen ∧
    wichtigerGrund117a ⟨2026, 6, 1⟩ ⟨.nein, .nein, .ja, .nein, .nein, .nein⟩ = .ja ∧
    wichtigerGrund117a ⟨2026, 6, 1⟩ ⟨.nein, .nein, .nein, .ja, .nein, .nein⟩ = .ja ∧
    wichtigerGrund117a ⟨2026, 6, 1⟩ ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ = .ja ∧
    wichtigerGrund117a ⟨2026, 6, 1⟩ ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩ = .ja := by
  decide

/-- Gesundheitsdaten nur zur Eignungsbeurteilung; die Anhörung trifft Bewerber und Notar. -/
theorem daten_und_anhoerung_117a :
    gesundheitsdaten117a ⟨2026, 1, 1⟩ true .ja = some .ja ∧ gesundheitsdaten117a ⟨2026, 1, 1⟩ false .ja = some .nein ∧
    gesundheitsdaten117a ⟨2024, 7, 31⟩ true .ja = none ∧ anzuhoeren117a true = ["Bewerber", "Notar"] ∧ anzuhoeren117a false = [] := by
  decide

/-- Die Praxisdauer je Zulassungstag und Wirksamkeitstag, an beiden Seiten jeder Grenze. -/
theorem praxis_grenzen_117a :
    praxisMoeglich117a ⟨2025, 6, 30⟩ (.am ⟨2026, 1, 1⟩) = [7] ∧ praxisMoeglich117a ⟨2025, 7, 1⟩ (.am ⟨2026, 1, 1⟩) = [5] ∧
    praxisMoeglich117a ⟨2026, 1, 1⟩ (.am ⟨2016, 12, 31⟩) = [5] ∧ praxisMoeglich117a ⟨2026, 1, 1⟩ (.am ⟨2017, 1, 1⟩) = [7] ∧
    praxisMoeglich117a ⟨2026, 1, 1⟩ (.am ⟨2025, 6, 30⟩) = [7] ∧ praxisMoeglich117a ⟨2026, 1, 1⟩ (.am ⟨2025, 7, 1⟩) = [5] ∧
    praxisMoeglich117a ⟨2025, 1, 1⟩ .unbekannt = [5, 7, 7] ∧ praxisMoeglich117a ⟨2026, 1, 1⟩ .unbekannt = [5, 7, 5] := by
  decide

/-- Die Altersgrenzen an beiden Seiten der Stichtage. -/
theorem alter_grenzen_117a :
    altersgrenzeMoeglich117a ⟨2026, 4, 23⟩ .unbekannt = [35] ∧ altersgrenzeMoeglich117a ⟨2026, 4, 24⟩ .unbekannt = [35, 50] ∧
    altersgrenzeMoeglich117a ⟨2026, 4, 24⟩ (.am ⟨2025, 6, 30⟩) = [35, 50] ∧ altersgrenzeMoeglich117a ⟨2026, 4, 24⟩ (.am ⟨2025, 7, 1⟩) = [50] := by
  decide

/-- Vor den gelesenen Fassungen keine Antwort. -/
theorem stichtage_117a :
    voraussetzungen117a ⟨2016, 12, 31⟩ musterBewerber117a = none ∧ (voraussetzungen117a ⟨2017, 1, 1⟩ musterBewerber117a).isSome = true ∧
    gesundheitsdaten117a ⟨2024, 7, 31⟩ true .ja = none ∧ gesundheitsdaten117a ⟨2024, 8, 1⟩ true .ja = some .ja := by
  decide

end AustrianLawLean.NO.KandidatenEintragung
