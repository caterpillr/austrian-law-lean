import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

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

**§ 11a KlGG** (NOR40021790): Abs 1 Satz 1 und 3: „Der Generalpächter hat die im Lauf des Kalenderjahres fällig gewordenen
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

Abfrage im RIS (Justiz, Norm ‚KlGG §11‘, 3 Treffer, ‚KlGG‘ 65 Treffer). Gelesen im Wortlaut:

* **RS0119536** (OGH 5 Ob 75/04x, 3 Ob 62/05x): Im Verfahren nach § 11 Abs 4 KlGG muss »in berichtigender Auslegung die zu
  prüfende ‚Angemessenheit‘ stets als ‚Zulässigkeit‘ verstanden werden«. Das Modell prüft deshalb nur, ob der verlangte
  Betrag den gesetzlichen Höchstanteil übersteigt (`betragZulaessig`), nicht, ob er „angemessen“ ist; ebenso nicht die
  Angemessenheit der Vertragsgestaltung zwischen Eigentümer und Generalpächter (»In einem Verfahren zwischen Unterpächter und
  Generalpächter kann nicht die Angemessenheit der Vertragsgestaltung zwischen den Parteien des Generalpachtvertrages geprüft
  werden.«).
* **RS0102762** (OGH 3 Ob 2090/96s): § 27 MRG ist auf Ablösen, »die der spätere Unterpächter eines Kleingartens dem früheren für die
  Aufgabe seiner Pachtrechte gewährt«, also nicht auf den Ersatz an den Generalpächter nach § 11 Abs 5 Satz 1, »jedenfalls
  dann nicht anzuwenden, wenn es sich bei dem auf dem Areal errichteten Gebäude nicht um die einzige Wohnmöglichkeit des
  Unterpächters handelt«. Nicht modelliert.
* **RS0143712** (OGH 5 Ob 126/25b, ECLI:AT:OGH0002:2026:RS0143712): Die Änderung des Pachtzinses nach § 5 Abs 2 KlGG setzt »eine
  wesentliche Änderung der Sachlage gegenüber dem Zeitpunkt des Vertragsabschlusses« voraus. Nicht modelliert (Wertung).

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
  Ablöse vom 29. Februar 2028 ist bis 28. Februar 2029 rückforderbar (Klemmregel), nicht darüber hinaus. Ein Ende an einem freien
  Tag rückt auf den nächsten Werktag (siehe ‚Fristen und freie Tage‘).
* **Ein Fristende an einem freien Tag rückt auch bei Verjährungs- und Verfallsfristen** (`rueckforderung_grenzen`, `rueckforderung_wochenende`, `abrechnung_wochenende`): Eine Ablöse vom 5. Juni 2027
  (Jahresende am Pfingstmontag, 5. Juni 2028) ist am 6. Juni 2028 noch rückforderbar, am 7. Juni nicht mehr; die Abrechnung für 2028 ist bis Montag, 2. Juli 2029 rechtzeitig (der
  30. Juni 2029 ist ein Samstag). Das folgt aus der Rechtsprechung des OGH zu Verjährungsfristen (1 Ob 55/13i, RS0017550, siehe `Grundlagen.Fristende`) und gilt nach der Regel
  `Regel.zivilrecht` (Art 5 EuFrÜb); offen bleibt nur ein Ende am Karfreitag. Nach § 903 Satz 3 ABGB allein (`Regel.abgb903`) rückt der Samstag nicht (Vergleichsrechnung).
* **Abrechnung: der 30. Juni rückt am Wochenende** (`abrechnung_grenzen`): Die Abrechnung für 2028 ist bis Montag, 2. Juli 2029
  rechtzeitig, weil der 30. Juni 2029 ein Samstag ist. Annahme: Der 30. Juni ist das Ende einer Frist im Sinn von Art 5 EuFrÜb (Lesart, für eine
  Frist, vor deren Ablauf eine Handlung vorzunehmen ist), und es gilt Art 5 (`Regel.zivilrecht`); nach § 903 Satz 3 ABGB allein (`Regel.abgb903`) rückt der Samstag nicht, dann ist der
  2. Juli zu spät (im selben Satz gezeigt).
* **Vorausschau: letzter Tag des Beginns** (`vorausschau_grenze`, `vorausschau_lesarten`, `vorausschau_frueher_beginn`): Sind die vier Wochen im
  laufenden Kalenderjahr abzuschließen, muss die Auflage spätestens am 4. Dezember beginnen; genügt der Beginn vor Jahresende, auch später.
  Dazwischen ist das Ergebnis offen. Ein früherer Beginn (auch im Vorjahr) ist nach beiden Lesarten `ja`: „spätestens“ nennt nur eine Obergrenze.
* **Bekanntmachung „mindestens zwei Wochen vor“** (`bekanntmachungRechtzeitigW`, `bekanntmachung_lesarten`, `bekanntmachung_freier_tag`): Bei genau 14 Tagen zwischen Bekanntmachung
  und Beginn ist das Ergebnis `offen` (strengere Zählung: ganze zwei Wochen vor dem Beginn); ab 15 Tagen `ja`, unter 14 `nein`. Ist der rechnerisch letzte Tag der Bekanntmachung ein freier Tag,
  gilt rückwärts weder Art 5 EuFrÜb noch der **nächste** Werktag; zwischen dem vorangehenden Werktag und dem rechnerischen Tag ist das Ergebnis `offen` (10 ObS 90/20p).
