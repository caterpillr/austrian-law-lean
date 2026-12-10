import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.BVG.Verfassungsgesetz

/-!
# Stufenbau der Rechtsordnung und Derogationsregeln

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Dokumentnummern: Art 15 B-VG `NOR40277961`,
Art 18 B-VG `NOR40139660`, Art 44 B-VG `NOR40045767`, Art 50 B-VG `NOR40139667`, Art 89 B-VG `NOR40152506`,
Art 99 B-VG `NOR12002773`, Art 12 B-VG `NOR40211944`, Art 16 B-VG `NOR40152500`, Art 139 B-VG `NOR40152547`, Art 140 B-VG `NOR40152548`, Art 10 B-VG `NOR40211941`,
Beitritts-BVG Art I `NOR12014878`, § 9 ABGB `NOR12017699`.

## Was modelliert ist

Zehn **Stufen** (Normtypen, `Stufe`): Unionsprimärrecht, Unionssekundärrecht, Baugesetze (Grundprinzipien der
Bundesverfassung), sonstiges Bundesverfassungsrecht, Landesverfassungsrecht, einfache Bundesgesetze, einfache
Landesgesetze, Bundesverordnungen, Landesverordnungen, Einzelakte (Bescheide und Urteile). Eine Relation
`hoeherB` (strikte Halbordnung, nicht total) aus den unmittelbaren Rangbeziehungen `direkt`, die je einen Beleg
im Wortlaut haben (siehe unten). Das **Unionsrecht** steht nicht in dieser Ordnung, sondern in einer eigenen
Relation `anwendungsvorrang`. Die drei **Derogationsregeln** lex superior, lex posterior, lex specialis
(`Regel`, `siegt`) als Relationen auf Normen mit Stufe und Erlassdatum (Spezialität ist ein Parameter), ihr
**Konflikt** und die Vorrangfrage zwischen den Regeln als Parameter `Metaregel`. Das **Fehlerkalkül**: eine
rangwidrige Norm bleibt bis zur Aufhebung durch den VfGH anwendbar (`anwendbarOhneUnionsrecht`).

Begriffe: Der **Stufenbau nach der rechtlichen Bedingtheit** fragt, auf welcher Norm eine Norm beruht, und
der **Stufenbau nach der derogatorischen Kraft** fragt, welche Norm welche aufheben kann. Beide Begriffe
stammen von Merkl und Kelsen; sie sind hier nur die Wörter, nicht der Beleg. Die Rangordnung unten folgt
der derogatorischen Kraft, soweit der Wortlaut (RS0008916, Art 44) sie stützt, und der Bedingtheit
(Art 18, Art 139, Art 140), soweit er sie stützt.

## Belege für die unmittelbaren Rangbeziehungen (`direkt`)

* **Baugesetze über sonstigem Bundesverfassungsrecht.** Art 44 Abs 3 B-VG: „Jede Gesamtänderung der
  Bundesverfassung, eine Teiländerung aber nur, wenn dies von einem Drittel der Mitglieder des Nationalrates oder
  des Bundesrates verlangt wird, ist nach Beendigung des Verfahrens gemäß Art. 42, jedoch vor der Beurkundung
  durch den Bundespräsidenten, einer Abstimmung des gesamten Bundesvolkes zu unterziehen.“ Der Wortlaut nennt
  nur die „Gesamtänderung“, nicht Baugesetze oder Grundprinzipien (siehe Spannungen). Art 44 Abs 1 B-VG:
  „Verfassungsgesetze oder in einfachen Gesetzen enthaltene Verfassungsbestimmungen können vom Nationalrat nur in
  Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen
  Stimmen beschlossen werden; sie sind als solche („Verfassungsgesetz“, „Verfassungsbestimmung“) ausdrücklich zu
  bezeichnen.“ Die Quorumsregel selbst steht in `BVG.Verfassungsgesetz` und wird hier nur importiert. VfGH
  G 75/92 (22. 6. 1992), Rechtssatz (RIS, `JFR_10079378_92G00075_01`): „Als Argumentationsbasis zur Begründung
  eines Individualantrages in Betracht zu ziehen wäre daher allein Art44 Abs3 B-VG. […] Notwendige […]
  primäre Voraussetzung eines (Individual-)Antrages auf Aufhebung von Verfassungsgesetzen des Bundes, deren
  verfassungsmäßiges Zustandekommen nach den Regeln des Art44 Abs3 B-VG bestritten wird, ist jedenfalls schon in
  formaler Hinsicht die schlüssige Behauptung einer „Gesamtänderung“ der Bundesverfassung.“ Dieser Rechtssatz betrifft die
  Zulässigkeit eines Individualantrags (Zustandekommen nach Art 44 Abs 3) und nennt weder Baugesetze noch einen Rang. Besser
  stützt VfGH G 72/88 (29. 9. 1988), Rechtssatz (RIS, `JFR_10119071_88G00072_01`): „einer Verfassungsbestimmung [ist] im
  Zweifel kein Inhalt beizumessen [...], der sie in Widerspruch zu den leitenden Grundsätzen des Bundesverfassungsrechts
  (Art44 Abs3 B-VG) stellen würde“, und bloß partielle Maßnahmen könnten „gehäuft vorgenommen“ im Effekt zu einer
  Gesamtänderung führen; das ist die baugesetzkonforme Auslegung, auch sie keine ausdrückliche Aussage über einen Rang. Das
  Modell liest beides so: Ein Bundesverfassungsgesetz wird am Maßstab der Gesamtänderung geprüft, also steht die
  Gesamtänderung (Baugesetze) im Modell darüber. Das ist eine Lesart, kein Satz des Wortlauts.
* **Sonstiges Bundesverfassungsrecht über Landesverfassung.** Art 99 Abs 1 B-VG: „Die durch
  Landesverfassungsgesetz zu erlassende Landesverfassung kann, insoweit dadurch die Bundesverfassung nicht
  berührt wird, durch Landesverfassungsgesetz abgeändert werden.“
* **Verfassungsrecht über Gesetzen.** Art 140 Abs 1 B-VG: „Der Verfassungsgerichtshof erkennt über
  Verfassungswidrigkeit 1. von Gesetzen […] 2. von Bundesgesetzen auch auf Antrag […] 3. von Landesgesetzen auch
  auf Antrag der Bundesregierung […]“. Im Modell ist Bundesverfassungsrecht der Maßstab für Bundes- und
  Landesgesetze, das Landesverfassungsrecht zusätzlich für Landesgesetze (Annahme: der Wortlaut sagt nur
  „Verfassungswidrigkeit“, nicht welche Verfassung).
* **Gesetz über Verordnung.** Art 18 Abs 2 B-VG: „Jede Verwaltungsbehörde kann auf Grund der Gesetze innerhalb
  ihres Wirkungsbereiches Verordnungen erlassen.“ Art 139 Abs 1 B-VG: „Der Verfassungsgerichtshof erkennt über
  Gesetzwidrigkeit von Verordnungen […]“. Bundes- und Landesverordnung hängen im Modell am Bundes- bzw.
  Landesgesetz (ob eine Landesverordnung auch auf Grund eines Bundesgesetzes ergehen kann, ist nicht modelliert).
* **Verordnung über Einzelakt.** Art 18 Abs 1 B-VG: „Die gesamte staatliche Verwaltung darf nur auf Grund der
  Gesetze ausgeübt werden.“ (Das trägt zunächst Gesetz über Einzelakt; die Stufe Verordnung über Einzelakt folgt aus
  Art 18 Abs 2 zusammen mit Art 139 Abs 6 und Art 89 Abs 2, nicht aus Abs 1 allein.) Art 139 Abs 1 Z 4 B-VG nennt die „Anwendung einer gesetzwidrigen Verordnung“ im
  Verfahren vor einem ordentlichen Gericht, Art 89 Abs 2 B-VG das Gericht, das „gegen die Anwendung einer
  Verordnung aus dem Grund der Gesetzwidrigkeit […] eines Gesetzes aus dem Grund der Verfassungswidrigkeit“ Bedenken
  hat. Bescheide und Urteile sind im Modell eine Stufe (`einzelakt`).
