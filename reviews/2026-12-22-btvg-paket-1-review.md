# Review BTVG Paket 1 (ddee7386..b46655c8)

## Befunde

1. **Klasse 1, § 14 Abs 1 (Fassung bis 2001)**, `BTVG/Uebergang.lean:342` (`zinsaufschlag`, Satz `zinsen_je_regime`, Lesart im Kopf :74). Für Zinstage bis 31. 12. 2001 liefert die Funktion den Diskontsatz. Nach § 1 Abs 1 1. Euro-JuBeG (BGBl. I Nr. 125/1998, Verfassungsbestimmung; Fassung vom 1. 1. 2000 im RIS gelesen) tritt aber „mit 1. Jänner 1999 an seine Stelle der Basiszinssatz“, und zwar in allen Bundesgesetzen. Richtig: Diskontsatz bis 31. 12. 1998, ab 1. 1. 1999 Basiszinssatz. Die Lesart zum Übergang 2002 entfällt damit, weil sich 2002 am Bezugssatz nichts ändert. Testfall ergänzen: 31. 12. 1998 / 1. 1. 1999.
2. **Klasse 1, § 9 Abs 3**, `BTVG/Sicherung.lean:444` (`lastenfreiheitGesichert`). `anderesVereinbart = true` macht auch die Freistellungsvereinbarung nach Satz 2 entbehrlich (`lastenfreiheitGesichert true false false = true`). Der Vorbehalt „Sofern nicht etwas anderes vereinbart worden ist (§ 4 Abs. 1 Z 6)“ steht nur in Satz 1 und meint zu übernehmende Lasten. Eine einzige übernommene Last darf die Freistellung von der Bauträgerhypothek nicht wegfallen lassen. Richtig: Satz 2 unabhängig verlangen; bei Satz 1 nur die vereinbarten Lasten ausnehmen.
3. **Klasse 1, § 6 Abs 2**, `BTVG/Vertrag.lean:399-406` (`vertraglicherRuecktritt`, Fall Z 2). Es fehlt der Tag der Rücktrittserklärung. Mit `nachgekommen = false` kommt `.ja`, auch wenn die Nachfrist noch läuft. Richtig: Rücktritt erst nach Fristablauf (Tag als Eingabe, beidseitiger Grenzfall).
4. **Klasse 1, § 5 Abs 3 alt**, `BTVG/Uebergang.lean:275` (`foerderungEndeAlt`). Eine Belehrung vor der Information startet die Wochenfrist. Beispiel: Information 1. 3., Belehrung 1. 2. ergibt Ende 8. 2., also vor der Information. Nach „gleichzeitig oder nachher“ zählt sie nicht; dann bleibt das Monatsende.
5. **Klasse 2, § 5 Abs 1 alt**, `BTVG/Uebergang.lean:261` (`ruecktrittRechtzeitigAlt`). Der Tatbestand fehlt (Mitteilung nicht eine Woche vor der Vertragserklärung). Die Funktion sagt `.ja`, auch wenn gar kein Rücktrittsrecht entstanden ist. Richtig: Vorlauf als Eingabe.
6. **Klasse 2, § 1 Abs 2 Satz 1 mit § 37 Abs 1 WEG 2002**, `BTVG/Vertrag.lean:136` (`@nicht-modelliert`), `BTVG/Ratenplan.lean:522` (`pruefen`). § 37 Abs 1 WEG macht Zahlungen eines Wohnungseigentumsbewerbers erst mit der Anmerkung nach § 40 Abs 2 fällig, auch bei Garantie nach § 8 BTVG. Kein BTVG-Modul nennt das. `pruefen` mit `sicherungLiegtVor = true` kann also „eingehalten“ sagen, obwohl nicht gezahlt werden muss. Richtig: im Kopf und in den Fragen zu Wohnungseigentum ausweisen oder verknüpfen. Die Begründung „ohne eigene Rechtsfolge“ trägt hier nicht: Die Regel wirkt zugunsten des Käufers.
7. **Klasse 2, § 7 Abs 7**, `BTVG/Sicherung.lean:480`. Die unmittelbare Haftung des Prüfers gegenüber dem Erwerber ist nur `@nicht-modelliert`. Die gleichartige Regel des § 13 Abs 2 und 3 ist modelliert (`haftetUnmittelbar`). Zudem hängt der Marker an `pfandTauglich`. Richtig: modellieren, Haftungsrahmen offen lassen.
8. **Klasse 2, § 9 Abs 4 Satz 3**, `BTVG/Ratenplan.lean:453`. „Keine Rechenregel“ trägt nicht: `zusatzHoeheReicht` prüft nur die 10 %. Eine Zusatzsicherheit, die nur die Rückzahlung deckt, besteht damit unbeanstandet. Richtig: Deckungsumfang (alle vermögenswerten Nachteile) als Eingabe prüfen.
9. **Klasse 2, § 4 Abs 4**, `BTVG/Ratenplan.lean:626,640`. `haftruecklassZeitraum` hat keine Untergrenze (ein Tag vor der Übergabe ergibt `true`). `haftruecklassPflichtErfuellt` nimmt mit `garantie : Bool` jeden Garanten an, obwohl das Gesetz die Rechtsträger des § 8 Abs 3 verlangt (`garantZulaessig` gibt es).
10. **Klasse 2, § 10 Abs 2 Z 2 alt**, `BTVG/Uebergang.lean:293` (`hoechstAnteilAlt`). Die 3 % sind auch „bei vereinbarter vorzeitiger Übernahme“ fällig. Das fehlt als Eingabe und unter „Nicht modelliert“.
11. **Klasse 3**, `BTVG/Gesetzeskopf.lean:50` (`stammfassung_und_novellen`), ebenso `pruefgegenstaende_vollstaendig`, `alle_fuenf_mitteilungen`, `pflichten_vollstaendig`. Diese Sätze wiederholen nur die Definition, um Mutanten zu töten; sie haben keinen Rechtsgehalt. Richtig: als Mutationswächter ausweisen oder streichen.
12. **Klasse 4, Übergangsrecht**, `BTVG/Uebergang.lean:68`. „Ein alter Vertrag bekommt nie still das heutige Recht“ stimmt nur für die zwei Hüllen `ratenplanPruefenAm` und `ruecktrittPruefenAm`, und diese nutzt außer einer Frage niemand. Alle übrigen Funktionen haben keinen Vertragstag und rechnen heutiges Recht (Liste unter Zusatzfrage 1). Richtig: Satz einschränken und die Abweichungen der Vorfassungen nennen.
13. **Klasse 4, § 5 Abs 3 und 4**, `Fragen/Bautraeger.lean:39-40` (`frage_ruecktritt_sechs_wochen`, Text älter als das Paket). Die Antwort „Nein“ klingt endgültig. Richtig: „nach § 5 Abs 1 und 2 nicht; Förderungsrücktritt (Abs 3) und Rechte nach anderen Bestimmungen (Abs 4 Satz 3) bleiben“.
14. **Klasse 4, Befundseite**, `site/befunde.md:89`. Die Aussage zu den Ratenplänen A und B steht ohne „nur Verträge nach dem 30. 6. 2008“.
15. **Klasse 4, Rechtsprechung**, Köpfe aller neuen Module. „Nicht abgefragt: VwGH und VfGH“. Jetzt abgefragt (22. 12. 2026): keine Rechtssätze zu `BTVG` (Norm §7, §10, §17 und Suchwort). Entscheidungstexte: VfGH 0, VwGH 6, darunter Ra 2018/04/0175 (GewO-Strafsache mit § 2 Abs 1 und 4 BTVG). Einordnen oder als nicht einschlägig vermerken. In `BTVG/Sicherung.lean:72ff` verweist RS0132312 außerdem auf `BTVG.Treuhaender`, wo er nicht steht.
16. **Klasse 4, Paketbericht**. Unter `reviews/` liegt kein Bericht zum Paket; `PLAN.md` ist unverändert. Damit sind auch die Mutationszeilen ohne Killer oder ohne gültigen Mutanten nirgends behandelt.

