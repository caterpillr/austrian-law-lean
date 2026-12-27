import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SbgLVBG.Kuendigung

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000: Kündigungsgründe, Entlassung, Fristen, Ausbildungskosten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, Abruf vom 27. Dezember 2026.
Die §§ 64 bis 69 treten mit 30. 6. 2027 außer Kraft. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 64 Abs 3** (`LSB40026056`), Satz 2: „Eine entgegen den Vorschriften des § 69 ausgesprochene Entlassung gilt als Kündigung, wenn der
  angeführte Auflösungsgrund einen Kündigungsgrund im Sinn des § 66 darstellt; liegt auch kein Kündigungsgrund vor, ist die ausgesprochene
  Entlassung rechtsunwirksam.“
* **§ 64 Abs 5** (`LSB40026056`): „wenn diese Kosten für die betreffende Verwendung am Tag der Beendigung dieser Aus-, Fort- oder Weiterbildung
  70 % des Gehaltsansatzes der Einkommensstufe 1 des Einkommensbandes 1 aus dem Einkommensschema 1, übersteigen.“
* **§ 64 Abs 5** (`LSB40026056`): „Die Höhe der zu ersetzenden Aus-, Fort- oder Weiterbildungskosten verringert sich um ein
  Achtundvierzigstel für jeden Monat, den das Dienstverhältnis nach dem Ende der Aus-, Fort- oder Weiterbildung gedauert hat.“
* **§ 66 Abs 2 Z 4a** (`LSB40026057`): „der Vertragsbedienstete eine der folgenden Ausbildungen nach Dienstantritt erfolgreich abgeschlossen hat“
* **§ 66 Abs 2a** (`LSB40026057`): „Eine auf Abs 2 Z 4a gestützte Kündigung kann vom Dienstgeber nur innerhalb eines Jahres ab der Vorlage des
  entsprechenden Diploms (§ 10b Abs 3 Z 6a L-BG) ausgesprochen werden. Zeiten eines besonderen Kündigungsschutzes nach den Bestimmungen des
  MSchG oder des VKG hemmen den Ablauf dieser Fristen.“
* **§ 66 Abs 2b** (`LSB40026057`): „Eine vor Erreichen des für männliche Vertragsbedienstete geltenden Regelpensionsalters auf Abs 2 Z 8 gestützte
  Kündigung weiblicher Vertragsbediensteter wird erst mit dem tatsächlichen Anfall der Alterspensionsleistungen wirksam.“
* **§ 66 Abs 3a** (`LSB40026057`): „Die Inanspruchnahme oder beabsichtigte Inanspruchnahme einer Bildungskarenz gemäß § 35a ist kein Grund“
* **§ 66 Abs 4** (`LSB40026057`): „kann eine vom Dienstgeber ausgesprochene Kündigung nur innerhalb von sechs Monaten, gerechnet ab dem Zugang,
  vor Gericht angefochten werden.“
* **§ 67 Abs 1** (`LSB40017477`), Satz 2: „Die Kündigungsfrist hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie nach
  Monaten bemessen ist, mit dem Ablauf eines Kalendermonats zu enden.“
* **§ 68 Abs 1** (`LSB40001890`): „ein Sonderurlaub im Ausmaß von wöchentlich mindestens einem Fünftel der regelmäßigen Wochendienstzeit“
* **§ 69 Abs 3** (`LSB40017758`): „gilt das Dienstverhältnis mit dem Zeitpunkt der Rechtskraft des Urteils als aufgelöst“
* **§ 87 Abs 14** (`LSB40031547`), letzter Satz: „Gemäß § 64 Abs 5 in der Fassung dieses Gesetzes sind nur die Kosten jener Aus-, Fort und
  Weiterbildungen zu ersetzen, die nach dem Inkrafttreten dieser Bestimmung stattgefunden haben.“

## Rechtsprechung

Am 27. 12. 2026 im RIS (Justiz, Rechtssätze) nach ‚Landes-Vertragsbedienstetengesetz UND Entlassung‘ und ‚… UND Kündigung‘ gesucht: kein
Treffer. Andere Gerichte und Entscheidungstexte zu diesen Bestimmungen nicht ausgewertet.

## Geltungsbeginn

