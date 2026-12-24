import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Einfriedungen, Weiden, Pflügen, Arbeiten und verbotene Maßnahmen (§§ 50, 52, 53, 54, 56)

Fassung: RIS, Landesrecht Kärnten, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. Geltende Dokumente: § 50 `LKT40011383`,
§ 52 `LKT40011385`, § 53 `LKT40011386`, § 54 `LKT40011387` (gültig ab 10. 3. 2017), § 56 `LKT40018196` (gültig ab 1. 7. 2023, LGBl. Nr. 44/2023).
Zitate (RIS, Landesrecht Kärnten, Gesetzesnummer 20000303):
* **§ 50:** „An Einfriedungen, die vom Straßenrand (§ 7 Abs. 3) nicht mehr als zwei Meter entfernt sind, dürfen Stacheln oder Stacheldraht nur ab einer Mindesthöhe von zwei Metern von der Straßenfläche gemessen und nur in einer jede Gefährdung der Vorübergehenden ausschließenden Weise angebracht werden. Dies gilt in gleicher Weise für überregionale Radverkehrswege.“
* **§ 52:** „Das Weiden des Viehs auf den Banketten, Böschungen und Gräben der öffentlichen Straßen, ausgenommen überregionalen Radverkehrswegen, ist verboten.“
* **§ 53 Abs 1:** „Auf den gegen eine öffentliche Straße, ausgenommen einen Radverkehrsweg, nicht eingefriedeten Grundstücken darf innerhalb einer Entfernung von vier Metern vom Straßenrand (§ 7 Abs. 3) nur gleichlaufend zu diesem gepflügt werden.“
* **§ 53 Abs 2:** „Das Einackern der Straßengräben ist verboten.“
* **§ 54 Abs 1:** „Baumfällungen, Sprengungen, Grab- und Bohrarbeiten oder ähnliche Verrichtungen auf den einer öffentlichen Straße benachbarten Grundstücken bedürfen – unbeschadet der nach den Straßenverkehrsvorschriften und nach anderen Vorschriften erforderlichen Genehmigung – der Zustimmung der Straßenverwaltung, wenn diese Verrichtungen den Verkehr oder den Bestand oder den Erhaltungszustand der Straße gefährden können.“
* **§ 56 Abs 2:** „Die Benützung öffentlicher Straßen als Lagerplatz für Baustoffe, Erde, Schnee, Dünger, Gerätschaften und ähnliches ist verboten. Hiervon können nur bei Bauten an der Straße und im Notfall von der Straßenverwaltung Ausnahmen gestattet werden.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026: `LStG Krnt 2017` § 50, § 53, § 54 und § 56, je 0 Treffer; ebenso `K-StrG 2017` §§ 50 und 56. OGH, VfGH und Entscheidungstexte nicht abgefragt. Für § 52 ebenfalls 0 Treffer.
Im Entscheidungstext (keine Rechtssatzsuche) VwGH Ra 2026/06/0065, ECLI:AT:VWGH:2026:RA2026060065.L00, findet ein Auftrag zur Beseitigung eines teilweise auf
Straßengrund stehenden Bauzauns sowohl in § 49 als auch in § 56 K-StrG 2017 Deckung; § 56 Abs 3 ist hier nicht modelliert.

## Geltungsbeginn

Die Funktionen mit Stichtag (`…Am`) sagen `none` vor dem 10. 3. 2017 (Wiederverlautbarung als K-StrG 2017; die §§ 50 bis 54 führt das RIS
ohne frühere Fassung), für § 56 vor dem 1. 7. 2023 (frühere Fassung ab 10. 3. 2017, nicht ausgewertet).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **„bei Bauten an der Straße und im Notfall“ (§ 56 Abs 2 Satz 2):** Das kann beide Voraussetzungen zugleich verlangen oder zwei Fälle nennen. `lagerAusnahmeMoeglich` antwortet bei genau einer Voraussetzung `offen`.

