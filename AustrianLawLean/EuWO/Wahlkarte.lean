import AustrianLawLean.BPraesWG.Briefwahl

/-!
# Europawahl: Wahlkarte und Briefwahl (§§ 26 bis 28, 46 EuWO)

Fassung: RIS, geltende Fassungen am 24. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 26 EuWO (`NOR40250916`): „(1) Wahlberechtigte, die voraussichtlich am Wahltag verhindert sein werden, ihre Stimme vor
der zuständigen Wahlbehörde abzugeben, etwa wegen Ortsabwesenheit, aus gesundheitlichen Gründen oder wegen
Aufenthalts im Ausland, haben Anspruch auf Ausstellung einer Wahlkarte.“ Abs 2 gibt den Anspruch auch Personen,
denen der Besuch des Wahllokals „infolge einer Einschränkung ihrer Mobilität“ oder wegen der Unterbringung in Haft
unmöglich ist und die eine besondere Wahlbehörde in Anspruch nehmen wollen, „sofern nicht die Ausübung des
Wahlrechts gemäß den §§ 58 oder 60 in Betracht kommt“.

§ 27 EuWO (`NOR40250917`): „(1) Die Ausstellung der Wahlkarte ist bei der Gemeinde, von der der Wahlberechtigte in das
Wählerverzeichnis eingetragen wurde, beginnend mit dem Tag der Wahlausschreibung schriftlich oder mündlich unter
Angabe des Grundes gemäß § 26 Abs. 1 durch den Wahlberechtigten zu beantragen.“ „Eine telefonische Beantragung ist
nicht zulässig. Der Antrag kann schriftlich bis spätestens am vierten Tag vor dem Wahltag gestellt werden. Mündlich
kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, gestellt werden. Ebenfalls bis zum
letztgenannten Zeitpunkt kann ein Antrag schriftlich gestellt werden, wenn eine persönliche Übergabe der Wahlkarte
an eine vom Antragsteller bevollmächtigte Person möglich ist.“ Und: „Rechtshandlungen eines Vertreters für einen
Wahlberechtigten, insbesondere eines Erwachsenenvertreters, im Zusammenhang mit der Beantragung der Ausstellung
einer Wahlkarte sind nicht zulässig.“ Abs 7: „Duplikate für abhanden gekommene Wahlkarten dürfen von der Gemeinde
nicht ausgefolgt werden. Unbrauchbar gewordene Wahlkarten, die noch nicht zugeklebt und bei denen die
eidesstattliche Erklärung noch nicht unterschrieben wurde, können an die Gemeinde retourniert werden. In diesem Fall
kann die Gemeinde nach Erhalt der Wahlkarte ein Duplikat ausstellen.“

§ 28 EuWO (`NOR40250918`): „(1) […] Bis zum neunundzwanzigsten Tag nach dem Wahltag haben die Gemeinden gegenüber jedem
im Wählerverzeichnis eingetragenen Wahlberechtigten auf mündliche oder schriftliche Anfrage Auskunft zu erteilen, ob
für ihn eine Wahlkarte ausgestellt worden ist.“

§ 46 EuWO (`NOR40250925`): „(3) Die Stimmabgabe im Weg der Briefwahl ist nichtig, wenn 1. die eidesstattliche Erklärung
auf der Wahlkarte nicht oder nachweislich nicht durch den Wahlberechtigten abgegeben wurde, 2. die Wahlkarte nicht
zugeklebt ist, 3. die Prüfung auf Unversehrtheit ergeben hat, dass die Wahlkarte derart beschädigt ist, dass ein
vorangegangenes missbräuchliches Entnehmen oder Zurücklegen des inliegenden Wahlkuverts nicht ausgeschlossen werden
kann, 4. die Daten des Wählers auf der Wahlkarte nicht erkennbar sind, 5. die Wahlkarte, außer im Fall des § 28
Abs. 6, nicht spätestens am Wahltag, 17.00 Uhr, bei einer Bezirkswahlbehörde eingelangt oder bis zu diesem
Zeitpunkt in einem Wahllokal abgegeben worden ist, 6. die Wahlkarte kein Wahlkuvert (§ 50 Abs. 1) enthält, 7. die
Wahlkarte nur ein anderes oder mehrere andere als das Wahlkuvert (§ 50 Abs. 1) enthält, 8. die Wahlkarte zwei oder
mehrere Wahlkuverts (§ 50 Abs. 1) enthält, 9. das Wahlkuvert, abgesehen vom Aufdruck gemäß § 50 Abs. 1,
beschriftet ist.“

