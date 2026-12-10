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
  Im UIG ist zwischen § 3 Abs 2 Z 2 (tatsächlicher mittelbarer beherrschender Einfluss — bei 60 vH × 60 vH
  regelmäßig gegeben, im Modell über `sonstBeherrschenderEinfluss` parametrisiert) und der gesetzlichen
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
(2) Ob eine Angelegenheit in Gesetzgebung Bundessache fällt (Art 10 ff B-VG), ob eine Umweltaufgabe
vorliegt und ob die Vermutung des § 3 Abs 3 widerlegt ist, sind Parameter. (3) Der Anteil oder die Mehrheit
liegt bei einer Stelle nach Abs 1 Z 1 bis 3 (Einleitungssatz des Abs 3); das Modell fragt nicht, bei welcher.
(4) `informationspflichtig = false` heißt: nach den Parametern nicht nachgewiesen, nicht: sicher nicht
pflichtig: Kontrolle nach Abs 2 Z 2 kann auch ohne die Vermutung vorliegen (`sonstBeherrschenderEinfluss`).
(5) Bei zweistufigen Beteiligungsketten (`pruefeBeteiligungskette`) betrifft die Gegenüberstellung allein die
gesetzliche Vermutung des § 3 Abs 3 Z 1 UIG: Neben der gesellschaftsrechtlichen Mehrheitsketten-Lesart
(`KettenLesart.mehrheitskette`) steht als unbelegte Gegenlesart der durchgerechnete Anteil
(`KettenLesart.durchgerechneterAnteil`), da sich im RIS keine VwGH-Rechtsprechung zu „mittelbar“ in § 3 Abs 3
UIG fand. Beherrschender Einfluss nach § 3 Abs 2 Z 2 bleibt davon unberührt möglich.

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

/-- Merkmale einer angefragten Aufzeichnung für die Einordnung nach § 2 UIG. -/
structure Gegenstand where
  /-- § 2 Eingangssatz: Information in schriftlicher, visueller, akustischer, elektronischer oder
      sonstiger materieller Form vorhanden. -/
  materielleForm : Bool := true
  /-- § 2 Z 1 bis 6: Einschlägige Umweltkategorie (`none`, wenn kein Umweltbezug nach Z 1 bis 6). -/
  kategorie : Option UmweltinfoKategorie
  /-- Lesart nach VwGH 99/04/0042 (zu § 2 vor der Novelle 2005): Nur eine abstrakte rechtliche
      Qualifikation ohne konkreten Umweltinhalt (der Rechtssatz nennt die Gewerbsmäßigkeit und das Vorliegen
      einer Betriebsanlagengenehmigung, ohne Frage nach Umweltauflagen); die Verallgemeinerung ist Analogie. -/
  blossAbstrakteRechtsfrage : Bool := false
  /-- § 3 Abs 1 Eingangssatz, VwGH Ra 2022/07/0216: Angelegenheit der Bundesgesetzgebung. -/
  bundeskompetenz : Bool := true
  deriving DecidableEq, Repr

/-- § 2 UIG mit VwGH 99/04/0042: Handelt es sich um eine Umweltinformation im Sinn des UIG? -/
def istUmweltinformation (g : Gegenstand) : Bool :=
  g.materielleForm && g.kategorie.isSome && !g.blossAbstrakteRechtsfrage

/-- Lesart nach VwGH 99/04/0042 (Definitionssatz, entfaltet `istUmweltinformation`): Wer das Feld
    `blossAbstrakteRechtsfrage` setzt, behauptet, dass es nur um die Gewerbsmäßigkeit oder das bloße Vorliegen
    einer Bewilligung ohne Umweltinhalt geht; dann ist es keine Umweltinformation. -/
theorem bloss_formale_rechtsfrage_keine_umweltinfo (g : Gegenstand)
    (h : g.blossAbstrakteRechtsfrage = true) :
    istUmweltinformation g = false := by
  simp [istUmweltinformation, h]

