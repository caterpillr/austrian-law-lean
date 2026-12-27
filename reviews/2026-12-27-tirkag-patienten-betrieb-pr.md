# Review: Tir KAG, Aufnahme, Gebühren, Betrieb, vor dem PR (`TirKAG/{Patient,Gebuehren,Betrieb}.lean`, `Fragen/KrankenanstaltenTirol.lean`)

Unabhängige Gegenprüfung: eigene Antworten und Grenztage aus dem Gesetzestext, danach Vergleich mit dem Modell. Gebaut wurde nicht.
Keine Rechtsauskunft.

**Ergebnis:** Die nachgerechneten Grenztage (§ 15 Abs 1 lit d, § 5 Abs 4, § 38 Abs 5, § 43 Abs 2 bis 4, § 59 lit f, § 64 Fassungswechsel), die
Beträge (§ 6a, § 41 Abs 6 und 7) und die Fassungsvergleiche zu §§ 15, 35, 41 und 64 stimmen. Ein Ergebnis ist falsch (Punkt 1: Günstigkeitsprinzip
bei der entfallenen Übertretung).

## Falsches Ergebnis (Klasse 1)

1. **`Betrieb.hoechststrafe` / `istAbs2`, `strafe_faelle_tir`:** `hoechststrafe ⟨2025, 5, 9⟩ .anstaltsordnungGrob false = some 3630`. Die Funktion
   stellt nur auf die Tatzeit ab. § 1 Abs 2 VStG (`NOR40147705`): „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei
   denn, dass das zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre.“
   Die Übertretung ist seit 10. Mai 2025 entfallen; eine Übergangsregel dazu steht weder in § 64 noch im Kopf (§ 0) des Gesetzes. Wer heute über
   eine Tat vom 9. Mai 2025 entscheidet, darf sie nicht mehr bestrafen. Abhilfe: Entscheidungstag als zweite Eingabe (`none`, wenn er ab dem
   10. Mai 2025 liegt), Satz und Befund nachziehen; im Kopf § 1 Abs 2 VStG nennen.

## Irreführend oder zu weit (Klasse 2)

2. **`Gebuehren.anstaltsgebuehrTage`:** § 41 Abs 1 lit a schuldet die Anstaltsgebühr nur „für die in der Sonderklasse aufgenommenen
   Patienten“. Die Funktion hat dafür weder Eingabe noch Annahme und gibt für einen Patienten der allgemeinen Klasse `some 4`. Abhilfe: Eingabe
   `sonderklasse` (sonst `none` oder 0) oder die Annahme im Docstring und im Funktionsnamen.
3. **`Betrieb.hoechststrafe`:** `none` heißt sowohl „kein Tatbestand“ (Anstaltsordnung seit 10. Mai 2025) als auch „nicht modelliert“ (Tatzeit vor
   2020). Der Satz `anstaltsordnung_seit_2025_kein_tatbestand` liest `none` als straflos. Abhilfe: eigener Ergebnistyp
   (`hoechstens n`, `keinTatbestand`, `offen`).
4. **`Fragen.frage_hausordnung`:** „Wer Anstaltspflege braucht, nicht überstellt wird und nicht unheilbar ist, ist nach § 35 nicht zu entlassen.“
   Das liest sich als Verbot. § 35 Abs 1 und 3 sagen nur, wann zu entlassen ist, und Abs 2 lässt die vorzeitige Entlassung auf Wunsch zu, auch bei
   Anstaltsbedürftigen. Abhilfe: „§ 35 nennt für diesen Fall keine Pflicht zur Entlassung (auf eigenen Wunsch ist sie nach Abs 2 möglich).“
5. **`Fragen.frage_roentgen`:** Die Frage nennt nur „2016“, die Antwort und der Satz rechnen mit dem 15. März 2016. Wurde später im Jahr geröntgt,
   läuft die Mindestfrist am 16. März 2026 noch, und die Antwort ist dann „Nein“. Abhilfe: den 15. März 2016 in die Frage schreiben.

## Kleinere Punkte (Klasse 3)

