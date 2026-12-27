# Review: Straßengesetze Vorarlberg (20000752) und Kärnten (20000303), Restarbeit

Geprüft: `VbgStrG/{Erhaltung,Zustimmung}.lean`, `KtnStrG/{Rechte,Schutz}.lean`, `Fragen/StrassenVbgKtnRest.lean` und die geänderten
Zuordnungen „Nicht modelliert“. Zuerst Wortlaut und Fragen, dann die Module. Nichts gebaut, nichts geändert außer diesem Bericht.
Judikatur wiederholt: `LStG Krnt 2017 §57` 0 Treffer, `§2` 1 Treffer (wie angegeben); dazu `LStG Krnt 1991 §2` 30 Treffer (10 gezeigt).

## Funde

### 1. Klasse 1: `Fragen.frage_ktn_oeffentliches_gut`
**Behauptung:** Öffentliches Gut, „wird aber nur vom Nachbarn befahren“: „Nein“.
**Wortlaut:** § 2 Abs 3 Satz 2 fragt, ob das Grundstück „dem allgemeinen öffentlichen Verkehr“ dient, nicht wer tatsächlich fährt.
§ 2 Abs 1 lit a: ausdrücklich gewidmete Straßen sind öffentlich; § 2 Abs 6 lit a: die Öffentlichkeit endet erst mit der Auflassung.
§ 3 Abs 1 Z 6 lit a: Verbindungsstraßen dienen „vorwiegend zur Deckung des Verkehrsbedürfnisses eines beschränkten Kreises von Benützern“.
**Gegenbeispiel:** Der Weg ist durch Einreihungsverordnung Verbindungsstraße, faktisch fährt nur der Nachbar. Er ist öffentliche Straße.
Die Frage setzt „nur vom Nachbarn befahren“ stillschweigend mit `dientAllgemeinemVerkehr = false` gleich.
**Vorschlag:** In die Frage aufnehmen, dass die Straße nie durch Erklärung gewidmet wurde und kein allgemeiner Verkehr stattfindet (dann
trägt auch lit b Z 1 das Nein), oder die Antwort auf „Offen: es kommt auf die Widmung an“ ändern. Den Doc-Kommentar von
`oeffentlichesGutIstStrasse` um den Hinweis ergänzen, dass die Eingabe eine rechtliche Beurteilung ist, nicht die Zahl der Nutzer.

### 2. Klasse 2: `KtnStrG/Schutz.lean`, `## Befunde` zweiter Punkt und `gemeindestrasse_keine_aufforderungspflicht`
**Behauptung:** „Gemeindestraßen kennen keine Pflicht des Bürgermeisters zur Aufforderung auf Verlangen.“
**Wortlaut:** § 45 Abs 3 regelt nur Landes- und Eisenbahnzufahrtsstraßen; zu den anderen schweigt er. Der Satz beweist `some none`
(nicht geregelt), Überschrift und Satzname sagen „keine Pflicht“. Ob sich für andere Straßen aus Abs 1 eine Pflicht ergibt, ist damit
nicht entschieden.
**Vorschlag:** „§ 45 Abs 3 sagt zu Gemeinde- und Verbindungsstraßen nichts“; Satzname etwa `gemeindestrasse_abs3_schweigt`.

### 3. Klasse 2: Prüfblatt „no effect“ zu Kärnten § 1 (und fehlende Zuordnung)
**Wortlaut:** § 1 Abs 2: „jedoch sind der Neubau und die Umlegung einer nicht öffentlichen Straße, die in eine öffentliche Straße
einmünden soll, dem Bürgermeister … anzuzeigen“. Das ist eine Pflicht mit Voraussetzungen, und § 72 Abs 1 lit a stellt Verstöße gegen
§ 1 Abs 2 unter Strafe (bis 500 Euro). In den Modulen ist sie nirgends gerechnet; `KtnStrG.Strafen` sagt nur, der Inhalt sei nicht
modelliert.
**Vorschlag:** Kleine Funktion (nicht öffentlich, Neubau oder Umlegung, soll einmünden) oder ehrlich unter „Nicht modelliert“ führen.

