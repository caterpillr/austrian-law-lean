# Semantische Prüfung: Familie OFG 1947 und KOVG 1957

Geprüfte Dateien:
* `AustrianLawLean/KOVG/Minderung.lean`
* `AustrianLawLean/KOVG/Rente.lean`
* `AustrianLawLean/KOVG/Anspruch.lean`
* `AustrianLawLean/OFG/Anspruch.lean`
* `AustrianLawLean/OFG/Leistungen.lean`
* `AustrianLawLean/Fragen/Kriegsopfer.lean`

Abgeglichene RIS-Quellen im Cache (`sources/`): `NOR12094283.txt` (§ 1 KOVG), `NOR12094285.txt` (§ 3 KOVG), `NOR12107075.txt` (§ 4 KOVG), `NOR12094287.txt` (§ 5 KOVG), `NOR40094967.txt` (§ 7 KOVG), `NOR40094968.txt` (§ 9 KOVG), `NOR12094293.txt` (§ 10 KOVG), `NOR40094969.txt` (§ 11 KOVG), `NOR40067003.txt` (§ 1 OFG), `NOR40136925.txt` (§ 4 OFG), `NOR40170130.txt` (§ 11 OFG). Die zitierten VwGH-Rechtssätze (`2001/09/0097`, `2013/09/0136`, `2009/09/0062`, `2012/11/0001`) liegen nicht als eigene Dateien in `sources/` vor und wurden daher auf innere Konsistenz und transparente Abgrenzung im Dateikopf geprüft.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`20 ≤ m`, `50 ≤ s`, `90 ≤ s`, `m < 20`, `monateMde50 < 6`, `12 ≤ haftMonate`, `6 ≤ haftMonate`, `freiheitsverlustMonate < 3`, `mdeProzent < 50`, `75 ≤ alter`, `Datum.le`) und Monotonie-Sätze (`rentenAnspruch_mono`, `prozent_mono_tabelle`, `vermutetMde_mindestens`, `vermutetMde_mono`) weisen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 § 5 Satz 1 KOVG verlangt bei vorsätzlicher Herbeiführung kein Strafurteil
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Anspruch.lean`, Z. 39–40 (`## Befunde`), Z. 74–80 (`Sachverhalt.vorsatzVerurteilt`, `ausgeschlossen`), Z. 101–103 (`beispielAusnahme`), Z. 119–123 (`ausschluss_braucht_verurteilung`)
* **Behauptung:** „Nur Vorsatz mit rechtskräftiger Verurteilung schließt aus“ (`## Befunde`, Z. 39; ebenso Docstring von `ausschluss_braucht_verurteilung`, Z. 119).
* **Tatsächlicher Rechtstext / Lean-Code:** § 5 Satz 1 KOVG (`NOR12094287.txt`) normiert zwei eigenständige, durch „oder“ verbundene Ausschlussgründe: (1) „Hat der Beschädigte das schädigende Ereignis vorsätzlich herbeigeführt“ (**ohne** Strafurteil) **oder** (2) „durch eine gerichtlich strafbare, mit Vorsatz begangene und mit mehr als einjähriger Freiheitsstrafe bedrohte Handlung veranlaßt, derentwegen er mit rechtskräftigem Strafurteil schuldig erkannt worden ist“. Das Modell fasst beide Alternativen im Feld `vorsatzVerurteilt : Bool` zusammen und verlangt stets eine rechtskräftige Verurteilung.
* **Gegenbeispiel:** Ein Beschädigter führt das schädigende Ereignis vorsätzlich herbei (ohne Ausnahme nach § 5 Z 1–4 und ohne rechtskräftige Verurteilung, `vorsatzVerurteilt := false`). Nach § 5 Satz 1 Alt. 1 KOVG besteht keine Versorgungsberechtigung; im Modell liefert `ausgeschlossen` jedoch `false` und `anspruch` `.ja`. Auch `beispielAusnahme` (Selbstmord nach Z 1) setzt sachwidrig `vorsatzVerurteilt := true`.

