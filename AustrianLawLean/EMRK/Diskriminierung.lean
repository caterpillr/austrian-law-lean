import AustrianLawLean.Grundlagen.Wertung

/-!
# Verbot der Benachteiligung (Art 14 EMRK)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. Europäische Menschenrechtskonvention (Gesetzesnummer 10000308): Art 14
`NOR12016945`; zum Rang (§ 0 der Konvention, `NOR40233921`): „1. Verfassungsbestimmung: Die Europäische Menschenrechtskonvention und das
1. Zusatzprotokoll sind gemäß BVG BGBl. Nr. 59/1964 mit Verfassungsrang ausgestattet.“

* **Art 14 EMRK:** „Artikel 14 – Verbot der Benachteiligung Der Genuß der in der vorliegenden Konvention festgelegten Rechte und Freiheiten
  ist ohne Benachteiligung zu gewährleisten, die insbesondere im Geschlecht, in der Rasse, Hautfarbe, Sprache, Religion, in den politischen
  oder sonstigen Anschauungen, in nationaler oder sozialer Herkunft, in der Zugehörigkeit zu einer nationalen Minderheit, im Vermögen, in
  der Geburt oder im sonstigen Status begründet ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "EMRK Art14" --gericht Vfgh`, 49 Treffer, die ersten zehn Rechtssätze im Volltext gelesen):

* **VfGH G230/2021** (ECLI:AT:VFGH:2022:G230.2021, 30. 6. 2022), im Wortlaut: „Nur besonders schwerwiegende Gründe vermögen eine gesetzliche
  Ungleichbehandlung zu rechtfertigen, die an diskriminierungsverdächtigen Merkmalen anknüpft, wie sie in Art7 Abs1 Satz 2 B-VG oder auch in
  Art14 EMRK enthalten sind. Ebenso müssen nach der Rsp des EGMR und des VfGH besonders schwerwiegende Gründe vorliegen, um eine am Geschlecht
  oder an der sexuellen Orientierung anknüpfende Differenzierung nicht als Diskriminierung und damit Verletzung des Art14 EMRK iVm einem
  einschlägigen Konventionsrecht, insbesondere Art8 EMRK, zu erweisen.“ Das trägt im Modell dreierlei: den strengeren Maßstab bei den
  genannten Merkmalen (`Massstab.besondersSchwerwiegend`), die Verbindung mit einem Konventionsrecht (`Sachverhalt.konventionsrecht`) und, seit
  11. 12. 2026, die **sexuelle Orientierung** als eigene Anknüpfung mit demselben Maßstab (`Anknuepfung.sexuelleOrientierung`; vorher stand sie als
  `sonstigerStatus` mit `ungeklaert`). Im selben Rechtssatz steht: „Es müssen daher iSd Rsp des EGMR und des VfGH besonders schwerwiegende Gründe
  vorliegen, um die nach dem Geschlecht und der sexuellen Orientierung differenzierende Regelung des §144 ABGB nicht als Diskriminierung und damit
  Verletzung von Art7 Abs1 B-VG respektive Art14 iVm Art8 EMRK zu erweisen.“ Für Art 14 EMRK nennt der Rechtssatz die sexuelle Orientierung also
  allein („am Geschlecht oder an der sexuellen Orientierung“); für Art 7 Abs 1 B-VG nur zusammen mit dem Geschlecht (siehe Spannungen).
* **VfGH E4248/2017 ua** (ECLI:AT:VFGH:2018:E4248.2017, 10. 10. 2018, zu § 35 Abs 2 AsylG): „Keine Bedenken im Hinblick auf Art14 iVm Art8
  EMRK sowie das Recht auf Gleichbehandlung von Fremden untereinander: Der VfGH kann in der Differenzierung zwischen Asylberechtigten und
  subsidiär Schutzberechtigten keine unsachliche Ungleichbehandlung erblicken, zumal zwischen diesen Gruppen im ausreichenden Maße
  Unterschiede bestehen, die eine Differenzierung zu rechtfertigen vermögen.“ Der Rechtssatz prüft zuerst, ob sich beide Gruppen „in im
  Wesentlichen vergleichbaren Lebenssituationen befinden“, und dann, ob Unterschiede die Differenzierung rechtfertigen: das ist die Folge
  Vergleichbarkeit, Differenzierung, Rechtfertigung des Modells (`Sachverhalt.vergleichbar`, `Sachverhalt.rechtfertigung`).
* **VfGH G229/2023 ua** (ECLI:AT:VFGH:2024:G229.2023, 12. 12. 2024): „Die antragstellenden Parteien lassen offen, in Bezug auf welches
  Konventionsrecht die von ihnen behauptete Diskriminierung vorliegen soll.“ (zur Rüge nach Art 14 EMRK und Art 21 GRC; die Rüge ging ins
  Leere). Das stützt nur, dass der VfGH nach dem Konventionsrecht fragt, mit dem Art 14 zusammen geprüft wird. **Lehre**, nicht Inhalt dieser
  Rechtssätze: Art 14 hat keinen eigenen Anwendungsbereich (akzessorisch). Der Wortlaut „Der Genuß der in der vorliegenden Konvention
  festgelegten Rechte und Freiheiten“ trägt das, ob das Konventionsrecht dabei verletzt sein muss (die Lehre sagt: nein, es genügt, dass die
  Sache in seinen Anwendungsbereich fällt), ist hier **nicht gelesen** und steht als Wertung `konventionsrecht`.

* **VfGH E2977/2021** (ECLI:AT:VFGH:2022:E2977.2021, Rechtssatz `JFR_20220623_21E02977_01`, RIS-Datum 23. 6. 2022; abgefragt mit `ris.py judikatur … --gericht Vfgh --suchworte E2977/2021 --text`), zum Diskriminierungsverbot für audiovisuelle kommerzielle Kommunikation
  (§ 31 Abs 3 Z 2 AMD-G), im Wortlaut: „Ähnlich versteht der EGMR im Zusammenhang mit Art14 EMRK die ethnische Herkunft, wenn er davon ausgeht, dass "[d]iscrimination on account of, inter alia, a person's ethnic origin is a form of racial discrimination".“
  Der Rechtssatz nennt dazu keine Entscheidung des EGMR, sagt nichts über einen Maßstab der Rechtfertigung bei Art 14 EMRK und stützt die Auslegung des § 31 Abs 3 Z 2 AMD-G „im Einklang mit einschlägigen grundrechtlichen Diskriminierungsverboten (insb ArtI Abs1 Bundesverfassungsgesetz BGBl 390/1973 oder Art21 GRC)“; Art 7 B-VG steht in den Normen des Rechtssatzes, im Text trägt er die ethnische Herkunft nicht. Der Wortlaut des EGMR-Zitats enthält „inter alia,“, das in den beiden unten gelesenen Urteilen (Rn 56 und Rn 43) **nicht** steht; die Quelle ist ein anderes Urteil: Die Große Kammer sagt „Discrimination on account of, inter alia, a person's ethnic origin is a form of racial discrimination.“ im Urteil der Großen Kammer gegen Tschechien (Nr. 57325/00, 13. 11. 2007, Rn 176; HUDOC 001-83256, am 11. 12. 2026 im Original gelesen); das Urteil des zweiten Falls (Rn 44) verweist darauf.

**EGMR** (im Original gelesen am 11. 12. 2026 in HUDOC, `https://hudoc.echr.coe.int`, Volltext des Urteils; Entscheidungen nach Aktenzeichen und Randnummer zitiert, nicht nach den Namen der Beschwerdeführer, AGENTS.md 4.12):

