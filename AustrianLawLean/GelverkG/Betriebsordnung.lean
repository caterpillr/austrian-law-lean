import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.GelverkG.Ausuebung
import AustrianLawLean.GelverkG.Strafen

/-!
# Taxi in Wien: Landesbetriebsordnung (LBO) §§ 4, 5, 6, 7, 9, 12, 14, 16

**Landesrecht (Wien).** Wiener Landesbetriebsordnung für das Personenbeförderungsgewerbe mit Pkw – LBO, Verordnung des Landeshauptmannes von Wien, LGBl. Nr. 63/2020, zuletzt geändert durch LGBl. Nr. 49/2023,
Gesetzesnummer 20000610. Sie beruht auf § 13 Abs 3 und 4 GelverkG (Bundesrecht, siehe `GelverkG.Ausuebung`) und gilt nur in Wien; die anderen Länder haben eigene Betriebsordnungen, die hier nicht modelliert sind.

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. § 4 (`LWI40016633`, ab 1. Jänner 2025), § 5 (`LWI40014428`), § 6 (`LWI40014429`), § 7 (`LWI40014430`), § 9 (`LWI40016630`, ab 1. Jänner 2024), § 12
(`LWI40014435`), § 14 (`LWI40014437`), § 16 (`LWI40014439`). Eine Abfrage mit Datum 2. Jänner 2027 liefert dieselben Dokumentnummern; eine künftige Fassung gibt es nicht.

Zitate:
* **§ 4 Abs 1 Z 1, 2 und 5 LBO:** „Die verwendeten Fahrzeuge müssen 1. eine Außenlänge von mindestens 4,2 m und eine Außenbreite von mindestens 1,56 m aufweisen, 2. mindestens vier Türen haben, wobei eine Schiebetüre
  anstelle von zwei Türen angebracht werden darf,“ „5. mindestens den Euro-6-Emissionsgrenzwerten des Anhangs I der Verordnung (EG) Nr. 715/2007“.
* **§ 4 Abs 1a und 1b LBO:** „Fahrzeuge, die mit der Verwendungsbestimmung 25 gemäß Anlage 4 der Zulassungsstellenverordnung – ZustV ab 1. Jänner 2025 kraftfahrrechtlich erstmalig zugelassen wurden, dürfen ausschließlich
  mit reinem Elektroantrieb, dessen elektrische Energie aus Akkumulatoren oder einer Wasserstoff-Brennstoffzelle, welche sich im Inneren des Fahrzeuges befinden, stammt, betrieben werden. Abs. 1 Z 5 findet auf diese
  Fahrzeuge keine Anwendung.“ „Von der Bestimmung des Abs. 1a erster Satz sind Fahrzeuge ausgenommen, mit denen Fahrten im Rahmen der Beförderung von Menschen mit gemäß § 33 KFG genehmigten rollstuhlgerechten Fahrzeugen“
* **§ 5 Abs 1, 2 Satz 1 und Abs 5 LBO:** „Die Fahrzeuge müssen mit einem geeichten Fahrpreisanzeiger (Taxameter) (§ 8 Abs. 1 Z 1 MEG) ausgestattet sein.“ „Abs. 1 gilt nicht für jene Fahrzeuge, mit denen ausschließlich
  Fahrten durchgeführt werden, auf die der vom Landeshauptmann oder von der Landeshauptfrau von Wien verordnete Tarif für das Personenbeförderungsgewerbe mit Pkw – Taxi (§ 14 GelverkG) keine Anwendung findet.“ „Ist der
  Taxameter defekt, dürfen keine Fahrten, auf die die den Tarif festlegende Verordnung anzuwenden ist, übernommen werden.“
* **§ 6 Abs 1 Satz 2 und Abs 2 Satz 3 LBO:** „Die Aufschrift hat in gelber Schrift auf schwarzem Grund zu erfolgen, wobei die Buchstabenhöhe mindestens 60 mm und die Buchstabenbalkendichte mindestens 17 mm zu betragen hat.“
  „Ist das Fahrzeug bestellt, besetzt oder außer Dienst, darf die Beleuchtung nicht eingeschalten sein.“
