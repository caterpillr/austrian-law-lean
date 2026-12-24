import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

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
* **Kündigung bis einen Monat vor Ablauf (`kuendigung_zu_spaet`, `kuendigung_zu_spaet_beide_lesarten`):**
  Die Kündigung zum Ablauf muss schriftlich sein und einen Monat vorher erklärt werden, sonst verlängert sich
  der Vertrag um ein Jahr (`verlaengert_ohne_kuendigung`). Nach der strengeren Lesart, der das Modell folgt
  (Annahme 2), muss die Monatsfrist ab der Erklärung spätestens am letzten Vertragstag enden: Bei Ablauf am
  1. April 2027 (0 Uhr) ist die Kündigung am 28. Februar (ein Sonntag) ohne Rücksicht auf freie Tage rechtzeitig, mit ihnen offen (`kuendigungZumAblaufW`), am
  1. März zu spät. Nach der milderen
  Gegenlesart (`kuendigungRechtzeitigMilde`) wäre auch der 1. März noch rechtzeitig. Zu spät ist die
  Kündigung nach beiden Lesarten, sobald die Monatsfrist erst nach dem Ablauf endet
  (`kuendigung_zu_spaet_beide_lesarten`, etwa am 2. März). Kurze Verträge enden von selbst
  (`kurzvertrag_endet`).
* **Kündigung bei Prämienerhöhung (`praemienerhoehung_kuendigung_frist`, `erhoehung_sonntag_am_montag`,
  `erhoehung_karfreitag_offen`):** Der Versicherungsnehmer kann binnen eines Monats ab Mitteilung kündigen; endet der Monat an
  einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (Lesart, Annahme 5). Die Kündigung wirkt nie vor der Erhöhung.
* **Keine rückwirkende Erhöhung (`erhoehung_wirkt_ab_zugang`):** Eine Prämienerhöhung wirkt erst ab
  Zugang, und eine Anpassungsklausel greift frühestens nach einem Jahr
  (`anpassung_frueher_als_ein_jahr_unwirksam`).
* **Kein Bonus-Malus im Gesetz:** Das KHVG regelt keinen Bonus-Malus. Es verpflichtet den Versicherer
  nur, auf Antrag binnen zwei Wochen den Schadenverlauf der letzten fünf Jahre zu bescheinigen (§ 16
  Abs 1); wie er Bonus oder Malus daraus berechnet, ist Vertragsbedingung und nicht modelliert.

## Geltungsbeginn

* **§ 16 Abs 1 Satz 1** (Bescheinigung binnen zwei Wochen): die Frist steht im Text seit dem 1. Juli 2007 (BGBl. I Nr. 37/2007,
  `NOR40088463`, § 37a Abs 8). Die Fassung davor (`NOR40026731`, ab 1. Juli 2002) sah eine Bescheinigung bei Beendigung des
  Vertrags ohne Frist vor. `bescheinigungRechtzeitig` ist für frühere Anträge `offen` (`bescheinigung_vor_2007_offen`).
* **§ 14a Abs 1** (Kündigung bei Prämienerhöhung): Der Wortlaut der Fassung bis 30. September 2004 (`NOR12156059`, ab 12. April
  1995) ist in diesen Sätzen gleich dem geltenden. Die Funktionen haben keine zeitliche Schranke und prüfen den Tag der
  Mitteilung nicht: Alle Daten sind ab dem Jahr 2000 vorausgesetzt.

