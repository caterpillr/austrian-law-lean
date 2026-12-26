import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.Wahlverfahren51

/-!
# Jugendvertrauensräteversammlung, Zentraljugendvertrauensrat, Konzernjugendvertretung (§§ 131a bis 131f ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 131a (`NOR12097107`), § 131b (`NOR12097108`), § 131c (`NOR12097109`), § 131d (`NOR12097110`), § 131e (`NOR12097111`), § 131f (`NOR12097112`).

Zitate:
* **§ 131a ArbVG:**
  * § 131a Abs 1 Satz 1: „Die Gesamtheit der Mitglieder der im Unternehmen bestellten Jugendvertrauensräte bildet die Jugendvertrauensräteversammlung.“
  * § 131a Abs 1 Satz 2: „Sie ist mindestens einmal in jedem Kalenderjahr vom Zentraljugendvertrauensrat einzuberufen.“
  * § 131a Abs 1 Satz 3: „Den Vorsitz führt der Vorsitzende des Zentraljugendvertrauensrates, bei dessen Verhinderung sein Stellvertreter.“
  * § 131a Abs 2 Satz 1: „Besteht kein Zentraljugendvertrauensrat oder ist er vorübergehend funktionsunfähig, so sind zur Einberufung berechtigt:“
  * § 131a Abs 2 Z 1: „Das an Lebensjahren älteste Jugendvertrauensratsmitglied;“
  * § 131a Abs 2 Z 2: „der Zentralbetriebsrat.“
  * § 131a Abs 3 Satz 1: „Auf die Geschäftsführung ist § 78 Abs. 2 bis 5 sinngemäß anzuwenden.“
  * § 131a Abs 3 Satz 2: „Jeder im Unternehmen bestehende Betriebsrat ist berechtigt, durch mindestens einen Vertreter mit beratender Stimme an der Jugendvertrauensräteversammlung teilzunehmen.“
  * § 131a Abs 4: „Der Jugendvertrauensräteversammlung obliegt die Behandlung von Berichten des Zentraljugendvertrauensrates und die Beschlußfassung über seine Enthebung.“
* **§ 131b ArbVG:**
  * § 131b Abs 1: „Der Zentraljugendvertrauensrat besteht in Unternehmen bis zu 250 jugendlichen Arbeitnehmern aus vier Mitgliedern, in Unternehmen mit 251 bis 500 jugendlichen Arbeitnehmern aus fünf Mitgliedern und in Unternehmen mit mehr als 500 jugendlichen Arbeitnehmern aus sechs Mitgliedern.“
  * § 131b Abs 2 Satz 1: „Die Mitglieder des Zentraljugendvertrauensrates werden von der Gesamtheit der Mitglieder der im Unternehmen errichteten Jugendvertrauensräte aus ihrer Mitte nach den Grundsätzen des Verhältniswahlrechtes (§ 51 Abs. 2) geheim gewählt.“
  * § 131b Abs 2 Satz 2: „Im übrigen findet § 81 sinngemäß Anwendung mit der Maßgabe, daß der Wahlvorstand aus mindestens zwei Jugendvertrauensratsmitgliedern und einem Zentralbetriebsratsmitglied besteht.“
  * § 131b Abs 3 Satz 1: „Übersteigt im Unternehmen die Zahl der Betriebe, in denen Jugendvertrauensräte errichtet sind, die Höchstzahl der Mitglieder im Zentraljugendvertrauensrat, so kann dieser für jeden nicht durch ein Mitglied im Zentraljugendvertrauensrat vertretenen Betrieb die Berufung eines weiteren Mitgliedes beschließen.“
  * § 131b Abs 3 Satz 2: „Die Zahl dieser weiteren Mitglieder darf vier nicht überschreiten; sie sind von den Jugendvertrauensräten dieser im Zentraljugendvertrauensrat nicht vertretenen Betriebe zu nominieren.“
  * § 131b Abs 4: „Im Zentraljugendvertrauensrat sollen jugendliche Arbeitnehmerinnen und Arbeitnehmer entsprechend ihrem zahlenmäßigen Verhältnis vertreten sein.“
