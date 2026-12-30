# Review: Oö. Luftreinhalte- und Energietechnikgesetz 2002 (§§ 19 bis 22, 24, 28, 29, 29a, 42, 47)

Datum: 30. Dezember 2026. Gegenstand: `AustrianLawLean/OoeLuftEG/{Bewilligung,Verfahren,Abnahme,Maengel,Inspektion,Strafen}.lean`
und `AustrianLawLean/Fragen/OoeLuftreinhaltung.lean`.

Vorgehen: Zuerst blind (nur Gesetzestext, Fragen ohne Antworten, Signaturen, Grenztage), dann Vergleich mit den Modulen.
Die Funde 1.1, 1.3, 2.2 bis 2.4, 2.6 sowie 1.4 wurden mit `#eval` in einer Testdatei außerhalb des Projekts nachgerechnet.
Rechtsprechung: `ris.py judikatur "LuftREnTG OÖ 2002 §28" --gericht Vwgh` wiederholt: 0 Treffer, wie angegeben.
Kein Gate und kein Build der Bibliothek gehörten zu diesem Review.

Klassen: 1 falsches Ergebnis, 2 fehlende Voraussetzung oder irreführend, 3 Wortlaut oder Docstring, 4 Kleinigkeit.

## Klasse 1

### 1.1 Verspätete Untersagung erlaubt den Beginn trotz unvollständiger Anzeige

`Verfahren.darfBeginnen`: Im Zweig `untersagt = some d` werden `vollstaendig` und `heute` nicht gelesen.
`darfBeginnen ⟨2026,6,1⟩ ⟨2026,12,1⟩ .achtWochen false (some ⟨2026,7,28⟩) .nein` ergibt `some .ja`. Nach § 21 Abs 3 läuft die
Frist erst „ab Einlangen der vollständigen Anzeige“; ohne vollständige Anzeige gibt es keine Verspätung. Ebenso ergibt ein
verspäteter Bescheid schon am 2. Juni (vor Ablauf der Frist) `some .ja`. Zu ergänzen: `vollstaendig` und `heute` auch in diesem
Zweig prüfen. Daneben: Ob ein verspäteter, aber nicht aufgehobener Untersagungsbescheid wirkt, sagt § 21 Abs 5 nicht; das
glatte `ja` sollte als Lesart genannt oder `offen` sein.

### 1.2 Erdgasversorgte Anlagen: § 30 Abs 2 letzter Satz fehlt

`Abnahme.betriebZulaessigNachNachweis`, `Fragen.frage_vorlaeufig`: § 30 Abs 2 Satz 3: „Vor dem Vorliegen eines positiven
Abnahmebefundes dürfen Heizungsanlagen, die an die Leitungen (Rohrnetz) eines Erdgasunternehmens angeschlossen sind, nur für
Zwecke der Einstellung und Prüfung (Probebetrieb) mit Erdgas versorgt werden.“ Für eine Gasheizung am Netz genügt die
vorläufige Bestätigung also nicht, und ein mangelhafter Befund ist nicht `offen`, sondern reicht nicht. Die Frage („Ihre neue
Heizung“) antwortet ohne Einschränkung „Ja“. Es fehlt die Eingabe „an das Erdgasnetz angeschlossen“. Die Einordnung im
Prüfblatt, § 30 Abs 2 betreffe nur, wer den Befund erstellt, trifft nicht zu (§ 30 war nur nach der Überschrift gelesen).

### 1.3 Kontrolle vor Ablauf der Behebungsfrist gilt als rechtzeitig

`Maengel.kontrolleRechtzeitig`: § 28 Abs 1 verlangt die Kontrolle „innerhalb von vier Wochen **nach** Ablauf der Frist“. Die
Funktion hat nur die obere Grenze: `kontrolleRechtzeitig ⟨2026,7,1⟩ ⟨2026,6,15⟩` ergibt `.ja`. Eine Kontrolle vor dem Ende
kann nicht feststellen, ob innerhalb der Frist behoben wurde. Untere Grenze ergänzen (Tag nach `fristende`; frühere Kontrolle
`nein` oder eigener Ausgang), mit Grenzsatz.

