import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.AusfuehrungNichtigkeitsbeschwerde
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Nichtöffentliche Beratung des Obersten Gerichtshofs über die Nichtigkeitsbeschwerde (§§ 285c bis 285i StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 285c (`NOR40012086`), § 285d (`NOR40093278`), § 285e (`NOR40093938`), § 285f (`NOR12030603`), § 285g (`NOR12030604`), § 285h (`NOR12030605`), § 285i (`NOR40093280`).

Das Modul rechnet, **wann der Oberste Gerichtshof die Nichtigkeitsbeschwerde zuerst nichtöffentlich berät** (§ 285c), **welche Beschlüsse er dabei fassen kann**: sofortige Zurückweisung (§ 285d: Z 1 wie nach § 285a hätte zurückgewiesen werden sollen, Z 2 offenbar unbegründet bei einstimmiger Ansicht, gestützt auf Z 1 bis 8 und 11 oder § 281a), sofortiges Folgegeben (§ 285e), tatsächliche Aufklärungen (§ 285f), den Beschluss im Beschwerdeverfahren (§ 285g), die Anwendung auf § 281a (§ 285h) und **wer über die verbundene Berufung entscheidet** (§ 285i). Brücken: Das Ergebnis `zurueckweisungNach285a` des Moduls `AusfuehrungNichtigkeitsbeschwerde` ist die Eingabe der Z 1 des § 285d; der Katalog der Gründe `Nichtigkeitsgrund` aus `Nichtigkeitsgruende` (Bereich Z 1 bis 8 und 11) trägt die Z 2; das Gericht der Berufung kommt aus `Rechtsmittelgerichte.rechtsmittelgericht`.

Zitate:
* **§ 285c StPO:**
  * § 285c Abs 1: „Der Oberste Gerichtshof hat über die nach § 285 Abs. 5 an ihn gelangte Nichtigkeitsbeschwerde nur dann zuerst in nichtöffentlicher Sitzung nach Anhörung des Generalprokurators zu beraten, wenn der Generalprokurator oder der Berichterstatter einen der in den §§ 285d, 285e und 285f bezeichneten Beschlüsse beantragt.“
  * § 285c Abs 2: „Außerdem wird der Gerichtstag zur öffentlichen Verhandlung der Sache unter Beobachtung der hiefür im § 286 erteilten Vorschrift angeordnet, ohne daß es hiezu eines Beschlusses des Obersten Gerichtshofes bedarf.“
* **§ 285d StPO:**
  * § 285d Abs 1 Satz 1: „Bei der nichtöffentlichen Beratung kann die Nichtigkeitsbeschwerde sofort zurückgewiesen werden:“
  * § 285d Abs 1 Z 1: „wenn sie schon gemäß § 285a hätte zurückgewiesen werden sollen oder wenn der geltend gemachte Nichtigkeitsgrund bereits durch eine in derselben Sache ergangene Entscheidung des Obersten Gerichtshofes beseitigt ist;“
  * § 285d Abs 1 Z 2: „wenn die Nichtigkeitsbeschwerde sich auf die im § 281 Abs. 1 Z. 1 bis 8 und 11 oder im § 281a angegebenen Nichtigkeitsgründe stützt und der Oberste Gerichtshof einstimmig erachtet, daß die Beschwerde, ohne daß es einer weiteren Erörterung bedarf, als offenbar unbegründet zu verwerfen sei.“
  * § 285d Abs 2: „Der vorstehende Beschluß kann bei der nichtöffentlichen Beratung auch dann ergehen, wenn wegen anderer Nichtigkeitsgründe oder weil der Oberste Gerichtshof sich die Ausübung der ihm nach § 290 Abs. 1 zustehenden Befugnis vorbehalten will, ein Gerichtstag zur öffentlichen Verhandlung anzuberaumen ist.“
* **§ 285e StPO:**
  * § 285e Satz 1: „Bei der nichtöffentlichen Beratung über eine zum Vorteile des Angeklagten ergriffene Nichtigkeitsbeschwerde kann dieser,, sofort Folge gegeben werden, wenn sich zeigt, daß die Anordnung einer neuen Hauptverhandlung nicht zu vermeiden ist, eine Entscheidung des Obersten Gerichtshofes in der Sache selbst aber noch nicht einzutreten hat.“
  * § 285e Satz 2: „Gleiches gilt, wenn nach dem 11. Hauptstück oder § 37 SMG vorzugehen sein wird.“
* **§ 285f StPO:**
  * § 285f: „Bei der nichtöffentlichen Beratung kann ferner die Einholung tatsächlicher Aufklärungen über behauptete Formverletzungen oder Verfahrensmängel angeordnet werden.“

* **§ 285g StPO:**
  * § 285g: „Den im § 285d erwähnten Beschluß kann der Oberste Gerichtshof auch bei der Beratung über eine auf Grund des § 285b an ihn gelangte Beschwerde fassen, wenn die Ausführung der Nichtigkeitsbeschwerde überreicht oder die Frist hiezu verstrichen ist.“
* **§ 285h StPO:**
  * § 285h: „Die Bestimmungen der §§ 285c bis 285g sind auch auf Nichtigkeitsbeschwerden nach § 281a anzuwenden.“
* **§ 285i StPO:**
  * § 285i Satz 1: „Weist der Oberste Gerichtshof in nichtöffentlicher Sitzung die Nichtigkeitsbeschwerde oder die Beschwerde gegen deren Zurückweisung durch das Landesgericht zurück und war mit der Nichtigkeitsbeschwerde die Berufung verbunden, so entscheidet über diese das Oberlandesgericht.“
  * § 285i Satz 2: „Dasselbe gilt, wenn der Nichtigkeitsbeschwerde eines Angeklagten sofort Folge gegeben wird (§ 285e) und der Oberste Gerichtshof nur noch über die Berufung in Ansehung eines anderen Angeklagten zu entscheiden hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 285c: 11 Treffer, § 285d: 56, § 285e: 12, § 285f: 25, § 285g und § 285h: 0, § 285i: 15; **die übrigen nicht abgefragt**). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0120606** (`ECLI:AT:OGH0002:2006:RS0120606`): »Der Oberste Gerichtshof kann zum Vorteil des Angeklagten oder Betroffenen Nichtigkeit aus § 281 Abs 1 Z 11 - aus Gründen der Zweckmäßigkeit - auch in nichtöffentlicher Sitzung wahrnehmen, ohne die Entscheidung einem Gerichtstag zur öffentlichen Verhandlung vorbehalten zu müssen (WK-StPO § 285 i Rz 4).« Gerechnet in `z11ZumVorteilNichtoeffentlich` (Z 11 zum Vorteil auch in nichtöffentlicher Sitzung wahrnehmbar).
