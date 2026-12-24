import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.BergungHilfeleistung
import AustrianLawLean.Grundlagen.Datum

/-!
# Seehandel: Verteilung des Berge- und Hilfslohns und Anteil der Lebensretter (§§ 749, 750 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 749 (`NOR12022286`), § 750 (`NOR12022287`).

Zum Vorrang: Übereinkommen über Hilfeleistung und Bergung in Seenot (Gesetzesnummer `10011193`): Art 6 (`NOR40057629`), Art 9 (`NOR40057632`).

Fünftes Buch ‚Seehandel‘, Achter Abschnitt ‚Bergung und Hilfsleistung in Seenot‘. § 749 steht laut RIS in dieser Fassung seit 15. April 1981 (zuletzt geändert durch BGBl. Nr. 174/1981; frühere Fassungen sind im RIS nicht gespeichert, der Text der Novelle ist nicht gelesen): Vor diesem Tag gibt das Modell für die Verteilung keine Antwort. § 750 ist seit 1. März 1939 gespeichert. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘.

**Vorrang des Übereinkommens.** Art 6 Abs 3: Die Verteilung zwischen Eigentümer, Kapitän und Besatzung richtet sich für jedes rettende Schiff nach dem Recht seines Heimatstaates; § 749 gilt dann für Schiffe unter dieser Heimat. Art 9 gibt den Lebensrettern denselben billigen Anteil und nimmt die Geretteten aus, ‚unbeschadet der Vorschriften der Gesetze der einzelnen Staaten‘.

**Behörde heute.** § 749 Abs 3 nennt den Bundesminister für Verkehr. Die Angelegenheiten der Schifffahrt weist die Anlage zu § 2 Bundesministeriengesetz 1986 (`NOR40268786`, Teil 2 Abschnitt I Z 2) dem Bundesministerium für Innovation, Mobilität und Infrastruktur zu; welche Überleitungsregel den Behördennamen des § 749 ersetzt, ist nicht geprüft.

Zitate:
* **§ 749 UGB:**
  * § 749 Abs 1: „Wird ein Schiff oder dessen Ladung ganz oder teilweise von einem anderen Schiffe geborgen oder gerettet, so wird der Berge- oder Hilfslohn zwischen dem Reeder, dem Schiffer und der übrigen Besatzung des anderen Schiffes in der Weise verteilt, daß zunächst dem Reeder die Schäden am Schiffe und Betriebsmehrkosten ersetzt werden, welche durch die Bergung oder Rettung entstanden sind, und daß von dem Reste der Reeder eines Dampfschiffs zwei Drittel, eines Segelschiffs die Hälfte, der Schiffer und die übrige Besatzung eines Dampfschiffs je ein Sechstel, eines Segelschiffs je ein Viertel enthält.“
  * § 749 Abs 2 Satz 1: „Der auf die Schiffsbesatzung mit Ausnahme des Schiffers entfallende Betrag wird unter alle Mitglieder derselben mit besonderer Berücksichtigung der sachlichen und persönlichen Leistungen eines jeden verteilt.“
  * § 749 Abs 2 Satz 2: „Die Verteilung erfolgt durch den Schiffer mittels eines vor Beendigung der Reise der Besatzung bekanntzugebenden Verteilungsplans, der den jedem Beteiligten zukommenden Bruchteil festsetzt.“
  * § 749 Abs 3 Satz 1: „Gegen den Verteilungsplan ist Einspruch beim Bundesminister für Verkehr zulässig.“
  * § 749 Abs 3 Satz 2: „Der Bundesminister für Verkehr entscheidet nach Anhörung der Beteiligten endgültig über den Einspruch und eine etwaige andere Verteilung.“
  * § 749 Abs 3 Satz 3: „Die Entscheidung ist dem Reeder vom Bundesminister für Verkehr mitzuteilen.“
  * § 749 Abs 4: „Vereinbarungen, welche den Vorschriften der Abs. 1, 2 zuwiderlaufen, sind nichtig.“
  * § 749 Abs 5: „Diese Vorschriften finden für den Fall der Bergung oder Rettung durch Bergungs- oder Schleppdampfer keine Anwendung.“
