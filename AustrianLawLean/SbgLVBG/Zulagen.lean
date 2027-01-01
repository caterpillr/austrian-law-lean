import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Nebengebühren, Zulagen und Pensionskasse

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 56 (`LSB40024177`, ab
1. 8. 2020), § 56a (`LSB40017877`, ab 1. 1. 2016) und § 70b (`LSB40027963`, ab 1. 7. 2024) samt § 41c (`LSB40017762`, ab 1. 1. 2016) und § 42a (`LSB40014863`, ab 1. 1. 2013); Verordnung der Salzburger
Landesregierung ‚Erhöhung der Bezüge der Landesbediensteten – 2026‘, Gesetzesnummer 20001601, § 3 Abs 3 (`LSB40030636`), § 4 (`LSB40030637`) und § 6
Abs 2 und 3 (`LSB40030639`), in Kraft mit 1. 7. 2026. Abruf vom 31. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem
des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 41c**: „vor dem 1. Jänner 2016 begründet worden ist“. **§ 42a Abs 1**: „ab dem Jahr 2013 ein Betrag von 2.341,70 €
  an Stelle dieses Gehaltsansatzes heranzuziehen.“ Verordnung § 4: „von einem Betrag von 3.518,20 € auszugehen.“
* **§ 56 Abs 2**: „wenn der Vertragsbedienstete diese nicht innerhalb von drei Jahren nach der Bekanntgabe schriftlich
  bestreitet.“
* **§ 56 Abs 3**: „eine Verwaltungsdienstzulage in der Höhe von 209,60 €.“ Verordnung § 3 Abs 3: „beträgt ab dem 1. Juli 2026
  295,20 €.“
* **§ 56 Abs 4**: „bis zur Entlohnungsstufe 10 die niedrigere und ab der Entlohnungsstufe 11 die höhere Pflegedienstzulage“.
* **§ 56a**: „120,00 Euro für die erste Gruppe und von jeweils 40,00 Euro für jede weitere Gruppe“; „230,00 Euro“. Verordnung
  § 6: „173,40 € für die erste Gruppe und jeweils 57,80 € für jede weitere Gruppe“ und „332,40 €“.
* **§ 70b Abs 1**: „die ab dem 1. Jänner 1963 geboren worden sind“; „eine Mindestdauer von einem Jahr“. **Abs 3**: „in der Höhe
  von 1 % der Bemessungsgrundlage“; „gemeinsam mit dem Dienstgeberbeitrag für den 13. Monat“.

@nicht-modelliert 20000034/p42a/abs2: Anpassung des Ersatzbetrags durch Verordnung; der geltende Wert steht in § 4 der Verordnung.
@nicht-modelliert 20000034/p56/abs1: Neben- und Reisegebühren nach dem L-BG (sinngemäß); deren Beträge sind nicht Teil dieses Moduls.
@nicht-modelliert 20000034/p56/abs2/satz1: Festhalten der Nebengebührenwerte nach den Beamtenbestimmungen.
@nicht-modelliert 20000034/p56/abs2/satz2: monatliche Mitteilung; ohne sie läuft keine Frist, das Datum der Bekanntgabe ist Eingabe.
@nicht-modelliert 20000034/p56/abs3d: Pflegezulage nach Verordnung (nicht gelesen); ihr Betrag wird nicht gerechnet.
@nicht-modelliert 20000034/p70b/abs1/satz2: Verträge des Landes mit Pensionskasse und Personalvertretung.
@nicht-modelliert 20000034/p70b/abs1/z1: Vertrag des Landes.
@nicht-modelliert 20000034/p70b/abs1/z2: Vereinbarung des Landes.
@nicht-modelliert 20000034/p70b/abs1/z3: Betriebsvereinbarung.
@nicht-modelliert 20000034/p70b/abs3a: Einschränkung des Beitragssatzes für 2010 und 2011, vor der gelesenen Fassung.
@nicht-modelliert 20000034/p70b/abs4: freiwillige Dienstnehmerbeiträge; ihre Höhe wählen die Bediensteten.
@nicht-modelliert 20001601/p3/abs1: Monatsentgelte im Schema I als Tabelle.
@nicht-modelliert 20001601/p3/abs2: Monatsentgelte im Schema II als Tabelle.
@nicht-modelliert 20001601/p3/abs4: Sonderentgelte aus Sonderverträgen; betrifft nur Sondervertragsbedienstete.
@nicht-modelliert 20001601/p6/abs1: Monatsentgelt der Kindergartenpädagoginnen und -pädagogen als Tabelle.

