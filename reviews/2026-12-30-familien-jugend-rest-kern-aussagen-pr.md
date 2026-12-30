# Review der Lean-Aussagen: familien-jugend-rest-kern

Geprüft: `WrTBG/Gesetz`, `BgldJFG/Gesetz`, `VbgFFG/Gesetz`, `Fragen/FamilieJugendRest` (nur die Aussagen in Lean, nicht die
Rechtslesart; ohne Build, ohne RIS). Klassen: 1 falsche oder irreführende Aussage, 2 Beleg oder Modell unzureichend, 3 Kleinigkeit.

Keine Voraussetzung eines Satzes ist unerfüllbar. Keine `Wertung` wird still auf `Bool` gelegt; `.offen` läuft richtig durch.
`@key`-Marken gibt es nicht (nichts zu prüfen).

## Klasse 1

1. `Fragen.frage_fjr_wien_insolvenz`: Der Satz setzt `gefaehrdet = .ja`. Damit ist das Ergebnis auch ohne Insolvenz `nein`; er
   gälte ebenso, wenn `bewilligung` die Insolvenz gar nicht läse. Die Antwort („schließt aus, der Rest spielt keine Rolle“) ist
   so nicht belegt.
   Behebung: `bewilligungAm ⟨2026,6,1⟩ true .nein .ja = .nein ∧ bewilligungAm ⟨2026,6,1⟩ false .nein .ja = .ja`.

## Klasse 2

2. Alle drei Module: Kein Satz ist mehr als das Entfalten einer Definition (`wrTBG_verwandt_schlaegt_offen`,
   `wrTBG_insolvenz_nein`, `jfg_altersgrenze_nein`, `jfg_unter_halb_nicht_beschlussfaehig`, `vbg_familie_ohne_kind_nein`,
   `vbg_vorrang_nie_nein`). Sie stehen als Schlüsselsätze in der Modultabelle und sind nicht als solche gekennzeichnet
   (AGENTS.md 2.2 und 3.2). Behebung: je Modul einen echten Satz, z. B. `Monoton` für `bewilligung` und `familie`, `anzeigepflicht`
   monoton in `ende`, `jfg`-Altersgrenze monoton im Stichtag; die übrigen als „ausgewiesen“ kennzeichnen.
3. `BgldJFG`, Befund 2 („nur bei Stimmengleichheit vom Vorsitz abhängig“, `beschluss`): kein Satz, nur drei Beispiele.
   Behebung: `ja ≠ nein → beschluss ja nein true = beschluss ja nein false` und `beschluss n n true ≠ beschluss n n false`.
4. `BgldJFG`, Befund 1 (die Lesarten trennen sich genau im Jahr nach dem 30. Geburtstag): Die zwei Lesarten sind nicht
   definiert, bewiesen ist nur der Ast ab 31. Behebung: beide Lesarten definieren und zeigen, dass sie genau bei
   `lebensalter = 30` verschieden sind und `altersgrenze` genau dort `.offen` ist.
5. `WrTBG`, Befund 1 („Eine feststehende Tatsache schlägt eine offene Wertung“): Bewiesen nur für die Verwandtschaft, und auch
   das nur bei `wkgg = schulisch = imAuftragWien = false`. Behebung: ein Satz mit der Disjunktion aller Ausschlüsse (kein Entgelt,
   ausgenommene Person, WKGG, schulisch ohne Auftrag, Alter ≥ 16) als Voraussetzung.
6. `WrTBG`, Befund 2 (nach dem 31. Oktober keine Frist): nur ein Beispiel. Behebung: Allsatz über `sprachstandFrist`
   (Alter 4, ab 10. 12. 2022, Monat 11/12 oder 1–8 → `.offen`).
7. `sprachstandFrist` und `frage_fjr_wien_sprachstand`: Die Frage fragt nach dem 2. November und antwortet „Offen“, der Satz
   beweist aber hart `.bis ⟨2026,10,31⟩` (ein Samstag). Die Verschiebung steht nicht im Modulkopf und nicht im Modell.
   Behebung: nach AGENTS.md (Fristen) das Ende als offen zwischen 31. 10. und 2. 11. führen, oder die Frage auf den 31. Oktober
   beschränken und die fehlende Verschiebung als Annahme im Modul nennen.
8. `anzeigepflicht`: Bei geklemmtem Monatsende kippt es einen Tag zu früh: Beginn 31. 12. 2025, Ende 28. 2. 2026 gibt `true`,
   denn `plusMonate` klemmt auf den 28. 2., und nach der Lesart „beide Tage zählen“ sind das erst zwei Monate. Behebung: bei
   geklemmtem Tag `lt` statt `le` (oder `offen`), mit Beispiel.

## Klasse 3

9. `anzeigepflicht`: `ende < beginn` gibt still `false`; abfangen oder als Annahme nennen.
10. `sprachstandFrist`: „erstmals“ und „Kindergruppe“ sind stillschweigend erfüllt; im Docstring als Annahme nennen.
11. `hoechststrafeCent` und Kopf („beträgt seit 1. 1. 2002“): Frühere Fassungen des § 8 sind laut Docstring nicht verglichen;
    der Kopfsatz sagt mehr. Kopf entsprechend einschränken.
12. `frage_fjr_bgld_jfg_dreissig`: „Ob der Tag des 30. Geburtstags noch dazugehört“ ist zu eng; offen ist nach dem Modell das
    ganze Jahr ab diesem Tag.
13. `frage_fjr_wien_sechzehn`: Der Satz über „die anderen Kinder“ wird nicht gerechnet (harmlos, sonst streichen).

## Erledigung

1 (Insolvenzfrage) behoben: die Frage zeigt beide Fälle. 2: neue Sätze `wrTBG_ausschluss_schlaegt_offen` und `jfg_vorsitz_nur_bei_gleichstand`;
entfaltende Sätze als ausgewiesen gekennzeichnet (Vorarlberg hat nur solche). 3 behoben. 4 bis 6: Befunde eingeschränkt, keine neuen Sätze
zu den Lesarten. 7 und 8 behoben (siehe das andere Review). Klasse 3: offen.
