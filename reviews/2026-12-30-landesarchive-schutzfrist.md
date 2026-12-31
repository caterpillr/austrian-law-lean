# Review: Schutzfristen der Landesarchivgesetze (K-LAG § 12, NÖ AG § 12, Oö § 5, Wien § 10), 30. 12. 2026

Geprüft gegen die RIS-Texte (`.ris-cache/` und Gesamttexte). Alle sieben Fassungsdateien vorhanden. Klassen: 1 falsches Ergebnis/Zitat, 2 fehlende Bedingung/Grenze, 3 Aussage weiter als Satz, 4 Prosa.

## Befunde

**K1 (1)** `Landesarchive.personenLage`: bei `tod = .offen` immer `.offen`, auch wenn die allgemeine Frist noch läuft. Dann ist gesperrt (K-LAG § 12 Abs 1: „Archivalien unterliegen einer Schutzfrist von 20 Jahren“; Abs 3 kann nur zusätzlich sperren). Beispiel: NÖ, Beginn 2000-03-01, `.besonders`, Stichtag 2025-09-01. Fix: bei `none` und Stichtag < `allgemein` → `.laeuft allgemein`, sonst `.offen`.

**K2 (1)** `WrAG.lage`, `Fragen.frage_lar_wr_wertung`: `schutzwuerdig = .offen` gibt für die Akte von 2000 am 1. 9. 2025 „Das ist offen“. § 10 Abs 1: „darf das Archivgut erst 30 Jahre nach der letzten inhaltlichen Bearbeitung zur Benützung freigegeben werden“; Abs 2 verlängert nur. Richtig ist Nein, `.laeuft ⟨2030,3,1⟩`. Fix: `.offen` erst, wenn die Wertung das Ergebnis ändern kann; Frage mit einem älteren Beginn stellen (Ablauf vor dem Stichtag).

**K3 (1)** `NOeAG.lage` `.sonstigePersonenbezogen` → `.offen`. § 12 Abs 3 (seit 1. 9. 2025) nennt nur „besondere Kategorien personenbezogener Daten“, Straf- und Sicherheitsdaten; für alles andere gilt Abs 1 („allgemeine Schutzfrist von 30 Jahren“). Der Gesetzgeber hat „personenbezogene Daten einschließlich“ gestrichen; der Text schweigt nicht. `OOeAG` behandelt denselben Wortlaut als allgemeine Frist. Selbst bei offener Lesart ist `.offen` vor dem 30-Jahres-Tag falsch (Beispiel Z. 120: 2026-01-01, Frist bis 2030). Fix: `an allgemein`; Kopf, Befund, Beispiel, `frage_lar_noe_besonders` anpassen.

**K4 (2)** `Landesarchive.Tod`: die lebende Person fehlt (Regelfall). „dürfen erst mit dem Tod der betroffenen Person zugänglich gemacht werden“ → gesperrt; das Modell kann nur `.offen` (= ungeklärt) oder fälschlich `.nichtFeststellbar`. Fix: Konstruktor `lebt` mit eigener gesperrter Lage (ohne Enddatum).

**K5 (1)** `WrAG.lage`: Wiener Archivgesetz § 9 Abs 2 fehlt ganz (weder Feld noch „Nicht modelliert“): „Unterlagen, welche bereits vor der Ablieferung an die im § 4 genannte Stelle (Wiener Stadt- und Landesarchiv) öffentlich zugänglich waren, bleiben dies auch weiterhin.“ Das Modell gibt für solche Unterlagen `.laeuft`. Fix: Feld und `.keineSchutzfrist`.

**K6 (1)** `KLAG.lage`, ebenso `NOeAG.lage`, `OOeAG.lage`: „öffentlich zugänglich“ (K-LAG auch „zur Veröffentlichung bestimmt“) hebt auch die personenbezogene bzw. verlängerte Frist auf. Die Ausnahme steht nur in Abs 1; K-LAG Abs 3 („dürfen erst mit dem Tod …“) hat keine. Bei NÖ/Oö ist es höchstens eine Lesart und nirgends genannt. Fix: bei Abs-3-Unterlagen nicht `.keineSchutzfrist`, sondern Abs 3 anwenden oder `.offen` mit genannter Lesart.

