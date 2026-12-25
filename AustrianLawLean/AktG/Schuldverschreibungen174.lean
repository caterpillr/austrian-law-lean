import AustrianLawLean.AktG.GenehmigtesKapital169

/-!
# Wandel- und Gewinnschuldverschreibungen, Genussrechte (§ 174 AktG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 174 (`NOR40109295`).

Zitate:
* **§ 174 AktG:**
  * § 174 Abs 1 Satz 1: „Die Ausgabe von Schuldverschreibungen, bei denen den Gläubigern ein Umtausch- oder Bezugsrecht auf Aktien eingeräumt wird (Wandelschuldverschreibungen), oder von Schuldverschreibungen, bei denen die Rechte der Gläubiger mit Gewinnanteilen von Aktionären in Verbindung gebracht werden (Gewinnschuldverschreibungen), ist nur auf Grund eines Beschlusses der Hauptversammlung zulässig.“
  * § 174 Abs 1 Satz 2: „Der Beschluß bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 174 Abs 1 Satz 3: „Die Satzung kann diese Mehrheit durch eine andere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 174 Abs 1 Satz 4: „§ 149 Abs. 2 gilt sinngemäß.“
  * § 174 Abs 2 Satz 1: „Eine Ermächtigung des Vorstands zur Ausgabe von Wandelschuldverschreibungen kann höchstens für fünf Jahre erteilt werden.“
  * § 174 Abs 2 Satz 2: „Der Vorstand und der Vorsitzende des Aufsichtsrats oder dessen Stellvertreter haben den Beschluß über die Ausgabe der Wandelschuldverschreibungen, der Vorstand überdies spätestens innerhalb eines Monats nach Ablauf des Geschäftsjahres eine Erklärung darüber bei dem zuständigen Gericht zu hinterlegen, in welchem Umfang im abgelaufenen Geschäftsjahr Wandelschuldverschreibungen ausgegeben worden sind.“
  * § 174 Abs 2 Satz 3: „Ein Hinweis auf den Beschluß und die Erklärung sind zu veröffentlichen.“
  * § 174 Abs 3: „Abs. 1 gilt sinngemäß für die Gewährung von Genußrechten.“
  * § 174 Abs 4: „Auf Wandelschuldverschreibungen, Gewinnschuldverschreibungen und Genußrechte haben die Aktionäre ein Bezugsrecht; § 153 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: ‚AktG §174‘ (5 Treffer), Suchworte ‚Genussrecht Bezugsrecht‘ (Rechtssätze 0, Entscheidungstexte 1, nicht gelesen). VwGH und VfGH: nicht abgefragt.

* § 174, OGH **RS0117291** (`ECLI:AT:OGH0002:2003:RS0117291`, zuletzt 2015): »Die rechtliche Ausgestaltung der Genussrechte nach § 174 AktG unterliegt keiner besonderen gesetzlichen Regelung.« Nicht gerechnet: Der Inhalt eines Genussrechts ist Vertragssache.
* § 174, OGH **RS0117292** (`ECLI:AT:OGH0002:2003:RS0117292`): »Das auf Einräumung von Genussrechten gerichtete Rechtsgeschäft ist ein Vertrag sui generis und begründet ein Dauerschuldverhältnis.« Nicht gerechnet.
* § 174, OGH **RS0129728** (`ECLI:AT:OGH0002:2014:RS0129728`, 5Ob4/14w): »Das im Kern unverzichtbare Kündigungsrecht bei Dauerschuldverhältnissen gilt grundsätzlich auch für „obligationsähnliche“ Genussrechtsverhältnisse.« Nicht gerechnet (Vertragsrecht).

Die übrigen zwei Treffer sind nicht zitiert.

## Spannungen

**Wortlautfragen (§ 174):**

* **Was zu veröffentlichen ist (§ 174 Abs 2 Satz 3):** ‚Ein Hinweis auf den Beschluß und die Erklärung sind zu veröffentlichen.‘ Wegen ‚sind‘ liest das Modell zwei Gegenstände, den Hinweis auf den Beschluss und die Erklärung selbst. Die zweite Lesart (nur ein Hinweis auf Beschluss und Erklärung) passt nicht zur Mehrzahl, wird aber nicht ausgeschlossen.
* **Beginn der fünf Jahre:** Abs 2 sagt nur, dass eine Ermächtigung höchstens für fünf Jahre erteilt werden kann, nicht ab wann (anders § 169: ab Eintragung). `ermaechtigungsdauer174` prüft nur die Dauer und rechnet kein Ende.
* **Fünf Jahre nur für Wandelschuldverschreibungen:** Für Gewinnschuldverschreibungen und Genussrechte nennt das Gesetz keine Höchstdauer.

