Review WGG Paket 4 (§§ 20a, 21 bis 30), Worktree `~/p/austrian-law-lean-wgg4`, Stand `a0df6ca4` (Paket `07c8851a` mit eingemergtem `wgg-3`). Pfade unten relativ zu `AustrianLawLean/WGG/`.

## Befunde

1. **Klasse 1, § 30 Abs 2 (`p30/abs2/z3/satz1`, `p30/abs2/z3/satz2`), `AufsichtRegierungskommissaer.lean:232`, `:239`, `:255`:** `unwirksamNach30`, `zustimmungGeboten30` und `rederecht30` haben keine Eingabe „Regierungskommissär bestellt“; nachgerechnet ist `unwirksamNach30 .nach9aAbs2 none …` = `.ja`, also Rechtsunwirksamkeit bei jeder gewöhnlichen Bauvereinigung. Richtig wäre der Bestelltstatus als Eingabe (wie bei `kommissaerBefugt30`), ohne Bestellung `.offen`, mit Satz dazu.
2. **Klasse 1, § 39 Abs 8 Z 3 zu § 22 (`p22/abs1/satz1`, `p22/abs2/satz1`, `p22/abs2/satz2`), `BezirksgerichtsVerfahren22.lean:149`, `:187`, `:203`:** Für Baulichkeiten im Sinn des Abs 8 (vor Inkrafttreten bezogen oder bewilligt) gilt § 22 nicht für Anträge auf Überprüfung der Endabrechnung der Baukosten oder des Saldos zum 31. Dezember 1978; das Modul nennt das nirgends und antwortet immer `.ja`. Richtig wäre die Eingabe (Altbau und Antragsgegenstand) oder mindestens die genannte Grenze mit Zitat; Abs 11 (spätere Bewilligung in wirtschaftlicher Einheit) mitnennen.
3. **Klasse 1, § 39 Abs 37 Satz 4 zu § 26 (`p26/t1/satz1`), `ZuverlaessigkeitBezuege.lean:186`:** `schablonenAnzuwenden26 true .vorstandsmitglied` = `.ja` ohne Zeitpunkt, `regime26` sagt für denselben Vertrag (vor BGBl I 85/2019, nicht umgestellt) `altfassung69Von2018`; zwei Funktionen, zwei Antworten. Richtig wäre dieselbe Zeitpunkt-Eingabe in `schablonenAnzuwenden26`, bei Altvertrag `.offen`.
4. **Klasse 1, § 39 Abs 4 zu § 25 (`p25/t1/satz1`, `p25/t1/satz2`), `ZuverlaessigkeitBezuege.lean:172`:** Abs 4 nimmt Altverträge (vor 1. 1. 1979, Bauvereinigungen nach Abs 1) von den §§ 25 und 26 aus, die Funktionen zu § 25 kennen das nicht (nur `regime26`). Richtig wäre `unberuehrtNach39Abs4` auch für § 25 heranzuziehen oder die Grenze dort zu nennen.
5. **Klasse 1, § 39 Abs 30 lit b (`p39/abs30`), `GrundsaetzeFixpreisband.lean:158`:** lit b gilt nur „in den Fällen des § 15c lit. b“; das Modell verlangt `anbotVor20Jahren` immer und gibt außerhalb dieser Fälle bei erstmaliger Überlassung `.offen` (`abs30_faelle` legt das fest). Richtig wäre die Eingabe „Fall des § 15c lit b“: liegt er nicht vor, entscheidet lit a allein; die Spannung „ohne Bindewort“ im Kopf entsprechend ändern.
6. **Klasse 1, § 22 Abs 2 Satz 2 (`p22/abs2/satz2`), `BezirksgerichtsVerfahren22.lean:203`:** `verfahrenNach22Abs2 .z6 true` = `.ja` bei jedem behaupteten Verstoß gegen § 13; der Text verlangt die Begründung „weil die Baukostenverrechnung nicht vollständig oder nicht richtig sei oder Leistungen enthalte, die nicht … erbracht worden seien“. Richtig wäre `Option Behauptung22` als Eingabe (der Typ ist schon da), sonst `.offen`.
7. **Klasse 1, § 22 Abs 1 Z 1 mit RS0131218, `BezirksgerichtsVerfahren22.lean:178`:** Jeder „auf eine Vereinbarung gestützte“ Einwand in Z 1 gibt `.nein`; der Rechtssatz sagt allgemein nur „grundsätzlich“ und schließt ausdrücklich den Einwand aus, der Mieter habe die Erhaltungspflicht übernommen. Richtig wäre `.nein` nur für diesen Einwand, sonst `.offen`.
8. **Klasse 2, §§ 29, 30, 21, 22 (Funktion antwortet ohne eigene Voraussetzung):** `behebungsbescheidGeboten29 false` = `.ja` ohne erlassene Anordnung (`AufsichtRegierungskommissaer.lean:118`); `vorgehenNach35` ohne erteilten Bescheidauftrag (`:124`); `nochZulaessig30 _ none` = `.ja` ohne Verfahren nach § 35 oder § 35a (`:168`); `antragRechtzeitig21` ohne Übertragung des Eigentums an einem Siedlungshaus (`Vereinbarungsschranken.lean:158`, dort fehlt auch das Errichten der Urkunden); `naechsterSchritt22` ohne Verfahren nach Abs 2 Satz 2 und mit `kostenvorschuss` ohne Bedarf eines Sachverständigenbeweises (`BezirksgerichtsVerfahren22.lean:257`); `teilnahmeGewaehrt22` ohne Berührbarkeit (`:322`). Richtig wäre je eine Eingabe, ohne sie `.offen`.
9. **Klasse 2, `p21/abs2`, `p27/z1`, `p28/abs7/satz1`, `Vereinbarungsschranken.lean:158`, `PflichtenPruefung.lean:109`, `:237`:** Ein noch fehlender Antrag oder Zugang gibt `.nein`, auch solange die Frist läuft (es gibt keinen Stichtag); nachgerechnet `antragRechtzeitig21` mit Bewilligung 1. 12. 2026 und ohne Antrag = `.nein`. Richtig wäre ein Stichtag („heute“): vor Fristende `.offen`, danach `.nein`.
10. **Klasse 2, § 39 Abs 18 Z 8 und Z 9 zu §§ 28, 29, `PflichtenPruefung.lean:266`, `AufsichtRegierungskommissaer.lean:118`:** Für die dort genannten Baulichkeiten muss die Feststellung zur Einhaltung der Z 5 in den Auszug nach § 28 Abs 8, `auszugVollstaendig28` ist ohne sie `true`; bei Verstoß ist die Abstellung nach Z 9 mit Bescheid aufzutragen (§ 29 Abs 3 sinngemäß). Richtig wäre die Eingabe oder die genannte Grenze.
11. **Klasse 2, § 23 Abs 1a (`p23/abs1a`), `GrundsaetzeFixpreisband.lean:104`:** Der Schlüssel hängt nur an einer Funktion aus RS0125920 (Prüfmaßstab); die gesetzliche Pflicht selbst (nachträglich angemessene Darlehenskonditionen vereinbaren) hat weder Definition noch `@nicht-modelliert`. Richtig wäre eine Definition der Pflicht oder die Begründung.
12. **Klasse 4, § 22 Abs 1 Z 6 mit RS0118030, `BezirksgerichtsVerfahren22.lean:173`:** `angemessenZiffer6` gibt `some true` allein aus dem Betragsvergleich, der Rechtssatz nennt „Höhe und Zusammensetzung“, der Docstring lässt die Zusammensetzung weg. Richtig wäre, das im Docstring als Grenze zu nennen (oder die Zusammensetzung als Eingabe zu führen).

