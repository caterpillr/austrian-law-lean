import AustrianLawLean.WEG.Partnerschaft
import AustrianLawLean.WEG.Begruendung
import AustrianLawLean.WEG.NutzflaecheNutzwert

/-!
# Übergang zu den Wohnrechtsnovellen 2006 bis 2012 (§§ 58, 58a, 58b WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 58 (`NOR40080407`), § 58a (`NOR40105111`), § 58b (`NOR40138441`).

Zitate:
* **§ 58 WEG 2002:**
  * § 58 Abs 1 Satz 1: „§ 56 Abs. 1 letzter Satz und § 57 Abs. 1 jeweils in der Fassung der Wohnrechtsnovelle 2006, BGBl. I Nr. 124, treten mit dem der Kundmachung der Wohnrechtsnovelle 2006 folgenden Tag in Kraft.“
  * § 58 Abs 1 Satz 2: „Im Übrigen treten die Änderungen dieses Bundesgesetzes durch die Wohnrechtsnovelle 2006 mit 1. Oktober 2006 in Kraft.“
  * § 58 Abs 2 Satz 1: „§ 5 Abs. 2 letzter Satz in der Fassung der Wohnrechtsnovelle 2006 ist auch anzuwenden, wenn der Erwerb des Abstellplatzes vor dem 1. Oktober 2006 stattgefunden hat.“
  * § 58 Abs 2 Satz 2: „Wurde der dem Erwerb dienende Grundbuchsantrag vor dem 1. Februar 2005 eingebracht, so gilt die Ausnahmeregelung für jede Person, der gemäß § 2 Abs. 6 zweiter Satz die Eigenschaft eines Wohnungseigentumsorganisators zukommt.“
  * § 58 Abs 3: „Auch nach dem 30. September 2006 kann - ungeachtet der mit der Wohnrechtsnovelle 2006 herbeigeführten Änderung des § 8 Abs. 2 WEG 2002 – die Einverleibung von Wohnungseigentum auf Grund einer vor dem 1. Oktober 2006 vorgenommenen Nutzwertermittlung beantragt werden, bei der § 8 Abs. 2 WEG 2002 in seiner Fassung vor dem In-Kraft-Treten der Wohnrechtsnovelle 2006 angewendet wurde.“
  * § 58 Abs 4: „§ 10 Abs. 3 und 4 in der Fassung der Wohnrechtsnovelle 2006 ist anzuwenden, wenn im Fall einer gerichtlichen Nutzwertfestsetzung das darüber geführte Verfahren nach dem 30. September 2006 geendet hat oder im Fall einer einvernehmlichen Nutzwertfestsetzung das neue Gutachten nach dem 30. September 2006 erstattet wurde.“
  * § 58 Abs 5: „Das Schriftformgebot des § 13 Abs. 6 in der Fassung der Wohnrechtsnovelle 2006 gilt für Vereinbarungen, die nach dem 30. September 2006 geschlossen werden.“
  * § 58 Abs 6 Satz 1: „§ 14 Abs. 1, 2 und 3 in der Fassung der Wohnrechtsnovelle 2006 ist anzuwenden, wenn der Partner nach dem 30. September 2006 stirbt.“
  * § 58 Abs 6 Satz 2: „§ 14 Abs. 4 in der Fassung der Wohnrechtsnovelle 2006 ist anzuwenden, wenn die Erlassung der Zahlungspflicht nach dem 30. September 2006 verfügt oder vereinbart wird.“
  * § 58 Abs 6 Satz 3: „Das Formgebot des § 14 Abs. 5 Z 1 in der Fassung der Wohnrechtsnovelle 2006 gilt für Vereinbarungen, die nach dem 30. September 2006 geschlossen werden; die übrigen Regelungen des § 14 Abs. 5 Z 1 sowie § 14 Abs. 5 Z 2 jeweils in der Fassung der Wohnrechtsnovelle 2006 sind anzuwenden, wenn der Partner nach dem 30. September 2006 stirbt.“
  * § 58 Abs 7: „Hat ein Wohnungseigentumsbewerber in einer vor dem 1. Oktober 2006 erhobenen Einverleibungsklage gemäß § 43 Abs. 1 die Einwilligung in die Einverleibung von Wohnungseigentum nur hinsichtlich des ihm zugesagten Objekts begehrt, so steht die Regelung des § 3 Abs. 2 auch unabhängig vom Vorliegen eines Falls nach § 43 Abs. 1 zweiter Satz einer Klagsstattgebung nicht entgegen.“
  * § 58 Abs 8: „Hat ein Wohnungseigentumsbewerber vor dem 1. Oktober 2006 sein Aussonderungsrecht oder sein Widerspruchsrecht jeweils gemäß § 43 Abs. 4 in der Fassung vor dem In-Kraft-Treten der Wohnrechtsnovelle 2006 gerichtlich geltend gemacht, so gilt für diese Rechte die bisherige Rechtslage weiter.“
