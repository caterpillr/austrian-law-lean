# Review BauRG, Paket 1 (fa2c6a46 gegen f3ad859b)

Nur gelesen und von Hand nachgerechnet; nichts gebaut, keine Mutation, kein Gate. Rechtsprechung am 22. 12. 2026 selbst abgefragt.

## Befunde

1. **Klasse 1** · Art. 3 Abs 2 (`art3/abs2`) · `BauRG/Uebergang1990.lean`, `wertsicherungWirksam` (Z. 68) und `wertsicherung1990_beispiele`: Eine am 1. 7. 1990 geschlossene Vereinbarung gilt als schon am 30. 6. 1990 wirksam, eine vom 1. 8. 1990 als am 1. 1. 1989 wirksam (beides im Satz festgeschrieben). Richtig: vor dem Vereinbarungstag nie wirksam.
2. **Klasse 1** · Art. 3 Abs 5 Z 3 und 4 · `Uebergang1990.lean`, `erhoehungVerlangbar`: Bei einer Bodenwertklausel und verneinter Annahme kommt `nein`, obwohl nach RS0101790 damit der Parteiwille zur Wertsicherung feststeht und Z 4 nicht mehr zu prüfen ist. Ebenso entfällt Z 4 bei ausdrücklicher Feststellung des Parteiwillens (RS0052447). Eine unwirksame alte Goldklausel (hier `sonstige`, daher `nein`) steht der Erhöhung nach RS0052441 nicht entgegen. Richtig: diese Fälle als Tatsachen erfassen.
3. **Klasse 2** · Art. 3 Abs 5 und 6 · `Uebergang1990.lean`, Kopf „Rechtsprechung“: „nicht gesondert abgefragt“. Die Volltextsuche „BauRGNov“ liefert RS0052441, RS0052443, RS0052444 (weite Lesart von Z 2), RS0052446 (angemessen = aufgewerteter seinerzeitiger Bauzins; die Höhe ist also nicht bloß offene Wertung), RS0052447, RS0052448 (Behauptungs- und Beweislast), RS0101790 und RS0108005 (keine Verfassungsbedenken). Der VfGH hat zu G171/99 einen Antrag gegen Art. III zurückgewiesen. Richtig: einordnen.
4. **Klasse 2** · Art. 3 Abs 7 · `Uebergang1990.lean`, `anspruchGewahrt` (Z. 134), `frist7_beispiele`: Der 1. 7. 1991 ist `offen`. Beide Lesarten führen aber zu diesem Tag: Entweder endet die Frist am 1. 7. 1991 (Montag), oder sie endet am Sonntag, 30. 6. 1991, und rückt nach § 903 Satz 3 ABGB (Vertrag, Vergleich, gerichtliche Geltendmachung) auf den 1. 7. Richtig: 1. 7. `ja`, 2. 7. `nein`.
5. **Klasse 2** · Art. 3 Abs 5 mit Abs 7 · `erhoehungVerlangbar`: Die Funktion antwortet für einen Vertrag von 1980 heute `ja`, ohne das Erlöschen nach Abs 7 zu fragen oder im Kommentar zu nennen. Richtig: Wahrung oder Stichtag als Eingabe, oder Ergebnis ausdrücklich nur als Entstehen des Anspruchs benennen.
6. **Klasse 2** · § 3 Abs 1, § 9 Abs 1 · `Bestellung.dauerZulaessig` gegen `Rechtsstellung.erloschenDurchZeit`: Für die Dauer erlischt das Baurecht mit Beginn des Endtags (auch `frage_dauer`), beim Heimfall ist der Endtag `offen` (auch `frage_ablauf`). Richtig: eine Lesart, an beiden Stellen dieselbe.
7. **Klasse 2** · Art. 39 Abs 5 · `BauRG/Verfahren.lean`, `zustellart13`: Die Funktion fragt nur den Abfertigungstag. Für 2026 nennt sie eine Zustellart für einen Aufforderungsbeschluss, den es im neuen Verfahren nicht gibt; für Tage vor 1990 nennt sie `zuEigenenHanden`, obwohl die zitierte Vorfassung erst BGBl. 258/1990 ist. Richtig: `Option`, abhängig von der Verfahrensfassung (§ 21), und eine Untergrenze.
8. **Klasse 2** · § 6a Satz 2 · `Rechtsstellung.wohnungseigentumsgesetz`: Für 1985 kommt `weg1975`, obwohl § 6a erst seit 1. 7. 1990 besteht (der Kopf sagt das selbst). Richtig: vor diesem Tag `none`.
9. **Klasse 2** · § 8 (`p8/t1`) · `Rechtsstellung.loeschung8`: Die aufschiebende Wirkung (wirksam gegenüber Pfand- und dinglich Berechtigten erst mit Löschung ihrer Rechte) ist als „ohne eigene Rechnung“ ausgelassen. Sie ist eine rechenbare Zeitfolge. Richtig: Funktion mit dem Löschungstag des belastenden Rechts.
10. **Klasse 3** · `Gesetzeskopf.novellen_geordnet` ordnet nur Metadaten und hat keinen Rechtsgehalt. `Wert.beguenstigung19` reicht im Wesentlichen den eingegebenen Betrag zurück. `Rechtsstellung.einlageGleichzeitig` ist ein bloßer Datumsvergleich. Richtig: streichen oder auf das Rechtlich Entschiedene kürzen (bei § 19: ob sich die Begünstigung erstreckt).
11. **Klasse 4** · Ganzes Paket: Unter `reviews/` fehlt ein Paketbericht (dort nur Berichte vom 13. 12.). Damit sind überlebende Mutanten, Sätze ohne brechenden Mutanten und geänderte Ergebnisse nirgends festgehalten. Richtig: Bericht nachtragen.
12. **Klasse 4** · Köpfe `Rechtsstellung.lean`, `Verfahren.lean`, `Uebergang1990.lean`: „VwGH und VfGH nicht abgefragt“. Die VwGH-Abfrage „BauRG“ hat 33 Treffer, darunter zu § 6 Ro 2019/07/0013 und 99/07/0187, zu §§ 6 und 9 Ro 2019/16/0006, zu § 9 2002/16/0083. Beim VfGH zu § 4 Abs 2: G35/2026 und G121/2026 (beide formell zurückgewiesen). Richtig: abfragen und einordnen.
13. **Klasse 4** · `Fragen/Baurecht.lean` (Kopf), `site/befunde.md`, `Bestellung.zulaessig`: „Alte Baurechte folgen beim Bauzins der alten Fassung“ und das Ergebnis `nein` für einen Index von 1975 beurteilen nur den Bestellungstag. Seit 1. 7. 1990 ist der Index wirksam (Art. III Abs 2), in den Fragen fehlt das. In `site/befunde.md` ist zudem für Laien unklar, dass „Wer die Erhöhung … nicht einklagte“ den Grundeigentümer meint. Richtig: beides ausdrücklich sagen.

