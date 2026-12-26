# Review: Übersichtsseite Formvorschriften (Commit 5ff110502, Vergleich mit 0bd1d39f2)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand der RIS-Abrufe: 26. Dezember 2026. Nichts gebaut, keine Mutation, im Arbeitsbaum nichts geändert.

**Urteil: nicht reif.** K1: 6 · K2: 13 · K3: 5 · K4: 4.

## Befunde

### K1: falsche Aussage oder falsches Ergebnis

**F1 Testament Minderjähriger (Text unter der Testamentsliste).** ‚Wer minderjährig testiert, braucht den Notar oder das Gericht‘. § 569 ABGB: „Mündige Minderjährige können – ausgenommen im Notfall (§ 584) – nur mündlich vor einem Notar testieren.“ Ein gerichtliches oder schriftliches Testament eines 15-Jährigen ist ungültig. Die verlinkte Seite Altersgrenzen sagt es richtig. Vorschlag: ‚Von 14 bis 17 geht es nur mündlich vor einem Notar (im echten Notfall anders). Unter 14 gar nicht.‘ Auch der Baum gibt für Minderjährige mit handschriftlichem Testament ‚Form erfüllt‘; die Frage nach dem Alter gehört an den Anfang oder in den Titel.

**F2 E-Mail bei der Mieterkündigung ist entschieden.** Die Seite sagt ‚ist nicht entschieden‘; Modulkopf und Paketbericht sagen ‚keine Entscheidung gefunden‘. OGH 8 Ob 74/24a (27. 2. 2025), Rz 32: »Einfache, nicht mit elektronischer Signatur versehene E-Mails entsprechen mangels Unterschrift nicht dem Schriftformerfordernis des § 33 Abs 1 MRG (8 Ob 102/16g …)«; Rz 33/34: qualifiziert signierte E-Mail, unterschriebenes Telefax und (dort als gleich gewertet) ein eingescannter unterschriebener Brief per E-Mail genügen. 8 Ob 102/16g steht schon beim selbst zitierten RS0126251. Vorschlag: ‚Eine gewöhnliche E-Mail genügt nicht (OGH 8 Ob 74/24a). Unterschriebener Brief genügt.‘ und ‚Schriftlich heißt nach unserem Modell‘ streichen.

**F3 Fristgebundene Eingaben ‚müssen schriftlich sein‘.** Fußnote ‚Behörde‘. § 49 Abs 1 VStG: „Der Einspruch kann auch mündlich erhoben werden.“ Der Einspruch gegen die Strafverfügung ist der häufigste fristgebundene Rechtsbehelf. Vorschlag: Ausnahme nennen, besser eine eigene Zeile ‚Einspruch gegen Strafverfügung: mündlich oder schriftlich, binnen zwei Wochen‘.

**F4 ‚Berufung oder Beschwerde in der Verwaltung: Text, etwa E-Mail‘.** Eine Beschwerde gegen einen Bescheid des Finanzamts (BAO) ist per E-Mail keine Eingabe (VwGH Ra 2015/15/0007, auf derselben Seite). Nach § 13 Abs 2 AVG gilt E-Mail außerdem nicht, wo die Behörde eine besondere Übermittlungsform vorsieht. Wer der Zelle folgt, kann die Frist versäumen. Vorschlag: Zelle ‚Schriftlich; E-Mail nur, wenn die Behörde sie zulässt (nie beim Finanzamt)‘.

**F5 Finanzamt: ‚… oder Fax‘.** § 2 der Telekopie-Verordnung (BGBl 494/1991): § 1 „gilt nicht für Abgabenerklärungen, für Anzeigen gemäß § 31 Gebührengesetz 1957, für Anträge auf Rückzahlung, Umbuchung oder Überrechnung sowie für Zollanmeldungen“. § 3: Original vor dem Senden unterschreiben und sieben Jahre aufbewahren. Eine Steuererklärung per Fax zählt also nicht. `BAO/Anbringenweg.istEingabe .telefax` ist pauschal `true`, obwohl der Modulkopf sagt, die Verordnungen seien nicht gelesen. Vorschlag: Art des Anbringens als Eingabe; Zelle ‚Post, persönlich oder FinanzOnline (Fax nicht für Erklärungen und Rückzahlungsanträge)‘.

