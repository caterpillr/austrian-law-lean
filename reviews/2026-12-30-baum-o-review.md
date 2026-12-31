# Review Thema O „Staatsbürgerschaft und Zivildienst“ (Branch `baum-o`)

Stand 30. Dezember 2026. Inoffiziell, keine Rechtsauskunft. Nur gelesen.

**K1: 6 · K2: 11 · K3: 9 · K4: 10.** Vor dem PR beheben: alle K1 und K2, dazu K3-1, K3-2, K3-3.

## K1: falsches Rechtsergebnis

**K1-1 Zivildienst Bild 1: Die Auskunftsbeschränkung fehlt (falsche Verneinung).** `zivi-erklaerung.dot` Frage `del` und Kasten `ausg`, `ZDG/Zivildiensterklaerung.lean` Feld `verurteiltWaffendelikt` („nicht getilgte“).
§ 5a Abs 1 Z 1 ZDG: „… es sei denn, daß die Verurteilung getilgt ist **oder der Beschränkung der Auskunft aus dem Strafregister unterliegt**.“
Wer eine auskunftsbeschränkte Verurteilung hat, liest „Das Recht ist ausgeschlossen“.
Vorschlag: „… noch nicht getilgt und in der Auskunft nicht beschränkt?“; im Kasten beides nennen.

**K1-2 § 58c Abs 5 StbG gilt erst für Verluste ab 1. Mai 2022 (falsche Verneinung).** `staatsbuergerschaft-verlust-diagramm.md` Punkt „Nachkommen Verfolgter“, `StbG/Erwerb.lean` `gesperrt58c`.
§ 64a Abs 35 Satz 2: „§ 58c Abs. 5 ist auf Sachverhalte anzuwenden, in denen die Staatsbürgerschaft **ab Inkrafttreten** dieses Bundesgesetzes verloren wurde.“ (BGBl I 48/2022; § 58c i. d. F. ab 1. 5. 2022.)
Wer früher verloren hat, liest, die Anzeige gebe es nur bei Unkenntnis. Das gilt für diese Person nicht (auch nicht Satz 2, §§ 32 bis 34, 37).
Vorschlag: „Haben Sie die Staatsbürgerschaft **seit 1. Mai 2022** …“; Verlustdatum als Eingabe der Funktion.

**K1-3 Wehr- und Zivildienst: falscher Stichtag bei verschobener Stellung (falsche Entwarnung).** `zivi-wehraufschub.dot` Frage `aus` → `gesperrt`; `zivi-aufschub.dot` Frage `zaus`.
§ 25 Abs 1 Schlussteil WG: „Wird die Stellung nach Z 4 zu einem späteren Termin als jenem begonnen, zu dem der Wehrpflichtige erstmals aufgefordert wurde, so ist der Beginn des Kalenderjahres maßgeblich, in dem dieser erstmalige Stellungstermin lag.“ § 14 Abs 1 ZDG verweist auf denselben Zeitpunkt. Z 4 nennt außerdem die spätere (neuerliche) Tauglichkeit nach Untauglichkeit.
Wer die Stellung verschoben und danach zu studieren begonnen hat, liest „Keine Einberufung zum Grundwehrdienst“.
Vorschlag: „am 1. Jänner des Jahres, in dem Ihr erster Stellungstermin lag (auch wenn Sie ihn verschoben haben)“; neuerliche Tauglichkeit nennen.

**K1-4 Staatsbürgerschaft Bild 3: „Anspruch nach 15 Jahren“ ohne Ausschluss.** `staat-dauer2.dot` `w15`/`a15`.
§ 12 Abs 1 Z 1: „**nicht infolge der Entziehung … oder des Verzichts** auf die Staatsbürgerschaft (§ 37) Fremder ist und entweder a) … 30 Jahren … oder b) … 15 Jahren“. Gilt für beide Buchstaben. Bild 2 (30 Jahre) nennt es, Bild 3 nicht. Das Modell (`Weg.verfuegbar`) prüft es, das Bild nicht.

**K1-5 Staatsbürgerschaft Bild 3: „besonderes Engagement“ ohne drei Jahre und ohne Deutschnachweis.** `staat-dauer2.dot` `sechs`/`a6`.
§ 11a Abs 6 Z 2: Nachweis nach § 10a Abs 1 Z 1 **und** nachhaltige Integration, „insbesondere durch … ein **mindestens dreijähriges** freiwilliges, ehrenamtliches Engagement“ (oder dreijährigen Beruf, dreijährige Funktion).
Wer ein Jahr ehrenamtlich tätig ist, liest „Weg nach 6 Jahren (Anspruch)“.
Vorschlag: „Deutsch B2, oder Deutsch und seit mindestens 3 Jahren besonderes Engagement“.

