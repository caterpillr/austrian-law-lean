import AustrianLawLean.EPG.Unterhalt
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Unterhalt für die Vergangenheit (§ 72 EheG)

Nachzahlen kann man nur ab Verzug oder ab der Klage. Bis Ende Juli 2004 galt zusätzlich eine Grenze von einem Jahr vor der Klage.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 72 (`NOR40052439`), in Kraft seit
1. August 2004. Die frühere Fassung (`NOR12024813`, 1. August 1938 bis 31. Juli 2004) hat der Verfassungsgerichtshof teilweise
aufgehoben (G 76/01-11, Kundmachung BGBl I 52/2004, Außerkrafttreten mit Ablauf des 31. Juli 2004). Auf Tatbestände, die vorher
verwirklicht wurden, ist das alte Gesetz nach Art 140 Abs 7 B-VG weiter anzuwenden, außer im Anlassfall.

Zitate:
* **§ 72 EheG** (`NOR40052439`): „Für die Vergangenheit kann der Berechtigte Erfüllung oder Schadenersatz wegen Nichterfüllung erst von der Zeit an fordern, in der der Unterhaltspflichtige in Verzug gekommen oder der Unterhaltsanspruch rechthängig geworden ist.“
* **§ 72 EheG alte Fassung** (`NOR12024813`): „Für die Vergangenheit kann der Berechtigte Erfüllung oder Schadenersatz wegen
  Nichterfüllung erst von der Zeit an fordern, in der der Unterhaltspflichtige in Verzug gekommen oder der Unterhaltsanspruch
  rechthängig geworden ist, für eine länger als ein Jahr vor der Rechtshängigkeit liegende Zeit jedoch nur, soweit anzunehmen ist, daß
  der Verpflichtete sich der Leistung absichtlich entzogen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 72: 22 Treffer.
* **OGH RS0114142** (`ECLI:AT:OGH0002:2000:RS0114142`, 6Ob217/00f): »Der Verzug des Unterhaltspflichtigen ist Anspruchsvoraussetzung des Unterhalts für die Vergangenheit. Schon die Wortinterpretation spricht für den Verzugstatbestand als Anspruchsvoraussetzung. Während beim Kindesunterhalt und beim Ehegattenunterhalt bei aufrechter Ehe eine Mahnung (das In-den-Verzug-Setzen) wegen der besonderen familienrechtlichen Nahebeziehung entbehrlich ist, trifft dies auf den Unterhaltsanspruch des geschiedenen Ehegatten nach dem Wegfall der ehelichen Fürsorgepflicht nicht mehr zu (so schon 6 Ob 2190/96v). An dieser Auffassung ist festzuhalten.«
* **OGH RS0106452** (`ECLI:AT:OGH0002:1996:RS0106452`, 6Ob2190/96v): »Das Begehren eines geschiedenen Ehegatten auf Bezahlung von Unterhalt für die Vergangenheit (ein Jahr vor Rechtsanhängigkeit) setzt gemäß § 72 EheG einen Verzug des Unterhaltspflichtigen voraus (Ablehnung der eingehend dargestellten widersprüchlichen Judikatur).«
* **OGH RS0122059** (`ECLI:AT:OGH0002:2007:RS0122059`, 10Ob47/07w): »Bei einer am Sinn und Zweck der Regelung des § 72 EheG orientierten Auslegung kann der Unterhalt geschiedener Ehegatten bereits ab dem Zeitpunkt gefordert werden, zu dem der Unterhaltsberechtigte den Unterhaltspflichtigen berechtigterweise zur Auskunftserteilung zum Zwecke der Geltendmachung des Unterhaltsanspruches aufgefordert hat. Diese Aufforderung zur Auskunftserteilung kommt in ihren Wirkungen dem durch eine Mahnung eintretenden Verzug gleich. Der Unterhaltsschuldner muss von diesem Zeitpunkt an in gleicher Weise wie bei einer Mahnung damit rechnen, dass er auf Unterhalt in Anspruch genommen wird und er gegebenenfalls entsprechende Rücklagen bilden muss. Er kann aber nach Treu und Glauben keine Vorteile daraus ziehen, dass der Unterhaltsberechtigte ohne Auskunft den Unterhaltsanspruch nicht beziffern kann.«
* **OGH RS0057365** (`ECLI:AT:OGH0002:1994:RS0057365`, 8Ob584/93): »Zum Verzug bedarf es zumindest einer durch eine außergerichtliche, inhaltlich bestimmte Mahnung erfolgten Zahlungsaufforderung an den Unterhaltspflichtigen. Der Unterhaltsberechtigte hat den eingetretenen Verzug zu behaupten und zu beweisen.«
* **OGH RS0120230** (`ECLI:AT:OGH0002:2005:RS0120230`, 10Ob90/05s): »Ein Verzug des Unterhaltsschuldners im Sinn des § 72 EheG liegt vor, wenn er seine durch eine vertragliche Regelung betrags- und fälligkeitsmäßig genau bestimmte Unterhaltspflicht nicht vollständig erfüllt hat. Einer Einmahnung des der Unterhaltsberechtigten vereinbarungsgemäß zustehenden Unterhalts bedarf es in diesem Fall nicht.«
* **OGH RS0033341** (`ECLI:AT:OGH0002:1990:RS0033341`, 5Ob534/90): »Der ab Rechtshängigkeit begehrte Unterhalt ist kein Unterhalt für die Vergangenheit. Bei richtiger Auslegung des § 72 EheG kann demnach auch ohne Verzug Unterhalt für die Zeit von einem Jahr vor Rechtshängigkeit gefordert werden (vgl Münchner Kommentar 2.Auflage Rz 7 zu dem dem § 72 EheG wörtlich entsprechenden § 1585 b BGB).«
* **OGH RS0034969** (`ECLI:AT:OGH0002:1988:RS0034969`, 6Ob544/87): »1.) Unterhaltsansprüche können grundsätzlich auch für die Vergangenheit gestellt werden. 2.) Solche Unterhaltsansprüche unterliegen nur der Verjährung des § 1480 ABGB; § 72 EheG ist nicht analog anzuwenden.«

