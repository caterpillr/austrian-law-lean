# Review Thema L: Entscheidungsbäume Beschuldigt oder Opfer

Stand: Branch `baum-l`, Commit `74a5b7695`, gegen `origin/main`. Geprüft am 30. Dezember 2026.

Gelesen: die 26 Bilder (`site/dot/{vorstrafe,selbstanzeige,opfer}-*.dot`, als Text), die vier Seiten, `TilgG/DiagrammTilgung`, die
Vergleichssätze von `FinStrG/DiagrammSelbstanzeige` und `StPO/DiagrammOpfer`, Teile von `TilgG/Tilgungsfrist`, `TilgG/Auskunft`,
`FinStrG/Verjaehrung`, die Änderung an `TilgG/Anschluss` und `CORRECTIONS.md`. Normtexte selbst aus dem RIS geholt: TilgG §§ 1
bis 7 und 9, StRegG § 10, StGB §§ 21, 84, 85, 201 bis 207b, JGG §§ 12, 13, 19, FinStrG §§ 8, 14, 29, 30a, 31, 33, 34, 49 bis 51b,
53, 58, BAO §§ 139, 201, 202, 207 bis 209a, 212, StPO §§ 65 bis 70, 87, 158, 172, 177, 194 bis 196, 265, 366 bis 373b, 381, 491,
VOG §§ 1 bis 10, 12, 14, 14b, 16, SPG § 38a, EO §§ 382b bis 382h und 387, ABGB §§ 211, 1489, 1497, ZPO § 73b; dazu die vom Autor
geholten Texte für StGB §§ 43, 43a, 48, VStG § 55, FinStrG §§ 30, 186 und StRegG § 2.

Fassungen: 99 Paragraphen zum 30. 12. 2026 und zum 1. 1. 2027 verglichen, alle wortgleich. 13 weitere (StPO §§ 87, 158, 194, 491,
StGB §§ 84, 85, VOG §§ 4a, 12, 14, 14a, ZPO § 73b, FinStrG §§ 21, 22) nur zum 1. 1. 2027 geholt.

Rechtsprechung: OGH 9 Ob 90/24m (Begründung ganz), BVwG W261 2343459-1 (nur die Stellen zur Frist), sonst nur Rechtssätze
(RS0041512, RS0034528, RS0034631, RS0029306, VwGH 91/01/0026).

Nichts an Lean, Seiten oder Bildern geändert, kein Lean-Lauf, kein Bau. Die Bilder nicht als Grafik angesehen.

**Ergebnis: 13 × K1, 22 × K2, 12 × K3.**

K1 = falsche Aussage oder falscher Schluss. K2 = zu weit, ungedeckt oder irreführend. K3 = klein.

## K1

### 1. Vorstrafe: Unterbringung ohne Schuldspruch endet bei „Keine Vorstrafe“

`vorstrafe-eingang.dot`, Frage `gericht`, Kasten `k-keine`.

„Hat ein Strafgericht Sie schuldig gesprochen?“ Nein: „Keine Vorstrafe nach dem Tilgungsgesetz.“

Es gilt: § 1 Abs 6 TilgG (`NOR40270719`): „Unter Verurteilungen sind in diesem Bundesgesetz auch Urteile zu verstehen, mit denen die
strafrechtliche Unterbringung in einem forensisch-therapeutischen Zentrum nach § 21 Abs. 1 des Strafgesetzbuches angeordnet wird.“
§ 21 Abs 1 StGB (`NOR40250127`) trifft Personen, die „nur deshalb nicht bestraft werden“ können, weil sie zurechnungsunfähig waren.
Sie sind nicht schuldig gesprochen.

Schaden: Wer so ein Urteil hat, hält sich für nicht vorbestraft und verneint in Verfahren, in denen die Angabepflicht gilt.

Vorschlag: „Hat ein Strafgericht Sie schuldig gesprochen oder Ihre Unterbringung angeordnet?“ Modell: Feld-Kommentar genügt.

### 2. Vorstrafe: Unterbringung neben einer Strafe (§ 21 Abs 2) wird wie § 21 Abs 1 behandelt

`vorstrafe-dauer.dot` (`unterbr`, `k-15u`), `vorstrafe-beschraenkung.dot` (`bisdrei`, `k-sofort`), `vorstrafe-mehrere.dot`
(`eigen`, `k-eigen`), `vorstrafe-bescheinigung.dot` (`mehrereo`).

Die Fragen sagen nur „Unterbringung“. Folge: „15 Jahre ab Fristbeginn. Die Unterbringung wird für sich getilgt.“ und in Bild 6
„Steht nicht in der normalen Bescheinigung, ab Rechtskraft.“

