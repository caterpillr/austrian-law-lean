# Review: HebG, Berufszugang, § 54a und Übergangsrecht (28. 12. 2026)

**Umfang:** `HebG/Zugang.lean`, `HebG/Strafen.lean`, `HebG/Uebergang.lean`, `Fragen/HebammenZugang.lean` und die Änderungen im
Kopf von `HebG/Berechtigung.lean`, gegen den RIS-Text der §§ 1, 2, 10 bis 13, 16, 54a, 55, 56, 61, 61a, 62a HebG, die früheren
Fassungen von § 6, § 10 und § 54a, § 6a und § 22 VStG. Zusätzlich gelesen: §§ 17, 21, 22, 22a, 38, 57 bis 60, 61d HebG.
Judikatur ‚HebG 1994 §10‘ (VwGH, Rechtssätze) wiederholt: 4 Treffer wie angegeben, das Zitat zu Ro 2016/11/0020 (J02) stimmt.
`tools/zitate.py` über die drei neuen Module: keine Abweichung. Die Fragen-Datei samt Importen baut mit `--wfail`.

Die eigenen Antworten auf die sechs Fragen und die Randtage wurden vor dem Lesen der Definitionen notiert. Ganz blind war das
nicht, weil die Docstrings der Fragen die Antworten enthalten und das Prüfblatt die erwarteten Werte nennt.

## Klasse 1: verdrehte Ungleichung oder Rundung

Keine Funde.

## Klasse 2: falsches oder zu bestimmtes Ergebnis

1. `Zugang.ohne_eintragung_nicht_berechtigt`, `Zugang.berufsberechtigt` und `## Befunde` („ohne Eintragung in das
   Hebammenregister keine Berufsberechtigung“): § 21 Abs 1 HebG berechtigt Staatsangehörige des EWR und der Schweiz zu
   vorübergehenden Dienstleistungen ausdrücklich ‚ohne Eintragung in das Hebammenregister‘; § 17 Abs 1 lässt eine Tätigkeit zur
   Fortbildung mit Bewilligung zu. Beides steht weder an der Funktion noch unter ‚Nicht modelliert‘. Wer das `nein` in
   `Strafen.Tatbestand.ohneBerechtigung` als `berechtigtNachHebG` einsetzt, erhält für eine Dienstleisterin nach § 21 eine
   Übertretung. Die Funktion auf die Berechtigung nach § 10 einschränken (Name oder Docstring, Befund, Satz) und §§ 17, 21
   nennen (`Ausuebung.darfBeginnen`, `Ausuebung.bewilligungMoeglich`). Auch `frage_ohne_register` sollte den Vorbehalt nennen.
2. `Zugang.berufsberechtigt` entscheidet eine offene Frage ohne Lesart: § 22 Abs 1 Z 1 verlangt bei Wegfall einer
   Voraussetzung des § 10 die Entziehung der Berechtigung. Das spricht dafür, dass sie bis zum Bescheid fortbesteht; das Modell
   sagt `nein`. Umgekehrt sagt es `ja` für eine Hebamme, der die Ausübung nach § 22a vorläufig untersagt ist. Beides als Grenze
   nennen (*Lesart*) und § 22a unter ‚Nicht modelliert‘ oder als Eingabe führen.
3. `Strafen.befund`: Bei `gerichtlichStrafbar = .ja` und offenem Tatbestand steht `offen`, etwa
   `befund ⟨2026, 12, 29⟩ (.verordnung .offen) .ja = some .offen`. Nach § 22 Abs 1 VStG (bis 2022 nach dem Vorbehalt im
   Einleitungssatz) steht aber fest, dass keine Verwaltungsübertretung vorliegt. Feststehend schlägt offen (AGENTS.md, 3.2):
   hier ein Ausgang ohne Übertretung (`gerichtlich`).
4. `Strafen.genannt`, `Strafen.befund` und `frage_anzeige`: Dass Z 4 § 6a in keiner der beiden Fassungen nennt, stimmt
   (`NOR40243911`, `NOR40099851`), ebenso dass die Pflicht bis 29. 10. 2019 als § 6 Abs 5 erfasst war (`NOR12137379`). Das
   Ergebnis `nichtErfasst` (‚§ 54a erfasst das Verhalten nicht‘) geht weiter: Z 4 nennt den ganzen § 6, und § 6 Abs 1 verlangt,
   den Beruf gewissenhaft und ‚unter Einhaltung der hiefür geltenden Vorschriften‘ auszuüben. Ob ein Verstoß gegen § 6a so
   erfasst ist, ist offen. Die *Lesart* im Befund sagt nur, dass ‚§ 6‘ nicht auch § 6a meint; § 6 Abs 1 als Gegenlesart nennen
   oder `offen` liefern. Der Befund „Anzeigepflicht seit 2019 nicht mehr in Z 4 genannt“ kann bleiben.

## Klasse 3: überzogen oder nicht mitmodelliert

5. `Strafen.erfuellt` liest `heranziehen` nicht (Scheinparameter). Auch dass überhaupt eine Tätigkeit ausgeübt wird (Z 1) oder
   jemand zu ihr herangezogen wird und sie ausübt (Z 2), ist weder Eingabe noch ausgewiesene Annahme:
   `.ohneBerechtigung false .nein .nein` ergibt schon die Übertretung. Das Feld streichen oder eine Wertung zur Tätigkeit
   aufnehmen, jedenfalls die Annahme nennen.
