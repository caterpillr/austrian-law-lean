Gemini nicht verfügbar (Kontingent erschöpft); Gegenprüfung durch einen unabhängigen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.

# Review: Wiener Baumschutzgesetz (Schutz, Bewilligung, Strafen)

Geprueft: `WrBaumSchG/Schutz.lean`, `Bewilligung.lean`, `Strafen.lean`, `Fragen/Baumschutz.lean`, `Faelle/Baumfaellung.lean`
gegen RIS-Text (`/tmp/w37/p*.txt`, Fassung 13. 12. 2026; `p9n` = ab 1. 1. 2027, einziger Unterschied 5.230 statt 5.000 Euro).
Klassen: 1 = Modell falsch, 2 = Behauptung falsch/ueberzogen, 3 = fehlende Abdeckung, 4 = Prosa/Kleinigkeit.
Keine Klasse-1-Funde. Verifiziert und in Ordnung: alle Zahlen und Grenzen (40 cm `<=`, 15-cm-Staffel `(u+14)/15`, 20 Baeume `20 < anzahl`,
3-%-Schwelle in beide Richtungen inklusiv, 14 Tage, 2 Jahre, Kalenderjahr+1, 1.000/70.000/12.000 Euro, 6/2 Wochen), Aufrunden auf 10 Cent,
Obstbaumliste a bis k samt Vogelkirsche, Feststehend-schlaegt-offen in `geschuetzt`/`verboten`/`anspruch` (Kleene `und`/`oder` bestaetigt),
alle woertlichen Zitate in den drei Dateikoepfen gegen die Statuttexte (inkl. "laesst"/"laeßt"), Dokumentnummern `LWI40016878/79/80/81/82/83`, `...5413`, `...8888`.
Lesarten (§ 3 Abs 2, § 5 Abs 6, § 7 Abs 3, § 9 Abs 3b, § 6 Abs 2a, § 4 Abs 1 Z 4, § 4 Abs 1 Satz 2) sind alle im Kopf als Lesart gekennzeichnet.

## Funde

1. **Schutz.lean, `zu_klein_nie_offen` / Befund "Ein Baum unter 40 cm ist nie geschuetzt" (Klasse 2, zugleich 3).**
   § 7 Abs 2: "Die im Zuge von Ersatzpflanzungen gepflanzten Baeume gelten als Baumbestand im Sinne des § 1." (Ersatzbaeume haben nach § 6 Abs 2
   nur 16 bis 18 cm Stammumfang; nach § 8 Abs 2 gilt § 7 sinngemaess fuer Umpflanzungen.) Das Gesetz kennt also geschuetzte Baeume unter 40 cm.
   `geschuetzt 17 .andere Ausnahmen.keine = .nein` ist damit fuer Ersatzbaeume nicht unbedingt die Antwort des Gesetzes. Die Aussage "nie"
   (Befund, Docstring von `zu_klein_nie_offen`, `schutz_grenze`) ist ueberzogen, solange § 7 Abs 2 weder modelliert noch in `## Nicht modelliert`
   (Schutz) oder als Lesart/Spannung genannt ist (in keiner der drei Dateien steht § 7 Abs 2 oder § 8 Abs 2 in einer Nicht-modelliert-Liste).
   Vorschlag: Eingabe `ersatzbaum : Bool` oder Hinweis in Befund und Nicht-modelliert; Befund einschraenken auf "Bestandsbaeume".

2. **Bewilligung.lean, Befund `Ausgleichsabgabe (abgabe_monoton, ...)` (Klasse 2).** Der Befund sagt, der Betrag "sinkt mit der Zahl der gepflanzten
   Ersatzbaeume". Bewiesen ist nur `abgabe_monoton` (waechst mit `gefordert`) und `abgabe_null_bei_voller_ersatzpflanzung`. Ein Satz
   `p ≤ p' → abgabe satz g p' ≤ abgabe satz g p` fehlt (steht nur in `GemeindeAbg.Ausgleichsabgaben`). Satz nachziehen oder Prosa kuerzen.

