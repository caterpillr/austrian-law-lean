# Review AZG Paket 2 (§§ 13 bis 17c), `main...azg-2`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer. Nichts gebaut; Funktionswerte sind aus dem Code von Hand hergeleitet.
Pfade relativ zu `AustrianLawLean/AZG/`, sofern nicht anders angegeben.

**Ergebnis: nicht mergen.** K1: 6, K2: 9, K3: 5, K4: 6. Die Werkzeuge sind grün.

## K1: falsches Rechtsergebnis

### K1.1 Zwölf Stunden trotz § 9 Abs 2
`LenkerArbeitszeit13b.lean` `tagHoechstLenker`; Kopf unter „Wortlautfragen“ (letzter Punkt); `Fragen/AmSteuerArbeiten.lean` `lieferwagen_neun_stunden`.
§ 9 Abs 2: „Die Tagesarbeitszeit darf im Falle des § 13b Abs. 2 und 3 (Verlängerung der Arbeitszeit für Lenker) und § 18 Abs. 2 (Betriebe des öffentlichen Verkehrs) zwölf Stunden überschreiten …“
Der Kopf behauptet das Gegenteil („gibt es in den §§ 13b bis 17c keine Abweichung“); die Abweichung steht in § 9 selbst. Die Funktion gibt tags immer 720.
Vorschlag: Eingabe für die Zulassung nach § 13b Abs 2 und 3 (dann keine Tagesgrenze aus § 9 Abs 1, nachts weiter § 14 Abs 2); Spannung streichen; Satz und Frage anpassen.

### K1.2 Zusätzliche kurze Unterbrechung macht eine genügende Ruhepause ungültig
`LenkerArbeitszeit13b.lean` `teilungOk` (und damit `pausenOk`).
§ 13c Abs 2: „Die Ruhepause kann in mehrere Teile von mindestens 15 Minuten aufgeteilt werden.“
`teilungOk 30 [30, 5]` ist `.nein` (ein Teil unter 10). `teilungOk 45 [45, 10] .nein` ist `.nein`: eine Pause von 45 Minuten am Stück plus zehn Minuten.
Vorschlag: Teile unter der Mindestlänge ignorieren (wie `pausenKern`, RS0051945); Ja, wenn die Teile ab 15 reichen, sonst die Linienregel prüfen.

### K1.3 Tourneetransport: jede Pause zählt als Arbeitszeit
`LenkerArbeitszeit13b.lean` `arbeitszeitMitTournee`.
§ 13c Abs 5: „… kann die Ruhepause … im fahrenden Fahrzeug verbracht werden. Die Ruhepause gilt in diesen Fällen als Arbeitszeit.“
Gerechnet wird aus der bloßen Erlaubnis: Sind die Voraussetzungen da, zählen alle Ruhepausen, auch eine im Stand verbrachte.
Vorschlag: je Pause die Angabe „im fahrenden Fahrzeug verbracht“.

### K1.4 § 15a Abs 4 Z 3 und Z 1: `nein` für zulässige Fahrten
`SonstigeFahrzeuge14a.lean` `lenkpausen`.
a) `.linieZ3`: verlangt immer mindestens zwei Pausen. 120 Minuten Lenken ohne Pause ist `.nein`, obwohl eine Lenkpause erst „nach einer Lenkzeit von höchstens viereinhalb Stunden“ fällig ist; `[lenken 270, pause 45, lenken 90]` (Satz 1 eingehalten) ist ebenfalls `.nein`. `azg_pausen_raender` beweist `(.linieZ3 60) [.lenken 60, .pause 10] = .nein` mit.
b) `.linieZ1`: `[lenken 270, pause 45, lenken 135, pause 15, lenken 135, pause 15, lenken 1]` ist `.nein` statt `.offen`: Der zweite Versuch (zwei Teile) erkennt die einzelne 45-Minuten-Pause nicht als vollständig.
Vorschlag: Z 1: `45 ≤ Summe || 2 ≤ Anzahl`. Z 3: ohne fällige Pause ja, Satz-1-Pausen anerkennen. Ob Z 3 eine Höchstlenkzeit am Stück kennt, als Frage führen.

