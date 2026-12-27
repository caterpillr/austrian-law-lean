import AustrianLawLean.AZG.Fahrzeuge13
import AustrianLawLean.AZG.LenkerArbeitszeit13b
import AustrianLawLean.DHG.Haftung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Einsatzzeit, Kontrollgerät, Aufzeichnungen und Haftung (§§ 15f bis 17c AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 15f (`NOR40090339`),
§ 16 (`NOR40114805`), § 17 (`NOR40243254`), § 17a (`NOR40243243`), § 17b (`NOR40269386`), § 17c (`NOR40192202`).

In Kraft: § 15f ab 1. Jänner 2008, § 16 ab 31. Dezember 2009, §§ 17 und 17a ab 1. Juni 2022, § 17b ab 31. Mai 2025, § 17c ab
1. Juli 2017.

Gerechnet wird die geltende Fassung. Die Pflicht zum Mitführen der Lenkprotokolle ist vor dem 1. Juni 2022 nicht gerechnet (`none`);
bis 30. Dezember 2024 waren es 28 Tage (§ 34 Abs 38). Die übrigen Funktionen haben kein Datum der Rechtslage und rechnen auch für frühere
Tage die geltende Fassung; ob sie am Tag des Sachverhalts galt, muss der Aufrufer prüfen.

Zitate:
* **§ 15f AZG:**
  * § 15f Satz 1: „Bei Schadenersatz- und Regressansprüchen zwischen Arbeitgebern und Lenkern gelten als Grund für die Minderung oder den gänzlichen Ausschluss von Ersatz- oder Regressansprüchen im Sinne des § 2 Abs. 2 Z 4 und 5 des Dienstnehmerhaftpflichtgesetzes, BGBl. Nr. 80/1965,“
  * § 15f Z 1: „das Vorliegen einer Entgeltvereinbarung im Sinne des § 15c,“
  * § 15f Z 2: „ein Verstoß des Arbeitgebers gegen die Informationspflicht gemäß § 17c Abs. 1, oder“
  * § 15f Z 3: „ein Verstoß gegen die in § 28 Abs. 3 Z 1 bis 5, 7 und 8, oder des Abs. 4 Z 1 bis 3 genannten Bestimmungen,“
  * § 15f Schlussteil: „es sei denn, dass diese Verstöße auf den Eintritt des Schadens oder die Schadenshöhe keinen Einfluss haben konnten.“
* **§ 16 AZG:**
  * § 16 Abs 1 Satz 1: „Die Einsatzzeit von Lenkern umfasst die zwischen zwei Ruhezeiten anfallende Arbeitszeit und die Arbeitszeitunterbrechungen.“
  * § 16 Abs 1 Satz 2: „Bei Teilung der täglichen Ruhezeit oder bei Unterbrechung der täglichen Ruhezeit bei kombinierter Beförderung beginnt eine neue Einsatzzeit nach Ablauf der gesamten Ruhezeit, bei Teilung der täglichen Ruhezeit im regionalen Kraftfahrlinienverkehr nach Ablauf des mindestens achtstündigen Teiles der Ruhezeit.“
  * § 16 Abs 2: „Die Einsatzzeit darf zwölf Stunden nicht überschreiten, soweit im folgenden nicht anderes bestimmt wird.“
  * § 16 Abs 3 Satz 1: „Für Lenker von Kraftfahrzeugen, die“
  * § 16 Abs 3 Z 1: „zur Güterbeförderung dienen und deren zulässiges Gesamtgewicht, einschließlich Anhänger oder Sattelanhänger, 3,5 Tonnen übersteigt oder“
  * § 16 Abs 3 Z 2: „zur Personenbeförderung dienen und die nach ihrer Bauart und Ausstattung geeignet und dazu bestimmt sind, mehr als neun Personen einschließlich des Fahrers zu befördern,“
  * § 16 Abs 3 Schlussteil: „kann der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung eine Verlängerung der Einsatzzeit soweit zulassen, daß die vorgeschriebene tägliche Ruhezeit eingehalten wird.“
  * § 16 Abs 4: „Für Lenker der übrigen Kraftfahrzeuge kann der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, eine Verlängerung der Einsatzzeit bis auf 14 Stunden zulassen.“
  * § 16 Abs 5: „Abs. 2 bis 4 gelten nicht für Lenker, für die auf Grund der arbeitsvertraglichen Pflichten nicht das Lenken eines Kraftfahrzeuges im Vordergrund steht.“
* **§ 17 AZG:**
  * § 17 Abs 1: „Ist ein Fahrzeug, das im regionalen Kraftfahrlinienverkehr eingesetzt wird, mit einem analogen oder digitalen Kontrollgerät ausgestattet, kommen die für VO-Fahrzeuge geltenden Vorschriften für die Verwendung des Kontrollgerätes, der Schaublätter, der Ausdrucke oder der Fahrerkarte nach Maßgabe des Art. 6 Abs. 5 der Verordnung (EG) Nr. 561/2006, der Art. 26 bis 29 sowie 32 bis 37 der Verordnung (EU) Nr. 165/2014 sowie des § 17a zur Anwendung.“
  * § 17 Abs 2: „Für alle übrigen sonstigen Kraftfahrzeuge im Sinne des § 13 Abs. 1 Z 3, die mit einem analogen oder digitalen Kontrollgerät ausgerüstet sind, gelten für die Verwendung des Kontrollgerätes, der Schaublätter, der Ausdrucke oder der Fahrerkarte die im Abs. 1 genannten Vorschriften nur, soweit nicht anstelle der Verwendung des Kontrollgerätes ein Lenkprotokoll geführt wird.“
  * § 17 Abs 3 Satz 1: „Ist das Kraftfahrzeug“
  * § 17 Abs 3 Z 1: „weder mit einem analogen noch einem digitalen Kontrollgerät ausgerüstet, oder“
  * § 17 Abs 3 Z 2: „wird auf die Verwendung des Kontrollgerätes gemäß Abs. 2 verzichtet,“
  * § 17 Abs 3 Schlussteil: „haben die Lenkerinnen und Lenker ein Lenkprotokoll nach den Vorschriften der Abs. 4 bis 6 zu führen.“
  * § 17 Abs 4 Satz 1: „In den Fällen des Abs. 3 haben Lenkerinnen und Lenker während des Dienstes das aktuelle Lenkprotokoll sowie die Lenkprotokolle der letzten 56 Tage mit sich zu führen.“
  * § 17 Abs 4 Satz 2: „Diese Lenkprotokolle sind den Kontrollorganen über deren Verlangen vorzuweisen.“
  * § 17 Abs 5 Satz 1: „Den Arbeitgeberinnen und Arbeitgebern obliegen die Ausgabe der Lenkprotokolle sowie die Führung eines Verzeichnisses über die als Lenkerinnen und Lenker eingesetzten Arbeitnehmerinnen und Arbeitnehmer.“
  * § 17 Abs 5 Satz 2: „Die Lenkprotokolle und das Verzeichnis können auch elektronisch geführt werden, sind mindestens 24 Monate lang aufzubewahren, wobei diese Frist bei einer Durchrechnung der Arbeitszeit mit dem Ende des Durchrechnungszeitraumes beginnt, und den Kontrollorganen auf Verlangen auszuhändigen.“
  * § 17 Abs 6 Satz 1: „Nähere Bestimmungen über die Merkmale, die Form, den Inhalt und die Vorschriften über die Führung der Lenkprotokolle und des Verzeichnisses sowie deren Überprüfung durch die Arbeitgeberinnen und Arbeitgeber sind durch Verordnung zu treffen.“
  * § 17 Abs 6 Satz 2: „Ferner können durch Verordnung Ausnahmen und Erleichterungen in der Führung der Lenkprotokolle gestattet werden, wenn die Überwachung der Einhaltung der Arbeitszeitregelungen auf andere Weise hinlänglich sichergestellt ist.“
* **§ 17a AZG:**
  * § 17a Abs 1 Satz 1: „Zur Gewährleistung der ordnungsgemäßen Verwendung des digitalen Kontrollgerätes und der Fahrerkarte hat der Arbeitgeber in der Arbeitszeit den Lenker ausreichend und nachweislich in der Handhabung zu unterweisen oder die ausreichende Unterweisung nachweislich sicher zu stellen sowie alle sonst dafür notwendigen Maßnahmen zu treffen, insbesondere eine Bedienungsanleitung sowie genügend geeignetes Papier für den Drucker zur Verfügung zu stellen.“
  * § 17a Abs 1 Satz 2: „Die Arbeitgeberin bzw. der Arbeitgeber hat weiters dafür Sorge zu tragen, dass die Lenkerin bzw. der Lenker all ihren bzw. seinen Verpflichtungen bezüglich des digitalen Kontrollgerätes nach der Verordnung (EU) Nr. 165/2014, insbesondere hinsichtlich der manuellen Eingabe gemäß Art. 34 Abs. 3 und der Mitführverpflichtungen gemäß Art. 36 nachkommt.“
  * § 17a Abs 2 Satz 1: „Ist ein Fahrzeug mit einem digitalen Kontrollgerät ausgerüstet, so hat der Arbeitgeber dafür Sorge zu tragen, dass alle relevanten Daten aus dem digitalen Kontrollgerät und von der Fahrerkarte eines Lenkers lückenlos elektronisch herunter geladen und auf einen externen Datenträger übertragen werden und von allen übertragenen Daten unverzüglich Sicherungskopien erstellt werden, die auf einem gesonderten Datenträger aufzubewahren sind.“
  * § 17a Abs 2 Satz 2: „Die herunter geladenen Daten müssen gemäß Art. 2 Abs. 2 lit. n der Verordnung (EU) Nr. 165/2014 mit einer digitalen Signatur versehen sein.“
  * § 17a Abs 2 Satz 3: „Sind die Fahrerkarte oder das digitale Kontrollgerät beschädigt oder weisen sie Fehlfunktionen auf, hat der Arbeitgeber alle zumutbaren Maßnahmen zu treffen, um die Daten in elektronischer Form zu erhalten.“
  * § 17a Abs 2 Satz 4: „Ist dies nicht möglich, hat er zumindest einen Ausdruck vom Kontrollgerät vorzunehmen.“
  * § 17a Abs 3 Satz 1: „Das Herunterladen, Übertragen und Sichern der Daten hat zu erfolgen:“
  * § 17a Abs 3 Z 1 Satz 1: „bei den Daten aus dem digitalen Kontrollgerät:“
  * § 17a Abs 3 Z 1 lit a: „spätestens drei Monate nach dem letzten Herunterladen,“
  * § 17a Abs 3 Z 1 lit b: „im Falle eines Wechsels des Zulassungsbesitzers unmittelbar vor der Abmeldung des Fahrzeuges gemäß § 43 KFG,“
  * § 17a Abs 3 Z 1 lit c: „im Falle einer Aufhebung der Zulassung des Fahrzeugs gemäß § 44 KFG unmittelbar nachdem davon Kenntnis erlangt wird,“
  * § 17a Abs 3 Z 1 lit d: „unmittelbar vor oder nach einer Überlassung des Fahrzeugs, wenn diese aufgrund der Vermietung des Fahrzeugs oder einem vergleichbaren Rechtsgeschäft erfolgt,“
  * § 17a Abs 3 Z 1 lit e: „unmittelbar vor einem Austausch des Kontrollgeräts,“
  * § 17a Abs 3 Z 1 lit f: „im Falle eines Defekts einer Fahrerkarte, sobald davon Kenntnis erlangt wird;“
  * § 17a Abs 3 Z 2 Satz 1: „bei den Daten von der Fahrerkarte eines Lenkers:“
  * § 17a Abs 3 Z 2 lit a: „spätestens alle 28 Tage,“
  * § 17a Abs 3 Z 2 lit b: „unmittelbar vor Beginn und Ende eines Beschäftigungsverhältnisses,“
  * § 17a Abs 3 Z 2 lit c: „unmittelbar vor Ablauf der Gültigkeit der Fahrerkarte.“
  * § 17a Abs 4 Satz 1: „Der Arbeitgeber hat dafür zu sorgen, dass die vollständige, geordnete, inhaltsgleiche und authentische Wiedergabe der Daten gemäß Abs. 2 jederzeit gewährleistet ist.“
  * § 17a Abs 4 Satz 2: „Er hat dem Arbeitsinspektorat diese Daten auf seine Kosten in elektronischer Form und einschließlich jener Hilfsmittel zur Verfügung zu stellen, die notwendig sind, um die Daten lesbar zu machen.“
  * § 17a Abs 4 Satz 3: „Auf Verlangen ist auch ein Ausdruck dieser Daten vorzunehmen.“
* **§ 17b AZG:**
  * § 17b Satz 1: „Der Arbeitgeber hat Aufzeichnungen über sämtliche geleisteten Arbeitsstunden von Lenkern zu führen und alle Lenkeraufzeichnungen mindestens 24 Monate lang aufzubewahren, wobei diese Frist bei einer Durchrechnung der Arbeitszeit mit dem Ende des Durchrechnungszeitraumes beginnt.“
  * § 17b Satz 2: „Diese Aufzeichnungen sind dem Arbeitsinspektorat lückenlos und geordnet nach Lenker und Datum zur Verfügung zu stellen.“
  * § 17b Satz 3: „Als Lenkeraufzeichnungen gelten neben sämtlichen herunter geladenen, übertragenen und gesicherten Daten im Sinne des § 17a Abs. 2 auch die Ausdrucke vom Kontrollgerät, Schaublätter, Arbeitszeitpläne, Lenkprotokolle sowie alle sonstigen Arbeitszeitaufzeichnungen einschließlich von Aufzeichnungen über das Verbringen der wöchentlichen Ruhezeit gemäß Art. 8 Abs. 8 der Verordnung (EG) Nr. 561/2006 in einer geeigneten Unterkunft.“
* **§ 17c AZG:**
  * § 17c Abs 1: „Der Dienstzettel gemäß § 2 Abs. 2 Arbeitsvertragsrechts-Anpassungsgesetz (AVRAG), BGBl. Nr. 459/1993, hat neben allen dort genannten Angaben auch einen Hinweis auf die für die Lenkerin/den Lenker geltenden arbeitszeitrechtlichen Vorschriften sowie auf die Möglichkeiten zur Einsichtnahme zu enthalten.“
  * § 17c Abs 2: „Der Arbeitgeber hat dem Arbeitnehmer auf Verlangen eine Kopie der Arbeitszeitaufzeichnungen auszuhändigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: ‚AZG §15f‘ 0, ‚§16‘ 3, ‚§§17 bis 17c‘ je 0; VwGH ‚AZG §16‘ 101 Treffer (10 gezeigt, gelesen
2006/08/0307 und Ra 2017/03/0006), ‚§17‘ 20 Treffer (gelesen Ro 2026/02/0011); die übrigen VwGH-Normen nicht abgefragt.

* **OGH RS0051494** (`ECLI:AT:OGH0002:1987:RS0051494`): Die Einsatzzeit ist weiter als die Arbeitszeit und umfasst auch die Pausen
  (gekürzte Wiedergabe).
* **OGH RS0051499** (`ECLI:AT:OGH0002:1987:RS0051499`): Die verlängerte Arbeitszeit innerhalb einer verlängerten Einsatzzeit ist
  Überstundenarbeit (zur alten Fassung des § 16; gekürzte Wiedergabe).
* **OGH RS0109386** (`ECLI:AT:OGH0002:1998:RS0109386`): »Gliederung der Einsatzzeiten in zwei Gruppen, nämlich in Arbeitszeit (Lenkzeit und Arbeitsbereitschaft) und in Arbeitsunterbrechung (Stehzeiten, Wartezeiten und Umkehrzeiten). Die ausdrückliche Einordnung der unbezahlten Essenszeiten im Ausmaß von eineinhalb Stunden täglich in die im übrigen bis zum Ausmaß von sechs Stunden voll bezahlte Zeit der Arbeitsunterbrechung bekräftigt die Rechtsansicht, daß die unbezahlte Essenspause in die Steh- und Wartezeit verlegt werden kann und nicht entlohnt werden muß, sodaß sich in einem solchen Fall eine um die Essenspause verringerte bezahlte Stehzeit ergeben kann.« Zur Bezahlung nach Kollektivvertrag;
  daraus folgt nicht, dass Stehzeiten nie bezahlt werden.
* **OGH RS0038089** (`ECLI:AT:OGH0002:1989:RS0038089`): »Trifft den Arbeitgeber ein Mitverschulden - hier Einsatz eines Lastkraftwagenfahrers unter Verstoß gegen §§ 14 und 15 AZG, wodurch die zum Auffahrunfall führende Übermüdung verursacht wurde - ist dieses zuerst gemäß § 1304 ABGB zu berücksichtigen und der auf den Arbeitnehmer entfallende Anteil sodann unter Beachtung der für den Arbeitnehmer zutreffenden persönlichen Kriterien des § 2 Abs 1 Satz 2 erster Halbsatz DHG entsprechend zu mäßigen (hier auf 1/8).«
* **OGH RS0027290** (`ECLI:AT:OGH0002:1965:RS0027290`): »Den Lastfuhrwerksunternehmer trifft ein überwiegendes Mitverschulden an dem vom Lastkraftwagen - Fahrer infolge Übermüdung verursachten Verkehrsunfall, wenn durch seine Anordnungen die Einhaltung der zwingenden Bestimmungen der Arbeitszeitordnung unmöglich wird. Die Einhaltung der Bestimmungen der Arbeitszeitordnung ist vom Dienstgeber zu überwachen. Die Vorschriften derselben können nicht durch ein vom Dienstgeber eingeführtes eigenes Pausensystem ersetzt werden.« Ergangen zur
  alten Arbeitszeitordnung.
* **VwGH 2006/08/0307** (2009, `ECLI:AT:VWGH:2009:2006080307.X01`, alte Gliederung): Verkürzte Ruhezeiten ohne Arbeit sind
  Unterbrechungen und zählen zur Einsatzzeit, nicht zur Arbeitszeit. Der VwGH schließt sich darin dem OGH (25. April 2001) an, dass die
  Grenze der Einsatzzeit für den Begriff der Überstunden ohne Bedeutung ist.
* **VwGH Ra 2017/03/0006** (`ECLI:AT:VWGH:2017:RA2017030006.L01`): betrifft den Fahrdienst nach der Taxi-Betriebsordnung; nicht
  gerechnet.
* **VwGH Ro 2026/02/0011** (`ECLI:AT:VWGH:2026:RO2026020011.J03`): betrifft die Einsicht nach dem Arbeitsinspektionsgesetz 1974 und nennt
  Fahrtenbücher nur nebenbei mit Verweis auf VwGH 94/02/0471; nicht gerechnet.

## Spannungen

### § 15f Z 3 verweist auf die alte Zählung des § 28
**Art:** Novelle
§ 15f Z 3 nennt Verstöße nach § 28 Abs 3 Z 1 bis 5, 7 und 8 sowie ‚des Abs. 4 Z 1 bis 3‘. In der Fassung von 2008 waren Abs 4 Z 1 bis 3
die Verstöße gegen die Lenk-, Pausen- und Ruhezeiten der VO (EG) Nr. 561/2006. Seit 2010 stehen die VO-Verstöße in Abs 5, und Abs 4
regelt nur noch zwei Erschwerungsfälle (Z 1 und 2). Der Verweis auf Abs 4 geht zum Teil ins Leere: Eine Z 3 gibt es dort nicht. Ob
§ 15f für VO-Verstöße weiter gilt und was Abs 4 heute meint, ist deshalb offen
(`AZG.EinsatzUndKontrolle16.azg_regress_vo_verstoss_offen`).

**Wortlautfragen.**
* Der Schlussteil nennt ‚diese Verstöße‘; ob er auch die Entgeltvereinbarung nach Z 1 erfasst, ist offen.
* § 17a Abs 3 Z 2 lit a ‚spätestens alle 28 Tage‘ und Z 1 lit a ‚drei Monate nach dem letzten Herunterladen‘: die Verschiebung auf den
  nächsten Werktag ist bei dieser Handlungsfrist nicht sicher; an solchen Tagen ist das Ergebnis offen.

## Befunde

* **Befund:** Die Einsatzzeit darf zwölf Stunden nicht überschreiten, mit Kollektivvertrag bei schweren Fahrzeugen bis zur nötigen
  Ruhezeit, sonst bis 14 (`azg_einsatzzeit_grenzen`).
* **Befund:** Ohne Kontrollgerät ist ein Lenkprotokoll zu führen; 56 Tage sind mitzuführen (`azg_kontrollregime`,
  `azg_mitzufuehren`).
* **Befund:** Der Arbeitgeber muss alle Arbeitsstunden aufzeichnen und die Aufzeichnungen aufbewahren (`azg_aufzeichnungen_fuehren`).

**Annahmen:** Zeiten in Minuten. ‚Keinen Einfluss haben konnten‘ ist eine Tatsachenfrage, die eingegeben wird. Ob das Lenken im Vordergrund
der Arbeit steht, ist eine Wertung des Einzelfalls, die ebenfalls eingegeben wird.

## Nicht modelliert

* @nicht-modelliert p17a/abs3/z1/satz1: Einleitung der Zeitpunkte für das Kontrollgerät.
* @nicht-modelliert p17a/abs3/z2/satz1: Einleitung der Zeitpunkte für die Fahrerkarte.
* @nicht-modelliert p17/abs6/satz1: Verordnungsermächtigung (Form der Lenkprotokolle).
* @nicht-modelliert p17/abs6/satz2: Verordnungsermächtigung (Ausnahmen).
* Die Strafen (§ 28), die Mäßigung nach § 2 DHG selbst (`DHG.Rueckgriff`) und das Mitverschulden nach § 1304 ABGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15f, 16, 17, 17a, 17b, 17c AZG, OGH RS0051494, RS0051499, RS0109386, RS0038089, RS0027290 | `azg_einsatzzeit_grenzen`, `azg_kontrollregime`, `azg_mitzufuehren`, `azg_regress_vo_verstoss_offen`

set_option autoImplicit false

namespace AustrianLawLean.AZG.EinsatzUndKontrolle16

open Grundlagen (Datum)
open Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open Grundlagen.Wertung (Wertung)
open Fahrzeuge13 (Einordnung Zweck)

/-! ## § 16: Einsatzzeit -/

/-- § 16 Abs 1 Satz 1: Arbeitszeit und Unterbrechungen zwischen zwei Ruhezeiten.
    @key p16/abs1/satz1 -/
def einsatzzeit (arbeitszeit unterbrechungen : Nat) : Nat := arbeitszeit + unterbrechungen

/-- § 16 Abs 3 Z 1 und 2: Güterbeförderung über 3,5 t (samt Anhänger) oder Personenbeförderung mit mehr als neun Plätzen.
    @key p16/abs3/satz1
    @key p16/abs3/z1
    @key p16/abs3/z2 -/
def grossesFahrzeug : Zweck → Bool
  | .gueter kg _ => decide (3500 < kg)
  | .personen p => decide (9 < p)
  | .anderes => false

inductive Ergebnis where
  | eingehalten
  | verletzt
  | offen
  /-- § 16 Abs 5: Die Grenzen gelten nicht. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

def ausZulassung : Wertung → Ergebnis
  | .ja => .eingehalten
  | .nein => .verletzt
  | .offen => .offen

/-- § 16 Abs 2 bis 5 und § 16 Abs 1 Satz 2: Hält die Einsatzzeit? `imVordergrund`: nach dem Arbeitsvertrag steht das Lenken im
    Vordergrund. Über zwölf Stunden braucht es die Zulassung durch Kollektivvertrag oder Betriebsvereinbarung, bei schweren
    Fahrzeugen so weit, dass die tägliche Ruhezeit eingehalten wird, sonst bis 14 Stunden.
    @key p16/abs2
    @key p16/abs3/s1
    @key p16/abs4
    @key p16/abs5 -/
def einsatzzeitOk (minuten : Nat) (imVordergrund : Bool) (z : Zweck) (zulassung : Wertung) (ruheEingehalten : Bool) : Ergebnis :=
  if !imVordergrund then .nichtAnwendbar
  else if minuten ≤ 720 then .eingehalten
  else if grossesFahrzeug z then (if ruheEingehalten then ausZulassung zulassung else .verletzt)
  else if minuten ≤ 840 then ausZulassung zulassung
  else .verletzt

/-- § 16 Abs 1 Satz 2: Eine neue Einsatzzeit beginnt wie eine neue Tagesarbeitszeit (`AZG.LenkerArbeitszeit13b.neuerTag`), im
    regionalen Linienverkehr bei Teilung schon nach dem achtstündigen Teil.
    @key p16/abs1/satz2 -/
def neueEinsatzzeit (regionaleLinie geteilt unterbrochen : Bool) : LenkerArbeitszeit13b.Tagesbeginn :=
  LenkerArbeitszeit13b.neuerTag regionaleLinie geteilt unterbrochen

/-! ## § 17: Kontrollgerät und Lenkprotokoll -/

inductive Kontrolle where
  /-- Kontrollgerät nach den für VO-Fahrzeuge geltenden Vorschriften (§ 17 Abs 1 und 2). -/
  | kontrollgeraet
  | lenkprotokoll
  /-- VO-Fahrzeug: VO (EU) Nr. 165/2014 und VO (EG) Nr. 561/2006. -/
  | unionsrecht
  /-- Oberleitungsbus: Abschnitt 4 gilt nicht. -/
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 bis 3: Womit wird die Arbeit kontrolliert? `lenkprotokollStatt`: auf das Gerät wird zugunsten eines Lenkprotokolls
    verzichtet (im regionalen Linienverkehr mit Gerät kennt Abs 1 diesen Verzicht nicht).
    @key p17/abs1
    @key p17/abs2
    @key p17/abs3/satz1
    @key p17/abs3/z1
    @key p17/abs3/z2
    @key p17/abs3/s1 -/
def kontrolle (e : Einordnung) (regionaleLinie geraet lenkprotokollStatt : Bool) : Kontrolle :=
  match e with
  | .voFahrzeug => .unionsrecht
  | .oberleitungsbus => .nichtAnwendbar
  | .offen => .offen
  | .sonstiges =>
    if !geraet then .lenkprotokoll
    else if regionaleLinie then .kontrollgeraet
    else if lenkprotokollStatt then .lenkprotokoll
    else .kontrollgeraet

/-- Ab wann die Zahl der Tage gerechnet wird (geltende Fassung des § 17). -/
def abEinschlaegig : Datum := ⟨2022, 6, 1⟩
/-- Ab diesem Tag sind es 56 Tage (§ 34 Abs 38). -/
def ab56Tage : Datum := ⟨2024, 12, 31⟩

/-- § 17 Abs 4 Satz 1 und § 34 Abs 38.
    @key p17/abs4/satz1 -/
def mitzufuehrendeTage (heute : Datum) : Option Nat :=
  if Datum.lt heute abEinschlaegig then none else if Datum.lt heute ab56Tage then some 28 else some 56

/-- § 17 Abs 4 Satz 2 und Abs 5 Satz 2: Vorweisen und Aushändigen auf Verlangen der Kontrollorgane; ohne Verlangen regelt der Satz
    nichts.
    @key p17/abs4/satz2 -/
def vorzuweisen (verlangt : Bool) : Wertung := if verlangt then .ja else .offen

/-- § 17 Abs 5 Satz 1: Der Arbeitgeber gibt die Lenkprotokolle aus und führt ein Verzeichnis der Lenker.
    @key p17/abs5/satz1 -/
def arbeitgeberLenkprotokoll (ausgegeben verzeichnis : Bool) : Bool := ausgegeben && verzeichnis

/-- § 17 Abs 5 Satz 2 und § 17b Satz 1: mindestens 24 Monate, bei Durchrechnung der Arbeitszeit ab dem Ende des
    Durchrechnungszeitraums. Darf heute vernichtet werden? Am letzten Tag ist es offen. Die Pflichten daneben rechnen
    `lenkprotokollePflicht` und `aufzeichnungenPflicht`. -/
def aufbewahrungAbgelaufen (aufzeichnung : Datum) (durchrechnungsEnde : Option Datum) (heute : Datum) : Wertung :=
  let ende := (durchrechnungsEnde.getD aufzeichnung).plusMonate 24
  if Datum.lt ende heute then .ja else if Datum.lt heute ende then .nein else .offen

/-- § 17 Abs 5 Satz 2: Lenkprotokolle und Verzeichnis aufbewahren (mindestens 24 Monate, `abgelaufen` aus
    `aufbewahrungAbgelaufen`) und den Kontrollorganen auf Verlangen aushändigen. Ob elektronisch geführt wird, ändert daran nichts (‚können
    auch‘). Ist nach Ablauf nichts mehr da, sagt der Satz zum Aushändigen nichts.
    @key p17/abs5/satz2 -/
def lenkprotokollePflicht (abgelaufen : Wertung) (aufbewahrt verlangt ausgehaendigt : Bool) : Wertung :=
  if aufbewahrt then .ofBool (!verlangt || ausgehaendigt)
  else if verlangt then (if abgelaufen = .nein then .nein else .offen)
  else abgelaufen

/-- § 17b Satz 1: Aufzeichnungen über sämtliche geleisteten Arbeitsstunden führen und alle Lenkeraufzeichnungen aufbewahren (`abgelaufen`
    aus `aufbewahrungAbgelaufen`).
    @key p17b/t1/satz1 -/
def aufzeichnungenPflicht (saemtlicheStunden aufbewahrt : Bool) (abgelaufen : Wertung) : Wertung :=
  if !saemtlicheStunden then .nein else if aufbewahrt then .ja else abgelaufen

/-! ## § 17a: digitales Kontrollgerät -/

inductive Anlass17a where
  /-- Geräte-Daten nach dem letzten Herunterladen. -/
  | geraetRegulaer
  | zulassungsbesitzerWechsel
  | zulassungAufgehoben
  | ueberlassungMiete
  | geraetTausch
  | karteDefekt
  | karteRegulaer
  | beschaeftigungBeginnOderEnde
  | karteLaeuftAb
  deriving DecidableEq, Repr

inductive Zeitpunkt where
  | binnenDreiMonaten
  | binnen28Tagen
  | unmittelbarDavor
  | unmittelbarDanach
  | unmittelbarVorOderNach
  | sobaldBekannt
  deriving DecidableEq, Repr

/-- § 17a Abs 3 Z 1 und 2.
    @key p17a/abs3/z1/lita
    @key p17a/abs3/z1/litb
    @key p17a/abs3/z1/litc
    @key p17a/abs3/z1/litd
    @key p17a/abs3/z1/lite
    @key p17a/abs3/z1/litf
    @key p17a/abs3/z2/lita
    @key p17a/abs3/z2/litb
    @key p17a/abs3/z2/litc -/
def zeitpunkt : Anlass17a → Zeitpunkt
  | .geraetRegulaer => .binnenDreiMonaten
  | .zulassungsbesitzerWechsel => .unmittelbarDavor
  | .zulassungAufgehoben => .unmittelbarDanach
  | .ueberlassungMiete => .unmittelbarVorOderNach
  | .geraetTausch => .unmittelbarDavor
  | .karteDefekt => .sobaldBekannt
  | .karteRegulaer => .binnen28Tagen
  | .beschaeftigungBeginnOderEnde => .unmittelbarDavor
  | .karteLaeuftAb => .unmittelbarDavor

/-- § 17a Abs 3 Z 1 lit a und Z 2 lit a: rechtzeitig heruntergeladen? `letztes` das vorige Herunterladen.
    @key p17a/abs3/satz1 -/
def downloadRechtzeitig (karte : Bool) (letztes heute : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (if karte then letztes.plusTage 28 else letztes.plusMonate 3) heute

/-- § 17a Abs 1 und Abs 2: Pflichten des Arbeitgebers beim digitalen Gerät: unterweisen oder das sicherstellen, Papier und Anleitung,
    lückenlos herunterladen, signiert, Sicherungskopie getrennt; Abs 4: Wiedergabe; dem Arbeitsinspektorat die Daten elektronisch samt
    Hilfsmitteln auf eigene Kosten; auf Verlangen auch ein Ausdruck.
    @key p17a/abs1/satz1
    @key p17a/abs1/satz2
    @key p17a/abs2/satz1
    @key p17a/abs2/satz2
    @key p17a/abs4/satz1
    @key p17a/abs4/satz2
    @key p17a/abs4/satz3 -/
structure Arbeitgeberpflichten where
  unterweisung : Bool
  bedienungsanleitungUndPapier : Bool
  manuelleEingabenUndMitfuehren : Bool
  lueckenlosHeruntergeladen : Bool
  signiert : Bool
  sicherungskopieGetrennt : Bool
  wiedergabeGewaehrleistet : Bool
  dasArbeitsinspektoratElektronischMitHilfsmitteln : Bool
  ausdruckVerlangt : Bool
  ausdruckErbracht : Bool
  deriving DecidableEq, Repr

def Arbeitgeberpflichten.erfuellt (p : Arbeitgeberpflichten) : Bool :=
  p.unterweisung && p.bedienungsanleitungUndPapier && p.manuelleEingabenUndMitfuehren && p.lueckenlosHeruntergeladen && p.signiert &&
    p.sicherungskopieGetrennt && p.wiedergabeGewaehrleistet && p.dasArbeitsinspektoratElektronischMitHilfsmitteln &&
    (!p.ausdruckVerlangt || p.ausdruckErbracht)

inductive Ersatz where
  | zumutbareMassnahmen
  | ausdruck
  deriving DecidableEq, Repr

/-- § 17a Abs 2 Satz 3 und 4: bei Schaden oder Fehlfunktion zumutbare Maßnahmen, sonst mindestens ein Ausdruck.
    @key p17a/abs2/satz3
    @key p17a/abs2/satz4 -/
def beiDefekt (elektronischErhaltbar : Bool) : Ersatz := if elektronischErhaltbar then .zumutbareMassnahmen else .ausdruck

/-! ## §§ 17b und 17c: Aufzeichnungen und Information -/

inductive Aufzeichnung where
  | heruntergeladeneDaten
  | ausdruck
  | schaublatt
  | arbeitszeitplan
  | lenkprotokoll
  | arbeitszeitaufzeichnung
  | ruhezeitUnterkunft
  | anderes
  deriving DecidableEq, Repr

/-- § 17b Satz 3: Gilt es als Lenkeraufzeichnung? Die Aufzählung nennt ‚alle sonstigen Arbeitszeitaufzeichnungen‘; anderes ist offen.
    @key p17b/t1/satz3 -/
def lenkeraufzeichnung : Aufzeichnung → Wertung
  | .anderes => .offen
  | _ => .ja

/-- § 17b Satz 2: dem Arbeitsinspektorat lückenlos, nach Lenker und Datum geordnet.
    @key p17b/t1/satz2 -/
def vorlageOk (lueckenlos geordnetNachLenkerUndDatum : Bool) : Bool := lueckenlos && geordnetNachLenkerUndDatum

/-- § 17c Abs 1: Der Dienstzettel (§ 2 Abs 2 AVRAG) braucht zusätzlich den Hinweis auf die arbeitszeitrechtlichen Vorschriften und auf
    die Einsichtnahme.
    @key p17c/abs1 -/
def dienstzettelHinweisOk (vorschriften einsicht : Bool) : Bool := vorschriften && einsicht

/-- § 17c Abs 2: Kopie der Arbeitszeitaufzeichnungen auf Verlangen; ohne Verlangen regelt der Satz nichts.
    @key p17c/abs2 -/
def kopieSchuldet (verlangt : Bool) : Wertung := if verlangt then .ja else .offen

/-! ## § 15f: Schadenersatz und Regress -/

inductive Grund15f where
  | entgeltVereinbarung
  | dienstzettelVerstoss
  /-- Verstoß gegen eine in § 28 Abs 3 Z `z` genannte Bestimmung. -/
  | abs3 (z : Nat)
  | abs4 (z : Nat)
  /-- Verstoß gegen Lenk- oder Ruhezeiten der VO (heute § 28 Abs 5). -/
  | voVerstoss
  deriving DecidableEq, Repr

/-- § 15f Z 1 bis 3 mit Schlussteil: Ist das ein Grund nach § 15f? `nein` heißt nur, dass § 15f keinen Grund gibt. `keinEinfluss`:
    der Verstoß konnte auf den Schaden und seine Höhe keinen Einfluss haben.
    @key p15f/t1/satz1
    @key p15f/z1
    @key p15f/z2
    @key p15f/z3
    @key p15f/s1 -/
def grund15f (g : Grund15f) (keinEinfluss : Bool) : Wertung :=
  match g with
  | .entgeltVereinbarung => if keinEinfluss then .offen else .ja
  | .dienstzettelVerstoss => .ofBool (!keinEinfluss)
  | .abs3 z => .ofBool ([1, 2, 3, 4, 5, 7, 8].contains z && !keinEinfluss)
  | .abs4 z => if [1, 2, 3].contains z && !keinEinfluss then .offen else .nein
  | .voVerstoss => if keinEinfluss then .nein else .offen

/-- Mit dem DHG: Der Grund wirkt nur, wo das DHG gilt (`DHG.Haftung.geltung`); sonst sagt § 15f nichts (offen). -/
def grund15fImDHG (p : DHG.Haftung.Person) (organInVollziehung beiDienstleistung : Bool) (g : Grund15f) (keinEinfluss : Bool) :
    Wertung :=
  if (DHG.Haftung.geltung p organInVollziehung beiDienstleistung).gilt then grund15f g keinEinfluss else .offen

/-! ## Sätze -/

/-- Befund (§ 16): zwölf Stunden, mit Zulassung mehr. -/
theorem azg_einsatzzeit_grenzen :
    einsatzzeit 600 120 = 720 ∧ einsatzzeitOk 720 true .anderes .nein false = .eingehalten ∧
    einsatzzeitOk 721 true .anderes .nein false = .verletzt ∧ einsatzzeitOk 840 true .anderes .ja false = .eingehalten ∧
    einsatzzeitOk 841 true .anderes .ja true = .verletzt ∧ einsatzzeitOk 900 true (.gueter 3501 false) .ja true = .eingehalten ∧
    einsatzzeitOk 900 true (.gueter 3501 false) .ja false = .verletzt ∧ einsatzzeitOk 900 true (.gueter 3500 false) .ja true = .verletzt ∧
    einsatzzeitOk 900 true (.personen 10) .offen true = .offen ∧ einsatzzeitOk 900 true (.personen 9) .ja true = .verletzt ∧
    einsatzzeitOk 900 false .anderes .nein false = .nichtAnwendbar := by
  decide

/-- Befund (§ 17): Gerät oder Lenkprotokoll. -/
theorem azg_kontrollregime :
    kontrolle .sonstiges false false false = .lenkprotokoll ∧ kontrolle .sonstiges false true false = .kontrollgeraet ∧
    kontrolle .sonstiges false true true = .lenkprotokoll ∧ kontrolle .sonstiges true true true = .kontrollgeraet ∧
    kontrolle .sonstiges true false false = .lenkprotokoll ∧ kontrolle .voFahrzeug false false true = .unionsrecht ∧
    kontrolle .oberleitungsbus false false false = .nichtAnwendbar ∧ kontrolle .offen false true false = .offen := by
  decide

/-- Befund (§ 17 Abs 4, § 34 Abs 38): 28 Tage bis 30. Dezember 2024, seither 56. -/
theorem azg_mitzufuehren :
    mitzufuehrendeTage ⟨2022, 5, 31⟩ = none ∧ mitzufuehrendeTage ⟨2022, 6, 1⟩ = some 28 ∧
    mitzufuehrendeTage ⟨2024, 12, 30⟩ = some 28 ∧ mitzufuehrendeTage ⟨2024, 12, 31⟩ = some 56 ∧
    vorzuweisen true = .ja ∧ arbeitgeberLenkprotokoll true false = false := by
  decide

/-- § 17 Abs 5 und § 17b: 24 Monate, bei Durchrechnung ab deren Ende. -/
theorem azg_aufbewahrung :
    aufbewahrungAbgelaufen ⟨2024, 3, 1⟩ none ⟨2026, 2, 28⟩ = .nein ∧ aufbewahrungAbgelaufen ⟨2024, 3, 1⟩ none ⟨2026, 3, 1⟩ = .offen ∧
    aufbewahrungAbgelaufen ⟨2024, 3, 1⟩ none ⟨2026, 3, 2⟩ = .ja ∧
    aufbewahrungAbgelaufen ⟨2024, 3, 1⟩ (some ⟨2024, 6, 30⟩) ⟨2026, 3, 2⟩ = .nein := by
  decide +kernel

/-- § 17 Abs 5 und § 17b Satz 1: aufbewahren, aushändigen, alle Stunden aufzeichnen. -/
theorem azg_aufzeichnungen_fuehren :
    lenkprotokollePflicht .nein true true true = .ja ∧ lenkprotokollePflicht .nein true true false = .nein ∧
    lenkprotokollePflicht .nein true false false = .ja ∧ lenkprotokollePflicht .nein false false false = .nein ∧
    lenkprotokollePflicht .ja false false false = .ja ∧ lenkprotokollePflicht .ja false true false = .offen ∧
    lenkprotokollePflicht .offen false true false = .offen ∧ lenkprotokollePflicht .nein false true true = .nein ∧
    aufzeichnungenPflicht false true .ja = .nein ∧ aufzeichnungenPflicht true true .nein = .ja ∧
    aufzeichnungenPflicht true false .nein = .nein ∧ aufzeichnungenPflicht true false .ja = .ja := by
  decide

/-- § 17a Abs 3: die Fristen des Herunterladens (6. Jänner 2025 ist ein Montag). -/
theorem azg_download_fristen :
    zeitpunkt .geraetRegulaer = .binnenDreiMonaten ∧ zeitpunkt .karteRegulaer = .binnen28Tagen ∧
    zeitpunkt .zulassungAufgehoben = .unmittelbarDanach ∧ zeitpunkt .karteLaeuftAb = .unmittelbarDavor ∧
    downloadRechtzeitig true ⟨2025, 1, 6⟩ ⟨2025, 2, 3⟩ = .ja ∧ downloadRechtzeitig true ⟨2025, 1, 6⟩ ⟨2025, 2, 4⟩ = .nein ∧
    downloadRechtzeitig false ⟨2025, 1, 7⟩ ⟨2025, 4, 7⟩ = .ja ∧ downloadRechtzeitig false ⟨2025, 1, 7⟩ ⟨2025, 4, 8⟩ = .nein := by
  decide +kernel

/-- § 17a Abs 1, 2 und 4: alle Pflichten zusammen; bei Defekt ein Ausdruck, wenn elektronisch nichts geht. -/
theorem azg_arbeitgeberpflichten :
    Arbeitgeberpflichten.erfuellt ⟨true, true, true, true, true, true, true, true, false, false⟩ = true ∧
    Arbeitgeberpflichten.erfuellt ⟨true, true, true, true, true, false, true, true, false, false⟩ = false ∧
    Arbeitgeberpflichten.erfuellt ⟨true, true, true, true, true, true, true, false, false, false⟩ = false ∧
    Arbeitgeberpflichten.erfuellt ⟨true, true, true, true, true, true, true, true, true, false⟩ = false ∧
    Arbeitgeberpflichten.erfuellt ⟨true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    beiDefekt true = .zumutbareMassnahmen ∧ beiDefekt false = .ausdruck ∧ lenkeraufzeichnung .lenkprotokoll = .ja ∧
    lenkeraufzeichnung .anderes = .offen ∧ vorlageOk true false = false ∧ dienstzettelHinweisOk true false = false ∧
    kopieSchuldet true = .ja ∧ kopieSchuldet false = .offen ∧ neueEinsatzzeit true true false = .nachAchtstuendigemTeil := by
  decide

/-- § 15f: Verstöße gegen die genannten Bestimmungen sind Grund, außer sie konnten nichts bewirken; Z 6 und 9 nicht. -/
theorem azg_regress_gruende :
    grund15f (.abs3 1) false = .ja ∧ grund15f (.abs3 8) false = .ja ∧ grund15f (.abs3 6) false = .nein ∧
    grund15f (.abs3 9) false = .nein ∧ grund15f (.abs3 4) true = .nein ∧ grund15f (.abs4 2) false = .offen ∧
    grund15f (.abs4 3) true = .nein ∧ grund15f .dienstzettelVerstoss false = .ja ∧
    grund15f .entgeltVereinbarung false = .ja ∧ grund15f .entgeltVereinbarung true = .offen ∧
    grund15fImDHG .dienstnehmer false true (.abs3 4) false = .ja ∧ grund15fImDHG .sonstige false true (.abs3 4) false = .offen := by
  decide

/-- § 15f Z 3: Verstöße gegen die VO sind wegen der alten Zählung offen. -/
theorem azg_regress_vo_verstoss_offen : grund15f .voVerstoss false = .offen ∧ grund15f .voVerstoss true = .nein := by decide

/-- § 17a Abs 3: jeder Anlass hat seinen Zeitpunkt. -/
theorem azg_download_anlaesse :
    [Anlass17a.geraetRegulaer, .zulassungsbesitzerWechsel, .zulassungAufgehoben, .ueberlassungMiete, .geraetTausch, .karteDefekt,
      .karteRegulaer, .beschaeftigungBeginnOderEnde, .karteLaeuftAb].map zeitpunkt =
    [.binnenDreiMonaten, .unmittelbarDavor, .unmittelbarDanach, .unmittelbarVorOderNach, .unmittelbarDavor, .sobaldBekannt,
      .binnen28Tagen, .unmittelbarDavor, .unmittelbarDavor] := by
  decide

/-- Die Pflichten sind nur zusammen erfüllt; das Vorweisen ohne Verlangen bleibt offen. -/
theorem azg_pflichten_zusammen :
    vorzuweisen false = .offen ∧ arbeitgeberLenkprotokoll true true = true ∧ arbeitgeberLenkprotokoll false true = false ∧
    vorlageOk true true = true ∧ vorlageOk false true = false ∧ dienstzettelHinweisOk true true = true ∧
    dienstzettelHinweisOk false true = false := by
  decide

/-- § 15f Z 3: genau die genannten Ziffern. -/
theorem azg_regress_ziffern :
    [1, 2, 3, 4, 5, 6, 7, 8, 9].map (fun z => grund15f (.abs3 z) false) =
      [.ja, .ja, .ja, .ja, .ja, .nein, .ja, .ja, .nein] ∧
    [0, 1, 2, 3, 4].map (fun z => grund15f (.abs4 z) false) = [.nein, .offen, .offen, .offen, .nein] := by
  decide

end AustrianLawLean.AZG.EinsatzUndKontrolle16
