# Review (vor dem PR): WWFSG Mietzins, Darlehenskündigung und Darlehensverkauf (§§ 13, 14, 62 bis 66, 70)

## Was geprüft wurde

* `AustrianLawLean/WWFSG/Mietzins.lean`, `WWFSG/Darlehenskuendigung.lean`, `WWFSG/Veraeusserung.lean`, `Fragen/WWFSGMietzins.lean`,
  auch die Korrekturen nach `reviews/2026-12-25-wwfsg-mietzins-darlehen.md`.
* Zuerst wurden Normtext, Fragen und Signaturen gelesen, danach die Modelle.
* Von den als ohne Wirkung eingestuften Paragraphen wurden §§ 12, 16 und 32 nachgelesen (ohne eigenen Fund), dazu §§ 29, 68, 77, 79.
* § 64 zusätzlich in der Fassung vom 1. 6. 2014 (`LWI40001241`).
* Rechtsprechung: Norm `WWFSG §64` (Justiz, fünf Rechtssätze) und `WWFSG §13` (Justiz, kein Treffer) erneut abgefragt.
* Nicht geprüft: Build und Gate; Übergangsbestimmungen der Novellen im Landesgesetzblatt; die heutigen wertgesicherten Beträge.

## Funde

Klasse 1: falsches Ergebnis. Klasse 2: fehlende Voraussetzung oder überzogene Aussage. Klasse 3 und 4: kleiner.

| Nr | Klasse | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Mietzins.lean`, `passt`, `hoechstmietzinsZulaessig`; `Fragen`, `neubau_360_euro`, `befristet_voll` | Die 4,97 Euro je m² sind nach § 63 Abs 1 ein Betrag „von insgesamt“, den Abs 4 Satz 1 „im Verhältnis des Nutzwertes“ auf die Wohnungen aufteilt. Das Modell rechnet 4,97 mal Fläche der einzelnen Wohnung. Beispiel: zwei Wohnungen zu je 70 m², Nutzwerte 80 und 60; insgesamt 695,80 Euro, auf die erste entfallen 397,60 Euro. 360 Euro sind dort zulässig, Modell und Frage sagen „Nein“. Die Annahme ist nirgends genannt, `anteil` ist nicht angeschlossen. Über § 63a Abs 2 gilt dasselbe für Heime. | Gesamtfläche, Nutzwert und Nutzwertsumme als Eingaben (Obergrenze mal Gesamtfläche mal Nutzwert durch Summe), mit diesem Beispiel. Mindestens: Annahme „Nutzwert im Verhältnis der Fläche“ im Kopf, im Docstring und im Text beider Fragen. |
| 2 | 1 | `Mietzins.lean`, `evbSanierungZulaessig`; `Fragen`, `evb_ohne_vereinbarung` | § 64 Abs 2 letzter Satz: „Für Miet- bzw. Nutzungsverträge, die dem WGG unterliegen, gelten die Entgeltbestimmungen dieses Bundesgesetzes.“ (auch schon 2014). Diese Ausnahme wird weder gefragt noch zitiert: Für einen Genossenschaftsvertrag liefert das Modell trotzdem die Grenze 0,50 Euro und ohne Vereinbarung `false`. Dagegen sagt RS0128965, die förderungsrechtlichen Bestimmungen gingen bei Sanierung größeren Umfangs „den Entgeltsbestimmungen des WGG vor“; das Modul nennt nur, dass der Rechtssatz „das Verhältnis“ zum WGG betrifft. | Eingabe `wggVertrag`; dann `none` bzw. offen. Satz zitieren, Eintrag unter `## Spannungen` (Satz 6 gegen RS0128965). Frage um „kein Vertrag nach dem Wohnungsgemeinnützigkeitsgesetz“ ergänzen. |
| 3 | 2 | `Darlehenskuendigung.lean`, `Ausnahme.abwesend`, `ausnahmeWirkt` | lit a verlangt Abwesenheit „wegen Krankheit, zu Erholungs-, Kur- oder Unterrichtszwecken oder aus zwingenden beruflichen Gründen“. Gefragt wird nur `voruebergehend`. Wer etwa wegen Haft vorübergehend fehlt, erhält mit `.ja` „kein Grund“. | Zweite Eingabe `ausGenanntemGrund : Wertung`, mit `und` verknüpft; Beispiel auf beiden Seiten. |
| 4 | 2 | `Darlehenskuendigung.lean`, `Grund1.zahlung` (Korrektur zu Fund 6) | `bezahlt = true` ergibt immer `.nein`. Wer erst nach Ablauf der angemessenen Frist zahlt, ist ihr aber nicht „trotz Gewährung“ nachgekommen; der Grund war eingetreten (Abs 4 verzinst ab dem Eintritt). | Feld als `bezahltBisFristende` fassen und im Docstring sagen; eine spätere Zahlung höchstens `.offen`. |
| 5 | 2 | `Mietzins.lean`, `hoechstmietzinsZulaessig` | `ja` heißt laut Docstring „zulässig“. Geprüft wird nur die Obergrenze; nach § 62 Abs 1 setzt sich der Hauptmietzins aus den erforderlichen Kosten zusammen (unter „Nicht modelliert“), er kann also niedriger begrenzt sein. | Docstring: „Liegt der Betrag nicht über der Obergrenze des § 63?“; diesen Vorbehalt im Kopf nennen. |
| 6 | 2 | `Fragen`, `neubau_360_euro`, `befristet_voll` | Die zweite Antwort nennt „höchstens 260,92 Euro“ ohne die Annahme eines seit Juni 2018 unveränderten Index. Nach § 63 Abs 3 gelten ab jedem 1. Jänner veränderte Beträge; der Wert ist nicht die heutige Grenze. Der Kopf nennt nirgends, dass 4,97 und 0,74 Euro Ausgangsbeträge (Stand Juni 2018) und nicht die heutigen sind. | In beiden Fragen: „gerechnet mit den Beträgen aus dem Gesetz; die heutigen sind wertgesichert und höher“, ohne eine ungeprüfte Zahl. Im Kopf ebenso. |
| 7 | 3 | `Fragen`, `stadt_wien_2026`; `Darlehenskuendigung.lean`, „Geltungsbeginn“ | § 13 regelt, was „im Darlehensvertrag“ vorzusehen ist. Ein vor 2025 geschlossener Vertrag kann die Ausnahme nicht enthalten; die Antwort „Nein“ spricht nur vom Gesetzestext. Die Frage „Muss das Land … kündigen dürfen“ ist zudem schwer verständlich. | Frage: „Muss ein Darlehensvertrag nach heutigem Gesetz das als Kündigungsgrund vorsehen?“; Zusatz: Was in einem älteren Vertrag steht, kann abweichen. |
| 8 | 3 | `Darlehenskuendigung.lean`, `zweiteWohnung`, `Ausnahme.gemeinnuetzig` | Die Docstrings verkürzen Bedingungen: `unbeachtlich` gilt nur für ungeförderte oder gefördert sanierte Wohnungen; lit c verlangt Sitz im Inland und ausschließliche, unmittelbare Zweckverfolgung nach Satzung und tatsächlicher Geschäftsführung. | Bedingungen in die Docstrings aufnehmen. |
| 9 | 4 | `Fragen`, `zwangsversteigerung_gefaehrdet` | Die Frage spricht von „Interessen“, das Gesetz und die Eingabe meinen „schutzwürdige Interessen“. | „schutzwürdige Interessen der Bewohner“. |
| 10 | 4 | `Mietzins.lean`, `Lage.baugruppenZuschlag` | Die Erledigung zu Fund 24 sagt, „Förderstelle“ sei gestrichen; der Docstring lautet weiter „Zuschlag der Förderstelle“. | Wort streichen. |
| 11 | 4 | `Mietzins.lean`, `befristung_bleibt`; `Veraeusserung.lean`, `miete_ohne_satz` | Beide Sätze entfalten nur eine Definition (`rfl`), sind nicht als solche ausgewiesen und stehen unter „Befunde“. | Im Docstring „ausgewiesen“ ergänzen. |

