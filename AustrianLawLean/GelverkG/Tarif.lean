import AustrianLawLean.Grundlagen.Datum

/-!
# Taxi und Mietwagen: Tarife, Ausnahmen, Preisband, Fahrdienste (§ 14 GelverkG 1996)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gelegenheitsverkehrs-Gesetz 1996 (GelverkG) § 14 (`NOR40229025`, ab 1. Juni 2021). Eine Abfrage mit Datum 1. Jänner 2027
und 1. Jänner 2030 liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 14 Abs 1 GelverkG** (Satz 1 und 3): „Der Landeshauptmann kann auf Anregung der zuständigen Fachgruppe oder von Amts wegen unter Berücksichtigung der bestehenden Verhältnisse (Art und Umfang der
  verschiedenen Leistungen und des hiefür erforderlichen Aufwandes sowie Interessen der Kunden) für den mit Personenkraftwagen ausgeübten gewerbsmäßigen Gelegenheitsverkehr – ausgenommen Beförderungen von
  Schülern auf Grund des § 30f des Familienlastenausgleichsgesetzes 1967, BGBl. Nr. 376 – nach Anhörung der Landeskammer der gewerblichen Wirtschaft und der Kammer für Arbeiter und Angestellte sowie in jenen
  Fällen, in denen ein Tarif nur für eine Gemeinde festgelegt werden soll, auch dieser, verbindliche Tarife festlegen.“ „Die Tarife sind durch Verordnung zu bestimmen und können für das gesamte Bundesland,
  für einzelne Verwaltungsbezirke oder für einzelne Gemeinden festgelegt werden.“
* **§ 14 Abs 1a GelverkG:** „Eine Verordnung gemäß Abs. 1 ist auf folgende Fahrten jedenfalls nicht anzuwenden: 1. Fahrten, die aufgrund einer ärztlichen Transportanweisung durchgeführt werden, wenn dafür mit den
  Versicherungsanstalten Rahmentarife vereinbart sind; 2. Fahrten, die im Zuge der Schülerbeförderung gemäß § 30f des FLAG durchgeführt werden, wenn dafür Rahmentarife vereinbart sind; 3. Fahrten, die im Auftrag
  einer Körperschaft öffentlichen Rechts, im Auftrag eines von einer Körperschaft öffentlichen Rechts beauftragten Unternehmen oder eines Verkehrsverbundes durchgeführt werden, wenn dafür Rahmentarife vereinbart
  sind; Fahrten, die im Ersatzverkehr (Schienenersatzverkehr, aber auch Ersatzverkehr für Omnibuskraftfahrlinien) durchgeführt werden; 4. Fahrten, die im Rahmen der Beförderung von Menschen mit besonderen
  Bedürfnissen durchgeführt werden, wenn dafür Fahrtkostenzuschüsse von Körperschaften öffentlichen Rechts geleistet werden; 5. Fahrten, die im Rahmen des Betriebes eines Anrufsammeltaxis gemäß § 38 Abs. 3 KFLG
  durchgeführt werden; 6. Fahrten, die über das Tarifgebiet oder die Landesgrenze hinaus erfolgen; 7. Fahrten, bei denen ausschließlich Sachen befördert werden und die beförderten Sachen ohne Zuhilfenahme
  technischer Hilfsmittel getragen werden können (Botenfahrten); 8. Fahrten, die über eine Pauschalvereinbarung abgerechnet werden, wobei der Fahrpreis jedenfalls über dem einstündigen Zeittarif liegen muss.“
