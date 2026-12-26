# Review: Grundverkehr, Ausbau Oberösterreich und Burgenland (Module `Erwerber` und `Zwangsversteigerung`)

**Urteil: nicht so mergen.** Mehrere Funktionen geben ein falsches Rechtsergebnis, weil eine Voraussetzung oder
Ausnahme des Textes fehlt. K1: 3, K2: 5, K3: 5.

Geprüft: `OoeGVG/Erwerber`, `OoeGVG/Zwangsversteigerung`, die Ergänzung in `OoeGVG/Genehmigung`, `BglGVG/Erwerber`,
`BglGVG/Zwangsversteigerung`, `Grundlagen/GrundverkehrNeutermin` und die Fragen zu beiden Ländern in
`Fragen/GrundverkehrAusbau`. Kärnten und Niederösterreich sind nicht Teil dieses Reviews. Normtexte: RIS, Fassung
26. 12. 2026, für Oö. § 4 auch die Fassung ab 1. 1. 2027. Die eigenen Antworten wurden vor den Modellen notiert; beim
ersten Blick in die Fragendatei waren einzelne Ergebniszeilen mit sichtbar.

## Befunde

### K1: falsches Rechtsergebnis

**1. Anteilserwerb: die Rechtsform fehlt, ein Aktienkauf kommt als genehmigungspflichtig heraus.**
`BglGVG/Erwerber.lean`, `anteilGenehmigungspflichtig` und Befund ‚Ein Anteil genügt‘; `OoeGVG/Erwerber.lean`,
`Anteil` und `anteilsgenehmigung`.
Bgld. § 4 Abs 1 Z 5 nennt nur „Gesellschaften mit beschränkter Haftung, eingetragenen Erwerbsgesellschaften oder
Personengesellschaften des Handelsrechts“ (Z 6: Stiftungen und Fonds). Oö. § 1 Abs 2 Z 6 nennt Gesellschaften mit
beschränkter Haftung, eingetragene Personengesellschaften, andere rechtsfähige Personengemeinschaften und
Genossenschaften. Die Aktiengesellschaft steht in keiner der beiden Aufzählungen. Keine Eingabe und keine Annahme
hält die Rechtsform fest (`grundOderAnspruch`: ‚Die Gesellschaft …‘).
Gegenbeispiel: eine Aktie einer AG mit Weingärten im Burgenland: `some true`, nach Z 5 nicht erfasst. Der Befund
‚Jeder Erwerb eines Anteils an einer Gesellschaft mit solchem Grund bedarf der Genehmigung‘ ist damit weiter als der
Text.
Vorschlag: Rechtsform als Eingabe (oder Pflichtfeld ‚erfasste Gesellschaft‘), Befund auf die genannten Formen
beschränken.

**2. Bgld. Pfandrecht: die Ausnahmen des § 5 fehlen.**
`BglGVG/Erwerber.lean`, `pfandGenehmigungspflichtig`.
§ 4 Abs 1 verlangt die Genehmigung nur, „soweit nicht die Voraussetzungen des § 5 vorliegen“; das gilt auch für Z 7.
`anteilGenehmigungspflichtig` hat dafür die Eingabe `ausnahme`, die Pfandfunktion nicht.
Gegenbeispiel: ein nutzungsberechtigter Ehegatte erhält ein Pfandrecht (§ 5 Abs 1 Z 1, bei Erbenstellung in jeder
Lesart): `pfandGenehmigungspflichtig … true false false = some true`, richtig ist genehmigungsfrei. Ebenso beim
Miteigentümer (Z 8).
Vorschlag: `ausnahme` wie beim Anteil.

