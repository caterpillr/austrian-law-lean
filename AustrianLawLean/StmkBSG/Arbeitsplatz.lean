import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Rauchverbot (§ 24 Abs 2) und Pausen bei Bildschirmarbeit (§ 40 Abs 3 und 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000224, in Kraft am 31. Dezember 2026 (Abruf am 30. Dezember 2026).
Dokumentnummern: § 24 `LST40003610`, § 40 `LST40003626`; beide seit 1. Mai 2000, das RIS führt keine Vorfassung.

Zitate:
* **§ 24 Abs 2**: „In Arbeitsräumen mit mehreren Arbeitsplätzen, in Aufenthaltsräumen und Bereitschaftsräumen, sofern Raucher und
  Nichtraucher gemeinsam und gleichzeitig diese Räume benützen sowie in Sanitäts- und Umkleideräumen ist das Rauchen verboten.“
* **§ 40 Abs 3**: „Bei Beschäftigung von Bediensteten, die für den überwiegenden Teil ihrer normalen Arbeit ein Bildschirmgerät
  benutzen, gilt Folgendes:“
* **§ 40 Abs 3 Z 1**: „Sofern der Arbeitsablauf es erfordert, kann im ersten Zweistundenblock einer kontinuierlichen
  Arbeitsperiode die nach 50 Minuten zustehende Ruhepause in die anschließende zweite Stunde verlegt werden. Eine darüber
  hinausgehende Verlegung oder Zusammenlegung der Ruhepausen ist nicht zulässig. Diese Ruhepausen gelten als Dienstzeit, sofern
  sie in der Dienststelle verbracht werden.“
* **§ 40 Abs 4**: „Abs. 3 gilt nicht für Arbeitsplätze, an denen Bildschirmgeräte nur gelegentlich zur Unterstützung der dem
  Bediensteten zugewiesenen Tätigkeit verwendet werden.“

Den Satz über die Pause selbst (zehn Minuten nach 50 Minuten ununterbrochener Bildschirmtätigkeit) gibt das RIS mit einem
Sonderzeichen zwischen Zahl und Einheit wieder; er steht darum hier nicht als Zitat.

## Geltungsbeginn

§ 66 Abs 1: 1. Mai 2000; für einen früheren Tag geben die Funktionen `none`.

Lesarten:
* Ob die Einschränkung „sofern Raucher und Nichtraucher gemeinsam und gleichzeitig diese Räume benützen“ auch für Arbeitsräume mit
  mehreren Arbeitsplätzen gilt, lässt der Satzbau offen. Dort antwortet das Modell ohne gemeinsame Benützung `offen`.
* Das Modell sagt beim Rauchen nie ‚erlaubt‘: § 24 Abs 1 und andere Gesetze (etwa das Tabak- und Nichtraucherinnen- bzw.
  Nichtraucherschutzgesetz des Bundes) können mehr verbieten.
* Die 50 Minuten sind vollendete Minuten ununterbrochener Bildschirmtätigkeit seit der letzten Pause.
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).

## Befunde

* **Sanitäts- und Umkleideräume sind ohne weitere Bedingung rauchfrei.**
* **Nur die erste Pause darf verschoben werden,** und nur, wenn der Arbeitsablauf es erfordert; sonst ist eine Verlegung nicht
  zulässig.

## Nicht modelliert

* Einzelheiten aus der Durchführungsverordnung, die die Bildschirmarbeitsverordnung (§ 22 der Verordnung LGBl. Nr. 35/2004 (Land, Gesetzesnummer 20000225; für Gemeinden über LGBl. Nr. 36/2006, 20000227)) für anwendbar erklärt.
* § 24 Abs 1 (Schutz der Nichtraucher, soweit die Tätigkeit es zulässt).
* § 40 Abs 1 und 2 (Evaluierung, Software), Abs 3 Z 1 Satz 1 und die Dienstzeit nach Satz 5 (regelmäßige Unterbrechung), Z 2 bis 4 und Abs 5 (Augenuntersuchung,
  Sehhilfen, keine Mehrbelastung).
* Die Pausen nach anderen Vorschriften (Dienstrecht).
-/

-- Modultabelle: § 24 Abs 2, § 40 Abs 3 und 4 Stmk BSG (Rauchverbot, Pausen bei Bildschirmarbeit) | `rauchverbot`, `bildschirmpause`, `verlegungZulaessig`

