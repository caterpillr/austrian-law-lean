# Review PR #1311: FinStrG Paket 6 (§§ 89 bis 97), Stand e3a52e80 gegen 89681176

Zweiter Leser; nur gelesen, nichts gebaut. Kürzel: B = `AustrianLawLean/FinStrG/Beschlagnahme.lean`, D = `…/Datentraeger.lean`, H = `…/Durchsuchung.lean`, F = `AustrianLawLean/Fragen/FinanzstrafrechtErmittlung.lean`.

## K1: falsches Rechtsergebnis

**K1-1. `sofortigeEinsicht` erlaubt den Zugriff auf Daten, obwohl die Beschlagnahme unzulässig ist.** D:185.
Die Funktion ist nur `anordnungGedeckt f.anordnung`. Sie ignoriert `erforderlich`, `bestimmteTatsachen`, `verhaeltnismaessig` und `schutz`. `{ musterHandy with anordnung := .keine .ja .ja, erforderlich := .nein }` oder `… schutz := musterKanzlei }` ergibt `datenbeschlagnahme = .nein`, aber `sofortigeEinsicht = .ja`. Für die schriftliche Anordnung gilt dasselbe.
Normtext § 92b Abs 5: „… Datenträger, die einer Beschlagnahme nach Abs. 1 und Abs. 2 unterliegen, von sich aus zu beschlagnahmen … In diesem Fall sind die genannten Organe von sich aus zu einem Zugriff auf und Einsicht in die Daten vorläufig ohne Anordnung berechtigt“. Abs 8: „… um im Rahmen der Anordnung … die erforderlichen Daten zu sichern.“
Vorschlag: `beschlagnahmeRechtmaessig` (mit `tag`) verwenden; Negativbeispiele. Auch der Doc-Satz „immer, wenn sie ohne Anordnung beschlagnahmen dürfen“ ist dann erst richtig.

**K1-2. `verteidigungsschutz` gibt für Tage vor dem 2. August 2016 die alte Regel falsch wieder.** B:160.
Alt (NOR40144900, ebenso 1997 und 2010): „In den Fällen des Abs. 3 lit. b unterliegen bei berufsmäßigen Parteienvertretern Gegenstände, die zu deren Information hergestellt wurden, in keinem Fall der Beschlagnahme“. Geschützt war alles zur Information **jedes** berufsmäßigen Parteienvertreters, nicht nur zur Verteidigung, und nur bei Parteienvertretern (nicht bei jedem Verschwiegenen). Das Modell verlangt auch für 2015 `fuerVerteidigung` und nimmt `beimVerschwiegenen`. Beleg, den das Modell damit falsch beantwortet: Unterlage zur Information der Steuerberaterin ohne Verteidigungszweck, Tag 2015 → `.ja` statt `.nein`. Der Kopf sagt, Funktionen mit Tag seien ab 2008 geprüft.
Vorschlag: vor 2016 eigener Zweig mit Eingaben `parteienvertreter` und `zuDessenInformation`, sonst `.offen`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch, unbelegte Zuschreibung

**K2-1. Bankschranke: VwGH 96/15/0267 wird mehr zugeschrieben, als er entschieden hat.** B:33, B:272 f.
Gelesen: „… folgt aus dem Bankgeheimnis nur für die Beschlagnahme ‚bei Kreditinstituten‘ eine Einschränkung, und überdies nur für auf § 89 Abs. 3 lit. b FinStrG gestützte Maßnahmen.“ Es ging um Unterlagen bei Rechtsanwälten, nicht um eine verdächtige Bank. „Ist die Bank selbst verdächtig, gilt die Schranke daher nicht“ ist eine Folgerung; der Doc-Satz „(VwGH 96/15/0267)“ stellt sie als Entscheidung dar. Außerdem erging er zur alten Fassung, in der beide Regeln **ein** Satz hinter „In den Fällen des Abs. 3 lit. b“ waren. Heute ist § 89 Abs 4 Satz 2 ein eigener Satz ohne diese Einleitung: „Bei Kreditinstituten … unterliegen Gegenstände … der Beschlagnahme nur für Finanzvergehen, für die das Bankgeheimnis … aufgehoben ist …“.
Vorschlag: bei verdächtiger Bank und nicht erfüllter Schranke `.offen`; Lesart mit Gegenlesart und altem Wortlaut benennen.