/-- Definitionssatz zu § 2 Z 3 UIG, VwGH Ra 2019/07/0021: Eine in materieller Form vorliegende Information der
    Kategorie `z3Massnahmen` (dazu zählen nach dem Rechtssatz Politiken und legistische Vorhaben) ist eine
    Umweltinformation. Ob der Gegenstand die Auswirkung auf Umweltbestandteile hat, die Z 3 verlangt, ist
    mit der Wahl der Kategorie vorausgesetzt (Parameter). -/
theorem politiken_z3_erfasst :
    istUmweltinformation { materielleForm := true, kategorie := some .z3Massnahmen,
                           blossAbstrakteRechtsfrage := false, bundeskompetenz := true } = true := by
  decide

/-- Eine natürliche oder juristische Person des Privatrechts (§ 3 Abs 1 Z 4, Abs 2, Abs 3 UIG). -/
structure PrivatStelle where
  /-- § 3 Abs 1 Z 4: Übt im Zusammenhang mit der Umwelt öffentliche Aufgaben aus oder erbringt
      öffentliche Dienstleistungen. -/
  umweltOeffentlicheAufgabe : Bool
  /-- § 3 Abs 2 Z 1: Unterliegt dabei der Aufsicht einer Stelle nach Z 1 bis 3. -/
  unterAufsicht : Bool := false
  /-- § 3 Abs 3 Z 1: Unmittelbarer oder mittelbarer Anteil am gezeichneten Kapital in ganzen Prozent. -/
  kapitalAnteilVH : Nat := 0
  /-- § 3 Abs 3 Z 2: Unmittelbarer oder mittelbarer Anteil an den Stimmrechten in ganzen Prozent. -/
  stimmrechtAnteilVH : Nat := 0
  /-- § 3 Abs 3 Z 3: Von öffentlichen Stellen bestellbare Organmitglieder. -/
  bestellbareOrganmitglieder : Nat := 0
  /-- § 3 Abs 3 Z 3: Gesamtzahl der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans. -/
  organmitgliederGesamt : Nat := 0
  /-- § 3 Abs 3: Widerlegung der gesetzlichen Vermutung beherrschenden Einflusses trotz Mehrheit. -/
  vermutungWiderlegt : Bool := false
  /-- § 3 Abs 2 Z 2: Anderweitig gegebener beherrschender Einfluss (Eigentum, Beteiligung,
      Vorschriften). -/
  sonstBeherrschenderEinfluss : Bool := false
  /-- Zum Vergleich mit § 13 Abs 3 IFG: Börsennotierte Gesellschaft oder von einer solchen beherrscht.
      Das UIG kennt diese Ausnahme nicht. -/
  boersennotiertOderAbhaengig : Bool := false
  deriving DecidableEq, Repr

/-- § 3 Abs 3 UIG: Vermutung der Ausübung eines beherrschenden Einflusses (Mehrheit = streng über 50 %
    bzw. streng mehr als die Hälfte der Organmitglieder). -/
def beherrschenderEinflussVermutet (p : PrivatStelle) : Bool :=
  decide (50 < p.kapitalAnteilVH) ||
  decide (50 < p.stimmrechtAnteilVH) ||
  (decide (0 < p.organmitgliederGesamt) &&
    decide (p.organmitgliederGesamt < 2 * p.bestellbareOrganmitglieder))

/-- § 3 Abs 2 UIG: Kontrolle im Sinn des § 3 Abs 1 Z 4 UIG (Aufsicht oder beherrschender Einfluss,
    vermutet nach Abs 3 sofern nicht widerlegt). -/
def kontrolle (p : PrivatStelle) : Bool :=
  p.unterAufsicht ||
  p.sonstBeherrschenderEinfluss ||
  (beherrschenderEinflussVermutet p && !p.vermutungWiderlegt)

