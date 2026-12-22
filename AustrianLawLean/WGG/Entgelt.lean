import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.EvbPflicht

/-!
# Entgelt der gemeinnützigen Bauvereinigung (§§ 13, 14, 14d WGG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Wohnungsgemeinnützigkeitsgesetz (WGG,
Gesetzesnummer `10011509`): § 13 (`NOR40268883`), § 14 (`NOR40268884`), § 14d (`NOR40268885`). Eine
künftige Fassung ist im RIS nicht verzeichnet (abgefragt mit `--datum 2028-06-01` für § 14d).

Zitate:
* **§ 13 Abs 1 WGG:** „Gemeinnützige Bauvereinigungen haben für die Überlassung des Gebrauchs einer
  Wohnung oder eines Geschäftsraumes aus dem Titel eines Miet- oder sonstigen Nutzungsvertrages, […]
  ein angemessenes Entgelt (Preis) zu vereinbaren, das nicht höher, aber auch nicht niedriger angesetzt
  werden darf, als es zur Deckung der Aufwendungen für die Bewirtschaftung ihrer Baulichkeiten und unter
  Berücksichtigung eines im Sinne der Grundsätze des § 23 gerechtfertigten Betrages zur Deckung der
  Kosten der Wirtschaftsführung der Bauvereinigung sowie nach den Grundsätzen einer ordnungsmäßigen
  Wirtschaftsführung zur Bildung von Rücklagen erforderlich ist.“
* **§ 13 Abs 4a Satz 1 WGG:** „Das nach Abs. 4 höchstzulässige Entgelt für Wohnungen vermindert sich im
  Fall eines befristeten Miet- oder sonstigen Nutzungsvertrages um 25 v.H.“
* **§ 13 Abs 4b WGG:** „Vereinbarungen über ein Entgelt gemäß Abs. 4 oder 4a sind insoweit unwirksam,
  als das vereinbarte Entgelt den nach Abs. 4 bis 4a zulässigen Höchstbetrag überschreitet. Die
  Unwirksamkeit ist binnen drei Jahren gerichtlich (bei der Gemeinde, § 39 MRG) geltend zu machen. Bei
  befristeten Miet- oder sonstigen Nutzungsverhältnissen (§ 29 Abs. 1 Z 3 MRG) endet diese Frist
  frühestens sechs Monate nach Auflösung des Miet- oder sonstigen Nutzungsverhältnisses oder nach seiner
  Umwandlung in ein unbefristetes Miet- oder sonstiges Nutzungsverhältnis; die Verjährungsfrist beträgt
  in diesem Fall zehn Jahre.“
* **§ 14 Abs 1 WGG (Auszug):** „Bei der Berechnung des Entgelts dürfen angerechnet werden: 1. ein Betrag
  für die Absetzung für Abnützung, […]; 2. die auf Grund des Schuldscheines (der Schuldscheine)
  vorzunehmende angemessene Verzinsung der Fremdmittel einschließlich der Darlehen aus öffentlichen
  Mitteln, 3. die angemessene Verzinsung der Eigenmittel, wobei im Falle der Errichtung von Wohnungen,
  Eigenheimen, Heimen und Geschäftsräumen die Zinsen grundsätzlich 3,5 vH nicht übersteigen dürfen;
  dieser Hundertsatz erhöht sich in dem Ausmaß, in dem der um einen Prozentpunkt verminderte
  Periodenschnitt der Sekundärmarktrendite aller Bundesanleihen des jeweiligen vorangegangenen
  Kalenderjahres diesen Hundertsatz übersteigt, beträgt jedoch höchstens 5 vH; 4. im Falle der
  Einräumung eines Baurechtes der jeweils zu entrichtende Bauzins, […]; 5. ein Erhaltungs- und
  Verbesserungsbeitrag gemäß § 14d; 6. ein im Sinne der Grundsätze des § 23 gerechtfertigter Betrag zur
  Deckung der Verwaltungskosten; 7. ein Betrag zur Deckung der sonstigen Betriebskosten im Sinne des
  Mietrechtsgesetzes, […]; 8. Rücklagen im Ausmaß von höchstens 2 vH der Beträge aus Z 1 bis 5, und 9.
  die Umsatzsteuer gemäß dem Umsatzsteuergesetz 1994, […]“
* **§ 14 Abs 7a Satz 1 WGG:** „Nach vollständiger Tilgung der Fremd- und Eigenmittel gem. Abs. 7 Z 1 bis
  2a darf die Summe der sich aus Abs. 7 in Verbindung mit Abs. 1 Z 1 bis 3 ergebenden Entgeltsbestandteile
  je Quadratmeter der Nutzfläche und Monat nicht höher sein als 1,75 Euro.“
* **§ 14 Abs 7a letzter Satz WGG:** „Die angemessene Verzinsung von Eigenmitteln der Bauvereinigung, die
  zur Finanzierung von Grundstückskosten verwendet wurden, kann zusätzlich verrechnet werden.“
* **§ 14d Abs 2 Satz 1 bis 3 WGG:** „Der Erhaltungs- und Verbesserungsbeitrag darf je Quadratmeter der
  Nutzfläche und Monat, sofern das Erstbezugsdatum fünf Jahre oder weniger zurückliegt, den
  Ausgangsbetrag von 0,50 Euro nicht übersteigen. Ab dem sechsten Jahr und für jedes weitere Jahr des
  Zurückliegens des Erstbezugsdatums erhöht sich dieser Betrag um 12 vH pro Jahr, jeweils gerechnet vom
  Ausgangsbetrag. Der Erhaltungs- und Verbesserungsbeitrag darf jedoch je Quadratmeter der Nutzfläche und
  Monat zwei Euro nicht übersteigen.“
* **§ 14d Abs 4 Satz 1 WGG:** „Verwendet die Bauvereinigung die von den Mietern oder sonstigen
  Nutzungsberechtigten entrichteten Erhaltungs- und Verbesserungsbeiträge nicht innerhalb einer Frist
  von zwanzig Kalenderjahren zur Finanzierung einer Erhaltungs- oder Verbesserungsarbeit, so hat die
  Bauvereinigung unverzüglich die von den Mietern oder sonstigen Nutzungsberechtigten entrichteten
  Erhaltungs- und Verbesserungsbeiträge zuzüglich der gesetzlichen Verzinsung (§ 1000 ABGB)
  zurückzuerstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Beträge und Valorisierung

