import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VbgKBBG.Gruppen

/-!
# Vorarlberg KBBG §§ 9, 9a und 32: Betriebsbewilligung, Bewilligungsfiktion und Betriebseinstellung

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0, Fassung vom 26. Dezember 2026. § 9 Dokumentnummer LVB40045803
(bis 17. August 2026: LVB40043012), § 9a LVB40045807, § 32 LVB40045805, § 47 LVB40043049.

§ 9 Abs 1: „Der Betrieb einer Kinderbildungs- und -betreuungseinrichtung darf nur mit Bewilligung der Landesregierung
aufgenommen werden (Betriebsbewilligung). Weitere Voraussetzung für die Aufnahme des Betriebes ist, dass die nach dem
Baugesetz erforderliche Berechtigung zur Benützung vorliegt.“

§ 9 Abs 3 Satz 1: „Die Betriebsbewilligung ist binnen zwei Monaten nach Vorliegen des vollständigen Antrages mit Bescheid,
erforderlichenfalls unter Vorschreibung von Auflagen, Bedingungen und Befristungen, zu erteilen, wenn die Angaben und
Unterlagen nach Abs. 2 Gewähr bieten, dass die nach diesem Gesetz für den ordnungsgemäßen Betrieb der Kinderbildungs- und
-betreuungseinrichtung vorgesehenen Voraussetzungen, insbesondere die pädagogischen, personellen, sachlichen und
organisatorischen Erfordernisse nach dem 3. Abschnitt erfüllt sind.“

§ 9 Abs 4 Satz 1: „Liegt ein vollständiger Antrag im Sinne des Abs. 2 vor und wird kein Bescheid nach Abs. 3 innerhalb der dort
genannten Frist erlassen, gilt die Betriebsbewilligung von Gesetzes wegen als erteilt.“

§ 9 Abs 5 Satz 1: „Die Abs. 1 bis 4 finden sinngemäß auch bei Änderungen des Betriebs der Kinderbildungs- und
-betreuungseinrichtung Anwendung, soweit sie von Einfluss auf die nach Abs. 2 erforderlichen Angaben und Unterlagen sind; dies
gilt nicht bei einer Reduktion der Gruppenanzahl oder lediglich geringfügigen Änderungen der Öffnungszeiten.“
Bis 17. August 2026 fehlte die Ausnahme für die Reduktion der Gruppenanzahl: „dies gilt nicht bei lediglich geringfügigen
Änderungen der Öffnungszeiten“.

§ 9a: „Der Betrieb einer Kinderbildungs- und -betreuungseinrichtung kann vom Rechtsträger zum Ende des Betreuungsjahres
eingestellt werden. Die Einstellung ist der Landesregierung unter Angabe der Dauer zumindest zwei Monate im Vorhinein schriftlich
bekanntzugeben. Wird der Betrieb für einen Zeitraum von mehr als drei Jahren eingestellt, erlischt die Betriebsbewilligung.“

§ 32 Abs 2: „Der Betrieb von Kinderspielgruppen darf nur mit Bewilligung der Landesregierung aufgenommen werden
(Betriebsbewilligung); die Bestimmungen des § 9 (Betriebsaufnahmeverfahren) und des § 9a (Betriebseinstellung) gelten
sinngemäß.“

§ 47 Abs 4: „Eine Kinderbildungs- und -betreuungseinrichtung im Sinne des zweiten Hauptstückes, deren Betrieb nach § 4 KGG oder
nach §§ 31 oder 31a KJH-G angezeigt und nicht untersagt worden ist, gilt als nach § 9 bewilligt.“

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2023 in Kraft. Verfahren, die vor dem 11. September 2023 eingeleitet wurden, laufen nach dem
früheren Recht (§ 47 Abs 3 letzter Satz: „Für Bau- und Betriebsaufnahmeverfahren, die vor dem 11. September 2023 eingeleitet
werden, gelten anstelle der §§ 8, 9 und 32 die Bestimmungen der §§ 3 und 4 KGG sowie der §§ 31 und 31a KJH-G.“). § 9 Abs 5 in
der neuen Fassung und § 9a gelten seit 18. August 2026 (LGBl. Nr. 39/2026). Die Funktionen mit `stichtag` geben davor `none`
oder rechnen nach der früheren Fassung.

## Lesarten

* **Zwei Monate** (Abs 3) ab dem Tag, an dem der vollständige Antrag vorliegt (§ 32 Abs 2 AVG). Fällt das Ende auf einen freien
  Tag, ist offen, ob § 33 Abs 2 AVG die Entscheidungsfrist verschiebt.
* **Erlassen** ist mit der Zustellung; die Eingabe `bescheid` ist dieser Tag.
* **Fiktion erst nach Ablauf**: am letzten Tag der Frist ist sie noch nicht eingetreten.
* **Verfahrenseinleitung** (§ 47 Abs 3) und Vollständigkeit des Antrags sind zwei Tage; für das anzuwendende Recht zählt die
  Einleitung.
