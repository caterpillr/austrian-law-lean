import AustrianLawLean.EO.Existenzminimum

/-!
# Beitragsgrundlage, Höchstbeitragsgrundlage und Beiträge (§§ 44, 45, 49, 51, 108, 293 ASVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ASVG § 44 (`NOR40272322`), § 45
(`NOR12113450`), § 49 (`NOR40264389`), § 51 (`NOR40264337`), § 108 (`NOR40248131`), § 293
(`NOR40270820`); Verordnung BGBl. II Nr. 263/2025, Art. 1 § 1 (`NOR40272988`).

**Fassungen ab 1. Jänner 2027 (AP 106, Quelle A vom 7. Dezember 2026):** § 44 (`NOR40279631`), § 49
(`NOR40279632`), § 51 (`NOR40280816`), § 108 (`NOR40279633`), Schlussbestimmungen § 824 (`NOR40279637`)
und § 828 (`NOR40280818`). Die Zitate unten nennen die bis 31. Dezember 2026 geltende Fassung; was sich
ab 1. Jänner 2027 ändert, steht bei den Zitaten zu § 108 Abs 3 und § 51 Abs 7. Von § 44 und § 49 ändert
sich nichts, was das Modell verwendet (siehe `## Nicht modelliert`).

Zitate:
* **§ 44 Abs 1 ASVG:** „Grundlage für die Bemessung der allgemeinen Beiträge (allgemeine
  Beitragsgrundlage) ist für Pflichtversicherte, sofern im folgenden nichts anderes bestimmt wird, der
  im Beitragszeitraum gebührende auf Cent gerundete Arbeitsverdienst mit Ausnahme allfälliger
  Sonderzahlungen nach § 49 Abs. 2. Als Arbeitsverdienst in diesem Sinne gilt: 1. bei den
  pflichtversicherten Dienstnehmern und Lehrlingen das Entgelt im Sinne des § 49 Abs. 1, 3, 4 und 6;“
* **§ 45 Abs 1 ASVG:** „Die allgemeine Beitragsgrundlage, die im Durchschnitt des Beitragszeitraumes
  oder des Teiles des Beitragszeitraumes, in dem Beitragspflicht bestanden hat, auf den Kalendertag
  entfällt, darf die Höchstbeitragsgrundlage nicht überschreiten. Als Höchstbeitragsgrundlage gilt der
  gemäß § 108 Abs. 1 und 3 festgestellte Betrag. Umfaßt der Beitragszeitraum einen Kalendermonat und
  hat für den ganzen Kalendermonat Beitragspflicht bestanden, so ist bei der Anwendung der
  Höchstbeitragsgrundlage der Beitragszeitraum jedenfalls mit 30 Tagen anzusetzen.“
* **§ 45 Abs 2 Satz 1 ASVG:** „Übt der Pflichtversicherte gleichzeitig mehrere die Versicherungspflicht
  begründende Beschäftigungen aus, so ist bei der Bemessung der Beiträge in jedem einzelnen
  Beschäftigungsverhältnis die Höchstbeitragsgrundlage zu berücksichtigen.“
* **§ 49 Abs 1 ASVG:** „Unter Entgelt sind die Geld- und Sachbezüge zu verstehen, auf die der
  pflichtversicherte Dienstnehmer (Lehrling) aus dem Dienst(Lehr)verhältnis Anspruch hat oder die er
  darüber hinaus auf Grund des Dienst(Lehr)verhältnisses vom Dienstgeber oder von einem Dritten
  erhält.“
* **§ 49 Abs 2 ASVG:** „Sonderzahlungen, das sind Bezüge im Sinne des Abs. 1, die in größeren Zeiträumen
  als den Beitragszeiträumen gewährt werden, wie zum Beispiel ein 13. oder 14. Monatsbezug,
  Weihnachts- oder Urlaubsgeld, Gewinnanteile oder Bilanzgeld, sind als Entgelt nur nach Maßgabe der
  Bestimmungen des § 54 und der sonstigen Bestimmungen dieses Bundesgesetzes, in denen die
  Sonderzahlungen ausdrücklich erfaßt werden, zu berücksichtigen.“
* **§ 51 Abs 1 Z 2 und 3 ASVG:** „2. in der Unfallversicherung 1,1% der allgemeinen Beitragsgrundlage;
  3. in der Pensionsversicherung 22,8% der allgemeinen Beitragsgrundlage.“ Und Z 1 lit f: „für die
  übrigen Vollversicherten 7,65%“ (Krankenversicherung).
* **§ 51 Abs 3 ASVG:** „Unbeschadet des § 53 sind die Beiträge nach Abs. 1 – mit Ausnahme des Beitrages
  zur Unfallversicherung, der zur Gänze vom Dienstgeber zu zahlen ist – vom Versicherten und seinem
  Dienstgeber anteilig zu tragen, und zwar wie folgt: 1. In der Krankenversicherung a) […] c) der in
  Abs. 1 Z 1 lit. c, e und f genannten Personen beläuft sich der Beitragsteil des/der Versicherten auf
  3,87%, des Dienstgebers/der Dienstgeberin auf 3,78%, […] 2. in der Pensionsversicherung beläuft sich
  der Beitragsteil des (der) Versicherten auf 10,25%, des Dienstgebers auf 12,55% der allgemeinen
  Beitragsgrundlage.“
