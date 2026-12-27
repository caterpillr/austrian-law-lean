import AustrianLawLean.BgldGO.Mandate
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Burgenländische Gemeindeordnung 2003: Befangenheit, Prüfungsausschuss, Ordnungsstrafen und Auflösung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, abgerufen am
27. Dezember 2026: § 49 (`LBG40018435`, seit 2. Oktober 2017), § 78 (`LBG40028818`, seit 12. Dezember 2025), § 92a
(`LBG40021533`, seit 1. Jänner 2020), § 93 (`LBG40018454`, seit 2. Oktober 2017). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 49 Abs 1 Z 1:** „a) sie selbst oder der Ehegatte, b) die Verwandten in gerader Linie und die Verwandten zweiten, dritten
  und vierten Grades in der Seitenlinie, c) die Verschwägerten in gerader Linie und die Verschwägerten zweiten Grades in der
  Seitenlinie, d) die Wahleltern und Wahlkinder und die Pflegeeltern und Pflegekinder“.
* **§ 49 Abs 3:** „Eine Befangenheit liegt nicht vor, wenn die im Abs. 1 genannten Organe an einem Verhandlungsgegenstand
  lediglich als Angehörige einer Berufs- oder Bevölkerungsgruppe beteiligt sind.“
* **§ 49 Abs 5:** „Die Bestimmungen über die Befangenheit gelten nicht 1. für Wahlen; 2. für die Erlassung von Verordnungen;“
* **§ 78 Abs 1:** „Gehört der Bürgermeister der stärksten Gemeinderatspartei an oder ist dieser zuzurechnen, so ist der Obmann
  des Prüfungsausschusses auf Vorschlag der zweitstärksten Gemeinderatspartei, der Obmannstellvertreter auf Vorschlag der
  stärksten Gemeinderatspartei zu bestellen.“
* **§ 78 Abs 7:** „Vor der Vorlage des Prüfungsausschussberichts bzw. des Minderheitsberichts an den Gemeinderat ist dem
  Bürgermeister und dem Gemeindekassier Gelegenheit zu geben innerhalb von zwei Wochen eine schriftliche Äußerung abzugeben.“
* **§ 92a Abs 1:** „Die Aufsichtsbehörde kann dem Bürgermeister bei wiederholten Ordnungswidrigkeiten im Verfahren, soweit
  nicht gerichtlich strafbar, Ordnungsstrafen bis zu 750 Euro auferlegen.“
* **§ 92a Abs 2:** „Nach Rechtskraft des Feststellungsbescheides kann die Aufsichtsbehörde eine Ordnungsstrafe mit Bescheid
  verhängen.“
* **§ 93 Abs 1:** „Die Landesregierung hat den Gemeinderat aufzulösen, wenn durch den Verzicht auf Mandate, allenfalls in
  Verbindung mit dem Enden von Mandaten aus anderen Gründen, die nicht mit Ersatzmitgliedern gemäß § 91 Gemeindewahlordnung
  1992 besetzt werden, die Zahl der verbleibenden Mitglieder des Gemeinderats unter die Hälfte der sich aus § 15 Abs. 1
  ergebenden Zahl sinkt.“
* **§ 93 Abs 2 und 6:** „Dieser Beschluss bedarf der Zweidrittelmehrheit.“ „Nach der Auflösung ist innerhalb von sechs Monaten
  die Neuwahl des Gemeinderats und des Bürgermeisters von der Landesregierung auszuschreiben.“

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag und gibt vor dem Beginn der gelesenen Fassung `none`; frühere Fassungen sind nicht gelesen.

## Lesarten

* **Zweidrittelmehrheit (§ 93 Abs 2).** Wovon, sagt der Satz nicht. Reichen die Stimmen für zwei Drittel aller Mitglieder, ja;
  reichen sie nicht für zwei Drittel der Anwesenden, nein; dazwischen `offen`.
* **Nur als Gruppenangehörige (§ 49 Abs 3).** Liegt zugleich ein anderer wichtiger Grund vor oder ist er offen, ist das
  Ergebnis `offen`.
* **Zurechnung (§ 78 Abs 1).** ‚Zuzurechnen‘ ist die Eingabe `buergermeisterBeiStaerkster`.
* **Äußerungsfrist (§ 78 Abs 7).** Die zwei Wochen laufen ab dem Tag der Gelegenheit.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Bgld 2003‘ §§ 49, 78, 92a, 93, sowie Suchworte
‚Burgenländische Gemeindeordnung UND Befangenheit‘): kein Treffer.

## Befunde

* **Keine Befangenheit bei Wahlen und Verordnungen** (`keine_befangenheit_bei_wahlen`), auch nicht für die eigene Person.
* **Pflichtauflösung nur mit Verzicht** (`aufloesung_pflicht_haelfte`): § 93 Abs 1 Satz 2 greift nur, wenn das Absinken
  durch den Verzicht auf Mandate eintritt.