* **EGMR 13. 12. 2005, Nr. 55762/00 und 55974/00** (HUDOC 001-71627), Rn 55: „Ethnicity and race are related and overlapping concepts. Whereas the notion of race is rooted in the idea of biological classification of human beings into subspecies according to morphological features such as skin colour or facial characteristics, ethnicity has its origin in the idea of societal groups marked by common nationality, tribal affiliation, religious faith, shared language, or cultural and traditional origins and backgrounds.“ Rn 56: „Discrimination on account of one's actual or perceived ethnicity is a form of racial discrimination (see the definitions adopted by the United Nations and the European Commission against Racism and Intolerance – paragraphs 33 and 34 above). Racial discrimination is a particularly invidious kind of discrimination and, in view of its perilous consequences, requires from the authorities special vigilance and a vigorous reaction.“
* **EGMR (Große Kammer) 22. 12. 2009, Nr. 27996/06 und 34836/06** (HUDOC 001-96491), Rn 43: „Ethnicity and race are related concepts. Whereas the notion of race is rooted in the idea of biological classification of human beings into subspecies on the basis of morphological features such as skin colour or facial characteristics, ethnicity has its origin in the idea of societal groups marked in particular by common nationality, religious faith, shared language, or cultural and traditional origins and backgrounds. Discrimination on account of a person’s ethnic origin is a form of racial discrimination (see the definition adopted by the International Convention on the Elimination of All Forms of Racial Discrimination in paragraph 19 above and that adopted by the European Commission against Racism and Intolerance in paragraph 23 above). Racial discrimination is a particularly egregious kind of discrimination and, in view of its perilous consequences, requires from the authorities special vigilance and a vigorous reaction.“ Rn 44: „In this context, where a difference in treatment is based on race or ethnicity, the notion of objective and reasonable justification must be interpreted as strictly as possible“ und „The Court has also held that no difference in treatment which is based exclusively or to a decisive extent on a person’s ethnic origin is capable of being objectively justified in a contemporary democratic society built on the principles of pluralism and respect for different cultures“.
  Das erste Urteil stellt eine Verletzung des Art 14 EMRK in Verbindung mit Art 2 des Protokolls Nr. 4 fest, das zweite eine des Art 14 in Verbindung mit Art 3 des Protokolls Nr. 1 (Wahl zum Haus der Völker) und eine des Art 1 des Protokolls Nr. 12 (Präsidentschaft). Das Modell übernimmt daraus nur den Begriff (ethnische Herkunft als Form der Rassendiskriminierung) und die Strenge der Rechtfertigung im Sinn von `Massstab.besondersSchwerwiegend`, nicht die weitergehende Aussage von Rn 44 (siehe Nicht modelliert).

Dass der EGMR für die sexuelle Orientierung selbst „besonders schwerwiegende Gründe“ verlangt, steht hier nur als Aussage im VfGH-Rechtssatz G230/2021 („nach der Rsp des EGMR und des VfGH“); die EGMR-Originale dazu wurden **nicht gelesen**.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Alle Stufen, die eine Auslegung verlangen, sind `Wertung` mit der Voreinstellung `offen`: ob ein Konventionsrecht betroffen ist
(`konventionsrecht`), ob ein nicht genanntes Merkmal ein „sonstiger Status“ ist (`Anknuepfung.sonstigerStatus`), ob die Sachverhalte vergleichbar
sind (`vergleichbar`) und ob die Differenzierung gerechtfertigt ist (`rechtfertigung`). Tatsache ist nur, **ob** der Staat unterscheidet
(`differenziert`). Das Ergebnis hat den Ausgang `Ergebnis.offen` mit der Stufe, an der es hängt.

