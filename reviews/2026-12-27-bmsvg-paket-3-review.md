# Review BMSVG Paket 3 (§§ 45 bis 67), Zweig `bmsvg-3`

Stand 27. Dezember 2026. Nur gelesen; kein Build, keine Mutation, kein Gate. Pfade der Module unter
`AustrianLawLean/BMSVG/`, Zeilennummern auf dem Zweig. Ergebnisse sind von Hand gerechnet.

Zahl je Klasse: **K1: 4, K2: 8, K3: 8, K4: 7.**

Kürzel: A55 = `SelbstaendigenAuszahlung55.lean`, S49 = `Selbstaendigenvorsorge49.lean`, U47 = `Uebertritt47.lean`,
F = `AustrianLawLean/Fragen/Selbstaendigenvorsorge.lean`.

## K1: falsches Rechtsergebnis

### K1-1 Pensionisten vom 1. Jänner 2014: `beitragspflicht` sagt „nein“, die Pflicht läuft weiter
S49:275–285. § 73 Abs 23 Satz 4 und 5 fehlen ganz (auch im Kopf):
„Personen, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes eine Eigenpension aus der gesetzlichen
Pensionsversicherung beziehen und der Selbständigenvorsorge nach dem 4. Teil unterliegen, können bis zum 31. Dezember
2014 schriftlich gegenüber der Sozialversicherungsanstalt der Gewerblichen Wirtschaft erklären, keine Beiträge nach dem
4. Teil mehr zu leisten. Die Beitragspflicht endet mit Ende des Kalendermonats, in dem diese Erklärung bei der
Sozialversicherungsanstalt der Gewerblichen Wirtschaft einlangt.“
Für diese Gruppe ist es umgekehrt: Ohne Erklärung wird weiter gezahlt. Beispiel: Pension 1. 1. 2013, Verständigung
eingetragen, keine Erklärung, Tag 1. 1. 2015: Modell `nein`, Gesetz `ja`. Ohne Verständigung `offen` (auch das hält ein
Beispiel fest, Ende von S49).
Vorschlag: Bei `inanspruchnahme` vor 2014 eigener Zweig mit der Ausstiegserklärung (bis 31. 12. 2014, schriftlich, Ende
mit dem Monatsletzten); mindestens `offen`.

### K1-2 Fünf Jahre ohne Beiträge: 36 Monate sind nicht nötig; Frage und Befund sagen das Gegenteil
F:19–23, `site/befunde.md:94`, A55:109–121, Kopf A55.
§ 55 Abs 2: „Die Verfügung über die Selbständigenvorsorge kann verlangt werden 1. jedenfalls ab der Inanspruchnahme
einer Eigenpension … oder 2. wenn der Anwartschaftsberechtigte seit mindestens fünf Jahren keine Beiträge … zu leisten
hat und der Anwartschaftsberechtigte die Voraussetzung nach der Z 1 oder Z 2 des Abs. 1 erfüllt.“
Z 2 verlangt nur das Ereignis nach Z 1 oder Z 2, nicht die 36 Monate aus dem Schlussteil. Die Frage sagt „Den Anspruch
gibt es erst, wenn … Sie 36 Beitragsmonate gesammelt haben“, der Befund „braucht es zwei Jahre Abstand und 36
Beitragsmonate“: falsche Absage für alle mit kurzer Beitragszeit.
Das Modell antwortet `offen` (`anspruch ⟨2026,3,2⟩ none (ruhenGewerbe, 1. 3. 2021) 12 true false`) mit Verweis auf
§ 58 („bei Vorliegen der Anspruchsvoraussetzungen“). Derselbe Satz gilt für den Pensionsweg, dort sagt das Modell mit
einem Beitragsmonat `ja`; bei Arbeitnehmern (§ 14 Abs 4 Z 3, `Abfertigung.ausnahmeAbs4`) gehen die fünf Jahre ebenso
den 36 Monaten vor. `offen` ist damit uneinheitlich.
Vorschlag: `ja` (ab 2014; davor war Abs 2 mit „sofern … jedenfalls“ gleich im Ergebnis); Frage und Befund um „oder seit
fünf Jahren keine Beiträge mehr“ ergänzen.

