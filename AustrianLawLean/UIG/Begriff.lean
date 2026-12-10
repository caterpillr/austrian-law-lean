import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.IFG.Pflicht

/-!
# Umweltinformationen und informationspflichtige Stellen (§§ 1, 2, 3 UIG; Vergleich mit §§ 1, 13 IFG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 1 (`NOR40062552`), § 2 (`NOR40062553`),
§ 3 (`NOR40062554`); B-VG Art 22a (`NOR40260260`), IFG § 1 (`NOR40260535`), § 13 (`NOR40260547`).

Zitate:
* **§ 1 UIG:** „Ziel dieses Bundesgesetzes ist die Information der Öffentlichkeit über die Umwelt,
  insbesondere durch 1. Gewährleistung des Rechts auf Zugang zu den bei den informationspflichtigen
  Stellen vorhandenen oder für diese bereitgehaltenen Umweltinformationen; 2. Förderung der
  systematischen und umfassenden Verfügbarkeit und Verbreitung von Umweltinformationen. Zu diesem
  Zweck werden, nach Maßgabe vorhandener Mittel, bevorzugt elektronische Kommunikationsmittel
  eingesetzt.“
* **§ 2 UIG:** „Umweltinformationen sind sämtliche Informationen in schriftlicher, visueller,
  akustischer, elektronischer oder sonstiger materieller Form über 1. den Zustand von
  Umweltbestandteilen wie Luft und Atmosphäre, Wasser, Boden, Land, Landschaft und natürliche
  Lebensräume einschließlich Berggebiete, Feuchtgebiete, Küsten und Meeresgebiete, die Artenvielfalt
  und ihre Bestandteile, einschließlich genetisch veränderter Organismen, sowie die Wechselwirkungen
  zwischen diesen Bestandteilen; 2. Faktoren wie Stoffe, Energie, Lärm und Strahlung oder Abfall
  einschließlich radioaktiven Abfalls, Emissionen, Ableitungen oder sonstiges Freisetzen von Stoffen
  oder Organismen in die Umwelt, die sich auf die in Z 1 genannten Umweltbestandteile auswirken oder
  wahrscheinlich auswirken; 3. Maßnahmen (einschließlich Verwaltungsmaßnahmen), wie zB Politiken,
  Gesetze, Pläne und Programme, Verwaltungsakte, Umweltvereinbarungen und Tätigkeiten, die sich auf
  die in den Z 1 und 2 genannten Umweltbestandteile und -faktoren auswirken oder wahrscheinlich
  auswirken, sowie Maßnahmen oder Tätigkeiten zu deren Schutz; 4. Berichte über die Umsetzung des
  Umweltrechts; 5. Kosten/Nutzen-Analysen und sonstige wirtschaftliche Analysen und Annahmen, die im
  Rahmen der in Z 3 genannten Maßnahmen und Tätigkeiten verwendet werden; 6. den Zustand der
  menschlichen Gesundheit und Sicherheit einschließlich – soweit diesbezüglich von Bedeutung –
  Kontamination der Lebensmittelkette, Bedingungen für menschliches Leben sowie Kulturstätten und
  Bauwerke in dem Maße, in dem sie vom Zustand der in Z 1 genannten Umweltbestandteile oder – durch
  diese Bestandteile – von den in den Z 2 und 3 aufgeführten Faktoren, Maßnahmen oder Tätigkeiten
  betroffen sind oder sein können.“
* **§ 3 Abs 1 UIG:** „Informationspflichtige Stellen im Sinne dieses Bundesgesetzes sind – soweit sich
  die Umweltinformationen auf Angelegenheiten beziehen, die in Gesetzgebung Bundessache sind – 1.
  Verwaltungsbehörden und unter deren sachlicher Aufsicht stehende sonstige Organe der Verwaltung,
  die durch Gesetz oder innerstaatlich unmittelbar wirksamen internationalen Rechtsakt übertragene
  Aufgaben der öffentlichen Verwaltung wahrnehmen, sowie diesen zur Verfügung stehende gesetzlich
  eingerichtete Beratungsorgane; 2. Organe von Gebietskörperschaften, soweit sie Aufgaben der
  Privatwirtschaftsverwaltung des Bundes besorgen; 3. juristische Personen öffentlichen Rechts,
  sofern sie durch Gesetz übertragene Aufgaben der öffentlichen Verwaltung einschließlich bestimmter
  Pflichten, Tätigkeiten oder Dienstleistungen im Zusammenhang mit der Umwelt ausüben; 4. natürliche
  oder juristische Personen privaten Rechts, die unter der Kontrolle einer der in Z 1, Z 2 oder Z 3
  genannten Stellen im Zusammenhang mit der Umwelt öffentliche Aufgaben ausüben oder öffentliche
  Dienstleistungen erbringen.“
* **§ 3 Abs 2 UIG:** „Kontrolle im Sinne des Abs. 1 Z 4 liegt vor, wenn 1. die natürliche oder
  juristische Person bei Ausübung öffentlicher Aufgaben oder bei Erbringung öffentlicher
  Dienstleistungen der Aufsicht der in Abs. 1 Z 1, Z 2 oder Z 3 genannten Stellen unterliegt oder
  2. eine oder mehrere der in Abs. 1 Z 1, Z 2 oder Z 3 genannten Stellen aufgrund von Eigentum,
  finanzieller Beteiligung oder der für die juristische Person einschlägigen Vorschriften unmittelbar
  oder mittelbar einen beherrschenden Einfluss ausüben kann.“
* **§ 3 Abs 3 UIG:** „Die Ausübung eines beherrschenden Einflusses wird vermutet, wenn eine der in
  Abs. 1 Z 1 bis 3 genannten Stellen unmittelbar oder mittelbar 1. die Mehrheit des gezeichneten
  Kapitals besitzt oder 2. über die Mehrheit der mit den Anteilen verbundenen Stimmrechte verfügt
  oder 3. mehr als die Hälfte der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans
  bestellen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §2" --gericht Vwgh --anzahl 50` (65 Treffer, erste 50 gelesen),
`"UIG §3" --gericht Vwgh` (vier Treffer, alle gelesen), `"UIG §3 Abs3" --gericht Vwgh` (0 Treffer),
`--suchworte "UIG börsennotiert" --gericht Vwgh` (0 Treffer), `"32003L0004 Umweltinformationen-RL Art2 Z2" --gericht Vwgh` (ein Treffer) sowie `"UIG §8" --gericht Vwgh` und `"UIG §6" --gericht Vwgh`.
* **VwGH Ra 2022/07/0216** (ECLI:AT:VWGH:2023:RA2022070216.L01), Rechtssatz: Nach § 3 Abs 1 UIG sind
  organisatorisch sowohl bundes- als auch landesgesetzlich eingerichtete Behörden und staatliche
  Stellen informationspflichtig, funktionell jedoch nur, soweit sich die angefragten
  Umweltinformationen auf Angelegenheiten in Gesetzgebungskompetenz des Bundes beziehen
  (`landesorgan_mit_bundeskompetenz_pflichtig`, `ohne_bundeskompetenz_nicht_uig`). Der zweite Rechtssatz
  (ECLI:AT:VWGH:2023:RA2022070216.L02) wendet das auf Auskunftsbegehren nach dem BiozidG 2000 an
  (Kompetenzgrundlage Art 10 Abs 1 Z 8 bzw. Z 12 B-VG): Das Verwaltungsgericht ging zu Unrecht davon aus,
  dass sie nur nach dem Krnt. ISG 2005 und nicht „(auch)“ nach dem UIG 1993 zu beurteilen sind. Was bei
  fehlender Bundeskompetenz gilt, sagen beide Rechtssätze nicht; nach dem Wortlaut des § 3 Abs 1 gilt das
  Bundes-UIG dann nicht, welches Landesrecht stattdessen anzuwenden ist, ist nicht modelliert.
* **VwGH Ra 2019/07/0021** (ECLI:AT:VWGH:2019:RA2019070021.L01), Rechtssatz: Unter „Politiken“ (§ 2 Z 3
  UIG) werden Absichtserklärungen mit langfristigen Zielvorgaben verstanden, aber auch legistische
  Vorhaben. Dass auch Stellungnahmen von Ministerien dazu unter die RL 2003/4/EG fallen, leitet der
  Rechtssatz aus der Rechtsprechung des EuGH ab (14. 2. 2012, Flachglas Torgau, C-204/09): Die Entscheidung
  setze voraus, dass Stellungnahmen im Gesetzgebungsverfahren „(zumindest abstrakt)“ Umweltinformationen sein
  können. Das Modell kennt dafür die Kategorie `z3Massnahmen` (`politiken_z3_erfasst`) sowie
  `VerwaltungsaktAnfrage.stellungnahmeOderPolitik`.
* **VwGH Ro 2017/07/0026** (ECLI:AT:VWGH:2018:RO2017070026.J15), Rechtssatz: § 3 Abs 1 Z 1 UIG geht bei
  den Verwaltungsbehörden und den sonstigen Organen der Verwaltung von einem funktionellen Organbegriff
  aus, der an die Betrauung mit einer Aufgabe der Bundesverwaltung anknüpft; erfasst sind auch ausgegliederte
  Rechtsträger oder Private, denen Hoheitsgewalt übertragen ist (Beliehene), und in Dienst genommene
  Private. Das Modell nimmt Z 1 als Parameter (`behoerdeOderAufsichtsorgan`).
