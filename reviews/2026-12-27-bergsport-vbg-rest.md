# Review: Vorarlberger Bergführergesetz, Geltungsbereich, Ausflugsverkehr, Pflichten, Strafen, Schulbetrieb, Anerkennung, Verband, 27. 12. 2026

Unabhängige Gegenprüfung (keine Rechtsauskunft). Zuerst Gesetzestext und eigene Antworten, dann die Module. Die Antworten der Fragen stimmen im Ergebnis (zur Wahlanfechtung und zur Schulbezeichnung siehe 2.4 und 4.5). Die Grenztage (§ 11 Abs 4: 2./3. 3. 2026; § 21 Abs 4 Vortag/selber Tag; § 44 Abs 3 ein Monat; § 42 Abs 4 und 6; § 39 vierter Jahrestag) stimmen mit der eigenen Rechnung. Die Wortlaut-Zitate der neuen Modulköpfe und das Zitat aus VwGH Ra 2024/08/0138 sind wörtlich. Nichts neu gebaut.

**Funde: Klasse 1: 2, Klasse 2: 8, Klasse 3: 8, Klasse 4: 7.**

## Klasse 1: falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `VbgBergfG/Geltungsbereich.lean`, `Ausnahme.sonstigerRahmen`, `brauchtVersicherung`, `ohne_versicherungspflicht` | § 1 Abs 2 letzter Satz verlangt die Haftpflicht für „lit. e bis i“, also auch für lit g (befugte Höhlenführer). lit g steckt mit b, c, d in `sonstigerRahmen`, das keine Versicherung braucht: `ausgenommen ⟨2026,7,1⟩ (.sonstigerRahmen .ja) false = some .ja`, richtig wäre für den Höhlenführer `nein`. Der Docstring behauptet ausdrücklich, lit g brauche keine Versicherung. | Eigener Konstruktor `hoehlenfuehrer` mit `brauchtVersicherung = true`; Docstrings, „Nicht modelliert“ und ein Beispiel auf beiden Seiten anpassen. |
| 1.2 | `VbgBergfG/Ausflugsverkehr.lean`, `fuehrerDarf` | § 21 Abs 5 (Erneuerung alle zwei Jahre) wird nicht gelesen: `fuehrerDarf ⟨2026,7,2⟩ (.reglementiert true .nein) .ja (some ⟨2020,1,1⟩) = some .ja`, obwohl die Anzeige seit Jahren nicht erneuert ist. `anzeigeErneuernNoetig` steht unverbunden daneben. | Tag der letzten Anzeige als Eingabe führen und nach zwei Jahren `nein` (bzw. nach Abs 5 „wenn beabsichtigt“ begründet `offen`); Beispiel am zweiten Jahrestag und danach. |

