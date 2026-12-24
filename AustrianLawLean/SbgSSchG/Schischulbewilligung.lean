import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schischul- und Snowboardschulgesetz: Schischulbewilligung (§§ 6, 7 und 8)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 24. Dezember 2026 (Abruf der Gesamtfassung), Gesetzesnummer 10001085,
zuletzt geändert durch LGBl Nr 76/2018 (§ 37 Abs 9: in Kraft 1. Dezember 2018). Dokumentnummern (Reader, 24. 12. 2026): § 6 `LSB40021500` (ab 1. 12. 2018), § 7 `LSB40019482` (ab 1. 7. 2017), § 8 `LSB40017780` (ab 19. 11. 2015, LGBl Nr 95/2015).

* **§ 6 Abs 1 SSchG:** „Die Bewilligung zur Führung (Leitung) einer Schischule (Schischulbewilligung) ist von der Schischulbehörde zu erteilen, wenn die Voraussetzungen gemäß den §§ 7 und 8 erfüllt sind.“
* **§ 7 Abs 1 lit a bis e SSchG:** Eine Schischulbewilligung darf nur einer natürlichen Person erteilt werden, die (a) die österreichische Staatsbürgerschaft besitzt oder ein anderer begünstigter Staatsangehöriger im Sinn des § 1 Abs 2 des Salzburger Berufsqualifikationen-Anerkennungsgesetzes ist, (b) ihren Hauptwohnsitz in einem unter lit a fallenden Staat hat, (c) die erforderliche Verläßlichkeit und gesundheitliche Eignung besitzt, (d) die fachliche Befähigung und eine ausreichende Berufspraxis aufweist, (e) nicht bereits über eine Schischulbewilligung verfügt.
* **§ 7 Abs 5 SSchG (Satz 1):** „Als ausreichende Berufspraxis hat der Bewilligungswerber nach Ablegung der staatlichen Schilehrerprüfung oder der Diplom-Snowboardlehrerprüfung eine mindestens 25-wöchige Tätigkeit als Schilehrer nachzuweisen, wobei mindestens zwei Drittel dieser Berufspraxis in einem Gebiet mit alpinem Charakter zurückgelegt worden sein müssen […].“ Satz 2 verteilt sie auf mindestens drei Wintersaisonen.
* **§ 8 Abs 1 lit b SSchG:** Die Erteilung setzt voraus, daß der Bewilligungswerber ausreichend haftpflichtversichert ist. Lit a verlangt ein geeignetes Schischulbüro, einen geeigneten Sammelplatz und ein geeignetes Anfängerübungsgelände; lit c verlangt bei einem Standort in einer anderen Gemeinde einen Stellvertreter gemäß § 11 Abs 2.
* **§ 8 Abs 5 SSchG (Satz 1):** „Eine unbeschränkte Schischulbewilligung darf für einen Standort in einer Gemeinde, in der bereits eine oder mehrere solche Schischulen ihren Standort haben, nicht erteilt werden, wenn zu erwarten ist, daß zufolge der Erteilung der beantragten weiteren Schischulbewilligung das öffentliche Interesse an der Aufrechterhaltung eines geordneten Schischulwesens in der betreffenden Gemeinde grob beeinträchtigt werden würde.“

## Geltungsbeginn

Modelliert ist der Wortlaut der Gesamtfassung vom 24. Dezember 2026 für §§ 6, 7 und 8 zusammen; alle drei gelten gemeinsam in dieser Fassung seit 1. Dezember 2018 (§ 6 `LSB40021500` ab 1. 12. 2018, § 7 `LSB40019482` ab 1. 7. 2017, § 8 `LSB40017780` ab 19. 11. 2015). `erteilungGeltend` gibt für einen Stichtag davor `offen` aus, statt die heutige Regel auf alte Fälle anzuwenden. Ebenso `offen` ist ein Verfahren, das am 1. Dezember 2018 schon anhängig war: nach § 37 Abs 9 sind die beim Inkrafttreten anhängigen Verfahren nach den bis dahin geltenden Vorschriften zu Ende zu führen. Die Übergangsbestimmungen des § 35 (Bewilligungen nach dem Schischulgesetz 1955 oder 1976) und § 34 (Inkrafttreten des Gesetzes, Außerkrafttreten des Gesetzes 1976) sind nicht modelliert.

## Rechtsprechung

