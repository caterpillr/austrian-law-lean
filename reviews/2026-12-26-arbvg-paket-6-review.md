# Review: ArbVG Paket 6 (§§ 208 bis 243), Zweig `arbvg-6`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweitleser, 26. Dezember 2026, nur gelesen. Umfang: `git diff main...arbvg-6`. Nichts gebaut, keine Mutation, kein Gate mit Lean.

**Ergebnis: nicht mergen, bevor K1 behoben ist.** K1: 4, K2: 9, K3: 3, K4: 9.

Abkürzungen (unter `AustrianLawLean/`): G208 = `ArbVG/SeGeltung208.lean`, S215 = `SeSitze215`, E217 = `SeEntsendung217`, B221 = `SeBeschluesse221`, V228 = `SeVereinbarung228`, BR232 = `SeBetriebsrat232`, F235 = `SeBefugnisse235`, F = `Fragen/SeBetriebsrat.lean`.

## Fragen und falsche Ergebnisse zuerst

### K1: falsches Rechtsergebnis

**K1.1 Ungültiger Rücktritt: trotzdem ist ein neuer SE-Betriebsrat zu bilden.** BR232:219 `seBrNeuBilden`.
§ 237 Abs 2 Z 2: „der SE-Betriebsrat durch Mehrheitsbeschluss seinen Rücktritt beschließt;“ Abs 3: „In den Fällen des Abs. 2 Z 2 und 3 ist … ein neuer SE-Betriebsrat zu bilden.“
`.ruecktritt .. => true` sieht die Stimmen nicht an. `seBrNeuBilden (.ruecktritt 9 4 3 4)` ist `true`, `seBrEndetVorzeitig` für dieselbe Eingabe `false`.
Vorschlag: `| .ruecktritt m a d g => seBrEndetVorzeitig (.ruecktritt m a d g)`, Grenztest.

**K1.2 Frage zur Dauer: gilt nur kraft Gesetzes.** F:69 `frage_se_br_fuenf_jahre`.
§ 232 Abs 2: „Sofern in den Vereinbarungen gemäß den §§ 230 oder 231 nichts anderes bestimmt ist, gelten die Bestimmungen dieses Hauptstückes nicht für diese Vereinbarungen.“ § 230 Abs 1 Z 2 lässt die „Mandatsdauer“ vereinbaren.
„Ihr SE-Betriebsrat … Fünf Jahre“ ist für den vereinbarten SE-Betriebsrat, den Normalfall, falsch.
Vorschlag: „Das kommt darauf an. Beruht er auf einer Vereinbarung, gilt die dort festgelegte Dauer. Entstand er kraft Gesetzes, sind es fünf Jahre.“

**K1.3 Frage ohne Betriebsrat: die Unternehmensgruppe fehlt.** F:35 `frage_se_ohne_betriebsrat`.
§ 218 Abs 3a: „Wenn in keinem österreichischen Betrieb des Unternehmens bzw. der Unternehmensgruppe ein Betriebsrat errichtet ist“.
„In Ihrem Unternehmen gibt es keinen Betriebsrat … entsendet dann die … Interessenvertretung“: Hat ein anderes österreichisches Unternehmen der Gruppe einen Betriebsrat, ist das falsch.
Vorschlag: „Ja. Gibt es in Österreich weder in Ihrem Unternehmen noch in Ihrer Unternehmensgruppe einen Betriebsrat, entsendet seit August 2023 die gesetzliche Interessenvertretung. Sie kann aber nach dem Wortlaut nur Leute der Gewerkschaft schicken.“ (zum letzten Satz K2.1)

