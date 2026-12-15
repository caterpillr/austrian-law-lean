# Review: `site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`

Geprüft wurden alle Zitate, Dokumentnummern, Fassungsangaben und rechtlichen Aussagen in `site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md` gegen die gespeicherten RIS-Quellen in `sources/` (BRPG, Gesetzesnummer `10010064`), die Vorgaben aus `AGENTS.md` Abschnitt 8a (nur Belegtes, Wortlaut wörtlich, keine Aussage darüber, wie ein Gericht entscheiden muss) sowie `SKILL.md`.

## Verifizierte Teile (ohne Befund)

* **Alle sechs Fassungen von § 4 BRPG** (`sources/L6-par4-fassungsliste.html.txt` sowie `L1-par4-stammfassung-NOR12127300.html.txt`, `L6-par4-NOR12127787.html.txt`, `L6-par4-NOR40009435.html.txt`, `L6-par4-NOR40067461.html.txt`, `L6-par4-NOR40100903.html.txt`, `L5-par4-NOR40192070.html.txt`, `NOR40192070.txt`): Gesetzesnummer `10010064`, Anzahl der Fassungen (6), sämtliche BGBl.-Fundstellen, sämtliche NOR-Dokumentnummern (`NOR12127300`, `NOR12127787`, `NOR40009435`, `NOR40067461`, `NOR40100903`, `NOR40192070`), der Geltungszeitraum der Stammfassung (1. September 1997 bis 31. Dezember 1997) und der Wortlaut von § 4 Abs. 2 Z 3 stimmen in allen sechs Fassungen überein (in `NOR40009435` und `NOR40067461` verwendet das RIS-HTML lediglich typografisch `”` statt `“`, der Text ist identisch).
* **§ 3 Abs. 1 Z 3 und Abs. 2 BRPG** (`sources/NOR40192069.txt`, `sources/L5-par3-NOR40192069.html.txt`): Dokumentnummer `NOR40192069` und beide wörtlichen Zitate (`Lebende Fremdsprache: …` in Zeile 16; `Abs. 1 Z 4 und Abs. 3 Z 2` in Zeile 32) stimmen wortgleich.
* **§ 1 Abs. 1 BRPG in drei gespeicherten Fassungen**:
  * Stammfassung (`NOR12127297`, `sources/L2-par1-stammfassung-NOR12127297.html.txt`, `sources/L3-par1-heute.html.txt`): ohne Zifferngliederung, ein einziger Satz; Zitat in Zeile 22 (inkl. `Lehrabschlußprüfung`) stimmt wortgleich.
  * Fassung BGBl. I Nr. 118/2008 (`NOR40100901`, `sources/L3-par1-NOR40100901.html.txt`): Z 3 lautet wortgleich `mindestens dreijährige mittlere Schule,`.
  * Heutige Fassung ab 19. Februar 2026 (`NOR40275529`, `sources/NOR40275529.txt`, `sources/L3-par1-heute.html.txt`): Inkrafttretensdatum und Zitat in Zeile 18 stimmen wortgleich.
* **Nachbarziffern in § 4 Abs. 2**: Z 2 in der Stammfassung (`§ 3 Abs. 1 Z 1 bis 3`, `L1-par4-stammfassung-NOR12127300.html.txt`) und Z 4 in allen Fassungen (`§ 3 Abs. 1 Z 4`) stimmen wortgleich.
* **Keine Aussage darüber, wie ein Gericht entscheiden muss**: Der Text kennzeichnet den Schluss auf § 3 Abs. 1 Z 3 ausdrücklich als „mutmaßlich“ und als „Schluss aus dem Zusammenhang“.
* *Hinweis zum Umfang:* `AustrianLawLean/BRPG/Pruefung.lean` ist nicht Teil der geprüften Änderungen; die Beschreibung des Modells in Zeile 32 wurde daher nicht gegen Lean-Code geprüft.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / Aussagen über die Quellen hinaus

