import AustrianLawLean.StGG.Grundrechte

/-!
# Freizügigkeit (Art 4 und Art 6 Abs 1 StGG, Art 2 und 3 des 4. ZP EMRK)

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger
(Gesetzesnummer 10000006): Art 4 `NOR12000859`, Art 6 `NOR12000062`. Protokoll Nr. 4 zur Konvention, BGBl. Nr. 434/1969
(Gesetzesnummer 10000465): Art 2 `NOR12016885`, Art 3 `NOR12016886`, § 0 `NOR11000467`. Das Protokoll hat in Österreich
Verfassungsrang: Das RIS weist es als „Verfassungsbestimmung“ aus (Konvention und 1. ZP haben ihn nach dem BVG, BGBl. Nr. 59/1964). Art 4 des 4. ZP (Verbot der Kollektivausweisung) steht in `EMRK/Ausweisung.lean`; Art 6 Abs 1, soweit er die
Erwerbsfreiheit betrifft, in `StGG/Erwerbsfreiheit.lean`.

Zitate (Wortlaut aus dem RIS):
* **Art 4 StGG:** „Die Freizügigkeit der Person und des Vermögens innerhalb des Staatsgebietes unterliegt keiner Beschränkung.
  (Anm.: Abs. 2 ist nicht Bestandteil des Bundesrechts; vgl. Art. 117 Abs. 2 iVm 149 Abs. 1 B-VG) Die Freiheit der Auswanderung ist
  von Staatswegen nur durch die Wehrpflicht beschränkt. Abfahrtsgelder dürfen nur in Anwendung der Reciprocität erhoben werden.“
* **Art 6 Abs 1 StGG:** „Jeder Staatsbürger kann an jedem Orte des Staatsgebietes seinen Aufenthalt und Wohnsitz nehmen,
  Liegenschaften jeder Art erwerben und über dieselben frei verfügen, sowie unter den gesetzlichen Bedingungen jeden Erwerbszweig
  ausüben.“
* **Art 2 des 4. ZP EMRK (Freizügigkeit):** „(1) Jedermann, der sich rechtmäßig im Hoheitsgebiet eines Staates aufhält, hat das
  Recht, sich dort frei zu bewegen und seinen Wohnsitz frei zu wählen. (2) Jedermann steht es frei, jedes Land einschließlich
  seines eigenen zu verlassen. (3) Die Ausübung dieser Rechte darf keinen anderen Einschränkungen unterworfen werden als denen,
  die gesetzlich vorgesehen und in einer demokratischen Gesellschaft im Interesse der nationalen oder der öffentlichen Sicherheit,
  der Aufrechterhaltung des „ordre public“, der Verhütung von Straftaten, des Schutzes der Gesundheit oder der Moral oder des
  Schutzes der Rechte und Freiheiten anderer notwendig sind. (4) Die in Absatz 1 anerkannten Rechte können ferner für den Bereich
  bestimmter Gebiete Einschränkungen unterworfen werden, die gesetzlich vorgesehen und in einer demokratischen Gesellschaft durch
  das öffentliche Interesse gerechtfertigt sind.“
* **Art 3 des 4. ZP EMRK (Verbot der Ausweisung eigener Staatsangehöriger):** „(1) Niemand darf aus dem Hoheitsgebiet des Staates,
  dessen Staatsangehöriger er ist, durch eine Einzel- oder eine Kollektivmaßnahme ausgewiesen werden. (2) Niemandem darf das Recht
  entzogen werden, in das Hoheitsgebiet des Staates einzureisen, dessen Staatsangehöriger er ist.“