## Befunde

* **Stacheldraht ist innerhalb von zwei Metern vom Straßenrand erst ab zwei Metern Höhe erlaubt, und nur gefährdungsfrei (`stacheldraht_niedrig_unzulaessig`).**
* **Außerhalb der vier Meter regelt § 53 Abs 1 die Pflugrichtung nicht (`ausserhalb_vier_meter_nicht_erfasst`).**

## Nicht modelliert

* @nicht-modelliert 20000303/p50/t1/satz1: Gestaltungsgebot (nicht gefährdend, nicht störend), in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p54/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p56/abs1: Ableitungsverbot und Schneeentfernung, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000303/p56/abs2a: Behinderungsverbot; die Strafe dafür steht in `KtnStrG/Strafen.lean` (§ 72 Abs 1 lit b)
* @nicht-modelliert 20000303/p56/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit): Beseitigungsauftrag auf Antrag der Straßenverwaltung
* § 50 Satz 1 (Ausführung, die die Straße nicht gefährdet und das Straßenbild nicht stört), § 51 (Bäume, Sträucher und Hecken), § 55 (Benützung von Straßengut).
* § 54 Abs 2 (Abstand bei Materiallagerung als Wertung der Beeinträchtigung), § 56 Abs 2a (Behinderung des Gemeingebrauchs; nur Tatsache der Tat) und Abs 3 (Beseitigung).
-/

-- Modultabelle: §§ 50, 52, 53, 54, 56 Kärntner Straßengesetz 2017 (Stacheldraht, Weiden, Pflügen, Zustimmung zu Arbeiten, Lagerplatz) | `stacheldraht_niedrig_unzulaessig`, `ausserhalb_vier_meter_nicht_erfasst`, `lagerausnahme_beides`