Die Beträge 0,50 Euro, 2 Euro (§ 14d Abs 2) und 1,75 Euro (§ 14 Abs 7a) stehen so im Gesetzestext. Das
Gesetz wertsichert sie seit 1. April 2018 jedes zweite Jahr (am 1. April 2024 und 2026 mit Deckel von fünf
Prozent), erstmals am 1. April 2027 und dann jährlich nach dem Verbraucherpreisindex 2010 (§ 14d Abs 2
Satz 4 bis 8, § 14 Abs 7a Satz 2 bis 8). Die Werte veröffentlicht der Revisionsverband: § 19a der
Entgeltrichtlinienverordnung 1994 (BGBl. Nr. 924/1994, `NOR40194232`; § 14d Abs 3 WGG ermächtigt den Bundesminister zu
Richtlinien für diese Veröffentlichung) bestimmt: „Nach Befassung des Bundesministeriums für Wissenschaft, Forschung und Wirtschaft hat der
Revisionsverband die sich aufgrund folgender Rechtsgrundlagen ändernden Sätze und Beträge
(wohnwirtschaftlichen Werte) zu veröffentlichen: 1. §§ 13 Abs. 6 und 39 Abs. 18 WGG („Entgelte bei
Wiedervermietung“) sowie § 14 Abs. 7a WGG („Grundentgelt“), […] 3. § 14d Abs. 2 WGG (Erhaltungs- und
Verbesserungsbeitrag), 4. § 15c WGG (Einmalbetrag) […]“. Eine Kundmachung im Bundesgesetzblatt gibt es
dafür nicht. Die Veröffentlichung „Wohnwirtschaftliche Werte des Revisionsverbandes laut § 19a
Entgeltrichtlinienverordnung, Stand: 1.4.2026“ des Österreichischen Verbands gemeinnütziger Bauvereinigungen
(Revisionsverband, https://www.gbv.at/Extras/Wohnwirtschaftliche_Werte, abgerufen am 5. Dezember 2026, ein
Dokument mit den Beträgen und ein zweites mit ausführlichen Tabellen) nennt für 1. April 2026 bis
31. März 2027: Erhaltungs- und Verbesserungsbeitrag im 1. bis 5. Jahr 0,61 Euro, im 6. Jahr 0,68 Euro, ab dem
30. Jahr 2,41 Euro je m² und Monat; Grundentgelt nach § 14 Abs 7a 2,12 Euro je m² und Monat (zuzüglich
Erhaltungs- und Verbesserungsbeitrag und Eigenmittelverzinsung für Grundkosten); Finanzierungsbeitrag
nach § 15c 95,17 Euro je m². Das Modell hat dafür `EvbGrenzen.stand2026`, `evbTabelle2026`,
`deckelAuslaufCent2026` und `WGG.Eigentum.schwelleEinmalbetragCent2026`. **Diese Veröffentlichung ist
keine Rechtsnorm und bindet kein Gericht**; sie ist der in der Verordnung vorgesehene Weg, und ihre
Beträge stimmen mit der Rechnung 2,33 Euro mal 1,036 gleich 2,41 Euro überein (1,036 nach der Angabe des
Verbands, nicht selbst nachgeprüft). Die
Vorgabewerte (`{}`, 175, 5000) bleiben die Nominalbeträge des Gesetzestextes. Die Beträge ändern sich am
1. April 2027 wieder.

## Materialien