### K1-3 „Wer nichts erklärt, … das Geld bleibt veranlagt“ ist bei Pension falsch
`site/befunde.md:94`. Der Satz folgt direkt auf „Ab der Eigenpension kann man sofort verfügen.“
§ 58 Abs 4: „Die BV-Kasse hat nach dem Ablauf von drei Monaten … den Kapitalbetrag zum Ende des Folgemonats …
auszuzahlen, sofern der Anwartschaftsberechtigte nicht vorher über den Kapitalbetrag verfügt hat.“
§ 58 Abs 2 nennt für die Weiterveranlagung nur Abs 1 und Abs 2 Z 2 des § 55, nicht die Pension. Die Antwort zu
`frage_selbst_pension_auszahlung` sagt das Richtige: Befund und Frage widersprechen einander.
Vorschlag: „Wer nach Ruhen oder Ende nichts erklärt, bleibt veranlagt; bei Pension zahlt die Kasse von selbst aus.“

### K1-4 § 48 Abs 2 Satz 3: „insoweit“ fällt weg
U47:215–221. `.uebergetreten ausdruecklich ber => if ausdruecklich then 0 else mehr - ber`.
„Wird bei einer Vereinbarung gemäß § 47 Abs. 1 und 2 dieser übersteigende Anspruch in ausdrücklicher Form
berücksichtigt, treten insoweit die vorangeführten Regelungen außer Kraft.“
Beispiel: 12 statt 9 Monatsgehälter, ausdrücklich berücksichtigt nur eines der drei: Modell `some 0`
(`bmsvg_guenstigere_regelung` hält genau das fest), Gesetz: zwei bleiben. `ber` wird in diesem Zweig ignoriert.
Vorschlag: in beiden Zweigen `mehr - berücksichtigter Teil`; Beispielsatz und Doc („keines“) ändern.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

* **K2-1 Erlöschen der Berechtigung `offen`, Beendigung `nein`** (A55:92–97). § 55 Abs 1: „nach mindestens zwei Jahren“
  … „des Ruhens“ …, „oder nach dem Erlöschen“ … „oder“ … „nach der Beendigung der betrieblichen Tätigkeit“. „nach dem
  Erlöschen“ ist gebaut wie „nach der Beendigung“ (Z 2), wo das Modell die zwei Jahre anwendet; § 67 Abs 1 („nach dem
  Ende“) ebenso, und § 60 Abs 3 sagt „zwei Jahre nach der Ruhendstellung der Gewerbeausübung, nach dem Erlöschen …
  oder der Beendigung“. Vorschlag: `erloeschen` wie `betriebBeendet`, Lesart im Kopf.
* **K2-2 `weiterveranlagt`** (A55:163–166). (a) Kein Anlass als Eingabe: Mit dem Pensionstag als `zeitpunkt` kommt `ja`,
  obwohl § 58 Abs 4 auszahlt (Abs 2 gilt nur für „§ 55 Abs. 1 und Abs. 2 Z 2“). (b) Jede rechtzeitige Erklärung ergibt
  `nein`, auch eine, die die Weiterveranlagung verlangt (§ 58 Abs 1 Z 2). (c) Kein Datum vor 2008. Vorschlag: Anlass und
  Inhalt der Erklärung als Eingaben; sonst bei Erklärung `offen`.
* **K2-3 Mündliche Erklärung bei laufender Monatsfrist** (S49:263–266, 284). Verständigung 10. 3., mündlich am 12. 3.,
  heute 15. 3.: `beitragspflicht = nein`, obwohl bis 10. 4. noch schriftlich erklärt werden kann. Vorschlag: bei
  laufender Frist `offen`.
* **K2-4 Zeile „Als Selbständiger ohne Vorsorgekasse für Mitarbeiter eine Vorsorgekasse wählen … Die Kasse wird
  zugewiesen“** (`site/fristen.md:240`). Gilt nur für den 4. Teil (GSVG-Krankenversicherung). Im 5. Teil ist § 27a
  ausgenommen (§ 62 Abs 2: „… 27 Abs. 1 bis 3 und 8, 27a“), dort wird niemand zugewiesen und niemand muss wählen:
  falscher Alarm etwa für Anwälte und Bauern. Vorschlag: „Als Selbständiger mit GSVG-Krankenversicherung …“ (auch in
  `verify/test_uebersicht_fristen.py`).
