# Semantisches Review vom 26. Dezember 2026: Wohnbauförderung Tirol, Kärnten, Vorarlberg (Gleichstellung, Ausnahmen, Vermieten, Fristen)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/TirWFG/Gleichstellung.lean`, `AustrianLawLean/TirWFG/Nutzung.lean`, `AustrianLawLean/VbgWBFG/Antragsberechtigung.lean`,
`AustrianLawLean/KtnWBFG/Nutzung.lean`, `AustrianLawLean/Fragen/WohnbauAusnahmen.lean`, der neue Eintrag in `site/befunde.md`.

## Prüfumfang

* Zuerst Normtext, Fragen und Grenztage, dann Vergleich mit dem Modell. Die Antworten auf die Fragen stimmen im Ergebnis mit dem
  Blinddurchgang überein, außer wo unten genannt.
* Als „ohne Wirkung“ geführte Stellen nachgelesen: § 14 Vbg. Wohnbauförderungsgesetz (wirkt auf 2.2), §§ 9 und 12 K-WBFG 2017
  (§ 9 siehe 2.6, § 12 ohne Befund), §§ 27 und 28 TWFG 1991 (ohne Befund).
* Rechtsprechung: ‚K-WBFG 2017 §33‘ (VwGH) wiederholt, 0 Treffer wie angegeben.
* § 19 Vbg. Wohnbauförderungsgesetz in der Fassung vom 1. Juni 2016 (`LVB40005010`) abgerufen: Abs 7 wie im Befund beschrieben.
* Kein `lake build`; Zitate gegen die gespeicherten Normtexte verglichen.

## Gesamturteil

Die Grundregeln, Altersgrenzen und Grenztage sind richtig übersetzt. Vor der Veröffentlichung zu beheben: der verkürzte Satz zu Kärnten auf
der Befundseite, das sichere „keine Zustimmung nötig“ in Vorarlberg, die still entschiedene Verschiebung beim Ersterwerb, das sichere `nein`
für Gesellschaften mit Sitz im EU-Ausland und die Antwort zur Vermietung in Kärnten.

**Funde: Klasse 1: 0, Klasse 2: 6, Klasse 3: 5, Klasse 4: 8.**

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `site/befunde.md`, Eintrag ‚Wohnbauförderung‘ | „In Kärnten gibt es ohne Zustimmung des Landes keine Ausnahme davon, die alte Wohnung aufzugeben.“ § 5 Z 21 lit d: „Ausnahmen gelten bei Bezug einer Dienstnehmerwohnung“, ohne Zustimmung. Modulkopf und `aufgabePflicht true false …` sagen es richtig. | ‚… außer beim Bezug einer Dienstnehmerwohnung‘ ergänzen, auch in der Übergabe des Befunds. |
| 2.2 | `VbgWBFG/Antragsberechtigung.lean`, `zustimmungNoetig` | `zustimmungNoetig false … = some false`: aus dem Schweigen des § 20 Abs 2 wird ‚keine Zustimmung nötig‘. Bei einem Erneuerungskredit ist ein Veräußerungsverbot zugunsten des Landes einzuverleiben (§ 14 Abs 2), und eine Übertragung ohne Zustimmung führt bei Zuschüssen zum Schuldendienst zur Rückforderung (§ 7 Abs 1 lit b). | `Option Wertung`: offener Neubaukredit `ja`, sonst `offen`; §§ 7 Abs 1 lit b und 14 Abs 2 im Kopf nennen. |
| 2.3 | `VbgWBFG/Antragsberechtigung.lean`, `ersterwerb`, `ersterwerb_feiertag` | Der Kopf sagt selbst, das Gesetz sage nicht, ob das Ende der drei Jahre auf einem freien Tag rückt; der Code entscheidet es. Meldung 1. 5. 2022, Übergang 2. 5. 2025, Ausnahme `.nein`: `some .ja`. Es ist eine Höchstfrist (`AGENTS.md` 3.2, ‚Fristen: Rahmen, Beginn, Richtung‘). | Zwischen rechnerischem und verschobenem Ende `Wertung.oder .offen ausnahme`; Beispiel auf beide Lesarten umstellen. |
| 2.4 | `TirWFG/Nutzung.lean`, `erwerberImKreis`, Fall `.weitergabeDienstnehmer false` | Sicheres `nein` ohne Sitz in Österreich. § 17a Abs 2 stellt EU- und EWR-Gesellschaften, die in Ausübung einer Grundfreiheit ansuchen, den österreichischen juristischen Personen gleich, Abs 3 auch sonst nach Unionsrecht. | Ohne Sitz in Österreich `offen` (oder eine Wertung ‚gleichgestellt‘ als Eingabe). |
| 2.5 | `KtnWBFG/Nutzung.lean`, `vermietungVoraussetzungen` | § 20 Abs 3 sagt von „Geförderte Wohnungen gemäß § 1 Abs. 1“, sie dürften nur an begünstigte Personen und die dort genannten Stellen vermietet werden. Ob das neben § 33 („an nicht nahestehende Personen“) gilt, ist offen (Stellung im III. Abschnitt). Das Modell gibt ohne jede Angabe zur Begünstigung des Mieters `some .ja`, ohne die Lesart zu nennen. | Als Lesart mit Gegenlesart in den Kopf, besser: Eingabe `mieterBeguenstigt : Wertung := .offen` und bei nicht begünstigtem Mieter `offen`. |
| 2.6 | `Fragen/WohnbauAusnahmen.lean`, `frage_ktn_vermieten` | Die Frage sagt nur ‚beruflich‘; § 33 verlangt „zwingender beruflicher Gründe“, die Antwort nennt das nicht und beginnt mit ‚Ja‘, obwohl das Land nur genehmigen kann. Unerwähnt bleibt auch, dass nach § 9 Abs 2 Z 3 allfällige Annuitätenzuschüsse einzustellen sind, wenn das Objekt anderen überlassen wird. | ‚Möglich, mit Genehmigung: wenn die beruflichen Gründe zwingend sind …‘; Hinweis auf § 9 Abs 2 Z 3. |

