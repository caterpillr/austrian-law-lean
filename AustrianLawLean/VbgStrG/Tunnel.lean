import AustrianLawLean.KtnStrG.Tunnel

/-!
# Vorarlberger Straßengesetz: Videoüberwachung in Tunneln und Galerien (§ 40)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 40 `LVB40041435` (ab
18. 2. 2021). Frühere Fassung (1. 1. 2013 bis 17. 2. 2021): `LVB40009698`.
Zitate (RIS, Landesrecht Vorarlberg):
* **§ 40 Abs 1:** „Der Straßenerhalter einer Landes- oder Gemeindestraße ist berechtigt, Tunnels und Galerien mittels bildverarbeitenden technischen Einrichtungen nach den Abs. 2 bis 7 zu überwachen (Videoüberwachung), sofern dies zur Beurteilung und Beseitigung von allfälligen Gefahrensituationen im Tunnel oder in der Galerie erforderlich ist.“
* **§ 40 Abs 3 Satz 2:** „Die aufgezeichneten Daten darf er nur verarbeiten, wenn anzunehmen ist, dass eine Gefahrensituation im Tunnel oder in der Galerie besteht.“
* **§ 40 Abs 5:** „Werden die erhobenen Daten aufgezeichnet, so sind sie spätestens nach Ablauf von 72 Stunden zu löschen, gerechnet vom Zeitpunkt der erstmaligen Aufzeichnung, es sei denn, sie werden nach Abs. 3 zweiter Satz oder Abs. 4 verarbeitet. Diesfalls können sie so lange aufbewahrt werden, als dies zur Erfüllung des im Abs. 1 genannten Zwecks erforderlich ist. Anschließend sind die aufgezeichneten Daten unverzüglich zu löschen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 28. 12. 2026 (`StraßenG Vlbg 2012` und `LStG Vlbg 2013`, § 40): je 0 Treffer; andere
Schreibweisen, OGH und VfGH nicht abgefragt.

## Geltungsbeginn

Die Funktionen sagen vor dem 1. 1. 2013 `none`. Die Fassung bis 17. 2. 2021 sagt in der Sache dasselbe: 72 Stunden (Abs 3), Ausnahme bei
Verwendung im Gefahrenfall (Abs 4 bis 6); sie sprach von ‚verwenden‘ statt ‚verarbeiten‘. Das Modell rechnet beide gleich.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 40 Abs 5:** Ob eine verarbeitete Aufzeichnung, die vor Ablauf der 72 Stunden nicht mehr gebraucht wird, sofort zu löschen ist,
  sagt der Text nicht klar (‚Anschließend‘); das Modell sagt `offen`.
* **§ 40 Abs 5 und Unkenntlichmachen:** Der Text nennt nur das Löschen. Ob vollständiges Anonymisieren datenschutzrechtlich als
  Löschen gilt, sagt er nicht; das Modell folgt dem Wortlaut.

## Befunde

* **Kärnten erlaubt nach 72 Stunden auch das Unkenntlichmachen, Vorarlberg nennt nur das Löschen (`vbg_nur_loeschen`).**
* **Gemeindestraßentunnel sind in Vorarlberg erfasst, § 63a des Kärntner Gesetzes nennt nur Landesstraßen
  (`gemeindestrasse_nur_vorarlberg`).**

## Nicht modelliert

* § 40 Abs 4 (Einsatzdienste, wie Kärnten), Abs 6 (Sicherung, Protokoll), Abs 7 (Erkennbarmachung).

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000752/p40/abs4: Übermittlung bei Gefahr; inhaltlich wie § 63a Abs 5 Kärnten
* @nicht-modelliert 20000752/p40/abs6: Sicherungs- und Protokollpflicht
* @nicht-modelliert 20000752/p40/abs7: Erkennbarmachung
* @nicht-modelliert 20000752/p40/abs3/satz1: Echtzeitüberwachung jederzeit im Rahmen des Abs 1
-/

-- Modultabelle: § 40 Vorarlberger Straßengesetz (Tunnelvideo: Zulässigkeit, 72-Stunden-Löschung) | `vbg_nur_loeschen`, `gemeindestrasse_nur_vorarlberg`

namespace AustrianLawLean.VbgStrG.Tunnel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnStrG.Tunnel (Speicherung fristMinuten)

/-- Inkrafttreten des Vorarlberger Straßengesetzes (Neukundmachung LGBl. Nr. 79/2012). -/
def ab2013 : Datum := ⟨2013, 1, 1⟩

/-- Art der Straße mit dem Tunnel. -/
inductive Strassenart where
  | landesstrasse
  | gemeindestrasse
  /-- Jede andere Straße (etwa eine Genossenschafts- oder Privatstraße). -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 40 Abs 1:** Darf der Erhalter dieser Straße den Tunnel überwachen? Für andere als Landes- und Gemeindestraßen sagt § 40 nichts
    (`offen`).
    @key 20000752/p40/abs1 -/