## Nicht modelliert

* § 49 Abs 2, 4, 6 und 7 (Auskunftsbeiziehung, Beschlussunfähigkeit, Tätigkeiten außerhalb der Kollegialorgane); Z 3 und 4 des
  Abs 1 (Bevollmächtigte, Berufungsverfahren) sind Eingaben.
* § 78 Abs 2 bis 6 und 8 (Prüfungen, Sitzungen, Akteneinsicht), Sitzzahl des Ausschusses nach d'Hondt.
* § 92a Abs 1 Z 1 bis 14 (welche Handlungen Ordnungswidrigkeiten sind) und das Verfahren der Feststellung.
* § 93 Abs 1 Satz 1 (Auflösung nach Ermessen bei Arbeitsunfähigkeit und anderen Gründen).
* § 93 Abs 3 bis 5 und 7 (Amt des Bürgermeisters, Beirat, Regierungskommissär, Kosten), Befristete COVID-19-Sonderregeln.
-/

-- Modultabelle: §§ 49, 78, 92a, 93 BgldGO (Burgenland) | `befangen_seitenlinie`, `obmann_opposition`, `aufloesung_pflicht_haelfte`

namespace AustrianLawLean.BgldGO.Kontrolle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der gelesenen Fassung der §§ 49 und 93. -/
def beginn49 : Datum := ⟨2017, 10, 2⟩

/-- Beginn der gelesenen Fassung des § 78. -/
def beginn78 : Datum := ⟨2025, 12, 12⟩

/-- Beginn der gelesenen Fassung des § 92a. -/
def beginn92a : Datum := ⟨2020, 1, 1⟩

/-! ## § 49: Befangenheit -/

/-- Wer an der Sache beteiligt ist, vom Mitglied aus gesehen (§ 49 Abs 1 Z 1 und 2). -/
inductive Beteiligter where
  /-- Selbst, Ehegatte, eingetragener Partner, Wahl- oder Pflegeeltern oder -kinder, Lebensgemeinschaft. -/
  | nahe
  /-- Kinder und Enkel des Lebensgefährten im Verhältnis zum anderen (Z 1 lit e). -/
  | kindOderEnkelDesLebensgefaehrten
  /-- Mündel oder Pflegebefohlene (Z 2). -/
  | muendelOderPflegebefohlen
  | verwandtGerade
  | verwandtSeite (grad : Nat)
  | verschwaegertGerade
  | verschwaegertSeite (grad : Nat)
  | andere
  deriving DecidableEq, Repr

/-- § 49 Abs 1 Z 1 und 2: Begründet diese Beteiligung für sich Befangenheit? -/
def befangenheitsnaehe : Beteiligter → Bool
  | .nahe | .kindOderEnkelDesLebensgefaehrten | .muendelOderPflegebefohlen | .verwandtGerade | .verschwaegertGerade => true
  | .verwandtSeite g => decide (2 ≤ g ∧ g ≤ 4)
  | .verschwaegertSeite g => decide (g = 2)
  | .andere => false

/-- Der Verhandlungsgegenstand, soweit § 49 Abs 5 daran anknüpft. -/
inductive Gegenstand where
  | sache
  | wahl
  | verordnung
  | absetzungOderMisstrauen
  | abberufungAusschussOderOrtsvorsteher
  deriving DecidableEq, Repr

/-- § 49 Abs 1, 3 und 5: Ist das Mitglied ausgeschlossen? nurGruppe: nur als Angehörige einer Berufs- oder
Bevölkerungsgruppe beteiligt; sonstigerGrund: ein anderer wichtiger Grund (Abs 1 Z 5), auch Z 3 und 4. -/
def befangen (stichtag : Datum) (g : Gegenstand) (b : Beteiligter) (nurGruppe : Bool) (sonstigerGrund : Wertung) :
    Option Wertung :=
  seit beginn49 stichtag
    (if g ≠ .sache then .nein
     else if nurGruppe then (if sonstigerGrund = .nein then .nein else .offen)
     else if befangenheitsnaehe b then .ja else sonstigerGrund)

/-! ## § 78: Prüfungsausschuss -/

/-- Partei, die einen Vorschlag macht. -/
inductive Vorschlagende where
  | staerkste
  | zweitstaerkste
  deriving DecidableEq, Repr

