# Semantisches Review vom 12. Dezember 2026: IESG-Zuschlag, allgemeine Sätze (Branch-Stand)

Reviewer: ein KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Prüfachsen 1 und 2, Meldekriterien) und `AGENTS.md` Abschnitt 3. Das frühere Review `reviews/2026-12-12-iesg-zuschlag-allgemein.md`
habe ich gelesen; seine sieben Funde sind im geprüften Stand erledigt (siehe „Frühere Erledigung“). Die Funde unten sind eigene.

## Gegenstand

* `AustrianLawLean/IESG/Zuschlag.lean`: die neuen Punkte unter „## Befunde“ (Zeilen 63–76) und die neuen Sätze und Beispiele ab
  `zuschlag_abrundung` bis zum Ende (Zeilen 195–305): `zuschlag_abrundung`, `zuschlag_null_gdw`, `erster_cent`,
  `zuschlag2026_hoechstens`, `zuschlag2026_hoechstens_erreicht`, `zuschlag2027_hoechstens`, `zuschlag_laufend_monoton`,
  `zuschlag2026_laufend_monoton`, `wechsel_2027`, `wechsel_2027_beispiel`, `vomAnteil_klein`, `neu_pflichtig` samt Beispiel.
  Die Definitionen sind unverändert.
* `AustrianLawLean/Fragen/Sozialbeitraege.lean`: `frage_iesg_deckel`, `frage_iesg_verdoppelung`.
* `site/module.md`: die geänderte Zeile zu `IESG/Zuschlag.lean`.
* Mitgelesen: `AMPFG.Arbeitslosenversicherung.bgl`, `beitrag`, `satz`, `satzHaelfte`, `anteilDg`;
  `ASVG.Beitragsgrundlage.beitragsgrundlage`, `beitragsgrundlageMonat`, `beitragsgrundlage_monoton`, `hbgTag2026`, `hbg2027Euro`,
  `hbg2027_mindestens_236`; Kopf von `AlVG/Arbeitslosengeld.lean` (Zitate § 1 Abs 2 lit d, Abs 4 AlVG, „Nicht modelliert“ zu lit e).

## Werkzeuge und Quellen

* **RIS (über das Gate, je Norm ein Abruf):**
  * § 12 IESG bis 31. 12. 2026 (`NOR40248364`) und ab 1. 1. 2027 (`NOR40280192`): Die Zitate im Kopf (Abs 1 Z 4, Abs 2 beider Fassungen,
    Abs 3 Satz 1) stimmen wörtlich. Die Fassung ab 2027 unterscheidet sich in Abs 2 nur durch den Wegfall des dritten Satzes. Zur Rundung
    sagt § 12 nichts (Annahme 2 ist zu Recht als Annahme ausgewiesen).
  * § 1 IESG (Abs 6): Keinen Anspruch haben Z 1 Dienstnehmer von Bund, Ländern, Gemeinden, Gemeindeverbänden und immunen Arbeitgebern,
    Z 2 „Gesellschafter, denen ein beherrschender Einfluß auf die Gesellschaft zusteht“, Z 3 Personen nach § 66a AlVG. Eine angestellte
    Geschäftsführerin ohne beherrschenden Einfluss fällt nicht darunter; `frage_iesg_deckel` schließt § 1 Abs 6 ohnehin ausdrücklich aus.
  * § 2 AMPFG (`NOR40257466`): Abs 1 Satz 1 hebt den Beitrag „von allen Personen, die der Arbeitslosenversicherungspflicht gemäß § 1 [AlVG]
    … unterliegen, und den Dienstgebern pflichtversicherter Personen“ ein; Abs 1 Satz 3: Beitragsgrundlage bis zur Höchstbeitragsgrundlage;
    Abs 2: „Von Sonderzahlungen (§ 49 Abs. 2 ASVG) sind Sonderbeiträge … zu entrichten“.
* **Lean:** Eine Prüfdatei außerhalb des Repositorys (mit `lake env lean`, kein `lake build`) bestätigt die unten genannten Zusatzrechnungen
  (`omega`/`decide`): `zuschlag bgl satz2027 ≤ 2 * zuschlag bgl satz2026` für alle `bgl ≥ 6000`; `zuschlag 5999 satz2026 = 5`,
  `zuschlag 5999 satz2027 = 11`; `zuschlag2027 (hbg2027Euro az * 100) false false 2000000` ist 1 309 (az = 1000), 1 387 (az = 1062) und
  1 393 (az = 1063); `zuschlagVomAnteil 693000 satz2026 = 20`; `zuschlag2027 23100 false false 2000000 = zuschlag (23100 * 30) satz2027`.
