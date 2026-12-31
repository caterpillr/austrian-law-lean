import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schischul- und Snowboardschulgesetz: Schischulbewilligung (§§ 6, 7 und 8)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 24. Dezember 2026 (Abruf der Gesamtfassung), Gesetzesnummer 10001085,
zuletzt geändert durch LGBl Nr 76/2018 (§ 37 Abs 9: in Kraft 1. Dezember 2018). Dokumentnummern: § 6 `LSB40021500` (ab 1. 12. 2018), § 7 `LSB40019482` (ab 1. 7. 2017), § 8 `LSB40017780` (ab 19. 11. 2015, LGBl Nr 95/2015); für die Ausnahmen, die Behörde und das Übergangsrecht § 3 `LSB40021497`, § 9 `LSB40021501`, § 28a `LSB40021516`, § 35 `LSB40009597` und § 37 `LSB40021520`. Schischulbehörde ist der Vorsitzende des Salzburger Berufs-Schi- und Snowboardlehrerverbandes (§ 28a Abs 3 Z 2 SSchG).

* **§ 6 Abs 1 SSchG:** „Die Bewilligung zur Führung (Leitung) einer Schischule (Schischulbewilligung) ist von der Schischulbehörde zu erteilen, wenn die Voraussetzungen gemäß den §§ 7 und 8 erfüllt sind.“
* **§ 7 Abs 1 lit a bis e SSchG:** Eine Schischulbewilligung darf nur einer natürlichen Person erteilt werden, die (a) die österreichische Staatsbürgerschaft besitzt oder ein anderer begünstigter Staatsangehöriger im Sinn des § 1 Abs 2 des Salzburger Berufsqualifikationen-Anerkennungsgesetzes ist, (b) ihren Hauptwohnsitz in einem unter lit a fallenden Staat hat, (c) die erforderliche Verläßlichkeit und gesundheitliche Eignung besitzt, (d) die fachliche Befähigung und eine ausreichende Berufspraxis aufweist, (e) nicht bereits über eine Schischulbewilligung verfügt.
* **§ 7 Abs 6 SSchG:** „Von den Voraussetzungen nach Abs 1 lit b und d mit Ausnahme des Erfordernisses der Ablegung der staatlichen Schilehrerprüfung kann abgesehen werden, wenn a) die Erbringung des vorgeschriebenen Nachweises nicht zuzumuten wäre; b) am beabsichtigten Standort im Fall der Versagung der Bewilligung keine Schischule bestehen würde, eine solche aber im öffentlichen Interesse erforderlich erscheint; und c) im Fall des Absehens von der fachlichen Befähigung und der ausreichenden Berufspraxis nach dem Bildungsgang und der bisherigen Tätigkeit eine tatsächliche Befähigung angenommen werden kann.“
* **§ 7 Abs 5 SSchG (Satz 1):** „Als ausreichende Berufspraxis hat der Bewilligungswerber nach Ablegung der staatlichen Schilehrerprüfung oder der Diplom-Snowboardlehrerprüfung eine mindestens 25-wöchige Tätigkeit als Schilehrer nachzuweisen, wobei mindestens zwei Drittel dieser Berufspraxis in einem Gebiet mit alpinem Charakter zurückgelegt worden sein müssen […].“ Satz 2 verteilt sie auf mindestens drei Wintersaisonen.
* **§ 8 Abs 1 lit b SSchG:** Die Erteilung setzt voraus, daß der Bewilligungswerber ausreichend haftpflichtversichert ist. Lit a verlangt ein geeignetes Schischulbüro, einen geeigneten Sammelplatz und ein geeignetes Anfängerübungsgelände; lit c verlangt bei einem Standort in einer anderen Gemeinde einen Stellvertreter gemäß § 11 Abs 2.
* **§ 8 Abs 5 SSchG (Satz 1):** „Eine unbeschränkte Schischulbewilligung darf für einen Standort in einer Gemeinde, in der bereits eine oder mehrere solche Schischulen ihren Standort haben, nicht erteilt werden, wenn zu erwarten ist, daß zufolge der Erteilung der beantragten weiteren Schischulbewilligung das öffentliche Interesse an der Aufrechterhaltung eines geordneten Schischulwesens in der betreffenden Gemeinde grob beeinträchtigt werden würde.“

