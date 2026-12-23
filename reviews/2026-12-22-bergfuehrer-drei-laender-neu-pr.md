# Review: Bergführer (Vorarlberg, Salzburg, Kärnten) und Rettungsdienst (Niederösterreich, Kärnten, Steiermark)

Gutachter: Claude. Geprüft: die sechs neuen Module (`VbgBergfG`, `SbgBSFG`, `KtnBSFG`, `NoeRDG`, `KtnRDG`, `StmkRDG`), die beiden
`Fragen/`-Dateien und die Zeilen in `site/befunde.md` zum Rettungsdienst, gegen den Wortlaut im RIS (Fassung vom 22. 12. 2026).
Rechtsprechung nach den RIS-Kurztiteln abgefragt. Kein Build. Die Zeile zum Ortsbildschutz in `site/befunde.md` ist nicht Gegenstand.
Die Anlage zum K-RDG (Übergangsrecht) wurde nicht geprüft.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine.

## Klasse 2: sachliche Widersprüche

**2.1 Köpfe der drei Rettungsdienst-Module, `## Rechtsprechung`.** „jeweils 0 Treffer … eine Rechtsprechung zu den modellierten Regeln ist
nicht bekannt“ ist falsch. Unter den RIS-Kurztiteln gibt es:

* `RettungsdienstG Stmk`: VwGH 10 Rechtssätze, LVwG 4 Treffer. Zu § 3 Abs 2: VwGH 26. 3. 1998, 96/11/0125; 22. 4. 2008, 2006/11/0111
  (alle Voraussetzungen müssen vorliegen, „insbesondere“ heißt jedenfalls diese); 24. 7. 2013, 2011/11/0164 (keine Bedenken gegen das
  Sitzerfordernis der Z 1; flächendeckende Versorgung nach Z 3). Zu § 4 Abs 3 (Fiktion) war unter den Vwgh-Rechtssätzen nichts.
* `RettungsdienstG NÖ`: VwGH 4 Rechtssätze (Ra 2023/11/0098 zu §§ 2 und 7; die übrigen zum Gesetz von 1974), LVwG 6 Treffer, darunter
  LVwG-AV-573/001-2026 vom 24. 11. 2026 (Anerkennung abgewiesen, nicht alle Voraussetzungen des § 7 Abs 2 erfüllt) und
  LVwG-AV-460/001-2026 (keine Sonderbewilligung ohne Anerkennung), VfGH V76/03 (altes Gesetz).
* Kärnten (`RettungsdienstG Krnt`, `K-RDG`): keine Treffer; diese Aussage trägt.

Die gelesenen Entscheidungen zu § 3 Abs 2 StRDG und § 7 Abs 2 NÖ RDG stützen die Modelle. Fix: Abschnitt für NÖ und Steiermark neu
schreiben, Entscheidungen mit Gericht und Geschäftszahl nennen, die Suchbegriffe angeben.

**2.2 `KtnRDG.verlaesslichkeitJedenfallsAusgeschlossen`, `Verurteilung.vertretungsberechtigt`; § 5 Abs 2 lit c.** Der Text erfasst neben der
satzungsgemäß vertretungsberechtigten Person auch den Bereichsbeauftragten: „besteht in Kärnten nur eine Einsatzzentrale, nicht aber der
Sitz der juristischen Person, auch die gemäß Abs. 2a namhaft zu machende Person“. Das Zitat im Kopf ersetzt genau diesen Halbsatz durch „[…]“,
das Modell gibt für ihn `false`. Fix: Feld `bereichsbeauftragter : Bool` (bei nur einer Einsatzzentrale), Bedingung
`vertretungsberechtigt || bereichsbeauftragter`, Zitat vervollständigen.

**2.3 `site/befunde.md`, „Rettungsdienst in drei Ländern“, Kärnten.** „Kärnten schließt die Verlässlichkeit erst über zwölf Monate … aus“.
lit c nennt nur einen hinreichenden Grund („jedenfalls“); auch darunter können Bedenken bestehen, das Modul lässt das offen. Fix:
„Jedenfalls ausgeschlossen ist die Verlässlichkeit bei mehr als einem Jahr …; darunter entscheidet die Wertung.“

