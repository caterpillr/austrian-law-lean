import AustrianLawLean.WG.Wehrpflicht

/-!
# Kündigungs- und Entlassungsschutz bei Präsenz-, Ausbildungs- und Zivildienst (§§ 1, 3, 5, 12, 13 APSG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. APSG § 1 (`NOR40232287`), § 3
(`NOR40065150`), § 5 (`NOR40047443`), § 12 (`NOR40047448`), § 13 (`NOR40065151`).

Zitate:
* **§ 1 Abs 1 und 2 APSG:** „Dieses Bundesgesetz gilt für 1. Arbeitnehmer, deren Arbeitsverhältnis auf
  einem privatrechtlichen Vertrag beruht, 2. Bedienstete, die in einem öffentlich-rechtlichen
  Dienstverhältnis zum Bund stehen, 3. Bedienstete, deren Dienstrecht gemäß Art. 14 Abs. 2 oder Art.
  14a Abs. 3 lit. b B-VG vom Bund gesetzlich zu regeln ist, und 4. Heimarbeiter, auf die das
  Heimarbeitsgesetz 1960, BGBl. Nr. 105/1961, anzuwenden ist. […] (2) Ausgenommen sind Arbeitnehmer, die
  in einem Arbeitsverhältnis zu einem Land, einem Gemeindeverband oder einer Gemeinde stehen.“
* **§ 3 APSG:** „(1) Präsenzdienst im Sinne dieses Bundesgesetzes ist der Präsenzdienst gemäß § 19 des
  Wehrgesetzes 2001 (WG 2001), BGBl. I Nr. 146. (2) Ausbildungsdienst im Sinne dieses Bundesgesetzes ist
  der Ausbildungsdienst gemäß den §§ 37 bis 38b WG 2001. (3) Zivildienst im Sinne dieses Bundesgesetzes
  ist der ordentliche und der außerordentliche Zivildienst von Zivildienstpflichtigen gemäß § 6a des
  Zivildienstgesetzes, BGBl. Nr. 679/1986.“
* **§ 5 Abs 1 Satz 1 APSG:** „Der Arbeitnehmer, der zum Präsenz- oder Ausbildungs- oder Zivildienst
  einberufen (zugewiesen) wird, hat dem Arbeitgeber hievon unverzüglich nach Erlassung des
  Einberufungsbefehles, nach der allgemeinen Bekanntmachung der Einberufung oder nach Zustellung des
  Zuweisungsbescheides Mitteilung zu machen.“
* **§ 12 Abs 1 APSG:** „Arbeitnehmer, die zum Präsenz- oder Ausbildungs- oder Zivildienst einberufen
  (zugewiesen) sind, dürfen vom Zeitpunkt der Mitteilung über die Erlassung des Einberufungsbefehles,
  der allgemeinen Bekanntmachung der Einberufung oder der Zustellung des Zuweisungsbescheides an bis
  zu dem in § 13 genannten Tag weder gekündigt noch entlassen werden, soweit nicht anderes bestimmt
  ist.“
* **§ 12 Abs 2 Satz 1 APSG:** „Hat der Arbeitgeber in Unkenntnis über die bereits erfolgte Einberufung
  (Zuweisung) zum Präsenz- oder Ausbildungs- oder Zivildienst innerhalb einer Frist von 14 Tagen ab der
  Erlassung des Einberufungsbefehles oder der allgemeinen Bekanntmachung der Einberufung oder der
  Zustellung des Zuweisungsbescheides eine Kündigung oder Entlassung ausgesprochen, so ist diese
  rechtsunwirksam, wenn der Arbeitnehmer seiner Mitteilungspflicht (§ 5) binnen drei Arbeitstagen nach
  Zugang der Beendigungserklärung nachkommt.“
* **§ 12 Abs 3 Satz 1 und 2 APSG:** „Die Kündigung oder Entlassung ist rechtswirksam, wenn vor ihrem
  Ausspruch die Zustimmung des Gerichts eingeholt wurde. Die Zustimmung ist nicht erforderlich, wenn der
  Betrieb stillgelegt wurde und eine Weiterbeschäftigung des Arbeitnehmers in einem anderen Betrieb des
  Unternehmens nicht möglich ist.“
