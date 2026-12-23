# Review PR #1310: FinStrG Paket 5 (§§ 75 bis 88, § 181)

Umfang: `git diff c455d541 HEAD`. Nur gelesen, nichts gebaut.

**Ergebnis: K1: 1, K2: 6, K3: 4, K4: 9.** K1 und K2 sollten vor dem Merge behoben werden.

Pfade relativ zu `AustrianLawLean/`.

## K1 (falsches Rechtsergebnis)

### K1-1 Meldepflicht ohne die Ausnahme des § 80 Abs 1
`FinStrG/Einleitung.lean:72-73` (`meldepflichtig`, `.bundesfinanzverwaltung => true`), Doc Zeile 71, Kopf Zeile 8.

Norm: „Die Behörden und Ämter der Bundesfinanzverwaltung haben, wenn sich innerhalb ihres dienstlichen Wirkungsbereiches ein Verdacht auf das Vorliegen eines Finanzvergehens ergibt, hievon die gemäß § 58 zuständige Finanzstrafbehörde zu verständigen, soweit sie nicht selbst als solche einzuschreiten haben.“

Die Funktion antwortet auch dann `true`, wenn das Amt selbst als Finanzstrafbehörde einschreitet (Amt für Betrugsbekämpfung, Zollamt). „innerhalb ihres dienstlichen Wirkungsbereiches“ fehlt ebenfalls. Beides steht nicht unter „Nicht modelliert“. Das Kopfzitat bricht genau vor der Ausnahme ab.

Vorschlag: zwei Eingaben (`imWirkungsbereich`, `selbstFinanzstrafbehoerde`) mit je einem Beispiel.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 Nach Verfahrensende „keine Beschuldigtenrechte (Akteneinsicht)“, § 79 sagt das Gegenteil
`FinStrG/Beteiligte.lean:88-89` und Theorem 92-96: `hatBeschuldigtenrechte ⟨true, false, true, true⟩ = false`. Das Doc zählt ausdrücklich „Verteidiger, Schweigen, Akteneinsicht“ auf.

Norm § 79 Abs 1: Einsicht „in jeder Lage des Verfahrens und auch nach dessen Abschluss“. So rechnet `akteneinsicht` auch, und der Kopf zitiert es.

Vorschlag: „Akteneinsicht“ aus dem Doc streichen und auf `akteneinsicht` verweisen (auch nach Abschluss), oder die Funktion entsprechend benennen und einschränken.

### K2-2 `folge`: offener Absehensgrund wird zu `einleiten`
`FinStrG/Einleitung.lean:129` (`grundZumAbsehen p = .ja`), Theorem 147.

Norm § 82 Abs 3: „Von der Einleitung eines Strafverfahrens hat sie nur dann abzusehen …, a) wenn die Tat mangels ausreichender Anhaltspunkte voraussichtlich nicht erwiesen werden kann, b) wenn die Tat kein Finanzvergehen bildet, …“

`offen` heißt laut Struktur „Es steht nicht fest“. Für lit a, b, d, e und für lit c außerhalb der Selbstanzeige wird daraus ein sicheres `einleiten`; `verdacht := .offen` ergibt dagegen `.offen`. Belegt ist nur die Selbstanzeige (VwGH 2010/16/0073, RS 4).

Vorschlag: offener Grund ergibt `.offen`, außer beim Selbstanzeige-Grund (eigenes Feld). Oder die Verallgemeinerung als Lesart mit Gegenlesart unter `## Auslegung`.

### K2-3 Höchstdauer sieht die Sicherheit nicht
`FinStrG/Untersuchungshaft.lean:213-217`, `221-224`.

`untersuchungshaft` rechnet bei geleisteter Sicherheit: Die Fluchtgefahr trägt die Haft nicht mehr (§ 88 Abs 2), es bleibt z. B. Verdunkelung. `hoechstdauerMonate` nimmt nur `Haftgruende` und gibt für denselben Fall weiter `some 2`. Die Haft, die dann nur noch auf Verdunkelung beruht, darf nach dem Modell zwei Monate dauern.

