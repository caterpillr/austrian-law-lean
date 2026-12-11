# Review: HGG 2001 (Bezüge der Grundwehrdiener), nur die Lean-Aussagen

Datum: 11. 12. 2026. Prüfer: ein zweites Modell (nicht Opus), ohne Kenntnis der Einschätzung des Autors. Gegenstand sind nur die
Lean-Aussagen (keine Rechtsquellen; die Quellen prüft `reviews/2026-12-11-hgg-grundwehrdiener-bezuege-pr.md`).

## Einleitung

Geprüft wurden `AustrianLawLean/HGG/Bezuege.lean`, `AustrianLawLean/HGG/Familienunterhalt.lean`,
`AustrianLawLean/Fragen/Heeresgebuehren.lean` und `AustrianLawLean/Faelle/Einrueckung.lean`. Gelesen wurden alle Theoreme,
Beispiele, Docstrings und Kopf-Befunde, abgeglichen mit den Regeln aus `AGENTS.md` (Abschnitt 3) und diesen Fragen: erfüllbare
Annahmen, Sätze, die nur eine Definition entfalten, Prosa, die mehr verspricht als der Satz, jeder Ausgang jeder
Entscheidungsfunktion erreicht, Wertung und Voreinstellungen, ein `example` zu jedem allgemeinen Satz, Namen in Code-Schrift.

Methode: `AustrianLawLean.Faelle.Einrueckung` gebaut (zieht beide HGG-Module mit); die Fragen von Hand nachgerechnet; eine
Testdatei mit kleinen `#eval`-Auswertungen zu den Rundungsgrenzen (danach gelöscht).

Positiv (ohne Befund): keine `Bool := true/false`-Voreinstellungen in neuen Strukturen, kein `== .ja` auf `Wertung`, `Anspruch`
hat einen Offen-Ausgang mit `Verfeinerbar`, `Monoton` und `Exakt`, Tatfrage und Wertung bei den Prämien getrennt,
`getrennt_gerundet_hoechstens_ein_cent` und die Schranken des Zivildieners in beiden Richtungen bewiesen und mit Zeugen belegt,
alle Namen in Code-Schrift vorhanden.

Ergebnis: 2 Befunde der Klasse 1, 5 der Klasse 2, 5 der Klasse 3, 5 der Klasse 4.

## Befunde

### Klasse 1

**1. `Faelle/Einrueckung.lean`, `einberufung`, Kopf (Bemessungsgrundlage), `lukas_bemessungsgrundlage`, `lukas_wohnkostenbeihilfe`.**
Als Wirksamkeit der Einberufung ist die Zustellung (4. 5. 2026) gesetzt; § 23 Abs 3 Z 1 nennt die erstmalige Erlassung des
Einberufungsbefehles. Der Fall nennt die Erlassung nicht. Davon hängen der Grundbetrag (drei Monate vor der Wirksamkeit) und
„bewohnt bei Wirksamkeit“ ab. Vorschlag: Erlassung im Sachverhalt nennen oder die Gleichsetzung als Lesart kennzeichnen.

**2. `Fragen/Heeresgebuehren.lean`, `frage_wohngemeinschaft`.** Die Antwort „Ja“ gilt nur, weil `musterWohnung` still
`wohnungMit14 := false` setzt; die Annahmen der Antwort nennen das nicht. Ist die Wohngemeinschaft die Wohnung, in der der
Untermieter mit 14 gemeldet war, ergibt das Modell `.nein .wohnungMit14`. Der zweite Konjunkt entfaltet nur eine Definition.
Vorschlag: Annahme nennen und den Gegenfall als Konjunkt aufnehmen.

### Klasse 2

**3. `HGG/Bezuege.lean`, `praemie_meldung_monatsende` (dritter Konjunkt), `praemie_rumpfmonat_lesarten`.** `praemienMonate` zählt
den Antrittsmonat Juli als vollen Monat; die Lesart zum Rumpfmonat ist nur für den Jänner gerechnet. Vorschlag: Lesart (5) auch
für den Anfangsmonat ausweisen.

