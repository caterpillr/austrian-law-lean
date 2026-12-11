# Semantisches Review vom 11. Dezember 2026: AP 209b und AP 203 (Schnittstelle `Verfeinerbar` / `Monoton` / `Exakt`, Exaktheit für read-once-Ausdrücke; #675, #636, #751)

Geprüft nach `AGENTS.md` (3.2 mit den neuen Kernlogik-Regeln und dem Unterpunkt „Schnittstelle für Offen-Ausgänge“); Maßstab in Gliederung und Strenge: `reviews/2026-12-11-ap208-kernlogik.md`. Gegenstand sind die **uncommitteten** Änderungen: neu `Grundlagen/WertungSchnittstelle.lean`; geändert `AustrianLawLean.lean`, `DSG/Grundrecht`, `DSG/Beschraenkung`, `IFG/Geheimhaltung`, `IFG/Pflicht`, `IFG/Zugang`, `AGENTS.md`, `site/module.md`; Bericht des Autors `paket/AP209b.json`.

Die Funde der Klasse 4 sind im Arbeitsbaum behoben (Prosa in fünf Dateien, ein neues Beispiel, ein Satz in `AGENTS.md`). **Kein Beweis und keine Definition ist geändert.** Keine git- oder gh-Schreibaktion, `PLAN.md` unberührt.

## Gesamturteil: committen: ja

**Die Mathematik stimmt, das Verhalten bleibt gleich, die Namen sagen, was gilt.** Es gibt **keinen Fund der Klassen 1 bis 3.** `Verfeinert` einer Eingabe-Lage ist die echte Informationsordnung (entschiedene Wertungen bleiben), `Exakt` und `offen_gdw` sind nicht leer (sie werden an `Wertung`-Ausdrücken, `geheim`, `geheimPrivat` und `Lage.istBeschraenkung` benutzt), die drei Gegenbeispiele beweisen, was ihre Namen sagen. Der Mutationstest (54 gültige Mutationen) ließ nur Überlebende übrig, die ein ungenutztes Feld treffen (`Entschieden` der Eingabetypen), und einen, den ein neues Beispiel jetzt tötet.

1. **Klasse 4, behoben:** (a) Die Definition `Exakt` verlangt nur `¬ Verfeinert (f a1) (f a2)` (einseitig), der Docstring und der Kopf sagten „keines verfeinert das andere“. Bei `EntschiedenMaximal` ist beides gleich (verschieden), im Allgemeinen nicht; Prosa auf die Definition gebracht. (b) „Exaktheit gilt nur read-once“ (Kopf, `AGENTS.md`, `site/module.md`) las sich, als sei Exaktheit außerhalb von read-once ausgeschlossen; bewiesen ist nur „read-once ⇒ exakt“ und das Gegenbeispiel `x ∨ ¬x`. (c) „Kleene ist nicht Supervaluation“ war nirgends erklärt; jetzt in einem Satz definiert. (d) Der Kopf begründete die Notwendigkeit der Disjunktheits-Bedingung mit `tertium_nicht_einmalig` (das nur `¬ Einmalig` zeigt); der Beleg ist `tertium_nicht_exakt`. (e) Kein Nicht-Leerheits-Beispiel mit entschiedener Konstante (`variablen (.const _)` durfte beliebig sein, ein Mutant überlebte): neues `beispiel_einmalig_konstante`. (f) Die Köpfe von `DSG/Beschraenkung` und `IFG/Geheimhaltung` nannten die neuen Sätze nicht; ergänzt, mit dem Hinweis, dass `beschraenkung` als Ganzes nur für den Ausgang `offenBeschraenkung` exakt bewiesen ist. (g) `AGENTS.md`: „Bestehende Module ziehen bei Berührung nach; rückwirkender Zwang ist das nicht.“ (Haralds Antwort b).
2. **Klasse 4, nicht behoben (Notiz):** `Verfeinerbar.Entschieden` eines **Eingabetyps** (Lage, Paar, Belegung) benutzt kein Satz; jede Änderung dieser Felder baut weiter (siehe Mutationstest). Im Kopf unter „Nicht modelliert“ vermerkt; Frage als Issue-Kandidat.

## Werkzeuge und Quellen

