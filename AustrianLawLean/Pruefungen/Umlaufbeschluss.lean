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
* Formelle Mängel der Abstimmung, Gesetzwidrigkeit oder eine fehlende Mehrheit machen den Beschluss **anfechtbar**: Jeder
  Wohnungseigentümer kann binnen eines Monats ab Anschlag beantragen, dass die Rechtsunwirksamkeit
  gerichtlich festgestellt wird (§ 24 Abs 6) (`.anfechtbar`). Ob ein Formfehler den Beschluss tatsächlich
  unwirksam macht, hängt nach OGH RS0112201 von den Umständen des Einzelfalls ab; die Prüfung nennt nur die
  Mängel.
* **Fehler in der Bekanntmachung** (kein Hinweis auf die Maßgeblichkeit des Anschlags, Tag des Anschlags oder Fristende fehlen oder
  sind falsch; § 24 Abs 5 Satz 4) sind **kein Anfechtungsgrund** und ändern die Frist nicht (OGH 5 Ob 20/16a: »die Rechtswirksamkeit des
  Beschlusses ist davon entgegen der Ansicht der Antragsteller jedoch nicht berührt«; 5 Ob 183/24h, Rz 20, 35 und 37). Der Verwalter kann
  allenfalls haften (5 Ob 183/24h, Rz 35). Die Prüfung führt sie getrennt (`bekanntmachungsfehler`).
* Fehlt der Anschlag, beginnt die Frist des Abs 6 nicht zu laufen (`anfechtungsfristEnde = none`; nur der Anschlag löst sie aus,
  OGH RS0130029, 5 Ob 183/24h Rz 20). Fehlt die Übersendung, läuft sie dennoch ab dem Anschlag (5 Ob 183/24h, Rz 34, nebenbei). Ob
  eines der beiden den Beschluss anfechtbar macht, hat der OGH nicht entschieden; die Prüfung lässt das `offen` (`.kundmachungOffen`).
* Das Ende der Frist, das die Bekanntmachung nennen muss, ist ein Monat ab dem Anschlag; fällt er auf einen
  Samstag, Sonntag oder Feiertag, rückt das Ende auf den nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb,
  `WEG.Minderheit.antragsfristEnde`; **Anwendung**). Ob es auch genügt, den unverschobenen Tag zu nennen, sagt § 24
  Abs 5 nicht: Die Prüfung lässt das `offen` (`.fristendeOffen`), ebenso ein Ende am Karfreitag.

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
* **OGH RS0135296** (5 Ob 183/24h, 18.12.2024): »Die Anfechtungsfrist nach § 24 Abs 6 WEG 2002 wird auch dann (allein) durch das Datum des tatsächlichen Anschlags ausgelöst, wenn die auf dem Anschlag selbst enthaltene Information über den Tag des Anschlags unrichtig ist. Auf eine unrichtige Fristberechnung des Verwalters kommt es nicht an.« Ein falsch genanntes Ende (`.fristendeFehltOderFalsch`) verschiebt die Frist also nicht.
* **OGH 5 Ob 20/16a** (14.6.2016): zur Übersendung mit Hinweis, Tag des Anschlags und Fristende siehe oben; Fehler in diesen Angaben »können Fragen allenfalls im Zusammenhang mit dem Fristenlauf aufwerfen«. Die Frage nach dem Fristenlauf ist seit 5 Ob 183/24h verneint.

## Nicht modelliert

* Das Zustandekommen der Stimmabgabe im Einzelnen (Form und Zugang der Stimmzettel, Rückmeldefrist), die
  Frage, wann allen Wohnungseigentümern Gelegenheit zur Äußerung gegeben ist, im Einzelfall (Parameter), die Eigentümerpartner
  (§ 13 Abs 5: nur gemeinsam; `WEG.Partnerschaft.partnerStimme`) und die Berechnung der Anteile bei
  Stimmrechtsausschluss (§ 24 Abs 3; ob der Ausschluss die Gesamtzahl der Anteile mindert, sagt das
  Gesetz nicht).
* Ob der Beschluss in die ordentliche oder außerordentliche Verwaltung fällt (§§ 28, 29) und die Anfechtung
  nach § 29. Die Wertung „angemessen“ bei der Rücklage.
* Die Zustellung der Übersendung (Anschrift: § 24 Abs 5 Satz 2 und 3), die elektronische Übermittlung
  (Satz 5).
* Die Folgen von Formfehlern im Einzelfall (RS0112201).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 8: Umlaufbeschluss der Eigentümergemeinschaft, § 24 WEG 2002 | `muster_umlaufbeschluss_zulaessig`, `gegenbeispiel_einer_vergessen`, `gegenbeispiel_mehrheit_fehlt`, `ohne_anschlag_keine_frist`, `angaben_zur_frist_aendern_nichts`

namespace AustrianLawLean.Pruefungen.Umlaufbeschluss

open WEG WEG.Frist WEG.Minderheit
open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Ende argKalender)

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

/-- Die Anfechtungsgründe (§ 24 Abs 6: formelle Mängel, Gesetzwidrigkeit, fehlende Mehrheit). -/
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
  deriving DecidableEq, Repr

/-- Die Kundmachung nach § 24 Abs 5 Satz 1 ist unvollständig. Ob das den Beschluss anfechtbar macht, ist nicht entschieden. -/
inductive Kundmachungsluecke where
  /-- § 24 Abs 5 Satz 1: kein Anschlag im Haus. -/
  | keinAnschlag
  /-- § 24 Abs 5 Satz 1: keine Übersendung. -/
  | keineUebersendung
  deriving DecidableEq, Repr

