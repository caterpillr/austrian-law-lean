# Semantische Prüfung: Fischen in fünf Bundesländern

Geprüfte Module:
* `AustrianLawLean/KtnFischG/Fischkarte.lean` (Kärntner Fischereigesetz – K-FG, §§ 25, 27)
* `AustrianLawLean/SbgFischG/Fischkarte.lean` (Salzburger Fischereigesetz 2002, § 15 Abs 3 Z 1, § 16 Abs 3)
* `AustrianLawLean/TirFischG/Fischkarte.lean` (Tiroler Fischereigesetz 2020, § 16 Abs 2)
* `AustrianLawLean/VbgFischG/Fischkarte.lean` (Vorarlberger Fischereigesetz, § 12 Abs 2)
* `AustrianLawLean/WrFischG/Fischkarte.lean` (Wiener Fischereigesetz, § 27 Abs 2, § 30 lit a)
* `AustrianLawLean/Fragen/FischereiLaender.lean`

Textgrundlage: RIS-Abrufe vom 15.12.2026 in `sources/1-ktn-gesetz-20000023.html.txt`, `sources/2-sbg-gesetz-20000203.html.txt`, `sources/3-tir-gesetz-20000855.html.txt`, `sources/4-vbg-gesetz-20000571.html.txt` und `sources/5-wr-gesetz-20000446.html.txt`.

## Kurzbefund zu den Leitfragen

1. **Altersgrenzen und Gleichheitszeichen (`<` gegen `≤`):** Alle implementierten numerischen Altersgrenzen (`< 7`, `< 10`, `< 14`, `< 15`, `6 ≤`, `12 ≤`, `14 ≤`) entsprechen in Richtung und Schärfe dem Gesetzeswortlaut bzw. der in Österreich üblichen Auslegung von „bis zum vollendeten X. Lebensjahr“ als `alter < X`. Es liegen keine verdrehten Ungleichungen (Klasse 1) vor. Allerdings fehlt in `VbgFischG` die im Gesetz stehende Altersgrenze aus § 12 Abs 2 Satz 3 (keine Erlaubnis unter 7 Jahren) vollständig, und die Zwei-Wochen-Schwelle ist dort nur als `Bool` statt numerisch modelliert.
2. **Kennzeichnung von Lesarten:** `WrFischG` kennzeichnet `alter < 14` für „bis zum vollendeten 14. Lebensjahr“ (§ 30 lit a, § 27 Abs 2) ausdrücklich als Lesart; `KtnFischG` (§ 27 lit b: „bis zum vollendeten 14. Lebensjahr“) und `SbgFischG` (§ 15 Abs 3 Z 1: „bis zum vollendeten 15. Lebensjahr“) verwenden dieselbe Übersetzung ohne Lesart-Hinweis (Fund 4.3). Die als „Lesart“ bezeichnete Passage zu „Aufsicht“ in `KtnFischG` ist in sich widersprüchlich und gibt den Wortlaut von § 25 Abs 2 unzutreffend wieder (Fund 2.2).
3. **Fragen gegen Modell und Gesetz:** Alle zehn Theoreme in `AustrianLawLean/Fragen/FischereiLaender.lean` entsprechen rechnerisch dem jeweiligen Lean-Modell. Wo das Modell gesetzliche Einschränkungen auslässt (`VbgFischG` § 12 Abs 2 Satz 3, `TirFischG` § 18 Abs 1), schlägt das auf die uneingeschränkten „Ja“-Antworten in `frage_vorarlberg_zwei_wochen_ohne_ausweis` und `frage_tirol_vierzehn_mit_eignung` durch; zudem ist die Formulierung „für kürzere Erlaubnisse“ bei einer Frage nach genau zwei Wochen ungenau (Fund 4.7).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/VbgFischG/Fischkarte.lean` — `erlaubnisZulaessig`, `erlaubnisZulaessig_kurz` (Z. 26–31, 38–39, 46–48) sowie `AustrianLawLean/Fragen/FischereiLaender.lean` — `frage_vorarlberg_zwei_wochen_ohne_ausweis` (Z. 82–87)
* **Behauptung in Prosa / Docstring:** `## Befunde` (Z. 27–28) und der Docstring von `erlaubnisZulaessig_kurz` (Z. 46) behaupten: „Kurze Erlaubnisse (bis zwei Wochen) sind nach § 12 Abs 2 unabhängig vom Ausweis zulässig.“ Unter den nicht modellierten Teilen (Z. 30–31) wird nur § 12 Abs 2 Satz 2 (Personen mit Behinderung) genannt.
* **Tatsächlicher Rechtstext und Lean-Code:** **§ 12 Abs 2 Satz 3** des Vorarlberger Fischereigesetzes lautet: „An Personen, die das siebte Lebensjahr noch nicht vollendet haben, darf keine Erlaubnis erteilt werden.“ Dieser Satz fehlt im Dateikopf, im Modell und in den Ausnahmen vollständig. `erlaubnisZulaessig` (Z. 38–39) kennt keinen Altersparameter, sodass `erlaubnisZulaessig false f = true` (Z. 47) jede Erlaubnis bis zwei Wochen pauschal als zulässig ausweist. Dasselbe gilt für das uneingeschränkte „Ja“ in `frage_vorarlberg_zwei_wochen_ohne_ausweis` (Z. 83–86).
* **Gegenbeispiel:** Ein 6-jähriges Kind beantragt eine einwöchige Fischereierlaubnis ohne Fischerausweis (`laengerAlsZweiWochen := false`, `fischerausweis := false`). Das Modell liefert `erlaubnisZulaessig false false = true`, obwohl § 12 Abs 2 Satz 3 jede Erlaubnis für Personen unter 7 Jahren verbietet.