Keine Norm, keine Entscheidung (reine Logik, Kopf sagt es); kein RIS-Zugriff nötig. Gelesen: `AGENTS.md` ganz, `Grundlagen/WertungSchnittstelle.lean` ganz, alle Diffs, `Grundlagen/Wertung.lean` (Ordnung, `Monoton`, `wert_mono`), die Eingabe- und Ergebnistypen in `DSG/Beschraenkung` und `IFG/Geheimhaltung`, `paket/AP209b.json`.

* **Axiome** (`#print axioms`): `offen_gdw` und `Monoton.bestimmt_bleibt` keine; `einmalig_exakt`, `einmalig_offen_gdw`, `und_exakt`, `tertium_nicht_exakt`, `kleene_nicht_supervaluation`, `konstante_offen_nicht_exakt`, `wert_belege`, `Lage.istBeschraenkung_exakt`, `geheim_offen_gdw`, `geheimPrivat_monoton_exakt`: `propext`, `Classical.choice`; `beispiel_einmalig`, `beschraenkung_monoton` zusätzlich `Quot.sound`. Das ganze Gate (`verify/Axioms.lean`): 191 749 Deklarationen, nur die drei erlaubten.
* **Verhaltensvergleich** durch Wortlaut: die neun verschobenen Deklarationen (`entscheideWertung` und acht Sätze) alt (`git show HEAD:…/DSG/Grundrecht.lean`) gegen neu, Leerraum normiert: **alle neun gleich**. Satznamen vorher/nachher je Datei: in `DSG/Grundrecht` fehlen genau diese neun (sie stehen im neuen Modul), in den anderen vier Dateien kommen nur die neuen Sätze hinzu, nichts fehlt.
* **Mutationstest** in einer Schattenkopie (Quelldateien im Scratchpad kopiert und mutiert, Symlink-Wald der gebauten `.olean`-Dateien, mutierte Datei und alle Abhängigen mit `lean --root=… -o` gebaut; der Arbeitsbaum blieb unberührt). 54 Mutationen und die unveränderte Baseline (sie baut).
* **Gate** `$S/gate.sh` mit `BEGRENZT_MAX=5G` nach meinen Korrekturen.

## Die Prüfaufträge

### (1) Mathematische Korrektheit und Aussagekraft

