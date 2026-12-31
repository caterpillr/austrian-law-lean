# Review baum-i: Schaden und Haftung (30. Dezember 2026)

Stand: Commit `d08bad2d4` gegen `origin/main`. 18 Bilder `site/dot/schaden-*.dot` (Fragen und Kästen), die vier Seiten `site/schaden-*.md`, die zwei Fristenbeiträge, die Ergänzungen in `EKHG/Haftung.lean`, `VOEG/Anspruch.lean`, `KHVG/Direktanspruch.lean`, die Vergleichssätze der Diagramm-Module. Normtext aus den Gesamtfassungen im RIS-Zwischenspeicher (26. bis 30. Dezember 2026). Judikatur: eigene Abfragen am 30. Dezember 2026, **nur Rechtssätze gelesen, keine Entscheidungstexte**. An Lean, Seiten und Bildern nichts geändert. Kein Bau, kein Gate, Lean nicht ausgeführt.

**Ergebnis: 10 × K1, 14 × K2, 8 × K3. So sollte der Teil nicht veröffentlicht werden.** Die schweren Fehler liegen in Weichen und Kästen, die die Vergleichssätze nicht prüfen, und in Wegen, die ganz fehlen.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Wer selbst gelenkt hat, liest: Das EKHG gilt nicht
`schaden-kfz`, Frage „insasse“, Kasten „k-insasse“.
**Dort:** „Waren Sie verletzt als Insasse gegen den Willen des Halters, oder haben Sie beim Betrieb mitgearbeitet (z. B. gelenkt)?“ ja → „Gegen dieses Fahrzeug gilt das Gesetz so nicht.“
**Norm:** § 3 EKHG (`NOR40055771`): „Im Falle der Tötung oder Verletzung eines durch die Eisenbahn oder das Kraftfahrzeug **beförderten** Menschen ist dieses Bundesgesetz **hinsichtlich der befördernden** Eisenbahn oder des befördernden Kraftfahrzeugs insofern nicht anzuwenden, als der Verletzte … 3. beim Betrieb … tätig war.“ OGH RS0108191 (nur Rechtssatz) liest Z 3 ebenfalls für Beförderte.
**Schaden:** Eine Motorradfahrerin wird von einem Auto angefahren. Sie hat „gelenkt“, antwortet ja, gibt den Anspruch ohne Verschulden auf und erfährt nichts von der Anzeige binnen 3 Monaten. Das ist der häufigste Unfall überhaupt. Auch wer außerhalb eines Autos hilft (schiebt, belädt) und überfahren wird, ist nicht „befördert“.
**Vorschlag:** „Sind Sie **in diesem Fahrzeug** mitgefahren, und zwar ohne Willen des Halters oder als jemand, der dort gearbeitet hat (z. B. als Lenker)?“ Kasten: „… Gegen **das Fahrzeug, in dem Sie saßen**, …“.
**Dazu:** `insasseAusgenommen` hat keine Eingabe „befördert“. Der Docstring nennt sie („gegenüber dem befördernden Fahrzeug“), die Funktion nicht. `sonder_kfz_ausnahmen_wie_modell` findet den Fehler deshalb nicht.