§§ 64 und 66 in dieser Fassung seit 1. 8. 2022, § 67 seit 1. 1. 2015, § 68 seit 1. 1. 2001, § 69 seit 1. 1. 2016; alle bis 30. 6. 2027.
Funktionen mit `stichtag` geben außerhalb von 1. 8. 2022 bis 30. 6. 2027 `none`. Der Ausbildungskostenersatz gilt nach § 87 Abs 14 nur
für Ausbildungen nach dem Inkrafttreten von LGBl. Nr. 78/2020 (Eingabe `nachNovelle2020`), sonst `none`.

## Lesarten

* § 66 Abs 2b „Eine vor Erreichen … gestützte Kündigung“: maßgeblich ist das Alter beim Ausspruch (Eingabe `vorMaennlichemAlter`).
* § 64 Abs 5 „Kündigung (§ 66)“: Das Modell liest darunter auch die Kündigung durch die Bediensteten (`sonstigeKuendigung`).
  Gegenlesart: § 66 regelt nur die Kündigung durch den Dienstgeber, dann löst die eigene Kündigung keinen Ersatz aus.
* Der Ersatz wird auf ganze Cent abgerundet (`ausbildungskostenErsatz`); das Gesetz sagt nichts zur Rundung.
* „Ein Achtundvierzigstel für jeden Monat“: gezählt werden volle Monate (Eingabe).

## Spannungen

### Kündigung wegen des Anfallsalters: § 66 Abs 2 Z 8 L-VBG und EuGH C-356/09 (Kleist)
**Art:** Unionsrecht

**Wortlaut:** § 66 Abs 2 Z 8 nennt als Kündigungsgrund, dass „der Vertragsbedienstete vor dem Zeitpunkt der Beendigung des
Dienstverhältnisses das für Leistungen aus dem Versicherungsfall des Alters in der gesetzlichen Pensionsversicherung vorgeschriebene
Anfallsalter erreicht hat“; Abs 2b verschiebt bei Frauen vor dem männlichen Regelpensionsalter nur die Wirksamkeit (`LSB40026057`).

**Rechtsprechung:** EuGH 18. 11. 2010, C-356/09 (Kleist), zur Richtlinie 76/207: Eine nationale Regelung, die einem Arbeitgeber erlaubt, zur
Förderung des Zugangs jüngerer Menschen zur Beschäftigung Arbeitnehmer mit Anspruch auf Alterspension zu kündigen, sei ‚eine von dieser
Richtlinie verbotene unmittelbare Diskriminierung aufgrund des Geschlechts‘, ‚wenn Frauen diesen Anspruch in einem Alter erwerben,
das fünf Jahre niedriger ist als das Alter, in dem der Anspruch für Männer entsteht‘. Zum Salzburger Gesetz ist damit nicht entschieden.

**Modell:** `wirksamAb` rechnet nur die Verschiebung nach Abs 2b; ob eine Kündigung allein wegen des Anfallsalters zulässig ist, prüft keine
Funktion.

## Befunde

* **Nach 48 Monaten ist nichts mehr zu ersetzen** (`sbgEnde_ersatz_nach_48`), und mit keinem weiteren Monat wird der Ersatz größer (`sbgEnde_ersatz_monoton`).
* **Weibliche Vertragsbedienstete vor dem männlichen Regelpensionsalter:** Stützt sich die Kündigung auf § 66 Abs 2 Z 8, wirkt sie erst mit
  dem Anfall der Pension, auch wenn die Kündigungsfrist längst abgelaufen ist (`sbgEnde_frau_ohne_anfall`). Bei anderen Gründen gilt das nicht.

## Nicht modelliert

* § 64 Abs 1 Z 1 bis 3 und 5 bis 7 (andere Endigungsarten), Abs 4 (Entgeltfortzahlung).
* § 69 Abs 1 (vorzeitige Auflösung befristeter Verhältnisse), die Unverzüglichkeit der Entlassung.
* § 70 (Abfertigung): siehe `SbgLVBG.Abfertigung`.

-/

-- Modultabelle: §§ 64 Abs 3 und 5, 66, 67 Abs 1, 68, 69 Salzburger L-VBG (Gründe, Entlassung, Ausbildungskosten, Fristende, Anfechtung) | `sbgEnde_ersatz_nach_48`, `sbgEnde_ersatz_monoton`, `sbgEnde_frau_ohne_anfall`

