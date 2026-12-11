# Semantisches Review vom 11. Dezember 2026: Datum, scharfe Länge einer Frist von n Monaten; LAG, Verjährung allgemein (unabhängige Gegenprüfung)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitte 3 und 4) und `CONTRIBUTING.md`. Gegenstand sind die Änderungen des Branches gegenüber `main` an `AustrianLawLean/Grundlagen/Datum.lean`, `AustrianLawLean/LAG/Urlaub.lean`, `AustrianLawLean/Fragen/Monatsfrist.lean`, `AustrianLawLean/Fragen/LandarbeitsG.lean`, `site/module.md`, `site/befunde.md` sowie das mitgelieferte Review `reviews/2026-12-11-datum-monatsfrist-scharf.md`. Der Bericht ist unabhängig vom Review des Autors geschrieben; dessen Zahlen wurden nachgerechnet, nicht übernommen.

## Gesamturteil: Inhalt richtig, zwei Stellen vor dem Merge nachbessern

Die drei Wünsche des Vorreviews (`reviews/2026-12-11-pr577-datum.md`) sind erfüllt. (a) `plusMonate_mono` und `plusMonate_mono_monate` haben je ein `example` (in `Grundlagen/Datum.lean`); beide Beispiele stimmen, das erste zeigt den nicht strengen Fall (30. und 31. Jänner 2023 enden beide am 28. Februar). (b) `LAG/Urlaub.lean`: `karenz_nie_frueher` (Richtung `k ≤ k'`, wie in Issue #717 gefragt), dazu `verjaehrt_iff`, `verjaehrt_bleibt`, `verjaehrung_tage`. (c) `Grundlagen/Datum.lean`: `monate_laenge` mit `monateUntergrenze` und `monateObergrenze`; die Schranken werden für `n` bis 24 (untere) bzw. bis 23 (obere) tatsächlich erreicht, zwei Monate sind 59 bis 62 Tage, sechs Monate 181 bis 184, zwei Jahre 730 oder 731 (`zwei_jahre_laenge`).

Die neun Hauptsätze, die stichprobenartig geprüft wurden, hängen nur von den Standardaxiomen ab; ohne `sorry`. Keine bestehende Definition wurde geändert (siehe unten). Die Richtungen aller Ungleichungen stimmen. Die Gesetzeszitate zu § 100 Abs 7 LAG stimmen mit dem Wortlaut im Modulkopf überein.

Zwei Befunde stimmen in Lean, sind in der Prosa aber zu weit gefasst (Klasse 3). Sie sollten vor dem Merge korrigiert werden. Die übrigen Punkte sind Wortlaut- und Etikettfragen (Klasse 4).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 5.

## Werkzeuge und Quellen

* **Diff gelesen** Datei für Datei, dazu die Definitionen, auf die die neuen Sätze bauen: `Datum.plusMonate`, `Datum.toTag`, `Datum.lt`, `Datum.le`, `plusMonate_klemmt`, `toTag_lt`, `plusMonate_mono`, `plusMonate_mono_monate`, `LAG.Urlaub.verjaehrt`, Annahme 3 im Kopf von `LAG/Urlaub.lean`.
* **Lean (Gegenprüfung):** Eine Testdatei unter `paket/tmp-review/` (danach gelöscht) importierte `Fragen/Monatsfrist`, `Fragen/LandarbeitsG` und `LAG/Urlaub` und ließ `#print axioms` für neun Deklarationen ausgeben: `monate_laenge`, `zwei_jahre_laenge`, `karenz_nie_frueher`, `verjaehrung_tage`, `verjaehrt_bleibt`, `frage_zwei_monate`, `frage_urlaub_verjaehrung_karenz` nur mit `propext`, `Classical.choice`, `Quot.sound`; `monate_untergrenze_erreicht` und `monate_obergrenze_erreicht` ohne Axiome. Die Module waren bereits übersetzt, keine Änderung am Code.
* **Python (datetime-Nachbau der Klemmregel)**, alle Beginntage vom 1. 1. 2000 bis 31. 12. 2400, `n` von 0 bis 60: Die Untergrenze `monateUntergrenze n` wird nie unterschritten, die Obergrenze `monateObergrenze n` nie überschritten. Die untere Grenze wird für `n` von 0 bis 24 erreicht, die obere für 1 bis 23. Für 24 Monate ist die obere Grenze 731 (Python), nicht 732. Die Schalttag-Regel in `LAG.Urlaub` (siehe Fund 3.1) hat keinen Gegenfall. Die untere Grenze wird übrigens auch für `n` von 25 bis 60 erreicht; das ist im Modell nicht bewiesen und in `Grundlagen/Datum.lean` ehrlich so benannt.
* **Rechtstext:** § 100 Abs 7 LAG im Cache (`.ris-cache/NOR40232719.txt`) stimmt mit dem Zitat im Modulkopf überein. § 108 Abs 2 BAO im Cache (`.ris-cache/NOR12043881.txt`) entspricht dem Zitat in `Fragen/Monatsfrist.lean` und im Kopf von `Grundlagen/Datum.lean`. § 32 Abs 2 AVG ist im Cache nicht enthalten; das Zitat stammt aus `AVG/Fristen.lean` und wurde hier nicht am Originaltext geprüft. Auf das RIS wurde nicht zugegriffen.
* **Judikatur:** Keine neue Rechtsprechung in diesem Beitrag. Die Spannung zu OGH 8 ObA 23/23z (Fund 3.2) stammt aus dem Modulkopf selbst und aus dem Modul `UrlG/Anspruch.lean`, das den Parallelfall führt.

## Klasse 1: Verdrehte Ungleichungen und Rundung

Keine Funde. Geprüft: `verjaehrt ende stichtag k = true` gilt genau dann, wenn `plusMonate ende (24 + k)` vor dem Stichtag liegt (`LAG/Urlaub.lean`, `verjaehrt_iff`). Daraus folgen „bis 730 Tage nicht verjährt“ und „ab 732 Tage verjährt“ richtig. `karenz_nie_frueher` hat die richtige Richtung: Wer mit `k'` Monaten Karenz verjährt ist, ist es mit dem kürzeren `k` auch. Die Untergrenze ist eine untere, die Obergrenze eine obere Schranke. Beispiel `plusMonate ⟨2026,12,31⟩ 24 = 2028-12-31` und `plusMonate ⟨2026,12,31⟩ 30 = 2029-06-30` (Beispiel zu `plusMonate_mono_monate`) stimmt. Die Rechnung 2029-01-01 gegen 2029-12-31 im Fragen-Beispiel stimmt ebenfalls.

## Klasse 2: Direkte sachliche Widersprüche

Keine Funde. Der Kopf von `Grundlagen/Datum.lean` und die Docstrings der neuen Sätze stimmen mit den Statements überein, bis auf die unten genannten Wortlautfragen. Die Fragen (`frage_zwei_monate`, `frage_sechs_monate`, `frage_urlaub_verjaehrung_karenz`) beantworten die gestellte Frage richtig: zwei Monate 59 bis 62 Tage, sechs Monate 181 bis 184 (Antwort „Nein“ auf „immer mindestens 26 Wochen“, 31. 1. bis 31. 7. 2026 sind 181 Tage), und die Karenz verkürzt die Verjährung nie.

## Klasse 3: Überzogene Behauptungen und nicht mitbewiesene Teile

### 3.1 `LAG/Urlaub.lean`: Die Schalttag-Regel für den 731. Tag ist nur an zwei Fällen bewiesen

**Stelle:** `AustrianLawLean/LAG/Urlaub.lean`, Kopf Zeile 83 („am 731. Tag je nachdem, ob ein 29. Februar in der Frist liegt (`verjaehrung_tag_731`)“); Docstring von `verjaehrung_tage` Zeilen 276 bis 280 („Am 731. Tag hängt es davon ab, ob ein 29. Februar in der Frist liegt“); Docstring von `verjaehrung_tag_731` Zeile 308 („Der 731. Tag nach dem Ende des Urlaubsjahres entscheidet sich am Schalttag“).

**Behauptung:** Allgemeine Regel: Der 731. Tag ist genau dann noch nicht verjährt, wenn ein 29. Februar in der Frist liegt.

**Lean:** `verjaehrung_tag_731` beweist nur zwei Einzelfälle (Ende 31. 12. 2025 und Ende 31. 12. 2026). Eine allgemeine Aussage, die die Schalttag-Bedingung mit `verjaehrt` verbindet, gibt es nicht. Die Regel stimmt zwar (Python: kein Gegenbeispiel für alle Enden von 2000 bis 2400), sie ist aber im Kernel nicht gesichert.

**Fix:** Entweder den allgemeinen Satz beweisen (Fallunterscheidung über `schaltjahr` der Jahre `j+1` und `j+2` nach dem Muster von `zwei_jahre_laenge`) oder die Prosa auf die beiden Beispiele beschränken („an zwei Fällen gezeigt“) und die allgemeine Regel als Lesart oder Ausblick kennzeichnen.

### 3.2 `LAG/Urlaub.lean` und `site/befunde.md` Zeile 260: „ab dem 732. Tag immer verjährt“ ohne Wortlaut-Vorbehalt; Spannung fehlt

**Stelle:** `AustrianLawLean/LAG/Urlaub.lean`, Kopf Zeilen 81 bis 85 (Befund „Verjährung allgemein“) und Docstring von `verjaehrung_tage` Zeilen 276 bis 280; `site/befunde.md` Zeile 260 („ab dem 732. Tag immer“).

**Behauptung:** Ohne Karenz ist der Urlaubsanspruch nach dem LAG ab dem 732. Tag immer verjährt.

**Befund:** Die Zahl stimmt (Lean und Python), aber das Ergebnis gilt nur nach dem Wortlaut. Der Modulkopf (Abschnitt „Rechtsprechung“) sagt selbst, dass das Modell die Frist nach dem Wortlaut rechnet und offen lässt, ob die Verjährung ohne Hinweis des Betriebs eintritt. Der OGH hat für den unionsrechtlich gesicherten Urlaub (§ 4 Abs 5 UrlG, RS0134421, 8 ObA 23/23z, Rz 13) die Gegenposition begründet. Die beiden Befundsätze lassen den Vorbehalt weg. Außerdem fehlt in `LAG/Urlaub.lean` ein Abschnitt `## Spannungen`, obwohl `AGENTS.md` Abschnitt 3 Punkt 8 und Abschnitt 4 Punkt 8 einen Eintrag verlangen, wenn Unionsrecht oder Höchstgericht den Wortlaut überlagern. Das Modul `UrlG/Anspruch.lean` führt den Parallelfall mit diesem Abschnitt.

**Fix:** Die Befundsätze auf „nach dem Wortlaut“ einschränken, im Modulkopf und in `site/befunde.md` gleichermaßen. In `LAG/Urlaub.lean` einen Eintrag `## Spannungen` mit der Art „Unionsrecht“ ergänzen: Wortlaut § 100 Abs 7 LAG, OGH 8 ObA 23/23z (Rz 13) zum UrlG, und dass die Übertragung auf das LAG eine Analogie ist, die das Modell nicht trifft.

## Klasse 4: Kleinere Unschärfen

### 4.1 `Grundlagen/Datum.lean`, `schaltjahre_abstand` (Zeile 993): Docstring missverständlich

„Von drei aufeinanderfolgenden Jahren auf ein Schaltjahr ist keines ein Schaltjahr“ liest sich wie „in drei aufeinanderfolgenden Jahren ist keines ein Schaltjahr“, und das ist falsch (2026 bis 2028 enthält 2028). Gemeint ist: Auf ein Schaltjahr folgen drei Jahre, von denen keines ein Schaltjahr ist. **Fix:** Satz umformulieren.

### 4.2 `Grundlagen/Datum.lean`, `monateObergrenze` (Zeile 910) und `zwei_jahre_laenge` (Zeile 1004): Begründung ungenau

Dort steht „weil zwei aufeinanderfolgende Jahre nie beide Schaltjahre sind“. Der Beweis braucht den Abstand bis drei Jahre (`schaltjahre_abstand` prüft `j+1`, `j+2`, `j+3`). Genauer und richtig: Schaltjahre liegen mindestens vier Jahre auseinander. **Fix:** „weil Schaltjahre mindestens vier Jahre auseinanderliegen (`schaltjahre_abstand`)“.

### 4.3 `LAG/Urlaub.lean`, `verjaehrt_bleibt` (Zeile 263): als Befund ausgewiesen, aber Entfaltung

Der Docstring sagt selbst „reine Ordnung der Daten, ausgewiesen: entfaltet `verjaehrt`, `Datum.lt` und `Datum.le`“. Der Modulkopf (Zeile 81) führt den Satz trotzdem unter den Befunden „Verjährung allgemein“. Das ist eine Entfaltung der Definition. **Fix:** Im Kopf als „Hilfssatz (Entfaltung)“ führen oder aus der Befundliste nehmen.

### 4.4 `LAG/Urlaub.lean`, `karenz_nie_frueher` (Zeile 241): Befundetikett für den Wortlaut

Der Satz ist die Umsetzung von „verlängert sich“ (§ 100 Abs 7 Satz 2 LAG) zusammen mit `Grundlagen.Datum.plusMonate_mono_monate`. Sachlich richtig und der in Issue #717 gewünschte Satz. Er bestätigt aber den Wortlaut und ist keine eigene Entdeckung. **Fix:** Im Docstring ausweisen („Entfaltung von § 100 Abs 7 Satz 2 in der Lesart der Annahme 3“).

### 4.5 `PLAN.md` nicht nachgezogen

`PLAN.md`, AP 163 („Offen 2 g“), sagt weiter, der allgemeine Satz für `LAG.Urlaub.verjaehrt` und die Länge einer Frist von `n` Monaten fehlten noch. Der Beitrag ändert `PLAN.md` nicht. Im Arbeitsbaum liegt außerdem eine nicht committete Änderung an `PLAN.md`, die nicht zum Beitrag gehört und hier nicht geprüft wurde. **Fix:** Beim Einarbeiten den Eintrag abhaken oder korrigieren.

## Prüfung der Definitionen und der Änderungen gegenüber main

* **Keine bestehende Definition geändert.** Der Diff enthält keine geänderte `def`, kein geändertes `theorem` außer dem Docstring von `karenz_verlaengert` (Zeilen entfernt, Befund umformuliert). `verjaehrt`, `plusMonate`, `toTag`, `monatsfrist_laenge`, `plusMonate_mono`, `plusMonate_mono_monate` und `verjaehrung_grenzen` sind unverändert. Die Änderungen in `site/module.md` (zwei Tabellenzeilen, bei den Zeilen 38 und 833) fügen nur Namen hinzu, die es gibt.
* **Beispiele** zu `plusMonate_mono`, `plusMonate_mono_monate`, `lt_of_toTag_lt`, `plusMonate_zwoelf_mehr`, `monate_laenge`, `karenz_nie_frueher`, `verjaehrt_bleibt`, `verjaehrung_tage` und `verjaehrung_tag_731` sind Instanzen, die die Hypothesen erfüllen; die Hypothesen sind also nicht leer. Die beiden Fragen mit Hypothese (`frage_urlaub_verjaehrung_karenz` mit `h : verjaehrt … 12 = true`) sind erfüllbar (Stichtag 1. 1. 2030).
* **Namen in Code-Schrift** in `site/befunde.md` und `site/module.md` (`monate_laenge`, `zwei_jahre_laenge`, `verjaehrung_tage`, `karenz_nie_frueher`, `monate_untergrenze_erreicht`, `monate_obergrenze_erreicht`, `verjaehrung_tag_731`) sind als Deklarationen vorhanden. `verify/check_links.sh` wurde nicht gelaufen.
* **Zahlen im Befundtext** (Klasse-4-Prüfung der Kopfrechnung): 59 bis 62, 181 bis 184, 546 bis 550 (18 Monate), 730/731, 732, 365/366 sind richtig. Die Beispieldaten 31. 1. bis 31. 3. 2026 (59), 1. 7. bis 1. 9. 2027 (62), 31. 1. bis 31. 7. 2026 (181), 1. 3. 2027 bis 1. 9. 2027 (184) und 1. 3. 2027 bis 1. 3. 2029 (731) sind nachgerechnet.
* **Zur mitgelieferten Review-Datei** `reviews/2026-12-11-datum-monatsfrist-scharf.md`: Ihre Zahlenaussagen (Lean, Beispiele) bestätigen sich. Die Prosa-Punkte 3.1 und 3.2 nennt sie nicht; sie ist in dieser Hinsicht zu günstig.

Keine Namen von Privatpersonen, keine Commit-Hashes und keine Git-Bereiche in diesem Bericht.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Prosa auf das Bewiesene eingeschränkt: Kopf von `LAG/Urlaub.lean` (Befund „Verjährung allgemein“), Docstring von `verjaehrung_tage` und von `verjaehrung_tag_731` sagen jetzt „am 731. Tag kommen beide Ausgänge vor“ und nennen die zwei Beispiele (Ende 31. 12. 2025 verjährt, Ende 31. 12. 2026 mit dem 29. 2. 2028 in der Frist nicht verjährt). Die allgemeine Schalttag-Regel wird nicht mehr behauptet. |
| 3.2 | Vorbehalt ergänzt: Kopf von `LAG/Urlaub.lean`, Docstrings von `karenz_nie_frueher` und `verjaehrung_tage` und der Befund in `site/befunde.md` sagen „nach dem Wortlaut“ und dass das Modell offen lässt, ob die Verjährung ohne Hinweis des Betriebs eintritt (mit Verweis auf den Abschnitt „Rechtsprechung“ des Kopfes, OGH 8 ObA 23/23z zum UrlG). Einen Abschnitt `## Spannungen` in `LAG/Urlaub.lean` legt der Beitrag nicht an: Zu § 100 Abs 7 LAG gibt es keine Entscheidung, der Kopf führt die Übertragung der UrlG-Rechtsprechung schon als offene **Analogie** (Issue #178, teilweise), und die Spannung selbst steht beim UrlG (`UrlG/Anspruch.lean`). Ein eigener Eintrag würde die offene Frage von Issue #178 nicht entscheiden, aber eine Spannung ohne Entscheidung zum LAG behaupten; das bleibt dem Issue überlassen. Die Lücke bestand schon vor diesem Beitrag. |
| 4.1 | Docstring von `schaltjahre_abstand`: „Auf ein Schaltjahr folgen drei Jahre, die keine Schaltjahre sind (die Schaltjahre liegen mindestens vier Jahre auseinander).“ |
| 4.2 | Docstrings von `monateObergrenze` und `zwei_jahre_laenge`: „weil Schaltjahre mindestens vier Jahre auseinander liegen und 24 Monate daher höchstens einen 29. Februar umfassen“. |
| 4.3 | `verjaehrt_bleibt` heißt im Docstring und im Kopf jetzt Hilfssatz (ausgewiesen), nicht Befund. |
| 4.4 | Docstring von `karenz_nie_frueher` sagt jetzt, dass der Satz inhaltlich die Übertragung von `Grundlagen.Datum.plusMonate_mono_monate` auf `verjaehrt` ist (das Gesetz ordnet die Karenz als Verlängerung an), keine eigene Wertung. Er bleibt der Satz, nach dem Issue #717 fragt. |
| 4.5 | `PLAN.md`, AP 163, Offen 2 g) vermerkt jetzt den allgemeinen Satz (`LAG.Urlaub.karenz_nie_frueher`, Issue #717). Die Länge einer Frist von `n` Monaten steht in `PLAN.md` nicht als offener Punkt; dort ist nichts nachzuziehen. Die nicht committete Änderung an `PLAN.md`, die das Review sah, war genau dieser Vermerk. |

Außerdem: Im Docstring von `karenz_verlaengert` steht jetzt „jeden gültigen Stichtag“ (wie in `karenz_nie_frueher`). Danach Bau der beiden Module und das ganze Gate grün.
