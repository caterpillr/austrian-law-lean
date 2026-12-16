Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Subagenten nach der Skill-Vorlage.

# Review: Kinderbildung in Kärnten, Tirol und Vorarlberg (Module, Fragen)

Geprüft (nur lesend): `AustrianLawLean/KKBBG/Gruppen.lean`, `AustrianLawLean/KKBBG/Besuchspflicht.lean`,
`AustrianLawLean/TKBG/Gruppen.lean`, `AustrianLawLean/TKBG/Besuchspflicht.lean`,
`AustrianLawLean/VbgKBBG/Besuchspflicht.lean`, `AustrianLawLean/Fragen/Kinderbildung.lean`.
Maßstab: die Gesetzestexte auf dem Datenstand 14. Dezember 2026 (K-KBBG, TKBG, VbgKBBG; Dateien im Arbeitsverzeichnis
`fleet/state/work/kinderbildung-drei-laender/texte/`). Jede zitierte Stelle wurde wörtlich gegen den Text geprüft.
Lean wurde nicht gebaut; die Aussagen wurden anhand der Definitionen und der `decide`-Sätze gelesen.

## Ergebnis

| Klasse | Anzahl | Nummern |
|---|---|---|
| 1 (falsche Gesetzesaussage) | 0 | - |
| 2 (Beleg trägt die Aussage nicht / falscher Name) | 5 | F2.1 bis F2.5 |
| 3 (Prosa überzieht) | 5 | F3.1 bis F3.5 |
| 4 (nur Wortlaut) | 12 | F4.1 bis F4.12 |

Die Zitate im Modulkopf sind bis auf die unten genannten Stellen wörtlich. Alle Namen in den `## Befunde`-Abschnitten
existieren als Deklaration (per grep geprüft).

## Klasse 2

### F2.1 KKBBG/Gruppen.lean, Zeilen 22–28 und 41–44 (Geltungsdauer)
Der Vorbehalt „Gültig nur bis 31. Dezember 2026“ stützt sich auf „Kopf der Paragrafanzeige (01.01.2025 und 31.12.2026)“.
Dieser Kopf steht nicht im Textbestand auf dem Datenstand. Der Textbestand enthält zwei Befristungen zum
31. Dezember 2026, aber keine Zuordnung zu § 10:
- LGBl. Nr. 14/2022, Artikel II Abs 1: „Dieses Gesetz tritt rückwirkend mit 1. Jänner 2022 in Kraft und mit Ablauf des
  31. Dezember 2026 außer Kraft.“
- LGBl. Nr. 88/2022, Artikel III Abs 2: „Art. I Z 2, 4 und 5 treten am 31. Dezember 2026 außer Kraft.“
Ob § 10 Abs 2 lit a Z 2 bis 5 dazugehört, sagt der Text nicht. Die Fundstelle (Außerkrafttretensnorm) sollte im
Kopf genannt werden, statt nur einen RIS-Kopf anzugeben. Die Befristung selbst ist im Modul klar als Grenze
formuliert; die Quellenangabe ist unbelegt.

### F2.2 TKBG/Besuchspflicht.lean, Zeilen 36–39 (Befund „Beide Schwellen … geprüft“)
Der Befund behauptet, beide Schwellen seien an der Grenze geprüft (`entgeltfrei_grenze`, `umfang_grenze`). Die
Schwelle „vor dem 1. September das fünfte Lebensjahr vollendet“ (Feld `fuenfJahreVor1September`, § 26 Abs 1) wird
nie an der Grenze geprüft. `umfang_grenze` betrifft die Stunden, nicht das Alter, und `entgeltfrei_grenze` die
Entgeltfreiheit mit vier Jahren. Es gibt keinen Satz, der ein Kind mit vier und eines mit fünf vollendeten Jahren
gegenüberstellt. Das Feld ist ein Bool, also sichert der Satz die Schwelle nicht.