namespace AustrianLawLean.SbgLVBG.Beendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.Grundlagen.Kuendigungstermin

/-- Liegt der Tag im Zeitraum dieser Fassung (1. 8. 2022 bis 30. 6. 2027)? -/
def inGeltung (stichtag : Datum) : Bool := Datum.le ⟨2022, 8, 1⟩ stichtag && Datum.le stichtag ⟨2027, 6, 30⟩

/-! ## § 66 Abs 2: Kündigungsgründe -/

/-- Die Ziffern des § 66 Abs 2 mit den Tatsachen, die der Text nennt (Z 4 ist entfallen). -/
inductive Grund where
  /-- Z 1: gröbliche Pflichtverletzung; nicht, wenn die Entlassung in Frage kommt. -/
  | z1 (groeblich : Wertung) (entlassungInFrage : Bool)
  /-- Z 2: gesundheitlich ungeeignet. -/
  | z2 (ungeeignet : Wertung)
  /-- Z 3: Arbeitserfolg trotz Ermahnungen nicht erreicht. -/
  | z3 (erfolgFehlt : Wertung) (ermahnt entlassungInFrage : Bool)
  /-- Z 4a: ärztliche Ausbildung nach Dienstantritt erfolgreich abgeschlossen (lit a bis c; lit d nur unmittelbar anschließend). `binnenJahr`: § 66 Abs 2a, die
  Kündigung wird binnen eines Jahres ab Vorlage des Diploms ausgesprochen (Ende der Frist: `z4aFristEnde`). -/
  | z4a (abgeschlossen nachDienstantritt additivfach unmittelbarAnschliessend binnenJahr : Bool)
  /-- Z 5: handlungsunfähig. -/
  | z5 (handlungsunfaehig : Bool)
  /-- Z 6: abträgliches Verhalten; nicht, wenn die Entlassung in Frage kommt. -/
  | z6 (abtraeglich : Wertung) (entlassungInFrage : Bool)
  /-- Z 7: Organisationsänderung; Ausschluss bei 50 Jahren und zehn Dienstjahren zum Ende. -/
  | z7 (aenderungNotwendig : Wertung) (geburt dienstbeginn ende : Datum)
  /-- Z 8: Anfallsalter am Ende erreicht. -/
  | z8 (anfall ende : Datum)
  /-- Z 9: 65. Lebensjahr vollendet und Anspruch auf Ruhegenuss aus öffentlichem Dienstverhältnis. -/
  | z9 (alter65 : Bool) (ruhegenuss : Wertung)

/-- Am Ende des Tages `ende` das 50. Lebensjahr vollendet? Am Vortag des Geburtstags `offen`. -/
def hat50 (geburt ende : Datum) : Wertung :=
  if Datum.le (geburt.plusJahre 50) ende then .ja
  else if ende = (geburt.plusJahre 50).vortag then .offen else .nein

/-- Trägt die Ziffer? `nein` heißt nur: diese Ziffer nicht. -/
def traegt : Grund → Wertung
  | .z1 w e => if e then .nein else w
  | .z2 w => w
  | .z3 w ermahnt e => if e || !ermahnt then .nein else w
  | .z4a ok nach additiv unmittelbar binnenJahr => if ok && nach && (!additiv || unmittelbar) && binnenJahr then .ja else .nein
  | .z5 h => if h then .ja else .nein
  | .z6 w e => if e then .nein else w
  | .z7 w geburt beginn ende =>
      if zehnJahreVoll beginn ende then
        match hat50 geburt ende with
        | .ja => .nein
        | .nein => w
        | .offen => match w with | .nein => .nein | _ => .offen
      else w
  | .z8 anfall ende => if Datum.le anfall ende then .ja else .nein
  | .z9 alt r => if alt then r else .nein

/-- § 66 Abs 3a: Eine Kündigung wegen (beabsichtigter) Bildungskarenz hat keinen Grund. -/
def grundAus (wegenBildungskarenz : Bool) (g : Grund) : Wertung :=
  if wegenBildungskarenz then .nein else if traegt g = .ja then .ja else .offen