/-- Fehler in den Angaben des § 24 Abs 5 Satz 4: kein Anfechtungsgrund, ändern die Frist nicht (OGH 5 Ob 20/16a, 5 Ob 183/24h). -/
inductive Bekanntmachungsfehler where
  /-- Kein Hinweis auf die Maßgeblichkeit des Anschlags. -/
  | hinweisAnschlagFehlt
  /-- Der Tag des Anschlags ist nicht genannt. -/
  | tagDesAnschlagsFehlt
  /-- Das Ende der Frist ist nicht oder falsch genannt. -/
  | fristendeFehltOderFalsch
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung. -/
inductive Befund where
  /-- Kein Mangel im Rahmen der geprüften Punkte. -/
  | ordnungsgemaess
  /-- § 24 Abs 1 Satz 2: Nicht allen wurde Gelegenheit zur Äußerung gegeben; der Beschluss ist noch
      nicht wirksam. -/
  | nochNichtWirksam
  /-- Es gibt Anfechtungsgründe; innerhalb eines Monats ab Anschlag kann jeder Wohnungseigentümer die gerichtliche
      Feststellung der Rechtsunwirksamkeit beantragen (§ 24 Abs 6). -/
  | anfechtbar (maengel : List Mangel)
  /-- Kein Anfechtungsgrund aus der Abstimmung, aber Anschlag oder Übersendung fehlen; ob das den Beschluss anfechtbar macht, ist offen. -/
  | kundmachungOffen (luecken : List Kundmachungsluecke)
  /-- Nur Fehler in den Angaben zur Frist: kein Anfechtungsgrund. -/
  | nurBekanntmachungsfehler (fehler : List Bekanntmachungsfehler)
  /-- Kein feststehender Mangel; ob das genannte Ende der Frist genügt, ist offen (`fristendeRichtig`). -/
  | fristendeOffen
  deriving DecidableEq, Repr

/-- Das Ende der Frist des § 24 Abs 6, das die Bekanntmachung nennen muss: ein Monat ab dem Anschlag, an einem
    freien Tag der nächste Werktag (`WEG.Minderheit.antragsfristEnde`); `none` ohne Anschlag. -/
def richtigesFristende (e : UmlaufEntwurf) : Option Ende := e.anschlag.map (antragsfristEnde argKalender · 1)

/-- § 24 Abs 5 Satz 4: Ist das genannte Ende der Frist richtig? `ja`, wenn es der feststehende letzte Tag ist;
    `offen`, wenn es der unverschobene Monatstag ist, den ein freier Tag verschiebt (ob das genügt, sagt das Gesetz
    nicht; **Lesart**), oder einer der beiden möglichen letzten Tage bei offenem Karfreitag; sonst `nein`, auch wenn
    nichts oder ein Datum genannt ist, das es nicht gibt (etwa der 29. Februar 2027). Ohne Anschlag gibt es kein Ende zu nennen (`ja`; der Mangel ist `keinAnschlag`). -/
def fristendeRichtig (e : UmlaufEntwurf) : Wertung :=
  match e.anschlag with
  | none => .ja
  | some a =>
    match e.fristendeGenannt with
    | none => .nein
    | some g =>
      let ende := antragsfristEnde argKalender a 1
      if Datum.ofTag (Datum.toTag g) ≠ g then .nein
      else if ende = .am (Datum.toTag g) then .ja
      else if Datum.toTag g = Datum.toTag (a.fristende 1) ∨ Datum.toTag g = ende.frueh ∨ Datum.toTag g = ende.spaet then .offen
      else .nein

/-- Alle Anfechtungsgründe in der Reihenfolge der Stufen. -/
def maengel (e : UmlaufEntwurf) : List Mangel :=
  (if e.informationMehrheitsregeln then [] else [.keineInformationMehrheitsregeln]) ++
  (if e.hinweisSchweigenVerhindertNicht then [] else [.keinHinweisSchweigen]) ++
  (if e.vertretungen.all Vertretung.wirksam then [] else [.vertretungUnwirksam]) ++
  (if e.stimmrechtBeachtet then [] else [.stimmrechtMissachtet]) ++
  (if Beschluss.beschlossen e.gesamt e.ja e.nein then [] else [.mehrheitFehlt])

/-- Fehlender Anschlag und fehlende Übersendung. -/
def kundmachungsluecken (e : UmlaufEntwurf) : List Kundmachungsluecke :=
  (if e.anschlag.isSome then [] else [.keinAnschlag]) ++
  (if e.uebersandt then [] else [.keineUebersendung])

/-- Fehler in den Angaben des Abs 5 Satz 4. Sie gehören zum übersendeten Beschluss: Ohne Übersendung wird keiner gemeldet, ohne
    Anschlag gibt es weder einen Tag noch ein Ende zu nennen. -/
def bekanntmachungsfehler (e : UmlaufEntwurf) : List Bekanntmachungsfehler :=
  if !e.uebersandt then [] else
  (if e.hinweisAnschlagMassgeblich then [] else [.hinweisAnschlagFehlt]) ++
  (if e.tagDesAnschlagsGenannt || e.anschlag.isNone then [] else [.tagDesAnschlagsFehlt]) ++
  (match fristendeRichtig e with
   | .nein => [.fristendeFehltOderFalsch]
   | _ => [])

