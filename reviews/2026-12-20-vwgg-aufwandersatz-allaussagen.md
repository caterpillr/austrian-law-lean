# Review: VwGG Aufwandersatz, Allaussagen (§§ 47 bis 51 VwGG), 20. 12. 2026

Geprüft: `AustrianLawLean/VwGG/AufwandersatzAllaussagen.lean`, `AustrianLawLean/Fragen/VwGGAufwandersatzAllaussagen.lean`, der neue Absatz „Aufwandersatz vor dem VwGH“ in `site/befunde.md`, gegen den Wortlaut im Kopf von `AustrianLawLean/VwGG/Aufwandersatz.lean` und gegen `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3.
Beide Module bauen mit `--wfail` (10 Jobs). Das RIS wurde nicht abgefragt, `tools/mutiere.py` nicht ausgeführt.

Zusammenfassung: Klasse 1: 0, Klasse 2: 0, Klasse 3: 5, Klasse 4: 7.

Sachlich bestätigt: Alle `_gdw`-Sätze zum Anspruch stimmen mit `anspruch` und `massgeblicherAusgang` überein, wenn man die Fallunterscheidung nachrechnet. Die Äquivalenzen `revisionswerber_anspruch_gdw`, `traeger_anspruch_gdw` und `mitbeteiligter_anspruch_gdw` sind echte Äquivalenzen. Abs 4 trifft nur Revisionswerber und Rechtsträger (`ausgeschlossen_gdw`). Die Zitate im Kopf (§ 47 Abs 2 Z 1 und Z 2, Abs 3, § 49 Abs 6 Satz 2 und 3) stimmen Wort für Wort mit dem Kopf des Basismoduls überein. Die Rundung in `innenanteil` ist im Befund als Lesart ausgewiesen. `pauschaleBehoerdeZulaessig_gdw_halbe` ist eine echte Äquivalenz (`2b ≤ r ↔ b ≤ r/2` auf `Nat`).

## Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Keine Funde. Jede Ungleichung ist in beide Richtungen mit Zahlen geprüft:
* `fahrkostenErsatz_le_tarif`: 1000 und 1500 ergibt 0 ≤ 1000.
* `fahrkostenErsatz_mono_tarif` und `fahrkostenErsatz_anti_ermaessigung`: die Richtung stimmt (schwach monoton).
* `innenanteile_zwei_verlust_hoechstens_ein_cent`: 1 Cent und zwei gleiche Beträge ergibt Summe 0, Verlust 1.
* `innenanteil_le_zahlung`, `innenanteil_mono`, `pauschaleBehoerdeZulaessig_anti`: die Richtung stimmt.

## Klasse 2 (direkter sachlicher Widerspruch)

Keine Funde.

## Klasse 3 (überzogene Behauptung, nicht mitbewiesene Teile)

**3.1 „Genau dann Anspruch“ und „nie“ ohne Bereichsangabe** (`AufwandersatzAllaussagen.lean`, Docstrings von `revisionswerber_anspruch_gdw`, `traeger_anspruch_gdw`, `mitbeteiligter_anspruch_gdw`; Befund „Genau wann der Anspruch besteht“).
Die Docstrings sagen „hat genau dann einen Anspruch“ und „gibt ihm nie einen Anspruch“. Bewiesen ist nur: Das Modell von §§ 47 bis 51 liefert `.besteht` genau dann. Das Modul nennt selbst die §§ 52 bis 59 als „nicht modelliert“. § 47 Abs 1 verweist auf „§§ 47 bis 59“. Ein Leser liest „genau dann“ als Rechtsaussage. Gegenbeispiel zur Lesart als Rechtsaussage: Die Zurückziehung vor der Vorlage gibt dem Mitbeteiligten im Modell `nichtBegruendet`. Dass ihm nach anderen Bestimmungen kein Anspruch zusteht, ist damit nicht gesagt, und `frage_zurueckziehung_vor_vorlage` nennt es selbst „Offen“. Vorschlag: „Anspruch nach §§ 47 bis 51 (im Modell)“ in jeden der drei Docstrings und in die Befund-Überschrift.

**3.2 `ersatzfaehig_reisekosten_immer`: „unabhängig von der Vertretung“** (Docstring, Befund „Keine Scheinparameter“).
Der Satz beweist nur den Wert von `ersatzfaehig` auf der Ebene des § 48. § 49 Abs 5 Satz 2 begrenzt die Reisekosten der Partei neben dem Berufsvertreter („nur zu ersetzen, wenn … Ladung“). Dafür gibt es im Basismodul `parteiReisekostenNebenAnwalt`. „Reisekosten für alle, unabhängig von der Vertretung“ ist daher nur auf der Ebene § 48 wahr. Das Befund-Wort „hängt im Modell wirklich nicht von der jeweiligen Eingabe ab“ gilt nur für `ersatzfaehig`, nicht für den Gesamtersatz. Vorschlag: im Docstring auf § 49 Abs 5 Satz 2 hinweisen und „auf der Ebene des § 48“ sagen.

**3.3 `fahrkostenErsatz_null_gdw`: „ein Cent weniger Ermäßigung lässt einen Cent Ersatz übrig“** (Docstring).
Bewiesen ist nur `= 0 ↔ t ≤ e`. Die Aussage „ein Cent weniger gibt genau einen Cent“ ist nur im `example` für Tarif 1000 gezeigt, nicht allgemein, obwohl der Docstring „Grenze beidseitig“ und eine allgemeine Formulierung verwendet. Gegenbeispiel: Der Satz sagt nichts über den Ersatz bei `e = t − 5`. Vorschlag: Satz `fahrkostenErsatz t (t - 1) = 1` für `0 < t` ergänzen (`omega`) oder den Halbsatz streichen.

**3.4 `innenanteile_zwei_verlust_beispiele` ist an das Modell nicht gebunden** (Theorem, Befund „scharf“).
Der Satz rechnet `1 - (1 * 1 / 2 + 1 * 1 / 2) = 1 ∧ …` mit rohen `Nat`-Ausdrücken, nicht mit `innenanteil`. Mutiert man `innenanteil` (etwa Aufrunden), bricht er nicht. Er trägt aber im Befund die Behauptung „scharf“. Vorschlag: `innenanteil 1 1 2 = some 0` und `innenanteil 2 1 2 = some 1` verwenden (Summe der beiden Anteile 0 bzw. 2). Außerdem ist es ein `theorem`, nicht ein `example`.

**3.5 Befund „Kein Anteil übersteigt die Zahlung“ verschweigt die Voraussetzung** (`innenanteil_le_zahlung`).
Der Satz verlangt `e ≤ s` (Betrag höchstens Summe); der Docstring des Satzes nennt das, der Befund nicht. Wird `s` nicht als Summe der Beträge übergeben (die Eingaben sind frei), gilt die Aussage nicht: `innenanteil 10 5 1 = some 50`. Vorschlag: im Befund „wenn sein Betrag die Summe nicht übersteigt“ ergänzen.

## Klasse 4 (Unschärfen in Prosa, Stil, Namen)

**4.1 Satzname mit „_gdw“ für eine Gleichung** (`ersatzfaehig_aufwand_gdw_berufsvertreter`).
Der Satz beweist `ersatzfaehig p k b = b`, keine Äquivalenz. Passender wäre `ersatzfaehig_aufwand_eq_berufsvertreter` oder eine Aussage `… = true ↔ b = true`.

**4.2 Falsche Beschriftung** (`aufenthaltskostenErsatz_le_pauschale`).
Der Docstring sagt „feststehend schlägt offen, Monotonie“. Bewiesen ist nur „Ersatz ≤ Pauschale“. Weder Monotonie noch das Prinzip „feststehend schlägt offen“ kommt vor (es gibt hier nur eine Wertung). Dasselbe im Befund: „feststehend schlägt offen, weil der Wert nur an dieser einen Wertung hängt“ ist eine Folgerung ohne Satz. Streichen oder als Hinweis kennzeichnen.

**4.3 Unterschlagene Entfaltungssätze und deplatzierter Docstring.**
Entfaltungssätze müssen als „ausgewiesen“ gekennzeichnet sein und gehören nicht in den Befund.
* Nicht gekennzeichnet, obwohl sie die Definition nur entfalten: `ersatzfaehig_reisekosten_immer`, `ersatzfaehig_paragraph21_ohne_bedingung`, `ersatzfaehig_gebuehren_nur_nicht_paragraph21`, `ersatzfaehig_aufwand_gdw_berufsvertreter`, `massgebendeVerhaeltnisse_paragraph21_unabhaengig_vom_berufsvertreter`, `massgebendeVerhaeltnisse_ohne_paragraph21_unabhaengig_von_23`, `gleicheTeile_none_gdw`, `weitesteEntfernung_isSome_gdw` (der Beweis geht über `weitesteEntfernung_cons`).
  Die Sätze „keine Scheinparameter“ sind inhaltlich sinnvoll (AGENTS 3.2: „sagt der Text, ein Umstand sei unerheblich, beweist ein Satz …“), sollten aber als ausgewiesen gelten.
* `innenanteil_getD` hat gar keine Satzmarke. Der Docstring beginnt mit „Das Abrunden verschenkt nie mehr als gezahlt wird“. Das ist die Aussage von `innenanteile_summe_le`, nicht dieses Satzes (er ist nur `getD = z * e / s`). Der Docstring ist zu korrigieren und der Satz als ausgewiesen zu kennzeichnen.
* Gekennzeichnet als „ausgewiesen“ und trotzdem im Befund genannt: `massgeblicherAusgang_idempotent` („Die Gleichstellungen sind stabil“), `aufenthaltskostenErsatz_offen_gdw`. AGENTS 3.2: Solche Sätze stehen nicht im Befund.

**4.4 Zitatform** (Hausstil: „…“ nur für Normwortlaut).
* `AufwandersatzAllaussagen.lean`, Docstring von `pauschaleBehoerdeZulaessig_gdw_halbe`: „Hälfte ohne Rundung“ steht in „…“, ist aber eigener Begriff, also ‚…‘.
* `AufwandersatzAllaussagen.lean`, Befund „Keine Scheinparameter“: „ohne diese Bedingung“ in „…“, eigener Wortlaut.
* `Fragen/VwGGAufwandersatzAllaussagen.lean`, `frage_zurueckziehung_vor_vorlage`: „Nein“ in „…“, also ‚Nein‘.

**4.5 Frage 2 beginnt nicht mit Ja, Nein oder Offen** (`frage_zurueckziehung_nach_vorlage`).
Die Antwort beginnt „Er nicht, die Gegenseite ja“. Es ist eine Doppelfrage. Besser zwei Fragen, oder die Antwort so gliedern: „Nein (Revisionswerber) / Ja (Gegenseite): …“. Außerdem steht dort „Rechtsträger“ für die Partei nach § 21 Abs 1 Z 2. Das ist im Basismodul unter „Spannungen“ als Lesart geführt, hier steht es ohne Hinweis (so auch in den Sätzen `traeger_*`, `revisionswerber_und_traeger_nie_beide` und im Befund).

**4.6 Frage 4 gibt ein Ergebnis, das der Text offenlässt, als Antwort** (`frage_drei_mitbeteiligte`).
„Jeder 333 Cent“ ist nur richtig, wenn der Rest nicht verteilt wird. Verteilt man ihn (334, 333, 333), erhält ein Mitbeteiligter mehr. Der Text sagt nur „zu gleichen Teilen“. Die Antwort sollte mit „Offen“ oder „Im Modell: Quotient 333, Rest 1; die Verteilung des Rests regelt der Text nicht“ beginnen. Die Annahme, dass der Schriftsatzaufwand durch Berufsvertreter entstanden ist (§ 48 Abs 3 Z 2), fehlt in der Frage.

**4.7 Satzname doppelt vergeben** (`ausgeschlossen_gdw`).
Es gibt `AustrianLawLean.ABGB.Deliktsunfaehigkeit.ausgeschlossen_gdw`. AGENTS 3.2: Satznamen sind im ganzen Projekt eindeutig; außerdem sind unqualifizierte Namen in Befunden mehrdeutig (Verlinkung). Umbenennen, etwa `anspruch_ausgeschlossen_gdw`. Dasselbe, nur privat und harmlos: `summe_mal` (auch in `EStG/BetrieblicheMeldung.lean`).

Kleinere Beobachtungen (nicht als Funde gezählt):
* Befund „fallend in der Ermäßigung“ und „steigend im Tarif“ sind schwach monoton. Besser „nicht fallend“ und „nicht steigend“.
* `innenanteile_summe_le` setzt `none` (Summe 0) auf 0 (`getD 0`). Das ist in `innenanteil_getD` offen benannt. Es ist aber die Ersatzzahl 0, die AGENTS (#940) für „nicht angegeben“ nicht will; hier ist es mathematisch harmlos (nichts wird verteilt).
* `weitesteEntfernung_isSome_gdw`: „wenn es Mitbeteiligte gibt“ meint die Liste der Entfernungen der Mitbeteiligten, die Reisekosten hatten (§ 49 Abs 6 Satz 1). Bei gleich großen Entfernungen bestimmt das Modell die Person nicht (§ 49 Abs 6 Satz 4); das ist nicht behauptet.
* Es gibt keinen Mutationstest für das neue Modul. Die Basisdefinitionen sind aber durch `tools/mutiere.py` im Basismodul abgedeckt, und die Sätze brechen bei jeder Änderung der Entscheidungstabellen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Geltungsbereich „im Modell der §§ 47 bis 51“ im Befund und in der Aussage zu den getrennten Seiten ergänzt (`AufwandersatzAllaussagen.lean`, Kopf). |
| 3.2 | Docstring von `ersatzfaehig_reisekosten_immer` und Befund auf die Ebene des § 48 beschränkt, Verweis auf § 49 Abs 5 Satz 2. |
| 3.3 | Docstring von `fahrkostenErsatz_null_gdw` bereinigt; neuer Satz `fahrkostenErsatz_ein_cent` für alle Tarife. |
| 3.4 | `innenanteile_zwei_verlust_beispiele` rechnet jetzt mit `innenanteil`. |
| 3.5 | Befund nennt die Voraussetzung (eigener Betrag höchstens Summe). |
| 4.1 | Umbenannt in `ersatzfaehig_aufwand_gleich_berufsvertreter`. |
| 4.2 | Docstring von `aufenthaltskostenErsatz_le_pauschale` auf „Schranke“ geändert. |
| 4.3 | Entfaltungssätze als „ausgewiesen“ gekennzeichnet; Docstring von `innenanteil_getD` berichtigt. |
| 4.4 | Eigene Wörter in ‚…‘ beziehungsweise ohne Anführung. |
| 4.5 | Frage 2 beginnt mit Nein/Ja; Lesart Rechtsträger = Partei nach § 21 genannt. |
| 4.6 | Frage 4 beginnt mit Ja, nennt die Annahme nach § 48 Abs 3 Z 2 und lässt den Rest offen. |
| 4.7 | `ausgeschlossen_gdw` umbenannt in `anspruch_ausgeschlossen_gdw`; Hilfssatz `summe_mal_vwgg`. |
