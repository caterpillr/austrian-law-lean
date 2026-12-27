import AustrianLawLean.SPG.GefaehrlicherAngriff

/-!
# Muss ich mich ausweisen? (§ 35 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 35 (`NOR40239008`) in Kraft ab 7. März 2023.

* **Kein Ausweis auf Zuruf:** Die Polizei darf die Identität nur aus einem der neun Gründe des § 35 Abs 1 feststellen.
* **Mitwirken:** Liegt ein Grund vor und verlangt die Polizei es, muss man Name, Geburtsdatum und Adresse angeben und die Feststellung dulden.
* **Verdächtig muss man dafür nicht sein.** Es genügt etwa, Zeuge zu sein oder sich an einem bestimmten Ort aufzuhalten.
* **Ausweis:** Ein bestimmtes Dokument verlangt § 35 nicht. Die Angaben müssen so verlässlich sein, wie es der Anlass verlangt.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 35 SPG.

* **VwGH 97/01/0448** (Dokumentnummer `JWR_1997010448_19980729X08`): Die Gründe sind »TAXATIV aufgezählt«.
* **VwGH 97/01/0448** (Dokumentnummer `JWR_1997010448_19980729X06`): Ein bloßes Auskunftsersuchen ohne jeden Eingriff ist keine Identitätsfeststellung; »ihre Zulässigkeit ist daher nicht an den Voraussetzungen des § 35 Abs 1 SPG 1991 zu messen«.
* **VwGH 2005/01/0055** (Dokumentnummer `JWR_2005010055_20051213X02`): Es muss kein ausdrücklicher Befehl sein. Eine Identitätsfeststellung liegt schon vor, »wenn die Beamten in irgendeiner Form einen imperativen Anspruch zum Ausdruck gebracht hätten«.
* **VwGH 97/01/0448** (Dokumentnummer `JWR_1997010448_19980729X09`), zu Z 2 lit a: »weshalb ein konkreter Verdacht GEGEN DIE ZU IDENTIFIZIERENDE PERSON nicht erforderlich ist«. Es kommt auf den Ort an.
* **VwGH 97/01/0448** (Dokumentnummer `JWR_1997010448_19980729X10`), zu Z 2: Ein konkreter Verdacht, dass dort solche Straftaten begangen werden, ist »nicht entbehrlich«.
* **VwGH 99/01/0182** (Dokumentnummer `JWR_1999010182_19990916X02`): Ob die Tatsachen vorliegen, »ist auf Grund einer ex-ante-Betrachtung zu beurteilen«.
* **VwGH Ro 2019/01/0015** (`ECLI:AT:VWGH:2021:RO2019010015.J02`), zu Z 6: Nach dem Unionsrecht darf »keine systemisch, die Identität jeder Person erfassende Kontrolle durchgeführt werden«.
* **VwGH 2002/01/0542** (Dokumentnummer `JWR_2002010542_20040323X02`): Es »fehlt jede Begründung dafür, warum der präsentierte Studentenausweis in Verbindung mit einer Befragung der Beschwerdeführerin im konkreten Fall nicht ausgereicht hätte«.
* **VwGH Ra 2023/01/0042** (`ECLI:AT:VWGH:2025:RA2023010042.L06`): Als Auskunft über den Zweck reicht »die Bekanntgabe der entsprechenden, die Organe des öffentlichen Sicherheitsdienstes ermächtigenden Bestimmung des SPG«.
* **VwGH 96/01/1071** (Dokumentnummer `JWR_1996011071_20000629X02`): Wer die Hand des Beamten wegschlägt und wegläuft, kann wegen Verdachts auf Widerstand nach § 269 StGB festgenommen werden.

## Befunde

* **Unverdächtige trifft es auch** (`spg_ausweis_ort_und_zeuge`): Mögliche Zeugen und alle, die an einem Ort mit dringendem Verdacht auf schwere Straftaten angetroffen werden, müssen mitwirken.
* **„Nur zur Kontrolle“ ist kein Grund** (`spg_ausweis_ohne_grund`): Ohne einen der neun Gründe hat die Polizei nach dem SPG keine Befugnis.
* **Ein Ausweis ohne Adresse kann reichen** (`spg_identitaet_studentenausweis`): Die Adresse kann man dazusagen.
* **Bei einer bloßen Bitte muss man nichts sagen** (`spg_ausweis_mitwirken`).

