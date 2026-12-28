import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gem-VBG): Dienst- und Naturalwohnung (§§ 109 bis 111)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 109 Gem-VBG (LSB40003677, seit 1. Jänner 2002).** Abs 1: Zuweisung durch schriftliche Vereinbarung. Abs 2: kein
Bestandsverhältnis. Abs 4: Die Gemeinde „hat“ die Wohnung zu entziehen, „wenn das Dienstverhältnis endet“, außer die Beendigung ist
Anlass einer ASVG-Pensionsleistung. Abs 5: Sie „kann“ sie entziehen bei Versetzung (Z 1), Pensionsende (Z 2),
Mietrechts-Kündigungsgrund (Z 3), höherem Verwaltungsinteresse (Z 4), Überlassung an Dritte (Z 5), nicht mehr erforderlicher
Dienstwohnung (Z 6). Abs 6: Räumung „innerhalb der ortsüblichen Frist“; bei dienstlichem Interesse „bis auf einen Monat“
herabsetzbar, bei Glaubhaftmachung erfolgloser Wohnungssuche „bis auf insgesamt ein Jahr“ verlängerbar.

**§ 110 Gem-VBG (LSB40003678, seit 1. Jänner 2002).** Abs 3: Grundvergütung 75 % (Naturalwohnung) bzw. 50 % (Dienstwohnung, aus
wichtigen dienstlichen Gründen niedriger). Abs 4: Änderungen des Verbraucherpreisindex 1986 sind „so lange nicht zu
berücksichtigen, wie sie 10 % des bisher maßgebenden Betrags“ nicht übersteigen; Rundung auf volle Cent ab 0,5 Cent auf; gültig ab
dem „der Verlautbarung der Indexveränderung durch die Bundesanstalt Statistik Österreich folgenden übernächsten Monatsersten.“
Abs 5: Garage 20-facher, Abstellplatz 10-facher Hauptmietzins je Quadratmeter; unbeheizt bzw. nicht überdacht 80 %.

**§ 111 Gem-VBG (LSB40026968, seit 1. Jänner 2023).** Abs 1: Betriebskosten in voller Höhe. Abs 2: nach dem Verhältnis der
Nutzfläche. Abs 4: Heiz- und Warmwasserkosten im Verhältnis „70 % für Heizkosten und 30 % für Warmwasserkosten“, Energiekosten „von
65 % nach den Verbrauchsanteilen und 35 % nach der beheizbaren Fläche“.

Fassung: Gesetzesnummer 20000153, Landesrecht Salzburg: § 109 (`LSB40003677`), § 110 (`LSB40003678`), § 111 (`LSB40026968`).

**Geltungsbereich (§ 1, § 2):** Gemeinden und Gemeindeverbände im Land Salzburg ohne die Landeshauptstadt Salzburg, mit den
Ausnahmen des § 1 Abs 4 und allfälliger Verordnungen nach § 2. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor der genannten Fassung `none`. Frühere Fassungen sind nicht modelliert.

## Lesarten

* **Räumungsfrist (§ 109 Abs 6):** in Monaten; die ortsübliche Frist ist Eingabe.
* **Index (§ 110 Abs 4):** Genau 10 % übersteigen nicht. Das Sinken bleibt `offen`: Der Text spricht nur von Erhöhung, rundet aber
  „auf- oder abzurunden“.

## Befunde

* **Ende ohne Pension (`ende_ohne_pension_zwingend`):** Endet das Dienstverhältnis, ohne dass daraus eine ASVG-Pension folgt, muss
  die Gemeinde die Wohnung entziehen, auch wenn kein Grund des Abs 5 vorliegt.
* **Garage doppelt (`garage_doppelter_stellplatz`):** Bei gleichem Mietzins und gleicher Ausstattung kostet
  eine Garage das Doppelte eines Abstellplatzes.

## Rechtsprechung

Abfragen (RIS, 28. 12. 2026, Rechtssätze VwGH und Justiz): ‚Gemeinde-Vertragsbedienstetengesetz‘ und ‚GdVBG Slbg 2001‘:
keine Treffer.

