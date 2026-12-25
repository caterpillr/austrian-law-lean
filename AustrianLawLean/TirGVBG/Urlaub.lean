import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Erholungsurlaub (§§ 74 bis 76, 78, 79)

Keine Rechtsauskunft. Siehe README.

Vertraglich Abweichendes (§ 101; günstigere Altvertragsregelungen nach § 157 Abs 2) ist nicht modelliert.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. Gilt für Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände. Für pädagogische Fachkräfte,
Assistenz-, Schulassistenz- und Freizeitpädagogik-Kräfte gelten die §§ 73 bis 81 mit Abweichungen (§§ 104, 111, 113, 114),
die hier nicht modelliert sind.

**§ 74 G-VBG (LTI40055646, in Kraft seit 1. September 2026).** Abs 1: „bis zum vollendeten 43. Lebensjahr 200 Dienststunden“,
„ab dem vollendeten 43. Lebensjahr 240 Dienststunden. Der Anspruch auf das höhere Urlaubsausmaß ist gegeben, wenn das
43. Lebensjahr im Lauf des Kalenderjahres vollendet wird.“ Abs 2: Im Eintrittsjahr „für jeden begonnenen Monat des
Dienstverhältnisses ein Zwölftel des jährlichen Urlaubsausmaßes. Hat das Dienstverhältnis in diesem Kalenderjahr
ununterbrochen mindestens sechs Monate gedauert, so gebührt das volle Urlaubsausmaß.“ Abs 3: Bei Karenzurlaub,
Außerdienststellung, Freistellung nach § 92a, ungerechtfertigter Abwesenheit oder Zeiten, in denen „eine Pension aus einer
gesetzlichen Pensionsversicherung aufgrund des Alters ohne aufrechtes Dienstverhältnis zur Gänze in Anspruch“ genommen wird,
gebührt Urlaub „in dem Ausmaß, das dem um diese Zeiten verkürzten Kalenderjahr entspricht“. Abs 4: Teile von Dienststunden
„sind sie auf volle Dienststunden aufzurunden.“ Abs 5: Bei einer Änderung des Beschäftigungsausmaßes ist das Ausmaß „dem
über das gesamte Kalenderjahr gemessenen durchschnittlichen Beschäftigungsausmaß“ neu zu berechnen.

**Frühere Fassung (LTI40050806, bis 31. August 2026):** dieselben Abs 1, 2, 4 und 5; Abs 3 ohne die Zeiten mit Alterspension.

**§ 75 G-VBG (LTI40043225, in Kraft seit 1. Jänner 2020).** 16 Dienststunden zusätzlich bei Rente nach den Versorgungsgesetzen,
Rente aus Dienstunfall oder Berufskrankheit, Begünstigten- oder Gleichstellungsbescheid; „bei einer Minderung der
Erwerbsfähigkeit von mindestens 30 v. H. auf 32 Dienststunden und von mindestens 50 v. H. auf 40 Dienststunden“; Blinde
„jedenfalls um 40 Dienststunden.“

**§ 76 Abs 2 G-VBG (LTI40046054, in Kraft seit 1. Jänner 2022).** „In den ersten sechs Monaten des Dienstverhältnisses darf der
Verbrauch des Erholungsurlaubes ein Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat des Dienstverhältnisses nicht
übersteigen.“

**§ 78 G-VBG (LTI40036090, in Kraft seit 1. Jänner 2014).** Krankheit während des Urlaubs: Dienststunden mit Dienstunfähigkeit
sind nicht anzurechnen, „wenn die Erkrankung länger als drei Kalendertage gedauert hat.“ Bei Verletzung der Melde- und
Nachweispflicht (Abs 2) oder bei Erkrankung durch eine dem Erholungszweck widersprechende Erwerbstätigkeit (Abs 3) ist Abs 1
nicht anzuwenden. Gilt nach Abs 4 auch für Unfälle.