def ueberwachenErlaubt (stichtag : Datum) (art : Strassenart) (erforderlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag ab2013 then none
  else some (match art with
    | .sonstige => .offen
    | _ => erforderlich)

/-- **§ 40 Abs 5** (bis 17. 2. 2021: Abs 3 und 6): Wie § 63a Kärnten, aber ohne Unkenntlichmachen.
    @key 20000752/p40/abs5 -/
def speicherung (stichtag : Datum) (minuten : Nat) (verarbeitet : Bool) (nochErforderlich : Wertung) : Option Speicherung :=
  if Datum.lt stichtag ab2013 then none
  else some (
    if !verarbeitet then (if minuten ≤ fristMinuten then .erlaubt else .loeschen)
    else match nochErforderlich with
      | .ja => .erlaubt
      | .nein => if minuten ≤ fristMinuten then .offen else .loeschen
      | .offen => .offen)

/-- **§ 40 Abs 2 und 3 Satz 2:** Darf der Erhalter die Aufzeichnung verarbeiten? Nur, wenn anzunehmen ist, dass eine
    Gefahrensituation besteht, die Überwachung nach Abs 1 erlaubt ist (`ueberwachenErlaubt`) und die Verarbeitung dem Zweck des
    Abs 1 dient.
    @key 20000752/p40/abs2
    @key 20000752/p40/abs3/satz2 -/
def aufzeichnungVerarbeiten (stichtag : Datum) (art : Strassenart) (erforderlich gefahrAnzunehmen zweckDesAbs1 : Wertung) :
    Option Wertung :=
  (ueberwachenErlaubt stichtag art erforderlich).map fun erlaubt => und erlaubt (und gefahrAnzunehmen zweckDesAbs1)

example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ .gemeindestrasse .ja .ja .ja = some .ja := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ .landesstrasse .ja .nein .ja = some .nein := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ .landesstrasse .ja .ja .nein = some .nein := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ .sonstige .ja .ja .ja = some .offen := by decide
example : aufzeichnungVerarbeiten ⟨2012, 6, 1⟩ .landesstrasse .ja .ja .ja = none := by decide

/-! ## Sätze -/

/-- Am Stichtag des Satzes, für jede Aufzeichnung ohne Verarbeitung im Gefahrenfall: nach den 72 Stunden bleibt in Vorarlberg nur das Löschen. -/
theorem vbg_nur_loeschen (m : Nat) (w : Wertung) (h : 72 * 60 < m) :
    speicherung ⟨2026, 6, 1⟩ m false w = some .loeschen ∧
      AustrianLawLean.KtnStrG.Tunnel.speicherung ⟨2026, 6, 1⟩ m false w = some .loeschenOderUnkenntlich := by
  refine ⟨?_, AustrianLawLean.KtnStrG.Tunnel.nach_72_stunden_weg m w h⟩
  have ht : Datum.lt ⟨2026, 6, 1⟩ ab2013 = false := by decide
  have hn : ¬ m ≤ fristMinuten := by unfold fristMinuten; omega
  simp [speicherung, ht, hn]

/-- Am Stichtag des Satzes, für jede entschiedene oder offene Erforderlichkeit: Beim Gemeindestraßentunnel folgt Vorarlberg der Erforderlichkeit, das Kärntner
    § 63a sagt nichts. -/
theorem gemeindestrasse_nur_vorarlberg (w : Wertung) :
    ueberwachenErlaubt ⟨2026, 6, 1⟩ .gemeindestrasse w = some w ∧
      AustrianLawLean.KtnStrG.Tunnel.ueberwachenErlaubt ⟨2026, 6, 1⟩ false w = some .offen := by
  cases w <;> decide

example : speicherung ⟨2026, 6, 1⟩ (72 * 60 + 1) false .ja = some .loeschen :=
  (vbg_nur_loeschen _ _ (by decide)).1
example : speicherung ⟨2026, 6, 1⟩ (72 * 60) false .ja = some .erlaubt := by decide
example : speicherung ⟨2026, 6, 1⟩ 100000 true .ja = some .erlaubt := by decide
example : speicherung ⟨2026, 6, 1⟩ 100000 true .nein = some .loeschen := by decide
example : speicherung ⟨2026, 6, 1⟩ 60 true .nein = some .offen := by decide
example : speicherung ⟨2026, 6, 1⟩ 60 true .offen = some .offen := by decide
example : speicherung ⟨2026, 6, 1⟩ 100000 true .offen = some .offen := by decide
example : speicherung ⟨2012, 12, 31⟩ 0 false .ja = none := by decide
example : ueberwachenErlaubt ⟨2026, 6, 1⟩ .landesstrasse .nein = some .nein := by decide
example : ueberwachenErlaubt ⟨2026, 6, 1⟩ .sonstige .ja = some .offen := by decide
example : ueberwachenErlaubt ⟨2012, 12, 31⟩ .landesstrasse .ja = none := by decide

end AustrianLawLean.VbgStrG.Tunnel
