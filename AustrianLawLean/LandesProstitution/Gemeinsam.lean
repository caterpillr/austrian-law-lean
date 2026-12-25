import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinsame Bausteine der Landes-Prostitutionsgesetze (Alter, Abstand, Erlöschen, Zeitfolge)

Hilfsmodul für `WrProstG`, `StmkProstG`, `KtnProstG` und `NOeProstG`. Es zitiert keine Norm selbst; die Gesetzestexte stehen in den
Dateiköpfen der vier Module. Hier liegt, was mehrere Länder gleich rechnen:

* **Alter:** Die Verbote knüpfen an das nicht vollendete 18. Lebensjahr (Wien: ‚minderjährig‘, § 21 Abs 2 ABGB; Steiermark und
  Niederösterreich: 18. Lebensjahr). Gerechnet wird aus Geburtstag und Stichtag über `Grundlagen.Lebensalter`: Am 18. Geburtstag ist das
  Lebensjahr nach der Konvention des Projekts (§ 903 Satz 1 ABGB) schon vollendet. Eine Eingabe, die es nicht geben kann (Stichtag vor
  der Geburt, kein Kalendertag), gibt `none`.
* **Umkreis:** Ob eine Einrichtung genau an der Grenze (300 m, 250 m) noch ‚im Umkreis‘ liegt, sagt das Gesetz nicht. Die Lesart ist
  eine Eingabe mit der Voreinstellung `offen` (`abstandAusreichend`).