* **OGH RS0100253** (`ECLI:AT:OGH0002:1975:RS0100253`): »§ 285e StPO findet auch Anwendung, wenn sich bei der nichtöffentlichen Beratung über eine zugunsten des Angeklagten ergriffene, lediglich auf formelle Nichtigkeitsgründe gestützte Nichtigkeitsbeschwerde (§ 285d Abs 1 StPO) die Notwendigkeit der amtswegigen Wahrnehmung eines Feststellungsmangels ergibt (§ 290 Abs 1 StPO).« Gerechnet in `sofortFolgeGeben` (§ 285e gilt auch bei lediglich auf formelle Gründe gestützter Beschwerde, wenn sich ein amtswegig wahrzunehmender Feststellungsmangel zeigt: Eingabe: neue Hauptverhandlung nicht zu vermeiden).
* **OGH RS0100268** (`ECLI:AT:OGH0002:1975:RS0100268`): »Überzeugt sich der OGH aus Anlass einer zugunsten des Angeklagten erhobenen Nichtigkeitsbeschwerde, dass das Urteil mit vom Angeklagten nicht geltend gemachter, jedoch nach dem § 290 Abs 1 StPO zu beachtender (materieller) Nichtigkeit (Feststellungsmängel) behaftet ist, so hebt er das Urteil - mit Zustimmung der GP in nichtöffentlicher Sitzung gemäß dem § 285 e StPO auf, ohne auf die (gleichfalls auf Aufhebung gerichtete) Nichtigkeitsbeschwerde einzugehen.« Gerechnet in `sofortFolgeGeben` (zugunsten des Angeklagten, nach § 290 Abs 1 zu beachtende Nichtigkeit: Aufhebung in nichtöffentlicher Sitzung).
* **OGH RS0100087** (`ECLI:AT:OGH0002:1971:RS0100087`): »Auch wenn richtigerweise die dem OGH zur Entscheidung vorgelegte Nichtigkeitsbeschwerde vom Erstgericht als verspätet hätte zurückgewiesen werden sollen, ist der § 290 Abs 1 StPO anwendbar.« Gerechnet in `zurueckweisungNichtoeffentlichZ1` (auch eine verspätete, vom Erstgericht zurückzuweisen gewesene Nichtigkeitsbeschwerde kann der Oberste Gerichtshof nach § 285d Abs 1 Z 1 zurückweisen, und § 290 Abs 1 bleibt anwendbar).
* **OGH RS0119838** (`ECLI:AT:OGH0002:2005:RS0119838`): »Werden materiell-rechtliche Nichtigkeitsgründe schriftlich nicht gesetzmäßig dargestellt, kann eine öffentliche Verhandlung entfallen. Diese Regelung besteht auch vor dem vom Europäischen Gerichtshof für Menschenrechte extensiv ausgelegten Gebot des public hearing (Art 6 Abs 1 EMRK), weil dessen Schutzzweck nur bei einer Erörterung zugänglichen (Rechts-)Fragen unter Beachtung des dadurch verursachten Aufwandes greift.« Gerechnet in `zurueckweisungNichtoeffentlichZ1` (nicht gesetzmäßig dargestellte materiell-rechtliche Nichtigkeitsgründe: Zurückweisung bei nichtöffentlicher Beratung, eine öffentliche Verhandlung kann entfallen).
* **OGH RS0100042** (`ECLI:AT:OGH0002:1988:RS0100042`): »§ 285i StPO nF normiert die Kompetenz des Gerichtshofes II. Instanz nur zur meritorischen Erledigung einer Berufung. Ist hingegen die Berufung gemäß §§ 294 Abs 4 StPO zurückzuweisen, so entscheidet (wie schon bisher auch in den Fällen des § 285d Abs 1 Z 2 StPO) gemäß § 296 Abs 2 StPO der OGH.« Gerechnet in `berufungZustaendigkeit285i` (ist die Berufung nach § 294 Abs 4 zurückzuweisen, entscheidet der Oberste Gerichtshof nach § 296 Abs 2).
* **OGH RS0119220** (`ECLI:AT:OGH0002:2004:RS0119220`): »Macht der Angeklagte keine Nichtigkeit nach § 281 Abs 1 Z 11 StPO geltend, bedarf diese keiner amtswegigen Wahrnehmung nach § 290 Abs 1 StPO, wenn zu dessen Vorteil auch die Berufung ergriffen wurde und steht einer Zurückweisung der Nichtigkeitsbeschwerde nicht entgegen. In diesem Fall hat der Gerichtshof zweiter Instanz bei seinem Sanktionsausspruch die vorliegende Nichtigkeit zu berücksichtigen.« Gerechnet in `z11WahrgenommenDurch` (Z 11 zum Vorteil bei verbundener Berufung: der Gerichtshof zweiter Instanz berücksichtigt sie beim Sanktionsausspruch), ebenso RS0122140, RS0116501, RS0114427 und RS0116499.
* **OGH RS0123130** (`ECLI:AT:OGH0002:2008:RS0123130`): »Eine Delegierungsbefugnis des Obersten Gerichtshofs, wie sie § 288 Abs 2 Z 1, 2a und 3 StPO vorsehen, kennt § 285i StPO nicht. Mit seinem den Anschein der Befangenheit des Berufungsgerichts reklamierenden Vorbringen ist der Angeklagte auf die Möglichkeit zur Ablehnung von Gerichtspersonen zu verweisen.« Gerechnet in `delegierungMoeglich` (§ 285i kennt keine Delegierungsbefugnis des Obersten Gerichtshofs).
* **OGH RS0097284** (`ECLI:AT:OGH0002:1974:RS0097284`): »Gibt der OGH der Nichtigkeitsbeschwerde eines Angeklagten in nichtöffentlicher Sitzung gemäß § 285 e StPO Folge, so überläßt er die Entscheidung über die hinsichtlich eines Mitangeklagten, der keine Nichtigkeitsbeschwerde ergriffen hat, vorliegende Berufung dem hiefür zuständigen OLG.« Gerechnet in `berufungZustaendigkeit285i` (Folgegeben nach § 285e: die Berufung des Mitangeklagten, der keine Nichtigkeitsbeschwerde ergriffen hat, entscheidet das Oberlandesgericht).

