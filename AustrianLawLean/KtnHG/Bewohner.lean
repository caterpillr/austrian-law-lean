import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Heimgesetz (K-HG): Tariferhöhung, Kündigungsschreiben, Geschenkverbot, Aufbewahrung der Dokumentation (§ 6 Abs 2, § 8 Abs 2)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `10000206`. Dokumentnummern:
§ 1 `LKT40019528`, § 6 `LKT40011760` (seit 1. 10. 2017), § 8 `LKT12003935`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 6 Abs 2 lit b K-HG:** „eine Verpflichtung des Trägers, die Kündigung schriftlich zu begründen und eine Kopie des Kündigungsschreibens mindestens zwei Jahre aufzubewahren“
* **§ 6 Abs 2 lit g K-HG:** „die Bekanntgabe von beabsichtigten Tariferhöhungen mindestens vier Wochen vor dem Zeitpunkt, an dem sie wirksam werden sollen“
* **§ 6 Abs 2 lit j Z 1 K-HG:** „sich über das zwischen Träger und Bewohner vereinbarte Entgelt hinaus vom Bewohner keine Vermögensvorteile versprechen oder gewähren zu lassen - ausgenommen Zuwendungen geringen Wertes oder Zuwendungen, die unter Aufnahme eines Notariatsaktes gewährt werden; von dieser Verpflichtung ausgenommen sind Verträge mit Trägern von Einrichtungen nach § 1 Abs. 1, die Betreuung und Hilfe nur während eines Teiles des Tages anbieten, sowie Verträge mit Trägern gemeinnütziger Einrichtungen“
* **§ 8 Abs 2 K-HG:** „Die Betreuungsdokumentation ist bei Einrichtungen nach § 1 Abs 1 lit a durch mindestens sieben Jahre“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) § 6 Abs 2 schreibt vor, was die Verträge enthalten müssen; das Modell prüft die Inhalte als Pflicht des Trägers, die der
    Vertrag vorsehen muss.
(2) ‚Mindestens vier Wochen vor‘ sind 28 Tage zurückgerechnet; der Wirksamkeitstag selbst zählt nicht mit. Ein freier Tag
    verschiebt nichts (bloße Vorlaufzeit, Lesart).
(3) Die zwei Jahre laufen ab dem Tag des Kündigungsschreibens (der Text nennt den Beginn nicht; Lesart).
(4) Die Ausnahme für Teilzeitbetreuung und gemeinnützige Träger gilt nach dem Wortlaut für die Verpflichtung der Z 1; die
    Z 2 bindet die Bediensteten ‚unabhängig davon, um welche Art von Träger es sich handelt‘.
(5) Die Aufbewahrungsfrist des § 8 Abs 2 nennt keinen Beginn; der Aufrufer gibt den Tag, ab dem sie läuft.

## Geltungsbeginn

§ 6 in der heutigen Fassung gilt seit 1. Oktober 2017, § 8 seit dem 1. Februar 1996. Die Funktionen zu § 6 antworten vor dem
1. Oktober 2017 nicht; die frühere Fassung zum 1. Jänner 2015 verwies auf eine ältere Fassung des KSchG und ist nicht geprüft.

## Rechtsprechung

Im RIS abgefragt (Lvwg und Vwgh, Rechtssätze und Entscheidungstexte: ‚Kärntner Heimgesetz‘, Stand 25. Dezember 2026): keine
Treffer.

## Befunde

* **Vier Wochen vorher (`tarif_vier_wochen`).**
* **Gemeinnützige Träger und Teilzeiteinrichtungen dürfen annehmen, ihre Beschäftigten nicht (`beschaeftigte_nie_frei`).**
* **Sieben oder zehn Jahre (`dokumentation_sieben_oder_zehn`).**

## Nicht modelliert

§ 4 (Information und Aushang), die übrigen Inhalte des § 6 (lit a, c bis f, h, i, k, l und Abs 3), das Heimvertragsrecht des KSchG,
die übrigen Pflichten der §§ 7 bis 15.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 2 lit b, g und j, § 8 Abs 2 K-HG (Landesrecht Kärnten) | `tarif_vier_wochen`, `beschaeftigte_nie_frei`, `dokumentation_sieben_oder_zehn`

namespace AustrianLawLean.KtnHG.Bewohner

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (oder ofBool)

/-- § 6 in der heutigen Fassung. -/
def giltAb : Datum := ⟨2017, 10, 1⟩

/-! ## Tariferhöhung (§ 6 Abs 2 lit g) -/

/-- § 6 Abs 2 lit g (Annahme 2): Die Bekanntgabe muss mindestens vier Wochen vor dem Tag liegen, an dem die Erhöhung wirksam werden
    soll. `none` für Bekanntgaben vor dem 1. Oktober 2017. -/