Abs 2 desselben Paragraphen: „Wahlkarten, die bei einer Stimmabgabe im Ausland bei einer österreichischen
Vertretungsbehörde oder einer österreichischen Einheit bis zum sechsten Tag vor dem Wahltag, bei einer
Vertretungsbehörde außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz bis zum neunten Tag vor
dem Wahltag, einlangen, sind von der Vertretungsbehörde oder der österreichischen Einheit an die zuständige
Bezirkswahlbehörde weiterzuleiten.“

## Geltungsbeginn

§§ 26 bis 28 und 46 wurden mit dem Wahlrechtsänderungsgesetz 2023 geändert (§ 91 Abs 17, 1. Jänner 2024). `anspruch`,
`antragswegUndFrist`, `z5`, `nichtig`, `weiterleitung` und `auskunftsPflicht` liefern für Wahltage davor `none`; die früheren Fassungen sind nicht modelliert.
`besucherRechtzeitig`, `einschreiben` und `duplikat` sind Rechenschritte der heutigen Fassung ohne Datumsgrenze.

## Lesarten

* „bis spätestens am vierten Tag vor dem Wahltag“ zählt den vierten Tag mit; „bis spätestens am zweiten Tag vor
  dem Wahltag, 12.00 Uhr“ lässt 12.00 Uhr noch zu.
* § 84 Abs 2 (`NOR40137016`): „Die Tage des Postlaufes werden in die Frist eingerechnet.“ Maßgeblich ist bei einem schriftlichen
  Antrag der Tag, an dem er bei der Gemeinde einlangt (`tag`), nicht der Tag der Absendung (Lesart).
* Die Weiterleitung aus dem Ausland ist wie in `BPraesWG.Briefwahl.weiterleitung` gerechnet, das denselben Wortlaut
  für die Bundespräsidentenwahl modelliert. „Außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz“
  wird als außerhalb beider gelesen (wörtlich träfe die Neun-Tage-Regel jeden Ort,
  `BPraesWG.Briefwahl.woertlich_immer_ausserhalb`). Materialien zur EuWO nicht gelesen.
* Die Ausnahme „außer im Fall des § 28 Abs. 6“ liest das Modell so, dass eine bei der ausstellenden Gemeinde
  verwendete und dort hinterlegte Wahlkarte die Frist der Z 5 nicht braucht.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim VfGH (Norm „EuropawahlO“: 15 Treffer, 8 Entscheidungen) und beim VwGH (Norm
„EuWO“ und „EuropawahlO“: keine Treffer). Zur Briefwahl, noch zur
Fassung vor 2024:

* VfGH WI2/2014, 22. August 2014 (`ECLI:AT:VFGH:2014:WI2.2014`): »Die für eine Stimmabgabe mittels Briefwahl
  verwendeten Wahlkarten sind nach Einlangen bei der Bezirkswahlbehörde bis zur Auszählung amtlich unter Verschluss
  zu verwahren.«
* Ebendort: Die Stimmabgabe vor dem Wahltag (»early voting«) ist dem System der Briefwahl »immanent«; gegen die
  Briefwahlregelungen der EuWO bestanden keine unionsrechtlichen Bedenken.

Ein Rechtssatz zu den Antragsfristen oder zu den Nichtigkeitsgründen ist darunter nicht.

## Befunde

* Eine Wahlkarte ist nur dann frei von den Gründen Z 6 bis 8, wenn sie genau ein Wahlkuvert enthält
  (`kuverts_genau_eins`); andere Beilagen neben diesem einen Kuvert nennt Abs 3 nicht.
* Für die Briefwahl im Postweg genügt nicht die Absendung: Maßgeblich ist das Einlangen bis 17.00 Uhr am Wahltag
  (`z5_bezirk`).
