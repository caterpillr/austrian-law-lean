# Review: UrhG Paket 1, freie Werknutzungen (§§ 41 bis 59c), Commit b27c0571a

Geprüft wurden alle neun neuen Module, der Diff zu `Nutzung.lean`, die acht Fragen und die drei Befunde gegen `p1/stellen.md`. § 74 Abs 7 stammt aus `p2/stellen.md`. Kein Bau, keine Mutation, keine Lean-Probe: Alle Punkte folgen direkt aus den Definitionen.

Im Volltext gelesen: 4Ob62/16w (RS0131322, die tragenden Abschnitte) und 4Ob106/89 (RS0076861, RS0076850, in Ausschnitten). Die übrigen Entscheidungen nur als Rechtssatz. Die neuen Antworten stützen sich weder auf ein Zitat noch auf eine Entscheidung zu Musik im Lokal.

Anzahl: **K1: 1, K2: 8, K3: 14, K4: 5.**

## K1

**1. Hochzeitsfoto: „Nein“ aus einer nicht greifenden Erlaubnis.** `Fragen/UrheberrechtAusnahmen.lean:65`
- Frage: „Dürfen Sie sich eigene machen lassen“. Antwort: „Nein, § 55 UrhG hilft dann nicht.“ Der Satz beweist nur, dass § 55 nicht greift.
- § 42 Abs 4: „Jede natürliche Person darf von einem Werk einzelne Vervielfältigungsstücke auf anderen als den in Abs. 1 genannten Trägern zum privaten Gebrauch … herstellen.“ Abs 1 erlaubt dasselbe auf Papier.
- § 74 Abs 7 erstreckt „42, §§ 42a bis 42h“ auf Lichtbilder. Ausgenommen ist nur § 42a Abs 1 Z 1 bei gewerbsmäßig hergestellten Lichtbildern.
- Das Paar darf den Abzug also zum privaten Gebrauch selbst scannen oder drucken. Nach § 42a Abs 1 Satz 1 darf ihn auch jemand unentgeltlich kopieren.
- Vorschlag: „Offen. § 55 hilft nicht, weil das Studio noch liefern kann. Einzelne Kopien zum privaten Gebrauch können Sie trotzdem selbst machen (§ 42 Abs 1 und 4, § 74 Abs 7 UrhG). Ein Geschäft darf ein gewerblich hergestelltes Foto dafür nicht gegen Entgelt reproduzieren (§ 74 Abs 7).“ Dazu im Satz `pruefePrivatkopie` mitbeweisen. Beim letzten Satz beachten, dass § 74 Abs 7 die einfachen Lichtbilder betrifft. Für Lichtbildwerke ist die Reichweite zu prüfen oder der Satz wegzulassen.

## K2

**2. § 44 Abs 2: Vortrag, Sendung und Zurverfügungstellung ergeben falsch `nein`.** `RedenPresseUndMusik.lean:63`
- Abs 2: „… Aufsätze, deren Vervielfältigung nach Abs. 1 zulässig ist, dürfen auch öffentlich vorgetragen, durch Rundfunk gesendet und der Öffentlichkeit zur Verfügung gestellt werden.“
- `pressespiegelGreift` verlangt immer `uebernahmeInZeitungOderZeitschrift`. Eine Presseschau im Radio ergibt damit `nein`, obwohl der Docstring sie nennt.
- Außerdem fehlt „**Einzelne** … Aufsätze“ (Abs 1) als Eingabe. Wer alle Artikel übernimmt, bekommt `ja`.
- Vorschlag: eine Handlung als Eingabe (Übernahme in Zeitung / Vortrag, Sendung, Zurverfügungstellung) und `einzelne`.

**3. § 57: Kunstvortrag und Stelle auf Ton- oder Bildträger ergeben bei Unmöglichkeit `nein`.** `Quellenangabe.lean:89`
- Abs 2: „auf Grund der §§ 42f, … vervielfältigt, so ist **stets** die Quelle deutlich anzugeben.“
- Abs 3a beginnt mit „**Darüber hinaus**“ und fügt den Namen des Urhebers hinzu. Er schränkt Abs 2 nicht ein.
- `quelleAnzugeben .kunstvortrag42fZ2 ja _ = nein`, für `.zitat42f` in derselben Lage dagegen `ja`.
- Vorschlag: beide Fälle in den `ja`-Zweig. Die Unmöglichkeit betrifft nur den Zusatz nach Abs 3a.

