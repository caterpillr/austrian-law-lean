import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Unwirksame Beiträge und Versicherungsmonate (§§ 230 bis 233 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 230 (`NOR40070988`), § 231
(`NOR40211079`), § 232 (`NOR40211080`), § 233 (`NOR40060053`).

Zitate:
* **§ 230 Abs 1 ASVG:** „Beiträge, die nach dem Stichtage (§ 223 Abs. 2) für einen anderen Beitragszeitraum als den letzten dem
  Stichtag zeitlich unmittelbar vorangehenden entrichtet werden, sind für die Leistung aus dem eingetretenen Versicherungsfall
  unwirksam.“
* **§ 230 Abs 2 lit c ASVG:** „auf Beiträge nach § 68a, wenn sie innerhalb von drei Monaten ab Vorschreibung nachentrichtet
  wurden;“
* **§ 230 Abs 2 lit e ASVG:** „auf Beiträge, die wegen Verletzung der Meldepflicht nachzuzahlen waren, soweit auf sie nicht § 56
  Anwendung findet und soweit die Meldepflicht anderen Personen als dem Versicherten selbst obliegt;“
* **§ 231 Z 1 lit a ASVG:** „Jeder Kalendermonat, in dem mindestens Versicherungszeiten in der Dauer von 15 Tagen oder zwei
  ganze Beitragswochen, für die der Beitrag nach Beitragsklassen berechnet worden ist, oder eine solche Beitragswoche und acht
  Tage an sonstigen Versicherungszeiten liegen, ist ein Versicherungsmonat.“
* **§ 231 Z 1 lit b Satz 2 ASVG:** „Der letzte im Kalenderjahr liegende Kalendermonat, in dem - auch nach dem Zuzählen von
  Versicherungszeiten aus vorangegangenen Kalendermonaten - Zeiten vorliegen, die das Mindestausmaß nach lit. a nicht erreichen,
  gilt jedenfalls als Versicherungsmonat.“
* **§ 231 Z 3 ASVG:** „Der erste volle Kalendermonat nach der Erfüllung der Voraussetzungen gemäß den §§ 227a oder 228a und die
  folgenden Kalendermonate sind Versicherungsmonate. Letzter Versicherungsmonat ist der Kalendermonat, in dem die
  Voraussetzungen gemäß den §§ 227a oder 228a wegfallen.“
* **§ 232 Abs 1 Satz 2 ASVG:** „Hat keine der in dem Versicherungsmonat liegenden Arten von Versicherungszeiten das zeitliche
  Übergewicht, so bestimmt sich die Art des Versicherungsmonates nach der im § 231 Z 1 drittletzter und vorletzter Satz
  angegebenen Reihenfolge.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §230‘: 1, ‚§231‘: 7, ‚§232‘: 3, ‚§233‘: 3 Treffer). VwGH und VfGH nicht
abgefragt.
* **OGH RS0084808** (`ECLI:AT:OGH0002:1991:RS0084808`): Die Ausnahme nach § 230 Abs 2 lit a verlangt ein vor dem Stichtag
  eingeleitetes Verfahren über die Versicherungsberechtigung; das Pensionsverfahren genügt nicht.
* **OGH RS0143679** (`ECLI:AT:OGH0002:2025:RS0143679`): »Der Begriff der „Tage" ist dahin zu verstehen, dass damit jeder
  Kalendertag gemeint ist, an dem eine Pflichtversicherung aufgrund einer Erwerbstätigkeit besteht.« (zu § 231 Z 1 lit a).
* **OGH RS0129816** (`ECLI:AT:OGH0002:2014:RS0129816`): »Für Zwecke des § 232 Abs 1 ASVG hat jeder Kalendermonat seine
  tatsächliche Anzahl von Tagen, nicht eine fiktive Dauer von 30 Tagen.«
* **OGH RS0102492** (`ECLI:AT:OGH0002:1996:RS0102492`): Deckende Zeiten aus mehreren Dienstverhältnissen sind nur einfach zu
  zählen.
* **OGH RS0116793** (`ECLI:AT:OGH0002:2002:RS0116793`): »Kindererziehungsmonate wirken sich für die Begründung eines
  Pensionsanspruches nur aus, wenn im jeweiligen Zeitraum keine anderen Versicherungsmonate vorhanden sind.«

## Annahmen