## Geltungsbeginn

Modelliert ist der Wortlaut der Gesamtfassung vom 24. Dezember 2026 für §§ 6, 7 und 8 zusammen; alle drei gelten gemeinsam in dieser Fassung seit 1. Dezember 2018 (§ 6 `LSB40021500` ab 1. 12. 2018, § 7 `LSB40019482` ab 1. 7. 2017, § 8 `LSB40017780` ab 19. 11. 2015). `erteilungGeltend` gibt für einen Stichtag davor `offen` aus, statt die heutige Regel auf alte Fälle anzuwenden. Ebenso `offen` ist ein Verfahren, das am 1. Dezember 2018 schon anhängig war: nach § 37 Abs 9 sind die beim Inkrafttreten anhängigen Verfahren nach den bis dahin geltenden Vorschriften zu Ende zu führen. Die Übergangsbestimmungen des § 35 (Bewilligungen nach dem Schischulgesetz 1955 oder 1976) und § 34 (Inkrafttreten des Gesetzes, Außerkrafttreten des Gesetzes 1976) sind nicht modelliert.

## Rechtsprechung

* **VwGH Ro 2020/10/0024, Erkenntnis 19. 4. 2021** (`JWT_2020100024_20210419J00`), Rechtssatz 3 (`JWR_2020100024_20210419J03`, ECLI `AT:VWGH:2021:RO2020100024.J01`), zu § 8 Abs 5 SSchG: »Regelungszweck des § 8 Abs. 5 Slbg SchischulG 1989 ist die Vermeidung der groben Beeinträchtigung des öffentlichen Interesses an der Aufrechterhaltung eines geordneten Schischulwesens, wobei auch die Hintanhaltung von »mit dem Schisport im allgemeinen und dem Schiunterricht im besonderen verbundenen« Gefahren eine wesentliche Rolle spielt.« Dasselbe Erkenntnis (Rechtssatz 2) legt fest, daß die Behörde im Verfahren prüft, ob unbeschränkt oder beschränkt zu erteilen ist. Auslegung, keine Gesetzesabschrift. Nach Rechtssatz 1 desselben Erkenntnisses umschreibt § 8 Abs 2 die Eignung nach § 8 Abs 1 lit a nicht abschließend; sie ist hier auf die Wertungen zu Büro, Sammelplatz und Übungsgelände verteilt.
* Rechtssatz 3 (`JWR_2020100024_20210419J03`, ECLI `AT:VWGH:2021:RO2020100024.J01`) sagt weiter: »Kann danach eine unbeschränkte Schischulbewilligung nicht (und zwar auch nicht durch Vorschreibung von Auflagen gemäß § 9 Abs. 2 dritter Satz Slbg SchischulG 1989) erteilt werden, ist die Bewilligung gemäß § 8 Abs. 4 Slbg SchischulG 1989 nur beschränkt zu erteilen«.
* **VfGH G 69/99 u. a., Erkenntnis 16. 12. 1999** (`JFR_10008784_99G00069_01`): § 8 Abs 5 lit b SSchG in der Fassung LGBl 83/1989 (Mindestgröße bestehender und neuer Schischulen) wird als verfassungswidrig aufgehoben, die Aufhebung wirkt mit Ablauf des 30. 9. 2000. Die Mindestgröße-Klausel kommt im heutigen Text nicht mehr vor.

## Befunde