**K1.4 Neu zusammensetzen: § 216 Abs 2 bis 4 fallen weg.** S215:220 `seNeuZusammenzusetzen`, V228:152 `seNeuFuerVerhandlung`.
§ 216 Abs 5: „… dass sich die Zusammensetzung des besonderen Verhandlungsgremiums gemäß Abs. 1 bis 4 ändern würde“.
Verglichen werden nur die Sitze nach Abs 1. Erlischt bei einer Verschmelzung eine weitere Gesellschaft oder ändert sich die Rangfolge der Zusatzsitze, antwortet das Modell `false`. Der Docstring verweist auf den Aufrufer, der Typ sagt trotzdem „nein“, und `arbvg_se_neu_zusammensetzen` schreibt „sonst nicht“ fest (`hinweise.py` meldet genau diese Stelle; der Autor hat sie belassen). Die Listen werden außerdem nach Position verglichen: `[500,500]` gegen `[500,500,0]` gilt als Änderung.
Vorschlag: Zusatzkandidaten und Zuteilung mitvergleichen, oder `Wertung` mit `offen`, wenn die Sitze gleich bleiben. (`seBrNeuZusammensetzen` ist richtig: § 233 Abs 2 nennt nur Abs 1.)

### K2: unehrlicher Typ, Umkehrschluss, Widerspruch

1. **Ohne Betriebsrat ist niemand oder fast niemand entsendbar.** E217 `seKandidatGremium`, BR232:153 `seKandidatSeBr`, E217:193. § 217 Abs 1 kennt nur Betriebsratsmitglieder und Leute der freiwilligen Berufsvereinigung. § 234 Abs 1 lässt diese nur zu, „sofern diese Betriebsratsmitglieder gemäß § 53 Abs. 4 sind“. Gibt es keinen österreichischen Betriebsrat, nennt `seEntsendeorgan` (über § 234) auch für den SE-Betriebsrat die Interessenvertretung, die aber niemanden entsenden kann. Das Modell sagt dazu nichts. Vorschlag: eigener Ausgang `offen`, als Wortlautfrage bzw. Spannung festhalten (Anhang Teil 1 lit a der Richtlinie: „in Ermangelung solcher Vertreter, von der Gesamtheit der Arbeitnehmer gewählt oder bestellt“).
2. **Regeln nur für den SE-Betriebsrat kraft Gesetzes allgemein behauptet.** F235:77 und Kopf („SE-Betriebsrat: Geschäftsordnung, …“), ebenso der Eintrag in `site/module.md`. §§ 235 bis 243 stehen im 3. Hauptstück und gelten nach § 232 Abs 2 für Vereinbarungen nicht. Titel, Kopf, Modultabelle und Doc-Texte brauchen „kraft Gesetzes“; `seHauptstueckGilt` ist mit keiner dieser Funktionen verbunden.
3. **§ 227 Abs 4 gegen `seBrKraftGesetzes`.** BR232:124. § 227 Abs 4: scheitern die nach Abs 3 wieder aufgenommenen Verhandlungen, „finden die Bestimmungen des 3. Hauptstückes keine Anwendung“. `seBrKraftGesetzes false true false = true` auch dann; B221 `seDrittesHauptstueckAusgeschlossen false true = true` sagt das Gegenteil. Vorschlag: Eingabe `wiederaufnahme` ergänzen.
4. **`seDarfEinladen` entscheidet den Verzug nicht.** F235:88. § 235 Abs 1: erst wenn das Organ „dieser Pflicht nicht“ nachkommt, die „unverzüglich“ zu erfüllen ist. `organHatEingeladen = false` am Tag nach der Bekanntgabe ergibt `true`. Vorschlag: Eingabe „Organ ist säumig“ als `Wertung`.
5. **Unmögliche Eingaben werden entschieden.** `seEntsendungsbeschluss 0 0 1 1 = some true` (E217:105); `seZweiDrittel ⟨0,0,0,0,0,0,2⟩ = ja`, damit `seAbbruchbeschluss` = angenommen (B221:147); `seSitze 2000 1000 = 20` (S215:141, mehr als alle); `seGeschaeftsordnung 10 9 = true` (F235:113); `seWiedereinberufung` mit mehr Antragenden als Arbeitnehmern (B221:338); `seVereinbarungRechtzeitig` für einen Abschluss vor der Konstituierung = ja.
6. **Eine Gesellschaft kann zwei Zusatzsitze bekommen.** S215:208. Kandidaten sind Paare aus Gesellschaft und Staat: `seZusatzZuteilung 2 [⟨"X","AT",100,…⟩, ⟨"X","DE",90,…⟩] = .alle ["X","X"]`. § 216 Abs 4 teilt Plätze „den beteiligten Gesellschaften“ zu und zählt Gesellschaften; die Richtlinie verbietet Doppelvertretung. Vorschlag: je Name zusammenfassen oder `offen`.
7. **Spannung zu § 218 Abs 3a ist überzeichnet.** E217:44 bis 49. Art 3 Abs 2 lit b gibt das Wahlrecht nur den Arbeitnehmern von Unternehmen, „in denen unabhängig vom Willen der Arbeitnehmer keine Arbeitnehmervertreter vorhanden sind“. Diese Bedingung fehlt im Zitat und in der Folgerung. Wer keinen Betriebsrat wählen wollte, ist davon nicht erfasst.
8. **Antworten für die Zeit vor dem VI. Teil.** Der Teil gilt seit 8. Oktober 2004 (§ 272 Abs 16). `seEntsendeorgan` nennt für ein Datum davor ein Organ (sofern es einen Betriebsrat gibt), `seBrDauerJahre ⟨2000,1,1⟩ = 4`, ebenso Klage- und Verhandlungsfristen. Vorschlag: Vorbedingung nennen oder `nichtGeregelt`.
9. **`seAbberufungPflicht` verliert das „bzw.“.** B221:272. § 223 Abs 2 Z 3 ordnet jedem Entsandten seine Funktion zu. `false true` gilt auch für ein als Betriebsratsmitglied Entsandtes, dessen Nebentätigkeit bei der Gewerkschaft endet. Vorschlag: Art der Entsendung als Eingabe.