* **§ 131c ArbVG:**
  * § 131c Satz 1: „Die Tätigkeitsdauer des Zentraljugendvertrauensrates beträgt zwei Jahre.“
  * § 131c Satz 2: „Im übrigen findet § 82 sinngemäß Anwendung.“
* **§ 131d ArbVG:**
  * § 131d Abs 1 Satz 1: „Der Zentraljugendvertrauensrat ist berufen, die wirtschaftlichen, sozialen, gesundheitlichen und kulturellen Interessen der jugendlichen Arbeitnehmer wahrzunehmen.“
  * § 131d Abs 1 Satz 2: „Besteht im Unternehmen ein Zentralbetriebsrat, so hat der Zentraljugendvertrauensrat, sofern nicht anders bestimmt, seine Aufgaben im Einvernehmen mit dem Zentralbetriebsrat wahrzunehmen.“
  * § 131d Abs 1 Satz 3: „§ 39 ist sinngemäß anzuwenden.“
  * § 131d Abs 2: „In Erfüllung der Aufgaben nach Abs. 1 hat der Zentraljugendvertrauensrat den Zentralbetriebsrat zu beraten und zu unterstützen, der seinerseits verpflichtet ist, dem Zentraljugendvertrauensrat bei der Wahrnehmung der besonderen Belange der jugendlichen Arbeitnehmer beizustehen.“
  * § 131d Abs 3 Satz 1: „In Wahrnehmung der Interessen der jugendlichen Arbeitnehmer ist der Zentraljugendvertrauensrat berufen,“
  * § 131d Abs 3 Z 1: „bei allen Angelegenheiten, die die gemeinsamen Interessen der jugendlichen Arbeitnehmer des Unternehmens betreffen, beim Zentralbetriebsrat und, sofern ein solcher nicht besteht, bei der Unternehmensführung entsprechende Maßnahmen zu beantragen und auf die Beseitigung von Mängeln hinzuwirken;“
  * § 131d Abs 3 Z 2: „Vorschläge in Fragen der Berufsausbildung und der beruflichen Weiterbildung jugendlicher Arbeitnehmer zu erstatten, soweit solche Maßnahmen mehr als einen Betrieb betreffen;“
  * § 131d Abs 3 Z 3: „an den Sitzungen des Zentralbetriebsrates mit beratender Stimme teilzunehmen.“
  * § 131d Abs 4: „Der Zentralbetriebsrat und die Unternehmensführung sind verpflichtet, dem Zentraljugendvertrauensrat die zur Erfüllung seiner Aufgaben erforderlichen Auskünfte zu erteilen.“
* **§ 131e ArbVG:**
  * § 131e Abs 1: „Vertreter des Zentraljugendvertrauensrates gegenüber der Unternehmensführung und nach außen ist der Vorsitzende, bei dessen Verhinderung dessen Stellvertreter, es sei denn, der Zentraljugendvertrauensrat beschließt im Einzelfall etwas anderes.“
  * § 131e Abs 2 Satz 1: „Zu den Sitzungen des Zentraljugendvertrauensrates ist der Zentralbetriebsrat einzuladen.“
  * § 131e Abs 2 Satz 2: „Der Zentralbetriebsrat ist berechtigt, an den Sitzungen des Zentraljugendvertrauensrates durch einen Vertreter mit beratender Stimme teilzunehmen.“
  * § 131e Abs 2 Satz 3: „Zu den Sitzungen des Zentralbetriebsrates ist der Zentraljugendvertrauensrat einzuladen.“
  * § 131e Abs 2 Satz 4: „Der Zentraljugendvertrauensrat ist berechtigt, an den Sitzungen des Zentralbetriebsrates durch einen Vertreten mit beratender Stimme teilzunehmen.“
  * § 131e Abs 3 Satz 1: „Die Beschlüsse des Zentraljugendvertrauensrates sind dem Zentralbetriebsrat zur Kenntnis zu bringen.“
  * § 131e Abs 3 Satz 2: „Der Zentralbetriebsrat hat über Beschlüsse des Zentraljugendvertrauensrates und über Angelegenheiten der jugendlichen Arbeitnehmer in Anwesenheit des Zentraljugendvertrauensrates oder von diesem entsendeter Mitglieder zu beraten.“
  * § 131e Abs 4: „Im übrigen finden die §§ 83 und 84 sinngemäß Anwendung.“