/-- Organisatorisch erfasste Stellen nach § 3 Abs 1 Z 1 bis 4 UIG. -/
inductive Stelle where
  /-- § 3 Abs 1 Z 1: Verwaltungsbehörden (des Bundes oder eines Landes) und unter deren sachlicher
      Aufsicht stehende Verwaltungsorgane samt gesetzlich eingerichteten Beratungsorganen. -/
  | behoerdeOderAufsichtsorgan (landesorgan : Bool)
  /-- § 3 Abs 1 Z 2: Organe von Gebietskörperschaften bei Aufgaben der Privatwirtschaftsverwaltung des
      Bundes. -/
  | privatwirtschaftBund
  /-- § 3 Abs 1 Z 3: Juristische Personen öffentlichen Rechts (Übertragung durch Gesetz, umweltbezogene
      Aufgaben/Dienstleistungen). -/
  | juristischePersonOeffentlich (umweltAufgabeUebertragen : Bool)
  /-- § 3 Abs 1 Z 4: Natürliche oder juristische Person privaten Rechts unter Kontrolle. -/
  | privat (p : PrivatStelle)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 UIG: Ist die Stelle hinsichtlich dieses Gegenstands nach dem UIG informationspflichtig?
    Verlangt stets `bundeskompetenz = true` (VwGH Ra 2022/07/0216). -/
def informationspflichtig (s : Stelle) (bundeskompetenz : Bool) : Bool :=
  if !bundeskompetenz then false
  else match s with
    | .behoerdeOderAufsichtsorgan _ => true
    | .privatwirtschaftBund => true
    | .juristischePersonOeffentlich b => b
    | .privat p => p.umweltOeffentlicheAufgabe && kontrolle p

/-- § 3 Abs 3 Z 1 UIG: Grenze für die Kapitalmehrheit liegt bei streng über 50 vH (anders als die
    50-vH-Schwelle in Art 22a Abs 3 Z 1 B-VG / § 14 Abs 1 Z 1 IFG): 50 vH vermutet keinen
    beherrschenden Einfluss, 51 vH vermutet ihn. -/
theorem kapitalmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := true }
    beherrschenderEinflussVermutet { basis with kapitalAnteilVH := 50 } = false ∧
    beherrschenderEinflussVermutet { basis with kapitalAnteilVH := 51 } = true := by
  decide

/-- § 3 Abs 3 Z 3 UIG: Grenze bei sechs Organmitgliedern: 3 Bestellungsrechte sind die Hälfte (keine
    Mehrheit), 4 von 6 begründen die Vermutung („mehr als die Hälfte“). -/
theorem organmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := true, organmitgliederGesamt := 6 }
    beherrschenderEinflussVermutet { basis with bestellbareOrganmitglieder := 3 } = false ∧
    beherrschenderEinflussVermutet { basis with bestellbareOrganmitglieder := 4 } = true := by
  decide

/-- Definitionssatz zu § 3 Abs 1 Einleitungssatz UIG: Fehlt die Bundesgesetzgebungskompetenz, ist das
    Bundes-UIG nicht anwendbar (keine Informationspflicht nach § 3 Abs 1 UIG). VwGH Ra 2022/07/0216 bestätigt
    den Anknüpfungspunkt; was bei fehlender Bundeskompetenz gilt, sagt der Rechtssatz nicht. -/
theorem ohne_bundeskompetenz_nicht_uig (s : Stelle) :
    informationspflichtig s false = false := by
  simp [informationspflichtig]

/-- Befund (VwGH Ra 2022/07/0216 L01): Auch ein organisatorisch landesgesetzliches Verwaltungsorgan ist
    nach § 3 Abs 1 Z 1 UIG informationspflichtig, sobald die Information Bundessache betrifft. Im Modell hat das
    Feld `landesorgan` keine Wirkung; das ist die Aussage des Rechtssatzes (der Satz entfaltet
    `informationspflichtig`). -/
theorem landesorgan_mit_bundeskompetenz_pflichtig :
    informationspflichtig (.behoerdeOderAufsichtsorgan true) true = true ∧
    informationspflichtig (.behoerdeOderAufsichtsorgan true) false = false := by
  decide

/-- Befund (§ 3 Abs 1 Z 4 UIG vs. § 13 Abs 3 IFG): Ein börsennotiertes Energie- oder Verkehrsunternehmen
    unter mehrheitlicher öffentlicher Kapitalbeteiligung (60 vH) mit Umwelt-Dienstleistung in
    Bundessache ist nach § 13 Abs 3 IFG ausgenommen, nach § 3 Abs 1 Z 4 UIG jedoch
    informationspflichtig, sofern die Kontrolle nach § 3 Abs 2 und 3 besteht (hier die Vermutung bei
    Kapitalmehrheit, nicht widerlegt). Auf der UIG-Seite wirkt nur, dass `boersennotiertOderAbhaengig`
    dort keine Rolle spielt (der Wortlaut kennt keine Börsenausnahme); die IFG-Seite folgt aus § 13 Abs 3
    IFG. -/
