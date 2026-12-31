# Review: Salzburg ab 1. Jänner 2027 (LGBl. Nr. 133 und 142/2026; 131, 134, 139, 141)

Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden die Kundmachungen, die alten und
neuen Fassungen und die Gesamtfassung des Fischereigesetzes gelesen und die Fragen ohne Beweise beantwortet, danach die
Änderungen verglichen. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Die fünf Antworten in `Fragen/SalzburgNovellen2027.lean` decken sich mit der eigenen Lösung. Ein
Widerspruch (Klasse 2), eine zu weit gehende Wirkungsangabe (Klasse 3), kleinere Unschärfen (Klasse 4).

## Funde

### Klasse 2

**1. `SbgFischG/Eignung.lean`, `jahreskarteGueltig` (Zweig `januarNachlauf`, Zeile 319 f.): Nachzahlung nach Jahresende trägt den
Jänner mit `ja`.** Der Zweig prüft `jahrAusgelassen k (tag.jahr - 1)`, also nur die Jahre vor dem Vorjahr. Ob das Vorjahr
selbst rechtzeitig bezahlt wurde, prüft er nicht. Nachgerechnet mit einer Karte ab 2026, Umlage 2026 am 5. 1. 2026, Umlage
2027 erst am 10. 1. 2028:

* 1. 6. 2027: `nein` (richtig, nichts bezahlt);
* 15. 1. 2028, ohne Zahlung für 2028: `ja`;
* 15. 1. 2028, zusätzlich mit Zahlung für 2028: `offen`.

Eine zusätzliche Zahlung macht die Antwort also schlechter, und das `ja` widerspricht dem Docstring (ob eine Karte nach
einem ganzen Jahr ohne Zahlung durch spätere Zahlung wieder gilt, ist offen). Vorschlag: im Nachlauf-Zweig
`jahrAusgelassen k tag.jahr` verwenden und dieses Beispiel aufnehmen.

### Klasse 3

**2. § 17 Fischereigesetz ist nicht ohne Wirkung (`SbgFischG/Eignung.lean`, Kopf Zeile 82 und `eignungSbg`;
`SbgFischG/Novelle2027.lean`, Zeile 27).** LGBl. Nr. 133/2026 Z 8.2 ersetzt in § 17 Abs 2 die Z 2 bis 4 durch zwei neue Ziffern.
Die bisherige Z 2 (in einem anderen Bundesland nach einem Ausführungsgesetz abgeschlossene Ausbildung zum Facharbeiter oder
Meister in der Fischereiwirtschaft) entfällt. `eignungSbg` nimmt genau diesen Fall weiter über `anerkannt` an („anerkannte oder
abgeschlossene Qualifikation“, Zeile 249) und antwortet auch für Tage ab 2027 `ja`. Außerdem nennen Abs 1 Z 2 und 3 nur noch
Zeugnisse nach dem LFBAG 2024. Ob ein Zeugnis nach der LFBAO 1991 weiter genügt (`some .facharbeiter`, heute `ja`), sagt die
Novelle nicht; Übergangsrecht im LFBAG 2024 wurde nicht geprüft. Die Angabe „keine Änderung der Rechnung“ ist so nicht belegt.
Vorschlag: Docstring und beide Köpfe richtigstellen und den entfallenen Fall ab 2027 nicht mehr als `ja` ausgeben (eigene
Eingabe oder `offen`).

### Klasse 4

3. `SbgLTWO/Wahlrecht.lean`: `waehlbar` kennt den neuen Ausschluss durch Widerruf (§ 37 Abs 2 Satz 2) nicht. Die Eingabe
   `urteile` ist ausdrücklich „ohne Widerruf der Nachsicht“, der neue Abschnitt „Fassung ab 1. Jänner 2027“ sagt aber nicht,
   dass `waehlbar` ihn neben `ausschlussNachWiderrufEingetreten` nicht berücksichtigt. Ein Satz im Kopf genügt.
