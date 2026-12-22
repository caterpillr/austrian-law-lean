import AustrianLawLean.BauRG.Bestellung

/-!
# Baurechtsgesetz: Wert des Baurechts, des belasteten Grundstücks und des Bauzinses für die Gebührenbemessung

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (RGBl. Nr. 86/1912, Gesetzesnummer `10001732`): § 15 (`NOR12023206`), § 16 (`NOR12023186`), § 17 (`NOR12023187`), § 18 (`NOR12023188`), § 19 (`NOR12023189`).
Die §§ 15 bis 19 gelten unverändert seit 15. Juni 1912. § 18 verweist auf die längste ‚nach § 3, Absatz 1‘ mögliche Dauer: Für
Baurechte, die vor dem 1. Juli 1990 bestellt wurden, sind das 80 statt 100 Jahre (`BauRG/Regime.lean`).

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

**§ 19 BauRG** (NOR12023189): „Insoweit den im Sinne des § 12 des Gesetzes vom 22. Dezember 1910, R. G. Bl. Nr. 242, und des hierzu erlassenen Statuts als gemeinnützig zu behandelnden Bauvereinigungen, welche die im § 4 desselben Gesetzes erwähnten Zwecke verfolgen, hinsichtlich der Gebühren für die Erwerbung oder Veräußerung unbeweglicher Sachen oder hinsichtlich des Gebührenäquivalents von ihrem unbeweglichen Vermögen im Wege der Gesetzgebung Begünstigungen eingeräumt werden, sind diese Begünstigungen auf die Gebühren für die Erwerbung und Weiterveräußerung des Baurechtes durch die angeführten Bauvereinigungen und auf das Gebührenäquivalent von dem Werte des solchen Bauvereinigungen zustehenden Baurechtes sinngemäß anzuwenden.“ „In Absicht auf die Anwendung der einschlägigen Bestimmungen ist das Baurecht, insolange das mit demselben belastete Grundstück unverbaut ist, einem unverbauten Grundstück, nach erfolgter Verbauung aber einem Gebäude rechtlich gleichzuachten; die näheren Vorschriften hierüber werden im Verordnungswege erlassen.“

**§ 18 BauRG** (NOR12023188): „Geht die Dauer des Baurechtes aus dem Vertrage, mit dem es eingeräumt wurde, nicht mit
Bestimmtheit hervor, aber ist diese Dauer von einer Bedingung abhängig, die im Zeitpunkte der Gebührenbemessung noch in
Schwebe ist, so ist in Absicht auf die Anwendung der Vorschriften der §§ 16 und 17 die längste nach dem Vertrag oder, in
Ermanglung einer die höchstdauer festsetzenden Vertragsbestimmung, nach § 3, Absatz 1, dieses Gesetzes mögliche Dauer
anzunehmen.“

## Rechtsprechung

Abfragen im RIS (Justiz) am 13. 12. 2026: „BauRG“ (39 Treffer, alle nach der Normenliste durchgesehen), „BauRG §3“ (7 Treffer), „BauRG §4“, „BauRG §9“.
Kein Rechtssatz nennt die §§ 15 bis 18 (alle 39 Treffer der Abfrage „BauRG“ nach ihrer Normenliste durchgesehen, Review).
VwGH am 13. 12. 2026: „BauRG §16“ und „BauRG §17“ je 0 Treffer; Volltext „Bauzins“ 4 Treffer, darunter diese zwei zur
Grunderwerbsteuer (keiner der vier nennt das BauRG in seinen Normen):

* **VwGH 82/16/0047**, 1. 7. 1982 (ECLI:AT:VWGH:1982:1982160047.X01, Rechtssatz zum GrEStG 1955): »Die Bestellung (Begründung) des Baurechtes unterliegt dem Grunde nach der Grunderwerbssteuer.« und »Die als Gegenleistung zu bewertende
  Bauzinsverpflichtung bestimmt sich demnach nach den Vorschriften des Bewertungsgesetzes aus dem Kapitalwert des
  wiederkehrenden, auf bestimmte Zeit beschränkten Bauzinses«.
* **VwGH 2005/16/0276**, 23. 2. 2006 (ECLI:AT:VWGH:2006:2005160276.X04, Rechtssatz zum GrEStG 1987): ein Bauzins von 1 Euro
  im Jahr war keine Gegenleistung für die Grunderwerbsteuer.
