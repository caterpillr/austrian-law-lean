import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gem-VBG): Kinderzulage und Vorschuss (§§ 74, 108)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 74 Gem-VBG (LSB40031466, in Kraft seit 16. Juli 2026).** Abs 1: „1 % des Gehalts eines Gemeindebeamten der Dienstklasse V,
Gehaltsstufe 2“ monatlich für eheliche Kinder, legitimierte Kinder, Wahlkinder und uneheliche Kinder; für sonstige Kinder, wenn sie
dem Haushalt angehören und die oder der Vertragsbedienstete „überwiegend für die Kosten des Unterhaltes aufkommt.“ Abs 2: für die
Zeit, für die „die oder der Vertragsbedienstete oder eine andere Person“ Familienbeihilfe bezieht. Abs 3 ist entfallen. Abs 4: für
ein seit dem Wegfall „gemäß den Abs. 2 oder 3“ wegen Krankheit oder Gebrechens erwerbsunfähiges Kind, „wenn weder das Kind noch
dessen Ehegattin bzw Ehegatte über eigene Einkünfte verfügt, die die Hälfte des Anfangsgehaltes der Entlohnungsgruppe c (zuzüglich
allfälliger Teuerungszulagen) erreichen.“ Abs 5: uneheliches Kind nur, „wenn es ihrem Haushalt angehört“ oder ein Unterhaltsbeitrag
geleistet wird, „der mindestens so hoch ist wie die Kinderzulage.“ Abs 6: je Kind nur einmal; Reihung: wer die Familienbeihilfe
bezieht, wessen Haushalt das Kind angehört, wessen Anspruch früher entstanden ist, die ältere Person. Abs 8: Meldung „binnen einem
Monat nach dem Eintritt der Tatsache, wenn sie aber nachweisen, dass sie von dieser Tatsache später Kenntnis erlangt haben, binnen
einem Monat nach Kenntnis“. Abs 9: Bei verspäteter Meldung „erst von dem der Meldung nächstfolgenden Monatsersten oder, wenn die
Meldung an einem Monatsersten erstattet wurde, von diesem Tag an.“

**§ 108 Gem-VBG (LSB40031478, in Kraft seit 16. Juli 2026).** Abs 1: Vorschuss bei unverschuldeter Notlage oder
berücksichtigungswürdigen Gründen „bis zur Höhe des zweifachen Monatsentgelts“, „kann“. Abs 2: „längstens binnen 18 Monaten“
hereinzubringen. Abs 3: seit mindestens drei Jahren im Dienst: einmaliger Wohnraumvorschuss bis 350 % des Gehaltsansatzes
V/2, Rückzahlung höchstens 12 Jahre. Abs 4: nicht für befristete Dienstverhältnisse. Abs 6: Mahlzeitenzuschuss höchstens 4 € je
Arbeitstag bei steuerlicher Begünstigung und Beschluss der Gemeindevorstehung.

Fassung: Gesetzesnummer 20000153, Landesrecht Salzburg: § 74 (`LSB40031466`), § 108 (`LSB40031478`).

**Geltungsbereich (§ 1, § 2):** Gemeinden und Gemeindeverbände im Land Salzburg ohne die Landeshauptstadt Salzburg, mit den
Ausnahmen des § 1 Abs 4 und allfälliger Verordnungen nach § 2. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Geprüft sind die Fassungen seit 16. Juli 2026 (LGBl. Nr. 66/2026, § 130 Abs 32: Entfall des § 74 Abs 3, Änderung des § 108
Abs 6). Alle Funktionen mit Stichtag geben vorher `none`, frühere Fassungen sind nicht modelliert. Bis dahin galt ein § 74 Abs 3 (Kinderzulage auf Antrag für Kinder von 18 bis unter 27 Jahren); er ist nicht modelliert.

## Lesarten

* **Einkünfte (§ 74 Abs 4):** „weder das Kind noch dessen Ehegattin bzw Ehegatte“ wird je Person gelesen, nicht zusammengerechnet.
* **Drei Jahre (§ 108 Abs 3):** erfüllt ab dem dritten Jahrestag des Beginns des Dienstverhältnisses; Unterbrechungen und
  Anrechnungen sieht das Modell nicht vor.