* § 230 (`unwirksamNach230`) für Stichtage ab 1. Jänner 2006, davor `offen`. Die Funktionen zu §§ 231 bis 233 nehmen keinen Tag und
  rechnen ohne Prüfung nach der gelesenen Fassung (§§ 231 und 232 in Kraft seit 1. Jänner 2020, § 233 seit 1. Jänner 2005); ob sie
  für einen früheren Stichtag gilt, prüft die Aufruferin.
* Die Tage eines Kalendermonats sind schon bereinigt (deckende Zeiten einfach gezählt). Die Zusammenrechnung nach lit b rechnet
  das Modell nur in Tagen, nicht mit Beitragswochen.
* Der erste Erziehungsmonat bei Geburt am Monatsersten ist offen (Eingabe).

## Nicht modelliert

@nicht-modelliert p231/z1/s2: Reihenfolge der Zweige der Pensionsversicherung bei gleicher Art (Zuordnung zwischen Zweigen)
@nicht-modelliert p231/z1/strich1: Zweigreihenfolge
@nicht-modelliert p231/z1/strich2: Zweigreihenfolge
@nicht-modelliert p231/z1/strich3: Zweigreihenfolge
@nicht-modelliert p231/z1/s3: Verweis auf §§ 244 Abs 2 und 249 Abs 1
@nicht-modelliert p232/abs2: Zuordnung des Monats zu einem Zweig
@nicht-modelliert p232/abs3: Zuordnung des Monats zu einem Träger

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 230 bis 233 ASVG (unwirksame Beiträge, Versicherungsmonate), OGH RS0143679, RS0084808 | `asvg_monat_fuenfzehn_tage`, `asvg_zusammenrechnung_im_jahr`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.VersicherungsmonatPension231

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 230: unwirksame Beiträge -/

/-- § 230 Abs 2: die Ausnahmen. -/
inductive Ausnahme230 where
  /-- lit a: Versicherungspflicht oder -berechtigung erst nach dem Stichtag in einem vorher eingeleiteten Verfahren. -/
  | verfahren (vorStichtagEingeleitet : Bool)
  /-- lit b: Nachzahlung nach gerichtlicher Entscheidung oder Vergleich über Entgelt. -/
  | gerichtUeberEntgelt
  /-- lit c: Beiträge nach § 68a, binnen drei Monaten ab Vorschreibung. -/
  | nachentrichtung68a (vorschreibung : Datum)
  /-- lit d, f, g, h: Überweisungen, Beiträge des Bundes oder öffentlicher Fonds, Erhöhung nach § 261b. -/
  | ueberweisungOderOeffentlich
  /-- lit e: Nachzahlung wegen verletzter Meldepflicht. -/
  | meldepflichtverletzung (meldepflichtAndererPerson par56Anwendbar : Bool)

/-- § 230 Abs 2: Greift die Ausnahme für eine Zahlung am Tag `zahlung`?

    @key p230/abs2/lita
    @key p230/abs2/litb
    @key p230/abs2/litc
    @key p230/abs2/litd
    @key p230/abs2/lite
    @key p230/abs2/litf
    @key p230/abs2/litg
    @key p230/abs2/lith -/
def ausnahmeGreift (k : Fristkalender) (zahlung : Datum) : Ausnahme230 → Wertung
  | .verfahren vorher => ofBool vorher
  | .gerichtUeberEntgelt => ja
  | .nachentrichtung68a v => inFristVerschiebungOffen k (v.plusMonate 3) zahlung
  | .ueberweisungOderOeffentlich => ja
  | .meldepflichtverletzung andere par56 => ofBool (andere && !par56)

/-- § 230 Abs 1 und 2: Ist der Beitrag für den eingetretenen Versicherungsfall unwirksam? `letzterZeitraum`: er gilt dem letzten
Beitragszeitraum unmittelbar vor dem Stichtag. Vor der Fassung `offen`.

    @key p230/abs1
    @key p230/abs2/satz1 -/
def unwirksamNach230 (k : Fristkalender) (zahlung stichtag : Datum) (letzterZeitraum : Bool) (ausnahme : Option Ausnahme230) :
    Wertung :=
  seit ⟨2006, 1, 1⟩ stichtag
    (if zahlung.le stichtag || letzterZeitraum then nein
     else match ausnahme with
       | none => ja
       | some a => nicht (ausnahmeGreift k zahlung a))

/-! ## § 231: Versicherungsmonate -/

/-- § 231 Z 1 lit a: Ist der Kalendermonat ein Versicherungsmonat? `tage`: Versicherungszeiten in Tagen; `wochen`: ganze
Beitragswochen nach Beitragsklassen (mit `tage` als sonstige Tage daneben).

    @key p231/z1/lita -/