* **K2-5 `verfuegungsInfoRechtzeitig`** (S49:509). § 60 Abs 3: „zwei Jahre nach der Ruhendstellung …, binnen eines
  Monats nach der Verständigung“ …. Die zwei Jahre kommen nicht vor: Ruhen 1. 1. 2025, Verständigung 15. 1. 2025,
  Information im Jänner 2027 ergibt `nein`. Vorschlag: Tag des Ereignisses als Eingabe; fallen die Anknüpfungen
  auseinander, `offen`.
* **K2-6 `zinsertragHinweisPflicht false = ja`** (S49:505), auch ohne Zinsgarantie und für jede Zeit. § 60 Abs 2
  Schlussteil Satz 4 setzt den Zinsertrag nach Z 5 („auf Basis der gewährten Zinsgarantie“) voraus; § 60 gilt in dieser
  Fassung erst seit 1. Oktober 2024. Vorschlag: `mitZinsgarantie` und Datum wie bei `fehlendeKontoangaben`.
* **K2-7 Antworten vor der gelesenen Fassung.** `faelligkeitVerkuerzbar` (A55:221) sagt für jede Zeit `nein`/`offen`; die
  Fassung bis 2020 (`NOR40094138`) hatte den Satz nicht. Dort galt beim Aufschub „14 Tage vor Fälligkeit“, das Modul
  rechnet undatiert „vor der Auszahlung“. `abfuehrenBis` (S49:298) rechnet auch 2008, wo § 73 Abs 8 Satz 5 bis 7 anderes
  anordnet („bis längstens 10. Februar 2009“; `abfuehrenBis ⟨2008,3,31⟩` ergibt 10. Mai 2008). Vorschlag: Datum oder
  Einschränkung im Kopf.
* **K2-8 `zweiterTeilGilt`** (S49:205) antwortet `true` für Stellen außerhalb des 2. Teils (etwa § 6 oder § 14 Abs 2),
  die § 50 Abs 1 ausschließt. Vorschlag: außerhalb §§ 18 bis 45a `none`.

## K3: fehlende Prüfung

* **K3-1 Frist ohne Zeile:** § 58 Abs 2 (sechs Monate für die Erklärung) fehlt auf der Fristen-Seite; für Arbeitnehmer
  steht die entsprechende Zeile dort. Folge „bleibt veranlagt“.
* **K3-2 `restSofortFaellig`** (U47:173): § 47 Abs 6 zählt bei den 36 Monaten die Dienstzeit vor dem Wechsel mit; die
  Eingabe sagt das nicht, und `bmsvg_rest_bei_ende` mit 35 Monaten lädt zum Fehler ein (ein Ratenplan setzt ja eine
  Übertragung voraus). Beim Tod mit unter 36 Monaten ist „ausgenommen die in § 14 Abs. 2 genannten Fälle“ gegen § 14
  Abs 5 („unabhängig vom Vorliegen der Voraussetzungen nach Abs. 2“) zweifelhaft: als Lesart nennen oder `offen`.
* **K3-3 `uebertragungNachDreiJahren`** (A55:173): § 58 Abs 3 erlaubt die Verfügung „im Sinne des Abs. 1 Z 3“; Z 3 ist
  die Übertragung nach Wiederaufnahme oder in die Kasse eines neuen Arbeitgebers. Ob das hier Voraussetzung ist, bleibt
  ungenannt und ungeprüft; das Modell sagt `ja`.
* **K3-4 `verfuegungZulaessig .uebertragung`** ergibt zusammen mit `anspruch` ohne Pension nie `ja`, wenn die Tätigkeit
  wieder aufgenommen ist (`anspruch` gibt dann `offen`, A55:114), also gerade im Fall der Z 3. Beide abstimmen.
* **K3-5 `@key` ohne Rechnung:** `p55/abs4/satz2` (A55, Auftrag an die Kasse) wird nirgends gerechnet.
* **K3-6 `@nicht-modelliert`:** `p45a/abs1/satz1` („sind von BV-Kassen gemäß § 18 zu tragen“) ist eine klare Regel, der
  Grund „hängt am Verweis“ trägt nur die Höhe. `p52/abs2/satz7` ist eine bedingte Meldepflicht (rechenbar); „ohne Frist
  oder Folge“ schließt das nicht aus. Die übrigen angesehenen Zeilen (p45/abs2 zwei, p45a sieben, p49 zwei, p50/abs2 und
  3, p52 Sätze 1, 4, 5, 6 und abs4/satz2, p59, p60 fünf, p61, p62 fünf, p64 sieben, p65/abs1) sind vertretbar.
