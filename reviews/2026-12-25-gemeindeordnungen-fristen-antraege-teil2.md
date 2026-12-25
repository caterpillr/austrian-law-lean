# Review: Gemeindeordnungen, Fristen und Anträge, Teil 2 (Burgenland, Kärnten, Salzburg)

Unabhängige Gegenprüfung. Keine Rechtsauskunft.

## Umfang und Vorgehen

* Geprüft: `AustrianLawLean/BgldGO/Sitzung.lean`, `KtnAGO/Sitzung.lean`, `SbgGO/Sitzung.lean`, die geänderten Zeilen unter
  „Nicht modelliert“ der sieben `<Land>GO/Gemeinderat.lean` und in `Fragen/GemeindeSitzung.lean` die Fragen zu den drei Ländern.
* Zuerst wurden nur die Gesetzestexte, die Fragen und die Signaturen gelesen und eigene Antworten und Grenztage notiert, danach
  die Modelle. Verglichen wurde mit den geltenden und, wo vorhanden, früheren Fassungen (Bgld § 36, K-AGO §§ 35, 40, 45,
  Sbg § 30).
* Noch einmal gegen den Wortlaut gelesen: Bgld § 36 Abs 2 und 3, K-AGO § 45 Abs 4, Sbg § 30 Abs 5 und 5a.
* Rechtsprechung: Die Abfrage „GdO Bgld 2003 §36“ (VwGH) wurde wiederholt. Sie liefert 4 Rechtssätze; das Zitat zu
  Ra 2016/16/0042 (L03) und die Wiedergabe von L04 stimmen.
* Die Gegenbeispiele unten wurden mit `#eval` nachgerechnet.
* Die Antworten der sechs Fragen zu den drei Ländern stimmen mit den eigenen Antworten überein.

Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlende Bedingung,
4 kleinere Unschärfe. Ein Fund der Klasse 1 liegt nicht vor.

## Klasse 2

1. **`SbgGO.Sitzung.aufhebbar` übergeht den Stichentscheid des Vorsitzes (§ 35 Abs 1 Sbg GdO).** Die Funktion prüft mit
   `einfacheMehrheit`, ob der Beschluss ohne die befangenen Stimmen zustande gekommen wäre. In Salzburg gilt bei
   Stimmengleichheit aber die Meinung, für die der Vorsitz gestimmt hat; das eigene Modul `SbgGO.Gemeinderat.beschluss` rechnet
   das auch so.
   Gegenbeispiel: 17 anwesend, 9 dafür (mit dem Vorsitz), eine befangene Ja-Stimme. Ohne sie stehen 8 gegen 8 mit dem Vorsitz
   dafür: `SbgGO.Gemeinderat.beschluss 7 16 true = .angenommen`, `aufhebbar 17 9 1 1 … = some .ja`.
   Genau dieser Fall steht als erstes Beispiel im Modul, mit der Begründung „ohne sie 8 von 16, nicht mehr als die Hälfte“.
   Vorschlag: Stimme des Vorsitzes als Eingabe; bei Gleichstand ohne Angabe `offen`.

2. **`BgldGO.Sitzung.fristGewahrt` lässt § 36 Abs 3 weg, obwohl Abs 2 Satz 2 ihn anordnet.** Der Satz endet mit
   „wobei die Bestimmungen des Abs. 3 einzuhalten sind“: Die Einberufung muss spätestens am achten Tag vor der Sitzung zukommen.
   `fristGewahrt ⟨2027,3,1⟩ ⟨2027,3,16⟩ ⟨2027,3,17⟩ = some .ja`, also Einberufung einen Tag vor der Sitzung.
   Der Schlüsselsatz `neue_frist_weiter` führt eine Einberufung am 10. März für eine Sitzung am 17. März als gewahrt vor. Das sind
   sieben Tage und damit ein Verstoß gegen Abs 3 (soweit nicht durch Erscheinen geheilt). Die Gegenhälfte für 2025 (12. und
   19. März) hat denselben Mangel.
   Auch der erste Befund stimmt nicht: „darf die Einberufung beliebig spät innerhalb der 16 Tage liegen“ widerspricht dem Satz
   danach (bei einer Sitzung am 16. Tag höchstens der achte Tag). Weiter geworden ist nur der Abstand zwischen Einberufung und
   Sitzung: Die Sitzung darf mehr als acht Tage nach der Einberufung liegen.
   Vorschlag: den Vorlauf in `fristGewahrt` mitprüfen (oder die Funktion und den Befund ausdrücklich auf die 16 Tage
   beschränken) und das Beispiel auf Tage umstellen, die Abs 3 einhalten.

