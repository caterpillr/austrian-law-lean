import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Anzeige, Rückerstattung und Strafe (§§ 49, 50 Salzburger Sozialhilfegesetz)

Fassung: RIS, Stand 27. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer `10000242`).
Dokumentnummern: § 49 `LSB12002841` (ab 1. Jänner 1975), § 50 `LSB40026268` (ab 1. November 2022).

Zitate (wörtlich, Auszüge):
* **§ 49:** „Ansprüche auf Leistungen der Sozialhilfe können weder übertragen noch gepfändet oder verpfändet werden.“
* **§ 50 Abs 2 Sätze 1 und 2:** „Die durch falsche Angaben, Verheimlichung von für die Leistungspflicht bedeutenden Umstände oder durch
  Verletzung der im Abs 1 bestimmten Anzeigepflicht zu Unrecht empfangenen Leistungen sind vom Empfänger zurückzuerstatten. Gleiches
  gilt, wenn der Empfänger erkennen mußte, daß die Hilfeleistung nicht oder nicht in dieser Höhe gebührte.“
* **§ 50 Abs 3 Sätze 2 und 3:** „Die Rückerstattung kann auch in der Form erfolgen, daß die laufenden Sozialhilfeleistungen um
  mindestens 20 vH des Richtsatzes vermindert werden.“ „Die Rückerstattung kann auch zur Gänze nachgesehen werden, wenn das
  Verschulden des Verpflichteten geringfügig ist und die Folgen unbedeutend sind oder durch die Rückerstattung der Erfolg der
  Sozialhilfe gefährdet wäre.“
* **§ 50 Abs 5:** „ist hiefür von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2.200 € zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Abs 1a (Anpassung von Amts wegen) gilt seit 1. November 2022, der Rest des § 50 in dieser Form seit 18. Juli 2020. Die Fassung bis
17. Juli 2020 (`LSB40015883`) nannte in Abs 1 auch die Vermögensverhältnisse und in Abs 5 eine Freiheitsstrafe bis zwei Wochen. Für
Taten vor dem 18. Juli 2020 sagt das Modell nichts über die Freiheitsstrafe (`offen`): Nach § 1 Abs 2 VStG gilt das Recht zur Tatzeit,
außer das spätere ist in der Gesamtwirkung günstiger. Vor dem 1. Jänner 2002 (§ 58 Abs 1) galt ein anderer Rahmen; dort gibt
`strafrahmen` `none`. Die Verjährung der Verfolgung (§ 31 VStG) ist nicht modelliert.

## Rechtsprechung

Abgefragt am 27. 12. 2026, `judikatur "SHG Slbg 1975 §50" --gericht Vwgh` (4 Treffer, alle gelesen):

* **VwGH 11. 6. 2003, 2002/10/0142** (ECLI:AT:VWGH:2003:2002100142.X01): Für die Rückerstattung nach Abs 2 braucht es keine
  Erschleichungsabsicht. Die Mitwirkungspflicht liegt beim Antragsteller, die Behörde muss nicht selbst ermitteln (…X02).
* **VwGH 27. 6. 2000, 99/11/0088** (ECLI:AT:VWGH:2000:1999110088.X01): Über die Rückerstattung ist mit Bescheid zu entscheiden, der die
  Pflicht zur Zahlung eines bestimmten Betrags ausspricht.

## Befunde

* **Gutgläubigkeit schützt nicht immer (`erkennen_muessen_sbgshg`):** Auch ohne falsche Angaben ist zurückzuzahlen, wer erkennen musste, dass
  die Leistung nicht oder nicht in dieser Höhe gebührte.
* **Kürzung laufender Leistungen (`kuerzung_grenze_sbgshg`):** ‚Mindestens 20 vH des Richtsatzes‘ ist eine Untergrenze der Verminderung, keine
  Obergrenze. Eine kleinere Kürzung deckt diese Form nicht; die Ratenzahlung nach Satz 1 bleibt möglich.
* **Nachsicht (`nachsicht_gruende`):** Zwei Wege: geringes Verschulden und unbedeutende Folgen zusammen, oder Gefährdung des Erfolgs.

## Nicht modelliert

* @nicht-modelliert p50/abs1a: Befugnis zur Anpassung von Bescheiden von Amts wegen (‚kann‘).
* @nicht-modelliert p50/abs4: Belehrungspflicht; ihre Verletzung hat im Text keine Rechtsfolge.
* Der Ersatz des § 43 (`SbgSHG.Ersatz`) und die Ansprüche auf Verzinsung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 50 S.SHG (Unpfändbarkeit, Rückerstattung, Kürzung, Nachsicht, Strafe bis 2 200 Euro) | `erkennen_muessen_sbgshg`, `kuerzung_grenze_sbgshg`, `nachsicht_gruende`