* **§ 12 Abs 5 APSG:** „Eine entgegen den Bestimmungen der Abs. 1 bis 4 ausgesprochene Kündigung oder
  Entlassung ist rechtsunwirksam.“
* **§ 12 Abs 7 APSG:** „Für Arbeitnehmer, die unter den Kündigungs- und Entlassungsschutz nach diesem
  Bundesgesetz fallen, gelten die §§ 105 bis 107 des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974,
  nicht. Für Arbeitnehmer, auf die die §§ 120 bis 122 des Arbeitsverfassungsgesetzes anzuwenden sind,
  gilt der Kündigungs- und Entlassungsschutz nach diesem Bundesgesetz nicht. Weiters gilt für
  Arbeitnehmer, auf die die §§ 10 und 12 des Mutterschutzgesetzes 1979, BGBl. Nr. 221, oder § 7 des
  Väter-Karenzgesetzes, BGBl. Nr. 651/1989, anzuwenden sind, der Kündigungs- und Entlassungsschutz nach
  diesem Bundesgesetz nicht.“
* **§ 13 Abs 1 und 2 APSG:** „Der Kündigungs- und Entlassungsschutz endet: 1. bei einem Präsenz- oder
  Ausbildungs- oder Zivildienst, der kürzer als zwei Monate dauert, nach einem Zeitraum im Ausmaß der
  halben Dauer dieses Präsenz- oder Ausbildungs- oder Zivildienstes nach dessen Beendigung; 2. bei einem
  Präsenzdienst als Zeitsoldat gemäß § 23 WG 2001, der ununterbrochen länger als vier Jahre dauert,
  nach vier Jahren ab dessen Antritt; 3. bei einem Ausbildungsdienst, der erst nach vollständiger
  Leistung des Grundwehrdienstes angetreten wird, einen Monat nach Beendigung des Ausbildungsdienstes,
  spätestens jedoch einen Monat nach Ablauf des zwölften Monats des Ausbildungsdienstes; 4. in allen
  übrigen Fällen einen Monat nach Beendigung des Präsenz- oder Ausbildungs- oder Zivildienstes. (2)
  Ergeben sich bei Berechnung der Frist gemäß Abs. 1 Z 1 Teile von Tagen, so sind diese auf ganze Tage
  aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "APSG §12"` beim OGH (Justiz, 2 Treffer); `"APSG §13"` ohne Treffer.
* **OGH RS0108163** (8ObA173/97t, `ECLI:AT:OGH0002:1997:RS0108163`): „Die Anfechtung wegen der
  bevorstehenden Einberufung erfaßt nur die Kündigung durch den Arbeitgeber und ist daher für eine vor
  Erhalt des Einberufungsbefehles durch den Arbeitnehmer wirksam vereinbarte einvernehmliche Auflösung
  nicht analogiefähig.“ (Norm im Rechtssatz: ArbVG § 105 Abs 3 Z 1 lit h, auch APSG § 12.) Das Modell
  behandelt nur Kündigung und Entlassung durch den Arbeitgeber, nicht die einvernehmliche Auflösung.
* **OGH RS0030364** (8ObA259/94, `ECLI:AT:OGH0002:1995:RS0030364`): „Ist der Arbeitnehmer seines
  ordentlichen Präsenzdienstes arbeitsbereit, wird aber vom Arbeitgeber nicht zur Arbeit zugelassen, da
  dieser die gerichtliche Zustimmung zur Entlassung begehrt hatte, besteht der Entgeltanspruch des
  Arbeitnehmers bis zur infolge ausgesprochenen Entlassung zu Recht.“ (Entgelt nicht modelliert.)

## Befunde

* **Ohne Zustimmung des Gerichts ist eine Kündigung im Schutzzeitraum unwirksam
  (`ohne_zustimmung_unwirksam`).** Das gilt, sobald der Arbeitgeber von der Einberufung weiß (Mitteilung)
  und die Kündigung bis zum Schutzende nach § 13 ausgesprochen wird. Mit vorheriger gerichtlicher
  Zustimmung oder bei Stilllegung ohne Weiterbeschäftigungsmöglichkeit hindert das APSG sie nicht
  (`zustimmung_hindert_nicht`). Das Gesetz nennt sie dann rechtswirksam (Abs 3); das Modell
  nennt das Ergebnis „nicht gehindert“, weil andere Unwirksamkeitsgründe außerhalb des APSG (etwa
  Diskriminierungsverbote) nicht geprüft werden.
* **Kündigung in Unkenntnis (`unkenntnis_14_tage`):** Hat der Arbeitgeber binnen 14 Tagen nach Erlassung
  des Einberufungsbefehls ohne Kenntnis gekündigt und teilt der Arbeitnehmer binnen drei Arbeitstagen
  mit, ist sie unwirksam; später ausgesprochen, schützt das APSG nicht (`nach_14_tagen_ausserhalb`).
* **Schutz endet einen Monat nach dem Dienst (`grundwehrdienst_ein_monat`),** bei kurzem Dienst (unter
  zwei Monaten) nach der halben Dauer, aufgerundet auf ganze Tage (`kurzer_dienst_halbe_dauer`); für
  Zeitsoldaten über vier Jahre schon vier Jahre nach Antritt, also noch während des Dienstes
  (`zeitsoldat_schutz_endet_im_dienst`).
* **Der Schutz nach dem APSG verdrängt den nach dem Arbeitsverfassungsgesetz (§ 12 Abs 7 Satz 1):** Wer
  APSG-Schutz hat, kann nicht zusätzlich nach §§ 105 bis 107 ArbVG anfechten
  (`apsg_schutz_schliesst_arbvg_aus`; das Modul `ArbVG.Kuendigungsanfechtung` kennt diesen Ausschluss nicht,
  sein Motiv `praesenzOderZivildienst` bleibt dort für sich stehen, siehe Fall 7.9). Betriebsräte und
  Personen im Mutterschutz haben den APSG-Schutz nicht (`anderer_sonderschutz_nicht_anwendbar`).

**Annahmen:** (1) Die Daten sind Kalendertage; „Dauer“ zählt vom Beginn (einberufen für den Tag) bis
zur Entlassung, beide Tage mitgezählt. „Zwei Monate“ ist erreicht, wenn der Tag nach der Entlassung auf
oder nach dem Fristende einer Monatsfrist ab Beginn liegt (§ 32 Abs 2 AVG). (2) Der Schutz beginnt mit
der Mitteilung an den Arbeitgeber (Datum als Parameter; im Gesetz auch Bekanntmachung oder Zustellung)
und gilt bis einschließlich des Tags nach § 13. (3) „Zwölfter Monat“ bei Ausbildungsdienst: der Monat
endet am Vortag desselben Tags im zwölften Monat nach Beginn.

## Nicht modelliert

* Die Klage auf Zustimmung des Gerichts (§§ 12 Abs 3, 14 ff, Gründe in § 14 Abs 1) und deren Voraussetzungen,
  Verständigung des Betriebsrats (Abs 4), Ausspruch unverzüglich nach der Entscheidung (Abs 6), Entlassung
  im Einzelnen (§ 15), Rechtsfolgen nach § 16 ff.
* Der Schutz der Bediensteten nach Abschnitt III (§ 19) und der Landarbeiter (Abschnitt IV), soweit er
  vom Abschnitt II abweicht; Heimarbeiter im Einzelnen.
* Die Mitteilungspflicht (§ 5) als Pflicht: modelliert wird nur ihre Wirkung (Rechtzeitigkeit) in § 12 Abs 2.
* Die einvernehmliche Auflösung (OGH RS0108163), Befristung, Lehrlinge im Besonderen.
* § 12 Abs 2 Satz 2 (Hinderungsgrund nach § 5 Abs 2 über 14 Tage hinaus: Unwirksamkeit bei unverzüglicher
  Mitteilung nach Wegfall); das Modell kennt nur die Dreitagesregel des Satzes 1.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.APSG.Kuendigungsschutz

open Grundlagen
open WG.Wehrpflicht (Praesenzdienstart)

/-- § 1 Abs 1 bis 3 APSG: die Art des Arbeitsverhältnisses. -/
inductive Arbeitsverhaeltnis where
  /-- Abs 1 Z 1: privatrechtlicher Vertrag. -/
  | privatrechtlich
  /-- Abs 1 Z 2: öffentlich-rechtliches Dienstverhältnis zum Bund. -/
  | bund
  /-- Abs 1 Z 3: Bedienstete nach Art. 14 Abs. 2 oder Art. 14a Abs. 3 lit. b B-VG. -/
  | landeslehrer
  /-- Abs 1 Z 4: Heimarbeiter nach dem Heimarbeitsgesetz 1960. -/
  | heimarbeiter
  /-- Abs 3: Arbeiter einschließlich Lehrlinge im Sinne des Landarbeitsgesetzes 2021. -/
  | landarbeiter
  /-- Abs 2: Arbeitsverhältnis zu einem Land, Gemeindeverband oder einer Gemeinde. -/
  | landGemeindeverbandGemeinde
  deriving DecidableEq, Repr

/-- § 1: Das APSG gilt, außer für Arbeitnehmer eines Landes, Gemeindeverbands oder einer Gemeinde. -/
def gilt : Arbeitsverhaeltnis → Bool
  | .landGemeindeverbandGemeinde => false
  | _ => true

/-- § 3 APSG: die drei Arten des Dienstes. -/
inductive Dienstart where
  /-- Abs 1: Präsenzdienst nach § 19 WG 2001, mit Art. -/
  | praesenz (art : Praesenzdienstart)
  /-- Abs 2: Ausbildungsdienst nach §§ 37 bis 38b WG 2001; Parameter: erst nach vollständiger Leistung
      des Grundwehrdienstes angetreten (§ 13 Abs 1 Z 3). -/
  | ausbildung (nachVollstaendigemGrundwehrdienst : Bool)
  /-- Abs 3: ordentlicher oder außerordentlicher Zivildienst. -/
  | zivildienst
  deriving DecidableEq, Repr

/-- Ein Dienst: Art, Beginn (Tag, für den einberufen oder zugewiesen) und Ende (Tag der Entlassung oder
    Beendigung). -/
structure Dienst where
  /-- Art des Dienstes (§ 3). -/
  art : Dienstart
  /-- Erster Diensttag. -/
  beginn : Datum
  /-- Letzter Diensttag (Entlassung). -/
  ende : Datum
  deriving DecidableEq, Repr

/-- Dauer in Tagen, Beginn und Ende mitgezählt. -/
def Dienst.dauerTage (d : Dienst) : Nat := Datum.toTag d.ende + 1 - Datum.toTag d.beginn

/-- § 13 Abs 1 Z 1: Der Dienst dauert kürzer als zwei Monate (Annahme 1 im Dateikopf). -/
def Dienst.kuerzerAlsZweiMonate (d : Dienst) : Bool :=
  Datum.toTag d.ende + 1 < Datum.toTag (Datum.plusMonate d.beginn 2)

/-- § 13 Abs 1 Z 2: Zeitsoldat (§ 23 WG 2001, `Praesenzdienstart.zeitsoldat`), der ununterbrochen länger
    als vier Jahre dauert. -/
def Dienst.zeitsoldatUeberVierJahre (d : Dienst) : Bool :=
  d.art == .praesenz .zeitsoldat && Datum.toTag (Datum.plusMonate d.beginn 48) < Datum.toTag d.ende + 1

/-- § 13: Letzter Tag des Kündigungs- und Entlassungsschutzes (als Tageszahl). Z 1 bei Dienst unter
    zwei Monaten: halbe Dauer nach der Beendigung, auf ganze Tage aufgerundet (Abs 2); Z 2 bei
    Zeitsoldat über vier Jahre: vier Jahre ab Antritt; Z 3 bei Ausbildungsdienst nach vollständigem
    Grundwehrdienst: ein Monat nach Beendigung, spätestens ein Monat nach Ablauf des zwölften Monats;
    Z 4 sonst: ein Monat nach Beendigung. -/
def schutzEnde (d : Dienst) : Nat :=
  if d.kuerzerAlsZweiMonate then Datum.toTag d.ende + (d.dauerTage + 1) / 2
  else if d.zeitsoldatUeberVierJahre then Datum.toTag (Datum.plusMonate d.beginn 48)
  else match d.art with
    | .ausbildung true =>
      min (Datum.toTag (Datum.plusMonate d.ende 1)) (Datum.toTag (Datum.plusMonate (Datum.vortag (Datum.plusMonate d.beginn 12)) 1))
    | _ => Datum.toTag (Datum.plusMonate d.ende 1)

/-- Eine Kündigung oder Entlassung durch den Arbeitgeber und ihr Umfeld. -/
structure Beendigung where
  /-- Tag des Ausspruchs. -/
  tag : Datum
  /-- Tag der Erlassung des Einberufungsbefehls bzw. Zustellung des Zuweisungsbescheides
      (§ 12 Abs 2). -/
  erlassung : Datum
  /-- Tag, an dem der Arbeitgeber die Mitteilung nach § 5 erhielt (`none`: noch nicht). -/
  mitteilungAnArbeitgeber : Option Datum := none
  /-- § 12 Abs 2: Der Arbeitnehmer hat binnen drei Arbeitstagen nach Zugang der Beendigungserklärung
      mitgeteilt (§ 5). -/
  mitteilungBinnenDreiArbeitstagen : Bool := false
  /-- § 12 Abs 3 Satz 1: Die Zustimmung des Gerichts wurde vor dem Ausspruch eingeholt. -/
  gerichtlicheZustimmung : Bool := false
  /-- § 12 Abs 3 Satz 2: Betrieb stillgelegt und Weiterbeschäftigung im Unternehmen unmöglich. -/
  stillgelegtOhneWeiterbeschaeftigung : Bool := false
  /-- § 12 Abs 7 Satz 2 und 3: Es gilt der besondere Schutz nach ArbVG §§ 120 bis 122, MSchG §§ 10, 12
      oder VKG § 7. -/
  anderesSonderschutzregime : Bool := false
  deriving DecidableEq, Repr

/-- Wirkung einer Kündigung oder Entlassung nach dem APSG. -/
inductive Wirkung where
  /-- § 12 Abs 1, 2, 5: rechtsunwirksam. -/
  | rechtsunwirksam
  /-- § 12 Abs 3 Satz 1: mit vorheriger Zustimmung des Gerichts vom APSG nicht gehindert. -/
  | nichtGehindertGerichtZugestimmt
  /-- § 12 Abs 3 Satz 2: bei Stilllegung vom APSG nicht gehindert. -/
  | nichtGehindertStilllegung
  /-- Außerhalb des Schutzzeitraums: das APSG sagt nichts, das allgemeine Recht entscheidet. -/
  | ausserhalbDesSchutzes
  /-- § 1 Abs 2 oder § 12 Abs 7: das APSG ist auf das Arbeitsverhältnis nicht anzuwenden. -/
  | apsgNichtAnwendbar
  deriving DecidableEq, Repr

/-- Kennt der Arbeitgeber die Einberufung am Ausspruchstag (Mitteilung an oder vor dem Tag)? -/
def kenntnis (b : Beendigung) : Bool :=
  match b.mitteilungAnArbeitgeber with
  | some m => Datum.toTag m ≤ Datum.toTag b.tag
  | none => false

/-- § 12 Abs 2: Ausspruch in Unkenntnis binnen 14 Tagen ab Erlassung. -/
def unkenntnisInnerhalb14Tagen (b : Beendigung) : Bool :=
  !kenntnis b && Datum.toTag b.erlassung ≤ Datum.toTag b.tag && Datum.toTag b.tag ≤ Datum.toTag b.erlassung + 14

/-- § 12 Abs 1: Der Ausspruch liegt im Zeitraum von der Mitteilung bis zum Tag nach § 13. -/
def imSchutzzeitraum (d : Dienst) (b : Beendigung) : Bool :=
  kenntnis b && Datum.toTag b.tag ≤ schutzEnde d

/-- Wirkung einer Kündigung oder Entlassung nach § 1 Abs 2, § 12 und § 13 APSG. -/
def wirkung (a : Arbeitsverhaeltnis) (d : Dienst) (b : Beendigung) : Wirkung :=
  if !gilt a || b.anderesSonderschutzregime then .apsgNichtAnwendbar
  else if unkenntnisInnerhalb14Tagen b && b.mitteilungBinnenDreiArbeitstagen then .rechtsunwirksam
  else if imSchutzzeitraum d b then
    if b.gerichtlicheZustimmung then .nichtGehindertGerichtZugestimmt
    else if b.stillgelegtOhneWeiterbeschaeftigung then .nichtGehindertStilllegung
    else .rechtsunwirksam
  else .ausserhalbDesSchutzes

/-- § 12 Abs 7 Satz 1: Für Arbeitnehmer, die unter den Kündigungs- und Entlassungsschutz nach dem APSG
    fallen, gelten die §§ 105 bis 107 ArbVG nicht. Im Modell: Ist die Wirkung eine des APSG (unwirksam
    oder, mit Zustimmung beziehungsweise Stilllegung, „nicht gehindert“), ist die Anfechtung nach ArbVG
    ausgeschlossen. Außerhalb des Schutzes oder bei Nichtanwendbarkeit des APSG sagt § 12 Abs 7 Satz 1
    nichts (das ArbVG gilt dann nach seinen eigenen Regeln). -/
def arbvgAusgeschlossen : Wirkung → Bool
  | .rechtsunwirksam | .nichtGehindertGerichtZugestimmt | .nichtGehindertStilllegung => true
  | .ausserhalbDesSchutzes | .apsgNichtAnwendbar => false

/-- Befund: Im Schutzzeitraum (Arbeitgeber kennt die Einberufung, Ausspruch bis zum Schutzende, APSG
    anwendbar) sind die §§ 105 bis 107 ArbVG ausgeschlossen, nach dem Schutzende nicht. -/
theorem apsg_schutz_schliesst_arbvg_aus (a : Arbeitsverhaeltnis) (d : Dienst) (b : Beendigung)
    (ha : gilt a = true) (hs : b.anderesSonderschutzregime = false) (hk : kenntnis b = true) :
    (Datum.toTag b.tag ≤ schutzEnde d → arbvgAusgeschlossen (wirkung a d b) = true) ∧
    (schutzEnde d < Datum.toTag b.tag → arbvgAusgeschlossen (wirkung a d b) = false) := by
  have hu : unkenntnisInnerhalb14Tagen b = false := by simp [unkenntnisInnerhalb14Tagen, hk]
  constructor
  · intro hf
    cases hz : b.gerichtlicheZustimmung <;> cases hst : b.stillgelegtOhneWeiterbeschaeftigung <;>
      simp [wirkung, ha, hs, hu, imSchutzzeitraum, hk, hf, hz, hst, arbvgAusgeschlossen]
  · intro hf
    have hn : ¬ Datum.toTag b.tag ≤ schutzEnde d := Nat.not_le.mpr hf
    simp [wirkung, ha, hs, hu, imSchutzzeitraum, hk, hn, arbvgAusgeschlossen]

/-- Der Grundwehrdienst vom 1. Juli bis 31. Dezember 2027. -/
def grundwehrdienst : Dienst :=
  { art := .praesenz .grundwehrdienst, beginn := ⟨2027, 7, 1⟩, ende := ⟨2027, 12, 31⟩ }

/-- Beispiele für alle Wirkungen: Mitteilung am 1. Mai, Kündigung am 10. Mai ohne Zustimmung; mit
    Zustimmung; bei Stilllegung; nach Schutzende; in Unkenntnis binnen 14 Tagen mit rechtzeitiger
    Mitteilung; Gemeindebedienstete. -/
example :
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 5, 10⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungAnArbeitgeber := some ⟨2027, 5, 1⟩ }
      = .rechtsunwirksam ∧
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 5, 10⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungAnArbeitgeber := some ⟨2027, 5, 1⟩,
        gerichtlicheZustimmung := true } = .nichtGehindertGerichtZugestimmt ∧
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 5, 10⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungAnArbeitgeber := some ⟨2027, 5, 1⟩,
        stillgelegtOhneWeiterbeschaeftigung := true } = .nichtGehindertStilllegung ∧
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2028, 2, 1⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungAnArbeitgeber := some ⟨2027, 5, 1⟩ }
      = .ausserhalbDesSchutzes ∧
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 4, 25⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungBinnenDreiArbeitstagen := true }
      = .rechtsunwirksam ∧
    wirkung .landGemeindeverbandGemeinde grundwehrdienst
      { tag := ⟨2027, 5, 10⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungAnArbeitgeber := some ⟨2027, 5, 1⟩ }
      = .apsgNichtAnwendbar := by
  decide

/-- Befund: Im Schutzzeitraum ist eine Kündigung ohne gerichtliche Zustimmung und ohne Stilllegung
    rechtsunwirksam (§ 12 Abs 1, 3, 5). -/
theorem ohne_zustimmung_unwirksam (a : Arbeitsverhaeltnis) (d : Dienst) (b : Beendigung)
    (ha : gilt a = true) (hs : b.anderesSonderschutzregime = false)
    (hz : b.gerichtlicheZustimmung = false) (hst : b.stillgelegtOhneWeiterbeschaeftigung = false)
    (hk : kenntnis b = true) (hf : Datum.toTag b.tag ≤ schutzEnde d) :
    wirkung a d b = .rechtsunwirksam := by
  have hu : unkenntnisInnerhalb14Tagen b = false := by simp [unkenntnisInnerhalb14Tagen, hk]
  simp [wirkung, ha, hs, hu, imSchutzzeitraum, hk, hf, hz, hst]

/-- Befund: Mit vorheriger gerichtlicher Zustimmung hindert das APSG die Kündigung im Schutzzeitraum nicht. -/
theorem zustimmung_hindert_nicht (a : Arbeitsverhaeltnis) (d : Dienst) (b : Beendigung)
    (ha : gilt a = true) (hs : b.anderesSonderschutzregime = false)
    (hz : b.gerichtlicheZustimmung = true) (hk : kenntnis b = true) (hf : Datum.toTag b.tag ≤ schutzEnde d) :
    wirkung a d b = .nichtGehindertGerichtZugestimmt := by
  have hu : unkenntnisInnerhalb14Tagen b = false := by simp [unkenntnisInnerhalb14Tagen, hk]
  simp [wirkung, ha, hs, hu, imSchutzzeitraum, hk, hf, hz]

/-- Befund: Nach dem Schutzende liegt die Kündigung außerhalb des Schutzes, sofern der Arbeitgeber die
    Einberufung kannte. -/
theorem nach_schutzende_ausserhalb (a : Arbeitsverhaeltnis) (d : Dienst) (b : Beendigung)
    (ha : gilt a = true) (hs : b.anderesSonderschutzregime = false) (hk : kenntnis b = true)
    (hf : schutzEnde d < Datum.toTag b.tag) : wirkung a d b = .ausserhalbDesSchutzes := by
  have hu : unkenntnisInnerhalb14Tagen b = false := by simp [unkenntnisInnerhalb14Tagen, hk]
  have hn : ¬ Datum.toTag b.tag ≤ schutzEnde d := Nat.not_le.mpr hf
  simp [wirkung, ha, hs, hu, imSchutzzeitraum, hk, hn]

/-- Befund: Kündigung in Unkenntnis 5 Tage nach Erlassung wird mit rechtzeitiger Mitteilung unwirksam;
    ohne rechtzeitige Mitteilung bleibt sie außerhalb des Schutzes. -/
theorem unkenntnis_14_tage :
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 4, 25⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungBinnenDreiArbeitstagen := true }
      = .rechtsunwirksam ∧
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 4, 25⟩, erlassung := ⟨2027, 4, 20⟩ } = .ausserhalbDesSchutzes := by
  decide

/-- Befund: Die Frist von 14 Tagen ab Erlassung am 20. April reicht bis 4. Mai; am 5. Mai ist sie
    abgelaufen (Unkenntnis, Mitteilung rechtzeitig, trotzdem außerhalb des Schutzes). -/
theorem nach_14_tagen_ausserhalb :
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 5, 5⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungBinnenDreiArbeitstagen := true }
      = .ausserhalbDesSchutzes ∧
    wirkung .privatrechtlich grundwehrdienst
      { tag := ⟨2027, 5, 4⟩, erlassung := ⟨2027, 4, 20⟩, mitteilungBinnenDreiArbeitstagen := true }
      = .rechtsunwirksam := by
  decide

/-- Befund (§ 12 Abs 7 Satz 2 und 3): Wer unter besonderem Schutz nach ArbVG §§ 120 bis 122, MSchG oder
    VKG steht, hat den Schutz des APSG nicht. -/
theorem anderer_sonderschutz_nicht_anwendbar (a : Arbeitsverhaeltnis) (d : Dienst) (b : Beendigung)
    (h : b.anderesSonderschutzregime = true) : wirkung a d b = .apsgNichtAnwendbar := by
  simp [wirkung, h]

/-- Befund (§ 13 Abs 1 Z 4): Beim Grundwehrdienst bis 31. Dezember 2027 endet der Schutz am 31. Jänner
    2028, einen Monat nach Beendigung. -/
theorem grundwehrdienst_ein_monat : schutzEnde grundwehrdienst = Datum.toTag ⟨2028, 1, 31⟩ := by
  decide

/-- Befund (§ 13 Abs 1 Z 1 und Abs 2): Eine Waffenübung vom 1. bis 20. September 2027 (20 Tage) schützt
    10 Tage nach dem Ende; eine von 21 Tagen aufgerundet 11 Tage. -/
theorem kurzer_dienst_halbe_dauer :
    schutzEnde { art := .praesenz .milizuebungen, beginn := ⟨2027, 9, 1⟩, ende := ⟨2027, 9, 20⟩ }
      = Datum.toTag ⟨2027, 9, 30⟩ ∧
    schutzEnde { art := .praesenz .milizuebungen, beginn := ⟨2027, 9, 1⟩, ende := ⟨2027, 9, 21⟩ }
      = Datum.toTag ⟨2027, 10, 2⟩ := by
  decide

/-- Befund (§ 13 Abs 1 Z 2): Ein Zeitsoldat, der von 2027 an fünf Jahre dient, ist nur bis vier Jahre
    nach Antritt geschützt, also nicht bis zum Ende (und einen Monat danach). -/
theorem zeitsoldat_schutz_endet_im_dienst :
    let z : Dienst := { art := .praesenz .zeitsoldat, beginn := ⟨2027, 7, 1⟩, ende := ⟨2032, 6, 30⟩ }
    schutzEnde z = Datum.toTag ⟨2031, 7, 1⟩ ∧ schutzEnde z < Datum.toTag z.ende := by
  decide

/-- Beispiele für Ausbildungsdienst nach vollständigem Grundwehrdienst: bei 6 Monaten ein Monat nach
    dem Ende; bei 24 Monaten spätestens ein Monat nach Ablauf des zwölften Monats; Zivildienst: ein
    Monat danach. -/
example :
    schutzEnde { art := .ausbildung true, beginn := ⟨2027, 1, 1⟩, ende := ⟨2027, 6, 30⟩ }
      = Datum.toTag ⟨2027, 7, 30⟩ ∧
    schutzEnde { art := .ausbildung true, beginn := ⟨2027, 1, 1⟩, ende := ⟨2028, 12, 31⟩ }
      = Datum.toTag ⟨2028, 1, 31⟩ ∧
    schutzEnde { art := .zivildienst, beginn := ⟨2027, 1, 1⟩, ende := ⟨2027, 9, 30⟩ }
      = Datum.toTag ⟨2027, 10, 30⟩ := by
  decide

end AustrianLawLean.APSG.Kuendigungsschutz
