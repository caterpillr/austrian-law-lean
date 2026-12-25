import AustrianLawLean.AktG.Gremium225g

/-!
# Aktiengesellschaft: Wirkung, Zinsen und Kosten der Überprüfung (§§ 225i bis 225l AktG)

Die Entscheidung über den Ausgleich wirkt für alle Aktionäre, nicht nur für jene, die einen Antrag gestellt haben. Zugesprochenes Geld wird verzinst, und zwar mit
dem **Basiszinssatz** (dem von der Nationalbank veröffentlichten Leitzinssatz) plus zwei Prozentpunkten.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 225i (`NOR40216756`), § 225j (`NOR40021330`), § 225k (`NOR40216757`), § 225l (`NOR40216758`).
§ 225i Abs 1 und 3, § 225k und § 225l Abs 1 und 2 in der Fassung 2019 gelten nach § 262 Abs 42 nur in neuen Verfahren (`Gremium225g.regime225`); § 225j gilt seit 1. Jänner 2002.
Die frühere Fassung des § 225l (`NOR12038743`) stimmt in den gerechneten Teilen überein: Abs 1 Satz 2, Abs 2 Satz 2 und Abs 3 darum ohne Datum; nur Abs 1 Satz 1 nennt dort kein Schlichtungsverfahren (`zunaechstTraegt225l`).

Zitate:
* **§ 225i AktG:**
  * § 225i Abs 1 Satz 1: „Eine Entscheidung über einen Antrag gemäß § 225c Abs. 2 oder ein in einem solchen Verfahren vor Gericht abgeschlossener oder gemäß § 225h Abs. 2 gerichtlich genehmigter Vergleich wirken für und gegen die übernehmende Gesellschaft und alle Aktionäre der beteiligten Gesellschaften.“
  * § 225i Abs 1 Satz 2: „Die Entscheidung wird erst mit dem Eintritt ihrer Rechtskraft wirksam.“
  * § 225i Abs 1 Satz 3: „Für jede Aktie ist den Aktionären die gleiche Zuzahlung oder die gleiche Zahl zusätzlicher Aktien zu gewähren, auch wenn sie oder der gemeinsame Vertreter nur eine geringere Zuzahlung begehrt haben.“
  * § 225i Abs 2: „Der Abs. 1 gilt nicht für Aktionäre, die auf diese Ansprüche verzichtet haben.“
  * § 225i Abs 3 Satz 1: „Das Gericht hat in der Entscheidung oder im Beschluss, mit dem der Vergleich genehmigt wird, den Gesamtwert der Zuzahlungen oder der Aktien, die an Stelle der Zuzahlungen an die Aktionäre zu leisten sind, festzuhalten.“
  * § 225i Abs 3 Satz 2: „Dieser Gesamtwert ist Maßstab für den Ersatz der Kosten rechtsfreundlicher Vertretung.“
* **§ 225j AktG:**
  * § 225j Abs 1: „Zugesprochene oder auf Grund eines Vergleichs zustehende bare Zuzahlungen sind ab dem der Eintragung der Verschmelzung folgenden Tag mit jährlich zwei von Hundert über dem zu diesem Zeitpunkt geltenden Basiszinssatz zu verzinsen.“
  * § 225j Abs 2 Satz 1: „Ist die übernehmende Gesellschaft gemäß § 225e Abs. 3 ermächtigt worden, an Stelle von baren Zuzahlungen zusätzliche Aktien zu leisten, so sind hiefür vorhandene eigene Aktien zu verwenden.“
  * § 225j Abs 2 Satz 2: „Reichen diese nicht aus, so kann die Gesellschaft neue Aktien ausgeben; diese Aktien stehen ausschließlich den nach der gerichtlichen Entscheidung anspruchsberechtigten Aktionären zu; die Leistung von Einlagen entfällt.“
  * § 225j Abs 2 Satz 3: „Die Ausgabe der neuen Aktien ist nur zulässig, soweit deren geringster Ausgabebetrag in freien Rücklagen oder einem Gewinnvortrag Deckung findet oder das erhöhte Grundkapital und die gebundenen Rücklagen durch den Wert des Nettoaktivvermögens gedeckt sind.“
  * § 225j Abs 2 Satz 4: „Im letzteren Fall hat eine Prüfung in sinngemäßer Anwendung von § 25 Abs. 3 bis 5, §§ 26, 27, 42 und 44 stattzufinden.“
  * § 225j Abs 2 Satz 5: „Im übrigen ist § 223 Abs. 1 sinngemäß anzuwenden.“