**Geschlossene und offene Liste:** Art 14 EMRK zählt Merkmale „insbesondere“ auf; die Liste ist offen („oder im sonstigen Status“). Das Modell
führt die genannten Merkmale als geschlossene Aufzählung (`Merkmal`), die sexuelle Orientierung als eigene Anknüpfung (`Anknuepfung.sexuelleOrientierung`, nur
auf Grund von G230/2021, nicht auf Grund des Wortlauts), die ethnische Herkunft als eigene Anknüpfung (`Anknuepfung.ethnischeHerkunft`, auf Grund der gelesenen EGMR-Urteile und von VfGH E2977/2021, nicht auf Grund des Wortlauts) und alles andere als `Anknuepfung.sonstigerStatus` mit einer Wertung, ob es ein Status ist. **Aus „nicht in der Liste“ folgt nie „erlaubt“:** Ein nicht genanntes Merkmal, dessen Statuseigenschaft offen ist, ergibt `offen`;
ist sie verneint, ist Art 14 nicht einschlägig (`nichtBetroffen`), was nichts über andere Normen sagt; und `erlaubt` gibt es nur bei einer
bejahten Rechtfertigung (`erlaubt_nur_mit_rechtfertigung`).

## Spannungen

### Art 14 EMRK nennt die sexuelle Orientierung nicht; der VfGH verlangt für sie „besonders schwerwiegende Gründe“
**Art:** Ergänzung

**Wortlaut:** Art 14 EMRK (`NOR12016945`): „… insbesondere im Geschlecht, in der Rasse, Hautfarbe, Sprache, Religion, in den politischen oder sonstigen Anschauungen, in nationaler oder sozialer Herkunft, in der Zugehörigkeit zu einer nationalen Minderheit, im Vermögen, in der Geburt oder im sonstigen Status“. Die sexuelle Orientierung steht nicht darin.

**Rechtsprechung:** VfGH G230/2021, 30. 6. 2022 (Rechtssatz `JFR_20220630_21G00230_01`, `ECLI:AT:VFGH:2022:G230.2021`): „Ebenso müssen nach der Rsp des EGMR und des VfGH besonders schwerwiegende Gründe vorliegen, um eine am Geschlecht oder an der sexuellen Orientierung anknüpfende Differenzierung nicht als Diskriminierung und damit Verletzung des Art14 EMRK iVm einem einschlägigen Konventionsrecht, insbesondere Art8 EMRK, zu erweisen.“ Die EGMR-Rechtsprechung, auf die der VfGH verweist, wurde nicht im Original gelesen.

**Modell:** Das Modell folgt dem VfGH: `Anknuepfung.sexuelleOrientierung` ist ein Status (`ja`) mit dem Maßstab `besondersSchwerwiegend`, wie ein genanntes Merkmal (`sexuelle_orientierung_wie_genannt`). Vor dem 11. 12. 2026 stand die sexuelle Orientierung als `sonstigerStatus .offen` mit dem Maßstab `ungeklaert`; das war vorsichtiger als der Rechtssatz, den dieses Modul selbst zitiert. Für Art 7 Abs 1 B-VG übernimmt das Modell das nicht (siehe `GlBG.Verfassung`).

### Art 14 EMRK nennt die „ethnische Herkunft“ nicht; der EGMR behandelt die Diskriminierung wegen der ethnischen Herkunft als Form der Rassendiskriminierung
**Art:** Ergänzung

**Wortlaut:** Art 14 EMRK (`NOR12016945`): „… insbesondere im Geschlecht, in der Rasse, Hautfarbe, Sprache, Religion, in den politischen oder sonstigen Anschauungen, in nationaler oder sozialer Herkunft, in der Zugehörigkeit zu einer nationalen Minderheit, im Vermögen, in der Geburt oder im sonstigen Status“. „Rasse“ und „nationaler Herkunft“ stehen darin, die „ethnische Herkunft“ steht nicht darin.

**Rechtsprechung:** EGMR 13. 12. 2005, Nr. 55762/00 und 55974/00, Rn 56: „Discrimination on account of one's actual or perceived ethnicity is a form of racial discrimination“; EGMR (Große Kammer) 22. 12. 2009, Nr. 27996/06 und 34836/06, Rn 43: „Discrimination on account of a person’s ethnic origin is a form of racial discrimination“ (Originale gelesen, Wortlaut im Modulkopf). VfGH E2977/2021 (23. 6. 2022, Rechtssatz `JFR_20220623_21E02977_01`): „Ähnlich versteht der EGMR im Zusammenhang mit Art14 EMRK die ethnische Herkunft, wenn er davon ausgeht, dass "[d]iscrimination on account of, inter alia, a person's ethnic origin is a form of racial discrimination".“

