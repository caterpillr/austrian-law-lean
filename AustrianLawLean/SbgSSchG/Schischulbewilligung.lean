import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schischul- und Snowboardschulgesetz: Schischulbewilligung (§§ 6, 7 Abs 1 und 5, 8)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 24. Dezember 2026 (Abruf der Gesamtfassung), Gesetzesnummer 10001085,
zuletzt geändert durch LGBl Nr 76/2018 (§ 37 Abs 9: in Kraft 1. Dezember 2018). Dokumentnummer von § 8 (geltend seit 19. November 2015, LGBl Nr 95/2015): `LSB40017780`. Für §§ 6 und 7 ist die Dokumentnummer nicht festgestellt (nur die Gesamtfassung gelesen).

* **§ 6 Abs 1 SSchG:** „Die Bewilligung zur Führung (Leitung) einer Schischule (Schischulbewilligung) ist von der Schischulbehörde zu erteilen, wenn die Voraussetzungen gemäß den §§ 7 und 8 erfüllt sind.“
* **§ 7 Abs 1 lit a bis e SSchG:** Eine Schischulbewilligung darf nur einer natürlichen Person erteilt werden, die (a) die österreichische Staatsbürgerschaft besitzt oder ein anderer begünstigter Staatsangehöriger im Sinn des § 1 Abs 2 des Salzburger Berufsqualifikationen-Anerkennungsgesetzes ist, (b) ihren Hauptwohnsitz in einem unter lit a fallenden Staat hat, (c) die erforderliche Verläßlichkeit und gesundheitliche Eignung besitzt, (d) die fachliche Befähigung und eine ausreichende Berufspraxis aufweist, (e) nicht bereits über eine Schischulbewilligung verfügt.
* **§ 7 Abs 5 SSchG (Satz 1):** „Als ausreichende Berufspraxis hat der Bewilligungswerber nach Ablegung der staatlichen Schilehrerprüfung oder der Diplom-Snowboardlehrerprüfung eine mindestens 25-wöchige Tätigkeit als Schilehrer nachzuweisen, wobei mindestens zwei Drittel dieser Berufspraxis in einem Gebiet mit alpinem Charakter zurückgelegt worden sein müssen.“ Satz 2 verteilt sie auf mindestens drei Wintersaisonen.
* **§ 8 Abs 1 lit b SSchG:** Die Erteilung setzt voraus, daß der Bewilligungswerber ausreichend haftpflichtversichert ist. Lit a verlangt ein geeignetes Schischulbüro, einen geeigneten Sammelplatz und ein geeignetes Anfängerübungsgelände; lit c verlangt bei einem Standort in einer anderen Gemeinde einen Stellvertreter gemäß § 11 Abs 2.
* **§ 8 Abs 5 SSchG (Satz 1):** „Eine unbeschränkte Schischulbewilligung darf für einen Standort in einer Gemeinde, in der bereits eine oder mehrere solche Schischulen ihren Standort haben, nicht erteilt werden, wenn zu erwarten ist, daß zufolge der Erteilung der beantragten weiteren Schischulbewilligung das öffentliche Interesse an der Aufrechterhaltung eines geordneten Schischulwesens in der betreffenden Gemeinde grob beeinträchtigt werden würde.“

## Geltungsbeginn

Modelliert ist der Wortlaut der Gesamtfassung vom 24. Dezember 2026; für § 8 gilt die Fassung ab 19. November 2015 (LGBl Nr 95/2015, vorher `LSB40009586`, 1. 7. 2008 bis 18. 11. 2015, nicht modelliert). `erteilungGeltend` gibt für einen Stichtag davor `offen` aus, statt die heutige Regel auf alte Fälle anzuwenden. Die Übergangsbestimmungen des § 35 (Bewilligungen nach dem Schischulgesetz 1955 oder 1976) und § 34 (Inkrafttreten des Gesetzes, Außerkrafttreten des Gesetzes 1976) sind nicht modelliert.

## Rechtsprechung