* **§ 750 UGB:**
  * § 750 Satz 1: „Wer sich bei Gelegenheit des Unfalls, der den Anlaß zur Bergung oder Hilfsleistung gibt, der Rettung von Menschenleben unterzieht, kann einen billigen Anteil an der Vergütung beanspruchen, die den Personen zusteht, welche das Schiff oder die an Bord befindlichen Sachen gerettet haben.“
  * § 750 Satz 2: „Die geretteten Personen haben Berge- oder Hilfslohn nicht zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. Zu §§ 749 und 750 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 749 Abs 1 nennt nur Dampf- und Segelschiffe. Für andere Antriebe (Motorschiffe) fehlen Quoten: Das Modell gibt nur den Ersatz an den Reeder und den Rest aus (`quotenOffen`).
* Zwei Drittel, ein Sechstel und ein Sechstel werden je abgerundet; der Rest von höchstens zwei Cent bleibt unverteilt.
* Abs 3 nennt keine Frist für den Einspruch, Abs 2 Satz 2 keine Rechtsfolge eines verspäteten Plans.
* Abs 4 erklärt nur Vereinbarungen gegen Abs 1 und 2 für nichtig; Abs 5 nimmt Bergungs- und Schleppdampfer von ‚diesen Vorschriften‘ aus, damit auch Abs 4.

## Befunde

* **Zuerst der Schaden des Reeders (`bergelohn_verteilung_summe`, `bergelohn_verteilung_beispiele`):** Er bekommt Schäden am Schiff und Mehrkosten vorweg; der Rest geht in festen Quoten an ihn, den Schiffer und die Besatzung.
* **Reicht der Lohn nicht, bleibt für die Besatzung nichts (`lohn_reicht_nicht`).**
* **Bergungs- und Schleppdampfer und fremde Flagge: keine Quoten (`bergelohn_anwendung_beispiele`, `bergelohn_abrede_beispiele`).** Beim Schleppdampfer gilt § 749 nicht, im Übereinkommensfall nur für ein österreichisches rettendes Schiff.
* **Die Besatzung teilt nach ihren Leistungen (`bergelohn_besatzung_beispiele`, `besatzung_nicht_mehr`), mit Verteilungsplan und Einspruch (`bergelohn_plan_beispiele`, `bergelohn_einspruch_beispiele`).**
* **Lebensretter bekommen einen Anteil, die Geretteten zahlen nichts (`lebensretter_beispiele`).**

**Annahmen:** Der Lohn wird als schon festgesetzt eingegeben; den Höchstbetrag des § 741 Abs 2 (Wert des Geretteten) wendet `verteile749` an (`BergungHilfeleistung.gedeckelterLohnCent`). Welches Recht gilt, ist Eingabe `r` (`BergungHilfeleistung.regime`); § 750 und Art 9 des Übereinkommens sagen dasselbe und brauchen sie nicht. Die Gewichte der Besatzung sind Eingaben des Schiffers.

## Nicht modelliert

* @nicht-modelliert 10001702/p749/abs3/satz3: Die Mitteilung der Entscheidung an den Reeder hat weder Frist noch genannte Rechtsfolge.
* Die Höhe des billigen Anteils und das Verfahren des Einspruchs im Übrigen; das Verhältnis der ‚endgültigen‘ Entscheidung zur heutigen Verwaltungsgerichtsbarkeit ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 749, 750 UGB (Verteilung zwischen Reeder, Schiffer und Besatzung, Verteilungsplan, Einspruch, nichtige Abreden, Lebensretter) | `bergelohn_verteilung_summe`, `lohn_reicht_nicht`, `besatzung_nicht_mehr`, `bergelohn_abrede_beispiele`, `lebensretter_beispiele`

namespace AustrianLawLean.UGB.BergelohnVerteilung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.BergungHilfeleistung (Regime gedeckelterLohnCent)

/-! ## § 749: Verteilung zwischen Reeder, Schiffer und Besatzung des rettenden Schiffes -/

/-- Der erste Tag, an dem § 749 in der gelesenen Fassung steht. -/
def fassungAb : Datum := ⟨1981, 4, 15⟩

/-- § 749 Abs 1 und 5: Ob die Verteilungsregel gilt: Schiff oder Ladung wurden ganz oder teilweise von einem anderen Schiff geborgen oder gerettet und nicht durch einen Bergungs- oder Schleppdampfer. Gilt das Übereinkommen von 1910, richtet sich die Verteilung nach dem Heimatrecht des rettenden Schiffes (Art 6 Abs 3): § 749 nur, wenn es österreichisch ist; bei offenem Recht ist das Ergebnis `offen`, außer ein Umstand schließt § 749 schon aus.
    @key 10001702/p749/abs1, 10001702/p749/abs5 -/