* **Verringerung der Gruppen und geringfügige Zeitänderung zusammen** (§ 9 Abs 5): Der Satz verbindet die Ausnahmen mit
  „oder“; ob beide in einer Änderung zusammen ausgenommen sind, ist `offen`. „Reduktion“ allein (ohne andere Änderung) ist
  die Lesart des Modells.
* **Ende des Betreuungsjahres** (§ 9a Satz 1 und 2): der Tag vor dem zweiten Montag im September. „Zumindest zwei Monate im
  Vorhinein“: die Bekanntgabe plus zwei Monate liegt nicht nach diesem Tag.
* **Mehr als drei Jahre**: gerechnet vom ersten Tag ohne Betrieb bis zur Wiederaufnahme; genau drei Jahre lassen die
  Bewilligung bestehen. Ob die angekündigte oder die tatsächliche Dauer zählt, entscheidet das Modell nicht: Die Eingaben
  sind die Tage, auf die es ankommen soll.

## Rechtsprechung

Abgefragt am 26.12.2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG: zwei Treffer, beide zu Oberösterreich), Norm
‚Vbg KBBG‘ und Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘ (LVwG, VwGH, Justiz) sowie ‚Kinderbildungs- UND Vorarlberg‘:
keine Entscheidung zu diesem Gesetz.

## Nicht modelliert

* § 8 (Bauverfahren) und § 9 Abs 2 (Beilagen des Antrags) und die Voraussetzungen der Bewilligung nach dem 3. Abschnitt im
  Einzelnen; die Vollständigkeit ist Eingabe.
* § 9 Abs 3 Satz 2 (Untersagung): Folge, keine Rechenregel.
* § 47 Abs 5 (Kinderspielgruppen nach § 31 KJH-G) rechnet wie Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 9a, 32 Abs 2, 47 Abs 3 und 4 Vbg KBBG: Betriebsbewilligung, Bewilligungsfiktion nach zwei Monaten, Änderungen, Einstellung zum Ende des Betreuungsjahres, Erlöschen | `fiktionEingetreten`, `aenderungBewilligungspflichtig`, `einstellungRechtzeitig`, `bewilligungErloschen`

namespace AustrianLawLean.VbgKBBG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Verfahren ab diesem Tag laufen nach §§ 9 und 32 (§ 47 Abs 3 letzter Satz). -/
def verfahrenAb : Datum := ⟨2023, 9, 11⟩

/-- Inkrafttreten der Novelle LGBl. Nr. 39/2026 (§ 9 Abs 5 neu, § 9a). -/
def novelle2026 : Datum := ⟨2026, 8, 18⟩

/-! ## § 9: Betrieb nur mit Bewilligung -/

/-- Woher die Bewilligung kommt. -/
inductive Grundlage where
  /-- Bescheid oder Fiktion nach § 9 Abs 3 und 4. -/
  | bewilligt
  /-- § 47 Abs 4: angezeigt und nicht untersagt nach altem Recht. -/
  | alteAnzeige
  /-- Keine. -/
  | keine
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Liegen die beiden dort genannten Erfordernisse der Betriebsaufnahme vor (Bewilligung und
Benützungsberechtigung nach dem Baugesetz)? Der Satz nennt notwendige Bedingungen: `false` heißt, der Betrieb darf nicht
aufgenommen werden; `true` sagt nur, dass diese beiden erfüllt sind. Bei einer alten Anzeige (§ 47 Abs 4) gilt die
Einrichtung als bewilligt. -/
def aufnahmeErfordernisseErfuellt (g : Grundlage) (benuetzungsberechtigung : Bool) : Bool :=
  g != .keine && benuetzungsberechtigung

/-- § 9 Abs 3 Satz 1: Ende der Entscheidungsfrist (rechnerisch). -/
def fristEnde (vollstaendig : Datum) : Datum := vollstaendig.plusMonate 2

/-- § 9 Abs 4 Satz 1: Gilt die Bewilligung am Tag `heute` als erteilt? `eingeleitet` ist der Tag, an dem das Verfahren
eingeleitet wurde (vor dem 11. September 2023: altes Recht, `none`), `vollstaendig` der Tag, an dem der vollständige Antrag
vorlag, `bescheid` der Tag der Erlassung eines Bescheids nach Abs 3 (`none`: keiner). -/
def fiktionEingetreten (eingeleitet vollstaendig : Datum) (bescheid : Option Datum) (heute : Datum) : Option Wertung :=
  if Datum.lt eingeleitet verfahrenAb then none else
  let fristNichtAbgelaufen := (rechtzeitigMitOderOhneVerschiebung (fristEnde vollstaendig) heute)
  let bescheidFehlt : Wertung :=
    match bescheid with
    | none => .ja
    | some b => (rechtzeitigMitOderOhneVerschiebung (fristEnde vollstaendig) b).nicht
  some (fristNichtAbgelaufen.nicht.und bescheidFehlt)