* **VwGH Ro 2020/10/0024, Erkenntnis 19. 4. 2021** (`JWT_2020100024_20210419J00`), Rechtssatz 3 (`JWR_2020100024_20210419J03`), zu § 8 Abs 5 SSchG (in der damaligen Fassung des Verfahrens): »Regelungszweck des § 8 Abs. 5 Slbg SchischulG 1989 ist die Vermeidung der groben Beeinträchtigung des öffentlichen Interesses an der Aufrechterhaltung eines geordneten Schischulwesens, wobei auch die Hintanhaltung von »mit dem Schisport im allgemeinen und dem Schiunterricht im besonderen verbundenen« Gefahren eine wesentliche Rolle spielt.« Dasselbe Erkenntnis (Rechtssatz 2) legt fest, daß die Behörde im Verfahren prüft, ob unbeschränkt oder beschränkt zu erteilen ist. Auslegung, keine Gesetzesabschrift.
* **VfGH G 69/99 u. a., Erkenntnis 16. 12. 1999** (`JFR_10008784_99G00069_01`): § 8 Abs 5 lit b SSchG in der Fassung LGBl 83/1989 (Mindestgröße bestehender und neuer Schischulen) wird als verfassungswidrig aufgehoben, die Aufhebung wirkt mit Ablauf des 30. 9. 2000. Die Mindestgröße-Klausel kommt im heutigen Text nicht mehr vor.

## Befunde

* **Ein feststehender Mangel schlägt eine offene Wertung (`mangel_schlaegt_offen`):** Ist eine Voraussetzung nach §§ 7, 8 aus den Tatsachen klar nicht erfüllt, ist die Erteilung `nein`, auch wenn die Verläßlichkeit offen bleibt.
* **Unbeschränkte Bewilligung in einem besetzten Ort (`unbeschraenkt_ohne_schulen_immer`, `unbeschraenkt_besetzt_nie_ja`):** Gibt es am Standort schon eine Schischule, ist die unbeschränkte Bewilligung nur zulässig, solange die grobe Beeinträchtigung nicht zu erwarten ist. Liegt sie vor, ist die Antwort `nein`; ein offener Befund bleibt offen. Ohne andere Schulen in der Gemeinde ist der Satz 1 nicht einschlägig (`unbeschraenkt_ohne_schulen_immer`).
* **Die Berufspraxis ist eine Grenze bei 25 Wochen (`praxis_grenze`):** 24 Wochen genügen nicht, 25 Wochen mit den Anteilen des Satzes 1 und 2 schon.

## Nicht modelliert

* Die Kriterien des Satzes 2 zu § 8 Abs 5 (Gelände, Aufstiegshilfen, Auslastung), die Beeinträchtigung selbst: sie sind die Wertung `grobBeeintraechtigt` des Aufrufers.
* § 7 Abs 2 (Verläßlichkeit bei gerichtlicher Verurteilung, Entziehung, Untersagung): der Satzbau des Textes ist nicht eindeutig, ob die Entziehung und die Untersagung Bedingungen der Verurteilung sind oder eigene Gründe. Das ist eine Lesart und bleibt `offen` (Eingabe `verlaesslichUndGesund`).
* § 7 Abs 3 (ärztliches Zeugnis), Abs 4 (Nachweis der Prüfungen, Fortbildung), Abs 6 (Absehen von Voraussetzungen).
* § 8 Abs 2 (Lage von Büro und Sammelplatz, Größe, Trennung von anderen Sammelplätzen): die Eignung ist die Wertung `raeumeGeeignet`.
* § 8 Abs 3 (Bestätigung des Versicherers) und § 8 Abs 4 (Art der Bewilligung) als Wahl des Antragstellers.
* Die Ablegung der Prüfungen und der Zeitraum der Tätigkeit; Anerkennung ausländischer Ausbildungen (§ 21a); die Bewilligung für Snowboardschulen (§§ 15a, 15b).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgSSchG.Schischulbewilligung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eingaben für die Erteilung einer Schischulbewilligung. Tatsachen sind Pflichtfelder ohne Voreinstellung;
    die Verläßlichkeit ist eine Wertung (§ 7 Abs 1 lit c). -/
