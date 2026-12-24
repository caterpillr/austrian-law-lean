import AustrianLawLean.AussStrG.Uebergangsrecht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Vorab-Vereinbarungen über die Aufteilung (§ 97 EheG)

Vereinbarungen im Voraus brauchen beim Ersparten und bei der Ehewohnung den Notariatsakt, beim übrigen Gebrauchsvermögen die
Schriftform. Das Gericht darf nur unter engen Voraussetzungen abweichen; bei der Ehewohnung nur bei der Nutzung, bei einer
Errungenschaftswohnung aber eine Ausgleichszahlung auferlegen. Für Vereinbarungen im Zusammenhang mit dem Scheidungsverfahren
gelten diese Regeln nicht.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 97 (`NOR40108872`), seit 1.
Jänner 2010 für Anträge oder Klagen nach dem 31. Dezember 2009 (Art 18 § 3 BGBl I 75/2009, `AussStrG.Uebergangsrecht.neu2009Nr75`);
die frühere Fassung (`NOR12024838`) verbot den Verzicht auf den Anspruch am Gebrauchsvermögen.

Zitate:
* **§ 97 EheG** (`NOR40108872`): „(1) Vereinbarungen, die im Voraus die Aufteilung ehelicher Ersparnisse oder die Aufteilung der Ehewohnung regeln, bedürfen zu ihrer Rechtswirksamkeit der Form eines Notariatsaktes. Vereinbarungen, die im Voraus die Aufteilung des übrigen ehelichen Gebrauchsvermögens regeln, bedürfen der Schriftform. (2) Von einer im Voraus geschlossenen Vereinbarung über die Aufteilung der ehelichen Ersparnisse und des ehelichen Gebrauchsvermögens mit Ausnahme der Ehewohnung kann das Gericht bei der Aufteilung nur abweichen, soweit die Vereinbarung in einer Gesamtbetrachtung des in die Aufteilung einzubeziehenden Vermögens im Zeitpunkt der Aufteilungsentscheidung einen Teil unbillig benachteiligt, sodass ihm die Zuhaltung unzumutbar ist. (3) Von einer im Voraus geschlossenen Vereinbarung über die Nutzung der Ehewohnung durch einen Ehegatten kann das Gericht bei der Aufteilung nur abweichen, soweit der andere Ehegatte oder ein gemeinsames Kind seine Lebensbedürfnisse nicht hinreichend decken kann oder eine deutliche Verschlechterung seiner Lebensverhältnisse hinnehmen müsste. (4) Weicht das Gericht von einer im Voraus geschlossenen Vereinbarung ab, ist insbesondere auf die Gestaltung der ehelichen Lebensverhältnisse, die Dauer der Ehe sowie darauf Bedacht zu nehmen, inwieweit der Vereinbarung eine rechtliche Beratung vorangegangen ist und in welcher Form sie geschlossen wurde. (5) Die Abs. 1 bis 4 gelten nicht für solche Vereinbarungen, die die Ehegatten im Zusammenhang mit dem Verfahren auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe geschlossen haben.“
* **§ 97 Abs 1 EheG alte Fassung** (`NOR12024838`): „(1) Auf den Anspruch auf Aufteilung ehelichen Gebrauchsvermögens nach den §§ 81
  bis 96 kann im voraus rechtswirksam nicht verzichtet werden. Verträge, die die Aufteilung ehelicher Ersparnisse im voraus regeln,
  bedürfen zu ihrer Rechtswirksamkeit der Form eines Notariatsaktes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 97: 41 Treffer (30 gelesen); die übrigen sind nicht gelesen.