* **§ 58a WEG 2002:**
  * § 58a: „§ 24 Abs. 2 in der Fassung der Wohnrechtsnovelle 2009, BGBl. I Nr. 25/2009, tritt mit 1. April 2009 in Kraft; § 20 Abs. 3a und § 28 Abs. 1 jeweils in der Fassung dieser Novelle treten mit 1. Jänner 2009 in Kraft.“
* **§ 58b WEG 2002:**
  * § 58b Abs 1: „§ 3 Abs. 4 und § 10 Abs. 3 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2012 treten mit 1. Mai 2012 in Kraft.“
  * § 58b Abs 2: „§ 3 Abs. 4 ist anzuwenden, wenn der Antrag auf Einverleibung des Wohnungseigentums nach dem 30. April 2012 gestellt wird.“
  * § 58b Abs 3: „§ 10 Abs. 3 und 4 in der geänderten Fassung ist anzuwenden, wenn im Fall einer gerichtlichen Nutzwertfestsetzung das darüber geführte Verfahren nach dem 30. April 2012 geendet hat oder im Fall einer einvernehmlichen Nutzwertfestsetzung das neue Gutachten nach dem 30. April 2012 erstattet wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), erste 10 Treffer: § 58, § 58a, § 58b je 0 Treffer. Das heißt nur, dass unter diesen Normen nichts
verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 58 Abs 1 Satz 1 knüpft an den Tag nach der Kundmachung der Wohnrechtsnovelle 2006 an; den Kundmachungstag nennt der Text nicht, er ist Eingabe.
* ‚Ist anzuwenden, wenn …‘ sagt nur, wann die neue Fassung gilt. Für Ereignisse bis zum Stichtag sagt das Modell ‚nicht geregelt‘; was dann galt,
  ist hier nicht gelesen.
* § 58 Abs 2 Satz 2 weitet die Ausnahme des § 5 Abs 2 letzter Satz auf jede Person mit Organisatoreigenschaft aus, wenn der Grundbuchsantrag vor
  dem 1. Februar 2005 eingebracht wurde.

## Befunde

* **Zwei Zeitfragen getrennt:** Inkrafttreten (ab wann steht die Fassung im Gesetz) und Anwendungsbereich (für welche Ereignisse gilt sie) sind
  eigene Funktionen.
* **Gleicher Aufbau (`nutzwertfassung58_grenzen`, `nutzwertfassung58b_grenzen`):** § 58 Abs 4 und § 58b Abs 3 knüpfen die neue Fassung des § 10 Abs 3
  und 4 bei gerichtlicher Festsetzung an das Verfahrensende, bei einvernehmlicher an das Gutachten.
* **Grenztage (`vergleich_nach_am_tag`):** ‚Nach‘ schließt den genannten Tag aus, ‚an oder nach‘ schließt ihn ein, ‚vor‘ schließt ihn aus.

**Annahmen:** ‚Nach dem X‘ heißt ab dem Folgetag, ‚vor dem X‘ bis zum Vortag. Ein noch nicht eingetretenes Ereignis (kein Datum) liegt in keinem
Anwendungsbereich. Verschiebungen von Fristenden spielen hier keine Rolle: Die Stichtage sind keine Handlungsfristen.

## Nicht modelliert