## Klasse 2: Aussage falsch, überzogen oder Voraussetzung fehlt

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `VbgBergfG/Strafen.lean`, `genannt` (`.ausflugFuehrer`, `.ausflugWanderfuehrer`), `ausflug_ausweisen` | § 46 Abs 1 lit n nennt fünf Personen (auch Bergführer, Wanderführer) und drei Pflichten (§§ 21 Abs 7, 23 Abs 6, 34 Abs 3) ohne „bzw.“-Zuordnung. § 34 Abs 3 trifft auch die Lehrkräfte; ein Bergführer als Lehrkraft einer auswärtigen Schule, der sich nicht ausweist, fällt nach dem Wortlaut unter lit n. Das Modell sagt `some false`. | `.p34Abs3` für die Führerrollen (als Lehrkraft) `true` oder Rolle „Lehrkraft im Ausflugsverkehr“ ergänzen. |
| 2.2 | `VbgBergfG/Strafen.lean`, `genannt .ausflugFuehrer`, `.ausflugWanderfuehrer` | Für auswärtige Führer ist alles außer dem Ausweisen `false`, auch § 14 Abs 2 oder § 16 Abs 1. lit d bis f und h sagen „als Bergführer“ usw. und nehmen den Ausflugsverkehr nicht aus; ob §§ 13 bis 16 auswärtige Führer binden, sagt das Modell nirgends. Aus dem Schweigen wird „straflos“. | Für diese Pflichten `none`/offen, oder die Rollen streichen und auf `.fuehrer` verweisen; Annahme in „Lesarten“. |
| 2.3 | `VbgBergfG/Fuehrerpflichten.lean`, `trennen` | § 14 Abs 2 Satz 3: „jedoch nur trennen, wenn …“ ist eine notwendige Bedingung (AGENTS.md, „nur … wenn“). `trennen … .nein = some .ja` erlaubt das Trennen ohne weiteres, auch ohne Abbruchgrund und trotz § 13 Abs 3. | Gefahr `ja` ergibt `nein`, Gefahr `nein` ergibt `offen`; oder umbenennen in eine Funktion „Trennung nach Satz 3 nicht ausgeschlossen“. |
| 2.4 | `VbgBergfG/Verband.lean`, `wahlAufheben`; `Fragen.frage_wahlanfechtung` | § 42 Abs 6: Die Landesregierung „hat … auf Antrag … oder von Amts wegen … aufzuheben“. Ist die Wahl rechtswidrig mit möglichem Einfluss, ist sie auch ohne zulässigen Antrag aufzuheben; `… .ja .ja false 4 50 … = some .nein` auf die Frage „Ist die Wahl aufzuheben?“ ist falsch. Die Antwort sagt „kann … vorgehen“, der Text „hat“. `vonAmtsWegen` als Eingabe verdeckt die Amtspflicht. | Funktion als „Verpflichtet der Antrag zur Aufhebung?“ fassen (oder ohne Antrag die Amtspflicht ausgeben); in der Antwort „muss auch von Amts wegen aufheben“. |
| 2.5 | `VbgBergfG/SchulBetrieb.lean`, `leitungOrdnungsgemaess` | § 28 Abs 1 sieht den Stellvertreter gerade für die Verhinderung vor. Ist der Inhaber verhindert und leitet der bestellte, geeignete Stellvertreter, ergibt `false true .ja` `nein`. | Eingabe `verhindert`; bei Verhinderung genügt die Leitung durch den Stellvertreter. |
| 2.6 | `VbgBergfG/Ausflugsverkehr.lean`, „Lesarten“, `fuehrerDarf` | Der Kopf sagt, ob vor der Entscheidung des Verbandes gearbeitet werden dürfe, sei offen, „das Modell stellt nur auf den Bescheid ab“. Die Funktion kennt keinen Bescheid und antwortet am Tag nach der Anzeige `ja`. Ebenso fehlt § 21 Abs 4 Satz 5 und 6: ein durch Praxis ausgeglichener Unterschied oder eine bestandene Eignungsprüfung sind keine Eingabe. | Prüfungsstand als Eingabe (vor Ablauf des Monats ohne Ergebnis `offen`), Ausgleich und Eignungsprüfung als Eingaben, sonst den Satz im Kopf berichtigen und die Annahme zur Eingabe `wesentlicherUnterschied` nennen. |
| 2.7 | `VbgBergfG/Geltungsbereich.lean`, `Ausnahme.jugendorganisation`, `.verein` | lit e verlangt eine **gemeinnützige** Jugendorganisation und Führen **für ihre Mitglieder**, lit f **gemeinnützige** Vereine. Bei lit e sind beide Merkmale keine Eingabe, bei lit f fehlt die Gemeinnützigkeit: `.jugendorganisation .ja 0 0` ist ausgenommen, auch für Außenstehende. | Eingaben `gemeinnuetzig` und `mitglieder` ergänzen. |
| 2.8 | `VbgBergfG/Fuehrerpflichten.lean`, `schiunterricht` | § 13 Abs 4 erlaubt das Vermitteln nur „den zu führenden Personen“. Diese Voraussetzung fehlt; für beliebige Dritte kommt `some true`. | Eingabe `zuFuehrendePerson`; Wortlaut von Abs 4 in den Kopf. |

