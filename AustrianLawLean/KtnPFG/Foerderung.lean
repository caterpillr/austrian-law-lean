import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Parteienförderungsgesetz (K-PFG): Sockel und Steigerung nach dem Monatsentgelt, Rechenschaftsfrist (§§ 3, 4)

Fassung: RIS, Landesrecht Kärnten, Kärntner Parteienförderungsgesetz - K-PFG (Gesetzesnummer `10000130`), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl Nr 83/1991, letzte Änderung LGBl Nr 65/2026. Dokumentnummern: § 1 (`LKT40011625`), § 2 (`LKT40008806`), § 3 (`LKT40011626`),
§ 4 (`LKT40008808`).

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
* **§ 3 Abs 6a (Auszug):** „sind die errechneten Förderungssummen der einzelnen Landtagsparteien (Abs. 3 bis 6) im Verhältnis zur
  errechneten Gesamtsumme der Landesförderungen in der Höhe des Überschreitungsbetrages aliquot zu kürzen.“
* **§ 4 Abs 4 (Auszug):** „Die Landtagsparteien sind verpflichtet, der Landesregierung bis zum 15. Juni des der Förderung folgenden
  Kalenderjahres den Rechenschaftsbericht nach Abs. 1 zu übermitteln“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert sind: der Jahresbetrag vor Kürzung aus den beiden Teilen lit a und lit b (§ 3 Abs 2 bis 6), mit dem Monatsentgelt als
Eingabe, und die Frist für den Rechenschaftsbericht am 15. Juni des Folgejahres (§ 4 Abs 4).

**Lesarten und Annahmen:**
* Die Übermittlungstage sind **Tage des Einlangens** bei der Landesregierung, als gültige Kalendertage vorausgesetzt. Ein Postlauf (etwa
  nach § 33 Abs 3 AVG) ist nicht berücksichtigt; ob er hier gilt, sagt das Gesetz nicht, das bleibt offen.
* Das Monatsentgelt (§ 3 Abs 4) steht nicht im Gesetz, sondern im Kärntner Vertragsbedienstetengesetz; es ist eine Eingabe in Cent (der Anspruch im Jänner des Kalenderjahres).
* Der Betrag ist der nach § 3 Abs 3 bis 6 errechnete, **vor** der aliquoten Kürzung nach Abs 6a. Im Jahr einer Landtagswahl (Abs 7 und 8)
  rechnet das Modell nicht.
* Für eine Partei, die keine Landtagspartei (§ 1) ist, nennt § 3 keinen Betrag (`none`).
* Ob ein 15. Juni, der auf einen freien Tag fällt, auf den nächsten Werktag rückt, sagt das Gesetz nicht; zwischen beiden Enden ist das
  Ergebnis offen.

## Rechtsprechung

Abfrage vom 22. Dezember 2026 (RIS, Volltextsuche ‚ParteienförderungsG‘, der Kurztitel im RIS; VfGH, VwGH, LVwG). Alle Entscheidungen betreffen
frühere Fassungen und Bestimmungen, die nicht modelliert sind; vom VfGH und VwGH sind die Rechtssätze gelesen.

* **VwGH 24. 4. 2020, Ra 2019/03/0003** (ECLI:AT:VWGH:2020:RA2019030003.L02), zu § 1 Abs 2 in der Fassung LGBl Nr 57/2013: Voraussetzungen, unter denen
  eine politische Partei Landtagspartei ist; im Modell ist das eine Eingabe. Im selben Fall zuvor LVwG Kärnten 24. 4. 2018, KLVwG-547/7/2018
  (ECLI:AT:LVWGKA:2018:KLVwG.547.7.2018).
* **VwGH 26. 6. 2009, 2009/04/0034** (ECLI:AT:VWGH:2009:2009040034.X03), zu § 2 in der Fassung LGBl Nr 79/2008: ob die Förderung jedes Jahr neu zu
  beantragen ist. Der geltende § 2 Abs 1 verlangt einen jährlich zu stellenden Antrag.
* **VfGH 11. 3. 2014, B 1302/2013** (ECLI:AT:VFGH:2014:B1302.2013), zu § 5: keine Bedenken gegen die Höchstgrenze für Wahlwerbungsausgaben als
  Bedingung der Förderung.
