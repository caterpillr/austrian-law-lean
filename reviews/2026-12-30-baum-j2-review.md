# Review Thema J, Teil 2: Entscheidungsbäume Nachbarn

Stand: Branch `baum-j`, Commit `41262cb48`, gegen `origin/main`. Geprüft am 30. Dezember 2026.

Gelesen: die fünf Bilder `site/dot/nachbar-*.dot`, die fünf Seiten `site/nachbar*-diagramm.md`, `ABGB/DiagrammNachbar.lean`, `ABGB/BaumEigentum.lean`, die berührten Teile von `ABGB/Nachbarrecht.lean`. ABGB §§ 339, 364, 364a, 364b, 421, 422, 854 bis 858, 1319b, Art III ZivRÄG 2004 (BGBl I 91/2003), ZPO § 454, ForstG § 14, WRG § 39. Im Volltext: OGH 10 Ob 38/24x, Teile von 6 Ob 247/20x und OLG Innsbruck 5 R 66/25g. Sonst nur Rechtssätze. 4 Ob 41/16g und 4 Ob 196/07p habe ich nicht selbst gelesen.

Nichts geändert, nichts gebaut. §§ 364, 364a und 422 haben am 2.1.2027 dieselben Dokumentnummern wie am 30.12.2026: keine Änderung beim Nachbarrecht.

**Ergebnis: 0 × K1, 5 × K2, 6 × K3.**

K1 = falsche Aussage oder falscher Schluss. K2 = zu weit, nicht belegt oder irreführend. K3 = klein.

## K2

### 1. Äste: Kein Kasten sagt „nur bis zur Grenze“

`nachbar-aeste.dot`, Kästen `a-haelfte`, `a-selbst`, `a-offen`: „Sie dürfen schneiden, wenn Sie den Baum schonen.“

§ 422 Abs 1 (`NOR40045308`) erlaubt nur, die „in seinen Grund eindringenden Wurzeln“ zu entfernen und „die über seinem Luftraum hängenden Äste“ abzuschneiden. Die Grenze steht in keinem Kasten. Die Seite sagt nur, man dürfe den Nachbargrund nicht betreten.

Wer schadet sich: Wer mit der langen Säge vom eigenen Grund aus den Ast am Stamm abschneidet. Er haftet.

Vorschlag: „Sie dürfen abschneiden, was über Ihrem Grund hängt oder in Ihren Boden wächst, und den Baum schonen.“

### 2. Früchte: „sonst benützen“ fehlt

Seite Äste: „Ob Sie Obst von überhängenden Ästen pflücken oder herabgefallenes behalten dürfen, sagt § 422 nicht ausdrücklich.“

§ 422 Abs 1: „… die über seinem Luftraum hängenden Äste abschneiden **oder sonst benützen**.“ Die Seite zitiert diesen Halbsatz nirgends. Er spricht für ein Nutzungsrecht an den hängenden Ästen. Ob das das Obst einschließt, habe ich nicht belegt: Suchen des Autors in Rechtssätzen und Entscheidungstexten ohne Treffer, ebenso meine Suche nach „Überhangsrecht Früchte“. Die Materialien (RV 173 BlgNR 22. GP) habe ich nicht gelesen.

Vorschlag: „§ 422 erlaubt, die Äste über Ihrem Grund abzuschneiden oder sonst zu benützen. Ob dazu das Obst gehört, ist hier nicht geklärt.“

### 3. Lärm: Gesundheitsschädliches ist nicht ortsüblich

`nachbar-laerm.dot`, `i-mass` („mehr, als in dieser Gegend üblich ist?“, nein → `i-dulden`); Seite: „Wer in eine laute Gegend zieht, muss Vorhandenes meist hinnehmen.“

OGH 10 Ob 38/24x, Rz 31: Neu Zuziehende müssen Vorhandenes hinnehmen; „bei gesundheitsschädlichen Immissionen besteht eine Duldungspflicht aber nur, wenn … der Erwerb der Liegenschaft in Kenntnis der Gesundheitsschädlichkeit erfolgt“, weil solche Immissionen „nicht ortsüblich sind“ (RS0112502). Dieselbe Entscheidung: Bloßes Hinnehmen über Jahre macht eine Störung in der Regel nicht ortsüblich.

Wer schadet sich: Wer bei krankmachendem Lärm antwortet „nein, das ist hier so“, liest „Sie müssen das hinnehmen“.