* **`Verfeinerbar`** ist eine Klasse mit zwei Feldern ohne Gesetze. Das ist ehrlich (der Kopf sagt es) und hat eine Folge: Die Instanz muss selbst stimmen, die Schnittstelle prüft sie nicht. Sie stimmen: `Wertung` (`⊑` aus `Grundlagen.Wertung`, entschieden `≠ offen`), `Lage` in `IFG` (`Lage.Verfeinert`, `Lage.entschieden`), `Lage` in `DSG` (acht Felder, davon sieben Wertungen und `ziel` gleich; entschieden: die sieben Wertungen `≠ offen`; `Lage.Verfeinert` lässt Entschiedenes stehen).
* **`Monoton`** ist die richtige Richtung (Eingabe verfeinert ⇒ Ergebnis verfeinert). `monoton_belegung_gdw` (`Iff.rfl`) zeigt, dass es für Belegungen `Wertung.Monoton` ist.
* **`Exakt`** ist nicht automatisch wahr: Es verlangt für jedes offene Ergebnis zwei **entschiedene** Verfeinerungen mit `¬ Verfeinert (f a1) (f a2)`. Es ist leer nur dort, wo das Ergebnis nie offen ist; das ist die Absicht einer bedingten Aussage. Die Definition ist einseitig (siehe Klasse 4 a). Bei `EntschiedenMaximal` folgt die Verschiedenheit (`offen_gdw`); das haben Beweis und Kopf jetzt gleich. Die Bedingung ist nicht zu schwach, denn `x ∨ ¬x` erfüllt sie nicht (`tertium_nicht_exakt`), und nicht zu stark, denn `und`, `oder`, `nicht`, `geheim`, `geheimPrivat`, `istBeschraenkung` erfüllen sie.
* **`EntschiedenMaximal`:** Reflexivität und „entschieden bleibt unter jeder Verfeinerung gleich“. Für `Wertung` und flache Typen bewiesen (`wertung_maximal`, `flach_maximal`). Das DSG-`Ergebnis` ist (wegen `GleichBisAufGrund`) nicht maximal und wird nirgends damit benutzt; `Exakt` dort ist nur für `Lage.istBeschraenkung` (Ausgang `Wertung`) behauptet. Das stimmt mit dem Autor (`nicht_bewiesen`, erster Punkt).
* **`offen_gdw`** (Monoton ∧ Exakt ∧ EntschiedenMaximal ⇒ offen ⇔ zwei Verfeinerungen mit verschiedenen entschiedenen Ergebnissen). Richtung ⇒: `Exakt` und Reflexivität (aus `f a1 = f a2` folgte `Verfeinert (f a1) (f a1)`); Richtung ⇐: `bestimmt_bleibt` für beide, Widerspruch zu `f a1 ≠ f a2`. Die Voraussetzungen sind nötig und nicht zu stark; die Anwendungen (`geheim_offen_gdw`, `einmalig_offen_gdw`) sind echt (nicht leer).
* **`Einmalig`** (read-once: jede Variable höchstens einmal, keine Konstante `offen`): `var` wahr, `const w` verlangt `w ≠ offen`, `und`/`oder` verlangen Einmaligkeit der Teile und disjunkte Variablen, `nicht` reicht durch. Das sagt der Name. **Entschiedene Konstanten** sind zugelassen (`ja ∧ x`): richtig, denn dort bleibt `wert_belege` gültig (`entscheideWertung_bestimmt`). `wert_belege` ist der echte Kern: `e.wert (belege pos e b) = entscheideWertung (e.wert b) (ofBool pos)`; die Mutationen an `belege` (Richtung unter `nicht`, Richtung bei `var`, ein Teil von `und` vergessen) werden alle gefangen.
* **`einmalig_exakt` / `einmalig_offen_gdw`:** richtig, die Richtungen stimmen, die Voraussetzung `Einmalig e` ist nötig (nächster Punkt) und ausreichend.
* **Gegenbeispiele:** `kleene_nicht_supervaluation` beweist, was sie sagt: `x ∨ ¬x` ist bei `alleOffen` offen, bei `fun _ => ja` und `fun _ => nein` `ja` (beide sind Verfeinerungen von `alleOffen`, trivial). `tertium_nicht_exakt` beweist die Nicht-Exaktheit sauber (jeder entschiedene Wert ist `ja`, also verfeinert das erste das zweite). `konstante_offen_nicht_exakt` zeigt, dass die Konstante `offen` die Exaktheit bricht. `tertium_nicht_einmalig` zeigt nur `¬ Einmalig`; der Beleg für „die Disjunktheits-Bedingung ist nötig“ ist `tertium_nicht_exakt` (Kopf berichtigt, Klasse 4 d). Sie beweisen nur das, was sie behaupten: Ein Ausdruck ohne read-once kann exakt sein oder nicht; der Befund sagt jetzt „bewiesen ist nur read-once ⇒ exakt“.
* **Kleene-Einzelsätze** (`und_exakt`, `oder_exakt`, `nicht_exakt`): richtig, jeweils mit den Verfeinerungen `entscheideWertung _ .ja` und `_ .nein` (bei `nicht` umgekehrt) und `entscheideWertung_*_ja/nein` zum Umschreiben. Die Docstrings sagen das.
* **Nicht-Leerheit:** `beispiel_einmalig` (`x ∧ ¬y`: read-once, offen, beide `belege`-Verfeinerungen `ja` und `nein`) ist echt. Ein Beispiel mit **entschiedener Konstante** fehlte (und ließ einen Mutanten überleben): `beispiel_einmalig_konstante` (`ja ∧ x`) ergänzt. Das Ergebnis von `geheim` und `Lage.istBeschraenkung` ist an den Fach-Beispielen der Module belegt.

### (2) Verhaltenserhalt bei verschobenen Deklarationen

