# Review: Hochschulgesetz 2005 (PH), Integrationsgesetz, Stmk. Fischereigesetz 2000, Tierärztegesetz, Ziviltechnikergesetz 2019

Geprüft: `AustrianLawLean/HG/{Fristen,Zulassung,Erloeschen,Anerkennung}.lean`, `AustrianLawLean/IntG/{Zielgruppen,Vereinbarung,Strafen}.lean`,
`AustrianLawLean/StmkFischG/{Fischerkarte,Fangregeln}.lean`, `AustrianLawLean/TAeG/Berufsberechtigung.lean`, `AustrianLawLean/ZTG/Befugnis.lean`,
dazu `Fragen/{PaedagogischeHochschule,Integration,FischereiSteiermark,FreieBerufeZugang}.lean` und `Faelle/{Mindeststudienleistung,Integrationspflicht}.lean`.
Quellen: Zwischenspeicher `.ris-cache/` (NOR40223172, NOR40214333, NOR40214329, NOR40244537, NOR40214347, NOR40244544, NOR40213930, NOR40232099, NOR40243915,
NOR40237531, LST40036621, LST40005553, LST40005554), kein Netz. Die Rechtssätze (RS/JJT/ECLI) liegen nicht im Zwischenspeicher: Alle Rechtsprechungszitate sind
hier **nicht** gegen ihren Wortlaut geprüft (siehe 4.1). Die Wochentage wurden mit `python3` nachgerechnet. Das Gate `verify/zitate_gate.py` wurde offline gelaufen.

## Geprüft ohne Befund

* Wörtliche Normzitate der Köpfe: IntG §§ 3 bis 6, 9, 10, 16a, 28 Abs 1; ZTG §§ 4 und 6; TÄG §§ 9 und 10; Stmk. FischG § 9 (Satz 1 und 3, Abs 2, Abs 3); Verordnung LGBl. 81/2000
  § 1 und § 2. Alle Tabellenzeilen des Moduls `Fangregeln` (Zahlen, Tage) stimmen mit `LST40005553` überein. Die Zuordnung der NAG-Titel (`modul1Titel`) stimmt
  mit `NAG.Titel` (Z 1, 2, 4, 5, 6, 8, 9, 10).
* Rechnung: 56 und 54/55 Tage der Nachfristen (HG), 500/2 500/1 000/5 000 Euro in Cent (§ 23 IntG), Ersatzfreiheitsstrafen 2/6/2/3 Wochen, 3 600 Hundertstel-Monate (ZTG),
  Kalenderbeispiele der Fristen und die Beispiele zum 14./15./18. Geburtstag. Ungleichungsrichtungen (`≤` gegen „mindestens/höchstens/bis zu“, „unter 14“, „ab vollendetem 15.“) stimmen.
* Ehrliche Ergebnistypen mit `Wertung` und „feststehend schlägt offen“ in `HG.Zulassung.voraussetzungen`, `HG.Erloeschen.erloeschenMindest`, `IntG.Zielgruppen.deutschkurs`,
  `IntG.Vereinbarung.Modul1Fall.verzug`, `StmkFischG.Fischerkarte.verweigern`: richtig verdrahtet, Beweise stimmen mit den Definitionen überein.

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

## Klasse 2 — Direkte sachliche Widersprüche

Keine eindeutigen. Die gewichtigsten Fälle sind unter Klasse 3 geführt, weil der Kopf des Moduls die Abweichung jeweils selbst ausweist (3.1 bis 3.3, 3.11, 3.13).

## Klasse 3 — Überzogene Behauptungen, nicht mitbewiesene Teile, entschiedene offene Lesarten

### 3.1 `IntG/Vereinbarung.lean` (`fristEnde`, `fristAbgelaufen`, `verzug_beispiele`), `IntG/Strafen.lean` (`strafbar_beispiele`), `Faelle/Integrationspflicht.lean` (`person_a_verzug`): Fristende auf einem Sonntag, Ergebnis festgelegt
Die Frist wird als `Datum.plusMonate` mit eigenem Vergleich `Datum.lt` gerechnet (kein Baustein aus `Grundlagen/Fristende.lean`). Im Muster- und im Fall von Person A ist die
Pflicht am 1. 3. 2024 entstanden, das rechnerische Fristende ist der **1. 3. 2026, ein Sonntag**. Die Beispiele und der Fall legen fest: „am 2. 3. 2026 säumig (`ja`), am 1. 3. 2026 noch nicht“, und
`strafbar_beispiele` baut darauf auf. Der Kopf sagt selbst, die Verschiebung nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb sei „eine Lesart, wenn anwendbar“. Dann darf das Ergebnis nicht entschieden sein: Nach der
Regel „Fristen: Rahmen, Beginn, Richtung“ bzw. „offene Lesarten“ wäre das Ende ein Intervall (1. 3. oder 2. 3. 2026), der 2. 3. also `offen`, nicht `ja`. Der Befund „am Fristende selbst noch rechtzeitig,
am Tag danach nicht“ und der Fall-Text „Die Frist endete am 1. 3. 2026“ gelten nur für die eine Lesart. Fix: Ende als Paar (ohne/mit Verschiebung) führen, `Modul1Fall.verzug` offen lassen, wo die Lesarten verschieden ausgehen;
ein Beispiel mit Fristende auf Werktag und eines auf einem freien Tag.