* **ErläutRV 895 BlgNR XXV. GP** (WGG-Novelle 2015, https://www.parlament.gv.at/dokument/XXV/I/895/fname_488313.pdf),
  zu den ZZ 17 und 25 (§ 14d Abs 2 bis 5): „Für fünf Jahre ab Erstbezug wird ein Betrag von 0,5 €/m² (derzeit
  0,43 €/m²) festgelegt, welcher mit jedem Jahr um 0,06 €/m² steigt, sodass etwa im elften Jahr ab Erstbezug
  ein EVB von maximal 0,86 €/m² (derzeit 1,14 €/m²) erreicht wird.“ 0,50 plus sechsmal 0,06 sind 0,86: Im
  elften Jahr gelten sechs Zuschläge, im sechsten Jahr der erste (`evb_elftes_jahr`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "WGG §14"` und `"WGG §14d"` (Justiz). Nur was im Wortlaut steht:
* **OGH RS0118036** (`ECLI:AT:OGH0002:2003:RS0118036`): »Es geht nicht um irgendwelche "angemessene" im
  Sinn von ortsüblichenund branchenüblichen Zinsen, sondern um den Zinssatz vergleichbarer
  Zinssatzobergrenzen auf Grund förderungsrechtlicher Vorschriften der Länder.« (zu § 14 Abs 1 Z 2; hier
  nicht modelliert, die Angemessenheit der Fremdmittelzinsen ist Parameter).
* **OGH RS0133453** (`ECLI:AT:OGH0002:2021:RS0133453`): Die Bauvereinigung hat nicht verbrauchte Erhaltungs- und Verbesserungsbeiträge »unverzüglich zuzüglich der gesetzlichen Verzinsung (§ 1000 ABGB)
  zurückzuerstatten, wenn sie diese nicht innerhalb einer Frist von 20 Kalenderjahren ab deren
  Einhebung zur Finanzierung einer Erhaltungs- oder Verbesserungsarbeit verwendet hat oder verwendet.«
  (Übergangsfall des § 39 Abs 33 WGG; die Frist läuft je Einhebung.)
* Zu § 14 außerdem gelesen (Abfrage am 22. Dezember 2026, 86 Treffer, erste 10): **RS0118032**, **RS0118034**, **RS0125920**
  (Angemessenheit der Fremdmittelzinsen), **RS0105720** (Betrieb gemeinschaftlicher Anlagen umfasst die Betreuung), **RS0020422**
  (Finanzierungsbeiträge als Mietzinsvorauszahlung, `mitBeitraegenGemindert`), **RS0034039** (Verzicht des Vermieters wirkt nur
  zwischen den Parteien), **RS0134531** (kein Mieterrecht auf Unterlassung von Erhaltungsarbeiten), **RS0108535** (Bauaufsicht),
  **RS0133478** (TWFG, nicht übernommen).

## Befunde

* **Kostendeckung in beide Richtungen (`kostendeckung_angemessen_iff`):** Nach § 13 Abs 1 ist ein
  Entgelt nur dann angemessen, wenn es dem erforderlichen Betrag genau entspricht; zu niedrig ist
  ebenso unzulässig wie zu hoch. Das Modell hat dafür drei Ausgänge, `zuNiedrig` zählt nicht als
  „erlaubt“.
* **Der Erhaltungs- und Verbesserungsbeitrag steigt mit dem Alter, aber nie über den Höchstbetrag
  (`evbSatz_mono`, `evbSatz_le_hoechst`):** Der Ausgangsbetrag gilt im 1. bis 5. Jahr nach Erstbezug (bis
  zu vier vollendeten Jahren), der erste Zuschlag von 12 vH schon im 6. Jahr, also nach fünf vollendeten
  Jahren. Mit den Beträgen des Gesetzestextes (0,50 und 2 Euro) ist die Grenze nach 29 vollendeten Jahren,
  also im 30. Jahr, erreicht (`evb_gesetzestext_beispiele`). Das stützen der Wortlaut („fünf Jahre oder
  weniger zurückliegt“), die ErläutRV 895 BlgNR XXV. GP (im elften Jahr 0,86 Euro, `evb_elftes_jahr`) und
  die Tabelle des Revisionsverbands.
* **Beträge für 1. April 2026 bis 31. März 2027 (`evb_tabelle_nah_an_formel`):** 0,61 Euro Ausgangsbetrag
  und 2,41 Euro Höchstbetrag (`evbTabelle2026`). Die Rechnung des Modells aus dem gerundeten
  Ausgangsbetrag weicht von der Tabelle des Verbands um höchstens zwei Cent ab; für „heute“ gilt die
  Tabelle (`evbSatzVerband2026`).
* **Eigenmittelzins zwischen 3,5 und 5 vH (`eigenzins_zwischen`, `eigenzins_mono`):** Der Hundertsatz
  steigt nur, wenn die um einen Prozentpunkt verminderte Sekundärmarktrendite über 3,5 vH liegt, und nie
  über 5 vH.
* **Rücklage höchstens 2 vH von Z 1 bis 5 (`ruecklage_zulaessig_iff`)** und **Auslaufdeckel nach
  vollständiger Tilgung (`auslauf_deckel_iff`):** Nach der Tilgung ist die Summe der Z 1 bis 3
  durch 1,75 Euro je Quadratmeter und Monat begrenzt (Grundstückszinsen zusätzlich).
* **Befristeter Vertrag: 25 vH weniger (`befristet_nie_mehr`),** außer nach Umwandlung mit ziffernmäßigem
  Ausweis (`befristet_nach_umwandlung`). Überschreitungen sind nur im Ausmaß der Überschreitung
  unwirksam (`unwirksam_iff`).

**Annahmen:** (1) Geld in Cent, Flächen in ganzen Quadratmetern (Bruchteile nicht modelliert).
(2) „Jahre seit Erstbezug“ sind vollendete Jahre; das „n-te Jahr“ des Gesetzes ist das Jahr nach `n - 1` vollendeten Jahren (§ 14d Abs 2, ErläutRV 895 BlgNR XXV. GP). Der Stichtag „genau fünf Jahre“ ohne einen weiteren Tag ist nicht eigens modelliert. (3) Ganzzahlige Division rundet ab; die Höchstbeträge
sind damit höchstens einen Cent zu niedrig. (4) § 13 Abs 4a und 4b gelten nur für Mietverträge nach dem 31. Dezember 2015
(Art 4 Abs 1q, siehe `WGG.AnwendungSchlussbestimmung`). (5) Die Verweise des § 20 auf das MRG stehen in `WGG.Mietrecht`. (6) Bei Baulichkeiten aus der Zeit vor dem WGG bleiben nach § 39 Abs 8 Z 4 entgeltsenkende frühere Berechnungen
unberührt und bei Baulichkeiten nach § 39 Abs 18 gelten für Z 1 und 3 die Werte nach der Schillingeröffnungsbilanz (Abs 18 Z 1): Die Beträge sind so eingegeben. Verwaltungsvereinigungen: die Hälfte der
Rücklage (§ 39 Abs 3 Satz 3, `ruecklageHoechst`).

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (`ruecklageHoechst`, `ruecklageZulaessig`, `evbRueckerstattungFaellig`, `evbTabelle2026`, `EvbGrenzen.stand2026`): 96 gültig, 94 getötet, 2 überlebt (gleichwertig: ein anderer Tag im selben Jahr ändert den Vergleich mit dem 31. Dezember 1993 nicht).

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 3 gültig, 3 getötet.

## Nicht modelliert

* In anderen Modulen: Herstellungs- und Grundkosten (§ 13 Abs 2, 3, 7, 8: `WGG.Herstellungskosten`), Wertsicherung der Beträge
  (`WGG.Wertsicherung`), Wiedervermietung (§ 13 Abs 4 bis 6: `WGG.Wiedervermietung`), Erhöhung des Beitrags (§ 14 Abs 2 bis 5:
  `WGG.EvbErhoehung`), Verwendung von Mehrerträgen (§ 14 Abs 5a bis 9: `WGG.Entgeltverwendung`), § 14d Abs 1, 1a, 3 bis 5
  (`WGG.EvbPflicht`), § 13 Abs 2a ff. und die Verteilung nach § 16 (`WGG.Nutzflaechenschluessel`).
* Die Angemessenheit der Fremdmittelzinsen (Z 2) und die Höhe des Verwaltungskostenbetrags (Z 6, § 23): Eingaben.

@nicht-modelliert p14/abs1/satz1: Verweis auf die Verteilungsbestimmungen des § 16 (siehe `WGG.Nutzflaechenschluessel`) und
Ausschluss des § 6 Abs 1 Z 5 KSchG; keine eigene prüfbare Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 14d WGG, OGH RS0118036, RS0133453 | `kostendeckung_angemessen_iff`, `evbSatz_mono`, `evbSatz_le_hoechst`, `evb_elftes_jahr`, `evb_tabelle_nah_an_formel`, `eigenzins_mono`, `auslauf_deckel_iff`, `unwirksam_iff`, `entgeltgrundlagen_beispiele`

namespace AustrianLawLean.WGG.Entgelt

/-! ## § 13 Abs 1: Kostendeckungsprinzip -/

/-- Ergebnis der Prüfung eines vereinbarten Entgelts gegen den erforderlichen Betrag. -/
inductive Kostendeckung where
  /-- Höher als erforderlich: nach § 13 Abs 1 unzulässig. -/
  | zuHoch
  /-- Genau der erforderliche Betrag. -/
  | angemessen
  /-- Niedriger als erforderlich: nach § 13 Abs 1 ebenfalls unzulässig („nicht niedriger“). -/
  | zuNiedrig
  deriving DecidableEq, Repr

/-- § 13 Abs 1: Das Entgelt darf „nicht höher, aber auch nicht niedriger“ sein als der erforderliche
    Betrag. `erforderlich` (Bewirtschaftung, Verwaltung, Rücklagen) ist Parameter.

    @key p13/abs1 -/
def pruefeKostendeckung (entgelt erforderlich : Nat) : Kostendeckung :=
  if erforderlich < entgelt then .zuHoch
  else if entgelt < erforderlich then .zuNiedrig
  else .angemessen

/-- § 13 Abs 1: angemessen genau dann, wenn Entgelt und erforderlicher Betrag gleich sind. -/
theorem kostendeckung_angemessen_iff (e r : Nat) :
    pruefeKostendeckung e r = .angemessen ↔ e = r := by
  unfold pruefeKostendeckung
  by_cases h1 : r < e <;> by_cases h2 : e < r <;> simp [h1, h2] <;> omega

/-! ## § 14 Abs 1: Bestandteile des Entgelts -/

/-- Die Bestandteile des Entgelts nach § 14 Abs 1 Z 1 bis 8, in Cent je Monat (ohne Umsatzsteuer,
    Z 9).

    Annahmen zu § 39 bei Baulichkeiten aus der Zeit vor dem WGG: Zulässige Berechnungen nach dem früheren Gemeinnützigkeitsrecht, die
    das Entgelt gesenkt haben, bleiben unberührt (Abs 8 Z 4; die Beträge sind schon so gerechnet). Bei Baulichkeiten nach Abs 18
    (Schillingeröffnungsbilanz, Zinsstopp) sind den Beträgen nach Z 1 und 3 die nach jener Bilanz anzusetzenden Werte zugrunde
    gelegt (Abs 18 Z 1).

    @key p14/abs1/satz4 p14/abs1/z2 p14/abs1/z4 p14/abs1/z5 p14/abs1/z6 p14/abs1/z7 -/
structure Bestandteile where
  /-- Z 1: Absetzung für Abnützung oder Tilgung. -/
  abnuetzung : Nat := 0
  /-- Z 2: Verzinsung der Fremdmittel. -/
  fremdzins : Nat := 0
  /-- Z 3: Verzinsung der Eigenmittel. -/
  eigenzins : Nat := 0
  /-- Z 4: Bauzins. -/
  bauzins : Nat := 0
  /-- Z 5: Erhaltungs- und Verbesserungsbeitrag. -/
  evb : Nat := 0
  /-- Z 6: Verwaltungskosten. -/
  verwaltung : Nat := 0
  /-- Z 7: sonstige Betriebskosten, Abgaben. -/
  betriebskosten : Nat := 0
  /-- Z 8: Rücklagen. -/
  ruecklage : Nat := 0
  deriving DecidableEq, Repr

/-- Summe der Z 1 bis 5 (Bemessungsgrundlage der Rücklage nach Z 8). -/
def Bestandteile.summeZ1bis5 (b : Bestandteile) : Nat :=
  b.abnuetzung + b.fremdzins + b.eigenzins + b.bauzins + b.evb

/-- Summe der Z 1 bis 3 (Gegenstand des Deckels nach § 14 Abs 7a). -/
def Bestandteile.summeZ1bis3 (b : Bestandteile) : Nat :=
  b.abnuetzung + b.fremdzins + b.eigenzins

/-- § 14 Abs 1 Z 8: Höchstbetrag der Rücklagen, 2 vH der Beträge aus Z 1 bis 5. Gemeinnützige Verwaltungsvereinigungen
    (§ 39 Abs 3) dürfen höchstens die Hälfte dieses Höchstausmaßes verrechnen (§ 39 Abs 3 Satz 3; abgerundet).

    Bei Baulichkeiten nach § 39 Abs 8 ist Z 8 nicht anwendbar (`abs1Z1Z2Z8Anwendbar`).

    @key p14/abs1/z8 p39/abs3/satz3 -/
def ruecklageHoechst (b : Bestandteile) (verwaltungsvereinigung : Bool) : Nat :=
  if verwaltungsvereinigung then b.summeZ1bis5 * 2 / 100 / 2 else b.summeZ1bis5 * 2 / 100

/-- § 14 Abs 1 Z 8 mit § 39 Abs 3 Satz 3: Ist die Rücklage im Rahmen des Höchstbetrags? -/
def ruecklageZulaessig (b : Bestandteile) (verwaltungsvereinigung : Bool) : Bool :=
  b.ruecklage ≤ ruecklageHoechst b verwaltungsvereinigung

theorem ruecklage_zulaessig_iff (b : Bestandteile) :
    ruecklageZulaessig b false = true ↔ b.ruecklage ≤ b.summeZ1bis5 * 2 / 100 := by
  unfold ruecklageZulaessig ruecklageHoechst
  exact decide_eq_true_iff

/-- Die Verwaltungsvereinigung darf nie mehr als die Hälfte verrechnen. -/
theorem verwaltungsvereinigung_haelfte (b : Bestandteile) : 2 * ruecklageHoechst b true ≤ ruecklageHoechst b false := by
  simp only [ruecklageHoechst, ite_true, Bool.false_eq_true, ite_false]; omega

/-- § 14 Abs 1 Z 9: Entgelt samt Umsatzsteuer (`ustProzent` ist Parameter, ganzzahlig abgerundet).

    Die Entlastung der verrechneten Aufwendungen um die Vorsteuer ist in den Eingabebeträgen vorausgesetzt.

    @key p14/abs1/z9 -/
def Bestandteile.gesamt (b : Bestandteile) (ustProzent : Nat) : Nat :=
  let netto := b.summeZ1bis5 + b.verwaltung + b.betriebskosten + b.ruecklage
  netto + netto * ustProzent / 100

/-- Die Umsatzsteuer macht das Entgelt nie niedriger. -/
theorem gesamt_ge_netto (b : Bestandteile) (u : Nat) :
    b.summeZ1bis5 + b.verwaltung + b.betriebskosten + b.ruecklage ≤ b.gesamt u := by
  unfold Bestandteile.gesamt
  simp

/-! ## § 14 Abs 1 Z 3: Höchstsatz der Eigenmittelverzinsung -/

/-- § 14 Abs 1 Z 3: Höchstsatz der Eigenmittelverzinsung in Hundertstel Prozent (350 = 3,5 vH). Der
    Parameter ist der Periodenschnitt der Sekundärmarktrendite aller Bundesanleihen des vorangegangenen
    Kalenderjahres, ebenfalls in Hundertstel Prozent. Der Hundertsatz „erhöht sich in dem Ausmaß, in dem
    der um einen Prozentpunkt verminderte Periodenschnitt“ ihn übersteigt, höchstens auf 500.

    @key p14/abs1/z3 -/
def eigenzinsHoechstBp (rendite : Nat) : Nat :=
  min 500 (max 350 (rendite - 100))

theorem eigenzins_zwischen (r : Nat) :
    350 ≤ eigenzinsHoechstBp r ∧ eigenzinsHoechstBp r ≤ 500 := by
  unfold eigenzinsHoechstBp; omega

theorem eigenzins_mono {r s : Nat} (h : r ≤ s) :
    eigenzinsHoechstBp r ≤ eigenzinsHoechstBp s := by
  unfold eigenzinsHoechstBp; omega

/-- Höchstzins für Eigenmittel (in Cent, ganzes Jahr) bei Errichtung von Wohnungen. -/
def eigenzinsHoechstJahr (eigenmittelCent rendite : Nat) : Nat :=
  eigenmittelCent * eigenzinsHoechstBp rendite / 10000

/-! ## § 14d Abs 2: Erhaltungs- und Verbesserungsbeitrag -/

/-- Die Beträge des § 14d Abs 2 in Cent je Quadratmeter Nutzfläche und Monat. Vorgabewert: der
    Gesetzestext (0,50 und 2 Euro), **ohne** Valorisierung (siehe Dateikopf). -/
structure EvbGrenzen where
  /-- Ausgangsbetrag (Satz 1). -/
  ausgangCent : Nat := 50
  /-- Höchstbetrag (Satz 3). -/
  hoechstCent : Nat := 200
  deriving DecidableEq, Repr

/-- § 14d Abs 2: Höchstsatz des Erhaltungs- und Verbesserungsbeitrags in Cent je Quadratmeter und
    Monat, `jahre` = vollendete Jahre seit dem Erstbezug. Satz 1: Im 1. bis 5. Jahr (bis zu vier
    vollendeten Jahren) der Ausgangsbetrag. Satz 2: „Ab dem sechsten Jahr und für jedes weitere Jahr“ 12 vH
    des Ausgangsbetrags mehr; das 6. Jahr beginnt nach fünf vollendeten Jahren, im `n`-ten Jahr gelten
    `n - 5` Zuschläge, also `jahre - 4`. Satz 3: höchstens der Höchstbetrag.

    @key p14d/abs2/satz1 p14d/abs2/satz2 p14d/abs2/satz3 -/
def evbSatz (g : EvbGrenzen) (jahre : Nat) : Nat :=
  min g.hoechstCent (g.ausgangCent * (100 + 12 * (jahre - 4)) / 100)

/-- Im 1. bis 5. Jahr nach Erstbezug (bis zu vier vollendeten Jahren) gilt der Ausgangsbetrag (Satz 1),
    soweit er den Höchstbetrag nicht übersteigt. -/
theorem evbSatz_erste_fuenf_jahre (g : EvbGrenzen) {j : Nat} (h : j ≤ 4) :
    evbSatz g j = min g.hoechstCent g.ausgangCent := by
  unfold evbSatz
  have : j - 4 = 0 := by omega
  simp [this]

/-- Die Beträge des § 14d Abs 2 und der Verordnung nach § 19a ERVO ab 1. April 2026 (bis 31. März 2027) in
    Cent je Quadratmeter und Monat: Ausgangsbetrag 0,61 Euro, Höchstbetrag 2,41 Euro (Veröffentlichung des
    Revisionsverbands, siehe Dateikopf; keine Rechtsnorm). -/
def EvbGrenzen.stand2026 : EvbGrenzen := { ausgangCent := 61, hoechstCent := 241 }

/-- Die Tabelle des Revisionsverbands „Erhaltungs- und Verbesserungsbeitrag nach WGG § 14d“, Stand
    1. April 2026, Spalte „EVB von 1.4.2026 bis 31.3.2027“: Cent je Quadratmeter und Monat für das 1. bis
    30. Jahr nach Erstbezug (ab dem 30. Jahr 2,41 Euro). -/
def evbTabelle2026 : List Nat :=
  [61, 61, 61, 61, 61, 68, 75, 83, 90, 97, 104, 111, 119, 126, 133, 140, 148, 155, 162, 169, 176, 184,
   191, 198, 205, 212, 220, 227, 234, 241]

/-- Höchstsatz nach der Tabelle des Verbands für 1. April 2026 bis 31. März 2027; `jahre` = vollendete
    Jahre seit Erstbezug (das `jahre + 1`-te Jahr der Tabelle, ab dem 30. Jahr 241). -/
def evbSatzVerband2026 (jahre : Nat) : Nat := evbTabelle2026.getD (min jahre 29) 241

theorem evbSatz_le_hoechst (g : EvbGrenzen) (j : Nat) : evbSatz g j ≤ g.hoechstCent := by
  unfold evbSatz; omega

/-- Mit dem Alter nimmt der Höchstsatz nie ab. -/
theorem evbSatz_mono (g : EvbGrenzen) {j k : Nat} (h : j ≤ k) : evbSatz g j ≤ evbSatz g k := by
  unfold evbSatz
  have : g.ausgangCent * (100 + 12 * (j - 4)) / 100 ≤ g.ausgangCent * (100 + 12 * (k - 4)) / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  omega

/-- Höchstbetrag des Erhaltungs- und Verbesserungsbeitrags für eine Wohnung in Cent je Monat
    (`flaecheM2` ganze Quadratmeter Nutzfläche). -/
def evbMonat (g : EvbGrenzen) (jahre flaecheM2 : Nat) : Nat := evbSatz g jahre * flaecheM2

/-- Der Beitrag ist zulässig, wenn er den Höchstbetrag nicht übersteigt. -/
def evbZulaessig (g : EvbGrenzen) (jahre flaecheM2 verlangt : Nat) : Bool :=
  verlangt ≤ evbMonat g jahre flaecheM2

/-- § 14d Abs 4 und RS0133453: Fristablauf nach 20 Kalenderjahren ab der Einhebung. Modellannahme: das
    Einhebungsjahr zählt als erstes Jahr, die Rückerstattung ist ab `einhebung + 20` fällig, wenn der
    Betrag bis dahin nicht verwendet wurde. Nicht rückzahlbare Beträge nach § 39 Abs 19 (vor 1994 eingehobene und nach den Sätzen 2
    und 3 fortgeschriebene, `wieDezember1993`; die Lesart steht bei `EvbPflicht.rueckzahlbar39Abs19`) werden nie fällig; das rechnet
    dieselbe Funktion (das Jahr zählt mit seinem 31. Dezember).

    @key p14d/abs4/satz1 -/
def evbRueckerstattungFaellig (einhebungsjahr heute : Nat) (verwendet wieDezember1993 : Bool) : Bool :=
  !verwendet && decide (EvbPflicht.rueckzahlbar39Abs19 ⟨einhebungsjahr, 12, 31⟩ wieDezember1993 ≠ .nein) &&
    decide (einhebungsjahr + 20 ≤ heute)

/-! ## § 14 Abs 7a: Deckel nach vollständiger Tilgung (Auslaufannuität) -/

/-- § 14 Abs 7a: Der Deckel in Cent je Quadratmeter und Monat. Vorgabewert: 1,75 Euro, **ohne**
    Valorisierung (siehe Dateikopf). -/
def deckelAuslaufCent : Nat := 175

/-- § 14 Abs 7a: Der Deckel ab 1. April 2026 (bis 31. März 2027): 2,12 Euro je Quadratmeter und Monat
    (Veröffentlichung des Revisionsverbands nach § 19a ERVO, siehe Dateikopf; Grundentgelt „zuzüglich EVB
    und Eigenmittelverzinsung Grundkosten“; keine Rechtsnorm). -/
def deckelAuslaufCent2026 : Nat := 212

/-- § 14 Abs 7a: Nach vollständiger Tilgung darf die Summe der Z 1 bis 3 den Deckel je Quadratmeter und
    Monat nicht übersteigen. Die Verzinsung von Eigenmitteln für Grundstückskosten ist nicht
    eingerechnet (Satz 9: „kann zusätzlich verrechnet werden“). Vor der vollständigen Tilgung gilt
    Abs 7a nicht (`none`: der Deckel ist dann weder eingehalten noch verletzt, das Entgelt richtet sich
    nach den übrigen Regeln).

    @key p14/abs7a/satz1 p14/abs7a/satz9 -/
def auslaufDeckelEingehalten (deckelCent : Nat) (ausfinanziert : Bool) (flaecheM2 : Nat)
    (b : Bestandteile) : Option Bool :=
  if ausfinanziert then some (decide (b.summeZ1bis3 ≤ deckelCent * flaecheM2)) else none

theorem auslauf_deckel_iff (d : Nat) (f : Nat) (b : Bestandteile) :
    auslaufDeckelEingehalten d true f b = some true ↔ b.summeZ1bis3 ≤ d * f := by
  simp [auslaufDeckelEingehalten]

/-! ## § 13 Abs 4a und 4b: Befristung und Unwirksamkeit -/

/-- § 13 Abs 4a: Höchstzulässiges Entgelt (Cent) nach Abs 4 bei befristetem Vertrag: 25 vH weniger.
    Nach Umwandlung in einen unbefristeten Vertrag gilt die Verminderung nicht mehr, sofern sie im
    Vertrag ziffernmäßig ausgewiesen wurde (Satz 2).

    Annahme: Mietvertrag nach dem 31. Dezember 2015 geschlossen (Art 4 Abs 1q); für ältere Verträge gilt die Neuregelung nicht,
    den Vertragstag prüft `WGG.AnwendungSchlussbestimmung.befristeterHoechstbetrag1q`.

    @key p13/abs4a -/
def hoechstNachBefristung (abs4 : Nat) (befristet umgewandelt ausgewiesen : Bool) : Nat :=
  if befristet && !(umgewandelt && ausgewiesen) then abs4 * 75 / 100 else abs4

theorem befristet_nie_mehr (h : Nat) (b u a : Bool) : hoechstNachBefristung h b u a ≤ h := by
  unfold hoechstNachBefristung; split <;> omega

theorem befristet_nach_umwandlung (h : Nat) :
    hoechstNachBefristung h true true true = h ∧ hoechstNachBefristung h true true false = h * 75 / 100 := by
  simp [hoechstNachBefristung]

/-- § 13 Abs 4b Satz 1: unwirksam ist die Vereinbarung nur insoweit, als sie den Höchstbetrag
    überschreitet.

    Annahme bei Anwendung auf § 13 Abs 4b: Mietvertrag nach dem 31. Dezember 2015 geschlossen (Art 4 Abs 1q); für ältere Verträge
    gilt die Neuregelung nicht, den Vertragstag prüft `WGG.AnwendungSchlussbestimmung.befristeterHoechstbetrag1q`.

    @key p13/abs4b/satz1 -/
def unwirksamerTeil (vereinbart hoechst : Nat) : Nat := vereinbart - hoechst

theorem unwirksam_iff (v h : Nat) : unwirksamerTeil v h = 0 ↔ v ≤ h := by
  unfold unwirksamerTeil; omega

/-- Der wirksam vereinbarte Teil ist nie höher als der Höchstbetrag. -/
theorem wirksamer_teil_le (v h : Nat) : v - unwirksamerTeil v h ≤ h := by
  unfold unwirksamerTeil; omega

/-- § 13 Abs 4b Satz 2 und 3: Dauer der Frist zur Geltendmachung in Monaten ab Fristbeginn (Beginn nicht
    modelliert). Befristet: mindestens bis sechs Monate nach Auflösung oder Umwandlung
    (`monateBisAufloesung`, vom selben Beginn gerechnet).

    Annahme bei Anwendung auf § 13 Abs 4b: Mietvertrag nach dem 31. Dezember 2015 geschlossen (Art 4 Abs 1q); für ältere Verträge
    gilt die Neuregelung nicht, den Vertragstag prüft `WGG.AnwendungSchlussbestimmung.befristeterHoechstbetrag1q`.

    @key p13/abs4b/satz2 p13/abs4b/satz3 -/
def geltendmachungMonate (befristet : Bool) (monateBisAufloesung : Nat) : Nat :=
  if befristet then max 36 (monateBisAufloesung + 6) else 36

/-- Verjährungsfrist in Monaten: bei befristeten Verhältnissen zehn Jahre, sonst nicht geregelt
    (`none`).

    Annahme bei Anwendung auf § 13 Abs 4b: Mietvertrag nach dem 31. Dezember 2015 geschlossen (Art 4 Abs 1q); für ältere Verträge
    gilt die Neuregelung nicht, den Vertragstag prüft `WGG.AnwendungSchlussbestimmung.befristeterHoechstbetrag1q`.

    @key p13/abs4b/satz3 -/
def verjaehrungMonate (befristet : Bool) : Option Nat :=
  if befristet then some 120 else none

theorem befristet_frist_nie_kuerzer (m : Nat) :
    36 ≤ geltendmachungMonate true m ∧ m + 6 ≤ geltendmachungMonate true m := by
  unfold geltendmachungMonate; simp; omega

/-! ## § 14 Abs 1 Sätze 2 und 3, Z 1, Abs 1a und § 39 Abs 8 Z 1 -/

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 14 Abs 1 Satz 2: Ändern sich die Berechnungsgrundlagen, ändert sich das Entgelt; die maßgeblichen Grundlagen sind bei der
    nächstfolgenden Vorschreibung schriftlich bekanntzugeben. Ohne Änderung sagt der Satz nichts.

    @key p14/abs1/satz2 -/
def bekanntgabePflichtErfuellt (grundlagenGeaendert schriftlich beiNaechsterVorschreibung : Bool) : Wertung :=
  if grundlagenGeaendert then Wertung.ofBool (schriftlich && beiNaechsterVorschreibung) else .offen

/-- § 14 Abs 1 Satz 3: Beiträge des Mieters zur Finanzierung sind betragsmindernd zu berücksichtigen (`anteilCent`: der auf den
    Zeitraum entfallende Teil, RS0020422).

    @key p14/abs1/satz3 -/
def mitBeitraegenGemindert (berechnetCent anteilCent : Nat) : Nat := berechnetCent - anteilCent

/-- § 14 Abs 1 Z 1: Weicht die Tilgung der Fremdmittel von der Absetzung für Abnützung ab, ist die Tilgung anzurechnen (`none`:
    keine Tilgung).

    @key p14/abs1/z1 -/
def ziffer1Betrag (abnuetzungCent : Nat) (tilgungCent : Option Nat) : Nat := tilgungCent.getD abnuetzungCent

/-- § 14 Abs 1a: Fixpreisgrundlage für Beiträge und die Beträge nach Z 1 bis 4 und 8 nur in den Fällen des § 15c lit a Z 1
    ausdrücklich erlaubt; sonst sagt der Absatz nichts.

    @key p14/abs1a -/
def fixpreisGrundlageZulaessig (fall15cLitaZ1 : Bool) : Wertung := if fall15cLitaZ1 then .ja else .offen

/-- § 39 Abs 8 Z 1: Auf Miet- und Nutzungsverträge über Wohnungen und Geschäftsräume in Baulichkeiten, die vor dem Inkrafttreten
    erstmalig bezogen oder benützungsbewilligt wurden, finden § 14 Abs 1 Z 1, 2 und 8 keine Anwendung. `altbau`: das Ergebnis von
    `WGG.UebergangAltbau.altbau`; ist es offen, bleibt auch die Anwendung offen.

    @key p39/abs8/z1 -/
def abs1Z1Z2Z8Anwendbar (mietOderNutzungsvertragWohnenOderGeschaeft : Bool) (altbau : Wertung) : Wertung :=
  if mietOderNutzungsvertragWohnenOderGeschaeft then Wertung.nicht altbau else .ja

theorem entgeltgrundlagen_beispiele :
    bekanntgabePflichtErfuellt true true true = .ja ∧ bekanntgabePflichtErfuellt true false true = .nein ∧
    bekanntgabePflichtErfuellt false false false = .offen ∧ mitBeitraegenGemindert 1000 300 = 700 ∧
    ziffer1Betrag 100 none = 100 ∧ ziffer1Betrag 100 (some 150) = 150 ∧ fixpreisGrundlageZulaessig true = .ja ∧
    fixpreisGrundlageZulaessig false = .offen ∧ abs1Z1Z2Z8Anwendbar true .ja = .nein ∧ abs1Z1Z2Z8Anwendbar true .nein = .ja ∧
    abs1Z1Z2Z8Anwendbar true .offen = .offen ∧ abs1Z1Z2Z8Anwendbar false .ja = .ja := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle drei Ausgänge der Kostendeckung werden erreicht. -/
example : pruefeKostendeckung 61000 60000 = .zuHoch ∧ pruefeKostendeckung 59000 60000 = .zuNiedrig ∧
    pruefeKostendeckung 60000 60000 = .angemessen := by decide

/-- Mit den Beträgen des Gesetzestextes (`jahre` = vollendete Jahre): bis vier vollendete Jahre (1. bis
    5. Jahr) 0,50 Euro, bei 5 vollendeten Jahren (6. Jahr) 0,56, bei 20 vollendeten Jahren 1,46, bei 29
    (30. Jahr) 2,00 (Höchstbetrag genau erreicht), danach bleibt es bei 2,00. -/
theorem evb_gesetzestext_beispiele :
    evbSatz {} 0 = 50 ∧ evbSatz {} 4 = 50 ∧ evbSatz {} 5 = 56 ∧ evbSatz {} 20 = 146 ∧
    evbSatz {} 29 = 200 ∧ evbSatz {} 30 = 200 ∧ evbSatz {} 60 = 200 := by decide

/-- ErläutRV 895 BlgNR XXV. GP: „im elften Jahr ab Erstbezug ein EVB von maximal 0,86 €/m²“, das sind nach
    zehn vollendeten Jahren 86 Cent. Das Haus, das vor 5 Jahren und 3 Monaten (5 vollendete Jahre) erstmals
    bezogen wurde, steht im 6. Jahr: 56 Cent statt des Ausgangsbetrags von 50 Cent. -/
theorem evb_elftes_jahr : evbSatz {} 10 = 86 ∧ evbSatz {} 5 = 56 := by decide

/-- 70 m², 17 vollendete Jahre (18. Jahr) nach Erstbezug: höchstens 128 Cent je m², also 89,60 Euro im
    Monat; 90 Euro sind mit den Nominalbeträgen zu viel. -/
example : evbMonat {} 17 70 = 8960 ∧ evbZulaessig {} 17 70 8960 = true ∧
    evbZulaessig {} 17 70 9000 = false := by decide

/-- Die Beträge ab 1. April 2026: Ausgangsbetrag 61 Cent im 1. bis 5. Jahr, 68 Cent im 6. Jahr, ab dem
    30. Jahr 241 Cent; im 18. Jahr (17 vollendete Jahre) 155 Cent laut Tabelle des Verbands. -/
example : evbSatzVerband2026 0 = 61 ∧ evbSatzVerband2026 4 = 61 ∧ evbSatzVerband2026 5 = 68 ∧
    evbSatzVerband2026 17 = 155 ∧ evbSatzVerband2026 29 = 241 ∧ evbSatzVerband2026 50 = 241 := by decide

/-- Abschrift-Kontrolle der Tabelle (keine Rechtsregel): die ersten fünf Werte sind 61, ab dem fünften Jahr steigt sie in Schritten
    von 7,210 Cent, kaufmännisch gerundet; die Veröffentlichung spricht seit 2024 von interpolierten Zwischenstufen. -/
theorem evb_tabelle_abschrift :
    evbTabelle2026.take 5 = [61, 61, 61, 61, 61] ∧
    evbTabelle2026.drop 4 = (List.range 26).map (fun k => (61000 + 7210 * k + 500) / 1000) := by decide

/-- Ausgangs- und Höchstbetrag des Jahres 2026 sind die erste und die letzte Zeile der Tabelle. -/
theorem stand2026_aus_tabelle :
    EvbGrenzen.stand2026 = ⟨evbTabelle2026.getD 0 0, evbTabelle2026.getD 29 0⟩ := by decide

/-- Die Rechnung des Modells aus dem gerundeten Ausgangsbetrag (61 und 241 Cent) weicht von der Tabelle des
    Verbands für die ersten 40 Jahre um höchstens zwei Cent ab; der Verband rechnet mit dem ungerundeten
    Ausgangsbetrag. -/
theorem evb_tabelle_nah_an_formel :
    (List.range 40).all (fun j =>
      decide (evbSatzVerband2026 j ≤ evbSatz EvbGrenzen.stand2026 j + 2 ∧
        evbSatz EvbGrenzen.stand2026 j ≤ evbSatzVerband2026 j + 2)) = true := by decide

/-- Eigenmittelzins: bei Rendite 2,0 vH und 4,5 vH bleibt es bei 3,5 vH, bei 5,2 vH sind es 4,2, bei 8,0 vH
    wären es 7,0, gedeckelt auf 5. -/
example : eigenzinsHoechstBp 200 = 350 ∧ eigenzinsHoechstBp 450 = 350 ∧ eigenzinsHoechstBp 520 = 420 ∧
    eigenzinsHoechstBp 800 = 500 := by decide

/-- Rücklage: Z 1 bis 5 gleich 100 Euro, Rücklage 2 Euro zulässig, 3 Euro nicht. -/
example : ruecklageZulaessig { abnuetzung := 6000, fremdzins := 2000, evb := 2000, ruecklage := 200 } false = true ∧
    ruecklageZulaessig { abnuetzung := 6000, fremdzins := 2000, evb := 2000, ruecklage := 300 } false = false ∧
    ruecklageZulaessig { abnuetzung := 6000, fremdzins := 2000, evb := 2000, ruecklage := 100 } true = true ∧
    ruecklageZulaessig { abnuetzung := 6000, fremdzins := 2000, evb := 2000, ruecklage := 101 } true = false := by
  decide

/-- Deckel nach Tilgung (Nominalbetrag): 70 m² × 1,75 Euro = 122,50 Euro; 120 Euro halten ihn ein, 130
    Euro nicht. Vor der Tilgung gilt er nicht (`none`). -/
example :
    auslaufDeckelEingehalten deckelAuslaufCent true 70 { abnuetzung := 12000 } = some true ∧
    auslaufDeckelEingehalten deckelAuslaufCent true 70 { abnuetzung := 13000 } = some false ∧
    auslaufDeckelEingehalten deckelAuslaufCent false 70 { abnuetzung := 13000 } = none := by decide

/-- Deckel ab 1. April 2026 (212 Cent je m²): bei 70 m² sind 148,40 Euro erlaubt, 140 Euro bleiben darunter,
    150 Euro darüber. -/
example : auslaufDeckelEingehalten deckelAuslaufCent2026 true 70 { abnuetzung := 14000 } = some true ∧
    auslaufDeckelEingehalten deckelAuslaufCent2026 true 70 { abnuetzung := 15000 } = some false := by decide

/-- Befristung: 25 vH weniger; nach Umwandlung mit ziffernmäßigem Ausweis wieder der volle Betrag. -/
example : hoechstNachBefristung 40000 true false false = 30000 ∧
    hoechstNachBefristung 40000 true true true = 40000 ∧
    hoechstNachBefristung 40000 false false false = 40000 := by decide

example : geltendmachungMonate false 0 = 36 ∧ geltendmachungMonate true 24 = 36 ∧
    geltendmachungMonate true 60 = 66 ∧ verjaehrungMonate true = some 120 := by decide

/-- Rückerstattung nicht verbrauchter Beiträge: eingehoben 2005, bis 2026 nicht verwendet: fällig; in
    Verwendung oder zu früh: nicht fällig. -/
example : evbRueckerstattungFaellig 2005 2026 false false = true ∧
    evbRueckerstattungFaellig 2005 2026 true false = false ∧
    evbRueckerstattungFaellig 2010 2026 false false = false := by decide

/-- Summen der Ziffern, Umsatzsteuer und Eigenmittelzins mit unterscheidbaren Werten. -/
theorem summen_beispiele :
    Bestandteile.summeZ1bis5 { abnuetzung := 10000, fremdzins := 2000, eigenzins := 300, bauzins := 40, evb := 5 } = 12345 ∧
    Bestandteile.summeZ1bis3 { abnuetzung := 10000, fremdzins := 2000, eigenzins := 300, bauzins := 40 } = 12300 ∧
    Bestandteile.gesamt { abnuetzung := 1000000 } 10 = 1100000 ∧ eigenzinsHoechstJahr 100000000 200 = 3500000 := by decide

/-- Grenzwerte: die Frist von zwanzig Jahren und die Deckel nach vollständiger Tilgung, beidseitig. -/
theorem entgelt_grenzwerte :
    evbRueckerstattungFaellig 2006 2026 false false = true ∧ evbRueckerstattungFaellig 2007 2026 false false = false ∧
    evbRueckerstattungFaellig 1993 2026 false false = false ∧ evbRueckerstattungFaellig 1994 2026 false false = true ∧
    evbRueckerstattungFaellig 1994 2026 false true = false ∧
    auslaufDeckelEingehalten deckelAuslaufCent true 100 { abnuetzung := 17500 } = some true ∧
    auslaufDeckelEingehalten deckelAuslaufCent true 100 { abnuetzung := 17501 } = some false ∧
    auslaufDeckelEingehalten deckelAuslaufCent2026 true 100 { abnuetzung := 21200 } = some true ∧
    auslaufDeckelEingehalten deckelAuslaufCent2026 true 100 { abnuetzung := 21201 } = some false := by decide

end AustrianLawLean.WGG.Entgelt