* **Ein feststehender Mangel schlägt eine offene Wertung (`sbg_schischul_mangel_schlaegt_offen`):** Ist eine Voraussetzung nach §§ 7, 8 aus den Tatsachen klar nicht erfüllt, ist die Erteilung `nein`, auch wenn die Verläßlichkeit offen bleibt.
* **Verurteilung, Entziehung und Untersagung nach § 7 Abs 2 schließen die Verläßlichkeit aus (`entzug_schliesst_aus`):** die Erteilung ist dann `nein`, auch wenn die übrige Wertung offen ist. **Lesart:** Der Satz reiht „wenn … verurteilt ist, wenn ihm … entzogen … oder … untersagt worden ist“ ohne „oder“ nach dem ersten Glied; das Modell liest eine Aufzählung.
* **Unbeschränkte Bewilligung in einem besetzten Ort (`unbeschraenkt_gesamt`):** Bestehen in der Gemeinde schon unbeschränkte Schischulen und ist der Antrag unbeschränkt, ist bei zu erwartender grober Beeinträchtigung zu versagen, bei offener Prognose bleibt das Ergebnis offen. Der beschränkte Antrag ist davon nicht berührt.
* **Absehen nach § 7 Abs 6 (`absehen_haeufung`):** Lit a und b gelten gemeinsam, bei Befähigung und Praxis auch lit c; selbst dann steht das Absehen im Ermessen („kann“). Am Standort muss sonst keine Schischule bestehen (Tatsache) und eine im öffentlichen Interesse erforderlich sein (Wertung).
* **Die Berufspraxis ist eine Grenze bei 25 Wochen (`praxis_grenze`):** 24 Wochen genügen ohne Absehen nach § 7 Abs 6 nicht, 25 Wochen mit zwei Dritteln alpin und drei Saisonen schon. Von der staatlichen Schilehrerprüfung kann nicht abgesehen werden (`schilehrerpruefung_unverzichtbar`). Das Absehen vom Hauptwohnsitz und das von Befähigung und Praxis werden getrennt gerechnet, weil Abs 6 lit c nur für das zweite gilt.

## Nicht modelliert

