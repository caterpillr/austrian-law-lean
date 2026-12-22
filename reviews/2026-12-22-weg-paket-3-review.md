# Review WEG 2002 Paket 3 (§§ 44–57), Commit ce9ecb01, 22. Dezember 2026

## Befunde

1. **Klasse 1, § 46 (`p46/t1`), VorlaeufigesWohnungseigentum.lean:292–299 (mit :315–319):** `innerhalbDreiJahre46` liefert ohne Fremderwerb (`.nochNicht`) und vor dem Beginn `.offen`, sodass `abstellplatz46` ohne Bedarfsobjekt nie `nein` ergibt (nachgerechnet: `.offen`). Richtig: Läuft die Frist nach § 46 noch nicht, ist sie auch nicht abgelaufen, also gilt die Beschränkung des § 5 Abs 2 („bis zum Ablauf von drei Jahren“) → `.ja`; die Beispiele :307–308 ändern sich mit (`.offen` nur bei unentschiedenem Naheverhältnis, und dort, soweit beide Lagen verschieden ausfallen).
2. **Klasse 1, § 56 Abs 1 Satz 1, SchlussUebergang.lean:152–155:** `verbindungGueltig56 .schuldrechtlich = .nein` behauptet die Ungültigkeit einer schuldrechtlichen Verbindung (Beispiel :160). Satz 1 mit RS0118466 erfasst sie nur nicht und sagt nichts über ihre Gültigkeit; richtig ist `.offen` bzw. ein Ergebnis „nicht nach diesem Satz“.
3. **Klasse 1, §§ 56/57, SchlussUebergang.lean:245–251:** `verbuecherungNachNeuemRecht ⟨2005,1,1⟩ = .ja` („müssen dem WEG 2002 entsprechen“), während `einverleibung57` für denselben Tag die Einverleibung auf Grund alter Urkunden „ungeachtet“ eines Widerspruchs zulässt (nachgerechnet). Der Docstring sagt „vorbehaltlich § 57“, die Funktion führt den Vorbehalt nicht; richtig wäre bis 31. 12. 2006 `.offen` oder eine Eingabe „Fall des § 57 Abs 1“.
4. **Klasse 2, § 52 Abs 3 (`p52/abs3`), VerfahrenGebuehren.lean:394–397:** `anrufung52` lässt den 16. 3. 2026 (Ende am Samstag, 14. 3.) `.offen`. Die vier Wochen des § 40 Abs 1 MRG sind eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist; § 126 Abs 2 ZPO, § 903 ABGB/Art 5 EuFrÜb rücken sie alle, die Projektregel (`Grundlagen.Fristende`, CORRECTIONS 18. 12.) ebenso. Richtig: `.ja` (offen höchstens am Karfreitag), Test :403 und Spannungstext :70–71 anpassen. Zusammen mit Befund 9b beheben, sonst geben zwei Funktionen verschiedene Antworten (`anrufung52` offen, `anrufungRechtzeitig` false).
5. **Klasse 2, § 46 und § 56 Abs 6, VorlaeufigesWohnungseigentum.lean:297–298:** Zwischen Jahrestag und gerücktem Ende `.offen`. Die drei Jahre des § 5 Abs 2 sind eine Sperrzeit (keine Handlung vor Ablauf); nach `Grundlagen.Fristende` (`Fristfunktion.zeitablauf`) und wie bei § 52 Abs 2 Z 4 Satz 3 im selben Paket rückt das Ende nicht. Richtig: ab dem Tag nach dem Jahrestag `.nein` (die Einordnung als Zeitablauf ist eine Annahme des Modells; wird sie hier nicht übernommen, braucht es eine Begründung im Kopf).
6. **Klasse 2, § 57 Abs 1 (`p57/abs1`) und § 54, SchlussUebergang.lean:106, :393–399:** `inkraft54 false` setzt „sonst alles“ auf den 1. 7. 2002, also auch § 57, obwohl § 57 Abs 2 voraussetzt, dass Abs 1 erst später in Kraft trat (und das Modell `inkraftAbs1` dort als Eingabe führt); `einverleibung57` ergibt auch für einen Antrag von 1999 `zulaessig` (nachgerechnet). Richtig: Untergrenze (Inkrafttreten des Abs 1 als Eingabe) und `inkraft54`-Docstring auf die Stammfassung beschränken.
7. **Klasse 2, § 52 Abs 2 Z 4 Satz 4, VerfahrenGebuehren.lean:288:** `zustellungGueltig52` gibt für jeden angebrachten Anschlag `.ja` (auch bei höchstens sechs Eigentümern oder ohne die Einzelzustellung nach Satz 5). Satz 4 sagt nur, dass Abreißen oder Beschädigen nicht schadet; richtig wäre eine Eingabe „sonst gültig zugestellt“ (Wertung) oder ein Name und Ergebnis, das nur diese Aussage macht.
8. **Klasse 2, § 56 Abs 12 Satz 2 (zweiter Teil), SchlussUebergang.lean:342–343:** `beschraenkungAnwendbar56` gibt jedem Wohnungseigentümer nach dem 30. 6. 2002 `.ja`, ohne die Lage des Abs 12 (Teilbegründung vor dem Stichtag; „einer solchen Eigentümergemeinschaft“) als Eingabe. Richtig: Eingabe `teilbegruendungVorStichtag`, sonst `.offen`. Ob der zweite Teil von Satz 2 an die „solche“ Gemeinschaft gebunden ist, ist Auslegung aus der Stellung im Absatz.
9. **Vorhandenes Modul `MRG/Verfahren.lean` (veröffentlicht, nicht Teil des Pakets; beide Meldungen des Autors bestätigt):**
   * **9a, Klasse 2, § 37 Abs 3 Z 9 Satz 3, :419–427:** `vertretungZulaessig .erste/.zweite .interessenvertreter false = none`, obwohl der Satz sagt „er ist zur Vertretung von Parteien in allen Instanzen befugt“. Richtig: `v = .interessenvertreter → some true` in jeder Instanz (wie `vertretung52`); `@key p37/abs3/z9/satz3` auch dort, Docstring anpassen, Fall in `vertretung_faelle` ergänzen. `vertretung52` kann danach entfallen oder delegieren. Kein veröffentlichter Satz wird falsch, nur das Funktionsergebnis für diese zwei Fälle (`some true` statt `none`).
   * **9b, Klasse 1, § 37 Abs 3 Z 15/16 (:438) und § 40 Abs 1 (:600–601):** 28 Tage ohne Verschiebung. Für Rekurs und Revisionsrekurs gilt nach § 23 Abs 1 AußStrG die ZPO über Fristen (ohne § 222), also § 126 Abs 2 ZPO: Ende an Samstag, Sonntag, Feiertag oder Karfreitag rückt. Für die Anrufung nach § 40 Abs 1 MRG führt jede in Betracht kommende Regel (§ 126 ZPO oder § 903 ABGB/Art 5) zur Verschiebung; strittig kann nur der Karfreitag (und bei § 903 allein der Samstag) sein, was nach Projektregel nur den Karfreitag offen lässt. Richtig: `rechtsmittelfristEnde` mit `Regel.zpo126` (Kalender als Eingabe), `anrufungRechtzeitig` mit `Fristende` (Wertung).
     Betroffen und **als Aussage falsch**: `rechtsmittelfrist_vier_wochen` (:504–506) beweist Enden am 29. 3. 2026 und 15. 3. 2026, beides Sonntage (richtig 30. 3. und 16. 3.); `anrufung_grenzen` (:619–621) beweist, dass die Anrufung am Montag, 30. 3. 2026, verspätet ist (richtig: rechtzeitig). Aufrufer außerhalb des Moduls: nur `WEG.VerfahrenGebuehren.anrufung52` (Befund 4). `rechtsmittelfristEnde` hat keinen Aufrufer; über den Verweis des § 52 Abs 2 (Z 15, 16) gilt es auch für WEG-Verfahren. Veröffentlicht in `site/module.md` (Zeile MRG/Verfahren nennt `rechtsmittelfrist_vier_wochen`). → Eintrag in CORRECTIONS.md nötig (beide Funktionen, beide Sätze). `zahlungsfristEnde` (§ 37 Abs 4, :468) rechnet ebenso ohne Verschiebung und sollte beim Beheben mitgeprüft werden (hier nicht geprüft).