* **VwGH 99/04/0042** (ECLI:AT:VWGH:1999:1999040042.X02) **fortgeführt unter dem geltenden § 2 UIG**
  durch **VwGH Ra 2019/04/0120** (12. 11. 2021, ECLI:AT:VWGH:2021:RA2019040120.L06, .L07, .L08),
  **VwGH Ra 2022/04/0089** (3. 9. 2024, ECLI:AT:VWGH:2024:RA2022040089.L06, .L07, .L11) und
  **VwGH Ra 2023/10/0032** (27. 3. 2025, ECLI:AT:VWGH:2025:RA2023100032.L05): Der Rechtssatz aus 99/04/0042
  (damals noch zu § 2 UIG 1993 vor der Novelle BGBl. I Nr. 6/2005) trägt hinsichtlich der bloßen Frage, ob eine
  Betriebsanlagengenehmigung nach §§ 74 f GewO 1994 vorliegt, auch unter dem heutigen § 2 UIG (Ra 2019/04/0120
  L06, Ra 2023/10/0032 L05); die Übertragung des zweiten Teils aus 99/04/0042 (bloße Gewerbsmäßigkeit einer
  Tätigkeit) auf den geltenden § 2 UIG ist eine **Analogie** (`VerwaltungsaktAnfrage.nurGewerbsmaessigkeit`, im
  Modell `UmweltinfoEinordnung.offen`). Ebenfalls keine Umweltinformation ist die bloße Existenz eines
  behördlichen Auftrags (Ra 2022/04/0089 L11), die Anzahl von Verwaltungsstrafverfahren (Ra 2019/04/0120 L08),
  ein UVP-Anerkennungsbescheid nach § 19 Abs 7 UVP-G 2000 (VwGH Ro 2017/07/0004,
  ECLI:AT:VWGH:2017:RO2017070004.J02) sowie — im Rahmen einer bloßen Vertretbarkeitsprüfung des VwGH („steht im
  Einklang mit den in der Jud. des VwGH entwickelten Leitlinien und ist nicht als Fehlbeurteilung zu erkennen“) —
  eine pauschale Liste verhängter Tierhalteverbote ohne Bezug zu konkretem Tier oder konkreter Tierart
  (VwGH Ro 2024/02/0003, ECLI:AT:VWGH:2025:RO2024020003.J04). Dagegen enthalten
  Betriebsanlagengenehmigungsbescheide nach §§ 77 oder 81 GewO 1994 regelmäßig Emissionsfeststellungen und damit
  Umweltinformationen (Ra 2019/04/0120 L07 mit Stammrechtssatz 2000/04/0064), ebenso Stellungnahmen und Bescheide
  mit zumindest wahrscheinlicher Auswirkung auf Umweltgüter (VwGH Ro 2023/02/0016,
  ECLI:AT:VWGH:2025:RO2023020016.J04 und .J05; Ra 2022/04/0089 L07: keine Geringfügigkeitsschwelle).
  Ra 2022/04/0089 L06 verneint Umweltinformationen für **Faktoren nach § 2 Z 2 UIG**, die sich nur rein
  hypothetisch auf Umweltbestandteile auswirken; die Ausdehnung der Formel „rein hypothetisch“
  auf Maßnahmen, Bescheide und Stellungnahmen nach § 2 Z 3 UIG ist eine **Analogie**; für Z 3 verlangt allerdings
  schon der Wortlaut („auswirken oder wahrscheinlich auswirken“, vgl. Ro 2017/07/0004 J03) eine zumindest
  wahrscheinliche Auswirkung, sodass die Analogie nur die Formel, nicht den Maßstab trägt. Die
  Verallgemeinerung auf sonstige bloß formale Rechtsfragen bleibt eine Analogie und wird in
  `bewertungVerwaltungsakt` ehrlich als `UmweltinfoEinordnung.offen` ausgewiesen
  (`formale_rechtsfrage_jenseits_judikatur_offen`).

## Befunde

* **Fortgeltung von VwGH 99/04/0042 unter § 2 UIG heute (`existenz_vs_inhalt_genehmigung`,
  `rein_hypothetisch_keine_umweltinfo`, `formale_rechtsfrage_jenseits_judikatur_offen`):** Die bloße
  Existenzfrage nach einer Betriebsanlagengenehmigung (§§ 74 f GewO 1994) oder einem behördlichen Auftrag
  ist auch nach BGBl. I Nr. 6/2005 keine Umweltinformation (VwGH Ra 2019/04/0120 L06, Ra 2022/04/0089 L11,
  Ra 2023/10/0032 L05), während die inhaltlichen Feststellungen eines solchen Bescheids zu Emissionen oder
  Umweltschutzauflagen unter § 2 UIG fallen (Ra 2019/04/0120 L07). Die Übertragung des Gewerbsmäßigkeits-Teils
  aus 99/04/0042 auf den geltenden § 2 UIG sowie die Übertragung des Ausschlusses bloß rein hypothetischer
  Auswirkungen aus Ra 2022/04/0089 L06 (dort zu Faktoren nach Z 2) auf Maßnahmen und Stellungnahmen nach Z 3
  sind jeweils **Analogien**; sonstige bloß formale Rechtsfragen und die bloße Gewerbsmäßigkeitsfrage bleiben
  im Modell `UmweltinfoEinordnung.offen`.
* **Börsennotierte unter UIG pflichtig, unter IFG ausgenommen (`boersennotiert_unter_uig_trotz_ifg_ausnahme`):**
  Nach § 13 Abs 3 IFG sind börsennotierte Gesellschaften und abhängige Unternehmungen vom IFG stets
  ausgenommen (`IFG.Pflicht.boersennotiert_nie_informationspflichtig`). § 3 Abs 1 Z 4 UIG kennt im
  Wortlaut keine Börsenausnahme: Übt ein privates Unternehmen unter Kontrolle einer Stelle nach Z 1 bis 3
  öffentliche Aufgaben oder Dienstleistungen im Zusammenhang mit der Umwelt aus (Bundessache), ist es
  nach UIG informationspflichtig, sofern die Vermutung des § 3 Abs 3 nicht widerlegt ist. Eine Entscheidung
  zur Börsennotierung oder zu Beteiligungsketten im UIG fand sich im RIS nicht (Abfragen `UIG §3`,
  `UIG §3 Abs3`, `UIG börsennotiert`, VwGH).
* **Beteiligungsketten (§ 3 Abs 2 Z 2 und Abs 3 UIG „mittelbar“) gegen Art 22a Abs 3 Z 3 B-VG
  (`beteiligungskette_ifg_vs_uig`, `durchgerechnet_impliziert_mehrheitskette`,
  `beteiligungskette_durchgerechnet_grenze`, `beteiligungskette_mehrheitskette_grenze`):** Bei einer
  zweistufigen Beteiligungskette (z. B. 60 vH an der Holding, 60 vH der Holding an der Tochter:
  durchgerechnet 36 vH) greift das IFG über Art 22a Abs 3 Z 3 B-VG („Unternehmung jeder weiteren Stufe“).
  Im UIG ist zwischen § 3 Abs 2 Z 2 (tatsächlicher mittelbarer beherrschender Einfluss — Lesart: bei 60 vH × 60 vH
  gesellschaftsrechtlich regelmäßig gegeben, im Modell über `sonstBeherrschenderEinfluss` parametrisiert) und der gesetzlichen
  **Vermutung** des § 3 Abs 3 Z 1 („unmittelbar oder mittelbar 1. die Mehrheit des gezeichneten Kapitals besitzt“)
  zu unterscheiden: Nach der Mehrheitsketten-Lesart begründet jede Stufe über 50 vH die Vermutung, nach der
  **unbelegten Gegenlesart** des durchgerechneten Anteils erst ein Produkt über 50 vH (`5000 < p1 * p2`, genau
  über 5000: `100 × 50 = 5000` reicht nicht, `100 × 51 = 5100` genügt). Wo beide Lesarten der Vermutung
  auseinandergehen, liefert `pruefeBeteiligungskette` ehrlich `KettenErgebnis.offen`, ohne beherrschenden
  Einfluss nach § 3 Abs 2 Z 2 auszuschließen.
* **50 % gegen über 50 % Kapitalanteil (`fuenfzig_prozent_ifg_vs_uig`, `stimmrechtsmehrheit_grenze`):** Die
  Rechnungshof-Schwelle des Art 22a Abs 3 Z 1 B-VG und § 14 Abs 1 Z 1 IFG greift schon bei mindestens 50 vH
  Beteiligung; die Eigentums- und Stimmrechtsvermutung des § 3 Abs 3 Z 1 und 2 UIG verlangt die „Mehrheit“
  (ab 51 vH bei ganzen Prozentpunkten). Bei genau 50 vH greift also die Vermutung nicht; dass dann keine
  Kontrolle vorliegt, folgt daraus nicht: Aufsicht, Organmehrheit oder sonstiger beherrschender Einfluss
  (§ 3 Abs 2) bleiben möglich (`kapitalmehrheit_grenze`). Beide Schwellen prüfen verschiedene Dinge: das IFG
  die Beteiligung an einer Unternehmung unter Rechnungshofkontrolle, das UIG die Vermutung eines
  beherrschenden Einflusses.