* **Definition und Sätze unverändert:** die neun verschobenen Deklarationen alt gegen neu zeichengleich (nach Entfernen von Leerraum). Das neue Modul fügt vier Sätze hinzu (`entscheideWertung_bestimmt`, `_und`, `_oder`, `_nicht`).
* **Kein Satz gelöscht:** vorher/nachher je Datei verglichen, siehe oben.
* **Aufrufer:** `DSG/Grundrecht` (öffnet die neun Namen gezielt), `DSG/Beschraenkung` (drei Namen, die übrigen mit Pfad `Grundlagen.WertungSchnittstelle.…`), `IFG/Geheimhaltung` (sieben Namen), `IFG/Pflicht` und `IFG/Zugang` (je drei Namen). Alle `open` sind **selektiv**; ein `open AustrianLawLean.Grundlagen.WertungSchnittstelle` ohne Klammer gibt es nirgends. Kein Verweis `Grundrecht.entscheideWertung…` mehr im Quelltext (`grep`; nur in alten Reviews). Die privaten Kopien in `ABGB/Adoption` und `ABGB/AdoptionEnde` (je eine) bleiben, wie vom Maintainer entschieden, bis AP 209c; sie liegen in eigenen Namensräumen und stoßen mit nichts zusammen.
* **Docstrings:** die vierzehn in AP 208 beanstandeten Hilfsdeklarationen ohne Docstring (neun nach `Grundlagen/WertungSchnittstelle` verschoben, fünf in `DSG/Grundrecht` geblieben) haben jetzt Docstrings, und `entscheideWertung` steht in `Grundlagen`, wie das Review AP 208 empfohlen hat. Das schließt dessen Nit.

### (3) Neue Sätze in DSG/Beschraenkung und IFG/Geheimhaltung

* **`beschraenkung_monoton`:** nicht trivial. Die Ordnung des Ergebnisses ist „offen (auch `offenBeschraenkung`) oder `GleichBisAufGrund`“; für die entschiedenen Ausgänge braucht der Beweis `beschraenkung_bestimmt_bleibt`. Die Instanz-Ordnung ist ehrlich als „bis auf den Grund einer Verletzung“ bezeichnet. Eine „immer wahr“-Ordnung bricht den Beweis (Mutationstest).
* **`Lage.istBeschraenkung_exakt`:** stimmt mit dem Namen. `l1`: Zustimmung und lebenswichtig soweit offen `nein` ⇒ Beschränkung `ja`; `l2`: soweit offen `ja` ⇒ `nein`. Die Beweise brauchen `entscheideWertung_oder_*` und `entscheideWertung_nicht_*`; `und` statt `oder` in `istBeschraenkung` bricht ihn.
* **`Lage.istBeschraenkung_monoton_exakt`:** Zusammenfassung, richtig. **`beschraenkung` selbst ist nicht als `Exakt` bewiesen** (nur `beschraenkung_exakt` für den Ausgang `offenBeschraenkung`); der Autor sagt das ehrlich, der Kopf jetzt auch.
* **`geheim_monoton_exakt`, `geheimPrivat_monoton_exakt`, `geheim_offen_gdw`:** nicht trivial. `geheim_offen_gdw` ist „⇐ neu aus der Monotonie“ und „⇒ aus `geheim_exakt`“, beide über `offen_gdw` und `flach_maximal`; `geheim l1 = geheim l2` statt `≠` bricht den Satz. `geheimPrivat_monoton_exakt` benutzt das Paar `Lage × Wertung`; ein Mutant, der die zweite Komponente ignoriert, wird gefangen.

### (4) `AGENTS.md`

* Der neue Unterpunkt steht unter **3.2 Kernlogik-Regeln** und ist als Regel für **neue** Fach-Ergebnistypen formuliert („Neue Fach-Ergebnistypen … bekommen …“). Haralds Antwort (b) ist jetzt ausdrücklich im Text: „Bestehende Module ziehen bei Berührung nach; rückwirkender Zwang ist das nicht.“
* **Korrigiert:** „Exaktheit gilt nur read-once“ → „Exaktheit ist für read-once-Ausdrücke bewiesen …; sonst kann sie fehlen, denn Kleene ist nicht Supervaluation“.
* Der Absatz ist kurz (sieben Zeilen), nennt jede Zahl und jeden Namen belegt. Das **Gate prüft die Regel nicht** (anders als die drei Regeln darüber); das ist beschrieben nicht behauptet (kein „das Gate prüft“).

### (5) Mutationstest

