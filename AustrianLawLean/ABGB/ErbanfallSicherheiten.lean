import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Erbanfall, Erbfähigkeit, taugliche Sicherheit (§§ 536, 538, 1374 ABGB)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 536 (`NOR40172820`), § 538 (`NOR40172823`), § 1374 (`NOR40013404`).

Zitate:
* **§ 536 ABGB:** „(1) Der Erbe erwirbt das Erbrecht (Erbanfall) mit dem Tod des Verstorbenen (Erbfall) oder mit dem Eintritt einer aufschiebenden Bedingung (§§ 696 und 703). (2) Wenn ein möglicher Erbe vor dem Erbanfall verstirbt, erwirbt er kein Erbrecht; es kann daher auch nicht auf seine Erben übergehen.“
* **§ 538 ABGB:** „Erbfähig ist, wer rechtsfähig und erbwürdig ist.“
* **§ 1374 ABGB:** „Niemand ist verpflichtet, eine Sache, die zur Sicherstellung dienen soll, in einem höheren Wert als der Hälfte ihres Verkehrswertes zum Pfand anzunehmen. Wer ein angemessenes Vermögen besitzt und im Inland geklagt werden kann, ist ein tauglicher Bürge.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu vorhandenen Modulen

Den gleichzeitigen Tod und das Überleben bei festgestellten Todestagen rechnet `TEG.Todeszeitpunkt` (§ 536 Abs 2 mit RS0037876); hier geht es um den Tag des Erbanfalls (Abs 1) und den Vergleich mit dem Tod des möglichen Erben. Erbunwürdigkeit steht in `ABGB.Erbunwuerdigkeit`.

## Rechtsprechung

Zu diesen drei Paragrafen wurde in diesem Paket keine Judikaturabfrage durchgeführt; `TEG.Todeszeitpunkt` berichtet zu § 536 Abs 2 die RS0037876.

## Spannungen

Keine neue Spannung; die Spannung zu § 536 Abs 2 beim gleichzeitigen Tod steht in `TEG.Todeszeitpunkt`.

## Befunde

* **§ 536 Abs 1 und 2: Der Erbanfall ist der Todestag oder, bei aufschiebender Bedingung, der Tag ihres Eintritts; wer vorher stirbt, erwirbt kein Erbrecht (`anfall_ohne_bedingung`, `anfall_mit_bedingung`, `vorversterben_vor_bedingung`, `vor_dem_erblasser_verstorben`, `bedingung_offen_kein_tag`).**
* **§ 538: Erbfähig ist nur, wer rechtsfähig und erbwürdig ist (`erbunwuerdig_nicht_erbfaehig`, `erbfaehig_beide`).**
* **§ 1374 Satz 1: Mehr als den halben Verkehrswert muss niemand als Pfandwert annehmen (`ueber_haelfte_nicht_verpflichtet`, `bis_haelfte_nichts_geregelt`).**
* **§ 1374 Satz 2: Tauglich ist ein Bürge mit angemessenem Vermögen, der im Inland geklagt werden kann (`buerge_braucht_beides`).**

**Annahmen:** (1) Ob die Bedingung eingetreten ist und wann, sind Eingaben. (2) Rechtsfähigkeit, Erbwürdigkeit, angemessenes Vermögen und Klagbarkeit sind Wertungen. (3) Stirbt der mögliche Erbe am Tag des Erbanfalls, sagt das Modell `offen` (die Uhrzeit ist nicht erfasst).

## Nicht modelliert

* Die Bedingung selbst (§§ 696, 703), Vermächtnis, Ersatzerbschaft.
* § 1374: Bewertung des Verkehrswerts, Art der Sicherheit, § 1373.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 536, 538, 1374 ABGB (Erbanfall, Erbfähigkeit, taugliche Sicherheit) | `vorversterben_vor_bedingung`, `erbunwuerdig_nicht_erbfaehig`, `ueber_haelfte_nicht_verpflichtet`

namespace AustrianLawLean.ABGB.ErbanfallSicherheiten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Erbanfall (§ 536) -/

/-- Die Zuwendung ist unbedingt, oder sie hängt an einer aufschiebenden Bedingung, die an einem Tag eintritt oder
    noch nicht eingetreten ist. -/
inductive Bedingung where
  | keine
  | eingetreten (tag : Datum)
  | nochNichtEingetreten
  deriving DecidableEq, Repr

/-- § 536 Abs 1: Tag des Erbanfalls (der spätere von Todestag und Eintritt der Bedingung: vor dem Tod kann nichts anfallen); `none`,
    solange die aufschiebende Bedingung nicht eingetreten ist.
    * @key 10001622/p536/abs1 -/
def anfallstag (tod : Datum) : Bedingung → Option Datum
  | .keine => some tod
  | .eingetreten t => some (if Datum.lt t tod then tod else t)
  | .nochNichtEingetreten => none

/-- § 536 Abs 2: Erwirbt der mögliche Erbe, der am Tag `erbeTod` stirbt, ein Erbrecht? Vor dem Erblasser oder vor dem
    Erbanfall verstorben: nein (auch bei noch offener Bedingung); nach dem Erbanfall: ja (soweit sonst berufen und
    erbfähig); am selben Tag: `offen`; kein Erbanfall und nach dem Erblasser gestorben: `offen`.
    * @key 10001622/p536/abs2 -/
