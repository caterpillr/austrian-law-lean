import AustrianLawLean.AlVG.Leistungshoehe

/-!
# Allaussagen zu §§ 20 und 21a AlVG: Schulungszuschlag, Anpassung, Familienzuschlag und Anrechnung

Fassung: wie `AlVG.Leistungshoehe` (RIS, geltende Fassung vom 16. Dezember 2026, Arbeitslosenversicherungsgesetz 1977, Gesetzesnummer `10008407`, `NOR40272227` für Art. 2 § 20,
`NOR40053737` für Art. 2 § 21a). Dieses Modul ändert keine Definition; es beweist für alle Eingaben, was `AlVG.Leistungshoehe` nur an einzelnen Werten
prüft (`Leistungshoehe.zuschlag_beispiele`, `Leistungshoehe.anpassung_beispiele`, `Leistungshoehe.anrechnung_beispiele` und andere). Quellen und Wortlaut stehen im Kopf
von `AlVG.Leistungshoehe`; hier werden Normen nur genannt, nicht neu zitiert.

## Was bewiesen ist

* **Schulungszuschlag (§ 20 Abs 6 Satz 1 bis 5).** Für alle Eingaben: Der Träger-Zuschuss nimmt den Zuschlag ganz (`schulungszuschlag_traeger_null`); nie mehr als das
  Fünffache (`schulungszuschlag_hoechstens_fuenffach`); mit höherer Dauerstufe nie weniger (ohne Zuschuss, `schulungszuschlag_stufen_geordnet`); mit höherem Arbeitslosengeld nie mehr
  (`schulungszuschlag_antiton_alg`); ein Zuschuss eines anderen Trägers höchstens das Dreifache (`schulungszuschlag_anderer_hoechstens_dreifach`). **Lesart des
  Satzbaus (kein Rechtssatz, nicht entschieden):** Das Modell bindet den Grenzbetrag nur an das Fünffache (Satz 3: „soweit dadurch … nicht überschritten wird“ steht im Satz
  über das Fünffache; Satz 2 nennt keine Grenze). Danach gebührt ab zwölf Monaten (ohne Zuschuss) in beiden `Leistungshoehe.GrenzLesart` mindestens das Dreifache
  (`schulungszuschlag_mindestens_dreifach`), und übersteigt das Arbeitslosengeld plus Dreifaches den Grenzbetrag, genau das Dreifache, die Summe geht dann über die Grenze
  (`schulungszuschlag_dreifach_bei_ueberschreitung`); eine Lesart, nach der die Grenze auch das Dreifache kappt, ist im Modell nicht dargestellt. Passt das Dreifache unter die Grenze,
  ist nach der Lesart ‚soweit‘ die Summe höchstens gleich der Grenze (`schulungszuschlag_soweit_summe_unter_grenze`).
  Die beiden Lesarten (ab zwölf Monaten, ohne Zuschuss) gehen genau dann verschieden aus, wenn die Grenze zwischen dem Arbeitslosengeld plus Dreifachem und plus
  Fünffachem liegt (`schulungszuschlag_lesarten_gdw`); ‚ganz oder gar nicht‘ ist nie mehr als „soweit“ (`schulungszuschlag_ganz_le_soweit`).
* **Anpassung (Abs 6 Satz 6).** Die kaufmännische Rundung liegt um höchstens einen halben Cent neben dem exakten Produkt (`valorisieren_rundung`), der Faktor 1000 ändert nichts
  (`valorisieren_faktor_tausend`), die Rundung ist in Betrag und Faktor monoton, und ein Faktor ab 1000 verkleinert nie (`valorisieren_nicht_kleiner`). Die Faltung
  Jahr für Jahr ist im Grundwert monoton (`wertNachAnpassungen_mono_grundwert`). **Lesart:** Das Rechnen aus dem gerundeten Vorjahreswert ist nicht dasselbe wie ein
  Schritt mit dem Gesamtfaktor (`anpassung_je_jahr_gerundet_unterscheidet`); der Text sagt dazu nichts (siehe ‚Wortlautfragen ohne eigenen Rechtssatz‘ in `AlVG.Leistungshoehe`).
* **Familienzuschlag (Abs 2 bis 5).** Der Betrag (ein Dreißigstel, gerundet) liegt für alle Kinderzuschüsse um höchstens einen halben Cent neben dem Dreißigstel
  (`familienzuschlagBetrag_rundung`), ist monoton, ist genau bis 14 Cent Kinderzuschuss null (`familienzuschlagBetrag_null_gdw`) und nie größer als der Kinderzuschuss
  selbst. **Feststehend schlägt offen:** Fällt eine feststehende Voraussetzung weg, ist der Familienzuschlag `nein`, welche Wertung auch offen bleibt
  (`familienzuschlagKind_nein_schlaegt_offen`, `familienzuschlagPartner_nein_schlaegt_offen`); ein `ja` setzt alle Voraussetzungen voraus
  (`familienzuschlagKind_ja_nur_wenn`, `familienzuschlagPartner_ja_nur_wenn`).