**Modell:** Das Modell folgt dem EGMR: `Anknuepfung.ethnischeHerkunft` ist ein Status (`ja`) mit dem Maßstab `besondersSchwerwiegend`, wie ein genanntes Merkmal, genauer wie die „Rasse“ (`ethnische_herkunft_wie_rasse`). Bis 11. 12. 2026 führte `GlBG.Verfassung.emrkAnknuepfung` die ethnische Zugehörigkeit als `sonstigerStatus .offen`. **Annahme:** Die Rechtfertigung (`rechtfertigung`) bleibt eine Wertung des Aufrufers; der EGMR sagt in Rn 44 des zweiten Urteils mehr als „besonders schwerwiegende Gründe“: Eine Ungleichbehandlung, die „exclusively or to a decisive extent“ auf der ethnischen Herkunft beruht, könne in einer demokratischen Gesellschaft nicht objektiv gerechtfertigt werden. Das Modell bildet das nicht als eigenen Maßstab ab (siehe Nicht modelliert und offene Fragen); ein Aufrufer, der „ausschließlich oder entscheidend auf die ethnische Herkunft gestützt“ vorträgt, setzt nach dieser Rechtsprechung `rechtfertigung := Wertung.nein`.

## Befunde

* **Ohne Konventionsrecht kein Art 14 (`ohne_konventionsrecht_nichtBetroffen`):** Ist kein Konventionsrecht betroffen, ist Art 14 nicht
  einschlägig; das Ergebnis `nichtBetroffen` ist weder „erlaubt“ noch „verboten“.
* **Die offene Liste verhält sich wie die geschlossene (`sonstiger_status_wie_genannt`):** Ist ein nicht genanntes Merkmal ein Status (`ja`),
  ergibt sich dasselbe Verbot, dieselbe Offenheit und dieselbe Unanwendbarkeit wie bei einem genannten Merkmal; verschieden ist nur der
  Maßstab bei „erlaubt“: Für die genannten Merkmale stützt G230/2021 die besonders schwerwiegenden Gründe, für den sonstigen Status ist der
  Maßstab hier nicht gelesen (`Massstab.ungeklaert`).
* **Die sexuelle Orientierung hat denselben Maßstab wie ein genanntes Merkmal (`sexuelle_orientierung_wie_genannt`):** Sie ist ein Status (`ja`) und
  verlangt besonders schwerwiegende Gründe (G230/2021); das Ergebnis ist in jedem Fall dasselbe wie bei einem genannten Merkmal, etwa dem Geschlecht
  (`sexuelle_orientierung_erlaubt_streng`). **Verhaltensänderung gegenüber dem Stand vom 10. 12. 2026** (bei bejahtem Konventionsrecht und bejahter Differenzierung; sechs der
  54 Kombinationen der übrigen Eingaben): Bei bejahter Vergleichbarkeit und Rechtfertigung war das Ergebnis `offen .status`, jetzt ist es
  `erlaubt .besondersSchwerwiegend`; bei verneinter Rechtfertigung `verboten` statt `offen .status`; bei offener Rechtfertigung `offen .rechtfertigung`
  statt `offen .status`; bei offener Vergleichbarkeit (jede Rechtfertigung) `offen .vergleichbarkeit` statt `offen .status`. In den beiden letzten Fällen bleibt das Ergebnis
  offen, nur die Stufe ändert sich.
* **Die ethnische Herkunft hat denselben Maßstab wie die Rasse (`ethnische_herkunft_wie_rasse`, `ethnische_herkunft_erlaubt_streng`):** Sie ist ein Status (`ja`) und verlangt besonders schwerwiegende Gründe; das Ergebnis ist in jedem Fall dasselbe wie bei der „Rasse“ (genanntes Merkmal). **Verhaltensänderung gegenüber dem Stand vom 11. 12. 2026
  für `GlBG.Verfassung.emrkAnknuepfung .ethnischeZugehoerigkeit`** (bei bejahtem Konventionsrecht und bejahter Differenzierung; wie bei der sexuellen Orientierung): bei bejahter Vergleichbarkeit und Rechtfertigung `erlaubt .besondersSchwerwiegend` statt `offen .status`; bei verneinter Rechtfertigung `verboten` statt `offen .status`; bei offener Rechtfertigung `offen .rechtfertigung` statt `offen .status`; bei offener Vergleichbarkeit `offen .vergleichbarkeit` statt `offen .status`. Alle anderen Ergebnisse sind gleich geblieben (Konventionsrecht `nein`, keine Differenzierung, nicht vergleichbar: `nichtBetroffen`; Konventionsrecht offen: `offen .konventionsrecht`).
* **Erlaubt nur mit Rechtfertigung (`erlaubt_nur_mit_rechtfertigung`):** `erlaubt` setzt eine bejahte Rechtfertigung voraus; weder ein
  fehlendes Merkmal noch eine offene Wertung macht eine Differenzierung „erlaubt“.
* **Eine getroffene Entscheidung kippt nicht (`pruefe_bestimmt_bleibt`):** Ist das Ergebnis bei offenen Wertungen schon entschieden, bleibt
  es bei jeder Entscheidung der offenen Wertungen gleich, bis auf den Grund (welche Stufe zuerst scheitert).

## Nicht modelliert

* Die Aussage des EGMR (zweites gelesenes Urteil, Rn 44), bei einer Ungleichbehandlung, die ausschließlich oder in entscheidendem Maß auf der ethnischen Herkunft beruht, sei eine objektive Rechtfertigung in einer demokratischen Gesellschaft nicht möglich, und die Pflicht, die Rechtfertigung bei Rasse und Ethnie „as strictly as possible“ zu prüfen: Das Modell kennt für die ethnische Herkunft nur `Massstab.besondersSchwerwiegend`; ein eigener, noch strengerer Maßstab ist nicht modelliert (Frage an die Projektleitung, ob er dazukommen soll).
* Die Lehre des EGMR zu den Merkmalen im Einzelnen (unterschiedlich strenge Maßstäbe je Merkmal, „Status“ als persönliches Merkmal), mittelbare
  Diskriminierung, Beweislast, positive Maßnahmen. Protokoll Nr. 12 (allgemeines Diskriminierungsverbot): im RIS nicht gefunden, ob Österreich
  es ratifiziert hat, ist nicht geprüft.