### K1-2 Meldung an die Versicherung hemmt, das Bild sagt „verjährt“
`schaden-frist-drei` (Frage „hemm“, Kasten „d-verj“), `schaden-frist-hemmung` (Kasten „h-nichts“), Seite `schaden-frist-diagramm.md`, „Mahnen hilft nicht“.
**Dort:** Die Liste in „hemm“ nennt Klage, Anerkenntnis, Vergleich, Ehe oder Vertretung, Minderjährigkeit. Sonst „Wahrscheinlich verjährt“. Bild 3: „Mahnungen, Briefe und E-Mails unterbrechen nichts. Nur Klage oder Anerkenntnis.“
**Norm:** § 27 Abs 2 KHVG (`NOR12154651`): Nach Meldung an den Versicherer „ist die Verjährung bis zur Zustellung einer schriftlichen Erklärung des Versicherers, daß er den Schadenersatzanspruch ablehnt, gehemmt“, und die Hemmung wirkt „auch … gegen den ersatzpflichtigen Versicherten“ (Satz 3, „und umgekehrt“). OGH RS0065855 (nur Rechtssatz): Fortlaufshemmung. Ebenso § 6 Abs 1 AHG (Aufforderung) und § 12 Abs 2 VersVG (eigene Versicherung).
**Schaden:** Unfall 2022, der Versicherung des anderen gemeldet, nie abgelehnt. 2026 liest die Geschädigte „Wahrscheinlich verjährt“ und „nichts unterbricht“. Sie gibt einen offenen Anspruch auf. Das Unfallbild sagt das Gegenteil („Ihre Meldung hemmt“).
**Vorschlag:** In „hemm“ ergänzen: „oder haben Sie den Anspruch der Versicherung gemeldet (beim Staat: schriftlich aufgefordert) und keine schriftliche Ablehnung?“ In „h-nichts“: „Ausnahme: Meldung an die Haftpflichtversicherung und Aufforderung an den Staat halten die Frist auf.“

### K1-3 Kurze Sonderfristen fehlen, das Bild schickt zu drei Jahren
`schaden-frist-welche`, Fragen „rech“, Kästen „w-normal“, „w-rech“.
**Dort:** Wer keine der fünf Gruppen trifft, liest „Allgemeine Frist für Schadenersatz“ (drei Jahre). „Rechnung, Miete oder Lohn“ → „3 Jahre ab Fälligkeit“.
**Norm:** § 1111 ABGB (`NOR12018840`): Der Vermieter muss Schäden am Mietstück „längstens binnen Einem Jahre nach Zurückstellung … gerichtlich fordern; sonst ist das Recht erloschen.“ § 6 DHG (`NOR12095209`): Ansprüche zwischen Dienstgeber und Dienstnehmer aus minderem Versehen „erlöschen, wenn sie nicht binnen sechs Monaten … gerichtlich geltend gemacht werden.“
**Schaden:** Ein Vermieter wartet zwei Jahre wegen des kaputten Bodens. Ein Betrieb wartet ein Jahr wegen des beschädigten Firmenwagens. Beide haben nichts mehr. Die Fristenseite des Projekts nennt § 1111 selbst (Zeile 386). „Nicht im Baum“ erwähnt beides nicht.
**Dazu (nicht geprüft, weil nicht im RIS-Gesetzestext):** Beim Lohn gelten oft Verfallfristen aus Kollektivvertrag oder Arbeitsvertrag von wenigen Monaten. „3 Jahre ab Fälligkeit“ ohne diesen Satz ist gefährlich.
**Vorschlag:** Eine Frage vor „rech“: „Geht es um Schäden an einer vermieteten Sache oder zwischen Arbeitgeber und Arbeitnehmer?“ → Kasten „Vorsicht: 1 Jahr ab Rückgabe, 6 Monate im Arbeitsverhältnis, bei Lohn oft noch kürzer. Sofort beraten.“

### K1-4 Herabfallende Äste und Gegenstände: zwei Haftungen fehlen ganz
`schaden-wer`, `schaden-weg` (Kasten „weg-leicht“), `schaden-gebaeude` (Kasten „geb-kein“).
**Dort:** Kein Bild kennt Bäume oder aus Wohnungen fallende Sachen. Ein Ast auf dem Weg führt zu „So haftet der Halter nicht, wenn es nur leichte Fahrlässigkeit war“. Ein Blumentopf vom Balkon führt zu „Die Haftung für Bauwerke passt nicht. Verschulden (Bild 2) …“.
**Norm:** § 1319b Abs 1 ABGB (`NOR40261136`): Beim Umstürzen eines Baumes oder Herabfallen von Ästen „haftet der Halter des Baumes …, wenn er diesen durch Vernachlässigen der erforderlichen Sorgfalt … verursacht hat“ (leichte Fahrlässigkeit genügt). § 1318 (`NOR12019061`): Bei Herabfallen, Herauswerfen oder Herausgießen aus einer Wohnung „haftet derjenige, aus dessen Wohnung … die Sache herabgefallen ist“, ohne Verschulden. Beide sind im Repo modelliert (`ABGB/WohnungBaumHaftung.lean`).
**Schaden:** Geschädigte geben den Anspruch auf oder glauben, sie müssten Verschulden beweisen.
**Vorschlag:** Im Startbild zwei Fragen mit je einem Kasten (Baum: § 1319b; aus einer Wohnung gefallen oder geworfen: § 1318). In „weg-leicht“ und „geb-kein“ je ein Satz.

