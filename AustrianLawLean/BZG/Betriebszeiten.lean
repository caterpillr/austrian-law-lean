import AustrianLawLean.Grundlagen.Datum

/-!
# Sonn- und Feiertags-Betriebszeitengesetz: Tätigkeiten und Offenhalten an Sonntagen (§§ 2, 4 BZG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Sonn- und Feiertags-Betriebszeitengesetz (Gesetzesnummer `10006768`), Stand 28. Dezember 2026,
abgerufen am 28. Dezember 2026. Dokumentnummern: § 2 `NOR12073785` (seit 1. 7. 1984, unverändert in der Fassung),
§ 4 `NOR40023662` (seit 1. 1. 2002; die Vorfassung 1984 bis 2001 ist nicht gelesen, das Modell gilt ab dem 1. 1. 2002).
§ 3 (Verordnungen der Landeshauptleute) ist nur als Eingabe modelliert: ob eine Verordnung besteht, ist eine Tatsache.

Zitate (Wortlaut der Fassung):
* **§ 2 Abs 2:** „An Sonntagen und Feiertagen dürfen Betriebsstätten nur für die Ausübung von unter Abs. 1 Z 1 bis 3 fallenden Tätigkeiten offengehalten werden.“
* **§ 2 Abs 1 Z 4:** „persönliche, nicht bereits unter die Z 1 oder 3 fallende Tätigkeiten des Gewerbetreibenden, die von diesem a) in der Betriebsstätte durchgeführt werden oder b) außerhalb der Betriebsstätte durchgeführt werden und nicht das für unbeteiligte Dritte erkennbare Erscheinungsbild der dem betreffenden Gewerbe eigentümlichen Arbeiten aufweisen“
* **§ 4 Abs 1 Z 2 und Satzende:** „entgegen § 2 Abs. 2 Betriebsstätten für den Kundenverkehr offenhält“, „mit einer Geldstrafe bis zu 726“ (Euro)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS (28. 12. 2026, ‚Sonn- und Feiertags-Betriebszeitengesetz‘, Rechtssätze zu §§ 2 und 4): 12 Einträge
(Rechtssätze, Hinweise und Einträge ohne Rechtssatz) aus weniger Entscheidungen. Verwendet oder gesichtet:
* **VwGH 1992-05-25, 92/18/0155** (ECLI:AT:VWGH:1992:1992180155.X01; RS, Ausübung außerhalb der Betriebsstätte): Nach § 2 Abs 1 Z 4 lit b darf der
  Gewerbetreibende außerhalb der Betriebsstätte nur persönliche Tätigkeiten ausüben, die für unbeteiligte Dritte nicht als
  typische Tätigkeiten des Gewerbes erkennbar sind. Umgesetzt als `persoenlichAusserhalb (erkennbar : Bool)`.
* **VwGH 1990-04-02, 90/19/0049** (ECLI:AT:VWGH:1990:1990190049.X01) und **VwGH 1994-04-19, 93/11/0246**
  (ECLI:AT:VWGH:1994:1993110246.X01; RS, Verleih von Videokassetten): Der Verleih fällt nicht
  unter die Ausnahme des Abschnitts XIII Z 7 der Anlage zur ARG-V. Das Modell führt die Zulässigkeit nach Z 1 lit a deshalb
  als Eingabe (`arbeitsrecht`), nicht als Ergebnis einer Ausnahmeliste.
* **VwGH 1987-08-11, 87/08/0134** (ECLI:AT:VWGH:1987:1987080134.X02; Hinweis, Videothek): keine Ausnahme nach Abschnitt XIV Z 2 der Anlage zur ARG-V; dieselbe Lesart.
* **VwGH 1997-03-19, 96/11/0370** (ECLI:AT:VWGH:1997:1996110370.X01): kein Rechtssatz (nur Fundstelle zu § 2 Abs 1 und § 4 Abs 1 Z 1).