def anwendbar749 (r : Regime) (rettendesSchiffOesterreichisch vonEinemAnderenSchiffGerettet bergungsOderSchleppdampfer : Wertung) : Wertung :=
  let nachDiesemRecht : Wertung :=
    match r with
    | .unternehmensgesetzbuch => .ja
    | .uebereinkommen => rettendesSchiffOesterreichisch
    | .offen => .offen
  Wertung.und nachDiesemRecht (Wertung.und vonEinemAnderenSchiffGerettet (Wertung.nicht bergungsOderSchleppdampfer))

/-- Der Antrieb des rettenden Schiffes; § 749 Abs 1 nennt Dampfschiff und Segelschiff. -/
inductive Antrieb where
  | dampfschiff
  | segelschiff
  | anderer
  deriving DecidableEq, Repr

/-- Die Verteilung nach § 749 Abs 1 in Cent. -/
inductive Verteilung where
  /-- Schäden und Betriebsmehrkosten an den Reeder, vom Rest die Quoten; `rundungCent` bleibt nach Abrunden unverteilt. -/
  | verteilt (reederErsatzCent reederAnteilCent schifferCent besatzungCent rundungCent : Nat)
  /-- Für diesen Antrieb nennt der Text keine Quoten; sicher ist nur der Ersatz an den Reeder und der verbleibende Rest. -/
  | quotenOffen (reederErsatzCent restCent : Nat)
  /-- § 749 gilt nicht (Bergungs- oder Schleppdampfer, keine Rettung durch ein anderes Schiff oder fremdes Heimatrecht). -/
  | nichtNach749
  /-- Ob § 749 gilt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 749 Abs 1 und 5 mit § 741 Abs 2: Gilt die Regel (`anwendbar749`), werden aus dem Lohn, höchstens dem Wert des Geretteten, zunächst dem Reeder die Schäden am Schiffe und die Betriebsmehrkosten ersetzt; vom Rest erhalten beim Dampfschiff Reeder zwei Drittel, Schiffer und Besatzung je ein Sechstel, beim Segelschiff Reeder die Hälfte, Schiffer und Besatzung je ein Viertel. Vor dem 15. April 1981 keine Antwort.
    @key 10001702/p749/abs1, 10001702/p749/abs5 -/
def verteile749 (tag : Datum) (r : Regime) (rettendesSchiffOesterreichisch vonEinemAnderenSchiffGerettet bergungsOderSchleppdampfer : Wertung)
    (antrieb : Antrieb) (verlangterLohnCent wertDesGerettetenCent schaedenUndMehrkostenCent : Nat) : Option Verteilung :=
  if Datum.lt tag fassungAb then none
  else
    some (match anwendbar749 r rettendesSchiffOesterreichisch vonEinemAnderenSchiffGerettet bergungsOderSchleppdampfer with
      | .nein => .nichtNach749
      | .offen => .offen
      | .ja =>
        let lohn := gedeckelterLohnCent verlangterLohnCent wertDesGerettetenCent
        let ersatz := min lohn schaedenUndMehrkostenCent
        let rest := lohn - ersatz
        match antrieb with
        | .dampfschiff => .verteilt ersatz (2 * rest / 3) (rest / 6) (rest / 6) (rest - (2 * rest / 3 + rest / 6 + rest / 6))
        | .segelschiff => .verteilt ersatz (rest / 2) (rest / 4) (rest / 4) (rest - (rest / 2 + rest / 4 + rest / 4))
        | .anderer => .quotenOffen ersatz rest)

/-! ## § 749 Abs 2: Die Besatzung -/

/-- § 749 Abs 2 Satz 1: Der Besatzungsanteil wird nach den Gewichten (sachliche und persönliche Leistungen) verteilt, je Mitglied abgerundet. Ohne Gewicht keine Verteilung.
    @key 10001702/p749/abs2/satz1 -/
def besatzungsAnteile (betragCent : Nat) (gewichte : List Nat) : Option (List Nat) :=
  if gewichte.sum = 0 then none else some (gewichte.map fun g => betragCent * g / gewichte.sum)

