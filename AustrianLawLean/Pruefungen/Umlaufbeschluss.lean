import AustrianLawLean.WEG.Minderheit
import AustrianLawLean.WEG.Verwaltung

/-!
# Prüfung 8: Umlaufbeschluss der Eigentümergemeinschaft (§ 24 WEG 2002)

Frei erfundenes Musterdokument eines schriftlichen Beschlusses („Umlaufbeschluss“) der
Eigentümergemeinschaft Mustergasse 12 über die Erhöhung der Rücklage, geprüft gegen § 24 WEG 2002
(Fassung vom 4. Dezember 2026, `NOR40240614`, in Kraft seit 1. Juli 2022) samt Rechtsprechung des OGH,
mit sieben gezielten Gegenbeispielen.

**Wichtig zu den Rechtsfolgen:** Die Prüfung sagt nicht „gültig“ oder „ungültig“, sondern was das Gesetz
an den Mangel knüpft:
* Fehlt einem Wohnungseigentümer die Gelegenheit zur Äußerung, ist der Beschluss noch **nicht wirksam**
  (§ 24 Abs 1 Satz 2; OGH RS0108769: er kommt erst zustande, wenn auch dem letzten Miteigentümer die
  Gelegenheit geboten wurde) (`.nochNichtWirksam`).
* Formelle Mängel, Gesetzwidrigkeit oder eine fehlende Mehrheit machen den Beschluss **anfechtbar**: Jeder
  Wohnungseigentümer kann binnen eines Monats ab Anschlag beantragen, dass die Rechtsunwirksamkeit
  gerichtlich festgestellt wird (§ 24 Abs 6) (`.anfechtbar`). Ob ein Formfehler den Beschluss tatsächlich
  unwirksam macht, hängt nach OGH RS0112201 von den Umständen des Einzelfalls ab; die Prüfung nennt nur die
  Mängel.
* Fehlt der Anschlag, beginnt die Frist des Abs 6 nicht zu laufen (`anfechtungsfristEnde = none`).

## Geprüftes Musterdokument (Eigentümergemeinschaft Mustergasse 12, 1010 Wien, frei erfunden)

**Beschlussvorschlag Nr. 1/2027 vom 20. Jänner 2027 (Abstimmung bis 5. Februar 2027).** Die Hausverwaltung
(Verwalterin) schlägt allen Wohnungseigentümern schriftlich vor: „Die monatlichen Beiträge zur Rücklage
werden ab 1. April 2027 auf insgesamt 1,15 Euro je Quadratmeter Nutzfläche erhöht (bisher 1,12 Euro).“
* **Stimmzettel an alle (§ 24 Abs 1):** Jeder der 20 Wohnungseigentümer (bei Eigentümerpartnerschaften
  beide Partner) erhält ein Unterschriftsformular an seine Anschrift; es gibt eine Rückmeldefrist.
* **Information über die Mehrheit (§ 24 Abs 4 Satz 4):** Im Vorschlag steht, dass für die Mehrheit
  entweder die Mehrheit aller Miteigentumsanteile oder zwei Drittel der abgegebenen Stimmen (dann mit
  mindestens einem Drittel aller Anteile) nötig sind, und dass ein auch mehrheitliches Unterbleiben der
  Stimmabgabe eine wirksame Beschlussfassung nicht jedenfalls verhindert.
* **Stimmrecht, Vollmachten (§ 24 Abs 2 und 3):** Zwei Eigentümer stimmen durch Vertreter, deren
  schriftliche Vollmachten höchstens drei Jahre alt sind. Der Beschlussgegenstand betrifft kein Geschäft
  mit einem Wohnungseigentümer, deshalb stimmen alle mit.
* **Ergebnis:** Von 1000 Anteilen (Nutzwerten) stimmen 620 mit Ja und 80 mit Nein; 300 stimmen nicht ab. Das
  ist die Mehrheit aller Anteile.
* **Bekanntmachung (§ 24 Abs 5):** Das Ergebnis wird am 10. Februar 2027 im Hausflur (einziges Stiegenhaus)
  angeschlagen und jedem Wohnungseigentümer an seine Anschrift übersandt, mit dem Hinweis, dass für den
  Beginn der Anfechtungsfrist der Anschlag im Haus maßgeblich ist, dem Tag des Anschlags (10. Februar 2027)
  und dem Ende der Frist (10. März 2027).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in `WEG.Minderheit`.

* **§ 24 Abs 4 Satz 4 WEG 2002:** „Wer den Wohnungseigentümern einen Vorschlag für einen Beschluss zur
  Abstimmung unterbreitet, hat darin über die gesetzlichen Regelungen über die Stimmenmehrheit zu
  informieren und darauf hinzuweisen, dass demnach ein auch mehrheitliches Unterbleiben der Stimmabgabe
  eine wirksame Beschlussfassung nicht jedenfalls verhindert.“
