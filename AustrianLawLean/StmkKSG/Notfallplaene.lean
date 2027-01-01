import AustrianLawLean.Grundlagen.LandesNotfallplan

/-!
# Steiermärkisches Katastrophenschutzgesetz: externe Notfallpläne (§§ 8, 8a, 8b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000308). Dokumentnummern: § 8
`LST40021080` und § 8a `LST40021081` (beide seit 7. Juli 2017, § 21 Abs 6), § 8b `LST40004943` (seit 1. April 2006). Die Fassung
`LST40004941` des § 8 (1. April 2006 bis 6. Juli 2017) ist nicht modelliert.

Zitate (wörtlich, gekürzt mit […]):
* **§ 8 Abs 1** (`LST40021080`): „… externe Notfallpläne zu erstellen; dies hat spätestens innerhalb von zwei Jahren nach dem im
  Abs. 4 genannten Zeitpunkt zu erfolgen.“
* **§ 8 Abs 4** (`LST40021080`): „… die für die Erstellung der externen Notfallpläne erforderlichen Informationen spätestens drei
  Monate vor der Inbetriebnahme des Betriebes oder eines Änderung des Betriebes, die eine Änderung des Verzeichnisses
  gefährlicher Stoffe zur Folge hat, zur Verfügung zu stellen.“
* **§ 8 Abs 6** (`LST40021080`): „… 6 Wochen lang während der Amtsstunden zur öffentlichen Einsichtnahme aufzulegen.“
* **§ 8 Abs 7** (`LST40021080`): „Externe Notfallpläne sind spätestens alle drei Jahre sowie bei wesentlichen Änderungen des
  Betriebes zu überprüfen, zu erproben und erforderlichenfalls zu überarbeiten und auf den neuesten Stand zu bringen.“
* **§ 8 Abs 9** (`LST40021080`): „Die Bezirksverwaltungsbehörde kann aufgrund der Informationen in dem gem. Art. 10 der
  Richtlinie 2012/18/EU zu erstellenden Sicherheitsbericht mit Bescheid entscheiden, dass sich die Erstellung eines externen
  Notfallplans erübrigt. Diese Entscheidung ist zu begründen.“
* **§ 8a Abs 1** (`LST40021081`): „… hat die Bezirksverwaltungsbehörde, sofern nicht bereits § 8 zur Anwendung gelangt ist, einen
  externen Notfallplan zu erstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 1. Jänner 2027 beim RIS bei VwGH, Landesverwaltungsgerichten, VfGH und Justiz. Unter dem Titel des Gesetzes: kein
Treffer. Unter der Normbezeichnung ‚KatastrophenschutzG Stmk 1999‘: eine Entscheidung eines Landesverwaltungsgerichts (Text und
Rechtssätze) zu § 7 Abs 3, keine zu §§ 8 bis 8b; bei VwGH, VfGH und Justiz in den Rechtssätzen nichts. Das Modul stützt sich auf keine Entscheidung.

## Lesarten

* **Zwei Jahre (§ 8 Abs 1, `planRechtzeitig`)**: Der ‚im Abs. 4 genannte Zeitpunkt‘ kann der Tag der Lieferung oder der letzte
  Liefertag sein; beide werden gerechnet.
* **Informationen drei Monate vorher (`informationenRechtzeitig`)**: zurückgerechnete Frist (`DatumZurueck.monateZurueck` in
  `LandesNotfallplan`). Auf einen späteren Tag rückt sie nie; zwischen dem vorangehenden Werktag und einem freien Stichtag ist
  das Ergebnis `offen`, ebenso zwischen dem gleich bezifferten Tag und dem Monatsletzten, wenn die Inbetriebnahme auf einen
  Monatsletzten fällt.
* **Absehen bei Abfalleinrichtungen (`planNoetig`)**: Die Entscheidung stützt sich auf den Sicherheitsbericht, den das Gesetz
  für Betriebe der oberen Klasse vorsieht. Ob sie sinngemäß auch bei einer Abfalleinrichtung befreit, ist `offen`.

## Befunde