* **§ 0 des 4. ZP (Erklärung Österreichs):** Das Protokoll wurde „mit dem Vorbehalt unterzeichnet, daß durch Artikel 3 des
  Protokolls das Gesetz vom 3. April 1919, StGBl. Nr. 209, betreffend die Landesverweisung und die Übernahme des Vermögens des Hauses
  Habsburg-Lothringen in der Fassung des Gesetzes vom 30. Oktober 1919, StGBl. Nr. 501, des Bundesverfassungsgesetzes vom
  26. Jänner 1928, BGBl. Nr. 30, sowie unter Bedachtnahme auf das Bundesverfassungsgesetz vom 4. Juli 1963, BGBl. Nr. 172, nicht
  berührt wird“. Der Vorbehalt betrifft nur Art 3, nicht Art 2.

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Maßstab für Beschränkungen der Freizügigkeit nach Art 4 StGG und Art 2 Abs 1 des 4. ZP.** VfGH V90/2021 ua (24. 6. 2021, ECLI:AT:VFGH:2021:V90.2021, Volltext
  gelesen), Ausreiseverordnung der Bezirkshauptmannschaft Schwaz: „Gemäß Art4 Abs1 StGG unterliegt die Freizügigkeit der Person
  innerhalb des Staatsgebietes keiner Beschränkung. […] Die Freizügigkeit ist nicht schrankenlos gewährleistet. […] Einschränkungen
  der durch Art4 Abs1 StGG und Art2 Abs1 4. ZPEMRK gewährleisteten Freizügigkeit sind daher verfassungsrechtlich nur zulässig, wenn sie gesetzlich zum Zwecke eines legitimen öffentlichen Interesses vorgesehen
  und zur Zielerreichung geeignet, erforderlich sowie verhältnismäßig im engeren Sinn sind (vgl VfGH 14.7.2020, V363/2020)“. Dieselbe Passage steht wörtlich in V363/2020 (14. 7. 2020, VfSlg 20.398; nur der Rechtssatz
  gelesen): Art 4 Abs 1 StGG „schützt davor, durch die Staatsgewalt daran gehindert zu werden, sich an einen bestimmten Ort oder in
  ein bestimmtes, räumlich begrenztes Gebiet zu begeben“; ein „allgemeines Betretungsverbot des öffentlichen Raumes“ ist von der
  Ermächtigung des § 2 COVID-19-MaßnahmenG nicht gedeckt. Art 2
  Abs 4 des 4. ZP „spielt“ dort „keine Rolle“; als Ziel kam der Gesundheitsschutz im Sinn von Art 2 Abs 3 des 4. ZP in Betracht;
  es handle sich „um keinen schwerwiegenden Eingriff“; die Verordnung wurde als verfassungs- und gesetzmäßig angesehen, die Anträge wurden
  abgewiesen (Praxisfall 31).
* **Art 6 StGG und das 4. ZP: Personenkreis.** VfGH B76/77 (29. 6. 1979, VfSlg 8611, ECLI:AT:VFGH:1979:B76.1979): „Nach Art. 6
  StGG ist das Recht auf unbegrenzten Aufenthalt im Bundesgebiet nur österreichischen Staatsbürgern gewährleistet.“ Art 3 des
  4. ZP „schützt […] ausschließlich österreichische Staatsbürger“. „Nach Art. 2 Abs. 1 des 4. ZPMRK ist wohl jedermann, der sich
  rechtmäßig auf österreichischem Staatsgebiet aufhält, das Recht garantiert, sich dort frei zu bewegen und seinen Wohnsitz frei zu
  wählen“; „Fremde“ sind durch Art 2 „gegen eine Einzelausweisung aus dem Bundesgebiet verfassungsgesetzlich nicht geschützt“. Ebenso VfGH B794/86 (26. 6. 1987,
  VfSlg 11.397; Leitsatz und Rechtssatz gelesen) zu Art 4 und 6 StGG und Art 2 des 4. ZP: „Ausländern ist ein Recht auf Aufenthalt im Bundesgebiet
  verfassungsgesetzlich nicht gewährleistet“ (ständige Rechtsprechung, VfSlg 3913/1961, 8611/1979, 9174/1981). Ob Art 4 StGG selbst Ausländern zusteht, sagt keiner der gelesenen
  Rechtssätze ausdrücklich; das Modell behandelt ihn als Jedermann-Recht (Lesart).
