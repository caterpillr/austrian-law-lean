import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# Kärntner Prostitutionsgesetz – K-PRG (Verfahren: Schließung, Änderung des Betriebes, Überprüfung, Übergang 1990)

Fassung: RIS, Landesrecht konsolidiert Kärnten, „Fassung vom 25.12.2026“; Gesetzesnummer 10000126. Dokumentnummern:
§ 10 LKT40009548, § 11 LKT40009549 (je in Kraft seit 1. Jänner 2014), § 17 LKT12001598. Abgefragt am 25. Dezember 2026.

§ 10 Abs 1 K-PRG: „Der Bürgermeister hat die Schließung eines Bordells mit Bescheid zu verfügen, wenn a) ein Bordell ohne
Bordellbewilligung betrieben wird, oder b) ein Bordell abweichend von der Bordellbewilligung betrieben wird, oder c) ein Bordell
entgegen den Bestimmungen des § 8 einschließlich der Verordnung nach § 8 Abs. 5 betrieben wird, oder d) den Organen der Behörde iSd
§ 13 der Zutritt nicht gewährt oder die erforderlichen Auskünfte nicht erteilt werden, oder e) die persönlichen Voraussetzungen des
§ 6 nachträglich wegfallen.“

§ 10 Abs 1 K-PRG: „Im Fall der Schließung nach lit. e ist mit demselben Bescheid die Bordellbewilligung zu widerrufen.“

§ 10 Abs 1 K-PRG: „Das Vorliegen der persönlichen Voraussetzungen des § 6 ist von der Behörde in regelmäßigen Abständen von
höchstens einem Jahr, beginnend mit dem Eintritt der Rechtskraft der Bordellbewilligung, zu überprüfen.“

§ 11 K-PRG: „Jede Änderung des Betriebes eines Bordells bedarf vor ihrer Ausführung der Bewilligung, wenn sie sich auf von der
Bewilligung erfasste Tatbestände erstreckt.“

§ 11 K-PRG: „mit der Maßgabe, dass das Vorliegen der sachlichen Voraussetzungen des § 7 lit. b und h nicht zu prüfen ist, wenn die
sachlichen Voraussetzungen des § 7 lit. b und h im Zeitpunkt der erstmaligen Erteilung der Bordellbewilligung vorgelegen sind, es
sei denn, die Änderung des Betriebes bezweckt eine Anhebung der Höchstzahl der Personen, die im Bordell die Prostitution ausüben
dürfen.“

§ 17 Abs 1 K-PRG: „Dieses Gesetz tritt an dem seiner Kundmachung folgenden Monatsersten in Kraft. (1. November 1990)“

§ 17 Abs 2 K-PRG: „Im Zeitpunkt des Inkrafttretens dieses Gesetzes bestehende Bordelle, für die die Behörde auf Grund einer
ortspolizeilichen Verordnung einer Gemeinde eine Bewilligung erteilt hat, gelten für einen Zeitraum von drei Jahren als nach diesem
Gesetz bewilligt.“

§ 17 Abs 4 K-PRG: „Wird rechtzeitig um eine Bewilligung angesucht, dürfen diese Bordelle ohne Bewilligung bis zur Entscheidung der
Behörde in erster Instanz, längstens aber für die Dauer eines Jahres ab dem Inkrafttreten dieses Gesetzes weiterbetrieben werden,
wenn der Antragsteller und die verantwortliche Person die persönlichen Voraussetzungen erfüllen und die Bestimmungen des § 8 Abs. 1
bis 4 eingehalten werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Rechtssätze des VwGH unter ‚ProstG Krnt 1990 §10‘ und ‚§11‘ gibt es im RIS nicht (Abfrage am 25. Dezember 2026, je 0 Treffer).
  Die Volltextsuche nach ‚Kärntner Prostitutionsgesetz‘ ergab 14 Entscheidungen des VwGH; ihre Normzeilen nennen vom K-PRG
  §§ 2, 4, 5, 12 (96/10/0148) und 16, nicht §§ 10, 11 oder 17.

## Geltungsbeginn

* Das Gesetz gilt seit 1. November 1990. §§ 10 und 11 gelten in der heutigen Fassung seit 1. Jänner 2014; die früheren
  Fassungen sind nicht gelesen, die Funktionen mit Stichtag geben davor `none`. § 17 Abs 1 bis 5 ist die Stammfassung.

## Befunde

