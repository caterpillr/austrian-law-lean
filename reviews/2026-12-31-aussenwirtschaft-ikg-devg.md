# Review 2026-12-31: `IKG/Genehmigungspflicht.lean`, `DevG/Inlaender.lean`, `Fragen/Aussenwirtschaft.lean` (gegen den lokalen RIS-Text; kein Build, keine RIS-Abfrage)

## Funde (Klasse 1 falsches Ergebnis, 2 überzogen oder Bedingung fehlt, 3 Wortlaut/Docstring, 4 Stil)

- **1** · `IKG/Genehmigungspflicht.lean:tatbestand` (dazu `unternehmen_nicht_geregelt`, `## Lücke im Wortlaut`) · § 2 Abs 1 Z 3 stellt Zusatzbedingungen nur für § 1 Z 3 lit b, c und d auf; für lit a bleiben Z 1 und Z 2. § 6 Abs 3 Z 1 setzt den genehmigungspflichtigen „Erwerb des Unternehmens oder der Beteiligung“ voraus. · Lean: `.offen`, als Lücke ausgegeben. · Fix: `.unternehmen => .ja`, Gegenlesart nennen, „Befund Lücke“ streichen.
- **1** · `…:tatbestand`/`Fall.art` · § 1 Z 3 verbindet lit a bis d mit „oder“; ein Anteilserwerb kann zugleich beherrschenden Einfluss verschaffen (§ 1 Z 7: „auch wenn die Mindestanteile an den Stimmrechten gemäß den §§ 4 und 5 nicht erreicht sind“). · Lean: `art := .stimmrechte`, `[2000]`, `teil1 := false`, `beherrschend := .ja` ergibt `.nein`. · Fix: bei `.stimmrechte` `oder (mindestanteilErreicht …) f.beherrschend`, Satz mit diesem Beispiel.
- **1** · `…:genehmigungspflicht` (Docstring, `## Geltungsbeginn`: früher „offen“) · § 29 Abs 4: anwendbar nur, wo die Genehmigungspflicht nach dem Inkrafttreten entsteht; das frühere Recht ist nicht gelesen. · Lean: der Ausschlusszweig steht vor der Datumsprüfung; 24. 7. 2020 mit Kleinstunternehmen, ohne Anlage oder ohne Ausländer ergibt `.nein`. · Fix: Datum zuerst prüfen, Satz dazu.
- **2** · `…:niedrigsteSchwelle`/`Erwerb` · § 2 Abs 1 Z 3 lit a: ein Mindestanteil wird „erreicht oder überschritten“, also durch den Vorgang; § 4 nennt mehrere Stufen. · Lean prüft nur Summe ≥ niedrigste Stufe: Zuerwerb von 30 auf 31 Prozent ergibt `.ja`, die Stufen 25 (Teil 1) und 50 sind wirkungslos; offen bleibt, ob `gemeinsam` Bestand oder Erworbenes ist. Die genannte Gegenlesart („nur die höhere Schwelle“) ist nicht die naheliegende. · Fix: Vorbestand als Eingabe und Stufenübertritt prüfen, oder diese Lesart offen führen.
- **2** · `…:Fall` · § 2 Abs 1, § 1 Z 1, 3, 5: Zielunternehmen ist ein „österreichisches Unternehmen“ (Unternehmen nach UGB, Sitz oder Hauptverwaltung in Österreich); Direktinvestition auch mittelbar. · Kein Feld, keine ausgewiesene Annahme. · Fix: Feld oder `## Annahmen`.
- **2** · `…:sicherSumme`, `## Nicht modelliert` · § 5 Abs 3: Stimmrechtsvereinbarung oder deren Beendigung „gilt“ als Erreichen. · Ohne Eingabe antwortet das Modell in diesen Fällen `.nein`; „nicht modelliert“ wird zu „nicht pflichtig“. · Fix: Eingabe mit Voreinstellung `.offen` oder Wertung je Z 1 und Z 2.
- **2** · `…:Fremder.zugerechnet` · § 5 Abs 2 Z 1 bis 4 sind vier Merkmale, teils mit rechenbarer Schwelle (Z 1 bis 3). · Eine Sammelwertung; die Schwelle in Z 1 bis 3 (10 bzw. 25 Prozent) kommt im Modell nicht vor. · Fix: je Ziffer ein Feld oder als Annahme ausweisen.
- **2** · `DevG/Inlaender.lean:inlaender`, `## Lesarten` (Stichtag) · Z 11: „sich länger als drei Monate im Inland aufhalten“ lässt auch die Prognose (beabsichtigt länger) zu. · Lean sagt vor Ablauf hart `.nein`; die Gegenlesart ist nicht als solche benannt und an keinem Beispiel gezeigt. RS0054260 (zum früheren § 1 Abs 1 Z 9, gewöhnlicher Aufenthalt) lässt Umstände genügen, die auf längeren Aufenthalt schließen lassen. · Fix: vor Ablauf `.offen` bei entsprechender Absicht (Eingabe), Rechtssatz mit Fassungsvorbehalt.
- **2** · `DevG/Inlaender.lean` Kopf · `## Rechtsprechung` fehlt, obwohl zu § 1 Rechtssätze lokal vorliegen (RS0054246: Wohnsitz genügt ohne drei Monate; RS0054237: Doppelwohnsitz; VwGH 89/16/0020: Wohnsitzbegriff). · Fix: Abschnitt ergänzen, alte Gliederung (Z 9) kennzeichnen.
- **2** · `DevG/Inlaender.lean` Titel · Z 12 (Ausländer) ist nur zitiert, es gibt keine Definition und keinen Satz. · Fix: `auslaender := !inlaender` mit Satz, oder Z 12 aus dem Titel.
- **2** · `IKG` Titel „§§ 1 Z 2“, `## Lesarten` (Ausländische Person) · § 1 Z 2 ist nicht modelliert (nur `auslaendisch : Bool`); die genannte Eingabe `sitzAusserhalb` gibt es nicht; lit b ist Wortlaut, keine Lesart; lit a (ohne Unions-, EWR- oder Schweizer Bürgerschaft) fehlt in der Erklärung. · Fix: Absatz ersetzen („Eingabe `auslaendisch`“).
- **2** · `Fragen:frage_devg_inlaenderin` · Antwort „ab dem 12. April 2027“; bewiesen sind nur zwei Stichtage. · Fix: Allsatz über spätere Stichtage oder „am 12. April“; außerdem „Ja, ab …“ auf „Ab wann“ umformulieren.
- **3** · `DevG` `## Nicht modelliert` · Z 14 ist keine „Ausnahme für Drittstaaten“, sondern die Begriffsbestimmung „Drittstaat“. Beim Schlussteil fehlen Erwerbsgesellschaften und Niederlassungen. · Fix: berichtigen. Auch: `aufenthaltBeginn` meint einen am Stichtag noch andauernden, ununterbrochenen Aufenthalt; das so sagen.
- **3** · `IKG:Fall.beherrschend` · lit c meint Einfluss auf das Unternehmen, lit d (§ 2 Abs 1 Z 3 lit c) „auf diese Teile des Unternehmens“; der Docstring verweist für beide auf § 1 Z 7. `unbedenklich` klingt nach der Unbedenklichkeitsbescheinigung des § 9, meint aber § 2 Abs 1 Z 2. · Fix: Docstring, Umbenennung (`keinEntgegenstehen`).
- **3** · `Fragen:frage_ikg_kleinstunternehmen` · „Ein Start-up in Österreich aus einem Nicht-EU-Staat“ ist unverständlich (die Ausländereigenschaft betrifft den Investor). `frage_ikg_dreissig_prozent`: „vor dem Vollzug genehmigt“ (§ 7 Abs 7) ist nicht bewiesen und laut Modul nicht modelliert. · Fix: Satz streichen oder als Hinweis mit Fundstelle.
- **4** · `IKG:kleinst_grenze` und Sätze · Kein Fall, in dem nur die Bilanzsumme unter 2 Mio liegt (Mutant ohne `bilanzCent` überlebt); lit c, lit d, `unbedenklich = .nein`, `anlageTaetig = false`, `auslaendisch = false` ohne Satz. `schwellenTeil1`/`schwellenSonst` liest keine Funktion. · Fix: Sätze ergänzen.
- **4** · beide Module · `## Rechtsprechung` beim IKG fehlt (auch ein Satz „keine gefunden, Suche …“); im Commit stehen nur drei Dateien, ohne `stand/`, Importliste und Modultabelle (nicht Teil der semantischen Prüfung).