**Annahmen:** (1) Zeitpunkte als Datum, Fristen kalendermonatsweise wie `AVG.Fristen.plusMonate`.
(2) **Lesart zu „spätestens einen Monat vor Ablauf“ (Issue 77, Entscheidung des Maintainers am 10. 12. 2026):**
Das Modell folgt der **strengeren Lesart** (`kuendigungRechtzeitig`): Das Ablaufende ist Monatserster 0 Uhr, der
letzte Vertragstag also der Tag davor; die Monatsfrist ab dem Erklärungstag (`plusMonate erklaerung 1`, Erklärungstag
zählt nicht mit, keine Werktagsverschiebung) muss vor diesem Ablauf enden, also `plusMonate erklaerung 1 < ende`.
Bei Ablauf am 1. April 2027 muss die Kündigung spätestens am 28. Februar 2027 erklärt werden. Die **mildere
Gegenlesart** (`kuendigungRechtzeitigMilde`, `plusMonate erklaerung 1 ≤ ende`: Die Monatsfrist darf genau mit dem
Monatsersten, 0 Uhr, enden, der Erklärungstag zählt mit) hielte die Kündigung am 1. März noch für rechtzeitig; sie
bleibt als Gegenlesart erhalten (`milde_unterschied`). **Beleg nur als Analogie, keine Rechtsprechung zu § 14 KHVG** (im RIS
`ris.py judikatur` mit „KHVG §14“, „KHVG 1994 §14“, „KHVG §14 Abs2“: je 0 Treffer; Volltextsuche Justiz nach „spätestens
einen Monat vor Ablauf“: 0 Treffer): OGH RS0028133 (4 Ob 18/75, 22. 4. 1975, `ECLI:AT:OGH0002:1975:RS0028133`, zu § 902
Abs 2 ABGB, Angestelltenkündigung): „Gemäß § 902 ABGB ist der letzte Tag für die Erklärung der Kündigung bei einer
Kündigungsfrist von sechs Wochen jener Wochentag, der seiner Benennung dem Wochentag entspricht, auf den der
Kündigungstermin fällt.“ Im Entscheidungstext (JJT_19750422_OGH0002_0040OB00018_7500000_000) steht dazu: „Der Tag der
Kündigungserklärung ist somit nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst.“ Termin
31. 3. 1974 (Sonntag), letzter Erklärungstag Sonntag 17. 2. 1974: Der Termin ist dort der letzte Tag der Frist, und die
Frist läuft erst ab dem Tag nach der Erklärung. Das ist eine Wochenfrist in einem anderen Gesetz (§ 902 Abs 2 nur
„sinngemäß“, Mindestfrist zu Gunsten des Angestellten zwingend), keine Entscheidung zu § 14 KHVG. Überträgt man den
Gedanken sinngemäß auf Monate und liest „Ablauf“ als Ende des 31. 3. (Vertragsende 1. 4. 0 Uhr), liegt die strengere
Lesart nahe (Kündigung bis 28. 2.); das ist eine Übertragung (**Analogie**) und keine Aussage der Entscheidung, und die
Frage bleibt für § 14 KHVG selbst offen. Zur Folge einer zu späten Kündigung: OGH RS0118103 (7 Ob 210/03p,
`ECLI:AT:OGH0002:2003:RS0118103`, zu § 8 Abs 2 VersVG): „Die zeitwidrige Kündigung ist grundsätzlich in eine
ordnungsgemäße Kündigung umzudeuten, also rechtlich so zu behandeln ist, als ob sie unter Einhaltung der
vorgeschriebenen Frist zum nächstzulässigen Termin ausgesprochen worden wäre, wenn dies dem mutmaßlichen, dem
Erklärungsempfänger erkennbaren Willen des Kündigenden zum Zeitpunkt der Kündigung entspricht“; die Übertragung auf
§ 14 Abs 2 KHVG ist Analogie, nicht modelliert (das Modell lässt den Vertrag sich verlängern, `nachAblauf`), und der
Rechtssatz sagt nichts zur Berechnung der Frist.
Abgefragt (Issue 77, Stand 10. 12. 2026): Justiz, Norm „KHVG 1994 §14“, „KHVG §14 Abs2“, „VersVG §8 Abs2“
(11 Treffer, keiner zur Berechnung der Monatsfrist rückwärts), „ABGB §902 Abs2“ (nur RS0017517 Verjährung,
RS0028133), „MRG §30 Abs1“ (nichts zur Rückrechnung), Volltext „spätestens einen Monat vor Ablauf“.
(3) **Lesart zu § 14a Abs 1 Satz 3:** „Ablauf eines Monats“ wird als Ablauf der Monatsfrist ab
Mitteilung gelesen (nicht ab der Kündigungserklärung); dazu keine Rechtsprechung gefunden, offen.
(4) Dass der Versicherer ein Recht zur einseitigen Erhöhung hat, ist Parameter (nicht modelliert). Ebenso ist vorausgesetzt,
dass nicht § 17 Abs 2 KHVG gilt, der ein eigenes Kündigungsrecht zum Ende der Versicherungsperiode gibt und § 14a ausschließt.
(5) **Freie Tage (Issue #932):** Für die vorwärts laufenden Fristen der §§ 14a Abs 1 (Kündigung) und 16 Abs 1 (Bescheinigung)
rechnet das Modell mit `Regel.zivilrecht` (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, Belege im Kopf von `Grundlagen.Fristende`) und dem
Kalender des § 7 Abs 2 ARG; am Karfreitag bleibt das Ergebnis offen. Anwendung der allgemeinen Regel, keine Entscheidung zum
KHVG. Bei der Wirkung nach § 14a Abs 1 Satz 3 hängt am Ende keine Handlung: ob sie mit der verlängerten Frist rückt, ist offen
(`kuendigungWirksamAb` gibt beide Tage). Die Kündigung zum Ablauf (§ 14 Abs 2) ist
vom Ablauf zurückgerechnet: `kuendigungRechtzeitig` bleibt ohne Verschiebung (Annahme 2), `kuendigungZumAblaufW` gibt `offen`,
wenn die Erklärung nach dem letzten Werktag der Frist an einem freien Tag zugeht (offene Lesart).

## Nicht modelliert

* Schriftform im Einzelnen (`schriftlich` ist ein Parameter), die Kündigungsrechte nach dem VersVG
  (siehe `VersVG/Beendigung.lean`), die Folgen der Beendigung gegenüber dem Geschädigten (siehe
  `KHVG/Direktanspruch.lean`, § 24 Abs 2), Anzeigepflicht nach § 61 Abs 4 KFG.
* Der Verbraucherpreisindex als Maßstab (§ 14b Abs 1), die Pflicht zur Begründung der Erhöhung und zum
  Hinweis auf das Kündigungsrecht (§ 14a Abs 2), Prämienänderung bei Vertragsänderung (§ 15), die
  Gleichbehandlung ausländischer Bescheinigungen (§ 16 Abs 2 bis 4). Die Kündigung nach § 17 Abs 2, bei der § 14a nicht
  anzuwenden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 14a, 14b, 16 KHVG (Kündigung zum Ablauf: strengere Lesart als Standard, bei Ablauf 1. April spätestens 28. Februar, mildere Lesart als Gegenlesart) | `ende_ist_monatserster`, `kuendigung_zu_spaet`, `kuendigung_zu_spaet_beide_lesarten`, `milde_unterschied`, `praemienerhoehung_kuendigung_frist`, `anpassung_frueher_als_ein_jahr_unwirksam`, `erhoehung_sonntag_am_montag`, `erhoehung_karfreitag_offen`, `kuendigung_letzter_tag_sonntag`

namespace AustrianLawLean.KHVG.Laufzeit

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender)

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

