import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Aktiengesellschaft: Eigene Aktien, Strohmänner und Rechtsgemeinschaft an Aktien (§§ 51 und 63 bis 66 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Aktiengesetz (Gesetzesnummer `10002070`): § 51 (`NOR40167746`) (Geltungsbeginn 20. Juli 2015), § 63 (`NOR40109194`), § 64 (`NOR40109195`) (beide 1. August 2009), § 65a (`NOR40017663`) (1. Mai 2001), § 65b (`NOR12040523`) (1. Jänner 1999), § 66 (`NOR40167748`) (20. Juli 2015). § 65 rechnet `AktG/ErwerbEigenerAktien65`; dort werden die Ergebnisse an die §§ 65a, 65b und 66 übergeben. Hier ist die Zulässigkeit des Erwerbs eine Eingabe.

**Übergang (§ 262 Abs 34):** § 51 Abs 2 und 3 und § 66 Abs 1 und 2 in der Fassung BGBl I Nr. 22/2015 gelten erstmals für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen. Dafür gibt das Modul erst für Tage ab dem 1. Jänner 2017 eine Antwort, weil erst dann jedes Geschäftsjahr nach diesem Tag begonnen hat.

Zitate:
* **§ 51 AktG:**
  * § 51 Abs 1: „Die Gesellschaft darf keine eigenen Aktien zeichnen.“
  * § 51 Abs 2 Satz 1: „Ein Tochterunternehmen (§ 189a Z 7 UGB) darf als Gründer oder Zeichner oder in Ausübung eines Bezugsrechts gemäß § 165 eine Aktie der Gesellschaft nicht übernehmen.“
  * § 51 Abs 2 Satz 2: „Die Wirksamkeit einer solchen Übernahme wird durch einen Verstoß gegen diese Vorschrift nicht berührt.“
  * § 51 Abs 3 Satz 1: „Wer als Gründer oder Zeichner oder in Ausübung eines Bezugsrechts gemäß § 165 eine Aktie für Rechnung der Gesellschaft oder eines Tochterunternehmens (§ 189a Z 7 UGB) übernommen hat, kann sich nicht darauf berufen, daß er die Aktie nicht für eigene Rechnung übernommen hat.“
  * § 51 Abs 3 Satz 2: „Er haftet ohne Rücksicht auf Vereinbarungen mit der Gesellschaft oder dem Tochterunternehmen (§ 189a Z 7 UGB) auf die volle Einlage.“
  * § 51 Abs 3 Satz 3: „Bevor er die Aktie für eigene Rechnung übernommen hat, stehen ihm keine Rechte aus der Aktie zu.“
* **§ 63 AktG:**
  * § 63 Abs 1: „Steht eine Aktie mehreren Berechtigten zu, so können sie die Rechte aus der Aktie nur durch einen gemeinschaftlichen Vertreter ausüben.“
  * § 63 Abs 2: „Für die Leistungen auf die Aktie haften sie als Gesamtschuldner.“
  * § 63 Abs 3 Satz 1: „Hat die Gesellschaft eine Willenserklärung dem Aktionär gegenüber abzugeben, so genügt, wenn die Berechtigten keinen gemeinschaftlichen Vertreter haben, die Abgabe der Erklärung gegenüber einem Berechtigten.“
  * § 63 Abs 3 Satz 2: „Dies gilt gegenüber mehreren erbserklärten Erben nur dann, wenn ihnen die Besorgung und Verwaltung der Verlassenschaft überlassen wurde.“
* **§ 64 AktG:**
  * § 64 Satz 1: „Ist die Ausübung von Rechten aus der Aktie davon abhängig, daß der Aktionär während eines bestimmten Zeitraums Inhaber der Aktie gewesen ist, so steht dem Eigentum ein Anspruch auf Übereignung gegen ein Kreditinstitut gleich.“
  * § 64 Satz 2: „Die Eigentumszeit eines Rechtsvorgängers wird dem Aktionär zugerechnet, wenn er die Aktie unentgeltlich von seinem Treuhänder, als Gesamtrechtsnachfolger, bei Auseinandersetzung einer Gemeinschaft oder im Zug einer durch die Versicherungsaufsichtsbehörde genehmigten Vermögensübertragung erworben hat.“
* **§ 65a AktG:**
  * § 65a Abs 1: „Hat die Gesellschaft eigene Aktien entgegen § 65 Abs. 1, 1a, 1b oder 2 erworben, so müssen sie innerhalb eines Jahres nach ihrem Erwerb veräußert werden.“
  * § 65a Abs 2: „Entfallen auf die zulässigerweise erworbenen Aktien mehr als zehn von Hundert des Grundkapitals, so ist der übersteigende Anteil innerhalb von drei Jahren nach dem Erwerb zu veräußern.“
  * § 65a Abs 3: „Sind eigene Aktien innerhalb der in Abs. 1 und 2 vorgesehenen Fristen nicht veräußert worden, so sind sie gemäß § 192 einzuziehen.“
* **§ 65b AktG:**
  * § 65b Abs 1 Satz 1: „Dem Erwerb eigener Aktien steht es gleich, wenn eigene Aktien als Pfand genommen werden.“
  * § 65b Abs 1 Satz 2: „Jedoch darf ein Kreditinstitut im Rahmen des gewöhnlichen Betriebs eigene Aktien bis zu dem in § 65 Abs. 2 erster Satz bestimmten Anteil am Grundkapital als Pfand nehmen.“
  * § 65b Abs 2 Satz 1: „Ein Verstoß gegen Abs. 1 macht die Verpfändung eigener Aktien nicht rechtsunwirksam.“
  * § 65b Abs 2 Satz 2: „Das schuldrechtliche Geschäft über die Verpfändung ist rechtsunwirksam, soweit die Verpfändung gegen Abs. 1 verstößt.“
* **§ 66 AktG:**
  * § 66 Abs 1 Satz 1: „Ein Tochterunternehmen (§ 189a Z 7 UGB) darf an Aktien der Gesellschaft nur nach den vorstehenden Vorschriften Eigentum oder Pfandrecht erwerben.“
  * § 66 Abs 1 Satz 2: „Gleiches gilt für den Erwerb und die Inpfandnahme durch einen anderen, der im eigenen Namen, jedoch für Rechnung der Gesellschaft oder eines Tochterunternehmens handelt.“
  * § 66 Abs 1 Satz 3: „Bei der Berechnung des Anteils am Grundkapital gemäß § 65 Abs. 2 erster Satz und § 65a Abs. 2 gelten diese Aktien als Aktien der Gesellschaft.“
  * § 66 Abs 1 Satz 4: „Im übrigen gelten § 65 Abs. 3 und 4 sowie §§ 65a, 65b und 66a sinngemäß.“
  * § 66 Abs 2 Satz 1: „Ein Rechtsgeschäft zwischen der Gesellschaft oder einem Tochterunternehmen (§ 189a Z 7 UGB) und einem anderen, das auf den Erwerb eigener Aktien auf Rechnung der Gesellschaft oder des Tochterunternehmens (§ 189a Z 7 UGB) gerichtet ist, ist rechtsunwirksam, soweit dadurch gegen Abs. 1 sowie § 65 Abs. 1, 1a, 1b oder 2 verstoßen wird.“
  * § 66 Abs 2 Satz 2: „Dies gilt auch für Rechtsgeschäfte mit einem Dritten, die auf Rechnung der Gesellschaft oder des Tochterunternehmens gehen und durch Inpfandnahme eigener Aktien besichert werden sollen.“
  * § 66 Abs 2 Satz 3: „§ 65b gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚AktG §51‘ (2 Rechtssätze, gelesen), ‚AktG §63‘ (0), ‚AktG §64‘ (0), ‚AktG §65a‘ (1), ‚AktG §65b‘ (0), ‚AktG §66‘ (0); ‚eigene Aktien‘ (9 Rechtssätze). Nicht alle Treffer der Stichwortsuche gelesen. VwGH und VfGH: nicht abgefragt.

* § 51, OGH **RS0134442** (`ECLI:AT:OGH0002:2023:RS0134442`, 6Ob178/22b): »Die Zeichnung von Aktien durch Unternehmen, die keine Tochterunternehmen iSd § 51 Abs 2 AktG sind, ist nicht (schon wegen jedweder Beteiligung) verboten.« Einordnung: `uebernahme51` verbietet nur dem Tochterunternehmen; für andere Unternehmen folgt aus § 51 nichts.
* § 51, OGH **RS0134443** (`ECLI:AT:OGH0002:2023:RS0134443`, 6Ob178/22b): zur wechselseitigen Beteiligung bis zu einer durchgerechneten Selbstbeteiligung von 10 %. Nicht gerechnet.
* § 65a, OGH **RS0133131** (`ECLI:AT:OGH0002:2020:RS0133131`, 6Ob56/20h): »Die Aktiengesellschaft darf zulässigerweise erworbene eigene Aktien, die nicht die 10%-Grenze überschreiten, auch auf Dauer behalten.« Einordnung: `zuVeraeussern65a` verlangt in diesem Fall nichts, `einzuziehen65a` nimmt nichts zum Einziehen an (`behalten_auf_dauer_ag65a`).

## Spannungen

**Wortlautfragen (§§ 64 und 65b):**

* **Grenze der Bankausnahme:** § 65b Abs 1 Satz 2 erlaubt dem Kreditinstitut die Pfandnahme bis zum Anteil des § 65 Abs 2 erster Satz. Ob dieser Anteil mit den anderen eigenen Aktien zusammengerechnet wird (wie § 65 Abs 2 es tut) oder nur für die Pfänder gilt, sagt der Text nicht. `kreditinstitutAusnahme65b` sagt `offen`, wenn beides auseinanderfällt.
* **‚unentgeltlich‘:** In § 64 Satz 2 steht das Wort beim Treuhänder. Bei den anderen Erwerbsarten verlangt `besitzzeit64` es nicht.

## Befunde

* **Keine eigenen Aktien (`keine_eigene_zeichnung_ag51`):** Die Gesellschaft darf nicht zeichnen; das Tochterunternehmen auch nicht, aber seine Übernahme ist wirksam.
* **Strohmann (`strohmann_volle_einlage_ag51`):** Wer für Rechnung der Gesellschaft übernimmt, haftet auf die volle Einlage und hat vorher keine Rechte.
* **Zehn Prozent und drei Jahre (`veraeusserung_fristen_ag65a`):** Rechtswidrig erworbene Aktien binnen eines Jahres; von den zulässig erworbenen nur der Teil über zehn Prozent binnen drei Jahren; Aktien des Tochterunternehmens und des Treuhänders zählen mit.
* **Kein Zwang bis zehn Prozent (`behalten_auf_dauer_ag65a`):** Zulässig erworbene Aktien bis zehn Prozent darf die Gesellschaft behalten; einzuziehen ist nichts.
* **Pfand (`pfand_dinglich_wirksam_ag65b`):** Die Verpfändung bleibt dinglich wirksam; das schuldrechtliche Geschäft ist insoweit unwirksam.
* **Besitzzeit (`besitzzeit_zaehlt_vorgaenger_ag64`):** Die Zeit des Vorgängers zählt nur in den vier genannten Fällen.

**Annahmen:** (1) Beträge und Kapitalanteile in Cent. (2) Ein freies Ende einer Veräußerungsfrist rückt nach Art 5 EuFrÜb. (3) Die Frist des § 65a beginnt mit dem Erwerbstag. (4) Ob ein Erwerb nach § 65 zulässig ist, sagt der Aufrufer (`AktG/ErwerbEigenerAktien65` rechnet es). (5) `veraeussert` ist der Tag, an dem der zu veräußernde Teil vollständig veräußert war; ist nichts zu veräußern, ist nichts versäumt.

## Nicht modelliert

* § 65 selbst rechnet `AktG/ErwerbEigenerAktien65`.
* @nicht-modelliert p66/abs1/satz4: Verweis auf § 65 Abs 3 und 4 und §§ 65a, 65b, 66a; §§ 65a und 65b rechnen mit den zusammengezählten Aktien, die übrigen nicht.
* Die Einziehung nach § 192 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 63, 64, 65a, 65b, 66 AktG, OGH RS0134442, RS0134443, RS0133131 | `keine_eigene_zeichnung_ag51`, `strohmann_volle_einlage_ag51`, `veraeusserung_fristen_ag65a`, `behalten_auf_dauer_ag65a`, `pfand_dinglich_wirksam_ag65b`, `besitzzeit_zaehlt_vorgaenger_ag64`

namespace AustrianLawLean.AktG.EigeneAktien65a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.Grundzuege (einberufungVerlangen)

/-- Erster Tag, an dem die neue Fassung der §§ 51 und 66 jedes Geschäftsjahr erfasst. -/
def ab51 : Datum := ⟨2017, 1, 1⟩
/-- Erster Tag der gelesenen Fassung der §§ 63 und 64. -/
def ab63 : Datum := ⟨2009, 8, 1⟩
/-- Erster Tag der gelesenen Fassung des § 65a. -/
def ab65a : Datum := ⟨2001, 5, 1⟩
/-- Erster Tag der gelesenen Fassung des § 65b. -/
def ab65b : Datum := ⟨1999, 1, 1⟩

private def gelesen {α : Type} (ab tag : Datum) (x : α) : Option α := if Datum.lt tag ab then none else some x

/-! ## Keine eigenen Aktien, Übernahme für Rechnung (§ 51) -/

/-- Wer die Aktie der Gesellschaft übernimmt. -/
inductive Uebernehmer51 where
  | gesellschaftSelbst
  | tochterunternehmen
  | anderer
  deriving DecidableEq, Repr

/-- Auf welchem Weg er sie übernimmt. -/
inductive Weg51 where
  | gruender
  | zeichner
  /-- In Ausübung eines Bezugsrechts nach § 165. -/
  | bezugsrecht
  | sonstigerErwerb
  deriving DecidableEq, Repr

/-- Ob die Übernahme erlaubt ist und ob sie wirksam ist. -/
structure Uebernahme51 where
  erlaubt : Ausgang
  wirksam : Ausgang
  deriving DecidableEq

/-- **§ 51 Abs 1 und 2:** Die Gesellschaft darf keine eigenen Aktien zeichnen, weder als Gründer noch als Zeichner noch in
    Ausübung eines Bezugsrechts (jede Form der Zeichnung). Das Tochterunternehmen darf so nicht übernehmen, seine
    Übernahme bleibt aber wirksam; über die Wirksamkeit der Zeichnung durch die Gesellschaft sagt Abs 1 nichts. Über andere
    und über sonstigen Erwerb sagt § 51 nichts.
    @key 10002070/p51/abs1
    @key 10002070/p51/abs2/satz1
    @key 10002070/p51/abs2/satz2 -/
def uebernahme51 (tag : Datum) (wer : Uebernehmer51) (weg : Weg51) : Option Uebernahme51 :=
  gelesen ab51 tag
    (match wer, weg with
      | .gesellschaftSelbst, .gruender
      | .gesellschaftSelbst, .zeichner
      | .gesellschaftSelbst, .bezugsrecht => { erlaubt := .ausgeschlossen, wirksam := .nichtGeregelt }
      | .tochterunternehmen, .gruender
      | .tochterunternehmen, .zeichner
      | .tochterunternehmen, .bezugsrecht => { erlaubt := .ausgeschlossen, wirksam := .besteht }
      | _, _ => { erlaubt := .nichtGeregelt, wirksam := .nichtGeregelt })

/-- Die Lage dessen, der für Rechnung der Gesellschaft oder eines Tochterunternehmens übernommen hat. -/
structure Strohmann51 where
  /-- Kann er sich darauf berufen, die Aktie nicht für eigene Rechnung übernommen zu haben? -/
  einwand : Ausgang
  /-- Auf welchen Betrag er haftet (`none`: § 51 Abs 3 sagt nichts). -/
  haftetAuf : Option Nat
  /-- Stehen ihm Rechte aus der Aktie zu? -/
  rechte : Ausgang
  deriving DecidableEq

/-- **§ 51 Abs 3:** Was gilt für den, der für Rechnung der Gesellschaft oder eines Tochterunternehmens übernommen hat?
    Kein Einwand, Haftung auf die volle Einlage ohne Rücksicht auf Vereinbarungen, und bis zur Übernahme für eigene
    Rechnung keine Rechte.
    @key 10002070/p51/abs3/satz1
    @key 10002070/p51/abs3/satz2
    @key 10002070/p51/abs3/satz3 -/
def strohmann51 (tag : Datum) (weg : Weg51) (fuerRechnungDerGesellschaft fuerEigeneRechnungUebernommen : Bool)
    (volleEinlage : Nat) : Option Strohmann51 :=
  gelesen ab51 tag
    (if !fuerRechnungDerGesellschaft || weg = .sonstigerErwerb then
      { einwand := .nichtGeregelt, haftetAuf := none, rechte := .nichtGeregelt }
     else
      { einwand := .ausgeschlossen, haftetAuf := some volleEinlage,
        rechte := if fuerEigeneRechnungUebernommen then .nichtGeregelt else .ausgeschlossen })

/-! ## Rechtsgemeinschaft an einer Aktie (§ 63) -/

/-- **§ 63 Abs 1:** Können mehrere Berechtigte die Rechte so ausüben? Nur durch einen gemeinschaftlichen Vertreter.
    @key 10002070/p63/abs1 -/
def rechteAusuebbar63 (tag : Datum) (berechtigte : Nat) (durchGemeinschaftlichenVertreter : Bool) : Option Ausgang :=
  gelesen ab63 tag
    (if berechtigte < 2 then .nichtGeregelt
     else if durchGemeinschaftlichenVertreter then .besteht else .ausgeschlossen)

/-- **§ 63 Abs 2:** Darf die Gesellschaft von einem der Berechtigten den Betrag `gefordert` verlangen? Bis zur ganzen
    offenen Leistung (Gesamtschuld), nicht nur seinen Teil; darüber nicht. Bei weniger als zwei Berechtigten sagt Abs 2
    nichts.
    @key 10002070/p63/abs2 -/
def vonEinemForderbar63 (tag : Datum) (berechtigte offeneLeistung gefordert : Nat) : Option Ausgang :=
  gelesen ab63 tag
    (if berechtigte < 2 then .nichtGeregelt else if gefordert ≤ offeneLeistung then .besteht else .ausgeschlossen)

/-- **§ 63 Abs 3:** Genügt die Erklärung der Gesellschaft gegenüber einem Berechtigten? Ohne gemeinschaftlichen Vertreter
    ja; gegenüber mehreren erbserklärten Erben nur, wenn ihnen die Verwaltung der Verlassenschaft überlassen wurde. Mit
    Vertreter sagt der Satz nichts.
    @key 10002070/p63/abs3/satz1
    @key 10002070/p63/abs3/satz2 -/
def erklaerungAnEinenGenuegt63 (tag : Datum) (vertreterVorhanden mehrereErben verlassenschaftUeberlassen : Bool) :
    Option Ausgang :=
  gelesen ab63 tag
    (if vertreterVorhanden then .nichtGeregelt
     else if mehrereErben && !verlassenschaftUeberlassen then .ausgeschlossen else .besteht)

/-! ## Besitzzeit (§ 64) -/

/-- **§ 64 Satz 1:** Hängt ein Recht davon ab, dass der Aktionär während eines Zeitraums Inhaber war: Steht der Zeitraum
    dafür? Eigentum oder der Anspruch auf Übereignung gegen ein Kreditinstitut ja. Sonst sagt der Satz nichts.
    @key 10002070/p64/t1/satz1 -/
def giltAlsInhaber64 (tag : Datum) (rechtHaengtVonBesitzzeitAb eigentum anspruchGegenKreditinstitut : Bool) :
    Option Ausgang :=
  gelesen ab63 tag
    (if rechtHaengtVonBesitzzeitAb && (eigentum || anspruchGegenKreditinstitut) then .besteht else .nichtGeregelt)

/-- Auf welche Weise die Aktie vom Rechtsvorgänger erworben wurde. -/
inductive Vorerwerb64 where
  | vomTreuhaender (unentgeltlich : Bool)
  | gesamtrechtsnachfolge
  | auseinandersetzungEinerGemeinschaft
  | genehmigteVermoegensuebertragung
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 64 Satz 2:** Wie viele Monate Besitzzeit zählen? Die eigenen, dazu die des Rechtsvorgängers bei unentgeltlichem
    Erwerb vom Treuhänder, Gesamtrechtsnachfolge, Auseinandersetzung einer Gemeinschaft oder genehmigter
    Vermögensübertragung.
    @key 10002070/p64/t1/satz2 -/
def besitzzeit64 (tag : Datum) (eigeneMonate vorgaengerMonate : Nat) (e : Vorerwerb64) : Option Nat :=
  gelesen ab63 tag
    (match e with
      | .vomTreuhaender true | .gesamtrechtsnachfolge | .auseinandersetzungEinerGemeinschaft
      | .genehmigteVermoegensuebertragung => eigeneMonate + vorgaengerMonate
      | _ => eigeneMonate)

/-! ## Eigene Aktien: Zählen, veräußern, einziehen (§ 65a, § 66 Abs 1) -/

/-- **§ 66 Abs 1 Satz 3:** Wie viel Grundkapital entfällt auf die Aktien der Gesellschaft im Sinn der Zehn-Prozent-Grenze?
    Die eigenen, die des Tochterunternehmens und die eines anderen für Rechnung der Gesellschaft, in Cent Nennbetrag.
    @key 10002070/p66/abs1/satz3 -/
def anteilEigen66 (tag : Datum) (eigene tochter fuerRechnung : Nat) : Option Nat :=
  gelesen ab51 tag (eigene + tochter + fuerRechnung)

/-- Der Teil, der zehn vom Hundert des Grundkapitals übersteigt. -/
def ueberschuss65a (grundkapital anteil : Nat) : Nat := anteil - grundkapital / 10

/-- Die beiden Mengen, die nach § 65a zu veräußern sind, in Cent Nennbetrag. -/
structure Veraeusserung65a where
  /-- Entgegen § 65 Abs 1, 1a, 1b oder 2 erworben: binnen eines Jahres nach dem Erwerb. -/
  binnenEinemJahr : Nat
  /-- Zulässig erworben, soweit über zehn Prozent: binnen drei Jahren nach dem Erwerb. -/
  binnenDreiJahren : Nat
  deriving DecidableEq, Repr

/-- **§ 65a Abs 1 und 2:** Wie viel ist binnen welcher Frist zu veräußern? Rechtswidrig Erworbenes ganz, vom zulässig
    Erworbenen nur der Teil über zehn Prozent (RS0133131). Beide Mengen können gleichzeitig bestehen.
    @key 10002070/p65a/abs1
    @key 10002070/p65a/abs2 -/
def zuVeraeussern65a (tag : Datum) (grundkapital anteilUnzulaessig anteilZulaessig : Nat) : Option Veraeusserung65a :=
  gelesen ab65a tag
    { binnenEinemJahr := anteilUnzulaessig, binnenDreiJahren := ueberschuss65a grundkapital anteilZulaessig }

/-- Was von den Aktien einer Art binnen welcher Jahre zu veräußern ist. -/
private def pflicht65a (unzulaessig : Bool) (grundkapital anteil : Nat) : Nat × Nat :=
  if unzulaessig then (anteil, 1) else (ueberschuss65a grundkapital anteil, 3)

/-- **§ 65a Abs 1 und 2:** Ist die Veräußerung am Tag `veraeussert` rechtzeitig? `anteil` sind die Aktien dieser Art
    (unzulässig oder zulässig erworben). Ein Jahr beim rechtswidrigen, drei Jahre beim zulässigen Erwerb; ein freies Ende
    rückt. Ist nichts zu veräußern, ist nichts versäumt.
    @key 10002070/p65a/abs1
    @key 10002070/p65a/abs2 -/
def veraeusserungRechtzeitig65a (k : Fristkalender) (unzulaessig : Bool) (grundkapital anteil : Nat) (erwerb veraeussert : Datum) :
    Option Wertung :=
  let p := pflicht65a unzulaessig grundkapital anteil
  gelesen ab65a erwerb
    (if p.1 = 0 then .ja
     else (Regel.zivilrecht.ende k (Datum.plusJahre erwerb p.2).toTag).rechtzeitig veraeussert.toTag)

/-- **§ 65a Abs 3:** Ist am Tag `stand` einzuziehen? Wenn etwas zu veräußern war, die Frist abgelaufen ist und nicht
    rechtzeitig veräußert wurde. Eingezogen wird nur, was fristgerecht zu veräußern gewesen wäre (`zuVeraeussern65a`).
    @key 10002070/p65a/abs3 -/
def einzuziehen65a (k : Fristkalender) (unzulaessig : Bool) (grundkapital anteil : Nat) (erwerb : Datum)
    (veraeussert : Option Datum) (stand : Datum) : Option Wertung :=
  let p := pflicht65a unzulaessig grundkapital anteil
  let frist := Regel.zivilrecht.ende k (Datum.plusJahre erwerb p.2).toTag
  gelesen ab65a erwerb
    (if p.1 = 0 then .nein
     else Wertung.und (Wertung.nicht (frist.rechtzeitig stand.toTag))
      (Wertung.nicht (match veraeussert with | some v => frist.rechtzeitig v.toTag | none => .nein)))

/-! ## Pfand (§ 65b, § 66 Abs 2) -/

/-- **§ 65b Abs 1 Satz 2:** Darf das Kreditinstitut im gewöhnlichen Betrieb so viel als Pfand nehmen? Bis zehn Prozent
    des Grundkapitals; ob die anderen eigenen Aktien mitzählen, ist offen, wenn es darauf ankommt. -/
private def kreditinstitutAusnahme65b (kreditinstitut gewoehnlicherBetrieb : Bool) (grundkapital gepfaendet andereEigene : Nat) :
    Wertung :=
  if !kreditinstitut || !gewoehnlicherBetrieb then .nein
  else if 10 * (gepfaendet + andereEigene) ≤ grundkapital then .ja
  else if 10 * gepfaendet ≤ grundkapital then .offen
  else .nein

/-- **§ 65b Abs 1:** Ist die Pfandnahme eigener Aktien erlaubt? Sie steht dem Erwerb gleich (also so weit erlaubt wie
    dieser), dazu die Ausnahme für das Kreditinstitut.
    @key 10002070/p65b/abs1/satz1
    @key 10002070/p65b/abs1/satz2 -/
def pfandnahmeErlaubt65b (tag : Datum) (erwerbWaereZulaessig : Wertung) (kreditinstitut gewoehnlicherBetrieb : Bool)
    (grundkapital gepfaendet andereEigene : Nat) : Option Wertung :=
  gelesen ab65b tag
    (Wertung.oder erwerbWaereZulaessig
      (kreditinstitutAusnahme65b kreditinstitut gewoehnlicherBetrieb grundkapital gepfaendet andereEigene))

/-- Wirksamkeit einer Verpfändung eigener Aktien. -/
structure Pfandfolge65b where
  /-- Die Verpfändung selbst. -/
  verpfaendungWirksam : Bool
  /-- Der Betrag, für den das schuldrechtliche Geschäft unwirksam ist. -/
  schuldrechtlichUnwirksam : Nat
  deriving DecidableEq

/-- **§ 65b Abs 2:** Die Verpfändung bleibt wirksam; das schuldrechtliche Geschäft ist unwirksam, soweit es gegen Abs 1
    verstößt. `erlaubterTeil` ist der Betrag, für den die Pfandnahme erlaubt ist.
    @key 10002070/p65b/abs2/satz1
    @key 10002070/p65b/abs2/satz2 -/
def verpfaendung65b (tag : Datum) (verpfaendet erlaubterTeil : Nat) : Option Pfandfolge65b :=
  gelesen ab65b tag { verpfaendungWirksam := true, schuldrechtlichUnwirksam := verpfaendet - erlaubterTeil }

/-! ## Erwerb durch Dritte (§ 66) -/

/-- Wer erwirbt oder als Pfand nimmt. -/
inductive Erwerber66 where
  | tochterunternehmen
  /-- Ein anderer im eigenen Namen, aber für Rechnung der Gesellschaft oder eines Tochterunternehmens. -/
  | fuerRechnung
  | anderer
  deriving DecidableEq, Repr

/-- **§ 66 Abs 1 Satz 1 und 2:** Darf er Eigentum oder Pfandrecht erwerben? Das Tochterunternehmen und der Mittelsmann nur
    nach den vorstehenden Vorschriften; für andere sagt § 66 nichts.
    @key 10002070/p66/abs1/satz1
    @key 10002070/p66/abs1/satz2 -/
def erwerbErlaubt66 (tag : Datum) (wer : Erwerber66) (nachVorschriftenZulaessig : Wertung) : Option Ausgang :=
  gelesen ab51 tag
    (match wer with
      | .anderer => .nichtGeregelt
      | _ => match nachVorschriftenZulaessig with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)

/-- Das Rechtsgeschäft, um das es geht. -/
inductive Geschaeft66 where
  /-- Gerichtet auf den Erwerb eigener Aktien auf Rechnung der Gesellschaft oder des Tochterunternehmens. -/
  | erwerbAufRechnung
  /-- Ein Geschäft mit einem Dritten auf Rechnung der Gesellschaft, besichert durch Inpfandnahme eigener Aktien. -/
  | besichertesDrittgeschaeft
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 66 Abs 2 Satz 1 und 2:** Ist das Geschäft unwirksam? Ja, soweit dadurch gegen § 66 Abs 1 oder § 65 Abs 1, 1a, 1b
    oder 2 verstoßen wird.
    @key 10002070/p66/abs2/satz1
    @key 10002070/p66/abs2/satz2 -/
def unwirksam66 (tag : Datum) (g : Geschaeft66) (verstoss : Wertung) : Option Ausgang :=
  gelesen ab51 tag
    (match g with
      | .sonstiges => .nichtGeregelt
      | _ => match verstoss with
        | .ja => .besteht
        | .nein => .nichtGeregelt
        | .offen => .offen)

/-- **§ 66 Abs 2 Satz 3 mit § 65b Abs 2:** Verpfändet ein Dritter auf Rechnung der Gesellschaft, gilt § 65b sinngemäß: Die
    Verpfändung bleibt wirksam, das schuldrechtliche Geschäft ist unwirksam, soweit es gegen § 65b Abs 1 verstößt.
    @key 10002070/p66/abs2/satz3 -/
def verpfaendungDurchDritten66 (tag : Datum) (verpfaendet erlaubterTeil : Nat) : Option Pfandfolge65b :=
  if Datum.lt tag ab51 then none else verpfaendung65b tag verpfaendet erlaubterTeil

/-! ## Sätze -/

theorem verpfaendung_dritter_ag66 :
    verpfaendungDurchDritten66 ⟨2026, 1, 1⟩ 150 100 = some { verpfaendungWirksam := true, schuldrechtlichUnwirksam := 50 } ∧
    verpfaendungDurchDritten66 ⟨2017, 1, 1⟩ 1 1 = some { verpfaendungWirksam := true, schuldrechtlichUnwirksam := 0 } ∧
    verpfaendungDurchDritten66 ⟨2016, 12, 31⟩ 1 1 = none := by
  decide

theorem keine_eigene_zeichnung_ag51 :
    uebernahme51 ⟨2026, 1, 1⟩ .gesellschaftSelbst .zeichner =
      some { erlaubt := .ausgeschlossen, wirksam := .nichtGeregelt } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .gesellschaftSelbst .gruender =
      some { erlaubt := .ausgeschlossen, wirksam := .nichtGeregelt } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .gesellschaftSelbst .bezugsrecht =
      some { erlaubt := .ausgeschlossen, wirksam := .nichtGeregelt } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .gesellschaftSelbst .sonstigerErwerb =
      some { erlaubt := .nichtGeregelt, wirksam := .nichtGeregelt } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .tochterunternehmen .gruender = some { erlaubt := .ausgeschlossen, wirksam := .besteht } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .tochterunternehmen .zeichner = some { erlaubt := .ausgeschlossen, wirksam := .besteht } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .tochterunternehmen .bezugsrecht = some { erlaubt := .ausgeschlossen, wirksam := .besteht } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .tochterunternehmen .sonstigerErwerb =
      some { erlaubt := .nichtGeregelt, wirksam := .nichtGeregelt } ∧
    uebernahme51 ⟨2026, 1, 1⟩ .anderer .zeichner = some { erlaubt := .nichtGeregelt, wirksam := .nichtGeregelt } ∧
    uebernahme51 ⟨2016, 12, 31⟩ .anderer .zeichner = none := by
  decide

theorem strohmann_volle_einlage_ag51 :
    strohmann51 ⟨2026, 1, 1⟩ .zeichner true false 1000 =
      some { einwand := .ausgeschlossen, haftetAuf := some 1000, rechte := .ausgeschlossen } ∧
    strohmann51 ⟨2026, 1, 1⟩ .bezugsrecht true true 1000 =
      some { einwand := .ausgeschlossen, haftetAuf := some 1000, rechte := .nichtGeregelt } ∧
    strohmann51 ⟨2026, 1, 1⟩ .gruender false false 1000 =
      some { einwand := .nichtGeregelt, haftetAuf := none, rechte := .nichtGeregelt } ∧
    strohmann51 ⟨2026, 1, 1⟩ .sonstigerErwerb true false 1000 =
      some { einwand := .nichtGeregelt, haftetAuf := none, rechte := .nichtGeregelt } := by
  decide

theorem gemeinschaft_vertreter_ag63 :
    rechteAusuebbar63 ⟨2026, 1, 1⟩ 2 true = some .besteht ∧ rechteAusuebbar63 ⟨2026, 1, 1⟩ 2 false = some .ausgeschlossen ∧
    rechteAusuebbar63 ⟨2026, 1, 1⟩ 1 false = some .nichtGeregelt ∧
    vonEinemForderbar63 ⟨2026, 1, 1⟩ 3 900 900 = some .besteht ∧ vonEinemForderbar63 ⟨2026, 1, 1⟩ 3 900 901 = some .ausgeschlossen ∧
    vonEinemForderbar63 ⟨2026, 1, 1⟩ 1 900 900 = some .nichtGeregelt ∧
    erklaerungAnEinenGenuegt63 ⟨2026, 1, 1⟩ false false false = some .besteht ∧
    erklaerungAnEinenGenuegt63 ⟨2026, 1, 1⟩ false true false = some .ausgeschlossen ∧
    erklaerungAnEinenGenuegt63 ⟨2026, 1, 1⟩ false true true = some .besteht ∧
    erklaerungAnEinenGenuegt63 ⟨2026, 1, 1⟩ true false false = some .nichtGeregelt := by
  decide

/-- Die Besitzzeit des Vorgängers zählt beim unentgeltlichen Erwerb vom Treuhänder und in den drei anderen Fällen, sonst
    nicht; drei Monate reichen dann für das Verlangen nach § 105 Abs 3 (`einberufungVerlangen`). -/
theorem besitzzeit_zaehlt_vorgaenger_ag64 :
    besitzzeit64 ⟨2026, 1, 1⟩ 1 2 .gesamtrechtsnachfolge = some 3 ∧
    besitzzeit64 ⟨2026, 1, 1⟩ 1 2 (.vomTreuhaender true) = some 3 ∧
    besitzzeit64 ⟨2026, 1, 1⟩ 1 2 (.vomTreuhaender false) = some 1 ∧
    besitzzeit64 ⟨2026, 1, 1⟩ 1 2 .auseinandersetzungEinerGemeinschaft = some 3 ∧
    besitzzeit64 ⟨2026, 1, 1⟩ 1 2 .genehmigteVermoegensuebertragung = some 3 ∧
    besitzzeit64 ⟨2026, 1, 1⟩ 1 2 .sonstige = some 1 ∧
    einberufungVerlangen 50 1000 3 = true ∧ einberufungVerlangen 50 1000 1 = false ∧
    giltAlsInhaber64 ⟨2026, 1, 1⟩ true false true = some .besteht ∧
    giltAlsInhaber64 ⟨2026, 1, 1⟩ true true false = some .besteht ∧
    giltAlsInhaber64 ⟨2026, 1, 1⟩ true false false = some .nichtGeregelt ∧
    giltAlsInhaber64 ⟨2026, 1, 1⟩ false true true = some .nichtGeregelt := by
  decide

/-- Genau zehn Prozent sind erlaubt, ein Cent mehr ist zu veräußern; rechtswidrig Erworbenes ganz, auch neben zulässig
    Erworbenem. -/
theorem veraeusserung_fristen_ag65a :
    zuVeraeussern65a ⟨2026, 1, 1⟩ 1000000 0 100000 = some { binnenEinemJahr := 0, binnenDreiJahren := 0 } ∧
    zuVeraeussern65a ⟨2026, 1, 1⟩ 1000000 0 100001 = some { binnenEinemJahr := 0, binnenDreiJahren := 1 } ∧
    zuVeraeussern65a ⟨2026, 1, 1⟩ 1005 0 101 = some { binnenEinemJahr := 0, binnenDreiJahren := 1 } ∧
    zuVeraeussern65a ⟨2026, 1, 1⟩ 1000000 7 0 = some { binnenEinemJahr := 7, binnenDreiJahren := 0 } ∧
    zuVeraeussern65a ⟨2026, 1, 1⟩ 1000000 7 100001 = some { binnenEinemJahr := 7, binnenDreiJahren := 1 } ∧
    anteilEigen66 ⟨2026, 1, 1⟩ 60000 30000 20000 = some 110000 ∧
    veraeusserungRechtzeitig65a argKalender true 1000000 1 ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    veraeusserungRechtzeitig65a argKalender true 1000000 1 ⟨2025, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    veraeusserungRechtzeitig65a argKalender true 1000000 1 ⟨2025, 3, 8⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    veraeusserungRechtzeitig65a argKalender false 1000000 100001 ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    veraeusserungRechtzeitig65a argKalender false 1000000 100001 ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    einzuziehen65a argKalender true 1000000 1 ⟨2025, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .nein ∧
    einzuziehen65a argKalender true 1000000 1 ⟨2025, 3, 2⟩ none ⟨2026, 3, 3⟩ = some .ja ∧
    einzuziehen65a argKalender true 1000000 1 ⟨2025, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 3⟩ = some .nein ∧
    einzuziehen65a argKalender true 1000000 1 ⟨2025, 3, 2⟩ (some ⟨2026, 3, 3⟩) ⟨2026, 3, 3⟩ = some .ja := by
  decide +kernel

/-- RS0133131: Zulässig erworbene Aktien bis zehn Prozent sind auch nach drei Jahren weder zu veräußern noch einzuziehen;
    ein Cent mehr ist es. Unzulässig erworbene sind auch darunter einzuziehen. -/
theorem behalten_auf_dauer_ag65a :
    veraeusserungRechtzeitig65a argKalender false 1000000 100000 ⟨2020, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    einzuziehen65a argKalender false 1000000 100000 ⟨2020, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .nein ∧
    einzuziehen65a argKalender false 1000000 100001 ⟨2020, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .ja ∧
    einzuziehen65a argKalender true 1000000 0 ⟨2020, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .nein ∧
    einzuziehen65a argKalender true 1000000 1 ⟨2020, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .ja := by
  decide +kernel

/-- Die Pfandnahme ist so weit erlaubt wie der Erwerb; dem Kreditinstitut im gewöhnlichen Betrieb bis zu zehn Prozent
    (mit den anderen eigenen Aktien sicher, sonst offen). Die Verpfändung bleibt wirksam. -/
theorem pfand_dinglich_wirksam_ag65b :
    pfandnahmeErlaubt65b ⟨2026, 1, 1⟩ .nein true true 1000 100 0 = some .ja ∧
    pfandnahmeErlaubt65b ⟨2026, 1, 1⟩ .nein true true 1000 101 0 = some .nein ∧
    pfandnahmeErlaubt65b ⟨2026, 1, 1⟩ .nein true true 1000 100 1 = some .offen ∧
    pfandnahmeErlaubt65b ⟨2026, 1, 1⟩ .nein true false 1000 100 0 = some .nein ∧
    pfandnahmeErlaubt65b ⟨2026, 1, 1⟩ .nein false true 1000 100 0 = some .nein ∧
    pfandnahmeErlaubt65b ⟨2026, 1, 1⟩ .ja false false 1000 500 0 = some .ja ∧
    verpfaendung65b ⟨2026, 1, 1⟩ 150 100 = some { verpfaendungWirksam := true, schuldrechtlichUnwirksam := 50 } ∧
    verpfaendung65b ⟨2026, 1, 1⟩ 100 100 = some { verpfaendungWirksam := true, schuldrechtlichUnwirksam := 0 } := by
  decide

theorem dritte_nur_nach_vorschriften_ag66 :
    erwerbErlaubt66 ⟨2026, 1, 1⟩ .tochterunternehmen .ja = some .besteht ∧
    erwerbErlaubt66 ⟨2026, 1, 1⟩ .fuerRechnung .nein = some .ausgeschlossen ∧
    erwerbErlaubt66 ⟨2026, 1, 1⟩ .anderer .nein = some .nichtGeregelt ∧
    unwirksam66 ⟨2026, 1, 1⟩ .erwerbAufRechnung .ja = some .besteht ∧
    unwirksam66 ⟨2026, 1, 1⟩ .besichertesDrittgeschaeft .ja = some .besteht ∧
    unwirksam66 ⟨2026, 1, 1⟩ .erwerbAufRechnung .nein = some .nichtGeregelt ∧
    unwirksam66 ⟨2026, 1, 1⟩ .sonstiges .ja = some .nichtGeregelt ∧
    unwirksam66 ⟨2026, 1, 1⟩ .erwerbAufRechnung .offen = some .offen := by
  decide

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht am Vortag. -/
theorem geltungstage_ag65a :
    (uebernahme51 ⟨2017, 1, 1⟩ .anderer .zeichner).isSome = true ∧
    uebernahme51 ⟨2016, 12, 31⟩ .anderer .zeichner = none ∧
    (strohmann51 ⟨2017, 1, 1⟩ .zeichner true true 1).isSome = true ∧
    strohmann51 ⟨2016, 12, 31⟩ .zeichner true true 1 = none ∧
    (anteilEigen66 ⟨2017, 1, 1⟩ 1 1 1).isSome = true ∧
    anteilEigen66 ⟨2016, 12, 31⟩ 1 1 1 = none ∧
    (erwerbErlaubt66 ⟨2017, 1, 1⟩ .anderer .ja).isSome = true ∧
    erwerbErlaubt66 ⟨2016, 12, 31⟩ .anderer .ja = none ∧
    (unwirksam66 ⟨2017, 1, 1⟩ .sonstiges .ja).isSome = true ∧
    unwirksam66 ⟨2016, 12, 31⟩ .sonstiges .ja = none ∧
    (rechteAusuebbar63 ⟨2009, 8, 1⟩ 2 true).isSome = true ∧
    rechteAusuebbar63 ⟨2009, 7, 31⟩ 2 true = none ∧
    (vonEinemForderbar63 ⟨2009, 8, 1⟩ 2 1 1).isSome = true ∧
    vonEinemForderbar63 ⟨2009, 7, 31⟩ 2 1 1 = none ∧
    (erklaerungAnEinenGenuegt63 ⟨2009, 8, 1⟩ false false false).isSome = true ∧
    erklaerungAnEinenGenuegt63 ⟨2009, 7, 31⟩ false false false = none ∧
    (giltAlsInhaber64 ⟨2009, 8, 1⟩ true true true).isSome = true ∧
    giltAlsInhaber64 ⟨2009, 7, 31⟩ true true true = none ∧
    (besitzzeit64 ⟨2009, 8, 1⟩ 1 1 .sonstige).isSome = true ∧
    besitzzeit64 ⟨2009, 7, 31⟩ 1 1 .sonstige = none ∧
    (zuVeraeussern65a ⟨2001, 5, 1⟩ 1 1 1).isSome = true ∧
    zuVeraeussern65a ⟨2001, 4, 30⟩ 1 1 1 = none ∧
    (veraeusserungRechtzeitig65a argKalender true 1 1 ⟨2001, 5, 1⟩ ⟨2001, 6, 1⟩).isSome = true ∧
    veraeusserungRechtzeitig65a argKalender true 1 1 ⟨2001, 4, 30⟩ ⟨2001, 6, 1⟩ = none ∧
    (einzuziehen65a argKalender true 1 1 ⟨2001, 5, 1⟩ none ⟨2002, 8, 1⟩).isSome = true ∧
    einzuziehen65a argKalender true 1 1 ⟨2001, 4, 30⟩ none ⟨2002, 8, 1⟩ = none ∧
    (pfandnahmeErlaubt65b ⟨1999, 1, 1⟩ .ja false false 1 1 1).isSome = true ∧
    pfandnahmeErlaubt65b ⟨1998, 12, 31⟩ .ja false false 1 1 1 = none ∧
    (verpfaendung65b ⟨1999, 1, 1⟩ 1 1).isSome = true ∧
    verpfaendung65b ⟨1998, 12, 31⟩ 1 1 = none := by
  decide +kernel

/-- Zwei Berechtigte genügen für die Gesamtschuld; beim zulässigen Erwerb ist erst nach drei Jahren einzuziehen. -/
theorem grenzfaelle_ag65a :
    vonEinemForderbar63 ⟨2026, 1, 1⟩ 2 900 900 = some .besteht ∧
    einzuziehen65a argKalender false 1000 101 ⟨2023, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .nein ∧
    einzuziehen65a argKalender false 1000 101 ⟨2023, 3, 2⟩ none ⟨2026, 3, 3⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.AktG.EigeneAktien65a
