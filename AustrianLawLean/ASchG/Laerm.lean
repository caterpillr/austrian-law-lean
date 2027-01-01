import AustrianLawLean.Grundlagen.Wertung

/-!
# Lärm am Arbeitsplatz (§ 65 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 15 (`NOR40144395`), § 65 (`NOR12108962`).

Dazu aus der Verordnung Lärm und Vibrationen (BGBl. II Nr. 22/2006): § 3 (`NOR40075155`), § 4 (`NOR40110592`), § 5 (`NOR40075157`), § 8 (`NOR40075160`), § 9 (`NOR40075161`), § 14 (`NOR40075166`), § 17 (`NOR40110594`).

* **Über 80 Dezibel im Tagesschnitt:** Der Betrieb muss über die Gefahr informieren und Gehörschutz bereitstellen.
* **Über 85 Dezibel:** Gehörschutz ist Pflicht. Der Bereich muss gekennzeichnet sein, der Betrieb braucht ein Programm gegen den Lärm und ein Verzeichnis der Betroffenen.
* **Kurze Spitzen:** Über 135 Dezibel gelten die Regeln der ersten Stufe, über 137 die der zweiten, auch wenn der Tagesschnitt niedrig ist.
* **Büro:** höchstens 50 Dezibel, wo überwiegend geistig gearbeitet wird, 65 bei einfacher Büroarbeit. Gehörschutz zählt dabei nicht als Lösung.
* **Verzeichnis:** Es bleibt im Betrieb, bis die Belastung endet. Dann bekommt es die Unfallversicherung.
* **Seit wann:** § 65 gilt in dieser Fassung seit 26. Jänner 2006, für Musik und Unterhaltung galt die Verordnung erst ab 15. Februar 2008. Frühere Zeiten sind nicht geprüft.

