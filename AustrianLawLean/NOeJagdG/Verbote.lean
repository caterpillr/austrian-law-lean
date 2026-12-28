import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Jagdgesetz 1974: Verbote sachlicher Art (§ 95, Strafen § 135)

Fassung: RIS, Landesrecht Niederösterreich, NÖ Jagdgesetz 1974, Gesetzesnummer 20000559, abgefragt am 27. Dezember 2026:
§ 95 (`LNO40085812`), § 135 (`LNO40085859`).

Zitate:
* **§ 95 Abs 1 Z 1:** „hiezu gehören Sportwaffen, aus denen Geschoße mit Luftdruck oder CO2 angetrieben werden, Zimmer- oder
  Scheibenstutzen, Bogen, Armbrüste, Faustfeuerwaffen, Narkosewaffen und Munition, die für eine weidgerechte Bejagung des Wildes wegen
  ihrer unzureichenden Wirkung ungeeignet ist; ferner die Verwendung solcher Waffen, die sich nicht in einem sicherheitstechnisch
  einwandfreien Zustand befinden; ferner die Verwendung von halbautomatischen Waffen, deren Magazin mehr als zwei Patronen aufnehmen
  kann, sowie von automatischen Waffen;“
* **§ 95 Abs 3:** „die Verwendung von Narkosewaffen in Wildgehegen (§ 7), zum Schutz von Menschen, zum Schutz von Viehbeständen, für
  wissenschaftliche Zwecke oder sonst im Interesse der Jagdwirtschaft zulassen“
* **§ 95 Abs 1 Z 2:** „Schalenwild, Murmeltiere und Trapphahnen mit Schrot, Posten und gehacktem Blei sowie mit Randfeuerpatronen und mit
  Zentralfeuerpatronen, deren Hülsen kürzer als 40 mm sind oder deren Kaliberdurchmesser unter 5,5 mm liegt, zu beschießen; ausgenommen von
  diesem Verbot ist die Abgabe von Fangschüssen auf Schalenwild mit Schrot“
* **§ 95 Abs 1 Z 3:** „die Ausübung der Jagd zur Nachtzeit, das ist die Zeit von 60 Minuten nach Sonnenuntergang bis 60 Minuten vor
  Sonnenaufgang; ausgenommen von diesem Verbot ist die Ausübung der Jagd auf Schwarzwild, Raubwild und Raubzeug, den Auer- und Birkhahn,
  Wildgänse, Wildenten und Schnepfen;“
* **§ 95 Abs 1 Z 4:** „Dieses Verbot gilt nicht im festgestellten Seuchenfall bei Schwarzwild“
* **§ 95 Abs 1 Z 5:** „in der Zeit vom 1. Februar bis 30. September Brackierjagden durchzuführen;“
* **§ 95 Abs 1 Z 6:** „Treibjagden im Sinne dieses Gesetzes sind Jagden, an denen mindestens zehn Personen teilnehmen“
* **§ 95 Abs 1 Z 7:** „in der Zeit der Wildfütterung (§ 87 Abs. 3) Schalenwild mit Ausnahme von Schwarzwild im Umkreis von 200 m an
  Futterstellen zu beschießen;“
* **§ 95 Abs 2:** „sofern für Schalenwild die Geschoßenergie (E0) mindestens 250 Joule, der Kaliberdurchmesser bei Faustfeuerwaffen
  mindestens 8,5 mm betragen.“
* **§ 95 Abs 4:** „mindestens in den letzten drei Jahren durchgehend im Besitz einer solchen Jagdkarte waren“
* **§ 135 Abs 2a:** „sind mit einer Geldstrafe von mindestens € 2.000“ und „bis zu € 20.000“, „im Falle der Uneinbringlichkeit mit
  Freiheitsstrafe bis zu 6 Wochen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 17. 12. 2004, 2002/03/0113 (ECLI:AT:VWGH:2004:2002030113.X01): »Auch eine nach § 95 Abs. 1 Z 3 legcit nicht ausdrücklich
verbotene Schussabgabe kann infolge des Gebotes des § 2 Abs. 2 legcit, die Jagd in einer allgemein als weidgerecht anerkannten Weise
auszuüben, unzulässig sein« (zur damaligen Nachtzeit von 90 Minuten). Die Funktionen sagen daher nur, ob ein Verbot des § 95 greift;
`false` oder `nein` heißt nicht, dass die Schussabgabe erlaubt ist.

