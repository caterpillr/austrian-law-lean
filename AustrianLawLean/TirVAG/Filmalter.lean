import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Pflichtschablone

/-!
# Tiroler Veranstaltungsgesetz 2003: Filmalter, verbotene Spiele, Verfall entfernter Automaten (§§ 19, 21, 26a)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 19 LTI40046712 (in Kraft seit 1. Jänner 2022), § 21 LTI40049213
(seit 6. Mai 2023), § 26a LTI40043256 (seit 1. Jänner 2020); abgerufen am 25. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 21 Abs 1: „Kindern und Jugendlichen ist der Besuch von Filmvorführungen ab jenem Alter zu gestatten, für das der Film entsprechend
der Filmdatenbank der Jugendmedienkommission beim Bundesministerium für Bildung, Wissenschaft und Forschung freigegeben ist. Liegt
keine Altersfreigabe vor, ist nur Personen der Besuch der Filmvorführung zu gestatten, die das 16. Lebensjahr vollendet haben.“ Die
Landesregierung kann durch Verordnung eine abweichende Altersfreigabe festsetzen.

§ 21 Abs 2: „Kinder dürfen in Begleitung eines Erziehungsberechtigten auch Filmvorführungen besuchen, für die eine um höchstens drei
Jahre höhere Altersstufe festgelegt worden ist. Dies gilt jedoch nur für Filmvorführungen mit einer Altersfreigabe bis einschließlich
zum vollendeten 14. Lebensjahr.“

§ 19 Abs 1 lit d verbietet „die erwerbsmäßige Veranstaltung von Geschicklichkeitsspielen, wenn eine vermögenswerte Leistung
ausgefolgt oder in Aussicht gestellt wird, sofern nicht nur um geringe Beträge gespielt wird.“ Abs 2 nimmt Warenausspielungen aus,
„wenn der Einsatz einen Euro nicht übersteigt“ und es sich um die genannten traditionellen Schaustellergeschäfte oder ähnliche
Spiele handelt.