* **VwGH Ra 2019/16/0163**, 9. 10. 2019 (ECLI:AT:VWGH:2019:RA2019160163.L03, Dokumentnummer JWR_2019160163_20191009L02, Normen: BewG 1955 § 15 Abs 1, GGG 1984 § 26 Abs 3 Z 2; abgefragt am 14. 12. 2026): »Der Wert der Gegenleistung bei
  Einräumung eines Baurechtes für die Zeit von 30 Jahren gegen Leistung eines jährlichen Bauzinses ist mit dem 18-fachen des
  Jahreswertes des Bauzinses zu ermitteln (vgl. VwGH 26.4.2018, Ra 2018/16/0047).«

**Einordnung im geltenden Abgaben- und Gebührenrecht:** Die §§ 15 bis 18 BauRG gelten formell unverändert seit
15. Juni 1912 und knüpften an die damalige Immobiliargebühr nach dem Gebührengesetz vom 9. Februar 1850, RGBl. Nr. 50 an
(in § 16 letzter Satz ausdrücklich genannt: „die Anwendung der in den §§ 50 ff. des Gesetzes vom 9. Februar 1850,
R. G. Bl. Nr. 50, angeführten Arten der Bewertung“). In den drei heutigen Hauptregimen greifen sie nach den geprüften
Quellen nicht:

* **Grunderwerbsteuer (GrEStG 1987):** Nach § 2 Abs 2 Z 1 GrEStG 1987 (NOR12049298) gilt: „Den Grundstücken stehen
  gleich: 1. Baurechte“. Der VwGH bewertet die Bauzinsverpflichtung nach § 15 Abs 1 BewG 1955 (gedeckelt mit dem
  18-fachen der Jahresleistung, VwGH 82/16/0047), ohne § 17 BauRG (Zehn- oder Fünfzehnfaches) zu nennen.
* **Rechtsgeschäftsgebühren (GebG 1957):** Nach § 15 Abs 3 GebG 1957 (NOR40105812) gilt: „Rechtsgeschäfte, die unter
  das Erbschafts- und Schenkungssteuergesetz, Grunderwerbsteuergesetz, Kapitalverkehrsteuergesetz (I. Teil
  Gesellschaftsteuer und II. Teil Wertpapiersteuer) oder Versicherungssteuergesetz fallen, sind von der Gebührenpflicht
  ausgenommen“. Soweit Einräumung oder Übertragung des Baurechts dem GrEStG unterliegen, greifen Rechtsgeschäftsgebühren
  nach dem GebG 1957 nicht.
* **Grundbuchseintragungsgebühr (GGG 1984):** Auch bei der Gerichtsgebühr nach § 26 Abs 3 Z 2 GGG ermittelt der VwGH
  bei einer Baurechtsdauer von 30 Jahren den Wert der Gegenleistung mit dem 18-fachen des jährlichen Bauzinses nach
  § 15 Abs 1 BewG 1955 (VwGH Ra 2019/16/0163, vgl. Ra 2018/16/0047) statt mit dem Zehnfachen des § 17 Z 2 BauRG.

Das Modell rechnet daher den formell unverändert im RIS stehenden Wortlaut der §§ 16 bis 18 BauRG; ob in einem
sonstigen Randbereich noch eine Abgabe oder Gebühr an diese Vorschriften anknüpft, ist offen.

## Befunde

* **Hundertstel nach Restjahren (`wertBaurecht_beispiele`, `wert_summe`):** Bei 60 Jahren Restdauer sind 60 Hundertstel
  des Gesamtwerts Wert des Baurechts, der Rest ist der des Grundstücks; beide Werte ergeben zusammen immer den Gesamtwert
  (für jede zulässige Restdauer bis 100 Jahre).
* **Sechs Monate sind ein Jahr (`jahre_grenzen`):** 5 Monate zählen null, 6 Monate ein Jahr; 17 Monate ein, 18 Monate zwei Jahre
  (*Lesart:* Bruchteile in ganzen Monaten, ein angefangener Monat zählt nicht).
* **Je länger, desto mehr (`wertBaurecht_mono`, `wertGrundstueck_anti`):** Bei gleichem Gesamtwert nimmt der Wert des
  Baurechts mit der Restdauer nie ab, der des Grundstücks (für Restdauern bis hundert Jahre) nie zu.
