import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AZG.LenkerArbeitszeit13b

/-!
# Öffentlicher Verkehr: Personengruppen, Ruhezeiten, Flugpersonal (§§ 18 bis 18e AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 18 (`NOR40206204`),
§ 18a (`NOR40188871`), § 18b (`NOR40188872`), § 18c (`NOR40051218`), § 18d (`NOR40051219`), § 18e (`NOR40243244`).

§ 18 Abs 1 Z 4, § 18a Abs 2 und § 18b gelten in dieser Gestalt seit 1. Jänner 2017 (§ 34 Abs 32), § 18e seit 18. Februar 2016
(§ 34 Abs 31), § 18 Abs 2 seit 1. September 2018 (§ 34 Abs 37). Die Funktionen rechnen ohne Datum; für frühere Sachverhalte ist die damalige Fassung zu prüfen.

Zitate:
* **§ 18 AZG:**
  * § 18 Abs 1 Satz 1: „In dem öffentlichen Verkehr dienenden Unternehmen gelten, soweit sie nicht nach § 1 Abs. 2 von diesem Bundesgesetz ausgenommen sind, die Bestimmungen dieses Bundesgesetzes nach Maßgabe des Abschnittes 5 für“
  * § 18 Abs 1 Z 1 Satz 1: „Arbeitnehmer, die“
  * § 18 Abs 1 Z 1 lit a: „auf Haupt- oder Nebenbahnen gemäß § 4 des Eisenbahngesetzes 1957, BGBl. Nr. 60, als Zugpersonal (§ 18f Abs. 1 Z 1) eingesetzt sind, oder“
  * § 18 Abs 1 Z 1 lit b: „in Haupt- oder Nebenbahnunternehmen sonstige fahrplangebundene Tätigkeiten ausüben;“
  * § 18 Abs 1 Z 2 Satz 1: „Arbeitnehmer in Straßenbahn- oder Oberleitungsomnibusunternehmen gemäß § 5 des Eisenbahngesetzes, die“
  * § 18 Abs 1 Z 2 lit a: „als Fahrpersonal eingesetzt sind,“
  * § 18 Abs 1 Z 2 lit b: „fahrplangebundene Tätigkeiten ausüben oder“
  * § 18 Abs 1 Z 2 lit c: „sonstige Tätigkeiten ausüben, die die Kontinuität des Dienstes gewährleisten;“
  * § 18 Abs 1 Z 3 Satz 1: „Arbeitnehmer in Seilbahnunternehmen gemäß § 2 des Seilbahngesetzes 2003, BGBl. I Nr. 103, die“
  * § 18 Abs 1 Z 3 lit a: „als Fahrpersonal tätig sind,“
  * § 18 Abs 1 Z 3 lit b: „zur Unterstützung oder Sicherung der Passagiere beim Ein- und Aussteigen eingesetzt oder“
  * § 18 Abs 1 Z 3 lit c: „mit der Lawinensicherung, Beschneiung und Pistenpräparierung befasst sind, sofern ein vorhersehbarer übermäßiger Arbeitsanfall besteht;“
  * § 18 Abs 1 Z 4 Satz 1: „Arbeitnehmerinnen und Arbeitnehmer im Schiffsdienst von“
  * § 18 Abs 1 Z 4 lit a: „Hafenunternehmen im Sinne des Schifffahrtsgesetzes, BGBl. I Nr. 62/1997;“
  * § 18 Abs 1 Z 4 lit b: „Schifffahrtsunternehmen im Sinne des Schifffahrtsgesetzes;“
  * § 18 Abs 1 Z 5: „Arbeitnehmer im Schiffsdienst von Schifffahrtsunternehmen im Sinne des Seeschifffahrtsgesetzes, BGBl. Nr. 174/1981;“
  * § 18 Abs 1 Z 6 Satz 1: „Arbeitnehmer, die in Unternehmen nach dem“
  * § 18 Abs 1 Z 6 lit a: „Luftfahrtgesetz 1957, BGBl. Nr. 253,“
  * § 18 Abs 1 Z 6 lit b: „Flughafen-Bodenabfertigungsgesetz, BGBl. I Nr. 97/1998,“
  * § 18 Abs 1 Z 6 lit c: „Luftfahrtsicherheitsgesetz - LSG, BGBl. Nr. 824/1992,“
  * § 18 Abs 1 Z 6 Schlussteil: „als Flughafenpersonal oder als Flugsicherungspersonal Tätigkeiten ausüben, die zur Aufrechterhaltung des Luftverkehrs ständig erforderlich sind;“
  * § 18 Abs 1 Schlussteil: „auch wenn sie kurzfristig andere Tätigkeiten ausüben.“
  * § 18 Abs 2 Satz 1: „Durch Kollektivvertrag kann zugelassen werden, daß die nach den §§ 3 oder 5 zulässige wöchentliche Normalarbeitszeit abweichend von § 4 und abweichend von der nach § 3 Abs. 1 zulässigen tägliche Normalarbeitszeit innerhalb eines mehrwöchigen Durchrechnungszeitraumes so verteilt wird, daß im wöchentlichen Durchschnitt die nach den §§ 3 oder 5 zulässige wöchentliche Normalarbeitszeit nicht überschritten wird.“
  * § 18 Abs 2 Satz 2: „Dabei darf die Tagesarbeitszeit zehn Stunden, in den Fällen des § 5 und des § 7 Abs. 1 jedoch zwölf Stunden insoweit überschreiten, als dies die Aufrechterhaltung des Verkehrs erfordert.“
  * § 18 Abs 3: „Für Arbeitnehmer, deren Arbeitsleistung Warte- und Bereitschaftszeiten einschließt, können durch Kollektivvertrag abweichend von den §§ 2 und 3 besondere Regelungen über das Ausmaß der Wochenarbeitsleistung, über die Bewertung der Warte- und Bereitschaftszeiten als Arbeitszeit sowie über die Art und Höhe der Abgeltung dieser Zeiten getroffen werden.“
  * § 18 Abs 4: „Durch Kollektivvertrag kann eine von § 11 abweichende Regelung zugelassen werden, wenn es im Interesse der Arbeitnehmer des Unternehmens gelegen oder aus betrieblichen Gründen notwendig ist.“
  * § 18 Abs 5: „Abweichungen nach Abs. 2 bis 4 oder §§ 18a bis 18d sind auch durch Betriebsvereinbarung zulässig, wenn für die betroffenen Arbeitnehmer kein Kollektivvertrag wirksam ist.“
