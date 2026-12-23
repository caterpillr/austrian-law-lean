import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung

/-!
# Verfahrensrechte der betroffenen Person im Erwachsenenschutzverfahren (§ 116a AußStrG)

Was die betroffene Person selbst tun kann, was ihr zuzustellen ist, wann eine Zustellung trotz fehlenden Verständnisses wirkt und was ihr Rechtsmittel enthalten muss. **Ab wann:** seit 1. Juli 2018
(2. Erwachsenenschutz-Gesetz, § 207m Abs 1); für frühere Tage geben die Funktionen ‚none‘. Die Sonderregel geht § 2 Abs 3 (Handeln nach der ZPO, `AussStrG.Parteien`) vor. Für Verfahren über das Vermögen
(§ 139 Abs 1 Satz 2) wendet `AussStrG.PflegschaftsVerfahrensschutz` die Absätze 1, 3 und 4 sinngemäß an.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 116a (`NOR40192624`).

Zitate:
* **§ 116a AußStrG:**
  * § 116a Abs 1 Satz 1: „Die betroffene Person kann in Erwachsenenschutzverfahren unabhängig von ihrer Verfahrensfähigkeit Verfahrenshandlungen vornehmen.“
  * § 116a Abs 1 Satz 2: „Stimmen ihre Anträge nicht mit jenen ihres Vertreters überein, so sind bei der Entscheidung alle Anträge inhaltlich zu berücksichtigen.“
  * § 116a Abs 2 Satz 1: „Der betroffenen Person sind sämtliche Beschlüsse zuzustellen.“
  * § 116a Abs 2 Satz 2: „Die Zustellung des Beschlusses über die Bestellung eines Erwachsenenvertreters hat zu eigenen Handen zu erfolgen; der Rechtsbeistand im Verfahren hat ihr dessen Inhalt in geeigneter Weise zu erläutern.“
  * § 116a Abs 3: „Kann die betroffene Person den Zustellvorgang oder den Inhalt der Entscheidung auch nicht annähernd begreifen, so ist die Zustellung wirksam, wenn die Ausfertigung des Beschlusses auf eine Weise in den körperlichen Nahebereich der betroffenen Person gelangt, dass sie sich bei Erhalt ohne ihre psychische Krankheit oder eine vergleichbare Beeinträchtigung ihrer Entscheidungsfähigkeit Kenntnis vom Inhalt des Beschlusses verschaffen könnte.“
  * § 116a Abs 4: „Will die betroffene Person Beschlüsse anfechten, so genügt es, dass aus dem Schriftstück deutlich hervorgeht, dass sie mit der Entscheidung nicht einverstanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text: § 116a: 4 Treffer, alle geholt. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Treffer zu § 116a, keine Aufhebung.