* **§ 24 Abs 5 Satz 1 und 4 WEG 2002:** „Beschlüsse der Eigentümergemeinschaft sind jedem
  Wohnungseigentümer sowohl durch Anschlag an einer für alle Wohnungseigentümer deutlich sichtbaren Stelle
  des Hauses (bei mehreren Häusern oder mehreren Stiegenhäusern an einer entsprechenden Mehrzahl solcher
  Stellen) als auch durch Übersendung schriftlich zur Kenntnis zu bringen.“ und „Dem übersendeten
  Beschluss ist ein Hinweis darauf beizufügen, dass für den Beginn der Frist zur Anfechtung des Beschlusses
  dessen Anschlag im Haus maßgeblich ist; zugleich ist der Tag des Anschlags und das sich daraus
  ergebende Ende der Frist bekannt zu geben.“
* **§ 24 Abs 1 Satz 2, Abs 2 Satz 2, Abs 3, Abs 4 Satz 1 und 2, Abs 6 Satz 1 WEG 2002:** im Wortlaut in
  `WEG.Minderheit` und `WEG.Beschluss`.
* **§ 28 Abs 1 Z 2 WEG 2002** (NOR40240616) und **§ 31 Abs 1 WEG 2002** (NOR40240619): Bildung der
  Rücklage durch die Mehrheit; Untergrenze 0,90 Euro je Quadratmeter Nutzfläche, valorisiert nach Abs 5, 2027 laut Verlautbarung 1,12 Euro (Wortlaut in
  `WEG.Verwaltung`).
* OGH RS0108769, RS0112201, RS0130029 (Wortlaut in `WEG.Minderheit`).

## Nicht modelliert

* Das Zustandekommen der Stimmabgabe im Einzelnen (Form und Zugang der Stimmzettel, Rückmeldefrist), die
  Frage, wann allen Wohnungseigentümern Gelegenheit zur Äußerung gegeben ist, im Einzelfall (Parameter), die Eigentümerpartner
  (§ 13 Abs 5: nur gemeinsam; `WEG.Partnerschaft.partnerStimme`) und die Berechnung der Anteile bei
  Stimmrechtsausschluss (§ 24 Abs 3; ob der Ausschluss die Gesamtzahl der Anteile mindert, sagt das
  Gesetz nicht).
* Ob der Beschluss in die ordentliche oder außerordentliche Verwaltung fällt (§§ 28, 29) und die Anfechtung
  nach § 29. Die Wertung „angemessen“ bei der Rücklage.
* Die Zustellung der Übersendung (Anschrift: § 24 Abs 5 Satz 2 und 3), die elektronische Übermittlung
  (Satz 5), das Fristende an einem Samstag, Sonntag oder Feiertag (§ 903 ABGB).
* Die Folgen von Formfehlern im Einzelfall (RS0112201).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Umlaufbeschluss

open WEG WEG.Frist WEG.Minderheit

/-- Eine Vertretung bei der Stimmabgabe (§ 24 Abs 2). -/
structure Vertretung where
  schriftlicheVollmacht : Bool := true
  vollmachtAlterMonate : Nat := 6
  vorsorgeOderErwachsenenvertretung : Bool := false
  nachtraeglichGenehmigt : Bool := false
  deriving DecidableEq, Repr

/-- Die Wirksamkeit der Vertretung nach § 24 Abs 2 Satz 2. -/
def Vertretung.wirksam (v : Vertretung) : Bool :=
  vertretungWirksam v.schriftlicheVollmacht v.vollmachtAlterMonate v.vorsorgeOderErwachsenenvertretung
    v.nachtraeglichGenehmigt

