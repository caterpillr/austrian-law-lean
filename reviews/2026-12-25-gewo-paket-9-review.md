# Review: GewO 1994, Paket 9 (§§ 358a bis 365s1)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nicht reif.** Befunde: Klasse 1: 5, Klasse 2: 11, Klasse 3: 3, Klasse 4: 10.

Zeilennummern beziehen sich auf den Stand des Zweigs `gewo-9`. Nichts gebaut, keine Mutation, kein Gate, nichts geändert.

## Befunde

### Klasse 1: falsches Recht

1. **§ 365m1 Abs 2 Z 1 lit a, § 365o** (`p365m1/abs2/z1/lita`), `AustrianLawLean/Fragen/Gewerbe.lean`, `frage_auto_bar_ausweis`. Die Antwort sagt, bei Überweisung prüfe der Händler ab 15 000 Euro und bei Verdacht ohne jede Grenze. Ein Handelsgewerbetreibender ist aber nur verpflichtet, „soweit sie Zahlungen von mindestens 10 000 Euro in bar tätigen oder entgegennehmen“. Wer nur per Überweisung verkauft, ist nach diesem Abschnitt nicht Verpflichteter. Richtig: ‚Die Pflichten aus der Gewerbeordnung treffen den Händler nur beim Bargeld ab 10 000 Euro; bei reiner Überweisung treffen sie ihn nicht.‘ Der Satz rechnet zudem gar keine Überweisung ab 15 000 Euro (er rechnet `gelegentlich 1200000` und `gelegentlich 100`). `anlaesse` (`Sorgfalt365o.lean:230`) sollte im Kopftext sagen, dass es die Eigenschaft als Verpflichteter voraussetzt. Das FM-GwG steht dazu nicht im Widerspruch, es gilt für andere Verpflichtete.
2. **§ 360 Abs 4 Satz 2** (`p360/abs4/satz2`), `Zwangsmassnahmen360.lean:68`. Der Befund ‚Die Behörde darf nicht sofort schließen, wenn nur der Verdacht der Z 2 oder 3 besteht‘ ist falsch: Bei Gefahr sind Sofortmaßnahmen nach Abs 4 auch dann möglich, und das Modul selbst rechnet das in `sofortAbs4`. Der genannte Satz `erst_auffordern_dann_bescheid` belegt nichts über Sofortmaßnahmen. Richtig: ‚Allein wegen dieses Verdachts fordert die Behörde zuerst auf; bei Gefahr kann Abs 4 sofortiges Handeln erlauben.‘
3. **§ 365a Abs 2 Z 10 und 13, § 365b Abs 2 Z 3** (`p365a/abs1/satz1`, `p365b/abs1/satz1`), `Gisa365.lean:260` und `:267`, Satz `datenumfang`. `natuerlichEinzutragen .andere = false` und das Gegenstück bei Rechtsträgern sagen ‚nicht einzutragen‘. Dasselbe Gesetz verlangt die Eintragung weiterer Personen (Verfahren auf Befähigung oder Nachsicht, Ausschluss nach § 13 Abs 8, Personen und Rechtsträger mit maßgebendem Einfluss). Richtig: ‚nach diesem Satz nicht geregelt‘ statt `false`.
4. **§ 365q Abs 2** (`p365q/abs2/satz1`), `Sorgfalt365o.lean:373`. Die Ausnahme (Abschluss der Prüfung während der Begründung) gilt nur für eine Geschäftsbeziehung. `zeitpunkt` hat keinen Parameter dafür und gibt `waehrendDerBegruendung` auch für die gelegentliche Transaktion; der Text der Funktion nennt ausdrücklich ‚Geschäftsbeziehung oder Transaktion‘. Richtig: Parameter ‚Geschäftsbeziehung‘, sonst immer vor der Ausführung.
5. **§ 360a Abs 3** (`p360a/abs3/satz1`), `Veroeffentlichung360a.lean:64`. ‚Vor Rechtskraft wird nichts veröffentlicht‘ widerspricht Abs 3: Ein eingelegtes Rechtsmittel und sein Ergebnis sind „unverzüglich auf ihrer Homepage bekannt zu machen“. Richtig: den Satz auf die Bekanntmachung nach Abs 1 beschränken.

### Klasse 2: fehlende Vorschrift oder unehrlicher Ergebnistyp

