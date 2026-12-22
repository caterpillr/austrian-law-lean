import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.EO.Fristart78

/-!
# Vollzugsort, Auskunft, Bericht, Durchsuchung, Öffnen von Türen und Umfang der Exekution (§§ 25b, 25c, 25d, 26, 26a, 27 EO)

Das Modul erfasst den Ort des Vollzugs und das Aufsuchen anderer Orte (§ 25b Abs 1 und 2), die Auskunft aus der Zulassungsevidenz (§ 25b Abs 2a), das Überschreiten der Gebietsgrenzen und das Ersuchen eines anderen Vollstreckungsorgans (§ 25b Abs 3), die Aufforderung, sich zu melden (§ 25c), den Bericht mit der Frist von vier Monaten (§ 25d), die Durchsuchung, das Öffnen, die Zeugen und die Hilfe bei Widerstand (§ 26), das Öffnen von Haus- und Wohnungstüren mit Kostenvorschuss, Arbeitskräften und Kostenteilung (§ 26a) und den Umfang der Exekution (§ 27). Die Sperrzeit des § 26a Abs 1 Z 1 kommt aus `Mitwirkung27a` (`Mitwirkung27a.sperrzeit30`), die Fristen rechnen über `Grundlagen.Fristende` (`Grundlagen.Fristende.argKalender`) im offenen Rahmen `Bewilligung7.rahmen7`, die Frist des § 26a Abs 2 als Verfahrensfrist über `Fristart78.ende78` (der Rahmen ist derselbe wie `ZPO.Bevollmaechtigte34.tagesfristEndeOffen`, `Mitwirkung27a.rahmen7_wie_tagesfrist27a`). Das Überschreiten der Gebietsgrenzen (§ 25b Abs 3) ist an § 24 angeschlossen: wer als Vollstreckungsorgan einschreitet (`Vollstreckungsorgan24.vollstreckungsorgan24`, über `Mitwirkung27a.alsOrgan27a`) und ob es Gebiete gibt (`Vollstreckungsorgan24.aufteilung24`). Sichten über `Zustaendigkeit5b.Sicht5b` und `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 25b (`NOR40233539`), § 25c (`NOR40041554`), § 25d (`NOR40233540`), § 26 (`NOR40233541`), § 26a (`NOR40096247`), § 27 (`NOR40233542`).

Zitate:
* **§ 25b EO:**
  * § 25b Abs 1: „Das Vollstreckungsorgan hat den Vollzugsauftrag an dem im Antrag auf Exekutionsbewilligung genannten Ort zu vollziehen, außer es ist ihm bekannt, dass die Vollzugshandlung dort nicht durchgeführt werden kann.“
  * § 25b Abs 2: „Sind dem Vollstreckungsorgan Orte, wo die Exekution erfolgreich durchgeführt werden kann, bekannt oder können solche durch zumutbare Erhebungen von ihm in Erfahrung gebracht werden, so hat er diese von Amts wegen aufzusuchen.“
  * § 25b Abs 2a Satz 1: „Auf Anfrage des Gerichts haben der Bundesminister für Inneres aus der zentralen Zulassungsevidenz nach § 47 Abs. 4 KFG und die Gemeinschaftseinrichtung der zum Betrieb der Kraftfahrzeug-Haftpflichtversicherung berechtigten Versicherer aus der zentralen Evidenz nach § 47 Abs. 4a KFG im Wege der Datenfernverarbeitung mitzuteilen, welche Kraftfahrzeuge und Anhänger auf den Verpflichteten zugelassen sind und das zugewiesene Kennzeichen anzugeben.“
  * § 25b Abs 2a Satz 2: „Das Vollstreckungsorgan hat bei einer Exekution auf bewegliche Sachen die Anfrage vor dem auf einen Vollzugsauftrag folgenden Vollzugsversuch von Amts wegen durchzuführen.“
  * § 25b Abs 3 Satz 1: „Die Vollstreckungsorgane dürfen die Grenzen ihres Gebiets sowie die Grenzen des Bezirksgerichtssprengels überschreiten.“
  * § 25b Abs 3 Satz 2: „Sie dürfen stattdessen auch das nach dem voraussichtlichen Vollzugsort zuständige Vollstreckungsorgan um die Vornahme der Amtshandlung ersuchen.“
  * § 25b Abs 3 Satz 3: „Das ersuchte Vollstreckungsorgan wird dabei im Auftrag des Gerichts, das den Vollzug angeordnet hat, tätig.“
* **§ 25c EO:**
  * § 25c: „Wird der Verpflichtete bei einem Vollzugsversuch nicht angetroffen, so kann das Vollstreckungsorgan diesen auffordern, sich bei ihm zu melden, wenn der Zweck der Exekution dadurch nicht vereitelt wird.“
* **§ 25d EO:**
  * § 25d: „Das Vollstreckungsorgan hat über die Durchführung des Vollzugs oder die entgegenstehenden Hindernisse und spätestens vier Monate nach Erhalt des Vollzugsauftrags dem Gericht und dem betreibenden Gläubiger über den Stand des Verfahrens zu berichten, über die Durchführung des Vollzugs auch dem Verpflichteten.“
* **§ 26 EO:**
  * § 26 Abs 1 Satz 1: „Die Vollstreckungsorgane sind befugt, soweit es der Zweck der Exekution erfordert, die Wohnung des Verpflichteten, dessen Behältnisse, und wenn nötig, mit entsprechender Schonung der Person, selbst die vom Verpflichteten getragene Kleidung zu durchsuchen.“
  * § 26 Abs 1 Satz 2: „Verschlossene Haus-, Wohnungs- und Zimmertüren sowie verschlossene Behältnisse dürfen sie ungeachtet geringfügiger Beschädigungen zum Zweck der Exekution öffnen lassen; Haus- und Wohnungstüren durch Auswechseln des Schlosses jedoch nur dann, wenn der Schlüssel zum neuen Schloss jederzeit behoben werden kann.“
  * § 26 Abs 1 Satz 3: „Wenn jedoch weder der Verpflichtete noch eine zu seiner Familie gehörende oder von ihm zur Obsorge bestellte volljährige Person anwesend ist, sind den vorerwähnten Exekutionshandlungen zwei vertrauenswürdige, volljährige Personen als Zeugen beizuziehen.“
  * § 26 Abs 1 Satz 4: „Die Vollstreckungsorgane dürfen Räume und Behältnisse durch das Anlegen eines Siegels sichern.“
  * § 26 Abs 2 Satz 1: „Die Vollstreckungsorgane können zur Beseitigung eines ihnen entgegengestellten Widerstands die den Sicherheitsbehörden zur Verfügung stehenden Organe des öffentlichen Sicherheitsdienstes unmittelbar um Unterstützung ersuchen.“
  * § 26 Abs 2 Satz 2: „Wegen Erwirkung militärischer Hilfe haben sie sich an den Vorsteher des Exekutionsgerichts zu wenden.“
  * § 26 Abs 3: „Bei Exekutionen gegen aktiv dienende Personen der bewaffneten Macht oder der Bundespolizei ist, wenn nicht Gefahr am Verzuge ist, behufs Beseitigung eines Widerstandes die Unterstützung des militärischen Vorgesetzten des Verpflichteten anzusuchen.“
* **§ 26a EO:**
  * § 26a Abs 1 Satz 1: „Verschlossene Haus- und Wohnungstüren dürfen geöffnet werden, wenn diese“
  * § 26a Abs 1 Z 1: „bei einem Vollzugsversuch, der bei Unternehmen zur Geschäftszeit, sonst an Samstagen, Sonntagen und gesetzlichen Feiertagen sowie von 22 bis 6 Uhr durchgeführt wurde, versperrt waren oder“
  * § 26a Abs 1 Z 2: „wahrscheinlich über vier Monate versperrt sein werden oder“
  * § 26a Abs 1 Z 3: „bei der dem Verpflichteten bekannt gegebenen Vollzugszeit versperrt sind oder“
  * § 26a Abs 1 Z 4: „die am Vollzugsort anwesende Person nicht öffnet und der betreibende Gläubiger nicht auf eine Öffnung verzichtet hat.“
  * § 26a Abs 2 Satz 1: „Das Vollstreckungsorgan hat den betreibenden Gläubiger zum Erlag eines Kostenvorschusses aufzufordern.“
  * § 26a Abs 2 Satz 2: „Dieser kann auch die zur Öffnung erforderlichen Arbeitskräfte bereitstellen, wenn er dies während der zum Erlag des Kostenvorschusses offen stehenden Frist bekannt gibt.“
  * § 26a Abs 3: „Die Kosten des Schlossers sind einstweilen vom betreibenden Gläubiger und bei Vorhandensein mehrerer betreibender Gläubiger von allen nach dem Verhältnis der vollstreckbaren Forderungen zu tragen.“
* **§ 27 EO:**
  * § 27 Abs 1: „Die Exekution darf nicht im weiteren Umfange vollzogen werden, als es zur Verwirklichung des in der Exekutionsbewilligung bezeichneten Anspruches notwendig ist.“
  * § 27 Abs 2: „Bei der Exekution zur Hereinbringung von Geldforderungen ist stets auch auf die bis zur Befriedigung des Gläubigers voraussichtlich noch erwachsenden Kosten Bedacht zu nehmen.“
  * § 27 Abs 3: „Werden die Vermögensobjekte nicht in der Exekutionsbewilligung genannt, so sind die Vermögensobjekte auszuwählen, die die umfassendste und schnellste Befriedigung des betreibenden Gläubigers bringen, wobei auf die Wahrung der Interessen des Verpflichteten Bedacht zu nehmen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 25b (1 Treffer), § 25c (0 Treffer), § 25d (0 Treffer), § 26 (3 Treffer), § 26a (1 Treffer), § 27 (13 Treffer, die ersten 10 gelesen). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 25b, LG für ZRS Graz **RGZ0000081** (`ECLI:AT:LG00638:2009:RGZ0000081`, 4R444/08f; 2009-04-22): »Die Partei hat kein Recht, die Erteilung einer Weisung dahin zu beantragen, dass gemäß § 25b Abs 2a EO idF EO-Nov 2008 (durch den Gerichtsvollzieher) Einsicht in die zentrale Zulassungsevidenz genommen wird.« Einordnung: Gericht zweiter Instanz zur Fassung der EO-Nov 2008; als Sicht der Rechtsprechung in `weisungsantrag25b` (siehe Spannungen).
* § 26, OGH **RS0000673** (`ECLI:AT:OGH0002:1984:RS0000673`, 3Ob33/84; 1984-05-30): »Können der Schlüssel oder die Legitimationsurkunde auf diese Weise nicht zustandegebracht werden, so kann das Vollstreckungsorgan sie auch gemäß § 26 EO beischaffen.« Einordnung: Anwendungsfall der Befugnisse des § 26 (`befugnis26`); die Herausgabe nach § 306 EO ist nicht modelliert.
* § 26, OGH **RS0000672** (`ECLI:AT:OGH0002:1980:RS0000672`, 12Os44/80; 1980-09-04): »Die Bestellung eines Schlossers zur Öffnung verschlossener Türen oder Behältnisse (§ 26 Abs 1 EO) zum Zwecke der (Fahrnis-) Exekution kommt nicht dem betreibenden Gläubiger, sondern dem Gerichtsvollzieher zu« Einordnung: `oeffnender26`; zum Verhältnis zu § 26a Abs 2 Satz 2 siehe Spannungen. Die Wirksamkeit trotz Abweichung von einer Dienstanweisung ist nicht modelliert.
* § 26, OGH **RS0000674** (`ECLI:AT:OGH0002:1980:RS0000674`, 12Os44/80; 1980-09-04): »§ 26 EO regelt generell die Rechte und Pflichten der Vollstreckungsorgane; § 349 Abs 1 (letzter Satz) EO ist insofern die spezielle Norm.« Einordnung: Bestätigt § 26 als allgemeine Regel; § 349 EO rechnet `Raeumung349`.
* § 26a, LG Wiener Neustadt **RWN0000024** (`ECLI:AT:LG00239:2017:RWN0000024`, 17R11/17i; 2017-04-20): »Nur eine gemäß § 26a EO zulässige Öffnung einer Haus- oder Wohnungstür stellt eine im Sinne des § 74 EO notwendige Maßnahme für den Fortgang des Exekutionsverfahrens dar.« Einordnung: Gericht zweiter Instanz; notwendige Bedingung für den Kostenersatz (`notwendigNach74_26a`) und Stütze der Lesart ‚abschließend‘ (`Lesart26a`).
* § 27, OGH **RS0016624** (`ECLI:AT:OGH0002:1994:RS0016624`, 1Ob505/94; 3Ob107/12z; 2012-09-19): »Zum Gesichtspunkt, den Verpflichteten nicht stärker zu belasten als nötig, gehört auch die Verpflichtung, eine zu erwirkende vertretbare Handlung mit einem zur zweckentsprechenden Rechtsverfolgung ausreichenden Minimalaufwand an Kosten auszuführen.« Einordnung: Anwendung des Abs 1 (`umfang27`, Wertung).
* § 27, OGH **RS0016623** (`ECLI:AT:OGH0002:1994:RS0016623`, 1Ob505/94; 1Ob219/98g; 1998-09-29): »Der Gesichtspunkt, den Verpflichteten nicht stärker zu belasten als nötig, spricht entscheidend dafür, einen Eingriff in das Eigentumsrecht des Verpflichteten auf das notwendige Maß zu beschränken.« Einordnung: Anwendung des Abs 1 (`umfang27`); die Haftung des Beklagten ist nicht modelliert.
* § 27, OGH **RS0016626** (`ECLI:AT:OGH0002:1994:RS0016626`, 1Ob505/94; 1Ob219/98g; 1998-09-29): »Dies ist bei der Exekutionsbewilligung, beim Exekutionsvollzug und auch nachher zu beachten.« Einordnung: Bestätigt Abs 1 (`umfang27`); die Bewilligung ist nicht Gegenstand des Moduls.
* § 27, OGH **RS0000676** (`ECLI:AT:OGH0002:1966:RS0000676`, 3Ob95/66; 1Ob510/84; 1Ob647/85; 3Ob2/93; 1Ob505/94; 1Ob219/98g; 1998-09-29): »Der Verpflichtete soll in der Verfügung über sein Vermögen nicht in einem größerem Maß gehindert werden, als es der Zweck der Exekution, nämlich die Befriedigung der vollstreckbaren Forderung notwendig macht« Einordnung: Bestätigt Abs 1 und 2 (`umfang27`, `weiterePfaendung27`).
* § 27, OGH **RS0000572** (`ECLI:AT:OGH0002:1978:RS0000572`, 3Ob120/77; 3Ob123/77; 3Ob34/81; 3Ob83/90; 1990-07-11): »Ein neuerliches Exekutionsgesuch ist daher nur abzuweisen, wenn aus dem Antrag oder Akteninhalt geschlossen werden kann, daß eindeutig, nicht bloß wahrscheinlich, eine Überdeckung vorliegt.« Einordnung: `abweisung27` (siehe Spannungen); die Häufung nach § 14 EO steht in `Bewilligung7`.
* § 27, OGH **RS0000680** (`ECLI:AT:OGH0002:1966:RS0000680`, 3Ob95/66; 8Ob591/78; 1979-02-15): »Eine analoge Anwendung der Bestimmung des § 41 Abs 2 EO ist dann gerechtfertigt, wenn auf Grund desselben Titels zwei Exekutionen durch zwangsweise Pfandrechtsbegründung hinsichtlich derselben Liegenschaften zur Sicherung derselben Forderung rechtskräftig bewilligt wurden.« Einordnung: Betrifft § 41 EO; nicht modelliert.
* § 27, OGH **RS0000551** (`ECLI:AT:OGH0002:1977:RS0000551`, 3Ob97/77; 3Ob77/77; 1977-09-13): »Im Exekutionsverfahren zur Hereinbringung einer Geldforderung kann der Gläubiger nach Willkür entscheiden, ob er ein schärferes oder ein milderes Exekutionsmittel ergreift« Einordnung: `wahlDesMittels27`; Abs 3 betrifft die Auswahl der Objekte, nicht des Mittels (`auswahl27`).
* § 27, OGH **RS0000577** (`ECLI:AT:OGH0002:1976:RS0000577`, 3Ob132/76; 1976-10-29): »In Fällen, in denen eine solche Bedachtnahme auf die beim anderen Gericht anhängige Exekution geboten ist, ist es vielmehr Sache des Verpflichteten, geeignete Anträge zu stellen.« Einordnung: Verfahren bei mehreren Gerichten; nicht modelliert.
* § 27, OGH **RS0000681** (`ECLI:AT:OGH0002:1976:RS0000681`, 3Ob132/76; 1976-10-29): »Gegenstände, die nach Behauptungen des Verpflichteten fremdes Eigentum sind, sind bei der Berechnung der bisher durch den Vollzug der Exekution erzielten Deckung nicht zu berücksichtigen.« Einordnung: `weiterePfaendung27` (Objekte mit behauptetem fremdem Eigentum zählen nicht).
* § 27, OGH **RS0000678** (`ECLI:AT:OGH0002:1972:RS0000678`, 3Ob135/72; 1972-11-09): »Bei Behandlung aufgelaufener, aber bisher noch nicht bestimmter Kosten im Falle eines Oppositionsgesuches ist es entweder möglich« Einordnung: Einstellung gegen Erlag bei der Oppositionsklage; nicht modelliert.
* §§ 25c und 25d: keine Treffer.

## Spannungen

### Den Schlosser bestellt das Vollstreckungsorgan, Arbeitskräfte darf der Gläubiger stellen
**Art:** Novelle

**Wortlaut:** § 26a Abs 2 Satz 2 EO: „Dieser kann auch die zur Öffnung erforderlichen Arbeitskräfte bereitstellen, wenn er dies während der zum Erlag des Kostenvorschusses offen stehenden Frist bekannt gibt.“ (`NOR40096247`)

**Rechtsprechung:** OGH RS0000672, Entscheidung von 1980: »Die Bestellung eines Schlossers zur Öffnung verschlossener Türen oder Behältnisse (§ 26 Abs 1 EO) zum Zwecke der (Fahrnis-) Exekution kommt nicht dem betreibenden Gläubiger, sondern dem Gerichtsvollzieher zu«

**Modell:** Der Rechtssatz stammt aus der Zeit vor § 26a. `oeffnender26` führt beides: Bestellung durch das Vollstreckungsorgan `besteht`, Bestellung durch den Gläubiger `ausgeschlossen`, Arbeitskräfte des Gläubigers nach § 26a Abs 2 Satz 2 wie `arbeitskraefte26a` (`oeffnen26_beispiele`, `arbeitskraefte26a_grenze`).

### Kein Antrag auf Weisung zur Abfrage der Zulassungsevidenz
**Art:** Gerichte

**Wortlaut:** § 25b Abs 2a Satz 2 EO: „Das Vollstreckungsorgan hat bei einer Exekution auf bewegliche Sachen die Anfrage vor dem auf einen Vollzugsauftrag folgenden Vollzugsversuch von Amts wegen durchzuführen.“ (`NOR40233539`)

**Rechtsprechung:** LG für ZRS Graz RGZ0000081, Entscheidung von 2009 (Gericht zweiter Instanz, Fassung der EO-Nov 2008): »Die Partei hat kein Recht, die Erteilung einer Weisung dahin zu beantragen, dass gemäß § 25b Abs 2a EO idF EO-Nov 2008 (durch den Gerichtsvollzieher) Einsicht in die zentrale Zulassungsevidenz genommen wird.«

**Modell:** Der Wortlaut sagt zu einem Antrag nichts; `weisungsantrag25b` rechnet beide Sichten (Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`; `abs2a25b_beispiele`). Ob die heutige Pflicht von Amts wegen (Satz 2) am Ergebnis etwas ändert, ist nicht geprüft.

