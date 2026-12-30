# Nacharbeit zum Review von ASVG Paket 25

Stand 30. Dezember 2026. Inoffiziell, keine Rechtsauskunft. Alle 14 Funde bearbeitet, keiner abgelehnt. Am Normtext nachgelesen: §§ 108h, 500, 502, 775, 814, 815,
817, 823 ASVG, § 4a APG, die betroffenen Sätze der Anlage 1.

| Fund | Erledigung |
|---|---|
| K2.1 | Neue Eingabe `taetigkeitAufgegeben` für Nr 1.6 und 2.1. Modul trennt Wortlaut (‚zur Aufgabe zwingen‘) von RS0084346 (Aufgabe als Merkmal). Befund und Frage berichtigt. |
| K2.2 | Text im Modul und im Paketbericht berichtigt: § 798 Abs 2 betrifft nur die vier neuen Nummern. |
| K2.3 | `zaehlt` bekommt das Jahr (`none` außerhalb 2023 bis 2027); 2027 zählt die Sonderpension schon bei Anspruch. Z 3 siehe unten. Die Stellen des § 823 Abs 2 stehen jetzt bei diesen Funktionen, der Grund in `Pensionsanpassung2027` ist ersetzt. |
| K2.4 | Marke `p775/abs3/satz2` gestrichen, als nicht modelliert geführt: damalige Fassung des § 108h Abs 1a nicht gelesen. |
| K2.5, K4.3 | Frage neu: eigene Pension, mit Hinweis für Hinterbliebenenpensionen. |
| K3.1 | Zeile auf der Fristen-Seite samt gebundenem Satz (`Alltagsfristen/ASVG25`) und Frage zu § 817 mit §§ 500 und 502 Abs 5. |
| K3.2 | Zitatform in `Zuschlaege113` berichtigt; stand/ führt das Modul jetzt bei § 810 und § 824. Indizes fremder Gesetze zurückgesetzt. |
| K3.3, K4.4 | `voraussetzungen` rechnet die Ausschlüsse mit (vier Eingaben, `asvg_anl1_ausschluss`). `bereitsUnterAndererNummer` heißt jetzt `andereNummerZulaessig`; `nein` heißt wie bei `kapitelZulaessig` ausgeschlossen. |
| K3.4 | `sonderErhoehungZulaessig` nimmt den Stichtag: 2026 halber Deckel, 2023 `none`, 2024 und 2025 voll. |
| K4.1 | Grund zu `p810/abs4` neu gefasst. |
| K4.2 | Paketbericht berichtigt (Teilpension, Krankenversicherungsbeitrag). |
| K4.5 | ‚in den Körper aufgenommen‘ ergänzt. |

## Teilpension 2027 (§ 823 Abs 2 Z 3)

Der Divisor ist am Text nicht durchgehend eindeutig: § 4a Abs 3 APG nennt Spannen der Arbeitszeitreduktion und je Spanne einen Anteil von 25, 50 oder 75 %.
`teilpensionHeranzuziehen` rechnet nur bei genau 25, 50 oder 75 % Reduktion (beide Lesarten gleich), sonst `none`.

`Pensionsanpassung2027` selbst gibt keine falsche Auskunft, weil das Gesamtpensionseinkommen dort Eingabe ist. Die Zeile auf der Beträge-Seite konnte bei einer
Teilpension falsch verstanden werden (ausbezahlter statt hochgerechneter Betrag); sie hat jetzt einen Hinweis. Dafür ist die Prüfsumme des Fließtexts in
`test_uebersicht_betraege.py` erneuert.

## Prüfungen

* Bau mit `--wfail` der geänderten Module und ihrer Importeure: erfolgreich.
* Mutation der geänderten Funktionen: `Berufskrankheitenliste` 34 Mutanten, alle getötet; `Pensionsanpassung2023bis2026` 52 gültige, alle getötet.
* `stellen.py` gesamt 0 Fehler (217 Warnungen im Bestand); `--streng` über die berührten Rechenmodule 0 Fehler, 0 Warnungen.
* `check_sources.sh` Exitcode 0; Übersichtstests, Gesetzes-, RIS-, Rechtsprechungs- und Zitattests, `hinweise.py`, `kernlogik.py`, `zitate_gate.py`, `hash_gate.py`: ohne Fehler.
* `vorpruefung.py --gegen main`: ein Hinweis (`verjaehrtUeberschreitenderTrinkgeld`, einmaliger Vorgang, keine Übersichtsseite).

## Offen

* Aliquotierung 2023 (§ 775 Abs 3 Satz 2) und § 775 Abs 6 oberhalb der Grenze.
* Divisor der Teilpension bei einer Reduktion zwischen den drei Werten.
* Ob eine Sonderpension einen Stichtag im Sinn des § 108h Abs 1a hat, bleibt Eingabe.
* Anlagen 13 und 14: Paket 26.

## Nicht geprüft

Gate, Vollbau, Link-Prüfung; Rechtsprechung zu § 823 und zu § 817; was BGBl. I Nr. 103/2025 an § 502 Abs 5 geändert hat; die Verweisprüfungen für ZPO und StPO
(Gesamtfassung nicht im Zwischenspeicher).

## Endkontrolle

Alle Änderungen der Nacharbeit gelesen. Am Normtext verglichen: § 798, § 810 Abs 5, § 814, § 817, § 823, § 824 Abs 3, § 500 und § 502 Abs 5. Die Werte, die Halbierung im ersten Jahr, die Zählung der Sonderpensionen und die Fristen stimmen. Geändert wurde nichts mehr.

Nicht nachgelesen: § 4a APG, §§ 775, 783, 790, 807, 815, die Einträge der Anlage 1 und RS0084346.

## Gate

Volles Gate am 30. Dezember 2026 auf `db795cdcd`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