* **§ 7 Abs 1 LBO:** „Die Verwendung von Ersatzfahrzeugen ist nur vorübergehend, maximal für 4 Wochen, zulässig.“
* **§ 9 Abs 1 und 2 LBO:** „Im Geltungsbereich dieser Verordnung besteht nach Maßgabe des jeweils vom Landeshauptmann oder der Landeshauptfrau von Wien verordneten Tarifs für das Personenbeförderungsgewerbe mit Pkw – Taxi
  (§ 14 GelverkG) für folgende Fahrten eine Beförderungspflicht: 1. Fahrten, die ein Fahrgast von einem Taxistandplatz gemäß § 13 aus antritt oder antreten möchte; 2. Fahrten, die ein Fahrgast nach Anhalten eines Fahrzeuges,
  das sich auf der Fahrt zu einem Taxistandplatz befindet, antritt oder antreten möchte; 3. Fahrten, die über eine Funkzentrale oder durch ein sonstiges digitales System vermittelt werden.“ „Die Beförderungspflicht besteht
  nicht, wenn ein Ausschließungsgrund von der Beförderung gemäß § 12 vorliegt.“
* **§ 12 Abs 2 und 3 Satz 2 LBO:** „Der Lenker oder die Lenkerin kann Fahrgäste von der Beförderung oder der Weiterbeförderung ausschließen, wenn 1. diese die Verpflichtungen gemäß Abs. 1 nicht einhalten, 2. diese gegen das
  Rauchverbot gemäß § 10 verstoßen, 3. er oder sie bei Erhalt des Fahrtauftrages oder während der Fahrt sonstige Sicherheitsbedenken, etwa auch im Hinblick auf die Tageszeit, das Fahrziel oder die Fahrtstrecke, hat oder
  4. durch die Erfüllung des Beförderungsauftrages gegen eine sonstige Rechtsvorschrift verstoßen werden würde.“ „Ebenso können Hunde, die keinen Maulkorb tragen, ausgenommen Assistenzhunde gemäß § 39a BBG, von der
  Beförderung ausgeschlossen werden.“
* **§ 14 Abs 1 und 2 LBO:** „Das Halten und Parken von Fahrzeugen auf öffentlichen Verkehrsflächen außerhalb von Taxistandplätzen ist nur zulässig 1. wenn das Fahrzeug deutlich als […] gekennzeichnet ist, […] oder
  2. wenn der Fahrpreisanzeiger eingeschaltet ist.“ „Ebenso ist das Auffahren außerhalb von Taxistandplätzen anlässlich von Ereignissen kulturellen oder sportlichen Charakters, die mindestens 1.000 Besucher und
  Besucherinnen erwarten lassen, zulässig, wenn das Fahrzeug mit einem Taxischild gekennzeichnet und mit einem Taxameter ausgestattet ist.“
* **§ 16 LBO:** „Wer den Bestimmungen dieser Verordnung, ausgenommen Bestimmungen, die zu einem Ausschluss des Fahrgastes von der Beförderung geführt haben, zuwiderhandelt, begeht eine Verwaltungsübertretung und ist gemäß
  § 15 Abs. 1 Z 5, § 15 Abs. 5 Z 1 und § 15 Abs. 6 GelverkG zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GelVerkG 1996 §13" --gericht Vwgh` und die Treffer zu § 15 Abs 1 Z 6 (siehe `GelverkG.Strafen`): Entscheidungen der Jahre 2005 bis 2015 zu den früheren Betriebsordnungen der Länder (Wien 1993, Salzburg 1994,
Steiermark 2007), nicht zur geltenden LBO von 2020. Die LBO selbst kam im RIS bei Rechtssätzen des VwGH nicht vor; es wird keine Rechtsprechung als Regel übernommen.

## Annahmen (Lesart)