### Abweisung wegen Überdeckung nur, wenn sie eindeutig ist
**Art:** Einschränkung

**Wortlaut:** § 27 Abs 1 EO: „Die Exekution darf nicht im weiteren Umfange vollzogen werden, als es zur Verwirklichung des in der Exekutionsbewilligung bezeichneten Anspruches notwendig ist.“ (`NOR40233542`)

**Rechtsprechung:** OGH RS0000572, zuletzt 1990: »Ein neuerliches Exekutionsgesuch ist daher nur abzuweisen, wenn aus dem Antrag oder Akteninhalt geschlossen werden kann, daß eindeutig, nicht bloß wahrscheinlich, eine Überdeckung vorliegt.«

**Modell:** `umfang27` und `weiterePfaendung27` rechnen den Umfang beim Vollzug; `abweisung27` gibt für ein neues Gesuch nur bei eindeutiger Überdeckung `besteht`, bei bloß wahrscheinlicher `ausgeschlossen` (`umfang27_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 26a neben § 26 (Abs 1 Satz 1):** Ob § 26a die Gründe für das Öffnen von Haus- und Wohnungstüren abschließend nennt oder neben § 26 Abs 1 Satz 2 tritt, sagt der Text nicht. `Lesart26a` führt beide Lesarten, `oeffnungTuer26a` gibt ohne Grund `offen`; mit Grund stimmen beide überein (`oeffnung26a_lesarten`).
* **6:00 Uhr und Samstag (§ 26a Abs 1 Z 1):** wie § 30 Abs 2 über `Mitwirkung27a.sperrzeit30`; ein Versuch um 6:00 Uhr gibt `offen` (`oeffnung26a_feiertag`).
* **Verschiebung der vier Monate (§ 25d):** Ob die Frist des Organs an einem Samstag, Sonntag oder Feiertag nach § 126 Abs 2 ZPO über § 78 Abs 1 EO endet, sagt der Text nicht; beide Enden (`berichtsfristEnde25d`, `berichtsfrist25d_feiertag`). Die Frist für den Kostenvorschuss (§ 26a Abs 2 Satz 2), deren Länge das Gesetz nicht nennt (Eingabe), ist eine Verfahrensfrist (`Fristart78`): Ein Ende an einem freien Tag rückt auf den nächsten Werktag.
* **Mehr als zwei Zeugen (§ 26 Abs 1 Satz 3):** ob ‚zwei‘ auch mehr zulässt, ist offen (`zeugenGenuegen26`).
* **Schlosstausch bei Zimmertüren und Behältnissen (§ 26 Abs 1 Satz 2):** Die Bedingung des jederzeit behebbaren Schlüssels nennt der Text nur für Haus- und Wohnungstüren; das Modell nimmt den Schlosstausch sonst als Art des Öffnens an (`oeffnen26`).
* **Versperrt (§ 26a Abs 1):** ‚Verschlossene‘ (Satz 1) und ‚versperrt sind‘ (Z 3) sind gleich gelesen; ist die Tür jetzt nicht versperrt, gibt § 26a in keiner Ziffer etwas (‚nicht geregelt‘, `oeffnung26a_nur_versperrt`).
* **Anfrage am Tag des Versuchs (§ 25b Abs 2a Satz 2):** ‚vor dem … Vollzugsversuch‘ verlangt eine Reihenfolge; am selben Tag kennt das Modell die Uhrzeit nicht (`anfrageVorVersuch25b`: `offen`).
* **Rundung (§ 26a Abs 3):** Das Verhältnis der Forderungen ergibt nicht immer ganze Cent; weniger als ein Cent daneben ist `offen` (`kostenanteil26a`).

## Befunde

Das Modul `Vollzugsort25b` bildet §§ 25b bis 27 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Frist des § 25d am 8. Dezember (`berichtsfrist25d_feiertag`):** Auftrag erhalten am 8. 8. 2026: Ende am Feiertag 8. 12. 2026 oder verschoben am 9. 12.; Bericht am 8. 12. `ja`, am 9. 12. `offen`, am 10. 12. `nein`. Auftrag am 9. 9. 2026: Ende am Samstag, 9. 1. 2027, verschoben auf Montag, 11. 1. 2027.
* **§ 26a Abs 1 Z 1 am 8. Dezember (`oeffnung26a_feiertag`):** Ein versperrter Versuch am Feiertag öffnet die Tür, einer am Montag, 7. 12., 10:00 Uhr nicht (`offen` zwischen den Lesarten), einer um 23:00 Uhr schon.
* **Lesarten (`oeffnung26a_lesarten`):** Für alle Lagen ist die Öffnung nach der einen Lesart genau dann zulässig, wenn nach der anderen.
* **Arbeitskräfte (`arbeitskraefte26a_grenze`):** Aufforderung am 24. 11. 2026 mit 14 Tagen: Die Frist endet am 9. 12.; Bekanntgabe am 8. und 9. 12. `besteht`, am 10. 12. ‚nicht geregelt‘.
* **Zuständigkeit (`ausserhalbDurch25b_nach24`, `ausserhalbDurch25b_beispiele`):** Für alle Eingaben besteht die Befugnis des § 25b Abs 3 nur für eine Person, die nach § 24 Abs 1 als Vollstreckungsorgan einschreitet, und nur außerhalb ihres Gebiets oder Sprengels; bei weniger als zwei Gerichtsvollziehern gibt es keine Gebiete nach § 24 Abs 2.
* **Nur verschlossene Türen (`oeffnung26a_nur_versperrt`):** Für alle Lagen mit nicht versperrter Tür gibt § 26a weder Befugnis noch Ausschluss.
* **Kosten (`kosten26a_beispiele`, `kosten26a_einziger`):** Verhältnis der Forderungen auf den Cent; ein einziger Gläubiger trägt für alle Beträge genau alles.
* **Umfang (`weiterePfaendung27_grenze`, `weiterePfaendung27_kosten_mono`):** Grenze auf den Cent; für alle Beträge erweitern künftige Kosten den zulässigen Umfang.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`; ausdrücklich ausgeschlossen (‚nur dann‘, ‚nicht im weiteren Umfange‘, ‚nur abzuweisen‘) = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚kann … wenn‘ (§ 25c, § 26a Abs 2 Satz 2) ist eine Befugnis, keine notwendige Bedingung; ‚soweit‘ (§ 26 Abs 1 Satz 1) ebenso.
* Tage als `KalenderTag`; die Fristen beginnen am Tag des Ereignisses (er zählt nicht mit); vier Monate über `Datum.plusMonate`. Unmögliche Eingaben (Bericht vor Erhalt, ‚früherer‘ Versuch danach, Forderung null) geben `none`.
* Beträge in Cent (`Nat`).
* Für § 25b Abs 3 rechnet `ausserhalbDurch25b`, wer nach § 24 Abs 1 als Vollstreckungsorgan einschreitet und ob es nach § 24 Abs 2 Gebiete gibt; ohne Aufteilung nach Gebieten ist das Gebiet der Sprengel. Die übrigen Funktionen nehmen an, dass die handelnde Person ein zuständiges Vollstreckungsorgan ist. Gerichte in § 25b Abs 3 Satz 3 sind Nummern.

## Mutationstest

Erster Lauf (`tools/mutiere.py`, `-j 1`, vor dem Review): 107 Mutanten, 89 gültig, 80 getötet, 9 überlebt, 18 ungültig, alle neun gleichwertig (Tausch vertauschbarer Argumente von `Wertung.und` und `Wertung.oder`; zwei davon betrafen Schalter der damals eigenen Fristrahmen, die es nicht mehr gibt). Handmutanten für `berichtAn25d`, `vorschuss26a`, `oeffnender26`, `notwendigNach74_26a`, `umfang27`, `abweisung27`: alle brechen den Bau.

Nachlauf nach dem Review (nur `anfrageVorVersuch25b`, `weisungsantrag25b`, `ausserhalbDurch25b`, `berichtsfristEnde25d`, `arbeitskraefte26a`, `grund26a`, `oeffnungNach26a`, `oeffnungTuer26a`): 35 Mutanten, 23 gültig, 21 getötet, 2 überlebt, 12 ungültig. Beide Überlebenden sind gleichwertig: Tausch der Argumente von `Wertung.oder` in `grund26a` (zweimal). Ohne gültigen Mutanten des Werkzeugs: `weisungsantrag25b`, `oeffnungNach26a`; sechs Handmutanten (Kopien unter dem Scratch-Verzeichnis, nicht im Repo: beide Sichten des Weisungsantrags vertauscht, unversperrte Tür `besteht`, Prüfung der versperrten Tür entfernt, ohne Grund abschließend ‚nicht geregelt‘, offener Grund `besteht`) brechen alle den Bau.

## Nicht modelliert

Alle Stellen der §§ 25b bis 27 sind zugeordnet. Ferner nicht abgebildet: die Datenfernverarbeitung und die Evidenzen nach § 47 KFG selbst (Eingabe), die Folgen eines Berichts- oder Anfrageversäumnisses (keine im Text), der Kostenersatz nach § 74 EO (nur die notwendige Bedingung nach RWN0000024), § 349 EO (RS0000674), § 306 EO (RS0000673), § 41 Abs 2 EO (RS0000680), die Anträge bei mehreren Gerichten (RS0000577) und die Einstellung gegen Erlag (RS0000678).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25b, 25c, 25d, 26, 26a, 27 EO, OGH RS0000672, RS0000572, RS0000681, RS0000551, LG für ZRS Graz RGZ0000081, LG Wiener Neustadt RWN0000024 | `berichtsfrist25d_feiertag`, `oeffnung26a_feiertag`, `oeffnung26a_lesarten`, `oeffnung26a_nur_versperrt`, `arbeitskraefte26a_grenze`, `kosten26a_einziger`, `weiterePfaendung27_kosten_mono`, `ausserhalbDurch25b_nach24`

namespace AustrianLawLean.EO.Vollzugsort25b

open AustrianLawLean.Grundlagen (Datum Uhrzeit)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Mitwirkung27a (zuvor27a Zeitpunkt30 frueher30 sperrzeit30 alsOrgan27a)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24 vollstreckungsorgan24 aufteilung24)

