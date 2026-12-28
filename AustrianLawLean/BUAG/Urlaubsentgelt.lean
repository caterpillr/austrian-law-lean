import AustrianLawLean.BUAG.Urlaub

/-!
# Bauarbeiter-Urlaubs- und Abfertigungsgesetz: Zuschlag, Urlaubsentgelt aus der Kasse, Urlaubsersatzleistung, Abfindung (§§ 8, 9, 10, 21a BUAG; BUAG-Zuschlagsverordnung §§ 1, 2)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bauarbeiter-Urlaubs- und Abfertigungsgesetz (Gesetzesnummer 10008275), § 8 (`NOR40244526`), § 9 (`NOR40217507`), § 10 (`NOR40232185`), § 21a (`NOR40194420`); BUAG-Zuschlagsverordnung (Gesetzesnummer 20007039), BGBl. II Nr. 419/2010,
§ 1 (`NOR40199384`) und § 2 (`NOR40123583`). Eine Abfrage mit `--datum 2027-06-01` liefert für diese Bestimmungen und die Verordnung (auch § 5) dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 8 Abs 1 BUAG:** „Dem Arbeitnehmer gebührt anlässlich des Verbrauchs des Urlaubs ein Urlaubsentgelt (Urlaubsgeld zuzüglich Urlaubszuschuss), das den in der Anwartschaftsperiode erworbenen Anwartschaften (§§ 4 Abs. 2 in Verbindung mit 4a Abs. 2) und der Dauer des Urlaubs (§§ 4 Abs. 1 in Verbindung mit 4a Abs. 1 sowie § 4b)
  entspricht.“ Und: „Der Anspruch auf das Urlaubsentgelt richtet sich gegen die Urlaubs- und Abfertigungskasse.“
* **§ 8 Abs 2 letzter Satz BUAG:** „Für einen Urlaubsanspruch, der sich auf Anwartschaftswochen aus noch nicht nach § 25 verrechneten Zuschlagszeiträumen gründet, kann kein Urlaubsentgelt angefordert werden.“
* **§ 9 Abs 1 BUAG:** „Hat der Arbeitnehmer am Ende des Arbeitsverhältnisses noch einen offenen Urlaubsanspruch, so gebührt dem Arbeitnehmer auf Antrag eine Urlaubsersatzleistung als Abgeltung für die nicht verbrauchten Urlaubstage. Die Urlaubsersatzleistung gebührt in Höhe des Urlaubsentgeltes (§ 8), das der Dauer des abgegoltenen
  Urlaubs entspricht.“ **Abs 3:** „Urlaubsansprüche, die binnen sechs Monaten nach Beendigung des Arbeitsverhältnisses verfallen würden, sind bei Beendigung unabhängig von einer Antragstellung durch Urlaubsersatzleistung abzugelten.“
  **Abs 4:** „Der Anspruch auf Urlaubsersatzleistung gebührt nur insoweit, als der Arbeitnehmer in dem Zeitraum, für den die Urlaubsersatzleistung gebührt, kein Arbeitsverhältnis eingeht, das diesem Bundesgesetz unterliegt.“
* **§ 10 Abs 1 BUAG:** „Der Arbeitnehmer hat Anspruch auf Abfindung im Ausmaß der Anwartschaften, wenn a) er seit mindestens sechs Monaten in keinem Arbeitsverhältnis mehr steht, auf das dieses Bundesgesetz Anwendung findet; b) er eine Pension nach den Bestimmungen des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955,
  in der jeweils geltenden Fassung, in Anspruch nimmt; c) er Überbrückungsgeld nach § 13l zuerkannt erhalten hat.“
