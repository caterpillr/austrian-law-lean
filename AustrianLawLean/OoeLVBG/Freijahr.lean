import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Freistellung gegen Kürzung der Bezüge (§ 25b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
28. Dezember 2026, CC BY 4.0. § 25b (`LOO40015967`, seit 1. Jänner 2015).

Zitate:
* **§ 25b Abs 2**: „von mindestens drei Monaten und höchstens 72 Monaten beträgt die Dauer der Freistellung mindestens einen Monat
  und höchstens ein Jahr.“
* **§ 25b Abs 2**: „frühestens nach Ablauf von einem Drittel der Rahmenzeit angetreten werden.“
* **§ 25b Abs 3**: „spätestens drei Monate vor dem beabsichtigten Beginn der Rahmenzeit zu stellen“

## Geltungsbeginn

`ansuchenFristgerecht` und `gewaehrbar` nehmen den Tag des Ansuchens und geben vor dem 1. Jänner 2015 `none`: Die Fassungen davor
(`LOO40007969` und ältere) sind nicht verglichen.

## Rechtsprechung

Abgefragt am 28. 12. 2026 (‚Oö. LVBG §25b‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Kein Anspruch** (`alle_voraussetzungen_nur_ermessen`): Auch bei allen Voraussetzungen liegt die Freistellung im Ermessen.

## Lesarten

* Die Freistellung liegt innerhalb der Rahmenzeit: Antritt und Dauer zusammen überschreiten sie nicht.
* Der Antritt wird in vollen Monaten seit Beginn der Rahmenzeit gerechnet: „nach Ablauf von einem Drittel“ heißt `3 · antritt ≥
  rahmen`.
* Ob der letzte Tag der Frist des Abs 3 an einem Sonn- oder Feiertag rückt, ist offen: Bis zum vorangehenden Werktag `ja`, nach dem
  rechnerischen Tag `nein`, dazwischen `offen`. Die Folge eines verspäteten Ansuchens nennt das Gesetz nicht.

## Nicht modelliert

* Die Höhe der Bezugskürzung (§ 25b Abs 8 verweist auf § 15 Oö. GG 2001, nicht gelesen).
* Abs 7 (Aufhebung oder vorzeitige Beendigung) und Abs 10 (Teilzeit nach § 56 Abs 16).
* Das Verbot, die Freistellung während einer Hemmung anzutreten, und die Neufestsetzung danach (§ 25b Abs 6 Schlussteil): Sie
  betreffen den Antritt, nicht die Gewährung.
* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020.
* Die Angaben, die das Ansuchen enthalten muss (§ 25b Abs 3, zweiter Halbsatz).
* @nicht-modelliert 10000420/p25b/abs4: Ungeteilter Verbrauch (die Eingabe ist ein Block) und Verbot der Heranziehung zum Dienst.
* @nicht-modelliert 10000420/p25b/abs6/s1/satz1: Antrittsverbot während der Hemmung (betrifft den Antritt, nicht die Gewährung).
* @nicht-modelliert 10000420/p25b/abs6/s1/satz2: Neufestsetzung des Kalendertermins nach der Hemmung.
* @nicht-modelliert 10000420/p25b/abs7: Aufhebung auf Ansuchen, nach Ermessen.
* @nicht-modelliert 10000420/p25b/abs8: Verweis auf § 15 Oö. GG 2001 bzw. § 13 Oö. LGG.
* @nicht-modelliert 10000420/p25b/abs9: aufgehoben.
* @nicht-modelliert 10000420/p25b/abs10: Teilzeit nach § 56 Abs 16.
-/

-- Modultabelle: § 25b Oö. LVBG (Freistellung gegen Kürzung der Bezüge: Rahmenzeit, Dauer, Antritt, Hemmung, Ansuchen) | `alle_voraussetzungen_nur_ermessen`, `ansuchen_sonntag`

namespace AustrianLawLean.OoeLVBG.Freijahr

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender vorangehenderWerktag)

/-- Warum eine Freistellung nicht gewährt werden kann. -/
inductive Grund where
  /-- Abs 1: kein unbefristetes Dienstverhältnis zum Land. -/
  | befristet
  /-- Abs 2 Satz 1: Rahmenzeit unter 3 oder über 72 Monaten. -/
  | rahmenzeit
  /-- Abs 2 Satz 1: Freistellung unter einem Monat oder über einem Jahr. -/
  | dauer
  /-- Die Freistellung liegt nicht in der Rahmenzeit (Lesart). -/
  | nichtInRahmen
  /-- Abs 2 Satz 2: Antritt vor Ablauf eines Drittels, ohne Absehen. -/
  | zuFrueh
  /-- Abs 1: dienstliche Gründe stehen entgegen. -/
  | dienstlicheGruende
  deriving DecidableEq, Repr

/-- Ergebnis: ausgeschlossen mit Grund, sonst (kein Ausschlussgrund steht fest) im Ermessen des Dienstgebers („kann … gewährt werden“). -/
inductive Ermessen where
  | ausgeschlossen (g : Grund)
  | imErmessen
  deriving DecidableEq, Repr

/-- Ein Ansuchen: Zeiten in Monaten. -/
structure Ansuchen where
  /-- Unbefristetes Dienstverhältnis zum Land Oberösterreich. -/
  unbefristet : Bool
  /-- Dauer der Rahmenzeit in Monaten. -/
  rahmenMonate : Nat
  /-- Dauer der Freistellung in Monaten. -/
  freiMonate : Nat
  /-- Monate seit Beginn der Rahmenzeit bis zum Antritt. -/
  antrittNachMonaten : Nat
  /-- Der Dienstgeber sieht aus dienstlichen oder wichtigen persönlichen Gründen von der Drittelregel ab. -/
  drittelAbgesehen : Wertung
  /-- Ob dienstliche Gründe entgegenstehen. -/
  dienstlicheGruende : Wertung

/-- § 25b Abs 1 und 2: ausgeschlossen oder im Ermessen. Vor dem 1. Jänner 2015 (Tag des Ansuchens): `none`.
@key 10000420/p25b/abs1
@key 10000420/p25b/abs2/satz1-2 -/
def gewaehrbar (stichtag : Datum) (a : Ansuchen) : Option Ermessen :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then none
  else some <|
    if !a.unbefristet then .ausgeschlossen .befristet
    else if a.rahmenMonate < 3 || 72 < a.rahmenMonate then .ausgeschlossen .rahmenzeit
    else if a.freiMonate < 1 || 12 < a.freiMonate then .ausgeschlossen .dauer
    else if a.rahmenMonate < a.antrittNachMonaten + a.freiMonate then .ausgeschlossen .nichtInRahmen
    else if decide (3 * a.antrittNachMonaten < a.rahmenMonate) && a.drittelAbgesehen == .nein then .ausgeschlossen .zuFrueh
    else if a.dienstlicheGruende == .ja then .ausgeschlossen .dienstlicheGruende
    else .imErmessen

/-- § 25b Abs 2 Satz 3: Dienstleistungszeit, der Rest der Rahmenzeit.
@key 10000420/p25b/abs2/satz3 -/
def dienstMonate (a : Ansuchen) : Nat := a.rahmenMonate - a.freiMonate

/-- § 25b Abs 3 Satz 1: ob das Ansuchen vom Tag `ansuchenTag` für eine Rahmenzeit ab `rahmenBeginn` drei Monate davor gestellt ist.
@key 10000420/p25b/abs3/satz1 -/
def ansuchenFristgerecht (stichtag rahmenBeginn : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then none
  else
    let letzter := monateZurueck rahmenBeginn 3
    let frueh := vorangehenderWerktag (argKalender .offen) letzter.toTag
    some (if stichtag.toTag ≤ frueh then .ja else if Datum.lt letzter stichtag then .nein else .offen)

/-- § 25b Abs 6: Ende der Rahmenzeit in Monaten seit Beginn, mit den Monaten der Hemmung (Karenz, Außerdienststellung,
gänzliche Freistellung, Präsenz-, Ausbildungs- oder Zivildienst).
@key 10000420/p25b/abs6 -/
def rahmenEnde (rahmenMonate hemmungMonate : Nat) : Nat := rahmenMonate + hemmungMonate

/-- § 25b Abs 5: Urlaub im Jahr der Freistellung im Ausmaß der Zeit der Dienstleistung; `dienstTage` von `jahresTage`.
@key 10000420/p25b/abs5 -/
def urlaub (urlaubStunden dienstTage jahresTage : Nat) : Rat :=
  (urlaubStunden : Rat) * dienstTage / jahresTage

/-- Vierjahresmodell mit einem Jahr Freistellung am Ende. -/
def musterSabbatical : Ansuchen :=
  { unbefristet := true, rahmenMonate := 48, freiMonate := 12, antrittNachMonaten := 36, drittelAbgesehen := .nein,
    dienstlicheGruende := .nein }

/-- **Kein Anspruch:** Liegen alle Voraussetzungen vor, ist die Freistellung nicht bewilligt, sondern im Ermessen. -/
theorem alle_voraussetzungen_nur_ermessen (t : Datum) (a : Ansuchen) (h : Datum.lt t ⟨2015, 1, 1⟩ = false)
    (hu : a.unbefristet = true) (hr : 3 ≤ a.rahmenMonate) (hr' : a.rahmenMonate ≤ 72) (hf : 1 ≤ a.freiMonate) (hf' : a.freiMonate ≤ 12)
    (hi : a.antrittNachMonaten + a.freiMonate ≤ a.rahmenMonate) (hd : a.rahmenMonate ≤ 3 * a.antrittNachMonaten)
    (hg : a.dienstlicheGruende ≠ .ja) : gewaehrbar t a = some .imErmessen := by
  have h1 : (decide (a.rahmenMonate < 3) || decide (72 < a.rahmenMonate)) = false := by simp; omega
  have h3 : ¬ a.rahmenMonate < a.antrittNachMonaten + a.freiMonate := by omega
  have h4 : decide (3 * a.antrittNachMonaten < a.rahmenMonate) = false := by simp; omega
  have h5 : (a.dienstlicheGruende == .ja) = false := by cases hx : a.dienstlicheGruende <;> simp_all
  simp [gewaehrbar, h, hu, h1, h3, h4, h5]
  omega

example : gewaehrbar ⟨2026, 3, 1⟩ musterSabbatical = some .imErmessen := by decide

/-- Die Grenzen der Rahmenzeit (3 und 72 Monate) und der Dauer (1 und 12 Monate), auf beiden Seiten. -/
theorem freijahr_grenzen :
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with rahmenMonate := 2, freiMonate := 1, antrittNachMonaten := 1 } =
      some (.ausgeschlossen .rahmenzeit) ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with rahmenMonate := 3, freiMonate := 1, antrittNachMonaten := 1 } =
      some .imErmessen ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with rahmenMonate := 72, antrittNachMonaten := 60 } = some .imErmessen ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with rahmenMonate := 73, antrittNachMonaten := 60 } =
      some (.ausgeschlossen .rahmenzeit) ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with freiMonate := 13, antrittNachMonaten := 35 } =
      some (.ausgeschlossen .dauer) ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with freiMonate := 0 } = some (.ausgeschlossen .dauer) := by decide