## Nicht modelliert

* § 109 Abs 2, 3, 7 bis 9, § 110 Abs 1, 2 (Bemessungsgrundlage, Eingabe), § 111 Abs 5.
@nicht-modelliert 20000153/p109/abs1: Zuweisung durch schriftliche Vereinbarung; die Art der Wohnung ist Eingabe.
@nicht-modelliert 20000153/p110/abs1: Zusammensetzung der Vergütung; die Teile sind einzeln gerechnet.
@nicht-modelliert 20000153/p110/abs2: Bemessungsgrundlage ist Eingabe.
@nicht-modelliert 20000153/p109/abs2: Kein Bestandsverhältnis; Rechtsfolge außerhalb des Modells.
@nicht-modelliert 20000153/p109/abs3: Zustimmung der Gemeinde zu baulichen Änderungen.
@nicht-modelliert 20000153/p109/abs7: Räumung im Gerichtsweg.
@nicht-modelliert 20000153/p109/abs8: Sinngemäße Geltung für Grundstücke, Gärten, Garagen, Abstellplätze.
@nicht-modelliert 20000153/p109/abs9: Gestattung der weiteren Benützung, Ermessen.
@nicht-modelliert 20000153/p111/abs5: Pauschalbeträge bei gemischtgenutzten Gebäuden, Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 109, 110, 111 Gem-VBG (Salzburg) | `ende_ohne_pension_zwingend`, `garage_doppelter_stellplatz`

namespace AustrianLawLean.SbgGVBG.Wohnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Art der Wohnung (§ 109 Abs 1): Dienstwohnung muss zur Aufgabenerfüllung bezogen werden, jede andere ist Naturalwohnung. -/
inductive Art where
  | dienst
  | natural
  deriving DecidableEq, Repr

/-! ## Entziehung (§ 109 Abs 4 und 5) -/

/-- Die Umstände, aus denen die Gemeinde entziehen muss oder kann. -/
structure Umstaende where
  dienstverhaeltnisEndet : Bool
  /-- Die Beendigung ist Anlass einer Pensionsleistung nach dem ASVG. -/
  mitPension : Bool
  versetzt : Bool
  mietrechtsKuendigungsgrund : Wertung
  hoeheresVerwaltungsinteresse : Wertung
  dritteUeberlassen : Bool
  dienstwohnungNichtMehrErforderlich : Wertung

/-- Was die Gemeinde mit der Wohnung tun muss oder darf. -/
inductive Entziehung where
  | muss
  | kann
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 109 Abs 4 und 5: Entziehung. Endet das Dienstverhältnis ohne Pensionsleistung, muss entzogen werden; sonst kann bei einem
Grund des Abs 5 entzogen werden. `none` vor 2002.

@key 20000153/p109/abs4
@key 20000153/p109/abs5 -/
def entziehung (stichtag : Datum) (art : Art) (u : Umstaende) : Option Entziehung :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else if u.dienstverhaeltnisEndet && !u.mitPension then some .muss
  else
    let z6 := if art = .dienst then u.dienstwohnungNichtMehrErforderlich else .nein
    let sicher : Bool := u.versetzt || (u.dienstverhaeltnisEndet && u.mitPension) || u.dritteUeberlassen
    let w := Wertung.oder (Wertung.ofBool sicher)
      (Wertung.oder u.mietrechtsKuendigungsgrund (Wertung.oder u.hoeheresVerwaltungsinteresse z6))
    some (match w with
      | .ja => .kann
      | .nein => .keinGrund
      | .offen => .offen)

private def ruhe : Umstaende := ⟨false, false, false, .nein, .nein, false, .nein⟩

/-- Endet das Dienstverhältnis ohne Pensionsleistung, ist zwingend zu entziehen. -/
theorem ende_ohne_pension_zwingend (s : Datum) (a : Art) (u : Umstaende) (h : Datum.lt s ⟨2002, 1, 1⟩ = false)
    (he : u.dienstverhaeltnisEndet = true) (hp : u.mitPension = false) : entziehung s a u = some .muss := by
  simp [entziehung, h, he, hp]

