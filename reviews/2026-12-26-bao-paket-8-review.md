# Review BAO Paket 8 (§§ 297 bis 324)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur gelesen, nichts gebaut. Gegenstand: `git diff main...bao-8`. Pfade beziehen sich auf das Repository.

**Ergebnis: K1: 4, K2: 9, K3: 6, K4: 6.** Vor dem Merge sollten mindestens die K1-Befunde behoben sein.

## K1: falsches Rechtsergebnis

### K1-1 Vorlageerinnerung: jede Aufhebung nach § 300 wird `.nichtig`
`AustrianLawLean/BAO/Abaenderung300.lean:152` (`aufhebung300`) und `:163` (`akt300`)

`sperrbeginn` kennt die Vorlageerinnerung als Beginn der Sperre, `akt300` reicht aber nur `s.vorlageAm` weiter. Wurde die Sperre durch eine Vorlageerinnerung ausgelöst, ist `vorlageAm = none`, und `aufhebung300` liefert immer `.nichtig`, auch mit Zustimmung und gesetzter Frist.

Normtext § 264 Abs 6 Satz 2: „Diese wirkt wie eine Vorlage der Beschwerde.“

Vorschlag: als Vorlage das frühere Datum aus `vorlageAm` und `erinnerungAm` verwenden (auch für den Zeitpunkt der Zustimmung nach lit a) und ein Beispiel mit `erinnerungAm` und `.aufheben` ergänzen. Die bisherigen Beispiele prüfen diese Lage nur mit `.abaendern`.

### K1-2 Gutschriftszinsen 2019/2020 immer als entfallen gemeldet
`AustrianLawLean/BAO/Coronarecht323c.lean:300` (`anspruchszinsenEntfallen`)

Ein einziges `Bool` gilt für Nachforderungs- und Gutschriftszinsen. Damit entfallen Gutschriftszinsen auch in reinen Gutschriftsfällen.

Normtext § 323c Abs 14 Schlussteil Satz 2: „Insoweit Nachforderungszinsen nach Z 2 nicht vorgeschrieben wurden, sind Anspruchszinsen betreffend Gutschriften (§ 205) nicht festzusetzen.“

Vorschlag: getrennte Funktion für Gutschriftszinsen mit der Höhe der nicht vorgeschriebenen Nachforderungszinsen als Eingabe.

### K1-3 Rückzahlungsantrag bei Prämien: falscher Vergleichstag
`AustrianLawLean/BAO/Coronarecht323c.lean:205` (`antragFristgerecht`), Wirkung in `:217` (`ohneTilgung`)

Bei `gleichzeitigNoetig` wird `a == g.bekanntgabe` verlangt. Bei Prämien, Vergütungen und Erstattungen muss der Antrag aber mit deren Beantragung zusammenfallen, nicht mit einer Bekanntgabe. Ein richtig gestellter Antrag ergibt so 0.

Normtext § 323c Abs 6 Z 2: „… bei Selbstberechnung einer Abgabe gleichzeitig mit der Selbstberechnung und Bekanntgabe des negativen Abgabenzahlungsanspruches oder im Zusammenhang mit Prämien, Vergütungen oder Erstattungen gleichzeitig mit deren Beantragung ein Antrag auf Rückzahlung …“

Vorschlag: eigenes Datumsfeld für den Tag, mit dem die Gleichzeitigkeit verlangt ist.

### K1-4 Warenautomaten: „Ja, umstellen“ ohne die Umsatzgrenzen
`AustrianLawLean/Fragen/SteuerbescheidAufheben.lean:67` (`frage_automaten_2027`), `site/befunde.md:855`, `AustrianLawLean/BAO/Uebergang323.lean:431` (`automatenregelGilt`)

Die Antwort an Laien lautet ohne Bedingung „Ja. Für solche Altgeräte gelten die Regeln ab 1. Jänner 2027.“ § 323 Abs 45 Satz 3 regelt nur den Beginn. Ob die Pflicht besteht, hängt an § 131b und § 132a: die Registrierkassenpflicht nach § 131b Abs 1 Z 2 gilt erst ab einem Jahresumsatz von 15 000 Euro und Barumsätzen über 7 500 Euro. Das Projekt rechnet das selbst: `erstmalig` in `AufzeichnungenUndKasse.lean` (um Zeile 392) ergibt bei genau 15 000 Euro Umsatz für einen Altautomaten keine Kassenpflicht.