* Das Verhältnis zu Art 7 B-VG und zum BVG gegen rassische Diskriminierung steht in `BVG/Gleichheit.lean` (dort ist Art 14 die
  Schranke der Staatsbürger-Vorrechte).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Diskriminierung

open Grundlagen.Wertung

/-- Die in Art 14 EMRK ausdrücklich genannten Merkmale (geschlossene Aufzählung des Wortlauts „im Geschlecht, in der Rasse, Hautfarbe,
    Sprache, Religion, in den politischen oder sonstigen Anschauungen, in nationaler oder sozialer Herkunft, in der Zugehörigkeit zu einer
    nationalen Minderheit, im Vermögen, in der Geburt“). Der „sonstige Status“ steht in `Anknuepfung.sonstigerStatus`. -/
inductive Merkmal where
  | geschlecht
  | rasse
  | hautfarbe
  | sprache
  | religion
  | politischeAnschauung
  | sonstigeAnschauung
  | nationaleHerkunft
  | sozialeHerkunft
  | nationaleMinderheit
  | vermoegen
  | geburt
  deriving DecidableEq, Repr

/-- Woran die Differenzierung anknüpft: an ein genanntes Merkmal oder an ein anderes Merkmal, dessen Statuseigenschaft eine Wertung ist.
    Art 14 ist offen formuliert („insbesondere“, „oder im sonstigen Status“): Ein Merkmal außerhalb der Liste ist nicht „erlaubt“, sondern
    es hängt an der Wertung, ob es ein „Status“ ist. -/
inductive Anknuepfung where
  /-- Ein in Art 14 genanntes Merkmal. -/
  | genannt (m : Merkmal)
  /-- Die sexuelle Orientierung: nicht im Wortlaut des Art 14 genannt, aber nach dem VfGH ein Merkmal, bei dem „besonders schwerwiegende Gründe“ vorliegen müssen, um die
      Differenzierung nicht als Verletzung des Art 14 EMRK zu erweisen (G230/2021: „eine am Geschlecht oder an der sexuellen Orientierung anknüpfende Differenzierung“). Eigene Anknüpfung
      statt `Merkmal`, weil `Merkmal` die geschlossene Aufzählung des Wortlauts ist. -/
  | sexuelleOrientierung
  /-- Die ethnische Herkunft: nicht im Wortlaut des Art 14 genannt, aber nach dem EGMR eine Form der Rassendiskriminierung („Discrimination on account of a person’s ethnic origin is a form of racial discrimination“, Nr. 27996/06 und 34836/06, Rn 43; ebenso
      Nr. 55762/00 und 55974/00, Rn 56) und so vom VfGH verstanden (E2977/2021). Eigene Anknüpfung statt `Merkmal`, weil `Merkmal` die geschlossene Aufzählung des Wortlauts ist; Status und Maßstab wie die „Rasse“. -/
  | ethnischeHerkunft
  /-- Ein nicht genanntes Merkmal; die Wertung sagt, ob es ein „sonstiger Status“ im Sinn des Art 14 ist. -/
  | sonstigerStatus (istStatus : Wertung)
  deriving DecidableEq, Repr

/-- Die Statuseigenschaft der Anknüpfung: ein genanntes Merkmal, die sexuelle Orientierung (G230/2021) und die ethnische Herkunft (EGMR) sind ein Status (`ja`), sonst entscheidet die Wertung. -/
def Anknuepfung.statusWertung : Anknuepfung → Wertung
  | .genannt _ => .ja
  | .sexuelleOrientierung => .ja
  | .ethnischeHerkunft => .ja
  | .sonstigerStatus w => w

/-- Maßstab der Rechtfertigung. -/
inductive Massstab where
  /-- „Nur besonders schwerwiegende Gründe“ (VfGH G230/2021 für die Merkmale des Art 7 Abs 1 Satz 2 B-VG und des Art 14 EMRK sowie für die Differenzierung nach dem Geschlecht oder der sexuellen Orientierung bei Art 14 EMRK). -/
  | besondersSchwerwiegend
  /-- Der Maßstab ist für diese Anknüpfung nicht gelesen (nicht genanntes Merkmal). -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Der Maßstab nach der Anknüpfung: besonders schwerwiegende Gründe für die genannten Merkmale, die sexuelle Orientierung (G230/2021) und die ethnische Herkunft (wie die Rasse), sonst ungeklärt. -/
def Anknuepfung.massstab : Anknuepfung → Massstab
  | .genannt _ => .besondersSchwerwiegend
  | .sexuelleOrientierung => .besondersSchwerwiegend
  | .ethnischeHerkunft => .besondersSchwerwiegend
  | .sonstigerStatus _ => .ungeklaert

/-- Ein Sachverhalt für Art 14 EMRK. -/
structure Sachverhalt where
  /-- Ist der „Genuß“ eines Konventionsrechts betroffen (Anwendungsbereich eines Rechts der Konvention, etwa Art 8 EMRK)? -/
  konventionsrecht : Wertung := .offen
  /-- Woran die Differenzierung anknüpft. Keine Voreinstellung: Wer sie nicht kennt, gibt `sonstigerStatus .offen` an. -/
  anknuepfung : Anknuepfung
  /-- Unterscheidet die Maßnahme zwischen Personen (Tatsache, vom Aufrufer dem Fall entnommen)? -/
  differenziert : Bool
  /-- Befinden sich die Gruppen in vergleichbaren Lagen (Vergleichsgruppe; „im Wesentlichen vergleichbaren Lebenssituationen“, E4248/2017)? -/
  vergleichbar : Wertung := .offen
  /-- Ist die Differenzierung gerechtfertigt (bei genannten Merkmalen: durch besonders schwerwiegende Gründe)? -/
  rechtfertigung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Stufen der Prüfung. -/