* **Sprung bei fünfundvierzig Jahren (`bauzins_sprung`):** Bei gleichbleibendem Bauzins ist der veranschlagte Wert bei
  45 Jahren Restdauer das Zehnfache, bei 45 Jahren und einem Monat das Fünfzehnfache des Jahresbauzinses; an der
  Schwelle bei zehn Jahren ergeben 9 Jahre und 11 Monate die Summe der Zinsen, 10 Jahre das Zehnfache; kein Sprung nach unten: `bauzins_konstant_mono` (bei
  gleichbleibendem Bauzins und der Lesart für Z 1) zeigt, dass der Wert mit den Restmonaten nie abnimmt.
* **Jahresdurchschnitt (`durchschnitt_konstant`):** Bei gleichbleibendem Jahresbauzins ergibt der Jahresdurchschnitt über
  die Gesamtdauer genau diesen Bauzins (kein Rundungsverlust).
* **Längste mögliche Dauer (`massgebendesEnde_hoechstes`):** Hängt die Dauer von einer schwebenden Bedingung ab und
  nennt der Vertrag keine Höchstdauer, ist nach § 18 das Ende nach hundert Jahren anzunehmen; kein nicht unzulässiges Ende
  liegt danach (folgt aus der Definition von `dauerZulaessig`). Ob das Baurecht an diesem Tag selbst noch besteht, ist offen
  (Lesart zum Endtag).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026. Die geänderte Definition (`beguenstigung19Erstreckt`): 9 Mutanten, 9 gültig, 9 getötet. Die übrigen (Stand des Pakets): keine Überlebenden. `massgebendesEnde_hoechstes` hat keinen brechenden Mutanten (entfaltet `dauerZulaessig`).

## Nicht modelliert

* Die „allgemeinen Vorschriften der Gebührengesetze“ für den Gesamtwert der Liegenschaft (der Gesamtwert ist eine Eingabe in
  Cent); § 16 letzter Satz (andere Bewertungsarten nach dem Gesetz vom 9. Februar 1850, RGBl. Nr. 50), die Verordnung nach § 19 Satz 2, ob das
  Gemeinnützigkeitsgesetz von 1910 und damit § 19 heute noch eine Wirkung hat (nicht nachgeprüft), die Abgabenbemessung nach GrEStG 1987, GebG 1957 und GGG 1984 (siehe oben
  unter Rechtsprechung und Einordnung) sowie das historische Gebührenäquivalent.
* Der Bauzins in einem Zeitraum von weniger als zehn Jahren (§ 17 Z 1): Die Summe der „bedungenen Bauzinse“ ist Eingabe, das
  Gesetz sagt nichts über Teiljahre.
* Der Zeitpunkt, der „für die Bemessung der Gebühr maßgebend“ ist; die Restdauer geht in ganzen Monaten ein. Für § 17 kippt das
  die Schwellen: Eine Restdauer von 45 Jahren und zehn Tagen ist mehr als 45 Jahre (Fünfzehnfaches), als 540 ganze Monate
  eingegeben gibt das Modell das Zehnfache; angebrochene Monate sind bei § 17 nicht geregelt (§ 16 rundet, § 17 nicht).
* § 16 Satz 1 „soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet“: nicht modelliert (der Gesamtwert
  ist Eingabe, ob das Entgelt Grundlage ist, wird nicht geprüft).
* Die Rundung der Beträge: Das Gesetz regelt sie nicht. `wertBaurecht`, `durchschnitt` und die Summe in `bauzinsKonstant`
  runden auf ganze Cent ab (*Lesart*); `wertGrundstueck` zieht den abgerundeten Wert des Baurechts vom Gesamtwert ab
  (§ 16 Satz 3) und liegt dadurch bei einem Rest um weniger als einen Cent über dem genauen Anteil (100 001 Cent, 33 Jahre:
  33 000 und 67 001 Cent). Bei ungleichem Bauzins vervielfacht § 17 Z 2 und 3 den abgerundeten Durchschnitt (Abweichung
  weniger als 15 Cent).