* **Anrechnung (§ 21a).** Das Nettoeinkommen ist nie größer als das ausgewiesene Einkommen und wächst mit diesem (`nettoeinkommen_le`, `nettoeinkommen_mono`); die
  Anrechnung (genauer: der Zähler der Tagesanrechnung; der Nenner ist nur für Monate 1 bis 12 positiv) ist genau dann null, wenn das Nettoeinkommen die Grenze nicht übersteigt (`anrechnungTag_null_gdw`), wächst mit dem Nettoeinkommen und sinkt mit der Grenze; bei
  einem Nettoeinkommen bis zur Grenze bleibt das Arbeitslosengeld unverändert (`nach_anrechnung_unveraendert`), sonst nie über dem Ausgangswert und genau dann null,
  wenn die Tagesanrechnung das Arbeitslosengeld erreicht (`nach_anrechnung_null_gdw`). Ein Monat mit mehr Tagen hat bei gleichem Nettoeinkommen nie eine höhere
  Tagesanrechnung (`anrechnungTag_tage_antiton`). ‚Vorübergehend‘ ist nach unten abgeschlossen (`vorUebergehend_abwaerts`, ausgewiesen: entfaltet die Definition; ebenso `anrechnungTag_tage_antiton`, Kreuzmultiplikation). Zur Satzbau-Lesart: Die Gegenlesart (Grenze kappt auch das Dreifache) ist nicht dargestellt; die Frage zur Grenze antwortet nur unter der Lesart des Modells.
* **Dauerstufe (Abs 6 Satz 2 und 3).** Je späterem letzten Tag der Maßnahme nie eine niedrigere Stufe (`dauerstufe_mono_ende`; Ordnung der Kalendertage ohne
  Gültigkeitsvoraussetzung, weil `Datum.le` lexikografisch ordnet).

**Annahmen:** Beträge in Cent; der Zuschlag `zuschlag`, der Grenzbetrag, das Arbeitslosengeld und der Faktor sind Eingaben (Zahlen des Gesetzestextes stehen in
`Leistungshoehe.schulungszuschlagGrund` und `Leistungshoehe.grenzbetragGrund`). Die Sätze über `Leistungshoehe.schulungszuschlag` gelten für beide Lesarten, wo nichts anderes steht;
eine Lesart wird dadurch nicht entschieden.

## Nicht bewiesen

* Die Monotonie von `Leistungshoehe.dauerstufe` im Beginn und die Verträglichkeit von `Leistungshoehe.dauertMindestens` mit der Zahl der Monate (braucht
  `Datum.plusMonate_mono_monate` für gültige Daten ab 2000; nicht hier).
* Ob der Faktor aus § 108f ASVG die Grundwerte tatsächlich gleich erhöht (Eingabe).

## Nicht modelliert

Wie in `AlVG.Leistungshoehe`; dieses Modul fügt keine Stelle hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21a AlVG (Allaussagen) | `schulungszuschlag_lesarten_gdw`, `schulungszuschlag_dreifach_bei_ueberschreitung`, `schulungszuschlag_antiton_alg`, `valorisieren_rundung`

namespace AustrianLawLean.AlVG.LeistungshoeheAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AlVG.Leistungshoehe

/-! ## Schulungszuschlag (§ 20 Abs 6 Satz 1 bis 5) -/

/-- Ausgewiesen (Entfaltung der Definition). Satz 4: Deckt der Träger der Einrichtung die Mehrkosten durch einen Zuschuss, gebührt kein Schulungszuschlag, für alle Eingaben und beide Lesarten.
    @key art2p20/abs6/satz4 -/
theorem schulungszuschlag_traeger_null (l : GrenzLesart) (z g a : Nat) (s : Dauerstufe) (b : Bool) :
    schulungszuschlag l z g a s true b = 0 := by
  simp [schulungszuschlag]

/-- Der Schulungszuschlag beträgt nie mehr als das Fünffache des einfachen Zuschlags (Satz 3), für alle Eingaben und beide Lesarten. -/
theorem schulungszuschlag_hoechstens_fuenffach (l : GrenzLesart) (z g a : Nat) (s : Dauerstufe) (t b : Bool) :
    schulungszuschlag l z g a s t b ≤ 5 * z := by
  cases l <;> cases s <;> cases t <;> cases b <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- Satz 5: Leistet ein anderer Ausbildungsträger oder ein Betrieb einen Zuschuss, gebührt höchstens das Dreifache, für alle Eingaben und beide Lesarten.
    @key art2p20/abs6/satz5 -/
