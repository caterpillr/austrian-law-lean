import AustrianLawLean.Grundlagen.Wertung

/-!
# Straferkenntnis, Einstellung, Zustellung und Strafverfügung (§§ 44a, 44b, 45, 46, 48 VStG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 44a (`NOR12063130`),
§ 44b (`NOR40205670`), § 45 (`NOR40147732`), § 46 (`NOR40205645`), § 48 (`NOR40280809`).

Ab wann die Regeln gelten: § 44a gilt seit langem; § 44b und § 46 Abs 1a und 2 in der Fassung BGBl. I Nr. 57/2018,
§ 45 Abs 1 in der Fassung BGBl. I Nr. 33/2013 (seit 1. Juli 2013, § 69 Abs 19 Z 3). Für ältere Sachverhalte sagt dieses
Modul nichts.

Zitate:
* **§ 44a VStG:**
  * § 44a Satz 1: „Der Spruch hat, wenn er nicht auf Einstellung lautet, zu enthalten:“
  * § 44a Z 1: „die als erwiesen angenommene Tat;“
  * § 44a Z 2: „die Verwaltungsvorschrift, die durch die Tat verletzt worden ist;“
  * § 44a Z 3: „die verhängte Strafe und die angewendete Gesetzesbestimmung;“
  * § 44a Z 4: „den etwaigen Ausspruch über privatrechtliche Ansprüche;“
  * § 44a Z 5: „im Fall eines Straferkenntnisses die Entscheidung über die Kosten.“
* **§ 44b VStG:**
  * § 44b Abs 1: „Jedes Straferkenntnis hat eine Belehrung über das Recht des Beschuldigten, im Verfahren vor dem Verwaltungsgericht einen Verfahrenshilfeverteidiger zu erhalten (§ 40 des Verwaltungsgerichtsverfahrensgesetzes – VwGVG, BGBl. I Nr. 33/2013), zu enthalten.“
  * § 44b Abs 2 Satz 1: „Abs. 1 ist nicht auf Verwaltungsübertretungen anzuwenden,“
  * § 44b Abs 2 Z 1: „die mit einer Geldstrafe von bis zu 7 500 Euro und keiner Freiheitsstrafe bedroht sind oder“
  * § 44b Abs 2 Z 2: „für die bereits ein Verfahren nach den Bestimmungen des 4. Abschnittes durchgeführt worden ist.“
* **§ 45 VStG:**
  * § 45 Abs 1 Satz 1: „Die Behörde hat von der Einleitung oder Fortführung eines Strafverfahrens abzusehen und die Einstellung zu verfügen, wenn“
  * § 45 Abs 1 Z 1: „die dem Beschuldigten zur Last gelegte Tat nicht erwiesen werden kann oder keine Verwaltungsübertretung bildet;“
  * § 45 Abs 1 Z 2: „der Beschuldigte die ihm zur Last gelegte Verwaltungsübertretung nicht begangen hat oder Umstände vorliegen, die die Strafbarkeit aufheben oder ausschließen;“
  * § 45 Abs 1 Z 3: „Umstände vorliegen, die die Verfolgung ausschließen;“
  * § 45 Abs 1 Z 4: „die Bedeutung des strafrechtlich geschützten Rechtsgutes und die Intensität seiner Beeinträchtigung durch die Tat und das Verschulden des Beschuldigten gering sind;“
  * § 45 Abs 1 Z 5: „die Strafverfolgung nicht möglich ist;“
  * § 45 Abs 1 Z 6: „die Strafverfolgung einen Aufwand verursachen würde, der gemessen an der Bedeutung des strafrechtlich geschützten Rechtsgutes und der Intensität seiner Beeinträchtigung durch die Tat unverhältnismäßig wäre.“
  * § 45 Abs 1 Schlussteil: „Anstatt die Einstellung zu verfügen, kann die Behörde dem Beschuldigten im Fall der Z 4 unter Hinweis auf die Rechtswidrigkeit seines Verhaltens mit Bescheid eine Ermahnung erteilen, wenn dies geboten erscheint, um ihn von der Begehung strafbarer Handlungen gleicher Art abzuhalten.“
  * § 45 Abs 2 Satz 1: „Wird die Einstellung verfügt, so genügt ein Aktenvermerk mit Begründung, es sei denn, daß einer Partei gegen die Einstellung Beschwerde beim Verwaltungsgericht zusteht oder die Erlassung eines Bescheides aus anderen Gründen notwendig ist.“
  * § 45 Abs 2 Satz 2: „Die Einstellung ist, soweit sie nicht bescheidmäßig erfolgt, dem Beschuldigten mitzuteilen, wenn er nach dem Inhalt der Akten von dem gegen ihn gerichteten Verdacht wußte.“