* **Organisatorisch Landesbehörde, funktionell UIG (`landesorgan_mit_bundeskompetenz_pflichtig`):**
  Auch ein landesgesetzlich eingerichtetes Organ fällt unter § 3 Abs 1 UIG, sobald die begehrte
  Umweltinformation eine Angelegenheit der Bundesgesetzgebung betrifft (VwGH Ra 2022/07/0216).

**Sätze, die nur eine Definition entfalten:** `ohne_bundeskompetenz_nicht_uig`,
`landesorgan_mit_bundeskompetenz_pflichtig`, `bloss_formale_rechtsfrage_keine_umweltinfo`,
`politiken_z3_erfasst`, `existenz_vs_inhalt_genehmigung`, `rein_hypothetisch_keine_umweltinfo` und
`formale_rechtsfrage_jenseits_judikatur_offen` zeigen, dass `istUmweltinformation`,
`bewertungVerwaltungsakt` und `informationspflichtig` so gebaut sind, wie Wortlaut und Rechtssätze es
vorgeben (Felder wie `landesorgan` oder `boersennotiertOderAbhaengig` haben absichtlich keine Wirkung);
sie beweisen keine neue Folgerung. Der Vergleich mit dem IFG
(`boersennotiert_unter_uig_trotz_ifg_ausnahme`, `fuenfzig_prozent_ifg_vs_uig`,
`beteiligungskette_ifg_vs_uig`) stützt sich auf die IFG-Seite (`IFG.Pflicht.Privat.informationspflichtig`)
und ist dort nicht trivial; nicht-trivial ist ferner `durchgerechnet_impliziert_mehrheitskette`.

**Annahmen:** (1) Kapital- und Stimmrechtsanteile sind in ganzen Prozentpunkten (`Nat`), die Mehrheit
des Abs 3 Z 1 bis 3 bedeutet streng mehr als 50 % bzw. streng mehr als die Hälfte der Organmitglieder.
(2) Ob eine Angelegenheit in Gesetzgebung Bundessache fällt (Art 10 ff B-VG) und ob materielle Form vorliegt
(§ 2 Eingangssatz), sind Sachverhalts- bzw. Kompetenzparameter (`Bool`); die Wertungsfragen werden als
`Grundlagen.Wertung.Wertung` geführt (siehe Abschnitt „Wertungen“). (3) Der Anteil oder die Mehrheit
liegt bei einer Stelle nach Abs 1 Z 1 bis 3 (Einleitungssatz des Abs 3); das Modell fragt nicht, bei welcher.
(4) `informationspflichtig = Wertung.nein` bedeutet, dass nach den entschiedenen Parametern keine
Informationspflicht nach dem Bundes-UIG vorliegt; bleiben Wertungsfelder (etwa `unterAufsicht`,
`sonstBeherrschenderEinfluss` oder `vermutungWiderlegt`) offen (`Wertung.offen`), liefert
`informationspflichtig` ehrlich `Wertung.offen`, sofern kein bereits entschiedener Tatbestand das Ergebnis
festlegt (`informationspflichtig_bestimmt_bleibt`).
(5) Bei zweistufigen Beteiligungsketten (`pruefeBeteiligungskette`) betrifft die Gegenüberstellung allein die
gesetzliche Vermutung des § 3 Abs 3 Z 1 UIG: Neben der gesellschaftsrechtlichen Mehrheitsketten-Lesart
(`KettenLesart.mehrheitskette`) steht als unbelegte Gegenlesart der durchgerechnete Anteil
(`KettenLesart.durchgerechneterAnteil`), da sich im RIS keine VwGH-Rechtsprechung zu „mittelbar“ in § 3 Abs 3
UIG fand. Beherrschender Einfluss nach § 3 Abs 2 Z 2 bleibt davon unberührt möglich.

## Wertungen (AP 177)

Die unbestimmten Rechtsbegriffe und rechtlichen Einordnungen dieses Moduls sind als `Grundlagen.Wertung.Wertung`
(`ja`, `nein`, `offen`) ohne stille Vorentscheidung modelliert: `Gegenstand.blossAbstrakteRechtsfrage`
(Voreinstellung `Wertung.offen`), `PrivatStelle.umweltOeffentlicheAufgabe` (ohne Voreinstellung),
`PrivatStelle.unterAufsicht`, `PrivatStelle.vermutungWiderlegt`, `PrivatStelle.sonstBeherrschenderEinfluss`
(jeweils Voreinstellung `Wertung.offen`), `Stelle.juristischePersonOeffentlich` (Parameter
`umweltAufgabeUebertragen` ohne Voreinstellung) sowie `auswirkungNichtNurHypothetisch` in
`VerwaltungsaktAnfrage`. Die Funktionen `istUmweltinformation`, `kontrolle` und `informationspflichtig`
verknüpfen diese Wertungen nach Kleene (`Wertung.und`, `Wertung.oder`, `Wertung.nicht`) und sind monoton in der
Informationsordnung (`istUmweltinformation_mono`, `kontrolle_mono`, `informationspflichtig_mono`); was schon bei
offenen Wertungen feststeht, bleibt bei jeder Verfeinerung gleich (`istUmweltinformation_bestimmt_bleibt`,
`kontrolle_bestimmt_bleibt`, `informationspflichtig_bestimmt_bleibt`). `bewertungVerwaltungsakt` liefert bei
offener Auswirkungsbewertung `UmweltinfoEinordnung.offen`.

Bewusst als `Bool` verbleiben reine Sachverhalts- und Kompetenzfragen: `Gegenstand.materielleForm` (Vorliegen in
materieller Form nach § 2 Eingangssatz), `Gegenstand.bundeskompetenz` (Gesetzgebungskompetenz des Bundes nach
§ 3 Abs 1), `PrivatStelle.boersennotiertOderAbhaengig` (Börsennotierung zum Vergleich mit § 13 Abs 3 IFG) sowie
`landesorgan` in `Stelle.behoerdeOderAufsichtsorgan`.

## Nicht modelliert

* Die neun Landes-Umweltinformationsgesetze bzw. Auskunftsgesetze für Angelegenheiten der
  Landesgesetzgebung (§ 3 Abs 1 Einleitungssatz), die genaue Abgrenzung nach Art 10 bis 15 B-VG.
* Wann genau eine Aufgabe „im Zusammenhang mit der Umwelt“ eine „öffentliche Aufgabe“ oder
  „öffentliche Dienstleistung“ darstellt (EuGH-Rechtsprechung zu Art 2 Z 2 Umweltinformations-RL).
* Der funktionelle Organbegriff des § 3 Abs 1 Z 1 (Beliehene, in Dienst genommene Private; VwGH Ro 2017/07/0026).
* Drei- und mehrstufige Beteiligungsketten sowie gesellschaftsrechtliche Detailfragen der Widerlegung der
  Vermutung des § 3 Abs 3 bei börsennotierten Gesellschaften.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Begriff

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IFG.Pflicht

/-- Die sechs Kategorien von Umweltinformationen nach § 2 Z 1 bis 6 UIG. -/
inductive UmweltinfoKategorie where
  /-- § 2 Z 1: Zustand von Umweltbestandteilen (Luft, Wasser, Boden, Landschaft, Artenvielfalt usw.). -/
  | z1Umweltbestandteile
  /-- § 2 Z 2: Faktoren (Stoffe, Energie, Lärm, Strahlung, Abfall, Emissionen, Ableitungen). -/
  | z2Faktoren
  /-- § 2 Z 3: Maßnahmen (Politiken, Gesetze, Pläne, Programme, Verwaltungsakte, Tätigkeiten). -/
  | z3Massnahmen
  /-- § 2 Z 4: Berichte über die Umsetzung des Umweltrechts. -/
  | z4Umsetzungsberichte
  /-- § 2 Z 5: Kosten/Nutzen-Analysen und sonstige wirtschaftliche Analysen und Annahmen zu Z 3. -/
  | z5KostenNutzen
  /-- § 2 Z 6: Zustand der menschlichen Gesundheit/Sicherheit, Kulturstätten, Bauwerke (umweltbedingt). -/
  | z6GesundheitKultur
  deriving DecidableEq, Repr

/-- Merkmale einer angefragten Aufzeichnung für die Einordnung nach § 2 UIG.
    `materielleForm` und `bundeskompetenz` sind Sachverhalts- bzw. Kompetenzfragen und bleiben bewusst `Bool`;
    `blossAbstrakteRechtsfrage` ist eine juristische Einordnung und daher `Wertung` mit Voreinstellung `Wertung.offen`. -/
