# Zweites Review Thema L „Beschuldigt oder Opfer“ (Branch `baum-l`)

Stand 30. Dezember 2026. Nur gelesen: nichts geändert, gebaut oder committet. Inoffiziell, keine Rechtsauskunft.

**Ergebnis: 2 × K1, 3 × K2, 4 × K3, 3 × K4.**

K1 = falsches Rechtsergebnis. K2 = zu weit, ungedeckt oder irreführend. K3 = fehlender Hinweis oder Merkmal. K4 = Text, Verweis.

**Vor dem PR zu beheben: 1, 2, 3, 4.** Empfohlen: 5.

## K1

### 1. Bild 5: Sexualurteil „läuft für sich“, die übrigen Urteile gelten zu früh als getilgt

`AustrianLawLean/TilgG/DiagrammTilgung.lean:188` (`weitere`), `:261` (`k-eigen`); Modell `TilgG/Tilgungsfrist.eigenstaendig`
(schon auf `main`).

Kasten: „Jedes solche Sexualurteil läuft für sich (Bilder 3, 4). Bleiben noch 2 oder mehr andere Urteile?“ Nein: „Jedes Urteil für
sich: Bilder 3 und 4. Bei einem Sexualurteil ist offen, ob die anderen seine Frist verlängern.“

§ 4 Abs 4a TilgG (`NOR40270721`): „Eine **Verlängerung** der Tilgungsfrist gemäß § 4a hindert weder die Tilgung anderer
Verurteilungen, noch bewirkt sie eine Verlängerung der Tilgungsfrist anderer noch nicht getilgter Verurteilungen nach Abs. 2.“
Abs 1: „so tritt die Tilgung aller Verurteilungen nur gemeinsam ein.“ Anders Abs 4 für die Unterbringung: Sie wird „unabhängig davon“
getilgt, „ob andere Verurteilungen vorliegen“.

Abs 4a nimmt nach dem Wortlaut nur die Verlängerung aus, nicht das Urteil. Ob das Urteil mit Grundfrist, Strafe und Zahl weiter in
die gemeinsame Tilgung nach Abs 1 und 2 eingeht, ist mindestens offen. Das Bild verneint es ohne Vorbehalt.

Beispiel: Diebstahl, 3 Monate, rechtskräftig und verbüßt 2019. § 207b, 6 Monate unbedingt, 2021. Das Bild: Diebstahl für sich, fünf
Jahre, seit 2024 getilgt, also in Bild 8 „nicht angeben“. Nach Abs 1 und 2 ohne die Verlängerung: gemeinsam, frühestens 2028 (späteste
Einzelfrist 2026 plus zwei Jahre). Dasselbe bei zwei Sexualurteilen ohne weitere.

Vorschlag: `k-eigen` und `weitere`: „Ob die anderen Urteile mit dem Sexualurteil gemeinsam getilgt werden, ist offen. Rechnen Sie mit
der gemeinsamen Tilgung (ohne die Verlängerung) und lassen Sie es prüfen.“ Modell: als Lesart kennzeichnen oder ändern.
Unsicherheit: Materialien nicht gelesen (Websuche ohne Treffer).

### 2. Opfer, Bild 3: Cybermobbing fehlt, „Keine Prozessbegleitung“

`AustrianLawLean/StPO/DiagrammOpfer.lean:237` (`gruppe`), `:322` (`k-pb-nein`).

Die Frage nennt „… Stalking, Verhetzung, Terror, Beleidigung oder üble Nachrede im Netz, …“.

§ 66b Abs 1 StPO (`NOR40267163`) lit c: „beharrlicher Verfolgung (§ 107a StGB), **fortdauernder Belästigung im Wege einer
Telekommunikation oder eines Computersystems (§ 107c StGB)** und Verhetzung“; lit d auch „**Verleumdung** (§ 297 StGB)“ und § 113, wenn
im Netz.

Wer etwa durch bloßstellende Bilder gemobbt wird (keine Beleidigung, kein Stalking) oder im Netz verleumdet wurde, antwortet „nein“
und endet bei „Keine Prozessbegleitung nach diesen Fragen“. „Im Zweifel trotzdem fragen“ hilft nur, wer zweifelt.