* **Monatsfrist (§ 74 Abs 8):** Ende am Tag mit derselben Zahl im Folgemonat; ob ein Ende am Samstag, Sonntag oder Feiertag auf den
  nächsten Werktag rückt (§ 903 ABGB), bleibt `offen`.

## Befunde

* **Verweis auf den entfallenen Absatz:** § 74 Abs 4 nennt noch den Wegfall „gemäß den Abs. 2 oder 3“, obwohl Abs 3 durch
  LGBl. Nr. 66/2026 entfallen ist. Das Modell liest den Wegfall nach Abs 2 (Eingabe `erwerbsunfaehigSeitWegfall`).
* **Kein Rückwirken (`spaet_nie_vor_meldung`):** Bei verspäteter Meldung beginnt die Zulage nie vor dem Tag der Meldung.

## Rechtsprechung

Abfragen (RIS, 28. 12. 2026, Rechtssätze VwGH und Justiz): ‚Gemeinde-Vertragsbedienstetengesetz‘ und ‚GdVBG Slbg 2001‘:
keine Treffer.

## Nicht modelliert

* § 113 (Ende der Kinderzulage bei langer Dienstverhinderung), § 74 Abs 7 (Haushaltsbegriff, Eingabe `haushalt`), Rundung des Prozentbetrags, § 108 Abs 2 Satz 1 Hälfte 2 (Raten nach den
  wirtschaftlichen Verhältnissen), Abs 2 Satz 2 und 3, Abs 5 (Geldaushilfe), Abs 6 „nach Maßgabe der vorhandenen Mittel“.
@nicht-modelliert 20000153/p74/abs3: Durch LGBl. Nr. 66/2026 entfallen.
@nicht-modelliert 20000153/p74/abs7: Begriff der Haushaltszugehörigkeit, als Eingabe.
@nicht-modelliert 20000153/p108/abs5: Geldaushilfe ohne Grenze, Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74, 108 Gem-VBG (Salzburg) | `eigene_einkuenfte_schliessen_aus`, `spaet_nie_vor_meldung`

namespace AustrianLawLean.SbgGVBG.Zulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassungen der LGBl. Nr. 66/2026. -/
def seit2026 : Datum := ⟨2026, 7, 16⟩

/-! ## Kinderzulage (§ 74) -/

/-- § 74 Abs 1: Art des Kindes. -/
inductive Kind where
  | ehelich | legitimiert | wahl | unehelich | sonstig
  deriving DecidableEq, Repr

/-- § 74 Abs 1: monatliche Kinderzulage in Cent: 1 % des Gehalts V/2 (ohne Rundung). `none` vor dem 16. Juli 2026.

@key 20000153/p74/abs1 -/
def betrag (stichtag : Datum) (gehaltV2Cent : Nat) : Option Rat :=
  if Datum.lt stichtag seit2026 then none else some ((gehaltV2Cent : Rat) / 100)

example : betrag ⟨2027, 1, 1⟩ 300000 = some 3000 := by decide +kernel
example : betrag ⟨2026, 7, 15⟩ 300000 = none := by decide +kernel

/-- Die Tatsachen zu einem Kind. -/
structure Lage where
  art : Kind
  /-- Jemand bezieht für das Kind Familienbeihilfe (Abs 2). -/
  familienbeihilfe : Bool
  haushalt : Bool
  /-- Überwiegendes Aufkommen für den Unterhalt. -/
  ueberwiegend : Bool
  /-- Geleisteter monatlicher Unterhaltsbeitrag ohne die Familienbeihilfe, in Cent. -/
  unterhaltCent : Nat

/-- § 74 Abs 1 und 5: die Voraussetzungen der Art des Kindes, bei unehelichen Kindern gegen den Betrag `zulageCent`. -/
def artPasst (l : Lage) (zulageCent : Rat) : Bool :=
  match l.art with
  | .sonstig => l.haushalt && l.ueberwiegend
  | .unehelich => l.haushalt || decide (zulageCent ≤ (l.unterhaltCent : Rat))
  | _ => true

/-- § 74 Abs 1, 2, 4, 5 und 6: Gebührt die Kinderzulage nach § 74? Familienbeihilfe wird bezogen oder die Voraussetzung des Abs 4
ist erfüllt (`abs4`, siehe `abs4Voraussetzung`), die Art des Kindes passt, und nach der Reihung des Abs 6 geht niemand vor
(`vorrangig`). Das Ende bei langer Dienstverhinderung (§ 113) ist nicht erfasst. `none` vor dem 16. Juli 2026.