**3. Oö. Kaufanbot: zwei Voraussetzungen fehlen, `untersagenAbs3` sagt `ja`.**
`OoeGVG/Erwerber.lean`, `Anbot`, `anbotTaugt`, `untersagenAbs3`.
a) § 5 Abs 4: „Ein Kaufanbot gemäß Abs. 3 muss mindestens bis einen Monat nach Rechtskraft der Entscheidung der
Behörde über den ursprünglichen Rechtserwerb verbindlich sein.“ `Anbot` hat keine Bindung, `bindungGenuegt` wird von
keiner Funktion verwendet. Ein Anbot, das nur eine Woche bindet, führt zur Untersagung.
b) § 5 Abs 3 Z 2: der Siedlungsfonds muss das Anbot „in Erfüllung seiner Aufgaben nach § 16 Abs. 1 lit. a Oö. LSG
1970“ vorlegen. Dafür gibt es weder Eingabe noch Annahme.
Vorschlag: zwei Wertungen im `Anbot` (oder an `untersagenAbs3`), in `anbotTaugt` einrechnen, je ein Gegenbeispiel.

### K2: zu weit oder still entschieden

**4. § 4 Abs 8, letzter Satz fehlt.**
`OoeGVG/Erwerber.lean`, Zitat ‚§ 4 Abs 8‘, `anteilsgenehmigung`, `anteil_zwei_hektar_fuenfzehn_prozent`.
Der Absatz endet mit „Abs. 1 bis 7 und § 5 gelten sinngemäß.“ Das Zitat bricht davor ab, ohne als Auszug bezeichnet zu
sein. Damit kommen die Ausnahmen des § 4 Abs 1 (etwa lit d, nahe Angehörige beim ganzen Betrieb) sinngemäß in
Betracht. Das Modell hat keine Eingabe dafür und sagt bei Mehrheitserwerb fest `ja`; auch ‚Nicht modelliert‘ nennt den
Satz nicht. Wie weit die sinngemäße Geltung reicht, ist offen.
Vorschlag: Satz ins Zitat, Eingabe `ausnahme : Wertung` (oder ausdrückliche Annahme im Kopf, im Docstring und beim
Befund).

**5. Oö. Bekanntmachung: das Absehen nach § 5 Abs 2 kommt nicht vor.**
`OoeGVG/Erwerber.lean`, `bekanntmachungNoetig` und ‚Nicht modelliert‘.
§ 5 Abs 2: Der Vorsitzende „kann von einer Bekanntmachung gemäß Abs. 1 absehen“, wenn eine Versagung nach § 4 Abs 6
oder eine Genehmigung nach § 4 Abs 5 anzunehmen ist. Die Funktion hat dafür keine Eingabe und sagt trotzdem
`some .ja`, während `untersagenAbs3` mit `abs2Fall` denselben Fall kennt. Außerdem steht unter ‚Nicht modelliert‘
‚Abs 2 ist eine Befugnis, keine Pflicht‘; Satz 2 („ist die Bekanntmachung unverzüglich nachzuholen“) ist eine Pflicht.
Vorschlag: `abs2Fall` auch hier; bei `ja` kein festes `ja`. Den Satz im Kopf auf Abs 2 Satz 1 beschränken.

**6. Frage zum Minderheitsanteil: ‚Nein‘ gilt nicht für Ausländer.**
`Fragen/GrundverkehrAusbau.lean`, `ooe_minderheit`.
Gefragt ist, ob eine Genehmigung nötig ist. § 8 Abs 3a verlangt sie, wenn „mit dem Erwerb die Anteilsmehrheit an der
Gesellschaft, Personengemeinschaft oder Genossenschaft durch Ausländerinnen bzw. Ausländer erlangt oder erworben
wird“. Gegenbeispiel: Ausländer halten 20 %, eine Ausländerin kauft 40 % dazu. Sie selbst erlangt nicht die Mehrheit,
die Genehmigung ist dennoch nötig.
Vorschlag: Frage oder Antwort auf Inländer beschränken (‚nach § 4‘ allein genügt nicht, weil die Frage allgemein nach
der Genehmigung fragt).

**7. Person zur Aufstockung ohne Kaufanbot: offene Lesart fest verdrahtet.**
`OoeGVG/Erwerber.lean`, ‚Lesarten‘ (1), `untersagenAbs3`.
Z 1 nennt selbst kein Anbot. § 5 Abs 1 verlangt aber den Hinweis auf „die Möglichkeit ein verbindliches Kaufanbot gemäß
Abs. 3 zu legen“, und „Verspätete Anbote sind nicht zu berücksichtigen“ steht am Ende des Abs 3. Die Gegenlesart ist
also vertretbar. Das Modell sagt `.ja` ohne jedes Anbot; kein Satz zeigt den Unterschied.
Vorschlag: Eingabe mit Voreinstellung `.offen` oder `.offen` ohne Anbot, sonst ein Satz mit beiden Lesarten.