### F2.3 TKBG/Besuchspflicht.lean, Zeilen 77–80 (`entgeltfrei`)
§ 40 Abs 1 lautet: „Der Besuch einer Kindergartengruppe ist für Kinder, die am 31. August vor dem Beginn des
Kindergartenjahres ihr viertes Lebensjahr vollendet haben, im Ausmaß der Besuchspflicht (§ 26 Abs. 2) entgeltfrei.“
Die Funktion liefert `true` für den Besuch ohne jede Stundenzahl.
Gegenbeispiel: ein Vierjähriger in einer Kindergartengruppe mit 35 Stunden pro Woche. Nach dem Gesetz ist der
Besuch im Umfang von 20 Stunden entgeltfrei; für die übrigen 15 Stunden trifft das Gesetz keine Aussage.
`entgeltfrei 4 = true` sagt aber, der ganze Besuch sei entgeltfrei. Der Docstring (Zeile 77) nennt das Ausmaß nicht.
Dies verstößt gegen die Regel „nicht geregelt darf nie als erlaubt (true) ausgegeben werden“. Vorschlag: einen
Parameter für den Umfang einführen oder den Ergebnistyp so fassen, dass nur „im Ausmaß der Besuchspflicht“ gilt.

### F2.4 TKBG/Besuchspflicht.lean, Zeilen 112–118 (`entgelt_vor_pflicht`)
Der Docstring sagt: „Ein Kind mit vier vollendeten Jahren am 31. August ist entgeltfrei, aber nicht … besuchspflichtig,
wenn es das fünfte Lebensjahr noch nicht … vollendet hat.“ Der Satz verbindet aber zwei unabhängige Aussagen:
`entgeltfrei 4 = true` (Alter 4) und `besuchspflichtig ⟨true, false, false⟩` (eine Kind-Struktur). Beide Teile
hängen nicht am selben Kind; `alterAm31August` kommt in der Struktur `Kind` nicht vor. Der Satz beweist also nicht
„dasselbe Kind ist entgeltfrei und nicht besuchspflichtig“. Vorschlag: das Alter als Feld der Struktur führen oder den
Docstring auf die beiden getrennten Aussagen kürzen.

### F2.5 VbgKBBG/Besuchspflicht.lean, Zeilen 94–97 und 101–102 (`entgeltfrei`, `entgeltfrei_grenze`)
§ 27 Abs 1 lautet: „… ist für Kinder, die am 31. August vor Beginn des Betreuungsjahres … ihr fünftes Lebensjahr
vollendet haben, im Ausmaß der Besuchspflicht (§ 26 Abs. 2), jedenfalls aber vormittags bis 12.30 Uhr entgeltfrei.“
Die Funktion liefert `true` für den ganzen Besuch. Gegenbeispiel: ein Fünfjähriger in einer Gemeindeeinrichtung mit
45 Stunden pro Woche, davon Nachmittagsstunden. Nach dem Gesetz sind 20 Stunden (Besuchspflicht) und die Vormittage
bis 12.30 Uhr entgeltfrei; über die übrigen Stunden sagt das Gesetz nichts. `entgeltfrei true 5 = true` sagt
dagegen, der ganze Besuch sei entgeltfrei. Der Docstring von `entgeltfrei_grenze` („Der Besuch ist mit fünf
vollendeten Jahren entgeltfrei“) trägt diese Aussage nicht. Der Kopf nennt den zeitlichen Umfang im Abschnitt
„Nicht modelliert“, aber das Ergebnis `true` bleibt unberührt, deshalb ist es Klasse 2.

## Klasse 3

### F3.1 KKBBG/Gruppen.lean, Zeilen 41–44 (Befunde zur Staffel)
- „Die Obergrenze sinkt jedes Jahr … bis 2030/31 auf 20, in jedem Jahr um eins.“ Die Aussagen gelten nur für die
  Fassung bis 31. Dezember 2026 (so der Kopf, Zeilen 22–28). Der Befund nennt das nicht; der Vorbehalt steht nur im
  Kopf.
