import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Briefschutz: Briefe, Tagebücher und vertrauliche Aufzeichnungen (§ 77 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 77 (`NOR40108953`).

* **Schutz:** Briefe, Tagebücher und ähnliche vertrauliche Aufzeichnungen dürfen nicht veröffentlicht werden, wenn berechtigte Interessen des Verfassers (bei Briefen auch des Empfängers) verletzt würden.
* **Angehörige:** Nach dem Tod schützen die nahen Angehörigen, wenn der Verstorbene die Veröffentlichung nicht gestattet oder angeordnet hat.
* **Ausnahmen:** Amtliche Schriften und die Verwendung in Verfahren (§ 41).

* **Geltung:** Heutige Fassung, seit 1. Jänner 2010. Ältere Fälle sind nicht geprüft. Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht gerechnet.

Zitate:
* **§ 77 Abs 1 UrhG:** „Briefe, Tagebücher und ähnliche vertrauliche Aufzeichnungen dürfen weder öffentlich vorgelesen noch auf eine andere Art, wodurch sie der Öffentlichkeit zugänglich
  gemacht werden, verbreitet werden, wenn dadurch berechtigte Interessen des Verfassers oder, falls er gestorben ist, ohne die Veröffentlichung gestattet oder angeordnet zu haben, eines nahen
  Angehörigen verletzt würden.“
* **§ 77 Abs 2 UrhG:** „Nahe Angehörige im Sinn des Abs. 1 sind die Verwandten in auf- und absteigender Linie sowie der überlebende Ehegatte oder Lebensgefährte. Die mit dem Verfasser im
  ersten Grade Verwandten und der überlebende Ehegatte oder Lebensgefährte genießen diesen Schutz Zeit ihres Lebens, andere Angehörige nur, wenn seit dem Ablauf des Todesjahres des
  Verfassers zehn Jahre noch nicht verstrichen sind.“
* **§ 77 Abs 5 UrhG:** „Die Absätze 1 bis 3 gelten nicht für Schriften, die, wenngleich nicht ausschließlich, zum amtlichen Gebrauch verfaßt worden sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §77"` (Justiz, 7 Treffer, alle), nur als Rechtssatz:
* **RS0126873:** »§ 77 UrhG ist eine persönlichkeitsrechtliche Bestimmung, die dem Schutz der Privatsphäre dient.«
* **RS0126874:** »„Vertrauliche Aufzeichnungen“ iSd § 77 Abs 1 UrhG sind Aufzeichnungen und Mitteilungen, die nach der Intention des Verfassers nicht an die Öffentlichkeit gelangen bzw nur einem
  bestimmten Empfängerkreis zugänglich sein sollen.«
* **RS0132576:** »E-Mail-Verkehr und Chatprotokolle sind vom Briefschutz umfasst.«
* **RS0132577:** »Der Briefschutz steht der Vorlage eines Briefes zu Beweiszwecken in einem gerichtlichen Verfahren nicht entgegen (9 ObA 269/93).«
* **RS0127498:** »§ 77 UrhG ist analog auf Transkripte von heimlich angefertigten Tonaufzeichnungen vertraulicher Gespräche anzuwenden.«
* **RS0077223:** »Eine Stiftung kann den Briefschutz des § 77 UrhG nicht beanspruchen.«
* **RS0129339** (zum Bildnisschutz nach § 78, im Volltext von 6 Ob 61/17i bestätigt): »In der Regel sind die Interessen der klagenden Angehörigen schon dann beeinträchtigt, wenn die Interessenabwägung zu Lebzeiten des
  Betroffenen zu dessen Gunsten ausgegangen wäre«. § 78 Abs 2 verweist auf § 77 Abs 2; für § 77 ist der Satz nur als Anhalt für die Wertung `interessenVerletzt` eines Angehörigen zu lesen (Analogie), er bindet sie nicht.

## Spannungen

### Transkripte heimlicher Aufnahmen
**Art:** Analogie
**Wortlaut:** „Briefe, Tagebücher und ähnliche vertrauliche Aufzeichnungen“.
**Rechtsprechung:** RS0127498 wendet § 77 analog auf Transkripte heimlich angefertigter Aufnahmen an.
**Modell:** Die Art der Schrift ist eine Eingabe; für das Transkript entscheidet die Analogie der Rechtsprechung (`Schrift.transkriptHeimlich`).

## Befunde

* **Briefe und Chats sind gleich geschützt:** Die Rechtsprechung zählt E-Mails und Chatprotokolle zum Briefschutz.

## Zweifel

* **Interessenabwägung:** Ob berechtigte Interessen verletzt werden, ist eine Wertung (mit dem vom Verletzer zu zeigenden höherrangigen Interesse, RS0126873) und Eingabe.

## Nicht modelliert

* @nicht-modelliert 10001848/p77/abs4/satz2: Die urheberrechtlichen Bestimmungen bleiben daneben anwendbar; Vorbehalt ohne Rechenfolge.

Mutation: die überlebenden Mutanten vertauschen Glieder einer symmetrischen Verknüpfung oder Felder, die bei einer lebenden Person nicht gelesen werden, und sind gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 77 UrhG: Briefschutz, Angehörige, Zehnjahresfrist, amtliche Schriften, OGH RS0126873, RS0126874, RS0132576, RS0132577, RS0127498 | `briefschutz_beispiele`, `angehoerige_frist`

namespace AustrianLawLean.UrhG.Briefschutz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG.Vervielfaeltigung (verfahrensnutzungGreift)

/-- Die Schrift. -/
inductive Schrift where
  /-- Brief, E-Mail, Chatnachricht (RS0132576). -/
  | brief
  | tagebuch
  /-- Ähnliche Aufzeichnung: vertraulich nach der Absicht des Verfassers (RS0126874). -/
  | aehnlich (vertraulich : Wertung)
  /-- Transkript einer heimlichen Tonaufnahme eines vertraulichen Gesprächs (RS0127498, analog). -/
  | transkriptHeimlich
  /-- Keine vertrauliche Aufzeichnung. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 77 Abs 1: Gehört die Schrift zum Kreis der Briefe, Tagebücher und ähnlichen vertraulichen Aufzeichnungen? -/
def istGeschuetzteSchrift : Schrift → Wertung
  | .brief => ja
  | .tagebuch => ja
  | .aehnlich v => v
  | .transkriptHeimlich => ja
  | .sonstiges => nein

/-- § 77 Abs 2 Satz 1: Wer zählt zu den nahen Angehörigen? -/
inductive Angehoeriger where
  /-- Verwandte in auf- oder absteigender Linie ersten Grades (Eltern, Kinder). -/
  | ersterGrad
  | ehegatteOderLebensgefaehrte
  /-- Verwandte in gerader Linie höheren Grades (Großeltern, Enkel). -/
  | weitereGeradeLinie
  /-- Geschwister und andere Seitenverwandte. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 77 Abs 2: Genießt dieser Angehörige des Verstorbenen den Schutz im Jahr `jahr`? Erster Grad und Ehegatte oder Lebensgefährte ein Leben lang; andere in gerader Linie nur, wenn seit dem
    Ablauf des Todesjahres noch nicht zehn Jahre verstrichen sind; Seitenverwandte gar nicht.
    * @key 10001848/p77/abs2/satz1
    * @key 10001848/p77/abs2/satz2 -/
def angehoerigerGeschuetzt (a : Angehoeriger) (todesjahr jahr : Nat) : Bool :=
  match a with
  | .ersterGrad | .ehegatteOderLebensgefaehrte => true
  | .weitereGeradeLinie => decide (jahr ≤ todesjahr + 10)
  | .sonstige => false

/-- Ergebnis der Prüfung. -/
inductive Briefschutz where
  | verboten
  /-- Nicht verboten nach § 77; andere Regeln bleiben (etwa Urheberrecht). -/
  | keinVerbotNach77
  | offen
  deriving DecidableEq, Repr

/-- Verfasser oder Empfänger eines Briefes, mit dem, was für § 77 Abs 1 an ihm zählt. -/
structure Beteiligter where
  /-- Lebt die Person? -/
  lebt : Bool
  /-- Nur bei Verstorbenen: hat sie die Veröffentlichung gestattet oder angeordnet? -/
  gestattetOderAngeordnet : Bool := false
  /-- Nur bei Verstorbenen: gibt es einen nach Abs 2 noch geschützten nahen Angehörigen (`angehoerigerGeschuetzt`)? -/
  geschuetzterAngehoeriger : Bool := false
  /-- Nach Abwägung: würden berechtigte Interessen verletzt (bei Lebenden die eigenen, sonst die eines geschützten Angehörigen)? -/
  interessenVerletzt : Wertung
  deriving DecidableEq, Repr

/-- § 77 Abs 1 und 3: Steht dieser Beteiligte der Veröffentlichung entgegen? Lebend: seine Interessen. Verstorben: nur ohne Gestattung oder Anordnung und nur, wenn ein geschützter naher Angehöriger da ist.
    * @key 10001848/p77/abs3/satz1
    * @key 10001848/p77/abs3/satz2 -/
def betroffen (b : Beteiligter) : Wertung :=
  if b.lebt then b.interessenVerletzt
  else if !b.gestattetOderAngeordnet && b.geschuetzterAngehoeriger then b.interessenVerletzt
  else nein

/-- § 77 Abs 1, 3, 4, 5 und 6: Verbietet § 77 die Verbreitung? `zugaenglichGemacht`: öffentlich vorgelesen oder so verbreitet, dass die Öffentlichkeit Zugang hat. Verboten ist sie, wenn der Verfasser oder (nur bei Briefen) der
    Empfänger entgegensteht (`betroffen`). Das Urheberrecht an der Schrift ist gleichgültig (Abs 4). Amtliche Schriften (Abs 5) sowie Verfahren und Sicherheit (§ 41, Abs 6) sind ausgenommen.
    * @key 10001848/p77/abs1
    * @key 10001848/p77/abs4/satz1
    * @key 10001848/p77/abs5
    * @key 10001848/p77/abs6 -/
def pruefeBrief (s : Schrift) (zugaenglichGemacht : Wertung) (verfasser : Beteiligter) (empfaenger : Option Beteiligter) (zumAmtlichenGebrauch sicherheit verfahren : Wertung) : Briefschutz :=
  let interessen := oder (betroffen verfasser) (if s = .brief then (empfaenger.map betroffen).getD nein else nein)
  match und (und (und (istGeschuetzteSchrift s) zugaenglichGemacht) interessen) (und zumAmtlichenGebrauch.nicht (verfahrensnutzungGreift sicherheit verfahren).nicht) with
  | .ja => .verboten
  | .nein => .keinVerbotNach77
  | .offen => .offen

/-- Ein lebender Verfasser, dessen Interessen verletzt würden. -/
def lebenderVerletzt : Beteiligter := ⟨true, false, false, ja⟩

/-- **Chat und Tagebuch:** Verbreitet, mit verletzten Interessen und kein Amtsschriftstück: verboten. Im Gerichtsverfahren vorgelegt, amtlich oder nur privat weitergegeben: nicht nach § 77. Beim Brief zählt auch der Empfänger,
    beim Tagebuch nicht; nach dem Tod zählen die Angehörigen nur ohne Gestattung. -/
theorem briefschutz_beispiele :
    pruefeBrief .brief ja lebenderVerletzt none nein nein nein = .verboten ∧ pruefeBrief .tagebuch ja lebenderVerletzt none nein nein nein = .verboten ∧ pruefeBrief .transkriptHeimlich ja lebenderVerletzt none nein nein nein = .verboten ∧
    pruefeBrief (.aehnlich nein) ja lebenderVerletzt none nein nein nein = .keinVerbotNach77 ∧ pruefeBrief .sonstiges ja lebenderVerletzt none nein nein nein = .keinVerbotNach77 ∧
    pruefeBrief .brief nein lebenderVerletzt none nein nein nein = .keinVerbotNach77 ∧ pruefeBrief .brief ja ⟨true, false, false, nein⟩ none nein nein nein = .keinVerbotNach77 ∧
    pruefeBrief .brief ja lebenderVerletzt none ja nein nein = .keinVerbotNach77 ∧ pruefeBrief .brief ja lebenderVerletzt none nein nein ja = .keinVerbotNach77 ∧ pruefeBrief .brief ja lebenderVerletzt none nein ja nein = .keinVerbotNach77 ∧
    pruefeBrief .brief ja ⟨true, false, false, Wertung.offen⟩ none nein nein nein = .offen ∧ pruefeBrief (.aehnlich Wertung.offen) ja lebenderVerletzt none nein nein nein = .offen ∧
    pruefeBrief .brief ja ⟨true, false, false, nein⟩ (some lebenderVerletzt) nein nein nein = .verboten ∧ pruefeBrief .tagebuch ja ⟨true, false, false, nein⟩ (some lebenderVerletzt) nein nein nein = .keinVerbotNach77 ∧
    pruefeBrief .brief ja ⟨false, false, true, ja⟩ none nein nein nein = .verboten ∧ pruefeBrief .brief ja ⟨false, true, true, ja⟩ none nein nein nein = .keinVerbotNach77 ∧
    pruefeBrief .brief ja ⟨false, false, false, ja⟩ none nein nein nein = .keinVerbotNach77 ∧ pruefeBrief .brief ja ⟨false, true, false, ja⟩ (some ⟨false, false, true, ja⟩) nein nein nein = .verboten := by decide

/-- **Zehn Jahre:** Todesjahr 2016: Enkel bis Ende 2026, ab 2027 nicht mehr; Kinder und Ehegatte dauerhaft, Geschwister nie. -/
theorem angehoerige_frist :
    angehoerigerGeschuetzt .weitereGeradeLinie 2016 2026 = true ∧ angehoerigerGeschuetzt .weitereGeradeLinie 2016 2027 = false ∧
    angehoerigerGeschuetzt .ersterGrad 1950 2027 = true ∧ angehoerigerGeschuetzt .ehegatteOderLebensgefaehrte 1950 2027 = true ∧ angehoerigerGeschuetzt .sonstige 2026 2027 = false := by decide

end AustrianLawLean.UrhG.Briefschutz