Norm § 87 Abs 4: „Sie darf einen Monat, bei Fluchtgefahr zwei Monate nicht übersteigen.“

Vorschlag: `Haftlage` übergeben und für diesen Fall `none` bzw. `offen` mit beiden Lesarten; Beispiel dazu.

### K2-4 „Eine Höchstdauer wird nicht verlängert“ ohne Beleg und ohne Gegenlesart
`FinStrG/Untersuchungshaft.lean:220` (nur Doc-Kommentar).

Gegenlesart aus dem Gesetz: § 56 Abs 2 FinStrG: „Für … Fristen … gelten, soweit dieses Bundesgesetz nicht anderes bestimmt, die Bestimmungen des 3. Abschnittes … der Bundesabgabenordnung sinngemäß.“ § 108 Abs 3 BAO: „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag … als letzter Tag der Frist anzusehen.“ `StPO/HaftHoechstdauer.lean` führt die vergleichbare Verschiebung als `offen`.

Das Ergebnis des Autors (keine Verlängerung der Haft) halte ich für die bessere Lesart. Nach der Fristenregel muss sie aber als Lesart mit Gegenlesart genannt sein, und ein Fristende am freien Tag gehört in die Beispiele (mit Kommentar; der 4. April 2026 ist ein Samstag).

### K2-5 § 86 Abs 2 nur für die Untersuchungshaft: nicht als Auslegung geführt
`FinStrG/Untersuchungshaft.lean:126,130-132` und Befund Zeile 41. Der PR-Text führt das unter „Auslegungen“, im Modul fehlt der Punkt unter `## Auslegung`, und eine Gegenlesart steht nirgends.

Gegenlesart: § 86 Abs 2 sagt „Fluchtgefahr ist jedenfalls nicht anzunehmen“, ohne „für die Untersuchungshaft“. Nach § 85 Abs 4 ist freizulassen, wenn „kein Grund zu seiner weiteren Verwahrung vorhanden ist“. Zudem gilt Art 1 Abs 3 PersFrBVG.

`festnahme` gibt heute für eine Person mit festem Wohnsitz und geordneten Verhältnissen allein wegen Fluchtgefahr sicher `mitBescheid`.

Vorschlag: unter `## Auslegung` mit Beispiel aufnehmen und für diese Lage `offen` ausgeben.

### K2-6 Sicherheit verfällt und wird zugleich frei
`FinStrG/Untersuchungshaft.lean:282`, Befund 44, Beispiel 291: `verfaellt {gefluechtet, festgenommen} = true` und `wirdFrei {…} = true`.

Norm § 88 Abs 5: „Die Sicherheitssumme ist … mit Bescheid für verfallen zu erklären, wenn der Beschuldigte flüchtet oder sich verbirgt …“. Abs 7: „… wird, sofern sie nicht bereits nach Abs. 5 für verfallen erklärt wurde, frei, … b) wenn der Beschuldigte gemäß Abs. 6 festgenommen wurde“.

Der Befund („bekommt die Sicherheit zurück“) folgt dem Wort „bereits“. Die Gegenlesart fehlt: Abs 5 verpflichtet zum Verfallsbescheid („ist … zu erklären“), und lit b meint die Festnahme nach Abs 6 bei Fluchtanstalten oder neuen Umständen, nicht nach vollzogener Flucht. Außerdem setzt das Modell „festgenommen“ mit „gemäß Abs. 6 festgenommen“ gleich.

Vorschlag: für gefluechtet ∧ ¬verfallenErklaert `offen`, Lesart und Gegenlesart im Modul.

## K3 (fehlende Prüfung oder Regel)