* **Ausreisefreiheit.** VfGH E3489/2022 ua (16. 6. 2023, VfSlg 20.616): Nach Art 2 Abs 2 des 4. ZP „steht es jedermann frei, jedes
  Land (einschließlich seines eigenen) zu verlassen“; die Versagung eines Fremdenpasses ist ein Eingriff und verlangt eine
  Abwägung im Einzelfall (der Rechtssatz gibt dazu die Rechtsprechung des EGMR wieder; Leitsatz: Verletzung durch Versagung eines
  Fremdenpasses ohne Verhältnismäßigkeitsprüfung). Nur der Rechtssatz ist gelesen.
* **Freizügigkeit des Vermögens.** VfGH B1293/93 (28. 2. 1994, VfSlg 13.671): „keine Verletzung des Rechts auf Freizügigkeit des
  Vermögens mangels Geltung dieses Rechts für Liegenschaftsbewegungen“ (Ausländergrunderwerb nach dem Tiroler Grundverkehrsgesetz 1983).
  Nur die Kurzfassung des Rechtssatzes ist gelesen. Ebenso VfGH B237/10 (6. 10. 2010, VfSlg 19.195, Oö Grundverkehrsgesetz 1994): Art 4 StGG
  „bezieht sich nur auf die örtliche Bewegung als solche, die bei Liegenschaften nicht in Betracht kommt“; B870/90 (10. 6. 1991,
  VfSlg 12.704, Ausländergrunderwerb): „bezieht sich nur auf die örtliche Bewegung als solche; dies kommt bei Liegenschaften schon begrifflich
  nicht in Frage“ (mit Verweis auf VfSlg 7535/1975 und 8086/1977); B576/78 (28. 6. 1980, VfSlg 8876, Ktn Ausländergrunderwerbsgesetz): das Recht
  „bezieht sich nicht auf Liegenschaften“. Nur die Rechtssätze sind gelesen. Der Schutzbereich ist also die örtliche Bewegung; Landesrecht
  und Unionsrecht sind nicht modelliert (Frage 6).
* **Immanenter Gesetzesvorbehalt.** VfGH V90/2021 ua: Schon VfSlg 3447/1958 habe zu Seuchenmaßnahmen ausgeführt, sie müssten durch
  öffentliche Rücksichten geboten sein; „in der Folge“ habe der VfGH „den, Art4 Abs1 StGG immanenten Gesetzesvorbehalt“ dadurch begrenzt
  gesehen, dass der Gleichheitsgrundsatz „nicht gebotene Einengungen“ der Freizügigkeit „mittels willkürlicher Veränderung der Rechtsordnung“
  verhindere (VfSlg 7379/1974, 7686/1975, 8373/1978); die Entscheidung verweist auch auf Kritik an dieser Rechtsprechung. Im RIS ebenso
  B144/75 (28. 11. 1975, VfSlg 7686): Art 4 garantiere „von vornherein nur eine Freizügigkeit im Rahmen der Rechtsordnung“ (nur der
  Rechtssatz gelesen). Die Spannung zum Wortlaut „keiner Beschränkung“ besteht demnach seit Jahrzehnten.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Drei Prüfungen für denselben Sachverhalt (`pruefe`).** Art 4 StGG (kein Personenkreis im Wortlaut; das Modell behandelt ihn als
  Jedermann-Recht), Art 6 Abs 1 StGG (nur Staatsbürger, Aufenthalt und Wohnsitz) und Art 2 des 4. ZP (jedermann, bei Abs 1 nur bei
  rechtmäßigem Aufenthalt). Jede ist eine eigene `Ergebnis`; die Ergebnisse müssen nicht übereinstimmen.
