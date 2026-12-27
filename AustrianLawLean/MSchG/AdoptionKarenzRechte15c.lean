import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Ablaufhemmung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Mutterschutzgesetz 1979: Karenz nach Adoption, Arbeit und Rechte während der Karenz (§§ 15c, 15e, 15f, 15g)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 15c (`NOR40178146`), § 15e (`NOR40022209`), § 15f (`NOR40262512`), § 15g (`NOR40119796`).

§ 15f Abs 4a ist seit dem 5. 7. 2024 in Kraft. Übergangsfälle richten sich nach früheren Fassungen: NOR40154092 (zu § 15c),
NOR40022210, NOR40215892 und NOR40255814 (zu § 15f).

Übergang (§ 40 MSchG): § 15c Abs 1 und 3 in der heutigen Fassung gilt seit 1. 1. 2016 (Abs 24), Abs 2 ebenso (Abs 25);
§ 15f Abs 1 Satz 3 nach Geburten und Adoptionen ab 1. 8. 2019 (Abs 29) und ab 1. 11. 2023 samt Abs 1a (Abs 32);
§ 15f Abs 4a ab dem Tag nach der Kundmachung von BGBl. I Nr. 64/2024 (Abs 34); § 15g seit 1. 8. 2010 (Abs 17).
§ 15 Abs 1, 1a, 3a und § 15a Abs 1 in der Fassung BGBl. I Nr. 115/2023 gelten für Geburten, Adoptionen und
Pflegeübernahmen ab 1. 11. 2023 (Abs 32); davor reichte die Karenz bis zum Ablauf des zweiten Lebensjahres. Maßgeblich
ist bei Adoption und Pflege der Tag der Aufnahme (`massgeblicherTag`).

Zitate:
* **§ 15c Abs 1 und 2 MSchG:** „Eine Dienstnehmerin, die ein Kind, welches das zweite Lebensjahr noch nicht vollendet
  hat,“ „an Kindes Statt angenommen hat (Adoptivmutter) oder“ „ein Kind in unentgeltliche Pflege genommen hat
  (Pflegemutter)“ „und die mit dem Kind im selben Haushalt lebt, hat Anspruch auf Karenz.“ „Die §§ 15 bis 15b sind mit
  folgenden Abweichungen anzuwenden:“ „Die Karenz nach den §§ 15 und 15a beginnt mit dem Tag der Annahme an Kindes Statt
  oder der Übernahme in unentgeltliche Pflege oder im Anschluss an eine Karenz des anderen Elternteils, Adoptiv- oder
  Pflegeelternteils, im Falle des § 15 Abs. 3 dritter Satz auch zu einem späteren Zeitpunkt;“ „nimmt die Dienstnehmerin
  ihre Karenz nach den §§ 15 und 15a unmittelbar ab dem Tag der Annahme an Kindes Statt oder der Übernahme in
  unentgeltliche Pflege in Anspruch, hat sie Beginn und Dauer der Karenz dem Dienstgeber unverzüglich bekannt zu geben;“
  „nimmt eine Dienstnehmerin ein Kind nach Ablauf des 18. Lebensmonates, jedoch vor Vollendung des zweiten Lebensjahres an
  Kindes Statt an oder in unentgeltliche Pflege, kann sie Karenz bis zu sechs Monaten auch über das zweite Lebensjahr
  hinaus in Anspruch nehmen;“
* **§ 15c Abs 3 und 4 MSchG:** „Nimmt die Dienstnehmerin ein Kind nach Ablauf des zweiten Lebensjahres, jedoch vor Ablauf
  des siebenten Lebensjahres des Kindes an Kindes Statt an oder in unentgeltliche Pflege, hat die Dienstnehmerin Anspruch
  auf Karenz in der Dauer von sechs Monaten.“ „Die Karenz beginnt mit dem Tag der Annahme an Kindes Statt oder der
  Übernahme in unentgeltliche Pflege oder im Anschluss an eine Karenz des anderen Elternteils, Adoptiv- oder
  Pflegeelternteils, im Falle des § 15 Abs. 3 dritter Satz auch zu einem späteren Zeitpunkt.“ „Die §§ 10, 11, 12 Abs. 1,
  2 und 4, 13 und 16 sind auf Karenz nach Abs. 1 und 3 mit der Maßgabe anzuwenden, dass anstelle der Bekanntgabe der
  Schwangerschaft (§ 10 Abs. 2) die Mitteilung von der Annahme an Kindes Statt oder von der Übernahme in Pflege tritt; in
  beiden Fällen muss mit der Mitteilung das Verlangen auf Gewährung einer Karenz verbunden sein.“
* **§ 15e MSchG:** „Die Dienstnehmerin kann neben ihrem karenzierten Dienstverhältnis eine geringfügige Beschäftigung
  ausüben, bei der das gebührende Entgelt im Kalendermonat den im § 5 Abs. 2 Z 2 des Allgemeinen
  Sozialversicherungsgesetzes genannten Betrag nicht übersteigt.“ „Weiters kann die Dienstnehmerin neben ihrem
  karenzierten Dienstverhältnis mit ihrem Dienstgeber für höchstens 13 Wochen im Kalenderjahr eine Beschäftigung über die
  Geringfügigkeitsgrenze hinaus vereinbaren.“ „Wird Karenz nicht während des gesamten Kalenderjahres in Anspruch genommen,
  kann eine solche Beschäftigung nur im aliquoten Ausmaß vereinbart werden.“ „Mit Zustimmung des Dienstgebers kann eine
  Beschäftigung im Sinne des Abs. 2 auch mit einem anderen Dienstgeber vereinbart werden.“
* **§ 15f Abs 1 und 1a MSchG:** „Die Dienstnehmerin behält den Anspruch auf sonstige, insbesondere einmalige Bezüge im
  Sinne des § 67 Abs. 1 des Einkommenssteuergesetzes 1988 in den Kalenderjahren, in die Zeiten einer Karenz fallen, in dem
  Ausmaß, das dem Teil des Kalenderjahres entspricht, in den keine derartigen Zeiten fallen.“ „Für die Dienstnehmerin
  günstigere Regelungen werden dadurch nicht berührt.“ „Zeiten der Karenz werden bei Rechtsansprüchen, die sich nach der
  Dauer der Dienstzeit richten, für jedes Kind in vollem in Anspruch genommenen Umfang bis zur maximalen Dauer gemäß den
  § 15 Abs. 1, 1a und 3a, § 15a Abs. 1 und § 15c Abs. 2 Z 3 und Abs. 3 angerechnet.“ „Der Ablauf von laufenden
  gesetzlichen, kollektivvertraglichen und vertraglichen Verjährungs- und Verfallfristen betreffend Ansprüche aus dem
  Dienstverhältnis, die die Dienstnehmerin zu Beginn einer Karenz bereits erworben hat, bleibt bis zum Ablauf von zwei
  Wochen nach Ende der Karenz gehemmt.“