Abgefragt am 27. Dezember 2026 (VwGH, Rechtssätze, ‚JagdG NÖ 1974 §95‘): 5 Treffer, keiner zu den Grenzwerten.

## Befunde

* **Nachtzeit (`nachtverbot_grenze`):** Nach der geltenden Fassung beginnt die Nacht 60 Minuten nach Sonnenuntergang; die
  Entscheidung 2002/03/0113 zitiert noch 90 Minuten.
* **Am Grenzzeitpunkt** („von … bis“) lässt der Wortlaut offen, ob die 60. Minute schon zur Nacht gehört; dort `offen`.

## Geltungsbeginn

Gerechnet wird die seit 3. Februar 2026 geltende Fassung. Die Formen `…Am` geben für frühere Tage `none`; die Funktionen ohne
Tag geben nur die Regel dieser Fassung wieder.

## Nicht modelliert

* § 95 Abs 1 Z 1: die waffenrechtlich verbotenen Waffen und andere als die aufgezählten ‚nicht bestimmten‘ Waffen; ob Munition
  ungeeignet oder eine Waffe nicht einwandfrei ist, ist Eingabe. Z 4 (Geräteliste der Verordnung), Z 8 und 9 (Lockmittel,
  Fangmittel), § 95 Abs 2 Kastenfallen (Langwaffe auf gefangenes Schwarzwild), § 95 Abs 3 (Verordnungen über Mindestenergie, Narkosewaffen).
* Die weiteren Tatbestände des § 135, Verjährung und Verschulden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95 und 135 NÖ Jagdgesetz 1974: Nachtjagd, Schrot auf Schalenwild, Treibjagd, Fütterung 200 m, Nachtzielhilfen | `nachtverbot_grenze`, `nachtzielhilfe_braucht_zustimmung`

namespace AustrianLawLean.NOeJagdG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, seit dem die verwendete Fassung des § 95 gilt. -/
def geltungAb : Datum := ⟨2026, 2, 3⟩

/-- Wildarten, soweit § 95 sie unterscheidet. -/
inductive Wild where
  | rehwild
  /-- Anderes Schalenwild als Reh- und Schwarzwild. -/
  | sonstSchalenwild
  | schwarzwild
  /-- Haarraubwild, ohne Arten nach Anhang V lit a der FFH-Richtlinie. -/
  | haarraubwild
  /-- Haarraubwild nach Anhang V lit a der FFH-Richtlinie (keine künstlichen Jagdhilfen, § 95 Abs 1 Z 4). -/
  | haarraubwildAnhangV
  /-- Sonstiges Raubwild und Raubzeug. -/
  | raubwildSonst
  | auerBirkhahn
  /-- Wildgänse, Wildenten, Schnepfen. -/
  | gansEnteSchnepfe
  | murmeltier
  | trapphahn
  | sonstiges
  deriving DecidableEq, Repr

/-- § 95 Abs 1 Z 3 letzter Halbsatz: Wildarten, für die das Nachtjagdverbot nicht gilt. -/
def nachtAusgenommen : Wild → Bool
  | .schwarzwild | .haarraubwild | .haarraubwildAnhangV | .raubwildSonst | .auerBirkhahn | .gansEnteSchnepfe => true
  | _ => false

/-- Schalenwild. -/
def schalenwild : Wild → Bool
  | .rehwild | .sonstSchalenwild | .schwarzwild => true
  | _ => false

/-- Nachtzeit ‚von `g` Minuten nach Sonnenuntergang bis `g` Minuten vor Sonnenaufgang‘, für einen Zeitpunkt zwischen beiden;
    `seitUntergang` und `bisAufgang` in vollen Minuten. Weniger als `g` auf einer Seite: nein; beide über `g`: ja; genau `g`:
    offen. Auch für die Nachtzeiten anderer Jagdgesetze (Oberösterreich 60, Burgenland 90 Minuten). -/
def nachtzeitAb (g seitUntergang bisAufgang : Nat) : Wertung :=
  if decide (seitUntergang < g) || decide (bisAufgang < g) then .nein
  else if decide (seitUntergang = g) || decide (bisAufgang = g) then .offen
  else .ja

