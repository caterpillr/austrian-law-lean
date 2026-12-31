# Zweite Durchsicht: K-KBBG (§§ 3b, 14a, 14b, 15, 16a, 17a, 19a), Kärnten

Gelesen: Gesetzesstand im Zwischenspeicher, LKT40015028 (§ 14a alt), Übergangsbestimmungen. Keine RIS-/Netzabfrage, nichts gebaut
(Beispiele nur gelesen, nicht nachgerechnet). Schritt 1 (eigene Antworten) vor Lektüre der Funktionsrümpfe.
Klasse 1: falsches Ergebnis. 2: irreführend/fehlende Bedingung. 3: Genauigkeit. 4: Wortlaut/Randfall. **Klasse 1: keine.**

## Funde
1. **Klasse 2** (nahe 1), `Kinderschutz.lean`, `foerderungPflichtAbAlter`: unter vier Jahren sicheres `false` („Pflicht“).
   § 3b Abs 2: Kinder mit mangelnden Deutschkenntnissen „sind … von Beginn der Betreuung an … so zu fördern“; Abs 3 Satz 2: bei
   festgestelltem Bedarf (ab drei Jahren) „ist eine Sprachförderung … durchzuführen“. Ein Dreijähriger mit festgestelltem Bedarf
   ergibt `false`. Abs 1 sagt „jedenfalls ab … vier Jahren“ (Untergrenze, kein Umkehrschluss).
   Vorschlag: vor vier `offen` (`Wertung`) oder Eingabe `foerderbedarfFestgestellt` → `ja`; Abs 2 sonst offen.
2. **Klasse 2**, `Ausschluss.lean`, `ausschluss` mit `befristungZulaessig` (Korrektur zu Fund 4 des Vorberichts, unvollständig):
   Abs 3 deckelt „insgesamt“. `bisherigeTage = 34` ergibt `befristetGeboten`, und `befristungZulaessig 14 = true`: zusammen 48 Tage,
   obwohl das Modell selbst über 35 `offen` nennt (`bisherigeTage + 1` prüft nur einen weiteren Tag).
   Vorschlag: beantragte Dauer als Eingabe und `gesamtdauerGedeckt (bisherigeTage + dauer)`, oder Höchstrest `35 - bisherigeTage`
   im Ergebnis; Beispiel 34 + 14.
3. **Klasse 2**, `Kinderschutz.lean`, `ausserordentlicheMoeglich`: ohne Annahme oder außerhalb des Kindergartenjahres `nein`.
   § 3b Abs 4: „… kann dies durch eine außerordentliche Sprachstandsfeststellung festgestellt werden“ ist eine Befugnis, kein
   Verbot (AGENTS.md: „kann“; Schweigen ist nicht „nein“). Vorschlag: in diesen Fällen `offen`, Beispiel anpassen.
4. **Klasse 3**, `Jahr.lean` (Korrektur zu Fund 6, unvollständig): `krippeAlt` gilt nur für `ferienErfuellt` und
   `einladungRechtzeitig`. Art II Abs 4 LGBl 13/2023 („gelten … die bisherigen Bestimmungen“) trifft ebenso den neuen § 16a.
   `genugElternabende`, `entwicklungsgespraechPflicht`, `krankheitsmeldungPflicht`, `elternAufsichtZulaessig`,
   `informationspflichtErfuellt` haben weder Stichtag noch `krippeAlt`; der Kopf sagt aber „Die Funktionen geben für frühere Tage
   `offen` oder `none`“. Ebenso ohne Stichtag: `foerderungPflichtAbAlter`, `mittagessenPflicht`, `platzGenuegt`.
   Vorschlag: Satz auf „die Funktionen mit Datum“ einschränken und die übrigen samt Altkrippen als Annahme nennen.