### K1.5 Diagramm: falsche Entwarnung bei Ausnahmen nach Art 3
`DiagrammAmSteuer.lean` `fragGross`, `site/dot/amsteuer.*`.
Der Kasten fragt „Güter über 3,5 t …“ und nennt als Ausnahme nur „z. B. Linienbus bis 50 km“. Art 3 lit aa nimmt aber Fahrzeuge bis 7,5 t mit Werkzeug oder Material des Fahrers im Umkreis von 100 km aus (Lenken nicht Haupttätigkeit, nicht gewerblich), lit h die nichtgewerbliche Güterbeförderung bis 7,5 t, lit ha den Werkverkehr zwischen 2,5 und 3,5 t; dazu Rettung, Feuerwehr, Pannenhilfe. Wer mit dem 5-t-Handwerkerfahrzeug „ja“ antwortet, liest 4½ Stunden und 45 Minuten; es gelten 4 Stunden und 30 Minuten (§ 15 Abs 1).
Das Fahrzeug zwischen 2,5 und 3,5 t im grenzüberschreitenden Verkehr fehlt nicht.
Vorschlag: eigene Frage nach den Ausnahmen (unbekannt: nachfragen), mit dem Handwerkerfall im Kasten.

### K1.6 Befunde-Seite: Lieferwagen ohne die Auslandsausnahme
`site/befunde.md`, erster neuer Punkt.
„Nein: Mit einem kleinen Lieferwagen darf man ohne Kollektivvertrag nicht neun, sondern höchstens acht Stunden …“
Falsch für Lieferwagen über 2,5 t im Ausland oder bei Kabotage (§ 13 Abs 1 Z 2 lit a sublit bb: neun Stunden nach der VO). Und ohne wirksamen Kollektivvertrag erlaubt die Betriebsvereinbarung neun (steht im selben Punkt).
Vorschlag: „Nicht immer: Mit einem kleinen Lieferwagen im Inland sind es nur acht Stunden am Tag, außer Kollektivvertrag oder, wo keiner gilt, Betriebsvereinbarung lassen mehr zu.“

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 `verkuerzteRuhe`: `nein` außerhalb des Linienverkehrs
`SonstigeFahrzeuge14a.lean`. § 12 Abs 2: „Der Kollektivvertrag kann die ununterbrochene Ruhezeit auf mindestens acht Stunden verkürzen.“ `verkuerzteRuhe 540 0 false .ja = .nein`; § 15a regelt nur den regionalen Linienverkehr. `AZG.Ruhezeiten.taeglicheRuhezeit` antwortet für denselben Fall ‚verkürzt mit Ausgleich‘ (zweites Modell, anderes Ergebnis).
Vorschlag: ohne Linie auf diese Funktion verweisen oder `offen`.

### K2.2 Art 7 VO, Gelegenheitsverkehr: `offen` trotz 45 Minuten
`UnionsLenkzeiten13a.lean` `pausen`. `[lenken 135, pause 30, lenken 135, pause 15, lenken 100]` ist `.offen`. Beide Lesarten sagen ja (zwei Teile ab 15, zusammen 45); der Doc-Text sagt selbst „bei weniger als 45 Minuten offen“.
Vorschlag: zwei Teile mit Summe ab 45 sind `.ja`.

### K2.3 Art 7 letzter Unterabsatz: geteilte Unterbrechung im fahrenden Fahrzeug
`UnionsLenkzeiten13a.lean` `unterbrechungen`. Der Satz erlaubt „eine Fahrtunterbrechung von 45 Minuten“ im fahrenden Fahrzeug. Über 15 oder 30 Minuten neben dem Lenkenden sagt er nichts; das Modell macht daraus `.andereArbeit` und damit `.nein`.
Vorschlag: `offen`.