* Die Kriterien des Satzes 2 zu § 8 Abs 5 (Gelände, Aufstiegshilfen, Auslastung) und die Beeinträchtigung selbst: Wertung `beeintraechtigt` des Aufrufers. Die durch Verordnung gebildeten Schischulgebiete (Satz 3) sind nur über die Eingabe `vorhandeneSchulen` erfasst.
* § 3 Abs 2 und 3: Die dort genannten Fälle von Schiunterricht brauchen keine Schischulbewilligung (etwa Schikurse von Schulen, Vereine ohne Erwerbszweck, nach lit f Dienstleister aus EU/EWR und Schischulen anderer Länder mit Anzeige): siehe `SbgSSchG.Befugnis`. `erteilung` setzt voraus, dass eine Bewilligung nötig ist.
* § 7 Abs 3 (ärztliches Zeugnis), Abs 4 (Vorlage der Zeugnisse, Fortbildungsbestätigung). Was in den Fällen des § 7 Abs 6 unzumutbar, im öffentlichen Interesse oder eine tatsächliche Befähigung ist, entscheidet der Aufrufer (Wertungen).
* § 7 Abs 5 Sätze 2 und 3 (frühester Abschluss drei Kalenderjahre nach der Prüfung, Überprüfung nach mehr als zehn Jahren): hier Eingabe `praxisZeitregel`; berechnet in `SbgSSchG.Snowboard`. Ein dort offenes Ergebnis (`fruehesterAbschluss`) lässt sich in die Bool-Eingabe nicht eintragen.
* § 7 Abs 2 letzter Satz (Nachweise aus anderen Staaten).
* § 8 Abs 2 (Lage und Größe von Büro und Sammelplatz): in den Wertungen zur Eignung; § 8 Abs 3 (Bestätigung des Versicherers).
* § 9 Abs 2a: Erlässt die Behörde nicht binnen drei Monaten den Bescheid, gilt die Bewilligung als erteilt. `erteilung` sagt nur, ob sie nach § 6 Abs 1 zu erteilen ist, nicht ob eine Bewilligung besteht (dafür `SbgSSchG.Erloeschen.giltAlsErteilt`).
* § 35 Abs 1 (Bewilligungen nach den Schischulgesetzen 1955 und 1976 gelten fort): sie zählen bei der Eingabe `keineSchischulbewilligung`. Die übrigen Übergangsbestimmungen (§§ 35 bis 38) sind außer § 37 Abs 9 nicht modelliert; ob eine nach früherem Recht abgelegte Prüfung genügt (§ 35 Abs 3), ist Teil der Eingaben `schilehrerpruefung` und `uebrigeBefaehigung`.
* § 9 Abs 2 (Auflagen, Bedingungen, Befristung der Bewilligung).
* Anerkennung ausländischer Ausbildungen (§ 21a) selbst; die Erteilung der Bewilligung für Snowboardschulen (§§ 15a, 15b; siehe `SbgSSchG.Snowboard`).
* Die Vereinbarkeit mit dem Unionsrecht ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8 Salzburger Schischul- und Snowboardschulgesetz (Schischulbewilligung), § 37 Abs 9 | `entzug_schliesst_aus`, `schilehrerpruefung_unverzichtbar`, `absehen_haeufung`, `altverfahren_offen`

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
  /-- § 7 Abs 6 lit a, für den Hauptwohnsitz: Der Nachweis ist nicht zuzumuten (Wertung). -/
  unzumutbarWohnsitz : Wertung
  /-- § 7 Abs 6 lit a, für Befähigung und Berufspraxis: Der Nachweis ist nicht zuzumuten (Wertung). -/
  unzumutbarBefaehigung : Wertung
  /-- § 7 Abs 6 lit b, Tatsache: Ohne diese Bewilligung gäbe es am beabsichtigten Standort keine Schischule. -/
  sonstKeineSchischule : Bool
  /-- § 7 Abs 6 lit b: Eine Schischule am Standort erscheint im öffentlichen Interesse erforderlich (Wertung). -/
  oeffentlichesInteresse : Wertung
  /-- § 7 Abs 6 lit c: Nach Bildungsgang und bisheriger Tätigkeit ist eine tatsächliche Befähigung anzunehmen (Wertung). -/
  tatsaechlichBefaehigt : Wertung
  /-- § 7 Abs 6 („kann“): Die Behörde übt ihr Ermessen beim Hauptwohnsitz zugunsten des Absehens aus. -/
  ermessenWohnsitz : Wertung
  /-- § 7 Abs 6 („kann“): Die Behörde übt ihr Ermessen bei Befähigung und Berufspraxis zugunsten des Absehens aus. -/
  ermessenBefaehigung : Wertung
  /-- § 7 Abs 1 lit c: erforderliche Verläßlichkeit, soweit kein Fall des Abs 2 vorliegt (anerkannt wird nur, was der Aufrufer bejaht). -/
  verlaesslichSonst : Wertung
  /-- § 7 Abs 1 lit c, Abs 3: gesundheitliche Eignung (Wertung auf Grundlage des Zeugnisses). -/
  gesundheitlichGeeignet : Wertung
  /-- § 7 Abs 2 Satz 1: laut Strafregisterbescheinigung wegen eines dort genannten Verhaltens gerichtlich verurteilt. -/
  verurteilt : Bool
  /-- § 7 Abs 2 Satz 1: Bewilligung entzogen (§ 15 Abs 3) oder Tätigkeit als Lehrkraft vorübergehend untersagt. -/
  entzogenOderUntersagt : Bool
  /-- § 7 Abs 4 mit Abs 6: staatliche Schilehrerprüfung (oder nach § 21a als gleichwertig anerkannt); von ihr kann nicht abgesehen werden. -/
  schilehrerpruefung : Bool
  /-- § 7 Abs 4: die übrigen Nachweise (Fortbildung, Schiführerprüfung, Unternehmerprüfung), auch anerkannte (§ 21a). -/
  uebrigeBefaehigung : Bool
  /-- § 7 Abs 5 Satz 1: Wochen der Tätigkeit als Schilehrer nach der Prüfung. -/
  praxisWochen : Nat
  /-- § 7 Abs 5 Satz 1: mindestens zwei Drittel in einem Gebiet mit alpinem Charakter. -/
  praxisAlpin : Bool
  /-- § 7 Abs 5 Satz 2: auf mindestens drei Wintersaisonen verteilt. -/
  praxisDreiSaisonen : Bool
  /-- § 7 Abs 5 Sätze 2 und 3: die Zeitregeln (frühester Abschluss, Überprüfung bei alter Praxis) sind eingehalten. -/
  praxisZeitregel : Bool
  /-- § 7 Abs 1 lit e: noch keine Schischulbewilligung (auch keine nach § 35 Abs 1 fortgeltende). -/
  keineSchischulbewilligung : Bool
  /-- § 8 Abs 1 lit a: Der Bewerber verfügt über ein Schischulbüro. -/
  bueroVorhanden : Bool
  /-- § 8 Abs 1 lit a, Abs 2: Das Schischulbüro ist geeignet (Wertung). -/
  bueroGeeignet : Wertung
  /-- § 8 Abs 1 lit a: Der Bewerber verfügt über einen Sammelplatz. -/
  sammelplatzVorhanden : Bool
  /-- § 8 Abs 1 lit a, Abs 2: Der Sammelplatz ist geeignet (Wertung). -/
  sammelplatzGeeignet : Wertung
  /-- § 8 Abs 1 lit a: Der Bewerber kann ein Anfängerübungsgelände benützen. -/
  gelaendeBenuetzbar : Bool
  /-- § 8 Abs 1 lit a: Das Anfängerübungsgelände ist geeignet (Wertung). -/
  gelaendeGeeignet : Wertung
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
  /-- § 8 Abs 5 Satz 1: grobe Beeinträchtigung zu erwarten, die auch durch Auflagen nicht abwendbar ist (Wertung des Aufrufers;
      zu den Auflagen VwGH Ro 2020/10/0024, Rechtssatz 3). -/
  beeintraechtigt : Wertung
  /-- § 37 Abs 9 Satz 2: das Verfahren war am 1. Dezember 2018 schon anhängig. -/
  altverfahren : Bool

