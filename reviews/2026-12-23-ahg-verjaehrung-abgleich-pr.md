# Review vor dem PR: § 6 AHG, Verjährung

23. Dezember 2026. Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Geprüft wurden
`AustrianLawLean/AHG/Haftung.lean`, `AustrianLawLean/Fragen/Amtshaftung.lean`,
`AustrianLawLean/Faelle/Betriebsuntersagung.lean` und `CORRECTIONS.md` gegen §§ 6 und 8 AHG (`NOR40153328`,
`NOR40270761`), die 54 Rechtssätze zu `AHG §6`, RS0017550 und die Entscheidungstexte 1 Ob 53/07m, 1 Ob 373/98d,
1 Ob 8/02m, 1 Ob 41/99g, 1 Ob 107/15i, 1 Ob 87/23k, 1 Ob 50/13d und OLG Wien 14 R 155/02w. Kein Lake-Bau, die
Rechnungen sind von Hand nachvollzogen.

Nicht selbst gelesen: 1 Ob 55/04a. Die Volltextsuche lieferte nur Entscheidungen, die sie zitieren. Das wörtliche Zitat
»nicht in Zweifel zieht« ist in diesem Review daher nicht bestätigt. Die Wiedergabe bei 1 Ob 53/07m (die Hemmung dauerte
dort über das Jahr hinaus) stimmt.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zu Rechtstext oder Rechtsprechung)

### 2.1 Die Unterbrechung der Fristen 2020 (§ 2 1. COVID-19-JuBG) fehlt

* **Beleg:** 1 Ob 87/23k (13. 7. 2023) wendet § 2 1. COVID-19-JuBG auf die Verjährung nach § 6 Abs 1 AHG an: Die Zeit
  vom 22. März bis 30. April 2020 (40 Tage) zählt nicht; die Frist sei »durch § 6 Abs 1 Satz 3 AHG sowie § 2
  1. COVID-19-JuBG für die Dauer von insgesamt 48 Tagen gehemmt« worden.
* **Modell:** `endeUnter`, `klagefrist` kennen diese Zeit nicht; `## Nicht modelliert` nennt sie nicht.
* **Falsche feste Ergebnisse:**
  * `frage_spaete_kenntnis` (`Fragen/Amtshaftung.lean`), `beispiel_zehnjahresschranke` und das `example` dazu:
    Entstehung 1. 3. 2017. Mit den 40 Tagen endet die Zehnjahresfrist am 10. April 2027 (Samstag), also am
    12. April 2027, nicht am 1. März 2027. Die Antwort an den Nutzer („verjährt am 2. März 2027“) ist falsch.
  * `aufforderung_nach_ablauf_hemmt_nicht`: Kenntnis 1. 1. 2020. Die drei Jahre enden dann erst am 10. Februar 2023.
    Die Aufforderung vom 1. Februar 2023 liegt **vor** dem Ablauf und hemmt; die Klage am 15. März 2023 ist nicht
    verjährt. Der Satz beweist `.ja`.
* **Vorschlag:** Die Beispiele und die Frage auf Daten legen, deren Fristen nach dem 30. April 2020 beginnen (etwa
  Entstehung 1. 6. 2021, Kenntnis 1. 6. 2030; Kenntnis 1. 1. 2021, Ende 2. 1. 2024, dabei Wochentage neu rechnen), und
  unter `## Nicht modelliert` und im Docstring von `klagefrist` § 2 1. COVID-19-JuBG mit 1 Ob 87/23k nennen. Alternativ
  die 40 Tage modellieren. Den Gesetzestext selbst hat dieses Review nicht abgerufen (Titelsuche ohne Treffer).

### 2.2 Kopf zu 1 Ob 8/02m: Der Grenztag ist nicht offen

* **Behauptung** (`## Rechtsprechung`): »Offen bleibt der Grenztag: dass die Aufforderung am letzten Tag der Frist noch
  hemmt, folgt aus der Entscheidung nur im Umkehrschluss (Annahme des Modells).«
* **Rechtsprechung:** 1 Ob 41/99g (27. 4. 1999,
  `ECLI:AT:OGH0002:1999:0010OB00041.99G.0427.000`): Die Aufforderung sei »am letzten Tag der Verjährungsfrist
  zugegangen und hätte - in diesem speziellen Fall - gemäß § 6 Abs 1 AHG den Ablauf der Verjährung bis zum Zugang des
  Ablehnungsschreibens am 28. März 1998 gehemmt«; weil das ein Samstag war, habe die Frist erst am Montag, dem 30. März
  1998, ablaufen können.
* **Vorschlag:** Den Satz durch diese Entscheidung ersetzen und bei Annahme (5) nennen. Sie belegt zugleich, dass bei
  der Verjährung nach dem AHG auch der Samstag rückt (Fristenübereinkommen, „auch materiellrechtliche Fristen“); das
  gehört in Annahme (1), die `Regel.abgb903` derzeit ohne diesen Hinweis anbietet.

## Klasse 3 (offen, wo die Rechtsprechung mehr sagt)

### 3.1 `beispiel_vor_kenntnis_offen`, `endeUnter` (`voll = true`): Tage vor Beginn der Frist