Es gilt: § 3 Abs 1 Z 4, § 4 Abs 4 und § 6 Abs 2 Z 3 nennen nur die Unterbringung „nach § 21 Abs. 1“. Bei § 21 Abs 2 StGB wird die
Unterbringung „zugleich mit der Verhängung der Strafe“ angeordnet. Dann zählt die Strafe.

Schaden: Jemand mit vier Jahren Haft und Unterbringung liest in Bild 6, das Urteil stehe nicht in der Bescheinigung, und verschweigt es.

Vorschlag: überall „Unterbringung ohne Strafe (weil zurechnungsunfähig)?“, dazu auf der Seite: „Mit Strafe zählt die Strafe.“
Modell: `Verurteilung.unterbringung` ist schon als § 21 Abs 1 beschrieben, nicht ändern.

### 3. Vorstrafe: Urteile vor dem 1. Juni 2009 bekommen falsch „nie“ oder die doppelte Frist

`vorstrafe-eingang.dot` (`nie`, `k-nie`), `vorstrafe-dauer.dot` (`sex`, `k-doppelt`, `k-halb`), `vorstrafe-mehrere.dot` (`eigen`).

Kein Bild und keine Seite fragt, wann das Urteil erging.

Es gilt: § 9 Abs 1g TilgG (`NOR40272234`): „§§ 4, 4a und 5 Abs. 2 gelten für alle Verurteilungen, die nach dem Inkrafttreten des
Bundesgesetzes BGBl. I Nr. 40/2009 ausgesprochen werden.“ Das war der 1. Juni 2009.

Schaden: Wer 2005 zu sechs Jahren verurteilt wurde, liest „Wird nicht getilgt“ und gibt ein Leben lang an, was getilgt sein kann.

Vorschlag: erste Frage in Bild 1 und 3: „Urteil ab 1. Juni 2009?“ Sonst: „Offen: Für ältere Urteile gelten die Sonderregeln für
Sexualstraftaten nicht. Beraten lassen.“ Modell: ändern (Urteilsdatum fehlt in `untilgbar`, `verlaengerungAktiv`, `eigenstaendig`).

### 4. Vorstrafe: Verjährte oder als vollzogen geltende Strafe gilt als „nicht erledigt“

`vorstrafe-beginn.dot`, Frage `erledigt`, Kasten `k-nochnicht`.

„Ist jede Strafe erledigt: bezahlt, verbüßt oder nachgesehen …?“ Nein: „Die Frist läuft noch nicht. … Bis dahin ist nichts getilgt.“

Es gilt: § 2 Abs 1 TilgG (`NOR12029049`): „vollzogen sind, als vollzogen gelten, nachgesehen worden sind oder nicht mehr vollzogen
werden dürfen.“

Schaden: Wer eine nie bezahlte, längst verjährte Geldstrafe hat oder sie durch gemeinnützige Leistung abgearbeitet hat, hält die
Verurteilung für ewig ungetilgt. Er oder sie bewirbt sich nicht oder gibt sie ohne Pflicht an.

Vorschlag: „… bezahlt, verbüßt, nachgesehen, abgearbeitet oder wegen Verjährung nicht mehr vollstreckbar?“ Modell: richtig
(`Vollzug.beendetIm`).

### 5. Vorstrafe: §§ 205 und 205a fehlen in den Wörtern der Deliktfrage

`vorstrafe-dauer.dot`, Frage `liste`, Kasten `k-halb`.

„War es Vergewaltigung, geschlechtliche Nötigung, Missbrauch von Kindern oder Jugendlichen, sexueller Übergriff oder
Missbrauchsmaterial (§§ 201 bis 207b)?“ Nein: „Um die Hälfte länger.“

Es gilt: § 4a Abs 1 nennt „§§ 201, 202, 205, 205a, 206, 207, 207a oder 207b“. § 205 StGB heißt „Sexueller Missbrauch einer
wehrlosen oder psychisch beeinträchtigten Person“, § 205a „Verletzung der sexuellen Selbstbestimmung“. Keines der Wörter im Bild
passt darauf; „sexueller Übergriff“ ist keine Überschrift. §§ 203 und 204 gibt es nicht mehr (RIS: „Nichts gefunden“).

Schaden: Nach § 205 Verurteilte antworten „nein“, rechnen 1,5-fach statt doppelt und verneinen Jahre zu früh.

Vorschlag: die acht Überschriften Wort für Wort mit ihrer Nummer. Modell: nichts ändern.

### 6. Vorstrafe: Bei Jugendlichen ist die Grundfrist nicht „nach Haftdauer“

`vorstrafe-dauer.dot`, Kästen `k-doppelt`, `k-halb`.

„Grundfrist: nach Haftdauer, bei Unterbringung 15.“ und „statt 5, 10 oder 15 Jahre“.