Vorschlag: „Cybermobbing, Beleidigung, üble Nachrede oder Verleumdung im Netz“.

## K2

### 3. Opfer, Bild 4: „Im Strafverfahren zu spät“ auch für rechtzeitig Erklärte

`DiagrammOpfer.lean:245` (`schluss`), `:324` (`k-pv-spaet`). Gefragt wird nur, ob das Beweisverfahren geschlossen ist. § 67 Abs 3 StPO:
„Sie muss längstens bis zum Schluss des Beweisverfahrens abgegeben werden“. Wer sich vorher mit Betrag erklärt hat, liest nach Schluss
„Ansprüche nur noch mit Klage“, obwohl das Urteil darüber entscheidet (§ 366 Abs 2).
Vorschlag: „Beweisverfahren geschlossen, und haben Sie sich vorher noch nicht (mit Betrag) erklärt?“

### 4. Opfer, Bild 5: Vorschuss wegen eines Dritten zu weit verneint

`DiagrammOpfer.lean:329` (`k-vs-antrag`): „Kein Vorschuss, wenn Ihnen das Hinnehmen offenbar zumutbar ist oder ein Dritter zahlen muss“.
§ 373a Abs 5 StPO: „soweit der Antragsteller gegen einen Dritten Anspruch auf entsprechende Leistungen hat **und die Verfolgung dieses
Anspruches zumutbar und nicht offenbar aussichtslos ist**.“ Ist beim Dritten nichts zu holen, gibt es den Vorschuss doch. Punkt 43 des
ersten Reviews ist damit nur zum Teil behoben.
Vorschlag: „… oder soweit Sie sich zumutbar und nicht aussichtslos an einen Dritten halten können“.

### 5. Opfer, Bild 5: Nicht rechtskräftiges Urteil

`DiagrammOpfer.lean:249` (`zuerkannt`), `:330` (`k-vs-exek`). „Rechtskräftig zugesprochen?“ Nein: „Kein Vorschuss. Haben Sie ein
Urteil, treiben Sie das Geld damit ein (Exekution).“ Wer ein noch nicht rechtskräftiges Urteil hat, liest ein endgültiges „Kein“ und
den Rat zur Exekution. § 373a Abs 1 knüpft an die rechtskräftige Zuerkennung: Der Vorschuss kann später möglich sein.
Vorschlag: „Noch nicht rechtskräftig: abwarten, dann Antrag. Sonst …“.

## K3

6. **Selbstanzeige, Bild 1** (`DiagrammSelbstanzeige.lean:131`, `:182`): „Länderbezogener Bericht oder Meldung einer
   Steuergestaltung fehlt“ → „Keine Straffreiheit“, Ende. §§ 49b Abs 3, 49c Abs 4 schließen § 29 nur für diese Meldedelikte aus. Wurde
   zugleich Steuer verkürzt, kann dafür eine Selbstanzeige wirken. Ein Satz dazu.
7. **Opfer, Bild 12** (`DiagrammOpfer.lean:302`): Die Aufzählung zu § 85 StGB lässt „erhebliche Verstümmelung“ (Z 2) und die
   Genitalverletzung (Z 2a) aus; „etwa“ und „Entstellung“ decken den Verlust eines Glieds nicht sicher. Folge wäre 4 000 statt 8 000 Euro.
8. **Opfer, Bild 12, Betragskästen** (`DiagrammOpfer.lean:354`): „Einmalig 12 000 Euro.“ ohne „wenn auch Bild 9 und 10 passen“.
9. **Seite Opfer** (`site/opfer-diagramm.md:39`): „Sie dürfen Fragen ablehnen, die für Sie unzumutbar sind“. §§ 66a Abs 2 Z 2, 158 Abs 1
   StPO: nur Fragen nach Einzelheiten der Tat, deren Schilderung unzumutbar ist, oder nach dem höchstpersönlichen Lebensbereich.

## K4

10. Selbstanzeige, Bild 2 (`DiagrammSelbstanzeige.lean:141`): „schon zum Teil entdeckt“; Gesetz: „ganz oder zum Teil“.
11. Verweise: `k-keine` zeigt auf VStG § 55 statt TilgG § 1; `k-pb-nein` auf § 67 statt § 66b StPO; `k-jahr` (auch Zahlungsdaten,
    § 49e Abs 4) nur auf § 49a.