## Klasse 3: Kleinere Lücken

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `VbgWBFG/Antragsberechtigung.lean`, `ersterwerb` | Übergang vor der Meldung gibt `.offen`, auch wenn die Ausnahme `.ja` ist. | `Wertung.oder .offen ausnahme`. |
| 3.2 | `TirWFG/Gleichstellung.lean`, `beihilfeVoraussetzung`, `minderjaehrig_nur_nachsicht` | Ob die Nachsicht nach § 17 Abs 6 auch die Volljährigkeit nach § 17a Abs 1 lit a erfasst, wird still verneint: Ein minderjähriger Unionsbürger mit dringenden sozialen Gründen, ohne fünf Jahre Wohnsitz und mit Abs 3 `.nein` erhält `nein`, ein Österreicher `offen`. `TirWFG.Beihilfe.persoenlich` führt Gleichgestellte unter `staatsbuerger` und kommt dort zu `offen`. Der Docstring ‚öffnen nur dringende soziale Gründe‘ verschweigt, dass das Beispiel auch auf dem Wohnsitz seit der Geburt beruht. | Lesart nennen und dort `offen`, oder Gegenlesart im Kopf mit Beispiel. |
| 3.3 | `TirWFG/Nutzung.lean`, `nachlassZuBeruecksichtigen` | § 45 Abs 10 ist schon in `TirWFG.Eigentum.nachlassZuBeruecksichtigen` modelliert (gleicher Name, andere Argumentfolge, derselbe `@key`); ebenso § 17 Abs 4 und 6 in `TirWFG.Beihilfe`. | Die vorhandene Definition verwenden oder im Kopf auf sie verweisen und die Gleichheit beweisen. |
| 3.4 | `TirWFG/Nutzung.lean`, `erwerberImKreis`, `mieterImKreis`; `VbgWBFG/Antragsberechtigung.lean`, `aufgezaehlt` | § 18 Abs 4 und 5 gelten nur für „geförderte“ Eigenheime und Wohnungen (§ 2 Abs 3); die Annahme steht nirgends, nach der Rückzahlung wäre das `nein` falsch. Bei § 3 Abs 2 lit a Z 2 fehlt die Voraussetzung „für den Eigenbedarf“. | Als Annahme in Kopf und Docstring, oder als Eingabe. |
| 3.5 | `KtnWBFG/Nutzung.lean`, `anpassung` | Die Änderungen sind nach § 5 Z 22 durch Verordnung kundzumachen; der Docstring nennt die Rechengröße ‚die neuen Grenzbeträge‘. Zur Lesart ‚nach Z 1‘ (alle drei Beträge gerundet) zeigt kein Satz den Unterschied. | ‚rechnerisch, ohne Kundmachung‘; ein Beispiel mit der Gegenlesart. |

## Klasse 4: Prosa

1. `ersterwerb_feiertag`: Der Docstring sagt ‚Sonntag‘; der 1. Mai 2025 ist ein Donnerstag und Feiertag.
2. `KtnWBFG/Nutzung.lean`, Kopf: „Beträgen nach Z 1“ ist kein Wortlaut (dort „Beträge nach Z 1“).
3. `TirWFG/Gleichstellung.lean`, Befund ‚Kinder und Enkel‘: ‚nur bis zum 21. Geburtstag gleichgestellt‘ gilt nur für lit b (‚als Angehörige‘).
   In `site/befunde.md` ‚volljährige Unionsbürger‘.