### K3: fehlende Prüfung

1. **`@key` ohne die passende Rechnung** (die 219/219 überschätzen): `p223/abs2` (nur Z 3 gerechnet, Z 1, 2, 4, 5 nicht); `p241/abs1/satz1` an `seSondersitzung` (F235:199): Satz 1 ist das Recht auf Unterrichtung **ohne** Antrag, gerechnet wird nur das Treffen nach Satz 2; `p237/abs5` an `seBrNachbesetzung` (Abs 5 sind die Endgründe, gerechnet wird Abs 6); `p228/abs5` an `seSitzeNachScheitern` (die Rechtsfolge, dass das 3. Hauptstück gilt, fehlt; „Umfang der Beteiligungsrechte“ ist nicht die Sitzzahl); `p216/abs5/satz1` (K1.4); `p215/abs4` ist eine reine Weitergabe der Eingabe.
2. **Fehlende Tests:** ungültiger Rücktritt bei `seBrNeuBilden`; gleiche Gesellschaft in zwei Staaten; Wiederaufnahme gescheitert bei `seBrKraftGesetzes`; leere Abstimmung. `seTeilnehmer` zählt ein betroffenes Mitglied, das schon im Ausschuss sitzt, doppelt und hat dafür keinen Fall.
3. **`PLAN.md`** nicht nachgeführt.

### K4: Text

