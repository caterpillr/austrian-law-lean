# Review UrhG Paket 2 (§§ 60 bis 80), Branch urhg-2

Inoffiziell, keine Rechtsauskunft. Nur gelesen: nichts gebaut, nichts im Repository geändert. Die genannten Ergebnisse folgen aus dem Lesen des Codes.

**K1: 4, K2: 4, K3: 2, K4: 3**

## K1: falsches Rechtsergebnis (vor dem PR beheben)

### 1. `schutzEnde` meldet geschützte Schallträger als frei
`AustrianLawLean/UrhG/SchalltraegerHersteller.lean`, `schutzEnde` (Zeilen `erstes`/`alt`).
Die alte Frist wird ab `min erschienen benutzt` gerechnet. RL 2006/116/EG Art 3 Abs 2 (Fassung 2006) sagt: „Wurde jedoch der Tonträger innerhalb dieser Frist rechtmäßig veröffentlicht, so erlöschen diese Rechte fünfzig Jahre nach der ersten rechtmäßigen Veröffentlichung. Wurde der Tonträger … nicht rechtmäßig veröffentlicht und … rechtmäßig öffentlich wiedergegeben, so …“. Die Veröffentlichung geht also einer **früheren** Wiedergabe vor. RL 2011/77/EU verlängert, was nach diesen Regeln noch geschützt war.
Beispiel: `schutzEnde 1955 (some 1965) (some 1960) = some 2010` (steht so im Satz `schalltraeger_dauer`). Richtlinienkonform: alt 2015, also noch geschützt, neu **2035**.
Der Wortlaut der österreichischen Vorfassung („veröffentlicht“, § 8) lässt auch die Lesart des Autors zu. Vorschlag: `alt` ab `erschienen`, sonst ab `benutzt`, mit Spannung im Kopf; mindestens beim Auseinanderfallen beider Lesarten `offen`. Bei den Künstlern (`verwertungsEnde`) ist „das frühere Ereignis“ richtig (Art 3 Abs 1).

### 2. Künstlerrechte nach § 76 Abs 7 bis 9 ohne Schutz und ohne Obergrenze
`aufloesungsrechtBesteht`, `zusatzverguetungFuerJahr`, `auskunftGeschuldet`, `abzugVomNutzungsentgeltErlaubt`.
Keine prüft § 116 Abs 5 („Schutzfrist … am 1. November 2013 … noch nicht abgelaufen“).
- `zusatzverguetungFuerJahr 1962 2013 ja = ja`: der Schutz endete 2012.
- `aufloesungsrechtBesteht 1970 2050 ja nein ja = ja`: das Schutzrecht erlosch Ende 2040.
- `auskunftGeschuldet 1962 2013 ja ja = ja`, ebenso `abzug…` = `nein` für erloschene Rechte.
- Ist `ereignisjahr` die Aufnahme (weder erschienen noch benutzt, Schutz nur 50 Jahre), gibt es trotzdem `ja` für die Jahre 51 bis 70.

Vorschlag: `schutzEnde` einbeziehen (Jahr ≤ Ende; Verlängerung nur bei Erscheinen oder Wiedergabe).

### 3. `herstellerRechtBesteht` sagt `ja` ohne Dauer
`UrhG/Lichtbild.lean`. „Bestehen die ausschließlichen Rechte am Bild?“ Für jedes Foto, das kein Kunstwerk wiedergibt, `ja`, auch für eines von 1950 (§ 74 Abs 6). `ja` aus einer nur notwendigen Bedingung. Vorschlag: Aufnahme- und Veröffentlichungsjahr als Eingabe (`endeLichtbild`), oder die Funktion als reine Ausnahme fassen (`nein`/`offen`).

### 4. Veranstalter: `ja` für Vervielfältigen und Verbreiten
`UrhG/VeranstalterUndSendung.lean`, `veranstalterEinwilligungNoetig`. § 72 Abs 1 Z 1 nennt nur „festzuhalten und … zur Verfügung zu stellen“. Der verwendete Wert `.festhaltenOderAbrufbar` umfasst laut Definition auch „Vervielfältigen, Verbreiten“; `veranstalterEinwilligungNoetig ja .festhaltenOderAbrufbar …` ist `ja`. Die Beschreibung stellt den Unterschied fest, der Typ bildet ihn nicht ab. Vorschlag: `Nutzung` teilen (festhalten, abrufbar / vervielfältigen, verbreiten). § 72 Abs 5 („im Übrigen“) gibt nach meiner Lesart kein zusätzliches Recht.

## K2: unehrlicher Typ, fehlende Bedingung

