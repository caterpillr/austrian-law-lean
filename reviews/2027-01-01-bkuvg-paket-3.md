# B-KUVG Paket 3: Leistungen der Krankenversicherung und Sonderrecht (§§ 61a bis 86)

Stand 1. Jänner 2027, Gesetzesnummer 10008215. Keine Rechtsauskunft.

## Umfang

§§ 61a bis 86 (32 Bestimmungen; §§ 75 und 79 bis 81 sind aufgehoben). Abschnittsgrenzen am Gesetz: Der 2. Unterabschnitt beginnt mit § 61a, der
3. Unterabschnitt (Versicherte nach § 1 Abs 1 Z 17 bis 33 und 37 bis 39 sowie Abs 6 und bestimmte Selbstversicherte) mit § 84, Abschnitt III
(Unfallversicherung) mit § 86.

| Modul unter `AustrianLawLean/BKUVG/` | Paragrafen |
|---|---|
| `KvBehandlung` | §§ 61a, 61b, 62, 63, 64, 83a; dazu die Satzung 2026 (Behandlungsbeitrag, Zahnbeitrag, Transportanteil) |
| `KvBehelfe` | §§ 65, 65a, 65b, 69, 69a, 70, 70a, 70b, 72 |
| `KvAnstalt` | §§ 66 bis 68a, 71, 82, 83; dazu die Satzung 2026 (Fahrtkosten) |
| `KvMutterschaft` | §§ 73, 74, 76 bis 78 |
| `Sonderrecht` | §§ 84, 85 (Ausweichsatz), 85a, 85b, 86 |

`tools/stellen.py --streng`: 99/99 Absätze, 224/224 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Nicht modelliert mit Begründung und Rechtsfolge je Kopf
der Module: vor allem Organisations- und Vertragsrecht, Datenübermittlung, Sollvorschriften, Anmerkungen zu aufgehobenen Absätzen und Werte, die nur
Satzung oder Richtlinien festlegen.

## Satzung der BVAEB (ergänzend gelesen)

Satzung 2026 (AVSV Nr. 73/2025) und 1. Änderung (AVSV Nr. 31/2026, in Kraft 1. Juni 2026):

* Behandlungsbeitrag beim Vertragspartner und Zahnbehandlung bzw. Zahnersatz: bis 31. Mai 2026 10 %, seit 1. Juni 2026 20 % (§§ 16, 19). Kieferregulierung
  nach § 21 Abs 1 Z 4 und 5: 20 %. Ausnahmen § 16 Abs 2.
* Transport: Kostenanteil je Wegstrecke in Höhe der Rezeptgebühr seit 1. Juni 2026 (§ 26 Abs 5).
* Fahrtkosten: erst über 20 km, höchstens 0,16 € je km (mit Begleitperson 0,22 €), kein Rechtsanspruch (§§ 24, 25). Das Gesetz lässt ab mehr als 5 km zu.

Die Satzungstexte stehen nicht unter `stand/`; sie sind nur zusammengefasst, nicht wörtlich zitiert (`tools/zitate.py` prüft AVSV nicht). Nicht
gerechnet: Pauschalfall des § 16 Abs 4 (Beitrag in Höhe einer Rezeptgebühr), Höchstbeträge und Gebrauchsdauer für Heilbehelfe (§ 17), Zuschüsse der
Anhänge. Seit der 1. Änderung wurde bis 1. Jänner 2027 keine weitere Satzungsänderung gefunden (RIS-Abfrage AVSV, acht Treffer).

## Tragende Stellen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `KvBehandlung.vorsorgeAnspruch` | § 61a Abs 1 | „haben Anspruch auf jährlich eine Vorsorge(Gesunden)untersuchung“ |
| `KvBehandlung.krankenbehandlungNachAbs4und5` | § 62 Abs 4 | „steht kein Anspruch auf die Leistungen der Krankenbehandlung nach diesem Bundesgesetz zu“ |
| `KvBehandlung.rezeptgebuehrZuZahlen` | § 64 Abs 3 bis 6 | „auf Rechnung der Versicherungsanstalt bezogene Heilmittel“, „darf eine Rezeptgebühr nicht eingehoben werden“ |
| `KvBehandlung.behandlungsbeitragBeiZahlung` | § 63 Abs 4 | „binnen eines Monates“, „um 10 v. H.“ |
| `KvBehelfe.grundaufteilung` | § 65 Abs 2, 2a | Schwelle und Anteil in v. H. der Höchstbeitragsgrundlage |
| `KvBehelfe.zahnersatz` | § 69 Abs 2 | der unentbehrliche Zahnersatz ist zu gewähren |
| `KvAnstalt.pflichtZurAnstaltspflege` | § 66 Abs 2 | Z 1 bis 4 |
| `KvAnstalt.aufnahmeAnzeigeRechtzeitig` | § 67 | binnen acht Tagen |
| `KvAnstalt.fahrtkostenZulaessig` | § 83 Abs 1 | „wenn die Entfernung mehr als 5 km beträgt“ |
| `KvAnstalt.bergungErsetzt` | § 83 Abs 4 | „bei Unfällen in Ausübung von Sport und Touristik nicht zu ersetzen“ |
| `KvMutterschaft.entbindungspflege` | § 78 | „Für die Entbindung ist Pflege in einer Krankenanstalt zu gewähren“ |
| `Sonderrecht.anpassung` | §§ 85b, 293 Abs 2, 298 | „§ 85b ist in den Kalenderjahren 2026 und 2027 nicht anzuwenden.“ |

