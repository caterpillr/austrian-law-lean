# Review: Grabrecht, Enterdigung und Strafen der Bestattungsgesetze (Bgld, NÖ, OÖ, Sbg, Vbg)

Datum: 25. Dezember 2026. Zwei frische Claude-Instanzen (Modell Sonnet) haben die Module getrennt gegen die Gesetzestexte
geprüft: A Burgenland und Niederösterreich, B Oberösterreich, Salzburg und Vorarlberg. Kein Mensch hat die Funde geprüft.

## Review A (Bgld, NÖ)

Methode: Gesetzestexte, dann Signaturen, dann Module. Abweichung: die Fragen-Antworten waren beim Sichten schon sichtbar.
Nachgerechnet per `#eval`: F1, F4, F5, F7, F10. Datumsgrenzen (29.2., Sonntag, Jahreswechsel) sonst stimmig.

### Klasse 1
- **F1** `NOeBestG.Grab.verlaengert`, Zweig ohne Zahlung: Mahnung 1.6.2030, Stichtag 15.7.2030, Endjahr 2030 ergibt `nein`.
  § 27 Abs 7: Zahlung reicht "bis Ablauf des Kalenderjahres"; die Monatsfrist setzt erst danach an. Vorschlag: vor dem 31.12. nie
  `nein`; eine Zustellung vor Jahresende nicht als Mahnung zählen (oder `offen`); Beispiel dazu.
- **F2** `BgldLBG.Strafen.strafbarkeit`, `versuch_strafbar`, `frage_bgld_versuch`: Versuch = Vollendung. § 8 Abs 1 VStG (im NÖ-Kopf
  selbst zitiert): Versuch nur bei Vorsatz; Abs 2: strafloser Rücktritt. Fahrlässiger "Versuch" liefert `uebertretung`.
  Vorschlag: Eingaben Vorsatz (und Rücktritt); Satz "wie die Vollendung behandelt" einschränken.
- **F3** `BgldLBG.Grab.raeumungDurchGemeinde`: `some true` ohne die Ausnahmen des § 38 Abs 2 (nachweisliche Übergabe an neue Berechtigte;
  erhaltungswürdige Grabstelle). Vorschlag: Eingaben; Docstring. Nebenbei: der Wortlaut "oder es sich nicht um erhaltungswürdige
  Grabstellen handelt" hat eine doppelte Verneinung (Kandidat für `site/fehler` bzw. Lesart nennen).
- **F4** `NOeBestG.Grab.covidBetroffen`: Tod 21.12.2019: rechnerisches Ende Sa 21.3.2020, nach § 33 Abs 2 AVG Mo 23.3., also im
  COVID-Zeitraum; Funktion sagt "nicht betroffen", `eintritt` rechnet (Kind 15.4.2020 -> `gebuehrenzahler`). Vorschlag: auf das
  verschobene Ende abstellen.
- **F5** `BgldLBG.Grab.verfallen`: § 38 Abs 2 verlangt "nicht an sich genommen"; dafür gibt es keinen Parameter, der Docstring nennt es.
  Abgeholte Gegenstände "verfallen". Vorschlag: Eingabe `abgeholt`.

### Klasse 2
- **F6** `NOeBestG/Grab` Kopf, Rechtsprechung: "nennt bei keinem Antrag und bezahlter Gebühr die Verlassenschaft" ist falsch: bezahlt ->
  `gebuehrenzahler`, nicht bezahlt -> `verlassenschaft`. Auch der Doc "die Gebühr hat niemand zu entrichten" passt nicht zum Parameter.
- **F7** `NOeBestG.Grab.eintritt`: `gebuehrGezahlt = false` heißt nur "noch nicht bezahlt" und liefert sofort `verlassenschaft`; wer die
  geschuldete Gebühr später zahlt, bekommt das Recht (§ 28 Abs 2 Satz 3). Umgekehrt setzt Satz 3 laut LVwG eine Gebührenschuld voraus
  (Legat-Fall: Zahlung zählt nicht). Vorschlag: Eingabe "Gebührenschuld: offen/entrichtet durch/keine"; offene Schuld -> `offen`.
