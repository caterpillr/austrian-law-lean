# Review FSG Paket 5 (§§ 24 bis 33, Commit 71c3ccd7d gegen 1bb72217b)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

**Ergebnis: nicht mergen, bevor die K1 behoben sind.** K1: 2, K2: 9, K3: 6, K4: 7. Falsche Ergebnisse und Fragen stehen zuerst.

## K1: falsche Ergebnisse

### K1-1 Baum: Entzug wegen Krankheit über 18 Monate endet in „Antrag“ oder „Ja“
`AustrianLawLean/FSG/DiagrammFuehrerscheinZurueck.lean:71` (`fragLang` „War die festgesetzte Dauer länger als 18 Monate?“), ebenso `site/dot/fsg-zurueck.dot`; `FSG/EntziehungEnde27.lean` (`dauerUeber18` kennt nur Monate und Wochen).
§ 25 Abs 2: „… ist die Dauer der Entziehung … für die Dauer der Nichteignung festzusetzen.“ § 27 Abs 1 Z 1: „nach Ablauf einer Entziehungsdauer von mehr als 18 Monaten“.
Fall: Entzug für die Dauer der Nichteignung, gesund erst nach 24 Monaten. Es wurde keine Zahl festgesetzt, also „nein“; „durch späte Erledigung?“ „nein“; Ergebnis „Stellen Sie den Antrag“ bzw. „Ja“. Der selbst zitierte Rechtssatz VwGH 2003/11/0061 verlangt die Feststellung, ob die Eignung vor Ablauf der Frist des § 27 Abs 1 Z 1 wiedererlangt wurde.
Vorschlag: Frage auf die tatsächliche Dauer bei Entzug wegen Krankheit erweitern (eigener Zweig, „Ja, länger“ → erloschen bzw. „Nicht sicher“); Grenzfall im Modell und im Text unter dem Bild.

### K1-2 Tourist: „ja“ weit nach sechs Wochen
`FSG/AndereDokumente32.lean:198` `touristDarfFahren`. § 33 Abs 3 Satz 2: „… in Verbindung mit der Bestätigung der Anzeige gemäß § 14 Abs. 3 auf die Dauer von sechs Wochen.“
`.ja`, wenn `tag ≤ anzeige + 42`, ohne zu prüfen, dass die Anzeige vor der Ausstellung liegt. `touristDarfFahren true ⟨2026,11,1⟩ ⟨2026,10,1⟩ ⟨2026,12,10⟩` = `.ja`, zehn Wochen nach der Ausstellung. Der Doc-Text sagt, das Modell antworte nur, wo beide Zählungen übereinstimmen; hier tun sie das nicht.
Vorschlag: `.ja` nur, wenn `tag ≤ min(anzeige, ausgestellt) + 42`; Test mit Anzeige nach Ausstellung.

## K2: unehrliche Typen, Umkehrschlüsse, Widersprüche

### K2-1 Baum und Befund nennen das Verkehrscoaching nicht
`DiagrammFuehrerscheinZurueck.lean:70`: „alles Angeordnete erledigt (Nachschulung, Gutachten, Stellungnahme)?“; `site/befunde.md:453` nennt dieselben drei.
§ 24 Abs 3 Schlussteil Satz 10: „Wird das Verkehrscoaching nicht innerhalb dieser Frist absolviert, hat die Behörde die Lenkberechtigung bis zur Befolgung der Anordnung zu entziehen.“ Ebenso fehlt die neue Fahrprüfung (Abs 4 Satz 3). Wer nur das Coaching versäumt hat, kann die Frage bejahen.
Vorschlag: „Nachschulung, Coaching, Gutachten, Stellungnahme, angeordnete Prüfung“.

### K2-2 Ausfolgung ohne die Voraussetzung des Abs 3a
`FSG/EntziehungEnde27.lean:225` `ausfolgung` (und Baum). § 24 Abs 3a: „Vor der Wiederausfolgung … hat der Betreffende jedoch alle bereits angeordneten Maßnahmen und Untersuchungen zu absolvieren. Maßnahmen oder Untersuchungen, die anzuordnen gewesen wären, … sind von der Behörde anzuordnen und ebenfalls zu absolvieren.“
`Massnahmen24.vorRueckgabeErfuellt` rechnet das, ist aber nicht angeschlossen; `ausfolgung` gibt `.auszufolgen`.
Vorschlag: Feld in `Stand` oder ausdrücklich in `entziehungVorbei`-Doc und Modulkopf; im Baum erwähnen.

