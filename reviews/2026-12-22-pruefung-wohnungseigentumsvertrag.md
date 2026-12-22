# Prüfung 13: Wohnungseigentumsvertrag (22. 12. 2026)

## Umfang

* `AustrianLawLean/Pruefungen/Wohnungseigentumsvertrag.lean`: Entwurf (`Entwurf`), Prüfer (`pruefe`), Bericht,
  Muster ohne Mangel, Entwurf mit Mängeln, Gegenbeispiel je Mangelart.
* `AustrianLawLean/WrBO/KurzfristigeVermietung.lean`: §§ 7a Abs 3, 119 Abs 2a, 129 Abs 1a BO für Wien.
* `AustrianLawLean/WEG/Verwaltervertrag.lean`: RS0013769 im Kopf ergänzt (keine Codeänderung).
* `AustrianLawLean/Fragen/Wohnungseigentum.lean`: Frage `airbnb_eigentumswohnung`.
* Webseite: `site/pruefungen/wohnungseigentumsvertrag.md`, Eintrag in `site/pruefungen.json` (Nummer 13), Link von der
  Wohnungskauf-Seite, Schnappschuss.

## Quellen

RIS, geltende Fassung am 22. 12. 2026. BO für Wien §§ 7a (LWI40018419), 119 (LWI40018420), 129 (LWI40017756), neu in
`stand/`. WEG 2002 §§ 2, 3, 5, 16, 17, 19, 21, 32, 38; ABGB § 364.

Gelesene Entscheidungen: OGH 5 Ob 2/25t, 5 Ob 43/19p, 5 Ob 59/14h, 5 Ob 66/23a (Kurzzeitvermietung als
Widmungsänderung); 5 Ob 15/24b, 5 Ob 45/21k, 5 Ob 25/24y (Zustimmung vorweg, Rechtsnachfolger); 5 Ob 24/08b
(Klimagerät); 3 Ob 201/15b (§ 364 ABGB im Haus); RS0013769, RS0123757 (Verwalterbestellung); RS0082907, RS0108157
(Gewährleistung). VwGH Ra 2025/05/0007 (Zustimmung nach § 129 Abs 1a), Ro 2020/05/0029 (Wohnzone, alte Fassung),
Ro 2024/05/0009 (Wohnbaufördermittel: Sanierungsförderung zählt nicht).

## Lesarten

* Eine ortstaxepflichtige Vermietung, die lit b nicht erfüllt, gilt als über die Grenzen von lit a und b
  hinausgehend.
* Das Muster lässt offen, ob die vorweg erteilte Zustimmung bestimmt genug ist (Einzelfall); der Bericht sagt das.
* § 21 Abs 2: beide Lesarten (Erklärung oder Ende nach drei Jahren). Für das Muster ab 1. 1. 2027 ergibt das Ende
  31. 12. 2029 oder 31. 12. 2030, gleich für fünf wie für zehn Jahre Vertragsdauer.
* Anzeigen an die Verwaltung ersetzen die Zustimmung der Eigentümer nicht.

## Offen gelassen

* Ob § 119 Abs 2a lit b in einer Wohnzone gilt (§ 7a Abs 3 schließt nur die gewerbliche Nutzung aus): kein Beleg.
* Ob eine Verwalterbestellung nur durch den Bauträger oder vor dem ersten Verkauf gegen die Käufer wirkt: Rechtssätze
  und Entscheidungstexte ohne Treffer.
* Ob die Bindung an die Verwaltung unter § 38 Abs 1 WEG fällt: ebenso.
* Ob Rechtsnachfolger ohne Überbindung an die Zustimmung gebunden sind (5 Ob 25/24y lässt es offen).
* KSchG für die Käufer: nicht geprüft.

## Nicht modelliert

Grundbuch und Nutzwertgutachten, Ortstaxe, Gewerberecht, Wiener Kurzzeitvermietungsregistergesetz (ab 1. 1. 2027:
Registrierung, bestehende Angebote bis 1. 4. 2027), Übergangsfassungen der BO vor dem 10. 11. 2026, §§ 45 ff WEG,
Aufgaben nach § 20, Netzanschluss des Balkonkraftwerks.

## Mutation

`tools/mutiere.py`, `-j 1`, Muster-, Beispiel- und Textfunktionen nicht mutiert.

* `WrBO/KurzfristigeVermietung`: 58 gültige Mutanten, 55 getötet, 3 überlebt. Alle drei ändern nur die Testdaten
  `mitEinheiten` (120 Tage auf 119 oder 121, 6 auf 7 Nutzungseinheiten) ohne anderes Ergebnis.
* `Pruefungen/Wohnungseigentumsvertrag`, erster Lauf: 88 gültig, 70 getötet, 18 überlebt. Dagegen ergänzt:
  `stellplatz_ueberzaehlig_grenze`, `schluessel_braucht_schriftform`, `verzicht_grenze`, `fruehestes_ende_grenze`,
  `antenne_ohne_klausel`. Nachlauf über die betroffenen Definitionen: 43 gültig, 35 getötet, 8 überlebt, alle
  gleichwertig:
  * `vorhaben`, `klauselMaengel` (Benützungsregelung): `zustimmungAller` statt `alleUnterzeichnet`; die Schriftform
    wird an beiden Stellen ohnehin geprüft.
  * `fruehestesEnde`: Suchbereich 5 oder 7 statt 6 Jahre (Treffer im ersten bis fünften), Tag 30 oder 32 statt 31
    und Monat 13 oder Tag 32 am Periodenende ändern für wirkliche Kalendertage nichts.
  * Im ersten Lauf außerdem `jn` (nur Formulartext, vom Schnappschuss geprüft).

## Prüfläufe

`check_sources.sh --ohne-tests` OK; `zitate_gate.py` ohne neue Fehlzitate (1579, Bestand 1581); `test_ris.py`,
`test_gesetze.py`, `test_rechtsprechung.py` OK; `hash_gate.py` OK; `kernlogik.py` 0 harte Verstöße, Bestand
unverändert; `stellen.py --streng` 0 Fehler; `hinweise.py` 0 Fehler; geänderte Module und direkte Aufrufer mit `--wfail`
gebaut. Kein Gate, kein Vollbau; der Link-Check der Webseite (`ApiIndex`, `site/build.py`) lief deshalb nicht.