/-- § 14 Abs 2 Satz 1, **strengere Lesart** (Standard des Modells, Issue 77, siehe Annahme 2): Die Kündigung zum
    Ablauf ist rechtzeitig, wenn sie schriftlich erfolgt und die Monatsfrist ab der Erklärung vor dem Ablauf
    (Monatserster 0 Uhr) endet, also `plusMonate erklaerung 1 < ende`. Bei Ablauf am 1. April: bis 28. Februar.
    Beleg nur als Analogie (OGH RS0028133 zu § 902 Abs 2 ABGB); keine Rechtsprechung zu § 14 KHVG. -/
def kuendigungRechtzeitig (ende erklaerung : Datum) (schriftlich : Bool) : Bool :=
  schriftlich && decide ((plusMonate erklaerung 1).toTag < ende.toTag)

/-- **Mildere Gegenlesart** zu § 14 Abs 2 Satz 1 (Issue 77, siehe Annahme 2): Die Monatsfrist ab der Erklärung darf
    genau mit dem Ablauf (Monatserster 0 Uhr) enden, also `plusMonate erklaerung 1 ≤ ende`. Bei Ablauf am
    1. April: noch am 1. März. Das Modell verwendet sie nicht; sie zeigt, was die Wahl der Lesart ausmacht. -/
