import AustrianLawLean.VersVG.Leben

/-!
# Private Krankenversicherung (§§ 178a bis 178e, 178i bis 178l, 178n VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 178a (`NOR12037711`), § 178b (`NOR40078524`, bis November 2007 `NOR12037712`), § 178c (`NOR40138472`, September 1996 bis Juni 2012 `NOR12038777`, bis August 1996 `NOR12037713`), § 178d (`NOR12037714`), § 178e (`NOR12037715`), § 178i (`NOR12037719`), § 178j (`NOR12037720`), § 178k (`NOR12037721`), § 178l (`NOR12037722`), § 178n (`NOR40078525`, bis November 2007 `NOR12037724`).

* **Auf Lebenszeit:** Der Versicherer darf eine Krankenversicherung nicht ordentlich kündigen. Ausnahmen: Gruppenverträge und die Versicherung für Verdienstausfall. Bei Prämienrückstand oder anderen wichtigen Gründen kann er kündigen.
* **Behandlung:** Bezahlt wird, was medizinisch notwendig ist. Den Umfang regelt der Vertrag.
* **Wartezeit:** allgemein höchstens drei Monate, für Zähne und Psychotherapie acht, für eine Entbindung neun, für Pflege drei Jahre. Wer beweist, dass die Krankheit erst nach dem Abschluss erkennbar wurde, bekommt die Leistung trotzdem.
* **Neugeborene:** Wer voll privat versichert ist, kann das Kind binnen zwei Monaten ab der Geburt ohne Wartezeit mitversichern.
* **Falsche Angaben beim Abschluss:** Nach drei Jahren kann der Versicherer deswegen nicht mehr aussteigen, außer bei Arglist.
* **Tod des Kunden oder Kündigung:** Die Mitversicherten können binnen zwei Monaten selbst weitermachen.

Höhere Prämien und Gruppenverträge: `VersVG.KrankenAnpassung`.

## Rechtsprechung

Abfrage wie in `VersVG.Leben`.

* **OGH RS0130378** (`ECLI:AT:OGH0002:2015:RS0130378`): Ob eine Behandlung notwendig ist, zählt aus der Sicht vor der Behandlung: ob sie nach dem Befund »geeignet erschien«. Ob sie geholfen hat, ist egal.
* **OGH RS0134231** (`ECLI:AT:OGH0002:2023:RS0134231`), **RS0134232** (`ECLI:AT:OGH0002:2023:RS0134232`): Was versichert ist, kann der Vertrag weitgehend frei regeln. Krankheit ist ein »anormaler körperlicher oder geistiger Zustand« mit einer nicht ganz unerheblichen Störung.
* **OGH RS0135528** (`ECLI:AT:OGH0002:2025:RS0135528`): Eine Klausel, die eine Geschlechtsumwandlung auch dann ausschließt, wenn sie medizinisch notwendig ist, diskriminiert und ist unzulässig (§ 1c VersVG).
* **OGH 7 Ob 131/25b** (`ECLI:AT:OGH0002:2026:0070OB00131.25B.0225.000`): Ausschlüsse müssen »von vorne herein klar abgrenzbar« sein, weil der Vertrag lebenslang läuft.
* **OGH 7 Ob 130/13p** (`ECLI:AT:OGH0002:2013:0070OB00130.13P.1016.000`): Das Recht für Neugeborene gilt nicht, wenn nur eine Zusatzversicherung zur gesetzlichen Krankenversicherung besteht.
* **OGH 7 Ob 119/17a** (`ECLI:AT:OGH0002:2019:E119773`): § 178k entspricht dem § 163 für die Lebensversicherung. Trat der Versicherungsfall erst nach den drei Jahren ein, muss der Versicherer trotz der falschen Angabe zahlen, außer bei Arglist.
* **OGH RS0125797** (`ECLI:AT:OGH0002:2010:RS0125797`): Sagt der Versicherer einem Spital die Kosten für eine bestimmte Behandlung zu, ist das keine Zusage nach § 178c.
* **OGH 7 Ob 107/23w** (`ECLI:AT:OGH0002:2023:0070OB00107.23W.0830.000`): Dass der Versicherer eine Versicherung für Verdienstausfall kündigen darf, steht in § 178i Abs 2. Die Entscheidung erwähnt es nur (Rz 18). Ob die Klausel im Fall so ein Kündigungsrecht war, ließ sie offen (Rz 27).