* **Bundes- und Landesgesetze stehen nebeneinander.** Art 15 Abs 1 B-VG: „Soweit eine Angelegenheit nicht
  ausdrücklich durch die Bundesverfassung der Gesetzgebung oder auch der Vollziehung des Bundes übertragen ist,
  verbleibt sie im selbständigen Wirkungsbereich der Länder.“ Art 10 Abs 1 B-VG (Einleitung): „Bundessache ist die
  Gesetzgebung und die Vollziehung in folgenden Angelegenheiten:“. Im Modell hat jede Angelegenheit damit genau einen
  zuständigen Gesetzgeber (`BVG.Kompetenz.zustaendig`, importiert; das ist eine Vereinfachung: bei Grundsatzgesetzgebung
  nach Art 12 B-VG sind Bund (Grundsätze) und Land (Ausführung) beide zuständig, ebenso bei Art 11 Abs 2), und es gibt
  im Modell keine Rangbeziehung zwischen Bundes- und Landesgesetz. Das Grundmodell (`derogationsbefugt`, `bund_land_keine_derogation`) gilt **nur außerhalb von Art 12, Art 15 Abs 6, Art 16 Abs 4 und
  Art 11 Abs 2 und 5 B-VG**. Issue #112 gelöst, soweit der Wortlaut reicht: Art 15 Abs 6 und Art 16 Abs 4 sind modelliert
  (`Devolution`, `zustaendigkeitGehtAufBundUeber`, `devolutionsgesetzGilt`, `bundLandDerogation`, `devolution_endet_mit_landesgesetz`), das
  Grundsatzgesetz als Maßstab als `massstab`; Art 11 Abs 2 und 5 bleiben nicht modelliert. Die Ausnahmen im
  Wortlaut: Art 15 Abs 6 B-VG „Wird diese Frist von einem Land nicht eingehalten, so geht die Zuständigkeit zur Erlassung des
  Ausführungsgesetzes für dieses Land auf den Bund über. Sobald das Land das Ausführungsgesetz erlassen hat, tritt das
  Ausführungsgesetz des Bundes außer Kraft“ (gelesen im RIS, `NOR40277961`, Fassung 9. 12. 2026) und „Sobald der Bund Grundsätze aufgestellt hat, sind die landesgesetzlichen Bestimmungen
  binnen der bundesgesetzlich zu bestimmenden Frist dem Grundsatzgesetz anzupassen“ (Devolution und Anpassungspflicht:
  ein Landesgesetz derogiert ein Bundesgesetz, das Grundsatzgesetz ist Maßstab des Ausführungsgesetzes); Art 16 Abs 4
  B-VG (vom Bund getroffene Maßnahme „tritt außer Kraft, sobald das Land die erforderlichen Maßnahmen getroffen hat“);
  Art 11 Abs 2 B-VG (Bundesgesetz über das Verwaltungsverfahren; abweichende Regelungen in Landesgesetzen nur, wenn sie
  „zur Regelung des Gegenstandes erforderlich sind“) und Art 11 Abs 5 B-VG (Emissionsgrenzwerte dürfen in Landesvorschriften
  „nicht überschritten werden“). In diesen Fällen gibt es sehr wohl einen Vorrang oder eine Derogation zwischen Bundes-
  und Landesgesetz; modelliert sind davon Art 15 Abs 6 und Art 16 Abs 4 (Art 16 Abs 4 Satz 1 und 2 `NOR40152500`: „so geht die Zuständigkeit
  zu solchen Maßnahmen, insbesondere zur Erlassung der notwendigen Gesetze, auf den Bund über“; die Maßnahme „tritt außer Kraft, sobald
  das Land die erforderlichen Maßnahmen getroffen hat“). Art 12 Abs 1 und 2 B-VG (`NOR40211944`): „Bundessache ist die Gesetzgebung
  über die Grundsätze, Landessache die Erlassung von Ausführungsgesetzen und die Vollziehung“; „Grundsatzgesetze und Grundsatzbestimmungen
  in Bundesgesetzen sind als solche ausdrücklich zu bezeichnen.“ Die Frist steht in Art 15 Abs 6, nicht in Art 12. Art 11 Abs 2 und 5 sind nicht modelliert. Art 140 Abs 3 B-VG kennt als Aufhebungsgrund ein Gesetz, das „von einem nach der
  Kompetenzverteilung nicht berufenen Gesetzgebungsorgan erlassen“ wurde.
* **Unionsrechtliche Stufen.** Art 263 AEUV (EUR-Lex, konsolidierte Fassung, CELEX `12016E263`): Klagen „wegen
  Unzuständigkeit, Verletzung wesentlicher Formvorschriften, Verletzung der Verträge oder einer bei ihrer
  Durchführung anzuwendenden Rechtsnorm oder wegen Ermessensmissbrauchs“ gegen Handlungen der Organe. Im Modell
  steht das Primärrecht über dem Sekundärrecht (Maßstab „Verletzung der Verträge“).
* **Österreichs Beitritt.** Art I Beitritts-BVG (BGBl. Nr. 744/1994): „Mit der Zustimmung des Bundesvolkes zu
  diesem Bundesverfassungsgesetz werden die bundesverfassungsgesetzlich zuständigen Organe ermächtigt, den
  Staatsvertrag über den Beitritt Österreichs zur Europäischen Union entsprechend dem am 12. April 1994 von der
  Beitrittskonferenz festgelegten Verhandlungsergebnis abzuschließen.“ Art 50 Abs 1 Z 2 B-VG: Staatsverträge,
  „durch die die vertraglichen Grundlagen der Europäischen Union geändert werden“, bedürfen der Genehmigung des
  Nationalrates. Beide Texte sagen nichts über einen Vorrang (siehe Spannungen).

## Rechtsprechung

* **Rangordnung und Derogation.** OGH 5 Ob 736/82 (1. 3. 1983), RS0008916 (`JJR_19830301_OGH0002_0050OB00736_8200000_001`):
  „Aus dem Umstand, daß die Rechtordnung verschiedener Formen des Rechts, wie Verfassungsgesetze, Gesetze,
  Verordnungen kennt, ergibt sich ein Stufenbau der Rechtserzeugung (Rang der Rechtsquellen), der zur Folge hat,
  daß Normen höherer Stufe wohl solcher niedrigerer Rechtsform aufheben können, nicht aber von diesen aufgehoben
  werden können.“ Das stützt `derogationsbefugt`.
* **Lex posterior.** § 9 ABGB: „Gesetze behalten so lange ihre Kraft, bis sie von dem Gesetzgeber abgeändert oder
  ausdrücklich aufgehoben werden.“ OGH RS0082334 (1 Ob 8/95): „§ 9 ABGB enthält in der Sache den Grundsatz „lex
  posterior derogat legi priori“, der positivrechtliche Geltung besitzt.“ RS0082338: „Die Frage, ob ein späteres
  Gesetz dem früheren widerspricht, ist mit den Mitteln der Auslegung festzustellen.“ RS0128452 (2 Ob 92/11k):
  „Sie treten durch ausdrückliche Aufhebung (formelle Derogation) oder inhaltliche Änderung (materielle Derogation)
  außer Kraft.“
* **Lex specialis und lex posterior zugleich.** RS0008785 (4 Ob 301/73): „Das zeitlich spätere Spezialgesetz geht
  den grundsätzlichen Regeln des ABGB vor.“ RS0008900 (1 Ob 36/79 u. a.): „Im Zweifel hebt das spätere Gesetz alle,
  auch die spezielleren Gesetze eines bestimmten Rechtsgebietes dann auf, wenn es selbst eine sogenannte
  Kodifikation ist, also eine beabsichtigte vollständige und abschließende Regelung eines ganzen Rechtsgebietes;
  in diesem Fall schließt nur eine allgemeine Klausel, wie zum Beispiel „unberührt bleiben ...“ diese Wirkung
  aus.“ RS0108891 (1 Ob 61/97w u. a., Gesellschaftsvertrag): „[…] durch eine spätere lex generalis umfassend und
  daher auch abschließend neu geordnet, ist eine dieser Änderung inhaltlich widersprechende lex specialis im
  Zweifel nicht mehr weiter anwendbar“. Ein ausdrücklicher Satz „lex specialis derogat legi generali“ wurde in
  der Abfrage `ris.py judikatur "ABGB §9"` und `"ABGB §7"` (Justiz) nicht gefunden; für die Spezialitätsregel bleibt
  es bei Annahme und Auslegungspraxis.
* **Fehlerkalkül.** `ris.py judikatur "B-VG Art140" --gericht Vfgh` (50 Treffer, Volltext durchsucht nach „bis zur
  Aufhebung“ und „gilt bis“) fand keinen Rechtssatz, der das ausspricht; das Modell stützt sich auf den Wortlaut
  der Art 139 Abs 6 und Art 140 Abs 7. Das Wort „Fehlerkalkül“ ist Begriffsherkunft (Merkl), nicht Beleg.
* **Anwendungsvorrang.** EuGH 15. 7. 1964, Rs 6/64 (Costa/ENEL), Entscheidungsgründe (EUR-Lex, CELEX `61964CJ0006`, deutsche
  Fassung): „Aus alledem folgt, daß dem vom Vertrag geschaffenen, somit aus einer autonomen Rechtsquelle fließenden
  Recht wegen dieser seiner Eigenständigkeit keine wie immer gearteten innerstaatlichen Rechtsvorschriften
  vorgehen können, wenn ihm nicht sein Charakter als Gemeinschaftsrecht aberkannt und wenn nicht die
  Rechtsgrundlage der Gemeinschaft selbst in Frage gestellt werden soll.“ EuGH 9. 3. 1978, Rs 106/77 (Simmenthal),
  Rn 21/23 (CELEX `61977CJ0106`): Der staatliche Richter ist verpflichtet, „das Gemeinschaftsrecht uneingeschränkt
  anzuwenden und die Rechte, die es den einzelnen verleiht, zu schützen, indem er jede möglicherweise
  entgegenstehende Bestimmung des nationalen Rechts, gleichgültig, ob sie früher oder später als die
  Gemeinschaftsnorm ergangen ist, unangewendet lässt.“ VfGH E 4329/2019 (26. 6. 2020), Rechtssatz (RIS,
  `JFR_20200626_19E04329_01`): „Das Landesverwaltungsgericht Tirol (LVwG) hat dem angefochtenen Erkenntnis damit
  innerstaatliche gesetzliche Vorschriften zugrunde gelegt, die offenkundig dem Unionsrecht widersprechen, deren
  Anwendung also der Anwendungsvorrang unmittelbar anwendbaren Unionsrechts entgegensteht (EuGH 12.09.2019, Rs
  C-64/18 ua, Maksimovic). Eine derartige Gesetzesanwendung ist einer Gesetzlosigkeit gleichzuhalten […]“. Der
  VfGH-Rechtssatz betrifft einfache Gesetze; eine VfGH-Aussage zum Verhältnis des Unionsrechts zu Bundesverfassung
  und Baugesetzen wurde nicht gefunden. Die Erstreckung des Anwendungsvorrangs auf Verfassungsrecht (`anwendungsvorrang`
  gilt für alle nationalen Stufen) ist deshalb im Modell eine **Annahme**, getragen nur vom Wortlaut „keine wie immer
  gearteten innerstaatlichen Rechtsvorschriften“ (EuGH).

