import AustrianLawLean.NOeJagdG.Verbote

/-!
# Burgenländisches Jagdgesetz 2017: Verbote sachlicher Art, Fallen und Strafen (§§ 93, 95, 162)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Jagdgesetz 2017, Gesetzesnummer 20001124, abgefragt am 27. Dezember 2026:
§ 93 (`LBG40023404`), § 95 (`LBG40026693`), § 162 (`LBG40026696`).

Zitate:
* **§ 93 Abs 2:** „dass das Tier unversehrt gefangen wird (Lebendfangfallen).“
* **§ 93 Abs 3:** „zum Fangen von Haarraubwild für die Zeit von November bis einschließlich Februar“
* **§ 95 Abs 1 Z 1 lit a und b:** „Luftdruckwaffen, Armbrüsten, Bögen und Waffen, die für die jagdliche Verwendung nicht bestimmt
  sind;“ und „Faustfeuerwaffen, ausgenommen für Fangschüsse;“
* **§ 95 Abs 1 Z 1 lit c und d:** „halbautomatischen oder automatischen Waffen, die mehr als zwei Patronen in das Magazin aufnehmen
  können;“ und „Gewehren, deren ursprüngliche Form so verändert wurde, dass sie als Gewehre unkenntlich sind;“
* **§ 95 Abs 1 Z 3:** „Schalenwild mit Vollmantelgeschossen, Schrot, Posten oder gehacktem Blei oder mit Büchsenpatronen, deren Hülsen kürzer
  als 40 mm sind, zu beschießen;“
* **§ 95 Abs 1 Z 4:** „während der Nachtzeit zu jagen, das ist in der Zeit von 90 Minuten nach Sonnenuntergang bis 90 Minuten vor
  Sonnenaufgang; ausgenommen von diesem Verbot ist die Jagd auf Schwarz- und Raubwild, Raubzeug, Wildgänse, Wildenten und Schnepfen;“
* **§ 95 Abs 1 Z 8:** „Personen unter 14 Jahren zur Treibjagd zu verwenden;“
* **§ 95 Abs 1 Z 11:** „Hochstände und Ansitze in einer geringeren Entfernung als 100 m von der Jagdgebietsgrenze ohne Zustimmung der oder
  des benachbarten Jagdausübungsberechtigten zu errichten und zu unterhalten“
* **§ 162 Abs 1:** „mit einer Geldstrafe von 360 Euro bis 3 600 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von vier Tagen
  bis sechs Wochen zu bestrafen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 15. 10. 2025, Ra 2024/03/0047 (ECLI:AT:VWGH:2025:RA2024030047.L01): Nach § 89 Abs 4 kann zur Entfernung gesetzwidriger
Jagdeinrichtungen, auch von Hochständen entgegen § 95 Abs 1 Z 11, »der Jagdausübungsberechtigte, allerdings auch nur dieser, verpflichtet
werden«; der Entfernungsauftrag ist nicht modelliert. Abgefragt am 27. Dezember 2026 (VwGH, ‚JagdG Bgld 2017 §95‘): 1 Treffer.

## Befunde

* **Nachtzeit 90 Minuten (`nacht_90_minuten`):** Im Burgenland beginnt das Verbot eine halbe Stunde später als in Ober- und
  Niederösterreich; Auer- und Birkhahn sind hier nicht ausgenommen.
* **Zwei Strafrahmen (`strafrahmen_je_ziffer_bgld`):** Die Ziffern 1, 6, 7, 10 und 14 des § 95 Abs 1 werden mit 360 bis 3 600 Euro bestraft,
  die übrigen mit 36 bis 1 800 Euro.

Alle Verbote sind ohne eine Ausnahme der Landesregierung im Einzelfall (§ 95 Abs 3) gerechnet.

## Geltungsbeginn

Gerechnet wird die seit 4. Juli 2024 geltende Fassung der §§ 95 und 162 (LGBl. Nr. 37/2024). Die Formen `…Am` geben für frühere
Tage `none`; die Funktionen ohne Tag geben nur die Regel dieser Fassung wieder.

## Nicht modelliert