## Geltungsbeginn

§§ 56, 56a und 70b gelten in den gelesenen Fassungen seit den genannten Tagen und entfallen nach § 87 Abs 34 L-VBG mit 1. 7.
2027. Die Beträge der Verordnung gelten seit 1. 7. 2026 (§ 11 der Verordnung); für frühere Tage geben die Betragsfunktionen
`none`, weil die früheren Verordnungen nicht gelesen sind. Eine spätere Erhöhung nach § 63 Abs 1 im Zeitraum bis 30. 6. 2027 ist
beim Abruf nicht kundgemacht; die Beträge gelten unter diesem Vorbehalt. Das Ende der Dreijahresfrist nach § 56 Abs 2
(`bestreitungsEnde`) kann nach dem 30. 6. 2027 liegen; ob die Frist dann nach anderen Vorschriften weiterläuft, ist nicht
geprüft.

## Lesarten

* **Die Tabellen der Spitalsärztezulage** (Abs 3b) stehen im Text als Tabellen; die Personenkreise und Prozentsätze sind daraus
  übernommen. Das Gesetz sagt nichts zur Rundung, deshalb Ergebnisse als Bruch in Cent.
* **‚Bei Facharzt … bis a 18‘** (Abs 3c): Die Entlohnungsstufe ist eine Zahl; bis 18 einschließlich 6 %, ab 19 3 %.
* **Drei Jahre nach der Bekanntgabe** (Abs 2): Ende der Frist nach § 903 ABGB wie in den übrigen Modulen.
* **Teilbeschäftigte.** Verwaltungsdienstzulage und Spitalsärztezulage sind für Vollbeschäftigte gerechnet; bei Teilzeit `none`. Die Pauschalen im
  Schema kp stehen ohne diese Einschränkung.
* **§ 41c** (‚soweit im Folgenden nicht anderes bestimmt wird‘): §§ 56 und 56a sind nur für Dienstverhältnisse von vor 2016 ohne
  Erklärung nach § 44 LB-GG gerechnet. Ob für später Aufgenommene im Schema kp etwas anderes gilt, ist nicht geprüft; dort `none`.
* **§ 42a:** Statt des Gehaltes Dienstklasse V Stufe 2 rechnet die Spitalsärztezulage mit dem Ersatzbetrag (`ersatzBetrag`).

## Rechtsprechung

Gesucht am 31. Dezember 2026 im RIS (Norm ‚Slbg LVBG 2000‘ bei VwGH und OGH; Suchwörter ‚Verwaltungsdienstzulage‘ in den
Entscheidungstexten des OGH): keine Entscheidung zu den §§ 56, 56a oder 70b.

## Befunde

* **Die §§ 56 und 56a rechnet das Modell nur für Dienstverhältnisse von vor 2016** ohne Erklärung nach § 44 LB-GG
  (`sbgZu_neu_nicht_gerechnet`).
* **Die Beträge im Gesetz sind veraltet:** 209,60 € stehen im Gesetz, seit 1. 7. 2026 sind es 295,20 € (`sbgZu_verwaltungsdienstzulage_hoeher`);
  die Leitungszulage im Schema kp ist 173,40 € statt 120 € (`sbgZu_kp_leitung`).
* **Pensionskasse ab Jahrgang 1963** und nach einem Jahr Dienst (`sbgZu_pensionskasse_grenzen`).

## Nicht modelliert

* § 56 Abs 1 (Verweis auf §§ 41 Abs 5 und 97 bis 112 L-BG), Abs 3d (Pflegezulage: Verordnung), die Verweisungen des Abs 4 auf
  §§ 75 bis 78 L-BG; § 56b.
* § 70b Abs 1 Z 1 bis 3 (Verträge des Landes), Abs 3a (2010 und 2011, vor der gelesenen Fassung), Abs 4 (freiwillige Beiträge).
-/