* **§ 131f ArbVG:**
  * § 131f Abs 1: „Sind in einem Konzern im Sinne des § 15 des Aktiengesetzes 1965 oder des § 115 des Gesetzes über Gesellschaften mit beschränkter Haftung in mehr als einem Unternehmen Jugendvertrauensräte errichtet, so kann eine Konzernjugendvertretung zur Wahrnehmung der gemeinsamen wirtschaftlichen, sozialen, gesundheitlichen und kulturellen Interessen der in der Konzernjugendvertretung vertretenen jugendlichen Arbeitnehmer gebildet werden, für die §§ 88a und 88b sinngemäß gelten.“
  * § 131f Abs 2 Satz 1: „Besteht im Konzern eine Konzernvertretung, so hat die Konzernjugendvertretung ihre Aufgaben im Einvernehmen mit dieser wahrzunehmen.“
  * § 131f Abs 2 Satz 2: „§ 131d Abs. 2, 3 und 4 gilt sinngemäß.“

Der Jugendvertrauensrat selbst (§§ 123 bis 131) gehört zu einem anderen Paket; die Konzernvertretung (§§ 88a, 88b) ebenso.

## Rechtsprechung

Unter „ArbVG §131a“ bis „ArbVG §131f“ verzeichnet das RIS (Justiz, Abfrage vom 26. Dezember 2026) keinen Rechtssatz. Im Volltext: „Zentraljugendvertrauensrat“
1 Treffer (OGH 9 ObA 41/08g, `ECLI:AT:OGH0002:2009:009OBA00041.08G.0629.000`: Die Entscheidung betrifft die Zentralbehindertenvertrauensperson und
erwähnt den § 131b nur zum Vergleich), „Konzernjugendvertretung“ 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Höchstzahl in § 131b Abs 3:** ‚Höchstzahl der Mitglieder‘ kann die Zahl meinen, die Abs 1 für dieses Unternehmen ergibt (vier, fünf oder sechs), oder die
  höchste überhaupt mögliche Zahl (sechs). Das Modell rechnet beide und ist nur bei Übereinstimmung sicher.
* **Wahlvorstand (§ 131b Abs 2):** ‚mindestens‘ steht vor den Jugendvertrauensratsmitgliedern; ob auch mehr als ein Zentralbetriebsratsmitglied zulässig
  ist, sagt der Wortlaut nicht (offen). Gibt es keinen Zentralbetriebsrat, regelt der Satz den Wahlvorstand nicht (offen, außer es fehlen schon die zwei
  Jugendvertrauensratsmitglieder).

## Befunde

* **Befund:** Die Zahl der Mitglieder springt bei 251 und bei 501 jugendlichen Arbeitnehmern (`arbvg_zjvr_stufen`).
* **Befund:** Bei sieben Betrieben mit Jugendvertrauensräten und 100 Jugendlichen ist nach beiden Lesarten ein weiteres Mitglied möglich, bei fünf Betrieben
  und 100 Jugendlichen nur nach der Lesart ‚Zahl nach Abs 1‘ (`arbvg_zjvr_weitere_lesarten`).

## Annahmen

* „Jugendliche Arbeitnehmer“ ist die vom Aufrufer gezählte Zahl; wer jugendlich ist, regelt § 123 (anderes Paket).
* Die Tätigkeitsdauer von zwei Jahren endet mit dem Ablauf des gleich bezeichneten Tages zwei Jahre nach dem Beginn; bloßer Zeitablauf wird nicht verschoben.
  Der Tag des Beginns kommt aus § 82, der sinngemäß gilt und zu einem anderen Paket gehört.