1. F:63 `frage_se_missbrauch_nach_einem_jahr`: falsche Entwarnung. „Nein“ zur Vermutung stimmt, aber § 229 Abs 1 gilt weiter. Vorschlag: „Nein, vermutet wird er dann nicht mehr. Missbrauch kann trotzdem vorliegen, wenn die Änderung geeignet ist, Ihnen Rechte zu entziehen. Dann ist neu zu verhandeln.“
2. F:29 `frage_se_sitz_kleiner_anteil`: „Wir sind 9 % … Bekommen Sie trotzdem einen Sitz?“ ist sinnlos. Vorschlag: „In Österreich arbeiten nur 9 % der Belegschaft unserer künftigen SE. Bekommt Österreich trotzdem einen Sitz im Verhandlungsgremium?“
3. `site/befunde.md`, „SE: Beschlüsse mit einfacher Mehrheit“: sagt nicht, welches Gremium, und lässt die zweite Voraussetzung weg. Vorschlag: „**SE-Verhandlungsgremium: einfache statt absolute Mehrheit.** Nach dem Wortlaut reicht die einfache Mehrheit der Stimmen, wenn sie auch die Mehrheit der Arbeitnehmer vertritt. Die EU-Richtlinie verlangt die Mehrheit aller Mitglieder. Bei Enthaltungen kann das Ergebnis verschieden sein.“
4. `site/befunde.md`, „zwei Versehen“: es sind drei, § 233 Abs 2 „währen“ steht so auch im BGBl. Beim ersten SE-Punkt „oder bei wesentlichen Änderungen sofort“ ergänzen.
5. `site/fehler/arbvg-237-abs-6.md` (auf main) wird durch das Paket überholt: `modul:` zeigt auf `Betriebsrat.lean`, „Der SE-Betriebsrat ist nicht modelliert“ stimmt nicht mehr, und „Tätigkeitsdauer vier statt fünf Jahre“ ist vertauscht (seit 2017 fünf statt vier). Mitziehen, siehe Frage 8.
6. V228:58, EuGH C-706/22: Voraussetzung ist, dass die **beteiligten Gesellschaften** keine Arbeitnehmer beschäftigen und keine Töchter mit Arbeitnehmern haben, nicht nur eine „Holding-SE ohne Arbeitnehmer“. So wiedergeben.
7. BR232, Annahme zu § 170: nennt nicht, warum bis 31. Dezember statt 31. Oktober gerechnet wird (Verlängerung durch BGBl. II Nr. 460/2020). Das Fenster selbst ist richtig.
8. G208:58 und F235:49: leere Abschnitte `## Spannungen`.
9. Namen versprechen mehr: `seAufforderungOrdnungsgemaess` prüft die Angaben nach § 215 Abs 3 nicht; `seVereinbarungVollstaendig` gilt nur für § 230, eine vollständige Vereinbarung nach § 231 wäre „unvollständig“.

## Antworten auf die Fragen

**0 (Sister-Fehler, stand, `@key`).** Postlauf: richtig, inzwischen wie Paket 5. Drittstaaten: nicht einschlägig (§ 216 zählt Mitgliedstaaten). Kraft Gesetzes allgemein behauptet: K1.2, K2.2. Vergessene zweite Voraussetzung: K4.3, K2.3. Ohne Betriebsrat: K2.1. Mehrere Betriebsräte ohne Ausschuss: richtig `offen`. Verbandsinformation: § 215 Abs 5 nicht modelliert, unschädlich. `ja` aus notwendiger Bedingung: K2.4. Unmögliche Eingaben: K2.5. Weitergaben und `@key` ohne Rechnung: K3.1. `stand/`: nur Zuwächse, alle in den Köpfen genannten `NOR` vorhanden.

**1.** Fassungen und Dokumentnummern stimmen; Vorfassungen §§ 218, 230, 237, 243 am Stichtagstext nachgelesen (§ 237 nur Abs 1 verschieden, § 243 Z 1 „vier Jahre“, § 230 „das Verfahren“, § 218 ohne Abs 3a).

**2 (§ 216).** „Oder einen Bruchteil davon“ richtig aufgerundet; Deckel 20 % abgerundet; Kandidaten (nur Verschmelzung, erlöschend, nicht vertreten) richtig; Gleichstand `offen`. Mängel: K2.6, K1.4. Handfall: 101/899 von 1000 ergibt 2 + 9 = 11 Sitze, Deckel 2.

**3 (§§ 221, 227).** Art 3 Abs 4 der Richtlinie gelesen: „absoluten Mehrheit seiner Mitglieder“, Spannung trägt, `offen` vertretbar. Zwei Drittel, zwei Staaten, 25 % / 50 %, Umwandlung, § 221 Abs 4 stimmen. Handfall: 7 Mitglieder, 4 dafür, 3 dagegen: ja nur, wenn auch die Arbeitnehmermehrheit erreicht ist.

**4 (§ 226).** Ab Konstituierung, auch die Verlängerung; Ende als Zeitablauf, freier letzter Tag `offen`. Richtig. Handfall: Konstituierung 31. 8. 2026, sechs Monate bis 28. 2. 2027 (Sonntag), Abschluss am 1. 3. `offen`.