* **VwGH Ro 2020/10/0024, Erkenntnis 19. 4. 2021** (`JWT_2020100024_20210419J00`), Rechtssatz 3 (`JWR_2020100024_20210419J03`), zu § 8 Abs 5 SSchG: »Regelungszweck des § 8 Abs. 5 Slbg SchischulG 1989 ist die Vermeidung der groben Beeinträchtigung des öffentlichen Interesses an der Aufrechterhaltung eines geordneten Schischulwesens, wobei auch die Hintanhaltung von »mit dem Schisport im allgemeinen und dem Schiunterricht im besonderen verbundenen« Gefahren eine wesentliche Rolle spielt.« Dasselbe Erkenntnis (Rechtssatz 2) legt fest, daß die Behörde im Verfahren prüft, ob unbeschränkt oder beschränkt zu erteilen ist. Auslegung, keine Gesetzesabschrift. Nach Rechtssatz 1 desselben Erkenntnisses umschreibt § 8 Abs 2 die Eignung nach § 8 Abs 1 lit a nicht abschließend; sie ist hier die Wertung `raeumeGeeignet`.
* **VfGH G 69/99 u. a., Erkenntnis 16. 12. 1999** (`JFR_10008784_99G00069_01`): § 8 Abs 5 lit b SSchG in der Fassung LGBl 83/1989 (Mindestgröße bestehender und neuer Schischulen) wird als verfassungswidrig aufgehoben, die Aufhebung wirkt mit Ablauf des 30. 9. 2000. Die Mindestgröße-Klausel kommt im heutigen Text nicht mehr vor.

## Befunde

* **Ein feststehender Mangel schlägt eine offene Wertung (`mangel_schlaegt_offen`):** Ist eine Voraussetzung nach §§ 7, 8 aus den Tatsachen klar nicht erfüllt, ist die Erteilung `nein`, auch wenn die Verläßlichkeit offen bleibt.
* **Verurteilung, Entziehung und Untersagung nach § 7 Abs 2 schließen die Verläßlichkeit aus (`entzug_schliesst_aus`):** die Erteilung ist dann `nein`, auch wenn die übrige Wertung offen ist. **Lesart:** Der Satz reiht „wenn … verurteilt ist, wenn ihm … entzogen … oder … untersagt worden ist“ ohne „oder“ nach dem ersten Glied; das Modell liest eine Aufzählung.
* **Unbeschränkte Bewilligung in einem besetzten Ort (`unbeschraenkt_gesamt`):** Bestehen in der Gemeinde schon unbeschränkte Schischulen und ist der Antrag unbeschränkt, ist bei zu erwartender grober Beeinträchtigung zu versagen, bei offener Prognose bleibt das Ergebnis offen. Der beschränkte Antrag ist davon nicht berührt.
* **Die Berufspraxis ist eine Grenze bei 25 Wochen (`praxis_grenze`):** 24 Wochen genügen ohne Absehen nach § 7 Abs 6 nicht, 25 Wochen mit zwei Dritteln alpin und drei Saisonen schon. Von der staatlichen Schilehrerprüfung kann nicht abgesehen werden (`schilehrerpruefung_unverzichtbar`). Das Absehen vom Hauptwohnsitz und das von Befähigung und Praxis sind getrennte Wertungen, weil Abs 6 lit c nur für das zweite gilt.

## Nicht modelliert