**F6 Baum: ‚Form erfüllt‘ für ein ungültiges Testament.** Die Zeugenfrage lautet ‚Drei Zeugen zugleich, Ihre Unterschrift und Ihr Zusatz, Zeugen unterschreiben?‘. Nach § 579 Abs 2 ABGB müssen die Zeugen „mit einem auf ihre Eigenschaft als Zeugen hinweisenden und eigenhändig geschriebenen Zusatz“ unterschreiben. Wessen Zeugen nur unterschrieben haben, antwortet ‚ja‘ und liest ‚Form erfüllt, wenn die Zeugen dafür geeignet sind‘. Vorschlag: ‚Zeugen unterschreiben mit eigenem Zusatz »als Zeuge«?‘, gern als eigener Knoten.

### K2: irreführend oder wesentliche Einschränkung fehlt

**F7 BAO ab 1. Jänner 2027 (in sechs Tagen).** `NOR40104644` und `NOR40254846` treten mit 31. 12. 2026 außer Kraft. Neu: § 85 Abs 1 „Anbringen können nur durch eine identifizierte Person eingebracht werden.“, Abs 2 elektronisch „ausschließlich in einer durch Gesetz oder Verordnung zugelassenen Weise“, Abs 4 bei Post oder persönlich eigenhändige Unterschrift. In `stand/` steht für § 85 bereits `bekannt`/`befristet`; der neue Eintrag § 86a hat beides nicht. Seite und Modul schweigen. Vorschlag: Hinweis ‚ab 2027‘ samt Modellstichtag; ob Fax bleibt, prüfen.

**F8 Zivilgericht ohne Anwalt fehlt.** § 434 Abs 1 ZPO: Wer nicht anwaltlich vertreten ist, kann Klage, Gesuche und Anträge „zu Protokoll anbringen“ (§ 39 Abs 2 Z 2 ASGG auch in Arbeits- und Sozialsachen). § 74 ZPO sagt selbst „soweit das Gesetz nicht ein Anbringen zu Protokoll gestattet“. Zelle und ‚nehmen Sie einen der genannten Wege‘ verschweigen das. (Rechtsmittel: § 465 und § 520 ZPO verlangen einen Schriftsatz; dafür nicht behaupten.) Auch das Telefax fehlt (RS0119013; im Modul offen).

**F9 Testamentsliste und Baum, häufige Fälle.** (a) ‚Es braucht alles davon‘ mit eigener Unterschrift: Wer nicht schreiben kann, setzt nach § 580 Abs 1 ein Handzeichen; wer nicht lesen kann, braucht das Vorlesen (Abs 2). Der Baum sagt diesen Menschen ‚Form nicht erfüllt‘. (b) Lose Blätter: RS0132929 »Ein fremdhändiges Testament ist formungültig, wenn der Erblasser auf einem losen Blatt unterschrieben hat, ohne dass ein räumlicher oder inhaltlicher Zusammenhang … besteht.« Weder Liste noch Baum erwähnen es. (c) Zeugen: § 587 schließt auch Personen aus, die wegen körperlicher oder geistiger Beeinträchtigung nicht bezeugen können; § 588 Abs 2 auch gesetzliche Vertreter, Organe, Gesellschafter, Machthaber und Dienstnehmer Bedachter. ‚Nahestehend‘ deckt das nicht (etwa Personal des bedachten Heims).

**F10 Zelle ‚Unterschrift und drei Zeugen‘.** Ohne den eigenhändigen Zusatz ungültig. Vorschlag: ‚Unterschrift, eigener Zusatz, drei Zeugen‘.

**F11 Patientenverfügung: acht Jahre.** § 7 Abs 1 PatVG: Die Verbindlichkeit endet nach acht Jahren (oder kürzer), wenn nicht erneuert. Fehlt.

**F12 Lehre auflösen.** Einvernehmlich nach der Probezeit braucht es zusätzlich die Amtsbestätigung des Gerichts oder die Bescheinigung der Arbeiterkammer (§ 15 Abs 5 BAG), bei Minderjährigen in den Fällen des Abs 2 die Zustimmung. Die Übersicht setzt `amtsbestaetigung := true` in `lage`; nur so ‚genügt‘ die Unterschrift. Vorschlag: in die Zelle.