structure Gegenstand where
  /-- § 2 Eingangssatz: Information in schriftlicher, visueller, akustischer, elektronischer oder
      sonstiger materieller Form vorhanden (Sachverhaltsfrage, daher bewusst `Bool`). -/
  materielleForm : Bool := true
  /-- § 2 Z 1 bis 6: Einschlägige Umweltkategorie (`none`, wenn kein Umweltbezug nach Z 1 bis 6). -/
  kategorie : Option UmweltinfoKategorie
  /-- Lesart nach VwGH 99/04/0042 (zu § 2 vor der Novelle 2005): Nur eine abstrakte rechtliche
      Qualifikation ohne konkreten Umweltinhalt (der Rechtssatz nennt die Gewerbsmäßigkeit und das Vorliegen
      einer Betriebsanlagengenehmigung, ohne Frage nach Umweltauflagen); die Verallgemeinerung ist Analogie
      (Wertung, Voreinstellung `Wertung.offen`). -/
  blossAbstrakteRechtsfrage : Wertung := .offen
  /-- § 3 Abs 1 Eingangssatz, VwGH Ra 2022/07/0216: Angelegenheit der Bundesgesetzgebung
      (Kompetenz- und Sachverhaltsfrage nach Art 10 bis 15 B-VG, daher bewusst `Bool`). -/
  bundeskompetenz : Bool := true
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Gegenstand`: `g'` verfeinert `g`, wenn die Sachverhalts- und Kompetenzfelder
    übereinstimmen und die Wertung `blossAbstrakteRechtsfrage` verfeinert wird (`Wertung.Verfeinert`). -/