- „in jedem Jahr um eins“ wird vom Theorem `kindergarten_staffel_fallend` (Zeilen 117–121) nicht bewiesen. Dieses
  Theorem zeigt nur „nicht steigend“. Die Schrittweite folgt aus der Tabelle `kindergartenHoechstzahl`, nicht aus
  einem Satz. Die Tabelle stimmt mit § 10 Abs 2 lit a Z 1 bis 5 überein (2026 → 24, 2027 → 23, 2028 → 22, 2029 → 21,
  ab 2030 → 20), der Befund ist also richtig, aber nicht bewiesen.
- `zweiundzwanzig_nur_bis_2028` (Zeilen 43–44): wieder ohne Vorbehalt für die Fassung.

### F3.2 KKBBG/Besuchspflicht.lean, Zeilen 46–47 (Befund) und Fragen/Kinderbildung.lean, Zeilen 66–67 und 81–83
Der Befund schreibt „die Pflicht verlangt 20 Stunden“ und die Frage zu Kärnten „mindestens an vier Tagen … für 20
Stunden“, ohne zu sagen, dass das die Lesart „Mindestmaß“ ist (Kopf, Zeilen 32–33; `umfangErfuellt`). Das gilt auch
für die Antwort zu Vorarlberg (Zeile 83, „im Ausmaß von 20 Stunden an mindestens vier Werktagen“). Der Wortlaut
„im Ausmaß von 20 Stunden“ ist zwar auch in TKBG und VbgKBBG so gefasst; die Lesart gehört aber in die Befunde und
Antworten, wo sie als Recht erscheint. § 23 Abs 1 K-KBBG: „… für insgesamt 20 Stunden zu besuchen.“

### F3.3 TKBG/Besuchspflicht.lean, Zeile 84 (`entgeltfrei`, Docstring von `entgeltfrei_grenze`)
„Mit drei Jahren ist der Besuch noch entgeltpflichtig.“ § 40 Abs 1 sagt nur, dass der Besuch für Dreijährige nicht
nach Abs 1 entgeltfrei ist. Ob und in welcher Höhe ein Entgelt erhoben wird, regelt das Gesetz nicht (so auch der
Kopf, Zeile 49: „die Höhe der Entgelte ist nicht geregelt“). „Entgeltpflichtig“ ist daher mehr als der Text.
Vorschlag: „nicht nach § 40 Abs 1 entgeltfrei“.

### F3.4 VbgKBBG/Besuchspflicht.lean, Zeilen 138–140 (`vergleich_tirol_entgeltfrei`)
„In Tirol ist der Besuch ab vier vollendeten Jahren entgeltfrei“: § 40 Abs 1 TKBG sagt „im Ausmaß der Besuchspflicht
(§ 26 Abs. 2) entgeltfrei“. Der Satz lässt den Umfang weg, obwohl der Vergleich gerade die Reichweite der
Entgeltfreiheit betrifft. Vorschlag: „im Ausmaß der Besuchspflicht (20 Stunden) entgeltfrei“.

### F3.5 Fragen/Kinderbildung.lean, Zeilen 55–59 (Kärnten, 22 Kinder im Kindergartenjahr 2029/30)
Die Antwort lautet „Nein, nach § 10 Abs 2 lit a Z 4 … ist die Obergrenze für 2029/30 21“. Die Antwort auf die Frage
„darf geführt werden“ muss aber § 10 Abs 4 einbeziehen: Die Landesregierung darf auf Antrag um höchstens zwei Kinder
erhöhen (bei höchstens einem anwesenden Kind und den übrigen Voraussetzungen). Mit 21 + 1 wären 22 Kinder auf
Antrag zulässig. Die Antwort „Nein“ gilt also nur für die Grundregel. (Der Kopf, Zeilen 36–37, nennt Abs 4 als
nicht modelliert, die Antwort aber nicht.) Die Tirol-Antwort zur Kindergartengruppe mit 21 Kindern (Zeilen 19–20)
dagegen nennt die Grundregel ausdrücklich und ist in Ordnung.