theorem boersennotiert_unter_uig_trotz_ifg_ausnahme :
    let uigPrivat : PrivatStelle :=
      { umweltOeffentlicheAufgabe := true, kapitalAnteilVH := 60, boersennotiertOderAbhaengig := true }
    let ifgPrivat : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
        beteiligungVH := 60, boersennotiertOderAbhaengig := true }
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgPrivat = false ∧
    informationspflichtig (.privat uigPrivat) true = true := by
  decide

/-- Befund (Art 22a Abs 3 Z 1 B-VG vs. § 3 Abs 3 Z 1 UIG): Bei genau 50 vH Beteiligung unter
    Rechnungshofkontrolle greift das IFG bereits über die 50-vH-Regel; im UIG reicht ein bloßer
    50-vH-Kapitalanteil für die gesetzliche Vermutung des § 3 Abs 3 Z 1 noch nicht (erst ab 51 vH). `false`
    heißt hier: Die Vermutung greift nicht und die Parameter nennen keinen anderen Grund; Aufsicht, Stimmrechts-
    oder Organmehrheit oder sonstiger beherrschender Einfluss nach Abs 2 Z 2 bleiben möglich. -/
theorem fuenfzig_prozent_ifg_vs_uig :
    let ifg50 : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 50 }
    let uig50 : PrivatStelle :=
      { umweltOeffentlicheAufgabe := true, kapitalAnteilVH := 50 }
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifg50 = true ∧
    informationspflichtig (.privat uig50) true = false := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang von `informationspflichtig` und jede Variante von `Stelle` wird
    erreicht. -/
example :
    informationspflichtig (.behoerdeOderAufsichtsorgan false) true = true ∧
    informationspflichtig .privatwirtschaftBund true = true ∧
    informationspflichtig (.juristischePersonOeffentlich true) true = true ∧
    informationspflichtig (.juristischePersonOeffentlich false) true = false ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := false, unterAufsicht := true }) true = false ∧
    informationspflichtig (.privat { umweltOeffentlicheAufgabe := true, unterAufsicht := true }) true = true := by
  decide

/-! ## Vertiefung § 2 UIG: Fortgeltung von VwGH 99/04/0042 unter dem heutigen § 2 Z 3 -/

/-- Fallgruppen von Anfragen zu Verwaltungsakten, Bescheiden und Stellungnahmen nach § 2 UIG in der
    Rechtsprechung des VwGH seit BGBl. I Nr. 6/2005 (Ra 2019/04/0120, Ra 2022/04/0089, Ra 2023/10/0032,
    Ro 2017/07/0004, Ro 2023/02/0016, Ro 2024/02/0003). -/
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
      ist Analogie. -/
  | bescheidInhaltMitUmweltbezug (auswirkungNichtNurHypothetisch : Bool)
  /-- Stellungnahmen (auch von Ministerien oder Beteiligten) oder Politiken nach § 2 Z 3 UIG
      (VwGH Ra 2019/07/0021 L01, Ro 2023/02/0016 J04 und J05). Die Ausdehnung des Ausschlusses bloß rein
      hypothetischer Auswirkungen aus Ra 2022/04/0089 L06 (dort nur zu Faktoren nach § 2 Z 2) auf Maßnahmen und
      Stellungnahmen nach § 2 Z 3 ist Analogie. -/
  | stellungnahmeOderPolitik (auswirkungNichtNurHypothetisch : Bool)
  /-- Sonstige bloß formale Rechtsfrage außerhalb der ausdrücklich entschiedenen VwGH-Fallgruppen (Analogie). -/
  | sonstigeFormaleRechtsfrage
  deriving DecidableEq, Repr

/-- Ehrlicher Ergebnistyp für die Einordnung nach § 2 UIG: unterscheidet entschiedene Fälle von einer bloßen
    Analogie (`offen`). -/