* Die Kriterien des Satzes 2 zu § 8 Abs 5 (Gelände, Aufstiegshilfen, Auslastung) und die Beeinträchtigung selbst: Wertung `beeintraechtigt` des Aufrufers. Die durch Verordnung gebildeten Schischulgebiete (Satz 3) sind nur über die Eingabe `vorhandeneSchulen` erfasst.
* § 7 Abs 3 (ärztliches Zeugnis), Abs 4 (Vorlage der Zeugnisse, Fortbildungsbestätigung). Die Voraussetzungen des Absehens nach § 7 Abs 6 lit a bis c sind nicht geprüft (Wertungen `absehenWohnsitz` und `absehenBefaehigung`).
* § 7 Abs 5 Satz 3 und 4 (frühester Abschluss drei Kalenderjahre nach der Prüfung, Überprüfung nach mehr als zehn Jahren): nicht berechnet, Eingabe `praxisZeitregel`.
* § 7 Abs 2 letzter Satz (Nachweise aus anderen Staaten).
* § 8 Abs 2 (Lage und Größe von Büro und Sammelplatz): Wertung `raeumeGeeignet`; § 8 Abs 3 (Bestätigung des Versicherers).
* § 9 Abs 2a: Erlässt die Behörde nicht binnen drei Monaten den Bescheid, gilt die Bewilligung als erteilt. `erteilung` sagt nur, ob sie nach § 6 Abs 1 zu erteilen ist, nicht ob eine Bewilligung besteht.
* § 35 Abs 1 (Bewilligungen nach den Schischulgesetzen 1955 und 1976 gelten fort): sie zählen bei der Eingabe `keineSchischulbewilligung`. Die übrigen Übergangsbestimmungen (§§ 35 bis 38) sind außer § 37 Abs 9 nicht modelliert; ob eine nach früherem Recht abgelegte Prüfung genügt (§ 35 Abs 3), ist Teil der Eingaben `schilehrerpruefung` und `uebrigeBefaehigung`.
* § 9 Abs 2 (Auflagen, Bedingungen, Befristung der Bewilligung).
* Anerkennung ausländischer Ausbildungen (§ 21a); die Bewilligung für Snowboardschulen (§§ 15a, 15b).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8 Salzburger Schischul- und Snowboardschulgesetz (Schischulbewilligung), § 37 Abs 9 | `entzug_schliesst_aus`, `schilehrerpruefung_unverzichtbar`, `altverfahren_offen`

namespace AustrianLawLean.SbgSSchG.Schischulbewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eingaben für die Erteilung einer Schischulbewilligung. Tatsachen sind Pflichtfelder ohne Voreinstellung;
    Wertungen werden übergeben (ohne Voreinstellung). -/
structure Bewerber where
  /-- § 7 Abs 1 lit a: österreichische Staatsbürgerschaft oder begünstigter Staatsangehöriger (Eingabe). -/
  staatsangehoerigkeit : Bool
  /-- § 7 Abs 1 lit b: Hauptwohnsitz in einem unter lit a fallenden Staat. -/
  hauptwohnsitz : Bool
  /-- § 7 Abs 1 Einleitung: der Bewerber ist eine natürliche Person. -/
  natuerlichePerson : Bool
  /-- § 7 Abs 6 lit a und b: Wertung, ob vom Hauptwohnsitz (Abs 1 lit b) abgesehen wird. -/
  absehenWohnsitz : Wertung
  /-- § 7 Abs 6 lit a bis c: Wertung, ob von Befähigung und Berufspraxis (Abs 1 lit d) abgesehen wird, nie von der
      staatlichen Schilehrerprüfung. -/
  absehenBefaehigung : Wertung
  /-- § 7 Abs 1 lit c: erforderliche Verläßlichkeit und gesundheitliche Eignung im Übrigen (Wertung des Aufrufers). -/
  verlaesslichUndGesund : Wertung
  /-- § 7 Abs 2 Satz 1: laut Strafregisterbescheinigung wegen eines dort genannten Verhaltens gerichtlich verurteilt. -/
  verurteilt : Bool
  /-- § 7 Abs 2 Satz 1: Bewilligung entzogen (§ 15 Abs 3) oder Tätigkeit als Lehrkraft vorübergehend untersagt. -/
  entzogenOderUntersagt : Bool
  /-- § 7 Abs 4 mit Abs 6: staatliche Schilehrerprüfung (oder nach § 21a als gleichwertig anerkannt); von ihr kann nicht abgesehen werden. -/
  schilehrerpruefung : Bool
  /-- § 7 Abs 4: die übrigen Nachweise (Fortbildung, Schiführerprüfung, Unternehmerprüfung). -/
  uebrigeBefaehigung : Bool
  /-- § 7 Abs 5 Satz 1: Wochen der Tätigkeit als Schilehrer nach der Prüfung. -/
  praxisWochen : Nat
  /-- § 7 Abs 5 Satz 1: mindestens zwei Drittel in einem Gebiet mit alpinem Charakter. -/
  praxisAlpin : Bool
  /-- § 7 Abs 5 Satz 2: auf mindestens drei Wintersaisonen verteilt. -/
  praxisDreiSaisonen : Bool
  /-- § 7 Abs 5 Sätze 3 und 4: die Zeitregeln (frühester Abschluss, Überprüfung bei alter Praxis) sind eingehalten. -/
  praxisZeitregel : Bool
  /-- § 7 Abs 1 lit e: noch keine Schischulbewilligung (auch keine nach § 35 Abs 1 fortgeltende). -/
  keineSchischulbewilligung : Bool
  /-- § 8 Abs 1 lit a: geeignetes Schischulbüro, Sammelplatz und Anfängerübungsgelände (Wertung, Abs 2). -/
  raeumeGeeignet : Wertung
  /-- § 8 Abs 1 lit b: ausreichende Haftpflichtversicherung. -/
  haftpflicht : Bool
  /-- § 8 Abs 1 lit c: der Standort liegt in einer anderen Gemeinde (Stellvertreter nötig). -/
  auswaertigerStandort : Bool
  /-- § 8 Abs 1 lit c: Stellvertreter gemäß § 11 Abs 2 ist bestellt. -/
  stellvertreter : Bool
  /-- Der Antrag ist auf eine unbeschränkte Bewilligung gerichtet (§ 8 Abs 4). -/
  unbeschraenkt : Bool
  /-- § 8 Abs 5 Sätze 1 und 3: in der Gemeinde (oder im verordneten Schischulgebiet) bestehen schon unbeschränkte Schischulen. -/
  vorhandeneSchulen : Bool
  /-- § 8 Abs 5 Satz 1: grobe Beeinträchtigung zu erwarten (Wertung des Aufrufers). -/
  beeintraechtigt : Wertung
  /-- § 37 Abs 9 Satz 2: das Verfahren war am 1. Dezember 2018 schon anhängig. -/
  altverfahren : Bool