/-- Die Prüfung: Ohne Gelegenheit für alle ist der Beschluss noch nicht wirksam; sonst entscheiden die Anfechtungsgründe; ohne solche
    bleibt bei fehlendem Anschlag oder fehlender Übersendung offen, was folgt. Fehler in den Angaben zur Frist machen den Beschluss
    nicht anfechtbar. -/
def pruefe (e : UmlaufEntwurf) : Befund :=
  if !e.alleHabenGelegenheit then .nochNichtWirksam
  else match maengel e with
    | [] =>
      match kundmachungsluecken e with
      | [] =>
        match bekanntmachungsfehler e with
        | [] => if fristendeRichtig e = .offen then .fristendeOffen else .ordnungsgemaess
        | f => .nurBekanntmachungsfehler f
      | l => .kundmachungOffen l
    | m => .anfechtbar m

/-- Ende der Frist des Abs 6, falls angeschlagen wurde; sonst beginnt die Frist nicht. -/
def anfechtungsfristEnde (e : UmlaufEntwurf) : Option Ende := richtigesFristende e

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
    anfechtungsfristEnde musterUmlaufbeschluss = some (.am (Datum.toTag ⟨2027, 3, 10⟩)) ∧
    Beschluss.beschlossen 1000 620 80 = true ∧
    Verwaltung.ruecklageBefund (115 * 100000 / 100) 100000 112 false = .mindestbetragErreicht ∧
    anfechtungInFrist ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    anfechtungInFrist ⟨2027, 2, 10⟩ ⟨2027, 3, 11⟩ = .nein := by
  decide +kernel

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
  decide +kernel

/-- **Frage:** Gegenbeispiel 2 (einer wurde vergessen): Ein Wohnungseigentümer hat den Stimmzettel nie
    erhalten; die übrigen 19 haben mit 620 Ja und 80 Nein abgestimmt. Ist der Beschluss gefasst?
    **Antwort:** Nein, noch nicht wirksam (`.nochNichtWirksam`). Nach § 24 Abs 1 Satz 2 WEG ist ein Beschluss
    erst wirksam, nachdem allen Wohnungseigentümern Gelegenheit zur Äußerung gegeben wurde; beim
    Umlaufbeschluss kommt die Entscheidung nach OGH RS0108769 erst zustande, wenn auch dem letzten
    Miteigentümer Gelegenheit geboten wurde. Bis dahin sind die Abstimmenden auch nicht an ihre
    Erklärung gebunden. -/
theorem gegenbeispiel_einer_vergessen :
    pruefe { musterUmlaufbeschluss with alleHabenGelegenheit := false } = .nochNichtWirksam := by
  decide +kernel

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
  decide +kernel

/-- **Frage:** Gegenbeispiel 4 (nur per Post): Das Ergebnis wird allen Wohnungseigentümern übersandt, aber
    nicht im Haus angeschlagen. Ab wann läuft die Anfechtungsfrist?
    **Antwort:** Sie läuft nicht. Die Frist des § 24 Abs 6 WEG beginnt mit dem Anschlag nach Abs 5; ohne
    Anschlag fehlt der Beginn (`anfechtungsfristEnde = none`). Die Übersendung allein setzt keine Frist in Gang. Ob der
    fehlende Anschlag den Beschluss anfechtbar macht, hat der OGH nicht entschieden (`.kundmachungOffen`). -/
theorem gegenbeispiel_nur_per_post :
    pruefe { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none }
      = .kundmachungOffen [.keinAnschlag] ∧
    anfechtungsfristEnde { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none } = none := by
  decide +kernel

/-- **Frage:** Gegenbeispiel 5 (Übersendung ohne Fristhinweis): Das übersendete Beschlussergebnis enthält
    keinen Hinweis, dass der Anschlag für den Fristbeginn maßgeblich ist, und nennt weder den Tag des
    Anschlags noch das Fristende. Ist der Beschluss deshalb anfechtbar?
    **Antwort:** Nein. Das sind drei Fehler in der Bekanntmachung (§ 24 Abs 5 Satz 4 WEG), aber kein Anfechtungsgrund. Die
    Frist läuft ab dem tatsächlichen Anschlag (OGH 5 Ob 20/16a; 5 Ob 183/24h, Rz 20 und 37). -/
theorem gegenbeispiel_ohne_fristhinweis :
    pruefe { musterUmlaufbeschluss with hinweisAnschlagMassgeblich := false, tagDesAnschlagsGenannt := false, fristendeGenannt := none }
      = .nurBekanntmachungsfehler [.hinweisAnschlagFehlt, .tagDesAnschlagsFehlt, .fristendeFehltOderFalsch] ∧
    anfechtungsfristEnde { musterUmlaufbeschluss with hinweisAnschlagMassgeblich := false, tagDesAnschlagsGenannt := false, fristendeGenannt := none }
      = anfechtungsfristEnde musterUmlaufbeschluss := by
  decide +kernel

/-- **Frage:** Gegenbeispiel 6 (falsches Fristende): Bei Anschlag am 31. Jänner 2027 wird als Fristende der
    3. März genannt, oder bei Anschlag am 10. Februar der 10. April. Ist das richtig?
    **Antwort:** Nein. Die Frist beträgt einen Monat ab Anschlag (§ 24 Abs 6 WEG). Bei Anschlag am 10. Februar
    endet sie am 10. März, bei Anschlag am 31. Jänner rechnerisch am 28. Februar 2027; das ist ein Sonntag, das
    Ende ist der Montag, 1. März (§ 903 ABGB, Art 5 EuFrÜb). Der 10. April, der 3. März und ein Datum, das es
    nicht gibt, sind der Fehler `.fristendeFehltOderFalsch` in der Bekanntmachung (kein Anfechtungsgrund); zum 28. Februar siehe `fristende_am_sonntag_offen`. -/