/-! ## Vollzugsort (§ 25b) -/

/-- Wo das Vollstreckungsorgan vollzieht (§ 25b Abs 1 und 2). -/
inductive Ort25b where
  /-- Der im Antrag auf Exekutionsbewilligung genannte Ort (Abs 1). -/
  | imAntragGenannt
  /-- Ein anderer Ort (Abs 2). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 25b Abs 1 und 2:** Hat das Vollstreckungsorgan den Ort aufzusuchen? Am im Antrag genannten Ort `besteht` die Pflicht, ‚außer es ist ihm bekannt, dass die Vollzugshandlung dort nicht durchgeführt werden kann‘ (dann `ausgeschlossen`, offen `offen`). An einem anderen Ort, wenn er als Ort erfolgreicher Durchführung bekannt ist oder durch zumutbare Erhebungen in Erfahrung gebracht werden kann (Abs 2, je eine Wertung): `besteht`; sonst ‚nicht geregelt‘.
    * @key p25b/abs1
    * @key p25b/abs2 -/
def aufsuchen25b (o : Ort25b) (bekanntUndurchfuehrbar bekanntErfolgreich zumutbarErmittelbar : Wertung) : Ausgang :=
  match o with
  | .imAntragGenannt => match bekanntUndurchfuehrbar with
    | .nein => .besteht
    | .ja => .ausgeschlossen
    | .offen => .offen
  | .anderer => folgeWenn (Wertung.oder bekanntErfolgreich zumutbarErmittelbar)

/-- Wer nach § 25b Abs 2a Satz 1 Auskunft gibt. -/
inductive Stelle25b where
  /-- Der Bundesminister für Inneres aus der zentralen Zulassungsevidenz (§ 47 Abs 4 KFG). -/
  | innenministerZulassungsevidenz
  /-- Die Gemeinschaftseinrichtung der Kfz-Haftpflichtversicherer aus der zentralen Evidenz (§ 47 Abs 4a KFG). -/
  | versichererEvidenz
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 25b Abs 2a Satz 1:** ‚Auf Anfrage des Gerichts‘ haben die beiden Stellen mitzuteilen, welche Kraftfahrzeuge und Anhänger auf den Verpflichteten zugelassen sind, mit dem Kennzeichen: Pflicht bei einer Anfrage, für andere Stellen oder ohne Anfrage ‚nicht geregelt‘.
    * @key p25b/abs2a/satz1 -/
def auskunft25b (anfrage : Bool) (s : Stelle25b) : Ausgang :=
  match anfrage, s with
  | true, .innenministerZulassungsevidenz => .besteht
  | true, .versichererEvidenz => .besteht
  | _, _ => .nichtGeregelt

/-- **§ 25b Abs 2a Satz 2:** Bei einer Exekution auf bewegliche Sachen hat das Vollstreckungsorgan die Anfrage ‚vor dem auf einen Vollzugsauftrag folgenden Vollzugsversuch von Amts wegen durchzuführen‘. Ergebnis: Ist die Pflicht vor dem Versuch am Tag `versuch` erfüllt? Lag die Anfrage vor dem Tag des Versuchs (`zuvor27a`), `besteht`; keine oder eine spätere Anfrage `ausgeschlossen` (‚vor‘); am selben Tag `offen` (die Reihenfolge innerhalb des Tages ist keine Eingabe). Ohne Exekution auf bewegliche Sachen sagt Satz 2 nichts (‚nicht geregelt‘); unmögliche Eingaben gibt es nicht. Eine Folge der Verletzung nennt Satz 2 nicht (Ordnungsvorschrift).
    * @key p25b/abs2a/satz2 -/
