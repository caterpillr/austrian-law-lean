import AustrianLawLean.TGVG.Erwerber
import AustrianLawLean.TGVG.Geltung

/-!
# Tiroler Grundverkehr: Genehmigung, Erklärung und Freizeitwohnsitz-Erklärung (§§ 1, 4, 5, 9, 10, 12, 14a TGVG 1996)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Tiroler Grundverkehrsgesetz 1996, Gesetzesnummer `20000005`:
§ 1 (`LTI40050722`), § 4 (`LTI40050725`), § 5 (`LTI40050726`), § 9 (`LTI40046998`), § 10 (`LTI40038838`), § 12 (`LTI40050731`),
§ 14a (`LTI40050733`); alle in der Fassung seit 2. Juli 2024 bzw. 2016, 2021 (siehe die Liste `ris.py gesetz`).

Das Modul beantwortet die Frage, die jeder Käufer eines Grundstücks in Tirol hat: **Braucht mein Rechtserwerb eine Genehmigung, eine
Erklärung, beides oder nichts?** Das Gesetz kennt dafür vier getrennte Pflichten, die eigene Voraussetzungen und eigene Ausnahmen haben:
die Genehmigung für land- oder forstwirtschaftliche Grundstücke (§ 4, Ausnahmen § 5), die Erklärung (Bebauung) für unbebaute
Baugrundstücke (§ 9, Ausnahmen § 10), die Genehmigung für Rechtserwerbe durch Ausländer (§ 12) und die zusätzliche Erklärung, dass kein
Freizeitwohnsitz geschaffen wird, in Vorbehaltsgemeinden (§ 14a).

Zitate (gekürzt mit „[…]“):
* **§ 1 Abs 2 TGVG:** „Dieses Gesetz gilt für den Erwerb von Rechten a) an land- oder forstwirtschaftlichen Grundstücken, b) an
  Baugrundstücken und c) an sonstigen Grundstücken, wenn der Rechtserwerber Ausländer ist.“ **Abs 3:** „Dieses Gesetz gilt nicht: […]
  b) für den Erwerb von Rechten an Grundstücken im Wege der Enteignung; […]“
* **§ 4 Abs 1 TGVG:** „Der Genehmigung durch die Grundverkehrsbehörde bedürfen Rechtsgeschäfte, die den Erwerb eines der folgenden
  Rechte an land- oder forstwirtschaftlichen Grundstücken zum Gegenstand haben: a) den Erwerb des Eigentums; b) den Erwerb eines
  Baurechtes oder eines anderen Rechtes zur Errichtung eines Bauwerkes auf fremdem Grund; c) den Erwerb eines Fruchtnießungsrechtes
  (§ 509 ABGB) oder eines Gebrauchsrechtes (§ 504 ABGB), insbesondere an einer Wohnung (§ 521 ABGB); d) den Erwerb eines
  Bestandrechtes an einem landwirtschaftlichen Wohngebäude, wenn die Bestanddauer mehr als fünf Jahre beträgt; e) den Erwerb eines
  Bestandrechtes, wenn es in das Grundbuch eingetragen werden soll; f) den Erwerb eines Bestandrechtes, wenn die in Bestand zu
  nehmende Grundfläche mehr als drei Hektar beträgt und der Erwerber keinen land- oder forstwirtschaftlichen Betrieb bewirtschaftet;
  g) die Überlassung land- oder forstwirtschaftlicher Grundstücke zu einer die Nutzung im Sinne des § 2 Abs. 1 erster Satz
  ausschließenden oder zumindest wesentlich beeinträchtigenden Nutzung; h) […]“ (Gesellschaftsanteile; nicht modelliert).
  **Abs 2:** „Der Genehmigung durch die Grundverkehrsbehörde bedürfen weiters a) jede Teilung von landwirtschaftlichen Grundstücken,
  sofern hierfür nicht bereits nach Abs. 1 die Genehmigung erforderlich ist; […] b) die Einbringung land- oder forstwirtschaftlicher
  Grundstücke als Sacheinlage in eine Gesellschaft oder in eine Genossenschaft, c) die Widmung land- oder forstwirtschaftlicher
  Grundstücke als Vermögen einer Privatstiftung […]“
* **§ 5 TGVG:** „In folgenden Fällen bedarf es nicht der Genehmigung nach § 4: a) beim Rechtserwerb durch Erben oder
  Vermächtnisnehmer, die zum Kreis der gesetzlichen Erben gehören, sofern nicht von der Anordnung des Gesetzes oder des Erblassers oder
  von den Bestimmungen des Erbvertrages durch besondere Übereinkommen (Erbteilungsübereinkommen) abgegangen wird; […] c) beim
  Rechtserwerb zwischen Ehegatten oder eingetragenen Partnern, zwischen Verwandten in gerader Linie und bis zum dritten Grad der
  Seitenlinie oder zwischen Verschwägerten in gerader Linie, wenn der Übergeber alle seine land- oder forstwirtschaftlichen Grundstücke
  oder alle seine Miteigentumsanteile an solchen Grundstücken ungeteilt in das Eigentum einer Person überträgt oder ihr in Bestand
  gibt, […]; d) beim Rechtserwerb 1. an Grundstücken oder Grundstücksteilen mit einer Fläche von höchstens 300 m² sowie 2. […], in
  beiden Fällen jedoch nur dann, wenn das Grundstück oder der Grundstücksteil an ein Grundstück im Eigentum des Erwerbers unmittelbar
  angrenzt oder zumindest in der unmittelbaren Nähe zu diesem liegt, der bereits vorhandene Grundbesitz des Erwerbers in diesem Bereich
  noch nicht unter Anwendung dieser Bestimmung über die Ausnahme von der Genehmigungspflicht vergrößert wurde und die Vergrößerung des
  vorhandenen Grundbesitzes den Zielen und Festlegungen der örtlichen Raumordnung nicht widerspricht; e) beim Rechtserwerb durch den
  Landeskulturfonds oder den Tiroler Bodenfonds, wenn der Rechtserwerb der Erfüllung der Aufgaben dieser Fonds dient; […] g) beim
  Rechtserwerb durch eine Gemeinde, wenn der Rechtserwerb unmittelbar oder mittelbar zur Erfüllung der der Gemeinde obliegenden Aufgaben
  benötigt wird und das betreffende Grundstück im Gebiet dieser Gemeinde liegt; h) beim Rechtserwerb durch den Bund oder das Land
  Tirol, wenn der Rechtserwerb unmittelbar der Erfüllung der dem Erwerber gesetzlich obliegenden Aufgaben dient.“
* **§ 9 Abs 1 TGVG:** „Rechtsgeschäfte, die den Erwerb eines der folgenden Rechte an unbebauten Baugrundstücken zum Gegenstand haben,
  bedürfen einer Erklärung nach § 11 Abs. 1: a) den Erwerb des Eigentums; b) den Erwerb eines Baurechtes oder eines anderen Rechtes zur
  Errichtung eines Bauwerkes auf fremdem Grund; c) den Erwerb eines Fruchtnießungsrechtes (§ 509 ABGB) oder eines Gebrauchsrechtes
  (§ 504 ABGB); d) den Erwerb eines Bestandrechtes, wenn es in das Grundbuch eingetragen werden soll; e) die sonstige Überlassung der
  Benutzung von unbebauten Baugrundstücken, sofern dadurch dem Benützer eine ähnliche rechtliche oder tatsächliche Stellung eingeräumt
  werden soll wie aufgrund eines Rechtserwerbes nach lit. a bis d; f) […]“ (Gesellschaftsanteile; nicht modelliert). **Abs 2:** „Weiters
  bedarf jeder originäre Erwerb des Eigentums an Grundstücken nach Abs. 1 einer Erklärung nach § 11 Abs. 1.“
* **§ 10 TGVG:** „Bei folgenden Rechtserwerben an einem unbebauten Baugrundstück bedarf es keiner Erklärung nach § 11 Abs. 1: a) beim
  Rechtserwerb durch Erben oder Vermächtnisnehmer, die zum Kreis der gesetzlichen Erben gehören, sofern nicht von der Anordnung des
  Gesetzes oder des Erblassers oder von den Bestimmungen des Erbvertrages durch besondere Übereinkommen (Erbteilungsübereinkommen)
  abgegangen wird; b) beim Rechtserwerb zwischen Ehegatten oder eingetragenen Partnern, zwischen Verwandten in gerader Linie und bis
  zum dritten Grad der Seitenlinie oder zwischen Verschwägerten in gerader Linie und bis zum dritten Grad der Seitenlinie, wenn es sich
  um ein erklärungsfrei erworbenes Grundstück handelt oder der Rechtserwerb innerhalb der Frist nach § 11 Abs. 2 erfolgt; c) beim
  Rechtserwerb nach rechtskräftiger Scheidung, Nichtigerklärung oder Aufhebung einer Ehe oder nach rechtskräftiger Auflösung oder
  Nichtigerklärung einer eingetragenen Partnerschaft zwischen den früheren Ehegatten bzw. früheren eingetragenen Partnern im Zug der
  Aufteilung des ehelichen bzw. partnerschaftlichen Vermögens; d) beim Rechtserwerb durch einen Miteigentümer im Zuge der Aufhebung der
  Gemeinschaft nach § 830 ABGB oder bei einer Veränderung der Miteigentumsanteile bei aufrecht bleibender Miteigentümergemeinschaft.“