theorem gegenbeispiel_falsches_fristende :
    pruefe { musterUmlaufbeschluss with fristendeGenannt := some ⟨2027, 4, 10⟩ }
      = .nurBekanntmachungsfehler [.fristendeFehltOderFalsch] ∧
    pruefe { musterUmlaufbeschluss with anschlag := some ⟨2027, 1, 31⟩, fristendeGenannt := some ⟨2027, 3, 3⟩ }
      = .nurBekanntmachungsfehler [.fristendeFehltOderFalsch] ∧
    pruefe { musterUmlaufbeschluss with anschlag := some ⟨2027, 1, 31⟩, fristendeGenannt := some ⟨2027, 3, 1⟩ }
      = .ordnungsgemaess ∧
    pruefe { musterUmlaufbeschluss with anschlag := some ⟨2027, 1, 31⟩, fristendeGenannt := some ⟨2027, 2, 29⟩ }
      = .nurBekanntmachungsfehler [.fristendeFehltOderFalsch] := by
  decide +kernel

/-- **Frage:** Am 31. Jänner 2027 wurde angeschlagen und in der Bekanntmachung steht „28. Februar 2027“ als Ende
    der Frist. Ist das ein Mangel?
    **Antwort:** Offen. Der 28. Februar ist der Monatstag, aber ein Sonntag; der Antrag ist noch am Montag, 1. März
    rechtzeitig (§ 903 ABGB, Art 5 EuFrÜb). Ob § 24 Abs 5 Satz 4 WEG mit dem Wort ‚Ende‘ („das sich daraus
    ergebende Ende der Frist“)
    den verschobenen Tag verlangt, sagt das Gesetz nicht; eine Entscheidung dazu ist nicht bekannt. -/
theorem fristende_am_sonntag_offen :
    pruefe { musterUmlaufbeschluss with anschlag := some ⟨2027, 1, 31⟩, fristendeGenannt := some ⟨2027, 2, 28⟩ }
      = .fristendeOffen := by
  decide +kernel

/-- **Karfreitag:** Anschlag am 26. Februar 2027, das Monatsende ist der Karfreitag, 26. März. Genannt der 26. oder
    der 30. März: offen; der 29. März (Ostermontag, ein Feiertag) und der 31. März sind falsch. -/
theorem fristende_karfreitag :
    fristendeRichtig { musterUmlaufbeschluss with anschlag := some ⟨2027, 2, 26⟩, fristendeGenannt := some ⟨2027, 3, 26⟩ } = .offen ∧
    fristendeRichtig { musterUmlaufbeschluss with anschlag := some ⟨2027, 2, 26⟩, fristendeGenannt := some ⟨2027, 3, 30⟩ } = .offen ∧
    fristendeRichtig { musterUmlaufbeschluss with anschlag := some ⟨2027, 2, 26⟩, fristendeGenannt := some ⟨2027, 3, 29⟩ } = .nein ∧
    fristendeRichtig { musterUmlaufbeschluss with anschlag := some ⟨2027, 2, 26⟩, fristendeGenannt := some ⟨2027, 3, 31⟩ } = .nein := by
  decide +kernel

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
  decide +kernel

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

/-- Die Angaben zur Frist im übersendeten Beschluss ändern weder die Anfechtungsgründe noch das Ende der Frist, gleich was sie
    sagen (OGH 5 Ob 20/16a, 5 Ob 183/24h). -/
theorem angaben_zur_frist_aendern_nichts (e : UmlaufEntwurf) (h t : Bool) (f : Option Tag) :
    maengel { e with hinweisAnschlagMassgeblich := h, tagDesAnschlagsGenannt := t, fristendeGenannt := f } = maengel e ∧
    anfechtungsfristEnde { e with hinweisAnschlagMassgeblich := h, tagDesAnschlagsGenannt := t, fristendeGenannt := f }
      = anfechtungsfristEnde e := ⟨rfl, rfl⟩

/-- Ohne Anschlag gibt es nie `.ordnungsgemaess` und keinen Beginn der Anfechtungsfrist. -/
theorem ohne_anschlag_keine_frist (e : UmlaufEntwurf) (h : e.anschlag = none) :
    anfechtungsfristEnde e = none ∧ pruefe e ≠ .ordnungsgemaess := by
  refine ⟨by simp [anfechtungsfristEnde, richtigesFristende, h], ?_⟩
  unfold pruefe
  split
  · simp
  · cases hm : maengel e with
    | cons m ms => simp
    | nil =>
      have hl : kundmachungsluecken e = .keinAnschlag :: (if e.uebersandt then [] else [.keineUebersendung]) := by
        simp [kundmachungsluecken, h]
      simp [hl]

/-- Das Muster hat in allen Stufen Spielraum: Jeder der Befunde kommt vor (`fristendeOffen` siehe
    `fristende_am_sonntag_offen`). -/
theorem befunde_erreichbar :
    pruefe musterUmlaufbeschluss = .ordnungsgemaess ∧
    pruefe { musterUmlaufbeschluss with alleHabenGelegenheit := false } = .nochNichtWirksam ∧
    pruefe { musterUmlaufbeschluss with uebersandt := false } = .kundmachungOffen [.keineUebersendung] ∧
    pruefe { musterUmlaufbeschluss with tagDesAnschlagsGenannt := false } = .nurBekanntmachungsfehler [.tagDesAnschlagsFehlt] ∧
    pruefe { musterUmlaufbeschluss with ja := 300 } = .anfechtbar [.mehrheitFehlt] := by
  decide +kernel