* **§ 21a Abs 2 Satz 3 BUAG:** „Für Teile von Anwartschaftswochen (Beschäftigungswochen) nach § 6 Abs. 3 sowie Teile von Anwartschaftswochen, die aus dem Ende oder Beginn des Kalendermonats in dieser Woche entstehen, sind tageweise Zuschläge zu leisten, wobei für jeden Arbeitstag ein Fünftel des Wochenzuschlags zu leisten ist.“
* **§ 21a Abs 3 BUAG:** „(3) Der Berechnung der für den einzelnen Arbeitnehmer zu leistenden Zuschläge ist, soweit es den Zuschlag 1. für den Sachbereich der Urlaubsregelung betrifft, a) ab 1. Jänner 2014 der um 22%, b) ab 1. Jänner 2015 der um 20%, 2. für den Sachbereich der Abfertigungsregelung betrifft, der um 20% erhöhte
  kollektivvertragliche Stundenlohn zu Grunde zu legen, der sich für den einzelnen Arbeitnehmer auf Grund der gesetzlichen oder vertraglich vereinbarten wöchentlichen Arbeitszeit für die Arbeitsstunde ergibt.“
* **§ 21a Abs 8 BUAG:** „Die für den einzelnen Arbeitnehmer zu berechnenden Zuschlagsleistungen sind in Euro, gerundet auf zwei Dezimalstellen, zu berechnen.“
* **§ 1 Abs 1 BUAG-Zuschlagsverordnung:** „Der Zuschlag zum Lohn, der gemäß § 21a in Verbindung mit § 21 Abs. 1 und 2 des Bauarbeiter-Urlaubs- und Abfertigungsgesetzes (BUAG) zur Bestreitung des Aufwandes für den Sachbereich der Urlaubsregelung einschließlich der anteiligen Verwaltungskosten zu entrichten ist, beträgt für eine
  Anwartschaftswoche das 11,85fache des um 20% erhöhten kollektivvertraglichen Stundenlohnes gemäß § 21a Abs. 3 und 4 BUAG, soweit Abs. 2 nicht anderes bestimmt.“ **Abs 2:** „Der Zuschlag gemäß Abs. 1 beträgt 1. für Arbeitnehmer, für die eine kollektivvertraglich geregelte wöchentliche Normalarbeitszeit von 39 Stunden gilt,
  das 11,55fache 2. für Arbeitnehmer, für die eine kollektivvertraglich geregelte wöchentliche Normalarbeitszeit von weniger als 39 Stunden gilt, das 11,4fache des um 20% erhöhten kollektivvertraglichen Stundenlohnes gemäß § 21a Abs. 3 und 4 BUAG.“
* **§ 2 BUAG-Zuschlagsverordnung:** „Der Arbeitnehmer erwirbt als Anwartschaft 1. bei einem Urlaubsausmaß von 30 Werktagen 649,35/1000, 2. bei einem Urlaubsausmaß von 36 Werktagen 779,22/1000 der in der Anwartschaftsperiode geleisteten Zuschläge (§ 1).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BUAG §4" --gericht Justiz --text` (ein Rechtssatz) und `"BUAG §7"` (ein Rechtssatz); zu §§ 8, 9, 10 und 21a wurde keine eigene Abfrage gemacht (BUAK-Streitigkeiten laufen als Arbeitsrechtssachen nach § 50 Abs 1 Z 5 ASGG, siehe `DHG.Arbeitsgericht`). Keine Rechtssätze zu den Rechenregeln dieses Moduls gelesen;
kein Praxisfall (kein gefestigter Rechtssatz mit Zahlen).

## Annahmen (Lesart)

* **Rundung:** Das Gesetz verlangt für die Zuschlagsleistung Euro „gerundet auf zwei Dezimalstellen“ (§ 21a Abs 8), nennt aber nicht das Verfahren; das Modell rundet kaufmännisch (halbe Cent auf) und einmal am Ende, nicht schon beim um 20 % erhöhten Stundenlohn (`runde`). Die Verordnung nennt für die Anwartschaft Tausendstel (`anwartschaftCent`), keine Rundung;
  das Modell rundet auf den Cent kaufmännisch. Beides Lesart ohne Rechtsprechung.