* **Nur der Wegfall persönlicher Voraussetzungen führt zum Widerruf** (lit e); bei den anderen Gründen wird nicht widerrufen (ausgewiesen).
* **Ein Jahr ist die Obergrenze des Prüfabstands, nicht der Prüfabstand.**
* **Die Frist für das Ansuchen der Altbordelle von 1990 fiel auf ein Wochenende** (`altbordell_grenze`).

## Nicht modelliert

* § 10 Abs 1 Satz 3 bis 5 (kein Betrieb trotz Bewilligung bei lit b bis d; Verständigung; Aufhebung, wenn der Grund weggefallen
  ist) und die Zustellfiktion des § 10 Abs 2 (die Zweiwochenfrist: `KtnProstG.bescheidInFrist`).
* § 17 Abs 2 Satz 2 und 3, Abs 3 (kein Weiterbetrieb ohne Bewilligung nach diesem Gesetz) und Abs 5.
* § 11 Satz 1 und 2 (ob eine Änderung bewilligungspflichtig ist: Tatfrage ohne eigene Rechnung).
* Art II der Novelle LGBl. Nr. 10/2005 (Antrag für die verantwortliche Person) und Art II Abs 3 der Novelle LGBl. Nr. 105/2012
  (anhängige Verfahren). Die frühere Fassung des § 7 lit b, auf die Art II Abs 2 lit a verweist, ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 17 K-PRG | `altbordell_grenze`, `aenderung_ohne_pruefung`

namespace AustrianLawLean.KtnProstG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge bisFristende)

/-- §§ 10 und 11 gelten in der heutigen Fassung seit 1. Jänner 2014. -/
def ab2014 (t : Datum) : Bool := zeitfolge ⟨2014, 1, 1⟩ t

/-- Die Gründe des § 10 Abs 1. -/
structure Schliessungslage where
  /-- lit a: Betrieb ohne Bordellbewilligung. -/
  ohneBewilligung : Bool
  /-- lit b: abweichend von der Bewilligung. -/
  abweichend : Bool
  /-- lit c: entgegen § 8 oder der Verordnung nach § 8 Abs 5. -/
  gegenParagraph8 : Bool
  /-- lit d: Zutritt oder Auskunft verweigert. -/
  zutrittVerweigert : Bool
  /-- lit e: persönliche Voraussetzungen des § 6 nachträglich weggefallen. -/
  persoenlichWeggefallen : Bool

def Schliessungslage.grund (l : Schliessungslage) : Bool :=
  l.ohneBewilligung || l.abweichend || l.gegenParagraph8 || l.zutrittVerweigert || l.persoenlichWeggefallen

/-- Muster: kein Grund. -/
def beispielLage : Schliessungslage :=
  { ohneBewilligung := false, abweichend := false, gegenParagraph8 := false, zutrittVerweigert := false,
    persoenlichWeggefallen := false }

/-- § 10 Abs 1: Die Schließung ist bei jedem der fünf Gründe zu verfügen (gebunden). `none` vor dem 1. Jänner 2014. -/
def schliessen (stichtag : Datum) (l : Schliessungslage) : Option Bool :=
  if ab2014 stichtag then some l.grund else none

example : schliessen ⟨2026, 1, 1⟩ { beispielLage with ohneBewilligung := true } = some true := by decide
example : schliessen ⟨2026, 1, 1⟩ { beispielLage with abweichend := true } = some true := by decide
example : schliessen ⟨2026, 1, 1⟩ { beispielLage with gegenParagraph8 := true } = some true := by decide
example : schliessen ⟨2026, 1, 1⟩ { beispielLage with zutrittVerweigert := true } = some true := by decide
example : schliessen ⟨2026, 1, 1⟩ { beispielLage with persoenlichWeggefallen := true } = some true := by decide
example : schliessen ⟨2026, 1, 1⟩ beispielLage = some false := by decide
example : schliessen ⟨2013, 12, 31⟩ { beispielLage with ohneBewilligung := true } = none := by decide

/-- § 10 Abs 1 Satz 2: Widerruf der Bordellbewilligung mit demselben Bescheid nur im Fall der lit e. -/
def widerrufen (stichtag : Datum) (l : Schliessungslage) : Option Bool :=
  if ab2014 stichtag then some l.persoenlichWeggefallen else none

def alleAusserLitE : Schliessungslage :=
  { ohneBewilligung := true, abweichend := true, gegenParagraph8 := true, zutrittVerweigert := true,
    persoenlichWeggefallen := false }

