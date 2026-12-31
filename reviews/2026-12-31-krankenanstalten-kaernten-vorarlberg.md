# Review: Krankenanstaltengesetze Kärnten und Vorarlberg

Geprüft gegen K-KAO § 57 und Spitalgesetz § 85, 88–90 (Textfassung 31. 12. 2026). Lean wurde nicht gebaut; die Fälle sind aus den Definitionen nachgerechnet. Keine Rechtsauskunft.
KKAO = `AustrianLawLean/KKAO/Aufenthaltskostenbeitrag.lean`, Vlbg = `AustrianLawLean/VlbgSpitalG/Kostenbeitrag.lean`, Fragen = `AustrianLawLean/Fragen/Krankenanstaltengesetze.lean`.

| Nr | Datei, Deklaration | Text (Paragraph) | Modell | Klasse |
|---|---|---|---|---|
| 1 | Vlbg `kostenbeitrag`, Zweig `.offen` | § 85 Abs 5: Minderjährige und Ausgenommene zahlen nichts, gleich ob Härte vorliegt. | Mit `voll = some 782`, `verringert = none`, `haerte = .offen`, Minderjährige(r): `a = .cent 0`, `b = .keinBetragErfasst`, Ergebnis `.offen`. Ebenso bei Ausgenommenen, Nichtpflichtigen und ausgeschöpften 28 Tagen. Feststehendes schlägt hier nicht offen. | 1 |
| 2 | KKAO Kopf („Die Beträge sind Eingaben“, „Geltungsbeginn“), `beitragAbs4`, `beitragAbs5` | § 57 idF seit 1. 1. 2017; Abs 7 (unter 18) trat erst dann in Kraft. | Abs 4 und 5 haben feste Sätze, weder `satz`- noch Datumseingabe. Der Aufrufer kann entgegen dem Kopf kein `none` eingeben; für frühere Jahre wird gerechnet, samt Befreiung Minderjähriger. | 2 |
| 3 | KKAO `kaernten_hoechstdauer_je_beitrag`, Befund 3 | Abs 1 und Abs 5 haben je eine eigene Grenze von 28 Tagen. | `Tatsachen` hat nur ein `vorher` für beide; der Satz setzt es auf 28 und zeigt keine getrennte Zählung. Fall: früher 28 Tage nur Abs 5 (Selbstbehalt), jetzt volle Deckung: mit `vorher = 28` entfällt auch Abs 1. Zwei Felder oder Name und Befund zurücknehmen. | 2 |
| 4 | Vlbg Kopf zu Abs 6, `Tatsachen.vorher` | Abs 6: „Der Kostenbeitrag und die anderen Beiträge“ höchstens 28 Kalendertage je Patient. | Kopf: je Beitrag gezählt komme dasselbe heraus, weil alle drei an denselben Tagen anfallen. Das stimmt nicht: nach 28 Tagen Sonderklasse (nur Abs 3) und dann allgemeiner Klasse unterscheiden sich gemeinsame und getrennte Zählung beim Kostenbeitrag. Die Lesart benennen. | 2 |
| 5 | Vlbg `vlbg_haerte_offen_nur_bei_gleichem_betrag`, Docstring, Befund 1 | Abs 1 (zwei Sätze). | Bewiesen ist nur: gleiche Sätze, dann `.offen` = `.nein`. Ein „nur dann“ wird nicht bewiesen und gilt so auch nicht (Minderjährige: Betrag 0 trotz verschiedener Sätze). Der Docstring „Offen ist die Härte nur bei gleichem Betrag“ ist sinnverkehrt. | 2 |
| 6 | Vlbg `kostenbeitrag`, Zweig `.ja` | Abs 1 Satz 2: Die Landesregierung *kann* durch Verordnung den verringerten Betrag vorsehen. | Härte `ja` genügt für 5,42; ob eine Verordnung besteht, ist keine Eingabe und keine ausgewiesene Annahme (nur indirekt über `verringert`; mit `none` kommt `keinBetragErfasst` statt des vollen Satzes). | 2 |
| 7 | Fragen `frage_kaernten_tagesbeitrag` | § 57 Abs 1, 2, 3, 4, 5, 7. | „Ja“ ohne Vorbehalt: nur allgemeine Gebührenklasse, nicht unter 18, keine Ausnahme nach Abs 2. 1,45 und 0,73 Euro fehlen. 3,63 ist nur der Ausgangsbetrag; dass der heutige nach Abs 3 angepasst ist, steht nicht da. | 2 |
| 8 | Fragen `frage_kaernten_geburt_frei` | Abs 2: Mutterschaft, Krankheitsfall im Zusammenhang damit, Folge der Niederkunft. | Die Antwort nennt zusätzlich „Schwangerschaft“, was nicht im Text steht. Sie sagt „keinen der drei Beiträge“, der Satz beweist nur Abs 1 und Abs 5, nicht `beitragAbs4`. | 2 |
| 9 | Fragen `frage_vorarlberg_kostenbeitrag` | § 85 Abs 1, 5, 7. | „Ja: 7,82 Euro je Pflegetag“ nennt den Ausgangsbetrag als geltenden (Abs 7 passt jährlich an). Die Ausnahmen des Abs 5 (auch unter 18) fehlen. | 2 |
| 10 | Fragen `frage_vorarlberg_sonderklasse` | § 85 Abs 3; § 86 Abs 1 (Ärztehonorar der Sonderklasse). | „In der Sonderklasse zahlt man nur den Beitrag von 73 Cent“ liest sich als ganze Rechnung. Gemeint ist nur: von den Beiträgen des § 85. | 2 |
| 11 | KKAO `pflichtAbs5`, Befund 2 | Abs 5: „zusätzlich zum Aufenthaltskostenbeitrag nach Abs. 1 und zum Beitrag nach Abs. 4“. | 0,73 auch bei Selbstbehalt. Gut vertretbar (Abs 5 nennt keine Deckung), aber auch so lesbar, dass er zu Abs 1 hinzutritt. Nicht als Lesart mit Gegenlesart ausgewiesen. | 2 |
| 12 | KKAO `kaernten_selbstbehalt_nur_fuenf` | Abs 4 folgt Abs 1. | Name und Docstring sagen „nur“, `beitragAbs4 t = .cent 0` fehlt im Satz. | 3 |
| 13 | KKAO Befund 1 | Abs 2, 4, 5. | Die Überschrift („nimmt nur ... mit, den Beitrag nach Abs 4 folgt dem ...“) ist grammatisch kaputt und widerspricht dem Folgesatz „keinen der drei“. | 3 |
| 14 | KKAO Kopf zu Abs 5 | Text: „von 2 0,73 pro Verpflegstag“, ohne „Euro“. | Vermutung „Fußnotenzeichen“; näher liegt ein beschädigtes Eurozeichen. Sagen, dass die Währung im Text fehlt und Euro angenommen wird. | 3 |
| 15 | KKAO Beispiel zu `aufenthaltskostenbeitragAm` (2017), Zeile „Modultabelle“ | Abs 3: der Betrag wird jährlich angepasst. | Rechnet für den 1. 1. 2017 mit dem Ausgangsbetrag 3,63; das ist nicht der Betrag 2017. Als Rechenbeispiel kennzeichnen. | 3 |