* **Schutzbereich, Grundlage, Zielverfolgung, Verhältnismäßigkeit** sind `Wertung`, Voreinstellung `offen`. Ob der Aufenthalt „rechtmäßig“ ist,
  ist eine Wertung (`rechtmaessigerAufenthalt`); der Personenkreis ist eine Tatsache.
* **Ziele.** Art 4 StGG und Art 6 StGG: ein öffentliches Interesse (V90/2021: „legitimes öffentliches Interesse“). Art 2 des 4. ZP: der
  geschlossene Katalog von Abs 3 (sieben Ziele), für die Rechte nach Abs 1 zusätzlich das öffentliche Interesse in bestimmten Gebieten
  (Abs 4). Das Ziel des Abs 4 gilt nach dem Wortlaut („Die in Absatz 1 anerkannten Rechte“) nicht für die Ausreisefreiheit
  (`gebietsziel_nicht_bei_ausreise`).
* **Art 3 (`art3`).** Das Verbot kennt im Wortlaut keinen Rechtfertigungsgrund: Für einen Staatsangehörigen ist die Ausweisung oder
  Einreiseverweigerung verletzt, es sei denn, der Vorbehalt Österreichs (Habsburg-Gesetze) erfasst die Maßnahme (Wertung, Voreinstellung
  `offen`; ob er erfasst, ist nicht modelliert). Ein offener Vorbehalt ergibt `offen`, nie „zulässig“.

## Befunde

* **Wortlaut und Rechtsprechung (`kein_ziel_verletzt`):** Art 4 StGG sagt „keiner Beschränkung“; der VfGH prüft dennoch Gesetz, Ziel
  und Verhältnismäßigkeit (siehe Spannungen). Im Modell ist ein Eingriff ohne Ziel verletzt, mit allen Stufen gerechtfertigt (`beispiel_gerechtfertigt`).
* **Ein Fremder und der Wohnsitz (`fremder_nur_zp`):** Ein Nicht-Staatsbürger mit rechtmäßigem Aufenthalt ist bei Art 6 StGG `nichtBetroffen`, bei Art 2 des
  4. ZP und (im Modell) bei Art 4 StGG geschützt; ohne rechtmäßigen Aufenthalt ist er auch bei Art 2 Abs 1 des 4. ZP nicht betroffen
  (`unrechtmaessiger_aufenthalt`).
* **Ausreise ist anders als Aufenthalt (`ausreise_ohne_rechtmaessigkeit`):** Für die Ausreisefreiheit (Abs 2) verlangt der Wortlaut keinen rechtmäßigen
  Aufenthalt.

## Spannungen

### Art 4 StGG sagt „keiner Beschränkung“, der VfGH prüft Beschränkungen am Verhältnismäßigkeitsmaßstab
**Art:** Einschränkung

**Wortlaut:** Art 4 StGG: „Die Freizügigkeit der Person und des Vermögens innerhalb des Staatsgebietes unterliegt keiner Beschränkung.“

**Rechtsprechung:** VfGH V90/2021 ua, 24. 6. 2021: „Die Freizügigkeit ist nicht schrankenlos gewährleistet. […] Einschränkungen […] sind daher verfassungsrechtlich nur zulässig, wenn sie gesetzlich zum Zwecke eines legitimen öffentlichen Interesses vorgesehen und zur Zielerreichung geeignet, erforderlich sowie verhältnismäßig im engeren Sinn sind“.

**Modell:** Das Modell prüft Art 4 StGG mit dem Schema der übrigen StGG-Freiheitsrechte (Gesetz, öffentliches Interesse, Verhältnismäßigkeit) und folgt damit der Rechtsprechung, nicht dem Wortlaut (`pruefeArt4`).

## Nicht modelliert

* Art 4 StGG Satz 2 (Auswanderung, Wehrpflicht) und Satz 3 (Abfahrtsgelder), Abs 2 (nicht Bestandteil des Bundesrechts), die Freizügigkeit
  des Vermögens (B1293/93; Grundverkehr: Landesrecht und Unionsrecht).