-- Modultabelle: §§ 56, 56a, 70b L-VBG 2000 mit Bezügeverordnung 2026 (Zulagen, Spitalsärztezulage, Pensionskasse) | `sbgZu_neu_nicht_gerechnet`, `sbgZu_kp_leitung`, `sbgZu_pensionskasse_grenzen`

namespace AustrianLawLean.SbgLVBG.Zulagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Kuendigungstermin (monatsfrist)

/-- Gilt am `stichtag` die gelesene Fassung? `ab` ist ihr Inkrafttreten; das Ende ist der 30. 6. 2027 (§ 87 Abs 34). -/
def inFassung (ab stichtag : Datum) : Bool := Datum.le ab stichtag && Datum.le stichtag ⟨2027, 6, 30⟩

/-! ## § 56 Abs 2: Anerkennung der Nebengebührenwerte -/

/-- § 41c: Der 8. Abschnitt (mit §§ 56 und 56a) gilt für vor dem 1. 1. 2016 begründete Dienstverhältnisse ohne wirksame Erklärung
nach § 44 LB-GG. `seit`: Beginn des Dienstverhältnisses zum Land.
@key 20000034/p41c -/
structure Verhaeltnis where
  seit : Datum
  erklaerungNach44 : Bool

def abschnitt8 (v : Verhaeltnis) : Bool := Datum.lt v.seit ⟨2016, 1, 1⟩ && !v.erklaerungNach44

/-- § 56 Abs 2 Satz 3: Ende der Frist, binnen derer die Summe schriftlich bestritten werden kann; `none`: § 56 nicht anwendbar
oder außerhalb der Fassung.
@key 20000034/p56/abs2/satz3 -/
def bestreitungsEnde (v : Verhaeltnis) (bekanntgabe : Datum) : Option Ende :=
  if inFassung ⟨2020, 8, 1⟩ bekanntgabe && abschnitt8 v then some (monatsfrist bekanntgabe 36) else none

/-! ## § 56 Abs 3: Verwaltungsdienstzulage -/

/-- Personenkreis: Entlohnungsschema I (ohne Erzieher) oder II. -/
inductive Schema where
  | eins (erzieher : Bool)
  | zwei
  | anderes
  deriving DecidableEq, Repr

/-- § 56 Abs 3: Wer bekommt die Zulage? -/
def zulageBerechtigt : Schema → Bool
  | .eins erzieher => !erzieher
  | .zwei => true
  | .anderes => false

/-- § 56 Abs 3 mit § 3 Abs 3 der Verordnung: Höhe in Cent je Monat, Vollbeschäftigte; `some 0`: kein Anspruch. `none`: früher als
1. 7. 2026, nach dem 30. 6. 2027, Teilbeschäftigung oder § 56 nicht anwendbar (§ 41c).
@key 20000034/p56/abs3
@key 20001601/p3/abs3 -/
def verwaltungsdienstzulage (v : Verhaeltnis) (stichtag : Datum) (s : Schema) (vollbeschaeftigt : Bool) : Option Nat :=
  if !inFassung ⟨2026, 7, 1⟩ stichtag || !abschnitt8 v || !vollbeschaeftigt then none
  else some (if zulageBerechtigt s then 29520 else 0)

/-! ## § 56 Abs 3a bis 3c: Spitalsärztezulage -/

/-- Personenkreise der Tabellen (Abs 3b). -/
inductive Arzt where
  | ersterOberarzt
  | oberarzt
  | facharzt
  | sekundararzt
  | inAusbildungFacharzt
  | inAusbildungAllgemeinmedizin
  | basisausbildung
  deriving DecidableEq, Repr

/-- § 56 Abs 3a: Anspruch auf die Spitalsärztezulage (Beschäftigte der SALK, ohne Führungskräfte und Stellvertreter des ärztlichen
Direktors).
@key 20000034/p56/abs3a/satz1 -/
def spitalsaerztezulage (v : Verhaeltnis) (stichtag : Datum) (arzt salk fuehrungskraft stellvertreterAerztlicherDirektor : Bool) :
    Option Bool :=
  if !inFassung ⟨2020, 8, 1⟩ stichtag || !abschnitt8 v then none
  else some (arzt && salk && !fuehrungskraft && !stellvertreterAerztlicherDirektor)