## Klasse 4

### F4.1 KKBBG/Gruppen.lean, Zeilen 16 und 48–52
Der Kopf sagt, die Grenze von höchstens neun schulpflichtigen Kindern in lit d sei nicht modelliert. Die Liste
„Nicht modelliert“ nennt sie nicht. Ergänzen.

### F4.2 KKBBG/Gruppen.lean, Zeilen 45–46 und 93–94
§ 10 Abs 2 lit c stellt auf die Kinder ab, die „zu Beginn des jeweiligen Kindergartenjahres das dritte Lebensjahr noch
nicht vollendet haben“, und sagt „aufgenommen werden dürfen“. Der Befund („höchstens sieben Kinder unter drei Jahren
sein“) und der Docstring von `kleinkindZulaessig` lassen den Stichtag weg. Wortlaut ergänzen.

### F4.3 KKBBG/Besuchspflicht.lean, Zeilen 53–56 (Nicht modelliert)
§ 21 Abs 5 Satz 2 lautet: „Dies schließt ein allfälliges Entgelt für Mahlzeiten, für die Teilnahme an
Spezialangeboten, für die Bildung und Betreuung während der Hauptferien … oder für Arbeits-, Bildungs- und
Verbrauchsmaterialien nicht aus.“ Die Beitragsfreiheit ist also nur eine Freiheit vom Elternbeitrag. Diese
Einschränkung fehlt in der Liste; der Name `elternbeitragFrei` ist aber eng genug.

### F4.4 KKBBG/Besuchspflicht.lean, Zeilen 94 und 97–98 (`elternbeitragFrei false`) und Fragen/Kinderbildung.lean, Zeilen 72–74
Das Ergebnis `false` heißt „die Beitragsfreiheit nach § 21 Abs 5 gilt nicht“. Die Lesart (Zeilen 34–36) sagt aber, die
Höhe eines Beitrags außerhalb des Pflichtjahres sei nicht geregelt. Der Docstring („außerhalb des Pflichtjahres
nicht“) und die Antwort „Nein“ können so gelesen werden, dass ein Beitrag zu zahlen ist. Vorschlag: „§ 21 Abs 5 gilt
hier nicht; ob ein Beitrag erhoben werden darf, ist nicht geregelt.“

### F4.5 TKBG/Gruppen.lean, Zeile 10 (Zitat)
Im Zitat steht „… mindestens drei Kinder unter neun Monaten […], und höchstens zehn …“. Der Gesetzestext lautet
„… mindestens drei Kinder unter neun Monaten und höchstens zehn …“ ohne ausgelassene Wörter. Das „[…]“ und das Komma
sind eingefügt und deuten eine Auslassung an, die es nicht gibt. Entfernen.

### F4.6 TKBG/Gruppen.lean, Zeilen 43–45 (Befund „vier Gruppenarten“)
Der Befund nennt vier Gruppenarten und fünf Theoreme. Es sind vier Litera (a bis d), das Lean-Enum hat aber fünf
Konstruktoren (Zeilen 68–74). Präzisieren: „für jede Gruppenart der lit a bis d (fünf Konstruktoren)“.

### F4.7 TKBG/Besuchspflicht.lean, Zeilen 45–49 (Nicht modelliert)
Fehlen: § 26 Abs 2 Satz 2 (Besuchspflicht gilt während des Kindergartenjahres, Ausnahme bei Unbenützbarkeit und
§ 8 Abs 8 SchZG), § 26 Abs 3 (Informationspflicht der Gemeinde bis Dezember), § 26 Abs 8 (Erhalter legt Zeiten fest).