- **F8** `NOeBestG.Grab.enterdigung`, `.friedhofsverwaltung` vor Ablauf: `bewilligungMoeglich` (Urne oder wichtige Gründe), aber § 19 Abs 4
  nennt als Antragsteller nur Berechtigte und Angehörige, Abs 6 nur die Umbettung nach Ablauf. Vorschlag: `offen`/`keinAntragsrecht`
  oder als Lesart kennzeichnen.
- **F9** `BgldLBG.Grab.freigabeZulaessig`: 30 Jahre sind nur Mindestbedingung ("frühestens", "hierbei" = bei Auflassung), Ergebnis
  `true` = "zulässig". Vorschlag: umbenennen (`freigabeFristGewahrt`) oder Auflassung als Eingabe.
- **F10** `BgldLBG.Grab.ruhefrist_schliesst_aus` und Kopf: "jede nicht behördliche Enterdigung ausgeschlossen" übergeht § 29
  (Kriegsgräberfürsorge: Ausnahmen von §§ 24 bis 27, also auch von der Ruhefrist). `Nicht modelliert` führt § 29 unter
  "Bestattungsanlagen"; Prüfblatt markiert Bgld § 29 zu Unrecht als wirkungslos. Vorschlag: nennen, Docstring einschränken.

### Klasse 3
- **F11** `NOeBestG/Grab`: Die Aussagen (kein Erlöschen durch Tod, Verlassenschaft/Erben) stammen aus VwGH 22.8.2017 (Geschäftszahl
  im LVwG-Text anonymisiert, dort wörtlich wiedergegeben); die LVwG übernimmt sie. Der VwGH wird nicht genannt. Ergänzen.
- **F12** `verlaengert`: § 27 Abs 7 letzter Satz (bei Auflassung nur bis dahin) und § 29 Abs 2 Satz 2 (unbekannter Aufenthalt,
  Anschlag statt Zustellung; dann bleibt es immer `offen`) weder gerechnet noch unter `Nicht modelliert`.
- **F13** `antragWirksam`: rechnet § 33 Abs 2 AVG, aber § 33 Abs 3 (Postlauf) fehlt; rechtzeitig aufgegeben, später eingelangt ->
  `nein`. Kennzeichnen (Eingang = Aufgabetag bei Post).
- **F14** `nachBelegung`: Belegung nach dem Endjahr (2035 bei Ende 2030) "verlängert" bis 2045. Bedingung "Recht noch aufrecht" nennen.
- **F15** `BgldLBG.Grab.berufen`: Eltern vor Geschwistern ist Lesart ("die Eltern und Geschwister" kann eine Stufe sein); nicht
  gekennzeichnet.
- **F16** `ehrengrabBeschluss`: Einvernehmen mit Angehörigen und Berechtigten (§ 30 Abs 3 Satz 2) fehlt, auch in `Nicht modelliert`.

### Klasse 4
- **F17** `instandsetzungsfristZulaessig`: prüft nur die Höchstdauer, "angemessen" nicht (0 Monate "zulässig"). Docstring ergänzen.

### Geprüft ohne Fund
Zitate in den Köpfen (Stichprobe) stimmen; NÖ § 40 Vorfassung (500 Euro, ohne Z 4a) im RIS bestätigt; LVwG-AV-1073/001-2018 trägt
Schriftform und Verlassenschaft. Rechtsprechungsabfrage wiederholt (Vwgh NÖ, Lvwg Bgld nach Gesetzesname): 0 Treffer.
Prüfblatt Bgld § 36 und NÖ § 39 zu Recht wirkungslos, Bgld § 29 nicht (F10).

## Review B (OÖ, Sbg, Vbg)