10. **Klasse 2 (klein), § 47 Satz 2, VorlaeufigesWohnungseigentum.lean:346–359:** Ist der Tag des Ereignisses nach § 10 unbekannt (`.offen, .ab _`), ergibt sich `.offen` auch für einen Antrag vor dem Fremderwerb (nachgerechnet: Erwerb 1. 6. 2026, Antrag 1. 1. 2026), obwohl die Frist davor „jedenfalls nicht“ läuft. Richtig: bis zum Jahr ab Erwerb `.ja`.
11. **Klasse 4, § 56 Abs 13, SchlussUebergang.lean:359–370:** `Frage13.andere` („andere Rechte und Rechtsgeschäfte“) → `.ja`, obwohl „Im Übrigen“ die in Abs 1 bis 12 geregelten Fragen ausnimmt (etwa alte Beschlüsse, § 13b Abs 4 WEG 1975, Abs 9). Konstruktor-Docstring auf „nicht in Abs 1 bis 12 geregelt“ einschränken.

## Antworten auf die Zusatzfragen

1. **§ 44:** in Ordnung. Mehrheit aller Bewerber nach Köpfen (`mehrheitAller`), drei Lagen mit „oder“ als Aufzählung `Lage41`; Treuhänder-Zählung offen benannt. `nichtAnwendbar` (ohne Lage) neben `mehrheit41 .keine = .offen` ist vertretbar (verschiedene Ergebnistypen, gleiche Sache „Bestimmung greift nicht“).
2. **§§ 45–51:** Voraussetzungen und Inhalt des Statuts vollständig, alle gewidmeten Objekte richtig. „Jedenfalls nicht“: danach offen bzw. mit Lesart, vertretbar; Befunde 1, 5, 10. § 48 „insbesondere“: `nichtGenannt`, richtig. § 49: nur über die Dauer hinaus, sonst `nichtGeregelt`, richtig. § 51: Übergang ohne Naheverhältnisvorbehalt, richtig.
3. **§ 52:** Katalog Z 1–11 vollständig mit Ausnahme der Entgeltherabsetzung; Zuständigkeit ohne „ausschließlich“ richtig zurückhaltend; „mehr als sechs“, 30 Tage (30. Tag offen), erste gegen spätere Zustellung, Zusatzzustellung und Ersatzempfänger richtig (Befund 7); Vertretung je Instanz und Interessenvertreter („mehr als zwei“) richtig; Abs 3 nur Nutzwert, Verweis auf §§ 39, 40 (Befund 4); Ziffern 1, 6, 8, 10–19 und Abs 4 des § 37 MRG richtig.
4. **§§ 54–57:** Grenztage 30. 6./1. 7. 2002, 1. 1. 2003, 31. 12. 2006/1. 1. 2007, 31. 12. 1984/1. 1. 1985 stimmen; `gueltig57` richtig. Befunde 2, 3, 6, 8, 11. Keine Behauptung zum Inhalt des WEG 1975 gefunden.
5. Siehe Befund 9a/9b.
6. Umkehrschluss: Befund 2; Grenztag: keiner falsch; `nein` statt offen: Befund 2; zwei Funktionen, zwei Antworten: Befunde 3, 4; Wertung als Bool: `unterlagenVollstaendig52` und `einzelzustellungErfuellt52` nehmen feststellbare Tatsachen, unbeanstandet; Katalog ohne Rechtsfolge: keiner.

