# Unabhängiges Review: Entscheidungsbäume Mietwohnung, Teil 2 (`baum-c2`, Kopf 4bce48256), 29. Dezember 2026

Geprüft: `git diff origin/main...HEAD`, Normtexte frisch aus dem RIS (Fassung 29. 12. 2026), Rechtsprechung wie unten aufgezählt.
Nichts am Code, an den Seiten oder Bildern geändert. Ablage der Texte: `~/scratch/austrian-law-lean-btcat/baum/review-c2/`.

**Ergebnis: 6 × K1, 11 × K2, 9 × K3.** So würde ich die Seiten nicht veröffentlichen.

Fundstellen: `S` = `MRG/DiagrammSchimmel.lean`, `N` = `MRG/DiagrammNachfolge.lean`, `U` = `MRG/DiagrammUmbau.lean`, `K` = `MRG/DiagrammKuendigung.lean`.
„Belegt“ heißt: am gelesenen Text. „Vermutung“ ist eigens so bezeichnet.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Umbau: Böden und Fliesen als „frei“ (`U:82`, `U:92`, Bild umbau-miete, Frage `klein` und Kasten `u-frei`)

* **Dort:** „Sicher nur Kleinigkeiten, die Sie leicht rückgängig machen (Malen, Boden, Fliesen)?“ → „Frei: unwesentliche, leicht entfernbare Änderungen brauchen keine Zustimmung.“
* **Norm:** § 10 Abs 3 Z 3 MRG zählt „die gänzliche Erneuerung eines schadhaft gewordenen Fußbodens“ zu den Aufwendungen zur **wesentlichen** Verbesserung (§ 9). RS0069659 (5 Ob 7/86 u. a.): unwesentlich sind nur Änderungen, „die geringfügig, nicht erheblich und leicht wieder zu beseitigen sind, schutzwürdigen Interessen des Vermieters nicht widersprechen und Bestand und Wert des Mietgegenstandes nicht beeinträchtigen können“. Die letzten beiden Bedingungen fehlen im Bild.
* **Fall:** Die Mieterin schlägt die alten Fliesen ab oder reißt den Parkett heraus, weil das Bild beide als Beispiel nennt. Folge: keine Anzeige, Rückbau und Schadenersatz, kein Ersatz nach § 10 Abs 2, im schlimmen Fall Kündigung (§ 30 Abs 2 Z 3) oder Aufhebung (§ 1118).
* **Vorschlag:** „Sicher nur Kleinigkeiten wie Ausmalen oder ein lose verlegter Teppich, leicht rückgängig zu machen und ohne Nachteil für die Wohnung? (Fliesen, Parkett, Wände gehören nicht dazu.)“ Außerdem gilt der Kasten auch außerhalb des § 9 (er steht vor der Frage `voll`): „Ein Vertrag kann strenger sein“, falls kein Vollbereich.

### K1-2 Ausnahmetext: „Ferien- oder Zweitwohnung bis 6 Monate“ (`K:75`; trifft die schon veröffentlichten Bäume Kündigung, Befristung, Miethöhe und den Nachfolgebaum)

* **Dort:** „(Dienst-, Heim-, Ferien- oder Zweitwohnung bis 6 Monate; …)“. Vorher stand „Ferienwohnung, berufliche Zweitwohnung bis 6 Monate“: Der Fehler ist durch diesen Branch neu.
* **Norm:** § 1 Abs 2 Z 4 MRG (Zweitwohnung „zu Zwecken der Erholung oder der Freizeitgestaltung“) hat **keine Dauergrenze**. Z 3 verlangt: höchstens ein halbes Jahr, Kategorie A oder B, „nur zum schriftlich vereinbarten Zweck“ als Zweitwohnung „wegen eines durch Erwerbstätigkeit verursachten vorübergehenden Ortswechsels“. Beide verlangen einen gewöhnlichen Aufenthalt anderswo.
* **Fall:** Ferienwohnung am See, auf drei Jahre gemietet. „Ferien … bis 6 Monate? Sicher nein.“ Im Kündigungsbaum folgt: „Das ist keine Kündigung: Ihr Vermieter kann nur über das Gericht kündigen.“ Das ist falsch; der Brief kann wirken, und der Mieter steht ohne Wohnung da. Umgekehrt liest sich jede befristete Zweitwohnung bis 6 Monate (auch ohne beruflichen Anlass) als Ausnahme.
* **Vorschlag:** „(Dienst- oder Heimwohnung; Ferien-Zweitwohnung; Zweitwohnung aus beruflichem Anlass bis 6 Monate; bei Vertrag ab 2002 auch …)“.