## Zusatzfragen

### 1. Übergangsrecht

| Novelle | Bestimmungen | Ereignis | Stichtag und Grenztage | Richtung | gerechnet in |
|---|---|---|---|---|---|
| Stammfassung (§ 18 Abs 1) | alle | Vertragsabschluss und Baubeginnsanzeige | Vertrag ab 1. 1. 1997 (31. 12. 96 / 1. 1. 97); Anzeige nach 30. 11. 1996 (30. 11. / 1. 12.) | ab | `regime`, `zeitlichAnwendbar` |
| 98/2001 (Abs 4, 5 S 1) | § 1 | Vertragsabschluss | nach 31. 12. 2001 (31. 12. / 1. 1.) | neue Verträge | `regime` |
| 98/2001 (Abs 5 S 2) | § 17 | Tat | nach 31. 12. 2001 (31. 12. / 1. 1.) | neue Taten | `strafrahmenAm` |
| 98/2001 (Abs 4) | §§ 14, 18 | keine Übergangsregel | in Kraft 1. 1. 2002 | sofort | `zinsaufschlag` (Befund 1) |
| 56/2008 (Abs 6) | §§ 1, 4–10, 12–14, 18 Abs 3 | Vertragsabschluss (nicht Zahlung) | nach 30. 6. 2008 (30. 6. / 1. 7.) | neue Verträge | `regime` |
| 58/2010 (Abs 7) | §§ 9 Abs 4, 12 Abs 3, 16 | keine Übergangsregel | in Kraft 1. 8. 2010 (31. 7. / 1. 8.) | sofort | `inKraft` |
| 159/2013 (Abs 8) | § 12 | keine Übergangsregel | in Kraft 1. 9. 2013 (31. 8. / 1. 9.) | sofort | `inKraft` |
| Art 11 § 12 | Sprachregel | kein Ereignis | kein Stichtag | ohne Rechtsfolge | nicht modelliert |

