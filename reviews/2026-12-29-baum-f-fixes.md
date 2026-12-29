# Nacharbeit baum-f (Thema F „Schulden“), 29. Dezember 2026

Stand nach dem Review `2026-12-29-baum-f-review.md`. Alle Funde wurden am Normtext nachgelesen. Keiner war falsch; einige Vorschläge sind anders umgesetzt.

| Fund | Ergebnis |
|---|---|
| K1-1 Sachen | Umgesetzt. Eigene Weichen für Z 2, 4, 6, 8, 9 und § 251 und für Vorräte, Nutztiere, Bargeld, vor der Haushaltsfrage. |
| K1-2 Konto | Umgesetzt. Die Frage nennt alle Einkommen; „nein“ rät trotzdem zum Antrag. |
| K1-3 Unpfändbar am Konto | Umgesetzt: zuerst Freigabe, dann Rekurs, später Einstellung (§ 39 Abs 1 Z 2), solange nicht ausgezahlt. Ebenso bei Sachen („solange nicht verkauft“). |
| K1-4 Zeitpunkt § 35 | Umgesetzt, mit der Unterscheidung Gericht (letzte Verhandlung) und Bescheid/Vergleich. Zahlung in der Einspruchsfrist bleibt offen. |
| K1-5 Wiederaufleben | Umgesetzt: Kasten und Seite (§ 156a Abs 2, § 196 Abs 2, § 198). |
| K2-1 Zuständigkeit | Umgesetzt: andere Stelle im Kasten, Einzelheiten auf der Seite; § 40 genannt. |
| K2-2 Verzicht | Umgesetzt als eigener Zweig vor der Zahlungsfrage. |
| K2-3 Titelfrage | Umgesetzt. |
| K2-4 Zusammenrechnung | Umgesetzt („meist des Gläubigers“, „meist ein Nachteil“). |
| K2-5 § 290 | Umgesetzt: Frage, Seite, `beihilfe_wie_modell` erweitert. |
| K2-6 Europäischer Zahlungsbefehl zuerst | Umgesetzt (erste Frage im Gerichtszweig). |
| K2-7 nach 30 Tagen | Umgesetzt: Überprüfung (Art 20), ohne Anwalt (Art 24). |
| K2-8 Verfahrenshilfe | Umgesetzt („mit Anwalt“, Frist ab Bestellung oder Ablehnung). |
| K2-9 andere Gerichtspost | Umgesetzt als eine Weiche mit Kasten und Seite, mit Verweis auf den Mietbaum. § 442a (kein Widerspruch nach Einspruch) steht als Zweifel im Modul. |
| K2-10 Anwalt | Umgesetzt mit den Ausnahmen Arbeitssachen (§ 39 Abs 3 ASGG) und Sachen ohne Rücksicht auf den Wert (§ 27 Abs 2 ZPO, § 49 Abs 2 Z 5 JN). |
| K2-11 früher selbständig | Umgesetzt („offen“). |
| K2-12 Tilgungsplan 30 Tage | Umgesetzt mit § 201 Abs 3 und 4: nur auf Antrag eines Gläubigers, Ausnahme ohne Unternehmen; nirgends „verloren“. |
| K2-13 Sperren beim Unternehmen | Umgesetzt als eigene Weiche, mit Antragspflicht und Sanierungsplan. |
| K2-14 Unterlassung | Umgesetzt; laufender Unterhalt auf der Seite. |
| K2-15 §§ 183, 184 | Umgesetzt: Seite und Kästen. |
| K2-16 „Was bewiesen ist“ | Umgesetzt. `sachen_unpfaendbar` und `sachen_sonst` werten den Baum für alle Sachen des Modells aus (`lageSache`); sonst steht „einzelne Beispiele“. |
| K2-17 Fristen | Umgesetzt: `site/beitraege/fristen/{EO,IO,ZPO}.md` (§§ 68, 292i EO, §§ 199, 201 IO, Art 16 VO). §§ 248, 148, 54c, 65, 69, 198 standen schon da. |
| K3-1 Wochenende | Umgesetzt. |
| K3-2 Rest beim Teileinspruch | Umgesetzt. |
| K3-3 Wiedereinsetzung | Umgesetzt (Gericht, Gründe, Belege, Beginn). |
| K3-4 Mahnung | Umgesetzt. |
| K3-5 Verweise | Anders: der Amts-Kasten führt zum Bescheid-Modul, die Seite verlinkt den Bescheid-Baum. „Mahnung“ und „nachfragen“ verlinken weiter § 248 ZPO, weil es kein passenderes Modell gibt. |
| K3-6 Formulierungen | Umgesetzt. |
| K3-7 Bilder, Selbständige | Umgesetzt. |

Die zwei Schulden-Bilder, die über 800 pt lagen (Schreiben, Konto), und der Privatkonkurs-Weg sind umgebaut oder neu umbrochen; alle zehn liegen unter 800 pt und wurden als PNG angesehen. Das Schreiben-Bild beginnt jetzt mit „Kommt das Schreiben von einem Gericht?“.

## Offene Zweifel

* Zahlung nach Zustellung des Zahlungsbefehls in der Einspruchsfrist und § 35: nicht geklärt.
* Konto mit unpfändbarem Geld: nur LG für ZRS Wien 47 R 173/20v, kein OGH.
* Abschöpfung ohne Zahlungsplan und Tilgungsplan für frühere Unternehmer: ungeklärt.
* Anwaltspflicht bei Rekurs und Klage im Exekutionsverfahren: nicht geprüft, das Bild sagt nichts dazu.
* Rechtsprechung zu Art 20 VO 1896/2006: nicht abgefragt.
* Die 30 Tage kommen aus der Verordnung (CELLAR), nicht aus dem RIS.

## Prüfungen

* Bau der Diagramm- und Beitragsmodule grün; `dot_export.sh --pruefen` OK.
* `alle.sh`: 69 Prüfungen, alle 0; `stellen`: 0 Fehler.
* `vorpruefung.py --gegen origin/main`: 1 Hinweis aus dem Bestand (doppelte Satznamen).
* Keine neuen Modell-Definitionen, daher keine weitere Mutation. Nichts unter `Pruefungen/` geändert.
* Kein Vollbau, kein npm-Bau, kein Gate.

## Kontrolle vor dem PR (29. Dezember 2026)

* Bild 4 der Pfändung: Die Frage zum Zeitpunkt der Zahlung nennt jetzt auch das Ende der Einspruchsfrist, sonst fehlte der Fall des Zahlungsbefehls.
* Privatkonkurs-Seite: doppelten Punkt zur 14-Tage-Frist des § 198 IO gestrichen; er steht schon bei „Zahlungsplan nicht erfüllt?“.
* Danach neu gebaut: alle Bild-Module und die drei Fristen-Module grün, `dot_export.sh --pruefen` OK, `alle.sh` 69 Prüfungen alle 0, `vorpruefung.py` 1 Hinweis aus dem Bestand.