## Werkzeuge

* **stellen:** 39/39 Absätze, 61/61 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* **hinweise:** 0 Fehler, 0 Hinweise; 37 Rechtssatz-Zitate geprüft.
* **mutiere** (Berichte des Paket-Agenten, drei Läufe, letzter Stand je Modul):
  * Überlebt: `darfNichtVorgehen` (Argumente vertauscht), `unterRegime` (`f .neu`/`f .alt` bei Gleichheit), `unterlagenEntsprechen` (zweimal Argumente vertauscht), `anspruchGewahrt` (rechnerischer Tag ±1). Die ersten vier sind gleichwertig. Die beiden letzten sind es ebenfalls, weil die Verschiebung zum selben Ende führt; siehe aber Befund 4.
  * Sätze ohne brechenden Mutanten: `entschaedigung_mono`, `vereinbarung_geht_vor`, `plusJahre_vier_le_fuenf`, `zulaessig_regime`, `verfall_mono` sind Struktureigenschaften oder Hilfssätze; `massgebendesEnde_hoechstes` entfaltet `dauerZulaessig` (so benannt); `novellen_geordnet` siehe Befund 10.
  * `massgebendesEnde` und `zulaessig` hatten keinen gültigen Mutanten; beide sind durch Beispielsätze gebunden.
  * Unbehandelt ist all das nur insofern, als kein Bericht es festhält (Befund 11).