Die Entscheidungen zu Videokassetten und Videotheken (90/19/0049, 93/11/0246, 87/08/0134) betreffen § 2 Abs 2 und § 4 Abs 1 Z 2:
dort geht es um die Frage, ob der Verleih unter eine Ausnahme fällt, also um das Offenhalten; die Ausnahme selbst (Anlage zur
ARG-V) ist hier nicht modelliert. Die Lesart, dass eine persönliche Tätigkeit kein Offenhalten rechtfertigt, folgt dem
Wortlaut von § 2 Abs 2 und ist keine Rechtsprechung.
* **VwGH 2010-11-05, 2006/04/0171** (ECLI:AT:VWGH:2010:2006040171.X01; ebenso 31. 1. 2011, 2010/11/0226, ECLI:AT:VWGH:2011:2010110226.X01): »Eine Doppelbestrafung wird durch § 4 Sonn- und Feiertags-Betriebszeitengesetz (BZG) insofern ausgeschlossen, als nach der Subsidiaritätsklausel dieser Strafbestimmung (Geldstrafe bis zu EUR 726,--) die Tat nach dieser Bestimmung nur zu betrafen ist, wenn sie nicht nach anderen Vorschriften mit strengerer Strafe bedroht ist.« Umgesetzt als Eingabe `strengerRecht`.

## Geltungsbeginn

§ 2 gilt seit dem Inkrafttreten am 1. 7. 1984 (§ 7 Abs 1) und ist seither nicht geändert worden (RIS-Verzeichnis).
§ 4 gilt seit 1. 1. 2002 (Vorfassung 1984 bis 2001 nicht gelesen). Taten, die vor dem 1. 1. 2002 liegen, erhalten von `strafeAm` den Wert `none`.
Die Verordnungen nach § 3 Abs 1 und das Übergangsrecht des § 6 bleiben außerhalb des Modells.

## Nicht modelliert

* § 2 Abs 1 Z 1 lit a (Tätigkeiten, für die das Arbeitsrecht Sonntagsarbeit erlaubt): Die Zulässigkeit kommt aus dem
  Arbeitsruhegesetz und der Gewerbeordnung; hier nur als Eingabe (`arbeitsrecht`), nicht geprüft.
* § 2 Abs 1 Z 3 (Gastgewerbe im Rahmen der Sperrzeiten nach § 198 GewO): Die Sperrzeit ist eine GewO-Regel; hier nur als Eingabe.
* § 3 Abs 1 und 2 (Verordnungen der Landeshauptleute über regionalen Bedarf): Inhalt und Zeiten der Verordnung sind nicht
  eingegeben; das Modell kennt nur, ob eine Verordnung die Tätigkeit festsetzt (`betriebszeit`).
* § 3 Abs 3 (Verkaufstätigkeiten nach dem Öffnungszeitengesetz 2003 sind von § 3 Abs 1 und 2 ausgenommen): Das Verhältnis zwischen § 2 dieses
  Gesetzes und dem Öffnungszeitengesetz für Verkaufstätigkeiten ist nicht geklärt; das Modell gibt für den Verkauf keine
  Aussage ab. Offen.
* § 4 Abs 1 Z 1 und Z 3 (Tätigkeiten außerhalb von § 2 Abs 1; Verordnung zuwider): Z 1 nimmt Z 3 ausdrücklich aus;
  Gastgewerbe außerhalb der Sperrzeit ist nach § 4 Abs 2 nach der GewO zu ahnden. Nicht modelliert.
* § 2 Abs 1 Z 4 („sinngemäß“ für Geschäftsführer, Gesellschafter einer Personengesellschaft und Vertretungsorgane): nicht
  modelliert; das Modell nimmt nur den Gewerbetreibenden selbst.
* § 4 Abs 1 Satzteil „sofern die Tat nicht nach arbeitsrechtlichen oder anderen Vorschriften mit strengerer Strafe bedroht ist“:
  nur als Eingabe (`strengerRecht`), nicht geprüft.
* § 4 Abs 1 Einleitung: Täter nach dieser Vorschrift sind nur Gewerbetreibende und dem § 3 GewO unterliegende Personen; das ist
  nicht eingegeben, sondern vorausgesetzt.
* § 4 Abs 3 (verwaltungsstrafrechtliche Verantwortung des Pächters und Geschäftsführers nach § 370 GewO): Zurechnung, nicht hier.
* § 5 und § 6 (Aufhebung des Gesetzes von 1895, Weitergelten von Verordnungen bis 31. 12. 1985): nur Übergangsrecht, für heutige
  Sachverhalte ohne Bedeutung.
* § 7 (Inkrafttreten, Verordnungen): Die Fassungsdaten stehen im Kopf.

## Befunde

* **Wer am Sonntag nur persönlich arbeitet, darf den Betrieb nicht offen halten (`darfOffenhalten`):** § 2 Abs 2 nennt nur die
  Z 1 bis 3. Eine persönliche Tätigkeit nach Z 4 (etwa Buchhaltung des Gewerbetreibenden) ist zulässig, aber sie rechtfertigt
  kein Offenhalten für Kundinnen und Kunden. Das Modell führt diese Trennung über zwei verschiedene Funktionen.