* Der Gebrauch der Rechte im Einzelnen (Aufenthaltsverbot, Meldewesen, Verkehrsbeschränkungen nach dem Epidemiegesetz 1950, Fremdenrecht),
  das Fremdenpassrecht, Art 4 des 4. ZP (`EMRK/Ausweisung.lean`), Art 2 Abs 4 des 4. ZP über den Wortlaut hinaus, die
  Rechtsprechung des EGMR (nur soweit in einem Rechtssatz wiedergegeben und nicht selbst gelesen) und Art 6 Abs 1 StGG (Erwerbsfreiheit:
  `StGG/Erwerbsfreiheit.lean`).
* Was der Vorbehalt Österreichs zu Art 3 im Einzelnen erfasst (Habsburg-Gesetz und Folgegesetze).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Freizuegigkeit

open Grundlagen.Wertung EMRK.Eingriff

/-- Die Ziele nach Art 2 Abs 3 des 4. ZP und, für Gebiete, nach Abs 4. -/
inductive Art2Ziel where
  | nationaleSicherheit
  | oeffentlicheSicherheit
  /-- Die „Aufrechterhaltung des ‚ordre public‘“ (Abs 3). -/
  | ordrePublic
  | verhuetungVonStraftaten
  | gesundheit
  | moral
  | rechteUndFreiheitenAnderer
  /-- Einschränkungen „für den Bereich bestimmter Gebiete“, die „durch das öffentliche Interesse gerechtfertigt“ sind (Abs 4). -/
  | oeffentlichesInteresseInGebieten
  deriving DecidableEq, Repr

/-- Das Schema von Art 2 Abs 3 des 4. ZP: sieben Ziele. -/
def abs3 : Schema Art2Ziel :=
  ⟨[.nationaleSicherheit, .oeffentlicheSicherheit, .ordrePublic, .verhuetungVonStraftaten, .gesundheit, .moral,
    .rechteUndFreiheitenAnderer]⟩

/-- Das Schema von Art 2 Abs 3 und 4 des 4. ZP zusammen (für die Rechte nach Abs 1 bei gebietsbezogenen Einschränkungen). -/
def abs3Abs4 : Schema Art2Ziel := ⟨abs3.ziele ++ [.oeffentlichesInteresseInGebieten]⟩

/-- Abs 3 hat sieben Ziele (ausgewiesen: Setzung nach dem Wortlaut). -/
theorem abs3_ziele : abs3.ziele.length = 7 := rfl

/-- Welches Recht des Art 2 des 4. ZP betroffen ist. -/
inductive Recht where
  /-- Abs 1: sich frei bewegen und den Wohnsitz frei wählen (nur bei rechtmäßigem Aufenthalt). -/
  | bewegungUndWohnsitz
  /-- Abs 2: jedes Land einschließlich des eigenen verlassen. -/
  | ausreise
  deriving DecidableEq, Repr

/-- Ein Fall: Tatsachen (Personenkreis, Eingriff, Gebietsbezug) und Wertungen (alle mit der Voreinstellung `offen`). -/
structure Fall where
  recht : Recht
  /-- Ist die Person österreichische Staatsbürgerin oder österreichischer Staatsbürger (Tatsache)? -/
  staatsbuerger : Bool
  /-- Greift der Staat ein (Tatsache)? -/
  eingriff : Bool
  /-- Gilt die Einschränkung nur für bestimmte Gebiete (Tatsache; Art 2 Abs 4)? -/
  gebietsbezogen : Bool
  /-- Das Ziel nach Art 2 Abs 3 oder 4, auf das sich die Maßnahme stützt (`none`: keines genannt). -/
  ziel : Option Art2Ziel := none
  /-- Ist die Bewegung, der Aufenthalt, der Wohnsitz oder die Ausreise überhaupt betroffen? -/
  schutzbereich : Wertung := .offen
  /-- Hält sich die Person rechtmäßig im Hoheitsgebiet auf (Art 2 Abs 1 des 4. ZP)? -/
  rechtmaessigerAufenthalt : Wertung := .offen
  grundlage : Wertung := .offen
  zielVerfolgt : Wertung := .offen
  verhaeltnismaessig : Wertung := .offen