* **OGH RS0135264** (`ECLI:AT:OGH0002:2024:RS0135264`, 1Ob95/24p): »Ob Unzumutbarkeit iSd § 97 Abs 2 EheG vorliegt, ist durch einen Vergleich der Aufteilungsergebnisse mit und ohne Beachtung der Vereinbarung zu ermitteln ("Kontroll- bzw Parallelrechnung").«
* **OGH RS0135265** (`ECLI:AT:OGH0002:2024:RS0135265`, 1Ob95/24p): »Das Gericht kann von einer Vereinbarung über die Aufteilung einer Ehewohnung nach § 97 Abs 2 und Abs 3 EheG auch bei grober Unbilligkeit nur in Bezug auf die Nutzung dieser Wohnung abweichen.«
* **OGH RS0113794** (`ECLI:AT:OGH0002:2000:RS0113794`, 7Ob47/99h): »Für eine Aufteilungsvereinbarung nach § 97 Abs 2 EheG ist auch die Schriftform nicht gesetzlich vorgeschrieben.«
* **OGH RS0057619** (`ECLI:AT:OGH0002:1980:RS0057619`, 1Ob685/80): »"Unmittelbar" ist der Zusammenhang dann, wenn er nicht durch irgendwelche Zwischenursachen (zB vorübergehende Versöhnung) beseitigt wurde. Steht ein unmittelbarer Zusammenhang in diesem Sinne fest, ist es unerheblich, ob zwischen der Vereinbarung und der tatsächlichen Ehescheidung einige Monate vergehen und ob die Scheidung letztlich auf Grund des Verhaltens des sich nun an die Vereinbarung nicht voll gebunden erachtenden Vertragspartners nicht nach § 55 a EheG, sondern nach § 49 EheG erfolgte.«
* **OGH RS0057710** (`ECLI:AT:OGH0002:1990:RS0057710`, 4Ob546/90): »Bei der Beurteilung des Zusammenhanges nach § 97 Abs 2 EheG kommt es nicht auf die zeitliche Nähe, sondern nur auf den ursächlichen Zusammenhang an, nämlich auf die beim Abschluss der Vereinbarung vorhandene - wenn auch einseitige - Absicht, auf Scheidung zu klagen, oder auf die beiderseitige Absicht, sich einvernehmlich scheiden zu lassen. Ab dem Entstehen dieser Absicht ist eine außergerichtliche und formlose Vereinbarung - durch die künftige richterliche Ehescheidung aufschiebend bedingt - wirksam, sofern nur zwischen dem Abschluss einer solchen Vereinbarung und dem später geltend gemachten Scheidungsgrund ein Zusammenhang besteht.«
* **OGH RS0125296** (`ECLI:AT:OGH0002:2009:RS0125296`, 1Ob119/09w): »Die ursprüngliche Unwirksamkeit einer Vereinbarung nach § 97 Abs 1 Satz 1 EheG über die Ehewohnung kann dann nachträglich wegfallen, wenn das Objekt zum Zeitpunkt der Trennung der Ehegatten den Charakter als Ehewohnung endgültig verloren hat. Dann gilt das Objekt nämlich nicht mehr als Ehewohnung, sondern als gewöhnliche eheliche Ersparnis, deren Aufteilung nach § 97 Abs 1 Satz 2 EheG zulässigerweise mit Notariatsakt geregelt werden kann.«
* **OGH RS0057629** (`ECLI:AT:OGH0002:1980:RS0057629`, 1Ob685/80): »Daß auf den Anspruch auf Aufteilung ehelichen Gebrauchsvermögens im voraus rechtswirksam nicht verzichtet werden kann, muß auch für einen Ausgleichsanspruch gelten, wenn zwar die Ehewohnung einem der Ehegatten überlassen wurde und überlassen bleiben soll, aber wegen Verletzung der Aufteilungsgrundsätze eine Ausgleichszahlung billig erscheint.«

Im Volltext gelesen: **OGH 1 Ob 95/24p** (24. 10. 2024, `ECLI:AT:OGH0002:2024:0010OB00095.24P.1024.000`), Punkt 8.2: »Bildet die Ehewohnung aber ganz oder teilweise eheliche Errungenschaft, so ist unter den Voraussetzungen des § 97 Abs 2 EheG die Auferlegung einer Ausgleichszahlung möglich.«

Einordnung: RS0135265 mit Punkt 8.2: über die Ehewohnung selbst (die rechtliche Zuordnung) darf auch bei grober Unbilligkeit nicht
abgewichen werden, wohl aber über die Nutzung (Abs 3); ist sie ganz oder teilweise eheliche Errungenschaft, kann eine
Ausgleichszahlung auferlegt werden (`abweichung97`, Ausgang `ausgleichszahlung`), auch wenn die Vereinbarung selbst auf sie
verzichtet (im entschiedenen Fall).
RS0135264: Kontrollrechnung beim Gesamtvergleich. RS0113794: für Vereinbarungen im Zusammenhang mit dem Verfahren auch keine
Schriftform. RS0057619: „unmittelbarer“ Zusammenhang mit dem Verfahren (Eingabe `imVerfahren`).

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