**F13 Einvernehmliche Lösung nur ‚bis 4 Monate nach der Geburt‘.** § 15 Abs 4 MSchG erstreckt den Schutz der §§ 10 und 12 auf die Karenz bis vier Wochen danach. Wer in Karenz mündlich löst, liest aus der Zeile das Gegenteil. Vorschlag: ‚schwanger, nach der Geburt oder in Karenz‘.

**F14 Kündigung im Arbeitsverhältnis.** Nur § 20 AngG. § 32 Abs 1 VBG: Nach einem Jahr kann der Dienstgeber „nur schriftlich und mit Angabe des Grundes kündigen“. Vorschlag: öffentlichen Dienst nennen. (Behindertenausschuss: § 8 BEinstG verlangt Zustimmung, keine Schriftform.)

**F15 Befristung und Kündigung bei Miete.** Auch unterschrieben ist die Befristung einer Wohnung unwirksam, wenn sie unter fünf bzw. drei Jahren liegt (§ 29 Abs 1 Z 3 lit b MRG). Fehlt. Und ‚MRG‘ bleibt unerklärt: §§ 29 bis 36 gelten auch in der Teilanwendung (§ 1 Abs 4); außerhalb (etwa Haus mit höchstens zwei Wohnungen) sagt die Seite nichts.

**F16 Dienstzettel ‚Text, etwa E-Mail‘.** § 2 Abs 1 AVRAG: Regel ist Aushändigen, elektronisch nur „nach Wahl des Arbeitnehmers“. Die Zelle entsteht, weil `genuegt` die Wahl fest auf `true` setzt. Vorschlag: ‚Papier; elektronisch nur, wenn Sie das wollen‘.

**F17 ‚Antrag bei einer Behörde: Mündlich reicht / Keine Form vorgeschrieben‘.** Gilt nur ohne Frist, ohne abweichende Verwaltungsvorschrift und nicht beim Finanzamt. Die Einschränkung gehört in die Zelle.

**F18 Grundbuch ‚eine behördliche Genehmigung kann die Beglaubigung ersetzen‘.** § 31 Abs 2 GBG meint nur die Behörde, „die berufen erscheint, die Interessen desjenigen wahrzunehmen, dessen Recht beschränkt“ wird. Eine Grundverkehrsgenehmigung genügt so nicht. Vorschlag: streichen oder genau sagen.

**F19 Makler-Fußnote und Bauträger-Zelle.** § 31 Abs 1 Z 1 KSchG betrifft Aufwandersatz „auf Grund von zusätzlichen Aufträgen“, nicht ‚Aufwandersatz ohne Erfolg‘ (den erfasst Z 3). Bauträger: Der Erwerber kann sich nur „bis zum Ende der Sicherungspflicht“ berufen (§ 3 Abs 2 BTVG); ohne das liest man ein unbefristetes Recht.

### K3: Modell, Test, Beleg

**F20 Werte, die nicht aus einer Rechtsregel folgen.** ‚Mündlich reicht‘ entsteht aus `formwirkung false …`, das Fehlen eines Formgebots ist also selbst eingesetzt; sechs Einträge in `folge` sind Konstanten (`kauf`, `ruecktrittFernabsatz`, `mieteUnbefristet`, `kaufLiegenschaft`, `arbeitsvertrag`, `antragBehoerde`), `genuegt .antragBehoerde` liest die Form nicht. Der Satz ‚aus den Fachfunktionen berechnet‘ stimmt dafür nicht.
**F21 Seitentest.** Nicht auffallen würden: (1) die Antwort in `Fragen/Formvorschriften.lean` wird falsch; (2) Knotentext in `site/dot/testament-form.dot`/`.svg` wird vertauscht (geprüft wird nur die SVG-Marke); (3) der Kurztext der Seite in `site/build.py` behauptet etwas anderes (nur der Zeilenanfang wird geprüft). Außerdem sind die Prüfsummen ein Festschreiben des heutigen Texts: F1 bis F6 laufen grün durch.
**F22 Mutation.** Der Bericht nennt 155 Überlebende in zwei Sammelgruppen ohne Liste. Ob alle folgenlos sind, ist so nicht prüfbar, und ohne Mutationslauf (hier untersagt) nicht nachzurechnen. Liste je Art nachreichen.
**F23 `@key`.** `ABGB/Erbverzicht.verzichtFormgueltig` trägt `satz1` (Verfügungsfähigkeit, nicht umgesetzt); `BAG/Lehrvertrag.schriftformEingehalten` trägt `satz1` (Begründung durch Eintritt, nicht umgesetzt).
**F24 Telefon.** `KSchG/Gewinnzusagen` (§ 5b: Verträge aus Werbeanrufen zu Gewinnzusagen oder Wetten und Lotterien sind „nichtig“) ist weder verknüpft noch erwähnt; dort hilft auch die E-Mail nicht, die Zelle ‚Text, etwa E-Mail‘ legt das Gegenteil nahe. In der Zelle fehlt außerdem, dass zuerst die Firma das Angebot auf Datenträger bestätigen muss.

