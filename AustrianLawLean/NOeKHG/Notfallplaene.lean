import AustrianLawLean.Grundlagen.LandesNotfallplan

/-!
# NÖ Katastrophenhilfegesetz 2016: externe Notfallpläne (§§ 8, 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20001126). Dokumentnummern: § 8
`LNO40020740`, § 9 `LNO40020741` (beide seit 2. September 2016, keine frühere oder spätere Fassung in der Liste des RIS).

Zitate (wörtlich, gekürzt mit […]):
* **§ 8 Abs 1** (`LNO40020740`): „… externe Notfallpläne zu erstellen; dies hat spätestens innerhalb von zwei Jahren nach dem im
  Abs. 4 genannten Zeitpunkt zu erfolgen.“
* **§ 8 Abs 4** (`LNO40020740`): „… die für die Erstellung der externen Notfallpläne erforderlichen Informationen spätestens drei
  Monate vor der Inbetriebnahme des Betriebes oder einer Änderung des Betriebes, die eine Änderung des Verzeichnisses
  gefährlicher Stoffe zur Folge hat, zur Verfügung zu stellen.“
* **§ 8 Abs 6** (`LNO40020740`): „… sechs Wochen lang während der Amtsstunden zur öffentlichen Einsichtnahme aufzulegen.“
* **§ 8 Abs 8** (`LNO40020740`): „Externe Notfallpläne sind regelmäßig alle drei Jahre sowie bei wesentlichen Änderungen des
  Betriebes zu überprüfen, zu erproben und erforderlichenfalls zu überarbeiten und auf den neuesten Stand zu bringen.“
* **§ 8 Abs 10** (`LNO40020740`): „… mit Bescheid entscheiden, dass sich die Erstellung eines externen Notfallplans erübrigt. Diese
  Entscheidung ist zu begründen.“
* **§ 9 Abs 1** (`LNO40020741`): „… hat die Bezirksverwaltungsbehörde, sofern nicht schon § 8 anzuwenden ist, einen externen
  Notfallplan zu erstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 1. Jänner 2027 beim RIS bei VwGH, Landesverwaltungsgerichten, VfGH und Justiz nach dem Titel des Gesetzes und nach
der Normbezeichnung ‚KHG NÖ 2016‘: kein Treffer (bei VwGH, VfGH und Justiz nur in den Rechtssätzen gesucht). Das Modul stützt sich auf keine Entscheidung.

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

* **Auflage auch des fertigen Plans**: § 8 Abs 7 verlangt, den fertigen Plan während der Amtsstunden zur Einsicht aufzulegen;
  eine Dauer nennt er nicht, deshalb rechnet das Modell dazu nichts.

## Geltungsbeginn

Beide Bestimmungen seit 2. September 2016 (RIS); die Fristfunktionen antworten davor `offen`. `planNoetig` hat kein Datum und
beurteilt nur die geltende Fassung.

## Nicht modelliert

* § 8 Abs 2, 3, 5, 7, 9, 11 (Ziele, Beteiligung, Inhalt, Einsicht ohne Dauer, Anwendung, Verordnung).
* Strafe für die Betreiberin bei versäumter Lieferung (§ 22 Abs 1 Z 1): siehe `NOeKHG.Strafen`.
* § 9 Abs 2: die sinngemäße Geltung des § 8 Abs 2 bis 11 ist nur für die Entscheidung nach Abs 10 berücksichtigt.
* Die Mitteilungs- und Übermittlungspflichten bei Auflage und Absehen.
* Der Seveso-Begriff des Betriebes und die Kategorie A sind Eingaben.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20001126/p8@LNO40020740/abs2-3: Ziele und Beteiligung
@nicht-modelliert 20001126/p8@LNO40020740/abs5: Inhalt des Plans
@nicht-modelliert 20001126/p8@LNO40020740/abs7: Einsicht in den fertigen Plan ohne Dauer
@nicht-modelliert 20001126/p8@LNO40020740/abs9: Anwendung im Ernstfall
@nicht-modelliert 20001126/p8@LNO40020740/abs11: Verordnungsermächtigung
-/

-- Modultabelle: §§ 8, 9 NÖ Katastrophenhilfegesetz 2016 | `planNoetig`, `informationenRechtzeitig`

namespace AustrianLawLean.NOeKHG.Notfallplaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.LandesNotfallplan (Absehen)

/-- Seit diesem Tag gelten §§ 8 und 9. -/
def stichtag : Datum := ⟨2016, 9, 2⟩

