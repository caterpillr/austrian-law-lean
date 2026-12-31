import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SbgFischG.Bewirtschaftung

/-!
# Salzburger Fischereigesetz 2002: verbotene Fangarten und Elektrobefischung (§§ 23, 24)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fischereigesetz 2002 (Gesetzesnummer 20000203), geltende Fassung am 27. Dezember 2026:
§ 23 (`LSB40023726`), § 24 (`LSB40023727`), beide ab 24. März 2020.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 23 Abs 3 Z 1:** „bei Verwendung von a) Sprengstoffen, Schusswaffen, Harpunen, Betäubungsmitteln, Giften,
  Fischstechern und Schlingen; b) elektrischem Strom, soweit § 24 nicht anders bestimmt; c) lebenden Wirbeltieren als
  Köder;“ Z 1 lit d: „allen Arten von lebenden oder toten Decapoden oder Teilen davon als Köder;“
* **§ 23 Abs 3 Z 2 bis 4:** „bei Anwendung der Fangmethoden des Stechens, Anreißens, Prellens oder Keulens; 3. bei Einsatz
  künstlicher Lichtquellen oder chemischer Leuchtstoffe; 4. aus Flugzeugen und fahrenden Kraftfahrzeugen.“
* **§ 23 Abs 5 Z 2:** „das Anbringen von ständigen Fangvorrichtungen oder von Absperrungen in fließenden Gewässern oder an
  deren Mündungen oder in oder an stehenden Gewässern, außer sie reichen nicht über die halbe Breite des Wasserlaufes
  hinaus oder sie sind von einem oder von beiden Ufern aus voneinander so weit entfernt, wie die halbe Wasserbreite
  beträgt.“
* **§ 23 Abs 6:** „Fischereigerät, ausgenommen Reusen und Kiemennetze, darf nicht ohne Beisein des Fischers ausliegen.“
* **§ 24 Abs 1:** „Die Bewilligung darf nur für ein bestimmtes Fischwasser und für einen Zeitraum von höchstens fünf Jahren
  erteilt werden.“
* **§ 24 Abs 5 Satz 1:** „Der Bewilligungsinhaber, der nicht Fischereiberechtigter oder Bewirtschafter ist, hat diesen den
  genauen Zeitpunkt der Elektrobefischung eine Woche im Voraus mitzuteilen.“
* **§ 24 Abs 6:** „Der Landesfischereiverband ist von Maßnahmen gemäß dem ersten Satz mindestens eine Woche im Voraus, von
  solchen gemäß dem zweiten Satz spätestens am Vortag zu informieren.“

**Lesart:** Die Vorankündigungsfristen des § 24 sind zurückgerechnet (`rueckwaertsRechtzeitig` aus
`SbgFischG.Bewirtschaftung`); an freien Tagen ist offen, ob sie auf den Werktag davor rücken.

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 133/2026)

§ 24 (`LSB40032293`): Von Notabfischungen ist der Verband spätestens am selben Tag statt am Vortag zu informieren
(`spaetestensAmTagSelbst`; `spaetestensAmVortag` ist die alte Regel und gibt ab 2027 `none`). Der konsolidierte RIS-Text
lässt den neu gefassten letzten Satz des Abs 6 aus; das Modell folgt der Kundmachung. § 23 (`LSB40032292`) Abs 3 Z 1 lit d
nennt nun ‚Krustentiere (decapoden Krebse)‘: keine Änderung der Rechnung. Ein Maßnahmengebiet nach § 21a kann von §§ 23
und 24 abweichen (nicht gerechnet).

## Geltungsbeginn

Die modellierten Fassungen gelten seit 24. März 2020 (`inkraft`). Frühere Fassungen sind nicht gelesen: `none`.

## Rechtsprechung

RIS-Abfragen am 27. Dezember 2026. Norm ‚FischereiG Slbg 2002‘ (VwGH, Rechtssätze; LVwG): kein Treffer. Norm ‚FischereiG Slbg 1969‘ (VwGH): drei
Rechtssätze zum früheren Gesetz (dingliches Recht, Fischereibuch), keiner zu den hier gerechneten Regeln. Kein Rechtssatz
ist zitiert.

## Befunde

* **Lebende Wirbeltiere nur mit Gestattung (`koeder_wirbeltier`):** Die Landesregierung kann Bewirtschaftern das befristet
  gestatten; Krebse (Decapoden) sind als Köder nie erlaubt (`koeder_decapoden`).
* **Die Halbbreite-Ausnahme hat zwei Wege (`absperrungErlaubt`):** Reicht die Absperrung höchstens bis zur Mitte, ist sie
  außerhalb von Wehren, Durchlässen, Fischaufstiegen und Schleusen (§ 23 Abs 5 Z 1) nicht verboten; „so weit entfernt, wie die halbe Wasserbreite beträgt“ liest das Modell für einen größeren Abstand als
  `offen`.