* **Grundsatzgesetz als Prüfungsmaßstab (Issue #112).** VfGH G 122/2023 ua (12. 3. 2024), Rechtssatz (RIS,
  `JFR_20240312_23G00122_01`, ECLI:AT:VFGH:2024:G122.2023): „Ein Ausführungsgesetz darf dem Grundsatzgesetz nicht widersprechen, es
  also auch nicht in seiner rechtlichen Wirkung verändern oder einschränken. Denn die durch das Bundesgrundsatzgesetz aufgestellten
  Grundsätze sind für die Landesgesetzgebung unbedingt und in vollem Ausmaß verbindlich.“ VfGH G 270/2022 ua (15. 3. 2023), Rechtssatz
  (RIS, `JFR_20230315_22G00270_01`, ECLI:AT:VFGH:2023:G270.2022): Das Wr MindestsicherungsG wurde wegen Überschreitung der im SozialhilfegrundsatzG
  festgelegten Höchstgrenze (Verstoß „des Ausführungsgesetzes gegen das Grundsatzgesetz“) in einer Bestimmung aufgehoben; „im Zweifelsfall“
  sei die Auslegung des Grundsatzgesetzes maßgeblich, „die der Ausführungsgesetzgebung den weiteren Spielraum lässt“. Das trägt `massstab`.
  Nicht in diesen Rechtssätzen (und nicht modelliert): ob ein Bundes-Ausführungsgesetz nach Art 15 Abs 6 neben einem schon bestehenden
  Landesgesetz weitergilt; das sagt nur der Wortlaut (Satz 4).

## Spannungen

### Anwendungsvorrang des Unionsrechts, obwohl der Verfassungstext keinen Vorrang nennt
**Art:** Unionsrecht

**Wortlaut:** Art I Beitritts-BVG „[…] werden die bundesverfassungsgesetzlich zuständigen Organe ermächtigt, den
Staatsvertrag über den Beitritt Österreichs zur Europäischen Union […] abzuschließen.“ (NOR12014878)

**Rechtsprechung:** EuGH Rs 6/64: „keine wie immer gearteten innerstaatlichen Rechtsvorschriften vorgehen können“;
VfGH E 4329/2019: „Anwendungsvorrang unmittelbar anwendbaren Unionsrechts“, eine entgegenstehende Gesetzesanwendung
„ist einer Gesetzlosigkeit gleichzuhalten“.

**Modell:** Das Unionsrecht steht nicht in `hoeherB` (kein Geltungsvorrang), sondern in `anwendungsvorrang`. Ein
unionsrechtswidriges nationales Gesetz gilt weiter, ist aber nicht anwendbar
(`unionsrecht_verdraengt_ohne_aufhebung`).

### Baugesetze: im Wortlaut nur als „Gesamtänderung“, im VfGH-Maßstab als Grenze des Verfassungsgesetzgebers
**Art:** Höchstgericht

**Wortlaut:** Art 44 Abs 3 B-VG „Jede Gesamtänderung der Bundesverfassung […] ist […] einer Abstimmung des gesamten
Bundesvolkes zu unterziehen.“ (NOR40045767)

**Rechtsprechung:** VfGH G 75/92 (22. 6. 1992), Rechtssatz (Individualantrag, Zulässigkeit): Argumentationsbasis sei „allein
Art44 Abs3 B-VG“, nötig sei „die schlüssige Behauptung einer „Gesamtänderung“ der Bundesverfassung“. VfGH G 72/88
(29. 9. 1988), Rechtssatz: „Verpflichtung zur baugesetzkonformen Interpretation“, keine Verfassungsbestimmung mit
einem Inhalt „in Widerspruch zu den leitenden Grundsätzen des Bundesverfassungsrechts (Art44 Abs3 B-VG)“.

**Modell:** `baugesetz` steht über `bundesverfassung` (`baugesetz_ueber_bundesverfassung`). Die Einzelheiten, was zu den
Baugesetzen gehört, sind nicht modelliert.

### Spätere allgemeine Norm gegen frühere besondere: § 9 ABGB sagt nur „abgeändert oder ausdrücklich aufgehoben“
**Art:** Höchstgericht

**Wortlaut:** § 9 ABGB „Gesetze behalten so lange ihre Kraft, bis sie von dem Gesetzgeber abgeändert oder
ausdrücklich aufgehoben werden.“ (NOR12017699)

**Rechtsprechung:** OGH RS0082334: lex posterior „besitzt positivrechtliche Geltung“; RS0008900: „Im Zweifel hebt das
spätere Gesetz alle, auch die spezielleren Gesetze eines bestimmten Rechtsgebietes dann auf, wenn es selbst eine
sogenannte Kodifikation ist“.

**Modell:** Ob die spätere allgemeine oder die frühere besondere Norm gilt, ist die Vorrangfrage `Metaregel`; ihre
Wahl ändert die Antwort (`metaregel_aendert_antwort`).

## Befunde

* **Strikte Halbordnung, nicht total** (`halbordnung_hoeher`, `nicht_total`): Die Rangordnung der zehn Stufen ist irreflexiv
  und transitiv, aber nicht total. Bundesgesetz und Landesgesetz sind unvergleichbar (`bundes_und_landesgesetz_unvergleichbar`),
  und jede Angelegenheit hat genau einen zuständigen Gesetzgeber (`jede_angelegenheit_ein_gesetzgeber`).
* **Unionsrecht außerhalb der Rangordnung** (`unionsrecht_unvergleichbar`, `anwendungsvorrang_ist_kein_geltungsvorrang`):
  Der Anwendungsvorrang ist eine eigene Relation. Er macht eine nationale Norm unanwendbar, ohne sie aufzuheben.
* **Lex superior und lex posterior sind Halbordnungen (bewiesen), lex specialis nur unter der Annahme, dass `spez` eine ist**
  (`jede_regel_halbordnung`; für `.specialis` ist der Satz die Annahme selbst), **und die Regeln sind untereinander im Konflikt**
  (`regelkonflikt_posterior_specialis`, `regelkonflikt_superior_posterior`). Die Vorrangfrage `Metaregel` ändert die Antwort
  (`metaregel_aendert_antwort`), und sind sich zwei Regeln einig, spielt die Reihenfolge keine Rolle (`einig_metaregel_egal`).
* **Fehlerkalkül** (`rangwidrigkeit_allein_beendet_nichts`, `rangwidrige_norm_gilt_ohne_aufhebung`,
  `aufhebung_bleibt`): Die Rangwidrigkeit ist kein Argument von `anwendbarOhneUnionsrecht`; das ist eine **Modellierungsentscheidung**
  (die `rfl`-Beweise zeigen nur das), keine Erkenntnis. Die Rechtslage (Art 89 Abs 1 und 2, Art 139 Abs 6, Art 140 Abs 7 B-VG:
  Gerichte und Behörden bleiben bis zur Aufhebung an die Norm gebunden) steht im Wortlaut; erst die Aufhebung beendet sie, und zwar
  für Tatbestände ab dem Inkrafttreten der Aufhebung (Art 140 Abs 5 und 7) und, mit Ausnahme des Anlassfalls, nur für diese.
* **Verordnung ändert Gesetz nicht, außer als Notverordnung** (`verordnung_aendert_gesetz_nicht`, `notverordnung_ausnahme`).
* **Fassungen** (`spaetere_fassung_siegt`): Eine spätere Fassung derselben Norm ist im Modell lex posterior gegenüber der
  früheren, und die Datumsordnung stimmt mit `Datum.lt` überein.

**Verhältnis von lex superior und Fehlerkalkül:** `siegt .superior` sagt, welche Norm im Konflikt „vorgeht“, wenn man nur die
Rangordnung fragt (Maßstab der Prüfung und der Derogationsbefugnis). Das heißt nicht, dass eine rangwidrige niedrigere Norm
unanwendbar wäre: Bis zur Aufhebung ist sie anzuwenden (Fehlerkalkül, `anwendbarOhneUnionsrecht`). Beide Aussagen stehen im
Modul nebeneinander und sind nicht zu einer Entscheidungsfunktion verbunden; `entscheide` beantwortet nicht, welche Norm das
Gericht anzuwenden hat.

**Annahmen:** (1) Die Rangbeziehungen `direkt` sind die oben belegten; wo der Beleg nur eine Lesart trägt, steht es dort.
(2) Spezialität ist ein Parameter (`spez`), nicht ausdefiniert. (3) `aufhebungInKraft` ist der **erste Tag ohne Geltung**: die Aufhebung tritt „mit Ablauf des Tages der Kundmachung“
(Art 140 Abs 5, Art 139 Abs 5 B-VG) oder mit Ablauf der gesetzten Frist in Kraft, die Norm gilt für alle Tatbestände bis
einschließlich dieses Tages (Art 140 Abs 7, Art 139 Abs 6), also ist der Wert der Tag danach (Frist bis 30. 6. heißt 1. 7.).
Fristhöchstdauer: Gesetze 18 Monate (Art 140 Abs 5), Verordnungen sechs Monate, bei nötigen gesetzlichen Vorkehrungen 18 Monate
(Art 139 Abs 5). (4) Ob eine Norm rangwidrig oder unionsrechtswidrig
ist, ist ein Parameter, kein Ergebnis des Modells.

## Nicht modelliert