* **VfGH 9. 10. 2008, G 255/07** (ECLI:AT:VFGH:2008:G255.2007), zu § 1 in der Fassung LGBl Nr 57/2005: Aufhebung einer Mindestzahl von zwei Mitgliedern, die während der
  laufenden Gesetzgebungsperiode eingeführt wurde.

Keine Aussage dieses Moduls stützt sich auf eine Entscheidung.

## Befunde

* **Lit b ist je Mitglied das Vierzigfache des Monatsentgeltes, lit a das Siebenfache** (Wortlaut; die Definitionen geben ihn wieder), dazu
  Sockelbeträge von 360 000 und 100 000 Euro.
* **Vor der Kürzung sinkt der Jahresbetrag einer Landtagspartei außerhalb eines Wahljahres nie mit dem Monatsentgelt oder den Mitgliedern
  (`ktnJahresbetrag_nie_sinkend`):** Für den ausbezahlten Betrag gilt das nicht ohne Weiteres, weil Abs 6a alle Förderungssummen aliquot kürzt.
* **Die Rechenschaftsfrist läuft bis zum 15. Juni des Folgejahres (`ktnBericht_grenze`):** Ein Bericht am 16. Juni 2027 für das Jahr 2026 ist
  verspätet. Fällt der 15. Juni auf einen freien Tag, ist bis zum nächsten Werktag offen (`ktnBericht_wochenende`).

## Nicht modelliert

* § 1 (Landtagsparteien), § 2 (Antrag, Vierteljahresüberweisungen, Ruhen der Überweisungen bei Verletzung der Pflichten nach § 4 Abs 4).
* § 3 Abs 1 (Verwendungszwecke im Einzelnen), Abs 6a (aliquote Kürzung), Abs 7 (Mitgliederzahl im Wahljahr) und Abs 8 (keine weiteren
  Raten nach dem Ausscheiden aus dem Landtag).
* § 4 Abs 1 bis 3, Abs 5 und Abs 6 (Aufzeichnungen, Wirtschaftsprüfer, Erlöschen des Anspruchs, Veröffentlichung).
* § 5 (Wahlwerbung: Höchstsumme samt Valorisierung nach Abs 1a, Bericht, Verlust des Antragsrechts).
* § 6 (Inkrafttreten) und die Übergangsbestimmungen (Art II, Art III und Art V des Änderungsgesetzes).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4 K-PFG: Jahresbetrag vor Kürzung, Frist für den Rechenschaftsbericht | `ktnJahresbetrag_nie_sinkend`, `ktnBericht_grenze`

namespace AustrianLawLean.KtnPFG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 3 Abs 3: Sockelbetrag lit a in Cent (100 000 Euro). -/
def sockelACent : Nat := 10000000

/-- § 3 Abs 5: Sockelbetrag lit b in Cent (360 000 Euro). -/
def sockelBCent : Nat := 36000000

/-- Eine Partei für die Förderung. Alle Felder sind Eingaben ohne Voreinstellung. -/
structure Partei where
  /-- § 1 und § 3 Abs 3 bis 6: die Partei ist eine Landtagspartei. -/
  landtagspartei : Bool
  /-- § 3 Abs 4 und 6: im Jänner des Kalenderjahres zustehendes Monatsentgelt nach dem Kärntner Vertragsbedienstetengesetz, Cent. -/
  monatsentgeltCent : Nat
  /-- § 3 Abs 4 und 6: Mitglieder des Landtages, mit denen die Partei auf Grund der letzten Wahl vertreten ist. -/
  mitglieder : Nat

/-- § 3 Abs 4: Steigerungsbetrag lit a, das Siebenfache des Monatsentgeltes mal Mitglieder. -/
def steigerungA (p : Partei) : Nat :=
  7 * p.monatsentgeltCent * p.mitglieder

/-- § 3 Abs 6: Steigerungsbetrag lit b, das Vierzigfache des Monatsentgeltes mal Mitglieder. -/
def steigerungB (p : Partei) : Nat :=
  40 * p.monatsentgeltCent * p.mitglieder