**8. Oö. Versteigerung: ‚auch wenn die Behörde ihren Erwerb versagt hatte‘ ist nicht bewiesen.**
`OoeGVG/Zwangsversteigerung.lean`, Befund ‚Ohne Bieter fällt der erste Zuschlag nicht weg‘.
Weder `neutermin` noch `ohne_bieter_erster_zuschlag` hat eine Eingabe zur Versagung. Der Wortlaut des § 21 Abs 5 trägt
die Aussage, steht aber in Spannung zu § 20 Abs 1 (Zuschlag wird erst bei Vorliegen der Eintragungsvoraussetzung nach
§ 16 Abs 1 wirksam); das wird nicht erwähnt.
Vorschlag: den Satz als Wortlautfrage unter `## Spannungen` führen oder mit dieser Einschränkung schreiben.

### K3: kleiner

**9. Falsche Grundlage der Monatsfrist.** `OoeGVG/Erwerber.lean`, ‚Lesarten‘ (2): Nach § 31 Abs 1 Oö. GVG gilt das AVG,
also § 32 Abs 2 AVG und nicht § 902 ABGB sinngemäß. Am Ergebnis ändert das nichts. Offen ist weiter nur, ob das Anbot
ein Anbringen ist, auf das § 33 AVG passt.

**10. Veraltete ‚Nicht modelliert‘ in den früheren Modulen.** `BglGVG/Genehmigung` (§ 4 Abs 1 Z 5 bis 7, Abs 3 Z 3,
‚Z 3 (Großbetrieb) ist nicht modelliert‘), `BglGVG/Verfahren` (§ 22 Abs 5 bis 7), `OoeGVG/Genehmigung` (§ 4 Abs 3, 4
und 8, § 5), `OoeGVG/Verfahren` (§ 21 Abs 5 und 6). Vorschlag: auf die neuen Module verweisen.

**11. Geltungsbereich und Reichweite.** Die Erstreckung auf die freiwillige Feilbietung (Oö. § 23, Bgld. § 24) fehlt
unter ‚Nicht modelliert‘ beider `Zwangsversteigerung`-Module. Der Befundtitel ‚Nur im Burgenland …‘
(`BglGVG/Zwangsversteigerung.lean`) gilt nur im Vergleich der vier genannten Länder; so sollte er lauten.

**12. Ungeprüfte Eingaben.** `terminAbzuberaumen` kennt das Versäumnis nach § 22 Abs 7 nicht und sagt auch dann
`some true`, während `neutermin` für denselben Fall `offen` sagt. `agrarstrukturGrund` nimmt eine Entscheidung vor dem
Abschluss an (Abschluss 1. 3. 2027, Entscheidung 1. 1. 2026, Wertung `ja`: `some .ja`).

**13. Frage zum Bruder.** `bgld_bruder`: ‚Sie erben nicht‘ ist nicht dasselbe wie ‚Sie sind nicht sein unmittelbarer
gesetzlicher Erbe‘ (bei einem Kauf unter Lebenden erbt noch niemand). Vorschlag: etwa ‚Ihr Bruder hat eigene Kinder‘.
Die Antwort ‚offen‘ ist vertretbar; zu § 5 Abs 1 Z 1 wurde kein Rechtssatz gefunden (LVwG und VwGH, Suchworte
‚Burgenländisches Grundverkehrsgesetz UND gesetzlicher Erbe‘, beim VwGH auch in den Entscheidungstexten: 0 Treffer).

## Gegenprobe zum Prüfblatt

