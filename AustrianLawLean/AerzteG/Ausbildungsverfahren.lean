import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Ausbildungsstellenverwaltung, Gebühren, Zuständigkeit, Visitationen (§§ 13a bis 13e)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 13a (`NOR40260689`), § 13b (`NOR40279700`), § 13c (`NOR40260690`), § 13d (`NOR40250639`), § 13e (`NOR40260696`).
Geltung: § 13a Abs 2 und 3, § 13c Abs 1, 3 und 6 bis 8, § 13e Abs 1 und 8 in dieser Form seit 1. Juni 2026 (§ 263
Abs 3), § 13b seit dem Tag nach der Kundmachung der Novelle BGBl. I Nr. 65/2026. Frühere Fassungen rechnet das Modul
nicht.

Zitate:
* **§ 13a Abs 3** (Auszug): „innerhalb eines Monats ab Eintritt des aus- oder weiterbildungsbezogenen Meldegrundes
  (Beginn, Ausmaßänderung, Wechsel, Unterbrechung oder Abschluss) schriftlich durch Dateneingabe“.
* **§ 13c Abs 7:** „Über Beschwerden gegen Bescheide der Landeshauptfrau/des Landeshauptmanns in den Verfahren gemäß
  §§ 6a, 9, 10, 11a Abs. 2, §§ 12, 12a, 13, 38, § 235 Abs. 4 und § 261 Abs. 2 und 3 entscheidet das
  Bundesverwaltungsgericht.“
* **§ 13e Abs 1** (Auszug): „Die Landeshauptfrau/Der Landeshauptmann hat die Qualität der ärztlichen Aus- und
  Weiterbildung“ […] „zu überprüfen, sofern dies 1. als anlassbezogene Visitation“ […] „erforderlich ist.“

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027): zu §§ 13a bis 13e je 0 Treffer. VwGH ebenso je 0 Treffer. VfGH nicht
abgefragt.

## Spannungen

### § 13a Abs 2 Z 13 verweist auf § 258 Abs 1

**Art:** Wortlaut. **Wortlaut:** „Ausbildungsstellen in Ausbildungseinrichtungen für die Ausbildung zur Ärztin/zum Arzt für
Allgemeinmedizin gemäß § 258 Abs. 1“; § 258 Abs 1 regelt den ersten Antritt zur fachärztlichen Prüfung, die weiter
anerkannten Einrichtungen stehen in § 261 Abs 1, den auch § 13a Abs 3 nennt. **Modell:** Das Modell rechnet den
Datenkatalog nicht.

### § 13e Abs 1 verweist für den Mangel auf § 9 Abs 6

**Art:** Wortlaut. **Wortlaut:** Bei einem Mangel ist „gemäß § 6a Abs. 5, § 9 Abs. 6, § 10 Abs. 8, § 11b Abs. 9“ und
den Praxisparagraphen vorzugehen; § 9 Abs 6 regelt die Einschränkung des Anerkennungsausmaßes, die Zurücknahme steht in
§ 9 Abs 5. **Modell:** Das Modell gibt die genannte Stelle nicht als Ergebnis aus.

### § 13e Abs 5 nennt die Anregungsrechte in Abs 2 und 3

**Art:** Wortlaut. **Wortlaut:** „Die Anregungs- und Teilnahmerechte gemäß Abs. 2 und 3 werden dadurch nicht berührt“;
das Anregungsrecht steht in Abs 4, die Einladung zur Teilnahme in Abs 3. **Modell:** Das Modell rechnet die
Anregungsrechte nicht.

## Annahmen

* Die Meldefrist von einem Monat ab dem Meldegrund rechnet das Modell nach `Grundlagen/Fristende`: Fällt ihr letzter Tag
  auf einen freien Tag, ist zwischen beiden Lesarten (mit und ohne Verschiebung) offen.
* Ob eine Visitation erforderlich ist, ist Wertung.

## Nicht modelliert