**4. § 59c Abs 2: `ja` für nicht kommerzielle Prüfungsaufgaben ohne Rechteerwerb.** `Unterricht.lean:169`
- Abs 1 sinngemäß: „… sind **auch zur Verfolgung kommerzieller Zwecke** zulässig, wenn der Nutzer die hiefür erforderlichen Rechte … erworben hat.“
- § 59c enthält keine freie nicht kommerzielle Nutzung. Bei §§ 45, 51 und 54 kommt sie aus der jeweiligen Grundnorm. Für Prüfungsaufgaben gibt es hier keine.
- `kommerzGedeckt ja nein` gibt trotzdem `ja`, so auch in `schulbuch_beispiele`.
- Vorschlag: nur `rechteErworben`. Ohne Erwerb heißt es „§ 59c trägt es nicht“. Eine andere Lesart gehört unter Zweifel, das Ergebnis dann `offen`.

**5. § 42a: § 42 Abs 5 fehlt, bei Abs 2 auch Abs 8.** `Vervielfaeltigung.lean:177` und `:182`
- § 42a erlaubt Kopien „zum eigenen Gebrauch eines anderen“. § 42 Abs 5 Satz 1: Eine solche Vervielfältigung „liegt … nicht vor“, wenn sie dem Zugänglichmachen dient oder die Vorlage offensichtlich rechtswidrig ist.
- Beide Funktionen haben dafür keine Eingabe.
- `sammlungsBestellkopieGreift` hat auch keine Abs-8-Sperre. Die Bibliothek darf damit ein ganzes Buch auf Bestellung kopieren (`ja`). Der Dateikopf sagt aber, das Modell wende Abs 8 auf Bestellkopien an.
- Vorschlag: `Kopie` übergeben wie bei `forschungskopieGreift`.

**6. § 43: Die Ausnahmen aus Abs 2 und 3 fehlen in der Erlaubnis.** `RedenPresseUndMusik.lean:39`
- Abs 3: „Die Vervielfältigung, die Verbreitung und die öffentliche Zurverfügungstellung der … Reden in Sammlungen solcher Werke sind dem Urheber vorbehalten.“ Abs 2 verlangt für die Verbreitung eines Schallträgers die Einwilligung.
- `redeNutzungGreift` sagt `ja` auch für den Sammelband.
- Vorschlag: `inSammlung` und `schalltraegerVerbreitung` als Eingaben.

**7. § 47 Abs 1: Die zentrale Voraussetzung fehlt.** `RedenPresseUndMusik.lean:82`
- „… dürfen nach ihrem Erscheinen **als Text eines zum Zweck ihrer Vertonung geschaffenen Werkes der Tonkunst in Verbindung mit diesem** vervielfältigt … werden.“
- `vertonungGreift ja ja false false = ja` für jedes kurze erschienene Gedicht in beliebiger Nutzung.
- Vorschlag: Eingabe `alsTextDerVertonungInVerbindung`.

**8. § 53 Abs 1 Z 4: „erschienen“ fehlt.** `RedenPresseUndMusik.lean:128`
- Abs 1 Satz 1: „Zulässig ist die öffentliche Aufführung eines **erschienenen** Werkes der Tonkunst“. Das gilt auch für Z 4.
- `brauchtumsauffuehrungGreift` hat die Eingabe nicht, `musikauffuehrungGreift` hat sie.
- Vorschlag: ergänzen.

**9. § 42f Abs 1 Z 1 und 3 bis 5: „einzelne“ fehlt.** `Quellenangabe.lean:53`
- Z 1: „einzelne Werke“. Z 3 bis 5: „einzelne Stellen“.
- `regelbeispiel .stelleInNeuemWerk ja ja …` gibt `ja` auch dann, wenn das ganze Werk übernommen wird.
- Vorschlag: Eingabe `nurEinzelneWerkeOderStellen`. Bei Verneinung `offen`.

## K3

**10. Befund „Schulbuch: Fotokopie verboten“.** `site/befunde.md:819`
- Der Befund sagt „darf … nicht für die Klasse kopieren“, ohne „nach § 42 Abs 6“ und ohne „ohne Einwilligung“. Das ist ein Verbot aus einer nicht greifenden Erlaubnis.
- Bei der Lernplattform fehlen „nur Schüler und Lehrpersonal“ und „nicht kommerziell“ (§ 42g Abs 1 Schlussteil).
- Vorschlag: „Für Klassenkopien aus dem Schulbuch gilt die Schulkopie-Ausnahme nicht (§ 42 Abs 6 Satz 3). … nur für die eigene Schule und ohne Erwerbszweck.“

