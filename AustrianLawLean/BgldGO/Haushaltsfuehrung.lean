import AustrianLawLean.BgldGO.Haushalt

/-!
# Burgenländische Gemeindeordnung 2003: Haushaltsführung ohne Voranschlag, Abweichungen, Anordnung, Darlehen und Haftungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, gelesen am 28. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LBG…`):

* **§ 68 Abs 1** (`LBG40021521`): „Jeder Gemeinderatspartei ist binnen drei Tagen nach Beginn der Auflagefrist eine Ausfertigung
  des Voranschlagsentwurfs kostenlos zuzusenden.“
* **§ 69** (`LBG40004173`): „Kann der Voranschlag nicht rechtzeitig beschlossen werden, so hat der Gemeinderat für das erste
  Viertel des kommenden Haushaltsjahres ein Voranschlagsprovisorium zu beschließen.“ „Solange ein solcher Beschluss des
  Gemeinderats nicht vorliegt, ist der Bürgermeister im ersten Viertel des kommenden Haushaltsjahres ermächtigt,“ die gesetzlichen
  Ausgaben und privatrechtlichen Verpflichtungen zu erfüllen „sowie die laufenden Ausgaben zu leisten, die bei sparsamster
  Verwaltung notwendig sind“, die Abgaben nach den Sätzen des Vorjahres und die sonstigen Einnahmen einzuheben und „zur
  Leistung der Ausgaben nach Z 1 einen Kassenkredit in Anspruch zu nehmen (§ 74).“ „Ist auch nach Ablauf des ersten Viertels des
  Haushaltsjahres vom Gemeinderat der Voranschlag noch nicht beschlossen, so ist für ein weiteres Vierteljahr Abs. 2 sinngemäß
  anzuwenden.“
* **§ 70 Abs 1, 2 und 4** (`LBG40021522`): „können innerhalb der Gruppe bedeckt werden, sofern die vorherige Zustimmung des
  Gemeinderats vorhanden ist.“ „In diesen Fällen ist jeweils ein Gemeinderatsbeschluss zu fassen.“ „Nicht finanzierungswirksame
  Erträge und Aufwendungen, die bei der Erstellung des Voranschlags noch nicht absehbar waren, können in der jeweils sachlich
  gerechtfertigten Höhe ohne die Erstellung eines Nachtragsvoranschlags verrechnet werden.“
* **§ 71** (`LBG40021523`): „Er kann jedoch unter seiner Verantwortung einem Mitglied des Gemeindevorstands, dem Ortsvorsteher
  (§ 32) oder einem Bediensteten ein bestimmtes Anordnungsrecht schriftlich übertragen, ausgenommen Personen, die bei der Führung
  der Kassen- oder Rechnungsgeschäfte der Gemeinde oder bei Gebarungsüberprüfungen mitzuwirken haben. Zahlungen, die den
  Bürgermeister betreffen, ordnet der Vizebürgermeister an.“ „Über die veranschlagten Beträge darf nur bis zum Ablauf des
  Rechnungsjahres verfügt werden.“
* **§ 72** (`LBG40028817`): „Darlehen dürfen, ausgenommen des Abs. 1a, nur für Auszahlungen der investiven Gebarung des
  Finanzierungsvoranschlags für im Nachweis der Investitionstätigkeit dargestellte Projekte aufgenommen werden, wenn eine
  anderweitige Bedeckung fehlt und die Verzinsung und Tilgung des aufzunehmenden Darlehens die Erfüllung der der Gemeinde
  obliegenden gesetzlichen Aufgaben und der privatrechtlichen Verpflichtungen nicht gefährdet.“ Nach Abs 1a dürfen in der
  Haushaltskonsolidierung Darlehen „auch für Auszahlungen der operativen Gebarung des Finanzierungsvoranschlags aufgenommen
  werden“. Nach Abs 2 nur, wenn sie den Grundsätzen der Haushaltskoordinierung entsprechen und „die Prüfung aller anderen
  Finanzierungsmöglichkeiten sie unumgänglich erscheinen lässt.“ Nach Abs 3 für eine wirtschaftliche Unternehmung, die als
  marktbestimmter Betrieb geführt werden könnte, „nur aufgenommen werden, wenn die Gemeinde für diesen Zweck einen
  marktbestimmten Betrieb einrichtet.“ Nach Abs 4 sind bei Rückzahlung auf einmal „die Mittel zur Tilgung in einer
  Tilgungsrücklage anzusammeln.“
