# Pflichtexemplare (§§ 43 bis 45 MedienG, Pflichtablieferungsverordnung)

Neu: die Module `MedienG/Bibliotheksstuecke` und `MedienG/BibliotheksstueckeOnline`, die Fragen `Fragen/Pflichtexemplare`
und die Seite `pflichtexemplare.html` mit Entscheidungsbaum. Stand RIS 24. 12. 2026. Keine vorhandenen Ergebnisse oder Signaturen geändert.

## Befunde des Reviews

| Nr. | Ergebnis |
|---|---|
| K1-1 | erledigt: Seite nennt 2 Stück bei Büchern und Zeitschriften, 1 beim sonstigen Medienwerk |
| K1-2 | erledigt: beide Lesarten in beide Richtungen, dazwischen offen (Beispiele 31. 5. 2027, 31. 1. 2028) |
| K1-3 | erledigt: Herkunft und Hilfsmittel nach § 50 in `OnlineMedium`, Seite ergänzt |
| K1-4 | erledigt: alle Voraussetzungen des § 44 Abs 6 auf der Seite und am Feld `klein` |
| K1-5 | erledigt: Impressumsatz nimmt die Werke nach § 50 aus |
| K1-6 | erledigt: Lizenzaufwand genannt, ‚nur‘ gestrichen |
| K2-1 | erledigt: Kosten und wiederholte Aufforderung, Ausgang `erstVerstaendigen` |
| K2-2 | erledigt: Medientyp und ‚richtet sich an die Allgemeinheit‘ |
| K2-3 | erledigt: Präsentation des Medieninhabers, als `Wertung` |
| K2-4 | erledigt: ‚und erscheint‘, Herstellungsort beim Bundesland |
| K2-5 | erledigt: Medienunternehmen als Regelfall genannt |
| K2-6 | erledigt: Tourismus als eigener Fall `tourismusWerbung`, Docstring und Liste vollständig |
| K2-7 | erledigt: `verguetung` kennt das kleine Werk (keine Vergütung) |
| K3-1 | erledigt: keine Strafe nach § 45, Gegenlesart im Moduldoc, Frist offen |
| K3-2 | erledigt: Ausnahme für ausländische Medienunternehmen beim Herstellersatz |
| K3-3 | erledigt: Liste mit Stückzahlen |
| K3-4 | erledigt: ‚zur früheren Rechtslage‘ |
| K3-5 | erledigt: ‚primär‘ und ‚ohne Gedanken mitzuteilen‘ |
| K3-6 | erledigt: öffentliches Interesse, Kostenverhältnis, ‚angemessener Aufwand‘, ‚als Werk‘, einmalige unvermeidliche Kosten |
| K3-7 | erledigt: Satz gestrichen (keine passende Frage zum Impressum) |
| K3-8 | erledigt: elektronische Form (UG, HG), Sperre bis fünf Jahre, künstlerische Arbeiten |
| K3-9 | erledigt: jede Auflage |
| K4-1 | erledigt: ‚verlegt‘, ‚zwei weitere Bibliotheken‘ |
| K4-2 | erledigt: Karfreitag auf der Seite |
| K4-3 | erledigt: `fristFuer` liefert `Fristlage` (keine Pflicht, Pflicht offen, Frist offen, vor der Fassung, Ende) |
| K4-4 | erledigt: `ablieferungsfrist` hat den Tag der Verständigung und die Komplexität als Eingaben |
| K4-5 | erledigt: Marke zu § 43b Abs 4 bei `ablieferung` |
| K4-6 | erledigt: Satz zum Weg auf der Seite und in den Antworten; Monatsfrist im Selbstverlag-Satz bewiesen |
| K4-7 | erledigt: Name der Universitätsbibliothek Klagenfurt ohne Link (Abfrage mit 444) |

Zusätzlich: `pflicht` verneint ein Werk ohne inländischen Verlag und ohne inländische Herstellung jetzt auch bei offener
Frage nach § 50 Z 1.

## Entscheidungsbaum

Neu `MedienG/DiagrammPflichtexemplare` mit zwei Bildern auf der Seite: wer verpflichtet ist und was abzuliefern ist, und je
Bundesland die Stellen mit Stückzahlen aus `stellenDruck`. Bewiesen: Ergebnis des Baums gleich `pflicht` für alle erfragten
Angaben (`baum_wie_pflicht`), jeder Weg folgt Pfeilen (`weg_folgt_pfeilen`), beide Bilder wohlgeformt und verlinkt. Von
Hand: die Frage nach dem größeren Kreis, die Bezeichnung ‚Sie‘ oder ‚Verlag‘, die Texte der Kästen; amtliche und
fremdstaatliche Werke und Datenträger fehlen im Bild. `tools/dot_export.sh` zeichnet das Länderbild von links nach rechts.

