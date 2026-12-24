# Review KSchG §§ 3, 3a: Rücktrittsfristen an freien Tagen (Beitrag)

**Nachtrag:** Nach dem Review der Maintainer gilt anderes als unten beschrieben: Die Monatsgrenze des § 3a rückt an freien Tagen, und
die Funktionen mit 30 Tagen sind entfernt. Maßgeblich ist `reviews/2026-12-24-pr-1338-maintainer.md`.

Geprüft wurden `KSchG/RuecktrittFristende.lean`, `Fragen/RuecktrittFreieTage.lean` und die Änderungen in `KSchG/Ruecktritt.lean`,
`KSchG/RuecktrittAblauf.lean` und `Fragen/Konsumentenschutz.lean`, gegen § 3 (`NOR40204682`), § 3a (`NOR40204683`) und § 41a
(`NOR40280301`) KSchG sowie `Grundlagen/Fristende.lean`. Antworten und Grenztage wurden vor dem Lesen des Diffs notiert. Keine
neue RIS- oder Web-Abfrage. Keine Rechtsauskunft.

**Urteil: bereit.** Kein Fund der Klasse 1 oder 2. Die Grenztage stimmen mit der eigenen Rechnung überein. Die Funde unten
betreffen einen Randfall der Zwölfmonatsgrenze und Formulierungen.

## Befunde

1. **Klasse 3 – `rechnerisch`: Nachholung der Urkunde nach einem Jahrestag an einem freien Tag.** „Innerhalb von zwölf Monaten“
   wird ohne Verschiebung verglichen (`u.toTag ≤ (Datum.plusMonate a 12).toTag`), und zwar ohne Hinweis, dass das eine Lesart ist.
   Gegenbeispiel (mit `#eval` geprüft): Vertrag am 26. Oktober 2026, Urkunde am 27. Oktober 2027 (der Jahrestag ist der
   Nationalfeiertag), Absendung am 10. November 2027: `nein`. Wer die zwölf Monate nach Art 5 EuFrÜb rücken ließe, käme auf 14 Tage
   ab Erhalt, also `ja`. Weder Text noch eine hier gelesene Entscheidung sagen, ob diese Frist des Unternehmers rückt; nach
   `AGENTS.md` 3.2 („Fristen: Rahmen, Beginn, Richtung“) wäre das Ergebnis dann `offen`, oder die Lesart steht im Kopf unter den
   Annahmen. An reinen Wochenenden wirkt sich der Unterschied nicht aus, weil beide Enden auf denselben Tag rücken.
2. **Klasse 4 – `rechtzeitig`, Docstring „(oder ein Datum vor 2000)“.** `zaehlbar` prüft den Liefertag in `Lieferung.erhalten` nicht:
   `.erhalten ⟨1999, 7, 1⟩` bei Vertrag 2027 ergibt `some .ja` statt `none`. Das Ergebnis ist richtig (der Vertragstag ist der
   spätere), nur die Aussage nicht.
3. **Klasse 4 – `rechtzeitig3a`: „noch nicht erkennbar“ lässt sich nicht ausdrücken.** `erkennbar` ist ein Pflichtdatum (anders als
   `belehrt` und `monatAb`). Wer noch nichts erkennen kann, muss ein künftiges Datum erfinden. Ein Satz im Docstring oder unter
   „Nicht modelliert“ genügt.
4. **Klasse 4 – `frage_montag_nach_samstag`.** „Ein Vertreter war bei mir an der Haustür“ ist der Fall, in dem § 3 Abs 3 Z 4 KSchG
   das Rücktrittsrecht ausschließt, wenn der Vertrag dem FAGG unterliegt. Die Antwort setzt das Recht nach § 3 KSchG voraus und ist
   im Modell richtig; der Zusatz „kein Vertrag nach dem FAGG“ oder ein anderes Beispiel (Werbefahrt) wäre klarer.
5. **Klasse 4 – `rechnerisch_monateZuerst`, `ohne_lieferung_keine_frist`.** Beide entfalten nur Definitionen; die Docstrings weisen
   das nicht aus (`AGENTS.md`, „Sätze, die nur eine Definition entfalten“).

## Geprüft ohne Fund

* **Grenztage:** Urkunde Sa 10.7.2027: 26.7. `ja`, 27.7. `nein`. Mo 12.7.: letzter Tag 26.7. Urkunde 12.3.2027: 26.3. (Karfreitag)
  `ja`, 30.3. `offen`, 31.3. `nein`. Ohne Urkunde 11.3.2027: Sa 25.3.2028, gerückt auf 27.3. Ohne Urkunde 17.2.2023: 4.3.2024;
  15.2.2023: 1.3.2024 `offen`. § 3a: Woche ab Sa 3.7.2027 bis 12.7.; Belehrung 7.7. bis 14.7.; Monat ab 15.1.2027 bis 15.2.; ab
  31.1.2027 So 28.2., 1.3. `offen`.
* **Eingaben:** `stichtag` (Vertragsabschluss), `Lieferung` (Ware vor, nach und ohne Vertrag, ausstehend), `urkunde` vor dem
  Vertrag, vor der Lieferung, nach zwölf Monaten; Absendung vor Fristbeginn; `monatAb` für Erfüllung und Bankvertrag. Woche und
  Monat sind mit `Wertung.und` richtig verbunden.
* **Geltungsbeginn:** § 41a Abs 33; Verträge vor 2019 geben `none`, auch die von 13.6.2014 bis 31.12.2018 (nicht gerechnet, nicht
  als versäumt ausgegeben). Die Wochenfrist der älteren Fassung stimmt mit der gespeicherten Seite (Stand 2013) überein.
* **Befunde und Sätze:** Alle genannten Satznamen gibt es, die Aussagen decken sich. Die Sätze mit Voraussetzungen haben nicht leere
  Beispiele. Der Zusatz in `frage_reihenfolge_schaltjahr` stimmt (2. und 3.3.2024 sind Samstag und Sonntag).

## Nicht geprüft

* OGH 7 Ob 157/07z, 1 Ob 55/13i und die Trefferlisten der Rechtsprechungssuche wurden nicht erneut gelesen.
* Kein Build der Bibliothek, kein Gate, keine Mutation; nur eine Probedatei in `/tmp` gegen das gebaute Modul.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 Ende der „zwölf Monate“ für die Nachholung | `gewahrt` rechnet die Nachholung bis zum verschobenen Tag zusätzlich; bei Abweichung `offen`; Satz `nachholung_am_feiertag`, Befund im Kopf |
| 2 Docstring zu Daten vor 2000 | nennt Urkunde und Absendung |
| 3 Ausbleiben noch nicht erkennbar | unter „Nicht modelliert“ genannt |
| 4 Vertreter an der Haustür und FAGG | Antwort nennt: kein Vertrag nach dem FAGG (§ 3 Abs 3 Z 4) |
| 5 Sätze, die Definitionen entfalten | als ausgewiesen gekennzeichnet |