12. Vorstrafe, Bild 6 (`k-bes`): „Terror- und staatsfeindliche Delikte“; die Bescheinigung nach § 10 Abs 1e StRegG umfasst auch
    Völkermord, Verbrechen gegen die Menschlichkeit und Kriegsverbrechen.

## Pflichttabelle: entwarnende, verneinende und erlaubende Blätter

| Blatt | Aussage | Merkmale gefragt oder genannt? |
| --- | --- | --- |
| vorstrafe `k-keine` | keine Vorstrafe | ja: Schuldspruch, Strafverfügung, Ausland, Unterbringung; „weiß nicht“ eigen |
| `k-nochnicht` | Frist läuft nicht | ja (§ 2 Abs 1 samt Verjährung, gemeinnützige Leistung) |
| `k-ausland` | dort getilgt = hier getilgt | ja: Urkunde, Ausnahme Sexualtaten (§ 7 Abs 3, 4) |
| `k-weiter4` | keine Verlängerung | ja (10. Abschnitt, unbedingt oder Unterbringung, beendet, vor 1. 6. 2009) |
| `k-3`, `k-5j`, `k-5`, `k-10`, `k-15`, `k-15u` | Fristlänge | ja (§ 3 Abs 1, 2) |
| `k-getrennt` | jedes für sich | ja (§ 4 Abs 1) |
| `k-eigen` | jedes für sich | **nein**: Grundfrist des Sexualurteils (Befund 1) |
| `k-kurz` | verlängern nichts | ja (je Urteil 1 Monat, gemeinsame Tilgung genannt) |
| `k-getilgt` | in keiner Bescheinigung | ja (§ 1 Abs 5) |
| `k-sofort`, `k-spaet` | nicht in der Bescheinigung | ja (Monatsgrenzen, unter 21, 3 Jahre, „nicht getilgt“) |
| `k-nein-g` | nicht angeben | ja (§ 1 Abs 4; Ausland genannt); über `k-eigen` von Befund 1 betroffen |
| `k-keineang` | nicht angeben | ja (§ 6 Abs 5: Z 1 bis 3, 5, 6a; Zweifelsfälle „offen“) |
| selbstanzeige `k-kein29` | keine Straffreiheit | für das Meldedelikt ja; Steuer nicht genannt (6) |
| `k-jahr` | zu spät | ja (§§ 49a Abs 2, 49e Abs 4) |
| `k-leicht` | nicht strafbar bei leichtem Versehen | ja („sicher“, weder Absicht noch grob) |
| `k-weiter3`, `k-weiter4` | kein Sperrgrund, kein Zuschlag | ja (§ 29 Abs 3 lit a bis d, Abs 6) |
| `k-frisch`, `k-verfolg`, `k-entdeckt`, `k-zweit`, `k-pruefung` | zu spät | ja; `entdeckt` sprachlich (10) |
| `k-darlegen`, `k-weiter5`, `k-bezahlt` | kann wirken | ja, mit Vorbehalt der übrigen Bilder |
| `k-teil`, `k-nichts` | keine Straffreiheit | ja (§ 29 Abs 2) |
| `k-v1`, `k-v3`, `k-v5`, `k-v10` | Verjährungsfrist | ja (§ 31 Abs 2; Beginn in der Überschrift, Verlängerung im Kasten) |
| opfer `k-pb-nein` | keine Prozessbegleitung | **nein**: § 107c, Verleumdung (2) |
| `k-pb`, `k-pb-u14` | Anspruch, kostenlos | ja („soweit nötig“; kostenlos als Auskunft bezeichnet) |
| `k-pv-spaet` | zu spät | **nein**: frühere Erklärung (3) |
| `k-pv-nein` | ohne Erklärung kein Ersatz | ja |
| `k-vs-vog` | kein Vorschuss | ja („soweit“, § 373a Abs 6 Z 1; Z 2 nicht genannt) |
| `k-vs-exek` | kein Vorschuss | Rechtskraft nicht erklärt (5) |
| `k-vs-antrag` | Ausschlüsse | **nein**: zumutbare Verfolgung des Dritten (4) |
| `k-fort`, `k-fort-ger` | Fristen, keine Fortführung | ja (§§ 195, 196, 67 Abs 6) |
| `k-akte`, `k-einspruch`, `k-frei-antrag` | dürfen | ja (§§ 68, 491 Abs 6, 70) |
| `k-aus-bet`, `-rauf`, `-mitw`, `-sonst`, `-grob` | ausgeschlossen | ja (§ 8 Abs 1, 3), mit „im Zweifel beantragen“ |
| `k-aus-nein` | kein Ausschluss | ja für die verletzte Person |
| `k-vog-kreis` | keine Hilfe | ja (§ 1 Abs 1, 6, 7; Menschenhandel, EU-Antrag genannt) |
| `k-vog-tat` | keine Hilfe | ja (§ 1 Abs 1 bis 4, 8, 9; „im Zweifel“) |
| `k-frist-spaet` | Pauschale und Bestattung verloren | ja („in der Regel“; Minderjährige vorher gefragt) |
| `k-bestattung` | Anspruch, verloren nach 3 Jahren | ja (§§ 7, 10 Abs 1) |
| `k-p0`, `k-p-alt` | keine bzw. andere Pauschale | ja (§§ 6a, 16 Abs 10, 13) |
| `k-p2` bis `k-p12` | Betrag | § 85 verkürzt (7), Vorbehalt fehlt (8) |