### K1-5 Unschuldig in Haft: „So haftet der Staat nicht“
`schaden-amt`, Frage „rw“, Kasten „m-nichts“.
**Dort:** „War das Verhalten rechtswidrig und hat die Person schuldhaft gehandelt?“ nein → „So haftet der Staat nicht.“
**Norm:** § 2 Abs 1 Z 2 und 3 StEG 2005 (`NOR40124551`): Ersatz steht auch zu, wer festgenommen oder in Haft gehalten und „in der Folge … freigesprochen oder außer Verfolgung gesetzt wurde“, und nach Wiederaufnahme, ohne Verschulden eines Organs. § 5 Abs 2: mindestens 20 Euro je Hafttag. § 8 Abs 1: drei Jahre.
**Schaden:** Eine freigesprochene Person aus der U-Haft liest, sie bekomme nichts, und lässt die drei Jahre verstreichen.
**Vorschlag:** Vor „rw“: „Waren Sie in Haft oder wurden Sie verurteilt und dann freigesprochen oder eingestellt?“ → Kasten „Eigene Entschädigung ohne Verschulden (mit Ausnahmen). 3 Jahre. Finanzprokuratur auffordern.“

### K1-6 Firma haftet auch für ihre Leitungsleute
`schaden-helfer`, Frage „untuechtig“, Kasten „selbst“.
**Dort:** Ohne Vertrag und ohne Untüchtigkeit: „So haftet er nicht.“
**Recht:** OGH RS0009113 (§§ 26, 1315; nur Rechtssatz, ständig, zuletzt 2025): Die juristische Person haftet „für das Verschulden der Personen …, die in ihrer Organisation eine leitende Stellung innehaben und dabei mit eigenverantwortlicher Entscheidungsbefugnis ausgestattet sind“.
**Schaden:** Ein Passant wird durch eine Anordnung der Filialleitung oder Bauleitung geschädigt. Er liest, die Firma hafte nicht, und hält sich an eine Person, die vielleicht nicht zahlen kann. Gegen die Firma läuft die Frist weiter.
**Vorschlag:** Frage davor: „Ist der andere eine Firma oder ein Verein, und hat die Person dort etwas zu entscheiden (Geschäftsführung, Filial- oder Bauleitung)?“ ja → „Dann haftet die Firma wie für eigenes Verschulden.“

### K1-7 „Sie verlieren nicht alles“ stimmt nicht
`schaden-verschulden`, Kästen „klaegert“ und „entlt“.
**Recht:** § 1304 ABGB; OGH RS0027202 (nur Rechtssatz, ständig, zuletzt 2026): „Das weitaus überwiegende Verschulden des Beschädigten hebt die Haftung des anderen Teiles gänzlich auf.“
**Schaden:** Wer zahlen soll, glaubt, er müsse jedenfalls einen Teil zahlen, und zahlt oder anerkennt. Wer selbst fast allein schuld war, klagt mit falscher Erwartung und trägt die Kosten.
**Vorschlag:** „Ihre Mitschuld kürzt den Ersatz. War fast alles Ihre Schuld, kann er ganz wegfallen.“

### K1-8 Arbeitsunfall im Verkehr: die Bilder 8 und 9 werden ausgeschlossen
`schaden-wer`, Kasten „b-arbeit“.
**Dort:** „… (Verkehrsunfall: bis zur Versicherungssumme). Sachschaden, Kollegen ohne Aufsicht und Fremde: **Bilder 2 bis 7** bleiben.“
**Norm:** § 333 Abs 3 ASVG (`NOR12093871`): Abs 1 und 2 sind „nicht anzuwenden, wenn der Arbeitsunfall durch ein Verkehrsmittel eingetreten ist, für dessen Betrieb … eine erhöhte Haftpflicht besteht.“ Dann gilt auch das EKHG samt § 18.
**Schaden:** Ein Arbeiter wird im Firmenbus verletzt, den der Chef schuldhaft schlecht gewartet hat. Er kommt nie zu Bild 9 und zeigt den Unfall nicht binnen 3 Monaten an.
**Vorschlag:** „Bei einem Unfall mit Auto oder Bahn: Bild 8 und 9, Anzeige binnen 3 Monaten.“