/-- Das anwendbare Schema des 4. ZP: bei den Rechten nach Abs 1 und gebietsbezogener Einschränkung Abs 3 und 4, sonst Abs 3. -/
def Fall.schema (f : Fall) : Schema Art2Ziel :=
  match f.recht, f.gebietsbezogen with
  | .bewegungUndWohnsitz, true => abs3Abs4
  | _, _ => abs3

/-- Der Schutzbereich des Rechts nach Art 2 des 4. ZP: bei Abs 1 mit dem rechtmäßigen Aufenthalt (Kleene-`und`), bei Abs 2 allein. -/
def Fall.schutzbereichZP (f : Fall) : Wertung :=
  match f.recht with
  | .bewegungUndWohnsitz => Wertung.und f.schutzbereich f.rechtmaessigerAufenthalt
  | .ausreise => f.schutzbereich

/-- Prüfung nach Art 2 des 4. ZP (Schablone `EMRK.Eingriff.pruefe`). -/
def pruefeZP (f : Fall) : Ergebnis :=
  pruefe f.schema
    { schutzbereich := f.schutzbereichZP, eingriff := Wertung.ofBool f.eingriff, gesetzlicheGrundlage := f.grundlage, ziel := f.ziel,
      zielVerfolgt := f.zielVerfolgt, verhaeltnismaessig := f.verhaeltnismaessig }

/-- Der StGG-Sachverhalt: das einzige Ziel ist das öffentliche Interesse. -/
def Fall.stggSachverhalt (f : Fall) : Sachverhalt Grundrechte.Interesse :=
  { schutzbereich := f.schutzbereich, eingriff := Wertung.ofBool f.eingriff, gesetzlicheGrundlage := f.grundlage,
    ziel := some .oeffentlich, zielVerfolgt := f.zielVerfolgt, verhaeltnismaessig := f.verhaeltnismaessig }

/-- Prüfung nach Art 4 StGG: Der Wortlaut nennt keinen Personenkreis; das Modell behandelt das Recht als Jedermann-Recht. -/
def pruefeArt4 (f : Fall) : Ergebnis := Grundrechte.pruefeStGG false f.staatsbuerger f.stggSachverhalt

/-- Prüfung nach Art 6 Abs 1 StGG (Aufenthalt und Wohnsitz): nur Staatsbürger. -/
def pruefeArt6 (f : Fall) : Ergebnis := Grundrechte.art6 f.staatsbuerger f.stggSachverhalt

/-- Die drei Prüfungen für denselben Sachverhalt. -/
structure Pruefung where
  art4 : Ergebnis
  art6 : Ergebnis
  zp4 : Ergebnis
  deriving DecidableEq, Repr

/-- Die Prüfung eines Falls nach Art 4 StGG, Art 6 StGG und Art 2 des 4. ZP. -/
def pruefe (f : Fall) : Pruefung :=
  { art4 := pruefeArt4 f, art6 := pruefeArt6 f, zp4 := pruefeZP f }

/-- Ein Beispielfall: Staatsbürger, Wohnsitzwahl, Eingriff, Gesundheit als Ziel, alles Verlangte `ja` (ausgewiesen: Setzung). -/
def beispiel : Fall :=
  { recht := .bewegungUndWohnsitz, staatsbuerger := true, eingriff := true, gebietsbezogen := false, ziel := some .gesundheit,
    schutzbereich := .ja, rechtmaessigerAufenthalt := .ja, grundlage := .ja, zielVerfolgt := .ja, verhaeltnismaessig := .ja }