def monatQualifiziert (tage wochen : Nat) : Bool := decide (15 ≤ tage) || decide (2 ≤ wochen) || (decide (wochen = 1) && decide (8 ≤ tage))

/-- Stand beim Durchlaufen der Monate eines Kalenderjahres: gezählte Monate, mitgenommene Tage, offener Rest. -/
structure Lauf where
  monate : Nat
  uebertrag : Nat
  deriving DecidableEq

/-- Ein Monat mit `tage` Tagen: ab 15 ist er selbst ein Versicherungsmonat; sonst wandern die Tage in den Übertrag, und erreicht
dieser mit diesem Monat 15, ist dieser Monat der Versicherungsmonat. -/
def monatsSchritt (l : Lauf) (tage : Nat) : Lauf :=
  if 15 ≤ tage then { l with monate := l.monate + 1 }
  else if tage = 0 then l
  else if 15 ≤ l.uebertrag + tage then ⟨l.monate + 1, 0⟩
  else ⟨l.monate, l.uebertrag + tage⟩

/-- § 231 Z 1 lit b: Versicherungsmonate eines Kalenderjahres aus den Tagen der Monate (Z 1, ohne Beitragswochen). Ein am
Jahresende übrig bleibender Rest ergibt einen weiteren Monat.

    @key p231/t1/satz1
    @key p231/z1/satz1
    @key p231/z1/litb/satz1
    @key p231/z1/litb/satz2 -/
def versicherungsmonateImJahr (tageJeMonat : List Nat) : Nat :=
  let l := tageJeMonat.foldl monatsSchritt ⟨0, 0⟩
  l.monate + (if 0 < l.uebertrag then 1 else 0)

/-- § 231 Z 1 Schlussteil: Vorrang sich deckender Versicherungszeiten beim Zählen (kleiner ist stärker). Ersatzzeit und
Teilversicherung stehen im selben Glied. -/
inductive Zeitart where
  | pflichtErwerb
  | ersatz
  | teilversicherung
  | freiwillig
  deriving DecidableEq

/-- § 231 Z 1: der Rang der Zeitart.

    @key p231/z1/s1
    @key p231/z1/litb/s1 -/
def rang231 : Zeitart → Nat
  | .pflichtErwerb => 0
  | .ersatz => 1
  | .teilversicherung => 1
  | .freiwillig => 2

/-- § 231 Z 2: Ein Monat mit Schul- oder Studienzeit ohne Beiträge zählt nur, wenn kein sonstiger leistungswirksamer Monat nach
Z 1 vorliegt. Z 3 zählt daneben; Z 4 lit a, b: Z 1 oder 2 und Z 3 im selben Monat sind zwei Versicherungsmonate.

    @key p231/z2
    @key p231/z4/satz1
    @key p231/z4/lita
    @key p231/z4/litb -/
def zaehlungImKalendermonat (z1 z2 z3 : Bool) : Nat := (if z1 then 1 else if z2 then 1 else 0) + (if z3 then 1 else 0)

/-- Kalendermonat als fortlaufende Zahl. -/
def monatsindex (d : Datum) : Nat := d.jahr * 12 + (d.monat - 1)

/-- § 231 Z 3 Satz 1: erster Versicherungsmonat der Kindererziehung. Beginnt die Voraussetzung nach dem Monatsersten, ist es der
nächste Monat; am Monatsersten selbst ist offen, ob dieser Monat schon zählt (`ersterZaehlt`).

    @key p231/z3/satz1 -/
def ersterErziehungsmonat (beginn : Datum) (ersterZaehlt : Wertung) : Option Nat :=
  if beginn.tag ≠ 1 then some (monatsindex beginn + 1)
  else match ersterZaehlt with
    | .ja => some (monatsindex beginn)
    | .nein => some (monatsindex beginn + 1)
    | .offen => none

/-- § 231 Z 3: Versicherungsmonate der Kindererziehung vom ersten bis zum Monat des Wegfalls.

    @key p231/z3/satz2 -/
def erziehungsVersicherungsmonate (beginn wegfall : Datum) (ersterZaehlt : Wertung) : Option Nat :=
  (ersterErziehungsmonat beginn ersterZaehlt).map fun a => monatsindex wegfall + 1 - a

/-! ## § 232: Art des Versicherungsmonats -/

