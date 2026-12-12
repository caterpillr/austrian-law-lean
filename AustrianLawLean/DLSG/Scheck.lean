import AustrianLawLean.DLSG.Geltungsbereich
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Unfallversicherungsbeitrag

/-!
# Dienstleistungsscheckgesetz: Wert und Preis des Schecks (§ 4 DLSG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Dienstleistungsscheckgesetz (DLSG), BGBl. I Nr. 45/2005,
Gesetzesnummer `20004105`: § 4 (`NOR40210867`, in Kraft seit 1. Jänner 2020; Abs 3 zuletzt geändert mit
BGBl. I Nr. 30/2014, § 16 `NOR40161707`). Der Unfallversicherungsbeitrag steht in § 51 Abs 1 Z 2 ASVG (1,1 %,
`ASVG.Beitragsgrundlage.uv`).

Zitate:
* **§ 4 Abs 2 DLSG:** „Der Wert des Dienstleistungsschecks entspricht dem Entgelt (§ 49 ASVG).“
* **§ 4 Abs 3 DLSG:** „Der Preis des Dienstleistungsschecks besteht aus dem Entgelt, dem Unfallversicherungsbeitrag und dem
  Verwaltungskostenanteil. Der Unfallversicherungsbeitrag und der Verwaltungskostenanteil betragen zusammen 2 vH des Entgelts,
  wobei der Verwaltungskostenanteil in jener Höhe zu leisten ist, welche der Differenz zwischen dem Prozentsatz des
  Unfallversicherungsbeitrages und 2 vH entspricht. Der Verwaltungskostenanteil ist vom Dienstgeber zu tragen.“
* **§ 4 Abs 4 DLSG:** „Der Dienstleistungsscheck kann nur eingelöst werden, wenn die erforderlichen Angaben auf dem
  Dienstleistungsscheck oder auf einem Beiblatt vorliegen.“
* **§ 4 Abs 6 DLSG:** „Der Dienstleistungsscheck ist auch gültig, wenn der Arbeitnehmer nicht arbeitsberechtigt im Sinne des
  § 1 Abs. 2 ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: siehe `DLSG.Geltungsbereich` (`ris.py judikatur "DLSG §1"`, 3 Rechtssätze, keiner zu § 4); `ris.py judikatur "DLSG §4"`
für Justiz und VwGH: 0 Treffer.

## Befunde

* **Der Preis ist 102 Prozent des Entgelts, Rundung nach unten (Lesart, `preis_beispiel`):** Der Aufschlag von 2 vH besteht aus
  dem Unfallversicherungsbeitrag (1,1 vH) und dem Verwaltungskostenanteil (0,9 vH). Für 100 Euro Entgelt kostet der Scheck
  102 Euro: 1,10 Euro Unfallversicherung, 0,90 Euro Verwaltungskosten.
* **Ändert sich der Satz der Unfallversicherung, bleibt der Preis gleich (`zuschlag_unabhaengig_vom_uv_satz`):** Der
  Verwaltungskostenanteil ist die Differenz auf 2 vH; solange der Unfallversicherungssatz nicht über 2 vH steigt, ändert sich nur
  die Aufteilung des Aufschlags, nicht der Preis.
* **Aufschlag und Entgelt (`zuschlag_zwei_vh`):** Der Aufschlag liegt für jedes Entgelt nie über 2 vH des Entgelts und weniger als
  1 Cent darunter (Rundung nach unten, Lesart); mehr Entgelt macht den Scheck nie billiger (`preis_monoton`).
* **Der Preis übersteigt den Wert um den Aufschlag (`verwaltungskosten_traegt_dienstgeber`, ausgewiesen):** Arithmetik; wer
  den Verwaltungskostenanteil trägt (der Dienstgeber, § 4 Abs 3 Satz 3), ist nicht modelliert.
* **§ 4 Abs 6 (Scheck gilt auch ohne Arbeitsberechtigung) ist nicht modelliert:** Das Modell kennt keine Gültigkeit des Schecks. Es
  zeigt nur, dass ein Einsatz mit nicht arbeitsberechtigtem Arbeitnehmer nicht nach § 1 Abs 1 erfasst ist
  (`ohne_berechtigung_nicht_erfasst`).

## Lesarten

* **Rundung (Lesart):** Das Gesetz sagt nichts zur Rundung von „2 vH des Entgelts“. Das Modell rundet in Cent nach unten (wie
  `ASVG.Beitragsgrundlage.beitrag`, § 51 ASVG nennt für Beiträge ebenfalls keine Rundung; das Modell übernimmt dessen
  Annahme). Der Verwaltungskostenanteil ist der Rest auf den Aufschlag.