### K1-9 Unabwendbares Ereignis: falsche Sorgfalt, Betriebsgefahr fehlt
`schaden-kfz`, Frage „entlastet“, Kästen „k-frei“, „k-haftet“.
**Dort:** „… trotz aller gebotenen Sorgfalt **aller Beteiligten**?“ ja → „So haftet der Halter nicht.“
**Norm:** § 9 Abs 2 EKHG (`NOR12026259`): Sorgfalt müssen nur „der Betriebsunternehmer oder Halter als auch die mit Willen … beim Betrieb tätigen Personen“ beachtet haben, **und** der Unfall darf „nicht unmittelbar auf die durch das Verhalten eines … Dritten oder eines Tieres ausgelöste **außergewöhnliche Betriebsgefahr**“ zurückgehen. Das Verhalten der Geschädigten ist gerade ein Beispiel für ein unabwendbares Ereignis.
**Schaden:** Beide Rollen. Der Halter, dem ein Kind vor das Auto läuft, antwortet „nein“ (das Kind war nicht sorgfältig) und liest, er hafte. Die Geschädigte, bei deren Unfall der Lenker wegen eines Rehs das Auto verrissen hat, antwortet „ja“ und gibt auf, obwohl der Halter haftet (`verreissen_haftet_trotz_sorgfalt`).
**Vorschlag:** „Kann der Halter beweisen: kein Fehler am Fahrzeug, er und seine Leute haben jede Sorgfalt beachtet, und das Auto ist nicht außer Kontrolle geraten (Schleudern, Verreißen)?“

### K1-10 Abgelehnt, aber „Die Versicherung darf noch prüfen“
`schaden-unfall-zahlung`, Fragen „abg“, „monate“, Kasten „z-warten“.
**Dort:** Ablehnung ohne Gründe oder ohne Hinweis → „abg“ nein → „Haben Sie vor mehr als 2 Monaten Geld verlangt und noch keine Entscheidung?“ nein (es gibt ja eine) → „Die Versicherung darf noch prüfen.“ Ebenso bei einer Teilzahlung oder einem Nein nach drei Wochen.
**Norm:** § 11 Abs 1 VersVG (`NOR12037662`): fällig mit Beendigung der Erhebungen. Wer ablehnt, hat sie beendet. § 12 Abs 2 und 3 (`NOR40138454`): Ohne begründete Entscheidung bleibt die Verjährung gehemmt (höchstens 10 Jahre), die Jahresfrist beginnt nicht.
**Schaden:** Die Versicherte wartet, obwohl sie sofort klagen könnte.
**Vorschlag:** Zweite Frage: „Hat sie überhaupt schon Nein gesagt oder nur einen Teil gezahlt?“ → „Sie können klagen. Die Jahresfrist läuft erst nach einem Nein mit Gründen und Hinweis. Verlangen Sie das schriftlich.“

## K2: zu weit, ungedeckt oder irreführend

**K2-1 `frist-drei`, „d-tat“: 30 Jahre ohne Gegner.** § 1489 Satz 2 (`NOR12019236`). RS0133583 (nur Rechtssatz) begründet die lange Frist mit der eigenen Strafbarkeit (Täter, verantwortlicher Verband). Für Dienstgeber ohne VbVG, Aufsicht oder Halter ist das nicht belegt; nach § 6 Abs 1 AHG sind es beim Staat 10 Jahre, § 17 EKHG kennt keine Ausnahme für Straftaten. Das Opfer lässt die Frist gegen den Zahlungsfähigen verstreichen. Außerdem verlangt die Norm Taten, „die **nur** vorsätzlich begangen werden können“. Vorschlag: „30 Jahre gegen den Täter. Gegen andere (Firma, Aufsicht, Staat, Halter) rechnen Sie mit 3 Jahren.“