namespace AustrianLawLean.StmkBSG.Arbeitsplatz

open AustrianLawLean.Grundlagen

/-- Die Räume, die § 24 Abs 2 unterscheidet. -/
inductive Raum where
  | arbeitsraumMehrereArbeitsplaetze
  | aufenthaltsraum
  | bereitschaftsraum
  | sanitaetsraum
  | umkleideraum
  | anderer
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Ist das Rauchen nach diesem Absatz verboten? `gemeinsam`: Raucher und Nichtraucher benützen den Raum gemeinsam und
gleichzeitig. Die Antwort ist nie `nein`.

@key 20000224/p24/abs2
@nicht-modelliert 20000224/p24/abs1: Schutz, soweit die Art der Tätigkeit es zulässt; keine Grenze.
-/
def rauchverbot (stichtag : Datum) (raum : Raum) (gemeinsam : Bool) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else match raum with
    | .sanitaetsraum | .umkleideraum => some .ja
    | .arbeitsraumMehrereArbeitsplaetze | .aufenthaltsraum | .bereitschaftsraum =>
      if gemeinsam then some .ja else some .offen
    | .anderer => some .offen

example : rauchverbot ⟨2027, 2, 1⟩ .umkleideraum false = some .ja ∧ rauchverbot ⟨2027, 2, 1⟩ .sanitaetsraum false = some .ja
    ∧ rauchverbot ⟨2027, 2, 1⟩ .aufenthaltsraum true = some .ja ∧ rauchverbot ⟨2027, 2, 1⟩ .aufenthaltsraum false = some .offen
    ∧ rauchverbot ⟨2027, 2, 1⟩ .bereitschaftsraum true = some .ja
    ∧ rauchverbot ⟨2027, 2, 1⟩ .arbeitsraumMehrereArbeitsplaetze false = some .offen
    ∧ rauchverbot ⟨2027, 2, 1⟩ .anderer true = some .offen ∧ rauchverbot ⟨1999, 2, 1⟩ .umkleideraum true = none := by
  decide

/-- Kein Raum führt nach diesem Absatz zu einem sicheren ‚nicht verboten‘. -/
theorem rauchverbot_nie_nein (t : Datum) (r : Raum) (g : Bool) : rauchverbot t r g ≠ some .nein := by
  unfold rauchverbot
  split
  · simp
  · cases r <;> cases g <;> decide

example : rauchverbot ⟨2027, 2, 1⟩ .anderer false ≠ some .nein := rauchverbot_nie_nein _ _ _

/-- Ausgang von § 40 Abs 3 Z 1 und Abs 4. -/
inductive Pause where
  /-- Zehn Minuten Pause sind fällig. -/
  | zehnMinuten
  /-- § 40 Abs 3 Z 1: Die erste Pause wurde zulässig in die zweite Stunde verlegt; sie ist spätestens in der zweiten Stunde zu gewähren (ab 120 Minuten `zehnMinuten`). -/
  | verlegt
  /-- § 40 Abs 4: Bildschirmgerät nur gelegentlich zur Unterstützung; Abs 3 gilt nicht. -/
  | gelegentlich
  /-- Aus diesem Satz ergibt sich (noch) keine Pause; § 40 Abs 3 Z 1 Satz 1 und anderes Recht bleiben. -/
  | offen
  deriving DecidableEq, Repr

/-- § 40 Abs 3 Z 1 Satz 2 mit Abs 3 Einleitung und Abs 4: `ueberwiegend`: Bildschirmgerät für den überwiegenden Teil der normalen
Arbeit (Wertung); `nurGelegentlich`: der Fall des Abs 4; `minuten`: ununterbrochene Bildschirmtätigkeit seit der letzten Pause;
`zulaessigVerlegt`: die jetzt zustehende Pause ist die erste und wurde zulässig verlegt (`verlegungZulaessig`).