* **§ 73** (`LBG40021525`): „wenn hiefür ein besonderes Interesse der Gemeinde gegeben ist und der Schuldner den Nachweis
  erbringt, dass eine ordnungsgemäße Verzinsung und Tilgung gesichert ist.“ „Die Gemeinde darf Haftungen nur übernehmen, wenn
  sie befristet sind und der Betrag für den gehaftet wird, ziffernmäßig bestimmt ist.“

## Geltungsbeginn

§§ 68, 70, 71 und 73 in der modellierten Fassung ab dem 1. Jänner 2020 (LGBl. Nr. 72/2019). § 72 antwortet erst ab dem
1. Jänner 2023, weil der bis dahin befristet geltende Abs 5 nicht gelesen ist; Abs 1a gilt seit dem 12. Dezember 2025 (LGBl.
Nr. 97/2025; Abs 1 verlangte vorher für jedes Darlehen ein investives Projekt), § 69 seit dem 13. August 2003. Vor
diesen Tagen antwortet das Modell mit `none`. § 97 Abs 6 (Voranschlag 2020) und Abs 7 (Maßnahmen, die 2019 betreffen: alte
Fassung) führen dazu, dass `ermaechtigt` erst für Haushaltsjahre ab 2020 antwortet.

Frühere Fassungen: § 70 bis 31. Dezember 2019 (`LBG40010442`) verlangte für jede überplanmäßige Ausgabe die vorherige
Zustimmung, § 72 vor dem 12. Dezember 2025 (`LBG40024557`) kannte keinen Abs 1a, § 73 bis 31. Dezember 2019 (`LBG40018445`)
hatte einen Abs 3 (Verordnung zum Stabilitätspakt).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS-Suche): VwGH ‚Gemeindeordnung Voranschlag Bürgermeister‘ (16 Treffer), VwGH
‚Gemeindehaushalt Darlehen Haftung‘ (0), VfGH ‚Gemeindeordnung Gemeindehaushalt‘ (8), OGH ‚Gemeindeordnung Haftung
Gemeinde‘ (37). In den Trefferlisten ist keine Entscheidung zu §§ 68 bis 73 gefunden worden; die Volltexte wurden nicht alle
gelesen. Eine Abfrage nach der Norm (Justiz, VwGH, VfGH, LVwG) ergab je Bestimmung 0 Treffer; das sagt wenig, weil das Suchfeld die
Landesnorm in der abgefragten Schreibweise nicht zu erkennen scheint.

## Lesarten

* **Ermächtigung in § 69 Abs 2 und § 74 Kassenkredit.** Der Bürgermeister nimmt den Kassenkredit nur „zur Leistung der Ausgaben
  nach Z 1“ in Anspruch; die Höhe prüft `BgldGO.Haushalt.kassenkreditGrenzeEingehalten`.
* **Was die Liste nicht nennt** (etwa neue Vorhaben): § 69 sagt nicht „ausschließlich“; das Modell gibt `offen`, nicht „nein“.
* **Zweites Vierteljahr (§ 69 Abs 3).** „Abs. 2 sinngemäß“: Die Ermächtigung gilt, solange der Voranschlag noch nicht
  beschlossen ist; ob ein Provisorium für das erste Viertel im zweiten noch wirkt, sagt der Text nicht (`offen`).
* **Nach dem 30. Juni** regelt § 69 nichts (`none`).
* **§ 73 Abs 1 und 2:** Abs 2 nennt Haftungen; für bloße Darlehen gelten Befristung und Betrag nicht.

## Befunde

* **Ein Provisorium ersetzt die Ermächtigung des Bürgermeisters im ersten Viertel (`mit_provisorium_keine_ermaechtigung`).**
* **Ein Darlehen für laufende Ausgaben gibt es nur in der Konsolidierung (`operativ_ohne_konsolidierung_ausgeschlossen`).**
* **Ein Darlehen an Dritte oder eine Haftung ohne besonderes Interesse ist ausgeschlossen, auch mit gesichertem Schuldendienst
  (`haftung_ohne_interesse_ausgeschlossen`).**

## Nicht modelliert

