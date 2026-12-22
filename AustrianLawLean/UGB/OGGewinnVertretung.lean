import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGAnmeldungBeteiligung
import AustrianLawLean.UGB.ProkuraUmfangWiderruf
import AustrianLawLean.UGB.ProkuraErteilungUmfang
import AustrianLawLean.UGB.OGGeschaeftsfuehrung

/-!
# Offene Gesellschaft: Gewinn und Verlust, Entnahmen, Gesamthand und Vertretungsmacht (§§ 120 bis 127 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 120 (`NOR40069836`), § 121 (`NOR40165284`), § 122 (`NOR40069838`), § 124 (`NOR40069840`), § 126 (`NOR40069842`), § 127 (`NOR40165285`).

Der dritte Titel der Gesellschafterverhältnisse regelt die Ergebnisverteilung (§§ 120 bis 122: Ermittlung am Geschäftsjahresende, Verteilung nach Kapitalanteilen mit Sonderregeln für Arbeitsgesellschafter, Auszahlung und Entnahmen), die Gesamthandbindung (§ 124) und die Vertretungsmacht der Gesellschafter nach außen (§§ 126, 127). Für die Beschränkung der Vertretungsmacht gilt dieselbe Regel wie bei der Prokura (§ 50, Modul `ProkuraUmfangWiderruf`); der Entzug folgt dem Entzug der Geschäftsführungsbefugnis (§ 117, Modul `OGGeschaeftsfuehrung`). Die Vertretungsbefugnis im Einzelnen (§ 125) und die Haftung (§ 128) stehen im Modul `Personengesellschaften`, die Beteiligungsverhältnisse (§ 109) im Modul `OGAnmeldungBeteiligung`.

Zitate:
* **§ 120 UGB:**
  * § 120: „Am Schluß jedes Geschäftsjahrs wird auf Grund des Jahresabschlusses oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, nach den Ergebnissen einer sonstigen Abrechnung der Gewinn oder der Verlust des Jahres ermittelt und für jeden Gesellschafter sein Anteil daran berechnet.“
* **§ 121 UGB:**
  * § 121 Abs 1 Satz 1: „Sofern alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind, wird der Gewinn und Verlust eines Geschäftsjahres den Gesellschaftern im Verhältnis ihrer Kapitalanteile zugewiesen (§ 109 Abs. 1).“
  * § 121 Abs 1 Satz 2: „Enthält der Gesellschaftsvertrag eine abweichende Bestimmung nur über den Anteil am Gewinn oder über den Anteil am Verlust, so gilt sie im Zweifel für Gewinn und Verlust.“
  * § 121 Abs 2: „Sind die Gesellschafter nicht in gleichem Ausmaß zur Mitwirkung verpflichtet, so ist dies bei der Zuweisung des Gewinns angemessen zu berücksichtigen.“
  * § 121 Abs 3 Satz 1: „Arbeitsgesellschaftern ohne Kapitalanteil ist ein den Umständen nach angemessener Betrag des Jahresgewinns zuzuweisen.“
  * § 121 Abs 3 Satz 2: „Der diesen Betrag übersteigende Teil des Jahresgewinns wird sodann den Gesellschaftern im Verhältnis ihrer Beteiligung zugewiesen.“
  * § 121 Abs 4: „Die Gesellschafterstellung steht der Vereinbarung eines Entgelts für der Gesellschaft geleistete Dienste nicht entgegen.“
* **§ 122 UGB:**
  * § 122 Abs 1 Satz 1: „Jeder Gesellschafter hat Anspruch auf Auszahlung seines Gewinnanteils.“
  * § 122 Abs 1 Satz 2: „Der Anspruch kann jedoch nicht geltend gemacht werden, soweit die Auszahlung zum offenbaren Schaden der Gesellschaft gereicht, die Gesellschafter ein anderes beschließen oder der Gesellschafter vereinbarungswidrig seine Einlage nicht geleistet hat.“
  * § 122 Abs 2: „Im Übrigen ist ein Gesellschafter nicht befugt, ohne Einwilligung der anderen Gesellschafter Entnahmen zu tätigen.“
* **§ 124 UGB:**
  * § 124 Abs 1: „Soweit im Gesellschaftsvertrag nichts anderes bestimmt ist, kann ein Gesellschafter nicht ohne Zustimmung aller Gesellschafter über seinen Gesellschaftsanteil verfügen.“
  * § 124 Abs 2: „Gegen eine Forderung, die zum Gesellschaftsvermögen gehört, kann der Schuldner nicht eine ihm gegen einen einzelnen Gesellschafter zustehende Forderung aufrechnen.“
  * § 124 Abs 3 Satz 1: „Die Ansprüche, die den Gesellschaftern aus dem Gesellschaftsverhältnis gegeneinander oder gegen die Gesellschaft zustehen, sind nicht übertragbar und nicht pfändbar.“
  * § 124 Abs 3 Satz 2: „Ausgenommen sind die einem Gesellschafter aus der Geschäftsführung zustehenden Ansprüche, soweit deren Befriedigung vor der Auseinandersetzung verlangt werden kann, sowie die Ansprüche auf einen Gewinnanteil oder auf das, was dem Gesellschafter bei der Auseinandersetzung zukommt.“
* **§ 126 UGB:**
  * § 126 Abs 1: „Die Vertretungsmacht der Gesellschafter erstreckt sich auf alle gerichtlichen und außergerichtlichen Geschäfte und Rechtshandlungen einschließlich der Veräußerung und Belastung von Grundstücken sowie der Erteilung und des Widerrufs einer Prokura.“
  * § 126 Abs 2: „Eine Beschränkung des Umfanges der Vertretungsmacht ist Dritten gegenüber unwirksam; dies gilt insbesondere von der Beschränkung, daß sich die Vertretung nur auf gewisse Geschäfte oder Arten von Geschäften erstrecken oder daß sie nur unter gewissen Umständen oder für eine gewisse Zeit oder an einzelnen Orten stattfinden soll.“
  * § 126 Abs 3: „In Betreff der Beschränkung auf den Betrieb einer von mehreren Niederlassungen der Gesellschaft finden die Vorschriften des § 50 Abs. 3 entsprechende Anwendung.“