Zitate (`tools/zitate.py`): OK. Gegengeprüft: Vorfassungen OÖ § 39 (220 €), OÖ § 17, Sbg § 46 (730 €), Sbg § 31, Vbg § 65; VStG § 22; Judikatursuche „Enterdigung“ (Vwgh, Lvwg, Justiz). Modelle nicht neu gebaut.

### Klasse 1 (falsches Ergebnis)
1. `VbgBestG/Strafen.strafbarkeit`: keine Eingabe „gerichtlich strafbar“, toter Zweig `else if false then .verdraengt`. Eine Tat, die z. B. zugleich § 190 StGB erfüllt, ergibt `.uebertretung 200000`. § 22 Abs 1 VStG (NOR40147707): nur strafbar, wenn sie keinen gerichtlichen Tatbestand bildet. „Nicht modelliert: § 22 VStG“ heilt das falsche Ja nicht. Vorschlag: Feld `gerichtlich`, `.verdraengt`, Satz dazu.
2. `SbgLBG/Grab.uebertragungWirksam`: Zustimmung allein ergibt `some true`. § 31 Abs 1: „nur mit Zustimmung der Gemeinde bei gleichzeitiger Neuverleihung“; „ohne Zustimmung keine Wirkung“ ist nur notwendig. Vorschlag: Eingabe `neuverleihung`. Das zweite Element von `uebertragungUnterLebenden` ist die durchgereichte Eingabe (Identität).
3. `SbgLBG/Grab.uebertragungUnterLebenden`: `.zustimmungPflicht` auch nach Schließung eines Gemeindefriedhofs; § 28 Abs 2: „ab der Schließung dürfen Benutzungsrechte nicht mehr verliehen werden“, § 31 Abs 1 verlangt Neuverleihung. Vorschlag: Eingabe `geschlossen`; Prüfblatt § 28 Sbg ist zu Unrecht „ohne Wirkung“.
4. `VbgBestG/Grab.altrechtErloschen`: `verlaengert = true` ergibt für jeden Stichtag `some false` („nicht erloschen“). Ein 1998 für 10 Jahre verlängertes Recht ist 2026 durch Zeitablauf erloschen (§ 40 Abs 1 lit a). Vorschlag: `none` (nur § 66 Abs 3 greift nicht). Nebenbei: liefert auch vor 1969 `some false`, obwohl der Kopf „davor none“ sagt.
5. `OoeLBG/Grab.gemeinsamMitAndererLeiche`: `totOderFehlgeburt = false` ergibt `some false` (verboten) auch für eine gewöhnliche Leiche. § 17 Abs 3 verbietet das nur für Tot-/Fehlgeburten, Leichenteile und Körperteile. Vorschlag: Gegenstand als Typ (inkl. „andere Leiche“ → `none`).

