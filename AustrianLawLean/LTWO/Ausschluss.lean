import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Landtagswahl: Ausschluss von der Wählbarkeit wegen gerichtlicher Verurteilung (gemeinsam für drei Länder)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026, CC BY 4.0. Gesetzesnummern und
Dokumentnummern (Gesamtfassung vom 21. 12. 2026): Salzburg, Landtagswahlordnung 1998 `10001107`, § 37 Abs 1 und 2
`LSB40027533`; Tirol, Landtagswahlordnung 2017 `20000686`, § 4 Abs 3 und 4 `LTI40055492`; Kärnten, K-LTWO
`20000022`, § 39 Abs 1 `LKT40018439`.

Zitate (wörtlich, Salzburg § 37 Abs 1, Satz 2 bis 4):
* „Nicht wählbar ist, wer durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe oder zu einer bedingt nachgesehenen ein Jahr übersteigenden Freiheitsstrafe verurteilt wurde. Der Ausschluss von der Wählbarkeit endet nach sechs Monaten.“
* Salzburg § 37 Abs 2 Z 3 (wortgleich in Tirol § 4 Abs 3 lit c und Kärnten § 39 Abs 1): „zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
* Tirol § 4 Abs 4 Satz 1 und 2 (Fristbeginn): „Der Ausschluss nach Abs. 3 endet nach sechs Monaten. Diese Frist beginnt, sobald die Strafe vollstreckt ist und die mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen vollzogen oder weggefallen sind.“

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wählbarkeit‘ und ‚Landtagswahl Wahlberechtigung‘): keine Entscheidung,
die den Ausschluss dieser drei Länder auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Die Grenze liegt bei mehr als sechs Monaten (`unbedingt_grenze`, `bedingt_grenze`):** Eine unbedingte Strafe von genau sechs Monaten
  schließt nicht aus, eine von sieben Monaten schon; bei der bedingten Strafe ist die Grenze ein Jahr, also zwölf Monate.
* **Die Wirkung ist befristet (`beispiel_frist_beendet`):** Ein Urteil, das nach dem Wortlaut ausschließt, wirkt nur,
  solange der Ausschluss für dieses Urteil noch nicht beendet ist. Ob das der Fall ist, hängt an Tatsachen (Vollzug,
  Vorhaft, Sechs-Monats-Frist); das Modell nimmt sie je Urteil als Eingabe.

## Annahmen (Lesarten)

(1) Die Eingabe enthält nur Verurteilungen, die die Merkmale des Satzes erfüllen: durch ein inländisches Gericht,
mit Vorsatz begangen, von Amts wegen zu verfolgen, rechtskräftig. Diese Merkmale sind Tatsachen des Einzelfalls; das
Modell prüft sie nicht. Eine fahrlässige Tat, eine Privatanklage oder ein ausländisches Urteil darf nicht als
Eingabe kommen. (2) Jede Verurteilung wird für sich an den Grenzen gemessen; mehrere werden nicht zusammengezählt,
weil der Wortlaut eine Freiheitsstrafe je Verurteilung nennt. (3) Die Dauer ist in ganzen Monaten eingegeben. Der
Wortlaut „übersteigend“ meint eine Strafe, die länger als sechs (bzw. zwölf) Monate ist; eine Strafe von sechs
Monaten und einem Tag kann das Modell mit ganzen Monaten nicht ausdrücken (siehe Nicht modelliert). (4) Ob der
Ausschluss für ein Urteil am Tag der Wahl noch läuft, ist je Urteil eine Tatsache (Paar mit dem Wahrheitswert).

## Nicht modelliert

Die Sechs-Monats-Frist im Einzelnen (Beginn mit der Vollstreckung, Fristrechnung über Fristende), die Anrechnung der
Vorhaft, der Widerruf der bedingten Nachsicht (Tirol § 4 Abs 4 letzter Satz), die Rechtsfolgen nach anderen Gesetzen
(Salzburg § 37 Abs 2 Satz 1, Kärnten § 39 Abs 2 Satz 1 und 2), der Ausschluss vom Wahlrecht (§ 22 Abs 1 NRWO, Tirol § 4 Abs 1).

-/

namespace AustrianLawLean.LTWO