/-- Der Entwurf eines Umlaufbeschlusses samt Abstimmung und Bekanntmachung. -/
structure UmlaufEntwurf where
  /-- Stufe 1, Abs 1: Allen Wohnungseigentümern wurde Gelegenheit zur Äußerung gegeben. -/
  alleHabenGelegenheit : Bool
  /-- Stufe 1, Abs 4 Satz 4: Der Vorschlag informiert über die gesetzlichen Regelungen über die
      Stimmenmehrheit. -/
  informationMehrheitsregeln : Bool
  /-- Stufe 1, Abs 4 Satz 4: Der Vorschlag weist darauf hin, dass auch ein mehrheitliches Unterbleiben der
      Stimmabgabe eine wirksame Beschlussfassung nicht jedenfalls verhindert. -/
  hinweisSchweigenVerhindertNicht : Bool
  /-- Stufe 2: Anteile aller Wohnungseigentümer, Ja-Stimmen, Nein-Stimmen (ohne Anteile von Personen
      ohne Stimmrecht, siehe `stimmrechtBeachtet`). -/
  gesamt : Nat
  ja : Nat
  nein : Nat
  /-- Stufe 2, Abs 3: Wer in eigener Sache kein Stimmrecht hat, hat auch nicht mitgestimmt. -/
  stimmrechtBeachtet : Bool := true
  /-- Stufe 2, Abs 2: Vertreter, die abgestimmt haben. -/
  vertretungen : List Vertretung := []
  /-- Stufe 3, Abs 5 Satz 1: Tag des Anschlags im Haus (an allen Stellen), falls angeschlagen. -/
  anschlag : Option Tag
  /-- Stufe 3, Abs 5 Satz 1: Das Ergebnis wurde jedem Wohnungseigentümer schriftlich übersandt. -/
  uebersandt : Bool
  /-- Stufe 3, Abs 5 Satz 4: Der übersendete Beschluss enthält den Hinweis, dass der Anschlag für den
      Beginn der Anfechtungsfrist maßgeblich ist. -/
  hinweisAnschlagMassgeblich : Bool
  /-- Stufe 3, Abs 5 Satz 4: Der übersendete Beschluss nennt den Tag des Anschlags. -/
  tagDesAnschlagsGenannt : Bool
  /-- Stufe 3, Abs 5 Satz 4: Das genannte Ende der Frist. -/
  fristendeGenannt : Option Tag
  deriving DecidableEq, Repr

/-- Die einzelnen Mängel. -/
inductive Mangel where
  /-- § 24 Abs 4 Satz 4: keine Information über die Mehrheitsregeln. -/
  | keineInformationMehrheitsregeln
  /-- § 24 Abs 4 Satz 4: kein Hinweis darauf, dass Schweigen die Beschlussfassung nicht verhindert. -/
  | keinHinweisSchweigen
  /-- § 24 Abs 2: Eine Vertretung ist nicht wirksam. -/
  | vertretungUnwirksam
  /-- § 24 Abs 3: Ein Stimmrechtsausschluss wurde missachtet. -/
  | stimmrechtMissachtet
  /-- § 24 Abs 4: Die erforderliche Mehrheit fehlt. -/
  | mehrheitFehlt
  /-- § 24 Abs 5 Satz 1: kein Anschlag im Haus. -/
  | keinAnschlag
  /-- § 24 Abs 5 Satz 1: keine Übersendung. -/
  | keineUebersendung
  /-- § 24 Abs 5 Satz 4: kein Hinweis auf die Maßgeblichkeit des Anschlags. -/
  | hinweisAnschlagFehlt
  /-- § 24 Abs 5 Satz 4: Der Tag des Anschlags ist nicht genannt. -/
  | tagDesAnschlagsFehlt
  /-- § 24 Abs 5 Satz 4: Das Ende der Frist ist nicht oder falsch genannt. -/
  | fristendeFehltOderFalsch
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung. -/
inductive Befund where
  /-- Kein Mangel im Rahmen der geprüften Punkte. -/
  | ordnungsgemaess
  /-- § 24 Abs 1 Satz 2: Nicht allen wurde Gelegenheit zur Äußerung gegeben; der Beschluss ist noch
      nicht wirksam. -/
  | nochNichtWirksam
  /-- Es gibt Mängel; innerhalb eines Monats ab Anschlag kann jeder Wohnungseigentümer die gerichtliche
      Feststellung der Rechtsunwirksamkeit beantragen (§ 24 Abs 6). -/
  | anfechtbar (maengel : List Mangel)
  deriving DecidableEq, Repr

/-- Das Fristende, das die Bekanntmachung nennen muss: ein Monat ab dem Anschlag (§ 24 Abs 6). -/
def richtigesFristende (e : UmlaufEntwurf) : Option Tag := e.anschlag.map (·.fristende 1)

/-- Alle Mängel in der Reihenfolge der Stufen. -/
def maengel (e : UmlaufEntwurf) : List Mangel :=
  (if e.informationMehrheitsregeln then [] else [.keineInformationMehrheitsregeln]) ++
  (if e.hinweisSchweigenVerhindertNicht then [] else [.keinHinweisSchweigen]) ++
  (if e.vertretungen.all Vertretung.wirksam then [] else [.vertretungUnwirksam]) ++
  (if e.stimmrechtBeachtet then [] else [.stimmrechtMissachtet]) ++
  (if Beschluss.beschlossen e.gesamt e.ja e.nein then [] else [.mehrheitFehlt]) ++
  (if e.anschlag.isSome then [] else [.keinAnschlag]) ++
  (if e.uebersandt then [] else [.keineUebersendung]) ++
  (if e.hinweisAnschlagMassgeblich then [] else [.hinweisAnschlagFehlt]) ++
  (if e.tagDesAnschlagsGenannt then [] else [.tagDesAnschlagsFehlt]) ++
  (if e.anschlag.isSome && e.fristendeGenannt = richtigesFristende e then []
   else if e.anschlag.isNone then [] else [.fristendeFehltOderFalsch])