* **§ 15f Abs 2 bis 5 MSchG:** „Fallen in das jeweilige Dienstjahr Zeiten einer Karenz, so gebührt ein Urlaub, soweit
  dieser noch nicht verbraucht worden ist, in dem Ausmaß, das dem um die Dauer der Karenz verkürzten Dienstjahr
  entspricht.“ „Ergeben sich bei der Berechnung des Urlaubsausmaßes Teile von Werktagen, so sind diese auf ganze Werktage
  aufzurunden.“ „Der Dienstgeber hat der Dienstnehmerin auf Verlangen eine von der Dienstnehmerin mit zu unterfertigende
  Bestätigung auszustellen,“ „dass sie keine Karenz in Anspruch nimmt, oder“ „über Beginn und Dauer der Karenz.“ „Die
  Karenz endet vorzeitig, wenn der gemeinsame Haushalt mit dem Kind aufgehoben wird und der Dienstgeber den vorzeitigen
  Antritt des Dienstes begehrt.“ „Ein vorzeitiges Ende der Karenz kann nicht vereinbart werden, wenn der Dienstnehmerin
  bereits ein Freistellungszeugnis nach § 3 Abs. 3 ausgestellt wurde und sie nach dem Ende der Karenz bei Vorlage des
  Zeugnisses nicht beschäftigt werden dürfte.“ „Die Dienstnehmerin hat in der Vereinbarung schriftlich zu bestätigen, dass
  ihr kein Freistellungszeugnis nach § 3 Abs. 3 ausgestellt wurde.“
* **§ 15g MSchG:** „Während einer Karenz hat der Dienstgeber die Dienstnehmerin über wichtige Betriebsgeschehnisse, die
  die Interessen der karenzierten Dienstnehmerin berühren, insbesondere Insolvenzverfahren, betriebliche
  Umstrukturierungen und Weiterbildungsmaßnahmen zu informieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz, Rechtssätze mit der Norm `MuttSchG §15c`, `§15e`, `§15f` (so führt das RIS das
Mutterschutzgesetz; `MSchG` ist dort das Markenschutzgesetz): § 15c 2 Treffer, § 15e 4, § 15f 1. Zu § 15g nach Rechtssätzen
nichts gesucht außer unter `MSchG 1979 §15g` (0 Treffer). Nicht abgefragt: VwGH und VfGH. Die Treffer:

* RS0111912 (ECLI:AT:OGH0002:1999:RS0111912) und RS0111984 (ECLI:AT:OGH0002:1999:RS0111984): beide zur Teilzeit nach
  einer früheren Fassung des § 15c, nicht zur heutigen Karenz nach Adoption.
* RS0122107 (ECLI:AT:OGH0002:2007:RS0122107): geringfügige Beschäftigung beim selben Arbeitgeber neben einem vor 2003
  begründeten karenzierten Dienstverhältnis und Abfertigungsanwartschaft.
* RS0121809 (ECLI:AT:OGH0002:2007:RS0121809): »Vereinbaren die Parteien keine Befristung« der Beschäftigung über die
  Geringfügigkeitsgrenze nach § 15e Abs 2, so kann nach dem Rechtssatz nur deshalb, solange nicht feststeht, dass sie
  länger als 13 Wochen gedauert hat, nicht von einer Fristüberschreitung ausgegangen werden.
* RS0070667 (ECLI:AT:OGH0002:1988:RS0070667) und RS0070859 (ECLI:AT:OGH0002:1987:RS0070859): zur Verkürzung des Urlaubs
  nach einer früheren Fassung und Bezifferung; nicht verwendet.
* RS0125831 (ECLI:AT:OGH0002:2010:RS0125831), zu § 15f in einer früheren Fassung: »Obwohl Zeiten einer Mutterschaftskarenz
  bei der Ermittlung der Dauer der dienstzeitabhängigen Ansprüche grundsätzlich nicht zu berücksichtigen sind, ist bei
  Inanspruchnahme eines Karenzurlaubes weiterhin vom aufrechten Bestand des Dienstverhältnisses auszugehen, weshalb die
  Zeiten der tatsächlichen (aktiven) Beschäftigung bei der Ermittlung der Beschäftigungsdauer für den Abfertigungsanspruch
  zusammenzurechnen sind.«

## Spannungen

### Die Karenz nach dem zweiten Lebensjahr ohne gemeinsamen Haushalt

**Art:** Ergänzung

**Wortlaut:** § 15c Abs 1 verlangt den gemeinsamen Haushalt. Abs 3 nennt ihn nicht, und Abs 2 verweist auf die
§§ 15 bis 15b.

**Rechtsprechung:** Kein Rechtssatz gefunden (Abfrage oben).