### Klasse 2 (falsche oder überzogene Aussage)
6. Köpfe `VbgBestG/Grab` („keine der Treffer betrifft dieses Gesetz“) und Prüfblatt („VwGH-Treffer betreffen Wien“): falsch. VwGH 18. 3. 2003, 2001/11/0286 (ECLI:AT:VWGH:2003:2001110286.X00) betrifft Vbg § 26: Ohne Zustimmung der Angehörigen nach § 3 Abs 2 keine Bewilligung; maßgeblich sind die, die § 3 Abs 1 erfüllt haben (§ 3 Abs 6); Antragsrecht weiter. Ergangen zur Fassung idF 1996/41. Vorschlag: als Rechtsprechung mit Satz aufnehmen.
7. Kopf `OoeLBG/Grab`: ebenso falsch. OGH 27. 10. 1999, 7Ob225/99k (Justiz-Treffer, laut Prüfblatt nicht gelesen) behandelt § 17 Oö LBG 1985 (Vorfassung) und bei Umbettung/Exhumierung den Willen des Verstorbenen und die Totenruhe. Aufnehmen oder Aussage streichen; auch für Sbg erst nach Lektüre der Justiz-Texte „keine“ behaupten.
8. `frage_vbg_altrecht`: unbedingtes „Ja“. § 66 Abs 4: bei Übernahme eines konfessionellen Friedhofs durch die Gemeinde gilt Abs 3 ab der Übernahme; nach 1996 übernommen ist 2026 noch nichts erloschen. Vorschlag: „auf einem Friedhof, den die Gemeinde schon am 31. 12. 1969 erhielt“.
9. `frage_sbg_gebuehr`: „Darf …? Nein“, aber § 40 ist „soll“ und der Modulkopf sagt, das Modell entscheide nicht über Rechtswidrigkeit. Vorschlag: „Sie soll nicht (Sollvorschrift); ob eine höhere Gebühr rechtswidrig wäre, sagt das Modell nicht.“
10. `VbgBestG/Grab.verlaengerungsgebuehrZulaessig`: Docstring „§ 45 Abs 1 und 2“, Abs 2 (anteilige Gebühr bei § 38 Abs 5) fehlt; volle Grabstättengebühr für ein Jahr Verlängerung gilt als zulässig.
11. `frage_ooe_alte_tat`: „Vorfassung höchstens 220 Euro“ verschweigt den Arrest bis eine Woche (schwere Fälle, Wiederholung).

### Klasse 3 (Lücke, fehlende Kennzeichnung)
12. `SbgLBG/Grab` und `VbgBestG/Grab`, Fragen `frage_sbg_verlaengern`/`_gebuehr`: nirgends steht, dass Sbg §§ 29–33, 38–40 (IV. Abschnitt) und Vbg §§ 35, 38–40, 45 nur für **gemeindliche** Anlagen gelten (Vbg nennt es nur bei § 66). Für kirchliche Friedhöfe geben die Funktionen falsche Antworten. Kopf, Docstrings und Fragen ergänzen.
13. `SbgLBG/Grab.verfallen`: „nicht an sich genommen“ ist keine Eingabe; wer abgeholt hat, bekommt bei `aufgefordert = true` trotzdem `true` (Vbg hat `uebernommen`).
14. `SbgLBG/Grab.anschlagRichtig`: prüft nur Dezember des Vorjahrs; § 32 Abs 2 verlangt den Anschlag das ganze Kalenderjahr hindurch. Umbenennen oder Eingabe.
15. `SbgLBG/Grab.vertreter`: wohnt unter Gleichnahen niemand in der Gemeinde, wählt das Modell den Ältesten; der Text sagt „unter mehreren hienach Berufenen der älteste“ und regelt den Fall nicht ausdrücklich. Als Lesart nennen.
16. OÖ Asche: § 21a Abs 5 verbietet das Verstreuen der Teilmenge nur an allgemein zugänglichen Orten, § 21 Abs 5 / § 21a Abs 4 verbieten das Verstreuen der Asche außerhalb ganz. Die Lesartfrage fehlt (Kopf, `frage_ooe_verstreuen`).
17. `OoeLBG/Grab.versenkenOderVerstreuenAussen` ist eine Konstante (AGENTS: kein Modell); `OoeLBG/Strafen.Tat.versuch` wird nicht gelesen, ein Satz `f …true = f …false` fehlt.

### Klasse 4 (Prosa)
18. Kopf `VbgBestG/Grab`, Zitatblock § 40: „nicht „innerhalb von einem Monat übernommen“: „gehen sie …““ ist unverständlich; den Satz vollständig zitieren.
19. Kopf `OoeLBG/Grab`: § 18 als Quelle genannt, § 18 Abs 1 weder modelliert noch unter „Nicht modelliert“; § 26 Abs 3 fehlt dort ebenfalls.

