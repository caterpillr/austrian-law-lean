# Semantisches Review vom 11. Dezember 2026: TNG 2011, Fristlage für jedes gültige Datum geordnet, Randsätze (Issues #758 und #759)

Geprüft nach `AGENTS.md` (Abschnitt 3, besonders 3.2), `CONTRIBUTING.md` und `.agents/skills/semantische-pruefung/SKILL.md`;
Muster in Gliederung und Strenge: `reviews/2026-12-11-pr739-tng.md`. Gegenstand ist ein einzelner Beitrag mit vier
geänderten Dateien, nur Ergänzungen (eine Theoremaussage ausdrücklicher gemacht, keine Definition geändert):

* `AustrianLawLean/TNG/Ruecktritt.lean`: neuer Abschnitt „Kalenderdaten: die Sätze zur Frist für jede Fristlage“
  (`Fristlage.beginnDatum_toTag`, `Fristlage.beginnDatum_gueltig`, `Fristlage.lage_abstaende`, `lage_abstaende_erreicht`,
  `Fristlage.lage_geordnet`, `Fristlage.frist_grenzen`, `frist_grenzen_erreicht`, `Fristlage.mangel_verlaengert_kalender`,
  `Fristlage.offen_nur_bei_beiden_maengeln_kalender`, fünf `example`), ein neuer Punkt unter `## Befunde`;
* `AustrianLawLean/TNG/Begriffe.lean`: `nutzungsobjekt_noetig`, `ohne_nutzungsobjekt_nicht_erfasst`,
  `aufloesungslage_voreinstellung_offen`, die Aussage von `wichtiger_grund_hoechstens_offen` nennt
  `zumutbareVeraeusserung := .offen` jetzt ausdrücklich, ein neuer Punkt unter `## Befunde`;
* `AustrianLawLean/TNG/Zahlung.lean`: `hoechststrafe_wortlaut`;
* `AustrianLawLean/Fragen/Teilzeitnutzung.lean`: `frage_hoechstens_380_tage`.

Der Beitrag beantwortet die Wünsche aus `reviews/2026-12-11-pr739-tng.md` (Klasse 4, Fund 7 und Fund 8) und die Issues
#758 („Soll `Fristlage.lage` allgemein als geordnet bewiesen werden?“) und #759 („Welche Randsätze fehlen im TNG-Modul“;
beide mit Triage-Kommentar des Maintainers, gelesen).

## Was geprüft wurde und wie

* **Diff vollständig gelesen**, dazu die Köpfe und die berührten Abschnitte der drei TNG-Module (Wortlaut von § 2, § 8,
  § 9, § 18 TNG 2011 und § 902 ABGB in den Köpfen), die Definitionen `Lage`, `Lage.geordnet`, `beginnNach`,
  `endeGetrennt`, `endeKumulativ`, `fristende`, `Fristlage`, `Fristlage.beginnDatum`, `Fristlage.lage`, `Vertrag`,
  `imAnwendungsbereich`, `Aufloesungslage`, `wichtigerGrund`, `hoechststrafeEuro` und in `Grundlagen/Datum.lean`
  `plusMonate`, `monate_laenge`, `monateUntergrenze`, `monateObergrenze`.
* **Keine Definition geändert:** bestätigt. Geändert ist nur die Aussage von `wichtiger_grund_hoechstens_offen`; sie ist
  bei der geltenden Voreinstellung gleichwertig und hängt jetzt nicht mehr von ihr ab.
* **RIS:** Der Abgleich über `tools/zitate.py` war nicht möglich (Zeitfenster des RIS-Zugangs geschlossen). Ich stütze mich
  auf die wörtlichen Texte in den Modulköpfen, die der Maintainer im Review zu PR #739 gegen das RIS geprüft hat. Neu
  zitiert ist nur „bis zu 1 450 Euro“ und „bis zu 7 260 Euro“ (`hoechststrafe_wortlaut`); beides steht wörtlich im Kopf
  von `TNG/Zahlung.lean` (§ 18 Abs 1 und Abs 2, NOR40126631). Die übrigen Zitate in Docstrings (§ 9 Abs 2 Satz 2
  „ein Jahr und 14 Tage“, § 902 Abs 2 ABGB, Klemmregel) passen zu den Köpfen.
