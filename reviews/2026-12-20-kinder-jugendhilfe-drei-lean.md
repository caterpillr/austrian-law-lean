# Review der Lean-Aussagen: Kinder- und Jugendhilfe (Paket drei)

Reviewer: ein zweites, unabhängiges Modell, nur die Lean-Aussagen (keine Rechtsprüfung gegen RIS, Materialien oder Urteile; kein RIS-Zugriff).
Stand 20. 12. 2026. Maßstab: `AGENTS.md` Abschnitt 3 („Namen, Überschriften und Befunde halten, was bewiesen ist", Kernlogik-Regeln).

Geprüft: `AustrianLawLean/BKJHG/Mitteilung.lean`, `AustrianLawLean/BKJHG/Verfahren.lean`, `AustrianLawLean/Faelle/Kindeswohlmitteilung.lean`,
`AustrianLawLean/Fragen/Kinderschutz.lean`, `AustrianLawLean/WKJHG/JungeErwachsene.lean`, `AustrianLawLean/KKJHG/JungeErwachsene.lean`,
`AustrianLawLean/Fragen/JungeErwachsene.lean`. Gelesen wurden Dateiköpfe, Docstrings, Definitionen und Statements, die Beweise nicht. Nichts wurde
kompiliert; das Gegenbeispiel zu Fund 1.1 ist von Hand an `Datum.plusJahre` (= `plusMonate d (12 * n)`, Klemmregel) abgeleitet und gehört vor der
Korrektur mit `#eval` bestätigt. Keine Datei im Repository wurde geändert.

## Vorab: Prüfpunkte

* **Leere Voraussetzungen:** Keine Hypothese ist unerfüllbar. Instanzen: `pflicht_nein_wenn_*` und `pflicht_ja_gdw` durch die Beispiele in
  `Mitteilung.lean`, `auskunft_einkommenshoehe_offen` durch `Fragen/Kinderschutz.lean` (`frage_gehalt`) und `Faelle/Kindeswohlmitteilung.lean`,
  `offen_bleibt_offen` durch den ersten Zweig von `ausgaenge_erreicht`. Ohne benannte Instanz bleibt `pflicht_bestimmt_bleibt` (Fund 3.4).
* **Stille Bool-Voreinstellungen:** keine. Alle Voreinstellungen sind `Wertung := .offen`; Tatsachen sind Pflichtfelder.
* **Wertung auf `Bool` projiziert:** nein. `Wertung.ofBool` geht nur in die andere Richtung (`erfuellt`).
* **Parameter, die die Funktion nicht liest:** keiner. `beurkundung` liest `traegerHatZustimmungBeurkundet` nur im Widerrufszweig; das sagt der
  Docstring und `vaterschaft_zustimmung_jeder_traeger` beweist es mit Allquantor.
* **Fristen von Hand:** `rueckwirkendMoeglich` (Fund 1.1).
* **Nicht-Leerheit der Entscheidungsfunktionen:** `pflicht`, `pflichtAbs1a`, `abs2Eingehalten`, `erfuellt`, `auskunft`, `befreiung`, `beurkundung`
  und beide `hilfeMoeglich` erreichen ja, nein und (wo vorhanden) offen.

## Funde

### Klasse 1: Aussage falsch oder über das Gesetz irreführend

**1.1 `WKJHG.JungeErwachsene.rueckwirkendMoeglich` rechnet vorwärts, Kopf und Befund sagen rückwärts; Rückwärtsfrist von Hand und unverschoben.**
Der Modulkopf (Lesart „Rückwirkung des Kostenersatzes") sagt „gerechnet vom Tag der Geltendmachung zurück zum Beginn des Zeitraums". Die Definition
prüft aber `Datum.le geltendmachung (Datum.plusJahre beginn 3)`, also vom Beginn vorwärts. Mit der Klemmregel von `Datum.plusJahre` sind beide
Rechnungen nicht gleich. Gegenbeispiel (von Hand): Beginn 28. 2. 2025, Geltendmachung 29. 2. 2028. Vorwärts: 28. 2. 2025 plus drei Jahre ist
28. 2. 2028, und 29. 2. 2028 liegt danach, Ergebnis `false`. Rückwärts: 29. 2. 2028 minus drei Jahre klemmt auf 28. 2. 2025, der Beginn liegt nicht davor, Ergebnis
`true`. Das einzige Beispiel `rueckwirkend_grenze` (1. 3. 2023 gegen 1. 3. 2026 und 2. 3. 2026) trifft keinen Schalttag und kann den Unterschied nicht zeigen.
Der Befund „Kostenersatz nur bis drei Jahre zurück" ist damit nur ein Zahlenbeispiel (Allsatz fehlt) und beschreibt nicht die Richtung, die der Code rechnet.
Dazu: `AGENTS.md` verlangt für Rückwärts- und Höchstfristen, die Verschiebung nicht still wegzulassen, sondern beide Enden zu rechnen und dazwischen `offen`
zu führen; hier ist eine Lesart (unverschoben, höchstens drei Jahre statt genau drei Jahre, Richtung) fest verdrahtet und als `Bool` ausgegeben, ohne dass ein Satz den
Unterschied an einem Beispiel zeigt. Die Frist entsteht aus `Datum.plusJahre` und `Datum.le`, nicht aus den Bausteinen von `Grundlagen/Fristende.lean`.
Betrifft: Dateikopf (Abschnitte „Lesarten", „Befunde"), `rueckwirkendMoeglich`, `rueckwirkend_grenze`, Modultabelle.

**1.2 „Keine Hilfe ohne frühere Erziehungshilfe" ist als Befund formuliert, obwohl der Wortlaut „wenn", nicht „nur wenn" sagt.**
`WKJHG.JungeErwachsene.ohne_erziehungshilfe_nein` und der Befund „Keine Hilfe ohne Zustimmung und ohne frühere Erziehungshilfe" stellen `erziehungshilfeBei18 = false`
als feststehendes „nein" hin. Der Kopf gesteht selbst, Abs 1 sage „können … gewährt werden, wenn …, nicht ‚nur wenn'", und das Modell lese es als notwendige Bedingung
(„Lesart"); der Beleg dafür („§ 33 die einzige gelesene Grundlage") ist ein Gelesen-Stand, kein Wortlaut. Nach den Regeln zu Bedingungswörtern und Schweigen
des Textes wäre bei fehlender Bedingung `offen` (oder eine Eingabe für die Lesart, Voreinstellung `.offen`), nicht `nein`. Anders als bei der Zustimmung („nur mit Zustimmung",
Abs 2) trägt der Wortlaut das hier nicht. In `KKJHG.JungeErwachsene` dieselbe Lage (`erziehungshilfeBei18`, Docstring „Tatsache, Lesart: am Stichtag"); dort steht
die Lesart zwar im Kopf, aber nicht in den Befunden, und `hilfeMoeglich` verwendet sie ohne Ausweg. Die Frage `Fragen/JungeErwachsene.lean`
`frage_wien_20_ja` und `frage_klagenfurt_nach_paragraph_48_ja` schlagen nicht an, weil dort die Erziehungshilfe `true` ist; kein Satz in einem der drei Module zeigt den Unterschied
(der Kopf schreibt für Wien sogar „kein Satz im Modul unterscheidet beide" zum Zeitpunkt der Erziehungshilfe).
Betrifft: `hilfeMoeglich`, `ohne_erziehungshilfe_nein`, Befund „Keine Hilfe ohne Zustimmung und ohne frühere Erziehungshilfe" (Wien), `hilfeMoeglich` (Kärnten).

### Klasse 2: Prosa stärker als Statement, Definition als Befund verkauft, verdeckte Annahme

**2.1 Fest verdrahtete Lesarten ohne Unterscheidungs-Satz.** Die Regel „Offene Lesarten nicht im Code entscheiden" lässt eine fest verdrahtete Lesart nur zu, wenn der Docstring sie nennt
und ein Satz den Unterschied an einem Beispiel zeigt. Der Docstring nennt sie jeweils, ein Satz fehlt:
* `jungerErwachsener` (Wien und Kärnten, 18 bis unter 21): Das Gesetz definiert den Begriff nach eigenem Kopf nicht; Abs 2 Satz 2 trägt nur die Obergrenze.
* `Mitteilung.erfuellt`: Ein Mangel nach Abs 4 bedeutet, dass die Pflicht aus Abs 1 nicht erfüllt ist. Der Docstring sagt „Lesart", `erfuellt_nein_bei_mangel` und
  `Faelle/Kindeswohlmitteilung.lean` (`mitteilung_unvollstaendig`) beweisen nur die Lesart, nicht ihr Gegenstück (Mangel, aber Pflicht erfüllt, oder offen).
* `Verfahren.befreiung`: „des Bundes" gilt für alle drei Abgabenarten (Lesart im Docstring). `befreiung_land_gemeinde_nicht` beweist das Ergebnis dieser Lesart, nicht den
  Unterschied zur anderen (Stempel- und Rechtsgebühren ohne Bundesbezug).
* `Verfahren.auskunft`: „Geber und Gegenstand sind frei kombinierbar" (Docstring, Kopf); als Lesart genannt, aber kein Beispiel, das eine Zuordnung unterscheiden würde.

**2.2 Sätze, die nur eine Definition entfalten, stehen als Schlüsselsatz in Modultabelle oder Befund und sind nicht als „ausgewiesen" gekennzeichnet.**
* `Mitteilung.verschwiegenheit_abs1a_nicht_in_abs5` (Beweis `⟨rfl, rfl, rfl⟩`): Der Satz wiederholt die Zeilen von `verschwiegenheit`, in denen die Aussage zuvor hineingeschrieben wurde. Der
  Docstring nennt das „Feststellung am Wortlaut"; ein Mutationstest an `verschwiegenheit` bricht ihn zwar, belegt aber nichts über das Gesetz. Steht in der Modultabelle und im Befund „Abs 5 deckt Abs 1a nicht
  ausdrücklich".
* `Verfahren.befreiung_land_gemeinde_nicht`, `befreiung_sonstiges_nicht` (`cases … <;> rfl`) und `widerruf_beim_beurkundenden_traeger` (`decide` auf zwei Zweigen der Definition): Alle drei sind Entfaltungen von
  `befreiung` bzw. `beurkundung`; die ersten beiden haben immerhin einen Allquantor über das Schriftstück bzw. die Abgabe, tragen aber keine Aussage, die die Definition nicht schon enthält.
  Die Modultabelle führt `befreiung_land_gemeinde_nicht` und `widerruf_beim_beurkundenden_traeger` als Schlüsselsätze.
* `Verfahren.vaterschaft_zustimmung_jeder_traeger` (`⟨rfl, rfl⟩`): Der Name sagt „jeder Träger", der Typ hat keinen Träger. Das räumt der Docstring ein; der Satzname verspricht mehr, als der Satz kann
  („jeder Träger" ist nicht bewiesen, sondern im Modell nicht vorgesehen).
* `Mitteilung.pflicht_abs1_gleich_abs3`: Ergibt sich unmittelbar daraus, dass `pflicht` die Rolle nur über `erfasst` liest; der Befund „Abs 1 und Abs 3 … gleich geregelt" stellt eine
  Modellierungsentscheidung als Ergebnis hin. Dasselbe gilt für `abs2_nicht_erforderlich` (`rfl`).
* `Mitteilung.rolle_abs1_abs3_disjunkt` und `rolle_erfasst_gdw` zählen nur Konstruktoren der selbst festgelegten Zuordnung (`cases r <;> decide`); der Befund „Abs 1 und Abs 3 sind getrennte Gruppen" gibt
  eine Eigenschaft des Modells als Eigenschaft des Gesetzes aus.

**2.3 Befund „Befugnis, keine Pflicht" ohne Satz (WKJHG, KKJHG).** Beide Köpfe führen „Befugnis, keine Pflicht. … `hilfeMoeglich = ja` heißt, die Hilfe darf gewährt werden, nicht dass sie gewährt werden
muss". Kein Satz prüft das; der Ergebnistyp `Wertung` hat keinen Ausgang „Pflicht". Der Docstring von `offen_bleibt_offen` beginnt mit „Befugnis, keine Pflicht (§ 33 Abs 1 „können")", beweist aber nur,
dass bei offener Wertung das Ergebnis offen bleibt (Kleene-Fall), ohne die Befugnis zu berühren. Prosa und Statement passen nicht zusammen. Das Modul sagt es nur in Worten; entweder Ergebnistyp
mit Befugnis ausdrücken oder die Aussage im Befund als Lesehinweis (nicht als Befund) führen.

**2.4 `Fragen.JungeErwachsene.frage_klagenfurt_nach_paragraph_48_ja`: Antwort „Offen, soweit die Vereinbarung gemeint ist" ist nicht bewiesen.** Die Frage hat zwei Teile (Vereinbarung, Hilfe). Der Satz beweist
nur `hilfeMoeglich … = ja`. Das Offen zur Vereinbarung steht nur in der Prosa (und das Modul hat kein Vereinbarungsfeld); der Satzname nennt nur den Hilfeteil. Ein Leser sieht „Antwort: Offen" und
einen Beweis von `ja`.

**2.5 `grenze_18` / `keine_hilfe_unter_18` (Wien, Kärnten): Untergrenze als Befund.** Der Befund „17 ist ausgeschlossen, 18 nicht (`grenze_18`)" steht neben dem Befund zur Obergrenze, die der Wortlaut trägt
(„enden jedenfalls mit der Vollendung des 21. Lebensjahres"). Die Untergrenze 18 ist dagegen nach dem Kopf nur Lesart („Untergrenze folgt aus dem Stichtag des § 33 Abs 1"). Der Befund
trennt beide nicht; `keine_hilfe_unter_18` heißt im Docstring „nach § 33 Abs 1 keine Hilfe für junge Erwachsene", obwohl der Begriff „junge Erwachsene" nicht aus dem Gesetz gelesen ist.

**2.6 `Mitteilung` Kopf: „`pflichtAbs1a` ist die zusätzliche, engere Regel und ersetzt `pflicht` nicht."** Kein Satz beweist „enger" (etwa: wer nach Abs 1a verpflichtet ist, ist als Krankenanstalt auch nach Abs 1 Z 5
verpflichtet, oder umgekehrt, welche Fälle nur Abs 1a erfasst). `pflichtAbs1a` hat einen einzigen Satz (`pflichtAbs1a_nein_ohne_opfer`) und keine Monotonie.

### Klasse 3: fehlende Seite einer Grenze, unerreichtes Ergebnis, überlebende wichtige Mutante

**3.1 Satznamen sind im Projekt nicht eindeutig.** Innerhalb des Pakets heißen gleich: `grenze_21`, `grenze_18`, `keine_hilfe_ab_21`, `keine_hilfe_unter_18`, `ohne_zustimmung_nein`, `ausgaenge_erreicht` (je in `WKJHG/JungeErwachsene.lean`
und `KKJHG/JungeErwachsene.lean`). Zusätzlich kollidieren mit anderen Modulen: `grenze_18` (`TirJagdG/Jagdkarte.lean`), `ausgaenge_erreicht` (`BKUVG/Pflichtversicherung.lean`), `rueckwirkend_grenze`
(`WMG/Zeitreihe.lean`), `pflicht_monoton` (`IFG/Pflicht.lean`, `FHG/Anerkennung.lean`, `ASchG/Sicherheitsvertrauenspersonen.lean`) und `offen_bleibt_offen` (elf weitere Module). Die Namensräume trennen sie
technisch; `AGENTS.md` verlangt Eindeutigkeit im ganzen Projekt (für Sucher und Modultabelle). Hinweis: Der Bestand ist ohnehin gebrochen; für das neue Paket genügt ein Modulkürzel im Namen
(`wkjhg_…`, `kkjhg_…`).

**3.2 Schnittstelle für Offen-Ausgänge fehlt bei neuen Ergebnistypen.** Neue Typen mit offenem Ausgang bekommen `Verfeinerbar` und einen Satz `… : Monoton …`. Vorhanden ist das nur für `pflicht`
(`pflicht_monoton`) und `auskunft` (`auskunft_monoton`). Es fehlt für: `pflichtAbs1a`, `abs2Eingehalten`, `erfuellt` (alle `Wertung`, einfache Sätze), die zwei `hilfeMoeglich` (WKJHG, KKJHG; zwei Wertungen) und vor allem
für das neue `Verfahren.Beurkundung` (eigener Typ mit Konstruktor `offen`, keine Instanz `Verfeinerbar`, keine `…W`-Sicht). Bei bestehenden Modulen ist das kein Zwang, bei neuen schon.

**3.3 Mutant überlebt: `weiterNotwendig` wird in keinem Satz verändert (WKJHG, KKJHG, Fragen).** Alle Sätze und Beispiele (`grenze_21`, `grenze_18`, `ausgaenge_erreicht`, `beispiel_alle_ja`, `offen_bleibt_offen`,
`frage_wien_20_ja`, `frage_wien_21_nein`, `frage_klagenfurt_…`, `frage_wien_19_offen`) setzen `weiterNotwendig := ja`; kein Satz setzt sie auf `nein` oder `offen`. `hilfeMoeglich` ohne `weiterNotwendig`
(etwa `.und dringend ja`) hätte alle Sätze bestanden; Abs 2 („nur solange … notwendig") steht damit ungeprüft. Ein Satz je Wertung (`weiterNotwendig = nein` gibt `nein`; `offen` bei sonst `ja` gibt `offen`) fehlt.
Entsprechend in `Mitteilung.pflichtAbs1a` für `andersNichtVerhinderbar = nein` und in `Verfahren.befreiung`: `verwaltungsabgabeBund` und `beurkundungDesTraegers` stehen in keinem Beispiel.

**3.4 Fehlende Seiten bei Beispielen.** `pflicht_bestimmt_bleibt` hat keine benannte Instanz. `Gegenstand.sonstiges` (Auskunft → `nein`) und `Erklaerung.widerrufAdoptionszustimmung` mit `true` bei `Beurkundung` sind nur als
Satz bzw. gar nicht als Beispiel vertreten (für `sonstiges` kein Beispiel). `rueckwirkendMoeglich` hat nur Daten ohne Schalttag und ohne Monatsende (siehe 1.1). Für den Abs-2-Zweig `abs2Eingehalten .offen n` mit `2 ≤ n` fehlt ein Beispiel (nur `abs2_zwei_genuegen` allgemein).

### Klasse 4: geringfügig

* **4.1** Der Befund in `WKJHG/JungeErwachsene.lean` nennt `keine_hilfe_ab_21` doppelt in einer Zeile („Feststehend schlägt offen (`keine_hilfe_ab_21`) … (`keine_hilfe_ab_21`)").
* **4.2** `alter : Nat` in ganzen Jahren (WKJHG, KKJHG). Für die Grenzen 18 und 21 („Vollendung") ist das exakt, weil vollendete Jahre genau diese Grenzen abbilden; die Regel „kleinste Einheit" ist damit
  eingehalten, aber der Docstring „Vollendete Lebensjahre (ganze Jahre)" sagt es nicht, und im selben Modul rechnet `rueckwirkendMoeglich` mit `Datum`. Ein Hinweis im Docstring genügt.
* **4.3** `Verfahren.Ersuchen.imEinzelfall` und `Mitteilung.Lage.bestimmtesKind` sind `Bool`-Tatsachen; „im Einzelfall" und „konkrete … eines bestimmten Kindes" sind eher Wertungen mit fließender Grenze. Entscheidung im Docstring benennen.
* **4.4** `Fragen/JungeErwachsene.lean`: `frage_wien_20_ja` fragt „Bekomme ich Hilfe?" und antwortet „Ja" (Befugnis, kein Anspruch; nur im Nachsatz relativiert). `frage_wien_21_nein` sagt „das gilt auch, wenn die
  Wertungen ja sind": Der Satz belegt nur den Fall `ja`/`ja`; der Allsatz steht in `keine_hilfe_ab_21`. Ein Verweis genügt. Der Text sagt „Jugendamt", das Gesetz „Kinder- und Jugendhilfeträger".
* **4.5** `Fragen/Kinderschutz.lean`: `frage_kindergarten` ordnet „Kindergarten" der Rolle `betreuungUnterricht` zu; das ist eine Eingabe (Annahme), kein Gesetzesinhalt, und steht nur in der Antwort, nicht im Satznamen. `frage_elterngespraech` lässt
  `andersNichtVerhinderbar` weg und stützt sich auf die Voreinstellung `.offen`; das ist zulässig, aber im Satz nicht sichtbar (ausdrücklich `.offen` schreiben).
* **4.6** `Mitteilung`: `Mangel` und `Grundlage` haben keine Docstrings je Konstruktor; `vollstaendig_gdw_keine_maengel` hat einen leeren Docstring-Rumpf („**Satz (vollständig genau ohne Mangel):**").
  `pflicht_ja_gdw` ist eine echte Äquivalenz, sein Docstring formuliert nur eine Richtung („Besteht die Pflicht, dann …").

## Positiv (keine Funde)

Feststehend-schlägt-offen ist in `pflicht`, `pflichtAbs1a`, `auskunft` und beiden `hilfeMoeglich` richtig geordnet (Tatsachen vor Wertungen); die Rollen/Gegenstand-Eingaben sind Typen mit `sonstige`, deren „nein" im
Docstring auf „nach dieser Norm" begrenzt ist; Ergebnistypen `Befreiung` und `Beurkundung` haben eigene „nach dieser Norm"-Ausgänge statt `false`; `auskunft_ja_gdw` ist eine echte Äquivalenz mit Allquantor und
bildet genau die sechs Voraussetzungen ab, die der Befund nennt; `pflicht_monoton` und `auskunft_monoton` sind benannte Schnittstellensätze.

## Empfehlung

Klasse 1 vor dem Befund-Update korrigieren: 1.1 (Richtung klären, beide Enden rechnen oder als Lesart mit Gegenbeispiel-Satz führen, Fristende-Bausteine verwenden), 1.2 (Eingabe für die „wenn"-Lesart mit
Voreinstellung `.offen` oder `nein` nur bei ausdrücklicher Lesart-Markierung samt Satz). Klasse 2 betrifft vor allem Kennzeichnung („ausgewiesen" bei Definitionssätzen, Lesart-Sätze, Entfernen von
„Befugnis"-Befund bzw. ein Satz dazu). Klasse 3: 3.3 (Mutanten) mit je einem Satz schließen, 3.1 mit Modulkürzel im Satznamen.