/-- `grundAus` für eine Kündigung am Tag `stichtag`; außerhalb von 1. 8. 2022 bis 30. 6. 2027 `none`. -/
def grundAusAm (stichtag : Datum) (wegenBildungskarenz : Bool) (g : Grund) : Option Wertung :=
  if inGeltung stichtag then some (grundAus wegenBildungskarenz g) else none

/-! ## § 66 Abs 2a, 2b und 4: Fristen der Kündigung -/

/-- § 66 Abs 2a: letzter Tag, an dem eine auf Z 4a gestützte Kündigung ausgesprochen werden kann: ein Jahr ab der Vorlage des Diploms,
verlängert um die Tage besonderen Kündigungsschutzes nach MSchG oder VKG. Diplomvorlage außerhalb der Geltung: `none`. -/
def z4aFristEnde (vorlage : Datum) (hemmungstage : Nat) : Option Ende :=
  if inGeltung vorlage then some (Regel.zivilrecht.ende argKalender (Datum.toTag (vorlage.plusMonate 12) + hemmungstage)) else none

/-- Wann die Kündigung wirksam wird. -/
inductive Wirksamkeit where
  /-- Mit dem Ende der Kündigungsfrist. -/
  | mitFristende (tag : Datum)
  /-- Erst mit dem Anfall der Alterspension an diesem Tag. -/
  | mitAnfall (tag : Datum)
  /-- Noch nicht: die Pension ist nicht angefallen. -/
  | nochNicht
  deriving DecidableEq, Repr

/-- § 66 Abs 2b: Stützt sich die Kündigung einer Frau auf Z 8 und wird vor dem Regelpensionsalter der Männer ausgesprochen, wirkt sie erst
mit dem tatsächlichen Anfall der Pension (frühestens mit dem Fristende). `stichtag` = Tag der Kündigung. -/
def wirksamAb (stichtag fristEnde : Datum) (frau aufZ8 vorMaennlichemAlter : Bool) (anfall : Option Datum) : Option Wirksamkeit :=
  if !inGeltung stichtag then none else some <|
  if frau && aufZ8 && vorMaennlichemAlter then
    match anfall with
    | none => .nochNicht
    | some a => if Datum.le a fristEnde then .mitFristende fristEnde else .mitAnfall a
  else .mitFristende fristEnde

/-- § 66 Abs 4: Anfechtung nach dem Landes-Personalvertretungsgesetz nur sechs Monate ab Zugang. Ohne dessen Anwendung sagt diese Bestimmung
nichts (`none`). -/
def anfechtungsEnde (personalvertretungsgesetz : Bool) (zugang : Datum) : Option Ende :=
  if personalvertretungsgesetz && inGeltung zugang then some (monatsfrist zugang 6) else none

/-! ## § 67 Abs 1 und § 68: Fristende und Sonderurlaub -/

/-- § 67 Abs 1 Satz 2: Ende der Kündigungsfrist ab Zugang. -/
def fristende (zugang : Datum) (f : SbgLVBG.Kuendigung.Frist) : Option Ende :=
  if !inGeltung zugang then none else some <|
    match f with
    | .wochen n => endeWochen zugang n
    | .monate n => .am (Datum.toTag (endeMonate zugang n))

/-- § 68: mindestens ein Fünftel der Wochendienstzeit (Minuten, aufgerundet) auf Ansuchen bei Kündigung durch den Dienstgeber; nicht bei
Pensionsanspruch samt Krankenversicherungsbescheinigung, außer bei Kündigung wegen Gleitpension. `stichtag` = Tag der Kündigung;
außerhalb der Geltung `none`. -/
def sonderurlaubMinuten (stichtag : Datum) (durchDienstgeber ansuchen pensionsanspruch bescheinigung gleitpension : Bool)
    (wochendienstMinuten : Nat) : Option Nat :=
  if !inGeltung stichtag then none else some <|
    if !durchDienstgeber || !ansuchen then 0
    else if pensionsanspruch && bescheinigung && !gleitpension then 0
    else (wochendienstMinuten + 4) / 5

/-! ## § 64 Abs 3 und § 69: Entlassung und Auflösung -/