**4. `HGG/Familienunterhalt.lean`, Befund „höchstens 507,22 €“.** Die 507,22 € gelten nur bei der Mindestbemessungsgrundlage;
allgemein gilt 30 vH der Bemessungsgrundlage. Vorschlag: Überschrift eingrenzen.

**5. `HGG/Familienunterhalt.lean`, `anspruch_monoton_exakt`, Befund zum Offen-Ausgang.** Der Befund sagt „genau dann“, bewiesen
ist `Monoton ∧ Exakt`; die Gleichwertigkeit folgt aus `WertungSchnittstelle.offen_gdw`, steht aber nicht als Satz da.

**6. `HGG/Familienunterhalt.lean`, Befund „Die Offerte entscheidet“, `vwgh_offerte_entscheidet`.** Bewiesen ist nur der Fall
„Offerte vor der Einberufung“. Die Eingabe „Vertrag vor der Einberufung, Offerte danach“ ergibt `.ja` und ist rechtlich
widersprüchlich, aber nicht ausgeschlossen. Vorschlag: Befund einschränken oder die Eingabe ausschließen.

**7. Befunde auf Rechnungs- oder `rfl`-Sätzen.** `gleicher_hundertsatz_wie_zivildienst` (846 + 930 = 1776),
`partner_drei_kinder_genau_achtzig` (50 + 3·10 = 80), `gleiche_regel_bei_aenderung` (`rfl`), `verspaetet_nach_antrag` und
`verspaetet_monatserster` (folgen aus `folgemonatserster`). Vorschlag: im Befund als ausgewiesen kennzeichnen.

### Klasse 3

**8. `HGG/Familienunterhalt.lean`, `wkb_mit_unterhalt_gedeckelt`.** Der Satz betrifft die ausgeschriebene Formel mit beliebigem
`fu ≤ bg`, nicht die definierten Funktionen `familienunterhalt` und `wohnkostenbeihilfe`.

**9. Beispiele zu allgemeinen Sätzen fehlen.** `HGG/Bezuege.lean`: `ohne_meldung_keine_praemie`, `kader_nur_mit_freiwilligen`,
`einsatz_nie_weniger`, `praemie_spaeter_nie_mehr`, `anteil_voller_monat`, `anteil_monoton`, `bemessungsgrundlage_im_rahmen`.
`HGG/Familienunterhalt.lean`: `mehr_im_haushalt_nie_weniger`, `hoechstens_achtzig`, `wkb_hoechstens_zwanzig`,
`wkb_mit_unterhalt_gedeckelt`, `verspaetet_monatserster`, `verspaetet_nach_antrag`, `vwgh_offerte_entscheidet`, `kern_monoton`,
`kern_exakt`, `anspruch_monoton_exakt`.

**10. `Titel`:** `eigentum`, `vergleichbar` und `heimplatz` kommen in keinem Beispiel vor.

**11. Stille Tatsachen in Mustern.** `mitPartner` setzt `nurKinderAlleinVerpflichtet := false` und `mehrkosten := 0`; die
Wohnung im Fall übernimmt `wohnungMit14`, `offerte` und weitere Tatsachen aus `musterWohnung`, ohne sie zu nennen.

**12. `Fragen/Heeresgebuehren.lean` hat sechs Fragen;** `AGENTS.md` (Abschnitt 2) nennt zwei bis vier.

### Klasse 4

**13. `getrennt_gerundet_hoechstens_ein_cent`:** Die Richtung „ein Cent mehr“ hat keinen Zeugen im Code (sie kommt vor, etwa
bei 6 Cent Bezugsansatz).

**14. `dienstgradzulage_im_rahmen`:** Die Prosa sagt „über 2 vH“ und „unter 17 vH“, der Satz prüft „mindestens“ und
„höchstens“; die Gegenprobe fehlt an der oberen Grenze.

**15. `einsatz_nie_weniger`:** Der Docstring nennt beide Verordnungen; der Satz gilt für `ausGesetz r`.

