# Review: Tiroler Mindestsicherung, Höhe, eigene Mittel, Kürzung und Ersatz (§§ 5 bis 5e, 15, 16, 16a, 18, 19, 19a, 20, 22 bis 26 MSG Tir)

Gegenstand: `AustrianLawLean/TMSG/Bemessung.lean`, `Mittel.lean`, `Kuerzung.lean`, `Ersatz.lean`,
`AustrianLawLean/Fragen/MindestsicherungTirol.lean`, Änderung in `TMSG/Anspruch.lean`. Gelesen: Gesamtfassung des Gesetzes,
frühere Fassungen der §§ 15, 16, 19, 19a, 20, 22, 23, 25, 26, die VwGH-Rechtssätze zu §§ 15, 16, 19, 20, 23, 26, die
einschlägigen Stellen aus LVwG Tirol LVwG-2026/47/2699-1 und LVwG-2026/47/3128-3. Abfragen `MSG Tir §5c` und `§20` beim
VwGH wiederholt (0 und 3 Treffer, wie angegeben). Nicht gebaut.

## Erst aus dem Text allein beantwortet

* Drei Erwachsene: nein, 70 + 70 + 45 = 185 v.H., auf 175 v.H. gekürzt. 18. Geburtstag im März: März noch minderjährig, am
  Ersten zweifelhaft. Lohn: 35 v.H. frei, gedeckelt, zwölf Monate. Ersparnisse bis zum Sechsfachen bleiben. 20 Tage Ausland:
  Ruhen ab dem 15. Tag. Vierte Kürzung: Einstellung außer § 7, Absehen möglich. Leistungen 2027: Verjährung mit Ende 2030,
  außer bei Sicherstellung, Hemmung oder Unterbrechung. Tochter: kein Ersatz nach § 23, aber § 18 Abs 2 (Einkommen im
  Haushalt) und § 24 (Übergang des Unterhaltsanspruchs) bleiben.
* Fallen: § 5a Abs 1 lit b teilt auf **alle** volljährigen Personen im Haushalt; § 19a Abs 4 kann bei schon verbrauchten
  freien Tagen viel früher als nach acht Wochen greifen; § 25 Abs 1 sagt über sichergestellte Ansprüche nichts.

Die übrigen Zahlen und Randtage (Sätze der §§ 5a, 5b, 5d, 5e, Stufen des § 19, 14/15 und 42/43 Tage, Ende 2030,
31. Dezember 2028, sechs Monate vor dem 1. März 2027, dritter Jahrestag) rechnet das Modell ebenso. Die angeführten
VwGH-Aussagen und die Beträge der beiden Erkenntnisse stimmen.

## Funde

### Klasse 1

Keine verdrehte Ungleichung und keine falsche Rundungsrichtung.

### Klasse 2

1. **`Bemessung.volljaehrig`, `Lebensform.gemeinschaft`: Teiler gegen den Wortlaut.** § 5a Abs 1 lit b teilt die Summe
   „auf alle in der Haushaltsgemeinschaft lebenden volljährigen Personen“ auf, gezählt wird sie „je bezugsberechtigter
   Person“. Das Modell teilt nur durch die Bezugsberechtigten. Gegenbeispiel: zwei Bezieher und eine volljährige Person ohne
   Berechtigung: Wortlaut 1400/3, Modell 700 je Person. Die Lesart ist nirgends genannt; der Dateikopf zitiert den Satz
   sogar. Abhilfe: zwei Eingaben (bezugsberechtigte und alle Volljährigen), bei Abweichung `none`, oder die Lesart mit
   Gegenlesart und Beispielsatz führen. VwGH Ro 2014/10/0103 (frühere Fassung, Wohnkosten) teilt auf alle
   haushaltszugehörigen Personen.
2. **`Ersatz.rueckerstattung`: weiter als Gesetz und angeführte Rechtsprechung.** Der Kopf sagt, VwGH Ro 2016/10/0041
   (Kausalität, nur zu Unrecht Bezogenes) sei in `rueckerstattung` abgebildet. Die Funktion hat keine Eingabe „zu Unrecht
   bezogen“, und nur das Feld `unwahreAngaben` verlangt Kausalität („haben die Gewährung herbeigeführt“);
   `verschwiegen` und `anzeigepflichtVerletzt` nicht. Gegenbeispiel: verspätete Anzeige ohne Einfluss auf den Betrag ergibt
   `some true`. Abhilfe: Feld `zuUnrechtBezogen`, Kausalität in alle drei Felder und in die Bedingung, ein Satz je Richtung.