/-- § 95 Abs 1 Z 3: Nachtzeit mit 60 Minuten. -/
def nachtzeit (seitUntergang bisAufgang : Nat) : Wertung := nachtzeitAb 60 seitUntergang bisAufgang

/-- § 95 Abs 1 Z 3: Greift das Nachtjagdverbot? -/
def nachtverbot (w : Wild) (seitUntergang bisAufgang : Nat) : Wertung :=
  if nachtAusgenommen w then .nein else nachtzeit seitUntergang bisAufgang

/-- Munition einer Schussabgabe. -/
structure Schuss where
  /-- Schrot. -/
  schrot : Bool
  /-- Posten oder gehacktes Blei. -/
  posten : Bool
  /-- Randfeuerpatrone. -/
  randfeuer : Bool
  /-- Hülsenlänge der Zentralfeuerpatrone in Zehntelmillimetern. -/
  huelseZehntelMm : Nat
  /-- Kaliberdurchmesser in Zehntelmillimetern. -/
  kaliberZehntelMm : Nat
  /-- Fangschuss. -/
  fangschuss : Bool
  /-- Schrotstärke in Zehntelmillimetern (nur bei Schrot). -/
  schrotZehntelMm : Nat
  /-- Die Bezirksverwaltungsbehörde hat das Erlegen mit Schrot für zulässig erklärt. -/
  schrotBewilligt : Bool

/-- § 95 Abs 1 Z 2 zweiter Teil: Die Behörde kann Schrot ab 4 mm für Rehwild und Nachwuchsstücke des Schwarzwildes zulassen. -/
def schrotBewilligungGreift (w : Wild) (nachwuchs : Bool) (s : Schuss) : Bool :=
  s.schrotBewilligt && s.schrot && !s.posten && decide (40 ≤ s.schrotZehntelMm) && (w == .rehwild || (w == .schwarzwild && nachwuchs))

/-- § 95 Abs 1 Z 2: Greift das Munitionsverbot? -/
def munitionVerbot (w : Wild) (nachwuchs : Bool) (s : Schuss) : Bool :=
  if !(schalenwild w || w == .murmeltier || w == .trapphahn) then false
  else if s.posten then true
  else if s.schrot then
    !(s.fangschuss && schalenwild w) && !schrotBewilligungGreift w nachwuchs s
  else s.randfeuer || decide (s.huelseZehntelMm < 400) || decide (s.kaliberZehntelMm < 55)

/-- § 95 Abs 2: Fangschuss mit der Faustfeuerwaffe auf Schalenwild oder Haarraubwild ist von den Verboten ausgenommen; bei
    Schalenwild nur mit mindestens 250 Joule (E0) und 8,5 mm Kaliber (**Lesart**: beide Grenzen gelten nur für Schalenwild). -/
def faustfeuerFangschussAusgenommen (w : Wild) (e0Joule kaliberZehntelMm : Nat) : Bool :=
  if schalenwild w then decide (250 ≤ e0Joule) && decide (85 ≤ kaliberZehntelMm)
  else w == .haarraubwild || w == .haarraubwildAnhangV

/-- § 95 Abs 1 Z 2 mit Abs 2: Ist der Schuss nach Z 2 verboten? Der Fangschuss mit der Faustfeuerwaffe nach Abs 2 ist
    ausgenommen. Nicht gerechnet ist die Ausnahme des Abs 2 für Langwaffen auf in Kastenfallen gefangenes Schwarzwild: Dort
    gilt das Ergebnis `true` nicht. -/
def schussVerboten (w : Wild) (nachwuchs : Bool) (s : Schuss) (faustfeuer : Bool) (e0Joule : Nat) : Bool :=
  !(faustfeuer && s.fangschuss && faustfeuerFangschussAusgenommen w e0Joule s.kaliberZehntelMm) && munitionVerbot w nachwuchs s

/-- Die Waffenarten, die § 95 Abs 1 Z 1 aufzählt. -/
inductive Waffenart where
  /-- Sportwaffe mit Luftdruck- oder CO2-Antrieb. -/
  | luftdruckCO2Sportwaffe
  /-- Zimmer- oder Scheibenstutzen. -/
  | zimmerScheibenstutzen
  | bogen
  | armbrust
  | faustfeuerwaffe
  | narkosewaffe
  /-- Eine nicht aufgezählte Waffe. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Waffe samt Munition, soweit § 95 Abs 1 Z 1 sie unterscheidet. -/