* **§ 14 Abs 1b GelverkG:** „Bei Fahrten, die im Weg eines Kommunikationsdienstes bestellt werden, darf von in einer Verordnung gemäß Abs. 1 festgelegten verbindlichen Tarifen abgewichen werden, wenn eine
  Vereinbarung über den Fahrpreis sowie Abfahrts- und Zielort getroffen wird. Es dürfen jedoch in der Verordnung für Fahrten, die im Weg eines Kommunikationsdienstes bestellt werden, anstelle verbindlicher Tarife
  sowohl Mindest- als auch Höchstentgelte (Preisband) einschließlich von Zuschlägen gem. Abs. 4 festgelegt werden; werden in der Verordnung Mindestentgelte nicht festgelegt, so beträgt das Mindestentgelt jedenfalls
  die Summe aus Grundentgelt und für die jeweilige Beförderung vorgesehenen Zuschlägen gemäß Abs. 4. Der Fahrpreis ist unter Beachtung der vorstehenden Bestimmungen bereits bei der Bestellung zu vereinbaren und darf
  im Nachhinein nicht überschritten werden. […] Wurde eine Vereinbarung über den Fahrpreis getroffen, muss kein Fahrpreisanzeiger verwendet werden.“
* **§ 14 Abs 1c GelverkG:** „Bei Fahrten, die im Weg eines Kommunikationsdienstes bestellt werden, darf bei der Bestellung auch angeboten werden, die Fahrt zu einem herabgesetzten Fahrpreis mit anderen Fahrgästen
  zu teilen, die gegebenenfalls an verschiedenen Stellen aufgenommen und/oder abgesetzt werden. In diesem Fall ist 1. die aufgrund der Aufnahme weiterer Fahrgäste voraussichtliche verlängerte Fahrtdauer sowie
  2. das Ausmaß der Herabsetzung des Fahrpreises im Vorhinein bekanntzugeben. Wurde eine Verordnung gem. Abs. 1 erlassen, darf der Fahrpreis für jeden Fahrgast keinesfalls in der Verordnung festgelegte
  Mindestentgelte unterschreiten.“
* **§ 14 Abs 3 Satz 1 und 2 GelverkG:** „Auf Anregung des Fachverbandes der Autobusunternehmen oder von Amts wegen kann der Bundesminister für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und
  Technologie für das mit Omnibussen ausgeübte Mietwagen-Gewerbe – ausgenommen Beförderungen von Schülern auf Grund des § 30f des Familienlastenausgleichsgesetzes 1967 – nach Anhörung der Wirtschaftskammer
  Österreich und der Bundesarbeitskammer verbindliche Tarife festlegen. Diese müssen Höchst- und Mindesttarife sein, wobei die Mindesttarife nicht mehr als 25% unter den Höchsttarifen liegen dürfen.“
* **§ 14 Abs 4 GelverkG:** „Die Tarife gemäß Abs. 1 bis 3 haben alle zur Bestimmung des Beförderungsentgeltes notwendigen Angaben sowie erlaubte Zuschläge zu enthalten und einen angemessenen Gewinn zu
  berücksichtigen. […] Bei Fahrten, die einer Verordnung gemäß Abs. 1 unterliegen, sind Preisnachlässe oder geldwerte Begünstigungen aller Art unzulässig; als Preisnachlässe gelten insbesondere auch
  Sonderpreise, die wegen der Zugehörigkeit zu bestimmten Verbraucherkreisen, Berufen, Vereinen oder Gesellschaften eingeräumt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GelVerkG 1996 §14" --gericht Vwgh --text` (0 Treffer) und `ris.py judikatur "GelverkG §14" --gericht Vwgh --text` (17 Treffer, die ersten zehn gelesen: Entscheidungen der Jahre 1995 und 1996 zu § 14 Abs 1