/-- Ob der Verteilungsplan den Anforderungen des § 749 Abs 2 Satz 2 entspricht: durch den Schiffer, mit Bruchteilen für jeden Beteiligten und der Besatzung vor Beendigung der Reise bekanntgegeben. Am Tag der Beendigung selbst ist die Rechtzeitigkeit offen.
    @key 10001702/p749/abs2/satz2 -/
def planOrdnungsgemaess (durchSchiffer bruchteilJedesBeteiligtenFestgesetzt : Wertung) (bekanntgegeben reiseEnde : Datum) : Wertung :=
  let rechtzeitig : Wertung := if Datum.lt bekanntgegeben reiseEnde then .ja else if Datum.lt reiseEnde bekanntgegeben then .nein else .offen
  Wertung.und (Wertung.und durchSchiffer bruchteilJedesBeteiligtenFestgesetzt) rechtzeitig

/-! ## § 749 Abs 3 und 4: Einspruch und abweichende Vereinbarung -/

/-- Der Stand eines Einspruchs gegen den Verteilungsplan. -/
inductive Einspruch where
  /-- Ohne Plan oder ohne Einspruch entscheidet der Bundesminister nicht. -/
  | keine
  /-- Der Einspruch ist zulässig; der Bundesminister für Verkehr entscheidet nach Anhörung der Beteiligten endgültig. -/
  | entscheidungDurchBundesminister
  /-- Die Anhörung, die der Entscheidung vorausgehen muss, fehlt. -/
  | anhoerungFehlt
  | offen
  deriving DecidableEq, Repr

/-- § 749 Abs 3 Satz 1 und 2: Gegen den Verteilungsplan ist Einspruch beim Bundesminister für Verkehr zulässig, der nach Anhörung der Beteiligten über ihn und eine etwaige andere Verteilung entscheidet. Eine Frist nennt der Text nicht.
    @key 10001702/p749/abs3/satz1, 10001702/p749/abs3/satz2 -/
def einspruch (planVorhanden einspruchErhoben : Bool) (beteiligteAngehoert : Wertung) : Einspruch :=
  if ¬ (planVorhanden && einspruchErhoben) then .keine
  else
    match beteiligteAngehoert with
    | .ja => .entscheidungDurchBundesminister
    | .nein => .anhoerungFehlt
    | .offen => .offen

/-- § 749 Abs 4 und 5: Vereinbarungen, die den Vorschriften der Abs 1 und 2 zuwiderlaufen, sind nichtig, soweit diese gelten; außerhalb (§ 749 Abs 5) trifft Abs 4 die Abrede nicht.
    @key 10001702/p749/abs4 -/
def abredeNichtig (anwendbar widersprichtAbs1oder2 : Wertung) : Wertung := Wertung.und anwendbar widersprichtAbs1oder2

/-! ## § 750: Lebensretter -/

/-- Der Anspruch des Lebensretters. -/
inductive Lebensretteranspruch where
  /-- Ein billiger Anteil an der Vergütung, die den Rettern des Schiffes oder der Sachen zusteht. -/
  | billigerAnteilAnFremderVerguetung
  /-- § 750 gibt keinen Anspruch (nicht bei Gelegenheit des Unfalls, keine Rettung von Menschenleben oder keine Vergütung für Schiff oder Sachen). -/
  | keinerNach750
  | offen
  deriving DecidableEq, Repr

/-- § 750 Satz 1: Wer bei Gelegenheit des Unfalls Menschenleben rettet, kann einen billigen Anteil an der Vergütung beanspruchen, die den Rettern des Schiffes oder der Sachen an Bord zusteht.
    @key 10001702/p750/t1/satz1 -/
def lebensretter (beiGelegenheitDesUnfalls rettungVonMenschenleben fremdeVerguetungSteht : Wertung) : Lebensretteranspruch :=
  match Wertung.und (Wertung.und beiGelegenheitDesUnfalls rettungVonMenschenleben) fremdeVerguetungSteht with
  | .ja => .billigerAnteilAnFremderVerguetung
  | .nein => .keinerNach750
  | .offen => .offen

/-- § 750 Satz 1: Der Anteil ist Teil der fremden Vergütung, also nie höher als diese; den Rettern der Sachen bleibt der Rest.
    @key 10001702/p750/t1/satz1 -/
def restFuerDieRetter (verguetungCent billigerAnteilCent : Nat) : Option Nat :=
  if billigerAnteilCent ≤ verguetungCent then some (verguetungCent - billigerAnteilCent) else none