**K2-2. Vergleich Finanzstrafbehörde/Kriminalpolizei wird von den Materialien nicht getragen, sondern spricht dagegen.** D:187 f, Kopf „Befunde“, Modultabelle, PR-Text, reviews/….
ErläutRV 310 BlgNR XXVIII. GP, Zu § 92b: „In Abs. 5 sollen die Bestimmungen des § 115f Abs. 4 StPO nachvollzogen werden. Auch im verwaltungsbehördlichen Finanzstrafverfahren soll die Beschlagnahme … und der vorläufige Zugriff bzw. die vorläufige Einsichtnahme bei Gefahr im Verzug ohne Anordnung … möglich sein, jedoch nur in den Fällen, in denen andernfalls der Verlust … zu befürchten wäre.“ Der Gesetzgeber versteht die StPO also so, dass der Zugriff auch bei Verlustgefahr erlaubt ist, und das FinStrG als **Einschränkung**. Die Gegenaussage beruht allein auf der Lesart „nur Z 3“ in `StPO.Sicherstellung`.
Vorschlag: Befund und Satz `einsicht_weiter_als_stpo` streichen oder als offene Frage mit diesem Materialienzitat führen (dazu Issue gegen `einsichtVorlaeufig`).

**K2-3. Datenträger-Funktionen antworten für Tage vor 2026.** D:159, D:163, D:185.
`beschlagnahmeRechtmaessig ⟨2025,3,2⟩ musterHandy` ergibt `.ja`, obwohl es die §§ 92a ff nicht gab; `keine .ja .nein` ergibt 2025 `.nein`, damals galt § 89 Abs 2 ohne Verlustgefahr für den Datenträger. Der Kopf („Alle Funktionen gelten nur …“) verhindert das nicht.
Vorschlag: vor 2026 bzw. bei `geltungsumfang ≠ .alle` `.offen`.

**K2-4. Vier fest verdrahtete Lesarten ohne Satz, der den Unterschied zeigt** (AGENTS „Offene Lesarten“): 24 Stunden ab Beschlagnahme (D:220) und ab Durchsuchungsbeginn (H:190; die Funktions-Docs nennen keine Lesart), Abwesenheit nach § 89 Abs 5 nur beim Verschwiegenen (B:306), § 89 Abs 9 vor Abs 8 (B:247). Normtext § 92b Abs 3: „Die Kopie der Anordnung ist in diesem Fall innerhalb der nächsten 24 Stunden zuzustellen.“ Abs 5 § 89: „oder ist er bei der Beschlagnahme nicht anwesend“.
Vorschlag: je eine Gegenlesart-Funktion mit Beispiel oder `.offen`.

**K2-5. § 93 Abs 7 vor 2011: Aussage im Kopf trifft nicht zu.** H:15, H:235.
NOR12043123 Abs 7: „Über Beschwerden gegen Bescheide nach Abs. 1 entscheidet der Vorsitzende des Berufungssenates …“. Das Beschwerderecht gegen den Befehl und die Stelle standen also im Gesetz; „nannte dieses Recht nicht ausdrücklich“ und `none` sind falsch.
Vorschlag: eigener Konstruktor `vorsitzenderDesBerufungssenates`. Dazu: am 31. Dezember 2013 offene Rechtsmittel gingen nach § 265 Abs 1s lit a an das Bundesfinanzgericht; `tag` ist nicht erklärt (Tag der Durchsuchung? der Entscheidung?).

**K2-6. Antwort bei der Steuerberaterin zu weit.** F:55.
„Den übrigen Schriftverkehr mit Ihnen nicht, solange die Steuerberaterin nicht selbst verdächtig ist“. § 89 Abs 3 lit b nimmt auch Gegenstände aus, „welche zur Begehung des Finanzvergehens bestimmt waren oder diese erleichtert haben oder die aus dem Finanzvergehen herrühren“. Solcher Schriftverkehr darf beschlagnahmt werden.
Vorschlag: „außer er war zur Tat bestimmt, hat sie erleichtert oder stammt aus ihr“. Ebenso: „nach dem Zweck des Gesetzes auch bei Ihnen zu Hause“ → der Wortlaut sagt es selbst („auch wenn sich diese Gegenstände in der Verfügungsmacht des Beschuldigten … befinden“).

**K2-7. `abschrift` verneint bei Verzögerung oder Beeinträchtigung.** B:413.
§ 92 Satz 2: „Die Abschriftnahme ist zu bewilligen, wenn nicht Verdunkelungsgefahr oder Verabredungsgefahr besteht.“ Die Schranken des Satzes 1 stehen dort nicht. Die Verknüpfung mit `buechereinsicht` ist eine Lesart und nirgends als solche benannt.