* Die Verteilung nach d'Hondt mit Los ist die der Betriebsratswahl (`ArbVG.Wahlverfahren51.arbvgVerteilung`, § 51 Abs 2): Haben mehrere Wahlvorschläge den
  gleichen Anspruch auf eine Mitgliedsstelle, entscheidet das Los; die Zahl der Wahlwerber je Liste ist Eingabe.

## Nicht modelliert

* Die Verweise auf die §§ 39, 78 Abs 2 bis 5, 82 bis 84, 88a und 88b werden nur genannt, die verwiesenen Regeln gehören zu anderen Paketen.
* Die verhältnismäßige Vertretung von Jugendlichen (§ 131b Abs 4): Sollvorschrift ohne Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 131a bis 131f ArbVG (Zahl der Mitglieder, weitere Mitglieder, Einvernehmen, Konzern) | `arbvg_zjvr_stufen`, `arbvg_zjvr_weitere_lesarten`, `arbvg_zjvr_einvernehmen`, `arbvg_konzernjugend_faelle`

namespace AustrianLawLean.ArbVG.JugendOrgane131a

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wer die Jugendvertrauensräteversammlung einberufen darf (§ 131a Abs 1 und 2). -/
inductive Einberufer where
  | zentraljugendvertrauensrat
  | aeltestesJugendvertrauensratsmitglied
  | zentralbetriebsrat
  deriving DecidableEq, Repr

/-- **Einberufungsberechtigte (§ 131a Abs 1 Satz 2, Abs 2):** der Zentraljugendvertrauensrat; fehlt er oder ist er vorübergehend funktionsunfähig, das an
    Lebensjahren älteste Jugendvertrauensratsmitglied und der Zentralbetriebsrat (diesen nur, wenn es ihn gibt).
    @key 10008329/p131a/abs1/satz2
    @key 10008329/p131a/abs2/satz1
    @key 10008329/p131a/abs2/z1
    @key 10008329/p131a/abs2/z2 -/
def arbvgEinberufer (zjvrBesteht zjvrFunktionsfaehig zbrBesteht : Bool) : List Einberufer :=
  if zjvrBesteht && zjvrFunktionsfaehig then [.zentraljugendvertrauensrat]
  else if zbrBesteht then [.aeltestesJugendvertrauensratsmitglied, .zentralbetriebsrat]
  else [.aeltestesJugendvertrauensratsmitglied]

/-- **Muss die Versammlung in diesem Kalenderjahr noch einberufen werden (§ 131a Abs 1 Satz 2)?** Mindestens einmal in jedem Kalenderjahr.
    @key 10008329/p131a/abs1/satz2 -/
def arbvgEinberufungOffen (einberufungenImJahr : Nat) : Bool := einberufungenImJahr == 0

/-- Vorsitz in Versammlung oder Vertretung. -/
inductive Vorsitz where
  | vorsitzender
  | stellvertreter
  | anderslautenderBeschluss
  deriving DecidableEq, Repr

/-- **Vorsitz der Versammlung (§ 131a Abs 1 Satz 3):** der Vorsitzende des Zentraljugendvertrauensrates, bei dessen Verhinderung sein Stellvertreter.
    @key 10008329/p131a/abs1/satz3 -/
def arbvgVorsitzVersammlung (vorsitzenderVerhindert : Bool) : Vorsitz :=
  if vorsitzenderVerhindert then .stellvertreter else .vorsitzender

/-- **Stellung in der Versammlung:** Stimmrecht (Mitglieder) oder beratende Stimme (Vertreter eines Betriebsrates). -/
structure VersammlungsStellung where
  stimmrecht : Bool
  beratendeStimme : Bool
  deriving DecidableEq, Repr

/-- Art der Person in der Versammlung. -/
inductive Teilnehmer where
  | jugendvertrauensratsmitglied
  | betriebsratsvertreter
  | sonstige
  deriving DecidableEq, Repr

