# Review ASVG Paket 19 (§§ 460 bis 489), Commit 503a5c266

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Funde: K1: 1 · K2: 6 · K3: 4 · K4: 3**

## K1

### K1-1 Frage „Ab wann versichert?“ nennt für den gestellten Sachverhalt ein zu frühes Datum
`Fragen/MehrfachGeringfuegigDienstordnung.lean`, `frage_beginn_zwei_jobs`.
Gefragt: zwei Jobs „mit je 300 Euro im Monat, der erste davon beginnt am 16. März neu“. Antwort: „Ab dem 16. März, rückwirkend.“
§ 471f: „wenn deren monatliche allgemeine Beitragsgrundlagen (§ 44 Abs. 2) aus zwei oder mehreren geringfügigen Beschäftigungsverhältnissen … den im § 5 Abs. 2 angeführten Betrag übersteigen“. § 471h Abs 1: „in dem Kalendermonat, in dem die Voraussetzungen hiefür erfüllt sind“.
Beginnt ein 300-Euro-Job erst am 16. März, gebühren für März anteilig etwa 150 Euro, zusammen etwa 450 Euro, also nicht mehr als 551,10 Euro. Dann sind die Voraussetzungen im März nicht erfüllt. Im April wird nichts aufgenommen, der Tag wäre nach der eigenen Lesart offen. Der Satz rechnet mit [30000, 30000] für März, die Frage sagt das nicht. Folge: Die Antwort sagt Versicherungsschutz zu, der so nicht besteht.
Daneben: „der erste davon“ ist unverständlich (welcher ist der zweite, wann begann er?). „Haben beide Jobs schon vorher gelaufen, sagt das Gesetz den Tag nicht“ trifft nur zu, wenn die Grenze in diesem Monat erstmals überschritten wird. War sie schon früher überschritten, besteht die Versicherung bereits.
Vorschlag: „im März aus beiden zusammen 600 Euro“; „der zweite beginnt am 16. März“; letzten Satz auf den Fall der erstmaligen Überschreitung (etwa durch Lohnerhöhung) einschränken.

## K2

### K2-1 `sondervertragGueltig` sagt `ja` aus nur notwendigen Bedingungen
`Bedienstete460.lean`. § 460 Abs 1 Satz 4: „nur dann gültig, wenn sie schriftlich abgeschlossen werden und der Dachverband vor dem Abschluß schriftlich zugestimmt hat“. Sind Schriftform, Zustimmung, begründeter Fall und Verwaltungsrat erfüllt, kommt `.ja`. PAKET.md verbietet das; andere Ungültigkeitsgründe prüft die Funktion nicht.
Vorschlag: statt `.ja` `.offen`, oder umbenennen auf die Erfordernisse des § 460 (etwa `…ErfordernisseErfuellt`).

### K2-2 `verschlechterungZulaessig` sagt `ja` auch für die Ausnahme des § 718 Abs 14
§ 718 Abs 14: „Für Bedienstete, die am 31. Dezember 2019 mit einer Funktion nach § 460 Abs. 3a betraut sind, finden hinsichtlich der Entgeltbedingungen abweichend von § 460 Abs. 3b die Regelungen des § 36 Abs. 3 DO.A bzw. des § 36 Abs. 2 DO.B sinngemäß Anwendung.“
Der Kopf nennt das nur als „hier nicht gerechnet“, die Funktion antwortet für diese Gruppe trotzdem `.ja` (Verschlechterung auch der Entgeltbedingungen).
Vorschlag: Eingabe `betrautAm31122019`, dann `.offen`.

### K2-3 `beitraegeVorzuschreiben` gibt `false`, wo § 471m schweigt
§ 471m regelt nur Personen nach dem Dienstleistungsscheckgesetz. Der Satz `beitraegeVorzuschreiben false grenze2026 60000 = false` liest sich als „sonst wird nichts vorgeschrieben“ (Umkehrschluss).
Vorschlag: `Wertung`, außerhalb `.offen`.

### K2-4 `beitragsgrundlage` macht aus „zumindest“ einen festen Wert
§ 471k: „gilt vorläufig zumindest der im § 5 Abs. 2 angeführte Monatsbetrag als Beitragsgrundlage“. Ohne Feststellung gibt die Funktion genau `min grenze hbg` zurück; der Docstring sagt selbst „mindestens“.
Vorschlag: als Untergrenze benennen (`vorlaeufigMindestens`) oder das Ergebnis als Untergrenze ausweisen.