Es gilt: § 3 Abs 1 Z 2: fünf Jahre auch, „wenn er außer im Falle der Z 1 nur wegen Jugendstraftaten verurteilt worden ist“. Das
Modell rechnet so (`grundfristJahre` mit `nurJugend`), der Branch hat das selbst berichtigt (`CORRECTIONS.md`). Die Jugendfrage
`nurj` kommt aber erst nach der Sexualfrage.

Schaden: Jugendliche mit zwei Jahren Haft rechnen 20 statt 10 Jahre.

Vorschlag: in beide Kästen: „Taten nur mit 14 bis 17: Grundfrist 5 Jahre, gleich wie hoch die Strafe ist.“

### 7. Selbstanzeige: „derselben Abgabe“ statt „desselben Abgabenanspruches“

`selbstanzeige-zu-spaet.dot`, Frage `zweite`, Kasten `k-zweit`.

„Schon einmal Selbstanzeige zu derselben Abgabe?“ Ja: „Keine Straffreiheit: Zur selben Abgabe wirkt nur die erste Selbstanzeige.“

Es gilt: § 29 Abs 3 lit d FinStrG (`NOR40218770`): „bereits einmal hinsichtlich desselben Abgabenanspruches, ausgenommen
Vorauszahlungen“. Ein Anspruch ist eine Abgabe für einen Zeitraum oder Vorgang.

Schaden: Wer für die Einkommensteuer 2022 schon angezeigt hat, erstattet für 2024 keine Selbstanzeige mehr und wird bestraft.

Vorschlag: „Schon einmal Selbstanzeige für genau diesen Betrag (gleiche Abgabe und gleiches Jahr oder gleicher Zeitraum)?“
Modell: nichts ändern.

### 8. Selbstanzeige: Versäumte Meldung, Aufzeichnung und Beleg verjähren in einem Jahr, nicht in drei

`selbstanzeige-verjaehrung.dot`, Frage `fow`, Kasten `k-v3`.

„Bloße Ordnungswidrigkeit wie verspätet gezahlte Selbstberechnung, versäumte Meldung oder Aufzeichnung, falsche Belege?“ → 3 Jahre.

Es gilt: § 31 Abs 2 (`NOR40264216`): „für Finanzordnungswidrigkeiten nach §§ 49 bis 49e und § 51b drei Jahre, für andere
Finanzordnungswidrigkeiten ein Jahr“. Melde-, Aufzeichnungs- und Belegpflichten sind § 51 Abs 1 lit a, c, d (`NOR40173953`), also
ein Jahr. Drei Jahre gelten nur für die besonderen Meldungen (§§ 49a bis 49e) und für Belege mit Täuschungsvorsatz (§ 51b). Das
Modell sagt das richtig (`andereFinanzordnungswidrigkeit` = 1, „etwa § 51“).

Schaden: Die Frist ist falsch genannt; Betroffene halten eine verjährte Tat für strafbar und zeigen sich unnötig an.

Vorschlag: „Verspätet gezahlte Selbstberechnung, Schenkungs- oder andere Sondermeldung, absichtlich falsche Belege?“ und in `fow1`:
„Sonstige versäumte Meldung, Aufzeichnung oder Beleg?“

### 9. Opfer: Die Zwei-Wochen-Frist für den Antrag nach dem Betretungsverbot fehlt

`opfer-schutz.dot`, Kasten `k-verbot`.

„Das Verbot gilt 2 Wochen. Beantragen Sie bald … eine einstweilige Verfügung: Dann gilt es bis zur Entscheidung, höchstens 4 Wochen,
wenn das Gericht die Polizei rechtzeitig informiert.“

Es gilt: § 38a Abs 10 SPG (`NOR40235793`): verlängert nur, „wenn die Sicherheitsbehörde binnen dieser Frist vom ordentlichen Gericht
über die Einbringung eines Antrags … informiert wird“.

Schaden: Wer „bald“ als „in drei Wochen“ liest, steht nach Tag 14 ohne Schutz da.

Vorschlag: „Stellen Sie den Antrag sofort, sicher innerhalb der 2 Wochen. Nur dann gilt das Verbot weiter (höchstens 4 Wochen).“
Modell: richtig.

### 10. Opfer: „Keine Prozessbegleitung“ für Gruppen, die einen Anspruch haben

`opfer-begleitung.dot`, Frage `gruppe`, Kasten `k-pb-nein`.

Die Aufzählung nennt „Tod eines Angehörigen“ und „Hass oder Beleidigung im Netz“.

Es gilt: § 66b Abs 1 lit a (`NOR40267163`) verweist auf § 65 Z 1 lit a und b (`NOR40181026`). lit a erfasst auch Opfer, deren
„persönliche Abhängigkeit durch eine solche Straftat ausgenützt worden sein könnte“; lit b auch „andere Angehörige, die Zeugen der
Tat waren“, ohne dass jemand gestorben ist. lit c nennt Verhetzung (§ 283 StGB) ohne Einschränkung auf das Netz.