* **§ 127 UGB:**
  * § 127: „Die Vertretungsmacht kann einem Gesellschafter aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche Entscheidung entzogen werden, wenn ein wichtiger Grund vorliegt; ein solcher Grund ist insbesondere grobe Pflichtverletzung oder Unfähigkeit zur ordnungsmäßigen Vertretung der Gesellschaft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 120 (0 Treffer), § 121 (0), § 122 (0), § 124 (3), § 126 (2), § 127 (1). Nicht abgefragt: VwGH und VfGH.
* **RS0061550** (`ECLI:AT:OGH0002:1977:RS0061550`, 5Ob308/76 u. a.; 2016-01-19), zu § 124: »Die Mitgliedschaft an einer Personengesellschaft ist nach der gesetzlichen Regel unübertragbar, wohl aber auf Grund des Gesellschaftsvertrages oder mit Zustimmung aller Gesellschafter und des Beitretenden.« Das geht über den Wortlaut des § 124 Abs 1 hinaus, der von der Verfügung über den Anteil spricht: Bei der Übertragung an einen Dritten kommt die Zustimmung des Beitretenden hinzu (`OGGewinnVertretung.verfuegungUeberAnteilZulaessig`).
* **RS0123002** (`ECLI:AT:OGH0002:2007:RS0123002`, 6Ob224/07w; 6Ob43/09f; 2009-04-16), zu § 126: »Dieses Ergebnis widerspricht dem Grundsatz, dass der Prokurist vom Prinzipal verschieden sein muss und niemand sein eigener Bevollmächtigter sein kann. Dies gilt auch für den gesetzlichen Vertreter des Unternehmens, weil er die Person des Geschäftsinhabers repräsentiert.« Der Grundsatz steht im Modul `ProkuraErteilungUmfang` (`ProkuraErteilungUmfang.prokuraAnOrgan`); hier wird er nicht wiederholt, sondern im Satz `OGGewinnVertretung.og_gewinn_prokura_organ_beispiele` angewandt; der Fall der GmbH & Co KG (Komplementärgesellschaft, Geschäftsführer) ist nicht eigens modelliert.
* **RS0114556** (`ECLI:AT:OGH0002:2000:RS0114556`, 1Ob137/00d; 6Ob224/07w; 6Ob43/09f; 2009-04-16), zu § 126: »Der Gesetzgeber erstrebt den Schutz des Rechtsverkehrs in dessen Vertrauen darauf, dass Rechtsgeschäfte, die mit der GmbH eingegangen werden, auch wirksam sind.« Betrifft die GmbH; der Gedanke deckt sich mit § 126 Abs 2 (Beschränkung der Vertretungsmacht Dritten gegenüber unwirksam), eine Analogie wird nicht modelliert.
* **RW0001034** (`ECLI:AT:OLG0009:2023:RW0001034`, 33R69/23v; 2023-07-17), zu § 127: Verfahrensrecht der GmbH (einheitliche Streitpartei), nicht übertragen; siehe Modul `OGGeschaeftsfuehrung`.
* **Gelesen und als nicht einschlägig gestrichen:** RS0129977 (Wertpapierbegriff im Kapitalmarktgesetz, § 124 betrifft die Gesamthand nicht) und RS0122219 (Verschmelzung einer Kapitalgesellschaft als Kommanditistin, § 177 UGB entsprechend: betrifft die Kommanditgesellschaft).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 120: Ob „nach den Vorschriften des Dritten Buches“ eine Pflicht zur Rechnungslegung besteht, ist Eingabe; die Pflicht selbst steht im Modul `Rechnungslegung`.
* § 120: Der Anteil jedes Gesellschafters wird „berechnet“; wie er verteilt wird, regelt § 121. Die Rundung nennt der Text nicht; das Modell rundet je Anteil ab (ein Rest bleibt unverteilt).
* § 121 Abs 1 Satz 1: „sofern alle … in gleichem Ausmaß zur Mitwirkung verpflichtet sind“; fehlt das und gilt für das verteilte Ergebnis keine Bestimmung des Vertrags, sagt Abs 2 für den Gewinn nur „angemessen zu berücksichtigen“ und zum Verlust nichts. Das Modell gibt dann `offen`, nicht eine Verteilung.
* § 121 Abs 1 Satz 2: „im Zweifel“: Steht fest, dass die abweichende Bestimmung nur für Gewinn oder nur für Verlust gewollt ist, gilt sie nur dafür; sonst für beide (Eingabe: ob das feststeht).
* § 121 Abs 3: Ein „den Umständen nach angemessener Betrag“ für Arbeitsgesellschafter ist eine Wertung; das Modell nimmt ihn als Eingabe und rechnet nur den Rest aus. Übersteigt er den Jahresgewinn, wird er auf den Jahresgewinn begrenzt (Annahme). Bleibt ein Rest und ist die Summe der Beteiligungen null, gibt das Modell für den Rest `offen`. Ob der Rest den Arbeitsgesellschaftern ohne Kapitalanteil mit zugewiesen wird („im Verhältnis ihrer Beteiligung“), hängt an der Beteiligung (§ 109 Abs 1, dort offen).
* § 122 Abs 1 Satz 2: „soweit“ erlaubt eine teilweise Sperre; der Betrag, dessen Auszahlung zum offenbaren Schaden gereicht, ist Eingabe (Feld `Sperre.schadensbetrag`), die Einlagenrückstände wirken in ihrer Höhe. Der Sperrgrund „zum offenbaren Schaden der Gesellschaft“ ist eine Wertung; wo der Schaden offen ist, gibt das Modell eine Spanne (kleinster und größter auszahlbarer Betrag).
* § 122 Abs 2: „im Übrigen“ trennt die Entnahme vom Gewinnanspruch: Entnahmen innerhalb des auszahlbaren Gewinns sind der Gewinnanspruch nach Abs 1 (Annahme); darüber hinaus ist die Einwilligung der anderen notwendig, aber nicht hinreichend: ohne sie `Wertung.nein`, mit ihr `Wertung.offen`.
* § 124 Abs 1: „nicht ohne Zustimmung aller“ nennt eine notwendige Bedingung; das Modell gibt ohne sie `Wertung.nein`, mit ihr `Wertung.offen`; eine Abrede im Gesellschaftsvertrag geht vor (§ 108). Erlaubt der Vertrag die Verfügung, gilt bei Übertragung an einen Dritten ohne dessen Zustimmung `offen` (RS0061550 nennt den Vertrag als eigenen Weg; ob „und des Beitretenden“ auch diesen Weg erfasst, lässt der Satz offen). Verbietet er sie, gibt das Modell `nein` auch bei Zustimmung aller (**Annahme**: dass alle gemeinsam den Vertrag ändern könnten, ist nicht modelliert).
* § 126 Abs 2 und 3: Die Beschränkung der Vertretungsmacht regelt `ProkuraUmfangWiderruf.wirkungGegenDritte`; das Modul nimmt sie unverändert (mit dem Ergebnis `Wirkung.offen` bei verschiedenen Firmen als notwendiger Bedingung).
* § 124 Abs 3 Satz 2: Der Text nimmt Geschäftsführungsansprüche nur aus, „soweit deren Befriedigung vor der Auseinandersetzung verlangt werden kann“; das Modell fragt das mit einer Eingabe ab.
* § 126 Abs 1: Das Modell nennt die Handlungen, die der Text aufzählt; was darüber hinaus „alle gerichtlichen und außergerichtlichen Geschäfte“ sind, ist die Summe der ersten beiden Arten.
* § 127: Das Modell prüft die Voraussetzungen (Klage aller übrigen, wichtiger Grund), nicht die Entscheidung des Gerichts („kann … entzogen werden“).