**5.** § 227 Abs 3 und 4, § 228, § 229 Abs 2 (widerleglich, Jahrestag eingeschlossen) stimmen, außer K2.3.

**6.** Mindestinhalte §§ 230, 231 vollständig; „zumindest in dem Ausmaß“ richtig. C-677/20 richtig (die mitentschiedene Gleichbehandlung im Wahlgang fehlt nur als Nebensatz). C-706/22: K4.6.

**7.** Entstehung § 232 Abs 1 richtig (außer K2.3). Die Spannung zu Art 7 Abs 1 lit b trägt am Wortlaut: die Zustimmung der Organe fehlt in § 232; ein österreichisches SE-Gesetz bleibt ungeprüft, das steht dort. Engerer Ausschuss, Mehrheiten, jährliche Sitzung, außergewöhnliche Umstände, fünf bzw. vier Jahre (§ 272 Abs 30), § 243 stimmen. Die Spannung „vier statt fünf Jahre“ trägt (Anhang Teil 1 lit g).

**8 (Redaktionsversehen).** Am authentischen BGBl. I Nr. 82/2004 gelesen: § 237 Abs 2 Z 3 „Konstituierung des Europäischen Betriebsrates“, Abs 6 „Abs. 4 Z 2 bis 5“, § 233 Abs 2 „währen“. So kundgemacht. Abs 6 hat bereits eine Fehlerseite (K4.5). Abs 2 Z 3 gehört auf eine Fehlerseite (eigene Datei oder Erweiterung der bestehenden), Wortlautvorschlag: „… die Klage ist spätestens einen Monat nach Konstituierung des SE-Betriebsrates einzubringen;“. Abs 6: „In den Fällen des Abs. 5 Z 2 bis 5 …“. § 233: „während“ (reiner Tippfehler, kurz mitnennen). Eine neue Seite braucht nach AGENTS.md auch ein Issue.

**9.** Konstante oder Weitergabe mit `@key`: `seArbeitnehmerzahl`, `seBeteiligungUmfasst` und `seAusloeser` (Tabellen, vertretbar), `seBrKosten` (Verweis, vertretbar), `seDrittesHauptstueckAusgeschlossen`, `seGremiumTaetigAb`, `seGremiumMitgliedAb`, `seBrMitgliedAb` (bloße Vergleiche, vertretbar). Alle `@nicht-modelliert` geprüft: tragen (Programmsätze, „unverzüglich“ ohne Frist, Soll-Bedacht, Verweise). Paket 5: keine gemeinsamen Dateien, kein Widerspruch bei Klagefrist und 2020. Auf main kein Modul mit SE-Arbeitnehmerbeteiligung (§ 110 ArbVG erwähnt die SE nur beiläufig; `AktG/Grundzuege` nimmt sie aus).

**10 (Fristen).**

| Frist | Art | Urteil |
|---|---|---|
| Klagen §§ 222 Abs 2 Z 2, 223 Abs 2 Z 5, 237 Abs 2 Z 3, Abs 5 Z 5 (1 Monat) | Handlung, §§ 32, 33 AVG, Postlauf zählt nicht | richtig, Analogie zu RS0052030 gekennzeichnet; 2020 `ungeprueft2020`/`offen` |
| § 226 (6 Monate, bis 1 Jahr) | Abschluss (Handlung) | richtig |
| § 227 Abs 3 (frühestens 2 Jahre) | Sperrfrist | richtig, Jahrestag `offen` |
| § 229 Abs 2 (1 Jahr) | Zeitraum | richtig |
| § 237 Abs 1 (5 bzw. 4 Jahre) | Zeitablauf | rückt nicht, richtig; Ende 16. 3. bis 31. 12. 2020 `offen` |
| § 243 Abs 1 Z 1 | Fälligkeit | richtig |

**11 / 9 (Fragen und Befunde).** `frage_se_verhandlungsdauer`, `_ohne_vereinbarung` (unter ihren Voraussetzungen), `_minderung_sechs_von_zehn`, `_ueberpruefung`: in Ordnung. Übrige: K1.2, K1.3, K4.1, K4.2. Satznamen eindeutig, Modultabellen stimmen mit den Sätzen überein.