### K1-3 Untervermieten, Genossenschaft: „Verbot wirkt nicht“ (`U:170–171`, `U:179`, Bild umbau-untervermieten)

* **Dort:** „Gilt das Mietrechtsgesetz voll, oder ist es eine gemeinnützige Wohnung?“ ja → „sicher keinen wichtigen Grund?“ ja → „Ohne wichtigen Grund hilft dem Vermieter das Verbot nicht.“
* **Norm:** § 11 Abs 2 MRG: „Abs. 1 gilt nicht“ für Wohnungen einer gemeinnützigen Bauvereinigung mit eingeschränktem Personenkreis (§ 8 Abs 2 Z 1 oder 2 WGG). Dort gilt das Verbot ohne wichtigen Grund.
* **Fall:** Werkswohnungs-Genossenschaft mit Verbot im Vertrag; der Mieter folgt dem Bild, vermietet ein Zimmer unter und wird gekündigt. Der Seitenpunkt „Genossenschaft“ sagt das Gegenteil des Bildes; wer nur das Bild sieht, geht in die Irre.
* **Vorschlag:** Vor `grund` eine Frage „Genossenschaft nur für Beschäftigte bestimmter Betriebe oder Berufe?“ (ja oder weiß nicht → „Verbot gilt“). Den Seitenpunkt genauso fassen; er trifft nicht alle Genossenschaften.

### K1-4 Untervermieten: Teilweitergabe fehlt, „weiß nicht“ geht den freien Weg (`U:167`)

* **Dort:** „Geben Sie die ganze Wohnung weiter und brauchen Sie sie sicher nicht bald selbst?“ Alles andere → weiter bis „Offen: Ohne Verbot dürfen Sie meist untervermieten“ oder „Verbot wirkt nicht“.
* **Norm:** § 30 Abs 2 Z 4 Satz 2 MRG: Die teilweise Weitergabe „kommt einer gänzlichen Weitergabe gleich, wenn die nicht weitergegebenen Teile der Wohnung nicht zur Befriedigung des Wohnbedürfnisses … regelmäßig verwendet werden“. Der Branch modelliert genau das (`weitergabeGilt30Z4`), das Bild fragt es aber nicht; `LageS.ganz` nennt es nur im Kommentar. Satz 1: gekündigt werden kann, wer die Wohnung nicht „offenbar in naher Zeit“ für sich oder Eintrittsberechtigte „dringend benötigt“.
* **Fall:** Jemand zieht zur Partnerin, vermietet zwei Zimmer und behält das dritte als Abstellraum: „ganze Wohnung? nein“ → „meist dürfen Sie“ → Kündigung. Ebenso: zwei Jahre im Ausland, unsicher, ob man zurückkommt („weiß nicht“) → freier Weg.
* **Vorschlag:** „Wohnen Sie selbst sicher weiter regelmäßig in der Wohnung?“ (ja → weiter; nein oder weiß nicht → Kasten `s-ganz`, ergänzt um „Ausnahme: Sie brauchen die Wohnung offenbar bald dringend wieder, oder der Vermieter hat zugestimmt“).

### K1-5 Nachfolge: Kasten „Ausnahme“ ohne die 14 Tage (`N:105`, `N:116`, Kasten `t-ausnahme`)