## Nicht modelliert

* § 23 Abs 1 und 2 (sachgemäß und weidgerecht im Übrigen: Wertungen), Abs 4 (Verordnung).
* § 24 Abs 2 (Parteien), Abs 3 Z 3 bis 5 (Eignung des Geräts, Hilfseinrichtungen, Zielverträglichkeit: als Wertung
  `uebrige`), Abs 5 Satz 2 (Mitführen), Abs 7 (Neubesatz nach gänzlichem Ausfang).
* § 25 (Schutz vor freilebenden Tieren).
-/

-- Modultabelle: Slbg FischereiG 2002 §§ 23, 24 (verbotene Fangarten, Elektrobefischung) | `koeder_decapoden`, `elektroBewilligung`

namespace AustrianLawLean.SbgFischG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgFischG (novelle2027)
open AustrianLawLean.SbgFischG.Bewirtschaftung (rueckwaertsRechtzeitig)

/-- Ab diesem Tag gelten die modellierten Fassungen. -/
def inkraft : Datum := ⟨2020, 3, 24⟩

/-- `none` vor dem Geltungsbeginn der gelesenen Fassung. -/
def abGeltung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag inkraft then none else some x

/-- Womit oder wie gefangen wird (§ 23 Abs 3). -/
inductive Mittel where
  /-- Sprengstoffe, Schusswaffen, Harpunen, Betäubungsmittel, Gifte, Fischstecher, Schlingen (Z 1 lit a). -/
  | sprengstoffUndCo
  | elektrischerStrom
  | lebendesWirbeltierAlsKoeder
  | decapodenAlsKoeder
  /-- Stechen, Anreißen, Prellen, Keulen (Z 2). -/
  | stechenAnreissen
  /-- Künstliche Lichtquellen oder chemische Leuchtstoffe (Z 3). -/
  | lichtquelle
  /-- Aus Flugzeugen und fahrenden Kraftfahrzeugen (Z 4). -/
  | ausFahrzeug
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 6: Lässt § 24 den Strom zu? Mit Bewilligung; ohne sie bei wiederkehrenden Untersuchungen nach der
Wasserrahmenrichtlinie und zur Vermeidung ernster Schäden durch den Bewirtschafter oder dessen Beauftragte, wenn die
sinngemäß geltenden Anforderungen (Abs 3 Z 2 bis 5, Abs 5 Satz 2) erfüllt sind (`anforderungen`). -/
def stromNachParagraph24 (bewilligt wrrlUntersuchung schadensabwehrBewirtschafter : Bool) (anforderungen : Wertung) :
    Wertung :=
  if bewilligt then ja
  else if wrrlUntersuchung || schadensabwehrBewirtschafter then anforderungen
  else nein

theorem strom_bewilligungsfrei :
    stromNachParagraph24 false true false ja = ja ∧ stromNachParagraph24 false false true ja = ja ∧
    stromNachParagraph24 false true false nein = nein ∧ stromNachParagraph24 false false true offen = offen ∧
    stromNachParagraph24 false false false ja = nein ∧ stromNachParagraph24 true false false nein = ja := by decide

/-- § 23 Abs 3: Ist der Fang so nicht weidgerecht? `stromNach24` (siehe `stromNachParagraph24`) betrifft nur den Strom,
`wirbeltierGestattet` nur den Köder. Andere Mittel sind damit nicht erlaubt, sie stehen nur nicht in dieser Aufzählung. -/
def nichtWeidgerecht : Mittel → (stromNach24 : Wertung) → (wirbeltierGestattet : Bool) → Wertung
  | .elektrischerStrom, s, _ => Wertung.nicht s
  | .lebendesWirbeltierAlsKoeder, _, g => ofBool (!g)
  | _, _, _ => ja

/-- Die Bewilligung nach § 24 hebt nur das Stromverbot auf, die Gestattung nur das Köderverbot. -/
theorem ausnahmen_wirken_einzeln :
    nichtWeidgerecht .elektrischerStrom ja false = nein ∧ nichtWeidgerecht .elektrischerStrom nein true = ja ∧
    nichtWeidgerecht .elektrischerStrom offen false = offen ∧
    nichtWeidgerecht .sprengstoffUndCo ja true = ja ∧ nichtWeidgerecht .stechenAnreissen ja true = ja ∧
    nichtWeidgerecht .lichtquelle ja true = ja ∧ nichtWeidgerecht .ausFahrzeug ja true = ja := by decide

theorem koeder_wirbeltier (e : Wertung) :
    nichtWeidgerecht .lebendesWirbeltierAlsKoeder e true = nein ∧
    nichtWeidgerecht .lebendesWirbeltierAlsKoeder e false = ja := by cases e <;> decide