* **§ 46 VStG:**
  * § 46 Abs 1 Satz 1: „Den Parteien, denen gegen den Bescheid Beschwerde beim Verwaltungsgericht zusteht, ist von Amts wegen eine Ausfertigung des Bescheides zuzustellen, wenn ihnen der Bescheid nicht mündlich verkündet worden ist.“
  * § 46 Abs 1 Satz 2: „Sonst ist eine schriftliche Ausfertigung nur auf Verlangen einer Partei zuzustellen.“
  * § 46 Abs 1a Satz 1: „Ist der Beschuldigte der deutschen Sprache nicht hinreichend kundig, so ist dem Straferkenntnis eine Übersetzung in einer für den Beschuldigten verständlichen Sprache anzuschließen.“
  * § 46 Abs 1a Satz 2: „Sofern dies einem fairen Verfahren nicht entgegensteht, kann die Übersetzung durch auszugsweise Darstellung des wesentlichen Inhalts ersetzt werden.“
  * § 46 Abs 1a Satz 3: „Die Pflicht zur Übersetzung des Straferkenntnisses ist nicht auf Verwaltungsübertretungen anzuwenden, die mit einer Geldstrafe von bis zu 7 500 Euro und keiner Freiheitsstrafe bedroht sind oder wegen denen bereits ein Verfahren nach den Bestimmungen des 4. Abschnittes durchgeführt worden ist.“
  * § 46 Abs 2: „Die schriftliche Ausfertigung des Bescheides hat die Bezeichnung der Behörde, den Vornamen und den Familiennamen sowie den Wohnort der Parteien, den Spruch, die Begründung, die Rechtsmittelbelehrung, die Belehrung über das Recht auf Beigabe eines Verfahrenshilfeverteidigers im Verfahren vor dem Verwaltungsgericht gemäß § 44b und das Datum des Bescheides zu enthalten.“
  * § 46 Abs 3: „Wird über einen Soldaten eine Strafe verhängt, so ist davon dem Disziplinarvorgesetzten Mitteilung zu machen.“
* **§ 48 VStG:**
  * § 48 Satz 1: „In der Strafverfügung müssen angegeben sein:“
  * § 48 Z 1: „die Behörde, die die Strafverfügung erlässt;“
  * § 48 Z 2: „der Vorname und der Familienname sowie der Wohnort des Beschuldigten;“
  * § 48 Z 3: „die Tat, die als erwiesen angenommen ist, ferner die Zeit und der Ort ihrer Begehung;“
  * § 48 Z 4: „die Verwaltungsvorschrift, die durch die Tat verletzt worden ist;“
  * § 48 Z 5: „die verhängte Strafe und die angewendete Gesetzesbestimmung;“
  * § 48 Z 6: „allenfalls der Ausspruch über die vom Beschuldigten zu ersetzenden Kosten (§ 64 Abs. 3);“
  * § 48 Z 7: „die Belehrung über den Einspruch (§ 49).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Befund:** Liegt ein Einstellungsgrund vor, muss die Behörde einstellen; nur im Fall der Geringfügigkeit darf sie
stattdessen ermahnen (`ermahnung_statt_einstellung`). Bis 7 500 Euro ohne Freiheitsstrafe entfällt die Belehrung über
den Verfahrenshilfeverteidiger (`verfahrenshilfe_grenze_7500`).

## Rechtsprechung

Abfragen am 26. Dezember 2026, je die ersten zehn Treffer: VwGH zu „VStG §44a“ (5249 Treffer), „VStG §45 Abs1“ (436),
„VStG §45 Abs1 Z4“ mit Suchworten, „VStG §45 Abs1 Z6“ (1), „VStG §46“ (67), „VStG §46 Abs1a“ (2), „VStG §48“ (37).
OGH: unter den Normen dieser Paragraphen keine Treffer. LVwG: zu § 45 Abs 1 nur die Trefferliste gesehen (1226 Treffer),
nicht gelesen. VfGH zu diesen Paragraphen nicht abgefragt.

