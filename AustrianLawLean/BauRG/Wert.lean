import AustrianLawLean.BauRG.Bestellung

/-!
# Baurechtsgesetz: Wert des Baurechts, des belasteten Grundstücks und des Bauzinses für die Gebührenbemessung

Quelle: RIS, Baurechtsgesetz (BauRG), RGBl. Nr. 86/1912, Gesetzesnummer 10001732, Fassung vom 13. Dezember 2026,
CC BY 4.0. Die §§ 15 bis 18 gelten unverändert seit 15. Juni 1912.

**§ 15 BauRG** (NOR12023206), Abschnitt III „Gebührenrechtliche Bestimmungen“: „Bei der Bemessung der Gebühr von der
Einräumung oder Weiterübertragung des Baurechtes oder von der Übertragung des mit diesem Rechte belasteten Grundstückes
sind die allgemeinen Vorschriften der Gebührengesetze und den in den § 16 bis 19 festgesetzten Abweichungen zu beobachten.“

**§ 16 BauRG** (NOR12023186): „[…] zunächst der Gesamtwert der Liegenschaft (des Grundstückes samt den etwa darauf
befindlichen Baulichkeiten) nach den allgemeinen Vorschriften der Gebührengesetze so zu bestimmen, als ob das Grundstück
nicht mit dem Baurechte belastet wäre. Der Wert des Baurechtes mit Einschluß der auf Grund des Baurechtes erworbenen oder
hergestellten Baulichkeiten (§ 6) ist mit so vielen Hundertsteln des gemäß dem vorhergehenden Absatze ermittelten
Gesamtwertes der Liegenschaft zu veranschlagen, als die Anzahl der Jahre beträgt, welche zwischen dem für die Bemessung der
Gebühr maßgebenden Zeitpunkte und dem Zeitpunkte des Erlöschens des Baurechtes gelegen sind; hierbei sind Bruchteile eines
Jahres, wenn sie sechs Monate erreichen, einem vollen Jahre gleichzuachten, andernfalls nicht in Anschlag zu bringen. Als
Wert des mit dem Baurechte belasteten Grundstückes ist der Betrag anzunehmen, der sich ergibt, wenn von dem Gesamtwerte der
Liegenschaft der nach dem vorhergehenden Absatz ermittelte Wert des Baurechtes samt Zubehör (§ 6) in Abzug gebracht
wird.“

**§ 17 BauRG** (NOR12023187): „Der Wert der im Sinne des § 3, Absatz 2, bedungenen wiederkehrenden Leistungen (Bauzinse) ist
folgendermaßen zu veranschlagen: 1. Wenn zwischen dem für die Gebührenbemessung maßgebenden Zeitpunkte und dem Zeitpunkte
des Erlöschens des Baurechtes ein Zeitraum von weniger als zehn Jahren gelegen ist, mit der Summe der für diesen Zeitraum
bedungenen Bauzinse; 2. wenn dieser Zeitraum zehn oder mehr Jahre, jedoch höchstens fünfundvierzig Jahre beträgt, mit dem
Zehnfachen des jährlichen Bauzinses; 3. wenn dieser Zeitraum mehr als fünfundvierzig Jahre beträgt, mit dem Fünfzehnfachen
des jährlichen Bauzinses. Sind in den in Z. 2 und 3 angeführten Fällen die wiederkehrenden Leistungen für die einzelnen
Jahre von ungleicher Höhe, so hat der für die Gesamtdauer des Baurechtes sich ergebende Jahresdurchschnitt der Bauzinse die
Grundlage der in Z. 2 und 3 vorgesehenen Berechnung zu bilden.“

**§ 18 BauRG** (NOR12023188): „Geht die Dauer des Baurechtes aus dem Vertrage, mit dem es eingeräumt wurde, nicht mit
Bestimmtheit hervor, aber ist diese Dauer von einer Bedingung abhängig, die im Zeitpunkte der Gebührenbemessung noch in
Schwebe ist, so ist in Absicht auf die Anwendung der Vorschriften der §§ 16 und 17 die längste nach dem Vertrag oder, in
Ermanglung einer die höchstdauer festsetzenden Vertragsbestimmung, nach § 3, Absatz 1, dieses Gesetzes mögliche Dauer
anzunehmen.“

## Rechtsprechung