* § 116a, OGH **RS0126515** (`ECLI:AT:OGH0002:2010:RS0126515`, 3Ob213/10k; 3Ob55/13d; 2026-06-24): »Erheben der Betroffene persönlich und der Verfahrenssachwalter im Namen des Betroffenen jeweils gesondert Rekurs, sind beide Rekurse einer inhaltlichen Behandlung zu unterziehen. Der Grundsatz der Einmaligkeit des Rechtsmittels gilt hier nicht.« Einordnung: im Modell berücksichtigt in `beideRekurseZuPruefen`: die Einmaligkeit des Rechtsmittels gilt nicht.
* § 116a, OGH **RS0134631** (`ECLI:AT:OGH0002:2023:RS0134631`, 8Ob106/23f; 8Ob54/26p; 2026-06-24): »Seit dem 2.ErwSchG gilt die vertretene Person im Erwachsenenschutzrecht stets als verfahrensfähig und soll Adressat der gerichtlichen Zustellungen sein.« Einordnung: im Modell berücksichtigt in `verfahrenshandlung116a` und `zustellungenAnBetroffene`.
* § 116a, OGH **RS0143746** (`ECLI:AT:OGH0002:2026:RS0143746`, 2Ob60/26a; 2026-04-28): »Ein von der betroffenen Person im Erwachsenenschutzverfahren selbst eingebrachtes Rechtsmittel an den Obersten Gerichtshof bedarf in Fortschreibung von RS0120077 jedenfalls dann, wenn es sich um das einzige an den Obersten Gerichtshof gerichtete Rechtsmittel handelt, der anwaltlichen oder notariellen Fertigung.« Einordnung: im Modell berücksichtigt in `fertigungOghNoetig`: bei dem einzigen Rechtsmittel an den OGH anwaltliche oder notarielle Fertigung.
* § 116a, OGH **RS0132628** (`ECLI:AT:OGH0002:2019:RS0132628`, 3Ob87/19v; 1Ob45/21f; 2026-04-28): »Ungeachtet eines im Namen der betroffenen Person vom Vertreter, Verfahrenshelfer oder Rechtsbeistand erhobenen Rechtsmittels kann die betroffene Person ein selbstständiges Rechtsmittel erheben.« Einordnung: im Modell berücksichtigt in `eigenesRechtsmittelNebenVertreter`.

## Spannungen

**Wortlautfragen.**
* § 116a Abs 2 Satz 2 verlangt die Zustellung zu eigenen Handen für den Beschluss über die Bestellung eines Erwachsenenvertreters. Ob das auch den einstweiligen Erwachsenenvertreter meint (§ 120 Abs 3 Satz 2
  verweist auf die Regeln der gerichtlichen Erwachsenenvertretung), sagt die Bestimmung nicht: offen.
* Die Eigenhändigkeit ordnet das Gesetz nur für den Bestellungsbeschluss an; für die anderen Beschlüsse regelt es die Art der Zustellung nicht.

## Befunde

* **Die Verfahrensfähigkeit ist für Verfahrenshandlungen der betroffenen Person unerheblich (`ausstr_handlung_unabhaengig_von_faehigkeit`).**
* **Für das Rechtsmittel genügt es, dass das Nichteinverständnis deutlich wird (`ausstr_mindestinhalt116a`).**
* **Stellen die betroffene Person und ihr Vertreter verschiedene Anträge, sind alle inhaltlich zu berücksichtigen (`ausstr_antraege116a`).**

## Annahmen

* ‚deutlich hervorgeht‘, ‚nicht annähernd begreifen‘ und die Möglichkeit, ohne die Krankheit Kenntnis zu nehmen, sind Wertungen.

## Nicht modelliert

* Die Erläuterung des Inhalts durch den Rechtsbeistand ‚in geeigneter Weise‘ (§ 116a Abs 2 Satz 2, zweiter Halbsatz): Die Pflicht steht in `erlaeuterungDurchRechtsbeistand`, ihre Art ist nicht geregelt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 116a AußStrG, OGH RS0126515, RS0143746, RS0132628 (Verfahrenshandlungen, Zustellung und Rechtsmittel der betroffenen Person) | `ausstr_handlung_unabhaengig_von_faehigkeit`, `ausstr_zustellung_nahebereich`, `ausstr_mindestinhalt116a`

namespace AustrianLawLean.AussStrG.ErwachsenenschutzVerfahrensrechte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurAb fassungAb116a)

/-- **§ 116a Abs 1 Satz 1:** Kann die betroffene Person im Erwachsenenschutzverfahren selbst Verfahrenshandlungen vornehmen? Ja, auch ohne Verfahrensfähigkeit. Außerhalb dieser Verfahren sagt die Bestimmung nichts
    (dann §§ 2 Abs 3, `AussStrG.Parteien`).
    * @key 20003047/p116a/abs1/satz1 -/
def verfahrenshandlung116a (tag : Datum) (erwachsenenschutzverfahren _verfahrensfaehig : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if erwachsenenschutzverfahren then .besteht else .nichtGeregelt)