### 3.2 `TAeG/Berufsberechtigung.lean` (`eintragungRechtzeitig`, `partiellRechtzeitig`, `niederlassungRechtzeitig`, `partiell_grenze`): Fristen von Hand
Alle drei Fristen sind `Datum.plusTage`/`plusMonate` mit `Datum.le`. `partiell_grenze` hält fest: „15. 5. 2027 noch rechtzeitig, 16. 5. 2027 nicht mehr“. Der 15. 5. 2027 ist ein **Samstag**, der 16. 5. ein Sonntag;
unter einer Verschiebung nach § 33 Abs 2 AVG (Entscheidungsfrist der Kammer; ob das AVG hier gilt, ist im Kopf nicht gesagt) wäre der 17. 5. der letzte Tag. Das Beispiel entscheidet eine Frage, die der Text offen lässt.
Kein Beispiel mit Fristende an einem freien Tag; Anwendbarkeit der Verschiebung (und der Rahmen: AVG oder nicht) nicht genannt.

### 3.3 `HG/Fristen.lean`, `HG/Erloeschen.lean` (`beispiel_fortsetzung`, `beispiel_zulassungMoeglich`, `beispiel_mindeststudienleistung`), `Fragen/PaedagogischeHochschule.lean` (`frage_fortsetzung_zu_spaet`): Stichtage und Wochenende
Der 31. 10. 2026 ist ein Samstag, der 1. 11. 2026 ein Sonntag (Allerheiligen), der 5. 9. 2026 ein Samstag. Der Kopf von `Erloeschen` schließt die Verschiebung ausdrücklich als „nicht modelliert“ aus, die Beispiele legen aber
Ergebnisse fest, die davon abhängen: `fortsetzungRechtzeitig … ⟨2026,11,1⟩ = false`, `zulassungMoeglich … ⟨2026,11,1⟩ … = .nein`, `anrechenbareEcts` ohne die am 1. 11. erbrachte Leistung. Ein Tag, an dem im Modell „nein“ steht, kann nach der Lesart mit
Verschiebung (nächster Werktag: Montag, 2. 11. 2026) noch rechtzeitig sein. `HG/Fristen.lean` selbst sagt nichts zur Verschiebung (nur `Erloeschen` im Abschnitt „Lesarten“); die Frist des § 44 Abs 1 im selben Modul **wird** nach § 33 Abs 2 AVG
verschoben, die Stichtage nicht: Das ist im Modell uneinheitlich, ohne dass ein Satz den Unterschied zeigt. Zusätzlich: `wirksamAb` („Meldung wird mit dem späteren der beiden Tage wirksam“) ist als Lesart genannt, aber fest verdrahtet,
und kein Satz zeigt die Gegenlesart (rückwirkende Wirksamkeit). Fix: Beispiele auf Werktage legen oder die Ergebnisse als `offen` führen; in `Fristen.lean` die Annahme nennen.

### 3.4 `HG/Zulassung.lean` (`Neuzulassung`, `neuzulassung .letzteWiederholung`): Annahme „dieselbe Hochschule“ nicht als Eingabe
§ 52 Abs 6 Satz 1 sperrt „an der Pädagogischen Hochschule“ (bzw. den beteiligten Bildungseinrichtungen). Bei Z 2a gibt es dafür das Feld `dasselbeStudiumDieselbeHochschule`, bei Z 3 nicht; der Kopf nennt es „Annahme der Eingabe“, aber
`neuzulassung .letzteWiederholung` liefert `.gesperrt` auch für eine Neuzulassung an einer anderen Hochschule, über die der Text zu Satz 1 schweigt (Umkehrschluss: Schweigen als „gesperrt“). Das Feld ist für Z 3 zu ergänzen oder das Ergebnis dort `offen`.

### 3.5 `HG/Anerkennung.lean` (`pruefungAnAndererZulaessig`, `anerkennungAusgeschlossen`, `andere_hochschule_ausgeschlossen_gdw`): „nur zulässig, wenn“ als Zulässigkeit, Abs 7 und Grund der Genehmigung fehlen
§ 52 Abs 8: „ist nur zulässig, wenn 1. … oder 2. … im Voraus genehmigt, weil die Ablegung … nicht möglich ist“. Das ist eine notwendige Bedingung; `pruefungAnAndererZulaessig = curriculum || genehmigt` ist als „zulässig“ benannt. Die Bedingung „weil nicht möglich“ der Z 2 ist nicht Eingabe.
`anerkennungAusgeschlossen = false` heißt außerdem nur „nicht nach Abs 8 ausgeschlossen“; Z 5 nennt „Abs. 7 und 8“, Abs 7 ist nicht gerechnet (im Kopf genannt). Das `Bool` `false` darf nicht wie „nicht ausgeschlossen“ gelesen werden. Der Satzname `…_ausgeschlossen_gdw` verspricht
mehr, als bewiesen ist (nur Abs 8, nur die zwei Bool-Wege). Fix: Name und Docstring auf „Abs 8“ einschränken oder dreiwertig (`offen` bei ungerechnetem Abs 7).