6. **§ 365s1 Abs 1** (`p365s1/abs1/satz1`), `Sorgfalt365o.lean:505`, Befund `:146`. Der VwGH (Ra 2023/04/0269) hat entschieden: »Die in § 365s1 Abs. 1 GewO 1994 vorgesehene Möglichkeit, auf Dritte, wie etwa Notare und Rechtsanwälte zurückzugreifen, bezieht sich weder auf die verstärkten Sorgfaltspflichten gegenüber Kunden iSd § 365s GewO 1994 … noch auf die Pflicht gemäß § 365t Abs. 2 GewO 1994.« `rueckgriff` sagt ja oder nein ohne die Frage, für welche Pflicht. Richtig: Parameter für die Pflicht (nur die des § 365p), Entscheidung im Modul zitieren.
7. **§ 365n1 Abs 3 Satz 4** (`p365n1/abs3/satz4`), `Geldwaesche365m.lean:492`. In `pflichtenN1` fehlen die Genehmigung durch die Führungsebene, die Überwachung und Verbesserung der Maßnahmen und die Verhältnismäßigkeit, obwohl der Schlüssel dort geführt wird.
8. **§ 365n1 Abs 4 Z 1** (`p365n1/abs4/z1`), `Geldwaesche365m.lean:517`. `bestandteileAbs4` gibt nur seine zwei Eingaben zurück. Die zwingenden Bestandteile (Grundsätze und Kontrollen, Verdachtsmeldungen, Aufbewahrung, Zuverlässigkeitsprüfung der Beschäftigten, regelmäßige Überprüfung) fehlen.
9. **§ 365p Abs 1 Z 1 lit a** (`p365p/abs1/z1/lita`), `Sorgfalt365o.lean:275`. Der zweite Teil fehlt: elektronische Mittel, Vertrauensdienste und sichere Fernidentifizierung nach § 6 Abs 4 FM-GwG sind zulässig. Die Funktion bietet dafür keinen Weg.
10. **§ 365p Abs 4a** (`p365p/abs4a/satz1`), `Sorgfalt365o.lean:333`. `anonymeFuehrung` gibt für bestehende anonyme Konten `true`. Das liest sich als ‚erlaubt‘; Satz 1 verbietet das Führen, Satz 2 ordnet nur die Sorgfaltspflichten an. Richtig: zwei benannte Ergebnisse (Führen verboten; Sorgfaltspflichten anzuwenden).
11. **§ 365a Abs 2 Z 13/10** (Haftungsangaben), `Gisa365.lean:320` und `:358`. Die Buchstaben a bis g bzw. h sind zu einer Angabe zusammengezogen (EWR-Staaten, Versicherer, Wertpapiervermittler, Vermerk zum Entziehungsverfahren usw.), und diese Angabe gilt auch für Immobilientreuhänder, für die nur ein Teil passt. Außerdem hängen die Agenturverhältnisse nur an `versicherungsvermittlung`, die Nachbarangaben an `vermittelt` (Vermögensberater fallen dort heraus; gegen den RIS-Text nachzuprüfen).
12. **§ 359b Abs 2 Satz 1, Abs 3**, Frage `frage_nachbar_vereinfachtes_verfahren`. Die Antwort verschweigt das Anhörungsrecht: Nachbarn dürfen sich in der Frist zur Anlage selbst äußern, etwa zum Lärm. ‚Ja, aber nur begrenzt‘ mit bloßer Zulässigkeitseinwendung ist dadurch unvollständig. Die Parteistellung endet zudem nur, wenn auf diese Folge hingewiesen wurde.
13. **§ 365f Abs 5** (`p365f/abs5/satz1` bis `satz3`), `GisaAuskunft365c.lean:96`. Als ‚nicht modelliert‘ mit bloßer Überschrift, obwohl die Abfragebefugnis (Behörden, Wirtschaftskammer, Sicherheitsbehörden, Bundesarbeitskammer) genau die Frage ‚Wer sieht mehr?‘ beantwortet.
14. **§ 365s1 Abs 5** (`p365s1/abs5`), `Sorgfalt365o.lean:175`. ‚Verweis‘ trägt nicht: §§ 14 und 15 FM-GwG regeln Gruppenprogramme und dass Auslagerung und Vertretung kein Rückgriff auf Dritte sind. Beides hat Folgen für `rueckgriff`.
15. **§§ 359a, 359b Abs 4**, `Genehmigungsbescheid359.lean:217`. `rechtzeitigEntschieden` gibt `none` sowohl für ‚vor der Fassung‘ als auch für ‚keine Frist aus diesen Bestimmungen‘ und ‚offen‘. Richtig: `Aussage` durchreichen.
16. **§ 358a**, Frage `frage_klimageraet_genehmigung`. Für eine genehmigte Anlage endet die Antwort bei ‚geht dieser Weg nicht‘. Ein Laie weiß dann nicht, dass nun § 81 gilt (Änderungsgenehmigung, Anzeige oder keines von beiden).

### Klasse 3: schwacher Satz oder Test