def kuendigungRechtzeitigMilde (ende erklaerung : Datum) (schriftlich : Bool) : Bool :=
  schriftlich && decide ((plusMonate erklaerung 1).toTag ≤ ende.toTag)

/-- Die Lesarten stehen im Verhältnis von streng zu mild: Was nach dem Modell (streng) rechtzeitig ist, ist es auch
    nach der Gegenlesart. -/
theorem modell_impliziert_milde (ende erklaerung : Datum) (s : Bool)
    (h : kuendigungRechtzeitig ende erklaerung s = true) :
    kuendigungRechtzeitigMilde ende erklaerung s = true := by
  simp only [kuendigungRechtzeitig, kuendigungRechtzeitigMilde, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_of_lt h.2⟩

/-- § 14 Abs 2 Satz 1 mit freien Tagen. „spätestens einen Monat vor Ablauf“ wird vom Ablauf zurückgerechnet; dafür gilt Art 5
    EuFrÜb nicht (Art 1 Abs 1 letzter Satz, OGH RS0116194), und ob § 903 Satz 3 ABGB spiegelbildlich den **vorangehenden** Werktag
    verlangt, ließ der OGH offen (10 ObS 90/20p, Rn 25, zu einer anderen Frist; siehe Kopf von `Grundlagen.Fristende`). Darum
    zwei Lesarten: ohne Wirkung des freien Tages (`kuendigungRechtzeitig`) und mit dem vorangehenden Werktag; dazwischen `offen`.
    Gerechnet wird gleichwertig ohne den letzten Tag selbst: `ja`, wenn auch der nächste Werktag ab der Erklärung noch
    rechtzeitig wäre. Frei sind Sonntag und Feiertag, nicht der Samstag. Grundlage ist die strengere Lesart (Issue #77). -/
def kuendigungZumAblaufW (ende erklaerung : Datum) (schriftlich : Bool) (k : Fristkalender := argKalender) : Wertung :=
  if kuendigungRechtzeitig ende erklaerung schriftlich then
    let werktag := Datum.ofTag (Regel.abgb903.verschiebe k false erklaerung.toTag)
    if kuendigungRechtzeitig ende werktag schriftlich then .ja else .offen
  else .nein

/-- Befund (§ 14 Abs 2): Die Lesart mit dem vorangehenden Werktag erlaubt nie mehr als die strengere Lesart: Was dort zu spät
    ist, bleibt zu spät. -/
theorem zumAblauf_nein_gdw (ende erklaerung : Datum) (s : Bool) (k : Fristkalender) :
    kuendigungZumAblaufW ende erklaerung s k = .nein ↔ kuendigungRechtzeitig ende erklaerung s = false := by
  unfold kuendigungZumAblaufW
  cases h : kuendigungRechtzeitig ende erklaerung s
  · simp
  · simp only [ite_true, Bool.true_eq_false, iff_false]
    split <;> intro x <;> cases x

/-- **Letzter Tag am Sonntag:** Ablauf am 1. April 2027, der letzte rechtzeitige Tag der strengeren Lesart ist Sonntag, der
    28. Februar. Am Samstag, 27. Februar, ist die Kündigung sicher rechtzeitig, am Sonntag ist es offen, am Montag zu spät. Ein
    Sonntag mitten im Februar schadet nicht. -/
theorem kuendigung_letzter_tag_sonntag :
    kuendigungZumAblaufW ⟨2027, 4, 1⟩ ⟨2027, 2, 27⟩ true = .ja ∧
    kuendigungZumAblaufW ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = .offen ∧
    kuendigungZumAblaufW ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = .nein ∧
    kuendigungZumAblaufW ⟨2027, 4, 1⟩ ⟨2027, 2, 14⟩ true = .ja ∧
    kuendigungZumAblaufW ⟨2027, 4, 1⟩ ⟨2027, 2, 27⟩ false = .nein := by decide +kernel

/-- Anwendung von `zumAblauf_nein_gdw`: Am 1. März 2027 ist auch nach dieser Lesart zu spät. -/
example : kuendigungZumAblaufW ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true argKalender = .nein :=
  (zumAblauf_nein_gdw _ _ _ _).2 (by decide)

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

/-- Befund (§ 14 Abs 2 Satz 1, nur nach der strengeren Lesart des Modells): Endet die Monatsfrist ab der
    Erklärung erst mit dem Ablauf oder danach, ist die Kündigung zu spät. Die Gegenlesart sieht die Kündigung
    mit Fristende genau am Ablauf noch als rechtzeitig (`milde_unterschied`). -/
theorem kuendigung_zu_spaet (ende erklaerung : Datum) (h : ende.toTag ≤ (plusMonate erklaerung 1).toTag)
    (s : Bool) : kuendigungRechtzeitig ende erklaerung s = false := by
  simp [kuendigungRechtzeitig, Nat.not_lt.2 h]

/-- Befund (§ 14 Abs 2 Satz 1, **nach beiden Lesarten**): Endet die Monatsfrist ab der Erklärung erst nach dem
    Ablauf, ist die Kündigung zu spät, ob man streng oder mild liest. -/
theorem kuendigung_zu_spaet_beide_lesarten (ende erklaerung : Datum)
    (h : ende.toTag < (plusMonate erklaerung 1).toTag) (s : Bool) :
    kuendigungRechtzeitig ende erklaerung s = false ∧
    kuendigungRechtzeitigMilde ende erklaerung s = false := by
  refine ⟨kuendigung_zu_spaet ende erklaerung (Nat.le_of_lt h) s, ?_⟩
  simp [kuendigungRechtzeitigMilde, Nat.not_le.2 h]

/-- Befund (§ 14 Abs 2 Satz 2): Ein Vertrag mit kürzerer Laufzeit endet, ob gekündigt wurde oder nicht. -/
theorem kurzvertrag_endet (g : Bool) : nachAblauf true g = .endet := by simp [nachAblauf]

/-- § 14a Abs 1 Satz 1 und 2: Der Versicherungsnehmer kann binnen eines Monats ab Mitteilung der erhöhten Prämie und des
    Grundes kündigen. Endet die Monatsfrist an einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 Satz 3
    ABGB, Art 5 EuFrÜb, `Regel.zivilrecht`; Anwendung der allgemeinen Regel, keine Entscheidung zu § 14a KHVG; keine abweichende
    Vereinbarung angenommen); `offen` nur beim Karfreitag. Erklärung und Zugang fallen im Modell auf denselben Tag. -/
def kuendigungBeiErhoehung (mitteilung erklaerung : Datum) (k : Fristkalender := argKalender) : Wertung :=
  if erklaerung.toTag < mitteilung.toTag then .nein
  else (Regel.zivilrecht.ende k (plusMonate mitteilung 1).toTag).rechtzeitig erklaerung.toTag

/-- § 14a Abs 1 Satz 3: Tag, mit dessen Ablauf die Kündigung wirkt: Ablauf der Monatsfrist ab Mitteilung (Lesart, siehe
    Annahmen), frühestens das Wirksamwerden der Prämienerhöhung. Endet die Monatsfrist an einem freien Tag, sagen Text und
    Rechtsprechung nicht, ob auch die Wirkung mit der Frist auf den Werktag rückt: beide Tage, dazwischen `offen` (`Ende`). -/
def kuendigungWirksamAb (mitteilung : Datum) (erhoehungWirksam : Tag) (k : Fristkalender := argKalender) : Ende :=
  let rechnerisch := (plusMonate mitteilung 1).toTag
  Ende.aus (max rechnerisch erhoehungWirksam)
    (max (Regel.zivilrecht.ende k rechnerisch).spaet erhoehungWirksam)

/-- Hilfssatz: Rechtzeitig (`ja`) ist genau, was bis zum frühesten möglichen Ende geschieht. -/
theorem rechtzeitig_ja_gdw (e : Ende) (he : e.frueh ≤ e.spaet) (t : Tag) : e.rechtzeitig t = .ja ↔ t ≤ e.frueh := by
  cases e with
  | am a =>
    by_cases h : t ≤ a <;> simp [Grundlagen.Fristende.Ende.rechtzeitig, Grundlagen.Wertung.Wertung.ofBool, Ende.frueh, h]
  | offen f s =>
    simp only [Grundlagen.Fristende.Ende.rechtzeitig, Ende.frueh]
    by_cases h : t ≤ f
    · simp [h]
    · simp only [h, ite_false, iff_false]
      split <;> intro x <;> cases x

/-- Befund (§ 14a Abs 1): Die Kündigung wirkt nie vor dem Wirksamwerden der Erhöhung, auch nicht nach dem früheren der beiden
    möglichen Tage; und sicher zulässig ist sie nur ab der Mitteilung bis zum (auf den Werktag gerückten) Ende der Monatsfrist. -/
theorem praemienerhoehung_kuendigung_frist (m e : Datum) (w : Tag) (k : Fristkalender) :
    w ≤ (kuendigungWirksamAb m w k).frueh ∧
    (kuendigungBeiErhoehung m e k = .ja →
      m.toTag ≤ e.toTag ∧ e.toTag ≤ (Regel.zivilrecht.ende k (plusMonate m 1).toTag).frueh) := by
  refine ⟨?_, ?_⟩
  · simp only [kuendigungWirksamAb, Grundlagen.Fristende.aus_frueh]
    exact Nat.le_max_right _ _
  · intro h
    unfold kuendigungBeiErhoehung at h
    split at h
    · cases h
    · rename_i hm
      exact ⟨Nat.le_of_not_lt hm,
        (rechtzeitig_ja_gdw _ (Grundlagen.Fristende.ende_frueh_le_spaet _ _ _) _).1 h⟩

/-- Befund (§ 14a Abs 1): Ab der Mitteilung bis zum rechnerischen Ende der Monatsfrist ist die Kündigung in jedem Kalender
    rechtzeitig; die Verschiebung nimmt dem Versicherungsnehmer nichts. -/
theorem erhoehung_bis_rechnerisch_ja (m e : Datum) (k : Fristkalender) (h1 : m.toTag ≤ e.toTag)
    (h2 : e.toTag ≤ (plusMonate m 1).toTag) : kuendigungBeiErhoehung m e k = .ja := by
  unfold kuendigungBeiErhoehung
  rw [ite_eq_right (Nat.not_lt.2 h1)]
  exact (rechtzeitig_ja_gdw _ (Grundlagen.Fristende.ende_frueh_le_spaet _ _ _) _).2
    (Nat.le_trans h2 (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _))

/-- **Monotonie:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich die Antwort zur Kündigung nach § 14a. -/
theorem kuendigungBeiErhoehung_monoton (m e : Datum) (k : Fristkalender) :
    Monoton (fun w : Wertung => kuendigungBeiErhoehung m e { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  unfold kuendigungBeiErhoehung
  split
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Fristende.rechtzeitig_monoton _ k _ _ a a' h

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

/-- § 16 Abs 1 Satz 1: Der Versicherer stellt die Bescheinigung des Schadenverlaufs innerhalb von zwei Wochen nach dem Antrag
    aus. Endet die Frist an einem freien Tag, genügt der nächste Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, `Regel.zivilrecht`;
    Anwendung der allgemeinen Regel, keine Entscheidung zum KHVG); `offen` beim Karfreitag und bei Anträgen vor dem
    1. Juli 2007: Die Zweiwochenfrist gilt seit diesem Tag (siehe Geltungsbeginn), für frühere Anträge sagt das Modell nichts. -/
def bescheinigungRechtzeitig (antrag ausstellung : Tag) (k : Fristkalender := argKalender) : Wertung :=
  if antrag < tagNr 2007 7 1 then .offen else (Regel.zivilrecht.ende k (antrag + 14)).rechtzeitig ausstellung

/-- Vor dem 1. Juli 2007 gestellter Antrag: keine Antwort, gleich wann ausgestellt wird. -/
theorem bescheinigung_vor_2007_offen (antrag ausstellung : Tag) (k : Fristkalender) (h : antrag < tagNr 2007 7 1) :
    bescheinigungRechtzeitig antrag ausstellung k = .offen :=
  ite_eq_left h

/-- **Monotonie:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich die Antwort zur Bescheinigung. -/
theorem bescheinigungRechtzeitig_monoton (antrag ausstellung : Tag) (k : Fristkalender) :
    Monoton (fun w : Wertung => bescheinigungRechtzeitig antrag ausstellung { k with karfreitagNotifiziert := w }) :=
  by
  intro a a' h
  unfold bescheinigungRechtzeitig
  by_cases hv : antrag < tagNr 2007 7 1
  · simp only [ite_eq_left hv]
    exact Or.inl rfl
  · simp only [ite_eq_right hv]
    exact Grundlagen.Fristende.rechtzeitig_monoton _ k _ _ a a' h

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beginn am 15. März 2026: Ende am 1. April 2027; Beginn am 1. März 2026: Ende am 1. März 2027;
    Beginn am 20. Dezember 2026: Ende am 1. Januar 2028. -/
example : ersteLaufzeitEnde ⟨2026, 3, 15⟩ = ⟨2027, 4, 1⟩ ∧ ersteLaufzeitEnde ⟨2026, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧
    ersteLaufzeitEnde ⟨2026, 12, 20⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Kündigung zum 1. April 2027 (Modell, strenge Lesart): am 28. Februar rechtzeitig, am 1. März und am
    2. März zu spät, mündlich nie. Danach: verlängert sich, endet, oder endet als Kurzvertrag. -/
example : kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 1⟩ false = false ∧
    nachAblauf false true = .endet ∧ nachAblauf false false = .verlaengert ∧
    nachAblauf true false = .endet := by decide

/-- Issue 77, Ablauf 1. April 2027: Kündigung am 28. Februar nach beiden Lesarten rechtzeitig, am 1. März nur
    nach der milderen Gegenlesart (das Modell sieht sie als zu spät), am 2. März nach keiner. -/
theorem milde_unterschied :
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false := by decide

/-- Prämienerhöhung, mitgeteilt am 10. Jänner 2027: Die Monatsfrist endet am Mittwoch, dem 10. Februar; der Vortag der
    Mitteilung zählt nicht. Die Erhöhung wird am 1. März wirksam: Die Kündigung wirkt mit 1. März, nicht schon mit 10. Februar. -/
example : kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = .nein ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ = .nein ∧
    kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 3 1) = .am (tagNr 2027 3 1) ∧
    kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 2 1) = .am (tagNr 2027 2 10) := by decide +kernel