* **K3-7 Beitragsgrundlage:** Die Höchstbeitragsgrundlage kommt nirgends vor; `beitragCent` sagt nicht, dass die Eingabe
  schon gedeckelt sein muss (§ 52 Abs 3 verweist auf die GSVG-Grundlage).
* **K3-8 Grenztests zu den Befunden oben fehlen** (Altpensionist 2014, fünf Jahre mit unter 36 Monaten, teilweise
  berücksichtigter Mehranspruch).

## K4: Text

* **K4-1** F:34: „Nicht unbedingt.“ statt Ja oder Nein (derselbe Punkt wie im Review zu Paket 2). Vorschlag: „Nein.“ und
  „nachdem die Kasse von der Pension verständigt wurde“ (Laien denken an die eigene Verständigung).
* **K4-2** F:21 und `befunde.md:94`: Nicht gesagt, dass die 36 Monate seit der ersten Zahlung nach § 52 Abs 1 zählen (ob
  Zeiten als Arbeitnehmer mitzählen, fragt sich jeder; der Wortlaut nennt sie nicht). Der Befundtitel „erst nach zwei
  Jahren“ ist neben Pension und Tod zu allgemein.
* **K4-3** Rechtsprechungsvermerke: U47 und Paketbericht „zu §§ 48 … nichts gefunden“ stützen sich auf Normsuchen in
  Rechtssätzen; die Textsuche `'§ 48 BMSVG'` findet OLG Wien 10Ra66/12t (kollektivvertraglicher Anspruch neben
  Abfertigung neu). Die Textsuche `'§ 47 BMSVG'` findet 9ObA83/13s (Schriftform; Anfechtung wegen List nicht in Frage
  gestellt), nicht genannt. S49 „OGH … Suchwort ‚Selbständigenvorsorge‘ 0“: in den Entscheidungstexten sind es 2
  (10Ob49/24i, 2Ob180/24w; soweit angesehen nicht einschlägig). Suchform angeben.
* **K4-4** S49:411–414, `aussetzenZulaessig`: Doc „bis zur Eigenpension“; § 64 Abs 2 nennt auch die Pension „einer
  Wohlfahrtseinrichtung einer Kammer der freien Berufe“.
* **K4-5** U47:91–97: `vorsaetzlich = false` heißt stillschweigend fahrlässig; „ohne Verschulden“ lässt sich nicht
  eingeben. Im Doc sagen.
* **K4-6** Paketbericht und U47 zu § 47 Abs 5 und 6 („seit 2013“): Inhaltlich standen beide vorher als Abs 6 und 7; neu
  war der Wegfall des alten Abs 5 („Übertragungen nach Abs. 3 sind nur bis zum 31. Dezember 2012 zulässig“). Diese
  aufgehobene Befristung erwähnt kein Modulkopf, obwohl Leser danach suchen.
* **K4-7** A55, Kopf („Der Anspruch entsteht … oder ab der Eigenpension“) um die fünf Jahre ergänzen.

## Fragen des Auftrags

* **§ 55:** zwei Jahre beim Erlöschen K2-1; fünf Jahre K1-2; Tod (Ehegatte, Partner, Kinder mit Familienbeihilfe, drei
  Monate, Verlassenschaft, Ausgleich nach Satz 5) stimmt; Arbeitnehmerzeiten K4-2.
* **§§ 49 bis 54:** Pflichtkreis, 1,53 vH, vorläufige Grundlage, Vortag der Pension, ein Monat, sechs Monate und
  Zuweisung, Einhebung durch die SVS stimmen; Ausnahmen K1-1, K2-3, K3-7. Ein Mindestalter nennt der gelesene 4. Teil
  nicht. Verzug: nur Verweis auf das GSVG.
