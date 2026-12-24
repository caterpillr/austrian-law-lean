# Pflichtexemplare (§§ 43 bis 45 MedienG, Pflichtablieferungsverordnung)

Neu: die Module `MedienG/Bibliotheksstuecke` und `MedienG/BibliotheksstueckeOnline`, die Fragen `Fragen/Pflichtexemplare`
und die Seite `pflichtexemplare.html`. Stand RIS 24. 12. 2026. Keine vorhandenen Ergebnisse oder Signaturen geändert.

## Funktion, Stelle, tragende Worte

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `stellenDruck` | § 1 PflAV | „folgende Anzahl von Bibliotheksstücken auf eigene Kosten abzuliefern“ |
| `stellenMedien` | § 8 PflAV | je ein Stück an die Nationalbibliothek und zwei Bibliotheken des Landes |
| `angebote`, `angebotErfuellt` | §§ 2, 9 PflAV, § 43 Abs 3 MedienG | „beim erstmaligen Erscheinen zum laufenden Bezug angeboten wird“ |
| `periodisch` | § 1 Abs 1 Z 5 MedienG | „wenigstens viermal im Kalenderjahr“ |
| `selbstverlegerIstMedieninhaber` | § 1 Abs 1 Z 8 lit b MedienG | „dessen Herstellung und Verbreitung entweder besorgt oder veranlasst“ |
| `pflichtiger` | § 43 Abs 1, 2 MedienG | „trifft den Hersteller eines Druckwerkes, wenn dieses im Ausland verlegt wird und erscheint“ |
| `pflicht` | §§ 43a, 50 MedienG, §§ 5, 12 PflAV | „gelten die §§ 1 bis 4 nicht“ |
| `einordnung` | § 43a MedienG, §§ 6, 7 PflAV | „mit Ausnahme von Schallträgern und Trägern von Laufbildern“ |
| `ablieferungsfristEnde` | § 44 Abs 1 MedienG | „binnen einem Monat nach Beginn der Verbreitung“ |
| `verguetung` | § 44 Abs 3, 4 MedienG | „nicht binnen sechs Wochen zurückgestellt“ |
| `strafe` | § 45 Abs 2, 4 MedienG | „mit Geldstrafe bis zu 2 180 Euro zu bestrafen“ |
| `ablieferung` | § 43b Abs 3 bis 5 MedienG | „entsteht mit der schriftlichen Aufforderung“ |
| `ablieferungsfrist` | § 44 Abs 1a MedienG | „verlängert sich die Frist zur Ablieferung um einen weiteren Monat“ |
| `verstaendigungNoetig`, `anteilNationalbibliothek` | § 44 Abs 5, 6 MedienG | „den diesen Betrag übersteigenden Anteil“ |
| `sperreZulaessig` | § 43d Abs 1 MedienG | „für einen Zeitraum von bis zu einem Jahr ab Ablieferung“ |

## Auslegungen

1. Fällt das Ende der Monatsfrist auf einen freien Tag, gilt der nächste Werktag (Art 5 EuFrÜb); Karfreitag bleibt offen.
2. Beim zweiten Monat nach § 44 Abs 1a sind zwei Lesarten möglich. Ergeben sie verschiedene Tage, ist das Ende offen.
3. Fristen werden nur für einen Beginn ab dem 27. 3. 2010 beantwortet.
4. Für kleine Werke (§ 50 Z 4) bleiben Frist und Strafe offen.
5. Ausländisches Medienunternehmen ohne fast ausschließliche Inlandsverbreitung: keine Pflicht (§ 50 Z 1), auch bei
   Herstellung im Inland (§ 43 Abs 2).
6. Ob angebotene Stücke in die Höchstzahlen zählen, ist ungesagt; beide Lesarten sind eingehalten.
7. Wann die sechs Wochen für die Rückstellung beginnen, ist ungesagt; ob rechtzeitig zurückgestellt wurde, ist Eingabe.
8. § 45 Abs 2 nennt § 43b nicht: Strafe für Online-Medien erst über einen Bescheid.
9. Die Vergütung ist die Hälfte des Ladenpreises je Teil, ohne Rundung.

## Gesucht

- Verordnung: Pflichtablieferungsverordnung (BGBl. II 271/2009 idF 95/2010), Gesetzesnummer 20006424.
- Rechtsprechung zu §§ 43 bis 45 bei OGH, VwGH, VfGH, LVwG: VwGH 98/01/0290 (alte Verordnung, eigene Kosten) und
  LVwG NÖ AV-1123/001-2023 (Bescheid ohne Leistungsfrist aufgehoben; nicht modelliert). Zu ISBN nichts beim VwGH.
- Außerhalb des MedienG: § 86 UG, § 49 HG, § 19 FHG (Abschlussarbeiten, auf der Seite genannt, nicht modelliert).
  Amtliche Werke sind ausgenommen (§ 50 Z 3). Im Filmförderungsgesetz keine Ablieferungspflicht gefunden.
- ISBN und ISSN kommen im MedienG nicht vor.

## Mutation

Erster Lauf über beide Module: 292 gültige Mutanten, 265 erkannt, 27 überlebt. Nach weiteren Beispielen wurden die
betroffenen Definitionen neu mutiert: 2 überleben, beide gleichwertig (`ablieferungsfrist`, Karfreitagsangabe im
späteren der beiden Enden).

## Prüfungen

Module und Fragen gebaut (`--wfail`); Stellen, Hinweise, Zitate (keine neuen Fehlzitate), Kernlogik, Quellen ohne
Selbsttests, RIS- und Gesetzestests, Prüfsummen, Rechtsprechungstest, Seitenprüfung. Ein neuer Test vergleicht die
Tabellen der Seite mit `stellenDruck`. Kein Gate, kein Vollbau.

## Offenes

- Landesrecht (eigene Ablieferungspflichten) nicht durchsucht.
- Die Universitätsbibliothek Klagenfurt antwortet automatischen Abfragen mit einer Schutzseite; Link vor Veröffentlichung
  einmal im Browser ansehen.
- Kein Eintrag bei den Befunden der Webseite: Die Lücke bei kleinen Werken ist Auslegungssache.
