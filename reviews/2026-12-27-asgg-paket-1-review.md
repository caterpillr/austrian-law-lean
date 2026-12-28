# Review ASGG Paket 1 (40dd17d60: §§ 1, 5 bis 24 und § 7 Abs 2 bis 4)

Zweiter Leser, nur gelesen. Inoffiziell, keine Rechtsauskunft. Pfade relativ zum Repository; `A/` = `AustrianLawLean/ASGG/`.

## K1: falsches Rechtsergebnis

**K1-1 Freie Berufe: § 19 Abs 3 wird nicht gerechnet.** `A/Laienrichter15.lean:185,197`: `| 2, .landesgericht => some .freieBerufeLand`, mit `@key 10000813/p19/abs3`.
§ 19 Abs 3: „Soweit Wahlkörper von gesetzlichen beruflichen Vertretungen auf Landesebene nicht vorgesehen sind, sind die Wahlkörper auf Bundesebene auch zur Wahl der fachkundigen Laienrichter für die Landesgerichte berufen.“
§ 20 Abs 2 Z 2 nennt in den Ländern nur Ärzte, Rechtsanwälte, Notare, Architekten und Ingenieurkonsulenten. Für Apotheker, Zahnärzte, Patentanwälte, Wirtschaftstreuhänder und Tierärzte (§ 20 Abs 1 Z 2 lit b, c, f, g, i) wählt daher der Bundes-Wahlkörper auch für die Landesgerichte. Das Modell schickt sie zu einem Landes-Wahlkörper, den es für sie nicht gibt.
Vorschlag: Beruf innerhalb der Berufsgruppe 2 als Eingabe, für die fünf ohne Landesvertretung `freieBerufeBund`; Testfall Tierarzt am Landesgericht.

**K1-2 „Nein“ zur Gerichtsklausel ohne Vorbehalt des EU-Rechts.** `A/Vereinbarungen9.lean:9` („ist unwirksam“), `Fragen/Arbeitsgericht.lean:20`, `site/befunde.md:189` („ändert den Ort nicht“).
§ 9 Abs 3 lässt Völkerrecht und besondere Anordnungen vorgehen. Die Texte nennen „Völkerrecht oder besondere Gesetze“, das Unionsrecht nicht. OLG Linz 11Ra44/25g vom 25. 11. 2025 (im Volltext gelesen, tragend): Arbeitnehmer mit Wohnsitz in Österreich, Arbeitgeberin in Deutschland, im Arbeitsvertrag im Voraus ein Wohnsitzgerichtsstand vereinbart. Nach Art 23 Nr 2 EuGVVO 2012 gilt diese zusätzliche Möglichkeit für den Arbeitnehmer; die Zurückweisung nach § 9 Abs 1 ASGG wurde aufgehoben.
Wer in so einem Fall „Nein“ liest, verzichtet auf ein Gericht, bei dem er klagen darf.
Vorschlag: in Frage, Befund und Kopf ein Satz wie „Hat der Fall Auslandsbezug (etwa Arbeitgeber in Deutschland), gilt EU-Recht; dann kann eine Klausel, die Ihnen ein zusätzliches Gericht gibt, gelten.“ Entscheidung in `## Rechtsprechung` und `stand/`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1 Widerspruch im Gesetz zu Tirol still entschieden.** `A/Laienrichter15.lean` (`wahlkoerper`, Berufsgruppen 3 und 8).
§ 19 Abs 4 Z 1: „in Tirol die Sektionsversammlungen der Sektion Dienstgeber und der Sektion Dienstnehmer in der Landwirtschaftskammer;“
§ 20 Abs 3 Z 1: „in Tirol die Kammerversammlung der Bauernkammer“, § 21 Abs 3 Z 2: „in Tirol die Kammerversammlung der Landarbeiterkammer“.
In der Fassung 1990 passten die drei zusammen; §§ 20 und 21 wurden später geändert, § 19 Abs 4 nicht. Das Modell folgt §§ 20 und 21, trägt `@key p19/abs4` und sagt davon nichts.
Vorschlag: als Spannung (Kopf und Befunde) ausweisen; Lesart „speziellere, jüngere §§ 20, 21“ nennen oder `offen`.