Vorschlag: in Frage, Satz und Befund die Grenzen nennen („Wenn Sie die Umsatzgrenzen der Kassenpflicht überschreiten …“) oder die vorhandene Funktion verwenden; die Belegpflicht getrennt behandeln. Den Docstring von `automatenregelGilt` auf den zeitlichen Anwendungsbeginn beschränken.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Beschwerdevorentscheidung nach Vorlage „unberührt“
`AustrianLawLean/BAO/Abaenderung300.lean:163`. `akt300` liefert bei `.beschwerdevorentscheidung` in jeder gesperrten Lage `.bveUnberuehrt`, auch nach der Vorlage. Das Modul zitiert selbst VwGH Ro 2015/15/0035, wonach die Behörden nach der Beschwerdevorlage »dürfen (und können) … keine (weitere) Beschwerdevorentscheidung erlassen«. § 300 Abs 1 Satz 2 passt auf die Lagen des § 262 Abs 2 bis 4, nicht auf jede Vorlage. Vorschlag: nach der Vorlage `.nichtig`, `.bveUnberuehrt` nur in der Lage, die Satz 2 meint; Kopftext anpassen.

### K2-2 `untersuchungsgebuehr` verrechnet auch bei bloßem Materienrecht
`AustrianLawLean/BAO/Kosten312.lean:179`. Bedingung ist `nach314 || nachMaterienrecht`. § 315 Abs 2 Satz 1: „Für eine chemische oder technische Untersuchung (§ 314 Z 5), die von der Abgabenbehörde vorgenommen wurde, …“. `nachMaterienrecht` gehört nur zu Abs 1. Vorschlag: nur `nach314` verlangen.

### K2-3 `kostenpflichtig314` ohne Verbrauchsteuer- und Monopolverfahren
`AustrianLawLean/BAO/Kosten312.lean:132`. § 314 Satz 1: „Im Verbrauchsteuer- und Monopolverfahren besteht Kostenpflicht“. Diese Voraussetzung ist weder Eingabe noch Annahme; die Funktion kann etwa für die Einkommensteuer `true` liefern.

### K2-4 `@key` für die Insolvenzregel ohne Insolvenzeingabe
`AustrianLawLean/BAO/Coronarecht323c.lean:245` (`zahlungsfristBis`, `@key p323c/abs11b/satz3`), ebenso `:254` (`stundungZuBewilligenBis`). Satz: „Die Stundung sowie die gesetzliche Zahlungsfrist enden mit der Eröffnung eines Insolvenzverfahrens über das Vermögen des Abgabenschuldners.“ Keine der beiden Funktionen kennt ein Insolvenzdatum (`stundungVerlaengert` schon). Vorschlag: Parameter ergänzen oder Marke entfernen. Die wörtliche Lesung von Abs 11b Satz 2 als Lesart kennzeichnen.

### K2-5 Abgeleitete Zahl 15 Monate als Norminhalt
`AustrianLawLean/BAO/Coronarecht323c.lean:345` (`laengstensMonate`). Für Phase 1 nennt § 323e Abs 2 Z 3 kein Monatsmaß, sondern: „Der Ratenzahlungszeitraum endet am 30. September 2022.“ Die 15 unter `@key p323e/abs2/z3` steht nicht im Gesetz. Vorschlag: Enddatum zurückgeben.

### K2-6 `frist302`: „verfristet“ nach Verjährung ohne § 209a
`AustrianLawLean/BAO/Aufhebung299.lean:308` (und `bisVerjaehrung` `:285`). Für `.sonstige` und `.berichtigung293` kommt nach Eintritt der Verjährung `.verfristet`, wenn nicht `anderesBestimmt` gesetzt ist. § 209a Abs 1 und 2 lassen die Festsetzung trotz Verjährung zu, etwa bei rechtzeitig davor eingebrachtem Antrag. Dass der Aufrufer das über `anderesBestimmt` ausdrücken muss, steht nirgends. Paket 7 (`zeitgrenze302`) berücksichtigt § 209a. Vorschlag: eigene Eingabe oder klare Annahme.

