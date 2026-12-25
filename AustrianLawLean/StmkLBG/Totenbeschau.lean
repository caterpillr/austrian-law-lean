import AustrianLawLean.StmkLBG.Grab

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Totenbeschau, Obduktion, Aufbahrung und Überführung (StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, Gesetzesnummer 20000024, Fassung vom 25. Dezember 2026,
CC BY 4.0. § 3 (`LST40024260`), § 6 (`LST40022811`), § 8 (`LST40000209`), § 9 (`LST40000210`), § 12 (`LST40014879`), § 13
(`LST40000214`), § 17
(`LST40000218`), § 18 (`LST40000219`), § 25 (`LST40000226`).

**§ 3 Abs 3** (Auszug): „Ist eine mehr als vier Wochen dauernde Vertretung erforderlich, bedarf die Bestellung der
Vertreterin/des Vertreters der Zustimmung der Gemeinde.“ Abs 4 (Auszug): die Namen bestellter Totenbeschauer sind „der
Standortgemeinde binnen drei Tagen bekanntzugeben“.

**§ 13 Abs 3** (Auszug): Nach einer Obduktion ist die Niederschrift bekanntzugeben bzw. auszufolgen; „Erst danach ist der
Totenbeschauschein auszustellen.“

**§ 6 Abs 3:** „Die Leiche darf erst nach Feststellung der Todesursache mit Zustimmung der Totenbeschauerin/des Totenbeschauers
aufgebahrt oder eingesargt werden.“

**§ 6 Abs 1:** „Bis zur Durchführung der Totenbeschau ist die Leiche am Sterbeort zu belassen. Hievon darf nur mit Zustimmung
der Totenbeschauerin/des Totenbeschauers Abstand genommen werden, wenn für sie/ihn keinerlei Zweifel an der Todesursache
bestehen und das Belassen der Leiche am Sterbeort unzweckmäßig erscheint.“ Abs 2: Bei gewaltsamem Tod oder Verdacht auf
fremdes Verschulden hat die Leiche „bis zur Durchführung der behördlichen Erhebungen in unveränderter Lage am Sterbeort zu
verbleiben, sofern nicht die Vornahme von Wiederbelebungsversuchen notwendig oder die Veränderung der Lage der Leiche aus
sonstigen Gründen zwingend geboten erscheint.“

**§ 8 Abs 1:** Bei Verdacht fremden Verschuldens Anzeige „an die zuständige Staatsanwaltschaft“. Abs 2: „Wenn die
Voraussetzungen des Abs. 1 nicht vorliegen, aber die Todesursache nicht einwandfrei feststeht oder der Todesfall auf eine
anzeigepflichtige übertragbare Krankheit zurückgeht, hat die Totenbeschauerin/der Totenbeschauer die Anzeige sogleich
unmittelbar an die zuständige Bezirksverwaltungsbehörde zu erstatten. Bei einem Todesfall von Kindern unter einem Jahr ist
ebenfalls die Anzeige an die zuständige Bezirksverwaltungsbehörde zu erstatten, sofern nicht SIDS als Todesursache
einwandfrei ausgeschlossen werden kann.“

**§ 12 Abs 2** Satz 2: „Soweit es sich nicht um behördlich angeordnete oder in öffentlichen Krankenanstalten vorgenommene
Obduktionen handelt, darf eine Obduktion nur dann durchgeführt werden, wenn eine diesbezügliche schriftliche
Willenserklärung der/des Verstorbenen vorliegt oder ihre/seine nächsten Angehörigen auf Grund schriftlicher Zustimmung
damit einverstanden sind.“

**§ 17 Abs 2:** Trifft niemand Vorsorge, ist das Anatomische Institut zu verständigen; macht es „binnen 72 Stunden nach
Eintritt des Todes keinen Gebrauch“, muss die Gemeinde bestatten.

**§ 18** (Auszug): „Außerhalb der Aufbahrungshalle oder Leichenkammer darf eine Leiche ausnahmsweise und nur mit Zustimmung
der Totenbeschauerin/des Totenbeschauers aufgebahrt werden, wenn dies dem örtlichen Brauchtum entspricht und keine
sanitätspolizeilichen Bedenken bestehen. Hausaufbahrungen in geschlossenen Siedlungsgebieten sind unzulässig. Das Belassen
einer Leiche im Sterbehaus zum Zwecke der Abschiednahme durch die Angehörigen für die Dauer von 12 Stunden ist keine
Hausaufbahrung und mit Zustimmung der Totenbeschauerin/des Totenbeschauers zulässig.“

**§ 25 Abs 1 und 2:** Die Überführung einer Leiche ist der Gemeinde anzuzeigen; „Abweichend von Abs. 1 bedarf die
Überführung einer enterdigten Leiche der Bewilligung der Gemeinde und bedarf die Überführung einer Leiche ins Ausland der
Bewilligung der Bezirksverwaltungsbehörde.“ Abs 4 nimmt den Transport zu medizinisch-wissenschaftlichen Zwecken, Urnen und
verwesungsfreie Gebeine sowie die Überführung aus einem anderen Bundesland bei erfüllten Bestimmungen dort aus.

## Geltungsbeginn

Das Gesetz gilt seit 17. September 2010; § 3 gilt in der verwendeten Fassung seit 6. Juli 2019, § 6 seit 10. Juli 2018, § 12
seit 1. Jänner 2014. Jede Funktion sagt für Tage davor nichts (`none`).

## Lesarten

* § 8 Abs 2 Satz 2 (Kind unter einem Jahr): Ob neben der Staatsanwaltschaft (Verdacht) auch die Bezirksverwaltungsbehörde
  anzuzeigen ist, sagt der Satz mit „ebenfalls“ nicht deutlich; dann `offen`.
* § 17 Abs 2: „Binnen 72 Stunden“: ab 73 Stunden muss die Gemeinde bestatten; bis einschließlich 72 Stunden noch nicht.
* § 25: Ist eine enterdigte Leiche ins Ausland zu überführen, sind beide Bewilligungen erforderlich (Lesart: beide Sätze
  des Abs 2 nebeneinander).
* § 18: „ausnahmsweise“ ist eine eigene Wertung (`ausnahme`); ohne sie sind Brauchtum, Zustimmung und fehlende Bedenken nur
  notwendig. Ein Belassen im Sterbehaus über zwölf
  Stunden behandelt das Modell als Hausaufbahrung. Das Verbot für geschlossene Siedlungsgebiete trifft nur die Hausaufbahrung.
* § 6 Abs 1 und 2: ‚Entfernen‘ (Abs 1) und Lageänderung (Abs 2) sind getrennt. Ob bei Verdacht ein zwingender Grund, die Lage zu
  ändern, auch das Entfernen vom Sterbeort deckt, sagt Abs 2 nicht eindeutig (`offen`). Zur bloßen Lageänderung ohne Verdacht
  sagt § 6 nichts (`offen`).

## Rechtsprechung

Zum Gesetz 2010 keine Entscheidung zu diesen Bestimmungen gefunden: Abfragen am 25. Dezember 2026 bei Vwgh, Lvwg, Vfgh und
Justiz nach ‚Leichenbestattungsgesetz Steiermark‘ und bei Vwgh nach der Norm ‚LeichenbestattungsG Stmk‘ (dort zum
Vorgängergesetz 1992 nur Dienstrecht der Totenbeschauer, Steuerrecht und Urnenfälle, siehe `StmkLBG/Grab.lean`).

## Befunde

* **Keine Hausaufbahrung in geschlossenen Siedlungen (`siedlung_nie_hausaufbahrung`, ausgewiesen):** Weder Brauchtum noch Zustimmung
  ändert das; nur das Belassen im Sterbehaus bis zu zwölf Stunden bleibt.

## Nicht modelliert

* Obduktionen in öffentlichen Krankenanstalten (Krankenanstaltenrecht).
* §§ 2, 4, 5, 7 (Beschau, Todesfallsanzeige, Behandlungsschein, Durchführung), § 6 Abs 3 (Einsargung) und 4, §§ 10 und 11 (Protokoll,
  Formblätter), § 12 Abs 1 und 3, § 13 Abs 1, 2 und 4, §§ 14 und 15 (Durchführung der Obduktion), §§ 19 und 20 (Einsargung, Thanatopraxie), § 25
  Abs 3, 5 und 6, §§ 26 bis 28 (Verfahren und Durchführung der Überführung).
-/

-- Modultabelle: §§ 3, 6, 8, 9, 12, 13, 17, 18, 25 StLBG (Steiermark) | `siedlung_nie_hausaufbahrung` (ausgewiesen), `kind_ohne_ausschluss` (ausgewiesen)

namespace AustrianLawLean.StmkLBG.Totenbeschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkLBG.Grab (ab inKraft inKraft2014)

/-- Inkrafttreten der Fassung des § 3. -/
def inKraft3 : Datum := ⟨2019, 7, 6⟩

/-- Inkrafttreten der Fassung des § 6. -/
def inKraft6 : Datum := ⟨2018, 7, 10⟩

/-- § 3 Abs 3: Braucht die Bestellung einer Vertretung die Zustimmung der Gemeinde? `tage`: erforderliche Dauer;
`andersGesichert`: die Vertretung ist anders gesichert, dann gilt Abs 3 nicht und das Modell sagt `offen`. -/
def vertretungBrauchtZustimmung (stichtag : Datum) (andersGesichert : Bool) (tage : Nat) : Option Wertung :=
  ab inKraft3 stichtag (if andersGesichert then .offen else Wertung.ofBool (decide (28 < tage)))

/-- § 6 Abs 1 und 2: Darf die Leiche vor der Beschau vom Sterbeort entfernt werden? `verdacht`: gewaltsamer Tod oder Verdacht
fremden Verschuldens; `erhebungenDurchgefuehrt`: die behördlichen Erhebungen sind abgeschlossen (nur bis dahin sperrt Abs 2). -/
def entfernungZulaessig (stichtag : Datum) (verdacht erhebungenDurchgefuehrt : Bool) (zustimmung keineZweifel unzweckmaessig
    wiederbelebung zwingend : Wertung) : Option Wertung :=
  ab inKraft6 stichtag <|
    if verdacht && !erhebungenDurchgefuehrt then Wertung.oder wiederbelebung (Wertung.und zwingend .offen)
    else Wertung.und zustimmung (Wertung.und keineZweifel unzweckmaessig)

/-- § 6 Abs 2: Darf die Lage der Leiche verändert werden? Ohne Verdacht und nach den behördlichen Erhebungen regelt
§ 6 das nicht (`offen`). -/
def lageAenderungZulaessig (stichtag : Datum) (verdacht erhebungenDurchgefuehrt : Bool) (wiederbelebung zwingend : Wertung) : Option Wertung :=
  ab inKraft6 stichtag (if verdacht && !erhebungenDurchgefuehrt then Wertung.oder wiederbelebung zwingend else .offen)

/-- § 8 Abs 1 und 2: Anzeige an die Staatsanwaltschaft bzw. die Bezirksverwaltungsbehörde. -/
structure Anzeigen where
  staatsanwaltschaft : Bool
  bezirksbehoerde : Wertung
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2. `todesursacheKlar`: die Todesursache steht einwandfrei fest; `krankheit`: anzeigepflichtige übertragbare
Krankheit; `kindUnterEinemJahr`; `sidsAusgeschlossen`. -/
def anzeigen (stichtag : Datum) (verdacht todesursacheKlar krankheit kindUnterEinemJahr sidsAusgeschlossen : Bool) :
    Option Anzeigen :=
  ab inKraft stichtag <|
    let kind := kindUnterEinemJahr && !sidsAusgeschlossen
    if verdacht then
      ⟨true, if kind then .offen else .nein⟩
    else
      ⟨false, Wertung.ofBool (!todesursacheKlar || krankheit || kind)⟩

/-- § 9 Abs 2 und § 13 Abs 3: Darf der Totenbeschauschein ausgestellt werden? `faelleDesParagraph8`: Anzeigefall; `freigegeben`:
die Leiche ist zur Bestattung freigegeben; `obduktionNichtBekanntgegeben`: eine Obduktion läuft oder ihr Ergebnis ist noch nicht
bekanntgegeben bzw. ausgefolgt. -/
def scheinAusstellbar (stichtag : Datum) (faelleDesParagraph8 freigegeben obduktionNichtBekanntgegeben : Bool) : Option Bool :=
  ab inKraft stichtag ((!faelleDesParagraph8 || freigegeben) && !obduktionNichtBekanntgegeben)

/-- § 12 Abs 2 Satz 2: Ist das dort verlangte Zustimmungserfordernis erfüllt oder gar nicht anwendbar? Das sagt nicht, dass
obduziert werden darf: für öffentliche Krankenanstalten gilt das Krankenanstaltenrecht (nicht modelliert), für die Person des
Obduzenten `darfObduzieren`. -/
def zustimmungserfordernisErfuellt (stichtag : Datum) (behoerdlich oeffentlicheAnstalt verfuegung angehoerigeSchriftlich : Bool) :
    Option Bool :=
  ab inKraft2014 stichtag (behoerdlich || oeffentlicheAnstalt || verfuegung || angehoerigeSchriftlich)

/-- § 12 Abs 2 Satz 4: Darf diese Ärztin oder dieser Arzt obduzieren? -/
def darfObduzieren (stichtag : Datum) (selbststaendigBerechtigt zuletztBehandelt : Bool) : Option Bool :=
  ab inKraft2014 stichtag (selbststaendigBerechtigt && !zuletztBehandelt)

/-- § 17 Abs 2: Muss die Gemeinde die Bestattung besorgen? `vorsorge`: die nach Abs 1 Berechtigten sorgen für die Bestattung;
`institutUebernimmt`: das Anatomische Institut hat von seinem Recht Gebrauch gemacht; `stunden` seit dem Tod. -/
def gemeindeMussBestatten (stichtag : Datum) (vorsorge institutUebernimmt : Bool) (stunden : Nat) : Option Bool :=
  ab inKraft stichtag (!vorsorge && !institutUebernimmt && decide (72 < stunden))

/-- § 18: die Aufbahrung außerhalb der Aufbahrungshalle. -/
inductive Aufbahrungsort where
  | halle
  /-- Belassen im Sterbehaus zur Abschiednahme, in Stunden. -/
  | sterbehausAbschied (stunden : Nat) (geschlossenesSiedlungsgebiet : Bool)
  /-- Hausaufbahrung. -/
  | haus (geschlossenesSiedlungsgebiet : Bool)
  /-- Anderer Ort außerhalb der Halle, etwa eine Kirche. -/
  | andererOrt
  deriving DecidableEq, Repr

/-- § 18 und § 6 Abs 3. `ursacheFestgestellt`: die Todesursache ist festgestellt; `zustimmung`: der Totenbeschauerin oder des
Totenbeschauers; `brauchtum`, `bedenkenfrei`: Wertungen. `ausnahme`: es liegt ein Ausnahmefall vor (‚ausnahmsweise‘). Außerhalb der Halle müssen alle Voraussetzungen vorliegen; das
Belassen im Sterbehaus bis zwölf Stunden braucht nur die Zustimmung. -/
def aufbahrungZulaessig (stichtag : Datum) (ort : Aufbahrungsort) (ursacheFestgestellt zustimmung : Bool)
    (brauchtum bedenkenfrei ausnahme : Wertung) : Option Wertung :=
  ab inKraft stichtag <|
    let ausserhalb (siedlungsVerbot : Bool) : Wertung :=
      if siedlungsVerbot then .nein
      else Wertung.und (Wertung.ofBool (ursacheFestgestellt && zustimmung)) (Wertung.und brauchtum (Wertung.und bedenkenfrei ausnahme))
    match ort with
    | .halle => Wertung.ofBool (ursacheFestgestellt && zustimmung)
    | .sterbehausAbschied h siedlung => if h ≤ 12 then Wertung.ofBool zustimmung else ausserhalb siedlung
    | .haus siedlung => ausserhalb siedlung
    | .andererOrt => ausserhalb false

/-- Was § 25 für die Überführung verlangt. -/
structure Ueberfuehrung where
  anzeige : Bool
  bewilligungGemeinde : Bool
  bewilligungBezirk : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 4: die Ausnahmen. -/
inductive Transportart where
  | leiche
  | wissenschaft
  /-- Urne, oder Gebeine, die frei von organischen Verwesungsprodukten sind. -/
  | urneOderGebeine
  /-- Aus einem anderen Bundesland in die Steiermark, dessen Bestimmungen erfüllt sind. -/
  | ausAnderemLandErfuellt
  deriving DecidableEq, Repr

/-- § 25 Abs 1, 2 und 4. `enterdigt`, `insAusland` beziehen sich auf eine Leiche. -/
def ueberfuehrung (stichtag : Datum) (art : Transportart) (enterdigt insAusland : Bool) : Option Ueberfuehrung :=
  ab inKraft stichtag <|
    match art with
    | .leiche => ⟨!enterdigt && !insAusland, enterdigt, insAusland⟩
    | _ => ⟨false, false, false⟩

/-! ## Sätze und Beispiele -/

/-- § 6 Abs 2: Bei Verdacht zählen bis zum Abschluss der Erhebungen nur Wiederbelebung und zwingende Gründe; die Zustimmung
hilft nicht. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem verdacht_nur_notfall_stmk (d : Datum) (z k u w e : Wertung) :
    entfernungZulaessig d true false z k u w e = entfernungZulaessig d true false .nein .nein .nein w e := by
  rfl

/-- § 18: In einem geschlossenen Siedlungsgebiet ist die Hausaufbahrung nie zulässig. Ausgewiesen. -/
theorem siedlung_nie_hausaufbahrung (d : Datum) (u z : Bool) (b f a : Wertung) (h : Datum.le inKraft d = true) :
    aufbahrungZulaessig d (.haus true) u z b f a = some .nein := by
  simp [aufbahrungZulaessig, ab, h]

/-- § 8 Abs 2 Satz 2: Bei einem Kind unter einem Jahr, bei dem SIDS nicht ausgeschlossen ist, ist ohne Verdacht immer die
Bezirksverwaltungsbehörde anzuzeigen, auch bei klarer Todesursache.
Ausgewiesen. -/
theorem kind_ohne_ausschluss (d : Datum) (t k : Bool) (h : Datum.le inKraft d = true) :
    anzeigen d false t k true false = some ⟨false, .ja⟩ := by
  cases t <;> cases k <;> simp [anzeigen, ab, h, Wertung.ofBool]

/-- § 3 Abs 3 und § 6. -/
example : vertretungBrauchtZustimmung ⟨2026, 3, 1⟩ false 28 = some .nein ∧
    vertretungBrauchtZustimmung ⟨2026, 3, 1⟩ false 29 = some .ja ∧
    vertretungBrauchtZustimmung ⟨2026, 3, 1⟩ true 29 = some .offen ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ false false .ja .ja .ja .nein .nein = some .ja ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ false false .ja .nein .ja .ja .ja = some .nein ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ false false .ja .offen .ja .nein .nein = some .offen ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ true false .ja .ja .ja .nein .nein = some .nein ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ true false .nein .nein .nein .nein .ja = some .offen ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ true false .nein .nein .nein .ja .nein = some .ja ∧
    lageAenderungZulaessig ⟨2026, 3, 1⟩ true false .nein .ja = some .ja ∧
    lageAenderungZulaessig ⟨2026, 3, 1⟩ true false .nein .nein = some .nein ∧
    lageAenderungZulaessig ⟨2026, 3, 1⟩ false false .nein .nein = some .offen ∧
    entfernungZulaessig ⟨2026, 3, 1⟩ true true .ja .ja .ja .nein .nein = some .ja ∧
    lageAenderungZulaessig ⟨2026, 3, 1⟩ true true .nein .nein = some .offen ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus false) true true .ja .ja .offen = some .offen ∧
    entfernungZulaessig ⟨2018, 7, 9⟩ false false .ja .ja .ja .ja .ja = none := by decide