### 4. Klasse 3: `VbgStrG/Erhaltung.lean`, `entschaedigungBau` (Parameter `vorkehrungenGetroffen`)
**Wortlaut:** § 38 Abs 6 Satz 2: „Wenn **solche** Vorkehrungen nicht getroffen werden“, also **geeignete** Vorkehrungen nach Satz 1, die
die Bewirtschaftung „in der bisher üblichen Weise“ sichern.
**Problem:** Name und Doc-Kommentar verlangen keine Eignung. Wer einen untauglichen Zaun oder eine unbrauchbare Zufahrt als „getroffen“
eingibt, erhält `.nein`, auch bei `unmoeglich = .ja`.
**Vorschlag:** `geeigneteVorkehrungenGetroffen` und ein Satz dazu im Doc-Kommentar.

### 5. Klasse 3: `VbgStrG/Erhaltung.lean`, `wiederherstellungNoetig`
**Wortlaut:** § 46 Abs 2 Satz 5: „Bei Maßnahmen nach Abs. 1 lit. a“ (höchstens 2 m, vorübergehend, Ablagerung auf der Straße nicht ohne
erhebliche Beeinträchtigung möglich).
**Problem:** Jedes `.material …` ergibt `some true`, etwa `.material 500 false false`, das keine Maßnahme nach lit a ist.
**Vorschlag:** Die Voraussetzungen wie in `VbgStrG.Pflichten.muessenDulden` prüfen (sonst `some none`) oder als Annahme nennen.

### 6. Klasse 3: `KtnStrG/Schutz.aufzuheben`, `KtnStrG/Rechte.dinglichesRecht`, `bindetNachUmreihung`, `kostenlosZuUeberlassen`
`aufzuheben` ist die Identität auf der Eingabe, `dinglichesRecht` eine Konstante, die beiden anderen geben die Eingabe zurück (AGENTS.md:
„eine Konstante und eine Identität sind kein Modell“). `VbgStrG/Erhaltung` begründet bei § 7 Abs 5 und § 38 Abs 5 gerade damit den
Verzicht. **Vorschlag:** Einheitlich behandeln: unter „Nicht modelliert“ führen oder mit einer weiteren Voraussetzung verbinden.

### 7. Klasse 3: `VbgStrG/Zustimmung`, `wirtschaft_nur_bei_beschraenkung` (Doc-Kommentar) und `uferausnahmeBewilligbar`
**Behauptung:** „Aus wirtschaftlichen Gründen gibt es keine Ausnahme am Bodenseeufer.“
**Wortlaut:** § 36 Abs 2 nennt „zur Ausübung der Berufsfischerei oder eines Gewerbes“, also durchaus wirtschaftliche Gründe.
**Vorschlag:** „‚Gründe der Wirtschaft‘ (§ 37) sind in § 36 Abs 2 nicht genannt; die Ausübung eines Gewerbes schon.“

### 8. Klasse 3: Zuordnungen „Nicht modelliert“
* `VbgStrG/Benuetzung`: `p64/abs2` steht als nicht modelliert, obwohl der Kopf sagt, die gleichgestellten Zustimmungen steckten in
  `altZustimmung`; `p64/abs3` ist jetzt in `Erhaltung.eigentumDesErhaltersNoetig` (`altGehsteig`) verwendet, ohne `@key`.
* `p64/abs4` bis `abs6`, `abs8`: „Übergangsbestimmung“ allein ist kein Grund (Stichtage und Fristen sind mit Eingaben darstellbar).
* `KtnStrG/Benuetzung` `p57/abs1` „Satz 1: Vereinbarungserfordernis“ nennt den Inhalt, keinen Grund.
* Prüfblatt: § 68 Vorarlberg ist nicht „no effect“ (Fortgeltung alter Mautgenehmigungen samt Widerrufspflicht); richtig wäre „außerhalb
  dieses Pakets“, § 58e ist nicht modelliert.

### 9. Klasse 4: `Fragen.frage_vbg_zufahrt_kauf`
„Nein“ gilt nur ohne Änderung: § 6 Abs 2 verlangt bei Änderungen der Zufahrt oder wesentlich geänderter Benutzung eine neuerliche
Zustimmung (`VbgStrG.Benuetzung.zufahrt`). **Vorschlag:** „…, solange Sie die Zufahrt nicht ändern und nicht wesentlich anders nutzen.“