* **Grenze 30. 6. 2008 statt 31. 7. 2010: richtig.** Hinter dem 31. 7. 2010 steht nur BGBl. I Nr. 58/2010. Die Fassungen zum 31. 7. 2010 von §§ 9, 12, 16 und 18 habe ich im RIS gelesen: Geändert hat sich nur die Bezeichnung (Konkurs/Ausgleich wird Insolvenzverfahren). §§ 5 und 10 nennt § 18 Abs 7 nicht; ihre geltenden Dokumente stammen von 2008.
* Alle Zahlen in Ratenplan, Rücktritt, den Fragen mit Zahlen und im Fall (150 €, Pläne A/B, 2 %, 10 %, +8 Punkte, 14 Tage, sechs Wochen) gelten damit ab 1. 7. 2008.
* **Heutiges Recht ohne Datum trotz Abweichung für Verträge bis 30. 6. 2008** (im RIS gelesene Vorfassungen):
  * `anwendbar`, `anwendbarMitSonderleistungen` (145 € bzw. 2 000 S).
  * `pruefen` samt Varianten und `zinssatzBasispunkte` (anderer Plan, +6).
  * `Ruecktritt.pruefen`, `pruefenKalender`, `pruefenFoerderung`, `mitteilungNoetig` (eine Woche, ein Monat, andere Mitteilungen).
  * `zuSichern` (alt ohne Abzug von Abgaben und Kosten).
  * `erfuelltNachAbs6` (alt zusätzlich unmittelbare Haftung der Gebietskörperschaft, andere Förderungsvariante).
  * `garantieTauglich` (alt auch Bürgschaft).
  * `ausnahmeZulaessig` (alt: alles noch nicht Entrichtete).
  * `haftruecklass*` (alt kein Haftrücklass), `versicherungReicht` (alt keine Mindestsumme).
  * `preis`, `pflicht` (alter § 4 mit sechs Punkten, ohne Basispreisregel).
* Dass die Vorfassungen fehlen, genügt, solange die Köpfe den Geltungsbereich nennen. Das tun sie. Falsch ist nur die Zusicherung aus Befund 12.

### 2. §§ 1, 2 und die `@nicht-modelliert`-Stellen

Schwelle („mehr als“, je m², Sonderleistungen), Abdingbarkeit (nur Verbraucher, nur zum Nachteil, sonst `none`) und wirtschaftliche Einheit (Wertung, nur bei Erwerb vom Dritten) stimmen. „Vor Fertigstellung“ steckt in der Eingabe.