* **Dort:** Schon „weiß nicht“ bei der Ausnahmefrage endet hier: „Offen: Gilt eine Ausnahme, gibt es keinen Eintritt …; Sofort beraten lassen und dem Vermieter schreiben, ob Sie bleiben wollen.“
* **Norm:** § 14 Abs 2 MRG: Eintritt kraft Gesetzes, wenn nicht „binnen 14 Tagen nach dem Tod“ bekanntgegeben; mit dem Eintritt Haftung für Mietzins und Verbindlichkeiten des Verstorbenen. Gilt die Ausnahme nicht, ist genau das die Lage.
* **Fall:** Der Sohn weiß nicht, ob das Haus zwei oder drei Wohnungen hat, will nicht bleiben, wartet auf den Beratungstermin in drei Wochen und haftet für den Rückstand. Keine Frist, keine Haftung steht im Kasten.
* **Vorschlag:** Kasten ergänzen: „Wichtig: Gilt keine Ausnahme, sind Sie automatisch Mieter. Wollen Sie das nicht, sagen Sie es dem Vermieter binnen 14 Tagen ab dem Tod (mit Nachweis).“ Außerdem, dass bei einer Ausnahme Erben und Vermieter mit der gesetzlichen Frist kündigen können (§ 1116a).

### K1-6 Erfundene Schriftform beim Ablehnen (`N:89`, `N:123`, `site/nachfolge-diagramm.md:27`, `site/beitraege/fristen/MRG.md`)

* **Dort:** „Haben Sie dem Vermieter schon binnen 14 Tagen **geschrieben**, dass Sie nicht bleiben?“; „muss das dem Vermieter binnen 14 Tagen … **schriftlich** sagen“; „dem Vermieter schriftlich ablehnen“.
* **Norm:** § 14 Abs 2 MRG sagt nur „bekanntgeben“. Keine Form.
* **Fall:** Die Tochter hat der Vermieterin am dritten Tag mündlich abgesagt. Frage `verz`: „geschrieben? nein“ → „sind Sie automatisch Mieter und haften“. Sie zahlt fremde Rückstände, obwohl sie wirksam abgelehnt hat (beweisen muss sie es freilich).
* **Vorschlag:** „Haben Sie dem Vermieter binnen 14 Tagen gesagt oder geschrieben, dass Sie nicht bleiben?“; Seite und Fristenzeile: „bekanntgeben, am besten schriftlich mit Nachweis; es muss rechtzeitig beim Vermieter ankommen“. Ebenso `a-ja` (`N:190`): § 12 Abs 2 verlangt „unverzüglich anzuzeigen“, nicht schriftlich.

## K2: zu weit oder ungedeckt

### K2-1 Mitmieter und Untermieter fehlen (`N`, Bild 1, Kästen `t-kreis`, `t-haushalt`, `t-bedarf`)

* 3 Ob 241/14h (RS0130041): Auch das Mitmietrecht geht nach § 14 über, es wächst dem anderen Mitmieter nicht zu; der Mitmieter „ist schon Wohnungs(mit)mieter“ und hat kein Eintrittsrecht. Wer selbst im Vertrag steht und anderswo wohnt, liest „kein Eintritt … Der Vertrag geht an die Erben“ und hält das eigene Mietrecht für verloren.
* „Der Vertrag geht an die Erben“ (`t-kreis`, `t-haushalt`) ist auch falsch, wenn eine andere Person eintritt (§ 14 Abs 2: „mit Ausschluß anderer zur Erbfolge berufenen Personen“).
* § 14 Abs 2 gilt nur „nach dem Tod des **Hauptmieters**“. War der Verstorbene Untermieter, endet das Bild trotzdem bei „automatisch Mieter und haften“.
* **Vorschlag:** Zwei Sätze vor dem Bild oder als erste Fragen: „Stehen Sie selbst im Mietvertrag? Dann bleiben Sie Mieter.“ „War die verstorbene Person nur Untermieter? Dann gilt dieser Baum nicht.“ In `t-kreis`: „Tritt niemand sonst ein, geht der Vertrag an die Erben.“

### K2-2 Kasten `e-gleich` verlangt „volljährig sind“ (`N:150`)

* **Dort:** „Erhöhen darf er erst, wenn alle diese Personen ausgezogen oder volljährig sind.“
* **Norm:** § 46 Abs 2: „… auf Dauer die Wohnung verlassen haben oder volljährig **geworden** sind.“ Das „geworden“ trifft nur die, die als Minderjährige eingetreten sind.
* **Fall:** Die Witwe ist volljährig, also dürfte er nach dem Kasten sofort erhöhen; sie stimmt zu.
* **Vorschlag:** „Erhöhen darf er erst, wenn Ehe- oder Partnerperson und Lebensgefährte ausgezogen sind und eingetretene Kinder ausgezogen oder volljährig geworden sind.“