* **Ablöse und Pachtzins (Allsatz, Lesart `rueckforderungInFrist`)** (`abloese_ja_dann_pachtzins_ja`, `pachtzins_nein_dann_abloese_nein`, `pachtzins_ende_nicht_vor_abloese`): Für jede gültige Leistung ab 2000,
  jeden Stichtag, jede Regel und jeden Kalender gilt: Ist die Ablöse `ja` rückforderbar, ist es der Pachtzins bei gleichem Zeitpunkt der Leistung auch; ist der Pachtzins `nein`, ist es die Ablöse auch (Ablöse und Pachtzins sind verschiedene Leistungen; verglichen werden nur die Fristen für denselben Leistungstag). Die Umkehrungen gelten nicht
  (`rueckforderung_fristen_vergleich`). Aussage nur über die modellierten Fristen (ein und drei Jahre ab der Leistung), nicht über Hemmung oder Unterbrechung.

## Fristen und freie Tage

Die Rückforderung (§ 5 Abs 4, § 11 Abs 5 und 6) und die Abrechnung (§ 11a Abs 1) sind Fristen, vor deren Ablauf eine Handlung
vorzunehmen ist. Das Modul rechnet ihr Ende mit den Bausteinen aus `Grundlagen/Fristende.lean`: rechnerisch mit `Datum.plusJahre`
bzw. dem 30. Juni, dann rückt ein Ende an einem freien Tag nach der Regel, die der Aufrufer wählt (im Zivilrecht `Regel.zivilrecht`,
Art 5 EuFrÜb; offen nur am Karfreitag). Das gilt auch für die Verjährungs- und Verfallsfristen (1 Ob 55/13i, RS0017550). Die Bekanntmachung „mindestens zwei Wochen vor“ (§ 11a Abs 1 Satz 3) ist vom Beginn der
Einsicht zurückgerechnet; Art 5 EuFrÜb gilt dafür nicht (Art 1 Abs 1 letzter Satz), und der nächste Werktag ist keine Lesart: `bekanntmachungRechtzeitigW` rechnet das rechnerische Ende
und den vorangehenden Werktag (`Fristfunktion.rueckwaerts`) sowie die Zählweise mit zwei ganzen Wochen.

## Nicht modelliert

* Übergangsrecht: § 11a gilt nur für Abrechnungsperioden, die nach dem 31. Dezember 1999 beginnen (Art. IX Z 10 BGBl. I Nr. 147/1999); `abrechnungRechtzeitig` rechnet unabhängig davon.
* @nicht-modelliert 10011324/p5/abs1: Höchstbetrag des Pachtzinses: „angemessener Betrag“ nach den Umständen des Falles (Lage, Bodenbeschaffenheit): Wertung ohne Zahl (RS0119536 liest die „Angemessenheit“ als „Zulässigkeit“).
* @nicht-modelliert 10011324/p5/abs2: Änderung des Pachtzinses bei wesentlicher Änderung der Umstände: Wertung (RS0143712: „wesentliche Änderung der Sachlage“).
* @nicht-modelliert 10011324/p5/abs3: Entscheidung des Bezirksgerichts im Streit über Angemessenheit oder Änderung: Verfahrensregel.
* @nicht-modelliert 10011324/p5/abs4/satz2: Hemmung der Verjährung, solange ein Verfahren zur Festsetzung des Pachtzinses anhängig ist; `rueckforderungInFrist` rechnet die Frist ohne Hemmung und gibt damit bei Hemmung zu früh das Ende der Frist an.
* @nicht-modelliert 10011324/p5/abs4/satz3: Unverzichtbarkeit des Rückforderungsanspruchs im Voraus: Rechtsfolge für Vereinbarungen, die das Modell nicht führt.
* @nicht-modelliert 10011324/p11/abs3: Änderung des Unterpachtzinses bei wesentlicher Änderung der Umstände: Wertung.
* @nicht-modelliert 10011324/p11/abs4: Entscheidung des Bezirksgerichts im Streit über Angemessenheit oder Änderung des Unterpachtzinses: Verfahrensregel.
* @nicht-modelliert 10011324/p11/abs5/satz1: Recht des Generalpächters, den Ersatz der dem bisherigen Unterpächter geleisteten Entschädigung (§ 16 Abs 1) zu verlangen: Höhe der Ablöse nach § 16 Abs 1 ist nicht modelliert.
* @nicht-modelliert 10011324/p11/abs5/satz3: Unverzichtbarkeit des Rückforderungsanspruchs im Voraus.
* @nicht-modelliert 10011324/p11/abs6/satz2: Hemmung der Verjährung bei anhängigem Verfahren zur Festsetzung des Unterpachtzinses (wie § 5 Abs 4 Satz 2).
* @nicht-modelliert 10011324/p11/abs6/satz3: Unverzichtbarkeit des Rückforderungsanspruchs im Voraus.
* @nicht-modelliert 10011324/p11a/abs1/satz2: Abschriften auf Verlangen eines Unterpächters, auf seine Kosten: Anspruch ohne Zahl oder Frist, die das Modell prüft.
* @nicht-modelliert 10011324/p11a/abs2: Entscheidung des Bezirksgerichts über Richtigkeit der Abrechnung und Angemessenheit der Verwaltungskosten: Verfahrensregel.
* @nicht-modelliert 10011324/p11a/abs4/satz1: Antrag des Unterpächters und gerichtlicher Auftrag mit Androhung einer Ordnungsstrafe: Verfahrensregel (die Zahlen des Satzes 2 sind modelliert).
* @nicht-modelliert 10011324/p11a/abs4/satz3: Verhängung der Ordnungsstrafe bei ungerechtfertigter Nichtbefolgung, auch wiederholt: Verfahrensregel.