/-- Woher der Monat stammt. -/
inductive Herkunft where
  /-- § 231 Z 1: Tage je Art im Monat. -/
  | z1 (pflicht ersatz teil freiwillig : Nat)
  /-- § 231 Z 2 (Schule, Studium). -/
  | z2
  /-- § 231 Z 3 (Kindererziehung). -/
  | z3

/-- § 232 Abs 1: die Art des Versicherungsmonats nach zeitlichem Übergewicht, bei Gleichstand nach der Reihenfolge des § 231 Z 1.
Z 2 und 3 sind Ersatzmonate. Stehen Ersatzzeit und Teilversicherung gleich an der Spitze, gibt die Reihenfolge nichts her
(`none`), ebenso ohne Tage.

    @key p232/abs1/satz1
    @key p232/abs1/satz2
    @key p232/abs1/satz3 -/
def monatsart : Herkunft → Option Zeitart
  | .z2 => some .ersatz
  | .z3 => some .ersatz
  | .z1 p e t f =>
    let m := max (max p e) (max t f)
    if m = 0 then none
    else if p = m then some .pflichtErwerb
    else if e = m ∧ t = m then none
    else if e = m then some .ersatz
    else if t = m then some .teilversicherung
    else some .freiwillig

/-! ## § 233: sich deckende Versicherungsmonate -/

/-- § 233: Arten der Versicherungsmonate. -/
inductive Monatsart233 where
  | pflichtErwerb
  | ersatzLeistungswirksam
  /-- Monat nach § 227a oder § 228a, der als Beitragsmonat der Pflichtversicherung zu berücksichtigen ist (§ 236 Abs 4a). -/
  | erziehungAlsBeitragsmonat
  | erziehungSonst
  | teilversicherung
  | freiwillig
  | ersatzUnwirksam
  deriving DecidableEq

/-- Wofür sich deckende Monate gewertet werden. -/
inductive Zweck233 where
  /-- Abs 1: Bemessungsgrundlagen, Steigerungsbetrag, Leistungszugehörigkeit. -/
  | bemessung
  /-- Abs 2: Wartezeit. -/
  | wartezeit
  deriving DecidableEq

/-- § 233 Abs 1 und 2: Rang (kleiner geht vor). In Abs 1 ist auch die Erziehungszeit, die als Beitragsmonat gilt, eine Erziehungszeit
im Sinn der §§ 227a und 228a.

    @key p233/abs1
    @key p233/abs2 -/
def rang233 : Zweck233 → Monatsart233 → Nat
  | .bemessung, .pflichtErwerb => 0
  | .bemessung, .ersatzLeistungswirksam => 1
  | .bemessung, .teilversicherung => 1
  | .bemessung, .freiwillig => 2
  | .bemessung, .erziehungAlsBeitragsmonat => 3
  | .bemessung, .erziehungSonst => 3
  | .bemessung, .ersatzUnwirksam => 4
  | .wartezeit, .pflichtErwerb => 0
  | .wartezeit, .erziehungAlsBeitragsmonat => 1
  | .wartezeit, .teilversicherung => 1
  | .wartezeit, .ersatzLeistungswirksam => 2
  | .wartezeit, .freiwillig => 3
  | .wartezeit, .erziehungSonst => 4
  | .wartezeit, .ersatzUnwirksam => 5

/-- § 233: Von zwei sich deckenden Monaten zählt nur einer: der mit dem kleineren Rang (bei gleichem Rang der erste, die Frage
bleibt dann gleichgültig für das Zählen).

    @key p233/abs1
    @key p233/abs2 -/
def gezaehlter (z : Zweck233) (a b : Monatsart233) : Monatsart233 := if rang233 z b < rang233 z a then b else a

/-- § 233 Abs 3: Ein voller Kalendermonat als leistungsunwirksamer Ersatzmonat, für den freiwillige Beiträge (nicht
Höherversicherung) geleistet wurden, zählt für die Höhe als leistungswirksam.

    @key p233/abs3 -/
def wirksamDurchFreiwillige (vollerUnwirksamerErsatzmonat freiwilligeBeitraege nurHoeherversicherung : Bool) : Bool :=
  vollerUnwirksamerErsatzmonat && freiwilligeBeitraege && !nurHoeherversicherung

/-! ## Sätze -/

/-- 15 Tage reichen, 14 nicht; zwei Beitragswochen oder eine Woche und acht Tage reichen. -/
theorem asvg_monat_fuenfzehn_tage :
    monatQualifiziert 15 0 = true ∧ monatQualifiziert 14 0 = false ∧ monatQualifiziert 0 2 = true ∧
    monatQualifiziert 8 1 = true ∧ monatQualifiziert 7 1 = false ∧ monatQualifiziert 7 0 = false := by decide