**11. RS0131322: „erkennbar“ fehlt.** `Speichermedienverguetung.lean:135`
- 4Ob62/16w, 4.3 (d): keine Zahlungspflicht, „wenn die Lieferung für ihn **erkennbar** an Endverbraucher erfolgt, die entweder juristische Personen sind oder als natürliche Personen das Material für ihr Unternehmen erwerben“.
- Juristische Personen (etwa ein Verein ohne Unternehmen) sind im Typ `Abnehmer` nicht abbildbar.
- Das `ja` ist außerdem nur notwendig: Anspruch nach Abs 1 und Rückerstattungssystem kommen dazu.
- Vorschlag: `juristischePerson` als Fall und `erkennbar` im Docstring oder als Eingabe.

**12. § 53, Kopf zum Erwerbszweck ist einseitig.** `RedenPresseUndMusik.lean:21`
- Zitiert wird nur RS0076846.
- Der spätere RS0076842 (4Ob390/78) sagt, unternehmerisches Handeln liege auch bei bloßer Förderung des Betriebsklimas oder der Arbeitsfreude vor. Er steht in `p1/rechtsprechung.md` und betrifft Musik am Arbeitsplatz.
- Vorschlag: beide nennen.

**13. § 42d Abs 7: Die Bedingung des Verpflichteten fehlt.** `BarrierefreiUndDataMining.lean:97`
- „Befugte Stellen … **im Sinn des Abs. 6**“, also nur Stellen, die grenzüberschreitend handeln.
- Ohne diese Eingabe gibt die Funktion `ja` für jede Stelle.

**14. § 42g Abs 2 Satz 4: `ja` aus notwendigen Bedingungen.** `Unterricht.lean:69`
- „… der die Nutzung … ausschließen will, **hat** allgemeine Bedingungen … zugänglich zu machen und sicher zu stellen …“
- Das sind Pflichten, die nicht hinreichen. Die Funktion wirkt zudem auf nichts.
- Vorschlag: `nein`, wenn eine Bedingung fehlt, sonst `offen`.

**15. § 42 Abs 7 Satz 5: „Unter dieser Einschränkung“.** `Vervielfaeltigung.lean:137` und `:142`
- Die Einschränkung in Satz 4 gilt nur „auf anderen als den im Abs. 1 genannten Trägern“.
- Das Modell sagt `nein` bei wirtschaftlichem Zweck auch auf Papier. Das ist eine nicht als Lesart ausgewiesene Deutung.
- In Z 2 fehlt außerdem „**einzelne** Vervielfältigungsstücke“.
- Vorschlag: `Traeger` als Eingabe. Alternativ die Lesart unter Zweifel nennen und das Ergebnis `offen`.

**16. § 56f: `vorbereitendeKopie` sagt anderes als die Hauptfunktion.** `SammlungenUndBetriebe.lean:249`
- Es fehlen „um es auf einer **nicht-kommerziellen Website** zugänglich zu machen“ und die Sperre vor 2022.

**17. § 42b Abs 6 Satz 1: „bezahlte“ fehlt bei Z 1.** `Speichermedienverguetung.lean:168`
- „Die Verwertungsgesellschaft hat **bezahlte** Vergütungen zurückzuzahlen“.
- `rueckzahlung true false .geraet nein nein ja = ja`.

**18. § 55: „einzelne“ fehlt, und Abs 3 gibt `nein` aus einer Erlaubnis.** `BildUndKunst.lean:120` und `:130`
- Abs 1: „**einzelne** Lichtbilder“.
- Abs 3: „dürfen unentgeltlich verbreitet werden“. Bei Entgelt ist das Ergebnis höchstens „diese Erlaubnis hilft nicht“. Bei unzulässiger Kopie gilt dasselbe. So sollte es im Docstring stehen.

**19. § 48 Z 3: Bedingungen nicht als Eingabe.** `RedenPresseUndMusik.lean:90`
- „die Schallträger dürfen nicht mit Verletzung eines ausschließlichen Rechtes … hergestellt oder verbreitet, die Beilagen müssen als solche bezeichnet sein“.
- Beides steckt ungenannt in `schalltraegerAufschrift`.