* **§ 225k AktG:**
  * § 225k: „Der Vorstand der übernehmenden Gesellschaft hat die rechtskräftige Entscheidung über einen Antrag gemäß § 225c Abs. 2 ohne Gründe oder einen in einem solchen Verfahren vor Gericht abgeschlossenen oder gemäß § 225h Abs. 2 gerichtlich genehmigten Vergleich unverzüglich in den Bekanntmachungsblättern (§ 18) aller an der Verschmelzung beteiligten Gesellschaften bekanntzumachen.“
* **§ 225l AktG:**
  * § 225l Abs 1 Satz 1: „Die Kosten des gerichtlichen Verfahrens und der Streitschlichtung vor dem Gremium, einschließlich der Kosten der gemeinsamen Vertreter, trägt zunächst die übernehmende Gesellschaft.“
  * § 225l Abs 1 Satz 2: „Sie sind jedoch insoweit den antragstellenden Aktionären ganz oder zum Teil nach Billigkeit aufzuerlegen, als diese überhaupt oder ab einem bestimmten Zeitpunkt voraussehen konnten, daß sie einen nicht zweckentsprechenden Verfahrensaufwand verursachen.“
  * § 225l Abs 2 Satz 1: „Die Kosten rechtsfreundlicher Vertretung vor Gericht und vor dem Gremium hat jede Seite zunächst selbst zu tragen.“
  * § 225l Abs 2 Satz 2: „Sie sind jedoch insoweit der übernehmenden Gesellschaft ganz oder zum Teil nach Billigkeit aufzuerlegen, als beträchtliche Abweichungen vom angemessenen Umtauschverhältnis festgestellt wurden, wobei für den Ersatz der Kosten einer anwaltlichen Vertretung vor dem Gremium die Bestimmungen des RATG sinngemäß anzuwenden sind.“
  * § 225l Abs 2 Satz 3: „Der jeweils auf die einzelnen Parteien entfallende Teil des Gesamtwerts gemäß § 225i Abs. 3, jedenfalls aber der Betrag nach § 14 lit. a RATG, ist Grundlage für den Kostenersatz.“
  * § 225l Abs 3: „Entsprechen die in den Verschmelzungsberichten (§ 220a), den Prüfungsberichten (§ 220b) oder den Berichten der Aufsichtsräte (§ 220c) enthaltenen Erläuterungen des Umtauschverhältnisses oder der baren Zuzahlungen nicht den gesetzlichen Bestimmungen, so ist ein Antrag gemäß § 225c Abs. 2 jedenfalls als zur zweckentsprechenden Rechtsverfolgung gestellt anzusehen (Abs. 1) und hat die übernehmende Gesellschaft überdies die Kosten der rechtsfreundlichen Vertretung der antragstellenden Aktionäre bis zu jenem Zeitpunkt zur Gänze zu tragen, ab dem diese voraussehen konnten, daß sie einen nicht zweckentsprechenden Verfahrensaufwand verursachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), `--gericht Justiz`: ‚AktG §225i‘ 2 Treffer, ‚AktG §225j‘ und ‚AktG §225k‘ keiner, ‚AktG §225l‘ 1; dazu Suchen nach ‚§ 225j AktG‘ (Entscheidungstexte: 6 Treffer, nicht vollständig gelesen;
eine Entscheidung zur Frage fest oder gleitend ist nicht bekannt) und ‚§ 225l AktG‘.

* **OGH RS0132876** (6Ob138/19s, `ECLI:AT:OGH0002:2019:RS0132876`): »In Erweiterung der Rechtskraftwirkung wirken gerichtliche Entscheidungen oder Vergleiche im Sinn des § 225h AktG grundsätzlich für und gegen sämtliche Aktionäre aller an der Verschmelzung beteiligten Gesellschaften, soweit diese nicht auf ihre Ansprüche verzichtet oder sich sonst – außergerichtlich – verglichen haben, sowie für alle Gerichte und Behörden („erga-omnes-Wirkung“).«
* **OGH RS0132877** (6Ob138/19s, `ECLI:AT:OGH0002:2019:RS0132877`): »§ 225l AktG sieht selbst einen Anspruch auf Kostenersatz vor, sodass es auch zulässig ist, einen solchen in einem Vergleich zu vereinbaren, solange sich nicht aus den Umständen konkrete Anhaltspunkte dafür ergeben, dass damit in Wahrheit verdeckt ein zusätzlicher Vorteil geleistet wird.«

## Spannungen

### Wirkt die Entscheidung auch für Aktionäre, die sich außergerichtlich verglichen haben?
**Art:** Einschränkung

**Wortlaut:** § 225i Abs 1 Satz 1 AktG „wirken für und gegen die übernehmende Gesellschaft und alle Aktionäre der beteiligten Gesellschaften.“ (`NOR40216756`)

**Rechtsprechung:** OGH RS0132876 (6Ob138/19s) »soweit diese nicht auf ihre Ansprüche verzichtet oder sich sonst – außergerichtlich – verglichen haben«