* **§ 12 Abs 1 TGVG:** „Der Genehmigung durch die Grundverkehrsbehörde bedürfen Rechtsgeschäfte und Rechtsvorgänge, die den Erwerb
  eines der folgenden Rechte durch Ausländer zum Gegenstand haben: a) den Erwerb von Rechten an Baugrundstücken: 1. den Erwerb des
  Eigentums; 2. den Erwerb eines Baurechtes oder eines anderen Rechtes zur Errichtung eines Bauwerkes auf fremdem Grund; 3. den Erwerb
  eines Fruchtnießungsrechtes (§ 509 ABGB) oder eines Gebrauchsrechtes (§ 504 ABGB), insbesondere an einer Wohnung (§ 521 ABGB); 4. den
  Erwerb eines Bestandrechtes, wenn es in das Grundbuch eingetragen werden soll; 5. den Erwerb eines befristeten Bestandrechtes, dessen
  Bestanddauer mehr als zehn Jahre beträgt und das nicht unter § 1 Abs. 2 Z 1, 1a und 2 des Mietrechtsgesetzes, […] fällt; […] 6. die
  sonstige Überlassung der Benutzung von Baugrundstücken, sofern dadurch dem Benützer eine ähnliche rechtliche oder tatsächliche
  Stellung eingeräumt werden soll wie aufgrund eines Rechtserwerbes nach Z 1 bis 5; 7. […]; b) den Erwerb von Rechten im Sinn des § 4 an
  land- oder forstwirtschaftlichen Grundstücken oder an sonstigen Grundstücken.“ **Abs 2:** „In folgenden Fällen bedarf es nicht der
  Genehmigung nach Abs. 1: a) beim Rechtserwerb durch Erben oder Vermächtnisnehmer, die zum Kreis der gesetzlichen Erben gehören, sofern
  nicht von der Anordnung des Gesetzes oder des Erblassers oder von den Bestimmungen des Erbvertrages durch besondere Übereinkommen
  (Erbteilungsübereinkommen) abgegangen wird; b) beim Erwerb von Rechten an Baugrundstücken nach rechtskräftiger Scheidung,
  Nichtigerklärung oder Aufhebung einer Ehe oder nach rechtskräftiger Auflösung oder Nichtigerklärung einer eingetragenen Partnerschaft
  zwischen den früheren Ehegatten bzw. früheren eingetragenen Partnern im Zug der Aufteilung des ehelichen bzw. partnerschaftlichen
  Vermögens.“
* **§ 14a Abs 1 TGVG:** „Rechtserwerbe in Vorbehaltsgemeinden nach § 14 Abs. 1 a) an land- oder forstwirtschaftlichen Grundstücken, die
  einer Genehmigungspflicht nach § 4 unterliegen, b) an unbebauten Baugrundstücken, die einer Erklärungspflicht nach § 9 unterliegen sowie
  c) an Grundstücken durch Ausländer, die einer Genehmigungspflicht nach § 12 Abs. 1 unterliegen, bedürfen zusätzlich einer Erklärung
  des Erwerbers, dass durch den beabsichtigten Rechtserwerb kein neuer Freizeitwohnsitz geschaffen wird. Einer solchen Erklärung
  bedürfen überdies Rechtserwerbe im Sinn des § 9 an bebauten Baugrundstücken, die nicht bereits unter lit. a oder c fallen; die
  Ausnahmen von der Erklärungspflicht nach § 10 sind für solche Rechtserwerbe sinngemäß anzuwenden. […]“ **Abs 2:** „Einer Erklärung nach
  Abs. 1 bedarf es nicht für Rechtserwerbe a) an Freizeitwohnsitzen nach § 13 Abs. 3 erster Satz des Tiroler Raumordnungsgesetzes 2022
  sowie b) an Grundstücken, wenn die Schaffung neuer Freizeitwohnsitze durch eine entsprechende Festlegung im Flächenwidmungsplan nach
  § 13 Abs. 3 zweiter und dritter Satz des Tiroler Raumordnungsgesetzes 2022 für zulässig erklärt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "GVG Tir 1996 §4" --gericht Vwgh` (8 Treffer, darunter Ra 2022/11/0193 und Ra 2023/11/0150 zum
Verfahren und zu Art 6 EMRK), `"GVG Tir 1996 §11" --gericht Vwgh --text` (30 Treffer), `"GVG Tir 1996 §12" --gericht Vwgh --text` (12 Treffer),
`"GVG Tir 1996 §4" --gericht Vfgh` (14 Treffer, nur Normen und ECLI gesehen).
Am 23. 12. 2026: `"GVG Tir 1996 §14a"` beim VwGH (7 Rechtssätze, alle gelesen; Ra 2025/11/0168 und Ra 2025/11/0182), `"GVG Tir
1996 §10"` (11 Treffer, die zu Ra 2024/11/0039 gelesen).

* **VwGH 26. 2. 2026, Ra 2025/11/0168** (ECLI:AT:VWGH:2026:RA2025110168.L04, Normen § 14a Abs 1 und 3, § 36 Abs 1 lit c TGVG):
  »Der Verwaltungsstraftatbestand des § 36 Abs. 1 lit. c TGVG knüpft nicht an das Ergehen einer Aufforderung im Sinn von § 14a
  Abs. 3 TGVG, sondern daran an, dass ein Gebäude, eine Wohnung oder ein sonstiger Teil eines Gebäudes ungeachtet eines der
  Erklärungspflicht nach § 14a Abs. 1 TGVG unterliegenden Rechtserwerbes als Freizeitwohnsitz verwendet oder anderen zur Verwendung
  als Freizeitwohnsitz überlassen wird.« Die Rechtssätze L01 bis L03, L05 und L06 (und Ra 2025/11/0182) betreffen das Verfahren nach
  § 14a Abs 3 und 4 (Aufforderung ohne Bescheid, Feststellungsbescheid); nicht modelliert.

* **VwGH 27. 5. 2025, Ra 2024/11/0039** (ECLI:AT:VWGH:2025:RA2024110039.L03, Normen §§ 9, 11, 12 TGVG): »Für einen Rechtserwerb kann weder eine
  Erklärungs- noch eine Genehmigungspflicht gemäß § 9 und § 12 TGVG bestehen. Die beiden in § 9 und § 12 TGVG normierten Verpflichtungen können
  jedoch auch durchaus nebeneinander bzw. gleichzeitig bestehen, d.h. ein Rechtserwerb an einem unbebauten Baugrundstück kann sowohl 
  erklärungs- als auch genehmigungspflichtig im Sinn von § 9 bzw. § 12 TGVG sein. In bestimmten Fällen können Rechtserwerbe nur gemäß § 12 TGVG genehmigungs-,
  aber nicht gemäß § 9 iVm. § 11 TGVG erklärungspflichtig sein und selbstverständlich kann auch der umgekehrte Fall […] vorliegen.« Die vier Möglichkeiten sind im Modell
  erreichbar (`pflichten_unabhaengig`, ausgewiesen: es folgt aus der Bauart der Funktionen). Nach Ra 2024/11/0039 (ECLI …L02) sind
  die Erklärungs- und Bebauungsverpflichtung, »für die die Staatsangehörigkeit des Rechtserwerbers keine Rolle spielt«, und die
  Genehmigungspflicht des Ausländers »voneinander getrennt zu beurteilen«; deshalb nimmt `erklaerungspflicht9` keinen Erwerber als Eingabe.
* **VwGH 27. 5. 2025, Ra 2024/11/0039** (ECLI …L04): Eine Ausnahme nach § 10 für einen späteren Rechtserwerb führt »für sich genommen« nicht zum
  Entfall einer bereits bestehenden Bebauungsverpflichtung (Folge für die Fristen: `TGVG/Fristen.lean`).
* **Gegenstück dazu** (ECLI …L15, Norm § 10 TGVG): »Im Fall eines nachfolgenden, gemäß § 10 TGVG erklärungsfreien Rechtserwerbs führt
  der Wegfall des ursprünglichen Verpflichtungsverhältnisses dazu, dass auf die erloschene Bebauungsverpflichtung keine neue
  Verpflichtung des Rechtsnachfolgers folgt, während bei einem nachfolgenden, erklärungspflichtigen Rechtserwerb eine neuerliche
  Bebauungspflicht in Verbindung mit einer entsprechenden Frist neu entsteht.« L04 und L15 zusammen: Die Ausnahme des § 10 lässt eine
  bestehende Pflicht unberührt; fällt die ursprüngliche aber aus anderem Grund weg, entsteht beim befreiten Nachfolger keine neue
  (nicht modelliert).