## Fünf Punkte je Bild

(1) Merkmale vor Entwarnung oder Verneinung: Lücken in Vorstrafe Bild 5, Selbstanzeige Bild 1, Opfer Bilder 3, 4, 5, 12 (oben).
(2) Bezugsgröße: in Ordnung (je Urteil, je Abgabenanspruch, je Person, die Hilfe verlangt).
(3) Messgrößen: in Ordnung, außer der verkürzten Aufzählung zu § 85.
(4) „Weiß nicht“: führt in keinem geprüften Bild zur Entwarnung; wo nur zwei Pfeile stehen, sagt Frage oder Überschrift die
vorsichtige Seite.
(5) Einleitungen nennen nur vorhandene Bilder.

## Schwerpunkte, sonst ohne Befund

* TilgG §§ 1 bis 7: zum 30. 12. 2026, 1. 1. und 1. 6. 2027 wortgleich (Zwischenstände des Autors verglichen).
* FinStrG §§ 29, 31, VOG §§ 1, 2, 6a, 8, 9, 10, StPO §§ 66a, 66b, 67, 68, 70, 172, 373a, SPG § 38a, EO §§ 382b, 382c, 382e:
  2026 und 2027 wortgleich.
* Antrag nach dem Betretungsverbot (§ 38a Abs 10 SPG), Einspruch 4 Wochen (§ 491 Abs 6), Fortführung 14 Tage, VOG drei Jahre: richtig.
* StGB § 165 Abs 5 und § 393a StPO (neu): Kein Kasten handelt davon, kein Widerspruch.
* Stichprobe der „behobenen“ Punkte 1, 5, 8, 9, 16, 29, 33, 43: sieben im Code, 43 nur zum Teil (Befund 4).

## Nicht geprüft

* Kein Bau, kein Lean, keine Werkzeuge (`stellen`, `hinweise`, `vorpruefung`, Gate); SVG nicht als Grafik angesehen.
* Rechtsprechung nicht gesucht oder nachgelesen (auch OGH 9 Ob 90/24m und die VwGH-Zitate der Seite Vorstrafe nicht).
* Materialien zu § 4 Abs 4a TilgG nicht gelesen; Auskunft des Bundeskanzleramts nicht abgerufen.
* Vergleichssätze der drei Diagramm-Module und `TilgG/Anschluss` nur am Rand; `stand/`, `CORRECTIONS.md`, `PLAN.md` nur überflogen.
* StPO §§ 195, 196, 366, EO §§ 382d, 382f bis 382h, ABGB § 211 nicht an beiden Stichtagen verglichen; EO § 387, ZPO- und
  StVG-Verweise nicht geprüft.
