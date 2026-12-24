import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Musikschulgesetz 2024: Schulgeld und Aufteilung der Einnahmen (§ 9 TMG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Tirol, Gesamte Rechtsvorschrift vom 23. Dezember 2026 („Musikschulgesetz 2024, Tiroler“, TMG,
Gesetz vom 7. Februar 2024, LGBl Nr 12/2024, Gesetzesnummer `20000980`). § 9 steht im RIS mit Fassungsbeginn 1. April 2024
(Dokumentnummer `LTI40050608`). Das Vorgängergesetz (LGBl Nr 44/1992, nach § 22 Abs 1 außer Kraft) ist nicht geprüft.
Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 23. Dezember 2026, CC BY 4.0.
Eine Verordnung oder Richtlinie, mit der die Landesregierung die Höhe des Schulgeldes festsetzt, ist nicht geprüft.

Zitate (Wortlaut der Fassung vom 23. Dezember 2026):
* **§ 9 Abs 1 TMG:** „Für den Besuch von Landesmusikschulen ist von den Schülern ein angemessener Beitrag zu den Kosten der Errichtung und der Führung der Landesmusikschulen (Schulgeld) zu leisten.“
* **§ 9 Abs 2 TMG:** „Die Landesregierung hat das Schulgeld nach Unterrichtsarten und allgemeinen familiären Gesichtspunkten für alle Landesmusikschulen einheitlich festzusetzen. Dabei ist auf den mit den einzelnen Unterrichtsarten verbundenen Aufwand Bedacht zu nehmen.“
* **§ 9 Abs 4 TMG:** „Das Land Tirol hat die Einnahmen aus dem Schulgeld der (den) am Vertrag über den Gemeindebeitrag zum Schulaufwand der jeweiligen Landesmusikschule beteiligten Gemeinde(n) zu überlassen. Sind mehrere Gemeinden am Vertrag beteiligt, so hat die Aufteilung der Einnahmen im Verhältnis ihrer Leistungen nach § 6 Abs. 1 lit. b und c zu erfolgen.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **Keine Ermäßigung im Gesetz:** § 9 enthält keine Ermäßigung und keinen Erlass. Das Modell sagt nicht ‚nein‘, sondern ‚nicht geregelt‘
  (`ermaessigungNachGesetz = none`). Ob eine Verordnung oder Richtlinie eine Ermäßigung vorsieht, ist nicht geprüft.
* **Einheitliche Festsetzung nach familiären Gesichtspunkten:** Abs 2 nennt familiäre Gesichtspunkte als Maßstab. Ob daraus Staffelungen
  folgen, sagt das Gesetz nicht; das Modell rechnet keine Staffel.
* **Rundung nach unten:** „im Verhältnis ihrer Leistungen“ sagt nicht, wie Cent-Bruchteile gerundet werden. Das Modell rundet ab
  (`anteilCent`). Dabei bleibt ein Rest (bei drei gleichen Anteilen von 1 000 Cent 1 Cent), den das Gesetz keiner Gemeinde zuweist; das
  Modell weist ihn nicht zu. Die Leistungen nach § 6 Abs 1 lit b und c sind Eingaben.
* **Null als Gesamtleistung:** Ist die Gesamtleistung null, ist der Anteil nicht berechenbar (`none`), nicht null.
* **Einnahmen ohne Vertrag:** Abs 4 verteilt die Einnahmen nur an die am Vertrag beteiligten Gemeinden. Wie es ohne Vertrag ist, regelt
  Abs 4 nicht. Das Modell rechnet nur die Aufteilung zwischen beteiligten Gemeinden; das Land erhält nach Abs 4 nichts davon.

Nicht modelliert: Aufnahme, Anmeldung und Reihung (§ 8), Musikschulplan (§ 2), Gemeindebeitrag zum Schulaufwand (§ 6), Richtlinien für die
Landesmusikschulen (§ 11), Förderung von Gemeindemusikschulen einschließlich des Schulgeldes in gleicher Höhe (§ 13 mit Richtlinien),
Musikschulbeirat (§ 18 ff.).

## Geltungsbeginn

§ 9 gilt seit dem 1. April 2024 (§ 22 Abs 1; zugleich trat das Gesetz LGBl Nr 44/1992 außer Kraft, das nicht geprüft ist). Vor dem 1. April 2024 gibt `anteilZumStichtag` `none` aus.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm „Musikschulgesetz 2024“ und „Tiroler Musikschulgesetz“): keine
Treffer. Die Lvwg-Suche setzt einen Standard ab 1. Jänner 2014.

