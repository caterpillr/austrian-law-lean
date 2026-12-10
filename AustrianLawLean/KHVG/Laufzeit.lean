import AustrianLawLean.AVG.Fristen

/-!
# Laufzeit, Kündigung und Prämienanpassung der Kfz-Haftpflicht (§§ 14, 14a, 14b, 16 KHVG 1994)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. KHVG 1994, Gesetzesnummer 10012323:
§ 14 (`NOR12154638`), § 14a (`NOR40055764`), § 14b (`NOR40088462`), § 16 (`NOR40256447`).

Zitate:
* **§ 14 Abs 1 KHVG:** „Der Versicherungsvertrag endet, wenn er 1. mit einem Monatsersten, 0 Uhr,
  begonnen hat, ein Jahr nach diesem Zeitpunkt, 2. zu einem anderen Zeitpunkt begonnen hat, mit dem
  nächstfolgenden Monatsersten, 0 Uhr, nach Ablauf eines Jahres, es sei denn, es wurde eine kürzere
  Laufzeit als ein Jahr vereinbart.“
* **§ 14 Abs 2 KHVG:** „Der Versicherungsvertrag verlängert sich um jeweils ein Jahr, wenn er nicht
  spätestens einen Monat vor Ablauf schriftlich gekündigt worden ist. Beträgt die Laufzeit weniger
  als ein Jahr, so endet der Vertrag, ohne daß es einer Kündigung bedarf.“
* **§ 14a Abs 1 KHVG:** „Übt der Versicherer ein Recht zur einseitigen Erhöhung der vereinbarten Prämie
  aus, so kann der Versicherungsnehmer den Versicherungsvertrag binnen eines Monats kündigen. Die
  Frist zur Ausübung des Kündigungsrechts beginnt zu laufen, sobald der Versicherer dem
  Versicherungsnehmer die erhöhte Prämie und den Grund der Erhöhung mitgeteilt hat. Die Kündigung wird
  mit Ablauf eines Monats wirksam, frühestens jedoch mit dem Wirksamwerden der Prämienerhöhung.“
* **§ 14b Abs 2 und 3 KHVG:** „(2) Prämienerhöhungen aufgrund von vertraglichen
  Prämienanpassungsklauseln können rechtswirksam frühestens nach einem Jahr ab Versicherungsbeginn und
  in der Folge nicht in kürzeren als einjährigen Abständen vorgenommen werden. (3) Die Erklärung einer
  rückwirkenden Erhöhung der Prämie ist unwirksam; die Erklärung wirkt erst ab ihrem Zugang an den
  Versicherungsnehmer.“
* **§ 16 Abs 1 Satz 1 KHVG:** „Der Versicherer hat dem Versicherungsnehmer auf dessen Antrag jederzeit
  innerhalb von zwei Wochen eine Bescheinigung über die innerhalb der letzten fünf Jahre der
  Vertragslaufzeit gedeckten Ansprüche von Geschädigten oder die Schadenfreiheit in diesem Zeitraum
  auszustellen (Bescheinigung des Schadenverlaufs).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KHVG §14a" --gericht Justiz`: 0 Treffer. Zu § 14 und § 16 nicht
abgefragt (Hilfsbestimmungen dieses Moduls; die Kernbestimmung des Pakets ist § 26, siehe
`KHVG/Direktanspruch.lean`).

## Befunde

* **Das Vertragsjahr endet immer an einem Monatsersten (`ende_ist_monatserster`):** Wer am 15. März
  beginnt, ist bis zum 1. April des Folgejahres gebunden; wer am 1. März beginnt, bis zum 1. März.
* **Kündigung bis einen Monat vor Ablauf (`kuendigung_zu_spaet`):** Die Kündigung zum Ablauf muss
  schriftlich sein und mindestens einen Monat vorher erklärt werden, sonst verlängert sich der Vertrag um
  ein Jahr (`verlaengert_ohne_kuendigung`). Kurze Verträge enden von selbst (`kurzvertrag_endet`).
* **Kündigung bei Prämienerhöhung (`praemienerhoehung_kuendigung_frist`):** Der Versicherungsnehmer kann
  binnen eines Monats ab Mitteilung kündigen, die Kündigung wirkt nie vor der Erhöhung.
