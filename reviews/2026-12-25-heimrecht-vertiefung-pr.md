# Review: Heimrecht Tirol (THPG), Wien (WWPG), Kärnten (K-HG), Gegenprüfung vor dem Beitrag (25. 12. 2026)

Zweistufig: erst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann Vergleich mit den Modulen. Kein Lean-Build.
Gelesen: die Gesamtfassungen der drei Gesetze, die gespeicherten früheren Fassungen und gezielt über das RIS die Fassungen der
§§ 7, 9 und 24 THPG zu früheren Stichtagen. Keine Rechtsauskunft.

## Klasse 1

Keine verdrehte Ungleichung und keine falsche Rundungsrichtung gefunden.

## Klasse 2: Widerspruch zum Rechtstext

1. `AustrianLawLean/TirHPG/Betrieb.lean`, `rundfunkInternetAb` (Z. 145), `genannteZugaenge` (Z. 149), `internet_erst_ab_mai_2025`
   (Z. 154), Abschnitt „Geltungsbeginn“ (Z. 38): Rundfunk und Internet stehen in § 7 Abs 7 lit e THPG nicht erst seit dem
   10. Mai 2025. Die Fassung `LTI40051087` (ab 1. September 2024) lautet schon „Zugang zu einem Telefon, zum Rundfunk (Hörfunk und
   Fernsehen) und zum Internet haben“ (abgefragt zu den Stichtagen 1. 9. 2024 und 15. 1. 2025). Der bewiesene Satz
   `genannteZugaenge ⟨2025,5,9⟩ = some (true, false)` ist falsch.
   Vorschlag: Datum 1. September 2024, Satz an den Tagen 31. 8. und 1. 9. 2024, Name `internet_erst_ab_september_2024`.
2. `TirHPG/Betrieb.lean`, Kopf Z. 9 f.: „§ 7 `LTI40015257` (1. 7. 2005 bis 9. 5. 2025), § 9 `LTI40015259` (1. 7. 2005 bis
   5. 5. 2025)“. Beide Fassungen endeten laut RIS am 31. August 2024. Dazwischen galten `LTI40051087` (§ 7) und `LTI40051089` (§ 9).
   Vorschlag: Zeiträume berichtigen, die beiden Zwischenfassungen nennen (auch im Prüfblatt: sie wurden nicht gelesen).
3. `TirHPG/Hilfeleistung.lean`, `persoenlichKreis` (Z. 159), `persoenlichErfasst` (Z. 171): `oesterreich := false`,
   `gleichgestellt := .ja`, Hauptwohnsitz in Tirol ergibt `.ja`. § 19 Abs 3 THPG schließt Gleichgestellte aus: lit a bis c
   (etwa Unionsbürger ohne Erwerbstätigkeit in den ersten drei Monaten), lit d (Grundversorgung), lit e (Touristen). „Nicht
   modelliert“ darf nicht als sicheres Ja erscheinen. Vorschlag: Eingabe `ausgeschlossen : Wertung` (Abs 3) für Nicht-Österreicher,
   Voreinstellung keine, mit Satz für beide Richtungen. Nebenbei: § 19 hat keinen Abs 4, „Nicht modelliert“ (Z. 75) nennt ihn.

## Klasse 3: überzogen oder Bedingung fehlt

4. `TirHPG/Hilfeleistung.lean`, `eigenmittelEinzusetzen` (Z. 264), Befund Z. 67 „keine Eigenmittel“: § 26 Abs 2 schließt nur
   §§ 27 bis 29 aus. § 17 Abs 2 (Hilfe nur, soweit der Bedarf nicht durch eigene Mittel gedeckt ist) bleibt für alle
   Hilfeleistungen, und § 44 Abs 5 sieht Selbstbehalte für die mobile Pflege vor. `some false` liest sich als „keine Eigenmittel“.
   Vorschlag: Befund und Docstring auf „§ 27 gilt nicht“ beschränken, §§ 17 Abs 2 und 44 Abs 5 nennen.
5. `Fragen/HeimeVertiefung.lean`, `frage_kinder` (Z. 50): „Muss ich als sein Kind die Kosten ersetzen?“ wird mit „Nein“ beantwortet.
   § 34 Abs 3 schließt den Kostenersatz aus, § 35 Abs 1 aber nur den Übergang gesetzlicher Unterhaltsansprüche. Andere Ansprüche
   des Vaters gegen das Kind (etwa aus einem Übergabsvertrag) kann das Land übernehmen; das Modell selbst liefert
   `geht_ueber .stationaerePflege true .kind false … = some true`. Vorschlag: in der Antwort nennen und den Satz um diesen
   Fall ergänzen; „nicht um Ihren eigenen Vertrag“ sagt das nicht verständlich.