## Folgen der Versäumung (nicht gerechnet, außer der Höchststrafe)

* **§ 31 Abs 1 und 2:** Ohne die Entscheidung oder Bestätigung darf das Rechtsgeschäft nicht durchgeführt und nicht ins Grundbuch
  eingetragen werden; wird sie versagt oder die nachgesetzte Anzeigefrist nicht gewahrt, wird es „rückwirkend rechtsunwirksam“.
* **§§ 32 bis 34:** Keine Eintragung ohne die Nachweise; Prüfungsverfahren, Anmerkung, Löschung und Rückabwicklung.
* **§ 36 Abs 1:** Verwaltungsübertretung (etwa unterlassene Anzeige, versäumte Bebauung, Freizeitwohnsitz-Nutzung, Umgehung) mit
  Geldstrafe bis zu 80 000 Euro (vor dem 1. März 2025: 40 000), `hoechststrafeEuro`.
* **§ 17 Abs 2:** Legt der Erbe binnen sechs Monaten nichts vor und ist kein Verfahren anhängig, wird das Grundstück auf Antrag
  versteigert.

## Befunde

* **Zwei Pflichten, die einander nicht ausschließen (`pflichten_unabhaengig`, ausgewiesen):** Ein Drittstaatsangehöriger, der Eigentum an einem unbebauten
  Baugrundstück erwirbt, ohne Gleichstellung und ohne Ausnahme, braucht Erklärung (§ 9) und Genehmigung (§ 12); ein Österreicher nur
  die Erklärung nach § 9; derselbe Drittstaatsangehörige beim Erwerb einer bestehenden Wohnung die Genehmigung, aber keine Erklärung nach
  § 9. In Vorbehaltsgemeinden kommt die Erklärung nach § 14a dazu.
* **Wer eine bestehende Wohnung kauft, muss keine Bebauung versprechen**, in einer Vorbehaltsgemeinde braucht er aber die Erklärung gegen den Freizeitwohnsitz (§ 14a Abs 1 Satz 2;
  `bebaut_in_vorbehaltsgemeinde_erklaerung`).
* **Verschwägerte in der Seitenlinie (`schwager_unterschied_5c_10b`, ausgewiesen):** § 10 lit b nennt Verschwägerte „in gerader Linie und bis zum dritten Grad
  der Seitenlinie“, § 5 lit c nur „in gerader Linie“: Zwischen Schwägern (Verschwägerte im zweiten Grad der Seitenlinie) entfällt die
  Erklärung nach § 10, wenn das Grundstück erklärungsfrei erworben wurde oder der Erwerb in der Frist liegt; die Ausnahme des § 5 lit c greift für sie nicht.
* **Zahlengrenzen (`bestand_grenzen_tgvg`, `kleinflaeche_grenze`):** Bestandrecht am landwirtschaftlichen Wohngebäude über fünf Jahre (60 Monate und ein Tag ja, 60 Monate nein);
  über drei Hektar (30 001 m² ja, 30 000 m² nein; nur, wenn der Erwerber keinen Betrieb bewirtschaftet); Kleinfläche höchstens 300 m²
  (300 ja, 301 nein).
* **Feststehend schlägt offen (`bestand_eingetragen_unbefristet`):** Ein ins Grundbuch einzutragendes Bestandrecht ist nach § 4 lit e genehmigungspflichtig,
  auch wenn die Dauer (§ 4 lit d bei unbefristetem Bestand) offen ist.
* **Ausnahmen wirken nur, wenn sie feststehen (`ausnahme_nichtgeprueft_offen`, `erbe_ausnahme`):** Eine nicht geprüfte Ausnahme macht eine
  Pflicht, die ohne sie nicht schon feststehend entfällt, `offen`, nie `ja`; der Erbe, der durch Erbteilungsübereinkommen abgeht, hat nicht ‚sicher die Genehmigungspflicht‘ (§ 5 lit b ist nicht modelliert).

**Annahmen (Lesarten):** (0) Die Konstruktoren `Ausnahme5`, `Ausnahme10` und `Ausnahme12` benennen **eine** Ausnahme, auf die sich der Erwerb stützt: Ist sie
erfüllt, greift sie (`ja`); ist sie nicht erfüllt, bleibt das Ergebnis `offen`, weil die übrigen Ausnahmen (etwa § 5 lit b, Erbteilungsübereinkommen) nicht geprüft sind (`beruft`);
nur `keine` (Tatsache: kein Ausnahmefall liegt vor) ergibt `nein`. (0a) § 12 Abs 1 spricht von ‚Rechtsgeschäften und Rechtsvorgängen‘: Der originäre Eigentumserwerb (`recht12`,
alle Grundstücksarten) ist deshalb `offen`, bei Land- und Forstgrundstücken auch die Teilung; bei § 4 (nur „Rechtsgeschäfte“) `nein`, die Anzeige regelt § 23a. (0b) Dauer von Bestandrechten in vollen Monaten und darüber hinausgehenden Tagen; „mehr als fünf Jahre“ sind mehr als 60 volle Monate
oder 60 und mindestens ein Tag. (0c) Sacheinlage und Widmung an eine Privatstiftung sind bei Baugrundstücken nicht eigens genannt; ob
sie als Erwerb des Eigentums unter § 9 Abs 1 lit a oder § 12 Abs 1 lit a Z 1 fallen, führt das Modell als offen. (1) „Unterliegen“ in § 14a Abs 1 lit a bis c heißt: die Pflicht besteht nach Anwendung der Ausnahmen (§ 5, § 10, § 12 Abs 2); der
Wortlaut lässt auch zu, auf die Pflicht vor den Ausnahmen abzustellen. (2) Der Fall des § 4 Abs 1 lit d bei **unbefristetem** Bestandrecht ist ungeregelt
(„Bestanddauer mehr als fünf Jahre“) und daher offen. (3) Eine Überlassung nach § 4 lit g, § 9 lit e und § 12 Abs 1 lit a Z 6 ist je eine Wertung. (4)
Die Ausnahme § 5 lit d (Kleinfläche) rechnet nur die Flächengrenze und die drei Bedingungen; die Raumordnungsfrage ist Wertung. (5) § 12 Abs 1 lit b
ordnet für Forstgrundstücke dieselben Rechte wie § 4 zu; die Teilung (§ 4 Abs 2 lit a) bleibt auf landwirtschaftliche Grundstücke beschränkt. Bei **sonstigen** Grundstücken sind
Sacheinlage, Privatstiftung und Überlassung nach § 4 Abs 2 lit b, c und Abs 1 lit g, die von „land- oder forstwirtschaftlichen Grundstücken“ sprechen, `offen`. (6) Die Pflichtfunktionen
(`pflicht4`, `erklaerungspflicht9`, `pflicht12`, `erklaerung14a`) setzen voraus, dass das Gesetz gilt (`gilt … = ja`, § 1 Abs 3 nicht erfüllt); sie verknüpfen `gilt` nicht. (7) Reichweite des § 5
(`Ausnahme5.reicht`): lit c nur Eigentum und Bestand; die Dienstbarkeit der Wohnung im Zusammenhang damit (lit b und c letzter
Halbsatz) ist nicht modelliert (`offen`); die Fälle des § 4 Abs 2 erreicht keine Ausnahme sicher. § 4 Abs 2 lit b steht in der geltenden Fassung; das RIS führt am Ende des § 4 den
Spruch VfGH G 11/11-6 an, der lit b in der Fassung LGBl. Nr. 85/2005 mit Ablauf des 30. Juni 2012 aufgehoben hat (die Fassungsgeschichte
danach ist nicht geprüft).

## Novellen

Die Verordnung über Inhalt und Form der Bestätigungen und Nachweise nach dem TGVG 1996, LGBl. Nr. 90/2026 (in Kraft ab
12. November 2026, ersetzt LGBl. Nr. 72/2022), regelt Vordrucke; an den hier modellierten Pflichten ändert sie nichts.

## Nicht modelliert

* Gesellschaftsanteile (§ 4 Abs 1 lit h, § 9 Abs 1 lit f, § 12 Abs 1 lit a Z 7; Konstruktor `nichtModelliert`: Ergebnis `offen`), wegen der Frage des
  „maßgeblichen Einflusses“ (VwGH Ra 2018/11/0154: im Einzelfall).
* Die Ausnahmen § 5 lit b (Erbteilungsübereinkommen), lit d Z 2 (wirtschaftlich unbedeutende Flächen), lit f (Wasserverbände), § 1 Abs 3 lit a und c bis h
  (Bereichsausnahmen; im Modell ein Eingabewert `bereichsausnahmeAbs3`), die Aufteilung nach § 10 lit b bis d im Einzelnen.
* Die Genehmigungsvoraussetzungen (§§ 6, 7, 7a, 13: Interessentenregelung, öffentliches Interesse, Auflagen und Kaution), die Anzeige und das Verfahren (§§ 23 bis 25a),
  Zwangsversteigerung (§ 11 Abs 3, § 14a Abs 3 und 4), die Erklärungsinhalte (§ 11 Abs 1) und die Vorbehaltsgemeinden (§ 14) nur soweit in `TGVG/Fristen.lean`.