* **§ 108 Abs 3 Satz 1 und 3 ASVG:** „Im Jahr 2016 beläuft sich die Höchstbeitragsgrundlage für den
  Kalendertag auf 155 Euro (Anm. 2) , vervielfacht mit der Aufwertungszahl für das Jahr 2016 und
  zuzüglich von 3 Euro.“ Und: „Die Höchstbeitragsgrundlage ist auf den vollen Eurobetrag zu runden.“
  Die Anmerkung nennt: „gemäß BGBl. II Nr. 263/2025 für 2026: 231,00 €“.
* **Art. 1 § 1 Z 2 der Verordnung BGBl. II Nr. 263/2025:** „die tägliche Höchstbeitragsgrundlage auf
  Grund des § 108 Abs. 3 ASVG mit 231,00 €;“
* **§ 108 Abs 3 Satz 1 bis 4 ASVG ab 1. Jänner 2027 (`NOR40279633`):** „Im Jahr 2027 beläuft sich die
  Höchstbeitragsgrundlage für den Kalendertag auf 231 Euro, vervielfacht mit der Aufwertungszahl für
  das Jahr 2027 und zuzüglich von 5 Euro. Für das Kalenderjahr 2028 ergibt sich die
  Höchstbeitragsgrundlage aus der Vervielfachung der Höchstbeitragsbeitragsgrundlage im Jahr 2027 mit
  der Aufwertungszahl des Kalenderjahres 2028 und zuzüglich von 1,67 Euro. Für jedes weitere
  Folgekalenderjahr ergibt sich die Höchstbeitragsgrundlage aus der Vervielfachung der letztgültigen
  Höchstbeitragsgrundlage mit der Aufwertungszahl des jeweiligen Folgekalenderjahres. Die
  Höchstbeitragsgrundlage ist auf den vollen Eurobetrag zu runden.“ Der Satz „Für jedes Folgekalenderjahr
  ergibt sich die Höchstbeitragsgrundlage aus der Vervielfachung der letztgültigen Höchstbeitragsgrundlage
  mit der Aufwertungszahl des jeweiligen Folgekalenderjahres.“ der Fassung bis 31. Dezember 2026
  (`NOR40248131`) galt damit auch für 2027 und 2028; jetzt kommen 5 Euro (2027) und 1,67 Euro (2028) dazu.
* **§ 824 Abs 2 ASVG (`NOR40279637`):** „§ 32a Abs. 4, § 44 Abs. 1 Z 13 lit. b, § 49 Abs. 3 Z 31, § 108
  Abs. 3 und § 459f in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit
  1. Jänner 2027 in Kraft.“
* **§ 51 Abs 7 ASVG bis 31. Dezember 2026 (`NOR40264337`):** „Abweichend von Abs. 3 Z 2 ist für Personen,
  deren Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 261c, § 5 Abs. 4
  APG), für jeden für diese Erhöhung zu berücksichtigenden Monat die Hälfte des auf den Dienstgeber und
  die versicherte Person entfallenden Beitragsteiles aus Mitteln der Pensionsversicherung zu zahlen.“
* **§ 51 Abs 7 ASVG ab 1. Jänner 2027 (`NOR40280816`):** „Abweichend von Abs. 3 Z 2 ist für Personen, 1.
  deren Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 261c, § 5 Abs. 4
  APG), für jeden für diese Erhöhung zu berücksichtigenden Monat oder 2. die neben dem Bezug einer
  Pensionsleistung aus eigener Pensionsversicherung ab dem Monatsersten nach Erreichung des
  Regelpensionsalters eine die Pflichtversicherung nach diesem Bundesgesetz begründende Erwerbstätigkeit
  ausüben, der auf die versicherte Person entfallende Beitragsteil aus Mitteln der Pensionsversicherung
  zu zahlen.“
* **§ 828 Abs 1 ASVG (`NOR40280818`):** „§ 51 Abs. 7 und § 79c samt Überschrift in der Fassung des
  Bundesgesetzes BGBl. I Nr. 88/2026 treten mit 1. Jänner 2027 in Kraft.“
