import AustrianLawLean.GemeindeWahl.Gemeinsam
import AustrianLawLean.Wahlen.Waehler

/-!
# Burgenländische Gemeindewahlordnung 1992: Wahlrecht, Wohnsitz, Ausschluss und Wählbarkeit (§§ 16 bis 19a GWO Bgld)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Gemeindewahlordnung 1992 –
GWO Bgld, LGBl.Nr. 54/1992, zuletzt geändert durch LGBl.Nr. 97/2025 (Gesetzesnummer `10000304`). Dokumentnummern (NOR): § 16
`LBG40024267`, § 17 `LBG40002783`, § 18 `LBG40027742`, § 19 `LBG40024269`, § 19a `LBG40027743`, § 110 `LBG40028847`.

**Gilt ab 19. Februar 2025** (`giltAb`). Das ist laut RIS der Beginn der jüngsten hier verwendeten Fassungen (§§ 18 und 19a,
LGBl. Nr. 10/2025; § 110 Abs 13: „treten mit dem der Kundmachung folgenden Tag in Kraft“). Die übrigen sind älter: §§ 16 und 19 seit
24. Dezember 2021, § 17 seit 24. Juni 2002. Für Wahltage davor, etwa die Gemeinderatswahl 2022, ist das Ergebnis `offen`, weil damals
andere Fassungen galten. Ob der Ausschluss und der Wohnsitz (`ausschlussMoeglich`, `wohnsitzBegruendet`) an ein Datum gebunden
sind, prüft das Modell nicht: Sie haben keinen Wahltag und gelten für die genannten Fassungen.

Zitate:
* **§ 16 Abs 1 GWO Bgld:** „Zur Wahl des Gemeinderats und des Bürgermeisters wahlberechtigt sind alle Personen, die die
  österreichische Staatsbürgerschaft besitzen oder einem anderen Mitgliedstaat der Europäischen Union angehören, sofern sie am
  Wahltag das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und in der Gemeinde ihren Wohnsitz (§ 17)
  haben. Für Angehörige eines Mitgliedstaates der Europäischen Union gilt die Wahlberechtigung nur, sofern sie nach den
  Bestimmungen des Burgenländischen Wählerevidenz-Gesetzes, LGBl. Nr. 5/1996, in der jeweils geltenden Fassung, in die
  Gemeinde-Wählerevidenz eingetragen sind.“
* **§ 16 Abs 2 GWO Bgld (Satz 1):** „Ob die Voraussetzungen der österreichischen Staatsbürgerschaft, der Eintragung von
  Angehörigen eines anderen Mitgliedstaates der Europäischen Union in die Gemeinde-Wählerevidenz, des Nichtausschlusses vom
  Wahlrecht und des Wohnsitzes vorliegen, ist nach dem Stichtag (§ 3) zu beurteilen.“
* **§ 16 Abs 2 GWO Bgld (Satz 2):** „Für die Eintragung von Angehörigen eines anderen Mitgliedstaates der Europäischen Union in die
  Gemeinde-Wählerevidenz, die einen Wohnsitz gemäß § 17 Abs. 2 begründet haben, ist die im vorangegangenen Satz genannte
  Voraussetzung für den Stichtag dann erfüllt, wenn sie spätestens am Stichtag einen Antrag gemäß § 3 Abs. 1 zweiter Satz des
  Burgenländischen Wählerevidenz-Gesetzes eingebracht haben.“
* **§ 17 Abs 1 GWO Bgld:** „Der Wohnsitz einer Person im Sinne dieses Gesetzes ist jedenfalls an dem Ort begründet, an dem sie
  ihren Hauptwohnsitz hat.“
* **§ 17 Abs 2 GWO Bgld:** „Ein Wohnsitz im Sinne dieses Gesetzes ist auch an dem Ort begründet, an dem sich die Person in der
  erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat, diesen zu einem Mittelpunkt ihrer
  wirtschaftlichen, beruflichen, familiären oder gesellschaftlichen Lebensverhältnisse zu machen, wobei zumindest zwei dieser
  Kriterien erfüllt sein müssen. Dabei genügt es, daß der Ort nur bis auf weiteres zu diesem Mittelpunkt frei gewählt worden ist.“