### 1.4 Erste verspätete Registrierung: 3.000 Euro statt 10.000 Euro

`Strafen.hoechststrafeCent`, Satz `register_wiederholung`: Die Registrierungspflicht des § 18a Abs 1 trifft nur
Feuerungsanlagen ab 1 MW. Eine Übertretung nach Abs 2 Z 5 steht daher immer mit einer solchen Anlage in Zusammenhang, und
Abs 3 Z 4 gibt schon beim ersten Mal den Rahmen bis 10.000 Euro. Das Modell lässt für dieselbe Tat die unmögliche Eingabe
`anlageAb1MW = false` zu und behauptet im Docstring „Die erste verspätete Registrierung kostet bis 3.000 Euro“. Dass damit
Abs 3 Z 1 (Wiederholungsfall) neben Z 4 leerläuft, ist eine Wortlautfrage; dann ist das Ergebnis beim ersten Mal `offen`
oder 10.000, nicht 3.000, und die Frage gehört in den Modulkopf.

## Klasse 2

### 2.1 „Übergangsbestimmungen stehen nicht in der Gesamtfassung“ ist falsch

Alle Modulköpfe mit diesem Satz (`Bewilligung`, `Abnahme`, `Inspektion`, `Strafen`) und das Prüfblatt. Die Gesamtfassung
enthält am Ende „Artikel II (Übergangsrecht zur Nov. LGBl.Nr. 30/2026)“: Abs 1 Inkrafttreten mit dem zweitfolgenden
Monatsersten, Abs 3 Anlagendatenblätter, Abs 4 bis 6 Entfall einzelner Sätze nach 15, sechs und einem Jahr. Insbesondere
entfällt § 29a Abs 7 nach sechs Jahren (Abs 5); das erklärt die angekündigte Fassung ab 1. Mai 2032. Für §§ 20, 22 und 47
enthält Art II nichts. Die Köpfe richtigstellen.

### 2.2 § 29a Abs 7 ohne Stichtag

`Inspektion.vorlageRechtzeitig` hat keinen Stichtag, obwohl `Geltungsbeginn` das für „die Funktionen mit Stichtag“ abgrenzt:
Für einen Bericht vom 1. Juni 2032 verlangt sie noch die Vorlage (`.nein` am 1. August 2032), obwohl Abs 7 dann entfallen
ist (2.1); Berichte vor dem 1. Mai 2026 werden nach ungeprüfter Fassung beurteilt.

### 2.3 Lagerstätte: Begriff und Ausnahmen fehlen

`Bewilligung.lagerAnzeige`, `Fragen.frage_lagerung`: § 3 Z 24 nimmt Räume aus, die mit einer Feuerungsanlage verbunden sind;
die Lagerung gehört dann zur Feuerungsanlage (§ 3 Z 14, § 21 mit „mehr als 5.000 l“). Ein Heizöltank mit 1.500 l an der
Heizung ergibt hier `ja`. § 2 Abs 3 nimmt außerdem gewerbe- oder abfallrechtlich genehmigungspflichtige Lagerstätten aus
und befreit von der Anzeige, wenn andere Landesgesetze die Einhaltung sicherstellen; § 2 Abs 5 nimmt IE-Anlagen aus dem
ganzen Gesetz. Nichts davon ist Eingabe, Annahme oder „Nicht modelliert“. Die Frage sollte „nicht mit der Heizung verbunden“
sagen.

### 2.4 Entscheidungsfrist § 42 Abs 3: `offen`, wo „alle übrigen“ gilt

