import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heimopferrentengesetz: Antrag, Beginn und Ende, Ruhen, Anzeigepflicht, Ersatz (§§ 5, 8, 9, 19b)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Heimopferrentengesetz (HOG), BGBl. I Nr. 69/2017,
Gesetzesnummer 20009898. § 5 (`NOR40206248`, ab 15. 8. 2018), § 8 (`NOR40206249`, ab 1. 7. 2018), § 9 (`NOR40193698`, ab 1. 7. 2017),
§ 19b (`NOR40250787`, ab 1. 1. 2023), § 20 (`NOR40278015`, Inkrafttreten).

Zitate:
* **§ 5 Abs 1 HOG:** „Die Rentenleistung ist beim Entscheidungsträger zu beantragen. Wird sie innerhalb eines Jahres ab dem
  Inkrafttreten dieses Bundesgesetzes beantragt, gebührt sie bei Zutreffen der Voraussetzungen ab dem Inkrafttreten dieses
  Bundesgesetzes. Bei späterer Antragstellung ist die Rentenleistung mit dem auf die Antragstellung folgenden Monat zu
  erbringen. Diese Regelung gilt sinngemäß auch, wenn die in § 1 normierten Anfallszeitpunkte erst nach dem Inkrafttreten
  eintreten. […] Die Leistung erlischt mit dem Ende des Monates, in dem das Opfer verstirbt.“
* **§ 5 Abs 6 HOG:** „Der Anspruch auf Rentenleistung ruht für die Dauer der Verbüßung einer Freiheitsstrafe; dies gilt nicht,
  wenn die Freiheitsstrafe durch Anhaltung im elektronisch überwachten Hausarrest nach dem Fünften Abschnitt des
  Strafvollzugsgesetzes vollzogen wird. Er ruht ferner für die Dauer der Unterbringung des Anspruchsberechtigten auf Kosten des
  Bundes in einer Anstalt für geistig abnorme Rechtsbrecher gemäß § 21 des Strafgesetzbuches, für entwöhnungsbedürftige
  Rechtsbrecher gemäß § 22 StGB oder für gefährliche Rückfallstäter gemäß § 23 StGB.“
* **§ 8 HOG:** „Anspruchsberechtigte, Anspruchswerber und gesetzliche Vertreter, zu deren Wirkungsbereich die Antragstellung auf
  Gewährung oder die Empfangnahme der Rentenleistung nach diesem Bundesgesetz gehört, sind verpflichtet, jede für die
  Rentenleistung maßgebende Änderung, insbesondere eine Zuerkennung eines Ersatzes des Verdienstentganges und einer
  einkommensabhängigen Zusatzleistung nach dem VOG oder einen Ruhensgrund, binnen vier Wochen dem zuständigen
  Entscheidungsträger anzuzeigen.“
* **§ 9 HOG:** „Wurden Leistungen zu Unrecht empfangen, so sind sie dem Entscheidungsträger zu ersetzen, wenn der Antragsteller
  oder sein Vertreter den Bezug durch bewusst unwahre Angaben oder bewusste Verschweigung wesentlicher Tatsachen herbeigeführt
  hat oder wenn das Opfer oder sein Vertreter erkennen musste, dass die Leistung nicht gebührte.“