### K2-3 Internationaler Wiener Führerschein vor dem 1. September 2026: `offen` statt `nein`
`FSG/AndereDokumente32.lean:158`; Modulkopf „gibt das Gesetz keine Übergangsregel“.
Vorfassung (NOR40216167, Stand 31. 8. 2026), Abs 1: „Die Gültigkeit des internationalen Führerscheines erlischt ein Jahr nach dem Tag der Ausstellung.“ Für `tag` vor dem 1. September 2026 ist die Antwort nach Ablauf des Jahres also „nein“: ausgestellt 1. 1. 2024, Tag 1. 6. 2025 → Modell `offen`. Offen ist höchstens, ob die neue Fassung ein älteres Dokument ab 1. September 2026 wieder erfasst. Der Kopf sagt zudem „Gerechnet wird … § 33 Abs 1 ab dem 1. September 2026“, die Funktion antwortet aber auch für früher mit `ja`/`nein`.
Vorschlag: `tag < stand2026` eigens behandeln (nach einem Jahr `nein`, oder durchgehend `offen` und den Kopf so lassen).

### K2-4 Sätze 6/7 und 8 treffen zusammen: eine Seite still gewählt
`FSG/EntziehungAusland30.lean:148` `erwerbsfolge`: bei Wohnsitz hier, nicht im Ausstellungsstaat, während des Entzugs → `.entziehungOhneDauer`. Satz 7: „In diesem Fall ist die Lenkberechtigung bis zu jenem Zeitpunkt zu entziehen, zu dem die bereits angeordnete Entziehungsdauer endet.“ Der Text klärt das Verhältnis nicht (so auch der Kopf); AGENTS.md verlangt dann `offen`. Materialien zu Satz 8 wurden in diesem Review nicht gelesen.
Vorschlag: eigener Ausgang `offen`; Test `⟨true,false,true⟩` (fehlt).

### K2-5 Kopf und Code widersprechen sich zu § 30 Abs 1
`EntziehungAusland30.lean:8` „Abs 1 ab dem 19. Jänner 2013“; `massnahme` (Zeile 73) verwendet für beides 1. September 2019. Ein Lenkverbot 2015 ist `offen`.
Vorschlag: Kopf berichtigen oder Stichtage trennen.

### K2-6 § 41 Abs 14: `offen`, wo der Text zwei Jahre nennt
`FSG/Massnahmen24.lean:238` `vorfallVierJahre`, Kopf Zeile 48. Satz 2: „Für Delikte, die vor dem 1. September 2021 begangen wurden, ist für die Fristberechnung … (§ 24 Abs. 3 Z 2, …) die bis 1. September 2021 geltende Frist von zwei Jahren anzuwenden.“ Frühere Z-4-Übertretung 1. 1. 2021, neue 2. 1. 2023: Modell `offen`. Lesart „frühere Tat vor dem Stichtag → zwei Jahre → nein“ liegt nahe; wird sie nicht gewählt, muss der Grund dastehen (welches „Delikt“ gemeint ist), statt „zwei oder vier ist offen“. Für Z 3 (Gutachten) nennt Satz 2 die Bestimmung nicht; Satz 1 verweist auf das alte Recht, das weder eine Z-3-Nachschulung noch ein Z-3-Gutachten kannte (§ 24 Abs 3 Fassung 31. 8. 2021, gelesen). Ob eine Z-3-Tat vor 2021 heute als „erste“ zählt, ist zu begründen.

### K2-7 Mitarbeit unterlassen: ohne Fristablauf `false`
`Massnahmen24.lean:357` `entziehenBisBefolgung .nachschulungProbe` und `.stufe` verlangen `fristAbgelaufen`. Satz 5: „… die Anordnung der Nachschulung nicht befolgt oder die Mitarbeit bei dieser unterlassen …“ (Satz 6 ebenso). Fehlende Mitarbeit während laufender Frist ergibt `false`.
Vorschlag: eigene Eingabe `mitarbeitUnterlassen`.

### K2-8 Entscheidungsfrist: freier Tag ohne Beleg nicht verschoben
`EntziehungEnde27.lean:57, 251`. Einlangen 30. 11. 2026 → 28. 2. 2027 (Sonntag). § 33 Abs 2 AVG verschiebt das Ende einer Frist auf den nächsten Werktag; dass er für Entscheidungsfristen nicht gilt, ist weder belegt noch als Lesart gekennzeichnet (AGENTS.md: dann beide Enden, dazwischen offen). Frühjahr 2020 (COVID-19-VwBG) ist ebenfalls nicht behandelt; Wortlaut in diesem Review nicht abgerufen.