def Gegenstand.Verfeinert (g g' : Gegenstand) : Prop :=
  g.materielleForm = g'.materielleForm ∧
  g.kategorie = g'.kategorie ∧
  g.bundeskompetenz = g'.bundeskompetenz ∧
  Wertung.Verfeinert g.blossAbstrakteRechtsfrage g'.blossAbstrakteRechtsfrage

/-- § 2 UIG mit VwGH 99/04/0042: Handelt es sich um eine Umweltinformation im Sinn des UIG (`Wertung`)?
    Kleene-„und“ aus materieller Form / Kategorie und `Wertung.nicht blossAbstrakteRechtsfrage`. Fehlt die
    materielle Form oder eine Kategorie, steht `Wertung.nein` auch bei offener Wertung fest; liegt beides vor
    und ist `blossAbstrakteRechtsfrage` offen, bleibt das Ergebnis ehrlich `Wertung.offen`. -/
def istUmweltinformation (g : Gegenstand) : Wertung :=
  Wertung.und (Wertung.ofBool (g.materielleForm && g.kategorie.isSome))
    (Wertung.nicht g.blossAbstrakteRechtsfrage)

/-- **Satz (Monotonie von `istUmweltinformation`):** Verfeinert `g'` den Gegenstand `g`, verfeinert sich das
    Ergebnis von `istUmweltinformation`. -/
theorem istUmweltinformation_mono {g g' : Gegenstand} (h : g.Verfeinert g') :
    Wertung.Verfeinert (istUmweltinformation g) (istUmweltinformation g') := by
  rcases h with ⟨hm, hk, _, hb⟩
  unfold istUmweltinformation
  rw [hm, hk]
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono hb)

/-- **Satz (bestimmt bleibt bestimmt, `istUmweltinformation`):** Steht `istUmweltinformation g` bereits fest
    (nicht `Wertung.offen`, z. B. mangels materieller Form oder mangels Umweltkategorie), ändert jede
    Verfeinerung von `blossAbstrakteRechtsfrage` das Ergebnis nicht. -/
theorem istUmweltinformation_bestimmt_bleibt {g g' : Gegenstand} (h : g.Verfeinert g')
    (hb : istUmweltinformation g ≠ .offen) :
    istUmweltinformation g' = istUmweltinformation g :=
  (Wertung.gleich_wenn_bestimmt (istUmweltinformation_mono h) hb).symm

/-- Lesart nach VwGH 99/04/0042 (Definitionssatz, entfaltet `istUmweltinformation`): Ist
    `blossAbstrakteRechtsfrage = Wertung.ja`, liegt nach dieser Lesart keine Umweltinformation vor
    (`Wertung.nein`). -/
theorem bloss_formale_rechtsfrage_keine_umweltinfo (g : Gegenstand)
    (h : g.blossAbstrakteRechtsfrage = .ja) :
    istUmweltinformation g = .nein := by
  unfold istUmweltinformation
  rw [h]
  cases Wertung.ofBool (g.materielleForm && g.kategorie.isSome) <;> rfl

/-- Definitionssatz zu § 2 Z 3 UIG, VwGH Ra 2019/07/0021: Eine in materieller Form vorliegende Information der
    Kategorie `z3Massnahmen` (dazu zählen nach dem Rechtssatz Politiken und legistische Vorhaben) ist unter der
    Wertung `blossAbstrakteRechtsfrage := Wertung.nein` eine Umweltinformation (`Wertung.ja`). Ob der Gegenstand
    die Auswirkung auf Umweltbestandteile hat, die Z 3 verlangt, ist mit der Wahl der Kategorie vorausgesetzt
    (Parameter). -/
theorem politiken_z3_erfasst :
    istUmweltinformation { materielleForm := true, kategorie := some .z3Massnahmen,
                           blossAbstrakteRechtsfrage := .nein, bundeskompetenz := true } = .ja := by
  decide

/-- Eine natürliche oder juristische Person des Privatrechts (§ 3 Abs 1 Z 4, Abs 2, Abs 3 UIG).
    Die Wertungsfragen (`umweltOeffentlicheAufgabe`, `unterAufsicht`, `vermutungWiderlegt`,
    `sonstBeherrschenderEinfluss`) sind `Wertung` ohne stille Entscheidung; Anteilswerte (`Nat`) und
    `boersennotiertOderAbhaengig` (Sachverhaltsfrage zum Vergleich mit § 13 Abs 3 IFG) bleiben `Nat` bzw. `Bool`. -/
structure PrivatStelle where
  /-- § 3 Abs 1 Z 4: Übt im Zusammenhang mit der Umwelt öffentliche Aufgaben aus oder erbringt
      öffentliche Dienstleistungen (Wertung ohne Voreinstellung). -/
  umweltOeffentlicheAufgabe : Wertung
  /-- § 3 Abs 2 Z 1: Unterliegt dabei der Aufsicht einer Stelle nach Z 1 bis 3 (Wertung, Voreinstellung
      `Wertung.offen`). -/
  unterAufsicht : Wertung := .offen
  /-- § 3 Abs 3 Z 1: Unmittelbarer oder mittelbarer Anteil am gezeichneten Kapital in ganzen Prozent. -/
  kapitalAnteilVH : Nat := 0
  /-- § 3 Abs 3 Z 2: Unmittelbarer oder mittelbarer Anteil an den Stimmrechten in ganzen Prozent. -/
  stimmrechtAnteilVH : Nat := 0
  /-- § 3 Abs 3 Z 3: Von öffentlichen Stellen bestellbare Organmitglieder. -/
  bestellbareOrganmitglieder : Nat := 0
  /-- § 3 Abs 3 Z 3: Gesamtzahl der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans. -/
  organmitgliederGesamt : Nat := 0
  /-- § 3 Abs 3: Widerlegung der gesetzlichen Vermutung beherrschenden Einflusses trotz Mehrheit
      (Wertung, Voreinstellung `Wertung.offen`). -/
  vermutungWiderlegt : Wertung := .offen
  /-- § 3 Abs 2 Z 2: Anderweitig gegebener beherrschender Einfluss (Eigentum, Beteiligung, Vorschriften;
      Wertung, Voreinstellung `Wertung.offen`). -/
  sonstBeherrschenderEinfluss : Wertung := .offen
  /-- Zum Vergleich mit § 13 Abs 3 IFG: Börsennotierte Gesellschaft oder von einer solchen beherrscht
      (Sachverhaltsfrage, daher bewusst `Bool`). Das UIG kennt diese Ausnahme nicht. -/
  boersennotiertOderAbhaengig : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `PrivatStelle`: `p'` verfeinert `p`, wenn alle Tatsachenfelder übereinstimmen und
    jede Wertung von `p'` die entsprechende Wertung von `p` verfeinert. -/
def PrivatStelle.Verfeinert (p p' : PrivatStelle) : Prop :=
  p.kapitalAnteilVH = p'.kapitalAnteilVH ∧
  p.stimmrechtAnteilVH = p'.stimmrechtAnteilVH ∧
  p.bestellbareOrganmitglieder = p'.bestellbareOrganmitglieder ∧
  p.organmitgliederGesamt = p'.organmitgliederGesamt ∧
  p.boersennotiertOderAbhaengig = p'.boersennotiertOderAbhaengig ∧
  Wertung.Verfeinert p.umweltOeffentlicheAufgabe p'.umweltOeffentlicheAufgabe ∧
  Wertung.Verfeinert p.unterAufsicht p'.unterAufsicht ∧
  Wertung.Verfeinert p.vermutungWiderlegt p'.vermutungWiderlegt ∧
  Wertung.Verfeinert p.sonstBeherrschenderEinfluss p'.sonstBeherrschenderEinfluss

/-- § 3 Abs 3 UIG: Vermutung der Ausübung eines beherrschenden Einflusses (Mehrheit = streng über 50 %
    bzw. streng mehr als die Hälfte der Organmitglieder; reine Schwellenrechnung über die Tatsachenfelder). -/
def beherrschenderEinflussVermutet (p : PrivatStelle) : Bool :=
  decide (50 < p.kapitalAnteilVH) ||
  decide (50 < p.stimmrechtAnteilVH) ||
  (decide (0 < p.organmitgliederGesamt) &&
    decide (p.organmitgliederGesamt < 2 * p.bestellbareOrganmitglieder))

/-- § 3 Abs 2 UIG: Kontrolle im Sinn des § 3 Abs 1 Z 4 UIG (Kleene-Verknüpfung aus Aufsicht, sonstigem
    beherrschendem Einfluss und unwiderlegter Vermutung nach Abs 3). Ist eine der Alternativen `Wertung.ja`
    (z. B. unwiderlegte Kapitalmehrheit), steht `Wertung.ja` auch bei offenen anderen Alternativen fest;
    fehlt die Vermutung und bleiben Aufsicht oder sonstiger Einfluss `Wertung.offen`, bleibt das Ergebnis
    ehrlich `Wertung.offen`. -/
def kontrolle (p : PrivatStelle) : Wertung :=
  Wertung.oder
    (Wertung.oder p.unterAufsicht p.sonstBeherrschenderEinfluss)
    (Wertung.und (Wertung.ofBool (beherrschenderEinflussVermutet p)) (Wertung.nicht p.vermutungWiderlegt))

/-- **Satz (Monotonie von `kontrolle`):** Verfeinert `p'` die private Stelle `p`, verfeinert sich `kontrolle`. -/
theorem kontrolle_mono {p p' : PrivatStelle} (h : p.Verfeinert p') :
    Wertung.Verfeinert (kontrolle p) (kontrolle p') := by
  rcases h with ⟨hk, hs, hb, ho, _, _, ha, hv, hse⟩
  have hverm : beherrschenderEinflussVermutet p = beherrschenderEinflussVermutet p' := by
    simp [beherrschenderEinflussVermutet, hk, hs, hb, ho]
  unfold kontrolle
  rw [hverm]
  exact Wertung.oder_mono (Wertung.oder_mono ha hse)
    (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono hv))

/-- **Satz (bestimmt bleibt bestimmt, `kontrolle`):** Steht `kontrolle p` bereits fest (nicht `Wertung.offen`),
    ändert jede Verfeinerung offener Wertungen von `p` das Ergebnis nicht. -/
theorem kontrolle_bestimmt_bleibt {p p' : PrivatStelle} (h : p.Verfeinert p')
    (hb : kontrolle p ≠ .offen) :
    kontrolle p' = kontrolle p :=
  (Wertung.gleich_wenn_bestimmt (kontrolle_mono h) hb).symm

/-- Organisatorisch erfasste Stellen nach § 3 Abs 1 Z 1 bis 4 UIG. -/
inductive Stelle where
  /-- § 3 Abs 1 Z 1: Verwaltungsbehörden (des Bundes oder eines Landes) und unter deren sachlicher
      Aufsicht stehende Verwaltungsorgane samt gesetzlich eingerichteten Beratungsorganen (`landesorgan` ist
      eine organisatorische Sachverhaltsfrage, daher bewusst `Bool`). -/
  | behoerdeOderAufsichtsorgan (landesorgan : Bool)
  /-- § 3 Abs 1 Z 2: Organe von Gebietskörperschaften bei Aufgaben der Privatwirtschaftsverwaltung des
      Bundes. -/
  | privatwirtschaftBund
  /-- § 3 Abs 1 Z 3: Juristische Personen öffentlichen Rechts (Übertragung durch Gesetz, umweltbezogene
      Aufgaben/Dienstleistungen; `umweltAufgabeUebertragen` als `Wertung` ohne Voreinstellung). -/
  | juristischePersonOeffentlich (umweltAufgabeUebertragen : Wertung)
  /-- § 3 Abs 1 Z 4: Natürliche oder juristische Person privaten Rechts unter Kontrolle. -/
  | privat (p : PrivatStelle)
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Stelle`: verfeinert die enthaltenen Wertungen bei gleicher Stellenart. -/
def Stelle.Verfeinert : Stelle → Stelle → Prop
  | .behoerdeOderAufsichtsorgan l, .behoerdeOderAufsichtsorgan l' => l = l'
  | .privatwirtschaftBund, .privatwirtschaftBund => True
  | .juristischePersonOeffentlich w, .juristischePersonOeffentlich w' => Wertung.Verfeinert w w'
  | .privat p, .privat p' => p.Verfeinert p'
  | _, _ => False

/-- § 3 Abs 1 UIG: Ist die Stelle hinsichtlich dieses Gegenstands nach dem UIG informationspflichtig
    (`Wertung`)? Verlangt stets `bundeskompetenz = true` (VwGH Ra 2022/07/0216); ohne Bundeskompetenz steht
    `Wertung.nein` unabhängig von allen Wertungen der Stelle fest. -/
def informationspflichtig (s : Stelle) (bundeskompetenz : Bool) : Wertung :=
  if !bundeskompetenz then .nein
  else match s with
    | .behoerdeOderAufsichtsorgan _ => .ja
    | .privatwirtschaftBund => .ja
    | .juristischePersonOeffentlich b => b
    | .privat p => Wertung.und p.umweltOeffentlicheAufgabe (kontrolle p)

/-- **Satz (Monotonie von `informationspflichtig`):** Verfeinert `s'` die Stelle `s`, verfeinert sich das
    Ergebnis von `informationspflichtig`. -/
theorem informationspflichtig_mono {s s' : Stelle} (bk : Bool) (h : s.Verfeinert s') :
    Wertung.Verfeinert (informationspflichtig s bk) (informationspflichtig s' bk) := by
  cases bk with
  | false => exact Wertung.verfeinert_refl _
  | true =>
      cases s <;> cases s' <;> simp [Stelle.Verfeinert] at h
      · exact Wertung.verfeinert_refl _
      · exact Wertung.verfeinert_refl _
      · exact h
      · exact Wertung.und_mono h.2.2.2.2.2.1 (kontrolle_mono h)

/-- **Satz (bestimmt bleibt bestimmt, `informationspflichtig`):** Steht `informationspflichtig s bk` bereits fest
    (nicht `Wertung.offen`), ändert jede Verfeinerung offener Wertungen von `s` das Ergebnis nicht. -/
theorem informationspflichtig_bestimmt_bleibt {s s' : Stelle} (bk : Bool) (h : s.Verfeinert s')
    (hb : informationspflichtig s bk ≠ .offen) :
    informationspflichtig s' bk = informationspflichtig s bk :=
  (Wertung.gleich_wenn_bestimmt (informationspflichtig_mono bk h) hb).symm

/-- § 3 Abs 3 Z 1 UIG: Grenze für die Kapitalmehrheit liegt bei streng über 50 vH (anders als die
    50-vH-Schwelle in Art 22a Abs 3 Z 1 B-VG / § 14 Abs 1 Z 1 IFG): 50 vH vermutet keinen
    beherrschenden Einfluss, 51 vH vermutet ihn (`umweltOeffentlicheAufgabe := Wertung.ja` gesetzt, wirkt auf
    `beherrschenderEinflussVermutet` nicht). -/
theorem kapitalmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := .ja }
    beherrschenderEinflussVermutet { basis with kapitalAnteilVH := 50 } = false ∧
    beherrschenderEinflussVermutet { basis with kapitalAnteilVH := 51 } = true := by
  decide

/-- § 3 Abs 3 Z 3 UIG: Grenze bei sechs Organmitgliedern: 3 Bestellungsrechte sind die Hälfte (keine
    Mehrheit), 4 von 6 begründen die Vermutung („mehr als die Hälfte“; `umweltOeffentlicheAufgabe := Wertung.ja`
    gesetzt, wirkt auf `beherrschenderEinflussVermutet` nicht). -/
theorem organmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := .ja, organmitgliederGesamt := 6 }
    beherrschenderEinflussVermutet { basis with bestellbareOrganmitglieder := 3 } = false ∧
    beherrschenderEinflussVermutet { basis with bestellbareOrganmitglieder := 4 } = true := by
  decide

/-- Definitionssatz zu § 3 Abs 1 Einleitungssatz UIG: Fehlt die Bundesgesetzgebungskompetenz, ist das
    Bundes-UIG nicht anwendbar (`Wertung.nein`, auch bei offenen Wertungen in `s`). VwGH Ra 2022/07/0216 bestätigt
    den Anknüpfungspunkt; was bei fehlender Bundeskompetenz gilt, sagt der Rechtssatz nicht. -/
theorem ohne_bundeskompetenz_nicht_uig (s : Stelle) :
    informationspflichtig s false = .nein := by
  simp [informationspflichtig]

/-- Befund (VwGH Ra 2022/07/0216 L01): Auch ein organisatorisch landesgesetzliches Verwaltungsorgan ist
    nach § 3 Abs 1 Z 1 UIG informationspflichtig (`Wertung.ja`), sobald die Information Bundessache betrifft. Im
    Modell hat das Feld `landesorgan` keine Wirkung; das ist die Aussage des Rechtssatzes (der Satz entfaltet
    `informationspflichtig`). -/
theorem landesorgan_mit_bundeskompetenz_pflichtig :
    informationspflichtig (.behoerdeOderAufsichtsorgan true) true = .ja ∧
    informationspflichtig (.behoerdeOderAufsichtsorgan true) false = .nein := by
  decide

/-- Befund (§ 3 Abs 1 Z 4 UIG vs. § 13 Abs 3 IFG): Ein börsennotiertes Energie- oder Verkehrsunternehmen
    unter mehrheitlicher öffentlicher Kapitalbeteiligung (60 vH) mit Umwelt-Dienstleistung in
    Bundessache ist nach § 13 Abs 3 IFG ausgenommen, nach § 3 Abs 1 Z 4 UIG jedoch
    informationspflichtig (`Wertung.ja`), unter den ausdrücklichen Wertungsannahmen
    `umweltOeffentlicheAufgabe := Wertung.ja` und `vermutungWiderlegt := Wertung.nein` (Aufsicht und sonstiger
    beherrschender Einfluss bleiben `Wertung.offen`, weil die unwiderlegte Kapitalmehrheit genügt). Auf der
    UIG-Seite wirkt nur, dass `boersennotiertOderAbhaengig` dort keine Rolle spielt (der Wortlaut kennt keine
    Börsenausnahme); die IFG-Seite folgt aus § 13 Abs 3 IFG. -/
theorem boersennotiert_unter_uig_trotz_ifg_ausnahme :
    let uigPrivat : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 60,
        vermutungWiderlegt := .nein, boersennotiertOderAbhaengig := true }
    let ifgPrivat : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
        beteiligungVH := 60, boersennotiertOderAbhaengig := true }
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgPrivat = false ∧
    informationspflichtig (.privat uigPrivat) true = .ja := by
  decide