* Der Inhalt der früheren Fassungen (etwa § 8 Abs 2 oder § 43 Abs 4 vor der Wohnrechtsnovelle 2006): nicht gelesen.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 136 Mutanten, 128 gültig, 128 getötet, 0 überlebt, 8 ungültig. Kein Satz ohne brechenden Mutanten; `nutzwertFassung` hat keinen gültigen
Werkzeug-Mutanten, ein von Hand gesetzter (Verfahrensende und Gutachten vertauscht) fällt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58, 58a, 58b WEG 2002 | `vergleich_nach_am_tag`, `abstellplatz58_grenzen`, `ausnahme58_beispiele`, `nutzwertfassung58_grenzen`, `partnervereinbarung58_beispiele`, `nutzwertfassung58b_grenzen`

namespace AustrianLawLean.WEG.UebergangNovellen2006bis2012

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WEG.NutzflaecheNutzwert (Festsetzung)
open AustrianLawLean.WEG.Partnerschaft (uebernahmspreis aufhebungsausschlussWirksam Verhaeltnisse)

/-! ## Gemeinsamer Baustein: Stichtage -/

/-- Wie der Text das Ereignis an den Tag knüpft. -/
inductive Vergleich where
  /-- ‚nach dem X‘: ab dem Folgetag. -/
  | nach
  /-- ‚an oder nach diesem Tag‘: auch am Tag selbst. -/
  | abDem
  /-- ‚vor dem X‘: bis zum Vortag. -/
  | vor
  deriving DecidableEq, Repr

/-- Ein Stichtag: die Verknüpfung und der genannte Tag. Das Ereignis, an das er anknüpft (Antrag, Tod, Vereinbarung, Verfahrensende, Gutachten,
    Errichtung, Abfertigung), nennt jede Bestimmung in ihrer eigenen Funktion. -/
structure Stichtag where
  vergleich : Vergleich
  tag : Datum
  deriving DecidableEq, Repr

/-- Liegt das Ereignis am Tag `d` im Bereich des Stichtags? -/
def Stichtag.trifft (s : Stichtag) (d : Datum) : Bool :=
  match s.vergleich with
  | .nach => Datum.lt s.tag d
  | .abDem => Datum.le s.tag d
  | .vor => Datum.lt d s.tag

/-- Was eine Übergangsbestimmung zur neuen Fassung sagt. -/
inductive Anwendung where
  /-- Die neue Fassung ist anzuwenden. -/
  | neueFassung
  /-- Die Bestimmung ordnet das nicht an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- ‚Die neue Fassung ist anzuwenden, wenn …‘: ja, wenn das Ereignis im Bereich liegt; ohne Ereignis (noch nicht eingetreten) nichts. -/
def anwendung (s : Stichtag) (ereignis : Option Datum) : Anwendung :=
  match ereignis with
  | some d => if s.trifft d then .neueFassung else .nichtGeregelt
  | none => .nichtGeregelt

/-- Inkrafttreten, getrennt vom Anwendungsbereich: Steht die Fassung am Tag `d` in Kraft? -/
def inKraft (ab d : Datum) : Bool := Datum.le ab d

/-- Die drei Verknüpfungen unterscheiden sich am Tag selbst: ‚nach‘ und ‚vor‘ schließen ihn aus, ‚an oder nach‘ schließt ihn ein. -/
theorem vergleich_nach_am_tag :
    (Stichtag.mk .nach ⟨2006, 9, 30⟩).trifft ⟨2006, 9, 30⟩ = false ∧ (Stichtag.mk .nach ⟨2006, 9, 30⟩).trifft ⟨2006, 10, 1⟩ = true ∧
    (Stichtag.mk .nach ⟨2006, 9, 30⟩).trifft ⟨2006, 9, 29⟩ = false ∧
    (Stichtag.mk .abDem ⟨2015, 8, 17⟩).trifft ⟨2015, 8, 17⟩ = true ∧ (Stichtag.mk .abDem ⟨2015, 8, 17⟩).trifft ⟨2015, 8, 16⟩ = false ∧
    (Stichtag.mk .abDem ⟨2015, 8, 17⟩).trifft ⟨2015, 8, 18⟩ = true ∧
    (Stichtag.mk .vor ⟨2005, 2, 1⟩).trifft ⟨2005, 1, 31⟩ = true ∧ (Stichtag.mk .vor ⟨2005, 2, 1⟩).trifft ⟨2005, 2, 1⟩ = false ∧
    (Stichtag.mk .vor ⟨2005, 2, 1⟩).trifft ⟨2005, 2, 2⟩ = false := by decide

