import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gleichbehandlungsgesetz: Ersatz bei Bewerbung, Entgelt, beruflichem Aufstieg und Mindestbetrag bei Belästigung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20000441). Quellen (RIS, Landesnormen, CC BY 4.0): § 12 (LSB40017771, seit
1. 1. 2016), § 13 (LSB40007567, seit 1. 5. 2006), § 16 (LSB40020439, seit 1. 2. 2018), § 19 (LSB40020440, seit 1. 2. 2018).

## Geltungsbeginn

Für jede Norm gilt die Fassung, die der RIS-Index nennt. Nur `belaestigungMindestAb` prüft ein Datum; die übrigen Funktionen rechnen ohne Datum, der Aufrufer prüft die Fassung. Vor dem Beginn der Fassung ergibt:
die Beträge der älteren Fassungen (2006 bis 2015 für § 12, bis 2017 für § 16 und § 19) sind nicht modelliert. Ob § 13 seit 2006 gleich
lautet, ist nicht geprüft; die Funktion `entgeltEntschaedigung` ist daher ohne Datum und gilt nur für die Fassung von 2026.

## Lesarten und Annahmen

* **Monatsbezug und Entgeltdifferenz** sind Eingaben in Cent (Monatsbezug des angestrebten Dienstverhältnisses bzw. monatliche
  Entgeltdifferenz). Das Gesetz nennt keine Zahl; die Rechnung ist ein Vielfaches.
* **Ergebnistyp `Ersatz`.** Ein Mindestbetrag („mindestens drei Monatsbezüge“) und eine Obergrenze („bis zu drei Monatsbezüge“)
  bleiben getrennt. Eine Obergrenze ist keine Festsetzung auf den Höchstbetrag.
* **Schadenersatz und Entschädigung.** Der Ersatzanspruch nach § 12 Abs 1 Satz 2 umfasst den Vermögensschaden und die
  Entschädigung; die Monatsbezüge des Satzes 3 sind die Grenzen dieses ganzen Ersatzanspruchs, nicht ein Betrag neben dem Vermögensschaden
  (Lesart nach dem Wortlaut „Der Ersatzanspruch beträgt“). Wie er sich auf Schaden und Entschädigung verteilt, ist nicht gerechnet.

## Befunde

* **Die Bewerbung hat eine Untergrenze nur bei der Stelle, die die Bewerberin ohne Diskriminierung bekommen hätte.** § 12 Abs 1
  Z 1 nennt mindestens drei Monatsbezüge; Z 2 nennt bis zu drei Monatsbezüge (Eignung eines anderen). Die Untergrenze entfällt
  also in Z 2 (`bewerbungsersatz`).
* **Der Mindestbetrag bei Belästigung ist eine feste Zahl, die nur für ab 1. 2. 2018 geltende Fassung gilt.** § 19 Abs 1 nennt
  mindestens 1.000 Euro; davor steht `none` (`belaestigungMindestAb`).
* **Die Entgeltentschädigung des § 13 ist mindestens das Dreifache der Differenz.** Das ist eine Untergrenze für die
  Entschädigung neben der Nachzahlung der Differenz.

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Der Schadenersatz außerhalb des Dienstrechts nach § 29 (Entschädigung mindestens 400 Euro, Abs 1).
* Die Diskriminierungsverbote und Rechtfertigungsgründe (§§ 4 bis 8), die Mehrfachdiskriminierung (§ 19a) und das Benachteiligungsverbot (§ 9a).
* Die Entschädigung für die persönliche Beeinträchtigung nach § 12 Abs 1, § 16, § 17 und § 19 Abs 1 über den Mindestbetrag hinaus: der Text nennt keine Zahl; Bemessung nach dem Gewicht der Beeinträchtigung ist eine Wertung.
* Die Gewährung der Sozialleistungen, der Aus- und Weiterbildung und der gleichen Arbeitsbedingungen (§§ 14, 15, 17): keine Zahl.
* Die Fristen des Verfahrens: siehe `SbgGlBG/Fristen.lean`.
-/

-- Modultabelle: §§ 12, 13, 16, 19 Abs 1 Salzburger Gleichbehandlungsgesetz | `bewerbungsersatz`, `entgeltEntschaedigung`, `aufstiegErsatz`, `belaestigungMindestAb`

namespace AustrianLawLean.SbgGlBG.Entschaedigung

open AustrianLawLean.Grundlagen