### K2.4 § 15f: die neue Zählung für Abs 4, die alte für die VO
`EinsatzUndKontrolle16.lean` `grund15f`, `azg_regress_ziffern`.
Die Grundlage der Spannung trägt: 2008 waren § 28 Abs 4 Z 1 bis 3 Lenkzeit, Lenkpause und Ruhezeit der VO, in der Fassung 2011 stehen sie in Abs 5 (beide Fassungen gelesen). Dann ist aber auch `.abs4 1`/`.abs4 2` = `.ja` und `.abs4 3` = `.nein` nicht gedeckt: Das liest die heutigen Erschwerungsfälle als „genannte Bestimmungen“. Abs 4 Z 3 gibt es heute nicht (Verweis geht insoweit ins Leere).
Vorschlag: `.abs4` durchwegs `offen` bei Einfluss; die Spannung um ‚Verweis ins Leere‘ ergänzen.

### K2.5 Vermerke ‚antwortet nicht für früher‘ stimmen nicht
Kopf von `SonstigeFahrzeuge14a`, `UnionsLenkzeiten13a`, `EinsatzUndKontrolle16`, `LenkerArbeitszeit13b`. Die Funktionen haben kein Datum und antworten immer (`verboten15c`, `pausen`, `einsatzzeitOk`, `mindestPause`); `tagHoechstLenker ⟨2000,1,1⟩ true .nein = some 600`, obwohl § 14 laut Kopf ab 1. Juli 2006 gilt.
Vorschlag: „rechnet nur die geltende Fassung; das Datum prüft der Aufrufer“, bzw. Stichtag.

### K2.6 OGH 8ObA35/20k falsch wiedergegeben
`SonstigeFahrzeuge14a.lean`, Rechtsprechung. „ohne Regelung weder Arbeitszeit noch bezahlt. Die Teilung selbst ist damit keine Lenkpause.“
Im Fall gab es eine Regelung (Kollektivvertrag und nach dem Berufungsgericht schlüssige Vereinbarung der geteilten Ruhezeit). Zur Lenkpause sagt der Beschluss das Gegenteil eines Ausspruchs: Die Zeit ist „gleichgültig ob man sie als Ruhepause, als Lenkpause oder als Freizeit qualifiziert – keine Arbeitszeit“. Er ist eine Zurückweisung der außerordentlichen Revision; das fehlt hier.
Vorschlag: letzten Satz streichen, „bei vereinbarter geteilter Ruhezeit nicht nach den Stehzeiten des Kollektivvertrags zu bezahlen“.

### K2.7 Befunde-Seite und Frage zum Unfall: falscher Alarm
`site/befunde.md`, zweiter neuer Punkt; `uebermuedet_unfall`.
„mindert das nicht sicher den Ersatz“: Ein Mitverschulden des Arbeitgebers zählt nach § 1304 ABGB unabhängig von § 15f (RS0038089, im Modul selbst zitiert). Die Überschrift ist zudem für Laien schwer zu lesen.
Vorschlag: „Nicht sicher: ob § 15f AZG auch bei Verstößen gegen die EU-Lenkzeiten hilft. Ein Mitverschulden des Arbeitgebers kann den Ersatz trotzdem mindern.“

### K2.8 Antwort zum Lieferwagen widerspricht sich
`Fragen/AmSteuerArbeiten.lean` `lieferwagen_neun_stunden`: „Ohne Kollektivvertrag sind es höchstens acht Stunden … oder ohne wirksamen Kollektivvertrag die Betriebsvereinbarung, gehen neun“. „Höchstens zwölf Stunden“ Arbeitszeit ist außerdem bei Nachtarbeit zu viel (zehn, § 14 Abs 2) und nach K1.1 sonst nicht sicher.
Vorschlag: „Ohne Zulassung …“; den Arbeitszeit-Satz mit Nacht und Verlängerung fassen oder streichen.