**K2-2 `frist-hemmung`, „h-klage“: Spätfolgen fehlen.** RS0087613 (nur Rechtssatz): Vorhersehbare Folgeschäden lösen keine neue Frist aus, dagegen hilft nur die Feststellungsklage. Wer nur Schmerzengeld eingeklagt hat, endet bei „h-klage“ und erfährt das nie (die Frage „kuenf“ liegt hinter „nein“). Vorschlag: in „h-klage“: „Sie unterbricht nur, was Sie einklagen. Für künftige Folgen Feststellung verlangen.“

**K2-3 `frist-hemmung`, „anerk“ und „h-neu“: Teilzahlung und Zeitpunkt.** RS0034464 (nur Rechtssatz): Teilzahlung unterbricht nur, „wenn zweifelsfrei ist, daß der Schuldner … nur einen Teil seiner Schuld abtragen will“. § 1497 (`NOR12019245`): Anerkenntnis „vor dem Verlaufe der Verjährungszeit“. Eine Versicherung, die „ohne Anerkennung“ zahlt, verlängert nichts. Vorschlag: „vor Ablauf anerkannt (eine Teilzahlung nur, wenn klar ist, dass mehr geschuldet wird)“.

**K2-4 `frist-hemmung`, „h-vgl“.** „Gespräche verlängern die Frist nicht“ stimmt für den Fristlauf (RS0034636), aber RS0034501 und RS0034942 geben eine Ablaufhemmung. Wer nach Fristende noch verhandelt, hält sich für verloren. Vorschlag: „Liefen die Gespräche über das Fristende hinaus: sofort klagen, es kann noch gehen.“

**K2-5 `verschulden`, „pflicht“.** „… eine Pflicht … aus dem Gesetz“ bejaht jede Person, die geschädigt wurde. Bei Schutzgesetzen trägt die Umkehr (RS0112234: objektive Übertretung genügt; nur Rechtssatz), bei der allgemeinen Pflicht, niemanden zu schädigen, nicht (§ 1296). Die Umkehr verlangt zudem den Beweis der Übertretung. Vorschlag: „aus einem Vertrag oder aus einer bestimmten Schutzvorschrift (z. B. Verkehrsregel, Räumpflicht)?“ Außerdem fehlt: Reiner Vermögensschaden ohne Vertrag wird meist nicht ersetzt.

**K2-6 `unfall-fachverband`, „schwer“ und „f-nosach“.** § 4 Abs 6 VOEG (`NOR40256436`): schwere Körperverletzung „im Sinn des § 84 Abs. 1 StGB“, also auch eine mehr als 24 Tage dauernde Gesundheitsschädigung oder Berufsunfähigkeit. Laien halten das nicht für „schwer“ und verzichten auf den Sachschaden. Vorschlag: „schwer verletzt (z. B. Knochenbruch oder mehr als 24 Tage krank)“.

**K2-7 `unfall-fachverband`: nur Fahrzeuge, die unter das Gesetz fallen.** Die Fragen „flucht“ und „ohne“ fragen nicht, was für ein Fahrzeug es war. § 4 Abs 1: „versicherungspflichtiges Fahrzeug“; § 6 Abs 2: sonst nur ab mehr als 25 km/h oder mehr als 25 kg und 14 km/h. Bei Flucht eines Fahrrads oder eines leichten E-Scooters steht „Der Fachverband zahlt“, das ist falsch. Vorschlag: erste Frage „War es ein Auto, Motorrad, Moped oder ein schweres oder schnelles E-Fahrzeug?“

**K2-8 `unfall-regress`: „höchstens 11 000 €“ ohne „vielleicht gar nichts“.** § 6 Abs 1, 1a, 2 und 3 VersVG (Verschulden, Kausalität, Kündigung binnen eines Monats), § 5 Abs 3 und § 11 Abs 3 KHVG: Rückgriff nur gegen den, der die Leistungsfreiheit herbeigeführt hat. Der Halter, der einem Freund ohne Schein nichts ahnend das Auto lieh, liest „Zurück verlangen kann sie höchstens 11 000 €“. Auch bei „r-alk“ bleiben andere Vorwürfe (ohne Lenkberechtigung) offen, die das Bild dann nicht mehr abfragt. Vorschlag: in „r-grenze“: „Oft gar nichts: wenn Sie nichts dafür können oder es den Schaden nicht beeinflusst hat. Nur wer selbst verletzt hat, muss zahlen.“

