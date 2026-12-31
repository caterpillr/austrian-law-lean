# Review vor PR: Schutzfristen der Landesarchivgesetze (K-LAG, NÖ, Oö, Wien), 30. 12. 2026

Geprüft gegen die Gesetzestexte; nicht gebaut, kein RIS. Klassen nach `semantische-pruefung`: 1 verdrehte Ungleichung/Rundung, 2 Widerspruch oder falsches Ergebnis, 3 überzogene Aussage, 4 Unschärfe.
Blindschritt nur eingeschränkt: Die Ausgabe der Fragesätze enthielt die Antworten. Aus dem Text abgeleitet stimmen die acht Ergebnisse; die Vorbehalte stehen unter F5.
Klasse 1: keine Befunde. Zahlen 20/30 und 100/110, Fristbeginn, „und/oder“, Einwilligung, „später von beiden“ und Geltungsbeginn im Code: keine Befunde.

## Befunde

**F1 (2)** `AustrianLawLean/NOeAG/Schutzfrist.lean:11-13`: Kopf sagt für „sonstige“ personenbezogene Daten „die Funktion gibt dafür `offen`“. `lage` (Z. 104) gibt `an allgemein`, ebenso Z. 14-15, die Befunde und `beispielSonstige`. Rest der alten Lesart; § 12 Abs 3 nennt nur besondere Kategorien, Straf- und Sicherheitsdaten.
Fix: den Satz „Ob ‚sonstige‘ … gibt dafür `offen`“ streichen.

**F2 (2)** `AustrianLawLean/OOeAG/Schutzfrist.lean:96` gegen `:42-43`: Kopf: Vereinbarung wirkt nur auf Abs 1, für Abs 3 „Lesart: nein“. Code: `vereinbarung = true` gibt auch bei `besonders` ohne Einwilligung immer `offen`, selbst wenn die Frist nach Abs 3 sicher noch läuft (Geburt 1930, Tod nicht feststellbar, Stichtag 2026: richtig `laeuft` 2030-06-01).
Fix: in diesem Fall `mitOffenerWertung <Tag nach Abs 3> stichtag` (Tod offen: `offen`); mindestens die „Lesart: nein“ streichen und `offen` für beide ausweisen.

**F3 (2)** Funktionsträger: nicht bloß unvollständig, sondern falsches Ergebnis. NÖ § 12 Abs 4 (mit § 9 Abs 2), Oö § 5 Abs 4, Wien § 7 Abs 3: Frist ab Ausscheiden. Beispiel: letzte Bearbeitung 1990, Ausscheiden 2010: Text gesperrt bis 2040, `lage` `abgelaufen`. `NOeAG/Schutzfrist.lean:36-37` behauptet, `lage` gebe „deshalb keine Auskunft“; das stimmt nicht.
Fix: je Modul Pflichtfeld `funktionstraegerUnterlagen : Bool` → `nichtGeregelt`.

**F4 (2)** Übernommene private Unterlagen: K-LAG § 10 Abs 3 („gelten … die besonderen Zugangsregelungen“, vereinbart oder letztwillig) und Wien § 10 Abs 5 (Nachlässe, Depotgut: Übernahmevertrag) verdrängen § 12 bzw. § 10. `lage` liefert trotzdem `laeuft`/`abgelaufen`. `WrAG/Schutzfrist.lean:35-36` sagt „`lage` nicht bestimmt“, die Funktion ist aber total. K-LAG nennt Abs 3 nur beiläufig bei §§ 7, 8 (`KLAG/Schutzfrist.lean:37`).
Fix: Pflichtfeld `vertraglicheZugangsregel : Bool` → `offen` (K-LAG, Wien).

**F5 (3)** `AustrianLawLean/Fragen/Landesarchive.lean` (ab Z. 19): „Dürfen Sie … einsehen? Nein“ bzw. „Zugang … frei“ sagt mehr als die Lage. Vor Ablauf gibt es Zugang auf Antrag (K-LAG § 12 Abs 4; NÖ § 13 Abs 4; Oö § 6 Abs 3 „ist zu ermöglichen“; Wien § 10 Abs 3), nach Ablauf kann er ausgeschlossen sein (K-LAG § 13 Abs 2, Frage am 11. Mai 2024; NÖ § 13 Abs 6).
Fix: ein Satz im Modulkopf der Fragen: „Antwort nur zur Schutzfrist; Zugang auf Antrag und Ausschluss nach Ablauf sind nicht geprüft“, und „Zugang frei“ → „Schutzfrist abgelaufen“.