* § 68 Abs 1 (Auflage, Einwendungen), Abs 2, 3 und 5 (Inhalt der Beschlüsse, Stabilitätspakt, elektronische Übermittlung).
* § 69 Abs 3 Satz 2 (unverzügliche Mitteilung an die Aufsichtsbehörde).
* § 70 Abs 4 Satz 1 (Abs 3 gilt sinngemäß für finanzierungswirksame Erträge und Aufwendungen).
* § 70 Abs 3 steht in `BgldGO.Haushalt.nachtragPflichtAbs3`, Abs 5 (Verweis auf §§ 67 und 68) ist nicht eigens gerechnet.
* § 72 Abs 1a Satz 2 steht in `BgldGO.Haushalt.fuenfjahresgrenzeEingehalten`; Satz 3 (Konsolidierungskonzept) nennt keine Folge.
  § 72 Abs 5 war bis 31. Dezember 2022 befristet.
* § 73 Abs 2 Satz 2 (Ausgliederungen).
* § 69 Abs 1 (Pflicht zum Provisorium, sobald der Voranschlag nicht rechtzeitig beschlossen werden kann) und § 72 Abs 4
  (Tilgungsrücklage bei Rückzahlung auf einmal): die Pflicht folgt unmittelbar aus der Tatsache, ohne eigene Funktion.
* Die Ausnahmen des § 87 (Genehmigung der Landesregierung): `BgldGO.Haushalt.noetig`.
-/

-- Modultabelle: §§ 68 bis 73 Bgld. GemO 2003 (Burgenland): Provisorium, Nachtrag, Anordnung, Darlehen, Haftungen | `mit_provisorium_keine_ermaechtigung`, `operativ_ohne_konsolidierung_ausgeschlossen`

namespace AustrianLawLean.BgldGO.Haushaltsfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 68 Abs 1: Ausfertigung an die Gemeinderatsparteien -/