* **§ 17 Abs 3 GWO Bgld:** „Ein Wohnsitz gilt jedenfalls dann nicht als begründet, wenn 1. der Aufenthalt a) bloß der Erholung
  oder Wiederherstellung der Gesundheit dient, b) lediglich zu Urlaubszwecken gewählt wurde oder c) aus anderen Gründen
  offensichtlich nur vorübergehend ist; oder 2. die Person in der Gemeinde nach melderechtlichen Vorschriften nicht gemeldet ist.“
* **§ 18 Abs 1 GWO Bgld (Eingang und Z 1 bis 4):** „Wer durch ein inländisches Gericht wegen einer 1. nach dem 14., 15., 16., 17.,
  18., 24. oder 25. Abschnitt des Besonderen Teils des Strafgesetzbuches – StGB … strafbaren Handlung, 2. strafbaren Handlung gemäß
  §§ 278a bis 278e StGB, 3. strafbaren Handlung gemäß dem Verbotsgesetz 1947 …, 4. in Zusammenhang mit einer Wahl … begangenen
  strafbaren Handlung nach dem 22. Abschnitt des Besonderen Teils des StGB zu einer nicht bedingt nachgesehenen Freiheitsstrafe von
  mindestens einem Jahr oder wegen einer sonstigen mit Vorsatz begangenen strafbaren Handlung zu einer nicht bedingt nachgesehenen
  Freiheitsstrafe von mehr als fünf Jahren rechtskräftig verurteilt wird, kann vom Gericht … unter Zugrundelegung der Umstände des
  Einzelfalls vom Wahlrecht zum Gemeinderat und zum Bürgermeister ausgeschlossen werden.“
* **§ 19 Abs 1 GWO Bgld:** „Zum Gemeinderat wählbar sind alle Personen, die die österreichische Staatsbürgerschaft besitzen, oder
  einem anderen Mitgliedstaat der Europäischen Union angehören, sofern sie am Wahltag das 18. Lebensjahr vollendet haben, vom
  Wahlrecht oder von der Wählbarkeit nicht ausgeschlossen sind (§§ 18 und 19a) und in der Gemeinde ihren Wohnsitz (§ 17) haben.“
* **§ 19 Abs 1 GWO Bgld (Satz 2):** „Für Angehörige eines Mitgliedstaates der Europäischen Union gilt die Wahlberechtigung nur,
  sofern sie nach den Bestimmungen des Burgenländischen Wählerevidenz-Gesetzes, LGBl. Nr. 5/1996, in der jeweils geltenden
  Fassung, in die Gemeinde-Wählerevidenz eingetragen sind.“
* **§ 19 Abs 4 GWO Bgld:** „Zum Bürgermeister wählbar sind alle nach Abs. 1 wählbaren Personen, die die österreichische
  Staatsbürgerschaft besitzen.“
* **§ 19a Abs 1 GWO Bgld (Eingang):** „Von der Wählbarkeit ausgeschlossen ist, wer durch ein inländisches Gericht wegen einer oder
  mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig 1. zu einer
  nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt nachgesehenen ein
  Jahr übersteigenden Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt
  wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
