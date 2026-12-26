import AustrianLawLean.VersVG.Haftpflicht
import AustrianLawLean.VersVG.Leben

/-!
# Lebensversicherung: Kündigen, prämienfrei stellen, Rückkaufswert (§§ 165, 172 bis 176, 178 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 165 (`NOR12026602`), § 172 (`NOR12037705`), § 173 (`NOR12037706`), § 174 (`NOR40078522`, bis 2006 `NOR12037707`), § 175 (`NOR12037708`), § 176 (`NOR40244231`, 2019 bis Juli 2022 `NOR40204675`, Juli 2012 bis 2018 `NOR40138470`, 2007 bis Juni 2012 `NOR40078523`, 24. Juni bis Ende 2006 `NOR40078881`, 2005 bis 23. Juni 2006 `NOR40058546`, 1995 bis 14. Jänner 2005 `NOR12037709`), § 178 (`NOR40204676`, Juli 2012 bis 2018 `NOR40138471`, 1995 bis Juni 2012 `NOR12037710`). Einkommensteuergesetz 1988, § 108g (`NOR40263380`).

* **Kündigen:** Wer laufend Prämien zahlt, kann jederzeit zum Ende der laufenden Versicherungsperiode kündigen. Bei einer einmaligen Prämie geht das nur, wenn der Versicherer das Kapital sicher einmal zahlen muss.
* **Prämienfrei stellen** statt kündigen: Der Vertrag bleibt, aber mit kleinerer Leistung. Ist sie sehr klein, kann der Vertrag stattdessen die Auszahlung vorsehen.
* **Rückkaufswert:** Das ist der Zeitwert der Versicherung, ohne offene Prämien. Einen Abzug für den Ausstieg gibt es nur, wenn er vereinbart und angemessen ist.
* **Kosten des Abschlusses** dürfen in den ersten fünf Jahren nur anteilig zählen. Wer im ersten Jahr aufhört, muss davon nichts tragen. Der Vermittler bekommt entsprechend weniger Provision.
* **Kündigt der Versicherer,** weil die Prämie fehlt, wird der Vertrag prämienfrei. Darauf muss er in der Mahnung hinweisen.

Den Rücktritt vom Vertrag behandelt `VersVG.RuecktrittLeben`.

## Rechtsprechung

Abfrage wie in `VersVG.Leben`.

* **OGH RS0128574** (`ECLI:AT:OGH0002:2012:RS0128574`): Eine Rente gegen Einmalzahlung, die sofort beginnt, kann der Kunde nach dieser Bestimmung nicht kündigen. § 165 geht dem § 8 Abs 2 vor (**RS0128575**, `ECLI:AT:OGH0002:2012:RS0128575`).
* **OGH RS0127200** (`ECLI:AT:OGH0002:2011:RS0127200`): Bei der staatlich geförderten Zukunftsvorsorge ist die Rückforderung der Prämien »innerhalb von zumindest zehn Jahren ausgeschlossen«.
* **OGH 7 Ob 34/24m** (`ECLI:AT:OGH0002:2024:0070OB00034.24M.0522.000`): Nach zehn Jahren kann der Kunde auch einen geförderten Vertrag mit 18 Jahren Laufzeit kündigen. Zahlt er »ohne einen weiteren Hinweis monatlich«, dauert die Versicherungsperiode einen Monat.
* **OGH RS0114763** (`ECLI:AT:OGH0002:2001:RS0114763`), **RS0114764** (`ECLI:AT:OGH0002:2001:RS0114764`): Einen Teil prämienfrei zu stellen, kann der Kunde nicht verlangen, auch nicht die Rückkehr zum alten Vertrag.
* **OGH RS0121730** (`ECLI:AT:OGH0002:2007:RS0121730`): Der Abzug muss im Vertrag »ausreichend nachvollziehbar bestimmt« sein. Ein Verweis auf „tarifliche Grundsätze“ genügt nicht.
* **OGH 7 Ob 69/23g** (`ECLI:AT:OGH0002:2023:0070OB00069.23G.0628.000`), **RS0134439** (`ECLI:AT:OGH0002:2023:RS0134439`): Der Abzug muss dem Grunde und der Höhe nach gerechtfertigt sein. Das muss der Versicherer beweisen. Ein bestimmter Betrag muss nicht im Vertrag stehen.
* **OGH RS0131089** (`ECLI:AT:OGH0002:2016:RS0131089`): Fünf Jahre geringe Prämie und dann ein massiver Anstieg umgehen die Regel über die Abschlusskosten. Das ist nichtig.
* **OGH RS0125837** (`ECLI:AT:OGH0002:2010:RS0125837`): Zahlt der Kunde die Provision selbst („Nettopolizze“), galt die Kürzung nach dem Recht vor Juli 2012 nicht. Das Gesetz hat das für Vereinbarungen nach dem 1. Juli 2012 geändert.
* **OGH RS0080890** (`ECLI:AT:OGH0002:1933:RS0080890`) ist die einzige Entscheidung, die das RIS zu § 175 führt. Sie betrifft das Recht vor dem VersVG 1958.

