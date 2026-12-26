# Review: Tiroler Mindestsicherung, sonstige Leistungen, Verfahren, Kostentragung (26. 12. 2026)

Gegenstand: `AustrianLawLean/TMSG/{Sonstige,Verfahren,Kostentragung}.lean` und
`AustrianLawLean/Fragen/TirMindestsicherungVerfahren.lean` gegen den Wortlaut des Mindestsicherungsgesetzes, Tiroler
(Gesetzesnummer 20000455). Inoffiziell, keine Rechtsauskunft.

Vorgehen: zuerst Gesetzestext, Fragen und Signaturen, dann die Rümpfe. Einschränkung: Die Ausgabe mit den Fragetexten
enthielt auch die Antworten; die eigenen Antworten sind deshalb bei den Fragen nicht unbeeinflusst. Die Grenztage wurden
unabhängig nachgerechnet und stimmen alle mit dem Modell überein: § 30 Abs 1 (30. 11. 2026 → 1. 3. 2027; 24. 9. 2026 →
28. 12. 2026), § 32 (10. 12. 2026 → 28. 12. nach § 33 AVG, 24. 12. nach Art 5 EuFrÜb), § 21 Abs 9 (23. 12. 2026 → 4. 1. 2027;
25. 3. 2027 → 5. 4. 2027), § 21 Abs 11 (1. 3. 2027 → 1. 5. 2027). Die Fragen-Datei und ihre Importe bauen mit `--wfail`,
`tools/zitate.py` und `tools/hinweise.py` melden keine Fehler.

## Klasse 1: verdrehte Ungleichungen, Rundung

Kein Fund.

## Klasse 2: sachliche Widersprüche

**2.1 Befund und Docstring sagen das Gegenteil des Satzes.** `Kostentragung.lean`, `saeumnis_ostern` (Zeile 268) und
`## Befunde` (Zeile 66). Behauptet: Fällig am 2. April 2026, rechtzeitig noch am 13. April. Bewiesen:
`saeumnisfreiBis ⟨2026, 4, 2⟩ = none`, weil `p21gilt` erst ab 1. Juli 2026 gilt. Der Satzname steht auch in der Modultabelle.
Vorschlag: Ostern 2027 (25. 3. → 5. 4. 2027, schon im Satz) als Befund und Docstring nehmen, den Fall 2026 als
Geltungsgrenze benennen.

**2.2 Gemeinde des Aufenthalts.** `Verfahren.einbringungstag`, `frage_gemeinde`. § 29 Abs 2: Gemeinde des Hauptwohnsitzes,
»oder mangels eines solchen« die des Aufenthalts. Die Antwort sagt unbedingt „Ja“, die Frage nennt nur „bei der Gemeinde“,
und die Funktion nimmt jede Gemeinde. Gegenbeispiel: Hauptwohnsitz in A, Antrag bei der Aufenthaltsgemeinde B; § 29 Abs 2
erfasst das nicht. Vorschlag: Eingabe „zuständige Gemeindestelle“ (aus Hauptwohnsitz und Aufenthalt), sonst `none`; Frage
und Antwort um die Bedingung ergänzen.

**2.3 Begräbnis: „Offen“ statt „Nein“.** `frage_begraebnis`. Gefragt ist, ob das ganze Begräbnis gezahlt wird, obwohl
2 000 Euro Nachlass da sind. Nach beiden Lesarten wird weniger als die Rechnung gezahlt (§ 8 Abs 1: soweit nicht aus dem
Vermögen gedeckt, höchstens ein einfaches Begräbnis). Offen ist nur der Betrag. Vorschlag: „Nein. Wie viel, ist offen …“.

**2.4 „Muss die Behörde noch im Februar entscheiden? Nein.“** `frage_entscheidung`. § 30 Abs 1 verlangt die Entscheidung
»ohne unnötigen Aufschub, längstens jedoch binnen drei Monaten«. Die Behörde kann schon im Februar (oder früher)
entscheiden müssen. Vorschlag: Frage als „Wann läuft die Höchstfrist ab?“ fassen und den ersten Halbsatz in der Antwort
nennen.