**Modell:** `wirkt225i` führt beide Sichten; Abs 2 nennt im Text nur den Verzicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 225j Abs 1 nennt den Basiszinssatz ‚zu diesem Zeitpunkt‘, also den Satz bei Beginn der Verzinsung: fest. Das Gesellschafter-Ausschlussgesetz spricht dagegen vom ‚jeweils‘ geltenden Satz; wer das hier
  meint, rechnet anders (`zinssatz225j`).

## Befunde

* **Die Entscheidung wirkt für alle Aktionäre ohne Verzicht, erst mit Rechtskraft (`wirkung_225i`).**
* **Zinsen laufen ab dem Tag nach der Eintragung, mit dem damals geltenden Basiszinssatz plus zwei Prozentpunkten (`zinsen_225j`).**
* **Zusätzliche Aktien nur nach Ermächtigung: zuerst die eigenen Aktien, dann neue, und nur soweit sie gedeckt sind (`aktien_225j`).**
* **Die Verfahrenskosten trägt zunächst die Gesellschaft, die eigenen Anwälte bezahlt jede Seite selbst; beides kann nach Billigkeit anders verteilt werden (`kosten_225l`).**
* **Sind die Berichte mangelhaft, gilt der Antrag jedenfalls als zweckmäßig, und die Gesellschaft zahlt die Anwälte der Antragsteller, bis diese den unnötigen Aufwand erkennen konnten (`berichte_225l`).**

**Annahmen:** (1) Zinstage nach dem Kalender, Jahr zu 365 Tagen, abgerundet. (2) Kostentage: ein Aufwand am Tag der Voraussehbarkeit zählt schon zur Zeit danach.

## Nicht modelliert

* Die Höhe von Kosten nach dem RATG, die Zuteilung zusätzlicher Aktien nach Spitzen, die Prüfung der Sacheinlage nach §§ 25 ff (nur ob sie nötig ist), die Bekanntmachung der Gutachten in der Fassung bis 2019.
* @nicht-modelliert p225i/abs1/satz3: ‚Für jede Aktie die gleiche Zuzahlung‘, auch bei geringerem Begehren: Gleichheit ist in `gesamtwert225i` vorausgesetzt (ein Betrag je Aktie), das Begehren wirkt nicht und ist darum keine Eingabe.
* @nicht-modelliert p225j/abs2/satz5: Verweis auf die sinngemäße Anmeldung der Kapitalerhöhung nach § 223 Abs 1 (Paket 7a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 225i–225l AktG, OGH RS0132876, RS0132877 | `wirkung_225i`, `zinsen_225j`, `aktien_225j`, `kosten_225l`, `berichte_225l`

namespace AustrianLawLean.AktG.Ausgleich225i

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)
open AustrianLawLean.AktG.Gremium225g (Regime225 regime225)

/-- Beginn der gelesenen Fassung des § 225j. -/
def fassung225j : Datum := ⟨2002, 1, 1⟩
/-- Beginn der gelesenen Teile der §§ 225i und 225k, die 2019 nur im Wortlaut oder gar nicht geändert wurden. -/
def fassung225i : Datum := ⟨2009, 8, 1⟩

/-! ## § 225i: Wirksamkeit -/

/-- Woraus die Regelung stammt. -/
inductive Titel225i where
  /-- Entscheidung des Gerichts über den Antrag. -/
  | entscheidung
  /-- Vergleich vor Gericht. -/
  | gerichtsvergleich
  /-- Gerichtlich genehmigter Vergleich vor dem Gremium (§ 225h Abs 2). -/
  | genehmigt
  /-- Vergleich außerhalb des Gerichts oder ohne Genehmigung. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- Für wen die Wirkung gefragt wird. -/
inductive Person225i where
  /-- Die übernehmende Gesellschaft. -/
  | uebernehmende
  /-- Aktionär einer beteiligten Gesellschaft. -/
  | aktionaer
  /-- Jemand anderer. -/
  | dritter
  deriving DecidableEq, Repr

/-- Wortlaut oder Rechtsprechung. -/
inductive Sicht225i where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0132876. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 225i Abs 1 Satz 1 und Abs 2:** Wirkt der Titel für und gegen die Person? Die drei Titel wirken für die Gesellschaft und alle Aktionäre, nicht für Verzichtende (Abs 2); ein außergerichtlicher Vergleich nimmt den Aktionär nach der Rechtsprechung aus, nach dem Wortlaut nicht.
    * @key 10002070/p225i/abs1/satz1
    * @key 10002070/p225i/abs2 -/
