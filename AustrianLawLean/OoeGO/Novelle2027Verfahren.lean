import AustrianLawLean.OoeGO.Sitzung
import AustrianLawLean.OoeGO.Geschaeftsgang

/-!
# Oö. Gemeindeordnung 1990 ab 1. Jänner 2027: Sitzungen, Umlaufbeschluss, Anfragen, Vertretung

Keine Rechtsauskunft. Siehe README.

Oö. Gemeinderechts-Novelle 2026, LGBl. Nr. 121/2026, kundgemacht am 31. Dezember 2026, Art I, in Kraft seit 1. Jänner 2027
(Art VI Abs 1). Die neue Fassung ist im RIS noch nicht konsolidiert; ihr Wortlaut steht hier *kursiv* nach dem Landesgesetzblatt.

Fassung bis 31. Dezember 2026 (RIS, Gesetzesnummer 10000288): § 20 (`LOO40026258`), § 32 (`LOO12003742`), § 34 (`LOO40019372`),
§ 36 (`LOO40002359`), § 45 (`LOO40025958`), § 51 (`LOO40019338`), § 53 (`LOO40026262`), § 54 (`LOO40026263`),
§ 57 (`LOO40026265`), § 63a (`LOO40026266`). CC BY 4.0.

Neuer Wortlaut (LGBl. Nr. 121/2026, Art I):
* **§ 20 Abs 4a (Z 11):** *Die Mitglieder des neu gewählten Gemeinderats, denen ein Mandat zugewiesen wurde und die ihre Wahl nicht
  binnen einer Woche nach der Wahl ablehnen, dürfen in der konstituierenden Sitzung des Gemeinderats, auch wenn sie nicht anwesend
  sind, in andere Organe gewählt werden.*
* **§ 32 Abs 2 (Z 18):** *Die Anzeige ist gültig, wenn sie von der absoluten Mehrheit der Mitglieder der Fraktion unterzeichnet ist.*
  Abs 3: Abs 2 gilt bis zur Nachwahl eines übrigen Mitglieds sinngemäß.
* **§ 34 Abs 6 (Z 21):** Die Aufwandsentschädigung gebührt *der Vertretung gemäß § 36 Abs. 1 oder 2* bei *wenigstens 14 Tagen*.
* **§ 36 Abs 2 (Z 23):** *kann die Bürgermeisterin bzw. der Bürgermeister ein Gemeinderatsmitglied ihrer bzw. seiner Fraktion mit
  ihrer bzw. seiner Vertretung schriftlich betrauen. Erfolgt keine Betrauung oder lehnt dieses Gemeinderatsmitglied die Betrauung ab,
  kommt dem an Jahren jeweils ältesten Gemeinderatsmitglied jener Fraktion, welcher die Bürgermeisterin bzw. der Bürgermeister
  angehört, die Vertretung der Bürgermeisterin bzw. des Bürgermeisters zu.*
* **§ 45 Abs 2 (Z 28):** *Spätestens innerhalb eines Monats ab dem Einlangen des Verlangens beim Gemeindeamt hat die Sitzung des
  Gemeinderats stattzufinden.*
* **§ 45 Abs 5 (Z 29):** *Die Bürgermeisterin bzw. der Bürgermeister kann eine Sitzung, zu der bereits einberufen wurde, in sachlich
  begründeten Fällen absagen; die Absage ist an der Amtstafel bekannt zu geben.*
* **§ 51 Abs 3 (Z 31):** neben Hand und Aufstehen *durch Betätigung einer im Sitzungsraum befindlichen technischen Vorrichtung, durch
  die das Abstimmungsverhalten jedes Mitglieds des Gemeinderats namentlich erfasst und das Abstimmungsergebnis […] zahlenmäßig
  ermittelt und dokumentiert wird*; *Die technische Vorrichtung hat eine eindeutige Identifikation sicherzustellen.*
* **§ 53 Abs 4 (Z 33):** *Die bzw. der Vorsitzende hat solche Aufzeichnungen im Einzelfall einzuschränken oder auch zu untersagen, wenn
  dies im Interesse eines geordneten Verlaufs der Sitzung geboten ist.*