Vorschlag: Vorfrage „Macht die Störung krank (ärztlich belegt oder messbar)?“, ja oder weiß nicht → „Offen: Gesundheitsschädliches ist grundsätzlich nicht ortsüblich. Messen lassen, beraten lassen.“ Auf der Seite den Satz zum Zuziehen um diese Ausnahme ergänzen.

Nicht geprüft: ob das auch gegen eine genehmigte Anlage (§ 364a) wirkt.

### 4. Genehmigte Anlage: Verstoß gegen Auflagen wird nicht gefragt

`i-anlage` (ja → `i-geld`: „meist nur Geld … kein Verbot“).

OGH 6 Ob 247/20x, Rz 16 f: Hält sich der Betreiber nicht an die Auflagen, entfällt die Einschränkung des § 364a. Dann gilt wieder § 364 Abs 2 (Unterlassung, wenn ortsunüblich und wesentlich). Der Verstoß allein genügt nicht.

Wer schadet sich: Der Nachbar eines Betriebs, der nachts trotz Verbot läuft. Er liest „nur Geld“ und klagt nicht auf Unterlassung.

Vorschlag: Frage „Hält der Betrieb sicher seine Auflagen ein?“, nein oder weiß nicht → „Offen: Dann kann doch ein Verbot möglich sein.“

### 5. Besitzstörung fehlt, und „Keine Frist“ ist zu weit

Seite Lärm: „**Keine Frist** im Gesetz für die Unterlassung.“ Die Besitzstörungsklage steht in keinem Bild und auf keiner Seite.

* § 339 ABGB: Niemand darf den Besitz eigenmächtig stören; der Gestörte kann „die Untersagung des Eingriffes“ verlangen.
* § 454 Abs 1 ZPO (`NOR12020595`): Die Klagen nach dem besonderen Verfahren sind „innerhalb dreißig Tagen anhängig zu machen …, nachdem der Kläger von der Störung Kenntnis erlangte“.
* OGH 10 Ob 38/24x, Rz 28: Bei Anlagen, die die Gegend prägen, kann eine über Jahre unbeanstandete Störung ortsüblich werden.

Wer schadet sich: Mieter und Eigentümer bei Parken, abgeschnittenen Ästen oder neuem Lärm. Sie warten und verlieren den schnellen Weg. Ob die Besitzstörungsklage bei Lärm durchgeht, habe ich an Judikatur nicht belegt (Rechtssatzsuche ohne Treffer).

Vorschlag: auf den Seiten Lärm und Äste: „Für eine rasche Besitzstörungsklage gelten 30 Tage ab Kenntnis (§ 454 ZPO). Nicht zuwarten.“ Und statt „Keine Frist“: „§ 364 nennt keine Frist. Langes Hinnehmen kann aber schaden.“

## K3

6. **Mieter-Kasten** (`i-mieter`, `l-mieter`): Der Weg „nein oder weiß nicht“ führt jeden Nicht-Eigentümer zu „Als Mieter …“. Fruchtnießer oder Bauberechtigte sind nicht Mieter. Bei Ästen (`a-eig`) ist „Mit- oder Wohnungseigentum“ nicht genannt, beim Licht schon. Vorschlag: „Nicht Eigentümer: als Mieter …; sonst beraten lassen.“
7. **Zäune, Hecken, Mauern auf der Grenze** (§§ 854 bis 858): kommen nirgends vor. § 854 vermutet gemeinsames Eigentum auch für Hecken, § 858 regelt die Einfriedung rechts vom Haupteingang. Ein Satz auf der Übersichtsseite und bei `b-stamm` („Hecke auf der Grenze“) genügt. § 364b (Vertiefung) fehlt ebenso.
8. **Grenzbaum, Gefahr:** `b-gemein`, `b-nachbar` und `b-unklar` sagen „nicht fällen“, ohne Weg bei Gefahr. Vorschlag: „Droht Gefahr, sofort den anderen verständigen, notfalls die Feuerwehr.“ § 1319b steht auf der Seite.
9. **Schutzfrage bei Ästen:** `a-schutz` sagt „Gemeinde gefragt“. Für Wald ist nicht die Gemeinde zuständig; § 14 Abs 1 ForstG verbietet das Beseitigen, wenn der Wald sonst durch Wind oder Sonnenbrand offenbar gefährdet ist. Vorschlag: „Gemeinde, bei Wald die Bezirkshauptmannschaft“. Auch die Brutzeit der Vögel nennen.
10. **Kästen im Einstieg:** „Bild zum Zurückschneiden“ usw. verlinken auf das Lean-Modul, nicht auf die Seite des Bildes. Die Seite hat die Links darunter. Vorschlag: „Siehe unten: …“.
11. **Sätze:** `aeste_wie_modell` ruft `schnittErlaubnis` mit festen Werten auf; das Ergebnis des Modells hängt dort nicht von den Antworten ab. `licht_wie_modell` sagt nur „≠ nein“. Der Seitentext „Die Sätze vergleichen das Bild mit dem Modell“ ist damit für diese beiden schwächer, als er klingt.

