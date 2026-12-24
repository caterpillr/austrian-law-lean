import AustrianLawLean.IO.Masseforderungen

/-!
# Insolvenzforderungen, Nachrang und ausgeschlossene Ansprüche (§§ 51, 54, 56, 57, 57a, 58 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 51 (`NOR40117924`), § 54 (`NOR40236921`), § 56 (`NOR40118440`), § 57 (`NOR40117925`), § 57a (`NOR40236922`), § 58 (`NOR40236923`).

* **§ 51 Abs 1:** Insolvenzforderungen haben Gläubiger, „denen vermögensrechtliche Ansprüche an den Schuldner zur Zeit der Eröffnung des Insolvenzverfahrens zustehen“.
* **§ 51 Abs 2 Z 1:** Dazu gehört gesetzlicher Unterhalt für die Zeit danach, „soweit der Schuldner als Erbe des Unterhaltspflichtigen haftet“.
* **§ 54:** „Die bis zur Eröffnung des Insolvenzverfahrens entstandenen Nebengebühren stehen mit den Forderungen im gleichen Range.“ Der Ersatz für eine bezahlte Schuld des Schuldners hat „den Rang der bezahlten Forderung“.
* **§ 56:** Forderungen, denen Ehepakte nach § 36 UGB nachstehen, werden „ohne Rücksicht auf die Ehepakte“ berechnet; der Mehrbetrag kommt „aus dem Anteil“ des Ehegatten.
* **§ 57:** Gesellschaftsgläubiger sind bei der Insolvenz des haftenden Gesellschafters „nur mit dem Betrag zu berücksichtigen, der durch die anderweitige Geltendmachung nicht befriedigt wird“.
* **§ 57a Abs 1 und 2:** „Nach den Insolvenzforderungen sind die Forderungen aus Eigenkapital ersetzenden Leistungen zu befriedigen.“ Sie sind „nur anzumelden, wenn das Insolvenzgericht besonders zur Anmeldung dieser Forderungen auffordert“.
* **§ 57a Abs 3:** Forderungen aus Finanzierungen und Transaktionen nach den §§ 36a und 36b „sind nur dann nachrangige Forderungen, wenn die Nachrangigkeit vereinbart wurde“.
* **§ 58:** Nicht geltend zu machen sind „die seit der Eröffnung des Insolvenzverfahrens laufenden Zinsen von Insolvenzforderungen sowie Kosten, die den einzelnen Gläubigern aus ihrer Teilnahme am Verfahren erwachsen“, „Geldstrafen wegen strafbarer Handlungen jeder Art“ und „Ansprüche aus Schenkungen und im Verlassenschaftsinsolvenzverfahren auch Ansprüche aus Vermächtnissen“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 51 3/38, § 54 0/14, § 56 0/0, § 57 0/7, § 57a 0/0, § 58 7/12; VwGH: § 51 14/36, § 57a 0/0, § 58 9/25; VfGH: §§ 51 und 57a 0/0, § 58 0/2; je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0128127** (zuletzt 2025): Künftige Schäden aus einem Ereignis vor der Eröffnung »sind als Konkursforderung geltend zu machen«.
* **OGH RS0124734** (zur KO, zuletzt 2021): Solche Ansprüche sind als bedingte Forderungen »mit dem Schätzwert zur Zeit der Konkurseröffnung« anzumelden.
* **OGH RS0118710** (zur KO, 2004): Kosten der Ersatzvornahme sind Konkursforderung, wenn der Beseitigungsanspruch schon bei der Eröffnung bestand.
* **OGH RS0122690** (zur KO, zuletzt 2023): Der Rückforderungsanspruch nach § 17 WGG ist schon vor der Eröffnung begründet.
* **VwGH Ra 2018/16/0057** (2018): Eine Haftung, die erst nach der Eröffnung mit Bescheid begründet wurde, wird vom Zwangsausgleich nicht erfasst.
* **OGH RS0064270** (zur KO, zuletzt 2022): Prozess- und Exekutionskosten bis zur Eröffnung sind Konkursforderung.
* **OGH RS0051738** (zur KO und AO, zuletzt 2022): Der Kostenersatz entsteht »nicht erst mit dem Kostenzuspruch, sondern bedingt durch den Prozesserfolg mit der Vornahme der einzelnen Prozesshandlungen«.
* **OGH RS0064950** (zur KO, zuletzt 2003): § 54 Abs 2 setzt voraus, dass die Schuld bezahlt ist; darunter fallen auch die Ansprüche nach § 1358 und § 1422 ABGB.
* **OGH RS0064684** (zur KO, zuletzt 2026): § 58 Z 1 schließt laufende Zinsen nur »als Konkursforderung aus, nicht aber die Geltendmachung dieser Forderung in anderer Weise«, besonders nicht gegen den Schuldner nach Ende des Konkurses, wenn dieser nicht durch Zwangsausgleich endete.
* **OGH RS0051754** (zur KO, zuletzt 2026): Zinsen seit der Eröffnung können aus einem Pfand gedeckt werden.
* **OGH RS0127500** (zur KO, 2011): Verzugsschäden, auch notwendige Betreibungskosten, können gesondert geltend gemacht werden.
* **OGH RS0112686** (zur KO, zuletzt 2017): Unter § 58 Z 2 fallen auch Strafen wegen Verwaltungsübertretungen und die Kosten eines Strafverfahrens.
* **OGH RS0130747** (zuletzt 2017): Auch die kartellrechtliche Geldbuße.
* **VwGH Ra 2020/16/0136** (2022) mit OGH 13 Os 1/15v: Auch die Verbandsgeldbuße.
* **OGH RS0131767** (2017): Der Verfall nach § 20 StGB »ist keine Geldstrafe iSd § 58 Z 2 IO«.
* **OGH RS0122028** (zur KO, zuletzt 2017): Geldstrafen werden weder vom Konkurs noch von einer Restschuldbefreiung berührt; während des Konkurses ist nur Exekution in das konkursfreie Vermögen möglich.
* **OGH RS0131077** (2016): Wer auf den Todesfall beschenkt ist, steht im Konkurs des Nachlasses dem Legatar gleich.
* **OGH RS0015388** (zur KO, zuletzt 2006): Der Anspruch auf Pflichtteilsergänzung »im Nachlaßkonkurse ist keine Konkursforderung«.