/-- § 7 Abs 2 Satz 1: Verurteilung, Entziehung oder Untersagung schließen die Verläßlichkeit aus (Lesart: Aufzählung). -/
def verlaesslich (verurteilt entzogen : Bool) (uebrige : Wertung) : Wertung :=
  if verurteilt || entzogen then nein else uebrige

/-- § 7 Abs 5 Sätze 1 und 2: mindestens 25 Wochen, zwei Drittel alpin, drei Saisonen (eine Grenze bei 25 Wochen). -/
def praxisGenug (wochen : Nat) (alpin dreiSaisonen : Bool) : Bool :=
  decide (25 ≤ wochen) && alpin && dreiSaisonen

/-- § 7 Abs 1 lit a, b, d und e mit Abs 4 bis 6: nach Abs 6 kann von lit b und lit d abgesehen werden, nicht aber von der
    staatlichen Schilehrerprüfung. Lit c steht in `verlaesslich`. -/
def persoenlich (b : Bewerber) : Wertung :=
  und (ofBool b.natuerlichePerson)
    (und (ofBool b.staatsangehoerigkeit)
      (und (oder (ofBool b.hauptwohnsitz) b.absehenWohnsitz)
        (und (ofBool b.schilehrerpruefung)
          (und (oder (ofBool b.uebrigeBefaehigung) b.absehenBefaehigung)
            (und (oder (ofBool (praxisGenug b.praxisWochen b.praxisAlpin b.praxisDreiSaisonen && b.praxisZeitregel)) b.absehenBefaehigung)
              (ofBool b.keineSchischulbewilligung))))))

/-- § 8 Abs 1 lit b und c: Haftpflicht und, bei auswärtigem Standort, der Stellvertreter. -/
def sachlich (b : Bewerber) : Wertung :=
  und (ofBool b.haftpflicht)
    (ofBool (!b.auswaertigerStandort || b.stellvertreter))

/-- § 8 Abs 5 Satz 1: eine unbeschränkte Bewilligung ist nicht zu erteilen, wenn schon unbeschränkte Schischulen bestehen
    und die grobe Beeinträchtigung zu erwarten ist. Ohne bestehende Schulen oder bei beschränktem Antrag ist sie nicht eingeschränkt. -/
def unbeschraenktZulaessig (vorhandeneSchulen : Bool) (beeintraechtigt : Wertung) : Wertung :=
  if vorhandeneSchulen then nicht beeintraechtigt else ja

/-- § 6 Abs 1 mit §§ 7 und 8: die Bewilligung ist zu erteilen, wenn alle Voraussetzungen erfüllt sind.
    Ein feststehender Mangel ergibt `nein`, auch wenn eine Wertung offen ist. Bei unbeschränktem Antrag gilt zusätzlich § 8 Abs 5.
    Ein `nein` zum unbeschränkten Antrag sagt nicht, dass auch eine beschränkte Bewilligung ausscheidet; das hat die Behörde
    zu prüfen (VwGH Ro 2020/10/0024, Rechtssatz 2). Ob eine Bewilligung nach § 9 Abs 2a als erteilt gilt, sagt die Funktion nicht. -/
