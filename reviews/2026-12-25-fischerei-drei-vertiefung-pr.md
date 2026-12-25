# Review: Fischereigesetze Tirol, Kärnten, Salzburg (Gastkarte, Eignung, Entziehung, Abgaben, Strafen)

Stand 25. Dezember 2026. Geprüft: `TirFischG/Gastkarte.lean`, `KtnFischG/Eignung.lean`, `SbgFischG/Eignung.lean`,
`Fragen/FischereiVertiefung.lean` und die Kopfänderungen der drei `Fischkarte.lean`, gegen die zwischengespeicherten
Normtexte. Ohne RIS-Abfragen und ohne Bau.

Ergebnis: Kein Fund der Klasse 1. Die 14 Tage in Tirol, die offenen letzten Tage der Wochen- und Vierwochenkarten, die
24 Stunden in Salzburg, das Zehnjahresfenster in Kärnten, das Fünfjahresfenster 1998 bis 2002, die Meldefrist am
28. Jänner, die Beträge und Strafrahmen stimmen mit den Texten überein. Die Zitate in „…“ stehen wörtlich in den
zwischengespeicherten Texten.

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2 (Widerspruch, unehrlicher Typ)

### 2.1 `KtnFischG/Eignung.lean`, `erwerbGesperrt` und `gastWeitergabeW`: Entziehung ohne Ende nicht darstellbar

§ 29 nennt keine Dauer für die Entziehung mit Bescheid. `entzogenBis : Option Datum` kennt nur „letzter Tag“ oder `none`
(„nicht entzogen“). Wer ohne Befristung entzogen hat, kann nur `none` eingeben und bekommt `erwerbGesperrt = some false`
und `gastWeitergabeW = ja`. Behebung: eigener Typ (`keine`, `bis d`, `ohneEnde`), `ohneEnde` sperrt; Beispiel und Satz dazu.
Auch der Beginn fehlt (ein Tag vor der Entziehung gilt als gesperrt): als Annahme „am `tag` bereits wirksam“ nennen.

## Klasse 3 (fehlende Prüfung)

### 3.1 `TirFischG/Gastkarte.lean`, `gastAusgabe`: Verlust nach § 62 Abs 5 fehlt

§ 62 Abs 5 spricht den Verlust der Fähigkeit aus, „eine Tiroler Fischerkarte oder Gastfischerkarte zu erlangen“. Für eine
Person mit diesem Ausspruch liefert `gastAusgabe geb tag ja = ja`. `TirFischG/Versagung.lean` (`litB`) rechnet den Verlust,
aber nur für die Fischerkarte; der Verweis unter „Nicht modelliert“ führt für die Gastkarte ins Leere. Behebung: Parameter
`verlust : Option Verlust`, `und (nicht (litB verlust tag))` in `gastAusgabe`, Beispiel mit laufendem und abgelaufenem Verlust.

### 3.2 `KtnFischG/Eignung.lean`, `gastWeitergabeW`: Entziehung vor dem 23. September 2022 ergibt `ja`

`erwerbGesperrt` gibt dort `none` (nicht verglichen), `gastWeitergabeW` behandelt `none` wie „nicht gesperrt“. Behebung:
Ist eine Entziehung eingegeben und `erwerbGesperrt = none`, dann `offen`.

### 3.3 `SbgFischG/Eignung.lean`: Sperre des § 20 Abs 1 für Gastkarten fehlt

„Personen, denen die Jahresfischerkarte entzogen worden ist, können für die Dauer der Entziehung keine gültige Fischerkarte
erwerben.“ Das trifft auch die Gastfischerkarten. Keine Funktion bildet es ab, und „Nicht modelliert“ nennt es nicht
(`Jahreskarte.entzogen` betrifft nur die Jahreskarte). Behebung: Funktion zur Erwerbssperre (mit Stichtag und Entziehung ohne
bekanntes Ende wie in 2.1) oder ausdrücklich unter „Nicht modelliert“ und im Doc-Kommentar von `gastAlterErfuellt`.