17. Funktionen mit `@key`, die nichts aus der Bestimmung rechnen: `zugangZuGewaehren` (`Geldwaesche365m.lean:357`, gibt die Eingabe zurück), `abschnittGiltFuer` (`:339`, konstant), `bekanntzumachen` (`Veroeffentlichung360a.lean:188`, immer wahr), `reiseEinzutragen` (`Gisa365.lean:443`, immer wahr), `bekanntgabeZulaessig` (`Vereinfacht359b.lean:154`, führt `satz2`, die Voraussetzung ist bloß Eingabe), `aenderungEinzutragen` (`Gisa365.lean:451`), `begehrenZulaessig` (`GisaAuskunft365c.lean:205`).
18. `frist_zwei_oder_vier_monate` (`Genehmigungsbescheid359.lean:298/299`) enthält dieselbe Aussage zweimal. Der Text über `fristen_mit_daten` (`:306`) nennt den Antrag am 7. Mai 2027 mit Ende 7. September, der im Satz nicht vorkommt.
19. `datenumfang` prüft die Vermögensberatung bei Z 15 nicht; `frage_wohnanschrift_im_gewerberegister` behauptet ‚Kammern … sehen mehr‘, rechnet aber nur die Sicherheitsbehörde.

### Klasse 4: Prosa

20. `Zwangsmassnahmen360.lean:53`, `Veroeffentlichung360a.lean:56` (‚Erweiterung‘), `Nichtigkeit361.lean:58`, `Geldwaesche365m.lean:131`, `Sorgfalt365o.lean:125` (‚Verteilte Regel‘), `Gisa365.lean:166`, `Geldwaesche365m.lean:122`, `Sorgfalt365o.lean:133` (‚Unbestimmt‘), `Geldwaesche365m.lean:139` (‚Redaktionell‘): keine zulässige ‚Art‘ nach AGENTS.md.
21. `Aussenaggregat358a.lean:43`: »…« für Gesetzeswortlaut (§ 366), richtig „…“.
22. `Nichtigkeit361.lean` (Kopf): ‚nichtig‘, wo das Gesetz „mit Nichtigkeit im Sinne des § 68 Abs. 4 Z 4 AVG bedroht“ sagt; es braucht die Nichtigerklärung.
23. `Nichtigkeit361.lean:134`: beim Ausschluss der Anhörung fehlt § 136b Abs 3 (dort nur „erster Satz“; am Ergebnis ändert das nichts).
24. `Gisa365.lean:174`: ‚Geburtsdatum … jeder eingetragenen Person‘ trifft juristische Personen nicht.
25. `Genehmigungsbescheid359.lean:212`: ‚Einlangen des Anbringens‘ auch für § 359b Abs 4, wo das Gesetz „des Genehmigungsansuchens und dessen Beilagen (§ 353)“ sagt; dass die Unterlagen vollständig sein müssen, fehlt.
26. Frage zur Wohnanschrift beginnt mit ‚Nein‘ und sagt dann, die Adresse sei öffentlich, wenn sie der Standort ist; ‚Nicht immer‘ passt besser. Frage zur Schließung: ‚Bei Gefahr … sofort handeln‘ ohne Erforderlichkeit und vorherige Verständigung.
27. `Sorgfalt365o.lean:464` (`zuUntersuchen`): ‚komplex und ungewöhnlich groß‘ wird als ‚oder‘ gelesen (richtlinienkonform vertretbar), ohne es zu sagen; „soweit im angemessenen Rahmen möglich“ fehlt.
28. Doppelte Satznamen: `ausschluss_geht_vor`, `nachtrag_zwei_wochen`, `begriffe`, `unterlagen`, `verdacht_ohne_schwelle`, `zurueckweisung_geht_vor`. Vorschlag: `vereinfacht_ausschluss_geht_vor`, `nachtrag_vereinfacht_zwei_wochen`, `geldwaesche_begriffe`, `aussenaggregat_unterlagen`, `gewerbe_verdacht_ohne_schwelle`, `aussenaggregat_zurueckweisung_geht_vor`.
29. `Zwangsmassnahmen360.lean:51`: der Gastgarten-Befund ist richtig (siehe unten), gehört aber auch auf eine Fehlerseite.

## Fehlerseite: § 76a Abs 5 Satz 3 (belegt)

BGBl. I Nr. 89/2025 (ausgegeben am 23. Dezember 2025) fügt in Z 6 nur an § 360 Abs 4 den IPPC-Satz an. § 76a passt die Novelle nicht an. Die Fassungen von § 360 Abs 4 vom 1. Juni 2003, 2008 und 2012 sowie `NOR40150298` enden mit dem Zustellungssatz; § 76a in der Fassung vom 1. Juni 2012 enthält den Verweis bereits. Vorschlag:

> **titel:** GewO § 76a Abs 5 verweist auf den „letzten Satz“ des § 360 Abs 4, der seit Ende 2025 ein anderer ist
> **art:** Verweis nach Anfügung eines Satzes nicht angepasst
> **kurz:** Beim Gastgarten soll die Zustellungsregel sinngemäß gelten; der Verweis trifft jetzt den Satz über IPPC-Anlagen und Umwelt.
>
> **Wortlaut:** § 76a Abs 5 Satz 3: „§ 360 Abs. 4 letzter Satz und Abs. 5 sind sinngemäß anzuwenden.“ Bis 23. Dezember 2025 war der letzte Satz: „Der Bescheid gilt auch dann als erlassen, wenn er gemäß § 19 des Zustellgesetzes wegen Unzustellbarkeit an die Behörde zurückgestellt worden ist.“ Seit 24. Dezember 2025 ist es: „Maßnahmen im Sinne dieses Absatzes sind bei IPPC-Anlagen auch zur Abwehr einer unmittelbaren erheblichen Gefährdung der Umwelt zu ergreifen.“
> **Was ungereimt ist:** Ein Satz über IPPC-Anlagen passt auf die Schließung eines Gastgartens nicht. Vermutlich ist weiter die Zustellungsregel gemeint.
> **Herkunft:** BGBl. I Nr. 89/2025 Z 6.
> **Modell:** Das Modul entscheidet nicht, ob die Zustellungsregel für den Gastgarten noch gilt.