### 2.2 Frage 4 verneint Opferanerkennung bei 10 Monaten politischer Haft entgegen § 1 Abs 2 lit b OFG
* **Datei / Zeilen:** `AustrianLawLean/Fragen/Kriegsopfer.lean`, Z. 40–47 (`frage_zehn_monate_haft`)
* **Behauptung:** Frage: „Ich war 1944 zehn Monate aus politischen Gründen in Haft, ohne besonders schwere körperliche oder seelische Leiden. Bin ich deshalb als Opfer anerkannt?“ Antwort: „Nein, aus dieser Haft allein nicht.“
* **Tatsächlicher Rechtstext / Lean-Code:** Die Antwort prüft ausschließlich `lit1e` (§ 1 Abs 1 lit e OFG: Opfer des Kampfes, 12 Monate bzw. 6 Monate mit schweren Leiden). Nach **§ 1 Abs 2 lit b OFG** (`NOR40067003.txt`), der in `AustrianLawLean/OFG/Anspruch.lean` als `abs2b` selbst modelliert ist, genügt jedoch bereits ein „Verlust der Freiheit durch mindestens drei Monate“ aus politischen Gründen für die Anerkennung als **Opfer der politischen Verfolgung** (mit Opferausweis nach § 4 Abs 3 OFG).
* **Gegenbeispiel:** Bei 10 Monaten politischer Haft im Jahr 1944 (`freiheitsverlustMonate := 10`, `grund := .ja`, `kausal := .ja`) ist `10 ≥ 3` erfüllt, sodass `abs2b` (und damit `anerkannt`) `.ja` ergibt. Im Theorem `frage_zehn_monate_haft` wird statt `anerkannt` nur `lit1e` geprüft und `freiheitsverlustMonate` bleibt auf `0` (aus `beispielGesund`). Die pauschale Antwort „Nein, aus dieser Haft allein nicht“ widerspricht § 1 Abs 2 lit b OFG; verneint wird nur die Anerkennung als Kampfopfer nach § 1 Abs 1 lit e (mit Amtsbescheinigung).

### 2.3 Überschrift in `## Befunde` widerspricht eigenem Text und Theorem `schwerbeschaedigt_45`
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Minderung.lean`, Z. 46–48 (`## Befunde`), Z. 93 (`schwerbeschaedigt_45`)
* **Behauptung:** Überschrift in Z. 46: „**Schwerbeschädigt ab 50 vH, nicht ab 45 vH:**“
* **Tatsächlicher Lean-Code:** Der unmittelbar folgende Satz (Z. 46–47) und `schwerbeschaedigt_45` (`schwerbeschaedigt 45 = some true`) zeigen genau das Gegenteil: Über `mitumfasst 45 = some 50` ist bereits der Rohwert **45 vH** schwerbeschädigt.
* **Gegenbeispiel:** `schwerbeschaedigt 45 = some true` (Stufe 50 vH wird beim Rohwert ab 45 vH erreicht).

### 2.4 Widerspruch zwischen KOVG-Maßstab / „Rohwert“ und `abs2c` bei 45 vH MdE
* **Datei / Zeilen:** `AustrianLawLean/OFG/Anspruch.lean`, Z. 54–55 (Annahme 2), Z. 92–93 (`Tatsachen.mdeProzent`), Z. 127–130 (`abs2c`)
* **Behauptung:** Annahme (2) (Z. 54–55) besagt, die MdE nach § 1 Abs 2 lit c OFG sei „der Wert nach dem KOVG-Maßstab (§ 7 und **§ 9 Abs 1 KOVG**, siehe `KOVG/Minderung.lean`)“; der Docstring von `Tatsachen.mdeProzent` (Z. 92) bezeichnet das Feld ausdrücklich als „(**Rohwert**)“.
* **Tatsächlicher Lean-Code:** `abs2c` prüft unmittelbar `if decide (t.mdeProzent < 50) then .nein`, ohne `KOVG.Minderung.mitumfasst` anzuwenden.
* **Gegenbeispiel:** Ein Rohwert von `mdeProzent := 45` ergibt nach § 9 Abs 1 KOVG (`KOVG.Minderung.mitumfasst 45 = some 50`) eine festgestellte MdE von **50 vH** (§ 9 Abs 1 Satz 3 KOVG schließt die Mitumfassung nur für den Grundrentenanspruch bei 20 vH aus, nicht für 50 vH). Dennoch liefert `abs2c` für `mdeProzent := 45` das Ergebnis `.nein`. Entweder erwartet `abs2c` bereits die festgestellte Stufe (Widerspruch zu „Rohwert“ in Z. 92), oder `abs2c` wendet § 9 Abs 1 KOVG nicht an (Widerspruch zu Annahme 2 und § 1 Abs 2 lit c OFG).