## Auslegung

* **Fehlt der Grund:** Ob man trotzdem mitwirken muss, solange die Polizei es verlangt, sagt § 35 nicht. Das Modell antwortet `offen`. Wehren kann man sich mit einer Beschwerde beim Landesverwaltungsgericht binnen sechs Wochen ab Kenntnis (§ 88 SPG).
* **Kontrollen im Zug und auf der Straße** (Z 6): Eine Kontrolle, die ohne Auswahl jeden erfasst, hält das Modell für unzulässig. Ob eine Kontrolle so gemeint ist, bleibt Eingabe.
* **Weigerung:** Das SPG droht für die bloße Weigerung keine eigene Strafe an (§§ 81 bis 84). Die Polizei darf die Feststellung aber mit Zwang durchsetzen (`SPG.Zwang`).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 35 gilt so seit 7. März 2023.

## Nicht modelliert

* Andere Gesetze mit eigenen Pflichten: Lenker im Verkehr, Verdächtige und Zeugen nach § 118 StPO (siehe `StPO.IdentitaetKoerperlicheUntersuchung`) und § 34b VStG (siehe `VStG.Festnahme34b`).
* Fremde: Nach § 32 Abs 2 FPG (Gesetzesnummer 20004241, `NOR40278232`) müssen sie ihr Reisedokument grundsätzlich bei sich haben oder rasch holen können. Für EWR-Bürger, Schweizer und begünstigte Drittstaatsangehörige gilt das nur wie für Österreicher.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 35 SPG, VwGH 97/01/0448, 2002/01/0542, 2005/01/0055, Ro 2019/01/0015 | `spg_ausweis_ort_und_zeuge`, `spg_ausweis_ohne_grund`, `spg_ausweis_gruende`, `spg_ausweis_reise`, `spg_ausweis_mitwirken`, `spg_identitaet_studentenausweis`

namespace AustrianLawLean.SPG.Identitaet

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open GefaehrlicherAngriff (betraechtlicheStrafe)

/-- Gesuchte oder schutzbedürftige Menschen nach § 35 Abs 1 Z 5. -/
inductive Gesucht where
  | abgaengigerMinderjaehriger
  /-- Gefährdet wegen einer psychischen Krankheit Leben oder Gesundheit anderer ernstlich und erheblich. -/
  | psychischKrankUndGefaehrlich
  /-- Aus der Untersuchungshaft oder Strafhaft entwichen. -/
  | entwichenerHaeftling
  /-- Ein Gericht hat zu seinem Wohl eine Verfügung nach § 259 Abs 4 ABGB getroffen. -/
  | geschuetztDurchGericht
  deriving DecidableEq, Repr