## Werkzeuge

* **stellen:** `41/41 Absätze, 97/97 Sätze zugeordnet; 0 Fehler, 0 Warnungen`. `@nicht-modelliert p56/abs14` trägt.
* **hinweise:** 0 Fehler, 5 × `rechtssatz-datum` (RS0048303, RS0118466, RS0125506, RS0118469, RS0118456): begründet, die Daten sind Stichtage bzw. Teil des Textes, keine Entscheidungsdaten. 14 Zitate geprüft.
* **mutiere:** nicht selbst gelaufen, laut Paketbericht 453 Mutanten, 416 gültig, 414 getötet, 2 gleichwertig überlebt, 37 ungültig; Sätze ohne brechenden Mutanten und Definitionen ohne gültigen Mutanten mit 8 gezielten Mutanten behandelt. Unbehandelte Zeilen: laut Bericht keine.

## Satz für Satz

Gelesen wurden Code und die Zitate im Modulkopf (Wortlautgleichheit prüft das Gate).

| § | Ergebnis |
| --- | --- |
| 44 | in Ordnung |
| 45 | in Ordnung |
| 46 | Befunde 1, 5 |
| 47 | Befund 10 |
| 48, 49, 50, 51 | in Ordnung |
| 52 | Befunde 4, 7 |
| 53 | in Ordnung |
| 54 | Befund 6 |
| 55 | in Ordnung |
| 56 | Abs 1: Befund 2; Abs 6: Befund 5; Abs 12: Befund 8; Abs 13: Befund 11; übrige in Ordnung |
| 57 | Befunde 3, 6 |

