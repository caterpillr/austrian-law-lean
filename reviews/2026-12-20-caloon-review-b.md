# Review Gruppe B (UStG, caloon): #1200, #1204, #1207, #1211, #1212

Grundlage: `git show pr-<N>:<Datei>` (der Worktree `caloon-int` enthält die neuen Module nicht im Arbeitsbaum), RIS-Zwischenspeicher aus `/home/hsy/p/austrian-law-lean/.ris-cache` (im Worktree gibt es keinen). Vorhanden und gelesen: UStG § 19 (NOR40273700), § 12 (NOR40263528), § 21 (NOR40265464), § 26 (NOR40254355), § 28 (NOR40279898), § 6 (NOR40273856), § 7 (NOR40189963). Nicht im Zwischenspeicher: der gesamte Anhang Binnenmarkt (Art 1, 3, 6, 6a, 7, 12, 19, 21, 25), UStBBKV, Schrott-UStV, Voranmeldungs-VO, NachweisVO ig Lieferung, Zoll-TE-Inf-V, ZollR-DG § 6a, BAO § 135/§ 204, sämtliche Judikatur und EU-Texte. Dort ist die Rechtslage "nicht geprüft".

## Übergreifend

- **Zusammenführung stand/UStG-1994-10004929.json:** Je zwei PRs tragen denselben Eintrag neu ein: `NOR40254357` (Art 1: #1200, #1212), `NOR40263813` (Art 12: #1200, #1212), `NOR40278432` (Art 21: #1200, #1207). Eine Union ergibt doppelte Einträge (gleicher Hash). Der Hauptagent muss je Dokumentnummer zusammenlegen und die `dateien` vereinigen.
- **Überschneidung #1200 und #1207 (Art 21 Abs 7/8/11 Zusammenfassende Meldung):** `LieferungEU.meldemonat` und `LieferungEU.berichtigung` (#1200, `BinnenmarktUndEinfuhr.lean`) rechnen dasselbe wie `Meldepflicht.meldung` und `Meldepflicht.korrektur` (#1207, `Meldepflicht.lean`). Die Ergebnisse stimmen auf den geprüften Beispielen überein (Monat, Frist 2. März 2026, 7. Jänner 2027/2028), aber es gibt zwei Begriffe, zwei Gültigkeitsgrenzen (#1200 ohne Jahresgrenze, #1207 `2020 ≤ Jahr`) und keine Wiederverwendung. #1200 trägt keine `@key` für Art 21, #1207 trägt sie. #1200 nennt "Quartals-ZM" nicht modelliert, #1207 modelliert sie. Empfehlung: #1200 sollte `meldung`/`korrektur` aus #1207 verwenden (Import) oder die Zweitfassung streichen.
- **Gemeinsame Stand-Einträge:** `UStG-1994-10004873.json` und `BAO-10003940.json` fügen sich per Union (verschiedene Dateien je Eintrag), geprüft, keine Konflikte erkennbar.
- **PLAN.md:** #1200 legt die Überschrift "Steuerrecht – offene Prüfungen der Modellgrenzen" an, #1204/#1207/#1211/#1212 "Steuerrecht – weitere Modellgrenzen". Nach der Union stehen zwei Überschriften. Die Hauptsache vereinheitlichen.
- **Fristrahmen:** In #1200 (`berichtigung`) und #1207 (`meldung`, `korrektur`) steht fest verdrahtet `Fristende.fristendeAvg33`, obwohl der Kopf "BAO § 108" nennt. Das Modul `BAO/Fristen.lean` (#1200 importiert es, nutzt es nicht) stellt fest, dass die BAO wie das AVG rechnet (`bao_wie_avg`), die Werte stimmen also. AGENTS.md Abschnitt 3 verlangt aber den Rahmen als Parameter. Klasse 3.
- **Verwaltungsmeinungen (UStR Rz 2605b/d, 2121, 2751/2753, 4296/4296a, BMF-FAQ):** Sie stehen in den PR-Texten, in #1204/#1207/#1211 auch in Befunden und Docstrings, aber in keinem PR gibt es einen Eintrag unter `quellen/richtlinien/` (kein Register, kein Abrufdatum, kein Hash). AGENTS.md verlangt das für jede zitierte Richtlinienstelle. Klasse 3 bei #1204, #1207, #1211, #1212.

## #1200 EU-Erwerb, Lieferung und Einfuhrumsatzsteuer (`UStG/BinnenmarktUndEinfuhr.lean`)

**Klasse 1:** keine festgestellt. Art 19, Art 1, Art 6, Art 7, Art 21 und die NachweisVO sind nicht prüfbar (Texte fehlen). Geprüft: § 26 Abs 3 und Abs 5 lit a (Fälligkeit am 15. des Monats nach Verbuchung, frühestens 15. des zweitfolgenden Monats nach dem Voranmeldungszeitraum, `nominellKonto`/`konto`, Zeile ~265 ff.) stimmt mit dem Text überein; § 28 Abs 70 (zweiter, Z 2 betreffend Einfuhren nach dem 31. 12. 2026, BGBl I 62/2026) stimmt mit dem Zwischenspeicher überein (Hinweis "Abs. 70 ... ein zweites Mal vergeben" steht dort).

**Klasse 2:**
- `BinnenmarktUndEinfuhr.lean` Abschnitt `ErwerbEU.pruefe` (~Zeile 85): Ergebnis `.steuerpflichtig` ohne Prüfung von Erwerber (Unternehmer, nicht Kleinunternehmer/Schwellenerwerber) und Erwerbsschwelle (Art 1 Abs 4). Der Kopf sagt "ohne Schwellen- oder Sonderfall", aber #1212 `Handelsfaelle.schwelle` bildet genau diese Schwelle ab und ist nicht eingebunden (weder Import noch Verknüpfungssatz). Gemeinsam gelesen ist `.steuerpflichtig` für einen Erwerb unter der Schwelle falsch. Mindestens im Ergebnistyp oder im Namen der Funktion kenntlich machen ("nur Grundtatbestand").
- `LieferungEU.standardweg`/`materiellePruefung` (~Zeile 140–180): `false` heißt "Standardnachweis nicht festgestellt" und wird im Docstring so erklärt ("keine abschließende Versagung"), der Typ ist trotzdem `Bool`. Nach AGENTS.md soll so ein Bool `…Festgestellt` heißen oder ein dreiwertiger Typ sein.
- `konto` (Zeile ~255): Der Ausgang `.uebergangOffen` entsteht bei jeder Einfuhr bis 31. 12. 2026 mit Schuld ab 2027, sobald sich die Zuständigkeit nach beiden Fassungen unterscheidet. § 28 Abs 70 knüpft an "Einfuhren, die nach dem 31. Dezember 2026 ausgeführt werden" (Zwischenspeicher NOR40279898). Der Text spricht eher für die Einfuhr, die PR-Texte nennen es zu Recht "Wortlautfrage". Ehrlich, aber der Fall "Einfuhr 2026, Schuld 2027" bleibt offen, obwohl der zitierte Satz die Einfuhr nennt. Das im Befund begründen (Wortlaut "Umsätze und sonstige Sachverhalte im Zusammenhang mit Einfuhren").

**Klasse 3:**
- `berichtigung` (Zeile ~215): fest `fristendeAvg33` (siehe übergreifend), und `berichtigung` prüft nicht, ob die Meldung abgegeben wurde (`korrektur` in #1207 tut es). Bei Kenntnis vor Abgabe liefert `berichtigung` trotzdem eine Frist.
- `-- Modultabelle:` nennt `erwerb`, `steuertag`, `pruefe`: Das sind Definitionen, keine Sätze. `erwerb` und `pruefe` sind außerdem projektweit mehrdeutig (`erwerb` in `Faelle/ErsteWohnung.lean`, `Vermoegen/Belastung.lean`; `pruefe` in rund 80 Modulen), die Linkauflösung der Webseite wird mehrdeutig. Als Schlüsselsätze passen die echten Sätze (`liefererBefreit`, `ohneSperre`, `umrechnung`) besser, oder qualifizierte Namen.
- `liefererBefreit` und `umrechnung` sind Entfaltungen (`simp [erwerb, h]`, `unfold … omega`) ohne eigene Rechtsaussage. Im Docstring als Entfaltung kennzeichnen.
- `nominellKonto` (Zeile ~320): Der Docstring gibt selbst an, ein Gleichheitsbeweis mit `konto` fehle. Zwei Rechnungen derselben Fälligkeit nebeneinander, ohne Verbindungssatz. Satz `nominellKonto … = nominell …` für gültige Eingaben wäre der Prüfwert.
- `Ergebnis` mit `erwerbsortOffen` bei `!ausAnderemMitgliedstaatNachAT`: "nicht geregelt" statt "kein Erwerb" ist richtig gewählt, aber der Name sagt nicht, dass der Fall ein Inlandsfall ist.
- Nur ein `@key` (`steuertag`, Art 19 Abs 2 Z 1). Alle übrigen Funktionen (`erwerb`, `pruefe`, `standardweg`, `meldemonat`, `berichtigung`, `konto`, `nominellKonto`) tragen keine `@key` oder `@nicht-modelliert`-Zuordnung für Art 1, 6, 7, 12, 21 und § 26. Die Abdeckung nach Stellen ist damit weitgehend unzugeordnet.

**Klasse 4:** `site/befunde.md` enthält nur `steuerfrage_steuertag1`, nicht `steuerfrage_steuertag2` (beide stehen in `Fragen.lean`; die PR-Prüffälle nennen beide). Das ist die einzige Frage, die in den Gruppe-B-PRs fehlt. Abschnittsüberschrift "Regression nach der Gegenprüfung" im PR-Text ist Prozessprosa.

**Urteil: mergen nach kleinem Fix** (befunde.md ergänzen, Modultabelle, Verknüpfung mit #1207/#1212 oder Hinweis). Recht gegen Art 19/21 selbst nicht prüfbar.

## #1204 Steuerschuld UStBBKV/Schrott-UStV (`UStG/Warenuebergang.lean`)

**Klasse 1:** Aus § 19 Abs 1e (Zwischenspeicher NOR40273700) stimmen: lit a ohne Betragsgrenze (Emissionsrechte), lit b mindestens 5 000 Euro im Rechnungsentgelt (`decide (500000 ≤ cent)`, Grenzfall 5 000 Euro = Empfänger, `praxis_Warenuebergang` richtig), Voraussetzung Unternehmer. UStBBKV §§ 1–2 und Schrott-UStV §§ 1–3 liegen nicht vor, daher nicht prüfbar: Schwelle 5 000 Euro für Konsolen/Laptops/Tablets, die Summenbildung über alle drei Gruppen in `gruppen`, die Bedeutung von `metallNachAusnahmen` (`verzicht` und die Umkehrung `v.map (!·)` unterhalb 5 000 Euro) und `gasStrom` (`h && e`) sind ungeprüft. Der Hauptagent sollte sie mit dem VO-Text abgleichen.

**Klasse 2:**
- `schuld` (Zeile ~48): kein Datumsparameter. Der Kopf sagt "2026", die Befunde sagen, Art 199a MwStSystRL gelte nur bis Ende 2026 und die Verlängerung RL (EU) 2026/2653 bringe die nationale Schwelle nicht automatisch. Hängt die Geltung der UStBBKV an einer Befristung, liefert `schuld` für 2027 weiter `.empfaenger`. Eingabe `Datum` oder Vorbehalt im Ergebnis fehlt. Die Richtlinie 2026/2653 und die Befristung der UStBBKV sind in den Quellen nicht zu belegen (nicht geprüft).
- `mischung` (Zeile ~64) wird von `schuld` nicht verwendet. Der Übergang für `.schrottAnlage`/`.schrottBearbeitungZ2`/`.bruchgoldZ3` ist unbedingt `true`; die Entgeltanteilsregel nach § 3 Schrott-UStV (überwiegend) ist ein Nebenpfad ohne Verbindung. Ohne Verbindung rechnet `mischung` ins Leere. Falls das ein gewollter getrennter Prüfschritt ist, Satz oder Verweis ergänzen.
- `haftung` (Zeile ~72): Das Modulkopf-`@nicht-modelliert` begründet vielfach "Haftung des Leistenden ... getrennt", und der Docstring sagt "Die Haftung ... ist vom Übergang zu trennen". Der Rumpf `(schuld …).map (· = .empfaenger)` setzt aber Haftung gleich Übergang und trägt `@key … abs1e/satz1` sowie `…/satz3`. § 19 Abs 1e: Haftung steht in Satz 2 ("Der leistende Unternehmer haftet für diese Steuer"), nicht in Satz 1. Das ist widersprüchlich und die `@key`-Zuordnung zum falschen Satz. Außerdem haftet der Leistende nach Abs 1e nicht nur "wenn Übergang", sondern es gilt zusätzlich, was Abs 1d Satz 2 an die VO delegiert; ob die UStBBKV und Schrott-UStV die Haftung ebenfalls anordnen, ist nicht geprüft.

**Klasse 3:**
- `Ware.gasStrom (weiterverkaufHauptsache eigenverbrauchUntergeordnet : Bool)` und `Ware.metallNachAusnahmen (verzicht : Option Bool)`: "Haupttätigkeit", "untergeordnet" sind unbestimmte Rechtsbegriffe und gehören als `Wertung` hinein, nicht als `Bool` (AGENTS.md, Wertungsregel; `h && e` wertet "nein/offen" gleich).
- `gruppen` (Zeile ~105): fest verdrahtet, dass Mobiltelefone getrennt und Konsolen/Laptops/Tablets zusammengezählt werden. Der Befund hängt es an die "BMF-FAQ zur UStBBKV für getrennt zuordenbare Entgelte". Das ist eine Verwaltungslesart oder ein Vorschlag aus der FAQ, nicht Gesetzestext, und steht ohne Kennzeichnung als eigene Ebene (kein Richtlinienregister). § 19 Abs 1e lit b sagt "das in der Rechnung ausgewiesene Entgelt"; die Zusammenfassung mehrerer Rechnungen/Lieferungen ist eine Lesart und gehört als Eingabe oder mit `offen` in den Code.
- `mobilUnabhaengig` ist per `rfl` bewiesen und Schlüsselsatz der Modultabelle: reine Entfaltung. `warenuebergang_privat` ist dagegen ein echter Satz.
- `metall_verzicht_grenze` zeigt nur, dass ab 5 000 Euro `verzicht` nichts ändert, benennt aber nicht, was `verzicht` ist.
- Kein `Verfeinerbar`/`Monoton` für `schuld` (`Option Schuldner` mit `none` als offen). Nur Hinweis, gilt nur für neue Fach-Ergebnistypen mit eigenem Offen-Ausgang.

**Klasse 4:** Die Modulkopf-Quelle "UStR Rz 2605b und 2605d" (nur im PR-Text) und der Befund "RL (EU) 2026/2653 verlängert die Ermächtigung ab 21.12.2026 bis Ende 2030" sind mit den vorliegenden Quellen nicht belegbar. Zitat in der Kopfzeile "…im Sinne des Art. 3 der Richtlinie 2003/87/EG über ein System für“ endet mitten im Satz; stimmt mit dem Text überein, ist aber als Zitat wenig aussagekräftig.

**Urteil: mergen nach kleinem Fix** (Haftungswiderspruch und `@key`, Zeitvorbehalt, Wertungstypen). Vorbehalt: Werte der UStBBKV und Schrott-UStV vom Hauptagenten mit dem Verordnungstext abgleichen, ich konnte sie nicht lesen.

## #1207 UVA-Entfall und Quartals-ZM (`UStG/Meldepflicht.lean`)

**Klasse 1:** Nicht gegen Text prüfbar (Voranmeldungs-VO, Art 21, BAO § 135 fehlen). Zu verifizieren, bevor gemergt wird:
- `Meldepflicht.lean` Zeile ~54 `zmFestsetzbar`: Grenze 50 Euro mit `< 499950` (nicht festsetzbar) und `≥ 500000` (festsetzbar). Ob Art 21 Abs 9 / § 135 BAO "50 Euro nicht erreicht" oder "nicht übersteigt" sagt, bestimmt, ob genau 50,00 Euro festsetzbar ist. Zwischenzone 499950 bis 499999 (Rundung) ist als `none` ehrlich.
- `zmGrenze` (Zeile ~48): Obergrenze `min summeCent 22000000` (1 % der Summe, höchstens 2 200 Euro in Hundertstelcent). Betrag 2 200 Euro, 1 % und die Einheit "Hundertstelcent" nicht belegt.
- Umsatzgrenze 55 000 Euro (Zeile ~34, `5500000`) und Ausklammerung steuerfreier Umsätze nach § 6 Abs 1 Z 7–28 in `entfallNach`.

**Klasse 2:**
- `entfallNach` (Zeile ~30): Parameter `jahr` ist nicht erklärt (Vorjahr, Veranlagungsjahr, Voranmeldungsjahr?). `jahr < 2025 → none`. Die Umsatzjahre bleiben unbestimmt.
- Die Verwaltungslesart (`UmsatzLesart.verwaltung`, UStR Rz 2751/2753) ist als Spannung mit beiden Sichten im Code (`entfall` verlangt Gleichheit sonst `none`): das ist gut, aber Rz 2751/2753 stehen nicht im Richtlinienregister und nicht im Code-Docstring von `UmsatzLesart.verwaltung`.
- `meldung`: Guard `2020 ≤ lieferung.jahr` ohne Begründung (undokumentierte Wahl). `korrektur` verlangt `ende.monat == letzter z ende.monat`; Art 21 Abs 8 nicht geprüft.
- `quartalsbedingung` (Zeile ~125): zählt `laufend` als "kumuliert bis zum Prüfmonat". Ob die EU-Bedingung (Art 263 Abs 1a MwStSystRL) "übersteigt nicht" (≤) für laufendes und vier Vorquartale lautet, nicht geprüft (Cellar-Text nicht vorhanden; kein `cellar.py`-Eintrag im PR). Als "Nur die Betragsbedingung, keine automatische Änderung" ist es ehrlich beschrieben.

**Klasse 3:**
- `uva_ueberschuss_aufstellung` (Schlüsselsatz der Modultabelle) ist `aufstellung .ueberschuss true = true := by decide`: eine Konstante, die `Veranlagung.aufstellungNoetig` entfaltet. Ersatz: Aussage über alle Eingaben (z. B. `aufstellung s true = false ↔ s = .null ∨ s = .zahlung 0 _`).
- `zm_quartal_umfasst` ist reine Arithmetik über `letzter`, kein Rechtssatz im Sinne von AGENTS.md.
- `entfall`: bei Eingabe `.zahlung 0 _` ergibt sich `none` sogar bei `aufgefordert = true` (der PR-Text erwähnt es). "Feststehend schlägt offen": Die Aufforderung stellt fest, dass der Entfall ausscheidet; die Eingabe `zahlung 0` ist aber unmöglich (statt `.null`), `none` ist dort vertretbar, sollte im Docstring stehen, nicht nur im PR-Text.
- Quellenliste nennt BAO § 204 (NOR40246305) und § 135 (NOR40043933) sowie ARG § 7, aber kein Satz benutzt § 204 oder § 135. In `stand/BAO-10003940.json` steht der Eintrag § 135 mit Datei `Meldepflicht.lean` und die Notiz zu § 204 "Abs 4 zum Tageszinssatz in Zahlungsfolgen" verweist auf ein Modul "Zahlungsfolgen aus Paket J", das es noch nicht gibt (PR-Text). Die Notiz ist außerdem ohne Satzzeichen an den bisherigen Text angehängt ("(Rundung auf Cent) Abs 4 zum …").
- Modul-/Fragenbezug: Die zwei Praxisfragen (`praxis_Meldepflicht`, `praxis_Meldepflicht_grenze`) sind echte Beispiele, aber `praxis_Meldepflicht` beweist nur einen Einzelfall mit `decide +kernel`.

**Klasse 4:** Kopfzeile "Binnenmarkt Art 21 Abs 3, 7 bis 9 iVm BAO § 108 Abs 3" nennt die BAO, der Code ruft aber die AVG-Funktion. Die Anmerkung "Keine Fortschreibung in das Meldesystem ab Juli 2030" im Befund ist eine Prognose (ViDA) ohne Quelle.

**Urteil: mergen nach kleinem Fix** (Konstantensatz ersetzen, Dokumentation von `jahr`, Quellenliste auf Verwendetes beschränken, Notiz § 204 reparieren), vorbehaltlich Prüfung der Beträge gegen Art 21 Abs 9 / VO.

## #1211 Vorsteuerberichtigung und EU-Erstattung (`UStG/Vorsteuerwechsel.lean`)

**Klasse 1:** Aus § 12 Abs 10 und 13 und § 21 Abs 11 (Zwischenspeicher) stimmt: vier Folgejahre nach dem Jahr der erstmaligen Verwendung (`beweglich_nach_frist`: `erst + 5 ≤ jahr` → 0), Fünftel, Berichtigung im Lieferfall für den Restzeitraum im Lieferjahr, 60-Euro-Grenze ("nicht übersteigt", `≤ 6000 * 50000`; Einheit = Fünfzigtausendstel Cent rechnet sich korrekt), Antrag elektronisch, unbeachtlich ohne Angaben nach Art 8, 9 und 11, keine Weiterleitung bei Art 18. Nicht prüfbar (RL 2008/9/EG liegt nicht vor): Frist 30. September, 50/400 Euro, Mindestperiode drei Monate, Antragsstellung erst nach Periodenende (`eingang.le Periodenende → ungueltig`; ein Antrag genau am letzten Tag der Periode gilt als ungültig, ob das so steht, ist offen).

**Klasse 2:**
- `folge`/`aenderung`/`wechsel` (Zeile ~92 ff.): § 12 Abs 11 verlangt, dass "Abs. 10 nicht zur Anwendung gelangt" und dass der Gegenstand "für sein Unternehmen hergestellt oder erworben" ist; `aenderung` ist `verhaeltnisse || wechselBesteuerung`, `wechsel` ist `jetzt - bisher`, beides ohne diese Voraussetzungen. `@key abs11, abs12` überdeckt mehr, als gerechnet wird. Abs 12 Satz 2 (Wechsel zwischen allgemeinen Vorschriften und § 22) wird durch einen zweiten Bool abgebildet, ohne den § 22-Bezug.
- `folge … = none` für `.nurRechtsirrtum` ist kein "Nein": `none` heißt sonst "Modell weiß es nicht". Die Frage in `Fragen.lean` `praxis_Vorsteuerwechsel_grenze` antwortet "Nein, der Wechselbetrag entfällt", das beweist aber nur, dass die eigene Fallunterscheidung `none` liefert. Der Rechtssatz (VwGH Ro 2021/15/0017) liegt nicht vor (nicht geprüft); sagt er nur, dass eine bloße Neubewertung kein Wechsel sei, gehört das in einen eigenen Ausgang, nicht in `none`.
- `erstattung`: Kopf sagt "im Eurogebiet", der Parameter heißt `andererEUStaat`; die 50/400-Euro-Beträge gelten nach Art 17 RL als Eurobeträge bzw. Gegenwert, der Code unterscheidet das nicht. Entweder Parameter `euroStaat` oder Hinweis.

**Klasse 3:**
- `korrekturbetrag` (Zeile ~29): `jahresLesart : Bool := true` als Voreinstellung: Eine Lesart (Bagatellprüfung je Jahresfünftel statt am gesamten Rest) wird still gewählt (AGENTS.md: Lesart als Eingabe mit Voreinstellung `.offen`, oder nur mit Beispiel). `beide` zeigt beide Lesarten, aber als unbenanntes Paar (Gesamt, Jahr) in dieser Reihenfolge, was im Docstring nicht steht. UStR Rz 2121 steht als Quelle der Lesart im PR-Text, nicht im Code und nicht im Richtlinienregister.
- `rest := … min 1 (erst + 5 - jahr)` und `erst + 5 - jahr` im Lieferfall rechnen mit Nat-Subtraktion. Für `jahr ≥ erst + 5` ergibt sich 0 (richtig, durch `beweglich_nach_frist` abgedeckt), aber die Regel "nie still per Nat-Subtraktion kürzen" gilt; ein `guard` oder eine explizite Fallunterscheidung wäre sauberer. Ebenso `bis-von` in `erstattung`, wo `von > bis` vorher ausgeschlossen ist (unproblematisch).
- `keinWechselDurchIrrtum` (Schlüsselsatz der Modultabelle) ist `rfl`: Entfaltung.
- `Antrag.vorpruefungPositiv` ist als Name klar, aber `Antrag.fristPruefen` und `mindestbetragOffen` mischen Verfahrensstufen und Ergebnis in einem Typ. Vertretbar.

**Klasse 4:** Der Praxisfall "Die Bagatellgrenze ist im laufenden Nutzungsfall nicht überschritten" beruht auf `lieferung = false`; im Fall der Lieferung gibt es die zwei Lesarten. Die Antwort müsste das sagen.

**Urteil: mergen nach kleinem Fix** (Lesart-Eingabe, `praxis_Vorsteuerwechsel_grenze` entweder streichen oder als Modellaussage kennzeichnen, Abs-11-Voraussetzungen ergänzen oder `@key` einschränken).

## #1212 Erwerbsschwelle, EU-Kleinunternehmen, Dreieck, Reiseausfuhr (`UStG/Handelsfaelle.lean`)

**Klasse 1:** Gegen § 6 Abs 1 Z 27 (Zwischenspeicher) stimmt `euBefreiung`: 100 000-Euro-Schwelle für den Unionsumsatz im Vorjahr und laufenden Jahr (`≤ 10000000` Cent), keine Toleranz für den Unionsumsatz (Z 27 Satz 9–10 erlauben nur die 10-%-Toleranz der Kleinunternehmergrenze; `Kleinunternehmer.lage true …` übernimmt sie), Befreiung ab Mitteilung bzw. Bestätigung (`ab.le tag`), Rechtsstand ab 2025. § 7 Abs 4 Satz 3–5 (Rückgängigmachung der Versteuerung im Voranmeldungszeitraum des Nachweiseingangs, gleichmäßige Handhabung, Nachweis der Höhe) stimmt mit `reiseausfuhr` überein. Nicht prüfbar: Art 1 Abs 4 (11 000 Euro, `1100000`), Art 25 Abs 3–6, ZollR-DG § 6a, Zoll-TE-Inf-V §§ 3–4, RL, Judikatur (C-247/21, C-580/16, Ra 2015/15/0017, Ro 2020/13/0016).

**Klasse 2:**
- `reiseausfuhr` (Zeile ~100): liefert `none` sowohl bei unmöglichen Eingaben (Datum, Reihenfolge) als auch bei nicht erfüllten Voraussetzungen (`z3`, `einheitlich`, `zuerstVersteuert`, `hoeheNachgewiesen = false`). Letzteres ist ein bestimmtes Ergebnis ("die Rückgängigmachung ist in diesem Zeitraum nicht möglich"), nicht "weiß nicht". Eigener Ausgang oder `Option Datum` nur für Eingabefehler. Der Test `… hoehe false = none` legt das Muster fest.
- `vergleich` (Zeile ~125): Fehlt nur `hinweisDreieck`, `rechnungGrundmerkmale`, `uidErwerber` oder `uidAbnehmer`, liefert die Funktion `none`. Die Befunde sagen "andere UID-Mängel bleiben offen"; für `hinweisDreieck = false` (Rechnung ohne Dreiecksvermerk) und `rechnungGrundmerkmale = false` ist der Fall nach Wortlaut Art 25 Abs 3/5 feststehend. "Feststehend schlägt offen" verlangt dort ein `some (false, …)` mindestens in der Wortlautspalte. Der Satz `dreieck_ohne_vermerk` ist nach dem Namen "ohne Vermerk" auf `hinweisSchuld` gemünzt, deckt `hinweisDreieck` nicht ab. Name irreführend.
- `schwelle` (Zeile ~20): Rückgabe `Bool` mit dem Namen des Tatbestands; `true` heißt "Ausnahme von der Erwerbsbesteuerung greift", das sagt der Name nicht (AGENTS.md: "Der Name eines `Bool` sagt, was `ja` bedeutet").
- `nachweis`: `none` bei `zeitraumRichtig = false` ist als offen ausgewiesen (gut), aber `summeJeAbnehmer` wird nur als Bool eingegeben.

**Klasse 3:**
- Schlüsselsatz `ohneZustimmung` (`rfl`, Entfaltung von `formGeprueft`) und die Fragen-Antwort `praxis_Handelsfaelle_grenze` stützen sich darauf. Der Name `ohneZustimmung` ist zusätzlich ein Funktionsname in `TirStrG/Bauabstand.lean` (Zeile 281). Namenskollision in der Modultabelle (projektweit eindeutig, Linkauflösung); umbenennen (z. B. `notfall_ohne_zollzustimmung`).
- `formGeprueft .elektronisch = true` ohne Bedingung, `formGeprueft` sonst `Bool` aus den Eingabe-Bools; "false" heißt "Form nicht festgestellt".
- `schwelle_uebertritt_ganz` ist ein echter Satz. `dreieck` ist ein reines UND über neun Bool-Felder, ohne Wertung für unbestimmte Begriffe ("Anschluss an Erfassten", "Grundmerkmale der Rechnung").
- Die Verwaltungslesart UStR Rz 4296a (verspätete ZM zählt) steht nur im PR-Text, nicht im Code und nicht im Register. Im Code ist die Doppelspalte `vergleich` ("Wortlaut", "unionsrechtlich") richtig angelegt, aber die zweite Spalte `true` bei `spaeterVollstaendig` benennt die Quelle (Bühler) nur im Docstring von `Meldestand`, nicht im Docstring von `vergleich`.
- Keine Verbindung zu #1200 (`ErwerbEU.pruefe` erhält keinen Schwellenparameter); `euBefreiung` und `Kleinunternehmer.lage` sind sauber wiederverwendet.

**Klasse 4:** "Luxury Trust" und "Bühler" erscheinen als Kurzname, die Fundstelle (Rn 51 und 61 bzw. 49–60) steht dort. Die Befunde sind sehr lang und verwenden "z3" und "BMR" ohne Erklärung im Kopf (`z3` wird im Befund erklärt).

**Urteil: mergen nach kleinem Fix** (Namenskollision `ohneZustimmung`, `reiseausfuhr`-Ergebnistyp, `vergleich` bei feststehenden Mängeln, Bool-Namen).

## Nicht geprüft

- Alle Texte des Anhangs "Binnenmarktregelung" (Art 1, 3, 6, 6a, 7, 12, 19, 21, 25): nur gegen eigene Kenntnis plausibilisiert, der Zwischenspeicher hat sie nicht.
- UStBBKV §§ 1–2, Schrott-UStV §§ 1–3, Voranmeldungs-VO §§ 1, 2, 4, NachweisVO ig Lieferung §§ 2, 5, 6, 9, Zoll-TE-Inf-V 2019 §§ 3–4, ZollR-DG § 6a, BAO § 135 und § 204: fehlen im Zwischenspeicher.
- Alle Rechtssätze und EuGH/VwGH-Entscheidungen (Ra 2022/13/0088, Ro 2021/15/0017, Ra 2015/15/0017, Ro 2020/13/0016, Ro 2024/15/0007, C-580/16, C-247/21, C-80/20, X und Facet) sowie RL (EU) 2026/2653, RL 2008/9/EG, Art 263 Abs 1a MwStSystRL, Art 199a MwStSystRL, DVO 282/2011: nicht gelesen.
- UStR-Randzahlen (Rz 2605b/d, 2121, 2751, 2753, 4296, 4296a) und BMF-FAQ: nicht gelesen, nicht im Richtlinienregister.
- Die Hashes in `stand/*.json` (norm-text-v1) wurden nicht nachgerechnet. Die Anzahlen im PR-Text ("20 `@key`", "44 ausgeklammerte Stellen", "89 Normverweise" usw.) wurden nicht gegen `tools/stellen.py` geprüft (Auftrag: nicht bauen).
- Lean-Kompilierbarkeit und die `decide`-Beispiele wurden nicht ausgeführt.