## Befunde

Eine Wandelschuldverschreibung ist ein Wertpapier über ein Darlehen an die Gesellschaft mit dem Recht, es in Aktien umzutauschen oder Aktien dazu zu beziehen. Ein Genussrecht ist ein vertragliches Recht auf Geld, etwa auf einen Anteil am Gewinn, ohne Stimmrecht und ohne Mitgliedschaft.

* **Nur die Hauptversammlung (`ohne_beschluss_unzulaessig174`):** Die Ausgabe braucht einen Beschluss der Hauptversammlung, auch bei Genussrechten.
* **Mehrheit änderbar (`mehrheit174_andere`):** Anders als beim genehmigten Kapital darf die Satzung hier auch eine kleinere Kapitalmehrheit vorsehen, auch die einfache (mehr als die Hälfte). Eine Quote von höchstens der Hälfte ist keine Kapitalmehrheit: bis zur Hälfte nein, zwischen Hälfte und drei Vierteln offen, gerechnet wie bei § 149 Abs 1. Ohne die Stimmenmehrheit gibt es keinen Beschluss.
* **Fünf Jahre (`dauer174_nur_wandel`):** Die Ermächtigung des Vorstands für Wandelschuldverschreibungen ist auf fünf Jahre begrenzt.
* **Erklärung binnen eines Monats:** Nach jedem Geschäftsjahr muss der Vorstand bei Gericht hinterlegen, in welchem Umfang er Wandelschuldverschreibungen ausgegeben hat; veröffentlicht werden ein Hinweis auf den Beschluss und die Erklärung (`erklaerung_und_veroeffentlichung174`).
* **Bezugsrecht:** Die Aktionäre haben ein Vorrecht auf den Bezug; ausgeschlossen werden kann es nur wie bei neuen Aktien (§ 153).

**Annahmen:** (1) Die Ermächtigung des Vorstands durch die Hauptversammlung genügt als Beschluss für die Ausgabe. (2) Die Monatsfrist rückt für eine Erklärung im Zivilrecht nach `Regel.zivilrecht` über ein freies Ende; der Rahmen ist Eingabe. (3) Gelesen ist nur die Fassung ab 1. August 2009. (4) Die nötige einfache Stimmenmehrheit (§ 121 Abs 2) neben der Kapitalmehrheit ist die Eingabe `stimmenmehrheit`; sie umfasst auch die gesonderten Abstimmungen der Gattungen. Eine Klausel mit Nenner oder Zähler null gibt keine Antwort, eine über eins `offen`.

## Nicht modelliert

Keine weitere Stelle. Der Ausschluss des Bezugsrechts selbst richtet sich nach § 153 und wird dort gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 174 AktG, OGH RS0117291, RS0117292, RS0129728 | `ohne_beschluss_unzulaessig174`, `mehrheit174_andere`, `dauer174_nur_wandel`

namespace AustrianLawLean.AktG.Schuldverschreibungen174

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.GenehmigtesKapital169 (kapitalMehrheit alleGattungen Sonderabstimmung)
open AustrianLawLean.AktG.Kapitalerhoehung149 (Kapitalmehrheit)

/-- Erster Tag der gelesenen Fassung des § 174. -/
def ab174 : Datum := ⟨2009, 8, 1⟩