/-- **Ein Drittel:** bei 48 Monaten nach 16 Monaten (ab dem 17. Monat), mit Absehen auch früher, bei offener Frage bleibt es im Ermessen. -/
theorem drittel :
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with antrittNachMonaten := 15 } = some (.ausgeschlossen .zuFrueh) ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with antrittNachMonaten := 16 } = some .imErmessen ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with antrittNachMonaten := 3, drittelAbgesehen := .ja } = some .imErmessen ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with antrittNachMonaten := 3, drittelAbgesehen := .offen } = some .imErmessen := by
  decide

/-- **Die übrigen Ausschlussgründe.** -/
theorem freijahr_uebrige_ausschluesse :
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with unbefristet := false } = some (.ausgeschlossen .befristet) ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with antrittNachMonaten := 37 } = some (.ausgeschlossen .nichtInRahmen) ∧
    gewaehrbar ⟨2026, 3, 1⟩ { musterSabbatical with dienstlicheGruende := .ja } =
      some (.ausgeschlossen .dienstlicheGruende) ∧
    gewaehrbar ⟨2014, 12, 31⟩ musterSabbatical = none ∧ dienstMonate musterSabbatical = 36 := by decide

/-- **Ansuchen für den 1. September 2027:** Drei Monate davor ist der 1. Juni 2027 (Dienstag): an diesem Tag `ja`, am 2. Juni
`nein`. -/
theorem ansuchen_werktag :
    ansuchenFristgerecht ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    ansuchenFristgerecht ⟨2027, 6, 2⟩ ⟨2027, 9, 1⟩ = some .nein ∧
    ansuchenFristgerecht ⟨2014, 6, 1⟩ ⟨2015, 9, 1⟩ = none := by decide +kernel