`Bewilligung.lagerEntscheidungsfrist ⟨0,80,0,400⟩` (der Fall der Frage) ergibt `.offen`. Keine der Z 1 bis 3 ist erfüllt
(80 l nicht über 100, 400 l nicht über 1.000), die Lagerstätte ist also eine der „übrigen“: drei Monate. Dasselbe gilt für
jede Mischung, bei der keine Menge in einem der drei Bereiche liegt. `offen` braucht es nur, wenn eine Kategorie im Bereich
liegt und daneben anderes lagert.

### 2.5 § 20 Abs 1 Z 3 und das anhängige Verlängerungsansuchen

`Verfahren.beginnErloschen`, `abnahmeErloschen`:
* § 20 Abs 1 Z 3 (Erlöschen mit dem Wirksamwerden der Auflassungsanzeige) fehlt und steht nicht unter „Nicht modelliert“.
* Ein rechtzeitiges, noch offenes Ansuchen hemmt nach Abs 2 Satz 2 den Ablauf. Beide Funktionen haben dafür keine Eingabe und
  liefern `erloschen`; `gehemmt` steht unverbunden daneben. Entweder einbinden oder die Annahme „kein Ansuchen anhängig“ im
  Docstring nennen.

### 2.6 Frühjahr 2020 macht Fristen auf Jahre hinaus `offen`

`Verfahren.bisEnde`: Berührt die Frist den 22. März bis 30. April 2020, wird jedes `nein` zu `offen`, auch Jahre nach dem
Ende. `beginnErloschen ⟨2019,6,3⟩ 0 none ⟨2027,1,4⟩` ergibt `offen`, obwohl die Frist rechnerisch 2022 endete; bei
dreijährigen Fristen trifft das alle Bescheide mit Rechtskraft von Frühjahr 2017 bis April 2020. Eine Verlängerung durch die
COVID-Regeln wäre beschränkt (vgl. `behoerdenfrist`, das ein spätestes Ende rechnet); danach ist `erloschen`. Ob das
COVID-19-VwBG diese Frist überhaupt erfasst, als Lesart nennen.

### 2.7 Frage zum Schweigen der Behörde

`Fragen.frage_schweigen`: Die Frage nennt keine Leistung; „Ja“ gilt nur bei 50 bis 400 kW und höchstens 5.000 l flüssigem
Brennstoff (sonst drei Monate bzw. beides). Außerdem wahrt die Abfertigung am letzten Tag die Frist (§ 21 Abs 3): „nichts
gesagt“ heißt nicht, dass kein Bescheid unterwegs ist. Beides in die Frage bzw. Antwort aufnehmen.

## Klasse 3

* `Verfahren.nachtraeglichAnsuchen` ist die Identität (AGENTS.md: kein Modell). Als Entscheidung mit § 29 Abs 1 (angesucht
  oder beseitigt, Ausschluss bei nicht erteilbar) bauen oder streichen.
* `Maengel.wochenfristZulaessig` prüft nur die acht Wochen; in den Fällen des § 28 Abs 1a sind längere Fristen zulässig. Name
  und Docstring sagen „Ist die gesetzte Frist zulässig?“.
* `Fragen.frage_stillstand_holz`: „Nein“ gilt für die Überprüfung nach § 22. Die wiederkehrende Überprüfung nach § 25 Abs 1
  Z 2 (30 kW, alle zwei Jahre) kann nach zwei Jahren trotzdem fällig sein; in der Antwort „nach § 22“ sagen.
* `Fragen.frage_verfall`: „Ziffern 1, 2 oder 4“ um „des § 47 Abs 2“ ergänzen.

## Klasse 4

* `lagerEntscheidungsfrist` liefert auch für nicht anzeigepflichtige Mengen (etwa leer) `dreiMonate`; die Voraussetzung
  „anzeigepflichtig“ im Docstring nennen.
* `Verfahren.ueberschneidung_offen` beweist nur den Ausgang `.ueberschneidung`; „offen“ entsteht erst in
  `untersagungRechtzeitig`.