6. **`Fragen.KrankenanstaltenTirol`, Ortsangabe:** `frage_tochter_unterschreibt` nennt weder in der Frage noch in der Antwort Tirol oder das
   Gesetz (auch § 30 Tir KAG fehlt). Die Fragen zu Hausordnung, Röntgenbildern, Einspruch, Verzugszinsen und Begleitgebühr nennen Tirol nicht; das
   Kürzel „Tir KAG“ in der Antwort versteht nicht jeder. In anderen Ländern gilt teils anderes. Abhilfe: „in Tirol“ in die Frage.
7. **`Fragen.frage_tochter_unterschreibt`:** Die Antwort verschweigt, dass nach § 43 Abs 1 die LKF-Gebühren und Sondergebühren grundsätzlich vom
   Patienten zu entrichten sind, soweit kein Dritter leistet; „nicht gebunden“ betrifft nur die Erklärung. Ein Halbsatz genügt.
8. **`Fragen.frage_einspruch`:** „Am 17. März wäre er verspätet.“ Ob bei einem abgeschickten Einspruch der Postlauf zählt, ist wie die
   Verschiebung nach dem AVG offen (§ 43 Abs 4 nennt nur die Anstalt als Stelle). Abhilfe: „Wird er erst am 17. März abgegeben oder abgeschickt“.
9. **`Gebuehren.verpflichtetAusErklaerung`:** `.ja` setzt voraus, dass die Person vorher über Gebühren und Honorarberechtigung informiert wurde
   (§ 30 Satz 3) und handlungsfähig ist. Beides ist weder Eingabe noch Annahme; § 30 nennt keine Folge. Abhilfe: Annahme im Docstring.
10. **`Betrieb`, § 28 Abs 1:** `@nicht-modelliert` mit „ohne Zahl und Ausnahme“ trägt nicht: Abs 1 ist ein klares Verbot der Unterbrechung für
    öffentliche Anstalten. `genehmigungNoetig … .unterbrechung false = .offen` lässt es unerwähnt. Abhilfe: im Docstring auf Abs 1 hinweisen oder
    modellieren.
11. **Sätze, die nur eine Definition entfalten, als Befund:** `jahresgrenze_bei_mindestsumme` (10 Millionen stehen als Zahl in der Definition) und
    `anstaltsordnung_seit_2025_kein_tatbestand` stehen unter `## Befunde` und in der Modultabelle; `anstaltsbeduerftig_kein_grund_in_p35` ist ein
    Einzelwert. Im Docstring als ausgewiesen kennzeichnen. Identitätsfunktionen ohne eigenen Gehalt: `anderesEntgeltVerlangbar`,
    `sperreAufzuheben`, `angehoerigeVerstaendigen`.
12. **`site/befunde.md`, „Tiroler Spitäler“:** „Ärztepool“ ist zu eng, poolberechtigt ist auch das mitwirkende akademische nichtärztliche Personal
    (§ 41 Abs 7).
13. **`Gebuehren.poolGenuegt`** nimmt einen Pool an, der größer ist als die Honorare nach Abzug des Hausanteils (`some true`).
14. **`Gebuehren.aufnahmeBeschraenkt`, Docstring:** „Ob eine Person … aufzunehmen ist … `ja`: nur dann aufzunehmen“ liest sich umgekehrt. Gemeint:
    `ja` = die Beschränkung des Abs 1 greift, die Person ist nur bei Unabweisbarkeit aufzunehmen.
15. **`Gebuehren.anstaltsgebuehrTage`, Docstring:** Der Satz zu `none` ist verrutscht („Entlassung vor Aufnahme / vor dem 1. Jänner 2020“).
16. **`Betrieb.anzeigeRechtzeitig`** hat keine Anstaltsart und gibt auch für öffentliche Anstalten `ja`/`nein`, obwohl § 59 lit f nur private nennt.
17. **`Patient.beginnAusserhalb`** rechnet die sechs Wochen auch im Frühjahr 2020 ohne Vorbehalt, `einspruchRechtzeitig` lässt dort wegen
    COVID-19 offen. Ob die Untersagungsfrist betroffen war, wurde nicht geprüft; als Annahme nennen oder ebenso `offen`.