* **§ 1 Abs 3 GWO Bgld (`LBG40028842`):** „Der Bürgermeister wird außer in den Fällen der Abs. 4 und 5 von der Gesamtheit der Wahlberechtigten der Gemeinde auf Grund des gleichen, unmittelbaren, geheimen und persönlichen Mehrheitswahlrechtes gewählt.“
* **§ 3 Abs 2 Z 1 GWO Bgld (`LBG40018466`):** „Der Wahltag für die allgemeinen Gemeinderatswahlen darf nicht mehr als vier Wochen vor oder nach dem Ablauf von fünf Jahren nach den letzten allgemeinen Gemeinderatswahlen liegen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 22. Dezember 2026 im RIS mit der Normbezeichnung ‚GdWO Bgld‘ abgefragt (sie erfasst auch ‚GdWO Bgld 1992‘ und die Vorgänger):
beim VfGH 21 Rechtssätze und 25 Entscheidungstexte, beim VwGH zwei Rechtssätze und zwei Entscheidungstexte. Die Suche nach
‚GWO Bgld‘ gab nichts. Gelesen sind die Erwägungen von B 2515/97, B 123/08, B 1904/07, B 2003/07 und WII-2/97, B 124/08 und
VwGH 2002/01/0490 (Zurückweisung wegen Unzuständigkeit, in der Sache ohne Aussage). Zur gleichlautenden Regel des
§ 24 Abs 3 LTWO verlangt VfGH 17. 6. 2025, W IV 1/2025 (ECLI:AT:VFGH:2025:WIV1.2025), ebenfalls zwei Kriterien (nur familiäre
Anknüpfung genügt nicht); von B 2516/97 und G 287/97 nur Leitsatz und
Spruch. Die übrigen Treffer sind **nicht** gelesen. Zum Wohnsitz:

* VfGH 1. 3. 1999, B 2515/97 (ECLI:AT:VFGH:1999:B2515.1997), zu einer früheren Fassung des § 17: Der Beschwerdeführer hielt die
  Bedingung von zwei Kriterien für verfassungswidrig. Der VfGH sah keine Veranlassung, § 17 Abs 2 zu prüfen; der
  Regelungsspielraum des Art 117 Abs 2 B-VG werde nicht überschritten, die Kriterien seien sachlich. Es genüge einer von mehreren
  möglichen Mittelpunkten; auf ein überwiegendes oder ausschließliches Vorliegen der Kriterien komme es nicht an.
* VfGH 26. 9. 2008, B 123/08 (ECLI:AT:VFGH:2008:B123.2008), zur geltenden Fassung (seit 24. Juni 2002): Die Behörde hatte
  abgelehnt, weil keine zwei Kriterien feststellbar seien. Der VfGH hob auf, weil sie nach dem einzigen Mittelpunkt gesucht hatte
  (»Nach dem klaren und unmissverständlichen Wortlaut des Gesetzes kann es also nicht darauf ankommen«, ob die Gemeinde der
  einzige Mittelpunkt sein soll), und formulierte, es genüge die Absicht, »dort bis auf weiteres einen Anknüpfungspunkt von
  Lebensbeziehungen zu haben«. Gleichlautend B 124/08.

**Spannung:** Die Formel vom ‚Anknüpfungspunkt von Lebensbeziehungen‘ nennt keine Zahl und könnte so gelesen werden, dass schon ein
Lebensbereich genügt. Das Modell folgt dem Wortlaut und sagt bei einem Lebensbereich `.nein` (Lesart 8): B 123/08 gibt
die Bedingung von zwei Kriterien selbst wieder und beanstandet nur die Suche nach dem einzigen Mittelpunkt, nicht die Zahl; § 17
ist eine Verfassungsbestimmung; B 2515/97 hielt die Bedingung (zur früheren Fassung) für unbedenklich. B 1904/07 und B 2003/07 heben
Bescheide wegen mangelnder Begründung auf und entscheiden die Zahl nicht. VfGH 25. 6. 1997, G 287/97
(ECLI:AT:VFGH:1997:G287.1997), hat § 17 in der Fassung LGBl. Nr. 9/1996 als verfassungswidrig beurteilt (Unterschied nach dem Land
des Hauptwohnsitzes); das betrifft nicht den heutigen Wortlaut. Zum Wahlalter am Tag nach der Wahl und zum Zusammentreffen von
§ 17 Abs 1 und Abs 3 enthalten die gelesenen Stellen nichts.

## Befunde