inductive UmweltinfoEinordnung where
  /-- Umweltinformation nach § 2 UIG liegt vor. -/
  | umweltinformation
  /-- Keine Umweltinformation nach § 2 UIG (nach der Rechtsprechung des VwGH). -/
  | keineUmweltinformation
  /-- Jenseits der unter dem geltenden § 2 UIG entschiedenen Fallgruppen bleibt die Verallgemeinerung auf
      formale Rechtsfragen oder Gewerbsmäßigkeit eine Analogie (`offen`). -/
  | offen
  deriving DecidableEq, Repr

/-- § 2 UIG mit VwGH Ra 2019/04/0120, Ra 2022/04/0089, Ra 2023/10/0032, Ro 2017/07/0004, Ro 2023/02/0016 und
    Ro 2024/02/0003: Einordnung von Anfragen zu Verwaltungsakten und Stellungnahmen. Fehlt die materielle Form
    (§ 2 Eingangssatz), liegt nie eine Umweltinformation vor. -/
def bewertungVerwaltungsakt (materielleForm : Bool) (a : VerwaltungsaktAnfrage) : UmweltinfoEinordnung :=
  if !materielleForm then .keineUmweltinformation
  else match a with
    | .nurExistenzBetriebsanlagengenehmigung => .keineUmweltinformation
    | .nurGewerbsmaessigkeit => .offen
    | .nurExistenzBehoerdlicherAuftrag => .keineUmweltinformation
    | .anzahlVerwaltungsstrafverfahren => .keineUmweltinformation
    | .uvpAnerkennungsbescheid => .keineUmweltinformation
    | .pauschaleTierhalteverbote => .keineUmweltinformation
    | .bescheidInhaltMitUmweltbezug ausw => if ausw then .umweltinformation else .keineUmweltinformation
    | .stellungnahmeOderPolitik ausw => if ausw then .umweltinformation else .keineUmweltinformation
    | .sonstigeFormaleRechtsfrage => .offen

/-- Definitionssatz zu VwGH Ra 2019/04/0120 L06 und L07, Ra 2023/10/0032 L05, Ra 2022/04/0089 L11 (entfaltet
    `bewertungVerwaltungsakt`): Unter dem heutigen § 2 UIG (nach BGBl. I Nr. 6/2005) gilt die Linie aus
    99/04/0042 für die Existenzfrage weiter: Die bloße Frage nach der Existenz einer Betriebsanlagengenehmigung
    oder eines behördlichen Auftrags ist keine Umweltinformation; die inhaltlichen Feststellungen des
    Genehmigungsbescheids (Emissionen, Auflagen) sind es dagegen. -/
theorem existenz_vs_inhalt_genehmigung :
    bewertungVerwaltungsakt true .nurExistenzBetriebsanlagengenehmigung = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .nurExistenzBehoerdlicherAuftrag = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true (.bescheidInhaltMitUmweltbezug true) = .umweltinformation := by
  decide

/-- Definitionssatz (Analogie zu VwGH Ra 2022/04/0089 L06, der den Ausschluss bloß rein hypothetischer
    Auswirkungen für Faktoren nach § 2 Z 2 UIG ausspricht; Übertragung auf Maßnahmen/Bescheide/Stellungnahmen
    nach § 2 Z 3 ist Analogie): Wirken sich diese nur rein hypothetisch auf Umweltbestandteile aus, ordnet
    `bewertungVerwaltungsakt` sie als `keineUmweltinformation` ein. -/
theorem rein_hypothetisch_keine_umweltinfo (m : Bool) :
    bewertungVerwaltungsakt m (.bescheidInhaltMitUmweltbezug false) = .keineUmweltinformation ∧
    bewertungVerwaltungsakt m (.stellungnahmeOderPolitik false) = .keineUmweltinformation := by
  cases m <;> decide

/-- Definitionssatz (Analogiegrenze): Jenseits der unter dem geltenden § 2 UIG entschiedenen VwGH-Fallgruppen
    liefert `bewertungVerwaltungsakt` für sonstige bloß formale Rechtsfragen sowie die Gewerbsmäßigkeitsfrage
    (Analogie zu 99/04/0042) in materieller Form ehrlich `offen` statt `keineUmweltinformation`. -/