/-- § 56 Abs 3b Z 1: erster Teilbetrag, Prozentsatz in Hundertsteln des Gehaltes Dienstklasse V Stufe 2. ‚Sonstige Ärzte‘ sind die
in der Tabelle nicht genannten. -/
def satzZ1 : Arzt → Nat
  | .ersterOberarzt => 5635
  | .oberarzt => 4731
  | .facharzt => 3375
  | _ => 1149

/-- § 56 Abs 3b Z 1 Schlussteil: 9,59 Prozentpunkte für die genannten Kliniken, 20,93 bei Habilitation, außer wenn aus diesem Grund
schon eine Maßnahme nach § 59 erfolgte.
@key 20000034/p56/abs3b/z1/satz1
@key 20000034/p56/abs3b/z1/satz2 -/
def satzZ1Mit (a : Arzt) (klinik habilitation massnahme59 : Bool) : Nat :=
  satzZ1 a + (if klinik then 959 else 0) + (if habilitation && !massnahme59 then 2093 else 0)

/-- § 56 Abs 3b Z 2: zweiter Teilbetrag ab 1. 1. 2018, Hundertstel des Monatsentgelts ohne Zulagen.
@key 20000034/p56/abs3b/z2 -/
def satzZ2 : Arzt → Nat
  | .ersterOberarzt => 4779
  | .oberarzt => 4779
  | .facharzt => 4779
  | .sekundararzt => 5100
  | .inAusbildungFacharzt => 5315
  | .inAusbildungAllgemeinmedizin => 4565
  | .basisausbildung => 4565

/-- § 56 Abs 3c: Fachärzteanteil in Prozent des Gehaltes Dienstklasse V Stufe 2; nur Fachärzte (der Aufrufer gibt `facharzt`
nach dem ÄrzteG an).
@key 20000034/p56/abs3c -/
def satzFachaerzteanteil (facharzt : Bool) (entlohnungsstufe : Nat) : Nat :=
  if !facharzt then 0 else if entlohnungsstufe ≤ 18 then 6 else 3

/-- § 42a Abs 1 und 2 L-VBG mit § 4 der Verordnung: An die Stelle des Gehaltsansatzes Dienstklasse V Gehaltsstufe 2 tritt ab
1. 7. 2026 der Betrag von 3.518,20 € (Cent). -/
def ersatzBetrag : Nat := 351820

/-- Passt die Angabe `facharzt` zum Personenkreis? Fachärzte sind es immer, Sekundarärzte und Ärzte in Ausbildung nie. -/
def facharztMoeglich : Arzt → Bool → Bool
  | .ersterOberarzt, _ => true
  | .oberarzt, _ => true
  | .facharzt, f => f
  | _, f => !f

/-- Feststehender Anteil samt Fachärzteanteil in Cent, ohne Rundung, für Vollbeschäftigte. `entgelt`: Monatsentgelt ohne
Zulagen in Cent. `none` ohne Anspruch nach Abs 3a (`spitalsaerztezulage`), bei Teilbeschäftigung, bei unmöglicher Angabe
`facharzt` und vor dem 1. 7. 2026.
@key 20000034/p56/abs3a/satz2
@key 20000034/p56/abs3b/satz1
@key 20000034/p42a/abs1
@key 20001601/p4 -/
def zulageBetrag (v : Verhaeltnis) (stichtag : Datum) (arzt salk fuehrungskraft stellvertreter vollbeschaeftigt : Bool)
    (a : Arzt) (entgelt : Nat) (klinik habilitation massnahme59 facharzt : Bool) (stufe : Nat) : Option Rat :=
  if !inFassung ⟨2026, 7, 1⟩ stichtag || !vollbeschaeftigt || !facharztMoeglich a facharzt ||
      spitalsaerztezulage v stichtag arzt salk fuehrungskraft stellvertreter != some true then none
  else some (((ersatzBetrag * satzZ1Mit a klinik habilitation massnahme59 + entgelt * satzZ2 a +
    ersatzBetrag * satzFachaerzteanteil facharzt stufe * 100 : Nat) : Rat) / 10000)

/-! ## § 56 Abs 4: Pflegedienstzulage -/