def anfrageVorVersuch25b (beweglicheSachen : Bool) (anfrage : Option KalenderTag) (versuch : KalenderTag) : Ausgang :=
  if beweglicheSachen then
    match zuvor27a anfrage versuch with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  else .nichtGeregelt

/-- **LG für ZRS Graz RGZ0000081 (zu § 25b Abs 2a idF EO-Nov 2008, je Sicht):** Hat eine Partei das Recht, eine Weisung zu beantragen, dass Einsicht in die zentrale Zulassungsevidenz genommen wird? Der **Wortlaut** sagt dazu nichts (‚nicht geregelt‘); nach der **Rechtsprechung** (Gericht zweiter Instanz, frühere Fassung) hat sie dieses Recht nicht (`ausgeschlossen`).
    * @key p25b/abs2a/satz2 -/
def weisungsantrag25b (s : Sicht5b) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => .ausgeschlossen

/-- Wie das Vollstreckungsorgan außerhalb seines Gebiets vorgeht (§ 25b Abs 3). -/
inductive Vorgehen25b where
  /-- Es überschreitet die Grenzen selbst (Satz 1). -/
  | selbst
  /-- Es ersucht das nach dem voraussichtlichen Vollzugsort zuständige Vollstreckungsorgan (Satz 2). -/
  | ersuchen
  deriving DecidableEq, Repr

/-- **§ 25b Abs 3 Satz 1 und 2:** Darf das Vollstreckungsorgan so vorgehen? Liegt der Vollzugsort außerhalb seines Gebiets oder Sprengels, ‚dürfen‘ es die Grenzen überschreiten (Satz 1) oder ‚stattdessen auch‘ das zuständige Organ ersuchen (Satz 2): beides `besteht`. Liegt er innerhalb, braucht es Abs 3 nicht (‚nicht geregelt‘).
    * @key p25b/abs3/satz1
    * @key p25b/abs3/satz2 -/
def ausserhalb25b (vollzugsortImEigenenGebiet : Bool) (v : Vorgehen25b) : Ausgang :=
  if vollzugsortImEigenenGebiet then .nichtGeregelt
  else match v with
    | .selbst => .besteht
    | .ersuchen => .besteht

/-- **§ 25b Abs 3 Satz 1 und 2 mit § 24 (Zuständigkeit):** Darf die Person `b` so vorgehen? Die Befugnis des Abs 3 hat nur ein Vollstreckungsorgan (§ 24 Abs 1, über `Mitwirkung27a.alsOrgan27a`). Ein eigenes Gebiet hat es, wenn die Geschäfte nach § 24 Abs 2 nach Gebieten aufzuteilen sind (`Vollstreckungsorgan24.aufteilung24`, mindestens zwei Gerichtsvollzieher am Gericht, Zahl `gerichtsvollzieherAmGericht`); sonst zählt nur die Grenze des Sprengels (Annahme: ohne Aufteilung ist das Gebiet der Sprengel). Liegt der Vollzugsort innerhalb, wie `ausserhalb25b` ‚nicht geregelt‘.
    * @key p25b/abs3/satz1
    * @key p25b/abs3/satz2 -/
def ausserhalbDurch25b (b : Bediensteter24) (besondererFall geeignet : Wertung) (gerichtsvollzieherAmGericht : Nat)
    (imEigenenGebiet imSprengel : Bool) (v : Vorgehen25b) : Ausgang :=
  let innerhalb := if aufteilung24 gerichtsvollzieherAmGericht = .besteht then imEigenenGebiet && imSprengel else imSprengel
  alsOrgan27a b besondererFall geeignet (ausserhalb25b innerhalb v)

/-- **§ 25b Abs 3 Satz 3:** ‚Das ersuchte Vollstreckungsorgan wird dabei im Auftrag des Gerichts, das den Vollzug angeordnet hat, tätig.‘ Wird das ersuchte Organ im Auftrag des Gerichts `g` tätig? Für das anordnende Gericht `besteht`; für ein anderes, auch das Gericht des ersuchten Organs, sagt Satz 3 nichts (‚nicht geregelt‘). Gilt nur beim Ersuchen.
    * @key p25b/abs3/satz3 -/
def imAuftrag25b (v : Vorgehen25b) (anordnendesGericht g : Nat) : Ausgang :=
  match v with
  | .ersuchen => if g = anordnendesGericht then .besteht else .nichtGeregelt
  | .selbst => .nichtGeregelt

/-! ## Kontaktaufnahme und Bericht (§§ 25c, 25d) -/

/-- **§ 25c:** Wird der Verpflichtete bei einem Vollzugsversuch nicht angetroffen, ‚kann‘ das Vollstreckungsorgan ihn auffordern, sich zu melden, ‚wenn der Zweck der Exekution dadurch nicht vereitelt wird‘: Befugnis (‚kann … wenn‘, keine notwendige Bedingung), sonst ‚nicht geregelt‘.
    * @key p25c/t1 -/
def aufforderung25c (nichtAngetroffen : Bool) (zweckNichtVereitelt : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool nichtAngetroffen) zweckNichtVereitelt)

/-- Worüber berichtet wird (§ 25d). -/
inductive Inhalt25d where
  /-- Die Durchführung des Vollzugs. -/
  | durchfuehrung
  /-- Die entgegenstehenden Hindernisse. -/
  | hindernisse
  /-- Der Stand des Verfahrens (spätestens vier Monate nach Erhalt des Vollzugsauftrags). -/
  | stand
  deriving DecidableEq, Repr

/-- An wen berichtet wird (§ 25d). -/
inductive Empfaenger25d where
  | gericht
  | betreibenderGlaeubiger
  | verpflichteter
  deriving DecidableEq, Repr

/-- **§ 25d (Empfänger):** Über Durchführung, Hindernisse und Stand ist dem Gericht und dem betreibenden Gläubiger zu berichten (`besteht`), ‚über die Durchführung des Vollzugs auch dem Verpflichteten‘; über Hindernisse und Stand nennt § 25d den Verpflichteten nicht (‚nicht geregelt‘).
    * @key p25d/t1 -/
def berichtAn25d (i : Inhalt25d) (e : Empfaenger25d) : Ausgang :=
  match i, e with
  | .durchfuehrung, _ => .besteht
  | _, .verpflichteter => .nichtGeregelt
  | _, _ => .besteht

/-- **§ 25d (Frist):** ‚spätestens vier Monate nach Erhalt des Vollzugsauftrags‘ (`Datum.plusMonate`, Klemmregel am Monatsende). Ob ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag verschoben wird (§ 126 Abs 2 ZPO über § 78 Abs 1 EO, Höchstfrist des Organs), sagt der Text nicht: der offene Rahmen `Bewilligung7.rahmen7` zwischen keiner Verschiebung und `Regel.zpo126`.
    * @key p25d/t1 -/
def berichtsfristEnde25d (k : Fristkalender) (erhalt : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate erhalt.val 4).toTag

/-- **§ 25d (rechtzeitig):** Ist der Bericht über den Stand am Tag `bericht` rechtzeitig? Die Wertung aus `berichtsfristEnde25d`. Bericht vor dem Erhalt des Auftrags: `none`.
    * @key p25d/t1 -/
def berichtRechtzeitig25d (k : Fristkalender) (erhalt bericht : KalenderTag) : Option Wertung :=
  if Datum.lt bericht.val erhalt.val then none else some ((berichtsfristEnde25d k erhalt).rechtzeitig bericht.val.toTag)

/-! ## Durchsuchung und Öffnen (§ 26) -/

/-- Was durchsucht oder versiegelt wird (§ 26 Abs 1). -/
inductive Objekt26 where
  | wohnung
  | behaeltnis
  /-- Die vom Verpflichteten getragene Kleidung. -/
  | kleidung
  /-- Ein anderer Raum (etwa Geschäftsräume). -/
  | andererRaum
  deriving DecidableEq, Repr

/-- Was das Vollstreckungsorgan tut (§ 26 Abs 1 Satz 1 und 4). -/
inductive Massnahme26 where
  | durchsuchen
  | siegeln
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1 Satz 1 und 4:** Befugnis zur Durchsuchung ‚soweit es der Zweck der Exekution erfordert‘ (Wertung): die Wohnung des Verpflichteten und seine Behältnisse, die getragene Kleidung ‚wenn nötig‘ (zweite Wertung, mit Schonung der Person); andere Räume nennt Satz 1 nicht (‚nicht geregelt‘). Siegel: ‚Räume und Behältnisse‘ dürfen gesichert werden (`besteht`), Kleidung nicht genannt. Ohne Erfordernis ‚nicht geregelt‘ (‚soweit‘ ist kein ‚nur‘; die Grenze zieht § 27 Abs 1, `umfang27`).
    * @key p26/abs1/satz1
    * @key p26/abs1/satz4 -/
def befugnis26 (m : Massnahme26) (o : Objekt26) (zweckErfordert kleidungNoetig : Wertung) : Ausgang :=
  match m, o with
  | .durchsuchen, .wohnung => folgeWenn zweckErfordert
  | .durchsuchen, .behaeltnis => folgeWenn zweckErfordert
  | .durchsuchen, .kleidung => folgeWenn (Wertung.und zweckErfordert kleidungNoetig)
  | .durchsuchen, .andererRaum => .nichtGeregelt
  | .siegeln, .kleidung => .nichtGeregelt
  | .siegeln, _ => .besteht

/-- Was verschlossen ist (§ 26 Abs 1 Satz 2). -/
inductive Verschluss26 where
  /-- Haus- oder Wohnungstür (zusätzlich § 26a). -/
  | hausOderWohnungstuer
  | zimmertuer
  | behaeltnis
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1 Satz 2:** Verschlossene Türen und Behältnisse ‚dürfen sie ungeachtet geringfügiger Beschädigungen zum Zweck der Exekution öffnen lassen‘ (`folgeWenn` des Zwecks; eine Beschädigung über geringfügig hinaus deckt Satz 2 nicht: ‚nicht geregelt‘); ‚Haus- und Wohnungstüren durch Auswechseln des Schlosses jedoch nur dann, wenn der Schlüssel zum neuen Schloss jederzeit behoben werden kann‘ (notwendige Bedingung, sonst `ausgeschlossen`). Bei Zimmertüren und Behältnissen ist der Schlosstausch eine Art des Öffnens (Annahme). Für Haus- und Wohnungstüren gilt zusätzlich § 26a (`oeffnungTuer26a`).
    * @key p26/abs1/satz2 -/