## Klasse 4 (Text)

### 4.1 `Fragen/FischereiVertiefung.lean`

* `frage_kaernten_abgabe`: Die Antwort beginnt nicht mit Ja, Nein oder Offen. Behebung: Frage „Kostet die Kärntner
  Jahresfischerkartenabgabe 2026 noch die 39 Euro aus dem Gesetz?“, Antwort „Nein, in Kärnten 43 Euro …“.
* `frage_kaernten_randjahr`: Weder Frage noch Antwort nennen das Land. Behebung: „… und ich 2026 in Kärnten beantrage?“.

### 4.2 Befunde und Modultabelle stützen sich auf bloße Entfaltungen

`tageskarte_gdw`, `teichkarte_gdw`, `kostenersatz_grenze`, `neueKarte_jahre` (Salzburg), `gastGueltig_gdw` (Tirol) und
`abgaben_verordnung` (Kärnten) entfalten nur die Definition (ebenso `antrittZulaessig_gdw`). Behebung: im Doc-Kommentar als
„ausgewiesen: entfaltet die Definition“ kennzeichnen und in `## Befunde` und `-- Modultabelle:` nicht als Schlüsselsatz führen
oder durch Sätze mit eigener Aussage ersetzen (etwa `gastSbg_ab_zwoelf_nicht_pruefung`, `keinesfallsVerlaesslich_litB`,
`begleitfischen_geburtstag`).

### 4.3 `TirFischG/Gastkarte.lean`, Abschnitt „Geltungsbeginn“: § 65 Abs 6

Nur der zweite Satz („Ab 1. Jänner 2024 …“) nennt die Tiroler Fischerkarte. Satz 1 betrifft den Nachweis „im Sinn des § 16
Abs. 3“, auf den § 31 Abs 2 lit b verweist. „Betrifft die Tiroler Fischerkarte, nicht die Gastfischerkarte“ ist damit nicht
belegt. Behebung: „Ob Satz 1 (bis 2023) auch die Glaubhaftmachung nach § 31 Abs 2 lit b erfasst, ist offen; sie ist eine
Wertung (`glaubhaft`).“

### 4.4 `KtnFischG/Eignung.lean`, `jahresabgabeCent` und `gastabgabeCent`: Jahr 2027

§ 28 Abs 5 erlaubt eine neue Verordnung mit Beginn eines Kalenderjahres; am 25. Dezember 2026 ist sie für 2027 noch möglich.
2027 gibt dennoch einen festen Betrag, 2028 `none`. Behebung: nur 2024 bis 2026, oder im Kopf sagen, dass 2027 den Stand vom
25. Dezember 2026 fortschreibt und eine bis Jahresende kundgemachte Verordnung nicht berücksichtigt ist.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Typ `Entziehung` (`keine`, `bis`, `ohneEnde`); `ohneEnde` sperrt; Satz `erwerbGesperrt_ohneEnde`; Annahme „bereits wirksam“ im Doc. |
| 3.1 | `gastAusgabe` nimmt `verlust` (§ 62 Abs 5, `litB`); Satz `gastAusgabe_verlust`. |
| 3.2 | `gastWeitergabeW` ist bei eingegebener Entziehung vor dem 23. September 2022 `offen`. |
| 3.3 | `gastErwerbSbg` mit Satz `gastErwerbSbg_entzogen`; `gastAlterErfuellt` verweist darauf. |
| 4.1 | Beide Fragen umformuliert (Nein vorangestellt, Land genannt). |
| 4.2 | Entfaltungen als ausgewiesen gekennzeichnet; Modultabellen nennen andere Sätze. |
| 4.3 | Abschnitt Geltungsbeginn: erster Satz des § 65 Abs 6 als offen beschrieben. |
| 4.4 | Abgaben nur 2024 bis 2026, 2027 `none`. |