/-- § 56 Abs 4: Gehobener Gesundheits- und Krankenpflegedienst: bis Stufe 10 die niedrigere, ab 11 die höhere. `none` für
andere Verwendungen.
@key 20000034/p56/abs4 -/
def hoeherePflegedienstzulage (v : Verhaeltnis) (stichtag : Datum) (gehobenePflege : Bool) (entlohnungsstufe : Nat) :
    Option Bool :=
  if !inFassung ⟨2020, 8, 1⟩ stichtag || !abschnitt8 v || !gehobenePflege then none else some (decide (11 ≤ entlohnungsstufe))

/-! ## § 56a: Schema kp -/

/-- § 56a Abs 1 mit § 6 Abs 2 der Verordnung: Leitung einer Kinderbetreuungseinrichtung, Cent je Monat; `none` bei null Gruppen,
außerhalb des Schemas kp, vor dem 1. 7. 2026 und nach dem 30. 6. 2027.
@key 20000034/p56a/abs1
@key 20001601/p6/abs2 -/
def leitungsZulage (v : Verhaeltnis) (stichtag : Datum) (schemaKp : Bool) (gruppen : Nat) : Option Nat :=
  if !inFassung ⟨2026, 7, 1⟩ stichtag || !abschnitt8 v || !schemaKp || gruppen = 0 then none
  else some (17340 + (gruppen - 1) * 5780)

/-- § 56a Abs 2 mit § 6 Abs 3 der Verordnung: Sonderkindergartenpädagogik, Cent je Monat; `none` ohne diese
Tätigkeit.
@key 20000034/p56a/abs2
@key 20001601/p6/abs3 -/
def sonderkindergartenZulage (v : Verhaeltnis) (stichtag : Datum) (taetigAlsSonderpaedagogik : Bool) : Option Nat :=
  if inFassung ⟨2026, 7, 1⟩ stichtag && abschnitt8 v && taetigAlsSonderpaedagogik then some 33240 else none

/-! ## § 70b: Pensionskasse -/

/-- § 70b Abs 1 und 2: Ist eine Pensionskassenzusage zu machen? `dienstMonate`: Mindestdauer ein Jahr.
@key 20000034/p70b/abs1/satz1
@key 20000034/p70b/abs2 -/
def pensionskassenzusage (stichtag geburt : Datum) (dienstMonate : Nat) (ausgenommenNachAbs2 : Bool) : Option Bool :=
  if !inFassung ⟨2024, 7, 1⟩ stichtag then none
  else some (Datum.le ⟨1963, 1, 1⟩ geburt && decide (12 ≤ dienstMonate) && !ausgenommenNachAbs2)

/-- § 70b Abs 3 Satz 2 und 3: Bemessungsgrundlage eines Monats in Cent, die Sonderzahlungen eines Jahres gleich verteilt.
@key 20000034/p70b/abs3/satz2
@key 20000034/p70b/abs3/satz3 -/
def bemessungsgrundlage (monatsentgelt zulagen sonderzahlungenJahr : Nat) : Rat :=
  ((monatsentgelt + zulagen : Nat) : Rat) + (sonderzahlungenJahr : Rat) / 12

/-- § 70b Abs 3 Satz 1: Dienstgeberbeitrag 1 %, ohne Rundung.
@key 20000034/p70b/abs3/satz1 -/
def dienstgeberbeitrag (stichtag : Datum) (grundlage : Rat) : Option Rat :=
  if !inFassung ⟨2024, 7, 1⟩ stichtag then none else some (grundlage / 100)

/-- § 70b Abs 3 Satz 4: Die Beiträge der ersten zwölf Monate werden mit dem Beitrag des 13. Monats entrichtet.
@key 20000034/p70b/abs3/satz4 -/
def faelligImMonat (stichtag : Datum) (dienstmonat : Nat) : Option Nat :=
  if !inFassung ⟨2024, 7, 1⟩ stichtag then none else some (if dienstmonat ≤ 13 then 13 else dienstmonat)

/-! ## Sätze -/

/-- Vor 2016 begonnen, ohne Erklärung nach § 44 LB-GG. -/
def altVertrag : Verhaeltnis := ⟨⟨2010, 1, 1⟩, false⟩

