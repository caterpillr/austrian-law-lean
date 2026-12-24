import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NO.Substitutenbestellung

/-!
# Notare: Was der Substitut bewirkt (§ 123 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 123 (`NOR40114721`) seit 1. Jänner 2010.
Die Funktionen antworten ab 1. Jänner 2010; davor `none`.

Zitate:
* **§ 123 NO:**
  * § 123 Satz 2: „123. (1) Der Substitut hat alle Geschäfte des Notars zu besorgen und die Geschäftsregister und Verzeichnisse des Notars weiterzuführen.“
  * § 123 Satz 3: „Die dem Notar erteilten Vollmachten gelten auch für den Substituten.“
  * § 123 Satz 4: „Dem Notar erteilte Aufträge erlöschen mit Verwaisung der Notarstelle (§ 119 Abs. 1).“
  * § 123 Satz 5: „Die Bestellung zum Substituten bewirkt keinen Übergang des Unternehmens, Betriebs oder Teilbetriebs.“
  * § 123 Satz 6: „Die Österreichische Notariatskammer hat dem Substituten Zugang zu den vom Notar im Urkundenarchiv des österreichischen Notariats nach § 140e gespeicherten Urkunden zu ermöglichen.“
  * § 123 Satz 7: „Der Notarsubstitut übernimmt neue Aufträge im Namen und auf Rechnung des Notars; letzterer haftet der Partei nach § 1313a ABGB.“
  * § 123 Abs 2 Satz 1: „Der Substitut hat in den Notariatsurkunden seine Eigenschaft als Notarsubstitut oder Notariatssubstitut und, wenn er als Vertreter eines Notars einschreitet, dessen Namen und Amtssitz in den Notariatsurkunden anzuführen und seiner Unterschrift beizufügen.“
  * § 123 Abs 2 Satz 2: „Der Notariatssubstitut hat bereits bei Beginn der Geschäftsbesorgung sein Einschreiten als Notariatssubstitut offenzulegen.“
  * § 123 Abs 3: „Sofern er nicht selbst Notar ist, hat er sich bei händischen Unterschriften des Amtssiegels des Notars zu bedienen, dessen Stelle er vertritt.“
  * § 123 Abs 4: „Die für Notare gegebenen Vorschriften finden auch auf ihn Anwendung.“
  * § 123 Abs 5: „Solange die Substitution dauert, ist es dem substituierenden Notar nicht gestattet, selbst notarielle Amtshandlungen vorzunehmen, es sei denn, daß dies dringend notwendig ist, um die Partei vor Schaden zu bewahren.“
  * § 123 Abs 6: „Die Nichtbeachtung der Abs. 2, 3 und 5 oder des § 120 Abs. 3 letzter Satz nimmt einer Notariatsurkunde nicht die Kraft einer öffentlichen Urkunde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §123` (Justiz, 3 Rechtssätze), Suchwörter ‚Notariatssubstitut‘ (3 Rechtssätze) und ‚Notarsubstitut‘ (Volltext, 67 Treffer, die ersten 50 gezeigt, drei gelesen).
* **RS0127715** (`ECLI:AT:OGH0002:2012:RS0127715`): »Die Ausgeschlossenheit eines Notars erstreckt sich auch auf dessen Dauersubstituten.« Zur Befangenheit (`NO.Befangenheit`), hier nicht gerechnet.
* **RS0029470** (`ECLI:AT:OGH0002:1993:RS0029470`): »Eine während eines Zeitraumes von rund einem Jahr vorgenommene Betreuung eines Geschäftsfalles durch die zu Dauersubstituten bestellten angestellten Notariatskandidaten des Notars, während dessen der Notar aber nicht verhindert ist, ist haftungsrechtlich nicht anders zu beurteilen als eine solche Tätigkeit von nicht zu Notarsubstituten bestellten Notariatskanditaten. Für diese aber haftet der Notar seinem Auftraggeber gemäß § 1313a ABGB.« Gerechnet in `haftungNotar123` für eine solche Betreuung; ob es auch für die seit § 121 Abs 2 erlaubte Vertretung gilt, ist offen.
* OGH 4 Ob 229/23i (`ECLI:AT:OGH0002:2024:0040OB00229.23I.0319.000`), im Volltext gelesen: Der mit dem BRÄG 2008 eingefügte Haftungssatz trat am 1. Jänner 2008 in Kraft (Rz 17) und wirkt nicht zurück; auf einen Vorgang von 1999 ist die damalige Rechtslage anzuwenden. Rz 23 unterscheidet für die alte Rechtslage drei Fälle: Substitutionsfall (§ 119 Abs 1), Beauftragung im Einzelfall (§ 121 Abs 2) und keiner von beiden (dann Haftung des Notars nach § 1313a ABGB); was bei einer Beauftragung nach § 121 Abs 2 gilt, sagt Rz 23 nicht. Das Modell rechnet erst ab 2010, weil es nur diese Fassung gelesen hat.
* RFE0000182 (LG Feldkirch 2 R 273/08z, `ECLI:AT:LG00929:2008:RFE0000182`): Entgelt eines Notariatssubstituten als einstweiliger Sachwalter; nicht gerechnet.
* RS0070841 (OGH, Ds3/66; 1967): »Abgrenzung zwischen vorbereitender Tätigkeit und selbständiger Durchführung.« Sagt ohne Sachverhalt nichts zur Frage.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 5 nennt den ‚substituierenden Notar‘, dem eigene Amtshandlungen verboten sind, solange die Substitution dauert. Wörtlich wäre das der Vertreter; gemeint kann nur der vertretene Notar sein (§ 121 Abs 3 nimmt Abs 5 für den Fall ohne Substitutionsfall aus, in dem sonst der Notar gesperrt wäre). Das Modell liest so und prüft mit `abs5StehtNichtEntgegen123` den vertretenen Notar.

## Befunde

* Nur beim Notarsubstituten haftet der Notar ausdrücklich nach § 1313a ABGB für neue Aufträge; Aufträge des Notars erlöschen bei Verwaisung, nicht bei Urlaub oder Krankheit (`auftraege_123`).
* Ein Verstoß gegen Abs 2, 3 oder 5 oder gegen § 120 Abs 3 letzter Satz nimmt der Urkunde nicht die Kraft einer öffentlichen Urkunde; für andere Verstöße sagt Abs 6 nichts (`urkundenkraft_123`).

## Annahmen

* ‚Substitution dauert‘ und ‚dringend notwendig‘ sind Eingaben.
* **Lesart:** Zu § 1022 ABGB (die Vollmacht wird in der Regel durch den Tod des Gewalthabers aufgehoben) verhält sich § 123 Abs 1 als Sonderregel: Vollmachten an den
  Notar gelten für den Substituten weiter, Aufträge erlöschen mit der Verwaisung. § 1022 ist nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10001677/p123/t1/satz1: Paragraphenzeichen allein (Zerlegung des RIS-Texts, kein Satz).
* @nicht-modelliert 10001677/p123/t1/satz2: Aufgabe des Substituten (alle Geschäfte, Register weiterführen) ohne Voraussetzung oder Folge.
* @nicht-modelliert 10001677/p123/t1/satz5: Die Bestellung ist kein Unternehmensübergang; eine reine Negativfeststellung ohne Tatbestand.
* @nicht-modelliert 10001677/p123/t1/satz6: Pflicht der Österreichischen Notariatskammer, Zugang zum Urkundenarchiv zu ermöglichen; einzige Voraussetzung ist die Bestellung.
* @nicht-modelliert 10001677/p123/abs4: Verweis, die Vorschriften für Notare gelten auch für den Substituten; keine eigene Rechtsfolge.
* Andere Bestimmungen über die Haftung (§ 39 NO, ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 123 NO (Vollmachten, Aufträge, Haftung § 1313a ABGB, Angaben in Urkunden, Amtssiegel, Verbot für den Notar, Urkundenkraft) | `auftraege_123`, `urkundenkraft_123`, `notar_gesperrt_123`

namespace AustrianLawLean.NO.SubstitutWirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.NO.Substitutenbestellung (Substitutsart)

/-- Ab wann die Funktionen antworten. -/
def ab123 (stichtag : Datum) : Bool := Datum.le ⟨2010, 1, 1⟩ stichtag

/-- Wem die Vollmacht erteilt ist. -/
inductive Bevollmaechtigter123 where
  | derNotar
  | jemandAnderer
  deriving DecidableEq, Repr

/-- § 123 Abs 1 Satz 3 NO: Gilt eine Vollmacht auch für den Substituten? Das ordnet der Text für die dem Notar erteilten an; zu anderen sagt er nichts.
    @key 10001677/p123/t1/satz3 -/
def vollmachtGilt123 (stichtag : Datum) (an : Bevollmaechtigter123) : Option Wertung :=
  if !ab123 stichtag then none else some (match an with | .derNotar => .ja | .jemandAnderer => .offen)

/-- Der Stand eines dem Notar erteilten Auftrags. -/
inductive Auftragsstand123 where
  /-- Mit Verwaisung erloschen. -/
  | erloschen
  /-- Abs 1 Satz 4 führt nicht zum Erlöschen. -/
  | bleibt
  deriving DecidableEq, Repr

/-- § 123 Abs 1 Satz 4 NO: Dem Notar erteilte Aufträge erlöschen mit Verwaisung der Notarstelle, nicht bei Urlaub, Krankheit oder Abwesenheit.
    @key 10001677/p123/t1/satz4 -/
def auftrag123 (stichtag : Datum) (verwaist : Bool) : Option Auftragsstand123 :=
  if !ab123 stichtag then none else some (if verwaist then .erloschen else .bleibt)

/-- Wer haftet der Partei für einen Vorgang des Substituten? -/
inductive Haftung123 where
  /-- Der Notar haftet nach § 1313a ABGB. -/
  | notar1313a
  /-- § 123 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Lage bei einem Vorgang des Substituten. -/
structure Vorgang123 where
  art : Substitutsart
  /-- Der Notar ist verhindert (Substitutionsfall). -/
  verhindert : Bool
  neuerAuftrag : Bool
  /-- Angestellter Kandidat als Dauersubstitut betreut einen Geschäftsfall längere Zeit (RS0029470: rund ein Jahr). -/
  laengereBetreuungDauersubstitut : Bool
  /-- Erlaubte Vertretung nach § 121 Abs 2. -/
  nach121Abs2 : Bool

/-- § 123 Abs 1 Satz 7 NO und RS0029470: Haftet der Notar nach § 1313a ABGB? Ausdrücklich für neue Aufträge des Notarsubstituten; nach dem OGH auch, wenn ein
    angestellter Dauersubstitut ohne Verhinderung längere Zeit betreut (nicht geklärt für die Vertretung nach § 121 Abs 2).
    @key 10001677/p123/t1/satz7 -/
def haftungNotar123 (stichtag : Datum) (v : Vorgang123) : Option Haftung123 :=
  if !ab123 stichtag then none
  else some (
    if v.verhindert then (if v.art = .notarsubstitut && v.neuerAuftrag then .notar1313a else .nichtGeregelt)
    else if v.laengereBetreuungDauersubstitut && !v.nach121Abs2 then .notar1313a else .nichtGeregelt)

/-- § 123 Abs 2 Satz 1 NO: Angaben in Notariatsurkunden: die Eigenschaft immer; Name und Amtssitz des Notars, wenn der Substitut als Vertreter einschreitet.
    @key 10001677/p123/abs2/satz1 -/
def angaben123 (stichtag : Datum) (alsVertreter : Bool) : Option (List String) :=
  if !ab123 stichtag then none
  else some ("Eigenschaft als Substitut" :: (if alsVertreter then ["Name des Notars", "Amtssitz des Notars"] else []))

/-- § 123 Abs 2 Satz 2 NO: Muss der Notariatssubstitut sein Einschreiten schon bei Beginn offenlegen? Für den Notarsubstituten sagt Satz 2 nichts.
    @key 10001677/p123/abs2/satz2 -/
def offenlegungBeiBeginn123 (stichtag : Datum) (art : Substitutsart) : Option Wertung :=
  if !ab123 stichtag then none else some (if art = .notariatssubstitut then .ja else .offen)

/-- § 123 Abs 3 NO: Muss der Substitut das Amtssiegel des Notars verwenden? Nur, wenn er nicht selbst Notar ist, bei händischen Unterschriften.
    @key 10001677/p123/abs3 -/
def amtssiegelNotar123 (stichtag : Datum) (istNotar haendisch : Bool) : Option Bool :=
  if !ab123 stichtag then none else some (!istNotar && haendisch)

/-- § 123 Abs 5 NO: Steht Abs 5 einer eigenen Amtshandlung des vertretenen Notars während der Substitution nicht entgegen? Dann `ja`: nur zur Abwendung eines
    Schadens der Partei; ohne Substitution (oder im Fall des § 121 Abs 2) sperrt Abs 5 nicht. Andere Hindernisse (etwa Suspension) sind nicht geprüft.
    @key 10001677/p123/abs5 -/
def abs5StehtNichtEntgegen123 (stichtag : Datum) (substitutionDauert ausnahme121Abs2 : Bool) (dringend : Wertung) : Option Wertung :=
  if !ab123 stichtag then none
  else some (if substitutionDauert && !ausnahme121Abs2 then dringend else .ja)

/-- Verstöße, deren Wirkung auf die Urkunde in Abs 6 oder § 120 Abs 3 eine Rolle spielt. -/
inductive Verstoss123 where
  | angabenAbs2
  | amtssiegelAbs3
  | notarAbs5
  | zweiDauersubstitutenGleichzeitig
  | dauersubstitutNebenAnderem
  | anderer
  deriving DecidableEq, Repr

/-- § 123 Abs 6 NO: Behält die Urkunde die Kraft einer öffentlichen Urkunde? Ja für Verstöße gegen Abs 2, 3, 5 und § 120 Abs 3 letzter Satz; sonst sagt
    die Stelle nichts.
    @key 10001677/p123/abs6 -/
def urkundenkraft123 (stichtag : Datum) (v : Verstoss123) : Option Wertung :=
  if !ab123 stichtag then none
  else some (match v with
    | .angabenAbs2 | .amtssiegelAbs3 | .notarAbs5 | .zweiDauersubstitutenGleichzeitig => .ja
    | .dauersubstitutNebenAnderem | .anderer => .offen)

/-- Aufträge erlöschen nur mit der Verwaisung; die Haftung des Notars nennt § 123 nur für neue Aufträge des Notarsubstituten. -/
theorem auftraege_123 :
    auftrag123 ⟨2026, 1, 1⟩ true = some .erloschen ∧ auftrag123 ⟨2026, 1, 1⟩ false = some .bleibt ∧ auftrag123 ⟨2009, 12, 31⟩ true = none ∧
    vollmachtGilt123 ⟨2026, 1, 1⟩ .derNotar = some .ja ∧ vollmachtGilt123 ⟨2026, 1, 1⟩ .jemandAnderer = some .offen ∧
    haftungNotar123 ⟨2026, 1, 1⟩ ⟨.notarsubstitut, true, true, false, false⟩ = some .notar1313a ∧ haftungNotar123 ⟨2026, 1, 1⟩ ⟨.notariatssubstitut, true, true, false, false⟩ = some .nichtGeregelt ∧
    haftungNotar123 ⟨2026, 1, 1⟩ ⟨.notarsubstitut, true, false, false, false⟩ = some .nichtGeregelt ∧ haftungNotar123 ⟨2026, 1, 1⟩ ⟨.notarsubstitut, false, false, true, false⟩ = some .notar1313a ∧
    haftungNotar123 ⟨2026, 1, 1⟩ ⟨.notarsubstitut, false, false, false, false⟩ = some .nichtGeregelt ∧ haftungNotar123 ⟨2026, 1, 1⟩ ⟨.notarsubstitut, false, false, true, true⟩ = some .nichtGeregelt ∧
    haftungNotar123 ⟨2010, 1, 1⟩ ⟨.notarsubstitut, true, true, false, false⟩ = some .notar1313a := by
  decide

/-- Angaben, Offenlegung und Siegel des Substituten. -/
theorem angaben_123 :
    angaben123 ⟨2026, 1, 1⟩ false = some ["Eigenschaft als Substitut"] ∧
    angaben123 ⟨2026, 1, 1⟩ true = some ["Eigenschaft als Substitut", "Name des Notars", "Amtssitz des Notars"] ∧
    offenlegungBeiBeginn123 ⟨2026, 1, 1⟩ .notariatssubstitut = some .ja ∧ offenlegungBeiBeginn123 ⟨2026, 1, 1⟩ .notarsubstitut = some .offen ∧
    amtssiegelNotar123 ⟨2026, 1, 1⟩ false true = some true ∧ amtssiegelNotar123 ⟨2026, 1, 1⟩ true true = some false ∧ amtssiegelNotar123 ⟨2026, 1, 1⟩ false false = some false := by
  decide

/-- Während der Substitution darf der vertretene Notar nur im Notfall handeln. -/
theorem notar_gesperrt_123 :
    abs5StehtNichtEntgegen123 ⟨2026, 1, 1⟩ true false .nein = some .nein ∧ abs5StehtNichtEntgegen123 ⟨2026, 1, 1⟩ true false .ja = some .ja ∧
    abs5StehtNichtEntgegen123 ⟨2026, 1, 1⟩ true true .nein = some .ja ∧ abs5StehtNichtEntgegen123 ⟨2026, 1, 1⟩ false false .nein = some .ja ∧
    abs5StehtNichtEntgegen123 ⟨2026, 1, 1⟩ true false .offen = some .offen := by
  decide

/-- Die in Abs 6 genannten Verstöße lassen die Urkundenkraft bestehen, andere sind nicht geregelt. -/
theorem urkundenkraft_123 :
    urkundenkraft123 ⟨2026, 1, 1⟩ .angabenAbs2 = some .ja ∧ urkundenkraft123 ⟨2026, 1, 1⟩ .amtssiegelAbs3 = some .ja ∧
    urkundenkraft123 ⟨2026, 1, 1⟩ .notarAbs5 = some .ja ∧ urkundenkraft123 ⟨2026, 1, 1⟩ .zweiDauersubstitutenGleichzeitig = some .ja ∧
    urkundenkraft123 ⟨2026, 1, 1⟩ .dauersubstitutNebenAnderem = some .offen ∧ urkundenkraft123 ⟨2026, 1, 1⟩ .anderer = some .offen ∧
    urkundenkraft123 ⟨2009, 12, 31⟩ .angabenAbs2 = none := by
  decide

/-- Vor 2010 keine Antwort zum Amtssiegel. -/
theorem stichtag_siegel_123 : amtssiegelNotar123 ⟨2009, 12, 31⟩ false true = none ∧ amtssiegelNotar123 ⟨2010, 1, 1⟩ false true = some true := by
  decide

end AustrianLawLean.NO.SubstitutWirkung
