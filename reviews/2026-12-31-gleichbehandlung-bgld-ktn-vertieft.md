# Review: Gleichbehandlung Burgenland und Kärnten, weitere Bestimmungen (31. 12. 2026)

Geprüft: `BgldGlBG/{Foerderung,Organe}`, `KtnLGlBG/{Foerderung,Organe}`, `Fragen/GleichbehandlungBgldKtn`, Prüfblatt. Antworten zuerst
aus dem Gesetzestext gebildet. Die sechs Fragen und alle Grenztage des Prüfblatts stimmen damit überein. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

1. **Verspätete Bestellung heilt die Versäumung.** `KtnLGlBG.rechtGehtUeberKtn` und `bestellrecht_bleibt_wer_bestellt`: Das Feld
   `vollstaendigBestellt` hat keinen Zeitpunkt. Aufforderung 7. 1. 2027, vollständig bestellt erst am 1. 3., heute 1. 4.: Modell
   `nein`, nach § 55 Abs 4 ist das Recht nach Ablauf des Monats übergegangen. Ebenso `BgldGlBG.ersatzbestellungGebotenBgld`
   (`ausgeuebt = true`) gegen § 48 Abs 8 („nicht binnen vier Wochen“; Satz 2: das Vorschlagsrecht erlischt).
   Vorschlag: Tag der Bestellung als `Option Datum`.
2. **Nachbestellung für die Restperiode.** `imAmtKtn` und `imAmtBgld` rechnen immer Bestellung plus volle Periode. § 70 Abs 4 Satz 2
   K-LGlBG, § 48 Abs 9 und § 57 Abs 2 Satz 4 Bgld. GADG bestellen nur für den Rest. Kommissionsmitglied, am 1. 6. 2025 für eine bis
   Ende 2026 laufende Periode nachbestellt, Nachfolge bestellt, heute 1. 6. 2027: Modell `ja`, richtig `nein`.
   Vorschlag: Ende der Funktionsperiode als Eingabe (oder die Annahme „volle Periode“ und `none` bei Nachbestellung).

## Klasse 2 (irreführend oder fehlende Ausnahme)

3. **§ 2 Abs 2 Bgld. GADG fehlt in `Organe`.** Für Bedienstete mit bundesrechtlich geregeltem Dienstrecht sind die §§ 57 bis 58
   ausdrücklich ausgenommen. `kontaktpersonMoeglichBgld 6 .ja = .ja` und `gemeinsameKontaktpersonBgld` haben weder Eingabe noch
   Annahme im Kopf (nur `Foerderung` hat sie; das Prüfblatt liest sich, als wäre es erledigt).
4. **Befund „je Modellfunktion“ ist falsch** (`KtnLGlBG/Foerderung`, „Die Gehaltsklasse teilt den Bereich“). § 41 Abs 3 zählt je Ziffer
   (und Band) über alle dort genannten Modellfunktionen zusammen, etwa Raumpflege, Hauswartung und Fachtechnik gemeinsam. Wer dem
   Befund folgt, rechnet einen anderen Anteil.
5. **„Feststehend schlägt offen“ verletzt.** `mehrAlsDreiMonate` und `laengerAlsDreiMonateKtn` geben bei Beginn nach dem 28. immer
   `offen`: Urlaub 29. 1. bis 30. 1. (sicher kein Ruhen) und 31. 1. bis 31. 12. (sicher Ruhen), ebenso das Beispiel 30. 11. 2027 bis
   1. 5. 2028. Offen ist nur der Bereich um das Monatsende.

## Klasse 3 (kleiner)

6. `vorrangKtn` wendet § 79 Abs 15 auch auf Bestellungen zu Funktionen an (§ 41 Abs 2). Der Wortlaut nennt nur die „Aufnahme“; nach
   ihm gilt Abs 2 auch bei Ausschreibung vor 2022. Die Annahme steht im Docstring, ist aber fest verdrahtet (`none`), ohne Gegenlesart
   und ohne Eingabe Aufnahme/Funktion; der Dateikopf spricht nur von Aufnahmen.
7. `massnahmenNoetigBgld .nein _ = .ja`: § 21 Abs 3 nimmt nur aus. Dass die Maßnahme nach Abs 1 und 2 überhaupt geschuldet ist
   (geeignet, Person fachlich geeignet und verfügbar), muss als Annahme im Docstring stehen.
8. Die Annahme zum Anwendungsbereich in `KtnLGlBG/Foerderung` nennt nur Landeslehrpersonen, nicht die Landarbeiterinnen (§ 2 Abs 3).
9. `BgldGlBG/Verfahren` führt `p67/abs3`, `abs7`, `abs8` weiter als `@nicht-modelliert`, `Organe` trägt dafür jetzt `@key`.

## Klasse 4 (Prosa)