/-- § 68 Abs 1: Zusendung „binnen drei Tagen nach Beginn der Auflagefrist“; `none` vor 2020. -/
def parteiAusfertigungRechtzeitig (auflagebeginn zugesendet stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag (binnenTagen auflagebeginn zugesendet 3)

/-- Beispiel: Auflage ab Montag, 1. März 2027: Donnerstag, 4. März, ist rechtzeitig, Freitag nicht. -/
example : parteiAusfertigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    parteiAusfertigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    parteiAusfertigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ ⟨2019, 3, 1⟩ = none := by decide +kernel

/-! ## § 69: Voranschlagsprovisorium und Ermächtigung des Bürgermeisters -/

/-- Was der Bürgermeister ohne Voranschlag tun will (§ 69 Abs 2 Z 1 bis 3). -/
inductive Handlung where
  /-- Z 1: gesetzliche Ausgabe oder privatrechtliche Verpflichtung. -/
  | pflichtausgabe
  /-- Z 1: laufende Ausgabe; `notwendig`: bei sparsamster Verwaltung notwendig. -/
  | laufendeAusgabe (notwendig : Wertung)
  /-- Z 2: Abgabe nach dem Satz des Vorjahres; `andersBestimmt`: ein Gesetz bestimmt anderes. -/
  | abgabe (satzDesVorjahres : Bool) (andersBestimmt : Wertung)
  /-- Z 2: sonstige Einnahme der Gemeinde. -/
  | sonstigeEinnahme (andersBestimmt : Wertung)
  /-- Z 3: Kassenkredit; `fuerZ1`: zur Leistung der Ausgaben nach Z 1. -/
  | kassenkredit (fuerZ1 : Bool)
  /-- Etwas, das § 69 Abs 2 nicht nennt, etwa ein neues Vorhaben. -/
  | anderes

/-- § 69 Abs 2 Z 1 bis 3: deckt die Liste die Handlung? Nie `nein`: § 69 sagt nicht „ausschließlich“. -/
def deckt : Handlung → Wertung
  | .pflichtausgabe => .ja
  | .laufendeAusgabe n => if n = .ja then .ja else .offen
  | .abgabe v a => if v && a = .nein then .ja else .offen
  | .sonstigeEinnahme a => if a = .nein then .ja else .offen
  | .kassenkredit z => if z then .ja else .offen
  | .anderes => .offen

/-- Die Lage im Haushaltsjahr. -/
structure Lage where
  /-- Haushaltsjahr. -/
  jahr : Nat
  /-- Ist der Voranschlag beschlossen? -/
  voranschlagBeschlossen : Bool
  /-- Ist am Tag, für den gefragt wird, ein Provisorium des Gemeinderats für das erste Viertel beschlossen (Abs 1)? -/
  provisoriumBeschlossen : Bool

/-- § 69 Abs 2 und 3: Ist der Bürgermeister am Tag `tag` zu der Handlung ermächtigt? `none`: § 69 sagt dazu nichts (Voranschlag
beschlossen, Haushaltsjahr vor 2020 oder ein Tag außerhalb der beiden ersten Vierteljahre). Im ersten Viertel schließt ein
beschlossenes Provisorium die Ermächtigung aus („Solange ein solcher Beschluss des Gemeinderats nicht vorliegt“); im zweiten
ist seine Wirkung offen. `nein` heißt nur, dass keine Ermächtigung aus § 69 Abs 2 besteht, nicht, dass der Bürgermeister
nicht handeln darf: Das Provisorium selbst und andere Grundlagen (etwa für Pflichtausgaben) rechnet die Funktion nicht. -/
def ermaechtigt (l : Lage) (h : Handlung) (tag : Datum) : Option Wertung :=
  if l.jahr < 2020 || l.voranschlagBeschlossen || decide (tag.jahr ≠ l.jahr) then none
  else if tag.monat ≤ 3 then
    some (if l.provisoriumBeschlossen then .nein else deckt h)
  else if tag.monat ≤ 6 then
    some (if l.provisoriumBeschlossen then Wertung.und (deckt h) .offen else deckt h)
  else none

/-- Mit beschlossenem Provisorium hat der Bürgermeister im ersten Viertel keine Ermächtigung aus § 69 Abs 2. -/
theorem mit_provisorium_keine_ermaechtigung (j : Nat) (h : Handlung) (t : Datum) (hj : 2020 ≤ j) (ht : t.jahr = j)
    (hm : t.monat ≤ 3) : ermaechtigt ⟨j, false, true⟩ h t = some .nein := by
  unfold ermaechtigt
  have h1 : ¬j < 2020 := by omega
  simp [h1, ht, hm]

/-- Nach dem 30. Juni macht § 69 keine Aussage, auch ohne Voranschlag. -/
theorem nach_juni_nicht_geregelt (l : Lage) (h : Handlung) (t : Datum) (hm : 6 < t.monat) : ermaechtigt l h t = none := by
  unfold ermaechtigt
  have h3 : ¬t.monat ≤ 3 := by omega
  have h6 : ¬t.monat ≤ 6 := by omega
  simp [h3, h6]

/-- Beispiel: `mit_provisorium_keine_ermaechtigung` und `nach_juni_nicht_geregelt`. -/
example : ermaechtigt ⟨2027, false, true⟩ .pflichtausgabe ⟨2027, 2, 1⟩ = some .nein ∧
    ermaechtigt ⟨2027, false, false⟩ .pflichtausgabe ⟨2027, 7, 1⟩ = none :=
  ⟨mit_provisorium_keine_ermaechtigung 2027 _ _ (by omega) rfl (by decide), nach_juni_nicht_geregelt _ _ _ (by decide)⟩

/-- Beispiel: 2027 ohne Voranschlag und ohne Provisorium. Die Pflichtausgabe geht am 31. März und am 30. Juni, am 1. Juli sagt
das Gesetz nichts; ein Kassenkredit für etwas anderes als Z 1 ist nicht gedeckt (`offen`). -/
example : ermaechtigt ⟨2027, false, false⟩ .pflichtausgabe ⟨2027, 3, 31⟩ = some .ja ∧
    ermaechtigt ⟨2027, false, false⟩ .pflichtausgabe ⟨2027, 6, 30⟩ = some .ja ∧
    ermaechtigt ⟨2027, false, false⟩ .pflichtausgabe ⟨2027, 7, 1⟩ = none ∧
    ermaechtigt ⟨2027, false, false⟩ (.kassenkredit false) ⟨2027, 1, 15⟩ = some .offen ∧
    ermaechtigt ⟨2027, false, false⟩ (.kassenkredit true) ⟨2027, 1, 15⟩ = some .ja ∧
    ermaechtigt ⟨2027, false, false⟩ (.abgabe true .nein) ⟨2027, 1, 15⟩ = some .ja ∧
    ermaechtigt ⟨2027, false, false⟩ (.abgabe false .nein) ⟨2027, 1, 15⟩ = some .offen ∧
    ermaechtigt ⟨2027, false, false⟩ (.abgabe true .ja) ⟨2027, 1, 15⟩ = some .offen ∧
    ermaechtigt ⟨2027, false, false⟩ .anderes ⟨2027, 1, 15⟩ = some .offen ∧
    ermaechtigt ⟨2027, false, false⟩ (.laufendeAusgabe .nein) ⟨2027, 1, 15⟩ = some .offen ∧
    ermaechtigt ⟨2027, false, false⟩ (.laufendeAusgabe .ja) ⟨2027, 1, 15⟩ = some .ja ∧
    ermaechtigt ⟨2027, false, true⟩ .pflichtausgabe ⟨2027, 4, 1⟩ = some .offen ∧
    ermaechtigt ⟨2027, true, false⟩ .pflichtausgabe ⟨2027, 1, 15⟩ = none ∧
    ermaechtigt ⟨2027, false, false⟩ .pflichtausgabe ⟨2028, 1, 15⟩ = none ∧
    ermaechtigt ⟨2019, false, false⟩ .pflichtausgabe ⟨2019, 1, 15⟩ = none := by decide +kernel

/-! ## § 70 Abs 1, 2 und 4: Abweichungen vom Voranschlag -/

/-- Wie eine Überschreitung bedeckt werden soll. -/
inductive Bedeckung where
  /-- Abs 1: innerhalb der Gruppe. -/
  | innerhalbDerGruppe
  /-- Abs 2: Kreditübertragung, Mehreinzahlungen oder Mehrerträge im laufenden Haushaltsjahr. -/
  | uebertragungOderMehreinnahmen
  /-- Mehreinnahmen eines anderen Jahres oder ohne Grundlage in § 70. -/
  | andere

/-- § 70 Abs 1 und 2 (Eilfälle: § 71 Abs 4, `eilanordnungAusgeschlossen`): Ist die Bedeckung mangels Gemeinderatsbeschlusses ausgeschlossen? `nein` heißt nur, dass diese
Voraussetzung nicht fehlt. `vorherigeZustimmung`: die Zustimmung lag vor der Überschreitung vor (Abs 1),
`beschlossen`: ein Beschluss liegt vor (Abs 2). -/
def bedeckungAusgeschlossen (b : Bedeckung) (vorherigeZustimmung beschlossen : Bool) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (match b with
     | .innerhalbDerGruppe => Wertung.ofBool (!vorherigeZustimmung)
     | .uebertragungOderMehreinnahmen => Wertung.ofBool (!beschlossen)
     | .andere => .offen)

/-- § 70 Abs 4 Satz 2: Kann ein nicht finanzierungswirksamer Betrag ohne Nachtragsvoranschlag verrechnet werden?
`absehbar`: bei der Erstellung des Voranschlags schon absehbar; `sachlichGerechtfertigt`: die Höhe ist gerechtfertigt. `offen`,
wenn der Betrag finanzierungswirksam oder absehbar war (dann gilt nicht dieser Satz, sondern die allgemeine Regel). -/
def ohneNachtragVerrechenbar (finanzierungswirksam : Bool) (absehbar : Wertung) (sachlichGerechtfertigt : Wertung)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if finanzierungswirksam || decide (absehbar ≠ .nein) then .offen else sachlichGerechtfertigt)