* Der Vorbehalt „sofern der Verfassungsgerichtshof nicht in seinem aufhebenden Erkenntnis anderes ausspricht“ (Art 140 Abs 7
  Satz 2, Art 139 Abs 6 Satz 2): Der VfGH kann die Weitergeltung für frühere Tatbestände ausschließen; das Modell kennt nur die
  Regel. Ebenso nicht: Quasi-Anlassfälle, Rechtskraft von Einzelakten (ein Bescheid, der Unionsrecht widerspricht, wird nicht
  schon durch den Anwendungsvorrang unanwendbar), die Voraussetzung „unmittelbar anwendbar“ beim Anwendungsvorrang (Richtlinien
  ohne unmittelbare Wirkung), die weiteren Grenzen der Notverordnung nach Art 18 Abs 5 B-VG (finanzielle Belastungen, Art 10
  Abs 1 Z 11, Koalitionsrecht, Mieterschutz) und die Bedingungen des Abs 3 (Zeitpunkt, Vorschlag der Bundesregierung, Gegenzeichnung),
  Bedarfsgesetzgebung (Art 11 Abs 2 und 5 B-VG), die Frist für Ausführungsgesetze (Art 15 Abs 6 Satz 2: sechs Monate bis ein Jahr), die Anpassungsfrist
  (Art 15 Abs 6 Satz 6), ob ein Landesgesetz nach Fristablauf, aber vor dem Bundesgesetz noch wirksam ist, das spätere Inkrafttreten eines
  erlassenen Landesgesetzes (`devolutionsgesetzGilt` setzt Erlassung und Wirksamkeit gleich) und der Inhalt der Normgeschichte von Art 12 und 15
  (nicht geprüft, ob die Fassung vor BGBl I 14/2019 anders lautete).
* Völkerrecht und Staatsverträge (Art 50 B-VG nur am Rand genannt), Gewohnheitsrecht, Kollektivverträge und Satzungen,
  Richterrecht, Gemeinde- und Selbstverwaltungsrecht, Verordnungen der Gemeinden (Art 118).
* Ob Verwaltungsbehörden eine rechtswidrige Verordnung selbst unangewendet lassen dürfen (Art 89 und 139 B-VG sprechen von
  Gerichten und vom VfGH; die Frage ist offen). Das Modell sagt nur: Rangwidrigkeit allein beendet die Anwendbarkeit nicht.
* Verschiedene Länder (`landesgesetz` ist eine Stufe für alle Länder), der Unterschied zwischen Gesetzgebung und Vollziehung
  (Art 11, 12), Landesverordnung auf Grund eines Bundesgesetzes, Gesetz und Verordnung desselben Rangs im Konflikt mit EU-Grundrechten.
* Inhalt der Baugesetze, das Verfahren der Aufhebung (Antragsberechtigte, Prüfungsumfang, Wiederinkrafttreten früherer
  Bestimmungen nach Art 140 Abs 6), Rückwirkung, Anlassfall außer als Merkmal, Art 139 Abs 4 und Art 140 Abs 4 (Ausspruch, dass eine
  bereits außer Kraft getretene Norm rechtswidrig war). Die Zulässigkeit der Anträge (Gerichts-, Partei-, Individualantrag) ist
  Verfahrensrecht des VfGH und nicht modelliert; fünf VfGH-Rechtssätze zu Art 139 und 140 vom September und Oktober 2026 betreffen
  nur sie und sind am 10. Dezember 2026 gesichtet, ohne dass sich am Modell etwas ändert:
  ECLI:AT:VFGH:2026:G189.2026 (Parteiantrag unzulässig, weil aus Anlass eines Rechtsmittels gegen eine Entscheidung zweiter Instanz gestellt; allgemein: „Der
  Rechtsbehelf eines Individualantrages steht dem Einzelnen nur insoweit zur Verfügung, als ihm kein anderer zumutbarer Weg offen steht,
  Rechtsschutz gegen verfassungswidrige Gesetze zu erlangen.“), ECLI:AT:VFGH:2026:G181.2026 („Unzulässigkeit eines Antrags auf Aufhebung
  von §55 Abs1, §355 Abs1, §359 Abs1 sowie der Wortfolge ‚nicht‘ in §59 Abs1 EO wegen Stellung aus Anlass eines Exekutionsverfahrens iSd
  §62a Abs1 Z9 VfGG.“), ECLI:AT:VFGH:2026:G160.2026 („Der VfGH kann über dieselben Bedenken gegen dieselbe Bestimmung nur einmal
  absprechen“), ECLI:AT:VFGH:2026:V62.2026 (Individualantrag gegen eine Verordnung; „Für die Frage der Zumutbarkeit ist es belanglos,
  ob das Beschreiten dieses Weges für den Betroffenen in der Sache selbst wegen der bestehenden einfachgesetzlichen Rechtslage
  aussichtsreich ist.“) und ECLI:AT:VFGH:2026:V269.2025 (Einstellung nach Zurückziehung eines Antrags des LVwG).
* Derogation durch Einzelakte (Bescheid hebt Bescheid auf), Verfassungskonforme und unionsrechtskonforme Auslegung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Stufenbau

open AustrianLawLean.Grundlagen (Datum)

/-! ## Stufen und Rangordnung -/

/-- Eine Stufe der Rechtsordnung (Normtyp). Die Belege stehen im Dateikopf. -/
inductive Stufe where
  /-- Primärrecht der Union (Verträge). -/
  | unionPrimaer
  /-- Sekundärrecht der Union (Verordnungen, Richtlinien, Beschlüsse). -/
  | unionSekundaer
  /-- Baugesetze, Grundprinzipien der Bundesverfassung (Art 44 Abs 3 B-VG: Gesamtänderung). -/
  | baugesetz
  /-- Sonstiges Bundesverfassungsrecht (Art 44 Abs 1 B-VG). -/
  | bundesverfassung
  /-- Landesverfassungsrecht (Art 99 B-VG). -/
  | landesverfassung
  /-- Einfaches Bundesgesetz. -/
  | bundesgesetz
  /-- Einfaches Landesgesetz. -/
  | landesgesetz
  /-- Verordnung einer Bundesbehörde (Art 18 Abs 2 B-VG). -/
  | verordnungBund
  /-- Verordnung einer Landesbehörde (Art 18 Abs 2 B-VG). -/
  | verordnungLand
  /-- Bescheid oder Urteil (Art 18 Abs 1, Art 89 Abs 2 B-VG). -/
  | einzelakt
  deriving DecidableEq, Repr

namespace Stufe

/-- Alle Stufen. -/
def alle : List Stufe :=
  [unionPrimaer, unionSekundaer, baugesetz, bundesverfassung, landesverfassung, bundesgesetz, landesgesetz,
    verordnungBund, verordnungLand, einzelakt]

/-- Unionsrecht (Art 263 AEUV; Beitritts-BVG), im Gegensatz zu den nationalen Stufen. -/
def istUnion : Stufe → Bool
  | unionPrimaer => true
  | unionSekundaer => true
  | _ => false

end Stufe

/-- Unmittelbare Rangbeziehung: `direkt a b` heißt, `a` steht unmittelbar über `b`. Jede Zeile hat einen Beleg
    im Dateikopf (Art 263 AEUV; Art 44 Abs 1 und 3, Art 99 Abs 1, Art 140 Abs 1, Art 18 Abs 1 und 2, Art 139
    Abs 1 B-VG; Art 89 Abs 2 B-VG). Bundes- und Landesgesetz sind bewusst nicht verbunden (Art 15 Abs 1 B-VG). -/
def direkt : Stufe → Stufe → Bool
  | .unionPrimaer, .unionSekundaer => true
  | .baugesetz, .bundesverfassung => true
  | .bundesverfassung, .landesverfassung => true
  | .bundesverfassung, .bundesgesetz => true
  | .landesverfassung, .landesgesetz => true
  | .bundesgesetz, .verordnungBund => true
  | .landesgesetz, .verordnungLand => true
  | .verordnungBund, .einzelakt => true
  | .verordnungLand, .einzelakt => true
  | _, _ => false

/-- Erreichbarkeit in höchstens `n + 1` Schritten über `direkt`. -/
def erreichbar : Nat → Stufe → Stufe → Bool
  | 0, a, b => direkt a b
  | n + 1, a, b => direkt a b || Stufe.alle.any (fun c => direkt a c && erreichbar n c b)

/-- Rang: `a` steht über `b` (transitiver Abschluss von `direkt`; zehn Stufen, neun Schritte genügen). -/
def hoeherB (a b : Stufe) : Bool := erreichbar 9 a b

/-- Rang als Aussage. -/
def Hoeher (a b : Stufe) : Prop := hoeherB a b = true

/-- Eine strikte Halbordnung: irreflexiv und transitiv. -/
structure Halbordnung {α : Type} (r : α → α → Prop) : Prop where
  /-- Keine Norm steht über sich selbst. -/
  irrefl : ∀ a, ¬ r a a
  /-- Oberhalb von oberhalb ist oberhalb. -/
  trans : ∀ a b c, r a b → r b c → r a c

theorem hoeherB_irrefl : ∀ a : Stufe, hoeherB a a = false := by
  intro a; cases a <;> decide

theorem hoeherB_trans : ∀ a b c : Stufe, hoeherB a b = true → hoeherB b c = true → hoeherB a c = true := by
  intro a b c; cases a <;> cases b <;> cases c <;> decide

/-- Die Rangordnung der Stufen ist eine strikte Halbordnung. -/
theorem halbordnung_hoeher : Halbordnung Hoeher where
  irrefl a h := by have := hoeherB_irrefl a; unfold Hoeher at h; simp_all
  trans a b c h1 h2 := hoeherB_trans a b c h1 h2

/-- Jede unmittelbare Rangbeziehung ist eine Rangbeziehung. -/
theorem direkt_hoeher : ∀ a b : Stufe, direkt a b = true → hoeherB a b = true := by
  intro a b; cases a <;> cases b <;> decide

/-- Die Rangordnung ist **nicht total**: Es gibt zwei verschiedene Stufen ohne Rangbeziehung. -/
theorem nicht_total : ¬ ∀ a b : Stufe, a = b ∨ Hoeher a b ∨ Hoeher b a := by
  intro h
  have := h .bundesgesetz .landesgesetz
  simp [Hoeher] at this
  revert this
  decide