* Die Grundstücksart selbst (§ 2 Abs 1 bis 4: land- oder forstwirtschaftlich, bebaut oder unbebaut): Eingabe `Grundstuecksart`. Den Bescheid über die Einordnung (§ 24 Abs 2) rechnet das Modell nicht nach.
* Die Übergangsbestimmungen des § 40 Abs 1 bis 3 (§ 40 Abs 4 nur über die Eingabe `vorbehalt`). Die Novellen ab 2024 haben keine weiteren
  Übergangsregeln für die §§ 5, 14a und 36 (`TGVG/Geltung.lean`); vor dem 2. Juli 2024 gibt es keine Antwort.
* Das Zusammenrechnen von Bestandzeiten (§ 12 Abs 1 lit a Z 5 Halbsatz 2): die Gesamtdauer ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 5, 9, 10, 12, 14a TGVG, VwGH Ra 2024/11/0039 | `schwager_unterschied_5c_10b`, `bestand_grenzen_tgvg`, `scheidung_nur_bei_baugrundstuecken`

namespace AustrianLawLean.TGVG.Pflichten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TGVG.Erwerber

/-- Die Art des Grundstücks nach § 2 Abs 1 bis 3 (Eingabe, nicht nachgerechnet). -/
inductive Grundstuecksart where
  | landwirtschaftlich
  | forstwirtschaftlich
  | bebautesBaugrundstueck
  | unbebautesBaugrundstueck
  /-- weder land- oder forstwirtschaftlich noch Baugrundstück (§ 1 Abs 2 lit c: nur bei Ausländern) -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Dauer eines Bestandrechts (Miete, Pacht). -/
inductive Bestanddauer where
  /-- befristet auf `monate` volle Monate und `tage` weitere Tage (die Summe der zusammenhängenden Bestandzeiten, § 12 Abs 1 lit a Z 5) -/
  | befristet (monate tage : Nat)
  | unbefristet
  deriving DecidableEq, Repr

/-- Die für die Pflichten maßgeblichen Eigenschaften eines Bestandrechts (§ 4 Abs 1 lit d bis f, § 9 lit d, § 12 Abs 1 lit a Z 4 und 5). -/
structure Bestand where
  dauer : Bestanddauer
  /-- Das Recht soll in das Grundbuch eingetragen werden. -/
  eingetragen : Bool
  /-- Die in Bestand zu nehmende Fläche in m². -/
  flaecheM2 : Nat
  /-- Das Bestandrecht betrifft ein landwirtschaftliches Wohngebäude (§ 4 Abs 1 lit d). -/
  landwirtschaftlichesWohngebaeude : Bool
  /-- Der Erwerber bewirtschaftet einen land- oder forstwirtschaftlichen Betrieb (§ 4 Abs 1 lit f). -/
  erwerberBewirtschaftetBetrieb : Bool
  /-- Das Bestandrecht fällt unter § 1 Abs 2 Z 1, 1a oder 2 MRG (§ 12 Abs 1 lit a Z 5; Tatsache). -/
  mrgAusnahme : Bool
  deriving DecidableEq, Repr

/-- Das erworbene Recht (die Fälle der Aufzählungen in § 4, § 9 und § 12). -/
inductive Recht where
  | eigentum
  | baurecht
  | fruchtgenuss
  | gebrauchsrecht
  | bestand (b : Bestand)
  /-- § 4 Abs 1 lit g: Überlassung zu einer die Nutzung ausschließenden oder wesentlich beeinträchtigenden Nutzung (Wertung). -/
  | ueberlassungAndereNutzung (ausschliessendOderWesentlichBeeintraechtigend : Wertung)
  /-- § 9 lit e, § 12 Abs 1 lit a Z 6: sonstige Überlassung, die eine ähnliche Stellung wie ein Rechtserwerb gibt (Wertung). -/
  | sonstigeUeberlassung (aehnlicheStellung : Wertung)
  /-- § 4 Abs 2 lit a: Teilung. -/
  | teilung
  /-- § 4 Abs 2 lit b: Einbringung als Sacheinlage. -/
  | sacheinlage
  /-- § 4 Abs 2 lit c: Widmung an eine Privatstiftung. -/
  | privatstiftung
  /-- § 9 Abs 2: originärer Eigentumserwerb (etwa Ersitzung). -/
  | originaerEigentum
  /-- Gesellschaftsanteile und anderes: das Modell sagt `offen`. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Die Nähe zum Übergeber für § 5 lit c und § 10 lit b. -/
inductive Naehe where
  | ehegatteOderPartner
  | verwandtGeradeLinie
  /-- Verwandter in der Seitenlinie im `grad`-ten Grad (Geschwister: 2). -/
  | verwandtSeitenlinie (grad : Nat)
  | verschwaegertGeradeLinie
  /-- Verschwägerter in der Seitenlinie im `grad`-ten Grad (Schwager: 2). -/
  | verschwaegertSeitenlinie (grad : Nat)
  | andere
  deriving DecidableEq, Repr

/-- § 5 lit c: Ehegatten oder Partner; Verwandte in gerader Linie und bis zum dritten Grad der Seitenlinie; Verschwägerte **nur in gerader Linie**. -/
def Naehe.imKreis5 : Naehe → Bool
  | .ehegatteOderPartner => true
  | .verwandtGeradeLinie => true
  | .verwandtSeitenlinie g => decide (g ≤ 3)
  | .verschwaegertGeradeLinie => true
  | .verschwaegertSeitenlinie _ => false
  | .andere => false

/-- § 10 lit b: wie § 5 lit c, aber Verschwägerte auch **bis zum dritten Grad der Seitenlinie**. -/
def Naehe.imKreis10 : Naehe → Bool
  | .ehegatteOderPartner => true
  | .verwandtGeradeLinie => true
  | .verwandtSeitenlinie g => decide (g ≤ 3)
  | .verschwaegertGeradeLinie => true
  | .verschwaegertSeitenlinie g => decide (g ≤ 3)
  | .andere => false

/-- § 1 Abs 2 und 3: Gilt das Gesetz für den Erwerb? `ausl`: Wertung, ob der 4. Abschnitt für den Erwerber gilt
    (`Erwerber.unterliegtAuslaenderrecht`). `bereichsausnahmeAbs3`: Es liegt ein Fall des § 1 Abs 3 vor (Wertung). -/
def gilt (art : Grundstuecksart) (ausl bereichsausnahmeAbs3 : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht bereichsausnahmeAbs3)
    (match art with
     | .landwirtschaftlich => .ja
     | .forstwirtschaftlich => .ja
     | .bebautesBaugrundstueck => .ja
     | .unbebautesBaugrundstueck => .ja
     | .sonstiges => ausl)

/-! ## § 4 und § 5: Genehmigung für land- oder forstwirtschaftliche Grundstücke -/

/-- Ist die befristete Dauer länger als `grenze` volle Monate? -/
def laengerAls (grenze monate tage : Nat) : Bool := decide (grenze < monate) || (decide (monate = grenze) && decide (0 < tage))

/-- § 4 Abs 1 lit d: „mehr als fünf Jahre“; unbefristet: `offen` (Lesart). -/
def dauerUeberFuenfJahre : Bestanddauer → Wertung
  | .befristet m t => Wertung.ofBool (laengerAls 60 m t)
  | .unbefristet => .offen

/-- § 4 Abs 1 lit d, e und f: Genehmigungspflicht eines Bestandrechts. -/
def bestand4 (b : Bestand) : Wertung :=
  Wertung.oder
    (Wertung.oder
      (Wertung.und (Wertung.ofBool b.landwirtschaftlichesWohngebaeude) (dauerUeberFuenfJahre b.dauer))
      (Wertung.ofBool b.eingetragen))
    (Wertung.ofBool (decide (30000 < b.flaecheM2) && !b.erwerberBewirtschaftetBetrieb))

/-- Die Rechte des § 4 (Abs 1 lit a bis g, Abs 2). `landw`: das Grundstück ist landwirtschaftlich (nur dann erfasst § 4 Abs 2 lit a die Teilung). -/
def recht4 (landw : Bool) : Recht → Wertung
  | .eigentum => .ja
  | .baurecht => .ja
  | .fruchtgenuss => .ja
  | .gebrauchsrecht => .ja
  | .bestand b => bestand4 b
  | .ueberlassungAndereNutzung w => w
  | .sonstigeUeberlassung _ => .offen
  | .teilung => Wertung.ofBool landw
  | .sacheinlage => .ja
  | .privatstiftung => .ja
  | .originaerEigentum => .nein
  | .nichtModelliert => .offen

/-- § 4: Genehmigungspflicht vor den Ausnahmen des § 5. Nur für land- oder forstwirtschaftliche Grundstücke (§ 4 Abs 1: „an land- oder
    forstwirtschaftlichen Grundstücken“); sonst `nein`. -/