* **§ 54 Abs 4 (Z 36):** Die Reinschrift *ist spätestens innerhalb einer Woche ab Unterfertigung* jeder Fraktion zu übermitteln.
* **§ 57 Abs 3a bis 3e (Z 42):** *Auf Anordnung der bzw. des Vorsitzenden können im Fall außergewöhnlicher Umstände Beschlüsse […]
  auch im Umlaufweg gefasst werden.* *Der Antrag gilt als im Umlaufweg beschlossen, wenn sich die sonst für die Anwesenheit
  erforderliche Anzahl von Mitgliedern an der Beschlussfassung im Umlaufweg beteiligt, die erforderliche Mehrheit dem Antrag zugestimmt
  und sich kein Mitglied gegen die Beschlussfassung im Umlaufweg ausgesprochen hat.* *Geheime Abstimmungen und Wahlen dürfen nicht im
  Umlaufweg durchgeführt werden.* Die Erklärungen müssen *mit der eigenhändigen Unterschrift* oder elektronisch *mit einer
  qualifizierten elektronischen Signatur* versehen *oder sonst im Rahmen einer allenfalls zur Verfügung stehenden Möglichkeit zur
  authentifizierten elektronischen Stimmabgabe* erfolgen.
* **§ 63a Abs 3 (Z 47):** *Die bzw. der Befragte ist verpflichtet, die Anfrage innerhalb von zwei Monaten nach der Einbringung bzw. der
  Übergabe mündlich in einer Gemeinderatssitzung oder schriftlich zu beantworten.*

## Rechtsprechung

Zum Wortlaut ab 2027 gibt es keine Entscheidung (er gilt noch nicht).

## Geltungsbeginn

1. Jänner 2027. Maßgeblich ist der Tag des Vorgangs. Wo die alte Fassung nichts regelt, antworten die Funktionen davor mit `none`.
Art VI Abs 3 betrifft nur Kundmachungen und Auflagen, nicht die Fristen dieses Moduls; für eine vor 2027 eingebrachte Anfrage, deren
Zweimonatsfrist in das Jahr 2027 reicht, fehlt eine Übergangsregel (`offen`).

## Befunde

* **Die Anfrage ist in zwei Monaten zu beantworten, nicht mehr in der nächsten Sitzung:** Ab 2027
  wählt die befragte Person zwischen mündlich in einer Sitzung und schriftlich.
* **Ein Widerspruch genügt gegen den Umlaufbeschluss (`widerspruch_verhindert`):** Auch eine Mehrheit hilft dann nicht.
* **Über Aufzeichnungen entscheidet nun der Vorsitz:** Bis 2026 konnte der Gemeinderat Einschränkungen beschließen; seit 2027 nennt
  § 53 Abs 4 nur noch den Vorsitz, der auch untersagen kann.

## Nicht modelliert

* § 20 Abs 4 und 4b (Gelöbnis), § 29 Abs 6 (Kundmachung), § 30 (Wortlaut „Enden“), § 31 Abs 1 (die Abberufung als
  Vizebürgermeisterin oder Vizebürgermeister berührt das Vorstandsmandat nicht), § 32 Abs 1 und 4, § 33 Abs 5, § 37 Abs 1.
* § 45 Abs 1 (Sitzungsplan), § 53 Abs 1a (die Übertragung im Internet setzt nun einen Gemeinderatsbeschluss voraus), Abs 4a und 5,
  § 54 Abs 1, 2 und 5 bis 9, § 55 Abs 3, § 57 Abs 1 (Plan und Verständigung), § 57 Abs 3a (Form der
  Übermittlung), Abs 3d (Protokoll), § 63a Abs 3 (Ablehnung, Begründung, Bekanntgabe), § 66, § 66b.
-/

-- Modultabelle: §§ 20 Abs 4a, 32, 34 Abs 6, 36, 45, 51, 53, 54, 57, 63a Oö. GemO (ab 1. Jänner 2027) | `umlauf_ja_braucht_quorum`, `widerspruch_verhindert`

namespace AustrianLawLean.OoeGO.Novelle2027Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Art VI Abs 1: erster Tag der neuen Fassung. -/
def beginn : Datum := ⟨2027, 1, 1⟩