**20. `@key` ohne Rechnung.** `RedenPresseUndMusik.lean:95`
- `textdichter_anteil` beweist nur `verguetungGeschuldet ja = ja` und hat mit § 47 Abs 2 nichts zu tun.
- Ähnlich `@key p42b/abs5` an `speichermedienAnspruch`, denn die Funktion prüft keine Verwertungsgesellschaft.
- Vorschlag: eigene Funktion (Entgelt erhalten → Anteil) oder `@nicht-modelliert`.

**21. Funktionen, die im Kern ihre Eingabe zurückgeben.**
- Betroffen: `wirktFuerAussenseiter` (`Unterricht.lean:133`), `zeitungsherausgeberAnspruch` (`Quellenangabe.lean:129`), `vertragshilfeBeantragbar`, `treuUndGlaubenPflicht`, `auslandsquellenKonsultieren`, `portalMeldungNoetig`, `rechnungshinweisNoetig`.
- Vorschlag: mit den übrigen Merkmalen verbinden oder `@nicht-modelliert`.

**22. Zeitliche Geltung bei §§ 57a und 59a.** `Quellenangabe.lean:143`, `SchalltraegerUndRundfunk.lean:81`
- Beide liegen in neuen Fassungen (`NOR40241425`, `NOR40241411`, wie die Regeln von 2022), rechnen aber ohne Tag.
- Der Bericht nennt als neu nur §§ 42 Abs 7, 42g, 42h und 56f.
- Vorschlag: Tag als Eingabe oder unter Zweifel nennen.

**23. § 42g Abs 2 Satz 3 ist zu vorsichtig.** `Unterricht.lean:59`
- „Geringfügige Auszüge solcher Werke **oder solche Werke und Darstellungen** dürfen aber nicht genutzt werden, soweit Bewilligungen … erlangt werden können.“
- Der zweite Halbsatz meint die Werke und Darstellungen des Satzes 2. Bei erlangbarer Bewilligung ist `nein` statt `offen` belegt.

## K4

**24. Antworten sagen mehr als der Satz.** `Fragen/UrheberrechtAusnahmen.lean:40`
- `lernplattform_schulbuch` beweist weder die Vergütung noch die Quellenangabe.
- Vorschlag: `verguetungGeschuldet …` und `quelleAnzugeben .digitalerUnterricht42g nein _` in den Satz aufnehmen.

**25. Statue: Die Frage lässt ein Merkmal weg.** `Fragen/UrheberrechtAusnahmen.lean:47`
- § 54 Abs 1 Z 5: „Werkstücken, die **dazu angefertigt wurden**, sich bleibend an einem öffentlichen Ort zu befinden“.
- Die Frage nennt nur „bleibend steht“. Vorschlag: „eine Statue, die für diesen Platz geschaffen wurde“.

**26. § 42h: „maschinenlesbar“ ist nur ein Beispiel.** `BarrierefreiUndDataMining.lean:179`
- Gesetz: „etwa … mit maschinenlesbaren Mitteln“.
- Docstring und Dateikopf klingen, als sei das Pflicht.

**27. Vertragsklauseln: Reichweite im Docstring.** `BarrierefreiUndDataMining.lean:103`
- Unabdingbar sind nur § 42d Abs 4 und 5 und § 42h Abs 1 bis 4, nicht Abs 6.
- Der Docstring sagt nur „die freie Nutzung“.

**28. Befunde 2 und 3.** `site/befunde.md:820` f.
- Cloud: Die Einschränkung „soweit nicht nur ein geringfügiger Nachteil“ fehlt. Das „dagegen“ stellt zwei verschiedene Fragen gegenüber.
- Gratisfest: Nicht jedes Gratisfest ist eine „kirchliche oder bürgerliche Feierlichkeit“. Titel besser: „Bei einer Feier ja, beim Gratiskonzert nein“.

## Offene Frage des Verfassers: § 74 Abs 7

§ 74 Abs 7 beantwortet sie. Für Lichtbilder gelten entsprechend:
- **§ 42d: ja**, denn er liegt in „§§ 42a bis 42h“. Damit gelten auch §§ 42e und 42f.
- **§ 54: nur Abs 1 Z 3 und Abs 2.** Z 1, 2 und 5 sind nicht genannt.
- **§ 55: nicht genannt.**

Außerdem sind §§ 41, 41a, 42, 56, 56a, 56b, 56f, § 57 Abs 3a Z 1, 2, 3a und 4, §§ 59a und 59b genannt. §§ 56c und 56d gelten für kinematographische Erzeugnisse. §§ 43 bis 53 sind nicht genannt. Der Punkt „§ 74“ im Bericht des Verfassers sollte entsprechend geändert werden.