/-- Bundesgesetz und Landesgesetz sind unvergleichbar: keines steht über dem anderen (Art 15 Abs 1 B-VG). -/
theorem bundes_und_landesgesetz_unvergleichbar :
    hoeherB .bundesgesetz .landesgesetz = false ∧ hoeherB .landesgesetz .bundesgesetz = false := by
  decide

/-- Auch die Verordnungen von Bund und Land sind unvergleichbar. -/
theorem bundes_und_landesverordnung_unvergleichbar :
    hoeherB .verordnungBund .verordnungLand = false ∧ hoeherB .verordnungLand .verordnungBund = false := by
  decide

/-- Baugesetze stehen über dem sonstigen Bundesverfassungsrecht (Art 44 Abs 3 B-VG; Lesart, siehe Spannungen). -/
theorem baugesetz_ueber_bundesverfassung : Hoeher .baugesetz .bundesverfassung := by
  unfold Hoeher; decide

/-- In der Rangordnung `hoeherB` stehen die Baugesetze über allen nationalen Stufen, und keine Stufe steht über ihnen
    (auch keine Unionsstufe: das Unionsrecht ist in `hoeherB` bewusst unvergleichbar; sein Anwendungsvorrang ist die
    eigene Relation `anwendungsvorrang`, siehe unten). Folge der Definition von `direkt`. -/
theorem baugesetz_oben :
    (∀ s : Stufe, s.istUnion = false → s ≠ .baugesetz → hoeherB .baugesetz s = true) ∧
    (∀ s : Stufe, hoeherB s .baugesetz = false) := by
  constructor
  · intro s; cases s <;> decide
  · intro s; cases s <;> decide

/-- Ein Bundesgesetz steht unter dem sonstigen Bundesverfassungsrecht, ein Landesgesetz unter Bundes- und
    Landesverfassungsrecht. -/
theorem gesetze_unter_verfassung :
    hoeherB .bundesverfassung .bundesgesetz = true ∧ hoeherB .bundesverfassung .landesgesetz = true ∧
    hoeherB .landesverfassung .landesgesetz = true ∧ hoeherB .landesverfassung .bundesgesetz = false := by
  decide

/-! ## Kompetenz: Bundes- und Landesgesetz nebeneinander -/

open AustrianLawLean.BVG.Kompetenz in
/-- Ein Gesetz der Stufe `st` ist für die Angelegenheit `a` kompetenzgemäß (Art 15 Abs 1, Art 10 B-VG; Art 140
    Abs 3 B-VG: Gesetz von einem „nach der Kompetenzverteilung nicht berufenen Gesetzgebungsorgan“). Der Katalog
    der Bundeskompetenzen `bk` ist ein Parameter. -/
def kompetenzgemaess {A : Type} (bk : A → Bool) (st : Stufe) (a : A) : Bool :=
  match st with
  | .bundesgesetz => zustaendig bk a == Gebietskoerperschaft.bund
  | .landesgesetz => zustaendig bk a == Gebietskoerperschaft.land
  | _ => false

/-- Im Modell hat jede Angelegenheit genau einen zuständigen Gesetzgeber: Bundes- und Landesgesetz sind nie zugleich
    kompetenzgemäß, und eines von beiden immer. Das folgt aus der Definition von `zustaendig` (Wenn-dann-sonst) und ist keine
    Erkenntnis über die Verfassung: Bei Grundsatzgesetzgebung (Art 12 B-VG) und Bedarfsgesetzgebung (Art 11 Abs 2) sind Bund und
    Land beide zuständig, siehe Dateikopf. -/
theorem jede_angelegenheit_ein_gesetzgeber {A : Type} (bk : A → Bool) (a : A) :
    (kompetenzgemaess bk .bundesgesetz a = true → kompetenzgemaess bk .landesgesetz a = false) ∧
    (kompetenzgemaess bk .bundesgesetz a = true ∨ kompetenzgemaess bk .landesgesetz a = true) := by
  unfold kompetenzgemaess AustrianLawLean.BVG.Kompetenz.zustaendig
  by_cases h : bk a = true <;> simp [h]

/-! ## Anwendungsvorrang des Unionsrechts (nicht Geltungsvorrang) -/

/-- Anwendungsvorrang: Unionsrecht gegenüber jeder nationalen Stufe (Costa/ENEL: „keine wie immer gearteten
    innerstaatlichen Rechtsvorschriften“; für einfache Gesetze VfGH E 4329/2019; für Verfassungsrecht Annahme). Gemeint ist
    unmittelbar anwendbares Unionsrecht; die Definition unterscheidet das nicht (siehe `Lage.unionsrechtswidrig`). -/
def anwendungsvorrang (a b : Stufe) : Bool := a.istUnion && !b.istUnion

/-- Das Unionsrecht ist mit nationalen Stufen in `hoeherB` unvergleichbar. Das folgt daraus, dass `direkt` keine Beziehung
    zwischen Union und national enthält (Modellierungsentscheidung, siehe Spannungen), nicht aus einer Rechtsquelle. -/
theorem unionsrecht_unvergleichbar (a b : Stufe) (h : a.istUnion ≠ b.istUnion) :
    hoeherB a b = false ∧ hoeherB b a = false := by
  revert h; cases a <;> cases b <;> decide

/-- Im Modell gibt es dort, wo der Anwendungsvorrang besteht, keine Rangbeziehung in `hoeherB`. Das ist die Folge der
    Wahl, das Unionsrecht aus `direkt` herauszulassen (Modellierungsentscheidung); die Rechtsfrage (Anwendungs- gegen
    Geltungsvorrang) beantwortet der Satz nicht. -/
theorem anwendungsvorrang_ist_kein_geltungsvorrang (a b : Stufe) (h : anwendungsvorrang a b = true) :
    hoeherB a b = false ∧ hoeherB b a = false := by
  revert h; cases a <;> cases b <;> decide

/-- Der Anwendungsvorrang gilt nur gegenüber nationalen Stufen, nicht umgekehrt. -/
theorem kein_vorrang_des_nationalen (a b : Stufe) (h : b.istUnion = true) : anwendungsvorrang a b = false := by
  simp [anwendungsvorrang, h]

/-! ## Normen und Derogationsregeln -/

/-- Eine Norm: Kennung (gleiche Kennung heißt: verschiedene Fassungen derselben Norm), Stufe, Erlassdatum. -/
structure Norm where
  /-- Kennung der Norm (Fassungen derselben Norm teilen sie). -/
  kennung : Nat
  /-- Stufe der Norm. -/
  stufe : Stufe
  /-- Datum dieser Fassung für lex posterior (Erlass oder Inkrafttreten; das Modell unterscheidet nicht). -/
  erlass : Datum
  deriving DecidableEq, Repr

/-- Die drei Derogationsregeln. -/
inductive Regel where
  /-- Lex superior: die höhere Stufe geht vor (Rangordnung als Maßstab; keine Aussage, dass die niedrigere Norm
      unanwendbar wäre, siehe Fehlerkalkül). -/
  | superior
  /-- Lex posterior: die spätere Norm geht vor (§ 9 ABGB nach RS0082334). -/
  | posterior
  /-- Lex specialis: die speziellere Norm geht vor (Spezialität ist ein Parameter). -/
  | specialis
  deriving DecidableEq, Repr

/-- `siegt spez r a b`: nach Regel `r` geht `a` der Norm `b` vor. `spez a b` heißt: `a` ist spezieller als `b`
    (Parameter, nicht ausdefiniert). Lex posterior vergleicht `Datum.schluessel`, das für gültige Daten mit
    `Datum.lt` übereinstimmt (`siegt_posterior_iff_lt`). -/
def siegt (spez : Norm → Norm → Bool) : Regel → Norm → Norm → Bool
  | .superior, a, b => hoeherB a.stufe b.stufe
  | .posterior, a, b => decide (b.erlass.schluessel < a.erlass.schluessel)
  | .specialis, a, b => spez a b

/-- **Satz (1):** Lex superior und lex posterior sind je eine strikte Halbordnung auf den Normen (bewiesen). Für lex specialis ist
    die Aussage nur die Annahme `hs` (`spez` ist selbst eine Halbordnung), also nichts Bewiesenes. -/
theorem jede_regel_halbordnung (spez : Norm → Norm → Bool) (hs : Halbordnung (fun a b => spez a b = true))
    (r : Regel) : Halbordnung (fun a b => siegt spez r a b = true) := by
  cases r with
  | superior =>
    exact ⟨fun a h => by have := hoeherB_irrefl a.stufe; simp_all [siegt],
           fun a b c h1 h2 => hoeherB_trans _ _ _ h1 h2⟩
  | posterior =>
    refine ⟨fun a h => ?_, fun a b c h1 h2 => ?_⟩ <;> simp only [siegt, decide_eq_true_eq] at * <;> omega
  | specialis => exact hs

/-- Spätere Fassungen derselben Norm: bei gültigen Daten ist `siegt .posterior m n` genau dann wahr, wenn `n`
    kalendarisch vor `m` liegt (Verbindung zu `Grundlagen/Datum`). -/
theorem siegt_posterior_iff_lt (spez : Norm → Norm → Bool) (m n : Norm) (hm : m.erlass.gueltig = true)
    (hn : n.erlass.gueltig = true) : siegt spez .posterior m n = true ↔ Datum.lt n.erlass m.erlass = true := by
  rw [Datum.lt_iff_schluessel _ _ hn hm]
  simp [siegt]

/-- **Satz (4):** Eine spätere Fassung derselben Norm (gleiche Kennung, gültige Daten; die Kennung wird im Beweis nicht gebraucht) schlägt die frühere
    nach lex posterior und nicht umgekehrt; lex superior entscheidet nichts, wenn die Stufe gleich ist. -/
