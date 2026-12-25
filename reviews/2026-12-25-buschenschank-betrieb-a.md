# Review: Buschenschank-Betrieb, Burgenland, Kärnten, Niederösterreich und gemeinsame Fristen

Geprüft: `AustrianLawLean/BgldBuG/Betrieb.lean`, `KtnBuG/Betrieb.lean`, `NOeBuG/Betrieb.lean`,
`Buschenschank/Fristen.lean`, die Fragen dieser drei Länder in `Fragen/BuschenschankBetrieb.lean` und die
Kopfänderungen der drei `Ausschank.lean`. Maßstab: RIS-Texte, Fassung 25. 12. 2026. Antworten und Grenztage wurden
zuerst allein aus dem Gesetzestext bestimmt, dann mit dem Code verglichen. Nicht gebaut.

**Übereinstimmung an den Grenztagen:** Bgld § 8 Abs 3, Beginn Mo 15. 6. 2026: ohne Samstag 8. 6., mit Samstag 9. 6.
Ktn § 3 Abs 5, Meldung Mo 1. 6. 2026: Fristende 15. 6., Wirkung ab 16. 6. Die Fragen zu Zukauf (2 000 kg), Änderung
(offen), Pflichtpraktikum, warmen Würsteln, drei Limonaden und Weingarten seit 1966 kommen ebenso aus dem Text heraus.

## Klasse 1: falsches Ergebnis

1. **`BgldBuG.speiseZulaessig`: das Herkommen wird von jeder kalten Speise verlangt, und jede herkömmliche kalte Speise
   ist erlaubt.** § 7 Abs 2 erster Satz gestattet Schinken, Speck, Wurst, Käse, Brot, Grammeln usw. ohne Bedingung des
   Herkommens. „sofern diese dem Herkommen … entsprechen“ steht nur im zweiten Satz („Zusätzlich …“: selbst zubereitete
   kalte Speisen aus landwirtschaftlichen Produkten und selbst hergestellte Süßspeisen). Nur der dritte Satz (kein
   gewerbliches Angebot) betrifft das ganze Angebot. Gegenbeispiele: Ein Käsebrot mit `herkoemmlich := .nein` ergibt
   `.nein`. Eine zugekaufte Torte mit `herkoemmlich := .ja`, `wieGewerbe := .nein` ergibt `.ja`, obwohl sie in keinem
   der beiden Sätze steht. Die „Lesart“ im Docstring („beide Bedingungen gelten für das ganze Angebot“) widerspricht dem
   Satzbau, fehlt unter `## Lesarten`, und kein Satz zeigt den Unterschied.
   *Vorschlag:* Speiseart als Eingabe (`ausKatalog`, `selbstZubereitetOderSuess`, `sonstige`, `warm`): Katalog nur gegen
   `wieGewerbe`, die zweite Gruppe gegen Herkommen und `wieGewerbe`, `sonstige` nein.

2. **`NOeBuG.haltbarerSaftZulaessig` und `zukaufVerboten`: die Voraussetzung „heimisch“ fehlt.** § 3 Abs 3: „darf
   heimischen haltbar gemachten Traubensaft zukaufen“. Nicht heimischer haltbarer Saft ergibt im Modell `some true` bzw.
   „nicht verboten“ (`some false`).
   *Vorschlag:* Eingabe `heimisch`, `zukaufVerboten` für nicht heimischen Saft nicht mit `false` beantworten.

3. **`BgldBuG.MietraumLage`: „nur für diesen Zweck gemieteten Räumen“ fehlt.** § 4 Abs 2. Ein auch anders genutzter
   gemieteter Raum ergibt `some true`.
   *Vorschlag:* Feld `nurDafuerGemietet` in die Konjunktion, ein Beispiel auf beiden Seiten.

## Klasse 2: irreführend oder nicht ausgewiesen

