import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Parteienförderung des Bundes: Rechenregel, Antragsfristen und Aussetzung der Valorisierung (§ 3 PartG, §§ 1, 2, 3, 5 PartFörG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteien-Förderungsgesetz 2012 (PartFörG), BGBl. I Nr. 57/2012: § 1 (`NOR40140622`), § 2 (`NOR40140623`),
§ 3 (`NOR40140624`), § 5 (`NOR40279755`); Parteiengesetz 2012 (PartG) § 3 (`NOR40245731`). Eine Abfrage mit `--datum 2030-01-01` liefert für alle Bestimmungen dieselben Dokumentnummern;
eine kundgemachte künftige Fassung gibt es nicht. Ältere Fassung von § 5 PartFörG (Abfrage mit `--datum 2026-01-01`, `NOR40269629`): die Aussetzung galt nur für das Jahr 2026; die jetzige Fassung (BGBl. I Nr. 62/2026,
Budgetbegleitgesetz 2027-2028) setzt sie für 2026, 2027 und 2028 fest.

Der Gesetzestext nennt die Ausgangsbeträge (4,6 Euro, 218 000 Euro, 2,5 Euro, 2 Euro); sie werden seit 2019 mit dem Verbraucherpreisindex valorisiert (§ 5 Abs 1). Die geltenden Euro-Beträge standen
in keiner Quelle, die das Modul belegen konnte (die Verlautbarung von Statistik Austria zum PartG führt die Beträge des PartFörG nicht), deshalb sind sie hier Parameter (`Saetze`); die Beispiele rechnen mit den Ausgangsbeträgen und sind so gekennzeichnet.

Zitate:
* **§ 1 Abs 2 PartFörG:** „Die Fördermittel des Bundes errechnen sich, indem die Zahl der Wahlberechtigen zum Nationalrat mit dem Betrag von 4,6 Euro (Anm. 1) multipliziert wird. Diese sind an die einzelnen politischen Parteien in folgender Weise zu vergeben: 1. Jede im Nationalrat vertretene politische Partei, die über mindestens fünf Abgeordnete (Klubstärke im Sinne des § 7 des Geschäftsordnungsgesetzes 1975, BGBl. Nr. 410/1975) verfügt, erhält jährlich einen Grundbetrag in der Höhe von 218 000 Euro (Anm. 1) ; 2. Die nach Abzug der Förderungen gemäß Z 1 verbleibenden Mittel werden auf die im Nationalrat vertretenen politischen Parteien im Verhältnis der für sie bei der letzten Nationalratswahl abgegebenen Stimmen verteilt.“
* **§ 1 Abs 3 PartFörG:** „Politische Parteien, die im Nationalrat nicht vertreten sind, die aber bei einer Wahl zum Nationalrat mehr als 1 vH der gültigen Stimmen erhalten haben, haben für das Wahljahr einen Anspruch auf Fördermittel für ihre Tätigkeit. Diese politischen Parteien erhalten je für sie bei der Nationalratswahl abgegebener Stimme einen Betrag von 2,5 Euro (Anm. 1) ; diese Fördermittel sind innerhalb von 6 Monaten nach der Nationalratswahl auszubezahlen.“
* **§ 1 Abs 4 PartFörG:** „Die Auszahlung der Fördermittel gemäß Abs. 2 erfolgt in zwei Raten, wobei die erste Rate bis zum Ende des ersten Quartals und die zweite bis zum Ende des dritten Quartals auszubezahlen sind.“
* **§ 2 Abs 2 PartFörG:** „Die Gesamtsumme der Fördermittel nach Abs. 1 wird berechnet, indem die Zahl der bei der jeweiligen Wahl zum Europäischen Parlament Wahlberechtigten mit einem Betrag von 2 Euro (Anm. 1) multipliziert wird.“
* **§ 2 Abs 3 PartFörG:** „Die nach Abs. 2 berechnete Gesamtsumme wird auf die politischen Parteien im Verhältnis der bei der Wahl zum Europäischen Parlament für sie abgegebenen Stimmen verteilt.“
* **§ 2 Abs 4 Satz 1 PartFörG:** „Fördermittel nach Abs. 3 dürfen einer politischen Partei nur bis zu jenem Ausmaß gewährt werden, das den für Wahlwerbung im Sinne des § 4 Abs. 2 Parteiengesetz 2012 – PartG, BGBl. I Nr. 56/2012, tatsächlich entstandenen Ausgaben entspricht.“
* **§ 3 PartFörG:** „Begehren auf Zuerkennung von Fördermitteln sind beim Bundeskanzleramt einzubringen. Begehren gemäß § 1 Abs. 2 Z 1 und 2 müssen bis spätestens 15. Dezember des Vorjahres und Begehren gemäß § 1 Abs. 3 oder § 2 müssen bis spätestens am letzten Tag des dritten auf die betreffende Nationalratswahl oder Wahl zum Europäischen Parlament folgenden Monats einlangen. (2) Ändern sich die Anspruchsvoraussetzungen gemäß § 1 Abs. 2 infolge der Ergebnisse einer Nationalratswahl, so sind die Ergebnisse dieser Wahl erstmals in dem auf die Nationalratswahl folgenden Halbjahr zu berücksichtigen.“
* **§ 5 PartFörG:** „(2) Abweichend von Abs. 1 werden für die Jahre 2026, 2027 und 2028 für die in § 1 Abs. 2 erster Satz, § 1 Abs. 2 Z 1, § 1 Abs. 3 und § 2 Abs. 2 angeführten Beträge keine Anpassungen an die Veränderungen des Verbraucherpreisindex vorgenommen. Derart unberücksichtigt gebliebene Veränderungen des Verbraucherpreisindex bleiben auch bei zukünftigen Valorisierungen gemäß Abs. 1 außer Betracht.“
* **§ 3 Satz 2 PartG (Verfassungsbestimmung):** „Dazu sind den politischen Parteien, die im Nationalrat oder in den Landtagen vertreten sind, insgesamt je Wahlberechtigem zum jeweiligen allgemeinen Vertretungskörper mindestens 3,10 Euro, höchstens jedoch 11 Euro zu gewähren.“ (Schreibweise „Wahlberechtigem“ wie im RIS-Text.)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PartG 2012 §3" --gericht Vfgh` und `--gericht Vwgh`; `ris.py judikatur "PartFörG §1" --gericht Vwgh`.
* **VwGH Ro 2021/03/0002** (ECLI:AT:VWGH:2022:RO2021030002.J02, zu § 3 PartG): „Nicht als Spende im Sinne des § 2 Z 5 PartG 2012 anzusehen ist jedenfalls die Parteienförderung im Sinne der Verfassungsbestimmung des § 3 PartG 2012“. Die Förderung nach § 3 PartG ist also keine Spende und fällt nicht unter die Grenzen von `PartG.Spenden`; für andere Förderungen aus öffentlichen Mitteln enthält das PartG nach demselben Rechtssatz „keine ausdrückliche Regelung“.
Zur Rechenregel des PartFörG wurde keine Rechtsprechung gefunden.

## Befunde

* **Die Aussetzung der Valorisierung gilt für drei Jahre (`satz_stopp`, `satz_stopp_unabhaengig_vom_index`):** Für 2026 bis 2028 bleibt der Satz des Vorjahres unverändert, gleich wie sich der Verbraucherpreisindex entwickelt. Die Fassung mit nur einem Stoppjahr (2026) hätte den Satz für 2027 mit dem Index erhöht (`stopp_fassungen_vergleich`).
  § 5 Abs 2 Satz 2 sagt außerdem, dass die ausgesetzten Veränderungen „auch bei zukünftigen Valorisierungen außer Betracht“ bleiben (kein Nachholen). Das Modell setzt das voraus: `satzImJahr` für 2029 und später nimmt als `promille` die Indexänderung des einen Jahres, nicht die
  aufgestaute; bewiesen ist das nicht. Auch ein Sinken des Index („vermindern“, § 5 Abs 1) kennt `promille : Nat` nicht.
* **Der Grundbetrag geht vor dem Verhältnis der Stimmen (`summe_auszahlungen_le`):** Die Fördermittel werden zuerst durch die Grundbeträge der Parteien mit Klubstärke vermindert, der Rest nach Stimmen verteilt. Mit abgerundeten Cent wird nie mehr ausgezahlt, als das Gesetz errechnet; der Rest durch Rundung bleibt beim Bund.
* **Eine kleine Partei kann in einem Wahljahr Förderung bekommen, ohne im Nationalrat zu sein (`kleinpartei_beispiele`):** Bei mehr als 1 vH der gültigen Stimmen (aber unter der Eintrittsschwelle von 4 % nach `NRWO.Mandatsverteilung.ueberSperrklausel`, ohne Grundmandat) erhält sie 2,5 Euro je Stimme, einmalig für das Wahljahr. Bei genau 1 vH gibt es nichts („mehr als“, `kleinpartei_schwelle`).
* **Die Förderung aus der Europawahl ist durch die Ausgaben gedeckelt (`europa_auszahlung_le`):** Es gibt höchstens, was die Partei nachweisbar für die Wahlwerbung ausgegeben hat.

## Lesarten

* **„Halbjahr“ in § 3 Abs 2:** Das Modell nimmt das Kalenderhalbjahr (1. Jänner bis 30. Juni, 1. Juli bis 31. Dezember). Das Gesetz definiert es nicht, Rechtsprechung dazu wurde nicht gefunden.
* **Rundung:** Das PartFörG regelt keine Rundung. Das Modell rundet Beträge je Partei auf ganze Cent ab (`Nat`-Division) und die Valorisierung ebenso.
* **Im Nationalrat vertreten:** Das Modell nimmt als Eingabe, ob die Partei vertreten ist (`Partei.abgeordnete`, die Zahl ihrer Abgeordneten), und die Klubstärke ab fünf Abgeordneten (§ 1 Abs 2 Z 1).

## Nicht modelliert

* Die Länderförderung (§ 3 PartG: die doppelten Rahmenbeträge der Länder, Förderung durch Gemeinden) und die Valorisierung des Rahmens nach § 14 Abs 1 PartG (Index 2010): nicht belegt gefunden. § 3 PartG ist nur als Rahmenprüfung (`rahmenEingehalten`) modelliert, die Beträge sind Eingabe.
* Dass die Förderung ein Begehren voraussetzt (§ 3 Abs 1: beim Bundeskanzleramt; `antragsfrist`, `antragsfristWahl` nennen nur die Fristen); `foerderung` und `kleinparteiFoerderung` rechnen den Anspruch, nicht die Auszahlung ohne Begehren.
* Die Rate-Höhen (§ 1 Abs 4: der Wortlaut nennt nur die Fälligkeit), Besonderheiten der Auszahlung 2012 (§ 7 Abs 2), die Kürzung bei fehlendem Bericht (siehe `PartG.Sanktionen.kuerzungFoerderung`), die Verwendungsnachweise (§ 4) und der Wirtschaftsprüfer (§ 2 Abs 4 Satz 2).
* Die Zahl der Wahlberechtigten und der Stimmen sind Eingaben; die Wahlergebnisse stehen in `NRWO`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Foerderung

open AustrianLawLean.Grundlagen

/-- Die Beträge des PartFörG in Cent: die Ausgangsbeträge im Wortlaut oder die nach § 5 valorisierten (Parameter, siehe Dateikopf). -/
structure Saetze where
  /-- § 1 Abs 2 Satz 1: Euro je Wahlberechtigtem zum Nationalrat (Wortlaut: 4,6 Euro). -/
  proWahlberechtigtem : Nat
  /-- § 1 Abs 2 Z 1: Grundbetrag je Partei mit Klubstärke (Wortlaut: 218 000 Euro). -/
  grundbetrag : Nat
  /-- § 1 Abs 3: Euro je Stimme für Parteien über 1 vH, die nicht im Nationalrat vertreten sind (Wortlaut: 2,5 Euro). -/
  jeStimmeKleinpartei : Nat
  /-- § 2 Abs 2: Euro je Wahlberechtigtem zum Europäischen Parlament (Wortlaut: 2 Euro). -/
  proWahlberechtigtemEuropa : Nat
  deriving DecidableEq, Repr

/-- Die Ausgangsbeträge im Gesetzestext (4,6 Euro, 218 000 Euro, 2,5 Euro, 2 Euro) in Cent, vor jeder Valorisierung. Die geltenden Beträge sind höher; dieser Satz dient den Beispielen. -/
def ausgangsbetraege : Saetze where
  proWahlberechtigtem := 460
  grundbetrag := 21800000
  jeStimmeKleinpartei := 250
  proWahlberechtigtemEuropa := 200

/-- Eine im Nationalrat vertretene Partei: ihre Stimmen bei der letzten Nationalratswahl und die Zahl ihrer Abgeordneten. -/
structure Partei where
  stimmen : Nat
  abgeordnete : Nat
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 1 PartFörG: Klubstärke: mindestens fünf Abgeordnete. -/
def klubstaerke (abgeordnete : Nat) : Bool := decide (5 ≤ abgeordnete)

/-- § 1 Abs 2 Satz 1 PartFörG: die Fördermittel des Bundes: Zahl der Wahlberechtigten zum Nationalrat mal Betrag je Wahlberechtigtem, in Cent. -/
def gesamtmittel (s : Saetze) (wahlberechtigte : Nat) : Nat := wahlberechtigte * s.proWahlberechtigtem

/-- Der Grundbetrag einer Partei nach § 1 Abs 2 Z 1: der Grundbetrag bei Klubstärke, sonst 0. -/
def grundanteil (s : Saetze) (p : Partei) : Nat := if klubstaerke p.abgeordnete then s.grundbetrag else 0

/-- Die Summe der Grundbeträge aller Parteien (§ 1 Abs 2 Z 1). -/
def grundSumme (s : Saetze) (ps : List Partei) : Nat := (ps.map (grundanteil s)).sum

/-- Die Summe der Stimmen aller Parteien. -/
def stimmenSumme (ps : List Partei) : Nat := (ps.map (·.stimmen)).sum

/-- § 1 Abs 2 Z 2 PartFörG: die nach Abzug der Grundbeträge verbleibenden Mittel (0, wenn die Grundbeträge die Mittel übersteigen; dann ist die Rechenregel nicht anwendbar, das Gesetz regelt diesen Fall nicht). -/
def restmittel (s : Saetze) (wahlberechtigte : Nat) (ps : List Partei) : Nat := gesamtmittel s wahlberechtigte - grundSumme s ps

/-- § 1 Abs 2 PartFörG: die jährliche Förderung der Partei `p` unter den im Nationalrat vertretenen Parteien `ps`: Grundbetrag plus Anteil am Rest im Verhältnis der Stimmen (auf ganze Cent abgerundet). -/
def foerderung (s : Saetze) (wahlberechtigte : Nat) (ps : List Partei) (p : Partei) : Nat :=
  grundanteil s p + restmittel s wahlberechtigte ps * p.stimmen / stimmenSumme ps

/-- § 1 Abs 3 PartFörG: Eine nicht im Nationalrat vertretene Partei hat Anspruch, wenn sie mehr als 1 vH der gültigen Stimmen erhalten hat (`100 * stimmen > gueltige`). -/
def kleinparteiAnspruch (gueltige stimmen : Nat) : Bool := decide (gueltige < 100 * stimmen)

/-- § 1 Abs 3 PartFörG: die Förderung für das Wahljahr: je Stimme der Betrag, wenn der Anspruch besteht, sonst 0 (`kein Anspruch` heißt hier 0 Cent, nicht „unzulässig“). -/
def kleinparteiFoerderung (s : Saetze) (gueltige stimmen : Nat) : Nat :=
  if kleinparteiAnspruch gueltige stimmen then stimmen * s.jeStimmeKleinpartei else 0

/-- § 2 Abs 2 PartFörG: die Gesamtsumme der Förderung für die Europawahl. -/
def europaGesamt (s : Saetze) (wahlberechtigte : Nat) : Nat := wahlberechtigte * s.proWahlberechtigtemEuropa

/-- § 2 Abs 3 und 4 PartFörG: der Anteil der Partei an der Gesamtsumme im Verhältnis der Stimmen, höchstens bis zu den tatsächlich entstandenen Ausgaben für die Wahlwerbung (Cent). -/
def europaAuszahlung (gesamt stimmen alleStimmen ausgaben : Nat) : Nat := min (gesamt * stimmen / alleStimmen) ausgaben

/-- § 3 Abs 1 PartFörG: Begehren nach § 1 Abs 2 müssen bis 15. Dezember des Vorjahres einlangen: die Frist für das Förderjahr `j`. -/
def antragsfrist (foerderjahr : Nat) : Datum := ⟨foerderjahr - 1, 12, 15⟩

/-- § 3 Abs 1 PartFörG: Begehren nach § 1 Abs 3 oder § 2 müssen bis spätestens am letzten Tag des dritten auf die Wahl folgenden Monats einlangen: der letzte Tag des Monats, der drei Monate nach dem Monat der Wahl liegt. -/
def antragsfristWahl (wahltag : Datum) : Datum :=
  let d := Datum.plusMonate ⟨wahltag.jahr, wahltag.monat, 1⟩ 3
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 3 Abs 2 PartFörG: Die Ergebnisse einer Nationalratswahl sind erstmals in dem auf die Wahl folgenden Halbjahr zu berücksichtigen: der Beginn des folgenden Kalenderhalbjahres (Lesart). -/
def ersteBeruecksichtigung (wahltag : Datum) : Datum :=
  if wahltag.monat ≤ 6 then ⟨wahltag.jahr, 7, 1⟩ else ⟨wahltag.jahr + 1, 1, 1⟩

/-- § 1 Abs 4 PartFörG: die erste Rate ist bis zum Ende des ersten Quartals, die zweite bis zum Ende des dritten Quartals auszuzahlen: die Fälligkeiten im Jahr `j`. -/
def ratenFaellig (j : Nat) : Datum × Datum := (⟨j, 3, 31⟩, ⟨j, 9, 30⟩)

/-- § 3 PartG (Verfassungsbestimmung): Die Förderung insgesamt je Wahlberechtigtem muss zwischen dem Mindest- und dem Höchstbetrag liegen (Wortlaut: 3,10 Euro und 11 Euro; nach § 14 Abs 1 PartG valorisiert, Beträge hier Eingabe). Prüft die Summe in Cent. -/
def rahmenEingehalten (mindest hoechst wahlberechtigte summe : Nat) : Bool :=
  decide (wahlberechtigte * mindest ≤ summe ∧ summe ≤ wahlberechtigte * hoechst)

/-- § 5 PartFörG (Fassung ab 30. 7. 2026, BGBl. I Nr. 62/2026): Der Satz im Jahr `jahr`, wenn der Satz des Vorjahres `vorjahr` ist und sich der Verbraucherpreisindex gegenüber dem Vorjahr um `promille` Promille ändert; für 2026, 2027 und 2028 bleibt der Satz unverändert (Abs 2),
    sonst steigt er um den Index (Abs 1, auf ganze Cent abgerundet; `promille` ist die Änderung eines Jahres, ein Sinken des Index ist nicht abgebildet; die nach Abs 2 Satz 2 nicht nachzuholenden Änderungen hat der Aufrufer wegzulassen). -/
def satzImJahr (vorjahr jahr promille : Nat) : Nat :=
  if 2026 ≤ jahr ∧ jahr ≤ 2028 then vorjahr else vorjahr * (1000 + promille) / 1000

/-- § 5 PartFörG in der früheren Fassung (`NOR40269629`, Aussetzung nur für das Jahr 2026): zum Vergleich der beiden Fassungen. -/
def satzImJahrAlt (vorjahr jahr promille : Nat) : Nat :=
  if jahr = 2026 then vorjahr else vorjahr * (1000 + promille) / 1000

/-! ## Sätze -/

private theorem sum_add (ps : List Partei) (f g : Partei → Nat) :
    (ps.map fun p => f p + g p).sum = (ps.map f).sum + (ps.map g).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih => simp [ih]; omega

private theorem sum_mul (ps : List Partei) (r : Nat) :
    (ps.map fun p => r * p.stimmen).sum = r * (ps.map (·.stimmen)).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih => simp [ih, Nat.mul_add]

/-- Die Förderungen aller im Nationalrat vertretenen Parteien zusammen übersteigen nie die Fördermittel des Bundes, wenn die Grundbeträge die Mittel nicht übersteigen: durch das Abrunden bleibt höchstens ein Rest beim Bund. -/
theorem summe_auszahlungen_le (s : Saetze) (wb : Nat) (ps : List Partei) (hG : grundSumme s ps ≤ gesamtmittel s wb) :
    (ps.map (foerderung s wb ps)).sum ≤ gesamtmittel s wb := by
  have h1 : (ps.map (foerderung s wb ps)).sum =
      grundSumme s ps + (ps.map fun p => restmittel s wb ps * p.stimmen / stimmenSumme ps).sum := by
    unfold foerderung grundSumme
    exact sum_add ps (grundanteil s) _
  have h2 : (ps.map fun p => restmittel s wb ps * p.stimmen / stimmenSumme ps).sum ≤ restmittel s wb ps := by
    by_cases hS : stimmenSumme ps = 0
    · have hz : ∀ l : List Partei, (l.map fun _ => 0).sum = 0 := by
        intro l; induction l with
        | nil => rfl
        | cons _ l ih => simp [ih]
      simp [hS, hz]
    · have hpos : 0 < stimmenSumme ps := Nat.pos_of_ne_zero hS
      have := NRWO.Mandatsverteilung.sum_div_le_div_sum (ps.map fun p => restmittel s wb ps * p.stimmen) (stimmenSumme ps) hpos
      rw [List.map_map] at this
      have h3 : (ps.map fun p => restmittel s wb ps * p.stimmen).sum / stimmenSumme ps = restmittel s wb ps := by
        rw [sum_mul]
        exact Nat.mul_div_cancel _ hpos
      rw [h3] at this
      exact this
  have h4 : restmittel s wb ps = gesamtmittel s wb - grundSumme s ps := rfl
  omega

/-- Mehr Stimmen bei gleicher Gesamtstimmenzahl bringen nie weniger Förderung (`foerderung` mit gleicher Klubstärke): Der Anteil am Rest wächst mit den Stimmen. -/
theorem foerderung_mono_stimmen (s : Saetze) (wb : Nat) (ps : List Partei) (a : Nat) {x y : Nat} (h : x ≤ y) :
    foerderung s wb ps { stimmen := x, abgeordnete := a } ≤ foerderung s wb ps { stimmen := y, abgeordnete := a } := by
  have h2 : grundanteil s { stimmen := x, abgeordnete := a } = grundanteil s { stimmen := y, abgeordnete := a } := rfl
  have := Nat.div_le_div_right (c := stimmenSumme ps) (Nat.mul_le_mul_left (restmittel s wb ps) h)
  unfold foerderung
  rw [h2]
  exact Nat.add_le_add_left this _

/-- Genau bei mehr als 1 vH der gültigen Stimmen besteht der Anspruch der Kleinpartei: bei 1 vH nicht, bei 1 vH und einer Stimme mehr schon. -/
theorem kleinpartei_schwelle (g : Nat) (h : g % 100 = 0) :
    kleinparteiAnspruch g (g / 100) = false ∧ kleinparteiAnspruch g (g / 100 + 1) = true := by
  simp only [kleinparteiAnspruch, decide_eq_false_iff_not, decide_eq_true_eq]
  omega

/-- Die Förderung aus der Europawahl übersteigt weder den Anteil an der Gesamtsumme noch die tatsächlichen Ausgaben. (ausgewiesen: entfaltet die Definition) -/
theorem europa_auszahlung_le (gesamt stimmen alle ausgaben : Nat) :
    europaAuszahlung gesamt stimmen alle ausgaben ≤ gesamt * stimmen / alle ∧ europaAuszahlung gesamt stimmen alle ausgaben ≤ ausgaben :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Die Aussetzung nach § 5 Abs 2 PartFörG: Für 2026, 2027 und 2028 bleibt der Satz des Vorjahres unverändert, gleich wie sich der Index ändert. (ausgewiesen: entfaltet die Definition) -/
theorem satz_stopp (v j p : Nat) (h1 : 2026 ≤ j) (h2 : j ≤ 2028) : satzImJahr v j p = v := by
  simp [satzImJahr, h1, h2]

/-- Der Satz in den Stoppjahren hängt nicht vom Index ab: Zwei verschiedene Indexänderungen führen zum selben Satz. (ausgewiesen: entfaltet die Definition) -/
theorem satz_stopp_unabhaengig_vom_index (v j p q : Nat) (h1 : 2026 ≤ j) (h2 : j ≤ 2028) :
    satzImJahr v j p = satzImJahr v j q := by
  rw [satz_stopp v j p h1 h2, satz_stopp v j q h1 h2]

/-- Außerhalb der Stoppjahre steigt der Satz mit dem Index: Bei einer Indexänderung von 3 vH steigt ein Satz von 1 000 Cent im Jahr 2029 auf 1 030 Cent und bleibt 2027 bei 1 000 Cent; nach der früheren Fassung (Stopp nur 2026) wäre er 2027 auf 1 030 Cent gestiegen. -/
theorem stopp_fassungen_vergleich :
    satzImJahr 1000 2029 30 = 1030 ∧ satzImJahr 1000 2027 30 = 1000 ∧ satzImJahrAlt 1000 2027 30 = 1030 ∧
    satzImJahrAlt 1000 2026 30 = 1000 := by
  decide

/-! ## Beispiele (Ausgangsbeträge des Gesetzestextes, Wahlberechtigte und Stimmen fiktiv) -/

/-- Fiktiv: 6 000 000 Wahlberechtigte, drei vertretene Parteien: A mit 1 000 000 Stimmen und 40 Abgeordneten, B mit 600 000 Stimmen und 30 Abgeordneten, C mit 100 000 Stimmen und 4 Abgeordneten (keine Klubstärke).
    Mittel: 6 000 000 mal 4,60 Euro = 27 600 000 Euro; Grundbeträge: 2 mal 218 000 Euro; Rest 27 164 000 Euro; Anteil A: 27 164 000 mal 10/17 Euro; usw. Die Summe bleibt unter den Mitteln. -/
theorem foerderung_beispiele :
    gesamtmittel ausgangsbetraege 6000000 = 2760000000 ∧
    grundSumme ausgangsbetraege [⟨1000000, 40⟩, ⟨600000, 30⟩, ⟨100000, 4⟩] = 43600000 ∧
    foerderung ausgangsbetraege 6000000 [⟨1000000, 40⟩, ⟨600000, 30⟩, ⟨100000, 4⟩] ⟨1000000, 40⟩ = 21800000 + 2716400000 * 1000000 / 1700000 ∧
    foerderung ausgangsbetraege 6000000 [⟨1000000, 40⟩, ⟨600000, 30⟩, ⟨100000, 4⟩] ⟨100000, 4⟩ = 2716400000 * 100000 / 1700000 := by
  decide

/-- Fiktiv: Eine Partei mit 3 vH der gültigen Stimmen (150 000 von 5 000 000) ohne Grundmandat liegt unter der Eintrittsschwelle (4 %) und hat Anspruch: 150 000 mal 2,50 Euro = 375 000 Euro; eine mit 1 vH
    (50 000 Stimmen) hat keinen Anspruch (nicht „mehr als“ 1 vH). -/
theorem kleinpartei_beispiele :
    NRWO.Mandatsverteilung.ueberSperrklausel 150000 5000000 0 = false ∧
    kleinparteiAnspruch 5000000 150000 = true ∧ kleinparteiFoerderung ausgangsbetraege 5000000 150000 = 37500000 ∧
    kleinparteiAnspruch 5000000 50000 = false ∧ kleinparteiFoerderung ausgangsbetraege 5000000 50000 = 0 := by
  decide

/-- Europawahl (fiktiv): 6 400 000 Wahlberechtigte mal 2 Euro = 12 800 000 Euro; eine Partei mit 25 vH der Stimmen hat Anteil 3 200 000 Euro; hat sie 4 000 000 Euro ausgegeben, erhält sie den Anteil (3 200 000 Euro), hat sie nur 2 500 000 Euro ausgegeben, erhält sie 2 500 000 Euro. -/
theorem europa_beispiel :
    europaGesamt ausgangsbetraege 6400000 = 1280000000 ∧
    europaAuszahlung 1280000000 25 100 400000000 = 320000000 ∧ europaAuszahlung 1280000000 25 100 250000000 = 250000000 := by
  decide

/-- Fristen: Das Begehren für das Förderjahr 2027 muss bis 15. Dezember 2026 einlangen; bei einer Wahl am 29. September 2030 bis 31. Dezember 2030; bei einer Wahl am 30. Oktober 2030 bis 31. Jänner 2031. Die Ergebnisse einer Wahl am 29. September 2030
    gelten erstmals ab 1. Jänner 2031, die einer Wahl am 12. März 2030 ab 1. Juli 2030. Die Raten 2027 sind am 31. März und 30. September fällig. -/
theorem fristen_beispiele :
    antragsfrist 2027 = ⟨2026, 12, 15⟩ ∧ antragsfristWahl ⟨2030, 9, 29⟩ = ⟨2030, 12, 31⟩ ∧ antragsfristWahl ⟨2030, 10, 30⟩ = ⟨2031, 1, 31⟩ ∧
    ersteBeruecksichtigung ⟨2030, 9, 29⟩ = ⟨2031, 1, 1⟩ ∧ ersteBeruecksichtigung ⟨2030, 3, 12⟩ = ⟨2030, 7, 1⟩ ∧
    ratenFaellig 2027 = (⟨2027, 3, 31⟩, ⟨2027, 9, 30⟩) := by
  decide

/-- Rahmen nach § 3 PartG (Wortlaut 3,10 und 11 Euro, Parameter): Bei 6 000 000 Wahlberechtigten liegen 27 600 000 Euro (4,60 Euro je Wahlberechtigtem) im Rahmen, 18 000 000 Euro (3 Euro) darunter. -/
theorem rahmen_beispiele :
    rahmenEingehalten 310 1100 6000000 2760000000 = true ∧ rahmenEingehalten 310 1100 6000000 1800000000 = false := by
  decide

end AustrianLawLean.PartG.Foerderung