/-- **Ende am Sonntag:** Mitteilung am 28. Jänner 2027, die Monatsfrist endet rechnerisch am Sonntag, dem 28. Februar. Die
    Kündigung am Montag, dem 1. März, ist noch rechtzeitig, am 2. März nicht. Ob die Wirkung mit 28. Februar oder mit 1. März
    eintritt, ist offen. -/
theorem erhoehung_sonntag_am_montag :
    kuendigungBeiErhoehung ⟨2027, 1, 28⟩ ⟨2027, 3, 1⟩ = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 28⟩ ⟨2027, 3, 2⟩ = .nein ∧
    kuendigungWirksamAb ⟨2027, 1, 28⟩ 0 = .offen (tagNr 2027 2 28) (tagNr 2027 3 1) := by decide +kernel

/-- **Ende am Karfreitag:** Mitteilung am 26. Februar 2027, Fristende rechnerisch am 26. März (Karfreitag). Zählt er als
    Feiertag (Notifikation offen), läuft die Frist wegen des Ostermontags bis Dienstag, 30. März: bis 26. März `ja`, vom 27. bis
    30. März `offen`, danach `nein`. -/
theorem erhoehung_karfreitag_offen :
    kuendigungBeiErhoehung ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    kuendigungBeiErhoehung ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