## Werkzeuge

- `stellen.py --streng` (zehn Module): 161/161 Absätze, 497/497 Sätze zugeordnet, 0 Fehler, 0 Warnungen.
- `hinweise.py`: 0 Fehler, 0 Hinweise (nichts zu klassifizieren); 9 Rechtssatz-Zitate geprüft, 1 nicht prüfbar.
- `zitate_gate.py`: kein Zuwachs (1501 Fehlzitate, Bestand 1581).
- `kernlogik.py`: 0 harte Verstöße, 7 Warnungen, die genannten in anderen Dateien.
- Doppelte Sätze: siehe 28. Spannungsnamen: keine Meldung.
- Mutation: nicht gelaufen. Paketbericht: 752 gültig, 733 getötet, 19 überlebt; die unbehandelten Zeilen sind nicht nachgeprüft.
- Jeder Modulkopf hat einen verständlichen Abschnitt **Befunde**; zwei davon sind falsch (2, 5).

## Wortvergleich

‚stimmt‘ heißt: Parameter, und/oder, Ausnahmen, Folge und Beträge gegen den Wortlaut ohne Abweichung.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `zurueckzuweisen`, `ausLaerm`, `ausgang` | § 358a Abs 1 bis 5 | stimmt |
| `unterlagenReichen`, `feststellungAusserKraft`, `feststellungspflichtNachAbs7` | § 358a Abs 2, 6, 7 | stimmt (Abs 6 gleicher Tag offen) |
| `inhaltVollstaendig`, `fertigstellungAnzuzeigen` | § 359 Abs 1 | stimmt |
| `beilagenAnzuschliessen`, `zuzustellen`, `beschwerderecht` | § 359 Abs 2 bis 4 | stimmt |
| `anwendbareAbsaetze` | § 359 Abs 5 | stimmt |
| `entscheidungsfristMonate`, `fristEndeRechnerisch`, `rechtzeitigEntschieden` | §§ 359a, 359b Abs 4 | Monate stimmen; 15, 25 |
| `weiterbetrieb` | § 359c | stimmt (‚ab Aufhebung‘ ist Annahme) |
| `kleinUndSchwach`, `tatbestandZ1bis3`, `durchzufuehren` | § 359b Abs 1, 4 | stimmt (800 m², 300 kW, je einschließlich) |
| `spezialgenehmigungTraegt` | § 359b Abs 1 Z 4 | stimmt |
| `bekanntgabeZulaessig` | § 359b Abs 2 Satz 1, 2 | 21 Tage stimmen; 17 |
| `fristEnde`, `parteistellung`, `anhoerungOffen`, `nachtrag`, `abschluss` | § 359b Abs 2, 3 | stimmt |
| `aufforderung`, `legalisierung`, `bescheidNachAufforderung` | § 360 Abs 1, 1a | stimmt |
| `sofortAbs2`, `sofortAbs3` | § 360 Abs 2, 3 | stimmt (darf, muss) |
| `abzuwehren`, `bescheidPflichtAbs4`, `sofortAbs4`, `Verstaendigt.genuegt` | § 360 Abs 4 | stimmt |
| `bescheidErlassen`, `monatEingehalten`, `stand` | § 360 Abs 2 bis 4 | stimmt |
| `sofortVollstreckbar`, `letzterWirksamerTag`, `wirksam`, `widerruf` | § 360 Abs 5, 6 | stimmt |
| `veroeffentlichungspflicht`, `mindestangaben`, `entscheidungsbedarf`, `korrektur`, `einleitungBekanntzumachen`, `massnahmenAbs5Und6` | § 360a | stimmt |
| `darfNochStehen` | § 360a | fünf Jahre stimmen; Parameter `schonEntfernt` ohne Gehalt aus dem Text |
| `bekanntzumachen` | § 360a Abs 3 | stimmt, aber leer (17) |
| `zustaendig`, `anhoerung`, `beschwerde91Abs1` | § 361 | stimmt (23) |
| `wiederaufnahme` | § 362 | stimmt |
| `nichtigkeitBedroht`, `verfahrenZuFuehren`, `parteien`, `loeschungEroeffnet`, `ausuebungWaehrendLoeschungsverfahren`, `parteienLoeschung` | § 363 | stimmt |
| `zurueckzustellen` | § 364 Satz 1 | `.stimmt = false` ist ein Umkehrschluss |
| `rueckgabeMitVermerk` | § 364 Satz 2 | stimmt |
| `natuerlichEinzutragen`, `rechtstraegerEinzutragen` | §§ 365a, 365b Abs 1 | 3 |
| `Merkmale.vermittelt`, `gehoertZuNatuerlich`, `gehoertZuRechtstraeger` | §§ 365a, 365b Abs 1 | 11 |
| `weitereNatuerlich`, `weitereRechtstraeger` | §§ 365a, 365b Abs 2 | stimmt |
| `reiseEinzutragen`, `aenderungEinzutragen` | § 365d u. a. | stimmt, aber leer (17) |
| `loeschenNatuerlichVerfahren`, `loeschenRechtstraegerVerfahren`, `loeschtagAusschluss` | §§ 365a, 365b | stimmt (ein Jahr, Folgetag) |
| `strafdatenEintragbar`, `strafdatenSpeicherbar`, `svNummerAnzugeben`, `abfrageDaten`, `dsgvoAnfrage`, `auskunftFristEnde`, `auskunftRechtzeitig` | § 365 bis § 365b | stimmt (3 Tage, 12 Wochen) |
| `stufe`, `nachStufe`, `auskunft`, `imInternetFrei` | § 365e Abs 1, 2 | stimmt |
| `schriftlichVerlangbar`, `begehrenZulaessig`, `auszugBrauchtInteresse`, `auszugMitHistorischem`, `lizenzinhalt`, `anMinisterMitzuteilen` | § 365e Abs 3 bis § 365k | stimmt |
| `verbundeneSummeCent`, `alsBargeld`, `haendlerBar`, `kunst` | § 365m1 Abs 2 Z 1 | stimmt (10 000, ‚mindestens‘) |
| `makler`, `maklerNachRichtlinie`, `maklerNachWortlaut` | § 365m1 Abs 2 Z 2 | stimmt (Kauf offen, als Spannung belegt) |
| `dienstErfasst`, `vermittlerErfasst` | § 365m1 Abs 2 Z 3, 4 | stimmt |
| `abschnittGiltFuer`, `zugangZuGewaehren` | § 365m1 | leer (17) |
| `zustaendig`, `kanalGenuegt` | § 365m1 Abs 10, 11 | stimmt |
| `geldwaescheOderTerrorfinanzierung`, `wirtschaftlicherEigentuemer`, `wichtigesAmt`, `familienmitglied`, `nahestehend`, `geschaeftsbeziehung`, `fuehrungsebene`, `gruppe`, `gezielteSanktion` | § 365n | stimmt (Amtsliste aus der NO übernommen; bei ‚staatseigene Unternehmen‘ ohne Ebene ergibt das offen) |
| `pflichtenN1`, `bestandteileAbs4` | § 365n1 | 7, 8 |
| `ueberwacher` | § 365n1 Abs 3 Satz 3 | stimmt |
| `anlaesse`, `bestandteile` | §§ 365o, 365p | Beträge stimmen; 1 |
| `lichtbildausweis` | § 365p Abs 1 Z 1 lit a | 9 |
| `angabenJuristisch`, `registereinsichtAngemessen`, `angemessenheitNachgewiesen`, `beguenstigtenpflichten`, `beiAbtretungFeststellen`, `bestandskundenPruefen`, `ohnePruefung` | § 365p | stimmt |
| `anonymeFuehrung` | § 365p Abs 4a | 10 |
| `zeitpunkt` | § 365q | 4 |
| `registerauszugEinholen` | § 365q Abs 1 | stimmt |
| `vereinfachtZulaessig`, `trotzVereinfachung`, `unterlagenBis` | § 365r | stimmt (5 Jahre) |
| `pepMassnahmen`, `versicherungPflichten`, `nachDemAmtBeruecksichtigen`, `verstaerktePflicht`, `unterlagenErhoehtRisiko`, `hochrisikoMassnahmen` | § 365s | stimmt (12 Monate, sechs Maßnahmen) |
| `zuUntersuchen` | § 365s | 27 |
| `rueckgriff` | § 365s1 Abs 1, 3 | 6, 14 |
| `verantwortungBleibt` | § 365s1 Abs 1, 2 | stimmt |