### K4: Form

**F25** ‚Beim Online-Knopf heißt ‚gebunden‘ nur: Ohne die Bestätigung sind Sie es nicht.‘ ist unverständlich.
**F26** ‚Ob die Frist läuft, ist offen‘ (Verein): Leser kennen keine Frist. Besser ‚Schriftlich anzeigen, sonst beginnt das Verfahren nicht sicher‘ samt Vier-Wochen-Frist (§ 13 VerG).
**F27** ‚Einvernehmlich lösen‘ ohne ‚Arbeitsverhältnis‘; Vaterschaft ohne „persönliche Erklärung“ und „inländischer“ (§ 145 Abs 1).
**F28** Der Seitenkopf erklärt die qualifizierte elektronische Signatur nicht; sie kommt erst bei ‚Bürgen‘.


## Frage 1 und 2: die 40 Zeilen

| Zeile | Gesetzeswortlaut (kurz) | stimmt |
|---|---|---|
| Sache kaufen | § 883: „mündlich oder schriftlich“ | ja |
| Online bestellen | § 8 Abs 2 FAGG: „ausdrücklich bestätigt“, sonst „nicht gebunden“ | ja |
| Dienstleistung am Telefon | § 9 Abs 2: Bestätigung und Annahme auf Datenträger | im Kern; F24 |
| Rücktritt online/Telefon | § 13 Abs 1: „an keine bestimmte Form gebunden“ | ja |
| Schenkung ohne Übergabe | § 1 lit d NotAktG | ja |
| Zinsloses Darlehen | § 984 Abs 2: Darlehensgeber „schriftlich“ | ja |
| Bürgen | § 1346 Abs 2; § 1432; RS0102904: Zahlung heilt | ja |
| Verbraucherkredit | § 20 Abs 1 VKrG: „Unbeschadet der Wirksamkeit“ | ja |
| Unbefristet mieten | § 883 | ja |
| Befristen | § 29 Abs 1 Z 3, Abs 3; RS0112243 | F15 |
| Mieter kündigt | § 33 Abs 1 MRG: „gerichtlich oder schriftlich“ | Zelle ja; Fußnote F2 |
| Vermieter kündigt | „nur gerichtlich“ | ja |
| Liegenschaft kaufen | § 883 | ja (Ehegatten: Fußnote oben) |
| Grundbuch | § 31 Abs 1 GBG | Zelle ja; F18 |
| Bauträgervertrag | § 3 BTVG | F19 |
| Alleinvermittlung | § 31 Abs 1 Z 2 KSchG | Zelle ja; F19 |
| Wohnungseigentum | § 3 Abs 1 Z 1 WEG: „schriftlichen Vereinbarung“ | ja |
| Testament eigenhändig | §§ 578, 601 | ja (Alter: F1) |
| Testament fremdhändig | §§ 579, 601 | F9, F10 |
| Erbvertrag | §§ 1249, 602 | ja |
| Verzicht | § 551 Abs 1: Notariatsakt oder gerichtliches Protokoll | ja |
| Ehepakt | § 1 lit a NotAktG | ja |
| Heirat, Partnerschaft | § 17 EheG, § 21 (Heilung), § 6 EPG | ja |
| Vorsorgevollmacht | § 262 | ja |
| Patientenverfügung | § 6 PatVG | F11 |
| Vaterschaft | § 145 Abs 1 | im Kern; F27 |
| Arbeitsvertrag | § 883 | ja |
| Dienstzettel | § 2 Abs 1 AVRAG | F16 |
| Einvernehmlich (MSchG) | § 10 Abs 7 | F13 |
| Lehrvertrag | § 12 Abs 1, 7 BAG | ja |
| Lehre auflösen | § 15 Abs 2, 5 | F12 |
| Verein anzeigen | § 11 VerG: „schriftlich anzuzeigen“ | Form ja; F26 |
| GmbH gründen | § 4 Abs 3 GmbHG; § 9a | ja |
| Anteil übertragen | § 76 Abs 2 | ja |
| Vertrag ändern | § 49 Abs 1 | ja |
| Firmenbuch | § 11 Abs 1, 3 UGB | ja |
| Antrag Behörde | § 13 Abs 1 AVG | F17 |
| Berufung, Beschwerde | § 13 Abs 1, 2 AVG | F4, F3 |
| Finanzamt | §§ 85, 86a BAO | F5, F7 |
| Zivilgericht | § 74 ZPO | F8; E-Mail ‚offen‘ ist vertretbar (RS0134639 gegen RS0126972) |

