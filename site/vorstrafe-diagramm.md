# Vorstrafe: Wann ist sie getilgt, und muss ich sie angeben?

[← Beschuldigt oder Opfer](beschuldigt-diagramme.md)

Eine Verurteilung durch ein Strafgericht wird nach einer Frist „getilgt“. Danach gelten Sie als unbescholten, wenn kein anderes Urteil offen ist, und müssen sie in Österreich nicht mehr angeben. Die Bäume folgen dem Tilgungsgesetz (§§ 1 bis 7) und § 10 Strafregistergesetz, Stand 30. Dezember 2026.

<!-- SVG:vorstrafe-eingang|Entscheidungsbaum: Ist es eine Vorstrafe, und kann sie getilgt werden? -->

<!-- SVG:vorstrafe-beginn|Entscheidungsbaum: Wann beginnt die Tilgungsfrist? -->

<!-- SVG:vorstrafe-dauer|Entscheidungsbaum: Verlängert eine Sexualstraftat die Tilgungsfrist? -->

<!-- SVG:vorstrafe-grundfrist|Entscheidungsbaum: Wie lang ist die Grundfrist bei einem Urteil? -->

<!-- SVG:vorstrafe-mehrere|Entscheidungsbaum: Was gilt bei mehreren Urteilen? -->

<!-- SVG:vorstrafe-bescheinigung|Entscheidungsbaum: Steht die Vorstrafe in der Strafregisterbescheinigung? -->

<!-- SVG:vorstrafe-beschraenkung|Entscheidungsbaum: Gibt es nur beschränkte Auskunft? -->

<!-- SVG:vorstrafe-angeben|Entscheidungsbaum: Muss ich die Vorstrafe angeben? -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Was Sie wissen sollten

* **Drei Dinge sind nicht dasselbe:** Getilgt (dann müssen Sie in Österreich nichts angeben; ausländische Behörden fragen nach ihrem eigenen Recht, etwa bei Einreise oder Visum), nur beschränkte Auskunft (die normale Bescheinigung zeigt es nicht, das Urteil gibt es aber noch) und die besondere Bescheinigung für Arbeit mit Kindern oder Pflege (dort gilt die Beschränkung nicht).
* **Bürgerinnen und Bürger anderer EU-Staaten und des Vereinigten Königreichs** können zur Bescheinigung auch eine Auskunft ihres Herkunftsstaats verlangen (§ 10a Strafregistergesetz). Für sie gilt das Verbot, getilgte Urteile zu nennen, nicht (§ 1 Abs 5 TilgG): Sie kann ein Urteil noch enthalten, das hier getilgt ist.
* **Eine leere Bescheinigung heißt nicht „getilgt“.** Sie kann nur beschränkt sein.
* **Unbescholten** sind Sie erst, wenn alle Ihre Urteile getilgt sind.
* **Die Frist läuft erst, wenn alles erledigt ist.** Bei einer ganz bedingten Strafe ohne Widerruf zählt die Frist ab der Rechtskraft, bei bedingter Entlassung ab der Entlassung. Ist nur ein Teil der Strafe bedingt, muss zuerst der unbedingte Teil erledigt sein. Erledigt ist eine Strafe auch, wenn sie durch gemeinnützige Leistung abgearbeitet oder wegen Verjährung nicht mehr vollstreckbar ist; ob das so ist, sagt Ihnen das Gericht.
* **Unterbringung:** Eine eigene Verurteilung ist die Unterbringung nur, wenn sie ohne Strafe angeordnet wurde, weil die Person zurechnungsunfähig war (§ 21 Abs. 1 Strafgesetzbuch). Wurde neben einer Unterbringung eine Strafe verhängt, zählt die Strafe.
* **Alte Urteile:** Die besonderen Regeln für Sexualstraftaten (längere Frist, keine Tilgung bei mehr als 5 Jahren) gelten nur für Urteile, die ab dem 1. Juni 2009 ausgesprochen wurden. Lebenslange Strafen werden nie getilgt.
* **Mehrere Urteile, eines davon wegen einer Sexualstraftat:** Die längere Frist des Sexualurteils hält die anderen Urteile nicht auf (§ 4 Abs. 4a). Ob sonst alle nur gemeinsam getilgt werden, sagt das Gesetz nicht klar. Rechnen Sie vorsichtshalber mit der gemeinsamen Tilgung. Mehrere Sexualurteile sollen nach den Erläuterungen zum Gesetz nicht jedes für sich laufen.
* **Getilgt heißt nicht vergessen:** Prüft eine Behörde, wie Sie sich in Zukunft verhalten werden, darf sie nach der Rechtsprechung das frühere Verhalten noch berücksichtigen, etwa im Fremdenrecht (VwGH Ra 2021/21/0071) oder im Waffenrecht (VwGH 91/01/0026).
* **Besondere Bescheinigung beantragen:** Legen Sie dem Antrag die schriftliche Aufforderung bei, die Sie vom Arbeitgeber oder Verein bekommen haben.
* **Fragt ein Arbeitgeber nach:** Ob er fragen darf, regelt nicht das Tilgungsgesetz. Sagen Sie nichts Falsches und lassen Sie sich vorher beraten, etwa bei der Arbeiterkammer.

## Nicht im Baum

Geldbußen gegen Firmen nach dem Verbandsverantwortlichkeitsgesetz, die Löschung ausländischer Einträge nach Mitteilung des Urteilsstaates, Auskünfte an andere Staaten (§§ 9b und 10a Strafregistergesetz) und Angabepflichten aus anderen Gesetzen.

## Was bewiesen ist

Die Jahre im dritten und vierten Bild sind die Fristen des [Modells](AustrianLawLean/TilgG/Tilgungsfrist.lean), außer wenn zugleich eine Unterbringung und ein Schuldspruch ohne Strafe vorliegen. Das erste Bild sagt „wird nicht getilgt“ genau dann, wenn eine Verurteilung im Modell untilgbar ist. Sagt das zweite Bild „läuft noch nicht“, hat die Frist im Modell nicht begonnen. Bei genau einem Urteil stimmen das sechste und siebte Bild mit der [Auskunftsregel](AustrianLawLean/TilgG/Auskunft.lean) überein, und das achte folgt der Angabepflicht. Ohne Modell sind die Fragen, ob ein Urteil aus dem Ausland ist, ob es eine besondere Bescheinigung braucht, sowie die Fragen des fünften Bildes. Die Sätze dazu stehen in [DiagrammTilgung](AustrianLawLean/TilgG/DiagrammTilgung.lean). Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben.