Weiter nicht modelliert, ohne eigene Stelle: Was zum „verhältnismäßigen Teil“ der Kosten gehört (angemessene Verwaltungskosten, Eingabe `gesamtCent`) und die Höhe der
Ablöse nach § 16 Abs 1; der Rückforderungsanspruch bei Überschreitung des Pachtzinses ist nur als Frist modelliert. Von § 11a Abs 4 Satz 2 sind nur die Zahlen
(14 Tage, 1 900 Euro) modelliert, nicht der Beschluss des Gerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 4, 11, 11a KlGG, OGH RS0119536 | `weitergabe_nie_ueber_gesamtkosten`, `rueckforderung_wochenende`, `abloese_ja_dann_pachtzins_ja`, `pachtzins_nein_dann_abloese_nein`, `abrechnung_wochenende`, `bekanntmachung_freier_tag`, `vorausschau_lesarten`, `vorausschau_frueher_beginn`

namespace AustrianLawLean.KlGG.Pachtzins

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 11 Abs 1 und 2: Anteil nach der Fläche -/

/-- § 11 Abs 1 und 2: Der verlangte Unterpachtzins (in Cent) übersteigt nicht den Flächenanteil an den Gesamtkosten
    (Pachtzins, Steuern und Abgaben, angemessene Verwaltungskosten, Kosten der gemeinsamen Anlagen, in Cent): Der Anteil ist
    `gesamtCent * flaeche / gesamtFlaeche`. Verglichen wird durch Kreuzmultiplikation; das ist für ganze Cent gleichwertig dazu, den Anteil auf ganze Cent abzurunden
    (die Rundung ordnet das Gesetz nicht an). Ohne Gesamtfläche (0 m²) gibt es keinen Anteil: dann `false`.
    Die vier Kostenarten des Abs 1 (lit a bis d) fasst der Parameter `gesamtCent` zusammen (Eingabe; „angemessene“ Verwaltungskosten sind eine Wertung des Aufrufers).
    @key 10011324/p11/abs1/satz1, 10011324/p11/abs1/lita, 10011324/p11/abs1/litb, 10011324/p11/abs1/litc, 10011324/p11/abs1/litd
    @key 10011324/p11/abs2 -/
def betragZulaessig (verlangtCent gesamtCent flaecheM2 gesamtFlaecheM2 : Nat) : Bool :=
  0 < gesamtFlaecheM2 && verlangtCent * gesamtFlaecheM2 ≤ gesamtCent * flaecheM2

/-- **§ 11 Abs 2, beide Seiten der Grenze:** 1 000 € (100 000 Cent) Kosten, 5 000 m² Gesamtfläche, 400 m² Garten:
    80,00 € zulässig, 80,01 € nicht. -/
theorem betragZulaessig_grenze :
    betragZulaessig 8000 100000 400 5000 = true ∧ betragZulaessig 8001 100000 400 5000 = false := by
  decide

/-- **Randfälle der Gesamtfläche:** Ohne Gesamtfläche (0 m²) ist nichts zulässig, auch nicht 0 Cent; bei 1 m² Gesamtfläche und 1 m² Garten darf der
    Garten die ganzen Kosten tragen (100 000 Cent), nicht einen Cent mehr; ein Garten ohne Fläche darf nichts verlangen, aber 0 Cent sind zulässig. -/
theorem betragZulaessig_randfaelle :
    betragZulaessig 0 100000 0 0 = false ∧ betragZulaessig 0 0 0 0 = false ∧
    betragZulaessig 100000 100000 1 1 = true ∧ betragZulaessig 100001 100000 1 1 = false ∧
    betragZulaessig 0 100000 0 1 = true ∧ betragZulaessig 1 100000 0 1 = false := by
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
    Unterpacht gegebenen Kleingärten“. „Nie“ gilt nur unter den Hypothesen `hF`, `hF0` und `h`. Der Satz folgt aus dem Hilfssatz `summe_kreuz`;
    ein Zahlenmutant von `betragZulaessig` bricht ihn nicht, die Grenzen der Zahlen binden `betragZulaessig_grenze` und `betragZulaessig_randfaelle`. -/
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

/-- Beispielkalender für die Sätze dieses Moduls: die Feiertage des § 7 Abs 2 ARG für jedes Jahr, die Notifikation des Karfreitags
    offen (`Grundlagen.Fristende.argKalender`). -/