/-- Der Grund, auf den sich die Polizei stützt. Beurteilt wird jeweils aus der Sicht der Beamten bei der Kontrolle. -/
inductive Grund where
  /-- Bestimmte Tatsachen sprechen für einen Zusammenhang mit einem gefährlichen Angriff (`zusammenhang`) oder dafür, dass die Person darüber Auskunft geben kann (`kannAuskunftGeben`). -/
  | gefaehrlicherAngriff (zusammenhang kannAuskunftGeben : Wertung)
  /-- Dringender Verdacht, dass sich am Aufenthaltsort Straftaten ereignen. `hoechststrafe`: in Monaten, wie in `betraechtlicheStrafe`. -/
  | ortMitStraftaten (dringenderVerdacht : Wertung) (hoechststrafe : Option Nat)
  /-- Dringender Verdacht, dass sich dort flüchtige Straftäter oder Verdächtige verbergen. -/
  | ortMitVerdaechtigen (dringenderVerdacht : Wertung)
  | hilflosigkeit (anscheinendHilflos fuerHilfeErforderlich : Wertung)
  /-- Dringender Verdacht, dass sich dort Fremde ohne Aufenthaltsrecht befinden. -/
  | ortMitUnrechtmaessigAufhaeltigen (dringenderVerdacht : Wertung)
  | gesucht (wer : Gesucht) (anzunehmen : Wertung)
  /-- Noch andauernde Reise über die Binnengrenze. `erfasstJeden`: Die Kontrolle erfasst systematisch jeden. -/
  | grenzreise (anzunehmen erfasstJeden : Wertung)
  /-- Verkehrsweg des internationalen Durchzugsverkehrs unter Umständen, die für grenzüberschreitende Straftaten typisch sind. -/
  | durchzugsweg (typischeUmstaende : Wertung)
  /-- Nötig, um ein Betretungsverbot in einer Schutzzone (§ 36a) oder zum Schutz vor Gewalt (§ 38a) zu verhängen, zu überprüfen oder durchzusetzen. -/
  | betretungsverbot (notwendig : Wertung)
  /-- Nötig, um ein Betretungsverbot bei einer Sportgroßveranstaltung (§ 49a) zu verhängen oder durchzusetzen. -/
  | sportBetretungsverbot (notwendig : Wertung)
  /-- Keiner davon, etwa eine Kontrolle ohne Anlass. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 35 Abs 1, VwGH Ro 2019/01/0015: Darf die Polizei die Identität aus diesem Grund feststellen? Dazu muss sie verhältnismäßig handeln; siehe `darfFeststellen`.
    * @key p35/abs1/satz1
    * @key p35/abs1/z1
    * @key p35/abs1/z2/satz1
    * @key p35/abs1/z2/lita
    * @key p35/abs1/z2/litb
    * @key p35/abs1/z3
    * @key p35/abs1/z4
    * @key p35/abs1/z5/satz1
    * @key p35/abs1/z5/lita
    * @key p35/abs1/z5/litb
    * @key p35/abs1/z5/litc
    * @key p35/abs1/z5/litd
    * @key p35/abs1/z6
    * @key p35/abs1/z7
    * @key p35/abs1/z8
    * @key p35/abs1/z9 -/
def Grund.traegt : Grund → Wertung
  | .gefaehrlicherAngriff zusammenhang auskunft => oder zusammenhang auskunft
  | .ortMitStraftaten verdacht hoechststrafe => und verdacht (ofBool (betraechtlicheStrafe hoechststrafe))
  | .hilflosigkeit hilflos erforderlich => und hilflos erforderlich
  | .ortMitVerdaechtigen w | .ortMitUnrechtmaessigAufhaeltigen w | .gesucht _ w | .durchzugsweg w | .betretungsverbot w | .sportBetretungsverbot w => w
  | .grenzreise anzunehmen erfasstJeden => und anzunehmen (nicht erfasstJeden)
  | .keiner => nein

/-- §§ 29, 35 Abs 1: Darf sie es in diesem Fall? -/
def darfFeststellen (g : Grund) (verhaeltnismaessig : Wertung) : Wertung := und g.traegt verhaeltnismaessig

/-- Wie die Polizei auftritt. -/
inductive Auftreten where
  /-- Eine bloße Bitte um Auskunft, die man ablehnen darf. -/
  | bitte
  /-- Sie gibt in irgendeiner Form zu verstehen, dass man mitwirken muss. -/
  | verlangen
  deriving DecidableEq, Repr

/-- § 35 Abs 3 Satz 2, VwGH 97/01/0448: Muss man mitwirken und die Feststellung dulden? `darf`: Ergebnis von `darfFeststellen`.
    * @key p35/abs3/satz2 -/
def mussMitwirken (a : Auftreten) (darf : Wertung) : Wertung := match a with
  | .bitte => nein
  | .verlangen => oder darf offen

/-- § 35 Abs 3 Satz 1: Muss die Polizei sagen, dass sie die Identität feststellen will? Bei einer bloßen Bitte liegt keine Feststellung vor.
    * @key p35/abs3/satz1 -/
def mussMitteilen (a : Auftreten) : Bool := a == .verlangen

/-- Was die Polizei in Anwesenheit der Person erfahren hat, aus einem Ausweis oder durch Befragen. -/
structure Angaben where
  name : Bool
  geburtsdatum : Bool
  wohnanschrift : Bool
  /-- So verlässlich, wie es der Anlass verlangt. -/
  verlaesslich : Wertung
  deriving DecidableEq, Repr

/-- § 35 Abs 2: Ist die Identität festgestellt?
    * @key p35/abs2/satz1
    * @key p35/abs2/satz2 -/
def Angaben.festgestellt (a : Angaben) : Wertung := und (ofBool (a.name && a.geburtsdatum && a.wohnanschrift)) a.verlaesslich