/-- § 7 Abs 2 Satz 1: Verurteilung, Entziehung oder Untersagung schließen die Verläßlichkeit aus (Lesart: Aufzählung). -/
def verlaesslich (verurteilt entzogen : Bool) (uebrige : Wertung) : Wertung :=
  if verurteilt || entzogen then nein else uebrige

/-- § 7 Abs 5 Sätze 1 und 2: mindestens 25 Wochen, zwei Drittel alpin, drei Saisonen (eine Grenze bei 25 Wochen). -/
def praxisGenug (wochen : Nat) (alpin dreiSaisonen : Bool) : Bool :=
  decide (25 ≤ wochen) && alpin && dreiSaisonen

/-- § 7 Abs 6 lit a bis c mit dem Ermessen („kann“): Absehen nur, wenn der Nachweis unzumutbar ist, am Standort sonst keine
    Schischule bestünde, eine solche im öffentlichen Interesse erforderlich erscheint, lit c (nur bei Befähigung und Praxis)
    erfüllt ist und die Behörde ihr Ermessen ausübt. -/
def absehen (unzumutbar : Wertung) (sonstKeine : Bool) (interesse litC ermessen : Wertung) : Wertung :=
  und unzumutbar (und (ofBool sonstKeine) (und interesse (und litC ermessen)))

/-- § 7 Abs 6, Hauptwohnsitz (Abs 1 lit b): lit c gilt hier nicht. -/
def absehenWohnsitz (b : Bewerber) : Wertung :=
  absehen b.unzumutbarWohnsitz b.sonstKeineSchischule b.oeffentlichesInteresse ja b.ermessenWohnsitz