### 2.2 `AustrianLawLean/KtnFischG/Fischkarte.lean` — `## Befunde` (Z. 37–39) und `aufsichtsFischenZulaessig` (Z. 83–90)
* **Behauptung in Prosa / Docstring:** In `## Befunde` (Z. 37–39) heißt es: „**Lesart:** ‚Aufsicht‘ wird als Anwesenheit einer volljährigen Person mit eigener Karte und Erlaubnisschein verstanden (so § 25 Abs 2 ausdrücklich, Abs 2a nennt nur ‚Aufsicht einer voll handlungsfähigen Person‘). Ob die Aufsichtsperson dabei volljährig sein muss, sagt der Wortlaut nicht; das Modell verlangt es nicht.“ Der Docstring von `aufsichtsFischenZulaessig` (Z. 84) beschreibt den gemeinsamen Parameter `aufsichtsperson` für beide Altersstufen pauschal als „Inhaber gültiger Karte und Erlaubnisschein“.
* **Tatsächlicher Rechtstext und Lean-Code:**
  1. Die beiden Sätze auf Z. 37–39 widersprechen einander unmittelbar: Der erste Satz behauptet, § 25 Abs 2 verlange ausdrücklich eine „volljährige Person“, der zweite Satz behauptet direkt danach, der Wortlaut sage nicht, ob die Aufsichtsperson volljährig sein müsse.
  2. § 25 Abs 2 K-FG verwendet gar nicht das Wort „volljährig“, sondern (wie im Zitat auf Z. 14) „einer voll handlungsfähigen Person, die Inhaber einer gültigen Jahresfischerkarte oder Fischergastkarte und eines Fischereierlaubnisscheines ist“.
  3. § 25 Abs 2a K-FG (10 bis unter 14 Jahre) verlangt im Gegensatz zu § 25 Abs 2 gerade *nicht*, dass die Aufsichtsperson Inhaber einer gültigen Karte und eines Erlaubnisscheines ist, sondern nur die Aufsicht einer voll handlungsfähigen Person. Indem `aufsichtsFischenZulaessig` (Z. 84, 89) denselben als „Inhaber gültiger Karte und Erlaubnisschein“ dokumentierten Parameter `aufsichtsperson` auch im Zweig `10 ≤ alter < 14` fordert, verschärft die Dokumentation die gesetzliche Voraussetzung des § 25 Abs 2a.