/-- Alles bejaht: alle drei Prüfungen gerechtfertigt. -/
theorem beispiel_gerechtfertigt :
    pruefe beispiel = { art4 := .gerechtfertigt, art6 := .gerechtfertigt, zp4 := .gerechtfertigt } := by
  decide

/-- Ein Fremder mit rechtmäßigem Aufenthalt: Art 6 StGG nicht betroffen („Jeder Staatsbürger“), Art 4 StGG (im Modell) und Art 2 des
    4. ZP gerechtfertigt (B76/77: „jedermann, der sich rechtmäßig […] aufhält“). -/
theorem fremder_nur_zp :
    pruefe { beispiel with staatsbuerger := false } =
      { art4 := .gerechtfertigt, art6 := .nichtBetroffen, zp4 := .gerechtfertigt } := by
  decide

/-- Ohne rechtmäßigen Aufenthalt (`nein`) ist Art 2 Abs 1 des 4. ZP nicht betroffen; Art 4 StGG und Art 6 StGG ändert das nicht. -/
theorem unrechtmaessiger_aufenthalt :
    pruefe { beispiel with rechtmaessigerAufenthalt := .nein } =
      { art4 := .gerechtfertigt, art6 := .gerechtfertigt, zp4 := .nichtBetroffen } := by
  decide

/-- Ist die Rechtmäßigkeit des Aufenthalts offen, ist Art 2 Abs 1 des 4. ZP offen am Schutzbereich: nie „nicht betroffen“, nie
    „gerechtfertigt“. -/
theorem rechtmaessigkeit_offen :
    pruefeZP { beispiel with rechtmaessigerAufenthalt := .offen } = .offen .schutzbereich := by
  decide

/-- Für die Ausreisefreiheit (Abs 2) verlangt der Wortlaut keinen rechtmäßigen Aufenthalt: Er ändert das Ergebnis nicht. -/
theorem ausreise_ohne_rechtmaessigkeit (w : Wertung) :
    pruefeZP { beispiel with recht := .ausreise, rechtmaessigerAufenthalt := w } = pruefeZP { beispiel with recht := .ausreise } := by
  cases w <;> decide

/-- Das Gebietsziel (Abs 4) gilt nur für die Rechte nach Abs 1 bei gebietsbezogener Einschränkung: Bei der Ausreise oder ohne
    Gebietsbezug ist ein Eingriff, der sich nur darauf stützt, verletzt (kein legitimes Ziel). -/
theorem gebietsziel_nicht_bei_ausreise :
    pruefeZP { beispiel with recht := .ausreise, gebietsbezogen := true, ziel := some .oeffentlichesInteresseInGebieten }
      = .verletzt .keinLegitimesZiel ∧
    pruefeZP { beispiel with gebietsbezogen := false, ziel := some .oeffentlichesInteresseInGebieten }
      = .verletzt .keinLegitimesZiel ∧
    pruefeZP { beispiel with gebietsbezogen := true, ziel := some .oeffentlichesInteresseInGebieten } = .gerechtfertigt := by
  decide

/-- Ohne genanntes Ziel ist ein Eingriff verletzt (kein legitimes Ziel), gleich wie Zielverfolgung und Verhältnismäßigkeit stehen. -/
theorem kein_ziel_verletzt (z v : Wertung) :
    pruefeZP { beispiel with ziel := none, zielVerfolgt := z, verhaeltnismaessig := v } = .verletzt .keinLegitimesZiel := by
  cases z <;> cases v <;> decide

/-- Ohne Gesetz ist der Eingriff bei Art 4 StGG, Art 6 StGG und Art 2 des 4. ZP verletzt, auch wenn Ziel und Verhältnismäßigkeit offen sind. -/
theorem ohne_gesetz_verletzt (z v : Wertung) :
    pruefe { beispiel with grundlage := .nein, zielVerfolgt := z, verhaeltnismaessig := v } =
      { art4 := .verletzt .keineGesetzlicheGrundlage, art6 := .verletzt .keineGesetzlicheGrundlage,
        zp4 := .verletzt .keineGesetzlicheGrundlage } := by
  cases z <;> cases v <;> decide