**Materialien** (Auslegungshilfe): ErläutRV 950 BlgNR XXVII. GP zu § 57a Abs 3: ‚Damit soll eine Finanzierung durch Gesellschafter gefördert werden.‘ Eine vereinbarte Nachrangigkeit bleibt möglich.

## Befunde

* **Zinsen laufen für die Quote nur bis zur Eröffnung** (`io_nebenforderungen_faelle`); sie sind damit nicht in jedem Fall verloren (RS0064684).
* **Gesellschafter mit Eigenkapitalersatz bekommen erst etwas, wenn alle anderen voll bezahlt sind** (`io_nachrang_erst_nach_allen`).
* **Eine versprochene Schenkung ist im Insolvenzverfahren nichts wert** (`io_ausgeschlossene_ansprueche`).

## Auslegung

* **Vereinbarter Nachrang außerhalb des § 57a Abs 3:** Dazu sagt § 57a nichts. Ist die Forderung nicht schon als Eigenkapitalersatz nachrangig, ist die Antwort `offen`, nicht `nein`.
* **Pflichtteil:** RS0015388 nennt nur die Ergänzung. § 58 Z 3 nennt weder sie noch den Pflichtteil; für diesen ist die Antwort im Insolvenzverfahren über einen Nachlass `offen`.
* **§ 57** setzt voraus, dass auch über das Vermögen der Gesellschaft ein Insolvenzverfahren eröffnet ist; sonst gibt `gegenGesellschafter` `none`.
* **„zur Zeit der Eröffnung … zustehen“** (§ 51 Abs 1): Es genügt, dass der Anspruch schon begründet ist (RS0128127). Fällig muss er nicht sein (§ 14 Abs 2, § 70 Abs 1). Ob er begründet war, ist Eingabe.
* **Gesetzlicher Unterhalt des Schuldners selbst** für die Zeit nach der Eröffnung ist keine Insolvenzforderung: Abs 2 Z 1 nimmt nur die Erbenhaftung auf, sonst `nichtGeregelt`.
* **Begünstigung aus dem Sanierungsplan der Gesellschaft** (§ 57 Satz 2): als Obergrenze gerechnet; `nachPlan` ist, was der Gläubiger vom Gesellschafter nach dem Plan noch verlangen kann.
* **§ 56:** Reicht der Anteil des Ehegatten nicht, endet der Ausgleich dort.

