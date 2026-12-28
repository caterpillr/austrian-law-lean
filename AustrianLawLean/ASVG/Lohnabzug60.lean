import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Abzug des Versichertenbeitrags vom Entgelt, getrennte Einzahlung, Rückstandsauskunft (§§ 60 bis 62 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 60 (`NOR40172552`), § 61
(`NOR12093513`), § 62 (`NOR12093514`).

Zitate:
* **§ 60 Abs 1 Satz 2 ASVG:** „Dieses Recht muß bei sonstigem Verlust spätestens bei der auf die Fälligkeit des Beitrages
  nächstfolgenden Entgeltzahlung ausgeübt werden, es sei denn, daß die nachträgliche Entrichtung der vollen Beiträge oder eines
  Teiles dieser vom Dienstgeber nicht verschuldet ist.“
* **§ 60 Abs 1 Satz 3:** „dürfen dem Versicherten bei einer Entgeltzahlung nicht mehr Beiträge abgezogen werden, als auf zwei
  Lohnzahlungszeiträume entfallen.“
* **§ 60 Abs 3:** „daß der auf den Versicherten entfallende Teil des Sonderbeitrages nur von der Sonderzahlung abgezogen
  werden darf.“

## Rechtsprechung

* OGH 15. 11. 2001 (RS0115819, `ECLI:AT:OGH0002:2001:RS0115819`): »kann vom nachzuzahlenden Entgelt nicht mehr als ein nicht periodenkongruenter (= nicht auf die nachzuzahlenden Entgelte entfallender) Sozialversicherungsbeitrag in Abzug gebracht werden«. Für bereits ausgezahltes Entgelt: neben dem laufenden höchstens ein weiterer Beitrag, zusammen zwei Zeiträume. Umgesetzt in `nachzahlungAbzug`.
* OGH (RS0083985, `ECLI:AT:OGH0002:1993:RS0083985`): »ist nicht die Fälligkeit des nächsten Entgeltes, sondern der Zeitpunkt der nächsten Zahlung zu verstehen«. Umgesetzt als Eingabe der nächsten Zahlung.
* OGH (RS0083973, `ECLI:AT:OGH0002:1988:RS0083973`): Verschuldeter Verzug mit der gesamten Entgeltzahlung nimmt das Abzugsrecht ebenso wie verschuldeter Verzug nur beim Abzug.

Abgefragt: `ASVG §60`, OGH 20 und VwGH 32 Treffer, je zehn geladen; drei ausgewertet.

## Annahmen

Die nächstfolgende Entgeltzahlung nach der Fälligkeit ist Eingabe (Tatsache der Lohnverrechnung). Ob die nachträgliche
Entrichtung ohne Verschulden des Dienstgebers ist, ist eine Wertung.

## Nicht modelliert

Die Vereinbarung über den Einzug bei Leistungen Dritter, die Mitwirkung des Betriebsrats, die Rückstandsauskunft und die
Abrechnungsvereinbarungen (§ 62).

## Stellen

@nicht-modelliert p61/abs1/satz3: Befugnis des Trägers, den Betriebsratsobmann um Mitwirkung zu ersuchen, ohne Rechtsfolge
@nicht-modelliert p62/abs1: Auskunftsanspruch auf Verlangen ohne weitere Voraussetzung; die Auskunft wirkt in § 67 Abs 4 Satz 2
@nicht-modelliert p62/abs2: Ermächtigung zu Vereinbarungen über die Form der Abrechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60 bis 62 ASVG (Abzug des Dienstnehmeranteils) | `asvg_abzugsrecht60`, `asvg_nachzahlungAbzug60`

namespace AustrianLawLean.ASVG.Lohnabzug60

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 60 Abs 1 Satz 1 und 2: Darf der Dienstgeber den Beitragsteil noch vom Barentgelt abziehen? Bis zur auf die Fälligkeit
    nächstfolgenden Entgeltzahlung `ja`; danach nur, wenn die nachträgliche Entrichtung nicht vom Dienstgeber verschuldet ist
    (unverschuldet); sonst ist das Recht verloren.

    @key p60/abs1/satz1
    @key p60/abs1/satz2 -/
def abzugZulaessig (abzugstag naechsteZahlung : Datum) (unverschuldet : Wertung) : Wertung :=
  if abzugstag.le naechsteZahlung then .ja else unverschuldet

/-- § 60 Abs 1 Satz 3: Nachzahlung ohne Verschulden: bei einer Entgeltzahlung höchstens die Beiträge zweier
    Lohnzahlungszeiträume (zweiZeitraeume, in Cent). nachzahlung ist der nachgeholte, laufend der laufende Beitragsteil.
    Der laufende Beitrag zählt mit (OGH RS0115819): Passt beides zusammen unter die Grenze, gilt das Verschulden (unverschuldet),
    sonst `nein`. Ist die Nachzahlung verschuldet, `nein`.

    @key p60/abs1/satz3 -/
def nachzahlungAbzug (unverschuldet : Wertung) (nachzahlung laufend zweiZeitraeume : Nat) : Wertung :=
  if nachzahlung + laufend ≤ zweiZeitraeume then unverschuldet else .nein

/-- Wie der Dienstgeber den Beitragsteil einziehen kann. -/
inductive Einzugsweg where
  | abzugVomBarentgelt
  | nachVereinbarung
  deriving DecidableEq, Repr

/-- § 60 Abs 2: Besteht das Barentgelt ganz oder teilweise aus Leistungen Dritter, entscheidet die Vereinbarung; die
    Vergütung für Verdienstentgang (§ 11 Abs 3 lit d) steht dem gleich.

    @key p60/abs2/satz1
    @key p60/abs2/satz2 -/
def einzugsweg (leistungenDritter verdienstentgang : Bool) : Einzugsweg :=
  if leistungenDritter || verdienstentgang then .nachVereinbarung else .abzugVomBarentgelt

/-- Woraus ein Sonderbeitrag abgezogen wird. -/
inductive Abzugsquelle where
  | sonderzahlung
  | laufendesEntgelt
  deriving DecidableEq, Repr

/-- § 60 Abs 3: Der Versichertenteil eines Sonderbeitrags (§ 54) darf nur von der Sonderzahlung abgezogen werden.

    @key p60/abs3 -/
def sonderbeitragAbzugZulaessig (q : Abzugsquelle) : Bool := q == .sonderzahlung

/-- Zahlweise der Beiträge. -/
inductive Zahlweise where
  | dienstgeberGesamt
  | getrennt
  deriving DecidableEq, Repr

/-- § 61 Abs 1 und 3: Der Träger darf widerruflich anordnen, dass rückständige Dienstgeber nur ihren Teil zahlen und die
    Versicherten ihren selbst an den Zahltagen. Ein Rechtsmittel dagegen hat keine aufschiebende Wirkung. Eine Anordnung ohne
    Rückstand ist nicht gedeckt, ihre Wirkung bis zu einer Aufhebung wird nicht beantwortet (`none`).

    @key p61/abs1/satz1
    @key p61/abs1/satz2
    @key p61/abs3 -/
def zahlweise (angeordnet imRueckstand _rechtsmittel : Bool) : Option Zahlweise :=
  if !angeordnet then some .dienstgeberGesamt
  else if imRueckstand then some .getrennt
  else none

/-- § 61 Abs 2: Die Anordnung ist durch dauernden Aushang bekanntzugeben und bei jeder Entgeltleistung darauf hinzuweisen.

    @key p61/abs2 -/
def bekanntgabeErfuellt (dauernderAushang hinweisBeiJederZahlung : Bool) : Bool :=
  dauernderAushang && hinweisBeiJederZahlung

/-- Bis zur nächsten Zahlung `ja`, einen Tag danach nur ohne Verschulden. -/
theorem asvg_abzugsrecht60 :
    abzugZulaessig ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ .nein = .ja ∧
    abzugZulaessig ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ .nein = .nein ∧
    abzugZulaessig ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ .ja = .ja ∧
    abzugZulaessig ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ .offen = .offen := by decide

/-- Grenze bei 200 Euro für zwei Zeiträume. -/
theorem asvg_nachzahlungAbzug60 :
    nachzahlungAbzug .ja 10000 10000 20000 = .ja ∧ nachzahlungAbzug .ja 10001 10000 20000 = .nein ∧
    nachzahlungAbzug .ja 20000 0 20000 = .ja ∧ nachzahlungAbzug .ja 20001 0 20000 = .nein ∧
    nachzahlungAbzug .nein 0 0 20000 = .nein ∧ nachzahlungAbzug .offen 1 1 20000 = .offen := by decide

/-- Leistungen Dritter und Verdienstentgang führen je für sich zur Vereinbarung. -/
theorem asvg_einzugsweg60 :
    einzugsweg true false = .nachVereinbarung ∧ einzugsweg false true = .nachVereinbarung ∧
    einzugsweg false false = .abzugVomBarentgelt := by decide

/-- Sonderbeitrag nur von der Sonderzahlung. -/
theorem asvg_sonderbeitragAbzug60 :
    sonderbeitragAbzugZulaessig .sonderzahlung = true ∧ sonderbeitragAbzugZulaessig .laufendesEntgelt = false := by decide

/-- Ein Rechtsmittel ändert die Zahlweise nicht (§ 61 Abs 3). -/
theorem asvg_anordnungOhneAufschub61 (a r : Bool) : zahlweise a r true = zahlweise a r false := rfl

/-- Anordnung bei Rückstand trennt die Zahlung; ohne Anordnung zahlt der Dienstgeber alles. -/
theorem asvg_getrennteEinzahlung61 :
    zahlweise true true false = some .getrennt ∧ zahlweise false true false = some .dienstgeberGesamt ∧
    zahlweise true false false = none := by decide

/-- Aushang und Hinweis müssen beide vorliegen. -/
theorem asvg_bekanntgabe61 :
    bekanntgabeErfuellt true true = true ∧ bekanntgabeErfuellt true false = false ∧
    bekanntgabeErfuellt false true = false := by decide

end AustrianLawLean.ASVG.Lohnabzug60