structure Waffe where
  art : Waffenart
  halbautomatisch : Bool
  automatisch : Bool
  /-- Patronen, die das Magazin aufnehmen kann. -/
  magazin : Nat
  /-- Die Munition ist für eine weidgerechte Bejagung wegen ihrer unzureichenden Wirkung ungeeignet. -/
  munitionUngeeignet : Wertung
  /-- Die Waffe ist nicht in einem sicherheitstechnisch einwandfreien Zustand. -/
  nichtEinwandfrei : Wertung

/-- § 95 Abs 1 Z 1 mit Abs 2 und 3: Verbietet die Aufzählung diese Waffe? `narkoseZugelassen`: Eine Verordnung nach Abs 3 lässt die
    Narkosewaffe für diese Verwendung zu. Der Fangschuss mit der Faustfeuerwaffe nach Abs 2 (`faustfeuerFangschussAusgenommen`) ist
    ausgenommen. `nein` heißt nur: nicht wegen dieser Aufzählung, nie, dass die Waffe erlaubt ist; die waffenrechtlichen Verbote und
    andere ‚nicht bestimmte‘ Waffen sind nicht gerechnet. Die Ausnahme des Abs 2 für Langwaffen auf in Kastenfallen gefangenes
    Schwarzwild ist nicht gerechnet: Dort gilt ein `ja` nicht. -/
def waffeVerboten (w : Wild) (x : Waffe) (fangschuss : Bool) (e0Joule kaliberZehntelMm : Nat) (narkoseZugelassen : Bool) : Wertung :=
  if x.art == .faustfeuerwaffe && fangschuss && faustfeuerFangschussAusgenommen w e0Joule kaliberZehntelMm then .nein
  else
    let genannt := match x.art with
      | .sonstige => false
      | .narkosewaffe => !narkoseZugelassen
      | _ => true
    Wertung.oder (Wertung.ofBool (genannt || x.automatisch || (x.halbautomatisch && decide (2 < x.magazin))))
      (Wertung.oder x.munitionUngeeignet x.nichtEinwandfrei)

/-- Wer mit künstlicher Nachtzielhilfe jagen will (§ 95 Abs 4). -/
structure Schuetze where
  /-- Gültige niederösterreichische Jagdkarte. -/
  jagdkarte : Bool
  /-- Vollendete Jahre durchgehenden Besitzes. -/
  jahreDurchgehend : Nat
  /-- Schulungskurs des NÖ Landesjagdverbandes besucht. -/
  kurs : Bool
  /-- Schriftliche Zustimmung des Jagdausübungsberechtigten bzw. Jagdleiters. -/
  zustimmung : Bool

/-- § 95 Abs 4: Darf diese Person künstliche Nachtzielhilfen nach Abs 1 Z 4 verwenden? -/
def nachtzielhilfePerson (p : Schuetze) : Bool :=
  p.jagdkarte && (decide (3 ≤ p.jahreDurchgehend) || p.kurs) && p.zustimmung

/-- § 95 Abs 1 Z 4: Verwendung von Beleuchtung (`nachtzielhilfe := false`) oder Nachtzielhilfe während der Nachtzeit. Kein Verbot im
    festgestellten Seuchenfall bei Schwarzwild; erlaubt bei Schwarzwild und Haarraubwild, Nachtzielhilfen dort nur nach Abs 4. -/
def jagdhilfeVerboten (w : Wild) (seuchenfall nachtzielhilfe : Bool) (p : Schuetze) : Bool :=
  if seuchenfall && w == .schwarzwild then false
  else if w == .schwarzwild || w == .haarraubwild then nachtzielhilfe && !nachtzielhilfePerson p
  else true

/-- § 95 Abs 1 Z 6 letzter Satz: Treibjagd ab zehn Teilnehmern. -/
def treibjagd (teilnehmer : Nat) : Bool := decide (10 ≤ teilnehmer)

/-- § 95 Abs 1 Z 5: Brackierjagd vom 1. Februar bis 30. September verboten (Monat 2 bis 9). -/
def brackierVerboten (monat : Nat) : Bool := decide (2 ≤ monat) && decide (monat ≤ 9)