theorem schulungszuschlag_anderer_hoechstens_dreifach (l : GrenzLesart) (z g a : Nat) (s : Dauerstufe) (t : Bool) :
    schulungszuschlag l z g a s t true ≤ 3 * z := by
  cases l <;> cases s <;> cases t <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- Ohne Zuschuss ist der Zuschlag mit der Dauerstufe nie niedriger (einfach ≤ dreifach ≤ bis fünffach), für beide Lesarten und alle Eingaben.
    @key art2p20/abs6/satz2 -/
theorem schulungszuschlag_stufen_geordnet (l : GrenzLesart) (z g a : Nat) :
    schulungszuschlag l z g a .unterVierMonate false false ≤ schulungszuschlag l z g a .abVierMonate false false ∧
    schulungszuschlag l z g a .abVierMonate false false ≤ schulungszuschlag l z g a .abZwoelfMonate false false := by
  cases l <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- Ein höheres Arbeitslosengeld ergibt nie einen höheren Schulungszuschlag (Grenzbetrag, Satz 3), für alle Stufen, Zuschüsse und beide Lesarten. -/
theorem schulungszuschlag_antiton_alg (l : GrenzLesart) (z g a a' : Nat) (s : Dauerstufe) (t b : Bool) (h : a ≤ a') :
    schulungszuschlag l z g a' s t b ≤ schulungszuschlag l z g a s t b := by
  cases l <;> cases s <;> cases t <;> cases b <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- „Ganz oder gar nicht“ gibt nie mehr als „soweit“ (beide Lesarten von Satz 3), für alle Eingaben. -/
theorem schulungszuschlag_ganz_le_soweit (z g a : Nat) (s : Dauerstufe) (t b : Bool) :
    schulungszuschlag .ganzOderGar z g a s t b ≤ schulungszuschlag .soweit z g a s t b := by
  cases s <;> cases t <;> cases b <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- **Wo sich die Lesarten unterscheiden:** Ab zwölf Monaten ohne Zuschuss gehen „soweit“ und ‚ganz oder gar nicht‘ genau dann verschieden aus, wenn der Grenzbetrag
    echt zwischen dem Arbeitslosengeld plus Dreifachem und dem Arbeitslosengeld plus Fünffachem liegt (bei Zuschlag null ist die Bedingung unerfüllbar). Für jedes andere
    Arbeitslosengeld ist die Lesart gleichgültig. Das ist eine Aussage über das Modell der Lesarten, keine Entscheidung zwischen ihnen. -/
theorem schulungszuschlag_lesarten_gdw (z g a : Nat) :
    schulungszuschlag .soweit z g a .abZwoelfMonate false false ≠ schulungszuschlag .ganzOderGar z g a .abZwoelfMonate false false ↔
    a + 3 * z < g ∧ g < a + 5 * z := by
  by_cases h : a + 5 * z ≤ g <;> simp [schulungszuschlag, h] <;> omega

/-- **Lesart des Satzbaus (kein Rechtssatz):** Ab zwölf Monaten ohne Zuschuss gebührt in beiden Lesarten mindestens das Dreifache; das Modell bindet den Grenzbetrag nur
    an das Fünffache (Satz 3), nicht an das Dreifache (Satz 2 nennt keine Grenze).
    @key art2p20/abs6/satz2 -/
theorem schulungszuschlag_mindestens_dreifach (l : GrenzLesart) (z g a : Nat) :
    3 * z ≤ schulungszuschlag l z g a .abZwoelfMonate false false := by
  cases l <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- **Lesart des Satzbaus (kein Rechtssatz):** Übersteigt das Arbeitslosengeld plus Dreifaches den Grenzbetrag, bleibt es ab zwölf Monaten (ohne Zuschuss) in beiden
    Lesarten beim Dreifachen; die Summe geht dann über die Grenze. Das gilt, weil das Modell den Grenzbetrag nur an das Fünffache bindet (Satz 3 gegenüber Satz 2).
    @key art2p20/abs6/satz3 -/