/-- Gilt am `stichtag` die neue Fassung? -/
def neu (stichtag : Datum) : Bool := Datum.le beginn stichtag

/-! ## § 57 Abs 3a bis 3e: Umlaufbeschluss des Gemeindevorstands -/

/-- Wie ein Mitglied seine Erklärung im Umlaufweg abgibt. -/
inductive Erklaerungsform where
  | papierEigenhaendig | qualifizierteSignatur | authentifizierteStimmabgabe | einfacheEmail | papierOhneUnterschrift
  deriving DecidableEq, Repr

/-- § 57 Abs 3b: Zählt die Erklärung der Form nach? `anBekanntgegebeneAdresse` und `inFrist` sind Tatsachen. Die Abgabe über eine
zur Verfügung stehende authentifizierte Stimmabgabe setzt voraus, dass es eine gibt. -/
def erklaerungZaehlt (form : Erklaerungsform) (anBekanntgegebeneAdresse inFrist : Bool) : Bool :=
  anBekanntgegebeneAdresse && inFrist &&
    (form == .papierEigenhaendig || form == .qualifizierteSignatur || form == .authentifizierteStimmabgabe)

/-- Der Umlauf im Gemeindevorstand. `beteiligte` zählt die Mitglieder, deren Erklärung zählt (`erklaerungZaehlt`). -/
structure Umlauf where
  /-- Tag der Anordnung durch den Vorsitz. -/
  angeordnet : Datum
  anordnungDesVorsitzes : Bool
  aussergewoehnlicheUmstaende : Wertung := .offen
  fristAngemessen : Wertung := .offen
  geheimOderWahl : Bool
  beteiligte : Nat
  stimmberechtigte : Nat
  /-- Antrag samt Unterlagen wurde allen Mitgliedern übermittelt (Abs 3a). -/
  anAlleUebermittelt : Bool
  /-- Die für den Gegenstand erforderliche Mehrheit hat zugestimmt. -/
  mehrheitZugestimmt : Wertung := .offen
  /-- Widerspruch gegen den Umlaufweg in der Form und Frist des Abs 3b. -/
  widerspruchGegenUmlauf : Bool
  /-- Ein Mitglied hat sich nur formlos oder verspätet dagegen ausgesprochen; ob das zählt, lässt der Text offen. -/
  formloserWiderspruch : Bool
  deriving Repr

/-- § 57 Abs 3a, 3c und 3e: Gilt der Antrag als im Umlaufweg beschlossen? Die für die Anwesenheit erforderliche Anzahl ist nach Abs 2
wenigstens die Hälfte der stimmberechtigten Mitglieder. Vor 2027 gibt es die Regel nicht (`none`). -/
def umlaufBeschlossen (u : Umlauf) : Option Wertung :=
  if !neu u.angeordnet then none
  else if u.geheimOderWahl || u.widerspruchGegenUmlauf || !u.anordnungDesVorsitzes || !u.anAlleUebermittelt then some .nein
  else some <|
    ((u.aussergewoehnlicheUmstaende.und u.fristAngemessen).und
      ((pruefeZahl u.beteiligte u.stimmberechtigte (decide (u.stimmberechtigte ≤ 2 * u.beteiligte))).und
        u.mehrheitZugestimmt)).und (if u.formloserWiderspruch then .offen else .ja)

/-! ## § 45: Sitzung auf Verlangen und Absage -/

/-- § 45 Abs 2: Findet die verlangte Sitzung rechtzeitig statt? `ab` ist seit 2027 der Tag, an dem das Verlangen beim Gemeindeamt
einlangt; davor rechnet `Sitzung.sitzungNachVerlangenRechtzeitig` ab dem Verlangen. -/
def verlangteSitzungRechtzeitig (ab sitzung : Datum) : Option Wertung :=
  if neu ab then some (binnenMonaten ab sitzung 1) else Sitzung.sitzungNachVerlangenRechtzeitig ab sitzung