Z 6 in der damaligen Fassung, also zur Betriebsordnung, nicht zu den Tarifen). Keine Rechtsprechung zur geltenden Fassung des § 14 Abs 1a bis 4. Zu Abs 1 (Verordnungsermächtigung, frühere Fassung) hat der OGH Bedenken gegen die Verfassungsmäßigkeit geäußert
(Review 9. 12. 2026, `ris.py judikatur "GelverkG §14" --gericht Justiz --text`, 2 Treffer): **OGH RS0113440** (4 Ob 57/00m): „Bedenken gegen die Verfassungsmäßigkeit der Verordnungsermächtigung in § 14 Abs 1 GelVerkG wegen
Verstoßes gegen den Grundsatz der Erwerbsausübungsfreiheit.“ und **RS0115199** (4 Ob 86/01b): „Der Oberste Gerichtshof hat gegen die Verfassungsmäßigkeit des § 14 Abs 1 GelVerkG 1996 bedenken.“ Beide sagen nichts zu Abs 1b oder
zum Preisnachlassverbot des Abs 4; das Modell übernimmt daraus nichts.

## Tarifverordnung

Die verbindlichen Tarife für das Taxi legt nach Abs 1 die Landeshauptfrau oder der Landeshauptmann durch Verordnung fest (die Bundesministerin oder der Bundesminister nur beim Flughafenverkehr, Abs 2). Eine Tarifverordnung eines
Landes konnte im RIS nicht gelesen werden: Die Titelsuche im Wiener Landesrecht (`ris.py gesetz "Tarife" --land Wien`, ebenso mit Taxitarif und Fahrpreise) fand kein Gesetz; mit Personenbeförderungsgewerbe und Taxi fand sie nur die Wiener Landesbetriebsordnung
(siehe `GelverkG.Betriebsordnung`), keine Tarifverordnung. Die genehmigten Tarife sind nach Abs 5 im Amtsblatt der Landesregierung kundzumachen. **Es gibt deshalb in diesem Modul keine Tabelle mit Beträgen:** Grundentgelt, Kilometer-
und Zeittarife sind Parameter. Die Zahlen der Beispiele sind erfunden.

## Annahmen (Lesart)

* **Abs 1b und Abs 4:** Ob das Preisnachlassverbot des Abs 4 Satz 4 („Bei Fahrten, die einer Verordnung gemäß Abs. 1 unterliegen, sind Preisnachlässe oder geldwerte Begünstigungen aller Art unzulässig“) für eine Fahrt gilt, deren
  Fahrpreis nach Abs 1b vereinbart wurde, sagt der Wortlaut nicht: Einerseits darf nach Abs 1b Satz 1 vom verbindlichen Tarif abgewichen werden, andererseits kann die Verordnung nach Abs 1b Satz 2 anstelle der Tarife ein Preisband festlegen,
  und auch diese Fahrten unterliegen dann einer Verordnung nach Abs 1. Das Modell entscheidet das **nicht** (`Preisnachlass.nichtEntschiedenAbs1b`); bei ausgenommenen Fahrten (Abs 1a: „jedenfalls nicht anzuwenden“) ist die Verordnung nicht anzuwenden und
  Abs 4 Satz 4 greift nicht (`durchAbs4NichtVerboten`). Offene Rechtsfrage (Review, siehe Issue-Kandidat).
* **Preisband und Mindestentgelt:** Das Mindestentgelt ohne ausdrückliche Festlegung ist die Summe aus Grundentgelt und den für die Beförderung vorgesehenen Zuschlägen (Abs 1b Satz 2). Ob ein ausdrücklich festgelegtes Mindestentgelt die
  Zuschläge enthält, ist nach dem Wortlaut („einschließlich von Zuschlägen“) so; das Modell vergleicht den Fahrpreis mit dem festgelegten Betrag. Der Satz vom Mindestentgelt steht im Wortlaut im Satz über das
  Preisband („werden in der Verordnung Mindestentgelte nicht festgelegt, so beträgt das Mindestentgelt jedenfalls …“); das Modell wendet ihn auch an, wenn die Verordnung gar kein Preisband festlegt (Fragen und Fall setzen das voraus): **Lesart**, nicht entschieden.
