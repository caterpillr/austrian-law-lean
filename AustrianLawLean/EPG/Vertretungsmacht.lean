import AustrianLawLean.ABGB.EhegattenVertretung

/-!
# Gesetzliche Vertretungsmacht bei Geschäften des täglichen Lebens (§ 10 EPG)

Wer den gemeinsamen Haushalt führt und keine Einkünfte hat, vertritt den anderen bei Geschäften des täglichen Lebens im üblichen
Maß. Der Wortlaut ist § 96 ABGB für Eheleute nachgebildet, darum rechnet `ABGB.EhegattenVertretung`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 10 (`NOR40112711`), seit 1. Jänner
2010.

Daneben zum Vergleich: § 96 ABGB (`NOR12017785`).

Zitate:
* **§ 10 EPG** (`NOR40112711`): „Der eingetragene Partner, der den gemeinsamen Haushalt führt und keine Einkünfte hat, vertritt den anderen bei den Rechtsgeschäften des täglichen Lebens, die er für den gemeinsamen Haushalt schließt und die ein den Lebensverhältnissen beider Teile entsprechendes Maß nicht übersteigen. Dies gilt nicht, wenn der andere dem Dritten zu erkennen gegeben hat, dass er von seinem eingetragenen Partner nicht vertreten sein wolle. Kann der Dritte aus den Umständen nicht erkennen, dass der handelnde eingetragene Partner vertretend auftritt, dann haften beide zur ungeteilten Hand.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 485 BlgNR XXIV. GP, Zu § 10, gelesen am 24. Dezember 2026, nicht bindend: ‚§ 10 EPG regelt nach dem Vorbild des § 96 ABGB
die „Schlüsselgewalt“ unter eingetragenen Partnerinnen oder eingetragenen Partnern.‘

## Rechtsprechung

Abgefragt am 24. Dezember 2026: „EPG §10“ (Justiz und VfGH) 0 Treffer. Die Volltextsuche nach ‚§ 10 EPG‘ bringt einen Treffer,
OLG Wien 132 Bs 117/18b; dort geht es um Akteneinsicht nach dem StVG, die Norm ist falsch bezeichnet, nicht einschlägig.
Zur Parallelbestimmung § 96 ABGB (11 Treffer, siehe `ABGB.EhegattenVertretung`), ergangen zum Eherecht, nicht zum EPG:
* **OGH RS0009520** (`ECLI:AT:OGH0002:1981:RS0009520`, zu § 96 ABGB): »Es ist nicht erforderlich, daß der den Haushalt führende Ehegatte überhaupt keine Einkünfte hat, sie dürfen bloß nicht nennenswert sein.«

Einordnung: Die Lesart `rechtsprechung` überträgt diesen Satz wegen des gleichen Wortlauts auf § 10; eine Entscheidung zum EPG
fehlt.

## Spannungen

**Wortlautfrage:** § 10 verlangt „keine Einkünfte“, die Rechtsprechung zum gleichlautenden § 96 ABGB lässt nicht nennenswerte zu.
Das Modell führt beide Lesarten (`epgVertretungLesarten`); ob die Rechtsprechung auf § 10 übertragen wird, ist nicht entschieden.

## Befunde

* **Vier Voraussetzungen (`epgVertretungVoraussetzungen`):** Haushaltsführung, keine Einkünfte, Geschäft des täglichen Lebens für
  den Haushalt und übliches Maß; dazu keine Ablehnung gegenüber dem Dritten.
* **Haftung beider ist eine eigene Regel (`epgHaftungBeider`):** Nur wenn der Dritte das vertretende Auftreten nicht erkennen
  konnte, haften beide zur ungeteilten Hand; bei erkennbarer Vertretung greift Satz 3 nicht.

**Annahmen:** (1) Geld in Cent. (2) Die Merkmale sind wie bei § 96 ABGB Eingaben ohne Vorgabe.

## Nicht modelliert

* Was das entsprechende Maß im Einzelfall ist, Vollmacht und Vertretung nach allgemeinen Regeln (§ 1029 ABGB). § 10 schweigt dazu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 EPG (Schlüsselgewalt wie § 96 ABGB, Haftung beider) | `epgVertretungVoraussetzungen`, `epgVertretungLesarten`, `epgHaftungBeider`

namespace AustrianLawLean.EPG.Vertretungsmacht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.EhegattenVertretung (LesartEinkuenfte Geschaeft96 beispielGeschaeft)

/-- § 10 Satz 1 und 2 EPG: Vertritt der haushaltsführende Partner ohne Einkünfte den anderen? Dieselben Merkmale wie bei § 96 ABGB
    (`Geschaeft96`: „Ehegatte“ ist hier der eingetragene Partner). `nein` heißt: § 10 gibt keine Vertretungsmacht (eine Vollmacht
    bleibt möglich).
    * @key 20006586/p10/t1/satz1
    * @key 20006586/p10/t1/satz2 -/
def vertritt (l : LesartEinkuenfte) (g : Geschaeft96) : Wertung := g.vertretung l

/-- § 10 Satz 3 EPG: Haften beide zur ungeteilten Hand, weil der Dritte das vertretende Auftreten nicht erkennen kann?
    * @key 20006586/p10/t1/satz3 -/
def beideHaften (l : LesartEinkuenfte) (g : Geschaeft96) : Wertung := g.beideHaften l

/-- Die Vertretung braucht alle vier Voraussetzungen und das Fehlen der Ablehnung. -/
theorem epgVertretungVoraussetzungen (l : LesartEinkuenfte) (g : Geschaeft96) :
    vertritt l g = .ja ↔ g.fuehrtHaushalt = true ∧ g.taeglichesLebenFuerHaushalt = true ∧ g.vertretungVerweigert = false ∧
      g.keineEinkuenfte l = .ja ∧ g.uebersteigtMass = .nein :=
  AustrianLawLean.ABGB.EhegattenVertretung.vertretung96_gdw l g

/-- Die Lesarten zu den Einkünften trennen sich bei geringen Einkünften. -/
theorem epgVertretungLesarten :
    vertritt .wortlaut { beispielGeschaeft with einkuenfteCent := 5000 } = .nein ∧
    vertritt .rechtsprechung { beispielGeschaeft with einkuenfteCent := 5000 } = .ja ∧
    vertritt .wortlaut beispielGeschaeft = .ja ∧
    vertritt .wortlaut { beispielGeschaeft with vertretungVerweigert := true } = .nein ∧
    vertritt .wortlaut { beispielGeschaeft with uebersteigtMass := .offen } = .offen := by decide

/-- Satz 3 greift nur, wenn das vertretende Auftreten nicht erkennbar ist. -/
theorem epgHaftungBeider :
    beideHaften .wortlaut beispielGeschaeft = .ja ∧
    beideHaften .wortlaut { beispielGeschaeft with vertreterErkennbar := true } = .nein ∧
    vertritt .wortlaut { beispielGeschaeft with vertreterErkennbar := true } = .ja := by decide

end AustrianLawLean.EPG.Vertretungsmacht