## K3: fehlende Prüfung oder Regel

**K3-1.** D:144–163: `Datenfall` kennt die Datenart nicht. § 92b Abs 5 erlaubt ohne Anordnung nur, „Datenträger … zu beschlagnahmen“; für reine Cloud-Daten oder einen schon nach § 89 beschlagnahmten Datenträger (Abs 2 Z 3) liefert `keine .ja .ja` `.ja`.
**K3-2.** D:310: keine Person „nicht beschuldigt, aber Datenträger abgenommen“. Ihr gibt § 92b Abs 9 Beschwerde („Die Person, deren Datenträger und Daten beschlagnahmt wurden, sowie der Beschuldigte“). `betroffener` und `dritter` ergeben `false`.
**K3-3.** Weder modelliert noch unter „Nicht modelliert“: § 92h Abs 5 Satz 2 („hat sie unverzüglich die Entscheidung des Vorsitzenden des Spruchsenates einzuholen“, gehört ins Modell); § 92e Abs 6 und § 92 Satz 3 (kein abgesondertes Rechtsmittel, gehört ins Modell); § 92e Abs 5 Vernichtung von Amts wegen; § 92h Abs 3 Satz 3 (Anregungsrecht von Beschuldigtem und Betroffenem); § 89 Abs 5 Satz 2 (Feststellungsbescheid); § 92b Abs 4 Sätze 2 bis 4 und Abs 5 Sätze 3 und 7 (Zustellung, mündliche Gründe).
**K3-4.** B Kopf und `geboten`: Die Verhältnismäßigkeit der Beschlagnahme fehlt. VwGH 88/16/0075 (ECLI:AT:VWGH:1988:1988160075.X02): Die Sicherung des Verfalls „muß in Hinsicht auf die Verhältnismäßigkeit der Maßnahme … überprüft und unter Abwägung aller Umstände begründet werden“. Die Abfrage las nur die jüngsten 25 Dokumente.
**K3-5.** D:205: `anordnungVollstaendig` ist mit nichts verbunden; eine unvollständige schriftliche Anordnung ergibt `.ja` und verwertbaren Beweis. Mindestens benennen oder `.offen`.
**K3-6.** Unmögliche Eingaben und Ränder: `gesuchtesGefunden` bei `durchsuchungOderFestnahme := false` ergibt `.ja` (B:273); § 89 Abs 3 schützt nur „Beweismittel“, `schutzLaesstZu` greift auch bei bloß verfallsbedrohter Ware; Grenztag `anhaengig` = 31. 12. 2025 fehlt (D:87).
**K3-7.** Vier Verweisfehler ohne Seite in `site/fehler/` und ohne Issue (AGENTS 8a). Am Text geprüft, alle vier echt: § 92a Abs 2 Z 1 („Anordnung … nach § 92b Abs. 2“, die Anordnung steht in Abs 3; Z 4 verweist richtig); § 92b Abs 5 („Abs. 1 Z 2“, Abs 1 hat keine Ziffern, gemeint Abs 2 Z 2); § 92d Abs 1 („§ 92 Abs 2 Z 4“, § 92 hat keine Absätze, gemeint § 92a); § 92g („§ 92b Abs. 5“; § 115k StPO nimmt § 115f Abs 5 aus, die neuerliche Anordnung, hier Abs 6).

## K4: Text