### K2-7 Befunde: falsche Beruhigung und zu weite Aussage
* `site/befunde.md:853` „Das Finanzamt hat ein Jahr.“ Gemeint ist nur § 299. Wiederaufnahme (§ 303), Berichtigung (§ 293b) und Abänderung nach § 295a bleiben bis zur Verjährung möglich. Vorschlag: „Aufheben nach § 299 nur ein Jahr; andere Änderungen bleiben länger möglich.“
* `site/befunde.md:854` „Weder das Finanzamt noch das Gericht ersetzt Ihnen Vertretungskosten.“ § 313 gilt für das Abgaben- und Beschwerdeverfahren. Vor VwGH und VfGH gibt es Kostenersatz (nach meinem Kenntnisstand §§ 47 ff VwGG, § 88 VfGG; hier nicht am Text geprüft). Vorschlag: „Finanzamt und Bundesfinanzgericht“.

### K2-8 `erfasst`: eine Regel zu eng, eine zu weit
`AustrianLawLean/BAO/Uebergang323.lean:269`.
* `.berufungsreform2003` fragt nur auf Jahr ≥ 2003. § 323 Abs 10 gilt auch „auf alle an diesem Tag unerledigten Berufungen und Devolutionsanträge“; diese bekommen `false`.
* `.landesAnspruch2010`: § 323a Abs 1 Z 7 gilt nur für „Burgenland, Tirol und Vorarlberg“. Es gibt keinen Länderparameter und keine Annahme.

### K2-9 `antrag1988`: „das Jahr 1989 betreffende Anträge“ ist nicht das Antragsjahr
`AustrianLawLean/BAO/Uebergang317.lean:190`. Art 2 Z 4 (BGBl. 412/1988): „§ 240 Abs. 6 BAO … ist erstmals auf das Jahr 1989 betreffende Anträge anzuwenden.“ Der Docstring sagt „Jahr des Antrags“; ein 1989 gestellter Antrag für 1988 ergäbe das falsche Ergebnis.

## K3: fehlende Prüfung oder Lücke

### K3-1 `@nicht-modelliert`-Begründungen in `Uebergang317` halten nicht
Art 5 Z 4, 6, 7, 8, 11, 12, 15, 17 bis 21 sind mit „unbenanntes Inkrafttreten“ ausgenommen. Dasselbe Modul nimmt den Tag des EU-Beitritts als Eingabe; so ginge es auch hier (Z 7, 8 und 20 sind klare Regeln). Auch Art 5 Z 16 (Rechtskraftbedingung), Art 2 (NOR12160473) Z 2 und Art 2 (NOR12160474) Z 5 sind als Rechenregel modellierbar. Die übrigen Ausnahmen (bloßes Inkrafttreten, Verweise, Aufhebungslisten, EU-Hinweise, §§ 319 bis 322, 324) halten; ebenso die Inkrafttretenssätze in § 323.

### K3-2 `@key p323/abs38/satz1`, `satz2` ohne Rechnung
`AustrianLawLean/BAO/Uebergang323.lean:415` (`stelle38`): den Übergang anhängiger Verfahren an das Bundesfinanzgericht und die Anbringen berechnet die Funktion nicht.

### K3-3 `ratenAbs12`: „auf Antrag“ fehlt
`AustrianLawLean/BAO/Coronarecht323c.lean:264`. Die weiteren sechs Monate gibt es nur auf Antrag; keine Eingabe dafür.

### K3-4 `zuschlagErstBeiRueckstandsausweis` ohne Untergrenze
`AustrianLawLean/BAO/Uebergang317.lean:245`. Für Fälle vor dem Inkrafttreten nicht eingegrenzt und für alle ab 1982 `false`. Geltungsbeginn nennen oder prüfen.

### K3-5 `akt300`: kein Ende der Sperre
Nach der Erledigung durch das Gericht endet die Sperre; die Eingabe kennt das nicht. Mindestens als Annahme nennen.