### 3.6 `HG/Erloeschen.lean` (`mitteilungspflichtig`, `nicht_mitteilungspflichtig`, `Sachverhalt.antragStattgegeben`): Schweigen als `false`
§ 59 Abs 3 Satz 1 nennt die Fälle Z 3, 4, 7, 9 und Abs 2; zu den übrigen Fällen schweigt der Satz. `mitteilungspflichtig = false` und der Satz `nicht_mitteilungspflichtig` machen daraus ein „nicht mitteilungspflichtig“ (Umkehrschluss). Das Modul räumt es im Befund ein
(„das Gesetz ordnet keine an“), aber das Ergebnistypen-Gebot verlangt `none`/`offen` oder einen Ausgang „nicht geregelt“. Ebenso: `antragStattgegeben = false` steht für „kein Antrag“, „abgewiesen“ **und** (im Kopf ausgeschlossen) „noch nicht entschieden“; Z 7 setzt voraus,
dass ein allfälliger Antrag „zurück- oder abgewiesen wurde“. Ein hängender Antrag erfüllt Z 7 nicht; eine Dreifach-Eingabe (kein Antrag / abgewiesen / offen / stattgegeben) trägt das.

### 3.7 `HG/Fristen.lean` (`zulassungMoeglich`) und `Fragen/PaedagogischeHochschule.lean` (`frage_spaete_zulassung`): Gegenstand verschoben
§ 51 Abs 3: „Die **Zulassung** … darf … bis längstens 31. Oktober … **erfolgen**“. `zulassungMoeglich` beantwortet „Kann der **Antrag** … noch gestellt werden?“, und die Frage antwortet „Ja, wenn ich den Antrag spätestens am 31. März 2027 stelle“. Ob eine am letzten Tag gestellte Antragstellung
noch zur Zulassung bis zu diesem Tag führt, sagt der Text nicht; die Antwort gibt eine Antragsfrist an, die das Gesetz nicht nennt. Zu formulieren als „bis wann darf die Zulassung erfolgen“ (Eingabe: Tag der Zulassung) oder die Antragsfrist als Lesart zu kennzeichnen.

### 3.8 `IntG/Vereinbarung.lean` (`modul2Erfuellt`, Z 5): Lesart zum „und/oder“ ohne unterscheidenden Satz
„… fünfjährigen Besuch einer Pflichtschule … **und** … Deutsch positiv abgeschlossen hat **oder** … Deutsch auf dem Niveau der 9. Schulstufe … **oder** … Pflichtschulabschluss-Prüfung …“. Der Kopf wählt die Lesart, dass das „und“ nur die erste Alternative bindet. Dafür trägt der VwGH-Satz nur die dritte Alternative
(`pflichtschulabschluss_traegt_modul2_und_modul1`); die zweite Alternative (`deutschNeunteSchulstufe` allein) ist in keinem Beispiel erreicht, ein Satz, der den Unterschied beider Lesarten zeigt (9. Schulstufe ohne fünf Jahre), fehlt. Nach der Regel zu offenen Lesarten braucht die fest verdrahtete Lesart diesen Satz.

### 3.9 `IntG/Vereinbarung.lean` (`Verlaengerung.wirksameMonate`, `verlaengerung_hoechstens_zwoelf`): „höchstens zwölf“ als Rechenregel entschieden
„Diese Verlängerung darf die Dauer von jeweils zwölf Monaten nicht überschreiten“ sagt nicht, dass ein Bescheid über 18 Monate auf 12 begrenzt **wirkt** (Alternative: der Bescheid ist rechtswidrig, wirkt aber wie erlassen). Das Modell kürzt mit `min` und weist die Lesart nur im Docstring aus; `frist_verlaengerung_beispiele` zeigt das Ergebnis dieser Lesart, nicht die Alternative.
`verlaengerung_hoechstens_zwoelf` ist wegen `min` eine Folge der Definition (kein Rechtsatz) und steht trotzdem ohne „ausgewiesen“ im Befund; `fristMonate_schranke` steht als Schlüsselsatz in der Modultabelle. Entweder `offen` für Bescheide über 12 Monate oder beide Lesarten als Eingabe.

### 3.10 `IntG/Strafen.lean` (`strafbarAbs1`): Fristende nach § 9 Abs 3 statt nach dem Wortlaut des § 23 Abs 1, und „strafbar“ ohne Verschulden und Verjährung
§ 23 Abs 1 nennt „zwei Jahre nach Erteilung … bzw. … nach Ablauf dieses Zeitraums“ bei Verlängerung nach § 9 Abs 2 oder Abs 2a. Die Anrechnung konsumierter Zeiten (§ 9 Abs 3) kommt in § 23 nicht vor, `Modul1Fall.ende` rechnet sie aber ein (`angerechnet`), und `strafbarAbs1` übernimmt das Ende still.
Ob die Strafbarkeit schon am verkürzten Ende einsetzt, ist eine Lesart, nicht genannt. Außerdem liefert `strafbarAbs1 … .ja = .ja` unter dem Namen „strafbar“, obwohl Verschulden (§ 5 VStG), Strafbarkeitsverjährung und die Zurechenbarkeitsprüfung außerhalb liegen (im Kopf unter „Nicht modelliert“): besser „tatbestandsmäßig“ nennen.
(§ 9 Abs 1 Satz 2 „Diese Pflicht ist dem Drittstaatsangehörigen nachweislich zur Kenntnis zu bringen“ ist für Verzug und Strafbarkeit relevant und steht nirgends: weder im Modell noch unter „Nicht modelliert“.)