### K2-5 `bestellungOrdnungsgemaess` = `true` aus zwei notwendigen Bedingungen
Ausschreibung und fünf Jahre genügen. § 460 Abs 4 verlangt für die leitenden Angestellten und leitenden Ärzte zusätzlich die vorherige Zustimmung des Ministers. Ob die Stelle unter Abs 3a fällt, ist auch keine Eingabe. `abweichendeVereinbarungUnwirksam` macht außerdem schon das Fehlen der Ausschreibung zur unwirksamen „Vereinbarung“.
Vorschlag: umbenennen (`entsprichtAbs3a`), Unwirksamkeit nur an die vereinbarte Abweichung knüpfen.

### K2-6 Befund 1 ohne die tragende Bedingung
`site/beitraege/befunde/ASVG-19.md`: „Zahlt bei zwei kleinen Jobs ein Dienstgeber voll weiter, kann in Österreich das ganze Krankengeld ruhen.“ Es fehlt: beide zusammen über der Geringfügigkeitsgrenze (sonst gibt es nach diesem Abschnitt kein Krankengeld).
Vorschlag: „Liegen zwei geringfügige Jobs zusammen über der Grenze und besteht aus einem …“.

## K3

### K3-1 `mehrfachVoraussetzungen` übergeht § 5 Abs 3 Z 1 und doppelt die Geringfügigkeit
Jede Beschäftigung gilt bei `e ≤ grenze` als geringfügig. § 5 Abs 3 Z 1: Kein geringfügiges Verhältnis liegt vor, wenn die Grenze nur wegen Kurzarbeit oder Beginn/Ende im Monat nicht überschritten wird. Dann ist die Person wegen dieses Jobs vollversichert, und §§ 471f ff greifen nicht (VwGH 2011/08/0190: nicht bei Zusammentreffen mit Vollversicherung). Das Modell antwortet `.ab`. `Pflichtversicherung.geringfuegig` kennt die Ausnahme (`nurTeilmonatOderKurzarbeit`).
Vorschlag: diese Funktion verwenden oder die Annahme ausweisen.

### K3-2 §§ 484, 485: fortwirkende Rechtsfolge als „erledigt“ geführt
§ 484 Abs 1: „Damit erlischt jeglicher Leistungsanspruch gegenüber dem Pensionsinstitut.“ § 485: „Damit erlischt jegliche Anwartschaft auf eine Leistung gegenüber dem Pensionsinstitut.“ Die Fristen von 2013 sind abgelaufen, das Erlöschen wirkt aber heute (Betroffene, die vom Institut Leistung wollen).
Vorschlag: je eine kleine Funktion (übertragen und nicht abgefunden → Anspruch gegen das Institut `.nein`, sonst `.offen`) oder den Grund im Vermerk ehrlich fassen.

### K3-3 Beitragsfolge bei mehreren geringfügigen Jobs fehlt in den Fragen
Frage 1 sagt „rückwirkend versichert“, aber nicht, dass dafür selbst Beiträge zu zahlen sind (steht in `site/betraege.md`: „müssen selbst Beiträge zahlen“), und nichts zur freiwilligen Selbstversicherung (§ 19a). Für Laien ist die Nachzahlung die wichtigste Folge.
Vorschlag: ein Satz dazu, gedeckt durch eine belegte Stelle.

### K3-4 Unmögliche Eingabe im Beispiel
`sondervertragGueltig ⟨⟨2026,3,1⟩, …, leitungszulageBestandEnde1993 = true⟩ = .offen`: Ein 2026 abgeschlossener Vertrag kann Ende 1993 nicht bestanden haben. PAKET.md: unmögliche Eingaben abfangen.
Vorschlag: Abschlussdatum nach 1993 mit Bestandsmerkmal abfangen, Beispiel mit Datum vor 1994.

## K4