def genehmigung4 (art : Grundstuecksart) (r : Recht) : Wertung :=
  match art with
  | .landwirtschaftlich => recht4 true r
  | .forstwirtschaftlich => recht4 false r
  | _ => .nein

/-- Die Ausnahmen des § 5, soweit modelliert. -/
inductive Ausnahme5 where
  /-- Kein Ausnahmefall des § 5 liegt vor (Tatsache). -/
  | keine
  /-- lit a: Erbe oder Vermächtnisnehmer; `imKreis`: er gehört zum Kreis der gesetzlichen Erben; `abweichendesUebereinkommen`: Es wird
      durch ein Erbteilungsübereinkommen von Gesetz, Anordnung oder Erbvertrag abgegangen. -/
  | gesetzlicherErbe (imKreis abweichendesUebereinkommen : Bool)
  /-- lit c: Rechtserwerb unter Angehörigen; `alleUngeteilt`: Der Übergeber überträgt alle seine land- oder forstwirtschaftlichen Grundstücke
      ungeteilt in das Eigentum einer Person oder gibt sie ihr in Bestand. -/
  | angehoerige (naehe : Naehe) (alleUngeteilt : Bool)
  /-- lit d Z 1: Fläche höchstens 300 m²; angrenzend oder in unmittelbarer Nähe; noch nicht unter Anwendung dieser Ausnahme vergrößert;
      Raumordnung (Wertung). -/
  | kleinflaeche (flaecheM2 : Nat) (angrenzendOderNahe : Bool) (nochNichtVergroessert : Bool) (raumordnungskonform : Wertung)
  /-- lit e: Landeskulturfonds oder Tiroler Bodenfonds, wenn der Erwerb der Erfüllung der Aufgaben dient. -/
  | fonds (dientAufgaben : Bool)
  /-- lit g: Gemeinde; `benoetigt`: unmittelbar oder mittelbar zur Erfüllung ihrer Aufgaben benötigt (Wertung); `imGemeindegebiet`:
      das Grundstück liegt im Gemeindegebiet (Tatsache). -/
  | gemeinde (benoetigt : Wertung) (imGemeindegebiet : Bool)
  /-- lit h: Bund oder Land, wenn der Erwerb unmittelbar der Erfüllung gesetzlicher Aufgaben dient (Wertung). -/
  | bundOderLand (dientAufgaben : Wertung)
  /-- Nicht geprüft (andere Ausnahmen des § 5): `offen`. -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Berufung auf **eine** Ausnahme: Ist sie erfüllt (`ja`), greift sie; ist sie nicht erfüllt, steht damit **nicht** fest, dass keine andere Ausnahme
    greift (die Konstruktoren decken nur einen Teil der Ausnahmen ab): Ergebnis `offen`. Nur der Konstruktor `keine` sagt (als Tatsache des Aufrufers) `nein`. -/
def beruft : Wertung → Wertung
  | .ja => .ja
  | _ => .offen

/-- Greift die Ausnahme? `ja`, wenn die gewählte Ausnahme erfüllt ist; `nein` nur bei `keine`; sonst `offen` (siehe `beruft`). -/
def ausnahme5 : Ausnahme5 → Wertung
  | .keine => .nein
  | .gesetzlicherErbe kreis abw => beruft (Wertung.ofBool (kreis && !abw))
  | .angehoerige n alle => beruft (Wertung.ofBool (n.imKreis5 && alle))
  | .kleinflaeche f nah nv ro =>
      beruft (Wertung.und (Wertung.ofBool (decide (f ≤ 300) && nah && nv)) ro)
  | .fonds d => beruft (Wertung.ofBool d)
  | .gemeinde b im => beruft (Wertung.und b (Wertung.ofBool im))
  | .bundOderLand d => beruft d
  | .nichtGeprueft => .offen

/-- Reicht die gewählte Ausnahme des § 5 zu diesem Recht? § 5 lit c erfasst nur den Erwerb, bei dem der Übergeber „in das Eigentum einer
    Person überträgt oder ihr in Bestand gibt“: Eigentum und Bestand. Die übrigen modellierten Ausnahmen sprechen vom Rechtserwerb: die
    Rechte des § 4 Abs 1. Die Fälle des § 4 Abs 2 (Teilung, Sacheinlage, Privatstiftung) erreicht im Modell keine Ausnahme sicher (Lesart):
    die Teilung ist kein Rechtserwerb, bei den beiden anderen ist es nicht entschieden. -/
def Ausnahme5.reicht : Ausnahme5 → Recht → Bool
  | .angehoerige _ _, .eigentum => true
  | .angehoerige _ _, .bestand _ => true
  | .angehoerige _ _, _ => false
  | _, .teilung => false
  | _, .sacheinlage => false
  | _, .privatstiftung => false
  | _, _ => true

/-- Greift die Ausnahme für dieses Recht? Reicht sie nicht zu ihm, steht damit nicht fest, dass keine andere greift: `offen`. -/
def ausnahme5Fuer (r : Recht) (a : Ausnahme5) : Wertung :=
  if a = .keine then .nein else if a.reicht r then ausnahme5 a else .offen

/-- Die Genehmigungspflicht nach § 4 nach den Ausnahmen des § 5: Pflicht und keine Ausnahme. -/
def pflicht4Regel (art : Grundstuecksart) (r : Recht) (a : Ausnahme5) : Wertung :=
  Wertung.und (genehmigung4 art r) (Wertung.nicht (ausnahme5Fuer r a))

/-! ## § 9 und § 10: Erklärung für unbebaute Baugrundstücke -/

/-- Die Rechte des § 9 Abs 1 lit a bis e und Abs 2 (unabhängig von der Grundstücksart: auch § 14a Abs 1 Satz 2 verweist darauf). -/
def rechte9 : Recht → Wertung
  | .eigentum => .ja
  | .baurecht => .ja
  | .fruchtgenuss => .ja
  | .gebrauchsrecht => .ja
  | .bestand b => Wertung.ofBool b.eingetragen
  | .sonstigeUeberlassung w => w
  | .originaerEigentum => .ja
  | .ueberlassungAndereNutzung _ => .nein
  | .teilung => .nein
  | .sacheinlage => .offen
  | .privatstiftung => .offen
  | .nichtModelliert => .offen

/-- § 9: Erklärungspflicht vor den Ausnahmen: nur bei unbebauten Baugrundstücken, **ohne Rücksicht auf den Erwerber** (VwGH Ra 2024/11/0039). -/
def erklaerung9 (art : Grundstuecksart) (r : Recht) : Wertung :=
  match art with
  | .unbebautesBaugrundstueck => rechte9 r
  | _ => .nein

/-- Die Ausnahmen des § 10, soweit modelliert. -/
inductive Ausnahme10 where
  | keine
  /-- lit a (wie § 5 lit a). -/
  | gesetzlicherErbe (imKreis abweichendesUebereinkommen : Bool)
  /-- lit b: unter Angehörigen, wenn das Grundstück erklärungsfrei erworben wurde oder der Rechtserwerb innerhalb der Frist nach § 11 Abs 2 erfolgt. -/
  | angehoerige (naehe : Naehe) (erklaerungsfreiErworben : Bool) (innerhalbFrist : Bool)
  /-- lit c: nach rechtskräftiger Scheidung usw. zwischen früheren Ehegatten oder Partnern im Zug der Aufteilung. -/
  | scheidung (rechtskraeftig : Bool) (imZugAufteilung : Bool)
  /-- lit d: Miteigentümer bei Aufhebung der Gemeinschaft oder Veränderung der Anteile bei aufrecht bleibender Gemeinschaft. -/
  | miteigentum (imZugAufhebungOderAenderung : Bool)
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Greift die Ausnahme? `ja`, wenn die gewählte erfüllt ist; `nein` nur bei `keine`; sonst `offen` (siehe `beruft`). -/
def ausnahme10 : Ausnahme10 → Wertung
  | .keine => .nein
  | .gesetzlicherErbe kreis abw => beruft (Wertung.ofBool (kreis && !abw))
  | .angehoerige n frei frist => beruft (Wertung.ofBool (n.imKreis10 && (frei || frist)))
  | .scheidung rk zug => beruft (Wertung.ofBool (rk && zug))
  | .miteigentum z => beruft (Wertung.ofBool z)
  | .nichtGeprueft => .offen

/-- § 9 mit den Ausnahmen des § 10: Erklärungspflicht. -/
def erklaerung9Regel (art : Grundstuecksart) (r : Recht) (a : Ausnahme10) : Wertung :=
  Wertung.und (erklaerung9 art r) (Wertung.nicht (ausnahme10 a))

/-! ## § 12: Genehmigung für Rechtserwerbe durch Ausländer -/

/-- § 12 Abs 1 lit a Z 5: befristetes Bestandrecht von mehr als zehn Jahren, nicht unter den MRG-Ausnahmen. -/
def bestandUeberZehnJahre (b : Bestand) : Bool :=
  match b.dauer with
  | .befristet m t => laengerAls 120 m t && !b.mrgAusnahme
  | .unbefristet => false