/-! ## § 9 Abs 5: Änderungen -/

/-- Die Teile einer Änderung des Betriebs. -/
structure Aenderung where
  /-- Die Änderung wirkt auf Angaben oder Unterlagen nach § 9 Abs 2. -/
  einfluss : Bool
  /-- Die Zahl der Gruppen wird verringert. -/
  wenigerGruppen : Bool
  /-- Die Öffnungszeiten werden geändert. -/
  oeffnungszeiten : Bool
  /-- Die Änderung der Öffnungszeiten ist geringfügig. -/
  geringfuegig : Wertung := .offen
  /-- Es wird noch etwas anderes geändert. -/
  sonstiges : Bool

/-- § 9 Abs 5 Satz 1: Ist die Änderung als Ganzes ausgenommen? Nur eine Verringerung der Gruppen (seit 18. August 2026) oder
nur eine geringfügige Änderung der Öffnungszeiten. Beides zusammen ist offen. -/
def ausnahme (stichtag : Datum) (a : Aenderung) : Wertung :=
  if a.sonstiges then .nein else
  let gruppen := a.wenigerGruppen && Datum.le novelle2026 stichtag
  match a.wenigerGruppen, a.oeffnungszeiten with
  | false, false => .nein
  | true, false => Wertung.ofBool gruppen
  | false, true => a.geringfuegig
  | true, true => (Wertung.ofBool gruppen).und (a.geringfuegig.und .offen)

/-- § 9 Abs 5 Satz 1: Braucht die Änderung am `stichtag` eine Bewilligung? Vor dem 11. September 2023 `none`. -/
def aenderungBewilligungspflichtig (stichtag : Datum) (a : Aenderung) : Option Wertung :=
  if Datum.lt stichtag verfahrenAb then none else
  some ((Wertung.ofBool a.einfluss).und (ausnahme stichtag a).nicht)

/-! ## § 9a: Einstellung -/

/-- § 9a Satz 1 und 2: Ist die Einstellung zum Ende des Betreuungsjahres rechtzeitig und vollständig bekanntgegeben?
`betriebsjahrEnde` ist der letzte Tag des Betreuungsjahres, mit dessen Ablauf eingestellt wird (nicht der letzte Öffnungstag): Er ist (der Tag vor dem
zweiten Montag im September, § 22 Abs 1), sonst regelt § 9a die Einstellung nicht (`none`). Schriftlich, mit Angabe der
Dauer und zumindest zwei Monate vorher. Vor dem 18. August 2026 `none`. -/
def einstellungRechtzeitig (bekanntgegeben betriebsjahrEnde : Datum) (schriftlich dauerAngegeben : Bool) : Option Bool :=
  if Datum.lt bekanntgegeben novelle2026 then none else
  if betriebsjahrEnde.plusTage 1 ≠ AustrianLawLean.VbgKBBG.Gruppen.betreuungsjahrBeginn betriebsjahrEnde.jahr then none else
  some (schriftlich && dauerAngegeben && Datum.le (bekanntgegeben.plusMonate 2) betriebsjahrEnde)

/-- § 9a Satz 3: Erlischt die Bewilligung, weil der Betrieb ab `ersterTagOhne` bis zur Wiederaufnahme am `wiederaufnahme`
eingestellt wird? Maßgebend ist, ob der Zeitraum länger als drei Jahre ist. Einstellungen, die vor dem 18. August 2026
beginnen, und eine Wiederaufnahme vor dem ersten Tag ohne Betrieb: `none`. -/
def bewilligungErloschen (ersterTagOhne wiederaufnahme : Datum) : Option Bool :=
  if Datum.lt ersterTagOhne novelle2026 || Datum.lt wiederaufnahme ersterTagOhne then none else
  some (Datum.lt (ersterTagOhne.plusJahre 3) wiederaufnahme)

/-! ## Beispiele und Sätze -/

/-- § 9 Abs 1: beide Voraussetzungen und die alte Anzeige. -/
theorem vbg_kbbg_betrieb_aufnahme_beispiele :
    aufnahmeErfordernisseErfuellt .bewilligt true = true ∧ aufnahmeErfordernisseErfuellt .alteAnzeige true = true ∧
    aufnahmeErfordernisseErfuellt .bewilligt false = false ∧ aufnahmeErfordernisseErfuellt .keine true = false := by decide

/-- § 9 Abs 1: ohne Benützungsberechtigung nie. -/
theorem ohne_benuetzung_nie (g : Grundlage) : aufnahmeErfordernisseErfuellt g false = false := by
  simp [aufnahmeErfordernisseErfuellt]