**K7 (2)** Unterlagen von Funktionsträgern: Wien § 7 Abs 3 („30 Jahre nach dem Ausscheiden aus der jeweiligen Funktion gesondert, unter Verschluss“) ist nicht einmal unter „Nicht modelliert“ genannt. NÖ § 12 Abs 4 und Oö § 5 Abs 4 sind genannt, aber `lage` hat weder Feld noch ausgewiesene Annahme und kann `.abgelaufen` liefern, obwohl die Frist ab Ausscheiden läuft. Fix: Annahme in Kopf und Struktur oder Feld → `.nichtGeregelt`.

**K8 (2)** „Nicht modelliert“ lässt ergebnisändernde Bestimmungen aus. K-LAG: § 12 Abs 9 (amtlich „auch innerhalb der Schutzfrist jederzeit zulässig“), § 13 Abs 2 (Ausschluss „Nach Ablauf der Schutzfrist“), § 10 Abs 1 und 3 (Geheimhaltung; vereinbarte Zugangsregeln). NÖ: § 13 Abs 2, 4, 5, 6 (Abs 6: Nutzung „unzulässig“ auch nach Ablauf). Oö: § 6 Abs 1 Satz 2 (Übergeber), Abs 2 und 5 (auch nach Ablauf), § 7 Abs 2 (Deposita). Wien: § 9 Abs 3, § 10 Abs 5 (Nachlässe/Depotgut nach Übernahmevertrag).

**K9 (2)** `OOeAG.Archivgut`: § 5 gilt nur für „Öffentliches Archivgut“; weder Feld noch Annahme. „Sonstiges Archivgut von öffentlichem Interesse“ (§ 2 Z 2) bekäme still die 30 Jahre.

**K10 (2)** `OOeAG` Geltungsbeginn: Art. II Abs 2 LGBl 60/2025: „anhängige Übergaben, Anträge, Begehren und Verfahren sind nach den bisher geltenden Rechtsvorschriften weiterzuführen“ (ohne Vereinbarungsklausel). Fehlt im Modell und unter „Nicht modelliert“.

**K11 (2)** `OOeAG.lage`: die Vereinbarung wirkt auch auf die verlängerte Frist des Abs 3; sie steht nur in Abs 1. Offene Lesart, muss im Kopf genannt werden.

**K12 (2)** Alle vier Module: ein `geburt`/`tod`, also genau eine betroffene Person; bei mehreren (Regelfall einer Akte) fehlt die Annahme.

**K13 (2)** 100/110-Jahre-Grenze ohne Beispiele am Tag und danach (nur `.laeuft`); ebenso kein Beispiel 29. Februar.

**K14 (4)** Falsche Paragraphenangaben unter „Nicht modelliert“: K-LAG § 12 Abs 7 ist der Teilzugang, § 13 der „Ausschluss vom Zugang“ (nicht Nutzung/Reproduktion, die steht in § 15 Abs 3); § 5 sind die Aufgaben (Übernahme: §§ 7, 8). NÖ § 12 hat keine Abs 5 bis 8 (gemeint § 13 Abs 4 bis 7). Wien § 10 Abs 4 sind Auflagen, Abs 5 Nachlässe/Depotgut; nur Abs 6 ist amtlich/gerichtlich.

**K15 (3)** `Landesarchive`, Befunde: „läuft, am Jahrestag offen oder abgelaufen (`an_laeuft`, `an_am_tag`)“: für `abgelaufen` gibt es keinen Satz. Fix: `an_abgelaufen`.

**K16 (4)** `Landesarchive`, Lesart Jahrestag: erster Satz „Der Jahrestag der Frist ist der erste Tag, an dem das Archivgut freigegeben ist“ widerspricht „Am Jahrestag selbst steht deshalb `offen`“. `Tod.nichtFeststellbar`: „unverhältnismäßigem Aufwand“ ist K-LAG; NÖ/Oö „großem Aufwand“, Wien nur „nicht feststellbar“ (ohne Aufwandsklausel, im Wiener Modul nennen).