RIS-Links: die Nummern der Seite wurden abgerufen; alle tragen die genannte Bestimmung, mit der Befristung aus F7.

Zu den Teilfragen: (a) Heilung durch Leistung ist richtig (Übergabe; § 1432 für die Bürgschaft), Ehe durch Zeit richtig (§ 21 Abs 2 EheG). ‚Ungültig‘ bei GmbH-Akten und ‚Unwirksam‘ sind teils Lesart aus Formgeboten ohne ausgesprochene Folge; ein konkreter Fehler daraus wurde nicht gefunden (GmbH-Heilung durch Eintragung nicht geprüft). (c) § 33a MRG regelt nur die Verständigung der Gemeinde, keine Form. (e) Vaterschaft: Die Zelle nennt nicht, wer beurkundet; für Zustimmungen gilt nach § 145 Abs 3 dasselbe. (g) FlexKapG: § 12 FlexKapGG lässt statt des Notariatsakts eine Urkunde von Notar oder Anwalt zu; die Zeilen nennen nur die GmbH, ein kurzer Hinweis wäre nützlich. Widerruf durch Zerreißen steht nicht auf der Seite (kein Befund).

## Frage 3: Sprache

‚Unterschrift‘ passt zu § 886 ABGB. ‚Text, etwa E-Mail‘ ‚reicht ohne Unterschrift‘ stimmt als allgemeine Erklärung nicht für Dienstzettel (F16) und Behörden mit eigenem Weg (F4). Zelle und Fußnote widersprechen oder ergänzen sich bei Dienstzettel, Antrag und Testament.

## Frage 4: Text außerhalb der Tabellen

Falsch oder zu weit: F1, F2, F3, F18, F19, F25. Geprüft und richtig: Geltung FAGG und E-Mail-Ausnahme beim Knopf (§ 8 Abs 1; ‚vergleichbare‘ Nachrichtendienste gehören dazu), Ehegattengeschäfte, Signatur bei Bürgschaft (§ 4 Abs 2 SVG), Kreditpflicht, Heirat, Erbvertrag, Verzicht, Stelle bei der Patientenverfügung, Firmenbuch-Ausnahme, § 9a GmbHG, E-Mail ans Finanzamt, RS0112243, RS0126251.

## Frage 5: was fehlt (höchstens sechs, nach Nutzen)

1. Einspruch gegen Strafverfügung (§ 49 VStG).
2. Klage beim Bezirks- oder Arbeitsgericht zu Protokoll (§ 434 ZPO, § 39 ASGG).
3. Kündigung im Arbeitsverhältnis, samt öffentlichem Dienst (§ 32 VBG).
4. Rücktritt vom Haustürgeschäft: formfrei (§ 3 Abs 4 KSchG).
5. Vollmacht für das Grundbuch (§ 31 Abs 6 GBG).
6. Einvernehmliche Scheidung: schriftliche Vereinbarung vor Gericht (§ 55a Abs 2 EheG).