def wirkt225i (tag : Datum) (s : Sicht225i) (t : Titel225i) (p : Person225i) (verzichtet ausgerichtlichVerglichen : Bool) : Option Ausgang :=
  seitTag fassung225i tag (match t, p with
    | .ausserhalb, _ => .nichtGeregelt
    | _, .dritter => .nichtGeregelt
    | _, .uebernehmende => .besteht
    | _, .aktionaer =>
      if verzichtet then .ausgeschlossen
      else if ausgerichtlichVerglichen ∧ s = .rechtsprechung then .ausgeschlossen
      else .besteht)

/-- **§ 225i Abs 1 Satz 2:** Die Entscheidung wird erst mit Rechtskraft wirksam. Für Vergleiche sagt der Satz nichts.
    * @key 10002070/p225i/abs1/satz2 -/
def wirksam225i (tag : Datum) (t : Titel225i) (rechtskraeftig : Bool) : Option Ausgang :=
  seitTag fassung225i tag (match t with
    | .entscheidung => if rechtskraeftig then .besteht else .ausgeschlossen
    | _ => .nichtGeregelt)

/-- Ein berechneter Betrag (Cent) oder offen, weil eine Vorfrage offen ist. -/
inductive Betrag225 where
  /-- Betrag in Cent. -/
  | cent (betrag : Nat)
  /-- Nicht entscheidbar. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 225i Abs 3:** Der Gesamtwert, den das Gericht festhält (Zuzahlung je Aktie mal Aktien ohne Verzicht); er ist der Maßstab für den Kostenersatz. Neue Fassung; alte: `none`; bei offenem Recht offen.
    * @key 10002070/p225i/abs3/satz1
    * @key 10002070/p225i/abs3/satz2 -/
def gesamtwert225i (r : Regime225) (jeAktieCent aktienOhneVerzicht : Nat) : Option Betrag225 :=
  match r with
  | .neu => some (.cent (jeAktieCent * aktienOhneVerzicht))
  | .alt => none
  | .offen => some .offen

/-! ## § 225j: Zinsen und zusätzliche Aktien -/

/-- Die Lesart zum maßgebenden Basiszinssatz. -/
inductive Zinslesart225j where
  /-- Der Satz ‚zu diesem Zeitpunkt‘, also bei Beginn der Verzinsung. -/
  | beiBeginn
  /-- Der jeweils geltende Satz. -/
  | jeweils
  deriving DecidableEq, Repr

/-- **§ 225j Abs 1:** Zinssatz in Basispunkten: zwei Prozentpunkte über dem Basiszinssatz (bei Beginn der Verzinsung; die Lesart ‚jeweils‘ rechnet mit dem Satz am betrachteten Tag).
    * @key 10002070/p225j/abs1 -/
def zinssatz225j (l : Zinslesart225j) (basisBeiBeginnBp basisAmTagBp : Int) : Int :=
  (match l with | .beiBeginn => basisBeiBeginnBp | .jeweils => basisAmTagBp) + 200

/-- **§ 225j Abs 1:** Zinsen in Cent vom Tag nach der Eintragung bis `bis` (ab diesem Tag einschließlich), mit dem Satz bei Beginn, Jahr zu 365 Tagen, abgerundet. Negativer Zinssatz und Zeiten vor dem 1. Jänner 2002 oder vor der Eintragung: `none`.
    * @key 10002070/p225j/abs1 -/
def zinsen225j (betragCent : Nat) (basisBeiBeginnBp : Int) (eintragung bis : Datum) : Option Nat :=
  if Datum.lt eintragung fassung225j ∨ Datum.lt bis eintragung ∨ zinssatz225j .beiBeginn basisBeiBeginnBp basisBeiBeginnBp < 0 then none
  else some (betragCent * (zinssatz225j .beiBeginn basisBeiBeginnBp basisBeiBeginnBp).toNat * (bis.toTag - eintragung.toTag) / (10000 * 365))

/-- **§ 225j Abs 2 Satz 1 und 2:** Nach Ermächtigung werden zuerst die vorhandenen eigenen Aktien verwendet, erst der Rest neu ausgegeben (Paar: aus eigenen, neu). Ohne Ermächtigung `none`.
    * @key 10002070/p225j/abs2/satz1
    * @key 10002070/p225j/abs2/satz2 -/
def aktienquellen225j (ermaechtigt : Bool) (noetig eigene : Nat) : Option (Nat × Nat) :=
  if ermaechtigt then some (min eigene noetig, noetig - eigene) else none

/-- **§ 225j Abs 2 Satz 3:** ‚soweit‘ der geringste Ausgabebetrag in freien Rücklagen oder einem Gewinnvortrag Deckung findet: so viele neue Aktien, höchstens die benötigten.
    * @key 10002070/p225j/abs2/satz3 -/