Abfragen im RIS (Justiz) am 13. 12. 2026: „BauRG“ (39 Treffer, alle nach der Normenliste durchgesehen), „BauRG §3“ (7 Treffer), „BauRG §4“, „BauRG §9“.
Kein Rechtssatz nennt die §§ 15 bis 18 (alle 39 Treffer der Abfrage „BauRG“ nach ihrer Normenliste durchgesehen, Review). Verwaltungsgerichtsbarkeit (VwGH) zu den Wertregeln wurde nicht abgefragt: ob und
wie die §§ 16 bis 18 heute eine Gebühr oder Steuer bemessen, ist hier nicht geprüft (Nicht modelliert).

## Befunde

* **Hundertstel nach Restjahren (`wertBaurecht_beispiele`, `wert_summe`):** Bei 60 Jahren Restdauer sind 60 Hundertstel
  des Gesamtwerts Wert des Baurechts, der Rest ist der des Grundstücks; beide Werte ergeben zusammen immer den Gesamtwert
  (für jede zulässige Restdauer bis 100 Jahre).
* **Sechs Monate sind ein Jahr (`jahre_grenzen`):** 5 Monate zählen null, 6 Monate ein Jahr; 17 Monate ein, 18 Monate zwei Jahre
  (*Lesart:* Bruchteile in ganzen Monaten, ein angefangener Monat zählt nicht).
* **Je länger, desto mehr (`wertBaurecht_mono`):** Bei gleichem Gesamtwert nimmt der Wert des Baurechts mit der Restdauer
  nie ab, der des Grundstücks nie zu.
* **Sprung bei fünfundvierzig Jahren (`bauzins_sprung`):** Bei gleichbleibendem Bauzins ist der veranschlagte Wert bei
  45 Jahren Restdauer das Zehnfache, bei 45 Jahren und einem Monat das Fünfzehnfache des Jahresbauzinses; die
  Schwelle bei zehn Jahren ist stetig (9 Jahre und 11 Monate: Summe der Zinsen, 10 Jahre: Zehnfaches); kein Sprung nach unten: `bauzins_konstant_mono` (bei
  gleichbleibendem Bauzins und der Lesart für Z 1) zeigt, dass der Wert mit den Restmonaten nie abnimmt.
* **Jahresdurchschnitt (`durchschnitt_konstant`):** Bei gleichbleibendem Jahresbauzins ergibt der Jahresdurchschnitt über
  die Gesamtdauer genau diesen Bauzins (kein Rundungsverlust).
* **Längste mögliche Dauer (`massgebendesEnde_hoechstes`):** Hängt die Dauer von einer schwebenden Bedingung ab und
  nennt der Vertrag keine Höchstdauer, ist nach § 18 das Ende nach hundert Jahren anzunehmen; für jede zulässige Bestellung
  liegt kein zulässiges Ende danach.

## Nicht modelliert

* Die „allgemeinen Vorschriften der Gebührengesetze“ für den Gesamtwert der Liegenschaft (der Gesamtwert ist eine Eingabe in
  Cent); § 16 letzter Satz (andere Bewertungsarten nach dem Gesetz vom 9. Februar 1850, RGBl. Nr. 50), § 19 (Begünstigungen
  gemeinnütziger Bauvereinigungen, Verordnung), die Frage, welche Gebühr oder Steuer die Werte heute bemisst (Verhältnis zum
  Grunderwerbsteuergesetz und zum Gebührengesetz), und das Gebührenäquivalent.
* Der Bauzins in einem Zeitraum von weniger als zehn Jahren (§ 17 Z 1): Die Summe der „bedungenen Bauzinse“ ist Eingabe, das
  Gesetz sagt nichts über Teiljahre.
* Der Zeitpunkt, der „für die Bemessung der Gebühr maßgebend“ ist; die Restdauer geht in ganzen Monaten ein. Für § 17 kippt das
  die Schwellen: Eine Restdauer von 45 Jahren und zehn Tagen ist mehr als 45 Jahre (Fünfzehnfaches), als 540 ganze Monate
  eingegeben gibt das Modell das Zehnfache; angebrochene Monate sind bei § 17 nicht geregelt (§ 16 rundet, § 17 nicht).
* § 16 Satz 1 „soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet“: nicht modelliert (der Gesamtwert
  ist Eingabe, ob das Entgelt Grundlage ist, wird nicht geprüft).