3. **`Ersatz.verjaehrt`, sichergestellte Ansprüche: `some nein` aus Schweigen.** § 25 Abs 1 regelt nur die nicht
   grundbücherlich sichergestellten. Für die anderen sagt das Gesetz nichts; `verjaehrt true false 2027 ⟨2040,1,1⟩` behauptet
   „nicht verjährt“, auch für das Jahr 2100. Abhilfe: `none` oder `offen`, `verjaehrung_grenze` anpassen.
4. **Befund zu `erloschen` (`Kuerzung`, `## Befunde`): „erst nach mehr als acht Wochen“ stimmt nicht.** 56 Tage sind genau
   acht Wochen und im Modell `offen`. Und die Zahl gilt nur für den ersten Aufenthalt im Fristjahr: Sind die 14 freien Tage
   schon verbraucht (§ 19a Abs 2 Satz 2, Zusammenzählen), dauert das Ruhen bei einem weiteren Aufenthalt von 43 oder 44 Tagen
   mehr als sechs Wochen, der Anspruch erlischt nach gut sechs Wochen. Die Funktion hat dafür keine Eingabe. Abhilfe:
   schon verbrauchte Tage als Eingabe, oder Befund und Docstring auf „ein einziger Aufenthalt, freie Tage unverbraucht,
   mindestens 56 Tage“ einschränken.

### Klasse 3

5. **`frage_tochter`: „Nein“ ist zu weit.** Bewiesen ist nur § 23 Abs 3 lit a. § 24 (nicht modelliert) kennt für Kinder
   keine Ausnahme: Ein Unterhaltsanspruch gegen die Tochter kann durch Anzeige auf den Träger übergehen. § 18 Abs 2 rechnet
   das Einkommen einer unterhaltspflichtigen Angehörigen im Haushalt an, auch ohne Zahlung. Abhilfe: Antwort auf
   „Kostenersatz nach § 23“ beschränken und § 24 und § 18 Abs 2 nennen.
6. **`Mittel.bezugsmonate`: offen, obwohl entschieden.** Eine offene frühere Zeit ergibt immer `none`, auch bei
   `laufend = 10` (schon über sechs) oder wenn auch mit ihr höchstens sechs Monate zusammenkommen. Abhilfe: untere und obere
   Summe rechnen, `…W`-Sicht für „länger als sechs Monate“.
7. **`Mittel.beweglichEinsetzen`: Freibetrag je Aufruf.** Ersparnisse von genau dem Sechsfachen und daneben sonstiges
   Vermögen in gleicher Höhe (Monat 1) ergeben zweimal „nicht einsetzen“. Ob der Freibetrag einmal oder je Art gilt (§ 15
   Abs 5 lit e und Abs 6), ist als Lesart nicht genannt.
8. **`Ersatz.ersatzpflicht`: § 22 Abs 3 Satz 1 fehlt.** „Durch die Erfüllung der Ersatzpflicht darf der Erfolg der
   Mindestsicherung nicht gefährdet werden“ ist nicht Eingabe und unter „Nicht modelliert“ nur als „Höhe der Raten und der
   Nachlass“ erfasst; § 22 kennt keinen Nachlass im Sinn einer Nachsicht, Abs 4 betrifft die Verlassenschaft.
9. **`Bemessung.verhaeltnis_summe`:** Der Satz verwendet `wohnanteilVerhaeltnis` nicht; er ist nur das Distributivgesetz.
   Der Docstring behauptet etwas über die Anteile der Lesart (gilt nur, wenn der Aufwand die Summe unterschreitet).
10. **Befunde „ab drei“ und „ab sechs“:** `deckelung_ab_drei` zeigt nur zwei und drei, `mindestbelassung_ab_sechs` nur fünf
    und sechs Personen. Für „ab“ fehlt der Allsatz (`∀ n, 3 ≤ n → …`, `∀ n, 6 ≤ n → …`).