/-- Folge einer ausgesprochenen Entlassung. -/
inductive Folge where
  /-- Entlassung wirksam. -/
  | entlassung
  /-- Gilt als Kündigung. -/
  | alsKuendigung
  /-- Rechtsunwirksam. -/
  | unwirksam
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 3 Satz 2; es zählt nur der **angeführte** Auflösungsgrund. -/
def entlassungFolge (stichtag : Datum) (entlassungsgrund angefuehrtIstKuendigungsgrund : Wertung) : Option Folge :=
  if !inGeltung stichtag then none else some <|
    match entlassungsgrund, angefuehrtIstKuendigungsgrund with
    | .ja, _ => .entlassung
    | .nein, .ja => .alsKuendigung
    | .nein, .nein => .unwirksam
    | _, _ => .offen

/-- Die Ziffern des § 69 Abs 2. -/
inductive Entlassungsgrund where
  /-- Z 1: Aufnahme erschlichen; die Umstände hätten sie ausgeschlossen. -/
  | z1 (unwahr haetteAusgeschlossen : Bool)
  /-- Z 2 bis 4 und 6: eine Wertung (Vertrauensunwürdigkeit, Vernachlässigung, Weigerung, Missbrauch einer Bescheinigung). -/
  | wertung (w : Wertung)
  /-- Z 5: anstandswidrige oder hindernde Nebenbeschäftigung, trotz Aufforderung nicht aufgegeben. -/
  | z5 (anstandswidrig hindert : Wertung) (aufgefordert aufgegeben : Bool)

/-- Trägt der Entlassungsgrund? -/
def traegtEntlassung : Entlassungsgrund → Wertung
  | .z1 u h => if u && h then .ja else .nein
  | .wertung w => w
  | .z5 a h gefordert aufgegeben => if !gefordert || aufgegeben then .nein else Wertung.oder a h

/-- § 69 Abs 3 und 4: Löst das Ereignis das Dienstverhältnis kraft Gesetzes auf? Urteil mit Amtsverlust; in der Inländern vorbehaltenen
Verwendung der Verlust der österreichischen Staatsbürgerschaft, sonst der Wegfall des Aufnahmeerfordernisses. `stichtag` = Tag des
Ereignisses; außerhalb der Geltung `none`. -/
def aufgeloestKraftGesetzes (stichtag : Datum) (urteilMitAmtsverlust vorbehalten verlorenAt erfordernisEntfallen : Bool) : Option Bool :=
  if !inGeltung stichtag then none
  else some (urteilMitAmtsverlust || (if vorbehalten then verlorenAt else erfordernisEntfallen))

/-! ## § 64 Abs 5: Ersatz der Ausbildungskosten -/

/-- Wie das Dienstverhältnis endet, soweit § 64 Abs 5 es nennt. -/
inductive Ende64 where
  /-- Einverständliche Lösung. -/
  | einvernehmen
  /-- Jede andere vorzeitige Auflösung, vor allem die Entlassung (§ 69 Abs 2), auch der Austritt ohne wichtigen Grund. -/
  | entlassung
  /-- Austritt aus wichtigem Grund nach § 69 Abs 5. -/
  | austrittAusGrund
  /-- Kündigung aus § 66 Abs 2 Z 2, 5 oder 7. -/
  | kuendigungZ257
  /-- Sonstige Kündigung, durch eine der beiden Seiten. -/
  | sonstigeKuendigung
  deriving DecidableEq, Repr

/-- § 64 Abs 5: Ersatz in Cent. `kosten` sind die zu berücksichtigenden Kosten (ohne dienstliche Ausbildung, Vertretung und Bezüge),
`ansatz` der Gehaltsansatz der Stufe 1 des Bandes 1 im Schema 1, `monate` die vollen Monate, die das Dienstverhältnis nach dem Ende der
Ausbildung bis zu seinem **Ende** (Ablauf der Kündigungsfrist, nicht Ausspruch) gedauert hat. `sonstigeKuendigung` liest „Kündigung
(§ 66)“ als jede Kündigung beider Seiten (Lesart); `entlassung` steht für jede andere vorzeitige Auflösung, auch den Austritt ohne wichtigen
Grund. -/
def ersatzBetrag (kosten ansatz monate : Nat) : Ende64 → Nat
  | .kuendigungZ257 => 0
  | .austrittAusGrund => 0
  | _ => if 70 * ansatz < 100 * kosten then kosten * (48 - monate) / 48 else 0