### F4.8 TKBG/Besuchspflicht.lean, Zeilen 89–90 (`umfang_grenze`)
Der Docstring sagt „20 Stunden an vier Werktagen erfüllen die Pflicht“. Der Satz ist nur unter der Lesart
„Mindestmaß“ wahr (Lesart Zeilen 27–29). Der Hinweis fehlt hier, im Gegensatz zu `umfangErfuellt` (Zeile 72).

### F4.9 TKBG/Besuchspflicht.lean, Zeilen 108–110 (Beispiel „Nicht-Leerheit der Umfangsregel“)
Der Satz „Der Umfang 20 an vier Werktagen wird von einem Umfang an vier Werktagen erreicht, der über 20 Stunden liegt,
ebenfalls“ ist unverständlich. Das Beispiel (25 Stunden an fünf Werktagen) ist korrekt. Neu fassen.

### F4.10 TKBG/Besuchspflicht.lean, Zeilen 114–115 (Docstring `entgelt_vor_pflicht`)
„die Tatsache fünf Jahre vor dem 1. September ist falsch“ beschreibt das Feld ungenau. Gemeint ist: „fünf vollendete
Lebensjahre vor dem 1. September“ (Feld `fuenfJahreVor1September` ist `false`).

### F4.11 VbgKBBG/Besuchspflicht.lean, Zeilen 58–62 und 78–79 (Nicht modelliert; Feld `sprachfoerderbedarf`)
Fehlen: § 27 Abs 1 Satz 2 (Informationspflicht der Rechtsträger bis 1. April), § 27 Abs 3 („Der Abs. 1 schließt einen
allfälligen Beitrag zu den Kosten für Mahlzeiten oder für die Teilnahme an Spezialangeboten nicht aus.“), § 26 Abs 1
lit b (Feststellung „nach § 25 oder im Zuge des Besuches einer Kleinkindgruppe“ und die Bescheid-Option des
zweiten Satzes von § 26 Abs 1).

### F4.12 Fragen/Kinderbildung.lean, Zeilen 81–83 (Vorarlberg, Sprachförderbedarf)
Die Frage „bei dem am 31. August ein Sprachförderbedarf festgestellt ist“ fügt einen Stichtag ein. In § 26 Abs 1
VbgKBBG gilt der 31. August für das Vollenden der Lebensjahre (lit a und lit b). Die Feststellung des
Sprachförderbedarfs ist „wurde … festgestellt oder wird festgestellt“, ohne eigenen Stichtag. Frage umformulieren:
„bei dem ein Sprachförderbedarf festgestellt ist oder festgestellt wird“.

## Geprüft ohne Fund (Abfrage nach Punkten 1 bis 9 der Aufgabe)

1. Grenzen und Ungleichungen: alle Schwellen beidseitig geprüft (K-KBBG: 24/25, 20/21 für 2030, 20/21 Kleinkind,
   7/8 Kleinkinder unter drei Jahren, 22 für 2028/29 und 2029/30; TKBG: Krippe 7/8 und 12/13, Kiga 9/10 und 20/21,
   Integration Krippe 5/6 und 10/11, Integration Kiga/Hort 7/8 und 15/16, Teilgrenze 3/4, Krippen-Ausnahme 2/3 bei
   neun Monaten und 1/2 bei eineinhalb Jahren; VbgKBBG: Umfang 19/20 und 3/4, Entgelt 4/5). Richtungen stimmen:
   „mindestens“ ist `≤` unten, „höchstens“ ist `≤` oben, „darunter höchstens drei“ ist `f ≤ 3`. Ausnahme: die
   Besuchsschwelle von fünf Jahren in TKBG (F2.2).
2. Kärntner Jahrestabelle `kindergartenHoechstzahl` (Zeilen 72–77) stimmt mit § 10 Abs 2 lit a Z 1 bis 5 überein:
   2026 (2026/27) 24, 2027 23, 2028 22, 2029 21, ab 2030 (2030/31) 20. Die Tabelle gilt auch für lit d (Zeile 84).