/-- § 750 Satz 2: Die geretteten Personen haben Berge- oder Hilfslohn nicht zu entrichten. Über andere sagt der Satz nichts.
    @key 10001702/p750/t1/satz2 -/
def mussLohnEntrichten (istGerettetePerson : Wertung) : Wertung :=
  match istGerettetePerson with
  | .ja => .nein
  | _ => .offen

/-! ## Sätze -/

/-- **Befund (§ 749 Abs 1, § 741 Abs 2):** Ersatz, Anteile und Rundungsrest ergeben zusammen den Lohn, höchstens den Wert des Geretteten. -/
theorem bergelohn_verteilung_summe (t : Datum) (rg : Regime) (o v s : Wertung) (a : Antrieb) (l w sm : Nat) (e r sch b ru : Nat)
    (h : verteile749 t rg o v s a l w sm = some (.verteilt e r sch b ru)) : e + r + sch + b + ru = min l w := by
  unfold verteile749 gedeckelterLohnCent at h
  split at h
  · cases h
  · injection h with h
    split at h
    · cases h
    · cases h
    · cases a <;> simp at h <;> omega

/-- **Befund (§ 749 Abs 1):** Deckt der Lohn die Schäden und Mehrkosten nicht, erhält der Reeder alles. -/
theorem lohn_reicht_nicht (t : Datum) (a : Antrieb) (l w s : Nat) (h : min l w ≤ s) (ht : ¬ Datum.lt t fassungAb = true)
    (ha : a ≠ .anderer) :
    verteile749 t .unternehmensgesetzbuch .nein .ja .nein a l w s = some (.verteilt (min l w) 0 0 0 0) := by
  have : min (min l w) s = min l w := by omega
  cases a <;> simp [verteile749, anwendbar749, gedeckelterLohnCent, ht, this, Wertung.und, Wertung.nicht] at ha ⊢

theorem bergelohn_verteilung_beispiele :
    verteile749 ⟨2026, 1, 1⟩ .unternehmensgesetzbuch .nein .ja .nein .dampfschiff 1000000 2000000 100000 =
      some (.verteilt 100000 600000 150000 150000 0) ∧
    verteile749 ⟨2026, 1, 1⟩ .unternehmensgesetzbuch .nein .ja .nein .segelschiff 1000000 2000000 200000 =
      some (.verteilt 200000 400000 200000 200000 0) ∧
    verteile749 ⟨2026, 1, 1⟩ .unternehmensgesetzbuch .nein .ja .nein .dampfschiff 1000 100 0 = some (.verteilt 0 66 16 16 2) ∧
    verteile749 ⟨2026, 1, 1⟩ .unternehmensgesetzbuch .nein .ja .nein .segelschiff 101 101 0 = some (.verteilt 0 50 25 25 1) ∧
    verteile749 ⟨2026, 1, 1⟩ .unternehmensgesetzbuch .nein .ja .nein .anderer 1000 1000 300 = some (.quotenOffen 300 700) ∧
    verteile749 ⟨1981, 4, 14⟩ .unternehmensgesetzbuch .nein .ja .nein .dampfschiff 1000 1000 0 = none ∧
    verteile749 ⟨1981, 4, 15⟩ .unternehmensgesetzbuch .nein .ja .nein .dampfschiff 600 600 0 = some (.verteilt 0 400 100 100 0) := by
  decide

/-- **Befund (§ 749 Abs 1, 5 und Art 6 Abs 3):** Beim Schleppdampfer und bei fremder Flagge im Übereinkommensfall gibt es keine Quoten; ein Rettungsschiff aus Österreich fällt unter § 749; bei offenem Recht ist die Antwort offen, außer § 749 scheidet schon aus. -/
theorem bergelohn_anwendung_beispiele :
    anwendbar749 .unternehmensgesetzbuch .nein .ja .nein = .ja ∧ anwendbar749 .unternehmensgesetzbuch .nein .ja .ja = .nein ∧
    anwendbar749 .unternehmensgesetzbuch .nein .nein .nein = .nein ∧ anwendbar749 .uebereinkommen .ja .ja .nein = .ja ∧
    anwendbar749 .uebereinkommen .nein .ja .nein = .nein ∧ anwendbar749 .uebereinkommen .offen .ja .nein = .offen ∧
    anwendbar749 .offen .ja .ja .nein = .offen ∧ anwendbar749 .offen .ja .ja .ja = .nein ∧
    verteile749 ⟨2026, 1, 1⟩ .unternehmensgesetzbuch .ja .ja .ja .dampfschiff 1000 1000 0 = some .nichtNach749 ∧
    verteile749 ⟨2026, 1, 1⟩ .uebereinkommen .nein .ja .nein .dampfschiff 1000 1000 0 = some .nichtNach749 ∧
    verteile749 ⟨2026, 1, 1⟩ .uebereinkommen .ja .ja .nein .dampfschiff 600 600 0 = some (.verteilt 0 400 100 100 0) ∧
    verteile749 ⟨2026, 1, 1⟩ .offen .ja .ja .nein .dampfschiff 600 600 0 = some .offen := by decide