* **Rollstuhlfahrzeuge (§ 4 Abs 1b):** Der Wortlaut nimmt Fahrzeuge aus, „mit denen Fahrten im Rahmen der Beförderung von Menschen mit … rollstuhlgerechten Fahrzeugen“ durchgeführt werden; er sagt nicht „ausschließlich“. Das Modell nimmt das Fahrzeug aus,
  sobald es solche Fahrten durchführt (Parameter `befoerdertMitRollstuhlFahrzeug`); ob auch gemischter Einsatz genügt, ist nicht entschieden: **Lesart**.
  Issue #156, teilweise: Eingeführt wurden Abs 1a und 1b durch die Verordnung LGBl. für Wien Nr. 49/2023 vom 21. Dezember 2023 (RIS LGBLA_WI_20231221_49, Art I Z 3 und 4, Inkrafttreten nach Art III Z 2 am 1. Jänner 2025);
  die Kundmachung gibt denselben Wortlaut ohne Begründung wieder (Art II: notifiziert nach der Richtlinie (EU) 2015/1535, 2023/0532/AT). Gegenüberstellung: § 5 Abs 2 und § 4 Abs 3 Z 3 sagen ausdrücklich „ausschließlich“, Abs 1b nicht; das entscheidet
  die Frage nicht (Wortlautargument, kein Beleg). Abgefragt (Issue #156, Stand 9. 12. 2026): § 4 LBO in der Fassung vom 1. 6. 2024 (`LWI40014427`, ohne Abs 1a und 1b) und geltend (`LWI40016633`); § 3 Abs 1 Z 2 (verweist seit 1. 1. 2025 auf „§ 4 Abs. 1 bis 1b“);
  Lvwg-Volltextsuche (Suchworte Betriebsordnung Elektroantrieb, rollstuhlgerecht Taxi Elektroantrieb, Landesbetriebsordnung Taxi; drei VGW-Entscheidungen 2025/2026 zur LBO gelesen, keine zu § 4 Abs 1a oder 1b); Websuche
  (Wirtschaftskammer Wien nennt die Ausnahme ohne Begründung; der Entwurf im EU-TRIS und Erläuterungen waren aus dieser Umgebung nicht abrufbar).

* **Türen (§ 4 Abs 1 Z 2):** Eine Schiebetüre darf „anstelle von zwei Türen“ angebracht werden. Das Modell zählt höchstens eine Schiebetüre doppelt (`tuerenGezaehlt`); ob mehrere Schiebetüren je zwei Türen ersetzen, sagt der
  Wortlaut nicht: **Lesart**.
* **Vier Wochen (§ 7 Abs 1):** Das Modell zählt wie § 32 Abs 2 AVG (Wochenfrist: der Tag, der durch seine Benennung dem Anfangstag entspricht) 28 Tage ab dem ersten Tag der Verwendung, der Tag 28 Tage später ist der
  letzte zulässige Tag (`Datum.plusTage 28`); § 32 AVG gilt für Verordnungen nicht unmittelbar: **Lesart**, nicht entschieden.
* **Elektropflicht (§ 4 Abs 1a):** Das Modell nimmt die erstmalige Zulassung ab 1. Jänner 2025 als Zulassung am 1. Jänner 2025 oder später und knüpft die Pflicht an die Verwendungsbestimmung 25 (Taxi).
* **Ausschließungsgrund bei Hunden (§ 12 Abs 3):** Das Modell behandelt „Hunde ohne Maulkorb“ als eigenen Ausschließungsgrund; der Assistenzhund ist ausgenommen und nach § 13 Abs 3a GelverkG zu befördern (`assistenzhund_nie_ausschliessbar`).
* **Standplätze und sonstige Fahrten (§ 9 Abs 1):** Eine Fahrt, die weder vom Standplatz noch nach Anhalten auf der Fahrt zum Standplatz noch vermittelt ist (etwa spontan von der Straße ohne Standplatz), fällt nicht
  unter Abs 1: `Fahrtart.sonstige` hat keine Beförderungspflicht nach dieser Bestimmung; ob sie anders besteht, regelt die LBO nicht.

## Befunde

* **Elektropflicht für neue Taxis (`mangel_ohne_elektroantrieb`):** Ein ab 2025 erstmals zugelassenes Taxi mit Verwendungsbestimmung 25 muss rein elektrisch fahren; dafür entfällt die Euro-6-Pflicht. Ausgenommen sind die
  rollstuhlgerechten Fahrten nach Abs 1b.
* **Mindestmaße (`mangel_beispiele`):** Länge 4,2 m und Breite 1,56 m sind Mindestmaße (4 200 und 1 560 mm); ein Millimeter weniger ist ein Mangel.
* **Assistenzhund (`assistenzhund_nie_ausschliessbar`, Definitionssatz, ausgewiesen):** Wegen § 12 Abs 3 Satz 2 LBO und § 13 Abs 3a GelverkG darf ein Assistenzhund nie wegen fehlenden Maulkorbs ausgeschlossen werden; andere Ausschließungsgründe
  (Sicherheitsbedenken, Pflichtverletzung des Fahrgasts, § 12 Abs 2 und Abs 3 Satz 1) bleiben unberührt.
* **Strafe (`lbo_strafe_beispiele`):** Der Verstoß gegen die LBO kostet den Unternehmer bis 7 267 Euro (§ 15 Abs 1 Z 5, keine Mindeststrafe), den Lenker bis 726 Euro (§ 15 Abs 5 Z 1).

## Nicht modelliert

* Alle anderen Bestimmungen der LBO: § 3 (Prüfung nach § 56 KFG), Notzeichenanlage, Klimaanlage, Rauchverbot (§ 10), Pflichten der Lenker (§ 11: Auskunft, Rechnung, Wechselgeld, Kleidung), Informationen in einfacher Sprache
  (§ 11a), Standplatzordnung (§ 13), Akquirieren (§ 15), Schülertransporte (§ 8), Übergangsbestimmungen (§ 17).
* Der Tarif selbst: Die Wiener Taxitarifverordnung konnte im RIS nicht gelesen werden (siehe `GelverkG.Tarif`).
* Die Betriebsordnungen der anderen Länder und die Bundesbetriebsordnung für den nichtlinienmäßigen Personenverkehr (BO 1994).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GelverkG.Betriebsordnung

open AustrianLawLean.Grundlagen

/-- Die LBO gilt nur im Land Wien (Landesrecht, siehe Dateikopf). -/
def land : Bundesland := .wien

/-! ## Beschaffenheit der Fahrzeuge (§ 4) -/

/-- Die Antriebsart eines Fahrzeugs für § 4 Abs 1a. -/
inductive Antrieb where
  /-- Reiner Elektroantrieb aus Akkumulatoren oder Wasserstoff-Brennstoffzelle im Inneren des Fahrzeuges. -/
  | reinElektrisch
  /-- Jeder andere Antrieb (Verbrenner, Hybrid, Plug-in). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Merkmale eines Taxis für § 4 Abs 1 bis 1b. Maße in Millimetern. -/
structure Fahrzeug where
  /-- Außenlänge in mm. -/
  laenge : Nat
  /-- Außenbreite in mm. -/
  breite : Nat
  /-- Anzahl der gewöhnlichen Türen. -/
  tueren : Nat
  /-- Anzahl der Schiebetüren. -/
  schiebetueren : Nat
  /-- Entspricht den Euro-6-Grenzwerten (soweit es um ein Fahrzeug im Sinn des Art 2 der Verordnung (EG) Nr. 715/2007 geht). -/
  euro6 : Bool
  /-- Antriebsart. -/
  antrieb : Antrieb
  /-- Tag der erstmaligen kraftfahrrechtlichen Zulassung. -/
  erstzulassung : Datum
  /-- Das Fahrzeug trägt die Verwendungsbestimmung 25 (Taxi) nach Anlage 4 ZustV. -/
  verwendungsbestimmung25 : Bool
  /-- Mit dem Fahrzeug werden Fahrten im Rahmen der Beförderung von Menschen mit einem nach § 33 KFG genehmigten rollstuhlgerechten Fahrzeug durchgeführt (Abs 1b; der Wortlaut sagt nicht „ausschließlich“, siehe Dateikopf, Lesart). -/
  befoerdertMitRollstuhlFahrzeug : Bool
  deriving DecidableEq, Repr

/-- Der Stichtag 1. Jänner 2025 (§ 4 Abs 1a). -/
def stichtagElektro : Datum := ⟨2025, 1, 1⟩

/-- § 4 Abs 1 Z 2 LBO: Gezählte Türen; eine Schiebetüre zählt für zwei (höchstens eine, Lesart siehe Dateikopf). -/
def tuerenGezaehlt (f : Fahrzeug) : Nat := f.tueren + 2 * min f.schiebetueren 1

/-- § 4 Abs 1a, 1b LBO: Muss das Fahrzeug rein elektrisch betrieben werden? Ab 1. 1. 2025 erstzugelassen, Verwendungsbestimmung 25, und keine Fahrten nach Abs 1b. -/
def elektroPflicht (f : Fahrzeug) : Bool :=
  f.verwendungsbestimmung25 && Datum.le stichtagElektro f.erstzulassung && !f.befoerdertMitRollstuhlFahrzeug

/-- Ein Mangel nach § 4 LBO. -/
inductive Mangel where
  /-- Außenlänge unter 4,2 m (Abs 1 Z 1). -/
  | zuKurz
  /-- Außenbreite unter 1,56 m (Abs 1 Z 1). -/
  | zuSchmal
  /-- Weniger als vier Türen (Abs 1 Z 2). -/
  | zuWenigeTueren
  /-- Die Euro-6-Grenzwerte werden nicht eingehalten (Abs 1 Z 5). -/
  | abgasklasse
  /-- Das Fahrzeug unterliegt der Elektropflicht, ist aber nicht rein elektrisch (Abs 1a). -/
  | keinReinerElektroantrieb
  deriving DecidableEq, Repr

/-- § 4 Abs 1, 1a, 1b LBO: Die Mängel eines Fahrzeugs (leer: keine). Bei Elektropflicht entfällt die Euro-6-Prüfung (Abs 1a Satz 2). -/
def maengel (f : Fahrzeug) : List Mangel :=
  (if f.laenge < 4200 then [Mangel.zuKurz] else []) ++
  (if f.breite < 1560 then [Mangel.zuSchmal] else []) ++
  (if tuerenGezaehlt f < 4 then [Mangel.zuWenigeTueren] else []) ++
  (if elektroPflicht f then (if f.antrieb = .reinElektrisch then [] else [Mangel.keinReinerElektroantrieb])
   else (if f.euro6 then [] else [Mangel.abgasklasse]))

/-- Ein gewöhnliches Taxi (Hybrid, Euro 6, 4 760 mm lang) als Ausgangspunkt für Beispiele. -/
def Fahrzeug.beispiel : Fahrzeug where
  laenge := 4760
  breite := 1830
  tueren := 4
  schiebetueren := 0
  euro6 := true
  antrieb := .andere
  erstzulassung := ⟨2023, 5, 1⟩
  verwendungsbestimmung25 := true
  befoerdertMitRollstuhlFahrzeug := false

/-- Befund: Beispiele zu den Mindestmaßen und Türen. -/
theorem mangel_beispiele :
    maengel Fahrzeug.beispiel = [] ∧
    maengel { Fahrzeug.beispiel with laenge := 4199 } = [Mangel.zuKurz] ∧
    maengel { Fahrzeug.beispiel with laenge := 4200, breite := 1559 } = [Mangel.zuSchmal] ∧
    maengel { Fahrzeug.beispiel with tueren := 2, schiebetueren := 1 } = [] ∧
    maengel { Fahrzeug.beispiel with tueren := 2, schiebetueren := 0 } = [Mangel.zuWenigeTueren] ∧
    maengel { Fahrzeug.beispiel with euro6 := false } = [Mangel.abgasklasse] := by
  decide

/-- Befund: Elektropflicht: Ein Taxi mit Erstzulassung am 2. 1. 2025 und Verbrennungsmotor hat den Mangel `Mangel.keinReinerElektroantrieb` (und keine Euro-6-Prüfung); vor dem 1. 1. 2025 oder bei Fahrten nach Abs 1b (Rollstuhlbeförderung) nicht; ein Elektrotaxi hat keinen Mangel, auch ohne Euro-6-Angabe. -/
theorem mangel_ohne_elektroantrieb :
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2025, 1, 2⟩ } = [Mangel.keinReinerElektroantrieb] ∧
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2025, 1, 2⟩, euro6 := false } = [Mangel.keinReinerElektroantrieb] ∧
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2024, 12, 31⟩ } = [] ∧
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2025, 1, 2⟩, befoerdertMitRollstuhlFahrzeug := true } = [] ∧
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2026, 3, 1⟩, antrieb := .reinElektrisch, euro6 := false } = [] := by
  decide