1. **`site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`, Zeilen 22 und 28 (`## Was ungereimt ist`, `## Aussage der Materialien`)**
   * **Behauptung:** „Seit BGBl. I Nr. 118/2008 gliedert § 1 Abs 1 in Ziffern, und Z 3 ist die mittlere Schule: Der Verweis geht seither auf das falsche Ziel.“ (Zeile 22) sowie „Die Fassungsliste von § 1 zwischen 2010 und 2026 wurde nicht Fassung für Fassung gelesen“ (Zeile 28).
   * **Quellenlage:** Laut der Fassungsliste in `sources/L3-par1-heute.html.txt` (Zeilen 46–52) lagen zwischen der Stammfassung (`NOR12127297`, gültig 01.09.1997–31.08.2000) und BGBl. I Nr. 118/2008 (`NOR40100901`, gültig 01.09.2008–31.08.2010) **zwei weitere Fassungen** von § 1:
     * `NOR40009433` (BGBl. I Nr. 52/2000, gültig 01.09.2000–28.02.2006)
     * `NOR40067458` (BGBl. I Nr. 91/2005, gültig 01.03.2006–31.08.2008)
   * **Warum Fund:** Keine dieser beiden Fassungen liegt in `sources/` vor. Die Quellen belegen daher nur, dass § 1 Abs. 1 in der Stammfassung (1997) keine Ziffern hatte und in der Fassung BGBl. I Nr. 118/2008 (`NOR40100901`) Ziffern mit Z 3 „mindestens dreijährige mittlere Schule,“ enthielt — nicht aber, dass die Zifferngliederung erst *seit* BGBl. I Nr. 118/2008 besteht. Zudem verschweigt der Transparenzhinweis in Zeile 28 („zwischen 2010 und 2026“) diese ungeprüfte Lücke zwischen 2000 und 2008 und suggeriert zu Unrecht eine lückenlose Prüfung bis 2010.

2. **`site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`, Zeile 26 (`## Aussage der Materialien`)**
   * **Behauptung:** Konkrete bibliografische Angaben und drei wörtliche Zitate aus dem Ausschussbericht `752 BlgNR XX. GP` (Unterrichtsausschuss, 5. Juni 1997, zu den Anträgen 459/A und 460/A): Entwurfswortlaut `(§ 1 Abs. 1 Z 3)` in § 4 Abs. 2 Z 3 und ein Satz ohne Ziffern in § 1 Abs. 1; Erläuterungen „Zu § 4“ sagten „zur Wahl zwischen schriftlicher und mündlicher Prüfung nichts; sie sagen nur: ‚Die Absätze 1, 2 und 4 orientieren sich an bewährten Regelungen für Externistenprüfungen.‘“; Allgemeiner Teil nenne „Schriftliche Klausurarbeit oder mündliche Prüfung in Lebender Fremdsprache im Niveau einer berufsbildenden höheren Schule.“
   * **Quellenlage:** In `sources/` ist weder der Ausschussbericht `752 BlgNR XX. GP` noch ein Auszug daraus gespeichert (`sources.txt` umfasst ausschließlich RIS-Normdokumente zu §§ 1, 3 und 4 BRPG).
   * **Warum Fund:** Sämtliche Tatsachenbehauptungen, die wörtlichen Zitate und die Negativaussage („sagen … nichts; sie sagen nur: …“) zu `752 BlgNR XX. GP` gehen über die gespeicherten Quellen hinaus und sind gegen `sources/` nicht verifizierbar. Bei der Formulierung „sie sagen nur: ‚Die Absätze 1, 2 und 4 …‘“ ist zudem ohne Volltext nicht abgesichert, ob „Zu § 4“ nicht zumindest zu Abs. 3 weitere Aussagen enthält.

3. **`site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`, Zeile 28 (`## Aussage der Materialien`)**
   * **Behauptung:** „Rechtsprechung: keine gefunden; die Frage ist eine des Verweises, nicht der Auslegung.“
   * **Quellenlage:** Weder liegt in `sources/` ein Protokoll der Rechtsprechungssuche vor, noch gibt es eine Quelle für die Einordnung im zweiten Halbsatz.
   * **Warum Fund:** Der Nachsatz „die Frage ist eine des Verweises, nicht der Auslegung“ ist eine unbelegte rechtliche Wertung über die Quellen hinaus. Ob und wie ein offenkundig fehlgehender Gesetzesverweis (Redaktionsversehen) zu korrigieren ist, ist im österreichischen Recht gerade eine Frage der Gesetzesauslegung und nicht jenseits der Auslegung angesiedelt.