/-- **Befund (§ 749 Abs 2):** Die Anteile der Besatzung übersteigen den Besatzungsbetrag nicht; ohne Gewichte keine Verteilung. -/
theorem bergelohn_besatzung_beispiele :
    besatzungsAnteile 1000 [1, 1, 2] = some [250, 250, 500] ∧ besatzungsAnteile 100 [1, 1, 1] = some [33, 33, 33] ∧
    besatzungsAnteile 100 [] = none ∧ besatzungsAnteile 100 [0, 0] = none := by decide

theorem besatzung_nicht_mehr (b : Nat) (g : List Nat) (l : List Nat) (h : besatzungsAnteile b g = some l) : l.sum ≤ b := by
  unfold besatzungsAnteile at h
  split at h
  · cases h
  · rename_i hs
    injection h with h
    subst h
    have aux : ∀ (m : List Nat) (s : Nat), (m.map fun x => b * x / s).sum * s ≤ b * m.sum := by
      intro m s
      induction m with
      | nil => simp
      | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add]
        exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih
    exact Nat.le_of_mul_le_mul_right (aux g g.sum) (by omega)

theorem bergelohn_plan_beispiele :
    planOrdnungsgemaess .ja .ja ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = .ja ∧ planOrdnungsgemaess .ja .ja ⟨2026, 1, 3⟩ ⟨2026, 1, 2⟩ = .nein ∧
    planOrdnungsgemaess .ja .ja ⟨2026, 1, 2⟩ ⟨2026, 1, 2⟩ = .offen ∧ planOrdnungsgemaess .nein .ja ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = .nein ∧
    planOrdnungsgemaess .ja .nein ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = .nein := by decide

theorem bergelohn_einspruch_beispiele :
    einspruch true true .ja = .entscheidungDurchBundesminister ∧ einspruch true true .nein = .anhoerungFehlt ∧
    einspruch true true .offen = .offen ∧ einspruch false true .ja = .keine ∧ einspruch true false .ja = .keine := by decide

/-- **Befund (§ 749 Abs 4, 5):** Eine Abrede gegen Abs 1 oder 2 ist nichtig, wo § 749 gilt; bei Bergungs- oder Schleppdampfern trifft Abs 4 sie nicht. -/
theorem bergelohn_abrede_beispiele :
    abredeNichtig (anwendbar749 .unternehmensgesetzbuch .nein .ja .nein) .ja = .ja ∧
    abredeNichtig (anwendbar749 .unternehmensgesetzbuch .nein .ja .ja) .ja = .nein ∧
    abredeNichtig (anwendbar749 .unternehmensgesetzbuch .nein .ja .nein) .nein = .nein ∧
    abredeNichtig (anwendbar749 .unternehmensgesetzbuch .nein .ja .offen) .ja = .offen ∧
    abredeNichtig (anwendbar749 .uebereinkommen .nein .ja .nein) .ja = .nein := by decide

theorem lebensretter_beispiele :
    lebensretter .ja .ja .ja = .billigerAnteilAnFremderVerguetung ∧ lebensretter .ja .ja .nein = .keinerNach750 ∧
    lebensretter .nein .ja .ja = .keinerNach750 ∧ lebensretter .ja .nein .ja = .keinerNach750 ∧ lebensretter .ja .offen .ja = .offen ∧
    restFuerDieRetter 1000 100 = some 900 ∧ restFuerDieRetter 1000 1000 = some 0 ∧ restFuerDieRetter 1000 1001 = none ∧
    mussLohnEntrichten .ja = .nein ∧ mussLohnEntrichten .nein = .offen := by decide

end AustrianLawLean.UGB.BergelohnVerteilung