### K2-9 Frage Moped: „jedenfalls kein Mopedauto“
`AustrianLawLean/Fragen/FuehrerscheinEntzug.lean:40`: „Ihr B-Führerschein ist entzogen … Nein, jedenfalls kein Mopedauto.“ § 24 Abs 1: „es sei denn es handelt sich 1. um eine Entziehung gemäß § 24 Abs. 3 achter Satz“ (fehlende Mehrphasenstufe, trifft gerade B). Das eigene Modell gibt dort `.nichtNachDieserRegel`. Falscher Alarm.
Vorschlag: „Ein Mopedauto ist dann verboten, außer der Entzug beruht nur auf einer versäumten Stufe der Mehrphasenausbildung.“ Außerdem nicht mit „Nein“ beginnen, wenn das Moped erlaubt sein kann.

## K3: fehlende Prüfung

* **K3-1 Zwei Wochen je Vormerkung in den Fällen des § 26.** § 26 Abs 1 Schlussteil, Abs 2 Z 7 und Abs 3 Schlussteil: „§ 25 Abs. 3 zweiter Satz ist … sinngemäß anzuwenden.“ `dauerAbs3` „Gilt außerhalb der Sonderfälle des § 26“ (`EntziehungEnde27.lean:94`), `FSG/Entziehung` und `StVO/Alkohol` rechnen die Verlängerung nicht. Sie wird für Alkohol- und Raserfälle nirgends gerechnet; zudem setzt `dauerAbs3` mindestens drei Monate, was dort nicht passt. Vorschlag: eigene Funktion für die Verlängerung, ohne Untergrenze, für beide Fälle.
* **K3-2 Kopf falsch: „Funktionen ohne Datum … für frühere Zeiträume geben sie keine Antwort“** (`Massnahmen24.lean:53`, `EntziehungEnde27.lean:54`, ebenso die beiden anderen Köpfe). Funktionen ohne Datum antworten immer (`mitentzogen`, `laeuftNoch`, `entziehenBisBefolgung`, `verbotVorAusfolgung`, `abzuliefern`, `bestaetigungGilt`, `touristDarfFahren` u. a.). Derselbe Fehler wie im Review von Paket 4 (K3-2).
* **K3-3 Satzname doppelt:** `fsg_verstaendigung` in `FSG/EntziehungEnde27.lean:274` und `FSG/Zuverlaessigkeit7.lean:383`.
* **K3-4 `laeuftNoch`:** `befolgtAm = none` heißt „nicht befolgt“; „nichts angeordnet“ lässt sich nicht ausdrücken und liefe ewig (Satz 4 setzt eine Anordnung voraus). Eingabe ergänzen.
* **K3-5 Fehlende Grenztests** zu K1-2, K2-4, K2-8 (Monatsende auf Sonntag).
* **K3-6 Übersicht Fristen:** Die drei Monate Entscheidungsfrist im Entziehungsverfahren (§ 29 Abs 1) sind alltagstauglich und fehlen.

## K4: Text