* Wie § 18 (Dauer abhängig von einer schwebenden Bedingung) mit § 4 Abs 1 und RS0118459 (auflösende Bedingung, unbestimmter
  Endtermin laufen § 4 zuwider) zusammenpasst, ist nicht untersucht (Beobachtung, keine Spannung nach Quelle belegt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 19 BauRG | `wert_summe`, `wertBaurecht_mono`, `bauzins_konstant_mono`, `massgebendesEnde_hoechstes`, `gleichstellung19_beispiele`

namespace AustrianLawLean.BauRG.Wert

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauRG.Bestellung
open AustrianLawLean.BauRG.Regime

/-! ## § 15 -/

/-! `§ 15` ist eine Verweisung auf die allgemeinen Vorschriften der Gebührengesetze und die §§ 16 bis 19.
    @nicht-modelliert 10001732/p15/t1: reine Verweisung auf die Gebührengesetze und die §§ 16 bis 19, ohne eigene Rechenregel.
    @nicht-modelliert 10001732/p16/t1/satz4: lässt andere Bewertungsarten des Gesetzes von 1850 zu, rechnet selbst nichts. -/

/-! ## § 16: Wert des Baurechts und des belasteten Grundstücks -/

/-- § 16 Satz 2 (Mitte): Zahl der Jahre bis zum Erlöschen, Bruchteile eines Jahres ab sechs Monaten als volles Jahr, sonst
    nicht gezählt. *Lesart:* Die Restdauer geht in ganzen Monaten ein, ein angefangener Monat zählt nicht. -/
def jahreGerundet (restMonate : Nat) : Nat := (restMonate + 6) / 12

/-- § 16 Satz 2: Wert des Baurechts mit Zubehör in Cent: so viele Hundertstel des Gesamtwerts, wie die gerundete Zahl der
    Jahre beträgt (*Lesart:* abgerundet auf ganze Cent, das Gesetz regelt die Rundung nicht).
    @key 10001732/p16/t1/satz2 -/
def wertBaurecht (gesamtwert restMonate : Nat) : Nat := gesamtwert * jahreGerundet restMonate / 100

/-- § 16 Satz 1: Der Gesamtwert der Liegenschaft (nach den Gebührengesetzen, als wäre kein Baurecht darauf) ist die Ausgangsgröße,
    ‚soweit nicht das bedungene Entgelt die Grundlage der Gebührenbemessung bildet‘; dann greift die Bewertung nach § 16 nicht.
    @key 10001732/p16/t1/satz1 -/
def gesamtwertMassgeblich (entgeltIstGrundlage : Bool) (gesamtwert : Nat) : Option Nat :=
  if entgeltIstGrundlage then none else some gesamtwert

/-- § 16 Satz 3: Wert des belasteten Grundstücks: Gesamtwert abzüglich des Werts des Baurechts (in `Nat`: nie negativ; für
    Restdauern bis 100 Jahre ist der Abzug exakt, `wert_summe`).
    @key 10001732/p16/t1/satz3 -/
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
    Jahre) ergibt die Abrundung auf ganze Cent 33 000 statt 33 000,33, für das Grundstück bleiben 67 001 Cent. -/
theorem wertBaurecht_beispiele :
    wertBaurecht 30000000 720 = 18000000 ∧ wertGrundstueck 30000000 720 = 12000000 ∧
    wertBaurecht 30000000 697 = 17400000 ∧ wertBaurecht 30000000 702 = 17700000 ∧
    wertBaurecht 100001 396 = 33000 ∧ wertGrundstueck 100001 396 = 67001 := by decide

/-! ## § 17: Wert des Bauzinses -/

/-- § 17 Z 2 und 3: Wert der Bauzinse bei einer Restdauer von `restMonate` Monaten ab `restMonate ≥ 120` (zehn Jahre oder
    mehr): das Zehnfache des jährlichen Bauzinses bis einschließlich 45 Jahre (540 Monate), darüber das Fünfzehnfache.
    `jahresDurchschnitt` ist der Jahresbauzins (bei ungleicher Höhe der Durchschnitt der Gesamtdauer, `durchschnitt`). -/
def bauzinsWertLang (restMonate jahresDurchschnitt : Nat) : Nat :=
  if restMonate ≤ 540 then 10 * jahresDurchschnitt else 15 * jahresDurchschnitt

/-- § 17: Wert der Bauzinse, alle drei Fälle. `summeRest` ist die Summe der für die Restdauer bedungenen Bauzinse (Z 1,
    Eingabe), `jahresDurchschnitt` der Jahresbauzins bzw. -durchschnitt (Z 2 und 3).
    @key 10001732/p17/t1/satz1 -/
def bauzinsWert (restMonate summeRest jahresDurchschnitt : Nat) : Nat :=
  if restMonate < 120 then summeRest else bauzinsWertLang restMonate jahresDurchschnitt