def erteilung (b : Bewerber) : Wertung :=
  let basis := und (persoenlich b) (und (verlaesslich b.verurteilt b.entzogenOderUntersagt b.verlaesslichUndGesund)
    (und (sachlich b) b.raeumeGeeignet))
  if b.unbeschraenkt then und basis (unbeschraenktZulaessig b.vorhandeneSchulen b.beeintraechtigt) else basis

/-- Geltungsbeginn der drei Vorschriften in der modellierten Fassung (§ 6 ab 1. 12. 2018, in Kraft mit allen drei). -/
def fassungSeit : Datum := ⟨2018, 12, 1⟩

/-- Erteilung zum Stichtag: vor dem Geltungsbeginn der modellierten Fassungen und in einem am 1. Dezember 2018
    anhängigen Verfahren (§ 37 Abs 9) ist das Ergebnis `offen`. -/
def erteilungGeltend (b : Bewerber) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungSeit || b.altverfahren then offen else erteilung b

/-- Beispiel: ein Bewerber, der alle Voraussetzungen erfüllt (25 Wochen, zwei Drittel alpin, drei Saisonen), beschränkt beantragt. -/
def beispielBewerber : Bewerber :=
  { natuerlichePerson := true, staatsangehoerigkeit := true, hauptwohnsitz := true, absehenWohnsitz := nein, absehenBefaehigung := nein,
    verlaesslichUndGesund := ja, verurteilt := false, entzogenOderUntersagt := false,
    schilehrerpruefung := true, uebrigeBefaehigung := true, praxisZeitregel := true, altverfahren := false, praxisWochen := 25, praxisAlpin := true, praxisDreiSaisonen := true,
    keineSchischulbewilligung := true, raeumeGeeignet := ja, haftpflicht := true,
    auswaertigerStandort := false, stellvertreter := false,
    unbeschraenkt := false, vorhandeneSchulen := false, beeintraechtigt := nein }

/-- Beispiel: die Verläßlichkeit ist offen, sonst alles erfüllt. -/
def beispielOffen : Bewerber := { beispielBewerber with verlaesslichUndGesund := offen }

/-- Beispiel: keine Haftpflichtversicherung, sonst alles erfüllt. -/
def beispielOhneHaftpflicht : Bewerber := { beispielBewerber with haftpflicht := false }

/-- Beispiel: ein Bewerber mit 24 Wochen Praxis, ohne Ausnahme nach Abs 6. -/
def beispielZuWenigPraxis : Bewerber := { beispielBewerber with praxisWochen := 24 }

/-- Grenze der Praxis (§ 7 Abs 5 Satz 1): 24 Wochen genügen nicht, 25 Wochen schon. -/
theorem praxis_grenze : praxisGenug 24 true true = false ∧ praxisGenug 25 true true = true := by
  decide

/-- Beispiel für ein Ergebnis `ja`: alle Voraussetzungen erfüllt. -/
example : erteilung beispielBewerber = ja := by decide

/-- Ein feststehender Mangel schlägt eine offene Wertung: ohne Haftpflicht ist die Erteilung trotz offener Verläßlichkeit `nein`. -/
theorem mangel_schlaegt_offen : erteilung { beispielOffen with haftpflicht := false } = nein ∧ erteilung beispielOffen = offen := by
  decide

/-- Eine zu kurze Praxis verhindert die Erteilung, wenn keine Ausnahme nach Abs 6 greift. -/
example : erteilung beispielZuWenigPraxis = nein := by decide

/-- Eine Ausnahme nach Abs 6 offen lassen heißt, die Erteilung offen lassen, nicht `nein`. -/
example : erteilung { beispielZuWenigPraxis with absehenBefaehigung := offen } = offen := by decide

/-- Ausgewiesen (entfaltet die Definition). § 8 Abs 5: ohne bestehende Schulen in der Gemeinde ist die unbeschränkte Bewilligung nicht eingeschränkt. -/
theorem unbeschraenkt_ohne_schulen_immer (w : Wertung) : unbeschraenktZulaessig false w = ja := by
  rfl

/-- Ausgewiesen (entfaltet die Definition). § 8 Abs 5: liegt die grobe Beeinträchtigung vor, ist die unbeschränkte Bewilligung `nein`, bei offener Wertung `offen`. -/
theorem unbeschraenkt_beeintraechtigt_nicht_ja :
    unbeschraenktZulaessig true ja = nein ∧ unbeschraenktZulaessig true offen = offen := by
  decide