Schaden: Wer zusehen musste, wie eine angehörige Person schwer verletzt wurde, verlangt die Begleitung nicht.

Vorschlag: „… ausgenützte Abhängigkeit, Verhetzung, als Angehörige Zeugin oder Zeuge der Tat …“. Auch „nein“ endet besser mit
„Im Zweifel trotzdem fragen“. Modell: `Prozessbegleitungsgruppe` gegen § 65 prüfen.

### 11. Opfer: Nach dem Verweis auf den Zivilweg muss rasch geklagt werden

`site/opfer-diagramm.md`, Punkt „Zivilklage“.

„Wenn das Strafgericht Sie auf den Zivilweg verweist, läuft die Verjährung weiter. Lassen Sie sich beraten.“

Es gilt: § 1497 ABGB unterbricht nur, wenn die Klage „gehörig fortgesetzt“ wird. OGH 9 Ob 90/24m: vom Privatbeteiligten „wird
verlangt, dass er innerhalb einer angemessenen Frist ab jenem Zeitpunkt Klage erhebt, ab dem die Anspruchsdurchsetzung im
Strafverfahren ausgeschlossen ist“. RS0034528: Klage erst über ein Jahr nach dem Verweis ist keine gehörige Fortsetzung.

Schaden: Der Satz liest sich, als sei nichts zu tun oder als helfe die Erklärung weiter. Wer wartet, verliert den Anspruch.

Vorschlag: „Verweist das Strafgericht Sie auf den Zivilweg oder endet das Verfahren ohne Zuspruch, klagen Sie rasch (innerhalb
weniger Monate). Sonst kann der Anspruch verjährt sein.“ Denselben Satz in `k-pv-jetzt`.

### 12. Opfer: Pauschale ohne Frage nach der Tatzeit

`opfer-vog-pauschale.dot`, alle Betragskästen; `site/opfer-diagramm.md`, Punkt „Beträge“.

„Einmalig 2 000 … 12 000 Euro“ ohne Einschränkung.

Es gilt: § 16 Abs 10 VOG: „§ 6a ist auf Handlungen … anzuwenden, die nach dem 31. Mai 2009 begangen wurden.“ Abs 13: die heutige
Fassung des § 6a (BGBl. I Nr. 58/2013) gilt für Handlungen ab dem 1. April 2013.

Schaden: Betroffene früherer Gewalt, vor allem in der Kindheit, erwarten Geld, das es nicht oder in anderer Höhe gibt.

Vorschlag: Vorfrage „Tat ab 1. April 2013?“ Sonst: „Offen: ab 1. Juni 2009 andere Beträge, davor keine Pauschale. Beantragen oder
beraten lassen.“ Modell: ändern oder als „Nicht modelliert“ nennen.

### 13. Opfer: „Keine Hilfe“ für Personen, die Bestattungskosten oder mehr bekommen

`opfer-vog-wer.dot`, Frage `tat`, Kasten `k-vog-tat`.

„… durch eine vorsätzliche Straftat …, oder ist jemand gestorben, der für Sie sorgen musste?“ Nein: „Keine Hilfe nach dem
Verbrechensopfergesetz. Ausnahme: … Einbruch …“

Es gilt:
* § 7 VOG (`NOR40149736`): Bestattungskosten bekommt, „wer sie bestritten hat“, bis 3 300 Euro (mit Anpassung). Eltern eines
  getöteten erwachsenen Kindes fallen hier heraus.
* § 1 Abs 1 Z 3: auch „Unbeteiligte im Zusammenhang mit“ so einer Handlung; sie sind nicht „durch“ die Straftat verletzt.
* § 1 Abs 2 Z 1: auch, wenn der Täter zurechnungsunfähig war. Laien sagen dann „keine Straftat“.

Schaden: Kein Antrag, die Dreijahresfrist läuft ab.

Vorschlag: eigene erste Frage „Ist jemand durch eine Gewalttat gestorben und Sie haben das Begräbnis bezahlt?“ → Antrag. In `tat`:
„… auch wenn der Täter nicht schuldfähig oder unbekannt ist, auch als unbeteiligte Person“. `k-vog-tat`: „Im Zweifel trotzdem
beantragen.“

## K2

### 14. Alle drei Bäume: Wer „weiß nicht“ antworten muss, hat keinen Weg

Fragen mit nur „ja“ und „nein“, etwa `erledigt`, `liste`, `u3`, `nurj` (Vorstrafe), `wohnt`, `vertreter`, `dauer` und andere. Die
Überschriften sind nur Titel und „Bild n von m“. Der Auftrag verlangt: „bei `fragen2` sagt die Überschrift, was bei ‚unklar‘ zu tun
ist“. Die Kästen `k-unklar…` hinter solchen Fragen sind nicht gezeichnet. Vorschlag: in jede Überschrift „Unsicher? …“.

