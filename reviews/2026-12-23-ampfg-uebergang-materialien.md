# Review: AMPFG § 11 Abs 6, Materialien zu den nicht genannten Jahren (23. 12. 2026)

Unabhängige Gegenprüfung: zuerst eigene Lösung nur aus `NOR40280212`, `NOR40227682`, `NOR40257466`, dann Vergleich mit den Änderungen in
`AustrianLawLean/AMPFG/Arbeitslosenversicherung.lean` und `AustrianLawLean/Fragen/Arbeitslosenversicherung.lean`. Materialien: ErläutRV 523 und
AB 561 BlgNR 28. GP (Textfassungen). Kein Lean-Build, keine RIS-Abfragen.

## Vergleich der Antworten

Keine Abweichung (Klasse 1: keine). Teilzeit, bestehend, zweite Stufe, 2030: 2,95 vH (der Text nennt kein Jahr, § 2a ist außer Kraft;
Lesart). Voller Satz, bestehend: Stufe 1 ab 2032, Stufe 2 ab 2030, Stufe 3 ab 2028; neu: 2029, 2028, 2027. Nach § 3 AlVG Versicherte 2027:
5,9 vH ohne Minderung, weil § 2a Abs 5 nicht weitergilt. Das entspricht `ersteVollJahr`, `voller_satz_gdw`, `materialien_unterste_stufe`,
`frage_teilzeit_2030` und `beitragSelbstJahr`. Alle Zitate in ‚…‘ stehen wörtlich (ohne Silbentrennung) in den Materialien, die Fundstellen
(ErläutRV zu Art 66 Z 4, AB zu Art 66 Z 5) stimmen. Die Stichjahre in `PRUEFBLATT.md` stimmen.

## Funde

1. **Klasse 3, Gate:** `site/module.md` ist nicht neu erzeugt. Die Zeile `-- Modultabelle:` nennt jetzt `voller_satz_gdw` und
   `materialien_unterste_stufe`; `python3 tools/module_erzeugen.py --pruefen` endet mit Exit 1. Vorschlag: `python3 tools/module_erzeugen.py`.
2. **Klasse 4, Annahme (8):** „Zu § 2a Abs 5 und zu den nach § 3 AlVG Versicherten wurde nichts gefunden“ ist zu weit. AB 561 nennt die
   freiwillige Versicherung der Selbständigen (zu Art 68, § 3 Abs 1 AlVG, Altersgrenze). Das betrifft nicht die Staffel. Vorschlag: „Zur
   Staffel nach § 2a Abs 5 für die nach § 3 AlVG Versicherten …“.
3. **Klasse 4, `voller_satz_gdw` (und `ersteVollJahr`):** „für jede Lage, jede Stufe“ gilt nur für die übrigen Versicherten. Lehrlinge zahlen
   höchstens 1,15 vH (§ 11 Abs 6 letzter Satz), nie 2,95. Der Docstring sagt das nicht; Annahme (10) nennt nur die Sprungstellen-Sätze.
   Vorschlag: „(übrige Versicherte, nicht Lehrlinge)“.
4. **Klasse 4, Annahme (7):** „für die übrigen Stufen ist die Lesart aus dem genannten Zweck … gefolgert“ lässt einen Beleg liegen: Für neue
   Dienstverhältnisse sagt AB 561, der verminderte Beitrag gelte für Z 2 ‚noch für das Jahr 2027‘ (für Z 1 2027 und 2028). Das spricht neben
   dem Zweck für das Ende der Minderung, auch wenn das Wort „voll“ nicht fällt. Keine Überbehauptung.

## Außerhalb der Änderung (Hinweis)

* Klasse 3, schon vorher so: § 11 Abs 6 spricht vom „zum 31. Dezember 2026 geltende[n] Beitragssatz“. Man kann das auch so lesen, dass die
  Stufe einer Person am Stichtag festgehalten wird. Das Modell bestimmt die Stufe in jedem Jahr aus der Beitragsgrundlage (`beitragDn`); in
  den gelesenen Annahmen steht diese Lesart nicht.
* `/tmp/ampfg-uebergang-materialien.diff` enthält auch die Löschung von `AustrianLawLean/Fragen/CampingplatzWeitere.lean`. Im Arbeitsbaum ist
  nichts gelöscht: Der Diff läuft offenbar gegen ein neueres `upstream/main`. Er darf so nicht als Patch angewendet werden.

## Nicht geprüft

ME 116, AAA 49, AB 563, AA 80, AA 81 und der Beschluss des Nationalrates (nicht im Arbeitsverzeichnis); die Angabe in `PRUEFBLATT.md` zu
§ 10 Abs 87; die VwGH-Abfrage; Lean-Beweise (kein Build).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (`site/module.md` veraltet) | mit dem Integrationsschritt neu erzeugt (`tools/module_erzeugen.py`) |
| 2 (Annahme (8) zu weit) | auf „zur Staffel der nach § 3 AlVG Versicherten“ eingeschränkt |
| 3 (Lehrlinge) | in den Docstrings von `ersteVollJahr` und `voller_satz_gdw` genannt |
| 4 (AB 561 als Stütze) | in Annahme (7) ergänzt |