/-- Befund: Mögliche Zeugen und Menschen an einem Ort mit dringendem Verdacht auf schwere Straftaten dürfen kontrolliert werden, auch wenn sie selbst nicht verdächtig sind. Bei Taten mit höchstens einem Jahr Strafe genügt der Ort nicht. -/
theorem spg_ausweis_ort_und_zeuge :
    (Grund.gefaehrlicherAngriff nein ja).traegt = ja ∧ (Grund.gefaehrlicherAngriff ja nein).traegt = ja ∧ (Grund.gefaehrlicherAngriff nein nein).traegt = nein ∧
    (Grund.ortMitStraftaten ja (some 24)).traegt = ja ∧ (Grund.ortMitStraftaten ja (some 12)).traegt = nein ∧ (Grund.ortMitStraftaten nein (some 24)).traegt = nein ∧
    (Grund.ortMitStraftaten offen (some 24)).traegt = offen := by
  decide

/-- Befund: Ohne einen der Gründe gibt das SPG keine Befugnis, auch nicht für eine sonst harmlose Kontrolle. Mit Grund muss sie noch verhältnismäßig sein. -/
theorem spg_ausweis_ohne_grund :
    (∀ v, darfFeststellen .keiner v = nein) ∧ darfFeststellen (.ortMitVerdaechtigen ja) ja = ja ∧ darfFeststellen (.ortMitVerdaechtigen ja) nein = nein ∧
    darfFeststellen (.ortMitVerdaechtigen ja) offen = offen := by
  refine ⟨fun v => ?_, by decide⟩
  cases v <;> rfl

/-- Die anderen Gründe tragen, wenn ihre Voraussetzung vorliegt, sonst nicht. -/
theorem spg_ausweis_gruende :
    (Grund.hilflosigkeit ja ja).traegt = ja ∧ (Grund.hilflosigkeit ja nein).traegt = nein ∧ (Grund.hilflosigkeit nein ja).traegt = nein ∧
    (∀ g, (Grund.gesucht g ja).traegt = ja ∧ (Grund.gesucht g nein).traegt = nein) ∧
    ([Grund.ortMitVerdaechtigen, .ortMitUnrechtmaessigAufhaeltigen, .durchzugsweg, .betretungsverbot, .sportBetretungsverbot].all
      fun f => (f ja).traegt == ja && (f nein).traegt == nein && (f offen).traegt == offen) = true := by
  refine ⟨by decide, by decide, by decide, fun g => ?_, by decide⟩
  cases g <;> decide

/-- Eine Reise über die Binnengrenze trägt die Kontrolle, aber nicht, wenn systematisch jeder erfasst wird. -/
theorem spg_ausweis_reise :
    (Grund.grenzreise ja nein).traegt = ja ∧ (Grund.grenzreise ja ja).traegt = nein ∧ (Grund.grenzreise nein nein).traegt = nein ∧ (Grund.grenzreise ja offen).traegt = offen := by
  decide

/-- Befund: Bei einer bloßen Bitte muss man nicht mitwirken. Verlangt es die Polizei zu Recht, muss man. Fehlt der Grund, lässt § 35 die Pflicht offen. -/
theorem spg_ausweis_mitwirken :
    mussMitwirken .bitte ja = nein ∧ mussMitwirken .verlangen ja = ja ∧ mussMitwirken .verlangen nein = offen ∧ mussMitwirken .verlangen offen = offen ∧
    mussMitteilen .verlangen = true ∧ mussMitteilen .bitte = false := by
  decide

/-- Befund: Name, Geburtsdatum und Adresse müssen erfasst sein. Woher sie stammen, ist gleich, solange sie verlässlich genug sind. -/
theorem spg_identitaet_studentenausweis :
    let a : Angaben := ⟨true, true, true, ja⟩
    a.festgestellt = ja ∧ { a with wohnanschrift := false }.festgestellt = nein ∧ { a with name := false }.festgestellt = nein ∧ { a with geburtsdatum := false }.festgestellt = nein ∧
    { a with verlaesslich := nein }.festgestellt = nein ∧ { a with verlaesslich := offen }.festgestellt = offen := by
  decide

end AustrianLawLean.SPG.Identitaet