* **§ 293 Abs 1 lit a ASVG:** „Der Richtsatz beträgt unbeschadet des Abs. 2 a) für Pensionsberechtigte
  aus eigener Pensionsversicherung, aa) wenn sie mit dem Ehegatten/der Ehegattin oder dem/der
  eingetragenen Partner/in, der/die seinen/ihren rechtmäßigen Aufenthalt im Inland hat, im gemeinsamen
  Haushalt leben 1751,56 € (Anm. 1) , bb) wenn die Voraussetzungen nach sublit. aa nicht zutreffen
  1 110,26 € (Anm. 2) ,“ Die Anmerkungen nennen für 2026: „2 064,12 €“ (aa) und „1 308,39 €“ (bb).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "ASVG §49 Abs1" --gericht Vwgh` (656 Treffer, die ersten zehn gesehen):
VwGH 3. 7. 2026, Ra 2025/08/0048 (ECLI:AT:VWGH:2026:RA2025080048.L18), wörtlich: »Vom Entgeltbegriff
des § 49 ASVG erfasst werden alle Leistungen, auf die - im Gegenzug für die Arbeitsleistung - ein
Anspruch des Dienstnehmers besteht (Anspruchslohn) sowie auch ein allenfalls tatsächlich geleistetes
höheres Arbeitsentgelt«. Das Modell nimmt das Entgelt als Eingabewert; welche Bezüge dazugehören, ist
nicht modelliert.

## Befunde

* **Ab der Höchstbeitragsgrundlage kostet mehr Verdienst nichts mehr (`ueber_hoechstgrundlage_gleich`):**
  Die allgemeine Beitragsgrundlage eines vollen Monats ist höchstens das 30fache von 231 Euro, also
  6 930 Euro (2026); wer mehr verdient, zahlt aus dem Mehrverdienst keine laufenden Beiträge. Sie
  steigt nie, wenn das Entgelt sinkt (`beitragsgrundlage_monoton`).
* **Jede Beschäftigung hat ihre eigene Grenze (`zwei_jobs_je_einzeln`):** Bei zwei Beschäftigungen mit
  je 5 000 Euro ergibt sich eine Beitragsgrundlage von zusammen 10 000 Euro, über der Grenze eines
  einzelnen Monats von 6 930 Euro (§ 45 Abs 2 Satz 1). Dass die Beiträge später teilweise erstattet
  werden können, ist nicht modelliert.
* **Anteile ergeben das Ganze (`anteile_summe`):** 3,87 und 3,78 Prozent sind 7,65 Prozent
  (Krankenversicherung), 10,25 und 12,55 sind 22,8 Prozent (Pensionsversicherung). Auf Cent gerundet
  können die Teile zusammen einen Cent weniger als das Ganze ergeben (`rundung_anteile`,
  `anteile_nie_mehr_als_ganzes`); das Gesetz regelt die Rundung im zitierten Text nicht.
* **Sonderzahlungen zählen nicht zur laufenden Grundlage (`sonderzahlung_nicht_laufend`).**
* **Ab 2027 kommen zur aufgewerteten Höchstbeitragsgrundlage 5 Euro dazu (`hbg2027_ist_alt_plus_5`):** Nach
  § 108 Abs 3 ASVG in der Fassung ab 1. Jänner 2027 ist die Höchstbeitragsgrundlage 2027 das 231fache
  (Euro) der Aufwertungszahl 2027, plus 5 Euro, auf volle Euro gerundet; ohne die Novelle wäre es 231 Euro
  mal Aufwertungszahl gewesen. Der Zuschlag hebt die Grenze bei jeder Aufwertungszahl um genau 5 Euro
  (`hbg2027_ist_alt_plus_5`); bei einer Aufwertungszahl von mindestens 1,000 liegt sie nie unter 236 Euro
  (`hbg2027_mindestens_236`). Mit der Aufwertungszahl 2027 von 1,046 (BGBl. II Nr. 386/2026) ergeben sich
  247 Euro je Kalendertag, so auch kundgemacht (`werte2027_nach_formel`); für einen vollen Monat
  7 410 Euro. Der Betrag 2026
  folgt derselben Rundung: 215 Euro mal 1,073 sind 230,695 und ergeben 231 Euro
  (`hbg2026_nachgerechnet`).
* **Pensionsversicherungsbeitrag neben der Pension (`abs7_summe`):** Nach § 51 Abs 7 in der Fassung ab
  1. Jänner 2027 trägt die Pensionsversicherung den auf die versicherte Person entfallenden Beitragsteil
  (10,25 %) zur Gänze, wenn die Person ihre Alterspension aufgeschoben hat (Z 1) oder neben einer Pension
  ab dem Monatsersten nach Erreichung des Regelpensionsalters erwerbstätig ist (Z 2). Der Dienstgeberteil
  (12,55 %) bleibt nach dem Wortlaut unberührt (Lesart: Abs 7 nennt nur den Teil der versicherten Person).
  Bis 31. Dezember 2026 galt für aufgeschobene Pensionen nur die Hälfte beider Teile
  (`Aenderungen.pvSelbstBis2026`).

**Werte für 2027** (BGBl. II Nr. 386/2026, kundgemacht am 23. Dezember 2026,
https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html, abgerufen am
26. Dezember 2026): Aufwertungszahl 2027 1,046; tägliche Höchstbeitragsgrundlage 247,00 Euro; Richtsätze
des § 293: 2 132,24 Euro (lit a sublit aa), 1 351,57 Euro (sublit bb), Kindererhöhung 208,54 Euro. Die
Richtsätze 2027 werden abweichend von § 293 Abs 2 mit 1,033 vervielfacht (§ 823 Abs 5 ASVG,
`NOR40279636`), nicht mit dem Anpassungsfaktor (`werte2027_nach_formel`).

**Annahmen:** (1) Beträge in Cent, Prozentsätze in Hundertstel Prozent (Basispunkten). (2) Beiträge
werden abgerundet; der Normtext sagt dazu nichts (Annahme; die ELDA-Abrechnungsvorgabe rundet je Verrechnungsposition kaufmännisch, `beitragElda`). (3) Die tägliche Höchstbeitragsgrundlage ist
Parameter (`hbgTag`); 2026 sind es 231 Euro, 2027 247 Euro. Die Rundung „auf den vollen Eurobetrag“ ist
als kaufmännische Rundung gelesen (stimmt mit den Kundmachungen für 2026 und 2027 überein). Die Person nach § 51 Abs 7 ist ein Parameter. (4) „Auf den
Kalendertag entfällt im Durchschnitt“ wird als `Beitragsgrundlage ≤ hbgTag · Tage` gerechnet (gleich
gerechnet, ohne Rundung des Tagesdurchschnitts).

## Nicht modelliert

* Beiträge zur Arbeitslosenversicherung (AMPFG), Wohnbauförderung, Mitarbeitervorsorge,
  Arbeiterkammerumlage; Beitragsgruppen mit anderen Sätzen (Lehrlinge, Ausnahmen des § 51
  Abs 1 Z 1 lit g, Abs 4 und Abs 5), Beitragssatzänderungen bei Altersgrenzen und die Beitragszuschläge.
  Von § 51 Abs 6 und 7 nur die Pensionsversicherung nach Abs 7 (siehe oben), nicht die Unfallversicherung
  nach Abs 6.
* Von der Fassung ab 1. Jänner 2027 (`NOR40279631`, `NOR40279632`) nichts, was das Modell nutzt: § 44 Abs 1
  Z 13 lit b regelt jetzt die Beitragsgrundlage von Notstandshilfebeziehern mit 92 % des Wertes nach lit a
  und 69 % nach Ablauf eines Jahres ab der erstmaligen Zuerkennung (Arbeitslose sind nicht modelliert);
  § 49 Abs 3 Z 31 (ab 1. Jänner 2027 ohne das Telearbeitspauschale nach § 26 Z 9 lit a EStG 1988 in der
  Aufzählung der Nicht-Entgelt-Bestandteile) gehört zu den Entgeltbestandteilen des § 49 Abs 3 bis 6, die
  unten ebenfalls nicht modelliert sind. Abs 1 Z 1 und Abs 2 von § 44 bleiben wörtlich gleich.
* Sonderzahlungen: Höchstbeitragsgrundlage und Beitragssatz der Sonderzahlungen (§ 54, § 51 Abs 1 Z 1
  lit f Sonderzahlungen), die Regeln der Entgeltbestandteile (§ 49 Abs 3 bis 6, 8, 9), die Fälligkeit.
* Freie Dienstnehmer (monatliche Höchstbeitragsgrundlage nach § 45 Abs 3), die Beitragsgrundlagen für
  Selbständige.
* Der Aufwertungsmechanismus (§ 108 Abs 3 Satz 2, Aufwertungszahl); die Ausgleichszulage selbst
  (Richtsatz abzüglich Nettoeinkommen, § 292 ASVG): zitiert werden nur die Richtsätze, weil AlVG und APG
  auf sie verweisen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 45, 49, 51, 108, 293 ASVG | `ueber_hoechstgrundlage_gleich`, `zwei_jobs_je_einzeln`, `anteile_nie_mehr_als_ganzes`

namespace AustrianLawLean.ASVG.Beitragsgrundlage

/-- Die tägliche Höchstbeitragsgrundlage für 2026 in Cent (Art. 1 § 1 Z 2 der Verordnung
    BGBl. II Nr. 263/2025; § 108 Abs 3 ASVG): 231,00 Euro. Jährlich neu festgestellt (Parameter). -/
def hbgTag2026 : Nat := 23100

/-- § 108 Abs 3 Satz 1 ASVG ab 1. Jänner 2027 (`NOR40279633`): Höchstbeitragsgrundlage 2027 je Kalendertag
    in ganzen Euro: 231 Euro mal Aufwertungszahl 2027 (`az` in Tausendsteln, 1,073 ist 1073) plus 5 Euro,
    auf den vollen Eurobetrag gerundet (kaufmännisch, Annahme). Die kundgemachte Zahl ist
    `aufwertungszahl2027`. -/
def hbg2027Euro (az : Nat) : Nat := (231 * az + 5000 + 500) / 1000

/-- Aufwertungszahl für 2027 in Tausendsteln (BGBl. II Nr. 386/2026): 1,046. -/
def aufwertungszahl2027 : Nat := 1046

/-- Tägliche Höchstbeitragsgrundlage 2027 in Cent: 247,00 Euro, aus der Formel des § 108 Abs 3 ASVG mit
    der kundgemachten Aufwertungszahl (BGBl. II Nr. 386/2026 nennt denselben Betrag). -/
def hbgTag2027 : Nat := 100 * hbg2027Euro aufwertungszahl2027

/-- § 108 Abs 3 ASVG: Regel für jedes Folgekalenderjahr (Satz 2 der Fassung bis 31. Dezember 2026,
    `NOR40248131`, Satz 3 der Fassung ab 1. Jänner 2027; ohne Zuschlag): Höchstbeitragsgrundlage des
    Folgejahres in ganzen Euro aus der letztgültigen (`vorjahr`, ganze Euro) mal Aufwertungszahl (`az` in
    Tausendsteln), auf volle Euro gerundet. -/
def hbgFolgejahrEuro (vorjahr az : Nat) : Nat := (vorjahr * az + 500) / 1000

/-- § 108 Abs 3 Satz 2 ASVG ab 1. Jänner 2027: Höchstbeitragsgrundlage 2028 in ganzen Euro aus der von 2027
    (`hbg2027`, ganze Euro) mal Aufwertungszahl 2028 (`az`, Tausendstel) plus 1,67 Euro, auf volle Euro
    gerundet. -/
def hbg2028Euro (hbg2027 az : Nat) : Nat := (hbg2027 * az + 1670 + 500) / 1000

/-- Entgelt eines Beitragszeitraums in Cent, getrennt nach laufendem Entgelt und Sonderzahlungen
    (§ 49 Abs 1 und 2 ASVG). -/
structure Entgelt where
  /-- Laufendes Entgelt des Beitragszeitraums. -/
  laufend : Nat
  /-- Sonderzahlungen (13. und 14. Monatsbezug u. a.). -/
  sonderzahlung : Nat := 0
  deriving DecidableEq, Repr

/-- Die allgemeine Beitragsgrundlage (§ 44 Abs 1 mit § 45 Abs 1 ASVG) für einen Beitragszeitraum mit
    `tage` Tagen Beitragspflicht (30 bei vollem Kalendermonat): das laufende Entgelt ohne
    Sonderzahlungen, höchstens die Höchstbeitragsgrundlage mal Tage. -/
def beitragsgrundlage (hbgTag tage : Nat) (e : Entgelt) : Nat := min e.laufend (hbgTag * tage)

/-- Beitragsgrundlage eines vollen Kalendermonats (30 Tage, § 45 Abs 1 Satz 3). -/
def beitragsgrundlageMonat (hbgTag : Nat) (e : Entgelt) : Nat := beitragsgrundlage hbgTag 30 e

/-- Mehrere Beschäftigungen (§ 45 Abs 2 Satz 1): Die Höchstbeitragsgrundlage gilt in jedem einzelnen
    Beschäftigungsverhältnis; die Summe der Beitragsgrundlagen ist die Summe der einzelnen. -/
def summeBeitragsgrundlagen (hbgTag : Nat) (es : List Entgelt) : Nat :=
  (es.map (beitragsgrundlageMonat hbgTag)).foldl (· + ·) 0

/-- Beitrag in Cent aus einer Beitragsgrundlage und einem Satz in Basispunkten (Hundertstel Prozent);
    abgerundet (Annahme, der Normtext regelt die Rundung nicht). Die Abrechnungsvorgabe des Dachverbands rundet anders
    (`beitragElda`). -/
def beitrag (bgl bp : Nat) : Nat := bgl * bp / 10000

/-- **Verwaltungspraxis, keine Norm:** ELDA-Organisationsbeschreibung DM des Dachverbands der österreichischen Sozialversicherungen,
    43. Ergänzung 09/2026 (Fassung 43.3.0 vom 21. Dezember 2026), D.61 und D.62, S. 162 f: Der Beitrag einer
    Verrechnungsposition ist Verrechnungsbasis mal Prozentsatz, ‚kaufmännisch gerundet auf zwei Nachkommastellen‘
    (abgerufen am 31. Dezember 2026). Cent und Basispunkte wie `beitrag`. Welche Sätze in einer Verrechnungsposition
    zusammengefasst sind, hängt am Tarif und ist nicht modelliert. -/
def beitragElda (bgl bp : Nat) : Nat := (bgl * bp + 5000) / 10000

/-- § 51 Abs 1 Z 1 lit f: Krankenversicherung 7,65 %. -/
def kvGesamt : Nat := 765
/-- § 51 Abs 3 Z 1 lit c: Krankenversicherung, Beitragsteil des Versicherten 3,87 %. -/
def kvDn : Nat := 387
/-- § 51 Abs 3 Z 1 lit c: Krankenversicherung, Beitragsteil des Dienstgebers 3,78 %. -/
def kvDg : Nat := 378
/-- § 51 Abs 1 Z 3: Pensionsversicherung 22,8 %. -/
def pvGesamt : Nat := 2280
/-- § 51 Abs 3 Z 2: Pensionsversicherung, Beitragsteil des Versicherten 10,25 %. -/
def pvDn : Nat := 1025
/-- § 51 Abs 3 Z 2: Pensionsversicherung, Beitragsteil des Dienstgebers 12,55 %. -/
def pvDg : Nat := 1255
/-- § 51 Abs 1 Z 2 und Abs 3: Unfallversicherung 1,1 %, ganz vom Dienstgeber. -/
def uv : Nat := 110

/-- Der Richtsatz nach § 293 Abs 1 lit a sublit bb ASVG für 2026 (alleinstehend), in Cent:
    1 308,39 Euro (dieselbe Zahl wie `EO.Existenzminimum.richtsatz2026`). -/
def richtsatzAlleinstehend2026 : Nat := EO.Existenzminimum.richtsatz2026

/-- Der Richtsatz nach § 293 Abs 1 lit a sublit aa ASVG für 2026 (im gemeinsamen Haushalt mit dem
    Ehegatten oder eingetragenen Partner), in Cent: 2 064,12 Euro. -/
def richtsatzPaar2026 : Nat := 206412

/-- Erhöhung des Richtsatzes je Kind nach § 293 Abs 1 lit a letzter Satz ASVG für 2026, in Cent: 201,88 Euro
    (Anmerkung zu § 293). -/
def richtsatzKind2026 : Nat := 20188

/-- Richtsatz § 293 Abs 1 lit a sublit bb ASVG für 2027 in Cent (BGBl. II Nr. 386/2026): 1 351,57 Euro. -/
def richtsatzAlleinstehend2027 : Nat := EO.Existenzminimum.richtsatz2027

/-- Richtsatz § 293 Abs 1 lit a sublit aa ASVG für 2027 in Cent (BGBl. II Nr. 386/2026): 2 132,24 Euro. -/
def richtsatzPaar2027 : Nat := 213224

/-- Erhöhung des Richtsatzes je Kind für 2027 in Cent (BGBl. II Nr. 386/2026): 208,54 Euro. -/
def richtsatzKind2027 : Nat := 20854

/-- § 823 Abs 5 ASVG: Faktor der Richtsätze 2027 in Tausendsteln (1,033). -/
def richtsatzFaktor2027 : Nat := 1033

/-- **Satz (die Werte 2027 folgen aus Gesetz und Aufwertungszahl):** Die Höchstbeitragsgrundlage 2027 ist
    247 Euro je Kalendertag, und die drei Richtsätze 2027 sind die von 2026 mal 1,033 (§ 823 Abs 5 ASVG),
    kaufmännisch auf Cent gerundet. -/
theorem werte2027_nach_formel :
    hbgTag2027 = 24700 ∧ (richtsatzAlleinstehend2026 * richtsatzFaktor2027 + 500) / 1000 = richtsatzAlleinstehend2027 ∧
    (richtsatzPaar2026 * richtsatzFaktor2027 + 500) / 1000 = richtsatzPaar2027 ∧
    (richtsatzKind2026 * richtsatzFaktor2027 + 500) / 1000 = richtsatzKind2027 := by
  decide

/-- § 51 Abs 3 Z 2 mit Abs 7 ASVG ab 1. Jänner 2027 (`NOR40280816`): Wer trägt den Pensionsversicherungsbeitrag
    aus einer Beitragsgrundlage? Beträge in Cent. -/
structure PvTragung where
  /-- Beitragsteil der versicherten Person, den sie selbst zahlt. -/
  versicherterSelbst : Nat
  /-- Beitragsteil der versicherten Person, der „aus Mitteln der Pensionsversicherung“ gezahlt wird. -/
  ausMittelnPv : Nat
  /-- Beitragsteil des Dienstgebers (Abs 3 Z 2: 12,55 %). -/
  dienstgeber : Nat
  deriving DecidableEq, Repr

/-- § 51 Abs 3 Z 2 und Abs 7 ASVG ab 1. Jänner 2027: Für eine Person nach Abs 7 (Z 1: aufgeschobene
    Alterspension; Z 2: Erwerbstätigkeit neben einer eigenen Pension ab dem Monatsersten nach Erreichung
    des Regelpensionsalters; Parameter `abs7`) zahlt die Pensionsversicherung den Beitragsteil der
    versicherten Person (10,25 %); sonst zahlt ihn die Person selbst. Der Dienstgeberteil (12,55 %) wird
    in beiden Fällen vom Dienstgeber getragen (Lesart des Wortlauts, Abs 7 nennt nur den Teil der
    versicherten Person). -/
def pvTragung2027 (abs7 : Bool) (bgl : Nat) : PvTragung :=
  if abs7 then ⟨0, beitrag bgl pvDn, beitrag bgl pvDg⟩ else ⟨beitrag bgl pvDn, 0, beitrag bgl pvDg⟩

/-- Befund: Die Beitragsteile ergeben die Gesamtsätze (Krankenversicherung und Pensionsversicherung). -/
theorem anteile_summe : kvDn + kvDg = kvGesamt ∧ pvDn + pvDg = pvGesamt := by
  decide

/-- Befund: Die Beitragsgrundlage eines vollen Monats 2026 ist höchstens 6 930 Euro; wer mehr verdient,
    hat genau diese Grundlage. -/
theorem ueber_hoechstgrundlage_gleich (e : Entgelt) (h : 693000 ≤ e.laufend) :
    beitragsgrundlageMonat hbgTag2026 e = 693000 := by
  simp only [beitragsgrundlageMonat, beitragsgrundlage, hbgTag2026]
  omega

/-- Befund: Mehr laufendes Entgelt führt nie zu einer niedrigeren Beitragsgrundlage (und sie liegt nie
    über der Höchstbeitragsgrundlage mal Tage). -/
theorem beitragsgrundlage_monoton (hbgTag tage : Nat) (e e' : Entgelt) (h : e.laufend ≤ e'.laufend) :
    beitragsgrundlage hbgTag tage e ≤ beitragsgrundlage hbgTag tage e' ∧
      beitragsgrundlage hbgTag tage e ≤ hbgTag * tage := by
  simp only [beitragsgrundlage]
  omega

/-- Befund: Sonderzahlungen gehören nicht zur laufenden allgemeinen Beitragsgrundlage; sie ändern sie
    nicht. -/
theorem sonderzahlung_nicht_laufend (hbgTag tage laufend s : Nat) :
    beitragsgrundlage hbgTag tage { laufend := laufend, sonderzahlung := s } =
      beitragsgrundlage hbgTag tage { laufend := laufend } := by
  rfl

/-- Befund: Bei zwei Beschäftigungen mit je 5 000 Euro im Monat beträgt die Summe der
    Beitragsgrundlagen 10 000 Euro, mehr als die Höchstbeitragsgrundlage des Monats (6 930 Euro). -/
theorem zwei_jobs_je_einzeln :
    summeBeitragsgrundlagen hbgTag2026 [{ laufend := 500000 }, { laufend := 500000 }] = 1000000 ∧
    693000 < summeBeitragsgrundlagen hbgTag2026 [{ laufend := 500000 }, { laufend := 500000 }] := by
  decide

/-- Befund: Auf Cent abgerundet sind die Beitragsteile von Versichertem und Dienstgeber zusammen nie
    mehr als der Gesamtbeitrag (Krankenversicherung und Pensionsversicherung). -/
theorem anteile_nie_mehr_als_ganzes (bgl : Nat) :
    beitrag bgl kvDn + beitrag bgl kvDg ≤ beitrag bgl kvGesamt ∧
    beitrag bgl pvDn + beitrag bgl pvDg ≤ beitrag bgl pvGesamt := by
  simp only [beitrag, kvDn, kvDg, kvGesamt, pvDn, pvDg, pvGesamt]
  omega

/-- Befund: Die Rundung kann den Unterschied von einem Cent verursachen: Bei einer Grundlage von
    1 Euro ergeben 3,87 % und 3,78 % je 3 Cent, 7,65 % aber 7 Cent. -/
theorem rundung_anteile :
    beitrag 100 kvDn + beitrag 100 kvDg = 6 ∧ beitrag 100 kvGesamt = 7 := by
  decide

/-- **Satz (die beiden Rundungen liegen höchstens einen Cent auseinander):** je Verrechnungsposition. -/
theorem beitragElda_um_hoechstens_einen_cent (bgl bp : Nat) :
    beitrag bgl bp ≤ beitragElda bgl bp ∧ beitragElda bgl bp ≤ beitrag bgl bp + 1 := by
  simp only [beitrag, beitragElda]
  omega

/-- Befund: Wird jeder Anteil als eigene Position kaufmännisch gerundet, können die Beitragsteile zusammen um einen
    Cent mehr sein als der Gesamtbeitrag (anders als beim Abrunden, `anteile_nie_mehr_als_ganzes`): Bei einer Grundlage
    von 1 000,14 Euro ergeben 3,87 % und 3,78 % zusammen 76,52 Euro, 7,65 % aber 76,51 Euro. -/
theorem elda_anteile_mehr_als_ganzes :
    beitragElda 100014 kvDn + beitragElda 100014 kvDg = 7652 ∧ beitragElda 100014 kvGesamt = 7651 ∧
    beitrag 100014 kvDn + beitrag 100014 kvDg ≤ beitrag 100014 kvGesamt := by
  decide

/-- Befund: Eine eigene Position zu 1,1 % (Unfallversicherung) erreicht 12,95 Euro kaufmännisch gerundet ab einer
    Grundlage von 1 176,82 Euro, abgerundet erst ab 1 177,28 Euro (Schwellen beidseitig). Ob dieser Anteil im
    konkreten Tarif eine eigene Position ist, ist nicht geprüft. -/
theorem elda_schwelle_unfall :
    beitragElda 117682 uv = 1295 ∧ beitragElda 117681 uv = 1294 ∧
    beitrag 117728 uv = 1295 ∧ beitrag 117727 uv = 1294 := by
  decide

/-- Grenze der kaufmännischen Rundung: Ein halber Cent wird aufgerundet, ein Zehntausendstel Cent darunter nicht. -/
theorem beitragElda_halber_cent : beitragElda 100 50 = 1 ∧ beitragElda 4999 1 = 0 := by decide

/-- Befund (§ 108 Abs 3 ASVG ab 1. Jänner 2027): Die Höchstbeitragsgrundlage 2027 ist bei jeder
    Aufwertungszahl um genau 5 Euro höher, als sie ohne den Zuschlag (Fassung bis 31. Dezember 2026,
    Vervielfachung der letztgültigen Grenze von 231 Euro mit der Aufwertungszahl) wäre. -/
theorem hbg2027_ist_alt_plus_5 (az : Nat) : hbg2027Euro az = hbgFolgejahrEuro 231 az + 5 := by
  simp only [hbg2027Euro, hbgFolgejahrEuro]
  omega

/-- Befund: Bei einer Aufwertungszahl von mindestens 1,000 (keine Verminderung) beträgt die
    Höchstbeitragsgrundlage 2027 mindestens 236 Euro, und sie sinkt nie, wenn die Aufwertungszahl steigt
    (mit größerer Aufwertungszahl bleibt sie gleich oder wird höher). -/
theorem hbg2027_mindestens_236 (az az' : Nat) (h : 1000 ≤ az) (h' : az ≤ az') :
    236 ≤ hbg2027Euro az ∧ hbg2027Euro az ≤ hbg2027Euro az' := by
  simp only [hbg2027Euro]
  omega

/-- Befund: Die Rundung auf volle Euro, wie sie das Modell liest, ergibt für 2026 aus 215 Euro (2025) und der
    Aufwertungszahl 1,073 genau die kundgemachten 231 Euro (BGBl. II Nr. 263/2025, Art. 1 § 1 Z 2; die
    Zahl 215 Euro steht in der Anmerkung zu § 108 Abs 3 ASVG: „für 2025: 215,00 €“). Zur Veranschaulichung
    (keine Prognose): Bei einer Aufwertungszahl von 1,000 wären es 2027 genau 236 Euro, bei 1,050 genau
    248 Euro (231 mal 1,05 sind 242,55, plus 5 Euro 247,55). -/
theorem hbg2026_nachgerechnet :
    hbgFolgejahrEuro 215 1073 = 231 ∧ 100 * hbgFolgejahrEuro 215 1073 = hbgTag2026 ∧
    hbg2027Euro 1000 = 236 ∧ hbg2027Euro 1050 = 248 ∧ hbg2028Euro 248 1020 = 255 := by
  decide

/-- Befund (§ 51 Abs 7 ASVG ab 1. Jänner 2027): Der Beitragsteil der versicherten Person ist entweder
    ganz selbst zu zahlen oder ganz aus Mitteln der Pensionsversicherung; beides zusammen ergibt immer
    10,25 % der Beitragsgrundlage, und der Dienstgeberteil bleibt gleich. -/
theorem abs7_summe (abs7 : Bool) (bgl : Nat) :
    (pvTragung2027 abs7 bgl).versicherterSelbst + (pvTragung2027 abs7 bgl).ausMittelnPv =
      beitrag bgl pvDn ∧ (pvTragung2027 abs7 bgl).dienstgeber = beitrag bgl pvDg := by
  cases abs7 <;> simp [pvTragung2027]

/-- Beispiel (Nicht-Leerheit) für § 51 Abs 7: Bei 4 000 Euro Beitragsgrundlage zahlt eine übliche
    Person 410 Euro Pensionsversicherungsbeitrag selbst, eine Person nach Abs 7 nichts (410 Euro aus Mitteln
    der Pensionsversicherung); der Dienstgeber 502 Euro. -/
example :
    pvTragung2027 false 400000 = ⟨41000, 0, 50200⟩ ∧ pvTragung2027 true 400000 = ⟨0, 41000, 50200⟩ := by
  decide

/-- Beispiel (Nicht-Leerheit): 3 000 Euro laufend und 3 000 Euro Sonderzahlung in einem Monat:
    Grundlage 3 000 Euro; Pensionsversicherung 307,50 Euro Versicherter, 376,50 Euro Dienstgeber;
    Unfallversicherung 33 Euro; bei 8 000 Euro greift die Höchstbeitragsgrundlage (6 930 Euro); bei 10
    Tagen Beitragspflicht liegt sie bei 2 310 Euro: 100 Euro bleiben 100 Euro, 4 000 Euro werden auf
    2 310 Euro gedeckelt. -/
example :
    beitragsgrundlageMonat hbgTag2026 { laufend := 300000, sonderzahlung := 300000 } = 300000 ∧
    beitrag 300000 pvDn = 30750 ∧ beitrag 300000 pvDg = 37650 ∧ beitrag 300000 uv = 3300 ∧
    beitragsgrundlageMonat hbgTag2026 { laufend := 800000 } = 693000 ∧
    beitragsgrundlage hbgTag2026 10 { laufend := 10000 } = 10000 ∧
    beitragsgrundlage hbgTag2026 10 { laufend := 400000 } = 231000 := by
  decide

end AustrianLawLean.ASVG.Beitragsgrundlage