## Spannungen

### Ein Jahr vor der Klage ohne Verzug (alte Fassung)

**Art:** Rechtsprechung gegen Rechtsprechung
**Wortlaut:** „erst von der Zeit an fordern, in der der Unterhaltspflichtige in Verzug gekommen oder der Unterhaltsanspruch
rechthängig geworden ist“ (auch in der alten Fassung).
**Rechtsprechung:** Nach RS0033341 kann für ein Jahr vor der Rechtshängigkeit auch ohne Verzug gefordert werden; nach RS0106452
(mit ausdrücklicher Ablehnung der Gegenmeinung) und RS0114142 braucht es auch dafür Verzug.
**Modell:** Das Modell folgt dem Wortlaut und den späteren Rechtssätzen (ohne Verzug erst ab Rechtshängigkeit).

## Annahmen

* Verzug und Rechtshängigkeit sind Tage; ohne beide gibt es für die Vergangenheit nichts.
* Liegt die Klage ab dem 1. August 2004, der Zeitraum aber vorher und mehr als ein Jahr vor der Klage, ist offen, ob die alte
  Jahresgrenze noch gilt (Lesart: Tatbestand ist die Klage oder der Zeitraum).

## Nicht modelliert

* Wann Verzug eingetreten ist (Mahnung, Auskunftsbegehren, Vertrag) und wann die Klage rechtshängig wurde.
* Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 72 EheG (Unterhalt für die Vergangenheit, alte Jahresgrenze bis 2004) | `ehegVergangenheitAbVerzugOderKlage`, `ehegAlteJahresgrenze`, `ehegVergangenheitWieEpg`

namespace AustrianLawLean.EheG.UnterhaltVergangenheit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 72: Ab welchem Tag kann für die Vergangenheit gefordert werden? Der frühere von Verzug und Rechtshängigkeit; `none`: nie.
    * @key 10001871/p72/t1 -/