* **§§ 62 bis 67:** Gruppen, ein Jahr, 31. Dezember 2008, kein Einstellen, Kündigung wie § 12: stimmt. Die drei neuen
  Fristenzeilen passen in Dauer, Beginn und Folge (bis auf K2-4). Am Randtag rückt ein freier Tag, der 24. Dezember
  zählt; das ist die materielle Frist wie bei den Nachbarzeilen. Von Hand: Kasse 15. 1. 2026 → 15. 7. nein, 16. 7. ja;
  Weiterzahlen 10. 3. → 10. 4. läuft, 11. 4. nein; Beitritt 1. 3. 2023 → 1. 3. 2024 ja, 2. 3. nein.
* **§ 47:** Schriftform, beide Seiten, fünf Jahre, Fünftel, 6 vH (Rechnungszinsen, nicht Verzugszinsen), Ratenplan ab
  2008 stimmen. Die Befristung der Übertragung bis 2012 ist aufgehoben (§ 73 Abs 18). RS0123581 und 9ObA10/16k tragen,
  was in U47 steht.
* **§§ 56 bis 58:** Höhe, Fälligkeit (zweitfolgender Monat), fünf Bankarbeitstage, Einklang mit `AuszahlungFaellig15`
  stimmen; K2-2, K2-7, K3-3, K3-4.
* **Ab 2028:** In §§ 45 bis 67 nennt § 73 Abs 43 nur, was der Bericht sagt (§ 45 und § 45a weg, § 47 Abs 7, § 51 Z 4,
  § 63 Z 4).
* **Meldepflichten:** §§ 54, 66 sind gerechnet; die Meldungen nach GSVG und BSVG nur verwiesen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `zweiJahreUm` | 55/1, 67/1 | K2-1; sonst stimmt |
| `anspruch` | 55/1–2, 67 | K1-2 |
| `verfuegungZulaessig` | 58/1 | Text stimmt; K3-4 |
| `angehoerigeDuerfen` | 55/3 S 2 | stimmt |
| `weiterveranlagt` | 58/2 | K2-2 |
| `uebertragungNachDreiJahren` | 58/3 | K3-3 |
| `zaehlungNeu` | 55/1, 67/1 | stimmt |
| `hoeheCent` | 56 | stimmt (Abs 3 und Tod als Lücke genannt) |
| `faelligAm`, `zahlungBis` | 57/1 S 1 | stimmt |
| `faelligkeitVerkuerzbar` | 57/1 S 2 | Text stimmt; K2-7 |
| `gehoertZumViertenTeil` | 49/2 | stimmt |
| `gruppen62` | 62/1 | stimmt |
| `zweiterTeilGilt` | 49/2, 62/2 | K2-8 |
| `ersterTeilGilt` | 50/1, 62/3 | stimmt |
| `anwartschaftsberechtigt` | 51 Z 1, 63 Z 1 | stimmt |
| `dauerhafterDatentraeger` | 51 Z 3, 63 Z 3 | stimmt |
| `grundlageCent`, `beitragCent` | 52/1, 3 | stimmt; K3-7 |
| `weiterzahlenRechtzeitig` | 52/1a | stimmt; Aufrufer K2-3 |
| `beitragspflicht` | 52/1, 1a | K1-1, K2-3 |
| `erstattung` | 52/2 S 3 | stimmt |
| `abfuehrenBis` | 52/2 S 2, 64/5 S 4 | Text stimmt; K2-7 |
| `unwirksamerTeilCent` | 52/4, 64/9 | stimmt |
| `kassenWahl`, `zuweisungNoetig` | 53/1–2 | stimmt |
| `fehlendeVertragsangaben` | 53/3, 65/2 | stimmt (ohne Datum) |
| `auskunftErfuellt` | 54, 66 | stimmt |
| `beitrittMoeglich`, `dauerNach` | 64/1 | stimmt |
| `aussetzenZulaessig` | 64/2 | K4-4 |
| `grundlageDerGruppe`, `einhebungDurch` | 64/3–7 | stimmt |
| `nachrichtRechtzeitig`, `fehlendeKontoangaben` | 60/2, 3 S 2 | stimmt |
| `zinsertragHinweisPflicht` | 60/2 S 4 | K2-6 |
| `verfuegungsInfoRechtzeitig` | 60/3 S 1 | K2-5 |
| `hoechstStrafeEuro` | 45/1 | stimmt; K4-5 |
| `uebertrittMoeglich` | 47/1, 3 Z 1 | stimmt |
| `eingefroren` | 47/2 | stimmt |
| `rateCent`, `zinsenCent`, `ratenplan`, `planZulaessig` | 47/3 Z 2–3 | stimmt (Lesarten genannt) |
| `restSofortFaellig` | 47/3 Z 4 | K3-2 |
| `nachUebertritt`, `zehnJahreDienstzeit` | 47/4–6 | stimmt |
| `abweichungWirksam` | 48/1 | stimmt |
| `bleibendeMonatsentgelte` | 48/2 | K1-4 |

