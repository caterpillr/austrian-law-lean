/-!
# Kärntner Parteienförderungsgesetz (K-PFG): Sockel und Steigerung nach dem Monatsentgelt, Rechenschaftsfrist (§§ 2, 3, 4)

Fassung: RIS, Landesrecht Kärnten, Kärntner Parteienförderungsgesetz - K-PFG (Gesetzesnummer 10000130), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl Nr 83/1991, letzte Änderung LGBl Nr 65/2026. Landesrecht im RIS hat keine Dokumentnummer je
Paragraph; die Zitate sind über die Gesetzesnummer und den Stand des Abrufs belegt.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 3 Abs 3:** „Die Höhe des Sockelbetrages der Förderung nach Abs. 1 lit. a beträgt 100.000 Euro für jede Landtagspartei (§ 1).“
* **§ 3 Abs 4 (Auszug):** „Die Höhe des Steigerungsbetrages der Förderung nach Abs. 1 lit. a ergibt sich für jede Landtagspartei (§ 1)
  aus der Vervielfachung des Siebenfachen des Monatsentgeltes, auf das Vertragsbedienstete des Landes des Entlohnungsschemas I (ohne
  Zulagen), Entlohnungsgruppe b, Entlohnungsstufe 19, nach dem Kärntner Vertragsbedienstetengesetz, in seiner jeweils geltenden
  Fassung, im Jänner eines Kalenderjahres Anspruch haben, mit der Zahl der Mitglieder des Landtages, mit denen die Landtagspartei auf
  Grund der letzten Wahl vertreten ist.“
* **§ 3 Abs 5:** „Die Höhe des Sockelbetrages der Förderung nach Abs. 1 lit. b beträgt 360.000 Euro für jede Landtagspartei (§ 1).“
* **§ 3 Abs 6 (Auszug):** „Die Höhe des Steigerungsbetrages der Förderung nach Abs. 1 lit. b ergibt sich für jede Landtagspartei (§ 1)
  aus der Vervielfachung des Vierzigfachen des Monatsentgeltes nach Abs. 4 mit der Zahl der Mitglieder des Landtages, mit denen die
  Landtagspartei auf Grund der letzten Wahl vertreten ist.“
* **§ 4 Abs 4 (Auszug):** „Die Landtagsparteien sind verpflichtet, der Landesregierung bis zum 15. Juni des der Förderung folgenden
  Kalenderjahres den Rechenschaftsbericht nach Abs. 1 zu übermitteln“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert sind: der Jahresbetrag aus den beiden Lit-a- und Lit-b-Teilen (§ 3 Abs 2 bis 6), mit dem Monatsentgelt als Eingabe, und
die Frist für den Rechenschaftsbericht am 15. Juni des Folgejahres (§ 4 Abs 4).

**Lesarten:**
* Das Monatsentgelt (§ 3 Abs 4) steht nicht im Gesetz, sondern im Kärntner Vertragsbedienstetengesetz; es ist eine Eingabe in Cent.
  Das Modell nimmt den Betrag, der im Jänner gilt; eine Änderung im Jahr ist nicht modelliert.
* Die Frist am 15. Juni ist ein Stichtag; eine Verschiebung sagt der Text nicht, das Modell verschiebt nichts.

## Rechtsprechung

Nicht abgefragt: Die Judikatur zu Landesrecht (`--land Kärnten`) ist in dieser Runde nicht abgerufen. Keine Aussage dieses Moduls
stützt sich auf eine Entscheidung.

## Befunde

* **Der Steigerungsbetrag des Buchstaben b ist das Vierzigfache des Monatsentgeltes je Mitglied, der des Buchstaben a das
  Siebenfache (`steigerungA`, `steigerungB`, Beispiel mit 10 Euro):** Der Unterschied liegt im Faktor (40 gegen 7) und im Sockel
  (360 000 gegen 100 000 Euro); das Modell rechnet beide mit demselben Monatsentgelt.
* **Der Jahresbetrag sinkt nie mit dem Monatsentgelt oder den Mitgliedern (`jahresbetrag_nie_sinkend`):** Ein höheres Monatsentgelt oder
  mehr Mitglieder lassen den Jahresbetrag gleich oder steigen.
* **Die Rechenschaftsfrist ist ein Stichtag am 15. Juni (`frist_grenze`):** Am 15. Juni des Folgejahres ist der Bericht noch
  rechtzeitig, am 16. Juni nicht mehr.

## Nicht modelliert

* § 1 (Landtagsparteien), § 2 (Antrag, Vierteljahresüberweisungen, Ruhen der Überweisungen bei Verletzung der Pflichten nach § 4 Abs 4).
* § 3 Abs 1 (Verwendungszwecke lit a und lit b im Einzelnen), § 3 Abs 6a, 7 und 8 (Kürzungen und weitere Regeln zum Steigerungsbetrag).
  Das Modell rechnet den Jahresbetrag ohne Kürzung; die Beträge (Sockel, Steigerung) sind nach den Absätzen 3 bis 6 gerechnet.