/-- Ohne Ereignis ordnet der Stichtag nichts an. -/
theorem anwendung_ohne_ereignis (s : Stichtag) : anwendung s none = .nichtGeregelt := rfl

/-! ## § 58 Abs 1 und 2: Inkrafttreten und Abstellplatz -/

/-- Die Änderungen der Wohnrechtsnovelle 2006 nach § 58 Abs 1. -/
inductive Aenderung2006 where
  /-- § 56 Abs 1 letzter Satz. -/
  | paragraph56Abs1LetzterSatz
  /-- § 57 Abs 1. -/
  | paragraph57Abs1
  /-- Alle übrigen Änderungen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Der Tag des Inkrafttretens: § 56 Abs 1 letzter Satz und § 57 Abs 1 mit dem Tag nach der Kundmachung, alles andere mit 1. Oktober 2006.

    @key p58/abs1/satz1
    @key p58/abs1/satz2 -/
def inkraft58 (kundmachung : Datum) : Aenderung2006 → Datum
  | .paragraph56Abs1LetzterSatz => Datum.folgetag kundmachung
  | .paragraph57Abs1 => Datum.folgetag kundmachung
  | .uebrige => ⟨2006, 10, 1⟩

/-- Für die beiden Ausnahmen zählt der Tag nach der Kundmachung (hier der 27. September 2006 als Beispiel), sonst der 1. Oktober. -/
theorem inkraft58_beispiele :
    inkraft58 ⟨2006, 9, 26⟩ .paragraph56Abs1LetzterSatz = ⟨2006, 9, 27⟩ ∧ inkraft58 ⟨2006, 9, 26⟩ .paragraph57Abs1 = ⟨2006, 9, 27⟩ ∧
    inkraft58 ⟨2006, 9, 26⟩ .uebrige = ⟨2006, 10, 1⟩ ∧ inKraft (inkraft58 ⟨2006, 9, 26⟩ .uebrige) ⟨2006, 9, 30⟩ = false ∧
    inKraft (inkraft58 ⟨2006, 9, 26⟩ .uebrige) ⟨2006, 10, 1⟩ = true := by decide

/-- Warum eine neue Fassung auch ein Ereignis erfasst. -/
inductive Erfassung where
  /-- Die Bestimmung stand beim Ereignis schon in Kraft. -/
  | abInkrafttreten
  /-- Ausdrücklich auch auf frühere Ereignisse. -/
  | rueckwirkend
  /-- Die Bestimmung sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 58 Abs 2 Satz 1: § 5 Abs 2 letzter Satz neu ist auch anzuwenden, wenn der Abstellplatz vor dem 1. Oktober 2006 erworben wurde; ab diesem Tag
    gilt er ohnehin.

    @key p58/abs2/satz1 -/
def abstellplatzFassung58 (erwerb : Datum) : Erfassung :=
  if (Stichtag.mk .vor ⟨2006, 10, 1⟩).trifft erwerb then .rueckwirkend else .abInkrafttreten

/-- Der 30. September 2006 rückwirkend, der 1. Oktober laufend. -/
theorem abstellplatz58_grenzen :
    abstellplatzFassung58 ⟨2006, 9, 30⟩ = .rueckwirkend ∧ abstellplatzFassung58 ⟨2006, 10, 1⟩ = .abInkrafttreten ∧
    abstellplatzFassung58 ⟨1998, 1, 1⟩ = .rueckwirkend ∧ abstellplatzFassung58 ⟨2007, 1, 1⟩ = .abInkrafttreten := by decide

/-- § 58 Abs 2 Satz 2 mit § 5 Abs 2 letzter Satz: Gilt die Ausnahme von den Beschränkungen? Sie trifft nur Wohnungseigentumsorganisatoren; wurde der
    Grundbuchsantrag vor dem 1. Februar 2005 eingebracht, jede Person mit dieser Eigenschaft, sonst nur den als hauptverantwortlich bezeichneten.

    @key p58/abs2/satz2 -/
def ausgenommen58 (antrag : Datum) (organisator hauptverantwortlicher : Bool) : Bool :=
  organisator && ((Stichtag.mk .vor ⟨2005, 2, 1⟩).trifft antrag || hauptverantwortlicher)