### K3-6 Verbleibende Restlücken der BAO
| Stelle | Befund | Vorschlag |
|---|---|---|
| § 3 Abs 3, 4 | echte Lücke | Grundlagen/Abgabenarten: Funktion für Abgabenvorschriften und Einnahmen |
| § 3 Abs 5, 6 | nur Marke | `@nicht-modelliert` |
| § 3 Abs 2 | modelliert (vier Konstruktoren = lit a bis d) | nur `@key` ergänzen |
| § 110 Abs 2 Satz 1 | gerechnet (`Fristen.verlaengerbar`) | nur `@key` |
| § 110 Abs 3 | echte Lücke (nur Prosa) | Funktion bei den Fristen |
| § 111 Abs 4 | echte Lücke | Strafen111 |
| § 131 Abs 1 Z 2 lit b, c | echte Lücke (nur lit a) | AufzeichnungenUndKasse |
| §§ 98, 99 | in Zustellung97 behandelt | Marken prüfen |
| § 118 | Abs 2, 4, 7 bis 9 gerechnet ohne Marken; Abs 3, 5, 5a, 6 nicht geprüft | Marken, Rest prüfen |
| § 121a Abs 6, 9 | Verordnung/Verweis | `@nicht-modelliert` |
| §§ 296, 311 | existieren nicht („Nichts gefunden“); Entscheidungspflicht § 85a, Säumnisbeschwerde § 284 (Paket 7) | nichts zu tun |

## K4: Text

* **K4-1 Doppelte Satznamen (neu):** `beispiele` (Kosten312), `frage_wiedereinsetzung` (auch in Fragen/Verwaltungsverfahren), `fristen_beispiele`, `gutschrift_beispiele`, `raten_beispiele`, `sonderregeln_beispiele`, `uebergang_grenztage`, `unterbrechung_beispiele`, `verstoss_beispiele`, `weitere_beispiele`. Die Modultabelle in Coronarecht323c verweist auf `unterbrechung_beispiele`.
* **K4-2** `site/befunde.md:856`: „Nach fünf Jahren ist in jedem Fall Schluss“ widerspricht dem im Modul zitierten VwGH Ro 2018/16/0014 (Wiedereinsetzung gegen die Frist des § 309 ist möglich und durch § 309 nicht begrenzt). Außerdem fehlt „unabwendbar“ neben „unvorhergesehen“.
* **K4-3** `AustrianLawLean/Fragen/SteuerbescheidAufheben.lean:20`: Die Antwort schweigt zu Wiederaufnahme, § 293b und § 295a (falsche Beruhigung). Der 4. Jänner 2026 ist ein Sonntag; ein Werktag liest sich besser.
* **K4-4** `AustrianLawLean/Fragen/SteuerbescheidAufheben.lean:37`: Zur Wiedereinsetzung fehlt die Glaubhaftmachung.
* **K4-5** `AustrianLawLean/BAO/Uebergang317.lean:254` (`abBeitritt`): Docstring „die übrigen Änderungen“; Art 8 Z 28 nennt nur bestimmte Ziffern (1 bis 7, 11 bis 14, 17, 23 bis 27). Der Docstring zu `paragraf205_2000` in `Uebergang323.lean` nennt fälschlich § 240.
* **K4-6 (Hinweis)** VfGH E 1801/2022 (30.11.2023, Ablehnung: § 299 verletzt weder Legalitätsprinzip noch Sachlichkeit) ist nicht erwähnt.

## Antworten auf die Fragen

* **0** `stand/`: nichts verloren, 45 neue Dokumentnummern; alle Nummern in den acht Kopftexten sind im Stand. `@key` liegt auf rechnenden Funktionen, mit den Ausnahmen K2-4, K2-8 und K3-2.
* **1, 2** §§ 297, 298, 299, 299a, 302 stimmen, abgesehen von K2-6. Freie Tage laufen über den Kalender; § 108 Abs 3 für die Behörde ist als Annahme ausgewiesen.
* **3** § 300: verlangt ist nur die Zustimmung „der Beschwerdeführer“, nicht aller Parteien; das Modell ist insoweit richtig. Abs 2, 3, 5 sowie §§ 305, 307 stimmen. Offen: K1-1, K2-1, K3-5.
* **4** Kein Widerspruch zwischen §§ 303 Abs 2, 304, 306 und der Wiederaufnahme. Für die Wiederaufnahme nach Verjährung muss der Aufrufer in `frist302` `anderesBestimmt` setzen. `fehlendImAntrag` stimmt mit § 303 Abs 2.
* **5** §§ 308 bis 310 stimmen mit dem Text. `pruefe308` prüft nicht die Einbringung bei der unzuständigen Stelle (dass `antragAm` der Tag der Einbringung bei der richtigen Stelle ist, steht nicht da). Wiedereinsetzung in die Wiedereinsetzungsfrist ist nicht modelliert. Kanzleiversehen und elektronische Zustellung sind Wertungen; keine falsche Aussage gefunden.
* **6** §§ 312, 313, 313a stimmen; zu § 314 siehe K2-3, zu § 315 siehe K2-2. § 311 existiert nicht.
* **7** Die Stichtage in § 323c Abs 1, 10, 11, 11b, 11c, 12, 13, 15 und § 323e stimmen am Text, abgesehen von K1-2, K1-3, K2-4, K2-5, K3-3. „anhängig“ in Abs 1 ist richtig als laufendes Verfahren gelesen. Mehr als 15 Stichtage in §§ 323, 323a am Text geprüft (1987 bis 2026): richtig, abgesehen von K2-8.
* **8** Die Stichtage in `Uebergang317` stimmen an den 17 Artikeltexten, außer K2-9. Zu den Ausnahmen siehe K3-1.
* **9** Siehe K3-6.
* **10** Doppelungen mit Paket 6 und 7 (Stand mit noch nicht committeten Änderungen dort):