3. Tirol-Krippe (`krippeObergrenze`, Zeilen 97–103): als Lesart markiert (Zeilen 22–35), die Gegenlesart ist
   genannt. Die Lesart ist in der Fragen-Antwort ebenfalls markiert (Zeilen 27–29). Ohne Fund.
4. Vorarlberg, `sofern sie nicht vorzeitig die Schule besuchen`: wörtlich richtig übernommen (§ 26 Abs 1 Satz 1), gilt
   für lit a und lit b gemeinsam (Chapeau). `vorzeitig_befreit` und `besuchspflichtig` stimmen. Ohne Fund.
5. Stichtage: Tirol 1. September (§ 26 Abs 1; § 40 Abs 1: 31. August) und Vorarlberg 31. August (§ 26 Abs 1, § 27 Abs 1)
   richtig; die Gleichsetzung im Kopf (Zeilen 37–39) ist korrekt, weil der 31. August immer vor dem zweiten Montag im
   September liegt (§ 22 Abs 1). Die Lesart „Umfang als Mindestmaß“ ist in allen drei Modulen im Kopf und an der
   Funktion markiert; in Befunde und Antworten fehlt sie (F3.2, F4.8).
6. K-KBBG-Befristung: im Kopf klar als Grenze für 2027 und später formuliert (Zeilen 22–28). Die Befunde und Sätze
   zu 2027 bis 2030 tragen den Vorbehalt nicht (F3.1). Zur Quelle: F2.1.
7. Befunde und Namen: alle in `## Befunde` und Kopf genannten Bezeichner existieren (grep). Die inhaltlichen
   Befund-Aussagen sind bis auf F3.1, F3.2, F2.2, F4.6 zutreffend.
8. Nicht-Leerheit: jedes Hauptergebnis hat ein Beispiel im Modul (`example` oder ein konkreter `decide`-Satz); bei
   `krippe_ausnahme_unter_untergrenze` (∀ n ≤ 6) ist die Voraussetzung erfüllbar. Ohne Fund außer den genannten.
9. Ehrliche Ergebnistypen: Die Vorarlberg-Uhrzeit „vormittags bis 12.30 Uhr“ ist nicht als Funktion modelliert (Kopf,
   Zeilen 60–61), aber `entgeltfrei` liefert trotzdem `true` für den ganzen Besuch (F2.5). Tirol Entgelt (F2.3, F3.3),
   K-KBBG Beitrag (F4.4) und Vorarlberg privat (`entgeltfrei false 5 = false`, Fragen Zeilen 88–90: der Satz nennt
   den Grund „§ 27 Abs 1 gilt nur für …“; in Ordnung).

Fragen: alle neun Antworten beginnen mit „Ja“ oder „Nein“; jede Antwort stimmt mit dem Lean-Satz überein.
Einwände nur bei F3.5, F3.2, F4.4 und F4.12.

## Zitate

Alle zitierten Passagen wurden gegen die Textdateien geprüft:
- K-KBBG § 10 Abs 2 (lit a bis g), § 21 Abs 1, 2 lit a, 5, § 23 Abs 1: wörtlich, außer F4.5 nicht betroffen.
- TKBG § 10 Abs 1: wörtlich bis auf F4.5; § 26 Abs 1 und 2; § 40 Abs 1: wörtlich.
- VbgKBBG § 26 Abs 1 und 2, § 27 Abs 1, § 22 Abs 1: wörtlich (mit „[…]“ an den richtigen Stellen).
- Dokumentnummern und Gesetzesnummern im Kopf stimmen mit den Dateikopf-Angaben überein (KKBBG 20000229, TKBG
  20000439, VbgKBBG 20001711).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| F2.1 | `KKBBG/Gruppen.lean` Kopf: Quelle der Geltungsdaten als RIS-Paragrafanzeige benannt, nicht als Gesetzestext; Außerkrafttretensnorm nicht belegt, Nachfolgefassung beim Reader angefragt. Die genannten LGBl.-Stellen (14/2022, 88/2022) sind nicht geprüft und nicht übernommen. |