## Befunde

* **Wer schon drei Jahre versichert ist, ist vor alten Fehlern sicher** (`versvg_kranken_falsche_angaben`): Nur wer den Versicherer arglistig getäuscht hat, kann den Vertrag noch verlieren.
* **Zusatzversicherte Eltern** (`versvg_kranken_kind`): Für ihr Kind gibt es keinen Anspruch auf Aufnahme. Der Versicherer darf es ablehnen oder Krankheiten ausschließen.
* **Absicht des Kunden schadet den anderen nicht** (`versvg_kranken_vorsatz`): Verletzt der Kunde absichtlich ein mitversichertes Familienmitglied, zahlt der Versicherer diesem und holt sich das Geld beim Kunden.
* **Kein Schutz im Kern** (`versvg_kranken_klausel`): Was als Heilbehandlung bezahlt wird, darf der Vertrag einschränken. Wartezeit, Kündigung und die drei Jahre nicht.

## Auslegung

* **Widerruf vor dem erlaubten Termin:** Das Gesetz sagt nicht, ob ein zu früher Widerruf später wirksam wird. Das Modell gibt für Behandlungen ab dem erlaubten Termin `offen` aus.
* **Behandlung am letzten Tag der drei Wochen** ist noch gedeckt. Ein Aufenthalt im Krankenhaus, der bis dahin begonnen hat, ist es bis zu seinem Ende, eine andere Behandlung nur, soweit sie bis dahin stattfindet. Die Frist läuft ab dem Zugang des Widerrufs.
* **Ende der Wartezeit:** Der letzte Tag gehört noch dazu. Ein freier Tag verschiebt sie nicht, weil in ihr nichts zu erklären ist.
* **Kündigung im Gruppenvertrag:** § 178j schließt nur die Kündigung aus wichtigem Grund aus. Nach einer ordentlichen Kündigung können die Versicherten den Vertrag fortsetzen.
* **Zwei Monate** in § 178e und § 178j: Es zählt der Tag, an dem die Erklärung beim Versicherer ankommt. Endet die Frist an einem freien Tag, gilt der nächste Werktag.

## Zeitlicher Bereich

Seit 1. September 1994. Wartezeiten, Neugeborene, Lebenszeit und die drei Jahre gelten nur für Verträge ab diesem Tag (§ 191b Abs 2 Z 1), das Verbot der Kündigung auch für ältere, bei Zahnversicherungen erst für Verträge ab 1995. Zusagen nach § 178c: ab 1. September 1994. Gleiche Prämien trotz Schwangerschaft: Verträge ab 1. Dezember 2007 (§ 191c Abs 9).

## Nicht modelliert

* Ob eine Behandlung notwendig ist und was der Tarif umfasst: Eingaben.
* @nicht-modelliert p178a/abs1: Man kann sich selbst oder jemand anderen versichern.
* @nicht-modelliert p178a/abs2/satz3: Im Übrigen gelten die Regeln der Versicherung für fremde Rechnung (`VersVG.FremdeRechnung`).
* @nicht-modelliert p178a/abs3: Verweise auf die Schadensversicherung; Regeln zur Gefahrerhöhung gelten nicht.
* @nicht-modelliert p178e/t1/satz2: Das Kind ist im gleichen Umfang versichert wie der Kunde.
* @nicht-modelliert p178e/t1/satz3: Bei erhöhtem Risiko darf der Versicherer einen angemessenen Zuschlag verlangen.
* @nicht-modelliert p178i/abs3: Kündigung aus wichtigem Grund: `VersVG.Praemienverzug`, `VersVG.Obliegenheit`, `VersVG.Praemie`.
* Gleiche Prämien für Frauen und Männer insgesamt und das Verbot der Benachteiligung bei Behinderung (§§ 1c, 1d).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 178a bis 178e, 178i bis 178l, 178n VersVG (private Krankenversicherung: Leistungen, Kostendeckungszusage, Wartezeit, Neugeborene, Kündigung, Fortsetzung, falsche Angaben, Vorsatz), OGH RS0130378, RS0134231, 7 Ob 119/17a, 7 Ob 130/13p | `versvg_kranken_direkt`, `versvg_kranken_leistung`, `versvg_kranken_schwangerschaft`, `versvg_kranken_zusage`, `versvg_kranken_wartezeit`, `versvg_kranken_kind`, `versvg_kranken_kuendigung`, `versvg_kranken_fortsetzung`, `versvg_kranken_falsche_angaben`, `versvg_kranken_vorsatz`, `versvg_kranken_klausel`