/-- Befund (Art 22a Abs 3 Z 1 B-VG vs. § 3 Abs 3 Z 1 UIG): Bei genau 50 vH Beteiligung unter
    Rechnungshofkontrolle greift das IFG bereits über die 50-vH-Regel; im UIG reicht ein bloßer
    50-vH-Kapitalanteil für die gesetzliche Vermutung des § 3 Abs 3 Z 1 noch nicht (erst ab 51 vH). Bleiben
    `unterAufsicht` und `sonstBeherrschenderEinfluss` offen (`Wertung.offen`), liefert `informationspflichtig`
    ehrlich `Wertung.offen`; erst unter den ausdrücklichen Wertungsannahmen `unterAufsicht := Wertung.nein` und
    `sonstBeherrschenderEinfluss := Wertung.nein` (bei `umweltOeffentlicheAufgabe := Wertung.ja`) ergibt sich
    `Wertung.nein`. -/
theorem fuenfzig_prozent_ifg_vs_uig :
    let ifg50 : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 50 }
    let uig50Offen : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 50 }
    let uig50OhneKontrolle : PrivatStelle :=
      { uig50Offen with unterAufsicht := .nein, sonstBeherrschenderEinfluss := .nein }
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifg50 = true ∧
    informationspflichtig (.privat uig50Offen) true = .offen ∧
    informationspflichtig (.privat uig50OhneKontrolle) true = .nein := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang von `informationspflichtig` (`Wertung.ja`, `Wertung.nein`, `Wertung.offen`)
    und jede Variante von `Stelle` wird erreicht; außerdem Anwendung von `istUmweltinformation_bestimmt_bleibt`
    und `informationspflichtig_bestimmt_bleibt`. -/
example :
    informationspflichtig (.behoerdeOderAufsichtsorgan false) true = .ja ∧
    informationspflichtig .privatwirtschaftBund true = .ja ∧
    informationspflichtig (.juristischePersonOeffentlich .ja) true = .ja ∧
    informationspflichtig (.juristischePersonOeffentlich .nein) true = .nein ∧
    informationspflichtig (.juristischePersonOeffentlich .offen) true = .offen ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := .nein, unterAufsicht := .ja }) true = .nein ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := .ja, unterAufsicht := .ja }) true = .ja ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 60 }) true = .offen ∧
    istUmweltinformation { kategorie := some .z1Umweltbestandteile } = .offen ∧
    istUmweltinformation { kategorie := none } = .nein := by
  decide

/-- Nicht-Leerheit der Annahmen von `istUmweltinformation_bestimmt_bleibt`: Fehlt eine Kategorie (`none`), bleibt
    `istUmweltinformation` bei jeder Entscheidung von `blossAbstrakteRechtsfrage` unverändert `Wertung.nein`. -/
example :
    istUmweltinformation { kategorie := none, blossAbstrakteRechtsfrage := .nein } =
    istUmweltinformation { kategorie := none } :=
  istUmweltinformation_bestimmt_bleibt
    ⟨rfl, rfl, rfl, Wertung.offen_verfeinert _⟩ (by decide)

/-- Nicht-Leerheit der Annahmen von `kontrolle_bestimmt_bleibt`: Liegt Aufsicht (`unterAufsicht := Wertung.ja`)
    vor, steht `kontrolle = Wertung.ja` fest, auch wenn `sonstBeherrschenderEinfluss` und `vermutungWiderlegt`
    später entschieden werden. -/
example :
    let pOffen : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .offen, unterAufsicht := .ja }
    let pEntschieden : PrivatStelle :=
      { pOffen with sonstBeherrschenderEinfluss := .nein, vermutungWiderlegt := .ja }
    kontrolle pEntschieden = kontrolle pOffen :=
  kontrolle_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, rfl, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
      Wertung.offen_verfeinert _, Wertung.offen_verfeinert _⟩ (by decide)

/-- Nicht-Leerheit der Annahmen von `informationspflichtig_bestimmt_bleibt`: Ist die Kapitalmehrheit (60 vH)
    unwiderlegt (`vermutungWiderlegt := Wertung.nein`) und liegt eine Umweltaufgabe vor (`Wertung.ja`), steht
    `Wertung.ja` unabhängig von `unterAufsicht` und `sonstBeherrschenderEinfluss` fest. -/
example :
    let pOffen : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .ja, kapitalAnteilVH := 60, vermutungWiderlegt := .nein }
    let pEntschieden : PrivatStelle :=
      { pOffen with unterAufsicht := .nein, sonstBeherrschenderEinfluss := .nein }
    informationspflichtig (.privat pEntschieden) true = informationspflichtig (.privat pOffen) true :=
  informationspflichtig_bestimmt_bleibt true
    ⟨rfl, rfl, rfl, rfl, rfl, Wertung.verfeinert_refl _, Wertung.offen_verfeinert _,
      Wertung.verfeinert_refl _, Wertung.offen_verfeinert _⟩ (by decide)

/-! ## Vertiefung § 2 UIG: Fortgeltung von VwGH 99/04/0042 unter dem heutigen § 2 Z 3 -/

/-- Fallgruppen von Anfragen zu Verwaltungsakten, Bescheiden und Stellungnahmen nach § 2 UIG in der
    Rechtsprechung des VwGH seit BGBl. I Nr. 6/2005 (Ra 2019/04/0120, Ra 2022/04/0089, Ra 2023/10/0032,
    Ro 2017/07/0004, Ro 2023/02/0016, Ro 2024/02/0003). `auswirkungNichtNurHypothetisch` ist als Wertung
    (`Wertung`) ohne Voreinstellung geführt. -/
inductive VerwaltungsaktAnfrage where
  /-- Bloße Frage, ob eine Betriebsanlagengenehmigung nach §§ 74 f GewO 1994 vorliegt (VwGH 99/04/0042;
      fortgeführt unter dem geltenden § 2 UIG in Ra 2019/04/0120 L06 und Ra 2023/10/0032 L05). -/
  | nurExistenzBetriebsanlagengenehmigung
  /-- Bloße Frage, ob eine Tätigkeit gewerbsmäßig ausgeübt wird (VwGH 99/04/0042 noch zu § 2 UIG vor
      BGBl. I Nr. 6/2005; Übertragung auf den geltenden § 2 UIG ist Analogie). -/
  | nurGewerbsmaessigkeit
  /-- Bloße Frage, ob ein behördlicher Auftrag vorliegt, ohne Bezug auf dessen Umweltinhalt
      (VwGH Ra 2022/04/0089 L11). -/
  | nurExistenzBehoerdlicherAuftrag
  /-- Anzahl eingeleiteter oder erledigter Verwaltungsstrafverfahren bzw. verhängter Verwaltungsstrafen
      (VwGH Ra 2019/04/0120 L08). -/
  | anzahlVerwaltungsstrafverfahren
  /-- Anerkennungsbescheid einer Umweltorganisation nach § 19 Abs 7 UVP-G 2000 (bloße Formalparteistellung,
      VwGH Ro 2017/07/0004 J02). -/
  | uvpAnerkennungsbescheid
  /-- Pauschale Liste verhängter Tierhalteverbote nach § 39 TSchG ohne Bezug zu konkretem Tier oder konkreter
      Tierart (VwGH Ro 2024/02/0003 J04 nahm dabei nur eine Vertretbarkeitsprüfung vor: keine Fehlbeurteilung
      des VwG). -/
  | pauschaleTierhalteverbote
  /-- Inhaltliche Feststellungen eines Genehmigungsbescheids (etwa nach §§ 77 oder 81 GewO 1994 zu Emissionen
      oder Umweltschutzauflagen; VwGH 99/04/0042, Ra 2019/04/0120 L07). Die Übertragung des Ausschlusses bloß
      rein hypothetischer Auswirkungen aus Ra 2022/04/0089 L06 (dort zu Faktoren nach § 2 Z 2) auf Z-3-Bescheide
      ist Analogie; `auswirkungNichtNurHypothetisch` ist eine `Wertung` ohne Voreinstellung. -/
  | bescheidInhaltMitUmweltbezug (auswirkungNichtNurHypothetisch : Wertung)
  /-- Stellungnahmen (auch von Ministerien oder Beteiligten) oder Politiken nach § 2 Z 3 UIG
      (VwGH Ra 2019/07/0021 L01, Ro 2023/02/0016 J04 und J05). Die Ausdehnung des Ausschlusses bloß rein
      hypothetischer Auswirkungen aus Ra 2022/04/0089 L06 (dort nur zu Faktoren nach § 2 Z 2) auf Maßnahmen und
      Stellungnahmen nach § 2 Z 3 ist Analogie; `auswirkungNichtNurHypothetisch` ist eine `Wertung` ohne
      Voreinstellung. -/
  | stellungnahmeOderPolitik (auswirkungNichtNurHypothetisch : Wertung)
  /-- Sonstige bloß formale Rechtsfrage außerhalb der ausdrücklich entschiedenen VwGH-Fallgruppen (Analogie). -/
  | sonstigeFormaleRechtsfrage
  deriving DecidableEq, Repr