6. `## Befunde` in `Zugang.lean`: ‚eine nach § 42a Abs 6 ergangene Eintragung zusammen mit ihrem Bestehen‘ ergebe die
   Berechtigung. `eingetragen_nach_42a_berechtigt` setzt voraus, dass alle Voraussetzungen am Stichtag feststehen; die
   ergangene Eintragung allein trägt nichts. So formulieren.
7. `Zugang.empfangRechtzeitigBestaetigt` trägt `@key …/p12/abs6/satz1`, bildet aber nur die Empfangsbestätigung ab, nicht
   ‚mitzuteilen, welche Unterlagen fehlen‘. Als Grenze nennen.
8. Kopf von `Uebergang.lean`, ‚Geltungsbeginn‘: ‚die Funktionen geben davor `none`‘ stimmt nicht für
   `nachAltemAusbildungsrecht` (§ 55) und `anteilBundesgremium` (§ 61 Abs 1); beide haben keinen Stichtag. Auch die Funktionen
   zu §§ 61a und 62a haben keinen. Satz berichtigen.
9. `frage_betten`: Die Antwort ‚Nein‘ verschweigt, dass § 56 eine Grundsatzbestimmung ist, die die Landesgesetze bindet; bis zu
   Ausführungsgesetzen gilt nach § 57 die Hebammen-Dienstordnung als Landesgesetz weiter. Ein Halbsatz in der Antwort genügt.
10. `anzeige_2019_nicht_mehr_genannt` und `partielle_aufklaerung_erst_seit_2022` entfalten nur die Definition `genannt`. Sie
    stehen als Schlüsselsätze in der Modultabelle und sind nicht als solche ausgewiesen (AGENTS.md, 3.2).

## Klasse 4: kleinere Unschärfen und Gate

11. `python3 tools/module_erzeugen.py --pruefen` scheitert: `AustrianLawLean.lean` und `site/module.md` kennen die neuen Module
    nicht. Mehrere Dokumentnummern der ‚Fassung‘-Zeilen fehlen in `stand/`, deshalb prüft `tools/stellen.py` diese Stellen noch
    nicht (`tools/integrieren.py --eintraege`). Für § 12 Abs 6 Satz 2, Z 1, Z 2 und Schlussteil meldet es ‚ohne Zuordnung‘.
12. In `Strafen.lean` und `Uebergang.lean` kleben im Kopf zwei Aufzählungspunkte zusammen (‚erfasst.* @nicht-modelliert‘,
    ‚§ 56.* @nicht-modelliert‘).
13. § 61d Abs 1 Z 2 verweist für die Anzeige noch auf den weggefallenen § 6 Abs 5. Das passt zum Befund zu § 6a und ist ein
    mutmaßlicher Fehler im geltenden Text (AGENTS.md, 4 Nr. 8a); bisher nirgends festgehalten.
14. Randtage nur einseitig belegt: § 11 (27. 9. 2013 fehlt), § 13 (1. 3. 2012 fehlt), § 55 (Abschluss am 29. 4. 1994 fehlt),
    §§ 1 Abs 2 und 16 (kein Beispiel am 24./25. 5. 2022 für `ausbildungstitelGestattet` und `ausweisAuszustellen`).

## Geprüft ohne Fund

Die Bedingungen von § 10, § 11 Abs 1 und 2, § 12 Abs 2a (alle sechs), Abs 2b, § 13, § 16 und § 1 Abs 2; die Zeiträume beider
Fassungen des § 54a, der Höchstbetrag und der Versuch; § 56 Abs 3 und 4; § 61a Abs 1 bis 3 mit ihren Randtagen; die
Monatsfrist des § 12 Abs 6 mit den Beispielen im Prüfblatt. Aus dem Prüfblatt nachgelesen: §§ 58 und 59 (reine
Gleichstellungen, keine Wirkung), § 57 (siehe Nr. 9), § 61d (siehe Nr. 13). Die Judikaturabfragen zu §§ 11, 12, 54a, 56, 61a
wurden nicht wiederholt.

## Erledigung

Jeder Fund wurde gegen Code und RIS-Text nachgesehen und übernommen.

1. `Zugang.berufsberechtigt` heißt jetzt `berechtigtNachP10` (Satz `ohne_eintragung_nicht_nach_p10`); Docstring, Befund und
   `frage_ohne_register` nennen §§ 17 und 21.
2. Eingetragen und eine Voraussetzung nicht sicher erfüllt: `offen` (§ 22 Abs 1), die Gegenlesart ist genannt, mit Beispiel.
   § 22a steht am Docstring als nicht berücksichtigt.
3. `Strafen.befund`: bei gerichtlicher Strafbarkeit und nicht sicher unerfülltem Tatbestand `gerichtlich`
   (`gerichtlich_geht_vor` verallgemeinert).
4. Nicht genannte Pflichten der Hebamme (auch § 6a) sind `offen` wegen § 6 Abs 1; nur § 3 bleibt `nichtErfasst`. Neuer Satz
   `nicht_genannt_nie_uebertretung`; `frage_anzeige` fragt nur noch nach der Nennung.
5. `heranziehen` gestrichen; die Tätigkeit ist eine Wertung.
6. und 7. Befund und Docstring eingeschränkt.
8. und 9. Kopf von `Uebergang.lean` und `frage_betten` berichtigt.
10. Als Entfaltung ausgewiesen; die Modultabelle nennt andere Sätze.
11. Mit dem Integrationscommit erledigt (Stand, Modultabelle, Importe).
12. Aufzählungspunkte getrennt.
13. Verweis in § 61d unter den Befunden festgehalten; keine Fehler-Seite, weil dazu ein Issue gehört.
14. Randtage ergänzt.