/-- § 7 Abs 6, Befähigung und Berufspraxis (Abs 1 lit d), mit lit c. -/
def absehenBefaehigung (b : Bewerber) : Wertung :=
  absehen b.unzumutbarBefaehigung b.sonstKeineSchischule b.oeffentlichesInteresse b.tatsaechlichBefaehigt b.ermessenBefaehigung

/-- § 7 Abs 1 lit a, b, d und e mit Abs 4 bis 6: nach Abs 6 kann von lit b und lit d abgesehen werden, nicht aber von der
    staatlichen Schilehrerprüfung. Lit c steht in `verlaesslich`. -/
def persoenlich (b : Bewerber) : Wertung :=
  und (ofBool b.natuerlichePerson)
    (und (ofBool b.staatsangehoerigkeit)
      (und (oder (ofBool b.hauptwohnsitz) (absehenWohnsitz b))
        (und (ofBool b.schilehrerpruefung)
          (und (oder (ofBool b.uebrigeBefaehigung) (absehenBefaehigung b))
            (und (oder (ofBool (praxisGenug b.praxisWochen b.praxisAlpin b.praxisDreiSaisonen && b.praxisZeitregel)) (absehenBefaehigung b))
              (ofBool b.keineSchischulbewilligung))))))

/-- § 8 Abs 1 lit b und c: Haftpflicht und, bei auswärtigem Standort, der Stellvertreter. -/
def sachlich (b : Bewerber) : Wertung :=
  und (ofBool b.haftpflicht)
    (ofBool (!b.auswaertigerStandort || b.stellvertreter))

/-- § 8 Abs 5 Satz 1: eine unbeschränkte Bewilligung ist nicht zu erteilen, wenn schon unbeschränkte Schischulen bestehen
    und die grobe Beeinträchtigung zu erwarten ist. Ohne bestehende Schulen oder bei beschränktem Antrag ist sie nicht eingeschränkt. -/
def unbeschraenktZulaessig (vorhandeneSchulen : Bool) (beeintraechtigt : Wertung) : Wertung :=
  if vorhandeneSchulen then nicht beeintraechtigt else ja

/-- § 8 Abs 1 lit a: Schischulbüro und Sammelplatz verfügbar und geeignet, Anfängerübungsgelände benützbar und geeignet. -/
def einrichtungen (b : Bewerber) : Wertung :=
  und (ofBool b.bueroVorhanden) (und b.bueroGeeignet (und (ofBool b.sammelplatzVorhanden)
    (und b.sammelplatzGeeignet (und (ofBool b.gelaendeBenuetzbar) b.gelaendeGeeignet))))

/-- § 6 Abs 1 mit §§ 7 und 8: die Bewilligung ist zu erteilen, wenn alle Voraussetzungen erfüllt sind.
    Ein feststehender Mangel ergibt `nein`, auch wenn eine Wertung offen ist. Bei unbeschränktem Antrag gilt zusätzlich § 8 Abs 5.
    Ein `nein` zum unbeschränkten Antrag sagt nicht, dass auch eine beschränkte Bewilligung ausscheidet; das hat die Behörde
    zu prüfen (VwGH Ro 2020/10/0024, Rechtssatz 2): Nach Rechtssatz 3 ist sie, wenn die unbeschränkte auch mit Auflagen nicht
    erteilt werden kann, nur beschränkt zu erteilen. Ob eine Bewilligung nach § 9 Abs 2a als erteilt gilt, sagt die Funktion nicht. -/
def erteilung (b : Bewerber) : Wertung :=
  let basis := und (persoenlich b) (und (verlaesslich b.verurteilt b.entzogenOderUntersagt b.verlaesslichSonst)
    (und b.gesundheitlichGeeignet (und (sachlich b) (einrichtungen b))))
  if b.unbeschraenkt then und basis (unbeschraenktZulaessig b.vorhandeneSchulen b.beeintraechtigt) else basis