/-- Ausgewiesen (folgt aus der Definition). -/
theorem widerruf_nur_lit_e :
    widerrufen ⟨2026, 1, 1⟩ { beispielLage with persoenlichWeggefallen := true } = some true ∧
    widerrufen ⟨2026, 1, 1⟩ alleAusserLitE = some false := by decide

/-- § 10 Abs 1 letzter Satz: Überprüfung der persönlichen Voraussetzungen in Abständen von höchstens einem Jahr, beginnend mit der
Rechtskraft. `ja`: überfällig. Ob das Ende auf einem freien Tag verschoben wird, ist offen (am Ende hängt eine Handlung der
Behörde). `none`: unmögliche Zeitfolge oder Stichtag vor dem 1. Jänner 2014. -/
def pruefungUeberfaellig (rechtskraft : Datum) (letzte : Option Datum) (heute : Datum) : Option Wertung :=
  let von := letzte.getD rechtskraft
  if ab2014 heute && zeitfolge rechtskraft von && zeitfolge von heute then
    some (Wertung.nicht (bisFristende (Datum.plusJahre von 1) heute))
  else none

example : pruefungUeberfaellig ⟨2025, 5, 6⟩ none ⟨2026, 5, 6⟩ = some .nein := by decide +kernel
example : pruefungUeberfaellig ⟨2025, 5, 6⟩ none ⟨2026, 5, 7⟩ = some .ja := by decide +kernel
/- Ende am Samstag, 9. Mai 2026: am Montag, 11. Mai, offen. -/
example : pruefungUeberfaellig ⟨2025, 5, 9⟩ none ⟨2026, 5, 11⟩ = some .offen := by decide +kernel
example : pruefungUeberfaellig ⟨2020, 5, 6⟩ (some ⟨2026, 1, 5⟩) ⟨2026, 5, 7⟩ = some .nein := by decide +kernel

/-- § 11 Satz 3: Ist § 7 lit b bei der Änderungsbewilligung zu prüfen? Nicht, wenn die Voraussetzungen der lit b und h bei der
erstmaligen Erteilung vorlagen und die Änderung keine Anhebung der Höchstzahl der Personen bezweckt. Lag nur die der lit b vor, ist
offen, ob die Ausnahme beide zusammen verlangt (Lesart des „und“). Für Bewilligungen, die beim Inkrafttreten der Novelle LGBl.
Nr. 105/2012 rechtskräftig waren, gilt nach Art II Abs 2 lit a dabei § 7 lit b in der früheren Fassung (deren Text ist nicht
modelliert). -/
def pruefungLitB (stichtag : Datum) (lagLitB lagLitH anhebungHoechstzahl : Bool) : Option Wertung :=
  if ab2014 stichtag then
    some (if anhebungHoechstzahl || !lagLitB then .ja else if lagLitH then .nein else .offen)
  else none

/-- § 11 Satz 3 mit Art II Abs 2 lit b LGBl. Nr. 105/2012: Ist § 7 lit h zu prüfen? Bei einer Altbewilligung (beim Inkrafttreten
der Novelle rechtskräftig) nur, wenn die Änderung eine Anhebung der Höchstzahl bezweckt; sonst wie bei lit b. -/
def pruefungLitH (stichtag : Datum) (altbewilligung lagLitB lagLitH anhebungHoechstzahl : Bool) : Option Wertung :=
  if ab2014 stichtag then
    some (if anhebungHoechstzahl then .ja else if altbewilligung then .nein
      else if !lagLitH then .ja else if lagLitB then .nein else .offen)
  else none

theorem aenderung_ohne_pruefung :
    pruefungLitB ⟨2026, 1, 1⟩ true true false = some .nein ∧ pruefungLitB ⟨2026, 1, 1⟩ false true false = some .ja ∧
    pruefungLitB ⟨2026, 1, 1⟩ true false false = some .offen ∧
    pruefungLitH ⟨2026, 1, 1⟩ false false false false = some .ja ∧ pruefungLitH ⟨2026, 1, 1⟩ false false true false = some .offen ∧
    pruefungLitH ⟨2026, 1, 1⟩ true false false false = some .nein ∧
    pruefungLitH ⟨2026, 1, 1⟩ true false false true = some .ja := by decide