## Befunde

* **Prämienfrei im ersten Jahr kann mehr kosten** (`versvg_rueckkauf_kosten`): Wer im ersten Jahr kündigt, trägt keine Abschlusskosten. Wer in derselben Zeit prämienfrei stellt, trägt womöglich schon einen Anteil; das ist offen.
* **Sprung nach zwölf Monaten** (`versvg_rueckkauf_kosten`): Einen Monat später zählen auf einmal 13 von 60 Teilen der Kosten.
* **Kein Rückkaufswert für jede Lebensversicherung** (`versvg_rueckkauf_anspruch`): Das Gesetz schreibt ihn nur vor, wenn der Versicherer das Kapital sicher einmal zahlen muss. Bei einer reinen Ablebensversicherung oder einer Rente entscheidet der Vertrag.
* **Beweis beim Versicherer** (`versvg_rueckkauf_abzug`): Kann er nicht zeigen, dass der Abzug angemessen ist, entfällt der ganze Abzug.

## Auslegung

* **„innerhalb des ersten Jahres“:** Das Modell zählt volle Monate; zwölf Monate gehören noch zum ersten Jahr.
* **Umwandlung im ersten Jahr:** § 176 Abs 5 Satz 3 kürzt „nach dem Verhältnis“ der Dauer, ohne die Regel für das erste Jahr zu nennen. Das Wort „Ebenso“ ließe auch die andere Lesart zu. Das Modell gibt deshalb die Grenzen an, 0 und den Anteil.
* **Erstes Jahr bei Verträgen von 2018:** Dass im ersten Jahr keine Kosten zählen, gilt seit 1. Jänner 2019, eine Übergangsregel fehlt. Endete ein Vertrag aus 2018 im Jahr 2019 im ersten Jahr, gibt das Modell die Grenzen an.
* **Hinweis in der Mahnung:** § 175 Abs 3 nennt keine Folge. Das Modell folgt § 39 Abs 1, wonach eine Fristsetzung ohne die vorgeschriebenen Angaben unwirksam ist.
* **Schriftform für die Kündigung:** Für Vereinbarungen vor Juli 2012 durfte der Vertrag sie immer verlangen, seither nur unter den Voraussetzungen von `Form.schriftformKlausel`. Am 1. Juli 2012 selbst ist es `offen`.
* **Bestimmter Abzug:** Dass ein Prozentsatz im Vertrag genügt, folgert das Modell aus 7 Ob 69/23g.
* **Bindung bis zur Pension:** Wer die geförderte Zukunftsvorsorge mit 50 oder später beantragt hat, konnte sich bis zum Beginn der gesetzlichen Alterspension binden (§ 108g Abs 1 Z 3 EStG). Dann nützen auch zehn Jahre nichts. Beginnt die Pension früher, bleibt eine Auszahlung in den ersten zehn Jahren ausgeschlossen (lit b); das Modell rechnet so.
* **Die Regeln über die Abschlusskosten** gelten nur für Lebensversicherungen, die Kapital bilden; `anteil` setzt das voraus.
* **Beträge** in Cent, Anteile abgerundet.

## Zeitlicher Bereich