theorem spaetere_fassung_siegt (spez : Norm → Norm → Bool) (n m : Norm) (_hk : n.kennung = m.kennung)
    (hs : n.stufe = m.stufe) (hn : n.erlass.gueltig = true) (hm : m.erlass.gueltig = true)
    (hlt : Datum.lt n.erlass m.erlass = true) :
    siegt spez .posterior m n = true ∧ siegt spez .posterior n m = false ∧
      siegt spez .superior m n = false ∧ siegt spez .superior n m = false := by
  have h1 := (siegt_posterior_iff_lt spez m n hm hn).2 hlt
  have h2 : (Datum.lt n.erlass m.erlass = true) := hlt
  rw [Datum.lt_iff_schluessel _ _ hn hm] at h2
  refine ⟨h1, ?_, ?_, ?_⟩
  · simp [siegt]; omega
  · simp [siegt, hs, hoeherB_irrefl]
  · simp [siegt, hs, hoeherB_irrefl]

/-- Der Ausgang einer Entscheidung zwischen zwei Normen: ehrlich mit „offen“, wenn die Regeln nichts sagen. -/
inductive Ausgang where
  /-- Die erste Norm geht vor. -/
  | erstes
  /-- Die zweite Norm geht vor. -/
  | zweites
  /-- Keine Regel entscheidet (die Normen sind nach den Regeln unvergleichbar). -/
  | offen
  deriving DecidableEq, Repr

/-- Urteil einer einzelnen Regel über `a` und `b`. -/
def urteil (spez : Norm → Norm → Bool) (r : Regel) (a b : Norm) : Ausgang :=
  if siegt spez r a b then .erstes else if siegt spez r b a then .zweites else .offen

/-- Die Vorrangfrage zwischen den Regeln ist ein Parameter: eine Rangfolge der Regeln (die erste, die nicht
    offen lässt, entscheidet). -/
abbrev Metaregel := List Regel

/-- Entscheidung nach einer Metaregel. -/
def entscheide (spez : Norm → Norm → Bool) : Metaregel → Norm → Norm → Ausgang
  | [], _, _ => .offen
  | r :: rs, a, b =>
    match urteil spez r a b with
    | .offen => entscheide spez rs a b
    | x => x

/-- Beispiel: Norm 2 ist spezieller als Norm 1 (und sonst nichts). -/
def spezBsp (a b : Norm) : Bool := a.kennung == 2 && b.kennung == 1

/-- `spezBsp` ist eine strikte Halbordnung. -/
theorem spezBsp_halbordnung : Halbordnung (fun a b => spezBsp a b = true) where
  irrefl a h := by simp [spezBsp] at h; omega
  trans a b c h1 h2 := by simp [spezBsp] at h1 h2 ⊢; omega

/-- Ein späteres allgemeines Bundesgesetz (Kennung 1, 2020). -/
def allgemeinSpaet : Norm := ⟨1, .bundesgesetz, ⟨2020, 1, 1⟩⟩

/-- Ein früheres besonderes Bundesgesetz (Kennung 2, 2000). -/
def speziellFrueh : Norm := ⟨2, .bundesgesetz, ⟨2000, 1, 1⟩⟩

/-- Ein älteres Bundesverfassungsgesetz (Kennung 3, 1990). -/
def verfassungAlt : Norm := ⟨3, .bundesverfassung, ⟨1990, 1, 1⟩⟩

/-- **Satz (2), Konflikt der Regeln:** Beim späteren allgemeinen und früheren besonderen Bundesgesetz (gleiche
    Stufe) entscheidet lex posterior für das allgemeine, lex specialis für das besondere, lex superior nichts. -/
theorem regelkonflikt_posterior_specialis :
    urteil spezBsp .posterior allgemeinSpaet speziellFrueh = .erstes ∧
    urteil spezBsp .specialis allgemeinSpaet speziellFrueh = .zweites ∧
    urteil spezBsp .superior allgemeinSpaet speziellFrueh = .offen := by
  decide

/-- Auch lex superior und lex posterior können Gegenteiliges ergeben: das ältere Verfassungsgesetz gegen das
    spätere einfache Gesetz. -/
theorem regelkonflikt_superior_posterior :
    urteil spezBsp .superior verfassungAlt allgemeinSpaet = .erstes ∧
    urteil spezBsp .posterior verfassungAlt allgemeinSpaet = .zweites := by
  decide

/-- **Satz (2), Parameter:** Je nach `Metaregel` fällt dieselbe Entscheidung verschieden aus. Die Spezialität ist
    dabei eine echte Halbordnung (`spezBsp_halbordnung`). -/
theorem metaregel_aendert_antwort :
    entscheide spezBsp [.posterior, .specialis] allgemeinSpaet speziellFrueh = .erstes ∧
    entscheide spezBsp [.specialis, .posterior] allgemeinSpaet speziellFrueh = .zweites ∧
    entscheide spezBsp [.superior, .specialis, .posterior] allgemeinSpaet speziellFrueh = .zweites := by
  decide

/-- Sind zwei Regeln einig und nicht offen, ist ihre Reihenfolge in der Metaregel gleichgültig. -/
theorem einig_metaregel_egal (spez : Norm → Norm → Bool) (r1 r2 : Regel) (a b : Norm) (x : Ausgang)
    (hx : x ≠ .offen) (h1 : urteil spez r1 a b = x) (h2 : urteil spez r2 a b = x) :
    entscheide spez [r1, r2] a b = x ∧ entscheide spez [r2, r1] a b = x := by
  cases x <;> simp_all [entscheide]

/-! ## Fehlerkalkül: Anwendbarkeit am Stichtag -/

/-- Eine Norm in ihrer Lage am Stichtag. `rangwidrig` (Verstoß gegen höhere Stufe) und `unionsrechtswidrig`
    (unmittelbar anwendbares Unionsrecht steht offenkundig entgegen) sind Parameter. `aufhebungInKraft` ist der
    erste Tag ohne Geltung nach der Aufhebung durch den VfGH (Art 139 Abs 5, Art 140 Abs 5: die Aufhebung tritt mit Ablauf des
    Kundmachungstags oder der gesetzten Frist in Kraft, also ist der Wert der Tag danach; Fristhöchstdauer bei Gesetzen 18 Monate,
    bei Verordnungen sechs, bei nötigen gesetzlichen Vorkehrungen 18 Monate); `anlassfall` heißt: der Tatbestand ist
    der Anlassfall (Art 140 Abs 7). -/
structure Lage where
  /-- Die Norm. -/
  norm : Norm
  /-- Verstoß gegen eine höhere Stufe (Parameter). -/
  rangwidrig : Bool
  /-- Tag des Inkrafttretens der Aufhebung durch den VfGH, falls aufgehoben. -/
  aufhebungInKraft : Option Datum
  /-- Der zu beurteilende Tatbestand ist der Anlassfall. -/
  anlassfall : Bool
  /-- Entgegenstehendes unmittelbar anwendbares Unionsrecht (Parameter). -/
  unionsrechtswidrig : Bool
  deriving DecidableEq, Repr

/-- Der Tatbestand `t` liegt vor dem Tag `d` (über `Datum.schluessel`). -/
def vorTag (t d : Datum) : Bool := decide (t.schluessel < d.schluessel)

/-- Art 139 Abs 6, Art 140 Abs 7 B-VG: Ohne Aufhebung ist die Norm anzuwenden; mit Aufhebung weiter auf die
    „vor der Aufhebung verwirklichten Tatbestände mit Ausnahme des Anlassfalles“, „sofern der Verfassungsgerichtshof nicht
    [...] anderes ausspricht“ (dieser Vorbehalt ist nicht modelliert). Die Rangwidrigkeit geht nicht ein
    (`rangwidrigkeit_allein_beendet_nichts`). -/
def anwendbarOhneUnionsrecht (l : Lage) (t : Datum) : Bool :=
  match l.aufhebungInKraft with
  | none => true
  | some d => vorTag t d && !l.anlassfall

/-- Anwendbarkeit mit dem Anwendungsvorrang: eine nationale Norm, der unmittelbar anwendbares Unionsrecht
    offenkundig entgegensteht, wird nicht angewendet (VfGH E 4329/2019), auch ohne Aufhebung. -/
def anwendbar (l : Lage) (t : Datum) : Bool :=
  anwendbarOhneUnionsrecht l t && !(l.unionsrechtswidrig && !l.norm.stufe.istUnion)

/-- **Satz (3):** `anwendbarOhneUnionsrecht` hängt nicht von `rangwidrig` ab. Das gilt, weil die Funktion das Feld nicht liest
    (`rfl`): eine Modellierungsentscheidung, die dem Wortlaut (Gerichte und Behörden sind bis zur Aufhebung gebunden)
    entspricht, ihn aber nicht beweist. -/
theorem rangwidrigkeit_allein_beendet_nichts (l : Lage) (b : Bool) (t : Datum) :
    anwendbarOhneUnionsrecht { l with rangwidrig := b } t = anwendbarOhneUnionsrecht l t := rfl

/-- Ohne Aufhebung ist jede Norm anwendbar (ohne Unionsrecht gerechnet), auch die rangwidrige; `rangwidrig` kommt in der
    Annahme nicht vor. -/
theorem rangwidrige_norm_gilt_ohne_aufhebung (l : Lage) (t : Datum) (h : l.aufhebungInKraft = none) :
    anwendbarOhneUnionsrecht l t = true := by
  simp [anwendbarOhneUnionsrecht, h]

/-- Mit Aufhebung: Tatbestände vor dem Inkrafttreten bleiben (außer Anlassfall) anwendbar, danach nicht mehr. -/
theorem aufhebung_wirkt_ab_inkrafttreten (l : Lage) (t d : Datum) (h : l.aufhebungInKraft = some d)
    (ha : l.anlassfall = false) :
    (vorTag t d = true → anwendbarOhneUnionsrecht l t = true) ∧
    (vorTag t d = false → anwendbarOhneUnionsrecht l t = false) := by
  simp [anwendbarOhneUnionsrecht, h, ha]