/-- Issue #156, Beispiel: Ein Hybrid-Taxi mit Rampe (Erstzulassung 2025, Verwendungsbestimmung 25), das zu etwa 30 Prozent für Rollstuhlfahrten, sonst normal eingesetzt wird. Das Modell setzt `befoerdertMitRollstuhlFahrzeug` schon bei einer solchen Fahrt
(Lesart: gemischter Einsatz genügt) und gibt dann keinen Mangel aus; ohne jede Rollstuhlfahrt gilt die Elektropflicht. Folgte man der strengen Lesart („ausschließlich“ wie in § 5 Abs 2), wäre dasselbe Fahrzeug mangelhaft; das Modell bildet sie nicht ab. -/
theorem hybrid_taxi_gemischter_einsatz :
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2025, 6, 1⟩, antrieb := .andere, befoerdertMitRollstuhlFahrzeug := true } = [] ∧
    maengel { Fahrzeug.beispiel with erstzulassung := ⟨2025, 6, 1⟩, antrieb := .andere, befoerdertMitRollstuhlFahrzeug := false } = [Mangel.keinReinerElektroantrieb] := by
  decide

/-- Befund: Ohne Elektropflicht oder mit reinem Elektroantrieb gibt es keinen Mangel `Mangel.keinReinerElektroantrieb`. -/
theorem kein_elektromangel_bei_reinem_elektroantrieb (f : Fahrzeug) (h : f.antrieb = .reinElektrisch) :
    Mangel.keinReinerElektroantrieb ∉ maengel f := by
  unfold maengel
  by_cases he : elektroPflicht f = true <;> simp [he, h]