**12 (Zitate, ECLI).** `zitate.py` ohne `--offline` je geänderter Lean-Datei: OK. RS0052030: ECLI, Geschäftszahl 8ObA214/94 und Geltung zu §§ 105, 107, 169 bestätigt. RW0000481 (§ 210, OLG Wien 1995) und V72/11 (VfGH 30. 6. 2012) stimmen nach Trefferliste; Inhalt von V72/11 nicht gelesen. C-677/20 und C-706/22 am Spruch geprüft. Richtlinienzitate gegen den CELLAR-Text geprüft.

**13 (Rechtsprechung).** 12 Abfragen. Justiz (Rechtssätze bzw. Texte) zu „Europäische Gesellschaft Betriebsrat“, „SE-Betriebsrat“, „besonderes Verhandlungsgremium“, „ArbVG 218 Europäische Gesellschaft Entsendung“: je 0. VwGH „Europäische Gesellschaft Arbeitnehmer“: 1 (Ra 2016/09/0082, Entsenderecht, nicht einschlägig nach den Normen), Texte 0. VfGH: nur V72/11. Die „Nichts gefunden“-Vermerke halten.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| seGeltung, seRegelGilt, seBeteiligte, seBetroffeneTochter, seBetroffenerBetrieb | §§ 208–210 | stimmt |
| seBeteiligungUmfasst, seUnterrichtungGegenstand, seOrdnungsgemaess, seIstMitbestimmung | § 212 | stimmt |
| seAusloeser, seFehlendeAngaben, seMitbestimmungsangabeVollstaendig, seArbeitnehmerzahl | § 215 | stimmt |
| seAufforderungOrdnungsgemaess | § 215 | Name zu weit (K4.9) |
| seSitze, seSitzeJeStaat, seZusatzDeckel, seZusatzKandidaten | § 216 Abs 1–4 | stimmt (Eingaben K2.5) |
| seZusatzZuteilung | § 216 Abs 4 | K2.6 |
| seNeuZusammenzusetzen | § 216 Abs 5 | K1.4 |
| seKandidatGremium | § 217 Abs 1 | stimmt, Folge ohne Betriebsrat K2.1 |
| seVertretungsbeschlussNoetig, seEntsendungsbeschluss | § 217 Abs 2, 4 | stimmt (K2.5) |
| seOrganBetrieb, -Unternehmen, -Gruppe, seEntsendeorgan, seVersammlungsMitglieder | § 218 | stimmt |
| seVorsitzGewaehlt | § 219 Abs 2 | stimmt |
| seEinfacheMehrheit, seZweiDrittel, seBesondereMehrheitNoetig, seAbschlussbeschluss, seIstMinderung | § 221 | stimmt (K2.5) |
| seGremiumEndet, seGremiumTaetigAb, seKlageEnde, seKlageRechtzeitig | §§ 222, 223 | stimmt |
| seGremiumMitgliedAb, seNachbesetzung | § 223 Abs 1, 3 | stimmt |
| seAbberufungPflicht | § 223 Abs 2 Z 3 | K2.9 |
| seKostenTragen | § 224 Abs 2 | stimmt |
| seVerhandlungsende, seVereinbarungRechtzeitig | § 226 | stimmt |
| seAbbruchbeschluss, seWiedereinberufung, seDrittesHauptstueckAusgeschlossen | § 227 | stimmt |
| seWesentlich, seAnlassTauglich, seStrukturEinberufung, seNeuVerfahren | § 228 | stimmt |
| seNeuFuerVerhandlung | § 228 Abs 3 | K1.4 |
| seSitzeNachScheitern | § 228 Abs 5 | unvollständig (K3.1) |
| seMissbrauchVermutet, seMissbrauch | § 229 | stimmt |
| seFehltNach230, seUmwandlungGewahrt, seFehltNach231, seVerfahrenGewahrt | §§ 230, 231 | stimmt |
| seBrKraftGesetzes | § 232 Abs 1 | K2.3 |
| seHauptstueckGilt, seBrSitze, seBrNeuZusammensetzen, seBekanntgabeAn | §§ 232–234 | stimmt |
| seKandidatSeBr | § 234 Abs 1 | stimmt, Folge K2.1 |
| seDarfEinladen | § 235 Abs 1 | K2.4 |
| seBrVorsitzGewaehlt, seVertreter, seGeschaeftsordnung, seBrBeschluss | § 235 | stimmt (K2.5) |
| seAusschussFehlerhaft, seTeilnehmer | §§ 236, 241 Abs 2 | stimmt (K3.2) |
| seBrDauerJahre, seBrBeginn, seBrEnde, seBrEndetVorzeitig | § 237 | stimmt |
| seBrNeuBilden | § 237 Abs 3 | K1.1 |
| seBrMitgliedAb, seBrNachbesetzung | § 237 Abs 4–6 | stimmt |
| seBrKosten, seAnhoerungsrecht | §§ 238, 239 | stimmt |
| seJahressitzungOffen, seThemaUmfasst, seUnterlageZuUebermitteln | § 240 | stimmt |
| seSondersitzung, seTreffendesGremium, seWeiteresTreffen | § 241 | stimmt, Satz 1 fehlt (K3.1) |
| seBelegschaftInformieren | § 242 | stimmt |
| seUeberpruefungstag, seBeschlussFaellig, seVerhandlerNachBeschluss, seGesetzGiltWeiter | § 243 | stimmt |