**K17 (4)** `Fragen`: „fragt das Modell als offen“ (NÖ); „Ist die betroffene Person … eingewilligt“ → „Hat … eingewilligt“; Oö-Frage nennt das Aktendatum (1994) nicht, von dem die Antwort abhängt.

## Ohne Befund

Wortzitate „…“ in den vier Köpfen und Docstrings: Keine Befunde. Zahlen 20/30 und 100/110, Fristbeginn, Wirkung der Einwilligung, Tag davor/Tag/Tag danach bei bekanntem Tod und Jahrestag: Keine Befunde.
Fassungsdaten (1. 1. 2023, 1. 9. 2025, 25. 5. 2018): Keine Befunde. „2018 bis 2025 alle personenbezogenen Daten erfasst“ (NÖ Abs 3): trifft zu.
Nicht prüfbar: Wiener Fassung vom 1. 6. 2024, ältere K-LAG-Fassungen und die Rechtsprechungsabfragen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1 (1) | `personenLage` bei offenem Tod: `mitOffenerWertung` (laufende allgemeine Frist bleibt `laeuft`, sonst `offen`). Shared `Landesarchive/Schutzfrist.lean`. |
| K2 (1) | Wien: `.offen` bei schutzwürdig nutzt `mitOffenerWertung`; Frage `frage_lar_wr_wertung` auf `laeuft` umgestellt, Beispiel mit abgelaufener allgemeiner Frist gibt `offen`. |
| K3 (1) | NÖ: sonstige personenbezogene Daten fallen unter Absatz 1 (`an allgemein`); Kopf, Befund, Beispiel `beispielSonstige`, Frage angepasst. Lesart bleibt im Kopf benannt. |
| K4 (2) | offen (PR.md): lebende Person (`Tod`-Konstruktor `lebt`) fehlt; eigene Lage ohne Enddatum nötig. |
| K5 (1) | Wien: Feld `vorAblieferungOeffentlich` (§ 9 Abs 2, Wortlaut geprüft) → `keineSchutzfrist`; Beispiel. |
| K6 (1) | Ausnahme öffentlich vor Übergabe hebt die Regel nach dem Tod nicht auf: `personenLageOhne` (K-LAG, NÖ, Oö). |
| K7 (2) | offen (PR.md): Funktionsträger-Unterlagen; Wien § 7 Abs 3 nun in „Nicht modelliert“, NÖ/Oö-Abs 4 bleiben ausdrücklich ausgenommen. |
| K8 (2) | Teilweise: Nicht-modellierte Bestimmungen ergänzt (K-LAG § 12 Abs 9, § 13; NÖ § 13 Abs 2, 4 bis 7; Oö § 6, § 7 Abs 2; Wien § 9 Abs 3, § 10 Abs 4 bis 5). Eine Bestimmung-für-Bestimmung-Prüfung des Ausschlusses ist offen (PR.md). |
| K9 (2) | Oö: Feld `oeffentlichesArchivgut`, sonst `offen`; Beispiel. |
| K10 (2) | Oö: Übergangsrecht LGBl. 60/2025 in „Nicht modelliert“ genannt; nicht geprüft. |
| K11 (2) | Oö: Lesart „Vereinbarung nur für Absatz 1“ im Kopf ausgewiesen. |
| K12 (2) | offen (PR.md): genau eine betroffene Person je Archivgut ist Annahme, mehrere Personen sind nicht modelliert. |
| K13 (2) | offen (PR.md): Beispiele am 100/110-Jahres-Tag und zum 29. Februar fehlen. |
| K14 (4) | Paragraphenangaben in „Nicht modelliert“ korrigiert (K-LAG §§ 7, 8, 12 Abs 7, 13, 15 Abs 3; NÖ § 13; Wien § 10 Abs 4 bis 5). |
| K15 (3) | `an_abgelaufen` ergänzt und im Befund genannt. |
| K16 (4) | Jahrestag-Lesart im Kopf neu gefasst; Todesklausel „mit großem/unverhältnismäßigem Aufwand“ bleibt Gesetz-spezifisch (Wien ohne Aufwandsklausel). |
| K17 (4) | Frage-Formulierungen angepasst („Hat … eingewilligt“, Aktenjahr 1994 genannt). |