Offene Wortfragen (Lesarten des Modells):
* Abs 2 nimmt die Ehewohnung aus; dass deren rechtliche Zuordnung nicht abweichbar ist, eine Ausgleichszahlung für den
  Errungenschaftsanteil aber möglich, folgt aus 1 Ob 95/24p (die Lehre ist laut Entscheidung uneinig).

## Annahmen

* Ein Notariatsakt erfüllt auch die Schriftform.
* Abs 2 bis 4 gibt es erst in der Fassung 2009 (Antrag oder Klage nach dem 31. Dezember 2009); davor regelt § 97 kein Abweichen
  (`nichtGeregelt`). Ob das Gericht nach früherer Rechtsprechung abweichen konnte, ist nicht geprüft.
* Nach der alten Fassung sind Vereinbarungen über Gebrauchsvermögen, die kein Verzicht sind, nicht geregelt: offen.

## Nicht modelliert

* Die Gesichtspunkte beim Abweichen (Abs 4: Lebensverhältnisse, Dauer der Ehe, Beratung, Form) und die Höhe der Ausgleichszahlung.
* Andere Gründe, aus denen eine Vereinbarung nicht gilt (etwa § 879 ABGB), auch bei Vereinbarungen nach Abs 5.

Die 1978 eingeführten Aufteilungsbestimmungen gelten nicht für ältere Scheidungen (Art XXIII § 3 Abs 5 BGBl 280/1978); die
Weiche steht am Eingang in `EheG.Aufteilung.aufteilbarNach81`, die Funktionen hier setzen sie voraus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 97 EheG (Form und Abweichung bei Vorab-Vereinbarungen) | `ehegFormDerVorabVereinbarung`, `ehegAbweichungWohnungNurNutzung`, `ehegVerfahrensvereinbarungKeinAbweichen`, `abweichung97_monoton`

namespace AustrianLawLean.EheG.AufteilungVertraege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was die Vereinbarung regelt. -/
inductive Gegenstand where
  | ersparnisse
  | ehewohnung
  | uebrigesGebrauchsvermoegen
  deriving DecidableEq, Repr

/-- Die Form, in der sie geschlossen wurde. -/
inductive Form where
  | muendlich
  | schriftlich
  | notariatsakt
  deriving DecidableEq, Repr

/-- § 97 Abs 1 und 5: Steht § 97 Abs 1 der Form nach nicht entgegen? `ja` heißt nur das, nicht, dass die Vereinbarung wirksam ist:
    Für die einvernehmliche Scheidung verlangt § 55a Abs 2 EheG eine schriftliche Vereinbarung, vor Gericht geschlossen. `antrag`: Tag des Antrags oder der Klage (Fassung);
    `imVerfahren`: im Zusammenhang mit dem Verfahren auf Scheidung, Aufhebung oder Nichtigerklärung geschlossen (dann gelten Abs 1
    bis 4 nicht).
    * @key 10001871/p97/abs1/satz1
    * @key 10001871/p97/abs1/satz2
    * @key 10001871/p97/abs5 -/
def formWirksam (antrag : Datum) (imVerfahren : Bool) (g : Gegenstand) (f : Form) : Wertung :=
  if imVerfahren then .ja
  else if AustrianLawLean.AussStrG.Uebergangsrecht.neu2009Nr75 antrag then
    match g with
    | .ersparnisse => .ofBool (f == .notariatsakt)
    | .ehewohnung => .ofBool (f == .notariatsakt)
    | .uebrigesGebrauchsvermoegen => .ofBool (f != .muendlich)
  else match g with
    | .ersparnisse => .ofBool (f == .notariatsakt)
    | _ => .offen

