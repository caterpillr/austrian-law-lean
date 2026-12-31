# Review: KA-AZG und BäckAG, Ausbau (Überstunden, Nacht, Ruhen, Urlaubstag, Strafen)

**K1: 0 · K2: 7 · K3: 9 · K4: 5**

Geprüft: `KAAZG/Ausnahmen.lean`, `BaeckAG/Verwaltung.lean`, `Fragen/ArbeitBesondereBerufeAusbau.lean` und die geänderten Modulköpfe in `KAAZG/Arbeitszeit.lean` und `BaeckAG/Arbeitszeit.lean`. Die Fragen wurden zuerst ohne die Antworten und ohne den Code am Gesetzestext (Fassung 29. 12. 2026) beantwortet. Nicht gebaut; die Funde stammen aus dem Lesen der Definitionen. Strafbeträge, § 4 BäckAG, die Liste des § 20 BäckAG und die Ausnahmen für Jugendliche (§ 1 Abs 4) stimmen mit dem Text. Die Zitate aus VwGH 2010/11/0079 (RS X10, X11), 2007/11/0032 (X01), Ro 2014/11/0096 (J02) und OGH RS0121499 stimmen; die Abfrage „KA-AZG § 8“ (VwGH) ergibt wie angegeben 4 Treffer. Vor dem Merge sollten die K2-Funde behoben werden. Inoffiziell, keine Rechtsauskunft.

## K2 (falsches oder zu sicheres Ergebnis)

**K2-1 Frage zum Sonntagszuschlag und Befund in `BaeckAG/Verwaltung.lean`: Die Unterentlohnung ist strafbar.**
Antwort: „Nein, nicht nach diesem Gesetz“; Befund: „Ansprüche daraus bleiben bürgerlich-rechtlich.“ Gefragt ist, ob der Arbeitgeber bestraft werden kann. § 29 Abs 1 LSD-BG (NOR40237313, gelesen am 30. 12. 2026): Wer Arbeitnehmer beschäftigt, „ohne … zumindest das nach Gesetz, Verordnung oder Kollektivvertrag gebührende Entgelt … zu leisten, begeht … eine … Verwaltungsübertretung“. Der Zuschlag nach § 13 ist gesetzliches Entgelt.
Vorschlag: Antwort „Ja, möglicherweise: nicht nach dem BäckAG, aber als Unterentlohnung nach § 29 LSD-BG“ (Ausnahmen dort beachten); den Befund auf „§ 20 BäckAG nennt sie nicht“ beschränken.

**K2-2 `BaeckAG.zusatzruheFrist`: „vier Kalenderwochen“ als 28 Tage, danach sicheres `nein`.**
§ 8a Abs 5: „bis zum Ablauf von vier Kalenderwochen nach Ende des Durchrechnungszeitraumes“. Ende Dienstag, 3. 11. 2026, gewährt 2. 12.: Die Funktion sagt `some .nein`. Zählt man Kalenderwochen (Montag bis Sonntag) nach der laufenden Woche, reicht die Frist bis 6. 12. Die Lesart steht im Docstring, die Gegenlesart fehlt.
Vorschlag: zwischen Ende + 28 Tage und dem Sonntag der vierten folgenden Kalenderwoche `offen`.

**K2-3 `KAAZG.erfasst`: Der Personenkreis ist zu eng beschrieben.**
Docstring: Eingabe ist, ob die Person in einer Einrichtung arbeitet „und zu den Berufen des Abs 2 gehört“. Schlussteil des § 1 Abs 1: „als Angehörige von Gesundheitsberufen tätig sind **oder deren Tätigkeit sonst zur Aufrechterhaltung des Betriebes ununterbrochen erforderlich ist**“. Wer dem Docstring folgt, bekommt für solches Personal `false`.
Vorschlag: Docstring, `@nicht-modelliert p1/abs1` und `p1/abs2` sowie den Parameternamen um die zweite Gruppe ergänzen.

**K2-4 Frage „Spital des Landes“: sicheres „Nein“.**
§ 5 Abs 5 stellt auf das „Dienstverhältnis zu einer Gebietskörperschaft“ ab, nicht darauf, wem das Spital gehört. Wer bei der Betriebsgesellschaft eines Landesspitals angestellt ist, fällt unter § 5 Abs 1 bis 4.
Vorschlag: „Das hängt davon ab, bei wem Sie angestellt sind. Nein, wenn Ihr Dienstverhältnis zum Land besteht …“, mit „Das ist offen“ am Anfang; oder die Frage auf Landesbedienstete stellen.

**K2-5 `KAAZG.widerrufWirksam`: Die Schriftform fehlt.**
§ 11b Abs 1: „kann … **schriftlich** widerrufen werden“. Die Funktion hat keine Eingabe dafür und gibt auch für einen mündlichen Widerruf `.ja`. Die Frage nennt die Schriftform nicht und antwortet „Ja“.
Vorschlag: Eingabe `schriftlich`; in der Frage „Sie widerrufen es schriftlich“.