Sonst stimmen mit dem Text überein: Personenkreise in Abs 1 (K-KAO) und Abs 4 (Vorarlberg), Ausnahmen, Grenze 28, Beträge als Ausgangsbeträge, die geprüften wörtlichen Zitate, Beginn jeder Antwort mit Ja oder Nein.

## Eigene Antworten aus Schritt 1 (kurz)
- K-KAO: 3,63 (angepasst) nur sozialversichert, allgemeine Klasse, volle Deckung; 1,45 an denselben Tagen; 0,73 allgemeine Klasse (sozialversichert) und Sonderklasse, Selbstbehalt nicht genannt.
- Befreit: unter 18 (Abs 7) und Abs 2, auch für die Sonderklasse. 28 Tage je Kalenderjahr in Abs 1 und Abs 5 je eigens; Aufnahme- und Entlassungstag zählen; Überstellungstag nur bei der übernehmenden Anstalt.
- Vorarlberg: 7,82 (angepasst; 5,42 nur mit Verordnung), 1,45 und 0,73 für Sozialversicherte der allgemeinen Klasse mit Gebührenersatz (auch teilweisem); Sonderklasse nur 0,73.
- Vorarlberg befreit: Abs 5 lit a bis f; 28 Tage nach dem Wortlaut eher gemeinsam; keine ausdrückliche Regel zum Aufnahme- und Entlassungstag.
- Überraschende Fälle: Selbstbehalt in Kärnten (nur 0,73, wenn überhaupt); Entlassung vor dem geplanten Eingriff (Vorarlberg frei); Ausländer nach § 65 K-KAO bzw. § 87 Vlbg zahlen allenfalls die tatsächlichen Kosten; Aufenthalt über den Jahreswechsel zählt je Jahr neu.

Ergebnis: 15 Befunde (1 / 10 / 4).