## Befunde

* **Ergebnisgrundlage und Verteilung nach Kapitalanteilen, Abweichungen nach Gewinn und Verlust, ungleiche Mitwirkung offen (`OGGewinnVertretung.og_gewinn_grundlage_beispiele`, `OGGewinnVertretung.og_gewinn_verteilung_beispiele`, `OGGewinnVertretung.zweifelsregel_beispiele`, `OGGewinnVertretung.anteile_beispiele`).**
* **Arbeitsgesellschafter: angemessener Betrag, dann Rest nach Beteiligung; Entgelt für Dienste (`OGGewinnVertretung.arbeitsgesellschafter_beispiele`, `OGGewinnVertretung.og_gewinn_entgelt_beispiele`).**
* **Auszahlung des Gewinnanteils mit Sperrgründen, Entnahmen (`OGGewinnVertretung.auszahlbar_beispiele`, `OGGewinnVertretung.og_gewinn_entnahme_beispiele`).**
* **Gesamthandbindung: Verfügung, Aufrechnung, Übertragung und Pfändung von Ansprüchen (`OGGewinnVertretung.og_gewinn_verfuegung_beispiele`, `OGGewinnVertretung.og_gewinn_aufrechnung_beispiele`, `OGGewinnVertretung.og_gewinn_verbot_beispiele`).**
* **Vertretungsmacht: Umfang, unwirksame Beschränkung, Niederlassung, Entzug (`OGGewinnVertretung.vertretungsmacht_beispiele`, `OGGewinnVertretung.og_gewinn_beschraenkung_beispiele`, `OGGewinnVertretung.og_gewinn_prokura_organ_beispiele`, `OGGewinnVertretung.entzug_vertretung_beispiele`).**

**Annahmen:** (1) Beträge sind Cent; Teilungen runden ab. (2) Gesellschafter werden durch ihre Gewichte (Kapitalanteile, Beteiligung) in einer Liste bezeichnet. (3) Die Wertungen („offenbarer Schaden“, „wichtiger Grund“, „angemessen“) sind Eingaben oder bleiben `Wertung.offen`. (4) Der Vorrang des Gesellschaftsvertrags (§ 108) gilt für die §§ 120 bis 122; Abweichungen stehen als Eingabe.

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 62 Mutanten, 56 gültig, 56 getötet, 0 überlebt, 6 ungültig. `wirkungBeschraenkung` ist eine Abkürzung für `ProkuraUmfangWiderruf.wirkungGegenDritte` und hat keinen gültigen Werkzeug-Mutanten; Handmutant (konstant `unwirksam`) wird von `wirkung_beschraenkung_ist_p50` getötet. Die Sätze `wirkung_beschraenkung_ist_p50`, `og_gewinn_beschraenkung_beispiele` und `og_gewinn_prokura_organ_beispiele` haben keinen Werkzeug-Mutanten, weil die Definitionen woanders stehen (`ProkuraUmfangWiderruf`, `ProkuraErteilungUmfang`); dort prüft der Mutationstest sie. Ungültige Mutanten übersetzen nicht und zählen nicht.

Nachtrag 22. Dezember 2026 (geändert: `verteilung`, neu: `abredeErfasst`): nur diese beiden erneut mutiert, 21 Mutanten, 20 gültig, 20 getötet, 0 überlebt, 1 ungültig.

Nachtrag 22. Dezember 2026 (geändert: `verfuegungUeberAnteilZulaessig`, `arbeitsgesellschafterZuweisung`): nur diese beiden erneut mutiert, 27 Mutanten, 23 gültig, 23 getötet, 0 überlebt, 4 ungültig.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 120 bis 127 sind einer Definition zugeordnet. Das Gerichtsverfahren des Entzugs und die Bemessung des angemessenen Betrags für Arbeitsgesellschafter stehen außerhalb des Textes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120 bis 122, 124, 126, 127 UGB (Ergebnisverteilung, Arbeitsgesellschafter, Auszahlung, Entnahmen, Gesamthandbindung, Vertretungsmacht), OGH RS0061550, RS0123002 | `og_gewinn_verteilung_beispiele`, `zweifelsregel_beispiele`, `arbeitsgesellschafter_beispiele`, `auszahlbar_beispiele`, `og_gewinn_entnahme_beispiele`, `og_gewinn_verfuegung_beispiele`, `og_gewinn_beschraenkung_beispiele`