Rechtssätze im Volltext gegen den Code gelesen: RS0117554, RS0118450, RS0143819, RS0120286, RS0118456, RS0118469, RS0118466 (in Ordnung). Alle Module tragen den Schlusssatz.

## Eigene Mutanten

Keine. Stattdessen eine `#eval`-Probe (`/home/hsy/scratch/mut/weg3-review/Probe.lean`), die die Befunde 1, 3, 4, 6 und 10 bestätigt.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Gate, Vollbau, eigener Mutationslauf, Webseite; RS0122765, RS0108767, RS0123011, RS0048303, RS0125506, RS0125507, RS0123742 nicht im Volltext; nicht übernommene Entscheidungen; Materialien; Inhalt des WEG 1975/1948; Inkrafttretensdatum des § 57 im RIS-Dokument; die Vereinszweck- und Parteistellungsregeln nicht gegen Rechtsprechung.

## Behebung

Alle elf Befunde am Normtext nachgeprüft und behoben.

1. `innerhalbDreiJahre46`: ohne laufende Frist `ja`; `Beginn46.offen` trägt den Erwerbstag, `offen` nur nach dem Jahrestag.
2. `verbindungGueltig56 .schuldrechtlich` ist `offen` (Satz 1 erfasst sie nicht).
3. `verbuecherungNachNeuemRecht` nimmt Inkrafttreten des § 57 Abs 1 und den Fall des § 57; Satz `verbuecherung_passt_zu_einverleibung57`.
4. `anrufung52` ist `MRG.Verfahren.anrufungRechtzeitig`; 16. 3. 2026 ist `ja`.
5. Drei Jahre als Zeitablauf (Annahme im Kopf); `Begruendung.darfAbstellplatzErwerben` nimmt den Befund als Eingabe (‚höchstens drei Jahre‘, passt), `WEG.Frist` rechnet keine Dreijahresfrist.
6. `einverleibung57` nimmt `inkraftAbs1`; `inkraft54`-Docstring auf die Stammfassung beschränkt.
7. `zustellungGueltig52` nimmt `sonstGueltig` (Voreinstellung `offen`).
8. `beschraenkungAnwendbar56` nimmt `teilbegruendungVorStichtag` (Auslegung im Kopf).
9. 9a: `vertretungZulaessig` mit Interessenvertreter in allen Instanzen, `vertretung52` delegiert. 9b: `rechtsmittelfristEnde` (§ 126 Abs 2 ZPO), `anrufungRechtzeitig` und `zahlungsfristEnde` (§ 126 ZPO oder § 903 ABGB/Art 5, nur Karfreitag offen), `CORRECTIONS.md` ergänzt.
10. `antragsfrist47`: unbekanntes Ereignis, bis zum Jahr ab Erwerb `ja` (auch bei offenem Naheverhältnis).
11. Docstring `Frage13.andere` und `neuesRechtAufAltes13` eingeschränkt.
