# Gegenprüfung PThG 2024: Anerkennung, Dienstleistung, Berufssitz, Strafen (ohne Build)

Ergebnis: Grenztage der Grundfälle (§ 28 Abs 3 und 5, § 34 Abs 2 und 4, § 36 Abs 2, Inkrafttreten, § 55 Abs 5), Höchstmaße, Berufssitzzahlen und die Verweisfehler in § 55 Abs 4 Z 2 und § 59 Abs 2 stimmen mit meiner eigenen Lösung aus dem Text überein. Funde: 3 x Klasse 1, 3 x Klasse 2, 2 x Klasse 3, 5 x Klasse 4.

## Klasse 1
1. PsychThG/Dienstleistung.lean, `beginnZulaessig` (`.wesentlicherUnterschied`), site/fehler/pthg-34-abs-7-z-1-verweis-abs-5.md.
   § 34 Abs 7 Z 1: Beginn „nach positiver Entscheidung … oder nach Ablauf der in Abs. 5 angeführten Fristen“. Abs 5 hat eine Frist: Die Eignungsprüfung ist „innerhalb eines Monats ab Zustellung“ zu ermöglichen. Bietet die Behörde sie nicht an, erlaubt der Wortlaut den Beginn; das Modell sagt auch dann sicher `.nein` („nicht bestanden oder noch offen“).
   Fix: eigener Zustand „Eignungsprüfung nicht fristgerecht angeboten“ mit `.offen` oder `.ja`. Die Fehlerseite überdenken: Der Verweis geht nicht ins Leere, er erfasst höchstens die Fristen des Abs 4 nicht mit. „Gemeint ist offenbar Abs 4“ ist damit nicht belegt (Art 7 Abs 4 RL 2005/36/EG wäre zu lesen; nicht geprüft).
2. PsychThG/Anerkennung.lean, `einzustellen` (Satz `einstellung_zwei_jahre`, dritter Teil).
   § 28 Abs 5: „Unterbleibt ein Antrag auf Fortsetzung …, ist das Anerkennungsverfahren nach Ablauf von zwei Jahren ab Einbringung des Aussetzungsantrags formlos einzustellen.“
   `fortsetzungBeantragt : Bool` trägt kein Datum: Auch ein Antrag nach Fristablauf verhindert sicher die Einstellung. Die Lesart im Kopf nennt Rechtzeitigkeit, der Code prüft sie nicht. Fix: `Option Datum` des Antrags, gegen das Fristende prüfen.
3. PsychThG/Dienstleistung.lean, `meldungDeckt`. Meldung 1.2.2027, Tätigkeit 1.2.2028: sicher `some .nein`. In der Zwölfmonatslesart endet die Jahresfrist erst mit dem 1.2.2028; `bescheinigungFrisch` zählt den Jahrestag auch mit. Fix: Jahrestag `.offen` (`Datum.le`), Zählweise als Annahme nennen, Beispiel anpassen.

## Klasse 2
4. PsychThG/Berufssitz.lean, `ortGeeignet`, `praxisZulaessig`. § 38 Abs 4: Der Sitz „muss den besonderen Anforderungen … genügen“, Präsenz, Erreichbarkeit, Barrierefreiheit „sind zu gewährleisten“. `ortGeeignet .ja .ja = .ja` lässt das weg; „Wertungen ohne eigenes Maß“ ist kein Grund, Wertungen sind Eingaben. Fix: zwei Wertungen ergänzen; `praxisZulaessig` nach dem benennen, was es prüft (Zahl der Sitze).
5. PsychThG/Strafen.lean, `strafbar`. `some .ja` ohne Verschulden und Rechtfertigung (§§ 5, 6 VStG) und Verjährung; „Nicht modelliert“ nennt Verschulden und Rechtfertigung nicht. Außerdem trägt die Definition `@key …/p55/abs6`, hat aber keine Versuchseingabe, und `PsychThG.Berechtigung` verweist für den Versuch hierher. Fix: Annahmen nennen; Versuch modellieren (Eingabe `versucht`, Satz „ändert die Strafbarkeit nicht“).
6. PsychThG/Anerkennung.lean, `partiellerZugang`. § 33 Abs 2: „Die §§ 27 bis 31 sind anzuwenden.“ Als Verweisnorm nicht modelliert: `.ja` ohne die Nachweise des § 28 Abs 1. Fix: `vollstaendig u` als Voraussetzung oder die Annahme im Docstring nennen.