* **Handrechnung (alle Zahlen der neuen Beispiele und Fragen):**
  * `erster_cent`: 999 · 100 = 99 900 < 100 000 → 0; 1 000 · 100 = 100 000 → 1; 540 · 185 = 99 900 → 0; 541 · 185 = 100 085 → 1. Beide Seiten
    beider Grenzen stimmen, ebenso „9,99 Euro“ und „5,40 Euro“ im Kopf.
  * `zuschlag2026_hoechstens(_erreicht)`: 30 · 23 100 = 693 000 Cent (6 930 Euro); · 100 / 100 000 = 693. 692 999 → 692,999 → 692;
    693 000 → 693; 2 000 000 → min(2 000 000; 693 000) → 693. Richtig; die Schranke wird erreicht.
  * `wechsel_2027`: Mit bgl = 1 000 q + r gilt `zuschlag bgl satz2026 = q` und `zuschlag bgl satz2027 = ⌊1,85 q + 0,00185 r⌋ < 1,85 q + 1,85`;
    für q = 0 … 5 ergibt das höchstens 2 q + 1, ab q = 6 höchstens 2 q. Die Ungleichungen lauten wörtlich wie im Docstring („sinkt nicht“ =
    `z26 ≤ z27`, „mehr als verdoppeln höchstens um einen Cent“ = `z27 ≤ 2 * z26 + 1`).
  * `wechsel_2027_beispiel` und `frage_iesg_verdoppelung`: 300 000 · 100 / 100 000 = 300; 300 000 · 185 / 100 000 = 555; 555 < 600.
    600 · 100 = 60 000 → 0; 600 · 185 = 111 000 → 1 = 2 · 0 + 1 (Schranke erreicht).
  * `vomAnteil_klein`: Anteil = ⌊bgl · 295 / 10 000⌋, also 10 · Anteil ≤ 0,295 · bgl ≤ bgl; daraus 10 · ⌊A · s / 10⁵⌋ ≤ ⌊bgl · s / 10⁵⌋. Richtig
    (grob: das wahre Verhältnis ist rund 1 : 34, der Docstring behauptet nichts Schärferes).
  * `neu_pflichtig`: Wahrheitstafel der acht Fälle; nur (false, false, true) erfüllt beide Seiten.
  * `frage_iesg_deckel`: 2 000 000 → 693 000 → 693 Cent = 6,93 Euro < 7 Euro.

## Gesamturteil

Kein Satz beweist die Gegenrichtung seines Docstrings, alle Ungleichungen sind richtig herum, die als erreicht bezeichneten Schranken
(6,93 Euro; Doppeltes plus ein Cent) werden in Beispielen erreicht, „für jedes …“ ist jeweils ein ∀ über die genannten Größen, alle Hypothesen
(`h : x ≤ y`) sind erfüllbar. Sonderzahlungen, die Höchstbeitragsgrundlage 2027 (Parameter) und die Rundung (Annahme 2) sind in Kopf, Docstrings
und Fragen gekennzeichnet. Ein Fund reicht inhaltlich über das Modell hinaus (wer 2027 „genau“ neu zahlt), die übrigen sind Unschärfen.

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

## Klasse 2: Direkte sachliche Widersprüche

Keine.

## Klasse 3: Überzogene Behauptungen

**1. „Neu zuschlagspflichtig sind genau die Personen …“: Der Satz vergleicht nur die Ausnahmen des § 12 Abs 2, nicht die Zuschlagspflicht**
(`AustrianLawLean/IESG/Zuschlag.lean`, Kopf Zeilen 75–76; Docstring von `neu_pflichtig`, Zeilen 293–295)

* *Behauptung (Kopf):* „Neu zuschlagspflichtig sind genau die Personen, die den Monat nach dem vollendeten 63. Lebensjahr erreicht haben und die
  weder zu § 1 Abs 6 IESG gehören noch Lehrlinge sind.“ Docstring: „Neu zuschlagspflichtig wird … genau, wer außer dieser Eigenschaft weder
  zu den Personen nach § 1 Abs 6 IESG noch zu den Lehrlingen gehört.“
