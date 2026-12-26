# Review: TKBG (Tirol), Personal, Förderung, Errichtung, Aufsicht, Strafen (26. 12. 2026)

Geprüft: `TKBG/{Foerderung,Personal,Errichtung,Strafen}.lean`, `Fragen/KinderbildungEinrichtung.lean` gegen den RIS-Text (Fassung 26. 12. 2026
und frühere Fassungen) und gegen zwei LVwG-Entscheidungen. Die Fragen wurden vor dem Lesen des Codes selbst beantwortet. Nicht gebaut.

## Klasse 2: Widersprüche zum Text

1. **`Personal.leitung`: abgelaufene Nachholfrist heißt „darf leiten“.** Nach den Vorbedingungen wird der Stichtag (außer bei § 49 Abs 15) nicht mehr gelesen.
   `leitung ⟨2026,9,1⟩ ⟨2018,9,1⟩ ⟨true,100,false,false,false⟩` gibt `mitNachholfrist 2023-09-01`, also laut Docstring „Darf leiten, muss nachholen“.
   § 33 Abs 2 verlangt den Lehrgang „innerhalb von fünf Jahren“. Nach Ablauf: eigener Ausgang (nicht erfüllt; Verlängerung nach Abs 4 offen), mit Grenzsätzen.
2. **`frage_vertretung` sagt „Nein“, § 29 Abs 11 Satz 3 lässt es zu.** „Steht eine pädagogische Fachkraft … nicht zur Verfügung, so kann auch … eine
   Assistenzkraft als Vertretung herangezogen werden“, ohne Tagesgrenze. `alleinvertretungZulaessig` bildet nur Abs 9 und 10 ab, gibt aber `some false`
   als „zulässig: nein“. Frage auf die Befugnis nach Abs 9 einschränken und Abs 11 nennen, oder die Vertretung als Eingabe führen (sonst `offen`).
3. **`Personal.lehrgangPflicht` entscheidet eine offene Lesart fest.** Aufnahme vor dem 16. 11. 2024, Erfordernis nur für eine andere Form: `some true`.
   Der geltende § 32a Abs 1 verpflichtet nur, wer „kein Anstellungserfordernis“ erfüllt; eine Übergangsregel nennt das Modul nicht. Bei laufender
   Dreijahresfrist ist die Gegenlesart (Pflicht entfallen) mindestens so nahe. `lehrgang_wechsel` („musste vor … den Lehrgang machen“) mitziehen.

## Klasse 3: fehlende Fälle und Ausnahmen

4. **Waldkindergärten (§ 21a) fehlen als Ausnahme.** Abs 3 gilt „abweichend von § 12 Abs 2“ (Innenraum mindestens 46 m²), Abs 4 erlaubt bis 16, mit dritter
   Betreuungsperson bis 20 Kinder. `flaecheReicht`, `hoechstzahlNachFlaeche` und `frage_raum` („48 m² für 20 Kinder: Nein“) nennen das nicht; in
   `mindesteinsatz` fehlt die dritte Person ab dem 17. Kind. Im Prüfblatt steht § 21a als „nicht“. Annahme „keine Waldkindergartengruppe“ aufnehmen oder modellieren.
5. **`Errichtung.errichtungStand`: rechtzeitige Genehmigung mit Auflagen nicht darstellbar.** Die Eingabe kennt nur `untersagung`. Genehmigt die
   Landesregierung nach § 13 Abs 4 letzter Satz unter Auflagen, liefert das Modell vor Fristende `schwebend` und danach `genehmigt` (Fiktion, ohne Auflagen),
   obwohl Abs 5 bei jeder bescheidmäßigen Erledigung nicht greift. Erledigungsart als Eingabe.
6. **`Personal.ersatzZulaessig`, lit b: Bezug des Halbsatzes.** „dies gilt jedoch nur unter der Voraussetzung …“ steht hinter Z 2 und kann nur Z 2 oder
   die ganze lit b meinen. Das Modell verlangt die lit-c-Fachkraft auch bei hinreichender Erfahrung (`hort`, `⟨0,.ja,false,false,…⟩ = nein`) ohne Hinweis. Dort `offen`.