## Ohne Fund

Die übrigen Korrekturen aus dem ersten Review (Befristung in den drei Erhaltungsbeträgen, erklärter Betrag fest und wertgesichert,
Zuschlag bei alter Zusicherung offen, `none` außerhalb von Förderungsdauer und Deckungsmiete, Heime, `tatbestand` der Z 3, drei
Lesarten zu § 70, `fristVersaeumt`), Fristenden an freien Tagen (offen), die 45 Tage zur Unterbrechung 2020, der Wortlaut der
angeführten Rechtssätze RS0119201 und RS0131182, die Prozentsätze des § 70 Abs 2 und `nie_nein`.

## Erledigung

| Nr | Was getan |
|---|---|
| 1 | Behoben. `Lage` hat `gesamtflaeche`, `nutzwert`, `nutzwertSumme` (statt `flaeche`); `passt` teilt nach § 63 Abs 4 auf, Beispiel mit 80 zu 60. Fragen nennen die Annahme. Bei Heimen ist die Aufteilung als nicht gerechnet ausgewiesen. |
| 2 | Behoben. `evbSanierungZulaessig` fragt `wggVertrag` und gibt dann `none`; Satz zitiert, Eintrag unter `## Spannungen` (gegen RS0128965); Frage eingeschränkt. |
| 3 | Behoben. `Ausnahme.abwesend` verlangt zusätzlich `ausGenanntemGrund`, Beispiel auf beiden Seiten. |
| 4 | Behoben. Neuer Typ `Zahlung` (`bisFristende`, `verspaetet`, `nicht`); verspätete Zahlung höchstens offen (Lesart). |
| 5 | Behoben. Docstring und Kopf: nur Obergrenze des § 63, Kostenbindung des § 62 Abs 1 nicht geprüft. |
| 6 | Behoben. Kopf und beide Fragen: Ausgangsbeträge aus dem Gesetz, die heutigen sind wertgesichert; keine ungeprüfte Zahl. |
| 7 | Behoben. Frage auf den Darlehensvertrag nach heutigem Gesetz umgestellt, mit Hinweis auf ältere Verträge. |
| 8 | Behoben. Docstrings von `zweiteWohnung` und `Ausnahme.gemeinnuetzig` ergänzt. |
| 9 | Behoben: „schutzwürdige Interessen“. |
| 10 | Behoben: „der Förderstelle“ gestrichen. |
| 11 | Behoben: beide Sätze als „ausgewiesen“ gekennzeichnet. |

Keine Rechtsauskunft. Siehe README.