* **Rechtsprechung:** 1 Ob 107/15i und 1 Ob 87/23k zu § 6 Abs 1 Satz 3: »Eine Fortlaufhemmung hindert Beginn oder
  Weiterlauf der Frist. Nach Wegfall des Hemmungsgrundes muss die ganze Frist bzw der verbliebene Anteil ablaufen.«
* **Folge:** Bei einer Aufforderung am 1. 1. 2026 und Kenntnis am 10. 1. 2026 beginnt die Frist erst nach dem Ende der
  Hemmung (1. 4. 2026) und läuft drei Jahre, also bis 1. 4. 2029, verschoben 3. 4. 2029. Das ist das Ergebnis von
  `voll = false`. Die obere Lesart (alle 90 Tage zusätzlich zu drei Jahren ab Kenntnis, 10. 4. 2029) zählt Tage, an
  denen keine Frist lief, ein zweites Mal. Das `.offen` am 4. und 10. April 2029 müsste `.ja` sein.
* **Einschränkung:** Keine der beiden Entscheidungen betraf eine Aufforderung vor Beginn der Frist.
* **Vorschlag:** Auch in der großzügigen Lesart `hemmungTageAb` verwenden (bei `fristLaufend`), Beispiel und Befund
  „Zwei offene Lesarten“ anpassen. Wer die Frage offen lassen will, muss diese beiden Entscheidungen als Gegengrund
  nennen.

## Klasse 4 (Unschärfen)

1. **Zählung des Zugangstags** (`hemmungTage`): `z − a` zählt einen Tag weniger als die Zeit vom Zugang der
   Aufforderung bis zur Zustellung der Antwort, beide eingeschlossen. 1 Ob 107/15i rechnet bei Zugang am 14. 11. und
   Fristende 15. 12. noch »maximal 32 Tagen« Rest (Zugangstag mitgezählt), das gäbe ein um einen Tag späteres Ende.
   1 Ob 41/99g passt dagegen zum Modell. Als Lesart im Kopf nennen; am Grenztag wäre `offen` vorsichtiger.
2. **Zu 1 Ob 53/07m:** Die Entscheidung nennt das abgelehnte Urteil nicht als 14 R 155/02w, sondern als Ansicht des
   Berufungsgerichts »in WR 2003/942«. Außerdem betraf ihr Fall die Ablaufhemmung nach § 1494 ABGB; für das Jahr nach
   Rechtskraft verweist sie auf 1 Ob 373/98d. Die Formulierung im Kopf entsprechend fassen.
3. **Feld `Verjaehrung.aufforderung`:** „Tag der Aufforderung“ sollte „Tag, an dem die Aufforderung dem Rechtsträger
   zugeht“ heißen (1 Ob 41/99g, 1 Ob 107/15i). Sonst setzt ein Anwender das Datum des Schreibens ein.

## Geprüft ohne Fund

* Wortlaut von RS0050336, RS0130160, RS0050392, RS0017550, RS0122387 und das Zitat aus 1 Ob 8/02m.
* 1 Ob 373/98d: Aufforderung ganz im Jahr nach Rechtskraft ist »bedeutungslos«;
  `aufforderung_im_mindestjahr_bedeutungslos` und sein Grenzbeispiel passen dazu.
* Überschneidung (Hemmung reicht über das Jahr hinaus): In den 54 Rechtssätzen und den gefundenen Texten keine
  Entscheidung eines Höchstgerichts, die sie entscheidet. `offen` ist dort richtig (14 R 155/02w ist OLG Wien).
* `mindestjahr_le_endeUnter`, `rechtskraft_haelt_verjaehrung_offen`, `zehnjahresschranke`, `aufforderung_verlaengert`,
  `hemmung_hoechstens_drei_monate`: Aussage, Name und Docstring passen, die Voraussetzungen sind erfüllbar.
* § 6 Abs 2 (`rueckersatzVerjaehrt`), Karfreitag als `offen`, Lesarten zur strafbaren Handlung und zum Ende der drei
  Monate (beide benannt und mit Beispiel).
* Übergangsrecht: kein Fund, aber nur eingeschränkt geprüft. Der Wortlaut der am Gesetzestext genannten
  Übergangsbestimmungen (BGBl. Nr. 343/1989) wurde nicht abgerufen; sie stammen aus 1989, das Modell rechnet ab 2000.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 | Beispiele und Frage auf Fristen nach dem 30. April 2020 gelegt; § 2 1. COVID-19-JuBG mit 1 Ob 87/23k unter „Nicht modelliert“ und bei `klagefrist`. Die 40 Tage selbst sind nicht modelliert. |
| 2.2 | 1 Ob 41/99g nachgelesen und bei der Rechtsprechung, Annahme (1) und (5) genannt. |
| 3.1 | Das Ergebnis bleibt `offen` (keine Entscheidung zu einer Aufforderung vor Fristbeginn); 1 Ob 107/15i und 1 Ob 87/23k als Gegengrund bei `beispiel_vor_kenntnis_offen` genannt. |
| 4.1 | Als Lesart im Kopf genannt. |
| 4.2 | Satz im Kopf neu gefasst. |
| 4.3 | Docstring des Felds nennt den Zugang. |