Gelesen und nicht übernommen: RS0105625 und RS0105664 (EGMR: Waffengleichheit und Berichterstatter, Konventionsrecht ohne Bedingung), RS0114840 (nach altem Recht: Geschworenenverfahren), RS0071170 (Auskunftserteilung durch die Geschäftsstelle), RS0100151, RS0100162, RS0100164, RS0096445 und RS0100177 (Zustellung der Stellungnahme der Generalprokuratur und Teilung der Erledigung: Verfahrensgestaltung des Obersten Gerichtshofs), RS0116961, RS0130729, RS0118429, RS0116569, RS0116879, RS0117437 und RS0099013 (Darstellung der Rüge im Einzelnen), RS0130018 und RS0100197 (Einzelfälle), RS0125533, RS0130724, RS0133951, RS0125767, RS0126603, RS0100291, RS0112266, RS0100278 und RS0100293 (Einzelfälle der Aufklärungen), RS0129318 (verfassungsrechtliche Bedenken bei nichtöffentlicher Beratung: Prüfung kann bereits bei der nichtöffentlichen Beratung erfolgen; Einzelfall), RS0102529 (Aufhebung der Worte „sofern der Generalprokurator zustimmt“ durch den Verfassungsgerichtshof: der Text enthält sie nicht mehr), RS0100267, RS0100256, RS0100188 und RS0100265 (Form der Entscheidung im Einzelnen), RS0100080 (Zurückweisung der Schuldberufung: Modul `BerufungOberlandesgericht`), RS0109969, RS0129319, RS0125290 und RS0100036 (Z 11 und Berufung: Modul `EntscheidungOgh`, § 290).

## Spannungen