/-! ## Der Prüfbericht als Text

Nur Ausgabe: Die Funktionen unten machen aus dem Befund von `pruefe` einen lesbaren Bericht (Norm mit RIS-Dokumentnummer,
Rechtsfolge, Ende der Anfechtungsfrist). Sie ändern an der Prüfung nichts. Die Seite »Ausprobieren: Umlaufbeschluss« der
Webseite zeigt die Ausgabe der `#eval`-Zeilen am Ende. -/

/-- Ein Tag als „10. 2. 2027“. -/
def tagText (t : Tag) : String := s!"{t.tag}. {t.monat}. {t.jahr}"

/-- Der letzte Tag der Frist als Text; bei offenem Karfreitag beide Möglichkeiten. -/
def endeText : Ende → String
  | .am t => tagText (Datum.ofTag t)
  | .offen f s => s!"{tagText (Datum.ofTag f)} oder {tagText (Datum.ofTag s)} (offen: Karfreitag)"

/-- Beschreibung und Norm eines Anfechtungsgrunds (alle in § 24 WEG 2002, NOR40240614). -/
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

/-- Beschreibung einer Lücke in der Kundmachung samt Folge für die Frist. -/
def lueckeText : Kundmachungsluecke → String × String
  | .keinAnschlag =>
      ("Der Beschluss wurde nicht im Haus angeschlagen.",
       "Die Monatsfrist des § 24 Abs 6 WEG beginnt nicht zu laufen (OGH RS0130029; 5 Ob 183/24h).")
  | .keineUebersendung =>
      ("Der Beschluss wurde nicht jedem Wohnungseigentümer schriftlich übersandt.",
       "Die Frist läuft dennoch ab dem Anschlag (OGH 5 Ob 183/24h).")

/-- Beschreibung eines Fehlers in der Bekanntmachung. -/
def fehlerText : Bekanntmachungsfehler → String
  | .hinweisAnschlagFehlt =>
      "Der übersendete Beschluss weist nicht darauf hin, dass der Anschlag für den Beginn der Anfechtungsfrist maßgeblich ist."
  | .tagDesAnschlagsFehlt => "Der übersendete Beschluss nennt den Tag des Anschlags nicht."
  | .fristendeFehltOderFalsch => "Das Ende der Anfechtungsfrist ist nicht oder falsch genannt."

/-- Ein Anfechtungsgrund als Block des Prüfberichts (Nummer `i`). -/
def mangelBlock (i : Nat) (m : Mangel) : String :=
  let (text, norm) := mangelText m
  String.intercalate "\n"
    [s!"[{i}] {text}",
     s!"    Norm:         {norm} (NOR40240614)",
     "    Rechtsfolge:  Der Beschluss ist anfechtbar (§ 24 Abs 6 WEG: formelle Mängel, Gesetzwidrigkeit oder fehlende Mehrheit); ob ein Formfehler ihn unwirksam macht, hängt vom Einzelfall ab (OGH RS0112201).",
     "    Frist:        ein Monat ab dem Anschlag (§ 24 Abs 6 WEG)"]

/-- Eine Lücke in der Kundmachung als Block (Nummer `i`). -/
def lueckeBlock (i : Nat) (l : Kundmachungsluecke) : String :=
  let (text, frist) := lueckeText l
  String.intercalate "\n"
    [s!"[{i}] {text}",
     "    Norm:         § 24 Abs 5 Satz 1 WEG (NOR40240614)",
     "    Rechtsfolge:  Ob der Beschluss deshalb anfechtbar ist, ist offen.",
     s!"    Frist:        {frist}"]

/-- Ein Fehler in der Bekanntmachung als Block (Nummer `i`). -/
def fehlerBlock (i : Nat) (f : Bekanntmachungsfehler) : String :=
  String.intercalate "\n"
    [s!"[{i}] {fehlerText f}",
     "    Norm:         § 24 Abs 5 Satz 4 WEG (NOR40240614)",
     "    Rechtsfolge:  Fehler in der Bekanntmachung, kein Anfechtungsgrund; die Frist ändert sich nicht (OGH 5 Ob 20/16a, 5 Ob 183/24h). Der Verwalter kann allenfalls haften."]