## Werte und Änderungen

2027 (BGBl. II Nr. 386/2026 § 8): Rezeptgebühr 7,90 € (2026 nach § 292 Abs 3 unverändert 7,55 €), Zuzahlung bei Rehabilitation und Festigung 11,57 / 19,83 /
28,11 €. § 85b ruht 2026 bis 2028. § 74 Abs 4 gilt ab 1. September 2024 (§ 289 Abs 3). Service-Entgelt 2027 28,10 € (§ 31c ASVG). Seit Juli 2026 ändert laut
Paket 1 nur BGBl. I Nr. 62/2026 (neuer § 298) das B-KUVG; §§ 63 und 64 haben seit 2026 eigene Fassungen (ab 1. April bzw. 1. Jänner 2026).

## Wortvergleich mit ASVG und GSVG

Ähnlichkeit B-KUVG/ASVG bzw. B-KUVG/GSVG (Auszug): § 62 0,78 / 0,49; § 63 0,58 / 0,55; § 65 0,72 / 0,52; § 66 0,65 / 0,43; § 69 0,61 / 0,11;
§ 78 0,39 / 0,07; § 83 0,20 / 0,65. Wesentliche Abweichungen:

* § 62: Maßstab Dienstfähigkeit, Hilfsmittel eingeschlossen.
* § 66: schließt anders als § 144 ASVG die Rehabilitations-Sonderkrankenanstalt nicht aus; § 71 Abs 6 schließt dort die Hauskrankenpflege aus.
* § 69 Abs 2: unentbehrlicher Zahnersatz ist zu gewähren, keine Kostenbeteiligung wie in § 153 ASVG.
* § 78: keine Höchstdauer von zehn Tagen.
* § 83 Abs 1: Grenze von 5 km wie § 103 GSVG.

## Rechtsprechung

OGH abgefragt zu §§ 62, 63, 64, 65, 66, 69, 74, 83, 84 (§§ 74 und 83 ohne Treffer), VwGH zu §§ 62, 64, 65, 66, 69, 74, 83, 84 (ohne Treffer; § 63 beim VwGH
nicht abgefragt). Gelesen sind die Rechtssatztexte, nicht die Entscheidungen. Nicht abgefragt: §§ 61a, 61b, 65a, 65b, 68a, 70 bis 73, 76 bis 78, 82, 85a,
85b, 86.

## Offene Rechtsfragen und Wortlaut

* § 85a nennt Z 34 bis 36, § 84 Abs 4 nur Z 34 lit a, b und 35.
* § 82 sagt „sind“, § 83 Abs 1 „können“ (Spannung mit Eintrag in `KvAnstalt`).
* § 70a Abs 2 Z 3 und Abs 3 verweisen auf „Z 1 bis 3“, Z 3 sind selbst die Reisekosten; § 70a Abs 3 verweist nicht auf die 28-Tage-Grenze (beide Lesarten).
* Schreibfehler „Psychotheraphiegesetz“ in § 63 Abs 1 Z 3 (Fehlerseite, an der Kundmachung BGBl. I Nr. 14/2026 geprüft). „Höchsbeitragsgrundlage“ in § 65 Abs 2a
  ohne eigene Fehlerseite (Kundmachung nicht geprüft).

## Übersicht, Befunde, Fragen

Eigene Dateien `BKUVG-3`: zwei Beträge (Heilbehelfe, Rehabilitations-Zuzahlung), eine Frist (Behandlungsbeitrag; „Ab wann“ ist die Vorschreibung, technisch
als `.zustellung` geführt), drei Befunde. Fünf Fragen in der neuen Datei `Fragen/Beamtenkrankenleistungen`. Keine Meldepflicht für Versicherte in diesen
Paragrafen. Rezeptgebühr und Service-Entgelt stehen schon auf der Beträge-Seite (ASVG), deshalb keine zweite Zeile.