/-- **§ 116a Abs 1 Satz 2:** Sind alle Anträge inhaltlich zu berücksichtigen? Ja, wenn die Anträge der Person und des Vertreters nicht übereinstimmen; stimmen sie überein, ordnet der Satz nichts an.
    * @key 20003047/p116a/abs1/satz2 -/
def alleAntraegeZuBeruecksichtigen (tag : Datum) (antraegeStimmenUeberein : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if antraegeStimmenUeberein then .nichtGeregelt else .besteht)

/-- **RS0126515:** Sind beide Rekurse (der betroffenen Person und des Vertreters in ihrem Namen) inhaltlich zu behandeln? Ja, wenn beide erhoben sind. -/
def beideRekurseZuPruefen (tag : Datum) (eigenerRekurs rekursDesVertreters : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if eigenerRekurs && rekursDesVertreters then .besteht else .nichtGeregelt)

/-- **RS0132628:** Kann die betroffene Person ein eigenes Rechtsmittel erheben, obwohl der Vertreter, Verfahrenshelfer oder Rechtsbeistand schon eines für sie erhoben hat? Ja. -/
def eigenesRechtsmittelNebenVertreter (tag : Datum) (rechtsmittelDesVertretersErhoben : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if rechtsmittelDesVertretersErhoben then .besteht else .nichtGeregelt)

/-- **RS0143746:** Braucht das selbst eingebrachte Rechtsmittel an den OGH die anwaltliche oder notarielle Fertigung? Jedenfalls dann, wenn es das einzige an den OGH gerichtete ist; sonst entscheidet der Rechtssatz nicht. -/
def fertigungOghNoetig (tag : Datum) (einzigesRechtsmittelAnOgh : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if einzigesRechtsmittelAnOgh then .besteht else .nichtGeregelt)

/-- **§ 116a Abs 2 Satz 1:** Sind der betroffenen Person alle Beschlüsse zuzustellen? Ja, ohne Ausnahme nach der Art des Beschlusses.
    * @key 20003047/p116a/abs2/satz1 -/
def zustellungenAnBetroffene (tag : Datum) : Option Ausgang := nurAb fassungAb116a tag .besteht

/-- Die Art des Beschlusses für die Zustellung nach § 116a Abs 2. -/
inductive Beschlussart116a where
  /-- Bestellung eines gerichtlichen Erwachsenenvertreters. -/
  | bestellung
  /-- Bestellung eines einstweiligen Erwachsenenvertreters. -/
  | einstweiligeBestellung
  | andererBeschluss
  deriving DecidableEq, Repr

/-- **§ 116a Abs 2 Satz 2:** Hat die Zustellung zu eigenen Handen zu erfolgen? Beim Bestellungsbeschluss ja. Für den einstweiligen Vertreter offen, für andere Beschlüsse regelt die Bestimmung es nicht.
    * @key 20003047/p116a/abs2/satz2 -/
def eigenhaendigZuzustellen (tag : Datum) : Beschlussart116a → Option Ausgang
  | .bestellung => nurAb fassungAb116a tag .besteht
  | .einstweiligeBestellung => nurAb fassungAb116a tag .offen
  | .andererBeschluss => nurAb fassungAb116a tag .nichtGeregelt

/-- **§ 116a Abs 2 Satz 2, zweiter Halbsatz:** Muss der Rechtsbeistand im Verfahren den Inhalt des Bestellungsbeschlusses erläutern? Ja beim Bestellungsbeschluss, sonst sagt die Bestimmung nichts. -/
def erlaeuterungDurchRechtsbeistand (tag : Datum) (art : Beschlussart116a) : Option Ausgang :=
  nurAb fassungAb116a tag (if art = .bestellung then .besteht else .nichtGeregelt)