/-- Im Anlassfall ist die aufgehobene Norm nie anwendbar. -/
theorem anlassfall_nie_anwendbar (l : Lage) (t d : Datum) (h : l.aufhebungInKraft = some d)
    (ha : l.anlassfall = true) : anwendbarOhneUnionsrecht l t = false := by
  simp [anwendbarOhneUnionsrecht, h, ha]

/-- Was ab einem Tag unanwendbar ist, bleibt es: wer an einem späteren Tag anwendbar ist, war es auch früher. -/
theorem aufhebung_bleibt (l : Lage) (t t' : Datum) (h : t.schluessel ≤ t'.schluessel)
    (ha : anwendbarOhneUnionsrecht l t' = true) : anwendbarOhneUnionsrecht l t = true := by
  unfold anwendbarOhneUnionsrecht at *
  cases hd : l.aufhebungInKraft with
  | none => rfl
  | some d =>
    rw [hd] at ha
    simp only [vorTag, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at ha ⊢
    refine ⟨?_, ha.2⟩
    omega

/-- Anwendungsvorrang ohne Aufhebung: die Norm gilt (ohne Unionsrecht gerechnet anwendbar), wird aber nicht
    angewendet. Das unterscheidet ihn vom Fehlerkalkül, das nur ein Aufhebungsdatum kennt. -/
theorem unionsrecht_verdraengt_ohne_aufhebung (l : Lage) (t : Datum) (h : l.aufhebungInKraft = none)
    (hu : l.unionsrechtswidrig = true) (hn : l.norm.stufe.istUnion = false) :
    anwendbarOhneUnionsrecht l t = true ∧ anwendbar l t = false := by
  simp [anwendbar, anwendbarOhneUnionsrecht, h, hu, hn]

/-- Die verfassungswidrige (rangwidrige) Norm eines Bundesgesetzes, nicht aufgehoben: anwendbar. -/
def verfassungswidrigesGesetz : Lage :=
  ⟨⟨10, .bundesgesetz, ⟨2015, 1, 1⟩⟩, true, none, false, false⟩

/-- Dieselbe Norm, vom VfGH aufgehoben mit Inkrafttreten am 1. 7. 2027. -/
def aufgehobenesGesetz : Lage :=
  { verfassungswidrigesGesetz with aufhebungInKraft := some ⟨2027, 7, 1⟩ }

/-- Dieselbe Norm, aufgehoben, am Anlassfall. -/
def anlassfallGesetz : Lage := { aufgehobenesGesetz with anlassfall := true }

/-- Dieselbe Norm, unionsrechtswidrig. -/
def unionsrechtswidrigesGesetz : Lage := { verfassungswidrigesGesetz with unionsrechtswidrig := true }

/-- Jeder Ausgang erreicht: anwendbar (rangwidrig ohne Aufhebung; vor Inkrafttreten der Aufhebung), nicht
    anwendbar (nach Inkrafttreten; Anlassfall; Unionsrecht). -/
theorem fehlerkalkuel_beispiele :
    anwendbar verfassungswidrigesGesetz ⟨2026, 12, 6⟩ = true ∧
    anwendbar aufgehobenesGesetz ⟨2027, 6, 30⟩ = true ∧
    anwendbar aufgehobenesGesetz ⟨2027, 7, 1⟩ = false ∧
    anwendbar anlassfallGesetz ⟨2027, 6, 30⟩ = false ∧
    anwendbar unionsrechtswidrigesGesetz ⟨2026, 12, 6⟩ = false := by
  decide

/-! ## Derogationsbefugnis -/

/-- Eine Norm der Stufe `a` kann eine Norm der Stufe `b` aufheben oder ändern, wenn sie über ihr steht oder auf
    derselben Stufe (und nicht ein Einzelakt) steht (RS0008916: „Normen höherer Stufe wohl solcher niedrigerer
    Rechtsform aufheben können, nicht aber von diesen aufgehoben werden können“). Der Fall „gleiche Stufe“ (außer Einzelakt) ist
    eine Annahme (lex posterior, RS0082334), nicht Inhalt von RS0008916; dass eine höhere Norm einen Einzelakt „aufhebt“ (über
    `hoeherB` auch Gesetz über Bescheid), ist nicht belegt: Rechtskräftige Bescheide ändert ein Gesetz nicht von selbst. Verschiedene Länder und
    Gesetzgeber sind nicht unterschieden (siehe „Nicht modelliert“). -/
def derogationsbefugt (a b : Stufe) : Bool := (a == b && a != .einzelakt) || hoeherB a b

/-- Niedrigere Stufen heben höhere nicht auf. -/
theorem nur_abwaerts (a b : Stufe) (hne : a ≠ b) (h : derogationsbefugt a b = true) :
    derogationsbefugt b a = false := by
  revert hne h; cases a <;> cases b <;> decide

/-- Im Grundmodell (`derogationsbefugt`) gibt es keine Derogation über Bund und Land hinweg. Das gilt **nur außerhalb** der
    Ausnahmen Art 15 Abs 6 und Art 16 Abs 4 B-VG (Ausführungsgesetz bzw. Maßnahme des Bundes tritt außer Kraft, sobald das Land
    gehandelt hat; modelliert unten als `bundLandDerogation`, `devolution_endet_mit_landesgesetz`) sowie außerhalb von Art 11
    Abs 2 und Abs 5 B-VG (nicht modelliert, siehe Dateikopf). -/
theorem bund_land_keine_derogation :
    derogationsbefugt .bundesgesetz .landesgesetz = false ∧ derogationsbefugt .landesgesetz .bundesgesetz = false := by
  decide

/-! ## Ausnahmen vom Nebeneinander: Übergang der Zuständigkeit auf den Bund (Art 15 Abs 6, Art 16 Abs 4 B-VG) -/

/-- Die zwei Fälle, in denen der Wortlaut des B-VG die Zuständigkeit bei Säumnis des Landes auf den Bund übergehen lässt und das
    Bundesgesetz mit dem Handeln des Landes außer Kraft tritt: das Ausführungsgesetz des Bundes bei Grundsatzgesetzgebung
    (Art 15 Abs 6 B-VG; Art 12 Abs 1 nennt die Fälle der Grundsatzgesetzgebung) und die vom Bund getroffene Maßnahme zur
    Durchführung von Staatsverträgen (Art 16 Abs 4 B-VG). -/
inductive Devolution where
  /-- Art 15 Abs 6 Satz 2 bis 4 B-VG. -/
  | ausfuehrungsgesetz
  /-- Art 16 Abs 4 B-VG. -/
  | staatsvertrag
  deriving DecidableEq, Repr

/-- Geht die Zuständigkeit auf den Bund über? Art 15 Abs 6 Satz 3 B-VG: „Wird diese Frist von einem Land nicht eingehalten, so geht
    die Zuständigkeit zur Erlassung des Ausführungsgesetzes für dieses Land auf den Bund über.“ Art 16 Abs 4 Satz 1 B-VG: „kommt ein Land
    dieser Verpflichtung nicht rechtzeitig nach, so geht die Zuständigkeit zu solchen Maßnahmen, insbesondere zur Erlassung der
    notwendigen Gesetze, auf den Bund über.“ `fristVersaeumt` (Parameter) ist: Das Land hat bis zum Fristende kein
    Ausführungsgesetz bzw. keine Maßnahme erlassen; ohne bundesgesetzliche Frist (Art 15 Abs 6 Satz 2 „kann […] eine Frist bestimmen“)
    gibt es im Wortlaut keinen Übergang (`ohne_frist_kein_uebergang`). Die Länge der Frist (nach Art 15 Abs 6 Satz 2 ohne Zustimmung
    des Bundesrates nicht kürzer als sechs Monate und nicht länger als ein Jahr) ist nicht modelliert. -/
def zustaendigkeitGehtAufBundUeber (d : Devolution) (bundesFristBestimmt fristVersaeumt : Bool) : Bool :=
  match d with
  | .ausfuehrungsgesetz => bundesFristBestimmt && fristVersaeumt
  | .staatsvertrag => fristVersaeumt

/-- Ohne bundesgesetzliche Frist gibt es bei Grundsatzgesetzgebung keinen Übergang (Art 15 Abs 6 Satz 2 und 3 B-VG).
    Ausgewiesen: entfaltet die Definition von `zustaendigkeitGehtAufBundUeber`, keine neue Rechtsaussage. -/
theorem ohne_frist_kein_uebergang (v : Bool) :
    zustaendigkeitGehtAufBundUeber .ausfuehrungsgesetz false v = false := by
  simp [zustaendigkeitGehtAufBundUeber]

/-- Gilt das Bundesgesetz (Ausführungsgesetz nach Art 15 Abs 6 bzw. Maßnahme nach Art 16 Abs 4 B-VG) am Tag `t`?
    Art 15 Abs 6 Satz 4 B-VG: „Sobald das Land das Ausführungsgesetz erlassen hat, tritt das Ausführungsgesetz des Bundes außer
    Kraft.“ Art 16 Abs 4 Satz 2 B-VG: Die Maßnahme „tritt außer Kraft, sobald das Land die erforderlichen Maßnahmen getroffen hat.“
    `bundInKraft` ist der Tag des Inkrafttretens der Bundesmaßnahme, `landAm` der Tag, an dem das Land das Ausführungsgesetz erlassen
    bzw. die Maßnahme getroffen hat (Annahme: „erlassen“ heißt Kundmachung und Wirksamkeit am selben Tag; ein späteres Inkrafttreten
    des Landesgesetzes ist nicht modelliert). Ab diesem Tag gilt das Bundesgesetz nicht mehr. -/
def devolutionsgesetzGilt (bundInKraft : Datum) (landAm : Option Datum) (t : Datum) : Bool :=
  !vorTag t bundInKraft &&
  match landAm with
  | none => true
  | some l => vorTag t l

/-- Derogation zwischen Bundes- und Landesgesetz **mit** Ausnahme: Ist das Bundesgesetz ein Devolutionsgesetz (`some d`), kann
    das Landesgesetz (Ausführungsgesetz bzw. Maßnahme des Landes) es durch sein Erlassen beenden; umgekehrt kann der Bund das
    Landesgesetz auch hier nicht ändern. Ohne Ausnahme (`none`) bleibt es bei `derogationsbefugt`. -/
def bundLandDerogation (ausnahme : Option Devolution) (a b : Stufe) : Bool :=
  derogationsbefugt a b || (ausnahme.isSome && a == .landesgesetz && b == .bundesgesetz)

/-- Mit und ohne Ausnahme: Ohne Ausnahme keine Derogation zwischen Bund und Land (wie `bund_land_keine_derogation`), mit
    Ausnahme kann das Landesgesetz das Bundesgesetz beenden, nie umgekehrt. Ausgewiesen: entfaltet die Definition von
    `bundLandDerogation`. -/
theorem bund_land_mit_ausnahme (d : Devolution) :
    bundLandDerogation none .landesgesetz .bundesgesetz = false ∧
    bundLandDerogation none .bundesgesetz .landesgesetz = false ∧
    bundLandDerogation (some d) .landesgesetz .bundesgesetz = true ∧
    bundLandDerogation (some d) .bundesgesetz .landesgesetz = false := by
  cases d <;> decide

/-- **Satz (Art 15 Abs 6 Satz 4, Art 16 Abs 4 Satz 2 B-VG):** Erlässt das Land am Tag `l` sein Gesetz bzw. seine Maßnahme, gilt das
    Bundesgesetz ab `l` nicht mehr; davor (ab Inkrafttreten) gilt es. Bleibt das Land untätig, gilt es weiter. -/
theorem devolution_endet_mit_landesgesetz (b l t : Datum) (hl : vorTag t l = false) :
    devolutionsgesetzGilt b (some l) t = false := by
  simp [devolutionsgesetzGilt, hl]

/-- Solange das Land nicht gehandelt hat, gilt das Bundesgesetz ab seinem Inkrafttreten. -/
theorem devolution_gilt_ohne_landesgesetz (b t : Datum) (h : vorTag t b = false) :
    devolutionsgesetzGilt b none t = true := by
  simp [devolutionsgesetzGilt, h]

/-- Beispiel (Issue 112): Das Land lässt die Frist verstreichen, der Bund erlässt das Ausführungsgesetz (in Kraft 1. 7. 2020),
    das Land erlässt später sein eigenes (1. 3. 2022). Davor gilt das Bundesgesetz, ab dem 1. 3. 2022 nicht mehr; vor dem
    1. 7. 2020 hat es noch nicht gegolten. Beide Seiten der Grenze (Nicht-Leerheit). -/
example :
    devolutionsgesetzGilt ⟨2020, 7, 1⟩ (some ⟨2022, 3, 1⟩) ⟨2020, 6, 30⟩ = false ∧
    devolutionsgesetzGilt ⟨2020, 7, 1⟩ (some ⟨2022, 3, 1⟩) ⟨2020, 7, 1⟩ = true ∧
    devolutionsgesetzGilt ⟨2020, 7, 1⟩ (some ⟨2022, 3, 1⟩) ⟨2022, 2, 28⟩ = true ∧
    devolutionsgesetzGilt ⟨2020, 7, 1⟩ (some ⟨2022, 3, 1⟩) ⟨2022, 3, 1⟩ = false ∧
    devolutionsgesetzGilt ⟨2020, 7, 1⟩ none ⟨2030, 1, 1⟩ = true := by
  decide

/-- Beispiel: Übergang der Zuständigkeit nur bei bundesgesetzlicher Frist und Fristversäumnis (Art 15 Abs 6), bei Staatsverträgen
    bei nicht rechtzeitiger Maßnahme (Art 16 Abs 4). -/
example :
    zustaendigkeitGehtAufBundUeber .ausfuehrungsgesetz true true = true ∧
    zustaendigkeitGehtAufBundUeber .ausfuehrungsgesetz true false = false ∧
    zustaendigkeitGehtAufBundUeber .ausfuehrungsgesetz false true = false ∧
    zustaendigkeitGehtAufBundUeber .staatsvertrag false true = true ∧
    zustaendigkeitGehtAufBundUeber .staatsvertrag false false = false := by
  decide

/-! ## Grundsatzgesetz als Maßstab des Ausführungsgesetzes (Art 12 Abs 1, Art 15 Abs 6 B-VG) -/

/-- Ausgang der Prüfung eines Landesgesetzes in einer Angelegenheit der Grundsatzgesetzgebung. Kein „erlaubt“ als Auffangwert:
    ob ein Widerspruch vorliegt, ist ein Parameter. -/
inductive Massstab where
  /-- Der Bund hat keine Grundsätze aufgestellt: „kann die Landesgesetzgebung solche Angelegenheiten frei regeln“
      (Art 15 Abs 6 Satz 5 B-VG). -/
  | landFrei
  /-- Grundsätze liegen vor, das Ausführungsgesetz widerspricht ihnen nicht. -/
  | grundsatzkonform
  /-- Das Ausführungsgesetz widerspricht dem Grundsatzgesetz (VfGH hebt es auf, siehe Dateikopf). -/
  | grundsatzwidrig
  deriving DecidableEq, Repr

/-- Das Grundsatzgesetz als Prüfungsmaßstab: Art 15 Abs 6 Satz 1 B-VG „obliegt innerhalb des bundesgesetzlich festgelegten Rahmens die
    nähere Ausführung der Landesgesetzgebung“, Satz 5 „Sind vom Bund keine Grundsätze aufgestellt, so kann die Landesgesetzgebung
    solche Angelegenheiten frei regeln.“ `widerspricht` (Parameter) ist die Auslegungsfrage, ob das Landesgesetz den Grundsätzen
    widerspricht; die Anpassungsfrist nach Satz 6 ist nicht modelliert. -/
def massstab (grundsaetzeAufgestellt widerspricht : Bool) : Massstab :=
  if grundsaetzeAufgestellt then (if widerspricht then .grundsatzwidrig else .grundsatzkonform) else .landFrei

/-- Ohne Grundsätze ist das Land frei, mit Grundsätzen entscheidet allein der Widerspruch (beide Seiten, alle drei Ausgänge).
    Ausgewiesen: entfaltet die Definition von `massstab`. -/
theorem massstab_ausgaenge :
    massstab false true = .landFrei ∧ massstab false false = .landFrei ∧
    massstab true false = .grundsatzkonform ∧ massstab true true = .grundsatzwidrig := by
  decide

/-- Art 18 Abs 3 und 5 B-VG: Eine vorläufige gesetzändernde Verordnung des Bundespräsidenten (auf Vorschlag der
    Bundesregierung) ändert Bundesgesetze, aber keine „Abänderung bundesverfassungsgesetzlicher Bestimmungen“. `notVO` ist der
    Parameter, ob die Voraussetzungen des Abs 3 vorliegen und kein Ausschluss des Abs 5 (finanzielle Belastungen,
    Art 10 Abs 1 Z 11, Koalitionsrecht, Mieterschutz) eingreift; nur der Ausschluss bundesverfassungsgesetzlicher
    Bestimmungen ist ausgeschrieben. -/
def darfAendern (a b : Stufe) (notVO : Bool) : Bool :=
  derogationsbefugt a b || (notVO && a == .verordnungBund && b == .bundesgesetz)

/-- Eine Verordnung ändert ein Gesetz nicht. -/
theorem verordnung_aendert_gesetz_nicht :
    darfAendern .verordnungBund .bundesgesetz false = false ∧ darfAendern .verordnungLand .landesgesetz false = false ∧
    darfAendern .verordnungLand .bundesgesetz false = false := by
  decide

/-- Ausnahme: die Notverordnung nach Art 18 Abs 3 B-VG darf (bei `notVO`) Bundesgesetze ändern, nie Verfassungsrecht
    (Abs 5; die übrigen Ausschlüsse des Abs 5 stecken im Parameter `notVO`). -/
theorem notverordnung_ausnahme :
    darfAendern .verordnungBund .bundesgesetz true = true ∧ darfAendern .verordnungBund .bundesverfassung true = false ∧
    darfAendern .verordnungBund .baugesetz true = false := by
  decide

/-! ## Verbindung zum Nationalrat: Rang durch erschwerte Änderbarkeit -/

/-- Ein Beschluss mit Verfassungsmehrheit hat immer auch die einfache Mehrheit der abgegebenen Stimmen
    (Art 44 Abs 1 B-VG; `BVG.Verfassungsgesetz.beschlossen`, importiert). -/
theorem verfassungsmehrheit_ist_mehrheit (a j n : Nat) (h : BVG.Verfassungsgesetz.beschlossen a j n) : n < j := by
  unfold BVG.Verfassungsgesetz.beschlossen at h
  omega

/-- Die Umkehrung gilt nicht: 50 zu 42 bei 92 Anwesenden ist eine einfache Mehrheit, aber keine Verfassungsmehrheit. -/
example : 42 < 50 ∧ ¬ BVG.Verfassungsgesetz.beschlossen 92 50 42 := by decide

/-- Bei 92 Anwesenden reichen 62 Ja-Stimmen für ein Verfassungsgesetz. -/
example : BVG.Verfassungsgesetz.beschlossen 92 62 30 := by decide

end AustrianLawLean.Grundlagen.Stufenbau