/-- Ehrlicher Ergebnistyp für die Einordnung nach § 2 UIG: unterscheidet entschiedene Fälle von einer bloßen
    Analogie oder einer offenen Wertung (`offen`). -/
inductive UmweltinfoEinordnung where
  /-- Umweltinformation nach § 2 UIG liegt vor. -/
  | umweltinformation
  /-- Keine Umweltinformation nach § 2 UIG (nach der Rechtsprechung des VwGH). -/
  | keineUmweltinformation
  /-- Offen: entweder jenseits der unter dem geltenden § 2 UIG entschiedenen Fallgruppen (Analogie) oder
      weil die Wertung `auswirkungNichtNurHypothetisch` nicht entschieden (`Wertung.offen`) ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2 UIG mit VwGH Ra 2019/04/0120, Ra 2022/04/0089, Ra 2023/10/0032, Ro 2017/07/0004, Ro 2023/02/0016 und
    Ro 2024/02/0003: Einordnung von Anfragen zu Verwaltungsakten und Stellungnahmen. Fehlt die materielle Form
    (§ 2 Eingangssatz; Sachverhaltsfrage, `Bool`), liegt keine Umweltinformation vor; ist
    `auswirkungNichtNurHypothetisch = Wertung.offen`, liefert die Funktion ehrlich `UmweltinfoEinordnung.offen`. -/
def bewertungVerwaltungsakt (materielleForm : Bool) (a : VerwaltungsaktAnfrage) : UmweltinfoEinordnung :=
  if !materielleForm then .keineUmweltinformation
  else match a with
    | .nurExistenzBetriebsanlagengenehmigung => .keineUmweltinformation
    | .nurGewerbsmaessigkeit => .offen
    | .nurExistenzBehoerdlicherAuftrag => .keineUmweltinformation
    | .anzahlVerwaltungsstrafverfahren => .keineUmweltinformation
    | .uvpAnerkennungsbescheid => .keineUmweltinformation
    | .pauschaleTierhalteverbote => .keineUmweltinformation
    | .bescheidInhaltMitUmweltbezug ausw =>
        match ausw with
        | .ja => .umweltinformation
        | .nein => .keineUmweltinformation
        | .offen => .offen
    | .stellungnahmeOderPolitik ausw =>
        match ausw with
        | .ja => .umweltinformation
        | .nein => .keineUmweltinformation
        | .offen => .offen
    | .sonstigeFormaleRechtsfrage => .offen

/-- **Satz (bestimmt bleibt bestimmt, `bewertungVerwaltungsakt`):** Fehlt die materielle Form (§ 2 Eingangssatz),
    ergibt `bewertungVerwaltungsakt` unabhängig von der Wertung `auswirkungNichtNurHypothetisch` stets
    `keineUmweltinformation`; bei materieller Form bleibt `Wertung.offen` ehrlich `UmweltinfoEinordnung.offen`. -/
theorem bewertungVerwaltungsakt_offen_und_ohne_form (w : Wertung) :
    bewertungVerwaltungsakt false (.bescheidInhaltMitUmweltbezug w) = .keineUmweltinformation ∧
    bewertungVerwaltungsakt false (.stellungnahmeOderPolitik w) = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true (.bescheidInhaltMitUmweltbezug .offen) = .offen ∧
    bewertungVerwaltungsakt true (.stellungnahmeOderPolitik .offen) = .offen := by
  cases w <;> decide

/-- Definitionssatz zu VwGH Ra 2019/04/0120 L06 und L07, Ra 2023/10/0032 L05, Ra 2022/04/0089 L11 (entfaltet
    `bewertungVerwaltungsakt`): Unter dem heutigen § 2 UIG (nach BGBl. I Nr. 6/2005) gilt die Linie aus
    99/04/0042 für die Existenzfrage weiter: Die bloße Frage nach der Existenz einer Betriebsanlagengenehmigung
    oder eines behördlichen Auftrags ist keine Umweltinformation; die inhaltlichen Feststellungen des
    Genehmigungsbescheids (Emissionen, Auflagen) sind es unter der Wertungsannahme
    `auswirkungNichtNurHypothetisch := Wertung.ja` dagegen. -/
theorem existenz_vs_inhalt_genehmigung :
    bewertungVerwaltungsakt true .nurExistenzBetriebsanlagengenehmigung = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .nurExistenzBehoerdlicherAuftrag = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true (.bescheidInhaltMitUmweltbezug .ja) = .umweltinformation := by
  decide

/-- Definitionssatz (Analogie zu VwGH Ra 2022/04/0089 L06, der den Ausschluss bloß rein hypothetischer
    Auswirkungen für Faktoren nach § 2 Z 2 UIG ausspricht; Übertragung auf Maßnahmen/Bescheide/Stellungnahmen
    nach § 2 Z 3 ist Analogie): Wirken sich diese nur rein hypothetisch auf Umweltbestandteile aus
    (`auswirkungNichtNurHypothetisch := Wertung.nein`), ordnet `bewertungVerwaltungsakt` sie als
    `keineUmweltinformation` ein. -/
theorem rein_hypothetisch_keine_umweltinfo (m : Bool) :
    bewertungVerwaltungsakt m (.bescheidInhaltMitUmweltbezug .nein) = .keineUmweltinformation ∧
    bewertungVerwaltungsakt m (.stellungnahmeOderPolitik .nein) = .keineUmweltinformation := by
  cases m <;> decide

/-- Definitionssatz (Analogiegrenze): Jenseits der unter dem geltenden § 2 UIG entschiedenen VwGH-Fallgruppen
    liefert `bewertungVerwaltungsakt` für sonstige bloß formale Rechtsfragen sowie die Gewerbsmäßigkeitsfrage
    (Analogie zu 99/04/0042) in materieller Form ehrlich `UmweltinfoEinordnung.offen` statt
    `keineUmweltinformation`. -/
theorem formale_rechtsfrage_jenseits_judikatur_offen :
    bewertungVerwaltungsakt true .sonstigeFormaleRechtsfrage = .offen ∧
    bewertungVerwaltungsakt true .nurGewerbsmaessigkeit = .offen := by
  decide

/-! ## Vertiefung § 3 Abs 1 Z 4 und Abs 3 UIG: Stimmrechte, Beteiligungsketten und Börsennotierung -/

/-- § 3 Abs 3 Z 2 UIG: Beidseitige Grenzabsicherung der Stimmrechtsmehrheit: 50 vH begründet die Vermutung
    nicht, 51 vH begründet sie (`umweltOeffentlicheAufgabe := Wertung.ja` gesetzt, wirkt auf
    `beherrschenderEinflussVermutet` nicht). -/
theorem stimmrechtsmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := .ja }
    beherrschenderEinflussVermutet { basis with stimmrechtAnteilVH := 50 } = false ∧
    beherrschenderEinflussVermutet { basis with stimmrechtAnteilVH := 51 } = true := by
  decide

/-- Lesarten für die gesetzliche **Vermutung** bei „mittelbar“ in § 3 Abs 3 Z 1 UIG in einer zweistufigen
    Beteiligungskette (öffentliche Stelle hält `stufe1VH` vH an einer Holding, diese hält `stufe2VH` vH an der
    Tochtergesellschaft). Unberührt bleibt die Kontrolle nach § 3 Abs 2 Z 2 UIG (tatsächlicher mittelbarer
    beherrschender Einfluss, nach gesellschaftsrechtlicher Lesart bei 60 vH × 60 vH regelmäßig gegeben, im Modell Wertung
    `sonstBeherrschenderEinfluss`). Mangels VwGH-Rechtsprechung zu „mittelbar“ in § 3 Abs 3 UIG steht neben der
    Mehrheitsketten-Lesart die unbelegte Gegenlesart des durchgerechneten Anteils. -/
