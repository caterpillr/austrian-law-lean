# Fixes Gruppe B (UStG, caloon): #1200, #1204, #1207, #1211, #1212

Grundlage: `reviews/2026-12-20-caloon-review-b.md`. Zweig `caloon-fix2`, je PR ein Commit „Review-Fix #<N>: …“. Vor den Änderungen am 20.12.2026 mit `tools/saetze.py … --holen`, `tools/cellar.py` und `tools/richtlinien.py rz` gelesen und gegen den Code abgeglichen (Texte unter `~/scratch/caloon-b-NOR*.txt`, nicht im Repo): UStG § 12, § 19, § 21, § 26, § 28; BAO § 135; Voranmeldungs-VO §§ 1, 2, 4; UStBBKV §§ 1–3; Schrott-UStV §§ 1–3; NachweisVO ig Lieferung §§ 2, 5, 6, 9; Binnenmarktregelung Art 1, 3, 6, 7, 12, 19, 21, 25; RL 2008/9/EG Art 15–18; RL (EU) 2026/2653 Art 1 Z 1; UStR 2000 Rz 2121, 2751, 4296, 4296a (die vier Randzahlen jetzt im Richtlinienregister `quellen/richtlinien/bmf-findok.json`).

**Geprüfte Beträge (alle stimmen mit dem Code überein):** 5 000 Euro (UStBBKV § 2 Z 1, Z 4 lit b; UStG § 19 Abs 1e lit b), 55 000 Euro „nicht überstiegen“ (Voranmeldungs-VO § 1), Festsetzungsgrenze 50 Euro „nicht erreichen“ (BAO § 135 Satz 3, genau 50 Euro sind festsetzbar), 1 % und höchstens 2 200 Euro (Art 21 Abs 9 Satz 2), 11 000 Euro (Art 1 Abs 4 Z 2), 60 Euro „nicht übersteigt“ (§ 12 Abs 13), 30. September, drei Monate, 50 und 400 Euro (RL 2008/9/EG Art 15–17).

## Übergreifend

- **Doppelte Stand-Einträge** (`NOR40254357`, `NOR40263813`, `NOR40278432` in `stand/UStG-1994-10004929.json`): In `caloon-fix2` gibt es je Dokumentnummer genau einen Eintrag (per Skript über alle `stand/*.json` geprüft, keine doppelte `dokumentnummer`), die `dateien` sind vereinigt. Nichts zu tun.
- **PLAN.md:** Die fünf Einträge sind inhaltlich neu gefasst. Die beiden Überschriften („offene Prüfungen der Modellgrenzen“, „weitere Modellgrenzen“) habe ich nicht vereinheitlicht (das berührt fremde Einträge), siehe „Offen“.
- **Richtlinienregister:** UStR 2000 Rz 2121, 2751, 4296 und 4296a sind mit Fassung (Nr. 23, gültig ab 25.11.2026), Abrufdatum 20.12.2026 und Hash eingetragen (`tools/richtlinien.py rz … --speichern`); ohne das schlägt `verify/check_sources.sh` fehl. Rz 2605b/d, 2753 und die BMF-FAQ stehen nicht mehr im Code und sind nicht eingetragen.

## #1200 EU-Erwerb, Lieferung und Einfuhrumsatzsteuer (`UStG/BinnenmarktUndEinfuhr.lean`)