* **Gegenbeispiel:** Ein 12-Jähriger mit gültiger Jahresfischerkarte und Erlaubnisschein fischt unter Aufsicht eines voll handlungsfähigen Elternteils ohne eigene Fischerkarte. Nach § 25 Abs 2a K-FG ist dies zulässig; nach der Parameter-Dokumentation von `aufsichtsFischenZulaessig` (Z. 84) ist `aufsichtsperson = false`, und das Modell liefert `aufsichtsFischenZulaessig 12 true false true = some false`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/SbgFischG/Fischkarte.lean` — `fischenSbg` (Z. 31–32, 45–50)
* **Behauptung in Prosa / Docstring:** `## Befunde` (Z. 31–32) erklärt als Lesart, „Fischereiausübungsberechtigter (§ 2 Z 6)“ werde als Parameter übernommen; `Fischen.mitKarte` (Z. 37) steht für „nach Abs 1 mit gültiger Karte“.
* **Tatsächlicher Rechtstext und Lean-Code:** Nach § 15 Abs 1 iVm **§ 2 Z 6** Sbg Fischereigesetz 2002 ist Fischereiausübungsberechtigter nur eine Person, die im Besitz einer gültigen Fischerkarte **und der privatrechtlichen Erlaubnis des Bewirtschafters zum Fischen** ist. In `fischenSbg` (Z. 45–50) ist `karte` jedoch ausdrücklich nur als „gültige Fischerkarte“ dokumentiert und reicht allein für `.mitKarte` aus; die privatrechtliche Erlaubnis des Bewirtschafters wird weder als Parameter verlangt noch als nicht modelliert ausgewiesen. (Zudem fehlt in der Beschreibung von `begleitet` auf Z. 24 und Z. 45 das Merkmal „entscheidungsfähig“ aus § 15 Abs 3 Z 1.)
* **Gegenbeispiel:** Ein 16-Jähriger mit gültiger Salzburger Fischerkarte, aber ohne privatrechtliche Erlaubnis des Bewirtschafters, erhält im Modell `fischenSbg 16 false true = .mitKarte`, obwohl er nach § 15 Abs 1 iVm § 2 Z 6 nicht fischen darf.

### 3.2 `AustrianLawLean/SbgFischG/Fischkarte.lean` — `fischenSbg_ab_fuenfzehn` (Z. 26–28, 57–61)
* **Behauptung in Prosa / Docstring:** `## Befunde` (Z. 26–28) fasst das Theorem unter „**Ab 15 ohne Karte nicht erlaubt (`fischenSbg_ab_fuenfzehn`):** Ab dem 15. Geburtstag gibt es im Modell keinen Begleitfall; ohne eigene Karte ist das Fischen nicht erlaubt …“ zusammen.
* **Tatsächliche Aussage im Lean-Code:** `fischenSbg_ab_fuenfzehn` (Z. 58–61) beweist nur `fischenSbg alter true karte ≠ .begleitet`. Der zweite Teil der Behauptung (`∀ alter begleitet, 15 ≤ alter → fischenSbg alter begleitet false = .nichtErlaubt`) wird nicht als Theorem mitbewiesen, sondern nur für `alter = 16` und `begleitet = false` als `example` (Z. 65) geprüft.