* **Stundenfaktor (Verordnung § 1):** 39 Wochenstunden: 11,55; weniger als 39: 11,4; sonst (mehr als 39) der Regelfall 11,85 (Abs 1). „Kollektivvertraglich geregelte wöchentliche Normalarbeitszeit“ ist Parameter (`stundenfaktor`).
* **Urlaubsentgelt (§ 8 Abs 1):** Das Gesetz sagt, das Urlaubsentgelt entspreche den Anwartschaften und der Dauer des Urlaubs; das Modell nimmt es proportional: die Anwartschaft für das volle Ausmaß (30 oder 36 Werktage) mal genommene Werktage durch Ausmaß (`urlaubsentgeltCent`, kaufmännisch gerundet).
* **Urlaubsersatzleistung (§ 9):** Der Zeitraum nach Abs 4 sind so viele Werktage ab Beendigung, wie Urlaubstage abgegolten werden (Lesart; das Gesetz definiert den Zeitraum nicht).
* **Abfindung (§ 10):** „Seit mindestens sechs Monaten“ ist als Parameter volle Monate (`abfindung`), Zählweise nicht modelliert.

## Befunde

* Die Rechnung des Gesetzes kommt in Zahlen heraus: Bei 20,00 Euro Stundenlohn und 39 Wochenstunden beträgt der Zuschlag je Anwartschaftswoche 277,20 Euro; für 52 Wochen 14 414,40 Euro; die Anwartschaft für 30 Werktage ist 9 359,99 Euro (`beispiel_zuschlag`, `beispiel_urlaubsentgelt`).
  Das entspricht dem 1,2fachen Stundenlohn für fünf Wochen zu 39 Stunden, Urlaubsgeld und Urlaubszuschuss (2 × 5 × 39 × 20 × 1,2 = 9 360 Euro) bis auf einen Cent Rundung.
* Die Anwartschaft ist nie größer als die geleisteten Zuschläge (`anwartschaft_hoechstens_zuschlaege`) und das Urlaubsentgelt nie größer als die Anwartschaft (`urlaubsentgelt_hoechstens_anwartschaft`).
* Fünf Arbeitstage zählen so viel wie eine Woche (`fuenf_tage_wie_eine_woche`), höherer Stundenlohn bringt nie weniger Zuschlag (`zuschlag_monoton_stundenlohn`).
* Die Urlaubsersatzleistung gebührt nie für mehr Tage, als offen sind (`ersatztage_hoechstens_offen`); ein neues BUAG-Arbeitsverhältnis kürzt sie (`neues_arbeitsverhaeltnis_kuerzt`).

## Nicht modelliert

* Lehrlinge (§ 21a Abs 3 Satz 2, Verordnung § 1 Abs 3: für sie ist der Stundenlohn ohne den Zuschlag von 20 % zugrunde zu legen; das Modell rechnet immer mit dem um 20 % erhöhten Stundenlohn und gilt daher nicht für Lehrlinge), Teilzeit (§ 21a Abs 4: Stundenlohn mal vereinbarte Stunden durch regelmäßige Wochenstunden der übrigen Arbeitnehmer), fallweise Beschäftigte (Abs 4a), Akkord (Abs 5, 6), Zuschläge für die Zeiten, die die Kasse selbst zu leisten hat (Abs 7), überlassene Arbeitnehmer (Abs 9).
* Die Zuschläge für Schichturlaub, Winterfeiertage und Abfertigung (Verordnung §§ 3a, 4, 5) stehen in `BUAG.Zuschlaege`. Nicht modelliert: die Nebenleistungen (§ 3 der Verordnung), die Anwartschaft für den Zusatzurlaub, die Auszahlung (§ 8 Abs 5 bis 8: besonderes Konto, Zinsen), der Anspruchsverlust nach § 4a (acht Zuschlagszeiträume).
* Die Höhe des Urlaubsentgelts bei einer Lohnerhöhung in der Anwartschaftsperiode (§ 8 Abs 1 Satz 3), Auszahlungstermin der Ersatzleistung (§ 9 Abs 5: der 10. des Folgemonats), das Teilabfindungsrecht (§ 10 Abs 1a), die Höhe der Abfindung selbst (im Ausmaß der Anwartschaften, hier nur der Anspruch).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 10, 21a BUAG und Zuschlagsverordnung §§ 1, 2 (Zuschlag, Anwartschaft, Urlaubsentgelt, Urlaubsersatzleistung, Abfindung) | `runde_le`, `fuenf_tage_wie_eine_woche`, `zuschlag_monoton_stundenlohn`, `anwartschaft_hoechstens_zuschlaege`, `urlaubsentgelt_hoechstens_anwartschaft`, `urlaubsentgelt_monoton`, `ersatztage_hoechstens_offen`, `verfallende_ohne_antrag`, `neues_arbeitsverhaeltnis_kuerzt`, `abfindung_sechs_monate`