## Prüfläufe

`stellen.py --streng` (geänderte Dateien): 106/106, 219/219, 0 Fehler. `hinweise.py`: 0 Fehler, 1 Hinweis (K1.4). `zitate_gate`: Bestand eingehalten. `kernlogik`: 0 harte Verstöße. `check_sources.sh --ohne-tests`: OK. `doppelte-saetze.py`: keine. `site/build.py`: nur eine Zeile ergänzt. `CORRECTIONS.md`: kein veröffentlichtes Ergebnis geändert.

## Nicht geprüft

Lean-Übersetzung und Beweise (nichts gebaut), Mutationsangaben des Autors, Lauf von `site/build.py`, österreichisches SE-Gesetz, §§ 244 ff, §§ 250, 251, Rechtsprechung je Norm bei VwGH und VfGH, Schlichtungsstellen und Bundeseinigungsamt, Materialien.

## Erledigung

26. Dezember 2026. Jeden Befund am Normtext geprüft (`tools/saetze.py`, Richtlinie und EuGH-Spruch über CELLAR, § 233, § 237 am
BGBl. I Nr. 82/2004). Alle 24 tragen. Kein Gate, kein Vollbau; die geänderten Module mit `--wfail` gebaut. Keine
veröffentlichten Ergebnisse berührt (Paket noch nicht gemergt), daher keine Zeile in `CORRECTIONS.md`.