namespace AustrianLawLean.UGB.OGGewinnVertretung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.OGAnmeldungBeteiligung (massgeblich)
open AustrianLawLean.UGB.ProkuraUmfangWiderruf (Gegenstand Wirkung Niederlassung)

/-! ## § 120: Ermittlung -/

/-- Die Grundlage der Ergebnisermittlung. -/
inductive Grundlage where
  /-- Der Jahresabschluss. -/
  | jahresabschluss
  /-- Eine sonstige Abrechnung, wenn nach dem Dritten Buch keine Pflicht zur Rechnungslegung besteht. -/
  | sonstigeAbrechnung
  deriving DecidableEq, Repr

/-- § 120: Am Schluss jedes Geschäftsjahres wird auf Grund des Jahresabschlusses oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, nach den
    Ergebnissen einer sonstigen Abrechnung der Gewinn oder Verlust ermittelt.
    @key p120/t1 -/
def ergebnisgrundlage (rechnungslegungspflicht : Bool) : Grundlage :=
  if rechnungslegungspflicht then .jahresabschluss else .sonstigeAbrechnung

theorem og_gewinn_grundlage_beispiele :
    ergebnisgrundlage true = .jahresabschluss ∧ ergebnisgrundlage false = .sonstigeAbrechnung := by decide

/-- § 120 (Berechnung des Anteils): Der Anteil jedes Gesellschafters am Betrag (Gewinn oder Verlust, Cent) im Verhältnis der Gewichte, abgerundet; ohne Gewichte (Summe 0) ist
    jeder Anteil 0.
    @key p120/t1 -/
def anteilsbetraege (betrag : Nat) (gewichte : List Nat) : List Nat :=
  gewichte.map (fun g => betrag * g / gewichte.sum)

theorem anteile_beispiele :
    anteilsbetraege 1000 [60, 40] = [600, 400] ∧ anteilsbetraege 100 [1, 1, 1] = [33, 33, 33] ∧
    anteilsbetraege 100 [0, 0] = [0, 0] ∧ anteilsbetraege 0 [1, 2] = [0, 0] ∧ anteilsbetraege 7 [] = [] := by
  decide

/-! ## § 121: Verteilung -/

/-- Eine vertragliche Abweichung von der Verteilung nach Kapitalanteilen. -/
inductive Abweichung where
  /-- Keine Abweichung. -/
  | keine
  /-- Eine Bestimmung nur über den Anteil am Gewinn (mit den Gewichten). -/
  | nurGewinn (gewichte : List Nat)
  /-- Eine Bestimmung nur über den Anteil am Verlust. -/
  | nurVerlust (gewichte : List Nat)
  /-- Bestimmungen über beide. -/
  | beide (gewinn verlust : List Nat)
  deriving DecidableEq, Repr

/-- § 121 Abs 1: Die Gewichte, nach denen Gewinn (`fuerGewinn`) oder Verlust verteilt wird: die Kapitalanteile (Satz 1), oder die vertraglich abweichend bestimmten; enthält der Vertrag
    eine abweichende Bestimmung nur über den Gewinn oder nur über den Verlust, gilt sie im Zweifel für beide (Satz 2), außer es steht fest, dass sie nur für eines gewollt ist.
    @key p121/abs1/satz1, p121/abs1/satz2 -/
def gewichte (a : Abweichung) (kapitalanteile : List Nat) (nurFuerEinesGewollt fuerGewinn : Bool) : List Nat :=
  match a with
  | .keine => kapitalanteile
  | .nurGewinn g => if fuerGewinn || !nurFuerEinesGewollt then g else kapitalanteile
  | .nurVerlust v => if !fuerGewinn || !nurFuerEinesGewollt then v else kapitalanteile
  | .beide g v => if fuerGewinn then g else v

/-- Das Ergebnis der Verteilung. -/
inductive Verteilung where
  /-- Die Beträge je Gesellschafter. -/
  | zugewiesen (betraege : List Nat)
  /-- Keine Verteilung nach dem Modell: ungleiche Mitwirkung ohne Regelung im Vertrag für dieses Ergebnis (Abs 2 ist nicht berechenbar; zum Verlust schweigt Abs 2), oder alle Gewichte null. -/
  | offen
  deriving DecidableEq, Repr

/-- § 121 Abs 1 Satz 2: Ob für das verteilte Ergebnis (`fuerGewinn`) eine Bestimmung des Vertrags gilt: eine Abrede über beide immer, eine Abrede nur über das andere Ergebnis
    im Zweifel auch, aber nicht, wenn feststeht, dass sie nur dafür gewollt ist. -/
def abredeErfasst (a : Abweichung) (nurFuerEinesGewollt fuerGewinn : Bool) : Bool :=
  match a with
  | .keine => false
  | .nurGewinn _ => fuerGewinn || !nurFuerEinesGewollt
  | .nurVerlust _ => !fuerGewinn || !nurFuerEinesGewollt
  | .beide _ _ => true

/-- § 121 Abs 1 und 2: Sind alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet, wird der Gewinn oder Verlust im Verhältnis der Kapitalanteile zugewiesen; sind sie es nicht
    und gilt für das verteilte Ergebnis keine Bestimmung des Vertrags, ist das beim Gewinn angemessen zu berücksichtigen, was das Modell nicht berechnet, und zum Verlust sagt
    Abs 2 nichts (beides `offen`). Eine vertragliche Bestimmung geht vor (§ 108). Sind alle maßgebenden Gewichte null, gibt es kein Verhältnis, nach dem zugewiesen werden könnte
    (`offen`; vgl. § 109 Abs 1 Satz 2 und § 121 Abs 3, hier nicht angewandt).
    @key p121/abs2 -/
