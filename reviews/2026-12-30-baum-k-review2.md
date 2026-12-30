# Review PR #1578, Thema K „Selbstständig“ (zweite, unabhängige Lesung)

Stand: 30. Dezember 2026, Commit `d5008a90b`. Nur gelesen. Inoffiziell, keine Rechtsauskunft.

## Zahl je Klasse

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 3 |
| K2 (zu weit, Widerspruch) | 5 |
| K3 (fehlende Prüfung oder Frist) | 10 |
| K4 (Text) | 4 |

**Vor dem Merge beheben:** K1-1 bis K1-3 und K2-1 bis K2-4. Empfohlen: K2-5 und K3-1 (laufende Sechsmonatsfrist).

## Befunde

### K1

**K1-1. Kleinunternehmer Bild 4: „Keine der Sonderregeln“, obwohl eine greift.** `site/dot/klein-bezug.dot:8` und `:11`.
Die Frage nennt „Strom, Gas, Wärme aus dem Ausland, Handys oder Laptops ab 5 000 Euro, Schrott, Metall, Sicherungsgut oder Zwangsversteigerung“. § 2 Z 1 Umsatzsteuerbetrugsbekämpfungsverordnung: „Videospielkonsolen …, Laptops und Tablet-Computern …, wenn das in der Rechnung ausgewiesene Entgelt mindestens 5 000 Euro beträgt“; Z 2, 3 und 5: Gas und Elektrizität an Wiederverkäufer, Gas- und Elektrizitätszertifikate, Anlagegold. § 19 Abs 1b lit b UStG (Vorbehaltsgut), Abs 1e lit a (Emissionszertifikate), lit b („integrierten Schaltkreisen“). § 2 Z 2 Schrott-UStV erfasst auch das Sortieren und Zerlegen.
Wer Tablets um 6 000 Euro kauft, antwortet „nein“ und liest, er schulde keine Steuer. Die Seite nennt Tablets, Konsolen und Chips selbst.
Vorschlag: „… Handys, Chips, Laptops, Tablets oder Spielkonsolen ab 5 000 Euro, Schrott, Metall, Gold, Energie- oder Emissionszertifikate, Ware unter Sicherungs- oder Vorbehaltseigentum, Zwangsversteigerung?“, und im Blatt „Keine der genannten Sonderfälle“.

**K1-2. Gewerbe Bild 3: „Persönlich passt es“ trotz Ausschlussgrund.** `site/dot/gewerbe-anmelden.dot:9`.
Die Frage nennt nur „Insolvenz mangels Vermögens (auch einer Firma, die Sie leiteten), oder Gewerbe wegen Verstößen entzogen?“. Es fehlen:
* § 13 Abs 4: bei Versicherungs- und Kreditvermittlung genügt, dass „das Insolvenzverfahren eröffnet wurde“ (Ausnahmen Sanierungsplan, Zahlungsplan, Restschuldbefreiung).
* § 13 Abs 8: „ein Feststellungsbescheid gemäß § 344a“ schließt fünf Jahre aus, auch ohne Entziehung.
* § 13 Abs 6: „durch das Urteil eines Gerichtes eines Gewerbes verlustig erklärt“.
* § 13 Abs 5: „maßgebender Einfluss“, nicht nur Leitung (auch ein beherrschender Gesellschafter ohne Geschäftsführung).

Die Liste auf der Seite ist richtig, die Frage davor ist enger.
Vorschlag: „Insolvenz mangels Vermögens (auch einer Firma mit maßgebendem Einfluss von Ihnen), Gewerbe entzogen oder aberkannt, oder sonst ein Grund aus der Liste?“; bei Versicherungs- oder Kreditvermittlung jede offene Insolvenz.