## Rechtsprechung

12 Suchabrufe (OGH/OLG, VwGH, VfGH), Grenze erreicht.
* Ganz gelesen: RS0123581, 9ObA10/16k, Ra 2016/08/0059 (Rechtssatz 5), Ro 2024/08/0002 (Rechtssatz 4), B2038/08
  (Beschluss über die aufschiebende Wirkung; im Modul so gekennzeichnet). Zitate, Gerichte, Geschäftszahlen und
  Einordnungen stimmen.
* E2536/2016, 3Ob192/14b, 8ObA96/21g nur auszugsweise: Die knappe Einordnung in U47 passt dazu.
* „Zu §§ 55 bis 58 und 67 nichts gefunden“: die Stichproben (Textsuche `'§ 55 BMSVG'`, VwGH mit „fünf Jahren“) ergaben
  ebenfalls nichts.

## Werkzeuge und `stand/`

`stellen.py --streng`: 0 Fehler, 18 Warnungen (ganzes Repo). `hinweise.py --nur-fehler`: 0. `zitate.py` mit RIS für die
drei Module und die Fragen: OK. `zitate_gate.py`: kein neuer Fehler (1500, Bestand 1581). `check_sources.sh
--ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße, 12 Warnungen. `doppelte-saetze.py`: keine Treffer.
`test_uebersicht_fristen.py`: OK. `stand/`: nichts verloren, jede in den Modulen zitierte Dokumentnummer vorhanden.
Kein geändertes veröffentlichtes Ergebnis gefunden, `CORRECTIONS.md` braucht keine Zeile.

## Nicht geprüft

* Kein Build: Beispielsätze nur gelesen. `site/build.py` nicht ausgeführt (dort nur eine Zeile dazu).
* Materialien nicht gelesen.
* 10Ra66/12t und 9ObA83/13s nur an den Fundstellen zu §§ 47 und 48 angesehen.
* Frühjahr 2020 für die neuen Fristen nicht gesondert geprüft; § 33 AVG für die Erklärung nach § 52 Abs 1a nicht
  vertieft.
* Verhältnis von § 56 zu § 24 beim Tod; § 48 Abs 2 Satz 4 (was zum „zu berücksichtigende[n] Ausmaß“ zählt).

## Erledigung

Stand 27. Dezember 2026. Jeder Befund wurde am Normtext (RIS) geprüft; alle tragen, soweit unten nichts anderes steht.

* **K1-1:** neue Funktion `beitragspflichtAltpension` (§ 73 Abs 23 Satz 4 und 5) und neues Feld `ausstiegErklaert`; Satz
  `bmsvg_altpensionist_zahlt_weiter`. Beispiel: Pension 1. 1. 2013 ohne Erklärung, Tag 1. 1. 2015: jetzt `ja` (vorher
  `nein`). Inanspruchnahme genau am 1. Jänner 2014 ist `offen` (Lesart im Kopf).
* **K1-2, K4-7:** fünf Jahre ohne Beiträge geben `ja`, wenn das Ereignis zwei Jahre zurückliegt, davor `offen`
  (Abs 2 Z 2 verweist nur auf Z 1 oder Z 2 des Abs 1, nicht auf die 36 Monate; so auch § 14 Abs 4 Z 3). Beispiel: Ruhen
  März 2021, zwölf Monate, fünf Jahre ohne Beiträge, 2. März 2026: jetzt `ja` (vorher `offen`). Fassung 2013
  (`NOR40122529`) verlangte das Ereignis auch für die Pension; das ändert für die Antworten nichts (vor 2014 `offen`).
* **K1-3, K2-2:** `weiterveranlagt` nimmt Anlass und Inhalt der Erklärung; Befund geteilt in Ruhen/Ende und Pension.
  Beispiel: Pension ohne Erklärung `nein` statt `ja`; Erklärung zur Weiterveranlagung nach Ruhen `ja` statt `nein`.
* **K1-4:** `Lage48.uebergetreten` trägt nur die berücksichtigten Monatsgehälter, gerechnet wird `mehr - berücksichtigt`
  (Satz 3 und Satz 4 rechnen gleich). Beispiel: 12 statt 9, eines berücksichtigt: 2 statt 0.
* **K2-1:** `erloeschen` wie `betriebBeendet` (Lesart mit § 60 Abs 3 und § 67 Abs 1). Beispiel: ein Jahr nach dem
  Erlöschen `nein` statt `offen`.
* **K2-3:** laufende Frist `offen`, auch nach mündlicher Erklärung. Beispiel: mündlich 12. März, heute 15. März: `offen`
  statt `nein`.
* **K2-4, K3-1:** Zeile auf GSVG-Krankenversicherung eingeschränkt; neue Zeile `selbstErklaerung` (sechs Monate, § 58
  Abs 2, Folge ‚bleibt veranlagt‘), Satz `wirkt_selbstaendigenvorsorge`, Test und Prüfsummen.
* **K2-5:** neue Eingabe Tag des Ereignisses; Verständigung vor dem zweiten Jahrestag `offen`.
* **K2-6:** Versandtag und Zinsgarantie als Eingaben; ohne Garantie `offen`.
* **K2-7:** `faelligkeitVerkuerzbar` ab 16. Dezember 2020; `abfuehrenBis` erst für Zahlungen ab Februar 2009 (sonst
  `none`); Aufschub-Fassung im Kopf genannt.
* **K2-8:** `zweiterTeilGilt` außerhalb §§ 18 bis 45a `none`.
* **K3-2:** `restSofortFaellig` rechnet die Monate vor und nach dem Wechsel zusammen; Tod mit weniger als 36 Monaten
  `offen`.
* **K3-3:** ohne Wiederaufnahme oder neuen Arbeitgeber `offen`.
* **K3-4:** `verfuegungZulaessig` bekommt den Anspruch vom Tag vor der Wiederaufnahme (Kopf), Satz
  `bmsvg_selbst_uebertragung_nach_wiederaufnahme`; `anspruch` bleibt bei wiederaufgenommener Tätigkeit `offen`.
* **K3-5, K3-6:** `auftragAndereKassenZulaessig`, `fmaKostenTragen` (2014 bis 2027), `kontonummernMeldungErfuellt`.
* **K3-7:** Doc: die Grundlage ist schon nach GSVG begrenzt (`GSVG.Beitragsgrundlage.hbgMonat`).
* **K3-8:** Grenztests zu K1-1, K1-2 und K1-4 ergänzt.
* **K4-1, K4-2:** Fragen und `befunde.md` neu; ‚Arbeitnehmerzeiten nennt das Gesetz nicht‘.
* **K4-3:** 9ObA83/13s und 10Ra66/12t gelesen und im Kopf von `Uebertritt47` eingeordnet (Textsuche in
  Entscheidungstexten; OLG Linz 12Ra54/25k ebenfalls gefunden, betrifft eine Landesregelung, nicht zitiert).
  Suchform in S49 angegeben; 10Ob49/24i und 2Ob180/24w nicht selbst gelesen.
* **K4-4 bis K4-6:** Doc-Texte und Köpfe berichtigt (§ 47 Fassung 2012 nachgelesen, `NOR40094129`).

CORRECTIONS.md: keine Zeile, das Paket ist nicht auf `main`.

### Offen

* § 73 Abs 23 Satz 6 (Verfügungsanspruch ausgestiegener Altpensionisten ab dem Folgemonat) ist nicht abgebildet
  (Spannungen in `SelbstaendigenAuszahlung55`).
* Ob die Revision gegen 10Ra66/12t erhoben wurde, ist nicht geprüft.

### Mutation

`tools/mutiere.py -j 1`, nur die geänderten und neuen Definitionen: `SelbstaendigenAuszahlung55` 79 Mutanten (78
gültig), `Selbstaendigenvorsorge49` 156 (152 gültig), `Uebertritt47` 30 (28 gültig). Der erste Lauf hatte 18
Überlebende; mit zusätzlichen Grenzbeispielen bleiben zwei, beide in `abfuehrenBis` und gleichwertig zum Original (der
Tag der Zwischenrechnung wird danach auf den 10. gesetzt). Keine Definition ohne Killer.