### 2.5 Falsche Inkrafttretensdaten im Dateikopf von `KOVG/Anspruch.lean`
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Anspruch.lean`, Z. 6–8 (Dateikopf)
* **Behauptung:** „§ 1 (`NOR12094283`, seit 12. 7. 1957)“ und „§ 5 (`NOR12094287`, seit 12. 7. 1957)“.
* **Tatsächliche RIS-Quellen im Cache:** Laut `sources/NOR12094283.txt` steht § 1 KOVG (zuletzt geändert durch BGBl. Nr. 319/1961) in dieser Fassung seit **01.01.1962** in Kraft; laut `sources/NOR12094287.txt` steht § 5 KOVG (zuletzt geändert durch BGBl. Nr. 94/1975) seit **01.01.1976** in Kraft. Nur § 3 (`NOR12094285.txt`) gilt seit 12.07.1957.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `erhoeht` nach § 11 Abs 2 KOVG prüft nicht die Voraussetzung „Schwerbeschädigter“
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Rente.lean`, Z. 47–57 (`## Annahmen`, `## Nicht modelliert`), Z. 88–99 (`erhoehungBeginn`, `erhoeht`)
* **Behauptung:** `erhoeht` modelliert „§ 11 Abs 2 KOVG: Die Erhöhung gilt am Stichtag `stichtag`, wenn dieser nicht vor ihrem Beginn liegt“; weder `## Annahmen` noch `## Nicht modelliert` weisen aus, dass die Schwerbeschädigteneigenschaft nicht geprüft wird.
* **Tatsächlicher Rechtstext / Lean-Code:** § 11 Abs 2 KOVG (`NOR40094969.txt`) gewährt die Erhöhung ausdrücklich nur „männlichen **Schwerbeschädigten**“ bzw. „weiblichen **Schwerbeschädigten**“ (MdE ab 50 vH, § 9 Abs 2 KOVG). `erhoeht` nimmt keinen MdE- oder Schwerbeschädigten-Parameter entgegen.
* **Gegenbeispiel:** Ein männlicher Beschädigter mit 30 vH MdE (geb. 14. 12. 1966) erhält am 1. 1. 2027 von `erhoeht` den Wert `true`, obwohl er kein Schwerbeschädigter ist und nach § 11 Abs 2 KOVG keinen Anspruch auf die Erhöhung hat.

### 3.2 `prozent_tabelle_sprung` beweist die 10-Punkte-Schritte von 20 bis 70 vH nicht mit
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Rente.lean`, Z. 34–37 (`## Befunde`), Z. 107–109 (`prozent_tabelle_sprung`)
* **Behauptung:** `## Befunde` (Z. 34–37) stützt auf `prozent_tabelle_sprung` die Aussage „Von 20 bis 70 vH steigt der Hundertsatz in Zehnerschritten um 10 Prozentpunkte (aus 10, 20, … 60). Von 70 auf 80 vH springt er auf 80 vH …“, und der Docstring von `prozent_tabelle_sprung` (Z. 107) sagt: „Der Sprung von 70 auf 80 vH ist 20 Punkte (60 auf 80), **vorher 10 Punkte**“.
* **Tatsächlicher Lean-Code:** `prozent_tabelle_sprung` beweist ausschließlich `prozentVon 70 = some 60 ∧ prozentVon 80 = some 80 ∧ prozentVon 90 = some 100 ∧ prozentVon 100 = some 100`. Die Schritte unterhalb von 70 vH (insbesondere die Stufen 40, 50 und 60 vH) werden weder in `prozent_tabelle_sprung` noch in `prozent_beispiele` bewiesen.