5. **„Einwilligung nötig“ trotz Erschöpfung oder Privatkopie.** `einwilligungNoetig` (Verbreiten gekaufter Stücke; § 68 Abs 4 mit § 16 Abs 3), `rundfunkEinwilligungNoetig .aufnehmenUndVerwerten` (auch die private Aufnahme, die § 76a Abs 3 erlaubt), `herstellerVorbehalt .verbreiten` (§ 76d Abs 5 mit § 16) geben `true`/`ja`. Die Beschreibungen schränken nur das `nein` ein. Vorschlag: Beschreibung auch für `ja` („soweit keine freie Nutzung und keine Erschöpfung“) oder die Ausnahmen als Eingabe.
6. **`erlaubnisNoetig` (§ 76f) ohne Presseveröffentlichung.** Ob eine Presseveröffentlichung vorliegt (Abs 2), ist keine Eingabe; auch für ein Wissenschaftsjournal `ja`, obwohl `istPresseveroeffentlichung` `nein` sagt.
7. **`pruefeBrief` rechnet Abs 1 nur halb.** Trägt `@key p77/abs1`, kennt aber „falls er gestorben ist, ohne die Veröffentlichung gestattet … zu haben“ nicht. `interessenZaehlen` rechnet das, ist nicht verbunden und trägt `p77/abs3` (Empfänger), obwohl es den Empfänger nicht unterscheidet. (`Bildnis.pruefe`, schon auf `main`, kennt umgekehrt § 41 nicht.)
8. **Datenbank-Übergang (BGBl. I Nr. 25/1998 Art 4).** `klauselUnwirksam` sagt `ja` auch für Verträge vor dem 1. Jänner 1998, obwohl § 76e darauf nicht anzuwenden ist (Abs 3). Daneben: für 1983 bis 1997 beginnt die Frist am 1. Jänner 1998 (Abs 2), `datenbankEnde` rechnet das nicht; heute ohne Folge.

## K3: fehlende Prüfung

9. **Schlüssel decken ganze Listen ab.** `p74/abs7` hängt an `kopieAufBestellungLichtbild` (nur der Schlussteil), `p68/abs4` an `wartezeitNach31Abgelaufen` (nur § 31); die übrigen Verweise gelten damit als erfasst. Vorschlag: `@nicht-modelliert` für die Liste. Der Grund zu `p76/abs7/satz4` („die `aufloesungWirksam` rechnet“) trägt nicht: das Erlöschen rechnet keine Funktion.
10. **Rechtsprechung RS0129339 fehlt** (§§ 77, 78): Die Interessen der Angehörigen sind „im Regelfall schon dann beeinträchtigt“, wenn die Abwägung zu Lebzeiten zugunsten des Betroffenen ausgegangen wäre. Gehört zu den Wertungseingaben in `Briefschutz` und `Bildnis`.

## K4: Text

11. `Fragen/FotosBriefeUndAufnahmen`:
    - `portraet_gehoert` verengt § 75: andere als photographische Verfahren sind ohne Zusatzbedingung erlaubt; photographisch auch bei „unverhältnismäßig großen Schwierigkeiten“, nicht nur „wenn man keine mehr bekommt“.
    - `chat_veroeffentlichen`: statt „dürfen Sie … vorlegen“ besser „§ 77 steht dem Vorlegen nicht entgegen“ (andere Regeln bleiben).
    - `konzert_privat_aufnehmen`: „behalten das Gesetz“ → „behält das Gesetz“.
    - `buchtitel`: „beim Verkauf“ ist enger als „im geschäftlichen Verkehr“.
12. `filmwerkEnde`: „`none` heißt: keine dieser Personen genannt“ stimmt nicht; `none` kommt auch beim Film vor 1996.
13. Kopf von `Datenbank` („Frei: privat …, Wissenschaft und Unterricht“): nennt nur Abs 3, nicht die über Abs 5 geltenden §§ 41, 42 Abs 7, 42d, 42g, 42h (Text und Data Mining).

## Pflichttabelle