**§ 79 G-VBG (LTI40049410, in Kraft seit 19. August 2023).** Abs 1: Verfall, wenn der Urlaub nicht „bis zum 31. Dezember des dem
Urlaubsjahr folgenden Kalenderjahres verbraucht“ ist; Abs 2: bei dienstlichen Gründen, Krankheit, Unfall oder
Beschäftigungsverbot „erst mit dem Ablauf des diesem Zeitpunkt folgenden Kalenderjahres“; Abs 3: um die Karenz hinausgeschoben;
Abs 4: „Der Verfall des Erholungsurlaubes tritt nicht ein, wenn es der Dienstgeber unterlassen hat, rechtzeitig und
unmissverständlich auf die Inanspruchnahme des Erholungsurlaubes durch den Vertragsbediensteten hinzuwirken.“

**Frühere Fassung (LTI40032266, bis 18. August 2023):** Verfallsfristen wie oben, ohne Abs 4.

**§ 150 G-VBG** (LTI40053722): Für Dienstverhältnisse, die vor dem 1. Jänner 2007 begründet wurden, ist § 55 Abs 1, 5 und 6 des
Landes-Vertragsbedienstetengesetzes (Stand 31. Dezember 2006) „weiter anzuwenden, sofern dem Vertragsbediensteten nach diesen
Bestimmungen bereits vor der Vollendung des 43. Lebensjahres ein Urlaubsausmaß von 240 Dienststunden gebührt.“

**Übergangsbestimmung zur Dienstrechts-Novelle 2026** (LGBl. Nr. 66/2026, Art. 12 Abs 2, wiedergegeben im Gesetzeskopf § 0, `LTI40032321`):
die Regelung zu den Zeiten mit Alterspension ist „erstmals für das Kalenderjahr 2027 anzuwenden“, bei an
Kinderbetreuungseinrichtungen Verwendeten ab dem 1. September 2026.

## Geltungsbeginn

Die Funktionen nehmen das Urlaubsjahr oder den Tag als `stichtag`. §§ 74 Abs 1, 2, 4 und 5 rechnen ab dem Urlaubsjahr 2025
(die Fassung LTI40050806 ist seit 1. August 2024 in Kraft, frühere wurden nicht gelesen), § 75 ab 2020, § 76 Abs 2 für
Dienstverhältnisse ab 2022, § 78 ab 2014, § 79 ab dem Urlaubsjahr 2012; die Verfallsregel des Abs 4 für Verfallstage ab dem
19. August 2023.

## Lesarten

* **Begonnene Monate:** Vom Beginn bis Jahresende sind es 13 minus Monat des Beginns; endet das Verhältnis früher, ist die Zahl
  Eingabe.
* **Sechs Monate:** Ab einem Beginn bis zum 1. Juli sind es bis zum 31. Dezember sechs volle Monate.
* **Kürzung nach Abs 3:** nach Kalendertagen des Urlaubsjahres.
* **Art. 12 Abs 2 der Novelle 2026:** Dass die dort genannte Bestimmung (Art. 4 Z 13 der Novelle) die Ergänzung des § 74 Abs 3
  ist, ist aus dem Zusammenhang geschlossen; der Wortlaut der Novelle wurde nicht gelesen.
* **Geburt am 1. Jänner:** Das 43. Lebensjahr ist dann am 31. Dezember des Vorjahres vollendet.
* **§ 75:** Die Erhöhung auf 32 und 40 Stunden setzt die Voraussetzungen des Abs 1 voraus; die Blindheit braucht sie nicht.

## Spannungen

### Verfall vor dem 19. August 2023 ohne Aufklärung
**Art:** Unionsrecht

**Wortlaut:** § 79 G-VBG in der Fassung LTI40032266: „Der Anspruch auf Erholungsurlaub verfällt, wenn der Vertragsbedienstete
den Erholungsurlaub nicht bis zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat.“

**Rechtsprechung:** EuGH 6. November 2018, C-684/16 (Max-Planck-Gesellschaft), ECLI:EU:C:2018:874: Art. 7 RL 2003/88 und
Art. 31 Abs 2 der Charta stehen dem automatischen Erlöschen ohne Prüfung entgegen, ob der Arbeitgeber zum Verbrauch in die Lage
versetzt hat. Die Übertragung auf § 79 ist **Anwendung**.

**Modell:** Für Verfallstage vor dem 19. August 2023 gibt `verfallen` für den Mindesturlaub ohne festgestellte Aufklärung
`offen` (`tir_verfall_vor_2023`); ab dann entscheidet Abs 4.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚G-VBG 2012‘ und ‚Gemeinde-Vertragsbedienstetengesetz 2012‘:
zu den §§ 74 bis 79 nichts gefunden.

