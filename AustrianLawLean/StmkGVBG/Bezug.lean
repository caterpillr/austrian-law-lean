import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Auszahlung, Teilmonat, Übergenuss, Verjährung und Vorschuss

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
27. Dezember 2026.

**§ 20 GVBG (LST40027499, in Kraft seit 20. August 2002).** Abs 1: Monatsentgelt und Kinderzulage „am 15. jedes Monates
oder, wenn dieser Tag kein Arbeitstag ist, am vorhergehenden Arbeitstag“, spätestens am Ende des Dienstverhältnisses. Abs 2:
Sonderzahlungen am 15. März, 15. Juni, 15. September und 15. November; beim Ausscheiden vor Ablauf eines
Kalendervierteljahres „binnen einem Monat nach Beendigung“. Abs 3: Restbeträge „von weniger als 5 Cent zu vernachlässigen und
Restbeträge von 5 Cent und mehr auf volle 10 Cent aufzurunden“.

**§ 21c GVBG (LST40027504, in Kraft seit 20. August 2002).** Abs 1: Anspruch ab Dienstantritt. Abs 3: Bei einem vom
Dienstgeber verschuldeten vorzeitigen Austritt behält man die Ansprüche bis zum Ablauf der Vertragszeit oder Kündigung, unter
Einrechnung des Ersparten oder Erworbenen; „Für die ersten drei Monate dieses Zeitraumes hat die Einrechnung zu
unterbleiben.“ Abs 4: Für einen Teil des Monats „entfällt auf jeden Kalendertag ein Dreißigstel“.

**§ 21d GVBG (LST40027505, in Kraft seit 1. März 2015).** Abs 1: Übergenüsse, „soweit sie nicht im guten Glauben empfangen
worden sind, der Gemeinde zu ersetzen.“ Abs 2: Abzug nach schriftlicher Verständigung „unter Einhaltung einer einmonatigen
Frist“.

**§ 21e GVBG (LST40027506, in Kraft seit 11. November 2014).** Abs 1: Der Anspruch auf Leistungen verjährt, „wenn er nicht
innerhalb von drei Jahren geltend gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der
anspruchsbegründende Aufwand entstanden ist.“ Abs 2: Rückforderung zu Unrecht entrichteter Leistungen: drei Jahre ab
Entrichtung. **§ 41a GVBG (LST40027549, in Kraft seit 11. November 2014):** Für Ansprüche aus einer Verbesserung der Vorrückung wegen Zeiten vor dem 18. Geburtstag ist „der
Zeitraum ab 11. November 2014 nicht auf die dreijährige Verjährungsfrist“ anzurechnen.

**§ 32 GVBG (LST40027535, in Kraft seit 9. Oktober 1962).** Abs 1: unverzinslicher Vorschuss „bis zur Höhe des dreifachen
Monatsentgeltes“, „längstens binnen 30 Monaten zurückzuzahlen“; Abs 2: höher in besonderen Fällen; Abs 3: nicht bei
befristetem Dienstverhältnis oder auf Probe, Ausnahmen bewilligt der Gemeinderat.

**Geltungsbereich (§ 1, § 1b):** Gemeinden der Steiermark ohne Städte mit eigenem Statut; die genannten Bestimmungen für Ehegatten gelten sinngemäß für eingetragene Partnerschaften. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Tag der genannten Fassung `none`: §§ 20 und 21c ab 20. August 2002 (§ 43 Abs 11),
§ 21d ab 1. März 2015 (§ 43 Abs 15 Z 1), § 21e und § 41a ab 11. November 2014 (§ 43 Abs 15 Z 2). § 32 gilt in der Stammfassung.

## Lesarten

* **Arbeitstag (§ 20 Abs 1):** nicht Samstag, Sonntag oder gesetzlicher Feiertag. Ein Dienstplan mit anderen Arbeitstagen
  ist nicht berücksichtigt.
* **Binnen einem Monat (§ 20 Abs 2):** Fällt das Ende auf einen freien Tag, rückt es nach § 903 ABGB.
* **Verjährung (§ 21e):** Die Frist läuft ab dem Tag der Leistung; ihr Ende rückt nach § 903 ABGB. Überlappt sie die Zeit vom
  22. März bis 30. April 2020, ist eine sonst abgelaufene Frist `offen` (Fristenhemmung des 1. COVID-19-JuBG, nicht gerechnet).
  Behauptete Hemmung oder Unterbrechung ebenso.