**F6 (2)** Genau eine betroffene Person: in keinem der vier Modulköpfe ausgesprochen (die Erledigung von K12 nennt es Annahme, im Code steht sie nicht). Wer bei einer Akte mit zwei Personen die verstorbene einträgt, erhält `abgelaufen`, obwohl die andere lebt.
Fix: Satz im Kopf: „eine betroffene Person; bei mehreren je Person prüfen, abgelaufen erst, wenn für alle `abgelaufen`“.

**F7 (2, Unvollständigkeit)** Lebende Person, `Landesarchive/Schutzfrist.lean:45-53`: nie fälschlich `abgelaufen` (mit `.offen`: `laeuft` oder `offen`). Aber nach Ablauf der allgemeinen Frist steht `offen`, obwohl der Text sicher sperrt („erst mit dem Tod“).
Fix: `Tod.lebt` und `Lage.gesperrtBisTod`; kleiner: Docstring von `Tod.offen` sagt, dass die lebende Person nicht darstellbar ist.

**F8 (4)** `Fragen/Landesarchive.lean:46-49`: Die NÖ-Frage nennt nur „1930 geboren“, die Antwort „1. Juni 2040“. Fix: „am 1. Juni 1930 geboren“.

**F9 (4)** `OOeAG/Schutzfrist.lean:40-41`: „betrifft Übergaben vor 2025-09-01“ ist falsch. Art. II Abs 2 LGBl 60/2025 betrifft die am 1. 9. 2025 *anhängigen* Übergaben, Anträge, Begehren und Verfahren. Ein falsches „frei“ entsteht nicht: Neu ist laut Kopf nur die Vereinbarung, mit ihr gibt das Modell `offen`.
Fix: „am 1. 9. 2025 anhängige Übergaben, Anträge, Begehren und Verfahren: bisheriges Recht, nicht modelliert“.

**F10 (4)** Fehlende Randbeispiele (100/110-Jahres-Tag und Tag danach, 29. Februar): kein falsches Ergebnis (`an`, `plusJahre` mit Klemmregel). Fix: je Gesetz zwei `example` am 100/110-Tag und danach, eines zum 29. Februar.

**F11 (4)** `Landesarchive/Schutzfrist.lean:49`: `nichtFeststellbar` sagt „unverhältnismäßigem Aufwand“; NÖ/Oö „großem Aufwand“, Wien kennt keine Aufwandsklausel. Fix: Docstring neutral, Wien: „nur wirklich nicht feststellbar“. `KLAG/Schutzfrist.lean:46-47`: Satz „Der Verweis auf die 2025-09-01-Fassung …“ ist unverständlich; streichen.

## Offene Punkte des früheren Reviews

Lebende Person: F7 (unvollständig). Funktionsträger: F3 (falsches Ergebnis). Ergebnisändernde Bestimmungen: F4, F5 (falsch bzw. überzogen). Eine Person: F6. Randbeispiele: F10 (unvollständig). Oö-Übergang: F9 (Text geprüft, nur Prosa falsch).

## Erledigung

* F1: Satz gestrichen. F2: bei Vereinbarung und laufender Frist nach § 5 Abs 3 jetzt `laeuft`, sonst `offen`.
* F3: Pflichtfeld `funktionstraegerUnterlagen` (NÖ, Oö, Wien) gibt `nichtGeregelt`. F4: Pflichtfeld `vertraglicheZugangsregel` (K-LAG, Wien) gibt `offen`.
* F5: Vorbehaltssatz im Kopf der Fragen, „frei“ ersetzt. F6: Annahme „eine betroffene Person“ in allen vier Modulköpfen.
* F7: `Tod.lebt` und `Lage.gesperrtBisTod`, je Gesetz ein Satz, dass zu Lebzeiten ohne Einwilligung nie freigegeben wird.
* F8, F9, F11: Texte berichtigt. F10: Randbeispiele am Tag und danach sowie zum 29. Februar.