namespace AustrianLawLean.BUAG.Urlaubsentgelt

/-- Kaufmännisch gerundete Division `zaehler / nenner` (halbe Einheiten werden aufgerundet), für Cent. -/
def runde (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-- Befund: Wer höchstens `a * d` im Zähler hat, bekommt gerundet höchstens `a` (die Rundung geht nie über `a`). -/
theorem runde_le (x d a : Nat) (h : x ≤ a * d) (hd : 0 < d) : runde x d ≤ a := by
  unfold runde
  have h1 : 2 * d * (a + 1) = 2 * (a * d) + 2 * d := by
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_assoc, Nat.mul_comm d a]
  have h2 : 2 * x + d < 2 * d * (a + 1) := by omega
  exact Nat.lt_succ_iff.mp (Nat.div_lt_of_lt_mul h2)

/-- Befund: Die Rundung ist schwach monoton im Zähler. -/
theorem runde_mono (d : Nat) {x y : Nat} (h : x ≤ y) : runde x d ≤ runde y d := by
  unfold runde
  apply Nat.div_le_div_right
  omega

/-! ## Zuschlag (§ 21a BUAG, Zuschlagsverordnung § 1) -/

/-- Zuschlagsverordnung § 1 Abs 1 und 2: Der Faktor in Tausendsteln des um 20 % erhöhten Stundenlohns je Anwartschaftswoche: 11 550 bei 39 Wochenstunden, 11 400 bei weniger als 39, sonst 11 850. -/
def stundenfaktor (wochenstundenKV : Nat) : Nat :=
  if wochenstundenKV = 39 then 11550 else if wochenstundenKV < 39 then 11400 else 11850

/-- § 21a Abs 2 Satz 3, Abs 3, Abs 8, Verordnung § 1: Der Urlaubszuschlag in Cent für vollWochen volle Anwartschaftswochen und teilArbeitstage einzelne Arbeitstage (je ein Fünftel des Wochenzuschlags) bei einem kollektivvertraglichen Stundenlohn von stundenlohnCent Cent (nicht für Lehrlinge, siehe „Nicht modelliert“):
    Stundenlohn mal 1,2 mal Faktor durch 1 000 mal (5 Wochen plus Tage) durch 5, einmal kaufmännisch gerundet. -/
def zuschlagCent (stundenlohnCent wochenstundenKV vollWochen teilArbeitstage : Nat) : Nat :=
  runde (stundenlohnCent * 12 * stundenfaktor wochenstundenKV * (5 * vollWochen + teilArbeitstage)) 50000

/-- Befund (§ 21a Abs 2): Eine Woche zählt so viel wie fünf Arbeitstage. -/
theorem fuenf_tage_wie_eine_woche (s h : Nat) : zuschlagCent s h 1 0 = zuschlagCent s h 0 5 := by
  simp [zuschlagCent]

/-- Befund (§ 21a Abs 3): Ein höherer Stundenlohn bringt nie weniger Zuschlag (schwach monoton). -/
theorem zuschlag_monoton_stundenlohn (h w t : Nat) {s s' : Nat} (hs : s ≤ s') : zuschlagCent s h w t ≤ zuschlagCent s' h w t := by
  unfold zuschlagCent
  apply runde_mono
  have h1 : s * 12 ≤ s' * 12 := Nat.mul_le_mul_right _ hs
  have h2 : s * 12 * stundenfaktor h ≤ s' * 12 * stundenfaktor h := Nat.mul_le_mul_right _ h1
  exact Nat.mul_le_mul_right _ h2