**K4-1.** B:50: „zwei Maßstäbe (96/16/0227 und 90/16/0008)“: 96/16/0227 verwendet im selben Absatz **beide** Formeln („mit hoher Wahrscheinlichkeit … zu spät“ und „schon die geringste Gefahr reicht“). Das offenlegen; die „geringste Gefahr“ steht auch in 89/13/0161.
**K4-2.** F:16: „Nur wenn es zu lange dauern würde, die Anordnung zu holen“. § 93 Abs 4 verlangt Gefahr im Verzug und dass „weder einer schriftlichen noch einer mündlichen“ Anordnung möglich ist.
**K4-3.** F:39 und F:64: Beschwerde ohne Frist. § 150 Abs 2: „Die Rechtsmittelfrist beträgt einen Monat.“ Bei der Maßnahmenbeschwerde ab Kenntnis. Für Laien nötig.
**K4-4.** H:24: Der Satz aus 97/14/0111 zur Finanzordnungswidrigkeit antwortet nur auf die Gegenschrift; getragen wird die Aufhebung von fehlendem Verdacht und (zusätzlich) Unverhältnismäßigkeit. Als Nebenbemerkung kennzeichnen.
**K4-5.** D:365: „nach der Aufbereitung“ steht nicht in § 92g; `.sonst → false` darf die Aufbereitung an der Arbeitskopie (§ 92d Abs 1) nicht erfassen. B:160: `verschwiegenerVerdaechtig` wirkt auch, wenn die Unterlage beim Beschuldigten liegt (`.ja` hebt den Schutz auf); am Feld erklären. F:55 erwähnt den Verdacht gegen den Verteidiger nicht.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `geboten`, `formGedeckt` | § 89 Abs 1, 2, § 96 | stimmt (K3-4, K3-6) |
| `Unterlage.nachLitB`, `schutzLaesstZu` | § 89 Abs 3 | stimmt; nur „Beweismittel“ nicht geprüft (K3-6) |
| `verteidigungsschutz` / `Eng` | § 89 Abs 4 Satz 1 | heute vertretbar; vor 2016 Abweichung (K1-2) |
| `bankgeheimnisLaesstZu` | § 89 Abs 4 Satz 2 | stimmt |
| `zulaessig` | §§ 89, 96 | Abweichung Bank (K2-1) |
| `sendungLaesstZu` | § 89 Abs 8, 9 | stimmt, Vorrang ist Lesart (K2-4) |
| `zuVersiegeln` | § 89 Abs 5 | Lesart (K2-4), sonst stimmt |
| `freigabeErlaubt` | § 89 Abs 7 | stimmt |
| `verwertungErlaubt` | § 90 Abs 2, 3 | stimmt |
| `rueckgabepflicht` | § 91 Abs 2 | stimmt |
| `buechereinsicht` / `abschrift` | § 92 | stimmt / Abweichung (K2-7) |
| `darfBeschlagnahmeAnfechten` | § 152 Abs 1 | stimmt |
| `geltungsumfang`, `regeln` | § 92a Abs 1, § 265 Abs 10 lit b | stimmt |
| `anordnungGedeckt`, `beschlagnahmeRechtmaessig`, `datenbeschlagnahme` | § 92b Abs 1, 3, 5, 7 | Abweichung (K2-3, K3-1) |
| `sofortigeEinsicht` | § 92b Abs 5, 8 | Abweichung (K1-1) |
| `anordnungVollstaendig` | § 92b Abs 4 | stimmt |
| `kopieRechtzeitig` | § 92b Abs 3 | Lesart (K2-4) |
| `berichtSpaetestens`, `nachBericht` | § 92b Abs 5 | stimmt |
| `ergebnisseZuVernichten` | § 92b Abs 10 | stimmt |
| `jetztZuLoeschen` | § 92d Abs 3 | stimmt |
| `hatRecht`, `zuInformieren` | § 92e, § 92h | Person fehlt (K3-2) / stimmt |
| `alsBeweisVerwertbar` | § 92f Abs 1 | stimmt (K3-5) |
| `zugriffErlaubt` / `Wortlaut` | § 92g | benannte Lesart (K4-5) |
| `meldungAnRechtsschutzbeauftragten` | § 92h Abs 1 | stimmt |
| `anordnungGedeckt`, `anordnender` | § 93 Abs 1, 4 | stimmt |
| `hausdurchsuchung`, `istHausdurchsuchung` | § 93 Abs 2 | stimmt (Ausnahme für alle Alternativen nach VwGH, K4-4) |
| `personendurchsuchung` / `Eng` | § 93 Abs 3 | stimmt, Lesart benannt |
| `durchfuehrungKorrekt` | § 95 | stimmt |
| `kopieNachMuendlicherRechtzeitig`, `bescheinigungRechtzeitig` | § 93 Abs 1, 6 | Lesart (K2-4) / stimmt |
| `zuzuziehen`, `aufVertrauenspersonWarten` | § 93 Abs 5 | stimmt |
| `gelegenheitZurHerausgabe` | § 94 Abs 2 | stimmt; bloße Verneinung der Eingabe |
| `beschwerdestelle` | § 93 Abs 7 | Abweichung vor 2011 (K2-5) |

## Antworten auf die Fragen

