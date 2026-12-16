import AustrianLawLean.Grundlagen.Datum

/-!
# Kleingartengesetz: Unterpachtzins, Rückforderung und Abrechnung (§§ 5 Abs 4, 11, 11a)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, Fassung vom 13. Dezember 2026, CC BY 4.0.
§ 5 gilt in dieser Fassung seit 22. März 1990, § 11 seit 22. März 1990, § 11a seit 1. Jänner 2002.

**§ 11 KlGG** (NOR12146556): Abs 1: „Der Unterpachtzins besteht höchstens aus einem verhältnismäßigen Teil a) des vom
Generalpächter zu leistenden Pachtzinses, b) der vom Generalpächter für den Pachtgrund zu leistenden Steuern und Abgaben,
c) der angemessenen Verwaltungskosten und d) der Kosten der vom Generalpächter errichteten gemeinsamen Anlagen und
Einrichtungen.“ Abs 2: „Der Anteil nach Abs. 1 bestimmt sich nach dem Verhältnis der Fläche des einzelnen Kleingartens zur
Gesamtfläche der in Unterpacht gegebenen Kleingärten.“ Abs 5: „Bei Abschluß des Unterpachtvertrages ist der Generalpächter
berechtigt, den Ersatz einer dem bisherigen Unterpächter nach § 16 Abs. 1 geleisteten Entschädigung vom neuen Unterpächter
zu verlangen. Ablöseleistungen, die dieses Ausmaß übersteigen, können innerhalb eines Jahres, gerechnet vom Zeitpunkt der
Leistung, zurückgefordert werden. Auf den Rückforderungsanspruch kann im voraus nicht verzichtet werden.“ Abs 6: „Der
Anspruch auf Rückforderung von Leistungen, die das nach den Abs. 1 bis 3 zulässige Ausmaß des Unterpachtzinses übersteigen,
verjährt in jedem Fall innerhalb von drei Jahren, gerechnet vom Zeitpunkt der Leistung. Die Verjährung ist gehemmt, solange
ein Verfahren zur Festsetzung der Höhe des Unterpachtzinses anhängig ist. Auf den Rückforderungsanspruch kann im voraus
nicht verzichtet werden.“

**§ 11a KlGG** (NOR40021790): Abs 1 Satz 1 und 4: „Der Generalpächter hat die im Lauf des Kalenderjahres fällig gewordenen
Pachtzinse, Steuern und öffentlichen Abgaben, Kosten der gemeinsamen Anlagen und Einrichtungen sowie die angemessenen
Verwaltungskosten spätestens zum 30. Juni des folgenden Kalenderjahres abzurechnen; er hat die Abrechnung mindestens vier
Wochen lang während der vereinsüblichen Betriebs- und Sprechzeiten an einer geeigneten Stelle zur Einsicht durch die
Unterpächter aufzulegen [...]. Die Einsichtsmöglichkeit ist mindestens zwei Wochen vor ihrem Beginn an der sonst für
Ankündigungen in der Kleingartenanlage üblichen Stelle bekanntzumachen.“ Abs 3: „Der Generalpächter hat spätestens vor
Ablauf des laufenden Kalenderjahres mindestens vier Wochen lang [...] eine Vorausschau aufzulegen [...].“ Abs 4 Satz 2:
„[...] unter Androhung einer Ordnungsstrafe bis zu 1 900 Euro aufzutragen, binnen einer angemessenen, 14 Tage nicht
übersteigenden Frist die Abrechnung oder die Vorausschau zu legen [...].“

**§ 5 Abs 4 KlGG** (NOR12146550, für Generalpachtverträge; § 18 verweist für Einzelpachtverträge sinngemäß darauf): „Der
Anspruch auf Rückforderung von Leistungen, die das nach den Abs. 1 oder 2 zulässige Ausmaß des Pachtzinses übersteigen,
verjährt in jedem Fall innerhalb von drei Jahren, gerechnet vom Zeitpunkt der Leistung.“