## Zusatzfragen

1. **Übergangsrecht (§ 39 alle Absätze, § 40):** Die Paragraphen des Pakets berühren: Abs 4 (§§ 25, 26: nur in `regime26`, Befund 4), Abs 4a (§ 26 idF 800/1993, nur genannt; betrifft die geltende Fassung nicht unmittelbar), Abs 6c Satz 2 (§§ 27 bis 29 für Vereinigungen nach Abs 6a nur noch für Geschäftsjahre vor April 2001; die Funktionen mit `anerkannt = false` geben `.offen`, unschädlich, aber ungenannt), Abs 8 Z 3 (§ 22, Befund 2; Abs 11 erweitert Abs 8), Abs 16 (1979 anhängige Verfahren, praktisch gegenstandslos), Abs 18 Z 8 und 9 (Befund 10), Abs 22 (§ 28 Abs 3, gerechnet; `jahresabschlussPruefungVollstaendig28` ohne diese Grenze, praktisch gegenstandslos), Abs 30 (§ 23 Abs 4c, Befund 5), Abs 37 Satz 4 (§ 26, Befund 3). § 40 schränkt nichts davon zeitlich ein. Der Paketbericht („§ 39: die übrigen Absätze nicht gerechnet“) nennt Abs 8 Z 3 und Abs 18 nicht.
2. **§ 20a:** in Ordnung (drei Fälle mit „oder“, „im Umfang des § 20“ benannt, Schweigen `.offen`). **§ 21:** Verweisliste der Z 1 (ohne § 15a und § 20a) und des Abs 4, „insoweit“, „zum Nachteil“, Jahresfrist ab Bewilligung oder früherem Beziehen, Klage nur bei Säumnis und Abs 4 stimmen; offen sind Befund 8 und 9 zu Abs 2.
3. **§ 22:** Alle 21 Ziffern nennen die richtigen Bestimmungen; Z 13 mit den drei Ausnahmen richtig. Abs 2a, Abs 3, sechs Monate, Vorschuss halb und halb richtig. Abs 4: Liste des § 37, 30 Tage, erste gegen spätere Zustellung, „mehr als sechs“, Rechtskraft nur bei antragsstattgebenden Feststellungen richtig. Die Brücken (`beiziehung52`, `abnahmeZulaessig52`, `zustellungGueltig52`, `zustellungVollzogen`, `anschlagMitEinzelzustellung`) passen zum Wortlaut; keine unzutreffende Gleichheit gefunden. Befunde 2, 6, 7, 8, 12.
4. **§ 23 Abs 4b, 4c:** Unter- und Obergrenze, Mindestpreis (Buchwert und Summe lit a bis e) und „jedenfalls“ richtig. Zu `WohnungseigentumPreis` (§ 15a: Fixpreis „unter Bedachtnahme“ auf Abs 4b) und zu `Entgelt` habe ich keinen Widerspruch gefunden; `bandlage4b` und `preisDeckt4c` werden nicht zusammengeführt, keine widersprechende Antwort. Befund 5.
5. **§§ 24 bis 26:** Die Meldung stimmt am Text: Der geltende § 26 (zwei Sätze) nennt keine Beträge. Erklärbar ist der Verweis nur zum Teil: Nach § 39 Abs 37 Satz 4 gilt § 26 idF BGBl I 69/2018 samt „erhöhten Betragsgrenzen gemäß § 26 Abs. 4“ für Altvereinbarungen weiter; für neue Verträge läuft „Bezugsobergrenzen gemäß § 26“ leer. Ob § 7 Stellenbesetzungsgesetz oder §§ 2, 3 Vertragsschablonenverordnung Obergrenzen enthalten, habe ich nicht geprüft (kein Text im Modell). Ob Redaktionsversehen, lässt sich aus dem Text nicht entscheiden; nichts eintragen, die Wortlautfrage im Modulkopf genügt (um Abs 37 Satz 4 ergänzen). § 24 und § 24a in Ordnung.
6. **§§ 27 bis 30:** Vier Wochen nach Erstellung, drei Monate nach Beendigung, Unwirksamkeit des Jahresabschlusses, ein Jahr und insgesamt drei Jahre, „sofern sie nicht geeignet sind“, Zustimmung vorher, keine aufschiebende Wirkung richtig. Z 1 bis 3 des § 30 Abs 1 stehen nebeneinander als getrennte Funktionen (`befristungZulaessig30` ist nur Z 1). Befunde 1, 8, 9, 10.
7. **Häufigste Fehler:** Umkehrschluss ohne „nur“: keiner gefunden (`genanntInAbs4` ist reine Listenzugehörigkeit). Wertung als Bool: nicht als Eingabe gefunden. „insbesondere“ als notwendige Voraussetzung: keiner. Ohne eigene Voraussetzung: Befunde 1, 6, 8. Zwei Antworten: Befund 3. `.nein` statt offen: Befunde 7, 9. Veröffentlichte Module (`Entgelt`, `Mietrecht`, `AnerkennungAufbau`) durch das Paket als falsch oder veraltet erwiesen: keine gefunden.