54 gültige Mutationen plus Baseline. Getötet: 48, überlebt: 6 (unten). Mutiert wurden: `Einmalig` (Konstante offen erlaubt, Disjunktheit weg bei `und` und `oder`, Disjunktheit invertiert, `nicht` und `var` geändert), `Exakt` (Richtung der Unvereinbarkeit, Verfeinerung falsch herum, `Entschieden` weg, Voraussetzung `entschieden` statt offen), `Monoton` (beide Richtungen), `EntschiedenMaximal` (je Komponente), `flach` (vier Varianten), die Instanzen `Wertung` (zwei), Paare (drei), Belegungen (zwei), `entscheideWertung` (zwei), `belege` (drei), `variablen` (drei), `tertiumNonDatur`, `alleOffen`, `beispiel_einmalig` (zwei), `konstante_offen_nicht_exakt`, `einmalig_offen_gdw`, `offen_gdw` (zwei); in `DSG/Beschraenkung` Instanz `Lage` und `Ergebnis` (je zwei), `istBeschraenkung` (zwei), Verfeinerung `l1`, Ausgang von `beschraenkung`; in `IFG/Geheimhaltung` die zwei Instanzen, `geheim_offen_gdw`, `geheimPrivat_monoton_exakt`.

**Überlebende:**

| Nr. | Mutation | Warum überlebt | Urteil |
| --- | --- | --- | --- |
| 22 | Paar-Instanz: `Entschieden` mit `∨` statt `∧` | `Entschieden` eines Eingabetyps benutzt kein Satz | Klasse 4, Notiz im Kopf |
| 24 | Belegung: `Entschieden` mit `∃` statt `∀` | ebenso | ebenso |
| 44 | DSG-`Ergebnis`: `Entschieden` ohne `∀ st, e ≠ .offen st` | `Entschieden` des DSG-`Ergebnis` nirgends benutzt | ebenso |
| 45 | DSG-`Lage`: `zustimmung ≠ .offen` aus `Entschieden` gestrichen | Eingabe-`Entschieden` ungenutzt | ebenso |
| 51 | IFG-`Lage`: `Entschieden := fun _ => True` | ebenso | ebenso |
| 32 | `variablen (.const _) = [0]` statt `[]` | kein Beispiel mit Konstante | **behoben** durch `beispiel_einmalig_konstante` (der Mutant stirbt jetzt) |

Kein Überlebender gefährdet eine Aussage der Schnittstelle: Sie betreffen nur das Feld `Entschieden` der **Eingabe**, das `Monoton` und `Exakt` nie lesen. Bei den Beweisen heißt „bemerkt“, dass der Build bricht.

### (6) `site/module.md`, `code-ohne-api`, Gate

* Die Zeile für `Grundlagen/WertungSchnittstelle.lean` ist plausibel; ich habe „Exaktheit nur read-once“ zu „Exaktheit für read-once-Ausdrücke“ geändert. In Code-Schrift stehen nur echte API-Namen (`Verfeinerbar`, `Monoton`, `Exakt`, `offen_gdw`, `und_exakt`, …); `verify/check_links.sh` löst alle auf. `site/code-ohne-api.txt` ist unverändert und nicht nötig.
* Zeilen `IFG/Geheimhaltung` (`geheim_monoton_exakt`, `geheim_offen_gdw`) und `DSG/Beschraenkung` (`beschraenkung_monoton`, `Lage.istBeschraenkung_exakt`): die Namen gibt es.
* `python3 verify/kernlogik.py`: 0 harte Verstöße, Bestand 1529 unverändert, zwei alte Warnungen (`KMG/Prospektverfahren`, `StGB/FahrlaessigeToetung`).

### (7) Sicherheit

Kein `sorry`, `axiom`, `native_decide`, `unsafe` (`grep`, Gate); nichts in `.github/`, `tools/`, `verify/` geändert (`git status`). Lean nur über `tools/begrenzt.sh` (`BEGRENZT_MAX=5G`, auch die Mutationen).

## Offen, ohne Folgen für den Commit