* **§ 18a AZG:**
  * § 18a Abs 1 Satz 1: „Für Arbeitnehmer gemäß § 18 Abs. 1 Z 2 und 3 kann durch Kollektivvertrag zugelassen werden, dass die gemäß § 12 Abs. 1 zustehende tägliche Ruhezeit auf mindestens acht Stunden verkürzt wird.“
  * § 18a Abs 1 Satz 2: „Diese Verkürzung ist innerhalb der nächsten 21 Tage durch entsprechende Verlängerung einer anderen täglichen oder wöchentlichen Ruhezeit auszugleichen.“
  * § 18a Abs 1 Satz 3: „An höchstens zwei Tagen pro Woche kann durch Kollektivvertrag eine Verkürzung auf mindestens sechs Stunden zugelassen werden, wobei die erste Verkürzung innerhalb von sieben Tagen auszugleichen ist, die zweite Verkürzung innerhalb von 14 Tagen.“
  * § 18a Abs 2: „Für Lenkerinnen und Lenker in Oberleitungsomnibusunternehmen sind darüber hinaus auch § 13c Abs. 1 bis 4 und § 14 anzuwenden.“
* **§ 18b AZG:**
  * § 18b Abs 1 Satz 1: „Für Arbeitnehmerinnen und Arbeitnehmer gemäß § 18 Abs. 1 Z 4 lit. a kann durch Kollektivvertrag zugelassen werden, dass die gemäß § 12 Abs. 1 zustehende tägliche Ruhezeit“
  * § 18b Abs 1 Z 1 Satz 1: „auf mindestens acht Stunden verkürzt wird.“
  * § 18b Abs 1 Z 1 Satz 2: „Solche Verkürzungen der Ruhezeit sind innerhalb der nächsten zehn Kalendertage durch entsprechende Verlängerung einer anderen täglichen oder wöchentlichen Ruhezeit auszugleichen.“
  * § 18b Abs 1 Z 1 Satz 3: „Eine Verkürzung auf weniger als zehn Stunden ist nur zulässig, wenn der Kollektivvertrag weitere Maßnahmen zur Sicherstellung der Erholung der Arbeitnehmerinnen und Arbeitnehmer vorsieht;“
  * § 18b Abs 1 Z 2 Satz 1: „in zwei Abschnitten gewährt wird, wobei ein Teil der Ruhezeit mindestens sechs Stunden betragen muss.“
  * § 18b Abs 1 Z 2 Satz 2: „Ruhezeiten, die gemäß Z 1 auf weniger als zehn Stunden verkürzt wurden, dürfen nicht geteilt werden.“
  * § 18b Abs 2: „Die Abs. 3 bis 9 gelten nur für Arbeitnehmerinnen und Arbeitnehmer gemäß § 18 Abs. 1 Z 4 lit. b.“
  * § 18b Abs 3 Satz 1: „Durch Kollektivvertrag kann zugelassen werden, dass die gemäß § 12 Abs. 1 zustehende tägliche Ruhezeit“
  * § 18b Abs 3 Z 1 Satz 1: „auf mindestens zehn Stunden verkürzt wird.“
  * § 18b Abs 3 Z 1 Satz 2: „Solche Verkürzungen der Ruhezeit sind innerhalb der nächsten zehn Kalendertage durch entsprechende Verlängerung einer anderen täglichen oder wöchentlichen Ruhezeit auszugleichen;“
  * § 18b Abs 3 Z 2: „in zwei Abschnitten gewährt wird, wobei ein Teil der Ruhezeit mindestens sechs Stunden betragen muss.“
  * § 18b Abs 4: „Die Summe der täglichen Ruhezeiten und der wöchentliche Ruhezeit nach dem Arbeitsruhegesetz (Gesamtruhezeit) darf innerhalb einer Kalenderwoche 84 Stunden nicht unterschreiten.“
  * § 18b Abs 5: „Arbeitnehmerinnen und Arbeitnehmer dürfen innerhalb einer Kalenderwoche höchstens 42 Stunden während des Zeitraums von 23.00 Uhr bis 06.00 Uhr beschäftigt werden.“
  * § 18b Abs 6: „Abweichend von § 18 Abs. 2 letzter Satz darf die Tagesarbeitszeit zehn Stunden, in den Fällen des § 5 zwölf Stunden, überschreiten, wenn dies die Aufrechterhaltung des Verkehrs erfordert, sie darf jedoch keinesfalls mehr als 14 Stunden betragen.“
  * § 18b Abs 7 Satz 1: „Abweichend von § 25 hat der Aushang der Arbeitszeiteinteilung an Bord des Schiffes zu erfolgen und sind die Arbeitszeitaufzeichnungen gemäß § 26 an Bord des Schiffes zu führen.“
  * § 18b Abs 7 Satz 2: „Diese haben jedenfalls zu enthalten:“
  * § 18b Abs 7 Z 1: „Schiffsname,“
  * § 18b Abs 7 Z 2: „Name der Arbeitnehmerin/des Arbeitnehmers,“
  * § 18b Abs 7 Z 3: „Name der verantwortlichen Schiffsführerin/des verantwortlichen Schiffsführers,“
  * § 18b Abs 7 Z 4: „Datum,“
  * § 18b Abs 7 Z 5: „Arbeits- oder Ruhetag,“
  * § 18b Abs 7 Z 6: „Beginn und Ende der täglichen Arbeits- oder Ruhezeiten.“
  * § 18b Abs 8 Satz 1: „Die Arbeitszeitaufzeichnungen müssen mindestens bis zum Ende des jeweils vereinbarten Durchrechnungszeitraums an Bord aufbewahrt werden.“
  * § 18b Abs 8 Satz 2: „Sie sind in geeigneten Zeitabständen (spätestens bis zum nächsten Monatsende) gemeinsam von Arbeitgeberin/Arbeitgeber oder Vertreterin/Vertreter und Arbeitnehmerin/Arbeitnehmer zu prüfen und bestätigen.“
  * § 18b Abs 9 Satz 1: „Den Arbeitnehmerinnen und Arbeitnehmern ist eine Kopie der sie betreffenden bestätigten Aufzeichnungen auszuhändigen.“
  * § 18b Abs 9 Satz 2: „Diese Kopien sind ein Jahr mitzuführen.“
* **§ 18c AZG:**
  * § 18c Abs 1 Satz 1: „Arbeitnehmern gemäß § 18 Abs. 1 Z 5 ist abweichend von § 12 nach Beendigung der Tagesarbeitszeit eine ununterbrochene Ruhezeit von mindestens zehn Stunden zu gewähren.“
  * § 18c Abs 1 Satz 2: „Durch Kollektivvertrag kann zugelassen werden, dass diese Ruhezeit in zwei Abschnitten gewährt wird, wobei ein Teil mindestens sechs Stunden betragen muss und zwischen diesen Teilen höchstens 14 Stunden liegen dürfen.“
  * § 18c Abs 1 Satz 3: „In jedem Zeitraum von sieben aufeinander folgenden Tagen hat die Summe dieser Ruhezeiten mindestens 77 Stunden zu betragen.“
  * § 18c Abs 2 Satz 1: „Dienstpläne und Arbeitszeitaufzeichnungen im Sinne der §§ 25 und 26 sind in den Arbeitssprachen und in Englisch an Bord der Schiffe aufzulegen bzw. zu führen und haben den Standardmustern der Anhänge I und II der Richtlinie 1999/95/EG zu entsprechen.“
  * § 18c Abs 2 Satz 2: „Eine schriftlich vom Arbeitgeber und vom Arbeitnehmer bestätigte Kopie der Arbeitszeitaufzeichnung ist dem Arbeitnehmer auszuhändigen.“