* **Abs 1a Z 8:** „über dem einstündigen Zeittarif“ heißt: strikt größer; eine Pauschale in Höhe des Zeittarifs genügt nicht.
* **Abs 1c:** Die Untergrenze gilt nur, wenn die Verordnung Mindestentgelte festlegt; das Mindestentgelt des Abs 1b Satz 2 (Grundentgelt plus Zuschläge) gilt nach dem Wortlaut nur für die Fahrten des Abs 1b.

## Befunde

* **Acht Ausnahmen, eine zahlenmäßige (`pauschale_muss_ueber_zeittarif_liegen`):** Von den Ausnahmen des Abs 1a hängt nur die Pauschalfahrt an einer Zahl: Sie ist nur ausgenommen, wenn der Fahrpreis strikt über dem einstündigen Zeittarif liegt.
* **Preisband (`ohne_mindestentgelt_gilt_grundentgelt_plus_zuschlaege`, Definitionssatz, ausgewiesen):** Setzt die Verordnung kein Mindestentgelt fest, darf ein über einen Kommunikationsdienst bestellter Fahrpreis nie unter Grundentgelt plus
  Zuschlägen liegen (Lesart zum Wortlaut, siehe oben).
* **Preisnachlass (`preisnachlass_beispiele`):** Bei ausgenommenen Fahrten (Abs 1a) ist das Preisnachlassverbot nicht anzuwenden, bei gebundenen Fahrten gilt es; bei vereinbartem Fahrpreis nach Abs 1b entscheidet das Modell nicht.
* **Geteilte Fahrt (`geteilte_fahrt_beispiele`):** Auch beim herabgesetzten Fahrpreis für eine geteilte Fahrt darf der Preis je Fahrgast ein in der Verordnung festgelegtes Mindestentgelt nicht unterschreiten.
* **Mindesttarif des Omnibus-Mietwagens (`mindesttarif_gdw_hoechstens_25_prozent_unter_hoechsttarif`):** Der Mindesttarif darf nicht mehr als 25 Prozent unter dem Höchsttarif liegen; das ist genau `75 · Höchsttarif ≤ 100 · Mindesttarif` und gilt mit Mindesttarif nicht über Höchsttarif.

## Nicht modelliert

* Die Tarifverordnung selbst (Grundentgelt, Kilometer- und Wartezeittarife, Zuschläge, Tarifgebiete), das Verfahren (Anhörung der Kammern, Anregung der Gemeinde, Kundmachung, Abs 5), die Zuständigkeit der Gemeinde im eigenen Wirkungsbereich (Abs 6),
  der Flughafenverkehr zwischen Bundesländern (Abs 2).