Zu viel: nichts Wesentliches; ‚GmbH-Vertrag ändern‘ ist am ehesten verzichtbar. Ton: Sie-Form und Kürze passen; ‚nach unserem Modell‘ und F25 sind nicht Leserdeutsch.

## Frage 6: Entscheidungsbaum

Bild und Lean stammen aus demselben Wert. Wege: selbst geschrieben und unterschrieben → erfüllt (richtig, Alter ausgenommen: F1); nicht unterschrieben → nicht erfüllt (richtig); Notar/Gericht → eigene Regeln (richtig); Zeugen → F6, F9. `drei_zeugen_wie_gesetz` vergleicht nur ‚drei geeignete oder keine Zeugen‘ und fängt F6 daher nicht.

## Frage 7: Module

Wortvergleich: `Erbverzicht` (richtig; F23), `Dienstzettel` (Funktion richtig, Anwendung F16; Abs 8 nur als nicht modelliert genannt), `Lehrvertrag` (richtig; F23), `Anbringenweg` (F5, F7; kein Geltungsstichtag), `Formgebote` (richtig; Vorbedingungen des § 9 nur als Annahme; F24), `MSchG/Aufloesung` (richtig für Abs 7), `NotariatsaktsG/Pflicht` (richtig samt Abs 3, 4), `SVG/Schriftform` (richtig; wird von der Übersicht nicht aufgerufen, die Fußnote ist nur über Prüfsumme gehalten), `VKrG/Vertragsform` (richtig). Keine doppelte Regel gefunden. Unmögliche Eingaben: keine relevanten. `Uebersicht` ruft je Zeile eine Fachfunktion auf, mit den Vorbehalten F12, F16, F20.

## Frage 8: Rechtsprechung

RS0126251, RS0112243, VwGH Ra 2015/15/0007 (Wortlaut im Modul) tragen die Aussagen. ‚Nichts gefunden‘ zur E-Mail-Kündigung ist widerlegt (F2; Volltextsuche ‚Kündigung Mietvertrag E-Mail Schriftform‘). E-Mail und Zivilgericht: RS0126972 (»nicht aber, dass sie unbeachtlich sind«) und RW0000756; das Modul kennt beide, ‚offen‘ ist vertretbar. Ra 2023/16/0016 nicht erneut abgerufen.

## Frage 9: Seitentest

An das Modul gebunden (Form und Folge aus den beiden Sätzen, Prüfsummen je Zeile). Lücken: F21.

## Frage 10: Fragen

Vier Antworten passen zu Sätzen und Gesetz, höchstens vier Sätze, Sie-Form, klare Antwort zuerst, Gruppe eingetragen; bei Stichprobe kein Widerspruch zu vorhandenen Fragen.

## Frage 11: Navigation und Werkzeuge

Eintrag in `UEBERSICHT_SEITEN` und `FRAGEN_GRUPPE` vorhanden, Modulpfade vorhanden, keine Sprungmarken. Alle mit Rückgabewert 0: `stellen.py --streng` (0 Fehler), `hinweise.py --nur-fehler`, `kernlogik.py` (8 alte Warnungen), `zitate_gate.py`, Seitentest (OK, 40 Zeilen), `test_ris.py` (90 Tests), `doppelte-saetze.py` (keine Ausgabe), `check_sources.sh --ohne-tests`. Die Seite selbst wurde nicht gebaut oder im Browser angesehen.

RIS-Schreibfehler: keine aufgefallen.

## Liste