* Prüfblatt: „ohne Wirkung“ für § 2 (nur Überschrift gelesen) und § 30 stimmt nicht (2.3, 1.2). §§ 23 und 45 erneut gelesen:
  Einordnung trifft zu.

## Grenztage, aus dem Gesetzestext gerechnet

| Frage | blind gerechnet | Modell |
|---|---|---|
| § 20, Rechtskraft 15. 3. 2024: letzter Tag für den Beginn | 15. 3. 2027 (Montag); am 16. 3. 2027 erloschen, ohne Ansuchen | stimmt |
| § 20, Rechtskraft 10. 3. 2024: letzter Tag für den Abnahmebefund | 10. 3. 2029 (Samstag); 12. 3. bei Verschiebung, also offen | stimmt |
| § 21, Einlangen Mo 1. 6. 2026: Ende acht Wochen | Mo 27. 7. 2026 | stimmt |
| § 21, dasselbe: Ende drei Monate | Di 1. 9. 2026 | stimmt |
| § 22, Gas, stillgelegt 1. 6. 2025: neu prüfen ab | 2. 6. 2026 | stimmt |
| § 22, Holz 30 kW, stillgelegt 1. 6. 2023: neu prüfen ab | 2. 6. 2026 | stimmt |
| § 28, Frist bis 1. 7. 2026: letzter Tag der Kontrolle | 29. 7. 2026, frühestens ab 2. 7. 2026 | oberes Ende stimmt, untere Grenze fehlt (1.3) |
| § 29a Abs 7, Bericht 1. 6. 2026: letzter Tag der Vorlage | 29. 6. 2026 | stimmt |
| § 29a Abs 1, Gas 100 kW | sechs und vier Jahre zugleich, Wortlaut offen | stimmt |
| § 47, Tat 30. 4. 2026 / 1. 5. 2026 | alte Fassung / neue Fassung | stimmt (`none` / beurteilt) |

## Erledigung

Alle Funde gegen den Gesetzestext geprüft und übernommen:

| Fund | was geschah |
|---|---|
| 1.1 | `darfBeginnen` prüft Vollständigkeit und Fristablauf auch bei einem Untersagungsbescheid; zwei Beispiele ergänzt. |
| 1.2 | `betriebZulaessigNachNachweis` hat die Eingabe `erdgasNetz` (§ 30 Abs 2 Satz 3); Satz `erdgas_braucht_befund`, Frage und Prüfblatt angepasst. |
| 1.3 | `kontrolleRechtzeitig` ist vor und am letzten Tag der Frist `nein`. |
| 1.4 | Für die erste verspätete Registrierung kein Höchstbetrag (Wortlautfrage zwischen Abs 3 Z 1 und Z 4). |
| 2.1 | Köpfe und Prüfblatt nennen Art II der Novelle LGBl. Nr. 30/2026. |
| 2.2 | `vorlageRechtzeitig` hat den Zeitraum der geprüften Fassung und eigene Ausgänge. |
| 2.3 | `lagerAnzeige` hat die Ausnahmen (§ 3 Z 24, § 2 Abs 3); § 2 Abs 5 als Annahme in allen Köpfen. |
| 2.4 | `lagerEntscheidungsfrist`: ohne Menge in den Bereichen drei Monate; ohne Anzeigepflicht `keine`. |
| 2.5 | Hemmung durch ein anhängiges Ansuchen als Eingabe; § 20 Abs 1 Z 3 unter „Nicht modelliert“. |
| 2.6 | `bisEnde` ist nur bis zum längstmöglich verlängerten Ende offen. |
| 2.7 | Frage `frage_schweigen` nennt Leistung, Öltank und Abfertigung. |
| Klasse 3 | Identitätsfunktion und `wochenfristZulaessig` entfernt; Fragen präzisiert. |
| Klasse 4 | `keine` für nicht anzeigepflichtige Lager; Satz in `ueberschneidung_beide` umbenannt; Prüfblatt zu § 2 berichtigt. |