/-- § 45 Abs 5: Ist die Absage einer einberufenen Sitzung wirksam zulässig? Sie ist an der Amtstafel bekannt zu geben; was ohne
diese Bekanntgabe gilt, sagt der Text nicht (dann höchstens `offen`). Vor 2027 nicht geregelt. -/
def absageZulaessig (einberufen sachlichBegruendet : Wertung) (amtstafel : Bool) (stichtag : Datum) : Option Wertung :=
  if !neu stichtag then none else
  some ((einberufen.und sachlichBegruendet).und (if amtstafel then .ja else .offen))

/-! ## § 51 Abs 3: Art der offenen Abstimmung -/

/-- Wie offen abgestimmt wird. -/
inductive Abstimmungsart where
  | handheben | aufstehen | technischeVorrichtung
  deriving DecidableEq, Repr

/-- § 51 Abs 3 Satz 1 und 2: Ist die Art zulässig? Die Vorrichtung muss im Sitzungsraum sein und braucht namentliche Erfassung, zahlenmäßige Dokumentation und
eindeutige Identifikation. Bis 2026 nur Handheben und Aufstehen. Ob geheim abzustimmen ist, prüft die Funktion nicht. Vor 2019
nicht modelliert. -/
def abstimmungsartZulaessig (art : Abstimmungsart) (imSitzungsraum namentlichErfasst dokumentiert identifiziert : Wertung)
    (stichtag : Datum) :
    Option Wertung :=
  if !Datum.le ⟨2019, 1, 1⟩ stichtag then none else
  some (match art with
    | .handheben | .aufstehen => .ja
    | .technischeVorrichtung => if neu stichtag then ((imSitzungsraum.und namentlichErfasst).und dokumentiert).und identifiziert else .nein)

/-! ## § 53 Abs 4: Aufzeichnungen -/

/-- Wer eine Aufzeichnung der öffentlichen Sitzung einschränkt. -/
inductive Einschraenkender where
  | vorsitz | gemeinderatBeschluss
  deriving DecidableEq, Repr

/-- § 53 Abs 4: Wirkt die Einschränkung (`untersagen`: ganz verbieten)? Bis 2026 der Gemeinderat mit Beschluss (nur
Einschränkungen), seit 2027 der Vorsitz (auch Untersagung). Die jeweils nicht genannte Stelle: `none` (andere Befugnisse, etwa
§ 49, sind nicht geprüft). Vor dem 1. September 2025 nicht modelliert. -/
def aufzeichnungEingeschraenkt (wer : Einschraenkender) (geboten : Wertung) (untersagen : Bool) (stichtag : Datum) : Option Wertung :=
  if !Datum.le ⟨2025, 9, 1⟩ stichtag then none else
  match neu stichtag, wer with
  | true, .vorsitz => some geboten
  | false, .gemeinderatBeschluss => if untersagen then none else some geboten
  | _, _ => none

/-! ## § 54 Abs 4: Übermittlung der Reinschrift -/

/-- § 54 Abs 4 neu: Die Reinschrift geht innerhalb einer Woche ab Unterfertigung an die Fraktionen. Für Sitzungen vor 2027 nennt die
alte Fassung keine Frist (`none`), außer die Unterfertigung fällt in das Jahr 2027 oder später: dann fehlt eine Übergangsregel
(`offen`). `oeffentlich`: Für nicht öffentlich behandelte Angelegenheiten findet keine Übermittlung statt (§ 54 Abs 9); dann `none`. -/
def reinschriftUebermittelt (oeffentlich : Bool) (sitzung unterfertigung uebermittlung : Datum) : Option Wertung :=
  if !oeffentlich then none
  else if neu sitzung then some (binnenTagen unterfertigung uebermittlung 7)
  else if neu unterfertigung then some .offen
  else none

/-- § 54 Abs 4 Satz 1 neu: Die Verhandlungsschrift ist binnen vier Wochen nach der Sitzung in Reinschrift zu übertragen und
(neu) auch zu unterfertigen. Vor 2027 gilt die Frist nur für die Reinschrift (`none`, `OoeGO.Sitzung.reinschriftRechtzeitig`). -/
def unterfertigungRechtzeitig (sitzung unterfertigung : Datum) : Option Wertung :=
  if !neu sitzung then none else some (binnenTagen sitzung unterfertigung 28)

