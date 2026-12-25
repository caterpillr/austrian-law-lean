import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.Kapitalerhoehung149
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Genehmigtes Kapital (§§ 169, 170, 171, 172, 173 AktG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 169 (`NOR40109290`), § 170 (`NOR40109291`), § 171 (`NOR40109292`), § 172 (`NOR40109293`), § 173 (`NOR40109294`).

Zitate:
* **§ 169 AktG:**
  * § 169 Abs 1: „Die Satzung kann den Vorstand für höchstens fünf Jahre nach Eintragung der Gesellschaft ermächtigen, das Grundkapital bis zu einem bestimmten Nennbetrag durch Ausgabe neuer Aktien gegen Einlagen zu erhöhen (genehmigtes Kapital).“
  * § 169 Abs 2 Satz 1: „Die Ermächtigung kann auch durch Satzungsänderung für höchstens fünf Jahre nach Eintragung der Satzungsänderung erteilt werden.“
  * § 169 Abs 2 Satz 2: „Der Beschluß der Hauptversammlung bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt; die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 169 Abs 2 Satz 3: „§ 149 Abs. 2 gilt sinngemäß.“
  * § 169 Abs 3 Satz 1: „Der Nennbetrag des genehmigten Kapitals darf nicht höher sein als die Hälfte des zur Zeit der Ermächtigung vorhandenen Grundkapitals.“
  * § 169 Abs 3 Satz 2: „Die neuen Aktien dürfen nur mit Zustimmung des Aufsichtsrats ausgegeben werden.“
  * § 169 Abs 3 Satz 3: „Bei Gesellschaften mit Stückaktien muß sich die Gesamtzahl der Aktien im Verhältnis des Erhöhungsbetrags zum bisherigen Grundkapital vergrößern.“
* **§ 170 AktG:**
  * § 170 Abs 1: „Für die Ausgabe der neuen Aktien gelten sinngemäß, soweit sich aus den folgenden Bestimmungen nichts anderes ergibt, die §§ 152 bis 158 über die Kapitalerhöhung; an die Stelle des Beschlusses über die Erhöhung des Grundkapitals tritt die Ermächtigung der Satzung zur Ausgabe neuer Aktien.“
  * § 170 Abs 2 Satz 1: „Die Ermächtigung kann vorsehen, daß der Vorstand über den Ausschluß des Bezugsrechts entscheidet.“
  * § 170 Abs 2 Satz 2: „Wird eine Ermächtigung, die dies vorsieht, durch Satzungsänderung erteilt, so gilt § 153 Abs. 4 sinngemäß.“
  * § 170 Abs 3 Satz 1: „Die neuen Aktien dürfen nicht ausgegeben werden, solange noch ausstehende Einlagen auf das bisherige Grundkapital geleistet werden können.“
  * § 170 Abs 3 Satz 2: „Für Versicherungsgesellschaften kann die Satzung etwas anderes bestimmen.“
  * § 170 Abs 3 Satz 3: „Stehen Einlagen in verhältnismäßig unerheblichem Umfang aus, so hindert dies die Ausgabe der neuen Aktien nicht.“
  * § 170 Abs 3 Satz 4: „In der ersten Anmeldung der Durchführung der Erhöhung des Grundkapitals ist anzugeben, welche Einlagen auf das bisherige Grundkapital rückständig sind und warum sie nicht geleistet werden können.“
* **§ 171 AktG:**
  * § 171 Abs 1 Satz 1: „Über den Inhalt der Aktienrechte und die Bedingungen der Aktienausgabe entscheidet der Vorstand, soweit die Ermächtigung keine Bestimmungen enthält.“
  * § 171 Abs 1 Satz 2: „Der Vorstand darf die Entscheidung nur mit Zustimmung des Aufsichtsrats treffen; gleiches gilt für die Entscheidung des Vorstands gemäß § 170 Abs. 2 über den Ausschluß des Bezugsrechts; der Vorstand hat hierüber in sinngemäßer Anwendung von § 153 Abs. 4 zweiter Satz spätestens zwei Wochen vor Zustandekommen des Aufsichtratsbeschlusses einen Bericht zu veröffentlichen; wird das genehmigte Kapital zur Bedienung von Aktienoptionen verwendet, so hat der Bericht auch die Angaben gemäß § 159 Abs. 2 Z 3 zu enthalten.“
  * § 171 Abs 2: „Sind Vorzugsaktien ohne Stimmrecht vorhanden, so können Aktien mit vorhergehenden oder gleichstehenden Rechten nur ausgegeben werden, wenn die Ermächtigung dies vorsieht.“
* **§ 172 AktG:**
  * § 172 Abs 1: „Gegen Sacheinlagen (§ 20 Abs. 2) dürfen Aktien nur ausgegeben werden, wenn die Ermächtigung dies vorsieht.“
  * § 172 Abs 2 Satz 1: „Der Gegenstand der Sacheinlage, die Person, von der die Gesellschaft den Gegenstand erwirbt, sowie bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl und jeweils der Ausgabebetrag der bei der Sacheinlage zu gewährenden Aktien sind, wenn sie nicht in der Ermächtigung festgesetzt sind, vom Vorstand festzusetzen und in den Zeichnungsschein aufzunehmen.“
  * § 172 Abs 2 Satz 2: „Der Vorstand darf die Entscheidung nur mit Zustimmung des Aufsichtsrats treffen.“
  * § 172 Abs 3 Satz 1: „Bei Kapitalerhöhungen mit Sacheinlagen hat eine Prüfung durch einen oder mehrere Prüfer stattzufinden.“
  * § 172 Abs 3 Satz 2: „§ 25 Abs. 3 bis 5, §§ 26, 27, 42 und 44 gelten sinngemäß.“
  * § 172 Abs 3 Satz 3: „Das Gericht hat die Eintragung abzulehnen, wenn die Prüfer erklären oder wenn es offensichtlich ist, daß der Wert der Sacheinlagen nicht unwesentlich hinter dem Ausgabebetrag der dafür zu gewährenden Aktien zurückbleibt.“
  * § 172 Abs 3 Satz 4: „Das Gericht hat den Beteiligten vorher Gelegenheit zu geben, den Beanstandungen abzuhelfen.“
  * § 172 Abs 4 Satz 1: „Ohne die vorgeschriebene Festsetzung sind Vereinbarungen über Sacheinlagen und die Rechtshandlungen zu ihrer Ausführung der Gesellschaft gegenüber unwirksam.“
  * § 172 Abs 4 Satz 2: „Gleiches gilt, wenn die Festsetzung des Vorstands nicht in den Zeichnungsschein aufgenommen ist.“
  * § 172 Abs 4 Satz 3: „Ist die Durchführung der Erhöhung des Grundkapitals eingetragen, so wird ihre Gültigkeit durch diese Unwirksamkeit nicht berührt.“
  * § 172 Abs 4 Satz 4: „Der Aktionär bleibt verpflichtet, den Ausgabebetrag der Aktien einzuzahlen.“
  * § 172 Abs 4 Satz 5: „Die Unwirksamkeit kann durch Satzungsänderung nicht geheilt werden, nachdem die Durchführung der Erhöhung des Grundkapitals in das Firmenbuch eingetragen worden ist.“
* **§ 173 AktG:**
  * § 173 Satz 1: „Sind vor Eintragung der Gesellschaft Vereinbarungen getroffen worden, wonach auf das genehmigte Kapital eine Sacheinlage zu leisten ist, so muß die Satzung die im Fall der Ausgabe gegen Sacheinlagen bezeichneten Festsetzungen enthalten.“
  * § 173 Satz 2: „Dabei gelten sinngemäß § 20 Abs. 3, §§ 24 bis 27, § 29 Abs. 2 Z 2, 4 und 5, § 42 über die Gründung der Gesellschaft; an die Stelle der Gründer tritt der Vorstand und an die Stelle der Anmeldung und Eintragung der Gesellschaft die Anmeldung und Eintragung der Durchführung der Erhöhung des Grundkapitals.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: ‚AktG §169‘ (2 Treffer), ‚§170‘ (2), ‚§171‘ bis ‚§173‘ (0); Suchworte ‚genehmigtes Kapital Bezugsrechtsausschluss‘ (Rechtssätze 0, Entscheidungstexte 1, nicht gelesen). VwGH und VfGH: nicht abgefragt.

* § 169, OGH **RS0109375** (`ECLI:AT:OGH0002:1998:RS0109375`, 6Ob200/97y; 26. Februar 1998, zur damaligen Fassung mit demselben Satz 1 des Abs 3): »Nach § 169 Abs 3 AktG ist, anders als nach § 159 Abs 3 leg cit bei der Berechnung des Höchstausmaßes des genehmigten Kapitales, nicht der Zeitpunkt der Beschlußfassung (durch die Gesellschafter oder) durch die Hauptversammlung, sondern jener der Eintragung (der Gesellschaft oder) des satzungsändernden Hauptversammlungsbeschlusses im Firmenbuch entscheidend.« Gerechnet in `nennbetragZulaessig169`.

## Spannungen

**Wortlautfragen (§ 169):**

* **‚Zur Zeit der Ermächtigung‘:** Ob der Tag des Beschlusses oder der Eintragung zählt, sagt der Wortlaut nicht; nach RS0109375 zählt die Eintragung. `nennbetragZulaessig169` rechnet mit dem Grundkapital bei der Eintragung.
* **‚Höchstens fünf Jahre‘:** Ob eine länger bestimmte Ermächtigung ganz unwirksam ist oder auf fünf Jahre gekürzt wird, sagt der Text nicht; `ermaechtigungAusuebbar169` gibt für die ersten fünf Jahre `offen` und danach `nein`.
* **Verpflichtung zur Einzahlung vor der Eintragung (§ 172 Abs 4):** ‚Der Aktionär bleibt verpflichtet‘ steht ohne Bedingung der Eintragung. Vor der Eintragung der Erhöhung gibt es die neuen Aktien und damit den Aktionär daraus noch nicht; gerechnet wird die Pflicht erst danach, vorher `nichtGeregelt` (`sacheinlageUnwirksam172`).

## Befunde

Das genehmigte Kapital ist eine Ermächtigung in der Satzung, mit der der Vorstand später selbst neue Aktien ausgeben darf, ohne dass die Hauptversammlung nochmals abstimmt.

* **Fünf Jahre ab Eintragung (`ermaechtigung_hoechstens_fuenf_jahre`):** Die Frist läuft von der Eintragung der Gesellschaft oder der Satzungsänderung, nicht vom Beschluss. Vor der Eintragung gibt es die Ermächtigung nicht, nach dem letzten Tag erlischt sie ohne Verschiebung.
* **Halbes Grundkapital (`hoechstausmass_halb`):** Maßgebend ist das Grundkapital bei Eintragung der Ermächtigung, nicht das bei der Ausgabe.
* **Mehrheit nur verschärfbar (`mehrheit_nur_groesser169`, `beschluss169_alle_voraussetzungen`):** Die Satzung kann die Dreiviertelmehrheit hier nur durch eine größere ersetzen; dazu braucht es die einfache Stimmenmehrheit, und bei mehreren Aktiengattungen muss jede gesondert zustimmen.
* **Bericht vor dem Ausschluss des Bezugsrechts:** Entscheidet der Vorstand, dass die bisherigen Aktionäre keine neuen Aktien beziehen dürfen (Bezugsrechtsausschluss), muss er spätestens zwei Wochen vor dem Beschluss des Aufsichtsrats berichten (`berichtRechtzeitig171`).
* **Ausstehende Einlagen:** Solange auf das alte Kapital noch Einlagen geleistet werden können, gibt es keine neuen Aktien, außer sie sind verhältnismäßig unerheblich (`hindertAusgabe170`).
* **Sacheinlagen (`sacheinlage_unwirksam_nach_eintragung`):** Ohne die vorgeschriebene Festsetzung sind sie gegenüber der Gesellschaft unwirksam; nach Eintragung bleibt die Erhöhung gültig, der Aktionär muss aber Geld zahlen.

**Annahmen:** (1) Beträge in Cent. (2) Das Fristende nach § 169 ist der entsprechende Tag nach § 902 Abs 2 ABGB, ohne Verschiebung: Die Zeit läuft bloß ab. (3) Die nötige Stimmenmehrheit (§ 121 Abs 2) neben der Kapitalmehrheit ist die Eingabe `stimmenmehrheit`; sie umfasst auch die gesonderten Abstimmungen der Gattungen. Eine Klausel zur Kapitalmehrheit mit Nenner oder Zähler null gibt keine Antwort (ein Zähler null zählt hier als kleinere Klausel), eine über eins `offen`. (4) Ohne die Ermächtigung darf der Vorstand das Bezugsrecht nicht ausschließen, weil § 153 den Ausschluss sonst der Hauptversammlung vorbehält. (5) Gelesen ist nur die Fassung ab 1. August 2009; davor geben die Funktionen `none`.

## Nicht modelliert

* @nicht-modelliert p170/abs1: Verweisung auf §§ 152 bis 158 (Zeichnung, Anmeldung und Eintragung der Kapitalerhöhung), dort zu rechnen.
* @nicht-modelliert p170/abs3/satz4: Inhaltspflicht der Anmeldung (welche Einlagen rückständig sind und warum), keine Rechenregel.
* @nicht-modelliert p172/abs3/satz1: Prüfungspflicht bei Sacheinlagen; die Prüfung selbst ist keine Rechenregel.
* @nicht-modelliert p172/abs3/satz2: Sinngemäße Verweisung auf die §§ 25, 26, 27, 42 und 44 (Gründung).
* @nicht-modelliert p173/t1/satz2: Sinngemäße Verweisung auf die Gründungsvorschriften, an die Stelle der Gründer tritt der Vorstand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 169–173 AktG, OGH RS0109375 | `ermaechtigung_hoechstens_fuenf_jahre`, `hoechstausmass_halb`, `mehrheit_nur_groesser169`, `sacheinlage_unwirksam_nach_eintragung`

namespace AustrianLawLean.AktG.GenehmigtesKapital169

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion Ende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.Kapitalerhoehung149 (Kapitalmehrheit kapitalErreicht nurGroesser)

/-- Erster Tag der gelesenen Fassungen der §§ 169 bis 173. -/
def ab169 : Datum := ⟨2009, 8, 1⟩

private def gelesen {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab169 then none else some x

/-! ## Die Mehrheit (auch für §§ 175, 203 und 174) -/

/-- Wie die Satzung die gesetzliche Kapitalmehrheit ändern darf. -/
inductive Aenderbarkeit where
  /-- ‚durch eine größere Kapitalmehrheit‘ (§§ 169, 175, 203). -/
  | nurGroessere
  /-- ‚durch eine andere Kapitalmehrheit‘ (§§ 149, 174). -/
  | andere
  deriving DecidableEq

/-- Die Satzungsklausel der §§ 169, 175 und 203 als Bruch; ohne Klausel gilt das Gesetz.
    * Keine Stelle allein; Baustein. -/
def klausel169 : Option (Nat × Nat) → Kapitalmehrheit
  | none => .gesetzlich
  | some (z, n) => .bruch z n

/-- **Die Kapitalmehrheit** der Beschlüsse nach §§ 169, 175, 203 (`.nurGroessere`) und 174 (`.andere`), gerechnet mit dem gemeinsamen Baustein
    `Kapitalerhoehung149.kapitalErreicht`: ohne Klausel drei Viertel; bei ‚größere‘ ist eine kleinere Klausel unbeachtlich
    (`Kapitalerhoehung149.nurGroesser`); bei ‚andere‘ gilt sie wie bei § 149 Abs 1 (einfache Mehrheit oder Bruch: bis zur Hälfte keine
    Kapitalmehrheit, ab drei Vierteln ja, dazwischen `offen`). Nenner oder Zähler null: `none` (bei ‚größere‘ zählt ein Zähler null als kleinere
    Klausel); Quote über eins: `offen`. Mehr Ja-Kapital als vertretenes: `none`.
    * Keine Stelle allein; die Stellen tragen die Funktionen, die den Baustein verwenden. -/
def kapitalMehrheit (a : Aenderbarkeit) (satzung : Kapitalmehrheit) (jaKapital vertreten : Nat) : Option Wertung :=
  kapitalErreicht (match a with
    | .nurGroessere => nurGroesser satzung
    | .andere => satzung) jaKapital vertreten

/-- Ja-Kapital und vertretenes Kapital einer gesonderten Abstimmung; `none`: nicht abgestimmt. -/
abbrev Sonderabstimmung := Option (Nat × Nat)

/-- Alle Gattungen stimmen mit der erforderlichen Mehrheit gesondert zu; bei nur einer Gattung (leere Liste oder ein Eintrag)
    braucht es keine gesonderte Abstimmung. Eine nicht abstimmende Gattung (`none` als Eintrag) verhindert den Beschluss; eine unmögliche
    Abstimmung oder eine Klausel mit Nenner oder Zähler null gibt `none`, eine Quote über eins `offen`. Die Stimmenmehrheit je Gattung ist Teil der
    Eingabe `stimmenmehrheit` der Beschlussfunktion.
    * Keine Stelle allein; Baustein für § 149 Abs 2 sinngemäß und § 175 Abs 2. -/
def alleGattungen (a : Aenderbarkeit) (satzung : Kapitalmehrheit) (gattungen : List Sonderabstimmung) : Option Wertung :=
  if gattungen.length ≤ 1 then some .ja
  else (gattungen.mapM (fun g => match g with
      | none => some Wertung.nein
      | some (ja, v) => kapitalMehrheit a satzung ja v)).map (fun (ws : List Wertung) => ws.foldl Wertung.und .ja)

/-! ## Ermächtigung (§ 169) -/

/-- **§ 169 Abs 1 und Abs 2 Satz 1:** Darf der Vorstand am Tag `tag` die Ermächtigung ausüben? `eintragung` ist die Eintragung der
    Gesellschaft oder der Satzungsänderung (`none`: noch nicht eingetragen), `monate` die in der Satzung bestimmte Dauer.
    @key 10002070/p169/abs1
    @key 10002070/p169/abs2/satz1 -/
def ermaechtigungAusuebbar169 (eintragung : Option Datum) (monate : Nat) (tag : Datum) : Option Wertung :=
  gelesen tag
    (match eintragung with
      | none => .nein
      | some e =>
        if Datum.lt tag e then .nein
        else if monate ≤ 60 then Wertung.ofBool (Datum.le tag (Datum.plusMonate e monate))
        else if Datum.le tag (Datum.plusMonate e 60) then .offen else .nein)

/-- **§ 169 Abs 2 Satz 2 und 3:** Ist der Beschluss über die Ermächtigung durch Satzungsänderung gefasst? Mehrheit des vertretenen
    Grundkapitals (die Satzung kann nur eine größere verlangen), Zustimmung jeder Aktiengattung (§ 149 Abs 2 sinngemäß) und die
    weiteren Erfordernisse der Satzung. Daneben die einfache Mehrheit der abgegebenen Stimmen (§ 121 Abs 2): `stimmenmehrheit` ist sie
    für den Beschluss und jede gesonderte Abstimmung zusammen.
    @key 10002070/p169/abs2/satz2
    @key 10002070/p169/abs2/satz3 -/
def beschlussErmaechtigung169 (tag : Datum) (satzung : Option (Nat × Nat)) (jaKapital vertreten : Nat)
    (gattungen : List Sonderabstimmung) (stimmenmehrheit weitereErfordernisse : Wertung) : Option Wertung :=
  (kapitalMehrheit .nurGroessere (klausel169 satzung) jaKapital vertreten).bind fun k =>
    (alleGattungen .nurGroessere (klausel169 satzung) gattungen).bind fun g =>
      gelesen tag (Wertung.und (Wertung.und (Wertung.und k g) stimmenmehrheit) weitereErfordernisse)

/-- **§ 169 Abs 3 Satz 1:** Ist der Nennbetrag des genehmigten Kapitals zulässig? Höchstens die Hälfte des Grundkapitals zur Zeit
    der Ermächtigung (nach RS0109375 bei der Eintragung).
    @key 10002070/p169/abs3/satz1 -/
def nennbetragZulaessig169 (tag : Datum) (genehmigt grundkapitalBeiEintragung : Nat) : Option Bool :=
  gelesen tag (decide (2 * genehmigt ≤ grundkapitalBeiEintragung))

/-- **§ 169 Abs 3 Satz 2:** Neue Aktien nur mit Zustimmung des Aufsichtsrats.
    @key 10002070/p169/abs3/satz2 -/
def ausgabeMitZustimmung169 (tag : Datum) (aufsichtsratStimmtZu : Bool) : Option Ausgang :=
  gelesen tag (if aufsichtsratStimmtZu then .nichtGeregelt else .ausgeschlossen)

/-- **§ 169 Abs 3 Satz 3:** Bei Stückaktien muss sich die Zahl der Aktien im Verhältnis des Erhöhungsbetrags zum bisherigen
    Grundkapital vergrößern.
    @key 10002070/p169/abs3/satz3 -/
def stueckzahlGewahrt169 (tag : Datum) (aktienBisher aktienNeu grundkapitalBisher erhoehung : Nat) : Option Bool :=
  gelesen tag (decide (aktienNeu * grundkapitalBisher = aktienBisher * erhoehung))

/-! ## Ausgabe (§ 170) -/

/-- **§ 170 Abs 2 Satz 1:** Darf der Vorstand über den Ausschluss des Bezugsrechts entscheiden? Nur, wenn die Ermächtigung es vorsieht.
    @key 10002070/p170/abs2/satz1 -/
def vorstandDarfAusschliessen170 (tag : Datum) (ermaechtigungSiehtVor : Bool) : Option Ausgang :=
  gelesen tag (if ermaechtigungSiehtVor then .besteht else .ausgeschlossen)

/-- **§ 170 Abs 2 Satz 2:** Gilt § 153 Abs 4 sinngemäß? Wenn die Ermächtigung den Ausschluss vorsieht und durch
    Satzungsänderung erteilt wird.
    @key 10002070/p170/abs2/satz2 -/
def gilt153Abs4_170 (tag : Datum) (vorgesehen durchSatzungsaenderung : Bool) : Option Ausgang :=
  gelesen tag (if vorgesehen && durchSatzungsaenderung then .besteht else .nichtGeregelt)

/-- **§ 170 Abs 3 Satz 1 bis 3:** Hindern ausstehende Einlagen die Ausgabe? `ja` hindert, `nein` nicht. Bei Versicherungsgesellschaften
    kann die Satzung etwas anderes bestimmen (`satzungErlaubtAusgabe`).
    @key 10002070/p170/abs3/satz1
    @key 10002070/p170/abs3/satz2
    @key 10002070/p170/abs3/satz3 -/
def hindertAusgabe170 (tag : Datum) (ausstehendUndLeistbar versicherung satzungErlaubtAusgabe : Bool) (unerheblich : Wertung) :
    Option Wertung :=
  gelesen tag
    (if !ausstehendUndLeistbar then .nein
     else if versicherung && satzungErlaubtAusgabe then .nein
     else unerheblich.nicht)

/-! ## Vorstandsentscheidungen (§ 171) -/

/-- Wer über den Inhalt der Aktienrechte und die Ausgabebedingungen entscheidet. -/
inductive Entscheider171 where
  | ermaechtigung
  | vorstand
  deriving DecidableEq

/-- **§ 171 Abs 1 Satz 1:** Der Vorstand entscheidet, soweit die Ermächtigung keine Bestimmungen enthält.
    @key 10002070/p171/abs1/satz1 -/
def entscheidetAktienrechte171 (tag : Datum) (ermaechtigungRegelt : Bool) : Option Entscheider171 :=
  gelesen tag (if ermaechtigungRegelt then .ermaechtigung else .vorstand)

/-- Was der Vorstand bei einer Entscheidung über Inhalt, Bedingungen oder Bezugsrechtsausschluss braucht. -/
structure Entscheidung171 where
  /-- Zustimmung des Aufsichtsrats. -/
  zustimmungNoetig : Bool
  /-- Ein Bericht ist zu veröffentlichen (nur beim Ausschluss des Bezugsrechts). -/
  berichtNoetig : Bool
  /-- Der Bericht muss die Angaben nach § 159 Abs 2 Z 3 enthalten (Aktienoptionen). -/
  optionsangaben : Bool
  deriving DecidableEq

/-- **§ 171 Abs 1 Satz 2:** Zustimmung des Aufsichtsrats und, beim Ausschluss des Bezugsrechts, der Bericht.
    @key 10002070/p171/abs1/satz2 -/
def anforderungen171 (tag : Datum) (ausschlussDesBezugsrechts fuerAktienoptionen : Bool) : Option Entscheidung171 :=
  gelesen tag { zustimmungNoetig := true, berichtNoetig := ausschlussDesBezugsrechts,
                optionsangaben := ausschlussDesBezugsrechts && fuerAktienoptionen }

/-- **§ 171 Abs 1 Satz 2 (Frist):** Wurde der Bericht spätestens zwei Wochen vor dem Beschluss des Aufsichtsrats veröffentlicht?
    @key 10002070/p171/abs1/satz2 -/
def berichtRechtzeitig171 (k : Fristkalender) (veroeffentlicht aufsichtsratBeschluss : Datum) : Option Wertung :=
  gelesen aufsichtsratBeschluss
    ((Fristfunktion.rueckwaerts.ende k (aufsichtsratBeschluss.toTag - 14)).rechtzeitig veroeffentlicht.toTag)

/-- **§ 171 Abs 2:** Bei stimmrechtslosen Vorzugsaktien dürfen Aktien mit vorhergehenden oder gleichstehenden Rechten nur
    ausgegeben werden, wenn die Ermächtigung das vorsieht.
    @key 10002070/p171/abs2 -/
def vorzugsausgabe171 (tag : Datum) (stimmrechtsloseVorzugsaktienVorhanden vorgehendOderGleichstehend ermaechtigungSiehtVor : Bool) :
    Option Ausgang :=
  gelesen tag
    (if stimmrechtsloseVorzugsaktienVorhanden && vorgehendOderGleichstehend && !ermaechtigungSiehtVor then .ausgeschlossen
     else .nichtGeregelt)

/-! ## Sacheinlagen (§§ 172 und 173) -/

/-- **§ 172 Abs 1:** Aktien gegen Sacheinlagen nur, wenn die Ermächtigung das vorsieht.
    @key 10002070/p172/abs1 -/
def sacheinlageAusgabe172 (tag : Datum) (ermaechtigungSiehtVor : Bool) : Option Ausgang :=
  gelesen tag (if ermaechtigungSiehtVor then .nichtGeregelt else .ausgeschlossen)

/-- Wer die Festsetzungen der Sacheinlage trifft. -/
structure Festsetzung172 where
  /-- Der Vorstand hat festzusetzen. -/
  vorstandSetztFest : Bool
  /-- Der Vorstand braucht die Zustimmung des Aufsichtsrats. -/
  zustimmungNoetig : Bool
  /-- Die Festsetzung gehört in den Zeichnungsschein. -/
  inZeichnungsschein : Bool
  deriving DecidableEq

/-- **§ 172 Abs 2:** Gegenstand, Person und Aktien der Sacheinlage setzt der Vorstand fest, wenn die Ermächtigung es nicht tut.
    @key 10002070/p172/abs2/satz1
    @key 10002070/p172/abs2/satz2 -/
def festsetzungSacheinlage172 (tag : Datum) (inErmaechtigungFestgesetzt : Bool) : Option Festsetzung172 :=
  gelesen tag { vorstandSetztFest := !inErmaechtigungFestgesetzt, zustimmungNoetig := !inErmaechtigungFestgesetzt,
                inZeichnungsschein := !inErmaechtigungFestgesetzt }

/-- Was das Gericht bei der Eintragung tut. -/
structure Gericht172 where
  /-- Die Eintragung ist abzulehnen. -/
  ablehnen : Wertung
  /-- Vorher ist Gelegenheit zu geben, die Beanstandungen abzustellen. -/
  vorherGelegenheit : Bool
  deriving DecidableEq

/-- **§ 172 Abs 3 Satz 3 und 4:** Ablehnung, wenn die Prüfer erklären oder offensichtlich ist, dass der Wert der Sacheinlagen nicht
    unwesentlich hinter dem Ausgabebetrag zurückbleibt; vorher ist Abhilfe zu ermöglichen.
    @key 10002070/p172/abs3/satz3
    @key 10002070/p172/abs3/satz4 -/
def eintragungAblehnen172 (tag : Datum) (prueferErklaeren offensichtlich : Wertung) : Option Gericht172 :=
  gelesen tag
    (let a := Wertung.oder prueferErklaeren offensichtlich
     { ablehnen := a, vorherGelegenheit := decide (a ≠ .nein) })

/-- Folgen einer unwirksamen Sacheinlage. -/
structure Unwirksamkeit172 where
  /-- Vereinbarung und Ausführung sind der Gesellschaft gegenüber unwirksam. -/
  unwirksam : Bool
  /-- Die Gültigkeit der eingetragenen Erhöhung bleibt unberührt (`nichtGeregelt`: nichts darüber). -/
  erhoehungGueltig : Ausgang
  /-- Der Aktionär muss den Ausgabebetrag einzahlen. -/
  bareinlagepflicht : Ausgang
  /-- Heilung durch Satzungsänderung. -/
  heilungDurchSatzung : Ausgang
  deriving DecidableEq

/-- **§ 172 Abs 4:** `inErmaechtigung`: die Festsetzung steht in der Ermächtigung; `vorstandFestgesetzt` und
    `imZeichnungsschein`: der Vorstand hat festgesetzt und die Festsetzung steht im Zeichnungsschein; `eingetragen`: die
    Durchführung der Erhöhung ist eingetragen.
    @key 10002070/p172/abs4/satz1
    @key 10002070/p172/abs4/satz2
    @key 10002070/p172/abs4/satz3
    @key 10002070/p172/abs4/satz4
    @key 10002070/p172/abs4/satz5 -/
def sacheinlageUnwirksam172 (tag : Datum) (inErmaechtigung vorstandFestgesetzt imZeichnungsschein eingetragen : Bool) :
    Option Unwirksamkeit172 :=
  gelesen tag
    (let u := !(inErmaechtigung || (vorstandFestgesetzt && imZeichnungsschein))
     { unwirksam := u,
       erhoehungGueltig := if u && eingetragen then .besteht else .nichtGeregelt,
       bareinlagepflicht := if u && eingetragen then .besteht else .nichtGeregelt,
       heilungDurchSatzung := if u && eingetragen then .ausgeschlossen else .nichtGeregelt })

/-- **§ 173 Satz 1:** Sind vor Eintragung der Gesellschaft Vereinbarungen über eine Sacheinlage auf das genehmigte Kapital getroffen,
    so muss die Satzung die Festsetzungen enthalten.
    @key 10002070/p173/t1/satz1 -/
def satzungMussFestsetzen173 (tag : Datum) (vereinbarungVorEintragung : Bool) : Option Ausgang :=
  gelesen tag (if vereinbarungVorEintragung then .besteht else .nichtGeregelt)

/-! ## Befunde als Sätze -/

/-- Nach dem Ende des fünften Jahres ab Eintragung ist die Ermächtigung nicht mehr ausübbar
    (bei einer Bestimmung von genau fünf Jahren). -/
theorem ermaechtigung_hoechstens_fuenf_jahre (e tag : Datum) (h : Datum.le tag (Datum.plusMonate e 60) = false)
    (hg : Datum.lt tag ab169 = false) (he : Datum.lt tag e = false) :
    ermaechtigungAusuebbar169 (some e) 60 tag = some .nein := by
  simp [ermaechtigungAusuebbar169, gelesen, hg, he, h, Wertung.ofBool]

/-- Beispiel an beiden Grenztagen: Eintragung am 5. März 2021, fünf Jahre: am 5. März 2026 noch, am 6. nicht mehr. -/
theorem ermaechtigung_grenztage169 :
    ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 60 ⟨2026, 3, 5⟩ = some .ja ∧
      ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 60 ⟨2026, 3, 6⟩ = some .nein ∧
      ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 72 ⟨2026, 3, 5⟩ = some .offen ∧
      ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 72 ⟨2026, 3, 6⟩ = some .nein ∧
      ermaechtigungAusuebbar169 none 60 ⟨2026, 3, 5⟩ = some .nein := by decide

/-- Die Hälfte genau ist zulässig, ein Cent mehr nicht. -/
theorem hoechstausmass_halb (gk : Nat) :
    nennbetragZulaessig169 ⟨2026, 1, 2⟩ gk (2 * gk) = some true ∧
      nennbetragZulaessig169 ⟨2026, 1, 2⟩ (gk + 1) (2 * gk) = some false := by
  have h : Datum.lt ⟨2026, 1, 2⟩ ab169 = false := by decide
  constructor <;> simp [nennbetragZulaessig169, gelesen, h] <;> omega

/-- Eine Satzung, die weniger als drei Viertel verlangt, senkt die Mehrheit beim genehmigten Kapital nicht. -/
theorem mehrheit_nur_groesser169 (ja v z n : Nat) (h : kapitalMehrheit .nurGroessere (.bruch z n) ja v = some .ja) :
    AktG.Grundzuege.dreiViertelKapital ja v = some true := by
  have hwahr : ∀ b : Bool, Wertung.ofBool b = .ja → b = true := by decide
  by_cases hv : v < ja
  · simp [kapitalMehrheit, kapitalErreicht, hv] at h
  have hd : AktG.Grundzuege.dreiViertelKapital ja v = some (decide (0 < v) && decide (3 * v ≤ 4 * ja)) := by
    simp [AktG.Grundzuege.dreiViertelKapital, hv]
  rw [hd]
  by_cases h34 : 3 * n ≤ 4 * z
  · have hg : nurGroesser (.bruch z n) = .bruch z n := by simp [nurGroesser, h34]
    simp only [kapitalMehrheit, hg, kapitalErreicht, hv, ite_false] at h
    by_cases h0 : n = 0
    · simp [h0] at h
    by_cases hzn : n < z
    · simp [h0, hzn] at h
    have h1 : z ≠ 0 := by omega
    have h2 : ¬ 2 * z ≤ n := by omega
    simp only [h0, hzn, h1, h2, ite_false, Option.some.injEq] at h
    have h' := hwahr _ h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h'
    have hle : n * (3 * v) ≤ n * (4 * ja) := by
      calc n * (3 * v) = (3 * n) * v := by rw [Nat.mul_left_comm, Nat.mul_assoc]
        _ ≤ (4 * z) * v := Nat.mul_le_mul_right _ h34
        _ = 4 * (z * v) := Nat.mul_assoc _ _ _
        _ ≤ 4 * (n * ja) := Nat.mul_le_mul_left _ h'.2
        _ = n * (4 * ja) := Nat.mul_left_comm _ _ _
    have h3 := Nat.le_of_mul_le_mul_left hle (Nat.pos_of_ne_zero h0)
    simp [h'.1, h3]
  · have hg : nurGroesser (.bruch z n) = .gesetzlich := by simp [nurGroesser, h34]
    simp only [kapitalMehrheit, hg, kapitalErreicht, hv, ite_false, hd, Option.map_some, Option.some.injEq] at h
    rw [hwahr _ h]

/-- Bei ‚andere Kapitalmehrheit‘ kann die Satzung dagegen eine kleinere Quote setzen: zwei Drittel genügen dann; beim genehmigten Kapital
    bleibt es bei drei Vierteln. Die Hälfte des vertretenen Kapitals ist keine Kapitalmehrheit, dazwischen (60 von 100) ist offen. -/
theorem andere_quote_kann_kleiner_sein :
    kapitalMehrheit .andere (.bruch 2 3) 70 100 = some .ja ∧ kapitalMehrheit .nurGroessere (.bruch 2 3) 70 100 = some .nein ∧
      kapitalMehrheit .andere (.bruch 1 2) 60 100 = some .offen ∧ kapitalMehrheit .andere (.bruch 1 2) 50 100 = some .nein := by decide

/-- Nach der Eintragung bleibt die Erhöhung gültig, der Aktionär zahlt bar, die Satzung heilt nichts. -/
theorem sacheinlage_unwirksam_nach_eintragung :
    sacheinlageUnwirksam172 ⟨2026, 1, 2⟩ false true false true
      = some { unwirksam := true, erhoehungGueltig := .besteht, bareinlagepflicht := .besteht, heilungDurchSatzung := .ausgeschlossen } := by
  decide

/-- Beide Grenztage der gelesenen Fassungen: am 1. August 2009 antworten die Funktionen, am Vortag nicht. -/
theorem fassung_grenztage169 :
    (ermaechtigungAusuebbar169 none 60 ⟨2009, 8, 1⟩).isSome ∧ (ermaechtigungAusuebbar169 none 60 ⟨2009, 7, 31⟩).isNone ∧
    (beschlussErmaechtigung169 ⟨2009, 8, 1⟩ none 3 4 [] .ja .ja).isSome ∧ (beschlussErmaechtigung169 ⟨2009, 7, 31⟩ none 3 4 [] .ja .ja).isNone ∧
    (nennbetragZulaessig169 ⟨2009, 8, 1⟩ 1 2).isSome ∧ (nennbetragZulaessig169 ⟨2009, 7, 31⟩ 1 2).isNone ∧
    (ausgabeMitZustimmung169 ⟨2009, 8, 1⟩ true).isSome ∧ (ausgabeMitZustimmung169 ⟨2009, 7, 31⟩ true).isNone ∧
    (stueckzahlGewahrt169 ⟨2009, 8, 1⟩ 1 1 1 1).isSome ∧ (stueckzahlGewahrt169 ⟨2009, 7, 31⟩ 1 1 1 1).isNone ∧
    (vorstandDarfAusschliessen170 ⟨2009, 8, 1⟩ true).isSome ∧ (vorstandDarfAusschliessen170 ⟨2009, 7, 31⟩ true).isNone ∧
    (gilt153Abs4_170 ⟨2009, 8, 1⟩ true true).isSome ∧ (gilt153Abs4_170 ⟨2009, 7, 31⟩ true true).isNone ∧
    (hindertAusgabe170 ⟨2009, 8, 1⟩ true false false .ja).isSome ∧ (hindertAusgabe170 ⟨2009, 7, 31⟩ true false false .ja).isNone ∧
    (entscheidetAktienrechte171 ⟨2009, 8, 1⟩ true).isSome ∧ (entscheidetAktienrechte171 ⟨2009, 7, 31⟩ true).isNone ∧
    (anforderungen171 ⟨2009, 8, 1⟩ true true).isSome ∧ (anforderungen171 ⟨2009, 7, 31⟩ true true).isNone ∧
    (berichtRechtzeitig171 Grundlagen.Fristende.kalender2026 ⟨2009, 7, 1⟩ ⟨2009, 8, 1⟩).isSome ∧
    (berichtRechtzeitig171 Grundlagen.Fristende.kalender2026 ⟨2009, 7, 1⟩ ⟨2009, 7, 31⟩).isNone ∧
    (vorzugsausgabe171 ⟨2009, 8, 1⟩ true true true).isSome ∧ (vorzugsausgabe171 ⟨2009, 7, 31⟩ true true true).isNone ∧
    (sacheinlageAusgabe172 ⟨2009, 8, 1⟩ true).isSome ∧ (sacheinlageAusgabe172 ⟨2009, 7, 31⟩ true).isNone ∧
    (festsetzungSacheinlage172 ⟨2009, 8, 1⟩ true).isSome ∧ (festsetzungSacheinlage172 ⟨2009, 7, 31⟩ true).isNone ∧
    (eintragungAblehnen172 ⟨2009, 8, 1⟩ .ja .ja).isSome ∧ (eintragungAblehnen172 ⟨2009, 7, 31⟩ .ja .ja).isNone ∧
    (sacheinlageUnwirksam172 ⟨2009, 8, 1⟩ true true true true).isSome ∧
    (sacheinlageUnwirksam172 ⟨2009, 7, 31⟩ true true true true).isNone ∧
    (satzungMussFestsetzen173 ⟨2009, 8, 1⟩ true).isSome ∧ (satzungMussFestsetzen173 ⟨2009, 7, 31⟩ true).isNone := by decide

/-- Vor, am Tag der Eintragung und bei einer zu langen Bestimmung (61 Monate). -/
theorem ermaechtigung_raender169 :
    ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 60 ⟨2021, 3, 4⟩ = some .nein ∧
    ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 60 ⟨2021, 3, 5⟩ = some .ja ∧
    ermaechtigungAusuebbar169 (some ⟨2021, 3, 5⟩) 61 ⟨2021, 3, 6⟩ = some .offen := by decide

/-- Kapitalmehrheit und Gattungen an den Rändern. -/
theorem kapitalmehrheit_raender :
    kapitalMehrheit .nurGroessere .gesetzlich 3 4 = some .ja ∧ kapitalMehrheit .nurGroessere .gesetzlich 74999999 100000000 = some .nein ∧
    kapitalMehrheit .nurGroessere .gesetzlich 4 3 = none ∧ kapitalMehrheit .nurGroessere .gesetzlich 0 0 = some .nein ∧
    kapitalMehrheit .nurGroessere .gesetzlich 2 4 = some .nein ∧ kapitalMehrheit .andere (.bruch 1 1) 1 1 = some .ja ∧
    kapitalMehrheit .andere (.bruch 1 2) 3 4 = some .ja ∧ kapitalMehrheit .andere (.bruch 0 1) 0 0 = none ∧
    kapitalMehrheit .andere (.bruch 0 0) 1 1 = none ∧ kapitalMehrheit .andere (.bruch 2 3) 1 3 = some .nein ∧
    kapitalMehrheit .nurGroessere (.bruch 0 0) 3 4 = none ∧ kapitalMehrheit .nurGroessere (.bruch 5 4) 3 4 = some .offen ∧
    kapitalMehrheit .nurGroessere (.bruch 1 0) 3 4 = none ∧ kapitalMehrheit .andere (.bruch 5 4) 3 4 = some .offen ∧
    kapitalMehrheit .andere .einfach 60 100 = some .ja ∧ kapitalMehrheit .andere .einfach 50 100 = some .nein ∧
    kapitalMehrheit .nurGroessere .einfach 60 100 = some .nein ∧
    kapitalMehrheit .nurGroessere (.bruch 9 10) 3 4 = some .nein ∧
    alleGattungen .nurGroessere .gesetzlich [] = some .ja ∧ alleGattungen .nurGroessere .gesetzlich [none] = some .ja ∧
    alleGattungen .nurGroessere .gesetzlich [none, none] = some .nein ∧
    alleGattungen .nurGroessere .gesetzlich [some (3, 4), some (3, 4)] = some .ja ∧
    alleGattungen .nurGroessere .gesetzlich [some (3, 4), some (2, 4)] = some .nein ∧
    alleGattungen .nurGroessere .gesetzlich [some (3, 4), some (5, 4)] = none ∧
    alleGattungen .nurGroessere (.bruch 5 4) [some (3, 4), some (3, 4)] = some .offen ∧
    alleGattungen .andere (.bruch 1 2) [some (3, 4), some (60, 100)] = some .offen := by decide

/-- Der Beschluss braucht Mehrheit, Gattungen und die weiteren Erfordernisse zugleich. -/
theorem beschluss169_alle_voraussetzungen :
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 3 4 [] .ja .ja = some .ja ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 2 4 [] .ja .ja = some .nein ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 3 4 [] .ja .nein = some .nein ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 3 4 [none, none] .ja .ja = some .nein ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ (some (1, 2)) 60 100 [some (60, 100), some (60, 100)] .ja .ja = some .nein ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 4 3 [] .ja .ja = none ∧ beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 3 4 [some (5, 4), some (3, 4)] .ja .ja = none  ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 3 4 [] .nein .ja = some .nein ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ none 3 4 [] .offen .ja = some .offen ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ (some (5, 4)) 3 4 [] .ja .ja = some .offen := by decide

/-- Zustimmung, Stückzahl, Bezugsrecht. -/
theorem ausgabe169_und170 :
    ausgabeMitZustimmung169 ⟨2026, 1, 2⟩ false = some .ausgeschlossen ∧
    ausgabeMitZustimmung169 ⟨2026, 1, 2⟩ true = some .nichtGeregelt ∧
    stueckzahlGewahrt169 ⟨2026, 1, 2⟩ 100 50 1000 500 = some true ∧ stueckzahlGewahrt169 ⟨2026, 1, 2⟩ 100 51 1000 500 = some false ∧
    vorstandDarfAusschliessen170 ⟨2026, 1, 2⟩ true = some .besteht ∧
    vorstandDarfAusschliessen170 ⟨2026, 1, 2⟩ false = some .ausgeschlossen ∧
    gilt153Abs4_170 ⟨2026, 1, 2⟩ true true = some .besteht ∧ gilt153Abs4_170 ⟨2026, 1, 2⟩ true false = some .nichtGeregelt ∧
    gilt153Abs4_170 ⟨2026, 1, 2⟩ false true = some .nichtGeregelt := by decide

/-- Ausstehende Einlagen: nur ohne Ausnahme und nicht unerheblich hindern sie. -/
theorem einlagen_hindern170 :
    hindertAusgabe170 ⟨2026, 1, 2⟩ false false false .nein = some .nein ∧
    hindertAusgabe170 ⟨2026, 1, 2⟩ true false false .nein = some .ja ∧
    hindertAusgabe170 ⟨2026, 1, 2⟩ true false false .ja = some .nein ∧
    hindertAusgabe170 ⟨2026, 1, 2⟩ true true true .nein = some .nein ∧
    hindertAusgabe170 ⟨2026, 1, 2⟩ true true false .nein = some .ja ∧
    hindertAusgabe170 ⟨2026, 1, 2⟩ true false true .nein = some .ja := by decide

/-- **§ 170 Abs 3 und § 149 Abs 4** sagen zu ausstehenden Einlagen dasselbe: Die ausstehende Einlage hindert die Ausgabe genau dann, wenn sie die Erhöhung sperrt. Gezeigt für die gekoppelte Eingabe, in der `leistbar` (ein `Bool`) zugleich bestimmt, ob etwas aussteht; den Fall, dass die Leistbarkeit offen ist (`.offen` bei § 149), kann § 170 nicht ausdrücken. -/
theorem einlagen170_wie_149 (leistbar versicherung satzung : Bool) (unerheblich : Wertung) :
    (hindertAusgabe170 ⟨2027, 1, 1⟩ leistbar versicherung satzung unerheblich).map ZPO.Revisionszulaessigkeit502.ausschlussWenn =
      AktG.Kapitalerhoehung149.ausstehendeSperren149 ⟨2027, 1, 1⟩ (if leistbar then 1 else 0) (Wertung.ofBool leistbar) unerheblich versicherung satzung := by
  cases leistbar <;> cases versicherung <;> cases satzung <;> cases unerheblich <;> decide

/-- Vorstandsentscheidungen des § 171. -/
theorem vorstand171 :
    entscheidetAktienrechte171 ⟨2026, 1, 2⟩ true = some .ermaechtigung ∧
    entscheidetAktienrechte171 ⟨2026, 1, 2⟩ false = some .vorstand ∧
    anforderungen171 ⟨2026, 1, 2⟩ true true = some { zustimmungNoetig := true, berichtNoetig := true, optionsangaben := true } ∧
    anforderungen171 ⟨2026, 1, 2⟩ true false = some { zustimmungNoetig := true, berichtNoetig := true, optionsangaben := false } ∧
    anforderungen171 ⟨2026, 1, 2⟩ false true = some { zustimmungNoetig := true, berichtNoetig := false, optionsangaben := false } ∧
    berichtRechtzeitig171 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 3, 18⟩ = some .ja ∧
    berichtRechtzeitig171 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 5⟩ ⟨2026, 3, 18⟩ = some .nein ∧
    vorzugsausgabe171 ⟨2026, 1, 2⟩ true true false = some .ausgeschlossen ∧
    vorzugsausgabe171 ⟨2026, 1, 2⟩ true true true = some .nichtGeregelt ∧
    vorzugsausgabe171 ⟨2026, 1, 2⟩ false true false = some .nichtGeregelt ∧
    vorzugsausgabe171 ⟨2026, 1, 2⟩ true false false = some .nichtGeregelt := by decide

/-- Sacheinlagen: Ermächtigung, Festsetzung, Ablehnung und Unwirksamkeit. -/
theorem sacheinlagen172 :
    sacheinlageAusgabe172 ⟨2026, 1, 2⟩ false = some .ausgeschlossen ∧ sacheinlageAusgabe172 ⟨2026, 1, 2⟩ true = some .nichtGeregelt ∧
    festsetzungSacheinlage172 ⟨2026, 1, 2⟩ false = some { vorstandSetztFest := true, zustimmungNoetig := true, inZeichnungsschein := true } ∧
    festsetzungSacheinlage172 ⟨2026, 1, 2⟩ true = some { vorstandSetztFest := false, zustimmungNoetig := false, inZeichnungsschein := false } ∧
    eintragungAblehnen172 ⟨2026, 1, 2⟩ .ja .nein = some { ablehnen := .ja, vorherGelegenheit := true } ∧
    eintragungAblehnen172 ⟨2026, 1, 2⟩ .nein .ja = some { ablehnen := .ja, vorherGelegenheit := true } ∧
    eintragungAblehnen172 ⟨2026, 1, 2⟩ .nein .nein = some { ablehnen := .nein, vorherGelegenheit := false } ∧
    eintragungAblehnen172 ⟨2026, 1, 2⟩ .offen .nein = some { ablehnen := .offen, vorherGelegenheit := true } ∧
    (sacheinlageUnwirksam172 ⟨2026, 1, 2⟩ true false false true).map (·.unwirksam) = some false ∧
    (sacheinlageUnwirksam172 ⟨2026, 1, 2⟩ false true true true).map (·.unwirksam) = some false ∧
    (sacheinlageUnwirksam172 ⟨2026, 1, 2⟩ false false true true).map (·.unwirksam) = some true ∧
    sacheinlageUnwirksam172 ⟨2026, 1, 2⟩ true true true true
      = some { unwirksam := false, erhoehungGueltig := .nichtGeregelt, bareinlagepflicht := .nichtGeregelt, heilungDurchSatzung := .nichtGeregelt } ∧
    sacheinlageUnwirksam172 ⟨2026, 1, 2⟩ false false false false
      = some { unwirksam := true, erhoehungGueltig := .nichtGeregelt, bareinlagepflicht := .nichtGeregelt, heilungDurchSatzung := .nichtGeregelt } ∧
    satzungMussFestsetzen173 ⟨2026, 1, 2⟩ true = some .besteht ∧ satzungMussFestsetzen173 ⟨2026, 1, 2⟩ false = some .nichtGeregelt := by
  decide

/-- Die Satzung kann die Kapitalmehrheit beim genehmigten Kapital nur erhöhen, für den Beschluss wie für jede Gattung. -/
theorem satzung_nur_groessere_mehrheit169 :
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ (some (1, 2)) 60 100 [] .ja .ja = some .nein ∧
    beschlussErmaechtigung169 ⟨2026, 1, 2⟩ (some (1, 2)) 3 4 [some (60, 100), some (60, 100)] .ja .ja = some .nein := by decide

end AustrianLawLean.AktG.GenehmigtesKapital169