theorem schulungszuschlag_dreifach_bei_ueberschreitung (l : GrenzLesart) (z g a : Nat) (h : g < a + 3 * z) :
    schulungszuschlag l z g a .abZwoelfMonate false false = 3 * z := by
  cases l <;> (try simp [schulungszuschlag]) <;> (repeat' split) <;> omega

/-- Passt das Dreifache unter den Grenzbetrag, bleibt nach „soweit“ das Arbeitslosengeld mit Zuschlag ab zwölf Monaten (ohne Zuschuss) unter dem Grenzbetrag. -/
theorem schulungszuschlag_soweit_summe_unter_grenze (z g a : Nat) (h : a + 3 * z ≤ g) :
    a + schulungszuschlag .soweit z g a .abZwoelfMonate false false ≤ g := by
  simp [schulungszuschlag]
  omega

/-- Beispiel zu `schulungszuschlag_lesarten_gdw`: Arbeitslosengeld 36,00 €, Zuschlag 2,27 € (Grenzbetrag 46,67 €): 3600 + 681 = 4281 < 4667 < 3600 + 1135 = 4735,
    also gehen die Lesarten verschieden aus (1067 gegen 681); bei 20,00 € Arbeitslosengeld (2000 + 1135 = 3135 ≤ 4667) sind sie gleich, bei 44,00 € (4400 + 681 = 5081 > 4667)
    ebenfalls. -/
example :
    schulungszuschlag .soweit 227 4667 3600 .abZwoelfMonate false false = 1067 ∧
    schulungszuschlag .ganzOderGar 227 4667 3600 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .soweit 227 4667 2000 .abZwoelfMonate false false =
      schulungszuschlag .ganzOderGar 227 4667 2000 .abZwoelfMonate false false ∧
    schulungszuschlag .soweit 227 4667 4400 .abZwoelfMonate false false =
      schulungszuschlag .ganzOderGar 227 4667 4400 .abZwoelfMonate false false := by decide

/-- Beispiel zu `schulungszuschlag_dreifach_bei_ueberschreitung`: Bei 44,00 € Arbeitslosengeld gebührt nach beiden Lesarten das Dreifache (681); 4400 + 681 = 5081 liegt über 4667. -/
example :
    schulungszuschlag .soweit 227 4667 4400 .abZwoelfMonate false false = 681 ∧ 4400 + 681 > 4667 := by decide

/-! ## Anpassung (§ 20 Abs 6 Satz 6) -/

/-- Die kaufmännische Rundung liegt um höchstens einen halben Cent neben dem exakten Produkt: `|1000 · gerundet − Betrag · Faktor| ≤ 500` (alles in Tausendsteln Cent). -/
theorem valorisieren_rundung (b f : Nat) :
    1000 * valorisieren b f ≤ b * f + 500 ∧ b * f ≤ 1000 * valorisieren b f + 500 := by
  simp only [valorisieren]
  generalize b * f = p
  omega

/-- Der Faktor 1000 (Tausendstel, also 1,000) ändert den Betrag nicht. -/
theorem valorisieren_faktor_tausend (b : Nat) : valorisieren b 1000 = b := by
  simp only [valorisieren]
  omega

/-- Ein höherer Betrag ergibt auch nach der Rundung keinen niedrigeren Wert. -/
theorem valorisieren_mono_betrag (b b' f : Nat) (h : b ≤ b') : valorisieren b f ≤ valorisieren b' f := by
  simp only [valorisieren]
  exact Nat.div_le_div_right (by have := Nat.mul_le_mul_right f h; omega)

/-- Ein höherer Faktor ergibt auch nach der Rundung keinen niedrigeren Wert. -/
theorem valorisieren_mono_faktor (b f f' : Nat) (h : f ≤ f') : valorisieren b f ≤ valorisieren b f' := by
  simp only [valorisieren]
  exact Nat.div_le_div_right (by have := Nat.mul_le_mul_left b h; omega)

/-- Ein Faktor von mindestens 1000 (Tausendstel) verkleinert den Betrag nie. -/
theorem valorisieren_nicht_kleiner (b f : Nat) (h : 1000 ≤ f) : b ≤ valorisieren b f := by
  have := valorisieren_mono_faktor b 1000 f h
  rwa [valorisieren_faktor_tausend] at this

/-- Die Faltung über mehrere Jahre ist im Grundwert monoton: Ein höherer Grundwert ergibt nach denselben Anpassungen keinen niedrigeren Wert. -/
theorem wertNachAnpassungen_mono_grundwert (g g' : Nat) (fs : List Nat) (h : g ≤ g') :
    wertNachAnpassungen g fs ≤ wertNachAnpassungen g' fs := by
  induction fs generalizing g g' with
  | nil => simpa [wertNachAnpassungen] using h
  | cons f fs ih =>
    simp only [wertNachAnpassungen, List.foldl_cons] at ih ⊢
    exact ih _ _ (valorisieren_mono_betrag _ _ _ h)

/-- **Lesart (kein Rechtssatz):** Rechnet man Jahr für Jahr aus dem gerundeten Vorjahreswert (so das Modell, `wertNachAnpassungen`), kann das vom Rechnen in einem Schritt mit dem
    Gesamtfaktor abweichen. Zwei Anpassungen von je 1,002 lassen 2,27 € bei 2,27 € (Rundung je Jahr: 227,454 → 227), in einem Schritt mit dem auf Tausendstel gerundeten Gesamtfaktor 1,004 (genau 1,004004) ergeben sich
    2,28 € (227,908 → 228; mit 1,004004 ebenfalls 228). Der Text (Satz 6: „jährlich … zu vervielfachen und kaufmännisch auf einen Cent zu runden“) sagt nicht, welche Lesart gilt. -/
theorem anpassung_je_jahr_gerundet_unterscheidet :
    wertNachAnpassungen 227 [1002, 1002] = 227 ∧ valorisieren 227 1004 = 228 ∧
    wertNachAnpassungen 227 [1002, 1002] ≠ valorisieren 227 1004 := by decide

/-! ## Familienzuschlag (§ 20 Abs 2 bis 5) -/

/-- Abs 4: Der Familienzuschlag liegt für jeden Kinderzuschuss (Cent) um höchstens einen halben Cent neben einem Dreißigstel: `|30 · Betrag − Kinderzuschuss| ≤ 15`.
    @key art2p20/abs4 -/
theorem familienzuschlagBetrag_rundung (k : Nat) :
    30 * familienzuschlagBetrag k ≤ k + 15 ∧ k ≤ 30 * familienzuschlagBetrag k + 15 := by
  simp only [familienzuschlagBetrag]
  omega

/-- Ein höherer Kinderzuschuss ergibt nie einen niedrigeren Familienzuschlag. -/
theorem familienzuschlagBetrag_mono (k k' : Nat) (h : k ≤ k') : familienzuschlagBetrag k ≤ familienzuschlagBetrag k' := by
  simp only [familienzuschlagBetrag]
  omega

/-- Der Familienzuschlag ist genau dann null, wenn der Kinderzuschuss unter 15 Cent liegt (kaufmännische Rundung: 15 Cent Rest runden auf). -/
theorem familienzuschlagBetrag_null_gdw (k : Nat) : familienzuschlagBetrag k = 0 ↔ k < 15 := by
  simp only [familienzuschlagBetrag]
  omega

/-- Der Familienzuschlag ist nie größer als der Kinderzuschuss selbst. -/
theorem familienzuschlagBetrag_le (k : Nat) : familienzuschlagBetrag k ≤ k := by
  simp only [familienzuschlagBetrag]
  omega

/-- Kinder (Abs 2): Gehört die Person nicht zum Kreis, besteht kein Anspruch auf Familienbeihilfe oder ist der wesentliche Beitrag verneint, ist das Ergebnis `nein`,
    was auch immer bei den übrigen Merkmalen offen bleibt. Für alle Eingaben (feststehend schlägt offen).
    @key art2p20/abs2 -/
theorem familienzuschlagKind_nein_schlaegt_offen (k : Bool) (w : Wertung) (f : Bool) :
    (k = false → familienzuschlagKind k w f = .nein) ∧
    (f = false → familienzuschlagKind k w f = .nein) ∧
    (w = .nein → familienzuschlagKind k w f = .nein) := by
  cases k <;> cases f <;> cases w <;> simp [familienzuschlagKind, Wertung.und, Wertung.ofBool]

/-- Ausgewiesen (Entfaltung der Definition). Kinder (Abs 2): Ein `ja` setzt alle drei Voraussetzungen voraus. -/
theorem familienzuschlagKind_ja_nur_wenn (k : Bool) (w : Wertung) (f : Bool) :
    familienzuschlagKind k w f = .ja → k = true ∧ w = .ja ∧ f = true := by
  cases k <;> cases f <;> cases w <;> simp [familienzuschlagKind, Wertung.und, Wertung.ofBool]

/-- Partner (Abs 3, 5): Übersteigt das Einkommen die Geringfügigkeitsgrenze, gibt es keinen Zuschlag nach Abs 2 für eine minderjährige oder wegen Behinderung familienbeihilfeberechtigte Person im Haushalt oder in der Obsorge (`n = 0`) oder ist der wesentliche Beitrag verneint, ist
    das Ergebnis `nein`, welche Wertung auch offen bleibt. Für alle Eingaben.
    @key art2p20/abs3, art2p20/abs5 -/
theorem familienzuschlagPartner_nein_schlaegt_offen (e g : Nat) (w : Wertung) (n : Nat) :
    (g < e → familienzuschlagPartner e g w n = .nein) ∧
    (n = 0 → familienzuschlagPartner e g w n = .nein) ∧
    (w = .nein → familienzuschlagPartner e g w n = .nein) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have h1 : ¬ e ≤ g := by omega
    cases w <;> simp [familienzuschlagPartner, Wertung.und, Wertung.ofBool, h1]
  · subst h
    by_cases h1 : e ≤ g <;> cases w <;> simp [familienzuschlagPartner, Wertung.und, Wertung.ofBool, h1]
  · subst h
    by_cases h1 : e ≤ g <;> simp [familienzuschlagPartner, Wertung.und, Wertung.ofBool, h1]

/-- Ausgewiesen (Entfaltung der Definition). Partner (Abs 3, 5): Ein `ja` setzt alle drei Voraussetzungen voraus: Einkommen höchstens an der Grenze, wesentlicher Beitrag, mindestens ein Zuschlag nach Abs 2 für eine minderjährige oder wegen Behinderung familienbeihilfeberechtigte Person im gemeinsamen Haushalt oder in der Obsorge des Arbeitslosen oder des Partners (`n` zählt nur solche, wie im Grundmodul). -/
theorem familienzuschlagPartner_ja_nur_wenn (e g : Nat) (w : Wertung) (n : Nat) :
    familienzuschlagPartner e g w n = .ja → e ≤ g ∧ w = .ja ∧ 1 ≤ n := by
  by_cases h1 : e ≤ g <;> by_cases h2 : 1 ≤ n <;> cases w <;>
    simp [familienzuschlagPartner, Wertung.und, Wertung.ofBool, h1, h2]

/-! ## Anrechnung vorübergehender Erwerbstätigkeit (§ 21a) -/

/-- Abs 2: Das Nettoeinkommen ist nie größer als das ausgewiesene Einkommen (im Modell: Subtraktion in ℕ, Abzüge über dem Einkommen ergeben null; der Text regelt das nicht).
    @key art2p21a/abs2 -/
theorem nettoeinkommen_le (a s v : Nat) : nettoeinkommen a s v ≤ a := by
  simp only [nettoeinkommen]
  omega

/-- Ein höheres ausgewiesenes Einkommen ergibt (bei gleichen Abzügen) nie ein niedrigeres Nettoeinkommen. -/
theorem nettoeinkommen_mono (a a' s v : Nat) (h : a ≤ a') : nettoeinkommen a s v ≤ nettoeinkommen a' s v := by
  simp only [nettoeinkommen]
  omega

/-- Höhere abgeführte Steuern ergeben nie ein höheres Nettoeinkommen. -/
theorem nettoeinkommen_anti_steuern (a s s' v : Nat) (h : s ≤ s') : nettoeinkommen a s' v ≤ nettoeinkommen a s v := by
  simp only [nettoeinkommen]
  omega

/-- Ausgewiesen (Entfaltung der Definition). Abs 3: Der Zähler des täglichen Anrechnungsbetrags ist genau dann null, wenn das Nettoeinkommen die Geringfügigkeitsgrenze nicht übersteigt. -/
theorem anrechnungTag_null_gdw (n g j m : Nat) :
    (anrechnungTag n g j m).1 = 0 ↔ n ≤ g := by
  simp only [anrechnungTag]
  omega

/-- Ein höheres Nettoeinkommen ergibt nie einen niedrigeren Zähler der Tagesanrechnung (gleicher Monat und gleiche Grenze). -/
theorem anrechnungTag_mono_netto (n n' g j m : Nat) (h : n ≤ n') :
    (anrechnungTag n g j m).1 ≤ (anrechnungTag n' g j m).1 := by
  simp only [anrechnungTag]
  omega

/-- Eine höhere Geringfügigkeitsgrenze ergibt nie einen höheren Zähler der Tagesanrechnung. -/
theorem anrechnungTag_anti_grenze (n g g' j m : Nat) (h : g ≤ g') :
    (anrechnungTag n g' j m).1 ≤ (anrechnungTag n g j m).1 := by
  simp only [anrechnungTag]
  omega

/-- Für jeden Monat 1 bis 12 hat der Nenner der Tagesanrechnung mindestens 2800 (28 Tage mal 100). -/
theorem anrechnungTag_nenner_mindestens (n g j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    2800 ≤ (anrechnungTag n g j m).2 := by
  have hm : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by omega
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [anrechnungTag, Datum.tageImMonat] <;> split <;> omega

/-- Ausgewiesen (Entfaltung der Definition). Bei gleichem Nettoeinkommen ist die Tagesanrechnung in einem Monat mit mehr Tagen nie höher (antiton in der Zahl der Tage; als Bruch verglichen:
    `Zähler · Nenner ≤ Zähler · Nenner'` für `Nenner ≤ Nenner'`). Für Monate 1 bis 12 sinnvoll; bei ungültigen Monaten ist der Nenner null und die Aussage nichtssagend. -/
theorem anrechnungTag_tage_antiton (n g j m j' m' : Nat)
    (h : Datum.tageImMonat j m ≤ Datum.tageImMonat j' m') :
    (anrechnungTag n g j m).1 * (anrechnungTag n g j m).2 ≤ (anrechnungTag n g j m).1 * (anrechnungTag n g j' m').2 := by
  simp only [anrechnungTag]
  exact Nat.mul_le_mul_left _ (by omega)

/-- Abs 1 Satz 1: Bei einem Nettoeinkommen bis zur Geringfügigkeitsgrenze bleibt das tägliche Arbeitslosengeld unverändert (als Bruch: Zähler = Arbeitslosengeld mal Nenner). -/
theorem nach_anrechnung_unveraendert (alg n g j m : Nat) (h : n ≤ g) :
    (tagesbetragNachAnrechnung alg (anrechnungTag n g j m)).1 =
      alg * (tagesbetragNachAnrechnung alg (anrechnungTag n g j m)).2 := by
  have : (anrechnungTag n g j m).1 = 0 := (anrechnungTag_null_gdw n g j m).2 h
  simp [tagesbetragNachAnrechnung, this]

/-- Die Anrechnung erhöht das Arbeitslosengeld nie: Der Zähler nach der Anrechnung ist höchstens Arbeitslosengeld mal Nenner. -/
theorem nach_anrechnung_le (alg : Nat) (a : Nat × Nat) :
    (tagesbetragNachAnrechnung alg a).1 ≤ alg * (tagesbetragNachAnrechnung alg a).2 := by
  simp only [tagesbetragNachAnrechnung]
  omega

/-- Das Arbeitslosengeld ist an einem Anspruchstag genau dann ganz aufgezehrt, wenn die Tagesanrechnung es erreicht: `Zähler ≥ Arbeitslosengeld · Nenner`. -/
theorem nach_anrechnung_null_gdw (alg : Nat) (a : Nat × Nat) :
    (tagesbetragNachAnrechnung alg a).1 = 0 ↔ alg * a.2 ≤ a.1 := by
  simp only [tagesbetragNachAnrechnung]
  omega

/-- Ein höheres Nettoeinkommen lässt nie ein höheres Arbeitslosengeld übrig (gleicher Nenner, also gleicher Monat und gleiche Grenze). -/
theorem nach_anrechnung_anti_netto (alg n n' g j m : Nat) (h : n ≤ n') :
    (tagesbetragNachAnrechnung alg (anrechnungTag n' g j m)).1 ≤
      (tagesbetragNachAnrechnung alg (anrechnungTag n g j m)).1 := by
  have := anrechnungTag_mono_netto n n' g j m h
  simp only [tagesbetragNachAnrechnung, anrechnungTag] at this ⊢
  omega

/-- Ausgewiesen (Entfaltung der Definition). Abs 1 Satz 2: ‚Vorübergehend‘ ist nach unten abgeschlossen: Was bei `t` Tagen vorübergehend ist, ist es bei weniger Tagen auch (Zählung: vier Wochen = 28 Tage, Lesart; das Modell stellt ‚vereinbart‘ (Beschäftigung) und ‚ausgeübt‘ (selbständig) nur durch die Zahl der Tage dar). -/
theorem vorUebergehend_abwaerts (t t' : Nat) (h : t' ≤ t) (hv : vorUebergehend t = true) : vorUebergehend t' = true := by
  simp only [vorUebergehend, decide_eq_true_eq] at hv ⊢
  omega

/-! ## Dauerstufe (§ 20 Abs 6 Satz 2 und 3) -/

/-- `Datum.le` ist transitiv (lexikografisch, für beliebige Werte). -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) : Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Ein späterer letzter Tag der Maßnahme erfüllt jede Mindestdauer nicht seltener als ein früherer. -/
theorem dauertMindestens_mono_ende (b e e' : Datum) (m : Nat) (h : Datum.le e e' = true)
    (hd : dauertMindestens b e m = true) : dauertMindestens b e' m = true :=
  le_trans' _ _ _ hd h

/-- Rang der Dauerstufe (einfach, dreifach, bis fünffach). -/
def rang : Dauerstufe → Nat
  | .unterVierMonate => 0
  | .abVierMonate => 1
  | .abZwoelfMonate => 2

example : rang .unterVierMonate < rang .abVierMonate ∧ rang .abVierMonate < rang .abZwoelfMonate := by decide

/-- Ein späterer letzter Tag der Maßnahme ergibt nie eine niedrigere Dauerstufe (für jeden Beginn).
    @key art2p20/abs6/satz2 -/
theorem dauerstufe_mono_ende (b e e' : Datum) (h : Datum.le e e' = true) :
    rang (dauerstufe b e) ≤ rang (dauerstufe b e') := by
  have h12 := dauertMindestens_mono_ende b e e' 12 h
  have h4 := dauertMindestens_mono_ende b e e' 4 h
  simp only [dauerstufe, rang]
  by_cases a : dauertMindestens b e 12 = true
  · simp [a, h12 a]
  · by_cases c : dauertMindestens b e' 12 = true
    · simp [a, c]
      split <;> omega
    · simp [a, c]
      by_cases d : dauertMindestens b e 4 = true
      · simp [d, h4 d]
      · simp [d]

/-- Beispiel zu `dauerstufe_mono_ende`: Beginn 1. 3. 2026; letzter Tag 29. 6. 2026 (unter vier Monaten), 30. 6. 2026 (ab vier Monaten), 28. 2. 2027 (ab zwölf Monaten). -/
example :
    rang (dauerstufe ⟨2026, 3, 1⟩ ⟨2026, 6, 29⟩) ≤ rang (dauerstufe ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩) ∧
    rang (dauerstufe ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩) ≤ rang (dauerstufe ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩) := by decide +kernel

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := schulungszuschlag_traeger_null .soweit 200 100000 80000 .abVierMonate false
example := schulungszuschlag_hoechstens_fuenffach .soweit 200 100000 80000 .abZwoelfMonate false false
example := schulungszuschlag_anderer_hoechstens_dreifach .soweit 200 100000 80000 .abVierMonate false
example := schulungszuschlag_stufen_geordnet .ganzOderGar 200 100000 80000
example := schulungszuschlag_antiton_alg .soweit 200 100000 80000 90000 .abZwoelfMonate false false (by decide)
example := schulungszuschlag_ganz_le_soweit 200 100000 80000 .abZwoelfMonate false false
example := schulungszuschlag_lesarten_gdw 200 100000 99200
example := schulungszuschlag_mindestens_dreifach .soweit 200 100000 80000
example := schulungszuschlag_dreifach_bei_ueberschreitung .soweit 200 80000 99800 (by decide)
example := schulungszuschlag_soweit_summe_unter_grenze 200 100000 80000 (by decide)
example := valorisieren_rundung 227 1004
example := valorisieren_faktor_tausend 227
example := valorisieren_mono_betrag 227 300 1004 (by decide)
example := valorisieren_mono_faktor 227 1002 1004 (by decide)
example := valorisieren_nicht_kleiner 227 1004 (by decide)
example := wertNachAnpassungen_mono_grundwert 227 300 [1002, 1004] (by decide)
example := anpassung_je_jahr_gerundet_unterscheidet.1
example := familienzuschlagBetrag_rundung 97
example := familienzuschlagBetrag_mono 97 200 (by decide)
example := familienzuschlagBetrag_null_gdw 15
example := familienzuschlagBetrag_le 97
example := familienzuschlagKind_nein_schlaegt_offen false .offen true
example := familienzuschlagKind_ja_nur_wenn true .ja true
example := familienzuschlagPartner_nein_schlaegt_offen 60000 55000 .offen 1
example := familienzuschlagPartner_ja_nur_wenn 0 55000 .ja 1
example := nettoeinkommen_le 100000 10000 5000
example := nettoeinkommen_mono 100000 120000 10000 5000 (by decide)
example := nettoeinkommen_anti_steuern 100000 10000 12000 5000 (by decide)
example := anrechnungTag_null_gdw 60000 55110 2026 3
example := anrechnungTag_mono_netto 60000 70000 55110 2026 3 (by decide)
example := anrechnungTag_anti_grenze 60000 55110 60000 2026 3 (by decide)
example := anrechnungTag_nenner_mindestens 60000 55110 2026 3 (by decide) (by decide)
example := anrechnungTag_tage_antiton 60000 55110 2026 2 2026 3 (by decide)
example := nach_anrechnung_unveraendert 3000 50000 55110 2026 3 (by decide)
example := nach_anrechnung_le 3000 (60000, 55110)
example := nach_anrechnung_null_gdw 3000 (60000, 55110)
example := nach_anrechnung_anti_netto 3000 60000 70000 55110 2026 3 (by decide)
example := vorUebergehend_abwaerts 20 10 (by decide) (by decide)
example := dauertMindestens_mono_ende ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ 4 (by decide +kernel) (by decide +kernel)
example := dauerstufe_mono_ende ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ (by decide +kernel)

end AustrianLawLean.AlVG.LeistungshoeheAllaussagen