/-- Stellung in der Versammlung (§ 131a Abs 1 Satz 1, Abs 3 Satz 2). Wer weder Mitglied noch Betriebsratsvertreter ist, hat nach dem Text weder das eine
    noch das andere Recht; ein Teilnahmerecht Dritter sagt er nicht.
    @key 10008329/p131a/abs1/satz1
    @key 10008329/p131a/abs3/satz2 -/
def arbvgVersammlungsStellung : Teilnehmer → Option VersammlungsStellung
  | .jugendvertrauensratsmitglied => some ⟨true, false⟩
  | .betriebsratsvertreter => some ⟨false, true⟩
  | .sonstige => none

/-! ## Verweise und Aufgaben ohne Rechtsfolge im Modell

@nicht-modelliert 10008329/p131a/abs3/satz1: Verweis auf § 78 Abs 2 bis 5 zur Geschäftsführung
@nicht-modelliert 10008329/p131a/abs4: Zuständigkeit der Versammlung für Berichte und Enthebung, ohne Voraussetzungen, keine Fallentscheidung
@nicht-modelliert 10008329/p131b/abs4: Sollvorschrift zur verhältnismäßigen Vertretung
@nicht-modelliert 10008329/p131c/t1/satz2: Verweis auf § 82
@nicht-modelliert 10008329/p131d/abs1/satz1: Beschreibung der Aufgaben
@nicht-modelliert 10008329/p131d/abs1/satz3: Verweis auf § 39
@nicht-modelliert 10008329/p131d/abs2: gegenseitige Beratung und Unterstützung, keine Fallentscheidung
@nicht-modelliert 10008329/p131d/abs4: Auskunftspflicht, soweit erforderlich; keine eigene Entscheidung im Modell
@nicht-modelliert 10008329/p131e/abs3/satz1: Mitteilung der Beschlüsse
@nicht-modelliert 10008329/p131e/abs3/satz2: Unterrichtung durch den Zentralbetriebsrat
@nicht-modelliert 10008329/p131e/abs4: Verweis auf §§ 83 und 84
@nicht-modelliert 10008329/p131f/abs2/satz2: Verweis auf § 131d Abs 2 bis 4 -/

/-- **Zahl der Mitglieder (§ 131b Abs 1):** bis 250 jugendliche Arbeitnehmer vier, 251 bis 500 fünf, mehr als 500 sechs.
    @key 10008329/p131b/abs1 -/
def arbvgZjvrZahl (jugendliche : Nat) : Nat := if jugendliche ≤ 250 then 4 else if jugendliche ≤ 500 then 5 else 6

/-- **Sitze je Liste (§ 131b Abs 2 Satz 1 mit § 51 Abs 2):** d'Hondt mit Los über `ArbVG.Wahlverfahren51.arbvgVerteilung`, mit der Mitgliederzahl nach Abs 1.
    `stimmen` und `kandidaten` haben je Wahlvorschlag einen Eintrag.
    @key 10008329/p131b/abs2/satz1 -/
def arbvgZjvrSitze (stimmen kandidaten : List Nat) (jugendliche : Nat) : Wahlverfahren51.Verteilung :=
  Wahlverfahren51.arbvgVerteilung stimmen kandidaten (arbvgZjvrZahl jugendliche)

/-- **Wahlvorstand (§ 131b Abs 2 Satz 2):** mindestens zwei Jugendvertrauensratsmitglieder und ein Zentralbetriebsratsmitglied; mehr als eines: offen. Gibt es
    keinen Zentralbetriebsrat, regelt der Satz den Fall nicht (offen).
    @key 10008329/p131b/abs2/satz2 -/
def arbvgWahlvorstand (jvr : Nat) (zbrBesteht : Bool) (zbr : Nat) : Wertung :=
  if jvr < 2 then nein else if !zbrBesteht then offen else if zbr == 0 then nein else if zbr == 1 then ja else offen