## Werkzeuge

* **stellen:** `56/56 Absätze, 142/142 Sätze zugeordnet; 0 Fehler, 0 Warnungen`. Die `@nicht-modelliert`-Begründungen tragen; Lücke siehe Befund 11.
* **hinweise:** 0 Fehler, 1 Hinweis: `[umkehrschluss] mrgListe22_grenzen` (`BezirksgerichtsVerfahren22.lean:455`), begründet (Listenzugehörigkeit).
* **mutiere:** nicht neu gerechnet; `~/scratch/mut/wgg4/mutiere.log` und Modulköpfe gelesen. Kennzahlen laut Paketbericht: 662 Mutanten, 636 gültig, 620 getötet, 16 überlebt, 26 ungültig. Der Log zeigt teils einen früheren Lauf (z. B. `vorlageEnde27` ohne Killer, inzwischen durch `vorlage27_werktag` behandelt). `beschaedigung22_ohne_einfluss`, `angabeRechtzeitig22`, `geschaeftsbetrieb24` laut Bericht mit eigenen Mutanten behandelt; keine unbehandelte Zeile gefunden.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 20a | in Ordnung |
| 21 | Befunde 8, 9; sonst in Ordnung |
| 22 | Befunde 2, 6, 7, 8, 12 |
| 23 | Befunde 5, 11 |
| 24, 24a | in Ordnung |
| 25 | Befund 4 |
| 26 | Befund 3 |
| 27 | Befund 9 |
| 28 | Befunde 9, 10 |
| 29 | Befunde 8, 10 |
| 30 | Befunde 1, 8 |