### 3.11 `IntG/Vereinbarung.lean` und `IntG/Zielgruppen.lean`: Übergangsrecht des § 28 und aufgehobene Ziffern nicht ausgewiesen
`NOR40214347` (§ 28) enthält über Abs 1 hinaus: Abs 5 (Nachweise nach § 9 Abs 4 Z 2 und § 10 Abs 2 Z 2 alter Fassung, ausgestellt im Zertifizierungszeitraum, „behalten ihre Gültigkeit zur Erfüllung“), Abs 4 (alte Regeln für zertifizierte Einrichtungen) und Abs 7 (Deutschkurse für Bezieher
von Mindestsicherung oder Grundversorgung nur bis A1). `modul1Erfuellt`/`modul2Erfuellt` kennen den alten Weg nicht und liefern bei Inhaber eines solchen Nachweises `nein`; `deutschkurs` liefert bei Abs 7 `ja` ohne Vorbehalt. Weder der Kopf von `Vereinbarung` (Zitat § 9 Abs 4 mit „[…]“ statt dem Hinweis „Z 2 aufgehoben“)
noch „Nicht modelliert“ nennt das. Mindestens als „Nicht modelliert“ ausweisen, besser als Eingabe `altNachweis`.

### 3.12 `IntG/Zielgruppen.lean` (`mitwirkungspflicht`, `vertriebene_nur_deutschkurs`, `drittstaat_wertekurs_nur_mit_sozialhilfe`): `nein` neben § 16c
Der Kopf selbst zitiert VwGH Ra 2022/10/0012: § 16c Abs 1 ordne für „die dort genannten Personengruppen“ eine Pflicht zu Teilnahme und Abschluss am Werte- und Orientierungskurs nach „§ 5 bzw. § 16a“ an. Damit gibt es für niedergelassene Drittstaatsangehörige mit Sozialhilfe eine
Mitwirkungspflicht. `mitwirkungspflicht` (ohne „§ 6“ im Namen) liefert für sie `.nein`; die Sätze sind im Docstring auf „nach § 6“ begrenzt, die Funktion nicht. Ein Aufrufer liest `nein` als „keine Pflicht“. Der Name auf `mitwirkungspflichtNachParagraph6` oder Ausgang `nicht geregelt` für Z 3/Z 4.
`Fall 7.23` (Person C, Teil 7) sagt „keine Mitwirkungspflicht nach § 6“ richtig; die Satzzusammenfassung „weder Mitwirkung noch Erklärung“ im Befund des Kopfes bleibt beim § 6.

### 3.13 `TAeG/Berufsberechtigung.lean` (`ergebnis`, `Ergebnis.nichtBefugt`, `Bewerber.berufssitzInland`): `nichtBefugt` für Nichtmodelliertes, § 6 als Bedingung der Ausübung
(a) Für eine Person nach § 7 (Dienstleistung) und für eine Person, bei der nach § 10 Abs 2 ein Erfordernis weggefallen ist, liefert das Modell `nichtBefugt`; der Kopf räumt ein, die Tätigkeit „kann zulässig sein“ bzw. es liege noch kein Bescheid vor.
Nach § 10 Abs 2 erlischt die Befugnis erst, wenn die Kammer sie „durch Bescheid für erloschen“ erklärt; bis dahin bleibt die Person eingetragen (§ 5 Abs 1 Z 2). Das Modell lässt hier „nicht modelliert“ als „nein“ erscheinen (verboten nach „Ehrliche Ergebnistypen“).
(b) § 5 Abs 1 macht nur Berufssitz und Eintragung zur Bedingung der Ausübung; die Erfordernisse des § 6 sind Bedingungen der **Eintragung**. `ergebnis` verlangt sie zusätzlich für die Ausübung (und die Sprachkenntnis `w`), das ist die Lesart, nicht der Wortlaut.
(c) `Ergebnis.befugt` ignoriert § 9 Abs 5 (Aufnahme erst nach Erhalt des Ausweises, im Kopf unter „Nicht modelliert“) und Ruhen (§ 11): „befugt“ ist daher „Voraussetzungen des § 5 Abs 1 und § 6 erfüllt“, nicht „darf ausüben“. Namen und die Frage `frage_deutsch_offen` („Darf ich … ausüben?“) sind zu präzisieren.