* **§ 8b Abs 4 verlangt den schriftlichen Bescheid (`planNoetig`)**: § 8 Abs 9 nennt nur den Bescheid, § 8b Abs 4 ‚mittels
  schriftlichen Bescheides‘. Bei einem nur mündlich verkündeten Bescheid ist das Ergebnis `offen`.
* **§ 8b wiederholt Fristen mit altem Verweis**: § 8b (seit 2006) verlangt ebenfalls sechs Wochen Auflage und eine Überprüfung
  mindestens alle drei Jahre, verweist aber auf die Richtlinie 96/82/EG, die § 20a nur noch als aufgehoben nennt. Die Zahlen
  stimmen mit § 8 überein, deshalb führt das Modell sie nicht zweimal.

## Geltungsbeginn

§ 8 und § 8a in der gelesenen Fassung seit 7. Juli 2017 (§ 21 Abs 6); die Fristfunktionen antworten davor `offen`. `planNoetig`
und `nachbarInformieren` haben kein Datum und beurteilen nur die geltende Fassung.

## Nicht modelliert

* § 8 Abs 2 (Ziele), Abs 3 (Beteiligung), Abs 5 (Inhalt), Abs 8 (Anwendung im Ernstfall), Abs 10 (Verordnung).
* § 8b Abs 1 und 5 (Beteiligung, Anhörung, Verordnung); Abs 2 und 3 wiederholen § 8.
* Strafe für fehlende Mitwirkung nach §§ 8 und 8a (§ 18 Abs 1 Z 1): siehe `StmkKSG.Strafen`.
* Die Mitteilungs- und Übermittlungspflichten bei Auflage und Absehen, ausgenommen die Information an ein Nachbarland oder
  einen Nachbarstaat beim Absehen (`nachbarInformieren`).
* Der Seveso-Begriff des Betriebes (Richtlinie 2012/18/EU) und die Kategorie A sind Eingaben.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20000308/p8@LST40021080/abs2-3: Ziele und Beteiligung
@nicht-modelliert 20000308/p8@LST40021080/abs5: Inhalt des Plans
@nicht-modelliert 20000308/p8@LST40021080/abs8: Anwendung im Ernstfall, keine Frist
@nicht-modelliert 20000308/p8@LST40021080/abs10: Verordnungsermächtigung
@nicht-modelliert 20000308/p8b@LST40004943/abs1-3: Beteiligung und Anhörung; Auflage und Überprüfung stimmen mit § 8 überein
@nicht-modelliert 20000308/p8b@LST40004943/abs5: Verordnungsermächtigung
-/

-- Modultabelle: §§ 8, 8a Steiermärkisches Katastrophenschutzgesetz | `planNoetig`, `nachbarInformieren`

namespace AustrianLawLean.StmkKSG.Notfallplaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.LandesNotfallplan (Absehen)

/-- Seit diesem Tag gilt die gelesene Fassung der §§ 8 und 8a. -/
def stichtag : Datum := ⟨2017, 7, 7⟩

/-- Muss die Bezirksverwaltungsbehörde einen externen Notfallplan erstellen? `abfallA` zählt nur, wenn § 8 nicht anzuwenden ist
(§ 8a Abs 1). Für die Abfalleinrichtung gilt § 8 sinngemäß (§ 8a Abs 2); eine Entscheidung nach Abs 9 stützt sich auf den
Sicherheitsbericht, den es dort nicht ebenso gibt: `offen`. `schriftlich`: Der Bescheid ist schriftlich ergangen (§ 8b Abs 4).

@key 20000308/p8@LST40021080/abs1
@key 20000308/p8@LST40021080/abs9
@key 20000308/p8a@LST40021081
@key 20000308/p8b@LST40004943/abs4 -/
def planNoetig (obereKlasse abfallA : Bool) (absehen : Absehen) (schriftlich : Bool) : Wertung :=
  if obereKlasse then
    match absehen with
    | .entschieden true b => if schriftlich then LandesNotfallplan.planNoetig (.entschieden true b) else .offen
    | a => LandesNotfallplan.planNoetig a
  else if abfallA then
    match absehen with
    | .keines => .ja
    | .entschieden false _ => .ja
    | .entschieden true _ => .offen
  else .nein