* **Keine rückwirkende Erhöhung (`erhoehung_wirkt_ab_zugang`):** Eine Prämienerhöhung wirkt erst ab
  Zugang, und eine Anpassungsklausel greift frühestens nach einem Jahr
  (`anpassung_frueher_als_ein_jahr_unwirksam`).
* **Kein Bonus-Malus im Gesetz:** Das KHVG regelt keinen Bonus-Malus. Es verpflichtet den Versicherer
  nur, auf Antrag binnen zwei Wochen den Schadenverlauf der letzten fünf Jahre zu bescheinigen (§ 16
  Abs 1); wie er Bonus oder Malus daraus berechnet, ist Vertragsbedingung und nicht modelliert.

**Annahmen:** (1) Zeitpunkte als Datum, Fristen kalendermonatsweise wie `AVG.Fristen.plusMonate`.
(2) „spätestens einen Monat vor Ablauf“ heißt: `plusMonate erklaerung 1 ≤ ende` (Lesart; das Ende
ist Monatserster 0 Uhr, die Erklärung wird am Erklärungstag gezählt, keine Werktagsverschiebung). Liest man
„einen Monat vor Ablauf“ strenger (Ablauf 1. April 0 Uhr, also Kündigung bis 28. Februar), wäre die
Kündigung am 1. März schon zu spät (`kuendigungRechtzeitigStreng`); dazu keine Rechtsprechung zu § 14
KHVG im RIS (`ris.py judikatur` mit „KHVG §14“, „KHVG 1994 §14“, „KHVG §14 Abs2“: je 0 Treffer; Volltextsuche
Justiz nach „spätestens einen Monat vor Ablauf“: 0 Treffer), offen. **Analogie (Issue 77, teilweise):** OGH
RS0028133 (4 Ob 18/75, 22. 4. 1975, `ECLI:AT:OGH0002:1975:RS0028133`, zu § 902 Abs 2 ABGB, Angestelltenkündigung):
„Gemäß § 902 ABGB ist der letzte Tag für die Erklärung der Kündigung bei einer Kündigungsfrist von sechs
Wochen jener Wochentag, der seiner Benennung dem Wochentag entspricht, auf den der Kündigungstermin fällt.“
Im Entscheidungstext (JJT_19750422_OGH0002_0040OB00018_7500000_000) steht dazu: „Der Tag der Kündigungserklärung
ist somit nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst.“ Termin 31. 3. 1974
(Sonntag), letzter Erklärungstag Sonntag 17. 2. 1974: Der Termin ist dort der letzte Tag, und die Frist
läuft am Tag der Erklärung an. Das ist eine Wochenfrist in einem anderen Gesetz (§ 902 Abs 2 nur
„sinngemäß“, Mindestfrist zu Gunsten des Angestellten zwingend), keine Entscheidung zu § 14 KHVG. Überträgt man
den Gedanken sinngemäß auf Monate und liest „Ablauf“ als Ende des 31. 3. (Vertragsende 1. 4. 0 Uhr), liegt
eher die strengere Lesart nahe (Kündigung bis 28. 2.), nicht die des Modells (bis 1. 3.); das ist eine
Übertragung (Analogie) und keine Aussage der Entscheidung. Zur Folge einer zu späten Kündigung: OGH RS0118103
(7 Ob 210/03p, `ECLI:AT:OGH0002:2003:RS0118103`, zu § 8 Abs 2 VersVG): „Die zeitwidrige Kündigung ist
grundsätzlich in eine ordnungsgemäße Kündigung umzudeuten, also rechtlich so zu behandeln ist, als ob sie
unter Einhaltung der vorgeschriebenen Frist zum nächstzulässigen Termin ausgesprochen worden wäre, wenn dies
dem mutmaßlichen, dem Erklärungsempfänger erkennbaren Willen des Kündigenden zum Zeitpunkt der Kündigung
entspricht“; die Übertragung auf § 14 Abs 2 KHVG ist Analogie, nicht modelliert (das Modell lässt den Vertrag
sich verlängern, `nachAblauf`).
Abgefragt (Issue 77, Stand 10. 12. 2026): Justiz, Norm „KHVG 1994 §14“, „KHVG §14 Abs2“, „VersVG §8 Abs2“
(11 Treffer, keiner zur Berechnung der Monatsfrist rückwärts), „ABGB §902 Abs2“ (nur RS0017517 Verjährung,
RS0028133), „MRG §30 Abs1“ (nichts zur Rückrechnung), Volltext „spätestens einen Monat vor Ablauf“.
(3) **Lesart zu § 14a Abs 1 Satz 3:** „Ablauf eines Monats“ wird als Ablauf der Monatsfrist ab
Mitteilung gelesen (nicht ab der Kündigungserklärung); dazu keine Rechtsprechung gefunden, offen.
(4) Dass der Versicherer ein Recht zur einseitigen Erhöhung hat, ist Parameter (nicht modelliert).