3. **`BgldGO/Sitzung.lean`, Lesarten: „Stimmenthaltung gibt es nach § 42 nicht“.** § 42 Abs 1 sagt „Stimmenthaltung gilt als
   Ablehnung“ (so zitiert in `BgldGO/Gemeinderat.lean`). Die Enthaltung gibt es also, sie zählt gegen den Antrag.

4. **`BgldGO/Sitzung.lean`, Nicht modelliert: „die Aufzählung der unabsetzbaren Fälle wird als Tatsache geführt“.** Das Modul
   hat keine Funktion und kein Feld zum Absetzen (§ 38 Abs 1). Die Stelle ist gar nicht modelliert.

5. **`BgldGO.Sitzung.aufzunehmen` verlangt von der Gemeinderatspartei Schriftform für das Verlangen selbst.** § 38 Abs 4 Satz 2
   nennt „mit schriftlicher Zustimmung aller ihrer Mitglieder“; „schriftlich verlangt“ steht nur in Satz 1 (Viertel,
   Ortsvorsteher). `aufzunehmen (.partei true 0) false true … = some .nein`. Der Text ordnet das nicht an; höchstens `offen`.

## Klasse 3

6. **`SbgGO.Sitzung.aufzunehmen` sagt „nein“, wo eine Fraktion ein Recht auf Ergänzung hat.** § 30 Abs 5 Satz 3: Jede Fraktion
   kann in ihrer Stellungnahme die Ergänzung der Tagesordnung verlangen, und einer rechtzeitigen Stellungnahme ist zu
   entsprechen, unabhängig von der Mitgliederzahl. `aufzunehmen true 6 25 … = some .nein`. Unter „Nicht modelliert“ steht zu
   Abs 5 nur „Festsetzung der Tagesordnung, Fragestunde“. Das Recht der Fraktion gehört genannt und im Doc-Kommentar der Hinweis,
   dass `nein` nur den Weg nach Abs 5a betrifft.

7. **Geltungsbeginn zu § 30: Abs 5a ist nicht gleich dem früheren Abs 5.** Die geltende Fassung sagt „einen (einzelnen) … Gegenstand“,
   die frühere „einen … Gegenstand“. Das neue Wort fehlt im Kopf und im Modell (keine Eingabe, wie viele Gegenstände verlangt
   werden). Der Kopf nennt nur die Absätze 1, 7 und 8 als unverändert; der Unterschied in Abs 5a gehört dazu gesagt.

8. **`SbgGO.Sitzung.aufhebbar` antwortet `ja` auf unmögliche oder nicht beschlossene Eingaben.**
   `aufhebbar 10 9 5 0 …` (9 Ja-Stimmen, davon keine befangen, bei nur 5 nicht befangenen Anwesenden) ergibt `some .ja`.
   `aufhebbar 17 5 1 0 …` (5 von 17 dafür, also gar kein Beschluss) ergibt ebenfalls `some .ja`, ohne dass eine befangene Stimme
   dafür abgegeben wurde. Die Guards prüfen `ja - befangeneJa ≤ anwesend - befangeneAnwesend` nicht und nicht, ob der Beschluss
   mit allen Stimmen zustande kam.

9. **`SbgGO.Sitzung.aufhebbar`: Die Beschlussfähigkeit bleibt außer Betracht, ohne dass das gesagt ist.** Ob ein Beschluss auch
   dann „ohne die Stimmen der befangenen Mitglieder nicht zustande gekommen wäre“, wenn ohne sie die Hälfte nach § 31 Abs 1
   fehlt, ist eine Lesart. Das Modell entscheidet sie still (13 von 25 anwesend, 9 dafür, eine befangene Ja-Stimme: `nein`).
   Als Lesart nennen oder dort `offen`.