/-- Ausgang der Frage, ob das Gericht von der Vorab-Vereinbarung abweichen darf. -/
inductive Abweichung where
  /-- Antrag vor dem 1. Jänner 2010: § 97 alte Fassung regelt kein Abweichen. -/
  | nichtGeregelt
  /-- Kein Abweichen nach § 97 Abs 2 bis 4 (aus anderen Gründen kann die Vereinbarung trotzdem nicht gelten). -/
  | keinAbweichen
  /-- Das Gericht kann abweichen. -/
  | abweichen
  /-- Die Zuordnung der Ehewohnung bleibt, eine Ausgleichszahlung ist möglich. -/
  | ausgleichszahlung
  | offen
  deriving DecidableEq, Repr

open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

instance : Verfeinerbar Abweichung := Verfeinerbar.flach Abweichung.offen

/-- Aus einer Wertung: `ja` gibt `ausgang`, `nein` kein Abweichen, `offen` offen. -/
def ehegAusWertung (ausgang : Abweichung) : Wertung → Abweichung
  | .ja => ausgang
  | .nein => .keinAbweichen
  | .offen => .offen

/-- § 97 Abs 2, 3 und 5: Darf das Gericht von der Vorab-Vereinbarung abweichen? `antrag`: Tag des Antrags oder der Klage;
    `imVerfahren`: im Zusammenhang mit dem Verfahren auf Scheidung, Aufhebung oder Nichtigerklärung geschlossen (Abs 5: Abs 1 bis 4
    gelten nicht). Ersparnisse und übriges Gebrauchsvermögen: bei unbilliger Benachteiligung, so dass das Zuhalten unzumutbar ist
    (`unbillig`, `unzumutbar`). Nutzung der Ehewohnung (`nurNutzung`): wenn der andere oder ein gemeinsames Kind den Bedarf nicht
    decken kann oder sich die Lebensverhältnisse deutlich verschlechtern. Sonst über die Ehewohnung kein Abweichen, außer sie ist
    ganz oder teilweise eheliche Errungenschaft (`errungenschaft`): dann unter den Voraussetzungen des Abs 2 eine Ausgleichszahlung
    (OGH 1 Ob 95/24p).
    * @key 10001871/p97/abs2
    * @key 10001871/p97/abs3
    * @key 10001871/p97/abs5
    * @nicht-modelliert 10001871/p97/abs4: Abwägungsgesichtspunkte beim Abweichen -/
def abweichung97 (antrag : Datum) (imVerfahren : Bool) (g : Gegenstand) (nurNutzung errungenschaft : Bool)
    (unbillig unzumutbar bedarfNichtGedeckt verschlechterung : Wertung) : Abweichung :=
  if !AustrianLawLean.AussStrG.Uebergangsrecht.neu2009Nr75 antrag then .nichtGeregelt
  else if imVerfahren then .keinAbweichen
  else match g with
    | .ehewohnung =>
      if nurNutzung then ehegAusWertung .abweichen (Wertung.oder bedarfNichtGedeckt verschlechterung)
      else if errungenschaft then ehegAusWertung .ausgleichszahlung (Wertung.und unbillig unzumutbar)
      else .keinAbweichen
    | _ => ehegAusWertung .abweichen (Wertung.und unbillig unzumutbar)

/-- Eine entschiedene Wertung führt zum selben Ausgang, wie sie weiter verfeinert wird. -/
theorem ehegAusWertung_monoton (a : Abweichung) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    ehegAusWertung a w = .offen ∨ ehegAusWertung a w = ehegAusWertung a w' := by
  rcases h with h | h
  · subst h; exact Or.inl rfl
  · subst h; exact Or.inr rfl

/-- Verfeinert man die Wertungen, ändert sich ein entschiedener Ausgang nicht. -/
theorem abweichung97_monoton (antrag : Datum) (imVerfahren : Bool) (g : Gegenstand) (nurNutzung errungenschaft : Bool) :
    Monoton (fun p : Wertung × Wertung × Wertung × Wertung =>
      abweichung97 antrag imVerfahren g nurNutzung errungenschaft p.1 p.2.1 p.2.2.1 p.2.2.2) := by
  intro p q h
  have hu := Wertung.und_mono h.1 h.2.1
  have ho := Wertung.oder_mono h.2.2.1 h.2.2.2
  show abweichung97 antrag imVerfahren g nurNutzung errungenschaft p.1 p.2.1 p.2.2.1 p.2.2.2 = .offen ∨
    abweichung97 antrag imVerfahren g nurNutzung errungenschaft p.1 p.2.1 p.2.2.1 p.2.2.2 =
      abweichung97 antrag imVerfahren g nurNutzung errungenschaft q.1 q.2.1 q.2.2.1 q.2.2.2
  unfold abweichung97
  cases AustrianLawLean.AussStrG.Uebergangsrecht.neu2009Nr75 antrag <;> cases imVerfahren <;>
    cases g <;> cases nurNutzung <;> cases errungenschaft <;>
    first
      | exact Or.inr rfl
      | exact ehegAusWertung_monoton _ hu
      | exact ehegAusWertung_monoton _ ho