## Befunde

* **Ganzes Jahr ab dem 43. Lebensjahr (`tir_urlaub_grenze`):** Anders als in der Steiermark zählt das Jahr, in dem das
  43. Lebensjahr vollendet wird, auch bei einem Geburtstag im Dezember.
* **Sechs Monate geben das volle Ausmaß (`tir_eintritt_grenze`):** Wer am 1. Juli anfängt, bekommt im Eintrittsjahr das volle
  Ausmaß, wer am 2. Juli anfängt, sechs Zwölftel.

## Nicht modelliert

* § 49: Bei Teilzeit gebührt das Ausmaß nach §§ 74 und 75 nur entsprechend der Wochendienstzeit; die Stunden hier gelten für
  Vollbeschäftigte.
* § 76 Abs 1 (Vereinbarung, Hälfte ungeteilt), § 77 (Vorgriff), § 80 (Unterbrechung, Mehrauslagen).
* § 74 Abs 3: welche Zeiten darunter fallen (Eingabe als Kalendertage); Zeiten mit Pension neben anderen Zeiten in 2026 sind
  nicht getrennt geführt.
* § 78 Abs 5 (Pflege eines Angehörigen), die Erkrankung im Ausland (ärztliche Bestätigung: Teil der Meldung).
* Das Urlaubsausmaß nach § 55 LVBG alt (§ 150): nur, ob es dem Grunde nach gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74, 75, 76 Abs 2, 78, 79, 150 G-VBG 2012 (Tirol) | `tir_urlaub_grenze`, `tir_eintritt_grenze`, `tir_verfall_grenze`

namespace AustrianLawLean.TirGVBG.Urlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 74 Abs 1 Satz 2: Kalenderjahr, ab dem 240 Stunden gebühren: das Jahr, in dem das 43. Lebensjahr vollendet wird. Die
Vollendung liegt am Tag vor dem 43. Geburtstag, bei einer Geburt am 1. Jänner also im Vorjahr. -/
def jahrMit240 (geburt : Datum) : Nat :=
  if geburt.monat = 1 ∧ geburt.tag = 1 then geburt.jahr + 42 else geburt.jahr + 43

/-- § 75: Erhöhung in Stunden. `voraussetzung`: eine der Voraussetzungen des Abs 1; `mde` in vom Hundert; `blind`. -/
def behindertenErhoehung (voraussetzung : Bool) (mde : Nat) (blind : Bool) : Nat :=
  if blind then 40
  else if voraussetzung = false then 0
  else if 50 ≤ mde then 40
  else if 30 ≤ mde then 32
  else 16

/-- § 150: Gilt für ein Dienstverhältnis das alte Urlaubsrecht des § 55 LVBG? `altAnspruch`: Nach dem alten Recht gebührten die
240 Stunden schon vor Vollendung des 43. Lebensjahres. `ja` heißt: weiter anzuwenden. -/
def altfall (beginn : Datum) (altAnspruch : Wertung) : Wertung :=
  if Datum.lt beginn ⟨2007, 1, 1⟩ then altAnspruch else .nein

/-- §§ 74 Abs 1, 75: jährliches Ausmaß in Stunden. `alt` ist `altfall` (§ 150): Nur wenn er feststehend nicht vorliegt, rechnet
diese Funktion (das alte Recht ist nicht gelesen). `none` für Urlaubsjahre vor 2025. Für §-75-Stunden gilt die Fassung ab
2020. -/
def jahresausmass (jahr : Nat) (geburt : Datum) (erhoehung : Nat) (alt : Wertung) : Option Nat :=
  if jahr < 2025 ∨ alt ≠ .nein then none
  else some ((if jahrMit240 geburt ≤ jahr then 240 else 200) + erhoehung)

/-- § 74 Abs 2 mit Abs 4: Ausmaß im Eintrittsjahr für `monate` begonnene Monate (höchstens zwölf), auf ganze Stunden
aufgerundet. `sechsMonate`: ununterbrochen mindestens sechs Monate im Kalenderjahr. -/
def anteil (jahresStunden monate : Nat) (sechsMonate : Bool) : Nat :=
  if sechsMonate then jahresStunden else (jahresStunden * min monate 12 + 11) / 12