* **Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.** RS0100036 (der Oberste Gerichtshof prüft die mit Berufung geltend gemachte Z 11 bei Zurückweisung der Beschwerde nicht selbst und leitet den Akt nach § 285i an das Oberlandesgericht) und RS0120606 (er kann Z 11 zum Vorteil auch nichtöffentlich selbst wahrnehmen) sind kein Widerspruch: das eine verneint eine Pflicht, das andere erlaubt die Wahrnehmung; beides ist gerechnet (`z11WahrgenommenDurch`, `z11ZumVorteilNichtoeffentlich`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nur dann zuerst … wenn … beantragt‘ (§ 285c Abs 1):** gerechnet als notwendige Bedingung (der Antrag des Generalprokurators oder des Berichterstatters).
* **‚Kann … sofort zurückgewiesen werden‘ (§ 285d Abs 1):** gerechnet als hinreichende Bedingung einer Befugnis, nicht als Pflicht und nicht als Ausschluss anderer Wege.
* **‚Z 1 bis 8‘ (§ 285d Abs 1 Z 2):** Z 1a und Z 5a stehen mit Buchstabenzusatz zwischen den genannten Ziffern; der Text sagt nicht, ob sie zum Bereich gehören. Das Modell rechnet die gemeinsame Lesart `Nichtigkeitsgrund.imBereichLesart` (Eingabe, siehe Modul `Nichtigkeitsgruende`).
* **‚Offenbar unbegründet‘ (§ 285d Abs 1 Z 2):** Wertung und Eingabe; ‚einstimmig‘ ist eine Tatsache der Beratung.
* **‚Gleiches gilt‘ (§ 285e Satz 2):** gelesen als Befugnis zum sofortigen Folgegeben auch dann, wenn nach dem 11. Hauptstück oder § 37 SMG vorzugehen sein wird (Diversion).

## Befunde

* **Die Z 2 des § 285d umfasst nicht die Z 9, 10 und 10a (`zurueckweisungNichtoeffentlichZ2`):** Die Befugnis zur sofortigen Zurückweisung wegen offenbarer Unbegründetheit gilt für Z 1 bis 8 und 11 und für § 281a, nicht für die materiell-rechtlichen Gründe Z 9 und 10 und (außerhalb der Bereichsangabe) Z 10a; Z 1a und Z 5a zwischen den genannten Enden folgen der gemeinsamen Lesart (Eingabe) und sind bei Divergenz `offen`; für diese bleibt Z 1 (nicht gesetzmäßig dargestellt, RS0119838).
* **Das Oberlandesgericht entscheidet die verbundene Berufung (`berufungZustaendigkeit285i`)**, außer bei unzulässiger Berufung (Oberster Gerichtshof, RS0100042); die Funktion rechnet nur innerhalb der Voraussetzungen des § 285i (sonst `none`), die Zuständigkeit bei Rückziehung der Nichtigkeitsbeschwerde im Gerichtstag steht im Modul `BerufungOberlandesgericht`.

**Annahmen:** Die Wertungen (offenbar unbegründet, neue Hauptverhandlung unvermeidbar) und die Tatsachen (Antrag, Einstimmigkeit, verbundene Berufung) sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 58 Mutanten, 50 gültig, 48 getötet, 2 überlebt, 8 ungültig. Beide Überlebenden sind gleichwertig: Sie vertauschen nur die Operanden einer `Wertung.und`- und einer `Wertung.oder`-Verbindung (`zurueckweisungNichtoeffentlichZ2`, `sofortFolgeGeben`; kommutativ). Definition ohne gültigen Mutanten: `z11ZumVorteilNichtoeffentlich`.

## Nicht modelliert

Keine Stelle ausgenommen. Die Anordnung des Gerichtstags ohne Beschluss ist gerechnet (`gerichtstagOhneBeschluss`); die Verhandlungsvorschrift des § 286 steht im Modul `GerichtstagOgh`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 285c, 285d, 285e, 285f, 285g, 285h, 285i StPO, OGH RS0120606, RS0100253, RS0100268, RS0100087, RS0119838, RS0100042, RS0119220, RS0123130, RS0097284 | `beratung_285c_beispiele`, `zurueckweisung_285d_beispiele`, `folgegeben_285e_beispiele`, `weitere_beschluesse_beispiele`, `berufung_285i_beispiele`

namespace AustrianLawLean.StPO.NichtoeffentlicheBeratungOgh

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 285c: Wann nichtöffentlich beraten wird -/

/-- § 285c Abs 1: Der Oberste Gerichtshof hat über die nach § 285 Abs 5 an ihn gelangte Nichtigkeitsbeschwerde nur dann zuerst in nichtöffentlicher Sitzung nach Anhörung des Generalprokurators zu beraten, wenn der Generalprokurator oder der Berichterstatter einen der in den §§ 285d, 285e und 285f bezeichneten Beschlüsse beantragt (notwendige Bedingung: ohne Antrag `ausgeschlossen`, mit Antrag sagt der Absatz nichts weiter, `nichtGeregelt`).
    * @key p285c/abs1 -/
def beratungNichtoeffentlichZuerst (antragGeneralprokurator antragBerichterstatter : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (antragGeneralprokurator || antragBerichterstatter))

/-- § 285c Abs 2: Außerdem wird der Gerichtstag zur öffentlichen Verhandlung der Sache angeordnet, ohne dass es dazu eines Beschlusses des Obersten Gerichtshofes bedarf: Wird nicht nach Abs 1 nichtöffentlich entschieden, `besteht` die Anordnung ohne Beschluss; sonst sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p285c/abs2 -/
def gerichtstagOhneBeschluss (nichtoeffentlichErledigt : Bool) : Ausgang :=
  if nichtoeffentlichErledigt then .nichtGeregelt else .besteht

/-- Beispiele zu § 285c: Ohne Antrag keine nichtöffentliche Beratung; ohne nichtöffentliche Erledigung wird der Gerichtstag ohne Beschluss angeordnet. -/
theorem beratung_285c_beispiele :
    beratungNichtoeffentlichZuerst false false = .ausgeschlossen ∧ beratungNichtoeffentlichZuerst true false = .nichtGeregelt ∧
    beratungNichtoeffentlichZuerst false true = .nichtGeregelt ∧ beratungNichtoeffentlichZuerst true true = .nichtGeregelt ∧
    gerichtstagOhneBeschluss false = .besteht ∧ gerichtstagOhneBeschluss true = .nichtGeregelt := by
  decide

/-! ## § 285d: Sofortige Zurückweisung -/

/-- § 285d Abs 1 Z 1 (mit RS0100087 und RS0119838): Die Nichtigkeitsbeschwerde kann sofort zurückgewiesen werden, wenn sie schon nach § 285a hätte zurückgewiesen werden sollen (Eingabe: das Ergebnis von `AusfuehrungNichtigkeitsbeschwerde.zurueckweisungNach285a`) oder wenn der geltend gemachte Nichtigkeitsgrund bereits durch eine in derselben Sache ergangene Entscheidung des Obersten Gerichtshofes beseitigt ist. Die Befugnis `besteht`, wenn eines davon `besteht`/`ja`; sonst `offen`, wenn eines offen ist; sonst `nichtGeregelt`.
    * @key p285d/abs1/satz1, p285d/abs1/z1 -/
def zurueckweisungNichtoeffentlichZ1 (nach285aZurueckzuweisen : Ausgang) (grundDurchEntscheidungDesOghBeseitigt : Wertung) : Ausgang :=
  if nach285aZurueckzuweisen == .besteht || grundDurchEntscheidungDesOghBeseitigt == .ja then .besteht
  else if nach285aZurueckzuweisen == .offen || grundDurchEntscheidungDesOghBeseitigt == .offen then .offen
  else .nichtGeregelt

/-- § 285d Abs 1 Z 2: Stützt sich die Nichtigkeitsbeschwerde auf die in § 281 Abs 1 Z 1 bis 8 und 11 oder in § 281a angegebenen Nichtigkeitsgründe und erachtet der Oberste Gerichtshof einstimmig, dass sie ohne weitere Erörterung als offenbar unbegründet zu verwerfen sei, kann sie sofort zurückgewiesen werden. Hinreichende Bedingung: Befugnis `besteht`, wenn Grund im Bereich (Z 1 bis 8, Z 11, § 281a), Einstimmigkeit und offenbare Unbegründetheit zusammenkommen; sonst `nichtGeregelt`, bei offener Wertung `offen`. Die Z 9 und 10 sind nicht im Bereich. Die eingeschobenen Gründe Z 1a und Z 5a zwischen Z 1 und Z 8 (Z 10a liegt außerhalb) behandelt die gemeinsame Lesart `Nichtigkeitsgrund.imBereichLesart` (Eingabe, bei Divergenz `offen`).
    * @key p285d/abs1/z2 -/
def zurueckweisungNichtoeffentlichZ2 (g : Option Nichtigkeitsgrund) (istParagraph281a einstimmig : Bool) (offenbarUnbegruendet : Wertung)
    (eingeschobeneGruendeGehoeren : Wertung) : Ausgang :=
  let imBereich : Wertung := if istParagraph281a then .ja else (match g with
    | some g => Wertung.oder (g.imBereichLesart .z1 .z8 eingeschobeneGruendeGehoeren) (Wertung.ofBool (g == .z11))
    | none => .nein)
  vonWertungHinreichend (Wertung.und (Wertung.und imBereich (Wertung.ofBool einstimmig)) offenbarUnbegruendet)

/-- § 285d Abs 2: Der Beschluss kann bei der nichtöffentlichen Beratung auch dann ergehen, wenn wegen anderer Nichtigkeitsgründe oder weil sich der Oberste Gerichtshof die Ausübung der Befugnis nach § 290 Abs 1 vorbehalten will, ein Gerichtstag anzuberaumen ist: Dann ist das Ergebnis des Beschlusses nach Abs 1 nicht gehindert (`besteht`, wenn Abs 1 `besteht`); sonst sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p285d/abs2 -/
def teilbeschlussTrotzGerichtstag (gerichtstagAnzuberaumen : Bool) (beschlussNachAbs1 : Ausgang) : Ausgang :=
  if gerichtstagAnzuberaumen then (match beschlussNachAbs1 with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt)
  else .nichtGeregelt

/-- Beispiele zu § 285d: Z 1 aus § 285a oder aus der Entscheidung des Obersten Gerichtshofs; Z 2 nur im Bereich der Gründe mit Einstimmigkeit und offenbarer Unbegründetheit (Z 9 und 10a nicht, § 281a ja); Abs 2 trotz Gerichtstag. -/
theorem zurueckweisung_285d_beispiele :
    zurueckweisungNichtoeffentlichZ1 .besteht .nein = .besteht ∧ zurueckweisungNichtoeffentlichZ1 .nichtGeregelt .ja = .besteht ∧
    zurueckweisungNichtoeffentlichZ1 .nichtGeregelt .nein = .nichtGeregelt ∧ zurueckweisungNichtoeffentlichZ1 .offen .nein = .offen ∧
    zurueckweisungNichtoeffentlichZ1 .nichtGeregelt .offen = .offen ∧
    zurueckweisungNichtoeffentlichZ2 (some .z4) false true .ja .nein = .besteht ∧ zurueckweisungNichtoeffentlichZ2 (some .z11) false true .ja .nein = .besteht ∧
    zurueckweisungNichtoeffentlichZ2 (some .z8) false true .ja .nein = .besteht ∧ zurueckweisungNichtoeffentlichZ2 (some .z1) false true .ja .nein = .besteht ∧
    zurueckweisungNichtoeffentlichZ2 (some .z1a) false true .ja .ja = .besteht ∧ zurueckweisungNichtoeffentlichZ2 (some .z1a) false true .ja .nein = .nichtGeregelt ∧
    zurueckweisungNichtoeffentlichZ2 (some .z1a) false true .ja .offen = .offen ∧ zurueckweisungNichtoeffentlichZ2 (some .z5a) false true .ja .ja = .besteht ∧
    zurueckweisungNichtoeffentlichZ2 (some .z5a) false true .ja .nein = .nichtGeregelt ∧
    zurueckweisungNichtoeffentlichZ2 (some .z9a) false true .ja .ja = .nichtGeregelt ∧ zurueckweisungNichtoeffentlichZ2 (some .z10) false true .ja .ja = .nichtGeregelt ∧
    zurueckweisungNichtoeffentlichZ2 (some .z10a) false true .ja .ja = .nichtGeregelt ∧ zurueckweisungNichtoeffentlichZ2 none true true .ja .nein = .besteht ∧
    zurueckweisungNichtoeffentlichZ2 (some .z4) false false .ja .nein = .nichtGeregelt ∧ zurueckweisungNichtoeffentlichZ2 (some .z4) false true .nein .nein = .nichtGeregelt ∧
    zurueckweisungNichtoeffentlichZ2 (some .z4) false true .offen .nein = .offen ∧ zurueckweisungNichtoeffentlichZ2 none false true .ja .nein = .nichtGeregelt ∧
    teilbeschlussTrotzGerichtstag true .besteht = .besteht ∧ teilbeschlussTrotzGerichtstag true .offen = .offen ∧
    teilbeschlussTrotzGerichtstag true .ausgeschlossen = .nichtGeregelt ∧ teilbeschlussTrotzGerichtstag false .besteht = .nichtGeregelt ∧
    zurueckweisungNichtoeffentlichZ1 (AustrianLawLean.StPO.AusfuehrungNichtigkeitsbeschwerde.zurueckweisungNach285a .nichtGeregelt .besteht .nichtGeregelt) .nein = .besteht := by
  decide

/-! ## § 285e: Sofortiges Folgegeben -/

/-- § 285e (mit RS0100253 und RS0100268): Bei der nichtöffentlichen Beratung über eine zum Vorteil des Angeklagten ergriffene Nichtigkeitsbeschwerde kann dieser sofort Folge gegeben werden, wenn sich zeigt, dass die Anordnung einer neuen Hauptverhandlung nicht zu vermeiden ist und eine Entscheidung in der Sache selbst noch nicht einzutreten hat (Satz 1); gleiches gilt, wenn nach dem 11. Hauptstück oder § 37 SMG vorzugehen sein wird (Satz 2). Hinreichende Bedingung einer Befugnis: `besteht`, wenn die Beschwerde zum Vorteil ergriffen wurde und eine der beiden Konstellationen gegeben ist; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p285e/t1/satz1, p285e/t1/satz2 -/
def sofortFolgeGeben (zumVorteilErgriffen : Bool) (neueHauptverhandlungNichtZuVermeiden entscheidungInDerSacheNochNichtEinzutreten nach11HauptstueckOderParagraph37SmgVorzugehen : Wertung) : Ausgang :=
  if zumVorteilErgriffen then
    vonWertungHinreichend (Wertung.oder (Wertung.und neueHauptverhandlungNichtZuVermeiden entscheidungInDerSacheNochNichtEinzutreten) nach11HauptstueckOderParagraph37SmgVorzugehen)
  else .nichtGeregelt

/-- Rechtsprechung (RS0120606) zu § 285e: Der Oberste Gerichtshof kann zum Vorteil des Angeklagten Nichtigkeit aus Z 11 aus Gründen der Zweckmäßigkeit auch in nichtöffentlicher Sitzung wahrnehmen, ohne die Entscheidung einem Gerichtstag vorbehalten zu müssen (`besteht`, wenn Z 11 zum Vorteil vorliegt; sonst `nichtGeregelt`, `offen` bleibt `offen`).
    * Rechtsprechung zu § 285e. -/
def z11ZumVorteilNichtoeffentlich (nichtigkeitZ11ZumVorteil : Wertung) : Ausgang :=
  vonWertungHinreichend nichtigkeitZ11ZumVorteil

/-- Beispiele zu § 285e: Folge geben nur bei Beschwerde zum Vorteil und bei unvermeidbarer neuer Hauptverhandlung (beides) oder bei Diversion. -/
theorem folgegeben_285e_beispiele :
    sofortFolgeGeben true .ja .ja .nein = .besteht ∧ sofortFolgeGeben true .ja .nein .nein = .nichtGeregelt ∧
    sofortFolgeGeben true .nein .ja .nein = .nichtGeregelt ∧ sofortFolgeGeben true .nein .nein .ja = .besteht ∧
    sofortFolgeGeben false .ja .ja .ja = .nichtGeregelt ∧ sofortFolgeGeben true .offen .ja .nein = .offen ∧
    z11ZumVorteilNichtoeffentlich .ja = .besteht ∧ z11ZumVorteilNichtoeffentlich .nein = .nichtGeregelt ∧ z11ZumVorteilNichtoeffentlich .offen = .offen := by
  decide

/-! ## §§ 285f bis 285h: Aufklärungen, Beschwerdeverfahren, § 281a -/

/-- § 285f: Bei der nichtöffentlichen Beratung kann ferner die Einholung tatsächlicher Aufklärungen über behauptete Formverletzungen oder Verfahrensmängel angeordnet werden (hinreichende Bedingung: Gegenstand sind behauptete Formverletzungen oder Verfahrensmängel: `besteht`, sonst `nichtGeregelt`, `offen` bleibt `offen`); außerhalb der nichtöffentlichen Beratung sagt § 285f nichts (`nichtGeregelt`).
    * @key p285f/t1 -/
def aufklaerungAnordnen (nichtoeffentlicheBeratung : Bool) (gegenstandBehauptetFormverletzungOderVerfahrensmangel : Wertung) : Ausgang :=
  if nichtoeffentlicheBeratung then vonWertungHinreichend gegenstandBehauptetFormverletzungOderVerfahrensmangel else .nichtGeregelt

/-- § 285g: Den im § 285d erwähnten Beschluss kann der Oberste Gerichtshof auch bei der Beratung über eine auf Grund des § 285b an ihn gelangte Beschwerde fassen, wenn die Ausführung der Nichtigkeitsbeschwerde überreicht oder die Frist hiezu verstrichen ist: Im Beschwerdeverfahren mit Ausführung oder Fristablauf gilt das Ergebnis des Beschlusses nach § 285d (`besteht`, `offen`), sonst sagt § 285g nichts (`nichtGeregelt`).
    * @key p285g/t1 -/
def beschlussNach285dImBeschwerdeverfahren (imBeschwerdeverfahrenNach285b ausfuehrungUeberreichtOderFristVerstrichen : Bool) (beschlussNach285d : Ausgang) : Ausgang :=
  if imBeschwerdeverfahrenNach285b && ausfuehrungUeberreichtOderFristVerstrichen then (match beschlussNach285d with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt)
  else .nichtGeregelt

/-- § 285h: Die Bestimmungen der §§ 285c bis 285g sind auch auf Nichtigkeitsbeschwerden nach § 281a anzuwenden: Die Anwendung `besteht`, wenn es um eine Beschwerde nach § 281a geht; sonst sagt § 285h nichts (`nichtGeregelt`).
    * @key p285h/t1 -/
def anwendbarAufParagraph281a (nichtigkeitsbeschwerdeNach281a : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeNach281a then .besteht else .nichtGeregelt

/-- Beispiele zu §§ 285f bis 285h: Aufklärungen bei behaupteten Formverletzungen; der Beschluss im Beschwerdeverfahren nur nach Ausführung oder Fristablauf; die Bestimmungen gelten auch für § 281a (die Z 2 des § 285d nennt ihn ausdrücklich). -/
theorem weitere_beschluesse_beispiele :
    aufklaerungAnordnen true .ja = .besteht ∧ aufklaerungAnordnen true .nein = .nichtGeregelt ∧ aufklaerungAnordnen true .offen = .offen ∧
    aufklaerungAnordnen false .ja = .nichtGeregelt ∧
    beschlussNach285dImBeschwerdeverfahren true true .besteht = .besteht ∧ beschlussNach285dImBeschwerdeverfahren true false .besteht = .nichtGeregelt ∧
    beschlussNach285dImBeschwerdeverfahren false true .besteht = .nichtGeregelt ∧ beschlussNach285dImBeschwerdeverfahren true true .offen = .offen ∧
    beschlussNach285dImBeschwerdeverfahren true true .ausgeschlossen = .nichtGeregelt ∧
    anwendbarAufParagraph281a true = .besteht ∧ anwendbarAufParagraph281a false = .nichtGeregelt := by
  decide

/-! ## § 285i: Die verbundene Berufung -/

/-- § 285i und RS0100042, RS0097284: Weist der Oberste Gerichtshof in nichtöffentlicher Sitzung die Nichtigkeitsbeschwerde oder die Beschwerde gegen deren Zurückweisung durch das Landesgericht zurück und war mit der Nichtigkeitsbeschwerde die Berufung verbunden (Satz 1), oder wird der Nichtigkeitsbeschwerde eines Angeklagten sofort Folge gegeben (§ 285e) und hätte der Oberste Gerichtshof nur noch über die Berufung in Ansehung eines anderen Angeklagten zu entscheiden (Satz 2), entscheidet über die Berufung das Oberlandesgericht (das Gericht aus `Rechtsmittelgerichte.rechtsmittelgericht` für die Berufung gegen das Urteil des Schöffengerichts); ist in diesen Fällen die Berufung nach § 294 Abs 4 zurückzuweisen, entscheidet nach § 296 Abs 2 der Oberste Gerichtshof (RS0100042). Außerhalb der Voraussetzungen des § 285i sagt die Funktion nichts (`none`), auch wenn die Berufung unzulässig ist.
    * @key p285i/t1/satz1, p285i/t1/satz2 -/
def berufungZustaendigkeit285i (zurueckgewiesenNichtoeffentlich berufungVerbunden folgeGegebenUndNurBerufungEinesAnderenAngeklagten berufungNach294Abs4Zurueckzuweisen : Bool) : Option Gerichtsstufe :=
  if (zurueckgewiesenNichtoeffentlich && berufungVerbunden) || folgeGegebenUndNurBerufungEinesAnderenAngeklagten then
    if berufungNach294Abs4Zurueckzuweisen then some .obersterGerichtshof
    else some (AustrianLawLean.StPO.Rechtsmittelgerichte.rechtsmittelgericht .schoeffengericht .berufung)
  else none

/-- Die Nichtigkeit aus Z 11 (zum Vorteil, nicht aufgegriffen) bei zurückgewiesener Nichtigkeitsbeschwerde und verbundener Berufung zum Vorteil nimmt das Oberlandesgericht wahr (RS0119220, RS0122140, RS0114427, RS0116499, RS0116501): das Ergebnis ist das Gericht der Berufung; sonst `none`.
    * Rechtsprechung zu § 285i. -/
def z11WahrgenommenDurch (nichtigkeitsbeschwerdeZurueckgewiesen berufungVerbundenZumVorteil nichtigkeitZ11NichtAufgegriffen : Bool) : Option Gerichtsstufe :=
  if nichtigkeitsbeschwerdeZurueckgewiesen && berufungVerbundenZumVorteil && nichtigkeitZ11NichtAufgegriffen then
    some (AustrianLawLean.StPO.Rechtsmittelgerichte.rechtsmittelgericht .schoeffengericht .berufung)
  else none

/-- Rechtsprechung (RS0123130) zu § 285i: Eine Delegierungsbefugnis des Obersten Gerichtshofs, wie sie § 288 Abs 2 Z 1, 2a und 3 vorsehen, kennt § 285i nicht (`ausgeschlossen`); im Verfahren nach § 288 sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 285i. -/
def delegierungMoeglich (imVerfahrenNach285i : Bool) : Ausgang :=
  if imVerfahrenNach285i then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 285i: Das Oberlandesgericht entscheidet bei verbundener Berufung nach Zurückweisung und bei sofortigem Folgegeben für einen anderen Angeklagten; bei unzulässiger Berufung der Oberste Gerichtshof; Z 11 nimmt das Oberlandesgericht wahr; keine Delegierung. -/
theorem berufung_285i_beispiele :
    berufungZustaendigkeit285i true true false false = some .oberlandesgericht ∧ berufungZustaendigkeit285i true false false false = none ∧
    berufungZustaendigkeit285i false true false false = none ∧ berufungZustaendigkeit285i false false true false = some .oberlandesgericht ∧
    berufungZustaendigkeit285i true true false true = some .obersterGerichtshof ∧ berufungZustaendigkeit285i false false false true = none ∧
    z11WahrgenommenDurch true true true = some .oberlandesgericht ∧ z11WahrgenommenDurch true true false = none ∧
    z11WahrgenommenDurch false true true = none ∧ z11WahrgenommenDurch true false true = none ∧
    delegierungMoeglich true = .ausgeschlossen ∧ delegierungMoeglich false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.NichtoeffentlicheBeratungOgh