inductive Stufe where
  | konventionsrecht
  | status
  | vergleichbarkeit
  | rechtfertigung
  deriving DecidableEq, Repr

/-- Warum Art 14 nicht einschlägig ist. -/
inductive KeinFall where
  /-- Kein Konventionsrecht betroffen. -/
  | keinKonventionsrecht
  /-- Das Merkmal ist kein „Status“. -/
  | keinStatus
  /-- Es wird nicht unterschieden. -/
  | keineDifferenzierung
  /-- Die Gruppen sind nicht vergleichbar. -/
  | nichtVergleichbar
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach Art 14 EMRK. -/
inductive Ergebnis where
  /-- Art 14 ist nicht einschlägig; das heißt weder „verboten“ noch „erlaubt“ (andere Normen bleiben). -/
  | nichtBetroffen (grund : KeinFall)
  /-- Benachteiligung ohne ausreichende Rechtfertigung: verboten. -/
  | verboten
  /-- Die Differenzierung ist gerechtfertigt (nach dem genannten Maßstab); die Rechtfertigung ist die bejahte Wertung. -/
  | erlaubt (massstab : Massstab)
  /-- Nicht entschieden; die Stufe, an der es hängt. Weder „verboten“ noch „erlaubt“. -/
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- Kern der Prüfung: die Wertungen (Konventionsrecht `k`, Status `st`, Vergleichbarkeit `v`, Rechtfertigung `r`), die Tatsache `d`
    (Differenzierung) und der Maßstab `m` der Anknüpfung. Getrennt von `pruefe`, damit die Monotonie über wenige Größen bewiesen werden kann. -/
def kern (k st v r : Wertung) (d : Bool) (m : Massstab) : Ergebnis :=
  if k = .nein then .nichtBetroffen .keinKonventionsrecht
  else if st = .nein then .nichtBetroffen .keinStatus
  else if d = false then .nichtBetroffen .keineDifferenzierung
  else if v = .nein then .nichtBetroffen .nichtVergleichbar
  else if k = .offen then .offen .konventionsrecht
  else if st = .offen then .offen .status
  else if v = .offen then .offen .vergleichbarkeit
  else match r with
    | .ja => .erlaubt m
    | .nein => .verboten
    | .offen => .offen .rechtfertigung

/-- Art 14 EMRK. **Reihenfolge:** Ein feststehendes `nein` einer Stufe (kein Konventionsrecht, kein Status, keine Differenzierung, nicht
    vergleichbar) macht Art 14 unanwendbar, auch wenn andere Stufen offen sind. Sonst ist das Ergebnis offen an der ersten offenen Stufe
    (Konventionsrecht, Status, Vergleichbarkeit). Erst wenn alle Anwendungsvoraussetzungen `ja` sind, entscheidet die Rechtfertigung (`ja`: erlaubt
    mit dem Maßstab der Anknüpfung; `nein`: verboten; `offen`: offen). Bei entschiedenen Wertungen gibt es nie `offen`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  kern s.konventionsrecht s.anknuepfung.statusWertung s.vergleichbar s.rechtfertigung s.differenziert s.anknuepfung.massstab

/-! ## Sätze -/

/-- Ein Beispielsachverhalt: Art 8 EMRK betroffen, Unterscheidung nach dem Geschlecht, vergleichbare Lagen (alle Wertungen entschieden, die
    Rechtfertigung noch nicht). -/
def beispiel : Sachverhalt :=
  { konventionsrecht := .ja, anknuepfung := .genannt .geschlecht, differenziert := true, vergleichbar := .ja }

/-- **Akzessorietät (Wortlaut „Genuß der in der vorliegenden Konvention festgelegten Rechte und Freiheiten“):** Ist kein Konventionsrecht
    betroffen (`nein`), ist Art 14 nicht einschlägig, was auch immer sonst feststeht oder offen ist. -/
theorem ohne_konventionsrecht_nichtBetroffen (s : Sachverhalt) (h : s.konventionsrecht = .nein) :
    pruefe s = .nichtBetroffen .keinKonventionsrecht := by
  simp [pruefe, kern, h]

/-- **Erlaubt nur mit Rechtfertigung:** Ein Ergebnis `erlaubt` gibt es nur, wenn die Rechtfertigung bejaht ist; nicht aus einem fehlenden oder
    unbekannten Merkmal, nicht aus einer offenen Wertung. -/
theorem erlaubt_nur_mit_rechtfertigung (s : Sachverhalt) (m : Massstab) (h : pruefe s = .erlaubt m) :
    s.rechtfertigung = .ja := by
  obtain ⟨k, a, d, v, r⟩ := s
  simp only [pruefe] at h ⊢
  generalize a.statusWertung = st at h
  generalize a.massstab = ms at h
  cases k <;> cases st <;> cases v <;> cases r <;> cases d <;> simp_all [kern]