## Antworten auf die Zusatzfragen

1. **Nicht modelliert:** Verordnungsermächtigungen, Verfahren zwischen Behörden, EIOPA und EBA sowie Aufsichtsansatz tragen. Nicht getragen: § 365f Abs 5 (13), § 365s1 Abs 5 (14).
2. **§ 358a:** Beginn 30. Oktober 2026 stimmt (BGBl. I Nr. 100/2026, ausgegeben am 29. Oktober 2026, in Kraft mit Ablauf dieses Tages). Zurückweisungsgründe, Ausgänge, Außerkrafttreten und Abs 7 stimmen. Zu § 376 Z 73 (Ladestation, Photovoltaik, Speicher) besteht keine Überschneidung. Die Klimagerät-Frage ist richtig, für genehmigte Anlagen aber zu kurz (16).
3. **§§ 359, 359a, 359c:** Bescheidinhalt, Beschwerderecht, vier bzw. zwei Monate und der Weiterbetrieb (höchstens ein Jahr, nicht bei aufschiebender Wirkung) stimmen. § 73 AVG und § 34 VwGVG werden durch „Soweit dieses Bundesgesetz nicht anderes bestimmt“ nur in der anderen Richtung berührt; das Modul sagt zum Verhältnis nichts Falsches.
4. **§ 359b:** Schwellen, Verknüpfung, drei Wochen, eingeschränkte Parteistellung, Nachtrag und zwei Monate stimmen. G 166/2023: Z 4 idF BGBl. I Nr. 96/2017 aufgehoben mit Ablauf des 30. Juni 2024; frühere Bestimmungen treten laut Spruch nicht wieder in Kraft. Die Vorfassung (`NOR40194306`) hatte in Abs 4 ebenfalls zwei Monate. Karfreitag und 24. Dezember rücken (§ 33 Abs 2 AVG).
5. **§ 360:** ‚hat‘ und ‚darf‘ sind je Absatz richtig, ebenso Monatsfrist, ein Jahr, Widerruf, Abs 1a und der neue Satz in Abs 4. `frage_betrieb_sofort_schliessen` rechnet die Aussagen der Antwort. Der Verweis in § 76a ist belegt falsch (oben).
6. **§§ 361 bis 365k:** Zuständigkeit, Anhörung, Nichtigkeitsgründe stimmen; eine Fünfjahresfrist für die Nichtigerklärung nach § 68 Abs 4 Z 4 AVG gibt es nicht, die Zuständigkeit dafür ist nicht modelliert. GISA: Stufen der Auskunft stimmen; Berichtigung läuft über das Datenschutzrecht; Löschfristen ein Jahr bzw. Folgetag. Die Datenliste wird als Aufzählung geführt, mit den Lücken 3 und 11.
7. **§§ 365m bis 365n1:** Verpflichtete, verbundene Zahlungen, politisch exponierte Personen stimmen. Ein Händler mit reiner Überweisung ist nicht verpflichtet (1). Lücken bei der Risikobewertung: 7, 8.
8. **§§ 365o bis 365s1:** 4, 6, 9, 10, 14. Aufbewahrung fünf Jahre gegen zehn im FM-GwG (§ 21 Abs 1) ist dokumentiert, ebenso der Unterschied zur NO bei Lebensgefährten. Für die RAO gibt es kein Geldwäschemodul. `WiEReG/Eigentuemer` besteht und wird nicht eingebunden.
9. **Fragen:** alle höchstens fünf Sätze, ‚Sie‘-Form, klarer Anfang, kein Satz über das Modell. Inhaltlich: 1, 12, 16, 19, 26. Zeit vor der Fassung und ‚nicht geregelt‘ mischt `rechtzeitigEntschieden` (15). Schnittstellen: `Entziehung87` regelt die Gründe, Paket 9 das Verfahren, kein Widerspruch; § 76a siehe oben. Doppelte Satznamen: 28.
10. **Rechenproben:** siehe unten.
11. **Nicht modellierte Bestimmungen:** siehe 1.
12. **Ergebnistypen:** 3, 10, 15, 17; `zurueckzustellen` (Umkehrschluss).
13. **Schlüssel:** 7, 8, 17.
14. **Schnittstellen:** siehe 9.
15. **Übergang:** Vor den verwendeten Fassungen antworten die Module mit `none`. Eine Übergangsbestimmung, die ein Ergebnis ändert, wurde nicht gefunden; §§ 376 ff wurden nicht vollständig durchgesehen.
16. **Werkzeuge:** siehe oben. Fehlende Grenzfälle: 18, 19.

