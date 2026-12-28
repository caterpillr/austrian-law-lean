import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreich: Antrag, Entscheidungsfrist, Neubemessung, Zuständigkeit und Rechtsschutz (§§ 21, 25, 27, 39 bis 42 NÖ SAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. NÖ Sozialhilfe-Ausführungsgesetz (NÖ SAG, Gesetzesnummer `20001239`). Dokumentnummern:
§ 21 (`LNO40052376`, ab 18. November 2020), § 25 (`LNO40042706`), § 27 (`LNO40042708`), § 39 (`LNO40042720`), § 40
(`LNO40042721`), § 41 (`LNO40042722`), § 42 (`LNO40042723`), alle übrigen ab 1. Jänner 2020.

Zitate (wörtlich, Auszüge):
* **§ 21 Abs 2** (`LNO40052376`): „durch die Hilfe suchende Person, soweit sie volljährig und entscheidungsfähig ist“
* **§ 21 Abs 2** (`LNO40052376`): „jeweils auch ohne Nachweis der Bevollmächtigung, wenn keine Zweifel über Bestand und Umfang der Vertretungsbefugnis bestehen.“
* **§ 25 Abs 1** (`LNO40042706`): „spätestens drei Monate nach dessen Einlangen ein schriftlicher Bescheid zu erlassen.“
* **§ 25 Abs 3** (`LNO40042706`): „Keine Verpflichtung zur Erlassung eines Bescheides besteht im Fall der Änderung oder Neubemessung von Dauerleistungen“
* **§ 27 Abs 1** (`LNO40042708`): „fallen Voraussetzungen weg, ist die Leistung mit schriftlichem Bescheid rückwirkend einzustellen.“
* **§ 41 Abs 1** (`LNO40042722`): „kann ein Beschwerdeverzicht nicht wirksam abgegeben werden.“
* **§ 42** (`LNO40042723`): „binnen sechs Wochen ab Zustellung beim Verwaltungsgerichtshof Revision zu erheben.“

## Geltungsbeginn

§ 21 gilt in der modellierten Fassung seit dem 18. November 2020; die Fassung davor lautete in Abs 2 anders (unter anderem eine
lit. c zur Erwachsenenvertretung), für diese Tage gibt `antragsrecht` `none`. Die Funktionen mit einem Datum rechnen seit dem
1. Jänner 2020 (§ 51 Abs 1); die ohne Datum (Zustellung, Angaben, Haushalt, Zuständigkeit, Rechtsschutz) beschreiben die
genannte Fassung. Vom 22. März bis 30. April 2020 waren Fristen unterbrochen (COVID-19-VwBG); Fristen, die diese Zeit berühren, rechnet das
Modul nicht (`none`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "SHG AusführungsG NÖ 2020 §N" --gericht Vwgh` für §§ 21, 25, 27 und 40: je 0
Rechtssätze (bei § 27 auch mit `--entscheidungstexte` 0). Zu § 27 führt das RIS 39 Entscheidungen des Landesverwaltungsgerichts
Niederösterreich (`--gericht Lvwg`); zwei davon sind gelesen:

* **LVwG NÖ 24. 1. 2023, LVwG-AV-792/001-2022** (ECLI:AT:LVWGNI:2023:LVwG.AV.792.001.2022): Die Neubemessung wegen nachträglich
  zugesprochenen Wohnzuschusses und höherer AMS-Leistung war dem Grunde nach zu Recht. Das Erkenntnis führt aus dem Motivenbericht
  (Ltg.-690/A-1/50-2019, S. 43) an, die Neubemessung sei ‚mit dem Zeitpunkt vorzunehmen, in welchen die die Neubemessung bzw.
  Einstellung erforderlich machende Sachverhaltsänderung eingetreten ist‘ (die Materialien selbst sind nicht gelesen).
* **LVwG NÖ 10. 4. 2025, LVwG-AV-177/001-2025** (ECLI:AT:LVWGNI:2025:LVwG.AV.177.001.2025): Eine Einstellung wirkt erst ab dem Tag, an dem
  die Voraussetzung wegfiel (dort nach Ablauf einer gerichtlichen Frist zur Verfolgung von Unterhalt). Die in § 29 Abs 2 genannten
  Gründe der Rückerstattung hält es für bloß beispielhaft.

## Annahmen

* Das Ende der Entscheidungsfrist des § 25 Abs 1 ist zwischen dem rechnerischen Tag und dem nach § 33 Abs 2 AVG verschobenen offen.
* Die Revisionsfrist des § 42 ist eine Verfahrensfrist (§ 33 Abs 2 AVG, *Lesart*).
* Die Tage sind gültige Kalendertage.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 40 Abs 1 nennt Hauptwohnsitz „und“ tatsächlichen dauernden Aufenthalt; welcher bei Auseinanderfallen entscheidet, sagt der
  Satz nicht. Das Modell gibt dann `offen`.

## Nicht modelliert

* Ob die Person überhaupt anspruchsberechtigt ist (§§ 4 und 5, `NOeSHAG.Berechtigung`): vorausgesetzt.
* § 50 Abs 6 und 7 (Neubemessung und Einstellung alter Dauerleistungen bis 2021).
* @nicht-modelliert 20001239/p41/abs3: Mitwirkungspflicht im Beschwerdeverfahren; die Folgen in `NOeSHAG.Kuerzung`.
* @nicht-modelliert 20001239/p21/abs1: Gewährung auf Antrag oder, wenn der Behörde Umstände bekannt werden, von Amts wegen;
  ohne eigene Rechnung.
* @nicht-modelliert 20001239/p21/abs6: Beispielhafte Liste der Nachweise, die die Behörde verlangen kann.
* @nicht-modelliert 20001239/p21/abs7: Entfall der Vorlage, soweit die Behörde die Tatsachen aus Registern erheben kann.
* §§ 22 bis 24 (Stellungnahme der Gemeinde, Information, Mitwirkung; die Folge der Nichtmitwirkung in `NOeSHAG.Kuerzung`), § 30
  (Kontrolle; keine Frist im Gesetz).
* § 27 Abs 1: Ab welchem Tag rückwirkend neu zu bemessen ist, sagt der Text nicht. Nach den Materialien, wie sie das
  Landesverwaltungsgericht wiedergibt und in einem Fall anwendet (oben), ab dem Tag der Sachverhaltsänderung; eine Funktion rechnet
  das nicht.
* Die Säumnisbeschwerde (§ 8 VwGVG) und die Revision anderer als der Landesregierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 25, 27, 39 bis 42 NÖ SAG | `bescheidpflicht_dauerleistung`, `minderjaehrig_kein_eigener_antrag`

namespace AustrianLawLean.NOeSHAG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- § 51 Abs 1: Das Gesetz gilt seit dem 1. Jänner 2020. -/
def gilt (t : Datum) : Bool := Datum.le ⟨2020, 1, 1⟩ t

/-- Berührt eine Frist vom Tag `von` bis zum rechnerischen Ende `bis` die Unterbrechung vom 22. März bis 30. April 2020? Ein
    rechnerisches Ende am Samstag, 21. März 2020, verschöbe sich auf den 23. März und damit in die Unterbrechung; es zählt mit. -/
def covidBeruehrt (von bis : Datum) : Bool := Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 21⟩ bis

/-! ## § 21: Antrag -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Die Hilfe suchende Person selbst. -/
  | selbst (volljaehrig : Bool) (entscheidungsfaehig : Wertung)
  /-- Gesetzliche oder bevollmächtigte Vertretung. -/
  | vertretung (bevollmaechtigtOderGesetzlich : Bool)
  /-- Familienmitglied oder Angehörige. -/
  | angehoerige (imGemeinsamenHaushalt familienmitgliedOderAngehoerig : Bool) (keineZweifel : Wertung)
  deriving DecidableEq, Repr

/-- § 21 Abs 2: Darf diese Person den Antrag stellen? Bei Angehörigen ohne Nachweis der Bevollmächtigung nur im gemeinsamen
    Haushalt und wenn keine Zweifel an der Vertretungsbefugnis bestehen. `none` vor dem 18. November 2020 (andere Fassung).
    @key 20001239/p21/abs2 -/
def antragsrecht (antragstag : Datum) : Antragsteller → Option Wertung
  | a =>
    if !Datum.le ⟨2020, 11, 18⟩ antragstag then none
    else some (match a with
      | .selbst v e => Wertung.und (Wertung.ofBool v) e
      | .vertretung b => Wertung.ofBool b
      | .angehoerige h f z => Wertung.und (Wertung.ofBool (h && f)) z)

/-- Minderjährige können nicht selbst beantragen, auch wenn sie entscheidungsfähig sind. -/
theorem minderjaehrig_kein_eigener_antrag (e : Wertung) (t : Datum) (h : Datum.le ⟨2020, 11, 18⟩ t = true) :
    antragsrecht t (.selbst false e) = some .nein := by
  cases e <;> simp [antragsrecht, h, Wertung.und, Wertung.ofBool]

theorem antragsrecht_beispiele_noesag :
    antragsrecht ⟨2026, 1, 1⟩ (.selbst true .ja) = some .ja ∧
      antragsrecht ⟨2026, 1, 1⟩ (.selbst true .offen) = some .offen ∧
      antragsrecht ⟨2026, 1, 1⟩ (.vertretung true) = some .ja ∧
      antragsrecht ⟨2026, 1, 1⟩ (.angehoerige true true .ja) = some .ja ∧
      antragsrecht ⟨2026, 1, 1⟩ (.angehoerige false true .ja) = some .nein ∧
      antragsrecht ⟨2026, 1, 1⟩ (.angehoerige true false .ja) = some .nein ∧
      antragsrecht ⟨2026, 1, 1⟩ (.angehoerige true true .offen) = some .offen ∧
      antragsrecht ⟨2020, 11, 17⟩ (.selbst true .ja) = none ∧
      antragsrecht ⟨2020, 11, 18⟩ (.selbst true .ja) = some .ja := by decide +kernel

/-- § 21 Abs 3: Wer bei einem gemeinsamen Antrag die Zustellung für alle erhält: die genannte Person, sonst die an erster Stelle
    genannte. `none`, wenn niemand genannt ist.
    @key 20001239/p21/abs3 -/
def zustellbevollmaechtigt (antragsteller : List String) (genannt : Option String) : Option String :=
  match genannt with
  | some g => some g
  | none => antragsteller.head?

theorem zustellung_beispiele_noesag :
    zustellbevollmaechtigt ["A", "B"] none = some "A" ∧ zustellbevollmaechtigt ["A", "B"] (some "B") = some "B" ∧
      zustellbevollmaechtigt [] none = none := by decide

/-- Wo der Antrag eingebracht wird. -/
inductive Stelle where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | andere
  deriving DecidableEq, Repr

/-- § 21 Abs 4: Gemeinde oder Bezirksverwaltungsbehörde. Bei einer anderen Stelle sagt der Absatz nichts (§ 6 AVG: Weiterleitung
    auf Gefahr des Einschreiters), daher `none`.
    @key 20001239/p21/abs4 -/
def einbringbar : Stelle → Option Bool
  | .gemeinde => some true
  | .bezirksverwaltungsbehoerde => some true
  | .andere => none

theorem einbringung_beispiele_noesag :
    einbringbar .gemeinde = some true ∧ einbringbar .bezirksverwaltungsbehoerde = some true ∧ einbringbar .andere = none := by decide

/-- Die Angaben des § 21 Abs 5: Z 1 Person, Z 2 Staatsangehörigkeit und Geburtsort der Eltern, Z 3 Wohnen, Z 4 Einkommen,
    Z 5 Vermögen, Z 6 Betreuung durch das Arbeitsmarktservice. -/
inductive Angabe where
  | person | eltern | wohnen | einkommen | vermoegen | arbeitsmarkt
  deriving DecidableEq, Repr

/-- § 21 Abs 5: Sind die Angaben für eine Person im gemeinsamen Haushalt zu machen? Z 2 und Z 6 nur für Personen, die eine
    Leistung beantragen; die übrigen für alle im Haushalt.
    @key 20001239/p21/abs5 -/
def angabeNoetig (beantragt : Bool) : Angabe → Bool
  | .eltern => beantragt
  | .arbeitsmarkt => beantragt
  | _ => true

theorem angaben_beispiele_noesag :
    angabeNoetig false .eltern = false ∧ angabeNoetig false .arbeitsmarkt = false ∧ angabeNoetig false .einkommen = true ∧
      angabeNoetig false .person = true ∧ angabeNoetig true .eltern = true ∧ angabeNoetig true .arbeitsmarkt = true := by decide

/-! ## § 25: Entscheidung -/

/-- § 25 Abs 1: Ist der Bescheid am Tag `bescheid` noch innerhalb der drei Monate nach dem Einlangen erlassen? Zwischen dem
    rechnerischen und dem verschobenen Ende `offen`. Die Vorgabe „ohne unnötigen Aufschub“ kommt dazu und ist nicht geprüft.
    `none` vor 2020, wenn die Frist die Unterbrechung 2020 berührt und für einen Bescheid vor dem Einlangen.
    @key 20001239/p25/abs1 -/
def bescheidInFrist (einlangen bescheid : Datum) : Option Wertung :=
  let ende := einlangen.plusMonate 3
  if !gilt einlangen || covidBeruehrt einlangen ende || Datum.lt bescheid einlangen then none
  else some (rechtzeitigMitOderOhneVerschiebung ende bescheid)

theorem bescheidfrist_beispiele :
    bescheidInFrist ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧
      bescheidInFrist ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = some .nein ∧
      bescheidInFrist ⟨2026, 4, 11⟩ ⟨2026, 7, 11⟩ = some .ja ∧
      bescheidInFrist ⟨2026, 4, 11⟩ ⟨2026, 7, 13⟩ = some .offen ∧
      bescheidInFrist ⟨2026, 4, 11⟩ ⟨2026, 7, 14⟩ = some .nein ∧
      bescheidInFrist ⟨2020, 2, 1⟩ ⟨2020, 5, 1⟩ = none ∧
      bescheidInFrist ⟨2019, 12, 1⟩ ⟨2020, 3, 1⟩ = none ∧
      bescheidInFrist ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = none := by decide +kernel

/-- § 25 Abs 2: Ist Soforthilfe mit Mandatsbescheid (§ 57 AVG) zu gewähren? Bei Gefährdung des Lebensunterhalts oder fehlendem
    Schutz bei Krankheit, Schwangerschaft und Entbindung, soweit sie besteht („Wenn und insoweit“: die Höhe ist nicht gerechnet).
    @key 20001239/p25/abs2 -/
def soforthilfe (stichtag : Datum) (lebensunterhaltGefaehrdet ohneKrankenschutz : Wertung) : Option Wertung :=
  if gilt stichtag then some (Wertung.oder lebensunterhaltGefaehrdet ohneKrankenschutz) else none

theorem soforthilfe_beispiele :
    soforthilfe ⟨2026, 1, 1⟩ .ja .offen = some .ja ∧ soforthilfe ⟨2026, 1, 1⟩ .offen .ja = some .ja ∧
      soforthilfe ⟨2026, 1, 1⟩ .nein .nein = some .nein ∧ soforthilfe ⟨2026, 1, 1⟩ .offen .nein = some .offen ∧
      soforthilfe ⟨2019, 1, 1⟩ .ja .ja = none := by decide +kernel

/-! ## §§ 25 Abs 3 und 27: Neubemessung und Einstellung -/

/-- Woher die Änderung kommt. -/
inductive Ursache where
  /-- Das Gesetz oder eine Verordnung darauf wurde geändert. -/
  | rechtsaenderung
  /-- Eine andere regelmäßige gesetzliche Leistung, die als Einkommen gilt, wurde angepasst. -/
  | leistungsanpassung
  /-- Anderes, etwa ein neues Arbeitseinkommen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Was die Änderung bewirkt. -/
inductive Wirkung where
  /-- Die Voraussetzungen haben sich geändert. -/
  | geaendert
  /-- Eine Voraussetzung ist weggefallen. -/
  | weggefallen
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Was von Amts wegen rückwirkend zu geschehen hat. -/
inductive Folge where
  | neubemessen
  | einstellen
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Bei Wegfall einer Voraussetzung einstellen, bei Änderung neu bemessen, gleich woher die Änderung kommt.
    `none` vor 2020.
    @key 20001239/p27/abs1 -/
def folge (stichtag : Datum) : Wirkung → Option Folge
  | w =>
    if !gilt stichtag then none
    else some (match w with
      | .weggefallen => .einstellen
      | .geaendert => .neubemessen)

/-- § 25 Abs 3 und § 27 Abs 1: Muss die Behörde einen Bescheid erlassen? Keine Pflicht bei Änderung oder Neubemessung einer
    Dauerleistung wegen geänderten Rechts oder angepasster anderer Leistungen. Die Einstellung nennt § 25 Abs 3 nicht: Fällt
    eine Voraussetzung weg, bleibt es beim schriftlichen Bescheid des § 27 Abs 1. `none` vor 2020.
    @key 20001239/p25/abs3 -/
def bescheidPflicht (stichtag : Datum) (u : Ursache) (w : Wirkung) (dauerleistung : Bool) : Option Bool :=
  if !gilt stichtag then none
  else some (!(dauerleistung && w == .geaendert && (u == .rechtsaenderung || u == .leistungsanpassung)))

/-- Ohne Bescheid bleibt nur die geänderte Dauerleistung bei Rechtsänderung oder Leistungsanpassung. -/
theorem bescheidpflicht_dauerleistung (tag : Datum) (u : Ursache) (w : Wirkung) (d : Bool)
    (h : bescheidPflicht tag u w d = some false) :
    d = true ∧ w = .geaendert ∧ (u = .rechtsaenderung ∨ u = .leistungsanpassung) := by
  unfold bescheidPflicht at h
  split at h
  · contradiction
  · cases u <;> cases w <;> cases d <;> simp_all

theorem neubemessung_beispiele_noesag :
    folge ⟨2026, 1, 1⟩ .geaendert = some .neubemessen ∧
      folge ⟨2026, 1, 1⟩ .weggefallen = some .einstellen ∧
      folge ⟨2019, 1, 1⟩ .geaendert = none ∧
      bescheidPflicht ⟨2026, 1, 1⟩ .sonstige .geaendert true = some true ∧
      bescheidPflicht ⟨2026, 1, 1⟩ .rechtsaenderung .geaendert true = some false ∧
      bescheidPflicht ⟨2026, 1, 1⟩ .leistungsanpassung .geaendert true = some false ∧
      bescheidPflicht ⟨2026, 1, 1⟩ .rechtsaenderung .weggefallen true = some true ∧
      bescheidPflicht ⟨2026, 1, 1⟩ .leistungsanpassung .geaendert false = some true ∧
      bescheidPflicht ⟨2026, 1, 1⟩ .rechtsaenderung .geaendert false = some true ∧
      bescheidPflicht ⟨2019, 1, 1⟩ .rechtsaenderung .geaendert true = none := by decide +kernel

/-- § 27 Abs 2: Ändert sich die Zahl der Personen der Haushaltsgemeinschaft, sind die Leistungen aller Personen neu zu bemessen.
    `false` heißt: Aus diesem Absatz folgt nichts.
    @key 20001239/p27/abs2 -/
def alleNeuBemessen (vorher nachher : Nat) : Bool := vorher != nachher

theorem haushalt_beispiele : alleNeuBemessen 3 4 = true ∧ alleNeuBemessen 4 3 = true ∧ alleNeuBemessen 3 3 = false := by decide

/-! ## §§ 39 und 40: Zuständigkeit -/

/-- Worüber entschieden wird. -/
inductive Sache where
  /-- Leistungen und sonstige Angelegenheiten des Gesetzes. -/
  | leistung
  /-- Streit zwischen Land und Gemeinde über Kostenbeiträge. -/
  | beitragsstreit
  deriving DecidableEq, Repr

inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- § 39: Die Bezirksverwaltungsbehörde, soweit nichts anderes bestimmt ist (Aufgaben der Landesregierung an anderer Stelle, etwa
    §§ 14 und 44, sind damit nicht erfasst); die Landesregierung bei Streit zwischen Land und
    Gemeinde über Kostenbeiträge. Andere Sonderzuständigkeiten sind nicht geprüft.
    @key 20001239/p39/abs1
    @key 20001239/p39/abs2 -/
def sachlich : Sache → Behoerde
  | .leistung => .bezirksverwaltungsbehoerde
  | .beitragsstreit => .landesregierung

theorem sachlich_beispiele : sachlich .leistung = .bezirksverwaltungsbehoerde ∧ sachlich .beitragsstreit = .landesregierung := by
  decide

/-- § 40 Abs 1: Die örtliche Zuständigkeit richtet sich nach Hauptwohnsitz und dauerndem Aufenthalt (je als Bezirk). Stimmen sie
    überein oder fehlt einer, gilt der bekannte (*Lesart*: der Satz nennt beide); fallen sie auseinander, ist es offen (`none`), ebenso ohne beides.
    @key 20001239/p40/abs1 -/
def oertlich (hauptwohnsitz aufenthalt : Option String) : Option String :=
  match hauptwohnsitz, aufenthalt with
  | some h, some a => if h = a then some h else none
  | some h, none => some h
  | none, some a => some a
  | none, none => none

/-- § 40 Abs 2: Zuständig handelt die Behörde ohnehin. Eine andere Bezirksverwaltungsbehörde hat bei Gefahr im Verzug nur die in
    ihrem örtlichen Wirkungsbereich notwendigen und unaufschiebbaren Maßnahmen nach dem 3. Abschnitt zu treffen (und die
    zuständige zu verständigen). `false` heißt: Aus Abs 1 und 2 folgt keine Befugnis.
    @key 20001239/p40/abs2 -/
def darfHandeln (zustaendig gefahrImVerzug imEigenenBereich unaufschiebbarNach3Abschnitt : Bool) : Bool :=
  zustaendig || (gefahrImVerzug && imEigenenBereich && unaufschiebbarNach3Abschnitt)

theorem oertlich_beispiele :
    oertlich (some "Baden") (some "Baden") = some "Baden" ∧ oertlich (some "Baden") (some "Tulln") = none ∧
      oertlich (some "Baden") none = some "Baden" ∧ oertlich none (some "Tulln") = some "Tulln" ∧ oertlich none none = none ∧
      darfHandeln false true true true = true ∧ darfHandeln false false true true = false ∧
      darfHandeln false true false true = false ∧ darfHandeln false true true false = false ∧
      darfHandeln true false false false = true := by decide

/-- § 40 Abs 3: Für Bescheide über den Kostenersatz: der Hauptwohnsitz, in Ermangelung eines solchen der Aufenthalt, sonst der
    Bezirk, in dem Leistungen gewährt werden oder wurden.
    @key 20001239/p40/abs3 -/
def kostenersatzZustaendig (hauptwohnsitz aufenthalt leistungsbezirk : Option String) : Option String :=
  hauptwohnsitz.or (aufenthalt.or leistungsbezirk)

/-- Der Hauptwohnsitz geht vor (ausgewiesen: folgt aus der Definition). -/
theorem kostenersatz_hauptwohnsitz_geht_vor (h : String) (a l : Option String) :
    kostenersatzZustaendig (some h) a l = some h := rfl

theorem kostenersatz_beispiele_noesag :
    kostenersatzZustaendig none (some "Tulln") (some "Baden") = some "Tulln" ∧
      kostenersatzZustaendig none none (some "Baden") = some "Baden" ∧ kostenersatzZustaendig none none none = none := by decide

/-! ## §§ 41 und 42: Rechtsschutz -/

/-- § 41 Abs 1: Ist ein Beschwerdeverzicht wirksam? Im Verfahren über die Zuerkennung nein; für andere Verfahren sagt der Absatz
    nichts (`offen`).
    @key 20001239/p41/abs1 -/
def beschwerdeverzichtWirksam (zuerkennungsverfahren : Bool) : Wertung :=
  if zuerkennungsverfahren then .nein else .offen

/-- § 41 Abs 2: Hat die Beschwerde gegen einen Bescheid aufschiebende Wirkung? Gegen Bescheide über die Zuerkennung nein; für
    andere sagt der Absatz nichts.
    @key 20001239/p41/abs2 -/
def aufschiebendeWirkung (zuerkennungsbescheid : Bool) : Wertung := if zuerkennungsbescheid then .nein else .offen

theorem rechtsschutz_beispiele_noesag :
    beschwerdeverzichtWirksam true = .nein ∧ beschwerdeverzichtWirksam false = .offen ∧
      aufschiebendeWirkung true = .nein ∧ aufschiebendeWirkung false = .offen := by decide

/-- § 42: Letzter Tag der Amtsrevision der Landesregierung: sechs Wochen ab Zustellung, nach § 33 Abs 2 AVG verschoben. Der Postlauf zählt nicht mit (§ 33 Abs 3 AVG): Es genügt die
    Aufgabe zur Post am letzten Tag. `none`
    vor 2020 und wenn die Frist die Unterbrechung 2020 berührt.
    @key 20001239/p42 -/
def revisionEnde (zustellung : Datum) : Option Ende :=
  let ende := zustellung.plusTage 42
  if !gilt zustellung || covidBeruehrt zustellung ende then none
  else some (Regel.avg33.ende (argKalender .offen) ende.toTag)

theorem revision_beispiele_noesag :
    revisionEnde ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 4, 13⟩)) ∧
      revisionEnde ⟨2026, 5, 16⟩ = some (.am (Datum.toTag ⟨2026, 6, 29⟩)) ∧
      revisionEnde ⟨2020, 3, 1⟩ = none ∧ revisionEnde ⟨2020, 2, 8⟩ = none ∧ revisionEnde ⟨2019, 12, 1⟩ = none := by decide +kernel

end AustrianLawLean.NOeSHAG.Verfahren