* **VwGH Ra 2017/11/0301 (13. 12. 2018, Stammrechtssatz):** `ECLI:AT:VWGH:2026:RA2024040436.L06`: »so präzise zu sein, dass der Beschuldigte seine Verteidigungsrechte wahren kann und er nicht der Gefahr einer Doppelbestrafung ausgesetzt ist« (Wiedergabe im Beschluss Ra 2024/04/0436).
* **VwGH Ra 2021/03/0328 (verstärkter Senat, 27. 6. 2022, Fundstelle zu Z 2 und 3):** `ECLI:AT:VWGH:2022:RA2021030328.L00`: Die Fundstelle der letzten Novelle muss nicht jedenfalls im Spruch stehen; maßgeblich ist, dass der Beschuldigte sich verteidigen kann, keine Doppelbestrafung droht und die Strafnorm prüfbar ist (Wiedergabe, ohne Zitat).
* **VwGH Ra 2025/07/0290:** `ECLI:AT:VWGH:2026:RA2025070290.L01`: Die Tat ist bereits im Spruch zu umschreiben, »und nicht erst in der Begründung«.
* **VwGH Ra 2025/07/0310:** `ECLI:AT:VWGH:2026:RA2025070310.L01`: Ungenauigkeiten schaden auch bei Z 2 und 3 nicht, »wenn dadurch keine Beeinträchtigung der Verteidigungsrechte des Beschuldigten und keine Gefahr der Doppelbestrafung bewirkt werden«. So rechnet `konkretisierungGenuegt`.
* **VwGH Ra 2025/06/0091:** `ECLI:AT:VWGH:2026:RA2025060091.L02`: »Bei einem Dauerdelikt ist es zur Feststellung der Identität der Tat erforderlich, Anfang und Ende des strafbaren Verhaltens im Spruch anzuführen«.
* **VwGH Ra 2018/03/0098 (kumulative Voraussetzungen der Z 4):** `ECLI:AT:VWGH:2018:RA2018030098.L01`: »Die Anwendung des § 45 Abs. 1 Z 4 VStG setzt voraus, dass die dort genannten Umstände kumulativ vorliegen«.
* **VwGH Ra 2015/02/0167:** `ECLI:AT:VWGH:2015:RA2015020167.L01`: Die Ermahnung »liegt im Ermessen der Behörde«.
* **VwGH Ra 2025/06/0122 (Mautprellerei, § 20 BStMG):** `ECLI:AT:VWGH:2025:RA2025060122.L01`: »kommt eine Einstellung des Strafverfahrens oder eine Ermahnung nicht in Frage«; die Bedeutung des Rechtsguts ist dort nicht gering.
* **VwGH Ra 2024/16/0045 (Behindertenparkplatz):** `ECLI:AT:VWGH:2026:RA2024160045.L01`: Die Bedeutung der Mobilität stark Gehbehinderter durch bevorzugte Parkmöglichkeiten »kann nicht als gering angesehen werden«.
* **VwGH Ra 2016/02/0065 (Z 6, Bauarbeitenkoordination):** `ECLI:AT:VWGH:2016:RA2016020065.L02`: Sicherheit und Gesundheit der Arbeitnehmer sind nicht »von vorneherein als geringfügig« einzustufen.
* **VwGH Ra 2021/17/0033 (Übersetzung):** `ECLI:AT:VWGH:2024:RA2021170033.L01`: Der Wortlaut des § 46 Abs 1a wird wiedergegeben; ob die Ausnahmen greifen, prüft die Behörde. Nicht gesondert modelliert.
* **VwGH Ra 2025/01/0061:** `ECLI:AT:VWGH:2026:RA2025010061.L07`: Er nennt die Grenze von 7 500 Euro ohne Freiheitsstrafe und das abgekürzte Verfahren zu § 36a (mit Blick auf § 46 Abs 1a); laut Rechtssatz stammt die Grenze dort aus den Materialien (RV 193 BlgNR 26. GP), nicht aus dem Wortlaut.

Zu § 44b, § 46 Abs 2 und 3 und § 48 wurde in den gelesenen Treffern nichts Weiteres ausgewertet; die Treffer zu § 48
(Liste) wurden nicht im Wortlaut gelesen.

## Annahmen

* Die Zählung der „Geldstrafe von bis zu 7 500 Euro“ ist die Obergrenze des Strafrahmens in Cent; genau 7 500 Euro
  gehört dazu.
* § 45 Abs 1 Schlussteil: Die Ermahnung setzt voraus, dass die Tat festgestellt ist (sie weist ‚auf die
  Rechtswidrigkeit seines Verhaltens‘ hin). Ist Z 1 oder Z 2 erfüllt, gibt es keine Ermahnung. Trifft Z 4 mit Z 3 oder Z 5
  zusammen, sagt der Text nicht, ob die Ermahnung möglich bleibt: `offen`.

## Nicht modelliert

* Die Ermessensentscheidung selbst: ob die Behörde ermahnt, ob etwas „geboten erscheint“, ob Rechtsgut und Verschulden
  gering sind. Das sind Wertungen als Eingaben.