4. `SbgFischG/Pacht.lean`: `nachreichungRechtzeitig` (Zeile 193) spricht im Docstring noch davon, den Bewirtschafter bekannt
   zu geben, was ab 2027 entfällt. `unterpachtPruefung` (Zeile 215) gibt für 2027 bei juristischer Person mit
   `bewirtschafter = false` `nein`. Vertretbar, wenn `false` heißt „es wird keiner bestellt“ (§ 4 Abs 2 lit c), nicht aber, wenn
   er nur beim Vertragsschluss noch fehlt (§ 4 Abs 4 neu, § 8 Abs 2: vier Wochen). Das sollte der Docstring sagen.
5. Die neuen Vier-Wochen-Fristen (Bewirtschafter bestellen und anzeigen) stehen nicht auf `site/fristen.md` oder
   `site/meldepflichten.md`. AGENTS.md verlangt die Zeile oder eine Begründung im Paketbericht.
6. In `Eignung.lean` (Zeile 78) und `Fischkarte.lean` steht die Überschrift „Fassung ab 1. Jänner 2027“ ohne Leerzeile direkt
   hinter dem vorigen Aufzählungspunkt.

## Geprüfte Punkte ohne Fund

* **Alte Regeln ab 2027:** `verstaendigungRechtzeitig`, `spaetestensAmVortag` und `unwirksamErklaerbar` geben für 2027 `none`;
  `jahreskarteGueltig` rechnet neu. In `SbgPFG` ist die Wertsicherung für 2027 und 2028 schon ausgesetzt. Die gerechneten
  Stellen in `SbgJagdG`, `SbgLVBG`, `SbgBezGrenz`, `LandesAbg/JagdFischerei.lean` und zur Landesverfassung werden von den
  Novellen nicht berührt. Offen bleibt nur Fund 2.
* **Konsolidierter Text von § 24 (`LSB40032293`):** bestätigt. Abs 6 endet in Text- und HTML-Fassung nach „gelten sinngemäß.“;
  der letzte Satz laut LGBl. Nr. 133/2026 Z 14.3 fehlt.
* **Lesarten:** Jänner 2027 mit der Zahlung für 2026 `offen`; Schriftform und Nachweis auch im Notstand; Anzeigefrist ab der
  Bestellung; Widerruf nur über sechs Monaten sicher `ja`. Alle vertretbar und benannt.
* **Grenztage:** 28 Tage ab 2. 3. 2027 (30. 3.), Fristende am Samstag und am Ostermontag, sechs Wochen mit Ende am
  Karsamstag (`offen` bis Ostermontag) stimmen mit der eigenen Rechnung.
* **131, 134, 139, 141:** Die Angaben stimmen. 139 ändert das Bezügegesetz 1998, nicht das gerechnete von 1992; 134 berührt
  keine gerechnete Bestimmung (LBG erst ab 1. 7. 2027); 141 betrifft 2027 und 2028 und ist berücksichtigt.
* **Prüfblatt:** Die Zeilen „§ 16 Abs 1a, 2, 5“, „§§ 28, 29, 31 bis 35 …“ und „134“ stimmen. Die Sammelzeile mit § 17 als „keine“
  stimmt nicht (Fund 2). Die Abfrage VwGH zur Norm „FischereiG Slbg 2002“ ergab erneut 0 Rechtssätze.
* **Bau:** Die Fragen-Datei samt Abhängigkeiten baut mit `--wfail`. Das ganze Gate wurde in diesem Review nicht ausgeführt.

## Erledigung

1. Behoben: Der Nachlauf-Zweig prüft `jahrAusgelassen k tag.jahr`; Beispiel zum Jänner 2028 ergänzt.
2. Behoben: `eignungSbg` hat die Eingabe `nurBisher` (Nachweis nur nach der bisherigen Fassung): bis 2026 `ja`, ab 2027
   `offen`, weil das Übergangsrecht im LFBAG 2024 nicht geprüft ist. Köpfe und Grenzbeispiele angepasst.
3. Behoben: Satz im Kopf von `SbgLTWO/Wahlrecht.lean`.
4. Behoben: Docstrings von `nachreichungRechtzeitig` und `unterpachtPruefung`.
5. Die Übersichtszeilen zu den neuen Pflichten werden mit dem Beitrag als fertige Zeilen übergeben, nicht hier eingetragen.
6. Behoben.