5. **Klasse 3**, Köpfe aller Module und PRUEFBLATT (Zeile § 49): § 51c fehlt. Für Bildung und Betreuung in Kleingruppen gelten
   „§ 14, § 14a, § 14b, § 15 Abs. 2, § 16, § 16a …“ sinngemäß. `Jahr.lean` Befund 1 nennt nur Tagesmütter; „Nicht modelliert“
   setzt „eine Einrichtung nach § 1“ voraus, was Kleingruppen scheinbar ausschließt. Vorschlag: in den Befund aufnehmen.
6. **Klasse 3**, `Ausschluss.lean`, `Lage.bisherigeTage : Nat := 0`: stiller Tatsachen-Default in neuem Modul (AGENTS.md:
   Tatsachen sind Pflichtfelder). Vorschlag: Default streichen.
7. **Klasse 3**, `gesamtdauerGedeckt`: ≤ 35 ist `ja` und führt zu „geboten“, auch wenn der Urlaub nach § 23 Abs 3 lit b schon
   verbraucht ist. Die Lesart steht im Kopf, aber kein Satz oder Beispiel zeigt den Unterschied (AGENTS.md, offene Lesarten).
   Vorschlag: Eingabe verbrauchter Urlaubstage oder Beispiel zur Gegenlesart (`offen`).
8. **Klasse 3**, `Versorgung.lean`, `unbefristetBewilligung` (Folge der Korrektur zu Fund 9): `antragVorBetrieb = false` gibt `nein`.
   § 17a Abs 3a verlangt nur, dass „die Voraussetzungen des Abs. 3 weiter gegeben sind“; die Antragsfrist steht in Abs 2 und
   betrifft die Erprobungsbewilligung. Vorschlag: in Abs 3a nur die Merkmale des Abs 3 (ohne `antragVorBetrieb`) prüfen.
9. **Klasse 4**, `meldungRechtzeitig`: Meldung vor der Mahnung (auch Jahre davor) ergibt `ja`. Unmögliche Eingabe abfangen
   (`offen`); der Vorbericht hat das bewusst belassen.

## Stimmt
* Fragen: alle sieben im Ergebnis wie meine eigenen Antworten.
* § 14a Abs 1 bis 4 wortgleich mit LKT40015028; Abs 5 alt ohne Frist. Geltungsbeginn 9. 10. 2020.
* `ersterAnspruch` (1./2. 9.), 20 Stunden an vier Tagen, Mittagessen ab 13:01, 31. 3./15. 5., drei Monate, Fortbildung 10/10/4,
  Fünfjahresplan; §§ 3b, 14b, 19a ohne weitere Übergangsregel, die ein Ergebnis ändert.
* Korrekturen zu Fund 1, 2, 3, 7, 8, 10, 11 des Vorberichts halten (10 mit Fund 9 oben).
* PRUEFBLATT „ohne Wirkung“: §§ 2, 14, 18 nachgelesen, keine Wirkung auf die Ergebnisse (§ 2 nur als Wertung in § 17a Abs 3).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `Kinderschutz.foerderungPflichtAbAlter` liefert eine `Wertung`: unter vier ohne festgestellten Bedarf `offen`, mit Bedarf `ja` (neue Eingabe `bedarfFestgestellt`). |
| 2 | `Ausschluss.befristungZulaessig` rechnet im Pflichtjahr die bisherigen Tage mit; über 35 insgesamt `offen`. |
| 3 | `Kinderschutz.ausserordentlicheMoeglich`: außerhalb der genannten Lage `offen` statt `nein`. |
| 4 | `KKBBG/Jahr.lean`: Satz auf die Funktionen mit Datum eingeschränkt, die Annahme der übrigen genannt. |
| 5 | § 51c im Befund von `KKBBG/Jahr.lean` genannt. |
| 6 | Voreinstellung bei `Ausschluss.Lage.bisherigeTage` gestrichen. |
| 7 | Beispiel zur Gegenlesart beim verbrauchten Urlaub ergänzt. |
| 8 | `Versorgung.unbefristetBewilligung` verlangt den Antrag vor Betriebsaufnahme nicht mehr. |
| 9 | `Ausschluss.meldungRechtzeitig`: Meldung vor der Mahnung ist `offen`. |