## Klasse 3
7. PsychThG/Dienstleistung.lean, `beginnZulaessig` (`.keine`). Vollständige Meldung und (noch) keine Nachprüfung: sofort `.ja`, auch innerhalb der Unterrichtungsfrist von einem Monat (Abs 4). Abs 7 Z 2 („ansonsten“) trägt das, die Gegenlesart (Frist abwarten) fehlt im Kopf. Fix: Lesart nennen oder diesen Fall `.offen`.
8. PsychThG/Strafen.lean, `wiederholt`. `altrecht := true` ohne jede neue Strafe ergibt `.offen`; bei nur einer Altstrafe und keiner neuen kann „zweimal“ nie erreicht sein. Fix: Zahl der Altstrafen statt `Bool`.

## Klasse 4
9. Köpfe Anerkennung und Dienstleistung: „Die Funktionen mit Datum geben … vor 2025 `none`“ stimmt nicht für `einzustellen`, `neueNachweiseNoetig`, `nachweiseFrisch`, `unterrichtungRechtzeitig`, `entscheidungRechtzeitig`, `eignungspruefungRechtzeitig`. Anerkennung: „Nur … (Z 1) ist eine Wertung“, im Code sind Z 1 bis 3 Wertungen; die Rechtsprechungsabfrage nennt ‚§38‘ und ‚§39‘ statt der Paragraphen des Moduls.
10. Strafen: `berechtigt_nicht_strafbar` („was auch immer sonst gilt“) und `vor_2025_keine_antwort` („Vor 2025“) gelten nur für je einen Tag; `meldung_strafbarkeit_offen` („nie sicher strafbar“) nur für einen Tag und `gerichtlichStrafbar := .nein`. Fix: über `tag` bzw. `u` quantifizieren.
11. Entfaltungssätze (`provision_nichtig_gdw`, `gefahr_unerheblich_abs4`, `berechtigt_erst_mit_eintragung`, `ohne_berufssitz_nicht`) stehen in Modultabelle oder Befund ohne Kennzeichnung. `zuStreichen` ist eine Identität: Satz `∀ g, zuStreichen a true = zuStreichen a g` ergänzen.
12. Dienstleistung, `frage_therapeutin_aus_deutschland`: Antwort ohne Vorbehalt Nachprüfung (auch nach Meldung kein Beginn) und ohne die Lehre nach § 36 (Bekanntgabe statt Meldung). `bekanntgabeGenuegt` hat keine Eingabe dafür, dass die Ausbildungseinrichtung bekanntgibt. `aufbewahrungsendeNachStreichung` trägt `@key …/p52/abs3` und `abs4`, bildet aber weder Streichung noch Evidenz ab.
13. PRUEFBLATT „keine Wirkung“ (nachgelesen: §§ 23, 64, 65): § 23 Abs 4 (Aufnahmepflicht für fakultative Daten), Abs 6 und 10 (zehn Jahre aufbewahren, dann löschen) haben Rechtsfolgen für die Person; § 64 ordnet die Vernichtung alter Dokumentationen an; § 65 sind Verständigungspflichten (Verfahren, also Regelungsgehalt). Fix: unter „Nicht modelliert“ führen statt „keine Wirkung“. § 36 wurde laut PRUEFBLATT nicht in der Judikatur abgefragt. Wiederholt: VwGH ‚PThG 2024 §55‘ und ‚PsychotherapieG §23‘, je 0 Treffer (bestätigt).

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft; alle dreizehn treffen zu und sind behoben. Danach gebaut.

| Fund | Erledigung |
|---|---|
| 1 | Neuer Ausgang `pruefungNichtAngeboten` (Beginn `offen`); Fehlerseite zu § 34 Abs 7 Z 1 zurückgenommen auf das Belegte. |
| 2 | `einzustellen` nimmt den Tag des Fortsetzungsantrags; ein verspäteter Antrag hindert die Einstellung nicht. |
| 3 | Am Jahrestag der Meldung `offen`, danach `nein`; Zählweise als Lesart im Kopf. |
| 4 | `sitzAnforderungen` (§ 38 Abs 4); `praxisZulaessig` heißt `ortsZahlZulaessig`. |
| 5 | Annahmen (Verschulden, Rechtfertigung, Verjährung) genannt; Versuch als Eingabe mit Satz `versuch_ebenso`. |
| 6 | `partiellerZugang` verlangt die vollständigen Unterlagen (§ 33 Abs 2). |
| 7 | Lesart und Gegenlesart im Kopf. |
| 8 | Zahl der Altstrafen statt `Bool`. |
| 9 | Köpfe berichtigt. |
| 10 | Sätze über jeden Tag bzw. alle Umstände gefasst. |
| 11 | Entfaltungssätze gekennzeichnet; `streichung_ohne_meldung` ergänzt. |
| 12 | Antwort der Frage ergänzt; Eingabe `durchEinrichtung`; Grenze von `aufbewahrungsendeNachStreichung` genannt. |
| 13 | § 23 Abs 4, 6, 10 und §§ 64, 65 als nicht modelliert geführt; § 36 abgefragt (Justiz und VwGH, je 0 Treffer). |