§ 165 gilt seit 6. April 1959. §§ 172 bis 176 in dieser Form gelten für Verträge ab 1995 (§ 191b Abs 2); für ältere kein Ergebnis. Die Aufteilung der Abschlusskosten und der Provision gilt für Verträge ab 2007 (§ 191c Abs 8). Nicht eingetragene Vermittler: seit 15. Jänner 2005 (§ 191c Abs 7), beim Rückkaufswert und bei der Umwandlung.

## Nicht modelliert

* Der Zeitwert und die prämienfreie Leistung selbst: Das ist Versicherungsmathematik, die Werte sind Eingaben.
* Verträge vor 1995: Prämienreserve und genehmigte Abzüge.
* Fondsgebundene Verträge, soweit sie anders rechnen, und die Gewinnbeteiligung.
* § 172 im Einzelnen: Wie eine Prämie steigen darf, steht in § 178f (`VersVG.KrankenAnpassung`).
* Steuern bei früher Auflösung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 165, 172 bis 176, 178 VersVG, § 108g EStG (Lebensversicherung: Kündigung, prämienfreie Versicherung, Rückkaufswert, Abzug, Abschlusskosten, Provision), OGH RS0128574, RS0127200, 7 Ob 34/24m, RS0121730, RS0134439, RS0125837 | `versvg_rueckkauf_kuendigung`, `versvg_rueckkauf_zukunftsvorsorge`, `versvg_rueckkauf_form`, `versvg_rueckkauf_anspruch`, `versvg_rueckkauf_abzug`, `versvg_rueckkauf_kosten`, `versvg_rueckkauf_provision`, `versvg_rueckkauf_netto`, `versvg_rueckkauf_praemienfrei`, `versvg_rueckkauf_verzug`, `versvg_rueckkauf_praemienerhoehung`

namespace AustrianLawLean.VersVG.Rueckkauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Formgebot schriftformKlausel)
open AustrianLawLean.VersVG.Haftpflicht (Betrag)

/-! ## Kündigen -/

/-- **§ 165:** Kann der Kunde ordentlich kündigen? `laufend`: Er muss noch laufend Prämien zahlen; `sicher`: Kapitalversicherung für den Todesfall, bei der der Versicherer das Kapital sicher einmal zahlen muss, etwa bei Tod oder spätestens mit 65.

* @key p165/abs1/satz1
* @key p165/abs2/satz1 -/
def kuendbar (laufend sicher : Bool) : Bool := laufend || sicher

/-- **§ 165 Abs 1:** Zu welchem Tag wirkt die Kündigung? `ende`: letzter Tag der Versicherungsperiode, die läuft; `naechstes`: letzter Tag der folgenden. Es zählt, wann sie beim Versicherer ankommt. -/
def wirktZum (zugang ende naechstes : Datum) : Datum := if Datum.le zugang ende then ende else naechstes

/-- Wozu sich der Kunde bei der geförderten Zukunftsvorsorge verpflichtet hat. -/
inductive Bindung where
  /-- So viele Jahre ab dem ersten Beitrag, mindestens zehn (§ 108g Abs 1 Z 2 EStG). -/
  | jahre (n : Nat)
  /-- Bis zur gesetzlichen Alterspension; wählbar, wenn er beim Antrag schon 50 war (Z 3). `pension`: Tag, ab dem er sie bezieht, `none`: noch nicht. -/
  | bisPension (pension : Option Datum)
  deriving DecidableEq, Repr

/-- **OGH RS0127200, 7 Ob 34/24m, § 108g Abs 1 Z 2, 3 EStG:** Kann der Kunde bei der geförderten Zukunftsvorsorge an diesem Tag noch keine Auszahlung verlangen? `erster`: Tag, an dem er den ersten Beitrag gezahlt hat. Mehr als zehn vereinbarte Jahre binden ihn nicht. Weniger als zehn sind nicht erlaubt: kein Ergebnis. -/
def nochGebunden (erster termin : Datum) (b : Bindung) : Option Bool :=
  let zehn := Datum.lt termin (erster.plusJahre 10)
  match b with
  | .jahre n => if n < 10 then none else some zehn
  | .bisPension p => some (zehn || p.all fun t => Datum.lt termin t)

/-- **§ 178 Abs 1 Satz 2:** Darf der Vertrag für die Kündigung diese Form verlangen? `gerechtfertigt`, `gesondert` wie bei `Form.schriftformKlausel`.