### K2.9 `weitereUeberstunden` und leere Eingaben
`LenkerArbeitszeit13b.lean`: `weitereUeberstunden 20 .nein = .ja` ist ein Ja aus Schweigen (die 20 Stunden hängen an den Voraussetzungen des § 7 Abs 1). `abs2Ok []` und `abs3Ok []` entscheiden die unmögliche Eingabe mit `.nein`.
Vorschlag: `offen` bzw. keine Antwort; Doc.

## K3: fehlende Prüfung

* **K3.1** `@key` ohne die Regel: `p14a/abs3` steht an `azg_neue_lenkzeit`, das nur die Tagesarbeitszeit (`neuerTag`) rechnet; `p15d/abs3/s1/satz1` an einem Satz über `abs2Ok`, ohne jede Lenkzeitverlängerung.
* **K3.2** `@key` mit halber Rechnung: `p15b/abs1/satz1` (nur Ruhezeit, nicht Ruhepause); `p17a/abs4/satz2` und `satz3` (kein Feld für Arbeitsinspektorat oder Ausdruck); `p17/abs5/satz2` und `p17b/t1/satz1` (nur die 24 Monate); `p13/abs1/z1` (nur ein Bool).
* **K3.3** `UnionsLenkzeiten13a`: Art 8 Abs 6 Unterabsatz 2 (Wochenruhe spätestens nach sechs 24-Stunden-Zeiträumen) wird weder gerechnet noch unter „Nicht modelliert“ genannt; `zweiWochenRuhe` sagt `ja` auch bei Verstoß. Ebenso fehlt Art 12 erster Unterabsatz (Halteplatz) in Modell und Liste.
* **K3.4** `nachtausgleichOk` kennt die Abweichung nach § 14 Abs 4 nicht und sagt trotzdem `false`.
* **K3.5** Fehlende Grenztests zu K1.2, K1.4, K2.2 (genau dort liegen die Fehler).

## K4: Text