## Nicht modelliert

* Schriftform im Einzelnen (`schriftlich` ist ein Parameter), die Kündigungsrechte nach dem VersVG
  (siehe `VersVG/Beendigung.lean`), die Folgen der Beendigung gegenüber dem Geschädigten (siehe
  `KHVG/Direktanspruch.lean`, § 24 Abs 2), Anzeigepflicht nach § 61 Abs 4 KFG.
* Der Verbraucherpreisindex als Maßstab (§ 14b Abs 1), die Pflicht zur Begründung der Erhöhung und zum
  Hinweis auf das Kündigungsrecht (§ 14a Abs 2), Prämienänderung bei Vertragsänderung (§ 15), die
  Gleichbehandlung ausländischer Bescheinigungen (§ 16 Abs 2 bis 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KHVG.Laufzeit

open AVG.Fristen

/-- Der nächste Monatserste nach dem Datum (strikt später). -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- § 14 Abs 1: Ende der ersten Laufzeit. Beginn an einem Monatsersten: ein Jahr später (Z 1); sonst
    der nächstfolgende Monatserste nach Ablauf eines Jahres (Z 2). Die Ausnahme einer vereinbarten
    kürzeren Laufzeit steht in `nachAblauf`. -/
def ersteLaufzeitEnde (beginn : Datum) : Datum :=
  if beginn.tag = 1 then ⟨beginn.jahr + 1, beginn.monat, 1⟩
  else naechsterMonatserster ⟨beginn.jahr + 1, beginn.monat, beginn.tag⟩

/-- Befund (§ 14 Abs 1): Das Ende der ersten Laufzeit ist immer ein Monatserster. (Dass es mindestens
    ein Jahr nach dem Beginn liegt, zeigen die Beispiele unten.) -/
theorem ende_ist_monatserster (b : Datum) : (ersteLaufzeitEnde b).tag = 1 := by
  unfold ersteLaufzeitEnde naechsterMonatserster
  split <;> (try split) <;> rfl

/-- § 14 Abs 2 Satz 1: Die Kündigung zum Ablauf ist rechtzeitig, wenn sie schriftlich erfolgt und
    spätestens einen Monat vor Ablauf erklärt wird. -/
def kuendigungRechtzeitig (ende erklaerung : Datum) (schriftlich : Bool) : Bool :=
  schriftlich && decide ((plusMonate erklaerung 1).toTag ≤ ende.toTag)

/-- Strengere Lesart zu § 14 Abs 2 Satz 1 (Issue 77, siehe Annahme 2): Die Monatsfrist ab Erklärung muss
    spätestens am letzten Tag vor dem Ablauf (Monatserster 0 Uhr) enden, also `plusMonate erklaerung 1 < ende`.
    Keine Rechtsprechung zu § 14 KHVG; das Modell verwendet `kuendigungRechtzeitig`. -/
def kuendigungRechtzeitigStreng (ende erklaerung : Datum) (schriftlich : Bool) : Bool :=
  schriftlich && decide ((plusMonate erklaerung 1).toTag < ende.toTag)

/-- Die strengere Lesart verlangt mehr als das Modell: Ist die Kündigung nach ihr rechtzeitig, ist sie es
    auch nach `kuendigungRechtzeitig`. -/
theorem streng_impliziert_modell (ende erklaerung : Datum) (s : Bool)
    (h : kuendigungRechtzeitigStreng ende erklaerung s = true) :
    kuendigungRechtzeitig ende erklaerung s = true := by
  simp only [kuendigungRechtzeitigStreng, kuendigungRechtzeitig, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_of_lt h.2⟩

/-- Was geschieht nach Ablauf der Laufzeit? -/
inductive Folge where
  /-- Der Vertrag endet. -/
  | endet
  /-- Der Vertrag verlängert sich um ein Jahr. -/
  | verlaengert
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Hat der Vertrag eine kürzere Laufzeit als ein Jahr, endet er ohne Kündigung; sonst
    verlängert er sich um ein Jahr, wenn nicht rechtzeitig gekündigt wurde. -/
def nachAblauf (kuerzerAlsEinJahr gekuendigtRechtzeitig : Bool) : Folge :=
  if kuerzerAlsEinJahr then .endet else if gekuendigtRechtzeitig then .endet else .verlaengert

/-- Befund (§ 14 Abs 2 Satz 1): Ohne rechtzeitige schriftliche Kündigung verlängert sich ein
    einjähriger Vertrag um ein Jahr. -/
theorem verlaengert_ohne_kuendigung (ende erklaerung : Datum) (h : kuendigungRechtzeitig ende erklaerung true = false) :
    nachAblauf false (kuendigungRechtzeitig ende erklaerung true) = .verlaengert := by
  simp [nachAblauf, h]

/-- Befund (§ 14 Abs 2 Satz 1): Eine Kündigung, die weniger als einen Monat vor Ablauf erklärt wird, ist
    zu spät. -/
theorem kuendigung_zu_spaet (ende erklaerung : Datum) (h : ende.toTag < (plusMonate erklaerung 1).toTag)
    (s : Bool) : kuendigungRechtzeitig ende erklaerung s = false := by
  simp [kuendigungRechtzeitig, Nat.not_le.2 h]

/-- Befund (§ 14 Abs 2 Satz 2): Ein Vertrag mit kürzerer Laufzeit endet, ob gekündigt wurde oder nicht. -/
theorem kurzvertrag_endet (g : Bool) : nachAblauf true g = .endet := by simp [nachAblauf]

/-- § 14a Abs 1 Satz 1 und 2: Der Versicherungsnehmer kann binnen eines Monats ab Mitteilung der
    erhöhten Prämie und des Grundes kündigen. -/
def kuendigungBeiErhoehung (mitteilung erklaerung : Datum) : Bool :=
  decide (mitteilung.toTag ≤ erklaerung.toTag) &&
    decide (erklaerung.toTag ≤ (plusMonate mitteilung 1).toTag)

/-- § 14a Abs 1 Satz 3 (Lesart, siehe Annahmen): Die Kündigung wird mit Ablauf der Monatsfrist ab
    Mitteilung wirksam, frühestens mit dem Wirksamwerden der Prämienerhöhung. -/
def kuendigungWirksamAb (mitteilung : Datum) (erhoehungWirksam : Tag) : Tag :=
  max (plusMonate mitteilung 1).toTag erhoehungWirksam

/-- Befund (§ 14a Abs 1): Die Kündigung wirkt nie vor dem Wirksamwerden der Erhöhung, und sie ist nur
    binnen der Monatsfrist ab Mitteilung zulässig. -/
theorem praemienerhoehung_kuendigung_frist (m e : Datum) (w : Tag) :
    w ≤ kuendigungWirksamAb m w ∧
    (kuendigungBeiErhoehung m e = true → e.toTag ≤ (plusMonate m 1).toTag) := by
  refine ⟨Nat.le_max_right _ _, ?_⟩
  intro h
  simp [kuendigungBeiErhoehung] at h
  exact h.2

/-- § 14b Abs 2: Eine Prämienerhöhung auf Grund einer Anpassungsklausel ist frühestens nach einem Jahr
    ab Versicherungsbeginn und in der Folge nicht in kürzeren als einjährigen Abständen wirksam
    (`letzte` ist die letzte Erhöhung, falls es eine gab). -/
def anpassungZulaessig (beginn : Datum) (letzte : Option Datum) (erklaerung : Datum) : Bool :=
  decide ((plusJahre beginn 1).toTag ≤ erklaerung.toTag) &&
    (match letzte with
     | none => true
     | some l => decide ((plusJahre l 1).toTag ≤ erklaerung.toTag))

/-- § 14b Abs 3: Eine rückwirkende Erhöhung ist unwirksam; die Erklärung wirkt ab Zugang. Der Beginn der
    Wirkung ist der spätere von Zugang und dem in der Erklärung genannten Zeitpunkt. -/
def erhoehungWirktAb (zugang genannt : Tag) : Tag := max zugang genannt

/-- Befund (§ 14b Abs 3): Die Erhöhung wirkt nie vor dem Zugang. -/
theorem erhoehung_wirkt_ab_zugang (z g : Tag) : z ≤ erhoehungWirktAb z g := Nat.le_max_left _ _

/-- Befund (§ 14b Abs 2): Vor Ablauf eines Jahres ab Versicherungsbeginn ist keine Anpassung wirksam. -/
theorem anpassung_frueher_als_ein_jahr_unwirksam (b : Datum) (l : Option Datum) (e : Datum)
    (h : e.toTag < (plusJahre b 1).toTag) : anpassungZulaessig b l e = false := by
  simp [anpassungZulaessig, Nat.not_le.2 h]

/-- § 16 Abs 1 Satz 1: Der Versicherer stellt die Bescheinigung des Schadenverlaufs binnen zwei Wochen
    nach dem Antrag aus (Tage). -/
def bescheinigungRechtzeitig (antrag ausstellung : Tag) : Bool := decide (ausstellung ≤ antrag + 14)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beginn am 15. März 2026: Ende am 1. April 2027; Beginn am 1. März 2026: Ende am 1. März 2027;
    Beginn am 20. Dezember 2026: Ende am 1. Januar 2028. -/
example : ersteLaufzeitEnde ⟨2026, 3, 15⟩ = ⟨2027, 4, 1⟩ ∧ ersteLaufzeitEnde ⟨2026, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧
    ersteLaufzeitEnde ⟨2026, 12, 20⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Kündigung zum 1. April 2027: am 1. März rechtzeitig, am 2. März zu spät, mündlich nie. Danach:
    verlängert sich, endet, oder endet als Kurzvertrag. -/
example : kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 1⟩ false = false ∧
    nachAblauf false true = .endet ∧ nachAblauf false false = .verlaengert ∧
    nachAblauf true false = .endet := by decide

/-- Issue 77, Ablauf 1. April 2027: Kündigung am 28. Februar nach beiden Lesarten rechtzeitig, am 1. März nur
    nach dem Modell, am 2. März nach keiner. -/
example :
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitigStreng ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = true ∧
    kuendigungRechtzeitigStreng ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    kuendigungRechtzeitigStreng ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false := by decide

/-- Prämienerhöhung, mitgeteilt am 10. Januar 2027: Kündigung am 10. Februar noch zulässig, am 11.
    Februar nicht. Die Erhöhung wird am 1. März wirksam: die Kündigung wirkt ab 1. März, nicht schon am
    10. Februar. -/
example : kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = true ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = false ∧
    kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 3 1) = tagNr 2027 3 1 ∧
    kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 2 1) = tagNr 2027 2 10 := by decide

/-- Anpassung: Beginn 1. Juli 2026: am 1. Juli 2027 zulässig, am 30. Juni 2027 nicht; nach einer
    Erhöhung am 1. Juli 2027 erst wieder am 1. Juli 2028. Die Wirkung beginnt ab Zugang. -/
example : anpassungZulaessig ⟨2026, 7, 1⟩ none ⟨2027, 7, 1⟩ = true ∧
    anpassungZulaessig ⟨2026, 7, 1⟩ none ⟨2027, 6, 30⟩ = false ∧
    anpassungZulaessig ⟨2026, 7, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2028, 6, 30⟩ = false ∧
    anpassungZulaessig ⟨2026, 7, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2028, 7, 1⟩ = true ∧
    erhoehungWirktAb 100 50 = 100 ∧ erhoehungWirktAb 100 150 = 150 ∧
    bescheinigungRechtzeitig 100 114 = true ∧ bescheinigungRechtzeitig 100 115 = false := by decide

end AustrianLawLean.KHVG.Laufzeit