* **Automaten sind ohne weitere Bedingung erlaubt (`taetigkeitZulaessig`, `darfOffenhalten`):** Z 2 knüpft an den Automaten,
  der für die Selbstbedienung bestimmt ist. Die Bedingung „für die Selbstbedienung durch Kunden“ ist hier als Tatsache
  vorausgesetzt, nicht geprüft.
* **Die Strafe ist eine Obergrenze, keine feste Summe (`strafeOffenhaltenHoechstens`):** Der Text sagt „bis zu 726“ Euro,
  eine Verwaltungsübertretung. Das Modell gibt diesen Höchstbetrag aus, nicht eine bestimmte Strafe.
* **Fassung 2002 (§ 4):** Die Geldstrafe von 726 Euro gilt in der Fassung seit 1. 1. 2002. Für frühere Taten sagt das Modell nichts
  (`strafeAm`).
* **Gastgewerbe ist nicht nach § 4 Abs 1 bestraft (`strafeOffenhaltenHoechstens`):** Für Gastgewerbe richtet sich die Strafe nach
  § 4 Abs 2 und der Gewerbeordnung; das Modell gibt dafür keinen Betrag an.
-/
-- Modultabelle: §§ 2, 4 BZG | `darfOffenhalten`, `strafeOffenhaltenHoechstens`, `persoenlich_rechtfertigt_nie_offenhalten`, `offenhalten_setzt_zulaessig`

namespace AustrianLawLean.BZG

open AustrianLawLean.Grundlagen

/-- Die Tätigkeiten nach § 2 Abs 1 Z 1 bis 4. Die Tatsachen, von denen die Zulässigkeit abhängt, sind Eingaben. -/
inductive Grund where
  /-- § 2 Abs 1 Z 1 lit a: das Arbeitsrecht lässt Beschäftigung an Sonntagen zu (Eingabe). -/
  | arbeitsrecht (zulaessig : Bool)
  /-- § 2 Abs 1 Z 1 lit b: Betriebszeit nach § 3 festgesetzt (Eingabe, ob eine Verordnung besteht). -/
  | betriebszeit (festgesetzt : Bool)
  /-- § 2 Abs 1 Z 2: Automaten für die Selbstbedienung durch Kunden. -/
  | automat
  /-- § 2 Abs 1 Z 3: Gastgewerbe, eingegeben ist, ob es im Rahmen der Sperrzeiten läuft. -/
  | gastgewerbe (imSperrzeitRahmen : Bool)
  /-- § 2 Abs 1 Z 4 lit a: persönliche Tätigkeit in der Betriebsstätte. -/
  | persoenlichInBetriebsstaette
  /-- § 2 Abs 1 Z 4 lit b: persönliche Tätigkeit außerhalb der Betriebsstätte; `erkennbar` ist das für unbeteiligte Dritte
      erkennbare Erscheinungsbild der Arbeiten des Gewerbes. -/
  | persoenlichAusserhalb (erkennbar : Bool)

/-- Die Tätigkeit ist nach § 2 Abs 1 zulässig. Die Z 4 lit b verbietet nur das erkennbare Erscheinungsbild. -/
def taetigkeitZulaessig : Grund → Bool
  | .arbeitsrecht z => z
  | .betriebszeit f => f
  | .automat => true
  | .gastgewerbe s => s
  | .persoenlichInBetriebsstaette => true
  | .persoenlichAusserhalb e => !e

/-- § 2 Abs 2: Betriebsstätten dürfen am Sonntag nur für die Tätigkeiten nach Z 1 bis 3 offen gehalten werden.
    Die persönlichen Tätigkeiten nach Z 4 rechtfertigen das Offenhalten nicht. -/
def darfOffenhalten : Grund → Bool
  | .arbeitsrecht z => z
  | .betriebszeit f => f
  | .automat => true
  | .gastgewerbe s => s
  | .persoenlichInBetriebsstaette => false
  | .persoenlichAusserhalb _ => false