/-! ## § 63a Abs 3: Anfragen -/

/-- § 63a Abs 3 Satz 1: Ist die Anfrage rechtzeitig beantwortet (mündlich in einer Sitzung oder schriftlich)? Für eine vor 2027
eingebrachte Anfrage, deren zwei Monate noch 2026 ablaufen, gilt das alte Recht (`none`, siehe `Geschaeftsgang`); reichen sie in das
Jahr 2027, ist offen, welches Recht gilt. -/
def anfrageRechtzeitig (einbringung antwort : Datum) : Option Wertung :=
  if neu einbringung then some (binnenMonaten einbringung antwort 2)
  else if neu (einbringung.plusMonate 2) then some .offen
  else none

/-! ## §§ 34 Abs 6 und 36: Vertretung der Bürgermeisterin oder des Bürgermeisters -/

/-- Wer vertritt. -/
inductive Vertreter where
  | vizebuergermeister
  /-- Das von der Bürgermeisterin oder dem Bürgermeister schriftlich betraute Gemeinderatsmitglied der eigenen Fraktion. -/
  | betrautesMitglied
  /-- Das an Jahren älteste Gemeinderatsmitglied der Fraktion. -/
  | aeltestesMitglied
  deriving DecidableEq, Repr

/-- § 36 Abs 1 und 2: `vizeVerhindert`: alle Vizebürgermeisterinnen und Vizebürgermeister können nicht; `betraut`: ein
Gemeinderatsmitglied der Fraktion ist schriftlich betraut; `abgelehnt`: es lehnt ab. Vor 2002 nicht modelliert. -/
def vertreter (vizeVerhindert betraut abgelehnt : Bool) (stichtag : Datum) : Option Vertreter :=
  if !Datum.le ⟨2002, 1, 1⟩ stichtag then none
  else some <|
    if !vizeVerhindert then .vizebuergermeister
    else if neu stichtag && betraut && !abgelehnt then .betrautesMitglied
    else .aeltestesMitglied

/-- § 34 Abs 6: Gebührt für die Vertretung die aliquote Entschädigung? `tage`: zusammenhängender Zeitraum, in dem die
Bürgermeisterin oder der Bürgermeister die Funktion nicht ausübt. Bis 2026 nennt der Text nur die Vizebürgermeisterin oder den
Vizebürgermeister (sonst `none`). Vor dem 1. Oktober 2021 nicht modelliert. -/
def vertretungsEntschaedigung (wer : Vertreter) (tage : Nat) (stichtag : Datum) : Option Bool :=
  if !Datum.le ⟨2021, 10, 1⟩ stichtag then none
  else if !neu stichtag && wer != .vizebuergermeister then none
  else some (decide (14 ≤ tage))

/-! ## § 32 Abs 2 und 3: Stimmrecht im Gemeindevorstand nach dem Ausscheiden -/

/-- § 32 Abs 2 Satz 3: Ist die Anzeige, wer das Stimmrecht ausübt, gültig? Sie braucht die Unterschriften der absoluten Mehrheit der
Fraktion. Vor 2027 gibt es die Regel nicht (`none`). -/
def stimmrechtAnzeige (unterschriften fraktion : Nat) (stichtag : Datum) : Option Wertung :=
  if !neu stichtag then none
  else some (pruefeZahl unterschriften fraktion (decide (fraktion < 2 * unterschriften)))

/-! ## § 20 Abs 4a: Wahl Abwesender in der konstituierenden Sitzung -/

/-- § 20 Abs 4a: Darf ein abwesendes Mitglied in ein anderes Organ gewählt werden? `ablehnung`: Tag der Ablehnung der Wahl, `none`
ohne Ablehnung. Vor 2027 nicht geregelt (`none`). Die Wochenfrist läuft ab dem Wahltag. -/
def abwesendWaehlbar (mandatZugewiesen : Bool) (wahltag : Datum) (ablehnung : Option Datum) (sitzung : Datum) : Option Wertung :=
  if !neu sitzung then none else
  some <| (Wertung.ofBool mandatZugewiesen).und
    (match ablehnung with
     | none => .ja
     | some d => (binnenTagen wahltag d 7).nicht)