## Rechtsprechung

Abfrage im RIS (Justiz, Norm „KlGG §11“, 3 Treffer, „KlGG“ 65 Treffer). Gelesen im Wortlaut:

* **RS0119536** (OGH 5 Ob 75/04x, 3 Ob 62/05x): Im Verfahren nach § 11 Abs 4 KlGG muss „in berichtigender Auslegung die zu
  prüfende ‚Angemessenheit‘ stets als ‚Zulässigkeit‘ verstanden werden“. Das Modell prüft deshalb nur, ob der verlangte
  Betrag den gesetzlichen Höchstanteil übersteigt (`betragZulaessig`), nicht, ob er „angemessen“ ist; ebenso nicht die
  Angemessenheit der Vertragsgestaltung zwischen Eigentümer und Generalpächter („In einem Verfahren zwischen Unterpächter und
  Generalpächter kann nicht die Angemessenheit der Vertragsgestaltung zwischen den Parteien des Generalpachtvertrages geprüft
  werden.“).
* **RS0102762** (OGH 3 Ob 2090/96s): § 27 MRG ist auf Ablösen nach § 11 Abs 5 KlGG „jedenfalls
  dann nicht anzuwenden, wenn es sich bei dem auf dem Areal errichteten Gebäude nicht um die einzige Wohnmöglichkeit des
  Unterpächters handelt“. Nicht modelliert.
* **RS0143712** (OGH 5 Ob 126/25b, ECLI:AT:OGH0002:2026:RS0143712): Die Änderung des Pachtzinses nach § 5 Abs 2 KlGG setzt „eine
  wesentliche Änderung der Sachlage gegenüber dem Zeitpunkt des Vertragsabschlusses“ voraus. Nicht modelliert (Wertung).

## Befunde

* **Der Gesamtbetrag aller Unterpachtzinse überschreitet nie die Kosten des Generalpächters**
  (`weitergabe_nie_ueber_gesamtkosten`): Hält jeder Unterpächter seinen Flächenanteil nach § 11 Abs 2 ein und decken die
  Unterpachtflächen die Gesamtfläche, übersteigen alle Beträge zusammen die weitergebbaren Kosten nicht. Annahme: die
  Gesamtfläche des Gesetzes ist die Summe der Unterpachtflächen (Wortlaut: „Gesamtfläche der in Unterpacht gegebenen
  Kleingärten“).
* **Die Höchstgrenze ist in ganzen Cent abgerundet** (`betragZulaessig_grenze`): Das Gesetz sagt nichts über Rundung; das Modell
  vergleicht mit Kreuzmultiplikation, was für ganze Cent dem Abrunden des Anteils entspricht (Lesart). Bei 1 000 € Kosten, 5 000 m² Gesamtfläche und 400 m² Garten sind 80,00 €
  zulässig, 80,01 € nicht.
* **Die Fristen der Rückforderung sind scharf zu rechnen** (`rueckforderung_grenzen`, `rueckforderung_schalttag`): Eine
  Ablöse vom 29. Februar 2028 ist bis 28. Februar 2029 rückforderbar (Klemmregel), nicht darüber hinaus.
* **Vorausschau: letzter Tag des Beginns** (`vorausschau_grenze`): Unter der Lesart, dass die vier Wochen im laufenden
  Kalenderjahr abzuschließen sind, muss die Auflage spätestens am 4. Dezember beginnen.

## Nicht modelliert

* Übergangsrecht: § 11a gilt nur für Abrechnungsperioden, die nach dem 31. Dezember 1999 beginnen (Art. IX Z 10 BGBl. I Nr. 147/1999); `abrechnungRechtzeitig` rechnet unabhängig davon.

* Die Hemmung der Verjährung bei anhängigem Verfahren (§ 11 Abs 6 Satz 2) und der Verzicht (Satz 3); `rueckforderungInFrist`
  rechnet die Frist ohne Hemmung und gibt damit bei Hemmung zu früh das Ende der Frist an.