**2.4 `site/befunde.md`, Steiermark.** „lässt einen Vertrag nach sechs Monaten auch dann gelten, wenn er den Vorgaben nicht entspricht
(Wortlaut)“. Das Modul sagt das Gegenteil (Frage offen), und `genehmigungFiktiv` hat keinen Eingang für den Vertragsinhalt. Fix: „Die
Genehmigung gilt nach sechs Monaten ohne schriftliche Versagung als erteilt; ob auch bei einem mangelhaften Vertrag, ist offen.“ Ebenso
`frage_stmk_fiktion`: Nicht offen ist, ob die Behörde versagen muss (Satz 3 ordnet das an), sondern ob die Fiktion trotz Mangels eintritt.

**2.5 `VbgBergfG`, `## Nicht modelliert`, Übergangsrecht.** „§ 48 … gelten für Verfahren, die vor dem Inkrafttreten begonnen wurden“: § 48
enthält keine solche Regel (Abs 1 Inkrafttreten, Abs 2 Verordnungen, Abs 3 alte Bergsteigerschulen, Abs 4 fünf Jahre Erleichterung für die
Bewilligung einer Schule für Sportklettern, keine Konzession). § 47 fehlt ganz: Zugelassene nach der Bergführerordnung gelten als
konzessionierte Bergführer (Abs 1, 2; Winterbergführer nur November bis Mai), Canyoning-Führer nach alter Prüfung (Abs 3), Wanderführer und
Sportlehrer (Abs 4, 5). Fix: beides richtig benennen.

**2.6 `KtnBSFG.verlaesslichkeit`, Lesartenfall.** Im Lesartenfall ist das Ergebnis `offen`, auch wenn `verlaesslichSonst = .nein` ist. Dann
ergeben beide Lesarten `nein` (Abs 2 oder die Persönlichkeitsprognose nach Abs 1). Gegenbeispiel:
`{ beispielAntrag with vorsaetzlichSchwer := true, beschraenkt := true, verlaesslichSonst := .nein }` gibt `offen`. Fix: im Lesartenfall
`if a.verlaesslichSonst = .nein then .nein else .offen`, dazu ein Satz.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

**3.1 `SbgBSFG.fehlt_merkmal_allgemein`.** Docstring und `## Befunde` behaupten den Allsatz für jedes fehlende Merkmal, bewiesen ist nur
`haftpflichtVersichert = false`. Fix: Hypothese als Disjunktion der sechs Felder.

**3.2 `KtnBSFG`, Befund „Feststehende Voraussetzungen vor der Verlässlichkeit“.** Nennt vier Merkmale; Allsatz und Beispiel nur für die
Sprache. Fix: Disjunktion über die vier Felder.

**3.3 `SbgBSFG`, `## Nicht modelliert`.** § 14 Abs 3 fehlt: Die Bewilligung „gilt als erteilt“, wenn die Landesregierung nicht binnen drei
Monaten entscheidet. Ein `nein` des Modells kann daher neben einer fingierten Bewilligung stehen. § 32 wurde „nicht gelesen“: Abs 2 leitet
alte Bergführerbewilligungen in Berg- und Schiführerbewilligungen über, Abs 3 und 4 regeln Canyoningführer und alte Ausbildung. Fix: beides
nennen, ebenso die drei Monate Höchstalter der Nachweise (§ 14 Abs 1).

**3.4 `KtnBSFG`, `## Nicht modelliert`.** Die Übergangsbestimmungen der Anlage fehlen inhaltlich (Autorisierte nach der Bergführerordnung
gelten als Berg- und Schiführer; Fiktion für Schluchtenführer und Bergwanderführer mit Berufspraxis). Fix: nennen.

**3.5 `KtnBSFG`, Befund „Wortlautfrage“.** „Abs 3 nimmt diesen Fall gerade heraus … die offene ist die einzige, die keine der beiden
Vorschriften übergeht.“ Abs 3 sagt nur, wann jemand nicht verlässlich ist; dass er bei beschränkter Auskunft verlässlich wäre, sagt er
nicht. `nein` nach Abs 2 widerspricht Abs 3 daher nicht. `offen` ist vertretbar, braucht aber den richtigen Grund: Lesart, dass Abs 3 als
jüngere Regel die Ausnahme auf Abs 2 erstreckt (Fassungsgeschichte nicht geprüft). Fix: Begründung so fassen.