example : aufnahmeErfordernisseErfuellt .bewilligt false = false := ohne_benuetzung_nie _

/-- § 9 Abs 4: Antrag vollständig am 1. März 2026 (Freitag, 1. Mai, ist frei). Ohne Bescheid ist am 30. April noch nichts
eingetreten, am 2. und 3. Mai offen und ab 5. Mai die Bewilligung fingiert; ein Bescheid am 30. April verhindert sie. Ein vor
dem 11. September 2023 eingeleitetes Verfahren läuft nach altem Recht, auch wenn der Antrag später vollständig wird. -/
theorem vbg_kbbg_fiktion_beispiele :
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 4, 30⟩ = some .nein ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 1⟩ = some .nein ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 2⟩ = some .offen ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 4⟩ = some .offen ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 3⟩ = some .offen ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none ⟨2026, 5, 5⟩ = some .ja ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 4, 30⟩) ⟨2026, 6, 1⟩ = some .nein ∧
    fiktionEingetreten ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 5, 6⟩) ⟨2026, 6, 1⟩ = some .ja ∧
    fiktionEingetreten ⟨2023, 8, 1⟩ ⟨2023, 10, 1⟩ none ⟨2024, 1, 1⟩ = none := by decide

/-- § 9 Abs 5: Weniger Gruppen sind seit 18. August 2026 bewilligungsfrei, davor nicht. -/
theorem weniger_gruppen_seit_novelle :
    let a : Aenderung := { einfluss := true, wenigerGruppen := true, oeffnungszeiten := false, sonstiges := false }
    aenderungBewilligungspflichtig ⟨2026, 8, 17⟩ a = some .ja ∧
    aenderungBewilligungspflichtig ⟨2026, 8, 18⟩ a = some .nein := by decide

/-- § 9 Abs 5: Geänderte Öffnungszeiten: geringfügig frei, sonst pflichtig, ungeklärt offen; weniger Gruppen zusammen mit
geringfügiger Änderung offen; Sonstiges macht pflichtig; ohne Einfluss nie. -/
theorem oeffnungszeiten_und_einfluss :
    let a : Aenderung :=
      { einfluss := true, wenigerGruppen := false, oeffnungszeiten := true, geringfuegig := .ja, sonstiges := false }
    aenderungBewilligungspflichtig ⟨2026, 12, 1⟩ a = some .nein ∧
    aenderungBewilligungspflichtig ⟨2026, 12, 1⟩ { a with geringfuegig := .nein } = some .ja ∧
    aenderungBewilligungspflichtig ⟨2026, 12, 1⟩ { a with geringfuegig := .offen } = some .offen ∧
    aenderungBewilligungspflichtig ⟨2026, 12, 1⟩ { a with wenigerGruppen := true } = some .offen ∧
    aenderungBewilligungspflichtig ⟨2026, 12, 1⟩ { a with sonstiges := true } = some .ja ∧
    aenderungBewilligungspflichtig ⟨2026, 12, 1⟩ { a with einfluss := false, geringfuegig := .nein } = some .nein ∧
    aenderungBewilligungspflichtig ⟨2023, 9, 10⟩ a = none := by decide

/-- § 9a: Ende des Betreuungsjahres 2026/27 ist der 12. September 2027; zwei Monate, Schriftform und Dauer. -/
theorem vbg_kbbg_einstellung_beispiele :
    einstellungRechtzeitig ⟨2027, 7, 12⟩ ⟨2027, 9, 12⟩ true true = some true ∧
    einstellungRechtzeitig ⟨2027, 7, 13⟩ ⟨2027, 9, 12⟩ true true = some false ∧
    einstellungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 9, 12⟩ false true = some false ∧
    einstellungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 9, 12⟩ true false = some false ∧
    einstellungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 8, 31⟩ true true = none ∧
    einstellungRechtzeitig ⟨2026, 8, 17⟩ ⟨2026, 9, 13⟩ true true = none := by decide +kernel

/-- § 9a Satz 3: Genau drei Jahre lassen die Bewilligung bestehen, ein Tag mehr beendet sie. -/
theorem vbg_kbbg_erloeschen_grenze :
    bewilligungErloschen ⟨2027, 9, 13⟩ ⟨2030, 9, 13⟩ = some false ∧
    bewilligungErloschen ⟨2027, 9, 13⟩ ⟨2030, 9, 14⟩ = some true ∧
    bewilligungErloschen ⟨2026, 8, 17⟩ ⟨2030, 1, 1⟩ = none ∧
    bewilligungErloschen ⟨2027, 9, 13⟩ ⟨2027, 9, 12⟩ = none := by decide

end AustrianLawLean.VbgKBBG.Betrieb
