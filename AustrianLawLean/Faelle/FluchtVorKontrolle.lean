import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.WaffGG.HundUndEinheit

/-!
# Fall 7.44: Flucht vor der Verkehrskontrolle (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Samstag, 5. Dezember 2026, abends auf einer leeren Landstraße bei Leoben. Nina (22) hat keinen Führerschein. Bei einer Verkehrskontrolle steigt sie aus, rennt los und läuft über ein Feld davon. Zwei Polizisten wollen sie rechtmäßig festnehmen, weil sie ihre Identität nicht kennen. Einer ruft „Halt, Polizei!“ und schießt ihr nach. Er trifft sie nicht.

Varianten: (B) Statt zu schießen, hetzt der Polizist seinen Diensthund auf sie. (C) Nina greift einen Polizisten mit einem Messer an, er kann nicht ausweichen und hat keine andere geeignete Waffe. (D) Statt Nina flieht ein Mann, der dringend verdächtig ist, einen Menschen ermordet zu haben, und noch bewaffnet ist.

## Was der Fall zeigt

* **Der Schuss war verboten** (`flucht_schuss`): Fahren ohne Führerschein ist eine Verwaltungsübertretung. Es fehlt jeder der vier Fälle des § 7. Schon deshalb hilft auch eine korrekte Warnung nicht.
* **„Halt, Polizei!“ ist keine Warnung vor einem Schuss** (`flucht_warnung`): Der Polizist muss den Waffengebrauch ausdrücklich androhen oder einen Warnschuss abgeben.
* **Auch der Hund ist verboten** (`flucht_hund`).
* **Der Messerangriff ändert alles** (`flucht_angriff`): In Notwehr darf der Polizist als letztes Mittel ohne Warnung schießen.
* **Der Mordverdächtige** (`flucht_mordverdacht`): Hier kann ein Schuss nach einer Warnung erlaubt sein, wenn er unbedingt erforderlich ist.
* **Beschwerde** (`flucht_beschwerde`): Nina kann bis Montag, 18. Jänner 2027, das Landesverwaltungsgericht anrufen, weil die sechs Wochen an einem Samstag enden.

## Verwendete Normen

Fassung am 27. Dezember 2026: §§ 2, 4, 5, 6, 7, 8, 10 WaffGG, § 7 VwGVG. Der Wortlaut und die Rechtsprechung stehen in den importierten Modulen und deren Quellen.

## Nicht modelliert

* Die Strafe für das Fahren ohne Führerschein, Strafverfahren gegen den Polizisten und Schadenersatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.44: §§ 2, 4, 5, 6, 7, 8, 10 WaffGG, § 7 VwGVG | `flucht_schuss`, `flucht_warnung`, `flucht_hund`, `flucht_angriff`, `flucht_mordverdacht`, `flucht_beschwerde`

namespace AustrianLawLean.Faelle.FluchtVorKontrolle

open Grundlagen.Wertung.Wertung
open WaffGG

/-- Fahren ohne Führerschein: nicht gerichtlich strafbar, dringender Verdacht. -/
def ohneFuehrerschein : Lebensgefahr.Tat := ⟨false, true, 0, ja⟩

/-- Nachlaufen allein hat nicht gereicht. **Angenommen:** Die übrigen allgemeinen Regeln sind eingehalten. -/
def vorgehen : Waffengebrauch.Vorgehen := ⟨⟨nein, ja⟩, ja, ja, nein, nein, ja⟩

/-- Der Schuss auf Nina. Die Festnahme selbst ist rechtmäßig. **Angenommen:** Unbeteiligte sind nicht in Gefahr. -/
def schussAufNina : Lebensgefahr.Schuss where
  fall := .verdaechtiger ja ohneFuehrerschein nein ⟨nein, nein⟩
  vorgehen := vorgehen
  warnung := ⟨.zuruf nein, ja, ja, false⟩
  mitSchusswaffe := true
  gegenMenge := false
  unbeteiligteGefaehrdet := nein
  gegenMengeUnvermeidbar := nein
  unbedingtErforderlich := nein

/-- Auch mit richtiger Warnung und selbst wenn man ihn sonst für unbedingt erforderlich hielte, bliebe der Schuss verboten. -/
theorem flucht_schuss :
    schussAufNina.erlaubt = nein ∧ schussAufNina.fall.liegtVor = nein ∧ { schussAufNina with warnung := ⟨.warnschuss, ja, ja, false⟩, unbedingtErforderlich := ja }.erlaubt = nein := by
  decide

/-- Der Zuruf „Halt, Polizei!“ droht keinen Schuss an. -/
theorem flucht_warnung :
    schussAufNina.warnung.genuegt true false = nein ∧ Lebensgefahr.Warnung.genuegt ⟨.zuruf ja, ja, ja, false⟩ true false = ja := by
  decide

/-- Variante B: Die Festnahme erlaubt den Hund nur bei einer schweren Vorsatztat. -/
theorem flucht_hund :
    (HundUndEinheit.Hundeinsatz.verdaechtiger ja ohneFuehrerschein).erlaubt vorgehen = nein := by
  decide

/-- Variante C. **Angenommen:** Der Schuss ist das einzige Mittel, um den Angriff abzuwehren. Könnte der Polizist sich anders in Sicherheit bringen, wäre er nicht unbedingt erforderlich. -/
theorem flucht_angriff :
    let c := { schussAufNina with vorgehen.mildere := ⟨ja, nein⟩, fall := .notwehr ja ja, unbedingtErforderlich := ja }
    c.erlaubt = ja ∧ { c with unbedingtErforderlich := nein }.erlaubt = nein := by
  decide

/-- Variante D. **Angenommen:** Der Mann ist allgemein gefährlich, auch für Leib und Leben, der Schuss ist unbedingt erforderlich, und ein Warnschuss geht voraus. -/
theorem flucht_mordverdacht :
    let d := { schussAufNina with fall := .verdaechtiger ja Lebensgefahr.beispielMordverdacht ja ⟨ja, ja⟩, warnung := ⟨.warnschuss, ja, ja, false⟩, unbedingtErforderlich := ja }
    d.erlaubt = ja ∧ { d with warnung := schussAufNina.warnung }.erlaubt = nein := by
  decide

open VwGVG.Beschwerde AVG.Fristen in
/-- Nina bemerkt den Schuss sofort. -/
theorem flucht_beschwerde :
    beschwerdefristEnde kalender2026 .zwangsgewalt (tagNr 2026 12 5) = tagNr 2027 1 18 ∧ zulaessigkeit kalender2026 .zwangsgewalt false (some (tagNr 2026 12 5)) (tagNr 2027 1 18) = .zulaessig ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some (tagNr 2026 12 5)) (tagNr 2027 1 19) = .verspaetet := by
  decide +kernel

end AustrianLawLean.Faelle.FluchtVorKontrolle