/-- Der Prüfbericht für den Umlaufbeschluss `e` mit der Überschrift `titel`. -/
def bericht (titel : String) (e : UmlaufEntwurf) : String :=
  let frist :=
    match e.anschlag, anfechtungsfristEnde e with
    | some a, some t => s!"Anschlag am {tagText a}; Ende der Anfechtungsfrist (§ 24 Abs 6 WEG): {endeText t}."
    | _, _ => "Kein Anschlag: Die Anfechtungsfrist des § 24 Abs 6 WEG beginnt nicht zu laufen."
  let ergebnis :=
    match pruefe e with
    | .ordnungsgemaess => "kein Mangel; der Beschluss ist im Modell ordnungsgemäß"
    | .nochNichtWirksam =>
        "Der Beschluss ist noch nicht wirksam: Nicht allen Wohnungseigentümern wurde Gelegenheit zur Äußerung gegeben (§ 24 Abs 1 Satz 2 WEG, OGH RS0108769)"
    | .fristendeOffen =>
        "kein feststehender Mangel; ob das genannte Ende der Anfechtungsfrist genügt, ist offen (§ 24 Abs 5 Satz 4 WEG)"
    | .kundmachungOffen _ => "Die Kundmachung ist unvollständig; ob der Beschluss deshalb anfechtbar ist, ist offen"
    | .nurBekanntmachungsfehler _ => "Fehler in der Bekanntmachung; sie machen den Beschluss nicht anfechtbar"
    | .anfechtbar m => s!"{m.length} {if m.length == 1 then "Anfechtungsgrund" else "Anfechtungsgründe"}; der Beschluss ist anfechtbar (§ 24 Abs 6 WEG)"
  let gelegenheit : Bool := decide (pruefe e ≠ .nochNichtWirksam)
  let ms := if gelegenheit then maengel e else []
  let ls := if gelegenheit then kundmachungsluecken e else []
  let fs := if gelegenheit then bekanntmachungsfehler e else []
  let bloecke :=
    ms.map (fun m i => mangelBlock i m) ++ ls.map (fun l i => lueckeBlock i l) ++ fs.map (fun f i => fehlerBlock i f)
  let kopf :=
    [s!"PRÜFBERICHT: {titel}",
     s!"Anteile: {e.gesamt} insgesamt, {e.ja} Ja, {e.nein} Nein.",
     frist,
     s!"Ergebnis: {ergebnis}."]
  let hinweis :=
    if !bloecke.isEmpty ∧ e.uebersandt ∧ fristendeRichtig e = .offen then
      ["Offen ist außerdem, ob das genannte Ende der Anfechtungsfrist genügt (§ 24 Abs 5 Satz 4 WEG).", ""]
    else []
  String.intercalate "\n" (kopf ++ [""] ++ hinweis ++ (bloecke.zipIdx.map fun (b, i) => b (i + 1) ++ "\n") ++
    ["Keine Rechtsauskunft. Die Prüfung nennt die Mängel; sie sagt nicht, wie ein Gericht entscheidet."])

/-! ## Der erfundene Umlaufbeschluss mit Mängeln -/

/-- **Der Entwurf mit Mängeln:** Der „knappe“ Vorschlag ohne beide Hinweise zu den Mehrheitsregeln, eine Vertretung ohne
    schriftliche Vollmacht, nur 300 Ja gegen 100 Nein von 1000 Anteilen, kein Hinweis auf die Maßgeblichkeit des Anschlags,
    kein Tag des Anschlags und ein um einen Tag zu spät genanntes Ende der Frist. -/
def beispielEntwurf : UmlaufEntwurf :=
  { musterUmlaufbeschluss with
      informationMehrheitsregeln := false
      hinweisSchweigenVerhindertNicht := false
      ja := 300
      nein := 100
      vertretungen := [{ schriftlicheVollmacht := false }]
      hinweisAnschlagMassgeblich := false
      tagDesAnschlagsGenannt := false
      fristendeGenannt := some ⟨2027, 3, 11⟩ }

/-- Der Entwurf mit Mängeln hat genau diese vier Anfechtungsgründe und drei Fehler in der Bekanntmachung. -/
theorem beispiel_entwurf_maengel :
    pruefe beispielEntwurf =
      .anfechtbar [.keineInformationMehrheitsregeln, .keinHinweisSchweigen, .vertretungUnwirksam, .mehrheitFehlt] ∧
    bekanntmachungsfehler beispielEntwurf =
      [.hinweisAnschlagFehlt, .tagDesAnschlagsFehlt, .fristendeFehltOderFalsch] := by
  decide +kernel

/-- Ohne Anschlag bleibt offen, ob der Beschluss anfechtbar ist; mit Missachtung des Stimmrechtsausschlusses und ohne Übersendung
    ist der Stimmrechtsverstoß der Anfechtungsgrund. Mit `beispiel_entwurf_maengel` kommt jede Art von Befund in einem Bericht der
    Webseite vor. -/
theorem beispiel_uebrige_maengel :
    pruefe { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none } = .kundmachungOffen [.keinAnschlag] ∧
    pruefe { musterUmlaufbeschluss with stimmrechtBeachtet := false, uebersandt := false } =
      .anfechtbar [.stimmrechtMissachtet] ∧
    kundmachungsluecken { musterUmlaufbeschluss with stimmrechtBeachtet := false, uebersandt := false } = [.keineUebersendung] := by
  decide +kernel

/-- Ein Tag mit ausgeschriebenem Monat, österreichisch „10. Februar 2027“ (der Bericht oben schreibt dagegen
    „10. 2. 2027“, `tagText`). Eine ungültige Monatsnummer bleibt eine Zahl. -/
def tagTextLang (t : Tag) : String :=
  let monate := ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober",
    "November", "Dezember"]
  let monat := if 1 ≤ t.monat then (monate[t.monat - 1]?).getD (toString t.monat) else toString t.monat
  s!"{t.tag}. {monat} {t.jahr}"

/-- Die Art einer Vertretung, so wie `Vertretung.wirksam` (§ 24 Abs 2 Satz 2) sie unterscheidet; der Text des
    Dokuments leitet sich daraus ab. -/
inductive VertretungsArt where
  /-- schriftliche Vollmacht, höchstens drei Jahre alt -/
  | vollmacht
  /-- Vorsorgevollmacht oder Erwachsenenvertretung -/
  | vorsorge
  /-- Vollmacht zu alt, aber vom Eigentümer nachträglich genehmigt -/
  | zuAltGenehmigt
  /-- Vollmacht zu alt und nicht nachträglich genehmigt -/
  | zuAltNichtGenehmigt
  /-- ohne schriftliche Vollmacht, aber nachträglich genehmigt -/
  | ohneGenehmigt
  /-- ohne schriftliche Vollmacht und nicht nachträglich genehmigt -/
  | ohneNichtGenehmigt
  deriving DecidableEq, Repr