### K3-1 Regeln, die weder modelliert noch unter „Nicht modelliert“ genannt sind
* § 84 Abs 2: „Der Verteidiger darf sich an der Vernehmung beteiligen …“; „Während der Vernehmung darf sich der Beschuldigte nicht mit dem Verteidiger über die Beantwortung einzelner Fragen beraten.“; Begründung „sogleich oder innerhalb von 24 Stunden“; „Gegen die Absehung … ist eine Beschwerde an das Bundesfinanzgericht zulässig.“ Das ist für Laien wichtig.
* § 78 Abs 1 Satz 3 (Beschwerde § 152) und Abs 2 Satz 2 („abgesondertes Rechtsmittel zulässig“).
* § 77 Abs 3 Satz 2, Abs 3a Satz 2: Entscheidung unverzüglich, Beigebung „stets vor der Vernehmung“.
* § 85 Abs 4 Satz 1: „unverzüglich … vorzuführen und … ohne unnötigen Aufschub … zu vernehmen“ (bis 17. April 2024: „spätestens aber binnen 24 Stunden nach der Übergabe“).
* § 86 Abs 1 Satz 1, § 87 Abs 1: Wer die Untersuchungshaft verhängt (Vorsitzender eines Spruchsenates), Bescheid, „binnen 24 Stunden auch schriftlich zuzustellen“.

### K3-2 `festnahme` ohne Verhältnismäßigkeit
`FinStrG/Untersuchungshaft.lean:127-133`: `ohneBescheid`/`mitBescheid` ohne weitere Bedingung, bei frischer Tat ohne jeden Zweck.

Art 1 Abs 3 PersFrBVG: „die persönliche Freiheit darf jeweils nur entzogen werden, wenn und soweit dies nicht zum Zweck der Maßnahme außer Verhältnis steht.“ Zum Vergleich § 170 Abs 3 StPO. Weder Eingabe noch Vorbehalt.

Vorschlag: `Wertung`-Eingabe oder Vorbehalt im Doc und unter „Nicht modelliert“.

### K3-3 Einleitungsbescheid vor 2008 fehlt
`FinStrG/Einleitung.lean:17,35,169`: `none` vor 2008, „das Gesetz sagte zur Form nichts“. Der Wortlaut stimmt (`NOR12043114`). Die Rechtsprechung behandelte die Einleitung wegen eines vorsätzlichen Vergehens aber als Bescheid: VwGH 92/13/0036 (RS 1, die Entscheidung zitiert das Modul selbst für etwas anderes), 90/14/0088 („erstinstanzlicher Einleitungsbescheid“). Das gehört unter `## Rechtsprechung`; der Befund sollte nicht nahelegen, der Bescheid beginne erst 2008. § 265 Abs 1p Satz 3 (am 1. Jänner 2011 anhängige Rechtsmittel) fehlt ebenfalls.

### K3-4 Zeitliche Grenzen und Grenztests
* `mittelZulaessig`, `belehrungVollstaendig` („seit 2008“ im Doc), `verfallsbeteiligt`, `verfaellt`/`wirdFrei`, `hoechstdauerMonate` haben keinen Tag. `freiheitsentzugMoeglich`, `festnahme`, `untersuchungshaft`, `akteneinsicht`, `berufZugelassen` antworten für beliebig alte Tage. Die Module sagen nicht, ab wann sie gelten.
* Höchstdauer ohne Monatsende-Beispiel (31. Jänner, 31. Dezember) und ohne ausdrückliches Beispiel für einen freien Tag.

## K4 (Text)

### K4-1 VwGH 97/16/0227 überzeichnet
`FinStrG/Untersuchungshaft.lean:29`: „Eine Flucht nach der Tat genügt einen Monat später nicht, wenn der Beschuldigte hier geordnet lebt und wohnt.“

Im Volltext: Das Verlassen des Amtsplatzes „ließ aber … nicht zwingend auf eine Fluchtgefahr … schließen“, weil davon auszugehen war, dass er sich danach unbehelligt an seiner Wohnanschrift aufhielt. Geordnete Verhältnisse hat der VwGH nicht festgestellt; er rügt, dass die Behörde das Vorbringen dazu (§ 86 Abs 2) übergangen hat.