theorem formale_rechtsfrage_jenseits_judikatur_offen :
    bewertungVerwaltungsakt true .sonstigeFormaleRechtsfrage = .offen ∧
    bewertungVerwaltungsakt true .nurGewerbsmaessigkeit = .offen := by
  decide

/-! ## Vertiefung § 3 Abs 1 Z 4 und Abs 3 UIG: Stimmrechte, Beteiligungsketten und Börsennotierung -/

/-- § 3 Abs 3 Z 2 UIG: Beidseitige Grenzabsicherung der Stimmrechtsmehrheit: 50 vH begründet die Vermutung
    nicht, 51 vH begründet sie. -/
theorem stimmrechtsmehrheit_grenze :
    let basis : PrivatStelle := { umweltOeffentlicheAufgabe := true }
    beherrschenderEinflussVermutet { basis with stimmrechtAnteilVH := 50 } = false ∧
    beherrschenderEinflussVermutet { basis with stimmrechtAnteilVH := 51 } = true := by
  decide

/-- Lesarten für die gesetzliche **Vermutung** bei „mittelbar“ in § 3 Abs 3 Z 1 UIG in einer zweistufigen
    Beteiligungskette (öffentliche Stelle hält `stufe1VH` vH an einer Holding, diese hält `stufe2VH` vH an der
    Tochtergesellschaft). Unberührt bleibt die Kontrolle nach § 3 Abs 2 Z 2 UIG (tatsächlicher mittelbarer
    beherrschender Einfluss, bei 60 vH × 60 vH gesellschaftsrechtlich regelmäßig gegeben, im Modell Parameter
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
    und unbelegter durchgerechneter Gegenlesart offen (`offen`), während tatsächlicher mittelbarer beherrschender
    Einfluss nach § 3 Abs 2 Z 2 (`sonstBeherrschenderEinfluss := true`) die Kontrolle bejaht. Bei einer
    börsennotierten Tochter schließt § 13 Abs 3 IFG das IFG aus, das UIG kennt diese Ausnahme nicht. -/
theorem beteiligungskette_ifg_vs_uig :
    let ifgEnkel : AustrianLawLean.IFG.Pflicht.Privat :=
      { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, weitereStufe := true }
    let ifgEnkelBoerse : AustrianLawLean.IFG.Pflicht.Privat :=
      { ifgEnkel with boersennotiertOderAbhaengig := true }
    let uigEnkelKontrolliert : PrivatStelle :=
      { umweltOeffentlicheAufgabe := true, sonstBeherrschenderEinfluss := true }
    vermutungBeteiligungskette .mehrheitskette 60 60 = true ∧
    vermutungBeteiligungskette .durchgerechneterAnteil 60 60 = false ∧
    pruefeBeteiligungskette 60 60 = .offen ∧
    informationspflichtig (.privat uigEnkelKontrolliert) true = true ∧
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgEnkel = true ∧
    AustrianLawLean.IFG.Pflicht.Privat.informationspflichtig ifgEnkelBoerse = false := by
  decide

/-- Nicht-Leerheit der Vertiefungsfunktionen: alle Ausgänge von `bewertungVerwaltungsakt` und
    `pruefeBeteiligungskette` sowie alle Fallgruppen von `VerwaltungsaktAnfrage` werden erreicht. -/
example :
    bewertungVerwaltungsakt false (.bescheidInhaltMitUmweltbezug true) = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .nurGewerbsmaessigkeit = .offen ∧
    bewertungVerwaltungsakt true .anzahlVerwaltungsstrafverfahren = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .uvpAnerkennungsbescheid = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true .pauschaleTierhalteverbote = .keineUmweltinformation ∧
    bewertungVerwaltungsakt true (.stellungnahmeOderPolitik true) = .umweltinformation ∧
    bewertungVerwaltungsakt true .sonstigeFormaleRechtsfrage = .offen ∧
    pruefeBeteiligungskette 80 70 = .vermutet ∧
    pruefeBeteiligungskette 60 60 = .offen ∧
    pruefeBeteiligungskette 40 60 = .nichtVermutet := by
  decide

end AustrianLawLean.UIG.Begriff