/-- Die Art in der Reihenfolge, in der `Vertretung.wirksam` prüft: erst die Vollmacht allein (dieselbe Funktion
    `vertretungWirksam` mit den übrigen Gründen auf `false`), dann Vorsorgevollmacht oder Erwachsenenvertretung, dann die
    nachträgliche Genehmigung. -/
def Vertretung.art (v : Vertretung) : VertretungsArt :=
  if vertretungWirksam v.schriftlicheVollmacht v.vollmachtAlterMonate false false then .vollmacht
  else if v.vorsorgeOderErwachsenenvertretung then .vorsorge
  else if v.schriftlicheVollmacht then (if v.nachtraeglichGenehmigt then .zuAltGenehmigt else .zuAltNichtGenehmigt)
  else if v.nachtraeglichGenehmigt then .ohneGenehmigt else .ohneNichtGenehmigt

/-- Ob eine Vertretung dieser Art nach § 24 Abs 2 Satz 2 wirksam ist. -/
def VertretungsArt.wirksam : VertretungsArt → Bool
  | .vollmacht | .vorsorge | .zuAltGenehmigt | .ohneGenehmigt => true
  | .zuAltNichtGenehmigt | .ohneNichtGenehmigt => false

/-- Der Text sagt über jede Vertretung dasselbe wie `Vertretung.wirksam`: Die Art ist genau dann wirksam, wenn die
    Vertretung es ist. -/
theorem Vertretung.art_wirksam (v : Vertretung) : v.art.wirksam = v.wirksam := by
  obtain ⟨a, n, b, c⟩ := v
  by_cases h : n ≤ 36 <;> cases a <;> cases b <;> cases c <;>
    simp [Vertretung.art, Vertretung.wirksam, VertretungsArt.wirksam, vertretungWirksam, h]

/-- Alle Arten, in der Reihenfolge des Textes. -/
def VertretungsArt.alle : List VertretungsArt :=
  [.vollmacht, .vorsorge, .zuAltGenehmigt, .zuAltNichtGenehmigt, .ohneGenehmigt, .ohneNichtGenehmigt]

/-- Jede Vertretung hat eine Art in `VertretungsArt.alle`; im Text fällt also keine Vertretung weg. -/
theorem Vertretung.art_mem_alle (v : Vertretung) : v.art ∈ VertretungsArt.alle := by
  cases h : v.art <;> simp [VertretungsArt.alle]

/-- Die Beschreibung einer Vertretung dieser Art, wie sie hinter „abgegeben“ im Text steht. -/
def VertretungsArt.text : VertretungsArt → String
  | .vollmacht => "mit schriftlicher Vollmacht abgegeben"
  | .vorsorge => "mit Vorsorgevollmacht oder Erwachsenenvertretung abgegeben"
  | .zuAltGenehmigt => "mit einer mehr als drei Jahre alten schriftlichen Vollmacht abgegeben und vom Eigentümer nachträglich genehmigt"
  | .zuAltNichtGenehmigt => "mit einer mehr als drei Jahre alten schriftlichen Vollmacht abgegeben und vom Eigentümer nicht nachträglich genehmigt"
  | .ohneGenehmigt => "ohne schriftliche Vollmacht abgegeben und vom Eigentümer nachträglich genehmigt"
  | .ohneNichtGenehmigt => "ohne schriftliche Vollmacht abgegeben und vom Eigentümer nicht nachträglich genehmigt"

/-- Ein Satz über alle Vertretungen einer Art (Einzahl bei einer, sonst Mehrzahl mit Anzahl); leer, wenn es keine gibt. -/
def vertretungsSatz (vs : List Vertretung) (a : VertretungsArt) : String :=
  match (vs.filter fun v => v.art == a).length with
  | 0 => ""
  | 1 => s!" Eine Stimme wurde durch eine Vertreterin {a.text}."
  | n => s!" {n} Stimmen wurden durch Vertreterinnen {a.text}."

/-- Ja-Satz oder Nein-Satz je nach Feld. -/
def janein (b : Bool) (ja nein : String) : String := if b then ja else nein