inductive KettenLesart where
  /-- Gesellschaftsrechtliche Mehrheitskette: Die Vermutung des § 3 Abs 3 Z 1 greift, wenn auf jeder Stufe eine
      Mehrheit (streng über 50 vH) besteht. -/
  | mehrheitskette
  /-- Unbelegte Gegenlesart (durchgerechneter Kapitalanteil): Die Vermutung des § 3 Abs 3 Z 1 greift erst, wenn
      das Produkt der Anteile streng über 50 vH liegt (`5000 < stufe1VH * stufe2VH`, ganzzahlige
      Kreuzmultiplikation ohne Rundungsfehler). -/
  | durchgerechneterAnteil
  deriving DecidableEq, Repr

/-- Vermutung nach § 3 Abs 3 Z 1 UIG in einer zweistufigen Beteiligungskette unter der gewählten `KettenLesart`
    (Anteile jeweils in ganzen Prozentpunkten, gedeckelt auf höchstens 100 vH als Voraussetzung des Aufrufers). -/
def vermutungBeteiligungskette (l : KettenLesart) (stufe1VH stufe2VH : Nat) : Bool :=
  match l with
  | .mehrheitskette => decide (50 < stufe1VH ∧ 50 < stufe2VH)
  | .durchgerechneterAnteil => decide (5000 < stufe1VH * stufe2VH)

/-- Ehrliches Ergebnis der Vermutungsprüfung nach § 3 Abs 3 Z 1 UIG über beide Lesarten. Kontrolle nach
    § 3 Abs 2 Z 2 UIG (tatsächlicher mittelbarer beherrschender Einfluss) bleibt davon unberührt. -/
inductive KettenErgebnis where
  /-- Nach beiden Lesarten greift die Vermutung des § 3 Abs 3 Z 1 (sofern nicht widerlegt). -/
  | vermutet
  /-- Nach keiner der beiden Lesarten greift die Vermutung des § 3 Abs 3 Z 1 (Kontrolle nach § 3 Abs 2 bleibt
      möglich). -/
  | nichtVermutet
  /-- Die Mehrheitsketten-Lesart und die unbelegte Gegenlesart des durchgerechneten Anteils weichen bei der
      Vermutung nach § 3 Abs 3 Z 1 voneinander ab (etwa 60 vH × 60 vH = 36 vH; beherrschender Einfluss nach
      § 3 Abs 2 Z 2 bleibt davon unberührt). -/
  | offen
  deriving DecidableEq, Repr

/-- Prüfung der Vermutung nach § 3 Abs 3 Z 1 UIG in einer zweistufigen Beteiligungskette ohne Vorentscheidung
    zwischen beiden Lesarten. -/
def pruefeBeteiligungskette (stufe1VH stufe2VH : Nat) : KettenErgebnis :=
  let m := vermutungBeteiligungskette .mehrheitskette stufe1VH stufe2VH
  let d := vermutungBeteiligungskette .durchgerechneterAnteil stufe1VH stufe2VH
  if m && d then .vermutet
  else if !m && !d then .nichtVermutet
  else .offen

/-- Befund (§ 3 Abs 3 Z 1 UIG): Bei Anteilen bis 100 vH ist die durchgerechnete Gegenlesart nie weiter als die
    Mehrheitsketten-Lesart: Liegt `stufe1VH * stufe2VH` über 5000, überschreitet jede der beiden Stufen
    notwendig 50 vH. -/
theorem durchgerechnet_impliziert_mehrheitskette (s1 s2 : Nat) (h1 : s1 ≤ 100) (h2 : s2 ≤ 100)
    (hd : vermutungBeteiligungskette .durchgerechneterAnteil s1 s2 = true) :
    vermutungBeteiligungskette .mehrheitskette s1 s2 = true := by
  have hprod : 5000 < s1 * s2 := of_decide_eq_true hd
  have hs1 : 50 < s1 := match Nat.lt_or_ge 50 s1 with
    | .inl h => h
    | .inr h =>
      have : s1 * s2 ≤ 50 * 100 := Nat.mul_le_mul h h2
      by omega
  have hs2 : 50 < s2 := match Nat.lt_or_ge 50 s2 with
    | .inl h => h
    | .inr h =>
      have : s1 * s2 ≤ 100 * 50 := Nat.mul_le_mul h1 h
      by omega
  exact decide_eq_true ⟨hs1, hs2⟩

/-- Beidseitige Grenzabsicherung der durchgerechneten Gegenlesart exakt an der Grenze 5000:
    100 vH × 50 vH = 5000 (genau 50,00 vH) reicht nicht, 100 vH × 51 vH = 5100 (über 5000) begründet die
    Vermutung nach beiden Lesarten (ebenso symmetrisch 50 × 100 gegen 51 × 100). -/
theorem beteiligungskette_durchgerechnet_grenze :
    vermutungBeteiligungskette .durchgerechneterAnteil 100 50 = false ∧
    vermutungBeteiligungskette .durchgerechneterAnteil 100 51 = true ∧
    vermutungBeteiligungskette .durchgerechneterAnteil 50 100 = false ∧
    vermutungBeteiligungskette .durchgerechneterAnteil 51 100 = true ∧
    pruefeBeteiligungskette 100 50 = .nichtVermutet ∧
    pruefeBeteiligungskette 100 51 = .vermutet := by
  decide

/-- Beidseitige Grenzabsicherung der Mehrheitsketten-Lesart einzeln auf jeder der beiden Stufen:
    (50, 60) gegen (51, 60) auf Stufe 1 sowie (60, 50) gegen (60, 51) auf Stufe 2. -/
theorem beteiligungskette_mehrheitskette_grenze :
    vermutungBeteiligungskette .mehrheitskette 50 60 = false ∧
    vermutungBeteiligungskette .mehrheitskette 51 60 = true ∧
    vermutungBeteiligungskette .mehrheitskette 60 50 = false ∧
    vermutungBeteiligungskette .mehrheitskette 60 51 = true ∧
    pruefeBeteiligungskette 50 60 = .nichtVermutet ∧
    pruefeBeteiligungskette 51 60 = .offen ∧
    pruefeBeteiligungskette 60 50 = .nichtVermutet ∧
    pruefeBeteiligungskette 60 51 = .offen := by
  decide

/-- Befund (§ 3 Abs 2 Z 2 und Abs 3 UIG vs. Art 22a Abs 3 Z 3 B-VG / § 13 Abs 3 IFG): Bei einer nicht
    börsennotierten Enkelgesellschaft (60 vH × 60 vH = 36 vH) greift das IFG über Art 22a Abs 3 Z 3 B-VG
    (`weitereStufe`); im UIG bleibt die bloße **Vermutung** des § 3 Abs 3 Z 1 zwischen Mehrheitsketten-Lesart
    und unbelegter durchgerechneter Gegenlesart offen (`KettenErgebnis.offen`), während unter den
    Wertungsannahmen `umweltOeffentlicheAufgabe := Wertung.ja` und `sonstBeherrschenderEinfluss := Wertung.ja`
    (tatsächlicher mittelbarer beherrschender Einfluss nach § 3 Abs 2 Z 2; Aufsicht und Vermutungswiderlegung
    bleiben `Wertung.offen`) die Informationspflicht bejaht wird (`Wertung.ja`). Bei einer börsennotierten
    Tochter schließt § 13 Abs 3 IFG das IFG aus, das UIG kennt diese Ausnahme nicht. -/
theorem beteiligungskette_ifg_vs_uig :
    let ifgEnkel : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, weitereStufe := true }
    let ifgEnkelBoerse : AustrianLawLean.IFG.Pflicht.Privat :=
      { ifgEnkel with boersennotiertOderAbhaengig := true }
    let uigEnkelKontrolliert : PrivatStelle :=
      { umweltOeffentlicheAufgabe := .ja, sonstBeherrschenderEinfluss := .ja }
    vermutungBeteiligungskette .mehrheitskette 60 60 = true ∧
    vermutungBeteiligungskette .durchgerechneterAnteil 60 60 = false ∧
    pruefeBeteiligungskette 60 60 = .offen ∧
    informationspflichtig (.privat uigEnkelKontrolliert) true = .ja ∧
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgEnkel = true ∧
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgEnkelBoerse = false := by
  decide

/-- Nicht-Leerheit der Vertiefungsfunktionen: alle Ausgänge von `bewertungVerwaltungsakt` und
    `pruefeBeteiligungskette` sowie alle Fallgruppen von `VerwaltungsaktAnfrage` werden erreicht. -/
example :
    bewertungVerwaltungsakt false (.bescheidInhaltMitUmweltbezug .ja) = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .nurGewerbsmaessigkeit = .offen ∧
    bewertungVerwaltungsakt true .anzahlVerwaltungsstrafverfahren = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .uvpAnerkennungsbescheid = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .pauschaleTierhalteverbote = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true (.stellungnahmeOderPolitik .ja) = .umweltinformation ∧
    bewertungVerwaltungsakt true (.stellungnahmeOderPolitik .offen) = .offen ∧
    bewertungVerwaltungsakt true .sonstigeFormaleRechtsfrage = .offen ∧
    pruefeBeteiligungskette 80 70 = .vermutet ∧
    pruefeBeteiligungskette 60 60 = .offen ∧
    pruefeBeteiligungskette 40 60 = .nichtVermutet := by
  decide

end AustrianLawLean.UIG.Begriff