* Die Rundung der Beträge: Das Gesetz regelt sie nicht; das Modell rundet in Cent ab (*Lesart*).
* Wie § 18 (Dauer abhängig von einer schwebenden Bedingung) mit § 4 Abs 1 und RS0118459 (auflösende Bedingung, unbestimmter
  Endtermin laufen § 4 zuwider) zusammenpasst, ist nicht untersucht (Beobachtung, keine Spannung nach Quelle belegt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BauRG.Wert

open AustrianLawLean.Grundlagen
open AustrianLawLean.BauRG.Bestellung

/-! ## § 16: Wert des Baurechts und des belasteten Grundstücks -/

/-- § 16 Satz 2 (Mitte): Zahl der Jahre bis zum Erlöschen, Bruchteile eines Jahres ab sechs Monaten als volles Jahr, sonst
    nicht gezählt. *Lesart:* Die Restdauer geht in ganzen Monaten ein, ein angefangener Monat zählt nicht. -/
def jahreGerundet (restMonate : Nat) : Nat := (restMonate + 6) / 12

/-- § 16 Satz 2: Wert des Baurechts mit Zubehör in Cent: so viele Hundertstel des Gesamtwerts, wie die gerundete Zahl der
    Jahre beträgt (*Lesart:* abgerundet auf ganze Cent, das Gesetz regelt die Rundung nicht). -/
def wertBaurecht (gesamtwert restMonate : Nat) : Nat := gesamtwert * jahreGerundet restMonate / 100

/-- § 16 Satz 3: Wert des belasteten Grundstücks: Gesamtwert abzüglich des Werts des Baurechts (in `Nat`: nie negativ; für
    Restdauern bis 100 Jahre ist der Abzug exakt, `wert_summe`). -/
def wertGrundstueck (gesamtwert restMonate : Nat) : Nat := gesamtwert - wertBaurecht gesamtwert restMonate

/-- **Satz (Rundung beidseitig):** Fünf Monate zählen nicht, sechs Monate ein Jahr; siebzehn Monate ein Jahr,
    achtzehn zwei Jahre; 0 Monate null; 1200 Monate (100 Jahre) hundert. -/
theorem jahre_grenzen :
    jahreGerundet 5 = 0 ∧ jahreGerundet 6 = 1 ∧ jahreGerundet 17 = 1 ∧ jahreGerundet 18 = 2 ∧
    jahreGerundet 0 = 0 ∧ jahreGerundet 1200 = 100 := by decide

/-- **Satz (Obergrenze):** Bei einer Restdauer bis zu hundert Jahren (1200 Monate) sind es höchstens hundert Hundertstel. -/
theorem jahreGerundet_le (restMonate : Nat) (h : restMonate ≤ 1200) : jahreGerundet restMonate ≤ 100 := by
  simp only [jahreGerundet]
  omega

/-- **Satz (der Wert des Baurechts übersteigt den Gesamtwert nie):** für jede Restdauer bis zu 100 Jahren. -/
theorem wertBaurecht_le (gesamtwert restMonate : Nat) (h : restMonate ≤ 1200) :
    wertBaurecht gesamtwert restMonate ≤ gesamtwert := by
  have h1 := jahreGerundet_le restMonate h
  simp only [wertBaurecht]
  apply Nat.div_le_of_le_mul
  calc gesamtwert * jahreGerundet restMonate ≤ gesamtwert * 100 := Nat.mul_le_mul_left _ h1
    _ = 100 * gesamtwert := Nat.mul_comm _ _

/-- **Satz (die beiden Werte ergeben den Gesamtwert):** für jede Restdauer bis zu 100 Jahren. -/
theorem wert_summe (gesamtwert restMonate : Nat) (h : restMonate ≤ 1200) :
    wertBaurecht gesamtwert restMonate + wertGrundstueck gesamtwert restMonate = gesamtwert := by
  have := wertBaurecht_le gesamtwert restMonate h
  simp only [wertGrundstueck]
  omega

/-- **Satz (Monotonie in der Restdauer):** Bei gleichem Gesamtwert nimmt der Wert des Baurechts mit der Restdauer nie ab. -/
theorem wertBaurecht_mono (gesamtwert a b : Nat) (h : a ≤ b) :
    wertBaurecht gesamtwert a ≤ wertBaurecht gesamtwert b := by
  have h1 : jahreGerundet a ≤ jahreGerundet b := by
    simp only [jahreGerundet]
    omega
  simp only [wertBaurecht]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h1)