namespace AustrianLawLean.VersVG.Kranken

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe formSeit2012)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich)
open AustrianLawLean.VersVG.Praemienverzug (tageNach)

/-! ## Leistungen -/

/-- Arten der Krankenversicherung. -/
inductive Zweig where
  /-- Krankheitskosten: Behandlung. -/
  | kosten
  /-- Betrag für jeden Tag im Krankenhaus. -/
  | tagegeld
  /-- Krankengeld für den Verdienstausfall. -/
  | krankengeld
  /-- Pflege, als Ersatz der Kosten oder als Tagegeld. -/
  | pflege
  deriving DecidableEq, Repr

/-- **§ 178a Abs 2:** Kann ein Mitversicherter selbst vom Versicherer Geld verlangen? `ausgeschlossen`: Der Vertrag schließt das aus; `nachteilKunde`: Die Leistung soll Nachteile des Kunden selbst decken.

* @key p178a/abs2/satz1
* @key p178a/abs2/satz2 -/
def direktanspruch (z : Zweig) (ausgeschlossen nachteilKunde : Bool) : Bool := !(ausgeschlossen && nachteilKunde && (z = .tagegeld || z = .krankengeld))

/-- Lage des Versicherten. -/
structure Lage where
  /-- Eine Heilbehandlung ist medizinisch notwendig, beurteilt vor der Behandlung (OGH RS0130378). -/
  notwendig : Wertung
  /-- Sie ist stationär. -/
  stationaer : Bool
  /-- Er ist wegen Krankheit oder Unfall arbeitsunfähig und verdient deshalb weniger. -/
  verdienstausfall : Bool
  /-- Er ist pflegebedürftig. -/
  pflegebeduerftig : Bool
  deriving DecidableEq, Repr

/-- **§ 178b Abs 1 bis 4:** Muss der Versicherer nach dem Gesetz leisten, wenn der Vertrag nichts anderes sagt? Wie viel, sagt der Vertrag.

* @key p178b/abs1/satz1
* @key p178b/abs2/satz1
* @key p178b/abs3/satz1
* @key p178b/abs4/satz1 -/
def leistung (z : Zweig) (l : Lage) : Wertung :=
  match z with
  | .kosten => l.notwendig
  | .tagegeld => l.notwendig.und (Wertung.ofBool l.stationaer)
  | .krankengeld => Wertung.ofBool l.verdienstausfall
  | .pflege => Wertung.ofBool l.pflegebeduerftig

/-- **§ 178b Abs 5:** Darf die Prämie für Frauen höher sein, weil Schwangerschaft und Geburt Geld kosten? Seit Dezember 2007 nicht mehr.

* @key p178b/abs5/satz1 -/
def zuschlagSchwangerschaft (vertrag : Datum) : Bool := Datum.lt vertrag ⟨2007, 12, 1⟩

/-! ## Zusage der vollen Kosten (§ 178c) -/

/-- Eine allgemeine Zusage, bestimmte Leistungen zur Gänze zu bezahlen, und ihr Widerruf. -/
structure Zusage where
  /-- Tag der Zusage. -/
  tag : Datum
  /-- Tag, ab dem sie nach ihrem Text widerrufen werden kann. `none`: Sie nennt keinen. -/
  termin : Option Datum
  /-- Tag, an dem der Widerruf ankam. -/
  widerruf : Datum
  /-- In welcher Form. -/
  form : Abgabe
  deriving DecidableEq, Repr

/-- **§ 178c Abs 1 Satz 2:** Ab wann der Versicherer widerrufen darf: ab dem genannten Tag, sonst nach zwei Jahren.

* @key p178c/abs1/satz2 -/
def Zusage.widerrufbarAb (z : Zusage) : Datum := z.termin.getD (z.tag.plusJahre 2)