/-- **Die offene Liste verhält sich wie die geschlossene:** Ist ein nicht genanntes Merkmal ein „Status“ (`ja`), kommt dasselbe Ergebnis heraus
    wie bei einem genannten Merkmal, bis auf den Maßstab bei `erlaubt`. Es gibt also keine Lücke, durch die ein Merkmal „nicht in der Liste“
    zu einem anderen Ausgang führt als ein genanntes. -/
theorem sonstiger_status_wie_genannt (s : Sachverhalt) (m : Merkmal) :
    (pruefe { s with anknuepfung := .sonstigerStatus .ja } = .verboten ↔ pruefe { s with anknuepfung := .genannt m } = .verboten) ∧
    (∀ st, pruefe { s with anknuepfung := .sonstigerStatus .ja } = .offen st ↔
      pruefe { s with anknuepfung := .genannt m } = .offen st) ∧
    (∀ g, pruefe { s with anknuepfung := .sonstigerStatus .ja } = .nichtBetroffen g ↔
      pruefe { s with anknuepfung := .genannt m } = .nichtBetroffen g) := by
  obtain ⟨k, a, d, v, r⟩ := s
  simp only [pruefe, Anknuepfung.statusWertung, Anknuepfung.massstab]
  refine ⟨?_, fun st => ?_, fun g => ?_⟩ <;>
    cases k <;> cases v <;> cases r <;> cases d <;> simp [kern]

/-- **Die sexuelle Orientierung verhält sich wie ein genanntes Merkmal (VfGH G230/2021):** Sie ist ein Status und hat den strengen Maßstab; das Ergebnis ist bei jedem Sachverhalt
    dasselbe wie beim Geschlecht. Das ist die Änderung gegenüber dem Stand vom 10. 12. 2026, in dem sie als `sonstigerStatus .offen` mit `ungeklaert` geführt wurde. -/
theorem sexuelle_orientierung_wie_genannt (s : Sachverhalt) :
    pruefe { s with anknuepfung := .sexuelleOrientierung } = pruefe { s with anknuepfung := .genannt .geschlecht } := by
  obtain ⟨k, a, d, v, r⟩ := s
  simp [pruefe, Anknuepfung.statusWertung, Anknuepfung.massstab]

/-- Die sexuelle Orientierung an den Grenzen: bejahte Rechtfertigung ist `erlaubt` mit dem strengen Maßstab, verneinte `verboten`, offene `offen`; ohne Konventionsrecht `nichtBetroffen`;
    ohne Differenzierung `nichtBetroffen`; offenes Konventionsrecht oder offene Vergleichbarkeit `offen` (nie `offen .status`, denn der Status steht fest). -/
theorem sexuelle_orientierung_erlaubt_streng :
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, rechtfertigung := .nein } = .verboten ∧
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, rechtfertigung := .offen } = .offen .rechtfertigung ∧
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, konventionsrecht := .nein } = .nichtBetroffen .keinKonventionsrecht ∧
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, differenziert := false } = .nichtBetroffen .keineDifferenzierung ∧
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, konventionsrecht := .offen } = .offen .konventionsrecht ∧
    pruefe { beispiel with anknuepfung := .sexuelleOrientierung, vergleichbar := .offen } = .offen .vergleichbarkeit := by
  decide

/-- **Die ethnische Herkunft verhält sich wie die „Rasse“ (EGMR, VfGH E2977/2021):** Sie ist ein Status und hat den strengen Maßstab; das Ergebnis ist bei jedem Sachverhalt dasselbe wie bei der Rasse. -/
theorem ethnische_herkunft_wie_rasse (s : Sachverhalt) :
    pruefe { s with anknuepfung := .ethnischeHerkunft } = pruefe { s with anknuepfung := .genannt .rasse } := by
  obtain ⟨k, a, d, v, r⟩ := s
  simp [pruefe, Anknuepfung.statusWertung, Anknuepfung.massstab]

/-- Die ethnische Herkunft an den Grenzen: bejahte Rechtfertigung ist `erlaubt` mit dem strengen Maßstab, verneinte `verboten`, offene `offen`; ohne Konventionsrecht `nichtBetroffen`; ohne Differenzierung `nichtBetroffen`;
    offenes Konventionsrecht oder offene Vergleichbarkeit `offen` (nie `offen .status`, denn der Status steht fest). Die Strenge der Rn 44 des EGMR (keine Rechtfertigung bei ausschließlicher oder entscheidender Anknüpfung) liegt in der Wertung `rechtfertigung`,
    die der Aufrufer setzt, nicht im Modell. -/
theorem ethnische_herkunft_erlaubt_streng :
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, rechtfertigung := .nein } = .verboten ∧
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, rechtfertigung := .offen } = .offen .rechtfertigung ∧
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, konventionsrecht := .nein } = .nichtBetroffen .keinKonventionsrecht ∧
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, differenziert := false } = .nichtBetroffen .keineDifferenzierung ∧
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, konventionsrecht := .offen } = .offen .konventionsrecht ∧
    pruefe { beispiel with anknuepfung := .ethnischeHerkunft, vergleichbar := .offen } = .offen .vergleichbarkeit := by
  decide

/-- Nicht-Leerheit: `erlaubt` mit dem strengen Maßstab (genanntes Merkmal), mit dem ungeklärten (sonstiger Status), `verboten`, jede
    Unanwendbarkeit und jedes `offen` sind erreichbar. -/