### 3.3 `AustrianLawLean/TirFischG/Fischkarte.lean` — `tirolKarteAusstellbar_ab_vierzehn` (Z. 46–49) sowie `AustrianLawLean/Fragen/FischereiLaender.lean` — `frage_tirol_vierzehn_mit_eignung` (Z. 65–70)
* **Behauptung in Prosa / Docstring:** Der Docstring von `tirolKarteAusstellbar_ab_vierzehn` (Z. 46) behauptet: „§ 16 Abs 2: ab 14 mit fachlicher Eignung wird die Karte ausgestellt.“ In `frage_tirol_vierzehn_mit_eignung` (Z. 66–67) wird die Frage „Bekomme ich die Tiroler Fischerkarte?“ uneingeschränkt mit „Ja, nach § 16 Abs 2 und 3 lit a.“ beantwortet.
* **Tatsächlicher Rechtstext und Lean-Code:** § 16 Abs 2 TirFischG 2020 nennt nur notwendige Voraussetzungen („darf nur an Personen ausgestellt werden, die …“). Nach **§ 18 Abs 1 TirFischG 2020** ist die Ausstellung einer Tiroler Fischerkarte **trotz Vorliegens der Voraussetzungen nach § 16** bei Vorliegen der dort genannten Versagungsgründe (u. a. lit a–e) zu versagen. § 18 wird im Modul weder modelliert noch als nicht modelliert erwähnt.
* **Gegenbeispiel:** Eine 14-jährige Person mit bestandener Fischerprüfung, der nach § 62 Abs 5 die Fähigkeit aberkannt wurde, eine Tiroler Fischerkarte zu erlangen (§ 18 Abs 1 lit b). Das Modell liefert `tirolKarteAusstellbar 14 true = true`, das Gesetz versagt die Ausstellung zwingend.

### 3.4 `AustrianLawLean/SbgFischG/Fischkarte.lean` — `jahresKarteAusstellbar` (Z. 29–30, 67–70)
* **Behauptung in Prosa / Docstring:** `jahresKarteAusstellbar` (Z. 69–70) liefert `Bool` (`true` ab `12 ≤ alter` und `geeignet = true`). Zitate (Z. 15–16) und Docstring (Z. 67) nennen nur § 16 Abs 3 lit a und b, erwähnen aber die weiteren zwingenden Voraussetzungen des § 16 Abs 3 nicht.
* **Tatsächlicher Rechtstext und Lean-Code:** **§ 16 Abs 3 lit c und d** Sbg Fischereigesetz 2002 verlangen zusätzlich, dass die Person nach ihrem bisherigen Verhalten eine ordnungsgemäße Ausübung des Fischfanges gewährleistet (lit c) und die Fischereiumlage nachweislich eingezahlt hat (lit d). Anders als `KtnFischG` (`.nichtVerweigert` mit ausdrücklichem Hinweis auf ungeprüfte Voraussetzungen) gibt `jahresKarteAusstellbar` `true` zurück, ohne lit c und d als nicht modelliert auszuweisen.
* **Gegenbeispiel:** Ein 12-Jähriger mit fachlicher Eignung, der die Fischereiumlage (§ 16 Abs 3 lit d) nicht eingezahlt hat. Das Modell liefert `jahresKarteAusstellbar 12 true = true`, nach § 16 Abs 3 darf die Karte nicht ausgestellt werden.