/-- § 12 Abs 1 lit a Z 1 bis 6: die Rechte an Baugrundstücken. -/
def recht12Bau : Recht → Wertung
  | .eigentum => .ja
  | .baurecht => .ja
  | .fruchtgenuss => .ja
  | .gebrauchsrecht => .ja
  | .bestand b => Wertung.ofBool (b.eingetragen || bestandUeberZehnJahre b)
  | .sonstigeUeberlassung w => w
  | .ueberlassungAndereNutzung _ => .offen
  | .teilung => .nein
  | .sacheinlage => .offen
  | .privatstiftung => .offen
  | .originaerEigentum => .offen
  | .nichtModelliert => .offen

/-- § 12 Abs 1: das Recht, ohne Rücksicht auf den Erwerber. Baugrundstücke: lit a; land- und forstwirtschaftliche und sonstige Grundstücke: lit b
    (Rechte im Sinn des § 4). -/
def recht12 (art : Grundstuecksart) (r : Recht) : Wertung :=
  if r = .originaerEigentum then .offen else
  -- Die Teilung (§ 4 Abs 2 lit a) ist kein Erwerb eines Rechts im Sinn des § 4: offen.
  if r = .teilung ∧ (art = .landwirtschaftlich ∨ art = .forstwirtschaftlich) then .offen else
  match art with
  | .bebautesBaugrundstueck => recht12Bau r
  | .unbebautesBaugrundstueck => recht12Bau r
  | .landwirtschaftlich => recht4 true r
  | .forstwirtschaftlich => recht4 false r
  | .sonstiges =>
      match r with
      | .sacheinlage => .offen
      | .privatstiftung => .offen
      | .ueberlassungAndereNutzung _ => .offen
      | _ => recht4 false r

/-- Die Ausnahmen des § 12 Abs 2. -/
inductive Ausnahme12 where
  | keine
  /-- lit a (wie § 5 lit a). -/
  | gesetzlicherErbe (imKreis abweichendesUebereinkommen : Bool)
  /-- lit b: nach rechtskräftiger Scheidung usw. im Zug der Aufteilung; **nur bei Baugrundstücken**. -/
  | scheidung (rechtskraeftig : Bool) (imZugAufteilung : Bool)
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Ist ein Grundstück ein Baugrundstück (bebaut oder unbebaut)? -/
def Grundstuecksart.istBaugrundstueck : Grundstuecksart → Bool
  | .bebautesBaugrundstueck => true
  | .unbebautesBaugrundstueck => true
  | _ => false

/-- Greift die Ausnahme nach § 12 Abs 2? `ja`, wenn die gewählte erfüllt ist; `nein` nur bei `keine`; sonst `offen` (siehe `beruft`). -/
def ausnahme12 (art : Grundstuecksart) : Ausnahme12 → Wertung
  | .keine => .nein
  | .gesetzlicherErbe kreis abw => beruft (Wertung.ofBool (kreis && !abw))
  | .scheidung rk zug => beruft (Wertung.ofBool (art.istBaugrundstueck && rk && zug))
  | .nichtGeprueft => .offen

/-- § 12: Genehmigungspflicht des Ausländers: Der Erwerber unterliegt dem Ausländerrecht (`ausl`, aus `Erwerber.unterliegtAuslaenderrecht`), das Recht ist
    erfasst und keine Ausnahme greift. -/
def pflicht12Regel (ausl : Wertung) (art : Grundstuecksart) (r : Recht) (a : Ausnahme12) : Wertung :=
  Wertung.und ausl (Wertung.und (recht12 art r) (Wertung.nicht (ausnahme12 art a)))

/-! ## § 14a: Erklärung gegen neue Freizeitwohnsitze in Vorbehaltsgemeinden -/

/-- § 14a Abs 1 und 2: Die Pflicht zur Erklärung, dass kein neuer Freizeitwohnsitz geschaffen wird. Voraussetzung: Vorbehaltsgemeinde (`vorbehalt`, Tatsache aus der
    Verordnung nach § 14 Abs 1, die schon beim Abschluss des Rechtsgeschäfts galt: § 40 Abs 4), keine Ausnahme nach Abs 2 (`ausnahmeAbs2`: Freizeitwohnsitz nach § 13 Abs 3 erster Satz ROG oder zulässige Neuschaffung
    nach der Flächenwidmung, Tatsache). Dann: lit a (§ 4-Pflicht), lit b (§ 9-Pflicht), lit c (§ 12-Pflicht) oder Satz 2 (Rechtserwerb im Sinn des § 9 an einem
    bebauten Baugrundstück, ohne die Ausnahmen des § 10). Das „nicht bereits unter lit. a oder c“ des Satzes 2 ändert am Ergebnis nichts, da die Fälle nur zusammengefasst werden. -/
def erklaerung14aRegel (vorbehalt ausnahmeAbs2 : Bool) (art : Grundstuecksart) (r : Recht) (a4 : Ausnahme5) (a10 : Ausnahme10)
    (ausl : Wertung) (a12 : Ausnahme12) : Wertung :=
  if vorbehalt && !ausnahmeAbs2 then
    Wertung.oder
      (Wertung.oder (pflicht4Regel art r a4) (erklaerung9Regel art r a10))
      (Wertung.oder (pflicht12Regel ausl art r a12)
        (match art with
         | .bebautesBaugrundstueck => Wertung.und (rechte9 r) (Wertung.nicht (ausnahme10 a10))
         | _ => .nein))
  else .nein

/-! ## Öffentliche Funktionen mit Stichtag (Tag des Rechtsgeschäfts oder Rechtsvorgangs) -/

/-- § 4 mit § 5: Genehmigungspflicht am Tag `am`; vor dem 2. Juli 2024 keine Antwort (`offen`). -/
def pflicht4 (am : Grundlagen.Datum) (art : Grundstuecksart) (r : Recht) (a : Ausnahme5) : Wertung :=
  if Geltung.seit2024 am then pflicht4Regel art r a else .offen

/-- § 9 mit § 10: Erklärungspflicht am Tag `am`; vor dem 2. Juli 2024 `offen`. -/
def erklaerungspflicht9 (am : Grundlagen.Datum) (art : Grundstuecksart) (r : Recht) (a : Ausnahme10) : Wertung :=
  if Geltung.seit2024 am then erklaerung9Regel art r a else .offen

/-- § 12: Genehmigungspflicht des Ausländers am Tag `am`; vor dem 2. Juli 2024 `offen`. -/
def pflicht12 (am : Grundlagen.Datum) (ausl : Wertung) (art : Grundstuecksart) (r : Recht) (a : Ausnahme12) : Wertung :=
  if Geltung.seit2024 am then pflicht12Regel ausl art r a else .offen

/-- § 14a: Erklärung gegen neue Freizeitwohnsitze am Tag `am`; vor dem 2. Juli 2024 `offen`. -/
def erklaerung14a (am : Grundlagen.Datum) (vorbehalt ausnahmeAbs2 : Bool) (art : Grundstuecksart) (r : Recht) (a4 : Ausnahme5)
    (a10 : Ausnahme10) (ausl : Wertung) (a12 : Ausnahme12) : Wertung :=
  if Geltung.seit2024 am then erklaerung14aRegel vorbehalt ausnahmeAbs2 art r a4 a10 ausl a12 else .offen

/-- § 36 Abs 1: Höchstbetrag der Geldstrafe in Euro für eine Tat am Tag `am`; vor dem 2. Juli 2024 keine Angabe. -/
def hoechststrafeEuro (am : Grundlagen.Datum) : Option Nat := (Geltung.regime am).map (·.strafeHoechstEuro)

/-! ## Sätze -/

/-- § 1 Abs 2: Land- und forstwirtschaftliche Grundstücke und Baugrundstücke fallen immer unter das Gesetz; sonstige Grundstücke nur beim Ausländer. -/
theorem gilt_beispiele :
    gilt .landwirtschaftlich .nein .nein = .ja ∧ gilt .unbebautesBaugrundstueck .nein .nein = .ja ∧
    gilt .sonstiges .nein .nein = .nein ∧ gilt .sonstiges .ja .nein = .ja ∧ gilt .sonstiges .offen .nein = .offen ∧
    gilt .landwirtschaftlich .ja .ja = .nein ∧ gilt .landwirtschaftlich .ja .offen = .offen := by decide

/-- § 4 Abs 1 lit a: Eigentum an landwirtschaftlichen Grundstücken braucht Genehmigung; bei Baugrundstücken gilt § 4 nicht. -/
theorem eigentum_lw_genehmigung :
    genehmigung4 .landwirtschaftlich .eigentum = .ja ∧ genehmigung4 .bebautesBaugrundstueck .eigentum = .nein ∧
    genehmigung4 .unbebautesBaugrundstueck .eigentum = .nein := by decide

/-- Ein Bestandrecht der Eingabe-Art ‚Pacht von 4 Hektar, nicht eingetragen‘. -/
def pacht4ha (dauer : Bestanddauer) (betrieb : Bool) (flaeche : Nat) : Bestand :=
  { dauer := dauer, eingetragen := false, flaecheM2 := flaeche, landwirtschaftlichesWohngebaeude := false,
    erwerberBewirtschaftetBetrieb := betrieb, mrgAusnahme := false }