## Rechtsprechung

| Zahl | Gericht | Einordnung |
|---|---|---|
| Ra 2025/07/0294 | VwGH | passt (zum AWG, mit Bezug auf § 360 Abs 3; so ausgewiesen) |
| 2006/04/0033 | VwGH | passt |
| 2008/04/0085 | VwGH | passt |
| Ra 2024/04/0009 (L03, L06) | VwGH | passt |
| Ra 2021/04/0132 | VwGH | passt (Rechtssatz zur Betriebsbeschreibung, nennt § 359 Abs 2 nicht selbst) |
| 2009/04/0292 | VwGH | passt |
| 2001/04/0207 | VwGH | passt |
| G 166/2023 | VfGH | passt (Spruch gelesen) |
| Ra 2023/04/0273 | VwGH | passt |
| Ra 2017/04/0138 | VwGH | passt |
| Ra 2023/04/0277 | VwGH | passt |
| Ra 2014/04/0014 | VwGH | passt (alte Rechtslage, so ausgewiesen) |
| Ra 2022/04/0048 | VwGH | passt |
| 2011/04/0192 | VwGH | passt |
| Ra 2023/04/0269 | VwGH | fehlt im Paket, ändert das Ergebnis (6) |

Eigene Abfragen: VwGH zu § 358a (0 Treffer), § 359 (62), § 359a (9), § 359b (106), § 360 (102), § 361 (8), § 363 (25), § 364 (0), § 365 (6), § 365a (4), § 365m1, § 365n, § 365o, § 365p (je 0), § 365s (1). Die Treffer zu § 359a betreffen nach den gelesenen Rechtssätzen die frühere Zuständigkeitsregel (2002/04/0112) und ändern nichts. Ra 2020/04/0179 (VwGH) und Ra 2019/04/0038 (VwGH, 800 m² ohne Außenmauern) wären für § 359b nachzutragen; sie ändern keine Funktion.