/-- Die Prüfung: Ohne Gelegenheit für alle ist der Beschluss noch nicht wirksam; sonst entscheiden die
    Mängel. -/
def pruefe (e : UmlaufEntwurf) : Befund :=
  if !e.alleHabenGelegenheit then .nochNichtWirksam
  else match maengel e with
    | [] => .ordnungsgemaess
    | m => .anfechtbar m

/-- Ende der Frist des Abs 6, falls angeschlagen wurde; sonst beginnt die Frist nicht. -/
def anfechtungsfristEnde (e : UmlaufEntwurf) : Option Tag := richtigesFristende e

/-- Das Musterdokument der Eigentümergemeinschaft Mustergasse 12: Anschlag am 10. Februar 2027, Ende der
    Frist 10. März 2027; 620 Ja, 80 Nein von 1000 Anteilen. -/
def musterUmlaufbeschluss : UmlaufEntwurf where
  alleHabenGelegenheit := true
  informationMehrheitsregeln := true
  hinweisSchweigenVerhindertNicht := true
  gesamt := 1000
  ja := 620
  nein := 80
  vertretungen := [{}, { vollmachtAlterMonate := 30 }]
  anschlag := some ⟨2027, 2, 10⟩
  uebersandt := true
  hinweisAnschlagMassgeblich := true
  tagDesAnschlagsGenannt := true
  fristendeGenannt := some ⟨2027, 3, 10⟩

/-- **Frage:** Besteht das Muster-Umlaufbeschluss der Eigentümergemeinschaft Mustergasse 12 die Prüfung
    (Gelegenheit zur Äußerung, Information über die Mehrheit, Vertretungen, Mehrheit, Anschlag und
    Übersendung mit Fristhinweis)?
    **Antwort:** Ja. Es ist `.ordnungsgemaess`; die Anfechtungsfrist endet am 10. März 2027. Der
    Rücklagenbeitrag von 1,15 Euro je Quadratmeter erreicht den Mindestbetrag. Die Prüfung sagt nichts über
    die Angemessenheit der Rücklage. -/
theorem muster_umlaufbeschluss_zulaessig :
    pruefe musterUmlaufbeschluss = .ordnungsgemaess ∧
    anfechtungsfristEnde musterUmlaufbeschluss = some ⟨2027, 3, 10⟩ ∧
    Beschluss.beschlossen 1000 620 80 = true ∧
    Verwaltung.ruecklageBefund (115 * 100000 / 100) 100000 112 false = .mindestbetragErreicht ∧
    anfechtungInFrist ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = true ∧
    anfechtungInFrist ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = false := by
  decide

/-! ## Gegenbeispiele: verbreitete Mängel und ihre konkreten Rechtsfolgen -/

/-- **Frage:** Gegenbeispiel 1 (der „knappe“ Vorschlag): Die Hausverwaltung schickt nur den Satz „Die
    Rücklage wird auf 1,15 Euro erhöht, bitte ankreuzen“, ohne Hinweis auf die Mehrheitsregeln und darauf,
    dass auch Schweigen nicht jedenfalls verhindert. Was ist die Rechtsfolge?
    **Antwort:** Der Beschluss ist anfechtbar (`.anfechtbar`) wegen beider Mängel nach § 24 Abs 4 Satz 4
    WEG. Fehlt nur einer der beiden Hinweise, ist es der entsprechende einzelne Mangel. Das Gesetz knüpft
    keine eigene Rechtsfolge an den Mangel; maßgeblich ist die Anfechtung innerhalb eines Monats ab
    Anschlag (§ 24 Abs 6) und die Einzelfallprüfung des OGH (RS0112201). -/
theorem gegenbeispiel_knapper_vorschlag :
    pruefe { musterUmlaufbeschluss with informationMehrheitsregeln := false, hinweisSchweigenVerhindertNicht := false }
      = .anfechtbar [.keineInformationMehrheitsregeln, .keinHinweisSchweigen] ∧
    pruefe { musterUmlaufbeschluss with hinweisSchweigenVerhindertNicht := false }
      = .anfechtbar [.keinHinweisSchweigen] := by
  decide