### K2-3 § 20 Abs 1 Z 1 lit c WGG nicht im Bild (Punkt 7d; `N:104`, `t-eintritt`, `a-ja`)

Bei diesen Verträgen sind die §§ 12 bis 14 MRG „nicht anzuwenden“. Die erste Frage bestätigt dagegen ausdrücklich „Dann gelten diese Regeln auch im kleinen Haus“, und der Baum führt bis „automatisch Mieter“ bzw. „Sie dürfen abtreten“. Der Seitenpunkt nennt nur Heim, betreutes Wohnen, Sanierung; lit c erfasst auch Verträge mit Betreuungs- oder Pflegepersonen und mit Angehörige Pflegenden (cc) und Gastverträge im Studentenheim (ee). Es muss ins Bild, mindestens als Nebensatz in `t-eintritt` und `a-ja`: „Nicht bei Heim-, Betreuungs-, Pflege- und Sanierungsverträgen einer Genossenschaft.“

### K2-4 4,51 € je m² auch für Genossenschaftswohnungen (`N:152`, Bild nachfolge-miete)

§ 20 Abs 1 Z 1 lit b WGG: „46 – dessen Abs. 2 jedoch nach Maßgabe der §§ 13 Abs. 4 und 6 und 39 Abs. 18 Z 2 dieses Bundesgesetzes“. Weder `zins46` noch das Bild kennen das; der Baum fragt nicht nach Genossenschaft. Welche Grenze stattdessen gilt, habe ich nicht geklärt. **Vorschlag:** „Genossenschaft: eigene Grenze, prüfen lassen.“

### K2-5 „betreutes Wohnen“ ist zu weit (`K:75`, `S` Frage `aus`)

§ 1 Abs 2 Z 1a: nur Wohnungen, die „von einer karitativen oder humanitären Organisation im Rahmen **sozialpädagogisch** betreuten Wohnens“ vermietet werden. Im Alltag heißt „betreutes Wohnen“ meist die Seniorenwohnung, für die das MRG gilt (§ 12 Abs 3 setzt es voraus). Eine Seniorin oder ihr Ehemann liest „Ausnahme“: kein Kündigungsschutz, kein Eintritt. **Vorschlag:** „sozialpädagogisch betreutes Wohnen (Hilfsorganisation)“. Die Grenze „Vertrag ab 2002“ ist richtig: Die Fassung 2001 (`NOR12037203`) hat keine Z 1a.

### K2-6 Ausziehen bei Gesundheitsschaden ohne Erklärung (`S:180`, `r-gefahr`; Seitenpunkt „Bei Gefahr gehen“)

§ 1117 gibt das Recht, „von dem Vertrag ohne Kündigung abzustehen“. Das muss man dem Vermieter erklären; wer nur auszieht, schuldet weiter Miete. RS0020854: Bei geringfügigen, leicht behebbaren Mängeln ist zuerst eine Frist zur Behebung zu setzen. Die Frage nennt „kein Wasser“, was ein Rohrbruch für einen Tag sein kann. **Vorschlag:** „… dürfen Sie den Vertrag sofort auflösen. Erklären Sie das schriftlich. Nicht bei Mängeln, die rasch behoben werden; vorher beraten lassen.“

### K2-7 Nach der Kürzung: keine Frist, kein Termin, keine Rettung (`S:134`, `z-gekuerzt`)

Der Kasten sagt „Bei einer Kündigung oder Klage: sofort beraten lassen“. Es fehlt, dass gegen die gerichtliche Aufkündigung eine kurze Frist für Einwendungen läuft (vier Wochen, § 562 ZPO, hier nicht neu gelesen; Teil 1 nennt sie), dass man Termine wahrnehmen muss, und dass Zahlung **bis zum Schluss der Verhandlung** die Wohnung retten kann, wenn kein grobes Verschulden vorliegt (§ 33 Abs 2 und 3 MRG, nur im Geltungsbereich; Höhe lässt das Gericht vorab beschließen). **Vorschlag:** „Kommt ein Schreiben vom Gericht: Frist am Blatt beachten, sofort beraten, offenen Betrag noch vor Ende der Verhandlung zahlen.“

