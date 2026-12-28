import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Geltungsbereich und Ausnahmen (§ 1 Abs 2 und 3)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026), § 1 `LVB40039719` (ab 1. März 2020).

## Geltungsbeginn

Die Funktionen nehmen den Tag der Tätigkeit und antworten vor dem 1. März 2020 mit `none`.

## Wortlaut

* **§ 1 Abs 2 (Satz und lit a):** „Dieses Gesetz gilt nicht für a) das Führen, Begleiten und Unterrichten, wie es gelegentlich
  üblicherweise ohne jede Art von Entgelt im Familien- und Freundeskreis erfolgt,“
* **§ 1 Abs 2 lit e:** „das Führen, Begleiten und Unterrichten durch fachlich befähigte Personen im Rahmen gemeinnütziger
  Jugendorganisationen für ihre Mitglieder, wenn das Entgelt die Auslagen nicht übersteigt,“
* **§ 1 Abs 2 lit f:** „das Führen, Begleiten und Unterrichten von Mitgliedern gemeinnütziger alpiner Vereine oder gemeinnütziger
  Klettervereine durch Personen, die fachlich befähigt sind, im Rahmen der satzungsmäßigen Tätigkeit des Vereins, wenn das Entgelt
  – ausgenommen für Tätigkeiten im Wettkampfsport – die Auslagen nicht übersteigt,“
* **§ 1 Abs 2 lit j:** „das Führen, Begleiten und Unterrichten auf leicht begehbaren Spazier- und Wanderwegen,“
* **§ 1 Abs 2 lit k:** „das Führen, Begleiten und Unterrichten von Personen auf künstlichen Kletterwänden ohne Sicherungspunkte in
  Absprunghöhe (Boulderwände); weiters das Führen, Begleiten und Unterrichten auf sonstigen künstlichen Kletterwänden mit
  Sicherungspunkten, soweit automatische Höhensicherungsgeräte (Sicherungsautomaten) eingesetzt werden.“
* **§ 1 Abs 2 letzter Satz:** „Tätigkeiten nach lit. e bis i sind vom Geltungsbereich des Gesetzes nur dann ausgenommen, wenn eine
  Haftpflichtversicherung im Sinne des § 16 vorliegt.“
* **§ 1 Abs 3 Satz 2:** „Personen, die sich auf eine Ausnahme nach Abs. 2 berufen, haben die entsprechenden Umstände glaubhaft zu
  machen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* „ohne jede Art von Entgelt“ (lit a) ist strenger als „das Entgelt die Auslagen nicht übersteigt“ (lit e, f, h): Wer im
  Freundeskreis nur die Auslagen ersetzt bekommt, ist nach lit a nicht sicher ausgenommen; ob Auslagenersatz ein Entgelt ist, sagt
  der Text nicht (`offen`).
* „nicht übersteigt“: Entgelt gleich den Auslagen ist noch ausgenommen.
* Liegt keine der Ausnahmen lit a bis k vor, gilt das Gesetz im Modell (für die Tätigkeiten des Abs 1; ob eine Tätigkeit überhaupt
  darunter fällt, ist Sache des Aufrufers).

## Befunde

* **Auslagenersatz im Freundeskreis:** lit a verlangt „ohne jede Art von Entgelt“; lit e, f und h lassen Entgelt bis zur Höhe der
  Auslagen zu (`freundeskreis_auslagen_offen`).
* **Haftpflicht entscheidet bei lit e bis i:** Ein Verein, der ohne Haftpflichtversicherung führt, ist nicht nach lit f ausgenommen,
  auch wenn er nur die Auslagen verlangt (`verein_ohne_versicherung`). Andere Ausnahmen, etwa lit j (leicht begehbare Wege) oder
  lit k (Kletterwände), brauchen keine Versicherung und bleiben möglich.

## Nicht modelliert