/-- § 95 Abs 1 Z 6 erster Anstrich: Treibjagd (außer auf Schwarzwild) vom 1. Februar bis 15. September verboten. -/
def treibjagdSperrzeit (w : Wild) (monat tag : Nat) : Bool :=
  w != .schwarzwild && (decide (2 ≤ monat ∧ monat ≤ 8) || decide (monat = 9 ∧ tag ≤ 15))

/-- Eine Treibjagd (§ 95 Abs 1 Z 6). -/
structure Treiben where
  wild : Wild
  monat : Nat
  tag : Nat
  /-- Alter des jüngsten Treibers in vollendeten Jahren. -/
  juengsterTreiber : Nat
  /-- Sonn- oder Feiertag während des vormittägigen Gottesdienstes, Störung nicht ausgeschlossen. -/
  gottesdienstStoerung : Bool
  /-- Wievielte Treibjagd auf der gleichen Fläche im Jagdjahr. -/
  tagAufFlaeche : Nat
  /-- Treibjagd mit Hunden in einem Wildgehege. -/
  hundeImGehege : Bool

/-- § 95 Abs 1 Z 6, für eine Treibjagd im Sinn des Gesetzes (`treibjagd`, Voraussetzung): Greift eines der Treibjagdverbote? Unmündig ist, wer das 14. Lebensjahr nicht vollendet hat (§ 21 Abs 2 ABGB). -/
def treibenVerboten (t : Treiben) : Bool :=
  treibjagdSperrzeit t.wild t.monat t.tag || decide (t.juengsterTreiber < 14) || t.gottesdienstStoerung ||
    decide (8 < t.tagAufFlaeche) || t.hundeImGehege

/-- § 95 Abs 1 Z 7: In der Fütterungszeit Schalenwild (außer Schwarzwild) im Umkreis von 200 m um Futterstellen. -/
def fuetterungsVerbot (w : Wild) (fuetterungszeit : Bool) (meter : Nat) : Bool :=
  fuetterungszeit && schalenwild w && w != .schwarzwild && decide (meter ≤ 200)

/-- § 95 Abs 1 Z 10: Jagd aus Luftfahrzeugen, fahrenden Kraftfahrzeugen oder Booten mit mehr als 5 km/h Antriebsgeschwindigkeit. -/
def fahrzeugVerbot (luftfahrzeug fahrendesKfz : Bool) (bootKmh : Nat) : Bool :=
  luftfahrzeug || fahrendesKfz || decide (5 < bootKmh)

/-- § 95 Abs 1 Z 11: Drohnen sind verboten, außer mit Zustimmung zur Jungwildrettung, Wildstands- oder Wildschadenserhebung. -/
def drohneVerboten (zustimmung zweckRettungOderErhebung : Bool) : Bool := !(zustimmung && zweckRettungOderErhebung)

/-- Verbote, für die § 135 Abs 2a eine Mindeststrafe vorsieht (Z 24a: Z 4 und Abs 4; Z 24c: Z 11); die übrigen haben nur eine
    Höchststrafe (§ 135 Abs 2). -/
def strafrahmenEuro (mitMindeststrafe : Bool) : Nat × Nat := (if mitMindeststrafe then 2000 else 0, 20000)

/-- § 95 Abs 1 Z 3: bis zur 59. Minute nach Untergang keine Nacht, ab der 61. (und mehr als 60 vor Aufgang) Nacht, die 60.
    Minute offen. -/
theorem nachtverbot_grenze :
    nachtverbot .rehwild 59 600 = .nein ∧ nachtverbot .rehwild 60 600 = .offen ∧ nachtverbot .rehwild 61 600 = .ja ∧
    nachtverbot .rehwild 600 59 = .nein ∧ nachtverbot .rehwild 600 60 = .offen ∧ nachtverbot .schwarzwild 300 300 = .nein := by
  decide

/-- § 95 Abs 1 Z 3: Für die ausgenommenen Arten greift das Verbot zu keiner Zeit. -/
theorem ausgenommene_ohne_nachtverbot_noe (w : Wild) (h : nachtAusgenommen w = true) (a b : Nat) : nachtverbot w a b = .nein := by
  simp [nachtverbot, h]

/-- § 95 Abs 4: Ohne schriftliche Zustimmung keine Nachtzielhilfe. -/
theorem nachtzielhilfe_braucht_zustimmung (p : Schuetze) (h : p.zustimmung = false) : nachtzielhilfePerson p = false := by
  simp [nachtzielhilfePerson, h]