**Als wirkungslos eingestufte Bestimmungen, nachgelesen:**
* Oö. § 1: nicht ohne Wirkung. Abs 2 Z 6 bestimmt die erfassten Rechtsformen (Fund 1), Abs 3 nimmt Erwerbe ganz aus.
* Oö. § 31: nicht ohne Wirkung für die Frist, Abs 1 ordnet das AVG an (Fund 9).
* Bgld. § 6: Abs 1 genehmigt Käufe „ungeachtet des § 4“ und geht damit auch dem Untersagungsgrund des § 4 Abs 3 Z 3
  vor, soweit Abs 2 und 4 nicht entgegenstehen. `BglGVG.Verfahren.genehmigungWegenUnabwendbarkeit` bildet das ab; der
  Docstring von `untersagungZ3` (‚jedenfalls zu untersagen‘) sollte darauf verweisen.

**Wiederholte Rechtsprechungsabfrage** (Oö. § 5, LVwG, Suchworte ‚Oö. Grundverkehrsgesetz UND Kaufanbot UND
Aufstockung‘): ein Treffer wie angegeben, LVwG Oberösterreich 15. 12. 2015, LVwG-550700/6/Fi/MD, gelesen. Er sagt: Ist
weder ein Versagungsgrund nach § 4 Abs 6 erfüllt noch eine Genehmigung nach § 4 Abs 5 zu erwarten, ist das Verfahren
nach § 5 zwingend durchzuführen; das Verwaltungsgericht kann es nicht selbst führen. Das passt zu Fund 5 und eignet
sich als Rechtsprechungssatz (zur damaligen Fassung des § 5).

## In Ordnung

Die Schwellen (5.000 m², 2 ha, 15 %, 150 000 Euro, acht Monate in beiden Jahren, drei Jahre Lebensgemeinschaft) und
ihre Richtung stimmen. Die ‚jedenfalls‘-Regel des Oö. § 4 Abs 3 und 4 sagt nie `nein`. `zahlenderInteressent` hält das
‚oder‘ und ‚und‘ des Bgld. § 4 Abs 3 Z 3 richtig offen. Die Ausgänge der erneuten Versteigerung samt Antragserfordernis
im Burgenland entsprechen dem Text. Die Wortlaut-Zitate wurden von Hand verglichen (Ausnahme: Fund 4).

Inoffiziell, keine Rechtsauskunft.

## Erledigung

| Fund | Was geändert ist |
|---|---|
| 1 | Rechtsform als Eingabe: `Traeger` (Bgld) und `Rechtsform` (OÖ); Aktiengesellschaft kommt nicht mehr als genehmigungspflichtig heraus. Befund auf die genannten Formen beschränkt. |
| 2 | `pfandGenehmigungspflichtig` hat die Eingabe `ausnahme` (§ 5). |
| 3 | `Anbot` um `bindungGenuegend` (§ 5 Abs 4) und `inAufgabenerfuellung` (§ 5 Abs 3 Z 2) ergänzt, je ein Gegenbeispiel. |
| 4 | Letzter Satz des § 4 Abs 8 zitiert; `anteilsgenehmigung` hat die Eingabe `ausnahme : Wertung`; Hinweis auf § 8 Abs 3a. |
| 5 | `bekanntmachungNoetig` fragt `abs2Fall` und sagt dann `offen`; Kopf berichtigt. |
| 6 | Frage auf österreichische Erwerber und eine GmbH beschränkt. |
| 7 | Ohne eigenes Anbot der Person nach Z 1 sagt `untersagenAbs3` `offen`; Lesart im Kopf, beide Fälle als Beispiel. |
| 8 | Befund gekürzt; Verhältnis zu § 20 Abs 1 als Wortlautfrage unter ‚Spannungen‘. |
| 9 | Frist auf § 32 Abs 2 AVG gestützt. |
| 10 | In den vier früheren Modulen Verweis auf die neuen Module. |
| 11 | Freiwillige Feilbietung unter ‚Nicht modelliert‘; Befundtitel auf die vier Länder beschränkt. |
| 12 | `terminAbzuberaumen` kennt das Versäumnis (`offen`); `agrarstrukturGrund` gibt `none` für eine Entscheidung vor dem Abschluss. |
| 13 | Frage zum Bruder umformuliert; Verweis auf § 6 Abs 1 im Docstring von `untersagungZ3`. |

Die Entscheidung LVwG-550700/6/Fi/MD ist nicht als Rechtsprechungssatz eingearbeitet (Fassung vor 2024).