structure Bewerber where
  /-- § 7 Abs 1 lit a: österreichische Staatsbürgerschaft oder begünstigter Staatsangehöriger. -/
  staatsangehoerigkeit : Bool
  /-- § 7 Abs 1 lit b: Hauptwohnsitz in einem unter lit a fallenden Staat. -/
  hauptwohnsitz : Bool
  /-- § 7 Abs 1 lit c: erforderliche Verläßlichkeit und gesundheitliche Eignung (Wertung des Aufrufers). -/
  verlaesslichUndGesund : Wertung
  /-- § 7 Abs 1 lit d: fachliche Befähigung (Prüfungen nach Abs 4). -/
  fachlichBefaehigt : Bool
  /-- § 7 Abs 5 Satz 1: Wochen der Tätigkeit als Schilehrer nach der Prüfung. -/
  praxisWochen : Nat
  /-- § 7 Abs 5 Satz 1: mindestens zwei Drittel in einem Gebiet mit alpinem Charakter. -/
  praxisAlpin : Bool
  /-- § 7 Abs 5 Satz 2: auf mindestens drei Wintersaisonen verteilt. -/
  praxisDreiSaisonen : Bool
  /-- § 7 Abs 1 lit e: noch keine Schischulbewilligung. -/
  keineSchischulbewilligung : Bool
  /-- § 8 Abs 1 lit a: geeignetes Schischulbüro, Sammelplatz und Anfängerübungsgelände. -/
  raeumeGeeignet : Wertung
  /-- § 8 Abs 1 lit b: ausreichende Haftpflichtversicherung. -/
  haftpflicht : Bool
  /-- § 8 Abs 1 lit c: der Standort liegt in einer anderen Gemeinde (Stellvertreter nötig). -/
  auswaertigerStandort : Bool
  /-- § 8 Abs 1 lit c: Stellvertreter gemäß § 11 Abs 2 ist bestellt. -/
  stellvertreter : Bool

/-- § 7 Abs 5 Sätze 1 und 2: mindestens 25 Wochen, zwei Drittel alpin, drei Saisonen (eine Grenze bei 25 Wochen). -/
def praxisGenug (wochen : Nat) (alpin dreiSaisonen : Bool) : Bool :=
  decide (25 ≤ wochen) && alpin && dreiSaisonen

/-- § 7 Abs 1 lit a, b, d, e und die Praxis des Abs 5 als Bedingungen. -/
def persoenlich (b : Bewerber) : Wertung :=
  und (ofBool b.staatsangehoerigkeit)
    (und (ofBool b.hauptwohnsitz)
      (und (ofBool (b.fachlichBefaehigt && praxisGenug b.praxisWochen b.praxisAlpin b.praxisDreiSaisonen))
        (ofBool b.keineSchischulbewilligung)))

/-- § 8 Abs 1 lit b und c: Haftpflicht und, bei auswärtigem Standort, der Stellvertreter. -/
def sachlich (b : Bewerber) : Wertung :=
  und (ofBool b.haftpflicht)
    (ofBool (!b.auswaertigerStandort || b.stellvertreter))

/-- § 6 Abs 1 mit §§ 7 und 8: die Bewilligung ist zu erteilen, wenn alle Voraussetzungen erfüllt sind.
    Ein feststehender Mangel ergibt `nein`, auch wenn eine Wertung offen ist. -/
def erteilung (b : Bewerber) : Wertung :=
  und (persoenlich b) (und b.verlaesslichUndGesund (und (sachlich b) b.raeumeGeeignet))

/-- § 8 Abs 5 Satz 1: eine unbeschränkte Bewilligung ist nicht zu erteilen, wenn in der Gemeinde schon Schischulen
    stehen und die grobe Beeinträchtigung zu erwarten ist. `vorhandeneSchulen` ist die Tatsache, `beeintraechtigt` die Wertung. -/