| Stelle | Paket 8 | Anderes Paket | Bleiben soll |
|---|---|---|---|
| § 323 Abs 75 | `paragraf205cAnwendbar` | `Verzinsung205a.ustAnwendbar` (6), gleiche Ergebnisse | eine; die andere ruft sie auf |
| § 323 Abs 29 | `verzinsungAb205a` | dieselbe Regel in `Verzinsung205a` (6) | Paket 6 |
| § 323c Abs 13 | `stundungszins` | `stundungsSatzBp` (6), gleiche Daten; dort nichts vor 1.6.2012 und kein Länderparameter | eine Datumstabelle |
| § 323c Abs 15 | `keinSaeumniszuschlag` | `Saeumnis.ohneZuschlagCovid` (6), identisch | Paket 6 (in die Berechnung eingebaut); der neue Vermerk „Nicht modelliert“ in `Saeumnis` wird dann falsch |
| § 323c Abs 1 | `unterbrechung`, `rechtzeitig323c` | `unterbrochen323c`, `letzterTag323c` (`Beschwerdewirkung254`, 7), gleiche Ergebnisse | `Coronarecht323c`, Paket 7 ruft es auf |
| § 302 | `frist302` | `zeitgrenze302`, `zeit293` (7), mit § 209a | Paket 7 für sonstige und § 293; `Aufhebung299` für die Jahresfrist |
| `zerlegung_beispiele` | nur hier | nicht in 6 oder 7 | bleibt |

  `FinStrG.CovidFristen` betrifft ein anderes Gesetz; `Coronarecht323c` nutzt denselben Kalender, kein Widerspruch. `site/fristen.md` überschneidet sich nicht; eine AVG-Wiedereinsetzung gibt es nicht.