/-! ## Sätze und Beispiele -/

/-- Ein Widerspruch gegen den Umlaufweg schließt den Beschluss aus, gleich wie viele zustimmen. -/
theorem widerspruch_verhindert (u : Umlauf) (h : u.widerspruchGegenUmlauf = true) (hn : neu u.angeordnet = true) :
    umlaufBeschlossen u = some .nein := by
  simp [umlaufBeschlossen, hn, h]

/-- Ein vollständiger Umlauf mit drei von fünf Mitgliedern. -/
def beispielUmlauf : Umlauf :=
  { angeordnet := ⟨2027, 1, 11⟩, anordnungDesVorsitzes := true, aussergewoehnlicheUmstaende := .ja, fristAngemessen := .ja,
    geheimOderWahl := false, beteiligte := 3, stimmberechtigte := 5, anAlleUebermittelt := true, mehrheitZugestimmt := .ja,
    widerspruchGegenUmlauf := false, formloserWiderspruch := false }

/-- Beide Seiten des Präsenzquorums und die Ausschlüsse. -/
example :
    umlaufBeschlossen beispielUmlauf = some .ja ∧
    umlaufBeschlossen { beispielUmlauf with beteiligte := 2 } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with beteiligte := 6 } = some .offen ∧
    umlaufBeschlossen { beispielUmlauf with widerspruchGegenUmlauf := true } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with geheimOderWahl := true } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with anordnungDesVorsitzes := false } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with aussergewoehnlicheUmstaende := .offen } = some .offen ∧
    umlaufBeschlossen { beispielUmlauf with mehrheitZugestimmt := .nein } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with anAlleUebermittelt := false } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with formloserWiderspruch := true } = some .offen ∧
    umlaufBeschlossen { beispielUmlauf with formloserWiderspruch := true, beteiligte := 2 } = some .nein ∧
    umlaufBeschlossen { beispielUmlauf with angeordnet := ⟨2026, 12, 31⟩ } = none := by decide +kernel

/-- Ein im Umlaufweg beschlossener Antrag hat das Präsenzquorum erreicht und wurde an alle übermittelt. -/
theorem umlauf_ja_braucht_quorum (u : Umlauf) (h : umlaufBeschlossen u = some .ja) :
    u.stimmberechtigte ≤ 2 * u.beteiligte ∧ u.anAlleUebermittelt = true := by
  unfold umlaufBeschlossen at h
  split at h
  · cases h
  · split at h
    · simp at h
    · rename_i hb
      have hue : u.anAlleUebermittelt = true := by
        cases hx : u.anAlleUebermittelt
        · exact absurd (by simp [hx]) hb
        · rfl
      refine ⟨?_, hue⟩
      by_cases hq : u.stimmberechtigte ≤ 2 * u.beteiligte
      · exact hq
      · exfalso
        have hn : pruefeZahl u.beteiligte u.stimmberechtigte (decide (u.stimmberechtigte ≤ 2 * u.beteiligte)) ≠ .ja := by
          intro hj
          rw [pruefeZahl_ja] at hj
          exact hq (of_decide_eq_true hj.2.2)
        revert h hn
        generalize pruefeZahl u.beteiligte u.stimmberechtigte (decide (u.stimmberechtigte ≤ 2 * u.beteiligte)) = q
        cases u.aussergewoehnlicheUmstaende <;> cases u.fristAngemessen <;> cases q <;> cases u.mehrheitZugestimmt <;>
          cases u.formloserWiderspruch <;> decide

example : beispielUmlauf.stimmberechtigte ≤ 2 * beispielUmlauf.beteiligte ∧ beispielUmlauf.anAlleUebermittelt = true :=
  umlauf_ja_braucht_quorum _ (by decide +kernel)

example : umlaufBeschlossen { beispielUmlauf with widerspruchGegenUmlauf := true } = some .nein :=
  widerspruch_verhindert _ rfl (by decide)