/-- Lesart der „Höchstzahl der Mitglieder“ in § 131b Abs 3. -/
inductive Hoechstzahl where
  /-- Die Zahl, die Abs 1 für dieses Unternehmen ergibt. -/
  | nachAbs1
  /-- Die höchste überhaupt mögliche Zahl, sechs. -/
  | sechs
  deriving DecidableEq, Repr

/-- Höchstzahl nach der Lesart. -/
def arbvgHoechstzahl (l : Hoechstzahl) (jugendliche : Nat) : Nat :=
  match l with
  | .nachAbs1 => arbvgZjvrZahl jugendliche
  | .sechs => 6

/-- **Höchstzahl weiterer Mitglieder (§ 131b Abs 3):** nur wenn die Zahl der Betriebe mit Jugendvertrauensräten die Höchstzahl übersteigt; dann eines je
    nicht vertretenem Betrieb, höchstens vier (Befugnis, keine Pflicht). Bei verschiedenen Ergebnissen der Lesarten `none`.
    @key 10008329/p131b/abs3/satz1
    @key 10008329/p131b/abs3/satz2 -/
def arbvgWeitereMitglieder (jugendliche betriebeMitJvr nichtVertreten : Nat) : Option Nat :=
  let f := fun l => if arbvgHoechstzahl l jugendliche < betriebeMitJvr then min nichtVertreten 4 else 0
  if f .nachAbs1 = f .sechs then some (f .sechs) else none

/-- **Ende der Tätigkeitsdauer (§ 131c Satz 1):** zwei Jahre nach dem Beginn.
    @key 10008329/p131c/t1/satz1 -/
def arbvgZjvrEnde (beginn : Datum) : Datum := Datum.plusJahre beginn 2

/-- **Einvernehmen mit dem Zentralbetriebsrat (§ 131d Abs 1 Satz 2):** nur wenn ein Zentralbetriebsrat besteht und nichts anderes bestimmt ist.
    @key 10008329/p131d/abs1/satz2 -/
def arbvgEinvernehmenZbr (zbrBesteht andersBestimmt : Bool) : Bool := zbrBesteht && !andersBestimmt

/-- Adressat eines Antrags des Zentraljugendvertrauensrates (§ 131d Abs 3 Z 1). -/
inductive Adressat where
  | zentralbetriebsrat
  | unternehmensfuehrung
  deriving DecidableEq, Repr

/-- **Adressat (§ 131d Abs 3 Z 1):** der Zentralbetriebsrat, sofern es keinen gibt die Unternehmensführung.
    @key 10008329/p131d/abs3/satz1
    @key 10008329/p131d/abs3/z1 -/
def arbvgAdressat (zbrBesteht : Bool) : Adressat := if zbrBesteht then .zentralbetriebsrat else .unternehmensfuehrung

/-- **Vorschläge zur Berufsausbildung (§ 131d Abs 3 Z 2):** soweit die Maßnahmen mehr als einen Betrieb betreffen; sonst sagt Z 2 nichts (`none`).
    @key 10008329/p131d/abs3/z2 -/
def arbvgAusbildungsvorschlag (betroffeneBetriebe : Nat) : Option Bool := if 2 ≤ betroffeneBetriebe then some true else none

/-- Aufgaben und Rechte aus § 131d, § 131e, soweit sie ohne Voraussetzung gelten. -/
inductive Zjvrrecht where
  /-- § 131d Abs 3 Z 3: Teilnahme an den Sitzungen des Zentralbetriebsrates mit beratender Stimme. -/
  | sitzungZbr
  /-- § 131e Abs 2: Der Zentralbetriebsrat ist zu den Sitzungen des Zentraljugendvertrauensrates einzuladen und darf einen Vertreter schicken. -/
  | zbrTeilnahmeAmZjvr
  deriving DecidableEq, Repr

/-- Wer mit beratender Stimme an welcher Sitzung teilnimmt: gibt es keinen Zentralbetriebsrat, gibt es auch keine dieser Teilnahmen.
    @key 10008329/p131d/abs3/z3
    @key 10008329/p131e/abs2 -/