example : entziehung ⟨2027, 1, 1⟩ .natural { ruhe with dienstverhaeltnisEndet := true } = some .muss := by decide +kernel
example : entziehung ⟨2027, 1, 1⟩ .natural { ruhe with dienstverhaeltnisEndet := true, mitPension := true } = some .kann := by
  decide +kernel
example : entziehung ⟨2027, 1, 1⟩ .natural ruhe = some .keinGrund := by decide +kernel
example : entziehung ⟨2027, 1, 1⟩ .natural { ruhe with versetzt := true } = some .kann := by decide +kernel
example : entziehung ⟨2027, 1, 1⟩ .dienst { ruhe with dienstwohnungNichtMehrErforderlich := .ja } = some .kann := by
  decide +kernel
example : entziehung ⟨2027, 1, 1⟩ .natural { ruhe with dienstwohnungNichtMehrErforderlich := .ja } = some .keinGrund := by
  decide +kernel
example : entziehung ⟨2027, 1, 1⟩ .natural { ruhe with hoeheresVerwaltungsinteresse := .offen } = some .offen := by
  decide +kernel
example : entziehung ⟨2001, 12, 31⟩ .natural ruhe = none := by decide +kernel

/-! ## Räumungsfrist (§ 109 Abs 6) -/

/-- § 109 Abs 6: Ist die festgesetzte Räumungsfrist (Monate) zulässig? Die ortsübliche immer; kürzer nur bei dienstlichem
Interesse und mindestens ein Monat; länger nur bei Glaubhaftmachung erfolgloser Wohnungssuche und insgesamt höchstens 12 Monate.

@key 20000153/p109/abs6 -/
def raeumungsfristZulaessig (ortsueblich festgesetzt : Nat) (dienstlich glaubhaft : Wertung) : Wertung :=
  if festgesetzt = ortsueblich then .ja
  else if festgesetzt < ortsueblich then
    Wertung.und dienstlich (Wertung.ofBool (decide (1 ≤ festgesetzt)))
  else
    Wertung.und glaubhaft (Wertung.ofBool (decide (festgesetzt ≤ 12)))

example : raeumungsfristZulaessig 3 3 .nein .nein = .ja := by decide
example : raeumungsfristZulaessig 3 1 .ja .nein = .ja := by decide
example : raeumungsfristZulaessig 3 0 .ja .nein = .nein := by decide
example : raeumungsfristZulaessig 3 2 .nein .ja = .nein := by decide
example : raeumungsfristZulaessig 3 12 .nein .ja = .ja := by decide
example : raeumungsfristZulaessig 3 13 .nein .ja = .nein := by decide

/-! ## Vergütung (§§ 110, 111) -/

/-- § 110 Abs 3: Prozentsatz der Grundvergütung. `niedriger`: bei Dienstwohnungen bemessener niedrigerer Satz, nur aus
wichtigen dienstlichen Gründen (`wichtigeGruende`). `none`, wenn ein niedrigerer Satz bei einer Naturalwohnung, ohne solche
Gründe oder nicht unter 50 % angegeben ist.

@key 20000153/p110/abs3 -/
def prozentsatz (wichtigeGruende : Bool) : Art → Option Nat → Option Nat
  | .natural, none => some 75
  | .dienst, none => some 50
  | .dienst, some p => if wichtigeGruende && decide (p < 50) then some p else none
  | .natural, some _ => none

/-- § 110 Abs 3: Grundvergütung in Cent aus der Bemessungsgrundlage (ohne Rundung). `none` vor 2002.

@key 20000153/p110/abs3 -/
def grundverguetung (stichtag : Datum) (art : Art) (niedriger : Option Nat) (wichtigeGruende : Bool) (bemessungCent : Nat) :
    Option Rat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else (prozentsatz wichtigeGruende art niedriger).map (fun p => ((bemessungCent * p : Nat) : Rat) / 100)