10. **`SbgGO.Sitzung.befangen`: das Gruppeninteresse hebt auch die Vertretung einer Partei auf.** § 32 Abs 3 betrifft ein
    Mitglied, das „lediglich“ als Angehöriger einer Gruppe beteiligt ist. Im Modell steht Abs 3 vor allen Ziffern:
    `befangen ⟨false, .nein, true, .nein, .ja⟩ … = some .nein`, obwohl das Mitglied Bevollmächtigter einer Partei ist (Z 2).
    Wer bevollmächtigt ist, ist nicht „lediglich“ als Gruppenangehöriger betroffen.

11. **Bgld, frühere Fassung des § 36 Abs 2: eine Lesart ist fest verdrahtet.** „Innerhalb von weiteren acht Tagen“ kann ab der
    tatsächlichen Einberufung zählen (so das Modell) oder ab dem Ende der ersten acht Tage (dann zusammen 16).
    `fristGewahrt ⟨2025,3,3⟩ ⟨2025,3,5⟩ ⟨2025,3,14⟩ = some .nein`, nach der zweiten Lesart rechtzeitig. Unter „Lesarten“ steht
    nur „Tage nach dem Einlangen“. Nennen oder dazwischen `offen`.

12. **`BgldGO.Sitzung.zusendungRechtzeitig` ohne die Ausnahme des § 45 Abs 8.** Für die gesonderte Verhandlungsschrift über
    nicht öffentlich behandelte Angelegenheiten ist „Abs. 4 letzter Satz“ nicht anzuwenden: Es gibt keine Zusendung an die
    Parteien. Die Funktion kennt den Fall nicht und meldet dort `nein`; „Nicht modelliert“ nennt Abs 8 nicht als Ausnahme zu
    Abs 4.

13. **`SbgGO.Sitzung.sitzungRechtzeitig` lässt „unverzüglich“ weg.** § 30 Abs 1 verlangt die unverzügliche Einberufung und als
    Höchstgrenze einen Sitzungstag in den nächsten zwei Wochen. Modelliert ist nur die Höchstgrenze; „unverzüglich“ steht weder
    im Doc-Kommentar noch unter „Nicht modelliert“ (auch nicht in der geänderten Zeile in `SbgGO/Gemeinderat.lean`: „Die Frist
    nach dem Verlangen rechnet `SbgGO/Sitzung.lean`“).

## Klasse 4

14. **`KtnAGO`, Niederschrift, Beispiel: „bis 16. Mai offen“.** Der 16. Mai 2027 ist Pfingstsonntag, der 17. Mai
    Pfingstmontag; mit der Verschiebung ist auch der 18. Mai noch `offen` (`niederschriftRechtzeitig ⟨2027,3,16⟩ ⟨2027,5,18⟩
    (some ⟨2027,4,20⟩) = some .offen`). Außerdem fehlt unter „Nicht modelliert“ die Sollfrist von zwei Wochen („nach
    Möglichkeit“) in § 45 Abs 4.

15. **`KtnAGO/Gemeinderat.lean`, Doc-Kommentar von `viertelErreicht`** sagt weiter, das Verlangen durch ein Mitglied des
    Gemeindevorstandes „ist nicht modelliert“. Es steht jetzt in `KtnAGO.Sitzung.verlangenGueltig`.

16. **`KtnAGO.Sitzung.beispielEx`, Doc-Kommentar:** „befangen ist, wer als Lebensgefährtin beteiligt ist“. Befangen ist das
    Mitglied, dessen (auch frühere) Lebensgefährtin beteiligt ist. Unter „Nicht modelliert“ zu § 40 Abs 5 steht nur „Auskunft“,
    nicht die Pflicht, den Saal zu verlassen.

17. **`KtnAGO.Sitzung.tagesordnungAendern`:** Der Name umfasst auch das Absetzen, § 35 Abs 5 betrifft nur Aufnahme und
    Umstellung. Ein genauerer Name oder ein Hinweis im Doc-Kommentar (§ 41 Abs 5 Z 2) genügt.