/-- Beispiel. -/
example : bedeckungAusgeschlossen .innerhalbDerGruppe false true ⟨2027, 1, 1⟩ = some .ja ∧
    bedeckungAusgeschlossen .innerhalbDerGruppe true false ⟨2027, 1, 1⟩ = some .nein ∧
    bedeckungAusgeschlossen .uebertragungOderMehreinnahmen true false ⟨2027, 1, 1⟩ = some .ja ∧
    bedeckungAusgeschlossen .uebertragungOderMehreinnahmen false true ⟨2027, 1, 1⟩ = some .nein ∧
    bedeckungAusgeschlossen .andere true true ⟨2027, 1, 1⟩ = some .offen ∧
    bedeckungAusgeschlossen .innerhalbDerGruppe true true ⟨2019, 12, 31⟩ = none ∧
    ohneNachtragVerrechenbar false .nein .ja ⟨2027, 1, 1⟩ = some .ja ∧
    ohneNachtragVerrechenbar false .ja .ja ⟨2027, 1, 1⟩ = some .offen ∧
    ohneNachtragVerrechenbar false .nein .nein ⟨2027, 1, 1⟩ = some .nein ∧
    ohneNachtragVerrechenbar false .offen .ja ⟨2027, 1, 1⟩ = some .offen ∧
    ohneNachtragVerrechenbar true .nein .ja ⟨2027, 1, 1⟩ = some .offen ∧
    ohneNachtragVerrechenbar false .nein .ja ⟨2019, 1, 1⟩ = none := by decide +kernel