* **§ 19b Abs 1 Satz 1 HOG:** „Bei Anträgen nach der neuen Rechtslage des § 1 Abs. 1, 2, 3 und 4 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 49/2018 beginnt der einjährige Fristenlauf des § 5 Abs. 1 mit 1. Juli 2018.“
* **§ 20 Abs 2 HOG:** „Die übrigen Bestimmungen dieses Bundesgesetzes treten mit 1. Juli 2017 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "HOG §5" --gericht Justiz`, `"HOG §8"`, `"HOG §9"` und `"HOG §19b"`: je 0 Treffer. Auch die
Volltextsuche nach „Heimopferrentengesetz“ beim Justiz-Datenbestand ergibt nur RS0143764 (Rechtssatz zu § 1 Abs 4, siehe
`HOPFRG/Anspruch.lean`). Zu Beginn, Ruhen, Anzeigefrist und Ersatz ist keine Rechtsprechung gefunden.

## Befunde

* **Ein Antrag im selben Monat wirkt gleich (`beginn_gleicher_monat`):** Nach der Jahresfrist ist der Beginn der erste Tag des
  Folgemonats; wer am 2. oder am 31. des Monats beantragt, bekommt die Rente ab demselben Tag. Ein späterer Antrag verschiebt
  den Beginn nie nach vorn (`beginn_mono`).
* **Die Jahresfrist hat zwei scharfe Seiten (`beginn_frist_grenzen`):** Mit der Frist ab 1. Juli 2017 bekommt ein Antrag vom
  30. Juni 2018 die Rente ab 1. Juli 2017, einer vom 1. Juli 2018 erst ab 1. August 2018. (Lesart: Das Fristende ist der Tag vor
  dem Jahrestag; der Wortlaut nennt kein Datum, siehe unten.) Der Verzug kostet im ersten Fall dreizehn Monatsraten
  (Juli 2017 bis Juli 2018), die im zweiten Fall ausfallen.
* **Nach der Frist keine Rückwirkung (`beginn_spaeter_nach_antrag`):** Nach der Frist liegt der Beginn immer nach dem
  Antragstag.
* **Das Ruhen hat eine ausdrückliche Ausnahme (`ruht_hausarrest_nicht`):** Wer die Freiheitsstrafe im elektronisch überwachten
  Hausarrest verbüßt, bekommt die Rente weiter; die Untersuchungshaft ist im Wortlaut des Abs 6 nicht genannt
  (`ruhen_untersuchungshaft`: „kein Ruhensgrund genannt“, nicht „ruht nicht“).
* **Vier Wochen sind 28 Tage (`anzeige_grenze`):** Die Meldung am 28. Tag ist rechtzeitig, am 29. nicht (Lesart, siehe unten).
* **Ersatz bei bewusst falschen Angaben, auch wenn das Erkennenmüssen offen ist (`ersatz_bewusst`):** Hat jemand den Bezug durch
  bewusst unwahre Angaben herbeigeführt, ist der Ersatz `ja`, was immer die zweite Alternative ergibt; sonst entscheidet
  allein das „Erkennenmüssen“ (`ersatz_nur_erkennen`).

## Lesarten

* **Ende der Jahresfrist (§ 5 Abs 1 Satz 2, § 19b Abs 1):** „Innerhalb eines Jahres ab dem Inkrafttreten“ rechnet das Modell
  so, dass der Tag des Inkrafttretens der erste Tag der Frist ist; sie endet mit dem Vortag des Jahrestages (Inkrafttreten
  1. 7. 2017: Ende 30. 6. 2018; Fristlauf nach § 19b Abs 1: 1. 7. 2018 bis 30. 6. 2019). § 19b Abs 1 sagt „beginnt der einjährige Fristenlauf … mit
  1. Juli 2018“; ein Satz über den letzten Tag fehlt. Die Gegenlesart (Frist endet am Jahrestag) ist nicht modelliert.
* **Sinngemäß für spätere Anfallszeitpunkte (§ 5 Abs 1 Satz 4):** Das Modell setzt statt des Inkrafttretens den Anfallstag und
  rechnet das Fristende ab diesem Tag. Ob die Jahresfrist dann ab dem Anfall oder ab dem Inkrafttreten läuft, sagt der Wortlaut
  nicht; das Modell nimmt den Anfall.
* **Vier Wochen als 28 Tage nach Eintritt (§ 8):** Der Wortlaut nennt Beginn und Berechnung nicht; das Modell zählt 28 Tage ab
  dem Tag der Änderung (ohne Verschiebung bei Wochenende oder Feiertag).

## Nicht modelliert

* **Abs 4 und 5** (Ablehnung bei Weigerung, Hinweis auf die Folgen), **Abs 7** (Feststellungsbescheid über die übrigen
  Voraussetzungen vor Eigenpension oder Regelpensionsalter), **§ 7 Abs 3** (Wiederherstellung des gesetzlichen Zustands
  bei Irrtum oder Versehen), **§ 19b Abs 2 und 3** (Anträge nach Abs 3a binnen eines Jahres ab Kundmachung von BGBl. I Nr. 12/2023;
  Urteile des Arbeits- und Sozialgerichts): kein Modell.
* **Klage** (§ 6, § 7 Abs 2), **Auszahlung** (§ 10), **Zustellgebühren**: kein Modell.
* Ob eine Unterbringung „auf Kosten des Bundes“ erfolgt (Abs 6 zweiter Satz), ist Tatsache des Einzelfalls (`Anhaltung.massnahme`
  mit `aufKostenDesBundes`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HOPFRG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Beginn der Leistung (§ 5 Abs 1, § 19b Abs 1) -/

/-- Der erste Tag des Monats nach dem Monat von `d` („mit dem auf die Antragstellung folgenden Monat“, § 5 Abs 1 Satz 3). -/
def folgemonat (d : Datum) : Datum :=
  if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩ else ⟨d.jahr + 1, 1, 1⟩

/-- Das Ende der Jahresfrist (Lesart): Die Frist beginnt am Tag `fristbeginn` und endet mit dem Vortag des Jahrestages. -/
def jahresfristEnde (fristbeginn : Datum) : Datum :=
  Datum.vortag (Datum.plusJahre fristbeginn 1)

/-- Das Inkrafttreten des Gesetzes: 1. Juli 2017 (§ 20 Abs 2). -/
def inkrafttreten : Datum := ⟨2017, 7, 1⟩

/-- Der Beginn des Fristlaufs nach § 19b Abs 1 für die neue Rechtslage (BGBl. I Nr. 49/2018): 1. Juli 2018. -/
def fristbeginnNeueRechtslage : Datum := ⟨2018, 7, 1⟩

/-- § 5 Abs 1 Satz 2 und 3 HOG: der Beginn der Rente. Wird sie innerhalb der Jahresfrist (ab `fristbeginn`) beantragt, gebührt
    sie ab dem Anfallstag `anfall` (beim Inkrafttreten: 1. 7. 2017; Satz 4 sinngemäß für später eintretende Anfallszeitpunkte);
    bei späterem Antrag mit dem auf die Antragstellung folgenden Monat. -/
def beginn (anfall fristbeginn antrag : Datum) : Datum :=
  if Datum.le antrag (jahresfristEnde fristbeginn) then anfall else folgemonat antrag

/-- **Grenzen beidseitig der Jahresfrist (Inkrafttreten 1. 7. 2017):** Antrag am 30. Juni 2018 (letzter Tag) → Beginn
    1. Juli 2017; Antrag am 1. Juli 2018 (erster Tag danach) → Beginn 1. August 2018. -/
theorem beginn_frist_grenzen :
    beginn inkrafttreten inkrafttreten ⟨2018, 6, 30⟩ = ⟨2017, 7, 1⟩ ∧
    beginn inkrafttreten inkrafttreten ⟨2018, 7, 1⟩ = ⟨2018, 8, 1⟩ := by decide

/-- Grenzen beidseitig des Fristlaufs nach § 19b Abs 1 (Fristbeginn 1. 7. 2018, Anfall 1. 7. 2017): Antrag am 30. Juni 2019 →
    Beginn 1. Juli 2017; am 1. Juli 2019 → 1. August 2019. -/
theorem beginn_neue_rechtslage_grenzen :
    beginn inkrafttreten fristbeginnNeueRechtslage ⟨2019, 6, 30⟩ = ⟨2017, 7, 1⟩ ∧
    beginn inkrafttreten fristbeginnNeueRechtslage ⟨2019, 7, 1⟩ = ⟨2019, 8, 1⟩ := by decide

/-- Beispiel (Satz 4 sinngemäß): Eigenpension ab 1. März 2024 (Anfall), Antrag am 15. November 2024 (innerhalb eines Jahres ab
    Anfall) → Rente ab 1. März 2024; Antrag am 2. März 2025 (nach dem Fristende 28. Februar 2025) → ab 1. April 2025. -/
theorem beginn_anfall_beispiel :
    beginn ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ ⟨2024, 11, 15⟩ = ⟨2024, 3, 1⟩ ∧
    jahresfristEnde ⟨2024, 3, 1⟩ = ⟨2025, 2, 28⟩ ∧
    beginn ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ ⟨2025, 3, 2⟩ = ⟨2025, 4, 1⟩ := by decide

/-- Nach dem Fristende ist der Beginn der erste Tag des Folgemonats des Antrags. -/
theorem beginn_nach_frist (anfall fristbeginn antrag : Datum)
    (h : Datum.le antrag (jahresfristEnde fristbeginn) = false) :
    beginn anfall fristbeginn antrag = folgemonat antrag := by
  simp [beginn, h]

/-- Innerhalb der Frist ist der Beginn der Anfallstag. -/
theorem beginn_in_frist (anfall fristbeginn antrag : Datum)
    (h : Datum.le antrag (jahresfristEnde fristbeginn) = true) :
    beginn anfall fristbeginn antrag = anfall := by
  simp [beginn, h]

/-- **Satz (Antrag im selben Monat, nach der Frist):** Wer in demselben Monat (nach dem Fristende) beantragt, bekommt denselben
    Beginn: den ersten Tag des Folgemonats. -/
theorem beginn_gleicher_monat (anfall fristbeginn a b : Datum) (hj : a.jahr = b.jahr) (hm : a.monat = b.monat)
    (ha : Datum.le a (jahresfristEnde fristbeginn) = false) (hb : Datum.le b (jahresfristEnde fristbeginn) = false) :
    beginn anfall fristbeginn a = beginn anfall fristbeginn b := by
  rw [beginn_nach_frist _ _ _ ha, beginn_nach_frist _ _ _ hb]
  simp [folgemonat, hj, hm]

/-- Der Folgemonat liegt nach dem Tag. -/
theorem lt_folgemonat (d : Datum) : Datum.lt d (folgemonat d) = true := by
  unfold folgemonat
  split <;> simp [Datum.lt] <;> omega

/-- **Satz (nach der Frist liegt der Beginn nach dem Antrag):** Für einen Antragstag nach dem Fristende liegt der Beginn
    streng nach dem Antragstag; es gibt keine Rückwirkung über den Antragsmonat hinaus. -/
theorem beginn_spaeter_nach_antrag (anfall fristbeginn antrag : Datum)
    (h : Datum.le antrag (jahresfristEnde fristbeginn) = false) :
    Datum.lt antrag (beginn anfall fristbeginn antrag) = true := by
  rw [beginn_nach_frist _ _ _ h]
  exact lt_folgemonat antrag

/-- **Satz (Monotonie nach der Frist):** Wer später beantragt (beide Anträge nach dem Fristende), bekommt den Beginn nie
    früher. -/
theorem beginn_mono (anfall fristbeginn a b : Datum) (ha : a.monat ≤ 12) (hb : b.monat ≤ 12)
    (hab : Datum.le a b = true)
    (ha' : Datum.le a (jahresfristEnde fristbeginn) = false) (hb' : Datum.le b (jahresfristEnde fristbeginn) = false) :
    Datum.le (beginn anfall fristbeginn a) (beginn anfall fristbeginn b) = true := by
  rw [beginn_nach_frist _ _ _ ha', beginn_nach_frist _ _ _ hb']
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hab ⊢
  unfold folgemonat
  split <;> split <;> simp <;> omega

/-- Beispiel zu `beginn_mono` und `beginn_gleicher_monat`: Anträge am 2. und am 31. Juli 2018 (nach dem Fristende des
    30. Juni 2018) haben beide den Beginn 1. August 2018. -/
example :
    beginn inkrafttreten inkrafttreten ⟨2018, 7, 2⟩ = ⟨2018, 8, 1⟩ ∧
    beginn inkrafttreten inkrafttreten ⟨2018, 7, 31⟩ = ⟨2018, 8, 1⟩ := by decide

/-! ## Ende der Leistung (§ 5 Abs 1 letzter Satz) -/

/-- § 5 Abs 1 letzter Satz: Die Leistung gebührt für jeden Monat bis einschließlich des Sterbemonats; `j`/`m` ist der Monat
    (Jahr, Monat 1 bis 12), `tod` der Sterbetag. -/
def gebuehrtFuerMonat (tod : Datum) (j m : Nat) : Bool :=
  j * 12 + m ≤ tod.jahr * 12 + tod.monat

/-- **Grenze beidseitig:** Für den Sterbemonat gebührt die volle Rente, für den Folgemonat nicht (Sterbetag 31. Jänner 2026 und
    1. Jänner 2026 gleichermaßen; Jahreswechsel: Sterbetag 15. Dezember 2025). -/
theorem erloeschen_grenzen :
    gebuehrtFuerMonat ⟨2026, 1, 1⟩ 2026 1 = true ∧ gebuehrtFuerMonat ⟨2026, 1, 31⟩ 2026 1 = true ∧
    gebuehrtFuerMonat ⟨2026, 1, 31⟩ 2026 2 = false ∧
    gebuehrtFuerMonat ⟨2025, 12, 15⟩ 2025 12 = true ∧ gebuehrtFuerMonat ⟨2025, 12, 15⟩ 2026 1 = false := by decide

/-! ## Ruhen (§ 5 Abs 6) -/

/-- Die Maßnahmen des Abs 6 zweiter Satz: § 21 StGB (geistig abnorme Rechtsbrecher), § 22 StGB (entwöhnungsbedürftige
    Rechtsbrecher), § 23 StGB (gefährliche Rückfallstäter). -/
inductive Massnahme where
  | geistigAbnorm21
  | entwoehnung22
  | rueckfallstaeter23
  deriving DecidableEq, Repr

/-- Die Art der Anhaltung des Anspruchsberechtigten. -/
inductive Anhaltung where
  /-- Keine Anhaltung. -/
  | keine
  /-- Verbüßung einer Freiheitsstrafe in einer Anstalt. -/
  | freiheitsstrafe
  /-- Freiheitsstrafe im elektronisch überwachten Hausarrest (Fünfter Abschnitt StVG). -/
  | hausarrest
  /-- Unterbringung in einer Anstalt nach §§ 21 bis 23 StGB; `aufKostenDesBundes`: auf Kosten des Bundes. -/
  | massnahme (art : Massnahme) (aufKostenDesBundes : Bool)
  /-- Untersuchungshaft (im Wortlaut des Abs 6 nicht genannt). -/
  | untersuchungshaft
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung des Ruhens. -/
inductive Ruhen where
  /-- Der Anspruch ruht (Abs 6). -/
  | ruht
  /-- Der Anspruch ruht nicht, weil Abs 6 es ausdrücklich ausnimmt (elektronisch überwachter Hausarrest). -/
  | ruhtNichtAusdruecklich
  /-- Abs 6 nennt keinen Ruhensgrund (keine Anhaltung, Untersuchungshaft, Maßnahme nicht auf Kosten des Bundes); ob etwas anderes
      gilt, sagt das Modell nicht. -/
  | keinRuhensgrundGenannt
  deriving DecidableEq, Repr

/-- § 5 Abs 6 HOG. -/
def ruhen : Anhaltung → Ruhen
  | .freiheitsstrafe => .ruht
  | .hausarrest => .ruhtNichtAusdruecklich
  | .massnahme _ true => .ruht
  | .massnahme _ false => .keinRuhensgrundGenannt
  | .keine => .keinRuhensgrundGenannt
  | .untersuchungshaft => .keinRuhensgrundGenannt

/-- **Satz (Ausnahme, Abs 6 erster Satz):** Der elektronisch überwachte Hausarrest lässt den Anspruch nicht ruhen. -/
theorem ruht_hausarrest_nicht : ruhen .hausarrest ≠ .ruht := by decide

/-- **Satz (Maßnahmen, Abs 6 zweiter Satz):** Jede der drei Maßnahmen lässt den Anspruch ruhen, wenn sie auf Kosten des Bundes
    erfolgt; sonst nennt Abs 6 keinen Ruhensgrund
    (`keinRuhensgrundGenannt`, nicht „ruht nicht“). -/
theorem ruht_massnahme (a : Massnahme) :
    ruhen (.massnahme a true) = .ruht ∧ ruhen (.massnahme a false) = .keinRuhensgrundGenannt := by
  cases a <;> decide

/-- **Satz (Untersuchungshaft):** Abs 6 nennt die Untersuchungshaft nicht: `keinRuhensgrundGenannt`, nicht `ruhtNichtAusdruecklich`. -/
theorem ruhen_untersuchungshaft : ruhen .untersuchungshaft = .keinRuhensgrundGenannt ∧ ruhen .freiheitsstrafe = .ruht := by
  decide

/-! ## Anzeigepflicht (§ 8) -/

/-- Das Ende der Frist von vier Wochen (Lesart: 28 Tage nach dem Tag der Änderung). -/
def anzeigefristEnde (aenderung : Datum) : Datum := Datum.plusTage aenderung 28

/-- Die Anzeige ist rechtzeitig, wenn sie spätestens am Ende der Frist erfolgt. -/
def anzeigeRechtzeitig (aenderung anzeige : Datum) : Bool := Datum.le anzeige (anzeigefristEnde aenderung)

set_option maxRecDepth 100000 in
/-- **Grenze beidseitig (§ 8, Lesart):** Änderung am 1. Dezember 2026: Anzeige am 29. Dezember rechtzeitig, am 30. Dezember nicht;
    über den Jahreswechsel: Änderung am 10. Dezember 2026 → Frist bis 7. Jänner 2027. -/
theorem anzeige_grenze :
    anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ = true ∧ anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = false ∧
    anzeigefristEnde ⟨2026, 12, 10⟩ = ⟨2027, 1, 7⟩ ∧ anzeigeRechtzeitig ⟨2026, 12, 10⟩ ⟨2027, 1, 7⟩ = true ∧
    anzeigeRechtzeitig ⟨2026, 12, 10⟩ ⟨2027, 1, 8⟩ = false := by decide

/-! ## Ersatz zu Unrecht empfangener Leistungen (§ 9) -/

/-- § 9 Satz 1 HOG: Der Ersatz ist zu leisten, wenn der Bezug durch bewusst unwahre Angaben oder bewusste Verschweigung
    herbeigeführt wurde (Tatsache `bewusst`) oder wenn das Opfer oder sein Vertreter erkennen musste, dass die Leistung nicht
    gebührte (Wertung `erkennenMusste`). -/
def ersatzpflichtig (bewusst : Bool) (erkennenMusste : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool bewusst) erkennenMusste

/-- **Satz (bewusst falsche Angaben):** Mit bewusst unwahren Angaben ist der Ersatz `ja`, auch wenn das Erkennenmüssen offen
    oder verneint ist. -/
theorem ersatz_bewusst (e : Wertung) : ersatzpflichtig true e = .ja := by
  cases e <;> decide

/-- **Satz (ohne bewusste Angaben entscheidet das Erkennenmüssen):** Ohne bewusst unwahre Angaben ist der Ersatz so bestimmt wie das
    Erkennenmüssen. -/
theorem ersatz_nur_erkennen (e : Wertung) : ersatzpflichtig false e = e := by
  cases e <;> decide

end AustrianLawLean.HOPFRG.Verfahren