Ohne Übersichtszeile (Hinweise der Vorprüfung): `aufnahmeAnzeigeRechtzeitig` ist eine Pflicht der Vertragsanstalt, nicht der Versicherten;
`massgebendeBeitragsgrundlage` ist keine Frist und kein Betrag.

Bestehende Seiten und Entscheidungsbäume zur Sozialversicherung: `sv-reha-diagramm` nimmt die BVAEB ausdrücklich aus; kein Widerspruch gefunden. Die
ASVG-Bäume wurden nicht Zeile für Zeile verglichen.

## Prüfungen

Mutationsprüfung der fünf Module: Alle Sätze bis auf `bkuvg_bemessung_tag` haben brechende Mutanten (der Satz ruft `BKUVG.Leistungen`). Überlebende
Mutanten sind gleichwertig (symmetrische Argumentvertauschungen, in `anpassung` der vorher abgefangene Gleichheitsfall, Rundung +50/+51). Definitionen ohne
Killer sind genau diese symmetrischen Durchreichungen.

## Nicht geprüft und Hinweise

* Kein Gate und kein Vollbau. Der Link-Check (`site/build.py --check-only`) ist ohne Vollbau nicht aussagekräftig: Der API-Index kennt die neuen Module
  nicht, deshalb meldet er ihre Sätze als fehlend. Er muss nach dem Vollbau laufen.
* Geprüft: `verify/check_sources.sh`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `test_uebersicht_beitraege.py`,
  `test_uebersicht_fristen.py`, `test_uebersicht_betraege.py`, `hinweise.py` (ganzes Repo: 0 Fehler), `vorpruefung.py` (nur die zwei oben begründeten Hinweise).
* Die ergänzend gelesenen §§ 100, 281, 289, 292, 293, 298 sind als Normen in `stand/` eingetragen.
* Entscheidungstexte der Rechtssätze; künftige Fassungen §§ 61a bis 86 nach 2027 nicht je Paragraf abgefragt.
* „Nicht modelliert“ in `BKUVG/Leistungen.lean` nennt noch Rezeptgebühr, Zahnbehandlung, Anstaltspflege und Reisekosten; veraltet, nicht geändert, weil
  die Datei zu Paket 2 gehört.
* Beim Zusammenführen mit Paket 2 sind Konflikte in `stand/`, der Modulliste und den Seitendateien möglich (erzeugte Dateien neu erzeugen).

## Endkontrolle

Normtext der §§ 61a bis 86 gelesen und mit den fünf Modulen, den Fragen, den Übersichtszeilen und den Befunden verglichen; dazu §§ 293 und 298
sowie in der Satzung (AVSV Nr. 73/2025 und 31/2026) die Hundertsätze der Zahnbehandlung, der Wirksamkeitsbeginn und § 25 Abs 3 (20 km).

Geändert:

* `KvAnstalt.fahrtersatzPflicht` gab bei der Vorsorgeuntersuchung ab mehr als 5 km `ja`. § 61a Abs 2 verweist auf § 83 Abs 1 und dieser auf die
  Satzung, die erst über 20 km zahlt. Neue Eingabe `satzungSiehtVor`.
* `KvBehelfe.instandsetzung`: § 65 Abs 8 (Anspruch aus Unfallversicherung oder Versorgungsgesetz) schließt auch die Kosten der Instandsetzung aus;
  die Eingabe fehlte.
* `KvBehelfe.zahnErstattung` (früher `zahnErstattungTarif`) rechnet jetzt § 59 mit: Abzug des Behandlungsbeitrags und Ausschluss.
* `Sonderrecht.uvLeistungsrecht`: Ein Lehrling (Z 38) als „entsprechender Dienstnehmer“ ergab §§ 87 bis 116, jetzt `offen`.
* Fragen: Rezeptgebühr (Obergrenze genannt, „für jedes verordnete Medikament“), Heilbehelf (erhöhte Familienbeihilfe ohne Altersgrenze).
* `KvMutterschaft` an die neuen Eingaben von `Angehoerige` (Paket 2) angepasst; „Nicht modelliert“ in `Leistungen` nachgezogen.

Mutation der geänderten Funktionen: 31 von 32 gültigen Mutanten getötet; der überlebende ist gleichbedeutend (Obergrenze 38 statt 37, Z 38 ist
vorher abgefangen). Nicht nachgelesen: Rechtssätze, die verwiesenen Bestimmungen des ASVG, die Ausnahmen des § 16 Abs 2 der Satzung.