/-- § 78 Abs 1: Vorschlag für den Obmann und für den Stellvertreter. buergermeisterBeiStaerkster: der Bürgermeister gehört der
stärksten Gemeinderatspartei an oder ist ihr zuzurechnen. `some none`, wenn nur eine Partei vertreten ist (dafür sagt der
Text nichts). -/
def vorschlaege (stichtag : Datum) (parteien : Nat) (buergermeisterBeiStaerkster : Bool) :
    Option (Option (Vorschlagende × Vorschlagende)) :=
  seit beginn78 stichtag
    (if parteien < 2 then none
     else some (if buergermeisterBeiStaerkster then (.zweitstaerkste, .staerkste) else (.staerkste, .zweitstaerkste)))

/-- § 78 Abs 1: Darf die Person Mitglied sein? Nötig ist die Mitgliedschaft im Gemeinderat (‚aus seiner Mitte‘); ausgeschlossen sind Vorstandsmitglieder, der Kassier, der Ortsvorsteher mit
Anordnungsrecht und Gemeindebedienstete. -/
def pruefungsausschussFaehig (stichtag : Datum) (gemeinderat vorstand kassier ortsvorsteherMitAnordnung bediensteter : Bool) :
    Option Bool :=
  seit beginn78 stichtag (gemeinderat && !(vorstand || kassier || ortsvorsteherMitAnordnung || bediensteter))

/-- § 78 Abs 7: schriftliche Äußerung innerhalb von zwei Wochen ab der Gelegenheit. -/
def aeusserungRechtzeitig (gelegenheit aeusserung : Datum) : Option Wertung :=
  seit beginn78 gelegenheit (binnenTagen gelegenheit aeusserung 14)

/-! ## § 92a: Ordnungsstrafen -/

/-- § 92a Abs 1 und 2: Kann die Aufsichtsbehörde eine Ordnungsstrafe in Höhe von betrag (Cent) verhängen? Sie braucht
Wiederholung, keine gerichtliche Strafbarkeit, einen rechtskräftigen Feststellungsbescheid und höchstens 750 Euro. -/
def ordnungsstrafeZulaessig (stichtag : Datum) (wiederholt gerichtlichStrafbar feststellungRechtskraeftig : Bool) (betrag : Nat) :
    Option Bool :=
  seit beginn92a stichtag (wiederholt && !gerichtlichStrafbar && feststellungRechtskraeftig && decide (betrag ≤ 75000))

/-! ## § 93: Auflösung -/

/-- § 93 Abs 1 Satz 2: Pflicht der Landesregierung zur Auflösung, wenn die verbleibenden Mitglieder unter die Hälfte der Zahl
des § 15 Abs 1 (nach den Wahlberechtigten bei der Ausschreibung) sinken und dies durch Verzicht auf Mandate geschieht
(durchVerzicht: allenfalls zusammen mit anderen Gründen). verbleibend zählt nach der Besetzung mit Ersatzmitgliedern. Die
Auflösung nach Satz 1 (‚kann‘) ist hier nicht erfasst. -/
def aufloesungPflicht (stichtag : Datum) (durchVerzicht : Bool) (verbleibend wahlberechtigte : Nat) : Option (Option Bool) :=
  seit beginn49 stichtag
    ((Mandate.gemeinderaete stichtag wahlberechtigte).map (fun n => durchVerzicht && decide (2 * verbleibend < n)))

/-- § 93 Abs 2: Selbstauflösung mit Zweidrittelmehrheit (*Lesart* zur Bezugsgröße, siehe Kopf). -/
def selbstaufloesung (stichtag : Datum) (ja anwesend mitglieder : Nat) : Option Wertung :=
  seit beginn49 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja then .offen
     else if mindestensZweiDrittel ja mitglieder then .ja
     else if mindestensZweiDrittel ja anwesend then .offen else .nein)

/-- § 93 Abs 6: Ausschreibung der Neuwahl innerhalb von sechs Monaten nach der Auflösung. -/
def neuwahlAusschreibungRechtzeitig (aufloesung ausschreibung : Datum) : Option Wertung :=
  seit beginn49 aufloesung (binnenMonaten aufloesung ausschreibung 6)

/-! ## Sätze -/

/-- § 49 Abs 1 Z 1 lit b: in der Seitenlinie zweiter bis vierter Grad, der fünfte nicht; verschwägert nur der zweite. -/
theorem befangen_seitenlinie :
    befangenheitsnaehe (.verwandtSeite 2) = true ∧ befangenheitsnaehe (.verwandtSeite 4) = true ∧
    befangenheitsnaehe (.verwandtSeite 5) = false ∧ befangenheitsnaehe (.verschwaegertSeite 2) = true ∧
    befangenheitsnaehe (.verschwaegertSeite 3) = false ∧ befangenheitsnaehe .verwandtGerade = true := by decide