## Befunde

* **Teilmonat nach Dreißigsteln (`stmk_dreissigstel`):** Ein ganzer Monat mit 28 oder 31 Tagen ergibt das volle Entgelt;
  27 Tage im Februar ergeben 27 Dreißigstel.

## Rechtsprechung

Abfragen (RIS, 27. 12. 2026, Rechtssätze der Justiz): ‚Stmk GVBG §20‘, ‚§21c‘, ‚§21d‘, ‚§21e‘, ‚§32‘: keine Treffer.

## Nicht modelliert

* § 20 Abs 1 (vorzeitige Auszahlung aus organisatorischen Gründen), § 21d Abs 2 Satz 2 und 3 (Raten), § 32 Abs 1 Satz 2 bis 5
  (Sicherstellung, Abstattung).
@nicht-modelliert 20001642/p21c/abs2: Wirksamwerden von Änderungen mit offenem Vorbehalt abweichender Festlegung.
@nicht-modelliert 20001642/p21c/abs5: Sinngemäße Anwendung der Abs 1 bis 4 auf die Kinderzulage (dieselben Rechnungen).
@nicht-modelliert 20001642/p21d/abs3: Stundung und Nachsicht stehen im Ermessen.
@nicht-modelliert 20001642/p21e/abs3: Keine Rückforderung des trotz Verjährung Geleisteten, ohne weitere Voraussetzung.
@nicht-modelliert 20001642/p32/abs4: Geldaushilfe bei unverschuldeter Notlage steht im Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21c, 21d, 21e, 32 GVBG (Steiermark) | `stmk_dreissigstel`, `stmk_auszahlungstag`

namespace AustrianLawLean.StmkGVBG.Bezug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassungen der §§ 20 und 21c gelten seit dem 20. August 2002. -/
def seit2002 : Datum := ⟨2002, 8, 20⟩

/-! ## Auszahlung (§ 20) -/

/-- § 20 Abs 1: Der Tag, an dem am `tag` fällige Bezüge auszuzahlen sind: der Tag selbst, wenn er Arbeitstag ist, sonst der
vorhergehende Arbeitstag (Samstag, Sonntag und Feiertage sind keine). -/
def arbeitstagBis (k : Fristende.Fristkalender) (tag : Datum) : AustrianLawLean.AVG.Fristen.Tag :=
  Fristende.rueckVerschiebeP (Fristende.Regel.art5.frei k false) AustrianLawLean.AVG.Fristen.maxVerschiebung tag.toTag

/-- § 20 Abs 1: Auszahlungstag des Monatsentgelts eines Monats. `none` vor August 2002.

@key 20001642/p20/abs1 -/
def auszahlungMonat (k : Fristende.Fristkalender) (jahr monat : Nat) : Option AustrianLawLean.AVG.Fristen.Tag :=
  if Datum.lt ⟨jahr, monat, 15⟩ seit2002 then none else some (arbeitstagBis k ⟨jahr, monat, 15⟩)

/-- § 20 Abs 2: Monat, an dessen 15. die Sonderzahlung eines Kalendervierteljahres auszuzahlen ist. Das vierte Vierteljahr
im November, nicht im Dezember. `none` ohne das Vierteljahr 1 bis 4.

@key 20001642/p20/abs2 -/
def sonderzahlungMonat (vierteljahr : Nat) : Option Nat :=
  match vierteljahr with
  | 1 => some 3
  | 2 => some 6
  | 3 => some 9
  | 4 => some 11
  | _ => none

/-- § 20 Abs 2: Auszahlungstag der Sonderzahlung.

@key 20001642/p20/abs2 -/
def auszahlungSonderzahlung (k : Fristende.Fristkalender) (jahr vierteljahr : Nat) : Option AustrianLawLean.AVG.Fristen.Tag :=
  (sonderzahlungMonat vierteljahr).bind fun m => auszahlungMonat k jahr m

/-- § 20 Abs 2 Satz 3: Ist die Sonderzahlung eines vor Quartalsende Ausgeschiedenen am `tag` noch rechtzeitig (binnen einem
Monat nach der Beendigung `ende`)? `none` vor dem 20. August 2002.