* **§ 18d AZG:**
  * § 18d Satz 1: „Für Arbeitnehmer gemäß § 18 Abs. 1 Z 6 kann durch Kollektivvertrag zugelassen werden, dass die gemäß § 12 zustehende tägliche Ruhezeit auf mindestens zehn Stunden verkürzt wird, wenn in der unmittelbar auf diese verkürzte Ruhezeit folgenden Arbeitszeit spätestens nach sechs Stunden neben der Ruhepause gemäß § 11 zusätzlich eine Ruhepause von 30 Minuten gewährt wird.“
  * § 18d Satz 2: „§ 12 Abs. 2 bleibt unberührt.“
* **§ 18e AZG:**
  * § 18e Abs 1 Satz 1: „Soweit in diesem Bundesgesetz“
  * § 18e Abs 1 Z 1: „auf den EU-Teilabschnitt FTL verwiesen wird, ist dies ein Verweis auf den Teilabschnitt FTL im Anhang III der Verordnung (EU) Nr. 965/2012 zur Festlegung technischer Vorschriften und von Verwaltungsverfahren in Bezug auf den Flugbetrieb gemäß der Verordnung (EG) Nr. 216/2008 des Europäischen Parlaments und des Rates, ABl. Nr. L 296 vom 25.10.2012, S. 1, in der jeweils geltenden Fassung;“
  * § 18e Abs 1 Z 1a: „auf den EU-Teilabschnitt Q verwiesen wird, ist dies ein Verweis auf den Teilabschnitt Q im Anhang III der Verordnung (EG) Nr. 3922/91 des Rates vom 16. Dezember 1991 zur Harmonisierung der technischen Vorschriften und der Verwaltungsverfahren in der Zivilluftfahrt, ABl. Nr. L 373 vom 31.12.1991, S. 4, in der jeweils geltenden Fassung;“
  * § 18e Abs 1 Z 2: „auf die AOCV 2008 verwiesen wird, ist dies ein Verweis auf die Verordnung des Bundesministers für Verkehr, Innovation und Technologie betreffend die Voraussetzungen für die Erteilung des Luftverkehrsbetreiberzeugnisses (AOCV 2008), BGBl. II Nr. 254/2008, in der jeweils geltenden Fassung;“
  * § 18e Abs 1 Z 3: „der Begriff … Blockzeit … verwendet wird, bezeichnet dies die Zeit zwischen der ersten Bewegung eines Luftfahrzeugs aus seiner Parkposition zum Zweck des Startens bis zum Stillstand an der zugewiesenen Parkposition und bis alle Triebwerke abgestellt sind;“
  * § 18e Abs 1 Z 4: „der Begriff … Blockzeit … für Hubschrauber verwendet wird, bezeichnet dies die Zeit vom Beginn des Drehens der Rotoren zum Zweck des Startens bis zum Stillstand.“
  * § 18e Abs 2 Satz 1: „Für das fliegende Personal von Luftfahrtunternehmen sind der Abschnitt 2, mit Ausnahme des § 2, und der Abschnitt 3 sowie die §§ 12a Abs. 4 bis 6, 20a und 20b nicht anzuwenden.“
  * § 18e Abs 2 Satz 2: „Für diese Arbeitnehmer darf“
  * § 18e Abs 2 Z 1: „die Blockzeit 900 Stunden pro Kalenderjahr und“
  * § 18e Abs 2 Z 2: „die Arbeitszeit pro Kalenderjahr 2 000 Stunden“
  * § 18e Abs 2 Schlussteil Satz 1: „nicht überschreiten.“
  * § 18e Abs 2 Schlussteil Satz 2: „Die Jahresarbeitszeit ist möglichst gleichmäßig zu verteilen.“
  * § 18e Abs 2 Schlussteil Satz 3: „Die Organisation des Arbeitsrhythmus durch den Arbeitgeber hat den allgemeinen Grundsatz zu berücksichtigen, dass die Arbeit dem Arbeitnehmer angepasst sein muss.“
  * § 18e Abs 3 Satz 1: „Für das fliegende Personal von Luftfahrtunternehmen sind überdies folgende Bestimmungen anzuwenden:“
  * § 18e Abs 3 Z 1: „bei Flügen gemäß Art. 8 Z 1 der Verordnung (EU) Nr. 965/2012 der EU-Teilabschnitt FTL,“
  * § 18e Abs 3 Z 2: „bei Flügen gemäß Art. 8 Z 2 der Verordnung (EU) Nr. 965/2012 der EU-Teilabschnitt Q,“
  * § 18e Abs 3 Z 3: „bei allen anderen Flügen die AOCV 2008 samt ihrer Anhänge,“
  * § 18e Abs 3 Schlussteil: „jeweils einschließlich österreichischer Durchführungsvorschriften.“
  * § 18e Abs 4: „§ 26 gilt unbeschadet der in den EU-Teilabschnitten FTL oder Q oder in der AOCV 2008 vorgesehenen Aufzeichnungspflichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §18‘ 1 Treffer, ‚§18a‘ bis ‚§18e‘ je 0; VwGH: ‚§18‘ 0.

* **RS0129873** (`ECLI:AT:OGH0002:2014:RS0129873`, 8ObA67/14g), zur damaligen Obergrenze des § 9 Abs 3: »§ 18 Abs 2 AZG ermöglicht keine
  Abweichungen von der in § 9 Abs 3 AZG festgelegten Obergrenze der wöchentlichen Gesamtarbeitszeit von 50 Stunden.« Die heutige
  Wochengrenze ist eine andere; die Funktion zum Durchrechnen prüft nur den Durchschnitt, nicht § 9.

## Spannungen

Keine eigenen. **Wortlautfragen.**
* § 18b Abs 1 und 3: Ob eine geteilte Ruhezeit zusammen elf Stunden braucht, sagt der Wortlaut nicht ausdrücklich; gerechnet wird: ja,
  zwischen zehn und elf Stunden nur, wenn der Kollektivvertrag Verkürzung und Teilung zulässt.
* § 18b Abs 8 Satz 2: ‚bis zum nächsten Monatsende‘ kann das Ende des laufenden oder des folgenden Monats meinen: dazwischen `offen`.
* § 18d: Dauert die folgende Arbeitszeit höchstens sechs Stunden, ist offen, ob die zusätzliche Pause nötig ist.