**2.5 Fremde nach § 3 Abs 3: Ruhen und Erlöschen.** `Verfahren.verwaltungsweg`, `.grundleistungFremde33` (Zeile 163). § 27
Abs 2 lit a nimmt nur »die Gewährung, Kürzung und Einstellung« aus. Die Feststellung des Ruhens und Erlöschens (Abs 1 lit a)
bleibt auch für diese Fremden im Verwaltungsweg. Der Konstruktor heißt „Grundleistungen für Fremde“, und `.grundleistung`
umfasst laut Docstring Ruhen und Erlöschen; die Antwort ist dafür `some false`. Vorschlag: Konstruktor ausdrücklich auf
Gewährung, Kürzung, Einstellung begrenzen und Ruhen/Erlöschen getrennt führen.

**2.6 § 33 Satz 3 übersehen.** `Verfahren.beizubringen` und `## Nicht modelliert` („§ 33 … keine eigene Rechtsfolge im
Gesetz“). § 33: »Nachweise und Unterlagen, die über standardisierte Abfragemöglichkeiten erhoben werden können, sind davon
ausgenommen.« Gegenbeispiel: `beizubringen s false false false = some true`, auch wenn der Nachweis abfragbar ist. Satz 4
erstreckt § 29a Abs 2 außerdem auf amtswegige Verfahren. Vorschlag: Eingabe `abfragbar`; `## Nicht modelliert` berichtigen.
Offen bleibt, wie sich die Ausnahme zum ausdrücklichen Auftrag nach § 29a Abs 2 Satz 2 verhält (dann `offen`).

**2.7 Bescheidpflicht ohne Verwaltungsweg.** `Verfahren.bescheidAntrag` und `bescheid_ohne_begehren_gdw`. § 30 Abs 2 beginnt
mit »Ist über die Gewährung … im Verwaltungsweg zu entscheiden«. Die Funktion hat diese Voraussetzung nicht. Gegenbeispiel:
abgelehnte Hilfe zur Arbeit (privatrechtlich, § 27 Abs 2) ergibt `zuErlassen`. Vorschlag: Parameter `a : Angelegenheit` oder
`verwaltungsweg : Bool`, sonst `none`.

## Klasse 3: zu weit oder nicht vollständig

**3.1** `Kostentragung.gemeindebeitrag`: zieht nur die Vereinbarungskosten ab. Die Kosten der Hilfe nach § 14a trägt nach
§ 21 Abs 12 das Land; die Kosten für Asylberechtigte haben in Abs 6 eine eigene 35-v.H.-Regel. Werden sie in `landeskosten`
eingegeben, verlangt das Modell einen zu hohen oder doppelten Beitrag. Ob sie zur Basis des Abs 5 gehören, sagt Abs 5 nicht.
Vorschlag: als Annahme an der Funktion und im Kopf nennen (Eingabe ohne diese Kosten, Lesart).

**3.2** `Sonstige.kurskosten .integration = some 0`: Ob ein vorgeschriebener Deutschkurs zugleich eine Ausbildungs- oder
Qualifizierungsmaßnahme nach § 11 Abs 1 lit b ist, ist eine Lesart. Sie ist fest verdrahtet, und kein Satz zeigt den
Unterschied. Vorschlag: `none` oder `Spanne`, oder Lesart benennen mit Gegenbeispiel-Satz.

**3.3** `Verfahren.anzeigeEnde`: Die Gegenlesart „ab Kenntnis“ steht im Kopf, aber es gibt weder Parameter noch Satz, der
den Unterschied zeigt (AGENTS.md, offene Lesarten). Vorschlag: Parameter für den Fristbeginn oder ein Beispiel mit beiden
Daten.