/-- § 4 Abs 1 lit f: Bestandrecht über drei Hektar braucht Genehmigung, wenn der Erwerber keinen Betrieb bewirtschaftet; Grenze 30 000 m² beidseitig, mit
    Betrieb nie (lit f), und § 4 Abs 1 lit d: landwirtschaftliches Wohngebäude mehr als fünf Jahre (60 Monate und ein Tag ja, 60 Monate nein). -/
theorem bestand_grenzen_tgvg :
    bestand4 (pacht4ha (.befristet 12 0) false 30001) = .ja ∧
    bestand4 (pacht4ha (.befristet 12 0) false 30000) = .nein ∧
    bestand4 (pacht4ha (.befristet 12 0) true 30001) = .nein ∧
    bestand4 { pacht4ha (.befristet 60 1) true 100 with landwirtschaftlichesWohngebaeude := true } = .ja ∧
    bestand4 { pacht4ha (.befristet 60 0) true 100 with landwirtschaftlichesWohngebaeude := true } = .nein := by decide

/-- Feststehend schlägt offen: Ein einzutragendes Bestandrecht ist (lit e) genehmigungspflichtig, auch wenn die Dauer eines Wohngebäude-Bestands (lit d) offen
    ist (unbefristet). -/
theorem bestand_eingetragen_unbefristet :
    bestand4 { pacht4ha .unbefristet true 100 with landwirtschaftlichesWohngebaeude := true, eingetragen := true } = .ja ∧
    bestand4 { pacht4ha .unbefristet true 100 with landwirtschaftlichesWohngebaeude := true } = .offen := by decide

/-- § 5 lit d Z 1: Fläche höchstens 300 m²: bei 300 m² greift die Ausnahme (`ja`), bei 301 m² oder fehlender Bedingung (nicht angrenzend, schon vergrößert) steht sie nicht fest (`offen`,
    siehe `beruft`: andere Ausnahmen sind nicht geprüft); eine offene Raumordnungswertung macht auch den Fall von 300 m² `offen`. -/
theorem kleinflaeche_grenze :
    ausnahme5 (.kleinflaeche 300 true true .ja) = .ja ∧ ausnahme5 (.kleinflaeche 301 true true .ja) = .offen ∧
    ausnahme5 (.kleinflaeche 300 false true .ja) = .offen ∧ ausnahme5 (.kleinflaeche 300 true false .ja) = .offen ∧
    ausnahme5 (.kleinflaeche 300 true true .offen) = .offen := by decide

/-- § 5 lit a: Der gesetzliche Erbe braucht keine Genehmigung, wenn er nicht durch Erbteilungsübereinkommen abgeht. Geht er ab, ist lit a nicht erfüllt; ob lit b (Erbteilungsübereinkommen,
    alle Grundstücke ungeteilt an einen nahen Verwandten) greift, ist nicht geprüft: `offen`, nicht `ja`. -/
theorem erbe_ausnahme :
    pflicht4Regel .landwirtschaftlich .eigentum (.gesetzlicherErbe true false) = .nein ∧
    pflicht4Regel .landwirtschaftlich .eigentum (.gesetzlicherErbe true true) = .offen := by decide

/-- **Eine nicht geprüfte Ausnahme** lässt eine feststehend fehlende Pflicht `nein` und macht die Genehmigungspflicht nach § 4 sonst `offen`, nie `ja`
    (für jede Grundstücksart und jedes Recht). -/
theorem ausnahme_nichtgeprueft_offen (art : Grundstuecksart) (r : Recht) :
    pflicht4Regel art r .nichtGeprueft = if genehmigung4 art r = .nein then .nein else .offen := by
  have h : ausnahme5Fuer r .nichtGeprueft = .offen := by
    unfold ausnahme5Fuer; cases r <;> rfl
  unfold pflicht4Regel; rw [h]
  cases genehmigung4 art r <;> rfl

example : pflicht4Regel .landwirtschaftlich .eigentum .nichtGeprueft = .offen ∧
    pflicht4Regel .forstwirtschaftlich .teilung .nichtGeprueft = .nein := by decide

/-- Beispiele zu den Ausnahmen: eine erfüllte greift, eine nicht erfüllte bleibt offen. -/
theorem ausnahmen_beispiele_tgvg :
    erklaerung9Regel .unbebautesBaugrundstueck .eigentum .nichtGeprueft = .offen ∧
    ausnahme5 (.fonds false) = .offen ∧ ausnahme5 (.fonds true) = .ja ∧ ausnahme5 (.gemeinde .ja false) = .offen ∧
    ausnahme5 (.bundOderLand .ja) = .ja ∧ ausnahme10 (.scheidung true true) = .ja ∧ ausnahme10 (.miteigentum true) = .ja ∧
    ausnahme5 (.gesetzlicherErbe false false) = .offen ∧
    pflicht12Regel .ja .sonstiges .eigentum .keine = .ja ∧ pflicht12Regel .ja .sonstiges .sacheinlage .keine = .offen ∧
    erklaerung9Regel .unbebautesBaugrundstueck .sacheinlage .keine = .offen ∧
    pflicht12Regel .ja .unbebautesBaugrundstueck .privatstiftung .keine = .offen ∧
    pflicht12Regel .ja .landwirtschaftlich .originaerEigentum .keine = .offen := by decide

/-- **Ausgewiesen.** Ohne Ausnahme (`keine`) ist die Pflicht nach § 4 gleich der Genehmigungspflicht vor den Ausnahmen (für jedes Recht und jede Grundstücksart). -/
theorem pflicht4_ohne_ausnahme (art : Grundstuecksart) (r : Recht) : pflicht4Regel art r .keine = genehmigung4 art r := by
  have h : ausnahme5Fuer r .keine = .nein := rfl
  unfold pflicht4Regel; rw [h]
  cases genehmigung4 art r <;> rfl

/-- § 5: Die Ausnahme unter Angehörigen (lit c) erfasst Eigentum und Bestand, nicht das Baurecht oder die Teilung; die
    Kleinflächen-Ausnahme (lit d) erfasst den Rechtserwerb, nicht die Teilung. -/
theorem ausnahme_reichweite :
    pflicht4Regel .landwirtschaftlich .eigentum (.angehoerige .ehegatteOderPartner true) = .nein ∧
    pflicht4Regel .landwirtschaftlich .baurecht (.angehoerige .ehegatteOderPartner true) = .offen ∧
    pflicht4Regel .landwirtschaftlich .teilung (.angehoerige .ehegatteOderPartner true) = .offen ∧
    pflicht4Regel .landwirtschaftlich .baurecht (.kleinflaeche 300 true true .ja) = .nein ∧
    pflicht4Regel .landwirtschaftlich .teilung (.kleinflaeche 300 true true .ja) = .offen := by decide

/-- **Ausgewiesen (entfaltet die Definition).** § 9: Bei bebauten Grundstücken gibt es nie eine Erklärungspflicht nach § 9 (für jedes Recht und jede Ausnahme). -/
theorem bebaut_nie_erklaerung9 (r : Recht) (a : Ausnahme10) :
    erklaerung9Regel .bebautesBaugrundstueck r a = .nein := by
  simp [erklaerung9Regel, erklaerung9, Wertung.und]

/-- § 10 lit b im Vergleich zu § 5 lit c: Verschwägerte in der Seitenlinie (Schwager, zweiter Grad) sind nur im Kreis des § 10, nicht im Kreis des § 5. Zwischen Schwagern entfällt die Erklärung nach
    § 10 lit b (bei erklärungsfrei erworbenem Grundstück oder Erwerb innerhalb der Frist); die Ausnahme des § 5 lit c greift für sie nicht (`pflicht4Regel` ist dann `offen`, weil andere Ausnahmen
    ungeprüft sind, nicht `nein`). -/
theorem schwager_unterschied_5c_10b :
    (Naehe.verschwaegertSeitenlinie 2).imKreis10 = true ∧ (Naehe.verschwaegertSeitenlinie 2).imKreis5 = false ∧
    (Naehe.verschwaegertSeitenlinie 3).imKreis10 = true ∧ (Naehe.verschwaegertSeitenlinie 4).imKreis10 = false ∧
    (Naehe.verwandtSeitenlinie 3).imKreis5 = true ∧ (Naehe.verwandtSeitenlinie 4).imKreis5 = false ∧
    ausnahme5 (.angehoerige (.verschwaegertSeitenlinie 2) true) = .offen ∧
    ausnahme5 (.angehoerige (.verwandtSeitenlinie 2) true) = .ja ∧
    erklaerung9Regel .unbebautesBaugrundstueck .eigentum (.angehoerige (.verschwaegertSeitenlinie 2) true true) = .nein := by decide