Ohne Befund: `kleinstunternehmen` (Grenzen, `<`, „oder“ inklusiv), Schwellen 1000/2500 inklusiv, § 5 Abs 1 Addition und Kleene-Trennung sicher/möglich, 25. 7. 2020 als Stichtag, Monatsrechnung des DevG (die Monatsende-Regel steht als Lesart da).

## Eigene Antworten (vor dem Lesen der Beweise)

- Fragen: 30 Prozent außerhalb Teil 1: ja (bei Erwerb von unter 25 Prozent aus). Start-up mit 8 Beschäftigten, 1,5 Mio Umsatz: nein. 4 + 6 Prozent bei Kontrolle: zusammen, 10 Prozent erreicht. Inländerin ab 11. 1. 2027: ab 12. 4. 2027 (Prognose-Lesart: früher).
- IKG: Teil 1 999 nein, 1000 ja; sonst 2499 nein, 2500 ja (jeweils ohne beherrschenden Einfluss). 9 Beschäftigte und 199 999 999 Cent: ausgenommen; 10: nicht; 200 000 000 Cent: nur ausgenommen, wenn die Bilanzsumme darunter liegt. 24. 7. 2020: IKG nicht anwendbar; 25. 7. 2020: anwendbar.
- DevG: 11. 4. 2027 nein, 12. 4. ja; Beginn 31. 1. 2027: 30. 4. nein, 1. 5. ja (ohne Wohnsitz).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 · Lücke bei lit a | Befund zurückgenommen: § 2 Abs 1 Z 3 nennt Zusatzbedingungen nur für lit b bis d; `tatbestand` gibt für `unternehmen` `ja` (Lesart mit Gegenlesart im Dateikopf; Satz `unternehmen_ohne_zusatzbedingung`). |
| 1 · nur eine Art je Fall | `Fall.arten : List Erwerbsart`, Kleene-Oder (`tatbestand`); Satz `zwei_arten_eine_reicht`, `beherrschend_allein`. |
| 1 · Ausschlüsse vor dem Datum | Datumsprüfung zuerst (`genehmigungspflicht`); Satz `ikg_geltungsbeginn_grenze` mit Kleinstunternehmen vor dem Stichtag. |
| 2 · Schwelle 30 auf 31 Prozent | Lesart im Dateikopf: gezählt werden die Anteile des einen Erwerbsvorgangs (OGH 1 Ob 87/26i); Gegenlesart benannt. |
| 2 · österreichisches Unternehmen | als Annahme im Dateikopf benannt („Annahme … nicht geprüft“). |
| 2 · § 5 Abs 3 nicht modelliert, Antwort `nein` | im Dateikopf und in `## Nicht modelliert`: die Antwort gilt nur ohne solche Vereinbarung. Eine Eingabe dafür fehlt (offen). |
| 2 · § 5 Abs 2 als Sammelwertung | `Fremder` mit vier Wertungen `z1` bis `z4`; Satz `zurechnung_vereinbarung`. Die Schwellen in Z 1 bis 3 sind Eingaben des Aufrufers (offen). |
| 2 · DevG Prognose-Lesart | im Dateikopf benannt, mit Gegenlesart und Beispiel (`inlaender_drei_monate_grenze`). |
| 2 · DevG `## Rechtsprechung` fehlt | offen: die Abfrage zu § 1 Z 11 hat der Reader nicht geliefert (`RIS-WANT.md` Punkt 2); RS-Nummern aus dem Bericht nicht übernommen, weil nicht gelesen. |
| 2 · DevG Z 12 im Titel | Titel auf Z 11 beschränkt; Z 12 als Verneinung im Dateikopf. |
| 2 · IKG-Kopf `sitzAusserhalb` | Kopf korrigiert (`auslaendisch`, Tatsache); § 1 Z 2 als nicht modelliert genannt. |
| 2 · Frage DevG „ab dem 12. April“ | Antwort auf die beiden Stichtage beschränkt („Andere Tage sind nicht nachgerechnet“). |
| 3 · Z 14 „Ausnahme für Drittstaaten“ | berichtigt: Z 14 ist die Begriffsbestimmung Drittstaat. |
| 3 · Docstrings, Fragetexte | Fragen umformuliert (Start-up, Investor aus Kanada, „vor dem Vollzug“ gestrichen). |
| 3 · Lit-Bezeichnungen | `lit a` bis `c` der Ziffer 3 = § 1 Z 3 lit b bis d, korrigiert im Kopf, in den Lesarten und in den Fragen. |
| 4 · Testlücken | Sätze `kleinst_grenze` (Bilanzsumme allein), `beherrschend_allein`, `zurechnung_vereinbarung`, `zwei_arten_eine_reicht`. |
| 4 · Commit ohne `stand/`, Importliste | im Integrationscommit nachgeholt (`stand/IKG-20011250.json`, `stand/DevG-2004-20003062.json`, `AustrianLawLean.lean`). |