### 3.3 `feststehend_schlaegt_offen` beweist den Vorsatz-Fall aus `## Befunde` nicht mit
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Anspruch.lean`, Z. 36–38 (`## Befunde`), Z. 110–113 (`feststehend_schlaegt_offen`)
* **Behauptung:** `## Befunde` (Z. 36–38) nennt zu `feststehend_schlaegt_offen` zwei Fälle: „Fehlt die österreichische Staatsbürgerschaft (§ 3 Abs 1) **oder ist der Vorsatz rechtskräftig festgestellt und keine Ausnahme nach § 5 gegeben**, ist das Ergebnis ‚nein‘, auch wenn die Kausalität offen ist.“
* **Tatsächlicher Lean-Code:** `feststehend_schlaegt_offen` beweist nur das Einzelbeispiel `{ beispielErfuellt with staatsbuerger := false, ursaechlich := .offen } = .nein`. Der zweite Teil (Ausschluss nach § 5 bei offener Kausalität) ist nicht bewiesen.

### 3.4 Hinterbliebene (§ 1 Abs 3 lit a–d OFG) fehlen in `ausweis` ohne Ausweis in `## Nicht modelliert`
* **Datei / Zeilen:** `AustrianLawLean/OFG/Leistungen.lean`, Z. 11–15 (Zitate § 4 Abs 1 und 3), Z. 50–55 (`## Nicht modelliert`), Z. 73–90 (`Anspruchsgrund`, `ausweis`)
* **Behauptung / Zitat:** Der Dateikopf zitiert § 4 Abs 1 und Abs 3 OFG einschließlich der Hinterbliebenen nach § 1 Abs 3 lit a–d; `## Nicht modelliert` schließt jedoch nur „Die Hinterbliebenenrente (§ 11 Abs 3)“ aus, nicht die Ausweisausstellung für Hinterbliebene nach § 4 Abs 1 und Abs 3.
* **Tatsächlicher Lean-Code:** `Anspruchsgrund` und `ausweis` kennen ausschließlich Opfer nach § 1 Abs 1 und Abs 2 (`kampf`, `verfolgungGesundheit`, `verfolgungSonst`).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Fehlende beidseitige Schwellen-Absicherung in `OFG/Anspruch.lean`
* **Datei / Zeilen:** `AustrianLawLean/OFG/Anspruch.lean`, Z. 106–166 (`lit1e`, `abs2b`, `abs2c`)
* **Befund:** Für den Zeitraum (5./6. 3. 1933 und 9./10. 5. 1945), `lit1d` (5/6 Monate) und `lit1e` ohne schwere Leiden (11/12 Monate) sind beide Seiten der Schwelle abgesichert. Es fehlen jedoch beidseitige Grenzsätze für:
  * `abs2c` an der Grenze **49 / 50 vH** (kein Satz ruft `abs2c` direkt auf); Vorschlag: `theorem abs2c_grenze : abs2c { beispielGesund with mdeProzent := 49 } = .nein ∧ abs2c { beispielGesund with mdeProzent := 50 } = .ja := by decide`
  * `abs2b` an der Grenze **2 / 3 Monate** (kein Satz ruft `abs2b` direkt auf); Vorschlag: `theorem abs2b_grenze : abs2b { beispielGesund with freiheitsverlustMonate := 2 } = .nein ∧ abs2b { beispielGesund with freiheitsverlustMonate := 3 } = .ja := by decide`
  * `lit1e` an der Grenze **5 / 6 Monate Haft mit schweren Leiden**; Vorschlag: `theorem haft_mit_schweren_6 : lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 5, schwereLeiden := .ja } = .nein ∧ lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 6, schwereLeiden := .ja } = .ja := by decide`
  * `lit1e` an der Grenze **11 / 12 Monate Freiheitsbeschränkung**; Vorschlag: `theorem freiheitsbeschraenkung_12 : lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, freiheitsbeschraenkungMonate := 11 } = .nein ∧ lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, freiheitsbeschraenkungMonate := 12 } = .ja := by decide`