**3.6 `StmkRDG`, `## Nicht modelliert`, § 16a.** „Abgelaufen beziehungsweise nur geschichtlich“: Satz 1 wirkt fort (vor der Novelle 2009
anerkannte Organisationen gelten als anerkannt). Fix: so nennen.

**3.7 `StmkRDG.halbjahresraten`.** Fällt der 1. April oder 1. September auf Samstag, Sonntag oder Feiertag, ist eine Verschiebung weder
gerechnet noch genannt. Fix: unter „Nicht modelliert“ aufnehmen.

**3.8 `StmkRDG.genehmigungFiktiv`.** Ganze Monate unterscheiden den letzten Tag der Frist (Versagung noch möglich) nicht vom Tag danach;
`genehmigungFiktiv 6 false = true` gilt nur, wenn „6“ sechs abgelaufene Monate meint. Fix: Docstring und Kopf sagen „abgelaufene Monate“,
oder Daten als Eingabe.

**3.9 `NoeRDG` und Befund „Die Strafe ist nach oben und unten begrenzt“.** „nicht unter 500 Euro“ sieht von der außerordentlichen
Milderung (§ 20 VStG) ab. Fix: unter „Nicht modelliert“ nennen und den Befund auf „Strafrahmen des § 12 Abs 2“ begrenzen.

**3.10 `KtnRDG`, getilgte Verurteilungen.** lit c nennt keine Tilgung, das Modell hat kein Feld; die Folgen der Tilgung nach dem
Tilgungsgesetz sind nicht genannt. Fix: unter „Nicht modelliert“.

**3.11 `VbgBergfG.abs4Ausschluss`.** Am zehnten Jahrestag des Widerrufs verneint das Modell den Ausschluss. Nach der Zählung des § 32 Abs 2
AVG endet die Frist erst mit Ablauf dieses Tages, „noch nicht verstrichen“ wäre dann noch erfüllt. Der Kopf nennt die Lesart, aber nicht die
Gegenlesart. Fix: Gegenlesart nennen oder am Jahrestag den Ausschluss beibehalten (Satz, Befund und `frage_vbg_widerruf_zehn_jahre`
nachziehen).

**3.12 Docstrings weiter als der Satz.** `KtnRDG.ausschluss_durch_eine_verurteilung` („egal wo sie in der Liste steht“, bewiesen nur für den
Kopf `v :: vs`; Fix: Hypothese `v ∈ vs`). `NoeRDG.z5_allein_strafbar` („jeder der fünf Tatbestände allein“) und `entzug_z4_allein` zeigen je
einen.

**3.13 `NoeRDG.pflichtinhaltVollstaendig`, Kündigungsfrist.** Der Docstring sagt, andere Werte als ein Jahr regle der Wortlaut nicht; das
Modell ordnet für sie die Versagung an. Fix: als Lesart nennen, dass Z 7 genau ein Jahr verlangt, und den Halbsatz streichen.

## Klasse 4: kleinere Unschärfen

* `NoeRDG`, Befunde: `ersatz_rest` gibt es nicht (gemeint `ersatz_grenze`). Die Ersatzfreiheitsstrafe belegt `ersatzfreiheit_grenzen`,
  nicht `geldstrafe_grenzen`.
* Sätze, die nur eine Definition oder Konstante entfalten, stehen als Befund: `genehmigungZuVersagen_gdw`, `beitrag_wortlaut`,
  `stammbetrag_summe`.
* `StmkRDG`: § 11 Abs 1 passt den Betrag ab 1. 1. 2026 jährlich an; „12,00 Euro“ ist nicht der heute geltende Betrag. Im Befund sagen.
* `frage_vbg_verurteilung_nein`: „bei beschränkter Auskunft … bliebe die Frage offen“ ist falsch; dann entscheidet die Wertung, mit den
  Eingaben der Frage `ja`.