example : grundverguetung ⟨2027, 1, 1⟩ .natural none false 80000 = some 60000 := by decide +kernel
example : grundverguetung ⟨2027, 1, 1⟩ .dienst none false 80000 = some 40000 := by decide +kernel
example : grundverguetung ⟨2027, 1, 1⟩ .dienst (some 49) true 80000 = some 39200 := by decide +kernel
example : grundverguetung ⟨2027, 1, 1⟩ .dienst (some 49) false 80000 = none := by decide +kernel
example : grundverguetung ⟨2027, 1, 1⟩ .dienst (some 50) true 80000 = none := by decide +kernel
example : grundverguetung ⟨2027, 1, 1⟩ .natural (some 40) true 80000 = none := by decide +kernel
example : grundverguetung ⟨2001, 12, 31⟩ .natural none false 80000 = none := by decide +kernel

/-- § 110 Abs 4: Ist eine Änderung des Index zu berücksichtigen? Nicht bei von der Gemeinde gemieteten Räumlichkeiten (`gemietet`,
Abs 2 Z 1: dort zählt die Änderung des Hauptmietzinses). Sonst: Eine Erhöhung nur, wenn sie 10 % des bisher maßgebenden
Betrags übersteigt. Der Text sagt nur, die Grundvergütung „erhöht sich“; ob ein Sinken um mehr als 10 % sie senkt, bleibt
`offen`. Beträge ungerundet, in Cent.

@key 20000153/p110/abs4 -/
def indexZuBeruecksichtigen (gemietet : Bool) (alt indexAlt indexNeu : Nat) : Wertung :=
  if gemietet then .nein
  else if 10 * (alt * indexNeu - alt * indexAlt) > alt * indexAlt then .ja
  else if 10 * (alt * indexAlt - alt * indexNeu) > alt * indexAlt then .offen
  else .nein

/-- § 110 Abs 4: neuer Betrag in vollen Cent: ab einschließlich einem halben Cent aufgerundet. `none` bei Index 0.

@key 20000153/p110/abs4 -/
def neuerBetrag (alt indexAlt indexNeu : Nat) : Option Nat :=
  if indexAlt = 0 then none else some ((2 * alt * indexNeu + indexAlt) / (2 * indexAlt))

/-- § 110 Abs 4 letzter Satz: erster Tag, ab dem die neuen Beträge gelten: der übernächste Monatserste nach der Verlautbarung.

@key 20000153/p110/abs4 -/
def gueltigAb (verlautbarung : Datum) : Datum :=
  let m := Datum.plusMonate ⟨verlautbarung.jahr, verlautbarung.monat, 1⟩ 2
  ⟨m.jahr, m.monat, 1⟩

example : indexZuBeruecksichtigen false 10000 100 110 = .nein := by decide
example : indexZuBeruecksichtigen false 10000 100 111 = .ja := by decide
example : indexZuBeruecksichtigen false 10000 100 90 = .nein := by decide
example : indexZuBeruecksichtigen false 10000 100 89 = .offen := by decide
example : indexZuBeruecksichtigen true 10000 100 200 = .nein := by decide
example : neuerBetrag 101 2 3 = some 152 := by decide
example : neuerBetrag 10001 100 111 = some 11101 := by decide
example : neuerBetrag 1 0 3 = none := by decide
example : gueltigAb ⟨2027, 3, 15⟩ = ⟨2027, 5, 1⟩ := by decide +kernel
example : gueltigAb ⟨2027, 11, 30⟩ = ⟨2028, 1, 1⟩ := by decide +kernel

/-- § 110 Abs 5: Art des Platzes. -/
inductive Platz where
  | garage
  | abstellplatz
  deriving DecidableEq, Repr

/-- § 110 Abs 5: Benützungsentgelt in Cent ohne privatrechtliche Vereinbarung: 20-facher (Garage) bzw. 10-facher
Hauptmietzins je Quadratmeter Nutzfläche einer gemeindeeigenen Wohnung erster Qualität; unbeheizt bzw. nicht überdacht (`ohneAusstattung`) 80 %. `none` vor 2002.

@key 20000153/p110/abs5 -/
def platzentgelt (stichtag : Datum) (p : Platz) (mietzinsJeM2Cent : Nat) (ohneAusstattung : Bool) : Option Rat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else
    let voll := (match p with | .garage => 20 | .abstellplatz => 10) * mietzinsJeM2Cent
    some (if ohneAusstattung then ((voll * 4 : Nat) : Rat) / 5 else (voll : Rat))