/-- Befund (§ 21a Abs 2): Mehr Arbeitstage bringen nie weniger Zuschlag (schwach monoton). -/
theorem zuschlag_monoton_tage (s h w : Nat) {t t' : Nat} (ht : t ≤ t') : zuschlagCent s h w t ≤ zuschlagCent s h w t' := by
  unfold zuschlagCent
  apply runde_mono
  exact Nat.mul_le_mul_left _ (by omega)

/-- Beispiele (Verordnung § 1): Stundenlohn 20,00 Euro (2 000 Cent): bei 39 Wochenstunden 27 720 Cent je Woche, bei 38 Stunden (weniger als 39) 27 360 Cent, bei 40 Stunden (Regelfall) 28 440 Cent; 52 Wochen 1 441 440 Cent; 3 einzelne Arbeitstage 16 632 Cent. -/
theorem beispiel_zuschlag :
    zuschlagCent 2000 39 1 0 = 27720 ∧ zuschlagCent 2000 38 1 0 = 27360 ∧ zuschlagCent 2000 40 1 0 = 28440 ∧ zuschlagCent 2000 39 52 0 = 1441440 ∧
    zuschlagCent 2000 39 0 3 = 16632 ∧ zuschlagCent 2000 39 0 5 = 27720 := by
  decide

/-! ## Anwartschaft und Urlaubsentgelt (§ 8 BUAG, Verordnung § 2) -/

/-- Verordnung § 2: Die Anwartschaft in Cent aus den in der Anwartschaftsperiode geleisteten Zuschlägen: 649,35/1000 bei 30 Werktagen, 779,22/1000 bei 36 Werktagen (hoeheresAusmass), kaufmännisch gerundet. -/
def anwartschaftCent (zuschlaegeCent : Nat) (hoeheresAusmass : Bool) : Nat :=
  runde (zuschlaegeCent * (if hoeheresAusmass then 77922 else 64935)) 100000

/-- Befund (Verordnung § 2): Die Anwartschaft ist nie größer als die geleisteten Zuschläge (die Faktoren liegen unter 1). -/
theorem anwartschaft_hoechstens_zuschlaege (z : Nat) (b : Bool) : anwartschaftCent z b ≤ z := by
  unfold anwartschaftCent
  apply runde_le _ _ _ _ (by decide)
  cases b <;> simp <;> exact Nat.mul_le_mul_left _ (by decide)

/-- § 8 Abs 1: Das Urlaubsentgelt in Cent für genommen Werktage Urlaub, wenn die Anwartschaft für das Ausmaß `ausmass` (30 oder 36 Werktage) `anwartschaft` Cent beträgt: anteilig, kaufmännisch gerundet (Lesart). Mehr als das Ausmaß zählt nicht. -/
def urlaubsentgeltCent (anwartschaft ausmass genommen : Nat) : Nat :=
  if ausmass = 0 then 0 else runde (anwartschaft * min genommen ausmass) ausmass

/-- Befund (§ 8 Abs 1): Das Urlaubsentgelt übersteigt nie die Anwartschaft. -/
theorem urlaubsentgelt_hoechstens_anwartschaft (a m g : Nat) : urlaubsentgeltCent a m g ≤ a := by
  unfold urlaubsentgeltCent
  by_cases hm : m = 0
  · simp [hm]
  · simp only [hm, ite_false]
    exact runde_le _ _ _ (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.pos_of_ne_zero hm)

/-- Befund (§ 8 Abs 1): Mehr Urlaubstage geben nie weniger Urlaubsentgelt (schwach monoton). -/
theorem urlaubsentgelt_monoton (a m : Nat) {g g' : Nat} (h : g ≤ g') : urlaubsentgeltCent a m g ≤ urlaubsentgeltCent a m g' := by
  unfold urlaubsentgeltCent
  by_cases hm : m = 0
  · simp [hm]
  · simp only [hm, ite_false]
    apply runde_mono
    exact Nat.mul_le_mul_left _ (by omega)