/-- **Frage:** Gegenbeispiel 2 (einer wurde vergessen): Ein Wohnungseigentümer hat den Stimmzettel nie
    erhalten; die übrigen 19 haben mit 620 Ja und 80 Nein abgestimmt. Ist der Beschluss gefasst?
    **Antwort:** Nein, noch nicht wirksam (`.nochNichtWirksam`). Nach § 24 Abs 1 Satz 2 WEG ist ein Beschluss
    erst wirksam, nachdem allen Wohnungseigentümern Gelegenheit zur Äußerung gegeben wurde; beim
    Umlaufbeschluss kommt die Entscheidung nach OGH RS0108769 erst zustande, wenn auch dem letzten
    Miteigentümer Gelegenheit geboten wurde. Bis dahin sind die Abstimmenden auch nicht an ihre
    Erklärung gebunden. -/
theorem gegenbeispiel_einer_vergessen :
    pruefe { musterUmlaufbeschluss with alleHabenGelegenheit := false } = .nochNichtWirksam := by
  decide

/-- **Frage:** Gegenbeispiel 3 (Mehrheit fehlt): 300 Ja, 400 Nein, 300 Schweigen von 1000 Anteilen.
    Oder: 300 Ja, 100 Nein, 600 Schweigen. Sind die Beschlüsse gefasst?
    **Antwort:** Nein, beide nicht. Im ersten Fall hat weder die Mehrheit aller Anteile noch eine
    Zwei-Drittel-Mehrheit der abgegebenen Stimmen Ja gesagt; im zweiten fehlen zwei Drittel der
    abgegebenen Stimmen nicht (300 von 400 sind 75 Prozent), aber ein Drittel aller Anteile (334 von 1000)
    ist nicht erreicht. Der Beschluss ist anfechtbar wegen `.mehrheitFehlt` (§ 24 Abs 4 und 6 WEG). Mit
    334 Ja und 100 Nein wäre der zweite Antrag beschlossen. -/
theorem gegenbeispiel_mehrheit_fehlt :
    pruefe { musterUmlaufbeschluss with ja := 300, nein := 400 } = .anfechtbar [.mehrheitFehlt] ∧
    pruefe { musterUmlaufbeschluss with ja := 300, nein := 100 } = .anfechtbar [.mehrheitFehlt] ∧
    pruefe { musterUmlaufbeschluss with ja := 334, nein := 100 } = .ordnungsgemaess := by
  decide

/-- **Frage:** Gegenbeispiel 4 (nur per Post): Das Ergebnis wird allen Wohnungseigentümern übersandt, aber
    nicht im Haus angeschlagen. Ab wann läuft die Anfechtungsfrist?
    **Antwort:** Sie läuft nicht. Die Frist des § 24 Abs 6 WEG beginnt mit dem Anschlag nach Abs 5; ohne
    Anschlag fehlt der Beginn (`anfechtungsfristEnde = none`), und der Beschluss weist den Mangel
    `.keinAnschlag` auf. Die Übersendung allein setzt keine Frist in Gang. -/
theorem gegenbeispiel_nur_per_post :
    pruefe { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none }
      = .anfechtbar [.keinAnschlag] ∧
    anfechtungsfristEnde { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none } = none := by
  decide

/-- **Frage:** Gegenbeispiel 5 (Übersendung ohne Fristhinweis): Das übersendete Beschlussergebnis enthält
    keinen Hinweis, dass der Anschlag für den Fristbeginn maßgeblich ist, und nennt weder den Tag des
    Anschlags noch das Fristende. Welche Mängel gibt es?
    **Antwort:** Drei: `.hinweisAnschlagFehlt`, `.tagDesAnschlagsFehlt` und `.fristendeFehltOderFalsch`
    (§ 24 Abs 5 Satz 4 WEG). Wie sich dieser Mangel auf die Frist auswirkt, sagt das Gesetz nicht; das
    Modell meldet ihn und trifft keine Aussage zur Frist. -/
theorem gegenbeispiel_ohne_fristhinweis :
    pruefe { musterUmlaufbeschluss with hinweisAnschlagMassgeblich := false, tagDesAnschlagsGenannt := false, fristendeGenannt := none }
      = .anfechtbar [.hinweisAnschlagFehlt, .tagDesAnschlagsFehlt, .fristendeFehltOderFalsch] := by
  decide

/-- **Frage:** Gegenbeispiel 6 (falsches Fristende): Bei Anschlag am 31. Jänner 2027 wird als Fristende der
    „3. März“ genannt, oder bei Anschlag am 10. Februar der 10. April. Ist das richtig?
    **Antwort:** Nein. Die Frist beträgt einen Monat ab Anschlag (§ 24 Abs 6 WEG). Bei Anschlag am 31.
    Jänner 2027 endet sie am 28. Februar 2027 (dem letzten Tag des Folgemonats), bei Anschlag am 10.
    Februar am 10. März. Das genannte Datum muss das sich daraus ergebende Ende sein
    (`.fristendeFehltOderFalsch`). -/