18. **`TirGO/Gemeinderat.lean`, geänderte Zeile „§ 35 (Tagesordnung, Dringlichkeit) steht in `TirGO/Sitzung.lean`“** ist zu weit:
    Dort stehen § 35 Abs 2 und 3. Abs 1 (genaue Bezeichnung) und Abs 4 (Schlusspunkt) sind nicht modelliert und auch dort nicht
    unter „Nicht modelliert“ genannt.

19. **`SbgGO.Sitzung.aenderungOhneDringlichkeit`:** § 30 Abs 8 Satz 2 (schriftliche Zusammenfassung bei zusätzlichen Punkten,
    spätestens mit dem Antrag) fehlt als Eingabe und unter „Nicht modelliert“.

20. **`SbgGO.Sitzung.neueSitzungMitErsatz`** ist eine Identität auf der Eingabe (AGENTS.md: „eine Identität [ist] kein
    Modell“); `some false` liest sich zudem als „keine neue Sitzung“, obwohl § 32 Abs 4 nur den Fall der Befangenheit regelt.

21. **Handlung vor dem Ereignis gilt als rechtzeitig.** Zum Beispiel `BgldGO.Sitzung.fristGewahrt ⟨2027,3,1⟩ ⟨2027,2,1⟩
    ⟨2027,2,2⟩ = some .ja` (Einberufung und Sitzung vor dem Verlangen) und `niederschriftRechtzeitig` mit Übermittlung vor der
    Sitzung. Für die Sitzungsfristen nach einem Verlangen sollte das `offen` oder `nein` sein.

22. **`BgldGO.Sitzung.behandelbar`** setzt die Beschlussfähigkeit voraus, ohne sie zu nennen (2 von 2 bei beliebig großem
    Gemeinderat: `ja`). Als Annahme nennen.

23. **`KtnAGO/Sitzung.lean` und `SbgGO/Sitzung.lean` haben keinen Abschnitt `## Rechtsprechung`** (AGENTS.md, Abschnitt 2,
    Mindestumfang), auch nicht mit dem Ergebnis der Abfrage ohne Treffer.

24. **`frage_sbg_deckungsvorschlag`** spricht von einem Antrag einer Fraktion; § 30 Abs 7 gibt das Recht den „Mitgliedern der
    Gemeindevertretung“. An der Antwort ändert das nichts.

## Erledigung

| Fund | Getan |
|---|---|
| 1, 8 | `SbgGO.Sitzung.aufhebbar` rechnet mit `SbgGO.Gemeinderat.beschluss` (Stichentscheid), verlangt einen angenommenen Beschluss, unmögliche Zahlen `offen`; Beispiele neu. |
| 2, 11 | `BgldGO.Sitzung.fristGewahrt` verlangt den Vorlauf des § 36 Abs 3 (mit Heilung durch Erscheinen); Satz und Befund neu; Lesart zur alten Frist genannt. |
| 3, 4, 22 | Lesarten und „Nicht modelliert“ in `BgldGO/Sitzung.lean` berichtigt. |
| 5 | `aufzunehmen` verlangt von der Partei keine Schriftform des Verlangens. |
| 6, 24 | `SbgGO.Sitzung.aufzunehmen` kennt das Ergänzungsrecht der Fraktion (§ 30 Abs 5 Satz 3); Fragen angepasst. |
| 7, 9, 13, 19 | Als offene Lesart bzw. unter „Nicht modelliert“ genannt. |
| 10 | Gruppenausnahme hebt die Bevollmächtigung nicht auf (auch in den übrigen Ländern). |
| 12 | `zusendungRechtzeitig` gibt für nicht öffentliche Verhandlungsschriften `none`. |
| 14 bis 18 | Kommentare berichtigt. |
| 20 | `neueSitzungMitErsatz` gestrichen. |
| 21 | `binnenTagen` und `binnenMonaten` geben für eine Handlung vor dem Ereignis `offen`. |
| 23 | Abschnitt `## Rechtsprechung` in beiden Modulen. |