**K1-3. Gewerbe Bild 3 und 4: „Anfangen“ ohne die Wohnsitzfrage.** `site/dot/gewerbe-beginn.dot:14`.
§ 39 Abs 1: „Der Gewerbeinhaber hat einen Geschäftsführer zu bestellen, wenn er den Befähigungsnachweis nicht erbringen kann oder wenn er keinen Wohnsitz im Inland hat.“ (Ausnahmen Z 1 bis 3: Vollstreckungsübereinkommen, EWR, Schweiz.)
Ein Österreicher mit Wohnsitz in den USA antwortet in Bild 3 bei „Österreich …“ mit „ja“ und kommt bei Befähigung oder freiem Gewerbe zu „Anfangen“. Weder Bilder noch Seite nennen den Wohnsitz; `GewO/Geschaeftsfuehrer39.lean` rechnet die Regel.
Vorschlag: in Bild 4 vor „anfangen“ fragen: „Wohnsitz in Österreich, im EWR oder in der Schweiz (dort mit passender Staatsangehörigkeit)?“, sonst „offen: Geschäftsführer nötig?“. Der Fall ist selten, das Ergebnis aber falsch.

### K2

**K2-1. Gewerbe Bild 1: Ausschreibung fehlt.** `site/dot/gewerbe-ueberhaupt.dot:7`.
§ 1 Abs 4: das Anbieten „an einen größeren Kreis von Personen oder bei Ausschreibungen wird der Ausübung des Gewerbes gleichgehalten“. Die Frage nennt nur „vielen angeboten (Inserat, Website)“. Wer einmal in einer Ausschreibung anbietet, landet bei „Keine Gewerbeberechtigung“. Die verlinkte Funktion `anbietenGleich` führt die Ausschreibung. Vorschlag: „… (Inserat, Website) oder in einer Ausschreibung angeboten …“.

**K2-2. Kleinunternehmer Bild 1: Wer erst beginnt, ist „keine Unternehmerin, kein Unternehmer“.** `site/dot/klein-anfang.dot:6`.
„Haben Sie selbstständig laufend Einnahmen?“ → „nein“ → „Keine Umsatzsteuer als Unternehmer. … nie eine Umsatzsteuer ausweisen.“ § 2 Abs 1 UStG: „jede nachhaltige Tätigkeit zur Erzielung von Einnahmen“. Beim ersten Auftrag oder vor dem Start gibt es noch keine laufenden Einnahmen. Vorschlag: „Verkaufen, leisten oder vermieten Sie selbstständig, nicht nur ein einziges Mal (oder fangen Sie damit an)?“.

**K2-3. Betriebsanlage Bild 3 und 1: Entwarnung nur nach Personen.** `site/dot/betrieb-aendern.dot:12`, `site/dot/betrieb-neu.dot:12`.
§ 81 Abs 1 verlangt die Genehmigung, wenn es „zur Wahrung der im § 74 Abs. 2 umschriebenen Interessen erforderlich ist“. Dazu gehören Eigentum und dingliche Rechte der Nachbarn, Kirchen, Schulen, Spitäler, Verkehr und Gewässer. „Kann die Änderung jemanden gefährden oder mehr stören?“ → „nein“ → „Keine Genehmigung“. In Bild 1 fehlen in der Frage Eigentum und öffentliche Einrichtungen. Vorschlag: „Kann … Menschen oder fremdes Eigentum gefährden, Nachbarn, Schulen, Spitäler, Verkehr oder Wasser beeinträchtigen?“.

**K2-4. Seite widerspricht Bild 3 bei der Anzeige.** `site/betriebsanlage-diagramm.md:67`.
Seite: „Änderungen, die für die Nachbarn nichts verschlechtern und niemanden gefährden, müssen Sie vorher anzeigen“. Bild 3: „überhaupt nichts schlechter“ → „Keine Änderungsgenehmigung“, ohne Anzeige (§ 81 Abs 2 Z 9). Die Seite lässt Z 9 in der Aufzählung weg; Abs 3 verlangt die Anzeige nur für Z 7. Vorschlag: Z 9 nennen („Ändert sich am Ausstoß insgesamt nichts zum Schlechteren, ist nichts anzuzeigen“) und das Verhältnis von Z 7 zu Z 9 als Zweifel kennzeichnen.