* **11** `ja` aus bloß notwendiger Bedingung: K2-3. Unmögliche Eingaben: K2-2. Ermessen wird nicht als Anspruch ausgegeben. Befunde auf der Seite: K1-4, K2-7, K4-2.
* **12** Alle 24 zitierten ECLI gibt es im RIS mit passendem Datum und Geschäftszahl; alle »…«-Zitate stehen wörtlich in den Rechtssätzen, die Umschreibungen sind vertretbar. VwGH Ro 2026/15/0021 (auch gemeinsam genehmigte Bescheide gelten als gleichzeitig zugestellt) ist als nicht modelliert genannt. „323c BAO“ bei VwGH: kein Treffer, bestätigt.
* **13** Eigene Suche, VwGH nach Norm: § 299 518, § 300 17, § 302 43, § 303 1352, § 307 175, § 308 479, § 309 4, § 310 18, § 313 4, § 305 41 (passt zu den Zahlen in den Modulen). Entscheidungstexte VwGH und VfGH zu § 323c: keine; VfGH § 299: 21, § 303: 23. Neu nur K4-6.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `zerlegungAbwarten`, `zerlegungsfristEnde`, `zerlegung297` | § 297 | stimmt |
| `neuerBescheid298` | § 298 | stimmt |
| `abgabenbehoerdeIm299` | § 299a | stimmt |
| `aufhebung299`, `fehlend299`, `ersatzbescheidZuVerbinden`, `aufheben`, `aufhebenDesAufhebenden` | § 299 | stimmt |
| `jahresfrist299`, `berichtigungImJahr`, `antragInDerJahresfrist` | § 302 | stimmt |
| `bisVerjaehrung`, `frist302` | § 302 | Abweichung K2-6 |
| `sperrbeginn`, `gesperrt` | § 300 Abs 1 | stimmt |
| `aufhebung300`, `akt300` | § 300 Abs 1 | Abweichung K1-1, K2-1, K3-5 |
| `gerichtDarfAbsprechen`, `ersatzbescheid300`, `nachAufhebung` | § 300 Abs 2, 3, 5 | stimmt |
| `zustaendig305` | § 305 | stimmt |
| `sachentscheidungZuVerbinden`, `aufhebungDesWiederaufnahmebescheids` | § 307 | stimmt |
| `Versaeumt.beginn`, `antragsfristEnde`, `fuenfJahre`, `nachgeholt`, `pruefe308` | §§ 308, 309 | stimmt (unzuständige Stelle siehe Frage 5) |
| `einbringungsstellen`, `entscheidet310`, `fehlend309a`, `wirkung310` | §§ 309a, 310 | stimmt |
| `kostenDerTaetigkeit`, `kostenDerPartei`, `dolmetscher`, `dolmetschergebuehrRechtzeitig` | §§ 312 bis 313a | stimmt |
| `kostenpflichtig314` | § 314 | Abweichung K2-3 |
| `arbeitsstunden`, `ersatz315Abs1` | § 315 | stimmt |
| `untersuchungsgebuehr` | § 315 Abs 2 | Abweichung K2-2 |
| `unterbrechung`, `neuesEnde`, `neuesEndeStreng`, `rechtzeitig323c`, `verstoss` | § 323c Abs 1 ff | stimmt |
| `imZeitfenster` | § 323c Abs 10 | stimmt |
| `antragFristgerecht`, `ohneTilgung` | § 323c Abs 6, 7 | Abweichung K1-3 |
| `stundungVerlaengert` | § 323c Abs 11, 11a | stimmt |
| `zahlungsfristBis`, `stundungZuBewilligenBis` | § 323c Abs 11b, 11c | Abweichung K2-4 |
| `ratenAbs12` | § 323c Abs 12 | Abweichung K3-3 |
| `stundungszins`, `stundungszinsenAltEntfallen`, `keinSaeumniszuschlag`, `ueberwiegendCovid` | § 323c Abs 13 bis 15 | stimmt |
| `anspruchszinsenEntfallen` | § 323c Abs 14 | Abweichung K1-2 |
| `phase1`, `ratenzins`, `neuverteilungen`, `phase2` | § 323e | stimmt |
| `laengstensMonate` | § 323e Abs 2 Z 3 | Abweichung K2-5 |
| `bleibtAufrecht`, `neueFristGilt`, `fristAus128`, `weiterleitungAufGefahr`, `abJahr`, `neueSaeumnisregeln`, `zollbescheidNeu`, `aufnahmeJahr1992`, `aufnahmeRegelnAnzuwenden`, `strafrecht` | §§ 316 bis 318, Übergangsartikel | stimmt |
| `erfasst` (Uebergang317) | Übergangsartikel | Abweichung K2-9 |
| `zuschlagErstBeiRueckstandsausweis` | Übergangsartikel | K3-4 |
| `abBeitritt` | Art 8 Z 28 | Rechnung stimmt, Text K4-5 |
| `verzinsungsbeginn205`, `paragraf214e`, `alteZweiwochenfrist`, `altes188`, `antragAbs12Rechtzeitig`, `anbringenBeiAlterBehoerde`, `verfuegungUnwirksam`, `neuBeiAnhaengig1993`, `paragraf209Ab`, `landes209Ab`, `zaehltBeiZusammenrechnung`, `neues188lit_c`, `neues14Abs2`, `altes240Abs2`, `verzinsungAb205a`, `altes293c`, `paragraf262Anwendbar`, `neues188lit_d`, `pilotFortsetzen`, `satzungsaenderungBeachten`, `uebermittlungBis2020`, `paragraf205cAnwendbar`, `abfrageAb`, `paragraf27aAnwendbar`, `finanzamtOesterreichStatt`, `landesBegünstigungBleibt`, `landesFristGiltNeu`, `landesAltrechtWeiter` | §§ 323, 323a, 323b | stimmt |
| `erfasst` (Uebergang323) | §§ 323, 323a | Abweichung K2-8 |
| `stelle38` | § 323 Abs 38 | unvollständig, K3-2 |
| `automatenregelGilt` | § 323 Abs 45 Satz 3 | Zeitregel stimmt, Aussage zu weit (K1-4) |
| `fehlendImAntrag` | § 303 Abs 2 | stimmt |