* Was zum „verhältnismäßigen Teil“ der Kosten gehört (Abs 1 lit a bis d, „angemessenen Verwaltungskosten“) und die Höhe der
  Ablöse nach § 16 Abs 1; der Rückforderungsanspruch bei Überschreitung des Pachtzinses ist nur als Frist modelliert.
* Änderung des Unterpachtzinses (Abs 3), gerichtliches Verfahren (Abs 4), § 11a Abs 2 und Abs 4 (Verfahren, Ordnungsstrafe) außer
  den Zahlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 4, 11, 11a KlGG, OGH RS0119536 | `weitergabe_nie_ueber_gesamtkosten`, `rueckforderung_grenzen`

namespace AustrianLawLean.KlGG.Pachtzins

open AustrianLawLean.Grundlagen

/-! ## § 11 Abs 1 und 2: Anteil nach der Fläche -/

/-- § 11 Abs 1 und 2: Der verlangte Unterpachtzins (in Cent) übersteigt nicht den Flächenanteil an den Gesamtkosten
    (Pachtzins, Steuern und Abgaben, angemessene Verwaltungskosten, Kosten der gemeinsamen Anlagen, in Cent): Der Anteil ist
    `gesamtCent * flaeche / gesamtFlaeche`. Verglichen wird durch Kreuzmultiplikation; das ist für ganze Cent gleichwertig dazu, den Anteil auf ganze Cent abzurunden
    (die Rundung ordnet das Gesetz nicht an). Ohne Gesamtfläche (0 m²) gibt es keinen Anteil: dann `false`. -/
def betragZulaessig (verlangtCent gesamtCent flaecheM2 gesamtFlaecheM2 : Nat) : Bool :=
  0 < gesamtFlaecheM2 && verlangtCent * gesamtFlaecheM2 ≤ gesamtCent * flaecheM2

/-- **§ 11 Abs 2, beide Seiten der Grenze:** 1 000 € (100 000 Cent) Kosten, 5 000 m² Gesamtfläche, 400 m² Garten:
    80,00 € zulässig, 80,01 € nicht. -/
theorem betragZulaessig_grenze :
    betragZulaessig 8000 100000 400 5000 = true ∧ betragZulaessig 8001 100000 400 5000 = false := by
  decide

/-- Hilfssatz: Hält jeder Eintrag (verlangt, Fläche) seinen Anteil ein, gilt für die Summen
    `(Σ verlangt) * F ≤ K * (Σ Fläche)`. -/
theorem summe_kreuz (ls : List (Nat × Nat)) (K F : Nat)
    (h : ∀ p ∈ ls, betragZulaessig p.1 K p.2 F = true) :
    (ls.map Prod.fst).sum * F ≤ K * (ls.map Prod.snd).sum := by
  induction ls with
  | nil => simp
  | cons p ps ih =>
    have hp : p.1 * F ≤ K * p.2 := by
      have := h p (List.mem_cons_self)
      simp only [betragZulaessig, Bool.and_eq_true, decide_eq_true_eq] at this
      exact this.2
    have hps := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mul, Nat.mul_add]
    exact Nat.add_le_add hp hps

/-- **§ 11 Abs 1 und 2:** Hält jeder Unterpächter seinen Flächenanteil ein (`betragZulaessig`) und ergeben die Flächen der
    Unterpachtgärten zusammen die Gesamtfläche `F > 0`, so übersteigen alle verlangten Beträge zusammen die Gesamtkosten `K`
    nicht. Die Aussage gilt für beliebig viele Gärten; die Annahme `Σ Flächen = F` ist die Lesart von „Gesamtfläche der in
    Unterpacht gegebenen Kleingärten“. -/