private def gelesen {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab174 then none else some x

/-- Die drei Finanzierungsformen des § 174. -/
inductive Titel174 where
  | wandelschuldverschreibung
  | gewinnschuldverschreibung
  | genussrecht
  deriving DecidableEq

/-- **§ 174 Abs 1 Satz 1 und Abs 3:** Ist die Ausgabe zulässig? Nur auf Grund eines Beschlusses der Hauptversammlung, bei
    Genussrechten sinngemäß.
    @key 10002070/p174/abs1/satz1
    @key 10002070/p174/abs3 -/
def ausgabeZulaessig174 (tag : Datum) (beschlussDerHauptversammlung : Bool) : Option Ausgang :=
  gelesen tag (if beschlussDerHauptversammlung then .nichtGeregelt else .ausgeschlossen)

/-- **§ 174 Abs 1 Satz 2 bis 4:** Ist der Beschluss gefasst? Drei Viertel des vertretenen Grundkapitals oder die Satzungsquote,
    gesonderte Abstimmung jeder Gattung und die weiteren Erfordernisse der Satzung. Die Satzungsquote ist wie bei § 149 Abs 1 eine
    `Kapitalmehrheit` (einfache Mehrheit oder Bruch): dieselbe Klausel gibt dieselbe Antwort. Daneben die einfache Mehrheit der abgegebenen Stimmen (§ 121 Abs 2): `stimmenmehrheit` ist sie
    für den Beschluss und jede gesonderte Abstimmung zusammen.
    @key 10002070/p174/abs1/satz2
    @key 10002070/p174/abs1/satz3
    @key 10002070/p174/abs1/satz4 -/
def beschlussAusgabe174 (tag : Datum) (satzung : Kapitalmehrheit) (jaKapital vertreten : Nat) (gattungen : List Sonderabstimmung)
    (stimmenmehrheit weitereErfordernisse : Wertung) : Option Wertung :=
  (kapitalMehrheit .andere satzung jaKapital vertreten).bind fun k =>
    (alleGattungen .andere satzung gattungen).bind fun g =>
      gelesen tag (Wertung.und (Wertung.und (Wertung.und k g) stimmenmehrheit) weitereErfordernisse)

/-- **§ 174 Abs 2 Satz 1:** Ist eine Ermächtigung des Vorstands mit `monate` Dauer zulässig? Bei Wandelschuldverschreibungen höchstens
    fünf Jahre; für die anderen Titel regelt der Satz nichts.
    @key 10002070/p174/abs2/satz1 -/
def ermaechtigungsdauer174 (tag : Datum) (t : Titel174) (monate : Nat) : Option Ausgang :=
  gelesen tag
    (if t = .wandelschuldverschreibung ∧ 60 < monate then .ausgeschlossen else .nichtGeregelt)

/-- Was nach § 174 Abs 2 Satz 3 zu veröffentlichen ist. -/
inductive Veroeffentlichung174 where
  | hinweisAufBeschluss
  | erklaerung
  deriving DecidableEq

/-- Die Erklärung über den Umfang der Ausgabe und was dazu zu veröffentlichen ist. -/
structure Erklaerung174 where
  /-- Letzter Tag, die Erklärung zu hinterlegen. -/
  frist : Ende
  /-- Nach dem Wortlaut (‚sind zu veröffentlichen‘) beides. -/
  veroeffentlichen : List Veroeffentlichung174
  deriving DecidableEq

/-- **§ 174 Abs 2 Satz 2 und 3:** Nur bei Wandelschuldverschreibungen (`some none` bei anderen Titeln): Der Vorstand hat spätestens
    innerhalb eines Monats nach Ablauf des Geschäftsjahres (`geschaeftsjahrEnde` ist sein letzter Tag) eine Erklärung über den
    Umfang zu hinterlegen; den Beschluss hinterlegen Vorstand und Vorsitzender des Aufsichtsrats oder dessen Stellvertreter. Ein
    Hinweis auf den Beschluss und die Erklärung sind zu veröffentlichen. `rahmen` verschiebt ein freies Ende der Frist; für eine
    Erklärung im Zivilrecht ist das `Regel.zivilrecht`.
    @key 10002070/p174/abs2/satz2
    @key 10002070/p174/abs2/satz3 -/
def erklaerung174 (k : Fristkalender) (rahmen : Regel) (t : Titel174) (geschaeftsjahrEnde : Datum) : Option (Option Erklaerung174) :=
  gelesen geschaeftsjahrEnde
    (if t = .wandelschuldverschreibung then
      some { frist := rahmen.ende k (Datum.plusMonate geschaeftsjahrEnde 1).toTag,
             veroeffentlichen := [.hinweisAufBeschluss, .erklaerung] }
     else none)

/-- **§ 174 Abs 4:** Haben die Aktionäre ein Bezugsrecht? Ja, soweit es nicht nach § 153 wirksam ausgeschlossen ist.
    @key 10002070/p174/abs4 -/
def bezugsrecht174 (tag : Datum) (wirksamAusgeschlossen : Wertung) : Option Wertung :=
  gelesen tag wirksamAusgeschlossen.nicht

/-! ## Befunde als Sätze -/

/-- Ohne Beschluss der Hauptversammlung ist die Ausgabe unzulässig, mit ihm ergibt die Norm kein weiteres Verbot. -/
theorem ohne_beschluss_unzulaessig174 :
    ausgabeZulaessig174 ⟨2026, 1, 2⟩ false = some .ausgeschlossen ∧ ausgabeZulaessig174 ⟨2026, 1, 2⟩ true = some .nichtGeregelt := by
  decide

/-- Die Satzung kann eine kleinere Kapitalmehrheit vorsehen: Zwei Drittel oder die einfache Mehrheit genügen dann, ohne Satzung nicht. Die Quote 1/2 selbst ist keine Mehrheit (60 von 100 offen, 50 nein); ohne Stimmenmehrheit ist der Beschluss nicht gefasst. -/
theorem mehrheit174_andere :
    beschlussAusgabe174 ⟨2026, 1, 2⟩ (.bruch 2 3) 70 100 [] .ja .ja = some .ja ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ .einfach 60 100 [] .ja .ja = some .ja ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ .gesetzlich 70 100 [] .ja .ja = some .nein ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ (.bruch 1 2) 60 100 [] .ja .ja = some .offen ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ (.bruch 1 2) 50 100 [] .ja .ja = some .nein ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ .gesetzlich 80 100 [] .nein .ja = some .nein ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ .gesetzlich 80 100 [] .offen .ja = some .offen ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ (.bruch 5 4) 100 100 [] .ja .ja = some .offen ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ .gesetzlich 101 100 [] .ja .ja = none ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ (.bruch 0 1) 60 100 [] .ja .ja = none ∧
      beschlussAusgabe174 ⟨2026, 1, 2⟩ (.bruch 1 0) 60 100 [] .ja .ja = none := by decide

/-- Die Fünfjahresgrenze gilt für Wandelschuldverschreibungen, 60 Monate sind noch zulässig, 61 nicht; für Genussrechte keine. -/
theorem dauer174_nur_wandel :
    ermaechtigungsdauer174 ⟨2026, 1, 2⟩ .wandelschuldverschreibung 60 = some .nichtGeregelt ∧
      ermaechtigungsdauer174 ⟨2026, 1, 2⟩ .wandelschuldverschreibung 61 = some .ausgeschlossen ∧
      ermaechtigungsdauer174 ⟨2026, 1, 2⟩ .genussrecht 61 = some .nichtGeregelt := by decide

/-- Beide Grenztage der gelesenen Fassung. -/
theorem fassung_grenztage174 :
    (ausgabeZulaessig174 ⟨2009, 8, 1⟩ true).isSome ∧ (ausgabeZulaessig174 ⟨2009, 7, 31⟩ true).isNone ∧
    (beschlussAusgabe174 ⟨2009, 8, 1⟩ .gesetzlich 3 4 [] .ja .ja).isSome ∧ (beschlussAusgabe174 ⟨2009, 7, 31⟩ .gesetzlich 3 4 [] .ja .ja).isNone ∧
    (ermaechtigungsdauer174 ⟨2009, 8, 1⟩ .genussrecht 1).isSome ∧ (ermaechtigungsdauer174 ⟨2009, 7, 31⟩ .genussrecht 1).isNone ∧
    (erklaerung174 Grundlagen.Fristende.kalender2026 .art5 .genussrecht ⟨2009, 8, 1⟩).isSome ∧
    (erklaerung174 Grundlagen.Fristende.kalender2026 .art5 .genussrecht ⟨2009, 7, 31⟩).isNone ∧
    (bezugsrecht174 ⟨2009, 8, 1⟩ .nein).isSome ∧ (bezugsrecht174 ⟨2009, 7, 31⟩ .nein).isNone := by decide

/-- Eine Erklärung gibt es nur bei Wandelschuldverschreibungen; sie läuft einen Monat ab Jahresende (30. Juni 2026), und
    veröffentlicht werden der Hinweis auf den Beschluss und die Erklärung. -/
theorem erklaerung_und_veroeffentlichung174 :
    erklaerung174 Grundlagen.Fristende.kalender2026 .art5 .gewinnschuldverschreibung ⟨2026, 6, 30⟩ = some none ∧
    erklaerung174 Grundlagen.Fristende.kalender2026 .art5 .genussrecht ⟨2026, 6, 30⟩ = some none ∧
    (erklaerung174 Grundlagen.Fristende.kalender2026 .art5 .wandelschuldverschreibung ⟨2026, 6, 30⟩).map
        (fun o => o.map (fun e => (e.frist.rechtzeitig (Datum.toTag ⟨2026, 7, 30⟩),
          e.frist.rechtzeitig (Datum.toTag ⟨2026, 7, 31⟩), e.veroeffentlichen)))
      = some (some (.ja, .nein, [.hinweisAufBeschluss, .erklaerung])) ∧
    (erklaerung174 Grundlagen.Fristende.kalender2026 .art5 .wandelschuldverschreibung ⟨2026, 8, 31⟩).map
        (fun o => o.map (fun e => e.frist.rechtzeitig (Datum.toTag ⟨2026, 10, 1⟩))) = some (some .nein) := by decide

/-- Kein Bezugsrecht nur, wenn es wirksam ausgeschlossen ist. -/
theorem bezugsrecht_bis_zum_ausschluss174 :
    bezugsrecht174 ⟨2026, 1, 2⟩ .nein = some .ja ∧ bezugsrecht174 ⟨2026, 1, 2⟩ .ja = some .nein ∧
    bezugsrecht174 ⟨2026, 1, 2⟩ .offen = some .offen := by decide

end AustrianLawLean.AktG.Schuldverschreibungen174