## Befunde

* **Befund:** Die Zuordnung zu einer Gruppe bleibt, auch wenn jemand kurzfristig anderes tut (`azg_gruppe_bleibt`).
* **Befund:** Eine Betriebsvereinbarung kann die Abweichungen nur zulassen, wenn kein Kollektivvertrag wirksam ist
  (`azg_bv_nur_ohne_kv`).

**Annahmen:** Zeiten in Minuten. Ob ein Arbeitsanfall vorhersehbar übermäßig oder eine Verlängerung für den Verkehr nötig ist, ist
Eingabe.

## Nicht modelliert

* @nicht-modelliert p18b/abs2: legt nur fest, dass Abs 3 bis 9 für Schifffahrtsunternehmen gelten (Teil der Funktionen dort)
* @nicht-modelliert p18c/abs2/satz1: Form der Dienstpläne und Aufzeichnungen (Sprache, Muster der Richtlinie 1999/95/EG)
* @nicht-modelliert p18e/abs2/s1/satz2: Soll-Vorschrift ‚möglichst gleichmäßig‘
* @nicht-modelliert p18e/abs2/s1/satz3: allgemeiner Grundsatz zur Arbeitsorganisation
* @nicht-modelliert p18e/abs4: Aufzeichnungspflichten des § 26 und der Unionsvorschriften
* Die Flugdienst- und Ruhezeiten der Teilabschnitte FTL, Q und der AOCV 2008.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 18a, 18b, 18c, 18d, 18e AZG, OGH RS0129873 | `azg_gruppe_bleibt`, `azg_bv_nur_ohne_kv`, `azg_ruhezeit_seilbahn`, `azg_ruhezeit_schiff`, `azg_flugpersonal`

set_option autoImplicit false

namespace AustrianLawLean.AZG.OeffentlicherVerkehr18

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Ende)

/-! ## § 18 Abs 1: Die Personengruppen -/

/-- Die überwiegende Tätigkeit und das Unternehmen. -/
inductive Taetigkeit where
  | bahnZugpersonal
  | bahnFahrplangebunden
  | strassenbahnFahrpersonal
  | strassenbahnFahrplangebunden
  | strassenbahnKontinuitaet
  | seilbahnFahrpersonal
  | seilbahnEinUndAusstieg
  | seilbahnPiste (vorhersehbarerUebermaessigerAnfall : Wertung)
  | hafen
  | binnenschiff
  | seeschiff
  /-- Flughafen- oder Flugsicherungspersonal in einem Unternehmen nach LFG, FBG oder LSG. -/
  | flughafenOderFlugsicherung (staendigErforderlich : Wertung)
  | sonstige
  deriving DecidableEq, Repr

/-- Die Gruppen nach den Ziffern. -/
inductive Gruppe where
  | z1Bahn | z2Strassenbahn | z3Seilbahn | z4Hafen | z4Schiff | z5Seeschiff | z6Luftverkehr
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Die Gruppe. `vomAzgAusgenommen`: nach § 1 Abs 2 ausgenommen. Kurzfristig andere Tätigkeiten ändern nichts, sie sind
    keine Eingabe. `dientOeffentlichemVerkehr`: das Unternehmen dient dem öffentlichen Verkehr (gemeinsame Voraussetzung aller Ziffern).
    `none` = keine Gruppe oder unklar.
    @key p18/abs1/satz1
    @key p18/abs1/z1/satz1
    @key p18/abs1/z1/lita
    @key p18/abs1/z1/litb
    @key p18/abs1/z2/satz1
    @key p18/abs1/z2/lita
    @key p18/abs1/z2/litb
    @key p18/abs1/z2/litc
    @key p18/abs1/z3/satz1
    @key p18/abs1/z3/lita
    @key p18/abs1/z3/litb
    @key p18/abs1/z3/litc
    @key p18/abs1/z4/satz1
    @key p18/abs1/z4/lita
    @key p18/abs1/z4/litb
    @key p18/abs1/z5
    @key p18/abs1/z6/satz1
    @key p18/abs1/z6/lita
    @key p18/abs1/z6/litb
    @key p18/abs1/z6/litc
    @key p18/abs1/z6/s1
    @key p18/abs1/s1 -/
def gruppe (dientOeffentlichemVerkehr : Wertung) (vomAzgAusgenommen : Bool) (t : Taetigkeit) : Option Gruppe :=
  if vomAzgAusgenommen || dientOeffentlichemVerkehr != .ja then none
  else match t with
    | .bahnZugpersonal | .bahnFahrplangebunden => some .z1Bahn
    | .strassenbahnFahrpersonal | .strassenbahnFahrplangebunden | .strassenbahnKontinuitaet => some .z2Strassenbahn
    | .seilbahnFahrpersonal | .seilbahnEinUndAusstieg | .seilbahnPiste .ja => some .z3Seilbahn
    | .hafen => some .z4Hafen
    | .binnenschiff => some .z4Schiff
    | .seeschiff => some .z5Seeschiff
    | .flughafenOderFlugsicherung .ja => some .z6Luftverkehr
    | .seilbahnPiste _ | .flughafenOderFlugsicherung _ | .sonstige => none

/-! ## Zulassung durch Kollektivvertrag oder Betriebsvereinbarung -/

/-- Ob eine Abweichung zugelassen ist. -/
structure Zulassung where
  kvLaesstZu : Bool
  /-- Für die Betroffenen ist ein Kollektivvertrag wirksam (auch wenn er nichts zulässt). -/
  kvWirksam : Bool
  bvLaesstZu : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 5: Kollektivvertrag, oder ohne wirksamen Kollektivvertrag die Betriebsvereinbarung.
    @key p18/abs5 -/
def zugelassen (z : Zulassung) : Bool := z.kvLaesstZu || (!z.kvWirksam && z.bvLaesstZu)

/-! ## § 18 Abs 2 bis 4 -/

/-- § 18 Abs 2 Satz 2: Ist die Tagesarbeitszeit zulässig? `sonderfall`: Fälle des § 5 oder § 7 Abs 1. Ohne Zulassung `offen`.
    @key p18/abs2/satz2 -/
def tagesarbeitszeit (z : Zulassung) (minuten : Nat) (sonderfall : Bool) (verkehrErfordertEs : Wertung) : Wertung :=
  if !zugelassen z then .offen
  else .oder (.ofBool (decide (minuten ≤ if sonderfall then 720 else 600))) verkehrErfordertEs

/-- § 18 Abs 2 Satz 1: Im Durchrechnungszeitraum (mehrere Wochen) wird die zulässige Wochenzeit im Schnitt nicht überschritten.
    @key p18/abs2/satz1 -/