theorem koeder_decapoden (e : Wertung) (g : Bool) : nichtWeidgerecht .decapodenAlsKoeder e g = ja := rfl

/-- § 23 Abs 5 Z 2: die Maße. Breite, Ausdehnung und Abstand der Vorrichtungen in Zentimetern. `ja`, wenn sie nicht über
die halbe Breite hinausreicht oder der Abstand genau die halbe Breite ist; ein größerer Abstand ist `offen` (der Text sagt
„so weit …, wie“). -/
def massAusnahme (breite ausdehnung abstand : Nat) : Wertung :=
  if 2 * ausdehnung ≤ breite ∨ 2 * abstand = breite then ja
  else if 2 * abstand > breite then offen
  else nein

/-- § 23 Abs 5 Z 1 und 2: Ist eine ständige Fangvorrichtung oder Absperrung nicht verboten? Z 1: in Wehren, Durchlässen,
Fischaufstiegen oder Schleusen (`inWehrOderAufstieg`) nur zu den dort genannten Zwecken (`zweckZ1`); ob dann daneben die
Maße der Z 2 gelten, ist `offen`, wenn sie nicht eingehalten sind. Z 2 letzter Satz: Ein Fangnetz während des Abfischens,
das sofort danach entfernt wird (`abfischnetz`), ist vom Verbot der Z 2 ausgenommen. -/
def absperrungErlaubt (inWehrOderAufstieg zweckZ1 abfischnetz : Bool) (breite ausdehnung abstand : Nat) : Wertung :=
  if inWehrOderAufstieg && !zweckZ1 then nein
  else if abfischnetz then ja
  else
    let m := massAusnahme breite ausdehnung abstand
    if inWehrOderAufstieg && decide (m ≠ .ja) then offen else m

theorem absperrung_grenze :
    absperrungErlaubt false false false 1000 500 0 = ja ∧ absperrungErlaubt false false false 1000 501 0 = nein ∧
    absperrungErlaubt false false false 1000 800 500 = ja ∧ absperrungErlaubt false false false 1000 800 499 = nein ∧
    absperrungErlaubt false false false 1000 800 501 = offen := by decide

theorem absperrung_wehr_und_netz :
    absperrungErlaubt true false false 1000 100 0 = nein ∧ absperrungErlaubt true true false 1000 100 0 = ja ∧
    absperrungErlaubt true true false 1000 800 0 = offen ∧ absperrungErlaubt false false true 1000 1000 0 = ja ∧
    absperrungErlaubt true false true 1000 1000 0 = nein := by decide

/-- Das Fischereigerät des § 23 Abs 6. -/
inductive Geraet where
  | reuse
  | kiemennetz
  | sonstiges
  deriving DecidableEq, Repr

/-- § 23 Abs 6: Darf das Gerät ohne Beisein des Fischers ausliegen? Nur Reusen und Kiemennetze. -/
def darfOhneFischerAusliegen (g : Geraet) : Bool := decide (g ≠ .sonstiges)

theorem ausliegen_nur_reuse_kiemennetz :
    darfOhneFischerAusliegen .reuse = true ∧ darfOhneFischerAusliegen .kiemennetz = true ∧
    darfOhneFischerAusliegen .sonstiges = false := by decide

/-! ## Elektrobefischung (§ 24) -/

/-- § 24 Abs 3 Z 1 und letzter Satz: Ist die Zustimmung des Bewirtschafters nachzuweisen? Nicht, wenn der Antragsteller
selbst Bewirtschafter ist, und nicht bei behördlich vorgeschriebenen Untersuchungen (Abs 4). -/
def zustimmungNoetig (antragstellerBewirtschafter vorgeschriebeneUntersuchung : Bool) : Bool :=
  !(antragstellerBewirtschafter || vorgeschriebeneUntersuchung)

/-- § 24 Abs 1 und 3: Darf die Bewilligung erteilt werden? Feststehende Mängel gehen vor offenen Wertungen: Dauer über
fünf Jahre (oder ein leerer Zeitraum), fehlende Zustimmung, fehlende Kenntnisse führen zu `nein`. Beginnt der Zeitraum vor
dem Geltungsbeginn: `none`. -/
def elektroBewilligung (bestimmtesWasser : Bool) (beginn letzterTag : Datum) (zustimmung antragstellerBewirtschafter
    vorgeschriebeneUntersuchung kenntnisse : Bool) (uebrige : Wertung) : Option Wertung :=
  abGeltung beginn
    (if !bestimmtesWasser || !Datum.le beginn letzterTag || !Datum.le letzterTag (beginn.plusJahre 5).vortag || !kenntnisse
        || (zustimmungNoetig antragstellerBewirtschafter vorgeschriebeneUntersuchung && !zustimmung) then nein
     else uebrige)

