import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.PG1965.Hinterbliebene

/-!
# Bundesbahn-Pensionsgesetz (BB-PG): Witwen- und Witwerversorgung

Gesetzesnummer `20001457`, Fassung vom 27. Dezember 2026, RIS, CC BY 4.0. Dokumentnummern (NOR): § 1b `NOR40229510`,
§ 13 `NOR40020574`, § 14 `NOR40229512` (ab 2021-01-01), § 14b `NOR40104575`, § 14c `NOR40137733`, § 14d
`NOR40058615`, § 14e `NOR40031431`, § 15 `NOR40229513`, § 66 `NOR40239109`, § 70 `NOR40058627`. Frühere Fassung von
§ 14: `NOR40080721` (2006) und `NOR40172013` (2020).

## Zitate

* **§ 13 Abs 1 BB-PG:** „Dem überlebenden Ehegatten eines Beamten gebührt ein monatlicher Versorgungsgenuss, wenn der Beamte am Sterbetag Anspruch auf Ruhegenuss gehabt hat oder im Fall der mit Ablauf dieses Tages erfolgten Versetzung in den Ruhestand gehabt hätte.“
* **§ 13 Abs 2 BB-PG:** „Der überlebende Ehegatte hat keinen Anspruch auf Versorgungsgenuss, wenn er am Sterbetag des Beamten das 35. Lebensjahr noch nicht vollendet hat. Dies gilt nicht, wenn a) der Beamte an den Folgen eines Dienstunfalls oder einer Berufskrankheit gestorben ist, b) die Ehe mindestens zehn Jahre gedauert hat, c) aus der Ehe ein Kind hervorgegangen ist oder hervorgeht, d) durch die Eheschließung ein Kind legitimiert worden ist oder e) am Sterbetag des Beamten dem Haushalt des überlebenden Ehegatten ein anderes als in lit. c oder d genanntes Kind des verstorbenen Beamten angehört, das Anspruch auf Waisenversorgungsgenuss hat.“
* **§ 13 Abs 3 BB-PG:** „Der überlebende Ehegatte hat ferner keinen Anspruch auf Versorgungsgenuss, wenn die Ehe erst während des Ruhestandes des Beamten geschlossen worden ist. Dies gilt nicht, wenn a) die Ehe mindestens drei Jahre gedauert und der Altersunterschied der Ehegatten nicht mehr als 20 Jahre betragen hat oder die Ehe mindestens fünf Jahre gedauert und der Altersunterschied der Ehegatten nicht mehr als 25 Jahre betragen hat oder die Ehe mindestens zehn Jahre gedauert und der Altersunterschied der Ehegatten mehr als 25 Jahre betragen hat,“
* **§ 13 Abs 5 BB-PG:** „Der überlebende Ehegatte, der den Tod des Beamten durch eine oder mehrere mit Vorsatz begangene strafbare Handlungen herbeigeführt hat und deshalb zu einer Freiheitsstrafe verurteilt wurde, hat ab Rechtskraft des Urteiles keinen Anspruch auf Versorgungsgenuss.“
* **§ 14 Abs 2 BB-PG:** „Zur Ermittlung des Prozentsatzes wird vorerst der Anteil der Berechnungsgrundlage des überlebenden Ehegatten oder der überlebenden Ehegattin in Prozent an der Berechnungsgrundlage des verstorbenen Beamten oder der verstorbenen Beamtin errechnet. Bei einem Anteil von 100% beträgt der Prozentsatz 40. Er erhöht oder vermindert sich für jeden Prozentpunkt des Anteils, der 100 unterschreitet oder übersteigt, um 0,3. Er ist jedoch nach oben hin mit 60 und nach unten hin mit Null begrenzt. Teile von Prozentpunkten des Anteils sind verhältnismäßig zu berücksichtigen.“
* **§ 14b Abs 1 BB-PG:** „Erreicht die Summe aus Versorgungsbezug und sonstigem Einkommen (§ 14 Abs. 4) des überlebenden Ehegatten oder der überlebenden Ehegattin nicht den Betrag von 1 671,20 €, so ist, solange diese Voraussetzung zutrifft, der Versorgungsbezug soweit zu erhöhen, dass die Summe den genannten Betrag erreicht. Der Prozentsatz des so ermittelten Versorgungsbezuges darf jedoch 60 nicht überschreiten.“
* **§ 14c Abs 1 BB-PG:** „Überschreitet in einem Kalendermonat die Summe aus Versorgungsbezug und sonstigem Einkommen (§ 14 Abs. 4) des überlebenden Ehegatten oder der überlebenden Ehegattin das Zweifache der für das Jahr 2012 geltenden monatlichen Höchstbeitragsgrundlage nach § 45 ASVG, so ist – solange diese Voraussetzung zutrifft – der Versorgungsbezug so weit zu vermindern, dass dieser Betrag nicht überschritten wird.“
* **§ 14d Abs 2 BB-PG:** „Kommt der Anspruchsberechtigte dieser Aufforderung innerhalb von zwei Monaten nicht nach, so hat die Pensionsbehörde den den Hundertsatz nach § 14 Abs. 2 überschreitenden Teil des Versorgungsbezuges ab dem nächstfolgenden Monatsersten zurückzubehalten.“
* **§ 14e Abs 1 BB-PG:** „Die Vorschüsse dürfen einen mit dem Hundertsatz 40 bemessenen Versorgungsbezug und die dazu gebührende Sonderzahlung nicht überschreiten.“
* **§ 15 Abs 1 BB-PG:** „so gebührt ihr auf die Dauer der Schwangerschaft ein monatlicher Übergangsbeitrag in der Höhe des Witwenversorgungsbezuges, auf den sie Anspruch hätte, wenn sie nach § 13 Abs. 2 oder 3 vom Anspruch auf Witwenversorgungsgenuss nicht ausgeschlossen wäre.“
* **§ 70 Abs 2 BB-PG:** „Der Witwen- und Witwerversorgungsbezug ergibt sich aus der Anwendung des nach § 14 Abs. 2 maßgebenden Prozentsatzes auf die Gesamtpension nach § 66 Abs. 5,“