/-- Beispiele: Stundenlohn 20,00 Euro, 39 Wochenstunden, 52 Wochen: Zuschläge 1 441 440 Cent; Anwartschaft für 30 Werktage 935 999 Cent (9 359,99 Euro), für 36 Werktage 1 123 199 Cent; Urlaubsentgelt für 6 Werktage 187 200 Cent, für alle 30 Werktage 935 999 Cent, für 31 Werktage ebenfalls
    (mehr als das Ausmaß zählt nicht), für 0 Werktage 0. -/
theorem beispiel_urlaubsentgelt :
    anwartschaftCent 1441440 false = 935999 ∧ anwartschaftCent 1441440 true = 1123199 ∧
    urlaubsentgeltCent 935999 30 6 = 187200 ∧ urlaubsentgeltCent 935999 30 30 = 935999 ∧ urlaubsentgeltCent 935999 30 31 = 935999 ∧
    urlaubsentgeltCent 935999 30 0 = 0 ∧ urlaubsentgeltCent 1123199 36 36 = 1123199 ∧ urlaubsentgeltCent 100 0 5 = 0 := by
  decide

/-! ## § 8 Abs 2: Anforderung, § 9: Urlaubsersatzleistung -/

/-- § 8 Abs 2 letzter Satz: Ob ein Urlaubsentgelt angefordert werden kann: nicht für einen Anspruch aus noch nicht verrechneten Zuschlagszeiträumen (verrechnet: die Zuschlagszeiträume sind nach § 25 verrechnet). -/
def anforderbar (verrechnet : Bool) : Bool := verrechnet

/-- § 9 Abs 1 und 3: Die abzugeltenden Urlaubstage: die Tage, für die der Arbeitnehmer die Ersatzleistung beantragt (höchstens die offenen), und jedenfalls die offenen Tage, die binnen sechs Monaten nach Beendigung verfallen würden (unabhängig vom Antrag); nie mehr als die offenen. -/
def abzugeltendeTage (offen beantragt verfallendBinnenSechsMonaten : Nat) : Nat :=
  min offen (max beantragt verfallendBinnenSechsMonaten)

/-- § 9 Abs 4: Die Tage, für die die Ersatzleistung nach Abzug eines neuen BUAG-Arbeitsverhältnisses gebührt: `none` kein neues Arbeitsverhältnis im Zeitraum, `some d`: ein neues Arbeitsverhältnis beginnt nach `d` Werktagen; die Leistung gebührt nur für die Zeit davor (Lesart). -/
def ersatzTage (tage : Nat) (neuesArbeitsverhaeltnisNachWerktagen : Option Nat) : Nat :=
  match neuesArbeitsverhaeltnisNachWerktagen with
  | none => tage
  | some d => min tage d

/-- § 9 Abs 1 Satz 2: Die Urlaubsersatzleistung in Cent: das Urlaubsentgelt für die abgegoltenen Tage. -/
def ersatzleistungCent (anwartschaft ausmass tage : Nat) : Nat := urlaubsentgeltCent anwartschaft ausmass tage

/-- Befund (§ 9 Abs 1): Es werden nie mehr Tage abgegolten, als offen sind. -/
theorem ersatztage_hoechstens_offen (o b v : Nat) : abzugeltendeTage o b v ≤ o := by
  unfold abzugeltendeTage
  exact Nat.min_le_left _ _

/-- Befund (§ 9 Abs 3): Was binnen sechs Monaten verfallen würde, wird auch ohne Antrag abgegolten (soweit offen). -/
theorem verfallende_ohne_antrag (o v : Nat) (h : v ≤ o) : v ≤ abzugeltendeTage o 0 v := by
  unfold abzugeltendeTage
  omega