* § 95 Abs 1 Z 1 lit e (Gift); ob eine Waffe für die jagdliche Verwendung nicht bestimmt ist, ist Eingabe. Z 2 (ausreichend tötende Wirkung, Wertung), Z 5 bis 7, 9, 10, 14 bis 16, Abs 2 und 3
  (Verordnung, Ausnahmen), § 93 Abs 4 bis 6
  (Fallenstellerkurs, Registrierung), § 97.
* Die mobilen Hochstände am Waldrand nur mit den Zeit- und Abstandsgrenzen; Verschulden, Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 93, 95, 162 Burgenländisches Jagdgesetz 2017: Nachtzeit 90 Minuten, Hochstände 100 m, Treibjagd ab 14, Lebendfangfallen, Strafrahmen | `nacht_90_minuten`, `strafrahmen_je_ziffer_bgld`

namespace AustrianLawLean.BgldJagdG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NOeJagdG.Verbote (nachtzeitAb)

/-- Tag, seit dem die verwendete Fassung gilt. -/
def geltungAb : Datum := ⟨2024, 7, 4⟩

/-- Wird für den Tattag gerechnet? -/
def modelliert (tattag : Datum) : Bool := Datum.le geltungAb tattag

/-- Wildarten, soweit § 95 Abs 1 sie hier unterscheidet. -/
inductive Wild where
  /-- Schalenwild außer Schwarzwild. -/
  | schalenwild
  | schwarzwild
  /-- Raubwild und Raubzeug. -/
  | raubwild
  /-- Wildgänse, Wildenten, Schnepfen. -/
  | gansEnteSchnepfe
  | auerBirkhahn
  | sonstiges
  deriving DecidableEq, Repr

/-- § 95 Abs 1 Z 4: ausgenommene Arten. -/
def nachtAusgenommen : Wild → Bool
  | .schwarzwild | .raubwild | .gansEnteSchnepfe => true
  | _ => false

/-- § 95 Abs 1 Z 4: Greift das Nachtjagdverbot (90 Minuten)? Am Grenzzeitpunkt offen. -/
def nachtverbot (w : Wild) (seitUntergang bisAufgang : Nat) : Wertung :=
  if nachtAusgenommen w then .nein else nachtzeitAb 90 seitUntergang bisAufgang

/-- Die Waffenarten, die § 95 Abs 1 Z 1 lit a, b und d nennt. -/
inductive Waffenart where
  | luftdruckwaffe
  | armbrust
  | bogen
  | faustfeuerwaffe
  /-- Gewehr, dessen Form so verändert wurde, dass es als Gewehr unkenntlich ist. -/
  | unkenntlichesGewehr
  /-- Eine nicht genannte Waffe. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Waffe, soweit § 95 Abs 1 Z 1 sie unterscheidet. -/
structure Waffe where
  art : Waffenart
  halbOderVollautomatisch : Bool
  /-- Patronen, die das Magazin aufnehmen kann. -/
  magazin : Nat
  /-- Für die jagdliche Verwendung nicht bestimmt. -/
  nichtBestimmt : Wertung

/-- § 95 Abs 1 Z 1 lit a bis d: Ist die Jagd mit dieser Waffe verboten? Die Faustfeuerwaffe ist für Fangschüsse nach lit b
    ausgenommen. `nein` heißt nur: nicht nach lit a bis d, nie, dass die Waffe erlaubt ist. -/
def waffeVerboten (x : Waffe) (fangschuss : Bool) : Wertung :=
  let genannt := match x.art with
    | .sonstige => false
    | .faustfeuerwaffe => !fangschuss
    | _ => true
  Wertung.oder (Wertung.ofBool (genannt || (x.halbOderVollautomatisch && decide (2 < x.magazin)))) x.nichtBestimmt

/-- § 95 Abs 1 Z 3: Schalenwild mit Vollmantel, Schrot, Posten, gehacktem Blei oder kurzen Büchsenpatronen (Hülse unter 40 mm). `false` heißt nur: nicht nach dieser Ziffer. -/
def munitionVerbot (schalenwild vollmantel schrotPostenBlei buechsenpatrone : Bool) (huelseZehntelMm : Nat) : Bool :=
  schalenwild && (vollmantel || schrotPostenBlei || (buechsenpatrone && decide (huelseZehntelMm < 400)))