/-- Muss die Bezirksverwaltungsbehörde einen externen Notfallplan erstellen? `abfallA` zählt nur, wenn § 8 nicht anzuwenden ist.
Bei Abfalleinrichtungen stützt sich eine Entscheidung nach § 8 Abs 10 auf einen Sicherheitsbericht, den es dort nicht ebenso gibt:
`offen`.

@key 20001126/p8@LNO40020740/abs1
@key 20001126/p8@LNO40020740/abs10
@key 20001126/p9@LNO40020741 -/
def planNoetig (obereKlasse abfallA : Bool) (absehen : Absehen) : Wertung :=
  if obereKlasse then LandesNotfallplan.planNoetig absehen
  else if abfallA then
    match absehen with
    | .keines => .ja
    | .entschieden false _ => .ja
    | .entschieden true _ => .offen
  else .nein

/-- § 8 Abs 1: Ist der externe Plan am Tag `erstellt` rechtzeitig (zwei Jahre nach dem Zeitpunkt des Abs 4)? Beide Lesarten
des Zeitpunkts (Liefertag, letzter Liefertag) müssen übereinstimmen, sonst `offen`.

@key 20001126/p8@LNO40020740/abs1 -/
def planRechtzeitig (inbetriebnahme geliefert erstellt : Datum) : Wertung :=
  LandesNotfallplan.planRechtzeitigNachAbs4 stichtag inbetriebnahme geliefert erstellt

/-- § 8 Abs 4: Informationen drei Monate vor der Inbetriebnahme oder vor einer Änderung, die das Verzeichnis
gefährlicher Stoffe ändert.

@key 20001126/p8@LNO40020740/abs4 -/
def informationenRechtzeitig (inbetriebnahme geliefert : Datum) : Wertung :=
  LandesNotfallplan.informationenRechtzeitig stichtag inbetriebnahme geliefert

/-- § 8 Abs 6: sechs Wochen Auflage des Entwurfs.

@key 20001126/p8@LNO40020740/abs6 -/
def auflageReicht (erster letzter : Datum) : Wertung :=
  LandesNotfallplan.auflageReicht stichtag erster letzter

/-- § 8 Abs 8: Muss der Plan jetzt überprüft werden?

@key 20001126/p8@LNO40020740/abs8 -/
def ueberpruefungFaellig (letzte heute : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  LandesNotfallplan.ueberpruefungFaellig stichtag letzte heute wesentlicheAenderung

/-! ## Sätze und Beispiele -/

/-- Eine begründete Entscheidung mit Bescheid befreit den Betrieb der oberen Klasse; bei der Abfalleinrichtung ist das offen. -/
theorem planNoetig_bescheid :
    planNoetig true false (.entschieden true .ja) = .nein ∧ planNoetig false true (.entschieden true .ja) = .offen := by
  decide

example : planNoetig true false .keines = .ja := by decide

example : planNoetig true false (.entschieden false .ja) = .ja := by decide

example : planNoetig false true .keines = .ja := by decide

example : planNoetig false false .keines = .nein := by decide

-- Der letzte Tag wird zurückgerechnet.
example : LandesNotfallplan.informationenLetzterTag ⟨2027, 5, 31⟩ = DatumZurueck.monateZurueck ⟨2027, 5, 31⟩ 3 := rfl

example : informationenRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 3, 31⟩ = .offen := by decide +kernel

example : informationenRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 3, 30⟩ = .ja := by decide +kernel

example : auflageReicht ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ = .nein := by decide +kernel

example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ .nein = .nein := by decide +kernel

-- Abstand von drei Jahren: am 1. März 2030 noch nicht, am 2. März 2030 fällig.
example : ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ .nein = .nein ∧
    ueberpruefungFaellig ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .ja := by decide +kernel

example : auflageReicht ⟨2027, 1, 7⟩ ⟨2027, 2, 18⟩ = .ja := by decide +kernel

-- § 25 Abs 4: alte Pläne gelten als Pläne nach § 8; ohne Überprüfung seit 2016 ist sie fällig.
example : ueberpruefungFaellig ⟨2016, 1, 1⟩ ⟨2027, 1, 1⟩ .nein = .ja := by decide +kernel

example : ueberpruefungFaellig ⟨2016, 9, 1⟩ ⟨2019, 1, 1⟩ .nein = .offen := by decide +kernel

example : planRechtzeitig ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 2, 1⟩ = .ja ∧ planRechtzeitig ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 2, 15⟩ = .offen
    ∧ planRechtzeitig ⟨2028, 6, 1⟩ ⟨2028, 2, 1⟩ ⟨2030, 3, 5⟩ = .nein := by decide +kernel

end AustrianLawLean.NOeKHG.Notfallplaene