18. **Übersichtsseiten:** Einspruchsfrist, Aufbewahrung und Begleitgebühr stehen nicht auf `site/fristen.md` bzw. `site/betraege.md`; der
    Paketbericht sollte sagen, warum (AGENTS 3c).
19. **`Patient.beginnAusserhalb`, `@key p59/lite`:** Die Funktion bildet nur § 38 Abs 5 ab, ohne Anstaltsart, nicht die Befugnis privater Anstalten
    nach § 59 lit e. Schlüssel entfernen oder durch `@nicht-modelliert` mit Grund ersetzen.

## Rechtsprechung und Prüfblatt

- Wiederholt: Volltextsuche VwGH „Tiroler Krankenanstaltengesetz Sondergebühren Sonderklasse“: 1 Treffer, Ra 2018/11/0021. Die Wiedergabe
  (wirksame Vertretungsmacht, Rückgriff auf das ABGB) trifft zu.
- Als wirkungslos eingestuft und nachgelesen: § 29 (Führung und Ausstattung der Sonderklasse), § 63 (Bestandsschutz): zutreffend. § 10: Abs 1 lit h
  und i betreffen Entlassungsbedingungen und Verhalten; das steht als Befund in `Patient.lean`.
- § 61b Abs 1 lit i verweist auf „§ 64 Abs. 2 lit. f“ (nachgelesen, `LTI40043634`); § 14 steht seit 10. Mai 2025 in lit e. Der Kopf von `Betrieb.lean`
  nennt das; Fehlerseite und Issue (AGENTS 8a) stehen aus.
- §§ 55, 59, 61b und 64c: Vorbehalte sind genannt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1, 3 | Behoben: `hoechststrafe` nimmt Tatzeit und Entscheidungstag (§ 1 Abs 2 VStG) und gibt einen eigenen Typ `Strafe` zurück (Höchstbetrag, kein Tatbestand, nicht modelliert). |
| 2 | Behoben: `anstaltsgebuehrTage` hat die Eingabe `sonderklasse` (§ 41 Abs 1 lit a). |
| 4 bis 8 | Behoben in den Fragen. |
| 9, 10, 14, 15 | Behoben in den Docstrings. |
| 11 | Teilweise: die Modultabelle nennt jetzt `strafe_faelle_tir` und `untersagung_grenze`, der Satz zur Anstaltsordnung ist als ausgewiesen gekennzeichnet. Die genannten Funktionen haben Datums- oder Anstaltsartschranken und bleiben. |
| 12, 13 | Behoben (`site/befunde.md`, `poolGenuegt`). |
| 16 | Behoben: `anzeigeRechtzeitig` nimmt die Anstaltsart. |
| 17 | Behoben: bei Einlangen vor dem 1. Mai 2020 `offen`. |
| 18 | Keine Zeile auf den Übersichtsseiten: es sind Fristen und Beträge eines einzelnen Landes rund um Spitalsrechnungen; als Ergänzung offen. |
| 19 | Behoben: der Schlüssel `p59/lite` ist entfernt. |

## Nachtrag: Schlussprüfung (27. 12. 2026)

Alle Definitionen und Aussagen beider Pakete wurden nach der Erledigung noch einmal gegen den Wortlaut gelesen.

| Fund | Was geschah |
|---|---|
| `Betrieb.anzeigeRechtzeitig` gab für gemeinnützige private Anstalten `offen`; § 59 lit f gilt für alle privaten | Behoben, mit zwei Fällen in `anzeige_privat_grenze`. |
| `Patient.beginnAusserhalb` setzt den Ausnahmefall nach § 38 Abs 5 Satz 1 still voraus | Als Annahme im Docstring genannt. |
| `TirJagdG.Verbote.nachtjagdVerboten`: `ausnahme` nannte den Auftrag nach § 52 nicht | Im Docstring ergänzt. |