* @key p178/abs1/satz2 -/
def formKlausel (vereinbart : Datum) (f : Formgebot) (elektronisch gerechtfertigt : Wertung) (gesondert : Bool) : Wertung :=
  if f = .schriftform then (schriftformKlausel vereinbart elektronisch gerechtfertigt gesondert .bestandOderInhalt).getD .ja else .ja

/-! ## Rückkaufswert -/

/-- Wodurch der Vertrag endet oder der Versicherer frei wird. -/
inductive Ende where
  /-- Kündigung durch den Kunden oder den Versicherer, außer wegen offener Prämien. -/
  | kuendigung
  /-- Kündigung des Versicherers wegen offener Prämien (§ 39): Der Vertrag wird prämienfrei (`umwandlung`). -/
  | kuendigungPraemienverzug
  /-- Rücktritt des Versicherers, etwa wegen falscher Angaben. -/
  | ruecktrittVersicherer
  /-- Rücktritt des Kunden nach § 5c oder nach den alten §§ 5b und 165a. -/
  | ruecktrittKunde
  /-- Anfechtung, etwa wegen arglistiger Täuschung. -/
  | anfechtung
  /-- Der Versicherungsfall ist eingetreten, aber der Versicherer ist frei, etwa nach einer Selbsttötung. -/
  | versichererFrei
  /-- Der Kunde hat den Versicherten getötet (§ 170 Abs 1). -/
  | toetung
  deriving DecidableEq, Repr

/-- **§ 176 Abs 1, 1a, 2:** Muss der Versicherer nach dem Gesetz den Rückkaufswert zahlen? `sicher` wie bei `kuendbar`. Nach einem Rücktritt des Kunden gibt es stattdessen die Prämien zurück (`VersVG.RuecktrittLeben`); für die alten §§ 5b und 165a sagt das § 191c Abs 24, wenn der Rücktritt nach 2018 erklärt wurde, für frühere Rücktritte nach § 165a folgt es aus OGH 7 Ob 10/20a.

* @key p176/abs1/satz1
* @key p176/abs1a/satz1
* @key p176/abs2/satz1
* @key p176/abs2/satz2 -/
def rueckkaufswertGebuehrt (sicher : Bool) (e : Ende) : Bool := sicher && e ≠ .kuendigungPraemienverzug && e ≠ .ruecktrittKunde && e ≠ .toetung

/-- Der Abzug, den der Versicherer machen will. -/
structure Abzug where
  /-- Er steht im Vertrag. -/
  vereinbart : Bool
  /-- Seine Höhe lässt sich dort nachvollziehen; ein Prozentsatz genügt (Folgerung). -/
  bestimmt : Bool
  /-- Er ist nach Grund und Höhe gerechtfertigt. Kann der Versicherer das nicht beweisen: `nein`. -/
  angemessen : Wertung
  deriving DecidableEq, Repr

/-- **§ 173 Abs 3, § 176 Abs 4:** Darf der Versicherer abziehen?

* @key p173/abs3/satz1
* @key p176/abs4/satz1 -/
def abzugErlaubt (a : Abzug) : Wertung := (Wertung.ofBool (a.vereinbart && a.bestimmt)).und a.angemessen

/-- **§ 173 Abs 2 Satz 2, § 176 Abs 3:** Was bleibt vom Zeitwert, wenn man offene Prämien und einen erlaubten Abzug abzieht? Das wird ausgezahlt oder ist die Grundlage der prämienfreien Leistung. Vertrag vor 1995: kein Ergebnis.

* @key p173/abs2/satz2
* @key p176/abs3/satz1
* @key p176/abs3/satz2 -/
def wert (vertrag : Datum) (zeitwert offenePraemien abzug : Nat) (a : Abzug) : Option Betrag :=
  let voll := zeitwert - offenePraemien
  if Datum.lt vertrag ⟨1995, 1, 1⟩ then none
  else some (match abzugErlaubt a with
    | .ja => .fest (voll - abzug)
    | .nein => .fest voll
    | .offen => .lesarten (voll - abzug) voll)

/-! ## Abschlusskosten und Provision -/