* `site/befunde.md:453`: „den es unter Umständen nur auf Antrag gibt“. § 28 Abs 1: immer „auf Antrag“.
* `Fragen/FuehrerscheinEntzug.lean`, `frage_null_neun`: „Bei einem zweiten Alkoholverstoß“ zählt nur § 99 Abs 1 bis 1b StVO (ab 0,8 Promille); „immer eine Nachschulung“ gilt „unbeschadet der Bestimmungen des Abs. 3a“, also nicht bei Alkoholabhängigkeit. Auch `nachschulungPflicht`, `coachingPflicht` und `gutachtenUndStellungnahmePflicht` sagen nicht, dass Abs 3a vorgeht.
* `frage_deutscher`: Antwort beginnt mit „Nein“ auf „Was gilt danach?“. Frage umstellen („Dürfen Sie mit dem deutschen weiterfahren?“).
* Baum, Blatt „ausländisch“: Auf „Wann bekomme ich ihn zurück?“ fehlt für Personen ohne Wohnsitz § 30 Abs 1 Satz 3 (bis zum Fristablauf oder bis zur Ausreise).
* `EntziehungEnde27.lean:40`: „Ein Entziehungsbescheid kann also als Mandatsbescheid ergehen“ steht nicht in Ra 2025/11/0121 L02; als Folgerung kennzeichnen.
* `EntziehungAusland30.lean` `zurueckbehaltenBis`: „je nachdem, was früher kommt“ ist eine Lesart von „oder“; so nennen.
* `site/befunde.md:455`: „keinen Weiterbetrieb mit dem ausländischen Papier“ ist schwer verständlich; „dürfen Sie mit dem ausländischen Führerschein nicht mehr fahren“; die praktische Prüfung über 18 Monaten fehlt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| reaktion | § 24 Abs 1 | stimmt |
| mopedauto | § 24 Abs 1 Schlussteil | stimmt (A1/A2-Fall als Lesart offen) |
| mopedAbsehenZulaessig | § 24 Abs 1 Schlussteil | stimmt |
| nurEinzelneKlassenZulaessig, mitentzogen, eintragungNoetig | § 24 Abs 2 | stimmt |
| nachschulungPflicht | § 24 Abs 3 Z 1 bis 3, Schlussteil Satz 1 | stimmt; Abweichung K2-6, Abs 3a K4 |
| coachingPflicht | Schlussteil Satz 1 | stimmt |
| gutachtenUndStellungnahmePflicht | Satz 3 | stimmt (Z 3, nicht Z 4) |
| anordnungFormgerecht | Satz 8 | stimmt |
| laeuftNoch | Satz 4 | K3-4 |
| entziehenBisBefolgung | Satz 5, 6, 10, Abs 4 Satz 3 | Abweichung K2-7 |
| klassenBeiFehlenderStufe | Satz 6, 7 | stimmt |
| abzusehen, vorRueckgabeErfuellt | Abs 3a | stimmt, nicht angeschlossen (K2-2) |
| gutachtenBeiBedenken | Abs 4 Satz 1, 2 | stimmt |
| untersagungEnde | Abs 6 Satz 1 | stimmt |
| dauerAbs3 | § 25 Abs 3 | stimmt für sich; K3-1 |
| sperreAuszusprechen, gesundheitEntziehungLaeuft | § 25 Abs 1, 2 | stimmt |
| erloschen*, mehrAls18 | § 27 Abs 1 | stimmt („mehr als“ 18) |
| nachVerzicht | § 27 Abs 2 | stimmt |
| ausfolgung, verbotVorAusfolgung | § 28 | Abs 1 und 2 stimmen; K2-2 |
| entscheidungsfristEnde | § 29 Abs 1 | K2-8 |
| rechtsmittelverzichtWirksam, zuVerstaendigen, abzuliefern, beginnAbAbnahme | § 29 | stimmt |
| massnahme, neuerFuehrerschein | § 30 Abs 1, 2 | stimmt; K2-5 |
| zurueckbehaltenBis | § 30 Abs 1 Satz 3 | Lesart (K4) |
| erwerbsfolge | § 30 Abs 2 Satz 6 bis 8 | K2-4 |
| feuerwehr*, duplikat, probeGrenzeEntfaellt, bestaetigungGilt | §§ 32a, 32b | stimmt |
| internationalAusstellbar, antragBeiBehoerde, touristAusstellbar | § 33 | stimmt |
| internationalGueltig | § 33 Abs 1 | K2-3 |
| touristDarfFahren | § 33 Abs 3 | K1-2 |

## Werkzeuge und Zitate

`stellen.py --streng`: 0 Fehler, 18 Warnungen (andere Gesetze). §§ 24 bis 33 ohne §§ 26, 30a, 30b vollständig genannt. `zitate.py` online für die vier Fachmodule: OK; offline: geänderte Dateien OK außer zwei Meldungen in `StVO/Geschwindigkeit.lean` (Zeilen 109/110, vom Paket nicht geändert). `zitate_gate.py`, `check_sources.sh --ohne-tests`, `hinweise.py` (0), `kernlogik.py` (0 harte Verstöße): OK. `doppelte-saetze.py`: K3-3 (`frage_fuenfzehn_jahre` stammt nicht aus diesem Commit). Alle neun Dokumentnummern stehen in `stand/`. `site/build.py`: nur Ergänzungen. `@nicht-modelliert`-Zeilen einzeln gelesen: tragen. CORRECTIONS.md: in Altmodulen nur Kommentare geändert.

Die 16 zitierten Rechtssätze wurden gelesen: Inhalt, Gericht, Geschäftszahl und ECLI passen (Ausnahme Folgerung bei Ra 2025/11/0121, K4).