def arbvgSitzungsRechte (zbrBesteht : Bool) : List Zjvrrecht := if zbrBesteht then [.sitzungZbr, .zbrTeilnahmeAmZjvr] else []

/-- **Vertretung nach außen (§ 131e Abs 1):** der Vorsitzende, bei Verhinderung der Stellvertreter, außer der Zentraljugendvertrauensrat beschließt im
    Einzelfall etwas anderes.
    @key 10008329/p131e/abs1 -/
def arbvgVertreterNachAussen (andersBeschlossen verhindert : Bool) : Vorsitz :=
  if andersBeschlossen then .anderslautenderBeschluss else if verhindert then .stellvertreter else .vorsitzender

/-- **Konzernjugendvertretung (§ 131f Abs 1):** möglich (Befugnis, ‚kann‘) in einem Konzern (§ 15 AktG oder § 115 GmbHG, Eingabe), in dem in mehr als einem
    Unternehmen Jugendvertrauensräte errichtet sind; sonst nach dem Text nicht.
    @key 10008329/p131f/abs1 -/
def arbvgKonzernjugendMoeglich (konzern : Wertung) (unternehmenMitJvr : Nat) : Wertung :=
  und konzern (ofBool (2 ≤ unternehmenMitJvr))

/-- Ebene, auf der das Einvernehmen herzustellen ist. -/
inductive Ebene where
  | unternehmen
  | konzern
  deriving DecidableEq, Repr

/-- **Einvernehmen (§ 131d Abs 1 Satz 2, § 131f Abs 2 Satz 1):** im Unternehmen mit einem bestehenden Zentralbetriebsrat, sofern nichts anderes bestimmt ist; im Konzern
    mit einer bestehenden Konzernvertretung (dort nennt der Text keine Ausnahme).
    @key 10008329/p131f/abs2/satz1 -/
def arbvgEinvernehmen (e : Ebene) (organBesteht andersBestimmt : Bool) : Bool :=
  match e with
  | .unternehmen => arbvgEinvernehmenZbr organBesteht andersBestimmt
  | .konzern => organBesteht

/-- **Satz (Stufen, § 131b Abs 1):** 250 vier, 251 fünf, 500 fünf, 501 sechs. -/
theorem arbvg_zjvr_stufen :
    arbvgZjvrZahl 250 = 4 ∧ arbvgZjvrZahl 251 = 5 ∧ arbvgZjvrZahl 500 = 5 ∧ arbvgZjvrZahl 501 = 6 := by decide

/-- **Satz (weitere Mitglieder, beide Lesarten):** 100 Jugendliche: bei sieben Betrieben und drei nicht vertretenen drei weitere; bei fünf Betrieben offen
    zwischen den Lesarten; bei vier Betrieben keine; höchstens vier auch bei neun nicht vertretenen Betrieben; bei 600 Jugendlichen erst ab sieben Betrieben. -/
theorem arbvg_zjvr_weitere_lesarten :
    arbvgWeitereMitglieder 100 7 3 = some 3 ∧ arbvgWeitereMitglieder 100 5 1 = none ∧ arbvgWeitereMitglieder 100 4 0 = some 0 ∧
    arbvgWeitereMitglieder 100 13 9 = some 4 ∧ arbvgWeitereMitglieder 600 6 1 = some 0 ∧ arbvgWeitereMitglieder 600 7 1 = some 1 := by decide