## Werkzeuge

* Stellenprüfung streng (acht Module): 236/236 Absätze, 467/467 Sätze, 0 Fehler.
* Hinweisprüfung: 0 Fehler. Kernlogik: 0 harte Verstöße, 11 Warnungen (wie Bestand). Zitat-Gate: 1494 Fehlzitate (Bestand 1581). Zitatprüfung je Modul (offline, nur Normtexte): OK. Quellenprüfung ohne Selbsttests: OK.
* Satznamen: neue Doppelungen, siehe K4-1.
* `site/build.py`: nur eine Gruppe ergänzt, keine verloren.

## Nicht geprüft

* Verordnungen nach § 323c Abs 5 (frühere Fassung) im BGBl. II: Die Volltextsuche im RIS schlug fehl (Serverfehler), die Titelsuche brachte nichts Einschlägiges. Nicht authentisch durchgesehen.
* Kein Build, keine Mutation, kein Gate; Beweise und Beispiele nicht ausgeführt.
* OGH und BFG nicht abgefragt; VfGH G 14/2024 und G 8/2024 und die meisten Entscheidungstexte nicht gelesen.
* § 118 Abs 3, 5, 5a, 6 nicht im Einzelnen.
* VwGG/VfGG zum Kostenersatz nicht am Text.

## Erledigung

Am Normtext nachgesehen; alle bearbeiteten Befunde haben getragen. K3-6 ist wie vereinbart nicht bearbeitet.

* **K1-1, K2-1, K3-5:** `akt300` neu geordnet. Die Vorlageerinnerung zählt wie die Vorlage (früherer Tag), auch für die
  Zustimmung; neues Feld `Beschwerdestand.erledigtAm` beendet die Sperre (am Tag der Erledigung `offen`); eine
  Beschwerdevorentscheidung nach der Vorlage ist `nichtig`, `bveUnberuehrt` bleibt für die Sperre allein nach § 262
  Abs 2 bis 4.
* **K1-2:** `nachforderungszinsenEntfallen` und `gutschriftszinsenNichtFestzusetzen` getrennt.
* **K1-3:** `Gutschrift.gleichzeitigMit` (Tag der Selbstberechnung oder Beantragung) statt `gleichzeitigNoetig`.
* **K1-4:** Frage, Satz und Seite nennen die Umsatzgrenzen und rechnen mit `AufzeichnungenUndKasse.erstmalig`; die
  Belegpflicht steht getrennt. Der Docstring von `automatenregelGilt` betrifft nur den zeitlichen Beginn.
* **K2-2, K2-3:** `untersuchungsgebuehr` verlangt `nach314`; `kostenpflichtig314` hat den Eingang
  `verbrauchsteuerOderMonopol`.
* **K2-4:** `zahlungsfristBis` und `stundungZuBewilligenBis` haben einen Insolvenzeingang (bei Abs 11c ohne Wirkung);
  die wörtliche Lesung von Abs 11b Satz 2 ist als Annahme ausgewiesen.
* **K2-5:** `laengstens` gibt für Phase 1 den Endtag, für Phase 2 die Monatszahl zurück.
* **K2-6:** `frist302` rechnet Verjährung samt § 209a und § 302 Abs 2 lit a über `BAO.Berichtigung293`; neue Felder
  `antrag209a` und `andereAusnahme`.
* **K2-7, K4-2:** `site/befunde.md` berichtigt. Zum Kostenersatz am Text gelesen: §§ 47 ff VwGG (Aufwandersatz), § 88
  VfGG (Kosten können auferlegt werden).
* **K2-8:** `neufassung2003Gilt` erfasst unerledigte Berufungen und Devolutionsanträge; `aussetzungLandNeu2010` nimmt das
  Land.