## Funktion, Stelle, tragende Worte

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `stellenDruck` | § 1 PflAV | „folgende Anzahl von Bibliotheksstücken auf eigene Kosten abzuliefern“ |
| `stellenMedien` | § 8 PflAV | je ein Stück an die Nationalbibliothek und zwei Bibliotheken des Landes |
| `angebote`, `angebotErfuellt` | §§ 2, 9 PflAV, § 43 Abs 3 MedienG | „beim erstmaligen Erscheinen zum laufenden Bezug angeboten wird“ |
| `periodisch` | § 1 Abs 1 Z 5 MedienG | „wenigstens viermal im Kalenderjahr“ |
| `selbstverlegerIstMedieninhaber` | § 1 Abs 1 Z 8 lit b MedienG | „dessen Herstellung und Verbreitung entweder besorgt oder veranlasst“ |
| `pflichtiger` | § 43 Abs 1, 2 MedienG | „trifft den Hersteller eines Druckwerkes, wenn dieses im Ausland verlegt wird und erscheint“ |
| `pflicht` | §§ 43, 43a, 50 MedienG, §§ 5, 12 PflAV | „gelten die §§ 1 bis 4 nicht“ |
| `einordnung` | § 43a MedienG, §§ 6, 7 PflAV | „mit Ausnahme von Schallträgern und Trägern von Laufbildern“ |
| `ablieferungsfristEnde` | § 44 Abs 1 MedienG | „binnen einem Monat nach Beginn der Verbreitung“ |
| `verguetung` | § 44 Abs 3, 4 MedienG | „nicht binnen sechs Wochen zurückgestellt“ |
| `strafe` | §§ 45 Abs 2, 4, 50 MedienG | „mit Geldstrafe bis zu 2 180 Euro zu bestrafen“ |
| `ablieferung` | §§ 43b Abs 3 bis 5, 44 Abs 5, 6, 50 MedienG | „entsteht mit der schriftlichen Aufforderung“ |
| `ablieferungsfrist` | § 44 Abs 1a MedienG | „verlängert sich die Frist zur Ablieferung um einen weiteren Monat“ |
| `verstaendigungNoetig`, `anteilNationalbibliothek` | § 44 Abs 5, 6 MedienG | „den diesen Betrag übersteigenden Anteil“ |
| `sperreZulaessig` | § 43d Abs 1 MedienG | „für einen Zeitraum von bis zu einem Jahr ab Ablieferung“ |

## Auslegungen

1. Fällt das Ende der Monatsfrist auf einen freien Tag, gilt der nächste Werktag (Art 5 EuFrÜb); Karfreitag bleibt offen.
2. Beim zweiten Monat nach § 44 Abs 1a sind zwei Lesarten möglich. Ergeben sie verschiedene Tage, ist das Ende zwischen dem
   früheren und dem späteren offen.
3. Fristen werden nur für einen Beginn ab dem 27. 3. 2010 beantwortet.
4. Für kleine Werke (§ 50 Z 4) bleibt die Frist offen; keine Strafe nach § 45 und keine Vergütung nach § 44 (beide nicht
   anzuwenden). Gegenlesart zur Strafe im Moduldoc.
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

Erster Lauf vor dem Review über beide Module: 292 gültige Mutanten, 265 erkannt, 27 überlebt; nach weiteren Beispielen
2 gleichwertige. Nach der Überarbeitung nur die geänderten Definitionen (`-j 1`):

- `MedienG/Bibliotheksstuecke` (`pflicht`, `kleinwerkAnNationalbibliothek`, `fristFuer`, `verguetung`, `strafe`): 31 gültig,
  31 erkannt.
- `MedienG/BibliotheksstueckeOnline`: 66 gültig, 62 erkannt. Mit dem Beispiel zum 31. 1. 2024 wird einer mehr erkannt; 3
  überleben und ändern kein Ergebnis (der gleiche Wert in beiden Zweigen in `verstaendigung`; zwei Karfreitagsangaben in
  `verlaengertesEnde`, die nie das frühere Ende bestimmen).
- `MedienG/DiagrammPflichtexemplare`: 71 gültig; nach dem Satz `weg_nennt_verpflichtete` überleben nur die Schrittgrenze
  in `weg` mit 9 oder 11 statt 10 (gleichwertig, der längste Weg hat 7 Schritte). `wegAb`, `stellenZeile` und `landKasten`
  haben keinen gültigen Mutanten.

## Prüfungen

Module und Fragen gebaut (`--wfail`), dazu die Module der Diagramme für den Export. Modultabellen, Stellen (68/68 Absätze,
148/148 Sätze), Hinweise (0 Fehler), Zitate, Kernlogik (keine neuen Verstöße), Quellen ohne Selbsttests, DOT-Dateien.
`verify/test_pflichtexemplare.py` vergleicht die Tabellen der Seite und die Kästen des Länderbilds mit `stellenDruck`.
Kein Gate, kein Vollbau, die Webseite nicht gebaut.

## Offenes

- Landesrecht (eigene Ablieferungspflichten) nicht durchsucht.
- Kein Eintrag bei den Befunden der Webseite: Die Lücke bei kleinen Werken ist Auslegungssache.
- Das Entscheidungsbild ist breiter als ein Handyschirm und wird dort seitlich verschoben.