def verteilung (gleichesAusmassMitwirkung : Bool) (a : Abweichung) (kapitalanteile : List Nat) (nurFuerEinesGewollt fuerGewinn : Bool)
    (betrag : Nat) : Verteilung :=
  if (!abredeErfasst a nurFuerEinesGewollt fuerGewinn && !gleichesAusmassMitwirkung)
      || (gewichte a kapitalanteile nurFuerEinesGewollt fuerGewinn).sum == 0 then .offen
  else .zugewiesen (anteilsbetraege betrag (gewichte a kapitalanteile nurFuerEinesGewollt fuerGewinn))

theorem og_gewinn_verteilung_beispiele :
    verteilung true .keine [60, 40] false true 1000 = .zugewiesen [600, 400] ∧
    -- ungleiche Mitwirkung ohne Abrede: offen
    verteilung false .keine [60, 40] false true 1000 = .offen ∧
    -- mit Abrede gilt sie auch bei ungleicher Mitwirkung
    verteilung false (.beide [1, 1] [1, 3]) [60, 40] false false 1000 = .zugewiesen [250, 750] ∧
    verteilung false (.beide [1, 1] [1, 3]) [60, 40] false true 1000 = .zugewiesen [500, 500] ∧
    verteilung true (.beide [1, 1] [1, 3]) [60, 40] false true 1000 = .zugewiesen [500, 500] ∧
    -- nur über den Gewinn bestimmt: für den Verlust im Zweifel dieselbe Abrede, bei feststehendem Willen nur für den Gewinn das Gesetz
    verteilung true (.nurGewinn [1, 1]) [60, 40] false false 1000 = .zugewiesen [500, 500] ∧
    verteilung true (.nurGewinn [1, 1]) [60, 40] true false 1000 = .zugewiesen [600, 400] ∧
    -- Abrede nur über das andere Ergebnis und ungleiche Mitwirkung: offen
    verteilung false (.nurVerlust [1, 3]) [60, 40] true true 1000 = .offen ∧
    verteilung false (.nurGewinn [1, 1]) [60, 40] true false 1000 = .offen ∧
    -- alle Gewichte null: offen
    verteilung true .keine [0, 0] false true 1000 = .offen ∧
    -- erfasst die Abrede das Ergebnis, gilt sie auch bei ungleicher Mitwirkung
    verteilung false (.nurGewinn [1, 1]) [60, 40] true true 1000 = .zugewiesen [500, 500] ∧
    verteilung false (.nurVerlust [1, 3]) [60, 40] true false 1000 = .zugewiesen [250, 750] ∧
    -- maßgebend sind die Gewichte des verteilten Ergebnisses
    verteilung true (.beide [0, 0] [1, 1]) [60, 40] false false 1000 = .zugewiesen [500, 500] ∧
    verteilung true (.nurGewinn [0, 0]) [60, 40] true false 1000 = .zugewiesen [600, 400] := by
  decide

theorem zweifelsregel_beispiele :
    -- nur über den Gewinn bestimmt: im Zweifel auch für den Verlust; steht fest, dass nur der Gewinn gemeint ist, gilt für den Verlust das Gesetz
    gewichte (.nurGewinn [1, 1]) [60, 40] false false = [1, 1] ∧ gewichte (.nurGewinn [1, 1]) [60, 40] true false = [60, 40] ∧
    gewichte (.nurGewinn [1, 1]) [60, 40] true true = [1, 1] ∧ gewichte (.nurGewinn [1, 1]) [60, 40] false true = [1, 1] ∧
    -- nur über den Verlust bestimmt: im Zweifel auch für den Gewinn
    gewichte (.nurVerlust [1, 3]) [60, 40] false true = [1, 3] ∧ gewichte (.nurVerlust [1, 3]) [60, 40] true true = [60, 40] ∧
    gewichte (.nurVerlust [1, 3]) [60, 40] true false = [1, 3] ∧ gewichte (.nurVerlust [1, 3]) [60, 40] false false = [1, 3] ∧
    gewichte .keine [60, 40] false true = [60, 40] ∧ gewichte (.beide [1] [2]) [60, 40] false true = [1] ∧
    gewichte (.beide [1] [2]) [60, 40] false false = [2] := by
  decide

/-- § 121 Abs 3: Arbeitsgesellschaftern ohne Kapitalanteil ist ein den Umständen nach angemessener Betrag des Jahresgewinns zuzuweisen (`angemessenerBetrag`: Wertung des Einzelfalls, `none`,
    solange nicht bestimmt); der diesen Betrag übersteigende Teil wird den Gesellschaftern im Verhältnis ihrer Beteiligung zugewiesen. Das Ergebnis ist (Betrag für die Arbeitsgesellschafter,
    Beträge nach Beteiligung); ein Betrag über dem Jahresgewinn wird auf ihn begrenzt. Bleibt ein Rest und ist die Summe der Beteiligungen null, gibt es kein Verhältnis, nach dem er
    zugewiesen werden könnte: Die Verteilung des Rests ist `offen` (wie in `verteilung`); der Betrag der Arbeitsgesellschafter steht trotzdem fest.
    @key p121/abs3/satz1, p121/abs3/satz2 -/
def arbeitsgesellschafterZuweisung (jahresgewinn : Nat) (angemessenerBetrag : Option Nat) (beteiligung : List Nat) : Option (Nat × Verteilung) :=
  match angemessenerBetrag with
  | none => none
  | some b => some (min b jahresgewinn,
      if decide (0 < jahresgewinn - min b jahresgewinn) && beteiligung.sum == 0 then .offen
      else .zugewiesen (anteilsbetraege (jahresgewinn - min b jahresgewinn) beteiligung))