**K1-6 Staatsbürgerschaft Bild 7: Ausnahme vom Nachweis zu weit (falsche Entwarnung).** `staat-nachweis.dot` `ausn`.
a) „nicht handlungsfähig“: § 10a Abs 2 Z 4 nimmt nur „andere, **nicht nur allein auf Grund ihres Alters** selbst nicht handlungsfähige Fremde“ aus. Eine 16-jährige Person antwortet „ja“ und überspringt Deutsch und Prüfung.
b) „früher 10 Jahre Österreicher“: § 10 Abs 4 Z 1 verlangt „ununterbrochen“, Verlust „auf andere Weise als durch Entziehung“ und Aufenthalt im Bundesgebiet.
Vorschlag: beide Merkmale wörtlich, notfalls die Frage teilen.

## K2: unehrlich, Umkehrschluss, Widerspruch

**K2-1 Sackgassen.** `staat-dauer.dot` `erstr`=ja endet bei `kerstr`. Ein erwachsenes Kind (Kasten: „minderjährig und ledig“) oder ein Ehepartner mit eigenem 30-Jahre- oder 6-Jahre-Weg erfährt davon nichts. Ebenso `staat-wege.dot` `stl`=ja (wer 30 Jahre alt und staatenlos ist, hat auch § 12 und § 11a) und `abst`=ja (frühere Staatsbürger landen bei „Vielleicht sind Sie schon Österreicher“).
Vorschlag: in jedem dieser Kästen „Sonst: Bild 2“.

**K2-2 Frühere Staatsbürger lesen „Derzeit nicht“.** `frueher` sagt „Sonst auch Bild 2“. § 10 Abs 4 Z 1 sieht von der Wartezeit **und** vom Hindernis der Verwaltungsstrafen (§ 10 Abs 2 Z 2) ab. Bild 3 `derzeit` nennt weder § 10 Abs 4 noch § 12 Z 2 noch § 13; Bild 5 `verwaltung` sagt „Derzeit nicht“.

**K2-3 Kinderbetreuungsgeld zu weit.** `einkommen` und Seite („Zeiten mit Kinderbetreuungsgeld gelten als gesichert“). § 10 Abs 5 letzter Satz: nur wenn **in den letzten geltend gemachten sechs Monaten** vor dem Antrag bezogen.

**K2-4 Militärdienst.** `staat-militaer.dot` `heer` fragt „eingetreten …, oder wollen Sie das?“; der Kasten `entzug` sagt dann „Die Staatsbürgerschaft ist zu entziehen“. § 32 verlangt den Eintritt. Vorschlag: für „wollen“ ein eigener Kasten („Nach dem Eintritt wäre sie zu entziehen“). Die Seite („wenn ein Eintritt vorliegt“) widerspricht dem Bild.

**K2-5 Flüchtlinge.** `aflucht`: „wenn kein Verfahren zum Entzug läuft“. § 11a Abs 7: auch die **Voraussetzungen** für die Einleitung dürfen nicht vorliegen.

**K2-6 Ausschluss von der Einberufung ohne Nachweis-Folge.** `gesperrt`: § 25 Abs 1 Z 4 verlangt „**nachweislich**“; nach § 26a Abs 4 Z 4 **erlischt** der Ausschlussgrund, wenn der Nachweis nicht fristgerecht kommt. Frage und Kasten nennen beides nicht (nur „alle 2 Jahre nachweisen“).

**K2-7 Zivildienst-Aufschub nach dem Grundwehrdienst.** `zaus` fragt nach dem Jahr der Stellung. Nach § 14 Abs 1 Satz 2 zählt dann der Tag, an dem die Zivildienstpflicht entsteht. Das steht nur im Seitentext; das Bild führt in beide Richtungen falsch.

**K2-8 Waffenverbot unvollständig.** `zivi-abgeben.dot` `waffen`: „kein Erwerb und Besitz“ (ohne Gegenstand), das **Führen von Schusswaffen** fehlt. § 5 Abs 5: Erwerb und Besitz verbotener Waffen, Kriegsmaterial, genehmigungspflichtiger Schusswaffen „sowie das Führen von Schusswaffen“.