**K2-5. „Keine Genehmigung“ bei nie genehmigter Anlage.** `site/dot/betrieb-aendern.dot:14` (auch `pv-frei`).
Das Modell antwortet hier „offen“, das Bild entwarnt. Der Autor hat das so entschieden und auf der Seite gesagt. Der Kasten sollte trotzdem sagen: „Für diese Ergänzung. Ob die Anlage selbst eine Genehmigung braucht: Bild 1.“

### K3

1. **§ 376 Z 73, Bestandsgeräte.** Ladestationen, PV und Speicher von vor dem 30. Oktober 2026 ohne höchstens fünf Jahre (bei außergewöhnlicher Beanspruchung drei) alte Ausführungsbestätigung oder Prüfbericht sind „bis spätestens sechs Monate“ zu überprüfen. Die Seite sagt nichts, das Modell kennt die Regel (`bestandsgeraet_frist_je_lesart`). Das Fristende ist wegen eines Verweisfehlers offen; „bald prüfen lassen“ genügt.
2. **§ 80 Abs 1 und § 83 Abs 2.** Unterbrechung eines wesentlichen Teils für voraussichtlich mehr als ein Jahr: Anzeige binnen einem Monat. Auflassung: Anzeige vorher. Die Seite nennt beides nicht (`betriebsanlage-diagramm.md:77`).
3. **Selbst geschuldete Steuer und Erwerbsteuer ohne Frist.** § 21 Abs 1 UStG: Voranmeldung „spätestens am 15. Tag … des … zweitfolgenden Kalendermonates“. Die Seite sagt nur „Fragen Sie nach Form und Frist“ (`kleinunternehmer-diagramm.md:59`).
4. **SVS und Finanzamt ohne Frist** (`gewerbe-diagramm.md:143`): „binnen einem Monat“, wie in der Übersicht Meldepflichten.
5. **Gewerbe Bild 2, `land`** (`gewerbe-ausnahmen.dot:8`): Bedingungen für Nebengewerbe (§ 2 Abs 4) und Buschenschank (Abs 9: eigene Erzeugnisse, keine warmen Speisen) werden weder gefragt noch auf der Seite erklärt.
6. **Kleinunternehmer Bild 5** (`klein-waren.dot:7`): Es fehlen „Verkäufer ist Unternehmer“ und „für Ihr Unternehmen“ (Art 1 Abs 2), bei pauschalierten Landwirten auch Art 1 Abs 4 Z 1 lit b. Folge: Erwerbsteuer, wo keine anfällt.
7. **Kleinunternehmer Bild 2, `vorjahr`** (`klein-grenze.dot:7`): „Umsatz“ ohne „ohne Hilfsgeschäfte“; ein Verkauf des Firmenautos führt fälschlich zu „Umsatzsteuer verrechnen“.
8. **Rauchfangkehrer** (`gewerbe-beginn.dot:15`): § 16 Abs 1 schließt den Geschäftsführer als Ersatz der Befähigung aus; der Kasten bietet ihn an.
9. **Stellen-Tags:** `anbietenGleich` und fast alle Fälle von `ausnahme2` geben nur die Eingabe zurück und tragen `@key`; `Freistellungsverordnung.frei` trägt die Uhrzeiten des § 1 Abs 2, bekommt aber nur ein Ja/Nein.
10. **„Freigestellte Geräte“** (`betriebsanlage-diagramm.md:67`) ohne den Vorbehalt „sofern § 76 Abs. 3 nicht entgegensteht“ (§ 81 Abs 2 Z 6).

### K4

1. Mehrere Fragen zeigen keinen Weg für „weiß nicht“ (etwa Ladestationen, fester Ort, Ausnahme Landwirtschaft, Gastgarten). Kein solcher Weg führt zur Entwarnung.
2. `gewerbe-diagramm.md:147`: Ruhen des Gewerbes (§ 93) und seine Anzeige fehlen auch unter „Nicht im Baum“ (§ 93 nicht nachgelesen).
3. `kleinunternehmer-diagramm.md:42`: „wer sie ausschließlich hat, … zieht keine Vorsteuer ab“ gilt nicht für alle Befreiungen (§ 12 Abs 3: Ausnahme für § 6 Abs 1 Z 1 bis 6).
4. Gewerbe Bild 1: „Ertrag“ auch dann, wenn er einem guten Zweck dient (§ 1 Abs 2 „gleichgültig für welche Zwecke“). Die zwei VwGH-Rechtssätze zur häuslichen Nebenbeschäftigung stimmen wörtlich; Ra 2023/05/0246 erging zur Vermietung, das sollte dabeistehen.