def neueAusFreienRuecklagen225j (benoetigt ausgabebetragCent deckungCent : Nat) : Nat := min benoetigt (deckungCent / ausgabebetragCent)

/-- **§ 225j Abs 2 Satz 3:** Zulässig auf dem Rücklagenweg oder, wenn das erhöhte Grundkapital und die gebundenen Rücklagen durch den Wert des Nettoaktivvermögens gedeckt sind.
    * @key 10002070/p225j/abs2/satz3 -/
def neueAktienZulaessig225j (ruecklagenDecken nettovermoegenDeckt : Wertung) : Ausgang :=
  match Wertung.oder ruecklagenDecken nettovermoegenDeckt with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 225j Abs 2 Satz 4:** ‚Im letzteren Fall‘ (nur Deckung durch das Nettoaktivvermögen) ist zu prüfen. Deckt schon die Rücklage, verlangt der Satz keine Prüfung.
    * @key 10002070/p225j/abs2/satz4 -/
def pruefungNoetig225j (ruecklagenDecken nettovermoegenDeckt : Wertung) : Ausgang :=
  match ruecklagenDecken, nettovermoegenDeckt with
  | .nein, .ja => .besteht
  | .ja, _ => .nichtGeregelt
  | .nein, .nein => .nichtGeregelt
  | _, _ => .offen

/-- **§ 225j Abs 2 Satz 2:** Neue Aktien stehen ausschließlich den nach der gerichtlichen Entscheidung Anspruchsberechtigten zu; Einlagen sind nicht zu leisten.
    * @key 10002070/p225j/abs2/satz2 -/
def empfaengerNeuerAktien225j (anspruchsberechtigtNachEntscheidung : Bool) : Ausgang × Nat :=
  (if anspruchsberechtigtNachEntscheidung then .besteht else .ausgeschlossen, 0)

/-! ## § 225k: Bekanntmachung -/

/-- **§ 225k:** Die rechtskräftige Entscheidung (ohne Gründe) und gerichtliche oder genehmigte Vergleiche hat der Vorstand unverzüglich in den Bekanntmachungsblättern aller beteiligten Gesellschaften bekanntzumachen.
    * @key 10002070/p225k/t1 -/
def bekanntzumachen225k (tag : Datum) (t : Titel225i) (rechtskraeftig : Bool) : Option Ausgang :=
  seitTag fassung225i tag (match t with
    | .entscheidung => if rechtskraeftig then .besteht else .nichtGeregelt
    | .gerichtsvergleich | .genehmigt => .besteht
    | .ausserhalb => .nichtGeregelt)

/-! ## § 225l: Kosten -/

/-- Art der Kosten. -/
inductive Kostenart225l where
  /-- Gerichtliches Verfahren. -/
  | verfahren
  /-- Streitschlichtung vor dem Gremium. -/
  | schlichtung
  /-- Gemeinsamer Vertreter. -/
  | gemeinsamerVertreter
  /-- Vergütung der Mitglieder des Gremiums (§ 225m Abs 6 Satz 3). -/
  | gremiumsverguetung
  /-- Rechtsfreundliche Vertretung. -/
  | vertretung
  deriving DecidableEq, Repr

/-- Wer zunächst trägt. -/
inductive Traeger225l where
  /-- Die übernehmende Gesellschaft. -/
  | gesellschaft
  /-- Jede Seite selbst. -/
  | jedeSeiteSelbst
  /-- Von § 225l nicht erfasst. -/
  | nichtGeregelt
  /-- Nicht entscheidbar. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 225l Abs 1 Satz 1, Abs 2 Satz 1 und § 225m Abs 6 Satz 3:** Wer zunächst trägt. Die Gremiumsvergütung ist Verfahrenskosten. Die alte Fassung nennt das Schlichtungsverfahren nicht (`NOR12038743`): dafür dort nicht geregelt.
    * @key 10002070/p225l/abs1/satz1
    * @key 10002070/p225m/abs6/satz3
    * @key 10002070/p225l/abs2/satz1 -/
def zunaechstTraegt225l (r : Regime225) (a : Kostenart225l) : Traeger225l :=
  match a with
  | .vertretung => .jedeSeiteSelbst
  | .schlichtung => match r with | .neu => .gesellschaft | .alt => .nichtGeregelt | .offen => .offen
  | _ => .gesellschaft

/-- Ergebnis einer Billigkeitsentscheidung. -/
inductive Kostenfolge225l where
  /-- Ganz oder zum Teil nach Billigkeit aufzuerlegen. -/
  | nachBilligkeit
  /-- Bleibt bei der Grundregel. -/
  | grundregel
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Welcher Aufwand: der Antrag selbst oder späterer Aufwand. -/
inductive Aufwand225l where
  /-- Der Antrag auf Überprüfung. -/
  | antrag
  /-- Weiterer Verfahrensaufwand. -/
  | weiterer
  deriving DecidableEq, Repr