**Modell:** Ab dem zweiten Geburtstag ohne gemeinsamen Haushalt ist das Ergebnis offen (`anspruchKarenz`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob „höchstens 13 Wochen“ nach Kalenderwochen oder nach Tagen zählen und wie das aliquote Ausmaß gerundet wird.
* Ob die Sonderzahlung nach Tagen oder nach vollen Monaten aliquotiert wird; das Modell rechnet in Tagen.
* Was gilt, wenn ein Freistellungszeugnis ausgestellt ist, sie nach der Karenz aber beschäftigt werden dürfte: Die
  Bestätigung nach Abs 4a Satz 2 ginge dann nicht richtig.

## Befunde

* **Wer weder alleinerziehend ist noch teilt, bekommt bei Adoption mit 17 Monaten weniger Karenz als mit 19.** Kurz vor
  dem Ende des 18. Lebensmonats reicht die Karenz nur bis zum 22. Lebensmonat; danach gibt es bis zu sechs Monate, auch
  über den zweiten Geburtstag hinaus. Bei Teilung oder alleinerziehend reicht sie davor bis zum 24. Lebensmonat
  (`mschg_adoption_stufe`).
* **Ein Kind zwischen zwei und sieben Jahren bringt genau sechs Monate Karenz.** Wird ein Kind zwischen dem Ende des 18.
  Lebensmonats und dem zweiten Geburtstag aufgenommen, sind es höchstens sechs Monate (`mschg_adoption_stufe`).
* **Geringfügig geht ohne Zustimmung, auch bei einem anderen Arbeitgeber.** Die Zustimmung verlangt Abs 3 nur für die
  Beschäftigung über der Grenze (`mschg_karenz_nebenbei`).
* **13 Wochen nur anteilig.** Wer nur einen Teil des Jahres in Karenz ist, darf nur anteilig vereinbaren; dazwischen liegt
  ein Spielraum, den das Gesetz offen lässt (`mschg_karenz_nebenbei`). Das Kinderbetreuungsgeld hat eigene
  Zuverdienstgrenzen (KBGG); diese Regel sagt darüber nichts.
* **Die Anrechnung hängt am Geburtsdatum.** Bei Kindern, die vor dem 1. 8. 2019 geboren oder angenommen wurden, zählt
  nach dem Gesetz nur die erste Karenz im Dienstverhältnis, höchstens zehn Monate und nur für Kündigungsfrist,
  Entgeltfortzahlung und Urlaubsausmaß; mehr nur nach Vereinbarung (`mschg_anrechnung`).

**Annahmen:**

1. „Vollendet“ und „Ablauf“: Am Geburtstag oder am Monatstag selbst ist die Grenze offen, davor und danach steht sie fest.
2. Teile des Kalenderjahres und des Dienstjahres werden in Kalendertagen gerechnet; die 13 Wochen als 91 Tage.
3. Beim Urlaub wird das Ausmaß des vollen Jahres (30 oder 36 Werktage, UrlG) vorgegeben.
4. Bei Adoptionen und Übernahmen vor dem 1. 1. 2016 sagt das Modell nichts (andere Fassung).
5. Die Regeln über die Karenz gelten hier für private Arbeitsverhältnisse. Für öffentlich-rechtliche Dienstnehmerinnen
   sieht § 23 Abs 13 bis 14 anderes vor (statt § 15f Abs 4: Beurlaubung; § 15f Abs 4a mit Maßgabe; § 15e Abs 2 nicht für
   Richterinnen).

## Nicht modelliert

* @nicht-modelliert p15c/abs2/satz1: Verweis auf die §§ 15 bis 15b mit den folgenden Abweichungen.
* @nicht-modelliert p15c/abs2/z4: Wortersetzung (Vater durch anderen Elternteil).
* @nicht-modelliert p15e/abs1/satz2: Folge ohne Berechnung (eine Pflichtverletzung wirkt nicht auf das karenzierte
  Dienstverhältnis).
* @nicht-modelliert p15e/abs1/satz3: Pflicht zur Vereinbarung vor jedem Einsatz; keine Folge genannt.
* @nicht-modelliert p15f/abs5: Pflicht zur Bekanntgabe und zum Wiederantritt; keine Folge genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15c, 15e, 15f, 15g MSchG, OGH RS0125831, RS0121809 | `mschg_adoption_stufe`, `mschg_anrechnung`

namespace AustrianLawLean.MSchG.AdoptionKarenzRechte15c

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-! ## Karenz nach Annahme an Kindes Statt oder Übernahme in Pflege (§ 15c) -/

/-- Wie das Kind aufgenommen wurde. Nur die Adoption und die unentgeltliche Pflege fallen unter § 15c. -/
inductive Aufnahme where
  | adoption
  | pflegeUnentgeltlich
  | pflegeEntgeltlich
  deriving DecidableEq, Repr

/-- In welche Altersstufe fällt die Aufnahme? -/
inductive Stufe where
  /-- Bis zum Ablauf des 18. Lebensmonats. -/
  | bisAchtzehnMonate
  /-- Am Monatstag, an dem der 18. Lebensmonat abläuft: offen. -/
  | grenzeAchtzehn
  /-- Nach Ablauf des 18. Lebensmonats, vor Vollendung des zweiten Lebensjahres. -/
  | achtzehnBisZwei
  /-- Am zweiten Geburtstag: beide Regeln kommen in Betracht. -/
  | grenzeZwei
  /-- Nach dem zweiten und vor Ablauf des siebenten Lebensjahres. -/
  | zweiBisSieben
  /-- Am siebenten Geburtstag: offen. -/
  | grenzeSieben
  /-- Nach dem siebenten Geburtstag. -/
  | ueberSieben
  deriving DecidableEq, Repr

/-- § 15c Abs 1, 2 Z 3 und 3: Die Altersstufe am Tag der Aufnahme. `none`: Aufnahme vor der Geburt.
    @key p15c/abs1/satz1, p15c/abs2/z3, p15c/abs3/satz1 -/
def stufe (geburt aufnahme : Datum) : Option Stufe :=
  if Datum.lt aufnahme geburt then none
  else
    let m18 := Datum.plusMonate geburt 18
    let j2 := Datum.geburtstag geburt 2
    let j7 := Datum.geburtstag geburt 7
    some
      (if Datum.lt aufnahme m18 then .bisAchtzehnMonate
       else if aufnahme = m18 then .grenzeAchtzehn
       else if Datum.lt aufnahme j2 then .achtzehnBisZwei
       else if aufnahme = j2 then .grenzeZwei
       else if Datum.lt aufnahme j7 then .zweiBisSieben
       else if aufnahme = j7 then .grenzeSieben
       else .ueberSieben)

/-- § 15c Abs 1 und 3: Besteht Anspruch auf Karenz? Unter zwei braucht es den gemeinsamen Haushalt; ab dem zweiten
    Geburtstag ist der Haushalt im Text nicht genannt, ohne ihn ist das Ergebnis offen. Die Pflege muss unentgeltlich sein.
    Aufnahmen vor dem 1. 1. 2016 nach früherer Fassung: offen. `none`: Aufnahme vor der Geburt.
    @key p15c/abs1/satz1, p15c/abs1/z1, p15c/abs1/z2, p15c/abs3/satz1 -/
def anspruchKarenz (geburt aufnahme : Datum) (art : Aufnahme) (haushalt : Bool) : Option Wertung :=
  (stufe geburt aufnahme).map fun s =>
    if Datum.lt aufnahme ⟨2016, 1, 1⟩ then .offen
    else if art = .pflegeEntgeltlich then .nein
    else match s with
      | .bisAchtzehnMonate | .grenzeAchtzehn | .achtzehnBisZwei => Wertung.ofBool haushalt
      | .grenzeZwei | .zweiBisSieben => if haushalt then .ja else .offen
      | .grenzeSieben => .offen
      | .ueberSieben => .nein

/-! ## Höchstende der Karenz (§ 15 Abs 1, 1a, 3a, § 15a Abs 1; § 40 Abs 32) -/

/-- § 40 Abs 29 und 32: Welcher Tag entscheidet über die Fassung? Bei Adoption und Pflege die Aufnahme, sonst die
    Geburt. -/
def massgeblicherTag (geburt : Datum) (aufnahme : Option Datum) : Datum := aufnahme.getD geburt

/-- § 15 Abs 1, 1a, 3a, § 15a Abs 1 und § 40 Abs 32: Bis zum wievielten Lebensmonat reicht die Karenz höchstens? Ab dem
    1. 11. 2023 bis zum 22. oder 24., davor bis zum Ablauf des zweiten Lebensjahres (24). `verlaengertAbs3a`: der andere
    Elternteil hat keinen Anspruch und der Antritt wird frühestens zwei Monate nach Ende der Schutzfrist gemeldet. -/
def hoechstLebensmonat (massgeblich : Datum) (alleinerziehend geteilt verlaengertAbs3a : Bool) : Nat :=
  if Datum.le ⟨2023, 11, 1⟩ massgeblich then
    Mutterschutz.karenzEndeMitAbs3a verlaengertAbs3a verlaengertAbs3a alleinerziehend geteilt
  else 24

/-- Was man wissen muss, um das Höchstende der Karenz zu bestimmen. `aufnahme`: Tag der Adoption oder Pflegeübernahme,
    `none` beim eigenen Kind. -/
structure Karenzfall where
  geburt : Datum
  aufnahme : Option Datum
  alleinerziehend : Bool
  geteilt : Bool
  verlaengertAbs3a : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 1, 1a, 3a und § 15a Abs 1: der letzte Tag dieses Zeitraums. -/
def Karenzfall.hoechstEnde (k : Karenzfall) : Datum :=
  Datum.vortag (Datum.plusMonate k.geburt
    (hoechstLebensmonat (massgeblicherTag k.geburt k.aufnahme) k.alleinerziehend k.geteilt k.verlaengertAbs3a))

/-- Kann an diesem Tag noch eine Karenz beginnen? Bis zum Höchstende ja. Danach nein; bei Aufnahme nach dem Ende des 18.
    Lebensmonats kann die Karenz nach § 15c Abs 2 Z 3 und Abs 3 länger dauern, dann offen. -/
def Karenzfall.reichtBis (k : Karenzfall) (tag : Datum) : Wertung :=
  if Datum.le tag k.hoechstEnde then .ja
  else if k.aufnahme.any (fun a => Datum.le (Datum.plusMonate k.geburt 18) a) then .offen
  else .nein

theorem mschg_karenz_hoechstende :
    (⟨⟨2025, 3, 10⟩, none, false, false, false⟩ : Karenzfall).hoechstEnde = ⟨2027, 1, 9⟩ ∧
    (⟨⟨2025, 3, 10⟩, none, true, false, false⟩ : Karenzfall).hoechstEnde = ⟨2027, 3, 9⟩ ∧
    (⟨⟨2025, 3, 10⟩, none, false, true, false⟩ : Karenzfall).hoechstEnde = ⟨2027, 3, 9⟩ ∧
    (⟨⟨2025, 3, 10⟩, none, false, false, true⟩ : Karenzfall).hoechstEnde = ⟨2027, 3, 9⟩ ∧
    (⟨⟨2023, 10, 31⟩, none, false, false, false⟩ : Karenzfall).hoechstEnde = ⟨2025, 10, 30⟩ ∧
    (⟨⟨2023, 11, 1⟩, none, false, false, false⟩ : Karenzfall).hoechstEnde = ⟨2025, 8, 31⟩ ∧
    (⟨⟨2023, 10, 31⟩, some ⟨2023, 11, 1⟩, false, false, false⟩ : Karenzfall).hoechstEnde = ⟨2025, 8, 30⟩ ∧
    (⟨⟨2023, 1, 1⟩, some ⟨2023, 10, 31⟩, false, false, false⟩ : Karenzfall).hoechstEnde = ⟨2024, 12, 31⟩ ∧
    (⟨⟨2025, 3, 10⟩, none, false, false, false⟩ : Karenzfall).reichtBis ⟨2027, 1, 9⟩ = .ja ∧
    (⟨⟨2025, 3, 10⟩, none, false, false, false⟩ : Karenzfall).reichtBis ⟨2027, 1, 10⟩ = .nein ∧
    (⟨⟨2025, 1, 1⟩, some ⟨2026, 6, 30⟩, false, false, false⟩ : Karenzfall).reichtBis ⟨2027, 6, 1⟩ = .nein ∧
    (⟨⟨2025, 1, 1⟩, some ⟨2026, 7, 1⟩, false, false, false⟩ : Karenzfall).reichtBis ⟨2027, 6, 1⟩ = .offen := by
  decide +kernel

/-- Wie weit die Karenz reicht. -/
inductive Rahmen where
  /-- Bis zum Ablauf des n-ten Lebensmonats (22 oder 24). -/
  | bisLebensmonat (monate : Nat)
  /-- Höchstens bis zu diesem Tag (sechs Monate, „bis zu“). -/
  | hoechstensBis (letzter : Datum)
  /-- Genau bis zu diesem Tag (sechs Monate). -/
  | genauBis (letzter : Datum)
  | offen
  | keiner
  deriving DecidableEq, Repr

/-- § 15c Abs 2 Z 3 und Abs 3: Wie weit reicht die Karenz, wenn sie am `beginn` anfängt und das Kind am Tag `aufnahme`
    aufgenommen wurde? Bis zum 18. Monat wie bei der leiblichen Mutter (`hoechstLebensmonat`, maßgeblich die Aufnahme:
    22 oder 24 Lebensmonate, vor dem 1. 11. 2023 24), danach bis zu sechs Monate, ab dem
    zweiten Geburtstag genau sechs. Wo die Stufe an der Grenze offen ist, bleibt auch der Rahmen offen, außer beide Regeln
    ergeben sechs Monate.
    @key p15c/abs2/z3, p15c/abs3/satz1 -/
def rahmen (s : Stufe) (aufnahme beginn : Datum) (alleinerziehend geteilt : Bool) : Rahmen :=
  let sechs := Datum.vortag (Datum.plusMonate beginn 6)
  match s with
  | .bisAchtzehnMonate => .bisLebensmonat (hoechstLebensmonat aufnahme alleinerziehend geteilt false)
  | .grenzeAchtzehn => .offen
  | .achtzehnBisZwei => .hoechstensBis sechs
  | .grenzeZwei => .hoechstensBis sechs
  | .zweiBisSieben => .genauBis sechs
  | .grenzeSieben => .offen
  | .ueberSieben => .keiner

/-- Grenzfälle zur Geburt am 1. 1. 2025: 30. 6. 2026 liegt vor dem Ablauf des 18. Monats (bis zum 22. Monat), der
    1. 7. ist die Grenze, ab dem 2. 7. gibt es bis zu sechs Monate, am 1. 1. 2027 (zweiter Geburtstag) ebenso, ab dem
    2. 1. 2027 genau sechs, am 1. 1. 2032 ist die Grenze sieben, ab dem 2. 1. 2032 nichts mehr. -/
theorem mschg_adoption_stufe :
    stufe ⟨2025, 1, 1⟩ ⟨2026, 6, 30⟩ = some .bisAchtzehnMonate ∧ stufe ⟨2025, 1, 1⟩ ⟨2026, 7, 1⟩ = some .grenzeAchtzehn ∧
    stufe ⟨2025, 1, 1⟩ ⟨2026, 7, 2⟩ = some .achtzehnBisZwei ∧ stufe ⟨2025, 1, 1⟩ ⟨2026, 12, 31⟩ = some .achtzehnBisZwei ∧
    stufe ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ = some .grenzeZwei ∧ stufe ⟨2025, 1, 1⟩ ⟨2027, 1, 2⟩ = some .zweiBisSieben ∧
    stufe ⟨2025, 1, 1⟩ ⟨2031, 12, 31⟩ = some .zweiBisSieben ∧ stufe ⟨2025, 1, 1⟩ ⟨2032, 1, 1⟩ = some .grenzeSieben ∧
    stufe ⟨2025, 1, 1⟩ ⟨2032, 1, 2⟩ = some .ueberSieben ∧ stufe ⟨2025, 1, 1⟩ ⟨2024, 12, 31⟩ = none ∧
    rahmen .bisAchtzehnMonate ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ false false = .bisLebensmonat 22 ∧
    rahmen .bisAchtzehnMonate ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ true false = .bisLebensmonat 24 ∧
    rahmen .bisAchtzehnMonate ⟨2021, 3, 1⟩ ⟨2021, 3, 1⟩ false false = .bisLebensmonat 24 ∧
    rahmen .bisAchtzehnMonate ⟨2023, 10, 31⟩ ⟨2023, 11, 1⟩ false false = .bisLebensmonat 24 ∧
    rahmen .bisAchtzehnMonate ⟨2023, 11, 1⟩ ⟨2023, 11, 1⟩ false false = .bisLebensmonat 22 ∧
    rahmen .achtzehnBisZwei ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ false false = .hoechstensBis ⟨2027, 1, 1⟩ ∧
    rahmen .grenzeZwei ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false false = .hoechstensBis ⟨2027, 6, 30⟩ ∧
    rahmen .zweiBisSieben ⟨2027, 1, 2⟩ ⟨2027, 1, 2⟩ false false = .genauBis ⟨2027, 7, 1⟩ ∧
    rahmen .grenzeAchtzehn ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ false false = .offen ∧
    rahmen .grenzeSieben ⟨2032, 1, 1⟩ ⟨2032, 1, 1⟩ false false = .offen ∧
    rahmen .ueberSieben ⟨2032, 1, 2⟩ ⟨2032, 1, 2⟩ false false = .keiner := by
  decide +kernel

theorem mschg_adoption_anspruch :
    anspruchKarenz ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ .adoption true = some .ja ∧
    anspruchKarenz ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ .pflegeUnentgeltlich false = some .nein ∧
    anspruchKarenz ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ .pflegeEntgeltlich true = some .nein ∧
    anspruchKarenz ⟨2021, 5, 4⟩ ⟨2026, 3, 1⟩ .pflegeUnentgeltlich true = some .ja ∧
    anspruchKarenz ⟨2021, 5, 4⟩ ⟨2026, 3, 1⟩ .pflegeUnentgeltlich false = some .offen ∧
    anspruchKarenz ⟨2019, 3, 1⟩ ⟨2026, 3, 1⟩ .adoption true = some .offen ∧
    anspruchKarenz ⟨2019, 2, 1⟩ ⟨2026, 3, 1⟩ .adoption true = some .nein ∧
    anspruchKarenz ⟨2015, 1, 1⟩ ⟨2015, 12, 31⟩ .adoption true = some .offen ∧
    anspruchKarenz ⟨2015, 1, 1⟩ ⟨2016, 1, 1⟩ .adoption true = some .ja ∧
    anspruchKarenz ⟨2025, 1, 1⟩ ⟨2024, 1, 1⟩ .adoption true = none := by
  decide +kernel

/-- § 15c Abs 2 Z 1 und Abs 3 Satz 2: Darf die Karenz an diesem Tag beginnen? Am Tag der Aufnahme, am Tag nach dem Ende
    einer Karenz des anderen Elternteils, oder später, wenn dieser keinen Anspruch hat (§ 15 Abs 3 dritter Satz).
    @key p15c/abs2/z1, p15c/abs3/satz2 -/
def beginnErlaubt (aufnahme beginn : Datum) (karenzEndeAnderer : Option Datum) (andererOhneAnspruch : Bool) : Bool :=
  Datum.le aufnahme beginn &&
    (beginn = aufnahme || karenzEndeAnderer.any (fun e => beginn = Datum.folgetag e) || andererOhneAnspruch)

theorem mschg_adoption_beginn :
    beginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none false = true ∧ beginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ none false = false ∧
    beginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 3, 31⟩) false = true ∧
    beginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ (some ⟨2026, 3, 31⟩) false = false ∧
    beginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ none true = true ∧ beginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ none true = false := by
  decide +kernel