## Zeitlicher Bereich

* § 57a Abs 3 gilt für Verfahren, die „nach dem 16. Juli 2021 eröffnet“ wurden (§ 283 Abs 2, `NOR40237003`); die Fassung davor (`NOR40118441`) kannte ihn nicht. `nachrangig` unterscheidet das.
* § 51 Abs 2 Z 2 (Arbeitsverhältnisse) steht in `IO.Masseforderungen`. Alles andere war in der Konkursordnung inhaltlich gleich, §§ 56 und 57 seit 2007.

## Nicht modelliert

* Was eine Eigenkapital ersetzende Leistung ist: `EKEG.Eigenkapitalersatz`. Mitverpflichtete und Bürgen: `IO.ForderungenMitverpflichtete`. Schätzung und Umrechnung (§§ 14 bis 16): ebenda.
* Neue Insolvenzforderungen bei Ende der Gesamtvollstreckung (§ 184a Abs 3), Prüfung der Forderungen (§§ 102 ff).
* Ob Ehepakte nach § 36 UGB nachstehen: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 54, 56, 57, 57a, 58 IO (Insolvenzforderungen, Nebengebühren, Ehepakte, Gesellschafterhaftung, Nachrang, ausgeschlossene Ansprüche), OGH RS0128127, RS0112686, RS0131767 | `io_insolvenzforderung_faelle`, `io_unterhalt_nach_eroeffnung`, `io_nebenforderungen_faelle`, `io_ersatzforderung_rang`, `io_ausgeschlossene_ansprueche`, `io_ehepakt_beispiel`, `io_ehepakt_nur_umverteilt`, `io_gesellschafter_ausfall`, `io_nachrang_grenztage`, `io_nachrang_erst_nach_allen`, `io_nachrang_anmeldung`