def oeffnen26 (v : Verschluss26) (schlosstausch : Bool) (zweckDerExekution nurGeringfuegig schluesselJederzeitBehebbar : Wertung) : Ausgang :=
  let grund := folgeWenn (Wertung.und zweckDerExekution nurGeringfuegig)
  match v, schlosstausch with
  | .hausOderWohnungstuer, true =>
    if schluesselJederzeitBehebbar = .nein then .ausgeschlossen
    else if schluesselJederzeitBehebbar = .offen ∧ grund = .besteht then .offen
    else grund
  | _, _ => grund

/-- **§ 26 Abs 1 Satz 3:** Wenn ‚weder der Verpflichtete noch eine zu seiner Familie gehörende oder von ihm zur Obsorge bestellte volljährige Person anwesend ist‘, sind ‚zwei vertrauenswürdige, volljährige Personen als Zeugen beizuziehen‘: Pflicht (`besteht`); ist jemand davon anwesend, ‚nicht geregelt‘.
    * @key p26/abs1/satz3 -/
def zeugenPflicht26 (verpflichteterAnwesend angehoerigerVolljaehrigAnwesend : Bool) : Ausgang :=
  if verpflichteterAnwesend || angehoerigerVolljaehrigAnwesend then .nichtGeregelt else .besteht

/-- **§ 26 Abs 1 Satz 3 (Zeugen):** Sind die beigezogenen Zeugen genug? Weniger als zwei: `nein`; genau zwei: ob sie vertrauenswürdig und volljährig sind (Wertung); mehr als zwei: ob ‚zwei‘ auch mehr zulässt, sagt der Text nicht (`offen`, außer die Wertung ist `nein`).
    * @key p26/abs1/satz3 -/
def zeugenGenuegen26 (zahl : Nat) (vertrauenswuerdigUndVolljaehrig : Wertung) : Wertung :=
  if zahl < 2 then .nein
  else if zahl = 2 then vertrauenswuerdigUndVolljaehrig
  else Wertung.und .offen vertrauenswuerdigUndVolljaehrig

/-- Wessen Hilfe das Vollstreckungsorgan gegen Widerstand braucht (§ 26 Abs 2). -/
inductive Hilfe26 where
  /-- Organe des öffentlichen Sicherheitsdienstes (Satz 1). -/
  | sicherheitsdienst
  /-- Militärische Hilfe (Satz 2). -/
  | militaer
  deriving DecidableEq, Repr

/-- An wen sich das Vollstreckungsorgan wendet (§ 26 Abs 2). -/
inductive Stelle26 where
  /-- Unmittelbar an die Organe (Satz 1). -/
  | unmittelbar
  /-- An den Vorsteher des Exekutionsgerichts (Satz 2). -/
  | vorsteherDesExekutionsgerichts
  deriving DecidableEq, Repr

/-- **§ 26 Abs 2:** Bei entgegengestelltem Widerstand (Wertung) ‚können‘ die Vollstreckungsorgane die Organe des öffentlichen Sicherheitsdienstes ‚unmittelbar um Unterstützung ersuchen‘ (Satz 1); ‚wegen Erwirkung militärischer Hilfe haben sie sich an den Vorsteher des Exekutionsgerichts zu wenden‘ (Satz 2). Ergebnis: der Weg und ob er offensteht (`folgeWenn` des Widerstands).
    * @key p26/abs2/satz1
    * @key p26/abs2/satz2 -/
def hilfe26 (h : Hilfe26) (widerstand : Wertung) : Stelle26 × Ausgang :=
  (match h with
    | .sicherheitsdienst => .unmittelbar
    | .militaer => .vorsteherDesExekutionsgerichts,
   folgeWenn widerstand)

/-- **§ 26 Abs 3:** Bei Exekutionen gegen ‚aktiv dienende Personen der bewaffneten Macht oder der Bundespolizei‘ ist, ‚wenn nicht Gefahr am Verzuge ist‘, zur Beseitigung eines Widerstandes die Unterstützung des militärischen Vorgesetzten anzusuchen: Pflicht bei Widerstand und ohne Gefahr im Verzug (je eine Wertung); sonst ‚nicht geregelt‘ (dann bleibt Abs 2).
    * @key p26/abs3 -/
def vorgesetzter26 (aktivDienend : Bool) (widerstand gefahrImVerzug : Wertung) : Ausgang :=
  if aktivDienend then folgeWenn (Wertung.und widerstand (Wertung.nicht gefahrImVerzug)) else .nichtGeregelt

/-- Wer den Schlosser bestellt oder die Arbeitskräfte stellt (§ 26 Abs 1 Satz 2, § 26a Abs 2 Satz 2; OGH RS0000672). -/
inductive Oeffnender26 where
  /-- Das Vollstreckungsorgan bestellt einen Schlosser (Amtsgeschäft). -/
  | vollstreckungsorgan
  /-- Der betreibende Gläubiger bestellt selbst einen Schlosser. -/
  | glaeubigerBestellt
  /-- Der betreibende Gläubiger stellt die zur Öffnung erforderlichen Arbeitskräfte bereit (§ 26a Abs 2 Satz 2). -/
  | glaeubigerStelltArbeitskraefte
  deriving DecidableEq, Repr

/-! ## Öffnen der Haus- und Wohnungstüren (§ 26a) -/

/-- Die Lage bei einer verschlossenen Haus- oder Wohnungstür (§ 26a Abs 1). Alle Felder sind Pflichtfelder. -/
structure Lage26a where
  /-- Der jetzige Vollzugsversuch. -/
  jetzt : Zeitpunkt30
  /-- Vollzug bei einem Unternehmen (Z 1: ‚bei Unternehmen zur Geschäftszeit‘). -/
  unternehmen : Bool
  /-- Ein früherer Vollzugsversuch, bei dem die Tür versperrt war (`none`: keiner). -/
  fruehererVersuchVersperrt : Option Zeitpunkt30
  /-- War dieser frühere Versuch zur Geschäftszeit (nur für Unternehmen gelesen)? -/
  zurGeschaeftszeit : Wertung
  /-- Z 2: wahrscheinlich über vier Monate versperrt. -/
  ueberVierMonateVersperrt : Wertung
  /-- Z 3: Der jetzige Versuch ist zur dem Verpflichteten bekannt gegebenen Vollzugszeit. -/
  bekanntGegebeneVollzugszeit : Bool
  /-- Die Tür ist jetzt versperrt (Satz 1 ‚Verschlossene‘, Z 3 ‚versperrt sind‘). -/
  jetztVersperrt : Bool
  /-- Z 4: Die am Vollzugsort anwesende Person öffnet nicht. -/
  anwesendePersonOeffnetNicht : Bool
  /-- Z 4: Der betreibende Gläubiger hat auf eine Öffnung verzichtet. -/
  glaeubigerVerzichtet : Bool
  deriving DecidableEq

/-- **§ 26a Abs 1 Z 1 bis 4:** Liegt ein Grund vor? Z 1: ein früherer Versuch mit versperrter Tür ‚bei Unternehmen zur Geschäftszeit, sonst an Samstagen, Sonntagen und gesetzlichen Feiertagen sowie von 22 bis 6 Uhr‘ (`Mitwirkung27a.sperrzeit30`); Z 2: Wertung; Z 3: der jetzige Versuch ist zur bekannt gegebenen Vollzugszeit; Z 4: die anwesende Person öffnet nicht und der Gläubiger hat nicht verzichtet. Die Ziffern sind mit ‚oder‘ verbunden (`Wertung.oder`). Dass die Tür jetzt versperrt ist (Z 3 ‚versperrt sind‘), verlangt Satz 1 (‚Verschlossene … Türen‘) für alle Ziffern; das prüft `oeffnungNach26a`, nicht diese Funktion. Ein ‚früherer‘ Versuch, der nicht vor dem jetzigen liegt: `none`.
    * @key p26a/abs1/z1
    * @key p26a/abs1/z2
    * @key p26a/abs1/z3
    * @key p26a/abs1/z4 -/
def grund26a (k : Fristkalender) (l : Lage26a) : Option Wertung :=
  let z3 := Wertung.ofBool l.bekanntGegebeneVollzugszeit
  let z4 := Wertung.ofBool (l.anwesendePersonOeffnetNicht && !l.glaeubigerVerzichtet)
  let rest := Wertung.oder l.ueberVierMonateVersperrt (Wertung.oder z3 z4)
  match l.fruehererVersuchVersperrt with
  | none => some rest
  | some v =>
    if frueher30 v l.jetzt then
      some (Wertung.oder (if l.unternehmen then l.zurGeschaeftszeit else sperrzeit30 k v) rest)
    else none

/-- Wie § 26a Abs 1 zu § 26 Abs 1 Satz 2 steht (Lesart, keine Voreinstellung). -/
inductive Lesart26a where
  /-- § 26a nennt die Gründe für Haus- und Wohnungstüren abschließend (so LG Wiener Neustadt RWN0000024 für den Kostenersatz). -/
  | abschliessend
  /-- § 26a gibt Gründe neben § 26 Abs 1 Satz 2; ohne Grund nach § 26a bleibt § 26. -/
  | nebenParagraph26
  deriving DecidableEq, Repr

/-- **§ 26a Abs 1 Satz 1 (eine Lesart):** ‚Verschlossene Haus- und Wohnungstüren dürfen geöffnet werden, wenn‘ ein Grund der Z 1 bis 4 vorliegt (`besteht`). Ist die Tür jetzt nicht versperrt, betrifft Satz 1 sie nicht (‚nicht geregelt‘, für alle Ziffern). Ohne Grund: nach der Lesart ‚abschließend‘ `ausgeschlossen`, nach der Lesart ‚neben § 26‘ ‚nicht geregelt‘ (§ 26 Abs 1 Satz 2, `oeffnen26`); offener Grund: `offen` bzw. bei ‚neben § 26‘ ‚nicht geregelt‘ oder `besteht`, also `offen`. `none` wie `grund26a`.
    * @key p26a/abs1/satz1 -/
def oeffnungNach26a (les : Lesart26a) (k : Fristkalender) (l : Lage26a) : Option Ausgang :=
  (grund26a k l).map fun g =>
    if l.jetztVersperrt then
      match g, les with
      | .ja, _ => .besteht
      | .nein, .abschliessend => .ausgeschlossen
      | .nein, .nebenParagraph26 => .nichtGeregelt
      | .offen, _ => .offen
    else .nichtGeregelt

/-- **§ 26a Abs 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p26a/abs1/satz1 -/
def oeffnungTuer26a (k : Fristkalender) (l : Lage26a) : Option Ausgang :=
  (oeffnungNach26a .abschliessend k l).bind fun a => (oeffnungNach26a .nebenParagraph26 k l).map (beide5b a)

/-- **§ 26a Abs 2 Satz 1:** ‚Das Vollstreckungsorgan hat den betreibenden Gläubiger zum Erlag eines Kostenvorschusses aufzufordern‘: Pflicht, wenn die Öffnung zulässig ist (`oeffnungTuer26a` `besteht`), `offen` bei offener Öffnung, sonst ‚nicht geregelt‘.
    * @key p26a/abs2/satz1 -/