@key 20001642/p20/abs2 -/
def nachAusscheidenRechtzeitig (k : Fristende.Fristkalender) (ende tag : Datum) : Option Wertung :=
  if Datum.lt ende seit2002 then none
  else some (MaterielleFrist.inFrist k (Datum.plusMonate ende 1) tag)

/-- § 20 Abs 3: Kaufmännische Rundung eines Cent-Betrags auf volle 10 Cent.

@key 20001642/p20/abs3 -/
def aufZehnCent (cent : Nat) : Nat := (cent + 5) / 10 * 10

/-! ## Teilmonat und Austritt (§ 21c) -/

/-- § 21c Abs 4 mit § 20 Abs 3: Entgelt in Cent für `tage` Kalendertage eines Monats mit dem Monatsentgelt `monat`: bei allen
Tagen des Monats das volle Entgelt, sonst je Tag ein Dreißigstel, gerundet auf 10 Cent. `none` vor dem 20. August 2002.

@key 20001642/p21c/abs4 -/
def teilmonat (jahr monatNr : Nat) (monatCent tage : Nat) : Option Nat :=
  if Datum.lt ⟨jahr, monatNr, 1⟩ seit2002 then none
  else if Datum.tageImMonat jahr monatNr ≤ tage then some monatCent
  else some ((monatCent * tage + 150) / 300 * 10)

/-- § 21c Abs 3: Entgelt für den `n`-ten Monat (ab 1) nach einem vom Dienstgeber verschuldeten vorzeitigen Austritt: in den
ersten drei Monaten ungekürzt, danach unter Einrechnung des Ersparten oder Erworbenen.

@key 20001642/p21c/abs3 -/
def entgeltNachAustritt (austritt : Datum) (n monatCent erspartCent : Nat) : Option Nat :=
  if Datum.lt austritt seit2002 then none else some (if n ≤ 3 then monatCent else monatCent - erspartCent)

/-! ## Übergenuss (§ 21d) -/

/-- § 21d Abs 1: Ist ein Übergenuss zu ersetzen? Nein, soweit er im guten Glauben empfangen wurde. `none` vor dem
1. März 2015.