/-- Zwei Wochen Arbeit allein im Jahr sind trotzdem ein Versicherungsmonat (der Rest zählt am Jahresende), 14 Tage im Mai und
14 im Juni ergeben nur einen Monat. -/
theorem asvg_zusammenrechnung_im_jahr :
    versicherungsmonateImJahr [0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0] = 1 ∧
    versicherungsmonateImJahr [0, 0, 0, 0, 14, 14, 0, 0, 0, 0, 0, 0] = 1 ∧
    versicherungsmonateImJahr [8, 8] = 1 ∧ versicherungsmonateImJahr [8, 7] = 1 ∧ versicherungsmonateImJahr [8, 6] = 1 ∧
    versicherungsmonateImJahr [8, 8, 8, 8] = 2 ∧ versicherungsmonateImJahr [10, 20, 4] = 2 ∧
    versicherungsmonateImJahr [10, 20, 5] = 2 ∧ versicherungsmonateImJahr [1, 15, 1] = 2 ∧
    versicherungsmonateImJahr [] = 0 := by decide

/-- Zahlung nach dem Stichtag für einen älteren Zeitraum ist unwirksam, am Stichtag nicht; Ausnahmen retten. -/
theorem asvg_beitraege_nach_stichtag :
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false none = ja ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false none = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ true none = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some (.verfahren true)) = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some (.verfahren false)) = ja ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some .gerichtUeberEntgelt) = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some .ueberweisungOderOeffentlich) = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some (.meldepflichtverletzung true false)) = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some (.meldepflichtverletzung false false)) = ja ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false (some (.meldepflichtverletzung true true)) = ja ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 6, 2⟩ ⟨2027, 3, 1⟩ false (some (.nachentrichtung68a ⟨2027, 3, 2⟩)) = nein ∧
    unwirksamNach230 (argKalender .offen) ⟨2027, 6, 3⟩ ⟨2027, 3, 1⟩ false (some (.nachentrichtung68a ⟨2027, 3, 2⟩)) = ja ∧
    unwirksamNach230 (argKalender .offen) ⟨2005, 6, 3⟩ ⟨2005, 3, 1⟩ false none = offen := by decide +kernel

/-- Bei Geburt am 1. März ist offen, ob der März schon zählt; sonst beginnt der Monat danach und der Wegfallmonat zählt mit. -/
theorem asvg_erziehungsmonate :
    erziehungsVersicherungsmonate ⟨2001, 3, 2⟩ ⟨2002, 3, 5⟩ .offen = some 12 ∧
    erziehungsVersicherungsmonate ⟨2001, 3, 1⟩ ⟨2002, 3, 5⟩ .offen = none ∧
    erziehungsVersicherungsmonate ⟨2001, 3, 1⟩ ⟨2002, 3, 5⟩ .ja = some 13 ∧
    erziehungsVersicherungsmonate ⟨2001, 3, 1⟩ ⟨2002, 3, 5⟩ .nein = some 12 := by decide

/-- Z 2 weicht Z 1; Z 3 zählt zusätzlich. -/
theorem asvg_monate_doppelt :
    zaehlungImKalendermonat true true false = 1 ∧ zaehlungImKalendermonat false true false = 1 ∧
    zaehlungImKalendermonat true false true = 2 ∧ zaehlungImKalendermonat false true true = 2 ∧
    zaehlungImKalendermonat false false true = 1 ∧ zaehlungImKalendermonat false false false = 0 := by decide

theorem asvg_monatsart_uebergewicht :
    monatsart (.z1 20 5 0 0) = some .pflichtErwerb ∧ monatsart (.z1 15 15 0 0) = some .pflichtErwerb ∧
    monatsart (.z1 5 20 0 0) = some .ersatz ∧ monatsart (.z1 0 15 15 0) = none ∧
    monatsart (.z1 0 0 20 10) = some .teilversicherung ∧ monatsart (.z1 0 15 0 15) = some .ersatz ∧
    monatsart (.z1 0 0 0 31) = some .freiwillig ∧ monatsart (.z1 0 0 0 0) = none ∧
    monatsart .z2 = some .ersatz ∧ monatsart .z3 = some .ersatz ∧ rang231 .pflichtErwerb < rang231 .ersatz ∧
    rang231 .ersatz = rang231 .teilversicherung ∧ rang231 .teilversicherung < rang231 .freiwillig := by decide