/-- § 95 Abs 1 Z 4: Auf Rehwild sind künstliche Jagdhilfen in der Nacht immer verboten. -/
theorem jagdhilfe_auf_rehwild_immer_verboten (s n : Bool) (p : Schuetze) : jagdhilfeVerboten .rehwild s n p = true := by
  simp [jagdhilfeVerboten]

/-- Grenzfälle der Munition und Waffen. -/
example :
    munitionVerbot .rehwild false ⟨true, false, false, 0, 0, false, 40, false⟩ = true ∧
    munitionVerbot .rehwild false ⟨true, false, false, 0, 0, true, 40, false⟩ = false ∧
    munitionVerbot .rehwild false ⟨true, false, false, 0, 0, false, 40, true⟩ = false ∧
    munitionVerbot .rehwild false ⟨true, false, false, 0, 0, false, 39, true⟩ = true ∧
    munitionVerbot .schwarzwild true ⟨true, false, false, 0, 0, false, 40, true⟩ = false ∧
    munitionVerbot .schwarzwild false ⟨true, false, false, 0, 0, false, 40, true⟩ = true ∧
    munitionVerbot .murmeltier false ⟨true, false, false, 0, 0, true, 40, false⟩ = true ∧
    munitionVerbot .rehwild false ⟨false, false, false, 400, 55, false, 0, false⟩ = false ∧
    munitionVerbot .rehwild false ⟨false, false, false, 399, 55, false, 0, false⟩ = true ∧
    munitionVerbot .rehwild false ⟨false, false, false, 400, 54, false, 0, false⟩ = true ∧
    munitionVerbot .rehwild false ⟨false, false, true, 400, 55, false, 0, false⟩ = true ∧
    munitionVerbot .sonstiges false ⟨true, false, true, 0, 0, false, 0, false⟩ = false ∧
    faustfeuerFangschussAusgenommen .rehwild 250 85 = true ∧ faustfeuerFangschussAusgenommen .rehwild 249 85 = false ∧
    faustfeuerFangschussAusgenommen .rehwild 250 84 = false ∧ faustfeuerFangschussAusgenommen .haarraubwild 100 60 = true ∧
    faustfeuerFangschussAusgenommen .sonstiges 500 90 = false := by
  decide

/-- § 95 Abs 1 Z 1: Bogen, Armbrust, Faustfeuerwaffe (außer Fangschuss), Narkosewaffe ohne Verordnung, ungeeignete Munition und
    mangelhafter Zustand; eine nicht aufgezählte Waffe mit zwei Patronen trifft die Aufzählung nicht. -/
theorem waffen_der_aufzaehlung_noe :
    waffeVerboten .rehwild ⟨.bogen, false, false, 0, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.armbrust, false, false, 0, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.luftdruckCO2Sportwaffe, false, false, 0, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.zimmerScheibenstutzen, false, false, 0, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.faustfeuerwaffe, false, false, 0, .nein, .nein⟩ false 300 90 false = .ja ∧
    waffeVerboten .rehwild ⟨.faustfeuerwaffe, false, false, 0, .nein, .nein⟩ true 250 85 false = .nein ∧
    waffeVerboten .rehwild ⟨.faustfeuerwaffe, false, false, 0, .nein, .nein⟩ true 249 85 false = .ja ∧
    waffeVerboten .rehwild ⟨.narkosewaffe, false, false, 0, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.narkosewaffe, false, false, 0, .nein, .nein⟩ false 0 0 true = .nein ∧
    waffeVerboten .rehwild ⟨.sonstige, true, false, 2, .nein, .nein⟩ false 0 0 false = .nein ∧
    waffeVerboten .rehwild ⟨.sonstige, true, false, 3, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.sonstige, false, true, 1, .nein, .nein⟩ false 0 0 false = .ja ∧
    waffeVerboten .rehwild ⟨.sonstige, false, false, 5, .offen, .nein⟩ false 0 0 false = .offen ∧
    waffeVerboten .rehwild ⟨.sonstige, false, false, 5, .nein, .ja⟩ false 0 0 false = .ja := by
  decide