* **Antwort (a) des Maintainers:** Exaktheit der EMRK-Schablone (offen je Stufe) als Issue-Kandidat unten, nicht jetzt.
* **Antwort (c):** Die privaten Kopien von `entscheideWertung` in `ABGB/Adoption` und `ABGB/AdoptionEnde` werden in AP 209c ersetzt (Issue-Kandidat unten als Notiz).
* Bewusst nicht geprüft: die übrigen rund 55 Module mit Offen-Ausgängen (AP 209c), der Mietvertrags-Check (#636), UIG, `IFG.Pflicht`, `IFG.Zugang`, LFG (#751) sind nicht an die Schnittstelle angeschlossen; die Schnittstelle selbst ist dafür bereit.

## Issue-Kandidaten

### Soll die Eingriffsschablone `EMRK.Eingriff` einen Exaktheitssatz für `offen` je Stufe bekommen, damit `DSG.Beschraenkung.beschraenkung` als Ganzes `Exakt` ist?

`beschraenkung_exakt` deckt nur den Ausgang `offenBeschraenkung`; für `Ergebnis.offen st` (die Stufen der Schablone) fehlt ein Satz in `EMRK.Eingriff`. Der Satz wäre die Voraussetzung für `Exakt beschraenkung`. Vorschlag: als eigenes Paket nach AP 209c prüfen, ob die Schablone read-once ist (`verhaeltnismaessig` als `und` zweier Wertungen ist es) und `EMRK.Eingriff.pruefe` monoton und exakt anschließen.

### Sollen die privaten Kopien von `entscheideWertung` in `ABGB/Adoption` und `ABGB/AdoptionEnde` durch `Grundlagen.WertungSchnittstelle.entscheideWertung` ersetzt werden?

Die beiden Module haben je eine private Kopie (`private def entscheideWertung`). Seit AP 209b gibt es die gemeinsame Fassung. Vorschlag: bei AP 209c ersetzen (kein Verhalten ändert sich); `AGENTS.md` verlangt es für neue Module schon.

### Soll `Verfeinerbar.Entschieden` für Eingabetypen benutzt werden oder entfallen?

Das Feld gibt es für Eingaben (`Lage`, Paare, Belegungen) und für Ergebnisse; `Monoton` und `Exakt` lesen es nur für das Ergebnis. Die Instanzen für Eingaben sind damit ungeprüft (Mutationstest: jede Änderung baut). Vorschlag: einen Satz ergänzen, der es braucht (etwa „eine entschiedene Lage hat ein entschiedenes Ergebnis“, für `geheim` ist es `geheim_entschieden`), oder das Feld für Eingaben streichen und die Klasse in zwei teilen.

### Gibt es eine Kompositionsregel für Exaktheit bei Fach-Funktionen (und, oder, nicht über getrennte Eingaben)?

Bewiesen ist die Exaktheit nur für `Wertung.Ausdruck` über Belegungen (`einmalig_exakt`) und je Fach-Funktion einzeln (`geheim_exakt`, `geheimPrivat_exakt`, `Lage.istBeschraenkung_exakt`). Eine allgemeine Regel („`und` zweier exakter Funktionen auf getrennten Eingaben ist exakt“) steht aus; sie würde die Einzelbeweise in AP 209c kürzen. Vorschlag: nach den ersten zehn angeschlossenen Modulen entscheiden, ob sie sich lohnt.

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung (`$S/gate.sh`, `BEGRENZT_MAX=5G`), alles grün (**`GATE-OK`**):

* `lake build AustrianLawLean --wfail`: Build completed successfully (2 817 Jobs).
* `verify/check_sources.sh`: OK: Quellen; Kernlogik 0 harte Verstöße, Bestand 1529.
* `lake env lean verify/Axioms.lean`: OK, 191 749 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK.
* `verify/check_links.sh`: OK, alle Verweise auf die API sind auflösbar (175 812 Einträge im Index).
* `git status`: geändert sind die im Auftrag genannten acht Dateien (meine Korrekturen: Prosa in `Grundlagen/WertungSchnittstelle.lean`, `DSG/Beschraenkung.lean`, `IFG/Geheimhaltung.lean`, `AGENTS.md`, `site/module.md`; ein neues Beispiel in `Grundlagen/WertungSchnittstelle.lean`); neu: das Modul `Grundlagen/WertungSchnittstelle.lean` und diese Datei. Nichts committet, nichts mit `git add` vorgemerkt, kein Push, keine Issues, kein `git stash`.