/-- § 15c Abs 2 Z 2: Ist die unverzügliche Bekanntgabe nötig und erfüllt? Nur wenn die Karenz sofort ab dem Aufnahmetag
    beginnt; sonst sagt diese Ziffer nichts (`none`). `unverzueglich` ist eine Wertung.
    @key p15c/abs2/z2 -/
def bekanntgabeSofort (beginntSofort : Bool) (unverzueglich : Wertung) : Option Wertung :=
  if beginntSofort then some unverzueglich else none

/-- § 15c Abs 4: Tritt die Mitteilung von Annahme oder Pflege an die Stelle der Meldung der Schwangerschaft? Nur, wenn sie
    mit dem Verlangen nach Karenz verbunden ist; die Mitteilung allein reicht nicht.
    @key p15c/abs4 -/
def mitteilungErsetztMeldung (mitteilung verlangen : Bool) : Bool := mitteilung && verlangen

theorem mschg_adoption_melden :
    bekanntgabeSofort true .offen = some .offen ∧ bekanntgabeSofort true .nein = some .nein ∧
    bekanntgabeSofort false .nein = none ∧ mitteilungErsetztMeldung true true = true ∧
    mitteilungErsetztMeldung true false = false ∧ mitteilungErsetztMeldung false true = false := by decide