/-- Ausgewiesen (entfaltet nur die Definition). § 49 Abs 5: Bei Wahlen und Verordnungen gibt es keine Befangenheit, auch nicht für die eigene Person. -/
theorem keine_befangenheit_bei_wahlen (s : Wertung) (b : Beteiligter) (n : Bool) :
    befangen ⟨2026, 3, 1⟩ .wahl b n s = some .nein ∧ befangen ⟨2026, 3, 1⟩ .verordnung b n s = some .nein := by
  cases b <;> cases n <;> cases s <;> exact ⟨rfl, rfl⟩

example : befangen ⟨2026, 3, 1⟩ .sache (.verwandtSeite 3) false .nein = some .ja ∧
    befangen ⟨2026, 3, 1⟩ .sache .andere false .offen = some .offen ∧
    befangen ⟨2026, 3, 1⟩ .sache .nahe true .nein = some .nein ∧
    befangen ⟨2026, 3, 1⟩ .sache .andere true .ja = some .offen ∧
    befangen ⟨2026, 3, 1⟩ .sache .muendelOderPflegebefohlen false .nein = some .ja := by decide +kernel

/-- § 78 Abs 1: Gehört der Bürgermeister zur stärksten Partei, führt die zweitstärkste den Obmann, sonst die stärkste. -/
theorem obmann_opposition :
    vorschlaege ⟨2026, 3, 1⟩ 2 true = some (some (.zweitstaerkste, .staerkste)) ∧
    vorschlaege ⟨2026, 3, 1⟩ 2 false = some (some (.staerkste, .zweitstaerkste)) ∧
    vorschlaege ⟨2026, 3, 1⟩ 1 true = some none := by decide +kernel

/-- § 78 Abs 1: jeder der vier Gründe schließt aus. -/
example : pruefungsausschussFaehig ⟨2026, 3, 1⟩ true false false false false = some true ∧
    pruefungsausschussFaehig ⟨2026, 3, 1⟩ false false false false false = some false ∧
    pruefungsausschussFaehig ⟨2026, 3, 1⟩ true true false false false = some false ∧
    pruefungsausschussFaehig ⟨2026, 3, 1⟩ true false true false false = some false ∧
    pruefungsausschussFaehig ⟨2026, 3, 1⟩ true false false true false = some false ∧
    pruefungsausschussFaehig ⟨2026, 3, 1⟩ true false false false true = some false := by decide +kernel

/-- § 78 Abs 7: zwei Wochen ab Montag, dem 4. Jänner 2027. -/
example : aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

/-- § 92a: 750 Euro ja, ein Cent mehr nicht; ohne Rechtskraft, bei gerichtlicher Strafbarkeit oder beim ersten Mal nie. -/
example : ordnungsstrafeZulaessig ⟨2026, 3, 1⟩ true false true 75000 = some true ∧
    ordnungsstrafeZulaessig ⟨2026, 3, 1⟩ true false true 75001 = some false ∧
    ordnungsstrafeZulaessig ⟨2026, 3, 1⟩ true false false 10000 = some false ∧
    ordnungsstrafeZulaessig ⟨2026, 3, 1⟩ true true true 10000 = some false ∧
    ordnungsstrafeZulaessig ⟨2026, 3, 1⟩ false false true 10000 = some false := by decide +kernel

/-- § 93 Abs 1: Bei 19 Mandaten (1 200 Wahlberechtigte) muss aufgelöst werden, wenn durch Verzicht 9 verbleiben, nicht bei 10
und nicht, wenn kein Verzicht mitwirkt. -/
theorem aufloesung_pflicht_haelfte :
    aufloesungPflicht ⟨2026, 3, 1⟩ true 9 1200 = some (some true) ∧
    aufloesungPflicht ⟨2026, 3, 1⟩ true 10 1200 = some (some false) ∧
    aufloesungPflicht ⟨2026, 3, 1⟩ false 9 1200 = some (some false) := by
  decide +kernel

/-- § 93 Abs 2: 13 von 19 reichen, 12 von 18 Anwesenden bleiben offen, 11 reichen nicht. -/
example : selbstaufloesung ⟨2026, 3, 1⟩ 13 19 19 = some .ja ∧ selbstaufloesung ⟨2026, 3, 1⟩ 12 18 19 = some .offen ∧
    selbstaufloesung ⟨2026, 3, 1⟩ 11 19 19 = some .nein := by decide +kernel

/-- § 93 Abs 6: sechs Monate nach dem 1. März 2027. -/
example : neuwahlAusschreibungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    neuwahlAusschreibungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .nein := by decide +kernel

/-- Vor dem Beginn der gelesenen Fassung sagt das Modell nichts. -/
example : befangen ⟨2017, 10, 1⟩ .sache .nahe false .ja = none ∧ vorschlaege ⟨2025, 12, 11⟩ 2 true = none ∧
    ordnungsstrafeZulaessig ⟨2019, 12, 31⟩ true false true 10000 = none := by decide +kernel

end AustrianLawLean.BgldGO.Kontrolle