1. Siehe K1-2, K2-1, K2-4, K3-4, K3-6. Die weite Lesart zu Verteidigungsunterlagen beim Beschuldigten tragen Wortlaut („auch wenn sich diese Gegenstände in der Verfügungsmacht des Beschuldigten …“) und ErläutRV 1190 BlgNR XXV. GP, Zu Z 7 („zu kurz greift“, am Text geprüft). §§ 90, 91: in Ordnung.
2. K2-7, K3-3.
3. K1-1, K2-2, K2-3, K3-1, K3-5. Frist 14 Tage: Beginn und Verschiebung nach § 56 Abs 2 mit § 108 BAO stimmen; „ohne unnötigen Aufschub“ ist genannt. Der Vergleich „Behörde darf hineinschauen, Kriminalpolizei nicht“ trägt nicht.
4. § 265 Abs 10 lit b richtig; Grenztage bis auf `anhaengig` 31. 12. 2025 geprüft.
5. K2-4, K2-5, K4-2, K4-4. Zwei Vertrauenspersonen, Ausschluss Verdächtiger, Geschäftsräume, § 94/95: in Ordnung. 24 Stunden beim Hausrechtsgesetz: dort ebenfalls eine benannte Lesart.
6. Ra 2026/16/0048 und 2003/16/0119 im Volltext gelesen: tragend entschieden, richtig wiedergegeben. VfGH E 555/2020: Rechtssatz gelesen, stimmt.
7. Auslegungen: K2-4; Verweise: K3-7.
8. K2-6, K4-2, K4-3. Keine Ratschläge zum Umgehen der Verfolgung.
9. K3-3.
10. Keine veröffentlichten Ergebnisse geändert (nur neue Dateien; `Geltung` nur Doc-Kommentare), CORRECTIONS.md nicht nötig. `gelegenheitZurHerausgabe` ist eine bloße Verneinung; `sofortigeEinsicht` reicht nur eine Eingabe durch, und genau das ist K1-1.

## Prüfwerkzeuge

`stellen.py --streng` 0 Fehler (die drei Module tragen keine Stellen-Tags und werden dort nicht geprüft); `hinweise.py` ohne Treffer in den neuen Dateien; `zitate.py --offline` „OK“, aber 19 Dokumente ohne Zwischenspeicher (nicht geprüft); `zitate_gate.py` ohne neuen Fehler gemeldet; `check_sources.sh --ohne-tests` und `kernlogik.py` grün (2 Altwarnungen); doppelte Sätze: keine Meldung.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate (Vorgabe): Die Aussagen über Funktionswerte sind aus den Definitionen gelesen. Bundesfinanzgericht. Trefferzahlen der Abfragen und „nichts gefunden“ nur teilweise nachgesucht (eigene Volltextsuche zur Verhältnismäßigkeit). VfGH B 144/86 und B 1837/88 nur als Rechtssatz; VwGH 96/15/0155 X04 nicht gelesen. Zitate ErläutRV 310 und 1190 geprüft, andere Materialien nicht. § 97 und Zollrecht. ADG.

## Erledigung

Alle 21 Befunde sind am Gesetzestext und, wo eine Entscheidung genannt ist, an deren Text im RIS nachgeprüft. Alle treffen zu und sind behoben. Zeilenangaben oben beziehen sich auf den geprüften Stand e3a52e80.