### 4.2 Randfälle bei `schwerbeschaedigt` und `erwerbsunfaehig` in `KOVG/Minderung.lean`
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Minderung.lean`, Z. 92–98 (`schwerbeschaedigt_35`, `erwerbsunfaehig_grenze`)
* **Befund:**
  * Für `schwerbeschaedigt` wird neben `45` (`some true`) der Wert `35` (`some false`) geprüft; der letzte geregelte Wert unterhalb von `45` ist jedoch **`40`** (`schwerbeschaedigt 40 = some false`). Vorschlag: `theorem schwerbeschaedigt_grenze : schwerbeschaedigt 40 = some false ∧ schwerbeschaedigt 45 = some true := by decide`.
  * Für `erwerbsunfaehig` prüft `erwerbsunfaehig_grenze` die Stufen `80` (`some false`) und `90` (`some true`); als Rohwert erreicht jedoch bereits **`85`** die Stufe 90 (`erwerbsunfaehig 85 = some true`). Vorschlag: `erwerbsunfaehig 85 = some true` ergänzen.

### 4.3 Beispieltext-Datum in `erhoehung_nach_monat` und fehlende 19/20-Grenze in `grundrentenProzent`
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Rente.lean`, Z. 111–117 (`grundrente_15_keine`, `erhoehung_nach_monat`)
* **Befund:**
  * Der Docstring von `erhoehung_nach_monat` (Z. 114) nennt „am letzten Tag des 60. Geburtsmonats (Männer): **14. 12. 2026**, Geburt 14. 12. 1966“. Der letzte Tag des Dezembers 2026 ist der **31. 12. 2026** (im Theorem auf Z. 116 korrekt als `⟨2026, 12, 31⟩` geprüft); der 14. 12. 2026 ist der 60. Geburtstag.
  * Für die Schwelle `m < 20` in `grundrentenProzent` (Z. 82) prüft `grundrente_15_keine` nur `15` und `25`, nicht den unmittelbaren Übergang `19` / `20`. Vorschlag: `theorem grundrente_grenze : grundrentenProzent 19 = none ∧ grundrentenProzent 20 = some 10 := by decide`.

### 4.4 § 1 Abs 2 KOVG hat Z 1 bis 4 (nicht Z 1 bis 3); Entfaltungssatz nicht ausgewiesen
* **Datei / Zeilen:** `AustrianLawLean/KOVG/Anspruch.lean`, Z. 46–47 (Annahme 2), Z. 119–123 (`ausschluss_braucht_verurteilung`)
* **Befund:**
  * Annahme (2) (Z. 46–47) nennt „die Gleichstellungen des § 1 Abs 2 Z 1 bis 3“; laut `sources/NOR12094283.txt` umfasst § 1 Abs 2 KOVG jedoch **Z 1 bis 4** (Z 4: Angehörige des ehemaligen Reichsarbeitsdienstes).
  * `ausschluss_braucht_verurteilung` (Z. 120) entfaltet lediglich die Definition `ausgeschlossen`, weist dies im Docstring aber nicht als Definitionsentfaltung aus.

---

## Geprüft und ohne Beanstandung