### 10. Klasse 4: `Fragen.frage_vbg_wanderweg`
„Verweigern Sie besser innerhalb der ersten sechs Wochen“ rät zu etwas, das am 20. 4. 2026 laut Frage schon vorbei ist, und klingt nach
Auskunft. **Vorschlag:** Satz streichen.

### 11. Klasse 4: `VbgStrG/Zustimmung.beseitigungVerlangbar`
`some false` bei bestehender Zustimmung heißt nur „§ 6 Abs 3 gibt dann kein Recht“; § 5 Abs 3 (Abänderung ohne Entschädigung) bleibt.
Das sollte der Doc-Kommentar sagen.

### 12. Klasse 4: `KtnStrG/Schutz`, Befund zu § 50 Satz 3
„Dies gilt in gleicher Weise für überregionale Radverkehrswege“ folgt auf Satz 2 (Stacheldraht). Dass „Dies“ auch Satz 1 erfasst, ist
eine Lesart. **Vorschlag:** als solche nennen.

### 13. Klasse 4: `KtnStrG/Rechte`, `## Rechtsprechung`
Nur die Normbezeichnung 2017 ist für § 2 ausgewertet. Unter `LStG Krnt 1991 §2` (gleichartiger Text) stehen 30 Treffer, etwa VwGH
2010/06/0178 (zu lit b). **Vorschlag:** im Kopf sagen, dass die Rechtssätze zum Gesetz 1991 hier nicht ausgewertet sind.

## Ohne Befund

Fristen nach § 44 Abs 1 und § 33 Abs 6 samt Grenztagen; § 57 Abs 3 („nur … wenn“, Mängel vor offenen Wertungen, „oder“ in lit a);
§ 23 Abs 3 und 4; § 37 Abs 1; § 41 Abs 2; § 51 Abs 1 Satz 3 und Abs 4; § 54 Abs 2. Die übrigen Antworten der Fragen (Acker, Zaun,
Wanderweg „offen“, Beschränkung, Leitung, Beitrag, Mais) stimmen mit meiner vorab aus dem Wortlaut gebildeten Antwort überein.
Stichproben „no effect“: §§ 73, 74 Kärnten und § 67 Vorarlberg bestätigt; Kärnten § 1 und Vorarlberg § 68 nicht (Funde 3 und 8).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Frage `frage_ktn_oeffentliches_gut` nennt jetzt: nie durch Erklärung gewidmet, kein allgemeiner Verkehr. |
| 2 | Satz heißt `gemeindestrasse_abs3_schweigt`; Befund und Docstring sagen nur, dass Abs 3 schweigt. |
| 3 | § 1 Abs 2 ist in diesem Paket nicht berührt (Strafe in `KtnStrG.Strafen`); die Arbeitsnotiz wurde berichtigt. Offen für ein Folgepaket. |
| 4 | Parameter heißt `geeigneteVorkehrungenGetroffen`, Docstring nennt „solche“ Vorkehrungen. |
| 5 | `wiederherstellungNoetig` verlangt die Grenzen des § 46 Abs 1 lit a; Beispiel mit 201 cm. |
| 6 | `aufzuheben`, `dinglichesRecht`, `bindetNachUmreihung`, `kostenlosZuUeberlassen` entfernt und als nicht modelliert begründet; § 57 Abs 1 Satz 1 neu als `einrichtungErlaubt`. |
| 7 | Docstring berichtigt: die Wirtschaft als solche ist kein Grund, die Ausübung eines Gewerbes schon. |
| 8 | § 64 Abs 2 und 3 zugeordnet; übrige Gründe in `VbgStrG.Benuetzung` je Absatz benannt. |
| 9 | Zufahrtsfrage nennt „nichts Wesentliches geändert“. |
| 10 | Antwort zum Wanderweg nennt den sicheren letzten Tag statt eines Rats nach Fristablauf. |
| 11 | Docstring von `beseitigungVerlangbar` verweist auf § 5 Abs 3. |
| 12 | Anwendung von § 50 Satz 3 auf Satz 1 als Lesart gekennzeichnet. |
| 13 | 30 Treffer zu § 2 K-StrG 1991 nach öffentlichem Gut, Sonderbenützung, Abs 3 und 5 durchsucht; im Modulkopf vermerkt. |