/-- **§ 178c Abs 2 Satz 1:** Letzter Tag, an dem die Zusage trotz Widerruf noch gilt: drei Wochen, bis August 1996 drei Monate nach dem Widerruf.

* @key p178c/abs2/satz1 -/
def Zusage.letzterTag (z : Zusage) : Datum := if Datum.lt z.widerruf ⟨1996, 9, 1⟩ then z.widerruf.plusMonate 3 else tageNach z.widerruf 21

/-- **§ 178c:** Zahlt der Versicherer eine Behandlung an diesem Tag noch zur Gänze? `stationaerSeit`: Sie gehört zu einem Aufenthalt im Krankenhaus, der an diesem Tag begonnen hat; dann zählt dieser Beginn. Zusage vor September 1994: kein Ergebnis.

* @key p178c/abs1/satz1
* @key p178c/abs2/satz2 -/
def vollGedeckt (z : Zusage) (behandlung : Datum) (stationaerSeit : Option Datum) : Option Wertung :=
  let tag := stationaerSeit.getD behandlung
  if Datum.lt z.tag ⟨1994, 9, 1⟩ then none
  else some (if Datum.le tag z.letzterTag then .ja
    else (formSeit2012 z.tag z.form).nicht.oder
      (if Datum.le z.widerrufbarAb z.widerruf then .nein else if Datum.lt tag z.widerrufbarAb then .ja else .offen))

/-! ## Wartezeit und Neugeborene -/

/-- Wofür eine Wartezeit vereinbart ist. -/
inductive Wartezeit where
  /-- Allgemein. -/
  | allgemein
  /-- Psychotherapie, Zahnbehandlung, Zahnersatz, Kieferorthopädie. -/
  | zahnOderPsychotherapie
  /-- Entbindung und was dazugehört. -/
  | entbindung
  /-- Pflege. -/
  | pflege
  deriving DecidableEq, Repr

/-- **§ 178d Abs 1:** Längste erlaubte Wartezeit in Monaten.

* @key p178d/abs1/satz1
* @key p178d/abs1/satz2 -/
def hoechstWartezeit : Wartezeit → Nat
  | .allgemein => 3
  | .zahnOderPsychotherapie => 8
  | .entbindung => 9
  | .pflege => 36

/-- **§ 178d Abs 1, 2:** Darf diese Wartezeit vereinbart werden? `bekannt`: Sie gilt nur für ein Leiden, das beide beim Abschluss kannten und das der Vertrag ausdrücklich mitversichert. Vertrag vor September 1994: kein Ergebnis.

* @key p178d/abs2/satz1 -/
def wartezeitErlaubt (vertrag : Datum) (w : Wartezeit) (monate : Nat) (bekannt : Bool) : Option Bool :=
  if Datum.lt vertrag ⟨1994, 9, 1⟩ then none else some (bekannt || decide (monate ≤ hoechstWartezeit w))

/-- **§ 178d Abs 3:** Steht die Wartezeit der Leistung nicht im Weg? `beginn`: Tag, ab dem sie läuft; `spaeterErkennbar`: Der Kunde beweist, dass die Krankheit erst nach dem Abschluss erkennbar wurde oder die Schwangerschaft erst danach begann.

* @key p178d/abs3/satz1 -/
def trotzWartezeit (beginn fall : Datum) (monate : Nat) (spaeterErkennbar : Wertung) : Wertung :=
  if Datum.lt (beginn.plusMonate monate) fall then .ja else spaeterErkennbar

/-- **§ 178e Satz 1:** Muss der Versicherer das neugeborene Kind ab der Geburt ohne Wartezeit versichern? `voll`: Der Kunde hat volle Krankheitskosten versichert, nicht nur einen Zusatz zur gesetzlichen Versicherung. Vertrag vor September 1994: kein Ergebnis.