* **K4.1** Diagramm: „Fragen Sie nach“ steht nur in der Überschrift; der Kasten `nachfragen` ist im Bild nicht erreichbar, `azg_amsteuer_jedes_blatt` spricht von „jedes Ergebnis ist erreichbar“.
* **K4.2** Diagramm, Linienkasten: „Kollektivvertrag kann anders teilen“ ohne die Betriebsvereinbarung (§ 15a Abs 5).
* **K4.3** Diagramm: „Bei mehr als 6 Stunden Arbeit“: genau sechs Stunden sind im Modell offen (§ 13c „zwischen sechs und neun“); die Dauer (30, über neun Stunden 45 Minuten) fehlt.
* **K4.4** `warten_beim_beladen`: „nach höchstens vier Stunden“ gilt nicht für große Fahrzeuge, Auslandsfahrten ab 2,5 t, Linienverkehr und Art-7-Zulassung (dort 4½). Ergänzen: „beim kleinen Lieferwagen im Inland in der Regel“.
* **K4.5** `azg_entgelt_verbot`, Doc: „wenn sie die Sicherheit beeinträchtigen kann“ ohne „oder Verstöße begünstigen“.
* **K4.6** `@nicht-modelliert p15a/abs2/satz2`: Die Regel wird gerechnet (`neuerTag true true false`); dort `@key` setzen. VwGH Ro 2026/02/0011: gibt es (Rechtssatz 3, 22. Oktober 2026); er betrifft die Einsicht nach dem ArbIG 1974 und nennt die Fahrtenbücher nur nebenbei mit Verweis auf VwGH 94/02/0471. So bezeichnen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `regionalerLinienverkehr`, `litA`, `litB`, `ohneAusnahme`, `einordnung` | § 13 | stimmt |
| `abweichungenGelten`, `gilt`, `voVorschriften` | § 13a | stimmt |
| `abweichbar`, `verordnungErlassbar` | § 15e | stimmt |
| `arbeitszeit`, `neuerTag`, `zeitraumZulaessig`, `abs2Ok`, `abs3Ok`, `aufforderungOk` | § 13b | stimmt, leere Eingaben K2.9 |
| `weitereUeberstunden` | § 13b Abs 2 Satz 1 | K2.9 |
| `tagHoechstLenker` | § 14 Abs 2, § 9 Abs 2 | Abweichung K1.1 |
| `mindestPause`, `pausenOk`, `spezialkraftwagen`, `pauseImFahrzeug`, `tourneeVermerkOk` | § 13c | stimmt (bis auf `teilungOk`) |
| `teilungOk`, `arbeitszeitMitTournee` | § 13c Abs 2, 5 | Abweichung K1.2, K1.3 |
| `nachtMinutenLenker`, `nachtarbeit`, `nachtMinutenFuer`, `zusatzRuheSekunden` | § 14 | stimmt |
| `nachtausgleichOk` | § 14 Abs 3, 4 | K3.4 |
| `tagLenkzeit`, `wochenLenkzeit`, `zweiWochenLenkzeit` | § 14a | stimmt |
| `zusammenlegen`, `lenkpausen` (Grundfall, Art 7, Linie, Z 2, Z 4), `modellZulaessig`, `ruheErfuellt` | §§ 15, 15a | stimmt |
| `lenkpausen` (Z 1, Z 3) | § 15a Abs 4 | Abweichung K1.4 |
| `geteilteRuhe`, `ausgleichVerkuerzung` | § 15a Abs 2, 3 | stimmt |
| `verkuerzteRuhe` | § 15a Abs 3, § 12 Abs 2 | Abweichung K2.1 |
| `faehreRuhezeit`, `faehreUnterbrechung`, `verboten15c` | §§ 15b, 15c | stimmt (K3.2) |
| `abweichungHalteplatz`, `vermerkOrt`, `zusatzMinuten`, `ausgleichRechtzeitig` | § 15d | stimmt: Erforderlichkeit und Vereinbarkeit, 1 bzw. 2 Stunden, dritte Woche |
| `grund15f` | § 15f | Abweichung K2.4 |
| `einsatzzeit`, `grossesFahrzeug`, `einsatzzeitOk`, `neueEinsatzzeit` | § 16 | stimmt |
| `kontrolle`, `mitzufuehrendeTage`, `vorzuweisen`, `aufbewahrungAbgelaufen`, `zeitpunkt`, `downloadRechtzeitig`, `beiDefekt`, `lenkeraufzeichnung`, `dienstzettelHinweisOk`, `kopieSchuldet` | §§ 17 bis 17c | stimmt |
| VO: `tagLenkzeit`, `zweiWochenLenkzeit`, `taeglicheRuhe`, `reduzierteErlaubt`, `mehrfahrerRuhe`, `wochenruheAusgleich`, `faehreRuhe`, `entgeltVerbot`, `zusatzMinuten`, `lenkpauseRegel` | Art 4 bis 12 | stimmt |
| VO: `pausen`, `unterbrechungen`, `zweiWochenRuhe` | Art 7, 8 | K2.2, K2.3, K3.3 |

## Weitere Antworten