@key 20000153/p74/abs1
@key 20000153/p74/abs2
@key 20000153/p74/abs5 -/
def gebuehrt (stichtag : Datum) (l : Lage) (gehaltV2Cent : Nat) (abs4 vorrangig : Wertung) : Option Wertung :=
  (betrag stichtag gehaltV2Cent).map (fun b =>
    Wertung.und (Wertung.ofBool (artPasst l b)) (Wertung.und (Wertung.oder (Wertung.ofBool l.familienbeihilfe) abs4) vorrangig))

private def kind : Lage := ⟨.unehelich, true, false, false, 3000⟩

example : gebuehrt ⟨2027, 1, 1⟩ kind 300000 .nein .ja = some .ja := by decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ { kind with unterhaltCent := 2999 } 300000 .nein .ja = some .nein := by decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ { kind with unterhaltCent := 0, haushalt := true } 300000 .nein .ja = some .ja := by
  decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ { kind with art := .sonstig, haushalt := true } 300000 .nein .ja = some .nein := by
  decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ { kind with art := .sonstig, haushalt := true, ueberwiegend := true } 300000 .nein .ja
    = some .ja := by decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ { kind with art := .ehelich, familienbeihilfe := false } 300000 .nein .ja = some .nein := by
  decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ { kind with art := .ehelich, familienbeihilfe := false } 300000 .ja .ja = some .ja := by
  decide +kernel
example : gebuehrt ⟨2027, 1, 1⟩ kind 300000 .nein .nein = some .nein := by decide +kernel

/-- § 74 Abs 4: die Voraussetzung für ein erwerbsunfähiges Kind nach Wegfall nach Abs 2 (Art des Kindes und Reihung prüft
`gebuehrt`). `erwerbsunfaehigSeitWegfall`: seit dem Wegfall infolge Krankheit oder Gebrechens erwerbsunfähig; Einkünfte
des Kindes und seines Ehegatten je in Cent; `anfangsgehaltCCent`: Anfangsgehalt c samt Teuerungszulagen. `none` vor dem
16. Juli 2026.

@key 20000153/p74/abs4 -/
def abs4Voraussetzung (stichtag : Datum) (erwerbsunfaehigSeitWegfall : Wertung)
    (kindCent ehegatteCent anfangsgehaltCCent : Nat) : Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (Wertung.und erwerbsunfaehigSeitWegfall
    (Wertung.ofBool (decide (2 * kindCent < anfangsgehaltCCent) && decide (2 * ehegatteCent < anfangsgehaltCCent))))

/-- Erreichen die Einkünfte des Kindes die Hälfte des Anfangsgehalts c, gebührt nach Abs 4 nichts, wie auch die
Erwerbsunfähigkeit beurteilt wird. -/
theorem eigene_einkuenfte_schliessen_aus (s : Datum) (w : Wertung) (k e g : Nat) (h : Datum.lt s seit2026 = false)
    (hk : g ≤ 2 * k) : abs4Voraussetzung s w k e g = some .nein := by
  have : ¬ (2 * k < g) := by omega
  cases w <;> simp [abs4Voraussetzung, h, this, Wertung.und, Wertung.ofBool]

example : abs4Voraussetzung ⟨2027, 1, 1⟩ .offen 100000 0 200000 = some .nein :=
  eigene_einkuenfte_schliessen_aus _ _ _ _ _ (by decide) (by decide)

example : abs4Voraussetzung ⟨2027, 1, 1⟩ .ja 99999 0 200000 = some .ja := by decide +kernel
example : abs4Voraussetzung ⟨2027, 1, 1⟩ .ja 100000 0 200000 = some .nein := by decide +kernel
example : abs4Voraussetzung ⟨2027, 1, 1⟩ .ja 0 100000 200000 = some .nein := by decide +kernel
example : abs4Voraussetzung ⟨2027, 1, 1⟩ .ja 99999 99999 200000 = some .ja := by decide +kernel

