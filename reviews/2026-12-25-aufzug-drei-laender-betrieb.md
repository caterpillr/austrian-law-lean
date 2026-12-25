# Review: Aufzugsrecht Kärnten, Niederösterreich, Tirol (Betrieb und sicherheitstechnische Prüfung)

Stand der Texte: RIS, Fassung vom 25. Dezember 2026. Geprüft: `KtnAG/Betrieb.lean`, `KtnAG/Sicherheitspruefung.lean`,
`NOeAufzO/Betrieb.lean`, `NOeAufzO/Sicherheitspruefung.lean`, `TirAufzHG/Betrieb.lean`, `TirAufzHG/Sicherheitspruefung.lean`,
`Fragen/Aufzugsbetrieb.lean` und die geänderten Abschnitte ‚Nicht modelliert‘ der drei Module `Pruefung.lean`.
Vorgehen: zuerst Gesetzestexte und Fragen, eigene Antworten und Grenztage, dann die Modelle. Kein Build in diesem Review.
Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1 (verdrehte Ungleichung oder Rundung). Die nachgerechneten Grenztage stimmen (Monatsfrist, 30. April 2013,
Baujahrtermine in Niederösterreich und Tirol, Fahrkorbtür, 30 Minuten, 0,15 m/s, Alter 18). Die elf Antworten in
`Fragen/Aufzugsbetrieb.lean` decken sich mit den eigenen. Nachgeprüft und bestätigt: § 17 TAHG vor dem 7. Juli 2026 enthielt nur
die Verordnungsermächtigung; § 20 TAHG hatte 2016 die Subsidiaritätsklausel bei gleichen Beträgen; § 10 Abs 2 K-AG sagte 2012
‚mit Bescheid‘. Die Entscheidungstextabfragen ‚Hebeanlagenprüfer‘ (1 Treffer) und ‚sicherheitstechnische Prüfung UND Aufzug‘
(6 Treffer) sind reproduzierbar.

## Klasse 2: Widerspruch zum Text

1. **`KtnAG.Betrieb.kommunikationspflicht`: Vorbehalt des § 15b fehlt.** § 11b Abs 3 Satz 2 K-AG sagt, die Anforderung sei bei
   alten Anlagen ‚unvorgreiflich einer vorhergehenden Änderung gemäß § 15b‘ erst nach Prüfung und Nachrüstung erforderlich. Die
   Funktion kennt die Änderung nach § 15b nicht: `kommunikationspflicht true false = false`, auch wenn der Aufzug vorher nach
   § 15b umgebaut oder modernisiert wurde. Vorschlag: Eingabe für die Änderung nach § 15b; dann `offen` (oder `ja` als
   gekennzeichnete Lesart). Der Vorbehalt steht auch nicht im Kopf.
2. **`KtnAG/Sicherheitspruefung.lean`, ‚Nicht modelliert‘: „§ 5 Abs 1 lit. a bis e (Verfahrensschritte ohne eigene Frist)“ ist
   falsch.** § 5 Abs 1 lit. d K-AV gibt dem Betreiber eine Frist von zwei Monaten nach Verweigerung der Ergänzung des
   Prüfberichts, um die Behörde zu befassen.
3. **Derselbe Kopf, Lesart 2: Hebeeinrichtungen seien `nichtGeregelt`.** Diesen Ausgang gibt es im Modul nicht;
   `pruefpflichtig` gibt für `istAufzug = false` `.nein`. Kopf oder Ergebnistyp angleichen. Ob eine Hebeeinrichtung (§ 2 lit. b
   ‚auf das die Kriterien der lit. a zutreffen‘) nicht doch Aufzug iSd lit. a ist, ist zudem eine Lesart, die so zu nennen wäre.
   Der Name in Code-Schrift sollte auch wegen der Namensauflösung des Webseitenbaus weg.

## Klasse 3: Überzogen oder unvollständig

