# Semantische Prüfung: `KHVG/LaufzeitAllaussagen.lean` und neue Fragen in `Fragen/Kfzversicherung.lean`

Geprüfte Dateien:
* `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean` (neu)
* `AustrianLawLean/Fragen/Kfzversicherung.lean` (vier neue Fragen: `frage_kuendigung_letzter_tag`, `frage_kuendigung_erster_im_vormonat`, `frage_praemienerhoehung_vier_wochen`, `frage_anpassung_schaltjahr`)

**Prüfungsgrenze (Schwerpunkt 2):** Im Prüfverzeichnis liegen weder `AustrianLawLean/KHVG/Laufzeit.lean` noch die in `sources.txt` als nicht verfügbar gelisteten RIS-Texte (`NOR12154638`, `NOR40055764`, `NOR40088462`) vor. Ein unmittelbarer Wortlautabgleich gegen den Kopf von `KHVG/Laufzeit.lean` und die Gesetzestexte war daher nicht möglich; geprüft wurden die interne Konsistenz zwischen Prosa, Docstrings, Theoremen, Zahlenbeispielen und der Kennzeichnung von Lesarten (Issue #77) in den beiden vorliegenden Dateien.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen, Äquivalenzen und Monotonieaussagen in `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean` (`rechtzeitig_streng_gdw`, `rechtzeitig_milde_gdw`, `rechtzeitig_monoton`, `laufzeit_monatserster`, `laufzeit_sonst`, `kuendigung_zum_ablauf_gdw`, `milde_gewinnt_genau_einen_tag`, `erhoehung_fenster_mind`, `erhoehung_fenster_hoechstens`, `wirksam_grenzen`, `anpassung_monoton`, `anpassung_abstand`) zeigen in die im jeweiligen Docstring behauptete Richtung; die Quantifizierung über alle gültigen Daten ab 2000 ist vorhanden.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/Fragen/Kfzversicherung.lean` — `frage_kuendigung_letzter_tag` (Zeilen 93–94)
* **Klasse:** 2
* **Behauptung im Docstring:** „und zwar für jeden Beginn nicht an einem Monatsersten: bis zum Ende des Monats vor dem Beginnmonat **im Folgejahr** (`kuendigung_zum_ablauf_gdw`).“
* **Tatsächliche Aussage im Lean-Code:** Nach `kuendigung_zum_ablauf_gdw` (`AustrianLawLean/KHVG/LaufzeitAllaussagen.lean`, Zeilen 274–277) gilt für `b.tag ≠ 1` die Bedingung `12 * e.jahr + e.monat + 2 ≤ 12 * b.jahr + b.monat + 13`, also `12 * e.jahr + e.monat ≤ 12 * b.jahr + b.monat + 11` (höchstens 11 Monate nach dem Beginnmonat).
* **Warum das falsch ist (Gegenbeispiel):** Beginnt der Vertrag am **15. Jänner 2026** (`⟨2026, 1, 15⟩`), endet die erste Laufzeit am **1. Februar 2027**. Der elfte Monat nach Jänner 2026 ist **Dezember 2026**: Der letzte rechtzeitige Kündigungstag nach der strengeren Lesart ist der **31. Dezember 2026** — also noch im **Beginnjahr**, nicht im Folgejahr (der 31. Dezember 2027 läge zehn Monate nach Vertragsende). Die Formulierung „im Folgejahr“ stimmt nur für Beginnmonate ab Februar.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 2. `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean` — Dateikopf (Zeilen 30–32) und `anpassung_abstand` (Zeilen 399–401) sowie `AustrianLawLean/Fragen/Kfzversicherung.lean` — `frage_anpassung_schaltjahr` (Zeilen 131–132)
* **Klasse:** 3
* **Behauptung in Prosa:**
  * `LaufzeitAllaussagen.lean`, Zeilen 30–32: „zwischen zwei Erhöhungen und nach dem Versicherungsbeginn liegen mindestens 365 Tage (`anpassung_abstand`); die Grenze ist scharf (`anpassung_abstand_scharf`: Beginn am 29. Februar 2024, Erhöhung am 28. Februar 2025).“
  * `Fragen/Kfzversicherung.lean`, Zeilen 131–132: „nie weniger als 365 Tage nach Beginn oder der letzten Erhöhung (`anpassung_abstand`, `anpassung_abstand_scharf`).“
* **Tatsächliche Aussage im Lean-Code:** `anpassung_abstand` setzt `hz : anpassungZulaessig b (some l) e = true` voraus und beweist den 365-Tage-Abstand daher **nur** für den Fall, dass bereits eine frühere Erhöhung `l` vorliegt (`some l`). Der Fall `l = none` (erste Erhöhung nach Versicherungsbeginn — genau der Fall von `frage_anpassung_schaltjahr` und dem im Kopf zitierten Schärfebeispiel `29. Februar 2024` → `28. Februar 2025`) ist durch `anpassung_abstand` nicht mitbewiesen.
* **Vorschlag:** Entweder `anpassung_abstand` auf `l : Option Datum` verallgemeinern (für `b` allgemein und für `some l` zusätzlich `l`), oder einen eigenen Satz `anpassung_abstand_beginn` für `anpassungZulaessig b l e = true` mit beliebigem `l : Option Datum` ergänzen.

### 3. `AustrianLawLean/Fragen/Kfzversicherung.lean` — `frage_kuendigung_letzter_tag` (Zeilen 91–95)
* **Klasse:** 3
* **Behauptung / Gestaltung im Docstring:** Die Frage („Bis wann muss ich schriftlich kündigen, damit er nicht weiterläuft?“) ist eine W-Frage ohne Einleitung mit `Ja`, `Nein` oder `Offen`. Die Antwort nennt den `28. Februar 2027` unter Verweis auf die strengere Lesart (`Issue #77`, `KHVG/Laufzeit.lean`, Annahme 2) als „der letzte rechtzeitige Tag“, verschweigt aber im Text, dass die Frage nach der milderen Gegenlesart (Issue #77) anders ausgeht (`1. März 2027` noch rechtzeitig; erst in der Folgefrage `frage_kuendigung_erster_im_vormonat` offengelegt). Zudem wird Annahme 1 aus `KHVG/Laufzeit.lean` (keine Werktagsverschiebung) nicht erwähnt, obwohl der `28. Februar 2027` ein Sonntag ist.
* **Warum das relevant ist:** Ohne Nennung der offenen Gegenlesart und der fehlenden Werktagsverschiebung wirkt das konkrete Datum `28. Februar 2027` in der Antwort eindeutiger, als es im Modell und angesichts von Issue #77 tatsächlich ist.

---

## Klasse 4 — Kleinere Unschärfen

### 4. `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean` — Beispiel nach `anpassung_abstand` (Zeilen 410–415)
* **Klasse:** 4
* **Behauptung im Docstring:** „Anwendung von `erhoehung_fenster_mind` und `erhoehung_fenster_hoechstens`: Mitteilung am 31. Jänner 2027, die Monatsfrist endet am 28. Februar 2027 (28 Tage später): Kündigung am 28. Tag noch zulässig, am 32. Tag nicht.“
* **Tatsächlicher Lean-Code:** Für den `31. Jänner 2027` prüft das Beispiel Tag `28` (`true`) und Tag `29` (`false`), nicht Tag `32`. Tag `31` (`true`) und Tag `32` (`false`) werden für den im Docstring unerwähnten `16. Jänner 2027` geprüft. Außerdem erfolgt der Beweis per `by decide` statt über `erhoehung_fenster_mind`/`erhoehung_fenster_hoechstens` (die eigentliche Anwendung der Sätze steht erst im nächsten Beispiel, Zeilen 417–422).

### 5. `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean` — Beispiel zu `wirksam_grenzen` (Zeilen 424–426) und Dateikopf zu `rechtzeitig_monoton` (Zeile 25)
* **Klasse:** 4
* **Befund:**
  * Zu `wirksam_grenzen` (Zeilen 376–381) gibt es nur ein Beispiel (Zeile 426: Mitteilung `10. Jänner 2027`, Erhöhung `1. Februar 2027` → `10. Februar 2027`), das allein die 31-Tage-Obergrenze bei früherer Erhöhung zeigt. Es fehlen Beispiele für die beiden anderen Zweige des Satzes: das Erreichen der 28-Tage-Untergrenze (z. B. `kuendigungWirksamAb ⟨2027, 1, 31⟩ (tagNr 2027 2 1) = tagNr 2027 2 28`) sowie den Fall, dass die Erhöhung später als die Monatsfrist wirkt (z. B. `kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 4 1) = tagNr 2027 4 1`).
  * Im Dateikopf (Zeile 25) heißt es ohne Einschränkung „Frühere Erklärung ist nie schlechter (`rechtzeitig_monoton`)“, obwohl der Satz (Zeilen 138–142) nur für `kuendigungRechtzeitig` (strengere Lesart) und nicht auch für `kuendigungRechtzeitigMilde` bewiesen ist (im Theorem-Docstring Zeile 135 ist „(strengere Lesart)“ korrekt angegeben).

### 6. `AustrianLawLean/Fragen/Kfzversicherung.lean` — unvollständige bzw. einseitige Grenzabsicherungen (`frage_kuendigung_letzter_tag` Z. 100, `frage_kuendigung_erster_im_vormonat` Z. 110–112, `frage_praemienerhoehung_vier_wochen` Z. 124)
* **Klasse:** 4
* **Befund:** Drei der vier neuen Fragen sichern eine im Docstring genannte Grenze oder Doppelaussage im Theorem nur einseitig ab:
  * `frage_kuendigung_letzter_tag` (Zeile 100): Für den Beginn am `1. März 2026` wird nur `kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 1⟩) ⟨2027, 1, 31⟩ true = true` geprüft; es fehlt das Gegenstück `kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 1⟩) ⟨2027, 2, 1⟩ true = false` zum Beleg, dass der 31. Jänner der *letzte* rechtzeitige Tag ist. *(Hinweis: In `diff.patch`, Zeile 28, steht an dieser Stelle zudem noch `⟨2026, 3, 15⟩` statt `⟨2026, 3, 1⟩`.)*
  * `frage_kuendigung_erster_im_vormonat` (Zeilen 108, 110–112): Der Docstring sagt „der 2. März 2027 ist nach beiden zu spät“, das Theorem prüft aber nur `kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false` und nicht zusätzlich `kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false`.
  * `frage_praemienerhoehung_vier_wochen` (Zeile 124): Für die 31-Tage-Grenze am `16. Jänner 2027` wird nur `plusTage ⟨2027, 1, 16⟩ 31 = true` geprüft; es fehlt `kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 32) = false`.

### 7. `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean` — Dateikopf (Zeile 16)
* **Klasse:** 4
* **Behauptung:** „Der Vertrag bindet also mindestens 365 Tage und höchstens 396 Tage (ein Jahr und 31 Tage).“
* **Warum unscharf:** Arithmetisch ist `365 + 31 = 396`, aber das Maximum von 396 Tagen entsteht nicht aus einem Normaljahr plus 31 Tage (von einem Tag `≥ 2` bis zum nächsten Monatsersten sind es selbst in einem 31-Tage-Monat höchstens 30 Tage), sondern aus einem **Schaltjahr (366 Tage) plus 30 Tage** (wie in `laufzeit_grenzen`: `2. März 2027` bis `1. April 2028`).

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 4

## Erledigung

Der Prüfer hatte `KHVG/Laufzeit.lean` und die RIS-Texte nicht im Verzeichnis (Prüfungsgrenze oben); die Wortlaute stehen im Kopf von `KHVG/Laufzeit.lean`, das Modul behauptet keinen neuen Wortlaut.

| Fund | Erledigung |
|---|---|
| 1 (Klasse 2, „im Folgejahr“) | Berechtigt. Frage `frage_kuendigung_letzter_tag` (`Fragen/Kfzversicherung.lean`) nennt jetzt das Ende des elften bzw. zehnten Monats nach dem Beginnmonat mit beiden Beispielen (Beginn März 2026: Ende Februar 2027; Beginn Jänner 2026: Ende Dezember 2026). |
| 2 (Klasse 3, `anpassung_abstand` nicht für die erste Erhöhung) | Berechtigt. Neuer Satz `anpassung_abstand_beginn` (beliebiges `l : Option Datum`); Kopf und Frage verweisen auf beide Sätze. |
| 3 (Klasse 3, Frage ohne Ja/Nein/Offen, Werktag) | Berechtigt. Frage umformuliert (beginnt mit „Ja, nach beiden Lesarten“, nennt die Gegenlesart und dass der 28. Februar 2027 ein Sonntag ist und das Modell ohne Werktagsverschiebung rechnet). |
| 4 (Klasse 4, Docstring des Beispiels) | Berechtigt. Docstring nennt jetzt die wirklich geprüften Tage (28/29 und 31/32). |
| 5 (Klasse 4, Beispiele zu `wirksam_grenzen`, Kopf zu `rechtzeitig_monoton`) | Berechtigt. Zwei Beispiele für Untergrenze und späte Erhöhung ergänzt; Kopf nennt „strengere Lesart“. |
| 6 (Klasse 4, einseitige Grenzen in den Fragen) | Berechtigt. Je Gegenstück ergänzt (1. Februar 2027, 2. März 2027 nach der strengeren Lesart, 32. Tag). |
| 7 (Klasse 4, 396 Tage) | Berechtigt. Kopf: ein Schaltjahr von 366 Tagen plus höchstens 30 Tage. |