/-- Für die Wartezeit geht die als Beitragsmonat zählende Erziehungszeit der leistungswirksamen Ersatzzeit und den freiwilligen
Beiträgen vor, für die Bemessung nicht. -/
theorem asvg_vorrang_wartezeit_bemessung :
    gezaehlter .wartezeit .ersatzLeistungswirksam .erziehungAlsBeitragsmonat = .erziehungAlsBeitragsmonat ∧
    gezaehlter .bemessung .erziehungAlsBeitragsmonat .ersatzLeistungswirksam = .ersatzLeistungswirksam ∧
    gezaehlter .wartezeit .freiwillig .erziehungSonst = .freiwillig ∧
    gezaehlter .bemessung .erziehungSonst .freiwillig = .freiwillig ∧
    gezaehlter .wartezeit .ersatzUnwirksam .erziehungSonst = .erziehungSonst ∧
    gezaehlter .wartezeit .pflichtErwerb .freiwillig = .pflichtErwerb ∧
    gezaehlter .bemessung .freiwillig .teilversicherung = .teilversicherung := by decide

theorem asvg_freiwillige_machen_wirksam :
    wirksamDurchFreiwillige true true false = true ∧ wirksamDurchFreiwillige true true true = false ∧
    wirksamDurchFreiwillige false true false = false ∧ wirksamDurchFreiwillige true false false = false := by decide

/-- § 230 wird ab Stichtag 1. Jänner 2006 gerechnet. -/
theorem asvg_beitraege_fassung :
    unwirksamNach230 (argKalender .offen) ⟨2006, 2, 1⟩ ⟨2006, 1, 1⟩ false none = ja ∧
    unwirksamNach230 (argKalender .offen) ⟨2006, 2, 1⟩ ⟨2005, 12, 31⟩ false none = offen := by decide +kernel

/-- Genau 15 Tage reichen, im Monat selbst und zusammengerechnet; auch ein einzelner übriger Tag zählt am Jahresende. -/
theorem asvg_fuenfzehn_tage_im_lauf :
    versicherungsmonateImJahr [15, 15] = 2 ∧ versicherungsmonateImJahr [8, 7, 1] = 2 ∧
    versicherungsmonateImJahr [8, 15] = 2 ∧ versicherungsmonateImJahr [1] = 1 ∧ monatsindex ⟨2027, 3, 1⟩ = 2027 * 12 + 2 := by decide

/-- Die Reihenfolgen des § 231 Z 1 und des § 233 Abs 1 und 2, Glied für Glied. -/
theorem asvg_rangfolgen :
    (rang231 .pflichtErwerb < rang231 .ersatz ∧ rang231 .ersatz = rang231 .teilversicherung ∧
      rang231 .teilversicherung < rang231 .freiwillig) ∧
    (rang233 .bemessung .pflichtErwerb < rang233 .bemessung .ersatzLeistungswirksam ∧
      rang233 .bemessung .ersatzLeistungswirksam = rang233 .bemessung .teilversicherung ∧
      rang233 .bemessung .teilversicherung < rang233 .bemessung .freiwillig ∧
      rang233 .bemessung .freiwillig < rang233 .bemessung .erziehungAlsBeitragsmonat ∧
      rang233 .bemessung .erziehungAlsBeitragsmonat = rang233 .bemessung .erziehungSonst ∧
      rang233 .bemessung .erziehungSonst < rang233 .bemessung .ersatzUnwirksam) ∧
    (rang233 .wartezeit .pflichtErwerb < rang233 .wartezeit .erziehungAlsBeitragsmonat ∧
      rang233 .wartezeit .erziehungAlsBeitragsmonat = rang233 .wartezeit .teilversicherung ∧
      rang233 .wartezeit .teilversicherung < rang233 .wartezeit .ersatzLeistungswirksam ∧
      rang233 .wartezeit .ersatzLeistungswirksam < rang233 .wartezeit .freiwillig ∧
      rang233 .wartezeit .freiwillig < rang233 .wartezeit .erziehungSonst ∧
      rang233 .wartezeit .erziehungSonst < rang233 .wartezeit .ersatzUnwirksam) ∧
    gezaehlter .bemessung .ersatzLeistungswirksam .teilversicherung = .ersatzLeistungswirksam := by decide

end AustrianLawLean.ASVG.VersicherungsmonatPension231