/-- Am 31. Jänner 2005 genügt die Organisatoreigenschaft, am 1. Februar nicht mehr; wer kein Organisator ist, ist nie ausgenommen. -/
theorem ausnahme58_beispiele :
    ausgenommen58 ⟨2005, 1, 31⟩ true false = true ∧ ausgenommen58 ⟨2005, 2, 1⟩ true false = false ∧
    ausgenommen58 ⟨2005, 2, 1⟩ true true = true ∧ ausgenommen58 ⟨2005, 1, 31⟩ false true = false ∧
    ausgenommen58 ⟨2005, 1, 31⟩ false false = false := by decide

/-- Darf der Abstellplatz erworben werden (`Begruendung.darfAbstellplatzErwerben`), mit der Ausnahme nach § 58 Abs 2 Satz 2? -/
def erwerb58 (antrag : Datum) (organisator hauptverantwortlicher innerhalbDreiJahre : Bool) (bedarfsobjekte bereits ueberzaehlige : Nat) : Bool :=
  Begruendung.darfAbstellplatzErwerben innerhalbDreiJahre bedarfsobjekte bereits ueberzaehlige
    (ausgenommen58 antrag organisator hauptverantwortlicher)

/-- Wer Organisator ist und den Antrag vor dem 1. Februar 2005 eingebracht hat, darf immer erwerben. -/
theorem erwerb58_vor_februar_2005 (antrag : Datum) (h : (Stichtag.mk .vor ⟨2005, 2, 1⟩).trifft antrag = true) (haupt drei : Bool)
    (b a u : Nat) : erwerb58 antrag true haupt drei b a u = true := by
  simp [erwerb58, ausgenommen58, h, Begruendung.darfAbstellplatzErwerben]

/-- Ab dem 1. Februar 2005 wird der nicht Hauptverantwortliche wie jeder andere beschränkt. -/
theorem erwerb58_beispiele :
    erwerb58 ⟨2005, 2, 1⟩ true false true 0 0 0 = false ∧ erwerb58 ⟨2005, 1, 31⟩ true false true 0 0 0 = true ∧
    erwerb58 ⟨2005, 2, 1⟩ true true true 0 0 0 = true ∧ erwerb58 ⟨2005, 2, 1⟩ true false true 1 1 0 = false ∧
    erwerb58 ⟨2005, 2, 1⟩ true false true 1 1 1 = true := by decide

/-! ## § 58 Abs 3 und 4: Nutzwertermittlung und Nutzwertfestsetzung -/

/-- § 58 Abs 3: Trägt eine vor dem 1. Oktober 2006 nach der alten Fassung des § 8 Abs 2 vorgenommene Nutzwertermittlung auch nach dem 30. September
    2006 einen Antrag auf Einverleibung? Sonst sagt der Absatz nichts.

    @key p58/abs3 -/
def alteErmittlungVerwendbar58 (ermittlung : Datum) (alteFassungAngewendet : Bool) : Wertung :=
  if (Stichtag.mk .vor ⟨2006, 10, 1⟩).trifft ermittlung && alteFassungAngewendet then .ja else .offen

/-- Grenze der Ermittlung und die alte Fassung. -/
theorem alte_ermittlung58_beispiele :
    alteErmittlungVerwendbar58 ⟨2006, 9, 30⟩ true = .ja ∧ alteErmittlungVerwendbar58 ⟨2006, 10, 1⟩ true = .offen ∧
    alteErmittlungVerwendbar58 ⟨2006, 9, 30⟩ false = .offen := by decide

/-- § 10 Abs 3 und 4 neu: gerichtliche Festsetzung nach dem Ende des darüber geführten Verfahrens, einvernehmliche nach dem neuen Gutachten.
    Wird von § 58 Abs 4 und § 58b Abs 3 mit ihren Stichtagen gebraucht. -/
def nutzwertFassung (s : Stichtag) (f : Festsetzung) (verfahrensende gutachten : Option Datum) : Anwendung :=
  anwendung s (match f with | .gerichtlich => verfahrensende | .einvernehmlich => gutachten)

/-- § 58 Abs 4: Stichtag 30. September 2006.

    @key p58/abs4 -/
def nutzwertFassung58 (f : Festsetzung) (verfahrensende gutachten : Option Datum) : Anwendung :=
  nutzwertFassung ⟨.nach, ⟨2006, 9, 30⟩⟩ f verfahrensende gutachten