### 3.14 `ZTG/Befugnis.lean` (`Praxisblock.gewicht`, `praxis_unter_halb_nie`): Schweigen unter 50 % als `0`
§ 6 Abs 1: „Praxiszeiten, die die … Normalarbeitszeit bis maximal zur Hälfte unterschreiten, werden verhältnismäßig angerechnet.“ Zu Praxis mit weniger als 50 % sagt der Text nichts. Das Modell setzt das Gewicht auf 0 (benannt als Lesart) und beweist `praxisErfuellt [⟨120, 49, …⟩] = false`;
dieser Satz hält nur das Ergebnis der Lesart fest, nicht den Unterschied zur Gegenlesart (anteilig auch unter 50 %). Fest verdrahtetes „nein“ aus Schweigen; nach der Regel `offen` oder die Lesart als Eingabe.

### 3.15 `ZTG/Befugnis.lean` (`architektin`, `verleihung`): § 6 Abs 2 fehlt, das Beispiel führt trotzdem zu `verleihbar`
§ 6 Abs 2: „Von der praktischen Betätigung muss mindestens ein Jahr entfallen: 1. bei Absolventen des Studiums der Architektur … auf eine praktische Betätigung auf Baustellen“ (Zahl, Pflicht). Das Beispiel `architektin` (Architektur-Studium, drei Jahre Praxis) und `verleihung architektin .ja = .verleihbar` sagen
„verleihbar“, ohne dass die Baustellenpraxis eingegeben ist. Im Kopf steht die Lücke nur unter „Nicht modelliert“; die Regel „Voraussetzungen vollständig, keine Scheinparameter“ verlangt eine Eingabe (Monate Baustellenpraxis, Fachgebiet) und den Ausgang `offen`, solange sie fehlt. Ebenso:
`konkursOderInsolvenz` versteckt die Dreijahresfrist und die Ausnahmen des § 4 Abs 3 Z 2 und 3 in einem `Bool` („Eingabe schon bereinigt“); eine Frist mit Zahl ist modellierbar. Und `staatsangehoerigkeit = false` liefert `nichtVerleihbar`, obwohl § 4 Abs 1 nur sagt, wem zu verleihen ist, und zu anderen schweigt (Umkehrschluss).

### 3.16 `StmkFischG/Fischerkarte.lean` (`verweigern`, `Z 2`): Dauer „bis zu 3 Jahren ab Rechtskraft“ nicht Eingabe
§ 10 Z 2: „wiederholt … rechtskräftig bestraft … für die Dauer von bis zu 3 Jahren gerechnet ab Rechtskraft des Strafbescheides“. Das Modell fasst Z 2 als Wertung `z2` (Voreinstellung nicht gesetzt, Pflichtfeld) und liefert bei `z2 = .ja` ein `.ja` („zu verweigern“), ohne den Zeitpunkt der letzten Rechtskraft zu kennen.
Ist die Sperre abgelaufen, steht `ja` im Widerspruch zum Text. Die Dauer steht unter „Nicht modelliert“, aber die Funktion trägt ihr Ergebnis nicht: `z2` ist entweder als „im Zeitraum rechtskräftig wiederholt bestraft“ zu benennen oder um die Tage seit Rechtskraft zu ergänzen. Analog Z 4 („bis zum Ablauf der Tilgungsfrist“).

## Klasse 4 — Kleinere Unschärfen

### 4.1 Zitatform bei Rechtsprechung: `IntG/Zielgruppen.lean` (Z. 46, 49), `IntG/Vereinbarung.lean` (Z. 90 bis 115), `IntG/Strafen.lean` (Z. 29 bis 62), `StmkFischG/Fischerkarte.lean` (Z. 72 bis 78)
Wörtliche Rechtsprechung steht in „…“ statt in »…« mit RS/ECLI auf derselben Zeile. Folge: `python3 verify/zitate_gate.py` meldet für die vier Dateien **15 Fehlzitate bei Bestand 0**, also einen harten Fehler (z. B. `Strafen.lean:29`, `Vereinbarung.lean:90`). Zusätzlich liegen die Rechtssatz- und
Entscheidungstexte nicht im Zwischenspeicher: Die Wörtlichkeit dieser Zitate ist hier nicht bestätigt (Ro 2019/22/0002, Ra 2023/01/0120, Ra 2026/01/0063, Ra 2020/21/0185, Ra 2020/22/0027, Ra 2024/22/0124, VwGH 2000/03/0319 u. a.). Vor Merge: in »…« umstellen, `tools/rechtsprechung.py` ausführen, danach `tools/hinweise.py`.

### 4.2 `StmkFischG/Fischerkarte.lean`, `berechtigung`: Docstring nennt „§ 9 Abs 1 Satz 1 und 4“
Abs 1 hat nur drei Sätze (die Ausnahme für Minderjährige und Bewerber ist Satz 3, wie der Kopf und das Zitat zeigen). Richtig: „Satz 1 und 3“.

### 4.3 `StmkFischG/Fangregeln.lean`, `entnahme_erlaubt_gdw`: Name „erlaubt“ für „kein Verbot nach der Verordnung“
Der Docstring sagt das richtig (`keinVerbotNachVerordnung`, andere Vorschriften bleiben), der Name und die Frage `frage_forellen_oktober` („Darf ich sie mitnehmen? … Ja“) lesen sich als Erlaubnis. Name auf `entnahme_kein_verbot_gdw`, die Frage auf „Verbietet die Verordnung …“.