### K2-8 „auch wenn Sie anderes unterschrieben haben“ (`S:108`, `m-gemindert`)

§ 1096 Abs 1 Satz 3 verbietet nur den Verzicht „**im voraus**“. Wer nach Auftreten des Mangels eine Einigung unterschreibt (etwa „keine Minderung, dafür neue Fenster“), kann gebunden sein; das Bild sagt das Gegenteil. **Vorschlag:** „auch wenn im Mietvertrag ein Verzicht steht.“

### K2-9 Rückbau ohne Bedingung; Ersatzfrist fehlt (`site/umbau-diagramm.md:25`)

„Beim Auszug kann der Vermieter verlangen, dass Sie den alten Zustand herstellen.“ § 9 Abs 3 erlaubt das nur bei wesentlichen Änderungen außerhalb des Abs 2 und nur, wenn er die Zustimmung davon abhängig gemacht hat (bei Zustimmungsfiktion also nicht; ob § 1109 ABGB darüber hinausgeht, habe ich nicht geprüft). Wer ein neues Bad wieder herausreißt, verliert auch den Ersatz nach § 10. Dessen Frist braucht der Leser: schriftlich mit Rechnungen, bei einvernehmlicher Auflösung oder eigener Kündigung binnen 14 Tagen (§ 10 Abs 4), sonst verloren.

### K2-10 Airbnb-Verweis führt Mieter in den Eigentümerbaum (`site/umbau-diagramm.md:26`)

Der verlinkte Baum gilt für die eigene Eigentumswohnung in Wien und kann „ERLAUBT“ ausgeben (Wohnsitz behalten, höchstens 90 Tage). Für Mieter kommen Vertrag, § 11 und § 30 Abs 2 Z 4 (unverhältnismäßig hoher Erlös, auch bei Teilen) dazu. **Vorschlag:** „Als Mieter: Tageweise Vermieten bringt meist viel mehr als Ihre Miete und kann zur Kündigung führen. Der verlinkte Baum gilt nur für Eigentümer.“

### K2-11 Abtretung: Enkel in der Seniorenwohnung, gemeinsamer Haushalt (`N:179 ff.`, `a-ja`)

§ 12 Abs 3 schließt „Verwandte in absteigender Linie“ aus, der Kasten nur „Kinder“ (Bild 1 sagt richtig „Kinder und Enkel“). Und § 12 Abs 1 verlangt, „im gemeinsamen Haushalt in der Wohnung“ gewohnt zu haben; die Fragen sagen nur „wohnt mit Ihnen dort“. Eine WG-artig nebeneinander lebende erwachsene Tochter beantwortet das mit ja. Außerdem gilt „seit Hochzeit“ nur für Ehe- und Partnerpersonen, „seit Geburt“ nur für Kinder.

## K3: kleiner