**3.4** `Kostentragung.mussGeloeschtSein`, `nochBenoetigt`: Für lit a bis h gilt die Ausnahme nur, soweit die Daten »in
anhängigen Verfahren« benötigt werden; für lit i gelten andere Zwecke (Abrechnung, Vertrag, Kostensätze). Der weite
Parametername erlaubt ein `nein` für jeden Bedarf. Vorschlag: Parameter nach dem Text benennen oder lit a–h und lit i
trennen.

**3.5** `Sonstige.uebergang`: § 24 Abs 1 gilt, »sofern sich aus § 42 nichts anderes ergibt«. Der Vorbehalt fehlt, auch unter
`## Nicht modelliert`. Vorschlag: Eingabe oder ausgewiesene Annahme.

**3.6** `uebergang_ab_einlangen` und `einbringungstag_gemeinde` entfalten nur die Definition (`rfl` bzw. `simp`), stehen aber
als Schlüsselsätze in `## Befunde` und Modultabelle. „Für den ganzen Bezug“ hängt an der Eingabe `aufwendungen`, nicht am
Satz. Vorschlag: im Docstring als ausgewiesen kennzeichnen und aus der Tabelle nehmen.

**3.7** `terminverlust_nie_frueher`: Name „nie“, bewiesen sind zwölf Daten (jeweils der 28.). Vorschlag:
`terminverlust_spaeter_beispiele` oder ein Allsatz.

**3.8** `Verfahren.bescheidAnpassung` / Gesetzestext: § 30 Abs 4 verweist auf eine Anpassungsverordnung »nach § 9 Abs 2«.
§ 9 galt bis 30. Juni 2026 (`LTI40053841`) und ist in der Fassung ab 1. Juli 2026 aufgehoben; § 11 wurde auf § 5a Abs 2
umgestellt, § 30 nicht. Mutmaßlicher Verweisfehler (AGENTS.md 8a): vor einem Eintrag unter `site/fehler/` die
Übergangsbestimmungen prüfen; im Modul jedenfalls nennen.

## Klasse 4: kleinere Unschärfen

* Kopf von `Sonstige` und `Kostentragung`: „Jede Funktion hat einen `stichtag`“ stimmt nicht für `anrechenbareForderung` und
  `loeschungSpaetestens`.
* `rueckstandsausweis`: Der Antrag muss nach § 21 Abs 8 schriftlich sein; die Eingabe unterscheidet das nicht.
* `widerrufPflicht`: Abs 7 betrifft nur Mitglieder nach Abs 3 lit c bis g; auch für lit a und b ergäbe sich `ja`.
* `beschlussfaehig` nimmt mehr als 15 Anwesende an; `abstimmung s 0 0 true` ergibt `angenommen`. Vorschlag: `unmoeglich`
  auch für Vorsitz-Ja ohne Ja-Stimme.
* Kopf `Kostentragung`: „ist unstreitig angenommen“ zum Vorsitzenden unverständlich formuliert.
* `ueberfuehrung` berücksichtigt keine Deckung durch Nachlass oder Dritte (§ 1 Abs 4); nicht als Annahme genannt.
* `vorausleistung`: § 17 Abs 2 Satz 2 (unmittelbar erforderliche Bedarfsdeckung) fehlt und steht nicht unter
  `## Nicht modelliert`.
* § 47 Abs 2 (Versuch strafbar) ist zitiert, aber weder modelliert noch als nicht modelliert genannt.
* `frage_selbstantrag`: „nicht bei meinen Eltern“ ist nicht dasselbe wie nicht im Haushalt mit einem Erziehungsberechtigten.
* `frage_lohnzuschuss`: Die Voraussetzungen des § 11 Abs 2 fehlen in der Antwort.
* `Verfahren`, `## Nicht modelliert`: „§ 27 Abs 5 … ist modelliert“ steht am falschen Ort.
* Rechtsprechung: Zu § 31 gibt es einen Rechtssatz des LVwG Tirol (LVwG-2026/23/0385-6, 17. 2. 2026, zur aufschiebenden
  Wirkung bei Einstellung); er ist nicht genannt. Er widerspricht `vorlaeufigZuErbringen` nicht. Ra 2021/10/0170 ergeht zu
  § 20 Abs 1 und gibt die Anzeigepflicht nur wieder; so sollte es im Kopf stehen.