/-- Eine einfache E-Mail zählt nicht, die qualifiziert signierte schon; nach Fristende zählt keine. -/
example :
    erklaerungZaehlt .qualifizierteSignatur true true = true ∧ erklaerungZaehlt .papierEigenhaendig true true = true ∧
    erklaerungZaehlt .authentifizierteStimmabgabe true true = true ∧ erklaerungZaehlt .einfacheEmail true true = false ∧
    erklaerungZaehlt .papierOhneUnterschrift true true = false ∧ erklaerungZaehlt .qualifizierteSignatur false true = false ∧
    erklaerungZaehlt .qualifizierteSignatur true false = false := by decide

/-- Verlangen am 4. Jänner 2027 eingelangt: Sitzung am 4. Februar rechtzeitig, am 5. Februar nicht. -/
example :
    verlangteSitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = some .ja ∧
    verlangteSitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = some .nein ∧
    absageZulaessig .ja .ja true ⟨2027, 1, 1⟩ = some .ja ∧ absageZulaessig .ja .nein true ⟨2027, 1, 1⟩ = some .nein ∧
    absageZulaessig .ja .ja false ⟨2027, 1, 1⟩ = some .offen ∧ absageZulaessig .nein .ja true ⟨2027, 1, 1⟩ = some .nein ∧
    absageZulaessig .ja .ja true ⟨2026, 12, 31⟩ = none := by decide +kernel

/-- Die elektronische Abstimmung ist erst seit 2027 zulässig. -/
example :
    abstimmungsartZulaessig .technischeVorrichtung .ja .ja .ja .ja ⟨2027, 1, 1⟩ = some .ja ∧
    abstimmungsartZulaessig .technischeVorrichtung .ja .ja .ja .nein ⟨2027, 1, 1⟩ = some .nein ∧
    abstimmungsartZulaessig .technischeVorrichtung .nein .ja .ja .ja ⟨2027, 1, 1⟩ = some .nein ∧
    abstimmungsartZulaessig .technischeVorrichtung .ja .ja .ja .ja ⟨2026, 12, 31⟩ = some .nein ∧
    abstimmungsartZulaessig .handheben .nein .nein .nein .nein ⟨2026, 12, 31⟩ = some .ja ∧
    abstimmungsartZulaessig .aufstehen .nein .nein .nein .nein ⟨2027, 1, 1⟩ = some .ja ∧
    abstimmungsartZulaessig .handheben .nein .nein .nein .nein ⟨2018, 12, 31⟩ = none := by decide +kernel

/-- Aufzeichnungen: Zuständigkeit vor und nach dem Jahreswechsel. -/
example :
    aufzeichnungEingeschraenkt .vorsitz .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    aufzeichnungEingeschraenkt .vorsitz .nein false ⟨2027, 1, 1⟩ = some .nein ∧
    aufzeichnungEingeschraenkt .gemeinderatBeschluss .ja false ⟨2027, 1, 1⟩ = none ∧
    aufzeichnungEingeschraenkt .gemeinderatBeschluss .ja false ⟨2026, 12, 31⟩ = some .ja ∧
    aufzeichnungEingeschraenkt .gemeinderatBeschluss .ja true ⟨2026, 12, 31⟩ = none ∧
    aufzeichnungEingeschraenkt .vorsitz .ja false ⟨2026, 12, 31⟩ = none ∧
    aufzeichnungEingeschraenkt .vorsitz .ja false ⟨2025, 8, 31⟩ = none := by decide +kernel

/-- Unterfertigt am Montag, 11. Jänner 2027: Übermittlung bis 18. Jänner. -/
example :
    reinschriftUebermittelt true ⟨2027, 1, 7⟩ ⟨2027, 1, 11⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    reinschriftUebermittelt true ⟨2027, 1, 7⟩ ⟨2027, 1, 11⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    reinschriftUebermittelt true ⟨2026, 12, 17⟩ ⟨2027, 1, 11⟩ ⟨2027, 1, 18⟩ = some .offen ∧
    reinschriftUebermittelt true ⟨2026, 11, 2⟩ ⟨2026, 11, 9⟩ ⟨2026, 11, 16⟩ = none ∧
    reinschriftUebermittelt false ⟨2027, 1, 7⟩ ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ = none ∧
    unterfertigungRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 2, 4⟩ = some .ja ∧
    unterfertigungRechtzeitig ⟨2027, 1, 7⟩ ⟨2027, 2, 5⟩ = some .nein ∧
    unterfertigungRechtzeitig ⟨2026, 12, 17⟩ ⟨2027, 1, 11⟩ = none := by decide +kernel