## Eigene Mutanten

Keine. Stattdessen Auswertung mit `#eval` auf einer Probedatei (`~/scratch/mut/wgg4-review/probe.lean`): die in den Befunden 1, 3, 6, 8, 9 genannten Ergebnisse bestätigt.

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

Rechtsprechung über die in den Modulköpfen zitierten Sätze hinaus (kein RIS-Abruf); Wortlaut der Rechtssätze außer RS0131218, RS0118030 und den übrigen in §§ 21 bis 23 zitierten (nur wie zitiert gelesen); §§ 18, 35, 35a, 36 und GenRevG; Mutationslauf nicht wiederholt; Gate, `check_sources.sh` (laut Paketbericht auf `wgg-4` vor dem Merge nicht grün, nicht nachgeprüft); Namenskollisionen mit anderen Worktrees (vier der neuen Modulnamen geprüft, sie fehlen auf `origin/main`).

## Behebung

Alle zwölf Befunde am Normtext nachgeprüft; alle tragen.

1. Behoben: `unwirksamNach30`, `zustimmungGeboten30`, `rederecht30` verlangen die Bestellung; `kommissaer30_ohne_voraussetzung`.
2. Behoben: Altbau und Antragsgegenstand als Eingabe (`ausgeschlossen39Abs8Z3`) in `bezirksgerichtEntscheidet22` und `verfahrenNach22Abs2` (nein) und `verfristet22` (offen, wie in `EndabrechnungEinwendungen`); `altbau22_abs8z3`.
3. Behoben: `regime26` entscheidet nach Vertragstag und Umstellung; `schablonenAnzuwenden26` liest es (Altfassung offen); Grenztage beidseitig.
4. Behoben: `erfasstNach25` und `angemessenNach25` lesen `regime26`. `pkwVerordnungAnzuwenden25` bleibt: die Anschaffung eines Dienstwagens ist kein Vertrag nach § 39 Abs 4.
5. Behoben: Eingabe ‚Fall des § 15c lit b‘; außerhalb entscheidet lit a allein. Ohne erstmalige Überlassung bleibt es offen (lit a: ‚kann‘).
6. Behoben: `verfahrenNach22Abs2` verlangt `Option Behauptung22`.
7. Behoben: nur der Einwand der übernommenen Erhaltungspflicht gibt nein (`Einwand22`).
8. Behoben: je eine Eingabe für die Voraussetzung, mit Sätzen ‚ohne Voraussetzung‘; bei `antragRechtzeitig21` dazu die Urkunden.
9. Behoben: Stichtag in `antragRechtzeitig21`, `jahresabschlussVorlage27`, `berichteVorgelegt28`.
10. Behoben: § 39 Abs 18 Z 8 in `auszugVollstaendig28`, Z 9 als `abstellungsauftrag39Abs18Z9`.
11. Behoben: `nachverhandlungGeboten1a`.
12. Behoben: Grenze (Zusammensetzung nicht geprüft) im Docstring von `angemessenZiffer6`.
