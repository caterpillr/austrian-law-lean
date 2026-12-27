import AustrianLawLean.FLAG.Ausschluss
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Erhöhte Familienbeihilfe: Antrag, Gutachten, neue Prüfung (§ 8 Abs 5 bis 7, 9 und 10, § 10 Abs 1 FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 8 (`NOR40269646`), § 10 (`NOR40169865`).

* **Eigener Antrag:** Der Zuschlag für ein erheblich behindertes Kind kommt nicht von selbst, auch wenn die Familienbeihilfe schon läuft.
* **Nachweis:** Das Sozialministeriumservice bescheinigt den Grad der Behinderung nach einem ärztlichen Gutachten. Hat es die Daten schon aus dem Verfahren zum Behindertenpass, entfällt die Bescheinigung.
* **Kosten:** Das Gutachten zahlt der Familienlastenausgleichsfonds, nicht die Familie. Das ganze Gutachten bekommt nur, wer den Antrag stellt, nicht das Finanzamt.
* **Neue Prüfung** spätestens alle fünf Jahre, wenn sich etwas ändern kann.
* **Verdient ein dauernd erwerbsunfähiges Kind zu viel,** ruht der Zuschlag für das Jahr und lebt später wieder auf.

Wann ein Kind erheblich behindert ist, rechnet `FLAG.Ausschluss.erheblichBehindert`; die Höhe des Zuschlags steht in `FLAG.Familienbeihilfe`.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §8 Abs6`: 69 Treffer, 20 gelesen; `§8 Abs5`: 30 Treffer, 10 gelesen; `§8 Abs6a`: keiner) und des VfGH (`FamilienlastenausgleichsG §8`, 10 gelesen).

* **VwGH Ra 2023/16/0133** (`ECLI:AT:VWGH:2024:RA2023160133.L01`): Die Behörde ist an die Gutachten »gebunden« und darf nur prüfen, »ob sie schlüssig und vollständig und im Falle mehrerer Gutachten nicht einander widersprechend waren«.
* **VwGH Ra 2025/16/0008** (`ECLI:AT:VWGH:2025:RA2025160008.L03`): Ob ein Gutachten unschlüssig ist, entscheiden Finanzamt und Verwaltungsgericht. Nach »entsprechend qualifizierter Auseinandersetzung« können sie davon abgehen.
* **VwGH Ra 2023/16/0077** (`ECLI:AT:VWGH:2025:RA2023160077.L03`): Kann der Sachverständige nicht sagen, seit wann jemand erwerbsunfähig ist, darf das Gericht das nicht aus eigenen Überlegungen feststellen.
* **VwGH 2013/16/0170** (`ECLI:AT:VWGH:2015:2013160170.X01`): Maßgeblich ist, wann die Behinderung »einen Grad von mindestens 50 v.H. erreicht«, nicht wann die Krankheit begonnen hat.
* **VwGH 2013/16/0049** (`ECLI:AT:VWGH:2015:2013160049.X02`): Die »regelmäßige Einnahme von Medikamenten« genügt nicht.
* **VfGH B 700/07** (Entscheidung vom 10. Dezember 2007, Leitsatz im RIS): Die Behörde darf den Zuschlag nicht ohne Gutachten ablehnen, nur weil jemand arbeitet.

## Befunde

* **Ohne eigenen Antrag kein Zuschlag** (`erhoeht_nur_auf_antrag`).
* **Genau 17 212 Euro** (`erhoeht_genau_an_der_grenze`): Der Zuschlag entfällt erst, wenn das Einkommen die Grenze „übersteigt“. Wieder auflebt er nach dem Wortlaut erst, wenn es „unter“ der Grenze liegt. Wer nach einem Wegfall im nächsten Jahr genau 17 212 Euro hat, fällt dazwischen. Das Modell sagt `offen`.

## Auslegung

* **Andere Nachweise:** Ein Befund des eigenen Arztes ersetzt die Bescheinigung nicht. Er hilft aber dem Gutachter.
* **Ab 2029** steigt die Einkommensgrenze wieder (§ 16 Abs 1a, § 55 Abs 68). Den Betrag kennt noch niemand, das Modell gibt deshalb `none`.
* **Unschlüssiges Gutachten:** Das Ergebnis ist `offen`, weil Finanzamt und Gericht dann ergänzen lassen oder davon abgehen können.
* **Fünf Jahre** rechnet das Modell ab dem Tag der letzten Feststellung.

## Nicht modelliert

* Wie der Grad der Behinderung eingeschätzt wird (Einschätzungsverordnung).
* @nicht-modelliert 10008220/p8/abs1: Höhe nach Zahl und Alter der Kinder, gerechnet in `FLAG/Familienbeihilfe.lean`
* @nicht-modelliert 10008220/p8/abs2: Beträge, gerechnet in `FLAG/Familienbeihilfe.lean`
* @nicht-modelliert 10008220/p8/abs3: Geschwisterstaffel, gerechnet in `FLAG/Familienbeihilfe.lean`
* @nicht-modelliert 10008220/p8/abs4: Höhe des Zuschlags, gerechnet in `FLAG/Familienbeihilfe.lean`
* @nicht-modelliert 10008220/p8/abs5/satz4: Einschätzungsverordnung
* @nicht-modelliert 10008220/p8/abs7: Verweis: Dasselbe gilt für Vollwaisen, die die Beihilfe selbst bekommen
* @nicht-modelliert 10008220/p8/abs8: Schulstartgeld, gerechnet in `FLAG/Familienbeihilfe.lean`
* @nicht-modelliert 10008220/p8/abs9/satz2: Mittel aus dem COVID-19-Krisenbewältigungsfonds
* @nicht-modelliert 10008220/p10/abs2: Beginn und Ende nach Monaten, gerechnet in `FLAG/Kalender.lean`
* @nicht-modelliert 10008220/p10/abs3: fünf Jahre rückwirkend, gerechnet in `FLAG/Familienbeihilfe.lean`; Verjährung nach § 209 Abs 3 BAO
* @nicht-modelliert 10008220/p10/abs4: je Monat nur einmal, siehe `FLAG/Auszahlung.lean` zu § 7
* @nicht-modelliert 10008220/p10/abs5: Antrag ab 16, siehe `Altersgrenzen/Uebersicht.lean`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 5 bis 7, 9, 10, 10 Abs 1 FLAG 1967: erhöhte Familienbeihilfe, Gutachten, neue Prüfung, Einmalzahlungen | `erhoeht_nur_auf_antrag`, `erhoeht_nachweis`, `erhoeht_gutachten_bei_familie`, `erhoeht_neue_pruefung`, `erhoeht_genau_an_der_grenze`, `erhoeht_einmalzahlungen`

namespace AustrianLawLean.FLAG.ErhoehteBeihilfe

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Womit die Behinderung belegt werden soll. -/
inductive Nachweis where
  /-- Bescheinigung des Sozialministeriumservice nach einem ärztlichen Gutachten. `schluessig`: Das Gutachten ist schlüssig, vollständig und ohne Widerspruch zu anderen. -/
  | bescheinigung (schluessig : Wertung)
  /-- Das Sozialministeriumservice hat die Daten aus dem Verfahren zum Behindertenpass übermittelt (§ 40 BBG). -/
  | behindertenpass
  /-- Befund oder Attest eines anderen Arztes. -/
  | eigenerArzt
  deriving DecidableEq, Repr

/-- § 8 Abs 6 Satz 1 und 4: Genügt dieser Nachweis dem Finanzamt?
    * @key 10008220/p8/abs6/satz1
    * @key 10008220/p8/abs6/satz4 -/
def Nachweis.genuegt : Nachweis → Wertung
  | .bescheinigung schluessig => if schluessig = ja then ja else offen
  | .behindertenpass => ja
  | .eigenerArzt => nein

/-- § 8 Abs 5 und 6, § 10 Abs 1: Gibt es zur Familienbeihilfe den Zuschlag? `grundbeihilfe`: Für das Kind steht Familienbeihilfe zu. `eigenerAntrag`: Der Zuschlag ist eigens beantragt.
    * @key 10008220/p8/abs5/satz1
    * @key 10008220/p8/abs5/satz2
    * @key 10008220/p8/abs5/satz3
    * @key 10008220/p10/abs1 -/
def zuschlag (stichtag : Datum) (grundbeihilfe eigenerAntrag : Bool) (beeintraechtigung : Wertung) (monate grad : Nat) (dauerndAusserstande : Wertung) (n : Nachweis) : Option Wertung :=
  (Ausschluss.erheblichBehindert stichtag beeintraechtigung monate grad dauerndAusserstande).map (fun w => und (ofBool (grundbeihilfe && eigenerAntrag)) (und w n.genuegt))

/-- Wer mit dem Verfahren zu tun hat. -/
inductive Beteiligter where
  | antragsteller | finanzamt
  deriving DecidableEq, Repr

/-- § 8 Abs 6 Satz 2 und 3: Wem schickt das Sozialministeriumservice das ganze Gutachten? Die Kosten trägt der Familienlastenausgleichsfonds.
    * @key 10008220/p8/abs6/satz2
    * @key 10008220/p8/abs6/satz3 -/
def bekommtGutachten : Beteiligter → Bool
  | .antragsteller => true
  | .finanzamt => false

/-- § 8 Abs 5 Satz 5, Abs 6a Satz 3: Bis wann ist spätestens neu festzustellen? `none`: Es ist keine neue Feststellung nötig. `dauerzustand`: Die dauernde Erwerbsunfähigkeit ist als Dauerzustand festgestellt.
    * @key 10008220/p8/abs5/satz5
    * @key 10008220/p8/abs6a/satz3 -/
def neuePruefungBis (letzteFeststellung : Datum) (aenderungMoeglich dauerzustand : Bool) : Option Datum :=
  if aenderungMoeglich && !dauerzustand then some (letzteFeststellung.plusJahre 5) else none

/-- § 8 Abs 6a Satz 1 und 2: Steht der Zuschlag in diesem Kalenderjahr zu, soweit es nach Abs 6a auf das Einkommen des Kindes ankommt? `erwerbsunfaehigFestgestellt`: Die dauernde Erwerbsunfähigkeit nach § 2 Abs 1 lit c ist festgestellt; nur dann gilt Abs 6a. `vorherWeggefallen`: Im Jahr davor lag das Einkommen über der Grenze. `none` vor 2026 und ab 2029.
    * @key 10008220/p8/abs6a/satz1
    * @key 10008220/p8/abs6a/satz2 -/
def zuschlagNachEinkommen (jahr : Nat) (erwerbsunfaehigFestgestellt : Bool) (einkommenEuro : Nat) (vorherWeggefallen : Bool) : Option Wertung :=
  if 2028 < jahr then none
  else (Ausschluss.erhoehungBleibt jahr einkommenEuro).map (fun bleibt =>
    if !erwerbsunfaehigFestgestellt then ja else if bleibt && vorherWeggefallen && einkommenEuro == 17212 then offen else ofBool bleibt)

/-- § 8 Abs 9 und 10: Einmalzahlung je Kind in Euro in diesem Monat.
    * @key 10008220/p8/abs9/satz1
    * @key 10008220/p8/abs10 -/
def einmalzahlungEuro (jahr monat : Nat) : Nat :=
  if jahr = 2020 ∧ monat = 9 then 360 else if jahr = 2022 ∧ monat = 8 then 180 else 0

/-- Befund: Ohne eigenen Antrag gibt es den Zuschlag nicht, auch bei hohem Grad der Behinderung. -/
theorem erhoeht_nur_auf_antrag :
    zuschlag ⟨2027, 1, 11⟩ true true ja 12 60 nein (.bescheinigung ja) = some ja ∧ zuschlag ⟨2027, 1, 11⟩ true false ja 12 60 nein (.bescheinigung ja) = some nein ∧ zuschlag ⟨2027, 1, 11⟩ false true ja 12 60 nein (.bescheinigung ja) = some nein := by
  decide

/-- Der Grad muss mindestens 50 Prozent sein, die Beeinträchtigung länger als sechs Monate dauern. Ein Attest des eigenen Arztes genügt nicht. -/
theorem erhoeht_nachweis :
    zuschlag ⟨2027, 1, 11⟩ true true ja 7 50 nein (.bescheinigung ja) = some ja ∧ zuschlag ⟨2027, 1, 11⟩ true true ja 7 49 nein (.bescheinigung ja) = some nein ∧ zuschlag ⟨2027, 1, 11⟩ true true ja 6 50 nein (.bescheinigung ja) = some nein ∧
    zuschlag ⟨2027, 1, 11⟩ true true ja 7 30 ja (.bescheinigung ja) = some ja ∧ zuschlag ⟨2027, 1, 11⟩ true true ja 7 50 nein .behindertenpass = some ja ∧ zuschlag ⟨2027, 1, 11⟩ true true ja 7 50 nein .eigenerArzt = some nein ∧
    zuschlag ⟨2027, 1, 11⟩ true true ja 7 50 nein (.bescheinigung nein) = some offen ∧ zuschlag ⟨2027, 1, 11⟩ true true ja 7 50 nein (.bescheinigung offen) = some offen := by
  decide

/-- Das ganze Gutachten geht an die Familie, nicht an das Finanzamt. -/
theorem erhoeht_gutachten_bei_familie : bekommtGutachten .antragsteller = true ∧ bekommtGutachten .finanzamt = false := by decide

/-- Kann sich etwas ändern, wird spätestens nach fünf Jahren neu geprüft, bei einem Dauerzustand nicht. -/
theorem erhoeht_neue_pruefung :
    neuePruefungBis ⟨2024, 6, 12⟩ true false = some ⟨2029, 6, 12⟩ ∧ neuePruefungBis ⟨2024, 6, 12⟩ false false = none ∧ neuePruefungBis ⟨2024, 6, 12⟩ true true = none := by
  decide

/-- Befund: Mit genau 17 212 Euro bleibt der Zuschlag, wenn er bisher zustand. Ob er nach einem Wegfall damit wieder auflebt, ist offen. Ohne festgestellte dauernde Erwerbsunfähigkeit nimmt Abs 6a den Zuschlag nicht. -/
theorem erhoeht_genau_an_der_grenze :
    zuschlagNachEinkommen 2027 true 17212 false = some ja ∧ zuschlagNachEinkommen 2027 true 17213 false = some nein ∧ zuschlagNachEinkommen 2027 true 17212 true = some offen ∧ zuschlagNachEinkommen 2027 true 17211 true = some ja ∧ zuschlagNachEinkommen 2027 true 17213 true = some nein ∧
    zuschlagNachEinkommen 2027 false 17213 true = some ja ∧ zuschlagNachEinkommen 2025 false 1 false = none ∧ zuschlagNachEinkommen 2028 true 17300 false = some nein ∧ zuschlagNachEinkommen 2029 true 17300 false = none := by
  decide

/-- Im September 2020 gab es 360 Euro je Kind, im August 2022 180 Euro. -/
theorem erhoeht_einmalzahlungen :
    [(2020, 8), (2020, 9), (2020, 10), (2021, 9), (2022, 7), (2022, 8), (2022, 9), (2023, 8)].map (fun p => einmalzahlungEuro p.1 p.2) = [0, 360, 0, 0, 0, 180, 0, 0] := by
  decide

end AustrianLawLean.FLAG.ErhoehteBeihilfe