/-- **Satz (Wahl nach d'Hondt):** Drei Listen mit 100, 80 und 30 Stimmen: bei vier Sitzen 2, 2, 0, bei fünf Sitzen 3, 2, 0. Zwei Listen mit je 100 Stimmen und
    fünf Sitzen: je zwei sicher, den fünften entscheidet das Los. Wahlvorstand mit und ohne Zentralbetriebsrat. -/
theorem arbvg_zjvr_wahl :
    arbvgZjvrSitze [100, 80, 30] [9, 9, 9] 200 = .eindeutig [2, 2, 0] ∧ arbvgZjvrSitze [100, 80, 30] [9, 9, 9] 300 = .eindeutig [3, 2, 0] ∧
    arbvgZjvrSitze [100, 100] [9, 9] 300 = .los [2, 2] [0, 1] 1 ∧
    arbvgWahlvorstand 2 true 1 = ja ∧ arbvgWahlvorstand 1 true 1 = nein ∧ arbvgWahlvorstand 2 true 0 = nein ∧ arbvgWahlvorstand 3 true 2 = offen ∧
    arbvgWahlvorstand 2 false 0 = offen ∧ arbvgWahlvorstand 1 false 0 = nein := by decide +kernel

/-- **Satz (Einvernehmen, Adressat, Sitzungen, § 131d, § 131e):** ohne Zentralbetriebsrat kein Einvernehmen, Antrag an die Unternehmensführung und keine
    gegenseitige Sitzungsteilnahme. -/
theorem arbvg_zjvr_einvernehmen :
    arbvgEinvernehmenZbr true false = true ∧ arbvgEinvernehmenZbr false false = false ∧ arbvgEinvernehmenZbr true true = false ∧
    arbvgAdressat true = .zentralbetriebsrat ∧ arbvgAdressat false = .unternehmensfuehrung ∧
    arbvgSitzungsRechte false = [] ∧ arbvgSitzungsRechte true = [.sitzungZbr, .zbrTeilnahmeAmZjvr] ∧
    arbvgAusbildungsvorschlag 2 = some true ∧ arbvgAusbildungsvorschlag 1 = none := by decide

/-- **Satz (Versammlung, § 131a):** wer einberuft, wer den Vorsitz führt, wer welches Stimmrecht hat, wer nach außen vertritt, wann die Dauer endet. -/
theorem arbvg_jvv_faelle :
    arbvgEinberufer true true true = [.zentraljugendvertrauensrat] ∧
    arbvgEinberufer false false true = [.aeltestesJugendvertrauensratsmitglied, .zentralbetriebsrat] ∧
    arbvgEinberufer true false false = [.aeltestesJugendvertrauensratsmitglied] ∧
    arbvgEinberufungOffen 0 = true ∧ arbvgEinberufungOffen 1 = false ∧
    arbvgVorsitzVersammlung true = .stellvertreter ∧ arbvgVorsitzVersammlung false = .vorsitzender ∧
    arbvgVersammlungsStellung .betriebsratsvertreter = some ⟨false, true⟩ ∧ arbvgVersammlungsStellung .sonstige = none ∧
    arbvgVersammlungsStellung .jugendvertrauensratsmitglied = some ⟨true, false⟩ ∧
    arbvgVertreterNachAussen false false = .vorsitzender ∧ arbvgVertreterNachAussen false true = .stellvertreter ∧
    arbvgVertreterNachAussen true true = .anderslautenderBeschluss ∧
    arbvgZjvrEnde ⟨2026, 3, 2⟩ = ⟨2028, 3, 2⟩ := by decide +kernel

/-- **Satz (Konzern, § 131f):** ein Unternehmen mit Jugendvertrauensrat: nein; zwei im Konzern: möglich; ob ein Konzern vorliegt, offen: offen. -/
theorem arbvg_konzernjugend_faelle :
    arbvgKonzernjugendMoeglich ja 1 = nein ∧ arbvgKonzernjugendMoeglich ja 2 = ja ∧ arbvgKonzernjugendMoeglich offen 2 = offen ∧
    arbvgKonzernjugendMoeglich nein 5 = nein ∧ arbvgEinvernehmen .konzern true true = true ∧ arbvgEinvernehmen .konzern false false = false ∧
    arbvgEinvernehmen .unternehmen true true = false ∧ arbvgEinvernehmen .unternehmen true false = true := by decide

end AustrianLawLean.ArbVG.JugendOrgane131a