4. **Geltungsbereich fehlt in den sechs neuen Modulen.** § 1 Abs 4 K-AG: Für Treppenschrägaufzüge in nicht allgemein
   zugänglichen Bereichen gelten § 8, § 9 Abs 2, § 11b und § 12 nicht. § 1 Abs 2 NÖ AO 2016: in Wohnungen gilt nur § 3.
   Dazu die Ausnahmen des § 1 Abs 5 K-AG und § 1 Abs 2 TAHG (etwa gewerbliche Betriebsanlagen). Keine neue Datei nennt das als
   Annahme (die Module `Pruefung.lean` tun es); `anzeigeRechtzeitig`, `verstaendigungspflicht`, `strafrahmen` usw. antworten
   auch für diese Anlagen. Ebenso gelten `befreiungRechtzeitig` und `kommunikationspflicht` nur für Aufzüge und
   Hebeeinrichtungen für Personen; `kommunikationspflicht false false = true` hat dafür keine Eingabe.
5. **„Davor gibt das Modell kein Urteil“ stimmt nicht.** So steht es in den Köpfen von `KtnAG/Betrieb.lean`,
   `NOeAufzO/Betrieb.lean`, `NOeAufzO/Sicherheitspruefung.lean` und `TirAufzHG/Betrieb.lean` (dort ‚Gerechnet wird ab‘). Ohne
   Datum antworten unter anderem `ausserordentlich`, `untersagungsgrund`, `sperrgrund`, `befreiungRechtzeitig`,
   `behoerdeZuVerstaendigen`, `pruefpflichtig` (NÖ); `waerterBestellbar` hat einen Tag und prüft ihn nicht;
   `fahrkorbtuerRechtzeitig` rechnet 2010. Die Aussage auf die Funktionen mit Stichtag einschränken.
6. **Umkehrschlüsse in Befunden.** `TirAufzHG/Betrieb.lean`: Der Betreiber trage die Kosten „nur, wenn Mängel festgestellt
   werden“. Das Modell selbst gibt ohne Mängel `.offen`, weil der Text schweigt, und `ausserordentlich_kosten` zeigt nur `≠ .ja`.
   `NOeAufzO/Betrieb.lean`: „nur mit positivem Befund aufgehoben“ und `ohne_befund_keine_aufhebung` (‚wird nie aufgehoben‘):
   § 11 Abs 2 sagt ‚ist aufzuheben, wenn‘; bewiesen ist nur, dass dieser Satz dann keine Aufhebung gebietet. Prosa anpassen.
7. **`KtnAG.Sicherheitspruefung.behoerdeZuBefassen`: späte Erfüllung.** `erfuellt = true` ergibt `.nein`, auch wenn erst nach
   Ablauf der Nachfrist erfüllt wurde. `verstaendigungspflicht` behandelt denselben Fall umgekehrt (Pflicht bleibt, als Lesart
   genannt). Hier fehlt der Erfüllungstag oder wenigstens die Lesart.
8. **Tirol, § 12 Abs 2 Satz 2 fehlt.** Die Bedingung für den Wiederbetrieb nach der Außerbetriebnahme (Behebung, nach
   Veranlassung durch den Prüfer auch dessen Prüfung) ist für Kärnten modelliert (`wiederbetriebNachAusserBetrieb`), für Tirol
   weder modelliert noch unter ‚Nicht modelliert‘ genannt, obwohl der Titel §§ 9 bis 12 nennt.
9. **NÖ, § 16 Abs 2 ATV fehlt.** Außerbetriebsetzung bei Mängeln, die die Sicherheit gefährden können. Der Kopf führt § 16
   (`LNO40023224`) unter ‚Fassung‘ und die Modultabelle „§§ 16 bis 19 NÖ ATV“, modelliert ist nichts aus § 16, und unter ‚Nicht
   modelliert‘ steht nur Abs 1.