* *Tatsächlich bewiesen:* `neu_pflichtig` ist die Wahrheitstafel von `frei2026 abs6 lehrling ab63 = abs6 || lehrling || ab63` gegen
  `frei2027 abs6 lehrling = abs6 || lehrling`. Ob überhaupt ein Zuschlag anfällt, prüft das Modell nicht: Nach § 12 Abs 1 Z 4 IESG ist der
  Zuschlag ein Zuschlag „zu dem vom Dienstgeber zu leistenden Anteil des Arbeitslosenversicherungsbeitrages gemäß § 2 [AMPFG]“, und nach
  Annahme 4 des Moduls ist die Bezugsgröße die Beitragsgrundlage des Arbeitslosenversicherungsbeitrages. § 2 Abs 1 AMPFG hebt diesen Beitrag
  nur für Arbeitslosenversicherungspflichtige und die Dienstgeber „pflichtversicherter Personen“ ein. Von der Arbeitslosenversicherungspflicht
  ausgenommen sind unter anderem nach § 1 Abs 2 lit e AlVG Personen mit Anspruch auf eine Pension (im Repository in `AlVG/Arbeitslosengeld.lean`
  unter „Nicht modelliert“ beschrieben, auch in der Fassung ab 2027) und nach lit d geringfügig Beschäftigte. Gerade die Altersgruppe ab 63, um
  die es im Satz geht, enthält viele Pensionsbezieher.
* *Gegenbeispiel (Lesart des Moduls):* Eine 64-jährige Angestellte, die neben der Beschäftigung eine Alterspension bezieht, kein Lehrling, nicht
  § 1 Abs 6: Nach `neu_pflichtig` ist sie 2027 „neu zuschlagspflichtig“. Sie ist aber nach § 1 Abs 2 lit e AlVG nicht arbeitslosenversichert; ein
  Dienstgeberanteil am Arbeitslosenversicherungsbeitrag, zu dem der Zuschlag nach § 12 Abs 1 Z 4 hinzutritt, fällt nicht an. Ob für solche
  Personen dennoch ein Zuschlag einzuheben ist (etwa nach der Praxis der Krankenversicherungsträger), habe ich nicht geprüft; das Modell beantwortet
  es jedenfalls nicht, und „genau“ behauptet es.
* *Vorschlag:* In Kopf und Docstring „von den Ausnahmen des § 12 Abs 2 her (sofern sonst ein Zuschlag anfällt, insbesondere
  Arbeitslosenversicherungspflicht)“ ergänzen; unter „Nicht modelliert“ die Arbeitslosenversicherungspflicht (§ 1 AlVG, § 2 Abs 1 AMPFG) als
  Voraussetzung aufnehmen. Lässt sich die Frage nicht aus dem RIS klären, ein Issue nach AGENTS.md 4.6 („Fällt der IESG-Zuschlag für nicht
  arbeitslosenversicherte Dienstnehmer an?“). Dieselbe stille Voraussetzung trägt die ältere Frage `frage_iesg_ab63` (64-jähriger Angestellter;
  nicht Gegenstand dieses Reviews, nur zur Kenntnis).

## Klasse 4: Kleinere Unschärfen

**2. „Dort gilt die Schranke nicht“ ist unbewiesen und hängt an der Aufwertungszahl; der Docstring von `wechsel_2027` widerspricht sich im Wortlaut**
(Kopf Zeilen 69–71; Docstring von `wechsel_2027`, Zeilen 264–266)

* Der Kopf sagt für Entgelte über der Höchstbeitragsgrundlage 2026: „dort gilt die Schranke nicht“. Ob „Doppeltes plus ein Cent“ dort überschritten
  wird, hängt an der (nicht kundgemachten) Aufwertungszahl 2027: Bei 20 000 Euro laufendem Entgelt ergibt `hbg2027Euro 1000` (236 Euro) einen Zuschlag
  2027 von 13,09 Euro, `hbg2027Euro 1062` 13,87 Euro (genau die Schranke 2 · 6,93 + 0,01), erst ab `hbg2027Euro 1063` (251 Euro) 13,93 Euro, also mehr.
  Gemeint ist offenbar „dort ist sie nicht gesichert“; als Aussage „gilt nicht“ ist sie weder bewiesen noch für jede Aufwertungszahl richtig.
* Der Docstring von `wechsel_2027` sagt „für jede Beitragsgrundlage; bei gleicher Beitragsgrundlage …, nicht über der Höchstbeitragsgrundlage 2026“.
  Der Satz gilt rechnerisch für jedes `bgl`; die Einschränkung betrifft nur, wann ein Dienstnehmer 2026 und 2027 dieselbe Beitragsgrundlage hat.
* *Vorschlag:* Kopf: „dort ist die Schranke nicht gesichert; sie wird bei einer Aufwertungszahl ab 1,063 überschritten“ und ein `decide`-Beispiel mit
  `hbg2027Euro 1062` und `hbg2027Euro 1063` (Werte oben). Docstring: „für jede Beitragsgrundlage, die in beiden Jahren gleich ist (das ist sie für ein
  laufendes Entgelt bis zur Höchstbeitragsgrundlage 2026)“.