- F1 K1 Minderjährigen-Testament: nicht vor Gericht, nur mündlich vor Notar
- F2 K1 E-Mail bei Mieterkündigung ist entschieden
- F3 K1 Einspruch nach VStG auch mündlich
- F4 K1 ‚Beschwerde: E-Mail‘ beim Finanzamt ungültig
- F5 K1 Fax nicht für Abgabenerklärungen und Rückzahlungsanträge
- F6 K1 Baum ohne Zeugenzusatz
- F7 K2 BAO-Neuregelung ab 2027 fehlt
- F8 K2 Protokollarklage fehlt
- F9 K2 Handzeichen, lose Blätter, Zeugenausschluss
- F10 K2 Zelle ohne Zusatz
- F11 K2 Patientenverfügung acht Jahre
- F12 K2 Lehre: Bescheinigung fehlt
- F13 K2 Karenz fehlt
- F14 K2 VBG-Kündigung schriftlich
- F15 K2 Mindestbefristung, MRG-Reichweite
- F16 K2 Dienstzettel: Papier ist die Regel
- F17 K2 Antrag mündlich nur mit Vorbehalten
- F18 K2 Grundbuch: Genehmigung zu weit
- F19 K2 Makler-Fußnote, Bauträger-Frist
- F20 K3 eingesetzte statt berechnete Werte
- F21 K3 drei Lücken im Seitentest
- F22 K3 Mutanten nicht belegt
- F23 K3 `@key` ohne Umsetzung
- F24 K3 § 5b KSchG und Firmenbestätigung fehlen
- F25 K4 Satz zum Online-Knopf
- F26 K4 ‚Frist offen‘ beim Verein
- F27 K4 ‚Arbeitsverhältnis‘, ‚persönlich, inländisch‘
- F28 K4 Signatur im Kopf

Zahl je Klasse: K1 6, K2 13, K3 5, K4 4. **Urteil: nicht reif.**

## Erledigung

Inoffiziell, keine Rechtsauskunft. Bearbeitet von einem KI-Agenten der Maintainer am 26. Dezember 2026. Alle 28 Befunde
wurden am Normtext geprüft; keiner wurde verworfen.

| Befund | Erledigung |
|---|---|
| F1 | Baum fragt zuerst das Alter; Zellen der Testamente mit ‚ab 18‘; Punkt ‚von 14 bis 17 nur mündlich vor einem Notar‘. |
| F2 | 8 Ob 74/24a (Rz 32 bis 34) und 8 Ob 102/16g im Volltext gelesen; `MRG/Kuendigung`, Kopf der Übersicht, Zelle, Punkt und Paketbericht berichtigt. |
| F3 | Eigene Zeile Einspruch, mündlich möglich, zwei Wochen (`einspruchFormZulaessig` in `VStG/Strafverfahren`). |
| F4 | Zeile ‚Beschwerde gegen einen Bescheid‘ mit Vorbehalt für E-Mail und Finanzamt. |
| F5 | `BAO/Anbringenweg.istEingabe` nimmt Art und Tag; Telefax nie für die Ausnahmen des § 2 Telekopie-Verordnung. |
| F6 | Eigene Frage ‚als Zeuge‘; `baum_wie_gesetz` prüft jeden Weg, auch den fehlenden Zusatz. |
| F7 | §§ 85, 86a BAO in beiden Fassungen gelesen; die Zelle gilt ab 2027, der alte Stand steht im Punkt; `stand/` ergänzt. |
| F8 | Eigene Zeile Klage ohne Anwalt (`Formvorschriften/Protokollanbringen`); §§ 465, 520 ZPO: nicht für Berufung und Rekurs. |
| F9 | Punkte zu Handzeichen, Vorlesen, losen Blättern (RS0132929) und ausgeschlossenen Zeugen. |
| F10 | Zelle nennt eigenen Zusatz und Zeugenzusatz. |
| F11 | Zelle: höchstens acht Jahre. |
| F12 | Zelle: nach der Probezeit zusätzlich Bestätigung. |
| F13 | Zeile und Punkt nennen Karenz und Väter (§ 15 MSchG, § 7 VKG). |
| F14 | Satz zu § 32 VBG. |
| F15 | Mindestdauer fünf bzw. drei Jahre; ‚Mietrechtsgesetz‘ erklärt, Reichweite nach § 1 MRG. |
| F16 | Zelle: Papier; elektronisch nur, wenn Sie das wählen. |
| F17 | Vorbehalte (Frist, Finanzamt) in der Zelle. |
| F18 | Halbsatz zur behördlichen Genehmigung gestrichen. |
| F19 | Aufwandersatz richtig beschrieben; Bauträger ‚bis zum Ende der Sicherungspflicht‘. |
| F20 | Kopf von `Formvorschriften/Uebersicht` benennt die eingesetzten Werte und die frei formulierten Zellentexte. |
| F21 | Test prüft Antworten der Fragen, Knotentexte in DOT und SVG und den Kurztext; je eine absichtliche Änderung wurde erkannt. |
| F22 | Liste unten. |
| F23 | `@key` für nicht umgesetzte Sätze durch `@nicht-modelliert` ersetzt (`ABGB/Erbverzicht`, `BAG/Lehrvertrag`). |
| F24 | Satz zu § 5b KSchG; Zelle: zuerst bestätigt die Firma. |
| F25 bis F28 | Online-Knopf neu formuliert; Verein ‚Verfahren beginnt nicht sicher‘ mit Frist; ‚Arbeitsverhältnis‘ und ‚persönlich, inländisch‘ ergänzt; Signatur im Kopf erklärt. |