* Ein mündlicher Antrag auf eine Wahlkarte ist zwei Tage vor dem Wahltag um 12.00 Uhr noch rechtzeitig, ein
  schriftlicher ohne persönliche Übergabe nur bis zum vierten Tag (`schriftlich_kuerzer`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 46 Abs 2 Satz 6 nennt „außerhalb des Europäischen Wirtschaftsraums oder außerhalb der Schweiz“; siehe Lesarten.

## Nicht modelliert

* @nicht-modelliert 10001436/p26/abs3: Verzicht auf den Besuch der besonderen Wahlbehörde, „rechtzeitig“ ohne Maß.
* @nicht-modelliert 10001436/p27/abs1/satz7: Antrag im Ausland über eine Vertretungsbehörde: weiterer Weg ohne eigene Frist.
* @nicht-modelliert 10001436/p27/abs1/satz8-9: Glaubhaftmachung der Identität: `antragswegUndFrist` prüft nur Weg und Zeit.
* @nicht-modelliert 10001436/p27/abs1/satz10-11: Überprüfungsbefugnisse der Gemeinde: Datenabgleich.
* @nicht-modelliert 10001436/p27/abs5/satz1: Einleitungssatz der Regeln zur Ausfolgung; die Folgen stehen in den Ziffern.
* @nicht-modelliert 10001436/p27/abs5/z1: Übernahmebestätigung bei persönlicher Ausfolgung: Vollzug.
* @nicht-modelliert 10001436/p27/abs5/z3: Übernahmebestätigung bei Boten an Pflegebedürftige: Vollzug.
* @nicht-modelliert 10001436/p27/abs5/z5: Ausfolgung durch Boten oder Vertretungsbehörde nach dem Zustellgesetz: Vollzug.
* @nicht-modelliert 10001436/p27/abs5/z6: Übernahmebestätigung bei Abholung: Vollzug.
* @nicht-modelliert 10001436/p27/abs5/z7: Verbot der Mitnahme durch den Boten: ohne Rechtsfolge im Modell.
* @nicht-modelliert 10001436/p27/abs7/satz4-5: Kennzeichnung und Aufbewahrung der unbrauchbaren Wahlkarte: Aktenführung.
* @nicht-modelliert 10001436/p28/abs1/satz1: Vermerk in der Datenverarbeitung: Vollzug.
* @nicht-modelliert 10001436/p28/abs1/satz3: Glaubhaftmachung der Identität bei der Anfrage: `auskunftsPflicht` prüft nur die Zeit.
* @nicht-modelliert 10001436/p46/abs2/satz8: Kostentragung des Bundes für den Postweg.
* @nicht-modelliert 10001436/p27/abs2: Verständigung der Auslandsösterreicher und amtswegige Übermittlung: ohne Frist in Tagen.
* @nicht-modelliert 10001436/p27/abs3: Form der Wahlkarte.
* @nicht-modelliert 10001436/p27/abs4: Inhalt der Sendung: Stimmzettel, Wahlkuvert, Beiblatt, Schablone.
* @nicht-modelliert 10001436/p27/abs6: Empfangsbestätigungen und Akten.
* @nicht-modelliert 10001436/p27/abs8: Abholung hinterlegter Sendungen bei der Post.
* @nicht-modelliert 10001436/p27/abs9: Mitteilung der Ablehnung „ehest möglich“.
* @nicht-modelliert 10001436/p28/abs2: Verständigung der Aufenthaltsgemeinde.
* @nicht-modelliert 10001436/p28/abs3: Veröffentlichung der Zahl der Wahlkarten und Löschung der Vermerke.
* @nicht-modelliert 10001436/p28/abs4: Verweis auf die §§ 46, 54 und 56.
* @nicht-modelliert 10001436/p28/abs5: Stimmabgabe bei der ausstellenden Behörde; wirkt nur über die Eingabe `hinterlegtGemeinde` auf § 46 Abs 3 Z 5.
* @nicht-modelliert 10001436/p28/abs6: Feststellung und Verwahrung bei der Gemeindewahlbehörde; wirkt nur über `hinterlegtGemeinde`.
* @nicht-modelliert 10001436/p28/abs7: Statusabfrage der Wahlkarte.
* @nicht-modelliert 10001436/p46/abs1: Wege der Ausübung (Wahllokal oder Übermittlung); die Folgen stehen in Abs 2 und 3.
* @nicht-modelliert 10001436/p46/abs2/satz1-5: Weg der Übermittlung (Post, Überbringer, Kosten); ohne Frist, die nicht schon in Abs 3 steht.
* @nicht-modelliert 10001436/p27/abs1/satz12: Inhalt des Ersuchens um den Besuch einer besonderen Wahlbehörde.
* @nicht-modelliert 10001436/p27/abs1/satz13: Behördliche Bestätigung bei öffentlichem Gewahrsam.
* @nicht-modelliert 10001436/p46/abs4: Erfassung und Verwahrung bei der Bezirkswahlbehörde.
* @nicht-modelliert 10001436/p46/abs5: Übermittlung an die Sprengelwahlbehörden.
* @nicht-modelliert 10001436/p46/abs6: Entgegennahme von 8 bis 17 Uhr bei der Bezirkswahlbehörde; die Grenze 17 Uhr steht in Z 5.
* Identitätsnachweis, Form der Wahlkarte, Ausfolgung und Versendung im Einzelnen (§ 27 Abs 1 Sätze 7 bis 11, Abs 2
  bis 6, 8, 9) außer der Einschreibpflicht (Abs 5 Z 2 und 4).
* Die Verwahrung, Erfassung und Vorsortierung bei den Wahlbehörden (§ 28 Abs 1 bis 6 außer der Auskunftsfrist).
* Die Stimmabgabe vor den besonderen Wahlbehörden (§§ 58 bis 60).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 26 bis 28, 46 EuWO | `schriftlich_kuerzer`, `kuverts_genau_eins`, `z5_bezirk`, `wahlkarte_antrag_grenzen`

namespace AustrianLawLean.EuWO.Wahlkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BPraesWG.Briefwahl (inkrafttreten bisSiebzehn siebzehnUhr Auslandsstelle Weiterleitung)

/-! ## Anspruch (§ 26) -/

/-- § 26 Abs 1: voraussichtliche Verhinderung am Wahltag.
    @key 10001436/p26/abs1
    § 26 Abs 2: Mobilität oder Haft und Wunsch nach der besonderen Wahlbehörde, soweit nicht §§ 58 oder 60 in
    Betracht kommen.
    @key 10001436/p26/abs2 -/
def anspruch (wahltag : Nat) (verhindert unmoeglichMobilitaetOderHaft willBesondereBehoerde ausuebung58oder60 : Bool) :
    Option Bool :=
  if wahltag < inkrafttreten then none
  else some (verhindert || (unmoeglichMobilitaetOderHaft && willBesondereBehoerde && !ausuebung58oder60))

/-- Abs 1 genügt allein; Abs 2 scheitert, wenn §§ 58 oder 60 in Betracht kommen oder keine besondere Wahlbehörde
    gewollt ist. -/
theorem wahlkarte_anspruch_faelle (w : Nat) (h : inkrafttreten ≤ w) :
    (∀ m b a : Bool, anspruch w true m b a = some true) ∧ (∀ m b : Bool, anspruch w false m b true = some false) ∧
    (∀ m a : Bool, anspruch w false m false a = some false) ∧ anspruch w false true true false = some true := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro m b a; simp [anspruch, h']
  · intro m b; simp [anspruch, h']
  · intro m a; simp [anspruch, h']
  · simp [anspruch, h']

example : anspruch (AVG.Fristen.tagNr 2024 6 9) true false false false = some true ∧
    anspruch (AVG.Fristen.tagNr 2019 5 26) true false false false = none := by decide

/-! ## Antrag (§ 27 Abs 1) -/

/-- Wie beantragt wird. -/
inductive Antragsweg where
  | schriftlich
  | muendlich
  | telefonisch
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Sind Weg und Zeitpunkt des Antrags zulässig? Grund, Identität und die weiteren Angaben prüft die
    Funktion nicht (`some true` heißt nicht, dass die Karte auszustellen ist). Zeiten als Tageszahl und Minuten nach
    Mitternacht.
    `persoenlicheUebergabeMoeglich`: eine persönliche Übergabe an eine bevollmächtigte Person ist möglich;
    `vertreter`: ein Vertreter stellt den Antrag. `none` für Wahltage vor 2024.
    @key 10001436/p27/abs1/satz1-6 -/
def antragswegUndFrist (wahltag ausschreibung tag minute : Nat) (weg : Antragsweg)
    (persoenlicheUebergabeMoeglich vertreter : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none
  else if vertreter || tag < ausschreibung then some false
  else some (match weg with
    | .telefonisch => false
    | .muendlich => tag + 2 < wahltag || (tag + 2 == wahltag && minute ≤ 12 * 60)
    | .schriftlich => tag + 4 ≤ wahltag ||
        (persoenlicheUebergabeMoeglich && (tag + 2 < wahltag || (tag + 2 == wahltag && minute ≤ 12 * 60))))

/-- Die Grenzen beidseitig, für jeden Wahltag ab 2024: mündlich am zweiten Tag um 12.00 ja, um 12.01 nein, am
    ersten Tag vorher nein; schriftlich am vierten Tag ja, am dritten nein; mit persönlicher Übergabe am zweiten
    Tag um 12.00 ja. -/
theorem wahlkarte_antrag_grenzen (w : Nat) (h : inkrafttreten ≤ w) (h9 : 9 ≤ w) :
    antragswegUndFrist w 0 (w - 2) 720 .muendlich false false = some true ∧
    antragswegUndFrist w 0 (w - 2) 721 .muendlich false false = some false ∧
    antragswegUndFrist w 0 (w - 1) 0 .muendlich true false = some false ∧
    antragswegUndFrist w 0 (w - 4) 1439 .schriftlich false false = some true ∧
    antragswegUndFrist w 0 (w - 3) 0 .schriftlich false false = some false ∧
    antragswegUndFrist w 0 (w - 2) 720 .schriftlich true false = some true ∧
    antragswegUndFrist w 0 (w - 2) 721 .schriftlich true false = some false ∧
    antragswegUndFrist w 0 (w - 9) 0 .telefonisch true false = some false ∧
    antragswegUndFrist w 0 (w - 9) 0 .schriftlich true true = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  have e2 : w - 2 + 2 = w := by omega
  have e1 : w - 1 + 2 = w + 1 := by omega
  have e3 : ¬ w - 3 + 4 ≤ w := by omega
  have e3' : w - 3 + 2 < w := by omega
  have e4 : w - 4 + 4 ≤ w := by omega
  have e2n : ¬ w - 2 + 4 ≤ w := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [antragswegUndFrist, h', e2, e1, e3, e4, e2n] <;> omega

/-- Vor der Ausschreibung ist kein Antrag zulässig. -/
theorem vor_ausschreibung (w a t m : Nat) (weg : Antragsweg) (p v : Bool) (hw : inkrafttreten ≤ w) (h : t < a) :
    antragswegUndFrist w a t m weg p v = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [antragswegUndFrist, h', h]

/-- Für jeden Tag: Was schriftlich ohne persönliche Übergabe rechtzeitig ist, ist es mündlich auch; umgekehrt nicht
    (dritter Tag vor dem Wahltag). -/
theorem schriftlich_kuerzer (w a t m : Nat) (hw : inkrafttreten ≤ w)
    (h : antragswegUndFrist w a t m .schriftlich false false = some true) :
    antragswegUndFrist w a t m .muendlich false false = some true := by
  have h' : ¬ w < inkrafttreten := by omega
  simp only [antragswegUndFrist, h', ite_false, Bool.false_or, Bool.false_and, Bool.or_false,
    decide_eq_true_eq] at h ⊢
  split at h
  · cases h
  · rename_i ha
    rw [ite_eq_right ha]
    simp only [Option.some.injEq, decide_eq_true_eq] at h
    have : t + 2 < w := by omega
    simp [this]

example : antragswegUndFrist (AVG.Fristen.tagNr 2024 6 9) 0 (AVG.Fristen.tagNr 2024 6 6) 600 .muendlich false false =
    some true := by decide
example : antragswegUndFrist (AVG.Fristen.tagNr 2024 6 9) 0 (AVG.Fristen.tagNr 2024 6 6) 600 .schriftlich false false =
    some false := by decide
example : antragswegUndFrist (AVG.Fristen.tagNr 2019 5 26) 0 (AVG.Fristen.tagNr 2019 5 20) 600 .muendlich false false =
    none := by decide

/-- § 27 Abs 1 letzter Satz: Das Ersuchen um den Besuch durch eine besondere Wahlbehörde kann bis zum zweiten Tag vor
    dem Wahltag, 12.00 Uhr, erfolgen.
    @key 10001436/p27/abs1/satz14 -/
def besucherRechtzeitig (wahltag tag minute : Nat) : Bool :=
  tag + 2 < wahltag || (tag + 2 == wahltag && minute ≤ 12 * 60)

example : besucherRechtzeitig 100 98 720 = true ∧ besucherRechtzeitig 100 98 721 = false ∧
    besucherRechtzeitig 100 97 1439 = true ∧ besucherRechtzeitig 100 99 0 = false := by decide

/-! ## Versendung und Duplikat (§ 27 Abs 5 Z 2 und 4, Abs 7) -/

/-- § 27 Abs 5 Z 2 und 4: Muss eine postalisch versendete Wahlkarte eingeschrieben geschickt werden?
    `behandlungOderPflege`: Person mit Behandlungs- oder Pflegebedarf in den Einrichtungen des § 58 Abs 1 (immer
    eingeschrieben und an sie selbst); sonst nicht, wenn mündlich beantragt, mit qualifizierter Signatur oder amtswegig.
    @key 10001436/p27/abs5/z2
    @key 10001436/p27/abs5/z4 -/
def einschreiben (behandlungOderPflege muendlich qualifizierteSignatur amtswegig : Bool) : Bool :=
  behandlungOderPflege || !(muendlich || qualifizierteSignatur || amtswegig)

/-- Pflegebedürftige in den Einrichtungen bekommen die Karte auch bei mündlichem Antrag eingeschrieben. -/
theorem einschreiben_faelle :
    (∀ m q a : Bool, einschreiben true m q a = true) ∧ einschreiben false true false false = false ∧
    einschreiben false false true false = false ∧ einschreiben false false false true = false ∧
    einschreiben false false false false = true := by
  refine ⟨fun _ _ _ => rfl, rfl, rfl, rfl, rfl⟩

/-- Was mit dem Wunsch nach einem Duplikat ist. -/
inductive Duplikat where
  /-- Kein Duplikat (abhanden gekommen). -/
  | nein
  /-- Die Gemeinde kann nach Rückgabe ein Duplikat ausstellen. -/
  | befugnis
  /-- § 27 Abs 7 sagt dazu nichts (unbrauchbar, aber zugeklebt oder unterschrieben). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 27 Abs 7. `abhanden`: verloren; sonst unbrauchbar geworden.
    @key 10001436/p27/abs7/satz1-3 -/
def duplikat (abhanden zugeklebt erklaerungUnterschrieben : Bool) : Duplikat :=
  if abhanden then .nein
  else if !zugeklebt && !erklaerungUnterschrieben then .befugnis
  else .nichtGeregelt

example : duplikat true false false = .nein ∧ duplikat false false false = .befugnis ∧
    duplikat false true false = .nichtGeregelt ∧ duplikat false false true = .nichtGeregelt := by decide

/-- § 28 Abs 1: die zeitliche Grenze der Auskunft, ob eine Wahlkarte ausgestellt wurde (bis zum 29. Tag nach dem
    Wahltag). Nicht geprüft: Eintragung im Wählerverzeichnis, Anfrage und Glaubhaftmachung der Identität; `some true`
    heißt nur, dass die Zeit nicht entgegensteht.
    @key 10001436/p28/abs1/satz2 -/
def auskunftsPflicht (wahltag tag : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none else some (decide (tag ≤ wahltag + 29))

theorem wahlkarte_auskunft_grenze (w : Nat) (h : inkrafttreten ≤ w) :
    auskunftsPflicht w (w + 29) = some true ∧ auskunftsPflicht w (w + 30) = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [auskunftsPflicht, h']

example : auskunftsPflicht (AVG.Fristen.tagNr 2024 6 9) (AVG.Fristen.tagNr 2024 7 8) = some true ∧
    auskunftsPflicht (AVG.Fristen.tagNr 2024 6 9) (AVG.Fristen.tagNr 2024 7 9) = some false ∧
    auskunftsPflicht (AVG.Fristen.tagNr 2019 5 26) 0 = none := by decide

/-! ## Briefwahl: Nichtigkeit (§ 46 Abs 3) -/

/-- Die Tatsachen zu einer Wahlkarte, die § 46 Abs 3 nennt. -/
structure Karte where
  /-- Z 1: die eidesstattliche Erklärung wurde abgegeben. -/
  erklaerung : Bool
  /-- Z 1: nachweislich nicht durch den Wahlberechtigten. -/
  nachweislichFremd : Bool
  /-- Z 2. -/
  zugeklebt : Bool
  /-- Z 3: ein missbräuchliches Entnehmen oder Zurücklegen ist wegen der Beschädigung nicht auszuschließen. -/
  beschaedigung : Wertung
  /-- Z 4. -/
  datenErkennbar : Bool
  /-- Zahl der Wahlkuverts in der Karte (Z 6, 8). -/
  wahlkuverts : Nat
  /-- Zahl anderer Kuverts in der Karte (Z 7). -/
  andere : Nat
  /-- Z 9: das Wahlkuvert ist außer dem Aufdruck beschriftet. -/
  kuvertBeschriftet : Bool

/-- Wie die verschlossene Karte abgegeben wurde (§ 46 Abs 2, Z 5). -/
inductive Eingang where
  /-- Bei einer Bezirkswahlbehörde eingelangt oder abgegeben. -/
  | bezirk (tag minute : Nat)
  /-- In einem Wahllokal abgegeben; `geoeffnet`: das Wahllokal war dann geöffnet. -/
  | wahllokal (tag minute : Nat) (geoeffnet : Bool)
  /-- Bei der ausstellenden Gemeinde verwendet und dort am Tag `tag` hinterlegt (§ 28 Abs 5 und 6). -/
  | hinterlegtGemeinde (tag : Nat)
  deriving DecidableEq, Repr

/-- § 46 Abs 3 Z 5: `.ja` heißt, der Nichtigkeitsgrund ist erfüllt. Offen bleiben die Abgabe bis 17.00 Uhr in
    einem Wahllokal, das nicht geöffnet war (Abs 2 verlangt die Öffnungszeiten, Z 5 nennt sie nicht), eine Abgabe
    in einem Wahllokal vor dem Wahltag und eine Hinterlegung nach dem zweiten Tag vor dem Wahltag (dann erfasst
    die Feststellung des § 28 Abs 6 die Karte nicht mehr). **Annahme:** Die Eingabe hat keine Uhrzeit; eine Hinterlegung am zweiten Tag vor dem
    Wahltag gilt als vor der Feststellung (nach 17.00 Uhr) erfolgt. `none` für Wahltage vor 2024.
    @key 10001436/p46/abs3/z5 -/
def z5 (wahltag : Nat) (e : Eingang) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else some (match e with
    | .bezirk tag minute => if bisSiebzehn wahltag tag minute then .nein else .ja
    | .wahllokal tag minute geoeffnet =>
        if !bisSiebzehn wahltag tag minute then .ja
        else if tag == wahltag && geoeffnet then .nein else .offen
    | .hinterlegtGemeinde tag => if tag + 2 ≤ wahltag then .nein else .offen)

/-- Die Grenze der Z 5 beidseitig, für jeden Wahltag ab 2024. -/
theorem z5_bezirk (w : Nat) (h : inkrafttreten ≤ w) :
    z5 w (.bezirk w 1020) = some .nein ∧ z5 w (.bezirk w 1021) = some .ja ∧
    z5 w (.bezirk (w + 1) 0) = some .ja ∧ z5 w (.hinterlegtGemeinde (w - 2)) = some .nein ∧
    z5 w (.hinterlegtGemeinde w) = some .offen := by
  have h' : ¬ w < inkrafttreten := by omega
  have h2 : w - 2 + 2 ≤ w := by
    have : 2 ≤ inkrafttreten := by decide
    omega
  have e : ¬ w + 1 < w := by omega
  have e' : (w + 1 == w) = false := by simp
  have e2 : ¬ w + 2 ≤ w := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [z5, h', h2, e2, bisSiebzehn, siebzehnUhr, e, e']

example : z5 (AVG.Fristen.tagNr 2024 6 9) (.wahllokal (AVG.Fristen.tagNr 2024 6 9) 900 true) = some .nein ∧
    z5 (AVG.Fristen.tagNr 2024 6 9) (.wahllokal (AVG.Fristen.tagNr 2024 6 9) 900 false) = some .offen ∧
    z5 (AVG.Fristen.tagNr 2024 6 9) (.wahllokal (AVG.Fristen.tagNr 2024 6 9) 1021 true) = some .ja ∧
    z5 (AVG.Fristen.tagNr 2019 5 26) (.bezirk 0 0) = none := by decide

/-- § 46 Abs 3 Z 1, 2, 4, 6 bis 9: die aus den Tatsachen feststehenden Gründe (Z 3 ist eine Wertung, Z 5 steht in
    `z5`).
    @key 10001436/p46/abs3/z1
    @key 10001436/p46/abs3/z2
    @key 10001436/p46/abs3/z4
    @key 10001436/p46/abs3/z6
    @key 10001436/p46/abs3/z7
    @key 10001436/p46/abs3/z8
    @key 10001436/p46/abs3/z9 -/
def gruende (k : Karte) : List Nat :=
  [(1, !k.erklaerung || k.nachweislichFremd), (2, !k.zugeklebt), (4, !k.datenErkennbar),
   (6, k.wahlkuverts == 0), (7, k.wahlkuverts == 0 && 1 ≤ k.andere), (8, 2 ≤ k.wahlkuverts),
   (9, k.kuvertBeschriftet)].filterMap fun (n, b) => if b then some n else none

/-- § 46 Abs 3: Ist die Stimmabgabe nichtig? Steht ein Grund fest, ja; sonst entscheiden Z 5 und die
    Beschädigung (Z 3).
    `none` für Wahltage vor 2024.
    @key 10001436/p46/abs3/satz1
    @key 10001436/p46/abs3/z3 -/
def nichtig (wahltag : Nat) (k : Karte) (e : Eingang) : Option Wertung :=
  match z5 wahltag e with
  | none => none
  | some spaet => some (if !(gruende k).isEmpty then .ja else spaet.oder k.beschaedigung)

/-- Eine Karte ohne jeden Mangel. -/
def musterKarte : Karte :=
  { erklaerung := true, nachweislichFremd := false, zugeklebt := true, beschaedigung := .nein,
    datenErkennbar := true, wahlkuverts := 1, andere := 0, kuvertBeschriftet := false }

/-- Jeder Grund kommt vor: ohne Mangel nichtig nein, dann je ein Mangel. -/
theorem wahlkarte_jeder_grund :
    gruende musterKarte = [] ∧
    gruende { musterKarte with erklaerung := false } = [1] ∧
    gruende { musterKarte with nachweislichFremd := true } = [1] ∧
    gruende { musterKarte with zugeklebt := false } = [2] ∧
    gruende { musterKarte with datenErkennbar := false } = [4] ∧
    gruende { musterKarte with wahlkuverts := 0 } = [6] ∧
    gruende { musterKarte with wahlkuverts := 0, andere := 2 } = [6, 7] ∧
    gruende { musterKarte with wahlkuverts := 2 } = [8] ∧
    gruende { musterKarte with andere := 1 } = [] ∧
    gruende { musterKarte with kuvertBeschriftet := true } = [9] := by decide

/-- Für jede Karte: Frei von den Gründen 6 und 8 ist sie genau dann, wenn sie genau ein Wahlkuvert enthält. -/
theorem kuverts_genau_eins (k : Karte) : 6 ∉ gruende k ∧ 8 ∉ gruende k ↔ k.wahlkuverts = 1 := by
  obtain ⟨e, f, z, b, d, n, a, s⟩ := k
  have h6 : 6 ∈ gruende ⟨e, f, z, b, d, n, a, s⟩ ↔ n = 0 := by
    cases e <;> cases f <;> cases z <;> cases d <;> cases s <;> simp [gruende, List.mem_filterMap]
  have h8 : 8 ∈ gruende ⟨e, f, z, b, d, n, a, s⟩ ↔ 2 ≤ n := by
    cases e <;> cases f <;> cases z <;> cases d <;> cases s <;> simp [gruende, List.mem_filterMap]
  rw [h6, h8]; show ¬ n = 0 ∧ ¬ 2 ≤ n ↔ n = 1
  omega

/-- Ohne Mangel und rechtzeitig: nicht nichtig; mit offener Beschädigung: offen; verspätet: nichtig, auch wenn die
    Beschädigung verneint ist. -/
theorem nichtig_faelle (w : Nat) (h : inkrafttreten ≤ w) :
    nichtig w musterKarte (.bezirk w 900) = some .nein ∧
    nichtig w { musterKarte with beschaedigung := .offen } (.bezirk w 900) = some .offen ∧
    nichtig w musterKarte (.bezirk (w + 1) 0) = some .ja := by
  have h' : ¬ w < inkrafttreten := by omega
  have e : ¬ w + 1 < w := by omega
  have e' : (w + 1 == w) = false := by simp
  have g : gruende musterKarte = [] := by decide
  have g' : gruende { musterKarte with beschaedigung := .offen } = [] := by decide
  refine ⟨?_, ?_, ?_⟩ <;> simp [nichtig, z5, h', bisSiebzehn, siebzehnUhr, e, e', g, g'] <;> rfl

/-- § 46 Abs 2: die Weiterleitung aus dem Ausland, derselbe Wortlaut wie bei der Bundespräsidentenwahl.
    **Annahme** (wie bei der Vorlage): Die Karte langt vor dem Wahltag bei der Stelle ein; spätere Eingänge prüft die Funktion nicht.
    @key 10001436/p46/abs2/satz6-7 -/
def weiterleitung (wahltag einlangTag : Nat) (stelle : Auslandsstelle) (gewaehrleistet : Wertung)
    (inKenntnisGesetzt : Bool) : Option Weiterleitung :=
  BPraesWG.Briefwahl.weiterleitung wahltag einlangTag stelle gewaehrleistet inKenntnisGesetzt

example : weiterleitung (AVG.Fristen.tagNr 2024 6 9) (AVG.Fristen.tagNr 2024 6 3) (.vertretung .ewr) .nein false =
    some .pflicht := by decide
example : weiterleitung (AVG.Fristen.tagNr 2024 6 9) (AVG.Fristen.tagNr 2024 6 3) (.vertretung .sonst) .nein false =
    some .ohneGrundlage := by decide

end AustrianLawLean.EuWO.Wahlkarte