theorem arbeitsgesellschafter_beispiele :
    arbeitsgesellschafterZuweisung 1000 (some 200) [1, 1] = some (200, .zugewiesen [400, 400]) ∧
    arbeitsgesellschafterZuweisung 1000 none [1, 1] = none ∧
    -- Betrag gleich und über dem Jahresgewinn
    arbeitsgesellschafterZuweisung 1000 (some 1000) [1, 1] = some (1000, .zugewiesen [0, 0]) ∧
    arbeitsgesellschafterZuweisung 1000 (some 1500) [1, 1] = some (1000, .zugewiesen [0, 0]) ∧
    arbeitsgesellschafterZuweisung 1000 (some 0) [3, 1] = some (0, .zugewiesen [750, 250]) ∧
    -- Gewichtssumme null: mit Rest offen, ohne Rest ist nichts zuzuweisen
    arbeitsgesellschafterZuweisung 1000 (some 200) [0, 0] = some (200, .offen) ∧
    arbeitsgesellschafterZuweisung 1000 (some 999) [] = some (999, .offen) ∧
    arbeitsgesellschafterZuweisung 1000 (some 1000) [0, 0] = some (1000, .zugewiesen [0, 0]) := by
  decide

/-- § 121 Abs 4: Die Gesellschafterstellung steht der Vereinbarung eines Entgelts für der Gesellschaft geleistete Dienste nicht entgegen (`_istGesellschafter`: unerheblich).
    @key p121/abs4 -/
def gesellschafterstellungSteheEntgeltEntgegen (_istGesellschafter : Bool) : Bool := false

/-- Dokumentationssatz (kein Prüfsatz): § 121 Abs 4 sagt, dass die Gesellschafterstellung einem Entgelt nicht entgegensteht; die Funktion ist konstant. -/
theorem og_gewinn_entgelt_beispiele :
    gesellschafterstellungSteheEntgeltEntgegen true = false ∧ gesellschafterstellungSteheEntgeltEntgegen false = false := by
  decide

/-! ## § 122: Auszahlung und Entnahmen -/

/-- Die Sperrgründe des § 122 Abs 1 Satz 2. -/
structure Sperre where
  /-- Die Auszahlung gereicht zum offenbaren Schaden der Gesellschaft (Wertung). -/
  offenbarerSchaden : Wertung
  /-- Die Gesellschafter haben ein anderes beschlossen. -/
  anderesBeschlossen : Bool
  /-- Der Betrag der Einlage, den der Gesellschafter vereinbarungswidrig nicht geleistet hat (Cent). -/
  einlageRueckstand : Nat
  /-- Der Betrag, dessen Auszahlung zum offenbaren Schaden der Gesellschaft gereicht (Cent); nur maßgebend, wenn `offenbarerSchaden` nicht `nein` ist („soweit“). -/
  schadensbetrag : Nat
  deriving DecidableEq, Repr

/-- § 122 Abs 1: Jeder Gesellschafter hat Anspruch auf Auszahlung seines Gewinnanteils (Satz 1); der Anspruch kann nicht geltend gemacht werden, soweit die Auszahlung zum offenbaren Schaden der
    Gesellschaft gereicht, die Gesellschafter ein anderes beschließen oder der Gesellschafter vereinbarungswidrig seine Einlage nicht geleistet hat (Satz 2). Das Ergebnis ist die Spanne
    (mindestens, höchstens) des geltend zu machenden Betrags; sie ist nur bei offenem Schaden breiter als ein Punkt. Der Schaden sperrt nur „soweit“ (`schadensbetrag`).
    @key p122/abs1/satz1, p122/abs1/satz2 -/
def auszahlbar (gewinnanteil : Nat) (s : Sperre) : Nat × Nat :=
  if s.anderesBeschlossen then (0, 0)
  else
    let ohneSchaden := gewinnanteil - min gewinnanteil s.einlageRueckstand
    let nachSchaden := ohneSchaden - min ohneSchaden s.schadensbetrag
    match s.offenbarerSchaden with
    | .ja => (nachSchaden, nachSchaden)
    | .nein => (ohneSchaden, ohneSchaden)
    | .offen => (nachSchaden, ohneSchaden)

theorem auszahlbar_beispiele :
    auszahlbar 1000 ⟨.nein, false, 0, 0⟩ = (1000, 1000) ∧ auszahlbar 1000 ⟨.ja, false, 0, 1000⟩ = (0, 0) ∧
    auszahlbar 1000 ⟨.offen, false, 0, 1000⟩ = (0, 1000) ∧ auszahlbar 1000 ⟨.nein, true, 0, 0⟩ = (0, 0) ∧
    auszahlbar 1000 ⟨.offen, true, 0, 1000⟩ = (0, 0) ∧
    -- „soweit“: der Schaden sperrt nur seinen Betrag
    auszahlbar 1000 ⟨.ja, false, 0, 400⟩ = (600, 600) ∧ auszahlbar 1000 ⟨.offen, false, 0, 400⟩ = (600, 1000) ∧
    auszahlbar 1000 ⟨.nein, false, 0, 400⟩ = (1000, 1000) ∧
    -- Einlagerückstand: soweit nicht geleistet, gesperrt; mehr als der Gewinn sperrt alles
    auszahlbar 1000 ⟨.nein, false, 300, 0⟩ = (700, 700) ∧ auszahlbar 1000 ⟨.nein, false, 1000, 0⟩ = (0, 0) ∧
    auszahlbar 1000 ⟨.nein, false, 2000, 0⟩ = (0, 0) ∧ auszahlbar 1000 ⟨.offen, false, 300, 1000⟩ = (0, 700) ∧
    auszahlbar 1000 ⟨.ja, false, 300, 200⟩ = (500, 500) := by
  decide

/-- § 122 Abs 2: Im Übrigen ist ein Gesellschafter nicht befugt, ohne Einwilligung der anderen Gesellschafter Entnahmen zu tätigen. Eine Entnahme bis zum sicher auszahlbaren Betrag
    ist der Gewinnanspruch (Annahme: keine Einwilligung nötig); darüber hinaus ist die Einwilligung der anderen notwendig, aber nicht hinreichend: ohne Einwilligung
    `nein` (liegt die Entnahme nur im offenen Bereich, `offen`), mit Einwilligung `offen`.
    @key p122/abs2 -/
def entnahmeZulaessig (betrag : Nat) (auszahlbar : Nat × Nat) (einwilligungDerAnderen : Bool) : Wertung :=
  if betrag ≤ auszahlbar.1 then .ja
  else if einwilligungDerAnderen || betrag ≤ auszahlbar.2 then .offen
  else .nein