example :
    pruefe { beispiel with rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend ∧
    pruefe { beispiel with anknuepfung := .sonstigerStatus .ja, rechtfertigung := .ja } = .erlaubt .ungeklaert ∧
    pruefe { beispiel with rechtfertigung := .nein } = .verboten ∧
    pruefe { beispiel with rechtfertigung := .offen } = .offen .rechtfertigung ∧
    pruefe { beispiel with konventionsrecht := .nein } = .nichtBetroffen .keinKonventionsrecht ∧
    pruefe { beispiel with anknuepfung := .sonstigerStatus .nein } = .nichtBetroffen .keinStatus ∧
    pruefe { beispiel with differenziert := false } = .nichtBetroffen .keineDifferenzierung ∧
    pruefe { beispiel with vergleichbar := .nein } = .nichtBetroffen .nichtVergleichbar ∧
    pruefe { beispiel with konventionsrecht := .offen } = .offen .konventionsrecht ∧
    pruefe { beispiel with anknuepfung := .sonstigerStatus .offen } = .offen .status ∧
    pruefe { beispiel with vergleichbar := .offen } = .offen .vergleichbarkeit := by
  decide

/-- Ein feststehendes `nein` schlägt eine offene Stufe: Ohne Differenzierung ist Art 14 nicht einschlägig, auch wenn das Konventionsrecht
    offen ist. -/
example : pruefe { beispiel with konventionsrecht := .offen, differenziert := false } = .nichtBetroffen .keineDifferenzierung := by
  decide

/-- **Nicht aus der Liste:** Ein nicht genanntes Merkmal mit offener Statuseigenschaft und offener Rechtfertigung ist offen, nie „erlaubt“;
    selbst mit bejahter Rechtfertigung bleibt die Statusfrage offen. -/
example :
    pruefe { beispiel with anknuepfung := .sonstigerStatus .offen, rechtfertigung := .offen } = .offen .status ∧
    pruefe { beispiel with anknuepfung := .sonstigerStatus .offen, rechtfertigung := .ja } = .offen .status := by
  decide

/-- Eine Verfeinerung der Wertungen eines Sachverhalts (die Tatsache `differenziert` ist gleich, jede Wertung bleibt oder wird entschieden). -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  Wertung.Verfeinert s.konventionsrecht s'.konventionsrecht ∧ s.differenziert = s'.differenziert ∧ Wertung.Verfeinert s.vergleichbar s'.vergleichbar ∧
  Wertung.Verfeinert s.rechtfertigung s'.rechtfertigung ∧
  (match s.anknuepfung, s'.anknuepfung with
   | .genannt m, .genannt m' => m = m'
   | .sexuelleOrientierung, .sexuelleOrientierung => True
   | .ethnischeHerkunft, .ethnischeHerkunft => True
   | .sonstigerStatus w, .sonstigerStatus w' => Wertung.Verfeinert w w'
   | _, _ => False)

/-- Gleich bis auf den Grund: Dasselbe Ergebnis, bei `nichtBetroffen` auch mit anderem Grund; `verboten` und `erlaubt` müssen übereinstimmen.
    `offen` ist hier nie gleich (die Voraussetzung der Sätze, dass das erste Ergebnis nicht `offen` ist, schließt es aus, und ein `offen` als zweites Ergebnis zählt nicht als gleich). -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  match e, e' with
  | .nichtBetroffen _, .nichtBetroffen _ => True
  | .verboten, .verboten => True
  | .erlaubt m, .erlaubt m' => m = m'
  | _, _ => False

/-- Monotonie des Kerns: Entscheidet man offene Wertungen, bleibt ein entschiedenes Ergebnis gleich (bis auf den Grund). -/
theorem kern_bestimmt_bleibt {k k' st st' v v' r r' : Wertung} {d : Bool} {m : Massstab}
    (hk : Wertung.Verfeinert k k') (hs : Wertung.Verfeinert st st') (hv : Wertung.Verfeinert v v') (hr : Wertung.Verfeinert r r')
    (hb : ∀ x, kern k st v r d m ≠ .offen x) : (kern k st v r d m).GleichBisAufGrund (kern k' st' v' r' d m) := by
  unfold Wertung.Verfeinert at hk hs hv hr
  cases k <;> cases k' <;> simp at hk <;> cases st <;> cases st' <;> simp at hs <;> cases v <;> cases v' <;> simp at hv <;>
    cases r <;> cases r' <;> simp at hr <;> cases d <;> simp_all [kern, Ergebnis.GleichBisAufGrund]

/-- **Monotonie (eine getroffene Entscheidung kippt nie):** Ist das Ergebnis bei offenen Wertungen schon entschieden (nicht `offen`),
    ergibt jede Entscheidung der offenen Wertungen dasselbe Ergebnis, bis auf den Grund einer Unanwendbarkeit. -/
theorem pruefe_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s') (hb : ∀ st, pruefe s ≠ .offen st) :
    (pruefe s).GleichBisAufGrund (pruefe s') := by
  obtain ⟨k, a, d, v, r⟩ := s
  obtain ⟨k', a', d', v', r'⟩ := s'
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  simp only at h1 h2 h3 h4 h5
  subst h2
  rcases a with m | _ | _ | w <;> rcases a' with m' | _ | _ | w' <;> simp only [] at h5
  · subst h5
    exact kern_bestimmt_bleibt h1 (Wertung.verfeinert_refl _) h3 h4 hb
  · exact kern_bestimmt_bleibt h1 (Wertung.verfeinert_refl _) h3 h4 hb
  · exact kern_bestimmt_bleibt h1 (Wertung.verfeinert_refl _) h3 h4 hb
  · exact kern_bestimmt_bleibt h1 h5 h3 h4 hb

end AustrianLawLean.EMRK.Diskriminierung