* Die Folgen eines Mangels im Spruch oder in der Ausfertigung (Aufhebung, Berichtigung nach § 62 Abs 4 AVG) und die
  Verfolgungsverjährung durch untaugliche Verfolgungshandlungen (`VStG/Verjaehrung.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44a, 44b, 45, 46, 48 VStG, VwGH zu Spruch und Ermahnung | `einstellung_gruende_beispiele`, `ermahnung_statt_einstellung`, `ermahnung_nur_bei_festgestellter_tat`, `uebersetzung_ausnahme`, `verfahrenshilfe_grenze_7500`

namespace AustrianLawLean.VStG.SpruchEinstellung44a

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Der Spruch (§ 44a) -/

/-- Was ein Spruch enthalten kann (§ 44a Z 1 bis 5). -/
inductive SpruchTeil where
  | tat
  | verletzteVorschrift
  | strafeUndStrafnorm
  | privatrechtlicheAnsprueche
  | kosten
  deriving DecidableEq, Repr

/-- § 44a: Pflichtteile eines Spruchs, der nicht auf Einstellung lautet (`einstellung = true`: `none`, der Text nennt
    für die Einstellung keinen Inhalt). Der Ausspruch über privatrechtliche Ansprüche ist nur ‚etwaig‘, die Kosten
    nur bei einem Straferkenntnis.
    @key 10005770/p44a/t1
    @key 10005770/p44a/z1
    @key 10005770/p44a/z2
    @key 10005770/p44a/z3
    @key 10005770/p44a/z4
    @key 10005770/p44a/z5 -/
def spruchPflichtteile (einstellung straferkenntnis anspruchEntschieden : Bool) : Option (List SpruchTeil) :=
  if einstellung then none
  else some ([.tat, .verletzteVorschrift, .strafeUndStrafnorm]
    ++ (if anspruchEntschieden then [.privatrechtlicheAnsprueche] else [])
    ++ (if straferkenntnis then [.kosten] else []))

/-- Fehlt ein Pflichtteil? `none`: Einstellung, § 44a verlangt nichts. -/
def spruchVollstaendig (einstellung straferkenntnis anspruchEntschieden : Bool) (enthalten : List SpruchTeil) :
    Option Bool :=
  (spruchPflichtteile einstellung straferkenntnis anspruchEntschieden).map (·.all enthalten.contains)

/-- Beispiele: Straferkenntnis ohne Kostenausspruch ist unvollständig, eine Strafverfügung ohne ihn nicht; ein
    Privatanspruch muss genannt sein, wenn er entschieden wird. -/
theorem spruch_beispiele :
    spruchPflichtteile false true true =
      some [.tat, .verletzteVorschrift, .strafeUndStrafnorm, .privatrechtlicheAnsprueche, .kosten] ∧
    spruchVollstaendig false true false [.tat, .verletzteVorschrift, .strafeUndStrafnorm] = some false ∧
    spruchVollstaendig false true false [.tat, .verletzteVorschrift, .strafeUndStrafnorm, .kosten] = some true ∧
    spruchVollstaendig false false false [.tat, .verletzteVorschrift, .strafeUndStrafnorm] = some true ∧
    spruchVollstaendig false false true [.tat, .verletzteVorschrift, .strafeUndStrafnorm] = some false ∧
    spruchVollstaendig false false false [.tat, .strafeUndStrafnorm] = some false ∧
    spruchVollstaendig true true false [] = none := by
  decide

/-- VwGH Ra 2017/11/0301 und Ra 2025/07/0310 (`ECLI:AT:VWGH:2026:RA2025070310.L01`): Eine Konkretisierung genügt, wenn der Beschuldigte seine
    Verteidigungsrechte wahren kann und er nicht der Gefahr einer Doppelbestrafung ausgesetzt ist. Beides sind
    Wertungen. -/
def konkretisierungGenuegt (verteidigungGewahrt keineDoppelbestrafungsGefahr : Wertung) : Wertung :=
  Wertung.und verteidigungGewahrt keineDoppelbestrafungsGefahr

/-- VwGH Ra 2025/06/0091: Bei einem Dauerdelikt müssen Anfang und Ende im Spruch stehen; sonst reicht ein Zeitpunkt
    (dazu sagt der Rechtssatz nichts: `none`). -/
def dauerdeliktZeitraumAngegeben (dauerdelikt anfangGenannt endeGenannt : Bool) : Option Bool :=
  if dauerdelikt then some (anfangGenannt && endeGenannt) else none

/-- Beispiele: Beim Dauerdelikt genügt nur der Anfang nicht; ist eine der beiden Fragen verneint, ist die
    Konkretisierung nicht genug, auch wenn die andere offen ist. -/
theorem konkretisierung_beispiele :
    konkretisierungGenuegt .ja .ja = .ja ∧ konkretisierungGenuegt .nein .offen = .nein ∧
    konkretisierungGenuegt .offen .nein = .nein ∧ konkretisierungGenuegt .ja .offen = .offen ∧
    dauerdeliktZeitraumAngegeben true true false = some false ∧ dauerdeliktZeitraumAngegeben true true true = some true ∧
    dauerdeliktZeitraumAngegeben false false false = none := by
  decide

/-! ## Belehrung über den Verfahrenshilfeverteidiger (§ 44b) -/

/-- § 44b Abs 1 und 2: Muss das Straferkenntnis über den Verfahrenshilfeverteidiger belehren? Ausgenommen sind
    Übertretungen, deren Geldstrafe höchstens 7 500 Euro beträgt und die keine Freiheitsstrafe kennen, und solche, für
    die schon ein abgekürztes Verfahren (§§ 47 bis 50) geführt wurde.
    @key 10005770/p44b/abs1
    @key 10005770/p44b/abs2/satz1
    @key 10005770/p44b/abs2/z1
    @key 10005770/p44b/abs2/z2 -/
def verfahrenshilfeBelehrungNoetig (geldstrafeHoechstCent : Nat) (freiheitsstrafeBedroht abgekuerztDurchgefuehrt : Bool) :
    Bool :=
  !((decide (geldstrafeHoechstCent ≤ 750000) && !freiheitsstrafeBedroht) || abgekuerztDurchgefuehrt)

/-- **Satz (Grenze beidseitig):** Bei genau 7 500 Euro ohne Freiheitsstrafe entfällt die Belehrung, einen Cent darüber
    nicht; eine Freiheitsstrafe im Strafrahmen verlangt sie auch bei kleiner Geldstrafe; nach einem abgekürzten
    Verfahren entfällt sie immer. -/
theorem verfahrenshilfe_grenze_7500 :
    verfahrenshilfeBelehrungNoetig 750000 false false = false ∧ verfahrenshilfeBelehrungNoetig 750001 false false = true ∧
    verfahrenshilfeBelehrungNoetig 10000 true false = true ∧ verfahrenshilfeBelehrungNoetig 2000000 true true = false ∧
    verfahrenshilfeBelehrungNoetig 750001 false true = false := by
  decide

/-! ## Einstellung und Ermahnung (§ 45) -/

/-- Die Merkmale des § 45 Abs 1, je als Wertung. -/
structure Einstellungslage where
  /-- Z 1: Die Tat kann nicht erwiesen werden. -/
  nichtErweisbar : Wertung
  /-- Z 1: Die Tat bildet keine Verwaltungsübertretung. -/
  keineUebertretung : Wertung
  /-- Z 2: Der Beschuldigte hat die Übertretung nicht begangen. -/
  nichtBegangen : Wertung
  /-- Z 2: Umstände heben die Strafbarkeit auf oder schließen sie aus. -/
  strafbarkeitAusgeschlossen : Wertung
  /-- Z 3: Umstände schließen die Verfolgung aus. -/
  verfolgungAusgeschlossen : Wertung
  /-- Z 4: Bedeutung des Rechtsgutes gering. -/
  rechtsgutGering : Wertung
  /-- Z 4: Intensität der Beeinträchtigung gering. -/
  intensitaetGering : Wertung
  /-- Z 4: Verschulden gering. -/
  verschuldenGering : Wertung
  /-- Z 5: Die Strafverfolgung ist nicht möglich. -/
  verfolgungUnmoeglich : Wertung
  /-- Z 6: Der Aufwand wäre unverhältnismäßig. -/
  aufwandUnverhaeltnismaessig : Wertung

/-- § 45 Abs 1 Z 1: nicht erweisbar oder keine Übertretung.
    @key 10005770/p45/abs1/z1 -/
def z1 (l : Einstellungslage) : Wertung := Wertung.oder l.nichtErweisbar l.keineUebertretung

/-- § 45 Abs 1 Z 2: nicht begangen oder Strafbarkeit aufgehoben oder ausgeschlossen.
    @key 10005770/p45/abs1/z2 -/
def z2 (l : Einstellungslage) : Wertung := Wertung.oder l.nichtBegangen l.strafbarkeitAusgeschlossen

/-- § 45 Abs 1 Z 4: alle drei Umstände (VwGH Ra 2018/03/0098: kumulativ).
    @key 10005770/p45/abs1/z4 -/
def z4 (l : Einstellungslage) : Wertung :=
  Wertung.und l.rechtsgutGering (Wertung.und l.intensitaetGering l.verschuldenGering)

/-- § 45 Abs 1 Satz 1 und Z 1 bis 6: Liegt ein Einstellungsgrund vor? Jede Ziffer genügt für sich. Ob die Einstellung
    geschuldet ist, sagt `einstellungGeschuldet`.
    @key 10005770/p45/abs1/satz1
    @key 10005770/p45/abs1/z3
    @key 10005770/p45/abs1/z5
    @key 10005770/p45/abs1/z6 -/
def einstellungsgrund (l : Einstellungslage) : Wertung :=
  Wertung.oder (z1 l) (Wertung.oder (z2 l) (Wertung.oder l.verfolgungAusgeschlossen
    (Wertung.oder (z4 l) (Wertung.oder l.verfolgungUnmoeglich l.aufwandUnverhaeltnismaessig))))

/-- § 45 Abs 1 Schlussteil: Darf die Behörde statt der Einstellung eine Ermahnung erteilen? Nur im Fall der Z 4 und
    wenn das geboten erscheint; Z 1 und Z 2 schließen sie aus (die Ermahnung weist auf die Rechtswidrigkeit hin).
    Trifft Z 4 mit Z 3 oder Z 5 zusammen, ist offen, ob sie zulässig bleibt. `ja` heißt: erlaubt (Ermessen), nicht
    geschuldet.
    @key 10005770/p45/abs1/s1 -/
def ermahnungErlaubt (l : Einstellungslage) (geboten : Wertung) : Wertung :=
  let kern := Wertung.und (z4 l) geboten
  let tatFehlt := Wertung.oder (z1 l) (z2 l)
  let andererAusschluss := Wertung.oder l.verfolgungAusgeschlossen l.verfolgungUnmoeglich
  match kern, tatFehlt, andererAusschluss with
  | .nein, _, _ => .nein
  | _, .ja, _ => .nein
  | .ja, .nein, .nein => .ja
  | _, _, _ => .offen

/-- § 45 Abs 1: Muss die Behörde einstellen? Ja bei einem Einstellungsgrund, außer sie darf statt dessen ermahnen.
    @key 10005770/p45/abs1/satz1 -/
def einstellungGeschuldet (l : Einstellungslage) (geboten : Wertung) : Wertung :=
  Wertung.und (einstellungsgrund l) (Wertung.nicht (ermahnungErlaubt l geboten))

/-- **Satz:** Wo die Ermahnung erlaubt ist, ist die Einstellung nicht geschuldet. -/
theorem ermahnung_statt_einstellung (l : Einstellungslage) (g : Wertung) (h : ermahnungErlaubt l g = .ja) :
    einstellungGeschuldet l g = .nein := by
  unfold einstellungGeschuldet
  rw [h]
  cases einstellungsgrund l <;> rfl

/-- Eine Lage, in der nichts feststeht und nichts vorliegt. -/
def beispielLage : Einstellungslage where
  nichtErweisbar := .nein
  keineUebertretung := .nein
  nichtBegangen := .nein
  strafbarkeitAusgeschlossen := .nein
  verfolgungAusgeschlossen := .nein
  rechtsgutGering := .nein
  intensitaetGering := .nein
  verschuldenGering := .nein
  verfolgungUnmoeglich := .nein
  aufwandUnverhaeltnismaessig := .nein

/-- Beispiele zu allen sechs Ziffern: Jede genügt für sich; Z 4 braucht alle drei Merkmale; ohne Grund wird nicht
    eingestellt. -/
theorem einstellung_gruende_beispiele :
    einstellungsgrund beispielLage = .nein ∧
    einstellungsgrund { beispielLage with nichtErweisbar := .ja } = .ja ∧
    einstellungsgrund { beispielLage with keineUebertretung := .ja } = .ja ∧
    einstellungsgrund { beispielLage with nichtBegangen := .ja } = .ja ∧
    einstellungsgrund { beispielLage with strafbarkeitAusgeschlossen := .ja } = .ja ∧
    einstellungsgrund { beispielLage with verfolgungAusgeschlossen := .ja } = .ja ∧
    einstellungsgrund { beispielLage with rechtsgutGering := .ja, intensitaetGering := .ja, verschuldenGering := .ja } = .ja ∧
    einstellungsgrund { beispielLage with rechtsgutGering := .ja, intensitaetGering := .ja } = .nein ∧
    einstellungsgrund { beispielLage with verschuldenGering := .ja, intensitaetGering := .ja, rechtsgutGering := .offen } = .offen ∧
    einstellungsgrund { beispielLage with verfolgungUnmoeglich := .ja } = .ja ∧
    einstellungsgrund { beispielLage with aufwandUnverhaeltnismaessig := .ja } = .ja ∧
    einstellungsgrund { beispielLage with aufwandUnverhaeltnismaessig := .offen } = .offen := by
  decide

/-- **Satz:** Die Ermahnung gibt es nur, wo auch eingestellt werden müsste, und nie ohne festgestellte Tat: Ist Z 1
    oder Z 2 erfüllt, ist sie ausgeschlossen; ohne Z 4 sowieso. -/
theorem ermahnung_nur_bei_festgestellter_tat (l : Einstellungslage) (g : Wertung) (h : ermahnungErlaubt l g = .ja) :
    z4 l = .ja ∧ g = .ja ∧ z1 l = .nein ∧ z2 l = .nein ∧ einstellungsgrund l = .ja := by
  unfold ermahnungErlaubt at h
  generalize h4 : z4 l = v4 at h ⊢
  generalize h1 : z1 l = v1 at h ⊢
  generalize h2 : z2 l = v2 at h ⊢
  have he : einstellungsgrund l = Wertung.oder v1 (Wertung.oder v2 (Wertung.oder l.verfolgungAusgeschlossen
      (Wertung.oder v4 (Wertung.oder l.verfolgungUnmoeglich l.aufwandUnverhaeltnismaessig)))) := by
    simp [einstellungsgrund, h1, h2, h4]
  rw [he]
  revert h
  cases v4 <;> cases g <;> cases v1 <;> cases v2 <;> cases l.verfolgungAusgeschlossen <;>
    cases l.verfolgungUnmoeglich <;> cases l.aufwandUnverhaeltnismaessig <;> simp [Wertung.oder, Wertung.und]

/-- Beispiele zur Ermahnung: alle Z-4-Merkmale und geboten: erlaubt; nicht geboten: nicht; bei Zusammentreffen mit
    Z 3 offen; ohne Tat ausgeschlossen. -/
theorem ermahnung45_beispiele :
    ermahnungErlaubt { beispielLage with rechtsgutGering := .ja, intensitaetGering := .ja, verschuldenGering := .ja } .ja = .ja ∧
    ermahnungErlaubt { beispielLage with rechtsgutGering := .ja, intensitaetGering := .ja, verschuldenGering := .ja } .nein = .nein ∧
    ermahnungErlaubt { beispielLage with rechtsgutGering := .ja, intensitaetGering := .ja, verschuldenGering := .ja, verfolgungAusgeschlossen := .ja } .ja = .offen ∧
    ermahnungErlaubt { beispielLage with rechtsgutGering := .ja, intensitaetGering := .ja, verschuldenGering := .ja, nichtBegangen := .ja } .ja = .nein ∧
    ermahnungErlaubt beispielLage .ja = .nein := by
  decide

/-- § 45 Abs 2 Satz 1: Genügt für die Einstellung ein Aktenvermerk mit Begründung? Nicht, wenn eine Partei Beschwerde
    erheben kann oder ein Bescheid aus anderen Gründen nötig ist.
    @key 10005770/p45/abs2/satz1 -/
def aktenvermerkGenuegt (parteiHatBeschwerde bescheidSonstNoetig : Bool) : Bool :=
  !(parteiHatBeschwerde || bescheidSonstNoetig)

/-- § 45 Abs 2 Satz 2: Muss die Einstellung dem Beschuldigten mitgeteilt werden? Ja, wenn sie nicht durch Bescheid
    erfolgt und er nach dem Akteninhalt vom Verdacht wusste; sonst sagt der Satz nichts (`none`).
    @key 10005770/p45/abs2/satz2 -/
def einstellungMitzuteilen (bescheid wusste : Bool) : Option Bool :=
  if !bescheid && wusste then some true else none

/-- Beispiele zur Form und Mitteilung. -/
theorem einstellung_form_beispiele :
    aktenvermerkGenuegt false false = true ∧ aktenvermerkGenuegt true false = false ∧
    aktenvermerkGenuegt false true = false ∧ einstellungMitzuteilen false true = some true ∧
    einstellungMitzuteilen false false = none ∧ einstellungMitzuteilen true true = none := by
  decide

/-! ## Zustellung des Bescheides (§ 46) -/

/-- Wie eine Ausfertigung zuzustellen ist. -/
inductive Zustellpflicht where
  | vonAmtsWegen
  | nurAufVerlangen
  deriving DecidableEq, Repr

/-- § 46 Abs 1: Wer beschwerdeberechtigt ist und den Bescheid nicht mündlich verkündet bekam, erhält ihn von Amts
    wegen; sonst nur auf Verlangen.
    @key 10005770/p46/abs1/satz1
    @key 10005770/p46/abs1/satz2 -/
def zustellpflicht (beschwerdeberechtigt verkuendet : Bool) : Zustellpflicht :=
  if beschwerdeberechtigt && !verkuendet then .vonAmtsWegen else .nurAufVerlangen

/-- Beispiele: alle Lagen. -/
theorem zustellpflicht_beispiele :
    zustellpflicht true false = .vonAmtsWegen ∧ zustellpflicht true true = .nurAufVerlangen ∧
    zustellpflicht false false = .nurAufVerlangen ∧ zustellpflicht false true = .nurAufVerlangen := by
  decide

/-- Die Übersetzungspflicht. -/
inductive Uebersetzung where
  /-- Keine Pflicht (Ausnahme oder ausreichende Deutschkenntnis). -/
  | keine
  /-- Volle Übersetzung nötig (die Auszüge stünden einem fairen Verfahren entgegen). -/
  | volle
  /-- Übersetzung nötig; auszugsweise Darstellung des wesentlichen Inhalts genügt. -/
  | auszugsweiseGenuegt
  /-- Übersetzung nötig; ob ein Auszug genügt, ist offen. -/
  | pflichtUmfangOffen
  /-- Offen (Sprachkenntnis nicht geklärt). -/
  | offen
  deriving DecidableEq, Repr

/-- § 46 Abs 1a: Übersetzung des Straferkenntnisses. Die Ausnahme des Satzes 3 (Geldstrafe bis 7 500 Euro ohne
    Freiheitsstrafe oder abgekürztes Verfahren) steht vor der Sprachfrage.
    @key 10005770/p46/abs1a/satz1
    @key 10005770/p46/abs1a/satz2
    @key 10005770/p46/abs1a/satz3 -/
def uebersetzung (geldstrafeHoechstCent : Nat) (freiheitsstrafeBedroht abgekuerztDurchgefuehrt : Bool)
    (deutschNichtHinreichend auszugWaereUnfair : Wertung) : Uebersetzung :=
  if !verfahrenshilfeBelehrungNoetig geldstrafeHoechstCent freiheitsstrafeBedroht abgekuerztDurchgefuehrt then .keine
  else match deutschNichtHinreichend, auszugWaereUnfair with
    | .nein, _ => .keine
    | .offen, _ => .offen
    | .ja, .ja => .volle
    | .ja, .nein => .auszugsweiseGenuegt
    | .ja, .offen => .pflichtUmfangOffen

/-- **Satz (Ausnahme schlägt alles):** Bei höchstens 7 500 Euro ohne Freiheitsstrafe gibt es keine Übersetzungspflicht,
    was immer zur Sprache gilt; darüber hängt alles an den Deutschkenntnissen. -/
theorem uebersetzung_ausnahme (s u : Wertung) :
    uebersetzung 750000 false false s u = .keine ∧ uebersetzung 750001 false false .ja .nein = .auszugsweiseGenuegt ∧
    uebersetzung 750001 false false .ja .ja = .volle ∧ uebersetzung 750001 false false .ja .offen = .pflichtUmfangOffen ∧
    uebersetzung 750001 false false .nein .ja = .keine ∧ uebersetzung 750001 false false .offen .nein = .offen ∧
    uebersetzung 100 true false .ja .ja = .volle ∧ uebersetzung 900000 false true .ja .ja = .keine := by
  cases s <;> cases u <;> decide

/-- Die Teile der schriftlichen Ausfertigung (§ 46 Abs 2). -/
inductive Ausfertigungsteil where
  | behoerde
  | vorUndFamiliennameDerParteien
  | wohnortDerParteien
  | spruch
  | begruendung
  | rechtsmittelbelehrung
  | verfahrenshilfeBelehrung
  | datum
  deriving DecidableEq, Repr

/-- § 46 Abs 2: die acht Pflichtteile. Die Belehrung nach § 44b steht nur dort, wo § 44b sie verlangt (Lesart: Abs 2
    nennt sie ‚gemäß § 44b‘).
    @key 10005770/p46/abs2 -/
def ausfertigungPflichtteile (verfahrenshilfeNoetig : Bool) : List Ausfertigungsteil :=
  [.behoerde, .vorUndFamiliennameDerParteien, .wohnortDerParteien, .spruch, .begruendung, .rechtsmittelbelehrung]
    ++ (if verfahrenshilfeNoetig then [.verfahrenshilfeBelehrung] else []) ++ [.datum]

/-- § 46 Abs 3: Wird über einen Soldaten eine Strafe verhängt, ist der Disziplinarvorgesetzte zu verständigen.
    @key 10005770/p46/abs3 -/
def disziplinarvorgesetztenVerstaendigen (soldat strafeVerhaengt : Bool) : Bool := soldat && strafeVerhaengt

/-- Beispiele: acht Teile mit, sieben ohne Verfahrenshilfebelehrung; Mitteilung nur bei Soldaten mit Strafe. -/
theorem ausfertigung46_beispiele :
    ausfertigungPflichtteile true = [.behoerde, .vorUndFamiliennameDerParteien, .wohnortDerParteien, .spruch,
      .begruendung, .rechtsmittelbelehrung, .verfahrenshilfeBelehrung, .datum] ∧
    (ausfertigungPflichtteile true).length = 8 ∧ (ausfertigungPflichtteile false).length = 7 ∧
    (ausfertigungPflichtteile true).contains .verfahrenshilfeBelehrung = true ∧
    (ausfertigungPflichtteile false).contains .verfahrenshilfeBelehrung = false ∧
    disziplinarvorgesetztenVerstaendigen true true = true ∧ disziplinarvorgesetztenVerstaendigen true false = false ∧
    disziplinarvorgesetztenVerstaendigen false true = false := by
  decide

/-! ## Inhalt der Strafverfügung (§ 48) -/

/-- Die Angaben der Strafverfügung. -/
inductive Strafverfuegungsangabe where
  | behoerde
  | nameUndWohnort
  | tatZeitOrt
  | verletzteVorschrift
  | strafeUndStrafnorm
  | kosten
  | einspruchsbelehrung
  deriving DecidableEq, Repr

/-- § 48: Pflichtangaben; der Kostenausspruch (Z 6) nur, wenn Kosten ersetzt werden (‚allenfalls‘).
    @key 10005770/p48/t1
    @key 10005770/p48/z1
    @key 10005770/p48/z2
    @key 10005770/p48/z3
    @key 10005770/p48/z4
    @key 10005770/p48/z5
    @key 10005770/p48/z6
    @key 10005770/p48/z7 -/
def strafverfuegungPflichtangaben (kostenAuferlegt : Bool) : List Strafverfuegungsangabe :=
  [.behoerde, .nameUndWohnort, .tatZeitOrt, .verletzteVorschrift, .strafeUndStrafnorm]
    ++ (if kostenAuferlegt then [.kosten] else []) ++ [.einspruchsbelehrung]

/-- Beispiele: mit Kosten sieben Angaben, ohne Kosten sechs; Zeit und Ort gehören zur Tat. -/
theorem strafverfuegung_angaben_beispiele :
    strafverfuegungPflichtangaben true = [.behoerde, .nameUndWohnort, .tatZeitOrt, .verletzteVorschrift,
      .strafeUndStrafnorm, .kosten, .einspruchsbelehrung] ∧
    (strafverfuegungPflichtangaben true).length = 7 ∧ (strafverfuegungPflichtangaben false).length = 6 ∧
    (strafverfuegungPflichtangaben false).contains .kosten = false ∧
    (strafverfuegungPflichtangaben false).contains .tatZeitOrt = true ∧
    (strafverfuegungPflichtangaben false).contains .einspruchsbelehrung = true := by
  decide

end AustrianLawLean.VStG.SpruchEinstellung44a