* lit d (Rahmen der Berechtigung nach dem Schischulgesetz) und lit i (ob die Tätigkeit der Ausbildung entspricht) nur als
  Eingabe des Merkmals; lit b und c nur als Eingabe, ob der Rahmen vorliegt; lit g ebenso, ob befugte Höhlenführer führen
  und ob es in oder auf dem Weg zu Höhlen geschieht.
* § 1 Abs 3 Satz 1 und 3 (Ausweisen gegenüber Beauftragten) ohne eigene Rechnung; die Übertretung nach § 46
  Abs 1 lit b ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 1 Vbg. Bergführergesetz (Ausnahmen) | `freundeskreis_auslagen_offen`, `verein_ohne_versicherung`

namespace AustrianLawLean.VbgBergfG.Geltungsbereich

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2020)

/-- Die Ausnahme nach § 1 Abs 2, auf die sich jemand beruft. `betrag` und `auslagen` in Cent. -/
inductive Ausnahme where
  /-- lit a: Familien- und Freundeskreis. `gelegentlich`: wie es gelegentlich üblicherweise erfolgt. -/
  | familieFreunde (gelegentlich : Wertung) (entgelt auslagen : Nat)
  /-- lit b, c, d: dienstlich, Schule oder Kindergarten, Schischule. -/
  | sonstigerRahmen (liegtVor : Wertung)
  /-- lit g: befugte Höhlenführer. -/
  | hoehlenfuehrer (befugt : Wertung) (inOderZurHoehle : Bool)
  /-- lit e: gemeinnützige Jugendorganisation für ihre Mitglieder. -/
  | jugendorganisation (gemeinnuetzig : Wertung) (mitglieder : Bool) (befaehigt : Wertung) (entgelt auslagen : Nat)
  /-- lit f: alpiner Verein oder Kletterverein, Mitglieder, satzungsmäßige Tätigkeit. -/
  | verein (gemeinnuetzig : Wertung) (mitglieder satzungsmaessig wettkampf : Bool) (befaehigt : Wertung) (entgelt auslagen : Nat)
  /-- lit h: naturkundliche oder naturwissenschaftliche Einrichtung zu deren Zweck. -/
  | einrichtung (zweckentsprechend : Wertung) (entgelt auslagen : Nat)
  /-- lit i: Kräuterpädagogen, Waldpädagogen, Naturführer, Alpführer. -/
  | naturvermittlung (entsprichtAusbildung : Wertung)
  /-- lit j: leicht begehbare Spazier- und Wanderwege. -/
  | leichterWeg (leicht : Wertung)
  /-- lit k: Boulderwand ohne Sicherungspunkte in Absprunghöhe, oder Kletterwand mit Sicherungsautomaten. -/
  | kletterwand (kuenstlich sicherungspunkte sicherungsautomat absprunghoehe : Bool)
  deriving DecidableEq

/-- lit e bis i (samt lit g, Höhlenführer) brauchen die Haftpflichtversicherung nach § 16. -/
def brauchtVersicherung : Ausnahme → Bool
  | .jugendorganisation .. | .verein .. | .einrichtung .. | .naturvermittlung _ | .hoehlenfuehrer .. => true
  | .sonstigerRahmen _ => false
  | _ => false

/-- Die Merkmale der Ausnahme ohne die Versicherung. -/
def merkmale : Ausnahme → Wertung
  | .familieFreunde g e a =>
    if e = 0 then g else if e ≤ a then g.und .offen else .nein
  | .sonstigerRahmen v => v
  | .hoehlenfuehrer w inZur => if inZur then w else .nein
  | .jugendorganisation gn m b e a => if m && decide (e ≤ a) then gn.und b else .nein
  | .verein gn m s wk b e a =>
    if m && s && (wk || decide (e ≤ a)) then gn.und b else .nein
  | .einrichtung z e a => if e ≤ a then z else .nein
  | .naturvermittlung w => w
  | .leichterWeg w => w
  | .kletterwand kuenstlich punkte automat hoehe =>
    if kuenstlich && ((!punkte && hoehe) || (punkte && automat)) then .ja else .nein