def beispielKalender : Fristende.Fristkalender := Fristende.argKalender .offen

/-- Die Rückforderung am Stichtag liegt in der Frist von `jahre` Jahren ab der Leistung (`ja`): rechnerisches Ende mit dem gleichen
    Kalendertag (Klemmregel, `Datum.plusJahre`; das KlGG ordnet die Berechnung nicht an, Lesart: § 902 ABGB); ein Ende an einem freien
    Tag rückt nach der Regel `r` im Kalender `k` (`Grundlagen.Fristende`). `offen` nur, wenn das Ende auf einen Karfreitag fällt und
    dessen Notifikation offen ist. -/
def rueckforderungInFrist (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum) (jahre : Nat) : Wertung :=
  (r.ende k (Datum.plusJahre leistung jahre).toTag).rechtzeitig stichtag.toTag

/-- § 11 Abs 5 Satz 2: Überhöhte Ablöse ist innerhalb eines Jahres ab der Leistung rückforderbar.
    @key 10011324/p11/abs5/satz2 -/
def abloeseRueckforderbar (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum) : Wertung :=
  rueckforderungInFrist r k leistung stichtag 1

/-- § 5 Abs 4 Satz 1 und § 11 Abs 6 Satz 1: Der Anspruch auf Rückforderung überhöhten Pachtzinses besteht innerhalb von drei
    Jahren ab der Leistung (ohne Hemmung, siehe ‚Nicht modelliert‘). Mit Verschiebung nach der Regel `r` (im Zivilrecht `Regel.zivilrecht`).
    @key 10011324/p5/abs4/satz1, 10011324/p11/abs6/satz1 -/
def pachtzinsRueckforderbar (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum) : Wertung :=
  rueckforderungInFrist r k leistung stichtag 3

/-- **Beide Seiten der Grenzen** (mit Verschiebung nach Art 5 EuFrÜb, OGH 1 Ob 55/13i): Leistung am 10. Mai 2027: Ablöse bis Mittwoch, 10. Mai 2028 rückforderbar, am 11. Mai nicht;
    Pachtzins bis Freitag, 10. Mai 2030 rückforderbar, am 11. Mai nicht. Leistung am 5. Juni 2027: Das Jahr endet rechnerisch am
    Montag, 5. Juni 2028, dem Pfingstmontag, und rückt auf Dienstag, 6. Juni. Pachtzins aus einer Leistung am 1. Jänner 2027: Die drei Jahre enden
    rechnerisch am Dienstag, 1. Jänner 2030 (Neujahr) und rücken auf Mittwoch, 2. Jänner. -/
theorem rueckforderung_grenzen :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = .nein ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 6, 5⟩ ⟨2028, 6, 6⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 6, 5⟩ ⟨2028, 6, 7⟩ = .nein ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2030, 1, 2⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 1, 1⟩ ⟨2030, 1, 3⟩ = .nein := by
  decide

/-- **Ein Ende am Samstag oder Sonntag rückt** (§ 5 Abs 4, § 11 Abs 5): Ablöse am 10. Juni 2028 (Samstag): Das Jahr endet rechnerisch am Sonntag, 10. Juni 2029, und rückt auf Montag, 11. Juni;
    am 11. Juni `ja`, am 12. Juni `nein`; ebenso nach § 903 Satz 3 ABGB allein (`Regel.abgb903`, der Sonntag rückt). Pachtzins aus einer Leistung am 5. Juni 2027: Die drei Jahre enden am Mittwoch,
    5. Juni 2030: am 5. Juni `ja`, am 6. Juni `nein`. -/
theorem rueckforderung_wochenende :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 11⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 12⟩ = .nein ∧
    abloeseRueckforderbar .abgb903 beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 11⟩ = .ja ∧
    abloeseRueckforderbar .abgb903 beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 12⟩ = .nein ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 6, 5⟩ ⟨2030, 6, 5⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 6, 5⟩ ⟨2030, 6, 6⟩ = .nein := by
  decide

/-- **Klemmregel am Schalttag:** Eine Ablöse am 29. Februar 2028 ist bis Mittwoch, 28. Februar 2029 rückforderbar, am 1. März 2029
    nicht mehr. -/
theorem rueckforderung_schalttag :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = .nein := by
  decide

/-- Vergleich der beiden Fristen an Beispielen (die allgemeine Aussage steht in `abloese_ja_dann_pachtzins_ja` und `pachtzins_nein_dann_abloese_nein`; hier nur die Fälle, in denen sich die Fristen unterscheiden): Am 10. Mai 2028 ist beides noch rückforderbar,
    am 10. Mai 2029 nur noch der überhöhte Pachtzins (drei Jahre), nicht mehr die Ablöse (ein Jahr). -/
theorem rueckforderung_fristen_vergleich :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = .nein ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = .ja := by
  decide

