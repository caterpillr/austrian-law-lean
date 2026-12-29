# Nacharbeit zum Review Entscheidungsbäume Thema A (29. 12. 2026)

Zum [Review](2026-12-29-baum-a-review.md). Alle 31 Punkte wurden am Normtext geprüft. **Keiner ist abgelehnt**; K4-1 erledigt sich durch den Umbau.

## K1

1. **K1-1:** Die erste Frage trennt „Verwaltungsgericht“ und „Zivil- oder Strafgericht“; eigenes Blatt zu § 91 GOG, Stand-Eintrag `NOR12012887`.
2. **K1-2:** Der Bescheidbaum fragt zuerst, welches Rechtsmittel die Belehrung nennt; „Vorstellung“ führt zu zwei Wochen.
3. **K1-3:** Antwort „Klage beim Arbeits- und Sozialgericht“ mit eigenem zweiten Bild (vier Wochen, drei Monate; Modell `ASGG.Sozialklage67`, ASVG-Module unverändert).
4. **K1-4:** Kasten, Seite und Fristenzeile nennen „vor dem Fälligkeitstag beantragt“; Satz zeigt auch den Fall ohne Nachfrist.
5. **K1-5:** Kasten `svGanz` und Seite: Strafe nicht höher, aber Verfahrenskosten 10 %, mindestens 10 €.
6. **K1-6:** „Meist höchstens 90 €, manchmal mehr (Handy am Steuer: 100 €)“; Docstring von `VStG.hoechstbetrag` ergänzt.
7. **K1-7:** Frage „so lange weg, dass Ihnen von der Frist viel fehlt?“ mit sichtbarem „unklar“ (vom ersten Abholtag rechnen); bei der Ersatzzustellung „nicht mehr fast die ganze Frist?“. Ra 2020/01/0144 L02 am Dokument geprüft.
8. **K1-8:** § 62a VfGG gelesen. Der Kasten nennt den Parteiantrag nur „in manchen Verfahren“, zugleich mit dem Rechtsmittel.

## K2

1. **K2-1:** Erst „wenig Aussicht?“, dann Gefährdung; die Ausnahme `h` im Satz ist gestrichen.
2. **K2-2:** Kasten nennt fehlende Belehrung, offene Begründung und falsche Zustellung.
3. **K2-3:** Antwort „steht nichts oder unklar“ endet offen (binnen zwei Wochen handeln, nachfragen); andere Instanzenzüge unter „Nicht im Baum“.
4. **K2-4:** Kästen und Seite: manche Gesetze sehen es anders, Belehrung lesen; Punkt unter „Nicht im Baum“.
5. **K2-5:** Echte Gleichungen und Randtage für Bescheid, Strafzettel (anonym, Organ), Ersatzzustellung, Straferkenntnis nach 15 Monaten, Finanzamtfristen und Höchstgerichte; ungedeckte Weichen stehen in den Modulköpfen.
6. **K2-6:** „einmal verlängerbar“; „höchstens drei Monate“ auf der Seite nur für Verwaltungsbehörden.
7. **K2-7:** „Wahrscheinlich außer Kraft, wenn die Beschwerde rechtzeitig war und keine Zeiten abzuziehen sind“.
8. **K2-8:** „binnen zwei Wochen ab Erhalt der Niederschrift“, „Verlangt sie niemand …“.
9. **K2-9:** `devolutionAusgang` nimmt eine `Wertung`, neuer Ausgang `offen`.
10. **K2-10:** Verjährung mit „meist“ und den nicht mitzählenden Zeiten.
11. **K2-11:** Antwort „Finanzamt, Zollamt“; Gemeindeabgaben unter „Nicht im Baum“ auf beiden Seiten.

## K3

1. **K3-1:** Einbringungsstelle bei Straferkenntnis, VfGH, außerordentlicher Revision und Vorlageantrag ergänzt; Ort des Verfahrenshilfeantrags auf der Höchstgerichtsseite.
2. **K3-2:** Vorlageantragskasten und Seite: Aussetzung neu beantragen.
3. **K3-3:** „Haben Sie Beschwerde erhoben oder tun Sie das gleich mit?“
4. **K3-4:** Die vier Kästen sind sichtbar (`fragen3`). Neue Prüfung `Baum.offeneGezeichnet` im Baustein, angewandt in allen sechs Bäumen; sie fand einen fünften unsichtbaren Kasten (Höchstgerichte, „nachfragen“), ebenfalls behoben.
5. **K3-5:** Fristfragen nennen die mündliche Verkündung, wo sie zählt; Seitenpunkt beim Bescheid.
6. **K3-6:** Verordnung in der Grundrechtsfrage.
7. **K3-7:** Säumnis beim Finanzamt zählt auch ab der Pflicht zum amtswegigen Bescheid (Kasten und Seitenkopf).
8. **K3-8:** Kasten „Ohne Verständigung“ nennt den entfernten Zettel (§ 17 Abs 4); zuerst wird nach der Postvollmacht gefragt (§ 13 Abs 2).

## K4

1. **K4-1:** entfällt, die Frage gibt es nach dem Umbau nicht mehr.
2. **K4-2:** „Diese Übernahme wirkt zunächst nicht.“
3. **K4-3:** Klammer in `BVG.Beschwerde` gestrichen.
4. **K4-4:** Satz in `site/fristen.md` sagt, was nicht erfasst ist und was oben steht; `SOLL_REST` in `verify/test_uebersicht_fristen.py` nachgeführt.

## Außerdem

* Geändert wurde auch der übernommene Baustein `Grundlagen/Entscheidungsbaum.lean` (`alleBlaetter`, `istOffen`, `offeneGezeichnet`, Beispielsatz).
* Neues Bild `bescheid-klage` (in `tools/DotExport.lean` eingetragen).
* `SOLL_REST` kann beim Zusammenführen mit anderen Zweigen kollidieren.

## Ergebnis

* **Bau:** geänderte Module und die 65 davon abhängigen ohne Fehler. Kein Vollbau, kein Gate, kein npm-Bau.
* **Mutation** (`-j 1`): `devolutionAusgang` 6 gültige Mutanten, alle getötet (1 ungültig); `offeneGezeichnet`, `istOffen`, `alleBlaetter` 5 von 5 getötet. Keine Überlebenden.
* **Prüfungen:** alle 68 ohne Fehler; `stellen` 0 Fehler, 204 Warnungen. `stellen --streng` meldet Fehler in anderen Modulen und für BAO nur bestehende Warnungen, nichts zu den hier geänderten Dateien. `dot_export.sh --pruefen` stimmt. Bilder angesehen.
* **`vorpruefung.py`:** 6 Hinweise, unverändert. `satzname` (3): gleiche Kurznamen in verschiedenen Namensräumen, kein Konflikt. `uebersicht` (3): `urlFrist` und `urlFristVwG` sind Linkziele, `fristEndeRechnerisch` ist eine Rechenhilfe; keine neue Frist für die Übersicht.

## Offene Zweifel

* Der strenge Maßstab aus Ra 2020/01/0144 steht im Zusammenhang mit §§ 16 Abs 5 und 26a ZustG.
* Für den Parteiantrag nennt § 62a VfGG keine eigene Frist außer „aus Anlass“ des Rechtsmittels.
* Postvollmacht und § 17 Abs 4 ZustG stehen nur im Kasten, nicht im Modell.
* Beginn der Vorstellungsfrist: § 57 Abs 2 AVG nennt keinen; angenommen wird die Zustellung oder Verkündung.
* Verfahrenshilfe bei ordentlicher Revision beim Verwaltungsgericht: aus dem Zusammenhang gefolgert.