### 3.5 `AustrianLawLean/WrFischG/Fischkarte.lean` — `## Befunde` (Z. 29–31) zu `unmuendigFischenGestattet`
* **Behauptung in Prosa:** `## Befunde` (Z. 29–30) formuliert: „§ 27 Abs 2 erlaubt das Fischen in dieser Altersspanne unter Aufsicht einer volljährigen berechtigten Person.“
* **Tatsächlicher Rechtstext und Lean-Code:** Nach § 27 Abs 2 Wiener Fischereigesetz **können Fischereiausübungsberechtigte** Unmündigen das Fischen **gestatten**, sofern dies unter Aufsicht einer volljährigen, zur Ausübung der Fischerei berechtigten Person (Abs 1) geschieht. Nach § 27 Abs 1 sind Fischereiausübungsberechtigte nur Eigentümer, Pächter und Bewirtschafter — bloße Lizenznehmer sind zwar zur Ausübung der Fischerei berechtigte Personen, aber keine Fischereiausübungsberechtigten. Während der Docstring von `unmuendigFischenGestattet` (Z. 38) korrekt von „darf … gestattet werden“ spricht, verkürzt der Befund dies zu einer gesetzlichen Erlaubnis allein aufgrund von Aufsicht.
* **Gegenbeispiel:** Ein volljähriger Lizenznehmer nimmt ein 10-jähriges Kind ohne Gestattung des Fischereiausübungsberechtigten (Pächter/Bewirtschafter) zum Fischen mit. Nach § 27 Abs 2 ist das Fischen mangels Gestattung nicht zulässig.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/KtnFischG/Fischkarte.lean` — `## Befunde` (Z. 31–33) vs. `kartePruefung_zehn_bis_13_ohne_zustimmung` (Z. 66–69)
* **Befund:** In `## Befunde` (Z. 31) wird der nicht existierende Satzname `` `kartePruefung_zehn_bis_13` `` genannt; das Theorem auf Z. 66 heißt tatsächlich `kartePruefung_zehn_bis_13_ohne_zustimmung`. Zudem wird die daneben stehende Teilaussage „mit Zustimmung greift die Verweigerung nicht“ (Z. 32) nicht durch einen allgemeinen Satz für `10 ≤ alter ∧ alter < 14` bewiesen, sondern nur durch ein Einzelbeispiel für `alter = 12` (`example : kartePruefung 12 true = .nichtVerweigert`, Z. 79).
* **Vorschlag:** Bezeichner in `## Befunde` berichtigen und allgemeinen Satz ergänzen:
  `theorem kartePruefung_zehn_bis_13_mit_zustimmung (alter : Nat) (h1 : 10 ≤ alter) (h2 : alter < 14) : kartePruefung alter true = .nichtVerweigert`

### 4.2 `AustrianLawLean/KtnFischG/Fischkarte.lean` — `aufsichtsFischenZulaessig` (Z. 86–96)
* **Befund:** Fehlende beidseitige Absicherung der Altersgrenzen `7`, `10` und `14`. Für `aufsichtsFischenZulaessig` gibt es kein einziges `theorem`, sondern nur fünf `example`-Zeilen für `alter ∈ {5, 8, 12}`. Weder die Übergangspunkte `6/7`, `9/10` und `13/14` noch der Bereich `14 ≤ alter` (`none`) sind durch Sätze oder Randbeispiele abgesichert.
* **Vorschlag:** Allgemeine Sätze für alle vier Intervalle ergänzen (`alter < 7 → none`, `7 ≤ alter ∧ alter < 10 → some (erlaubnisschein && aufsichtsperson)`, `10 ≤ alter ∧ alter < 14 → some (eigeneKarte && erlaubnisschein && aufsichtsperson)`, `14 ≤ alter → none`) sowie Randbeispiele für `6, 7, 9, 10, 13, 14`.

### 4.3 `AustrianLawLean/KtnFischG/Fischkarte.lean` (`kartePruefung`, Z. 22, 57) und `AustrianLawLean/SbgFischG/Fischkarte.lean` (`fischenSbg`, Z. 12–13, 48)
* **Befund:** Uneinheitliche Kennzeichnung derselben Lesart innerhalb der Familie. In `WrFischG/Fischkarte.lean` (Z. 25–28) wird die Übersetzung von „bis zum vollendeten 14. Lebensjahr“ als `alter < 14` ausdrücklich als **Lesart** ausgewiesen. In `KtnFischG` (§ 27 lit b: „bis zum vollendeten 14. Lebensjahr“ → `alter < 14`) und `SbgFischG` (§ 15 Abs 3 Z 1: „bis zum vollendeten 15. Lebensjahr“ → `alter < 15`) steht dieselbe gesetzliche Wendung, ohne dass die Übersetzung als `<` dort als Lesart gekennzeichnet wäre.