/-- § 8 und § 9. -/
example : anzeigen ⟨2026, 3, 1⟩ true false false false false = some ⟨true, .nein⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ true true false true false = some ⟨true, .offen⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ false false false false false = some ⟨false, .ja⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ false true true false false = some ⟨false, .ja⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ false true false true true = some ⟨false, .nein⟩ ∧
    scheinAusstellbar ⟨2026, 3, 1⟩ true false false = some false ∧
    scheinAusstellbar ⟨2026, 3, 1⟩ true true false = some true ∧
    scheinAusstellbar ⟨2026, 3, 1⟩ false false false = some true ∧
    scheinAusstellbar ⟨2026, 3, 1⟩ false false true = some false := by decide

/-- § 12 Abs 2 und § 17 Abs 2. -/
example : zustimmungserfordernisErfuellt ⟨2026, 3, 1⟩ false false false false = some false ∧
    zustimmungserfordernisErfuellt ⟨2026, 3, 1⟩ false false false true = some true ∧
    zustimmungserfordernisErfuellt ⟨2026, 3, 1⟩ false true false false = some true ∧
    darfObduzieren ⟨2026, 3, 1⟩ true true = some false ∧ darfObduzieren ⟨2026, 3, 1⟩ true false = some true ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ false false 72 = some false ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ false false 73 = some true ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ false true 73 = some false ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ true false 73 = some false := by decide

/-- § 18. -/
example : aufbahrungZulaessig ⟨2026, 3, 1⟩ .halle true true .nein .nein .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ .halle true false .ja .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ .halle false true .ja .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 12 true) false true .nein .nein .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 13 true) true true .ja .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 13 false) true true .ja .ja .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 1 false) true false .ja .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus false) true true .ja .ja .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus false) true true .nein .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus false) true true .ja .offen .ja = some .offen ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ .andererOrt true true .ja .ja .ja = some .ja := by decide

/-- § 25. -/
example : ueberfuehrung ⟨2026, 3, 1⟩ .leiche false false = some ⟨true, false, false⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .leiche true false = some ⟨false, true, false⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .leiche false true = some ⟨false, false, true⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .leiche true true = some ⟨false, true, true⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .urneOderGebeine true true = some ⟨false, false, false⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .wissenschaft false false = some ⟨false, false, false⟩ := by decide

end AustrianLawLean.StmkLBG.Totenbeschau