theorem weitergabe_nie_ueber_gesamtkosten (ls : List (Nat × Nat)) (K F : Nat) (hF : (ls.map Prod.snd).sum = F)
    (hF0 : 0 < F) (h : ∀ p ∈ ls, betragZulaessig p.1 K p.2 F = true) : (ls.map Prod.fst).sum ≤ K := by
  have h1 := summe_kreuz ls K F h
  rw [hF] at h1
  exact Nat.le_of_mul_le_mul_right h1 hF0

/-- Nicht-Leerheit: Drei Gärten mit 400, 600 und 4 000 m² (Gesamtfläche 5 000 m²) bei 100 000 Cent Kosten dürfen höchstens
    8 000, 12 000 und 80 000 Cent verlangen; zusammen genau die Gesamtkosten. -/
theorem weitergabe_beispiel :
    betragZulaessig 8000 100000 400 5000 = true ∧ betragZulaessig 12000 100000 600 5000 = true ∧
    betragZulaessig 80000 100000 4000 5000 = true ∧ 8000 + 12000 + 80000 = 100000 := by
  decide

/-! ## Rückforderung (§ 5 Abs 4, § 11 Abs 5 und 6) -/

/-- Der Stichtag liegt höchstens `jahre` Jahre nach der Leistung (Ablauf mit dem gleichen Kalendertag, Klemmregel,
    `Datum.plusJahre`). Das KlGG ordnet die Fristberechnung nicht an (Lesart: § 902 ABGB). -/
def rueckforderungInFrist (leistung stichtag : Datum) (jahre : Nat) : Bool :=
  Datum.le stichtag (Datum.plusJahre leistung jahre)

/-- § 11 Abs 5 Satz 2: Überhöhte Ablöse ist innerhalb eines Jahres ab der Leistung rückforderbar. -/
def abloeseRueckforderbar (leistung stichtag : Datum) : Bool := rueckforderungInFrist leistung stichtag 1

/-- § 5 Abs 4 Satz 1 und § 11 Abs 6 Satz 1: Der Anspruch auf Rückforderung überhöhten Pachtzinses besteht innerhalb von drei
    Jahren ab der Leistung (ohne Hemmung, siehe „Nicht modelliert“). -/
def pachtzinsRueckforderbar (leistung stichtag : Datum) : Bool := rueckforderungInFrist leistung stichtag 3

/-- **Beide Seiten der Grenzen:** Leistung am 10. Mai 2027: Ablöse bis 10. Mai 2028 rückforderbar, am 11. Mai nicht; Pachtzins
    bis 10. Mai 2030 rückforderbar, am 11. Mai nicht. -/
theorem rueckforderung_grenzen :
    abloeseRueckforderbar ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = true ∧ abloeseRueckforderbar ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = false ∧
    pachtzinsRueckforderbar ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ = true ∧ pachtzinsRueckforderbar ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = false := by
  decide

/-- **Klemmregel am Schalttag:** Eine Ablöse am 29. Februar 2028 ist bis 28. Februar 2029 rückforderbar, am 1. März 2029
    nicht mehr. -/
theorem rueckforderung_schalttag :
    abloeseRueckforderbar ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = true ∧ abloeseRueckforderbar ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = false := by
  decide

/-- Vergleich der beiden Fristen an Beispielen (nicht allgemein bewiesen): Am 10. Mai 2028 ist beides noch rückforderbar,
    am 10. Mai 2029 nur noch der überhöhte Pachtzins (drei Jahre), nicht mehr die Ablöse (ein Jahr). -/
theorem rueckforderung_fristen_vergleich :
    abloeseRueckforderbar ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = true ∧ pachtzinsRueckforderbar ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = true ∧
    abloeseRueckforderbar ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = false ∧ pachtzinsRueckforderbar ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = true := by
  decide

/-! ## § 11a: Abrechnung und Vorausschau -/

