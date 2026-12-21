# Review: AGesVG (Anti-Gesichtsverhüllungsgesetz), Paket 1 – 21. 12. 2026

Branch `agesvg`, Commit 9bfe15d1 (auf main 4c524b99). Module `AustrianLawLean/AGesVG/`: Gesetzeskopf, Verhuellungsverbot, Strafe, Vollziehung, Versammlung. Review-Agent (Claude Sonnet 5.5), nur lesend.

Ergebnis: 0 × Klasse 1, 0 × Klasse 2, 3 × Klasse 3, 3 × Klasse 4.

Zu 150 € gegen 90 €: § 50 Abs 1 Satz 1 VStG hat keine Betragsgrenze; die 90 € stehen nur in Satz 2 und gelten für die Verordnung des obersten Organs („soweit die Verwaltungsvorschriften nicht anderes bestimmen“). Das AGesVG ist eine solche eigene Regel. Es gibt keinen Widerspruch; das Modul behauptet auch keinen (Spannungen: „Keine Abweichung“), stellt die Sonderregel im Text aber als Gegensatz dar (Befund 1). Der Allsatz `vstg_grenze_unter_agesvg` ist echt (∀ über Anzeigegrund, Organ und Euro, hergeleitet aus der Funktion im VStG-Modul).

## Befunde

1. **Klasse 4, § 2 Abs 1 Satz 2, Strafe.lean:32, :185, Befundzeile „Das VStG ist enger als das AGesVG“, Annahme 1.** Der Text stellt die Sonderregel als Gegensatz und als „Lesart ohne Rechtssatz“ dar. Richtig: Sonderregel über den Vorbehalt des § 50 Abs 1 Satz 2 VStG; die Wortlautfrage entfällt oder wird auf die Frage verkleinert, ob neben dem Gesetz eine Verordnung nötig ist (der Text sagt dazu nichts, das AGesVG bestimmt den Tatbestand selbst). `ueber_vstg_grenze` besteht nur aus `decide`-Beispielen (kein Allsatz) und sollte `beispiele_vstg_grenze` heißen; der Allsatz wäre: Das VStG-Modul verneint jeden Betrag über 90 € auf dem Verordnungsweg, das AGesVG-Modul bejaht jeden bis 150 €.
2. **Klasse 4, Konkurrenz zu § 9 Abs 1 Z 1 VersG, Versammlung.lean:78–79, :89 (`beideVerhaeltnisNichtGeregelt`), Prosa Z. 31, 43.** „Regelt kein Text“ ist überzogen: § 22 Abs 2 VStG (NOR40147707) ordnet die Kumulation an; offen ist nur, ob sich die Strafdrohungen ausschließen (Spezialität, Konsumtion). Richtig: Name wie `beideVerletztAusschlussOffen`, Doc-Kommentar mit § 22 Abs 2 VStG. Die übrigen Konstruktoren und der Allsatz `konkurrenz_beide_allsatz` sind in Ordnung.
3. **Klasse 3, Gesetzeskopf.lean, Vollziehung.lean:89 (`zustaendig_verschieden`), :144 (`tageSeitInkrafttreten`), :153 (`anwendbar_ab_inkrafttreten`).** Gesetzeskopf ist ein Konstantenpaar mit Sätzen über die Konstanten, kein Modell; `anwendbar_ab_inkrafttreten` wiederholt die Definition (`:= h`); `tageSeitInkrafttreten` hat keinen Rechtsgehalt. Richtig: Kopf nur zitieren (`ohne_normtext`) oder Konstanten samt Sätzen streichen. `inkrafttreten_nicht_vor_kundmachung` (nur Jahresvergleich) ist schwach, aber echt.
4. **Klasse 3, § 3 Satz 2, Vollziehung.lean `einschreiten` (@key p3/t1/satz2).** Die Lesart „das AGesVG tritt an die Stelle ‚dieses Teils des SPG‘“ ist fest verdrahtet, als Annahme genannt, aber kein Satz zeigt den Unterschied. Richtig: Beispielsatz oder Lesart als Eingabe.
5. **Klasse 4, Parameternamen in Code-Schrift** in Wortlautfragen und Nicht-modelliert-Texten: Vollziehung.lean:52 (`lpdSicherheitsbehoerdeErsterInstanz`), :76; Versammlung.lean:33 (`lage`). Zusätzlich ordnet die Vollziehung-Prosa VfGH E4697/2019 § 3 zu; laut Normliste im RIS gehören zu §§ 3–5 nur E2000/2025 und E4003/2023.
6. **Klasse 3, `Ausnahmegrund.freieMeinungsaeusserung`, Verhuellungsverbot.lean:209.** Der Doc-Kommentar nennt den Vorbehalt aus E2000/2025 nicht (Art 10 EMRK steht einer Bestrafung nicht entgegen, wenn es von vornherein bloß um die Vereitelung der Identitätsfeststellung geht). Die Wertung bleibt Eingabe.

## Werkzeuge

* stellen --streng (5 Module): 6/6 Absätze, 10/10 Sätze, 0 Fehler, 0 Warnungen; @nicht-modelliert tragen (§ 1 Programmsätze, § 4 Vollziehungsklausel, § 0 `ohne_normtext`).
* hinweise: 0 Fehler, 0 Hinweise, 14 Rechtssatz-Zitate geprüft.
* mutiere: neuester Stand aus `~/scratch/mut/ag/` gelesen (nicht neu gemutet): Gesetzeskopf 6/6, Verhuellungsverbot 34/34 (5 ungültig), Strafe 25/25, Vollziehung 20/20, Versammlung 6/6 getötet; Restpunkte im Paketbericht begründet.

## Satz für Satz (Kurzfassung)

* § 0: Befund 3. § 1: in Ordnung.
* § 2 Abs 1 Satz 1 (Tatbestand, Rechtsfolge 15 000 Cent mit `≤`): in Ordnung. Satz 2: Befund 1 (Rechnung stimmt). Satz 3 (öffentlicher Ort, nicht ortsfeste Verkehrseinrichtungen vollständig): in Ordnung.
* § 2 Abs 2: sieben Gründe wie im Text, hinreichend, kein Umkehrschluss; VfGH E4697/2019 und E2000/2025 richtig wiedergegeben, als Lesart-Eingabe mit offen bei Divergenz (`tiermaske_lesarten`). VwGH Ro 2020/01/0006 J03–J06 wörtlich richtig.
* § 3 Satz 1 in Ordnung; Satz 2 Befund 4 (kein SPG-Modul zu § 86, „nur als Text“ richtig). §§ 4, 5 in Ordnung.
* Versammlung: Tatbestandsbrücke richtig, Allsätze echt; Befund 2.
* Webseite: `indizes` 41/02 wie im RIS-Kopf, Zuordnung über `stand_daten.indizes`, module.md mit 5 Zeilen; keine Detailseite (kleines Gesetz). Nicht gebaut.

## Eigene Mutanten

* `Strafe.lean:84` (`geldstrafeW`, Kopie unter `~/scratch/mut/ag-review/Strafe_m1.lean`): `geldstrafeZulaessig e cent` → `… e 0`: getötet (`strafe_tiermaske_offen`).

## Nicht geprüft

Gate, Vollbau, Negativkontrollen, Seitenbau; Beweise von Strafe und Versammlung im Einzelnen; geltender Wortlaut von § 86 SPG, § 9 VersG, § 22 VStG gegen das aktuelle RIS (nur Zwischenspeicher); LVwG- und EGMR-Entscheidungen; Gegenprobe Offenes Recht.