@key 20000224/p40/abs3/z1
@nicht-modelliert 20000224/p40/abs3/satz1: Einleitungssatz; die Voraussetzung steht in der Eingabe `ueberwiegend`.
@key 20000224/p40/abs4
@nicht-modelliert 20000224/p40/abs1: Evaluierung und Maßnahmen.
@nicht-modelliert 20000224/p40/abs2: Anforderungen an die Software.
@nicht-modelliert 20000224/p40/abs5: Keine Mehrbelastung bei den Untersuchungen nach Abs 3 Z 2 bis 4, die nicht modelliert sind.
-/
def bildschirmpause (stichtag : Datum) (nurGelegentlich : Bool) (ueberwiegend : Wertung.Wertung) (minuten : Nat)
    (zulaessigVerlegt : Bool) : Option Pause :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if nurGelegentlich then some .gelegentlich
  else match ueberwiegend with
    | .ja => if 50 ≤ minuten then (if zulaessigVerlegt && minuten < 120 then some .verlegt else some .zehnMinuten) else some .offen
    | _ => some .offen

example : bildschirmpause ⟨2027, 2, 1⟩ false .ja 50 false = some .zehnMinuten ∧ bildschirmpause ⟨2027, 2, 1⟩ false .ja 49 false = some .offen
    ∧ bildschirmpause ⟨2027, 2, 1⟩ false .offen 90 false = some .offen ∧ bildschirmpause ⟨2027, 2, 1⟩ false .nein 90 false = some .offen
    ∧ bildschirmpause ⟨2027, 2, 1⟩ true .ja 90 false = some .gelegentlich ∧ bildschirmpause ⟨1999, 2, 1⟩ false .ja 90 false = none
    ∧ bildschirmpause ⟨2027, 2, 1⟩ false .ja 50 true = some .verlegt
    ∧ bildschirmpause ⟨2027, 2, 1⟩ false .ja 119 true = some .verlegt ∧ bildschirmpause ⟨2027, 2, 1⟩ false .ja 120 true = some .zehnMinuten := by
  decide

/-- § 40 Abs 3 Z 1 Satz 3 und 4: Darf die fällige Pause in die anschließende zweite Stunde verlegt werden? `pauseNummer` zählt die
zustehenden Pausen einer kontinuierlichen Arbeitsperiode ab 1. Nur die erste (im ersten Zweistundenblock, nach 50 Minuten) darf
verlegt werden, und nur, wenn der Arbeitsablauf es erfordert; jede andere Verlegung ist nicht zulässig. `none` für die Nummer 0.
Vorausgesetzt ist, dass Abs 3 gilt (überwiegend Bildschirmarbeit, nicht nur gelegentlich nach Abs 4).

@key 20000224/p40/abs3/z1
@nicht-modelliert 20000224/p40/abs3/z2: Recht auf Untersuchung der Augen.
@nicht-modelliert 20000224/p40/abs3/z3: Recht auf augenärztliche Untersuchung.
@nicht-modelliert 20000224/p40/abs3/z4: Sehhilfen nach dem Ergebnis der Untersuchungen. -/
def verlegungZulaessig (stichtag : Datum) (pauseNummer : Nat) (ablaufErfordert : Wertung.Wertung) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if pauseNummer = 0 then none
  else if pauseNummer = 1 then some ablaufErfordert
  else some .nein

example : verlegungZulaessig ⟨2027, 2, 1⟩ 1 .ja = some .ja ∧ verlegungZulaessig ⟨2027, 2, 1⟩ 1 .nein = some .nein
    ∧ verlegungZulaessig ⟨2027, 2, 1⟩ 1 .offen = some .offen ∧ verlegungZulaessig ⟨2027, 2, 1⟩ 2 .ja = some .nein
    ∧ verlegungZulaessig ⟨2027, 2, 1⟩ 0 .ja = none ∧ verlegungZulaessig ⟨1999, 2, 1⟩ 1 .ja = none := by
  decide

/-- Ab dem 1. Mai 2000 ist ab der zweiten Pause eine Verlegung nie zulässig, auch wenn der Arbeitsablauf sie verlangt (wo Abs 3 gilt). -/
theorem spaetere_pausen_nicht_verlegbar (t : Datum) (h : Datum.lt t ⟨2000, 5, 1⟩ = false) (k : Nat) (w : Wertung.Wertung) :
    verlegungZulaessig t (k + 2) w = some .nein := by
  simp [verlegungZulaessig, h]

example : verlegungZulaessig ⟨2027, 2, 1⟩ 4 .ja = some .nein := spaetere_pausen_nicht_verlegbar _ (by decide) 2 .ja

end AustrianLawLean.StmkBSG.Arbeitsplatz