* **Am Tag nach der Wahl 16: offen (`bgld_wahlalter_grenze`):** Wer am Wahltag oder früher Geburtstag hat, ist alt genug; wer am Tag
  danach Geburtstag hat, hat das Lebensjahr nach der einen Judikaturlinie mit Ablauf des Wahltags, nach der anderen erst am
  Geburtstag vollendet. Der Wortlaut „am Wahltag“ entscheidet das nicht.
* **Hauptwohnsitz gegen Ausschlussgrund (`hauptwohnsitz_und_ausschlussgrund`):** § 17 Abs 1 („jedenfalls“ begründet) und Abs 3
  („jedenfalls dann nicht“) treffen beim Hauptwohnsitz mit nur vorübergehendem Aufenthalt aufeinander; das Modell sagt dort `offen`.
* **Ein Wohnsitz ohne Hauptwohnsitz (Beispiele `wohnsitz_mittelpunkt`)** braucht die Niederlassung, die Absicht und mindestens zwei der vier Lebensbereiche;
  ohne Meldung in der Gemeinde gibt es ihn nie (`ohne_meldung_kein_wohnsitz`).
* **Ausschluss vom Wahlrecht (`ausschluss_grenzen`):** Ein Jahr unbedingt bei den Delikten der Z 1 bis 4, mehr als fünf Jahre
  bei sonstigen vorsätzlichen Taten; das Gericht **kann** dann ausschließen. Ob es das getan hat, ist eine Tatsache.

## Annahmen (Lesarten)

(1) „am Wahltag … vollendet“ (§ 16 Abs 1, § 19 Abs 1): am Tag nach dem Wahltag Geburtstag ist offen (`GemeindeWahl.vollendetAmWahltag`).
(2) Treffen § 17 Abs 1 und Abs 3 zusammen, ist das Ergebnis offen. (3) Die Angaben gelten für den Stichtag (§ 16 Abs 2, § 19 Abs 2);
Ausschluss durch das Gericht und Eintragung sind Tatsachen. (4) Bei einer teilbedingten Freiheitsstrafe ist offen, ob sie „nicht
bedingt nachgesehen“ ist (§ 18 Abs 1). (5) § 16 Abs 2 Satz 2 wird auf Unionsbürger ohne Hauptwohnsitz angewandt, die den Antrag
bis zum Stichtag eingebracht haben. (6) § 19 Abs 1 Satz 2 spricht von der ‚Wahlberechtigung‘; das Modell liest ihn als Bedingung auch der Wählbarkeit und lässt den
Antrag nach § 19 Abs 2 Satz 2 genügen. (7) Endet der Ausschluss nach dem Stichtag, aber bis zum Ende des Einsichtszeitraums, ist das Ergebnis offen (§ 18 Abs 2
letzter Satz). (8) Zum Wohnsitz sind zwei der vier Lebensbereiche verlangt, auch nach B 123/08 (siehe ‚Spannung‘).
(9) Der Wahltag entscheidet über die anwendbare Fassung; wann die Wahl ausgeschrieben wurde, prüft das Modell nicht.

## Nicht modelliert