10. `imAmtBgld`, Docstring: „Vor dem 1. 10. 2026 bestellt: nicht geregelt.“ § 67 Abs 1, 3 und 7 regeln das; richtig ist „nicht modelliert“.
11. `amt_ohne_nachfolge_bleibtBgld` („an jedem Tag im Amt“) gilt nur ohne Endgrund nach § 46 Abs 2 Z 2 bis 7.
    `kontaktperson_nie_bis_fuenf` („gibt es keine Kontaktperson“): bewiesen ist nur, dass keine bestellt werden kann; Kontaktfrauen
    nach § 67 Abs 1 bleiben.
12. „§ 8 Abs. 4“ in § 42 Abs 1 K-LGlBG ist ein Verweis ins Leere (bestätigt: § 8 hat nur Ziffern). Nach AGENTS.md 8a gehören dazu
    eine Seite unter `site/fehler/` und ein Issue, nicht nur ein Befund.
13. `imAmtKtn` nimmt fünf Jahre für alle Ämter. Das stimmt, aber belegt ist nur § 55; §§ 58 Abs 2, 61 Abs 1, 63 Abs 1 und 65 Abs 1
    fehlen. § 70 Abs 4 nennt die Stellvertreterin der Beauftragten der Landeskrankenanstalten nicht.
14. `naechsterBerichtRechtzeitigKtn`: „alle zwei Jahre“ ab dem letzten Bericht ist eine Zählweise und gehört als Annahme in den Kopf.

## Prüfblatt und Grenzen der Prüfung
* Stichproben „keine Wirkung“: Bgld § 12, § 63 und K §§ 43/44 nachgelesen, zutreffend. Bgld § 43 ebenfalls; sein Abs 2 erstreckt die
  Regeln auf Ersatzmitglieder und Stellvertretungen. Die Zeile zu K § 42 („siehe Zeile unten“) verweist auf eine fehlende Zeile; der
  Vergleich der Fassungen (Cache) zeigt nur Änderungen im Wortlaut von Abs 2 Z 1.
  § 41 alt gegen neu: Gehaltsklassen und Vorrangregeln gleich, wie im Kopf behauptet.
* Rechtsprechung: vorläufig, Abfragen nicht wiederholt. Gesucht wurde laut Köpfen nur zu den neuen Gesetzen; ob auch zu den
  Vorgängern (Bgld. L-GBG, K-LGBG §§ zur Frauenförderung), sollte der Abschnitt sagen.
* Nicht geprüft: `lake build` und das Gate. `tools/stellen.py` meldet derzeit für die neuen Bgld-Module „kein Text“ (§§ 18 bis 21 u. a.);
  `stand/`, `AustrianLawLean.lean` und `site/module.md` sind noch nicht nachgezogen. Vor dem Commit erneut laufen lassen.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `rechtGehtUeberKtn` und `ersatzbestellungGebotenBgld` nehmen den Tag der Bestellung; eine verspätete Bestellung holt nichts zurück. Satz ersetzt durch `bestellrecht_bleibt_wer_rechtzeitig_bestellt`. |
| 2 | `imAmtBgld` und `imAmtKtn` haben die Eingabe `restEnde` für die Restperiode, mit Beispiel. |
| 3 | Annahme zu § 2 Abs 2 im Kopf von `BgldGlBG/Organe`. |
| 4 | Befund in `KtnLGlBG/Foerderung` berichtigt (je Ziffer und Band). |
| 5 | `mehrAlsDreiMonate` und `laengerAlsDreiMonateKtn` sind nur noch um das Monatsende offen, wenn der Anfangstag im Zielmonat fehlt. |
| 6 | Docstring von `vorrangKtn`: Bestellungen mit Ausschreibung vor 2022 sind nicht modelliert (`none`), keine Annahme zu Abs 15. |
| 7 | Voraussetzungen des § 21 Abs 1 und 2 als Annahme im Docstring. |
| 8 | Landarbeiterinnen (§ 2 Abs 3) genannt. |
| 9 | Die drei veralteten `@nicht-modelliert` in `BgldGlBG/Verfahren` entfernt. |
| 10, 11 | Docstrings berichtigt. |
| 12 | Nicht erledigt: Eine Seite unter `site/fehler/` verlangt ein Issue, das der Autor nicht anlegen darf, und die Fassungsgeschichte des § 8 ist nicht geprüft. Als offener Punkt an den Maintainer gemeldet. |
| 13 | Fundstellen §§ 58, 61, 65 im Kopf von `KtnLGlBG/Organe`. |
| 14 | Zählweise als Lesart im Kopf. |
| Prüfblatt | Zeile zu § 42 berichtigt. `tools/stellen.py`, `stand/` und die erzeugten Dateien prüft das Gate nach der Integration. |