Zusätzlich aufgenommen: Rücktritt vom Haustürgeschäft, einvernehmliche Scheidung, FlexKapG. Die Tabelle hat jetzt
44 Zeilen. CORRECTIONS.md: keine Zeile; an den schon veröffentlichten Modulen kamen nur Rechtsprechung, Funktionen und
`@nicht-modelliert`-Angaben dazu, und kein anderes Modul und keine Frage nannte die E-Mail-Kündigung offen.

### Offenes

* Ob das Telefax ans Finanzamt ab 2027 noch zählt: Die Telekopie-Verordnung steht in Kraft, verweist aber auf einen Satz
  des § 86a BAO, den es ab 2027 nicht mehr gibt.
* E-Mail ans Finanzamt ab 2027: nur die FinanzOnline-Verordnung 2027 gelesen, andere Verordnungen nicht.
* E-Mail und Telefax ans Zivilgericht bleiben offen.
* Rücktritts-, Beschwerde- und Widerspruchsfristen sind nicht neu modelliert.
* Kein Vollbau und kein Gate in diesem Lauf; gebaut wurden die geänderten Module und ihre direkten Aufrufer.

### Mutation

| Modul (Definitionen) | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|
| `BAO/Anbringenweg` | 14 | 14 | 0 | 0 |
| `Formvorschriften/Protokollanbringen` | 1 | 1 | 0 | 0 |
| `einspruchFormZulaessig` | 1 | 1 | 0 | 0 |
| `erklaerungsweiseZulaessig` | 1 | 1 | 0 | 0 |
| `vereinbarungFormgerecht` | 3 | 3 | 0 | 0 |
| `Formvorschriften/DiagrammTestament` | 30 | 29 | 1 | 10 |
| `Formvorschriften/Uebersicht` | 580 | 415 | 165 | 66 |

Im Baum überlebt nur die Farbe des Anfangsknotens. Die 165 Überlebenden der Übersicht, je Art mit einem Beispiel:

| Art | Zahl | Beispiel | Warum folgenlos |
|---|---|---|---|
| `stufen` | 83 | bei `kauf` wird `.text` zu `.unterschrift` | Nur die schwächste genügende Form steht auf der Seite. |
| `genuegt`, Vergleich der Stufe | 16 | `formwirkung false (s == .muendlich)` | Ohne Formgebot, oder wo beide Weisen genügen, hängt das Ergebnis nicht an der Form. |
| `genuegt`, Argumente, Verknüpfung, Zahl | 16 | `erlaubt ⟨true, true, false, false⟩` | Das Argument ändert das Ergebnis der Fachfunktion nicht; bei `heirat` und `klageProtokoll` haben beide Teile denselben Wert. |
| `folge`, Argumente und Zahl | 32 | `telefonGebunden true false` | Dieselbe Folge. |
| Hilfswerte (`privaturkunde` 10, `befristet` 4, `anzeige`, `lage`, `trauung`, `wev` je 1) | 18 | `befristet 61` statt `60` | Das Feld entscheidet den verglichenen Punkt nicht. |

`formZelle` und `folgeZelle` haben keine gültigen Mutanten; sie sind durch `zellen_form` und `zellen_folge` wörtlich
festgehalten.
