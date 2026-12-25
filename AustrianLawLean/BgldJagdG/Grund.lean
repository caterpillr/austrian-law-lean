import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Burgenländisches Jagdgesetz 2017: Ruhen der Jagd auf eingezäunten Grundstücken (§ 20)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 25. Dezember 2026. Burgenländisches Jagdgesetz 2017, Gesetzesnummer 20001124.
Dokumentnummer: § 20 (`LBG40018908`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 20 Abs 1 (Auszug):** „Auf Friedhöfen, in Häusern und Gehöften samt den dazugehörigen umfriedeten Höfen und Hausgärten, […] ruht die Jagd.“
* **§ 20 Abs 2 (Auszug):** „Die Bezirksverwaltungsbehörde hat ferner das Ruhen der Jagd von Amts wegen oder über Antrag der Eigentümerin oder des Eigentümers
  solcher Grundflächen zu verfügen, die durch eine feste Einfriedung (Gitter, Zaun, Mauer usw.) dauernd derart umschlossen sind, dass der
  Zutritt fremden Personen ohne Beschädigung oder Übersetzung der Einfriedung auf einem anderen Weg als durch die an der Einfriedung
  angebrachten schließbaren Türen und Tore unmöglich ist.“
* **§ 20 Abs 2 (Satz 2, Auszug):** „Die Verfügung wird ab dem folgenden Jagdjahr wirksam […]“
* **§ 20 Abs 3:** „Auf Grundflächen, die durch landesübliche Zäune gegen den Eintritt oder Austritt des Weideviehes verhagt sind, findet § 20 keine
  Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH und Landesverwaltungsgerichte, Norm „Bgld JagdG 2017 §20“): 0 Treffer.

## Befunde

* **Der Weidezaun reicht nicht (`bgld_weidezaun_kein_antrag`):** Auf Flächen, die nur ein landesüblicher Weidezaun gegen das Weidevieh
  umschließt, ruht die Jagd nicht auf Antrag.
* **Nicht sofort (`bgld_antrag_wirkt_spaeter`):** Was die Behörde auf Antrag verfügt, wirkt erst ab dem folgenden Jagdjahr.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 Burgenländisches Jagdgesetz 2017: Ruhen der Jagd auf Hausgärten und auf Antrag für fest eingefriedete Grundstücke | `bgld_weidezaun_kein_antrag`

namespace AustrianLawLean.BgldJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 20 Abs 2 Satz 2: Die Verfügung wird ab dem folgenden Jagdjahr wirksam. -/
def antragWirktAb : Wirkungsbeginn := .folgendesJagdjahr

/-- § 20 Abs 1 bis 3. Ein Haus mit umfriedetem Hof oder Garten ruht von selbst; sonst verfügt die Behörde (von Amts wegen oder auf Antrag)
    das Ruhen für fest so eingefriedete Flächen, dass Fremde nur durch die Tore hinein können. Weidezäune zählen nicht. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten then .vonSelbst
  else if g.fest && g.nurDurchTore && !g.nurWeidezaun then .aufAntrag
  else .keines

theorem bgld_antrag_wirkt_spaeter : antragWirktAb = .folgendesJagdjahr := rfl

theorem bgld_weidezaun_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (hw : g.nurWeidezaun = true) : ruhen g = .keines := by
  simp [ruhen, hh, hw]

end AustrianLawLean.BgldJagdG.Grund