def durchschnittEingehalten (z : Zulassung) (zulaessigJeWoche : Nat) (wochen : List Nat) : Wertung :=
  if !zugelassen z || wochen.length < 2 then .offen
  else .ofBool (decide (wochen.foldl (· + ·) 0 ≤ zulaessigJeWoche * wochen.length))

/-- § 18 Abs 3: Sonderregel über Warte- und Bereitschaftszeiten.
    @key p18/abs3 -/
def warteRegelMoeglich (z : Zulassung) (arbeitMitWarteOderBereitschaft : Wertung) : Wertung :=
  .und (.ofBool (zugelassen z)) arbeitMitWarteOderBereitschaft

/-- § 18 Abs 4: Abweichung von § 11 (Pausen).
    @key p18/abs4 -/
def pausenAbweichungMoeglich (z : Zulassung) (imInteresseDerArbeitnehmer betrieblichNotwendig : Wertung) : Wertung :=
  .und (.ofBool (zugelassen z)) (.oder imInteresseDerArbeitnehmer betrieblichNotwendig)

/-! ## Ruhezeiten -/

/-- Das Ergebnis zur täglichen Ruhezeit. -/
inductive Ruhe where
  | voll
  /-- Verkürzt, auszugleichen innerhalb der angegebenen Tage. -/
  | verkuerzt (ausgleichBinnenTagen : Nat)
  /-- Geteilt oder sonst zulässig verkürzt, ohne eigene Ausgleichsfrist. -/
  | zulaessig
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 18a Abs 1: Straßenbahn und Seilbahn, über § 18g Abs 2 auch Bahnpersonal, das nicht grenzüberschreitend eingesetzt ist.
    `zAcht`: Zulassung der Verkürzung auf mindestens acht Stunden (Satz 1); `zSechs`: die eigene Zulassung auf mindestens sechs Stunden an
    höchstens zwei Tagen (Satz 3). `verkuerzungUnterAchtInDerWoche`: die wievielte Verkürzung unter acht Stunden in dieser Woche (1 oder 2).
    Andere Gruppen fallen unter § 12 (`unzulaessig` unter elf Stunden).
    @key p18a/abs1/satz1
    @key p18a/abs1/satz2
    @key p18a/abs1/satz3 -/
def ruheNach18a (g : Gruppe) (zAcht zSechs : Zulassung) (minuten verkuerzungUnterAchtInDerWoche : Nat) : Ruhe :=
  if 660 ≤ minuten then .voll
  else if g != .z1Bahn && g != .z2Strassenbahn && g != .z3Seilbahn then .unzulaessig
  else if 480 ≤ minuten then if zugelassen zAcht then .verkuerzt 21 else .unzulaessig
  else if 360 ≤ minuten && zugelassen zSechs then
    match verkuerzungUnterAchtInDerWoche with
    | 1 => .verkuerzt 7
    | 2 => .verkuerzt 14
    | _ => .unzulaessig
  else .unzulaessig

/-- Geteilte Ruhezeit (§ 18b Abs 1 Z 2 und Abs 3 Z 2): ein Teil mindestens sechs Stunden; zusammen elf, oder zehn, wenn auch die
    Verkürzung zugelassen ist. Unter zehn Stunden darf nie geteilt werden.
    @key p18b/abs1/z2/satz1
    @key p18b/abs1/z2/satz2
    @key p18b/abs3/z2 -/
def ruheGeteilt (teilungZugelassen verkuerzungZugelassen : Zulassung) (ersterTeil zweiterTeil : Nat) : Ruhe :=
  let summe := ersterTeil + zweiterTeil
  if !zugelassen teilungZugelassen || decide (max ersterTeil zweiterTeil < 360) || decide (summe < 600) then .unzulaessig
  else if 660 ≤ summe then .zulaessig
  else if zugelassen verkuerzungZugelassen then .verkuerzt 10
  else .unzulaessig

/-- § 18b Abs 1 Z 1: Hafen, ungeteilt. `weitereMassnahmen`: der Kollektivvertrag sichert die Erholung zusätzlich.
    @key p18b/abs1/satz1
    @key p18b/abs1/z1/satz1
    @key p18b/abs1/z1/satz2
    @key p18b/abs1/z1/satz3 -/
def ruheHafen (z : Zulassung) (weitereMassnahmen : Bool) (minuten : Nat) : Ruhe :=
  if 660 ≤ minuten then .voll
  else if !zugelassen z || decide (minuten < 480) then .unzulaessig
  else if 600 ≤ minuten || weitereMassnahmen then .verkuerzt 10
  else .unzulaessig

/-- § 18b Abs 3 Z 1: Schifffahrtsunternehmen, ungeteilt.
    @key p18b/abs3/satz1
    @key p18b/abs3/z1/satz1
    @key p18b/abs3/z1/satz2 -/
def ruheBinnenschiff (z : Zulassung) (minuten : Nat) : Ruhe :=
  if 660 ≤ minuten then .voll
  else if zugelassen z && decide (600 ≤ minuten) then .verkuerzt 10
  else .unzulaessig

/-- § 18b Abs 4: Gesamtruhezeit in der Kalenderwoche mindestens 84 Stunden.
    @key p18b/abs4 -/
def gesamtruheEingehalten (minutenInDerWoche : Nat) : Bool := decide (5040 ≤ minutenInDerWoche)

/-- § 18b Abs 5: Höchstens 42 Stunden je Kalenderwoche zwischen 23 und 6 Uhr.
    @key p18b/abs5 -/
def nachtstundenEingehalten (minutenZwischen23und6 : Nat) : Bool := decide (minutenZwischen23und6 ≤ 2520)

/-- § 18b Abs 6: Tagesarbeitszeit auf Schiffen; nie mehr als 14 Stunden.
    @key p18b/abs6 -/
def tagesarbeitszeitSchiff (minuten : Nat) (paragraf5 : Bool) (verkehrErfordertEs : Wertung) : Wertung :=
  .und (.ofBool (decide (minuten ≤ 840)))
    (.oder (.ofBool (decide (minuten ≤ if paragraf5 then 720 else 600))) verkehrErfordertEs)

/-- Die Angaben der Aufzeichnung an Bord. -/
inductive Angabe where
  | schiffsname | name | schiffsfuehrer | datum | arbeitsOderRuhetag | beginnUndEnde
  deriving DecidableEq, Repr

/-- § 18b Abs 7: Welche Angaben fehlen?
    @key p18b/abs7/satz2
    @key p18b/abs7/z1
    @key p18b/abs7/z2
    @key p18b/abs7/z3
    @key p18b/abs7/z4
    @key p18b/abs7/z5
    @key p18b/abs7/z6 -/
def fehlendeAngaben (vorhanden : List Angabe) : List Angabe :=
  [.schiffsname, .name, .schiffsfuehrer, .datum, .arbeitsOderRuhetag, .beginnUndEnde].filter (fun a => !vorhanden.contains a)