/-- § 3 Abs 2 bis 6: errechneter Jahresbetrag in Cent **vor** der Kürzung nach Abs 6a, außerhalb eines Wahljahres (Abs 7, 8).
`none`: keine Landtagspartei, § 3 nennt dafür keinen Betrag. -/
def jahresbetragVorKuerzungCent (p : Partei) : Option Nat :=
  if p.landtagspartei then some (sockelACent + steigerungA p + sockelBCent + steigerungB p) else none

/-- § 4 Abs 4: Rechenschaftsbericht bis 15. Juni des der Förderung folgenden Kalenderjahres, gemessen am Tag des Einlangens (kein Postlauf). Ob ein freier Tag die Frist verschiebt, ist offen. -/
def rechenschaftRechtzeitig (foerderJahr : Nat) (einlangen : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung { jahr := foerderJahr + 1, monat := 6, tag := 15 } einlangen

/-! ## Sätze -/

/-- § 3 Abs 4 und 6, Beispiel: bei einem Monatsentgelt von 10 Euro und einem Mitglied ist lit a 70 Euro und lit b 400 Euro. -/
example : steigerungA { landtagspartei := true, monatsentgeltCent := 1000, mitglieder := 1 } = 7000 ∧
    steigerungB { landtagspartei := true, monatsentgeltCent := 1000, mitglieder := 1 } = 40000 := by
  decide

/-- § 3 Abs 3 und 5: die beiden Sockelbeträge in Cent. -/
example : sockelACent = 10000000 ∧ sockelBCent = 36000000 := by decide

/-- § 3 Abs 3 und 5: ohne Mitglieder bleiben die beiden Sockelbeträge, zusammen 460 000 Euro. -/
example : jahresbetragVorKuerzungCent ⟨true, 0, 0⟩ = some 46000000 := by decide

/-- § 3: ein höheres Monatsentgelt oder mehr Mitglieder senken den errechneten Jahresbetrag (vor Kürzung) einer Landtagspartei nie. -/
theorem ktnJahresbetrag_nie_sinkend (e f a b : Nat) (he : e ≤ f) (hb : a ≤ b) :
    ∃ x y, jahresbetragVorKuerzungCent { landtagspartei := true, monatsentgeltCent := e, mitglieder := a } = some x ∧
      jahresbetragVorKuerzungCent { landtagspartei := true, monatsentgeltCent := f, mitglieder := b } = some y ∧ x ≤ y := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  have hA : 7 * e * a ≤ 7 * f * b := Nat.mul_le_mul (Nat.mul_le_mul_left 7 he) hb
  have hB : 40 * e * a ≤ 40 * f * b := Nat.mul_le_mul (Nat.mul_le_mul_left 40 he) hb
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.le_refl _) hA) (Nat.le_refl _)) hB

example : ∃ x y, jahresbetragVorKuerzungCent ⟨true, 1000, 1⟩ = some x ∧
    jahresbetragVorKuerzungCent ⟨true, 2000, 2⟩ = some y ∧ x ≤ y :=
  ktnJahresbetrag_nie_sinkend 1000 2000 1 2 (by decide) (by decide)

/-- § 3 (ausgewiesen, entfaltet die Definition): für eine Partei, die nicht Landtagspartei ist, ist kein Betrag geregelt. -/
theorem jahresbetrag_keine_landtagspartei (e m : Nat) :
    jahresbetragVorKuerzungCent ⟨false, e, m⟩ = none := rfl

example : jahresbetragVorKuerzungCent ⟨false, 500000, 3⟩ = none := by decide

/-- § 4 Abs 4: für das Förderjahr 2026 ist der 15. Juni 2027 rechtzeitig, der 16. Juni 2027 nicht mehr. -/
theorem ktnBericht_grenze :
    rechenschaftRechtzeitig 2026 ⟨2027, 6, 15⟩ = .ja ∧ rechenschaftRechtzeitig 2026 ⟨2027, 6, 16⟩ = .nein := by
  decide +kernel

/-- Der 15. Juni 2030 ist ein Samstag: am Montag, 17. Juni 2030, ist offen, ob der Bericht noch rechtzeitig ist. -/
theorem ktnBericht_wochenende : rechenschaftRechtzeitig 2029 ⟨2030, 6, 17⟩ = .offen := by
  decide +kernel

end AustrianLawLean.KtnPFG.Foerderung