* **K4-1:** Frage 2 und Befund 1 sagen „zahlt weiter“; § 471l Abs 2 stellt auf den gesetzlichen oder vertraglichen „Anspruch auf Weiterleistung“ ab.
* **K4-2:** Frage 3: „so lesen wir den Satz“ spricht über das Projekt. Besser: „Der Wortlaut lässt auch eine spätere Lesart zu“ oder streichen.
* **K4-3:** Befund 2 nennt Sätze ohne Schwellen (50/80 % bzw. 35/70 % der monatlichen Höchstbeitragsgrundlage) und ohne den Zusatzbeitrag.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| sondervertragGueltig | § 460 Abs 1, 2 | K2-1, K3-4 |
| bestellungOrdnungsgemaess, abweichendeVereinbarungUnwirksam | § 460 Abs 3a | K2-5 |
| verschlechterungZulaessig | § 460 Abs 3b | K2-2 |
| bestellungOderEntlassungVerboten, hoechstzahlStellvertreter | § 460 Abs 4, 4a | stimmt |
| geheimhaltungspflicht | § 460a | stimmt |
| zusatzSatz, pensionsbeitrag | § 460b Abs 1 | stimmt, siehe unten |
| sicherungsbeitrag | §§ 460c, 684 Abs 3 | stimmt (≤, je Teil, 35/70 und 3,5/5/10 ohne KV-Grenze) |
| neueVersicherungsnummer, datenAnKreditinstitut | §§ 460d, 460e | stimmt |
| formalBeginn, formalEnde, dlsEnde | § 471g | stimmt; Lesarten ausgewiesen |
| mehrfachVoraussetzungen | §§ 471f, 5 | K3-1 |
| beginn, ende | § 471h | stimmt (Rechnung); Frage: K1-1 |
| pvZweig | § 471j | stimmt |
| beitragsgrundlage | § 471k | K2-4 |
| bemessungsgrundlage, krankengeldRuhen | § 471l | stimmt |
| beitraegeVorzuschreiben | § 471m | K2-3 |
| aufsichtEntschaedigungZehntel, beschlussGueltig, unfallversichert, leistungsfaehig | § 479 | stimmt |
| ausgangsbetrag, anpassungAb/Auf | §§ 480, 481 | stimmt (ausgangsbetrag reicht im Kern die Eingabe durch) |
| beitragspflicht, exekutionZulaessig | § 483 | stimmt, Stichtage richtig |
| anstaltTrittEin, haftung | § 487 | stimmt |

## Zu den Schwerpunkten

* **§ 460b:** Im Volltext (RIS) hat Z 1 eine lit a (1,3 %, „zusätzlich zum Beitrag zur gesetzlichen Pensionsversicherung“) und eine lit b (2,3 %). Die Lesart 10,25 % + 1,3 % = 11,55 % bzw. 13 % trägt; „Summe der Prozentsätze“ (Mehrzahl) spricht dafür. Je Stufe: bis HBG (2026: 6 930 €) 1,3 bzw. 2,3 %, bis 13 860 € 11,55 %, darüber 13 %; 2027 ebenso mit 7 410 €. Die Fassung vor 2015 hatte 10,55 und 10,8 %.
* **Fassungen ab 2027:** Stichprobe §§ 460, 460b, 460c, 460f, 471g, 471h, 471l, 471m, 479, 481 zum 1. 7. 2027: dieselben NOR.
* **Übersichtsseiten:** Keine Pflichtzeile fehlt; der Hinweis zu § 471f steht auf der Beträge-Seite. Die Begründung für die drei Vorprüfungshinweise trägt.
* **Rechtsprechung:** VwGH-Rechtssätze zu § 471h (Ro 2025/08/0016, 2011/08/0190) am Text gelesen, stimmen. RS0081722, RS0119176, RS0129136 mit Geschäftszahlen und Norm bestätigt. Der Satz im Kopf von `MehrfachGeringfuegig471g`, `mehrfachVoraussetzungen` verlange „daher“ mindestens zwei Beschäftigungen, bildet den Ausschluss bei Vollversicherung nicht ab (siehe K3-1).

## Werkzeuge

`stellen.py --streng` 74/74, 183/183, 0 Fehler, 0 Warnungen; `stellen.py` gesamt 0 Fehler; `hinweise.py` 0/0; `zitate.py --offline` OK (1 Dokument ohne Text im Zwischenspeicher, damit nicht geprüft); `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` ohne Ausgabe.

## Nicht geprüft

Bau, Mutation, Gate; Volltexte der OGH- und VfGH-Entscheidungen; DO.A/B/C; Satzung des Pensionsinstituts; § 589 Abs 2 Verordnung; Stichprobe „behobener“ Funde (kein mitgeliefertes Vorreview).
