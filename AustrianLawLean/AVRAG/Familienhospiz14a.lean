import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Sterbebegleitung, Begleitung schwer kranker Kinder und Rehabilitation eines Kindes (§§ 14a, 14b, 14e AVRAG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Arbeitsvertragsrechts-Anpassungsgesetz (Gesetzesnummer `10008872`): § 14a (`NOR40151314`), § 14b
(`NOR40255843`), § 14e (`NOR40260835`). Die Fassung zum 1. Juli 2027 ist wortgleich.

Zitate:
* **§ 14a Abs 1 Satz 1 AVRAG:** „Der Arbeitnehmer kann schriftlich eine Herabsetzung, eine Änderung der Lage der Normalarbeitszeit oder eine Freistellung gegen Entfall des
  Arbeitsentgelts zum Zwecke der Sterbebegleitung eines nahen Angehörigen im Sinne des § 16 Abs. 1 letzter Satz UrlG für einen bestimmten, drei Monate nicht übersteigenden
  Zeitraum unter Bekanntgabe von Beginn und Dauer verlangen, auch wenn kein gemeinsamer Haushalt mit dem nahen Angehörigen gegeben ist.“
* **§ 14a Abs 3 Satz 2 AVRAG:** „Die Maßnahme wird wirksam, sofern nicht der Arbeitgeber binnen fünf Arbeitstagen - bei einer Verlängerung binnen zehn Arbeitstagen - ab Zugang
  der schriftlichen Bekanntgabe Klage gegen die Wirksamkeit der Maßnahme sowie deren Verlängerung beim zuständigen Arbeits- und Sozialgericht erhebt.“
* **§ 14b Satz 2 AVRAG:** „Abweichend von § 14a Abs. 1 kann die Maßnahme zunächst für einen bestimmten, fünf Monate nicht übersteigenden Zeitraum verlangt werden; bei einer
  Verlängerung der Maßnahme darf die Gesamtdauer der Maßnahme neun Monate nicht überschreiten.“
* **§ 14e Abs 1 AVRAG** (Auszug): „… welches das 14. Lebensjahr noch nicht vollendet hat und dem vom zuständigen Träger der Sozialversicherung oder vom Land im Rahmen der
  Behindertenhilfe ein stationärer Aufenthalt im Rahmen einer Rehabilitationseinrichtung bewilligt wurde, haben für höchstens vier Wochen pro Kalenderjahr zum Zweck der
  notwendigen Begleitung des Kindes Anspruch auf Freistellung von der Arbeitsleistung gegen Entfall des Entgelts.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Annahmen

Monate als ganze Zahlen. Die Arbeitstage zählt der Aufrufer (welche Tage im Betrieb Arbeitstage sind, ist eine Tatsache des Vertrags).

## Nicht modelliert

* @nicht-modelliert 10008872/p14a/abs2/satz1: Glaubhaftmachung des Grundes; Beweisfrage.
* @nicht-modelliert 10008872/p14a/abs2/satz2: Bescheinigung über das Verwandtschaftsverhältnis auf Verlangen.
* @nicht-modelliert 10008872/p14a/abs3/satz3: Maßstab der Entscheidung des Gerichts (betriebliche Erfordernisse, Interessen); offene Wertung.
* @nicht-modelliert 10008872/p14a/abs3/satz4: Verfahrensregeln (Kostenersatz, Berufung).
* @nicht-modelliert 10008872/p14a/abs3/satz6: Verweis auf die Regeln über einstweilige Verfügungen.
* @nicht-modelliert 10008872/p14a/abs4/satz1: Pflicht zur Bekanntgabe des Wegfalls.
* @nicht-modelliert 10008872/p14a/abs4/satz2: vorzeitige Rückkehr auf Verlangen der Arbeitnehmerin oder des Arbeitnehmers.
* @nicht-modelliert 10008872/p14a/abs4/satz3: vorzeitige Rückkehr auf Verlangen des Arbeitgebers.
* @nicht-modelliert 10008872/p14a/abs5/satz1: Urlaubsausmaß.
* @nicht-modelliert 10008872/p14a/abs5/satz2: Rundung des Urlaubsausmaßes.
* @nicht-modelliert 10008872/p14a/abs6/satz1: Sonderzahlungen.
* @nicht-modelliert 10008872/p14a/abs6/satz2: günstigere Regelungen bleiben unberührt.
* @nicht-modelliert 10008872/p14a/abs7/satz1: Abfertigung.
* @nicht-modelliert 10008872/p14a/abs7/satz2: Abfertigung nach dem BUAG.
* @nicht-modelliert 10008872/p14a/abs7/satz3: Ersatzleistung nach dem UrlG.
* @nicht-modelliert 10008872/p14a/abs7/satz4: aufgehobener Absatz.
* @nicht-modelliert 10008872/p14e/abs2/satz2: Höchstdauer bei gleichzeitiger Inanspruchnahme beider Elternteile (zusammen höchstens vier Wochen).
* @nicht-modelliert 10008872/p14e/abs2/satz3: Teilung zwischen den Betreuungspersonen.
* @nicht-modelliert 10008872/p14e/abs2/satz4: Ausschluss der Pflegefreistellung für denselben Anlass.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 14b, 14e AVRAG (Sterbebegleitung, Begleitung schwer kranker Kinder, Rehabilitation) | `familienhospiz_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.AVRAG.Familienhospiz14a

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer begleitet wird: nahe Angehörige nach § 16 Abs 1 letzter Satz UrlG (Ehe- und eingetragene Partner, gerade Linie, Wahl- und Pflegekinder, im Haushalt lebende Kinder
des Partners, Lebensgefährten) oder der erweiterte Kreis des § 14a Abs 1 Satz 2 (Geschwister, Schwiegereltern, Schwiegerkinder, Wahl- und Pflegeeltern, leibliche Kinder
des Ehegatten oder Lebensgefährten). -/
inductive Kreis where
  | urlg16
  | erweitert
  | andere
  deriving DecidableEq, Repr

/-- **§ 14a Abs 1 Satz 1 und 2:** Für diese Angehörigen kann die Sterbebegleitung verlangt werden.
    @key 10008872/p14a/abs1/satz1
    @key 10008872/p14a/abs1/satz2 -/
def angehoerigFuerSterbebegleitung : Kreis → Bool
  | .urlg16 => true
  | .erweitert => true
  | .andere => false

/-- **§ 14a Abs 1:** Ein gemeinsamer Haushalt ist nicht nötig.
    @key 10008872/p14a/abs1/satz1 -/
def sterbebegleitungVerlangbar (k : Kreis) (_gemeinsamerHaushalt schriftlich : Bool) : Bool := angehoerigFuerSterbebegleitung k && schriftlich

/-- **§ 14a Abs 1 Satz 1 und 3, § 14b Satz 2:** Höchstdauer in Monaten, zuerst und insgesamt: Sterbebegleitung drei und sechs, schwer krankes Kind fünf und neun.
    @key 10008872/p14a/abs1/satz3
    @key 10008872/p14b/t1/satz1
    @key 10008872/p14b/t1/satz2 -/
def hoechstdauer (kind : Bool) : Nat × Nat := if kind then (5, 9) else (3, 6)

/-- **§ 14b Satz 3:** Nach voller Ausschöpfung höchstens zweimal erneut je höchstens neun Monate, bei einer weiteren medizinisch notwendigen Therapie (Wertung).
    @key 10008872/p14b/t1/satz3 -/
def erneutMoeglich (ausgeschoepft : Bool) (bisherErneut : Nat) (weitereTherapie : Wertung) : Wertung :=
  if ausgeschoepft = false || 2 ≤ bisherErneut then .nein else weitereTherapie

/-- **§ 14a Abs 3 Satz 1 und 2:** Frühester Beginn und Klagefrist des Arbeitgebers in Arbeitstagen: fünf, bei der Verlängerung zehn.
    @key 10008872/p14a/abs3/satz1
    @key 10008872/p14a/abs3/satz2 -/
def arbeitstage (verlaengerung : Bool) : Nat := if verlaengerung then 10 else 5

/-- **§ 14a Abs 3 Satz 5:** Bis zur Entscheidung des Gerichts darf die Maßnahme vorgenommen werden, außer das Gericht hat sie mit einstweiliger Verfügung untersagt.
    @key 10008872/p14a/abs3/satz5 -/
def vorlaeufigZulaessig (einstweiligUntersagt : Bool) : Bool := !einstweiligUntersagt

/-- **§ 14e Abs 1:** Anspruch auf Freistellung zur Begleitung eines Kindes zur Rehabilitation: Kind unter 14, stationärer Aufenthalt bewilligt. Höchstens vier Wochen je
Kalenderjahr.
    @key 10008872/p14e/abs1 -/
def rehaAnspruch (alter : Nat) (bewilligt : Bool) : Bool := decide (alter < 14) && bewilligt

/-- **§ 14e Abs 1:** Höchstens vier Wochen je Kalenderjahr.
    @key 10008872/p14e/abs1 -/
def rehaHoechstWochen : Nat := 4

/-- **§ 14e Abs 2 Satz 1:** Beide Elternteile gleichzeitig nur, wenn therapeutisch notwendig (Wertung).
    @key 10008872/p14e/abs2/satz1 -/
def gleichzeitigZulaessig (beideZugleich : Bool) (therapeutischNotwendig : Wertung) : Wertung := if beideZugleich then therapeutischNotwendig else .ja

/-- **§ 14e Abs 3:** Die Bewilligung ist spätestens eine Woche nach ihrem Zugang vorzulegen.
    @key 10008872/p14e/abs3 -/
def rehaVorlageTage : Nat := 7

/-- Beispiele für alle Funktionen. -/
theorem familienhospiz_beispiele :
    sterbebegleitungVerlangbar .erweitert false true = true ∧ sterbebegleitungVerlangbar .andere true true = false ∧
    sterbebegleitungVerlangbar .urlg16 false false = false ∧
    sterbebegleitungVerlangbar .urlg16 false true = true ∧
    hoechstdauer false = (3, 6) ∧ hoechstdauer true = (5, 9) ∧
    erneutMoeglich true 1 .offen = .offen ∧ erneutMoeglich true 2 .ja = .nein ∧ erneutMoeglich false 0 .ja = .nein ∧
    arbeitstage false = 5 ∧ arbeitstage true = 10 ∧ vorlaeufigZulaessig false = true ∧ vorlaeufigZulaessig true = false ∧
    rehaAnspruch 13 true = true ∧ rehaAnspruch 14 true = false ∧ rehaHoechstWochen = 4 ∧ gleichzeitigZulaessig true .nein = .nein ∧ gleichzeitigZulaessig true .offen = .offen ∧ gleichzeitigZulaessig false .nein = .ja ∧ rehaVorlageTage = 7 := by
  decide

end AustrianLawLean.AVRAG.Familienhospiz14a