def unbeschraenktZulaessig (vorhandeneSchulen : Bool) (beeintraechtigt : Wertung) : Wertung :=
  if vorhandeneSchulen then nicht beeintraechtigt else ja

/-- Geltungsbeginn der Fassung des § 8 (LGBl Nr 95/2015, in Kraft 19. November 2015). -/
def fassungSeit : AustrianLawLean.Grundlagen.Datum := ⟨2015, 11, 19⟩

/-- Erteilung zum Stichtag: vor Geltungsbeginn der heutigen Fassung ist das Ergebnis `offen`, nicht die heutige Regel. -/
def erteilungGeltend (b : Bewerber) (stichtag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag fassungSeit then offen else erteilung b

/-- Beispiel: ein Bewerber, der alle Voraussetzungen erfüllt (25 Wochen, zwei Drittel alpin, drei Saisonen). -/
def beispielBewerber : Bewerber :=
  { staatsangehoerigkeit := true, hauptwohnsitz := true, verlaesslichUndGesund := ja,
    fachlichBefaehigt := true, praxisWochen := 25, praxisAlpin := true, praxisDreiSaisonen := true,
    keineSchischulbewilligung := true, raeumeGeeignet := ja, haftpflicht := true,
    auswaertigerStandort := false, stellvertreter := false }

/-- Beispiel: die Verläßlichkeit ist offen, sonst alles erfüllt. -/
def beispielOffen : Bewerber := { beispielBewerber with verlaesslichUndGesund := offen }

/-- Beispiel: keine Haftpflichtversicherung, sonst alles erfüllt. -/
def beispielOhneHaftpflicht : Bewerber := { beispielBewerber with haftpflicht := false }

/-- Beispiel: ein Bewerber mit 24 Wochen Praxis. -/
def beispielZuWenigPraxis : Bewerber := { beispielBewerber with praxisWochen := 24 }

/-- Grenze der Praxis (§ 7 Abs 5 Satz 1): 24 Wochen genügen nicht, 25 Wochen schon. -/
theorem praxis_grenze : praxisGenug 24 true true = false ∧ praxisGenug 25 true true = true := by
  decide

/-- Beispiel für ein Ergebnis `ja`: alle Voraussetzungen erfüllt. -/
example : erteilung beispielBewerber = ja := by decide

/-- Ein feststehender Mangel schlägt eine offene Wertung: ohne Haftpflicht ist die Erteilung `nein`, nicht `offen`. -/
theorem mangel_schlaegt_offen : erteilung beispielOhneHaftpflicht = nein ∧ erteilung beispielOffen = offen := by
  decide

/-- Eine zu kurze Praxis verhindert die Erteilung. -/
example : erteilung beispielZuWenigPraxis = nein := by decide

/-- § 8 Abs 5: ohne bestehende Schulen in der Gemeinde ist die unbeschränkte Bewilligung nicht eingeschränkt. -/
theorem unbeschraenkt_ohne_schulen_immer (w : Wertung) : unbeschraenktZulaessig false w = ja := by
  rfl

/-- § 8 Abs 5: liegt die grobe Beeinträchtigung vor, ist die unbeschränkte Bewilligung `nein`, nicht `offen`. -/
theorem unbeschraenkt_besetzt_nie_ja :
    unbeschraenktZulaessig true ja = nein ∧ unbeschraenktZulaessig true offen = offen := by
  decide

/-- Eine Beispielrechnung für die Art der Bewilligung: in einer Gemeinde mit Schulen und ohne Beeinträchtigung ist die unbeschränkte Bewilligung zulässig. -/
example : unbeschraenktZulaessig true nein = ja := by decide

/-- Geltungsbeginn (§ 8 Fassung LGBl 95/2015): am Tag vor dem 19. November 2015 `offen`, am 19. November 2015 die heutige Regel. -/
theorem geltung_grenze :
    erteilungGeltend beispielBewerber ⟨2015, 11, 18⟩ = offen ∧ erteilungGeltend beispielBewerber ⟨2015, 11, 19⟩ = ja := by
  decide

end AustrianLawLean.SbgSSchG.Schischulbewilligung