**K2-2 OGH-Rekurs: Dreiersenat ausgeschlossen.** `A/Senat10.lean:154`: `.ogh, .rekursGegenBeschluss` fällt auf `[senat]`.
§ 11a Abs 3 Z 1 gibt dem Dreiersenat die „Angelegenheiten nach dem Abs. 1 Z 3“ (Beschlüsse, ausgenommen Endbeschlüsse). OGH RS0102028 (bis 2025): Weist der OGH einen unzulässigen Rekurs gegen einen Aufhebungsbeschluss zurück, ist das ein Fall des § 11a Abs 3 Z 1, also Dreiersenat. Siehe auch RS0123565.
Vorschlag: am OGH `offen` bzw. beide Besetzungen je nach Art der Erledigung; RS0102028 in den Kopf.

**K2-3 Unmögliche Eingaben werden entschieden.**
`A/Laienrichter15.lean:242`: `einzigerVorschlagGewaehlt 1 200 100 = some true` (mehr Ja-Stimmen als abgegebene).
`:274,302`: `vorige` ist eine freie Eingabe. Mit `⟨1900, 2100⟩` oder einer künftigen Amtszeit besteht jede Person über 65 die Z 1.
Vorschlag: `none` bei `abgegeben < fuer`; `vorige` nur als echte Amtszeit vor oder am Stichtag annehmen (`amtszeit` prüfen).

**K2-4 `@key` ohne Rechnung.** `A/Laienrichter15.lean:241`: `@key p23/t1/satz1` (Verhältniswahlrecht) an einer Funktion, die dazu nur `none` gibt. Vorschlag: `@nicht-modelliert` mit Grund. (Zu `p19/abs3` siehe K1-1.)

## K3: fehlende Prüfung

**K3-1 Zur Gerichtsklausel Rechtsprechung übersehen.** `A/Vereinbarungen9.lean:37 ff` meldet zum „bestimmten einzelnen Rechtsstreit“ nichts gefunden. OGH 9Nc38/22w (2023, gelesen): Eine Gerichtsstandsvereinbarung im Dienstvertrag verstößt gegen § 9 Abs 1; zulässig nur für einen bestimmten einzelnen Rechtsstreit, „nicht aber generell im Arbeitsvertrag“, mit Verweis auf 9Nc19/14i = RS0046198 [T25] (diese beiden nicht gelesen). Das trägt den Befund; bitte aufnehmen. Ob ein einzelner, noch nicht entstandener Streit genügt, entscheidet die Stelle nicht (`offen` bleibt richtig; das Erstgericht in 11Ra44/25g verneinte es, das OLG stützte sich auf anderes, soweit gelesen).

**K3-2 Heilung fehlt in den Antworten.** `Fragen/Arbeitsgericht.lean:20`, `site/befunde.md:189`. § 38 Abs 1: Die Unzuständigkeit wird „nach § 104 Abs. 3 JN … geheilt“. Wer beim vereinbarten Gericht geklagt wird, sollte wissen, dass er widersprechen muss. Vorschlag: „Werden Sie dort geklagt, wenden Sie das sofort ein.“ (Die Voraussetzungen des § 104 Abs 3 JN, etwa die Belehrung Unvertretener, nicht neu geprüft.)

**K3-3 Antworten für alte Fälle.** `Senat10` (Kopf: § 11a gilt für Klagen nach dem 31. 12. 2002, ältere nicht gelesen; Art XI Abs 2 BGBl. I Nr. 76/2002 bestätigt; § 11b Abs 1 ist ebenfalls seit 2003 neu) und `Gerichtsstand5` (§ 5e nur für Klagen nach dem 31. 7. 2023) haben keinen Stichtag und antworten für jeden Zeitpunkt. Vorschlag: Stichtagseingabe mit `none`/`offen` davor, mindestens für `zulaessig`, `ohneLaienrichter`, `.verschmelzung`.

**K3-4 `amtsstatus` setzt Wahl zu Beginn voraus.** `A/Laienrichter15.lean:124`: ab `a.von` `.imAmt`, auch für eine Person, die erst während der Amtszeit gewählt wird (§ 17 Abs 3). Als Annahme nennen.

**K3-5 Vorfassungen des § 9 ohne Dokumentnummer.** `A/Vereinbarungen9.lean` Kopf. Sie haben Nummern: `NOR12011269` (1987), `NOR12016424` (1998), `NOR40030099` (2003). Vorschlag: im Kopf nennen und im Eintrag § 9 in `stand/` unter `historisch` führen; das Weglassen umgeht „jede zitierte Fassung steht im Stand“.

## K4: Text

