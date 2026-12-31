Inoffiziell, keine Rechtsauskunft.

# Review: Tiroler Fischereigesetz 2020 (Reviere, Pacht, Schutz, Karte, Lizenz, Anlagen, Aufsicht, Verband)

Geprüft: alle Module unter `AustrianLawLean/TirFischG/` des Pakets, `AustrianLawLean/Fragen/FischereiTirol.lean` und der Eintrag in `site/befunde.md`, gegen die gespeicherten Gesetzestexte. Nichts gebaut.
Nicht geprüft (kein Text vorhanden): VwGH Ro 2016/03/0019, LVwG-2020/46/2445-6, LVwG-2024/44/2680-23, die früheren Fassungen (auch die alte Regel zum Umlaufbeschluss in `umlaufZulaessig`).

## Klasse 1: falsches Rechtsergebnis

1. `TirFischG/Karte.lean`, `verlaengertGueltig`, `vor_einzahlung_nicht`: Nach § 15 Abs 2 gilt die Karte „mit dem Zeitpunkt der Einzahlung“, sofern der Beitrag bis 30. April **einlangt**. Das Modell lässt sie erst mit dem Einlangen gelten. Beispiel: eingezahlt am 2. Jänner, eingelangt am 5., gefischt am 3. mit Zahlungsnachweis: Gesetz ja, Modell `nein`.
   Fix: Feld `einzahlung : Datum` für den Beginn, `einlangen` nur für die Frist; Satz, Befund, Annahme „die Gültigkeit beginnt an diesem Tag“ anpassen.
2. `TirFischG/Schutz.lean`, `weidgerecht`: § 33 Abs 8 nimmt die Abs 1 bis 6 aus, also auch eine Verordnung nach Abs 4. `verordnungVerbietet` fasst Abs 4 und Abs 9 zusammen und steht vor `wasserrahmenUntersuchung`: Ein Verbot nach Abs 4 ergibt bei der Bestandsuntersuchung `.verboten`.
   Fix: zwei Felder; nur das Verbot nach Abs 9 geht Abs 8 vor.

## Klasse 2: sichere Antwort, wo sie nicht feststeht; Aussage weiter als die Norm

3. `TirFischG/Anlagen.lean`, `netzgehegeBewilligung`: `ja` ohne Ansuchen des Ausübungsberechtigten und ohne Zustimmungserklärung des Fischereiberechtigten (§ 36 Abs 2). Ebenso ohne Antrag: `zuchtBewilligung` (dort auch die Zustimmung des Grundeigentümers, § 34 Abs 2) und `Schutz.lean`, `ausnahmeZuBewilligen` (§ 33 Abs 6 „auf Antrag“).
   Fix: Antrag und Zustimmung als Eingaben.
4. `TirFischG/Pacht.lean`, `aufloesungGegenMitpaechter`: § 14 Abs 2 verlangt mehrere Mitpächter, von denen **nur einer** den Grund verwirklicht. Beides fehlt; auch beim Einzelpächter kommt `ja` (Pflicht) statt der Befugnis nach Abs 1.
   Fix: Anzahl der Pächter und der Pächter mit Grund als Eingaben.
5. `TirFischG/Revier.lean`, `erwerbAnzeige`: § 3 Abs 5 trifft nur die Änderung durch Veräußerung von Anteilen oder Realteilung. Funktion, Docstring und `anzeigefrist_wochenende` sprechen von jedem Erwerb; wer das ganze Recht erwirbt, bekommt `nein` (verspätet), obwohl ihn die Anzeigepflicht nicht trifft.
   Fix: Erwerbsart als Eingabe, sonst `none`.
6. `TirFischG/Aufsicht.lean`, `darfAnhalten`: `false` für jemanden beim Fischfang ohne dringenden Verdacht, den § 43 Abs 1 lit a anzuhalten erlaubt. Fix: lit a einbeziehen oder `darfZurEinstellungAuffordern` nennen.
7. `TirFischG/Verband.lean`, `imAmt`: `true` für jeden Tag vor dem Amtsantritt. Fix: `Datum.le amtsantritt tag` voraussetzen.
8. `TirFischG/Verband.lean`, `disziplinarstrafeZulaessig`: `ja` auch bei Verjährung (§ 55 Abs 5); der Docstring sagt es, der Name nicht. Fix: beide Prüfungen in einer Funktion verbinden.

## Klasse 3: fehlende Prüfung

9. Funktionen ohne Geltungsprüfung geben für alte Fälle das heutige Ergebnis: `bewilligungErloschen` (Bewilligungen nach dem Gesetz 2002, § 65 Abs 8), `dreiJahresFristOffen` (Schranke Jahr 2000 statt 2021: eine Tat von 2015 wird nach neuem Recht beurteilt), ferner `aufsichtAnwesend`, die Funktionen zu § 43, `erteilbar`, `aufloesung`. Fix: `none` vor 2021 oder im Modulkopf sagen, dass sie nur das geltende Recht beschreiben.
10. `Revier.lean`, `darfAusueben`: `ja` für jeden Volljährigen mit Karte, ohne dass ihm die Ausübung zusteht (§ 2 Abs 12) und ohne Revier (§ 9 Abs 1; nur dieses steht unter ‚Nicht modelliert‘). `einbeziehungPflicht` verlangt kein benachbartes Gemeinschaftsrevier (§ 6 Abs 2). Fix: Eingaben oder die Namen und Docstrings auf die geprüften Voraussetzungen beschränken.
11. `fristGewahrt` bei `pachtvorlage`, `wahlanfechtungZulaessig`, `bestellungsAnzeige`, Meldungen: sicheres `nein` nach dem Eingangstag, obwohl offen ist, ob AVG gilt und damit auch der Postlauf nach § 33 Abs 3 AVG nicht zählt (nur Abs 2 ist als Lesart genannt). Fix: Annahme ergänzen oder Aufgabetag berücksichtigen.
12. `Anlagen.lean`, `bewilligungErloschen`: Ende am Wochenende (Rechtskraft 2. Mai 2023, 2. Mai 2026 ist Samstag) wird ohne Gegenlesart sicher als erloschen ab 3. Mai gerechnet. Fix: als Lesart mit Gegenlesart nennen.