## Prüfblatt

Neu gelesen: §§ 1, 33, 48 (dort „no effect“).
* § 33: falsch eingestuft, siehe 2.6.
* § 48: Abgabenfreiheit (Abs 1) und amtswegiges Tragen der Dolmetschkosten (Abs 2) sind Rechtsfolgen; „no effect“ trägt
  nicht, richtig wäre „nicht modelliert“ mit Grund.
* § 1: nicht nur Programm; Abs 3 (Antrag oder von Amts wegen), Abs 4 (Subsidiarität) und Abs 9 (Pfändungsverbot) haben
  Rechtsfolgen.

Wiederholte Abfragen: `MSG Tir §32` und `§10` beim VwGH (je 1 Treffer, wie angegeben), `§31` beim LVwG (ein Rechtssatz, siehe
oben). Die Angabe zur Fassung des § 17 bis 31. März 2025 ist am RIS-Text bestätigt (`LTI40030319`).

## Offen vor dem Push

Die drei neuen Module und die Fragen-Datei fehlen noch in `AustrianLawLean.lean` und `site/module.md`
(`tools/module_erzeugen.py --pruefen` schlägt fehl), und `stand/` nennt sie nicht.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Befund, Docstring und `saeumnis_ostern` auf Ostern 2027; 2026 als Geltungsgrenze genannt. |
| 2.2 | `TMSG.Verfahren.zustaendigeGemeinde` ergänzt, `einbringungstag` und Frage auf die zuständige Gemeinde bezogen. |
| 2.3 | Antwort in `frage_begraebnis` mit ‚Nein, nicht das ganze‘ und offenem Betrag. |
| 2.4 | `frage_entscheidung` fragt nach der Höchstfrist und nennt ‚ohne unnötigen Aufschub‘. |
| 2.5 | `grundleistungFremde33` auf Gewährung, Kürzung, Einstellung beschränkt (Docstring). |
| 2.6 | `beizubringen` mit `abfragbar` (§ 33 Satz 3), dreiwertig; Zitat im Kopf. |
| 2.7 | `bescheidAntrag` mit `imVerwaltungsweg`, sonst `none`. |
| 3.1 | Annahme zu `gemeindebeitrag` im Kopf (ohne § 21 Abs 6 und 12). |
| 3.2 | `kurskosten` und `fahrtkosten` geben für ungeregelte Arten `none`; Satz `kurs_integration_nicht_geregelt`. |
| 3.3 | Fristbeginn als Eingabe beschrieben, Satz `anzeige_fristbeginn`. |
| 3.4 | Eingabe `ausnahme` mit den Ausnahmen je litera im Docstring. |
| 3.5 | `uebergang` mit `anderesAusParagraph42`. |
| 3.6 | Beide Sätze als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| 3.7 | Umbenannt in `terminverlust_spaeter_2027`, Docstring begrenzt. |
| 3.8 | `bescheidAnpassung` ab 1. Juli 2026 `none`, Verweis unter ‚Nicht modelliert‘ genannt. Eine Fehlerseite verlangt ein Issue und ist nicht angelegt. |
| Klasse 4 | Köpfe, `widerrufPflicht` (lit c bis g), Beirat (unmögliche Eingaben), ‚Nicht modelliert‘, Fragetexte, Rechtsprechungshinweise berichtigt. `rueckstandsausweis`: Schriftlichkeit im Docstring als Bedeutung der Eingabe. |