/-- § 18b Abs 7 Satz 1: Aushang und Aufzeichnungen an Bord.
    @key p18b/abs7/satz1 -/
def anBord (aushangAnBord aufzeichnungenAnBord : Bool) : Bool := aushangAnBord && aufzeichnungenAnBord

/-- § 18b Abs 8: Mindestens bis zum Ende des Durchrechnungszeitraums an Bord.
    @key p18b/abs8/satz1 -/
def nochAnBordAufzubewahren (ende heute : Datum) : Bool := Datum.le heute ende

/-- § 18b Abs 8 Satz 2: Bestätigung bis zum nächsten Monatsende (Monat der Aufzeichnung `j`/`m`).
    @key p18b/abs8/satz2 -/
def bestaetigungFrist (j m : Nat) : Ende :=
  let f : Datum := ⟨j, m, Datum.tageImMonat j m⟩
  let n := Datum.plusMonate ⟨j, m, 1⟩ 1
  Ende.aus f.toTag (Datum.mk n.jahr n.monat (Datum.tageImMonat n.jahr n.monat)).toTag

/-- § 18b Abs 9: Die ausgehändigte Kopie ist ein Jahr mitzuführen.
    @key p18b/abs9/satz1
    @key p18b/abs9/satz2 -/
def kopieNochMitzufuehren (ausgehaendigt heute : Datum) : Bool := Datum.le heute (Datum.plusJahre ausgehaendigt 1)

/-- § 18c Abs 1 Satz 1 und 2: Seeschifffahrt: ununterbrochen mindestens zehn Stunden.
    @key p18c/abs1/satz1 -/
def ruheSeeschiff (minuten : Nat) : Ruhe := if 600 ≤ minuten then .zulaessig else .unzulaessig

/-- § 18c Abs 1 Satz 2: Geteilt, wenn der Kollektivvertrag es zulässt (oder nach § 18 Abs 5 die Betriebsvereinbarung).
    @key p18c/abs1/satz2 -/
def ruheSeeschiffGeteilt (z : Zulassung) (ersterTeil zweiterTeil dazwischen : Nat) : Ruhe :=
  if zugelassen z && decide (600 ≤ ersterTeil + zweiterTeil) && decide (360 ≤ max ersterTeil zweiterTeil)
    && decide (dazwischen ≤ 840) then .zulaessig
  else .unzulaessig

/-- § 18c Abs 1 Satz 3: In jedem Zeitraum von sieben aufeinander folgenden Tagen mindestens 77 Stunden. `tage`: Ruheminuten je Tag.
    Weniger als sieben Tage: `offen`.
    @key p18c/abs1/satz3 -/
def siebenTageRuhe (tage : List Nat) : Wertung :=
  if tage.length < 7 then .offen
  else .ofBool ((List.range (tage.length - 6)).all (fun i => decide (4620 ≤ ((tage.drop i).take 7).foldl (· + ·) 0)))

/-- § 18c Abs 2 Satz 2: Die Kopie der Aufzeichnung wird bestätigt und ausgehändigt.
    @key p18c/abs2/satz2 -/
def kopieInOrdnung (vomArbeitgeberBestaetigt vomArbeitnehmerBestaetigt ausgehaendigt : Bool) : Bool :=
  vomArbeitgeberBestaetigt && vomArbeitnehmerBestaetigt && ausgehaendigt

/-- § 18d: Flughafen und Flugsicherung: zehn Stunden, wenn in der folgenden Arbeitszeit spätestens nach sechs Stunden zusätzlich
    30 Minuten Pause gewährt werden. `pauseNach`: Minuten nach Arbeitsbeginn; `none`: keine zusätzliche Pause. Daneben bleibt § 12 Abs 2
    (Satz 2): `kvNach12`: der Kollektivvertrag verkürzt auf mindestens acht Stunden, mit Ausgleich in zehn Kalendertagen; unter zehn Stunden
    nur, wenn er `weitereMassnahmen` zur Erholung vorsieht.
    @key p18d/t1/satz1
    @key p18d/t1/satz2 -/
def ruheLuftverkehr (z : Zulassung) (kvNach12 weitereMassnahmen : Bool) (minuten folgendeArbeit : Nat) (pauseNach : Option Nat) :
    Option Ruhe :=
  if 660 ≤ minuten then some .voll
  else if kvNach12 && decide (480 ≤ minuten) && (decide (600 ≤ minuten) || weitereMassnahmen) then some (.verkuerzt 10)
  else if !zugelassen z || decide (minuten < 600) then some .unzulaessig
  else match pauseNach with
    | some p => if p ≤ 360 then some .zulaessig else some .unzulaessig
    | none => if folgendeArbeit ≤ 360 then none else some .unzulaessig

/-! ## § 18a Abs 2: Oberleitungsomnibus -/

/-- § 18a Abs 2: Für Lenkerinnen und Lenker in Obus-Unternehmen gelten zusätzlich die Ruhepausen des § 13c Abs 1 bis 4. Für andere
    sagt die Stelle nichts (`offen`).
    @key p18a/abs2 -/
def obusPausenOk (oberleitungsbusLenker : Bool) (tagesArbeitszeit vorErsterPause : Nat) (teile : List Nat)
    (linieZugelassen : Wertung) : Wertung :=
  if !oberleitungsbusLenker then .offen
  else LenkerArbeitszeit13b.pausenOk tagesArbeitszeit vorErsterPause teile linieZugelassen

/-- § 18a Abs 2 mit § 14: Höchste Tagesarbeitszeit für Obus-Lenker. `offen` für andere. -/
def obusTagHoechst (oberleitungsbusLenker : Bool) (tag : Datum) (nachtarbeit : Bool) (abweichung zulassung13b : Wertung) :
    LenkerArbeitszeit13b.Tagesgrenze :=
  if !oberleitungsbusLenker then .offen
  else LenkerArbeitszeit13b.tagHoechstLenker tag nachtarbeit abweichung zulassung13b

/-! ## § 18e: Fliegendes Personal -/

/-- § 18e Abs 1 Z 3: Blockzeit eines Flugzeugs: erste Bewegung bis Stillstand an der Parkposition und bis alle Triebwerke
    abgestellt sind (Minuten eines Tages).
    @key p18e/abs1/z3 -/
def blockzeitFlugzeug (ersteBewegung stillstand triebwerkeAus : Nat) : Nat := max stillstand triebwerkeAus - ersteBewegung

/-- § 18e Abs 1 Z 4: Hubschrauber: Drehen der Rotoren bis Stillstand.
    @key p18e/abs1/z4 -/
def blockzeitHubschrauber (rotorenStart stillstand : Nat) : Nat := stillstand - rotorenStart