**16. `Faelle/Einrueckung.lean`:** Der Fall nennt ein Nettoeinkommen und zugleich einen „Monatsbezug von 2 600 Euro“, ohne zu
sagen, welcher Bezug für § 26 Abs 5 gilt.

**17. `frage_monatsbezug`:** Die Antwort nennt die beiden Teilbeträge, der Satz prüft nur die Summe.

## Erledigung



| Fund | Erledigung |
|---|---|
| 1 Wirksamkeit der Einberufung | Wie Fund 2.1 der Gegenprüfung `reviews/2026-12-11-hgg-grundwehrdiener-bezuege-pr.md`: Erlassung am 4. 5. 2026 als Tatsache im Sachverhalt. Klasse 1 ist zu hoch: Die Sätze rechnen mit den Beträgen und bleiben richtig, die Prosa hing an einem nicht genannten Tag. |
| 2 `frage_wohngemeinschaft` | Annahme „nicht die Wohnung, in der man mit 14 gemeldet war“ in der Antwort; Gegenfall als Konjunkt (`.nein .wohnungMit14`); `wohnungMit14 := false` ausdrücklich gesetzt. |
| 3 Antrittsmonat | Lesart (5) gilt für beide Rumpfmonate, `praemie_meldung_monatsende` sagt „voll gezählt“, `praemie_rumpfmonat_lesarten` rechnet den Juli anteilig. |
| 4 507,22 € | Befund-Überschrift: „höchstens 30 vH der Bemessungsgrundlage, ohne Einkommen also 507,22 €“. |
| 5 „genau dann“ | Neuer Satz `anspruch_offen_gdw` aus `anspruch_monoton_exakt` und `WertungSchnittstelle.offen_gdw`, mit Beispiel. |
| 6 Offerte | Befund eingeschränkt („Liegt die Offerte vor der Einberufung …“), die widersprüchliche Eingabe ist im Befund genannt; `example` zu `vwgh_offerte_entscheidet`. |
| 7 Rechnungssätze | Im Befund als *ausgewiesen* gekennzeichnet (`gleicher_hundertsatz_wie_zivildienst`, `partner_drei_kinder_genau_achtzig`, `verspaetet_*`); `gleiche_regel_bei_aenderung` als Hinweis auf gleichen Bau. |
| 8 `wkb_mit_unterhalt_gedeckelt` | Neuer Satz `wkb_und_familienunterhalt` über die definierten Funktionen, nach dem Runden, für alle Angehörigen. |
| 9 Beispiele | Je ein `example` am Ende beider Module für alle genannten Sätze (`anspruch_monoton_exakt` über `anspruch_offen_gdw`; `kern_monoton` und `kern_exakt` gehen darin ein). |
| 10 `Titel` | `example` mit `eigentum`, `vergleichbar` und `heimplatz`. |
| 11 Muster | `mitPartner` heißt jetzt `beispielMitPartner` mit den gesetzten Feldern im Docstring; die Wohnung im Fall schreibt jedes Feld aus. |
| 12 Zahl der Fragen | Nicht geändert: Die zuletzt aufgenommenen Pakete (etwa SchBG, BPräsWG) haben sechs Fragen, und jede der sechs zeigt eine andere Grenze. |
| 13 ein Cent mehr | `example` mit 6 Cent Bezugsansatz (ohne praktische Bedeutung) und 2025 (ein Cent weniger). |
| 14 Rahmen § 4 | Prosa „mindestens“/„höchstens“; Gegenprobe an der oberen Grenze (598,80 € verletzt, 598,79 € nicht). |
| 15 `einsatz_nie_weniger` | Docstring auf das Gesetz beschränkt, Beispiel für die Verordnung 2026. |
| 16 Monatsbezug im Fall | Sachverhalt: Urlaubs- und Weihnachtsgeld je ein Monatsbezug (brutto 2 600 €); zwei Monatsbezüge in jeder Rechnung. |
| 17 `frage_monatsbezug` | Beide Teilbeträge als Konjunkte. |