/-- **§ 225l Abs 1 Satz 2 und Abs 3:** Verfahrenskosten ‚insoweit‘ den Antragstellern aufzuerlegen, als sie vor dem Aufwand voraussehen konnten, dass er nicht zweckentsprechend ist: ab diesem Tag nach Billigkeit, vorher nicht. Sind die Erläuterungen in den Berichten mangelhaft, ist der Antrag selbst ‚jedenfalls‘ als zweckentsprechend anzusehen (Abs 3); bei offenem Mangel ist eine sonstige Auferlegung für den Antrag offen.
    * @key 10002070/p225l/abs1/satz2
    * @key 10002070/p225l/abs3 -/
def antragstellerKosten225l (erlaeuterungenMangelhaft : Wertung) (aufwand : Aufwand225l) (voraussehbar : Wertung) (aufwandstag voraussehbarAb : Nat) :
    Kostenfolge225l :=
  let sonst : Kostenfolge225l := if aufwandstag < voraussehbarAb then .grundregel else
    match voraussehbar with
    | .ja => .nachBilligkeit
    | .nein => .grundregel
    | .offen => .offen
  match aufwand, erlaeuterungenMangelhaft with
  | .antrag, .ja => .grundregel
  | .antrag, .offen => if sonst = .grundregel then .grundregel else .offen
  | _, _ => sonst

/-- **§ 225l Abs 2 Satz 2:** Vertretungskosten der Gesellschaft aufzuerlegen, ‚insoweit‘ beträchtliche Abweichungen vom angemessenen Umtauschverhältnis festgestellt wurden.
    * @key 10002070/p225l/abs2/satz2 -/
def vertretungskosten225l (abweichungBetraechtlich : Wertung) : Kostenfolge225l :=
  match abweichungBetraechtlich with
  | .ja => .nachBilligkeit
  | .nein => .grundregel
  | .offen => .offen

/-- **§ 225l Abs 2 Satz 2:** Für die anwaltliche Vertretung vor dem Gremium gilt das RATG sinngemäß (neue Fassung; alt: `none`, offenes Recht: offen).
    * @key 10002070/p225l/abs2/satz2 -/
def ratgVorGremium225l (r : Regime225) (anwaltVorGremium : Bool) : Option Ausgang :=
  match r with
  | .neu => some (if anwaltVorGremium then .besteht else .nichtGeregelt)
  | .alt => none
  | .offen => some .offen

/-- **§ 225l Abs 2 Satz 3:** Grundlage des Kostenersatzes: der auf die Partei entfallende Teil des Gesamtwerts, jedenfalls aber der Betrag nach § 14 lit a RATG (Eingabe). Neue Fassung.
    * @key 10002070/p225l/abs2/satz3 -/
def kostengrundlage225l (r : Regime225) (anteilAmGesamtwertCent betragRatg14aCent : Nat) : Option Betrag225 :=
  match r with
  | .neu => some (.cent (max anteilAmGesamtwertCent betragRatg14aCent))
  | .alt => none
  | .offen => some .offen

/-- **§ 225l Abs 3:** Sind die Erläuterungen in den Berichten (§§ 220a, 220b, 220c) nicht gesetzmäßig, trägt die Gesellschaft die Vertretungskosten der Antragsteller, die vor der Voraussehbarkeit entstanden sind, zur Gänze (Summe der Kosten mit Tag vor `voraussehbarAb`; ohne Voraussehbarkeit alle). Ohne Mangel `none` (Abs 3 regelt dann nichts), bei offener Wertung offen.
    * @key 10002070/p225l/abs3 -/
def vollErsatzBeiMangelhaftenBerichten225l (erlaeuterungenMangelhaft : Wertung) (voraussehbarAb : Option Nat) (kosten : List (Nat × Nat)) :
    Option Betrag225 :=
  match erlaeuterungenMangelhaft with
  | .nein => none
  | .offen => some .offen
  | .ja => some (.cent ((kosten.filter (fun k => match voraussehbarAb with | some v => decide (k.1 < v) | none => true)).foldl (fun s k => s + k.2) 0))

/-! ## Sätze -/

