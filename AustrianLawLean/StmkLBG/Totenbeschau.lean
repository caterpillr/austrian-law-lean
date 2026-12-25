import AustrianLawLean.StmkLBG.Grab

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Totenbeschau, Obduktion, Aufbahrung und Überführung (StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, Gesetzesnummer 20000024, Fassung vom 25. Dezember 2026,
CC BY 4.0. § 3 (`LST40024260`), § 6 (`LST40022811`), § 8 (`LST40000209`), § 9 (`LST40000210`), § 12 (`LST40014879`), § 17
(`LST40000218`), § 18 (`LST40000219`), § 25 (`LST40000226`).

**§ 3 Abs 3** (Auszug): „Ist eine mehr als vier Wochen dauernde Vertretung erforderlich, bedarf die Bestellung der
Vertreterin/des Vertreters der Zustimmung der Gemeinde.“ Abs 4 (Auszug): die Namen bestellter Totenbeschauer sind „der
Standortgemeinde binnen drei Tagen bekanntzugeben“.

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
* § 18: „ausnahmsweise“ wird nicht gerechnet; die übrigen Voraussetzungen sind notwendig.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden: Abfragen am 25. Dezember 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach
‚Leichenbestattungsgesetz Steiermark‘ (Treffer nur zum Tiroler Gemeindesanitätsdienstgesetz).

## Befunde

* **Keine Hausaufbahrung in geschlossenen Siedlungen (`siedlung_nie_hausaufbahrung`):** Weder Brauchtum noch Zustimmung
  ändert das; nur das Belassen im Sterbehaus bis zu zwölf Stunden bleibt.

## Nicht modelliert

* §§ 2, 4, 5, 7 (Beschau, Todesfallsanzeige, Behandlungsschein, Durchführung), § 6 Abs 3 und 4, §§ 10 und 11 (Protokoll,
  Formblätter), § 12 Abs 1 und 3, §§ 13 bis 15 (Durchführung der Obduktion), §§ 19 und 20 (Einsargung, Thanatopraxie), § 25
  Abs 3, 5 und 6, §§ 26 bis 28 (Verfahren und Durchführung der Überführung).
-/

-- Modultabelle: §§ 3, 6, 8, 12, 17, 18, 25 StLBG (Steiermark) | `siedlung_nie_hausaufbahrung`, `kind_ohne_ausschluss`, `verdacht_nur_notfall_stmk`

namespace AustrianLawLean.StmkLBG.Totenbeschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkLBG.Grab (ab inKraft inKraft2014)

/-- Inkrafttreten der Fassung des § 3. -/
def inKraft3 : Datum := ⟨2019, 7, 6⟩

/-- Inkrafttreten der Fassung des § 6. -/
def inKraft6 : Datum := ⟨2018, 7, 10⟩

/-- § 3 Abs 3: Braucht die Bestellung einer Vertretung die Zustimmung der Gemeinde? `tage`: erforderliche Dauer. -/
def vertretungBrauchtZustimmung (stichtag : Datum) (tage : Nat) : Option Bool :=
  ab inKraft3 stichtag (decide (28 < tage))

/-- § 6 Abs 1 und 2: Darf die Leiche vor der Beschau vom Sterbeort entfernt oder verändert werden? `verdacht`: gewaltsamer Tod
oder Verdacht fremden Verschuldens. -/
def veraenderungZulaessig (stichtag : Datum) (verdacht : Bool) (zustimmung keineZweifel unzweckmaessig
    wiederbelebung zwingend : Wertung) : Option Wertung :=
  ab inKraft6 stichtag <|
    if verdacht then Wertung.oder wiederbelebung zwingend
    else Wertung.und zustimmung (Wertung.und keineZweifel unzweckmaessig)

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

/-- § 9 Abs 2: Darf der Totenbeschauschein ausgestellt werden? `faelleDesParagraph8`: Anzeigefall; `freigegeben`: die Leiche ist
zur Bestattung freigegeben. -/
def scheinAusstellbar (stichtag : Datum) (faelleDesParagraph8 freigegeben : Bool) : Option Bool :=
  ab inKraft stichtag (!faelleDesParagraph8 || freigegeben)

/-- § 12 Abs 2 Satz 2: Darf obduziert werden (Zulässigkeit der Obduktion, nicht die Person des Obduzenten)? -/
def obduktionZulaessig (stichtag : Datum) (behoerdlich oeffentlicheAnstalt verfuegung angehoerigeSchriftlich : Bool) :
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
  | sterbehausAbschied (stunden : Nat)
  /-- Sonst außerhalb, `geschlossenesSiedlungsgebiet`: Hausaufbahrung dort. -/
  | sonst (geschlossenesSiedlungsgebiet : Bool)
  deriving DecidableEq, Repr

/-- § 18. `zustimmung`: der Totenbeschauerin oder des Totenbeschauers; `brauchtum`, `bedenkenfrei`: Wertungen. Außerhalb eines
geschlossenen Siedlungsgebiets ist „sonst“ nur unter allen Voraussetzungen zulässig. -/
def aufbahrungZulaessig (stichtag : Datum) (ort : Aufbahrungsort) (zustimmung : Bool) (brauchtum bedenkenfrei : Wertung) :
    Option Wertung :=
  ab inKraft stichtag <|
    match ort with
    | .halle => .ja
    | .sterbehausAbschied h => Wertung.ofBool (zustimmung && decide (h ≤ 12))
    | .sonst siedlung =>
      if siedlung then .nein
      else Wertung.und (Wertung.ofBool zustimmung) (Wertung.und brauchtum bedenkenfrei)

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

/-- § 6 Abs 2: Bei Verdacht zählen nur Wiederbelebung und zwingende Gründe; die Zustimmung hilft nicht. -/
theorem verdacht_nur_notfall_stmk (d : Datum) (z k u w e : Wertung) :
    veraenderungZulaessig d true z k u w e = veraenderungZulaessig d true .nein .nein .nein w e := by
  rfl

/-- § 18: In einem geschlossenen Siedlungsgebiet ist die Hausaufbahrung nie zulässig. -/
theorem siedlung_nie_hausaufbahrung (d : Datum) (z : Bool) (b f : Wertung) (h : Datum.le inKraft d = true) :
    aufbahrungZulaessig d (.sonst true) z b f = some .nein := by
  simp [aufbahrungZulaessig, ab, h]

/-- § 8 Abs 2 Satz 2: Bei einem Kind unter einem Jahr, bei dem SIDS nicht ausgeschlossen ist, ist ohne Verdacht immer die
Bezirksverwaltungsbehörde anzuzeigen, auch bei klarer Todesursache. -/
theorem kind_ohne_ausschluss (d : Datum) (t k : Bool) (h : Datum.le inKraft d = true) :
    anzeigen d false t k true false = some ⟨false, .ja⟩ := by
  cases t <;> cases k <;> simp [anzeigen, ab, h, Wertung.ofBool]

/-- § 3 Abs 3 und § 6. -/
example : vertretungBrauchtZustimmung ⟨2026, 3, 1⟩ 28 = some false ∧ vertretungBrauchtZustimmung ⟨2026, 3, 1⟩ 29 = some true ∧
    veraenderungZulaessig ⟨2026, 3, 1⟩ false .ja .ja .ja .nein .nein = some .ja ∧
    veraenderungZulaessig ⟨2026, 3, 1⟩ false .ja .nein .ja .ja .ja = some .nein ∧
    veraenderungZulaessig ⟨2026, 3, 1⟩ false .ja .offen .ja .nein .nein = some .offen ∧
    veraenderungZulaessig ⟨2026, 3, 1⟩ true .ja .ja .ja .nein .nein = some .nein ∧
    veraenderungZulaessig ⟨2026, 3, 1⟩ true .nein .nein .nein .nein .ja = some .ja ∧
    veraenderungZulaessig ⟨2018, 7, 9⟩ false .ja .ja .ja .ja .ja = none := by decide

/-- § 8 und § 9. -/
example : anzeigen ⟨2026, 3, 1⟩ true false false false false = some ⟨true, .nein⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ true true false true false = some ⟨true, .offen⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ false false false false false = some ⟨false, .ja⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ false true true false false = some ⟨false, .ja⟩ ∧
    anzeigen ⟨2026, 3, 1⟩ false true false true true = some ⟨false, .nein⟩ ∧
    scheinAusstellbar ⟨2026, 3, 1⟩ true false = some false ∧ scheinAusstellbar ⟨2026, 3, 1⟩ true true = some true ∧
    scheinAusstellbar ⟨2026, 3, 1⟩ false false = some true := by decide

/-- § 12 Abs 2 und § 17 Abs 2. -/
example : obduktionZulaessig ⟨2026, 3, 1⟩ false false false false = some false ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false false true = some true ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false true false false = some true ∧
    darfObduzieren ⟨2026, 3, 1⟩ true true = some false ∧ darfObduzieren ⟨2026, 3, 1⟩ true false = some true ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ false false 72 = some false ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ false false 73 = some true ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ false true 73 = some false ∧
    gemeindeMussBestatten ⟨2026, 3, 1⟩ true false 73 = some false := by decide

/-- § 18. -/
example : aufbahrungZulaessig ⟨2026, 3, 1⟩ .halle false .nein .nein = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 12) true .nein .nein = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 13) true .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 1) false .ja .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sonst false) true .ja .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sonst false) true .nein .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sonst false) true .ja .offen = some .offen := by decide

/-- § 25. -/
example : ueberfuehrung ⟨2026, 3, 1⟩ .leiche false false = some ⟨true, false, false⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .leiche true false = some ⟨false, true, false⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .leiche false true = some ⟨false, false, true⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .leiche true true = some ⟨false, true, true⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .urneOderGebeine true true = some ⟨false, false, false⟩ ∧
    ueberfuehrung ⟨2026, 3, 1⟩ .wissenschaft false false = some ⟨false, false, false⟩ := by decide

end AustrianLawLean.StmkLBG.Totenbeschau