## Zweite Runde (31. 12. 2026)

Eine weitere Prüfung fand, dass der schon gehaltene Anteil nicht zählte, die Stufen 25 und 50 Prozent wirkungslos waren und
1 Ob 87/26i verkehrt wiedergegeben war. Nach der Umarbeitung folgte eine neue unabhängige Gegenprüfung. Die Module heißen
jetzt `InvKG/Genehmigungspflicht.lean`, `DevG/Inlaender.lean` und `Fragen/Aussenwirtschaft.lean`.

### Erledigung

| Fund | Erledigt durch |
| --- | --- |
| Vorbestand zählt nicht; Stufen 25 und 50 wirkungslos (Klasse 1) | Feld `vorbestand`, Vergleich davor und danach in `ueberschreitet` |
| 1 Ob 87/26i verkehrt wiedergegeben; Frage zu getrennten Verträgen (Klasse 1 und 2) | Rechtsprechung neu gefasst, `frueher_vertrag_bleibt_frei`; Fragen neu |
| Mittelbarer Erwerb ergab `nein`; Übertragung innerhalb der Gruppe doppelt gezählt (Klasse 1) | Felder `neu` und `uebertraegt`, Sätze `mittelbarer_erwerb`, `konzerninterne_uebertragung` |
| § 5 Abs 3: sicheres `nein` (Klasse 2) | Eingabe `vereinbarungNeuOderBeendet`, Ergebnis dann `offen` |
| Fragen machen Wohnsitz statt Staatsangehörigkeit zum Merkmal (Klasse 2) | Fragen nennen die Staatsangehörigkeit |
| DevG: Prognose hart verneint; Geltung erst ab 2010 | `laengerErwartet` mit Ausgang `offen`; ab 1. Jänner 2004 |
| Widersprüchliche Eingaben mit sicherer Antwort (Klasse 3) | `offen` (Teil 1 ohne Anlage; Aufenthaltsbeginn nach dem Stichtag) |
| Wiedergabe des OGH zum späteren Vertrag (Klasse 4) | als Annahme des Berufungsgerichts bezeichnet |
| Abschnitte `## Rechtsprechung` (DevG) und `## Befunde` fehlen; Abkürzung InvKG; eine Wertung für zwei Merkmale | ergänzt, umbenannt, in zwei Wertungen geteilt |
| Lit a fest im Code (Klasse 3) | Lesart mit Gegenlesart im Dateikopf; bleibt so |