/-- Ist die Verhältnismäßigkeit offen, bleibt jede der drei Prüfungen offen, nie gerechtfertigt. -/
theorem verhaeltnismaessigkeit_offen :
    pruefe { beispiel with verhaeltnismaessig := .offen } =
      { art4 := .offen .verhaeltnismaessigkeit, art6 := .offen .verhaeltnismaessigkeit, zp4 := .offen .verhaeltnismaessigkeit } := by
  decide

/-- Ohne Eingriff und ohne Schutzbereich: die Ausgänge `keinEingriff` und `nichtBetroffen`. -/
example : pruefeZP { beispiel with eingriff := false } = .keinEingriff := by decide

example : pruefeZP { beispiel with schutzbereich := .nein } = .nichtBetroffen := by decide

/-- Unverhältnismäßig: verletzt. -/
example : pruefeArt4 { beispiel with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig := by decide

/-! ## Art 3 des 4. ZP: Verbot der Ausweisung eigener Staatsangehöriger -/

/-- Das Ergebnis der Prüfung nach Art 3 des 4. ZP. -/
inductive Art3Ergebnis where
  /-- Die Person ist nicht Staatsangehörige des Staates (Art 3 schützt „ausschließlich österreichische Staatsbürger“, B76/77). -/
  | nichtBetroffen
  /-- Keine Ausweisung und keine Entziehung des Einreiserechts. -/
  | keineMassnahme
  /-- Ausweisung oder Entziehung des Einreiserechts bei einem Staatsangehörigen: nach dem Wortlaut ohne Rechtfertigungsgrund. -/
  | verletzt
  /-- Der Vorbehalt Österreichs (Habsburg-Gesetze) erfasst die Maßnahme: Art 3 ändert daran nichts. Das ist keine Aussage, dass
      sie sonst zulässig wäre. -/
  | vomVorbehaltErfasst
  /-- Nicht entschieden, ob der Vorbehalt die Maßnahme erfasst; nie wie „zulässig“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 3 des 4. ZP: Staatsangehörige/r (Tatsache), Ausweisung oder Entziehung des Einreiserechts (Tatsache), Vorbehalt erfasst die
    Maßnahme (Wertung, Voreinstellung `offen`). **Reihenfolge:** kein Staatsangehöriger: `nichtBetroffen`; keine Maßnahme:
    `keineMassnahme`; Vorbehalt `ja`: `vomVorbehaltErfasst`; `nein`: `verletzt`; `offen`: `offen`. -/
def art3 (staatsangehoeriger massnahme : Bool) (vorbehalt : Wertung := .offen) : Art3Ergebnis :=
  if staatsangehoeriger = false then .nichtBetroffen
  else if massnahme = false then .keineMassnahme
  else match vorbehalt with
    | .ja => .vomVorbehaltErfasst
    | .nein => .verletzt
    | .offen => .offen

/-- Alle fünf Ausgänge von Art 3 sind erreichbar; ein Ausländer ist nicht betroffen. -/
theorem art3_alle_ausgaenge :
    art3 false true .nein = .nichtBetroffen ∧ art3 true false .nein = .keineMassnahme ∧
    art3 true true .nein = .verletzt ∧ art3 true true .ja = .vomVorbehaltErfasst ∧ art3 true true = .offen := by
  decide

/-- Ein offener Vorbehalt ergibt nie `verletzt` und nie ein Ergebnis, das nach „zulässig“ aussieht: die Maßnahme bleibt `offen`. -/
theorem art3_offen_bleibt_offen (s m : Bool) (h1 : s = true) (h2 : m = true) :
    art3 s m .offen = .offen := by
  subst h1; subst h2; rfl

end AustrianLawLean.StGG.Freizuegigkeit