1. **`U:168` „deutlich mehr, als angemessen“:** Maßstab ist die eigene Miete samt Leistungen (§ 30 Abs 2 Z 4, § 11 Abs 1 Z 2); „weiß nicht“ geht den freien Weg. Seitenpunkt zu § 26: Bei **Teil**vermietung (der häufige Fall) gilt der dem Teil entsprechende Betrag (Abs 2), befristet 25 % weniger (Abs 3). Zustimmung des Vermieters, die eine Kündigung ausschließt (8 Ob 32/23y), kommt nicht vor.
2. **Bevorzugte Änderungen:** Antenne nur, wenn kein Anschluss möglich oder zumutbar ist (§ 9 Abs 2 Z 5, ebenso § 16 Abs 2 Z 2 WEG). Im Eigentumsbild fehlt die Solaranlage am Reihenhaus oder Einzelhaus; Beschattung nur „harmonisch einfügend“, Stecker-Solaranlage nur an Balkon oder Terrasse (§ 16 Abs 5). `w-ver`: Die Fiktion verlangt Übersendung an die Anschrift nach § 24 Abs 5, ein Aushang genügt nicht. `u-bev`, `u-nein`, `w-wid`, `w-alle`: „Bis zur Entscheidung nicht bauen“ fehlt.
3. **`e-hoch`:** Die Erhöhung kann drei Jahre rückwirkend verlangt werden (RS0048293, Rechtssatz im Modulkopf von `MRG.BestimmungenBestehendeMietvertraege`); sie braucht ein schriftliches Begehren einen Monat vor dem Zinstermin (§ 46b); Unwirksamkeit ist binnen drei Jahren ab dem Begehren geltend zu machen (§ 46 Abs 2, § 16 Abs 8). „Prüfen lassen“ ohne Frist genügt nicht.
4. **`N` Frage `alt`:** § 46 erfasst Verträge, die „am 1. März 1994 bestehen“, nicht nur „vor März 1994“.
5. **`r-klein` (`S:187`):** § 8 Abs 1 verlangt „warten **und instand halten**“; der Kasten sagt nur „warten“. Zudem landet hier jeder nicht genannte Schaden, auch ein großer, unter „Kleine Schäden“.
6. **`m-melden` (`S:107`):** „Bis dahin Miete ganz zahlen“: ergänzen „danach unter Vorbehalt, siehe Bild 2“.
7. **Eintritt:** Die Frage `kreis` nennt Urenkel und Urgroßeltern nicht (gerade Linie). Die Haftung umfasst alle „Verbindlichkeiten“, bei mehreren jede Person für alles; die Seite sagt nur „offene Miete“. Die 14 Tage laufen ab dem Tod, auch wenn man später davon erfährt.
8. **Handy:** `nachfolge-eintritt` 997 pt, `umbau-miete` 951 pt, `schimmel-reparatur` 884 pt breit (Ziel unter 800 pt). Die PNG-Ansichten in `baum/c2/png` zeigen noch die alten Texte vor dem Merge; der aktuelle Stand wurde damit nicht angesehen.
9. **Kopf `MRG/Erhaltung.lean:17`** (Punkt 7e): siehe unten.

## Antworten zu Punkt 7

**(a) Voll zahlen unter Vorbehalt.** Der Rat trägt. 8 Ob 526/90: Überzahlung nach § 1431 rückforderbar bei Irrtum über Art oder Ausmaß; „auch eine unter Vorbehalt geleistete Zahlung könnte der Mieter zurückverlangen“; ausgeschlossen nur bei voller Zahlung in Kenntnis aller Umstände. Ebenso der allgemeine Rechtssatz zur Zahlung unter Vorbehalt (4 Ob 132/62 u. a., zuletzt 2025). 7 Ob 242/01s ist eine abgewiesene Feststellungsklage: **Wenn** die Mieterin ihr Vorbringen beweisen kann, trifft sie bei Fehleinschätzung der Höhe kein grobes Verschulden, und sie kann nach § 33 Abs 2 nachzahlen. Die Seite überzeichnet das Risiko nicht („kann zur Kündigung führen“); es fehlt nur der Rettungsweg für schon Gekürzte (K2-7). Verjährung der Rückforderung: nicht geklärt.

**(b) 14 Tage.** Beginn mit dem Tod (Todestag zählt nicht, § 902 Abs 1; nicht neu abgerufen), Ende mit dem 14. Tag; fällt er auf Sonn- oder Feiertag, der nächste Werktag (§ 903; Samstag nach BGBl 1961/37, nicht abgerufen). Gegenüber dem Vermieter; nach dem Wort „bekanntgeben“ muss es ihn rechtzeitig erreichen (eigene Auslegung, keine Entscheidung dazu gefunden: Rechtssatzsuche mit zwei Suchformen). Der frühere Tag im Modell ist unbedenklich. Auf der Fristenseite steht trotz `todVersicherten` der richtige Text „Tod der Mieterin oder des Mieters“ (Spalte in `MRG.md`, `ab_wann` in der JSON überschreibt „Tod der versicherten Person“); `verify/test_uebersicht_beitraege.py`: OK (selbst ausgeführt). Nur der Lean-Name passt nicht.