theorem gegenbeispiel_falsches_fristende :
    pruefe { musterUmlaufbeschluss with fristendeGenannt := some ⟨2027, 4, 10⟩ }
      = .anfechtbar [.fristendeFehltOderFalsch] ∧
    pruefe { musterUmlaufbeschluss with anschlag := some ⟨2027, 1, 31⟩, fristendeGenannt := some ⟨2027, 3, 3⟩ }
      = .anfechtbar [.fristendeFehltOderFalsch] ∧
    pruefe { musterUmlaufbeschluss with anschlag := some ⟨2027, 1, 31⟩, fristendeGenannt := some ⟨2027, 2, 28⟩ }
      = .ordnungsgemaess := by
  decide

/-- **Frage:** Gegenbeispiel 7 (alte Vollmacht und Abstimmung in eigener Sache): Ein Vertreter stimmt mit
    einer Vollmacht ab, die vier Jahre alt ist; in einem anderen Fall geht es um einen Vertrag der
    Eigentümergemeinschaft mit einem Wohnungseigentümer, der trotzdem mitgestimmt hat. Was ist die Folge?
    **Antwort:** Anfechtbar wegen `.vertretungUnwirksam` bzw. `.stimmrechtMissachtet`. Nach § 24 Abs 2
    Satz 2 WEG ist das Handeln eines Vertreters ohne höchstens drei Jahre alte schriftliche Vollmacht nur
    wirksam, wenn der Wohnungseigentümer es nachträglich binnen 14 Tagen schriftlich genehmigt; wer in
    eigener Sache betroffen ist, hat nach Abs 3 kein Stimmrecht. -/
theorem gegenbeispiel_vollmacht_und_eigene_sache :
    pruefe { musterUmlaufbeschluss with vertretungen := [{ vollmachtAlterMonate := 48 }] }
      = .anfechtbar [.vertretungUnwirksam] ∧
    pruefe { musterUmlaufbeschluss with vertretungen := [{ vollmachtAlterMonate := 48, nachtraeglichGenehmigt := true }] }
      = .ordnungsgemaess ∧
    pruefe { musterUmlaufbeschluss with stimmrechtBeachtet := false } = .anfechtbar [.stimmrechtMissachtet] := by
  decide

/-! ## Allgemeine Sätze -/

/-- Ohne Gelegenheit zur Äußerung für alle wird nie `.ordnungsgemaess` gemeldet, welche Mängel sonst
    fehlen. -/
theorem ohne_gelegenheit_nie_ordnungsgemaess (e : UmlaufEntwurf) (h : e.alleHabenGelegenheit = false) :
    pruefe e = .nochNichtWirksam := by
  simp [pruefe, h]

/-- Fehlt die Mehrheit, wird nie `.ordnungsgemaess` gemeldet. -/
theorem ohne_mehrheit_nie_ordnungsgemaess (e : UmlaufEntwurf)
    (h : Beschluss.beschlossen e.gesamt e.ja e.nein = false) : pruefe e ≠ .ordnungsgemaess := by
  unfold pruefe
  split
  · simp
  · simp [maengel, h]

/-- Ohne Anschlag gibt es nie `.ordnungsgemaess` und keinen Beginn der Anfechtungsfrist. -/
theorem ohne_anschlag_keine_frist (e : UmlaufEntwurf) (h : e.anschlag = none) :
    anfechtungsfristEnde e = none ∧ pruefe e ≠ .ordnungsgemaess := by
  refine ⟨by simp [anfechtungsfristEnde, richtigesFristende, h], ?_⟩
  unfold pruefe
  split
  · simp
  · simp [maengel, h]

/-- Das Muster hat in allen Stufen Spielraum: Jeder der drei Befunde kommt vor. -/
theorem befunde_erreichbar :
    pruefe musterUmlaufbeschluss = .ordnungsgemaess ∧
    pruefe { musterUmlaufbeschluss with alleHabenGelegenheit := false } = .nochNichtWirksam ∧
    pruefe { musterUmlaufbeschluss with uebersandt := false } = .anfechtbar [.keineUebersendung] := by
  decide

/-! ## Der Prüfbericht als Text