4. **`KtnBuG.geldstrafeZulaessig` hat keinen Tatbestand.** § 6 Abs 1 bestraft nur lit a bis g. Die Funktion antwortet für
   jede „Übertretung“ `some true` bis 2 180 Euro, etwa auch für § 2 Abs 3 (Räume), den keine litera nennt. `## Nicht
   modelliert` sagt das nicht (nur das Prüfblatt).
   *Vorschlag:* Tatbestände lit a bis g als `inductive` und Argument; mindestens im Kopf und Docstring sagen, dass nur die
   Höhe für einen Tatbestand des Abs 1 geprüft wird.

5. **`NOeBuG.strafe_grenze`: „§ 7 Abs 3 … nicht strafbar“ sagt zu viel.** § 13 Abs 1 bestraft ausdrücklich auch
   Zuwiderhandlungen gegen die aufgrund des Gesetzes erlassenen Verordnungen, also gerade gegen die Verordnung nach § 7
   Abs 3. `strafbar 7 3 = some false` liest sich als straflos.
   *Vorschlag:* Verordnungen als eigenen Tatbestand führen (`true`) und den Docstring auf „§ 7 Abs 3 selbst ist
   Verordnungsermächtigung“ ändern (oder dort `none`).

6. **`NOeBuG.Speise`: warme Pofesen oder Krapfen.** `.pofesen`, `.bauernOderSchmerkrapfen` usw. sind immer erlaubt;
   `.warm` ist ein ausschließender Konstruktor daneben, die Temperatur einer genannten Mehlspeise ist also nicht
   erfassbar. Pofesen sind gebacken und oft warm. § 11 erlaubt „kalte Speisen“, und der Rechtssatz zu VfGH G9/02 nennt
   den Ausschluss warmer Speisen kompetenzrechtlich geboten. Ob die Aufzählung im dritten Satz auch warm gilt, ist im
   Modell weder offen noch als Lesart genannt.
   *Vorschlag:* Temperatur als eigenes Feld; warm ergibt `false`.

7. **`KtnBuG.speiseZulaessig`: Süßspeisen.** § 4 Abs 1 nennt „einschließlich regionsspezifischer bäuerlicher
   Süßspeisen“. Jede selbst erzeugte heimische Süßspeise fällt unter `.kalteSpeise` und ist erlaubt, auch eine nicht
   regionsspezifisch bäuerliche.
   *Vorschlag:* eigener Fall `suessspeise (regionsspezifischBaeuerlich)` oder die Lesart im Kopf nennen.

8. **Zweiwochenfrist in Bgld und NÖ (vorbestehend, nicht Teil des Diffs).** Beginn Do 18. 6. 2026, rechnerisch letzter Tag
   Do 4. 6. (Fronleichnam): `Buschenschank.rueckwaertsRechtzeitig` ließe das offen, die Ausschank-Module rechnen mit
   `anmeldungRechtzeitig (tageVorBeginn)` und antworten ja. Der Kopf von `Buschenschank/Fristen.lean` („Gemeinsam für …
   Niederösterreich …“, „Anmeldung spätestens … vor Beginn“) legt nahe, dass alle fünf Länder so rechnen; Bgld und NÖ
   tun es nicht.
   *Vorschlag:* dort anbinden oder im Kopf sagen, welche Module die Bausteine nutzen.

## Klasse 3: Namen und Prosa

9. **`aenderungsanzeige_frueh_genug`** beweist nur, dass für den Beginn 9. 6. 2026 ohne Samstag der 1. 6. der letzte Tag
   ist; der Name sagt etwas anderes, und der Satz steht als Schlüsselsatz in der Modultabelle. Ebenso entfaltet
   `KtnBuG.anmeldung_vollstaendig_gdw` nur die Definition, ohne das im Docstring auszuweisen.
   *Vorschlag:* `aenderungsanzeige_feiertag`; in der Modultabelle `aenderungsanzeige_grenzen` und
   `aenderung_nach_zwei_wochen` nennen, den Definitionssatz als solchen kennzeichnen.

10. **`NOeBuG/Betrieb.lean`, `## Nicht modelliert`:** „§ 10 Abs 1 (Buschenschankzeichen, keine Täuschung)“, aber
    `aushangErfuellt` modelliert gerade Zeichen und Tafel nach Abs 1 erster Satz.
    *Vorschlag:* „Abs 1 zweiter und dritter Satz“.