/-- Der Umlaufbeschluss als Text, erzeugt direkt aus den Feldern des geprüften `UmlaufEntwurf`
    (kein Auseinanderlaufen zwischen Dokumenttext und Lean-Wert, Issue #903). Jedes Feld, das `pruefe` liest,
    kommt als Satz vor; die Vertretungen werden nach ihrer Art (`Vertretung.art`, gleich wirksam wie
    `Vertretung.wirksam`) und mit ihrer Anzahl genannt. -/
def formularText (e : UmlaufEntwurf) : String :=
  let vorschlagText :=
    janein e.informationMehrheitsregeln
      " Der Vorschlag enthält die Information über die gesetzlichen Regelungen über die Stimmenmehrheit."
      " Der Vorschlag enthält keine Information über die gesetzlichen Regelungen über die Stimmenmehrheit." ++
    janein e.hinweisSchweigenVerhindertNicht
      " Der Vorschlag enthält den Hinweis, dass auch ein mehrheitliches Unterbleiben der Stimmabgabe eine wirksame Beschlussfassung nicht jedenfalls verhindert."
      " Der Vorschlag enthält keinen Hinweis, dass auch ein mehrheitliches Unterbleiben der Stimmabgabe eine wirksame Beschlussfassung nicht jedenfalls verhindert."
  let uebrigeText := if e.ja + e.nein < e.gesamt then ", die übrigen nicht geantwortet" else ""
  let vText := String.join (VertretungsArt.alle.map (vertretungsSatz e.vertretungen))
  let abstimmungText :=
    janein e.alleHabenGelegenheit
      " Allen Wohnungseigentümern wurde Gelegenheit zur Äußerung gegeben."
      " Nicht allen Wohnungseigentümern wurde Gelegenheit zur Äußerung gegeben." ++
    janein e.stimmrechtBeachtet
      " Ein Stimmrechtsausschluss in eigener Sache (§ 24 Abs 3 WEG) wurde beachtet."
      " Ein Stimmrechtsausschluss in eigener Sache (§ 24 Abs 3 WEG) wurde missachtet."
  let anschlagText :=
    match e.anschlag with
    | some a => s!"Der Beschluss wurde am {tagTextLang a} im Haus angeschlagen"
    | none => "Der Beschluss wurde nicht im Haus angeschlagen"
  let uebersandtText :=
    janein e.uebersandt "und allen Eigentümern übersandt." "und nicht allen Eigentümern übersandt."
  let bekanntmachungText :=
    janein e.hinweisAnschlagMassgeblich
      " Der Beschluss enthält den Hinweis, dass der Anschlag für den Beginn der Anfechtungsfrist maßgeblich ist."
      " Der Beschluss enthält keinen Hinweis, dass der Anschlag für den Beginn der Anfechtungsfrist maßgeblich ist." ++
    janein e.tagDesAnschlagsGenannt " Er nennt den Tag des Anschlags." " Er nennt den Tag des Anschlags nicht."
  let fristText :=
    match e.fristendeGenannt with
    | some f => s!"Der Beschluss kann bis {tagTextLang f} angefochten werden."
    | none => "Ein Ende der Anfechtungsfrist ist nicht genannt."
  String.intercalate "\n"
    ["UMLAUFBESCHLUSS (erfundener Entwurf der Eigentümergemeinschaft Mustergasse 12, 1010 Wien)",
     s!"1. Vorschlag: Der Rücklagenbeitrag wird auf 1,15 Euro je Quadratmeter Nutzfläche und Monat erhöht. Bitte ankreuzen: Ja / Nein.{vorschlagText}",
     s!"2. Abstimmung: Von {e.gesamt} Anteilen haben {e.ja} mit Ja und {e.nein} mit Nein gestimmt{uebrigeText}.{vText}{abstimmungText}",
     s!"3. Anschlag: {anschlagText} {uebersandtText}{bekanntmachungText}",
     s!"4. Anfechtung: {fristText}"]

/-- Ein Dokumenttext mit Überschrift für die Ausgabe, die nur der Schnappschuss prüft (nicht die Webseite). -/
def zusatzText (titel : String) (e : UmlaufEntwurf) : String :=
  s!"ZUSATZ-SCHNAPPSCHUSS: {titel}\n{formularText e}"

#eval IO.println (formularText beispielEntwurf)
#eval IO.println (bericht "Umlaufbeschluss mit Mängeln (beispielEntwurf)" beispielEntwurf)
#eval IO.println (bericht "Muster-Umlaufbeschluss (musterUmlaufbeschluss, ordnungsgemäß)" musterUmlaufbeschluss)
#eval IO.println (bericht "Einem Eigentümer wurde die Gelegenheit nicht gegeben"
  { musterUmlaufbeschluss with alleHabenGelegenheit := false })
#eval IO.println (bericht "Der Beschluss wurde nicht im Haus angeschlagen"
  { musterUmlaufbeschluss with anschlag := none, fristendeGenannt := none })
#eval IO.println (bericht "Die übrigen Fälle: Stimmrecht und Übersendung"
  { musterUmlaufbeschluss with stimmrechtBeachtet := false, uebersandt := false })

-- NUR SCHNAPPSCHUSS: Ab hier steht die Ausgabe nicht auf der Webseite (site/build.py schneidet sie ab), sie hält nur
-- die Zweige von `formularText` im Schnappschuss fest.
#eval IO.println (zusatzText "Muster-Umlaufbeschluss (ordnungsgemäß, zwei Vertretungen mit Vollmacht)" musterUmlaufbeschluss)
#eval IO.println (zusatzText "Vertretungen aller Arten, alte Vollmacht"
  { musterUmlaufbeschluss with
      vertretungen :=
        [{}, { vollmachtAlterMonate := 48 }, { vollmachtAlterMonate := 48, nachtraeglichGenehmigt := true },
         { vollmachtAlterMonate := 48, nachtraeglichGenehmigt := true },
         { schriftlicheVollmacht := false, vorsorgeOderErwachsenenvertretung := true },
         { schriftlicheVollmacht := false, nachtraeglichGenehmigt := true },
         { schriftlicheVollmacht := false }] })
#eval IO.println (zusatzText "Alle Anteile abgegeben, jeder Hinweis fehlt, Gelegenheit und Stimmrecht verletzt, ohne Anschlag"
  { musterUmlaufbeschluss with
      ja := 700, nein := 300, vertretungen := [{ vollmachtAlterMonate := 40 }],
      alleHabenGelegenheit := false, informationMehrheitsregeln := false, hinweisSchweigenVerhindertNicht := false,
      stimmrechtBeachtet := false, anschlag := none, uebersandt := false, hinweisAnschlagMassgeblich := false,
      tagDesAnschlagsGenannt := false, fristendeGenannt := none })

end AustrianLawLean.Pruefungen.Umlaufbeschluss