| Befund | Erledigung |
|---|---|
| K1.1 | `seBrNeuBilden` sieht beim Rücktritt die Stimmen an; `seBrEndetVorzeitig` und `seBrNeuBilden` geben `Option Bool` (`none` bei unmöglichen Zahlen). |
| K1.2 | Neue Funktion `seBrDauer` verbindet `seHauptstueckGilt` mit der Dauer; Frage beginnt mit ‚Nicht unbedingt‘. |
| K1.3 | Frage nennt Unternehmen und Unternehmensgruppe und den Kreis der Entsendbaren. |
| K1.4 | `seNeuZusammenzusetzen` vergleicht Sitze nach Staatennamen, bei Verschmelzung auch Zusatzkandidaten und Zuteilung, sonst `offen`; `seNeuFuerVerhandlung` und `seBrNeuZusammensetzen` ebenfalls nach Namen. |
| K2.1 | `seEntsendbar234` (wie `arbvgEntsendbar193` im Paket 5) gibt ohne jeden Betriebsrat `offen`; Spannung zum Unionsrecht. |
| K2.2 | Titel, Kopf, Modultabelle und Doc-Texte sagen ‚kraft Gesetzes‘; Geltungsbereich im Kopf. |
| K2.3 | `seBrKraftGesetzes` hat die Eingabe `wiederaufnahmeGescheitert` und nutzt `seDrittesHauptstueckAusgeschlossen`. |
| K2.4 | `seDarfEinladen` mit der Säumnis als `Wertung`. |
| K2.5 | Unmögliche Eingaben geben `none` oder `offen` (`seSitze`, `seEntsendungsbeschluss`, `moeglich` und damit beide Mehrheiten, `seGeschaeftsordnung`, `seBrBeschluss`, `seWiedereinberufung`, `seVereinbarungRechtzeitig`). |
| K2.6 | Je Gesellschaft höchstens ein Zusatzsitz, Arbeitnehmer aller Staaten zusammen; bei mehreren Staaten `offen`. |
| K2.7 | Bedingung ‚unabhängig vom Willen der Arbeitnehmer‘ zitiert, Spannung darauf beschränkt. |
| K2.8 | Vor dem 8. Oktober 2004 keine Antwort: `seEntsendeorgan` `nichtGeregelt`, `seBrDauerJahre`, `seUeberpruefungstag`, `seVerhandlungsende` `none`, `seKlageEnde` `vorGeltung`, `seBrEnde` `vorGeltung`, Fristfragen `offen`. |
| K2.9 | `seAbberufungPflicht` nimmt die Art der Entsendung. |
| K3.1 | `p223/abs2`: Schlüssel nur an Z 3, die übrigen `@nicht-modelliert`; `p241/abs1/satz1` an neuer `seUnterrichtungAussergewoehnlich`; `p237/abs5` `@nicht-modelliert`; `p228/abs5` neu als `seNachScheitern228`; `p216/abs5/satz1` siehe K1.4; `p215/abs4` `@nicht-modelliert`, `seArbeitnehmerzahl` entfernt. |
| K3.2 | Fälle für ungültigen Rücktritt, zwei Staaten, gescheiterte Wiederaufnahme, leere Abstimmung; `Vorbereitung` hat `betroffeneImAusschuss` (kein doppeltes Zählen). |
| K3.3 | `PLAN.md` führt die Hauptsitzung nach. |
| K4.1, K4.2 | Beide Fragen neu gefasst; K4.1 mit Beispiel zu `seMissbrauch`. |
| K4.3, K4.4 | Zwei Punkte in `befunde.md` neu, der Punkt zur Überprüfung ergänzt. |
| K4.5 | Fehlerseite `arbvg-237-abs-6` nachgeführt. |
| K4.6 | C-706/22: Voraussetzung sind beteiligte Gesellschaften ohne Arbeitnehmer und ohne Töchter mit Arbeitnehmern. |
| K4.7 | Annahme nennt die Verlängerung durch BGBl. II Nr. 460/2020. |
| K4.8 | Leere Abschnitte entfernt. |
| K4.9 | `seAufforderungZeitgerechtSchriftlich` und `seVereinbarungVollstaendig230`. |
| Frage 8 | Neue Seite `site/fehler/arbvg-237-abs-2-z-3.md` (`issue: keines`), ‚währen‘ dort und in `befunde.md`. |

**Mutation** (`-j 1`, nur die geänderten und neuen Definitionen): 367 Mutanten, 335 gültig. Im ersten Lauf 21 Überlebende; 12
waren echte Lücken (Randfälle von `seSitzeJeStaat`, `seSitzeNachStaat`, `seEntsendungsbeschluss`, `moeglich`), nach neuen Fällen
getötet. Die 9 übrigen vertauschen Argumente symmetrischer Funktionen (gleiche Elemente, ‚oder‘) und sind gleichwertig;
`seGleicheKandidaten` und `seBrNeuZusammensetzen` haben nur solche Mutanten.

**Offen:** `seAnlassTauglich` nimmt mehr Antragende als Arbeitnehmer an (nicht Teil der Befunde). Die reinen Datumsvergleiche
`seGremiumTaetigAb`, `seGremiumMitgliedAb`, `seBrMitgliedAb` haben keine Vorbedingung für den 8. Oktober 2004. Ob beim
Verhandlungsgremium einer bereits gegründeten SE die Zusatzsitze noch zählen (§ 228 Abs 3 mit § 216 Abs 5), bleibt `offen`.
