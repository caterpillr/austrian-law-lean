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

* OGH 15. 11. 2001 (RS0115819, `ECLI:AT:OGH0002:2001:RS0115819`): »Aus § 60 Abs 1 ASVG ergeben sich keinerlei Beschränkungen für den Abzug der auf nachzuzahlendes Entgelt entfallenden Sozialversicherungsbeträge.« Und zum schon ausgezahlten Entgelt: »kann vom nachzuzahlenden Entgelt nicht mehr als ein nicht periodenkongruenter (= nicht auf die nachzuzahlenden Entgelte entfallender) Sozialversicherungsbeitrag in Abzug gebracht werden, und dieser eine Beitrag auch nur, wenn die nachträgliche Entrichtung nicht vom Dienstgeber verschuldet worden ist.« Diese Unterscheidung steht nicht im Wortlaut, sie ist Rechtsprechung. Umgesetzt in `abzugZulaessig` und `nachzahlungAbzug`; neben dem laufenden höchstens ein weiterer Beitrag, zusammen zwei Zeiträume.
* OGH 24. 11. 1993, 9 ObA 222/93 (`ECLI:AT:OGH0002:1993:009OBA00222.93.1124.000`): Wird mit der verspäteten Entgeltzahlung der darauf entfallende Anteil abgezogen, »kommt es zu keiner Belastung des laufenden Entgelts durch einen nicht periodenkongruent vorgenommenen Abzug«.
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

@nicht-modelliert p61/abs3: ein Rechtsmittel gegen die Anordnung hat keine aufschiebende Wirkung; die Anordnung wirkt unabhängig davon, darum keine Eingabe
@nicht-modelliert p61/abs1/satz3: Befugnis des Trägers, den Betriebsratsobmann um Mitwirkung zu ersuchen, ohne Rechtsfolge
@nicht-modelliert p62/abs1: Auskunftsanspruch auf Verlangen ohne weitere Voraussetzung; die Auskunft wirkt in § 67 Abs 4 Satz 2
@nicht-modelliert p62/abs2: Ermächtigung zu Vereinbarungen über die Form der Abrechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60 bis 62 ASVG (Abzug des Dienstnehmeranteils) | `asvg_abzugsrecht60`, `asvg_nachzahlungAbzug60`

namespace AustrianLawLean.ASVG.Lohnabzug60

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 60 Abs 1 Satz 1 und 2: Darf der Dienstgeber den Beitragsteil noch vom Barentgelt abziehen? aufNachgezahltesEntgelt:
    Der Beitrag entfällt auf das Entgelt, das gerade nachgezahlt wird, dann ohne Beschränkung (OGH RS0115819,
    Rechtsprechung). Sonst bis zur auf die Fälligkeit nächstfolgenden Entgeltzahlung `ja` (auch bei Verschulden), danach nur,
    wenn die nachträgliche Entrichtung nicht vom Dienstgeber verschuldet ist (unverschuldet).

    @key p60/abs1/satz1
    @key p60/abs1/satz2 -/
def abzugZulaessig (aufNachgezahltesEntgelt : Bool) (abzugstag naechsteZahlung : Datum) (unverschuldet : Wertung) : Wertung :=
  if aufNachgezahltesEntgelt || abzugstag.le naechsteZahlung then .ja else unverschuldet

/-- § 60 Abs 1 Satz 2 und 3: Darf der Dienstgeber bei dieser Zahlung neben dem laufenden Beitrag (laufend) den nachgeholten
    Beitrag (nachholbetrag) abziehen? Beträge in Cent, zweiZeitraeume ist die Summe der Beiträge zweier Lohnzahlungszeiträume.
    Der laufende Beitrag allein ist immer abziehbar (Satz 1), ebenso der Beitrag auf das gerade nachgezahlte Entgelt
    (RS0115819) und das rechtzeitige Abziehen bei der nächsten Zahlung. Für schon abzugsfrei ausgezahltes Entgelt später gilt
    die Grenze samt laufendem Beitrag; darunter entscheidet das Verschulden.

    @key p60/abs1/satz3 -/
def nachzahlungAbzug (aufNachgezahltesEntgelt : Bool) (abzugstag naechsteZahlung : Datum) (unverschuldet : Wertung)
    (nachholbetrag laufend zweiZeitraeume : Nat) : Wertung :=
  if aufNachgezahltesEntgelt || nachholbetrag == 0 || abzugstag.le naechsteZahlung ||
      decide (nachholbetrag + laufend ≤ zweiZeitraeume) then
    abzugZulaessig (aufNachgezahltesEntgelt || nachholbetrag == 0) abzugstag naechsteZahlung unverschuldet
  else .nein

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