### 15. Vorstrafe, Bild 4: `k-eigen` beendet den Baum und verschweigt die anderen Urteile

§ 4 Abs 4 und 4a nehmen nur die Unterbringung und die Verlängerung aus. Zwei weitere Urteile werden weiter gemeinsam getilgt
(§ 4 Abs 1). Der Kasten sagt das nicht; wer drei Urteile hat, rechnet jedes einzeln. Vorschlag: „Die übrigen Urteile: gemeinsam,
mit den nächsten Fragen.“ und weiter zu `kurz`.

### 16. Vorstrafe, Bild 4: Ein Monat „Haft oder Ersatzhaft“ ohne die Summe

§ 4 Abs 3: „Freiheits- oder Ersatzfreiheitsstrafe **oder deren Summe** einen Monat nicht übersteigt“. Wer 3 Wochen Haft und
3 Wochen Ersatzhaft hat, antwortet „ja“ und liest „verlängern nichts“. Vorschlag: „Haft und Ersatzhaft zusammen höchstens 1 Monat?“

### 17. Vorstrafe, Bild 4: Zählung bei `k-gemeinsam` und „das frühere Urteil“

`k-gemeinsam`: „so viele Jahre länger …, wie es Urteile gibt“. Nach § 4 Abs 3 und `fristLange` zählen kurze Urteile nicht mit.
`vorher` fragt nach „dem früheren Urteil“; bei drei Urteilen führt ein getilgtes erstes zu „Jedes Urteil für sich“. Vorschlag:
„Waren alle früheren Urteile schon getilgt …?“ und „wie es Urteile über 1 Monat gibt“.

### 18. Vorstrafe, Bild 5: `k-mehr` verschweigt die Wartezeit

§ 6 Abs 6 verlangt für jedes Urteil die Voraussetzungen „des Abs. 2 oder 3“; bei Abs 3 erst nach drei Jahren. Der Kasten sagt nur
„Grenzen“ und verweist nicht auf Bild 6. Vorschlag: „… jedes einzeln nach Bild 6 verborgen wäre.“

### 19. Vorstrafe, Bild 2: Teilbedingte Strafe

`k-laenge` und die Seite: „Bedingte Strafe ohne Widerruf: ab Rechtskraft.“ Ist nur ein Teil bedingt, läuft die Frist erst, wenn
auch der unbedingte Teil vollzogen ist (§ 2 Abs 1 „alle … Strafen“). Vorschlag: „Ganz bedingte Strafe: ab Rechtskraft. Zum Teil
unbedingt: erst wenn dieser Teil erledigt ist.“

### 20. Vorstrafe, Bild 7: „Unsicher“ führt zu einer festen Aussage

`beschr`: „nein oder unsicher“ → „Offen: Das Gesetz befreit Sie nicht vom Angeben.“ Für Unsichere, deren Urteil beschränkt ist, ist
das falsch (§ 6 Abs 5). Vorschlag: „Wenn es noch drinsteht, befreit … Unsicher? Bescheinigung holen und nachsehen.“

### 21. Vorstrafe: „müssen Sie nicht angeben“ ohne Grenze auf Österreich

`k-nein-g`, Einleitung und erster Punkt der Seite. § 1 Abs 4 bindet ausländische Behörden nicht. Wer bei einem Visum
oder einer Einreise nach Vorstrafen gefragt wird, verneint und riskiert eine Einreisesperre. Vorschlag: „Ausländische Behörden
fragen nach ihrem eigenen Recht.“

### 22. Selbstanzeige, Bild 1: `k-leicht` rät nur zur Meldung

„Den Fehler unverzüglich dem Finanzamt melden.“ War es doch grob fahrlässig, hilft die Meldung nur, wenn sie alle Bedingungen des
§ 29 erfüllt: Offenlegung, genannte Personen, Zahlung in einem Monat. Vorschlag: „Melden Sie vollständig, nennen Sie die Personen
und zahlen Sie innerhalb eines Monats, wie bei einer Selbstanzeige.“

### 23. Selbstanzeige, Bild 7: Fristbeginn und Höchstgrenze

Alle Kästen: „ab Ende der Tat“. § 31 Abs 1: „Gehört zum Tatbestand ein Erfolg, so beginnt die Verjährungsfrist erst mit dessen
Eintritt.“ Eine veranlagte Abgabe ist erst mit dem Bescheid verkürzt (§ 33 Abs 3 lit a); die Frist beginnt also oft viel später als
die Tat endet. Wer selbst rechnet, hält zu früh für verjährt. Außerdem fehlt § 31 Abs 5 (bei Zuständigkeit der Finanzstrafbehörde
höchstens zehn Jahre). Vorschlag: „ab Ende der Tat oder, bei Steuerverkürzung, ab dem späteren Erfolg“.