* **Daten unabhängig nachgerechnet** (Python, `datetime`/`calendar`, Monatsrechnung mit Klemmregel wie § 902 Abs 2):
  1. 1. 2027 plus drei Monate = 1. 4. 2027 (90 Tage), plus ein Jahr = 1. 1. 2028 (365); 31. 1. 2027 plus drei Monate
  = 30. 4. 2027 (89); 1. 3. 2027 plus drei Monate = 1. 6. 2027 (92), plus ein Jahr = 1. 3. 2028 (366, über den
  29. 2. 2028); 10. 7. 2027 + 14 = 24. 7. 2027; 10. 7. 2027 plus ein Jahr plus 14 Tage = 24. 7. 2028 (Montag), 380 Tage;
  20. 7. 2027 + 380 Tage = 3. 8. 2028; drei Monate ab 10. 7. 2027 = 10. 10. 2027; Laufzeit 1. 1. 2027 bis 31. 12. 2037
  = elf Jahre. **Alles richtig.** Zusätzlich für jeden Tag vom 1. 1. 2000 bis 31. 12. 2400 die Länge von drei und zwölf
  Monaten: genau {89, 90, 91, 92} und {365, 366}; die Schranken von `Fristlage.lage_abstaende` sind also scharf, wie
  behauptet.
* **Probe** (`#eval` in einer Testdatei): Bei beiden Mängeln und nie nachgeholten Unterlagen ist `fristende` offen mit
  24. 10. 2027 (`kumulativ`) und 24. 7. 2028 (`getrennt`); beide liegen innerhalb von 380 Tagen.
* **Mutationstest** (Kopien der Module in einem Testverzeichnis, die Projektdateien unberührt): die fünf Mutanten aus dem
  Review zu PR #739. `nutzungsobjektPasst` aus `imAnwendungsbereich` entfernt; `hoechststrafeEuro .informationspflicht`
  1 451 statt 1 450; Voreinstellung `zumutbareVeraeusserung := .ja`; Voreinstellung `grundAusEigenerSphaere := .nein`;
  `beginn` mit `min` statt `max`. **Alle fünf schlagen jetzt an** (`nutzungsobjekt_noetig` und
  `ohne_nutzungsobjekt_nicht_erfasst`, `hoechststrafe_wortlaut`, zweimal `aufloesungslage_voreinstellung_offen`,
  `Fristlage.beginnDatum_toTag` und das zugehörige `example`).
* **Axiome:** `#print axioms` für die neuen Hauptsätze und die Frage: nur `propext`, `Classical.choice`, `Quot.sound`.
* **Bau und Prüfungen:** `lake build` (mit `--wfail`) für `TNG.Begriffe`, `TNG.Zahlung`, `TNG.Ruecktritt`,
  `Fragen.Teilzeitnutzung`: grün; `lake build AustrianLawLean --no-build`: alles aktuell; `verify/check_sources.sh`: OK;
  `verify/check_links.sh`: OK (alle Namen in Code-Schrift auflösbar). Kein `sorry`, `axiom`, `native_decide`.

## Gesamturteil: übernehmen, mit kleinen Textkorrekturen