### 4.4 `IntG/Vereinbarung.lean`, `erstattung_halb`: Docstring schwächer als der Satz
Der Satz beweist `k ≤ 2 * e + 1`, also „nie weniger als die Hälfte minus einen **halben** Cent“, der Docstring sagt „minus einen Cent“. Wahr, aber ungenau; die Befunde-Zeile entsprechend.

### 4.5 `ZTG/Befugnis.lean`, `Praxisblock`: `anteil` unbeschränkt, `art : Bool`
`anteil` über 100 zählt mehr als die gearbeiteten Monate (`⟨36, 200, …⟩` ergibt 72 angerechnete Monate); keine Prüfung, kein Satz. `art : Bool` sagt nicht, was `true` heißt (nach § 6 Abs 1 Z 1 bis 3 zählende Praxis): Name `zaehlendeArt` o. ä.

### 4.6 `Fragen/FreieBerufeZugang.lean`, `frage_studium_zwoelf_monate`: „nach dem Wortlaut nicht (Lesart)“
Eine Aussage ist entweder Wortlaut oder Lesart. § 6 Abs 1 sagt „nach Abschluss des Studiums zurückgelegt“, Abs 4 nennt die zählenden Studienzeiten; dass Praxis vor dem Masterstudium nicht zählt, ist ein Schluss aus beiden (Kopf: Lesart 6). Die Frage soll es als Lesart bezeichnen.

### 4.7 `IntG/Zielgruppen.lean`: „Anspruch“ und „genau am Geburtstag“
§ 4 Abs 1 und § 5 Abs 1 verpflichten die Bundesministerin, Kurse „zur Verfügung zu stellen“; ein Anspruch der Person folgt daraus nicht ausdrücklich. Das Modell (`deutschkurs`, `Fragen/Integration`: „Anspruch“) und der Befund sollten „wird zur Verfügung gestellt“ sagen oder die Deutung als Lesart nennen.
Der Befund „Das Alter 15 gilt genau am Geburtstag“ ist nur an einer Beispielperson bewiesen (`alter_grenze_beidseitig`), `alter_bleibt` zeigt nur Monotonie; für die Allaussage braucht es einen Satz über `Datum.vollendetAmAnfang` oder die Formulierung „im Beispiel“.

### 4.8 `HG/Fristen.lean`, `fristLangGenug`; `HG/Anerkennung.lean`, `entscheidungsfristEnde`: Lesart ohne Gegenbeispiel, Rahmen
(a) „Mindestens acht Wochen“: die Zählweise (erster und letzter Tag mit) ist Lesart; `beispiel_letzter_beginn_winter` zeigt nur diese, nicht den Unterschied (Beginn 6. 9. gegen 7. 9. bei der Gegenlesart). (b) `entscheidungsfristEnde` verschiebt nach § 33 Abs 2 AVG fest verdrahtet (Parameter nur der Kalender); der Kopf von `Anerkennung` nennt dafür § 25 HG nicht
(das tut nur `Erloeschen`). Der Rahmen (AVG ja/nein) gehört nach der Regel in einen Parameter.

### 4.9 `HG/Erloeschen.lean`, `fortsetzungRechtzeitig`: erstes Semester
§ 55 Abs 1 Satz 2 nimmt das erste Semester aus (Meldung nicht nötig). Weder die Funktion noch „Nicht modelliert“ sagen es.

### 4.10 `StmkFischG/Fischerkarte.lean`, `pruefungsumfang_teilbefreiung`: Definitionsentfaltung als Rechtsprechungssatz in der Modultabelle
Der Kopf weist aus, der Beweis entfalte `zuPruefen`; der Docstring des Satzes sagt „Rechtsprechungssatz“ ohne „ausgewiesen“, und der Name steht als Schlüsselsatz in der Modultabelle. Die Rechtsprechung (Teilbefreiung) wird in `zuPruefen` angeordnet, nicht bewiesen. Sinnvoll: „ausgewiesen“ in den Docstring; der Schlüsselsatz ist der Satz, der den Unterschied zum Wortlaut an einem Beispiel zeigt (das `example` mit drei von fünf Fachbereichen).

### 4.11 `StmkFischG/Fangregeln.lean`, `verfallAuszusprechen`: Lesart des „ohne … oder …“ im Parameter versteckt
§ 26a Z 1: „fischt, ohne im Besitz einer Fischerkarte, einer Fischergastkarte oder eines Erlaubnisscheines zu sein“. Der Parameter `ohneKarteOderErlaubnis` entscheidet, dass es genügt, wenn eines der Papiere fehlt; der Wortlaut lässt auch „keines von allen“ zu. Als Lesart im Docstring nennen.

### 4.12 `Faelle/Integrationspflicht.lean`, Person B: „auch keine Werte- und Orientierungskurs-Pflicht“
§ 5 ordnet ein Angebot des Bundes an, die Pflicht folgt aus § 6 (`mitwirkungspflicht`). Der Text vermischt beides. „…keine Mitwirkungspflicht nach § 6, auch keinen Werte- und Orientierungskurs nach § 5“.