/-- § 64 Abs 5 für ein Ende am Tag `stichtag`; außerhalb von 1. 8. 2022 bis 30. 6. 2027 `none`. § 87 Abs 14 letzter Satz: Nach der
Fassung LGBl. Nr. 78/2020 sind nur Kosten von Ausbildungen zu ersetzen, die nach deren Inkrafttreten stattgefunden haben
(`nachNovelle2020`); für frühere Ausbildungen sagt das Modell nichts (`none`). -/
def ausbildungskostenErsatz (stichtag : Datum) (nachNovelle2020 : Bool) (kosten ansatz monate : Nat) (e : Ende64) : Option Nat :=
  if inGeltung stichtag && nachNovelle2020 then some (ersatzBetrag kosten ansatz monate e) else none

/-! ## Sätze -/

/-- Wer 48 volle Monate oder länger geblieben ist, ersetzt nichts. -/
theorem sbgEnde_ersatz_nach_48 (kosten ansatz monate : Nat) (e : Ende64) (h : 48 ≤ monate) :
    ersatzBetrag kosten ansatz monate e = 0 := by
  have : 48 - monate = 0 := by omega
  cases e <;> simp [ersatzBetrag, this]

/-- Jeder weitere Monat macht den Ersatz höchstens kleiner. -/
theorem sbgEnde_ersatz_monoton (kosten ansatz : Nat) (e : Ende64) (a b : Nat) (h : a ≤ b) :
    ersatzBetrag kosten ansatz b e ≤ ersatzBetrag kosten ansatz a e := by
  have hm : kosten * (48 - b) / 48 ≤ kosten * (48 - a) / 48 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  cases e <;> simp only [ersatzBetrag] <;> (try split) <;> omega

/-- Die Schwelle „übersteigen“ beidseitig, die Kürzung und die Befreiungen an einem Beispiel: Ansatz 3 000 €, Schwelle 2 100 €. -/
theorem sbgEnde_ersatz_beispiele :
    ersatzBetrag 210000 300000 0 .einvernehmen = 0 ∧
    ersatzBetrag 210001 300000 0 .einvernehmen = 210001 ∧
    ersatzBetrag 480000 300000 12 .sonstigeKuendigung = 360000 ∧
    ersatzBetrag 480000 300000 47 .entlassung = 10000 ∧
    ersatzBetrag 480000 300000 12 .kuendigungZ257 = 0 ∧
    ersatzBetrag 480000 300000 12 .austrittAusGrund = 0 ∧
    ausbildungskostenErsatz ⟨2027, 6, 30⟩ true 480000 300000 12 .einvernehmen = some 360000 ∧
    ausbildungskostenErsatz ⟨2027, 7, 1⟩ true 480000 300000 12 .einvernehmen = none ∧
    ausbildungskostenErsatz ⟨2027, 6, 30⟩ false 480000 300000 12 .einvernehmen = none := by decide

/-- § 66 Abs 2b: Ohne Anfall wirkt die Kündigung nicht; liegt er nach dem Fristende, erst dann; für Männer und andere Gründe mit
dem Fristende. -/
theorem sbgEnde_frau_ohne_anfall :
    wirksamAb ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ true true true none = some .nochNicht ∧
    wirksamAb ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ true true true (some ⟨2027, 6, 1⟩) = some (.mitAnfall ⟨2027, 6, 1⟩) ∧
    wirksamAb ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ true true true (some ⟨2027, 3, 1⟩) = some (.mitFristende ⟨2027, 3, 31⟩) ∧
    wirksamAb ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ false true true none = some (.mitFristende ⟨2027, 3, 31⟩) ∧
    wirksamAb ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ true false true none = some (.mitFristende ⟨2027, 3, 31⟩) ∧
    wirksamAb ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ true true false none = some (.mitFristende ⟨2027, 3, 31⟩) ∧
    wirksamAb ⟨2027, 7, 1⟩ ⟨2027, 9, 30⟩ true true true none = none := by decide