## Weitere Gegenprüfung

### Funde

1. Klasse 2 · Teil 1 sei in jedem Fall strenger: gilt nur bei gleichem Bestand, nicht für die Pflicht (Zurechnungsschwelle).
2. Klasse 2 · DevG-Suche: die neueste Justizentscheidung war falsch bezeichnet.
3. Klasse 3 · Frage zu 30 Prozent verallgemeinerte zu weit.
4. Klasse 3 · Frage zum DevG: „sicher ab 12. April“ hängt an der Monatslesart.
5. Klasse 3 · `frueher_vertrag_bleibt_frei` bewies nur die Schwelle, nicht die Pflicht.
6. Klasse 3 · Suche beim VfGH zu breit wiedergegeben.
7. Klasse 4 · Ausschlüsse, Unions- und Völkerrecht, leere Artenliste, Übertragungsprüfungen ohne Satz.
8. Klasse 4 · „Ausgewiesene Sätze“ nannte Definitionen.
9. Klasse 4 · Lit-a-Lesart ohne Gegenlesart im Docstring und ohne Unterschied im Satz.
10. Klasse 4 · „liegen beide darüber“, obwohl beide Werte genau auf der Grenze liegen.
11. Klasse 2 · `kurzer_aufenthalt_nein` nur für einen Tag; `ohne_zugang_keine_stufe` ohne Beispiel.
12. Klasse 4 · Gegenlesart Tage statt Monate ohne Zahl und Satz.
13. Klasse 3 · Befund zur geplanten Dauer klang, als beweise der Satz etwas über das Gesetz.

### Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Docstring und Befund eingeschränkt; Satz `teil1_nicht_immer_strenger`. |
| 2 | Rechtsprechung im DevG neu gefasst. |
| 3, 4 | Antworten auf den Beispielfall und die Monatslesart beschränkt. |
| 5 | Satz auf `genehmigungspflicht` umgestellt. |
| 6 | Auf das tatsächlich Gesuchte eingeschränkt. |
| 7 | Sätze `invkg_ausschluesse`, `entgegenstehen`, `unmoegliche_uebertragung_offen`, `unternehmen_ohne_zusatzbedingung`. |
| 8, 10 | Wortlaut berichtigt. |
| 9 | Gegenlesart bei `artWert`, Unterschied im Satz. |
| 11 | Allgemeiner Satz mit Beispiel; Beispiel ergänzt. |
| 12 | 90 Anwesenheitstage als Annahme genannt; Satz `tageslesart_unterschied`. |
| 13 | Befund als offene Frage des Wortlauts mit Modellausgang gefasst. |