## Antworten auf die Fragen des Auftrags

* **Früchte:** Fund 2.
* **Gesundheitsgefahr:** Fund 3 (bestätigt, 10 Ob 38/24x).
* **Besitzstörung:** Fund 5.
* **„nein → hinnehmen“ ohne Hinweis auf die Wertung:** Die Seite sagt „Beides beurteilt das Gericht im Einzelfall“, `i-wertung` fängt die Unsicheren auf. Kein eigener Fund.
* **Bälle, Steine, Tiere, Erschütterung, Strahlung, Baulärm, Rauchen, Wärmepumpe:** „und Ähnliches“ deckt sie im Start ab; Erschütterung steht im Gesetz. Judikatur dazu nicht geprüft. Oberflächenwasser: Die Seite nennt Geländeänderungen; § 39 WRG (kein willkürliches Ändern des Abflusses) könnte dazu genannt werden, kein Fund.
* **§ 364a genau:** `i-geld` sagt „meist nur Geld“ und „prüfen lassen“; das passt zum Wortlaut. Die Haftung ohne Verschulden und die Frist habe ich nicht geprüft. Überschreiten der Genehmigung: Fund 4.
* **Schlichtung, Art III Abs 1 bis 4:** Bild, Seite und `klageLichtZulaessig` passen. „Drei Monate“ entspricht dem OLG Innsbruck 5 R 66/25g (13.10.2025): Die Klage wurde zurückgewiesen, die fehlende Antwort des Nachbarn ersetzt die Bestätigung nicht. Die Kostentragung und die Bestätigung stimmen mit Z 3 und 4. Für Laub, Nadeln und Wurzeln gilt Art III nicht, er nennt nur § 364 Abs 3.
* **Öffentliches Recht:** § 364 Abs 3 Satz 2 (Baumschutz bleibt unberührt) steht beim Licht nicht; kein Fund, weil die Klage kein Fällen erlaubt, das sagt das Bild nicht.
* **Äste, Kosten:** „die Hälfte der notwendigen Kosten“ und „offenbar droht“ entsprechen § 422 Abs 2. Eine Ankündigungspflicht steht nicht im Gesetz; die Seite rät zum Reden.
* **Mieter mit Garten:** „Nicht selbst schneiden“ ist die vorsichtige Seite (§ 422 nennt nur den Eigentümer). RS0010652 und RS0010655 (nur Rechtssätze) tragen `i-mieter`.
* **Beide Rollen:** Das Startbild führt nur den Gestörten. Die Seiten haben je einen Absatz für die andere Seite (Licht, Lärm, Äste). Kein Fund.
* **Zaun und Mauer, § 858:** Fund 7.

## Richtig befunden

* § 421: Stamm entscheidet, Grenzbaum gemeinsam; `baumBaum` und `grenzbaum_wie_modell` stimmen.
* § 364 Abs 2 und 3: Die Hürden (ortsüblich und wesentlich; unzumutbar) und „unmittelbare Zuleitung“ sind richtig wiedergegeben.
* Licht: nur verwurzelte Pflanzen (RS0130046), keine Bauten (RS0129852), Tageslicht (RS0125402), ältere Bäume erfasst (RS0122469, RS0122471).
* Äste: kein Beseitigungsanspruch (RS0011093), nicht zurückwerfen (RS0130614), Sorgfalt (RS0130854), Wurzelschäden (RS0129246). Alles nur Rechtssätze.

## Nicht geprüft

* Materialien zum ZivRÄG 2004, 4 Ob 41/16g und 4 Ob 196/07p im Volltext.
* RS0010685 und RS0010668 nur in der Wiedergabe im Kopf von `Nachbarrecht.lean`.
* Baumschutzgesetze der Länder, Lärmverordnungen, Verwaltungsrecht.