* **Entgelt gleich Wert (Lesart):** „Entgelt (§ 49 ASVG)“ in § 4 Abs 2 wird als Entgelt nach § 2 Abs 3 DLSG (Stundenlohn,
  Urlaubsersatz, Sonderzahlungen) gelesen, so dass `Scheckentgelt.wert` den Aufschlag trägt, nicht nur das übrige Entgelt.

## Nicht modelliert

* Die Pflichtangaben und das Beiblatt (§ 4 Abs 1, 4; § 2 Abs 4 bis 6; § 3 Abs 3 und 4) als Prüfung der Vollständigkeit.
* Die Auszahlung durch die Österreichische Gesundheitskasse (§ 4 Abs 5), die Organisation (§§ 5 bis 7) und der Aufwandsersatz
  (§ 6).
* Der tatsächliche Satz des Unfallversicherungsbeitrags im Zeitablauf; das Modell verwendet 1,1 % (§ 51 Abs 1 Z 2 ASVG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DLSG.Scheck

open AustrianLawLean.ASVG
open AustrianLawLean.DLSG.Geltungsbereich

/-- § 4 Abs 3 Satz 2 DLSG: Unfallversicherungsbeitrag und Verwaltungskostenanteil zusammen, „2 vH des Entgelts“ (Satz in
    Hundertstel Prozent: 200; Rundung nach unten, Lesart). Beträge in Cent. -/
def zuschlag (wert : Nat) : Nat := Beitragsgrundlage.beitrag wert 200

/-- § 4 Abs 3 Satz 1 und 2 DLSG: Der Unfallversicherungsbeitrag, bei einem Satz `uvSatz` in Hundertstel Prozent
    (§ 51 Abs 1 Z 2 ASVG: 110, `ASVG.Beitragsgrundlage.uv`). -/
def uvAnteil (uvSatz wert : Nat) : Nat := Beitragsgrundlage.beitrag wert uvSatz

/-- § 4 Abs 3 Satz 2 DLSG: Der Verwaltungskostenanteil „in jener Höhe, welche der Differenz zwischen dem Prozentsatz des
    Unfallversicherungsbeitrages und 2 vH entspricht“ (als Rest des Aufschlags nach Abzug des Unfallversicherungsbeitrags,
    Lesart: Rundung dem Verwaltungskostenanteil zugeschlagen). -/
def verwaltungskostenanteil (uvSatz wert : Nat) : Nat := zuschlag wert - uvAnteil uvSatz wert

/-- § 4 Abs 3 Satz 1 DLSG: Der Preis des Schecks ist Entgelt plus Aufschlag; der Aufschlag besteht aus Unfallversicherungs-
    beitrag und Verwaltungskostenanteil. -/
def preis (wert : Nat) : Nat := wert + zuschlag wert

/-- Der Preis für den gesamten Scheck eines Einsatzes (§ 4 Abs 2 und 3 DLSG mit § 2 Abs 3 DLSG): Wert ist das ganze Entgelt. -/
def preisFuer (e : Scheckentgelt) : Nat := preis e.wert

/-- **Satz (§ 4 Abs 3 Satz 1):** Der Preis zerfällt in Entgelt, Unfallversicherungsbeitrag und Verwaltungskostenanteil,
    wenn der Unfallversicherungssatz höchstens 2 vH beträgt. -/
theorem preis_zerlegung (uvSatz wert : Nat) (h : uvSatz ≤ 200) :
    preis wert = wert + uvAnteil uvSatz wert + verwaltungskostenanteil uvSatz wert := by
  have : uvAnteil uvSatz wert ≤ zuschlag wert := by
    unfold uvAnteil zuschlag Beitragsgrundlage.beitrag
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  unfold verwaltungskostenanteil preis
  omega

/-- **Satz (§ 4 Abs 3 Satz 2, Preis unabhängig vom Unfallversicherungssatz):** Solange der Satz höchstens 2 vH beträgt,
    ergeben Unfallversicherungsbeitrag und Verwaltungskostenanteil zusammen für jeden Satz denselben Aufschlag; ändert sich der
    Satz, ändert sich nur die Aufteilung. -/
theorem zuschlag_unabhaengig_vom_uv_satz (uvSatz wert : Nat) (h : uvSatz ≤ 200) :
    uvAnteil uvSatz wert + verwaltungskostenanteil uvSatz wert = zuschlag wert := by
  have : uvAnteil uvSatz wert ≤ zuschlag wert := by
    unfold uvAnteil zuschlag Beitragsgrundlage.beitrag
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  unfold verwaltungskostenanteil
  omega

/-- **Satz (§ 4 Abs 3 Satz 2, Rundung):** Der Aufschlag liegt nie über 2 vH des Entgelts und weniger als ein Cent
    darunter (Rundung nach unten, Lesart): `100 * zuschlag ≤ 2 * wert < 100 * zuschlag + 100`. -/
theorem zuschlag_zwei_vh (wert : Nat) :
    100 * zuschlag wert ≤ 2 * wert ∧ 2 * wert < 100 * zuschlag wert + 100 := by
  unfold zuschlag Beitragsgrundlage.beitrag
  omega

/-- **Satz (Monotonie):** Mehr Entgelt macht den Scheck nie billiger. -/
theorem preis_monoton (w w' : Nat) (h : w ≤ w') : preis w ≤ preis w' := by
  unfold preis zuschlag Beitragsgrundlage.beitrag
  have : w * 200 / 10000 ≤ w' * 200 / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Ausgewiesen (entfaltet die Definitionen): Der Verwaltungskostenanteil ist nie größer als der ganze Aufschlag. -/
theorem verwaltungskosten_le_zuschlag (uvSatz wert : Nat) :
    verwaltungskostenanteil uvSatz wert ≤ zuschlag wert := by
  unfold verwaltungskostenanteil
  omega

/-- Ausgewiesen (Arithmetik, § 4 Abs 3 Satz 3 selbst ist nicht modelliert): Der Preis übersteigt den Wert des Schecks genau um den
    Aufschlag. -/
theorem verwaltungskosten_traegt_dienstgeber (e : Scheckentgelt) : preisFuer e - e.wert = zuschlag e.wert := by
  unfold preisFuer preis
  omega

/-- Ausgewiesen (wiederholt `Geltungsbereich.erfasst_nein_bei_feststehendem_ausschluss`; § 4 Abs 6 selbst ist nicht modelliert):
    bei fehlender Arbeitsberechtigung ist das Arbeitsverhältnis nicht nach § 1 Abs 1 erfasst. -/
theorem ohne_berechtigung_nicht_erfasst (grenze : Nat) (e : Einsatz) (h : e.arbeitsberechtigt = false) :
    erfasst grenze e = .nein :=
  erfasst_nein_bei_feststehendem_ausschluss grenze e h

/-- Beispiele (Nicht-Leerheit, Rechnung): 100 Euro Entgelt kosten 102 Euro (1,10 Euro Unfallversicherung, 0,90 Euro
    Verwaltungskosten); 33,33 Euro: Aufschlag 66 Cent, davon 36 Cent Unfallversicherung und 30 Cent Verwaltungskosten (Rundung
    nach unten); 49 Cent bringen noch keinen Aufschlag. -/
theorem preis_beispiel :
    preis 10000 = 10200 ∧ uvAnteil Beitragsgrundlage.uv 10000 = 110 ∧
      verwaltungskostenanteil Beitragsgrundlage.uv 10000 = 90 ∧
    zuschlag 3333 = 66 ∧ uvAnteil Beitragsgrundlage.uv 3333 = 36 ∧
      verwaltungskostenanteil Beitragsgrundlage.uv 3333 = 30 ∧
    zuschlag 49 = 0 ∧ zuschlag 50 = 1 := by
  decide

/-- Ausgewiesen (Rechnung): Der Unfallversicherungsanteil entspricht dem Beitrag des Dienstgebers nach
    `ASVG.Unfallversicherungsbeitrag.dienstgeber` (1,1 vH). -/
theorem uvAnteil_gleich_dienstgeberbeitrag (wert : Nat) :
    uvAnteil Beitragsgrundlage.uv wert = Unfallversicherungsbeitrag.dienstgeber wert := rfl

/-- Beispiel zu `zuschlag_unabhaengig_vom_uv_satz`: Bei 1,5 vH Unfallversicherung (Annahme) sind es 150 Cent Unfallversicherung
    und 50 Cent Verwaltungskosten, zusammen wie bei 1,1 vH 200 Cent Aufschlag auf 100 Euro. -/
theorem beispiel_anderer_satz :
    uvAnteil 150 10000 = 150 ∧ verwaltungskostenanteil 150 10000 = 50 ∧
      uvAnteil 150 10000 + verwaltungskostenanteil 150 10000 = zuschlag 10000 := by
  decide

/-- Beispiel: Der Scheck für 500 Euro Stundenlohn, 60 Euro Urlaubsersatz und 50 Euro Sonderzahlungen lautet auf 610 Euro
    und kostet 622,20 Euro. -/
theorem beispiel_preis_mit_zuschlaegen : preisFuer ⟨50000, 6000, 5000⟩ = 62220 := by
  decide

end AustrianLawLean.DLSG.Scheck