* § 4 Abs 1 bis 3 und Abs 5 (Aufzeichnungen, Wirtschaftsprüfer, Erlöschen des Anspruchs bei schwerwiegenden Beanstandungen).
* § 5 (Wahlwerbung: Höchstsumme 500 000 Euro, Bericht drei Monate nach dem Wahltag, Verlust des Antragsrechts; der Betrag ist
  im Gesetz ohne Valorisierung angegeben).
* § 6 (Inkrafttreten) und die Übergangsbestimmungen (Art II, Art III und Art V des Änderungsgesetzes).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KtnPFG.Foerderung

/-- § 3 Abs 3: Sockelbetrag lit a in Cent (100 000 Euro). -/
def sockelACent : Nat := 10000000

/-- § 3 Abs 5: Sockelbetrag lit b in Cent (360 000 Euro). -/
def sockelBCent : Nat := 36000000

/-- Eine Landtagspartei. Das Monatsentgelt (in Cent) und die Zahl der Mitglieder sind Eingaben. -/
structure Partei where
  /-- § 3 Abs 4 und 6: Monatsentgelt nach dem Kärntner Vertragsbedienstetengesetz, Cent (Eingabe). -/
  monatsentgeltCent : Nat
  /-- § 3 Abs 4 und 6: Mitglieder des Landtages, mit denen die Partei auf Grund der letzten Wahl vertreten ist. -/
  mitglieder : Nat

/-- § 3 Abs 4: Steigerungsbetrag lit a, das Siebenfache des Monatsentgeltes mal Mitglieder. -/
def steigerungA (p : Partei) : Nat :=
  7 * p.monatsentgeltCent * p.mitglieder

/-- § 3 Abs 6: Steigerungsbetrag lit b, das Vierzigfache des Monatsentgeltes mal Mitglieder. -/
def steigerungB (p : Partei) : Nat :=
  40 * p.monatsentgeltCent * p.mitglieder

/-- § 3 Abs 2 bis 6: Jahresbetrag in Cent, Sockel und Steigerung beider Teile. -/
def jahresbetragCent (p : Partei) : Nat :=
  sockelACent + steigerungA p + sockelBCent + steigerungB p

/-- § 4 Abs 4: Rechenschaftsbericht bis 15. Juni des Folgejahres (Monat und Tag, Stichtag ohne Verschiebung). -/
def rechenschaftRechtzeitig (monat tag : Nat) : Bool :=
  decide (monat ≤ 5 ∨ (monat = 6 ∧ tag ≤ 15))

/-! ## Sätze -/

/-- § 3 Abs 4 und 6, Beispiel: bei einem Monatsentgelt von 10 Euro und einem Mitglied ist lit a 70 Euro und lit b 400 Euro. -/
example : steigerungA { monatsentgeltCent := 1000, mitglieder := 1 } = 7000 ∧
    steigerungB { monatsentgeltCent := 1000, mitglieder := 1 } = 40000 := by
  decide

/-- § 3 Abs 4 und 6: ein höheres Monatsentgelt oder mehr Mitglieder senken den Jahresbetrag nie (er steigt oder bleibt gleich). -/
theorem jahresbetrag_nie_sinkend (e f a b : Nat) (he : e ≤ f) (hb : a ≤ b) :
    jahresbetragCent { monatsentgeltCent := e, mitglieder := a } ≤
      jahresbetragCent { monatsentgeltCent := f, mitglieder := b } := by
  unfold jahresbetragCent steigerungA steigerungB sockelACent sockelBCent
  have hA : 7 * e * a ≤ 7 * f * b := Nat.mul_le_mul (Nat.mul_le_mul_left 7 he) hb
  have hB : 40 * e * a ≤ 40 * f * b := Nat.mul_le_mul (Nat.mul_le_mul_left 40 he) hb
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.le_refl _) hA) (Nat.le_refl _)) hB

/-- § 3 Abs 3 und 5, Beispiel: ohne Mitglieder im Landtag bleiben die beiden Sockel. -/
example : jahresbetragCent { monatsentgeltCent := 500000, mitglieder := 0 } = 46000000 := by
  decide

/-- § 4 Abs 4: der 15. Juni des Folgejahres ist noch rechtzeitig, der 16. Juni nicht mehr. -/
theorem frist_grenze : rechenschaftRechtzeitig 6 15 = true ∧ rechenschaftRechtzeitig 6 16 = false := by
  decide

end AustrianLawLean.KtnPFG.Foerderung