3. **Bewilligung.lean, `ersatzStand` / `ersatz_erfuellt_grenze` (Klasse 2, Lesart).** § 7 Abs 3 "durch zehn Jahre hindurch": Das Modell setzt `erfuellt`
   am Jahrestag selbst (`Datum.le (pflanzung.plusJahre 10) heute`, Pflanzung 1. 4. 2026 -> erfuellt am 1. 4. 2036). Bei `lage` wird derselbe
   `plusJahre`-Tag dagegen als noch innerhalb der Frist behandelt (Ende mit Ablauf dieses Tages, § 32 Abs 2 AVG, § 902 ABGB). Beides gleichzeitig ist
   in sich uneinheitlich: Nach der Tagesendregel waere die Dauer von zehn Jahren erst mit Ablauf des 1. 4. 2036 voll, "erfuellt" also erst ab 2. 4. 2036.
   Die Lesart im Kopf nennt den Anniversartag ausdruecklich, begruendet ihn aber nicht und weist die Abweichung von der in `lage` benutzten Zaehlung nicht aus.
   Entweder angleichen (`lt` statt `le`) oder im Kopf begruenden; der Test `ersatz_erfuellt_grenze` friert die Variante ein.

4. **Bewilligung.lean, Fristen allgemein (Klasse 3).** (a) Das Repo hat seit Paket G (`Grundlagen/Fristende`, § 33 Abs 2 AVG, Art 5 EuFrUeb) eine zentrale
   Regel fuer Fristende an Samstag/Sonntag/Feiertag; der Kopf sagt nur "ob sie fuer diese Frist gilt, ist ungeklaert" und rechnet nicht damit.
   Mindestens ein Verweis auf das zentrale Modul (und die Begruendung, warum es hier nicht angewandt wird: Erloeschensfrist, § 5 Abs 6) fehlt.
   (b) `anzeigeRechtzeitig` (§ 4 Abs 3 "mindestens 2 Wochen vor") ist eine Rueckwaertsfrist (Art 1 EuFrUeb nimmt sie aus); die Zaehlung
   (`anzeige + 14 ≤ durchfuehrung`, beide Tage mitgezaehlt) ist eine Lesart, aber nicht als solche im Kopf gekennzeichnet; der Befund `anzeige_grenze`
   ("am 14. Tag rechtzeitig, am 13. nicht") stellt sie als Gesetzesinhalt dar.