/-- § 66 Abs 2a: Vorlage am 7. März 2026, ein Jahr später ist Sonntag; mit 30 Tagen Hemmung. -/
theorem sbgEnde_z4a_frist :
    z4aFristEnde ⟨2026, 3, 7⟩ 0 = some (.am (Datum.toTag ⟨2027, 3, 8⟩)) ∧ z4aFristEnde ⟨2026, 3, 7⟩ 30 = some (.am (Datum.toTag ⟨2027, 4, 6⟩)) ∧
    z4aFristEnde ⟨2022, 7, 31⟩ 0 = none := by
  decide +kernel

/-- § 66 Abs 4: nur mit dem Personalvertretungsgesetz. -/
theorem sbgEnde_anfechtung_beispiele :
    anfechtungsEnde true ⟨2026, 9, 7⟩ = some (.am (Datum.toTag ⟨2027, 3, 8⟩)) ∧ anfechtungsEnde false ⟨2026, 9, 7⟩ = none ∧
    anfechtungsEnde true ⟨2022, 7, 31⟩ = none := by decide +kernel

/-- Die Gründe an Grenzfällen: Additivfach nur unmittelbar anschließend, Z 9 nur mit 65, Bildungskarenz nie. -/
theorem sbgEnde_gruende_beispiele :
    traegt (.z4a true true true false true) = .nein ∧ traegt (.z4a true true true true true) = .ja ∧
    traegt (.z4a true false false false true) = .nein ∧ traegt (.z4a true true false false false) = .nein ∧
    traegt (.z9 false .ja) = .nein ∧ traegt (.z9 true .ja) = .ja ∧
    traegt (.z7 .ja ⟨1970, 1, 1⟩ ⟨2010, 1, 1⟩ ⟨2027, 6, 30⟩) = .nein ∧ grundAus true (.z5 true) = .nein ∧
    grundAus false (.z5 true) = .ja ∧ grundAus false (.z5 false) = .offen ∧
    grundAusAm ⟨2027, 7, 1⟩ false (.z5 true) = none ∧ grundAusAm ⟨2027, 6, 30⟩ false (.z5 true) = some .ja := by decide

/-- § 64 Abs 3 und § 69: Folgen, Gründe, Auflösung kraft Gesetzes und die Grenzen der Geltung. -/
theorem sbgEnde_entlassung_beispiele :
    entlassungFolge ⟨2027, 6, 30⟩ .nein .ja = some .alsKuendigung ∧ entlassungFolge ⟨2027, 7, 1⟩ .ja .ja = none ∧
    entlassungFolge ⟨2022, 8, 1⟩ .nein .nein = some .unwirksam ∧ traegtEntlassung (.z1 true false) = .nein ∧
    traegtEntlassung (.z5 .nein .ja true false) = .ja ∧ traegtEntlassung (.z5 .ja .ja false false) = .nein ∧
    aufgeloestKraftGesetzes ⟨2027, 6, 30⟩ false true true false = some true ∧
    aufgeloestKraftGesetzes ⟨2027, 6, 30⟩ false false true false = some false ∧
    aufgeloestKraftGesetzes ⟨2027, 6, 30⟩ true false false false = some true ∧
    aufgeloestKraftGesetzes ⟨2027, 7, 1⟩ true false false false = none := by decide

/-- § 67 und § 68: Monatsende und ein Fünftel. -/
theorem sbgEnde_frist_und_urlaub :
    fristende ⟨2027, 4, 1⟩ (.monate 3) = some (.am (Datum.toTag ⟨2027, 7, 31⟩)) ∧
    sonderurlaubMinuten ⟨2027, 6, 30⟩ true true false false false 2400 = some 480 ∧
    sonderurlaubMinuten ⟨2027, 6, 30⟩ true true false false false 2401 = some 481 ∧
    sonderurlaubMinuten ⟨2027, 6, 30⟩ true true true true false 2400 = some 0 ∧
    sonderurlaubMinuten ⟨2027, 6, 30⟩ true true true true true 2400 = some 480 ∧
    sonderurlaubMinuten ⟨2027, 6, 30⟩ false true false false false 2400 = some 0 ∧
    sonderurlaubMinuten ⟨2027, 7, 1⟩ true true false false false 2400 = none := by decide

end AustrianLawLean.SbgLVBG.Beendigung