/-- § 4 Abs 1 Z 2 (Offenhalten für den Kundenverkehr entgegen § 2 Abs 2): Geldstrafe höchstens 726 Euro, wenn weder
    strengeres Arbeitsrecht noch eine andere Vorschrift strenger straft. Gastgewerbe: `none` (§ 4 Abs 2, GewO). `kundenverkehr` ist die Tatsache, dass für Kundinnen und Kunden offen ist.
    `none` heißt: keine Strafe nach dieser Vorschrift (Gastgewerbe wird nach der GewO bestraft). -/
def strafeOffenhaltenHoechstens (g : Grund) (kundenverkehr strengerRecht : Bool) : Option Nat :=
  match g with
  | .gastgewerbe _ => none
  | _ => if kundenverkehr && !darfOffenhalten g && !strengerRecht then some 726 else none

/-- Die Strafe nach § 4 Abs 1 Z 2 für eine Tat am Datum `stichtag`; die Fassung gilt seit dem 1. 1. 2002. Vor diesem Tag
    `none` (keine Aussage des Modells). Danach heißt `none`: keine Strafe nach dieser Vorschrift (Gastgewerbe, kein
    Kundenverkehr, zulässiges Offenhalten, strengeres Recht); die Gründe sind nicht getrennt ausgegeben (offen, Befund). -/
def strafeAm (stichtag : Datum) (g : Grund) (kundenverkehr strengerRecht : Bool) : Option Nat :=
  if Datum.le ⟨2002, 1, 1⟩ stichtag then strafeOffenhaltenHoechstens g kundenverkehr strengerRecht else none

-- Beispiele und Sätze

/-- Der Automat ist ohne weitere Bedingung zulässig und darf offen gehalten werden. -/
example : darfOffenhalten .automat = true := by decide

/-- Eine persönliche Tätigkeit in der Betriebsstätte ist zulässig, aber sie erlaubt kein Offenhalten. -/
example : taetigkeitZulaessig .persoenlichInBetriebsstaette = true := by decide
example : darfOffenhalten .persoenlichInBetriebsstaette = false := by decide

/-- Außerhalb der Betriebsstätte ist nur zulässig, was nicht erkennbar nach dem Gewerbe aussieht. -/
example : taetigkeitZulaessig (.persoenlichAusserhalb true) = false := by decide
example : taetigkeitZulaessig (.persoenlichAusserhalb false) = true := by decide

/-- Offenhalten ohne Verordnung: die Strafe von 726 Euro ist die Obergrenze, wenn kein strengeres Recht gilt. -/
example : strafeOffenhaltenHoechstens (.betriebszeit false) true false = some 726 := by decide
example : strafeOffenhaltenHoechstens (.persoenlichInBetriebsstaette) true false = some 726 := by decide

/-- Mit Verordnung, mit Automat oder ohne Kundenverkehr gibt es keine Strafe nach § 4 Abs 1 Z 2. -/
example : strafeOffenhaltenHoechstens (.betriebszeit true) true false = none := by decide
example : strafeOffenhaltenHoechstens .automat true false = none := by decide
example : strafeOffenhaltenHoechstens (.betriebszeit false) false false = none := by decide

/-- Strengeres Arbeitsrecht geht vor (§ 4 Abs 1 Satzteil). -/
example : strafeOffenhaltenHoechstens (.betriebszeit false) true true = none := by decide
example : strafeOffenhaltenHoechstens (.gastgewerbe false) true false = none := by decide

/-- Vor dem 1. 1. 2002 sagt das Modell nichts; am 1. 1. 2002 gilt die Fassung. -/
example : strafeAm ⟨2001, 12, 31⟩ (.betriebszeit false) true false = none := by decide
example : strafeAm ⟨2002, 1, 1⟩ (.betriebszeit false) true false = some 726 := by decide

/-- Wer am Sonntag nur persönlich tätig ist, darf den Betrieb nicht für Kundinnen und Kunden offen halten (§ 2 Abs 2). -/
theorem persoenlich_rechtfertigt_nie_offenhalten :
    darfOffenhalten .persoenlichInBetriebsstaette = false ∧
    ∀ e : Bool, darfOffenhalten (.persoenlichAusserhalb e) = false := by
  refine ⟨rfl, ?_⟩
  intro e
  rfl

/-- Offenhalten setzt immer eine zulässige Tätigkeit voraus (Z 1 bis 3 sind je eine Zulässigkeit). -/
theorem offenhalten_setzt_zulaessig (g : Grund) (h : darfOffenhalten g = true) :
    taetigkeitZulaessig g = true := by
  cases g <;> simp_all [darfOffenhalten, taetigkeitZulaessig]

end AustrianLawLean.BZG