/-! ## Taxameter, Taxischild, Ersatzfahrzeug (§§ 5, 6, 7) -/

/-- § 5 Abs 1, 2 LBO: Muss das Fahrzeug einen geeichten Taxameter haben? Nein nur bei ausschließlich tariffreien Fahrten, die durch eidesstattliche Erklärung nachgewiesen sind. -/
def taxameterPflicht (nurTariffreieFahrten erklaerungVorhanden : Bool) : Bool :=
  !(nurTariffreieFahrten && erklaerungVorhanden)

/-- § 5 Abs 5 LBO: Mit defektem Taxameter dürfen keine tarifgebundenen Fahrten übernommen werden. -/
def fahrtUebernehmbar (tarifgebunden taxameterDefekt : Bool) : Bool := !(tarifgebunden && taxameterDefekt)

/-- Das Dachschild nach § 6 Abs 1 und 3 LBO. -/
inductive Taxischild where
  /-- Das Fahrzeug muss das Taxischild tragen (Abs 1). -/
  | pflicht
  /-- Das Fahrzeug darf es nicht tragen (Abs 3). -/
  | verboten
  deriving DecidableEq, Repr

/-- § 6 Abs 1, 3 LBO: Fahrzeuge, die ausschließlich tariffreie Fahrten durchführen und keinen Taxameter haben, dürfen kein Taxischild tragen; alle anderen müssen es. -/
def taxischild (nurTariffreieFahrten ohneTaxameter : Bool) : Taxischild :=
  if nurTariffreieFahrten && ohneTaxameter then .verboten else .pflicht