/-- Notariatsakt bei Ersparnissen und Wohnung, sonst Schriftform; alte Fassung offen außer bei Ersparnissen. -/
theorem ehegFormDerVorabVereinbarung :
    formWirksam ⟨2020, 1, 1⟩ false .ersparnisse .schriftlich = .nein ∧
    formWirksam ⟨2020, 1, 1⟩ false .ersparnisse .notariatsakt = .ja ∧
    formWirksam ⟨2020, 1, 1⟩ false .ehewohnung .schriftlich = .nein ∧
    formWirksam ⟨2020, 1, 1⟩ false .uebrigesGebrauchsvermoegen .schriftlich = .ja ∧
    formWirksam ⟨2020, 1, 1⟩ false .uebrigesGebrauchsvermoegen .muendlich = .nein ∧
    formWirksam ⟨2020, 1, 1⟩ true .ersparnisse .muendlich = .ja ∧
    formWirksam ⟨2009, 12, 31⟩ false .ehewohnung .notariatsakt = .offen ∧
    formWirksam ⟨2009, 12, 31⟩ false .ersparnisse .schriftlich = .nein ∧
    formWirksam ⟨2009, 12, 31⟩ false .ersparnisse .notariatsakt = .ja ∧ formWirksam ⟨2020, 1, 1⟩ false .ersparnisse .muendlich = .nein ∧
    formWirksam ⟨2010, 1, 1⟩ false .ehewohnung .notariatsakt = .ja := by decide

/-- Bei der Ehewohnung die Nutzung nach Abs 3, die Zuordnung nie, eine Errungenschaft nur gegen Ausgleich; beim Übrigen braucht
    es beide Voraussetzungen; vor 2010 regelt § 97 nichts. -/
theorem ehegAbweichungWohnungNurNutzung :
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung false false .ja .ja .ja .ja = .keinAbweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung false true .ja .ja .nein .nein = .ausgleichszahlung ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung false true .ja .nein .ja .ja = .keinAbweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung false true .offen .ja .nein .nein = .offen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung true false .nein .nein .ja .nein = .abweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung true false .nein .nein .nein .ja = .abweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung true true .ja .ja .nein .nein = .keinAbweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ersparnisse false false .ja .ja .nein .nein = .abweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ersparnisse false false .ja .nein .ja .ja = .keinAbweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .uebrigesGebrauchsvermoegen true true .nein .ja .ja .ja = .keinAbweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ersparnisse false false .ja .offen .nein .nein = .offen ∧
    abweichung97 ⟨2010, 1, 1⟩ false .ersparnisse false false .ja .ja .nein .nein = .abweichen ∧
    abweichung97 ⟨2009, 12, 31⟩ false .ersparnisse false false .ja .ja .ja .ja = .nichtGeregelt ∧
    abweichung97 ⟨2009, 12, 31⟩ true .ehewohnung true true .ja .ja .ja .ja = .nichtGeregelt := by decide

/-- Abs 5: Bei Vereinbarungen im Zusammenhang mit dem Verfahren kein Abweichen nach Abs 2 bis 4. -/
theorem ehegVerfahrensvereinbarungKeinAbweichen (g : Gegenstand) (n e : Bool) (a b c d : Wertung) :
    abweichung97 ⟨2020, 1, 1⟩ true g n e a b c d = .keinAbweichen := by
  simp [abweichung97, show AustrianLawLean.AussStrG.Uebergangsrecht.neu2009Nr75 ⟨2020, 1, 1⟩ = true from by decide]

end AustrianLawLean.EheG.AufteilungVertraege
