# Novellen Dezember 2026, Paket N4 (BAO)

Stand 30. Dezember 2026. Grundlage: Hashvergleich der Gesamtfassungen, neuer Text im RIS und die Kundmachungen
BGBl. I Nr. 97/2025 (Art 13), Nr. 62/2026 und Nr. 129/2026 (Abgabenänderungsgesetz 2026, Art 13). Die RIS-Gesamtfassung zeigte
Nr. 129/2026 am 30. Dezember 2026 noch nicht; diese Stellen sind nach der Kundmachung modelliert. Wortlaut, den RIS noch nicht
führt, steht in den Modulköpfen kursiv statt in Anführungszeichen.

## Änderungen

| Gesetz | Stelle | gilt ab | was sich ändert | was angepasst wurde |
|---|---|---|---|---|
| BAO | § 323 Abs 45 | Kundmachung | alte Warenautomaten: Pflichten erst ab 1. 1. 2029 statt 2027 | `AufzeichnungenUndKasse`, `Uebergang323`, Frage zu den Automaten, Befund-Seite, Änderungstest |
| BAO | §§ 153b, 153d | 1. 1. 2027 | nur der Antragsteller muss die Grundvoraussetzungen erfüllen; andere Verbundmitglieder werden einzeln ausgeschieden | `BegleitendeKontrolle153a` (neue Eingaben), Änderungstest |
| BAO | § 99 Abs 2, § 99b | 1. 1. 2027 | Verzicht auch postalisch oder persönlich; Zustellung an vertretene Personen, Abwesenheit nur des Vertreters zählt | `Zustellung97` (`verzichtsweg`, `zustellTagVertreten`), Änderungstest |
| BAO | § 227 Abs 4 lit a, § 228 | 1. 1. 2027 | Verweis auf § 99 Abs 4 bzw. § 99b statt § 99 Abs 3 | `AbgEO.Vollstreckbarkeit`; die Fehler-Seite zu diesem Verweis ist gelöscht (vor Inkrafttreten behoben) |
| BAO | § 230 Abs 3 | 1. 1. 2027 | Verweis auf § 212 Abs 2 dritter Satz | Modulkopf |
| BAO | § 299 Abs 2a | 1. 1. 2027 | gleichzeitig gewollte Aufhebungen: Frist ab der späteren Bekanntgabe | `Aufhebung299.fristlaufGleichzeitig`, Änderungstest |
| BAO | § 300 Abs 1, § 307 Abs 2 | 1. 1. 2027 | Verweise und Wortlaut | Modulkopf `Abaenderung300` |
| BAO | § 239 Abs 2 | 1. 1. 2028 | Rückzahlung durch Überweisung, außer beim Verbraucher ohne Konto und ohne Anspruch darauf | `Rueckzahlung239.rueckzahlungsweg`, Änderungstest |
| BAO | § 48 Abs 1, § 57 Abs 4, § 63 | 1. 1. 2027 | Antrag nur mehr zur Aussetzung; Übertragung kann aufgehoben werden; neue Aufgaben des Zollamts, CO2-Grenzausgleich auch in Jungholz und Mittelberg | `Zustaendigkeit49`, Änderungstest |
| BAO | § 48c Abs 7, § 48d | 1. 1. 2027 | Weitergabe von Aufzeichnungen auch bei Landesabgaben | `Geheimhaltung48a` (Tag als Eingabe), Änderungstest |
| BAO | § 48c Abs 11 (BGBl. I Nr. 62/2026) | laut Kundmachung | neue Fassung | nur `stand/` |
| BAO | § 121a Abs 5 | 1. 1. 2027 | Anzeige über FinanzOnline, außer unzumutbar (bisher war 2028 vermerkt) | `Schenkungsmeldung.anzeigeform`, Kopf und `stand/`-Notiz berichtigt, Änderungstest |
| BAO | § 158 Abs 4h, 4i | laut Kundmachung | neue Amtshilfe-Absätze | Kopf `Beistand158`; nicht modelliert |
| BAO | § 211 Abs 3a | 1. 1. 2027 | Zahlungsauftrag elektronisch (Finanzamtszahlung oder EPS), wenn zumutbar | `Zahlungsfolgen.auftragsweg`, Änderungstest |
| BAO | § 211a Abs 3 | Veräußerungen nach dem 31. 12. 2026 | neuer Satz | Kopf `Nachsicht235`; nicht modelliert |
| BAO | § 215a | 1. 1. 2027, Abs 2 und 3 erst nach Kundmachung einer Voraussetzung | Guthaben bei Sozialhilfe: keine Legalzession, Betrag für das Land | `Gebarung213`, Änderungstest |
| BAO | §§ 263, 272, 274, 278, 283, 285, 324 | 1. 1. 2027 | Verweise auf die neue Zustellung und Übergang | schon in den Modulköpfen vermerkt bzw. Vermerk in `Uebergang317`; künftige Dokumentnummern in `stand/` |

§ 86 BAO: In `stand/` ist die bis 31. Dezember 2026 geltende Fassung die Dokumentnummer, die ab 2027 steht unter „bekannt“
(sonst liest der Stellen-Check die künftige als heutige).

## Geprüft

`lake build AustrianLawLean --wfail` vollständig; `tools/stellen.py` 0 Fehler, `--streng` für die geänderten Module 0 Fehler;
`verify/check_sources.sh`, Übersichts-, RIS-, Gesetzes-, Rechtsprechungs- und Werkzeugtests, `verify/kernlogik.py`,
`verify/zitate_gate.py`, `tools/hinweise.py` ohne Fehler. Mutation der geänderten Funktionen: siehe unten.

## Mutation

`tools/mutiere.py -j 1` auf die geänderten Funktionen: alle gültigen Mutanten getötet, außer in `BegleitendeKontrolle153a`.
Im ersten Lauf überlebten dort sechs: drei vertauschen die Argumente von `Wertung.und` bzw. `Wertung.oder` (gleichwertig), zwei
setzen in einem Datum den Monat 1 auf 0 (an den geprüften Tagen ohne Wirkung; einer davon betrifft die alte Grenze 2019).
Ein weiterer Überlebender (Gutachten bei § 153d) wurde durch ein Beispiel getötet.

## Offenes

* Die RIS-Gesamtfassung zu BGBl. I Nr. 129/2026 beim nächsten Standabgleich prüfen; dann die neuen Dokumentnummern eintragen
  und die kursiven Wortlaute als Zitate setzen.
* Lesarten: Bei § 153b entscheidet der Tag des Antrags über die Fassung; bei § 299 Abs 2a der Tag der späteren Bekanntgabe.
* Die Frist für alte Warenautomaten steht auf keiner Übersichtsseite und wurde nicht ergänzt. Die Zeile zur Schenkung auf der
  Meldepflichten-Seite nennt keinen Übermittlungsweg und bleibt.
* `tools/vorpruefung.py` meldet Hinweise zu Funktionen, die dieses Paket nicht geändert hat (fehlende Übersichtsverlinkung,
  durchgereichte Eingaben, Satznamen).
* Die gelöschte Fehler-Seite gehörte zu Issue #477; an Issues wurde nichts geändert.

## Nicht geprüft

Materialien und Rechtsprechung zu den neuen Sätzen; kein Gate-Lauf.