/-- § 74 Abs 2: ununterbrochen mindestens sechs Monate vom Beginn bis zum letzten Tag `ende` im Kalenderjahr. -/
def sechsMonateImJahr (beginn ende : Datum) : Bool := Datum.le (Datum.plusMonate beginn 6) (Datum.folgetag ende)

/-- § 74 Abs 2: Eintrittsjahr, wenn das Dienstverhältnis über den 31. Dezember läuft (Beginn ab 2025, also kein Altfall). -/
def eintrittsjahr (beginn geburt : Datum) (erhoehung : Nat) : Option Nat :=
  (jahresausmass beginn.jahr geburt erhoehung (altfall beginn .nein)).map
    (anteil · (13 - beginn.monat) (sechsMonateImJahr beginn ⟨beginn.jahr, 12, 31⟩))

/-- § 74 Abs 3 mit Art. 12 Abs 2 LGBl. Nr. 66/2026: Zählen Zeiten mit voll bezogener Alterspension im Urlaubsjahr `jahr` als
Kürzungszeiten? Ab 2027 ja; 2026 nur für an Kinderbetreuungseinrichtungen Verwendete (ab 1. September); davor nein.
Annahme für 2026: Die eingegebenen Tage liegen ab dem 1. September. -/
def alterspensionKuerzt (jahr : Nat) (kinderbetreuung : Bool) : Bool :=
  decide (2027 ≤ jahr) || (kinderbetreuung && decide (jahr = 2026))

/-- § 74 Abs 3 mit Abs 4: Ausmaß, wenn das Urlaubsjahr um `tage` Kalendertage (von `jahrestage`) verkürzt ist, auf ganze
Stunden aufgerundet. Fällt das ganze Jahr aus, ist es null. -/
def gekuerzt (jahresStunden tage jahrestage : Nat) : Nat :=
  (jahresStunden * (jahrestage - tage) + jahrestage - 1) / jahrestage

/-- § 74 Abs 5 mit Abs 4: Ausmaß nach dem durchschnittlichen Beschäftigungsausmaß in vom Hundert, aufgerundet. -/
def nachBeschaeftigung (vollStunden durchschnittProzent : Nat) : Nat := (vollStunden * durchschnittProzent + 99) / 100

/-- § 76 Abs 2: Höchstverbrauch nach `begonnen` begonnenen Monaten als (Zähler, Nenner); `some none`: nach den ersten sechs
Monaten beschränkt Abs 2 nicht. `none` für Dienstverhältnisse, die vor 2022 begonnen haben. -/
def hoechstverbrauch (beginn : Datum) (jahresStunden begonnen : Nat) : Option (Option (Nat × Nat)) :=
  if Datum.lt beginn ⟨2022, 1, 1⟩ then none
  else if 6 < begonnen then some none
  else some (some (jahresStunden * begonnen, 12))

/-- § 78 Abs 1 bis 3: Werden die Stunden mit Dienstunfähigkeit nicht angerechnet? `krankTage` Kalendertage Erkrankung,
`schuldhaft` (vorsätzlich oder grob fahrlässig herbeigeführt), `meldungUndNachweis` nach Abs 2 erfüllt,
`erwerbstaetigkeit`: dem Erholungszweck widersprechende Tätigkeit, mit der die Erkrankung ursächlich zusammenhängt. `none`
vor 2014. -/
def nichtAngerechnet (stichtag : Datum) (krankTage : Nat) (schuldhaft : Wertung) (meldungUndNachweis erwerbstaetigkeit : Bool) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else some <|
    if krankTage ≤ 3 ∨ meldungUndNachweis = false ∨ erwerbstaetigkeit then .nein
    else match schuldhaft with
      | .ja => .nein
      | .offen => .offen
      | .nein => .ja

/-- § 79 Abs 1 bis 3: letzter Tag, an dem der Urlaub des Jahres `jahr` verbraucht werden kann. `verhindert`: Verbrauch aus den
Gründen des Abs 2 nicht möglich; `karenzTage`: Dauer der Karenz (Abs 3). `none` vor 2012. -/
def verfallstag (jahr : Nat) (verhindert : Bool) (karenzTage : Nat) : Option Datum :=
  if jahr < 2012 then none
  else some (Datum.plusTage ⟨jahr + (if verhindert then 2 else 1), 12, 31⟩ karenzTage)