/-- Beispiel: in einer Gemeinde mit unbeschränkten Schulen ohne Beeinträchtigung ist die unbeschränkte Bewilligung zulässig. -/
example : unbeschraenktZulaessig true nein = ja := by decide

/-- Geltungsbeginn (1. Dezember 2018): am 30. November 2018 `offen`, am 1. Dezember 2018 die heutige Regel. -/
theorem geltung_grenze :
    erteilungGeltend beispielBewerber ⟨2018, 11, 30⟩ = offen ∧ erteilungGeltend beispielBewerber ⟨2018, 12, 1⟩ = ja := by
  decide

/-- § 7 Abs 2: Verurteilung, Entziehung oder Untersagung geben `nein`, auch bei offener übriger Wertung. -/
theorem entzug_schliesst_aus :
    erteilung { beispielOffen with verurteilt := true } = nein ∧
    erteilung { beispielOffen with entzogenOderUntersagt := true } = nein := by
  decide

/-- § 8 Abs 5 an der Erteilung: unbeschränkt neben bestehenden Schulen je nach Prognose; beschränkt nicht berührt. -/
theorem unbeschraenkt_gesamt :
    erteilung { beispielBewerber with unbeschraenkt := true, vorhandeneSchulen := true, beeintraechtigt := ja } = nein ∧
    erteilung { beispielBewerber with unbeschraenkt := true, vorhandeneSchulen := true, beeintraechtigt := offen } = offen ∧
    erteilung { beispielBewerber with unbeschraenkt := true, vorhandeneSchulen := true, beeintraechtigt := nein } = ja ∧
    erteilung { beispielBewerber with vorhandeneSchulen := true, beeintraechtigt := ja } = ja := by
  decide

/-- Die übrigen Voraussetzungen, je einzeln verneint; der Stellvertreter beim auswärtigen Standort. -/
example :
    erteilung { beispielBewerber with praxisAlpin := false } = nein ∧
    erteilung { beispielBewerber with praxisDreiSaisonen := false } = nein ∧
    erteilung { beispielBewerber with staatsangehoerigkeit := false } = nein ∧
    erteilung { beispielBewerber with keineSchischulbewilligung := false } = nein ∧
    erteilung { beispielBewerber with hauptwohnsitz := false } = nein ∧
    erteilung { beispielBewerber with hauptwohnsitz := false, absehenWohnsitz := ja } = ja ∧
    erteilung { beispielBewerber with praxisWochen := 0, absehenWohnsitz := ja } = nein ∧
    erteilung { beispielBewerber with raeumeGeeignet := nein } = nein ∧
    erteilung { beispielBewerber with raeumeGeeignet := offen } = offen ∧
    erteilung { beispielBewerber with auswaertigerStandort := true } = nein ∧
    erteilung { beispielBewerber with auswaertigerStandort := true, stellvertreter := true } = ja ∧
    erteilungGeltend beispielOhneHaftpflicht ⟨2019, 1, 1⟩ = nein := by
  decide

/-- § 7 Abs 6: ohne Schilehrerprüfung auch bei Absehen `nein`; die übrigen Nachweise können nachgesehen werden. -/
theorem schilehrerpruefung_unverzichtbar :
    erteilung { beispielBewerber with schilehrerpruefung := false, absehenBefaehigung := ja } = nein ∧
    erteilung { beispielBewerber with uebrigeBefaehigung := false, absehenBefaehigung := ja } = ja ∧
    erteilung { beispielBewerber with uebrigeBefaehigung := false } = nein := by
  decide

/-- § 7 Abs 1 und Abs 5: keine natürliche Person und nicht eingehaltene Zeitregeln verhindern die Erteilung. -/
example : erteilung { beispielBewerber with natuerlichePerson := false } = nein ∧
    erteilung { beispielBewerber with praxisZeitregel := false } = nein := by
  decide

/-- § 37 Abs 9: ein am 1. Dezember 2018 anhängiges Verfahren bleibt auch bei späterer Entscheidung `offen`. -/
theorem altverfahren_offen :
    erteilungGeltend { beispielBewerber with altverfahren := true } ⟨2019, 3, 1⟩ = offen := by
  decide

end AustrianLawLean.SbgSSchG.Schischulbewilligung