## Pflichttabelle: entwarnende Blätter

| Blatt | Stelle | Alle Merkmale gefragt oder genannt? | Fehlt |
|---|---|---|---|
| G1 `keins` | § 1 Abs 2 bis 4 | Nein | Anbieten bei Ausschreibungen (K2-1) |
| G2 `ausgenommen` | § 2 Abs 1 Z 1, 2, 5, 7, 10 bis 12, 17 | Teilweise („soweit die Ausnahme wirklich passt“) | Bedingungen Nebengewerbe, Buschenschank (K3-5) |
| G3 `voraus-ja` | §§ 8, 13, 14 | Nein | § 13 Abs 4, 5, 6, 8 (K1-2) |
| G4 `anfangen` | §§ 5, 339, 340, 39 | Nein | Wohnsitz (K1-3) |
| G4 `bescheid`, `eintragung` | §§ 95, 340 | Ja für § 95; Vermittlerregeln nicht nachgelesen | Wohnsitz (K1-3) |
| B1 `keine-anlage` | § 74 Abs 1 | Ja (örtlich gebunden, nicht bloß vorübergehend) | nichts Wesentliches |
| B1 `lade-frei` | § 76b Abs 1, 2 | Ja | nichts |
| B1 `vo-frei` | §§ 1, 2 der 2. GenFreistV | Ja (Art, Zeiten, Ausschlüsse; Bedingungen je Art auf der Seite) | nichts Wesentliches |
| B1 `nicht-noetig` | § 74 Abs 2, 3 | Nein | Eigentum, öffentliche Einrichtungen (K2-3) |
| B2 `weiter-gilt` | § 80 Abs 1, 5 | Ja (genehmigt, nicht erloschen, unverändert) | nichts |
| B3 `lade-aendern-frei` | § 80a Abs 1, 2 | Ja | Hinweis zur Anlage selbst (K2-5) |
| B3 `pv-frei` | § 80a, EABG Anhang 1 Z 16/17 lit c | Ja; Speichergrenzen am Anhang verglichen | Hinweis zur Anlage selbst (K2-5) |
| B3 `ausnahme` | § 81 Abs 2 | Ja über Liste und Emissionsfrage | § 76 Abs 3 (K3-10) |
| B3 `aendern-frei` | § 81 Abs 1 | Nein | Eigentum, Verkehr, Gewässer, Einrichtungen (K2-3) |
| B5 `darf` | Rechtskraft | Ja | nichts |
| B5 `vor-rk` | § 78 Abs 1 | Ja (zugestellt, Auflagen, Ausschluss, Erkenntnis, drei Jahre) | nichts |
| B6 `garten-frei` | § 76a Abs 1 bis 3, 9 | Ja („dauerhaft“ angeschlagen fehlt als Wort) | nichts Wesentliches |
| B6 `garten-nein` („Keine Gartenbefreiung“) | § 76a Abs 1 | Keine Entwarnung | nichts |
| K1 `kein` | § 2 Abs 1 UStG | Nein | Beginn, Nachhaltigkeit (K2-2) |
| K2 `befreit`, `befreit-ende` | § 6 Abs 1 Z 27 | Ja (Verzicht, Vorjahr, laufendes Jahr, 10 %; Inland in Bild 1) | nichts |
| K3 `rechnung-ok` | § 11 | Ja | nichts |
| K4 `bezug-kein` | § 19 Abs 1 bis 1e, Verordnungen | Nein | siehe K1-1 |
| K5 `waren-lieferer` | Art 1 Abs 2 Z 3 lit b | Ja | nichts |
| K5 `waren-kein` | Art 1 Abs 4, 5 | Ja | nichts |
| K6 `zu-spaet` | § 6 Abs 3 | Ja | nichts |