/-- **Hilfssatz (ausgewiesen: Entfaltung von `Fristende.Ende.rechtzeitig`):** `ja` genau dann, wenn der Tag nicht nach dem frühesten möglichen Ende liegt. -/
theorem ende_rechtzeitig_ja_gdw (e : Fristende.Ende) (tag : Nat) :
    e.rechtzeitig tag = .ja ↔ tag ≤ e.frueh := by
  cases e with
  | am t => simp [Fristende.Ende.rechtzeitig, Fristende.Ende.frueh, Wertung.ofBool]; split <;> simp_all
  | offen f s =>
    simp only [Fristende.Ende.rechtzeitig, Fristende.Ende.frueh]
    by_cases h1 : tag ≤ f
    · simp [h1]
    · by_cases h2 : s < tag <;> simp [h1, h2]

/-- **Hilfssatz (ausgewiesen: Entfaltung von `Fristende.Ende.rechtzeitig`):** `nein` genau dann, wenn der Tag nach dem spätesten möglichen Ende liegt (für Enden mit `frueh ≤ spaet`). -/
theorem ende_rechtzeitig_nein_gdw (e : Fristende.Ende) (tag : Nat) (he : e.frueh ≤ e.spaet) :
    e.rechtzeitig tag = .nein ↔ e.spaet < tag := by
  cases e with
  | am t => simp [Fristende.Ende.rechtzeitig, Fristende.Ende.spaet, Wertung.ofBool]; split <;> simp_all
  | offen f s =>
    have he' : f ≤ s := he
    simp only [Fristende.Ende.rechtzeitig, Fristende.Ende.spaet]
    by_cases h1 : tag ≤ f
    · simp only [h1, ite_true]
      constructor
      · intro h; cases h
      · intro h; exact absurd (Nat.le_trans h1 he') (Nat.not_le.mpr h)
    · by_cases h2 : s < tag <;> simp [h1, h2]

/-- **Die dreijährige Frist endet nie vor der einjährigen** (Lesart wie `rueckforderungInFrist`; für **jede** gültige Leistung ab 2000, jede Regel
    und jeden Kalender): Sowohl das früheste als auch das späteste mögliche Fristende der Ablöse (§ 11 Abs 5 Satz 2) liegt nicht nach dem des
    überhöhten Pachtzinses (§ 5 Abs 4 Satz 1). Aus `Datum.plusMonate_mono_monate` und `Grundlagen.Fristende.ende_mono`. -/
theorem pachtzins_ende_nicht_vor_abloese (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr) :
    (r.ende k (Datum.plusJahre leistung 1).toTag).frueh ≤ (r.ende k (Datum.plusJahre leistung 3).toTag).frueh ∧
    (r.ende k (Datum.plusJahre leistung 1).toTag).spaet ≤ (r.ende k (Datum.plusJahre leistung 3).toTag).spaet :=
  Fristende.ende_mono r k _ _ (Datum.plusMonate_mono_monate leistung (12 * 1) (12 * 3) hg h2000 (by omega))

/-- **Wer die Ablöse zurückfordern kann, kann auch den Pachtzins zurückfordern** (für **jede** gültige Leistung ab 2000, jeden Stichtag, jede Regel,
    jeden Kalender; Lesart: `rueckforderungInFrist`): Ist die Ablöse `ja` rückforderbar, ist es der Pachtzins bei gleichem Zeitpunkt der Leistung auch.
    Die Umkehrung gilt nicht: `rueckforderung_fristen_vergleich` (Ablöse `nein`, Pachtzins `ja`). -/
theorem abloese_ja_dann_pachtzins_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : abloeseRueckforderbar r k leistung stichtag = .ja) :
    pachtzinsRueckforderbar r k leistung stichtag = .ja := by
  have hm := (pachtzins_ende_nicht_vor_abloese r k leistung hg h2000).1
  unfold abloeseRueckforderbar rueckforderungInFrist at h
  unfold pachtzinsRueckforderbar rueckforderungInFrist
  rw [ende_rechtzeitig_ja_gdw] at h ⊢
  exact Nat.le_trans h hm

/-- **Ist der Pachtzins nicht mehr rückforderbar, ist es die Ablöse erst recht nicht** (Gegenstück zu `abloese_ja_dann_pachtzins_ja`, gleiche Voraussetzungen). -/
theorem pachtzins_nein_dann_abloese_nein (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hg : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : pachtzinsRueckforderbar r k leistung stichtag = .nein) :
    abloeseRueckforderbar r k leistung stichtag = .nein := by
  have hm := (pachtzins_ende_nicht_vor_abloese r k leistung hg h2000).2
  unfold abloeseRueckforderbar rueckforderungInFrist
  unfold pachtzinsRueckforderbar rueckforderungInFrist at h
  rw [ende_rechtzeitig_nein_gdw _ _ (Fristende.ende_frueh_le_spaet r k _)] at h
  rw [ende_rechtzeitig_nein_gdw _ _ (Fristende.ende_frueh_le_spaet r k _)]
  exact Nat.lt_of_le_of_lt hm h

/-- **Anwendung der beiden Sätze** auf Daten: Ablöse `ja` am 10. Mai 2028 (Leistung 10. Mai 2027), also auch der Pachtzins; Pachtzins `nein` am
    11. Mai 2030, also auch die Ablöse. -/
example :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein := by
  decide

/-! ## § 11a: Abrechnung und Vorausschau -/