| Funktion(en) | Stelle | Ergebnis |
|---|---|---|
| `letztesJahr`, `endeNachTod`, `endeMiturheber`, `endeAbSchaffung`, `fristende61`, `offenbarungsBerechtigt` | §§ 60, 61, 64 | stimmt |
| `werkverbindungEnde` | § 60 Abs 2, § 116 Abs 2 | stimmt |
| `filmwerkEnde` | § 62 | stimmt (Text: 12) |
| `lieferungsEnden`, `schoepferRechtTrotzAblaufs`, `nachgelassenesRecht`, `nachgelassenesEnde` | §§ 63, 65, 76b | stimmt |
| `endeLichtbild` | § 74 Abs 6 | stimmt |
| `istAusuebenderKuenstler`, `nennung`, `rufschadenVerboten`, `persoenlichkeitsrechtBesteht` | §§ 66, 67 | stimmt |
| `einwilligungNoetig` | § 68 Abs 1, 2 | Befund 5 |
| `verwertungsEnde` | § 68 Abs 3, § 116 Abs 5 | stimmt |
| `wartezeitNach31Abgelaufen` | § 68 Abs 4, § 31 Abs 2 | Rechnung stimmt; Befund 9 |
| `verwertungsrechtsInhaber` bis `bestellungDurchGericht` | §§ 69, 70 | stimmt |
| `privateAufnahmeGreift` bis `darbietungsschutzGreift` | § 71 | stimmt |
| `veranstalterEinwilligungNoetig` | § 72 Abs 1, 2 | Befund 4 |
| `informationspflichtVerletzt`, `veranstalterEnde`, `sendungPrivatAufnehmen`, `sendungsEnde` | §§ 72, 76a | stimmt |
| `rundfunkEinwilligungNoetig` | § 76a Abs 1, 2 | Befund 5 |
| `istLichtbild`, `hersteller`, `herstellerHinweis`, `gegenstandsAbweichungZulaessig`, `schutzAbs3Und4Zu`, `erwerberAlsHersteller`, `lichtbildnis…Greift` | §§ 73 bis 75 | stimmt |
| `herstellerRechtBesteht` | § 74 Abs 1 | Befund 3 |
| `kopieAufBestellungLichtbild` | § 74 Abs 7 | Rechnung stimmt; Befund 9 |
| `herstellerDes`, `wiedergabeFolge`, `kuenstlerAnteilCent`, `privatkopie…`, `aufloesungWirksam`, `zusatzTopfCent` | § 76 | stimmt; `none` bei Bruchteilen von Cent ist vertretbar, weil das Gesetz nicht rundet |
| `schutzEnde` | § 76 Abs 5 | Befund 1 |
| `aufloesungsrechtBesteht`, `zusatzverguetungFuerJahr`, `auskunftGeschuldet`, `abzug…` | § 76 Abs 7 bis 9 | Befund 2 |
| `datenbankGeschuetzt` bis `klauselUnwirksam` | §§ 76c bis 76e | stimmt bis auf 5 und 8 |
| `istPresseveroeffentlichung`, `freiAlsKleinteil`, `berufungAusgeschlossen`, `presseEnde`, `erlaubnisNoetig` | § 76f, § 116 Abs 18 | stimmt bis auf 6 |
| `istGeschuetzteSchrift`, `angehoerigerGeschuetzt`, `pruefeBrief`, `interessenZaehlen` | § 77 | Befund 7, sonst stimmt |
| `pruefe`, `angehoerigerSchutz`, `verfahrensverwendungFrei` | § 78 | stimmt |
| `nachrichtenSperre`, `titelVerboten` | §§ 79, 80 | stimmt; Ausstattung ohne Unterscheidungskraft widerspricht den gesehenen Rechtssätzen nicht |

## Weitere Punkte

- **`quellen` rot:** kein Fehler auf `main`. Dem Zwischenspeicher dieses Checkouts fehlt die StPO-Gesamtfassung vom 1. Jänner 2027; mit einem Speicher, der sie hat, meldet `stpo_verweise --pruefen` OK. `RIS_CACHE_DIRS` allein hilft nicht, weil der eigene Speicher Vorrang hat.
- `stellen.py --streng` über die elf Module: 0 Fehler, 0 Warnungen. `zitate.py --offline`: OK (3 Dokumente ohne Text nicht geprüft). `hinweise.py`: 0 Fehler, 1 Hinweis (`Lichtbild` „sonst nicht“, durch § 75 „nur dann“ gedeckt).
- `stand/`: nur ergänzt und umsortiert; `historisch` bei §§ 67 und 76 vorhanden.
- Rechtsprechung: Rechtssätze zu §§ 76, 76c, 77 gelesen, zu §§ 74, 78 (100 von 152) und 80 nach Stichwörtern durchsucht; außer der Lücke 10 kein Widerspruch gefunden. RS0132577 und RS0127498 sind richtig übernommen. Zu § 72 gibt es im Volltext 4 Ob 141/21w (Entgelt und Schadenersatz des Veranstalters bei einer Theateraufführung): die Nullmeldung galt nur für Rechtssätze. Zu § 76b im Volltext kein Treffer.
- Übersichtszeilen: Begründung trägt (Schutzdauern; die Jahreszahlung und die Jahresfrist des § 76 treffen Labels).
- Fehlende naheliegende Fragen: Briefe der verstorbenen Großmutter veröffentlichen (Enkel, zehn Jahre); wie lange eine alte Platte geschützt ist; darf ich Foto oder Chat der Polizei oder dem Gericht geben.
- Neue Befunde in `site/beitraege/befunde/UrhG.md`: gedeckt.

## Nicht geprüft

- Die übrigen 52 Rechtssätze zu § 78 (kein Blättern im Abfragewerkzeug); Volltexte nur 4 Ob 141/21w in Auszügen; EuGH; Materialien; VwGH; VfGH nur zu § 78 nachgefragt (0 Treffer).
- Übergangsartikel der Novelle 1996 (nicht in der Gesamtfassung); die frühere Dauer der Lichtbilder und Schallträger ist daher offen.
- Verweislisten (§§ 74 Abs 7, 76 Abs 6, 76a Abs 5, 76d Abs 5) nicht Paragraf für Paragraf.
- Bau, Mutation, `alle.sh`, `vorpruefung.py`, `kernlogik.py`, Liste der neu geholten Dokumente.