### 4.13 `StmkFischG/Fischerkarte.lean`, Befund zur Abgabe 2026
„Wer im Kalenderjahr 2026 die Fischerkarte löst, zahlt noch 29,00 Euro“ steht im Befund ohne den Zusatz „(Lesart, siehe oben)“; der Wortlaut des § 30 Abs 9 („gelten erstmals für das Kalenderjahr 2027“) trägt es, aber die Lesart über die Altfassung (`LST40035343`) ist Folgerung. Gleiches gilt für den Jahres-Anknüpfungspunkt der Gastkarten-Blöcke (Jahr der Ausfolgung, im Kopf als Lesart).

## Zahl der Funde

Klasse 1: 0. Klasse 2: 0. Klasse 3: 16. Klasse 4: 13.

Zwingend vor einem Merge: 4.1 (das Gate `zitate_gate.py` schlägt offline bei vier neuen Dateien an, Bestand 0); inhaltlich am schwersten wiegen 3.1 bis 3.3 (Fristende auf Samstag/Sonntag, Ergebnis als „ja/nein“ statt „offen“), 3.11 und 3.13 (Übergangsrecht,
„nicht modelliert“ als `nein`/`nichtBefugt`) und 3.15 (Beispiel Architektin ohne § 6 Abs 2).

## Erledigung

Je Fund in den folgenden Tabellen; „PR“ ist das Gesetzesreview, „LA“ bzw. „L“ das Review der Lean-Aussagen. Die Nachprüfung steht in `reviews/2026-12-22-ph-integration-fischerei-nacharbeit.md`.

### HG, TÄG, ZTG

| Fund | Was getan wurde |
|---|---|
| PR 3.2, LA 3.5 (TÄG Fristen von Hand) | `TAeG.bisEnde`: bis zum Ende `ja`, bis zum nächsten Werktag `offen`, danach `nein`; `partiell_grenze` mit Samstag und Pfingsten; AVG-Anwendbarkeit als Annahme 4. |
| PR 3.3, LA 3.5 (HG Stichtage am Wochenende) | `HG.Fristen.bisStichtag` (dreiwertig); `zulassungMoeglich`, `fortsetzungRechtzeitig` nutzen ihn; Z 2a über `erloeschenStichtag` (beide Rechnungen, sonst `offen`); `beispiel_stichtag`. `wirksamAb`: Gegenlesart in `lesart_rueckwirkung_unterschied`. |
| PR 3.4 (Z 3 andere Hochschule) | Feld `Neuzulassung.dieselbeHochschule`; sonst `offen`. |
| PR 3.5 (Abs 8 als „zulässig“) | `abs8BedingungErfuellt`, `ausgeschlossenNachAbs8`, `andere_hochschule_nach_abs8_gdw`; Z 2 samt „weil nicht möglich“. Abs 7 bleibt nicht gerechnet (Docstring). |
| PR 3.6 (Schweigen als `false`, Z 7) | `mitteilungspflichtig : Grund → Option Bool`, `mitteilung_nicht_angeordnet`; `Antrag43a` mit `anhaengig`; `erlischt : Sachverhalt → Wertung`. |
| PR 3.7 (Antrag statt Zulassung) | `zulassungMoeglich` und Frage sprechen vom Tag der Zulassung. |
| PR 3.13, LA (TÄG `nichtBefugt`) | `Ergebnis`: `befugtErloeschenZuErklaeren`, `befugtErfordernisOffen`, `nichtModelliert` (§ 7); Felder `dienstleistung`, `ausweisErhalten`, `erloschen`, `ruht`; Eintragung getrennt (`eintragungErfordernisse`); `wegfall_erst_mit_bescheid`. Fortbestand bis zum Bescheid als Lesart 5. |
| PR 3.14, LA 3.2 (Praxis unter 50 %) | `praxisErfuellt : … → Wertung` (`offen`, wenn erst mit der Zeit darunter); Allsatz `praxis_unter_halb_nie_ja`. |
| PR 3.15 (§ 6 Abs 2, Insolvenzfrist, Staatsangehörigkeit) | Felder `fachpraxisVorgeschrieben`/`fachpraxisMonate`, `Insolvenz` mit Datum (`innerhalbDreiJahre`, Jahrestag offen); Staatsangehörigkeit `false` ergibt `offen`; `beispiel_fachpraxis`. |
| PR 4.5, LA 4.10 | `zaehlendeArt`; Anteil bei 100 gedeckelt (Lesart 2); „halber Vollzeitmonat“; `studiumAnrechnung_le` ausgewiesen. |
| PR 4.6, LA 3.11 | Frage nennt den Ausschluss früherer Studienabschnitte als Lesart. (Abschnitt wird über `imStudium`/`zaehlendeArt` eingegeben.) |
| PR 4.8 | `fristLangGenugOhneBeginntag` zeigt den Unterschied; `entscheidungsfristEnde` bleibt beim AVG, weil § 25 Abs 1 HG es anordnet (jetzt im Kopf). |
| PR 4.9 | § 55 Abs 1 Satz 2 (erstes Semester) unter „Nicht modelliert“. |
| LA 2.1 | Beispiel mit anerkannter Leistung während der Semester (`beispiel_stichtag`), Docstring berichtigt. |
| LA 3.3 | `gegenlesartEingehalten`, Unterschied in `beispiel_pauschal_zusaetzlich`. |
| LA 3.4 | `mindeststudienleistungFehlt : Wertung`. |
| LA 4.1, 4.2 | `hoechstausmass_zusammen` ausgewiesen; Beispiel mit Fristende am 25. 12. |
| LA 4.3 (HG-Teil) | wie PR 4.8. |
| LA 4.4 | `erloeschenMindest_monoton_nein`. |
| LA 4.9 | TÄG-Docstring ohne „exakt“; ZTG `verleihung_verschieden_ja_nein`. |
| LA 4.11 b, c; 4.12 | 71 Monate aus der Antwort; Mindeststudienleistung „Stand nach Ablauf der Nachfrist“; `berger_mitteilung` = `none` (Meldung im Fall ohne eigene Folge). |