/-- Anwendung von `praemienerhoehung_kuendigung_frist` und `erhoehung_bis_rechnerisch_ja` auf die Mitteilung am 28. Jänner 2027. -/
example : tagNr 2027 3 1 ≤ (kuendigungWirksamAb ⟨2027, 1, 28⟩ (tagNr 2027 3 1)).frueh ∧
    kuendigungBeiErhoehung ⟨2027, 1, 28⟩ ⟨2027, 2, 28⟩ argKalender = .ja :=
  ⟨(praemienerhoehung_kuendigung_frist ⟨2027, 1, 28⟩ ⟨2027, 2, 28⟩ (tagNr 2027 3 1) argKalender).1,
   erhoehung_bis_rechnerisch_ja ⟨2027, 1, 28⟩ ⟨2027, 2, 28⟩ argKalender (by decide) (by decide)⟩

/-- Anpassung: Beginn 1. Juli 2026: am 1. Juli 2027 zulässig, am 30. Juni 2027 nicht; nach einer
    Erhöhung am 1. Juli 2027 erst wieder am 1. Juli 2028. Die Wirkung beginnt ab Zugang. -/
example : anpassungZulaessig ⟨2026, 7, 1⟩ none ⟨2027, 7, 1⟩ = true ∧
    anpassungZulaessig ⟨2026, 7, 1⟩ none ⟨2027, 6, 30⟩ = false ∧
    anpassungZulaessig ⟨2026, 7, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2028, 6, 30⟩ = false ∧
    anpassungZulaessig ⟨2026, 7, 1⟩ (some ⟨2027, 7, 1⟩) ⟨2028, 7, 1⟩ = true ∧
    erhoehungWirktAb 100 50 = 100 ∧ erhoehungWirktAb 100 150 = 150 := by decide

/-- Bescheinigung des Schadenverlaufs: Antrag am 30. Jänner 2027, zwei Wochen enden am Samstag, dem 13. Februar; der Montag,
    15. Februar, genügt, der Dienstag nicht. -/
example : bescheinigungRechtzeitig (tagNr 2007 6 30) (tagNr 2007 7 2) = .offen :=
  bescheinigung_vor_2007_offen _ _ argKalender (by decide)

example : bescheinigungRechtzeitig (tagNr 2027 1 30) (tagNr 2027 2 15) = .ja ∧
    bescheinigungRechtzeitig (tagNr 2027 1 30) (tagNr 2027 2 16) = .nein := by decide +kernel

end AustrianLawLean.KHVG.Laufzeit