/-- Wie der Vertrag aufhört. -/
inductive Ausstieg where
  /-- Er endet. -/
  | ende
  /-- Er wird prämienfrei. -/
  | praemienfrei
  deriving DecidableEq, Repr

/-- **§ 176 Abs 5, 6:** Welcher Teil eines einmaligen Betrags bei einer Lebensversicherung, die Kapital bildet, höchstens zählt. `monate`: so lange lief der Vertrag oder wurden Prämien gezahlt; `dauer`: vereinbarte Dauer in Monaten. Vertrag vor 2007 oder Dauer null: kein Ergebnis.

* @key p176/abs5/satz1
* @key p176/abs5/satz2
* @key p176/abs5/satz3
* @key p176/abs6/satz1
* @key p176/abs6/satz2 -/
def anteil (vertrag : Datum) (betrag monate dauer : Nat) (a : Ausstieg) : Option Betrag :=
  let n := min 60 dauer
  let t := betrag * min monate n / n
  if Datum.lt vertrag ⟨2007, 1, 1⟩ || dauer = 0 then none
  else some (if 12 < monate || Datum.lt (vertrag.plusMonate monate) ⟨2019, 1, 1⟩ then .fest t
    else if a = .ende && Datum.le ⟨2019, 1, 1⟩ vertrag then .fest 0
    else .lesarten 0 t)

/-- **§ 176 Abs 2a, 2b:** Abschlusskosten ohne die Provision, wenn der Vermittler beim Abschluss nicht im Register stand. `kosten` enthält `provision`. Gilt für den Rückkaufswert und die Umwandlung. Vor dem 15. Jänner 2005: kein Ergebnis.

* @key p176/abs2a/satz1
* @key p176/abs2b/satz1 -/
def zaehlendeKosten (tag : Datum) (kosten provision : Nat) (eingetragen : Bool) : Option Nat :=
  if Datum.lt tag ⟨2005, 1, 15⟩ then none
  else some (if eingetragen then kosten else kosten - provision)

/-- **§ 176 Abs 6 Satz 5 mit OGH RS0125837:** Provision, die dem Vermittler nach einem frühen Ende bleibt. `vomKunden`: Der Kunde zahlt sie selbst; `vereinbart`: Tag dieser Vereinbarung.

* @key p176/abs6/satz5 -/
def provision (vertrag : Datum) (vomKunden : Bool) (vereinbart : Datum) (betrag monate dauer : Nat) (a : Ausstieg) : Option Betrag :=
  (anteil vertrag betrag monate dauer a).map fun t =>
    if !vomKunden || Datum.lt ⟨2012, 7, 1⟩ vereinbart then t
    else if Datum.lt vereinbart ⟨2012, 7, 1⟩ then .fest betrag
    else match t with
      | .fest x | .offen x _ => .lesarten x betrag

/-- **§ 176 Abs 6 Satz 3, 4:** Was der Vermittler zurückzahlen muss. Eine Vereinbarung, nach der er mehr behalten darf, hilft ihm nicht.

* @key p176/abs6/satz3
* @key p176/abs6/satz4 -/
def zurueck (erhalten : Nat) : Betrag → Betrag
  | .fest p => .fest (erhalten - p)
  | .offen a b => .lesarten (erhalten - b) (erhalten - a)

/-! ## Prämienfrei -/

/-- Was der Kunde nach der Umwandlung hat. -/
inductive Danach where
  /-- Eine Versicherung ohne weitere Prämien mit dieser Leistung. -/
  | praemienfrei (leistung : Nat)
  /-- Statt der Umwandlung wird der Rückkaufswert ausgezahlt. -/
  | rueckkaufswert
  deriving DecidableEq, Repr

/-- **§§ 173, 174, 175 Abs 1:** Folge, wenn der Kunde die Umwandlung verlangt oder der Versicherer wegen offener Prämien kündigt. `leistung`: neue Leistung; `grenze`: Mindestbetrag nach dem Vertrag, richtig festgesetzt nach § 174 Satz 2. Vertrag vor 1995: kein Ergebnis.