/-- § 10 lit b: Beide Bedingungen sind alternativ: Ein Erwerb unter Angehörigen ist ausgenommen, wenn das Grundstück erklärungsfrei erworben wurde **oder** der Erwerb in der Frist liegt;
    fehlen beide, steht die Ausnahme nicht fest (`offen`). -/
theorem angehoerige_alternativ :
    ausnahme10 (.angehoerige .ehegatteOderPartner true false) = .ja ∧
    ausnahme10 (.angehoerige .ehegatteOderPartner false true) = .ja ∧
    ausnahme10 (.angehoerige .ehegatteOderPartner false false) = .offen := by decide

/-- § 12 Abs 1 lit a Z 5: Befristetes Bestandrecht über zehn Jahre (120 Monate und ein Tag ja, 120 Monate nein), außer bei MRG-Ausnahme; unbefristet nie nach Z 5. -/
theorem bestand_zehn_jahre_grenze :
    bestandUeberZehnJahre (pacht4ha (.befristet 120 1) false 100) = true ∧
    bestandUeberZehnJahre (pacht4ha (.befristet 120 0) false 100) = false ∧
    bestandUeberZehnJahre { pacht4ha (.befristet 120 1) false 100 with mrgAusnahme := true } = false ∧
    bestandUeberZehnJahre (pacht4ha .unbefristet false 100) = false := by decide

/-- § 12 Abs 2 lit b: Die Scheidungsausnahme gilt nur bei Baugrundstücken; bei landwirtschaftlichen Grundstücken ist sie nicht erfüllt (`offen`). -/
theorem scheidung_nur_bei_baugrundstuecken :
    ausnahme12 .bebautesBaugrundstueck (.scheidung true true) = .ja ∧
    ausnahme12 .landwirtschaftlich (.scheidung true true) = .offen := by decide

/-- **Ausgewiesen (zu VwGH 27. 5. 2025, Ra 2024/11/0039; folgt aus der Bauart):** Erklärungs- und Genehmigungspflicht bestehen unabhängig voneinander und können zusammentreffen. Alle vier
    Möglichkeiten sind im Modell erreichbar (für einen Erwerb von Eigentum, ohne Ausnahmen): (1) beide: Drittstaatsangehöriger, unbebautes Baugrundstück; (2) nur Erklärung:
    Österreicher, unbebautes Baugrundstück; (3) nur Genehmigung: Drittstaatsangehöriger, bebautes Baugrundstück; (4) keine: Österreicher, bebautes Baugrundstück. -/
theorem pflichten_unabhaengig :
    let drittstaat := unterliegtAuslaenderrecht (.natuerlichePerson (.sonstige false .nein))
    let oesterreicher := unterliegtAuslaenderrecht (.natuerlichePerson .oesterreich)
    (erklaerung9Regel .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
      pflicht12Regel drittstaat .unbebautesBaugrundstueck .eigentum .keine = .ja) ∧
    (erklaerung9Regel .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
      pflicht12Regel oesterreicher .unbebautesBaugrundstueck .eigentum .keine = .nein) ∧
    (erklaerung9Regel .bebautesBaugrundstueck .eigentum .keine = .nein ∧
      pflicht12Regel drittstaat .bebautesBaugrundstueck .eigentum .keine = .ja) ∧
    (erklaerung9Regel .bebautesBaugrundstueck .eigentum .keine = .nein ∧
      pflicht12Regel oesterreicher .bebautesBaugrundstueck .eigentum .keine = .nein) := by decide

/-- § 12: Eine offene Gleichstellung (Wertung zu § 3 Abs 3) macht die Genehmigungspflicht offen; eine feststehende Ausnahme (gesetzlicher Erbe ohne Übereinkommen)
    macht sie trotzdem zu `nein` (feststehend schlägt offen). -/
theorem pflicht12_offen_und_ausnahme :
    pflicht12Regel .offen .bebautesBaugrundstueck .eigentum .keine = .offen ∧
    pflicht12Regel .offen .bebautesBaugrundstueck .eigentum (.gesetzlicherErbe true false) = .nein ∧
    pflicht12Regel .nein .bebautesBaugrundstueck .eigentum .keine = .nein := by decide

/-- § 14a Abs 1 Satz 2: Wer in einer Vorbehaltsgemeinde ein bebautes Baugrundstück erwirbt (Eigentum, keine Ausnahme), braucht die Erklärung gegen den Freizeitwohnsitz,
    auch als Österreicher. -/
theorem bebaut_in_vorbehaltsgemeinde_erklaerung :
    erklaerung14aRegel true false .bebautesBaugrundstueck .eigentum .keine .keine .nein .keine = .ja := by decide

/-- **Ausgewiesen (entfaltet die Definition).** § 14a: Außerhalb von Vorbehaltsgemeinden besteht die Erklärungspflicht nie, und auch in einer Vorbehaltsgemeinde nicht, wenn eine Ausnahme nach Abs 2 greift (für jede
    Grundstücksart, jedes Recht, jede Ausnahme und jede Wertung des Ausländerstatus). -/
theorem ausserhalb_vorbehalt_nie (ausnahmeAbs2 : Bool) (art : Grundstuecksart) (r : Recht) (a4 : Ausnahme5) (a10 : Ausnahme10)
    (ausl : Wertung) (a12 : Ausnahme12) :
    erklaerung14aRegel false ausnahmeAbs2 art r a4 a10 ausl a12 = .nein ∧
    erklaerung14aRegel true true art r a4 a10 ausl a12 = .nein := by
  simp [erklaerung14aRegel]

/-- § 14a Abs 1 lit a bis c: Erwirbt ein Österreicher in einer Vorbehaltsgemeinde landwirtschaftliches Eigentum, braucht er die Erklärung (lit a); ist die
    Genehmigungspflicht durch eine Ausnahme (gesetzlicher Erbe) weggefallen, nicht. -/
theorem lit_a_beispiel :
    erklaerung14aRegel true false .landwirtschaftlich .eigentum .keine .keine .nein .keine = .ja ∧
    erklaerung14aRegel true false .landwirtschaftlich .eigentum (.gesetzlicherErbe true false) .keine .nein .keine = .nein := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Stichtag): Vor dem 2. Juli 2024 gibt es keine Antwort; § 36 Abs 1 bis 28. 2. 2025 40 000, ab 1. 3. 2025 80 000 Euro. -/
theorem beispiel_stichtag_pflichten :
    pflicht4 ⟨2024, 7, 1⟩ .landwirtschaftlich .eigentum .keine = .offen ∧ pflicht4 ⟨2024, 7, 2⟩ .landwirtschaftlich .eigentum .keine = .ja ∧
    erklaerungspflicht9 ⟨2024, 7, 1⟩ .unbebautesBaugrundstueck .eigentum .keine = .offen ∧
    erklaerungspflicht9 ⟨2024, 7, 2⟩ .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    pflicht12 ⟨2024, 7, 1⟩ .nein .bebautesBaugrundstueck .eigentum .keine = .offen ∧
    pflicht12 ⟨2024, 7, 2⟩ .nein .bebautesBaugrundstueck .eigentum .keine = .nein ∧
    erklaerung14a ⟨2024, 7, 1⟩ true false .bebautesBaugrundstueck .eigentum .keine .keine .nein .keine = .offen ∧
    erklaerung14a ⟨2024, 7, 2⟩ true false .bebautesBaugrundstueck .eigentum .keine .keine .nein .keine = .ja ∧
    hoechststrafeEuro ⟨2024, 7, 1⟩ = none ∧ hoechststrafeEuro ⟨2025, 2, 28⟩ = some 40000 ∧
    hoechststrafeEuro ⟨2025, 3, 1⟩ = some 80000 := by decide

/-- Ein Beispiel für jede Art von Ausgang der Entscheidungsfunktionen (Nicht-Leerheit): `pflicht4Regel` `ja`, `nein`, `offen`; `erklaerung14aRegel` `ja`, `nein`, `offen`. -/
theorem ausgaenge_erreichbar_tgvg_pflichten :
    pflicht4Regel .landwirtschaftlich .eigentum .keine = .ja ∧ pflicht4Regel .landwirtschaftlich .eigentum (.fonds true) = .nein ∧
    pflicht4Regel .landwirtschaftlich .nichtModelliert .keine = .offen ∧
    erklaerung14aRegel true false .unbebautesBaugrundstueck .eigentum .keine .keine .nein .keine = .ja ∧
    erklaerung14aRegel false false .unbebautesBaugrundstueck .eigentum .keine .keine .nein .keine = .nein ∧
    erklaerung14aRegel true false .unbebautesBaugrundstueck .nichtModelliert .keine .keine .nein .keine = .offen := by decide

/-! ## Grenzfälle -/

/-- § 14a Abs 1 Satz 2 knüpft an die Rechte des § 9 an, nicht an die des § 12: eine Überlassung zu anderer Nutzung zählt nicht. -/
example : erklaerung14aRegel true false .bebautesBaugrundstueck (.ueberlassungAndereNutzung .ja) .keine .keine .nein .keine = .nein := by
  decide

end AustrianLawLean.TGVG.Pflichten
