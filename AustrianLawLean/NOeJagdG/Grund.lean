import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# NÖ Jagdgesetz 1974: Eigenjagd, Ruhen der Jagd und Meldefrist für Wild- und Jagdschäden (§§ 6, 17, 107)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 25. Dezember 2026. NÖ Jagdgesetz 1974, Gesetzesnummer 20000559.
Dokumentnummern: § 6 (`LNO40003862`), § 17 (`LNO40085722`), § 107 (`LNO40003975`), § 110 (`LNO40082473`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 6 Abs 1 (Auszug):** „Die Befugnis zur Eigenjagd steht in der Regel dem Eigentümer einer zusammenhängenden Grundfläche von mindestens 115 Hektar zu,
  […]“
* **§ 17 Abs 2 (Auszug):** „Die Bezirksverwaltungsbehörde hat ferner das Ruhen der Jagd auf die Dauer der nächstfolgenden Jagdperiode über Antrag des
  Jagdausübungsberechtigten oder des Eigentümers für solche Grundstücke zu verfügen, die durch eine schalenwilddichte Umfriedung
  (Gitter, Zaun, Mauer usw.) dauernd derart umschlossen sind, […]“
* **§ 107 Abs 1 (Satz 1):** „Jagd- oder Wildschäden sind vom Geschädigten binnen zwei Wochen, nachdem ihm der Schaden bekannt wurde, bei sonstigem Verlust
  des Anspruches beim Jagdausübungsberechtigten oder dessen Bevollmächtigten geltend zu machen.“
* **§ 107 Abs 2:** „Bei Jagd- oder Wildschäden im Wald tritt an Stelle der zweiwöchigen Frist zur Geltendmachung eine solche von vier Wochen.“
* **§ 110 Abs 1 (Satz 1):** „Der Geschädigte hat innerhalb von zwei Wochen nach fruchtlosem Ablauf der für einen Vergleich gemäß § 107 Abs. 1
  festgesetzten Frist bei der örtlich zuständigen Bezirksverwaltungsbehörde seinen Anspruch auf Ersatz von Jagd- und Wildschäden anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (Norm „JagdG NÖ 1974 §17“: 9 Rechtssätze des VwGH, 27 Entscheidungen der Landesverwaltungsgerichte; „§107“:
19 Rechtssätze des VwGH, keine der Landesverwaltungsgerichte). Nicht einzeln ausgewertet.
* **VwGH Ra 2018/03/0031** (28. 3. 2018, ECLI:AT:VWGH:2018:RA2018030031.L01): Der VfGH habe in seinem Beschluss über die Ablehnung der
  Beschwerde keine Veranlassung gesehen, die Rechtslage nach dem OÖ Jagdgesetz 1964 anders zu beurteilen als die nach dem NÖ
  Jagdgesetz (VfGH 10. 10. 2017, E 2446/2015 und weitere). Keine eigene Rechtsfolge im Modell.

## Befunde

* **Schalenwilddicht nötig (`ohne_schalenwilddicht_kein_antrag`):** Ein Zaun, durch den Schalenwild kommt, reicht für das Ruhen
  nicht.
* **Erst zur nächsten Jagdperiode (`noe_antrag_wirkt_spaeter`):** Wer heute den Antrag stellt, bekommt das Ruhen nicht sofort.
* **Weidezaun, fremde Personen (`noe_weidezaun_kein_antrag`, `noe_ohne_tore_kein_antrag`):** Ein Weidezaun genügt nicht, und wer über oder
  durch den Zaun kommt, ohne die Tore zu benützen, schließt das Ruhen aus.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 6 Abs 2 (Grenzlage), § 107 Abs 1 Satz 2 (Vergleichsfrist) und das Verfahren nach § 110 (von ihm nur die Frist des Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 17 und 107 NÖ Jagdgesetz 1974: Eigenjagd ab 115 Hektar, Ruhen der Jagd, Wildschaden binnen zwei Wochen (Wald vier) | `ohne_schalenwilddicht_kein_antrag`

namespace AustrianLawLean.NOeJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 6 Abs 1: Mindestfläche der Eigenjagd in Hektar. -/
def mindestEigenjagdHa : Nat := 115

/-- § 17 Abs 2: Das Ruhen wird auf die Dauer der nächstfolgenden Jagdperiode verfügt. -/
def antragWirktAb : Wirkungsbeginn := .naechsteJagdperiode

/-- § 17 Abs 1 bis 3. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten then .vonSelbst
  else if g.fest && g.nurDurchTore && g.schalenwilddicht && !g.nurWeidezaun then .aufAntrag
  else .keines

/-- § 110 Abs 1: Tage, um nach fruchtlosem Vergleich den Anspruch bei der Behörde anzumelden. -/
def anmeldungBehoerdeTage : Nat := 14

/-- § 107 Abs 1 und 2: Tage ab Kenntnis, um den Schaden beim Jagdausübungsberechtigten geltend zu machen. -/
def meldefristTage (wald : Bool) : Nat := if wald then 28 else 14

theorem noe_antrag_wirkt_spaeter : antragWirktAb = .naechsteJagdperiode := rfl

theorem noe_weidezaun_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (hw : g.nurWeidezaun = true) : ruhen g = .keines := by
  simp [ruhen, hh, hw]

theorem noe_ohne_tore_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (ht : g.nurDurchTore = false) : ruhen g = .keines := by
  simp [ruhen, hh, ht]

theorem noe_wald_frist_doppelt : meldefristTage false = 14 ∧ meldefristTage true = 28 := by decide

theorem ohne_schalenwilddicht_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (hs : g.schalenwilddicht = false) :
    ruhen g = .keines := by
  simp [ruhen, hh, hs]

/-- § 6 Abs 1: die Eigenjagd ab 115 Hektar (ausgewiesen: entfaltet die Definition). -/
theorem noe_eigenjagd_ab : mindestEigenjagdHa = 115 := rfl

/-- § 110 Abs 1: zwei Wochen (ausgewiesen: entfaltet die Definition). -/
theorem noe_anmeldung_behoerde : anmeldungBehoerdeTage = 2 * 7 := rfl

end AustrianLawLean.NOeJagdG.Grund