* Schriftliche oder elektronische Bestätigung des Fahrpreises (Verordnung des Landeshauptmannes), die Einzelheiten der Rahmentarife und Fahrtkostenzuschüsse in Abs 1a Z 1 bis 4, der Verfall unzulässiger Entgelte (§ 15 Abs 3: siehe `GelverkG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GelverkG.Tarif

/-! ## Wann gilt ein verbindlicher Tarif (Abs 1, 1a, 1b)? -/

/-- Die Merkmale einer Fahrt für die Tarifbindung. Beträge in Cent. -/
structure Fahrt where
  /-- Abs 1a Z 1: Fahrt aufgrund einer ärztlichen Transportanweisung mit vereinbartem Rahmentarif. -/
  aerztlicheTransportanweisungMitRahmentarif : Bool
  /-- Abs 1a Z 2: Schülerbeförderung nach § 30f FLAG mit vereinbartem Rahmentarif. -/
  schuelerbefoerderungMitRahmentarif : Bool
  /-- Abs 1a Z 3 Satz 1: Fahrt im Auftrag einer Körperschaft öffentlichen Rechts, eines von ihr beauftragten Unternehmens oder eines Verkehrsverbundes mit vereinbartem Rahmentarif. -/
  oeffentlicherAuftragMitRahmentarif : Bool
  /-- Abs 1a Z 3 Satz 2: Fahrt im Ersatzverkehr (Schienenersatzverkehr, Ersatzverkehr für Omnibuskraftfahrlinien). -/
  ersatzverkehr : Bool
  /-- Abs 1a Z 4: Beförderung von Menschen mit besonderen Bedürfnissen mit Fahrtkostenzuschüssen einer Körperschaft öffentlichen Rechts. -/
  besondereBeduerfnisseMitZuschuss : Bool
  /-- Abs 1a Z 5: Fahrt im Rahmen des Betriebes eines Anrufsammeltaxis nach § 38 Abs 3 KflG. -/
  anrufsammeltaxi : Bool
  /-- Abs 1a Z 6: Fahrt über das Tarifgebiet oder die Landesgrenze hinaus. -/
  ueberTarifgebietOderLandesgrenze : Bool
  /-- Abs 1a Z 7: Botenfahrt: ausschließlich Sachen, die ohne technische Hilfsmittel getragen werden können. -/
  botenfahrt : Bool
  /-- Abs 1a Z 8: vereinbarte Pauschale in Cent (`none`: keine Pauschalvereinbarung). -/
  pauschale : Option Nat
  /-- Der einstündige Zeittarif der Verordnung in Cent (für Abs 1a Z 8). -/
  einstuendigerZeittarif : Nat
  /-- Abs 1b: Die Fahrt wird im Weg eines Kommunikationsdienstes bestellt. -/
  perKommunikationsdienst : Bool
  /-- Abs 1b: Fahrpreis sowie Abfahrts- und Zielort sind bei der Bestellung vereinbart. -/
  fahrpreisUndOrteVereinbart : Bool
  deriving DecidableEq, Repr

/-- Eine gewöhnliche Fahrt ohne besondere Merkmale; Ausgangspunkt für Beispiele (Zeittarif 3 000 Cent). -/
def Fahrt.gewoehnlich : Fahrt where
  aerztlicheTransportanweisungMitRahmentarif := false
  schuelerbefoerderungMitRahmentarif := false
  oeffentlicherAuftragMitRahmentarif := false
  ersatzverkehr := false
  besondereBeduerfnisseMitZuschuss := false
  anrufsammeltaxi := false
  ueberTarifgebietOderLandesgrenze := false
  botenfahrt := false
  pauschale := none
  einstuendigerZeittarif := 3000
  perKommunikationsdienst := false
  fahrpreisUndOrteVereinbart := false

/-- § 14 Abs 1a Z 8 GelverkG: Eine Pauschalfahrt ist nur dann vom Tarif ausgenommen, wenn der Pauschalpreis strikt über dem einstündigen Zeittarif liegt. -/
def Fahrt.pauschaleAusgenommen (f : Fahrt) : Bool :=
  match f.pauschale with
  | none => false
  | some p => decide (f.einstuendigerZeittarif < p)

/-- Ist die Fahrt nach einer der Ausnahmen des Abs 1a vom Tarif ausgenommen? -/
def Fahrt.ausgenommen (f : Fahrt) : Bool :=
  f.aerztlicheTransportanweisungMitRahmentarif || f.schuelerbefoerderungMitRahmentarif || f.oeffentlicherAuftragMitRahmentarif ||
  f.ersatzverkehr || f.besondereBeduerfnisseMitZuschuss || f.anrufsammeltaxi || f.ueberTarifgebietOderLandesgrenze || f.botenfahrt ||
  f.pauschaleAusgenommen

/-- Die Tarifbindung einer Fahrt. -/
inductive Tarifbindung where
  /-- Die Verordnung nach Abs 1 ist auf die Fahrt „jedenfalls nicht anzuwenden“ (Abs 1a). -/
  | ausgenommenNachAbs1a
  /-- Der verbindliche Tarif gilt. -/
  | verbindlicherTarif
  /-- Bestellung über einen Kommunikationsdienst mit Vereinbarung von Fahrpreis und Orten: Abweichung vom verbindlichen Tarif erlaubt (Abs 1b Satz 1). -/
  | abweichungNachAbs1bMoeglich
  deriving DecidableEq, Repr

/-- § 14 Abs 1, 1a, 1b GelverkG (nur für Fahrten, für die es eine Tarifverordnung gibt): Zuerst die Ausnahmen des Abs 1a, dann die Abweichung nach Abs 1b, sonst gilt der Tarif. -/
def tarifbindung (f : Fahrt) : Tarifbindung :=
  if f.ausgenommen then .ausgenommenNachAbs1a
  else if f.perKommunikationsdienst && f.fahrpreisUndOrteVereinbart then .abweichungNachAbs1bMoeglich
  else .verbindlicherTarif

/-- Befund: Eine Pauschale in Höhe des einstündigen Zeittarifs genügt für die Ausnahme nicht, einen Cent mehr genügt. -/
theorem pauschale_muss_ueber_zeittarif_liegen :
    tarifbindung { Fahrt.gewoehnlich with pauschale := some 3000 } = .verbindlicherTarif ∧
    tarifbindung { Fahrt.gewoehnlich with pauschale := some 3001 } = .ausgenommenNachAbs1a ∧
    tarifbindung { Fahrt.gewoehnlich with pauschale := some 2000 } = .verbindlicherTarif := by
  decide

/-- Beispiele zu allen drei Ausgängen: Fahrt über die Landesgrenze (ausgenommen), über eine App mit vereinbartem Preis (Abweichung erlaubt), gewöhnliche Fahrt vom Standplatz (Tarif). -/
theorem tarifbindung_beispiele :
    tarifbindung { Fahrt.gewoehnlich with ueberTarifgebietOderLandesgrenze := true } = .ausgenommenNachAbs1a ∧
    tarifbindung { Fahrt.gewoehnlich with perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := true } = .abweichungNachAbs1bMoeglich ∧
    tarifbindung { Fahrt.gewoehnlich with perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := false } = .verbindlicherTarif ∧
    tarifbindung Fahrt.gewoehnlich = .verbindlicherTarif ∧
    tarifbindung { Fahrt.gewoehnlich with botenfahrt := true, perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := true } = .ausgenommenNachAbs1a := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `tarifbindung`.) Befund: Jede Ausnahme nach Abs 1a geht der Abweichung nach Abs 1b vor: Ist die Fahrt ausgenommen, ist sie es auch bei einer Bestellung über einen Kommunikationsdienst. -/
theorem ausnahme_geht_vor (f : Fahrt) (h : f.ausgenommen = true) : tarifbindung f = .ausgenommenNachAbs1a := by
  simp [tarifbindung, h]

/-- § 14 Abs 4 Satz 4 GelverkG: Bei Fahrten, die einer Verordnung nach Abs 1 unterliegen, sind Preisnachlässe unzulässig (Abs 1b: siehe Dateikopf). -/
inductive Preisnachlass where
  /-- Preisnachlässe und geldwerte Begünstigungen aller Art sind unzulässig. -/
  | unzulaessig
  /-- Abs 4 Satz 4 verbietet sie nicht: Die Fahrt ist nach Abs 1a ausgenommen, die Verordnung gilt für sie „jedenfalls nicht“. -/
  | durchAbs4NichtVerboten
  /-- Der Fahrpreis wurde nach Abs 1b vereinbart: Ob Abs 4 Satz 4 daneben gilt, sagt der Wortlaut nicht (offen, Issue-Kandidat). -/
  | nichtEntschiedenAbs1b
  deriving DecidableEq, Repr

/-- § 14 Abs 4 Satz 4 GelverkG. -/
def preisnachlass : Tarifbindung → Preisnachlass
  | .verbindlicherTarif => .unzulaessig
  | .ausgenommenNachAbs1a => .durchAbs4NichtVerboten
  | .abweichungNachAbs1bMoeglich => .nichtEntschiedenAbs1b

/-- Beispiel: Ein Mitgliederrabatt im Taxi ist bei tarifgebundenen Fahrten unzulässig, bei einer Fahrt über die Landesgrenze nach Abs 4 nicht verboten; bei einer über einen Kommunikationsdienst mit vereinbartem Fahrpreis
bestellten Fahrt entscheidet das Modell nicht. -/
theorem preisnachlass_beispiele :
    preisnachlass (tarifbindung Fahrt.gewoehnlich) = .unzulaessig ∧
    preisnachlass (tarifbindung { Fahrt.gewoehnlich with ueberTarifgebietOderLandesgrenze := true }) = .durchAbs4NichtVerboten ∧
    preisnachlass (tarifbindung { Fahrt.gewoehnlich with perKommunikationsdienst := true, fahrpreisUndOrteVereinbart := true }) = .nichtEntschiedenAbs1b := by
  decide

/-! ## Preisband und Fahrpreis bei Bestellung über einen Kommunikationsdienst (Abs 1b, 1c) -/

/-- Ein Preisband der Verordnung (Abs 1b Satz 2); Beträge in Cent. -/
structure Preisband where
  /-- Grundentgelt. -/
  grundentgelt : Nat
  /-- Die für die Beförderung vorgesehenen Zuschläge nach Abs 4. -/
  zuschlaege : Nat
  /-- In der Verordnung festgelegtes Mindestentgelt (`none`: nicht festgelegt). -/
  mindestentgelt : Option Nat
  /-- In der Verordnung festgelegtes Höchstentgelt (`none`: nicht festgelegt). -/
  hoechstentgelt : Option Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 1b Satz 2 GelverkG: Das Mindestentgelt; ohne Festlegung die Summe aus Grundentgelt und Zuschlägen. -/
def Preisband.untergrenze (b : Preisband) : Nat :=
  match b.mindestentgelt with
  | some m => m
  | none => b.grundentgelt + b.zuschlaege

/-- Ergebnis der Prüfung eines vereinbarten Fahrpreises. -/
inductive Preispruefung where
  /-- Der Fahrpreis liegt im Preisband. -/
  | zulaessig
  /-- Der Fahrpreis unterschreitet das Mindestentgelt. -/
  | unterMindestentgelt
  /-- Der Fahrpreis überschreitet das Höchstentgelt. -/
  | ueberHoechstentgelt
  deriving DecidableEq, Repr

/-- § 14 Abs 1b GelverkG: Ein bei der Bestellung vereinbarter Fahrpreis (Cent) im Preisband der Verordnung. -/
def Preisband.pruefe (b : Preisband) (fahrpreis : Nat) : Preispruefung :=
  if fahrpreis < b.untergrenze then .unterMindestentgelt
  else match b.hoechstentgelt with
    | some h => if h < fahrpreis then .ueberHoechstentgelt else .zulaessig
    | none => .zulaessig

/-- (Definitionssatz, ausgewiesen: entfaltet `Preisband.pruefe` und `Preisband.untergrenze`.) Befund: Ohne festgelegtes Mindestentgelt ist ein zulässiger Fahrpreis nie niedriger als Grundentgelt plus Zuschläge (Lesart zu Abs 1b Satz 2, siehe Dateikopf). -/
theorem ohne_mindestentgelt_gilt_grundentgelt_plus_zuschlaege (b : Preisband) (h : b.mindestentgelt = none) (p : Nat)
    (hz : b.pruefe p = .zulaessig) : b.grundentgelt + b.zuschlaege ≤ p := by
  unfold Preisband.pruefe Preisband.untergrenze at hz
  simp only [h] at hz
  by_cases hp : p < b.grundentgelt + b.zuschlaege
  · simp [hp] at hz
  · omega

/-- § 14 Abs 1b Satz 3 GelverkG: Der bei der Bestellung vereinbarte Fahrpreis darf im Nachhinein nicht überschritten werden. -/
def nachtraeglichZulaessig (vereinbart abgerechnet : Nat) : Bool := decide (abgerechnet ≤ vereinbart)

/-- § 14 Abs 1b Satz 5 und Abs 1c Satz 5 GelverkG: Bei vereinbartem Fahrpreis muss kein Fahrpreisanzeiger verwendet werden. -/
def fahrpreisanzeigerEntfaelltBeiVereinbarung (fahrpreisVereinbart : Bool) : Bool := fahrpreisVereinbart

/-- § 14 Abs 1c Satz 3 GelverkG: Bei einer geteilten Fahrt darf der Fahrpreis je Fahrgast ein in der Verordnung festgelegtes Mindestentgelt nicht unterschreiten (`none`: die Verordnung legt keines fest). -/
def geteilteFahrtZulaessig (mindestentgeltDerVerordnung : Option Nat) (preisJeFahrgast : Nat) : Bool :=
  match mindestentgeltDerVerordnung with
  | none => true
  | some m => decide (m ≤ preisJeFahrgast)

/-- Befund: Beispiele zum Preisband. Mit Grundentgelt 400 und Zuschlägen 150 Cent ist 550 die Untergrenze, ein Höchstentgelt von 1 500 begrenzt nach oben; die Nachforderung über den vereinbarten Preis ist unzulässig. -/
theorem preisband_beispiele :
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := some 1500 } : Preisband).pruefe 549 = .unterMindestentgelt ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := some 1500 } : Preisband).pruefe 550 = .zulaessig ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := none, hoechstentgelt := some 1500 } : Preisband).pruefe 1501 = .ueberHoechstentgelt ∧
    ({ grundentgelt := 400, zuschlaege := 150, mindestentgelt := some 800, hoechstentgelt := none } : Preisband).pruefe 700 = .unterMindestentgelt ∧
    nachtraeglichZulaessig 1200 1200 = true ∧ nachtraeglichZulaessig 1200 1201 = false := by
  decide

/-- Befund: Die geteilte Fahrt: Mit einem festgelegten Mindestentgelt von 600 Cent darf auch der herabgesetzte Preis je Fahrgast nicht darunter liegen. -/
theorem geteilte_fahrt_beispiele :
    geteilteFahrtZulaessig (some 600) 599 = false ∧ geteilteFahrtZulaessig (some 600) 600 = true ∧ geteilteFahrtZulaessig none 100 = true := by
  decide

/-! ## Tarife für das Mietwagen-Gewerbe mit Omnibussen (Abs 3) -/

/-- § 14 Abs 3 Satz 2 GelverkG: Höchst- und Mindesttarif; der Mindesttarif darf nicht mehr als 25 Prozent unter dem Höchsttarif liegen (und nicht über ihm). Beträge in Cent. -/
def mindesttarifZulaessig (hoechsttarif mindesttarif : Nat) : Bool :=
  decide (mindesttarif ≤ hoechsttarif) && decide (75 * hoechsttarif ≤ 100 * mindesttarif)

/-- Befund: Der Mindesttarif ist zulässig genau dann, wenn er nicht über dem Höchsttarif liegt und der Abstand höchstens ein Viertel des Höchsttarifs beträgt. -/
theorem mindesttarif_gdw_hoechstens_25_prozent_unter_hoechsttarif (h m : Nat) :
    mindesttarifZulaessig h m = true ↔ (m ≤ h ∧ 100 * (h - m) ≤ 25 * h) := by
  unfold mindesttarifZulaessig
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiele: Höchsttarif 10 000 Cent: 7 500 ist der niedrigste zulässige Mindesttarif. -/
theorem mindesttarif_beispiele :
    mindesttarifZulaessig 10000 7500 = true ∧ mindesttarifZulaessig 10000 7499 = false ∧
    mindesttarifZulaessig 10000 10000 = true ∧ mindesttarifZulaessig 10000 10001 = false := by
  decide

end AustrianLawLean.GelverkG.Tarif