* `site/gerichte.md:55`: „aus Deutschland **etwa** Innsbruck, Feldkirch, Linz oder Salzburg“. Die Aufzählung ist abschließend („nur folgende Gerichte“): „etwa“ streichen, „Innsbruck, nach Wahl auch …“. Die Zeile umfasst auch Insolvenz-Entgelt, für das § 7 Abs 2 nicht gilt.
* `Fragen/Arbeitsgericht.lean:20,28,43,50`: Vier Antworten nennen Österreich nicht.
* `:28`: „weitere Schranken bleiben (§ 618 ZPO)“ versteht ein Laie nicht.
* `:43`: „Entscheidet über Ihre Klage aus der Arbeit ein einzelner Richter? Nein“ ist zu glatt. Über Geldforderungen kann im Mahnverfahren (§ 56 ASGG) ein Zahlungsbefehl ohne Senat ergehen. Frage auf „das Urteil“ zuschneiden.
* `:50`: „oder in der letzten Amtszeit in Pension ging“ ist enger als § 24 Z 3: verlangt ist, in der letzten Amtszeit **angehört** zu haben und durch Ruhestand ausgeschieden zu sein, nicht, dass der Ruhestand in diese Zeit fiel.
* `stand/ASGG-10000813.json`, § 7: Die heute geltende `NOR40119934` steht unter `bekannt` und `historisch`, die künftige als `dokumentnummer` (schon auf `main`, Notiz erklärt es; AGENTS verlangt es umgekehrt).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Gerichtsstand5.zustaendig`, `massgebend` | §§ 5 bis 5e Abs 1 | stimmt (§ 5b Abs 1 Satz 2 richtig) |
| `inlaendischeGerichtsbarkeit` | §§ 5b bis 5e Abs 2 | stimmt („nur dann … wenn“); Stichtag K3-3 |
| `zweigniederlassung` | § 6 | stimmt |
| `zusammenhangKlage` | § 8 Abs 1, 2 | stimmt (drei Paare, Ausnahme unabdingbare Zuständigkeit; Sozialrecht RS0114909) |
| `ziffer`, `gerichte` | § 7 Abs 2 | stimmt in beiden Fassungen; „Reihenfolge“ als Lesart im Kopf, nicht im Doc der Funktion |
| `zustaendigkeitGehtUeber` | § 7 Abs 3, § 38 Abs 3 | stimmt |
| `oertlich` | § 7 Abs 4 Satz 2 | stimmt |
| `sachlicheAenderung`, `oertlicheAenderung`, `gerichtsbarkeitsVereinbarung`, `schiedsvereinbarung` | § 9 | Wortlaut und Stichtage stimmen; EU-Recht nur Eingabe (K1-2) |
| `senat`, `dreiersenat`, `verstaerkterSenat` (7 und 4), `ablehnungssenat` | § 11 | stimmt |
| `zulaessig` | § 11a Abs 1 bis 3 | Abweichung (K2-2), sonst stimmt |
| `keineNichtigkeitNachAbs4` | § 11a Abs 4 | stimmt |
| `zustimmungWirksam`, `ohneLaienrichter`, `befugtAllein` | § 11b | stimmt (alle vier Voraussetzungen, Belehrung samt Beurkundung, kein Urteil, kein Endbeschluss) |
| `nurArbeitgeber`, `verteilung` | § 12 Abs 1, 3 | stimmt (alle fünf Gesetze, Notar nur als Kläger) |
| `abstimmungsfolge` | § 13 | stimmt |
| `vorsitzendeZahlZulaessig`, `gleichesVerhaeltnis` | § 14 | stimmt |
| `anspruchAufAusfertigung`, `amtszeit`, `verlaengertFuerVerfahren` | §§ 16, 17 | stimmt (Randtage 31. 12. 2026 / 1. 1. 2027 nachgerechnet) |
| `amtsstatus` | § 17 Abs 4 | stimmt mit Annahme (K3-4); Gelöbnistag offen |
| `wahlkoerper` | §§ 19 bis 21 | Abweichung (K1-1, K2-1); Berufsgruppen 1, 5 bis 9, Vorarlberg stimmen |
| `wahlvorschlagAusreichend`, `einzigerVorschlagGewaehlt` | §§ 22, 23 | K2-3, K2-4 |
| `alterPasst`, `berufsgruppenBezug`, `nationalratsVoraussetzung`, `voraussetzungen24` | § 24 | Wortlaut stimmt (65. Geburtstag richtig: nur bei Lage in der vorigen Amtszeit); K2-3 |

## Fragen aus dem Auftrag, kurz

* Stichtage § 9: Art XXXII Z 8 BGBl. I Nr. 140/1997, Art XI Abs 7 BGBl. I Nr. 76/2002 und Art VII BGBl. I Nr. 7/2006 am BGBl nachgelesen, stimmen. Vorfassungen 1990, 2000, 2005 gelesen, Angaben im Kopf stimmen.
* § 98 Abs 34 nennt nur das Inkrafttreten, keine Übergangsregel. Die Rechnung nach dem Klagetag ist eine ausgewiesene Lesart.
* „fortswirtschaftlichen“ (§ 19 Abs 4 Z 2): steht so schon im BGBl. Nr. 104/1985; kein RIS-Fehler. BGBl. I Nr. 35/2012 (im RIS genannte Fundstelle) ändert Z 2 nicht.
* VwGH 88/01/0138: Die Analogie zur Staatsbürgerschaft (Z 4) trägt und ist gekennzeichnet (nur Rechtssatz gelesen).
* Altersgrenzen-Zeilen (24, 65): richtig, „am Geburtstag“ passt. Gerichte-Seite: Gerichte für Deutschland gelten auch ab 2027.
* `stand/`: keine Einträge verloren, alle im Kopf genannten Nummern vorhanden; Hash-Prüfung 35 Normen, 0 geändert.
* CORRECTIONS.md: kein veröffentlichtes Ergebnis geändert. `Fragen/Gerichte`: keine Doppelung.

## Geprüft ohne Befund

`stellen.py --streng` 0 Fehler (19 Warnungen, keine zu ASGG); `hinweise.py --nur-fehler` 0; `zitate.py` mit Netz OK für alle fünf Module; `zitate.py --offline` ohne ASGG-Meldung; `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests` grün; `doppelte-saetze.py` ohne Treffer. Kein `.lake` angelegt.

## Nicht geprüft

* `site/build.py` (in dieser Umgebung fehlt das Paket `markdown`); am Diff sind nur Ergänzungen zu sehen.
* Kein Bau, keine Mutation, kein Gate; die Beweise und Mutationszahlen des Berichts nicht nachgerechnet.
* Judikatur: Kontingent von 12 Abrufen verbraucht (OGH-Listen zu §§ 7, 9, 11a, 37; drei Rechtssätze zu § 11a; eine Volltextsuche zu § 9; VwGH § 24; Volltexte 11Ra44/25g und 9Nc38/22w). Keine Volltexte zu §§ 7, 11a, 11b, 37; 8ObA65/12k, 9ObA207/97z nicht nachgelesen; OLG, VfGH, LVwG nicht gezielt gesucht.
* Die Einordnungen der übrigen Rechtssätze ohne wörtliches Zitat (etwa RS0134732, RS0122493, RS0089164, RG0000195, RW0000755, RS0133522, RS0120142) sind **nicht** einzeln am Text geprüft. RW0000755 („muss allein verhandeln“, § 11b sagt „kann“) sollte der Autor nachlesen.
* EuGVVO nicht selbst in CELLAR gelesen (Wiedergabe aus 11Ra44/25g). Anlage 1 (Berufsgruppen) nicht gelesen.

## Erledigung

Alle 17 Befunde am Normtext geprüft; alle tragen.

| Befund | Erledigung | Beispiel |
|---|---|---|
| K1-1 | `FreierBeruf` (lit a bis i) und `hatLandesWahlkoerper`; `wahlkoerper` nimmt den Beruf als viertes Argument. Die übrigen Berufsgruppen haben die Falle nicht (1, 5 bis 7 mit Landeskörpern; 3 und 8 nach § 19 Abs 4; 9 nach § 19 Abs 5). | `asgg_freie_berufe_ohne_landesvertretung` |
| K1-2 | EU-Recht in Kopf, Docstrings, Befund, Frage und `site/befunde.md`; Spannung (Art Unionsrecht) mit OLG Linz 11Ra44/25g (selbst gelesen, Art 23 bei CELLAR). | `asgg_klausel_auslandsbezug` |
| K2-1 | §§ 20 und 21 wurden nach der Stammfassung geändert (die 2000 geltende Fassung zuletzt durch BGBl. Nr. 624/1994), § 19 Abs 4 Z 1 nicht. Spannung (Art Novelle); das Modell folgt §§ 20 und 21. | `asgg_wahlkoerper_arbeitgeber`, `asgg_wahlkoerper_arbeitnehmer` |
| K2-2 | Neue Angelegenheit `zurueckweisungRechtsmittel` (beim OGH Dreiersenat, RS0102028, RS0123565); Rekurs beim OGH in der Sache: `none`. | `asgg_ogh_rekurs_zurueckweisung` |
| K2-3 | `einzigerVorschlagGewaehlt` gibt `none` bei mehr Ja-Stimmen als abgegebenen; die abgelaufene Amtszeit folgt aus dem Stichtag (`alterPasst`, `voraussetzungen24` ohne Argument `vorige`). | `asgg_wahlgrenzen`, `asgg_lesarten_amtszeit` |
| K2-4 | `@nicht-modelliert p23/t1/satz1` mit Grund. | |
| K3-1 | 9Nc38/22w (selbst gelesen) im Kopf von `Vereinbarungen9`. | |
| K3-2 | Antwort und Befund: sofort einwenden. Heilung über `JN.Zustaendigkeit.einlassungHeilt` (§ 104 Abs 3 JN, samt Belehrung). | `asgg_einlassung_heilt` |
| K3-3 | `zulaessig`, `keineNichtigkeitNachAbs4`: Klagetag ab 2003; § 5e: Klagetag ab 1. 8. 2023 (`offen` davor). `ohneLaienrichter`: Tag der Tagsatzung ab 2003, nicht Klagetag, weil Art XI Abs 2 BGBl. I Nr. 76/2002 (am BGBl gelesen) nur § 11a nennt, § 11b also nach Abs 1 am 1. 1. 2003 in Kraft trat. | `asgg_klage_vor_2003_offen`, `asgg_verschmelzung_stichtag` |
| K3-4 | Als Lesart im Kopf von `Laienrichter15`. | |
| K3-5 | `NOR12011269`, `NOR12016424`, `NOR40030099` im Kopf und in `stand/` unter `historisch`. | |
| K4 | Gerichte-Seite ohne ‚etwa‘ und mit Ausnahme Insolvenz-Entgelt; fünf Antworten neu (Österreich, ohne Paragrafen; Einzelrichterfrage auf das Urteil zugeschnitten; Ruhestand wie in § 24 Z 3); `stand/` § 7: `NOR40119934` als `dokumentnummer`, `NOR40279872` unter `bekannt`. | |

**Rechtsprechung aus der Liste ‚Nicht geprüft‘:** RW0000755, RS0134732, RS0122493, RS0089164, RG0000193, RG0000195, RS0133522, RS0120142 am Text gelesen. Berichtigt: RG0000193 und RG0000195 sind vom OLG Graz, nicht Innsbruck; RW0000755 steht jetzt im Wortlaut (der Vorsitzende verhandelt allein, wenn er nach § 11b vorgeht). Die übrigen Einordnungen stimmen.

**Geänderte Namen und Signaturen** (für Paket 2):

* `Laienrichter15.voraussetzungen24 stichtag bewerber` und `alterPasst geburt stichtag`: ohne `vorige` (betrifft `LaienrichterAmt25.entsendbar`).
* `Laienrichter15.wahlkoerper berufsgruppe ebene land beruf`; neu `FreierBeruf`, `hatLandesWahlkoerper`.
* `Senat10.zulaessig klage instanz angelegenheit : Option (List Besetzung)`; `keineNichtigkeitNachAbs4 klage … : Option Bool`; `ohneLaienrichter tag … : Option (Option Besetzung)`; neu `besetzungen11a`, `klageAb11a`, `tagsatzungAb11b`, `Angelegenheit.zurueckweisungRechtsmittel`.
* `Gerichtsstand5.zustaendig klage …`, `inlaendischeGerichtsbarkeit klage …`; neu `klageAb5e`, `stichtagOrgan`.

**Mutation** (geänderte und neue Definitionen, `-j 1`): `Laienrichter15` 59 gültige, 59 getötet; `Gerichtsstand5` 23 gültige, 23 getötet; `Senat10` 61 gültige, 60 getötet, 1 gleichwertig (`tagsatzungAb11b` durch `klageAb11a` ersetzt: beide der 1. 1. 2003). Für `zulaessig` erzeugt das Werkzeug keinen gültigen Mutanten; ein Mutant von Hand (Stichtag weggelassen) bricht den Bau.

**Offen:** § 40 Abs 3 ASGG und Art 26 VO (EU) Nr. 1215/2012 (Einlassung) sind nicht gerechnet; die Vorfassungen des § 5e und der §§ 11a, 11b sind nicht gelesen; 9Nc19/14i nicht gelesen. Kein Gate, kein Vollbau.