- Klasse 2, `pruefe` ohne Erwerber/Schwelle: `ErwerbEU.pruefe` ist `erwerbsbesteuerung`; sie ruft `Handelsfaelle.unterErwerbsschwelle` (#1212) über `Schwellenlage` auf, mit Ergebnis `unterErwerbsschwelle`. Satz `erwerbsbesteuerung_unter_schwelle`. Art 1 Abs 2 Z 2 lit b und Abs 3 stehen als `@nicht-modelliert`.
- Klasse 2, `standardweg`/`materiellePruefung` als Bool: umbenannt in `materielleVoraussetzungenFestgestellt`, `standardbelegeFestgestellt`, `standardwegFestgestellt`; „wusste oder musste wissen“ (Finanzvergehen) ist `Wertung`. Sätze `ohne_empfang_und_abholung_nicht_festgestellt`, `fahrzeug_ohne_sperre_nicht_festgestellt`. NachweisVO §§ 2, 5, 6, 9 und Art 7 Abs 3 Satz 1 mit `@key`, § 6 Z 6 `@nicht-modelliert`.
- Klasse 2, `konto`/Abs 70: Wortlautfrage mit dem Text von § 28 Abs 70 Satz 2 („Einfuhren … nach dem 31. Dezember 2026 ausgeführt“) und beiden Lesarten in der Spannung; Sätze `konto_vor_2026_ungueltig`, `konto_uebergang_offen`. Abs 70 Satz 1 und 3 sind `@nicht-modelliert`.
- Klasse 3, `berichtigung` mit fest verdrahtetem Rahmen und ohne Abgabeprüfung: `LieferungEU.meldemonat`/`berichtigung` gestrichen, die Zusammenfassende Meldung rechnet nur `Meldepflicht.meldung`/`korrektur` (#1207, Rahmen als Parameter, Abgabeprüfung dort).
- Klasse 3, Modultabelle mit Definitionen und mehrdeutigen Namen (`erwerb`, `pruefe`): jetzt nur Sätze (`erwerbsbesteuerung_unter_schwelle`, `steuertag_spaetestens_15`, `fahrzeug_ohne_sperre_nicht_festgestellt`, `ohne_empfang_und_abholung_nicht_festgestellt`, `konto_uebergang_offen`, `konto_vor_2026_ungueltig`), projektweit eindeutig geprüft. `pruefe` heißt `erwerbsbesteuerung`.
- Klasse 3, Entfaltungssätze und `nominellKonto`: `nominellKonto` und `umrechnung` gestrichen (kein Gleichheitssatz nötig, nur eine Fassung); `erwerb_kleinunternehmer_lieferung` als Entfaltung gekennzeichnet und nicht in der Tabelle.
- Klasse 3, fehlende `@key`: Art 1, 3 Abs 8, 6, 7, 12, 19, 21 (über #1207), NachweisVO, § 26, § 28 mit `@key` oder `@nicht-modelliert` belegt; `tools/stellen.py --streng` ohne Fehler (bei der Schlussprüfung).
- Klasse 3, `Ergebnis.erwerbsortOffen`: umbenannt in `warenNichtNachATOffen` (sagt, dass der Fall ein Inlandsfall ist).
- Klasse 4: Frage `steuerfrage_steuertag2` in `site/befunde.md` ergänzt.

## #1204 Steuerschuld UStBBKV/Schrott-UStV (`UStG/Warenuebergang.lean`)

- Klasse 1: Beträge und Voraussetzungen gegen UStBBKV § 2 Z 1–5 und Schrott-UStV § 3 gelesen und stimmig; Kopf nennt „Geprüfte Werte“.
- Klasse 2, kein Datumsparameter: `schuld` hat `ende` (Ende der Ermächtigung nach Art 199a) und `tag`; nach dem Ende ist das Ergebnis `offen`. `art199aEnde` = 31.12.2030 aus RL (EU) 2026/2653 Art 1 Z 1 (gelesen: im Amtsblatt vom 1.12.2026, in Kraft am 21.12.2026). Satz `schuld_nach_ende_der_ermaechtigung_offen`.
- Klasse 2, `mischung` ohne Verbindung: `Ware.schrottMischung` mit Anlagenanteil geht in `schuld` ein (überwiegend = mehr als die Hälfte); Satz `mischung_verbunden`.
- Klasse 2, `haftung` gleich Übergang und falsche Schlüssel: `haftung` eigene Funktion mit Satz 2 (`@key 10004873/p19/abs1e/satz1` mit zweitem Satz, `20008656/p1/t1/satz2`, `20005349/p1/t1/satz2`), Satz `haftung_gdw_uebergang`; die nicht existierenden `satz3`-Schlüssel entfernt (das hatte `stellen.py` mit 2 Fehlern gemeldet).
- Klasse 3, `Bool` für Rechtsbegriffe: `gasStrom` und `metallNachAusnahmen` nehmen `Wertung`; Sätze `gas_ohne_weiterverkauf`, `metall_unter_grenze_verzicht`, `metall_verzicht_grenze`.
- Klasse 3, `gruppen` fest verdrahtet: `Gruppierung` als Lesart (zusammengezählt = Verwaltungslesart der BMF-FAQ, jeWarenart); `gruppen` ist offen, wo sie verschieden ausgehen; Spannung im Kopf; Satz `gruppen_summe_schwelle`.
- Klasse 3, `mobilUnabhaengig` (rfl): gestrichen; Satz `warenuebergang_privat` bleibt.
- Klasse 3, `zusatz`: eigener Ergebnistyp `Zusatz` statt `none`.
- Klasse 4: Kopfzitat durch den Satz zur Haftung ersetzt; Rz 2605b/d und die BMF-FAQ als nicht gelesene Verwaltungslesart gekennzeichnet; Befund zu RL 2026/2653 mit Datum belegt.
- Fragen: `praxis_Warenuebergang`, `praxis_Warenuebergang_grenze` an die neue Signatur angepasst.

## #1207 UVA-Entfall und Quartals-ZM (`UStG/Meldepflicht.lean`)

- Klasse 1: Alle Beträge geprüft (siehe oben). Der Wortlaut „nicht erreichen“ (BAO § 135) heißt: genau 50 Euro sind festsetzbar; `zmFestsetzbar` angepasst und mit Grenzfall belegt.
- Klasse 2, `jahr` unerklärt: Parameter `voranmeldungsjahr` (Jahr der Voranmeldung, Vorjahresumsatz als eigene Eingabe) dokumentiert; die Voranmeldungs-VO gilt ab 2025.
- Klasse 2, Verwaltungslesart: `UmsatzLesart` im Docstring mit UStR 2000 Rz 2751 (im Register eingetragen); Spannung im Kopf; Rz 2753 nicht mehr genannt.
- Klasse 2, `meldung`/`korrektur`: Frist nach Art 21 Abs 3 Satz 3, Abs 7 Satz 1 und Abs 8 mit eigenem Typ (`Meldezeit`, `Berichtigung`); Rahmen `Fristende.Regel` als Parameter; `2020 ≤ Jahr` begründet (Quartals-Vorabrechnung nicht modelliert); `korrektur` prüft die Abgabe (`nochNichtAbgegeben`).
- Klasse 2, `quartalsbedingung`: Wortlaut von Art 263 Abs 1a MwStSystRL nicht verfügbar; 50 000 Euro als Annahme im Docstring und in der Frage `praxis_Meldepflicht_grenze` gekennzeichnet (siehe „Nicht geprüft“).
- Klasse 3, Konstantensatz: `uva_aufstellung_gdw`, `uva_entfall_null_umsatzgrenze`, `uva_entfall_aufgefordert`, `zm_festsetzbar_gdw`, `zm_grenze_deckel`, `zm_korrektur_nach_abgabe` (Aussagen über alle Eingaben, Grenzfälle), die Tabelle enthält nur diese.
- Klasse 3, `entfall` bei `.zahlung 0 _`: im Docstring begründet (unmögliche Eingabe, `none`).
- Klasse 3, Quellenliste: BAO § 204 und die ViDA-Prognose („ab Juli 2030“) entfernt; `stand/BAO-10003940.json`: § 204 ohne `Meldepflicht.lean`, Notiz „… (Rundung auf Cent). Abs 4 zum …“ repariert; § 135 trägt die Datei zu Recht (`@key 10003940/p135/t1/satz3`).
- Klasse 4: Kopfzeile zu BAO § 108 und AVG § 33 bereinigt (der Rahmen ist Parameter).

## #1211 Vorsteuerberichtigung und EU-Erstattung (`UStG/Vorsteuerwechsel.lean`)

- Klasse 1: § 12 Abs 10 Satz 1/5, Abs 13 und RL 2008/9/EG Art 15–17 gegen den Text gelesen (30. September, drei Monate, 50 und 400 Euro); Abschnitt „Geprüfte Werte“ im Kopf.
- Klasse 2, `folge`/`aenderung`/`wechsel` ohne Voraussetzungen: `folge` nimmt `abs10Anwendbar` und `fuerUnternehmen` als Eingaben; `@key` Abs 11 und Abs 12 Satz 1 und 2 passend; Satz `neubewertung_keine_berichtigung`.
- Klasse 2, `none` als „Nein“: eigener Ausgang `Folge.neubewertungKeinWechsel` (ohne Aussage über die Korrektur der ursprünglichen Fehlbeurteilung); `praxis_Vorsteuerwechsel_grenze` entsprechend umformuliert (VwGH Ro 2021/15/0017 nicht gelesen, im Kopf gekennzeichnet).
- Klasse 2, `erstattung` Euro-Gebiet: Parameter `euroStaat`; Ausgang `gegenwertInLandeswaehrungOffen` (Satz `erstattung_nicht_euro_staat_offen`). Zusätzlich: Ein Antrag vor Periodenende ist in Art 15–18 nicht geregelt, daher eigener Ausgang `vorPeriodenendeOffen` statt `ungueltig`.
- Klasse 3, Voreinstellung `jahresLesart := true`: `Lesart` (jeJahr, gesamterRest, offen) als Eingabe ohne Voreinstellung; `beide` gestrichen; Ergebnistyp `Korrektur` mit `bagatellLesartOffen je gesamt`; UStR 2000 Rz 2121 im Kopf als Verwaltungslesart (im Register); Spannung im Kopf; Sätze `bagatell_je_jahr_keine_berichtigung`, `lesart_offen_bei_lieferung_unterschied`.
- Klasse 3, Nat-Subtraktion: `rest` mit ausdrücklicher Fallunterscheidung (`jahr < erst + 5`); `beweglich_nach_frist` für alle Lesarten.
- Klasse 3, `keinWechselDurchIrrtum` (rfl): ersetzt durch `neubewertung_keine_berichtigung`.
- Klasse 4: Praxisfall nennt `lieferung = false` und die Lesart bei Lieferung. Lieferung im Erstjahr ist ein eigener Ausgang `lieferungImErstjahrOffen` statt `none`.

## #1212 Erwerbsschwelle, EU-Kleinunternehmen, Dreieck, Reiseausfuhr (`UStG/Handelsfaelle.lean`)

- Klasse 1: 11 000 Euro (Art 1 Abs 4 Z 2) und 100 000 Euro (§ 6 Abs 1 Z 27) gegen den Text gelesen; Art 25 Abs 3–6 gelesen. Kopf mit „Geprüfte Beträge“.
- Klasse 2, `reiseausfuhr` mit `none` für zwei Fälle: `Rueckgang` (unmoeglicheEingabe, nichtMoeglich, formNichtFestgestellt, periodenbeginn); Satz `reiseausfuhr_ohne_hoehennachweis`.
- Klasse 2, `vergleich` bei feststehenden Mängeln: feststehende Mängel (Schuldhinweis, UID anderer Mitgliedstaat, Reihengeschäft, Sitz im Zielstaat, Anschluss, ZM) in beiden Spalten verneint, fehlender Dreiecksvermerk, UID oder Grundmerkmale nach Wortlaut verneint und unionsrechtlich offen; Sätze `dreieck_ohne_schuldhinweis`, `dreieck_ohne_dreiecksvermerk` (Name beschreibt jetzt, was bewiesen wird).
- Klasse 2, `schwelle`: `unterErwerbsschwelle` (wahr = Erwerb unter der Schwelle); Satz `erwerbsschwelle_uebertritt_ganz`.
- Klasse 2, `nachweis`: Eingabe `summeJeAbnehmerGemeldet` benannt; `none` nur bei offenem Ausgang (falsche Periode), im Docstring.
- Klasse 3, `ohneZustimmung` (rfl, Namenskollision): ersetzt durch `notfall_ohne_zollzustimmung_kein_rueckgang` (projektweit eindeutig). `formGeprueft` heißt `formFestgestellt`.
- Klasse 3, `dreieck` als reines UND: „Anschluss an Erfassten“ und „Grundmerkmale der Rechnung“ sind `Wertung` (Kleene).
- Klasse 3, Verwaltungslesart Rz 4296/4296a: im Kopf gekennzeichnet, im Register eingetragen.
- Klasse 3, keine Verbindung zu #1200: `erwerbsbesteuerung` ruft `unterErwerbsschwelle` auf (siehe #1200).
- Klasse 4: Befunde um die Doppelspalte ergänzt; Fundstellen der EuGH-Urteile stehen in Docstrings. `nicht-modelliert`-Doppelungen zu #1200 (Art 12, Art 1 Abs 1–3) bereinigt.

## Offen

- **Überschriften in PLAN.md:** „Steuerrecht – offene Prüfungen der Modellgrenzen“ und „… weitere Modellgrenzen“ stehen weiter nebeneinander; Vereinheitlichung betrifft fremde Einträge (Hauptagent).
- **Art 263 Abs 1a MwStSystRL** (Quartalsbedingung der ZM): Der Text ist im Zwischenspeicher nicht vorhanden; die 50 000 Euro in `Meldepflicht.quartalsbedingung` sind eine gekennzeichnete Annahme. Art 199a MwStSystRL selbst wurde ebenfalls nicht gelesen, nur die Änderungsrichtlinie (EU) 2026/2653.
- **BMF-FAQ zur UStBBKV** (Zusammenzählung der Entgelte) nicht gelesen, nicht im Register; im Code als Verwaltungslesart gekennzeichnet.
- **UStR-Rz 2605b/d, 2753:** nicht mehr zitiert; falls gewünscht, lesen und eintragen.
- **Ob die Schrott-UStV auf Art 199a beruht,** ist nicht geprüft; `schuld` behandelt sie vorsorglich gleich.
- **Verfeinerbar/Monoton** für `Ergebnis`-Typen mit Offen-Ausgang: Die neuen Typen heißen `…Offen`/`…NichtFestgestellt`; ein Satz zur Verfeinerung ist nicht ergänzt (Hinweis des Reviews, kein Pflichtfall).
- `verify/hash_gate.py` meldet „Bestand kann gesenkt werden: bekannt 118 → 117“ (Information, kein Fehler); `--aktualisieren` habe ich nicht gelaufen lassen, weil die Bestandsdatei außerhalb meines Bereichs liegt.
- Mutationsprüfung (`tools/mutiere.py`, `-j 1`, 20.12.2026), Überlebende je Modul im Kopf als gleichwertig begründet: Meldepflicht 4 von 103 gültigen, Handelsfaelle 0 von 128, BinnenmarktUndEinfuhr 5 von 125, Warenuebergang 4 von 75, Vorsteuerwechsel 4 von 118.

## Nicht geprüft

- Rechtsprechung: VwGH Ra 2022/13/0088, Ro 2021/15/0017, Ra 2015/15/0017, Ro 2020/13/0016, Ro 2024/15/0007; EuGH C-580/16, C-247/21, C-80/20, X und Facet; die Aussagen dazu stehen nach dem PR-Text.
- ErläutRV 523 BlgNR und DVO 282/2011.
- Die Hashes in `stand/*.json` (norm-text-v1) wurden nicht nachgerechnet.
- Zoll-TE-Inf-V 2019 §§ 3–4 und ZollR-DG § 6a nur in dem Umfang, den `Handelsfaelle.Bestaetigung` abbildet (Form); nicht der Ablauf des Notfallverfahrens.