* `stand/`: keine Dokumentnummer verloren, 18 neu, keine in den Köpfen zitierte fehlt.
* Wochenbegriff (Montag bis Sonntag), 56/90 Stunden, höchstens drei reduzierte Ruhezeiten, 30 Stunden im Mehrfahrerbetrieb, Fähre: stimmen mit der Fassung 31. Dezember 2024. Eine spätere Änderung wurde nicht gefunden (ein Abruf beim Amt für Veröffentlichungen, eine Websuche); die Liste der konsolidierten Fassungen wurde nicht abgefragt.
* Keine Betriebsvereinbarung bei § 15 Abs 1a: richtig (nur Kollektivvertrag).
* Fristen: keine verfahrensrechtlichen Fristen; 56-Tage-Wechsel am 31. Dezember 2024 richtig; Aufbewahrung am Randtag offen.
* `@nicht-modelliert`: sonst richtige Gründe, keine verdeckte Regel (Ausnahme K4.6).
* Werkzeuge: `stellen.py` (128 Stellen, alle genannt; `--streng` ohne AZG-Meldung), `zitate.py` online für die sechs AZG-Module OK, `hinweise.py` 0 Fehler, `check_sources.sh --ohne-tests` OK, `kernlogik.py` 0 harte Verstöße, `doppelte-saetze.py` ohne Treffer.
* Rechtsprechung: rund 15 Abrufe. Eigene Suche: VwGH §§ 14 (Treffer zur alten Gliederung), 13c und 17b (0), Justiz §§ 14, 15, 16, Volltext zu § 15c (nur 8ObA278/95, 1995, nicht gelesen) und § 15f (0). Kein ‚nichts gefunden‘-Vermerk widerlegt. RS0051494, RS0051499, Ro 2026/02/0011 und 8ObA35/20k nachgelesen.

## Nicht geprüft

Lean-Bau, Gate, Mutation (auch die Mutationstabelle des Autors); `site/build.py`; Volltexte von VwGH 93/18/0147, 91/19/0073, 2006/08/0307, Ra 2017/03/0006; die übrigen Rechtssätze nur über die grüne Zitatprüfung; EuGH; VfGH; § 33 AVG bei den Fristen des § 17a; genauer Tag der Umstellung des § 28 (‚seit 2010‘).

## Erledigung

Alle 26 Befunde wurden am Normtext geprüft; keiner war unbegründet. Pfade relativ zu `AustrianLawLean/AZG/`.