## Klasse 3: kleinere Ungenauigkeit

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `VbgBergfG/Fuehrerpflichten.lean`, `gilt .wanderfuehrer`; Befund „Wanderführer und Ausweis“ | Auswärtige Wanderführer müssen nach § 23 Abs 6 Satz 2 den Ausweis mitführen (§ 12 Abs 2 sinngemäß); `ausweisMitfuehren` ist für alle Wanderführer `false`, der Docstring sagt „nur“ § 13 Abs 1 und 5 sowie §§ 14 bis 16. | Auf inländische Wanderführer einschränken oder Ausflugsverkehr unterscheiden. |
| 3.2 | `VbgBergfG/Fuehrerpflichten.lean`, `abbruch .offen .ja` | Bei missachteten Anordnungen steht fest, dass abgebrochen werden darf (Befugnis oder Pflicht); Ergebnis `offen` verliert das (AGENTS.md, „feststehend schlägt offen“). | Eigener Ausgang „mindestens Befugnis“ oder eine `darfAbbrechen`-Sicht. |
| 3.3 | `VbgBergfG/Anerkennung.lean`, `anerkennungBesteht` | § 20 Abs 3 wendet bei Anwärtern § 11 Abs 1 bis 3 und 5 bis 7 an, nicht Abs 4. Die Funktion hat keinen Hinweis darauf und lässt auch eine Anwärter-Anerkennung nach vier Jahren erlöschen. | Im Docstring und in „Lesarten“ auf Führer und Wanderführer beschränken oder Beruf als Eingabe. |
| 3.4 | `VbgBergfG/Anerkennung.lean`, `weiteresMitglied` | „Darf die Person weiteres Mitglied sein?“ antwortet `ja`, ohne die fachliche Eignung (§ 8 Abs 1 Satz 3) und die Befangenheit (Satz 5) zu prüfen. | Docstring: „Erfüllt sie die Mindestzeit nach Abs 2?“ |
| 3.5 | `VbgBergfG/SchulBetrieb.lean`, `bezeichnungZulaessig` | `zulässig` mit `.ja` für jede bewilligte Schule und jede nicht hinweisende Bezeichnung; § 27 Abs 4 (Unterscheidbarkeit, keine Täuschung) ist nicht geprüft, etwa „Schule für Canyoning“ für eine reine Wanderschule. | Als „nach Abs 6 nicht vorbehalten“ benennen oder Abs 4 als Eingabe. |
| 3.6 | `VbgBergfG/Geltungsbereich.lean`, `Ausnahme.kletterwand` | lit k gilt nur für **künstliche** Kletterwände; das ist keine Eingabe (`false false true` ist auch für einen Fels ausgenommen). | Eingabe `kuenstlich` oder ausgewiesene Annahme im Docstring. |
| 3.7 | `VbgBergfG/Ausflugsverkehr.lean`, „Nicht modelliert“, `anzeigeErneuernNoetig` | § 21 Abs 9 (Europäischer Berufsausweis) und die Eignungsprüfung binnen eines Monats (Abs 4 Sätze 6 und 7) sind weder modelliert noch ausgewiesen. `anzeigeErneuernNoetig` antwortet wegen `meldungErneuernNoetig` erst ab 1. 3. 2020, der Kopf nennt für § 21 den 13. 5. 2016. | Ergänzen; Beginn angleichen oder nennen. |
| 3.8 | `VbgBergfG/Fuehrerpflichten.lean`, `persoenlicheAbhaengigkeit`; `Anerkennung.wahlrecht` | Beide geben ihre Eingabe zurück (Identität; AGENTS.md, „kein Modell“). Die Aussage des VwGH (Arbeitspflicht bejaht, Abhängigkeit nicht schon deshalb) steht in keinem Ergebnis. | Zum Beispiel Arbeitspflicht als eigenes Ergebnis neben der Abhängigkeit ausgeben; `wahlrecht` als ausgewiesene Zuordnung kennzeichnen. |

## Klasse 4: Prosa, Abdeckung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `VbgBergfG/Geltungsbereich.lean`, „Nicht modelliert“ | Die Übertretung zu § 1 Abs 3 (§ 46 Abs 1 lit b) stehe in `VbgBergfG.Strafen`; dort ist lit b nicht gerechnet. | Verweis streichen. |
| 4.2 | `VbgBergfG/SchulBetrieb.lean`, „Nicht modelliert“ und Titel | „Befähigung selbst (§§ 5 bis 11, 24) steht in `Anerkennung`“: dort sind §§ 5 bis 7, 9, 10 und 24 Abs 1 bis 4 nicht modelliert. § 30 Abs 1 stehe in `Fuehrerpflichten`: dort gibt es nichts für Schulen. Titel und `Schulen.lean` nennen § 30 Abs 2 als hier modelliert, es gibt keine Funktion. | Verweise berichtigen. |
| 4.3 | `VbgBergfG/Verband.lean`, Titel und „Nicht modelliert“ | Titel nennt § 36 Abs 2, keine Deklaration setzt ihn um. § 41 Abs 3 und § 42 Abs 3 fehlen in „Nicht modelliert“. `zweidrittel` hat keinen Tag, entgegen „Die Funktionen antworten vor dem Beginn … mit `none`“. | Ergänzen bzw. einschränken. |
| 4.4 | `VbgBergfG/Fuehrerpflichten.lean`, „Nicht modelliert“, `ablehnen` | § 13 Abs 1 Satz 1 und der Rest von Satz 2 (Teilnehmerzahl, weitere Führer) sowie § 14 Abs 1 und 3, § 15 Abs 1 sind nicht ausgewiesen. „offensichtlich“ fehlt beim Parameternamen `mangelhaftAusgeruestet`. | Ergänzen, umbenennen. |
| 4.5 | `Fragen/BergsportVorarlbergRest.lean`, `frage_schule_name`, `frage_canyoning_dienstnehmerin` | Erstens: Doppelfrage „eröffnen und so nennen“, der Satz prüft nur den Namen. Zweitens: „Touren für eine Vorarlberger Schule“ liest sich als Schule im Sinn von § 1 Abs 2 lit c, für die das Gesetz (und § 13 Abs 3) gar nicht gilt. | Nur nach dem Namen fragen oder § 27 Abs 1 mitbeweisen; „für ein Canyoning-Unternehmen“. |
| 4.6 | neue Module | Keine Zeile `-- Modultabelle:`, kein Eintrag in `AustrianLawLean.lean`, in `stand/` keine `dateien`-Einträge für die neuen Module (geprüft an drei). Vor dem Abschluss ist die Integration nach AGENTS.md 3d offen. | `integrieren.py --eintraege`, `module_erzeugen.py`, Gate. |
| 4.7 | Prüfblatt | Siehe unten: „ohne Wirkung“ bei § 2 und §§ 5 bis 7 trägt nicht. | § 2 Abs 1 lit a und c als nicht modelliert ausweisen (auch in `Befugnis`, `tatbestandFuehren`, Eingabe `berechtigt`). |