namespace AustrianLawLean.SbgSHG.Rueckerstattung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 49: Ansprüche auf Sozialhilfe sind weder übertragbar noch pfändbar noch verpfändbar. -/
inductive Verfuegung where
  /-- Übertragung. -/
  | uebertragung
  /-- Pfändung. -/
  | pfaendung
  /-- Verpfändung. -/
  | verpfaendung
  deriving DecidableEq, Repr

/-- § 49: Eine Übertragung, Pfändung oder Verpfändung eines Anspruchs auf Leistungen der Sozialhilfe ist unwirksam. Für andere
    Ansprüche sagt § 49 nichts.
    @key 10000242/p49/t1 -/
def wirksam (anspruchAufSozialhilfe : Bool) (_v : Verfuegung) : Wertung := if anspruchAufSozialhilfe then .nein else .offen

/-- Keine der drei Verfügungen wirkt gegen einen Sozialhilfeanspruch; für andere Ansprüche ist nichts gesagt. -/
theorem unwirksam : (∀ v : Verfuegung, wirksam true v = .nein) ∧ (∀ v : Verfuegung, wirksam false v = .offen) :=
  ⟨fun _ => rfl, fun _ => rfl⟩

/-- Warum eine Leistung zu Unrecht empfangen wurde (§ 50 Abs 2). -/
structure Grund where
  /-- Die Leistung wurde durch falsche Angaben empfangen (eine für die Zahlung unerhebliche falsche Angabe ist `false`). -/
  durchFalscheAngaben : Bool
  /-- Die Leistung wurde durch Verheimlichung bedeutender Umstände empfangen. -/
  durchVerheimlichung : Bool
  /-- Die Leistung wurde durch Verletzung der Anzeigepflicht des Abs 1 empfangen. -/
  durchAnzeigeVerletzung : Bool
  /-- Ob der Empfänger erkennen musste, dass die Hilfe nicht oder nicht so gebührte (Wertung). -/
  erkennenMuessen : Wertung
  deriving DecidableEq, Repr

/-- § 50 Abs 2: Ist die zu Unrecht empfangene Leistung zurückzuerstatten? Eine Erschleichungsabsicht braucht es nicht (VwGH
    2002/10/0142). Voraussetzung ist, dass die Leistung zu Unrecht empfangen wurde (`zuUnrecht`).
    @key 10000242/p50/abs2 -/
def rueckerstattung (zuUnrecht : Bool) (g : Grund) : Wertung :=
  if !zuUnrecht then .nein
  else if g.durchFalscheAngaben || g.durchVerheimlichung || g.durchAnzeigeVerletzung then .ja
  else g.erkennenMuessen

/-- Jeder Grund genügt allein; ohne Grund und ohne Erkennenmüssen nein; bei offener Wertung offen. -/
theorem erkennen_muessen_sbgshg :
    rueckerstattung true ⟨true, false, false, .nein⟩ = .ja ∧ rueckerstattung true ⟨false, true, false, .nein⟩ = .ja ∧
    rueckerstattung true ⟨false, false, true, .nein⟩ = .ja ∧ rueckerstattung true ⟨false, false, false, .ja⟩ = .ja ∧
    rueckerstattung true ⟨false, false, false, .nein⟩ = .nein ∧ rueckerstattung true ⟨false, false, false, .offen⟩ = .offen ∧
    rueckerstattung false ⟨true, true, true, .ja⟩ = .nein := by decide

/-- § 50 Abs 1: Muss diese Änderung unverzüglich angezeigt werden? Jede Änderung der Einkommensverhältnisse, auf Grund derer die Hilfe
    neu zu bestimmen oder einzustellen wäre. Bis 17. Juli 2020 zählte auch eine Änderung der Vermögensverhältnisse.
    @key 10000242/p50/abs1 -/
def anzeigepflichtig (stichtag : Datum) (einkommensAenderung vermoegensAenderung neuZuBestimmenOderEinzustellen : Bool) : Bool :=
  (einkommensAenderung || (stichtag.lt ⟨2020, 7, 18⟩ && vermoegensAenderung)) && neuZuBestimmenOderEinzustellen

/-- Eine Änderung ohne Einfluss auf die Hilfe ist nicht anzuzeigen; eine Vermögensänderung zählt nur bis 17. Juli 2020. -/
theorem anzeige_grenze_sbgshg :
    anzeigepflichtig ⟨2026, 1, 1⟩ true false true = true ∧ anzeigepflichtig ⟨2026, 1, 1⟩ true false false = false ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false true true = false ∧ anzeigepflichtig ⟨2020, 7, 17⟩ false true true = true ∧
    anzeigepflichtig ⟨2020, 7, 18⟩ false true true = false := by decide