6. `frage_verjaehrung` (Z. 56): „Kosten … zurückfordern“ umfasst auch die Rückerstattung nach § 31, für die § 36 nicht gilt
   (nur §§ 33 und 34). Die Frage nennt kein Bundesland, die Antwort beginnt mit „Offen nur, wenn“ und ist keine der Formen
   Ja, Nein, Offen. Vorschlag: „Bis wann kann das Land Tirol Kostenersatz (§§ 33, 34) … verlangen?“ und „Ohne Hemmung bis …“.
7. `frage_fuenfzig` (Z. 72): § 5 Abs 1 WWPG spricht von „Heimen für mehr als 50 Bewohner“, also von der Bestimmung des Heims, nicht
   vom Belegstand. „Hat genau 50 Bewohner … Nein“ stimmt nicht für ein Heim mit 60 Plätzen, das derzeit 50 Bewohner hat.
   Vorschlag: „ist für 50 Bewohner bestimmt“ (in Tirol steht diese Lesart schon als Annahme 4).
8. `KtnHG/Bewohner.lean`, `tariferhoehungRechtzeitig` (Z. 68), `annehmenNachVertrag` (Z. 99), `frage_tarif`, `frage_mitarbeiterin`:
   § 16 Abs 11 K-HG erlaubt der Landesregierung, auf Antrag von einzelnen Verpflichtungen nach § 6 Abs 2 und 3 abzusehen. Das fehlt
   in Annahmen und „Nicht modelliert“; das sichere „Nein“ gilt nur ohne solche Nachsicht. Vorschlag: als Annahme nennen, in den zwei
   Antworten kurz erwähnen.

## Klasse 4: Prosa

9. `frage_antrag_zu_spaet`, `frage_verzicht`, `frage_statistik` und `frage_verjaehrung`: Die Frage nennt teils kein Bundesland
   (Antrag, Verzicht, Verjährung).
10. `TirHPG/Hilfeleistung.lean`, `antragRechtzeitig`: Mit `bestellung` gilt auch ein Antrag vor der Bestellung als „ab der
    Bestellung“ rechtzeitig, selbst wenn er nach den sechs Monaten ab Aufnahme liegt. Lit b spricht von der Frist „ab der
    Bestellung“; Lesart nennen.

## Stichproben

* §§ 8, 13 und 29 THPG (im Prüfblatt als ohne Rechenregel geführt) selbst gelesen: zutreffend (§ 8 nur Amtsdauer und Organisation).
* Judikatur wiederholt: Lvwg ‚Kärntner Heimgesetz‘, 0 Treffer.
* Die Erledigung des früheren Reviews (`reviews/2026-12-25-heimrecht-vertiefung.md`) ist an den geprüften Stellen umgesetzt
  (Stufe 0, Gleichstellung als Wertung, Anzeigefrist offen, Stichtage, § 17 Abs 6 WWPG, § 24 Abs 2 THPG). Zu Fund 5 dort: Die
  Umformung auf „nur genannt“ ließ das falsche Datum stehen (hier Fund 1); zu Fund 2: § 19 Abs 3 blieb offen (hier Fund 3).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Am RIS geprüft: `rundfunkInternetAb` ist der 1. September 2024, Satz und Kopf angepasst (`internet_erst_ab_september_2024`). |
| 2 | Fassungsdaten im Kopf von `TirHPG/Betrieb.lean` berichtigt, `LTI40051087` und `LTI40051089` genannt. |
| 3 | `persoenlichKreis` hat die Wertung `ausgeschlossen` (§ 19 Abs 3); der Hinweis auf einen Abs 4 ist gestrichen. |
| 4 | Doc-Kommentar von `eigenmittelEinzusetzen` und Befund im Kopf auf §§ 27 bis 29 eingeschränkt, § 17 Abs 2 und § 44 Abs 5 genannt. |
| 5, 6 | Antworten von `frage_kinder` und `frage_verjaehrung` ergänzt (§ 35, § 31, Land Tirol). |
| 7 | `frage_fuenfzig` sagt, dass es um die Bestimmung des Heims geht. |
| 8 | Nachsicht nach § 16 Abs 11 K-HG im Modulkopf und in beiden Antworten als Annahme. |
| 9 | Bundesland in den Fragen ergänzt. |
| 10 | Lesart im Doc-Kommentar von `antragRechtzeitig` genannt. |
