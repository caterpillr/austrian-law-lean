import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Welche Polizeibehörde ist zuständig? (§§ 1 bis 5, 6 bis 15 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 1 (`NOR12063303`), § 2 (`NOR12063304`) und § 3 (`NOR12063305`) in Kraft ab 1. Mai 1993,
§ 4 (`NOR40139176`), § 8 (`NOR40139180`), § 10 (`NOR40139182`) und § 12 (`NOR40139183`) in Kraft ab 1. September 2012, § 5 (`NOR40185351`) in Kraft ab 1. Jänner 2017,
§ 6 (`NOR40236089`) in Kraft ab 1. Dezember 2021, § 7 (`NOR40202100`) in Kraft ab 25. Mai 2018, § 9 (`NOR40162531`) in Kraft ab 1. Juli 2014, § 11 (`NOR40093223`) in Kraft ab 1. Jänner 2008,
§ 13 (`NOR40139184`) und § 14a (`NOR40154238`) in Kraft ab 1. Jänner 2014, § 14 (`NOR40185352`) in Kraft ab 1. August 2016, § 15 (`NOR40139188`) in Kraft ab 1. September 2012.

* **In 15 Städten** ist die Landespolizeidirektion die Sicherheitsbehörde, etwa in Wien, Graz und Linz. Überall sonst ist es die Bezirksverwaltungsbehörde.
* **Darüber** stehen die Landespolizeidirektion und das Innenministerium.
* **Verlorene Sachen:** Dafür ist in jeder Gemeinde der Bürgermeister die Fundbehörde.
* **Beschwerden** gegen Bescheide der Sicherheitspolizei entscheidet das Landesverwaltungsgericht.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 1 bis 10, 14 und 14a SPG; die neuesten und die meistzitierten Rechtssätze gelesen. Zu §§ 11, 12 und 15 wurde nicht gesucht, zu § 13 nur beim VfGH.

* **VwGH 2003/01/0596** (Dokumentnummer `JWR_2003010596_20060321X02`): »Behördenhandeln im Rahmen der Straßenpolizei und im Dienste der Strafjustiz gehört nicht zur Sicherheitspolizei und damit nicht zur "Sicherheitsverwaltung"«.
  Eine Amtshandlung kann aber beides zugleich sein.
* **VwGH 99/01/0427** (Dokumentnummer `JWR_1999010427_20001115X02`): Die Sicherheitspolizei »umfasst nämlich nur die Abwehr allgemeiner, nicht bereichsspezifischer Gefahren«.
* **VwGH Ro 2025/01/0005** (`ECLI:AT:VWGH:2026:RO2025010005.J02`): Kommen mehrere Behörden in Betracht, zählt ein Betretungsverbot zu jener, in deren Gebiet »die Ausübung von Befehlsgewalt begonnen wurde«.
* **VwGH 2013/01/0059** (Dokumentnummer `JWR_2013010059_20130529X02`): Für die örtliche Zuständigkeit bei Bescheiden gelten »die subsidiär heranzuziehenden Bestimmungen des § 3 AVG«.
* **VwGH Ra 2025/03/0051** (`ECLI:AT:VWGH:2026:RA2025030051.L01`), zum Waffengesetz: »Polizeischüler, die noch nicht die zwölfmonatige Basisausbildung absolviert haben«, zählen noch nicht zu den Organen, die § 22 Abs 2 Z 2 WaffG beim Waffenpass begünstigt.
* **VfGH B1590/03 ua** (Dokumentnummer `JFR_09948785_03B01590_01`), zu § 13: Karteien über Anzeigen gehören nicht bloß zum inneren Dienst. Es gelten die Regeln der §§ 51 ff über personenbezogene Daten.

## Befunde

* **Vorarlberg** (`spg_polizeistaedte`): Dort gibt es keine Stadt, in der die Landespolizeidirektion erste Instanz ist. Zuständig ist überall die Bezirksverwaltungsbehörde.
* **Verkehrskontrolle** (`spg_sicherheitsverwaltung`): Sie gehört nicht zur Sicherheitsverwaltung, obwohl dieselben Beamten sie durchführen. Das ist wichtig für die Rechte des Betroffenen (siehe `SPG.RechteBetroffener`).
* **Fremde Beamte** (`spg_fremder_sprengel`): Handeln Beamte ausnahmsweise außerhalb ihres Gebiets, zählt das als Handeln der dort zuständigen Behörde. An sie richtet sich dann auch eine Beschwerde.
* **Chef der Landespolizei** (`spg_landespolizeidirektor`): Er braucht einen Hochschulabschluss, und der Landeshauptmann muss der Bestellung zustimmen. Bei den Stellvertretern wird er nur angehört.

## Auslegung

* **Behörde und Person:** Das Modell nennt die Behörde, nicht die Dienststelle, bei der man Anzeige erstattet. Eine Anzeige nimmt jede Polizeiinspektion an.
* **Polizeischüler:** Die Entscheidung Ra 2025/03/0051 betrifft den Waffenpass. Ob Polizeischüler nach § 5 Abs 2 SPG schon Organe sind, beantwortet das Modell nicht.
* **Flughafen Wien-Schwechat:** Auch die Teile in Fischamend, Klein-Neusiedl und Schwadorf gehören zum Gebiet der Landespolizeidirektion, der Rest dieser Gemeinden nicht.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p1: Gegenstand des Gesetzes.
* @nicht-modelliert p5/abs1, p5/abs3, p5/abs4, p5/abs5, p5/abs6, p5/abs7: Aufbau des Exekutivdienstes, der Wachkörper und der Einsatzzentralen.
* @nicht-modelliert p6: Aufbau des Innenministeriums und Sondereinheiten.
* @nicht-modelliert p7/abs1/satz1, p7/abs1/satz2, p7/abs1/satz3, p7/abs2, p7/abs3, p7/abs4, p7/abs5: Sitz, Titel, innerer Dienst, ärztlicher Dienst und Mitteilung von Weisungen.
* @nicht-modelliert p9/abs2, p9/abs3: Unterstellung der Beamten und der Gemeindewache durch Verordnung.
* @nicht-modelliert p10, p11, p12, p13: Kommanden, Sicherheitsakademie, Geschäftseinteilung und Kanzleiordnung.
* @nicht-modelliert p14/abs2/satz2: Anhörung der Landesregierung vor einem Vorbehalt.
* @nicht-modelliert p15: Berichte an die vorgesetzte Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5, 6 bis 15 SPG, VwGH 2003/01/0596, 99/01/0427, Ro 2025/01/0005, 2013/01/0059, Ra 2025/03/0051 | `spg_polizeistaedte`, `spg_polizeistaedte_land`, `spg_instanzen`, `spg_sicherheitsverwaltung`, `spg_fremder_sprengel`, `spg_landespolizeidirektor`, `spg_organe`, `spg_gemeindewache`, `spg_fundbehoerde`

namespace AustrianLawLean.SPG.Behoerden

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Behörden -/

inductive Land where
  | burgenland | kaernten | niederoesterreich | oberoesterreich | salzburg | steiermark | tirol | vorarlberg | wien
  deriving DecidableEq, Repr

/-- Die Orte, die § 8 nennt. -/
inductive Polizeistadt where
  | eisenstadt | rust | graz | leoben | innsbruck | klagenfurt | villach | linz | steyr | wels | salzburg | sanktPoelten | wienerNeustadt | schwechat | wien
  /-- Die Teile des Flughafens Wien-Schwechat in Fischamend, Klein-Neusiedl und Schwadorf. -/
  | flughafenteil
  deriving DecidableEq, Repr

def Polizeistadt.land : Polizeistadt → Land
  | .eisenstadt | .rust => .burgenland
  | .graz | .leoben => .steiermark
  | .innsbruck => .tirol
  | .klagenfurt | .villach => .kaernten
  | .linz | .steyr | .wels => .oberoesterreich
  | .salzburg => .salzburg
  | .sanktPoelten | .wienerNeustadt | .schwechat | .flughafenteil => .niederoesterreich
  | .wien => .wien

inductive Ort where
  | stadt (s : Polizeistadt)
  /-- Jeder andere Ort in diesem Land. In Wien gibt es keinen: Ganz Wien fällt unter § 8. -/
  | andererOrt (l : Land) (nichtWien : l ≠ .wien := by decide)
  deriving DecidableEq, Repr

inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  | innenministerium
  deriving DecidableEq, Repr

/-- § 2 Abs 1, §§ 8, 9 Abs 1, § 14 Abs 1 Satz 1: Wer ist Sicherheitsbehörde erster Instanz? Andere Bundesgesetze können etwas anderes bestimmen.
    * @key p2/abs1
    * @key p8/t1/satz1
    * @key p8/z1
    * @key p8/z2
    * @key p8/z3
    * @key p8/z4
    * @key p8/z5
    * @key p8/z6
    * @key p8/z7
    * @key p8/z8
    * @key p9/abs1
    * @key p14/abs1/satz1 -/
def Ort.ersteInstanz : Ort → Behoerde
  | .stadt _ => .landespolizeidirektion
  | .andererOrt .. => .bezirksverwaltungsbehoerde

/-- § 4 Abs 1 und 2: Welche Behörde steht darüber?
    * @key p4/abs1
    * @key p4/abs2 -/
def Behoerde.vorgesetzte : Behoerde → Option Behoerde
  | .bezirksverwaltungsbehoerde => some .landespolizeidirektion
  | .landespolizeidirektion => some .innenministerium
  | .innenministerium => none

/-- Ob sich eine vorgesetzte Behörde die Sache vorbehalten hat. -/
inductive Vorbehalt where
  | keiner
  /-- Eine schon laufende Amtshandlung, durch Weisung (Abs 1). `neueWeisung`: Danach hat sie die untere Behörde wieder angewiesen. -/
  | amtshandlung (neueWeisung : Bool)
  /-- Bestimmte Angelegenheiten für ein ganzes Bundesland (Abs 2), solange der Vorbehalt gilt. -/
  | angelegenheit
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Satz 2 und 3, Abs 2 Satz 1: Darf die untere Behörde in dieser Sache selbst handeln?
    Den Vorbehalt nach Abs 1 muss die angewiesene Behörde im Akt festhalten und der vorgesetzten eine Kopie schicken.
    * @key p14/abs1/satz2
    * @key p14/abs1/satz3
    * @key p14/abs2/satz1 -/
def darfWeiterHandeln : Vorbehalt → Bool
  | .keiner => true
  | .amtshandlung neueWeisung => neueWeisung
  | .angelegenheit => false

/-- § 14 Abs 3: Dürfen Beamte außerhalb ihres Gebiets handeln? `niemandRechtzeitig`: Keine zuständige Behörde kann rechtzeitig handeln. `raschUndZweckmaessig`: Es dient sonst einer raschen und zweckmäßigen Besorgung.
    * @key p14/abs3/satz1 -/
def darfAusserhalbHandeln (niemandRechtzeitig raschUndZweckmaessig : Wertung) : Wertung := oder niemandRechtzeitig raschUndZweckmaessig

/-- § 14 Abs 4: Darf die unterstellte Gemeindewache außerhalb der Gemeinde handeln? Das Bezirkspolizeikommando muss es sofort erfahren.
    * @key p14/abs4/satz1
    * @key p14/abs4/satz2 -/
def gemeindewacheDarfAusserhalb (unterstellt imRahmenDerVerordnung : Bool) (sonstZuSpaet : Wertung) : Wertung := und (ofBool (unterstellt && imRahmenDerVerordnung)) sonstZuSpaet

/-- § 14 Abs 3 Satz 2: Welcher Behörde wird die Amtshandlung zugerechnet? Der am Ort der Amtshandlung zuständigen; der Beamte muss sie sofort benachrichtigen. Woher er kommt, ändert daran nichts.
    * @key p14/abs3/satz2 -/
def zurechnung (ort _herkunft : Ort) : Behoerde := ort.ersteInstanz

/-! ## Was Sicherheitsverwaltung ist -/

inductive Sachgebiet where
  /-- Öffentliche Ruhe, Ordnung und Sicherheit und erste allgemeine Hilfeleistung. -/
  | sicherheitspolizei
  /-- Etwa ungebührlicher Lärm; Sache der Gemeinde. -/
  | oertlicheSicherheitspolizei
  | passwesen
  | meldewesen
  | fremdenpolizei
  | grenzkontrolle
  | waffenUndSprengmittel
  | pressewesen
  | vereineUndVersammlungen
  /-- Straßenpolizei, etwa die Verkehrskontrolle. -/
  | strassenpolizei
  /-- Aufklärung von Straftaten nach der Strafprozessordnung. -/
  | kriminalpolizei
  deriving DecidableEq, Repr

/-- § 2 Abs 2, § 3, VwGH 2003/01/0596: Gehört das Gebiet zur Sicherheitsverwaltung?
    * @key p2/abs2
    * @key p3/t1 -/
def Sachgebiet.sicherheitsverwaltung : Sachgebiet → Bool
  | .strassenpolizei | .kriminalpolizei | .oertlicheSicherheitspolizei => false
  | _ => true

/-- § 14a: Wer entscheidet über die Beschwerde gegen einen Bescheid? Für andere Bescheide als sicherheitspolizeiliche sagt § 14a nichts (`none`). -/
inductive Rechtsweg where
  | landesverwaltungsgericht
  deriving DecidableEq, Repr

/-- § 14a.
    * @key p14a/t1 -/
def beschwerdeinstanz (s : Sachgebiet) : Option Rechtsweg := if s == .sicherheitspolizei then some .landesverwaltungsgericht else none

/-! ## Organe -/

/-- Wer für die Sicherheitsbehörde auftritt. -/
inductive Bediensteter where
  /-- Angehöriger des Wachkörpers Bundespolizei. Zu Polizeischülern siehe Auslegung. -/
  | bundespolizist
  | gemeindewache
  /-- Jurist einer Sicherheitsbehörde. `ermaechtigt`: zur Ausübung unmittelbarer Befehls- und Zwangsgewalt. -/
  | jurist (ermaechtigt : Bool)
  /-- Andere Bedienstete der Landespolizeidirektion oder des Ministeriums. -/
  | sonstiger (polizeigrundausbildung ermaechtigt : Bool)
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Ist er ein Organ des öffentlichen Sicherheitsdienstes und hat daher die Befugnisse der Polizei?
    * @key p5/abs2/satz1
    * @key p5/abs2/z1
    * @key p5/abs2/z2
    * @key p5/abs2/z3
    * @key p5/abs2/z4 -/
def Bediensteter.istOrgan : Bediensteter → Bool
  | .bundespolizist | .gemeindewache => true
  | .jurist ermaechtigt => ermaechtigt
  | .sonstiger ausbildung ermaechtigt => ausbildung && ermaechtigt

/-- Wem die Gemeindewache bei dieser Amtshandlung untersteht. -/
inductive Leitung where
  | bezirksverwaltungsbehoerde
  /-- Bezirks- oder Stadtpolizeikommando, das sofort zu verständigen ist. -/
  | polizeikommando
  deriving DecidableEq, Repr

/-- § 9 Abs 4: Für wen handelt die unterstellte Gemeindewache? `dringendeAufgabe`: erste Hilfeleistung, unaufschiebbares Beenden eines Angriffs, Schutz von Hilflosen und herrenlosen Sachen, Vorbeugen bei Gewalt in Wohnungen oder Streitschlichtung.
    `ueberGemeindeHinaus`: Das Gebiet der Gemeinde muss überschritten werden, oder die Bundespolizei muss aus anderen Gründen mitwirken.
    * @key p9/abs4/satz1
    * @key p9/abs4/satz2 -/
def leitungGemeindewache (dringendeAufgabe ueberGemeindeHinaus : Bool) : Leitung :=
  if dringendeAufgabe && !ueberGemeindeHinaus then .bezirksverwaltungsbehoerde else .polizeikommando

/-- Bestellung an der Spitze einer Landespolizeidirektion. -/
structure Bestellung where
  /-- Direktor; sonst Stellvertreter. -/
  direktor : Bool
  hochschulabschluss : Bool
  landeshauptmannAngehoert : Bool
  landeshauptmannEinverstanden : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 4 bis 6: Darf das Innenministerium diese Person bestellen?
    * @key p7/abs1/satz4
    * @key p7/abs1/satz5
    * @key p7/abs1/satz6 -/
def Bestellung.zulaessig (b : Bestellung) : Bool :=
  if b.direktor then b.hochschulabschluss && b.landeshauptmannEinverstanden else b.landeshauptmannAngehoert

/-! ## Fundsachen -/

inductive Fundort where
  | gemeinde
  | ausland
  deriving DecidableEq, Repr

inductive Annahme where
  /-- Bürgermeister der Gemeinde, in der die Sache gefunden wurde. -/
  | buergermeister
  /-- Österreichische Botschaft oder Konsulat. Sie gibt die Sache an die Fundbehörde am Wohnsitz oder Aufenthalt des Eigentümers weiter. -/
  | vertretungsbehoerde
  deriving DecidableEq, Repr

/-- § 4 Abs 3, § 14 Abs 5, § 22 Abs 1a: Wer nimmt die Fundsache entgegen? Pflichten und Finderlohn: siehe `ABGB.Fund`. Andere Aufgaben der Gemeinde als Sicherheitsbehörde regeln andere Gesetze.
    * @key p4/abs3
    * @key p14/abs5
    * @key p22/abs1a/satz1
    * @key p22/abs1a/satz2 -/
def fundstelle : Fundort → Annahme
  | .gemeinde => .buergermeister
  | .ausland => .vertretungsbehoerde

/-- Befund: In den genannten Städten ist es die Landespolizeidirektion, sonst die Bezirksverwaltungsbehörde. Keine dieser Städte liegt in Vorarlberg. -/
theorem spg_polizeistaedte :
    (∀ s, (Ort.stadt s).ersteInstanz = .landespolizeidirektion) ∧ (∀ l h, (Ort.andererOrt l h).ersteInstanz = .bezirksverwaltungsbehoerde) ∧
    (∀ s : Polizeistadt, s.land ≠ .vorarlberg) := by
  refine ⟨fun _ => rfl, fun _ _ => rfl, ?_⟩
  intro s; cases s <;> decide

/-- Zuordnung der Städte zu den Ländern. -/
theorem spg_polizeistaedte_land :
    Polizeistadt.eisenstadt.land = .burgenland ∧ Polizeistadt.rust.land = .burgenland ∧ Polizeistadt.graz.land = .steiermark ∧ Polizeistadt.leoben.land = .steiermark ∧
    Polizeistadt.innsbruck.land = .tirol ∧ Polizeistadt.klagenfurt.land = .kaernten ∧ Polizeistadt.villach.land = .kaernten ∧ Polizeistadt.linz.land = .oberoesterreich ∧
    Polizeistadt.steyr.land = .oberoesterreich ∧ Polizeistadt.wels.land = .oberoesterreich ∧ Polizeistadt.salzburg.land = .salzburg ∧
    Polizeistadt.sanktPoelten.land = .niederoesterreich ∧ Polizeistadt.wienerNeustadt.land = .niederoesterreich ∧ Polizeistadt.schwechat.land = .niederoesterreich ∧
    Polizeistadt.flughafenteil.land = .niederoesterreich ∧ Polizeistadt.wien.land = .wien := by
  decide

/-- Von der Bezirksverwaltungsbehörde geht es über die Landespolizeidirektion zum Innenministerium. Zieht eine vorgesetzte Behörde eine Amtshandlung an sich, darf die untere erst nach neuer Weisung weiterhandeln. -/
theorem spg_instanzen :
    Behoerde.bezirksverwaltungsbehoerde.vorgesetzte = some .landespolizeidirektion ∧ Behoerde.landespolizeidirektion.vorgesetzte = some .innenministerium ∧
    Behoerde.innenministerium.vorgesetzte = none ∧ darfWeiterHandeln .keiner = true ∧ darfWeiterHandeln (.amtshandlung false) = false ∧ darfWeiterHandeln (.amtshandlung true) = true ∧
    darfWeiterHandeln .angelegenheit = false := by
  decide

/-- Befund: Pass, Waffen und Versammlungen gehören zur Sicherheitsverwaltung, Verkehrskontrolle, Aufklärung von Straftaten und örtliche Sicherheitspolizei nicht. Nur für die Sicherheitspolizei bestimmt § 14a das Gericht. -/
theorem spg_sicherheitsverwaltung :
    Sachgebiet.sicherheitspolizei.sicherheitsverwaltung = true ∧ Sachgebiet.passwesen.sicherheitsverwaltung = true ∧ Sachgebiet.meldewesen.sicherheitsverwaltung = true ∧
    Sachgebiet.fremdenpolizei.sicherheitsverwaltung = true ∧ Sachgebiet.grenzkontrolle.sicherheitsverwaltung = true ∧ Sachgebiet.waffenUndSprengmittel.sicherheitsverwaltung = true ∧
    Sachgebiet.pressewesen.sicherheitsverwaltung = true ∧ Sachgebiet.vereineUndVersammlungen.sicherheitsverwaltung = true ∧ Sachgebiet.strassenpolizei.sicherheitsverwaltung = false ∧
    Sachgebiet.kriminalpolizei.sicherheitsverwaltung = false ∧ Sachgebiet.oertlicheSicherheitspolizei.sicherheitsverwaltung = false ∧
    beschwerdeinstanz .sicherheitspolizei = some .landesverwaltungsgericht ∧ beschwerdeinstanz .passwesen = none := by
  decide

/-- Befund: Ein Beamter aus Graz, der in einem Dorf in der Steiermark handelt, handelt für die dortige Bezirksverwaltungsbehörde. Er darf es nur, wenn sonst niemand rechtzeitig kommt oder es rascher und zweckmäßiger ist. -/
theorem spg_fremder_sprengel :
    zurechnung (.andererOrt .steiermark) (.stadt .graz) = .bezirksverwaltungsbehoerde ∧ zurechnung (.stadt .graz) (.andererOrt .steiermark) = .landespolizeidirektion ∧
    darfAusserhalbHandeln ja nein = ja ∧ darfAusserhalbHandeln nein ja = ja ∧ darfAusserhalbHandeln nein nein = nein ∧ gemeindewacheDarfAusserhalb true true ja = ja ∧
    gemeindewacheDarfAusserhalb true true nein = nein ∧ gemeindewacheDarfAusserhalb false true ja = nein ∧ gemeindewacheDarfAusserhalb true false ja = nein := by
  decide

/-- Befund: Ohne Hochschulabschluss oder gegen den Willen des Landeshauptmanns kann niemand Direktor werden. Bei Stellvertretern genügt es, ihn anzuhören. -/
theorem spg_landespolizeidirektor :
    (⟨true, true, true, true⟩ : Bestellung).zulaessig = true ∧ (⟨true, false, true, true⟩ : Bestellung).zulaessig = false ∧ (⟨true, true, true, false⟩ : Bestellung).zulaessig = false ∧
    (⟨false, false, true, false⟩ : Bestellung).zulaessig = true ∧ (⟨false, true, false, true⟩ : Bestellung).zulaessig = false := by
  decide

/-- Polizisten und Gemeindewache sind Organe, Juristen und andere Bedienstete nur mit Ermächtigung, die anderen auch nur mit Polizeigrundausbildung. -/
theorem spg_organe :
    Bediensteter.bundespolizist.istOrgan = true ∧ Bediensteter.gemeindewache.istOrgan = true ∧ (Bediensteter.jurist true).istOrgan = true ∧ (Bediensteter.jurist false).istOrgan = false ∧
    (Bediensteter.sonstiger true true).istOrgan = true ∧ (Bediensteter.sonstiger false true).istOrgan = false ∧ (Bediensteter.sonstiger true false).istOrgan = false := by
  decide

/-- Dringende Aufgaben in der Gemeinde erfüllt die Gemeindewache unmittelbar für die Bezirksverwaltungsbehörde, sonst untersteht sie dem Polizeikommando. -/
theorem spg_gemeindewache :
    leitungGemeindewache true false = .bezirksverwaltungsbehoerde ∧ leitungGemeindewache true true = .polizeikommando ∧ leitungGemeindewache false false = .polizeikommando := by
  decide

/-- Fundsachen nimmt in Österreich der Bürgermeister entgegen, im Ausland die österreichische Vertretung. -/
theorem spg_fundbehoerde : fundstelle .gemeinde = .buergermeister ∧ fundstelle .ausland = .vertretungsbehoerde := by decide

end AustrianLawLean.SPG.Behoerden