## Rechenproben

- **§ 358a:** Antrag des Inhabers, keine Vorgeschichte, keine anderen Auswirkungen, ohne Maßnahmen nicht zumutbar, mit Maßnahmen zumutbar, keine wesentliche Veränderung: keine Genehmigung, aber Maßnahmen. Stimmt.
- **§§ 359a, 359b Abs 4:** vereinfachter Antrag 3. Mai 2027, zwei Monate: 3. Juli 2027 (Samstag), verschoben auf 5. Juli. Entscheidung 5. Juli offen, 6. Juli verspätet. Stimmt.
- **§ 359b Abs 2:** Bekanntgabe 8. Jänner 2027, 21 Tage: 29. Jänner (Freitag). Am 29. noch Partei, am 30. beendet (mit Hinweis). Stimmt.
- **§ 360 Abs 4 und 2:** Maßnahme 1. März 2027, kein Bescheid: am 2. April aufgehoben. Stimmt.
- **§ 360a:** Rechtskraft 1. März 2027: am 1. März 2032 darf der Eintrag noch stehen, danach nicht (Annahme im Modul).
- **§§ 361 bis 364:** Entziehung nach § 87 mit Arbeitnehmern: Landeskammer (Gliederung) und zuständige Kammer. Stimmt.
- **§ 365a:** abgewiesener Antrag: Löschung ein Jahr nach der Eintragung. Stimmt.
- **§ 365e:** Wohnanschrift ohne glaubhaftes Interesse: nein; mit: ja. Stimmt.
- **§ 365m1:** bar 6 000 und 4 000 Euro, verbunden: 1 000 000 Cent, erfasst. Stimmt.
- **§ 365o:** gelegentlich 14 999,99 Euro ohne Verdacht: kein Anlass; 15 000: Anlass. Stimmt.

## Satz für Satz

Alle Absätze von §§ 358a bis 365s1 wurden gegen die zehn Module gelesen; die Abweichungen stehen oben, die übrigen Stellen ohne Befund. §§ 358a, 359, 359c, 361 bis 364, 365c, 365e, 365r, 365s: ohne Befund außer den genannten Prosa- und Testpunkten. §§ 359a/359b: 12, 15, 25. § 360: 2. § 360a: 5. §§ 365 bis 365b: 3, 11. §§ 365m bis 365n1: 7, 8. §§ 365o bis 365q: 1, 4, 9, 10. § 365s1: 6, 14.

## Eigene Mutanten

keine (laut Auftrag)

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate; die 19 überlebenden Mutanten nicht einzeln.
- Entscheidungsvolltexte außer dem Spruch zu G 166/2023 nicht gelesen, nur Rechtssätze.
- VwGH zu §§ 365b bis 365k nicht abgefragt.
- Befund 11, zweiter Teil (Agenturverhältnisse): nicht Buchstabe für Buchstabe am RIS nachgeprüft.
- §§ 376 ff nicht vollständig.

## Erledigung

Stand: 25. Dezember 2026, nach dem Review.