/-- Geltungsbeginn der drei Vorschriften in der modellierten Fassung (§ 6 ab 1. 12. 2018, in Kraft mit allen drei). -/
def fassungSeit : Datum := ⟨2018, 12, 1⟩

/-- Erteilung zum Stichtag: vor dem Geltungsbeginn der modellierten Fassungen und in einem am 1. Dezember 2018
    anhängigen Verfahren (§ 37 Abs 9) ist das Ergebnis `offen`. -/
def erteilungGeltend (b : Bewerber) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungSeit || b.altverfahren then offen else erteilung b

/-- Beispiel: ein Bewerber, der alle Voraussetzungen erfüllt (25 Wochen, zwei Drittel alpin, drei Saisonen), beschränkt beantragt. -/
def beispielBewerber : Bewerber :=
  { natuerlichePerson := true, staatsangehoerigkeit := true, hauptwohnsitz := true,
    unzumutbarWohnsitz := nein, unzumutbarBefaehigung := nein, sonstKeineSchischule := false, oeffentlichesInteresse := nein,
    tatsaechlichBefaehigt := nein, ermessenWohnsitz := nein, ermessenBefaehigung := nein,
    verlaesslichSonst := ja, gesundheitlichGeeignet := ja, verurteilt := false, entzogenOderUntersagt := false,
    schilehrerpruefung := true, uebrigeBefaehigung := true, praxisZeitregel := true, altverfahren := false, praxisWochen := 25, praxisAlpin := true, praxisDreiSaisonen := true,
    keineSchischulbewilligung := true, bueroVorhanden := true, bueroGeeignet := ja, sammelplatzVorhanden := true,
    sammelplatzGeeignet := ja, gelaendeBenuetzbar := true, gelaendeGeeignet := ja, haftpflicht := true,
    auswaertigerStandort := false, stellvertreter := false,
    unbeschraenkt := false, vorhandeneSchulen := false, beeintraechtigt := nein }

/-- Beispiel: die Verläßlichkeit ist offen, sonst alles erfüllt. -/
def beispielOffen : Bewerber := { beispielBewerber with verlaesslichSonst := offen }

/-- Beispiel: keine Haftpflichtversicherung, sonst alles erfüllt. -/
def beispielOhneHaftpflicht : Bewerber := { beispielBewerber with haftpflicht := false }

/-- Beispiel: ein Bewerber mit 24 Wochen Praxis, ohne Ausnahme nach Abs 6. -/
def beispielZuWenigPraxis : Bewerber := { beispielBewerber with praxisWochen := 24 }

/-- Beispiel: am Standort sonst keine Schischule, öffentliches Interesse bejaht, Nachweise unzumutbar, tatsächliche Befähigung,
    Ermessen ausgeübt. -/
def beispielAbsehen : Bewerber :=
  { beispielBewerber with unzumutbarWohnsitz := ja, unzumutbarBefaehigung := ja, sonstKeineSchischule := true,
                          oeffentlichesInteresse := ja, tatsaechlichBefaehigt := ja, ermessenWohnsitz := ja, ermessenBefaehigung := ja }

/-- Grenze der Praxis (§ 7 Abs 5 Satz 1): 24 Wochen genügen nicht, 25 Wochen schon. -/
theorem praxis_grenze : praxisGenug 24 true true = false ∧ praxisGenug 25 true true = true := by
  decide

/-- Beispiel für ein Ergebnis `ja`: alle Voraussetzungen erfüllt. -/
example : erteilung beispielBewerber = ja := by decide

/-- Ein feststehender Mangel schlägt eine offene Wertung: ohne Haftpflicht ist die Erteilung trotz offener Verläßlichkeit `nein`. -/
theorem sbg_schischul_mangel_schlaegt_offen : erteilung { beispielOffen with haftpflicht := false } = nein ∧ erteilung beispielOffen = offen := by
  decide

/-- Eine zu kurze Praxis verhindert die Erteilung, wenn keine Ausnahme nach Abs 6 greift. -/
example : erteilung beispielZuWenigPraxis = nein := by decide