/-! ## § 71: Anordnungsrecht und Durchführung -/

/-- Wem der Bürgermeister ein Anordnungsrecht überträgt. -/
inductive Empfaenger where
  | vorstandsmitglied
  | ortsvorsteher
  | bediensteter
  | sonstige

/-- § 71 Abs 1 Satz 2: Ist die Übertragung ausgeschlossen? `kassenNaehe`: die Person führt Kassen- oder Rechnungsgeschäfte mit
oder wirkt bei Gebarungsüberprüfungen mit. -/
def uebertragungAusgeschlossen (e : Empfaenger) (kassenNaehe schriftlich bestimmtesRecht : Bool) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.ofBool ((match e with | .sonstige => true | _ => false) || kassenNaehe || !schriftlich || !bestimmtesRecht))

/-- Wer in einer Sache das Anordnungsrecht hat. -/
inductive Anordner where
  | buergermeister
  | vizebuergermeister
  | ortsvorsteher
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Satz 1 und 3 und Abs 2: wer anordnet. Zahlungen, die den Bürgermeister betreffen, der Vizebürgermeister;
Aufwendungen, die einem Ortsverwaltungsteil zugeordnet sind, der Ortsvorsteher; sonst der Bürgermeister. Treffen beide
Sonderfälle zusammen, sagt der Text nicht, wer anordnet (`none`). -/
def anordner (betrifftBuergermeister ortsverwaltungsteil : Bool) (stichtag : Datum) : Option (Option Anordner) :=
  seit ⟨2020, 1, 1⟩ stichtag
    (match betrifftBuergermeister, ortsverwaltungsteil with
     | true, true => none
     | true, false => some .vizebuergermeister
     | false, true => some .ortsvorsteher
     | false, false => some .buergermeister)