* **K2-9:** `antrag240Abs6` nach dem betroffenen Jahr.
* **K3-1:** Die Ziffern mit unbenanntem Inkrafttreten sind gerechnet, der Tag ist Eingabe; dazu auch Art 5 Z 1, der
  dasselbe Muster hat. Art 2 (`NOR12160473`) Z 2 bleibt Marke: Die Regel hat keine Voraussetzung, es gibt nichts zu
  rechnen.
* **K3-2:** `erledigung38`, `wirktGegenueberBfg` (Satz 1 und 2).
* **K3-3:** `ratenAbs12` mit `antragWeitere`.
* **K3-4:** `zuschlagErstBeiRueckstandsausweis` nimmt den Geltungsbeginn und sagt davor nichts (`none`).
* **K4-1:** Satznamen eindeutig (Präfixe `bao308_`, `bao312_`, `bao317_`, `bao323c_`; Frage `frage_wiedereinsetzung_abgaben`).
* **K4-3, K4-4:** Fragen berichtigt, Beispiel auf Werktage gelegt.
* **K4-5:** Docstrings berichtigt. **K4-6:** VfGH E 1801/2022 in `Aufhebung299` genannt.

**Doppelungen:** § 323 Abs 75 rechnet `Verzinsung205a.ustAnwendbar`, Abs 29 `beginn205a`; die Datumstabelle des § 323c
Abs 13 steht in `Coronarecht323c.stundungszins` (`stundungsSatzBp` ruft sie auf); Abs 15 rechnet
`Saeumnis.ohneZuschlagCovid`; Abs 1 rechnet `Coronarecht323c.unterbrochenTage` (`Beschwerdewirkung254` ruft ihn auf);
§ 302 wie bei K2-6. Dazu entfallen die vereinfachten Stundungszinsen in `Saeumnis` (es bleibt
`Verzinsung205a.stundungszinsen`; im Fallbeispiel 96,12 statt 96,16 Euro). `Saeumnis.szSumme` und
`Zahlungsfolgen.zinsen` wenden die Pandemie-Ausnahmen selbst an.

**Zusatz:** `einProzent` rundet nach § 204 Abs 1 ab einem halben Cent auf; der Satz über die Höchstsumme heißt jetzt
`sz_vier_prozent_bis_auf_rundung`. § 238 Abs 1 Satz 2 und § 217 Abs 10 Satz 2: kein falsches Ergebnis gefunden, nichts
geändert. Ergebnisänderungen stehen in `CORRECTIONS.md`.

**Offen:** K3-6; Verordnungen nach § 323c Abs 5 alter Fassung (zwei Websuchen ohne Treffer, Bundesgesetzblatt nicht
durchgesehen). Im RIS-Text von § 323c Abs 11a und 11b steht »31. Mai 2021 2021«.

### Mutation

`mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen in zehn Modulen: 459 Mutanten, 417 gültig, 372 getötet,
45 überlebt, 42 ungültig (Fehler in einer Definition). Gegen die überlebenden echten Lücken kamen Beispiele dazu
(`bao323c_weitere_grenztage` in `Coronarecht323c`, je ein Grenztag in `bao300_vorlageerinnerung` und
`bao317_sonderregeln_beispiele`). Nach einem zweiten Lauf über die betroffenen Definitionen bleiben 14 Überlebende, alle
gleichwertig:

* `unterbrochenTage` (3): eine spätere Schwelle nach dem 16. März 2020 ändert nichts, weil der letzte Tag der Frist nie
  vor dem Ereignis liegt.
* `neuerLetzterTag` (1): der 0. Mai ist der 30. April.
* `zahlungsfristBis`, `stundungZuBewilligenBis` (6): die obere Grenze für das Stundungskonto deckt der zweite Zweig ab;
  eine Insolvenz am 30. Juni 2021 ergibt in beiden Zweigen den 30. Juni.
* `beendigungszeitpunkt` (1): am Tag des Inkrafttretens sind beide Ergebnisse derselbe Tag.
* `neufassung2003Gilt` (1): ‚ab 1. Jänner 2003‘ und ‚nach dem 31. Dezember 2002‘ sind dieselben Tage.
* `zinsen` (2): 182 mit 181 oder 183 rundet gleich.

`zeit302` hat keinen gültigen Mutanten.