/-- § 6 Abs 1 LBO: Die Buchstabenhöhe muss mindestens 60 mm, die Buchstabenbalkendichte mindestens 17 mm betragen. -/
def taxischildMasseZulaessig (buchstabenhoeheMm balkendichteMm : Nat) : Bool :=
  decide (60 ≤ buchstabenhoeheMm) && decide (17 ≤ balkendichteMm)

/-- § 6 Abs 2 LBO: Ist das Fahrzeug bestellt, besetzt oder außer Dienst, darf die Beleuchtung des Taxischildes nicht eingeschaltet sein. -/
def beleuchtungErlaubt (bestellt besetzt ausserDienst : Bool) : Bool := !(bestellt || besetzt || ausserDienst)

/-- § 7 Abs 1 LBO: Letzter Tag der Verwendung eines Ersatzfahrzeugs, das ab `ab` verwendet wird (maximal vier Wochen, Lesart siehe Dateikopf). -/
def ersatzfahrzeugBis (ab : Datum) : Datum := ab.plusTage 28

/-- § 7 Abs 1 LBO: Ist die Verwendung am Tag `heute` noch zulässig? -/
def ersatzfahrzeugZulaessig (ab heute : Datum) : Bool := Datum.le heute (ersatzfahrzeugBis ab)

set_option maxRecDepth 20000 in
/-- Beispiele: Taxameter nur ohne tarifgebundene Fahrten und mit Erklärung entbehrlich; ohne Erklärung nicht. Mit defektem Taxameter darf keine tarifgebundene Fahrt übernommen werden. Ersatzfahrzeug ab 1. 12. 2026 bis 29. 12. 2026; am 30. 12.
nicht mehr; im Schaltjahr: ab 1. 2. 2028 bis 29. 2. 2028. -/
theorem taxameter_ersatz_beispiele :
    taxameterPflicht true true = false ∧ taxameterPflicht true false = true ∧ taxameterPflicht false true = true ∧
    fahrtUebernehmbar true true = false ∧ fahrtUebernehmbar false true = true ∧
    taxischild true true = .verboten ∧ taxischild true false = .pflicht ∧ taxischild false true = .pflicht ∧
    taxischildMasseZulaessig 60 17 = true ∧ taxischildMasseZulaessig 59 17 = false ∧ taxischildMasseZulaessig 60 16 = false ∧
    beleuchtungErlaubt false false false = true ∧ beleuchtungErlaubt false true false = false ∧
    ersatzfahrzeugBis ⟨2026, 12, 1⟩ = ⟨2026, 12, 29⟩ ∧
    ersatzfahrzeugZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ = true ∧ ersatzfahrzeugZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = false ∧
    ersatzfahrzeugBis ⟨2028, 2, 1⟩ = ⟨2028, 2, 29⟩ := by
  decide