/-! ## Beschäftigung während der Karenz (§ 15e) -/

/-- § 15e Abs 1: Liegt das monatliche Entgelt (Cent) innerhalb der Geringfügigkeitsgrenze (§ 5 Abs 2 Z 2 ASVG)?
    @key p15e/abs1/satz1 -/
def geringfuegig (entgelt grenze : Nat) : Bool := decide (entgelt ≤ grenze)

/-- § 15e Abs 2: Passt eine Beschäftigung von `tage` Kalendertagen über der Grenze in das Höchstmaß? Bei ganzjähriger
    Karenz 91 Tage; sonst aliquot nach `karenzTage` von `jahresTage`. Zwischen den auf ganze Wochen ab- und aufgerundeten
    Anteilen ist offen, weil das Gesetz die Rundung nicht nennt. `none`: unmögliche Angaben.
    @key p15e/abs2/satz1, p15e/abs2/satz2 -/
def imHoechstmass (karenzTage jahresTage tage : Nat) : Option Wertung :=
  if karenzTage == 0 || jahresTage < karenzTage || (jahresTage != 365 && jahresTage != 366) then none
  else
    let unten := 7 * (13 * karenzTage / jahresTage)
    let oben := 7 * ((13 * karenzTage + jahresTage - 1) / jahresTage)
    some (if tage ≤ unten then .ja else if oben < tage then .nein else .offen)