/-- Ein offenes Ermessen nach Abs 6 lässt die Erteilung offen, nicht `nein`. -/
example : erteilung { beispielAbsehen with praxisWochen := 24, ermessenBefaehigung := offen } = offen := by decide

/-- § 7 Abs 6: Vom Hauptwohnsitz wird nur abgesehen, wenn lit a und b erfüllt sind und die Behörde ihr Ermessen ausübt; lit c
    spielt dafür keine Rolle. Von Befähigung und Praxis braucht es auch lit c. -/
theorem absehen_haeufung :
    erteilung { beispielAbsehen with hauptwohnsitz := false } = ja ∧
    erteilung { beispielAbsehen with hauptwohnsitz := false, unzumutbarWohnsitz := nein } = nein ∧
    erteilung { beispielAbsehen with hauptwohnsitz := false, sonstKeineSchischule := false } = nein ∧
    erteilung { beispielAbsehen with hauptwohnsitz := false, oeffentlichesInteresse := nein } = nein ∧
    erteilung { beispielAbsehen with hauptwohnsitz := false, ermessenWohnsitz := nein } = nein ∧
    erteilung { beispielAbsehen with hauptwohnsitz := false, tatsaechlichBefaehigt := nein } = ja ∧
    erteilung { beispielAbsehen with praxisWochen := 24 } = ja ∧
    erteilung { beispielAbsehen with praxisWochen := 24, unzumutbarBefaehigung := nein } = nein ∧
    erteilung { beispielAbsehen with praxisWochen := 24, sonstKeineSchischule := false } = nein ∧
    erteilung { beispielAbsehen with praxisWochen := 24, oeffentlichesInteresse := nein } = nein ∧
    erteilung { beispielAbsehen with praxisWochen := 24, tatsaechlichBefaehigt := nein } = nein ∧
    erteilung { beispielAbsehen with praxisWochen := 24, ermessenBefaehigung := nein } = nein := by
  decide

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
theorem sbg_schischul_geltung_grenze :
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
    erteilung { beispielAbsehen with praxisWochen := 0, ermessenBefaehigung := nein } = nein ∧
    erteilung { beispielBewerber with gesundheitlichGeeignet := nein } = nein ∧
    erteilung { beispielBewerber with gesundheitlichGeeignet := offen } = offen ∧
    erteilung { beispielBewerber with verlaesslichSonst := nein } = nein ∧
    erteilung { beispielBewerber with bueroVorhanden := false } = nein ∧
    erteilung { beispielBewerber with bueroGeeignet := nein } = nein ∧
    erteilung { beispielBewerber with sammelplatzVorhanden := false } = nein ∧
    erteilung { beispielBewerber with sammelplatzGeeignet := nein } = nein ∧
    erteilung { beispielBewerber with gelaendeBenuetzbar := false } = nein ∧
    erteilung { beispielBewerber with gelaendeGeeignet := nein } = nein ∧
    erteilung { beispielBewerber with bueroGeeignet := offen } = offen ∧
    erteilung { beispielBewerber with sammelplatzGeeignet := offen } = offen ∧
    erteilung { beispielBewerber with gelaendeGeeignet := offen } = offen ∧
    erteilung { beispielBewerber with auswaertigerStandort := true } = nein ∧
    erteilung { beispielBewerber with auswaertigerStandort := true, stellvertreter := true } = ja ∧
    erteilungGeltend beispielOhneHaftpflicht ⟨2019, 1, 1⟩ = nein := by
  decide

/-- § 7 Abs 6: ohne Schilehrerprüfung auch bei Absehen `nein`; die übrigen Nachweise können nachgesehen werden. -/
theorem schilehrerpruefung_unverzichtbar :
    erteilung { beispielAbsehen with schilehrerpruefung := false } = nein ∧
    erteilung { beispielAbsehen with uebrigeBefaehigung := false } = ja ∧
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