/-- Nur das Ereignis der gewählten Art zählt; ohne Ereignis nichts. -/
theorem nutzwertfassung58_grenzen :
    nutzwertFassung58 .gerichtlich (some ⟨2006, 10, 1⟩) none = .neueFassung ∧
    nutzwertFassung58 .gerichtlich (some ⟨2006, 9, 30⟩) (some ⟨2007, 1, 1⟩) = .nichtGeregelt ∧
    nutzwertFassung58 .einvernehmlich none (some ⟨2006, 10, 1⟩) = .neueFassung ∧
    nutzwertFassung58 .einvernehmlich (some ⟨2007, 1, 1⟩) (some ⟨2006, 9, 30⟩) = .nichtGeregelt ∧
    nutzwertFassung58 .gerichtlich none none = .nichtGeregelt := by decide

/-! ## § 58 Abs 5 und 6: Partnerschaft -/

/-- § 58 Abs 5 mit § 13 Abs 6: Ist der vertragliche Ausschluss der Aufhebungsklage wirksam? Für Vereinbarungen nach dem 30. September 2006 gilt
    das Schriftformgebot (`Partnerschaft.aufhebungsausschlussWirksam`); für frühere sagt der Absatz nichts.

    @key p58/abs5 -/
def aufhebungsausschluss58 (geschlossen : Datum) (schriftlich : Bool) (monate : Nat) (triftigerGrund : Bool) : Wertung :=
  if (Stichtag.mk .nach ⟨2006, 9, 30⟩).trifft geschlossen then Wertung.ofBool (aufhebungsausschlussWirksam schriftlich monate triftigerGrund)
  else .offen

/-- Mündlich ab dem 1. Oktober unwirksam, davor offen. -/
theorem ausschluss58_beispiele :
    aufhebungsausschluss58 ⟨2006, 10, 1⟩ false 12 false = .nein ∧ aufhebungsausschluss58 ⟨2006, 10, 1⟩ true 36 false = .ja ∧
    aufhebungsausschluss58 ⟨2006, 9, 30⟩ false 12 false = .offen ∧ aufhebungsausschluss58 ⟨2006, 10, 1⟩ true 48 false = .nein ∧
    aufhebungsausschluss58 ⟨2006, 10, 1⟩ true 48 true = .ja := by decide

/-- § 58 Abs 6 Satz 1 und 2 mit § 14 Abs 2 bis 4: Der Übernahmspreis nach neuer Fassung (`Partnerschaft.uebernahmspreis`). Die Abs 1 bis 3 gelten,
    wenn der Partner nach dem 30. September 2006 stirbt; der Erlass nach Abs 4, wenn die Erlassung nach diesem Tag verfügt oder vereinbart wird
    (`erlassTag`). `none` ohne Erlass: Der Partner ist nicht nach dem 30. September 2006 gestorben. `none` mit Erlass: Nur die Anordnung zu Abs 4
    fehlt, weil die Erlassung nicht nach diesem Tag liegt; die Abs 1 bis 3 gelten bei einem Tod danach trotzdem (Satz 1), ein Preis mit dem
    Erlass ist aber nicht zu rechnen.

    @key p58/abs6/satz1
    @key p58/abs6/satz2 -/
def uebernahmspreis58 (vw : Nat) (v : Verhaeltnisse) (tod erlassTag : Datum) : Option Nat :=
  if v.erlassen then
    (if (Stichtag.mk .nach ⟨2006, 9, 30⟩).trifft erlassTag then some (uebernahmspreis vw v) else none)
  else if (Stichtag.mk .nach ⟨2006, 9, 30⟩).trifft tod then some (uebernahmspreis vw v) else none

/-- Tod am 1. Oktober zählt, am 30. September nicht; ein Erlass richtet sich nach seinem eigenen Tag. -/
theorem uebernahmspreis58_beispiele :
    uebernahmspreis58 30000000 ⟨false, false, false, 0, false⟩ ⟨2006, 10, 1⟩ ⟨2000, 1, 1⟩ = some 15000000 ∧
    uebernahmspreis58 30000000 ⟨false, false, false, 0, false⟩ ⟨2006, 9, 30⟩ ⟨2007, 1, 1⟩ = none ∧
    uebernahmspreis58 30000000 ⟨false, false, false, 0, true⟩ ⟨2007, 1, 1⟩ ⟨2006, 10, 1⟩ = some 0 ∧
    uebernahmspreis58 30000000 ⟨false, false, false, 0, true⟩ ⟨2007, 1, 1⟩ ⟨2006, 9, 30⟩ = none := by decide