namespace AustrianLawLean.IO.Insolvenzforderungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und ofBool)
open AustrianLawLean.IO.Masseforderungen (Rang anteil)
open AustrianLawLean.IO.WirkungEroeffnung (nachEroeffnung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Begriff (§ 51) -/

/-- § 51 Abs 1: Ist der Anspruch eine Insolvenzforderung? `vermoegensrechtlich`: Es geht um Geld oder Geldeswert. `vorherBegruendet`: Der Anspruch gegen den Schuldner war bei der Eröffnung schon begründet, wenn auch bedingt oder nicht fällig.
    * @key p51/abs1 -/
def insolvenzforderung (vermoegensrechtlich vorherBegruendet : Wertung) : Ausgang := folgeWenn (vermoegensrechtlich.und vorherBegruendet)

/-- Beide Voraussetzungen sind nötig. -/
theorem io_insolvenzforderung_faelle :
    insolvenzforderung .ja .ja = .besteht ∧ insolvenzforderung .ja .nein = .nichtGeregelt ∧ insolvenzforderung .nein .ja = .nichtGeregelt ∧ insolvenzforderung .ja .offen = .offen := by
  decide

/-- § 51 Abs 1 und Abs 2 Z 1: Ist der Unterhalt für diesen Tag eine Insolvenzforderung? `gesetzlich`: Er folgt aus dem Gesetz, nicht nur aus einem Vertrag. `alsErbe`: Der Schuldner haftet als Erbe des Unterhaltspflichtigen.
    * @key p51/abs2/satz1
    * @key p51/abs2/z1 -/
def unterhalt (bekanntmachung fuer : Datum) (gesetzlich alsErbe : Bool) : Ausgang :=
  if !nachEroeffnung bekanntmachung fuer || (gesetzlich && alsErbe) then .besteht else .nichtGeregelt

/-- Rückstände bis zum Tag der Bekanntmachung sind Insolvenzforderung, der laufende Unterhalt danach nicht. -/
theorem io_unterhalt_nach_eroeffnung :
    let u := unterhalt ⟨2026, 11, 12⟩
    u ⟨2026, 11, 12⟩ true false = .besteht ∧ u ⟨2026, 11, 13⟩ true false = .nichtGeregelt ∧ u ⟨2026, 11, 13⟩ true true = .besteht ∧ u ⟨2026, 11, 13⟩ false true = .nichtGeregelt := by
  decide

/-! ## Nebengebühren und Ersatz (§ 54, § 58 Z 1) -/

/-- Eine Nebenforderung zu einer Hauptforderung. -/
inductive Nebenforderung where
  /-- Zinsen, die für diesen Tag laufen. -/
  | zinsen
  /-- Kosten, die Forderung zu verfolgen, etwa Prozess- oder Exekutionskosten; sie entstehen mit der einzelnen Handlung (RS0051738). -/
  | verfolgung
  /-- Kosten, weil der Gläubiger am Insolvenzverfahren teilnimmt, etwa für die Anmeldung. -/
  | teilnahme
  deriving DecidableEq, Repr

/-- Wie eine Nebenforderung steht. -/
inductive Stellung where
  /-- Sie hat diesen Rang. -/
  | imRang (r : Rang)
  /-- Als Insolvenzforderung ausgeschlossen. -/
  | ausgeschlossen
  /-- Dafür geben die §§ 54 und 58 keine Antwort. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 54 Abs 1, § 58 Z 1: Stellung einer Nebenforderung, die an diesem Tag entstanden ist, zu einer Hauptforderung mit diesem Rang.
    * @key p54/abs1
    * @key p58/t1/satz1
    * @key p58/z1 -/
def nebenforderung (bekanntmachung entstanden : Datum) (haupt : Rang) (n : Nebenforderung) : Stellung :=
  if !nachEroeffnung bekanntmachung entstanden then .imRang haupt
  else match haupt, n with
    | .insolvenz, .zinsen | .insolvenz, .teilnahme => .ausgeschlossen
    | _, _ => .nichtGeregelt

/-- Bekanntmachung am 12. November 2026: Zinsen bis zu diesem Tag kommen in die Anmeldung, spätere nicht. -/
theorem io_nebenforderungen_faelle :
    let n := nebenforderung ⟨2026, 11, 12⟩
    n ⟨2026, 11, 12⟩ .insolvenz .zinsen = .imRang .insolvenz ∧ n ⟨2026, 11, 13⟩ .insolvenz .zinsen = .ausgeschlossen ∧ n ⟨2026, 11, 13⟩ .insolvenz .teilnahme = .ausgeschlossen ∧ n ⟨2026, 11, 13⟩ .insolvenz .verfolgung = .nichtGeregelt ∧
    n ⟨2026, 11, 13⟩ .masse .zinsen = .nichtGeregelt ∧ n ⟨2026, 9, 1⟩ .insolvenz .verfolgung = .imRang .insolvenz := by
  decide

/-- § 54 Abs 2: Wer eine Schuld des Schuldners bezahlt hat, bekommt den Rang der bezahlten Forderung. Nur ein Versprechen zu zahlen genügt nicht (RS0064950).
    * @key p54/abs2 -/
def ersatzforderung (bezahlt : Bool) (r : Rang) : Stellung := if bezahlt then .imRang r else .nichtGeregelt

/-- Ein Bürge, der gezahlt hat, und einer, der noch nicht gezahlt hat. -/
theorem io_ersatzforderung_rang : ersatzforderung true .insolvenz = .imRang .insolvenz ∧ ersatzforderung true .masse = .imRang .masse ∧ ersatzforderung false .insolvenz = .nichtGeregelt := by
  decide

/-! ## Ausgeschlossene Ansprüche (§ 58 Z 2 und 3) -/

/-- Ein Anspruch gegen den Schuldner, der seiner Art nach ausgeschlossen sein kann. -/
inductive Anspruch where
  /-- Geldstrafe eines Gerichts oder einer Behörde, auch Geldbußen gegen Verbände oder nach Kartellrecht, samt Kosten des Strafverfahrens. -/
  | geldstrafe
  /-- Verfall von Vermögenswerten nach § 20 StGB (RS0131767). -/
  | verfall
  /-- Der Schuldner hat etwas geschenkt und noch nicht geleistet, auch auf den Todesfall. -/
  | schenkung
  /-- Ein Vermächtnis. -/
  | vermaechtnis
  /-- Ergänzung des Pflichtteils (RS0015388). -/
  | pflichtteilsergaenzung
  /-- Der Pflichtteil selbst. -/
  | pflichtteil
  /-- Ein anderer Anspruch. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 58 Z 2 und 3: Kann der Anspruch nicht als Insolvenzforderung geltend gemacht werden? `verlassenschaft`: Es ist das Insolvenzverfahren über einen Nachlass.
    * @key p58/z2
    * @key p58/z3 -/
def ausgeschlossenerAnspruch (verlassenschaft : Bool) : Anspruch → Ausgang
  | .geldstrafe | .schenkung => .ausgeschlossen
  | .vermaechtnis | .pflichtteilsergaenzung => if verlassenschaft then .ausgeschlossen else .nichtGeregelt
  | .pflichtteil => if verlassenschaft then .offen else .nichtGeregelt
  | .verfall | .anderer => .nichtGeregelt

/-- Alle Arten, im gewöhnlichen Verfahren und im Verfahren über einen Nachlass. -/
theorem io_ausgeschlossene_ansprueche :
    ausgeschlossenerAnspruch false .geldstrafe = .ausgeschlossen ∧ ausgeschlossenerAnspruch false .schenkung = .ausgeschlossen ∧ ausgeschlossenerAnspruch true .vermaechtnis = .ausgeschlossen ∧ ausgeschlossenerAnspruch false .vermaechtnis = .nichtGeregelt ∧
    ausgeschlossenerAnspruch true .pflichtteilsergaenzung = .ausgeschlossen ∧ ausgeschlossenerAnspruch false .pflichtteilsergaenzung = .nichtGeregelt ∧ ausgeschlossenerAnspruch true .pflichtteil = .offen ∧ ausgeschlossenerAnspruch false .pflichtteil = .nichtGeregelt ∧ ausgeschlossenerAnspruch true .verfall = .nichtGeregelt ∧ ausgeschlossenerAnspruch true .anderer = .nichtGeregelt := by
  decide

/-! ## Ehepakte (§ 56) -/

/-- § 56: Verteilung in Cent, wenn den Unternehmensgläubigern die Ehepakte nachstehen: Unternehmensgläubiger, Ehegatte, übrige Gläubiger. Eingaben: Masse für die Insolvenzgläubiger und die Summen der Forderungen.
    * @key p56/t1/satz1
    * @key p56/t1/satz2 -/
def ehepaktVerteilung (masse unternehmen ehegatte uebrige : Nat) : Nat × Nat × Nat :=
  let alle := unternehmen + ehegatte + uebrige
  let mehr := anteil masse (unternehmen + uebrige) unternehmen - anteil masse alle unternehmen
  let ehe := anteil masse alle ehegatte
  (anteil masse alle unternehmen + min mehr ehe, ehe - mehr, anteil masse alle uebrige)

/-- 100.000 Euro zu verteilen; Unternehmensgläubiger 200.000, Ehegatte 100.000, übrige 200.000 Euro. Ohne Ehepakt bekämen die Unternehmensgläubiger 50.000 statt 40.000 Euro; den Unterschied trägt der Ehegatte allein. -/
theorem io_ehepakt_beispiel : ehepaktVerteilung 10000000 20000000 10000000 20000000 = (5000000, 1000000, 4000000) ∧ ehepaktVerteilung 9000000 20000000 10000000 0 = (9000000, 0, 0) := by
  decide

/-- § 56 verschiebt nur Geld vom Ehegatten zu den Unternehmensgläubigern; die übrigen Gläubiger bekommen gleich viel wie ohne § 56. -/
theorem io_ehepakt_nur_umverteilt (m u e r : Nat) :
    (ehepaktVerteilung m u e r).1 + (ehepaktVerteilung m u e r).2.1 = anteil m (u + e + r) u + anteil m (u + e + r) e ∧ (ehepaktVerteilung m u e r).2.2 = anteil m (u + e + r) r := by
  refine ⟨?_, rfl⟩
  show anteil m (u + e + r) u + min (anteil m (u + r) u - anteil m (u + e + r) u) (anteil m (u + e + r) e) + (anteil m (u + e + r) e - (anteil m (u + r) u - anteil m (u + e + r) u)) = _
  omega

/-! ## Insolvenz des haftenden Gesellschafters (§ 57) -/

/-- § 57: Betrag in Cent, mit dem ein Gläubiger der Gesellschaft in der Insolvenz des Gesellschafters teilnimmt; `none`, wenn über das Vermögen der Gesellschaft kein Insolvenzverfahren eröffnet ist, denn dann gibt § 57 keine Regel. `anderweitig`: was er anderswo bekommen hat, vor allem aus der Insolvenz der Gesellschaft. `nachPlan`: was er nach einem Sanierungsplan der Gesellschaft vom Gesellschafter noch verlangen kann.
    * @key p57/t1/satz1
    * @key p57/t1/satz2 -/
def gegenGesellschafter (gesellschaftInsolvent : Bool) (forderung anderweitig : Nat) (nachPlan : Option Nat) : Option Nat :=
  if !gesellschaftInsolvent then none
  else match nachPlan with | none => some (forderung - anderweitig) | some p => some (min (forderung - anderweitig) p)

/-- Forderung 50.000 Euro, aus der Insolvenz der KG kamen 10.000 Euro; nach einem Plan sind nur noch 5.000 Euro offen. Ist die KG nicht insolvent, sagt § 57 nichts. -/
theorem io_gesellschafter_ausfall : gegenGesellschafter true 5000000 1000000 none = some 4000000 ∧ gegenGesellschafter true 5000000 1000000 (some 500000) = some 500000 ∧ gegenGesellschafter true 5000000 4800000 (some 500000) = some 200000 ∧ gegenGesellschafter false 5000000 1000000 none = none := by
  decide

/-! ## Nachrangige Forderungen (§ 57a) -/

/-- § 57a Abs 1 und 3: Ist die Forderung nachrangig? `nach36a`: Sie stammt aus einer Finanzierung oder Transaktion nach §§ 36a und 36b. `vereinbart`: Die Nachrangigkeit wurde vereinbart; außerhalb des Abs 3 macht das die Antwort `offen`, wenn die Forderung nicht ohnehin nachrangig ist.
    * @key p57a/abs1
    * @key p57a/abs3 -/
def nachrangig (bekanntmachung : Datum) (eigenkapitalersetzend : Wertung) (nach36a vereinbart : Bool) : Wertung :=
  if nach36a && Datum.le ⟨2021, 7, 17⟩ bekanntmachung then ofBool vereinbart
  else if vereinbart && eigenkapitalersetzend != .ja then .offen else eigenkapitalersetzend

/-- Der Schutz neuer Finanzierungen gilt für Verfahren ab 17. Juli 2021. Ein vereinbarter Nachrang für einen gewöhnlichen Kredit bleibt offen. -/
theorem io_nachrang_grenztage :
    nachrangig ⟨2026, 11, 12⟩ .ja false false = .ja ∧ nachrangig ⟨2026, 11, 12⟩ .offen false false = .offen ∧ nachrangig ⟨2026, 11, 12⟩ .ja true false = .nein ∧ nachrangig ⟨2026, 11, 12⟩ .nein true true = .ja ∧
    nachrangig ⟨2021, 7, 17⟩ .ja true false = .nein ∧ nachrangig ⟨2021, 7, 16⟩ .ja true false = .ja ∧
    nachrangig ⟨2026, 11, 12⟩ .nein false false = .nein ∧ nachrangig ⟨2026, 11, 12⟩ .nein false true = .offen ∧ nachrangig ⟨2026, 11, 12⟩ .ja false true = .ja := by
  decide

/-- § 57a Abs 1 und Abs 2 letzter Satz: Was Insolvenzgläubiger und nachrangige Gläubiger zusammen bekommen, in Cent.
    * @key p57a/abs1
    * @key p57a/abs2/satz6 -/
def nachrangVerteilung (masse insolvenz nachrang : Nat) : Nat × Nat := (min masse insolvenz, min (masse - insolvenz) nachrang)

/-- Bekommt ein nachrangiger Gläubiger etwas, sind alle Insolvenzforderungen voll bezahlt. -/
theorem io_nachrang_erst_nach_allen (m i n : Nat) (h : 0 < (nachrangVerteilung m i n).2) : (nachrangVerteilung m i n).1 = i := by
  simp only [nachrangVerteilung] at *; omega

/-- § 57a Abs 2 Satz 3: Muss das Gericht zur Anmeldung nachrangiger Forderungen auffordern? `befriedigungZuErwarten`: Sie werden voraussichtlich wenigstens zum Teil bezahlt.
    * @key p57a/abs2/satz3
    * @nicht-modelliert p57a/abs2/satz4: Bekanntmachung und Zustellung der Aufforderung. -/
def aufforderungNoetig (befriedigungZuErwarten : Wertung) : Ausgang := folgeWenn befriedigungZuErwarten

/-- § 57a Abs 2 Satz 2 und 5: Ist die Anmeldung einer nachrangigen Forderung richtig? Nur nach besonderer Aufforderung und mit Hinweis auf den Nachrang.
    * @key p57a/abs2/satz2
    * @key p57a/abs2/satz5
    * @nicht-modelliert p57a/abs2/satz1: Durchsetzung wie Insolvenzforderungen, also nach §§ 102 bis 113. -/
def anmeldungRichtig (aufgefordert mitHinweis : Bool) : Bool := aufgefordert && mitHinweis

/-- Ohne Aufforderung wird nicht angemeldet. Verteilt werden 100.000 Euro: Bei Insolvenzforderungen von 80.000 Euro bleiben 20.000 Euro für die nachrangigen. -/
theorem io_nachrang_anmeldung :
    anmeldungRichtig true true = true ∧ anmeldungRichtig false true = false ∧ anmeldungRichtig true false = false ∧ aufforderungNoetig .ja = .besteht ∧ aufforderungNoetig .nein = .nichtGeregelt ∧
    nachrangVerteilung 10000000 8000000 5000000 = (8000000, 2000000) ∧ nachrangVerteilung 10000000 12000000 5000000 = (10000000, 0) ∧ nachrangVerteilung 10000000 3000000 5000000 = (3000000, 5000000) := by
  decide

end AustrianLawLean.IO.Insolvenzforderungen