/-- § 11a Abs 1 Satz 1: Die Abrechnung für das Kalenderjahr `jahr` liegt rechtzeitig vor, wenn sie spätestens am 30. Juni des
    folgenden Jahres erstellt ist; fällt der 30. Juni auf einen freien Tag, rückt das Ende nach der Regel `r` (Lesart: der 30. Juni
    ist das Ende einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist; siehe ‚Fristen und freie Tage‘).
    @key 10011324/p11a/abs1/satz1 -/
def abrechnungRechtzeitig (r : Fristende.Regel) (k : Fristende.Fristkalender) (jahr : Nat) (abgerechnetAm : Datum) : Wertung :=
  (r.ende k (Datum.toTag ⟨jahr + 1, 6, 30⟩)).rechtzeitig abgerechnetAm.toTag

/-- **Der 30. Juni rückt am Wochenende** (§ 11a Abs 1 Satz 1): Abrechnung für 2028: bis Samstag, 30. Juni 2029 `ja`; am Sonntag, 1. Juli, und Montag, 2. Juli, ebenfalls (der Samstag und der Sonntag rücken das Ende
    nach Art 5 EuFrÜb); am 3. Juli `nein`. Unter § 903 Satz 3 ABGB allein (Samstag kein freier Tag) bleibt das Ende am Samstag: am 1. Juli `nein`. -/
theorem abrechnung_wochenende :
    abrechnungRechtzeitig .zivilrecht beispielKalender 2028 ⟨2029, 6, 30⟩ = .ja ∧
    abrechnungRechtzeitig .zivilrecht beispielKalender 2028 ⟨2029, 7, 1⟩ = .ja ∧
    abrechnungRechtzeitig .zivilrecht beispielKalender 2028 ⟨2029, 7, 2⟩ = .ja ∧
    abrechnungRechtzeitig .zivilrecht beispielKalender 2028 ⟨2029, 7, 3⟩ = .nein ∧
    abrechnungRechtzeitig .abgb903 beispielKalender 2028 ⟨2029, 7, 1⟩ = .nein ∧
    abrechnungRechtzeitig .abgb903 beispielKalender 2028 ⟨2029, 6, 30⟩ = .ja := by
  decide

/-- § 11a Abs 1 Satz 1: Die Auflage dauert mindestens vier Wochen (28 Tage).
    @key 10011324/p11a/abs1/satz1 -/
def auflageDauerGenuegt (tage : Nat) : Bool := 28 ≤ tage

/-- § 11a Abs 1 Satz 3: Bekanntmachung mindestens zwei Wochen vor Beginn der Einsichtsmöglichkeit (Bool-Sicht).
    **Lesart:** Der Tag des Beginns liegt mindestens 14 Tage nach dem Tag der Bekanntmachung (Bekanntmachung am 1. März, Beginn am
    15. März genügt). Die strengere Zählung, bei der die zwei Wochen vor dem Tag des Beginns ganz abgelaufen sein müssen und der Tag
    der Bekanntmachung nicht mitzählt (dann erst Beginn am 16. März), rechnet `bekanntmachungRechtzeitigW`. Ein rechnerisch letzter Tag an einem freien
    Tag rückt hier nicht (Lesart ‚keine Wirkung‘; die Lesart ‚vorangehender Werktag‘: `bekanntmachungRechtzeitigW`).
    @key 10011324/p11a/abs1/satz3 -/
def bekanntmachungRechtzeitig (bekanntmachung beginn : Datum) : Bool :=
  bekanntmachung.toTag + 14 ≤ beginn.toTag

/-- § 11a Abs 1 Satz 3, rückgerechnet vom Beginn (`Fristfunktion.rueckwaerts`; Art 5 EuFrÜb gilt rückwärts nicht, der nächste Werktag ist keine Lesart): Der spätere Rand des Endes ist der Tag 14 Tage vor dem Beginn,
    der frühere der **vorangehende Werktag** des Tages 15 Tage vor dem Beginn (strengere Zählung, ganze zwei Wochen, Bekanntmachungstag zählt nicht mit; Verschiebung auf den vorangehenden Werktag, 10 ObS 90/20p). -/
def bekanntmachungEnde (k : Fristende.Fristkalender) (beginn : Datum) : Fristende.Ende :=
  Fristende.Ende.aus (Fristende.vorangehenderWerktag k (beginn.toTag - 15)) (beginn.toTag - 14)

/-- § 11a Abs 1 Satz 3 mit allen Lesarten: `ja`, wenn die Bekanntmachung auch nach der strengeren Zählung und bei Vorverlegung auf den vorangehenden Werktag rechtzeitig ist, `nein`, wenn sie
    weniger als 14 Tage vor dem Beginn liegt, sonst **`offen`** (genau 14 Tage; oder der rechnerisch letzte Tag ist ein freier Tag und die Bekanntmachung liegt zwischen ihm und dem vorangehenden Werktag). -/
def bekanntmachungRechtzeitigW (k : Fristende.Fristkalender) (bekanntmachung beginn : Datum) : Wertung :=
  (bekanntmachungEnde k beginn).rechtzeitig bekanntmachung.toTag