/-- Die Teile von § 14 Abs 5. -/
inductive Teil14Abs5 where
  /-- Z 1: das Formgebot. -/
  | formgebot
  /-- Z 1: die übrigen Regelungen. -/
  | uebrigeZ1
  /-- Z 2. -/
  | z2
  deriving DecidableEq, Repr

/-- § 58 Abs 6 Satz 3: Das Formgebot gilt für Vereinbarungen nach dem 30. September 2006; die übrigen Regeln des Abs 5 Z 1 und Z 2, wenn der Partner
    nach diesem Tag stirbt.

    @key p58/abs6/satz3 -/
def abs5Fassung58 (teil : Teil14Abs5) (geschlossen tod : Datum) : Anwendung :=
  anwendung ⟨.nach, ⟨2006, 9, 30⟩⟩ (some (match teil with | .formgebot => geschlossen | .uebrigeZ1 => tod | .z2 => tod))

/-- Alte Vereinbarung, späterer Tod: Formgebot nicht, die übrigen Regeln schon; neue Vereinbarung, früher Tod: umgekehrt. -/
theorem partnervereinbarung58_beispiele :
    abs5Fassung58 .formgebot ⟨2005, 1, 1⟩ ⟨2007, 1, 1⟩ = .nichtGeregelt ∧ abs5Fassung58 .uebrigeZ1 ⟨2005, 1, 1⟩ ⟨2007, 1, 1⟩ = .neueFassung ∧
    abs5Fassung58 .z2 ⟨2005, 1, 1⟩ ⟨2007, 1, 1⟩ = .neueFassung ∧ abs5Fassung58 .formgebot ⟨2006, 10, 1⟩ ⟨2006, 9, 30⟩ = .neueFassung ∧
    abs5Fassung58 .uebrigeZ1 ⟨2006, 10, 1⟩ ⟨2006, 9, 30⟩ = .nichtGeregelt ∧ abs5Fassung58 .z2 ⟨2006, 10, 1⟩ ⟨2006, 9, 30⟩ = .nichtGeregelt ∧
    abs5Fassung58 .formgebot ⟨2006, 9, 30⟩ ⟨2007, 1, 1⟩ = .nichtGeregelt := by decide

/-! ## § 58 Abs 7 und 8: Klagen und Rechte des Bewerbers -/

/-- § 58 Abs 7: Hindert § 3 Abs 2 die Klagsstattgebung? Nein, wenn die Einverleibungsklage nach § 43 Abs 1 vor dem 1. Oktober 2006 erhoben wurde
    und nur die Einwilligung für das zugesagte Objekt begehrt; die übrigen Voraussetzungen der Klage (`KlageEinverleibung.klageZulaessig`) bleiben.

    @key p58/abs7 -/
def paragraph3Abs2Hindert58 (klageErhoben : Datum) (nurZugesagtesBegehrt : Bool) : Wertung :=
  if (Stichtag.mk .vor ⟨2006, 10, 1⟩).trifft klageErhoben && nurZugesagtesBegehrt then .nein else .offen

/-- Grenztag und Begehren. -/
theorem klage58_beispiele :
    paragraph3Abs2Hindert58 ⟨2006, 9, 30⟩ true = .nein ∧ paragraph3Abs2Hindert58 ⟨2006, 10, 1⟩ true = .offen ∧
    paragraph3Abs2Hindert58 ⟨2006, 9, 30⟩ false = .offen := by decide

/-- § 58 Abs 8: Gilt für Aussonderungs- und Widerspruchsrecht nach § 43 Abs 4 die bisherige Rechtslage weiter? Ja, wenn es vor dem 1. Oktober 2006
    gerichtlich geltend gemacht wurde (`none`: nicht gerichtlich geltend gemacht); sonst sagt der Absatz nichts.

    @key p58/abs8 -/