* `SbgBSFG`, Kopf: „§ 3 Z 2 und Z 3“ und „andere Gruppen“: § 3 Abs 1 hat nur Z 1 (Berg- und Schiführer) und Z 2 (Canyoningführer). Die
  Fragen sollten „Berg- und Schiführerbewilligung“ sagen, § 13 Abs 1 gilt nach seinem Eingang nur für Z 1.
* `SbgBSFG`, Befund zum Katalog: „macht eine nicht getilgte Verurteilung … nicht verlässlich“ um „und nicht beschränkt auskunftsfähige“
  ergänzen.
* `KtnBSFG`, Befunde: „Erteilung nur bei feststehenden Merkmalen (`genehmigung_ja_nur_wenn`)“ steht zweimal.
* `VbgBergfG`, `## Nicht modelliert`: § 35 (partieller Berufszugang) nennen.
* `frage_ktn_notarzt_gemeinde`: „Trägt die Gemeinden“ → „Tragen die Gemeinden“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Rechtsprechung Rettungsdienst | Abschnitte für NÖ und Steiermark mit den RIS-Kurztiteln neu geschrieben; Kärnten ohne Treffer. |
| 2.2 Bereichsbeauftragter (K-RDG) | Feld `bereichsbeauftragter`, Zitat vervollständigt, Beispiele auf beiden Seiten. |
| 2.3, 2.4 Befund Rettungsdienst | Neu gefasst; `genehmigungFiktiv` ist jetzt eine `Wertung` mit Eingabe zum Vertragsinhalt (mangelhaft: offen). |
| 2.5 Übergangsrecht Vorarlberg | §§ 47, 48 richtig beschrieben, § 35 genannt. |
| 2.6 Kärntner Lesartfall | Bei verneinter Wertung `nein` (`lesartfall_wertung_nein`). |
| 3.1, 3.2 Allsätze | `fehlt_merkmal_allgemein` über alle Pflichtfelder (Salzburg, Kärnten). |
| 3.3, 3.4 Nicht modelliert | § 14 Abs 1 und 3, § 32 S.BFG und die Anlage K-BSFG genannt. |
| 3.5 Wortlautfrage | Begründung neu gefasst. |
| 3.6, 3.7, 3.8 Steiermark | § 16a, Zahlungstermine und abgelaufene Monate genannt. |
| 3.9, 3.10 | § 20 VStG und Tilgung unter „Nicht modelliert“. |
| 3.11 Jahrestag (Vorarlberg) | Am zehnten Jahrestag jetzt offen; Frage auf den 2. März 2030 gestellt. |
| 3.12, 3.13 Docstrings | `v ∈ vs` statt Listenkopf; Docstrings auf den gezeigten Fall begrenzt; Kündigungsfrist als Lesart mit Satz. |
| Klasse 4 | Satznamen, Befundlisten, Betrag Steiermark, Fragetexte berichtigt. |

Zusätzliche Durchsicht nur der Lean-Sätze (Bergführer und Rettungsdienst): Die Funktionen für Salzburg und Kärnten heißen jetzt
`erteilungsfaehig` („darf nur erteilt werden, wenn“ gibt keinen Anspruch); Allsätze haben anwendende Beispiele; projektweit
doppelte Satznamen haben ein Gesetzeskürzel; ungelesene Konstante entfernt; aus Definitionen folgende Sätze sind in den Befunden
als ausgewiesen gekennzeichnet; Sätze über die eigene Rundung stehen nicht mehr als Befund.

## Nachprüfung vor dem PR (23. 12. 2026)

| Fund | Erledigung |
|---|---|
| Klasse 2, `StmkRDG.genehmigungFiktiv`: Nur der erste Versagungsgrund des § 4 Abs 3 Satz 3 führte zu `offen`, der zweite (offensichtlich nicht zu gewährleisten) ergab `ja`. | Behoben: Die Eingabe heißt `keinVersagungsgrund` und umfasst beide Gründe; Frage und Befund angepasst. |
| `StmkRDG`: § 3 Abs 5 (Rotes Kreuz gilt als anerkannt) fehlte unter „Nicht modelliert“. | Ergänzt. |
| `KtnRDG`: Fundstelle der Verordnung für 2026. | Ergänzt; die Beträge stehen nicht im konsolidierten Text des RIS. |