| Befund | Erledigung |
|---|---|
| K1.1 | `tagHoechstLenker` hat die Eingabe zur Zulassung nach § 13b Abs 2 und 3 und liefert `Tagesgrenze` (Höchstwert, keine Grenze aus § 9, offen). Nachts bleibt § 14 Abs 2. Spannung und Frage angepasst. § 7 (`AZG.Ueberstunden7`) antwortete schon so; `AZG.Arbeitszeit` nennt Abs 2 ausdrücklich als nicht gerechnet und blieb unverändert. |
| K1.2 | Neue Hilfsfunktion `tragendeTeile`: Teile unter der Mindestlänge zählen nicht, schaden aber nicht. |
| K1.3 | Eigene Art der Tätigkeit ‚Ruhepause im fahrenden Fahrzeug‘; nur diese zählt als Arbeitszeit. |
| K1.4 | Z 1 erkennt die Pause am Stück; Z 3 rechnet Satz 1 an und verlangt ohne fällige Pause keine. Ohne Deckung bleibt `offen`. |
| K1.5 | Eigene Frage nach den Ausnahmen (Handwerkerfahrzeug, Rettung, Feuerwehr, Pannenhilfe, Linienbus bis 50 km). |
| K1.6 | Befunde-Seite neu gefasst, mit Auslandsfall. |
| K2.1 | Außerhalb der Linie über `Ruhezeiten.taeglicheRuhezeit`: `nein` nur, wenn auch dort unzulässig, sonst `offen`. |
| K2.2 | Zwei Teile ab 15 Minuten mit Summe ab 45 sind `ja`; `offen` nur noch, wo die weite Lesart trägt. |
| K2.3 | Geteiltes Mitfahren ist `offen`, als Wortlautfrage im Kopf. |
| K2.4 | § 15f Abs 4 bei Einfluss durchwegs `offen`; Spannung um den Verweis ins Leere ergänzt. |
| K2.5 | `tagHoechstLenker` antwortet vor dem 1. Juli 2006 `offen`; die Köpfe sagen sonst, dass nur die geltende Fassung gerechnet wird. |
| K2.6 | 8ObA35/20k neu wiedergegeben, mit Zurückweisung. |
| K2.7 | Befunde-Seite und Frage zum Unfall sagen dasselbe: beim Mitverschulden kann der Ersatz trotzdem sinken. |
| K2.8 | Antwort zum Lieferwagen neu, ohne den widersprüchlichen Arbeitszeitsatz. |
| K2.9 | 20 Überstunden ohne Vereinbarung, Zeitraum 0 und leere Listen sind `offen`. |
| K3.1 | Neue Funktionen `neueLenkzeit` und `wocheMitUeberschreitung` tragen die Marken. |
| K3.2 | Fähre: `faehreGilt` mit Ruhezeit und Ruhepause; § 17a: drei Felder; § 17 Abs 5 und § 17b: eigene Funktionen; § 13 Abs 1 Z 1: über `StVO.Geltungsbereich.oeffentlicherVerkehr`. |
| K3.3 | `zweiWochenRuhe` prüft den längsten Abstand; Art 12 erster Unterabsatz unter ‚Nicht modelliert‘. |
| K3.4 | `nachtausgleichOk` kennt die Abweichung und liefert eine `Wertung`. |
| K3.5 | Grenztests in den Sätzen ergänzt, dazu Sätze zur überzähligen kurzen Pause. |
| K4.1 bis K4.3 | Jede Frage hat ‚weiß nicht‘ zu einem erreichbaren Kasten; Betriebsvereinbarung und Dauer der Ruhepause genannt. Der Nachfrage-Kasten rät 45 Minuten am Stück nach höchstens 4 Stunden, weil eine Teilung in 30 und 15 die Reihenfolge der VO verletzen kann. |
| K4.4 | Antwort auf den kleinen Lieferwagen im Inland eingeschränkt. |
| K4.5 | Doc um ‚oder Verstöße begünstigen‘ ergänzt. |
| K4.6 | `@key` gesetzt; Ro 2026/02/0011 wie vorgeschlagen bezeichnet. |

**Zum Abschnitt ‚Nicht geprüft‘.** VwGH 93/18/0147 und Ra 2017/03/0006 waren richtig wiedergegeben. Bei 91/19/0073 ist die ECLI den
Rechtssätzen neu zugeordnet, bei 2006/08/0307 der Wortlaut genauer. Die ‚0 Treffer‘-Vermerke in `SonstigeFahrzeuge14a` nennen Gericht,
Suchform und Zahl.

**Geänderte Signaturen:** `tagHoechstLenker`, `arbeitszeitMitTournee`, `nachtausgleichOk`, `zweiWochenRuhe`, `abweichungenGelten`,
`Arbeitgeberpflichten` (drei Felder), `Taetigkeit` (ein Fall), `DiagrammAmSteuer.Lage` (ein Feld). Alle Module sind neu in diesem Zweig.

**Offen:** kein Gate, kein Vollbau, keine Webseite gebaut. Von den Bildern wurde nur `amsteuer` neu erzeugt. Die Wortlautfragen in den
Köpfen bleiben offen.

**Prüfungen:** Bau der geänderten Module mit `--wfail`; `check_sources.sh --ohne-tests`, `zitate_gate.py`, `zitate.py` für die
geänderten AZG-Module, `hinweise.py`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`,
`test_rechtsprechung.py`.

**Mutation** (`tools/mutiere.py -j 1`, geänderte und neue Definitionen): 346 gültige Mutanten, 326 getötet, 20 überlebt. Der erste
Lauf zeigte fünf fehlende Grenzfälle, die ergänzt sind. Die Überlebenden ändern kein Ergebnis (Tabelle im Paketbericht).

## Gate

Volles Gate am 27. Dezember 2026 auf `c5b44cfcd`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