Prüfblatt-Stichprobe: Sbg § 28 falsch eingestuft (Fund 3, 12); Sbg § 34 (unbefristete Altrechte bis Schließung/Auflassung) und Vbg § 41 (Einschränkung ab Stilllegung) berühren das Grabrecht und gehören namentlich unter „Nicht modelliert“, nicht „anderer Gegenstand“.

## Erledigung

Die Funde wurden gegen die Gesetzestexte geprüft. Alle Module bauen danach, die Zitatprüfung ist sauber; eine zweite
Review-Runde über die Änderungen gab es nicht.

| Fund | Erledigung |
|---|---|
| A F1 | behoben: ohne Zahlung vor Jahresende nie `nein`; frühere Zustellung zählt nicht; Beispiele |
| A F2 | behoben: Eingaben `vorsatz`, `ruecktritt` (Bgld und OÖ) |
| A F3 | behoben: `gemeinschaftsgrabZulaessig` und `gemeindeDarfEntfernen` mit den Ausnahmen; doppelte Verneinung als Lesart im Kopf |
| A F4 | behoben: maßgeblich ist das verschobene Fristende |
| A F5 | behoben: Eingabe `abgeholt` |
| A F6 | behoben (Kopf) |
| A F7 | behoben: `Gebuehr` mit drei Ständen, offene Schuld ergibt `offen` |
| A F8 | behoben: `nichtGeregelt`; wo § 19 Abs 2 schon ausschließt, `ruhefrist` |
| A F9 | behoben: umbenannt in `freigabeFristGewahrt` |
| A F10 | behoben: § 29 im Kopf, Docstring eingeschränkt (ebenso Sbg § 23 Abs 4 genannt) |
| A F11 | behoben: VwGH-Erkenntnis genannt, als nicht eigens gelesen |
| A F12 | behoben: unter ‚Nicht modelliert‘ |
| A F13 | behoben: unter ‚Nicht modelliert‘ (§ 33 Abs 3 AVG) |
| A F14 | behoben: Belegung nach dem Endjahr ergibt `none` |
| A F15 | behoben: als Lesart gekennzeichnet |
| A F16 | behoben: unter ‚Nicht modelliert‘ |
| A F17 | behoben (Docstring) |
| B 1 | behoben: Eingabe `gerichtlich`, `verdraengt` |
| B 2 | behoben: Zustimmung und Neuverleihung; durchgereichtes Element entfernt |
| B 3 | behoben: Eingabe `geschlossen`, Ausgang `ausgeschlossen` |
| B 4 | behoben: verlängertes Recht ergibt `none` |
| B 5 | behoben: Typ `Bestattetes`, andere Leiche `none` |
| B 6 | behoben: VwGH 2001/11/0286 im Kopf; kein eigener Satz, weil das Modell die Zustimmung als Eingabe führt |
| B 7 | behoben: OGH 7Ob225/99k im Kopf; Aussage zu Sbg und Bgld auf die gesichteten Treffer eingeschränkt |
| B 8 | behoben: Frage nennt die Annahme; Eingabe `spaeterUebernommen` |
| B 9 | behoben (Antwort) |
| B 10 | behoben: Docstring nur noch Abs 1 |
| B 11 | behoben (Antwort) |
| B 12 | behoben: Köpfe und Fragen nennen die Beschränkung auf gemeindliche Anlagen (auch NÖ und Bgld) |
| B 13 | behoben: Eingabe `abgeholt` |
| B 14 | behoben: Eingabe `ganzjaehrig` |
| B 15 | behoben: als Lesart genannt |
| B 16 | behoben: Lesartfrage im Kopf |
| B 17 | behoben: Eingabe mit Unerheblichkeitssatz; `versuch` wird gelesen |
| B 18 | behoben: § 40 Abs 4 vollständig zitiert |
| B 19 | behoben: Quelle berichtigt, ‚Nicht modelliert‘ ergänzt |
| B Prüfblatt | behoben: Sbg §§ 28, 34, Vbg § 41 neu eingestuft bzw. namentlich genannt |