/-- § 79 mit Abs 4 und, für Verfallstage vor dem 19. August 2023, EuGH C-684/16: Ist der Urlaub am `tag` verfallen?
`hingewirkt`: Der Dienstgeber hat rechtzeitig und unmissverständlich auf den Verbrauch hingewirkt. `mindesturlaub`: der
gefragte Teil gehört zu den ersten vier Wochen (nur für die alte Fassung von Bedeutung). -/
def verfallen (jahr : Nat) (verhindert : Bool) (karenzTage : Nat) (mindesturlaub : Bool) (hingewirkt : Wertung) (tag : Datum) :
    Option Wertung :=
  (verfallstag jahr verhindert karenzTage).map fun ende =>
    if Datum.le tag ende then .nein
    else if Datum.le ⟨2023, 8, 19⟩ ende then hingewirkt
    else if mindesturlaub = false then .ja
    else match hingewirkt with
      | .ja => .ja
      | _ => .offen

/-! ## Sätze -/

/-- Grenze beidseitig (§ 74 Abs 1): Wer am 31. Dezember 1983 geboren ist, hat 240 Stunden schon 2026; wer am 2. Jänner 1984
geboren ist, erst 2027; bei Geburt am 1. Jänner 1984 liegt die Vollendung am 31. Dezember 2026, also 240 schon 2026. -/
theorem tir_urlaub_grenze :
    jahresausmass 2026 ⟨1983, 12, 31⟩ 0 .nein = some 240 ∧ jahresausmass 2026 ⟨1984, 1, 2⟩ 0 .nein = some 200 ∧
    jahresausmass 2027 ⟨1984, 1, 2⟩ 0 .nein = some 240 ∧ jahresausmass 2026 ⟨1984, 1, 1⟩ 0 .nein = some 240 ∧
    jahresausmass 2024 ⟨1960, 1, 1⟩ 0 .nein = none := by
  decide

/-- Grenze beidseitig (§ 75): 29 v. H. ergeben 16 Stunden, 30 v. H. 32, 49 v. H. 32, 50 v. H. 40; ohne Voraussetzung nichts,
blind 40. -/
theorem tir_behinderten_grenzen :
    behindertenErhoehung true 29 false = 16 ∧ behindertenErhoehung true 30 false = 32 ∧
    behindertenErhoehung true 49 false = 32 ∧ behindertenErhoehung true 50 false = 40 ∧
    behindertenErhoehung false 80 false = 0 ∧ behindertenErhoehung false 0 true = 40 := by
  decide

/-- Grenze beidseitig (§ 74 Abs 2): Beginn am 1. Juli 2027: 240 Stunden volles Ausmaß; Beginn am 2. Juli: sechs Zwölftel,
120 Stunden. -/
theorem tir_eintritt_grenze :
    eintrittsjahr ⟨2027, 7, 1⟩ ⟨1980, 1, 1⟩ 0 = some 240 ∧ eintrittsjahr ⟨2027, 7, 2⟩ ⟨1980, 1, 1⟩ 0 = some 120 ∧
    eintrittsjahr ⟨2027, 12, 31⟩ ⟨2000, 5, 5⟩ 0 = some 17 := by
  decide +kernel

/-- § 74 Abs 2 und 4: Das Ausmaß im Eintrittsjahr ist nie größer als das Jahresausmaß. -/
theorem tir_anteil_hoechstens_jahr (h m : Nat) (s : Bool) : anteil h m s ≤ h := by
  unfold anteil
  split
  · exact Nat.le_refl _
  · have hm : min m 12 ≤ 12 := Nat.min_le_right _ _
    have : h * min m 12 ≤ h * 12 := Nat.mul_le_mul_left h hm
    omega

/-- Beispiel: Anwendung bei 240 Stunden und drei Monaten. -/
example : anteil 240 3 false ≤ 240 := tir_anteil_hoechstens_jahr 240 3 false

/-- § 74 Abs 3 und 4: ohne Ausfall das volle Ausmaß, ganzes Jahr null, 30 Tage von 365 bei 200 Stunden: 184 (183,56
aufgerundet). -/
theorem tir_kuerzung_beispiele :
    gekuerzt 200 0 365 = 200 ∧ gekuerzt 200 365 365 = 0 ∧ gekuerzt 200 30 365 = 184 := by decide

