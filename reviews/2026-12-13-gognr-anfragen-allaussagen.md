Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: GOG-NR Anfragen, Allaussagen und Fragen

Geprüft: `AustrianLawLean/GOGNR/AnfragenAllaussagen.lean`, `AustrianLawLean/Fragen/NationalratAnfragen.lean` gegen `AustrianLawLean/GOGNR/Anfragen.lean` (Definitionen und Zitate). Nur Lesen; kein RIS, kein Netz. `lake` war in der Umgebung nicht im PATH, der Bau wurde nicht ausgeführt (Beweise wurden von Hand gelesen, nicht vom Kernel geprüft).

Ergebnis: Ungleichungsrichtungen, Grenzen und Rechenbeispiele stimmen (nachgerechnet: 30. 11. 2026 + 2 Monate = 30. 1. 2027; 30. 12. 2026 + 2 Monate = 28. 2. 2027 durch Klemmregel; Eingang 719/721 Minuten; 6. 12. 2027 ist ein Montag; 14 + 24 + 10 Stunden = 48; Richtung von `aktuelle_stunde_weniger_feiertage`: weniger Feiertage, mehr gezählte Zeit, korrekt). Kein Satz ist leer. Funde:

Zählung: Klasse 1: 1, Klasse 2: 0, Klasse 3: 5, Klasse 4: 5.

## Klasse 1 (Fehler im Modell)

1. **`GOGNR/Anfragen.lean`, `debatteUeberBeantwortung` (sichtbar in `AnfragenAllaussagen.lean`, `debatte_frueher` und `debatte_letzter_tag`).** Die Definition prüft nur `Datum.le heute (plusMonate eingelangt 2)`, aber keine Untergrenze `eingelangt ≤ heute`. § 92 Abs 2 verlangt eine Beantwortung, die „eingelangt“ ist; ein Verlangen vor dem Einlangen ist unmöglich. Gegenbeispiel: `debatteUeberBeantwortung 5 0 ⟨2027, 10, 10⟩ ⟨2000, 1, 1⟩ = true`. `debatte_frueher` („ein früheres Verlangen bleibt zulässig“) beweist das ausdrücklich für jedes frühere Datum, auch vor dem Einlangen, und der Kopf („ein früheres Verlangen bleibt zulässig“) liest sich wie eine Rechtsaussage. Vorschlag: Untergrenze in die Definition aufnehmen (und `debatte_frueher` auf `eingelangt ≤ h` beschränken) oder den Satz im Docstring als nur obere Fristgrenze ausweisen und unter `## Annahmen` die fehlende Untergrenze nennen.

## Klasse 2 (falsche Aussage in Prosa)

Keine.

## Klasse 3 (fehlende Absicherung)