/-- § 95 Abs 1 Z 8: Unter 14 Jahren darf niemand zur Treibjagd verwendet werden. -/
def treiberVerboten (alterJahre : Nat) : Bool := decide (alterJahre < 14)

/-- § 95 Abs 1 Z 12 und 13: Schießen aus Kraft- oder Luftfahrzeugen; Federwild aus fahrenden Booten. `false` heißt nur: nicht nach dieser Ziffer. -/
def fahrzeugVerbot (ausKfzOderLuftfahrzeug ausFahrendemBoot federwild : Bool) : Bool :=
  ausKfzOderLuftfahrzeug || (ausFahrendemBoot && federwild)

/-- Ein Hochstand oder Ansitz (§ 95 Abs 1 Z 11). -/
structure Hochstand where
  /-- Abstand zur Jagdgebietsgrenze in Metern. -/
  abstandMeter : Nat
  /-- Zustimmung der oder des benachbarten Jagdausübungsberechtigten. -/
  zustimmung : Bool
  /-- Grenze zu einem anderen Land oder Staat ohne gleichlautende Bestimmung und ohne Gegenseitigkeit. -/
  grenzeOhneGegenseitigkeit : Bool
  /-- Mobiler, temporärer Hochstand. -/
  mobil : Bool
  /-- In der Zeit vom 1. März bis 1. November und höchstens 14 Tage nach der Ernte der Hauptfrucht aufgestellt. -/
  inVegetationszeit : Bool
  /-- Bei Feldern, an die unmittelbar (höchstens 10 m) Wald eines anderen Jagdgebietes angrenzt. -/
  feldMitFremdemWald : Bool
  /-- Zur Abwehr von Wildschäden erforderlich. -/
  wildschadenNoetig : Bool
  /-- Wird zwischen 2. November und Ende Februar entfernt. -/
  winterEntfernt : Bool

/-- § 95 Abs 1 Z 11 zweiter Satz: die Ausnahme für mobile Hochstände an der Reviergrenze. -/
def mobilAusnahme (h : Hochstand) : Bool :=
  h.mobil && h.inVegetationszeit && h.feldMitFremdemWald && h.wildschadenNoetig && h.winterEntfernt

/-- § 95 Abs 1 Z 11: Ist der Hochstand verboten? -/
def hochstandVerboten (h : Hochstand) : Bool :=
  decide (h.abstandMeter < 100) && !h.zustimmung && !h.grenzeOhneGegenseitigkeit && !mobilAusnahme h

/-- § 93 Abs 1 bis 3: Falle. -/
inductive Falle where
  | lebendfang
  /-- Sofort tötende Falle (Prügel-, Scheren-, Abzugeisenfalle). -/
  | toetend
  | sonstige
  deriving DecidableEq, Repr

/-- § 93 Abs 1 bis 3: Lebendfangfallen in einwandfreiem Zustand sind zulässig; tötende nur mit Bewilligung und von November bis
    Februar (für Haarraubwild). -/
def fallenVerbot (f : Falle) (einwandfrei bewilligt haarraubwild : Bool) (monat : Nat) : Bool :=
  match f with
  | .lebendfang => !einwandfrei
  | .toetend => !(bewilligt && haarraubwild && (decide (11 ≤ monat ∧ monat ≤ 12) || decide (1 ≤ monat ∧ monat ≤ 2)))
  | .sonstige => true

/-- § 162 Abs 1 Z 12 und Abs 2 Z 18: Strafrahmen nach der Ziffer des § 95 Abs 1: `(mindest, höchst)` in Euro; `none`: die Ziffer
    hat der Absatz nicht. -/