namespace AustrianLawLean.KtnStrG.Anrainer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt die modellierte Fassung (10. 3. 2017, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2017, 3, 10⟩
/-- Ab diesem Tag gilt die modellierte Fassung (1. 7. 2023, siehe `## Geltungsbeginn`). -/
def giltAb56 : Datum := ⟨2023, 7, 1⟩

/-- Die Art der Straße, soweit die §§ 50 bis 56 sie unterscheiden. -/
inductive Strasse where
  /-- Überregionaler Radverkehrsweg. -/
  | ueberregionalerRadweg
  /-- Sonstiger Radverkehrsweg. -/
  | radverkehrsweg
  /-- Jede andere öffentliche Straße. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Zulässigkeit einer Handlung. -/
inductive Ergebnis where
  /-- Nach der Bestimmung erlaubt. -/
  | zulaessig
  /-- Verboten. -/
  | verboten
  /-- Die Bestimmung nennt den Fall nicht. -/
  | nichtErfasst
  /-- Es hängt an einer offenen Frage. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 50 Satz 2 und 3**: Stacheln und Stacheldraht an Einfriedungen, die nicht mehr als 200 cm vom Straßenrand entfernt sind, nur ab
    200 cm Höhe über der Straßenfläche und gefährdungsfrei. Ob die Anbringung jede Gefährdung ausschließt, sagt der Aufrufer (`gefaehrdungsfrei`).
    Weiter entfernte Einfriedungen regelt § 50 nicht.
    @key 20000303/p50/t1/satz2
    @key 20000303/p50/t1/satz3 -/
def stacheldraht (abstandCm hoeheCm : Nat) (gefaehrdungsfrei : Bool) : Ergebnis :=
  if 200 < abstandCm then .nichtErfasst
  else if 200 ≤ hoeheCm && gefaehrdungsfrei then .zulaessig else .verboten

/-- **§ 52**: Weiden auf Bankett, Böschung oder Graben einer öffentlichen Straße ist verboten; überregionale Radverkehrswege sind
    ausgenommen.
    @key 20000303/p52 -/
def viehweide (strasse : Strasse) (aufBankettBoeschungGraben : Bool) : Ergebnis :=
  if strasse == .ueberregionalerRadweg then .nichtErfasst
  else if aufBankettBoeschungGraben then .verboten else .nichtErfasst

/-- **§ 53 Abs 1**: Auf gegen die Straße nicht eingefriedeten Grundstücken darf innerhalb von 400 cm vom Straßenrand nur gleichlaufend
    gepflügt werden (weiter entfernt sagt Abs 1 nichts: `nichtErfasst`); Radverkehrswege (beide Arten) sind ausgenommen. „innerhalb einer Entfernung von vier Metern“ schließt 400 cm ein
    (**Lesart**).
    @key 20000303/p53/abs1 -/
def pfluegen (strasse : Strasse) (eingefriedet gleichlaufend : Bool) (abstandCm : Nat) : Ergebnis :=
  if strasse != .sonstige || eingefriedet then .nichtErfasst
  else if 400 < abstandCm then .nichtErfasst
  else if gleichlaufend then .zulaessig else .verboten

/-- **§ 53 Abs 2**: Das Einackern der Straßengräben ist verboten.
    @key 20000303/p53/abs2 -/
def einackern (graben : Bool) : Ergebnis := if graben then .verboten else .nichtErfasst

/-- **§ 54 Abs 1**: Arbeiten auf Nachbargrundstücken brauchen die Zustimmung der Straßenverwaltung, wenn sie Verkehr, Bestand oder
    Erhaltungszustand gefährden können (je eine Wertung des Aufrufers).
    @key 20000303/p54/abs1 -/
def zustimmungNoetig (verkehr bestand erhaltung : Wertung) : Wertung := Wertung.oder verkehr (Wertung.oder bestand erhaltung)

/-- **§ 56 Abs 2 Satz 2**: Eine Ausnahme vom Lagerverbot kann nur die Straßenverwaltung gestatten, „bei Bauten an der Straße und im
    Notfall“. Beide Voraussetzungen erfüllt: möglich; keine: nicht; genau eine: offen (siehe `## Spannungen`).
    @key 20000303/p56/abs2/satz2 -/
def lagerAusnahmeMoeglich (bautenAnDerStrasse notfall : Bool) : Wertung :=
  if bautenAnDerStrasse && notfall then .ja else if !bautenAnDerStrasse && !notfall then .nein else .offen

/-- **§ 56 Abs 2 Satz 1 und 2**: Lagern auf der Straße ist verboten, außer die Straßenverwaltung hat eine zulässige Ausnahme
    gestattet.
    @key 20000303/p56/abs2/satz1 -/
def lagernAufStrasse (ausnahmeGestattet : Bool) (ausnahmeMoeglich : Wertung) : Ergebnis :=
  if !ausnahmeGestattet then .verboten
  else match ausnahmeMoeglich with
    | .ja => .zulaessig
    | .nein => .verboten
    | .offen => .offen

/-- **Stacheldraht unter zwei Metern Höhe ist nahe der Straße verboten**, auch wenn er gefährdungsfrei angebracht ist. -/
theorem stacheldraht_niedrig_unzulaessig (a h : Nat) (ha : a ≤ 200) (hh : h < 200) (g : Bool) : stacheldraht a h g = .verboten := by
  unfold stacheldraht
  rw [ite_eq_right (by omega), ite_eq_right (by simp; omega)]

/-- **Außerhalb der vier Meter sagt § 53 Abs 1 nichts über die Pflugrichtung.** -/
theorem ausserhalb_vier_meter_nicht_erfasst (a : Nat) (h : 400 < a) (g : Bool) : pfluegen .sonstige false g a = .nichtErfasst := by
  simp [pfluegen, h]

/-- **Die Ausnahme ist nur bei beiden Voraussetzungen sicher möglich.** -/
theorem lagerausnahme_beides (b n : Bool) : lagerAusnahmeMoeglich b n = .ja ↔ b = true ∧ n = true := by
  cases b <;> cases n <;> decide

example : stacheldraht 200 200 true = .zulaessig ∧ stacheldraht 200 199 true = .verboten ∧ stacheldraht 200 200 false = .verboten ∧
    stacheldraht 201 0 false = .nichtErfasst := by decide
example : viehweide .sonstige true = .verboten ∧ viehweide .radverkehrsweg true = .verboten ∧
    viehweide .ueberregionalerRadweg true = .nichtErfasst ∧ viehweide .sonstige false = .nichtErfasst := by decide
example : pfluegen .sonstige false false 400 = .verboten ∧ pfluegen .sonstige false false 401 = .nichtErfasst ∧
    pfluegen .sonstige false true 0 = .zulaessig ∧ pfluegen .sonstige true false 0 = .nichtErfasst ∧
    pfluegen .radverkehrsweg false false 0 = .nichtErfasst ∧ einackern true = .verboten ∧ einackern false = .nichtErfasst := by decide
example : zustimmungNoetig .ja .nein .nein = .ja ∧ zustimmungNoetig .nein .nein .nein = .nein ∧ zustimmungNoetig .nein .offen .nein = .offen ∧
    lagerAusnahmeMoeglich true true = .ja ∧ lagerAusnahmeMoeglich false false = .nein ∧ lagerAusnahmeMoeglich true false = .offen ∧
    lagernAufStrasse true .ja = .zulaessig ∧ lagernAufStrasse true .offen = .offen ∧
    lagernAufStrasse true .nein = .verboten ∧ lagernAufStrasse false .ja = .verboten := by decide

/-- `stacheldraht` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def stacheldrahtAm (tag : Datum) (abstandCm hoeheCm : Nat) (gefaehrdungsfrei : Bool) : Option Ergebnis :=
  if tag.lt giltAb then none else some (stacheldraht abstandCm hoeheCm gefaehrdungsfrei)

/-- `viehweide` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def viehweideAm (tag : Datum) (strasse : Strasse) (aufBankettBoeschungGraben : Bool) : Option Ergebnis :=
  if tag.lt giltAb then none else some (viehweide strasse aufBankettBoeschungGraben)

/-- `pfluegen` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def pfluegenAm (tag : Datum) (strasse : Strasse) (eingefriedet gleichlaufend : Bool) (abstandCm : Nat) : Option Ergebnis :=
  if tag.lt giltAb then none else some (pfluegen strasse eingefriedet gleichlaufend abstandCm)

/-- `lagernAufStrasse` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb56`). -/
def lagernAufStrasseAm (tag : Datum) (ausnahmeGestattet : Bool) (ausnahmeMoeglich : Wertung) : Option Ergebnis :=
  if tag.lt giltAb56 then none else some (lagernAufStrasse ausnahmeGestattet ausnahmeMoeglich)

example : stacheldrahtAm ⟨2017, 3, 9⟩ 100 300 true = none ∧ stacheldrahtAm ⟨2017, 3, 10⟩ 100 300 true = some .zulaessig ∧
    viehweideAm ⟨2020, 1, 1⟩ .sonstige true = some .verboten ∧ pfluegenAm ⟨2020, 1, 1⟩ .sonstige false false 400 = some .verboten ∧
    lagernAufStrasseAm ⟨2023, 6, 30⟩ true .ja = none ∧ lagernAufStrasseAm ⟨2023, 7, 1⟩ true .ja = some .zulaessig := by decide
example : stacheldraht 150 199 true = .verboten := stacheldraht_niedrig_unzulaessig 150 199 (by decide) (by decide) true
example : pfluegen .sonstige false false 500 = .nichtErfasst := ausserhalb_vier_meter_nicht_erfasst 500 (by decide) false

end AustrianLawLean.KtnStrG.Anrainer