Nur Ausgabe: Die Funktionen unten machen aus dem Befund von `pruefe` einen lesbaren Bericht (Norm mit RIS-Dokumentnummer,
Rechtsfolge, Ende der Anfechtungsfrist). Sie ändern an der Prüfung nichts. Die Seite »Ausprobieren: Umlaufbeschluss« der
Webseite zeigt die Ausgabe der `#eval`-Zeilen am Ende. -/

/-- Ein Tag als „10. 2. 2027“. -/
def tagText (t : Tag) : String := s!"{t.tag}. {t.monat}. {t.jahr}"

/-- Beschreibung und Norm eines Mangels (alle in § 24 WEG 2002, NOR40240614). -/
def mangelText : Mangel → String × String
  | .keineInformationMehrheitsregeln =>
      ("Der Vorschlag informiert nicht über die gesetzlichen Regelungen über die Stimmenmehrheit.", "§ 24 Abs 4 Satz 4 WEG")
  | .keinHinweisSchweigen =>
      ("Der Vorschlag weist nicht darauf hin, dass auch ein mehrheitliches Unterbleiben der Stimmabgabe eine wirksame Beschlussfassung nicht jedenfalls verhindert.",
       "§ 24 Abs 4 Satz 4 WEG")
  | .vertretungUnwirksam =>
      ("Eine Vertretung bei der Stimmabgabe ist nicht wirksam.", "§ 24 Abs 2 WEG")
  | .stimmrechtMissachtet =>
      ("Ein Stimmrechtsausschluss in eigener Sache wurde missachtet.", "§ 24 Abs 3 WEG")
  | .mehrheitFehlt =>
      ("Die erforderliche Mehrheit fehlt.", "§ 24 Abs 4 WEG")
  | .keinAnschlag =>
      ("Der Beschluss wurde nicht im Haus angeschlagen.", "§ 24 Abs 5 Satz 1 WEG")
  | .keineUebersendung =>
      ("Der Beschluss wurde nicht jedem Wohnungseigentümer schriftlich übersandt.", "§ 24 Abs 5 Satz 1 WEG")
  | .hinweisAnschlagFehlt =>
      ("Der übersendete Beschluss weist nicht darauf hin, dass der Anschlag für den Beginn der Anfechtungsfrist maßgeblich ist.",
       "§ 24 Abs 5 Satz 4 WEG")
  | .tagDesAnschlagsFehlt =>
      ("Der übersendete Beschluss nennt den Tag des Anschlags nicht.", "§ 24 Abs 5 Satz 4 WEG")
  | .fristendeFehltOderFalsch =>
      ("Das Ende der Anfechtungsfrist ist nicht oder falsch genannt.", "§ 24 Abs 5 Satz 4 und Abs 6 WEG")

/-- Ein Mangel als Block des Prüfberichts (Nummer `i`). -/
def mangelBlock (i : Nat) (m : Mangel) : String :=
  let (text, norm) := mangelText m
  let frist :=
    if m == .keinAnschlag then "keine; ohne Anschlag beginnt die Frist des § 24 Abs 6 WEG nicht zu laufen"
    else "ein Monat ab dem Anschlag (§ 24 Abs 6 WEG)"
  String.intercalate "\n"
    [s!"[{i}] {text}",
     s!"    Norm:         {norm} (NOR40240614)",
     "    Rechtsfolge:  Der Beschluss ist anfechtbar (§ 24 Abs 6 WEG: formelle Mängel, Gesetzwidrigkeit oder fehlende Mehrheit); ob ein Formfehler ihn unwirksam macht, hängt vom Einzelfall ab (OGH RS0112201).",
     s!"    Frist:        {frist}"]

/-- Der Prüfbericht für den Umlaufbeschluss `e` mit der Überschrift `titel`. -/
def bericht (titel : String) (e : UmlaufEntwurf) : String :=
  let frist :=
    match e.anschlag, anfechtungsfristEnde e with
    | some a, some t => s!"Anschlag am {tagText a}; Ende der Anfechtungsfrist (§ 24 Abs 6 WEG): {tagText t}."
    | _, _ => "Kein Anschlag: Die Anfechtungsfrist des § 24 Abs 6 WEG beginnt nicht zu laufen."
  let (ergebnis, ms) :=
    match pruefe e with
    | .ordnungsgemaess => ("kein Mangel; der Beschluss ist im Modell ordnungsgemäß", [])
    | .nochNichtWirksam =>
        ("Der Beschluss ist noch nicht wirksam: Nicht allen Wohnungseigentümern wurde Gelegenheit zur Äußerung gegeben (§ 24 Abs 1 Satz 2 WEG, OGH RS0108769)", [])
    | .anfechtbar m => (s!"{m.length} {if m.length == 1 then "Mangel" else "Mängel"}; der Beschluss ist anfechtbar (§ 24 Abs 6 WEG)", m)
  let kopf :=
    [s!"PRÜFBERICHT: {titel}",
     s!"Anteile: {e.gesamt} insgesamt, {e.ja} Ja, {e.nein} Nein.",
     frist,
     s!"Ergebnis: {ergebnis}."]
  String.intercalate "\n" (kopf ++ [""] ++ (ms.zipIdx.map fun (m, i) => mangelBlock (i + 1) m ++ "\n") ++
    ["Keine Rechtsauskunft. Die Prüfung nennt die Mängel; sie sagt nicht, wie ein Gericht entscheidet."])