Die Sätze sind richtig und tragen, was ihre Docstrings sagen. `Fristlage.lage_abstaende` folgt sauber aus
`Datum.monate_laenge`, die vier Schranken werden an den genannten Daten wirklich erreicht, und damit gelten
`frist_zwischen_14_tagen_und_jahr`, `mangel_verlaengert` und `offen_nur_bei_beiden_maengeln` jetzt für jede Fristlage
mit gültigem Beginn ab 2000 statt nur für Beispiele (Issue #758 erledigt). Jede neue Aussage über „jede Fristlage“ hat
den Allquantor, die Annahmen (gültiges Datum, ab 2000) stehen in jedem Docstring und im Befund, die Ungleichungen gehen
in die richtige Richtung, und jeder allgemeine Satz hat ein `example` mit konkreten Daten, das ihn aufruft. Die
Randsätze aus Issue #759 fangen die fünf überlebenden Mutanten; *ausgewiesen* ist richtig gesetzt bei
`hoechststrafe_wortlaut` und `aufloesungslage_voreinstellung_offen`.

Die Mängel liegen in der Prosa: Die neue Frage sagt in zwei Punkten etwas, was ein Leser falsch verstehen kann
(„für jeden Fristbeginn ab 2000“, „Unterlagen“ und „Fristbeginn“), und ihr eigener Lean-Satz deckt nur eine der beiden
Lesarten, die die Antwort nennt; der neue Befund zum Nutzungsobjekt überträgt eine Voraussetzung der Z 1 auf die Z 2.

## Funde

### Klasse 1: falsches Recht oder falsches Ergebnis

Keine.

### Klasse 2: Aussage behauptet mehr als bewiesen, oder ungekennzeichnete Lesart

Keine.

### Klasse 3: fehlende Kennzeichnung oder kleine Ungenauigkeit mit rechtlichem Gehalt

1. **Frage: „für jeden Fristbeginn ab 2000“, „Unterlagen“ und „Fristbeginn“ können falsch verstanden werden**
   (`AustrianLawLean/Fragen/Teilzeitnutzung.lean`, `frage_hoechstens_380_tage`).
   * „Im Modell gilt das für jeden Fristbeginn ab 2000“: „ab 2000“ ist die Grenze der Kalenderrechnung
     (`Grundlagen.Datum`), nicht des Gesetzes. Das TNG 2011 gilt nach § 19 Abs 1 für Verträge, die ab dem 23. Februar
     2011 geschlossen werden; für ältere Teilzeitnutzungsverträge gilt nach § 19 Abs 2 das TNG 1997 (`TNG.Begriffe.fassung`).
     Die Module sagen das im Kopf („Nur für das TNG 2011“), die Frage nicht; ein Leser der Seite „Fragen“ sieht den Kopf
     nicht. Außerdem verlangt der Satz ein gültiges Datum, die Frage nennt das nicht.
   * „Fehlten Unterlagen“: Gemeint sind die Informationen nach § 5 Abs 1 und das Rücktrittsformular (§ 9 Abs 1 und 2).
     Zu den „Unterlagen“ gehört im Alltag auch das Vertragsdokument selbst; für ein Vertragsdokument, das **nie** kommt,
     hat das Modell keinen Fall (`Fristlage.dokument` ist ein `Datum`, kein `Option Datum`), und § 9 begrenzt dann nichts,
     weil die Grenzen „ab dem in § 8 Abs. 2 genannten Zeitpunkt“ laufen. Das „Nein“ gilt also nur für die Mängel des § 9.
   * „Fristbeginn (Abschluss oder späterer Erhalt des Vertragsdokuments)“: Das Gesetz nennt das den „in § 8 Abs. 2
     genannten Zeitpunkt“; bei einem Mangel „beginnt die Rücktrittsfrist erst an dem Tag zu laufen“, an dem der
     Verbraucher die Informationen oder das Formblatt erhält (§ 9 Abs 1 und 2, je Satz 1). Die Klammer legt die Bedeutung
     fest, der Begriff widerspricht aber dem Gesetz (vgl. die Notiz zu AP 10 in `AGENTS.md`: Fragen verwenden die
     Fachbegriffe des Gesetzes).
   * Die Antwort begründet das „Nein“ nur mit § 9 Abs 2; bei einem reinen Informationsmangel greift § 9 Abs 1 Satz 2
     (drei Monate und 14 Tage, kürzer).

   **Vorschlag:** Frage: „Bei meinem Timesharing-Vertrag (abgeschlossen nach dem 23. Februar 2011) fehlten die
   vorvertraglichen Informationen oder das Rücktrittsformular. Kann das Ende der Rücktrittsfrist dadurch mehr als
   380 Tage nach dem Zeitpunkt des § 8 Abs 2 TNG 2011 (Abschluss oder späterer Erhalt des Vertragsdokuments) liegen, …?“
   Antwort: „Nein, nach § 9 Abs 1 und 2 TNG 2011 kann das Rücktrittsrecht nach dem Ablauf von drei Monaten und 14 Tagen
   (Informationen) bzw. einem Jahr und 14 Tagen (Rücktrittsformular) nicht mehr ausgeübt werden … Im Modell gilt das für
   jedes gültige Datum ab 2000 (Grenze der Kalenderrechnung; das TNG 2011 gilt für Verträge ab dem 23. Februar 2011,
   § 19 Abs 1) …“. Dazu ein Satz unter `## Nicht modelliert` in `TNG/Ruecktritt.lean`: ein Vertragsdokument, das nie
   kommt (§ 8 Abs 2 Z 2), ist nicht darstellbar.

2. **Nutzungsobjekt: „wiederkehrend für jeweils einen begrenzten Zeitraum“ auch für den Nutzungsvergünstigungsvertrag**
   (`AustrianLawLean/TNG/Begriffe.lean`, Docstring von `nutzungsobjekt_noetig` und der neue Punkt unter `## Befunde`).
   Beide Texte sagen für Teilzeitnutzungs- **und** Nutzungsvergünstigungsverträge, das Objekt müsse „wiederkehrend für
   jeweils einen begrenzten Zeitraum genutzt“ werden. Das steht nur in § 2 Abs 1 Z 1 („ein oder mehrere Nutzungsobjekte
   wiederkehrend für jeweils einen begrenzten Zeitraum zu nutzen“); Z 2 spricht von „Preisnachlässe[n] oder sonstige[n]
   Vergünstigungen in Bezug auf ein oder mehrere Nutzungsobjekte“. Der Docstring des Feldes `nutzungsobjektPasst` trennt
   das richtig („bei Z 2: Vergünstigungen in Bezug auf solche Objekte“), die neuen Texte nicht. Zudem nennt der
   Docstring des Satzes „§ 2 Abs 1 Z 1 und 2“, der Wohn- oder Beherbergungszweck steht aber in Z 5 (der Befund nennt Z 5).
   **Vorschlag:** „… wenn das Nutzungsobjekt passt (Z 5: Wohn- oder Beherbergungszwecke; bei Z 1 wiederkehrend für jeweils
   einen begrenzten Zeitraum genutzt, bei Z 2 Vergünstigungen in Bezug auf solche Objekte; Feld `nutzungsobjektPasst`)“,
   Überschrift „**Satz (§ 2 Abs 1 Z 1, 2 und 5)**“; im Befund entsprechend.

### Klasse 4: Vorschläge und Stil

1. **Der Lean-Satz der Frage deckt nur die Lesart `getrennt`** (`AustrianLawLean/Fragen/Teilzeitnutzung.lean`,
   `frage_hoechstens_380_tage`). Die Antwort sagt „für beide Lesarten des Zusammentreffens“, der Satz zeigt nur
   `endeGetrennt f.lage ≤ f.lage.beginn + 380`. Bewiesen ist der Rest in `Fristlage.frist_grenzen` (`endeKumulativ ≤
   endeGetrennt`), aber die Frage selbst sollte es tragen. **Vorschlag:** erster Teil
   `endeKumulativ f.lage ≤ f.lage.beginn + 380 ∧ endeGetrennt f.lage ≤ f.lage.beginn + 380` (Beweis aus
   `(Fristlage.frist_grenzen f hd h2000).2` mit `Nat.le_trans`), oder über `fristende`: jedes `.am e` und beide Enden von
   `.offen k g` liegen höchstens 380 Tage nach dem Beginn.
2. **`nutzungsobjekt_noetig` entfaltet die Definition** (`AustrianLawLean/TNG/Begriffe.lean`). Der Satz liest die
   Konjunktion in `imAnwendungsbereich` rückwärts (Beweis `simp_all [imAnwendungsbereich]`); er heißt „**Satz**“. Nach
   der Prüfregel („Sätze, die nur eine Definition entfalten, müssen im Docstring *ausgewiesen* sein“) besser
   „*Ausgewiesen* (§ 2 Abs 1 Z 1, 2 und 5)“. Der Satz bleibt nützlich (er fängt den Mutanten zusammen mit dem Beispiel).
3. **Überschrift des neuen Befunds sagt „jede Lage“** (`AustrianLawLean/TNG/Ruecktritt.lean`, `## Befunde`, Punkt „In
   Kalenderdaten ist jede Lage geordnet“). Der Text darunter nennt die Annahme richtig (gültiges Datum ab 2000), die
   Überschrift nicht. **Vorschlag:** „In Kalenderdaten (gültiges Datum ab 2000) ist jede Lage geordnet“.
4. **`Ruecktritt.beginn` bleibt eine zweite Rechnung** (`AustrianLawLean/TNG/Ruecktritt.lean`, `beginn`,
   `Fristlage.beginnDatum`, `Fristlage.beginnDatum_toTag`). Issue #759 schlug vor, die Definition zu entfernen oder
   `Fristlage.beginnDatum` darauf zu stützen; der Beitrag wählt einen dritten Weg, den Gleichheitssatz. Das ist sauber
   (der Mutant schlägt an), aber `Fristlage.beginnDatum` rechnet weiter unabhängig. Für den PR-Text: „Refs #759“ statt
   „Fixes“, falls der Maintainer das Entfernen erwartet, oder den gewählten Weg im Issue begründen (`CONTRIBUTING.md`:
   `Fixes #…` nur, wenn das Issue ganz beantwortet ist).
5. **Kleinigkeit:** Der Docstring von `lage_abstaende_erreicht` nennt für den 1. Jänner 2027 auch „drei Monate bis
   1. April: 90 Tage“; das ist richtig, aber keine Schranke und nicht Teil der Aussage. Kann bleiben oder entfallen.

## Gut gelöst

* Der Weg über `Datum.monate_laenge` statt `Datum.plusMonate_mono_monate` (wie im Issue vorgeschlagen) ist besser: Er
  gibt nicht nur die Ordnung, sondern scharfe Abstände (89 bis 92, 365 bis 366 Tage), und daraus die greifbare Zahl
  380 als scharfe obere Grenze.
* Jeder neue Allsatz nennt seine Annahmen (gültig, ab 2000) im Docstring, im Befund und in der Frage; „vor jeder
  Verschiebung über freie Tage“ ist überall dabei.
* `wichtiger_grund_hoechstens_offen` nimmt die Voreinstellung nicht mehr stillschweigend mit; die Voreinstellungen von
  `Aufloesungslage` sind als *ausgewiesener* Test der Regel 3.2 festgehalten.
* Beide Grenzen von `Fristlage.frist_grenzen` sind an Beispielen erreicht, und die untere für beide Lesarten.

## Hinweise für den Hauptagenten

* Nach dem Einpflegen: `PLAN.md` (Review-Stand), Issue #758 schließen (erledigt), Issue #759 je nach Entscheidung zu
  `Ruecktritt.beginn` (Fund 4.4). `site/befunde.md` und `stand.json` brauchen nichts (keine neue Norm, kein neuer
  Startseitenbefund).
* Fund 3.1 berührt eine offene Modellfrage (Vertragsdokument, das nie kommt); falls nicht im Text gelöst,
  Issue-Kandidat: „Wann beginnt die Rücktrittsfrist nach § 8 Abs 2 TNG 2011, wenn der Verbraucher das Vertragsdokument
  nie erhält?“
* Nicht geprüft: RIS-Abgleich mit `tools/zitate.py` (Zeitfenster geschlossen; die Köpfe sind aus dem Review zu PR #739
  geprüft), der ganze Bau `lake build AustrianLawLean --wfail` als neuer Lauf (nur `--no-build`: aktuell),
  `verify/Axioms.lean` (ersetzt durch `#print axioms` der neuen Sätze), `verify/test_ris.py`.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 3.1 | `Fragen/Teilzeitnutzung.lean`, `frage_hoechstens_380_tage`: Frage neu gefasst. Sie nimmt jetzt an, dass der Vertrag ab dem 23. Februar 2011 geschlossen wurde (TNG 2011) und das Vertragsdokument erhalten ist; nur Informationen oder Rücktrittsformular fehlten. Statt „Fristbeginn“ heißt es „Zeitpunkt nach § 8 Abs 2“. Die Antwort nennt § 9 Abs 1 und Abs 2, und „ab 2000“ steht als Annahme der Kalenderrechnung da. Der Issue-Kandidat (Vertragsdokument kommt nie) bleibt offen; er ist im PR-Text genannt. |
| 3.2 | `TNG/Begriffe.lean`, `nutzungsobjekt_noetig` und Befund: Docstring nennt § 2 Abs 1 Z 1, 2 und 5 und trennt Z 5 (Wohn- oder Beherbergungszwecke), Z 1 (wiederkehrend für jeweils einen begrenzten Zeitraum) und Z 2 (Vergünstigungen in Bezug auf solche Objekte); der Befund überträgt „wiederkehrend“ nicht mehr auf Z 2. |
| 4.1 | Der Satz der Frage zeigt jetzt beide Lesarten: `endeKumulativ` und `endeGetrennt` höchstens 380 Tage nach dem Beginn. |
| 4.2 | `nutzungsobjekt_noetig` heißt jetzt *ausgewiesen* (folgt unmittelbar aus `imAnwendungsbereich`). |
| 4.3 | Überschrift des Befunds in `TNG/Ruecktritt.lean`: „In Kalenderdaten ist jede Lage ab 2000 geordnet“. |
| 4.4 | `Ruecktritt.beginn` bleibt und ist über `Fristlage.beginnDatum_toTag` an die Kalenderrechnung gebunden (fängt die Mutation `max` → `min`, ohne eine Definition zu ändern). Im PR-Text „Refs #759“ mit dieser Begründung, nicht „Fixes“. |
| 4.5 | Docstring von `lage_abstaende_erreicht` nennt nur noch die vier Schranken. |
