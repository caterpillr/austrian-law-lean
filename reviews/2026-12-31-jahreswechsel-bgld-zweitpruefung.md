# Review: Burgenland 2027, zweite Gegenprüfung (Bgld. GvG, §§ 22j und 22k Bgld. RPG 2019)

**K1: 1 · K2: 1 · K3: 1 · K4: 5**

Inoffiziell, keine Rechtsauskunft. Gegen die RIS-Texte im Zwischenspeicher gelesen; nichts gebaut, die Ergebnisse sind von Hand ausgewertet.

## Antworten aus Schritt 1 (Gesetzestext, Fragen, Signaturen)

Asylantrag offen: ja, unter den Voraussetzungen der §§ 3 und 4, nicht während Anhaltung oder Ausreise. Norwegen: nein. Meldung nach einer Woche: zu spät. Vier Tage weg: Kürzung möglich. Unbefugtes Betreten: strafbar bis 500 Euro. Kleines Rechenzentrum mit Vermietung: Standort nötig. Eigener Serverraum: frei nur, wenn der Hauptzweck des Betriebs weder Rechenzentrumsleistungen noch vergleichbare IT-Dienstleistungen sind (hier erste Abweichung). Aufteilen: zusammenhängende Anlagen werden addiert. Gegenfall gesucht: bestehendes großes Rechenzentrum ohne Standortverordnung und ohne Änderung; § 22j Abs 1 erfasst es nicht, der Flächenwidmungsplan bleibt maßgeblich (Abweichung, K1).

## K1

**K1-1 `AustrianLawLean/BgldRPG/Rechenzentren.lean`, `widmungHindertNicht`: `nein` für den großen Bestand.** Der zweite Zweig ist `und (nicht erforderlich) (if gross kw then nein else planErlaubt)`. Für `kw ≥ 10000`, nicht festgelegt, `erforderlich = nein` (unveränderter Bestand, `standortErforderlich … nein …`) und `planErlaubt = ja` ergibt das `nein`: `widmungHindertNicht ⟨2027,1,1⟩ 20000 false nein ja = nein`. § 22j Abs 1 verlangt den Standort nur für „Errichtung […] sowie deren wesentliche Erweiterung oder wesentliche Änderung der Nutzung“; Abs 10 setzt den Vorrang der Verordnung voraus, dass es eine gibt. Der Docstring sagt selbst: ohne erforderliche Festlegung „entscheidet der Plan“. Bei `erforderlich = offen` kommt ebenso `nein` statt `offen` heraus.
Vorschlag: zweiten Zweig auf `und (nicht erforderlich) planErlaubt` kürzen; Beispiel `widmungHindertNicht ⟨2027,1,1⟩ 20000 false nein ja = ja` ergänzen (die vorhandenen Beispiele bleiben richtig).

## K2

**K2-1 `AustrianLawLean/Fragen/RechenzentrenBgld.lean`, `frage_serverraum`: IT-Dienstleister fehlen.** Die Antwort sagt „Nein, wenn […] dessen Hauptzweck nicht Rechenleistung ist“. § 22j Abs 2 Z 1: „nicht in der Bereitstellung von Rechenzentrumsleistungen oder vergleichbaren Dienstleistungen der Informationstechnologie liegt“. Ein Hosting- oder Software-Dienst liest aus der Antwort, sein Serverraum sei frei.
Vorschlag: „dessen Hauptzweck nicht darin liegt, Rechenzentrumsleistungen oder vergleichbare IT-Dienstleistungen anzubieten“. Im Docstring von `ausgenommen` und im Befund `klein_braucht_standort` dieselbe Wendung.

## K3

**K3-1 `Rechenzentren.lean`, Befund „Teilen hilft nicht (`teile_zaehlen_zusammen`)“ und `frage_teilen`.** `bezugsleistung` ist `List.sum`; der Satz rechnet nur 6000 + 4000. „Räumlich und funktionell zusammenhängend“ und die Unbeachtlichkeit der Rechtsträger sind nicht bewiesen, sondern vorausgesetzt. Vorschlag: im Befund sagen, dass der Zusammenhang Voraussetzung der Liste ist und der Satz nur die Addition zeigt.

## K4

1. `Grundversorgung2027.lean`, Kopf „Geltungsbeginn“: „antworten vor dem 1. Jänner 2027 `offen` bzw. `none`“ gilt nicht für `kuerzungZulaessig`: `und offen (ofBool false) …` ergibt 2026 ohne Parteiengehör `nein`. Vorschlag: `if vorher tag then offen else …`.
2. `einbehalt_nie_ueber_schuld` ist `Nat.min_le_left`, also nur die entfaltete Definition, steht aber als Schlüsselsatz in der Zeile `-- Modultabelle:` (AGENTS.md). Vorschlag: aus der Zeile nehmen (etwa `lit_e_offen`) und im Docstring ausweisen.
3. `Fragen/GrundversorgungBgld2027.lean` `frage_asylwerber_2027`: „Ja, wenn …“ nennt Anhaltung und Verlassen des Bundesgebiets nicht (§ 4 Abs 4 und 5). Vorschlag: „und Sie nicht angehalten werden oder ausgereist sind“.
4. `Rechenzentren.lean` `bewilligungGesperrt`: Der Docstring fragt „Darf eine … Bewilligung erteilt werden?“, `ja` heißt aber „gesperrt“. Vorschlag: „Ist die Bewilligung gesperrt?“.
5. `LandesAbg/Verwaltungsabgaben.lean`, Befund Burgenland: Nach dem neuen Satz zur Anlage 1 ab 2027 stehen „8,90 und 9,70 Euro“ weiter ohne Jahr. Vorschlag: „Bis 31. Dezember 2026 haben …“.

## Stichproben

- Zitate der Köpfe und Befunde zu §§ 3 bis 8, 10b, 15 bis 18, 22, 22j: keine Abweichung gefunden. § 59 Abs 19 und Geltungsbeginn 22. Dezember 2026 bestätigt.
- Grenztage (vier Monate, drei Werktage 13./14. 1. 2027, sechs Monate, 16. Geburtstag, drei Wochen, zwei Jahre) stimmen.
- Zeile auf der Übersicht Meldepflichten entspricht § 5 Abs 1 Z 2; sie ist jetzt vorhanden (der Vermerk „offen“ im ersten Review, K3-2, ist überholt).
- „Ohne Wirkung“ nachgelesen: § 2 und § 9 (nur Arbeitsangebote, Einverständnis bei Abs 1 Z 2 und Abs 2) sowie § 11 (im Prüfblatt zutreffend als ergebnisrelevant und nicht modelliert geführt).
- VwGH-Abfrage „Bgld LBetreuG“ wiederholt: 8 Rechtssätze, wie angegeben.

## Erledigung

* K1-1 behoben: `widmungHindertNicht` verlangt für den Bestand ohne Standortpflicht nur noch den Plan; Beispiel mit 20 MW ergänzt.
* K2-1 behoben: Frage und Antwort nennen auch ‚vergleichbare IT-Dienstleistungen‘.
* K3-1 behoben: Befund sagt, dass der Zusammenhang Voraussetzung der Liste ist.
* K4 1 bis 5 behoben (`kuerzungZulaessig` vor 2027 `offen`, Schlüsselsatz ersetzt und ausgewiesen, Frage ergänzt, Jahresangabe im Tarifbefund); K4-4 durch den Docstring von `bewilligungGesperrt` behoben.