/-- § 17 letzter Satz: Jahresdurchschnitt der Bauzinse über die Gesamtdauer in Jahren (`summeGesamt` in Cent).
    *Lesart:* auf ganze Cent abgerundet, das Gesetz regelt es nicht. Vorausgesetzt ist eine Gesamtdauer von mindestens einem
    Jahr (bei 0 liefert die Division 0).
    @key 10001732/p17/t1/satz2 -/
def durchschnitt (summeGesamt gesamtdauerJahre : Nat) : Nat := summeGesamt / gesamtdauerJahre

/-- **Satz (gleichbleibender Bauzins):** Der Jahresdurchschnitt über jede Gesamtdauer von mindestens einem Jahr ist der
    Jahresbauzins selbst. -/
theorem durchschnitt_konstant (z jahre : Nat) (h : 0 < jahre) : durchschnitt (z * jahre) jahre = z := by
  simp only [durchschnitt]
  exact Nat.mul_div_cancel z h

/-- **§ 17 letzter Satz, Beispiel mit Rest:** Insgesamt 10 000 € Bauzins über 30 Jahre ergeben einen Jahresdurchschnitt von 33 333 Cent
    (abgerundet); über 45 Restjahre (540 Monate) ist der Wert dann das Zehnfache, 333 330 Cent. -/
theorem durchschnitt_beispiel :
    durchschnitt 1000000 30 = 33333 ∧ bauzinsWert 540 0 (durchschnitt 1000000 30) = 333330 := by decide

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
    vertraglich mögliche Dauer, ohne vertragliche Höchstdauer die längste nach § 3 Abs 1 der Fassung `f` mögliche (hundert, vor 1990
    achtzig Jahre ab dem Beginn). Eine vertragliche Höchstdauer übernimmt die Funktion ungeprüft; dass sie § 3 Abs 1 einhält, prüft
    `Bestellung.dauerZulaessig`.
    @key 10001732/p18/t1 -/
def massgebendesEnde (f : Fassung) (beginn : Datum) : DauerAngabe → Datum
  | .bestimmt e => e
  | .bedingt (some h) => h
  | .bedingt none => Datum.plusJahre beginn (dauerGrenzen f).2

/-- § 18 im Regime der Bestellung: Ist die Fassung offen, gilt das Ende nur, wenn beide Fassungen dasselbe annehmen. -/
def massgebendesEndeRegime (r : Regime) (beginn : Datum) (a : DauerAngabe) : Option Datum :=
  match r with
  | .alt => some (massgebendesEnde .alt beginn a)
  | .neu => some (massgebendesEnde .neu beginn a)
  | .offen => if massgebendesEnde .alt beginn a = massgebendesEnde .neu beginn a then some (massgebendesEnde .neu beginn a) else none

/-- **Satz (längste mögliche Dauer; entfaltet `dauerZulaessig`):** Bei schwebender Bedingung und ohne vertragliche Höchstdauer liegt das
    nach § 18 anzunehmende Ende nicht vor dem Ende irgendeiner nach § 3 Abs 1 zulässigen Dauer derselben Fassung. -/
theorem massgebendesEnde_hoechstes (f : Fassung) (beginn ende : Datum) (h : dauerZulaessig f beginn ende ≠ .nein) :
    Datum.le ende (massgebendesEnde f beginn (.bedingt none)) = true := by
  show Datum.le ende (Datum.plusJahre beginn (dauerGrenzen f).2) = true
  cases hl : Datum.lt (Datum.plusJahre beginn (dauerGrenzen f).2) ende with
  | false =>
    simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_imp, decide_eq_false_iff_not, beq_iff_eq] at hl
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  | true =>
    refine absurd ?_ h
    have hm : erloschenDurchZeit ende (Datum.plusJahre beginn (dauerGrenzen f).2) = .nein := by
      simp [erloschenDurchZeit, hl]
    unfold dauerZulaessig
    rw [hm]
    cases Wertung.ofBool (beginn.gueltig && ende.gueltig) <;>
      cases erloschenDurchZeit ende (Datum.vortag (Datum.plusJahre beginn (dauerGrenzen f).1)) <;> rfl