Eingetragene Partnerinnen und Partner: §§ 13 bis 15 gelten nach § 1b sinngemäß. Zum Kreis der Beamten siehe
`AustrianLawLean.BBPG.Ruhegenuss`.

## Geltungsbeginn

Die Funktionen mit dem Sterbetag entscheiden nach dem Tag des Todes (**Lesart**: Für die Bemessung gilt das Recht am
Sterbetag). Der Prozentsatz des § 14 Abs 2 zählt seit 1. Jänner 2021 Teile von Prozentpunkten mit. Die Fassungen von 2006
und 2020 zählten nur volle Prozentpunkte; `prozentsatz` rechnet Todesfälle von 2006 bis 2020 so und gibt vor 2006 `none`.
§ 14 Abs 3 und 4 in der Fassung BGBl. I Nr. 129/2006 gelten für Todesfälle ab 2006 (§ 60 Abs 10). §§ 13, 14e und 15 sind seit 2000
bzw. 2020 unverändert gelesen; `anspruch` gibt vor 2006 `offen`.

**Lesarten:** Teile von Prozentpunkten werden auf Hundertstelprozent kaufmännisch gerundet; der Altersunterschied zählt
auf den Tag.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "BB-PG §13"`, `§14` (Justiz, Vwgh und Vfgh): keine Rechtssätze. Die
Rechtsprechung zum gleichlautenden § 15 PG 1965 betrifft das Einkommen und ist nicht übertragen.

## Befunde

* **Ab 2021 zählen auch halbe Prozentpunkte** (`alt_und_neu_beispiel`): Bei einem Anteil von 100,5 % ergibt die frühere
  Fassung 40 %, die heutige 39,85 %.
* **Die Untergrenze des § 14b endet bei 60 % der Bemessung** (`witwenerhoehung_hoechstens`): Die Erhöhung füllt das Einkommen
  nicht in jedem Fall bis zum Grenzbetrag auf.

## Nicht modelliert

* Das Einkommen nach § 14 Abs 3 bis 5 (Berechnungsgrundlagen sind Eingaben) und wann die Verminderung auf Krankheit oder
  Arbeitslosigkeit zurückgeht oder die Erwerbstätigkeit eingeschränkt war (Eingabe).
* § 31 (Ruhen der Geldleistungen während einer Strafhaft von mehr als einem Monat).
* § 14a (Versicherungsträger), § 14b Abs 2 und 3 (Beginn und Antrag der Erhöhung), § 14c Abs 2 und 3 (Beginn, Reihenfolge
  bei mehreren Bezügen), § 14d Abs 1 (Aufforderung), § 15 Abs 2.
* Die jährliche Anpassung des Grenzbetrags des § 14b und die Höchstbeitragsgrundlage 2012: beide sind Eingaben.
* § 65a Abs 2 (Todesfälle von Juni bis November 2004).
* Die jährliche Anpassung der Bezüge (§ 37) und das Wiederaufleben (§ 20 Abs 5) bei `anspruch`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 15, 70 Abs 2 BB-PG | `alt_und_neu_beispiel`, `witwenerhoehung_hoechstens`, `verminderung_haelt_grenze`

namespace AustrianLawLean.BBPG.Witwen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.PG1965.Hinterbliebene (witwensatz)

/-- Hat die Ehe vom Tag `heirat` bis zum Sterbetag mindestens `n` Jahre gedauert? `ja`, wenn der Sterbetag den `n`-ten
Jahrestag erreicht; `offen`, wenn er der Tag davor ist (ob der Tag der Eheschließung voll zählt, sagt der Text nicht);
sonst `nein`. -/
def eheDauerte (heirat sterbetag : Datum) (n : Nat) : Wertung :=
  if le (plusJahre heirat n) sterbetag then .ja
  else if le (plusJahre heirat n) (folgetag sterbetag) then .offen
  else .nein

/-- Altersunterschied nicht mehr als `n` Jahre (aus den Geburtstagen beider). -/
def altersunterschiedHoechstens (a b : Datum) (n : Nat) : Bool :=
  le b (plusJahre a n) && le a (plusJahre b n)

/-- Sachverhalt für § 13. `fruehereEheMonate`: der Beamte hatte sich mit demselben Ehegatten wieder verehelicht (§ 13 Abs 4);
die vollen Monate der früheren Ehezeiten zusammen (`none`: keine frühere Ehe). -/
structure Fall where
  sterbetag : Datum
  geburtUeberlebend : Datum
  geburtBeamter : Datum
  heirat : Datum
  ruhegenussAnspruch : Bool
  /-- Tod an den Folgen eines Dienstunfalls oder einer Berufskrankheit. -/
  dienstunfallTod : Bool
  kindAusEhe : Bool
  kindLegitimiert : Bool
  /-- Anderes Kind des Beamten im Haushalt, das Anspruch auf Waisenversorgung hat. -/
  kindImHaushalt : Bool
  eheImRuhestand : Bool
  wiederImDienststand : Bool
  fruehereEheMonate : Option Nat
  /-- Tag der Rechtskraft einer Verurteilung nach § 13 Abs 5, falls es eine gibt. -/
  toetungsurteil : Option Datum
  /-- Tag, an dem der Anspruch nach § 20 Abs 1 oder 2 erloschen ist (Verzicht, Ablösung, Wiederverehelichung). Ein
  Wiederaufleben nach § 20 Abs 5 rechnet `anspruch` nicht. -/
  erloschenAm : Option Datum

/-- Dauer der Ehe mit Zusammenrechnung (§ 13 Abs 4): `ja`, wenn die vollen Monate der letzten Ehe und der früheren zusammen
`n` Jahre ergeben; `nein`, wenn auch angebrochene Monate (weniger als einer je Ehe) nicht reichen; dazwischen `offen`, weil die
Zählweise der Summe nicht genannt ist. -/
def dauer (f : Fall) (n : Nat) : Wertung :=
  match eheDauerte f.heirat f.sterbetag n with
  | .ja => .ja
  | w =>
    match f.fruehereEheMonate with
    | none => w
    | some m =>
      if 12 * n ≤ m || le (plusMonate f.heirat (12 * n - m)) f.sterbetag then .ja
      else if lt f.sterbetag (plusMonate f.heirat (12 * n - m - 1)) then .nein
      else .offen

/-- § 13 Abs 2: Alter von 35 Jahren am Sterbetag oder eine Ausnahme der lit a bis e. -/
def alterAusreichend (f : Fall) : Wertung :=
  oder (ofBool (vollendetAmAnfang f.geburtUeberlebend f.sterbetag 35 || f.dienstunfallTod || f.kindAusEhe
    || f.kindLegitimiert || f.kindImHaushalt)) (dauer f 10)

/-- § 13 Abs 3 lit a: die drei Paare aus Ehedauer und Altersunterschied. -/
def dauerUndAlter (f : Fall) : Wertung :=
  oder (und (dauer f 3) (ofBool (altersunterschiedHoechstens f.geburtBeamter f.geburtUeberlebend 20)))
    (oder (und (dauer f 5) (ofBool (altersunterschiedHoechstens f.geburtBeamter f.geburtUeberlebend 25)))
      (und (dauer f 10) (ofBool (!altersunterschiedHoechstens f.geburtBeamter f.geburtUeberlebend 25))))

/-- § 13 Abs 3: Eine im Ruhestand geschlossene Ehe braucht eine Ausnahme. -/
def ruhestandseheZulaesst (f : Fall) : Wertung :=
  oder (ofBool (!f.eheImRuhestand || f.wiederImDienststand || f.kindAusEhe || f.kindLegitimiert || f.kindImHaushalt))
    (dauerUndAlter f)

/-- § 13 mit § 20 Abs 1 und 2: Besteht am Tag `tag` Anspruch auf Witwen- oder Witwerversorgungsgenuss? Vor dem Sterbetag
nein. -/
def anspruch (f : Fall) (tag : Datum) : Wertung :=
  if lt tag f.sterbetag then .nein
  else if lt f.sterbetag ⟨2006, 1, 1⟩ then .offen
  else
    und (ofBool (f.ruhegenussAnspruch
        && !(match f.toetungsurteil with | some r => le r tag | none => false)
        && !(match f.erloschenAm with | some r => le r tag | none => false)))
      (und (alterAusreichend f) (ruhestandseheZulaesst f))

/-- § 14 Abs 2 in der Fassung von 2006 bis 2020: nur volle Prozentpunkte des Anteils, um die er von 100 abweicht. Ergebnis
in Hundertstelprozent; `ue` und `v` sind die Berechnungsgrundlagen. -/
def witwensatzAlt (ue v : Nat) : Nat :=
  if v = 0 then 0
  else if v ≤ ue then 4000 - 30 * ((100 * ue - 100 * v) / v)
  else min 6000 (4000 + 30 * ((100 * v - 100 * ue) / v))

/-- § 14 Abs 2: Prozentsatz in Hundertstelprozent nach der am Sterbetag geltenden Fassung; `none` vor 2006 und wenn der
Verstorbene keine Berechnungsgrundlage hat (dann ist ein Anteil nicht bildbar). -/
def prozentsatz (sterbetag : Datum) (ue v : Nat) : Option Nat :=
  if v = 0 then none
  else if lt sterbetag ⟨2006, 1, 1⟩ then none
  else if lt sterbetag ⟨2021, 1, 1⟩ then some (witwensatzAlt ue v)
  else some (witwensatz ue v)

/-- § 14 Abs 3 Satz 2: Die Berechnungsgrundlage des Verstorbenen aus vier Jahren tritt an die Stelle der aus zwei Jahren,
wenn das günstiger ist und `grund` vorliegt: Die Verminderung geht auf Krankheit oder Arbeitslosigkeit zurück, oder die
Erwerbstätigkeit war wegen Krankheit, Behinderung oder Schwäche eingeschränkt. Ist aus zwei Jahren kein Anteil bildbar,
zählt mit `grund` die Grundlage aus vier Jahren. -/
def prozentsatzMitVierJahren (sterbetag : Datum) (ue zwei vier : Nat) (grund : Bool) : Option Nat :=
  match prozentsatz sterbetag ue zwei, prozentsatz sterbetag ue vier with
  | some a, some b => some (if grund then max a b else a)
  | none, some b => if grund then some b else none
  | a, none => a

/-- § 14 Abs 3 Satz 2: Die vier Jahre schaden nie. -/
theorem vier_jahre_nie_weniger (t : Datum) (ue zwei vier a b : Nat) (g : Bool)
    (ha : prozentsatz t ue zwei = some a) (hb : prozentsatzMitVierJahren t ue zwei vier g = some b) : a ≤ b := by
  unfold prozentsatzMitVierJahren at hb
  rw [ha] at hb
  cases h : prozentsatz t ue vier with
  | none => rw [h] at hb; simp at hb; omega
  | some c =>
    rw [h] at hb
    cases g <;> simp at hb <;> omega

/-- Der Unterschied der Fassungen an einem Beispiel: Anteil 100,5 %. -/
theorem alt_und_neu_beispiel :
    prozentsatz ⟨2020, 12, 31⟩ 201000 200000 = some 4000 ∧ prozentsatz ⟨2021, 1, 1⟩ 201000 200000 = some 3985 ∧
    prozentsatz ⟨2005, 12, 31⟩ 201000 200000 = none ∧ prozentsatz ⟨2026, 1, 1⟩ 0 0 = none := by decide

/-- Versorgungsgenuss in Cent: Prozentsatz (Hundertstelprozent) der Bemessung. Die Bemessung ist der Ruhegenuss (§ 14
Abs 1) oder, bei Parallelrechnung, die Gesamtpension (§ 70 Abs 2). Kaufmännisch auf den Cent gerundet (**Lesart**). -/
def genuss (bemessung satz : Nat) : Nat := AustrianLawLean.GehG.Bezuege.rundeKaufm (bemessung * satz) 10000

/-- § 14b gilt in der heutigen Fassung seit 1. November 2008 (§ 62 Abs 20). -/
def erhoehungGiltAb : Datum := ⟨2008, 11, 1⟩

/-- § 14c Abs 1 gilt in der heutigen Fassung seit 1. Jänner 2013 (§ 62 Abs 27). -/
def verminderungGiltAb : Datum := ⟨2013, 1, 1⟩

/-- § 14b Abs 1: Erhöhter Versorgungsbezug am Tag `stichtag`. `grenzbetrag` ist der im Jahr geltende Betrag (1 671,20 €,
danach angepasst). Höchstens 60 % der Bemessung; nie weniger als der unerhöhte Bezug. `none` vor `erhoehungGiltAb`. -/
def erhoeht (stichtag : Datum) (bezug sonstiges grenzbetrag bemessung : Nat) : Option Nat :=
  if lt stichtag erhoehungGiltAb then none
  else some (if bezug + sonstiges < grenzbetrag then max bezug (min (grenzbetrag - sonstiges) (genuss bemessung 6000))
    else bezug)

/-- § 14b Abs 1 Satz 2: Der erhöhte Bezug übersteigt 60 % der Bemessung nie, wenn der unerhöhte sie nicht übersteigt. -/
theorem witwenerhoehung_hoechstens (t : Datum) (b s g bem x : Nat) (h : b ≤ genuss bem 6000) (hx : erhoeht t b s g bem = some x) :
    x ≤ genuss bem 6000 := by
  unfold erhoeht at hx
  split at hx
  · simp at hx
  · injection hx with hx
    split at hx <;> omega

/-- § 14c Abs 1: Verminderter Versorgungsbezug am Tag `stichtag`; `doppelteHbgl` ist das Zweifache der monatlichen
Höchstbeitragsgrundlage des Jahres 2012. `none` vor `verminderungGiltAb`. -/
def vermindert (stichtag : Datum) (bezug sonstiges doppelteHbgl : Nat) : Option Nat :=
  if lt stichtag verminderungGiltAb then none
  else some (if doppelteHbgl < bezug + sonstiges then doppelteHbgl - sonstiges else bezug)

/-- § 14c Abs 1: Nach der Verminderung wird die Grenze nicht überschritten, solange das sonstige Einkommen allein sie
nicht übersteigt; sonst ist der Bezug null. -/
theorem verminderung_haelt_grenze (t : Datum) (b s g x : Nat) (hx : vermindert t b s g = some x) :
    (s ≤ g → x + s ≤ g) ∧ (g < s → 0 < b → x = 0) := by
  unfold vermindert at hx
  split at hx
  · simp at hx
  · injection hx with hx
    constructor
    · intro h; split at hx <;> omega
    · intro h _; split at hx <;> omega

/-- § 14d Abs 2: Kommt die Meldung nicht binnen zwei Monaten, wird der Teil über dem Prozentsatz nach § 14 Abs 2
zurückbehalten. Ausgezahlt wird dann höchstens `genuss bemessung satz`. -/
def ausgezahltOhneMeldung (bezug bemessung satz : Nat) (gemeldet : Bool) : Nat :=
  if gemeldet then bezug else min bezug (genuss bemessung satz)

/-- § 14d Abs 3: Nachzuzahlen ist höchstens für drei Jahre (36 Monate). -/
def nachzuzahlendeMonate (zurueckbehalten : Nat) : Nat := min zurueckbehalten 36

/-- § 14e Abs 1: Höchstbetrag des Vorschusses (ohne Sonderzahlung). -/
def vorschussHoechstens (bemessung : Nat) : Nat := genuss bemessung 4000

/-- Ergebnis eines einmaligen oder befristeten Anspruchs: Betrag in Cent, kein Anspruch, oder offen (eine Wertung ist
nicht entschieden). -/
inductive Ergebnis where
  | betrag (cent : Nat)
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Übergangsbeitrag für die schwangere Witwe, die nach § 13 Abs 2 oder 3 keinen Anspruch hat, in der Höhe
des Versorgungsbezugs, den sie sonst hätte. Ist eine Beamtin gestorben, muss sie nach § 144 ABGB anderer Elternteil sein
(der Relativsatz „die … anderer Elternteil ist“ bezieht sich auf die Beamtin). `bedingungen` ist der Anspruch nach § 13
Abs 2 und 3 (`und alterAusreichend ruhestandseheZulaesst`), ausgewertet ohne das erwartete Kind (**Lesart**: Sonst schlösse
das „hervorgeht“ des § 13 Abs 2 lit c den Übergangsbeitrag aus). § 13 Abs 1 und 5 sind Voraussetzungen, die hier nicht
geprüft werden. -/
def uebergangsbeitrag (schwanger verstorbeneBeamtin andererElternteil : Bool) (bedingungen : Wertung)
    (bezugOhneAusschluss : Nat) : Ergebnis :=
  if !(schwanger && (!verstorbeneBeamtin || andererElternteil)) then .keiner
  else match bedingungen with
    | .nein => .betrag bezugOhneAusschluss
    | .ja => .keiner
    | .offen => .offen

/-- § 15 Abs 3: Worauf der Übergangsbeitrag angerechnet wird. -/
inductive Anrechnung where
  | witwenversorgungsbezug
  | abfertigung
  deriving DecidableEq, Repr

def anrechnungAuf (kindNachgeboren : Bool) : Anrechnung :=
  if kindNachgeboren then .witwenversorgungsbezug else .abfertigung

/-- Beispielfall: 30 Jahre, seit zwei Jahren verheiratet, kein Kind. -/
def musterfall : Fall :=
  { sterbetag := ⟨2026, 6, 1⟩, geburtUeberlebend := ⟨1996, 3, 1⟩, geburtBeamter := ⟨1990, 3, 1⟩, heirat := ⟨2024, 5, 1⟩,
    ruhegenussAnspruch := true, dienstunfallTod := false, kindAusEhe := false, kindLegitimiert := false,
    kindImHaushalt := false, eheImRuhestand := false, wiederImDienststand := false, fruehereEheMonate := none,
    toetungsurteil := none, erloschenAm := none }

/-- § 13 Abs 4: ein Monat Ehe und 110 frühere Monate reichen für zehn Jahre nicht. -/
example : dauer { musterfall with heirat := ⟨2026, 5, 1⟩, fruehereEheMonate := some 110 } 10 = .nein := by decide

/-- § 13 Abs 2: Grenzen am 35. Geburtstag und am zehnten Jahrestag; mit Kind, Dienstunfall und früherer Ehe. -/
theorem witwen_anspruch_beispiele :
    anspruch musterfall ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { musterfall with geburtUeberlebend := ⟨1991, 6, 1⟩ } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { musterfall with geburtUeberlebend := ⟨1991, 6, 2⟩ } ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { musterfall with kindAusEhe := true } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { musterfall with dienstunfallTod := true } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { musterfall with heirat := ⟨2016, 6, 1⟩ } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { musterfall with heirat := ⟨2016, 6, 2⟩ } ⟨2026, 7, 1⟩ = .offen ∧
    anspruch { musterfall with heirat := ⟨2016, 6, 3⟩ } ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { musterfall with fruehereEheMonate := some 95 } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { musterfall with fruehereEheMonate := some 94 } ⟨2026, 7, 1⟩ = .offen ∧
    anspruch { musterfall with fruehereEheMonate := some 93 } ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { musterfall with kindAusEhe := true } ⟨2026, 5, 31⟩ = .nein ∧
    anspruch { musterfall with kindAusEhe := true, erloschenAm := some ⟨2026, 7, 1⟩ } ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { musterfall with kindAusEhe := true, erloschenAm := some ⟨2026, 7, 2⟩ } ⟨2026, 7, 1⟩ = .ja ∧
    prozentsatzMitVierJahren ⟨2026, 1, 1⟩ 100000 0 100000 true = some 4000 ∧
    prozentsatzMitVierJahren ⟨2026, 1, 1⟩ 100000 0 100000 false = none := by decide

/-- § 13 Abs 3: Ehe im Ruhestand, und Abs 5: Ausschluss ab Rechtskraft des Urteils. -/
theorem ruhestandsehe_beispiele :
    let alt : Fall := { musterfall with geburtUeberlebend := ⟨1970, 1, 1⟩, geburtBeamter := ⟨1950, 1, 1⟩,
                                        eheImRuhestand := true, heirat := ⟨2023, 6, 1⟩ }
    anspruch alt ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { alt with geburtUeberlebend := ⟨1970, 1, 2⟩ } ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { alt with geburtUeberlebend := ⟨1976, 1, 1⟩, heirat := ⟨2016, 6, 1⟩ } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { alt with geburtUeberlebend := ⟨1976, 1, 1⟩, heirat := ⟨2018, 6, 1⟩ } ⟨2026, 7, 1⟩ = .nein ∧
    anspruch { alt with wiederImDienststand := true, heirat := ⟨2025, 6, 1⟩ } ⟨2026, 7, 1⟩ = .ja ∧
    anspruch { alt with toetungsurteil := some ⟨2026, 8, 1⟩ } ⟨2026, 7, 31⟩ = .ja ∧
    anspruch { alt with toetungsurteil := some ⟨2026, 8, 1⟩ } ⟨2026, 8, 1⟩ = .nein := by decide

/-- Beispiele zu §§ 14b bis 15: Beträge in Cent. -/
theorem betraege_beispiele :
    erhoeht ⟨2026, 1, 1⟩ 80000 50000 167120 200000 = some 117120 ∧ erhoeht ⟨2026, 1, 1⟩ 80000 0 167120 200000 = some 120000 ∧
    erhoeht ⟨2026, 1, 1⟩ 80000 90000 167120 200000 = some 80000 ∧ erhoeht ⟨2008, 10, 31⟩ 80000 0 167120 200000 = none ∧
    vermindert ⟨2012, 12, 31⟩ 200000 700000 846000 = none ∧ vermindert ⟨2013, 1, 1⟩ 200000 700000 846000 = some 146000 ∧
    vermindert ⟨2026, 1, 1⟩ 200000 600000 846000 = some 200000 ∧ ausgezahltOhneMeldung 120000 200000 4000 false = 80000 ∧
    ausgezahltOhneMeldung 120000 200000 4000 true = 120000 ∧ nachzuzahlendeMonate 40 = 36 ∧
    nachzuzahlendeMonate 12 = 12 ∧ vorschussHoechstens 200000 = 80000 ∧
    uebergangsbeitrag true false false .nein 80000 = .betrag 80000 ∧ uebergangsbeitrag true true true .nein 80000 = .betrag 80000 ∧
    uebergangsbeitrag true true false .nein 80000 = .keiner ∧ uebergangsbeitrag true false false .offen 80000 = .offen ∧
    uebergangsbeitrag true false false .ja 80000 = .keiner ∧ uebergangsbeitrag false false false .nein 80000 = .keiner ∧
    anrechnungAuf true = .witwenversorgungsbezug ∧ anrechnungAuf false = .abfertigung := by decide

end AustrianLawLean.BBPG.Witwen