/-- **Die Zählweisen unterscheiden sich** (§ 11a Abs 1 Satz 3): Bekanntmachung am 1. März 2027 (Montag). Beginn am 14. März: `nein`; am 15. März (genau 14 Tage):
    `offen`; am 16. März: `ja`. -/
theorem bekanntmachung_lesarten :
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ = .nein ∧
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .offen ∧
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .ja := by
  decide +kernel

/-- **Ein freier Tag bei der strengeren Zählung rückt nie auf den nächsten Werktag** (§ 11a Abs 1 Satz 3): Beginn am Montag, 15. März 2027. Der rechnerisch letzte Tag (14 Tage davor) ist Montag, 1. März;
    nach der strengeren Zählung Sonntag, 28. Februar, dessen vorangehender Werktag der Samstag, 27. Februar (der Samstag zählt rückwärts als Werktag, `Fristende.vorangehenderWerktag`). Bekanntmachung bis zum Samstag, 27. Februar `ja`;
    am Sonntag, 28. Februar und Montag, 1. März `offen`; am Dienstag, 2. März `nein` (der nächste Werktag nach einem freien Tag ist keine Lesart). -/
theorem bekanntmachung_freier_tag :
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 2, 26⟩ ⟨2027, 3, 15⟩ = .ja ∧
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 2, 27⟩ ⟨2027, 3, 15⟩ = .ja ∧
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 2, 28⟩ ⟨2027, 3, 15⟩ = .offen ∧
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .offen ∧
    bekanntmachungRechtzeitigW beispielKalender ⟨2027, 3, 2⟩ ⟨2027, 3, 15⟩ = .nein := by
  decide +kernel

/-- § 11a Abs 3: Der Beginn `beginn` einer Auflage von vier Wochen (die Dauer selbst prüft `auflageDauerGenuegt`) genügt, um die Vorausschau
    vor Ablauf des laufenden Kalenderjahres vier Wochen lang aufzulegen.
    **Lesart:** Die vier Wochen (28 Tage ab dem Beginn einschließlich, also die Tage des Beginns bis zum 31. Dezember; anders als
    bei den Fristen mit Ereignis, bei denen der Tag des Ereignisses nicht mitzählt) sind im laufenden Kalenderjahr abzuschließen; der
    Wortlaut „spätestens vor Ablauf des laufenden Kalenderjahres mindestens vier Wochen lang“ lässt auch die Lesart zu, dass
    nur der Beginn vor Jahresende liegen muss. „Spätestens“ nennt nur eine Obergrenze: Ein früherer Beginn (auch im Vorjahr) ist immer rechtzeitig.
    @key 10011324/p11a/abs3 -/
def vorausschauRechtzeitig (jahr : Nat) (beginn : Datum) : Bool :=
  beginn.toTag + 27 ≤ (Datum.toTag ⟨jahr, 12, 31⟩)

/-- § 11a Abs 4 Satz 2: Die Frist für den gerichtlichen Auftrag übersteigt 14 Tage nicht.
    @key 10011324/p11a/abs4/satz2 -/
def auftragsfristZulaessig (tage : Nat) : Bool := tage ≤ 14

/-- § 11a Abs 4 Satz 2: Die Ordnungsstrafe beträgt höchstens 1 900 Euro (190 000 Cent). -/
def ordnungsstrafeZulaessig (cent : Nat) : Bool := cent ≤ 190000

/-- **§ 11a, beide Seiten der Grenzen:** Abrechnung für 2026 am Mittwoch, 30. Juni 2027 rechtzeitig, am 1. Juli nicht; für 2028
    rückt das Ende vom Samstag, 30. Juni 2029 auf Montag, 2. Juli (am 3. Juli zu spät); Auflage 28 Tage genügt, 27 nicht;
    Bekanntmachung 14 Tage vor Beginn rechtzeitig, 13 nicht; Auftragsfrist 14 Tage zulässig, 15 nicht; Ordnungsstrafe 1 900 €
    zulässig, 1 900,01 € nicht. -/
theorem abrechnung_grenzen :
    abrechnungRechtzeitig .zivilrecht beispielKalender 2026 ⟨2027, 6, 30⟩ = .ja ∧
    abrechnungRechtzeitig .zivilrecht beispielKalender 2026 ⟨2027, 7, 1⟩ = .nein ∧
    abrechnungRechtzeitig .zivilrecht beispielKalender 2028 ⟨2029, 7, 2⟩ = .ja ∧
    abrechnungRechtzeitig .zivilrecht beispielKalender 2028 ⟨2029, 7, 3⟩ = .nein ∧
    abrechnungRechtzeitig .abgb903 beispielKalender 2028 ⟨2029, 7, 2⟩ = .nein ∧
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

/-- § 11a Abs 3, **andere Lesart:** Es genügt, dass die Auflage vor Ablauf des laufenden Kalenderjahres beginnt (die vier Wochen
    dürfen ins nächste Jahr reichen); ein früherer Beginn genügt immer. -/
def vorausschauBeginntImJahr (jahr : Nat) (beginn : Datum) : Bool := beginn.toTag ≤ Datum.toTag ⟨jahr, 12, 31⟩