**K2-6 `BaeckAG.feiertagsEntgelt`: Feiertag am Sonntag.**
§ 14 Abs 7: „Fällt ein Feiertag auf einen Sonntag, so sind die §§ 9 bis 13 anzuwenden.“ Dann gibt es keine Feiertagsruhe und kein zusätzliches Arbeitsentgelt nach § 16 Abs 4, sondern den Sonntagszuschlag. Die Funktion kennt den Tag nicht und addiert `arbeitsCent` auch dann (z. B. Allerheiligen 2026). Die entsprechende ARG-Funktion unterscheidet das.
Vorschlag: Datum oder `sonntag : Bool` als Eingabe.

**K2-7 `KAAZG.ruheVerlaengerungPflicht`: `.nein` über 13 Stunden.**
Der Name fragt nach der Pflicht zur Verlängerung der Ruhe. Für 1500 Minuten kommt `.nein`, obwohl § 7 Abs 3 nach verlängerten Diensten eine Verlängerung um mindestens elf Stunden verlangt. Nur § 7 Abs 2 greift nicht.
Vorschlag: eigener Ausgang „nicht Abs 2“ bzw. `offen`, oder Name und Docstring auf Abs 2 beschränken und auf `ruheNachVerlaengertemDienst` verweisen.

## K3 (fehlende Voraussetzung oder zu weite Aussage)

**K3-1 `KAAZG.aussergewoehnlich`: „außergewöhnlich“ wird nicht geprüft.**
§ 8 Abs 1: „In **außergewöhnlichen und** unvorhersehbaren Fällen“. Eingabe ist nur `unvorhersehbar`; `aussergewoehnlich true false false .ja .nein = .ja`. Der zitierte RS X10 verlangt ebenfalls Ereignisse außerhalb des gewöhnlichen Betriebsablaufs.
Vorschlag: eigene Wertung je Merkmal.

**K3-2 `BaeckAG.schichtFeiertagsruhe`: sechs Stunden Ruhe ergeben `some true`.**
Beispiel im Modul: Ruhe von 6 bis 12 Uhr mit Vereinbarung. § 14 Abs 1 verlangt „mindestens 24 Stunden“; § 14 Abs 5 regelt spätesten Beginn und frühestes Ende. Ob Abs 5 die Mindestdauer verdrängt, sagt der Text nicht ausdrücklich; die Funktion entscheidet es ohne Hinweis.
Vorschlag: Lesart nennen und unter 24 Stunden `offen`, oder den Ergebnisnamen auf „Grenzen des Abs 5 eingehalten“ einschränken.

**K3-3 `BaeckAG.sonntagsregelnGelten`: gewöhnlicher Sonntag ergibt `some false`.**
Die Funktion prüft „Feiertag und Sonntag“. Für den 8. 11. 2026 sagt sie, die Sonntagsregeln gelten nicht.
Vorschlag: umbenennen (etwa `feiertagWirdSonntag`) oder nur für Feiertage ein Ergebnis geben.

**K3-4 `KAAZG.heranziehungSperre`, `KAAZG.zuschlagGenuegt`: § 5 Abs 5 fehlt.**
„Abs. 1 bis 4 gelten nicht“ für Bedienstete einer Gebietskörperschaft. `ueberstunde` beachtet das, diese beiden geben auch für sie `.nein` bzw. `false`. Der Modulkopf setzt nur `erfasst` voraus (§ 1), nicht Abs 5.
Vorschlag: Eingabe oder ausdrückliche Annahme.

**K3-5 `BaeckAG.urlaubstagVerlauf`: Arbeit ohne Ersuchen ergibt `.urlaub`.**
`urlaubstagVerlauf false true = .urlaub` („Urlaub wie bekannt gegeben“), obwohl gearbeitet wurde. § 14a Abs 2 regelt nur den Verzicht auf Ersuchen.
Vorschlag: Ausgang „nicht geregelt“.

**K3-6 `BaeckAG.urlaubstagAngekuendigt`: Die Schriftform fehlt.**
§ 14a Abs 1: „spätestens drei Monate im Vorhinein **schriftlich** bekannt zu geben“. Eine mündliche Ankündigung ergibt `.ja`.
Vorschlag: Eingabe oder ausgewiesene Annahme im Docstring.

**K3-7 `BaeckAG.freizeitAnspruch`: offene Rechtzeitigkeit wird zu `Bool`.**
`freizeitRechtzeitig` gibt eine `Wertung` (auch `offen`), `freizeitAnspruch` verlangt `rechtzeitig : Bool`; `false` ergibt `.nein`.
Vorschlag: `rechtzeitig : Wertung` und mit `Wertung.und` verknüpfen.