@key 20001642/p21d/abs1 -/
def ersatzpflichtig (stichtag : Datum) (guterGlaube : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2015, 3, 1⟩ then none else some (Wertung.nicht guterGlaube)

/-- § 21d Abs 2: Frühester Tag des Abzugs: ein Monat nach der schriftlichen Verständigung am `verstaendigt`.

@key 20001642/p21d/abs2 -/
def abzugAb (verstaendigt : Datum) : Option Datum :=
  if Datum.lt verstaendigt ⟨2015, 3, 1⟩ then none else some (Datum.plusMonate verstaendigt 1)

/-! ## Verjährung (§ 21e, § 41a) -/

/-- § 21e mit § 41a: Ist ein Anspruch auf eine Leistung, die am `leistung` erbracht wurde, am `tag` noch geltend zu machen
(drei Jahre)? `vorrueckung18` ist der Fall des § 41a (Vorrückung wegen Zeiten vor dem 18. Geburtstag): Der Zeitraum ab dem
11. November 2014 zählt nicht, das Modell gibt dann `offen` statt `nein`. Hemmung und die Fristenhemmung 2020 ebenso. `none`
vor dem 11. November 2014.

@key 20001642/p21e/abs1
@key 20001642/p41a -/
def anspruchNichtVerjaehrt (k : Fristende.Fristkalender) (leistung tag : Datum) (hemmung vorrueckung18 : Bool) :
    Option Wertung :=
  if Datum.lt leistung ⟨2014, 11, 11⟩ then none
  else
    let ende := Datum.plusJahre leistung 3
    let ueberlappt2020 := Datum.lt leistung ⟨2020, 5, 1⟩ && Datum.le ⟨2020, 3, 22⟩ ende
    some (MaterielleFrist.inFristMitHemmung k ende tag (hemmung || ueberlappt2020 || vorrueckung18))

/-- § 21e Abs 2: Ist das Recht auf Rückforderung einer am `entrichtet` entrichteten Leistung am `tag` noch nicht verjährt (drei
Jahre)? Behauptete Hemmung und die Fristenhemmung 2020 ergeben `offen`. `none` vor dem 11. November 2014.

@key 20001642/p21e/abs2 -/
def rueckforderungNichtVerjaehrt (k : Fristende.Fristkalender) (entrichtet tag : Datum) (hemmung : Bool) : Option Wertung :=
  if Datum.lt entrichtet ⟨2014, 11, 11⟩ then none
  else
    let ende := Datum.plusJahre entrichtet 3
    let ueberlappt2020 := Datum.lt entrichtet ⟨2020, 5, 1⟩ && Datum.le ⟨2020, 3, 22⟩ ende
    some (MaterielleFrist.inFristMitHemmung k ende tag (hemmung || ueberlappt2020))

/-! ## Beginn und Ende des Anspruchs (§ 21c Abs 1 und 3) -/

/-- § 21c Abs 1 und 3 Satz 1: Besteht am `tag` Anspruch auf Monatsentgelt: vom Tag des Dienstantritts bis zur Beendigung des
Dienstverhältnisses. `none` vor dem 20. August 2002.

@key 20001642/p21c/abs1
@key 20001642/p21c/abs3/satz1 -/
def anspruchAm (antritt beendigung tag : Datum) : Option Bool :=
  if Datum.lt tag seit2002 then none else some (Datum.le antritt tag && Datum.le tag beendigung)

/-! ## Unbare Zahlung (§ 20 Abs 4) -/

/-- § 20 Abs 4 Satz 1 und 3: Muss man für ein Konto sorgen? Nicht, wer für den vorübergehenden Bedarf aufgenommen ist. `none`
vor dem 20. August 2002.

@key 20001642/p20/abs4 -/
def kontoVorsorgePflicht (stichtag : Datum) (voruebergehenderBedarf : Bool) : Option Bool :=
  if Datum.lt stichtag seit2002 then none else some (!voruebergehenderBedarf)

/-! ## Vorschuss (§ 32) -/

/-- § 32 Abs 1 bis 3: Ist ein Vorschuss in Höhe `betrag` mit Rückzahlung in `monate` Monaten im Rahmen? Höchstens das
Dreifache des Monatsentgelts, bei besonders berücksichtigungswürdigen Fällen mehr; höchstens 30 Monate; nicht bei
befristetem oder Probeverhältnis ohne Gemeinderat. `ja` heißt nur: zulässig („kann“).

@key 20001642/p32/abs1
@key 20001642/p32/abs2
@key 20001642/p32/abs3 -/
def vorschussImRahmen (betrag monatsentgelt monate : Nat) (besonders : Wertung)
    (befristetOderProbe gemeinderat : Bool) : Wertung :=
  if 30 < monate || (befristetOderProbe && !gemeinderat) then .nein
  else if betrag ≤ 3 * monatsentgelt then .ja
  else besonders

/-! ## Grenzfälle und Sätze -/

/-- Teilmonat: 27 Tage im Februar 2027 sind 27 Dreißigstel, 28 Tage der volle Monat; 30 Tage im Jänner 2027 sind noch nicht
der volle Monat mit 31 Tagen, aber bereits dreißig Dreißigstel. -/
theorem stmk_dreissigstel :
    teilmonat 2027 2 300000 27 = some 270000 ∧
    teilmonat 2027 2 300000 28 = some 300000 ∧
    teilmonat 2027 1 300000 30 = some 300000 ∧
    teilmonat 2027 1 300000 31 = some 300000 ∧
    teilmonat 2027 1 300100 29 = some 290100 ∧
    teilmonat 2027 4 100000 1 = some 3330 ∧
    teilmonat 2002 7 100000 1 = none ∧
    teilmonat 2002 9 100000 1 = some 3330 := by decide +kernel

theorem stmk_rundung_und_austritt :
    aufZehnCent 104 = 100 ∧ aufZehnCent 105 = 110 ∧ aufZehnCent 0 = 0 ∧
    entgeltNachAustritt ⟨2027, 1, 1⟩ 1 200000 50000 = some 200000 ∧
    entgeltNachAustritt ⟨2027, 1, 1⟩ 3 200000 50000 = some 200000 ∧
    entgeltNachAustritt ⟨2027, 1, 1⟩ 4 200000 50000 = some 150000 ∧
    entgeltNachAustritt ⟨2027, 1, 1⟩ 4 200000 250000 = some 0 ∧
    entgeltNachAustritt ⟨2002, 8, 19⟩ 4 200000 50000 = none := by decide +kernel

/-- 15. Mai 2027 ist ein Samstag, der 14. Mai Arbeitstag; der 15. November 2027 ist ein Montag. Im August 2027 ist der 15.
Sonntag und Feiertag, ausgezahlt wird am Freitag, dem 13. -/
theorem stmk_auszahlungstag :
    auszahlungMonat Fristende.argKalender 2027 5 = some (Datum.toTag ⟨2027, 5, 14⟩) ∧
    auszahlungMonat Fristende.argKalender 2027 8 = some (Datum.toTag ⟨2027, 8, 13⟩) ∧
    auszahlungMonat Fristende.argKalender 2027 9 = some (Datum.toTag ⟨2027, 9, 15⟩) ∧
    auszahlungSonderzahlung Fristende.argKalender 2027 1 = some (Datum.toTag ⟨2027, 3, 15⟩) ∧
    auszahlungSonderzahlung Fristende.argKalender 2027 4 = some (Datum.toTag ⟨2027, 11, 15⟩) ∧
    auszahlungSonderzahlung Fristende.argKalender 2027 5 = none ∧
    auszahlungMonat Fristende.argKalender 2002 8 = none ∧
    sonderzahlungMonat 2 = some 6 ∧ sonderzahlungMonat 3 = some 9 := by decide +kernel

theorem stmk_verjaehrung_grenze :
    anspruchNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false false = some .ja ∧
    anspruchNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false false = some .nein ∧
    anspruchNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ true false = some .offen ∧
    anspruchNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false true = some .offen ∧
    anspruchNichtVerjaehrt Fristende.argKalender ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ false false = some .offen ∧
    anspruchNichtVerjaehrt Fristende.argKalender ⟨2014, 11, 10⟩ ⟨2015, 1, 1⟩ false false = none ∧
    ersatzpflichtig ⟨2027, 1, 1⟩ .ja = some .nein ∧ ersatzpflichtig ⟨2027, 1, 1⟩ .nein = some .ja ∧
    ersatzpflichtig ⟨2015, 2, 28⟩ .nein = none ∧
    abzugAb ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧ abzugAb ⟨2015, 2, 28⟩ = none := by decide +kernel

theorem stmk_vorschuss_grenze :
    vorschussImRahmen 900000 300000 30 .nein false false = .ja ∧
    vorschussImRahmen 900001 300000 30 .nein false false = .nein ∧
    vorschussImRahmen 900001 300000 30 .offen false false = .offen ∧
    vorschussImRahmen 900000 300000 31 .ja false false = .nein ∧
    vorschussImRahmen 100 300000 10 .ja true false = .nein ∧
    vorschussImRahmen 100 300000 10 .ja true true = .ja ∧
    nachAusscheidenRechtzeitig Fristende.argKalender ⟨2027, 3, 2⟩ ⟨2027, 4, 2⟩ = some .ja ∧
    nachAusscheidenRechtzeitig Fristende.argKalender ⟨2027, 3, 2⟩ ⟨2027, 4, 3⟩ = some .nein := by decide +kernel

theorem stmk_rueckforderung_und_anspruch :
    rueckforderungNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false = some .ja ∧
    rueckforderungNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false = some .nein ∧
    rueckforderungNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ true = some .offen ∧
    rueckforderungNichtVerjaehrt Fristende.argKalender ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ false = some .offen ∧
    rueckforderungNichtVerjaehrt Fristende.argKalender ⟨2014, 11, 10⟩ ⟨2015, 1, 1⟩ false = none ∧
    anspruchAm ⟨2027, 2, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 1, 31⟩ = some false ∧
    anspruchAm ⟨2027, 2, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 2, 1⟩ = some true ∧
    anspruchAm ⟨2027, 2, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = some true ∧
    anspruchAm ⟨2027, 2, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = some false ∧
    anspruchAm ⟨2002, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2002, 8, 19⟩ = none ∧
    kontoVorsorgePflicht ⟨2027, 1, 1⟩ false = some true ∧ kontoVorsorgePflicht ⟨2027, 1, 1⟩ true = some false ∧
    kontoVorsorgePflicht ⟨2002, 8, 19⟩ false = none := by decide +kernel

end AustrianLawLean.StmkGVBG.Bezug