/-- § 11a Abs 3 ohne Entscheidung zwischen den Lesarten: `ja`, wenn die vier Wochen im laufenden Jahr abgeschlossen sind (dann
    genügt es nach beiden Lesarten), `offen`, wenn die Auflage nicht mehr im laufenden Jahr endet, aber nicht später beginnt als der Tag, auf den
    ein Fristende am 31. Dezember nach der Regel `r` im Kalender `k` rückt (ob „vor Ablauf des laufenden Kalenderjahres“ ein Fristende im Sinn von Art 5 EuFrÜb ist,
    ist eine Lesart; ein Beginn bis zum 31. Dezember liegt immer in dieser Grenze, weil das Fristende nie vor dem
    31. Dezember liegt, `vorausschau_frueher_beginn`); sonst `nein`. -/
def vorausschauRechtzeitigW (r : Fristende.Regel) (k : Fristende.Fristkalender) (jahr : Nat) (beginn : Datum) : Wertung :=
  if vorausschauRechtzeitig jahr beginn then .ja
  else if beginn.toTag ≤ (r.ende k (Datum.toTag ⟨jahr, 12, 31⟩)).spaet then .offen
  else .nein

/-- **Die Lesarten unterscheiden sich** (§ 11a Abs 3): Beginn am 5. Dezember 2026 genügt nach der ersten Lesart nicht, nach der
    anderen schon; das Ergebnis ohne Entscheidung ist dort `offen`. Beginn am 4. Dezember: `ja`; Beginn am 2. Jänner 2027: `nein` (der
    31. Dezember 2026 ist ein Donnerstag). Für 2028 rückt ein Ende am Sonntag, 31. Dezember über Neujahr auf den 2. Jänner 2029: ein Beginn
    an diesem Tag ist `offen`, am 3. Jänner `nein`. -/
theorem vorausschau_lesarten :
    vorausschauRechtzeitig 2026 ⟨2026, 12, 5⟩ = false ∧ vorausschauBeginntImJahr 2026 ⟨2026, 12, 5⟩ = true ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2026, 12, 5⟩ = .offen ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2026, 12, 4⟩ = .ja ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2027, 1, 2⟩ = .nein ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2028 ⟨2029, 1, 2⟩ = .offen ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2028 ⟨2029, 1, 3⟩ = .nein := by
  decide

/-- **Früher Beginn ist `ja`** (§ 11a Abs 3, „spätestens“): Eine Auflage ab 1. Dezember 2025 genügt für das Kalenderjahr 2026 nach beiden Lesarten (die
    vier Wochen sind vor Ablauf des 31. Dezember 2026 längst gelegt); ebenso ab 1. Jänner 2026. Am 31. Dezember 2026 (letzter Tag) ist es nur nach der
    Lesart ‚Beginn genügt‘ rechtzeitig: `offen` (die Bool-Sicht dieser Lesart: ja); am 1. Jänner 2027: `nein` (auch in der Bool-Sicht). -/
theorem vorausschau_frueher_beginn :
    vorausschauRechtzeitig 2026 ⟨2025, 12, 1⟩ = true ∧ vorausschauBeginntImJahr 2026 ⟨2025, 12, 1⟩ = true ∧
    vorausschauBeginntImJahr 2026 ⟨2026, 12, 31⟩ = true ∧ vorausschauBeginntImJahr 2026 ⟨2027, 1, 1⟩ = false ∧
    vorausschauRechtzeitig 2026 ⟨2026, 12, 4⟩ = true ∧ vorausschauRechtzeitig 2026 ⟨2026, 12, 5⟩ = false ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2025, 12, 1⟩ = .ja ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2026, 1, 1⟩ = .ja ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2026, 12, 31⟩ = .offen ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2026 ⟨2027, 1, 1⟩ = .nein := by
  decide

/-- **Die Verschiebung des Jahresendes in der `…W`-Sicht** (§ 11a Abs 3): 2022 ist der 31. Dezember ein Samstag. Unter Art 5 EuFrÜb rückt das Ende
    über Sonntag und Neujahr auf Montag, 2. Jänner 2023: Beginn am 2. Jänner `offen`, am 3. Jänner `nein`. Unter § 903 Satz 3 ABGB allein bleibt es am
    Samstag: Beginn am 1. Jänner `nein`. Für 2028 (Sonntag, 31. Dezember) rückt das Ende nach beiden Regeln über Neujahr auf den 2. Jänner 2029. -/
theorem vorausschau_jahresende_regeln :
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2022 ⟨2023, 1, 2⟩ = .offen ∧
    vorausschauRechtzeitigW .zivilrecht beispielKalender 2022 ⟨2023, 1, 3⟩ = .nein ∧
    vorausschauRechtzeitigW .abgb903 beispielKalender 2022 ⟨2023, 1, 1⟩ = .nein ∧
    vorausschauRechtzeitigW .abgb903 beispielKalender 2028 ⟨2029, 1, 2⟩ = .offen ∧
    vorausschauRechtzeitigW .abgb903 beispielKalender 2028 ⟨2029, 1, 3⟩ = .nein := by
  decide

end AustrianLawLean.KlGG.Pachtzins