Vorschlag: genau so wiedergeben. Das Übrige stimmt (Begehungsgefahr, gelindere Mittel).

### K4-2 ErläutRV 1190 Zu Z 4 sagt weniger
`FinStrG/Einleitung.lean:42`: Fehlende Belehrung oder unterlassenes Zuwarten sei „bei der Beweiswürdigung zu berücksichtigen“. Dort steht nur: „Erkennt das Bundesfinanzgericht, dass das Absehen von der Beiziehung ungerechtfertigt war, wird dies im Zuge der Beweiswürdigung entsprechend zu berücksichtigen sein.“ Zur Belehrung und zum Zuwarten steht nichts davon da.

Ergänzung möglich (Zu Z 5): Eine Zuwarteregelung außerhalb der Festnahme hielten die Materialien wegen der Ladung für entbehrlich. Das stützt das `none` vor 2026. Dass die Ausnahme des § 84 Abs 2 auch nach der Fassung 2024 bei Festgenommenen gilt (Zeile 219), ist eine Lesart: § 85 Abs 4 nennt heute keine.

### K4-3 „Nicht gefunden“ zu § 79 Abs 2 missverständlich
`FinStrG/Beteiligte.lean:36`: Mit „§ 79 Abs 2 FinStrG“ in den Entscheidungstexten finden sich VwGH 94/15/0046 (Anzeige wegen Drohungen zu Recht ausgenommen), 95/14/0120 (Ausschluss eines Berichts, auf den der Bescheid verweist, als Verfahrensfehler; Fundstelle vor Übernahme im Volltext einordnen) und 90/14/0088. Zu den internen Schriftstücken sagen sie in den gelesenen Stellen nichts.

Vorschlag: „zu den internen Schriftstücken nicht gefunden“ und die Fälle nennen. Die Übertragung aus Ro 2017/15/0021 (Rn 32 und RS 6, § 90 Abs 2 BAO wortgleich) ist sonst tragfähig und als Lesart gekennzeichnet.

### K4-4 Einordnung weiterer Entscheidungen
* AW 91/14/0019 (`Untersuchungshaft.lean:33`): Beschluss über aufschiebende Wirkung, Satz zu § 86 Abs 2 am Rand. Das dazusagen.
* 0151/54 (`Beteiligte.lean:22`): Entscheidung von 1956, also vor dem FinStrG 1958 zum alten Abgabenstrafrecht. Das dazusagen.
* Ro 2023/16/0010 (`Beteiligte.lean:19`): Der Satz (Rn 25) ist ein Schritt in einer Zuständigkeitsfrage, keine Entscheidung über § 79 Abs 4.

### K4-5 Antworten in `Fragen/FinanzstrafrechtRechte.lean`
* Hausdurchsuchung: nennt nur die Ausnahme nach Abs 3, nicht die nach Abs 2.
* Akteneinsicht: nennt nur Abs 2, nicht den vorläufigen Aufschub nach Abs 3.
* Anwalt ohne Geld: „jedenfalls erforderlich“ bei Schutzbedürftigen fehlt, ebenso der praktische Weg: Antrag innerhalb einer laufenden Frist lässt diese neu beginnen (§ 77 Abs 6).
* Untersuchungshaft: kein praktischer Weg (Enthaftungsantrag § 87 Abs 5, kostenloser Verteidiger § 77 Abs 3a); dass offen ist, ob die Verwahrung mitzählt, fehlt.
* Selbstanzeige: Die Frage sagt „noch nicht nachgezahlt“, gerechnet wird `zahlungFehlt` (nichts fristgerecht entrichtet). Die Frist (ein Monat, Beginn nach § 29 Abs 2 Satz 2, verlängerbar) fehlt. Wer noch in der Frist ist, muss das erfahren.

