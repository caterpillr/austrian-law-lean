# Review: Buschenschank-Betrieb in fünf Ländern (Prüfung vor dem Pull Request, 25. 12. 2026)

Geprüft: `BgldBuG/Betrieb.lean`, `KtnBuG/Betrieb.lean`, `NOeBuG/Betrieb.lean`, `StmkBuG/Betrieb.lean`,
`WrBuG/Betrieb.lean`, `WrBuG/Standort.lean`, `Buschenschank/Fristen.lean`, `Fragen/BuschenschankBetrieb.lean` und die
Köpfe der `Ausschank.lean`. Maßstab sind die gespeicherten RIS-Texte. Antworten und Grenztage wurden zuerst aus dem
Wortlaut bestimmt, dann mit dem Code verglichen, die früheren Reviews erst danach gelesen. Nicht gebaut, keine
RIS-Abfragen.

Die Ergebnisse der zwölf Fragen und die Grenztage (Bgld § 8 Abs 3, Ktn § 3 Abs 5, Stmk § 3 Abs 3, Wien § 4 Abs 3a,
§ 4 Abs 3e, § 5 Abs 2) stimmen mit dem Wortlaut überein. VwGH 95/01/0233 X05 trägt die Antwort zum einzelnen Nachbarn.

## Klasse 1: falsches Ergebnis

Kein Fund.

## Klasse 2: irreführend oder nicht gekennzeichnet

1. **`WrBuG.strafbar` (`WrBuG/Betrieb.lean`) und `strafe_grenze`: „§ 7 Abs 4 nicht strafbar“ sagt zu viel.** § 12 Abs 1
   bestraft auch, wer „den auf Grund dieses Gesetzes ergangenen Bescheiden zuwiderhandelt“. Wer die nach § 7 Abs 4
   vorgeschriebene Ausschankzeit (oder einen Auftrag nach § 9 Abs 2) missachtet, ist strafbar; `strafbar 7 "4"` und
   `strafbar 9 "2"` ergeben `some false`. Der Doc-Kommentar erwähnt die Bescheide, die Antwort bleibt aber „nein“. Bei
   NÖ § 7 Abs 3 ist derselbe Fall schon als `none` gelöst.
   *Vorschlag:* für § 7 Abs 4 sowie § 9 Abs 2 und 3 `none`, Satz anpassen.

## Klasse 3: Voraussetzungen und Prosa

2. **`KtnBuG.Arbeitskraft.pflichtpraktikum` (`KtnBuG/Betrieb.lean`): Bedingungen fehlen.** § 5 Abs 2 nennt „Schüler von
   landwirtschaftlichen Fachschulen und landwirtschaftlichen berufsbildenden höheren Schulen“, deren Pflichtpraktikum
   „im landwirtschaftlichen Betrieb des Buschenschankberechtigten“ absolviert wird. Der Doc-Kommentar sagt nur
   „landwirtschaftlichen Schule“ und nennt den Betrieb nicht; `arbeitskraftZulaessig` ergibt damit `true` ohne diese
   Voraussetzung (die Antwort in den Fragen nennt den Betrieb).
   *Vorschlag:* beide Bedingungen in den Doc-Kommentar des Konstruktors.
3. **`frage_wien_saft`: unausgesprochene Annahme.** § 10 Abs 1 vergleicht mit dem „am billigsten angebotene[n] kalte[n]
   alkoholische[n] Getränk (ausgenommen Obstwein)“. Die Frage nennt nur das billigste Achtel Wein. Ist etwa Sturm je
   Liter billiger, genügt der Saft nicht, die Antwort sagt trotzdem „Ja“.
   *Vorschlag:* „Ja, wenn außer Obstwein kein kaltes alkoholisches Getränk je Liter billiger ist als der Wein …“.
4. **`frage_wien_fuenf_tage` und `frage_wien_ein_nachbar`: Der Fragetext nennt das Land nicht.** Ohne die
   Zwischenüberschrift liest man „in meinem Weingarten“ für jedes Bundesland.
   *Vorschlag:* „in meinem Wiener Weingarten“, „in Wien“.

## Klasse 4: Kleinigkeiten

5. **`KtnBuG.angebotVerboten`, `NOeBuG.spielUndTanzVerboten`:** Ktn § 5 Abs 3 und NÖ § 10 Abs 4 verbieten nur „in den
   Ausschankräumen (Ausschankräumlichkeiten) oder allfälligen sonstigen Betriebsflächen“. Der Ort ist weder Eingabe noch
   genannt. *Vorschlag:* im Doc-Kommentar ergänzen.
6. **`StmkBuG/Betrieb.lean`, `## Befunde` und Modultabelle:** `kastanien_und_warm` und `untersagung_stufen` entfalten nur
   die Definitionen (`decide`) und sind nicht so gekennzeichnet (AGENTS.md: solche Sätze sind keine Schlüsselsätze).
   *Vorschlag:* im Doc-Kommentar der Sätze als ausgewiesen kennzeichnen oder andere Sätze nennen.
7. **`StmkBuG/Ausschank.lean`, `## Nicht modelliert`:** Der erste Punkt nennt „Verurteilungen“ weiter als nicht im
   Modell, obwohl § 6 Abs 2 jetzt in `StmkBuG.voraussetzungenFehlenNachAbs2` steht.
   *Vorschlag:* „Verurteilungen“ dort streichen (der zweite Punkt verweist schon richtig).
8. **`frage_noe_weingarten_1966`:** „5 km jenseits der Landesgrenze, gerechnet von der Gemeinde der
   Hauptbetriebsstätte“ mischt zwei Bezugspunkte; § 4 Abs 2 misst von der Gemeindegrenze.
   *Vorschlag:* „einen Weingarten außerhalb Niederösterreichs, 5 km Luftlinie von der Grenze der Gemeinde der
   Hauptbetriebsstätte“.

## Prüfblatt

Drei Einträge „kein Effekt / nicht“ nachgelesen: NÖ §§ 12 und 14 und Stmk § 8 (außer Abs 3) treffen zu. Wien § 6 hat
Wirkung: Abs 1 ist eine Pflicht (Zeichen und Tafel), und § 12 Abs 1 bestraft § 6 Abs 1 und 3. Der Modulkopf führt § 6
richtig unter „Nicht modelliert“; nur die Einordnung im Prüfblatt ist zu knapp.

Keine Rechtsauskunft.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (`WrBuG.strafbar`) | Behoben: § 7 Abs 4 und § 9 Abs 2 und 3 geben `none` (Zuwiderhandeln gegen Bescheide). |
| 2 (Pflichtpraktikum Kärnten) | Behoben: beide Bedingungen im Doc-Kommentar. |
| 3, 4 (Fragen Wien) | Behoben: Annahme zu anderen Getränken und Land in den Fragen genannt. |
| Klasse 4 | Ort des Verbots genannt, Entfaltungssätze gekennzeichnet, „Verurteilungen“ gestrichen, Weingarten-Frage neu gefasst. |
| Nachtrag aus der Schlussdurchsicht | `strafbar` gibt auch für § 4 Abs 3b und 3d, § 7 Abs 2, § 11 Abs 3 und 5 und § 12 Abs 2 `none`: Diese Absätze tragen selbst Bescheide oder Untersagungen. |