**3. Das „plus einen Cent“ betrifft nur Beitragsgrundlagen unter 60 Euro; für jedes realistische Entgelt gilt die schärfere Schranke**
(Kopf Zeilen 69–70; `wechsel_2027`, `wechsel_2027_beispiel`; Antwort von `frage_iesg_verdoppelung`, Zeilen 84–89 der Fragen-Datei)

* `zuschlag bgl satz2027 = 2 * zuschlag bgl satz2026 + 1` tritt nur bei Beitragsgrundlagen bis 59,99 Euro ein (größter Fall 5 999 Cent: 5 gegen 11);
  ab 60 Euro gilt `zuschlag bgl satz2027 ≤ 2 * zuschlag bgl satz2026` (in der Prüfdatei mit `omega` bewiesen). Solche Beitragsgrundlagen gibt es für einen
  vollen Monat nur bei geringfügiger Beschäftigung, für die nach dem Kopf (Zeile 66) gar kein Zuschlag anfällt. Die Aussage des Moduls ist richtig,
  aber schwächer, als sie sein müsste, und das Beispiel für das Erreichen der Schranke (6,00 Euro) hat keinen Anwendungsfall.
* Die Frage antwortet allgemein („der Betrag … nie auf mehr als das Doppelte plus einen Cent“), ihr Lean-Satz rechnet nur 3 000 Euro nach und nennt
  `wechsel_2027` nicht. „Unter der Höchstbeitragsgrundlage“ sollte „bis zur“ heißen (auch bei genau 6 930 Euro bleibt die Beitragsgrundlage gleich).
* *Vorschlag:* Einen Satz `wechsel_2027_ab_60 (bgl) (h : 6000 ≤ bgl) : zuschlag bgl satz2027 ≤ 2 * zuschlag bgl satz2026` ergänzen und im Kopf nennen
  („ab 60 Euro Beitragsgrundlage nie mehr als das Doppelte; das plus ein Cent nur darunter“); in der Antwort der Frage `wechsel_2027` als Quelle nennen.

**4. Kopf nennt für die Monotonie im laufenden Entgelt nur den Satz ab 2027**
(Kopf Zeilen 71–72)

* „Mehr laufendes Entgelt führt zu keinem niedrigeren Zuschlag (`zuschlag_laufend_monoton`)“ steht ohne Jahr; `zuschlag_laufend_monoton` handelt nur
  von `zuschlag2027`. Der Satz für 2026, `zuschlag2026_laufend_monoton`, existiert und steht in `site/module.md`, fehlt aber im Kopf. Außerdem gilt beides
  nur bei gleichen Eingaben `abs6`, `lehrling` (und `ab63`), was der Kopf nicht sagt.
* *Vorschlag:* „(bei gleicher Person: `zuschlag2026_laufend_monoton`, ab 2027 bei jeder Höchstbeitragsgrundlage `zuschlag_laufend_monoton`)“.

**5. Drei „Befunde“ entfalten nur Definitionen, ohne es zu sagen**
(`zuschlag_abrundung`, `zuschlag_null_gdw`, `neu_pflichtig`)

* `zuschlag_abrundung` und `zuschlag_null_gdw` sind die Kennzeichnung der Abrundung `bgl * satz / 100000` (Eigenschaft der `Nat`-Division, also von
  Annahme 2), `neu_pflichtig` ist die Wahrheitstafel der beiden `||`-Definitionen. Das ist als Dokumentation nützlich; nach SKILL 2.6 sollte der Docstring
  aber sagen, dass hier die Definition entfaltet wird (bei `zuschlag_abrundung` steht immerhin „Annahme 2“, bei `neu_pflichtig` nichts). Für
  `neu_pflichtig` hängt Fund 1 daran.
* *Vorschlag:* Jeweils „(entfaltet die Definition `zuschlag` bzw. `frei2026`/`frei2027`)“ ergänzen.

## Nicht beanstandet

* `zuschlag2026_hoechstens`: ∀ über alle drei Ausnahmen und das laufende Entgelt; „höchstens 6,93 Euro“ = `≤ 693`; Erreichbarkeit durch
  `zuschlag2026_hoechstens_erreicht` und `hoechst`, Randfall 692 999 Cent auf der anderen Seite. „Ab 6 930 Euro erreicht“ folgt aus diesem Beispiel
  zusammen mit `zuschlag2026_laufend_monoton` und der Schranke. Kopf und Frage beschränken auf das laufende Entgelt und nennen die nicht modellierten
  Sonderzahlungen (§ 2 Abs 2 AMPFG).
