# Fristen-Seite: Nachholpaket (27. Dezember 2026)

22 neue Zeilen auf `site/fristen.md`, davon fünf in einem neuen Abschnitt „Versicherung“ und eine in der Tabelle der
Steuererklärungen (USt-Voranmeldung). Alle hängen an vorhandenen Fachfunktionen; keine neue Fachfunktion, keine
RIS-Anfrage, kein neues Normzitat.

## Auswahl

| Frist | Modul | Ergebnis |
|---|---|---|
| Verwaltungsstrafe zahlen | VStG/GeldstrafenKosten54b | aufgenommen |
| Lenkerauskunft | KFG/Lenkerauskunft | aufgenommen; Fristende am freien Tag nur Annahme des Modells, daher „nicht sicher“ |
| Abgeschlepptes Auto | StVO/Abschleppen | aufgenommen |
| Steuernachzahlung, Aufhebung nach § 299 BAO | BAO/Saeumnis, BAO/Aufhebung299 | aufgenommen |
| USt-Voranmeldung | UStG/Veranlagung | aufgenommen |
| Widerspruch gegen Versäumungsurteil | ZPO/Versaeumungsurteil396 | aufgenommen (bisher Aufzählungspunkt) |
| Exekution: Einspruch, Rekurs | EO/Bewilligungsverfahren54b, EO/Rekurs65 | aufgenommen |
| Versicherung: Rücktritt, Erst- und Folgeprämie, Klagefrist, Verjährung | VersVG/Beendigung, Praemienverzug, Verjaehrung | aufgenommen (Rücktritt bisher Aufzählungspunkt) |
| WEG: Beschluss anfechten, außerordentliche Verwaltung | WEG/Minderheit | aufgenommen |
| Mieter: Ersatz anzeigen, Ausgaben einklagen; Vermieter: Schäden | MRG/VeraenderungErsatz, ABGB/BestandGebrauch | aufgenommen |
| Karenz melden, Papamonat | MSchG/Meldungen, VKG/Meldungen | aufgenommen |
| Aufteilung nach der Scheidung | EheG/Aufteilung | aufgenommen |
| Betretungsverbot | SPG/Betretungsverbot | aufgenommen |
| Schwangerschaft nach Kündigung melden (§ 10 MSchG) | MSchG | nur Aufzählungspunkt: Arbeitstage werden nicht gerechnet |
| Krankmeldung | EFZG | nur Aufzählungspunkt: „unverzüglich“, kein Datum |
| Kündigungsfristen Angestellte und Arbeiter | AngG, ABGB | nicht aufgenommen: kein gerechnetes Enddatum; Aufzählungspunkt besteht |
| Dienstzettel, Dienstzeugnis | – | nicht aufgenommen: keine Frist, die der Arbeitnehmer wahren muss |
| Verfolgungs- und Vollstreckungsverjährung im VStG | VStG | nicht aufgenommen: auf ein spätes Datum verlässt man sich zulasten; falsche Sicherheit |
| BAO: Stundung, Wiederaufnahme, Festsetzungsverjährung, Aussetzung | BAO | nicht aufgenommen: selten oder keine eigene Frist der Person |
| Forderungsanmeldung in der Insolvenz | IO | nicht aufgenommen: Datum setzt das Edikt |
| Räumungsaufschub, Einstellung der Exekution | EO | nicht aufgenommen: selten |
| Kaution, WEG-Abrechnung | MRG, WEG | nicht aufgenommen: keine Frist der Person |
| Waffen (Erbe, Übergang 2027/2028) | WaffG | nicht aufgenommen: Erbe steht schon auf der Seite, Übergangsfristen nicht gerechnet, WaffG-Paket läuft getrennt |
| Einwendungen und Anzeigen im Wasserrecht, Gewerbeanzeigen | WRG, GewO | nicht aufgenommen: Spezialfälle |
| Erbantrittserklärung | – | nicht aufgenommen: Frist setzt das Gericht; Hinweis besteht |

Meldepflichten-, Beträge- und Altersgrenzen-Seite: nichts ergänzt; bei diesem Durchgang fiel keine klare Lücke auf,
eine eigene Suche dafür gab es nicht.

## Geänderte Dateien

`Alltagsfristen/Uebersicht.lean` (Zeilen, Dauer, Beginn, freie Tage, Sätze zu Dauer, 24. Dezember und zwei Beispiele,
Bereich Versicherung), `site/fristen.md`, `site/suche.json`, `site/module.md` (neu erzeugt),
`verify/test_uebersicht_fristen.py`.

Kein veröffentlichtes Ergebnis einer Fachfunktion ändert sich, keine Signatur ändert sich. Zwei Aufzählungspunkte
(§ 397a ZPO, § 5c VersVG) sind jetzt Tabellenzeilen.

## Prüfungen

- Übersichtsmodul gebaut, ohne Warnung; kein Gate und kein Vollbau (Auftrag).
- `test_uebersicht_fristen.py`: 64 Zeilen und 9 Beispiele stimmen.
- `check_sources.sh --ohne-tests`, `zitate.py`, `hinweise.py --nur-fehler`: ohne Fehler.
- Mutation von `dauer`, `frei`, `beginn` (`-j 1`): 257 Mutanten, 255 gültig, 196 von Lean-Sätzen getötet, 59 überlebt:
  53 in `beginn` (reine Bezeichnung), 3 in `frei` (Konstruktoren ohne gerechneten Tag: `.keine`, `.nichtErfasst`,
  `.offen`), 3 Einheiten in `dauer`. Davon war `papamonat` neu: Satz ergänzt, der Mutant (Jahre statt Monate) bricht
  jetzt den Bau (einzeln nachgeprüft, kein zweiter Gesamtlauf). `teilzeitAnkuendigen` und `karenzAustritt` bestanden
  schon vorher und bleiben offen.

## Offen

- Die Einheit der Dauer bei `teilzeitAnkuendigen` und `karenzAustritt` bindet kein Lean-Satz.
- `beginn` ist im Modul nur eine Bezeichnung; ob er zur Seite passt, prüft allein der Seitentest.
- Die neuen Zeilen haben keine eigenen `wirkt_`-Sätze; die Bindung an die Fachfunktionen läuft über `dauer_passt_*`
  und `frei_passt_*`.
- Kündigung durch den Arbeitnehmer mit rückwärts gerechnetem Termin fehlt als Zeile.

## Gate

Volles Gate am 27. Dezember 2026 auf `eb631791e`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