* @key p173/abs1/satz1
* @key p173/abs2/satz1
* @key p174/t1/satz1
* @key p174/t1/satz2
* @key p175/abs1/satz1
* @key p175/abs1/satz2 -/
def umwandlung (vertrag : Datum) (leistung : Nat) (grenze : Option Nat) : Option Danach :=
  if Datum.lt vertrag ⟨1995, 1, 1⟩ then none
  else some (if grenze.any (leistung < ·) then .rueckkaufswert else .praemienfrei leistung)

/-- **§ 175 Abs 2:** Was der Versicherer zahlt, wenn der Versicherungsfall nach der Mahnfrist eintritt und die Prämie noch offen ist. `frei`: Er wäre nach § 39 Abs 2 frei (`Praemienverzug.leistungsfreiFolge`).

* @key p175/abs2/satz1 -/
def leistungNachMahnfrist (frei : Bool) (voll praemienfrei : Nat) : Nat := if frei then praemienfrei else voll

/-- **§ 175 Abs 3:** Wirkt die Mahnung? `sonst`: Sie erfüllt § 39 Abs 1 (`Praemienverzug.Fristbestimmung.wirksam`); `hinweis`: Sie sagt, dass der Vertrag prämienfrei wird.

* @key p175/abs3/satz1 -/
def mahnungWirksam (sonst : Wertung) (hinweis : Bool) : Wertung := sonst.und (Wertung.ofBool hinweis)

/-- **§ 172:** Darf sich der Versicherer im Vertrag vorbehalten, die Prämie zu erhöhen? `ungewiss`: Es ist ungewiss, ob und wann der Versicherungsfall eintritt, etwa bei Berufsunfähigkeit; `dauerhaft`, `unvorhersehbar`: Der Bedarf an Leistungen hat sich so geändert. Dazu kommen die Regeln des § 178f.

* @key p172/t1/satz1 -/
def erhoehungVorbehalten (ungewiss dauerhaft unvorhersehbar : Bool) : Bool := ungewiss && dauerhaft && unvorhersehbar

/-! ## Sätze -/

/-- **Kündigen:** immer bei laufenden Prämien. Bei einer Einmalzahlung nur, wenn das Kapital sicher fällig wird, nicht bei einer Sofortrente. Monatsprämie: Kündigung am 6. Oktober wirkt zum 31. Oktober. -/
theorem versvg_rueckkauf_kuendigung :
    kuendbar true false = true ∧ kuendbar false true = true ∧ kuendbar false false = false ∧
    wirktZum ⟨2026, 10, 6⟩ ⟨2026, 10, 31⟩ ⟨2026, 11, 30⟩ = ⟨2026, 10, 31⟩ ∧ wirktZum ⟨2026, 10, 31⟩ ⟨2026, 10, 31⟩ ⟨2026, 11, 30⟩ = ⟨2026, 10, 31⟩ ∧
    wirktZum ⟨2026, 11, 2⟩ ⟨2026, 10, 31⟩ ⟨2026, 11, 30⟩ = ⟨2026, 11, 30⟩ := by decide

/-- **Geförderte Zukunftsvorsorge:** zehn Jahre gebunden, auch wenn der Vertrag fünfzehn verlangt. Wer sich mit 50 oder später bis zur Pension gebunden hat, muss bis dahin warten. -/
theorem versvg_rueckkauf_zukunftsvorsorge :
    let e : Datum := ⟨2016, 10, 4⟩
    nochGebunden e ⟨2026, 10, 3⟩ (.jahre 10) = some true ∧ nochGebunden e ⟨2026, 10, 4⟩ (.jahre 10) = some false ∧ nochGebunden e ⟨2026, 10, 31⟩ (.jahre 15) = some false ∧
    nochGebunden e ⟨2026, 10, 31⟩ (.jahre 9) = none ∧ nochGebunden e ⟨2028, 10, 31⟩ (.bisPension none) = some true ∧ nochGebunden e ⟨2028, 10, 31⟩ (.bisPension (some ⟨2028, 11, 1⟩)) = some true ∧
    nochGebunden e ⟨2028, 11, 1⟩ (.bisPension (some ⟨2028, 11, 1⟩)) = some false ∧ nochGebunden e ⟨2026, 10, 3⟩ (.bisPension (some ⟨2024, 1, 1⟩)) = some true := by decide