Die Erklärung der Unionsbürger über ihre Wählbarkeit (§ 19 Abs 3), Beginn und Ende des Ausschlusses vom Wahlrecht (§ 18 Abs 2),
die Wählerevidenz und das Wählerverzeichnis (§§ 20 bis 30a), die Wahlbehörden, das Wahlverfahren, die Mandatsverteilung und die
Bürgermeisterwahl nach §§ 72 ff. Übergangsrecht: Nach § 110 Abs 3 gelten für die Wiederholung von Wahlverfahren von vor dem
1. Juli 1992 die früheren Bestimmungen; das Modell bildet nur die Fassung vom 18. Dezember 2026 ab, nicht die früherer Wahlen; für Wahltage vor `giltAb` ist das Ergebnis
`offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 19a GWO Bgld (Wahlrecht, Wohnsitz, Ausschluss, Wählbarkeit) | `wohnsitz_mittelpunkt`, `hauptwohnsitz_und_ausschlussgrund`, `ausschluss_grenzen`

namespace AustrianLawLean.BgldGWO.Wahlrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GemeindeWahl

/-- Beginn der jüngsten verwendeten Fassungen (§§ 18, 19a; LGBl. Nr. 10/2025). -/
def giltAb : Datum := ⟨2025, 2, 19⟩

/-- § 17: die Angaben zum Wohnsitz in der Gemeinde. -/
structure Wohnsitzangaben where
  /-- § 17 Abs 1: Hauptwohnsitz in der Gemeinde. -/
  hauptwohnsitz : Bool
  /-- § 17 Abs 2: die Person hat sich an dem Ort niedergelassen. -/
  niedergelassen : Bool
  /-- § 17 Abs 2: erweisliche oder aus den Umständen hervorgehende Absicht, den Ort zum Mittelpunkt zu machen (es genügt
      „bis auf weiteres“). -/
  absichtMittelpunkt : Wertung
  /-- § 17 Abs 2: Zahl der zutreffenden Lebensbereiche (wirtschaftlich, beruflich, familiär, gesellschaftlich). -/
  lebensbereiche : Fin 5
  /-- § 17 Abs 3 Z 1 lit a und b: der Aufenthalt dient bloß der Erholung oder Gesundheit oder wurde lediglich zu Urlaubszwecken gewählt. -/
  erholungOderUrlaub : Bool
  /-- § 17 Abs 3 Z 1 lit c: aus anderen Gründen offensichtlich nur vorübergehend. -/
  offensichtlichVoruebergehend : Wertung
  /-- § 17 Abs 3 Z 2: in der Gemeinde nach melderechtlichen Vorschriften gemeldet. -/
  gemeldet : Bool

/-- § 17 Abs 3: ein Ausschlussgrund liegt vor. -/
def ausschlussgrund (w : Wohnsitzangaben) : Wertung :=
  oder (ofBool (w.erholungOderUrlaub || !w.gemeldet)) w.offensichtlichVoruebergehend

/-- § 17 Abs 1 bis 3: der Wohnsitz in der Gemeinde ist begründet (Lesart 2). -/
def wohnsitzBegruendet (w : Wohnsitzangaben) : Wertung :=
  if w.hauptwohnsitz then (if ausschlussgrund w = .nein then .ja else .offen)
  else und (nicht (ausschlussgrund w))
    (und w.absichtMittelpunkt (ofBool (w.niedergelassen && decide (2 ≤ w.lebensbereiche.val))))

/-- Die Angaben zu § 18 Abs 1; vorausgesetzt ist das Urteil eines inländischen Gerichts. -/
structure Ausschlussurteil where
  /-- Eines der Delikte nach Z 1 bis 4. -/
  listedDelikt : Bool
  /-- Mit Vorsatz begangen (nur für die sonstigen Taten verlangt). -/
  vorsatz : Bool
  rechtskraeftig : Bool
  dauer : Dauer
  nachsicht : Nachsicht

/-- § 18 Abs 1: Die Verurteilung erlaubt dem Gericht, vom Wahlrecht auszuschließen (ein Jahr unbedingt bei den Delikten der Z 1 bis 4,
    mehr als fünf Jahre bei sonstigen vorsätzlichen Taten; Lesart 4). -/
def ausschlussMoeglich (u : Ausschlussurteil) : Wertung :=
  if u.rechtskraeftig &&
      (if u.listedDelikt then decide (12 ≤ u.dauer.monate) else u.vorsatz && u.dauer.uebersteigt 60) then
    match u.nachsicht with
    | .keine => .ja
    | .ganz => .nein
    | .teilweise => .offen
  else .nein

/-- Angaben über eine Person; alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Person where
  geburtstag : Datum
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Eingetragen in die Gemeinde-Wählerevidenz (§ 16 Abs 1 Satz 2). -/
  inWaehlerevidenz : Bool
  /-- Antrag auf Eintragung spätestens am Stichtag eingebracht (§ 16 Abs 2 Satz 2). -/
  antragBisStichtag : Bool
  wohnsitz : Wohnsitzangaben
  /-- Am Stichtag: Ein inländisches Gericht hat nach § 18 Abs 1 vom Wahlrecht ausgeschlossen. -/
  gerichtlichAusgeschlossen : Bool
  /-- Dieser Ausschluss endet nach dem Stichtag, aber noch bis zum Ende der Einsichtsfrist (letzter Satz des Abs 2). -/
  ausschlussEndetInEinsichtsfrist : Bool
  /-- Verurteilung für die Wählbarkeit (§ 19a). -/
  verurteilung : Option Verurteilung

/-- § 16 Abs 1 Satz 2 und Abs 2 Satz 2: Unionsbürger brauchen die Eintragung, oder (bei einem Wohnsitz nach § 17 Abs 2) den Antrag. -/
def evidenzErfuellt (p : Person) : Bool :=
  p.staatsangehoerigkeit == .oesterreich || p.inWaehlerevidenz || (!p.wohnsitz.hauptwohnsitz && p.antragBisStichtag)

/-- § 16 Abs 1 und § 19 Abs 1: was beide verlangen, abgesehen vom Alter. -/
def grundvoraussetzungen (p : Person) : Wertung :=
  und (und (ofBool (staatsbuergerOderEu p.staatsangehoerigkeit && evidenzErfuellt p))
      (nichtAusgeschlossen p.gerichtlichAusgeschlossen p.ausschlussEndetInEinsichtsfrist))
    (wohnsitzBegruendet p.wohnsitz)

/-- § 16 Abs 1: wahlberechtigt am Wahltag. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Wertung :=
  abInkrafttreten giltAb wahltag (und (grundvoraussetzungen p) (vollendetAmWahltag p.geburtstag wahltag 16))

/-- § 19 Abs 1 und § 19a: zum Gemeinderat wählbar. -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  abInkrafttreten giltAb wahltag
    (und (und (grundvoraussetzungen p) (vollendetAmWahltag p.geburtstag wahltag 18))
      (nicht (verurteilungSchliesstAus p.verurteilung)))

/-- § 19 Abs 4: zum Bürgermeister wählbar, zusätzlich österreichische Staatsbürgerschaft. -/
def waehlbarAlsBuergermeister (p : Person) (wahltag : Datum) : Wertung :=
  abInkrafttreten giltAb wahltag (und (waehlbar p wahltag) (ofBool (p.staatsangehoerigkeit == .oesterreich)))

/-! ## Sätze -/

/-- **Satz (Wahlalter, § 16 Abs 1):** Geburtstag am Wahltag: alt genug; am Tag danach: offen; zwei Tage danach: nein. -/
theorem bgld_wahlalter_grenze :
    vollendetAmWahltag ⟨2011, 3, 14⟩ ⟨2027, 3, 14⟩ 16 = .ja ∧
    vollendetAmWahltag ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ 16 = .offen ∧
    vollendetAmWahltag ⟨2011, 3, 16⟩ ⟨2027, 3, 14⟩ 16 = .nein := wahltag_alter_grenze

/-- **Satz (Wohnsitz ohne Hauptwohnsitz, § 17 Abs 2), an fünf Beispielen:** Wer sich niedergelassen hat, dem genügen zwei Lebensbereiche mit Absicht, einer nicht, und ohne Niederlassung nichts; eine offene
    Absicht bleibt offen, solange zwei Bereiche zutreffen, und schadet nicht, wenn nur einer zutrifft. -/
theorem wohnsitz_mittelpunkt :
    wohnsitzBegruendet ⟨false, true, .ja, 2, false, .nein, true⟩ = .ja ∧
    wohnsitzBegruendet ⟨false, true, .ja, 1, false, .nein, true⟩ = .nein ∧
    wohnsitzBegruendet ⟨false, true, .offen, 2, false, .nein, true⟩ = .offen ∧
    wohnsitzBegruendet ⟨false, true, .offen, 1, false, .nein, true⟩ = .nein ∧
    wohnsitzBegruendet ⟨false, false, .ja, 4, false, .nein, true⟩ = .nein := by decide

/-- **Satz (Meldung, § 17 Abs 3 Z 2):** Ohne Hauptwohnsitz und ohne Meldung gibt es nie einen Wohnsitz. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem ohne_meldung_kein_wohnsitz (w : Wohnsitzangaben) (h : w.gemeldet = false) (hh : w.hauptwohnsitz = false) :
    wohnsitzBegruendet w = .nein := by
  have ha : ausschlussgrund w = .ja := by
    cases ho : w.offensichtlichVoruebergehend <;> simp [ausschlussgrund, h, ho, ofBool, oder]
  simp [wohnsitzBegruendet, hh, ha, nicht, und]

/-- **Satz (Hauptwohnsitz, § 17 Abs 1 gegen Abs 3):** Ohne Ausschlussgrund begründet; mit Urlaubsaufenthalt offen. -/
theorem hauptwohnsitz_und_ausschlussgrund :
    wohnsitzBegruendet ⟨true, true, .nein, 0, false, .nein, true⟩ = .ja ∧
    wohnsitzBegruendet ⟨true, true, .nein, 0, true, .nein, true⟩ = .offen := by decide

/-- **Satz (Ausschluss vom Wahlrecht, § 18 Abs 1):** Beide Grenzen (ein Jahr bei den gelisteten Delikten, mehr als fünf Jahre
    sonst) und die bedingte Strafe. -/
theorem ausschluss_grenzen :
    ausschlussMoeglich ⟨true, true, true, ⟨12, 0⟩, .keine⟩ = .ja ∧
    ausschlussMoeglich ⟨true, true, true, ⟨11, 29⟩, .keine⟩ = .nein ∧
    ausschlussMoeglich ⟨false, true, true, ⟨60, 0⟩, .keine⟩ = .nein ∧
    ausschlussMoeglich ⟨false, true, true, ⟨60, 1⟩, .keine⟩ = .ja ∧
    ausschlussMoeglich ⟨false, false, true, ⟨72, 0⟩, .keine⟩ = .nein ∧
    ausschlussMoeglich ⟨true, true, true, ⟨24, 0⟩, .ganz⟩ = .nein ∧
    ausschlussMoeglich ⟨true, true, true, ⟨24, 0⟩, .teilweise⟩ = .offen := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Österreichische Person mit Hauptwohnsitz, unbescholten. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, false, false, ⟨true, true, .nein, 0, false, .nein, true⟩, false, false, none⟩

example : wahlberechtigt beispielWaehlbar ⟨2027, 3, 14⟩ = .ja := by decide
example : waehlbar beispielWaehlbar ⟨2027, 3, 14⟩ = .ja := by decide
example : waehlbarAlsBuergermeister beispielWaehlbar ⟨2027, 3, 14⟩ = .ja := by decide
/-- Unionsbürgerin mit Zweitwohnsitz: ohne Eintragung und Antrag nein, mit Antrag bis zum Stichtag ja. -/
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .euMitgliedstaat, false, false, ⟨false, true, .ja, 2, false, .nein, true⟩, false, false, none⟩
    ⟨2027, 3, 14⟩ = .nein := by decide
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .euMitgliedstaat, false, true, ⟨false, true, .ja, 2, false, .nein, true⟩, false, false, none⟩
    ⟨2027, 3, 14⟩ = .ja := by decide
example : wahlberechtigt { beispielWaehlbar with gerichtlichAusgeschlossen := true } ⟨2027, 3, 14⟩ = .nein := by decide
example : wahlberechtigt { beispielWaehlbar with gerichtlichAusgeschlossen := true, ausschlussEndetInEinsichtsfrist := true }
    ⟨2027, 3, 14⟩ = .offen := by decide
example : waehlbar { beispielWaehlbar with verurteilung := some (musterVerurteilung 7 0 .keine false) } ⟨2027, 3, 14⟩ = .nein := by
  decide
example : wohnsitzBegruendet ⟨false, true, .ja, 3, false, .nein, false⟩ = .nein := ohne_meldung_kein_wohnsitz _ rfl rfl

/-- Unionsbürgerin mit Eintragung: in den Gemeinderat wählbar, nicht zum Bürgermeister (§ 19 Abs 4). -/
example : waehlbar { beispielWaehlbar with staatsangehoerigkeit := .euMitgliedstaat, inWaehlerevidenz := true } ⟨2027, 3, 14⟩
    = .ja ∧ waehlbarAlsBuergermeister { beispielWaehlbar with staatsangehoerigkeit := .euMitgliedstaat, inWaehlerevidenz := true }
    ⟨2027, 3, 14⟩ = .nein := by decide
/-- Drittstaatsangehörige: weder wahlberechtigt noch wählbar. -/
example : wahlberechtigt { beispielWaehlbar with staatsangehoerigkeit := .andere, inWaehlerevidenz := true } ⟨2027, 3, 14⟩ = .nein ∧
    waehlbar { beispielWaehlbar with staatsangehoerigkeit := .andere, inWaehlerevidenz := true } ⟨2027, 3, 14⟩ = .nein := by decide
/-- Grenze zum 18. Lebensjahr: am Wahltag Geburtstag ja, am Tag danach offen, zwei Tage danach nein. -/
example : waehlbar { beispielWaehlbar with geburtstag := ⟨2009, 3, 14⟩ } ⟨2027, 3, 14⟩ = .ja ∧
    waehlbar { beispielWaehlbar with geburtstag := ⟨2009, 3, 15⟩ } ⟨2027, 3, 14⟩ = .offen ∧
    waehlbar { beispielWaehlbar with geburtstag := ⟨2009, 3, 16⟩ } ⟨2027, 3, 14⟩ = .nein := by decide
/-- Am Tag vor dem Inkrafttreten nicht erfasst, am Tag des Inkrafttretens nach den Fassungen (§ 110 Abs 13). -/
example : wahlberechtigt beispielWaehlbar ⟨2025, 2, 18⟩ = .offen ∧ wahlberechtigt beispielWaehlbar ⟨2025, 2, 19⟩ = .ja ∧
    waehlbar beispielWaehlbar ⟨2025, 2, 18⟩ = .offen ∧ waehlbar beispielWaehlbar ⟨2025, 2, 19⟩ = .ja ∧
    waehlbarAlsBuergermeister { beispielWaehlbar with staatsangehoerigkeit := .euMitgliedstaat, inWaehlerevidenz := true }
      ⟨2025, 2, 18⟩ = .offen ∧
    waehlbarAlsBuergermeister beispielWaehlbar ⟨2025, 2, 19⟩ = .ja := by decide

/-- Grenze zum 16. Lebensjahr in der Wahlberechtigung: am Wahltag Geburtstag ja, am Tag danach offen, zwei Tage danach nein. -/
example : wahlberechtigt { beispielWaehlbar with geburtstag := ⟨2011, 3, 14⟩ } ⟨2027, 3, 14⟩ = .ja ∧
    wahlberechtigt { beispielWaehlbar with geburtstag := ⟨2011, 3, 15⟩ } ⟨2027, 3, 14⟩ = .offen ∧
    wahlberechtigt { beispielWaehlbar with geburtstag := ⟨2011, 3, 16⟩ } ⟨2027, 3, 14⟩ = .nein := by decide

/-! ## Wahlperiode und Wahl des Bürgermeisters -/

/-- § 3 Abs 2 Z 1: Wahlabstand. -/
def wahlperiodeJahre : Nat := 5

/-- § 1 Abs 3 (mit Ausnahmen). -/
def buergermeisterWahl : AustrianLawLean.Wahlen.Wahlorgan := .volk

/-- **Satz (Periode und Bürgermeister).** -/
theorem bgld_periode_buergermeister : wahlperiodeJahre = 5 ∧ buergermeisterWahl = .volk := ⟨rfl, rfl⟩

end AustrianLawLean.BgldGWO.Wahlrecht