def strafrahmen (ziffer : Nat) : Option (Nat × Nat) :=
  if ziffer = 1 ∨ ziffer = 6 ∨ ziffer = 7 ∨ ziffer = 10 ∨ ziffer = 14 then some (360, 3600)
  else if ziffer = 2 ∨ ziffer = 3 ∨ ziffer = 4 ∨ ziffer = 5 ∨ ziffer = 8 ∨ ziffer = 9 ∨ ziffer = 11 ∨ ziffer = 12 ∨
      ziffer = 13 ∨ ziffer = 15 ∨ ziffer = 16 then some (36, 1800)
  else none

/-- § 95 Abs 1 Z 4: 90 Minuten, Auer- und Birkhahn nicht ausgenommen. -/
theorem nacht_90_minuten :
    nachtverbot .schalenwild 89 600 = .nein ∧ nachtverbot .schalenwild 90 600 = .offen ∧ nachtverbot .schalenwild 91 600 = .ja ∧
    nachtverbot .auerBirkhahn 91 600 = .ja ∧ nachtverbot .schwarzwild 600 600 = .nein ∧ nachtverbot .gansEnteSchnepfe 600 600 = .nein := by
  decide

/-- § 162: Jede der sechzehn Ziffern hat genau einen Strafrahmen, die fünf genannten den höheren. -/
theorem strafrahmen_je_ziffer_bgld :
    (List.range 16).map (fun i => strafrahmen (i + 1)) =
      [some (360, 3600), some (36, 1800), some (36, 1800), some (36, 1800), some (36, 1800), some (360, 3600),
       some (360, 3600), some (36, 1800), some (36, 1800), some (360, 3600), some (36, 1800), some (36, 1800),
       some (36, 1800), some (360, 3600), some (36, 1800), some (36, 1800)] := by
  decide

/-- § 95 Abs 1 Z 11: Ab 100 m Abstand oder mit Zustimmung ist der Hochstand nie nach dieser Ziffer verboten. -/
theorem hochstand_ab_100_erlaubt (h : Hochstand) (hx : 100 ≤ h.abstandMeter ∨ h.zustimmung = true) : hochstandVerboten h = false := by
  rcases hx with hx | hx
  · have : ¬ h.abstandMeter < 100 := by omega
    simp [hochstandVerboten, this]
  · simp [hochstandVerboten, hx]

/-- Grenzfälle. -/
example :
    hochstandVerboten ⟨99, false, false, false, false, false, false, false⟩ = true ∧
    hochstandVerboten ⟨100, false, false, false, false, false, false, false⟩ = false ∧
    hochstandVerboten ⟨5, false, true, false, false, false, false, false⟩ = false ∧
    hochstandVerboten ⟨5, false, false, true, true, true, true, true⟩ = false ∧
    hochstandVerboten ⟨5, false, false, true, false, true, true, true⟩ = true ∧
    hochstandVerboten ⟨5, false, false, true, true, false, true, true⟩ = true ∧
    hochstandVerboten ⟨5, false, false, true, true, true, false, true⟩ = true ∧
    hochstandVerboten ⟨5, false, false, true, true, true, true, false⟩ = true ∧
    hochstandVerboten ⟨5, false, false, false, true, true, true, true⟩ = true ∧
    munitionVerbot true false false true 400 = false ∧ munitionVerbot true false false true 399 = true ∧
    munitionVerbot true true false true 500 = true ∧ munitionVerbot true false true true 500 = true ∧
    munitionVerbot false true true true 0 = false ∧ munitionVerbot true false false false 20 = false ∧
    treiberVerboten 13 = true ∧ treiberVerboten 14 = false ∧
    fahrzeugVerbot true false false = true ∧ fahrzeugVerbot false true true = true ∧ fahrzeugVerbot false true false = false ∧
    fallenVerbot .lebendfang true false false 6 = false ∧ fallenVerbot .lebendfang false false false 6 = true ∧
    fallenVerbot .toetend true true true 11 = false ∧ fallenVerbot .toetend true true true 2 = false ∧
    fallenVerbot .toetend true true true 3 = true ∧ fallenVerbot .toetend true true true 10 = true ∧
    fallenVerbot .toetend true false true 12 = true ∧ fallenVerbot .toetend true true false 12 = true ∧
    fallenVerbot .sonstige true true true 12 = true ∧ strafrahmen 17 = none ∧ strafrahmen 0 = none ∧
    modelliert ⟨2024, 7, 4⟩ = true ∧ modelliert ⟨2024, 7, 3⟩ = false := by
  decide