/-- **Form der Kündigung:** Text darf der Vertrag immer verlangen. Eine Unterschrift nur mit gutem Grund und gesonderter Zustimmung. -/
theorem versvg_rueckkauf_form :
    let v : Datum := ⟨2020, 3, 3⟩
    formKlausel v .geschrieben .ja .nein false = .ja ∧ formKlausel v .schriftform .ja .ja true = .ja ∧ formKlausel v .schriftform .ja .ja false = .nein ∧
    formKlausel v .schriftform .nein .nein true = .nein ∧ formKlausel ⟨2012, 6, 30⟩ .schriftform .ja .nein false = .ja ∧ formKlausel ⟨2012, 7, 1⟩ .schriftform .ja .nein false = .offen := by decide

/-- **Wann der Rückkaufswert zusteht:** auch nach einer Täuschung oder Selbsttötung. Nicht, wenn der Kunde den Versicherten getötet hat. Kündigt der Versicherer wegen offener Prämien, wird der Vertrag prämienfrei. Bei einer reinen Ablebensversicherung schreibt ihn das Gesetz nicht vor. -/
theorem versvg_rueckkauf_anspruch :
    rueckkaufswertGebuehrt true .kuendigung = true ∧ rueckkaufswertGebuehrt true .ruecktrittVersicherer = true ∧ rueckkaufswertGebuehrt true .anfechtung = true ∧
    rueckkaufswertGebuehrt true .versichererFrei = true ∧ rueckkaufswertGebuehrt true .toetung = false ∧ rueckkaufswertGebuehrt true .ruecktrittKunde = false ∧
    rueckkaufswertGebuehrt true .kuendigungPraemienverzug = false ∧ rueckkaufswertGebuehrt false .kuendigung = false := by decide

/-- **Zeitwert 20.000 Euro, offene Prämien 300, Abzug 1.000:** 18.700 Euro, wenn der Abzug erlaubt ist, sonst 19.700. -/
theorem versvg_rueckkauf_abzug :
    let v : Datum := ⟨2015, 5, 5⟩
    wert v 2000000 30000 100000 ⟨true, true, .ja⟩ = some (.fest 1870000) ∧ wert v 2000000 30000 100000 ⟨true, true, .nein⟩ = some (.fest 1970000) ∧
    wert v 2000000 30000 100000 ⟨true, false, .ja⟩ = some (.fest 1970000) ∧ wert v 2000000 30000 100000 ⟨false, true, .ja⟩ = some (.fest 1970000) ∧
    wert v 2000000 30000 100000 ⟨true, true, .offen⟩ = some (.offen 1870000 1970000) ∧ wert ⟨1995, 1, 1⟩ 2000000 0 0 ⟨false, false, .nein⟩ = some (.fest 2000000) ∧
    wert ⟨1994, 12, 31⟩ 2000000 0 0 ⟨false, false, .nein⟩ = none := by decide

/-- **Abschlusskosten 1.200 Euro:** nach zwei Jahren zählen höchstens 480, nach zwölf Monaten nichts, nach 13 Monaten 260, ab fünf Jahren alles. Bei der Umwandlung im ersten Jahr sind es je nach Lesart 0 oder der Anteil. Stand der Vermittler nicht im Register, zählt seine Provision nicht. -/
theorem versvg_rueckkauf_kosten :
    let v : Datum := ⟨2024, 3, 1⟩
    anteil v 120000 24 360 .ende = some (.fest 48000) ∧ anteil v 120000 12 360 .ende = some (.fest 0) ∧ anteil v 120000 13 360 .ende = some (.fest 26000) ∧
    anteil v 120000 60 360 .ende = some (.fest 120000) ∧ anteil v 120000 90 360 .ende = some (.fest 120000) ∧ anteil v 120000 24 48 .ende = some (.fest 60000) ∧
    anteil v 120000 6 360 .praemienfrei = some (.offen 0 12000) ∧ anteil v 120000 24 360 .praemienfrei = some (.fest 48000) ∧
    anteil ⟨2018, 3, 1⟩ 120000 9 360 .ende = some (.fest 18000) ∧ anteil ⟨2018, 3, 1⟩ 120000 10 360 .ende = some (.offen 0 20000) ∧ anteil ⟨2019, 1, 1⟩ 120000 6 360 .ende = some (.fest 0) ∧
    anteil ⟨2018, 10, 31⟩ 120000 2 360 .ende = some (.fest 4000) ∧ anteil ⟨2018, 12, 31⟩ 120000 6 360 .ende = some (.offen 0 12000) ∧
    anteil ⟨2007, 1, 1⟩ 120000 6 360 .ende = some (.fest 12000) ∧ anteil ⟨2006, 12, 31⟩ 120000 6 360 .ende = none ∧
    anteil v 120000 6 0 .ende = none ∧ zaehlendeKosten v 120000 90000 true = some 120000 ∧ zaehlendeKosten v 120000 90000 false = some 30000 ∧
    zaehlendeKosten ⟨2005, 1, 15⟩ 120000 90000 false = some 30000 ∧ zaehlendeKosten ⟨2005, 1, 14⟩ 120000 90000 false = none := by decide