## Satz für Satz

| Stelle | Ergebnis |
|---|---|
| § 1 | in Ordnung |
| § 2 alt, § 3 (beide Fassungen) | Grenzen in Ordnung; Befunde 6, 13 |
| § 4 | in Ordnung (RS0118460/RS0118461 als Wertung) |
| § 5 | in Ordnung; Befund 10 (Satz 3) |
| § 6, § 6a | Befund 8 |
| § 7 | in Ordnung |
| § 8 | Befund 9 |
| § 9, § 10 | Viertel und Erstreckung in Ordnung; Befund 6 |
| § 11, § 12 | in Ordnung |
| § 13, § 21 | in Ordnung |
| §§ 15 bis 18 | Formel, Schwellen (120 und 540 Monate) und Rundung in Ordnung |
| § 19 | Befund 10 |
| § 20, § 0 | in Ordnung (Befund 10 zu § 0) |
| Art. 3 | Befunde 1 bis 5 |
| Art. 39 | Befund 7 |

## Zusatzfragen

### 1. Übergangsrecht

| Novelle | Ereignis | Stichtag, Richtung | Grenztage | Gerechnet in | Ergebnis |
|---|---|---|---|---|---|
| Art. III Abs 1 (1990), Dauer, §§ 2, 3 | Vertrag und Eintragung | ab 1. 7. 1990 neu | 30. 6. alt, 1. 7. neu | `Regime.regime` | vertretbar |
| Abs 2 | Vereinbarung | vorher geschlossen: ab 1. 7. wirksam | 30. 6. / 1. 7. | `wertsicherungWirksam` | Befund 1 |
| Abs 3 | Zahlung | vor 1. 7.: keine Rückforderung | 30. 6. ja, 1. 7. nicht erfasst | `rueckforderungAusgeschlossen` | in Ordnung |
| Abs 4 | Klage, anhängig | nach 31. 3. 1990 | 31. 3. offen, 1. 4. ja | ebenda | in Ordnung |
| Abs 5 | Vertrag | vor 1. 7. 1990 | 30. 6. ja, 1. 7. nein | `erhoehungVerlangbar` | Befunde 2, 5 |
| Abs 6 | Antrag bei Uneinigkeit | kein Stichtag | – | `zustaendig6`, `mrgBesonderheit` | Ziffern stimmen |
| Abs 7 | Anerkennung oder Klage | binnen einem Jahr | 1. 7. / 2. 7. 1991 | `anspruchGewahrt` | Befund 4 |
| Abs 8 | – | – | – | nicht modelliert | berechtigt |
| § 21 (2012) | verfahrenseinleitender Antrag | nach 30. 4. 2012 neu | 30. 4. bisherig, 1. 5. neu | `verfahrensfassung13`, `p14InKraft` | in Ordnung |
| Art. 39 Abs 5 (2010) | Abfertigung | nach 30. 4. 2011 | 30. 4. / 1. 5. | `zustellart13` | Befund 7 |
| BGBl. 403/1977 (§ 7) | im Paket keine Übergangsbestimmung | seit 1. 1. 1978 | – | keine | Vorfassung nicht geprüft |

* **Maßgeblicher Umstand:** Art. III stellt bei Wertsicherung und Erhöhung auf den Vertrag oder die Vereinbarung ab; das ist richtig umgesetzt. Für die Dauer ordnet er nichts an. Das Gesetz spricht vom Bestellen, die Entstehung hängt an der Eintragung. `offen` bei Vertrag und Eintragung auf verschiedenen Seiten ist gerechtfertigt: § 5 ABGB sagt nur, dass nicht zurückgewirkt wird, nicht, welcher Vorgang der maßgebliche ist. Eine Entscheidung dazu fand sich nicht.
* **Still heutiges Recht für alte Baurechte:** §§ 5, 6 und 9 sind laut Kopf wortgleich. `bescheinigungAktuell` und `unterlagenEntsprechen` sind ohne § 21 aufrufbar (`antragsunterlagen` sperrt richtig). `wohnungseigentumsgesetz` und `zustellart13`: Befunde 8 und 7. `uebernahme` wendet § 200 EO ohne Datum an (im Kopf genannt). Den früheren Wortlaut von §§ 8, 10, 11 habe ich nicht gelesen.
* **Fristen:** Die einzige echte Frist ist Abs 7 (Befund 4). Der 31. 3. 1990 (Abs 4) ist ein Stichtag und rückt nicht, obwohl er ein Samstag war.