§ 26a Abs 2 (Satzteil): „sich binnen eines Monats bei der Überwachungsbehörde zu melden. Meldet sich keine dieser Personen innerhalb
dieser Frist, so bewirkt dies den Verfall“.

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`, hier der Tag der Vorführung bzw. der Kundmachung) und gibt vor dem Inkrafttreten der
modellierten Fassung `none`. Die früheren Fassungen der §§ 19, 21 und 26a sind nicht gelesen.

## Rechtsprechung

Gesucht am 25. Dezember 2026 im RIS (Rechtssätze VwGH, Suchworte ‚Tiroler Veranstaltungsgesetz‘: 14 Treffer; LVwG, Suchworte ‚Tiroler Veranstaltungsgesetz 2003‘: 50 Treffer, nach
Normen gefiltert): zu § 19 Abs 1 lit d und Abs 2, § 21 und § 26a des geltenden Textes kein Treffer. VwGH 24. 4. 2007, 2004/05/0268,
ECLI:AT:VWGH:2007:2004050268.X01, betrifft die Beschlagnahme von Glücksspielautomaten vor § 26a und ist nicht angewandt.

## Annahmen und Lesarten

1. **Alter:** Das n-te Lebensjahr ist mit Beginn des n-ten Geburtstags vollendet (§§ 902 Abs 2, 903 ABGB,
   `Grundlagen.Datum.vollendetAmAnfang`).
2. **Um höchstens drei Jahre höhere Altersstufe:** Der Text sagt nicht, höher als was; beide Lesarten trägt er.
   (a) Höher als das Alter des Kindes: Das Kind hat das Lebensjahr (Stufe minus 3) vollendet.
   (b) Höher als die Altersstufe, der das Kind angehört (`besuchNachStufe`). Als Stufen setzt das Modell dabei 0, 6, 10, 12, 14 und
   16 an (`stufenFreigabe`); das Gesetz nennt sie nicht. Ein neunjähriges Kind gehört dann zur Stufe 6 und darf den Film ab 12 nicht
   besuchen.
   Wo (a) und (b) auseinandergehen, gibt `besuchErlaubt` `offen` (Satz `tirol_kino_lesarten_unterschied`); (b) erlaubt nie mehr als (a).
3. **Kinder:** Das Gesetz bestimmt den Begriff nicht. Ob die begleitete Person ein Kind ist, ist eine Eingabe (`kind`); ab 14
   vollendeten Jahren kommt es darauf nicht mehr an (Satz `ab_14_begleitung_egal`).
4. **Frist nach § 26a:** Sie beginnt mit dem Tag, den der Aufrufer angibt (Kundmachung; das Gesetz nennt keinen Beginn, **Lesart**).
   Ob sie verfahrensrechtlich ist, ist offen (`Grundlagen.Fristende.rechtzeitigAvgOderArt5`).
5. **COVID-19:** 2020 waren Fristen in Verwaltungsverfahren vom 22. März bis 30. April unterbrochen. Ob das die Frist des § 26a
   erfasst, ist nicht geprüft; das Modell gibt für Kundmachungen vom 21. Februar bis 30. April 2020 `offen` (endet der Monat an einem
   Samstag, verschiebt er sich in die Unterbrechung).

## Nicht modelliert

* § 19 Abs 1 lit a bis c, Abs 3; § 21 Abs 3 (Werbefilme), § 22 (Aushang), § 26a Abs 1, 3 bis 5 (Entfernung, Kosten, Herausgabe).
* Die Ankündigung und Kontrolle am Eingang; § 16 Abs 4 (Mindestalter) ist nur die Kehrseite des § 21.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 21, 26a Tiroler Veranstaltungsgesetz 2003 | `ab_14_begleitung_egal`, `ueber_14_keine_begleitung`, `tirol_begleitung_drei_jahre`, `tirol_kino_lesarten_unterschied`

namespace AustrianLawLean.TirVAG.Filmalter

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Grundlagen.Fristende
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung des § 21. -/
def fassung21 : Datum := { jahr := 2023, monat := 5, tag := 6 }

/-- Inkrafttreten der modellierten Fassung des § 19. -/
def fassung19 : Datum := { jahr := 2022, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 26a. -/
def fassung26a : Datum := { jahr := 2020, monat := 1, tag := 1 }

/-- § 21 Abs 1: die maßgebliche Stufe in Jahren. `datenbank` ist die Freigabe der Jugendmedienkommission (`none`: keine),
`verordnung` eine abweichende Festsetzung der Landesregierung. -/
def stufe (datenbank verordnung : Option Nat) : Nat :=
  match verordnung with
  | some n => n
  | none => datenbank.getD 16

/-- Angenommene Altersstufen für Lesart (b); im Gesetz nicht genannt. -/
def stufenFreigabe : List Nat := [0, 6, 10, 12, 14, 16]

/-- Die Stufe, der die Person am Tag angehört: die höchste Stufe aus `stufenFreigabe`, deren Lebensjahr vollendet ist. -/
def kindStufe (geburt tag : Datum) : Nat :=
  stufenFreigabe.foldl (fun s n => if Datum.vollendetAmAnfang geburt tag n then max s n else s) 0

/-- Lesart (b) zu § 21 Abs 2 Satz 1: Die Filmstufe liegt höchstens drei Jahre über der Stufe, der das Kind angehört. -/
def besuchNachStufe (n : Nat) (geburt tag : Datum) : Bool := decide (n ≤ kindStufe geburt tag + 3)

/-- Die Stufe wechselt am Geburtstag; drei Jahre darüber zählt noch mit. -/
example : (([0, 5, 6, 9, 10, 11, 12, 13, 14, 15, 16, 17].map fun alter =>
      kindStufe { jahr := 2027 - alter, monat := 6, tag := 15 } { jahr := 2027, monat := 6, tag := 15 })
      = [0, 0, 6, 6, 10, 10, 12, 12, 14, 14, 16, 16]) ∧
    besuchNachStufe 9 { jahr := 2018, monat := 6, tag := 15 } { jahr := 2027, monat := 6, tag := 15 } = true ∧
    besuchNachStufe 10 { jahr := 2018, monat := 6, tag := 15 } { jahr := 2027, monat := 6, tag := 15 } = false := by
  decide +kernel

/-- § 21 Abs 1 und 2: Darf die Person den Film besuchen? Ohne Begleitung zählt nur die Stufe; mit Begleitung eines
Erziehungsberechtigten darf ein Kind eine Stufe bis drei Jahre darüber besuchen, aber nur bei Stufen bis 14. Erlaubt die
Zählung vom Alter den Besuch, die Zählung von der Stufe des Kindes aber nicht, ist das Ergebnis für ein Kind `offen` (Annahme 2). -/
def besuchErlaubt (datenbank verordnung : Option Nat) (geburt tag : Datum) (kind : Wertung) (begleitet : Bool) : Option Wertung :=
  if Datum.le fassung21 tag then
    let n := stufe datenbank verordnung
    some (if Datum.vollendetAmAnfang geburt tag n then .ja
      else if begleitet && decide (n ≤ 14) && Datum.vollendetAmAnfang geburt tag (n - 3) then
        kind.und (if besuchNachStufe n geburt tag then .ja else .offen)
      else .nein)
  else none

/-- § 19 Abs 1 lit d und Abs 2: Ist ein erwerbsmäßiges Geschicklichkeitsspiel verboten? `einsatzCent` ist der Einsatz, `ware`, dass
es eine Warenausspielung ist, `schausteller`, dass es eines der genannten oder ein ähnliches Schaustellergeschäft ist. -/
def spielVerboten (stichtag : Datum) (erwerbsmaessig vermoegenswert : Bool) (geringeBetraege schausteller : Wertung)
    (ware : Bool) (einsatzCent : Nat) : Option Wertung :=
  if Datum.le fassung19 stichtag then
    some (if erwerbsmaessig && vermoegenswert then
      Wertung.und (Wertung.nicht geringeBetraege)
        (Wertung.nicht (if ware && decide (einsatzCent ≤ 100) then schausteller else .nein))
    else .nein)
  else none

/-- § 26a Abs 2: Meldet sich die Person am Tag `meldung` rechtzeitig, damit der Gegenstand nicht verfällt? Läuft der Monat in die
COVID-19-Fristenunterbrechung 2020 (22. März bis 30. April), ist die Antwort `offen` (Annahme 5). -/
def meldungRechtzeitig (kundmachung meldung : Datum) : Option Wertung :=
  if Datum.le fassung26a kundmachung && Datum.le kundmachung meldung then
    some (if Datum.le { jahr := 2020, monat := 2, tag := 21 } kundmachung && Datum.le kundmachung { jahr := 2020, monat := 4, tag := 30 }
      then .offen else rechtzeitigAvgOderArt5 (Datum.plusMonate kundmachung 1) meldung)
  else none

/-- Der Tag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Wer die Stufe erreicht hat, darf immer, ob begleitet oder nicht. -/
theorem alt_genug_immer (db vo : Option Nat) (geburt tag : Datum) (kind : Wertung) (b : Bool) (hd : Datum.le fassung21 tag = true)
    (h : Datum.vollendetAmAnfang geburt tag (stufe db vo) = true) : besuchErlaubt db vo geburt tag kind b = some .ja := by
  simp [besuchErlaubt, hd, h]

example : besuchErlaubt (some 12) none { jahr := 2015, monat := 6, tag := 15 } beispielTag .ja false = some .ja :=
  alt_genug_immer _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- § 21 Abs 2 Satz 2: Bei Stufen über 14 (auch beim ungeprüften Film) ändert die Begleitung nichts. -/
theorem ueber_14_keine_begleitung (db vo : Option Nat) (geburt tag : Datum) (kind : Wertung) (h : 14 < stufe db vo) :
    besuchErlaubt db vo geburt tag kind true = besuchErlaubt db vo geburt tag kind false := by
  have h' : ¬ stufe db vo ≤ 14 := by omega
  simp [besuchErlaubt, h']

example : besuchErlaubt none none { jahr := 2013, monat := 1, tag := 1 } beispielTag .ja true = some .nein := by
  rw [ueber_14_keine_begleitung _ _ _ _ _ (by decide)]; decide +kernel

/-- Wer das 14. Lebensjahr vollendet hat, darf jeden Film mit einer Stufe bis 14: Ob er als Kind gilt und ob er begleitet ist, ist
unerheblich. -/
theorem ab_14_begleitung_egal (db vo : Option Nat) (geburt tag : Datum) (kind : Wertung) (b : Bool) (hn : stufe db vo ≤ 14)
    (hd : Datum.le fassung21 tag = true) (h : Datum.vollendetAmAnfang geburt tag 14 = true) :
    besuchErlaubt db vo geburt tag kind b = some .ja :=
  alt_genug_immer _ _ _ _ _ _ hd (Pflichtschablone.le_trans (Datum.geburtstag_monoton geburt hn) h)

example : besuchErlaubt (some 12) none { jahr := 2013, monat := 6, tag := 15 } beispielTag .nein true = some .ja :=
  ab_14_begleitung_egal _ _ _ _ _ _ (by decide) (by decide +kernel) (by decide +kernel)

/-- § 21 Abs 2: Film ab 12. Begleitet ab dem 10. Geburtstag jedenfalls; mit neun Jahren offen (Lesarten), darunter nein; ohne
Begleitung erst ab dem 12. Geburtstag. Ob das Kind ein Kind ist, entscheidet der Aufrufer. -/
theorem tirol_begleitung_drei_jahre :
    besuchErlaubt (some 12) none { jahr := 2017, monat := 6, tag := 15 } beispielTag .ja true = some .ja ∧
    besuchErlaubt (some 12) none { jahr := 2017, monat := 6, tag := 16 } beispielTag .ja true = some .offen ∧
    besuchErlaubt (some 12) none { jahr := 2018, monat := 6, tag := 15 } beispielTag .ja true = some .offen ∧
    besuchErlaubt (some 12) none { jahr := 2018, monat := 6, tag := 16 } beispielTag .ja true = some .nein ∧
    besuchErlaubt (some 12) none { jahr := 2015, monat := 6, tag := 16 } beispielTag .ja false = some .nein ∧
    besuchErlaubt (some 12) none { jahr := 2015, monat := 6, tag := 15 } beispielTag .nein false = some .ja ∧
    besuchErlaubt (some 12) none { jahr := 2017, monat := 6, tag := 15 } beispielTag .offen true = some .offen ∧
    besuchErlaubt (some 12) none { jahr := 2018, monat := 6, tag := 15 } beispielTag .nein true = some .nein ∧
    besuchErlaubt (some 12) (some 16) { jahr := 2015, monat := 6, tag := 15 } beispielTag .ja true = some .nein ∧
    besuchErlaubt none none { jahr := 2011, monat := 6, tag := 15 } beispielTag .nein false = some .ja ∧
    besuchErlaubt none none { jahr := 2011, monat := 6, tag := 16 } beispielTag .ja true = some .nein ∧
    besuchErlaubt (some 14) none { jahr := 2015, monat := 6, tag := 15 } beispielTag .ja true = some .ja ∧
    besuchErlaubt (some 14) none { jahr := 2016, monat := 6, tag := 15 } beispielTag .ja true = some .offen ∧
    besuchErlaubt (some 14) none { jahr := 2016, monat := 6, tag := 16 } beispielTag .ja true = some .nein ∧
    besuchErlaubt (some 12) none { jahr := 2015, monat := 6, tag := 15 } { jahr := 2023, monat := 5, tag := 5 } .ja true = none := by
  decide +kernel

/-- § 21 Abs 2: Das begleitete neunjährige Kind beim Film ab 12 darf nach Lesart (a) hinein, nach (b) nicht; das Modell gibt `offen`.
Mit zehn Jahren stimmen die Lesarten überein. -/
theorem tirol_kino_lesarten_unterschied :
    Datum.vollendetAmAnfang { jahr := 2018, monat := 6, tag := 15 } beispielTag (12 - 3) = true ∧
    besuchNachStufe 12 { jahr := 2018, monat := 6, tag := 15 } beispielTag = false ∧
    besuchErlaubt (some 12) none { jahr := 2018, monat := 6, tag := 15 } beispielTag .ja true = some .offen ∧
    besuchNachStufe 12 { jahr := 2017, monat := 6, tag := 15 } beispielTag = true := by
  decide +kernel

/-- § 19: Ein Euro Einsatz schützt die Warenausspielung noch, 1,01 Euro nicht mehr; geringe Beträge sind nie verboten. -/
theorem warenausspielung_grenze :
    spielVerboten beispielTag true true .nein .ja true 100 = some .nein ∧
    spielVerboten beispielTag true true .nein .ja true 101 = some .ja ∧
    spielVerboten beispielTag true true .nein .ja false 100 = some .ja ∧
    spielVerboten beispielTag true true .nein .nein true 100 = some .ja ∧
    spielVerboten beispielTag true true .ja .nein false 5000 = some .nein ∧
    spielVerboten beispielTag true true .offen .nein false 5000 = some .offen ∧
    spielVerboten beispielTag false true .nein .nein false 5000 = some .nein ∧
    spielVerboten beispielTag true false .nein .nein false 5000 = some .nein ∧
    spielVerboten { jahr := 2021, monat := 12, tag := 31 } true true .nein .nein false 5000 = none := by
  decide +kernel

/-- § 26a Abs 2: Kundgemacht am 15. Mai 2027, endet der Monat am 15. Juni (Dienstag). -/
theorem tirol_meldefrist_grenzen :
    meldungRechtzeitig { jahr := 2027, monat := 5, tag := 15 } beispielTag = some .ja ∧
    meldungRechtzeitig { jahr := 2027, monat := 5, tag := 15 } { jahr := 2027, monat := 6, tag := 16 } = some .nein ∧
    meldungRechtzeitig { jahr := 2027, monat := 5, tag := 15 } { jahr := 1999, monat := 6, tag := 1 } = none ∧
    meldungRechtzeitig { jahr := 2019, monat := 12, tag := 31 } { jahr := 2020, monat := 1, tag := 2 } = none ∧
    meldungRechtzeitig { jahr := 2020, monat := 2, tag := 20 } { jahr := 2020, monat := 4, tag := 15 } = some .nein ∧
    meldungRechtzeitig { jahr := 2020, monat := 2, tag := 21 } { jahr := 2020, monat := 4, tag := 15 } = some .offen ∧
    meldungRechtzeitig { jahr := 2020, monat := 4, tag := 30 } { jahr := 2020, monat := 7, tag := 1 } = some .offen ∧
    meldungRechtzeitig { jahr := 2020, monat := 5, tag := 1 } { jahr := 2020, monat := 7, tag := 1 } = some .nein := by
  decide +kernel

end AustrianLawLean.TirVAG.Filmalter