/-- § 41c: Für ab 2016 begonnene Dienstverhältnisse und solche mit Erklärung rechnet das Modell §§ 56 und 56a nicht. -/
theorem sbgZu_neu_nicht_gerechnet (v : Verhaeltnis) (h : abschnitt8 v = false) (t : Datum) (s : Schema) (b k : Bool) (g : Nat) :
    verwaltungsdienstzulage v t s b = none ∧ leitungsZulage v t k g = none ∧ bestreitungsEnde v t = none := by
  simp [verwaltungsdienstzulage, leitungsZulage, bestreitungsEnde, h]

/-- Die Zulage der Verordnung liegt über dem Betrag des Gesetzes, und bei Erziehern im Schema I besteht kein Anspruch. -/
theorem sbgZu_verwaltungsdienstzulage_hoeher :
    20960 < 29520 ∧ verwaltungsdienstzulage altVertrag ⟨2027, 1, 1⟩ (.eins false) true = some 29520 ∧
    verwaltungsdienstzulage altVertrag ⟨2027, 1, 1⟩ .zwei true = some 29520 ∧
    verwaltungsdienstzulage altVertrag ⟨2027, 1, 1⟩ (.eins true) true = some 0 ∧
    verwaltungsdienstzulage altVertrag ⟨2027, 1, 1⟩ .anderes true = some 0 ∧
    verwaltungsdienstzulage altVertrag ⟨2026, 6, 30⟩ .zwei true = none ∧ verwaltungsdienstzulage altVertrag ⟨2027, 7, 1⟩ .zwei true = none ∧
    verwaltungsdienstzulage altVertrag ⟨2027, 1, 1⟩ .zwei false = none := by decide

/-- Jede weitere Gruppe erhöht die Leitungszulage um 57,80 €. -/
theorem sbgZu_kp_leitung (v : Verhaeltnis) (hv : abschnitt8 v = true) (s : Datum) (g : Nat) (h : inFassung ⟨2026, 7, 1⟩ s = true) :
    leitungsZulage v s true (g + 1) = some (17340 + g * 5780) := by
  simp [leitungsZulage, h, hv]

theorem sbgZu_kp_beispiele :
    leitungsZulage altVertrag ⟨2027, 1, 1⟩ true 1 = some 17340 ∧ leitungsZulage altVertrag ⟨2027, 1, 1⟩ true 4 = some 34680 ∧
    leitungsZulage altVertrag ⟨2027, 1, 1⟩ true 0 = none ∧ leitungsZulage altVertrag ⟨2026, 6, 30⟩ true 2 = none ∧
    leitungsZulage altVertrag ⟨2027, 1, 1⟩ false 2 = none ∧
    sonderkindergartenZulage altVertrag ⟨2026, 7, 1⟩ true = some 33240 ∧
    sonderkindergartenZulage altVertrag ⟨2026, 7, 1⟩ false = none ∧
    sonderkindergartenZulage altVertrag ⟨2027, 7, 1⟩ true = none := by decide

/-- Jahrgang und Dienstzeit an den Grenzen. -/
theorem sbgZu_pensionskasse_grenzen :
    pensionskassenzusage ⟨2027, 1, 1⟩ ⟨1962, 12, 31⟩ 12 false = some false ∧
    pensionskassenzusage ⟨2027, 1, 1⟩ ⟨1963, 1, 1⟩ 12 false = some true ∧
    pensionskassenzusage ⟨2027, 1, 1⟩ ⟨1990, 1, 1⟩ 11 false = some false ∧
    pensionskassenzusage ⟨2027, 1, 1⟩ ⟨1990, 1, 1⟩ 12 true = some false ∧
    pensionskassenzusage ⟨2024, 6, 30⟩ ⟨1990, 1, 1⟩ 24 false = none := by decide

theorem sbgZu_beitrag_beispiele :
    bemessungsgrundlage 300000 0 600000 = 350000 ∧
    dienstgeberbeitrag ⟨2027, 1, 1⟩ (bemessungsgrundlage 300000 0 600000) = some 3500 ∧
    dienstgeberbeitrag ⟨2024, 6, 30⟩ (bemessungsgrundlage 300000 0 600000) = none ∧
    faelligImMonat ⟨2027, 1, 1⟩ 1 = some 13 ∧ faelligImMonat ⟨2027, 1, 1⟩ 12 = some 13 ∧
    faelligImMonat ⟨2027, 1, 1⟩ 13 = some 13 ∧ faelligImMonat ⟨2027, 1, 1⟩ 14 = some 14 := by decide +kernel