/-- **Satz (Grundstück, Gegenstück):** Bei gleichem Gesamtwert nimmt der Wert des belasteten Grundstücks mit der Restdauer
    (bis zu hundert Jahren) nie zu. -/
theorem wertGrundstueck_anti (gesamtwert a b : Nat) (h : a ≤ b) (hb : b ≤ 1200) :
    wertGrundstueck gesamtwert b ≤ wertGrundstueck gesamtwert a := by
  have h1 := wertBaurecht_mono gesamtwert a b h
  have h2 := wertBaurecht_le gesamtwert b hb
  simp only [wertGrundstueck]
  omega

/-- **§ 16, genaue Werte:** Gesamtwert 300 000 € (30 000 000 Cent), Restdauer 60 Jahre (720 Monate): 60 Hundertstel, also
    180 000 € für das Baurecht und 120 000 € für das Grundstück. Bei 697 Monaten (58 Jahre und 1 Monat) zählen 58 Jahre: 174 000 €;
    bei 702 Monaten (58 Jahre und 6 Monate) zählen 59 Jahre: 177 000 €. Bei 100 001 Cent Gesamtwert und 396 Monaten (33
    Jahre) ergibt die Abrundung auf ganze Cent 33 000 statt 33 000,33. -/
theorem wertBaurecht_beispiele :
    wertBaurecht 30000000 720 = 18000000 ∧ wertGrundstueck 30000000 720 = 12000000 ∧
    wertBaurecht 30000000 697 = 17400000 ∧ wertBaurecht 30000000 702 = 17700000 ∧
    wertBaurecht 100001 396 = 33000 := by decide

/-! ## § 17: Wert des Bauzinses -/

/-- § 17 Z 2 und 3: Wert der Bauzinse bei einer Restdauer von `restMonate` Monaten ab `restMonate ≥ 120` (zehn Jahre oder
    mehr): das Zehnfache des jährlichen Bauzinses bis einschließlich 45 Jahre (540 Monate), darüber das Fünfzehnfache.
    `jahresDurchschnitt` ist der Jahresbauzins (bei ungleicher Höhe der Durchschnitt der Gesamtdauer, `durchschnitt`). -/
def bauzinsWertLang (restMonate jahresDurchschnitt : Nat) : Nat :=
  if restMonate ≤ 540 then 10 * jahresDurchschnitt else 15 * jahresDurchschnitt

/-- § 17: Wert der Bauzinse, alle drei Fälle. `summeRest` ist die Summe der für die Restdauer bedungenen Bauzinse (Z 1,
    Eingabe), `jahresDurchschnitt` der Jahresbauzins bzw. -durchschnitt (Z 2 und 3). -/
def bauzinsWert (restMonate summeRest jahresDurchschnitt : Nat) : Nat :=
  if restMonate < 120 then summeRest else bauzinsWertLang restMonate jahresDurchschnitt

/-- § 17 letzter Satz: Jahresdurchschnitt der Bauzinse über die Gesamtdauer in Jahren (`summeGesamt` in Cent).
    *Lesart:* auf ganze Cent abgerundet, das Gesetz regelt es nicht. -/
def durchschnitt (summeGesamt gesamtdauerJahre : Nat) : Nat := summeGesamt / gesamtdauerJahre

/-- **Satz (gleichbleibender Bauzins):** Der Jahresdurchschnitt über jede Gesamtdauer von mindestens einem Jahr ist der
    Jahresbauzins selbst. -/
theorem durchschnitt_konstant (z jahre : Nat) (h : 0 < jahre) : durchschnitt (z * jahre) jahre = z := by
  simp only [durchschnitt]
  exact Nat.mul_div_cancel z h

/-- Wert der Bauzinse bei gleichbleibendem Jahresbauzins `z` in Cent und `monate` Monaten Restdauer, wobei in Z 1 die
    Summe `z · monate / 12` (abgerundet, *Lesart*) ist. -/
def bauzinsKonstant (z monate : Nat) : Nat := bauzinsWert monate (z * monate / 12) z