**K2-9 `weg`, „vertr“ und „weg-leicht“.** § 1319a gilt nur für Flächen, die „von jedermann unter den gleichen Bedingungen“ benützt werden dürfen (Abs 2). Für Privatwege, Höfe, Stiegenhäuser gilt er nicht. Auch Kunden ohne Kauf (Parkplatz, Geschäft) haben schon Schutzpflichten des Betreibers auf ihrer Seite (nicht an Rechtsprechung geprüft). Das Bild sagt ihnen „So haftet der Halter nicht, wenn es nur leichte Fahrlässigkeit war“. Vorschlag: Frage „Darf dort jeder gehen oder fahren?“; nein → Verschulden (Bild 2).

**K2-10 `weg`, „eis“.** § 93 Abs 1 StVO: Gehsteige „in einer Entfernung von nicht mehr als 3 m“, ohne Gehsteig „der Straßenrand in der Breite von 1 m“, Fußgängerzone und Wohnstraße 1 m (Abs 1a); ausgenommen unverbaute land- und forstwirtschaftliche Grundstücke. Wer am Straßenrand ohne Gehsteig stürzt, antwortet „nein“. Vorschlag: „auf dem Gehsteig oder, wo keiner ist, am Straßenrand, neben einem Haus“. Dachlawinen (Abs 2) kommen in keinem Bild vor.

**K2-11 `wer`, Startbild: nur ein Kasten.** Überschrift „Mehreres kann zugleich gelten“, aber nach dem ersten Ja ist Schluss. Wessen Auto eine Kuh oder ein Hund beschädigt, landet bei „Halter haftet ohne Verschulden: Bild 8“ und erfährt nichts vom Tier. Vorschlag: in „b-kfz“: „Waren ein Tier, der Weg oder ein Produkt beteiligt, auch dort weiterlesen (Bilder 5, 7, 10).“

**K2-12 `unfall-fachverband`, „f-ausland“.** § 8 Abs 3 VOEG: vier Wochen Frist; Abs 4: keine Entschädigung, wenn schon gerichtlich gegen Schädiger oder Versicherer vorgegangen wurde. Der Kasten sagt nur „Fristen dort beachten“. Vorschlag: beides nennen („oft nur 4 Wochen; vorher nicht klagen, ohne beraten zu sein“).

**K2-13 „Was bewiesen ist“ sagt mehr als die Sätze.** Frist-Seite: „vergleichen die Jahreszahlen in den Kästen mit den Modellen“ – `frist_zahlen_wie_modell` vergleicht Modellkonstanten mit Zahlen im Satz, kein Kasten kommt vor. Unfall-Seite: „die Grenzen des Rückgriffs … entsprechen den Modellen“ – ebenso nur Konstanten; `unfall_direkt_wie_modell` wertet nur einen Weg aus und zeigt sonst eine Modelleigenschaft. Siehe unten.

**K2-14 `helfer`, „selbst“: Vertrag zugunsten Dritter.** Wer nicht selbst Vertragspartner ist (Kind der Mieterin, Mitbewohner), kann aus dem Vertrag Schutz haben. Dann gilt § 1313a statt § 1315 (allgemeine Lehre, nicht an der Judikatur geprüft). Vorschlag: in „vpfl“: „… Ihnen oder jemandem, mit dem Sie wohnen oder für den Sie mitgeschützt sind“.

## K3: klein