/-- Fünf Jahre sind das Höchstmaß. -/
theorem elektro_dauer :
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2030, 12, 31⟩ true false false true ja = some ja ∧
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2031, 1, 1⟩ true false false true ja = some nein ∧
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ true false false true ja = some nein ∧
    elektroBewilligung true ⟨2010, 1, 1⟩ ⟨2012, 1, 1⟩ true false false true ja = none := by decide +kernel

/-- Ohne Zustimmung geht es nur beim Bewirtschafter selbst oder bei vorgeschriebenen Untersuchungen. -/
theorem elektro_zustimmung :
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ false false false true ja = some nein ∧
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ false true false true ja = some ja ∧
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ false false true true ja = some ja ∧
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ true false false false ja = some nein ∧
    elektroBewilligung false ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ true false false true ja = some nein ∧
    elektroBewilligung true ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ true false false true offen = some offen := by decide +kernel

/-- § 24 Abs 5 Satz 1: Hat der Bewilligungsinhaber dem Fischereiberechtigten oder Bewirtschafter den Zeitpunkt eine Woche
im Voraus mitgeteilt? Die Pflicht trifft nur, wer selbst keiner von beiden ist (`selbstBerechtigtOderBewirtschafter`). -/
def mitteilungspflichtErfuellt (selbstBerechtigtOderBewirtschafter : Bool) (mitteilung befischung : Datum) :
    Option Wertung :=
  abGeltung befischung
    (if selbstBerechtigtOderBewirtschafter then ja else rueckwaertsRechtzeitig befischung 7 mitteilung)

theorem mitteilungspflicht_grenze :
    mitteilungspflichtErfuellt false ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = some ja ∧
    mitteilungspflichtErfuellt false ⟨2026, 6, 2⟩ ⟨2026, 6, 8⟩ = some nein ∧
    mitteilungspflichtErfuellt true ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ = some ja := by decide +kernel

/-- § 24 Abs 6 erster Fall: Information des Verbandes mindestens eine Woche (7 Tage) im Voraus. -/
def eineWocheVoraus (mitteilung befischung : Datum) : Option Wertung :=
  abGeltung befischung (rueckwaertsRechtzeitig befischung 7 mitteilung)

/-- § 24 Abs 6 zweiter Fall (Vermeidung ernster Schäden durch den Bewirtschafter), Fassung bis 31. Dezember 2026:
spätestens am Vortag. Für Befischungen ab 2027 `none` (siehe `spaetestensAmTagSelbst`). -/
def spaetestensAmVortag (mitteilung befischung : Datum) : Option Wertung :=
  if Datum.lt befischung novelle2027 then abGeltung befischung (rueckwaertsRechtzeitig befischung 1 mitteilung) else none

/-- § 24 Abs 6 zweiter Fall in der Fassung LGBl. Nr. 133/2026 (Z 14.3), ab 1. Jänner 2027: ‚spätestens am selben Tag der
Notabfischung‘. Der Tag ist ein fester Termin, das Modell verschiebt ihn nicht. Der konsolidierte RIS-Text von § 24
(`LSB40032293`, abgerufen am 31. Dezember 2026) enthält den neu gefassten Satz nicht; maßgeblich ist die Kundmachung. -/
def spaetestensAmTagSelbst (mitteilung befischung : Datum) : Option Wertung :=
  if Datum.lt befischung novelle2027 then none else some (Wertung.ofBool (Datum.le mitteilung befischung))

/-- Am Tag der Notabfischung genügt ab 2027, was 2026 zu spät war. -/
theorem sbg_fisch_selber_tag :
    spaetestensAmTagSelbst ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ = some ja ∧
    spaetestensAmTagSelbst ⟨2027, 6, 8⟩ ⟨2027, 6, 7⟩ = some nein ∧
    spaetestensAmTagSelbst ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = none ∧
    spaetestensAmVortag ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = some nein ∧
    spaetestensAmVortag ⟨2027, 6, 1⟩ ⟨2027, 6, 7⟩ = none := by decide +kernel

theorem sbg_fisch_mitteilung_grenzen :
    eineWocheVoraus ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = some ja ∧ eineWocheVoraus ⟨2026, 6, 2⟩ ⟨2026, 6, 8⟩ = some nein ∧
    spaetestensAmVortag ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ = some nein := by decide +kernel

/-- Der Vortag, 7. Juni 2026, ist ein Sonntag: Bis Freitag ist es rechtzeitig, am Wochenende offen. -/
theorem vortag_wochenende :
    spaetestensAmVortag ⟨2026, 6, 5⟩ ⟨2026, 6, 8⟩ = some ja ∧
    spaetestensAmVortag ⟨2026, 6, 7⟩ ⟨2026, 6, 8⟩ = some offen := by decide +kernel

end AustrianLawLean.SbgFischG.Verbote