/-! ## Beförderungspflicht und Ausschließung (§§ 9, 12) -/

/-- Die Art der Fahrt nach § 9 Abs 1 LBO. -/
inductive Fahrtart where
  /-- Fahrt von einem Taxistandplatz (Z 1). -/
  | standplatz
  /-- Fahrt nach Anhalten eines Fahrzeugs auf der Fahrt zu einem Taxistandplatz (Z 2). -/
  | angehaltenAufFahrtZumStandplatz
  /-- Über eine Funkzentrale oder ein sonstiges digitales System vermittelte Fahrt (Z 3). -/
  | vermittelt
  /-- Jede andere Fahrt (Lesart siehe Dateikopf). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Gründe, aus denen der Lenker Fahrgäste nach § 12 LBO ausschließen kann. -/
inductive Ausschlussgrund where
  /-- Der Fahrgast hält die Pflichten nach Abs 1 nicht ein (schonende Benutzung, keine Beeinträchtigung). -/
  | pflichtenverletzung
  /-- Der Fahrgast verstößt gegen das Rauchverbot (§ 10). -/
  | rauchverbot
  /-- Der Lenker hat Sicherheitsbedenken (Tageszeit, Fahrziel, Fahrtstrecke). -/
  | sicherheitsbedenken
  /-- Die Erfüllung des Auftrags würde gegen eine Rechtsvorschrift verstoßen. -/
  | rechtsverstoss
  /-- Ein Hund ohne Maulkorb (nicht Assistenzhund, Abs 3 Satz 2). -/
  | hundOhneMaulkorb
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Beförderungspflicht. -/
inductive Befoerderung where
  /-- Es besteht Beförderungspflicht nach Maßgabe des Tarifs. -/
  | pflicht
  /-- Ein Ausschließungsgrund liegt vor: Die Beförderungspflicht besteht nicht (Abs 2). -/
  | ausgeschlossen
  /-- Die Fahrt gehört nicht zu den Fahrten des Abs 1: Die LBO ordnet hier keine Beförderungspflicht an. -/
  | nichtVonAbs1Erfasst
  deriving DecidableEq, Repr

/-- § 9 Abs 1, 2 LBO. -/
def befoerderung (art : Fahrtart) (ausschluss : Option Ausschlussgrund) : Befoerderung :=
  match art with
  | .sonstige => .nichtVonAbs1Erfasst
  | _ => match ausschluss with
    | some _ => .ausgeschlossen
    | none => .pflicht

/-- § 12 Abs 3 Satz 2 LBO: Kann ein Hund ausgeschlossen werden? Ein Hund ohne Maulkorb, ausgenommen Assistenzhunde nach § 39a BBG. -/
def hundAusschliessbar (maulkorb assistenzhund : Bool) : Bool := !maulkorb && !assistenzhund

/-- (Definitionssatz, ausgewiesen: entfaltet `hundAusschliessbar`.) Befund: Ein Assistenzhund kann nie wegen fehlenden Maulkorbs ausgeschlossen werden (andere Gründe nach § 12 Abs 2 und Abs 3 Satz 1 bleiben, nicht modelliert), und nach § 13 Abs 3a GelverkG besteht Beförderungspflicht ohne Maulkorb- und Leinenpflicht. -/
theorem assistenzhund_nie_ausschliessbar (maulkorb : Bool) :
    hundAusschliessbar maulkorb true = false ∧
    Ausuebung.hundebefoerderung true = .befoerderungspflichtOhneMaulkorb := by
  constructor
  · simp [hundAusschliessbar]
  · rfl