1. `kinder`, „aelter“: „Die Eltern haften dann nicht wegen verletzter Aufsicht.“ § 1309 gilt nur für Unmündige und Unvernünftige; ob Eltern Mündiger aus § 1295 haften können, habe ich nicht belegt gefunden. Besser „meist nicht“.
2. `kinder`, „aufsp“: § 1310 (Kind zahlt, wenn von der Aufsicht nichts zu bekommen ist) fehlt.
3. `verschulden`, „klaegert“: „sonst je zur Hälfte, wenn …“ ist unverständlich.
4. `produkt`: „p-neu“ ohne nächsten Schritt (Produkt aufheben, Hersteller anschreiben). Bei „Mensch und Sache“ prüft der Weg § 2 Z 1 PHG (Sache im Unternehmen) nicht.
5. `unfall-direkt`: „d-melden“ sagt nicht, dass der Direktanspruch trotzdem besteht. Bei „nein“ und noch offenen vier Wochen klingt „Sonst …“ richtig. Die Anzeige an den Halter (3 Monate) fehlt im Bild; die Seite nennt sie.
6. `unfall-direkt`, „erm“: „nein“ führt sofort zum Fachverband, auch während die Polizei noch sucht. Ein Satz „Halter über die Polizei ausforschen“ fehlt.
7. `amt`, „m-fordern“: Die Aufforderung ist eine Sollvorschrift (§ 8 AHG; Klage davor kostet nur Kostenersatz). Vor Fristende heißt das: zur Not klagen.
8. `frist-welche`, „w-versvg“: „(bis Mai 2027)“ liest sich, als ende dann die Klagefrist jeder Ablehnung. Besser „bei Ablehnungen bis Mai 2027“.

## Vergleichssätze: wo die Auswertung über alle Antworten fehlt und machbar ist

Alle Lagen sind endliche `Wertung`- und `Bool`-Kombinationen, `decide` oder `cases` reicht.

| Baum | Heute | Fehlt |
|---|---|---|
| verschulden, helfer | einzelne Punkte | alle Antworten gegen `verschuldenGilt…`, `haftungBesorgungsgehilfe` (samt `unklar`) |
| kinder, tier | teilweise | „herausgefordert“, „unmündig: nein“, „unklar“ bei Verwahrung, Reizen mit „unklar“ |
| weg | nur Blatt „halter“ | die übrigen Blätter (verboten, leicht, kein Mangel, offen) |
| frist-drei, frist-hemmung | je ein Weg | alle Antworten gegen `klageFolge`, `klageWirkt`, Hemmungen |
| frist-welche | keiner | Zuordnung Blatt → Jahreszahl |
| unfall (4) | je ein bis zwei Wege | Blatt gegen `fallNachAbs1W`, `sachersatzCent`, `anspruch`, Fälligkeit |
| amt, produkt, start | einzelne Ausnahmen | die übrigen Weichen (`AHG`, `PHG`) |

Vollständig: gebaeude, kfz (ohne Insassen und Benützer), anzeige. „Steht das Ergebnis in der Eingabe?“: Bei `frist_vergleich_wie_modell` folgt das Ergebnis aus der Voraussetzung `¬klage ≤ ende`; der Satz sagt nur, dass Vergleichsgespräche nichts retten, was er laut RS0034942 gerade nicht immer tut (der Parameter `a` entscheidet nur zwischen „verjährt“ und „Einrede unwirksam“, beides ungleich „rechtzeitig“).

## Modell

* `insasseAusgenommen`: ohne Eingabe „befördert“ (K1-1).
* `benuetzer`, `anzeigeVerlust`, `anspruchNachVerletzung`, `verjaehrungJahre`, `hoechstfristJahre`, `anzeigeFristWochen`: am Wortlaut richtig; alle Eingaben werden gelesen. § 6 Abs 2 Satz 2 EKHG (angestellter Benützer kann sich nach ABGB befreien) ist nicht abgebildet.
* Die übrigen tragenden Modelle habe ich am Normtext der Bilder gespiegelt, nicht Zeile für Zeile neu gelesen.

## Fristenseite

Die zwei neuen Zeilen stimmen mit § 18 EKHG und § 29 KHVG. „Kenntnis von …“ als Ereignis passt zur Praxis der Seite (§ 1489-Zeile: „Kenntnis von Schaden und Schädiger“). Kein Widerspruch gefunden. Die vorhandene § 1111-Zeile belegt K1-3.