/-- **§ 116a Abs 3:** Ist die Zustellung an eine Person wirksam, die den Zustellvorgang oder den Inhalt auch nicht annähernd begreifen kann? Ja, wenn die Ausfertigung so in ihren körperlichen Nahebereich gelangt,
    dass sie ohne ihre Beeinträchtigung Kenntnis nehmen könnte. Sonst (auch wenn die Person begreifen kann) regelt der Absatz nichts.
    * @key 20003047/p116a/abs3 -/
def zustellungWirksam116a (tag : Datum) (auchNichtAnnaeherndBegreifen : Wertung) (ausfertigungImNahebereich : Bool) (kenntnisOhneBeeintraechtigungMoeglich : Wertung) : Option Ausgang :=
  nurAb fassungAb116a tag
    (match auchNichtAnnaeherndBegreifen with
     | .nein => .nichtGeregelt
     | w =>
       if !ausfertigungImNahebereich then .nichtGeregelt
       else match Wertung.und w kenntnisOhneBeeintraechtigungMoeglich with
         | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 116a Abs 4:** Genügt das Schriftstück der betroffenen Person als Rechtsmittel? Ja, wenn daraus deutlich hervorgeht, dass sie mit der Entscheidung nicht einverstanden ist. Geht das nicht hervor, sagt Abs 4
    nichts darüber (es gelten die allgemeinen Erfordernisse); für andere Personen ebenso.
    * @key 20003047/p116a/abs4 -/
def mindestinhaltGenuegt (tag : Datum) (vonBetroffenerPerson : Bool) (nichtEinverstandenDeutlich : Wertung) : Option Ausgang :=
  nurAb fassungAb116a tag
    (if !vonBetroffenerPerson then .nichtGeregelt
     else match nichtEinverstandenDeutlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Die Verfahrensfähigkeit ändert die Antwort nicht. -/
theorem ausstr_handlung_unabhaengig_von_faehigkeit (tag : Datum) (e : Bool) : verfahrenshandlung116a tag e true = verfahrenshandlung116a tag e false := rfl

theorem ausstr_handlung116a_beispiele :
    verfahrenshandlung116a ⟨2026, 3, 1⟩ true false = some .besteht ∧ verfahrenshandlung116a ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    verfahrenshandlung116a ⟨2018, 6, 30⟩ true false = none ∧ verfahrenshandlung116a ⟨2018, 7, 1⟩ true false = some .besteht := by decide

theorem ausstr_antraege116a :
    alleAntraegeZuBeruecksichtigen ⟨2026, 3, 1⟩ false = some .besteht ∧ alleAntraegeZuBeruecksichtigen ⟨2026, 3, 1⟩ true = some .nichtGeregelt ∧
    beideRekurseZuPruefen ⟨2026, 3, 1⟩ true true = some .besteht ∧ beideRekurseZuPruefen ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    beideRekurseZuPruefen ⟨2026, 3, 1⟩ false true = some .nichtGeregelt ∧
    eigenesRechtsmittelNebenVertreter ⟨2026, 3, 1⟩ true = some .besteht ∧ eigenesRechtsmittelNebenVertreter ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    fertigungOghNoetig ⟨2026, 3, 1⟩ true = some .besteht ∧ fertigungOghNoetig ⟨2026, 3, 1⟩ false = some .nichtGeregelt := by decide

theorem ausstr_zustellungen116a :
    zustellungenAnBetroffene ⟨2026, 3, 1⟩ = some .besteht ∧ zustellungenAnBetroffene ⟨2018, 6, 30⟩ = none ∧
    eigenhaendigZuzustellen ⟨2026, 3, 1⟩ .bestellung = some .besteht ∧ eigenhaendigZuzustellen ⟨2026, 3, 1⟩ .einstweiligeBestellung = some .offen ∧
    eigenhaendigZuzustellen ⟨2026, 3, 1⟩ .andererBeschluss = some .nichtGeregelt ∧
    erlaeuterungDurchRechtsbeistand ⟨2026, 3, 1⟩ .bestellung = some .besteht ∧
    erlaeuterungDurchRechtsbeistand ⟨2026, 3, 1⟩ .andererBeschluss = some .nichtGeregelt := by decide

theorem ausstr_zustellung_nahebereich :
    zustellungWirksam116a ⟨2026, 3, 1⟩ .ja true .ja = some .besteht ∧ zustellungWirksam116a ⟨2026, 3, 1⟩ .ja false .ja = some .nichtGeregelt ∧
    zustellungWirksam116a ⟨2026, 3, 1⟩ .nein true .ja = some .nichtGeregelt ∧ zustellungWirksam116a ⟨2026, 3, 1⟩ .ja true .nein = some .nichtGeregelt ∧
    zustellungWirksam116a ⟨2026, 3, 1⟩ .offen true .ja = some .offen ∧ zustellungWirksam116a ⟨2026, 3, 1⟩ .ja true .offen = some .offen ∧
    zustellungWirksam116a ⟨2026, 3, 1⟩ .offen true .nein = some .nichtGeregelt := by decide

theorem ausstr_mindestinhalt116a :
    mindestinhaltGenuegt ⟨2026, 3, 1⟩ true .ja = some .besteht ∧ mindestinhaltGenuegt ⟨2026, 3, 1⟩ true .nein = some .nichtGeregelt ∧
    mindestinhaltGenuegt ⟨2026, 3, 1⟩ true .offen = some .offen ∧ mindestinhaltGenuegt ⟨2026, 3, 1⟩ false .ja = some .nichtGeregelt := by decide

/-- Am Tag vor dem Beginn (30. Juni 2018) gibt keine Funktion ein Ergebnis. -/
theorem ausstr_beginn116a :
    let d : Datum := ⟨2018, 6, 30⟩
    alleAntraegeZuBeruecksichtigen d false = none ∧ beideRekurseZuPruefen d true true = none ∧ eigenesRechtsmittelNebenVertreter d true = none ∧
    fertigungOghNoetig d true = none ∧ eigenhaendigZuzustellen d .bestellung = none ∧ eigenhaendigZuzustellen d .einstweiligeBestellung = none ∧
    eigenhaendigZuzustellen d .andererBeschluss = none ∧ erlaeuterungDurchRechtsbeistand d .bestellung = none ∧ zustellungWirksam116a d .ja true .ja = none ∧
    mindestinhaltGenuegt d true .ja = none := by decide

/-- Am ersten Geltungstag gibt jede Funktion ein Ergebnis (1. Juli bzw. 1. August 2018, 14. Juli 2023 oder, wo unverändert, 1. Jänner 2005). -/
theorem ausstr_erstertag116a :
    (alleAntraegeZuBeruecksichtigen ⟨2018, 7, 1⟩ false).isSome = true ∧ (beideRekurseZuPruefen ⟨2018, 7, 1⟩ true true).isSome = true ∧ (eigenesRechtsmittelNebenVertreter ⟨2018, 7, 1⟩ true).isSome = true ∧
    (fertigungOghNoetig ⟨2018, 7, 1⟩ true).isSome = true ∧ (eigenhaendigZuzustellen ⟨2018, 7, 1⟩ .bestellung).isSome = true ∧ (eigenhaendigZuzustellen ⟨2018, 7, 1⟩ .einstweiligeBestellung).isSome = true ∧
    (eigenhaendigZuzustellen ⟨2018, 7, 1⟩ .andererBeschluss).isSome = true ∧ (erlaeuterungDurchRechtsbeistand ⟨2018, 7, 1⟩ .bestellung).isSome = true ∧ (zustellungWirksam116a ⟨2018, 7, 1⟩ .ja true .ja).isSome = true ∧
    (mindestinhaltGenuegt ⟨2018, 7, 1⟩ true .ja).isSome = true := by decide

end AustrianLawLean.AussStrG.ErwachsenenschutzVerfahrensrechte