def fruehestens (verzug rechtshaengig : Option Datum) : Option Datum :=
  match verzug, rechtshaengig with
  | some a, some b => some (if Datum.le a b then a else b)
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- § 72 (bis 31. Juli 2004 mit Jahresgrenze): Kann der Unterhalt für den Tag `tag` gefordert werden? `absichtlichEntzogen`: die
    Voraussetzung der alten Fassung. `tag` länger als ein Jahr vor der Rechtshängigkeit: nach alter Fassung nur, soweit sich der
    Verpflichtete absichtlich entzogen hat.
    * @key 10001871/p72/t1 -/
def forderbar (tag : Datum) (verzug rechtshaengig : Option Datum) (absichtlichEntzogen : Wertung) : Wertung :=
  match fruehestens verzug rechtshaengig with
  | none => .nein
  | some ab =>
    if Datum.lt tag ab then .nein
    else match rechtshaengig with
      | none => .ja
      | some k =>
        if !Datum.lt (tag.plusJahre 1) k then .ja
        else if Datum.lt k ⟨2004, 8, 1⟩ then absichtlichEntzogen
        else if Datum.lt tag ⟨2004, 8, 1⟩ then (if absichtlichEntzogen = .ja then .ja else .offen)
        else .ja

/-- Ohne Verzug und Klage nichts; mit Verzug ab Verzug, nicht davor. -/
theorem ehegVergangenheitAbVerzugOderKlage :
    forderbar ⟨2026, 1, 1⟩ none none .nein = .nein ∧ forderbar ⟨2026, 1, 1⟩ (some ⟨2026, 1, 1⟩) none .nein = .ja ∧
    forderbar ⟨2025, 12, 31⟩ (some ⟨2026, 1, 1⟩) none .nein = .nein ∧
    forderbar ⟨2026, 2, 1⟩ (some ⟨2026, 3, 1⟩) (some ⟨2026, 1, 1⟩) .nein = .ja ∧
    fruehestens (some ⟨2026, 3, 1⟩) (some ⟨2026, 1, 1⟩) = some ⟨2026, 1, 1⟩ := by decide

/-- Die alte Jahresgrenze: genau ein Jahr vor der Klage zählt noch, ein Tag mehr nur bei absichtlichem Entzug. Nach dem 1. August
    2004 gibt es keine Grenze. -/
theorem ehegAlteJahresgrenze :
    forderbar ⟨2002, 3, 1⟩ (some ⟨2000, 1, 1⟩) (some ⟨2003, 3, 1⟩) .nein = .ja ∧
    forderbar ⟨2002, 2, 28⟩ (some ⟨2000, 1, 1⟩) (some ⟨2003, 3, 1⟩) .nein = .nein ∧
    forderbar ⟨2002, 2, 28⟩ (some ⟨2000, 1, 1⟩) (some ⟨2003, 3, 1⟩) .ja = .ja ∧
    forderbar ⟨2002, 2, 28⟩ (some ⟨2000, 1, 1⟩) (some ⟨2004, 8, 1⟩) .nein = .offen ∧
    forderbar ⟨2002, 2, 28⟩ (some ⟨2000, 1, 1⟩) (some ⟨2004, 7, 31⟩) .nein = .nein ∧
    forderbar ⟨2005, 1, 1⟩ (some ⟨2000, 1, 1⟩) (some ⟨2008, 1, 1⟩) .nein = .ja ∧
    forderbar ⟨2004, 7, 31⟩ (some ⟨2000, 1, 1⟩) (some ⟨2008, 1, 1⟩) .nein = .offen ∧
    forderbar ⟨2004, 7, 31⟩ (some ⟨2000, 1, 1⟩) (some ⟨2008, 1, 1⟩) .ja = .ja ∧
    forderbar ⟨2004, 8, 1⟩ (some ⟨2000, 1, 1⟩) (some ⟨2008, 1, 1⟩) .nein = .ja := by decide

/-- § 72 EheG und § 22 Abs 2 EPG nennen denselben frühesten Tag. -/
theorem ehegVergangenheitWieEpg (v r : Option Datum) :
    fruehestens v r = AustrianLawLean.EPG.Unterhalt.fruehestensFuerVergangenheit v r := by
  cases v <;> cases r <;> rfl

end AustrianLawLean.EheG.UnterhaltVergangenheit