/-- **§ 225i Abs 1 und 2:** Für die Gesellschaft und alle Aktionäre, nicht für Verzichtende; außergerichtlich Verglichene nur nach dem Wortlaut; die Entscheidung erst mit Rechtskraft. -/
theorem wirkung_225i :
    wirkt225i ⟨2026, 12, 25⟩ .wortlaut .entscheidung .aktionaer false false = some .besteht ∧
    wirkt225i ⟨2026, 12, 25⟩ .wortlaut .genehmigt .aktionaer true false = some .ausgeschlossen ∧
    wirkt225i ⟨2026, 12, 25⟩ .wortlaut .gerichtsvergleich .aktionaer false true = some .besteht ∧
    wirkt225i ⟨2026, 12, 25⟩ .rechtsprechung .gerichtsvergleich .aktionaer false true = some .ausgeschlossen ∧
    wirkt225i ⟨2026, 12, 25⟩ .rechtsprechung .entscheidung .uebernehmende false false = some .besteht ∧
    wirkt225i ⟨2026, 12, 25⟩ .wortlaut .entscheidung .dritter false false = some .nichtGeregelt ∧
    wirkt225i ⟨2026, 12, 25⟩ .wortlaut .ausserhalb .aktionaer false false = some .nichtGeregelt ∧
    wirksam225i ⟨2026, 12, 25⟩ .entscheidung true = some .besteht ∧
    wirksam225i ⟨2026, 12, 25⟩ .entscheidung false = some .ausgeschlossen ∧
    wirksam225i ⟨2026, 12, 25⟩ .gerichtsvergleich false = some .nichtGeregelt := by decide

/-- **§ 225i Abs 3:** 5 Euro je Aktie, 1000 Aktien ohne Verzicht. -/
theorem gesamtwert_225i :
    gesamtwert225i .neu 500 1000 = some (.cent 500000) ∧ gesamtwert225i .alt 500 1000 = none ∧ gesamtwert225i .offen 500 1000 = some .offen := by decide

/-- **§ 225j Abs 1:** 100 000 Euro, Basiszinssatz 1,53 % am Tag nach der Eintragung (1. März 2025), ein Jahr: 3530 Euro. Am Tag der Eintragung noch keine Zinsen. Die Lesart ‚jeweils‘ käme bei gesunkenem Satz auf weniger. -/
theorem zinsen_225j :
    zinsen225j 10000000 153 ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = some 353000 ∧
    zinsen225j 10000000 153 ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ = some 0 ∧
    zinsen225j 10000000 153 ⟨2025, 3, 1⟩ ⟨2025, 3, 2⟩ = some 967 ∧
    zinsen225j 10000000 (-300) ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = none ∧
    zinsen225j 10000000 153 ⟨2001, 12, 31⟩ ⟨2026, 3, 1⟩ = none ∧
    zinsen225j 10000000 153 ⟨2025, 3, 2⟩ ⟨2025, 3, 1⟩ = none ∧
    zinssatz225j .beiBeginn 300 100 = 500 ∧ zinssatz225j .jeweils 300 100 = 300 := by decide +kernel

/-- **§ 225j Abs 2:** 100 nötig, 30 eigene: 30 eigene und 70 neue; reichen die eigenen, keine neuen. Deckung: auf dem Rücklagenweg höchstens so viele wie gedeckt. -/
theorem aktien_225j :
    aktienquellen225j true 100 30 = some (30, 70) ∧ aktienquellen225j true 100 130 = some (100, 0) ∧
    aktienquellen225j false 100 30 = none ∧
    neueAusFreienRuecklagen225j 70 100 5000 = 50 ∧ neueAusFreienRuecklagen225j 70 100 100000 = 70 ∧
    neueAktienZulaessig225j .nein .nein = .ausgeschlossen ∧ neueAktienZulaessig225j .nein .ja = .besteht ∧
    neueAktienZulaessig225j .ja .nein = .besteht ∧ neueAktienZulaessig225j .nein .offen = .offen ∧
    pruefungNoetig225j .nein .ja = .besteht ∧ pruefungNoetig225j .ja .ja = .nichtGeregelt ∧
    pruefungNoetig225j .nein .nein = .nichtGeregelt ∧ pruefungNoetig225j .offen .ja = .offen ∧
    empfaengerNeuerAktien225j true = (.besteht, 0) ∧ empfaengerNeuerAktien225j false = (.ausgeschlossen, 0) := by decide

/-- **§ 225k:** Die nicht rechtskräftige Entscheidung nicht, die rechtskräftige und die Vergleiche ja. -/
theorem bekanntmachung_225k :
    bekanntzumachen225k ⟨2026, 12, 25⟩ .entscheidung true = some .besteht ∧
    bekanntzumachen225k ⟨2026, 12, 25⟩ .entscheidung false = some .nichtGeregelt ∧
    bekanntzumachen225k ⟨2026, 12, 25⟩ .genehmigt false = some .besteht ∧
    bekanntzumachen225k ⟨2026, 12, 25⟩ .gerichtsvergleich false = some .besteht ∧
    bekanntzumachen225k ⟨2026, 12, 25⟩ .ausserhalb true = some .nichtGeregelt ∧
    bekanntzumachen225k ⟨2009, 7, 31⟩ .entscheidung true = none := by decide