### K4-6 Befund Verfahrenshilfe ohne Jugendlichen-Vorbehalt
`FinStrG/Verteidigung.lean:34`: „bekommt vor der Behörde ohne Senat keinen Verteidiger“. Für Jugendliche gilt § 180 Abs 2 (steht nur unter „Nicht modelliert“).

### K4-7 Feldbeschreibungen verkürzen die Haftgründe
* `Untersuchungshaft.lean:74-81`: `flucht` und `verdunkelung` heißen nur „Fluchtgefahr“/„Verdunkelungsgefahr“. § 85 Abs 1 lit b und c erfassen auch „wenn er flüchtig ist oder sich verborgen hält“ und „zu erschweren versucht hat“. Wer die Eingaben so liest, bekommt bei vollzogener Flucht `unzulaessig`.
* `Verteidigung.lean:146,163`: „über die Untersuchungshaft (§ 86)“; das Gesetz sagt „über die Verhängung der Untersuchungshaft nach § 86“.

### K4-8 Jugendliche 23. Juli 2019 bis 19. Juli 2022
`Untersuchungshaft.lean:21,114`: Der Text verbot damals nur Verwahrung und Untersuchungshaft (`NOR40216023`); „festgenommen“ steht erst seit 20. Juli 2022 da. Das Ergebnis stützt ErläutRV 1534 (Zu Z 4 und 20). Als Lesart unter `## Auslegung` führen.

### K4-9 Sätze, die nur die Definition wiederholen
`nach_untersuchung_kein_aufschub`, `einsicht_ohne_grund`, `verweigerung_anfechtbar_faelle`, `heute_nie_ueberwacht`, `einleiten_ist_pflicht`. Kein Fehler, als „Befunde“ aber wenig Gehalt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `stellung` | § 75 | stimmt |
| `hatBeschuldigtenrechte` | § 75, § 79 Abs 1 | Abweichung K2-1 |
| `Sachrecht.genannt`, `verfallsbeteiligt` | § 76 lit a | stimmt |
| `akteneinsicht` | § 79 Abs 1 bis 3, beide Fassungen | stimmt (Abs 2 Lesart) |
| `verweigerungGesondertAnfechtbar` | § 79 Abs 4 | stimmt nach Rsp (K4-4) |
| `berufZugelassen`, `verteidigerInVerhandlung` | § 77 Abs 1, § 78 Abs 1 | stimmt |
| `ausschlussAlsZeugeErlaubt` | § 78 Abs 1 Satz 2 | stimmt; Rechtsmittel fehlt (K3-1) |
| `ausschlussVonBeweisaufnahmeErlaubt` | § 78 Abs 2 | stimmt; Rechtsmittel fehlt |
| `verzichtOrdnungsgemaess` | § 77 Abs 1 | stimmt |
| `massgeblicheErklaerung` | § 77 Abs 1 | stimmt |
| `hilfeNachAbs3`, `verteidigerBeizugeben` | § 77 Abs 3 | stimmt |
| `hilfeNachAbs3a` | § 77 Abs 3a | Feldtext weiter (K4-7) |
| `fristEndeMitAntrag` | § 77 Abs 6 | stimmt |
| `ueberwachungErlaubt` | § 78 Abs 3, drei Fassungen | stimmt |
| `meldepflichtig` | §§ 80, 81 | Abweichung K1-1; § 81 stimmt |
| `grundZumAbsehen`, `folge` | § 82 | lit a bis e stimmen; `offen` K2-2 |
| `ausSelbstanzeige` | § 82 Abs 3 lit c, § 29 | stimmt; keine zweite Antwort zur Einleitung in `Selbstanzeige` |
| `verstaendigungsform` | § 83 Abs 2 | stimmt zum Wortlaut (K3-3) |
| `belehrungVollstaendig` | § 84 Abs 1 | stimmt |
| `aufVerteidigerWarten` | §§ 84 Abs 2, 85 Abs 4 | stimmt, Ausnahme bei Festgenommenen Lesart (K4-2) |
| `mittelZulaessig` | § 84 Abs 4 | stimmt |
| `fluchtgefahr`, `haftgrund` | § 86 Abs 1, 2 | stimmt |
| `freiheitsentzugMoeglich` | §§ 85, 86, 181 | K4-8 |
| `festnahme` | § 85 Abs 1 bis 3 | K2-5, K3-2, K4-7 |
| `bescheidRechtzeitig`, `haftRechtzeitigVeranlasst` | § 85 Abs 2, 4 | stimmt |
| `untersuchungshaft` | §§ 86 bis 88, § 181 alt | stimmt |
| `hoechstdauerMonate`, `…Eingehalten` | § 87 Abs 4 | K2-3, K2-4; `offen` zur Verwahrung begründet |
| `darfUeberEnthaftung` | § 87 Abs 5 | stimmt |
| `verfaellt` | § 88 Abs 5 | stimmt |
| `wirdFrei` | § 88 Abs 7 | K2-6 |