**(c) Offene Angaben.** Nein, keine führt zu „tritt nicht ein“. Am Baum belegt: Jedes verneinende Blatt hängt an einem sicheren Wert (`sicherNein` nur bei `.nein`: `kreis`, `haus`, `drei`, `wirt`; `nurJa` nur bei festem `ja`/`nein`: `bedarf`, `senior`, `verz`). Offen bei `ausnahme` führt zum Kasten `t-ausnahme` („Offen“), dort aber mit dem Fehler K1-5.

**(d)** Ja, ins Bild (K2-3).

**(e)** Beide gelesen: 3 Ob 195/21d ganz, 9 Ob 4/23p (195 000 Zeichen) nur die Stellen zur Therme. Beide tragen den Satz: Rz 3 in 3 Ob 195/21d (Zurückweisungsbeschluss, Anlassfall Geschäftslokal), Punkt 17.2 in 9 Ob 4/23p, jeweils für den **Teil**anwendungsbereich. Dort sollte stehen: „RS0134743 (9 Ob 4/23p, 24. 1. 2024, Punkt 17.2; 3 Ob 195/21d, 26. 1. 2022, Rz 3: Zurückweisungsbeschluss zu einem Geschäftslokal); von beiden die Stelle zur Therme gelesen“.

**(f)** Nicht richtig: Ferienwohnung und berufliche Zweitwohnung sind vermengt (K1-2), „betreutes Wohnen“ ist zu weit (K2-5). Verloren gehen der berufliche Anlass (ebenso, wie schon vorher, Schriftlichkeit, Kategorie A/B und der gewöhnliche Aufenthalt anderswo). Ja, „bis 6 Monate“ liest sich jetzt auch für Ferienwohnungen. Dienst-, Heimwohnung, Zwei-Wohnungs-Haus, Dachboden und die Grenze 2002 stimmen. Beherbergung (Hotelzimmer) fehlt im Kasten, die Seiten nennen sie.

**(g)** Bestätigt: Von den 13 Modulen unter `Pruefungen/` erreicht keines über Importe ein geändertes Modul (Importkette mit Skript verfolgt; keines importiert die Wurzel `AustrianLawLean`).

## Geprüft und in Ordnung

* Minderung kraft Gesetzes, eigenes Verschulden nur bei späterem Mangel, Anzeige bzw. Kenntnis mit der Ausnahme unverschuldeter Unkenntnis (RS0126618, 5 Ob 176/23b), Hinnahme.
* Bild „Wie zahlen“ sonst; § 3 Abs 2 Z 1, 2, 2a, 3 MRG; § 14a Abs 2 Z 2b WGG (Kleinigkeiten, Glühbirnen, Malerei, Tapeten).
* Kreis der Eintrittsberechtigten, Lebensgefährte (drei Jahre oder gemeinsamer Bezug, Wirtschaftsgemeinschaft), Spitalsaufenthalt (1 Ob 578/91), Seniorenwohnung in Bild 1, eingetragene Partner (§ 43 Abs 1 Z 10 EPG), Jahreszahlen der Abtretung.
* § 9: Fiktion nach zwei Monaten ab Zugang; Anzeige muss ein ausreichendes Bild geben (5 Ob 199/03f). § 16 Abs 2 und 5 WEG im Übrigen. § 1098 und § 11 Abs 1 außerhalb der genannten Punkte.

## Nicht geprüft

* Kein Lean-Lauf, keine Mutation, kein Gate, kein Seitenbau; Sätze und Modelle nur gelesen.
* Wortlaut Art 4 WRN 2015 samt Übergangsrecht (`ris.py`: nichts gefunden); der Wert 4,51 € an der Kundmachung; MieWeG; BGBl 1961/37; § 562 ZPO.
* RS0024625, RS0118666, RS0021324, RS0119040 nicht selbst gelesen. 8 Ob 526/90, 5 Ob 199/03f, 1 Ob 578/91, 9 Ob 4/23p nur in den tragenden Stellen; 7 Ob 242/01s, 8 Ob 32/23y, 3 Ob 195/21d, 3 Ob 241/14h in Begründung bzw. rechtlicher Beurteilung.
* Keine Suche beim VfGH, VwGH oder in zweiter Instanz.