/-- Beispiele: Ein Hund ohne Maulkorb darf ausgeschlossen werden, mit Maulkorb nicht; die Fahrt von einem Standplatz ist bei Sicherheitsbedenken nicht zu übernehmen, eine vermittelte Fahrt ohne Ausschluss schon; eine Fahrt
von der Straße weg ist nicht von Abs 1 erfasst. -/
theorem befoerderung_beispiele :
    hundAusschliessbar false false = true ∧ hundAusschliessbar true false = false ∧
    befoerderung .standplatz (some .sicherheitsbedenken) = .ausgeschlossen ∧
    befoerderung .vermittelt none = .pflicht ∧
    befoerderung .angehaltenAufFahrtZumStandplatz none = .pflicht ∧
    befoerderung .sonstige none = .nichtVonAbs1Erfasst := by
  decide

/-! ## Halten außerhalb von Standplätzen (§ 14) -/

/-- § 14 Abs 1 LBO: Halten und Parken außerhalb von Taxistandplätzen nur, wenn das Fahrzeug als bestellt, besetzt oder außer Dienst gekennzeichnet oder der Fahrpreisanzeiger eingeschaltet ist. -/
def haltenAusserhalbZulaessig (gekennzeichnet taxameterEingeschaltet : Bool) : Bool := gekennzeichnet || taxameterEingeschaltet

/-- § 14 Abs 2 LBO: Das Auffahren außerhalb von Taxistandplätzen bei Ereignissen mit mindestens 1 000 erwarteten Besuchern: nur mit Taxischild und Taxameter. -/
def auffahrenBeiEreignisZulaessig (erwarteteBesucher : Nat) (taxischildAngebracht taxameterVorhanden : Bool) : Bool :=
  decide (1000 ≤ erwarteteBesucher) && taxischildAngebracht && taxameterVorhanden

/-- Beispiele: 999 erwartete Besucher genügen nicht, 1 000 mit Taxischild und Taxameter schon. -/
theorem halten_beispiele :
    haltenAusserhalbZulaessig false false = false ∧ haltenAusserhalbZulaessig true false = true ∧ haltenAusserhalbZulaessig false true = true ∧
    auffahrenBeiEreignisZulaessig 999 true true = false ∧ auffahrenBeiEreignisZulaessig 1000 true true = true ∧
    auffahrenBeiEreignisZulaessig 1000 true false = false := by
  decide

/-! ## Strafe (§ 16) -/

/-- Wer hat gegen die LBO verstoßen? -/
inductive Taeter where
  /-- Der Gewerbetreibende (§ 15 Abs 1 Z 5 GelverkG). -/
  | unternehmer
  /-- Der Lenker (§ 15 Abs 5 Z 1 GelverkG). -/
  | lenker
  deriving DecidableEq, Repr

/-- § 16 LBO: Der Tatbestand im GelverkG, nach dem ein Verstoß gegen die LBO zu bestrafen ist. -/
def tatbestand : Taeter → Strafen.Tatbestand
  | .unternehmer => .sonstigesGebot
  | .lenker => .lenker

/-- § 16 LBO: Ein Verstoß ist strafbar, ausgenommen Bestimmungen, die zu einem Ausschluss des Fahrgastes geführt haben (`fuehrteZuAusschluss`). -/
def lboStrafbar (fuehrteZuAusschluss : Bool) : Bool := !fuehrteZuAusschluss

/-- Beispiele zu § 16: Eine Geldstrafe von 500 Euro (50 000 Cent) ist beim Unternehmer und beim Lenker im Rahmen; beim Lenker sind 726 Euro (72 600 Cent) gerade noch im Rahmen, ein Cent mehr nicht. Wer wegen
Rauchens ausgeschlossen wurde, wird nach der LBO nicht bestraft. -/
theorem lbo_strafe_beispiele :
    Strafen.pruefeStrafe (tatbestand .unternehmer) false 50000 = .imRahmen ∧
    Strafen.pruefeStrafe (tatbestand .lenker) false 50000 = .imRahmen ∧
    Strafen.pruefeStrafe (tatbestand .lenker) false 72600 = .imRahmen ∧
    Strafen.pruefeStrafe (tatbestand .lenker) false 72601 = .ueberHoechststrafe ∧
    Strafen.pruefeStrafe (tatbestand .unternehmer) false 726700 = .imRahmen ∧
    lboStrafbar true = false ∧ lboStrafbar false = true := by
  decide

end AustrianLawLean.GelverkG.Betriebsordnung