10. **`NOeAufzO.Betrieb.strafrahmen`: `mindestEuro := 0`.** § 16 Abs 2 Z 2 nennt keine Untergrenze; 0 behauptet eine (nach § 13
    VStG beträgt die Geldstrafe mindestens 7 Euro). `Option Nat` mit `none` verwenden; `mindeststrafe_gdw` und sein Docstring
    betreffen nur die Untergrenze des § 16.
11. **`TirAufzHG.Sicherheitspruefung.pruefpflichtig` bei `nachAsv` ohne CE ab 7. Juli 2026.** § 17 Abs 1 TAHG nennt nur die
    fehlende CE-Kennzeichnung; die Funktion sagt `false`, weil § 6 TAHV an die ASV anknüpft. Kärnten führt den gespiegelten Fall
    als `offen`. Lesart nennen oder `offen`.

## Klasse 4: Prosa

12. `TirAufzHG/Sicherheitspruefung.lean`, Docstring eines Beispiels: „bis 1. März 2027 ist die Planung dann nicht mehr offen“ ist
    unverständlich; gemeint ist: Nennt der Bericht den 1. März 2027, ist der 2. März zu spät.
13. ‚Nicht modelliert‘ in `KtnAG/Pruefung.lean` sagt, §§ 9 bis 12 stünden in `KtnAG/Betrieb.lean`; § 11, § 11a und § 12 Abs 2
    bis 5 stehen dort nicht. `TirAufzHG/Pruefung.lean` ebenso für § 11 (nur Abs 2).
14. `fahrkorbtuerRechtzeitig` hat keine der Voraussetzungen des § 18 Abs 2 als Eingabe (Aufzug nach lit. a Z 1, Bewilligung bei
    Inkrafttreten, keine Fahrkorbtür vorgesehen oder eingebaut); sie stehen nur im Docstring.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 Vorbehalt § 15b | `KtnAG.Betrieb.kommunikationspflicht` hat die Eingabe `geaendertNach15b` und ergibt dann `offen` |
| 2 § 5 Abs 1 lit. d K-AV | im Abschnitt „Nicht modelliert“ mit der Zweimonatsfrist genannt |
| 3 `nichtGeregelt` | Text berichtigt (`pruefpflichtig` ergibt `.nein`) |
| 4 Anwendungsbereich | in den drei Betriebsmodulen als Annahme genannt |
| 5 „Davor kein Urteil“ | Köpfe nennen, welche Funktionen einen Stichtag prüfen |
| 6 Umkehrschlüsse | Befunde Tirol und Niederösterreich neu gefasst |
| 7 späte Erfüllung | `behoerdeZuBefassen` nimmt den Tag der Erfüllung; nach Ablauf bleibt die Pflicht (als Lesart genannt) |
| 8 Tirol § 12 Abs 2 Satz 2 | `TirAufzHG.Betrieb.wiederbetriebNachAusserBetrieb` |
| 9 NÖ ATV § 16 Abs 2 | `NOeAufzO.Betrieb.maengelZwingenAusserBetrieb` |
| 10 Mindeststrafe 0 | `Rahmen.mindestEuro` ist `Option Nat`, ohne Angabe `none` |
| 11 ASV-Aufzug ohne CE in Tirol | `TirAufzHG.Sicherheitspruefung.pruefpflichtig` ergibt ab 7. Juli 2026 `offen` |
| 12 Docstring | neu formuliert |
| 13 Köpfe der Prüfmodule | Abdeckung genauer angegeben |
| 14 Voraussetzungen § 18 Abs 2 | `fahrkorbtuerRechtzeitig` hat die Eingabe `erfasst`; der Docstring nennt die Voraussetzungen |

## Nach dem Review

Die Datumsprüfung des Gates meldete danach, dass die Funktionen ohne Tagesangabe einen älteren Fall nach heutigem Recht
beantworten. Sie nehmen jetzt den Tag des Vorgangs (`stichtag`) und geben vor der gelesenen Fassung `offen` oder `none`
(bisherige `Bool`-Ergebnisse sind `Option Bool`), mit je einem Grenzbeispiel. Diese Änderung hat der Reviewer nicht gesehen.