4. `frage_ktn_zweite_wohnung`: Die Annahme ‚Förderung nach dem 1. Jänner 2018 beantragt‘ fehlt. `frage_vbg_gemeinde_wohnheim`: statt ‚Nein‘
   besser ‚Nach § 3 Abs 2 nicht vorgesehen‘.
5. `KtnWBFG/Nutzung.lean`, `@nicht-modelliert` zu § 5 Z 15 bis 17: ‚Begriff ohne hier gerechnete Folge‘ trägt bei Jungfamilie, Gleichstellung und
   Einkommen nicht; den Grund nennen (nicht Gegenstand dieses Moduls). `antragEingebracht`: nicht ‚die Baubehörde‘ verlangt, sondern die
   baurechtlichen Vorschriften.
6. Die älteren Module (`VbgWBFG.Foerderungswerber`: § 3 Abs 2 lit b bis f, Abs 3, § 15; `KtnWBFG.Foerderungswerber`: § 14 Abs 2;
   `TirWFG.Foerderungswerber`: § 17 Abs 4, § 17a, § 18 Abs 3) führen nun Modelliertes noch als ‚nicht modelliert‘.
7. Befund zu § 19 Abs 7: ergänzen, dass die Pflichten der Gemeinden heute in § 19b Abs 1 stehen. Nach `AGENTS.md` 4.8a gehört ein Verweis ins
   Leere auf die Seite ‚Fehler‘ mit Issue; das braucht den Eigentümer.
8. `nachlassZuBeruecksichtigen`: Ein Nachlass nach dem Ansuchen ergibt `some true` (unmögliche Eingabe nicht abgefangen).

## Erledigung

| Befund | Was geschah |
|---|---|
| 2.1 Kärnten, Dienstnehmerwohnung fehlt | Befund in `site/befunde.md` ergänzt. |
| 2.2 `zustimmungNoetig` | Ergebnis ist `Option Wertung`; ohne offenen Neubaukredit `offen`. §§ 14 Abs 2 und 7 Abs 1 lit b im Kopf genannt. |
| 2.3 Ersterwerb, Verschiebung der Höchstfrist | Zwischen rechnerischem und verschobenem Ende `offen` (mit Ausnahme `ja`); `ersterwerb_feiertag` angepasst. |
| 2.4 `erwerberImKreis` ohne Sitz in Österreich | `offen` statt `nein`, Grund im Kopf (§ 17a Abs 2 und 3). |
| 2.5 § 20 Abs 3 K-WBFG | Eingabe `mieterBeguenstigt` (Voreinstellung `offen`), offene Lesart im Kopf, Beispiel. |
| 2.6 Frage zur Vermietung in Kärnten | „zwingend“ und Ermessen ergänzt, Hinweis auf laufende Zuschüsse. |
| 3.1 Übertragung vor der Meldung | Ausnahme `ja` wirkt auch hier; Beispiel. |
| 3.2 Minderjährige und Nachsicht (§ 17 Abs 6) | `beihilfeVoraussetzung` entfällt (siehe 3.3). `zuschussVoraussetzung` und damit `buergschaftVoraussetzung` geben bei dringenden sozialen Gründen `offen`; offene Frage im Kopf. |
| 3.3 Doppelungen | `nachlassZuBeruecksichtigen` entfernt (steht in `TirWFG.Eigentum`), ebenso die Frage dazu; `beihilfeVoraussetzung` entfernt, `TirWFG.Beihilfe.persoenlich` wird verwendet und `ewr_ohne_wartefrist` darauf formuliert. |
| 3.4 Annahmen Objekt gefördert, Eigenbedarf | In den Köpfen genannt. |
| 3.5 Kärnten, Anpassung der Beträge | Docstring nennt die Kundmachung durch Verordnung. Die Rundung bleibt als genannte Lesart ohne Gegenbeispiel. |
| 4.1 bis 4.4 Docstrings, Zitatform, Befund, Fragen | Korrigiert. |
| 4.5 Gründe zu § 5 Z 15 bis 17; `antragEingebracht` | Begründungen und Docstring umformuliert. |
| 4.6 ältere Köpfe „nicht modelliert“ | In den drei Modulen `Foerderungswerber` auf die neuen bzw. vorhandenen Module verwiesen. |
| 4.7 § 19b Abs 1 | Im Kopf beim toten Verweis genannt. |
| 4.8 Nachlass nach dem Ansuchen | Entfällt mit 3.3. |