## Geprüft ohne Befund
* Übergang 2026 (§ 265 Abs 10) und 2024 (§ 265 Abs 5); der 18. April 2024 ist am Fassungswechsel der §§ 84 und 85 belegt. 1. Jänner 2016 für § 83 (§ 265 Abs 1x), 1. Jänner 2008 (Abs 1j).
* G161/94: Fassungswechsel des § 77 am 28. Dezember 1994 bestätigt.
* Rechtssätze zu 2002/14/0073, 2012/16/0162, 88/16/0002, 91/16/0057, 2008/16/0070, 2011/16/0230, 99/14/0110, 2009/16/0203, 2010/16/0073, 2009/16/0083, 92/13/0036, 96/16/0234, 88/16/0089, 95/15/0035, 95/15/0036, 2001/14/0155, VfGH B306/82 und G161/94, OGH RS0087369 und RS0087430: Zitate und Wiedergabe tragen.
* Materialien ErläutRV 310, AB 644, AB 2482, ErläutRV 1534, ErläutRV 1190 Zu Z 5: Zitate stehen dort.
* „Nichts gefunden“, Stichprobe VwGH-Volltext: „§ 87 Abs 4 FinStrG“ mit Verwahrung 0, „§ 88 Abs 2“ mit Verdunkelungsgefahr 0, „§ 86 Abs 2“ mit Festnahme 1 (97/16/0227, nichts zur Festnahme nach Abs 2). Zu § 79 siehe K4-3.
* Keine Antwort veröffentlichter Ergebnisse ändert sich; `CORRECTIONS.md` braucht keinen Eintrag. Keine lokalen Pfade oder Privatnamen in den neuen Texten. BFG als nicht durchsucht vermerkt.
* `check_sources.sh --ohne-tests`, `kernlogik.py`, `hinweise.py`, doppelte Satznamen: ohne Fehler. `zitate_gate.py`: kein Treffer in den geänderten Dateien sichtbar. `stellen.py --streng`: keine Stellen-Marken in diesen Modulen. `zitate.py --offline`: „OK“, aber 35 Dokumente ohne Text, diese Zitate prüft das Werkzeug also nicht.

## Nicht geprüft
* Build, Mutation und Gate (Auftrag); damit auch die Angaben des PR dazu und ob die Beweise durchlaufen.
* Entscheidungen des Bundesfinanzgerichts.
* Von den Entscheidungen im Volltext nur 97/16/0227 ganz; Ro 2023/16/0010, Ro 2017/15/0021, G161/94, B306/82 und die drei zu § 79 Abs 2 in den einschlägigen Stellen; die übrigen in allen Rechtssätzen.
* Die Trefferzahlen der Suchen in den Modulköpfen und die OGH-/VfGH-Suchen ohne Treffer.
* Die Fassungen vor 2008 nur stichprobenweise (§§ 78, 81, 83, 86, 87).