* **Erlöschen einer Bordellbewilligung:** Steiermark (§ 8 Abs 1 Satz 1) und Kärnten (§ 9 Satz 1) sagen dasselbe: ein Jahr bis zur
  Aufnahme, mehr als sechs Monate Unterbrechung (`erloschen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesProstitution.Gemeinsam

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Zwei Tage in dieser Reihenfolge (nicht rückwärts), beide Kalendertage. Alles andere ist eine Eingabe, die es nicht geben kann. -/
def zeitfolge (frueher spaeter : Datum) : Bool :=
  frueher.gueltig && spaeter.gueltig && Datum.le frueher spaeter

/-- Die Zeitfolge eines Verfahrens: Beginn (Antrag, Einlangen), heutiger Tag und ein etwaiger Bescheid oder eine Untersagung (`none`: keine) liegen in dieser
Reihenfolge und sind Kalendertage. Alles andere ist eine Eingabe, die es nicht geben kann. -/
def zeitfolgeMitErledigung (beginn heute : Datum) (erledigtAm : Option Datum) : Bool :=
  zeitfolge beginn heute &&
    (match erledigtAm with
      | none => true
      | some e => zeitfolge beginn e && zeitfolge e heute)

/-- Minderjährig (Wien § 4 Abs 1 lit a WPG 2011 mit § 21 Abs 2 ABGB): das 18. Lebensjahr am Stichtag noch nicht vollendet, gerechnet aus
dem Geburtstag über `Datum.vollendetAmAnfang`. `none`: Stichtag vor der Geburt oder kein Kalendertag. -/
def unter18 (geburt stichtag : Datum) : Option Bool :=
  if zeitfolge geburt stichtag then some (!Datum.vollendetAmAnfang geburt stichtag 18) else none

/-- Das Lebensjahr ist am 18. Geburtstag schon vollendet; am Tag davor nicht. Beide Seiten, gerechnet über den Kalender. -/
theorem unter18_grenze :
    unter18 ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ = some true ∧ unter18 ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ = some false ∧
    unter18 ⟨2009, 3, 1⟩ ⟨2027, 3, 2⟩ = some false ∧ unter18 ⟨2009, 3, 1⟩ ⟨2009, 2, 28⟩ = none := by
  decide +kernel

/-- Ob eine Einrichtung im Umkreis liegt, wenn sie genau so weit entfernt ist wie die Grenze, sagt der Text nicht (Lesart). Eingaben:
die Grenze in Metern, die Lesart (`ja`: die Einrichtung genau an der Grenze liegt noch im Umkreis; `nein`: nicht; Voreinstellung nirgends,
die Eingabe nennt sie) und der Abstand zur nächsten Einrichtung in Metern (`none`: nicht angegeben). Ergebnis: ob der Abstand reicht.
Unter der Grenze `nein`, über der Grenze `ja`, genau an der Grenze nach der Lesart, ohne Angabe `offen`. -/
def abstandAusreichend (grenze : Nat) (grenzeImUmkreis : Wertung) : Option Nat → Wertung
  | none => .offen
  | some m => if m < grenze then .nein else if grenze < m then .ja else Wertung.nicht grenzeImUmkreis

/-- Am Beispiel 300 m: 299 m `nein`, 301 m `ja`, genau 300 m folgt der Lesart (`ja`, `nein` oder `offen`). -/
theorem abstand_grenze_lesart :
    abstandAusreichend 300 .offen (some 299) = .nein ∧ abstandAusreichend 300 .offen (some 301) = .ja ∧
    abstandAusreichend 300 .offen (some 300) = .offen ∧ abstandAusreichend 300 .ja (some 300) = .nein ∧
    abstandAusreichend 300 .nein (some 300) = .ja ∧ abstandAusreichend 300 .offen none = .offen := by decide

/-- Über der Grenze genügt der Abstand bei jeder Lesart, unter der Grenze bei keiner: die Lesart wirkt nur an der Grenze selbst. -/
theorem abstand_lesart_nur_an_der_grenze (grenze m : Nat) (l : Wertung) :
    (grenze < m → abstandAusreichend grenze l (some m) = .ja) ∧
    (m < grenze → abstandAusreichend grenze l (some m) = .nein) := by
  constructor
  · intro h; simp [abstandAusreichend, Nat.not_lt.mpr (Nat.le_of_lt h), h]
  · intro h; simp [abstandAusreichend, h]

/-- Ist `tag` spätestens am rechnerischen Ende `ende` (mit offener Verschiebung auf den nächsten Werktag)? Bis zum rechnerischen Ende
ist die Antwort `ja`. Die Tageszählung der Fristbausteine trägt erst ab dem Jahr 2000 (`Datum.toTag`); endet die Frist davor, wird
nur mit dem Kalenderdatum verglichen: An den fünf Tagen nach dem Ende ist die Antwort `offen` (ob das Ende auf einen Werktag
rückt, wird dort nicht gerechnet), danach `nein`. -/
def bisFristende (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if 2000 ≤ ende.jahr then Fristende.rechtzeitigMitOderOhneVerschiebung ende tag
  else if Datum.lt ende.folgetag.folgetag.folgetag.folgetag.folgetag tag then .nein else .offen

/-- Erlöschen einer Bordellbewilligung (Steiermark § 8 Abs 1 Satz 1, Kärnten § 9 Satz 1): nicht innerhalb eines Jahres nach der
Rechtskraft aufgenommen oder für mehr als sechs Monate unterbrochen. Eingaben: die Rechtskraft, der Tag der Aufnahme (`none`:
bisher nicht aufgenommen), der erste Tag der laufenden Unterbrechung (`none`: keine) und der Tag der Beurteilung. Das Jahr ist
`Datum.plusMonate` um zwölf Monate, die Unterbrechung zählt vom ersten Tag an (Zählweise als Lesart); ob ein Fristende auf einem freien Tag
auf den nächsten Werktag rückt, ist offen (Ergebnis dazwischen `offen`). `none`: eine Zeitfolge, die es nicht geben kann (Aufnahme oder
Unterbrechung vor der Rechtskraft, Unterbrechung vor der Aufnahme oder ohne Aufnahme, ein Tag nach dem Tag der Beurteilung). -/
def erloschen (rechtskraft : Datum) (aufnahme unterbrochenSeit : Option Datum) (heute : Datum) : Option Wertung :=
  let folgeOk : Bool :=
    zeitfolge rechtskraft heute &&
      (match aufnahme with
        | none => true
        | some a => zeitfolge rechtskraft a && zeitfolge a heute) &&
      (match unterbrochenSeit, aufnahme with
        | none, _ => true
        | some _, none => false
        | some u, some a => zeitfolge a u && zeitfolge u heute)
  if folgeOk then
    let ende := Datum.plusMonate rechtskraft 12
    let aufnahmeVersaeumt : Wertung :=
      Wertung.nicht (bisFristende ende (aufnahme.getD heute))
    let unterbrochenZuLang : Wertung :=
      match unterbrochenSeit with
      | none => .nein
      | some u => Wertung.nicht (bisFristende (Datum.plusMonate u 6) heute)
    some (Wertung.oder aufnahmeVersaeumt unterbrochenZuLang)
  else none

/-- Eine 1998 rechtskräftige und im Folgemonat genutzte Bewilligung ist nicht erloschen; ebenso eine vom März 1999, deren Betrieb
im Dezember 1999 aufgenommen wurde (Frist bis März 2000). -/
example : erloschen ⟨1998, 3, 2⟩ (some ⟨1998, 4, 1⟩) none ⟨2026, 1, 1⟩ = some .nein ∧
    erloschen ⟨1999, 3, 1⟩ (some ⟨1999, 12, 1⟩) none ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

/-- Aufgenommen erst drei Wochen nach dem Jahr: erloschen; am zweiten Tag danach `offen`. -/
example : erloschen ⟨1998, 3, 2⟩ (some ⟨1999, 3, 25⟩) none ⟨2026, 1, 1⟩ = some .ja ∧
    erloschen ⟨1998, 3, 2⟩ (some ⟨1999, 3, 4⟩) none ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-- Unterbrechung ab 20. Dezember 1998: die sechs Monate enden vor 2000; ein Jahr später ist die Bewilligung erloschen. -/
example : erloschen ⟨1998, 3, 2⟩ (some ⟨1998, 4, 1⟩) (some ⟨1998, 12, 20⟩) ⟨1999, 12, 20⟩ = some .ja := by decide +kernel

end AustrianLawLean.LandesProstitution.Gemeinsam