## Klasse 4: Text

13. `site/befunde.md`, ‚Schweigen gilt als Ja‘: Es fehlen die **vollständige** Anzeige, die weiter bestehende Pflicht zur Untersagung nach § 12 Abs 5 (Antrag von 75 %, kein Bewirtschafter) und der bestätigungsbedürftige Bewirtschafter (§ 10 Abs 1 lit d).
14. `Fragen/FischereiTirol.lean`: Die Fragen oder Antworten zu Lizenzeinheiten, Besatz, Strom, 100 kg und Quorum nennen Tirol nicht. Die Quorum-Antwort lässt weg, dass die Versammlung auch ordnungsgemäß bekanntgemacht sein muss (§ 51 Abs 5).
15. Sätze, die nur die Definition entfalten (`hundert_kg_nur_anzeige`, `gast_nie_jahreslizenz`, `verweisung_nur_schwerwiegend`, `ohne_staatsbuergerschaft_nicht`, `keine_ausnahme_bei_lit_b`, `eigenrevier_ohne_antrag`), sind nicht als solche ausgewiesen und stehen teils als Schlüsselsätze in der Modultabelle. In `eigen_oder_gemeinschaft` steckt der Ausschluss schon im gemeinsamen Parameter. Fix: im Docstring kennzeichnen.
16. `Revier.lean`, Befundtitel ‚Am Monatsende ohne Werktag offen‘ ist unverständlich; gemeint ist: Ende der Monatsfrist an einem arbeitsfreien Tag.

## Ohne Befund

Die eigenen Antworten auf die neun Fragen und die nachgerechneten Grenztage (30. März, 30. April 2028, 2. Mai 2026, 4. Juli 2026, 28. Februar) stimmen mit dem Modell überein, abgesehen von Fund 1. Von den als wirkungslos vermerkten Paragraphen liegt nur § 11 vor (nachgelesen, ohne Widerspruch); die übrigen, auch §§ 23, 24 und 26, sind nicht geprüft. § 32 ist im Modell nur erwähnt (Verordnungsrecht).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Einzahlung (Beginn) und Einlangen (Frist) sind getrennte Eingaben in `Verlaengerung`. |
| 2 | Behoben: `verbotNachAbs4` und `verbotNachAbs9` getrennt; nur das Verbot nach Abs 9 geht Abs 8 vor. |
| 3 | Behoben: Antrag und Zustimmung als Eingaben. Ohne Antrag `nein`; fehlende Zustimmungserklärung `offen`, weil der Text keine Folge nennt. |
| 4 | Behoben: `aufloesungGegenMitpaechter` verlangt mindestens zwei Pächter, von denen nur einer den Grund verwirklicht. |
| 5 | Behoben: Erwerbsart als Eingabe, sonst `none`. |
| 6 | Behoben: `darfAnhalten` umfasst lit a; neu `darfZurEinstellungAuffordern`. |
| 7 | Behoben: vor dem Amtsantritt nicht im Amt. |
| 8 | Behoben: `disziplinarstrafeZulaessig` prüft die Verjährung mit. |
| 9 | `bewilligungErloschen` und die Verjährung geben vor 2021 `none`; die Funktionen ohne Datum sind in den Modulköpfen als geltendes Recht gekennzeichnet. |
| 10 | `darfAusueben` heißt jetzt `persoenlicheVoraussetzungen` und sagt, was es nicht prüft; `einbeziehungPflicht` verlangt ein benachbartes Gemeinschaftsrevier. |
| 11 | Annahme ergänzt: Eingabe ist der für die Frist zählende Tag; der Postlauf wird nicht entschieden. |
| 12 | Behoben: zwischen drittem Jahrestag und nächstem Werktag `offen`, Gegenlesart im Modulkopf. |
| 13 | Text ergänzt. |
| 14 | Fragen nennen Tirol; Quorum-Antwort nennt die Bekanntmachung. |
| 15 | Sätze als ausgewiesen gekennzeichnet; aus den Modultabellen als Schlüsselsätze entfernt, wo ein anderer bleibt oder der Satz nur entfaltet. |
| 16 | Überschrift neu gefasst. |

Die Gerichtsentscheidungen ohne gespeicherten Text sind nicht geprüft; an ihnen wurde nichts geändert.

Nachtrag: VwGH Ro 2016/03/0019 (J03), LVwG-2020/46/2445-6, LVwG-2024/44/2680-23, die Abfragen zu ‚FischereiG Tir 2020‘ und die §§ 48 und 52 in der Fassung zum 31. Dezember 2023 sind danach im RIS geprüft. Sie bestätigen die Module; ergänzt wurde nur der Hinweis auf LVwG-2025/34/3092-3 (§ 52, Parteistellung) im Kopf von `TirFischG/Verband.lean`.