/-- § 1 Abs 2: Ist die Tätigkeit nach dem angerufenen Buchstaben vom Geltungsbereich ausgenommen? `nein` schließt andere Buchstaben
    nicht aus. `versichert`: Haftpflichtversicherung im Sinn des § 16. -/
def ausgenommen (tag : Datum) (a : Ausnahme) (versichert : Bool) : Option Wertung :=
  ab geltungsbeginn2020 tag <|
    if brauchtVersicherung a && !versichert then .nein else merkmale a

/-- lit a: ohne Entgelt ausgenommen, mit Ersatz bloß der Auslagen offen, darüber nicht. -/
theorem freundeskreis_auslagen_offen :
    ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 0 3000) false = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 3000 3000) false = some .offen ∧
    ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .ja 3001 3000) false = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.familieFreunde .nein 3000 3000) false = some .nein ∧
    ausgenommen ⟨2020, 2, 29⟩ (.familieFreunde .ja 0 0) false = none := by decide

/-- lit f: Entgelt bis zu den Auslagen; darüber nur im Wettkampfsport. -/
theorem bergsport_verein_entgelt_grenze :
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true false .ja 5000 5000) true = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true false .ja 5001 5000) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true true .ja 9000 5000) true = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja false true false .ja 0 0) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true false false .ja 0 0) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true false .offen 0 0) true = some .offen := by decide

/-- § 1 Abs 2 letzter Satz: Ohne Versicherung keine Ausnahme nach lit e bis i. -/
theorem verein_ohne_versicherung (tag : Datum) (a : Ausnahme) (h : brauchtVersicherung a = true)
    (hb : Datum.le geltungsbeginn2020 tag = true) : ausgenommen tag a false = some .nein := by
  simp [ausgenommen, ab, h, hb]

example : ausgenommen ⟨2026, 7, 1⟩ (.verein .ja true true false .ja 0 0) false = some .nein :=
  verein_ohne_versicherung _ _ (by decide) (by decide)

/-- lit a bis d, j und k brauchen keine Versicherung: Die Antwort hängt nicht davon ab. -/
theorem ohne_versicherungspflicht (tag : Datum) (a : Ausnahme) (h : brauchtVersicherung a = false) :
    ausgenommen tag a false = ausgenommen tag a true := by simp [ausgenommen, h]

example : ausgenommen ⟨2026, 7, 1⟩ (.leichterWeg .ja) false = ausgenommen ⟨2026, 7, 1⟩ (.leichterWeg .ja) true :=
  ohne_versicherungspflicht _ _ (by decide)

/-- lit e, h, i: beide Seiten. -/
theorem jugend_einrichtung_natur :
    ausgenommen ⟨2026, 7, 1⟩ (.hoehlenfuehrer .ja true) false = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.hoehlenfuehrer .ja true) true = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.hoehlenfuehrer .ja false) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.jugendorganisation .nein true .ja 0 0) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.jugendorganisation .ja false .ja 0 0) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.verein .nein true true false .ja 0 0) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.jugendorganisation .ja true .ja 100 100) true = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.jugendorganisation .ja true .ja 101 100) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.einrichtung .ja 100 100) true = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.einrichtung .ja 101 100) true = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.naturvermittlung .ja) true = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.naturvermittlung .ja) false = some .nein := by decide

/-- lit k: Boulderwand nur in Absprunghöhe ohne Sicherungspunkte; mit Sicherungspunkten nur mit Automat. -/
theorem kletterwand_faelle :
    ausgenommen ⟨2026, 7, 1⟩ (.kletterwand true false false true) false = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.kletterwand true false false false) false = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.kletterwand true true true false) false = some .ja ∧
    ausgenommen ⟨2026, 7, 1⟩ (.kletterwand true true false true) false = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.kletterwand false false false true) false = some .nein ∧
    ausgenommen ⟨2026, 7, 1⟩ (.sonstigerRahmen .offen) false = some .offen ∧
    ausgenommen ⟨2026, 7, 1⟩ (.leichterWeg .nein) true = some .nein := by decide

end AustrianLawLean.VbgBergfG.Geltungsbereich