**K2-9 § 58c Abs 2 Z 1 fehlt in der Weiche.** `verf` fragt „geflohen, deportiert oder ums Leben gekommen“. Z 1 erfasst Staatsbürger, die 1933 bis 1945 ohne Hauptwohnsitz im Inland waren, weil sie bei Rückkehr oder Einreise Verfolgung zu befürchten hatten. Sie und ihre Nachkommen (Abs 3) antworten „nein“ und kommen zu den Wartezeiten.

**K2-10 Ehe-Ausnahme zu weit.** `aehe`: „zweite Ehe mit derselben Person nach Scheidung“. § 11a Abs 3 schließt nur aus, wenn **außerdem** diesem Ehegatten nach der Scheidung die Staatsbürgerschaft wegen Heirat mit einem Staatsbürger verliehen wurde.

**K2-11 „Abbruch“ statt „Unterbrechung“.** `zivi-wehraufschub2.dot` `weit`. § 26 Abs 3 Z 2: „eine **Unterbrechung** dieser Ausbildung eine außerordentliche Härte“. „Abbruch“ ist strenger und führt zu „nein“.

## K3: fehlende Prüfung oder Angabe

1. **„ununterbrochen“ fehlt** in `ehe`, `sechs`, `w15`, `fl`, `w10` (§§ 10, 11a, 12, 15). Messgröße wörtlich.
2. **Einkommensfrage ohne Maßstab** (`eink`): „Reichten … ?“ ohne Richtsätze nach § 293 ASVG und Abzug regelmäßiger Aufwendungen (§ 10 Abs 5). So nicht beantwortbar.
3. **Ehe** (`ehe`): „Seit 5 Jahren mit einer Österreicherin verheiratet“ liest sich, als müsse der Partner seit 5 Jahren österreichisch sein. § 11a Abs 1 verlangt 5 Jahre Ehe.
4. **Aufenthaltshindernisse** (`verbot`): „ein anderes Hindernis“ verdeckt § 10 Abs 2 Z 1 (Tatsachen nach § 53 Abs 2 Z 5, 7, 8 und Abs 3 FPG) und Z 4. Laien antworten „nein“.
5. **Frühere Fassungen** (Verlust Bild 1 bis 4): kein Hinweis, dass ein früherer Erwerb nach dem damals geltenden Recht beurteilt wird; die Bilder antworten mit „damals … nicht verloren“ nach heutigem Text. Wie weit die alten Fassungen abweichen, habe ich nicht geprüft (unsicher).
6. **Zivildienst Bild 3**: Die Sechsmonats-Gewährleistung (§ 1 Abs 2 Satz 1) wird nicht gefragt; die Seite stellt sie über das Ruhen. Praktisch nur bei Einberufung mit Zustimmung vor Ablauf (§ 24 Abs 1 WG, auch ab 2027), daher K3.
7. **`falsch`**: „jahrelang“ verliert Personen mit geleistetem Grundwehr- oder Zivildienst, für die keine 15 Jahre nötig sind (§ 57 Abs 3).
8. **Ausländisches Finanzvergehen** (`straf`: „auch im Ausland“): § 10 Abs 1 Z 3 nennt nur inländische Gerichte; ein ausländisches Urteil zählt höchstens über Z 2 (Vorsatz, auch hier gerichtlich strafbar). Unsicher.
9. **`zsp`** fasst § 14 Abs 2 Satz 1 und 2 zusammen: die Jahresfrist der Zuweisung (Satz 1) und „ohne zugewiesen zu sein“ (Satz 2) fehlen.

## K4: Text

1. Verlust-Seite: „haben, Die Bilder 2 bis 4“ (Satzzeichen).
2. Titel und Linktext weichen ab: „Kann ich österreichische Staatsbürgerin …“ / „Kann ich Österreicherin … werden?“; „Verliere ich …, wenn ich eine zweite annehme?“ / „Verliere ich die Staatsbürgerschaft?“; „Bis wann, was gilt?“ / „Bis wann?“.
3. `folgt`: „(oder wäre das so, hätten Sie sie nicht)“ ist unverständlich. Besser: „oder wären Sie gefolgt, hätten Sie sie nicht schon gehabt“.
4. Kasten `gesperrt` verlinkt § 26a, die Aussage steht in § 25.
5. Seite Verleihung: „Ausgenommen sind etwa …“ nach dem B2-Satz liest sich als Ausnahme vom B2-Zeugnis; gemeint ist der Nachweis nach § 10a Abs 1.
6. „mehrmals“: Das Gesetz sagt „mehr als einmal“.
7. `voroffen`: § 30 bestätigt, **dass** man ausscheidet, nicht „ob“.
8. `antrag` (Beibehaltung): Pflegschaftsgericht (§ 28 Abs 4) fehlt; „ab 14 mit Ihrer Zustimmung“ ist unklar (gemeint: des Kindes).
9. `waffen`: „für den Beruf keine“ trifft Berufsjäger nicht (Ausnahme „Ausübung der Jagd“); traditionelle Schützenvereinigungen fehlen.
10. `wid`: „den Zivildienst widerrufen“ → „die Zivildiensterklärung widerrufen“.