## Befunde

* **Das Gesetz regelt keine Ermäßigung (`ermaessigung_nicht_geregelt`):** ausgewiesen; ‚nicht geregelt‘, nicht ‚nein‘.
* **Ein Anteil überschreitet nie die Einnahme (`anteil_le_einnahme`).** Die Abrundung (Lesart) zeigen die Beispiele; der Rest
  bleibt unzugewiesen.

-/

-- Modultabelle: § 9 TMG (Schulgeld, Aufteilung der Einnahmen), Rechtsprechung: keine Treffer | `anteil_le_einnahme`

namespace AustrianLawLean.TirMSchG.Schulgeld

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung


/-- Eine Ermäßigung oder ein Erlass des Schulgeldes ist im Gesetz nicht geregelt. ‚nicht geregelt‘ heißt `none`, nicht ‚nein‘
    (Schweigen des Textes ist nicht ‚nein‘). -/
def ermaessigungNachGesetz : Option Wertung := none

/-- Das Gesetz schweigt zur Ermäßigung: kein Ergebnis wird vorgegeben (ausgewiesen). -/
theorem ermaessigung_nicht_geregelt : ermaessigungNachGesetz = none := rfl

/-- Anteil einer beteiligten Gemeinde an den Einnahmen aus dem Schulgeld (§ 9 Abs 4): die Einnahmen im Verhältnis `leistung` zu `gesamt`,
    in ganzen Cent abgerundet. Ist `gesamt` null oder `leistung` größer als `gesamt`, gibt es keinen Anteil (`none`). -/
def anteilCent (leistung gesamt einnahmeCent : Nat) : Option Nat :=
  if gesamt = 0 ∨ gesamt < leistung then none else some (einnahmeCent * leistung / gesamt)

/-- Ein Anteil überschreitet die Einnahme nie (ausgewiesen: Abschätzung). -/
theorem anteil_le_einnahme (l g e v : Nat) (h : anteilCent l g e = some v) : v ≤ e := by
  unfold anteilCent at h
  split at h
  · simp at h
  · rename_i hn
    have hl : l ≤ g := by omega
    have h' : e * l / g = v := Option.some.inj h
    rw [← h']
    apply Nat.div_le_of_le_mul
    calc e * l ≤ e * g := Nat.mul_le_mul_left e hl
      _ = g * e := Nat.mul_comm e g

/-- Beispiel: Zwei gleich starke Gemeinden teilen 1 000 Cent je zur Hälfte. -/
example : anteilCent 1 2 1000 = some 500 := rfl

/-- Beispiel mit Rundung: Bei drei gleichen Leistungen erhält eine Gemeinde von 1 000 Cent 333 Cent. -/
example : anteilCent 1 3 1000 = some 333 := rfl

/-- Beispiel: Gesamtleistung null: kein Anteil berechenbar. -/
example : anteilCent 0 0 1000 = none := rfl

/-- Beispiel: eine Leistung über der Gesamtleistung ist unmöglich. -/
example : anteilCent 5 1 1000 = none := rfl

/-- Anteil zum Stichtag: ab dem 1. April 2024 `anteilCent`, davor `none` (das Vorgängergesetz ist nicht geprüft). -/
def anteilZumStichtag (stichtag : Datum) (l g e : Nat) : Option Nat :=
  if Datum.le ⟨2024, 4, 1⟩ stichtag then anteilCent l g e else none

/-- Vor dem Inkrafttreten gibt das Modell keinen Anteil aus (ausgewiesen: nicht geprüft). -/
theorem vor_inkraft_kein_anteil (l g e : Nat) : anteilZumStichtag ⟨2024, 3, 31⟩ l g e = none := rfl

/-- Beispiel: am 1. April 2024 gilt § 9. -/
example : anteilZumStichtag ⟨2024, 4, 1⟩ 1 2 1000 = some 500 := rfl

end AustrianLawLean.TirMSchG.Schulgeld