/-- Die Prozentsätze an den Grenzen: Erhöhungen, Sonstige Ärzte, Fachärzteanteil bei Stufe 18 und 19. -/
theorem sbgZu_saetze_beispiele :
    satzZ1Mit .oberarzt false false false = 4731 ∧ satzZ1Mit .oberarzt true false false = 5690 ∧
    satzZ1Mit .oberarzt false true false = 6824 ∧ satzZ1Mit .oberarzt false true true = 4731 ∧
    satzZ1 .sekundararzt = 1149 ∧ satzZ1 .basisausbildung = 1149 ∧ satzZ2 .inAusbildungFacharzt = 5315 ∧
    satzFachaerzteanteil true 18 = 6 ∧ satzFachaerzteanteil true 19 = 3 ∧ satzFachaerzteanteil false 1 = 0 ∧
    spitalsaerztezulage altVertrag ⟨2027, 1, 1⟩ true true false false = some true ∧
    spitalsaerztezulage altVertrag ⟨2027, 1, 1⟩ true true true false = some false ∧
    spitalsaerztezulage altVertrag ⟨2027, 1, 1⟩ true true false true = some false ∧
    spitalsaerztezulage altVertrag ⟨2027, 1, 1⟩ true false false false = some false ∧
    spitalsaerztezulage altVertrag ⟨2027, 1, 1⟩ false true false false = some false ∧
    hoeherePflegedienstzulage altVertrag ⟨2027, 1, 1⟩ true 10 = some false ∧
    hoeherePflegedienstzulage altVertrag ⟨2027, 1, 1⟩ true 11 = some true ∧
    hoeherePflegedienstzulage altVertrag ⟨2027, 1, 1⟩ false 11 = none ∧
    hoeherePflegedienstzulage altVertrag ⟨2020, 7, 31⟩ true 11 = none := by decide +kernel

/-- Ein Facharzt in Stufe 10 mit 3.000 € Monatsentgelt: 33,75 % und 6 % vom Ersatzbetrag, 47,79 % vom Entgelt. -/
theorem sbgZu_betrag_beispiel :
    zulageBetrag altVertrag ⟨2027, 1, 1⟩ true true false false true .facharzt 300000 false false false true 10 =
      some (((2832184500 : Nat) : Rat) / 10000) ∧
    zulageBetrag altVertrag ⟨2027, 1, 1⟩ true true true false true .facharzt 300000 false false false true 10 = none ∧
    zulageBetrag altVertrag ⟨2027, 1, 1⟩ true true false false false .facharzt 300000 false false false true 10 = none ∧
    zulageBetrag altVertrag ⟨2027, 1, 1⟩ true true false false true .sekundararzt 300000 false false false true 10 = none ∧
    zulageBetrag altVertrag ⟨2026, 6, 30⟩ true true false false true .facharzt 300000 false false false true 10 = none ∧
    zulageBetrag altVertrag ⟨2027, 7, 1⟩ true true false false true .facharzt 300000 false false false true 10 = none :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem sbgZu_bestreitung :
    bestreitungsEnde altVertrag ⟨2024, 1, 2⟩ = some (.am (Datum.toTag ⟨2027, 1, 4⟩)) ∧ bestreitungsEnde altVertrag ⟨2020, 7, 31⟩ = none ∧
    bestreitungsEnde ⟨⟨2016, 1, 1⟩, false⟩ ⟨2024, 1, 2⟩ = none ∧ bestreitungsEnde ⟨⟨2010, 1, 1⟩, true⟩ ⟨2024, 1, 2⟩ = none := by
  decide +kernel

example : leitungsZulage altVertrag ⟨2027, 2, 1⟩ true (2 + 1) = some (17340 + 2 * 5780) := sbgZu_kp_leitung _ (by decide) _ _ (by decide)

end AustrianLawLean.SbgLVBG.Zulagen