* @key p178e/t1/satz1 -/
def kindAufnehmen (vertrag : Datum) (voll : Bool) (geburt verlangt : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt vertrag ⟨1994, 9, 1⟩ then none else some ((Wertung.ofBool voll).und (inFrist k (geburt.plusMonate 2) verlangt))

/-! ## Dauer und Ende -/

/-- **§ 178i Abs 1:** Gilt eine Befristung? `monate`: vereinbarte Dauer. Nur unter einem Jahr; sonst läuft der Vertrag auf Lebenszeit. Vertrag vor September 1994: kein Ergebnis.

* @key p178i/abs1/satz1 -/
def befristungGilt (vertrag : Datum) (monate : Nat) : Option Bool := if Datum.lt vertrag ⟨1994, 9, 1⟩ then none else some (decide (monate < 12))

/-- **§ 178i Abs 2:** Darf der Versicherer ordentlich kündigen, auch nach einem Versicherungsfall, wenn der Vertrag oder § 8 Abs 2 das sonst erlaubt? `zahn`: Zahnversicherung; vor 1995 geschlossene sind nicht geschützt.

* @key p178i/abs2/satz1 -/
def ordentlichKuendbar (vertrag : Datum) (z : Zweig) (gruppe zahn : Bool) : Bool := gruppe || z = .krankengeld || (zahn && Datum.lt vertrag ⟨1995, 1, 1⟩)

/-- Wodurch der Vertrag geendet hat. -/
inductive Ende where
  /-- Tod des Kunden. -/
  | tod
  /-- Kündigung durch den Kunden. -/
  | kuendigungKunde
  /-- Ordentliche Kündigung durch den Versicherer, wo sie erlaubt ist. -/
  | kuendigungOrdentlich
  /-- Kündigung des Versicherers aus wichtigem Grund, etwa wegen offener Prämien. -/
  | kuendigungWichtigerGrund
  /-- Rücktritt des Versicherers wegen falscher Angaben oder wegen der ersten Prämie. -/
  | ruecktrittVersicherer
  deriving DecidableEq, Repr

/-- **§ 178j:** Können die Versicherten den Vertrag nach dem Kunden fortsetzen?

* @key p178j/t1/satz1 -/
def fortsetzung (e : Ende) (ende erklaert : Datum) (k : Fristkalender := argKalender) : Wertung :=
  if e = .kuendigungWichtigerGrund || e = .ruecktrittVersicherer then .nein else inFrist k (ende.plusMonate 2) erklaert

/-- **§ 178k:** Kann der Versicherer wegen falscher Angaben beim Abschluss noch zurücktreten oder kündigen, soweit es auf die Jahre ankommt? Vertrag vor September 1994: kein Ergebnis.

* @key p178k/t1/satz1
* @key p178k/t1/satz2 -/
def nochAufloesbar (abschluss erklaert : Datum) (arglist : Wertung) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt abschluss ⟨1994, 9, 1⟩ then none else some (Leben.nochRuecktritt abschluss erklaert arglist k)

/-- **§ 178k mit OGH 7 Ob 119/17a:** Muss er trotz der falschen Angaben jedenfalls zahlen, weil der Versicherungsfall erst nach den drei Jahren eintrat? Vertrag vor September 1994: kein Ergebnis. -/
def jedenfallsLeistung (abschluss fall : Datum) (arglist : Wertung) : Option Wertung :=
  if Datum.lt abschluss ⟨1994, 9, 1⟩ then none else some (Leben.jedenfallsLeistung abschluss fall arglist)

/-! ## Vorsatz und Klauseln -/

/-- Wer die Krankheit oder den Unfall herbeigeführt hat. -/
inductive Verursacher where
  /-- Der Kranke oder Verletzte selbst. -/
  | selbst
  /-- Der Kunde, und getroffen hat es einen Mitversicherten. -/
  | kundeBeiAnderem
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- Was dann gilt. -/
inductive NachVorsatz where
  /-- Der Versicherer zahlt nichts. -/
  | versichererFrei
  /-- Er zahlt dem Mitversicherten und holt sich das Geld beim Kunden. -/
  | zahltMitRueckgriff
  /-- Er zahlt wie sonst. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- **§ 178l:** Folge einer absichtlichen Verletzung oder Erkrankung.

* @key p178l/t1/satz1
* @key p178l/t1/satz2 -/
def nachVorsatz (v : Verursacher) (vorsatz : Bool) : NachVorsatz :=
  if !vorsatz then .unveraendert
  else match v with
    | .selbst => .versichererFrei
    | .kundeBeiAnderem => .zahltMitRueckgriff
    | .andere => .unveraendert

/-- Wovon eine Klausel abweicht. -/
inductive Regel where
  /-- Von der Beschreibung der Leistungen (§ 178b Abs 1 bis 4). -/
  | leistungen
  /-- Von gleichen Prämien trotz Schwangerschaft (§ 178b Abs 5). -/
  | schwangerschaft
  /-- Vom Anspruch der Mitversicherten und den Verweisen (§ 178a Abs 2, 3). -/
  | mitversicherte
  /-- Von §§ 178c bis 178m. -/
  | uebrige
  deriving DecidableEq, Repr

/-- **§ 178n:** Kann sich der Versicherer auf die Klausel berufen? Andere Schranken, etwa für unfaire Klauseln in Geschäftsbedingungen, prüft die Funktion nicht.

* @key p178n/t1/satz1 -/
def klausel (vertrag : Datum) (r : Regel) (v : Vergleich) : Bool :=
  r = .leistungen || (r = .schwangerschaft && zuschlagSchwangerschaft vertrag) || Gefahrerhoehung.klauselHaelt v false

/-! ## Sätze -/

/-- **Mitversicherte** können ihr Geld selbst verlangen. Ausschließen darf das der Vertrag nur beim Tagegeld und Krankengeld, wenn damit Nachteile des Kunden gedeckt werden. -/
theorem versvg_kranken_direkt :
    direktanspruch .kosten true true = true ∧ direktanspruch .pflege true true = true ∧ direktanspruch .tagegeld true true = false ∧ direktanspruch .krankengeld true true = false ∧
    direktanspruch .tagegeld true false = true ∧ direktanspruch .tagegeld false true = true := by decide

/-- **Wann gezahlt wird:** Kosten bei notwendiger Behandlung, Tagegeld nur im Krankenhaus, Krankengeld bei Verdienstausfall, Pflege bei Pflegebedarf. -/
theorem versvg_kranken_leistung :
    let l : Lage := ⟨.ja, false, false, false⟩
    leistung .kosten l = .ja ∧ leistung .kosten { l with notwendig := .nein } = .nein ∧ leistung .kosten { l with notwendig := .offen } = .offen ∧
    leistung .tagegeld l = .nein ∧ leistung .tagegeld { l with stationaer := true } = .ja ∧ leistung .tagegeld { l with stationaer := true, notwendig := .nein } = .nein ∧
    leistung .krankengeld l = .nein ∧ leistung .krankengeld { l with verdienstausfall := true } = .ja ∧ leistung .pflege l = .nein ∧ leistung .pflege { l with pflegebeduerftig := true } = .ja := by decide

/-- **Schwangerschaft:** kein Aufschlag für Frauen bei Verträgen ab Dezember 2007. -/
theorem versvg_kranken_schwangerschaft : zuschlagSchwangerschaft ⟨2007, 11, 30⟩ = true ∧ zuschlagSchwangerschaft ⟨2007, 12, 1⟩ = false := by decide

/-- **Zusage der vollen Kosten** vom 3. März 2025 ohne Termin: Widerruf erst ab 3. März 2027. Er wirkt nach drei Wochen und muss in Textform kommen. Wer vorher ins Spital kam, bekommt noch alles. -/
theorem versvg_kranken_zusage :
    let z : Zusage := ⟨⟨2025, 3, 3⟩, none, ⟨2027, 3, 3⟩, .text true⟩
    z.widerrufbarAb = ⟨2027, 3, 3⟩ ∧ vollGedeckt z ⟨2027, 3, 24⟩ none = some .ja ∧ vollGedeckt z ⟨2027, 3, 25⟩ none = some .nein ∧ vollGedeckt z ⟨2027, 4, 6⟩ (some ⟨2027, 3, 24⟩) = some .ja ∧ vollGedeckt z ⟨2027, 4, 6⟩ (some ⟨2027, 3, 25⟩) = some .nein ∧ vollGedeckt { z with form := .muendlich } ⟨2027, 3, 25⟩ none = some .ja ∧
    (let frueh : Zusage := { z with widerruf := ⟨2026, 10, 6⟩ }
     vollGedeckt frueh ⟨2026, 11, 3⟩ none = some .ja ∧ vollGedeckt frueh ⟨2027, 3, 3⟩ none = some .offen ∧ vollGedeckt { frueh with termin := some ⟨2026, 10, 1⟩ } ⟨2026, 11, 3⟩ none = some .nein) ∧
    vollGedeckt ⟨⟨1994, 9, 1⟩, some ⟨1995, 1, 1⟩, ⟨1996, 8, 30⟩, .unterschrieben⟩ ⟨1996, 11, 30⟩ none = some .ja ∧ vollGedeckt ⟨⟨1994, 9, 1⟩, some ⟨1995, 1, 1⟩, ⟨1996, 9, 1⟩, .unterschrieben⟩ ⟨1996, 11, 30⟩ none = some .nein ∧
    ({ z with widerruf := ⟨1996, 8, 31⟩ } : Zusage).letzterTag = ⟨1996, 11, 30⟩ ∧
    vollGedeckt ⟨⟨1994, 8, 31⟩, none, ⟨1997, 1, 7⟩, .unterschrieben⟩ ⟨1997, 3, 4⟩ none = none := by decide +kernel

/-- **Wartezeit:** drei, acht, neun und 36 Monate sind erlaubt, mehr nur für ein bekanntes Leiden. In der Wartezeit muss der Kunde beweisen, dass die Krankheit neu ist. -/
theorem versvg_kranken_wartezeit :
    let v : Datum := ⟨2026, 10, 6⟩
    wartezeitErlaubt v .allgemein 3 false = some true ∧ wartezeitErlaubt v .allgemein 4 false = some false ∧ wartezeitErlaubt v .allgemein 12 true = some true ∧
    wartezeitErlaubt v .zahnOderPsychotherapie 8 false = some true ∧ wartezeitErlaubt v .zahnOderPsychotherapie 9 false = some false ∧ wartezeitErlaubt v .entbindung 9 false = some true ∧
    wartezeitErlaubt v .entbindung 10 false = some false ∧ wartezeitErlaubt v .pflege 36 false = some true ∧ wartezeitErlaubt v .pflege 37 false = some false ∧
    wartezeitErlaubt ⟨1994, 9, 1⟩ .allgemein 3 false = some true ∧ wartezeitErlaubt ⟨1994, 8, 31⟩ .allgemein 3 false = none ∧
    trotzWartezeit v ⟨2027, 1, 7⟩ 3 .nein = .ja ∧ trotzWartezeit v ⟨2027, 1, 6⟩ 3 .nein = .nein ∧ trotzWartezeit v ⟨2027, 1, 6⟩ 3 .ja = .ja ∧ trotzWartezeit v ⟨2027, 1, 6⟩ 3 .offen = .offen := by decide +kernel

/-- **Neugeborenes Kind,** geboren am 6. Oktober 2026: Antrag bis Montag, 7. Dezember, weil der 6. ein Sonntag ist. Mit einer bloßen Zusatzversicherung gibt es dieses Recht nicht. -/
theorem versvg_kranken_kind :
    let v : Datum := ⟨2020, 3, 3⟩
    kindAufnehmen v true ⟨2026, 10, 6⟩ ⟨2026, 12, 7⟩ = some .ja ∧ kindAufnehmen v true ⟨2026, 10, 6⟩ ⟨2026, 12, 9⟩ = some .nein ∧ kindAufnehmen v false ⟨2026, 10, 6⟩ ⟨2026, 10, 7⟩ = some .nein ∧
    kindAufnehmen ⟨1994, 9, 1⟩ true ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = some .ja ∧ kindAufnehmen ⟨1994, 8, 31⟩ true ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = none := by decide +kernel

/-- **Kündigung durch den Versicherer:** nicht bei der Versicherung der Behandlungskosten, wohl aber bei Krankengeld und Gruppen. Befristen darf er nur unter einem Jahr. -/
theorem versvg_kranken_kuendigung :
    let v : Datum := ⟨2015, 5, 5⟩
    ordentlichKuendbar v .kosten false false = false ∧ ordentlichKuendbar v .krankengeld false false = true ∧ ordentlichKuendbar v .kosten true false = true ∧
    ordentlichKuendbar v .kosten false true = false ∧ ordentlichKuendbar ⟨1994, 12, 31⟩ .kosten false true = true ∧ ordentlichKuendbar ⟨1995, 1, 1⟩ .kosten false true = false ∧ ordentlichKuendbar ⟨1994, 12, 31⟩ .kosten false false = false ∧
    befristungGilt v 11 = some true ∧ befristungGilt v 12 = some false ∧ befristungGilt ⟨1994, 9, 1⟩ 12 = some false ∧ befristungGilt ⟨1994, 8, 31⟩ 12 = none := by decide

/-- **Weitermachen:** Stirbt der Kunde am 6. Oktober 2026, können die Mitversicherten bis 7. Dezember erklären, dass sie den Vertrag fortsetzen. Nicht nach einer Kündigung wegen offener Prämien. -/
theorem versvg_kranken_fortsetzung :
    fortsetzung .tod ⟨2026, 10, 6⟩ ⟨2026, 12, 7⟩ = .ja ∧ fortsetzung .tod ⟨2026, 10, 6⟩ ⟨2026, 12, 9⟩ = .nein ∧ fortsetzung .kuendigungKunde ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = .ja ∧
    fortsetzung .kuendigungOrdentlich ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = .ja ∧ fortsetzung .kuendigungWichtigerGrund ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = .nein ∧ fortsetzung .ruecktrittVersicherer ⟨2026, 10, 6⟩ ⟨2026, 11, 3⟩ = .nein := by decide +kernel

/-- **Drei Jahre nach dem Abschluss** kann der Versicherer wegen falscher Angaben nicht mehr aussteigen, und er muss für spätere Krankheiten zahlen. Nicht bei Arglist. -/
theorem versvg_kranken_falsche_angaben :
    let v : Datum := ⟨2020, 10, 6⟩
    nochAufloesbar v ⟨2023, 10, 6⟩ .nein = some .ja ∧ nochAufloesbar v ⟨2023, 10, 7⟩ .nein = some .nein ∧ nochAufloesbar v ⟨2023, 10, 7⟩ .ja = some .ja ∧
    nochAufloesbar ⟨1994, 9, 1⟩ ⟨1997, 9, 9⟩ .nein = some .nein ∧ nochAufloesbar ⟨1994, 8, 31⟩ ⟨1997, 9, 9⟩ .nein = none ∧
    jedenfallsLeistung v ⟨2023, 10, 7⟩ .nein = some .ja ∧ jedenfallsLeistung v ⟨2023, 10, 6⟩ .nein = some .nein ∧ jedenfallsLeistung v ⟨2023, 10, 7⟩ .ja = some .nein ∧
    jedenfallsLeistung ⟨2022, 10, 4⟩ ⟨2025, 10, 6⟩ .nein = some .ja ∧
    jedenfallsLeistung ⟨1994, 9, 1⟩ ⟨1997, 9, 9⟩ .nein = some .ja ∧ jedenfallsLeistung ⟨1994, 8, 31⟩ ⟨1997, 9, 9⟩ .nein = none := by decide +kernel

/-- **Absicht:** Wer sich selbst absichtlich krank macht oder verletzt, bekommt nichts. Verletzt der Kunde ein mitversichertes Familienmitglied, zahlt der Versicherer diesem. -/
theorem versvg_kranken_vorsatz :
    nachVorsatz .selbst true = .versichererFrei ∧ nachVorsatz .kundeBeiAnderem true = .zahltMitRueckgriff ∧ nachVorsatz .andere true = .unveraendert ∧
    nachVorsatz .selbst false = .unveraendert ∧ nachVorsatz .kundeBeiAnderem false = .unveraendert := by decide

/-- **Klauseln:** Die Leistungen darf der Vertrag frei beschreiben. Von den Schutzregeln darf er nicht zum Nachteil des Kunden abweichen. -/
theorem versvg_kranken_klausel :
    let v : Datum := ⟨2015, 5, 5⟩
    klausel v .leistungen .schlechter = true ∧ klausel v .uebrige .schlechter = false ∧ klausel v .uebrige .mindestensGleich = true ∧ klausel v .mitversicherte .schlechter = false ∧
    klausel v .schwangerschaft .schlechter = false ∧ klausel ⟨2007, 11, 30⟩ .schwangerschaft .schlechter = true ∧ klausel ⟨2007, 11, 30⟩ .uebrige .schlechter = false := by decide

end AustrianLawLean.VersVG.Kranken