/-- § 61 Abs 1: Der Träger darf widerruflich anordnen, dass rückständige Dienstgeber nur ihren Teil zahlen und die
    Versicherten ihren selbst an den Zahltagen. Eine Anordnung ohne Rückstand ist nicht gedeckt, ihre Wirkung bis zu einer
    Aufhebung wird nicht beantwortet (`none`).

    @key p61/abs1/satz1
    @key p61/abs1/satz2 -/
def zahlweise (angeordnet imRueckstand : Bool) : Option Zahlweise :=
  if !angeordnet then some .dienstgeberGesamt
  else if imRueckstand then some .getrennt
  else none

/-- § 61 Abs 2: Die Anordnung ist durch dauernden Aushang bekanntzugeben und bei jeder Entgeltleistung darauf hinzuweisen.

    @key p61/abs2 -/
def bekanntgabeErfuellt (dauernderAushang hinweisBeiJederZahlung : Bool) : Bool :=
  dauernderAushang && hinweisBeiJederZahlung

/-- Bis zur nächsten Zahlung `ja`, einen Tag danach nur ohne Verschulden. Auf das nachgezahlte Entgelt immer. -/
theorem asvg_abzugsrecht60 :
    abzugZulaessig false ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ .nein = .ja ∧
    abzugZulaessig false ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ .nein = .nein ∧
    abzugZulaessig false ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ .ja = .ja ∧
    abzugZulaessig false ⟨2026, 3, 16⟩ ⟨2026, 3, 15⟩ .offen = .offen ∧
    abzugZulaessig true ⟨2027, 3, 16⟩ ⟨2026, 3, 15⟩ .nein = .ja := by decide

/-- Zwölf Monate nachbezahlte Überstunden: auf sie selbst unbeschränkt, auch bei Verschulden. Für schon ausgezahltes Entgelt
    Grenze bei 200 Euro für zwei Zeiträume; der laufende Beitrag bleibt immer abziehbar. -/
theorem asvg_nachzahlungAbzug60 :
    let spaet : Datum := ⟨2026, 3, 16⟩
    let naechste : Datum := ⟨2026, 3, 15⟩
    nachzahlungAbzug true spaet naechste .nein 120000 10000 20000 = .ja ∧
    nachzahlungAbzug false spaet naechste .ja 10000 10000 20000 = .ja ∧
    nachzahlungAbzug false spaet naechste .ja 10001 10000 20000 = .nein ∧
    nachzahlungAbzug false spaet naechste .ja 20000 0 20000 = .ja ∧
    nachzahlungAbzug false spaet naechste .ja 20001 0 20000 = .nein ∧
    nachzahlungAbzug false spaet naechste .nein 1 10000 20000 = .nein ∧
    nachzahlungAbzug false spaet naechste .nein 0 30000 20000 = .ja ∧
    nachzahlungAbzug false naechste naechste .nein 15000 10000 20000 = .ja ∧
    nachzahlungAbzug false spaet naechste .offen 1 1 20000 = .offen := by decide

/-- Leistungen Dritter und Verdienstentgang führen je für sich zur Vereinbarung. -/
theorem asvg_einzugsweg60 :
    einzugsweg true false = .nachVereinbarung ∧ einzugsweg false true = .nachVereinbarung ∧
    einzugsweg false false = .abzugVomBarentgelt := by decide

/-- Sonderbeitrag nur von der Sonderzahlung. -/
theorem asvg_sonderbeitragAbzug60 :
    sonderbeitragAbzugZulaessig .sonderzahlung = true ∧ sonderbeitragAbzugZulaessig .laufendesEntgelt = false := by decide

/-- Anordnung bei Rückstand trennt die Zahlung; ohne Anordnung zahlt der Dienstgeber alles. -/
theorem asvg_getrennteEinzahlung61 :
    zahlweise true true = some .getrennt ∧ zahlweise false true = some .dienstgeberGesamt ∧
    zahlweise true false = none := by decide

/-- Aushang und Hinweis müssen beide vorliegen. -/
theorem asvg_bekanntgabe61 :
    bekanntgabeErfuellt true true = true ∧ bekanntgabeErfuellt true false = false ∧
    bekanntgabeErfuellt false true = false := by decide

end AustrianLawLean.ASVG.Lohnabzug60