/-- § 15e: Darf sie neben der Karenz so arbeiten? Geringfügig immer, bei welchem Arbeitgeber auch immer; darüber nur
    im Höchstmaß, und bei einem anderen Arbeitgeber nur mit Zustimmung des Dienstgebers (Abs 3).
    @key p15e/abs1/satz1, p15e/abs2/satz1, p15e/abs3 -/
def nebenbeiErlaubt (entgelt grenze : Nat) (andererDienstgeber zustimmung : Bool) (karenzTage jahresTage tage : Nat) :
    Option Wertung :=
  if geringfuegig entgelt grenze then some .ja
  else (imHoechstmass karenzTage jahresTage tage).map fun w =>
    Wertung.und w (if andererDienstgeber then Wertung.ofBool zustimmung else .ja)

/-- Mit der Grenze 2026 (551,10 Euro): genau an der Grenze geringfügig, ein Cent mehr nicht. Ganzes Jahr: 91 Tage ja,
    92 nein. 183 von 365 Tagen: der Anteil ist rund 6,5 Wochen, bis 42 Tage ja, ab 50 nein, dazwischen offen. Beim
    anderen Arbeitgeber über der Grenze nur mit Zustimmung. -/
theorem mschg_karenz_nebenbei :
    nebenbeiErlaubt 55110 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 true false 365 365 200 = some .ja ∧
    nebenbeiErlaubt 55111 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 91 = some .ja ∧
    nebenbeiErlaubt 55111 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 92 = some .nein ∧
    imHoechstmass 183 365 42 = some .ja ∧ imHoechstmass 183 365 43 = some .offen ∧ imHoechstmass 183 365 49 = some .offen ∧
    imHoechstmass 183 365 50 = some .nein ∧ imHoechstmass 366 366 91 = some .ja ∧
    nebenbeiErlaubt 90000 55110 true false 365 365 30 = some .nein ∧ nebenbeiErlaubt 90000 55110 true true 365 365 30 = some .ja ∧
    nebenbeiErlaubt 90000 55110 false false 365 365 30 = some .ja ∧ nebenbeiErlaubt 90000 55110 false false 0 365 30 = none ∧
    imHoechstmass 366 365 1 = none ∧ imHoechstmass 100 100 1 = none := by
  decide +kernel

/-! ## Sonderzahlungen, Anrechnung, Verfall, Urlaub (§ 15f) -/

/-- § 15f Abs 1 Satz 1 und 2: Der Anspruch auf sonstige Bezüge eines Kalenderjahres als Bruch Zähler / Nenner (Cent): der
    Teil des Jahres ohne Karenz, höher, wenn eine günstigere Regelung mehr gibt. `none`: unmögliche Angaben.
    @key p15f/abs1/satz1, p15f/abs1/satz2 -/
def sonstigeBezuege (voll karenzTage jahresTage guenstiger : Nat) : Option (Nat × Nat) :=
  if jahresTage < karenzTage || (jahresTage != 365 && jahresTage != 366) then none
  else some (max (voll * (jahresTage - karenzTage)) (guenstiger * jahresTage), jahresTage)

theorem mschg_sonstige_bezuege :
    sonstigeBezuege 365000 182 365 0 = some (365000 * 183, 365) ∧ sonstigeBezuege 365000 365 365 0 = some (0, 365) ∧
    sonstigeBezuege 365000 0 365 0 = some (365000 * 365, 365) ∧
    sonstigeBezuege 365000 182 365 300000 = some (300000 * 365, 365) ∧ sonstigeBezuege 1 366 365 0 = none := by
  decide

/-- Wonach sich der Anspruch richtet, der von der Dienstzeit abhängt. -/
inductive Dienstzeitanspruch where
  | kuendigungsfrist
  | entgeltfortzahlung
  | urlaubsausmass
  | sonstiger
  deriving DecidableEq, Repr