## Pflichttabelle (eigene, am Normtext)

| Blatt | Norm | Ergebnis |
| --- | --- | --- |
| `a30` | § 12 Abs 1 Z 1 lit a | stimmt |
| `a15` | § 12 Abs 1 Z 1 lit b | Ausschluss fehlt (K1-4) |
| `aehe` | § 11a Abs 1, 3 | Ausnahme zu weit (K2-10) |
| `a6` | § 11a Abs 4, 6 | K1-5 |
| `aflucht` | § 11a Abs 7 | K2-5 |
| `e10` | § 10 Abs 1 Z 1 | stimmt (K3-1 zur Frage) |
| `derzeit` | alle Wege | K2-2 |
| `weiter5`, `weiter6` | § 10 Abs 1, 2, § 15 | K3-4, K3-8; sonst stimmt |
| `weiter7` | § 10 Abs 1 Z 7, Abs 1b | K3-2; ärztliches Gutachten nicht genannt |
| `antrag` (Verleihung) | §§ 10a, 10 Abs 3, 19, 20 | K1-6, sonst stimmt |
| `geschuetzt` | §§ 27 Abs 1, 28 Abs 3 | stimmt |
| `knicht` (2 Bilder), `w3`, `ohne` | § 27 Abs 1 bis 3 | stimmt für den gefragten Weg; K3-5; bei `ohne` ist § 29 nicht erwähnt |
| `neigen`, `nerstr` | § 29 | stimmt (Sprache K4-3) |
| `verloren`, `kverl`, `erstr` | §§ 27, 29 | stimmt; EU-Ausnahme bei `verloren` genannt |
| `milnein` | § 32 | stimmt |
| Zivildienst `jasof`, `janach` | § 1 Abs 2, 4 | stimmt (Hemmung der Jahresfrist nicht genannt) |
| Zivildienst `ausg`, `nurt`, `ruhtw`, `ruht3`, `ruhte` | §§ 1, 5a, 6 Abs 6 | K1-1, K3-6; sonst stimmt |
| `abkommen`, `gesperrt` | § 25 Abs 1 | K1-3, K2-6 |
| `keingr`, `zkein` | §§ 26 WG, 13, 14 ZDG | „derzeit“; K2-11, K3-9. Ausschlüsse Haft und Entwicklungshilfe (§ 25) nicht gefragt |

„Weiß nicht“ führt in keinem Bild zu einer Entwarnung. Die Einleitungen nennen nur vorhandene Bilder. `ris=`-Verweise: bis auf K4-4 passend.

## Sonst in Ordnung

* Jahreswechsel: StbG und ZDG haben in der Bestimmungsliste am 2. 1. 2027 dieselben Fassungen wie am 30. 12. 2026. Im WG sind unter anderem § 20 und § 24 neu; sechs Monate Grundwehrdienst und die Sechsmonatssperre bleiben, §§ 25, 26, 26a sind unverändert. Die Aussagen der Seiten dazu stimmen, auch die vier Monate nach Widerruf (§ 6 Abs 5 ZDG).
* `ruhtNachWiderruf`: Beginn, Jahresdauer und beide Fälle stimmen.
* VwGH Ra 2021/01/0356 und Ra 2023/01/0110: Die Rechtssätze stützen die Sätze der Seite.
* Stichproben gegen RIS (Stichtag 1. 1. 2027): § 64a StbG, § 5 und § 5a ZDG, § 25 WG.

## Nicht geprüft

* Kein Build, keine Mutation, keine Werkzeugläufe (nur gelesen); die 69 Prüfungen ohne Lean nicht wiederholt.
* Bilder nicht als Grafik angesehen; `stand/`-Dateien, `tools/DotExport.lean`, `verify/option_alle.json` nicht geprüft.
* Frühere Fassungen der §§ 27 bis 29; EuGH Tjebbes; VwGH-Volltexte; Ra 2025/01/0217.
* §§ 33 bis 37 StbG nur so weit, wie für die Bilder nötig; ABGB zur Handlungsfähigkeit; § 53 FPG; Strafbarkeit des Nichtfolgens (ZDG, WG).
* Fassungen 2030 nicht selbst verglichen.