/-! ## Der erfundene Umlaufbeschluss mit Mängeln -/

/-- **Der Entwurf mit Mängeln:** Der „knappe“ Vorschlag ohne beide Hinweise zu den Mehrheitsregeln, eine Vertretung ohne
    schriftliche Vollmacht, nur 300 Ja gegen 100 Nein von 1000 Anteilen, kein Hinweis auf die Maßgeblichkeit des Anschlags
    und ein um einen Tag zu spät genanntes Ende der Frist. -/
def beispielEntwurf : UmlaufEntwurf :=
  { musterUmlaufbeschluss with
      informationMehrheitsregeln := false
      hinweisSchweigenVerhindertNicht := false
      ja := 300
      nein := 100
      vertretungen := [{ schriftlicheVollmacht := false }]
      hinweisAnschlagMassgeblich := false
      fristendeGenannt := some ⟨2027, 3, 11⟩ }

/-- Der Entwurf mit Mängeln hat genau diese sechs Mängel. -/
theorem beispiel_entwurf_maengel :
    pruefe beispielEntwurf =
      .anfechtbar [.keineInformationMehrheitsregeln, .keinHinweisSchweigen, .vertretungUnwirksam, .mehrheitFehlt,
        .hinweisAnschlagFehlt, .fristendeFehltOderFalsch] := by
  decide

/-- Ohne Anschlag ist das der einzige Mangel (`keinAnschlag`); mit Missachtung des Stimmrechtsausschlusses, ohne Übersendung
    und ohne Nennung des Tags des Anschlags sind es diese drei Mängel. Mit `beispiel_entwurf_maengel` kommt jede Art von Mangel
    in einem Bericht der Webseite vor. -/
theorem beispiel_uebrige_maengel :
    pruefe { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none } = .anfechtbar [.keinAnschlag] ∧
    pruefe { musterUmlaufbeschluss with stimmrechtBeachtet := false, uebersandt := false, tagDesAnschlagsGenannt := false } =
      .anfechtbar [.stimmrechtMissachtet, .keineUebersendung, .tagDesAnschlagsFehlt] := by
  decide

/-- Der Umlaufbeschluss als Text, wie ihn die Wohnungseigentümer lesen. -/
def formularText : String :=
  String.intercalate "\n"
    ["UMLAUFBESCHLUSS (erfundener Entwurf der Eigentümergemeinschaft Mustergasse 12, 1010 Wien)",
     "1. Vorschlag: Der Rücklagenbeitrag wird auf 1,15 Euro je Quadratmeter Nutzfläche und Monat erhöht. Bitte ankreuzen: Ja / Nein.",
     "2. Abstimmung: Von 1000 Anteilen haben 300 mit Ja und 100 mit Nein gestimmt, die übrigen nicht geantwortet. Eine Stimme wurde durch eine Vertreterin ohne schriftliche Vollmacht abgegeben und vom Eigentümer nicht nachträglich genehmigt.",
     "3. Anschlag: Der Beschluss wurde am 10. Februar 2027 im Haus angeschlagen und allen Eigentümern übersandt.",
     "4. Anfechtung: Der Beschluss kann bis 11. März 2027 angefochten werden."]

#eval IO.println formularText
#eval IO.println (bericht "Umlaufbeschluss mit Mängeln (beispielEntwurf)" beispielEntwurf)
#eval IO.println (bericht "Muster-Umlaufbeschluss (musterUmlaufbeschluss, ordnungsgemäß)" musterUmlaufbeschluss)
#eval IO.println (bericht "Einem Eigentümer wurde die Gelegenheit nicht gegeben"
  { musterUmlaufbeschluss with alleHabenGelegenheit := false })
#eval IO.println (bericht "Der Beschluss wurde nicht im Haus angeschlagen"
  { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none })
#eval IO.println (bericht "Die übrigen Mängel: Stimmrecht, Übersendung und Tag des Anschlags"
  { musterUmlaufbeschluss with stimmrechtBeachtet := false, uebersandt := false, tagDesAnschlagsGenannt := false })

end AustrianLawLean.Pruefungen.Umlaufbeschluss