## Klasse 4: kleinere Unschärfen

7. **Übersehene Entscheidung:** LVwG-2022/32/2983-4 (1. 2. 2023, Normen: § 12; Anzeige einer Nutzungsänderung zurückgezogen, Versagung ersatzlos behoben).
   Sie steht in den Trefferlisten, `Errichtung.lean` sagt, zu § 12 sei nichts Weiteres ausgewertet. Ebenso LVwG-2024/32/2621-3 (§ 48: Strafe trifft den Obmann
   des falschen Vereins nicht) bei „zu § 48 keine Entscheidung ausgewertet“ in `Strafen.lean`.
8. **`Foerderung`, „Annahmen“:** „in Zehntausendsteln (1 % = 100)“ stimmt nur für `beitragAusserhalb`; alle anderen Funktionen rechnen in ganzen v.H.
   (`beitragGruppe` = 140). Die Einheit von `beitragAusserhalb` weicht damit von der Summe in `foerderungImKindergartenjahr` ab.
9. **`Errichtung`, „Geltungsbeginn“: „Vorher gibt das Modell `none`“** gilt nicht für `flaecheReicht`, `errichtungPruefung`, `aufsichtsmassnahmen` und die
   `…Rechtzeitig`-Funktionen (kein Stichtag).

## Ohne Befund

Tabelle § 38a Abs 4 lit a: alle 46 Zeilen maschinell gleich mit beiden Fassungen; Stufe 6/8 und Grenztage; § 38 Abs 2; §§ 12 Abs 6 bis 8, 13 Abs 6,
14 Abs 1 und 4, 42 Abs 1 bis 3, 43 Abs 4; Rückwärtsfristen nachgerechnet; § 48 samt früherer Buchstaben; Zitat aus LVwG-2014/32/2243-2 wörtlich,
LVwG-2022/32/1972-11 richtig wiedergegeben. Die übrigen Antworten der Fragen stimmen mit der eigenen Lösung überein.
Prüfblatt: §§ 30, 39, 41 selbst gelesen, „nicht“ vertretbar. Rechtsprechung neu abgefragt (LVwG: Nutzungsänderung, Gruppenraum): nichts Weiteres für Tirol.

## Erledigung

| Nr. | Erledigt |
|---|---|
| 1 | `Personal.leitung`: eigener Ausgang `nachholfristAbgelaufen`, am freien Fristende `offen`; Satz `leitung_frist_abgelaufen`. |
| 2 | `alleinvertretungZulaessig` hat die Eingabe zu Abs 11 Satz 3 (`none` bei mehr als fünf Tagen ohne verfügbare Fachkraft); Frage auf Abs 9 eingegrenzt; Wortlautfrage im Kopf. |
| 3 | `lehrgangPflicht`: `none` bei Aufnahme vor dem 16. November 2024 mit dem Erfordernis nur einer anderen Form; Satz und Docstring angepasst. |
| 4 | § 21a in `Errichtung` und `Personal` unter „Nicht modelliert“ mit der Reichweite der Funktionen. |
| 5 | `errichtungStand` nimmt die bescheidmäßige Genehmigung (auch mit Auflagen) als Eingabe. |
| 6 | `ersatzZulaessig` (Hort): bei hinreichender Erfahrung ohne zweite Fachkraft `offen`; Wortlautfrage im Kopf. |
| 7 | LVwG-2022/32/2983-4 und LVwG-2024/32/2621-3 gelesen und in den Köpfen `Errichtung` und `Strafen` wiedergegeben. |
| 8 | Einheit in den Annahmen von `Foerderung` richtiggestellt. |
| 9 | „Geltungsbeginn“ in `Errichtung` sagt, welche Funktionen keinen Tag prüfen. |