/-- Jagdhilfen, Treibjagd, Fütterung, Fahrzeuge, Drohnen. -/
example :
    nachtzielhilfePerson ⟨true, 3, false, true⟩ = true ∧ nachtzielhilfePerson ⟨true, 2, false, true⟩ = false ∧
    nachtzielhilfePerson ⟨true, 0, true, true⟩ = true ∧ nachtzielhilfePerson ⟨false, 5, true, true⟩ = false ∧
    jagdhilfeVerboten .schwarzwild false true ⟨true, 2, false, true⟩ = true ∧
    jagdhilfeVerboten .schwarzwild true true ⟨false, 0, false, false⟩ = false ∧
    jagdhilfeVerboten .haarraubwild false false ⟨false, 0, false, false⟩ = false ∧
    jagdhilfeVerboten .haarraubwild true true ⟨false, 0, false, false⟩ = true ∧
    treibjagd 9 = false ∧ treibjagd 10 = true ∧
    brackierVerboten 1 = false ∧ brackierVerboten 2 = true ∧ brackierVerboten 9 = true ∧ brackierVerboten 10 = false ∧
    treibjagdSperrzeit .rehwild 9 15 = true ∧ treibjagdSperrzeit .rehwild 9 16 = false ∧
    treibjagdSperrzeit .rehwild 1 31 = false ∧ treibjagdSperrzeit .rehwild 2 1 = true ∧
    treibjagdSperrzeit .schwarzwild 5 1 = false ∧
    treibenVerboten ⟨.rehwild, 10, 1, 14, false, 8, false⟩ = false ∧ treibenVerboten ⟨.rehwild, 10, 1, 13, false, 8, false⟩ = true ∧
    treibenVerboten ⟨.rehwild, 10, 1, 14, false, 9, false⟩ = true ∧ treibenVerboten ⟨.rehwild, 10, 1, 14, true, 1, false⟩ = true ∧
    treibenVerboten ⟨.rehwild, 10, 1, 14, false, 1, true⟩ = true ∧
    fuetterungsVerbot .rehwild true 200 = true ∧ fuetterungsVerbot .rehwild true 201 = false ∧
    fuetterungsVerbot .rehwild false 10 = false ∧ fuetterungsVerbot .schwarzwild true 10 = false ∧
    fahrzeugVerbot false false 5 = false ∧ fahrzeugVerbot false false 6 = true ∧ fahrzeugVerbot true false 0 = true ∧
    drohneVerboten true true = false ∧ drohneVerboten true false = true ∧ drohneVerboten false true = true ∧
    strafrahmenEuro true = (2000, 20000) ∧ strafrahmenEuro false = (0, 20000) := by
  decide

/-- Ab wann gerechnet wird: § 95 in der Fassung seit 3. Februar 2026; frühere Tage sind nicht modelliert. -/
def modelliert (tattag : Datum) : Bool := Datum.le geltungAb tattag

/-- Die Nachtverbots-Antwort für einen Tattag. -/
def nachtverbotAm (tattag : Datum) (w : Wild) (seitUntergang bisAufgang : Nat) : Option Wertung :=
  if modelliert tattag then some (nachtverbot w seitUntergang bisAufgang) else none

/-- Grenztag der Fassung. -/
example : nachtverbotAm ⟨2026, 2, 3⟩ .rehwild 100 100 = some .ja ∧ nachtverbotAm ⟨2026, 2, 2⟩ .rehwild 100 100 = none := by
  decide

/-- § 95 Abs 2: Der Fangschuss mit der Faustfeuerwaffe (250 Joule, 8,5 mm) ist vom Munitionsverbot ausgenommen; ohne
    Faustfeuerwaffe oder unter der Energiegrenze bleibt es. -/
example :
    schussVerboten .rehwild false ⟨false, false, false, 190, 90, true, 0, false⟩ true 250 = false ∧
    schussVerboten .rehwild false ⟨false, false, false, 190, 90, true, 0, false⟩ false 250 = true ∧
    schussVerboten .rehwild false ⟨false, false, false, 190, 90, true, 0, false⟩ true 249 = true := by
  decide

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Ein Ergebnis gilt nur ab `geltungAb`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb stichtag then some x else none

/-- `schrotBewilligungGreift` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def schrotBewilligungGreiftAm (stichtag : Datum) (w : Wild) (nachwuchs : Bool) (s : Schuss) : Option Bool :=
  amStichtag stichtag (schrotBewilligungGreift w nachwuchs s)