/-- Eine Person, die für dasselbe Kind Anspruch hätte (§ 74 Abs 6). -/
structure Anwaerter where
  beziehtFamilienbeihilfe : Bool
  imHaushalt : Bool
  anspruchSeit : Datum
  geboren : Datum

/-- § 74 Abs 6: Geht `a` der Person `b` vor? Reihung Z 1 bis 4; `none`, wenn alle vier Merkmale gleich sind (der Text reiht dann
nicht).

@key 20000153/p74/abs6 -/
def vorrang (a b : Anwaerter) : Option Bool :=
  if a.beziehtFamilienbeihilfe ≠ b.beziehtFamilienbeihilfe then some a.beziehtFamilienbeihilfe
  else if a.imHaushalt ≠ b.imHaushalt then some a.imHaushalt
  else if a.anspruchSeit ≠ b.anspruchSeit then some (Datum.lt a.anspruchSeit b.anspruchSeit)
  else if a.geboren ≠ b.geboren then some (Datum.lt a.geboren b.geboren)
  else none

private def mutter : Anwaerter := ⟨false, true, ⟨2027, 1, 1⟩, ⟨1990, 1, 1⟩⟩

example : vorrang { mutter with beziehtFamilienbeihilfe := true, imHaushalt := false } mutter = some true := by decide +kernel
example : vorrang mutter { mutter with imHaushalt := false } = some true := by decide +kernel
example : vorrang mutter { mutter with anspruchSeit := ⟨2027, 2, 1⟩ } = some true := by decide +kernel
example : vorrang mutter { mutter with geboren := ⟨1989, 1, 1⟩ } = some false := by decide +kernel
example : vorrang mutter mutter = none := by decide +kernel

/-- § 74 Abs 8: Ist die Meldung am `meldung` rechtzeitig? `ereignis` ist der Eintritt der Tatsache, bei nachgewiesener späterer
Kenntnis der Tag der Kenntnis. `ja` bis zum Tag mit derselben Zahl im Folgemonat, `nein` nach dem auf den nächsten Werktag
verschobenen, dazwischen `offen`. `none` vor dem 16. Juli 2026.

@key 20000153/p74/abs8 -/
def meldungRechtzeitig (ereignis meldung : Datum) : Option Wertung :=
  if Datum.lt ereignis seit2026 then none
  else
    let ende := (Datum.plusMonate ereignis 1).toTag
    let spaet := (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) ende).spaet
    some ((Fristende.Ende.aus ende spaet).rechtzeitig meldung.toTag)

example : meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 8⟩ = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 9⟩ = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = some .offen := by decide +kernel
example : meldungRechtzeitig ⟨2026, 7, 15⟩ ⟨2026, 7, 20⟩ = none := by decide +kernel

/-- § 74 Abs 9: Beginn der Zulage bei verspäteter Meldung.

@key 20000153/p74/abs9 -/
def beginnBeiVerspaetung (meldung : Datum) : Datum :=
  if meldung.tag = 1 then meldung
  else
    let m := Datum.plusMonate ⟨meldung.jahr, meldung.monat, 1⟩ 1
    ⟨m.jahr, m.monat, 1⟩

example : beginnBeiVerspaetung ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel
example : beginnBeiVerspaetung ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ := by decide +kernel
example : beginnBeiVerspaetung ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide +kernel