### 4.4 `AustrianLawLean/SbgFischG/Fischkarte.lean` — `jahresKarteAusstellbar` (Z. 69–80)
* **Befund:** Fehlende beidseitige Absicherung der Altersgrenze `12`. Es existiert nur der Satz für die Unterseite (`jahresKarteAusstellbar_unter_zwoelf`, `alter < 12 → false`, Z. 73–76); die Oberseite (`12 ≤ alter`) ist nur für den Einzelwert `12` als `example` (Z. 79) geprüft.
* **Vorschlag:** Satz ergänzen:
  `theorem jahresKarteAusstellbar_ab_zwoelf (alter : Nat) (h : 12 ≤ alter) : jahresKarteAusstellbar alter true = true`

### 4.5 `AustrianLawLean/WrFischG/Fischkarte.lean` — `unmuendigFischenGestattet` (Z. 40–41, 58–67)
* **Befund:** Fehlende beidseitige Absicherung der Altersgrenzen `6` und `14`. Für `unmuendigFischenGestattet` gibt es nur `unmuendigFischenGestattet_unter_sechs` (`alter < 6 → false`, Z. 59–62). Für `6 ≤ alter ∧ alter < 14` und `14 ≤ alter` fehlen allgemeine Sätze; in den `example`-Zeilen (Z. 64–67) fehlen zudem die Randwerte `6` und `13`.
* **Vorschlag:** Sätze ergänzen:
  * `theorem unmuendigFischenGestattet_sechs_bis_dreizehn (alter : Nat) (h1 : 6 ≤ alter) (h2 : alter < 14) : unmuendigFischenGestattet alter true = true`
  * `theorem unmuendigFischenGestattet_ab_vierzehn (alter : Nat) (aufsicht : Bool) (h : 14 ≤ alter) : unmuendigFischenGestattet alter aufsicht = false`

### 4.6 `AustrianLawLean/TirFischG/Fischkarte.lean` — `## Befunde` (Z. 29–30)
* **Befund:** In `## Befunde` (Z. 29–30) heißt es spekulativ: „Das Gesetz **kann** für Kinder unter 14 andere Regeln enthalten; dieses Modell erfasst nur die Ausstellung der Karte.“ Tatsächlich regelt **§ 28 Abs 2 lit a** desselben Gesetzes (Tiroler Fischereigesetz 2020) das Begleitfischen für Personen unter 14 Jahren ausdrücklich. Die Fundstelle sollte konkret benannt statt als „kann enthalten“ formuliert werden.

### 4.7 `AustrianLawLean/Fragen/FischereiLaender.lean` — `frage_vorarlberg_zwei_wochen_ohne_ausweis` (Z. 82–87) und `AustrianLawLean/VbgFischG/Fischkarte.lean` — `erlaubnisZulaessig` (Z. 38–39)
* **Befund:** In `frage_vorarlberg_zwei_wochen_ohne_ausweis` (Z. 83–84) fragt der Nutzer nach einer Erlaubnis „für **zwei Wochen**“, die Antwort spricht jedoch von „**kürzere** Erlaubnisse“. Zwei Wochen sind nicht kürzer als zwei Wochen, sondern *bis zu* bzw. *nicht länger als* zwei Wochen (entsprechend § 12 Abs 2 Satz 1: „länger als zwei Wochen“). Da `VbgFischG.erlaubnisZulaessig` die Dauer nur als `Bool` (`laengerAlsZweiWochen`) statt numerisch (z. B. `tage : Nat` mit `14 < tage` vs. `tage ≤ 14`) modelliert, ist der Randpunkt 14 Tage / 15 Tage im Code nicht beidseitig formal abgesichert.

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 5, Klasse 4: 7