/-- `munitionVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def munitionVerbotAm (stichtag : Datum) (w : Wild) (nachwuchs : Bool) (s : Schuss) : Option Bool :=
  amStichtag stichtag (munitionVerbot w nachwuchs s)

/-- `faustfeuerFangschussAusgenommen` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def faustfeuerFangschussAusgenommenAm (stichtag : Datum) (w : Wild) (e0Joule kaliberZehntelMm : Nat) : Option Bool :=
  amStichtag stichtag (faustfeuerFangschussAusgenommen w e0Joule kaliberZehntelMm)

/-- `schussVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def schussVerbotenAm (stichtag : Datum) (w : Wild) (nachwuchs : Bool) (s : Schuss) (faustfeuer : Bool) (e0Joule : Nat) : Option Bool :=
  amStichtag stichtag (schussVerboten w nachwuchs s faustfeuer e0Joule)

/-- `waffeVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def waffeVerbotenAm (stichtag : Datum) (w : Wild) (x : Waffe) (fangschuss : Bool) (e0Joule kaliberZehntelMm : Nat)
    (narkoseZugelassen : Bool) : Option Wertung :=
  amStichtag stichtag (waffeVerboten w x fangschuss e0Joule kaliberZehntelMm narkoseZugelassen)

/-- `jagdhilfeVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def jagdhilfeVerbotenAm (stichtag : Datum) (w : Wild) (seuchenfall nachtzielhilfe : Bool) (p : Schuetze) : Option Bool :=
  amStichtag stichtag (jagdhilfeVerboten w seuchenfall nachtzielhilfe p)

/-- `treibjagd` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def treibjagdAm (stichtag : Datum) (teilnehmer : Nat) : Option Bool :=
  amStichtag stichtag (treibjagd teilnehmer)

/-- `brackierVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. Der Monat kommt aus dem Stichtag. -/
def brackierVerbotenAm (stichtag : Datum) : Option Bool :=
  amStichtag stichtag (brackierVerboten stichtag.monat)

/-- `treibjagdSperrzeit` für den Tag `stichtag`; `none` vor `geltungAb`. Monat und Tag kommen aus dem Stichtag. -/
def treibjagdSperrzeitAm (stichtag : Datum) (w : Wild) : Option Bool :=
  amStichtag stichtag (treibjagdSperrzeit w stichtag.monat stichtag.tag)

/-- `treibenVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. Monat und Tag der Treibjagd kommen aus dem Stichtag. -/
def treibenVerbotenAm (stichtag : Datum) (t : Treiben) : Option Bool :=
  amStichtag stichtag (treibenVerboten { t with monat := stichtag.monat, tag := stichtag.tag })

/-- `fuetterungsVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def fuetterungsVerbotAm (stichtag : Datum) (w : Wild) (fuetterungszeit : Bool) (meter : Nat) : Option Bool :=
  amStichtag stichtag (fuetterungsVerbot w fuetterungszeit meter)

/-- `fahrzeugVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def fahrzeugVerbotAm (stichtag : Datum) (luftfahrzeug fahrendesKfz : Bool) (bootKmh : Nat) : Option Bool :=
  amStichtag stichtag (fahrzeugVerbot luftfahrzeug fahrendesKfz bootKmh)

/-- `drohneVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def drohneVerbotenAm (stichtag : Datum) (zustimmung zweckRettungOderErhebung : Bool) : Option Bool :=
  amStichtag stichtag (drohneVerboten zustimmung zweckRettungOderErhebung)

/-- `strafrahmenEuro` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def strafrahmenEuroAm (stichtag : Datum) (mitMindeststrafe : Bool) : Option (Nat × Nat) :=
  amStichtag stichtag (strafrahmenEuro mitMindeststrafe)

/-- Letzter Tag davor und erster Tag der Fassung; der Monat für das Brackieren kommt aus dem Tattag. -/
theorem stichtag_grenze_noe_verbote :
    brackierVerbotenAm ⟨2026, 2, 2⟩ = none ∧ brackierVerbotenAm ⟨2026, 2, 3⟩ = some true
      ∧ brackierVerbotenAm ⟨2026, 10, 1⟩ = some false := by decide

end AustrianLawLean.NOeJagdG.Verbote