/-- § 50 Abs 3 Satz 1: Teilbeträge ‚können bewilligt werden‘, wenn eine andere Art der Rückerstattung nicht zumutbar ist. Fehlt die
    Voraussetzung, gibt es sie nicht; steht sie fest, ist die Bewilligung Befugnis (`offen`).
    @key 10000242/p50/abs3/satz1 -/
def raten (andereArtUnzumutbar : Wertung) : Wertung :=
  if andereArtUnzumutbar = .nein then .nein else .offen

/-- Ohne Unzumutbarkeit keine Raten; mit ihr Ermessen. -/
theorem raten_grenze : raten .nein = .nein ∧ raten .ja = .offen ∧ raten .offen = .offen := by decide

/-- § 50 Abs 3 Satz 2: Deckt die Verminderung laufender Leistungen diese Form? Mindestens 20 vH des Richtsatzes (Cent).
    @key 10000242/p50/abs3/satz2 -/
def kuerzungGenuegt (kuerzung richtsatz : Nat) : Bool := decide (100 * kuerzung ≥ 20 * richtsatz)

/-- Genau 20 vH genügen, ein Cent weniger nicht. -/
theorem kuerzung_grenze_sbgshg : kuerzungGenuegt 9290 46450 = true ∧ kuerzungGenuegt 9289 46450 = false ∧ kuerzungGenuegt 46450 46450 = true := by
  decide

/-- § 50 Abs 3 Satz 3: Kann die Rückerstattung ganz nachgesehen werden? (Verschulden geringfügig und Folgen unbedeutend) oder der
    Erfolg der Sozialhilfe gefährdet. `.ja` heißt: Befugnis, nicht Pflicht.
    @key 10000242/p50/abs3/satz3 -/
def nachsichtMoeglich (verschuldenGeringfuegig folgenUnbedeutend erfolgGefaehrdet : Wertung) : Wertung :=
  (verschuldenGeringfuegig.und folgenUnbedeutend).oder erfolgGefaehrdet

/-- Beide Wege; ein einzelnes geringes Verschulden genügt nicht. -/
theorem nachsicht_gruende :
    nachsichtMoeglich .ja .ja .nein = .ja ∧ nachsichtMoeglich .nein .nein .ja = .ja ∧ nachsichtMoeglich .ja .nein .nein = .nein ∧
    nachsichtMoeglich .nein .ja .nein = .nein ∧ nachsichtMoeglich .ja .offen .nein = .offen := by decide

/-- § 50 Abs 5: Tatbestand: erschleicht Hilfe zur Sicherung des Lebensbedarfes durch falsche Angaben, Verheimlichung, unterlassene
    Anzeige oder Ähnliches. Die Erschleichung selbst (Vorsatz) ist eine Wertung.
    @key 10000242/p50/abs5 -/
def uebertretung (lebensbedarfLeistung mittelVerwendet : Bool) (erschlichen : Wertung) : Wertung :=
  if !lebensbedarfLeistung || !mittelVerwendet then .nein else erschlichen

/-- Ohne Mittel oder bei sozialen Diensten keine Übertretung nach Abs 5. -/
theorem uebertretung_grenzen :
    uebertretung true true .ja = .ja ∧ uebertretung false true .ja = .nein ∧ uebertretung true false .ja = .nein ∧
    uebertretung true true .offen = .offen := by decide

/-- Beginn der Fassung ohne Freiheitsstrafe. -/
def abJuli2020 : Datum := ⟨2020, 7, 18⟩

/-- Strafrahmen in Cent: höchste Geldstrafe und ob es eine primäre Freiheitsstrafe gibt. -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geld : Nat
  /-- Primäre Freiheitsstrafe: `nein` seit 18. Juli 2020, davor `offen` (Günstigkeit nach § 1 Abs 2 VStG nicht entschieden). -/
  freiheitsstrafe : Wertung
  deriving DecidableEq, Repr

/-- § 50 Abs 5: Strafrahmen nach dem Tattag; vor dem 1. Jänner 2002 `none`.
    @key 10000242/p50/abs5 -/
def strafrahmen (tattag : Datum) : Option Rahmen :=
  if tattag.lt ⟨2002, 1, 1⟩ then none
  else if tattag.lt abJuli2020 then some ⟨220000, .offen⟩ else some ⟨220000, .nein⟩

/-- Grenztage 1. Jänner 2002 und 18. Juli 2020. -/
theorem straf_grenze :
    strafrahmen ⟨2001, 12, 31⟩ = none ∧ strafrahmen ⟨2002, 1, 1⟩ = some ⟨220000, .offen⟩ ∧
    strafrahmen ⟨2020, 7, 17⟩ = some ⟨220000, .offen⟩ ∧ strafrahmen ⟨2020, 7, 18⟩ = some ⟨220000, .nein⟩ := by decide

end AustrianLawLean.SbgSHG.Rueckerstattung