| Stelle | Urteil |
|---|---|
| § 1 Abs 2 Satz 1 | wirkt auf Käufer (Befund 6) |
| § 2 Abs 2 und 3 | berechtigt |
| § 5 Abs 4 Satz 3 | als Regel berechtigt, in der Frage fehlt der Hinweis (Befund 13) |
| § 14 Abs 3 | berechtigt |
| § 18 Abs 2 und 3 | berechtigt |
| § 9 Abs 4 Satz 3 | nicht berechtigt (Befund 8) |
| § 10 Abs 4 | berechtigt, Zuordnung steckt in `erreicht` |
| § 7 Abs 7 | nicht berechtigt (Befund 7) |

### 3. §§ 4 bis 6

* § 4 Abs 1: alle neun Ziffern vorhanden, Z 2, 6, 8 und 9 richtig bedingt. Die Folgen fehlender Angaben sind als nicht modelliert ausgewiesen (Strafe: § 17).
* Haftrücklass mindestens 2 %: richtig; siehe Befund 9.
* § 5 Abs 1 bis 3 (Gründe, 14 Tage, Beginn, sechs Wochen, Absendung, freie Tage): in Ordnung.
* § 6: Befund 3.

### 4. §§ 7 bis 11

* Sicherungsarten, Garanten, Klauseln und Pfandrecht: in Ordnung, außer Befund 2.
* Plan A: 15+35+20+12+12+4 = 98, Rest 2. Plan B: 10+30+20+12+17+9 = 98, Rest 2. Kumuliert A 15/50/70/82/94/98/100, B 10/40/60/72/89/98/100.
* Zahlenbeispiele der neuen Fragen (45 000 €, 30 000 €, 58 %) stimmen.
* Verhältnis zu WEG: § 40 Abs 2 ist über § 9 Abs 2 eingebunden, § 37 Abs 1 fehlt (Befund 6).

### 5. §§ 12 bis 17

* Treuhänder, Verjährung (ab Zahlung, RS0132451), Verzicht, § 15, § 16, Strafrahmen und Subsidiarität: in Ordnung.
* Zinsen: heute +8 richtig; alt Befund 1. Die „eine Lesart“ zum Übergang 2002 ist nach dem 1. Euro-JuBeG gegenstandslos.

### 6. Fragen, Fall, Prüfungen, Seite

Alle BTVG-Fragen und der Fall nennen den Vertragstag. Offen sind Befunde 13 und 14. Die Module unter `Pruefungen/` erwähnen das BTVG nicht.

### 7. Rechtsprechung

Alle OGH-Rechtssätze aus der Vorbereitung kommen in mindestens einem Modul vor und sind eingeordnet oder als nicht modelliert genannt. VwGH und VfGH: Befund 15.

### 8. Paketbericht und Mutanten

Der Bericht fehlt (Befund 16). `Monat 1 → 0` in `rechnungRechtzeitig` ist gleichwertig: `tageVorMonat` gibt für 0 und 1 null, ohne Schaltzuschlag. Ebenfalls gleichwertig sind die übrigen überlebenden Mutanten (Rang 6 → 7, zweimal vertauschte Argumente von „und“). `massgeblicherAbschnitt`, `drittBefreit`, `ruecktrittRechtzeitigAlt` und `foerderungEndeAlt` haben keinen gültigen Mutanten. Ihre Sätze prüfen Werte, decken aber die Fehler aus Befunden 4 und 5 nicht.

### 9. Häufige Fehler

Siehe Befunde 2 bis 5 (Funktion ohne Tatbestand) und 11 (Sätze ohne Rechtsgehalt). Kein weiterer Fund zu `nein` statt offen.

## Werkzeuge

* stellen: `80/80 Absätze, 169/169 Sätze zugeordnet; 0 Fehler, 0 Warnungen`.
* hinweise: 0 Fehler, 0 Hinweise; 40 Rechtssatz-Zitate geprüft, 2 nicht prüfbar.
* mutiere (Berichte des Paket-Agenten gelesen, letzter Lauf je Modul):