/-- Übergang LGBl. Nr. 66/2026: 2026 zählt die Alterspension nur bei Kinderbetreuungseinrichtungen, ab 2027 immer. -/
theorem tir_alterspension_uebergang :
    alterspensionKuerzt 2025 true = false ∧ alterspensionKuerzt 2026 false = false ∧
    alterspensionKuerzt 2026 true = true ∧ alterspensionKuerzt 2027 false = true := by decide

/-- Beispiel (§ 74 Abs 5 und § 76 Abs 2): 200 Stunden bei 60 v. H. sind 120; nach drei begonnenen Monaten dürfen 50 Stunden
verbraucht werden. -/
example : nachBeschaeftigung 200 60 = 120 ∧ hoechstverbrauch ⟨2027, 1, 1⟩ 200 3 = some (some (600, 12)) ∧
    hoechstverbrauch ⟨2027, 1, 1⟩ 200 7 = some none ∧
    hoechstverbrauch ⟨2021, 12, 31⟩ 200 3 = none := by decide

/-- § 150: Altfall nur vor 2007; im Altfall oder solange er offen ist, rechnet `jahresausmass` nicht. -/
example : altfall ⟨2006, 12, 31⟩ .ja = .ja ∧ altfall ⟨2007, 1, 1⟩ .ja = .nein ∧
    jahresausmass 2027 ⟨1970, 1, 2⟩ 0 .ja = none ∧ jahresausmass 2027 ⟨1970, 1, 2⟩ 0 .offen = none := by decide

/-- Grenze beidseitig (§ 78 Abs 1): drei Tage zählen an, vier nicht; ohne Meldung oder mit ursächlicher Erwerbstätigkeit
keine Gutschrift. -/
theorem tir_erkrankung_grenze :
    nichtAngerechnet ⟨2027, 7, 1⟩ 3 .nein true false = some .nein ∧
    nichtAngerechnet ⟨2027, 7, 1⟩ 4 .nein true false = some .ja ∧
    nichtAngerechnet ⟨2027, 7, 1⟩ 4 .nein false false = some .nein ∧
    nichtAngerechnet ⟨2027, 7, 1⟩ 4 .nein true true = some .nein ∧
    nichtAngerechnet ⟨2027, 7, 1⟩ 4 .offen true false = some .offen := by
  decide

/-- Grenze beidseitig (§ 79 Abs 1 bis 3): Urlaub 2027 bis 31. Dezember 2028, bei Verhinderung 2029, mit 30 Tagen Karenz bis
30. Jänner 2029. -/
theorem tir_verfall_grenze :
    verfallstag 2027 false 0 = some ⟨2028, 12, 31⟩ ∧ verfallstag 2027 true 0 = some ⟨2029, 12, 31⟩ ∧
    verfallstag 2027 false 30 = some ⟨2029, 1, 30⟩ ∧ verfallstag 2011 false 0 = none := by
  decide +kernel

/-- § 79 Abs 4: Ohne Hinwirken des Dienstgebers verfällt nach dem Verfallstag auch der Mehrurlaub nicht. -/
theorem tir_verfall_abs4 :
    verfallen 2027 false 0 false .nein ⟨2029, 1, 1⟩ = some .nein ∧
    verfallen 2027 false 0 true .ja ⟨2029, 1, 1⟩ = some .ja ∧
    verfallen 2027 false 0 true .offen ⟨2029, 1, 1⟩ = some .offen ∧
    verfallen 2027 false 0 true .ja ⟨2028, 12, 31⟩ = some .nein := by
  decide +kernel

/-- Verfallstage vor dem 19. August 2023 (Urlaub 2021, Ende 2022): der Mehrurlaub verfällt nach Wortlaut, der Mindesturlaub
ohne Aufklärung bleibt offen. -/
theorem tir_verfall_vor_2023 :
    verfallen 2021 false 0 false .nein ⟨2023, 1, 1⟩ = some .ja ∧
    verfallen 2021 false 0 true .nein ⟨2023, 1, 1⟩ = some .offen ∧
    verfallen 2021 false 0 true .ja ⟨2023, 1, 1⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.TirGVBG.Urlaub