/-- Bei verspäteter Meldung liegt der Beginn nie vor dem Tag der Meldung. -/
theorem spaet_nie_vor_meldung (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    Datum.lt (beginnBeiVerspaetung d) d = false := by
  unfold beginnBeiVerspaetung
  split
  · simp [Datum.lt]
  · have hj : (Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1).jahr = d.jahr + (d.monat - 1 + 1) / 12 := rfl
    have hm : (Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1).monat = (d.monat - 1 + 1) % 12 + 1 := rfl
    simp [Datum.lt, hj, hm]
    omega

/-! ## Vorschuss (§ 108) -/

/-- § 108 Abs 1 und 4: Ist ein Vorschuss in dieser Höhe auf Ansuchen (`ansuchen`) zulässig? `ja` heißt nur zulässig („kann“). `none` vor dem 16. Juli 2026.

@key 20000153/p108/abs1
@key 20000153/p108/abs4 -/
def vorschussZulaessig (stichtag : Datum) (ansuchen befristet : Bool) (grund : Wertung) (betragCent monatsentgeltCent : Nat) :
    Option Wertung :=
  if Datum.lt stichtag seit2026 then none
  else some (Wertung.und grund (Wertung.ofBool (ansuchen && !befristet && decide (betragCent ≤ 2 * monatsentgeltCent))))

/-- § 108 Abs 2: Rückzahlung eines Vorschusses in höchstens 18 Monaten.

@key 20000153/p108/abs2 -/
def rueckzahlungZulaessig (monate : Nat) : Bool := decide (monate ≤ 18)

/-- § 108 Abs 3 und 4: Ist ein einmaliger Wohnraumvorschuss zulässig? Mindestens drei Jahre Dienstverhältnis zu einer Gemeinde
(`eintritt`: Beginn des Dienstverhältnisses, erfüllt ab dem dritten Jahrestag), Zweck Wohnraum als Hauptwohnsitz, höchstens 350 % des Gehaltsansatzes V/2, noch keiner gewährt,
Rückzahlung höchstens 12 Jahre. `ja` heißt zulässig, nicht geschuldet.

@key 20000153/p108/abs3
@key 20000153/p108/abs4 -/
def wohnraumvorschussZulaessig (stichtag : Datum) (befristet schonGewaehrt zweckWohnraum : Bool)
    (eintritt : Datum) (betragCent gehaltV2Cent rueckzahlMonate : Nat) : Option Bool :=
  if Datum.lt stichtag seit2026 then none
  else some (!befristet && !schonGewaehrt && zweckWohnraum && Datum.le (Datum.plusJahre eintritt 3) stichtag
    && decide (2 * betragCent ≤ 7 * gehaltV2Cent) && decide (rueckzahlMonate ≤ 144))

example : vorschussZulaessig ⟨2027, 1, 1⟩ true false .ja 600000 300000 = some .ja := by decide +kernel
example : vorschussZulaessig ⟨2027, 1, 1⟩ true false .ja 600001 300000 = some .nein := by decide +kernel
example : vorschussZulaessig ⟨2027, 1, 1⟩ true true .ja 1 300000 = some .nein := by decide +kernel
example : vorschussZulaessig ⟨2027, 1, 1⟩ false false .ja 1 300000 = some .nein := by decide +kernel
example : rueckzahlungZulaessig 18 = true := by decide
example : rueckzahlungZulaessig 19 = false := by decide
example : wohnraumvorschussZulaessig ⟨2027, 1, 1⟩ false false true ⟨2024, 1, 1⟩ 1050000 300000 144 = some true := by
  decide +kernel
example : wohnraumvorschussZulaessig ⟨2027, 1, 1⟩ false false true ⟨2024, 1, 2⟩ 1050000 300000 144 = some false := by
  decide +kernel
example : wohnraumvorschussZulaessig ⟨2027, 1, 1⟩ false false true ⟨2024, 1, 1⟩ 1050001 300000 144 = some false := by
  decide +kernel
example : wohnraumvorschussZulaessig ⟨2027, 1, 1⟩ false false true ⟨2024, 1, 1⟩ 1050000 300000 145 = some false := by
  decide +kernel
example : wohnraumvorschussZulaessig ⟨2027, 1, 1⟩ false true true ⟨2024, 1, 1⟩ 1 300000 1 = some false := by
  decide +kernel

/-- § 108 Abs 6: Ist der Mahlzeitenzuschuss je Arbeitstag zulässig? Steuerlich begünstigt, Beschluss der Gemeindevorstehung,
höchstens 4 €.

@key 20000153/p108/abs6 -/
def mahlzeitZulaessig (stichtag : Datum) (beguenstigt beschluss : Bool) (jeTagCent : Nat) : Option Bool :=
  if Datum.lt stichtag seit2026 then none else some (beguenstigt && beschluss && decide (jeTagCent ≤ 400))

example : mahlzeitZulaessig ⟨2027, 1, 1⟩ true true 400 = some true := by decide +kernel
example : mahlzeitZulaessig ⟨2027, 1, 1⟩ true true 401 = some false := by decide +kernel
example : mahlzeitZulaessig ⟨2027, 1, 1⟩ true false 100 = some false := by decide +kernel

end AustrianLawLean.SbgGVBG.Zulagen