## Erledigung

Jeder Befund ist am Text im RIS geprüft, die Entscheidungen zu K3-3, K4-1 und K4-3 im Volltext. Allen Befunden wird gefolgt, teils anders als vorgeschlagen.

* **K1-1:** Die Stelle der Bundesfinanzverwaltung hat jetzt zwei Eingaben (Verdacht im Wirkungsbereich, selbst als Finanzstrafbehörde tätig). Je ein Beispiel; das Zitat im Kopf reicht bis zum Ende des Satzes.
* **K2-1:** Die Akteneinsicht steht nicht mehr in `hatBeschuldigtenrechte`; der Text verweist auf `akteneinsicht`.
* **K2-2:** Die Selbstanzeige hat ein eigenes Feld. Ein anderer offener Grund ergibt `offen`; dazu ein Beispiel je Grund. Der Kopf sagt, dass die Entscheidung nur die Selbstanzeige betrifft.
* **K2-3:** `hoechstdauerMonate` und `hoechstdauerEingehalten` nehmen die ganze `Haftlage`. Räumt eine Sicherheit die Fluchtgefahr aus, steht die Höchstdauer nicht fest; zwischen einem und zwei Monaten ist das Ergebnis `offen`. Beide Lesarten stehen im Kopf.
* **K2-4:** Als Lesart gekennzeichnet. Die Gegenlesart ist `haftendeMitVerschiebung` (über `BAO.Fristen.fristEnde`); `hoechstdauer_lesarten` zeigt den Unterschied über Ostern 2026 (4. oder 7. April).
* **K2-5:** Beide Lesarten im Kopf; `festnahme` gibt in dieser Lage `offen`. VwGH 97/16/0227 hält die Festnahme selbst für gerechtfertigt, geht dabei aber nicht auf § 86 Abs 2 ein.
* **K2-6:** `wirdFrei` liefert eine `Wertung`. Müsste die Behörde den Verfall noch aussprechen, ist das Ergebnis `offen`, und zwar bei jedem Grund des Abs 7 und auch bei missachteter Vorladung. Das Feld heißt jetzt `festgenommenNachAbs6`. Der Befund ist gestrichen.
* **K3-1:** Die Regeln stehen jetzt im Text oder unter „Nicht modelliert“. Die Begründung binnen 24 Stunden und die Beschwerde nach § 84 Abs 2 stehen auch in der Antwort zur Vernehmung.
* **K3-2:** `festnahme` hat die Verhältnismäßigkeit als Eingabe.
* **K3-3:** Der Bescheid vor 2008 steht unter „Rechtsprechung“ und im Befund. 92/13/0036 betrifft selbst eine fahrlässige Verkürzung und verneint dort den Bescheid; für den Vorsatz trägt 90/14/0088. § 265 Abs 1p Satz 3 steht unter „Nicht modelliert“.
* **K3-4:** Jedes Modul hat einen Abschnitt „Zeitlicher Bereich“. Beispiele zum Monatsende (31. Jänner, 31. Dezember) und zum freien Tag sind dabei.
* **K4-1 bis K4-4:** Texte berichtigt. Zu K4-3: Im Fall 95/14/0120 war der Verweis auf den ausgenommenen Bericht ein Verfahrensfehler; aufgehoben wurde der Bescheid deshalb nicht. Die Ausnahme bei Festgenommenen ist als Lesart geführt.
* **K4-5:** Alle fünf Antworten ergänzt. Die Antwort zur Selbstanzeige nennt jetzt die Zahlungsfrist, ihren Beginn und die Verlängerung.
* **K4-6 bis K4-8:** Texte berichtigt; Jugendliche 2019 bis 2022 als Lesart mit Gegenlesart.
* **K4-9:** Die Sätze bleiben als Prüfung, die Befunde verweisen jetzt auf die Beispiele.