11. **`## Spannungen`, „Art: Gerichte“ (`Bemessung`, `Mittel`):** Die Art heißt, Gerichte entschieden verschieden. Belegt ist
    je nur eine Auffassung gegen den Wortlaut. Besser „Einschränkung“ oder „Ergänzung“.

### Klasse 4

12. `wohnanteil_gleiche_hoechstansprueche`: 860,92 ist die Bemessungsgrundlage aus 3128-3, nicht der Höchstanspruch
    (höchstens 70 v.H. davon). Die Zahl im Beispiel ersetzen.
13. `pauschale`: Liegt `hoechst` unter 15 v.H., gibt sie mehr als den Höchstanspruch; „insoweit“ in Abs 6 Satz 3 ist nur als
    ganz oder gar nicht abgebildet. Der Kopf („ohne Rundung“) passt nicht zu den Divisionen durch 1000 und, in `gekuerzt`,
    durch 100.
14. `Helfer` wird von keiner Funktion gelesen.
15. `meldepflichtig`: Fundstelle ist § 19a Abs 2 Satz 3, nicht „Abs 1 Satz 2“.
16. `aufnahmeOffen`: Nach drei Jahren ab dem ersten Abzug bleibt der Freibetrag bei jedem Stand offen, auch nach einer zweiten
    vollen Runde; als Lesart nennen.
17. Rechtsprechung zu § 20: VwGH Ra 2021/10/0170 (Rückerstattung je Bezieher gesondert) ist einer der drei Treffer und fehlt.
18. Die ungelesenen Übergangsbestimmungen der Novelle LGBl. Nr. 38/2026 stehen nur in `Bemessung`, betreffen aber auch
    §§ 15, 18, 19, 19a und 20.
19. `frage_auslandsaufenthalt`: „heuer“ ist nicht die Jahresfrist des § 19a Abs 1 (Beginn mit der Gewährung).

## Außerhalb der Semantik

`site/module.md` (und damit die erzeugten Dateien) ist für die neuen Module noch nicht erzeugt;
`python3 tools/module_erzeugen.py --pruefen` meldet fehlende Zeilen. Der Stand ist noch nicht ergänzt.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | `Lebensform.gemeinschaft` führt die nicht bezugsberechtigten Volljährigen; geteilt wird durch alle (Lesart genannt). |
| 2 | `Bezug` hat `herbeigefuehrt` und `zuUnrecht`; `rueckerstattung` folgt Ro 2016/10/0041. |
| 3 | `verjaehrt` gibt für grundbücherlich sichergestellte Ansprüche `some offen`. |
| 4 | `erloschen` berücksichtigt verbrauchte freie Tage; Befund und `erloeschen_grenze` neu. |
| 5 | Antwort auf die Frage zur Tochter nennt §§ 18 Abs 2 und 24 und VwGH 2011/10/0201. |
| 6 | `bezugsmonate` gibt Unter- und Obergrenze, `ueberSechsMonate` entscheidet, soweit es feststeht. |
| 7 | Lesart (je Person) im Docstring von `sparFreibetrag`. |
| 8 | § 22 Abs 3 Satz 1 im Docstring von `ersatzpflicht` und unter „Nicht modelliert“. |
| 9 | `verhaeltnis_summe` ist über `wohnanteilVerhaeltnis` formuliert. |
| 10 | `deckelung_ab_drei` und `mindestbelassung_ab_sechs` sind Äquivalenzen für alle Personenzahlen. |
| 11 | Beide Spannungen stehen als „Ergänzung“. |
| 12 | Beispielzahl ersetzt (70 v.H. der Bemessungsgrundlage). |
| 13 | Lesart und Abrundung genannt. |
| 14 | Ungenutzter Typ entfernt. |
| 15 | Fundstelle berichtigt. |
| 16 | Lesart zur zweiten Runde genannt. |
| 17 | VwGH Ra 2021/10/0170 ergänzt. |
| 18 | In allen vier Modulen genannt; Übergang für laufende Bezüge nach LVwG-2026/21/2215-10 im Geltungsbeginn. |
| 19 | Frage neu gefasst (Jahr seit der Gewährung). |
| Außerhalb | Stand und Modultabelle mit der Integration. |