/-- § 15f Abs 1 Satz 3 und früherer Wortlaut: Wie viele Monate Karenz zählen nach dem Gesetz für die Dienstzeit?
    Maßgeblich ist bei Adoption und Pflege der Tag der Aufnahme (`massgeblicherTag`, § 40 Abs 29). Ab dem 1. 8. 2019 die
    ganze Karenz (`monate`), höchstens bis zur gesetzlichen Höchstdauer; keine Karenz dauert länger als 24 Monate, mehr wird
    nicht angerechnet. Davor, ab 2000, nur die erste Karenz im Dienstverhältnis, höchstens zehn Monate, und nur für die
    drei genannten Ansprüche. `vereinbart` ist die nach Vereinbarung oder Kollektivvertrag angerechnete Zeit und zählt,
    wenn sie mehr ist. `none`: maßgeblicher Tag vor 2000 (Fassung nicht geprüft).
    @key p15f/abs1/satz3 -/
def angerechneteMonate (geburt : Datum) (aufnahme : Option Datum) (anspruch : Dienstzeitanspruch) (ersteKarenz : Bool)
    (monate vereinbart : Nat) : Option Nat :=
  let tag := massgeblicherTag geburt aufnahme
  if Datum.lt tag ⟨2000, 1, 1⟩ then none
  else if Datum.le ⟨2019, 8, 1⟩ tag then some (max (min monate 24) vereinbart)
  else
    let gesetz := if ersteKarenz && anspruch != .sonstiger then min monate 10 else 0
    some (max gesetz vereinbart)

theorem mschg_anrechnung :
    angerechneteMonate ⟨2019, 8, 1⟩ none .sonstiger false 22 0 = some 22 ∧
    angerechneteMonate ⟨2019, 7, 31⟩ none .sonstiger true 22 0 = some 0 ∧
    angerechneteMonate ⟨2019, 7, 31⟩ none .urlaubsausmass true 22 0 = some 10 ∧
    angerechneteMonate ⟨2019, 7, 31⟩ none .kuendigungsfrist true 8 0 = some 8 ∧
    angerechneteMonate ⟨2019, 7, 31⟩ none .entgeltfortzahlung false 22 0 = some 0 ∧
    angerechneteMonate ⟨2019, 7, 31⟩ none .urlaubsausmass true 22 22 = some 22 ∧
    angerechneteMonate ⟨2024, 1, 1⟩ none .sonstiger false 0 0 = some 0 ∧
    angerechneteMonate ⟨1999, 12, 31⟩ none .urlaubsausmass true 5 0 = none ∧
    angerechneteMonate ⟨2018, 5, 1⟩ (some ⟨2020, 3, 1⟩) .sonstiger false 22 0 = some 22 ∧
    angerechneteMonate ⟨2018, 5, 1⟩ (some ⟨2019, 7, 31⟩) .sonstiger false 22 0 = some 0 ∧
    angerechneteMonate ⟨2020, 1, 1⟩ none .sonstiger false 40 0 = some 24 ∧
    angerechneteMonate ⟨2020, 1, 1⟩ none .sonstiger false 40 30 = some 30 := by
  decide +kernel

/-- § 15f Abs 1a: Wann läuft eine Verfalls- oder Verjährungsfrist ab, die sonst am `ablauf` endete? Für Ansprüche, die
    bei Beginn der Karenz schon erworben waren (nicht für den Urlaub: § 4 Abs 5 UrlG verlängert dort die Frist um die
    ganze Karenz und wird hier nicht gerechnet), frühestens zwei Wochen nach deren Ende (`Grundlagen.Ablaufhemmung`, ein
    freier letzter Tag bleibt offen). Gilt nur nach Geburten ab dem 1. 11. 2023.
    @key p15f/abs1a -/
def verfallEnde (ablauf geburt karenzBeginn karenzEnde : Datum) (erworben : Bool) : Ende :=
  AustrianLawLean.Grundlagen.Ablaufhemmung.ende ablauf (erworben && Datum.le ⟨2023, 11, 1⟩ geburt) karenzBeginn karenzEnde

/-- Karenz von 1. 3. bis 31. 8. 2026: Die Frist bis 1. 6. läuft erst am 14. 9. ab (Montag). Für ältere Geburten oder nicht
    erworbene Ansprüche bleibt der 1. 6.; eine Frist, die vor Beginn der Karenz endet, rückt nicht. -/
theorem mschg_verfall_hemmung :
    verfallEnde ⟨2026, 6, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = .am (Datum.toTag ⟨2026, 9, 14⟩) ∧
    verfallEnde ⟨2026, 6, 1⟩ ⟨2023, 10, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = .am (Datum.toTag ⟨2026, 6, 1⟩) ∧
    verfallEnde ⟨2026, 6, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ false = .am (Datum.toTag ⟨2026, 6, 1⟩) ∧
    verfallEnde ⟨2026, 2, 27⟩ ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = .am (Datum.toTag ⟨2026, 2, 27⟩) := by
  decide +kernel

/-- § 15f Abs 2: Urlaubsanspruch im Dienstjahr mit Karenz: das Ausmaß für das um die Karenz verkürzte Jahr, Teile von
    Werktagen aufgerundet, abzüglich des schon verbrauchten Urlaubs. `ausmass` ist das Jahresausmaß in Werktagen
    (UrlG: 30 oder 36). `none`: mehr Karenztage als Tage im Jahr oder kein Jahr.
    @key p15f/abs2/satz1, p15f/abs2/satz2 -/
def urlaubWerktage (ausmass karenzTage jahresTage verbraucht : Nat) : Option Nat :=
  if jahresTage < karenzTage || (jahresTage != 365 && jahresTage != 366) then none
  else some ((ausmass * (jahresTage - karenzTage) + jahresTage - 1) / jahresTage - verbraucht)

/-- 30 Werktage, 182 Karenztage von 365: 183 Tage Dienstjahr, 15,04 aufgerundet auf 16. Ohne Karenz 30. Nach 10
    verbrauchten Tagen 6; mehr verbraucht als zusteht: 0. -/
theorem mschg_urlaub_karenz :
    urlaubWerktage 30 182 365 0 = some 16 ∧ urlaubWerktage 30 0 365 0 = some 30 ∧ urlaubWerktage 30 182 365 10 = some 6 ∧
    urlaubWerktage 30 182 365 20 = some 0 ∧ urlaubWerktage 36 365 365 0 = some 0 ∧ urlaubWerktage 30 366 365 0 = none ∧
    urlaubWerktage 30 183 366 0 = some 15 := by
  decide