* Die Daten der Verwaltung im Einzelnen, Datenschutzrollen, Amtshilfe, Berichte und Verordnungsermächtigungen.
* Das Definitionenhandbuch (§ 13d).

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p13a/abs1: Zweck und Applikation der Ausbildungsstellenverwaltung`
* `@nicht-modelliert 10011138/p13a/abs2: Katalog der gespeicherten Daten; die meldepflichtigen Ereignisse stehen in Abs 3`
* `@nicht-modelliert 10011138/p13a/abs4: datenschutzrechtliche Verantwortlichkeit`
* `@nicht-modelliert 10011138/p13b: Ermächtigung zu Gebührenverordnungen; die Höhe steht in der nicht gelesenen Verordnung`
* `@nicht-modelliert 10011138/p13c/abs2: Zuständigkeit der Ärztekammer für Verzeichnisse`
* `@nicht-modelliert 10011138/p13c/abs4: Amtshilfe der Ärztekammer`
* `@nicht-modelliert 10011138/p13c/abs5: Datenverarbeitung und Löschung durch die Landeshauptleute`
* `@nicht-modelliert 10011138/p13c/abs6/satz2: Verordnungsermächtigung zur Einhebung (Zeitpunkt der Entrichtung)`
* `@nicht-modelliert 10011138/p13c/abs6/satz3: Einhebung durch die Landeshauptleute und Zweckbindung`
* `@nicht-modelliert 10011138/p13c/abs8: jährlicher Bericht an den Minister`
* `@nicht-modelliert 10011138/p13d: Inhalt und Kundmachung des Definitionenhandbuchs`
* `@nicht-modelliert 10011138/p13e/abs2: Prüfinhalt und Schablonen; die Leistungsvoraussetzungen rechnen die Anerkennungsfunktionen`
* `@nicht-modelliert 10011138/p13e/abs3: Einladung zur Teilnahme an der Visitation`
* `@nicht-modelliert 10011138/p13e/abs4: Anregungsrecht der Kammern`
* `@nicht-modelliert 10011138/p13e/abs5: Übertragung auf die Bezirksverwaltungsbehörde, Ermessen der Landeshauptleute`
* `@nicht-modelliert 10011138/p13e/abs7: jährlicher Bericht an den Minister`
* `@nicht-modelliert 10011138/p13e/abs8: Verordnungsermächtigung zu Visitationen`
-/

-- Modultabelle: §§ 13a, 13c, 13e ÄrzteG (Monatsmeldung, Gebühren, Rechtsweg, Visitation) | `aerzteg_meldung_ein_monat`, `aerzteg_visitation_nur_erforderlich`

namespace AustrianLawLean.AerzteG.Ausbildungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p13a/abs3/satz1, 10011138/p13a/abs3/z1-5, 10011138/p13a/abs3/s1/satz1
    § 13a Abs 3: Rechtzeitige Meldung eines Beginns, einer Änderung, eines Wechsels, einer Unterbrechung oder eines
    Abschlusses innerhalb eines Monats ab dem Meldegrund. Vor dem Meldegrund ist offen. -/
def meldungRechtzeitig (ereignis meldung : Datum) : Wertung :=
  if Datum.lt meldung ereignis then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ereignis 1) meldung

/-- @key 10011138/p13a/abs3/s1/satz2, 10011138/p13a/abs3/s1/satz3
    § 13a Abs 3: Auch Einrichtungen nach § 235 Abs 4 und § 261 Abs 1 melden so; Lehr- und Lehrgruppenpraxen dürfen auch
    auf andere Weise schriftlich melden. -/
def meldeFormZulaessig (schriftlich inApplikation lehrpraxisOderGruppenpraxis : Bool) : Bool :=
  schriftlich && (inApplikation || lehrpraxisOderGruppenpraxis)

/-- Die Behörde oder Stelle der §§ 13c Abs 1 und 7. -/
inductive Stelle where
  /-- Landeshauptfrau oder Landeshauptmann. -/
  | landeshauptmann
  /-- Bundesverwaltungsgericht. -/
  | bundesverwaltungsgericht
  deriving DecidableEq, Repr

/-- @key 10011138/p13c/abs1, 10011138/p13c/abs7
    § 13c Abs 1 und 7: Über Anerkennung und Visitation entscheidet die Landeshauptfrau, über Beschwerden gegen ihre
    Bescheide das Bundesverwaltungsgericht. -/
def entscheidetInStufe (beschwerde : Bool) : Stelle :=
  if beschwerde then .bundesverwaltungsgericht else .landeshauptmann

/-- @key 10011138/p13c/abs3/satz1, 10011138/p13c/abs3/satz2
    § 13c Abs 3: Die Ärztekammer hat als Beteiligte Gelegenheit zur Stellungnahme in angemessener Frist, und die
    verfahrensbeendende Erledigung ist ihr unverzüglich zuzustellen. -/
def kammerBeteiligungGewahrt (stellungnahmeEingeraeumt erledigungZugestellt : Bool) : Bool :=
  stellungnahmeEingeraeumt && erledigungZugestellt

/-- Wie ein Verfahren eingeleitet wurde. -/
inductive Einleitung where
  /-- Auf Antrag: die Antragstellenden zahlen. -/
  | antrag
  /-- Von Amts wegen: die Parteien zahlen. -/
  | amtswegig
  deriving DecidableEq, Repr

/-- @key 10011138/p13c/abs6/satz1
    § 13c Abs 6 Satz 1: Gebühren und Auslagen nach dem Verordnungstarif zahlen die Antragstellenden, bei amtswegiger
    Einleitung die Parteien. -/
def gebuehrenpflichtig (e : Einleitung) (antragsteller partei : Bool) : Bool :=
  match e with
  | .antrag => antragsteller
  | .amtswegig => partei

/-- @key 10011138/p13e/abs1/satz1, 10011138/p13e/abs1/s1, 10011138/p13e/abs1/z1, 10011138/p13e/abs1/z2
    § 13e Abs 1: Visitation, sofern sie erforderlich ist: anlassbezogen (Anerkennungsverfahren oder Beschwerde) oder
    stichprobenbezogen nach Zufallsauswahl. Ohne Anlass und Auswahl sagt die Stelle nichts. -/
def visitationGeboten (anerkennungsverfahren beschwerde stichprobeAusgewaehlt : Bool) (erforderlich : Wertung) : Wertung :=
  if anerkennungsverfahren || beschwerde || stichprobeAusgewaehlt then erforderlich else .offen

/-- @key 10011138/p13e/abs6
    § 13e Abs 6: Die Einrichtung hat Zutritt zu gestatten, Einsicht zu gewähren und Auskünfte zu erteilen. -/
def visitationsMitwirkung (zutritt einsicht auskunft : Bool) : Bool :=
  zutritt && einsicht && auskunft

/-- Die Meldung ist bis einen Monat nach dem Ereignis rechtzeitig: 15. März, 15. April. -/
theorem aerzteg_meldung_ein_monat :
    meldungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 15⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 4, 16⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 4, 2⟩ ⟨2027, 5, 2⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 4, 2⟩ ⟨2027, 5, 3⟩ = .offen := by
  decide +kernel

/-- Visitiert wird nur, wenn es erforderlich ist. -/
theorem aerzteg_visitation_nur_erforderlich :
    visitationGeboten true false false .ja = .ja ∧ visitationGeboten false true false .ja = .ja ∧
    visitationGeboten false false true .ja = .ja ∧ visitationGeboten true false false .nein = .nein ∧
    visitationGeboten false false false .ja = .offen := by
  decide

example :
    meldeFormZulaessig true true false = true ∧ meldeFormZulaessig true false false = false ∧
    meldeFormZulaessig true false true = true ∧ meldeFormZulaessig false true true = false ∧
    entscheidetInStufe true = .bundesverwaltungsgericht ∧ entscheidetInStufe false = .landeshauptmann ∧
    kammerBeteiligungGewahrt true true = true ∧ kammerBeteiligungGewahrt false true = false ∧
    kammerBeteiligungGewahrt true false = false ∧
    gebuehrenpflichtig .antrag true false = true ∧ gebuehrenpflichtig .antrag false true = false ∧
    gebuehrenpflichtig .amtswegig false true = true ∧ gebuehrenpflichtig .amtswegig true false = false ∧
    visitationsMitwirkung true true true = true ∧ visitationsMitwirkung false true true = false ∧
    visitationsMitwirkung true false true = false ∧ visitationsMitwirkung true true false = false := by
  decide

/-- Eine Meldung am Tag des Meldegrundes ist rechtzeitig, eine davor offen. -/
example :
    meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen := by
  decide +kernel

end AustrianLawLean.AerzteG.Ausbildungsverfahren