/-- § 95 Abs 1 Z 1: Armbrust, Bogen, Luftdruckwaffe und unkenntliches Gewehr sind verboten, die Faustfeuerwaffe außer für den
    Fangschuss; das Magazin zählt ab der dritten Patrone. -/
theorem waffen_der_aufzaehlung_bgld :
    waffeVerboten ⟨.armbrust, false, 0, .nein⟩ false = .ja ∧ waffeVerboten ⟨.bogen, false, 0, .nein⟩ true = .ja ∧
    waffeVerboten ⟨.luftdruckwaffe, false, 0, .nein⟩ false = .ja ∧
    waffeVerboten ⟨.unkenntlichesGewehr, false, 0, .nein⟩ false = .ja ∧
    waffeVerboten ⟨.faustfeuerwaffe, false, 0, .nein⟩ false = .ja ∧ waffeVerboten ⟨.faustfeuerwaffe, false, 0, .nein⟩ true = .nein ∧
    waffeVerboten ⟨.faustfeuerwaffe, true, 3, .nein⟩ true = .ja ∧
    waffeVerboten ⟨.sonstige, true, 2, .nein⟩ false = .nein ∧ waffeVerboten ⟨.sonstige, true, 3, .nein⟩ false = .ja ∧
    waffeVerboten ⟨.sonstige, false, 9, .nein⟩ false = .nein ∧ waffeVerboten ⟨.sonstige, false, 9, .offen⟩ false = .offen := by
  decide

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Ein Ergebnis gilt nur ab `geltungAb`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb stichtag then some x else none

/-- `nachtverbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def nachtverbotAm (stichtag : Datum) (w : Wild) (seitUntergang bisAufgang : Nat) : Option Wertung :=
  amStichtag stichtag (nachtverbot w seitUntergang bisAufgang)

/-- `waffeVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def waffeVerbotenAm (stichtag : Datum) (x : Waffe) (fangschuss : Bool) : Option Wertung :=
  amStichtag stichtag (waffeVerboten x fangschuss)

/-- `munitionVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def munitionVerbotAm (stichtag : Datum) (schalenwild vollmantel schrotPostenBlei buechsenpatrone : Bool) (huelseZehntelMm : Nat) : Option Bool :=
  amStichtag stichtag (munitionVerbot schalenwild vollmantel schrotPostenBlei buechsenpatrone huelseZehntelMm)

/-- `treiberVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def treiberVerbotenAm (stichtag : Datum) (alterJahre : Nat) : Option Bool :=
  amStichtag stichtag (treiberVerboten alterJahre)

/-- `fahrzeugVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def fahrzeugVerbotAm (stichtag : Datum) (ausKfzOderLuftfahrzeug ausFahrendemBoot federwild : Bool) : Option Bool :=
  amStichtag stichtag (fahrzeugVerbot ausKfzOderLuftfahrzeug ausFahrendemBoot federwild)

/-- `hochstandVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def hochstandVerbotenAm (stichtag : Datum) (h : Hochstand) : Option Bool :=
  amStichtag stichtag (hochstandVerboten h)

/-- `fallenVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. Der Monat kommt aus dem Stichtag. -/
def fallenVerbotAm (stichtag : Datum) (f : Falle) (einwandfrei bewilligt haarraubwild : Bool) : Option Bool :=
  amStichtag stichtag (fallenVerbot f einwandfrei bewilligt haarraubwild stichtag.monat)

/-- `strafrahmen` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def strafrahmenAm (stichtag : Datum) (ziffer : Nat) : Option (Option (Nat × Nat)) :=
  amStichtag stichtag (strafrahmen ziffer)

/-- 3. und 4. Juli 2024. -/
theorem stichtag_grenze_bgld_verbote :
    treiberVerbotenAm ⟨2024, 7, 3⟩ 13 = none ∧ treiberVerbotenAm ⟨2024, 7, 4⟩ 13 = some true := by decide

end AustrianLawLean.BgldJagdG.Verbote