### 24. Selbstanzeige, Seite: Zuständigkeit

„Das Gericht ist erst bei vorsätzlichen Taten über 150 000 Euro zuständig …, sonst die Finanzstrafbehörde.“ § 53 Abs 1a
(`NOR40273562`): „Zur Ahndung des grenzüberschreitenden Umsatzsteuerbetrugs (§ 40) ist stets das Gericht zuständig.“

### 25. Opfer, Bild 1: Doppelte Verneinung im Notfall, getrennte Wege

„Sind Sie und andere sicher NICHT in akuter Gefahr?“ ja = sicher. Wer in Angst „ja, Gefahr“ meint, kommt am Notruf vorbei. Ebenso
„Brauchen Sie sicher keinen Schutz“. Außerdem schließen sich Schutz, Verfahren und Geld aus: Wer Schutz braucht, hört nichts von
den drei Jahren beim Verbrechensopfergesetz. Vorschlag: „Ist jemand in Gefahr?“ mit „ja oder unsicher“ → Notruf (Feld und
Satz `notruf_zuerst` mit umdrehen); in `k-zu2` und `k-zu3`: „Danach auch Bild 9 ansehen (Frist 3 Jahre).“

### 26. Opfer, Bild 2: Verfolgung und Bloßstellen fehlen; „dort“ ohne Bezug

§ 382d EO (`NOR40233901`, Kontaktverbot, Verbot der Verfolgung und der Verbreitung von Bildern) kommt nicht vor. Wer verfolgt
oder im Netz bloßgestellt wird, endet bei „Offen“. Frage `wohnt`: „Wohnen Sie dort …?“, vorher ist von keinem Ort die Rede.
Vorschlag: Kasten „Verfolgt oder bloßgestellt? Verfügung zum Schutz der Privatsphäre, bis 1 Jahr.“ und „Wohnen Sie mit der Person
in einer Wohnung, die Sie dringend brauchen?“ (§ 382b setzt das Wohnbedürfnis voraus).

### 27. Opfer, Seite: „Ist schon ein Verfahren anhängig, ist dieses Gericht zuständig“

§ 387 Abs 1 EO meint den Prozess in der Hauptsache oder ein Exekutionsverfahren. Wer ein Strafverfahren laufen hat, bringt den
Antrag beim Strafgericht ein. Vorschlag: „Läuft schon ein Zivilverfahren, etwa die Scheidung, …“

### 28. Opfer, Seite: Fragen „dürfen Sie ablehnen“

§ 158 Abs 2 StPO (`NOR40050617`): Die Personen „können jedoch trotz Weigerung zur Aussage verpflichtet werden“, wenn die Aussage
unerlässlich ist. § 66a Abs 2 Z 2 verweist darauf. Vorschlag: „… ablehnen. Nur wenn Ihre Aussage unbedingt nötig ist, kann das
Gericht sie doch verlangen.“

### 29. Opfer, Bild 3: Kosten und toter Verweis

Nichts zu Kosten. Quelle: Bundeskanzleramt,
<https://www.bundeskanzleramt.gv.at/agenda/familie/begleitung-beratung-hilfe/gewalt-in-familie/prozessbegleitung.html>: Die
Prozessbegleitung „ist für die Anspruchsberechtigten kostenlos“. (§ 66b und § 381 Abs 1 Z 9 StPO sagen es nicht ausdrücklich.)
Ohne den Hinweis verzichtet man aus Sorge um die Kosten. `k-pb-nein` verweist wegen Verfahrenshilfe auf „Bild 4“; dort steht
nichts davon (§ 67 Abs 7). Vorschlag: „Für Sie kostenlos.“; Verfahrenshilfe samt Bedingungen in Bild 4 aufnehmen.

### 30. Opfer, Bild 4: Verfahren ohne Beweisverfahren

„Sie können es sich bis zum Schluss des Beweisverfahrens anders überlegen.“ Bei Diversion, Einstellung oder Strafverfügung
(§ 491) gibt es kein Beweisverfahren; wer wartet, bekommt im Strafverfahren nichts. Vorschlag: „Nicht warten: Das Verfahren kann
ohne Verhandlung enden.“

### 31. Opfer, Bild 7: Fortführung

* „binnen 14 Tagen ab der Verständigung …, sonst binnen 3 Monaten“: Die drei Monate gelten nur, „wurde jedoch das Opfer von der
  Einstellung nicht verständigt“ (§ 195 Abs 2). „sonst“ sagt das nicht. Die Begründung muss man binnen 14 Tagen verlangen (§ 194 Abs 2).