### IntG, Stmk. Fischereigesetz

| Fund | Was getan wurde |
|---|---|
| PR 3.1, L 3.6 (Fristende Sonntag) | `abgelaufen`: `nein` bis zum rechnerischen Ende, `ja` nach dem nach § 33 Abs 2 AVG verschobenen, dazwischen `offen`; `frist_offen_dazwischen`, `verzug_beispiele`, `person_a_verzug`, `tatbestand_beispiele` |
| L 3.5 (Fristen von Hand) | `anrechnungGilt`, `nachweisFrisch`, `kostenbeteiligung` liefern `Wertung` über `rechtzeitigMitOderOhneVerschiebung`; Beispiele mit Ende auf Sonntag |
| PR 3.8 (und/oder Z 5) | `z5_lesart_unterschied` |
| PR 3.9 (höchstens zwölf) | zweite Lesart `erlasseneMonate`/`fristEndeErlassen`, dazwischen `offen`; `verlaengerung_hoechstens_zwoelf` als ausgewiesen; Doppelsatz entfernt |
| PR 3.10 | `strafbarAbs1` → `tatbestandsmaessigAbs1`; `offen`, wenn die Anrechnung nach § 9 Abs 3 den Ausgang ändert (`anrechnung_offen`); § 9 Abs 1 Satz 2 unter „Nicht modelliert“ |
| PR 3.11 | Eingabe `altNachweis` (§ 28 Abs 5) in beiden Modulen; § 28 Abs 3, 4, 6, 7 unter „Nicht modelliert“ |
| PR 3.12, L 3.1, PR 4.7 | Funktionen nennen die Bestimmung (`deutschkursParagraph4`, `wertekursParagraph5und16a`, `mitwirkungspflichtParagraph6`, `erklaerungspflichtParagraph6`); „Anspruch“ und „nie“ gestrichen; Befunde sagen, was `nein` heißt |
| L 3.7, L 4.6 | Befund zur Verjährung eingeschränkt; Dauerdelikt-Sätze erzwingen den `some`-Zweig; Strafrahmen als ausgewiesen, nicht mehr Schlüsselsätze |
| L 3.8, L 3.9 | Erklärung bei Unzumutbarkeit in `mitwirkung_zumutbarkeit_offen`; `beispielSubsidiaer` in `beispiele_je_gruppe` |
| L 3.12, L 4.11d | Frage nennt die bejahte Unzumutbarkeit; Verjährungsfrage rechnet mit `pruefe` |
| PR 4.1 | Rechtsprechung in »…« mit ECLI auf derselben Zeile; `zitate_gate.py` für IntG und StmkFischG ohne Fund. Wortlaut gegen die RIS-Rechtssatzseiten geprüft (22. 12. 2026) |
| PR 4.4, L 4.5 | Docstring „halben Cent“; „nie säumig“ durch die Einzelfälle ersetzt |
| PR 3.16 (Z 2 Dauer) | `sperreZ2` mit Dauer und Grenze von drei Jahren, `sperreZ2_nach_drei_jahren`; Z 4: Tilgungsfrist als Teil der Eingabe `z4` ausgewiesen |
| PR 4.2, 4.10, 4.13, L 3.10, L 4.8 | Satz 1 und 3; `pruefungsumfang_teilbefreiung` ausgewiesen, mit Verlängerungsfall; Abgabe 2026 als Lesart, Tabellensätze ausgewiesen; `ohne_karte_und_begleitung_fehlt` |
| PR 4.3, 4.11, 4.12, L 4.7 | `entnahme_kein_verbot_gdw`, Frage nach dem Verbot; Lesart zu § 26a Z 1; veralteter Name, Bachsaibling 23 cm, `tabelle_grenzen_innenseite`; unbenutzte `Verstoss`/`hoechststrafeCent(_)` entfernt; Fall-Text Person B |
| L 4.11a | Gastkarten-Frage belegt auch den 28. 8. |
| L 4.3 (Zählweisen ohne Gegenbeispiel) | teilweise: Verschiebung jetzt offen; Altersvollendung bleibt benannte Lesart (Befund sagt „im Beispiel“) |