1. **`Fragen/NationalratAnfragen.lean`, `frage_anfrage_letzter_tag`.** Die Frage lautet „Gilt für jede Übergabe …?“, die Antwort „Ja, im Modell für jeden Übergabetag“, der Satz beweist aber nur den einen Tag (30. 11. 2026, `decide`); das `∀` steht nur in `beantwortung_letzter_tag`, das die Frage nur im Docstring nennt. Vorschlag: den Satz als Konjunktion mit `∀ u, …` formulieren (oder `beantwortung_letzter_tag` mit `∧` einbinden) oder die Frage auf den einen Tag beschränken.
2. **`Fragen/NationalratAnfragen.lean`, `frage_begruendung_nach_mittag`.** Die Frage hat im Gesetz keine entschiedene Antwort (Lesart, Issue #364); die Antwort „Im Modell nein“ steht als `false` (`begruendungMoeglich`), die Alternative (drei Stunden gehen vor, Begründung nach 15 Uhr) kommt als Antwort nicht vor. Der Hinweis „Materialien zu einer älteren Fassung sprechen für den Vorrang der drei Stunden“ fehlt die Kennzeichnung nicht bindend / Analogie (so im Kopf von `Anfragen.lean`). Vorschlag: Antwort als „offen; das Modell wählt die Lesart ‚beide Grenzen‘“ formulieren, Materialien als nicht bindend und zu einer älteren Fassung (16 Uhr) kennzeichnen. Der Kopf von `AnfragenAllaussagen.lean` nennt die Lesart bei `begruendung_fenster_gdw` korrekt.
3. **`weg_beschluss_gdw` und `frage_dringliche_klubkontingent` (Abs 3).** Der Kopf von `Anfragen.lean` zitiert § 93 Abs 1, 2 und 5 wörtlich, Abs 3 nicht; der Beschlussweg („Antrag von fünf Abgeordneten, stets möglich“) stützt sich nur auf eine Lesart im Docstring von `dringlicheWeg`. Die Frage sagt „der Antrag nach Abs 3 schon“. Vorschlag: Wortlaut Abs 3 nachtragen (nicht aus dem Gedächtnis, im RIS prüfen) oder die Aussage als Lesart kennzeichnen. Im neuen Kopf von `AnfragenAllaussagen.lean` steht „§ 93 Abs 1 bis 3“ ohne diesen Hinweis.
4. **Kopf von `AnfragenAllaussagen.lean`, `debatte_letzter_tag`, `beantwortung_letzter_tag`, `frage_anfrage_letzter_tag`.** Die beiden Fristenaussagen („der letzte zulässige Tag ist der Tag gleicher Benennung“) beruhen auf der Klemmregel als Lesart und, bei § 92 Abs 2, ohne die Hemmung durch die tagungsfreie Zeit (§ 107, `debatte_gehemmt` in `Anfragen.lean`). Der neue Kopf kennzeichnet weder das eine noch das andere (er verweist nur allgemein auf `Anfragen.lean`); ein Leser könnte „letzter zulässiger Tag“ als Gesetzesaussage lesen. Auch die Frage nennt die Klemmregel nicht. Vorschlag: ein Satz im Kopf („Klemmregel Lesart; Hemmung § 107 nicht angewandt“) und in der Frage.
5. **`Fragen/NationalratAnfragen.lean`, `frage_dringliche_klubkontingent`.** Der Sachverhalt der Frage nennt die bisherigen Klubverlangen nicht; die Antwort („hier ist es das dritte Verlangen des Klubs“) und der Satz (`b = 2`) setzen sie voraus. Vorschlag: in die Frage aufnehmen („der Klub hat bisher zwei Verlangen nach Abs 2 eingebracht“).

## Klasse 4 (Kleinigkeiten)

1. **Kopf von `AnfragenAllaussagen.lean`:** `anfrage_gdw` und `anfrage_mehr` stehen nicht im Kopf. „Entscheidet genau eine Bedingung je Weg“ ist ungenau: jede Bedingung ist eine Konjunktion (z. B. `5 ≤ u ∧ k = true ∧ b < 4`). „Hängt nur so von der Antwort ab“ (bei `rechtzeitig`) ist unscharf; belegt ist nur `rechtzeitig_gdw` und Monotonie.
2. **`begruendung_fenster_gdw`, Beispiel:** Der Randfall 12:00 Uhr (720: genau ein Zeitpunkt, 900) ist in keinem Beispiel und keiner Frage ausgerechnet (719 und 721 stehen da); bei Grenze beidseitig wäre `begruendungMoeglich 720 900 = true ∧ begruendungMoeglich 720 901 = false` ein Gewinn (der Satz deckt ihn allgemein ab).
3. **`aktuelle_stunde_nie_ohne_zaehltage`:** Der Docstring sagt „(oder sonst nicht zählend)“; bewiesen ist nur `fun _ => true`. Der Satz ist ein Sonderfall ohne praktischen Fall (alle Tage Feiertag) und das zugehörige Beispiel wendet ihn nur an; ehrlich als Plausibilitätsprobe benennen.
4. **`rechtzeitig_frueher` und `beantwortung_letzter_tag`:** „Ohne Voraussetzung an das Datum“ umfasst auch ungültige Daten und Antworten vor der Übergabe (dort ist `rechtzeitig` trivial wahr). Harmlos, aber der Kopf könnte es einmal ausweisen.
5. **`Fragen/NationalratAnfragen.lean`, `frage_klub_redezeit`:** „in der Debatte“ sollte „in der Debatte über eine Dringliche Anfrage“ heißen (§ 93 Abs 5); der Satz zeigt nur die konkrete Liste, nicht das `∀` aus `redezeit_drei_zehner` (der Docstring sagt „auch wenn kein weiterer Redner hinzukommt“, das trifft den bewiesenen Einzelfall).

## Was geprüft und in Ordnung ist

* Richtung und Hypothesen: `aktuelle_stunde_weniger_feiertage` (`hfg : f d → g d`, Voraussetzung mit `g`, Schluss mit `f`), `begruendung_spaeter_eingang` (spät ⇒ früh), `redezeit_weniger_redner`, `debatte_frueher` (Richtung `h ≤ h'`), `anfrage_mehr`.
* Grenzen beidseitig: Fristende ±1 Tag, Debatte ±1 Tag, Fünferschwelle (4/5), Redezeit 25/26 Minuten, Begründung 719/721, 48 Stunden (600/601).
* Weg-Sätze stimmen mit `dringlicheWeg` überein (Bedingungen `5 ≤ u`, `e = true`, `k = true ∧ b < 4`); `b = 4` ist das fünfte Klubverlangen.
* Lesart zur Begründung ist im Kopf und bei `begruendung_fenster_gdw` gekennzeichnet; Quantoren stimmen, wo „für alle“ behauptet ist (bis auf Frage 1, Klasse 3 Nr. 1).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1 Nr 1 (fehlende Untergrenze bei `debatteUeberBeantwortung`) | Definition unverändert (nur Sätze); `debatte_frueher` und Kopf von `AnfragenAllaussagen.lean` sagen ausdrücklich, dass nur die Obergrenze geprüft wird; offener Punkt im PR-Text. |
| K3 Nr 1 | `frage_anfrage_letzter_tag` enthält jetzt das `∀` (`beantwortung_letzter_tag`). |
| K3 Nr 2 | Antwort „Offen; Lesart“, Materialien als nicht bindend, ältere Fassung (16 Uhr), Analogie. |
| K3 Nr 3 | Abs 3 als Lesart des Moduls `Anfragen` gekennzeichnet (Kopf, Frage); Wortlaut von Abs 3 nicht ergänzt, da kein RIS-Abruf in diesem Paket. |
| K3 Nr 4 | Kopf nennt Klemmregel als Lesart und die nicht angewandte Hemmung nach § 107; Frage nennt die Klemmregel. |
| K3 Nr 5 | Sachverhalt der Frage nennt zwei bisherige Klubverlangen. |
| K4 Nr 1 bis 5 | Kopf präzisiert (Konjunktion, Monotonie, ungültige Daten), Beispiel 720/900/901 ergänzt, `aktuelle_stunde_nie_ohne_zaehltage` als Plausibilitätsprobe benannt, Frage zur Redezeit präzisiert. |