**K3-8 `KAAZG.ausgleichsruheRechtzeitig`, `pausenErsatzRechtzeitig`: Ruhe am Arbeitstag ergibt `.nein`.**
Die Ruhe nach einem Frühdienst beginnt am selben Kalendertag. Ob eine gleich anschließend verlängerte Ruhe „innerhalb der nächsten zehn Kalendertage“ liegt, sagt der Text nicht.
Vorschlag: Tag gleich Arbeitstag `offen`, oder festlegen und sagen, welcher Tag `gewaehrt` ist.

**K3-9 `BaeckAG.ruhepause`: arbeitsbedingte Unterbrechungen.**
§ 6 Abs 2: „Arbeitsbedingte Unterbrechungen und Arbeitsunterbrechungen, die kürzer als eine Viertelstunde dauern, gelten nicht als Ruhepausen.“ Nach der naheliegenden Lesart zählt eine arbeitsbedingte Unterbrechung nie. `ruhepause [45] = .eingehalten` unabhängig vom Grund; der Docstring nennt nur die 15 Minuten.
Vorschlag: als Annahme nennen (Eingabe enthält nur nicht arbeitsbedingte Unterbrechungen) oder als Feld führen.

## K4 (Text, kleinere Unschärfen)

**K4-1 `KAAZG.strafeP12`:** `_u` wird nicht gelesen; „für alle sechs Übertretungen derselbe“ hat keinen Satz (`strafeP12 t u … = strafeP12 t v …`).

**K4-2 `KAAZG.widerruf_frueher`:** „wirkt ein Widerruf, so wirkt jeder frühere“; der Satz verlangt, dass der frühere ab 1. 1. 2015 liegt.

**K4-3 `BaeckAG.bezahltePausenMin`:** Für 10 Minuten kommen 10 bezahlte Minuten heraus, obwohl das nach Abs 2 keine Ruhepause ist. „Von einer Ruhepause (mindestens 30 Minuten)“ als Annahme nennen.

**K4-4 Frage zur Untersuchung ab 50:** „im Nachtdienst“ allein genügt nicht; § 5b Abs 2 verlangt regelmäßige Arbeit oder mindestens 30 Nächte mit drei Stunden. In der Antwort ergänzen.

**K4-5 Ausnahme von der Pausenaufzeichnung:** § 11 Abs 3 KA-AZG und § 19 Abs 2 BäckAG befreien unter Bedingungen von der Aufzeichnung der Ruhepausen. Das ist eine prüfbare Regel, die die Strafbarkeit berührt; in den Listen „Nicht modelliert“ steht dafür keine Begründung.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K2-1 Sonntagszuschlag | Frage beantwortet jetzt mit Ja (§ 29 Abs 1 LSD-BG, im RIS geprüft, `NOR40237313`); Befund ohne „bleiben bürgerlich-rechtlich“ |
| K2-2 vier Kalenderwochen | `BaeckAG.zusatzruheFrist` rechnet beide Lesarten, dazwischen `offen` |
| K2-3 § 1 Abs 1 | Docstring und Zuordnung nennen die Tätigkeit zur Aufrechterhaltung des Betriebes |
| K2-4 „Spital des Landes“ | Frage stellt auf das Dienstverhältnis zum Land ab |
| K2-5 Schriftform des Widerrufs | Eingabe `schriftlich` bei `KAAZG.widerrufWirksam`, Frage ergänzt |
| K2-6 Feiertag am Sonntag | `BaeckAG.feiertagsEntgelt` gibt dann `none` |
| K2-7 über 13 Stunden | `KAAZG.ruheVerlaengerungPflicht` gibt `offen` |
| K3-1 | eigene Eingabe für den außergewöhnlichen Fall |
| K3-2 | `BaeckAG.schichtFeiertagsruhe` unter 24 Stunden `offen` |
| K3-3 | `BaeckAG.sonntagsregelnGelten` außerhalb von Feiertagen `none` |
| K3-4 | `zuschlagGenuegt`, `heranziehungSperre` mit § 5 Abs 5 |
| K3-5 | Ergebnis `nichtGeregelt` |
| K3-6 | Eingabe `schriftlich` |
| K3-7 | `freizeitAnspruch` übernimmt die Wertung |
| K3-8 | Ruhe am Arbeitstag selbst `offen` |
| K3-9 | Docstring: nur nicht arbeitsbedingte Unterbrechungen |
| K4-1 | Satz `strafe_unabhaengig_von_der_ziffer` |
| K4-2 | Docstring von `widerruf_frueher` nennt den 1. 1. 2015 |
| K4-3 | `bezahltePausenMin` unter 15 Minuten `none` |
| K4-4 | Frage nennt die 30 Nächte |
| K4-5 | § 11 Abs 3 KA-AZG und § 19 Abs 2 BäckAG als `pausenAufzeichnungEntfaellt` modelliert |