* „Verfahren eingestellt?“ trifft auch Diversion und Einstellung durch das Gericht. Dort gilt § 195 nicht; Privatbeteiligte haben
  gegen den Gerichtsbeschluss die Beschwerde (§§ 67 Abs 6 Z 3, 87), Frist 14 Tage.
* Ein erfolgloser Antrag kostet 90 Euro, Minderjährige zahlen nichts (§ 196 Abs 2).
* „nein oder unsicher“ führt zur Akteneinsicht; Unsichere hören nichts von der Frist.

### 32. Opfer, Bild 10: „ausgeschlossen“ statt „soweit“, und kein Rat zum Antrag

`k-aus-sonst`: § 8 Abs 3 schließt bei Auslandsleistungen nur aus, „soweit“ sie gleichartige Leistungen erhalten können.
`k-aus-grob` ist der einzige Ausschlusskasten ohne „Im Zweifel beantragen“; gerade diese Wertung ist offen, und der Kasten liest
sich als Schuldzuweisung. Vorschlag: „… soweit ein anderer Staat leisten kann“ und „Die Behörde prüft das. Im Zweifel beantragen.“

### 33. Opfer, Bild 11: Fristen

* `kind`: Läuft das Strafverfahren noch, antwortet man „nein“ und erfährt nicht, dass bei der Pauschale bis drei Jahre nach seinem
  Ende Zeit ist (§ 10 Abs 1a). Vorschlag: „… und das Strafverfahren läuft noch oder endete vor weniger als 3 Jahren?“
* `k-frist-gut`: nennt keine Frist, obwohl das Bild „Bis wann“ fragt. Vorschlag: „… spätestens 3 Jahre nach der Verletzung oder dem Tod.“
* `k-frist-spaet`: „Für die Pauschale ist das nicht geregelt.“ Das BVwG wendet § 10 Abs 1 an und weist die verspätete Pauschale ab
  (W261 2343459-1, 21. September 2026). Vorschlag: „Die Pauschale ist dann in der Regel verloren.“

### 34. Opfer, Bild 12: Nur „Verletzung“

§ 84 Abs 1 StGB erfasst auch eine länger als 24 Tage dauernde „Gesundheitsschädigung oder Berufsunfähigkeit“. Wer seelisch krank
wurde, liest „Schwere Verletzung?“ und antwortet „nein“ → „Keine Pauschale“. Vorschlag: „Schwere Verletzung, oder länger als 24 Tage
krank (auch seelisch) oder arbeitsunfähig?“

### 35. Vorstrafe, Bild 7: Gewerbeprüfungen werden mit erfasst

„… eine Prüfung zu Waffen, Sprengmitteln …“ → Befreiung gilt nicht. § 6 Abs 5 nennt Z 3, nicht Z 4 (Waffen- und
Sprengmittel**gewerbe**). Dort besteht keine Pflicht. Vorschlag: „Verlässlichkeitsprüfung nach Waffen-, Sprengmittel- oder
Luftfahrtrecht“.

## K3

36. `ris=`: Frage `gericht` verlinkt StPO § 491 (Strafverfügung) statt TilgG § 1; `k-laenge` StGB § 43 statt TilgG § 2. Die anderen
    Kästen verweisen auf ihren Paragrafen.
37. Bild 6 setzt „genau ein Urteil“ voraus, fragt es aber nicht; wer dort einsteigt, liest bei mehreren „steht nicht drin“.
38. `k-ausland` übergeht weitere Urteile und § 7 Abs 3 (im Urteilsstaat getilgt, mit öffentlicher Urkunde).
39. Selbstanzeige `frisch`: „Sicher nicht auf frischer Tat ertappt worden?“ ist doppelt verneint.
40. Opfer `unzumutbar`: „Drohung“ und „seelisch schwer belastendes Verhalten“ sind weiter als § 382b („Drohung mit einem solchen“,
    „psychische Gesundheit erheblich beeinträchtigendes“). Verlängerung mit der Scheidung (§ 382e Abs 3) fehlt.
41. `k-vertr`: Die Jugendhilfe kann nach § 211 Abs 2 ABGB nur, wenn die Vertretung den Antrag nicht unverzüglich stellt, und nicht nur
    bei Gewalt in der Familie. Eigene Rechte Jugendlicher fehlen. Der Bildtext der Seite sagt „und vertretene Personen“, das Bild
    handelt nur von Kindern.
42. Bild 12: Die Beispiele für Dauerfolgen lassen „schweres Leiden“, Berufsunfähigkeit und Fortpflanzungsfähigkeit weg (§ 85 StGB).
43. `k-vs-antrag` nennt die Ausschlüsse des § 373a Abs 5 nicht (Zumutbarkeit, Anspruch gegen Dritte, Höhe: ein Jahr).
44. Bild 10 gilt laut Seite nicht für Hinterbliebene, das Bild sagt nur im Titel „für Opfer“. Bei ihnen zählt auch das Verhalten der
    getöteten Person (§ 8 Abs 2).
