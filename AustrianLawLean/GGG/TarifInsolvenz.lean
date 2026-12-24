import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifposten 5 und 6: Insolvenz, Reorganisation und Restrukturierung (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 5 Anm 1a GGG:** „Die Pauschalgebühr nach Z I lit. b ist für jeden Schriftsatz eines Gläubigers zu entrichten, der eine
  Forderungsanmeldung enthält“.
* **TP 6 Z I lit a GGG:** „15 vH der Entlohnung des Insolvenzverwalters nach §§ 82 bis 82c IO, mindestens jedoch 473 Euro“;
  lit b „7,5 vH der Entlohnung des Reorganisationsprüfers“; lit c „0,3 vH des zur Befriedigung der Gläubiger erforderlichen
  Betrags, jedoch mindestens 473 Euro … und höchstens 30.000 Euro“.
* **TP 6 Anm 3 GGG:** „Steht dem Schuldner im gesamten Schuldenregulierungsverfahren die Eigenverwaltung zu oder wurde trotz
  Entziehung der Eigenverwaltung kein Insolvenzverwalter bestellt, so ist in keiner Instanz eine Pauschalgebühr zu entrichten. In
  Schuldenregulierungsverfahren mit Insolvenzverwalter beträgt die Gebühr die Hälfte“.

## Befunde

**Befund:** Wer im Schuldenregulierungsverfahren die Eigenverwaltung hat, zahlt keine Pauschalgebühr
(`ggg32_tp6_eigenverwaltung_frei`).

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP5` beim VwGH 2 Treffer, `GGG TP6` 4 Treffer (alle im Volltext).

* VwGH 3. September 1987, 86/16/0202, zu einer alten Fassung: Jede weitere Forderungsanmeldung löst die Eingabengebühr neu aus,
  auch wenn sie denselben Vertrag betrifft. Der Aufrufer fragt `tp5` je Anmeldung.
* VwGH 15. November 2023, Ra 2023/16/0099: Die gerichtliche Bestätigung des Sanierungsplans beendet das Insolvenzverfahren im
  Sinn der TP 6 lit a.

## Nicht modelliert

* TP 6 Anm 1 zweiter Satz (das Gericht trägt dem Verwalter die Zahlung eines Restbetrags aus der Nachverteilungsmasse auf) und
  die Sätze nach Anm 6 zur Entrichtung bei Beendigung durch Schlussverteilung: Ablauf.
* TP 6 Anm 2 (Rang als Masseforderung) und die Zahlungspflicht; der Beginn der Gebührenpflicht (`Gebuehrenpflicht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifposten 5 und 6 | `ggg32_tp6_eigenverwaltung_frei`

namespace AustrianLawLean.GGG.TarifInsolvenz

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- Die Eingaben und Rechtsmittel nach TP 5. -/
inductive Tp5 where
  | eroeffnungsantrag
  /-- Forderungsanmeldung und Antrag nach § 197 Abs 2 IO; `schriftsaetze`: je Schriftsatz mit einer Anmeldung (auch Erhöhungen)
      die Zahl der Gläubiger, die eine eigene Forderung anmelden; eine gemeinschaftliche Forderung zählt einfach (Anm 1a). -/
  | anmeldung (schriftsaetze : List Nat)
  /-- § 220d Abs 4 IO im Zuge der Abstimmung über eine Zusicherung nach Art 36 Abs 5 EuInsVO: keine Gebühr. -/
  | zusicherungsAnmeldung
  | rekurs
  | revisionsrekurs
  deriving DecidableEq, Repr

/-- TP 5 Anm 2 erster Satz: Neben den Eingabengebühren nach TP 5 fallen keine weiteren Gerichtsgebühren an, außer jenen nach
    TP 6 (`nachTp6`); `gebuehr` ist die sonst geschuldete. -/
def nebenTp5 (nachTp6 : Bool) (gebuehr : Nat) : Nat := if nachTp6 then gebuehr else 0

/-- TP 5 (mit Anm 1, 1a und 2): Gläubiger von Unterhaltsforderungen minderjähriger Kinder zahlen nichts; ein Protokoll, das die
    Eingabe vertritt, wird wie die Eingabe behandelt.
    @key 10002667/art1p32/t1/satz5, art1p32/s1/satz1 -/
def tp5 (e : Tp5) (minderjaehrigenUnterhalt : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if minderjaehrigenUnterhalt then some 0
  else match e with
    | .eroeffnungsantrag => (⟨4700, 5800, 6100⟩ : Betrag).am tag
    | .anmeldung n => ((⟨2500, 3100, 3300⟩ : Betrag).am tag).map (· * n.foldl (· + ·) 0)
    | .zusicherungsAnmeldung => some 0
    | .rekurs => (⟨9400, 11600, 12300⟩ : Betrag).am tag
    | .revisionsrekurs => (⟨14100, 17300, 18300⟩ : Betrag).am tag

/-- Das Verfahren nach TP 6 Z I. -/
inductive Verfahren where
  /-- lit a: Insolvenzverfahren mit Beendigung nach Schlussverteilung, Sanierungs- oder Zahlungsplan, Abschöpfung oder
      Einverständnis; `entlohnungNetto`: Entlohnung des Verwalters ohne USt (Anm 5). -/
  | insolvenz (entlohnungNetto : Nat)
  /-- lit b: Reorganisationsverfahren, Entlohnung des Prüfers ohne USt. -/
  | reorganisation (entlohnungNetto : Nat)
  /-- lit c: Restrukturierungsverfahren, zur Befriedigung erforderlicher Betrag. -/
  | restrukturierung (erforderlich : Nat)
  deriving DecidableEq, Repr

/-- Die Gebühr nach TP 6 Z I ohne die Anmerkungen 3 und 6; Mindestbetrag 473 Euro, bei lit c höchstens 30 000 Euro.
    @key 10002667/art1p32/lita/satz1, art1p32/litb/satz1, art1p32/litc/satz1 -/
def grundgebuehr (v : Verfahren) (tag : Datum) : Option Nat :=
  match (⟨47300, 58200, 61500⟩ : Betrag).am tag, (⟨3000000, 3691000, 3901700⟩ : Betrag).am tag with
  | some mindest, some hoechst => some (match v with
    | .insolvenz e => max (anteil e 15 100) mindest
    | .reorganisation e => max (anteil e 75 1000) mindest
    | .restrukturierung b => min (max (anteil b 3 1000) mindest) hoechst)
  | _, _ => none

/-- Die Verwaltung im Schuldenregulierungsverfahren. -/
inductive Verwaltung where
  /-- Kein Schuldenregulierungsverfahren. -/
  | unternehmen
  /-- Eigenverwaltung im gesamten Verfahren oder kein Verwalter bestellt. -/
  | eigenverwaltung
  | mitInsolvenzverwalter
  deriving DecidableEq, Repr

/-- TP 6 Anm 3: keine Gebühr (Eigenverwaltung) oder die Hälfte (Schuldenregulierung mit Verwalter). -/
def nachVerwaltung (v : Verwaltung) (g : Nat) : Nat :=
  match v with
  | .unternehmen => g
  | .eigenverwaltung => 0
  | .mitInsolvenzverwalter => g / 2

/-- TP 6 Anm 1: bei Nachtragsverteilung neu bemessen und die bezahlte Gebühr abziehen.
    @key 10002667/art1p32/t1/satz2 -/
def nachtragsGebuehr (neu bezahlt : Nat) : Nat := neu - bezahlt

/-- TP 6 Anm 6: Bliebe den Gläubigern ohne Gebühr ein Betrag, nach Abzug aber nichts, so ist der verbleibende Betrag die Gebühr. -/
def gedeckelt (gebuehr verteilbarOhneGebuehr : Nat) : Nat :=
  if 0 < verteilbarOhneGebuehr ∧ verteilbarOhneGebuehr ≤ gebuehr then verteilbarOhneGebuehr else gebuehr

/-- TP 6 Z II und III: Rekurs (350 Euro Text), Revisionsrekurs (1 421 Euro Text), mit Anm 3.
    @key 10002667/art1p32/t1/satz1 -/
def rechtsmittel (dritte : Bool) (v : Verwaltung) (tag : Datum) : Option Nat :=
  ((if dritte then (⟨142100, 174800, 184800⟩ : Betrag) else ⟨35000, 43100, 45600⟩).am tag).map (nachVerwaltung v)

theorem ggg32_tp6_eigenverwaltung_frei (g : Nat) : nachVerwaltung .eigenverwaltung g = 0 := rfl

example : tp5 .eroeffnungsantrag false ⟨2023, 8, 1⟩ = some 4700 := by decide
example : tp5 .eroeffnungsantrag false ⟨2025, 4, 1⟩ = some 5800 := by decide
example : tp5 .eroeffnungsantrag false ⟨2026, 8, 1⟩ = some 6100 := by decide
example : tp5 .rekurs false ⟨2023, 8, 1⟩ = some 9400 := by decide
example : tp5 .rekurs false ⟨2025, 4, 1⟩ = some 11600 := by decide
example : tp5 .rekurs false ⟨2026, 8, 1⟩ = some 12300 := by decide
example : tp5 .revisionsrekurs false ⟨2023, 8, 1⟩ = some 14100 := by decide
example : tp5 .revisionsrekurs false ⟨2025, 4, 1⟩ = some 17300 := by decide
example : tp5 .revisionsrekurs false ⟨2026, 8, 1⟩ = some 18300 := by decide
example : tp5 (.anmeldung [1]) false ⟨2023, 8, 1⟩ = some 2500 := by decide
example : tp5 (.anmeldung [1]) false ⟨2025, 4, 1⟩ = some 3100 := by decide
example : tp5 (.anmeldung [1]) false ⟨2026, 8, 1⟩ = some 3300 := by decide
example : tp5 (.anmeldung [1, 1, 1]) false ⟨2026, 12, 24⟩ = some 9900 := by decide
/-- Ein Schriftsatz mit getrennten Forderungen dreier Gläubiger. -/
example : tp5 (.anmeldung [3]) false ⟨2026, 12, 24⟩ = some 9900 := by decide
example : tp5 (.anmeldung [1]) false ⟨2026, 12, 24⟩ = some 3300 := by decide
example : tp5 .zusicherungsAnmeldung false ⟨2026, 12, 24⟩ = some 0 := by decide
example : tp5 .eroeffnungsantrag true ⟨2026, 12, 24⟩ = some 0 := by decide
example : tp5 .eroeffnungsantrag false ⟨2023, 7, 31⟩ = none := by decide
example : grundgebuehr (.insolvenz 1000000) ⟨2026, 12, 24⟩ = some 150000 := by decide
example : grundgebuehr (.insolvenz 100000) ⟨2026, 12, 24⟩ = some 61500 := by decide
example : grundgebuehr (.reorganisation 1000000) ⟨2026, 12, 24⟩ = some 75000 := by decide
example : grundgebuehr (.reorganisation 100000) ⟨2026, 12, 24⟩ = some 61500 := by decide
example : grundgebuehr (.restrukturierung 100000000) ⟨2026, 12, 24⟩ = some 300000 := by decide
example : grundgebuehr (.restrukturierung 100000) ⟨2026, 12, 24⟩ = some 61500 := by decide
example : grundgebuehr (.restrukturierung 2000000000) ⟨2026, 12, 24⟩ = some 3901700 := by decide
example : grundgebuehr (.insolvenz 100000) ⟨2024, 1, 1⟩ = some 47300 := by decide
example : grundgebuehr (.insolvenz 100000) ⟨2025, 4, 1⟩ = some 58200 := by decide
example : grundgebuehr (.restrukturierung 2000000000) ⟨2024, 1, 1⟩ = some 3000000 := by decide
example : grundgebuehr (.restrukturierung 2000000000) ⟨2025, 4, 1⟩ = some 3691000 := by decide
example : grundgebuehr (.insolvenz 100000) ⟨2023, 7, 31⟩ = none := by decide
example : rechtsmittel false .unternehmen ⟨2023, 8, 1⟩ = some 35000 := by decide
example : rechtsmittel false .unternehmen ⟨2025, 4, 1⟩ = some 43100 := by decide
example : rechtsmittel false .unternehmen ⟨2026, 8, 1⟩ = some 45600 := by decide
example : rechtsmittel true .unternehmen ⟨2023, 8, 1⟩ = some 142100 := by decide
example : rechtsmittel true .unternehmen ⟨2025, 4, 1⟩ = some 174800 := by decide
example : rechtsmittel true .unternehmen ⟨2026, 8, 1⟩ = some 184800 := by decide
example : rechtsmittel false .mitInsolvenzverwalter ⟨2026, 12, 24⟩ = some 22800 := by decide
example : rechtsmittel true .eigenverwaltung ⟨2026, 12, 24⟩ = some 0 := by decide
example : nachVerwaltung .mitInsolvenzverwalter 100 = 50 := by decide
example : nachVerwaltung .unternehmen 100 = 100 := by decide
example : nachtragsGebuehr 100 30 = 70 := by decide
example : nachtragsGebuehr 30 100 = 0 := by decide
example : gedeckelt 100 60 = 60 := by decide
example : gedeckelt 100 100 = 100 := by decide
example : gedeckelt 100 101 = 100 := by decide
example : gedeckelt 100 0 = 100 := by decide

example : nebenTp5 true 61500 = 61500 := by decide
example : nebenTp5 false 61500 = 0 := by decide

/-! ### Grenzfälle -/

example : grundgebuehr (.reorganisation 1000000000) ⟨2026, 12, 24⟩ = some 75000000 := by decide
example : gedeckelt 100 1 = 1 := by decide

end AustrianLawLean.GGG.TarifInsolvenz