/-- Die Teile des AZG, nach denen § 18e Abs 2 fragt. -/
inductive Teil where
  | abschnitt2 (istParagraf2 : Bool) | abschnitt3 | p12aAbs4bis6 | p20a | p20b | sonstiger
  deriving DecidableEq, Repr

/-- § 18e Abs 2 Satz 1: Gilt der Teil für das fliegende Personal?
    @key p18e/abs2/satz1 -/
def giltFuerFliegendesPersonal : Teil → Bool
  | .abschnitt2 p2 => p2
  | .abschnitt3 | .p12aAbs4bis6 | .p20a | .p20b => false
  | .sonstiger => true

/-- § 18e Abs 2: Höchstens 900 Stunden Blockzeit und 2 000 Stunden Arbeitszeit im Kalenderjahr (Minuten).
    @key p18e/abs2/satz2
    @key p18e/abs2/z1
    @key p18e/abs2/z2
    @key p18e/abs2/s1/satz1 -/
def jahresgrenzenEingehalten (blockMinuten arbeitsMinuten : Nat) : Bool :=
  decide (blockMinuten ≤ 900 * 60) && decide (arbeitsMinuten ≤ 2000 * 60)

/-- Die Art des Fluges nach Art 8 der Verordnung (EU) Nr. 965/2012. -/
inductive Flug where
  | art8z1 | art8z2 | anderer
  deriving DecidableEq, Repr

inductive Regelwerk where
  | ftl | teilabschnittQ | aocv2008
  deriving DecidableEq, Repr

/-- § 18e Abs 3: Welches Regelwerk gilt zusätzlich? (Ihr Inhalt wird nicht geprüft.)
    @key p18e/abs3/satz1
    @key p18e/abs3/z1
    @key p18e/abs3/z2
    @key p18e/abs3/z3
    @key p18e/abs3/s1
    @key p18e/abs1/satz1
    @key p18e/abs1/z1
    @key p18e/abs1/z1a
    @key p18e/abs1/z2 -/
def regelwerk : Flug → Regelwerk
  | .art8z1 => .ftl
  | .art8z2 => .teilabschnittQ
  | .anderer => .aocv2008

/-! ## Sätze -/

def kv : Zulassung := ⟨true, true, false⟩
def bvOhneKv : Zulassung := ⟨false, false, true⟩
def bvTrotzKv : Zulassung := ⟨false, true, true⟩

/-- **Satz:** Gruppen; Piste und Flughafen nur unter ihrer Bedingung; Ausgenommene fallen heraus. -/
theorem azg_gruppe_bleibt :
    gruppe .ja false .seilbahnEinUndAusstieg = some .z3Seilbahn ∧ gruppe .ja false (.seilbahnPiste .ja) = some .z3Seilbahn ∧
    gruppe .ja false (.seilbahnPiste .nein) = none ∧ gruppe .ja false (.flughafenOderFlugsicherung .offen) = none ∧
    gruppe .ja false .strassenbahnKontinuitaet = some .z2Strassenbahn ∧ gruppe .ja true .hafen = none ∧
    gruppe .ja false .sonstige = none ∧ gruppe .nein false .hafen = none ∧
    gruppe .offen false .hafen = none := by
  decide

/-- **Satz:** Die Betriebsvereinbarung nur ohne wirksamen Kollektivvertrag; Tagesarbeitszeit über zehn nur bei Bedarf. -/
theorem azg_bv_nur_ohne_kv :
    zugelassen kv = true ∧ zugelassen bvOhneKv = true ∧ zugelassen bvTrotzKv = false ∧
    tagesarbeitszeit kv 600 false .nein = .ja ∧ tagesarbeitszeit kv 601 false .nein = .nein ∧
    tagesarbeitszeit kv 601 false .ja = .ja ∧ tagesarbeitszeit kv 720 true .nein = .ja ∧
    tagesarbeitszeit kv 721 true .nein = .nein ∧ tagesarbeitszeit bvTrotzKv 600 false .nein = .offen ∧
    durchschnittEingehalten kv 2400 [3000, 1800] = .ja ∧ durchschnittEingehalten kv 2400 [3000, 1801] = .nein ∧
    pausenAbweichungMoeglich kv .nein .nein = .nein := by
  decide

/-- **Satz:** Bahn, Straßen- und Seilbahn: ab acht Stunden 21 Tage, ab sechs Stunden zweimal wöchentlich mit 7 und 14 Tagen. -/
theorem azg_ruhezeit_seilbahn :
    ruheNach18a .z3Seilbahn kv kv 660 0 = .voll ∧ ruheNach18a .z3Seilbahn kv kv 659 0 = .verkuerzt 21 ∧
    ruheNach18a .z2Strassenbahn kv kv 480 0 = .verkuerzt 21 ∧
    ruheNach18a .z2Strassenbahn kv kv 479 1 = .verkuerzt 7 ∧
    ruheNach18a .z2Strassenbahn kv kv 360 2 = .verkuerzt 14 ∧
    ruheNach18a .z2Strassenbahn kv kv 360 3 = .unzulaessig ∧
    ruheNach18a .z2Strassenbahn kv kv 359 1 = .unzulaessig ∧
    ruheNach18a .z1Bahn kv kv 600 0 = .verkuerzt 21 ∧ ruheNach18a .z4Hafen kv kv 600 0 = .unzulaessig ∧
    ruheNach18a .z2Strassenbahn bvTrotzKv bvTrotzKv 600 0 = .unzulaessig ∧
    ruheNach18a .z2Strassenbahn kv bvTrotzKv 360 1 = .unzulaessig ∧ ruheNach18a .z2Strassenbahn kv bvTrotzKv 480 0 = .verkuerzt 21 ∧
    ruheNach18a .z2Strassenbahn bvTrotzKv kv 479 1 = .verkuerzt 7 := by
  decide

/-- **Satz:** Hafen und Schiff: Verkürzung, Teilung und Grenzen. -/
theorem azg_ruhezeit_schiff :
    ruheHafen kv false 600 = .verkuerzt 10 ∧ ruheHafen kv false 599 = .unzulaessig ∧ ruheHafen kv true 480 = .verkuerzt 10 ∧
    ruheHafen kv true 479 = .unzulaessig ∧ ruheBinnenschiff kv 600 = .verkuerzt 10 ∧ ruheBinnenschiff kv 599 = .unzulaessig ∧
    ruheGeteilt kv kv 360 300 = .zulaessig ∧ ruheGeteilt kv bvTrotzKv 360 240 = .unzulaessig ∧
    ruheGeteilt kv kv 360 240 = .verkuerzt 10 ∧ ruheGeteilt kv kv 360 239 = .unzulaessig ∧
    ruheGeteilt kv kv 359 359 = .unzulaessig ∧ gesamtruheEingehalten 5040 = true ∧ gesamtruheEingehalten 5039 = false ∧
    nachtstundenEingehalten 2520 = true ∧ nachtstundenEingehalten 2521 = false ∧
    tagesarbeitszeitSchiff 840 false .ja = .ja ∧ tagesarbeitszeitSchiff 841 false .ja = .nein ∧
    ruheSeeschiff 600 = .zulaessig ∧ ruheSeeschiff 599 = .unzulaessig ∧
    ruheSeeschiffGeteilt kv 360 240 840 = .zulaessig ∧ ruheSeeschiffGeteilt kv 360 240 841 = .unzulaessig ∧
    siebenTageRuhe [660, 660, 660, 660, 660, 660, 660] = .ja ∧ siebenTageRuhe [660, 660, 660, 660, 660, 660, 659] = .nein ∧
    siebenTageRuhe [600, 700, 700, 700, 700, 700, 700, 400] = .nein ∧ siebenTageRuhe [660] = .offen := by
  decide