## Rechtsprechung (12 Abrufe: 9 Suchen, 3 Texte)

* Zum offenen Erlöschen nach versäumter Nachschulung: VwGH 23. 5. 2003, 2002/11/0060 (Text): Die Ansicht, die Nichtbefolgung habe über § 25 Abs 3 aF zum Erlöschen geführt, wurde abgelehnt, weil die Anordnung nach KFG 1967 ergangen war. Für die heutige Fassung entscheidet das nichts; `offen` bleibt vertretbar, das Erkenntnis gehört aber in den Kopf.
* VwGH Ra 2023/11/0029 (Text): nach Befolgung aller Anordnungen Ende nach acht Monaten, nicht erloschen; nicht einschlägig.
* LVwG Tirol LVwG-2025/41/0861-17 (Text): nur Gesetzeswortlaut zu „erloschen“ gesichtet.
* Ohne Treffer in den Rechtssätzen: §§ 27/28 mit „Nachschulung“/„Alkoholabhängigkeit“, § 25 „Vormerkung zwei Wochen“, § 30 Satz 8. § 29 „drei Monate“: ein Rechtssatz (2005/11/0188), nicht gelesen.
* OGH, OLG, VfGH in diesem Review nicht abgefragt.

## Eigene Grenzfälle

§ 24: frühere Z 4 am 1. 9. 2022, neue am 1. 9. 2026 → Pflicht (stimmt). §§ 25/27: 18 Monate + 0 Wochen nein, + 2 Wochen ja (stimmt); Krankheit 24 Monate (K1-1). § 29: Einlangen 30. 11. 2026 (K2-8). § 30: Erwerb ohne Wohnsitz im Ausstellungsstaat während des Entzugs (K2-4). § 33: Anzeige nach Ausstellung (K1-2); Ausstellung 1. 1. 2024 (K2-3).

## Nicht geprüft

Kein Build, keine Mutation, kein Gate (Beweise nicht nachgerechnet). EuGH, Unionsrecht zu § 30 Abs 2 Satz 8, Materialien, Übereinkommen von Wien, Genf und Paris, COVID-19-VwBG, Webseiten-Darstellung.

## Erledigung

Alle 24 Befunde am Wortlaut geprüft. Umgesetzt, wenn nicht anders gesagt. Kein Gate, kein Vollbau; gebaut mit `--wfail` wurden die geänderten Module, ihre direkten Aufrufer und die Module des Diagramm-Exports.