/-- Eine Garage kostet bei gleichem Mietzins und gleicher Ausstattung das Doppelte eines Abstellplatzes. -/
theorem garage_doppelter_stellplatz (s : Datum) (z : Nat) (o : Bool) :
    platzentgelt s .garage z o = (platzentgelt s .abstellplatz z o).map (2 * ·) := by
  unfold platzentgelt
  split
  · rfl
  · cases o
    · have h : 20 * z = 2 * (10 * z) := by omega
      simp [h, Rat.natCast_mul]
    · have h : 20 * z * 4 = 2 * (10 * z * 4) := by omega
      simp only [ite_true, Option.map_some, h, Rat.natCast_mul 2, Rat.div_def, Rat.mul_assoc]
      rfl

example : platzentgelt ⟨2027, 1, 1⟩ .garage 800 false = (platzentgelt ⟨2027, 1, 1⟩ .abstellplatz 800 false).map (2 * ·) :=
  garage_doppelter_stellplatz _ _ _

example : platzentgelt ⟨2027, 1, 1⟩ .garage 800 false = some 16000 := by decide +kernel
example : platzentgelt ⟨2027, 1, 1⟩ .garage 800 true = some 12800 := by decide +kernel
example : platzentgelt ⟨2027, 1, 1⟩ .abstellplatz 800 true = some 6400 := by decide +kernel

/-- § 111 Abs 2: Anteil an den Betriebskosten und öffentlichen Abgaben nach dem Verhältnis der Nutzflächen. `none` für eine
Eigentumswohnung (dort gilt nach Abs 3 das Wohnungseigentumsgesetz), ohne Fläche, wenn die Wohnung größer als das Gebäude
angegeben ist, und vor 2023.

@key 20000153/p111/abs1
@key 20000153/p111/abs2
@key 20000153/p111/abs3 -/
def anteil (stichtag : Datum) (eigentumswohnung : Bool) (kostenCent wohnungM2 gesamtM2 : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if eigentumswohnung || gesamtM2 = 0 || gesamtM2 < wohnungM2 then none
  else some (((kostenCent * wohnungM2 : Nat) : Rat) / gesamtM2)

/-- § 111 Abs 4: Aufteilung der gemeinsamen Heiz- und Warmwasserkosten: Heizkosten 70 %, Warmwasser 30 %. `none` vor 2023.

@key 20000153/p111/abs4 -/
def heizUndWarmwasser (stichtag : Datum) (kostenCent : Nat) : Option (Rat × Rat) :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else some (((kostenCent * 7 : Nat) : Rat) / 10, ((kostenCent * 3 : Nat) : Rat) / 10)

/-- § 111 Abs 4: Aufteilung der Energiekosten: 65 % nach Verbrauch, 35 % nach beheizbarer Fläche. `none` vor 2023.

@key 20000153/p111/abs4 -/
def energie (stichtag : Datum) (kostenCent : Nat) : Option (Rat × Rat) :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else some (((kostenCent * 65 : Nat) : Rat) / 100, ((kostenCent * 35 : Nat) : Rat) / 100)

example : anteil ⟨2027, 1, 1⟩ false 100000 50 200 = some 25000 := by decide +kernel
example : anteil ⟨2027, 1, 1⟩ false 100000 201 200 = none := by decide +kernel
example : anteil ⟨2027, 1, 1⟩ false 100000 0 0 = none := by decide +kernel
example : anteil ⟨2022, 12, 31⟩ false 100000 50 200 = none := by decide +kernel
example : anteil ⟨2027, 1, 1⟩ true 100000 50 200 = none := by decide +kernel
example : heizUndWarmwasser ⟨2027, 1, 1⟩ 1000 = some (700, 300) := by decide +kernel
example : energie ⟨2027, 1, 1⟩ 1000 = some (650, 350) := by decide +kernel
example : energie ⟨2022, 12, 31⟩ 1000 = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Wohnung