/-- § 11a Abs 1 Satz 1: Die Abrechnung für das Kalenderjahr `jahr` liegt spätestens am 30. Juni des folgenden Jahres vor. -/
def abrechnungRechtzeitig (jahr : Nat) (abgerechnetAm : Datum) : Bool :=
  Datum.le abgerechnetAm ⟨jahr + 1, 6, 30⟩

/-- § 11a Abs 1 Satz 1 und 4: Die Auflage dauert mindestens vier Wochen (28 Tage). -/
def auflageDauerGenuegt (tage : Nat) : Bool := 28 ≤ tage

/-- § 11a Abs 1 Satz 4: Bekanntmachung mindestens zwei Wochen vor Beginn der Einsichtsmöglichkeit.
    **Lesart:** Es müssen mindestens 14 Tage zwischen dem Tag der Bekanntmachung und dem Tag des Beginns liegen. -/
def bekanntmachungRechtzeitig (bekanntmachung beginn : Datum) : Bool :=
  bekanntmachung.toTag + 14 ≤ beginn.toTag

/-- § 11a Abs 3: Die Vorausschau für das folgende Jahr liegt vor Ablauf des laufenden Kalenderjahres vier Wochen lang auf.
    **Lesart:** Die vier Wochen (28 Tage ab dem Beginn einschließlich, also die Tage des Beginns bis zum 31. Dezember; anders als
    bei den Fristen mit Ereignis, bei denen der Tag des Ereignisses nicht mitzählt) sind im laufenden Kalenderjahr abzuschließen; der
    Wortlaut „spätestens vor Ablauf des laufenden Kalenderjahres mindestens vier Wochen lang“ lässt auch die Lesart zu, dass
    nur der Beginn vor Jahresende liegen muss. -/
def vorausschauRechtzeitig (jahr : Nat) (beginn : Datum) : Bool :=
  beginn.jahr == jahr && beginn.toTag + 27 ≤ (Datum.toTag ⟨jahr, 12, 31⟩)

/-- § 11a Abs 4 Satz 2: Die Frist für den gerichtlichen Auftrag übersteigt 14 Tage nicht. -/
def auftragsfristZulaessig (tage : Nat) : Bool := tage ≤ 14

/-- § 11a Abs 4 Satz 2: Die Ordnungsstrafe beträgt höchstens 1 900 Euro (190 000 Cent). -/
def ordnungsstrafeZulaessig (cent : Nat) : Bool := cent ≤ 190000

/-- **§ 11a, beide Seiten der Grenzen:** Abrechnung für 2026 am 30. Juni 2027 rechtzeitig, am 1. Juli nicht; Auflage 28 Tage
    genügt, 27 nicht; Bekanntmachung 14 Tage vor Beginn rechtzeitig, 13 nicht; Auftragsfrist 14 Tage zulässig, 15 nicht;
    Ordnungsstrafe 1 900 € zulässig, 1 900,01 € nicht. -/
theorem abrechnung_grenzen :
    abrechnungRechtzeitig 2026 ⟨2027, 6, 30⟩ = true ∧ abrechnungRechtzeitig 2026 ⟨2027, 7, 1⟩ = false ∧
    auflageDauerGenuegt 28 = true ∧ auflageDauerGenuegt 27 = false ∧
    bekanntmachungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧ bekanntmachungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 15⟩ = false ∧
    auftragsfristZulaessig 14 = true ∧ auftragsfristZulaessig 15 = false ∧
    ordnungsstrafeZulaessig 190000 = true ∧ ordnungsstrafeZulaessig 190001 = false := by
  decide

/-- **§ 11a Abs 3 (Lesart):** Beginn der Auflage am 4. Dezember 2026 schließt die vier Wochen am 31. Dezember ab, am
    5. Dezember nicht. -/
theorem vorausschau_grenze :
    vorausschauRechtzeitig 2026 ⟨2026, 12, 4⟩ = true ∧ vorausschauRechtzeitig 2026 ⟨2026, 12, 5⟩ = false := by
  decide

end AustrianLawLean.KlGG.Pachtzins