def vorschuss26a (oeffnung : Ausgang) : Ausgang :=
  match oeffnung with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 26a Abs 2 Satz 2:** Der Gläubiger ‚kann auch die zur Öffnung erforderlichen Arbeitskräfte bereitstellen, wenn er dies während der zum Erlag des Kostenvorschusses offen stehenden Frist bekannt gibt‘. Die Frist setzt das Vollstreckungsorgan in Tagen ab der Aufforderung (Eingabe); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (Verfahrensfrist, `Fristart78.ende78`). Bekanntgabe in der Frist `besteht`, danach ‚nicht geregelt‘ (‚kann … wenn‘). Frist von null Tagen oder Bekanntgabe vor der Aufforderung: `none`.
    * @key p26a/abs2/satz2 -/
def arbeitskraefte26a (k : Fristkalender) (aufforderung : KalenderTag) (fristTage : Nat) (bekanntgabe : KalenderTag) : Option Ausgang :=
  if fristTage = 0 ∨ Datum.lt bekanntgabe.val aufforderung.val then none
  else some (folgeWenn ((Fristart78.ende78 .verfahren k (aufforderung.val.toTag + fristTage)).rechtzeitig bekanntgabe.val.toTag))

/-- **§ 26 Abs 1 Satz 2, § 26a Abs 2 Satz 2 und OGH RS0000672:** Wer darf die Öffnung ausführen lassen? Die Bestellung eines Schlossers ‚kommt nicht dem betreibenden Gläubiger, sondern dem Gerichtsvollzieher zu‘ (RS0000672, Amtsgeschäft): Bestellung durch das Vollstreckungsorgan `besteht`, durch den Gläubiger `ausgeschlossen`. Arbeitskräfte des Gläubigers nach § 26a Abs 2 Satz 2 wie `arbeitskraefte26a` (als Eingabe `bereitstellung`).
    * @key p26/abs1/satz2
    * @key p26a/abs2/satz2 -/
def oeffnender26 (o : Oeffnender26) (bereitstellung : Ausgang) : Ausgang :=
  match o with
  | .vollstreckungsorgan => .besteht
  | .glaeubigerBestellt => .ausgeschlossen
  | .glaeubigerStelltArbeitskraefte => bereitstellung

/-- **§ 26a Abs 3:** Die Kosten des Schlossers sind ‚einstweilen vom betreibenden Gläubiger und bei Vorhandensein mehrerer betreibender Gläubiger von allen nach dem Verhältnis der vollstreckbaren Forderungen zu tragen‘. Trägt der Gläubiger mit der Forderung `eigene` (von `summe` aller betreibenden Gläubiger) den Betrag `betrag` der Kosten `kosten` richtig? Genau im Verhältnis (`betrag · summe = kosten · eigene`) `ja`; um weniger als einen Cent daneben `offen` (die Rundung regelt Abs 3 nicht); sonst `nein`. Ein einziger Gläubiger trägt alles (`eigene = summe`). Forderung null oder größer als die Summe: `none`.
    * @key p26a/abs3 -/
def kostenanteil26a (kosten eigene summe betrag : Nat) : Option Wertung :=
  if eigene = 0 ∨ summe < eigene then none
  else if betrag * summe = kosten * eigene then some .ja
  else if betrag * summe < kosten * eigene + summe ∧ kosten * eigene < betrag * summe + summe then some .offen
  else some .nein

/-- **LG Wiener Neustadt RWN0000024 (zu § 26a, Gericht zweiter Instanz):** ‚Nur eine gemäß § 26a EO zulässige Öffnung einer Haus- oder Wohnungstür stellt eine im Sinne des § 74 EO notwendige Maßnahme … dar‘: notwendige Bedingung für den Ersatz der Kosten nach § 74. Zulässige Öffnung (`besteht`): ‚nicht geregelt‘ (§ 74 nicht modelliert); `offen` bleibt `offen`; jede andere `ausgeschlossen`.
    * @key p26a/abs3 -/
def notwendigNach74_26a (oeffnung : Ausgang) : Ausgang :=
  match oeffnung with
  | .besteht => .nichtGeregelt
  | .offen => .offen
  | _ => .ausgeschlossen

/-! ## Umfang der Exekution (§ 27) -/

/-- **§ 27 Abs 1:** ‚Die Exekution darf nicht im weiteren Umfange vollzogen werden, als es zur Verwirklichung des in der Exekutionsbewilligung bezeichneten Anspruches notwendig ist‘: Ein Vollzug über das Notwendige hinaus (Wertung) ist `ausgeschlossen`; sonst ‚nicht geregelt‘. Anwendung (OGH RS0016623): Konnte dem Titel ohne Zerstörung entsprochen werden, ist die Zerstörung über das Notwendige hinaus; ebenso eine vertretbare Handlung über den ausreichenden Minimalaufwand an Kosten (RS0016624).
    * @key p27/abs1 -/
def umfang27 (ueberDasNotwendige : Wertung) : Ausgang :=
  ausschlussWenn ueberDasNotwendige

/-- **§ 27 Abs 1 und 2 (Geldforderung):** Darf ein weiteres Vermögensobjekt gepfändet werden? Notwendig ist die Befriedigung des Anspruchs samt bisherigen und ‚bis zur Befriedigung des Gläubigers voraussichtlich noch erwachsenden Kosten‘ (Abs 2: ‚stets‘). Die Deckung ist die Summe der Werte der bisher gepfändeten Objekte; ‚Gegenstände, die nach Behauptungen des Verpflichteten fremdes Eigentum sind‘, zählen nicht (OGH RS0000681). Ist der Bedarf gedeckt, ist jede weitere Pfändung `ausgeschlossen`; sonst ‚nicht geregelt‘.
    * @key p27/abs1
    * @key p27/abs2 -/
def weiterePfaendung27 (anspruch bisherigeKosten kuenftigeKosten : Nat) (gepfaendet : List (Nat × Bool)) : Ausgang :=
  let deckung := (gepfaendet.filter (fun o => !o.2)).foldr (fun o s => o.1 + s) 0
  if anspruch + bisherigeKosten + kuenftigeKosten ≤ deckung then .ausgeschlossen else .nichtGeregelt

/-- Wie die Überdeckung bei einem neuen Exekutionsantrag feststeht (OGH RS0000572). -/
inductive Ueberdeckung27 where
  | eindeutig
  | wahrscheinlich
  | keine
  deriving DecidableEq, Repr

/-- **OGH RS0000572 (zu § 27):** Ein neuerliches Exekutionsgesuch ist ‚nur abzuweisen, wenn aus dem Antrag oder Akteninhalt geschlossen werden kann, daß eindeutig, nicht bloß wahrscheinlich, eine Überdeckung vorliegt‘: Abweisung bei eindeutiger Überdeckung `besteht`, sonst `ausgeschlossen` (‚nur‘).
    * @key p27/abs1 -/
def abweisung27 : Ueberdeckung27 → Ausgang
  | .eindeutig => .besteht
  | .wahrscheinlich => .ausgeschlossen
  | .keine => .ausgeschlossen

/-- **§ 27 Abs 3:** Werden die Vermögensobjekte nicht in der Exekutionsbewilligung genannt, ‚so sind die Vermögensobjekte auszuwählen, die die umfassendste und schnellste Befriedigung … bringen, wobei auf die Wahrung der Interessen des Verpflichteten Bedacht zu nehmen ist‘: Pflicht, dieses Objekt auszuwählen, wenn es die umfassendste und schnellste Befriedigung bringt und die Interessen gewahrt sind (je eine Wertung). Nennt die Bewilligung die Objekte, ‚nicht geregelt‘.
    * @key p27/abs3 -/
def auswahl27 (inBewilligungGenannt : Bool) (umfassendsteUndSchnellste interessenGewahrt : Wertung) : Ausgang :=
  if inBewilligungGenannt then .nichtGeregelt else folgeWenn (Wertung.und umfassendsteUndSchnellste interessenGewahrt)

/-- **OGH RS0000551 (zu §§ 14 und 27):** Bei der Geldexekution ‚kann der Gläubiger nach Willkür entscheiden, ob er ein schärferes oder ein milderes Exekutionsmittel ergreift‘ (`besteht`); das gilt ‚nicht für die Sicherungsexekution‘ (der Rechtssatz sagt nur, dass die Wahl dort nicht so frei ist: ‚nicht geregelt‘).
    * @key p27/abs1 -/
def wahlDesMittels27 (sicherungsexekution : Bool) : Ausgang :=
  if sicherungsexekution then .nichtGeregelt else .besteht

/-! ## Sätze -/

/-- **§ 25b Abs 1 und 2:** Am genannten Ort Pflicht, außer bekannt undurchführbar; offen `offen`. Anderer Ort: bekannt oder zumutbar ermittelbar `besteht`, sonst ‚nicht geregelt‘. -/
theorem aufsuchen25b_beispiele :
    aufsuchen25b .imAntragGenannt .nein .nein .nein = .besteht ∧ aufsuchen25b .imAntragGenannt .ja .ja .ja = .ausgeschlossen ∧
    aufsuchen25b .imAntragGenannt .offen .nein .nein = .offen ∧
    aufsuchen25b .anderer .ja .ja .nein = .besteht ∧ aufsuchen25b .anderer .nein .nein .ja = .besteht ∧
    aufsuchen25b .anderer .nein .nein .nein = .nichtGeregelt ∧ aufsuchen25b .anderer .nein .offen .nein = .offen := by
  decide