/-- § 71 Abs 3 Satz 3: Darf über veranschlagte Beträge noch verfügt werden? Bis zum Ablauf des Rechnungsjahres `jahr`. -/
def verfuegungZeitlichAusgeschlossen (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag (Wertung.ofBool (!Datum.le tag ⟨jahr, 12, 31⟩))

/-- § 71 Abs 4: Ist die Anordnung des Bürgermeisters ohne Gemeinderatsbeschluss ausgeschlossen? Nötig sind eine dringend
notwendige Ausgabe (`dringendNotwendig`), äußerste
Dringlichkeit bei Gefahr im Verzug, dass die Einholung des Beschlusses ohne großen Schaden nicht möglich ist, und die
Anhörung aller zur Verfügung stehenden Mitglieder des Gemeinderats. Die nachträgliche Genehmigung bleibt unverzüglich zu
erwirken. -/
def eilanordnungAusgeschlossen (dringendNotwendig dringlich beschlussNichtRechtzeitig : Wertung) (mitgliederAngehoert : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.oder (Wertung.nicht (Wertung.und dringendNotwendig (Wertung.und dringlich beschlussNichtRechtzeitig)))
      (Wertung.ofBool (!mitgliederAngehoert)))

/-- Beispiel. -/
example : uebertragungAusgeschlossen .vorstandsmitglied false true true ⟨2027, 1, 1⟩ = some .nein ∧
    uebertragungAusgeschlossen .ortsvorsteher false true true ⟨2027, 1, 1⟩ = some .nein ∧
    uebertragungAusgeschlossen .bediensteter true true true ⟨2027, 1, 1⟩ = some .ja ∧
    uebertragungAusgeschlossen .bediensteter false false true ⟨2027, 1, 1⟩ = some .ja ∧
    uebertragungAusgeschlossen .bediensteter false true false ⟨2027, 1, 1⟩ = some .ja ∧
    uebertragungAusgeschlossen .sonstige false true true ⟨2027, 1, 1⟩ = some .ja ∧
    anordner true false ⟨2027, 1, 1⟩ = some (some .vizebuergermeister) ∧
    anordner false true ⟨2027, 1, 1⟩ = some (some .ortsvorsteher) ∧
    anordner false false ⟨2027, 1, 1⟩ = some (some .buergermeister) ∧
    anordner true true ⟨2027, 1, 1⟩ = some none ∧
    verfuegungZeitlichAusgeschlossen 2027 ⟨2027, 12, 31⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    verfuegungZeitlichAusgeschlossen 2027 ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .ja .ja true ⟨2027, 1, 1⟩ = some .nein ∧
    eilanordnungAusgeschlossen .ja .ja .nein true ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .nein .ja .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .ja .ja false ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .offen .ja true ⟨2027, 1, 1⟩ = some .offen := by decide +kernel

/-! ## § 72: Aufnahme von Darlehen -/

/-- Ein geplantes Darlehen. -/
structure Darlehen where
  /-- Investive Gebarung und im Nachweis der Investitionstätigkeit dargestelltes Projekt. -/
  investivesProjekt : Bool
  /-- Haushaltskonsolidierung nach dem 6. Abschnitt der GHO 2020. -/
  konsolidierung : Bool
  /-- Das Darlehen dient Auszahlungen der operativen Gebarung des Finanzierungsvoranschlags (Abs 1a). -/
  operativeAuszahlung : Bool
  /-- Eine anderweitige Bedeckung fehlt. -/
  anderweitigeBedeckungFehlt : Wertung
  /-- Verzinsung und Tilgung gefährden die gesetzlichen Aufgaben und Verpflichtungen nicht. -/
  gefaehrdetNicht : Wertung
  /-- Verändert das Maastricht-Ergebnis nachteilig (Abs 2). -/
  maastrichtNachteilig : Bool
  /-- Entspricht den Grundsätzen der Haushaltskoordinierung. -/
  koordinierungEingehalten : Wertung
  /-- Die Prüfung aller anderen Finanzierungen lässt es unumgänglich erscheinen. -/
  unumgaenglich : Wertung
  /-- Für eine Unternehmung, die marktbestimmt geführt werden könnte (Abs 3). -/
  marktbestimmtMoeglich : Bool
  /-- Ein marktbestimmter Betrieb wird dafür eingerichtet. -/
  betriebEingerichtet : Bool

/-- Vor dem 12. Dezember 2025 gab es Abs 1a nicht. -/
def zweckPasst (d : Darlehen) (stichtag : Datum) : Bool :=
  d.investivesProjekt || (d.konsolidierung && d.operativeAuszahlung && Datum.le ⟨2025, 12, 12⟩ stichtag)

/-- § 72 Abs 1 bis 3: Ist die Aufnahme ausgeschlossen (eine genannte Voraussetzung fehlt)? `nein` heißt nicht „genehmigt“:
die Höhe (§ 68 Abs 2 Z 3), die Genehmigung (§ 87) und bei Abs 1a die Fünfjahresgrenze bleiben. `none` vor 2023. -/
def darlehenAusgeschlossen (d : Darlehen) (stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag
    (Wertung.oder
      (Wertung.oder (Wertung.ofBool (!zweckPasst d stichtag))
        (Wertung.nicht (Wertung.und d.anderweitigeBedeckungFehlt d.gefaehrdetNicht)))
      (Wertung.oder
        (Wertung.und (Wertung.ofBool d.maastrichtNachteilig)
          (Wertung.nicht (Wertung.und d.koordinierungEingehalten d.unumgaenglich)))
        (Wertung.ofBool (d.marktbestimmtMoeglich && !d.betriebEingerichtet))))

/-- Muster: investives Projekt, alles erfüllt. -/
def musterDarlehen : Darlehen := ⟨true, false, false, .ja, .ja, false, .ja, .ja, false, false⟩

/-- Ein Darlehen für laufende Ausgaben ohne Haushaltskonsolidierung ist ausgeschlossen. -/
theorem operativ_ohne_konsolidierung_ausgeschlossen (d : Darlehen) (s : Datum) (hi : d.investivesProjekt = false)
    (hk : d.konsolidierung = false) (hs : Datum.le ⟨2023, 1, 1⟩ s = true) : darlehenAusgeschlossen d s = some .ja := by
  unfold darlehenAusgeschlossen seit zweckPasst
  rw [ite_eq_left hs, hi, hk]
  generalize Wertung.nicht _ = x
  generalize Wertung.oder (Wertung.und _ _) _ = y
  cases x <;> cases y <;> rfl

/-- Beispiel: `operativ_ohne_konsolidierung_ausgeschlossen`. -/
example : darlehenAusgeschlossen { musterDarlehen with investivesProjekt := false } ⟨2027, 1, 1⟩ = some .ja :=
  operativ_ohne_konsolidierung_ausgeschlossen _ _ rfl rfl (by decide)

/-- Beispiel: Konsolidierung gibt es erst seit dem 12. Dezember 2025; ein nachteiliges Maastricht-Ergebnis verlangt
Koordinierung und Unumgänglichkeit. -/
example : darlehenAusgeschlossen musterDarlehen ⟨2027, 1, 1⟩ = some .nein ∧
    darlehenAusgeschlossen { musterDarlehen with investivesProjekt := false, konsolidierung := true, operativeAuszahlung := true } ⟨2025, 12, 12⟩ = some .nein ∧
    darlehenAusgeschlossen { musterDarlehen with investivesProjekt := false, konsolidierung := true, operativeAuszahlung := true } ⟨2025, 12, 11⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with anderweitigeBedeckungFehlt := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with gefaehrdetNicht := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    darlehenAusgeschlossen { musterDarlehen with maastrichtNachteilig := true, unumgaenglich := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with maastrichtNachteilig := true, koordinierungEingehalten := .offen } ⟨2027, 1, 1⟩ =
      some .offen ∧
    darlehenAusgeschlossen { musterDarlehen with unumgaenglich := .nein } ⟨2027, 1, 1⟩ = some .nein ∧
    darlehenAusgeschlossen { musterDarlehen with marktbestimmtMoeglich := true } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen { musterDarlehen with marktbestimmtMoeglich := true, betriebEingerichtet := true } ⟨2027, 1, 1⟩ =
      some .nein ∧
    darlehenAusgeschlossen { musterDarlehen with investivesProjekt := false, konsolidierung := true } ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen musterDarlehen ⟨2022, 12, 31⟩ = none := by
  decide +kernel

/-! ## § 73: Darlehen gewähren und Haftungen übernehmen -/

/-- Ein Gewähren von Darlehen oder eine Haftung der Gemeinde. -/
structure Haftung where
  /-- Bürgschaft oder sonstige Haftung (nicht bloß ein Darlehen). -/
  istHaftung : Bool
  /-- Besonderes Interesse der Gemeinde. -/
  besonderesInteresse : Wertung
  /-- Der Schuldner weist eine gesicherte Verzinsung und Tilgung nach. -/
  nachweisSchuldendienst : Wertung
  /-- Die Haftung ist befristet. -/
  befristet : Bool
  /-- Der Haftungsbetrag ist ziffernmäßig bestimmt. -/
  betragBestimmt : Bool

/-- § 73 Abs 1 und 2 Satz 1: Ist das Geschäft ausgeschlossen? `nein` heißt nicht „erlaubt“: die Genehmigung nach § 87 bleibt. -/
def haftungAusgeschlossen (h : Haftung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.oder (Wertung.nicht (Wertung.und h.besonderesInteresse h.nachweisSchuldendienst))
      (Wertung.ofBool (h.istHaftung && (!h.befristet || !h.betragBestimmt))))

/-- Ohne besonderes Interesse ist das Geschäft ausgeschlossen. -/
theorem haftung_ohne_interesse_ausgeschlossen (h : Haftung) (s : Datum) (hi : h.besonderesInteresse = .nein)
    (hs : Datum.le ⟨2020, 1, 1⟩ s = true) : haftungAusgeschlossen h s = some .ja := by
  unfold haftungAusgeschlossen seit
  rw [ite_eq_left hs, hi]
  generalize h.nachweisSchuldendienst = x
  generalize (h.istHaftung && _) = y
  cases x <;> cases y <;> rfl

/-- Muster: eine befristete, bezifferte Haftung mit Interesse und Nachweis. -/
def musterHaftung : Haftung := ⟨true, .ja, .ja, true, true⟩

/-- Beispiel: `haftung_ohne_interesse_ausgeschlossen`. -/
example : haftungAusgeschlossen { musterHaftung with besonderesInteresse := .nein } ⟨2027, 1, 1⟩ = some .ja :=
  haftung_ohne_interesse_ausgeschlossen _ _ rfl (by decide)

/-- Beispiel: eine unbefristete Haftung ist ausgeschlossen, ein unbefristetes Darlehen an Dritte durch Abs 2 nicht. -/
example : haftungAusgeschlossen musterHaftung ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with befristet := false } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with betragBestimmt := false } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with istHaftung := false, befristet := false } ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with nachweisSchuldendienst := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    haftungAusgeschlossen musterHaftung ⟨2019, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.BgldGO.Haushaltsfuehrung