/-- Befund (§ 9 Abs 4): Ein neues BUAG-Arbeitsverhältnis kürzt die Ersatzleistung nie über die Tage hinaus, und ohne neues Arbeitsverhältnis wird nichts gekürzt. -/
theorem neues_arbeitsverhaeltnis_kuerzt (t d : Nat) : ersatzTage t (some d) ≤ t ∧ ersatzTage t none = t := by
  refine ⟨?_, rfl⟩
  simp only [ersatzTage]
  exact Nat.min_le_left _ _

/-- Beispiele (§ 9): 18 Werktage offen, beantragt 10, davon 4 binnen sechs Monaten verfallend: 10 abzugelten; beantragt 0: 4 abzugelten; beantragt 30: höchstens 18. Beginnt nach 6 Werktagen ein neues BUAG-Arbeitsverhältnis: 6 von 10; nach 12: 10. -/
theorem beispiel_ersatz_buag :
    abzugeltendeTage 18 10 4 = 10 ∧ abzugeltendeTage 18 0 4 = 4 ∧ abzugeltendeTage 18 30 4 = 18 ∧
    ersatzTage 10 (some 6) = 6 ∧ ersatzTage 10 (some 12) = 10 ∧ ersatzTage 10 none = 10 ∧
    ersatzleistungCent 935999 30 10 = urlaubsentgeltCent 935999 30 10 ∧ anforderbar false = false ∧ anforderbar true = true := by
  decide

/-! ## § 10: Abfindung -/

/-- Die Gründe der Abfindung nach § 10 Abs 1. -/
inductive Abfindungsgrund where
  /-- Lit a: seit mindestens sechs Monaten in keinem Arbeitsverhältnis mehr, auf das das BUAG anzuwenden ist. -/
  | keinArbeitsverhaeltnisSechsMonate
  /-- Lit b: Pension nach dem ASVG in Anspruch genommen. -/
  | asvgPension
  /-- Lit c: Überbrückungsgeld nach § 13l zuerkannt erhalten. -/
  | ueberbrueckungsgeld
  deriving DecidableEq, Repr

/-- Der Anspruch auf Abfindung. -/
inductive Abfindung where
  /-- Anspruch im Ausmaß der Anwartschaften, aus den genannten Gründen (mindestens einer). -/
  | anspruch (gruende : List Abfindungsgrund)
  /-- Kein Anspruch auf Abfindung (keiner der Gründe trifft zu). -/
  | keinAnspruch
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Ob ein Anspruch auf Abfindung besteht, wenn der Arbeitnehmer seit `monateOhneArbeitsverhaeltnis` vollen Monaten in keinem BUAG-Arbeitsverhältnis steht, eine ASVG-Pension in Anspruch nimmt und Überbrückungsgeld zuerkannt erhalten hat. -/
def abfindung (monateOhneArbeitsverhaeltnis : Nat) (asvgPension ueberbrueckung : Bool) : Abfindung :=
  let gs :=
    (if 6 ≤ monateOhneArbeitsverhaeltnis then [Abfindungsgrund.keinArbeitsverhaeltnisSechsMonate] else []) ++
    (if asvgPension then [Abfindungsgrund.asvgPension] else []) ++
    (if ueberbrueckung then [Abfindungsgrund.ueberbrueckungsgeld] else [])
  if gs.isEmpty then .keinAnspruch else .anspruch gs

/-- Befund (§ 10 Abs 1 lit a): Mit weniger als sechs Monaten ohne Arbeitsverhältnis, ohne Pension und ohne Überbrückungsgeld gibt es keinen Anspruch; mit sechs Monaten schon. -/
theorem abfindung_sechs_monate :
    abfindung 5 false false = .keinAnspruch ∧ abfindung 6 false false = .anspruch [.keinArbeitsverhaeltnisSechsMonate] ∧
    abfindung 0 true false = .anspruch [.asvgPension] ∧ abfindung 0 false true = .anspruch [.ueberbrueckungsgeld] ∧
    abfindung 7 true true = .anspruch [.keinArbeitsverhaeltnisSechsMonate, .asvgPension, .ueberbrueckungsgeld] := by
  decide

end AustrianLawLean.BUAG.Urlaubsentgelt