/-- **§ 225l Abs 1 und 2:** Gesellschaft trägt das Verfahren, jede Seite die eigene Vertretung; nach Voraussehbarkeit und bei beträchtlicher Abweichung Billigkeit; Grundlage mindestens der RATG-Betrag. -/
theorem kosten_225l :
    zunaechstTraegt225l .neu .verfahren = .gesellschaft ∧ zunaechstTraegt225l .neu .schlichtung = .gesellschaft ∧
    zunaechstTraegt225l .alt .schlichtung = .nichtGeregelt ∧ zunaechstTraegt225l .offen .schlichtung = .offen ∧
    zunaechstTraegt225l .alt .verfahren = .gesellschaft ∧ zunaechstTraegt225l .neu .gremiumsverguetung = .gesellschaft ∧
    zunaechstTraegt225l .neu .gemeinsamerVertreter = .gesellschaft ∧ zunaechstTraegt225l .neu .vertretung = .jedeSeiteSelbst ∧
    antragstellerKosten225l .nein .weiterer .ja 9 10 = .grundregel ∧ antragstellerKosten225l .nein .weiterer .ja 10 10 = .nachBilligkeit ∧
    antragstellerKosten225l .nein .weiterer .nein 10 10 = .grundregel ∧ antragstellerKosten225l .nein .weiterer .offen 10 10 = .offen ∧
    antragstellerKosten225l .nein .antrag .ja 10 10 = .nachBilligkeit ∧
    vertretungskosten225l .ja = .nachBilligkeit ∧ vertretungskosten225l .nein = .grundregel ∧ vertretungskosten225l .offen = .offen ∧
    ratgVorGremium225l .neu true = some .besteht ∧ ratgVorGremium225l .alt true = none ∧ ratgVorGremium225l .neu false = some .nichtGeregelt ∧
    ratgVorGremium225l .offen true = some .offen ∧
    kostengrundlage225l .neu 100 500 = some (.cent 500) ∧ kostengrundlage225l .neu 900 500 = some (.cent 900) ∧
    kostengrundlage225l .alt 900 500 = none ∧ kostengrundlage225l .offen 900 500 = some .offen := by decide

/-- **§ 225l Abs 3:** Mangelhafte Berichte: Kosten vor der Voraussehbarkeit (Tag 10) ganz, spätere nicht; ohne Mangel gilt Abs 3 nicht, bei offenem Mangel offen. Der Antrag selbst ist dann jedenfalls zweckentsprechend, späterer Aufwand nach der Voraussehbarkeit nicht. -/
theorem berichte_225l :
    vollErsatzBeiMangelhaftenBerichten225l .ja (some 10) [(5, 100), (10, 200), (12, 50)] = some (.cent 100) ∧
    vollErsatzBeiMangelhaftenBerichten225l .ja none [(5, 100), (12, 50)] = some (.cent 150) ∧
    vollErsatzBeiMangelhaftenBerichten225l .nein (some 10) [(5, 100)] = none ∧
    vollErsatzBeiMangelhaftenBerichten225l .offen (some 10) [(5, 100)] = some .offen ∧
    antragstellerKosten225l .ja .antrag .ja 10 10 = .grundregel ∧ antragstellerKosten225l .ja .weiterer .ja 10 10 = .nachBilligkeit ∧
    antragstellerKosten225l .offen .antrag .ja 10 10 = .offen ∧ antragstellerKosten225l .offen .antrag .nein 10 10 = .grundregel ∧
    antragstellerKosten225l .offen .weiterer .ja 10 10 = .nachBilligkeit := by decide

/-- **Geltung der Fassungen:** Wirkung und Bekanntmachung ab 1. August 2009, Zinsen ab 1. Jänner 2002; ein Zinssatz von null ergibt null Zinsen. -/
theorem geltung_225i :
    (wirkt225i ⟨2009, 7, 31⟩ .wortlaut .entscheidung .aktionaer false false).isNone = true ∧
    (wirkt225i ⟨2009, 8, 1⟩ .wortlaut .entscheidung .aktionaer false false).isSome = true ∧
    (wirksam225i ⟨2009, 7, 31⟩ .entscheidung true).isNone = true ∧ (wirksam225i ⟨2009, 8, 1⟩ .entscheidung true).isSome = true ∧
    (bekanntzumachen225k ⟨2009, 8, 1⟩ .entscheidung true).isSome = true ∧
    zinsen225j 10000000 153 ⟨2002, 1, 1⟩ ⟨2002, 1, 1⟩ = some 0 ∧
    zinsen225j 10000000 (-200) ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ = some 0 := by decide +kernel

end AustrianLawLean.AktG.Ausgleich225i
