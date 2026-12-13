import AustrianLawLean.HeimarbG.Entgelt
import AustrianLawLean.HeimarbG.Urlaub
import AustrianLawLean.HeimarbG.Pflichten

/-!
# Fall 2.22: Nora näht Taschen zuhause (fiktiver Fall)

## Sachverhalt

Nora näht seit dem 1. Jänner 2026 in ihrer Wohnung Taschen für eine Taschenfabrik, die ihr die Zuschnitte liefert und die fertigen Taschen abholt; sie ist keine Gewerbetreibende. Im
ersten Halbjahr 2026 verdient sie 6 000 Euro Arbeitsentgelt (ohne Unkostenzuschläge), kein Entgelt nach § 25 und keinen Urlaub. Nora gehört keiner der in § 18 Abs 3 HeimarbG genannten Kirchen
an. Die Fabrik liefert ihr ausnahmsweise am Sonntag, dem 27. Dezember 2026, Zuschnitte an. Als ihr Kind im Herbst krank wird (acht Jahre alt, im gemeinsamen Haushalt), braucht sie acht
Tage zur Pflege; sie ist über ihren Auftraggeber krankenversichert (§ 122 ASVG) und hat im Kalenderjahr noch keinen Entgeltersatz im Pflegefall bezogen. Am Abholtermin musste sie 45 Minuten warten (Stundenlohn 10 Euro, sie war pünktlich). In den letzten 13 Wochen, in denen sie
Aufträge hatte, verdiente sie je 500 Euro.

Welches Feiertagsentgelt bekommt Nora? Wie viel Urlaub hat sie nach einem Jahr? Was bekommt sie für die Wartezeit und die Pflege? Darf die Fabrik am Sonntag liefern? Wie hoch wäre das
Krankenentgelt je Werktag, und wie hoch die Entschädigung, wenn die Fabrik das Verhältnis ausdrücklich auflöst und keine Arbeit mehr ausgibt?

## Was der Fall zeigt

* **Feiertagsentgelt als Zuschlag:** 4 vH von 6 000 Euro, also 240 Euro (`nora_feiertagsentgelt`).
* **Urlaub nach dem Beschäftigungsmonat:** Nach sechs Monaten 15 Werktage, nach zwölf Monaten 30 Werktage (`nora_urlaub`).
* **Wartezeit:** 45 Minuten übersteigen 30; bezahlt wird alles: 45 Minuten zu 10 Euro je Stunde, 7,50 Euro (`nora_wartezeit`).
* **Sonntagsverbot:** Ausgabe am Sonntag ist verboten (`nora_sonntag`).
* **Pflege:** Entgeltersatz für sechs der acht Tage, von der Krankenversicherung (`nora_pflege`).
* **Krankenentgelt und Entschädigung:** 13 Wochen zu 500 Euro ergeben ein Sechstel von 500 Euro: 83,33 Euro je Werktag (abgerundet 83,33); Entschädigung bei Auflösung durch den Auftraggeber ohne
  Arbeit: 570 Euro (500 Euro mal 1,14) (`nora_krankenentgelt`, `nora_entschaedigung`).

## Verwendete Normen

RIS, Fassung vom 13. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Heimarbeitsgesetz 1960 § 12 (`NOR12094748`), § 13 (`NOR12094749`), § 18 (`NOR40108516`), § 20 (`NOR40108518`),
§ 25 (`NOR40009485`), § 26 (`NOR40181304`), § 27a (`NOR12094767`).

## Nicht modelliert

* Ob Nora Heimarbeiterin ist (§ 2: eigene Wohnung, im Auftrag und für Rechnung, keine Gewerbetreibende) wird als gegeben genommen; die Abgrenzung zum Arbeitnehmer und zum Gewerbetreibenden ist Tatfrage.
* Der Kollektivvertrag oder Heimarbeitstarif der Taschenerzeugung (Dauer und Ausmaß des Krankenentgelts nach § 25 Abs 1, Sonderzahlungen nach § 27) und die Höhe des Entgeltersatzes bei Pflege (§ 26 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Heimarbeit

open HeimarbG.Entgelt HeimarbG.Urlaub HeimarbG.Pflichten

/-- Feiertagsentgelt im ersten Halbjahr 2026: 4 vH von 6 000 Euro (Regelsatz, § 18 Abs 3) sind 240 Euro. -/
theorem nora_feiertagsentgelt : feiertagsentgeltCent (feiertagsgrundlage ⟨600000, 0, 0, 0, 0⟩) false = 24000 := by decide

/-- Urlaub: nach sechs Monaten 15 Werktage (30 halbe), nach zwölf Monaten 30 Werktage (§ 20 Abs 1 und 3). -/
theorem nora_urlaub : ausmassHalbeWerktage 6 6 = some 30 ∧ ausmassHalbeWerktage 12 12 = some 60 := by decide

/-- Wartezeit: 45 Minuten bei 10 Euro je Stunde sind 7,50 Euro, voll vergütet, weil sie 30 Minuten übersteigen (§ 13 Abs 2). -/
theorem nora_wartezeit : wartezeitVerguetungCent 45 1000 true = 750 := by decide

/-- Der 27. Dezember 2026 ist ein Sonntag: keine Ausgabe (§ 12). -/
theorem nora_sonntag : ausgabeVerboten ⟨2026, 12, 27⟩ = true := by decide

/-- Pflege des kranken Kindes: von acht Tagen Bedarf sechs Tage Entgeltersatz (§ 26 Abs 1). -/
theorem nora_pflege : pflegefallTage 8 true true true false = some 6 := by decide

/-- Krankenentgelt je Werktag aus 13 Wochen zu 500 Euro: ein Sechstel von 500 Euro, abgerundet 83,33 Euro (§ 25 Abs 8). -/
theorem nora_krankenentgelt : krankenentgeltJeWerktagCent (List.replicate 13 50000) = some 8333 := by decide

/-- Entschädigung bei ausdrücklicher Auflösung durch den Auftraggeber ohne weitere Arbeit: 500 Euro plus 14 vH, 570 Euro (§ 27a Abs 4). -/
theorem nora_entschaedigung :
    entschaedigungDifferenzCent (List.replicate 13 50000) 0 = some 57000 := by decide

end AustrianLawLean.Faelle.Heimarbeit