theorem og_gewinn_entnahme_beispiele :
    entnahmeZulaessig 500 (1000, 1000) false = .ja ∧ entnahmeZulaessig 1000 (1000, 1000) false = .ja ∧
    entnahmeZulaessig 1001 (1000, 1000) false = .nein ∧ entnahmeZulaessig 1001 (1000, 1000) true = .offen ∧
    entnahmeZulaessig 500 (0, 1000) false = .offen ∧ entnahmeZulaessig 1000 (0, 1000) false = .offen ∧
    entnahmeZulaessig 1001 (0, 1000) false = .nein ∧ entnahmeZulaessig 0 (0, 0) false = .ja ∧
    entnahmeZulaessig 1 (0, 0) false = .nein := by
  decide

/-! ## § 124: Gesamthandbindung -/

/-- § 124 Abs 1: Soweit im Gesellschaftsvertrag nichts anderes bestimmt ist (`vertraglich`: ob der Vertrag die Verfügung erlaubt), kann ein Gesellschafter nicht ohne Zustimmung aller
    Gesellschafter über seinen Gesellschaftsanteil verfügen: Die Zustimmung ist notwendige Bedingung; ohne sie `nein`, mit ihr `offen`. Bei der Übertragung an einen Dritten (`anDritten`) verlangt die Rechtsprechung zusätzlich die Zustimmung des Beitretenden
    (RS0061550). Erlaubt der Vertrag die Verfügung, ersetzt die Klausel die Zustimmung der
    Mitgesellschafter; ob sie bei der Übertragung an einen Dritten auch dessen Zustimmung ersetzt, sagt weder § 124 noch der Rechtssatz (`offen`, wenn er nicht zustimmt). Verbietet der
    Vertrag die Verfügung, ist das Ergebnis `nein`, auch wenn alle zustimmen (Annahme: eine Änderung des Vertrags durch alle ist nicht modelliert).
    @key p124/abs1 -/
def verfuegungUeberAnteilZulaessig (vertraglich : Option Bool) (zustimmungAller anDritten zustimmungBeitretender : Bool) : Wertung :=
  massgeblich (vertraglich.map (fun b => if b then (if anDritten && !zustimmungBeitretender then Wertung.offen else .ja) else .nein))
    (if zustimmungAller && (!anDritten || zustimmungBeitretender) then .offen else .nein)

theorem og_gewinn_verfuegung_beispiele :
    -- die Zustimmung aller ist notwendig, nicht hinreichend: mit ihr offen, ohne sie nein
    verfuegungUeberAnteilZulaessig none true false false = .offen ∧ verfuegungUeberAnteilZulaessig none false false false = .nein ∧
    -- Übertragung an einen Dritten: auch der Beitretende muss zustimmen
    verfuegungUeberAnteilZulaessig none true true false = .nein ∧ verfuegungUeberAnteilZulaessig none true true true = .offen ∧
    -- der Vertrag geht vor, in beide Richtungen
    verfuegungUeberAnteilZulaessig (some true) false false false = .ja ∧ verfuegungUeberAnteilZulaessig (some false) true false false = .nein ∧
    -- Vertragsklausel und Dritter: ohne seine Zustimmung offen, mit ihr ja
    verfuegungUeberAnteilZulaessig (some true) false true false = .offen ∧ verfuegungUeberAnteilZulaessig (some true) false true true = .ja ∧
    verfuegungUeberAnteilZulaessig (some false) true true true = .nein := by
  decide

/-- Gegen wen sich die Forderung richtet, mit der der Schuldner aufrechnen will. -/
inductive Gegner where
  /-- Gegen die Gesellschaft. -/
  | gesellschaft
  /-- Gegen einen einzelnen Gesellschafter. -/
  | einzelnerGesellschafter
  deriving DecidableEq, Repr

/-- § 124 Abs 2: Gegen eine Forderung, die zum Gesellschaftsvermögen gehört, kann der Schuldner nicht eine ihm gegen einen einzelnen Gesellschafter zustehende Forderung aufrechnen.
    Eine Forderung gegen die Gesellschaft selbst regelt Abs 2 nicht (`offen`: die allgemeinen Regeln).
    @key p124/abs2 -/
def aufrechnungMoeglich : Gegner → Wertung
  | .einzelnerGesellschafter => .nein
  | .gesellschaft => .offen

theorem og_gewinn_aufrechnung_beispiele :
    aufrechnungMoeglich .einzelnerGesellschafter = .nein ∧ aufrechnungMoeglich .gesellschaft = .offen := by decide

/-- Die Arten der Ansprüche aus dem Gesellschaftsverhältnis in § 124 Abs 3. -/
inductive Anspruchsart where
  /-- Ein Anspruch aus der Geschäftsführung. -/
  | geschaeftsfuehrung
  /-- Der Anspruch auf einen Gewinnanteil. -/
  | gewinnanteil
  /-- Der Anspruch auf das, was dem Gesellschafter bei der Auseinandersetzung zukommt. -/
  | auseinandersetzungsguthaben
  /-- Ein anderer Anspruch aus dem Gesellschaftsverhältnis. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 124 Abs 3: Die Ansprüche, die den Gesellschaftern aus dem Gesellschaftsverhältnis gegeneinander oder gegen die Gesellschaft zustehen, sind nicht übertragbar und nicht pfändbar (Satz 1).
    Ausgenommen sind Ansprüche aus der Geschäftsführung, soweit deren Befriedigung vor der Auseinandersetzung verlangt werden kann, sowie die Ansprüche auf einen Gewinnanteil und auf das, was
    bei der Auseinandersetzung zukommt (Satz 2). Das Ergebnis sagt, ob das Verbot des Satzes 1 für den Anspruch gilt.
    @key p124/abs3/satz1, p124/abs3/satz2 -/
def verbotUebertragungPfaendung (a : Anspruchsart) (vorAuseinandersetzungVerlangbar : Bool) : Bool :=
  match a with
  | .geschaeftsfuehrung => !vorAuseinandersetzungVerlangbar
  | .gewinnanteil => false
  | .auseinandersetzungsguthaben => false
  | .sonstiger => true