* **K1-1:** Trägt. VwGH 2003/11/0061 (Erkenntnis gelesen): Die Entziehung für die Dauer der Nichteignung endet mit dem Wiedererlangen der Eignung; ist der Zeitpunkt nicht feststellbar, darf die Behörde in diesem Fall nicht von 18 Monaten ausgehen. Neu `dauerUeber18Gesundheit` und ein Zweig im Baum. Beispiel: Beginn 1. 1. 2026, wieder geeignet am 1. 1. 2028: erloschen; am 1. 7. 2027: nicht. Zeitpunkt nicht feststellbar: ‚Nicht sicher‘.
* **K1-2:** Trägt. `ja` nur, solange beide Zählungen laufen; nach beiden `nein`. Beispiel: Anzeige 1. 11., Ausstellung 1. 10. 2026, Tag 10. 12.: vorher `ja`, jetzt `offen`.
* **K2-1:** Trägt. Baum, Befund und Frage nennen Coaching und Prüfung. Beispiel: Wer nur das Coaching versäumt hat, beantwortet die Frage nach allem Angeordneten jetzt mit nein.
* **K2-2:** Trägt. `Stand` hat `angeordneteErledigt` und `abgeseheneNachgeholt`, `ausfolgung` gibt sonst `massnahmenOffen`. Beispiel: Dauer um, Antrag gestellt, Maßnahme offen: vorher `auszufolgen`.
* **K2-3:** Trägt. Alte Fassung (Stand 31. 8. 2026 gelesen) bis zu diesem Tag. Beispiel: ausgestellt 1. 1. 2024, Tag 1. 6. 2025: `nein` statt `offen`. Fristen-Seite ergänzt.
* **K2-4:** Trägt. Beides zugleich ist `offen`; eine Suche in den VwGH-Rechtssätzen zu § 30 ohne Treffer, Materialien nicht gelesen. Beispiel: Wohnsitz hier, nicht im Ausstellungsstaat, während des Entzugs: vorher Entziehung ohne Dauer.
* **K2-5:** Trägt. Stichtage getrennt: Lenkverbot ab 19. 1. 2013 (Fassung an diesem Tag gelesen), Entziehung ab 1. 9. 2019. Beispiel: Lenkverbot 2015.
* **K2-6:** Trägt teilweise. Für Z 4 nennt § 41 Abs 14 Satz 2 die Frage der erstmaligen Begehung ausdrücklich: Eine frühere Tat vor dem 1. 9. 2021 zählt zwei Jahre (**Lesart**, Gegenlesart im Kopf). Beispiel: Tat 1. 1. 2021, neue 2. 1. 2023: `nein` statt `offen`. Für Z 3 nennt Satz 2 die Bestimmung nicht und das alte Recht kannte die Pflicht nicht: `offen`, auch innerhalb von zwei Jahren (vorher `ja`). Kein vorhandener Baustein für § 41 Abs 14 gefunden.
* **K2-7:** Trägt. Neue Eingabe `mitarbeitUnterlassen` (Nachschulung des Probeführerscheins, fehlende Stufe). Beispiel: Frist läuft, Mitarbeit unterlassen: zu entziehen.
* **K2-8:** Trägt. Ende mit Verschiebung nach dem Muster von `VwGVG/Beschwerde` (Lesart); Fristen, die den 22. 3. bis 30. 4. 2020 berühren, `none`. Beispiel: Einlangen 30. 11. 2026: 1. 3. 2027 statt 28. 2.
* **K2-9:** Trägt. Antwort beginnt mit ‚Nicht unbedingt‘; Mopedauto verboten außer bei versäumter Stufe; Moped im Regelfall mit entzogen (§ 24 Abs 1: Die Behörde ‚kann‘ nur bei besonderen Gründen absehen, auch wenn AM nur über eine andere Klasse besteht).
* **K3-1:** Trägt. `verlaengerungWochen` ohne Untergrenze, von `dauerAbs3` benützt; `FSG/Entziehung`, `StVO/Alkohol` und `StVO/Geschwindigkeit` verweisen im Kopf darauf. Ihre Ergebnisse sind die Dauer ohne Vormerkungen, wie dort gesagt; keine CORRECTIONS-Zeile.
* **K3-2:** Trägt. Köpfe: Funktionen ohne Datum gelten für den heutigen Text.
* **K3-3:** Trägt. `fsg_entziehung_verstaendigung`.
* **K3-4:** Trägt. `laeuftNoch` hat die Eingabe `angeordnet`.
* **K3-5:** Grenztests zu K1-2, K2-4, K2-8 ergänzt.
* **K3-6:** Begründet weggelassen: Die Fristen-Seite nennt Fristen, die man selbst einhalten muss (‚Versäumt?‘). Die drei Monate binden Behörde und Gericht.
* **K4:** Alle sieben umgesetzt (Befunde-Seite, Fragen, Abs 3a in den Doc-Texten, Folgerung zu Ra 2025/11/0121 gekennzeichnet, Lesart zu § 30 Abs 1, Blatt ‚ausländisch‘).
* **Zusätzlich:** VwGH 2002/11/0060 im Kopf zum Erlöschen; VwGH 2005/11/0188 bei § 29 (verkürzte Frist nur im amtswegigen Entziehungsverfahren, nicht bei Einschränkung).

**Geänderte Signaturen:** `EntziehungEnde27.Stand` (zwei Felder), `Ausfolgung.massnahmenOffen`, `entscheidungsfristEnde` (Kalender, Ergebnis `Option Tag`), `Massnahmen24.laeuftNoch` (`angeordnet`), `entziehenBisBefolgung` (`mitarbeitUnterlassen`), `DiagrammFuehrerscheinZurueck.Lage` (zwei Felder).

**Offen:** siehe Paketbericht.

**Mutation** (`tools/mutiere.py -j 1`, nur die geänderten und neuen Definitionen):

| Modul | gültige Mutanten | getötet | überlebt |
|---|---|---|---|
| `EntziehungEnde27` | 41 | 40 | 1 |
| `Massnahmen24` | 25 | 25 | 0 |
| `EntziehungAusland30` | 17 | 17 | 0 |
| `AndereDokumente32` | 30 | 30 | 0 |
| `DiagrammFuehrerscheinZurueck` | 16 | 16 | 0 |

Der Überlebende vertauscht in `ausfolgung` die beiden Argumente von `vorRueckgabeErfuellt`, einer Und-Verknüpfung: gleiches Verhalten.