/-- **§ 25b Abs 2a und RGZ0000081:** Auskunft beider Stellen auf Anfrage; Anfrage am Vortag des Versuchs erfüllt die Pflicht (`besteht`), am selben Tag `offen`, keine oder eine spätere `ausgeschlossen`; ohne bewegliche Sachen ‚nicht geregelt‘, auch mit Anfrage. Weisungsantrag: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`. -/
theorem abs2a25b_beispiele :
    auskunft25b true .innenministerZulassungsevidenz = .besteht ∧ auskunft25b true .versichererEvidenz = .besteht ∧
    auskunft25b true .andere = .nichtGeregelt ∧ auskunft25b false .versichererEvidenz = .nichtGeregelt ∧
    anfrageVorVersuch25b true (some (kt 2026 12 7)) (kt 2026 12 8) = .besteht ∧
    anfrageVorVersuch25b true (some (kt 2026 12 8)) (kt 2026 12 8) = .offen ∧
    anfrageVorVersuch25b true (some (kt 2026 12 9)) (kt 2026 12 8) = .ausgeschlossen ∧
    anfrageVorVersuch25b true none (kt 2026 12 8) = .ausgeschlossen ∧ anfrageVorVersuch25b false none (kt 2026 12 8) = .nichtGeregelt ∧
    anfrageVorVersuch25b false (some (kt 2026 12 7)) (kt 2026 12 8) = .nichtGeregelt ∧
    weisungsantrag25b .wortlaut = .nichtGeregelt ∧ weisungsantrag25b .rechtsprechung = .ausgeschlossen := by
  decide

/-- **§ 25b Abs 3:** Außerhalb des Gebiets beide Wege; innerhalb ‚nicht geregelt‘. Das ersuchte Organ wird im Auftrag des anordnenden Gerichts (Nummer 3) tätig, nicht nach Satz 3 im Auftrag seines eigenen (Nummer 5). -/
theorem abs3_25b_beispiele :
    ausserhalb25b false .selbst = .besteht ∧ ausserhalb25b false .ersuchen = .besteht ∧
    ausserhalb25b true .selbst = .nichtGeregelt ∧ ausserhalb25b true .ersuchen = .nichtGeregelt ∧
    imAuftrag25b .ersuchen 3 3 = .besteht ∧ imAuftrag25b .ersuchen 3 5 = .nichtGeregelt ∧ imAuftrag25b .selbst 3 3 = .nichtGeregelt := by
  decide

/-- **§ 25b Abs 3 mit § 24:** Gericht mit drei Gerichtsvollziehern, Vollzugsort im Sprengel, aber außerhalb des eigenen Gebiets: ein Gerichtsvollzieher darf die Grenze überschreiten oder ersuchen (`besteht`); im eigenen Gebiet ‚nicht geregelt‘. Gericht mit einem Gerichtsvollzieher: im Sprengel ‚nicht geregelt‘, außerhalb `besteht`. Ein anderer Gerichtsbediensteter ohne besonderen Fall und eine Person, die kein Gerichtsbediensteter ist: ‚nicht geregelt‘; offene Eignung `offen`. -/
theorem ausserhalbDurch25b_beispiele :
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 3 false true .selbst = .besteht ∧
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 3 false true .ersuchen = .besteht ∧
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 3 true true .selbst = .nichtGeregelt ∧
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 3 true false .selbst = .besteht ∧
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 1 false true .selbst = .nichtGeregelt ∧
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 1 true false .selbst = .besteht ∧
    ausserhalbDurch25b .gerichtsvollzieher .nein .nein 2 false true .selbst = .besteht ∧
    ausserhalbDurch25b .andererGerichtsbediensteter .nein .ja 3 false true .selbst = .nichtGeregelt ∧
    ausserhalbDurch25b .andererGerichtsbediensteter .ja .offen 3 false true .selbst = .offen ∧
    ausserhalbDurch25b .andererGerichtsbediensteter .ja .ja 3 false true .selbst = .besteht ∧
    ausserhalbDurch25b .keinGerichtsbediensteter .ja .ja 3 false false .selbst = .nichtGeregelt := by
  decide

/-- **Satz (§§ 24 und 25b Abs 3, Zuständigkeit, für alle Eingaben):** Die Befugnis des § 25b Abs 3 besteht nur für eine Person, die nach § 24 Abs 1 als Vollstreckungsorgan einschreitet (`Vollstreckungsorgan24.vollstreckungsorgan24`), und nur, wenn der Vollzugsort außerhalb ihres Gebiets oder Sprengels liegt; bei weniger als zwei Gerichtsvollziehern am Gericht gibt es keine Gebiete nach § 24 Abs 2, das eigene Gebiet ist dann ohne Belang. -/
theorem ausserhalbDurch25b_nach24 (b : Bediensteter24) (f g : Wertung) (n : Nat) (e sp : Bool) (v : Vorgehen25b) :
    (ausserhalbDurch25b b f g n e sp v = .besteht → vollstreckungsorgan24 b f g = .besteht ∧ (e && sp) = false) ∧
    (n < 2 → ausserhalbDurch25b b f g n e sp v = ausserhalbDurch25b b f g n true sp v) := by
  constructor
  · intro h
    have ⟨h1, h2⟩ := (Mitwirkung27a.alsOrgan27a_nach24 b f g _).1 h
    refine ⟨h1, ?_⟩
    revert h2; unfold ausserhalb25b
    cases e <;> cases sp <;> by_cases ha : aufteilung24 n = .besteht <;> simp [ha]
  · intro hn
    simp [ausserhalbDurch25b, aufteilung24, show ¬ 2 ≤ n by omega]

/-- **§§ 25c und 25d:** Aufforderung bei Nichtantreffen ohne Vereitelung; Bericht über die Durchführung an alle drei, über Hindernisse und Stand nicht an den Verpflichteten. -/
theorem bericht25d_beispiele :
    aufforderung25c true .ja = .besteht ∧ aufforderung25c true .nein = .nichtGeregelt ∧ aufforderung25c false .ja = .nichtGeregelt ∧
    aufforderung25c true .offen = .offen ∧
    berichtAn25d .durchfuehrung .verpflichteter = .besteht ∧ berichtAn25d .hindernisse .verpflichteter = .nichtGeregelt ∧
    berichtAn25d .stand .verpflichteter = .nichtGeregelt ∧ berichtAn25d .stand .gericht = .besteht ∧
    berichtAn25d .hindernisse .betreibenderGlaeubiger = .besteht := by
  decide

/-- **§ 25d, Fristende auf dem Feiertag:** Auftrag erhalten am 8. 8. 2026: vier Monate enden am Feiertag 8. 12. 2026, verschoben am 9. 12. (`offen` dazwischen): Bericht am 8. 12. `ja`, am 9. 12. `offen`, am 10. 12. `nein`; am Tag des Erhalts `ja`; davor `none`. Auftrag am 9. 9. 2026: Ende am Samstag, 9. 1. 2027, verschoben auf Montag, 11. 1. 2027. Auftrag am 9. 7. 2026: Ende am Montag, 9. 11. 2026, in beiden Rahmen. -/
theorem berichtsfrist25d_feiertag :
    berichtsfristEnde25d (argKalender .offen) (kt 2026 8 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    berichtRechtzeitig25d (argKalender .offen) (kt 2026 8 8) (kt 2026 12 8) = some .ja ∧
    berichtRechtzeitig25d (argKalender .offen) (kt 2026 8 8) (kt 2026 12 9) = some .offen ∧
    berichtRechtzeitig25d (argKalender .offen) (kt 2026 8 8) (kt 2026 12 10) = some .nein ∧
    berichtRechtzeitig25d (argKalender .offen) (kt 2026 8 8) (kt 2026 8 8) = some .ja ∧
    berichtRechtzeitig25d (argKalender .offen) (kt 2026 8 8) (kt 2026 8 7) = none ∧
    berichtsfristEnde25d (argKalender .offen) (kt 2026 9 9) = .offen (tagNr 2027 1 9) (tagNr 2027 1 11) ∧
    berichtsfristEnde25d (argKalender .offen) (kt 2026 7 9) = .am (tagNr 2026 11 9) := by
  decide +kernel

/-- **§ 26 Abs 1:** Wohnung bei Erfordernis durchsuchen; Kleidung nur, wenn auch nötig; andere Räume ‚nicht geregelt‘; Siegel an Räumen und Behältnissen. Zeugen: niemand anwesend, Pflicht; zwei vertrauenswürdige genügen, einer nicht, drei `offen`. -/
theorem durchsuchung26_beispiele :
    befugnis26 .durchsuchen .wohnung .ja .nein = .besteht ∧ befugnis26 .durchsuchen .wohnung .nein .ja = .nichtGeregelt ∧
    befugnis26 .durchsuchen .behaeltnis .ja .nein = .besteht ∧
    befugnis26 .durchsuchen .kleidung .ja .nein = .nichtGeregelt ∧ befugnis26 .durchsuchen .kleidung .ja .ja = .besteht ∧
    befugnis26 .durchsuchen .kleidung .ja .offen = .offen ∧ befugnis26 .durchsuchen .andererRaum .ja .ja = .nichtGeregelt ∧
    befugnis26 .siegeln .andererRaum .nein .nein = .besteht ∧ befugnis26 .siegeln .behaeltnis .nein .nein = .besteht ∧
    befugnis26 .siegeln .kleidung .ja .ja = .nichtGeregelt ∧
    zeugenPflicht26 false false = .besteht ∧ zeugenPflicht26 true false = .nichtGeregelt ∧ zeugenPflicht26 false true = .nichtGeregelt ∧
    zeugenGenuegen26 2 .ja = .ja ∧ zeugenGenuegen26 1 .ja = .nein ∧ zeugenGenuegen26 3 .ja = .offen ∧
    zeugenGenuegen26 3 .nein = .nein ∧ zeugenGenuegen26 2 .offen = .offen := by
  decide

/-- **§ 26 Abs 1 Satz 2:** Wohnungstür mit Schlosstausch: Schlüssel jederzeit behebbar ‚besteht‘, sonst `ausgeschlossen`, offen `offen`; ohne Schlosstausch wie eine Zimmertür; Beschädigung über geringfügig ‚nicht geregelt‘. Bei einem Behältnis ist der Schlosstausch ohne die Bedingung gedeckt. Schlosser: Organ `besteht`, Gläubiger `ausgeschlossen` (RS0000672). -/
theorem oeffnen26_beispiele :
    oeffnen26 .hausOderWohnungstuer true .ja .ja .ja = .besteht ∧ oeffnen26 .hausOderWohnungstuer true .ja .ja .nein = .ausgeschlossen ∧
    oeffnen26 .hausOderWohnungstuer true .ja .ja .offen = .offen ∧ oeffnen26 .hausOderWohnungstuer true .nein .ja .offen = .nichtGeregelt ∧
    oeffnen26 .hausOderWohnungstuer false .ja .ja .nein = .besteht ∧ oeffnen26 .zimmertuer false .ja .nein .ja = .nichtGeregelt ∧
    oeffnen26 .behaeltnis true .ja .ja .nein = .besteht ∧
    oeffnender26 .vollstreckungsorgan .nichtGeregelt = .besteht ∧ oeffnender26 .glaeubigerBestellt .besteht = .ausgeschlossen ∧
    oeffnender26 .glaeubigerStelltArbeitskraefte .besteht = .besteht ∧
    oeffnender26 .glaeubigerStelltArbeitskraefte .nichtGeregelt = .nichtGeregelt := by
  decide

/-- **§ 26 Abs 2 und 3:** Sicherheitsdienst unmittelbar, Militär über den Vorsteher; bei aktiv Dienenden Vorgesetzter, außer bei Gefahr im Verzug. -/
theorem hilfe26_beispiele :
    hilfe26 .sicherheitsdienst .ja = (.unmittelbar, .besteht) ∧ hilfe26 .militaer .ja = (.vorsteherDesExekutionsgerichts, .besteht) ∧
    hilfe26 .sicherheitsdienst .nein = (.unmittelbar, .nichtGeregelt) ∧
    vorgesetzter26 true .ja .nein = .besteht ∧ vorgesetzter26 true .ja .ja = .nichtGeregelt ∧ vorgesetzter26 false .ja .nein = .nichtGeregelt ∧
    vorgesetzter26 true .ja .offen = .offen := by
  decide

/-- Musterlage: Wohnung, kein Unternehmen, jetzt am Mittwoch, 9. 12. 2026, 10:00 Uhr; früherer versperrter Versuch nach Eingabe; Z 2 bis 4 nicht erfüllt. -/
def musterLage26a (versuch : Option Zeitpunkt30) : Lage26a :=
  { jetzt := ⟨kt 2026 12 9, Uhrzeit.um 10 0⟩, unternehmen := false, fruehererVersuchVersperrt := versuch, zurGeschaeftszeit := .nein,
    ueberVierMonateVersperrt := .nein, bekanntGegebeneVollzugszeit := false, jetztVersperrt := true,
    anwesendePersonOeffnetNicht := false, glaeubigerVerzichtet := false }

/-- **§ 26a Abs 1 Z 1, 8. Dezember:** Ein früherer versperrter Versuch am Feiertag 8. 12. 2026, 10:00 Uhr, öffnet die Tür (`besteht`); einer am Montag, 7. 12., 10:00 Uhr nicht (abschließend `ausgeschlossen`, neben § 26 ‚nicht geregelt‘, zusammen `offen`); einer um 23:00 Uhr schon. Einer um 6:00 Uhr: `offen`. Ein ‚früherer‘ Versuch danach: `none`. Bei einem Unternehmen zählt die Geschäftszeit. -/
theorem oeffnung26a_feiertag :
    oeffnungTuer26a (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩)) = some .besteht ∧
    oeffnungNach26a .abschliessend (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩)) = some .ausgeschlossen ∧
    oeffnungNach26a .nebenParagraph26 (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩)) = some .nichtGeregelt ∧
    oeffnungTuer26a (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩)) = some .offen ∧
    oeffnungTuer26a (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 7, Uhrzeit.um 23 0⟩)) = some .besteht ∧
    oeffnungTuer26a (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 7, Uhrzeit.um 6 0⟩)) = some .offen ∧
    oeffnungTuer26a (argKalender .offen) (musterLage26a (some ⟨kt 2026 12 9, Uhrzeit.um 11 0⟩)) = none ∧
    oeffnungTuer26a (argKalender .offen) { musterLage26a (some ⟨kt 2026 12 7, Uhrzeit.um 10 0⟩) with unternehmen := true, zurGeschaeftszeit := .ja } = some .besteht ∧
    oeffnungTuer26a (argKalender .offen) { musterLage26a (some ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩) with unternehmen := true } = some .offen := by
  decide +kernel

/-- **§ 26a Abs 1 Z 2 bis 4:** Ohne früheren Versuch: vier Monate versperrt `besteht`, offen `offen`; versperrt zur bekannt gegebenen Zeit `besteht`; anwesende Person öffnet nicht `besteht`, außer der Gläubiger hat verzichtet. Ist die Tür jetzt nicht versperrt, ‚nicht geregelt‘ in jeder Ziffer, auch nach einem versperrten Versuch am Feiertag (Z 1). -/
theorem oeffnung26a_ziffern :
    oeffnungTuer26a kalender2026 { musterLage26a none with ueberVierMonateVersperrt := .ja } = some .besteht ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with ueberVierMonateVersperrt := .offen } = some .offen ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with bekanntGegebeneVollzugszeit := true } = some .besteht ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with bekanntGegebeneVollzugszeit := true, jetztVersperrt := false } = some .nichtGeregelt ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with ueberVierMonateVersperrt := .ja, jetztVersperrt := false } = some .nichtGeregelt ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with anwesendePersonOeffnetNicht := true, jetztVersperrt := false } = some .nichtGeregelt ∧
    oeffnungTuer26a (argKalender .offen) { musterLage26a (some ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩) with jetztVersperrt := false } = some .nichtGeregelt ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with anwesendePersonOeffnetNicht := true } = some .besteht ∧
    oeffnungTuer26a kalender2026 { musterLage26a none with anwesendePersonOeffnetNicht := true, glaeubigerVerzichtet := true } = some .offen ∧
    oeffnungNach26a .abschliessend kalender2026 (musterLage26a none) = some .ausgeschlossen := by
  decide +kernel

/-- **Satz (§ 26a Abs 1, für alle Lagen):** Die Lesarten weichen nur ab, wo kein Grund vorliegt: Ist die Öffnung nach einer Lesart zulässig, ist sie es nach beiden. -/
theorem oeffnung26a_lesarten (k : Fristkalender) (l : Lage26a) :
    oeffnungNach26a .abschliessend k l = some .besteht ↔ oeffnungNach26a .nebenParagraph26 k l = some .besteht := by
  unfold oeffnungNach26a
  cases grund26a k l with
  | none => simp
  | some g => cases g <;> cases l.jetztVersperrt <;> simp

/-- **Satz (§ 26a Abs 1 Satz 1, für alle Lagen):** Ist die Tür jetzt nicht versperrt, gibt § 26a keine Befugnis und keinen Ausschluss, in welcher Ziffer auch immer ein Grund vorläge (‚nicht geregelt‘, oder `none` bei unmöglicher Eingabe). -/
theorem oeffnung26a_nur_versperrt (k : Fristkalender) (l : Lage26a) (h : l.jetztVersperrt = false) :
    oeffnungTuer26a k l = none ∨ oeffnungTuer26a k l = some .nichtGeregelt := by
  unfold oeffnungTuer26a oeffnungNach26a
  cases grund26a k l <;> simp [h, beide5b]

/-- **Grenze (§ 26a Abs 2 Satz 2):** Aufforderung am 24. 11. 2026 mit 14 Tagen: Ende am Feiertag 8. 12. 2026, verschoben am 9. 12. Bekanntgabe am 8. und 9. 12. `besteht`, am 10. 12. ‚nicht geregelt‘; am Tag der Aufforderung `besteht`; davor oder bei null Tagen `none`. Vorschuss nur bei zulässiger Öffnung. -/
theorem arbeitskraefte26a_grenze :
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 8) = some .besteht ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 9) = some .besteht ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 10) = some .nichtGeregelt ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 11 24) = some .besteht ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 11 23) = none ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 24) 0 (kt 2026 11 24) = none ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 30) 14 (kt 2026 12 14) = some .besteht ∧
    arbeitskraefte26a (argKalender .offen) (kt 2026 11 30) 14 (kt 2026 12 15) = some .nichtGeregelt ∧
    vorschuss26a .besteht = .besteht ∧ vorschuss26a .offen = .offen ∧ vorschuss26a .ausgeschlossen = .nichtGeregelt := by
  decide +kernel

/-- **§ 26a Abs 2 Satz 2, Ende am Karfreitag:** Aufforderung am 20. 3. 2026 mit 14 Tagen: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Bekanntgabe am 7. 4. `besteht`. -/
theorem arbeitskraefte26a_karfreitag :
    arbeitskraefte26a (argKalender .offen) (kt 2026 3 20) 14 (kt 2026 4 7) = some .besteht := by
  decide +kernel

/-- **§ 26a Abs 3 und RWN0000024:** Kosten 300 Euro, Forderungen 2 000 und 1 000 Euro: der erste trägt 200 Euro (`ja`), 200,01 Euro `nein`; Kosten 100 Euro bei drei gleichen Forderungen: 33,33 Euro `offen` (Rundung); ein einziger Gläubiger trägt alles. Ersatz nach § 74 nur bei zulässiger Öffnung. -/
theorem kosten26a_beispiele :
    kostenanteil26a 30000 200000 300000 20000 = some .ja ∧ kostenanteil26a 30000 200000 300000 20001 = some .nein ∧
    kostenanteil26a 30000 200000 300000 19999 = some .nein ∧
    kostenanteil26a 10000 100000 300000 3333 = some .offen ∧ kostenanteil26a 10000 100000 300000 3334 = some .offen ∧
    kostenanteil26a 10000 100000 300000 3332 = some .nein ∧
    kostenanteil26a 30000 100000 100000 30000 = some .ja ∧ kostenanteil26a 30000 0 100000 0 = none ∧
    kostenanteil26a 30000 100001 100000 30000 = none ∧
    notwendigNach74_26a .besteht = .nichtGeregelt ∧ notwendigNach74_26a .ausgeschlossen = .ausgeschlossen ∧
    notwendigNach74_26a .nichtGeregelt = .ausgeschlossen ∧ notwendigNach74_26a .offen = .offen := by
  decide

/-- **Satz (§ 26a Abs 3, für alle Beträge):** Ein einziger betreibender Gläubiger trägt genau die ganzen Kosten (`ja`), jeder andere Betrag mit mindestens einem Cent Abstand ist `nein`. -/
theorem kosten26a_einziger (kosten f : Nat) (hf : 0 < f) :
    kostenanteil26a kosten f f kosten = some .ja := by
  simp [kostenanteil26a, show ¬ f = 0 by omega]

/-- **Grenze (§ 27 Abs 1 und 2):** Anspruch 1 000 Euro, Kosten bisher 100 Euro, künftig 50 Euro: gepfändet 1 150 Euro deckt den Bedarf (weitere Pfändung `ausgeschlossen`), 1 149,99 Euro nicht; ein als fremd behauptetes Objekt zählt nicht (RS0000681). -/
theorem weiterePfaendung27_grenze :
    weiterePfaendung27 100000 10000 5000 [(100000, false), (15000, false)] = .ausgeschlossen ∧
    weiterePfaendung27 100000 10000 5000 [(100000, false), (14999, false)] = .nichtGeregelt ∧
    weiterePfaendung27 100000 10000 5000 [(100000, false), (15000, true)] = .nichtGeregelt ∧
    weiterePfaendung27 100000 10000 0 [(100000, false), (10000, false)] = .ausgeschlossen ∧
    weiterePfaendung27 100000 10000 5000 [] = .nichtGeregelt := by
  decide

/-- **Satz (§ 27 Abs 2, für alle Beträge):** Künftige Kosten erweitern den zulässigen Umfang: Ist eine weitere Pfändung mit künftigen Kosten ausgeschlossen, ist sie es auch ohne sie. -/
theorem weiterePfaendung27_kosten_mono (a b c : Nat) (g : List (Nat × Bool))
    (h : weiterePfaendung27 a b c g = .ausgeschlossen) : weiterePfaendung27 a b 0 g = .ausgeschlossen := by
  simp only [weiterePfaendung27] at *
  generalize (List.filter (fun o => !o.snd) g).foldr (fun o s => o.fst + s) 0 = d at *
  by_cases h1 : a + b + c ≤ d
  · simp only [Nat.add_zero, ite_eq_left_iff, reduceCtorEq]; omega
  · simp [h1] at h

/-- **§ 27:** Über das Notwendige hinaus `ausgeschlossen`; Abweisung eines neuen Antrags nur bei eindeutiger Überdeckung (RS0000572); Auswahl der Objekte nach Abs 3; freie Wahl des Mittels außer bei der Sicherungsexekution (RS0000551). -/
theorem umfang27_beispiele :
    umfang27 .ja = .ausgeschlossen ∧ umfang27 .nein = .nichtGeregelt ∧ umfang27 .offen = .offen ∧
    abweisung27 .eindeutig = .besteht ∧ abweisung27 .wahrscheinlich = .ausgeschlossen ∧ abweisung27 .keine = .ausgeschlossen ∧
    auswahl27 false .ja .ja = .besteht ∧ auswahl27 false .ja .nein = .nichtGeregelt ∧ auswahl27 true .ja .ja = .nichtGeregelt ∧
    auswahl27 false .offen .ja = .offen ∧
    wahlDesMittels27 false = .besteht ∧ wahlDesMittels27 true = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Vollzugsort25b