theorem og_gewinn_verbot_beispiele :
    verbotUebertragungPfaendung .sonstiger false = true ∧ verbotUebertragungPfaendung .sonstiger true = true ∧
    verbotUebertragungPfaendung .geschaeftsfuehrung true = false ∧ verbotUebertragungPfaendung .geschaeftsfuehrung false = true ∧
    verbotUebertragungPfaendung .gewinnanteil false = false ∧ verbotUebertragungPfaendung .gewinnanteil true = false ∧
    verbotUebertragungPfaendung .auseinandersetzungsguthaben false = false := by
  decide

/-! ## § 126: Umfang der Vertretungsmacht -/

/-- Die Handlungen, die § 126 Abs 1 nennt. -/
inductive Handlungsart where
  /-- Ein gerichtliches Geschäft. -/
  | gerichtlich
  /-- Ein außergerichtliches Geschäft. -/
  | aussergerichtlich
  /-- Die Veräußerung von Grundstücken. -/
  | grundstuecksveraeusserung
  /-- Die Belastung von Grundstücken. -/
  | grundstuecksbelastung
  /-- Die Erteilung einer Prokura. -/
  | prokuraErteilung
  /-- Der Widerruf einer Prokura. -/
  | prokuraWiderruf
  deriving DecidableEq, Repr

/-- § 126 Abs 1: Die Vertretungsmacht der Gesellschafter erstreckt sich auf alle gerichtlichen und außergerichtlichen Geschäfte und Rechtshandlungen einschließlich der Veräußerung und
    Belastung von Grundstücken sowie der Erteilung und des Widerrufs einer Prokura.
    @key p126/abs1 -/
def vertretungsmachtErstrecktSich (_h : Handlungsart) : Bool := true

/-- Dokumentationssatz (Strukturbeweis durch `rfl`, kein Prüfsatz): § 126 Abs 1 ordnet die Erstreckung für alle genannten Handlungsarten an; die Funktion ist konstant. -/
theorem vertretungsmacht_beispiele :
    (∀ h : Handlungsart, vertretungsmachtErstrecktSich h = true) := by
  intro h; cases h <;> rfl

/-- § 126 Abs 2 und 3: Eine Beschränkung des Umfangs der Vertretungsmacht ist Dritten gegenüber unwirksam; für die Beschränkung auf den Betrieb einer von mehreren Niederlassungen gilt
    § 50 Abs 3 entsprechend (`ProkuraUmfangWiderruf.wirkungGegenDritte`).
    @key p126/abs2, p126/abs3 -/
abbrev wirkungBeschraenkung : Gegenstand → Wirkung := ProkuraUmfangWiderruf.wirkungGegenDritte

/-- Die Beschränkung der Vertretungsmacht ist dieselbe Funktion wie bei der Prokura (§ 126 Abs 2 und 3 verweisen auf § 50), nicht eine zweite Rechenregel. -/
theorem wirkung_beschraenkung_ist_p50 : wirkungBeschraenkung = ProkuraUmfangWiderruf.wirkungGegenDritte := rfl

theorem og_gewinn_beschraenkung_beispiele :
    wirkungBeschraenkung (.umfang .gewisseZeit) = .unwirksam ∧
    wirkungBeschraenkung (.niederlassung ProkuraUmfangWiderruf.hauptsitz ProkuraUmfangWiderruf.zweigOhneZusatz) = .unwirksam ∧
    wirkungBeschraenkung (.niederlassung ProkuraUmfangWiderruf.hauptsitz ProkuraUmfangWiderruf.zweigMitZusatz) = .offen ∧
    wirkungBeschraenkung (.niederlassung ProkuraUmfangWiderruf.hauptsitz ProkuraUmfangWiderruf.zweigAndereFirma) = .offen := by
  decide

/-- **Rechtsprechungssatz (RS0123002), angewandt:** Der Prokurist muss vom Prinzipal verschieden sein; ein Organ mit Einzelvertretungsbefugnis kann keine Prokura erhalten, gleich ob als
    Einzel- oder Gesamtprokura (`ProkuraErteilungUmfang.prokuraAnOrgan`); die Rechenregel steht dort, nicht hier. -/
theorem og_gewinn_prokura_organ_beispiele :
    ProkuraErteilungUmfang.prokuraAnOrgan .organEinzel .einzelprokura = .nein ∧
    ProkuraErteilungUmfang.prokuraAnOrgan .organEinzel .gesamtprokura = .nein ∧
    ProkuraErteilungUmfang.prokuraAnOrgan .keinOrgan .einzelprokura = .ja := by decide

/-! ## § 127: Entziehung der Vertretungsmacht -/

/-- § 127: Die Vertretungsmacht kann einem Gesellschafter aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche Entscheidung entzogen werden, wenn ein wichtiger Grund vorliegt;
    ein solcher Grund ist insbesondere grobe Pflichtverletzung oder Unfähigkeit zur ordnungsmäßigen Vertretung. Das Ergebnis sagt, ob die Voraussetzungen vorliegen.
    @key p127/t1 -/
def entzugVertretungsmachtVoraussetzungen (alleUebrigenKlagen grobePflichtverletzung unfaehigkeit : Bool) (sonstigerGrund : Wertung) : Wertung :=
  OGGeschaeftsfuehrung.entzugVoraussetzungen alleUebrigenKlagen
    (OGGeschaeftsfuehrung.wichtigerGrundEntzug grobePflichtverletzung unfaehigkeit sonstigerGrund)

theorem entzug_vertretung_beispiele :
    entzugVertretungsmachtVoraussetzungen true true false .nein = .ja ∧
    entzugVertretungsmachtVoraussetzungen true false true .nein = .ja ∧
    entzugVertretungsmachtVoraussetzungen true false false .nein = .nein ∧
    entzugVertretungsmachtVoraussetzungen true false false .offen = .offen ∧
    entzugVertretungsmachtVoraussetzungen false true true .ja = .nein := by
  decide

end AustrianLawLean.UGB.OGGewinnVertretung