Die Dezibelwerte sind bewertete Mittelwerte einer fachkundigen Messung (`L A,EX,8h`, bei Spitzen `L C,peak`). Eine Messung mit dem Handy ersetzt sie nicht.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §65`. Treffer gibt es nur beim VwGH.

* **VwGH 16. 12. 2013, 2012/11/0240:** Lärm am Arbeitsplatz messen dürfen nur fachkundige Personen oder Einrichtungen, etwa die AUVA. Solche Messberichte darf die Behörde auch für die Nachtschwerarbeit heranziehen.

## Zweifel

* **Zwischen 80 und 85 Dezibel:** Die Verordnung schreibt das Tragen des Gehörschutzes erst über 85 Dezibel vor. § 69 Abs 3 ASchG verpflichtet Beschäftigte aber allgemein, ihre Schutzausrüstung zu benutzen. Das Ergebnis ist `offen`. Hat der Arbeitgeber es angewiesen, ist das Tragen Pflicht (§ 15 Abs 2 ASchG).
* **Anweisung bei höchstens 80 Dezibel:** Dort verlangt das Gesetz keinen Gehörschutz. Ob eine Anweisung schon nach dem ASchG bindet, ist `offen`. Sie kann nach dem Arbeitsvertrag gelten.
* **Büros aus der Zeit vor 26. Jänner 2006:** Für einfache Büroarbeit gilt dort die Grenze von 70 Dezibel (§ 17 Abs 6 der Verordnung).

## Nicht modelliert

* @nicht-modelliert 10008910/p65/abs1: Lärm auf das niedrigste vertretbare Niveau senken, möglichst an der Quelle.
* @nicht-modelliert 10008910/p65/abs2: Lärm ermitteln und messen, wenn eine Gefährdung nicht ausgeschlossen ist, und das wiederholen.
* @nicht-modelliert 10008910/p65/abs3: fachkundige und repräsentative Messung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 65 ASchG: Lärm ab 80 und 85 Dezibel, Gehörschutz, Lärm im Büro, Verzeichnis | `gehoerschutz_ab_80_pflicht_ab_85`, `buero_50_dezibel`, `spitzen_zaehlen_extra`

namespace AustrianLawLean.ASchG.Laerm

open Grundlagen.Wertung (Wertung)

/-- Lärm, dem jemand ausgesetzt ist, ohne Gehörschutz gerechnet. Werte in Zehntel-Dezibel. -/
structure Belastung where
  /-- Tagesschnitt über acht Stunden (`L A,EX,8h`). -/
  tag : Nat
  /-- Wochenschnitt (`L A,EX,40h`). Er zählt nur, wenn die Belastung von Tag zu Tag erheblich schwankt, der Wert nachgewiesen ist und Maßnahmen die Risiken auf ein Mindestmaß verringern (§ 3 Abs 2 der Verordnung). -/
  woche : Option Nat
  /-- Höchster Spitzenwert (`L C,peak`). -/
  spitze : Nat
  deriving DecidableEq, Repr

/-- § 3 Abs 2 der Verordnung Lärm und Vibrationen: Der Wochenschnitt ersetzt den Tagesschnitt nur, wenn er 85 Dezibel nicht überschreitet. -/
def massgeblich (b : Belastung) : Nat :=
  match b.woche with
  | some w => if w ≤ 850 then w else b.tag
  | none => b.tag

/-- § 4 der Verordnung: Ist der Auslösewert von 80 Dezibel oder die Spitze von 135 Dezibel überschritten? -/
def ueberAusloesewert (b : Belastung) : Bool := massgeblich b > 800 || b.spitze > 1350

/-- § 3 Abs 1 Z 3 der Verordnung: Ist der Grenzwert von 85 Dezibel oder die Spitze von 137 Dezibel überschritten? -/
def ueberGrenzwert (b : Belastung) : Bool := massgeblich b > 850 || b.spitze > 1370

/-- Maßnahmen nach § 65 Abs 4. -/
inductive Massnahme where
  | informieren
  | gehoerschutzBereitstellen
  /-- Pflicht der Beschäftigten. `angewiesen`: Der Arbeitgeber hat das Tragen angeordnet oder in der Unterweisung verlangt. -/
  | gehoerschutzTragen (angewiesen : Bool)
  | bereichKennzeichnen
  /-- `moeglichUndGerechtfertigt`: technisch möglich und wegen der Gefahr gerechtfertigt. -/
  | bereichAbgrenzen (moeglichUndGerechtfertigt : Wertung)
  /-- Ursachen ermitteln und Programm gegen den Lärm durchführen. -/
  | programm
  | verzeichnis
  deriving DecidableEq, Repr

/-- § 65 Abs 4 und § 15 Abs 2 mit §§ 8, 9 und 14 der Verordnung: Ist diese Maßnahme nötig?
    * @key 10008910/p65/abs4/satz1
    * @key 10008910/p65/abs4/satz2
    * @key 10008910/p65/abs4/z1
    * @key 10008910/p65/abs4/z2
    * @key 10008910/p65/abs4/z3
    * @key 10008910/p65/abs4/z4
    * @key 10008910/p65/abs4/z5
    * @key 10008910/p65/abs4/z6/satz1 -/
def noetig (b : Belastung) : Massnahme → Wertung
  | .informieren | .gehoerschutzBereitstellen => Wertung.ofBool (ueberAusloesewert b)
  | .gehoerschutzTragen angewiesen =>
    if ueberGrenzwert b || (angewiesen && ueberAusloesewert b) then .ja else if angewiesen || ueberAusloesewert b then .offen else .nein
  | .bereichKennzeichnen | .programm | .verzeichnis => Wertung.ofBool (ueberGrenzwert b)
  | .bereichAbgrenzen m => Wertung.und (Wertung.ofBool (ueberGrenzwert b)) m

/-- Räume mit eigenen Grenzen (§ 5 der Verordnung). -/
inductive Raum where
  /-- Überwiegend geistige Tätigkeiten. -/
  | geistigeArbeit
  /-- Einfache Büroarbeit oder Vergleichbares. `altbestand`: Der Raum wurde schon vor 26. Jänner 2006 dafür genutzt. -/
  | einfacheBueroarbeit (altbestand : Bool)
  /-- Aufenthalts-, Bereitschafts-, Sanitäts- oder Wohnraum. Geräusche der Leute im Raum zählen nicht mit. -/
  | aufenthalt
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und § 17 Abs 6 der Verordnung: höchster Beurteilungspegel im Raum in Zehntel-Dezibel. Auch Lärm von draußen zählt mit. -/
def raumgrenze : Raum → Nat
  | .geistigeArbeit | .aufenthalt => 500
  | .einfacheBueroarbeit altbestand => if altbestand then 700 else 650

/-- § 5 der Verordnung: Ist es in diesem Raum zu laut? -/
def raumZuLaut (r : Raum) (pegel : Nat) : Bool := pegel > raumgrenze r

/-- Wo das Verzeichnis der Betroffenen liegt. -/
inductive Verbleib where
  | betrieb
  | unfallversicherung
  deriving DecidableEq, Repr

/-- § 65 Abs 4 Z 6: Wohin gehört das Verzeichnis? `endeDerBelastung`: Die Belastung durch den Lärm ist zu Ende.
    * @key 10008910/p65/abs4/z6/satz2
    * @key 10008910/p65/abs4/z6/satz3 -/
def verzeichnisBei (endeDerBelastung : Bool) : Verbleib := if endeDerBelastung then .unfallversicherung else .betrieb

/-- § 65 Abs 4 Z 6 letzter Satz: Darf jemand in das Verzeichnis sehen? `eigeneAngaben`: Es geht um die Angaben zur eigenen Person. Für fremde Angaben gibt dieser Satz kein Recht.
    * @key 10008910/p65/abs4/z6/satz4 -/
def zugang (imVerzeichnis eigeneAngaben : Bool) : Bool := imVerzeichnis && eigeneAngaben

/-- **Gehörschutz:** Über 80 Dezibel muss ihn der Betrieb bereitstellen, über 85 muss man ihn tragen, dazwischen sicher, wenn es der Arbeitgeber anweist. Genau 80 und genau 85 Dezibel sind noch nicht darüber. -/
theorem gehoerschutz_ab_80_pflicht_ab_85 :
    noetig ⟨800, none, 0⟩ .gehoerschutzBereitstellen = .nein ∧ noetig ⟨801, none, 0⟩ .gehoerschutzBereitstellen = .ja ∧ noetig ⟨801, none, 0⟩ .informieren = .ja ∧
    noetig ⟨800, none, 0⟩ (.gehoerschutzTragen false) = .nein ∧ noetig ⟨850, none, 0⟩ (.gehoerschutzTragen false) = .offen ∧ noetig ⟨851, none, 0⟩ (.gehoerschutzTragen false) = .ja ∧
    noetig ⟨801, none, 0⟩ (.gehoerschutzTragen true) = .ja ∧ noetig ⟨800, none, 0⟩ (.gehoerschutzTragen true) = .offen := by decide

/-- **Über 85 Dezibel:** Dann braucht es Kennzeichnung, Programm und Verzeichnis. Abgrenzen muss der Betrieb nur, wenn es möglich und gerechtfertigt ist. -/
theorem mehr_pflichten_ueber_85 :
    noetig ⟨851, none, 0⟩ .bereichKennzeichnen = .ja ∧ noetig ⟨851, none, 0⟩ .programm = .ja ∧ noetig ⟨851, none, 0⟩ .verzeichnis = .ja ∧ noetig ⟨850, none, 0⟩ .verzeichnis = .nein ∧
    noetig ⟨851, none, 0⟩ (.bereichAbgrenzen .ja) = .ja ∧ noetig ⟨851, none, 0⟩ (.bereichAbgrenzen .nein) = .nein ∧ noetig ⟨850, none, 0⟩ (.bereichAbgrenzen .ja) = .nein := by decide

/-- **Kurze Spitzen zählen extra:** Ein Knall über 137 Dezibel genügt, auch wenn es sonst leise ist. -/
theorem spitzen_zaehlen_extra :
    noetig ⟨700, none, 1350⟩ .informieren = .nein ∧ noetig ⟨700, none, 1351⟩ .informieren = .ja ∧ noetig ⟨700, none, 1370⟩ .verzeichnis = .nein ∧ noetig ⟨700, none, 1371⟩ .verzeichnis = .ja := by decide

/-- **Stark schwankender Lärm:** Dann darf der Schnitt der Woche zählen, aber nur, wenn er höchstens 85 Dezibel beträgt. -/
theorem wochenschnitt :
    noetig ⟨880, some 830, 0⟩ .verzeichnis = .nein ∧ noetig ⟨880, some 850, 0⟩ .verzeichnis = .nein ∧ noetig ⟨880, some 851, 0⟩ .verzeichnis = .ja ∧ noetig ⟨840, some 851, 0⟩ .verzeichnis = .nein ∧ noetig ⟨880, some 790, 0⟩ .informieren = .nein := by decide

/-- **Büro:** Bei Arbeit, die Konzentration verlangt, sind 50 Dezibel die Grenze, ebenso im Pausenraum. Bei einfacher Büroarbeit sind es 65, in alten Büros 70. -/
theorem buero_50_dezibel :
    raumZuLaut .geistigeArbeit 500 = false ∧ raumZuLaut .geistigeArbeit 501 = true ∧ raumZuLaut .aufenthalt 501 = true ∧ raumZuLaut (.einfacheBueroarbeit false) 650 = false ∧ raumZuLaut (.einfacheBueroarbeit false) 651 = true ∧
    raumZuLaut (.einfacheBueroarbeit true) 700 = false ∧ raumZuLaut (.einfacheBueroarbeit true) 701 = true := by decide

/-- **Verzeichnis:** Nach dem Ende der Belastung geht es an die Unfallversicherung. Die eigenen Angaben darf man sehen, fremde nach diesem Gesetz nicht. -/
theorem verzeichnis_und_einsicht :
    verzeichnisBei false = .betrieb ∧ verzeichnisBei true = .unfallversicherung ∧ zugang true true = true ∧ zugang true false = false ∧ zugang false true = false := by decide

end AustrianLawLean.ASchG.Laerm