4. **`site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`, Zeile 32 (`## Was das Modell tut`)**
   * **Behauptung:** „Zur zweiten Stelle des Issues (§ 3 Abs 2 mit „Abs. 1 Z 4 und Abs. 3 Z 2“) enthält diese Seite keine Aussage; sie ist nicht als Fehler zu führen.“
   * **Quellenlage:** `sources/NOR40192069.txt` belegt lediglich den Wortlaut von § 3 Abs. 2 (`Die Prüfung gemäß Abs. 1 Z 3 bzw. Abs. 1 Z 4 und Abs. 3 Z 2 entfällt …`), enthält aber naturgemäß keine Begründung dafür, ob diese Stelle ein Fehler ist oder nicht.
   * **Warum Fund:** Die Aussage widerspricht sich selbst und geht über die Quellen hinaus: Zuerst erklärt der Satz, die Seite enthalte zur zweiten Stelle „keine Aussage“, und trifft im unmittelbar folgenden Halbsatz ohne jede Begründung oder Quellenanalyse die Festlegung „sie ist nicht als Fehler zu führen“.

### Klasse 4 — Kleinere Unschärfen

1. **`site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`, Zeilen 7 (`kurz`) und 22 (`## Was ungereimt ist`)**
   * **Behauptung:** „Z 3 nennt ‚§ 1 Abs. 1 Z 3‘ (mindestens dreijährige mittlere Schule)“ (Zeile 7) bzw. „§ 1 Abs 1 Z 3 nennt eine Zugangsvoraussetzung, die mittlere Schule, und enthält keine Teilprüfung.“ (Zeile 22).
   * **Quellenlage:** In der seit 19. Februar 2026 geltenden Fassung (`NOR40275529`, `sources/NOR40275529.txt`) umfasst § 1 Abs. 1 Z 3 nicht mehr nur die mittlere Schule (lit. a), sondern auch lit. b („Schule nach einem vom zuständigen Bundesminister genehmigten oder erlassenen Organisationsstatut, mit deren erfolgreichem Abschluss zumindest eine Berufsberechtigung für ein aufgrund einer bundes- oder landesgesetzlichen Regelung erlassenes Berufsbild verbunden ist“).
   * **Warum Fund:** Während Zeile 18 die geltende Fassung 2026 korrekt mit lit. a und lit. b zitiert, verkürzen `kurz` (Zeile 7) und Zeile 22 den Inhalt von § 1 Abs. 1 Z 3 auf den Stand von 2008 („mittlere Schule“) ohne Hinweis auf lit. b.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 1

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 3, Nr. 1 (Ziffern „seit 2008“, Lücke 2000 bis 2008) | Aussage auf die gelesene Fassung `NOR40100901` beschränkt; die zwei ungelesenen Fassungen (`NOR40009433`, `NOR40067461`-Zeitraum: `NOR40067458`) sind genannt; Hinweis zu „2010 bis 2026“ ersetzt durch die Liste der gelesenen Fassungen. |
| Klasse 3, Nr. 2 (Ausschussbericht nicht in den Quellen) | Der Bericht wurde auf parlament.gv.at (Dokument 752 der Beilagen XX. GP) gelesen, das Review sieht nur RIS-Seiten. Die Seite nennt jetzt die Fundstelle und sagt, dass die Erläuterungen die des Initiativantrags sind. Die Wortlaute stimmen mit dem gelesenen Dokument überein; die Aussage „Zu § 4“ bezieht sich auf die dort abgedruckten Absätze. |
| Klasse 3, Nr. 3 („nicht der Auslegung“) | Nachsatz gestrichen; Rechtsprechung: „für diese Seite nicht abgefragt“. |
| Klasse 3, Nr. 4 (zweite Stelle, widersprüchlich) | Satz ersetzt: Die Seite entscheidet über § 3 Abs 2 nichts. |
| Klasse 4 (lit. b in Z 3) | `kurz` und Text nennen die heutige lit. b. |