### 2. §§ 1 bis 4

Dauer 10/100 und 30/80 samt beiden Grenzen, der Kreis des § 2 alt, Wertsicherung und die Zwei-Jahres-Schwelle stimmen. Die auflösende Bedingung und das Gewicht eines Kündigungsgrundes sind richtig Wertungen. Superädifikat und Bauwerk unter der Oberfläche haben keine eigene Rechnung; § 1 Abs 1 nennt Letzteres nur begrifflich. Zum Wohnungseigentum: `wohnungseigentumEinraeumbar` sagt bei einem weiteren Bauberechtigten `ja` ohne die Voraussetzungen des WEG; „kann“ trägt das, mehr sollte man nicht daraus lesen.

### 3. §§ 5 bis 11

Entstehung, Rangschranke, Heimfall, Viertel („mangels anderer Vereinbarung“) und Erstreckung stimmen; Befunde 6, 9. `pfandErstreckung` hat das Erlöschen nicht als Eingabe (der Kommentar nennt es). Nachgerechnet: 240 000 € / 4 = 60 000 €; 60 Hundertstel von 300 000 € = 180 000 €, Rest 120 000 €; die Daten in `frage_dauer`, `frage_ablauf`, `frage_alt` stimmen.

### 4. §§ 13, 14, 21

* § 13 Satz 2 ist eine Altersvoraussetzung, gemessen an einer Handlung. `offen` am 1. 3. 2027 (Grenztag Sonntag, 28. 2.) ist vertretbar.
* Was als „Zeitpunkt der Antragstellung“ gilt (Einlangen beim Grundbuchsgericht), steht nicht als Annahme im Kopf. Aus Kenntnis, nicht nachgelesen: Nach §§ 29 und 93 GBG zählt das Einlangen; ein Postlauf nach § 89 GOG und § 126 ZPO passt auf eine Altersvoraussetzung nicht ohne Weiteres.
* Das frühere Verfahren liefert bei `antragsunterlagen` richtig `none`.

### 5. §§ 16 bis 19

In Ordnung, einschließlich `massgebendesEnde` (80 oder 100 Jahre, sonst `none`). Ob § 19 heute noch wirkt, ist laut Kopf nicht nachgeprüft; das ist ehrlich, auch von mir nicht geprüft.

### 6. `@nicht-modelliert`

Berechtigt: § 6 Abs 3, § 12, § 15, § 16 Satz 4, § 20, § 21 Satz 2, Art. III Abs 8, Art. 39 Anmerkungen, § 2 Satz 1 alt. „Ohne eigene Rechnung“: bei § 8 nicht überzeugend (Befund 9), bei § 11 Satz 1 zweiter Halbsatz hinnehmbar. RIS-Schreibfehler: § 15 „in den § 16 bis 19“; § 4 Abs 2 „aufeindanderfolgende“; § 5 „eröffen“.

### 7. Veröffentlichte Ergebnisse (für CORRECTIONS.md)

Befunde 6 und 13. Geändert gegenüber dem Stand vor dem Paket:

| Modul, Norm | Vorher | Nachher |
|---|---|---|
| `Bestellung.bescheinigungAktuell`, § 13 Satz 2 | `Bool`; nach freiem Grenztag am nächsten Werktag `false` | `Wertung`; dort `offen` |
| `zulaessig`, § 3 Abs 1, Bestellung vor 1. 7. 1990 (etwa 20 Jahre) | `ja` (heutiges Recht) | `nein` |
| `zulaessig`, § 3 Abs 2 alt, alter Index-Bauzins | `ja` | `nein` |
| `zulaessig`, § 2 alt, privater Grundeigentümer | `ja` | `nein` (neuer Mangel) |
| `zulaessig`, Vertrag und Eintragung beiderseits, Fassungen uneins | ohne Unterscheidung | `offen` |
| `Wert.massgebendesEnde`, § 18, alte Fassung | 100 Jahre | 80 Jahre; bei offenem Regime `none` |