/-- **Satz (Monotonie bei gleichbleibendem Bauzins):** Je mehr Restmonate, desto nie weniger Wert der Bauzinse. -/
theorem bauzins_konstant_mono (z a b : Nat) (h : a ≤ b) : bauzinsKonstant z a ≤ bauzinsKonstant z b := by
  have kurz : ∀ m, m ≤ 120 → z * m / 12 ≤ 10 * z := fun m hm => by
    have := Nat.mul_le_mul_left z hm
    omega
  simp only [bauzinsKonstant, bauzinsWert, bauzinsWertLang]
  by_cases h1 : a < 120 <;> by_cases h2 : b < 120 <;> by_cases h3 : a ≤ 540 <;> by_cases h4 : b ≤ 540 <;>
    simp only [h1, h2, h3, h4, ite_true, ite_false] <;>
    first
    | (exact Nat.div_le_div_right (Nat.mul_le_mul_left z h))
    | (have := kurz a (by omega); omega)
    | omega

/-- **§ 17, beide Seiten jeder Schwelle:** Bauzins 12 000 € im Jahr (1 200 000 Cent): bei 119 Monaten (9 Jahre und 11 Monate) Restdauer die Summe
    (hier 11 900 000 Cent), bei 120 Monaten (10 Jahre) 12 000 000 Cent; bei 540 Monaten (45 Jahre) das Zehnfache
    (12 000 000 Cent), bei 541 Monaten das Fünfzehnfache (18 000 000 Cent). -/
theorem bauzins_sprung :
    bauzinsKonstant 1200000 119 = 11900000 ∧ bauzinsKonstant 1200000 120 = 12000000 ∧
    bauzinsKonstant 1200000 540 = 12000000 ∧ bauzinsKonstant 1200000 541 = 18000000 := by decide

/-! ## § 18: längste mögliche Dauer bei schwebender Bedingung -/

/-- Dauer des Baurechts nach dem Vertrag, soweit für § 18 von Belang. -/
inductive DauerAngabe where
  /-- Die Dauer geht aus dem Vertrag mit Bestimmtheit hervor: Ende. -/
  | bestimmt (ende : Datum)
  /-- Die Dauer hängt von einer im Zeitpunkt der Gebührenbemessung noch schwebenden Bedingung ab; der Vertrag nennt
      gegebenenfalls eine Höchstdauer (Ende). -/
  | bedingt (hoechstEnde : Option Datum)
  deriving DecidableEq, Repr

/-- § 18: das für §§ 16 und 17 anzunehmende Ende: bei Bestimmtheit das vertragliche, bei schwebender Bedingung die längste
    vertraglich mögliche Dauer, ohne vertragliche Höchstdauer die längste nach § 3 Abs 1 mögliche (hundert Jahre ab dem
    Beginn). -/
def massgebendesEnde (beginn : Datum) : DauerAngabe → Datum
  | .bestimmt e => e
  | .bedingt (some h) => h
  | .bedingt none => Datum.plusJahre beginn 100

/-- **Satz (längste mögliche Dauer; entfaltet `dauerZulaessig`):** Bei schwebender Bedingung und ohne vertragliche Höchstdauer liegt das nach § 18
    anzunehmende Ende nicht vor dem Ende irgendeiner nach § 3 Abs 1 zulässigen Dauer. -/
theorem massgebendesEnde_hoechstes (beginn ende : Datum) (h : dauerZulaessig beginn ende = true) :
    Datum.le ende (massgebendesEnde beginn (.bedingt none)) = true := by
  simp only [dauerZulaessig, Bool.and_eq_true] at h
  exact h.2

/-- **§ 18, Beispiele:** bestimmte Dauer: das Vertragsende; schwebend mit Höchstdauer: diese; schwebend ohne: hundert Jahre. -/
theorem massgebendesEnde_beispiele :
    massgebendesEnde ⟨2027, 3, 1⟩ (.bestimmt ⟨2077, 3, 1⟩) = ⟨2077, 3, 1⟩ ∧
    massgebendesEnde ⟨2027, 3, 1⟩ (.bedingt (some ⟨2097, 3, 1⟩)) = ⟨2097, 3, 1⟩ ∧
    massgebendesEnde ⟨2027, 3, 1⟩ (.bedingt none) = ⟨2127, 3, 1⟩ := by decide

end AustrianLawLean.BauRG.Wert