def tariferhoehungRechtzeitig (bekanntgabe wirksam : Datum) : Option Bool :=
  if Datum.lt bekanntgabe giltAb then none
  else some (decide (bekanntgabe.toTag + 28 ≤ wirksam.toTag))

/-- **Vier Wochen:** Bekanntgabe am 4. März 2026 für den 1. April 2026 reicht (28 Tage), für den 31. März nicht. -/
theorem tarif_vier_wochen :
    tariferhoehungRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ = some true ∧
      tariferhoehungRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 3, 31⟩ = some false ∧
      tariferhoehungRechtzeitig ⟨2017, 9, 30⟩ ⟨2018, 1, 1⟩ = none := by decide +kernel

/-! ## Kopie des Kündigungsschreibens (§ 6 Abs 2 lit b) -/

/-- § 6 Abs 2 lit b (Annahme 3): Ist die Kopie am `tag` mindestens noch aufzubewahren? -/
def kopieAufzubewahren (schreiben tag : Datum) : Bool := Datum.le tag (schreiben.plusJahre 2)

example : kopieAufzubewahren ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧ kopieAufzubewahren ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ = false := by
  decide +kernel

/-! ## Vermögensvorteile (§ 6 Abs 2 lit j) -/

/-- § 6 Abs 2 lit j Z 1: Ist der Träger an das Verbot gebunden? Nein, wenn die Einrichtung nur während eines Teiles des Tages
    betreut (`teilzeit`) oder der Träger gemeinnützig ist (`gemeinnuetzig`, Wertung). -/
def traegerGebunden (teilzeit : Bool) (gemeinnuetzig : Wertung) : Wertung :=
  Wertung.nicht (oder (ofBool teilzeit) gemeinnuetzig)

/-- Darf angenommen werden? `gebunden`: die Verpflichtung trifft die Person; ausgenommen sind geringer Wert (Wertung) und Notariatsakt
    (Tatsache). -/
def annehmenZulaessig (gebunden gering : Wertung) (notariatsakt : Bool) : Wertung :=
  oder (Wertung.nicht gebunden) (oder gering (ofBool notariatsakt))

/-- § 6 Abs 2 lit j Z 1: Darf der Träger annehmen? -/
def traegerDarfAnnehmen (teilzeit : Bool) (gemeinnuetzig gering : Wertung) (notariatsakt : Bool) : Wertung :=
  annehmenZulaessig (traegerGebunden teilzeit gemeinnuetzig) gering notariatsakt

/-- § 6 Abs 2 lit j Z 2: Dürfen Bedienstete und sonst Tätige annehmen? Ihre Bindung hängt nicht an der Art des Trägers. -/
def beschaeftigteDarfAnnehmen (gering : Wertung) (notariatsakt : Bool) : Wertung :=
  annehmenZulaessig .ja gering notariatsakt

/-- **Beschäftigte sind nie durch die Art des Trägers frei:** Ohne geringen Wert und Notariatsakt dürfen sie nie annehmen, auch nicht,
    wo der gemeinnützige Träger selbst darf. -/
theorem beschaeftigte_nie_frei :
    beschaeftigteDarfAnnehmen .nein false = .nein ∧ traegerDarfAnnehmen false .ja .nein false = .ja ∧
      traegerDarfAnnehmen true .nein .nein false = .ja ∧ traegerDarfAnnehmen false .nein .nein false = .nein ∧
      beschaeftigteDarfAnnehmen .nein true = .ja ∧ beschaeftigteDarfAnnehmen .ja false = .ja := by decide

/-! ## Aufbewahrung der Betreuungsdokumentation (§ 8 Abs 2) -/

/-- § 1 Abs 1 lit a oder b. -/
inductive Einrichtungsart where
  | litA
  | litB
deriving DecidableEq

/-- § 8 Abs 2: Mindestjahre der Aufbewahrung. -/
def aufbewahrungsJahre : Einrichtungsart → Nat
  | .litA => 7
  | .litB => 10

/-- **Sieben oder zehn Jahre:** Wohnheime sieben, Pflege- und Behinderteneinrichtungen zehn. -/
theorem dokumentation_sieben_oder_zehn :
    aufbewahrungsJahre .litA = 7 ∧ aufbewahrungsJahre .litB = 10 := by decide

/-- Mindestens bis zu diesem Tag (Annahme 5). -/
def aufbewahrungBis (art : Einrichtungsart) (beginn : Datum) : Datum := beginn.plusJahre (aufbewahrungsJahre art)

example : aufbewahrungBis .litA ⟨2026, 3, 1⟩ = ⟨2033, 3, 1⟩ ∧ aufbewahrungBis .litB ⟨2026, 3, 1⟩ = ⟨2036, 3, 1⟩ := by
  decide +kernel

end AustrianLawLean.KtnHG.Bewohner