/-- **Satz:** Aufzeichnungen, Kopien und Flughafenruhezeit. -/
theorem azg_aufzeichnungen_und_luftverkehr :
    fehlendeAngaben [.schiffsname, .name, .schiffsfuehrer, .datum, .arbeitsOderRuhetag] = [.beginnUndEnde] ∧
    anBord true false = false ∧ kopieNochMitzufuehren ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧
    kopieNochMitzufuehren ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = false ∧ nochAnBordAufzubewahren ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    bestaetigungFrist 2027 1 = .offen (Datum.mk 2027 1 31).toTag (Datum.mk 2027 2 28).toTag ∧
    kopieInOrdnung true true false = false ∧ ruheLuftverkehr kv false false 600 480 (some 360) = some .zulaessig ∧
    ruheLuftverkehr kv false false 600 480 (some 361) = some .unzulaessig ∧ ruheLuftverkehr kv false false 600 480 none = some .unzulaessig ∧
    ruheLuftverkehr kv false false 600 360 none = none ∧ ruheLuftverkehr kv false false 599 480 (some 360) = some .unzulaessig ∧
    ruheLuftverkehr kv true false 600 480 none = some (.verkuerzt 10) ∧ ruheLuftverkehr kv true false 599 480 none = some .unzulaessig ∧
    ruheLuftverkehr kv true true 540 480 none = some (.verkuerzt 10) ∧ ruheLuftverkehr kv true true 480 480 none = some (.verkuerzt 10) ∧
    ruheLuftverkehr kv true true 479 480 none = some .unzulaessig ∧
    obusPausenOk true 480 360 [30] .nein = .ja ∧ obusPausenOk true 480 360 [] .nein = .nein ∧
    obusPausenOk false 480 360 [30] .nein = .offen ∧ obusTagHoechst false ⟨2027, 1, 1⟩ false .nein .nein = .offen ∧
    obusTagHoechst true ⟨2027, 1, 1⟩ true .nein .nein = .hoechstens 600 := by
  decide +kernel

/-- **Satz:** Flugpersonal: Blockzeit, Jahresgrenzen, ausgenommene Teile, Regelwerk. -/
theorem azg_flugpersonal :
    blockzeitFlugzeug 600 700 705 = 105 ∧ blockzeitHubschrauber 600 700 = 100 ∧ jahresgrenzenEingehalten 54000 120000 = true ∧
    jahresgrenzenEingehalten 54001 120000 = false ∧ jahresgrenzenEingehalten 54000 120001 = false ∧
    giltFuerFliegendesPersonal (.abschnitt2 true) = true ∧ giltFuerFliegendesPersonal (.abschnitt2 false) = false ∧
    giltFuerFliegendesPersonal .p20a = false ∧ giltFuerFliegendesPersonal .sonstiger = true ∧
    regelwerk .art8z1 = .ftl ∧ regelwerk .art8z2 = .teilabschnittQ ∧ regelwerk .anderer = .aocv2008 := by
  decide

/-- **Satz:** Jede Ziffer führt zu ihrer Gruppe. -/
theorem azg_alle_gruppen :
    gruppe .ja false .bahnZugpersonal = some .z1Bahn ∧ gruppe .ja false .bahnFahrplangebunden = some .z1Bahn ∧
    gruppe .ja false .hafen = some .z4Hafen ∧ gruppe .ja false .binnenschiff = some .z4Schiff ∧
    gruppe .ja false .seeschiff = some .z5Seeschiff ∧ gruppe .ja false (.flughafenOderFlugsicherung .ja) = some .z6Luftverkehr := by
  decide

/-- **Satz:** Grenzwerte beidseitig. -/
theorem azg_verkehr_grenzen :
    durchschnittEingehalten kv 2400 [2400] = .offen ∧ durchschnittEingehalten bvTrotzKv 2400 [2400, 2400] = .offen ∧
    warteRegelMoeglich kv .nein = .nein ∧ warteRegelMoeglich bvTrotzKv .ja = .nein ∧ warteRegelMoeglich kv .ja = .ja ∧
    pausenAbweichungMoeglich kv .ja .nein = .ja ∧ ruheGeteilt kv bvTrotzKv 360 299 = .unzulaessig ∧
    ruheHafen kv false 660 = .voll ∧ ruheHafen kv false 659 = .verkuerzt 10 ∧ ruheBinnenschiff kv 660 = .voll ∧
    ruheBinnenschiff kv 659 = .verkuerzt 10 ∧ tagesarbeitszeitSchiff 600 false .nein = .ja ∧
    tagesarbeitszeitSchiff 601 false .nein = .nein ∧ tagesarbeitszeitSchiff 720 true .nein = .ja ∧
    tagesarbeitszeitSchiff 721 true .nein = .nein ∧
    fehlendeAngaben [] = [.schiffsname, .name, .schiffsfuehrer, .datum, .arbeitsOderRuhetag, .beginnUndEnde] ∧
    anBord true true = true ∧ anBord false true = false ∧ nochAnBordAufzubewahren ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = false ∧
    nochAnBordAufzubewahren ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = true ∧
    ruheSeeschiffGeteilt kv 360 239 100 = .unzulaessig ∧ ruheSeeschiffGeteilt kv 359 359 100 = .unzulaessig ∧
    siebenTageRuhe [660, 660, 660, 660, 660, 660] = .offen ∧ kopieInOrdnung true true true = true ∧
    kopieInOrdnung false true true = false ∧ kopieInOrdnung true false true = false ∧
    ruheLuftverkehr kv false false 660 480 none = some .voll ∧ ruheLuftverkehr kv false false 659 480 none = some .unzulaessig ∧
    ruheLuftverkehr kv false false 600 361 none = some .unzulaessig ∧
    siebenTageRuhe [660, 660, 660, 660, 660, 660, 659, 700] = .nein := by
  decide +kernel

end AustrianLawLean.AZG.OeffentlicherVerkehr18