| Befund | Was geändert ist |
|---|---|
| K1-1 | `sofortigeEinsicht` verlangt die rechtmäßige Beschlagnahme und nimmt den Tag. Die Zweckbindung des § 92b Abs 8 („um im Rahmen der Anordnung“) ist eine Eingabe. Satz `einsicht_nur_bei_rechtmaessiger_beschlagnahme`, Negativbeispiele in `finstrg_sofortige_einsicht_beispiele`. |
| K1-2 | `verteidigungsschutz` hat bis 1. August 2016 einen eigenen Zweig: geschützt ist, was zur Information eines berufsmäßigen Parteienvertreters hergestellt ist und bei ihm liegt. Dazu die Eingaben `Verwahrer` und `Herstellung`. Satz `parteienvertreter_information_grenztag`. Die sechs älteren Fassungen des § 89 im RIS nachgelesen: überall derselbe Wortlaut. |
| K2-1 | Neue Funktion `bankschranke`. Bis 1. August 2016 gilt die Schranke nach dem Satzbau nur in den Fällen der lit b; seither `offen`, wo die Lesarten sich trennen (`bankschranke_lesarten`). VwGH 96/15/0267 ist nur noch mit dem wiedergegeben, was er entschieden hat. |
| K2-2 | Befund und Satz `einsicht_weiter_als_stpo` gestrichen, auch in Modultabelle, Bericht und PR-Text. An der StPO ist hier nichts geändert. |
| K2-3 | `beschlagnahmeRechtmaessig` und alles, was darauf aufbaut, antworten vor 2026 `offen`, ebenso für punktuelle Daten und öffentliche Kameras. Grenztag in `finstrg_datenart_beispiele`. |
| K2-4 | 24 Stunden: `offen`, wo es auf den Beginn ankommt (`kopieNachMuendlicherRechtzeitig`, `kopieRechtzeitig`). Abwesenheit: Gegenlesart `zuVersiegelnWeit`. Post: Gegenlesart `sendungLaesstZuNebeneinander`. Je ein Satz zeigt den Unterschied. |
| K2-5 | `beschwerdestelle` nennt vor 2011 den Vorsitzenden des Berufungssenates. `tag` ist als Tag der Entscheidung erklärt; damit stimmt die Funktion auch für die Ende 2013 offenen Rechtsmittel (§ 265 Abs 1s lit a). |
| K2-6 | Antwort zur Steuerberaterin um die Tatgegenstände ergänzt; der Schutz zu Hause ist mit dem Wortlaut des § 89 Abs 4 begründet. |
| K2-7 | `abschrift` prüft nur, was § 92 Satz 2 nennt. Gegenlesart `abschriftMitEinsicht`, Satz `buecherabschrift_lesarten`. |
| K3-1 | `Datenfall.art` und `ohneAnordnungMoeglich`. Schon beschlagnahmte Datenträger: `nein`. Nur Daten in der Cloud: `offen` statt `nein`, weil § 92b Abs 5 Satz 4 von „beschlagnahmten Datenträger und Daten“ spricht und die Erläuterungen die Beschlagnahme von Daten einschließen. |
| K3-2 | Person `unbeschuldigterMitDatentraeger` mit Beschwerde und den Rechten an eigenen Daten. |
| K3-3 | Modelliert: `nachVernichtungsantrag` (§ 92h Abs 5 Satz 2) und `abgesondertAnfechtbar` (§ 92e Abs 6, § 92 Satz 3). Für Nichtbeschuldigte ist das `offen`: Nach den Erläuterungen zu § 92e Abs 6 setzt der Ausschluss einen abschließenden Bescheid voraus, den sie nicht bekommen. Die übrigen Stellen stehen unter „Nicht modelliert“. |
| K3-4 | Eingabe `Fall.verhaeltnismaessig`, VwGH 88/16/0075 im Kopf (im RIS nur als Rechtssatz). |
| K3-5 | Die schriftliche Anordnung trägt ihren Inhalt. Fehlt ein Pflichtinhalt, sind Beschlagnahme und Verwertung `offen`. |
| K3-6 | `Anlass` ersetzt den Wahrheitswert. § 96 Satz 1 trägt nur bei einer Durchsuchung und nur für Beweismittel; eine Personendurchsuchung reicht nicht für verschlossene Briefe. § 89 Abs 3 und 4 Satz 1 schützen nur Beweismittel. Grenztag `anhaengig` 31. Dezember 2025 ergänzt. |
| K3-7 | Eine gemeinsame Seite `site/fehler/finstrg-92a-92b-92d-92g-verweise-datentraeger.md`, ohne Issue. Vorher gab es dort keine Seite zum FinStrG. |
| K4-1 | Spannung zur Gefahr im Verzug: 96/16/0227 verwendet beide Formeln im selben Absatz, 89/13/0161 ist ergänzt. |
| K4-2 | Antwort nennt Gefahr im Verzug und dass auch keine mündliche Anordnung zu bekommen ist. |
| K4-3 | Frist von einem Monat in den drei Antworten zu Hausdurchsuchung, Handy und Auto. Beim Eigentümer, dem der Bescheid nicht zugestellt wurde, sagt die Antwort, dass das Gesetz den Beginn nicht nennt. |
| K4-4 | VwGH 97/14/0111 als Nebenbemerkung gekennzeichnet, 97/14/0153 vorangestellt. Der Wortlaut hat jetzt eine eigene Funktion (`hausdurchsuchungWortlaut`). |
| K4-5 | `Zugriffsgrund.aufbereitung` ergänzt, „nach der Aufbereitung“ gestrichen. Das Feld `verschwiegenerVerdaechtig` erklärt den Fall beim Beschuldigten, die Antwort nennt den Verdacht gegen den Verteidiger. |