11. **`## Geltungsbeginn` in allen drei Modulen:** „Jede Funktion nimmt einen Stichtag“ stimmt nicht
    (`untersagungNachStrafeGeboten`, `untersagungsdauerZulaessig`, Bgld `aenderungsanzeigeLetzterTag`, `werktag`).
    *Vorschlag:* „Jede Funktion mit Stichtag …“.

12. **`NOeBuG.spielUndTanzVerboten`** ist eine Konstante und unterscheidet nichts.
    *Vorschlag:* wie `KtnBuG.angebotVerboten` mit Art des Angebots als Argument (`spiel`, `tanz`, `anderes` = `none`).

## Klasse 4: Kleines

13. „aus eigener Erzeugung“ (NÖ § 11) wird nur auf die Obstkuchen bezogen; die andere Lesart (alle genannten
    Mehlspeisen) ist nicht erwähnt. Ein Satz unter `## Lesarten` genügt.
14. Bgld § 5 (Zeichen während des Ausschankes, Führungsrecht; nach § 10 Abs 1 strafbar) und Ktn § 5 Abs 4 (Namenstafel,
    nach § 6 Abs 1 lit e strafbar) sind Pflichten und wären so modellierbar wie `NOeBuG.aushangErfuellt`.

## Prüfblatt und Rechtsprechung

Nachgeprüft: „Bgld § 5: kein Effekt“ trifft nicht zu (Fund 14). „NÖ § 6: nicht (Wertung, Ermessen)“ ist für die
Anforderungen und die Zulassung nach Abs 2 vertretbar, die Zugehörigkeit zum Betrieb (Abs 1) wäre eine einfache Eingabe.
„Ktn § 6a, § 7, Anl 1: kein Effekt“ trifft zu.

Wiederholt: VwGH, Norm „BuschenschankG NÖ“: 7 Treffer, dieselben Geschäftszahlen wie im Prüfblatt; die drei im
Modulkopf genannten Aussagen decken sich mit den Rechtssätzen. Zusätzlich VfGH: 1 Treffer (G9/02); die Wiedergabe im
Kopf trifft zu. Der Rechtssatz stützt auch die Lesart „Mehlspeisen abschließend“ (Verbot „anderer als der ausdrücklich
in § 11 dritter Satz aufgezählten Mehlspeisen“), das sollte unter `## Lesarten` bei dieser Lesart stehen.

Die wörtlichen Zitate in den Modulköpfen stimmen mit den RIS-Texten überein (Sichtvergleich).

Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | behoben: Speiseart als Eingabe (`genannt`, `selbstZubereitet`, `sonstige`), Herkommen nur für den zweiten Satz (`speise_saetze`) |
| 2 | behoben: Eingabe `heimisch`; für nicht heimischen und in `zukaufVerboten` für haltbaren Saft `none`, weil der Text dazu nichts sagt |
| 3 | behoben: Feld `nurDafuerGemietet` mit Beispiel |
| 4 | behoben: Tatbestände lit a bis g als Argument, `anderes` ergibt `none` |
| 5 | behoben: § 7 Abs 3 ergibt `none`; Strafbarkeit der Verordnung steht unter „Nicht modelliert“ |
| 6 | behoben: Temperatur als eigenes Argument, warm ergibt `false` |
| 7 | behoben: eigener Fall `suessspeise`; nicht regionsspezifisch bäuerlich ergibt `none` |
| 8 | Kopf von `Buschenschank/Fristen.lean` berichtigt; die schon vorhandenen Ausschank-Module wurden nicht umgebaut |
| 9 | behoben: `aenderungsanzeige_feiertag`, Modultabellen und Docstring angepasst |
| 10 | behoben |
| 11 | behoben: „Jede Funktion mit Stichtag“ |
| 12 | behoben: Art der Veranstaltung als Argument |
| 13 | behoben: unter „Lesarten“, samt VfGH G9/02 bei der abschließenden Aufzählung |
| 14 | nicht modelliert; beide Pflichten stehen unter „Nicht modelliert“ (die Notiz ‚kein Effekt‘ zu Bgld § 5 war unrichtig: § 10 Abs 1 bestraft den Verstoß) |