Signaturen: `dauerZulaessig`, `bauzinsZulaessig`, `maengel`, `tatsachenOk`, `massgebendesEnde` verlangen die Fassung; `Bestellung` hat neue Pflichtfelder `vertrag`, `eintragung`, `grundeigentuemer`.

### 8. Rechtsprechung

Alle 36 Rechtssätze der Vorbereitung kommen in den Modulen vor. Von den 39 Treffern der Justiz-Abfrage „BauRG“ fehlen RS0115597, RS0033332 und RS0033344 (Randfragen: gesonderte Bauvereinbarung, Schadenersatz bei Mitwirkung, Auslegung; kurz einordnen). Art. III: Befunde 2, 3. Art. 39: keine einschlägige Entscheidung gefunden. VwGH, VfGH: Befund 12. **RS0052469 zu Art. III Abs 4:** kein Verstoß. Das Modell sagt für die frühe anhängige Klage `offen` und nennt die Spannung; für Geschäftsliegenschaften ließe sich mit einer Eingabe `ja` sagen.

### 9. Paketbericht und Mutation

Siehe Befund 11 und „Werkzeuge“.

### 10. Häufige Fehler

Umkehrschluss: keiner gefunden. `nein` statt offen: Befund 2. Wertung als `Bool`: keine gefunden. Funktion ohne Tatbestand: Befunde 5, 7, 8. Tote Parameter, stille Voreinstellungen: keine gefunden. Sätze ohne Rechtsgehalt: Befund 10. Zwei Antworten: Befund 6. Funktionen ohne Aufrufer (`massgebendesEndeRegime`, `zustellart13`, `p14InKraft`) sind Endfunktionen mit Sätzen; kein Befund. Gleichnamige Sätze in anderen Modulen: nicht gesondert gesucht.

## Eigene Mutanten

Keine (Vorgabe: nichts bauen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Wortlaut-Zitate und Hashes (Gate); Vorfassungen am RIS (§§ 1 bis 13 alt), auch die Wortgleichheit, die die Köpfe behaupten; die Entscheidungstexte hinter den Rechtssätzen; GBG, GOG, ZPO im Wortlaut; ob § 19 noch wirkt; Kompilieren und Beweise.

## Zusammenfassung

Klasse 1: 2 · Klasse 2: 7 · Klasse 3: 1 · Klasse 4: 3 (zusammen 13).

## Behebung

1. Behoben: wirksam ab dem späteren von Vereinbarungstag und 1. 7. 1990.
2. Behoben: Bodenwertklausel, festgestellter Parteiwille und unwirksame Goldklausel als Eingaben (RS0101790, RS0052447, RS0052441); Beweislast nach RS0052448.
3. Behoben: die Rechtssätze und G 171/99 gelesen und eingeordnet, Spannung zu RS0052444; die Höhe (RS0052446) bleibt ungerechnet.
4. Behoben: bis 1. 7. 1991 ja, 2. 7. nein.
5. Behoben: Wahrung nach Abs 7 als Eingabe und Tag der Beurteilung.
6. Behoben: eine Funktion `erloschenDurchZeit`, am Endtag offen; `dauerZulaessig` ist eine `Wertung`.
7. Behoben: `Option`, abhängig vom Antrag (§ 21) und mit Untergrenze 15. 6. 1912. Abweichend: keine Grenze 1990, denn die Stammfassung (`NOR12023184`) hat denselben Zustellsatz.
8. Behoben: vor dem 1. 7. 1990 `none`.
9. Behoben: `loeschungWirktGegenueber` mit dem Löschungstag des belastenden Rechts.
10. Behoben: `einlageGleichzeitig` und `novellen_geordnet` gestrichen, § 19 auf die Erstreckung gekürzt.
11. Behoben: `reviews/2026-12-22-baurg-paket-1.md`.
12. Behoben: VwGH (33 Treffer), VfGH G 35/2026 und G 121/2026, RS0115597, RS0033332, RS0033344 eingeordnet.
13. Behoben: Fragen (`frage_alter_index`), `site/befunde.md` und der Kommentar zu `zulaessig` sagen beides ausdrücklich.