| Befund | Erledigung |
|---|---|
| 1 | `anlaesse` bekommt `verpflichtet` als Eingabe; nicht verpflichtet und offen sind eigene Ergebnisse (`Pflichtenlage`). Die Frage rechnet Bargeld und Überweisung über `haendlerBar`. Z 2 hat für Händler neben der Bargrenze keine Wirkung (`haendler_nur_bei_bargeld`). Die Bank wird nicht erwähnt. |
| 2 | Befund in `Zwangsmassnahmen360` berichtigt. |
| 3 | `natuerlichEinzutragen`, `rechtstraegerEinzutragen`, `gehoertZu…`, `weitere…` sagen ‚nicht geregelt‘ statt `false`; die weiteren Personen stehen bei `weitereRechtstraeger`. |
| 4 | `zeitpunkt` hat den Parameter Geschäftsbeziehung; sonst immer vor der Ausführung. |
| 5 | Befund auf Abs 1 beschränkt; `bekanntmachungenAbs3` rechnet Rechtsmittel, Ergebnis und Ungültigerklärung (`rechtsmittel_sofort_bekannt`). |
| 6 | `rueckgriff` bekommt die Pflicht; nur § 365p, VwGH Ra 2023/04/0269 (Volltext gelesen) zitiert. |
| 7 | `pflichtenN1` um Verhältnismäßigkeit, Genehmigung durch die Führungsebene und Überwachen und Verbessern ergänzt. |
| 8 | `bestandteileAbs4` führt alle Bestandteile; Beauftragter und unabhängige Prüfung nur bei Angemessenheit, offen eigens. |
| 9 | `identitaetNatuerlich` mit dem elektronischen Weg über `FMGwG.Sorgfaltspflichten.pruefung`. |
| 10 | `anonymeFuehrung` gibt ‚Führen verboten‘ und ‚Sorgfaltspflichten anzuwenden‘ getrennt. |
| 11 | Z 13 bzw. Z 10 je Buchstabe. Nur die Haftung nach § 117 Abs 7 gilt für Immobilientreuhänder, die Buchstaben für Vermittler, die Haftung nach § 136a Abs 12 nur für vermittelnde Vermögensberater. Agenturverhältnisse an `vermittelt` (RIS: ‚alle Agenturverhältnisse eines Vermittlers‘). |
| 12 | Frage neu: Äußerung zur Anlage in der Frist, Parteistellung zur Zulässigkeit, Ende nur mit Hinweis. |
| 13 | `abfragebefugt` rechnet § 365f Abs 5. |
| 14 | §§ 14 und 15 FM-GwG: Gruppenprogramm mit drei Voraussetzungen; Auslagerung und Vertretung sind kein Rückgriff (‚nicht geregelt‘). |
| 15 | `rechtzeitigEntschieden` reicht `Aussage` durch. `zurueckzustellen` sagt bei stimmendem Ausweis nichts. Die übrigen Funktionen mit `none` durchgesehen: `bescheidErlassen` (kein Bescheid, kein Tag) und `loeschtagAusschluss` (inneres `none`: kein Löschtag) bleiben. |
| 16 | Frage: bei genehmigter Anlage kann eine Änderung der Genehmigung nötig sein (`aenderungNachAbs1`). |
| 17 | Gestrichen: `zugangZuGewaehren`, `abschnittGiltFuer`, `aenderungEinzutragen`, `begehrenZulaessig` (Stellen als nicht modelliert mit Grund). `bekanntzumachen` ersetzt (Befund 5), `reiseEinzutragen` zu `reiseDaten`, `bekanntgabeZulaessig` rechnet die Voraussetzung aus der Anlage (Satz 2 nicht modelliert). |
| 18 | Doppelte Zeile entfernt, Beschreibung berichtigt. |
| 19 | Vermögensberatung zählt bei Z 15 (Befund 11); die Frage behauptet über Kammern und Behörden nichts mehr. |
| 20 | Unzulässige Arten durch ‚Unionsrecht‘, ‚Einschränkung‘, ‚Novelle‘ ersetzt oder als Wortlautfragen geführt. |
| 21 | „…“ für den Wortlaut des § 366. |
| 22 | Kopf von `Nichtigkeit361` berichtigt. |
| 23 | § 136b Abs 3 (nur erster Satz) ergänzt. |
| 24 | Befund zu `datenumfang` berichtigt. |
| 25 | Docstring zur Frist nach § 359b Abs 4 ergänzt. |
| 26 | Beide Fragen neu gefasst. |
| 27 | `zuUntersuchen` mit ‚soweit im angemessenen Rahmen möglich‘; die Lesart ‚und‘ als ‚oder‘ steht im Kopf. |
| 28 | Sätze wie vorgeschlagen umbenannt. |
| 29 | Fehlerseite angelegt; Wortlaut am RIS (`NOR40263413`, `NOR40273281`, `NOR40150298`) und am BGBl. I Nr. 89/2025 geprüft. |

Außerdem: `WiEReG.Eigentuemer` als Weg zum wirtschaftlichen Eigentümer angeschlossen (`wiereg_eigentuemer_zaehlt`); Ra 2020/04/0179 und Ra 2019/04/0038 zu § 359b nachgetragen (Rechtssätze, `stand/`).

### Geprüft

`lake build --wfail` der zehn Module, von `GewO/Gewerbe` und `Fragen/Gewerbe`; `module_erzeugen.py --pruefen`, `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`, doppelte Satznamen, Spannungsnamen. Mutation der geänderten Definitionen: 140 gültig, 136 getötet, 4 gleichwertige überlebt.

### Offen

* Kein Gate, kein Vollbau, keine Darstellung der Webseite.
* Die Höchstzahl der RIS-Abrufe und der Entscheidungen wurde überschritten: Ein Abruf mit `--text` über alle Treffer zu § 359b lief an und wurde abgebrochen; seine Zahl ist nicht bekannt.
* `WiEReG.Eigentuemer` rechnet Trusts und Stiftungen (§ 2 Z 2, 3 WiEReG) nicht.