def bisherigeRechtslage58 (gerichtlichGeltendGemacht : Option Datum) : Wertung :=
  match gerichtlichGeltendGemacht with
  | some d => if (Stichtag.mk .vor ⟨2006, 10, 1⟩).trifft d then .ja else .offen
  | none => .offen

/-- Grenztag und kein Verfahren. -/
theorem aussonderung58_beispiele :
    bisherigeRechtslage58 (some ⟨2006, 9, 30⟩) = .ja ∧ bisherigeRechtslage58 (some ⟨2006, 10, 1⟩) = .offen ∧
    bisherigeRechtslage58 none = .offen := by decide

/-! ## § 58a: Wohnrechtsnovelle 2009 -/

/-- Die Änderungen der Wohnrechtsnovelle 2009. -/
inductive Aenderung2009 where
  | paragraph24Abs2
  | paragraph20Abs3a
  | paragraph28Abs1
  deriving DecidableEq, Repr

/-- § 58a: § 24 Abs 2 mit 1. April 2009; § 20 Abs 3a und § 28 Abs 1 mit 1. Jänner 2009.

    @key p58a/t1 -/
def inkraft58a : Aenderung2009 → Datum
  | .paragraph24Abs2 => ⟨2009, 4, 1⟩
  | .paragraph20Abs3a => ⟨2009, 1, 1⟩
  | .paragraph28Abs1 => ⟨2009, 1, 1⟩

/-- Die Grenztage. -/
theorem inkraft58a_beispiele :
    inKraft (inkraft58a .paragraph24Abs2) ⟨2009, 3, 31⟩ = false ∧ inKraft (inkraft58a .paragraph24Abs2) ⟨2009, 4, 1⟩ = true ∧
    inKraft (inkraft58a .paragraph20Abs3a) ⟨2008, 12, 31⟩ = false ∧ inKraft (inkraft58a .paragraph20Abs3a) ⟨2009, 1, 1⟩ = true ∧
    inKraft (inkraft58a .paragraph28Abs1) ⟨2008, 12, 31⟩ = false ∧ inKraft (inkraft58a .paragraph28Abs1) ⟨2009, 1, 1⟩ = true := by decide

/-! ## § 58b: Grundbuchs-Novelle 2012 -/

/-- § 58b Abs 1: § 3 Abs 4 und § 10 Abs 3 und 4 (BGBl. I Nr. 30/2012) treten mit 1. Mai 2012 in Kraft.

    @key p58b/abs1 -/
def inkraft58b : Datum := ⟨2012, 5, 1⟩

/-- § 58b Abs 2: § 3 Abs 4 ist anzuwenden, wenn der Antrag auf Einverleibung nach dem 30. April 2012 gestellt wird.

    @key p58b/abs2 -/
def antragFassung58b (antrag : Datum) : Anwendung := anwendung ⟨.nach, ⟨2012, 4, 30⟩⟩ (some antrag)

/-- § 58b Abs 3: wie § 58 Abs 4, Stichtag 30. April 2012.

    @key p58b/abs3 -/
def nutzwertFassung58b (f : Festsetzung) (verfahrensende gutachten : Option Datum) : Anwendung :=
  nutzwertFassung ⟨.nach, ⟨2012, 4, 30⟩⟩ f verfahrensende gutachten

/-- Inkrafttreten und Anwendungsbereich fallen auf denselben Tag, bleiben aber zwei Fragen. -/
theorem nutzwertfassung58b_grenzen :
    inKraft inkraft58b ⟨2012, 4, 30⟩ = false ∧ inKraft inkraft58b ⟨2012, 5, 1⟩ = true ∧
    antragFassung58b ⟨2012, 4, 30⟩ = .nichtGeregelt ∧ antragFassung58b ⟨2012, 5, 1⟩ = .neueFassung ∧
    nutzwertFassung58b .gerichtlich (some ⟨2012, 5, 1⟩) none = .neueFassung ∧
    nutzwertFassung58b .gerichtlich (some ⟨2012, 4, 30⟩) none = .nichtGeregelt ∧
    nutzwertFassung58b .einvernehmlich none (some ⟨2012, 5, 1⟩) = .neueFassung ∧
    nutzwertFassung58b .einvernehmlich none (some ⟨2012, 4, 30⟩) = .nichtGeregelt := by decide

end AustrianLawLean.WEG.UebergangNovellen2006bis2012