| F2.2 | `TKBG/Besuchspflicht.lean` Befund: die Fünf-Jahre-Schwelle ist ein Tatsachenfeld ohne Grenzsatz, im Befund so benannt. |
| F2.3 | `TKBG/Besuchspflicht.lean`: `entgeltfrei` umbenannt in `entgeltfreiImAusmass`; Docstring sagt, `true` gilt nur im Ausmaß der Pflicht. Aufrufe in `Fragen/Kinderbildung` angepasst. |
| F2.4 | `TKBG/Besuchspflicht.lean`, Satz `entgelt_vor_pflicht`: Docstring trennt die zwei Aussagen, ausdrücklich keine über ein Kind. |
| F2.5 | `VbgKBBG/Besuchspflicht.lean`: `entgeltfrei` umbenannt in `entgeltfreiImAusmass`, Docstring nennt den ungeprüften Zeitumfang (12.30 Uhr); § 27 Abs 3 in „Nicht modelliert“. |
| F3.1 | `KKBBG/Gruppen.lean` Befund: Staffel mit Vorbehalt Fassung bis 31.12.2026, Schrittweite als aus der Tabelle abgelesen, nicht als Satz bewiesen. |
| F3.2 | Lesart „Mindestmaß“ im Befund `TKBG`/`KKBBG` und in den Fragen Kärnten/Vorarlberg ausdrücklich markiert. |
| F3.3 | `TKBG/Besuchspflicht.lean`: „entgeltpflichtig“ ersetzt durch „nicht nach § 40 Abs 1 entgeltfrei“. |
| F3.4 | `VbgKBBG/Besuchspflicht.lean`, Vergleich: Umfang (Besuchspflicht, 20 Stunden) im Docstring genannt. |
| F3.5 | `Fragen/Kinderbildung.lean` Kärnten: Antwort nennt Grundregel als Grund des Nein und die nicht modellierte Erhöhung nach Abs 4. |
| F4.1 | `KKBBG/Gruppen.lean`: lit d (neun schulpflichtige Kinder) in „Nicht modelliert“. |
| F4.2 | `KKBBG/Gruppen.lean`: Stichtag „zu Beginn des Kindergartenjahres“ in Docstring und Befund. |
| F4.3 | `KKBBG/Besuchspflicht.lean`: § 21 Abs 5 Satz 2 in „Nicht modelliert“. |
| F4.4 | `KKBBG/Besuchspflicht.lean` und Frage: außerhalb des Pflichtjahres „gilt die Beitragsfreiheit nicht; ob ein Beitrag erhoben werden darf, ist nicht geregelt“. |
| F4.5 | `TKBG/Gruppen.lean` Zitat: wörtlich ohne „[…]“ und ohne eingefügtes Komma. |
| F4.6 | `TKBG/Gruppen.lean` Befund: „fünf Konstruktoren, lit a bis d“. |
| F4.7 | `TKBG/Besuchspflicht.lean`: § 26 Abs 2 Satz 2 und Abs 3 in „Nicht modelliert“ (im Wortlaut geprüft). Abs 8 nicht übernommen (nicht geprüft). |
| F4.8 | `TKBG/Besuchspflicht.lean` `umfang_grenze`: Docstring mit Lesart. |
| F4.9 | `TKBG/Besuchspflicht.lean`: Nicht-Leerheit-Docstring neu gefasst. |
| F4.10 | Mit F2.4 erledigt (Docstring neu, ohne „Tatsache falsch“). |
| F4.11 | `VbgKBBG/Besuchspflicht.lean`: § 27 Abs 3 und § 26 Abs 1 lit b in „Nicht modelliert“ (im Wortlaut geprüft). |
| F4.12 | `Fragen/Kinderbildung.lean` Vorarlberg: Frage ohne eigenen Stichtag für den Sprachförderbedarf („festgestellt ist oder festgestellt wird“). |