/-- Ausgewiesen (entfaltet die Definition): Ab 2027 hängt die Rechtzeitigkeit nur an den zwei Monaten. -/
theorem anfrage_ohne_sitzungsbindung (e a : Datum) (h : neu e = true) :
    anfrageRechtzeitig e a = some (binnenMonaten e a 2) := by
  simp [anfrageRechtzeitig, h]

/-- Eingebracht am 4. Jänner 2027: bis 4. März. Vor 2027 eingebrachte Anfragen. -/
example :
    anfrageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = some .ja ∧ anfrageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = some .nein ∧
    anfrageRechtzeitig ⟨2026, 11, 2⟩ ⟨2027, 1, 2⟩ = some .offen ∧ anfrageRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 11, 2⟩ = none := by
  decide +kernel

example : anfrageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some (binnenMonaten ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ 2) :=
  anfrage_ohne_sitzungsbindung _ _ (by decide)

/-- Vertretung und Entschädigung vor und nach dem Jahreswechsel; 13 und 14 Tage. -/
example :
    vertreter false true false ⟨2027, 1, 1⟩ = some .vizebuergermeister ∧
    vertreter true true false ⟨2027, 1, 1⟩ = some .betrautesMitglied ∧
    vertreter true true true ⟨2027, 1, 1⟩ = some .aeltestesMitglied ∧
    vertreter true false false ⟨2027, 1, 1⟩ = some .aeltestesMitglied ∧
    vertreter true true false ⟨2026, 12, 31⟩ = some .aeltestesMitglied ∧
    vertreter true true false ⟨2001, 12, 31⟩ = none ∧
    vertretungsEntschaedigung .betrautesMitglied 14 ⟨2027, 1, 1⟩ = some true ∧
    vertretungsEntschaedigung .betrautesMitglied 13 ⟨2027, 1, 1⟩ = some false ∧
    vertretungsEntschaedigung .aeltestesMitglied 14 ⟨2026, 12, 31⟩ = none ∧
    vertretungsEntschaedigung .vizebuergermeister 14 ⟨2026, 12, 31⟩ = some true ∧
    vertretungsEntschaedigung .vizebuergermeister 14 ⟨2021, 9, 30⟩ = none := by decide +kernel

/-- Fraktion mit sechs Mitgliedern: vier Unterschriften sind die absolute Mehrheit, drei nicht. -/
example :
    stimmrechtAnzeige 4 6 ⟨2027, 1, 1⟩ = some .ja ∧ stimmrechtAnzeige 3 6 ⟨2027, 1, 1⟩ = some .nein ∧
    stimmrechtAnzeige 7 6 ⟨2027, 1, 1⟩ = some .offen ∧ stimmrechtAnzeige 4 6 ⟨2026, 12, 31⟩ = none := by decide +kernel

/-- Wahltag 26. September 2027 (Sonntag): Ablehnung am 1. Oktober nimmt die Wählbarkeit, am 12. Oktober nicht mehr. -/
example :
    abwesendWaehlbar true ⟨2027, 9, 26⟩ none ⟨2027, 11, 8⟩ = some .ja ∧
    abwesendWaehlbar true ⟨2027, 9, 26⟩ (some ⟨2027, 10, 1⟩) ⟨2027, 11, 8⟩ = some .nein ∧
    abwesendWaehlbar true ⟨2027, 9, 26⟩ (some ⟨2027, 10, 12⟩) ⟨2027, 11, 8⟩ = some .ja ∧
    abwesendWaehlbar false ⟨2027, 9, 26⟩ none ⟨2027, 11, 8⟩ = some .nein ∧
    abwesendWaehlbar true ⟨2021, 9, 26⟩ none ⟨2021, 11, 8⟩ = none := by decide +kernel

end AustrianLawLean.OoeGO.Novelle2027Verfahren