/-- **Fällt der letzte Tag auf einen Sonntag** (1. August 2027 für eine Rahmenzeit ab 1. November 2027), ist er offen: bis Samstag
`ja`, am Sonntag `offen`, am Montag `nein`. -/
theorem ansuchen_sonntag :
    ansuchenFristgerecht ⟨2027, 7, 31⟩ ⟨2027, 11, 1⟩ = some .ja ∧
    ansuchenFristgerecht ⟨2027, 8, 1⟩ ⟨2027, 11, 1⟩ = some .offen ∧
    ansuchenFristgerecht ⟨2027, 8, 2⟩ ⟨2027, 11, 1⟩ = some .nein := by decide +kernel

/-- **Die Hemmung verlängert die Rahmenzeit** genau um die gehemmten Monate. -/
theorem freijahr_hemmung_verlaengert (r h : Nat) : rahmenEnde r h = r + h ∧ r ≤ rahmenEnde r h := by
  unfold rahmenEnde; omega

example : rahmenEnde 48 12 = 60 := by decide

/-- **Urlaub im Jahr mit Freistellung:** bei 200 Stunden voll mit 365 Diensttagen, keiner ohne Dienst. -/
theorem urlaub_anteil : urlaub 200 365 365 = 200 ∧ urlaub 200 0 365 = 0 := by
  unfold urlaub; exact ⟨by decide +kernel, by decide +kernel⟩

end AustrianLawLean.OoeLVBG.Freijahr