/-- § 8 Abs 1: Ist der externe Plan am Tag `erstellt` rechtzeitig (zwei Jahre nach dem Zeitpunkt des Abs 4)? Beide Lesarten
des Zeitpunkts (Liefertag, letzter Liefertag) müssen übereinstimmen, sonst `offen`.

@key 20000308/p8@LST40021080/abs1 -/
def planRechtzeitig (inbetriebnahme geliefert erstellt : Datum) : Wertung :=
  LandesNotfallplan.planRechtzeitigNachAbs4 stichtag inbetriebnahme geliefert erstellt

/-- § 8 Abs 4: Sind die Informationen drei Monate vor der Inbetriebnahme oder vor einer Änderung, die das Verzeichnis
gefährlicher Stoffe ändert, geliefert?

@key 20000308/p8@LST40021080/abs4 -/
def informationenRechtzeitig (inbetriebnahme geliefert : Datum) : Wertung :=
  LandesNotfallplan.informationenRechtzeitig stichtag inbetriebnahme geliefert

/-- § 8 Abs 6: sechs Wochen Auflage.

@key 20000308/p8@LST40021080/abs6 -/
def auflageReicht (erster letzter : Datum) : Wertung :=
  LandesNotfallplan.auflageReicht stichtag erster letzter

/-- § 8 Abs 7: Muss der Plan jetzt überprüft werden?

@key 20000308/p8@LST40021080/abs7 -/
def ueberpruefungFaellig (letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  LandesNotfallplan.ueberpruefungFaellig stichtag letzte heute wesentlicheAenderung

/-- § 8 Abs 9 letzter Satz: Muss ein anderes Bundesland oder ein Nachbarstaat von der Entscheidung, auf den Plan zu verzichten,
erfahren? Nur wenn eine solche Entscheidung ergangen ist und der Betrieb nahe dem Gebiet liegt. -/
def nachbarInformieren (absehen : Absehen) (naheGrenze : Wertung) : Wertung :=
  match absehen with
  | .keines => .nein
  | .entschieden false _ => .nein
  | .entschieden true _ => naheGrenze

/-! ## Sätze und Beispiele -/

/-- Ohne Bescheid bleibt der Plan nötig, auch wenn die Behörde anders entschieden hat. -/
theorem planNoetig_ohne_bescheid (b : Wertung) (s : Bool) : planNoetig true false (.entschieden false b) s = .ja := by
  simp [planNoetig, LandesNotfallplan.planNoetig]

example : planNoetig true false (.entschieden false .ja) true = .ja := planNoetig_ohne_bescheid .ja true

example : planNoetig true false (.entschieden true .ja) true = .nein := by decide

example : planNoetig true false (.entschieden true .ja) false = .offen := by decide

example : planNoetig false true .keines true = .ja := by decide

example : planNoetig false true (.entschieden true .ja) true = .offen := by decide

example : planNoetig false false .keines true = .nein := by decide

-- Der letzte Tag wird zurückgerechnet.
example : LandesNotfallplan.informationenLetzterTag ⟨2027, 5, 31⟩ = DatumZurueck.monateZurueck ⟨2027, 5, 31⟩ 3 := rfl

example : informationenRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja := by decide +kernel

example : informationenRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

example : informationenRechtzeitig ⟨2017, 10, 1⟩ ⟨2017, 7, 6⟩ = .offen := by decide +kernel

example : auflageReicht ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = .ja := by decide +kernel

example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .ja := by decide +kernel

example : nachbarInformieren (.entschieden true .ja) .ja = .ja := by decide

example : nachbarInformieren .keines .ja = .nein := by decide

example : nachbarInformieren (.entschieden false .ja) .ja = .nein := by decide

example : planRechtzeitig ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 2, 1⟩ = .ja ∧ planRechtzeitig ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 2, 15⟩ = .offen
    ∧ planRechtzeitig ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 3, 5⟩ = .nein := by decide +kernel

end AustrianLawLean.StmkKSG.Notfallplaene