/-- **Provision 3.000 Euro, Ende nach 20 Monaten:** Dem Vermittler bleiben 1.000, er zahlt 2.000 zurück. Im ersten Jahr bleibt ihm nichts. -/
theorem versvg_rueckkauf_provision :
    let v : Datum := ⟨2024, 3, 1⟩
    provision v false v 300000 20 360 .ende = some (.fest 100000) ∧ zurueck 300000 (.fest 100000) = .fest 200000 ∧ provision v false v 300000 8 360 .ende = some (.fest 0) ∧
    zurueck 300000 (.offen 10000 40000) = .offen 260000 290000 := by decide

/-- **Zahlt der Kunde die Provision selbst,** wird sie seit Juli 2012 ebenso gekürzt, davor nicht. -/
theorem versvg_rueckkauf_netto :
    provision ⟨2012, 7, 2⟩ true ⟨2012, 7, 2⟩ 300000 20 360 .ende = some (.fest 100000) ∧ provision ⟨2012, 6, 30⟩ true ⟨2012, 6, 30⟩ 300000 20 360 .ende = some (.fest 300000) ∧
    provision ⟨2012, 7, 1⟩ true ⟨2012, 7, 1⟩ 300000 20 360 .ende = some (.offen 100000 300000) ∧ provision ⟨2012, 6, 29⟩ false ⟨2012, 6, 29⟩ 300000 20 360 .ende = some (.fest 100000) := by decide

/-- **Prämienfrei:** Aus 50.000 Euro werden zum Beispiel 14.000. Liegt das unter dem Mindestbetrag aus dem Vertrag, wird ausgezahlt. -/
theorem versvg_rueckkauf_praemienfrei :
    umwandlung ⟨2015, 5, 5⟩ 1400000 none = some (.praemienfrei 1400000) ∧ umwandlung ⟨2015, 5, 5⟩ 1400000 (some 1400000) = some (.praemienfrei 1400000) ∧
    umwandlung ⟨2015, 5, 5⟩ 1400000 (some 1500000) = some .rueckkaufswert ∧ umwandlung ⟨1995, 1, 1⟩ 1400000 none = some (.praemienfrei 1400000) ∧ umwandlung ⟨1994, 12, 31⟩ 1400000 none = none := by decide

/-- **Prämie nicht gezahlt:** Stirbt der Versicherte nach der Mahnfrist, gibt es noch die kleinere prämienfreie Leistung. Ohne Hinweis darauf wirkt die Mahnung nicht. -/
theorem versvg_rueckkauf_verzug :
    leistungNachMahnfrist true 5000000 1400000 = 1400000 ∧ leistungNachMahnfrist false 5000000 1400000 = 5000000 ∧
    mahnungWirksam .ja true = .ja ∧ mahnungWirksam .ja false = .nein ∧ mahnungWirksam .nein true = .nein := by decide

/-- **Höhere Prämie:** Vorbehalten darf sie sich der Versicherer nur für ungewisse Risiken und dauerhafte, unvorhersehbare Änderungen. -/
theorem versvg_rueckkauf_praemienerhoehung :
    erhoehungVorbehalten true true true = true ∧ erhoehungVorbehalten false true true = false ∧ erhoehungVorbehalten true false true = false ∧ erhoehungVorbehalten true true false = false := by decide

end AustrianLawLean.VersVG.Rueckkauf