/-- Eine gerichtliche Verurteilung, wie die drei Wählbarkeitsnormen sie unterscheiden (Tatsache, Dauer in Monaten). -/
inductive Verurteilung where
  /-- Nicht bedingt nachgesehene Freiheitsstrafe von `monate` Monaten. -/
  | unbedingt (monate : Nat)
  /-- Bedingt nachgesehene Freiheitsstrafe von `monate` Monaten. -/
  | bedingt (monate : Nat)
  /-- Freiheitsstrafe von `monate` Monaten wegen §§ 304 bis 307b StGB (ohne Rücksicht auf die Nachsicht). -/
  | paragraph304bis307b (monate : Nat)
  deriving DecidableEq, Repr

/-- Schließt eine einzelne Verurteilung von der Wählbarkeit aus? Salzburg § 37 Abs 1 Satz 2 und Abs 2 Z 1 bis 3,
Tirol § 4 Abs 3 lit a bis c, Kärnten § 39 Abs 1 Satz 2 und Z 1 bis 3: unbedingt mehr als sechs Monate, bedingt mehr als
ein Jahr, oder mehr als sechs Monate wegen §§ 304 bis 307b StGB. -/
def schliesstAus : Verurteilung → Bool
  | .unbedingt m => decide (6 < m)
  | .bedingt m => decide (12 < m)
  | .paragraph304bis307b m => decide (6 < m)

/-- Ist die Wählbarkeit durch die Urteile ausgeschlossen? Jedes Urteil ist ein Paar aus der Verurteilung und der
Tatsache, dass sein Ausschluss am Tag der Wahl noch läuft (Vollzug oder Sechs-Monats-Frist, für dieses Urteil). Ein
Urteil schließt aus, wenn es nach `schliesstAus` ausschließt und sein Ausschluss noch läuft. -/
def wahlbarkeitsAusschluss (urteile : List (Verurteilung × Bool)) : Bool :=
  urteile.any (fun u => schliesstAus u.1 && u.2)

/-- Grenze unbedingt: sechs Monate schließen nicht aus, sieben Monate schon. -/
theorem unbedingt_grenze : schliesstAus (.unbedingt 6) = false ∧ schliesstAus (.unbedingt 7) = true := by
  decide

/-- Grenze bedingt: zwölf Monate schließen nicht aus, dreizehn schon. -/
theorem bedingt_grenze : schliesstAus (.bedingt 12) = false ∧ schliesstAus (.bedingt 13) = true := by
  decide

/-- Grenze §§ 304 bis 307b StGB: sechs Monate schließen nicht aus, sieben schon. -/
theorem paragraph304_grenze :
    schliesstAus (.paragraph304bis307b 6) = false ∧ schliesstAus (.paragraph304bis307b 7) = true := by
  decide

/-- Bedingte Nachsicht hebt die Grenze an: sieben bedingt verhängte Monate schließen nicht aus. -/
theorem bedingt_sieben_kein_ausschluss : schliesstAus (.bedingt 7) = false := by decide

/-- Mehr Monate schaden nie (unbedingte Strafe). Beispiel: `unbedingt 7` schließt aus, also auch `unbedingt 8`. -/
theorem unbedingt_mono (m m' : Nat) (h : m ≤ m') (hm : schliesstAus (.unbedingt m) = true) :
    schliesstAus (.unbedingt m') = true := by
  simp only [schliesstAus, decide_eq_true_eq] at hm ⊢
  omega

/-- Beispiel: sieben unbedingte Monate, Sechs-Monats-Frist läuft noch, also ausgeschlossen. -/
theorem beispiel_ausgeschlossen : wahlbarkeitsAusschluss [(.unbedingt 7, true)] = true := by decide

/-- Gegenbeispiel: sieben Monate, aber die Frist ist für dieses Urteil beendet, also nicht ausgeschlossen. -/
theorem beispiel_frist_beendet : wahlbarkeitsAusschluss [(.unbedingt 7, false)] = false := by decide

/-- Gegenbeispiel: sechs unbedingte Monate führen auch bei laufender Frist nicht zum Ausschluss. -/
theorem beispiel_sechs_monate_frei : wahlbarkeitsAusschluss [(.unbedingt 6, true)] = false := by decide

/-- Ein altes, beendetes Urteil stört nicht, ein frisches schon: ein Urteil je Eintrag. -/
theorem beispiel_altes_urteil_frisches_urteil :
    wahlbarkeitsAusschluss [(.unbedingt 7, false), (.unbedingt 2, true)] = false ∧
      wahlbarkeitsAusschluss [(.unbedingt 7, true), (.unbedingt 2, false)] = true := by decide

end AustrianLawLean.LTWO
