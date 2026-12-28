import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Mitsprache bei der Sicherheit: Sicherheitsvertrauensperson, Betriebsrat oder alle (§§ 11, 13 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 11 (`NOR40245745`), § 13 (`NOR12108910`).

Dazu aus der Verordnung über die Sicherheitsvertrauenspersonen (BGBl. Nr. 172/1996): § 3 (`NOR12111405`), § 6 (`NOR12111408`), § 7 (`NOR12111409`).

* **Wer mitredet:** der Betriebsrat, sonst die Sicherheitsvertrauensperson. Gibt es beide nicht, sind alle Beschäftigten anzuhören und zu beteiligen.
* **Frei von Weisungen:** Eine Sicherheitsvertrauensperson darf in dieser Aufgabe keine Weisungen bekommen.
* **Einsicht:** Sie darf die Schutzdokumente und die Aufzeichnungen über Arbeitsunfälle sehen.
* **Nachbesetzung:** Endet ihre Zeit, scheidet sie aus oder ist sie mehr als acht Wochen verhindert, ist binnen acht Wochen jemand zu bestellen (§§ 6 und 7 der Verordnung). In Saisonbetrieben sind es außerhalb der Saison drei Monate (§ 3 Abs 2).
* **Seit wann:** § 11 gilt in dieser Fassung seit 1. Juli 2022, § 13 seit 1. Jänner 1995.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §11` und `§13`.

* **OGH 9 ObA 141/08p** (RS0124791, zuletzt 8 ObA 22/25f vom 30. 9. 2025): Ob das Haftungsprivileg des § 333 ASVG für eine Sicherheitsvertrauensperson gilt, stellt sich nur, wenn der Unfall mit der Verletzung ihrer Pflichten aus § 11 zusammenhängt.

## Zweifel

* **Letzter Tag:** Fällt der letzte Tag der acht Wochen auf ein Wochenende oder einen Feiertag, sagt die Verordnung nichts. Bis zum rechnerischen Ende ist die Bestellung rechtzeitig, an den Tagen bis zum nächsten Werktag ist das Ergebnis `offen`.
* **Lange Verhinderung:** Die Verordnung sagt nicht, ab wann die acht Wochen dann laufen. Das Modell zählt ab dem Tag, an dem die Verhinderung mehr als acht Wochen dauert.

## Nicht modelliert

* @nicht-modelliert 10008910/p11/abs1: Aufgaben der Sicherheitsvertrauensperson.
* @nicht-modelliert 10008910/p11/abs2: Freiheit von Weisungen in dieser Aufgabe.
* @nicht-modelliert 10008910/p11/abs3: Recht, Maßnahmen zu verlangen.
* @nicht-modelliert 10008910/p11/abs4: allgemeine Pflicht, sie anzuhören.
* @nicht-modelliert 10008910/p11/abs5/satz1: Anhörung zu externen Präventivdiensten und Information vor jeder Bestellung oder Abberufung.
* @nicht-modelliert 10008910/p11/abs7/z3: Information über Überschreitungen von Grenzwerten.
* @nicht-modelliert 10008910/p11/abs7/z4: Information über Auflagen und Bewilligungen.
* @nicht-modelliert 10008910/p11/abs7/z5: Anhörung zu Informationen über Gefahren.
* @nicht-modelliert 10008910/p11/abs7/z6: Anhörung zur Information von Fremdfirmen.
* @nicht-modelliert 10008910/p11/abs8: Abstimmung auf Baustellen.
* @nicht-modelliert 10008910/p13/abs1: allgemeine Pflicht, alle anzuhören.
* @nicht-modelliert 10008910/p13/abs3: Abstimmung auf Baustellen.
* Ab wann und wie bestellt wird: `ASchG.Sicherheitsvertrauenspersonen`. Rechte des Betriebsrats: `ArbVG`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11, 13 ASchG: wer bei der Sicherheit mitredet, Einsicht, Nachbesetzung binnen acht Wochen | `ohne_vertretung_alle_beteiligen`, `einsicht_in_unfallaufzeichnungen`, `nachbesetzung_acht_wochen`

namespace AustrianLawLean.ASchG.Mitsprache

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Wer zu beteiligen ist. -/
inductive Wer where
  /-- Betriebsrat oder Personalvertretung, nach deren eigenen Vorschriften. -/
  | belegschaftsorgan
  | sicherheitsvertrauensperson
  | alle
  deriving DecidableEq, Repr

/-- § 11 Abs 6, § 13 Abs 2: Wer ist bei neuen Technologien, bei der Auswahl der Schutzausrüstung, bei der Beurteilung der Gefahren und bei der Planung der Unterweisung zu beteiligen? Mit Belegschaftsorgan nennt § 11 Abs 6 die Sicherheitsvertrauensperson nicht; anzuhören ist sie nach Abs 4 trotzdem.
    * @key 10008910/p11/abs6/satz1
    * @key 10008910/p11/abs6/z1
    * @key 10008910/p11/abs6/z2
    * @key 10008910/p11/abs6/z3
    * @key 10008910/p13/abs2 -/
def zuBeteiligen (belegschaftsorgan sicherheitsvertrauensperson : Bool) : Wer :=
  if belegschaftsorgan then .belegschaftsorgan else if sicherheitsvertrauensperson then .sicherheitsvertrauensperson else .alle

/-- § 11 Abs 5: Muss der Arbeitgeber die Bestellung oder Abberufung von Sicherheitsfachkräften, Arbeitsmedizinern, Ersthelfern und Brandschutzpersonen mit der Sicherheitsvertrauensperson beraten? Informieren muss er sie vorher immer. `imAusschuss`: Es wird im Arbeitsschutzausschuss behandelt.
    * @key 10008910/p11/abs5/satz2 -/
def beratungNoetig (belegschaftsorgan imAusschuss : Bool) : Bool := !belegschaftsorgan && !imAusschuss

/-- Unterlagen im Betrieb. -/
inductive Unterlage where
  | schutzdokument
  /-- Aufzeichnungen und Berichte über Arbeitsunfälle. -/
  | arbeitsunfall
  /-- Ergebnisse von Messungen, etwa zu Lärm und gefährlichen Stoffen, und Aufzeichnungen dazu. -/
  | messung
  /-- Erkenntnisse zum Stand der Technik (§ 3 Abs 2). -/
  | standDerTechnik
  /-- Eine Unterlage, die Z 1 und 2 nicht nennen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 7 Z 1 und 2: Muss der Arbeitgeber der Sicherheitsvertrauensperson diese Unterlage zeigen oder geben? Zu Unterlagen, die dort nicht stehen, sagt die Stelle nichts (`offen`). Gibt es weder sie noch ein Belegschaftsorgan, haben nach § 12 Abs 7 alle dieses Recht.
    * @key 10008910/p11/abs7/satz1
    * @key 10008910/p11/abs7/z1
    * @key 10008910/p11/abs7/z2/satz1
    * @key 10008910/p11/abs7/z2/lita
    * @key 10008910/p11/abs7/z2/litb
    * @key 10008910/p11/abs7/z2/litc -/
def einsicht (u : Unterlage) : Wertung := if u == .sonstige then .offen else .ja

/-- §§ 3, 6 und 7 der Verordnung: letzter Tag der Frist, um eine Sicherheitsvertrauensperson neu zu bestellen, ohne Verschiebung bei einem freien Tag. `anlass`: Tag, an dem ihre Funktionsperiode abgelaufen ist, sie abberufen wurde, zurückgelegt hat, ihr Arbeitsverhältnis geendet hat oder sie mehr als acht Wochen lang verhindert war. In Saisonbetrieben sind es außerhalb der Saison drei Monate (§ 3 Abs 2). -/
def nachbesetzenBis (anlass : Datum) (saisonbetriebAusserSaison : Bool) : Datum := if saisonbetriebAusserSaison then anlass.plusMonate 3 else anlass.plusTage 56

/-- §§ 3, 6 und 7 der Verordnung: Ist die Bestellung an diesem Tag noch rechtzeitig? Endet die Frist an einem freien Tag, sind die Tage danach bis zum nächsten Werktag `offen`. -/
def rechtzeitigNachbesetzt (anlass : Datum) (saisonbetriebAusserSaison : Bool) (bestellt : Datum) : Wertung :=
  Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (nachbesetzenBis anlass saisonbetriebAusserSaison) bestellt

/-- **Ohne Vertretung:** Gibt es weder Betriebsrat noch Sicherheitsvertrauensperson, muss der Arbeitgeber alle Beschäftigten beteiligen. -/
theorem ohne_vertretung_alle_beteiligen :
    zuBeteiligen false false = .alle ∧ zuBeteiligen false true = .sicherheitsvertrauensperson ∧ zuBeteiligen true true = .belegschaftsorgan ∧ zuBeteiligen true false = .belegschaftsorgan := by decide

/-- **Beraten:** Ohne Betriebsrat ist die Bestellung etwa von Ersthelfern mit der Sicherheitsvertrauensperson zu beraten, außer der Arbeitsschutzausschuss behandelt sie. -/
theorem ersthelfer_vorher_beraten : beratungNoetig false false = true ∧ beratungNoetig true false = false ∧ beratungNoetig false true = false := by decide

/-- **Einsicht:** Die Sicherheitsvertrauensperson darf Schutzdokumente, Unfallaufzeichnungen und Messungen sehen. Für andere Unterlagen ist es offen. -/
theorem einsicht_in_unfallaufzeichnungen :
    [Unterlage.schutzdokument, .arbeitsunfall, .messung, .standDerTechnik].all (fun u => einsicht u == .ja) = true ∧ einsicht .sonstige = .offen := by decide

/-- **Acht Wochen:** Kündigt die Sicherheitsvertrauensperson zum 30. Juni 2027, muss bis 25. August 2027 jemand anderer bestellt sein. -/
theorem nachbesetzung_acht_wochen : nachbesetzenBis ⟨2027, 6, 30⟩ false = ⟨2027, 8, 25⟩ ∧ nachbesetzenBis ⟨2027, 6, 30⟩ true = ⟨2027, 9, 30⟩ := by decide +kernel

/-- **Frist endet am Feiertag:** Vom 31. August 2027 an enden die acht Wochen am 26. Oktober 2027, dem Nationalfeiertag. An diesem Tag ist die Bestellung noch rechtzeitig, am 27. Oktober ist es offen, am 28. Oktober zu spät. Endet die Frist an einem Werktag, ist schon der nächste Tag zu spät. -/
theorem nachbesetzung_ende_am_feiertag :
    nachbesetzenBis ⟨2027, 8, 31⟩ false = ⟨2027, 10, 26⟩ ∧ rechtzeitigNachbesetzt ⟨2027, 8, 31⟩ false ⟨2027, 10, 26⟩ = .ja ∧ rechtzeitigNachbesetzt ⟨2027, 8, 31⟩ false ⟨2027, 10, 27⟩ = .offen ∧ rechtzeitigNachbesetzt ⟨2027, 8, 31⟩ false ⟨2027, 10, 28⟩ = .nein ∧
    rechtzeitigNachbesetzt ⟨2027, 6, 30⟩ false ⟨2027, 8, 25⟩ = .ja ∧ rechtzeitigNachbesetzt ⟨2027, 6, 30⟩ false ⟨2027, 8, 26⟩ = .nein ∧ rechtzeitigNachbesetzt ⟨2027, 6, 30⟩ true ⟨2027, 8, 26⟩ = .ja := by decide +kernel

end AustrianLawLean.ASchG.Mitsprache