/-- Was die Bestätigung nach § 15f Abs 3 enthält. -/
inductive Bestaetigung where
  | keineKarenz
  | beginnUndDauer
  deriving DecidableEq, Repr

/-- § 15f Abs 3: Auf Verlangen bestätigt der Dienstgeber, mit Unterschrift der Dienstnehmerin, dass keine Karenz
    genommen wird, oder ihren Beginn und ihre Dauer. `none`: nicht verlangt.
    @key p15f/abs3/satz1, p15f/abs3/z1, p15f/abs3/z2 -/
def bestaetigung (verlangt nimmtKarenz : Bool) : Option Bestaetigung :=
  if verlangt then some (if nimmtKarenz then .beginnUndDauer else .keineKarenz) else none

/-- § 15f Abs 4: Die Karenz endet nur dann vorzeitig, wenn der gemeinsame Haushalt aufgehoben ist und der Dienstgeber
    den Dienstantritt verlangt.
    @key p15f/abs4 -/
def karenzEndetVorzeitig (haushaltAufgehoben antrittVerlangt : Bool) : Bool := haushaltAufgehoben && antrittVerlangt

theorem mschg_karenz_ende_vorzeitig :
    bestaetigung true true = some .beginnUndDauer ∧ bestaetigung true false = some .keineKarenz ∧ bestaetigung false true = none ∧
    karenzEndetVorzeitig true true = true ∧ karenzEndetVorzeitig true false = false ∧ karenzEndetVorzeitig false true = false := by
  decide

/-- § 15f Abs 4a: Steht Abs 4a einer Vereinbarung entgegen, die Karenz früher zu beenden? Nein, wenn ein
    Freistellungszeugnis ausgestellt ist und sie danach nicht beschäftigt werden dürfte. Ohne Zeugnis steht nichts
    entgegen, wenn sie das schriftlich bestätigt; ohne Bestätigung oder bei einem Zeugnis ohne Beschäftigungsverbot ist es
    offen. `none`: Vereinbarung vor dem 5. 7. 2024.
    @key p15f/abs4a/satz1, p15f/abs4a/satz2 -/
def vereinbarungNichtAusgeschlossen (vereinbartAm : Datum) (zeugnis nichtBeschaeftigbar bestaetigt : Bool) :
    Option Wertung :=
  if Datum.lt vereinbartAm ⟨2024, 7, 5⟩ then none
  else some
    (if zeugnis then (if nichtBeschaeftigbar then .nein else .offen)
     else if bestaetigt then .ja else .offen)

theorem mschg_abs4a :
    vereinbarungNichtAusgeschlossen ⟨2024, 7, 5⟩ true true false = some .nein ∧
    vereinbarungNichtAusgeschlossen ⟨2024, 7, 5⟩ true true true = some .nein ∧
    vereinbarungNichtAusgeschlossen ⟨2026, 1, 1⟩ false false true = some .ja ∧
    vereinbarungNichtAusgeschlossen ⟨2026, 1, 1⟩ false false false = some .offen ∧
    vereinbarungNichtAusgeschlossen ⟨2026, 1, 1⟩ true false true = some .offen ∧
    vereinbarungNichtAusgeschlossen ⟨2024, 7, 4⟩ true true true = none := by
  decide +kernel

/-! ## Information während der Karenz (§ 15g) -/

/-- Art eines Betriebsgeschehnisses. Die ersten drei nennt das Gesetz als Beispiele („insbesondere“). -/
inductive Geschehnis where
  | insolvenz
  | umstrukturierung
  | weiterbildung
  | anderes (wichtig beruehrtInteressen : Wertung)
  deriving Repr

/-- § 15g: Muss der Dienstgeber während der Karenz informieren? Bei den drei Beispielen ja; bei anderen Ereignissen, wenn
    sie wichtig sind und die Interessen der Karenzierten berühren. Gilt seit dem 1. 8. 2010 (`none` davor).
    @key p15g -/
def informationGeschuldet (am : Datum) (inKarenz : Bool) (g : Geschehnis) : Option Wertung :=
  if Datum.lt am ⟨2010, 8, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool inKarenz)
    (match g with
     | .insolvenz | .umstrukturierung | .weiterbildung => .ja
     | .anderes w b => Wertung.und w b))

theorem mschg_karenz_information :
    informationGeschuldet ⟨2026, 1, 1⟩ true .insolvenz = some .ja ∧
    informationGeschuldet ⟨2026, 1, 1⟩ true .weiterbildung = some .ja ∧
    informationGeschuldet ⟨2026, 1, 1⟩ false .umstrukturierung = some .nein ∧
    informationGeschuldet ⟨2026, 1, 1⟩ true (.anderes .ja .ja) = some .ja ∧
    informationGeschuldet ⟨2026, 1, 1⟩ true (.anderes .ja .offen) = some .offen ∧
    informationGeschuldet ⟨2026, 1, 1⟩ true (.anderes .nein .ja) = some .nein ∧
    informationGeschuldet ⟨2010, 7, 31⟩ true .insolvenz = none ∧ informationGeschuldet ⟨2010, 8, 1⟩ true .insolvenz = some .ja := by
  decide +kernel

/-- Ränder: Aufnahme am Geburtstag selbst; 200 und 337 von 365 Karenztagen; Schaltjahr; Geburt am 1. 1. 2000 und am 1. 11.
    2023; ein Urlaubsanteil knapp über sieben Werktagen. -/
theorem mschg_adoption_raender :
    stufe ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = some .bisAchtzehnMonate ∧
    imHoechstmass 200 365 55 = some .offen ∧ imHoechstmass 200 365 57 = some .nein ∧
    imHoechstmass 337 365 91 = some .offen ∧ imHoechstmass 337 365 92 = some .nein ∧
    sonstigeBezuege 366 0 366 0 = some (366 * 366, 366) ∧ urlaubWerktage 36 294 365 0 = some 8 ∧
    angerechneteMonate ⟨2000, 1, 1⟩ none .urlaubsausmass true 5 0 = some 5 ∧
    verfallEnde ⟨2026, 6, 1⟩ ⟨2023, 11, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = .am (Datum.toTag ⟨2026, 9, 14⟩) := by
  decide +kernel

end AustrianLawLean.MSchG.AdoptionKarenzRechte15c