5. **Bewilligung.lean, `lage` (Klasse 3, 4).** (a) § 5 Abs 6 Satz 3 "Der Magistrat kann in begruendeten Faellen im Bescheid davon abweichende Fristen
   festsetzen" ist weder parametrisiert noch in `## Nicht modelliert` genannt; der Docstring sagt nur "falls der Bescheid nichts anderes sagt", die Funktion
   kann aber nichts anderes sagen. (b) Am Tag der Rechtskraft selbst liefert `lage` `.zulaessig` ("erst dann begonnen werden, wenn ... rechtskraeftig
   geworden ist" laesst Tag und Uhrzeit offen), waehrend `nachBaubeginnsanzeige` denselben Fall richtig als `.offen` fuehrt. Uneinheitlich, im Kopf nicht
   begruendet. (c) `Lage.zulaessig` ("Die Entfernung ist zulaessig") ist nur "nach § 5 Abs 5/6 nicht ausgeschlossen"; § 11a (Z 4) und die
   Bescheidinhalte sind nicht eingerechnet. Docstring praezisieren.

6. **Strafen.lean, `verjaehrungBeginn` / `verjaehrung_beginn` (Klasse 3).** Die Funktion ist die Identitaet auf `ersatzpflanzung`; der Parameter
   `_entfernung` ist unbenutzt. § 19 Abs 4: Das Gesetz LGBl 19/2024 tritt "mit Ausnahme der Strafbestimmungen des § 13 Abs. 1 bis 3 und Abs. 6 bis 6b
   rueckwirkend am 15. Jaenner 2024" in Kraft, d. h. Abs 6b gilt nicht rueckwirkend; fuer eine Entfernung vor dem Inkrafttreten (Kopf nennt 16. 4. 2024)
   waere der Verjaehrungsbeginn nicht der Tag der Ersatzpflanzung. Das ist weder gerechnet noch in `## Nicht modelliert` genannt (§ 19 fehlt dort
   ganz). Ausserdem: "erforderliche Ersatzpflanzungen" (Mehrzahl) wird auf ein einziges Datum abgebildet; teilweise Durchfuehrung und der Fall "keine
   Ersatzpflanzung erforderlich" (dann `none` = Verjaehrung laeuft nie?) sind nicht behandelt. Der Befund "Verjaehrung beginnt spaet" ist als
   Definitionsentfaltung ausgewiesen, aber dann zumindest die Zeitgrenze und Mehrzahl nennen.

7. **Strafen.lean, Abdeckung (Klasse 3).** § 13 Abs 5 ("Der Versuch ... ist strafbar") steht als Zitat im Kopf, ist aber weder modelliert noch
   in `## Nicht modelliert` (dort Abs 4, 6, 6a, 7, 8). Ferner sind die acht Uebertretungen des Abs 2 nur Etiketten fuer den Rahmen; es gibt keine
   Tatbestandslogik (z. B. dass Z 6 aus § 11a folgt). Das sollte im Kopf klar stehen, damit `Uebertretung` nicht als Tatbestandsmodell gelesen wird.

8. **Schutz.lean, `Eingriff.entfernen (bewilligung : Bool)`, `entfernen_ohne_bewilligung_verboten` (Klasse 3).** § 4 Abs 3 Satz 1: Bei Entfernung nach
   dem Wiener Pflanzenschutzgesetz oder der Unionsliste "bedarf es hiezu keiner Bewilligung nach diesem Gesetz"; `entfernen false` an einem geschuetzten
   Baum ergibt aber `.ja` (verboten). Die Ausnahme steht nur im Zitat von Bewilligung.lean, nicht im Schutz-Modul und in keiner Nicht-modelliert-Liste.
   Auch ein erloschener oder noch nicht rechtskraeftiger Bescheid (§ 5 Abs 5, 6) wird vom Bool "liegt eine Bewilligung vor" nicht erfasst (nach
   § 13 Abs 2 Z 3 "entgegen §§ 4 oder 5" strafbar, nach `verboten` aber "nicht verboten"). Im Docstring kennzeichnen.

9. **Nicht-modelliert-Listen unvollstaendig (Klasse 3/4).** In Bewilligung.lean fehlen: § 4 Abs 2 (Beschraenkung auf das unumgaenglich notwendige
   Ausmass), § 4 Abs 3 Satz 1, § 5 Abs 6 Satz 3 (siehe 5a), § 7 Abs 1 und 2 (siehe 1), § 6 Abs 2a als Ermessen (nur die Rechnung), § 9 Abs 1
   (Abgabe nur bei Feststellung nach § 6 Abs 5), § 9 Abs 2, § 9 Abs 5 Satz 3 und 4 (Anspruchsberechtigung), § 10 (Einstellung), § 12, § 19 Abs 3
   (Altverfahren vor 1998: altes § 9 Abs 3) und Abs 4. Die Liste beginnt "§ 5 Abs 1 ... § 17" und suggeriert Vollstaendigkeit fuer §§ 4 bis 17.

10. **Fragen/Baumschutz.lean, `frage_ausgleichsabgabe` (Klasse 2).** Frage "Kostet mich das ab 2027 mehr als heuer?" Antwort "Ja". Das Modell (Befund
    `einheitssatz_wechsel`, Fall `fall_abgabe`) sagt ausdruecklich, welcher Stichtag zaehlt (Bemessungsbescheid? Kundmachung? Abs 3c), sei offen;
    die Antwort beschreibt das nicht. Es wird auch vorausgesetzt, dass ein Feststellungsbescheid nach § 6 Abs 5 vorliegt (§ 9 Abs 1). Der Satz beweist
    nur zwei Zahlen, nicht "mehr"; ein `<` waere naheliegend. Antwort mit Vorbehalt versehen ("wenn die Fassung ab 1. 1. 2027 anzuwenden ist").

11. **Faelle/Baumfaellung.lean, `fall_strafe` und Abschnitt "Das ist eine Verwaltungsuebertretung" (Klasse 2).** Der Text behaelt "Das ist eine
    Verwaltungsuebertretung ... nach § 13 Abs 2 Z 6; die Fassung der Z 1 bis 4 trifft sie nicht". Der Lean-Satz zeigt nur, dass Z 6 im leichten
    Rahmen liegt (`schwer = false`, Rahmen 0 bis 12.000); die Zuordnung des Sachverhalts zu Z 6 und der Ausschluss von Z 2 (§ 3 Abs 1 Z 2 mit
    Bewilligung nicht verboten) und Z 3 sind nicht bewiesen. Behauptung abschwaechen ("im Modell: Z 6; Rahmen ...") oder den Ausschluss beweisen.
    Ausserdem (Klasse 4): Der Sachverhalt nennt Bauklasse und Bauweise nicht; bei Z 4 gilt in Bauklassen I/II "grundsaetzlich hoechstens 20 v. H."
    (hier 2 von 2 geschuetzten Baeumen = 100 %). Das Fall-Nicht-modelliert erwaehnt den Richtwert nicht.

12. **Strafen.lean, Kleinigkeiten (Klasse 4).** (a) Docstring `zustaendigBeiEntfernung`: "(Annahme: sonst gerichtlich strafbare Handlung liegt vor)"
    ist falsch herum gesagt, gemeint ist "keine". (b) Der Befund "Wer ohne Bewilligung 20 Baeume entfernt, begeht eine Verwaltungsuebertretung"
    steht ohne den Vorbehalt von Abs 2 ("sofern keine gerichtlich strafbare Handlung vorliegt", etwa StGB) und von Frage 25 Baeume im Fall `<= 20`
    unter "Annahmen" nur indirekt. (c) `zulaessig .zutrittAuskunft 0 = true`: Eine Geldstrafe von 0 Cent ist als "zulaessig" ausgewiesen; die Annahme
    "Mindestmass 0" ist dokumentiert, aber das Beispiel ist irrefuehrend. (d) `zustaendigBeiEntfernung 0 = .magistrat`.

13. **Bewilligung.lean, `valorisiert` / `valorisiert_beispiel`, `nachAbs2a` (Klasse 3, 4).** Die Lesart "abschneiden, dann aufrunden" (statt etwa
    kaufmaennisch auf zwei Dezimalstellen runden) wird von keinem Beispiel getrennt: 517.051,15 Cent ergibt nach beiden Lesarten 517.060. Beispiel
    mit Bruchteil <0,5 Cent und letzter Centstelle 0 ergaenzen (z. B. exakter Wert 517.050,2: abgeschnitten 517.050, gerundet nach oben 517.060).
    `nachAbs2a n` rechnet je Zahl `n`; ob "jeweils zwei vorzuschreibenden Ersatzbaeumen" je Baum oder je Bescheid gezaehlt wird (3+3 Baeume ergaeben
    2+2 = 4 Pflanzungen je Baum, aber 3 je Bescheid), ist nicht gesagt.

14. **Bewilligung.lean, `nachBaubeginnsanzeige` (Klasse 4).** Die Funktion prueft nicht, dass die Bewilligung auf Z 4 beruht (nur Docstring), und kann
    "noch keine Baubeginnsanzeige eingelangt" nicht darstellen (`Option Datum` waere ehrlicher); in diesem Fall ist das Entfernen nach § 11a nicht zulaessig.

15. **Bewilligung.lean, Befund `zwanzig_prozent_grenze` (Klasse 4).** "darf einer, nicht zwei entfernt werden muessen" klingt zwingend, obwohl der Kopf
    ("Richtwert", "grundsaetzlich") das Gegenteil sagt; Wortlaut "grundsaetzlich" in der Docstring-Aussage mitfuehren.

## Zusammenfassung der Pruefung zu den verlangten Punkten

* Grenzen und Richtungen: kein Fehler (siehe oben). Rundung: "angefangene 15 cm" und "auf 10 Cent aufgerundet" rechnerisch korrekt.
* Wertung vs Bool: Tatbestandsausschluesse schlagen offen (`zu_klein_nie_offen`, `obstbaum_nie_geschuetzt`, `ein_grund_genuegt`, `verboten`); keine
  stille Projektion einer Wertung auf Bool; keine stillen Defaults in den neuen Strukturen.
* Ehrliche Ergebnistypen: "nicht geregelt" wird nirgends `true`; Ausnahme: Fund 8 (bewilligungsfreie Entfernung).
* Judikatur: 0 Treffer laut Kopf, nicht nachgeprueft (kein RIS-Zugriff erlaubt).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `WrBaumSchG/Schutz.lean`: Befund auf Bestandsbäume eingeschränkt; § 7 Abs 2 und § 8 Abs 2 unter „Nicht modelliert“. |
| 2 | `WrBaumSchG/Bewilligung.lean`: Satz `abgabe_antimonoton` ergänzt. |
| 3 | `ersatzStand` zählt wie `lage` (erfüllt ab dem Folgetag des Jahrestags); Lesart, Satz `ersatz_erfuellt_grenze` und Befund angepasst. |
| 4 | Lesart zu § 4 Abs 3 Satz 2 (Rückwärtsfrist, Zählung) und Begründung, warum `Grundlagen.Fristende` nicht angewandt wird, im Kopf. |
| 5 | § 5 Abs 6 Satz 3, Tag der Rechtskraft (Lesart) und Docstring von `Lage.zulaessig` im Kopf und bei der Definition. |
| 6 | `WrBaumSchG/Strafen.lean`: Docstring von `verjaehrungBeginn` (Mehrzahl, kein Bedarf, § 19 Abs 4), § 19 Abs 4 unter „Nicht modelliert“. |
| 7 | Abs 5 unter „Nicht modelliert“; Docstring von `Uebertretung`: nur Etiketten für den Rahmen. |
| 8 | Ausnahme § 4 Abs 3 Satz 1 und der Bool der Bewilligung unter „Nicht modelliert“ in `Schutz.lean`. |
| 9 | Listen in `Bewilligung.lean` ergänzt. |
| 10 | Frage `frage_ausgleichsabgabe`: Vorbehalt zum Stichtag, Satz beweist zusätzlich `<`. |
| 11 | `Faelle/Baumfaellung.lean`: Zuordnung zu Z 6 als Anwendung bezeichnet, Richtwert Z 4 unter „Nicht modelliert“. |
| 12 | Docstring und Befund in `Strafen.lean` berichtigt (Vorbehalt Abs 2). Die Beispiele mit 0 Cent bleiben (Rahmen ohne gesetzliche Untergrenze, siehe Annahmen). |
| 13 | Rundungslesart bleibt als Lesart gekennzeichnet; ein trennendes Beispiel wurde nicht ergänzt; `nachAbs2a` unter „Nicht modelliert“ eingeordnet (je Zahl gerechnet). |
| 14 | Docstring von `nachBaubeginnsanzeige` präzisiert (Z 4, keine Anzeige). |
| 15 | Befund zum Richtwert („grundsätzlich“) umformuliert. |