* **Wortlautzitate und Dokumentnummern:** Alle Gesetzeszitate und `NOR`-Nummern in den sechs Dateien stimmen wörtlich mit den Dateien in `sources/` überein (bis auf die zwei Inkrafttretensdaten in Fund 2.5).
* **Lesarten und Rechtsprechung:** Die Wortlaut-Lesart der Stufenregel (`mitumfasst` in `KOVG/Minderung.lean`) und die Spannung zu VwGH `2001/09/0097` sind transparent als Lesart ausgewiesen; ebenso ist die Lesart „zu seinen Gunsten“ in `vermutetMde` (`OFG/Leistungen.lean`, § 11 Abs 2 Satz 2 OFG) in Befunden, Annahmen und Docstrings klar als Lesart markiert.
* **Monotonie-Aussagen:** `prozent_mono_tabelle` (`KOVG/Rente.lean`) beschränkt sich ehrlich auf die endliche Stufenliste und schwache Monotonie („nie eine niedrigere“); `rentenAnspruch_mono` (`KOVG/Minderung.lean`) und `vermutetMde_mindestens` / `vermutetMde_mono` (`OFG/Leistungen.lean`) treffen in Richtung und Reichweite zu.
* **Docstrings von Definitionen und übrige Fragen:** Alle normumsetzenden Definitionen nennen die umgesetzten Paragraphen; die Fragen 1, 2, 3 und 5 in `AustrianLawLean/Fragen/Kriegsopfer.lean` beginnen mit Ja/Nein und passen zu den jeweiligen Theoremen.

Funde: Klasse 1: 0, Klasse 2: 5, Klasse 3: 4, Klasse 4: 4

---

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 § 5 KOVG: Vorsatz ohne Strafurteil | Richtig. `KOVG/Anspruch.lean`: Feld `vorsatzHerbeigefuehrt` (erste Alternative) und `vorsatzStrafurteil` (zweite, mit Strafurteil) getrennt; `ausgeschlossen` = (eins oder das andere) und keine Ausnahme; neue Sätze `vorsatz_schlaegt_offen`, `ausschluss_braucht_vorsatz`. |
| 2.2 Frage 4 (zehn Monate Haft) | Richtig. Die Frage führt jetzt § 1 Abs 2 lit b (Opfer der politischen Verfolgung, Opferausweis) mit `anerkannt`; lit e bleibt bei `nein`. Satz `haft_verfolgung_anerkannt` in `OFG/Anspruch.lean`. |
| 2.3 Überschrift „nicht ab 45 vH“ | Richtig, Überschrift geändert in „Schwerbeschädigt schon bei 45 vH (Stufe 50)“ (`KOVG/Minderung.lean`). |
| 2.4 `abs2c` ohne Stufenregel | Richtig. `abs2c` nimmt jetzt `KOVG.Minderung.mitumfasst`; Zwischenwerte ohne Stufe ergeben `offen`. Satz `abs2c_grenze` (35, 40 nein; 45 ja; 49 offen; 50 ja). |
| 2.5 Inkrafttreten § 1 und § 5 KOVG | Richtig. Im Dateikopf jetzt § 1 seit 1. 1. 1962 und § 5 seit 1. 1. 1976 (RIS-Cache). |
| 3.1 `erhoeht` ohne Schwerbeschädigten | Richtig. `erhoeht` hat Parameter `schwer` (Tatsache, § 9 Abs 2); ohne ihn `false`. Beispiel mit `false` im Satz `erhoehung_nach_monat`. |
| 3.2 Schritte 20 bis 70 vH nicht bewiesen | Richtig. Satz `prozent_schritte_bis_70` ergänzt. |
| 3.3 Vorsatz-Fall in `feststehend_schlaegt_offen` nicht bewiesen | Richtig. Satz `vorsatz_schlaegt_offen` ergänzt. |
| 3.4 Hinterbliebene nicht in „Nicht modelliert“ | Richtig. Punkt in `OFG/Leistungen.lean` ergänzt. |
| 4.1 fehlende Grenzsätze OFG | Übernommen: `abs2b_grenze`, `abs2c_grenze`, `haft_mit_schweren_6`, `freiheitsbeschraenkung_12`. |
| 4.2 Randfälle 40/45 und 85 | Übernommen: `schwerbeschaedigt_grenze`, `erwerbsunfaehig_grenze` mit 85. |
| 4.3 Datum im Docstring, 19/20-Grenze | Docstring präzisiert; `grundrente_grenze` (19 keine, 20 mit 10 Prozent). |
| 4.4 § 1 Abs 2 Z 1 bis 4 und Entfaltungssatz | Richtig: Z 1 bis 4 in Annahme und „Nicht modelliert“; `ausschluss_braucht_vorsatz` als Entfaltung ausgewiesen. |
| Klasse 1 | keine Funde. |