## Wortvergleich der Modellfunktionen

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Freistellungsverordnung.artErfasst` | § 1 Abs 1 Z 1 bis 13 | stimmt |
| `Freistellungsverordnung.ausgeschlossen` | § 2 Z 2 bis 6 | stimmt (Z 4 nur Lager) |
| `Freistellungsverordnung.frei` | § 1, § 2 | stimmt; Tags zu Abs 2 siehe K3-9 |
| `Geltungsbereich2.anbietenGleich` | § 1 Abs 4 Satz 2 | stimmt; nur Eingabe |
| `Geltungsbereich2.ausnahme2` | § 2 Abs 1 | stimmt für die geführten Ziffern (Z 9 verlangt beides); nur Eingabe |

Die `Diagramm*`-Module habe ich nur an den Bäumen und Blattexten gelesen, nicht Satz für Satz an den Beweisen.

## Stichprobe der behobenen Punkte (früheres Review)

| Nr. | Im Code? |
|---|---|
| 1 eigene Gesetze als Frage | ja |
| 2 „wieder tun“ | ja |
| 7 Ausschlussgründe auf der Seite am Wortlaut | ja (die Frage im Bild ist enger, K1-2) |
| 10 Weiche für andere Befreiungen | ja |
| 13 Bauleistung, Sonderfälle | Bauleistung ja; Sonderfälle unvollständig (K1-1) |
| 18 Geschäftsführer angestellt, halbe Arbeitszeit | ja |
| 29 sieben Jahre ohne Aufnahme | ja |
| 34 § 21 Abs 6 | ja |

## Übersichtsseiten: fehlende Zeilen (höchstens fünf)

1. Änderung der Betriebsanlage vorher anzeigen (§ 81 Abs 3, § 345 Abs 6).
2. Unterbrechung über ein Jahr binnen einem Monat anzeigen (§ 80 Abs 1).
3. Auflassung vorher anzeigen (§ 83 Abs 2).
4. Gastgarten vor dem Betrieb anzeigen (§ 76a Abs 3).
5. Alte Ladestationen, PV, Speicher binnen sechs Monaten prüfen (§ 376 Z 73).

## Werkzeuge

* `stellen.py --streng` für die beiden `GewO/Diagramm*`, `Geltungsbereich2` und das UStG-Diagramm: 0 Fehler.
* `Freistellungsverordnung`: offline nicht prüfbar, Text fehlt im Zwischenspeicher.
* `stellen.py` gesamt: 42 Fehler, überwiegend „kein Text im Zwischenspeicher“.
* `zitate.py --offline` (geänderte Dateien ohne PLAN.md, module.md, reviews): OK, 6 Dokumente ohne Text nicht geprüft.
* `hinweise.py`: 0. `kernlogik.py`: 0 harte Verstöße. `vorpruefung.py`: 2 Hinweise (`beginn_wie_modell` doppelt).

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate, keine Sichtprüfung im Browser.
* Die Normtexte stammen großteils aus den RIS-Abrufen der ersten Prüfung; selbst geholt: § 83 GewO, EABG Anlage 1, § 2 UStBBKV, § 2 Schrott-UStV, zwei VwGH-Rechtssätze.
* §§ 9, 18, 19, 26, 27, 41 ff, 93, 99, 117, 137c GewO; Regeln zum Beginn der Vermittlergewerbe; Teilgewerbe.
* Güterbeförderungs- und Gelegenheitsverkehrsgesetz (Zahlen auf der Seite).
* Fassungen ab 1. Jänner 2027 nicht selbst verglichen.
* § 4 Abs 1 Z 7 und § 2 Abs 1 Z 4 GSVG, § 17 EStG: nicht Teil des PR. Zu den Buchführungsgrenzen ab 2027 nennen die neuen Seiten nichts; keine systematische Suche nach Widersprüchen in `Fragen/`.
* Die Liste des § 94 nur nach den Nummern überflogen.