/-- Der Ersatz in Cent: ein Mindestbetrag (`mindestens`) oder eine Obergrenze (`hoechstens`). -/
inductive Ersatz where
  /-- Der Ersatz beträgt mindestens so viel. -/
  | mindestens (cent : Nat)
  /-- Der Ersatz beträgt höchstens so viel. -/
  | hoechstens (cent : Nat)
  deriving DecidableEq, Repr

/-- Der Fall des § 12 Abs 1: Z 1 hätte die Stelle bei diskriminierungsfreier Auswahl erhalten; Z 2 hätte sie wegen der besseren Eignung
einer anderen Bewerberin oder eines anderen Bewerbers auch ohne Diskriminierung nicht erhalten. -/
inductive Bewerbungsfall where
  /-- § 12 Abs 1 Z 1: die Stelle hätte die Bewerberin erhalten. -/
  | haetteStelleErhalten
  /-- § 12 Abs 1 Z 2: die Stelle hätte eine andere Person wegen besserer Eignung erhalten. -/
  | besserEignungAnderer
  deriving DecidableEq, Repr

/-- Ersatzanspruch des § 12 Abs 1 Z 1 (mindestens drei Monatsbezüge) und Z 2 (bis zu drei Monatsbezüge), Monatsbezug in Cent. -/
def bewerbungsersatz : Bewerbungsfall → Nat → Ersatz
  | .haetteStelleErhalten, monatsbezug => .mindestens (3 * monatsbezug)
  | .besserEignungAnderer, monatsbezug => .hoechstens (3 * monatsbezug)

/-- Die Entgeltentschädigung des § 13: mindestens das Dreifache der monatlichen Entgeltdifferenz (in Cent). -/
def entgeltEntschaedigung (differenzMonat : Nat) : Ersatz := .mindestens (3 * differenzMonat)

/-- Der Fall des § 16: Z 1 wäre bei diskriminierungsfreier Auswahl aufgestiegen (Entgeltdifferenz für mindestens drei Monate);
Z 2 hätte die Planstelle wegen der besseren Eignung einer anderen Person auch ohne Diskriminierung nicht erhalten (höchstens drei Monate). -/
inductive Aufstiegsfall where
  /-- § 16 Z 1. -/
  | waereAufgestiegen
  /-- § 16 Z 2. -/
  | besserEignungAnderer
  deriving DecidableEq, Repr

/-- Der Ersatz nach § 16 in Cent, monatliche Entgeltdifferenz als Eingabe. -/
def aufstiegErsatz : Aufstiegsfall → Nat → Ersatz
  | .waereAufgestiegen, differenzMonat => .mindestens (3 * differenzMonat)
  | .besserEignungAnderer, differenzMonat => .hoechstens (3 * differenzMonat)

/-- Der Mindestbetrag von 1.000 Euro (100 000 Cent) nach § 19 Abs 1 für eine Belästigung, ab dem Beginn der Fassung vom 1. 2. 2018. -/
def belaestigungMindestCent : Nat := 100000

/-- Der Mindestbetrag, wenn der Vorgang am Tag `stichtag` liegt; vor dem 1. 2. 2018 nicht modelliert (`none`). -/
def belaestigungMindestAb (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2018, 2, 1⟩ stichtag then some belaestigungMindestCent else none

/-! ## Beispiele und Grenzfälle -/

/-- Monatsbezug 3 500 Euro: Z 1 ergibt mindestens 10 500 Euro, Z 2 höchstens 10 500 Euro. -/
example : bewerbungsersatz .haetteStelleErhalten 350000 = .mindestens 1050000 := rfl
example : bewerbungsersatz .besserEignungAnderer 350000 = .hoechstens 1050000 := rfl

/-- Entgeltdifferenz 200 Euro im Monat: mindestens 600 Euro Entschädigung. -/
example : entgeltEntschaedigung 20000 = .mindestens 60000 := rfl

/-- Aufstieg, Entgeltdifferenz 1 000 Euro im Monat: Z 1 mindestens 3 000 Euro, Z 2 höchstens 3 000 Euro. -/
example : aufstiegErsatz .waereAufgestiegen 100000 = .mindestens 300000 := rfl
example : aufstiegErsatz .besserEignungAnderer 100000 = .hoechstens 300000 := rfl

/-- Grenzfall: am 31. 1. 2018 gilt kein Mindestbetrag, am 1. 2. 2018 ja. -/
example : belaestigungMindestAb ⟨2018, 1, 31⟩ = none := by decide
example : belaestigungMindestAb ⟨2018, 2, 1⟩ = some 100000 := by decide

end AustrianLawLean.SbgGlBG.Entschaedigung