* `frage_iesg_deckel`: Die Antwort „Nein“ hält auch in der Gegenlesart (`zuschlagVomAnteil 693000 satz2026 = 20`, also 0,20 Euro); die Lesart ist genannt,
  die Personengruppe gegen § 1 Abs 6 Z 2 IESG sauber abgegrenzt.
* `zuschlag2027_hoechstens`: Parameter `hbgTag`, nicht als erreicht behauptet (wird es aber, z. B. bei 20 000 Euro und `hbgTag = 23100`).
* `vomAnteil_klein`: richtig; „weichen nicht nur im Beispiel ab“ folgt für jede Beitragsgrundlage mit einem Zuschlag ab einem Cent.
  Randbemerkung zu `frage_iesg_verdoppelung`: In der Gegenlesart verdoppelt sich der Betrag bei 3 000 Euro durch die Rundung genau (8 auf 16 Cent); die
  Antwort „Nein“ hängt im Beispiel also an Annahme 3, die die Frage nennt. Die allgemeine Antwort („nicht für jeden“) hält in beiden Lesarten.
* Geringfügigkeits-Hinweis im Kopf (Zeilen 65–66): Für den vollen Kalendermonat, den das Modell rechnet (30 Tage), ist ein Dienstverhältnis mit unter
  10 Euro Entgelt geringfügig. Für Teilmonate verweist § 1 Abs 4 AlVG auf § 5 Abs 2 ASVG; die Grenzen von 9,99 und 5,40 Euro sind ausdrücklich als „rein
  rechnerisch“ gekennzeichnet, das genügt.
* `site/module.md`: Alle neu genannten Namen existieren und sind die Hauptsätze; die Beispielsätze fehlen zu Recht. Die Beschreibung der Zeile ist
  unverändert und behauptet nichts über die neuen Sätze hinaus.

## Frühere Erledigung

Die Funde 1–7 des Reviews `reviews/2026-12-12-iesg-zuschlag-allgemein.md` sind im geprüften Stand umgesetzt: Die Frage und der Kopf zur Verdoppelung sind
auf gleiche Beitragsgrundlage beschränkt (siehe aber Fund 2 zur Formulierung „gilt nicht“), Kopf und Frage zum Deckel nennen das laufende Entgelt und die
Sonderzahlungen, `zuschlag2026_laufend_monoton` ist ergänzt (siehe Fund 4 zum Kopf), der Geringfügigkeits-Hinweis, die Annahme 2 beim „plus ein Cent“ und
der „Monat nach dem vollendeten 63. Lebensjahr“ stehen im Kopf.

Keine Rechtsauskunft. Siehe README.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|------|------------|
| 1 (Klasse 3) | Kopf und Docstring von `neu_pflichtig` auf „von den Ausnahmen des § 12 Abs 2 her“ eingeschränkt und als *ausgewiesen* (Wahrheitstafel) gekennzeichnet; unter „Nicht modelliert“ steht jetzt, dass das Modell nicht prüft, ob überhaupt ein Arbeitslosenversicherungsbeitrag anfällt (§ 2 Abs 1 AMPFG). Ob der Zuschlag für nicht arbeitslosenversicherte Dienstnehmer anfällt, bleibt eine offene Frage (im PR-Text unter „Offene Fragen“); `frage_iesg_ab63` stammt nicht aus diesem Beitrag und ist unverändert. |
| 2 | Kopf: Über der Höchstbeitragsgrundlage 2026 ist die Schranke „nicht bewiesen, ob sie hält, hängt an der Höchstbeitragsgrundlage 2027“ statt „gilt nicht“; Docstring von `wechsel_2027` sagt jetzt widerspruchsfrei „für jede Beitragsgrundlage, die in beiden Jahren gleich ist“. |
| 3 | Neuer Satz `wechsel_2027_ab_60` (ab 60 Euro höchstens das Doppelte) mit Beispiel an der Grenze (60,00 Euro: 6 und 11 Cent; 59,99 Euro: 5 und 11 Cent); Kopf und Frage nennen ihn; die Frage sagt „bis zur Höchstbeitragsgrundlage 2026“ und nennt `wechsel_2027`. |
| 4 | Kopf nennt `zuschlag2026_laufend_monoton` neben `zuschlag_laufend_monoton`. |
| 5 | `zuschlag_abrundung`, `zuschlag_null_gdw` und `neu_pflichtig` als *ausgewiesen* gekennzeichnet. Außerdem (Editor): Docstring von `vomAnteil_klein` sagt nicht mehr, die Lesarten wichen „nicht nur im Beispiel“ ab (bei sehr kleinen Beträgen sind beide 0), sondern „nie mehr als ein Zehntel“. |