## Beantwortete Fragen aus dem Auftrag

**Unfall.** Ablehnung: bestätigt (K1-10); Teilzahlung ebenso. § 12 Abs 3: Aufhebung durch VfGH ab 1. Juni 2027, „offen“ für alte Ablehnungen ist richtig gezeichnet. Die Hemmung steht in § 27 Abs 2 KHVG (nicht § 28). Vier Wochen noch offen: Text passt (K3-5). Ob die Meldung an die Versicherung die Anzeige nach § 18 EKHG ersetzt: **offen** (0 Treffer); der Kasten „a-jetzt“ rät richtig, beiden anzuzeigen. 220 € richtig (§ 4 Abs 6, nicht bei unversichertem Fahrzeug, wie gezeichnet). 11 000 / 22 000 € richtig. „Schriftlich bestreiten“ bei laufendem Verfahren: unschädlich, aber siehe K2-8. „Eine Woche“ belegt (§ 6 Abs 1 KHVG). Polizei bei Verletzten: nicht an § 4 StVO neu geprüft.

**Frist.** Sonderfristen: bestätigt (K1-3). Satz 2: K2-1. „Frühestens ab 18“ deckt § 1494 Abs 2 Satz 2. Meldung und Aufforderung hemmen: bestätigt (K1-2). Teilzahlung: K2-3. Vergleich: K2-4. Verjährungsverzicht fehlt (§ 1502 verbietet nur den Verzicht im Voraus).

**Wer haftet.** Reihenfolge: K2-11. Fahrrad und Fußgänger landen richtig beim Verschulden. § 333: K1-8. Vermögensschaden: K2-5. § 1315 richtig wiedergegeben; Repräsentanten: K1-6. DHG-Mäßigung beim zahlenden Dienstnehmer (§ 2 DHG) fehlt, sollte mit K1-3 genannt werden. Beweislast § 1309: **verworfen**, der Kasten ist richtig (RS0027400: Geschädigte beweisen die Vernachlässigung, Aufsicht ihre Schuldlosigkeit). § 1320 richtig samt Almabsatz. § 1319 richtig. § 93 und § 1319a: K2-9, K2-10. Beträge 2 130 000 / 1 340 000 / 6 450 000 € richtig. „Mehr als 10 km/h“ richtig; E-Scooter und E-Mopeds nach KFG nicht geprüft. Anzeigebild: Der Kasten „a-weg“ ist richtig (nur EKHG verloren). Produkt: PHG 2027 ist nach einer Websuche am 30. Dezember 2026 noch Regierungsvorlage (im Nationalrat seit 9. Dezember, Inkrafttreten voraussichtlich 1. April 2027, [oesterreich.gv.at](https://www.oesterreich.gv.at/de/Gesetzliche-Neuerungen/Regierungsvorlage/Produkthaftungsgesetz-2026), [usp.gv.at](https://www.usp.gv.at/aktuelles/gesetzliche-neuerungen/Regierungsvorlagen/Produkthaftungsgesetz-2027.html); nur Trefferliste gesehen). Die Seite ist richtig. Amt: § 2 Abs 2 und 3, § 6, § 8 AHG richtig; StEG: K1-5.

## Geprüft und richtig

§§ 17 und 18 EKHG; §§ 15, 16 (Beträge); § 6 (Dieb, Halter daneben); §§ 26, 27, 29 KHVG im Bild Direkt; § 7 Abs 1 KHVG; § 5 Abs 4 KHVG; § 4 Abs 1, 5 VOEG; §§ 11 Abs 1 und 2, 12 Abs 3 VersVG (bis auf K1-10); §§ 1308 bis 1310; § 1313a; § 1319; § 1320; PHG §§ 1, 2, 8, 13; § 6 AHG (Zahlen).

## Ungeprüft

Entscheidungstexte (nur Rechtssätze); Kollektivverträge und § 34 AngG; Polizeibefugnis-Entschädigungsgesetz (Schäden durch Zwangsgewalt ohne Verschulden); KFG zu E-Fahrzeugen; § 4 StVO; Bilder nicht neu als PNG angesehen; Lean nicht gebaut, Mutation nicht wiederholt.