def erwirbt (tod : Datum) (b : Bedingung) (erbeTod : Datum) : Wertung :=
  if Datum.lt erbeTod tod then .nein
  else match anfallstag tod b with
    | none => .offen
    | some a => if Datum.lt erbeTod a then .nein else if Datum.lt a erbeTod then .ja else .offen

/-- **Befund (Abs 1):** Ohne Bedingung ist der Erbanfall der Todestag. -/
theorem anfall_ohne_bedingung (t : Datum) : anfallstag t .keine = some t := rfl

/-- **Befund (Abs 1):** Mit Bedingung zählt der Tag ihres Eintritts, frühestens der Todestag. -/
theorem anfall_mit_bedingung :
    anfallstag ⟨2026, 3, 1⟩ (.eingetreten ⟨2027, 5, 1⟩) = some ⟨2027, 5, 1⟩ ∧
    anfallstag ⟨2026, 3, 1⟩ (.eingetreten ⟨2025, 1, 1⟩) = some ⟨2026, 3, 1⟩ := by decide

/-- **Befund (Abs 2):** Der Erbe, der nach dem Erblasser, aber vor dem Eintritt der Bedingung stirbt, erwirbt nichts. -/
theorem vorversterben_vor_bedingung :
    erwirbt ⟨2026, 3, 1⟩ (.eingetreten ⟨2027, 5, 1⟩) ⟨2026, 8, 1⟩ = .nein ∧
    erwirbt ⟨2026, 3, 1⟩ .keine ⟨2026, 8, 1⟩ = .ja := by decide

/-- **Befund (Abs 2):** Wer vor dem Erblasser gestorben ist, erwirbt nichts, auch wenn die Bedingung schon früher
    eingetreten war oder noch offen ist. -/
theorem vor_dem_erblasser_verstorben :
    erwirbt ⟨2026, 3, 1⟩ (.eingetreten ⟨2025, 1, 1⟩) ⟨2025, 6, 1⟩ = .nein ∧
    erwirbt ⟨2026, 3, 1⟩ .nochNichtEingetreten ⟨2025, 6, 1⟩ = .nein := by decide

/-- **Befund:** Solange die Bedingung nicht eingetreten ist, bleibt für den Überlebenden des Erblassers die Frage offen. -/
theorem bedingung_offen_kein_tag : erwirbt ⟨2026, 3, 1⟩ .nochNichtEingetreten ⟨2026, 8, 1⟩ = .offen := by decide

/-! ## Erbfähigkeit (§ 538) -/

/-- § 538: Erbfähig ist, wer rechtsfähig und erbwürdig ist.
    * @key 10001622/p538/t1 -/
def erbfaehig (rechtsfaehig erbwuerdig : Wertung) : Wertung := rechtsfaehig.und erbwuerdig

/-- **Befund:** Erbunwürdige sind nicht erbfähig. -/
theorem erbunwuerdig_nicht_erbfaehig : erbfaehig .ja .nein = .nein := by decide

/-- **Befund:** Rechtsfähig und erbwürdig ist erbfähig; fehlt die Rechtsfähigkeit, nicht. -/
theorem erbfaehig_beide : erbfaehig .ja .ja = .ja ∧ erbfaehig .nein .ja = .nein ∧ erbfaehig .offen .ja = .offen := by
  decide

/-! ## Taugliche Sicherheit (§ 1374) -/

/-- § 1374 Satz 1: Muss der Gläubiger eine Sache als Pfand zum Wert `angesetzterWertCent` annehmen? Über der Hälfte des
    Verkehrswerts nicht; darunter sagt der Satz nichts (`offen`).
    * @key 10001622/p1374/t1/satz1 -/
def mussAnnehmen (angesetzterWertCent verkehrswertCent : Nat) : Wertung :=
  if verkehrswertCent < 2 * angesetzterWertCent then .nein else .offen

/-- **Befund:** Haus mit 300 000 Euro Verkehrswert: zu 150 000,01 Euro muss niemand annehmen. -/
theorem ueber_haelfte_nicht_verpflichtet : mussAnnehmen 15000001 30000000 = .nein := by decide

/-- **Befund:** Bis zur Hälfte sagt § 1374 nichts. -/
theorem bis_haelfte_nichts_geregelt : mussAnnehmen 15000000 30000000 = .offen := by decide

/-- § 1374 Satz 2: Taugt der Bürge? **Lesart:** ‚ist ein tauglicher Bürge‘ als Definition gelesen, fehlt eines der beiden
    Merkmale, so ist er nicht tauglich (Umkehrschluss). Nach der Gegenlesart sagt der Satz nur, wer jedenfalls tauglich ist,
    und `.nein` wäre `.offen`.
    * @key 10001622/p1374/t1/satz2 -/
def buergeTauglich (angemessenesVermoegen imInlandKlagbar : Wertung) : Wertung :=
  angemessenesVermoegen.und imInlandKlagbar

/-- **Befund:** Beides ist nötig. -/
theorem buerge_braucht_beides :
    buergeTauglich .ja .ja = .ja ∧ buergeTauglich .ja .nein = .nein ∧ buergeTauglich .nein .ja = .nein := by decide

/-- **Befund (Annahme 3):** Stirbt der mögliche Erbe am Tag des Erbanfalls, bleibt es offen. -/
theorem selber_tag_offen : erwirbt ⟨2026, 3, 1⟩ .keine ⟨2026, 3, 1⟩ = .offen := by decide

end AustrianLawLean.ABGB.ErbanfallSicherheiten