/-- § 17 Abs 2: Ein beim Inkrafttreten bewilligtes Bordell gilt drei Jahre als nach diesem Gesetz bewilligt. Je nach Zählweise
endet der Zeitraum am 31. Oktober oder am 1. November 1993 (Lesart): dort bleibt das Ergebnis `offen`. `none`: Stichtag vor
dem Inkrafttreten. -/
def altbewilligungGilt (stichtag : Datum) (beimInkrafttretenBewilligt : Bool) : Option Wertung :=
  if !zeitfolge ⟨1990, 11, 1⟩ stichtag then none
  else if !beimInkrafttretenBewilligt then some .nein
  else some (if Datum.le stichtag ⟨1993, 10, 31⟩ then .ja else if Datum.le stichtag ⟨1993, 11, 1⟩ then .offen else .nein)

example : altbewilligungGilt ⟨1993, 10, 31⟩ true = some .ja ∧ altbewilligungGilt ⟨1993, 11, 1⟩ true = some .offen ∧
    altbewilligungGilt ⟨1993, 11, 2⟩ true = some .nein ∧ altbewilligungGilt ⟨1990, 10, 31⟩ true = none ∧
    altbewilligungGilt ⟨1991, 1, 1⟩ false = some .nein := by decide

/-- Ist `tag` noch innerhalb der Monatsfrist des § 17 Abs 4? Sie endet am Samstag, 1. Dezember 1990; ob das Ende auf Montag,
3. Dezember, rückt, ist offen. Von Hand verglichen, weil die Fristbausteine die freien Tage vor 2000 nicht belegen. -/
def bisMonatsfrist (tag : Datum) : Wertung :=
  if Datum.le tag ⟨1990, 12, 1⟩ then .ja else if Datum.le tag ⟨1990, 12, 3⟩ then .offen else .nein

/-- § 17 Abs 4: Darf ein beim Inkrafttreten bestehendes Bordell in einer Gemeinde ohne Bewilligungspflicht am Stichtag ohne
Bewilligung betrieben werden? Während der Monatsfrist (bis 1. Dezember 1990, ein Samstag; ob das Ende auf Montag, 3. Dezember,
rückt, ist offen) ja, gleich ob und wann angesucht wird. Danach nur bei rechtzeitigem Ansuchen, eingehaltenen `voraussetzungen`
(persönliche Voraussetzungen und § 8 Abs 1 bis 4) und längstens ein Jahr ab dem 1. November 1990, je nach Zählweise bis
31. Oktober oder 1. November 1991. `entschieden`: Die Behörde hat in erster Instanz entschieden; dann endet der Betrieb ohne
Bewilligung. `none`: Stichtag vor dem Inkrafttreten. -/
def altbordellDarf (stichtag : Datum) (ansuchen : Option Datum) (entschieden voraussetzungen : Bool) : Option Wertung :=
  if !zeitfolge ⟨1990, 11, 1⟩ stichtag then none
  else if entschieden then some .nein
  else
    let angesucht : Wertung :=
      match ansuchen with
      | none => .nein
      | some a => bisMonatsfrist a
    let jahr : Wertung :=
      if Datum.le stichtag ⟨1991, 10, 31⟩ then .ja else if Datum.le stichtag ⟨1991, 11, 1⟩ then .offen else .nein
    some (Wertung.oder (bisMonatsfrist stichtag) (Wertung.und angesucht (Wertung.und jahr (Wertung.ofBool voraussetzungen))))

theorem altbordell_grenze :
    altbordellDarf ⟨1991, 1, 1⟩ (some ⟨1990, 12, 1⟩) false true = some .ja ∧
    altbordellDarf ⟨1991, 1, 1⟩ (some ⟨1990, 12, 3⟩) false true = some .offen ∧
    altbordellDarf ⟨1991, 1, 1⟩ (some ⟨1990, 12, 4⟩) false true = some .nein := by decide

example : altbordellDarf ⟨1991, 11, 1⟩ (some ⟨1990, 11, 5⟩) false true = some .offen := by decide
example : altbordellDarf ⟨1991, 1, 1⟩ (some ⟨1990, 11, 5⟩) true true = some .nein := by decide
example : altbordellDarf ⟨1990, 12, 4⟩ none false true = some .nein := by decide
/- Während der Monatsfrist darf auch, wer erst später ansucht. -/
example : altbordellDarf ⟨1990, 11, 15⟩ (some ⟨1990, 12, 10⟩) false true = some .ja := by decide

end AustrianLawLean.KtnProstG.Verfahren