## Prüfblatt

Neu gelesen: § 2, §§ 5 bis 7, §§ 9 und 10 (alle als ohne Wirkung geführt).

* § 2 ist nicht bloß Definition: Abs 1 lit c begrenzt den Sportkletterlehrer (Bouldern, künstliche Wände, vollständig gebohrte Routen ohne alpinen Zustieg), lit a den Schiunterricht des Bergführers. Wer darüber hinaus führt, ist nicht „berechtigt“ (§ 46 Abs 1 lit a). Regelungsgehalt, also „nicht modelliert“.
* §§ 5 bis 7 Abs 2 enthalten eine Zulassungsvoraussetzung (Teilnahme an der Ausbildung nach § 9) und Bescheidpflicht, nicht nur Prüfungsgegenstände; ebenso § 9 Abs 3 (Zulassung zum Kurs). Wie oben „nicht modelliert“, nicht „ohne Wirkung“.
* § 10 Abs 4 (bei Teilanerkennung nur die fehlenden Gegenstände) hat eine eigene Rechtsfolge; `Anerkennung` weist § 10 nur als Ersatz durch Verordnung oder Bescheid aus.

Judikatur wiederholt (`ris_gate.py tools/ris.py judikatur --gericht Lvwg --suchworte "Bergführergesetz UND Vorarlberg" --entscheidungstexte`): 1 Treffer, LVwG-1-1062/2024-R22, wie angegeben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `Geltungsbereich.Ausnahme.hoehlenfuehrer` als eigener Fall mit Versicherungspflicht. |
| 1.2 | `Ausflugsverkehr.fuehrerDarf`: nach dem zweiten Jahrestag der letzten Anzeige `nein` (lit b, c). |
| 2.1, 2.2 | `Strafen.genannt` ist eine `Wertung`; nicht zugeordnete Pflichten im Ausflugsverkehr sind `offen`. |
| 2.3 | `trennen`: Gefahr `nein`, sonst `offen`. |
| 2.4 | `wahlAufzuheben` (Pflicht auch von Amts wegen) und `wahlantragWirksam` getrennt; Frage angepasst. |
| 2.5 | `leitungOrdnungsgemaess` hat die Eingabe `verhindert`. |
| 2.6 | Kopftext von `Ausflugsverkehr` berichtigt (unausgeglichener Unterschied, kein Bescheid verlangt, als Lesart). |
| 2.7 | lit e und f mit „gemeinnützig“, lit e mit Mitgliedern. |
| 2.8 | `schiunterricht` mit Eingabe `zuFuehrendePerson`. |
| 3.1 | Docstring: gilt für in Vorarlberg berechtigte Wanderführer; im Ausflugsverkehr § 23 Abs 6. |
| 3.2 | `darfAbbrechen` ergänzt: Missachtung genügt. |
| 3.3 | In `Anerkennung` genannt: nicht für Anwärter (§ 20 Abs 3). |
| 3.4 | `weiteresMitglied` mit Eingabe `geeignet`; Befangenheit genannt. |
| 3.5 | Umbenannt in `bezeichnungNichtVorbehalten`; § 27 Abs 4 genannt. |
| 3.6 | `kletterwand` mit Eingabe `kuenstlich`. |
| 3.7 | `anzeigeErneuernNoetig` ab 13. Mai 2016; § 21 Abs 4 Sätze 6, 7 und Abs 9 unter „Nicht modelliert“. |
| 3.8 | `wahlrecht` entfernt; `persoenlicheArbeitspflicht` ersetzt die Identität. |
| 4.1–4.5 | Verweise, „Nicht modelliert“, Parametername und Fragen berichtigt. |
| 4.6 | Integrationscommit (Modultabelle, Importe, Stand). |
| 4.7 | § 2 Abs 1 lit a und c in `Befugnis` unter „Nicht modelliert“; Prüfblatt angepasst. |