45. Bild 9: Bei Todesfällen ist unklar, wessen Staatsangehörigkeit gefragt ist.
46. Beweise: `begleitung_wie_modell` und `kurator_wie_modell` geben die Antwort als Eingabe hinein (die Gruppe, das Vorliegen des
    Konflikts) und prüfen nur die Verdrahtung. `eingang_noch_nicht_wie_modell` ebenso. `zahlen_wie_modell` vergleicht Modell mit
    Zahlen, nicht mit den Kästen. Keiner der Vergleichssätze deckt „weiß nicht“ ab. Befunde 1 bis 8 zeigen, dass die Sätze die Texte
    nicht halten; die Seiten sagen das richtig.
47. Seite Selbstanzeige, „Was bewiesen ist“: „die Annahmen, die in den Sätzen stehen“ sagt Laien nichts. Für Bild 3 nennen:
    bekanntgegebene Prüfung, nicht bloß leichte Fahrlässigkeit.

## Fragen des Auftrags, die sich nicht bestätigt haben

* Bedingt entlassen: „ab der Entlassung“ stimmt (§ 48 Abs 3 StGB). Ganz bedingte Strafe: „ab Rechtskraft“ stimmt (§ 43 Abs 2).
* Selbstanzeige Bild 3: Der Zuschlag wird nach § 29 Abs 6 nur bei Vorsatz oder grober Fahrlässigkeit verlangt; Bild 1 führt leichte
  Fälle vorher weg. Stufen und Zahlungsfrist stimmen. Er wird mit Bescheid festgesetzt.
* Bild 5: Fristbeginn und „höchstens zwei Jahre“ stimmen mit § 29 Abs 2 (Haftungsbescheid nicht genannt, ohne Folge).
* Haftbild: Verständigung von Amts wegen stimmt (§§ 172 Abs 4, 177 Abs 5, 66a Abs 2 Z 5).
* Vorschuss: ohne Exekutionstitel kein Vorschuss, stimmt (§ 373a Abs 1).
* Betretungsverbot, Dauer 6 Monate und 1 Jahr stimmen (§ 382e).
* „Laut Modul“ eine TilgG-Fassung zum 1. Juni 2027: Der Autor fand keine Änderung; nicht neu geprüft.

## Geprüft und richtig

* TilgG § 3 Abs 1 Fristen 3/5/10/15 und Ersatzhaft (Abs 2); § 5 Abs 1; Grenzen und Dreijahresfrist in Bild 6; § 10 Abs 1a, 1c, 1e
  StRegG; VStG § 55; FinStrG § 186.
* Selbstanzeige Bild 1 (§§ 49a Abs 2, 49b Abs 3, 49c Abs 4, 49e Abs 4), Bild 2 (Verfolgungshandlung, Entdeckung, Zoll), Bild 4
  (Behörde, Offenlegung, § 29 Abs 5), Bild 6; § 30a Abs 6 und § 49 Abs 1 auf der Seite.
* Opfer: Kreis in Bild 9 (§ 1 Abs 1, 6, 7), § 9a, § 67 Abs 3, § 373a Abs 2 und 3, § 195 Abs 2 (Stelle), Kurator (§ 66a Abs 3),
  Beträge der Pauschale für Taten ab 1. April 2013, Krisenintervention nach Einbruch (§ 1 Abs 9).
* Änderung `TilgG/Anschluss` und Eintrag in `CORRECTIONS.md` passen zum Wortlaut des § 3 Abs 1 Z 2. Bei Jugendlichen mit
  Unterbringung bleibt das Modell bei 15 Jahren; das ist eine vorsichtige Lesart.
* Fassungen zum 30. 12. 2026 und 1. 1. 2027: bei allen verglichenen Paragraphen gleich (siehe oben).

## Ungeprüft

* BGBl. I Nr. 109 bis 150/2026 nicht einzeln gelesen. Nichts zu melden aufgefallen.
* „Getilgt heißt nicht vergessen … etwa im Fremdenrecht“: nur ein Rechtssatz zum Waffenrecht gelesen (VwGH 91/01/0026).
* Frage des Arbeitgebers nach Vorstrafen: keine tragende OGH-Entscheidung gefunden (nur Rechtssätze und eine Wortsuche). Die
  Aussage „Ob er fragen darf, regelt nicht das Tilgungsgesetz“ ist damit nicht widerlegt und nicht belegt.
* Alte Fassungen des § 6a VOG (Beträge 2009 bis 2013) und des TilgG vor 2009.
* Grafik und Breite der Bilder, Links auf die Moduldokumentation, Seitenbau, Mutationstest, `alle.sh`.