/-- **§ 18, Beispiele:** bestimmte Dauer: das Vertragsende; schwebend mit Höchstdauer: diese; schwebend ohne: hundert Jahre, vor
    1990 achtzig; bei offenem Regime ist das Ende nur bei Übereinstimmung bestimmt. -/
theorem massgebendesEnde_beispiele :
    massgebendesEnde .neu ⟨2027, 3, 1⟩ (.bestimmt ⟨2077, 3, 1⟩) = ⟨2077, 3, 1⟩ ∧
    massgebendesEnde .neu ⟨2027, 3, 1⟩ (.bedingt (some ⟨2097, 3, 1⟩)) = ⟨2097, 3, 1⟩ ∧
    massgebendesEnde .neu ⟨2027, 3, 1⟩ (.bedingt none) = ⟨2127, 3, 1⟩ ∧
    massgebendesEnde .alt ⟨1975, 3, 1⟩ (.bedingt none) = ⟨2055, 3, 1⟩ ∧
    massgebendesEndeRegime .alt ⟨1975, 3, 1⟩ (.bedingt none) = some ⟨2055, 3, 1⟩ ∧
    massgebendesEndeRegime .neu ⟨1975, 3, 1⟩ (.bedingt none) = some ⟨2075, 3, 1⟩ ∧
    massgebendesEndeRegime .offen ⟨1975, 3, 1⟩ (.bedingt none) = none ∧
    massgebendesEndeRegime .offen ⟨1975, 3, 1⟩ (.bestimmt ⟨2025, 3, 1⟩) = some ⟨2025, 3, 1⟩ := by decide

/-- **§ 16 Satz 1:** Nur wenn das Entgelt nicht die Grundlage ist, zählt der Gesamtwert. -/
theorem gesamtwert_beispiele :
    gesamtwertMassgeblich false 100 = some 100 ∧ gesamtwertMassgeblich true 100 = none := by decide

/-! ## § 19: Begünstigungen gemeinnütziger Bauvereinigungen -/

/-- Vorgang, auf den § 19 Satz 1 die Begünstigungen erstreckt, oder ein anderer. -/
inductive Vorgang19 where
  | erwerbBaurecht
  | weiterveraeusserungBaurecht
  | gebuehrenaequivalent
  | sonstiger
  deriving DecidableEq, Repr

/-- § 19 Satz 1: Erstreckt sich eine Begünstigung auf den Vorgang? `ja`, wenn einer gemeinnützigen Bauvereinigung (im Sinn des
    Gesetzes von 1910) im Gesetzgebungsweg eine Begünstigung eingeräumt ist (`eingeraeumt`) und es um Erwerb oder Weiterveräußerung
    des Baurechts oder um das Gebührenäquivalent geht; sonst sagt § 19 nichts (`offen`, kein Umkehrschluss).
    @key 10001732/p19/t1/satz1 -/
def beguenstigung19Erstreckt (gemeinnuetzig eingeraeumt : Bool) (vorgang : Vorgang19) : Wertung :=
  if gemeinnuetzig && eingeraeumt && vorgang != .sonstiger then .ja else .offen

/-- Gebäude oder unverbautes Grundstück. -/
inductive Gleichstellung19 where
  | unverbautesGrundstueck
  | gebaeude
  deriving DecidableEq, Repr

/-- § 19 Satz 2: Für die einschlägigen Bestimmungen gilt das Baurecht bis zur Verbauung als unverbautes Grundstück, danach als
    Gebäude.
    @key 10001732/p19/t1/satz2 -/
def gleichstellung19 (verbaut : Bool) : Gleichstellung19 :=
  if verbaut then .gebaeude else .unverbautesGrundstueck

/-- **§ 19, Beispiele:** beide Zustände, jeder Vorgang und jede Voraussetzung. -/
theorem gleichstellung19_beispiele :
    gleichstellung19 false = .unverbautesGrundstueck ∧ gleichstellung19 true = .gebaeude ∧
    beguenstigung19Erstreckt true true .erwerbBaurecht = .ja ∧
    beguenstigung19Erstreckt true true .weiterveraeusserungBaurecht = .ja ∧
    beguenstigung19Erstreckt true true .gebuehrenaequivalent = .ja ∧ beguenstigung19Erstreckt true true .sonstiger = .offen ∧
    beguenstigung19Erstreckt false true .erwerbBaurecht = .offen ∧
    beguenstigung19Erstreckt true false .erwerbBaurecht = .offen := by decide

end AustrianLawLean.BauRG.Wert