| Modul | Ergebnis |
|---|---|
| Sicherung | 84/84 getötet |
| Uebergang | 146/146 |
| Haftung | 21/21 |
| Vertrag | 72/73 (vertauschte Argumente von `sicherungspflichtBeendet`, gleichwertig) |
| Ratenplan | 147/148 |
| Ruecktritt | 61/62 |
| Treuhaender | 59/61 |
| Gesetzeskopf | 6/6 |

* Sätze ohne brechenden Mutanten: `anwendbar_monoton`, `spaetere_info_nie_kuerzer`, `massgebliches_bauwerk`, `dritter_bis_bekanntmachung` (allgemeine Sätze oder Hüllen; nicht dokumentiert, Befund 16).

## Satz für Satz

| § | Ergebnis |
|---|---|
| 1 | Befund 6 |
| 2 | in Ordnung |
| 3 | in Ordnung |
| 4 | Befund 9 |
| 5 | in Ordnung (neu); alt Befunde 4, 5 |
| 6 | Befund 3 |
| 7 | Befund 7 |
| 8 | in Ordnung |
| 9 | Befunde 2, 8 |
| 10 | neu in Ordnung; alt Befund 10 |
| 11 bis 13 | in Ordnung |
| 14 | Befund 1 |
| 15 bis 17 | in Ordnung |
| 18 | Befunde 1, 12 |
| 0, Art 11 § 12 | nur Kopf und Zuordnung; Befund 11 |

## Eigene Mutanten

Keine: Laut Auftrag nichts bauen (Last auf der VM).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation; alle Rechenergebnisse sind am Code von Hand nachvollzogen.
* Rechtssatz-Volltexte und Zitat-Hashes (Sache des Gates).
* Die Treffer der VwGH-Entscheidungstexte außer Ra 2018/04/0175, und diese nur an den Stellen mit BTVG.

## Behebung

Alle 16 Befunde trugen am Normtext. Bericht zum Paket: `reviews/2026-12-22-btvg-paket-1.md`.

| Befund | Behebung |
|---|---|
| 1 | behoben: § 1 1. Euro-JuBeG (Fassung 2000) gelesen, Diskontsatz nur bis 31. 12. 1998; Stand mit NOR12040555 als `historisch`; Grenztage 31. 12. 98, 1. 1. 99, 31. 12. 01, 1. 1. 02. |
| 2 | behoben: `lastenfreiheitGesichert` nimmt eine Liste der Lasten, Satz 2 unabhängig, `ohne_freistellung_nie_ja`. |
| 3 | behoben: Tag der Rücktrittserklärung und Fristende als Eingabe (`mitwirkung_nachfrist`, `mitwirkung_fristende_frei`). |
| 4 | behoben: Belehrung vor der Information zählt nicht. |
| 5 | behoben: Vorlauf als Pflichteingabe; ohne Rücktrittsrecht `keinRecht`. |
| 6 | behoben: `wegSperrt` in `pruefen` und `faelligNachSicherung`, Sätze in Fragen und Fall. |
| 7 | behoben: `prueferHaftetUnmittelbar`, Haftungsrahmen offen. |
| 8 | behoben: `zusatzSicherheitGenuegt` mit Deckungsumfang. |
| 9 | behoben: Untergrenze im Zeitraum, Garant über `garantZulaessig`. |
| 10 | behoben: vorzeitige Übernahme als Eingabe von `hoechstAnteilAlt`. |
| 11 | behoben: `stammfassung_und_novellen` gestrichen; die übrigen Listen als ‚Festhalten der Liste‘ ausgewiesen (ohne sie überleben Mutanten). |
| 12 | behoben: Zusicherung auf die zwei Hüllen beschränkt, Liste der Funktionen mit nur heutigem Recht im Kopf von `Uebergang`. |
| 13 | behoben: Einschränkung in `frage_ruecktritt_sechs_wochen`. |
| 14 | behoben: ‚nach dem 30. Juni 2008 geschlossene Verträge‘ in `site/befunde.md`. |
| 15 | behoben: Abfragestand in den Köpfen, Ra 2018/04/0175 eingeordnet, falscher Verweis zu RS0132312 berichtigt (eigene Abfrage: VwGH-Texte 9 statt 6). |
| 16 | behoben: `reviews/2026-12-22-btvg-paket-1.md`; `PLAN.md` macht der Hauptchat. |
