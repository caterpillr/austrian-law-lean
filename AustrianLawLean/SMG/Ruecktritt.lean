import AustrianLawLean.SMG.Suchtgift
import AustrianLawLean.StPO.Diversion

/-!
# Vorläufiger Rücktritt von der Verfolgung (§§ 35, 37, 38 SMG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Suchtmittelgesetz (Gesetzesnummer
10011040): § 35 (`NOR40180744`), § 37 (`NOR40093196`), § 38 (`NOR40173757`).

Gerechnet ist nur die heutige Rechtslage; die gerechneten §§ 35, 37 und 38 gelten so seit dem 1. Juni 2016. Für frühere Tage gibt das Modul keine verlässliche Antwort.

Zitate:
* **§ 35 Abs 1 SMG:** „Die Staatsanwaltschaft hat unter den in den Abs. 3 bis 7 genannten
  Voraussetzungen und Bedingungen von der Verfolgung einer Straftat nach den §§ 27 Abs. 1 oder 2 oder
  30, die ausschließlich für den eigenen persönlichen Gebrauch oder den persönlichen Gebrauch eines
  anderen begangen worden ist, ohne dass der Beschuldigte daraus einen Vorteil gezogen hat, unter
  Bestimmung einer Probezeit von einem Jahr bis zu zwei Jahren vorläufig zurückzutreten.“
* **§ 35 Abs 2 SMG:** „Die Staatsanwaltschaft hat unter den Voraussetzungen und Bedingungen der Abs. 3
  bis 7 auch von der Verfolgung einer anderen Straftat nach den §§ 27 oder 30 bis 31a, einer Straftat
  nach den §§ 28 oder 28a, sofern der Beschuldigte an Suchtmittel gewöhnt ist, oder einer im
  Zusammenhang mit der Beschaffung von Suchtmitteln begangenen Straftat unter Bestimmung einer
  Probezeit von einem Jahr bis zu zwei Jahren vorläufig zurückzutreten, wenn 1. die Straftat nicht in
  die Zuständigkeit des Schöffen- oder Geschworenengerichts fällt, 2. die Schuld des Beschuldigten
  nicht als schwer anzusehen wäre und 3. der Rücktritt nicht weniger als eine Verurteilung geeignet
  erscheint, den Beschuldigten von solchen Straftaten abzuhalten.“
* **§ 35 Abs 3 Z 2 SMG:** „Ein vorläufiger Rücktritt von der Verfolgung setzt voraus, dass […] 2. eine
  Stellungnahme einer geeigneten ärztlichen Einrichtung der Justiz oder, sofern diese nicht zur
  Verfügung steht, der Bezirksverwaltungsbehörde als Gesundheitsbehörde darüber eingeholt worden
  sind, ob der Beschuldigte einer gesundheitsbezogenen Maßnahme gemäß § 11 Abs. 2 bedarf, um welche
  Maßnahme es sich gegebenenfalls handeln soll, ob eine solche Maßnahme zweckmäßig, ihm nach den
  Umständen möglich und zumutbar und nicht offenbar aussichtslos ist.“
* **§ 35 Abs 4 SMG:** „Die Staatsanwaltschaft hat von der Einholung einer Stellungnahme gemäß Abs. 3
  Z 2 abzusehen, wenn der Beschuldigte ausschließlich deshalb verfolgt wird, weil er 1. Stoffe oder
  Zubereitungen aus der Cannabispflanze, die in § 27 Abs. 1 Z 3 genannten Pilze oder einen
  psychotropen Stoff zum ausschließlich persönlichen Gebrauch erworben, besessen, erzeugt, befördert,
  eingeführt oder ausgeführt oder einem anderen ausschließlich für dessen persönlichen Gebrauch
  angeboten, überlassen oder verschafft habe, ohne daraus einen Vorteil zu ziehen, oder 2. die in § 27
  Abs. 1 Z 2 und 3 genannten Pflanzen oder Pilze zum Zweck der Gewinnung oder des Missbrauchs von
  Suchtgift ausschließlich für den persönlichen Gebrauch oder persönlichen Gebrauch eines anderen
  angebaut habe. Eine Stellungnahme ist jedoch einzuholen, wenn gegen den Beschuldigten innerhalb der
  letzten fünf Jahre vor diesem Strafverfahren bereits ein Ermittlungsverfahren wegen einer Straftat
  nach den §§ 27 bis 31a geführt wurde.“
* **§ 35 Abs 6 SMG:** „Bedarf der Beschuldigte einer gesundheitsbezogenen Maßnahme gemäß § 11 Abs. 2,
  so hat die Staatsanwaltschaft den vorläufigen Rücktritt von der Verfolgung davon abhängig zu
  machen, dass sich der Beschuldigte – hat er einen gesetzlichen Vertreter, mit dessen Zustimmung –
  bereit erklärt, sich einer solchen Maßnahme, gegebenenfalls einschließlich einer bis zu sechs Monate
  dauernden stationären Aufnahme, zu unterziehen. Ist eine solche Maßnahme trotz der Bereitschaft des
  Beschuldigten, sich dieser zu unterziehen, nicht zweckmäßig, nach den Umständen nicht möglich oder
  nicht zumutbar oder offenbar aussichtslos, so hat die Staatsanwaltschaft, soweit dies möglich und
  zweckmäßig ist, den vorläufigen Rücktritt davon abhängig zu machen, dass sich der Beschuldigte – hat
  er einen gesetzlichen Vertreter, mit dessen Zustimmung – bereit erklärt, während der Probezeit
  bestimmte Pflichten zu erfüllen, die als Weisungen (§ 51 StGB) erteilt werden könnten.“
* **§ 35 Abs 8 Satz 4 und 5 SMG:** „Der Lauf der Probezeit beginnt mit der Zustellung der
  Verständigung. Die Probezeit wird in die Verjährungsfrist nicht eingerechnet.“
* **§ 37 SMG:** „Nach Einbringen der Anklage hat das Gericht die §§ 35 und 36 sinngemäß anzuwenden und
  das Verfahren unter den für die Staatsanwaltschaft geltenden Voraussetzungen bis zum Schluss der
  Hauptverhandlung mit Beschluss einzustellen.“
* **§ 38 Abs 1 SMG:** „Das Strafverfahren ist fortzusetzen, wenn vor Ablauf der Probezeit 1. gegen den
  Beschuldigten (Angeklagten) wegen einer weiteren Straftat nach diesem Bundesgesetz oder wegen einer
  im Zusammenhang mit seiner Gewöhnung an Suchtmittel begangenen Straftat ein Strafantrag gestellt
  wird, 2. der Beschuldigte (Angeklagte) sich beharrlich der gesundheitsbezogenen Maßnahme (§ 35
  Abs. 6 erster Satz) oder dem Einfluss des Bewährungshelfers (§ 35 Abs. 7) entzieht oder übernommene
  Pflichten (§ 35 Abs. 6 zweiter Satz) nicht hinreichend erfüllt und die Fortsetzung des Verfahrens
  geboten erscheint, um den Beschuldigten (Angeklagten) von Straftaten nach diesem Bundesgesetz
  abzuhalten, oder 3. der Beschuldigte (Angeklagte) einen Antrag auf Fortsetzung des Strafverfahrens
  stellt.“
* **§ 38 Abs 2 SMG:** „Im Fall des Abs. 1 Z 1 ist jedoch neuerlich von der Verfolgung zurückzutreten
  oder das Strafverfahren neuerlich einzustellen, wenn das wegen der weiteren Straftat geführte
  Strafverfahren auf andere Weise als durch einen Schuldspruch beendet wird.“
* **§ 38 Abs 3 SMG:** „Sofern das Strafverfahren nicht nachträglich fortzusetzen ist, hat die
  Staatsanwaltschaft nach Ablauf der Probezeit und Erfüllung allfälliger Pflichten von der Verfolgung
  endgültig zurückzutreten. Das Gericht hat in diesem Fall das Strafverfahren mit Beschluss endgültig
  einzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "SMG §35"` und `"SMG §35 Abs1"` beim Justiz (OGH). Im Wortlaut der
Rechtssätze:
* **RS0117053** (ECLI:AT:OGH0002:2002:RS0117053): »Die vorläufige Zurücklegung der Anzeige durch die
  Staatsanwaltschaft gemäß § 35 Abs 1 SMG ist obligatorisch, während die Entscheidung gemäß § 35 Abs 2
  SMG fakultativ und damit in das (gebundene) Ermessen der Staatsanwaltschaft gelegt ist.«
  (`abs1_zwingend_ohne_schuld_und_praevention`, `abs2_kann_nie_ueber_abs1`.)
* **RS0132559** (ECLI:AT:OGH0002:2019:RS0132559): »Im Fall einer § 27 Abs 1 und 2 SMG subsumierbaren
  Tat ist die vorläufige Einstellung des Verfahrens durch das Gericht nach § 37 iVm § 35 Abs 1 SMG an
  keine Überlegungen zur Schwere der Schuld oder zur Prävention geknüpft.« Das ist die Rechtsprechung
  hinter `abs1_zwingend_ohne_schuld_und_praevention`.
* **RS0131952** (ECLI:AT:OGH0002:2018:RS0131952): Das Diversionskriterium des § 35 Abs 1 SMG und die Voraussetzung »ausschließlich zum persönlichen Gebrauch« des § 27 Abs 2 SMG »werden insofern gleich
  verstanden«. Das Modell setzt beides über dasselbe Merkmal der `Suchtgift.Tat` um
  (`eigengebrauch_ist_abs1_fall`).
* **RS0121807** (ECLI:AT:OGH0002:2007:RS0121807): § 35 Abs 2 SMG ist »fakultativ und damit in das
  pflichtgemäße Ermessen der Staatsanwaltschaft beziehungsweise des Gerichts gelegt«. Das Modell gibt
  deshalb bei Abs 2 nur `ruecktrittImErmessen` zurück, nie „geboten“.
* **RS0131597** (ECLI:AT:OGH0002:2017:RS0131597) zu Abs 1 und Abs 2 nebeneinander (einheitliche
  Erledigung nach Abs 2) ist nicht modelliert.

## Befunde

* **Eigengebrauch: Rücktritt ohne Wertung (`abs1_zwingend_ohne_schuld_und_praevention`):** Liegt der
  Fall des Abs 1 vor (§ 27 Abs 1 oder 2 oder § 30, ausschließlich persönlicher Gebrauch, kein Vorteil)
  und ist die Stellungnahme da oder entbehrlich, ist der vorläufige Rücktritt geboten, egal ob die
  Schuld schwer ist, das Schöffengericht zuständig wäre oder Prävention dagegen spräche.
* **Abs 2 kann nie mehr als Abs 1 (`abs2_schwere_schuld_sperrt`):** Außerhalb des Abs 1 sperren
  schwere Schuld und Schöffen- oder Geschworenengericht den Rücktritt. Die Parameter dort sind
  Wertungen der Staatsanwaltschaft.
* **Cannabis ohne Gutachten, aber nur ohne Vorverfahren (`cannabis_stellungnahme_entbehrlich`,
  `vorverfahren_macht_stellungnahme_noetig`):** Wird jemand ausschließlich wegen Cannabis, Pilzen
  oder psychotropen Stoffen zum persönlichen Gebrauch ohne Vorteil verfolgt, entfällt die
  Stellungnahme nach Abs 3 Z 2; lief aber in den letzten fünf Jahren ein Ermittlungsverfahren nach
  §§ 27 bis 31a, ist sie doch einzuholen.
* **Dieselbe Probezeit wie bei der Diversion (`probezeit_wie_stpo`):** Die Probezeit von einem bis
  zwei Jahren stimmt mit `StPO.Diversion.probezeitZulaessig` überein, das das Modell für § 203 StPO
  verwendet.
* **Eigengebrauch bleibt unter der Diversionsgrenze des § 198 Abs 2 Z 1 StPO
  (`eigengebrauch_unter_fuenf_jahren`):** Alles, was als Fall des Abs 1 gilt, ist mit höchstens ein
  Jahr bedroht, also nie mit mehr als fünf Jahren. Das ist ein Satz über die Strafdrohung, keine
  Aussage über das Verhältnis der beiden Verfahrenswege.
* **Fortsetzung (`antrag_setzt_fort`, `endgueltig_nur_nach_probezeit`):** Ein Antrag des
  Beschuldigten setzt das Verfahren immer fort; endgültig zurückgetreten wird erst nach Ablauf der
  Probezeit und Erfüllung der Pflichten.

**Annahmen:** (1) Die Bezeichnung der Straftat (`Delikt`) kommt aus `SMG.Suchtgift` oder ist ein
Parameter. Als andere Straftat nach §§ 27 oder 30 bis 31a (Abs 2) zählt jede Tat nach § 27 außerhalb des
Abs 1 und 2 (Abs 2a bis 4); Straftaten nach §§ 30 bis 31a sind nur als Parameter (`andere27`)
vorgesehen. (2) Schwere Schuld, Prävention („nicht weniger als eine Verurteilung geeignet“) und die
Zuständigkeit des Schöffen- oder Geschworenengerichts sind Parameter. (3) Probezeit in ganzen
Monaten.

## Nicht modelliert

* Auswahl der Bedingungen im Einzelfall (Abs 6 ist nur als Ergebnistyp `Bedingung`), Bewährungshilfe
  (Abs 7), stationäre Aufnahme bis zu sechs Monaten, Zustimmung des gesetzlichen Vertreters.
* Der Satz „Ebenso ist vorzugehen“ in Abs 2 (weitere Straftat während der Probezeit nach Abs 1),
  Begutachtung nach Abs 5, Mitteilungen und Belehrung (Abs 8), die Rechtsfolgen der Verjährung, der
  Abtretungsbericht (Abs 9, § 38 Abs 1a), das Zusammentreffen mehrerer Taten (RS0131597), Rechtsmittel.
* Der Rücktritt nach § 35 Abs 1 und 2 setzt eine Tat voraus; ob sie vorliegt, entscheidet das
  Strafverfahren. Das Zusammenspiel mit Jugendlichen (JGG) steht in Fall 6.9.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 37, 38 SMG, OGH RS0117053, RS0132559, RS0131952, RS0121807 | `abs1_zwingend_ohne_schuld_und_praevention`, `abs2_schwere_schuld_sperrt`, `eigengebrauch_unter_fuenf_jahren`

namespace AustrianLawLean.SMG.Ruecktritt

/-- Art der Straftat für § 35 SMG. -/
inductive Delikt where
  /-- § 27 Abs 1 oder 2 (oder § 30): Grundtatbestand und persönlicher Gebrauch (Abs 1). -/
  | s27Abs1Oder2
  /-- Andere Straftat nach §§ 27 oder 30 bis 31a (Abs 2), etwa Gewerbsmäßigkeit oder
      öffentlicher Verkauf. -/
  | andere27
  /-- Straftat nach §§ 28 oder 28a (Abs 2 nur, wenn der Beschuldigte gewöhnt ist). -/
  | s28Oder28a
  /-- Im Zusammenhang mit der Beschaffung von Suchtmitteln begangene Straftat (Abs 2). -/
  | beschaffung
  /-- Sonstige Straftat: § 35 gilt nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ordnet eine `Suchtgift.Tat` dem § 35 SMG zu: Tat nach § 27 außerhalb von Abs 2a bis 4 sind der
    Fall des Abs 1 (§ 27 Abs 1 oder 2), die übrigen Taten nach § 27 „andere Straftaten“ des Abs 2,
    Taten nach §§ 28, 28a bilden eine eigene Gruppe. `none`: nicht vorschriftswidrig. -/
def deliktVon (t : Suchtgift.Tat) : Option Delikt :=
  match Suchtgift.ergebnis t with
  | .nichtVorschriftswidrig => none
  | .strafbar .s28 _ => some .s28Oder28a
  | .strafbar .s28a _ => some .s28Oder28a
  | .strafbar .s27 _ =>
      if t.abs4Z1 || t.gewerbsmaessig || t.kriminelleVereinigung || t.abs2a
      then some .andere27 else some .s27Abs1Oder2

/-- Sachverhalt für § 35 SMG. Wertungen sind Parameter. -/
structure Fall where
  delikt : Delikt
  /-- Abs 1: ausschließlich für den eigenen persönlichen Gebrauch oder den persönlichen Gebrauch
      eines anderen begangen, ohne dass der Beschuldigte daraus einen Vorteil gezogen hat. -/
  persoenlichOhneVorteil : Bool := false
  /-- Abs 2: Der Beschuldigte ist an Suchtmittel gewöhnt (für §§ 28, 28a). -/
  gewoehnt : Bool := false
  /-- Abs 2 Z 1: Die Straftat fällt in die Zuständigkeit des Schöffen- oder Geschworenengerichts. -/
  schoeffenGeschworenen : Bool := false
  /-- Abs 2 Z 2: Die Schuld wäre als schwer anzusehen (Wertung, Parameter). -/
  schwereSchuld : Bool := false
  /-- Abs 2 Z 3: Der Rücktritt erscheint nicht weniger als eine Verurteilung geeignet, den
      Beschuldigten abzuhalten (Wertung, Parameter). -/
  praeventionGenuegt : Bool := true
  /-- Abs 3 Z 2: Die Stellungnahme wurde eingeholt. -/
  stellungnahmeEingeholt : Bool := false
  /-- Abs 4: Verfolgt wird ausschließlich wegen Cannabis, Pilzen, psychotropem Stoff oder den
      Pflanzen oder Pilzen für den ausschließlich persönlichen Gebrauch, ohne Vorteil. -/
  nurCannabisPilzePsychotrop : Bool := false
  /-- Abs 4 Satz 2: Innerhalb der letzten fünf Jahre lief schon ein Ermittlungsverfahren nach
      §§ 27 bis 31a. -/
  vorverfahren5Jahre : Bool := false
  deriving DecidableEq, Repr

/-- Abs 4: Die Staatsanwaltschaft hat von der Einholung der Stellungnahme abzusehen (nur Cannabis,
    Pilze, psychotrope Stoffe zum persönlichen Gebrauch, und kein Vorverfahren in fünf Jahren). -/
def Fall.stellungnahmeEntbehrlich (f : Fall) : Bool :=
  f.nurCannabisPilzePsychotrop && !f.vorverfahren5Jahre

/-- Abs 3 Z 2 ist erfüllt: Stellungnahme eingeholt oder nach Abs 4 entbehrlich. -/
def Fall.stellungnahmeOk (f : Fall) : Bool :=
  f.stellungnahmeEingeholt || f.stellungnahmeEntbehrlich

/-- Abs 1: Fall des obligatorischen vorläufigen Rücktritts (ohne Z 1 bis 3 des Abs 2). -/
def Fall.istAbs1 (f : Fall) : Bool :=
  decide (f.delikt = .s27Abs1Oder2) && f.persoenlichOhneVorteil

/-- Abs 2: Tatbestandsgruppe (andere Straftat nach §§ 27 oder 30 bis 31a, §§ 28 oder 28a bei
    Gewöhnung, Beschaffungsdelikt) und Z 1 bis 3. -/
def Fall.istAbs2 (f : Fall) : Bool :=
  (decide (f.delikt = .s27Abs1Oder2) || decide (f.delikt = .andere27) ||
    (decide (f.delikt = .s28Oder28a) && f.gewoehnt) || decide (f.delikt = .beschaffung)) &&
  !f.schoeffenGeschworenen && !f.schwereSchuld && f.praeventionGenuegt

/-- Ausgang der Prüfung nach § 35 SMG. -/
inductive Ergebnis where
  /-- Weder Abs 1 noch Abs 2 liegen vor: § 35 SMG greift nicht (das sagt nichts über Strafbarkeit
      oder eine Diversion nach der StPO). -/
  | keinRuecktritt
  /-- Abs 1 oder Abs 2 wären erfüllt, aber die Stellungnahme (Abs 3 Z 2) fehlt noch. -/
  | stellungnahmeFehlt
  /-- Abs 1: Die Staatsanwaltschaft hat vorläufig zurückzutreten (obligatorisch, RS0117053). -/
  | ruecktrittGeboten
  /-- Abs 2: Rücktritt im pflichtgemäßen Ermessen (RS0121807). -/
  | ruecktrittImErmessen
  deriving DecidableEq, Repr

/-- § 35 Abs 1 bis 4 SMG. Abs 1 geht Abs 2 vor; fehlt die Stellungnahme, bleibt die Voraussetzung
    offen. -/
def ergebnis (f : Fall) : Ergebnis :=
  if f.istAbs1 then
    (if f.stellungnahmeOk then .ruecktrittGeboten else .stellungnahmeFehlt)
  else if f.istAbs2 then
    (if f.stellungnahmeOk then .ruecktrittImErmessen else .stellungnahmeFehlt)
  else .keinRuecktritt

/-- Wer entscheidet: vor der Anklage die Staatsanwaltschaft (§ 35), danach das Gericht mit
    Beschluss bis zum Schluss der Hauptverhandlung (§ 37). -/
inductive Stelle where
  | staatsanwaltschaft
  | gericht
  deriving DecidableEq, Repr

/-- § 37 SMG: Ab dem Einbringen der Anklage entscheidet das Gericht nach denselben Voraussetzungen. -/
def zustaendig (nachAnklage : Bool) : Stelle :=
  if nachAnklage then .gericht else .staatsanwaltschaft

/-- Bedingung des Rücktritts nach Abs 6. -/
inductive Bedingung where
  /-- Kein Bedarf an einer gesundheitsbezogenen Maßnahme: Abs 6 setzt keine Bedingung. -/
  | keine
  /-- Abs 6 Satz 1: Bereitschaft zu einer gesundheitsbezogenen Maßnahme (§ 11 Abs 2). -/
  | gesundheitsbezogeneMassnahme
  /-- Abs 6 Satz 2: Maßnahme nicht zweckmäßig, nicht möglich, nicht zumutbar oder aussichtslos;
      soweit möglich und zweckmäßig: Bereitschaft zu Pflichten wie Weisungen (§ 51 StGB). -/
  | weisungen
  deriving DecidableEq, Repr

/-- § 35 Abs 6 SMG. `bedarf`: Der Beschuldigte bedarf einer Maßnahme nach § 11 Abs 2;
    `massnahmeGeeignet`: sie ist zweckmäßig, möglich, zumutbar und nicht offenbar aussichtslos. -/
def bedingung (bedarf massnahmeGeeignet : Bool) : Bedingung :=
  if !bedarf then .keine
  else if massnahmeGeeignet then .gesundheitsbezogeneMassnahme
  else .weisungen

/-- § 35 Abs 1, 2 und 8: Probezeit von einem Jahr bis zu zwei Jahren (in Monaten). -/
def probezeitOk (monate : Nat) : Bool := decide (12 ≤ monate) && decide (monate ≤ 24)

/-! ## Fortsetzung und endgültiger Rücktritt (§ 38) -/

/-- Verlauf der Probezeit. -/
structure Verlauf where
  /-- Abs 1 Z 1: Strafantrag wegen einer weiteren Straftat nach dem SMG oder einer Straftat im
      Zusammenhang mit der Gewöhnung. -/
  strafantragWeitereTat : Bool := false
  /-- Abs 2: Das Verfahren wegen der weiteren Tat endet anders als durch Schuldspruch. -/
  weitereTatOhneSchuldspruch : Bool := false
  /-- Abs 1 Z 2: Beharrliches Entziehen oder Nichterfüllen von Pflichten, und die Fortsetzung
      erscheint geboten (Wertung, Parameter). -/
  entziehtSichUndGeboten : Bool := false
  /-- Abs 1 Z 3: Der Beschuldigte beantragt die Fortsetzung. -/
  antragBeschuldigter : Bool := false
  /-- Die Probezeit ist abgelaufen. -/
  probezeitAbgelaufen : Bool := false
  /-- Allfällige Pflichten sind erfüllt (Abs 3). -/
  pflichtenErfuellt : Bool := true
  deriving DecidableEq, Repr

/-- Ausgang nach § 38. -/
inductive Fortsetzung where
  /-- Abs 1: Das Strafverfahren wird fortgesetzt. -/
  | fortsetzen
  /-- Abs 2: Neuerlicher (vorläufiger) Rücktritt oder neuerliche Einstellung. -/
  | neuerlicherRuecktritt
  /-- Abs 3: Endgültiger Rücktritt (Staatsanwaltschaft) oder endgültige Einstellung (Gericht). -/
  | endgueltigerRuecktritt
  /-- Die Probezeit läuft, oder die Pflichten sind noch offen: nichts entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 1 bis 3 SMG. -/
def fortsetzung (v : Verlauf) : Fortsetzung :=
  if v.entziehtSichUndGeboten || v.antragBeschuldigter then .fortsetzen
  else if v.strafantragWeitereTat then
    (if v.weitereTatOhneSchuldspruch then .neuerlicherRuecktritt else .fortsetzen)
  else if v.probezeitAbgelaufen && v.pflichtenErfuellt then .endgueltigerRuecktritt
  else .offen

/-! ## Sätze -/

/-- Fall des Abs 1: zwingender Rücktritt, unabhängig von Schuld, Schöffengericht und Prävention
    (RS0117053, RS0132559). -/
theorem abs1_zwingend_ohne_schuld_und_praevention (f : Fall) (h1 : f.delikt = .s27Abs1Oder2)
    (h2 : f.persoenlichOhneVorteil = true) (h3 : f.stellungnahmeOk = true) :
    ergebnis f = .ruecktrittGeboten := by
  unfold ergebnis Fall.istAbs1
  simp [h1, h2, h3]

/-- Abs 2 führt nie zu „geboten“: außerhalb des Abs 1 bleibt höchstens das Ermessen (RS0121807). -/
theorem abs2_kann_nie_ueber_abs1 (f : Fall) (h : f.istAbs1 = false) :
    ergebnis f ≠ .ruecktrittGeboten := by
  unfold ergebnis
  simp [h]
  cases f.istAbs2 <;> cases f.stellungnahmeOk <;> simp

/-- Schwere Schuld sperrt den Rücktritt außerhalb des Abs 1. -/
theorem abs2_schwere_schuld_sperrt (f : Fall) (h1 : f.istAbs1 = false)
    (h : f.schwereSchuld = true) : ergebnis f = .keinRuecktritt := by
  unfold ergebnis Fall.istAbs2
  simp [h1, h]

/-- Das Schöffen- oder Geschworenengericht sperrt den Rücktritt außerhalb des Abs 1. -/
theorem abs2_schoeffen_sperrt (f : Fall) (h1 : f.istAbs1 = false)
    (h : f.schoeffenGeschworenen = true) : ergebnis f = .keinRuecktritt := by
  unfold ergebnis Fall.istAbs2
  simp [h1, h]

/-- Sonstige Straftaten kommen nie in den Genuss des § 35. -/
theorem sonstige_nie (f : Fall) (h : f.delikt = .sonstige) : ergebnis f = .keinRuecktritt := by
  unfold ergebnis Fall.istAbs1 Fall.istAbs2
  simp [h]

/-- Abs 4: Nur Cannabis, Pilze oder psychotrope Stoffe ohne Vorverfahren: Stellungnahme entbehrlich. -/
theorem cannabis_stellungnahme_entbehrlich (f : Fall) (h1 : f.nurCannabisPilzePsychotrop = true)
    (h2 : f.vorverfahren5Jahre = false) : f.stellungnahmeOk = true := by
  unfold Fall.stellungnahmeOk Fall.stellungnahmeEntbehrlich
  simp [h1, h2]

/-- Abs 4 Satz 2: Mit einem Vorverfahren in den letzten fünf Jahren ist die Stellungnahme doch
    einzuholen; fehlt sie, bleibt der Rücktritt offen. -/
theorem vorverfahren_macht_stellungnahme_noetig (f : Fall) (h1 : f.vorverfahren5Jahre = true)
    (h2 : f.stellungnahmeEingeholt = false) (h3 : f.istAbs1 = true) :
    ergebnis f = .stellungnahmeFehlt := by
  unfold ergebnis
  simp [h3]
  unfold Fall.stellungnahmeOk Fall.stellungnahmeEntbehrlich
  simp [h1, h2]

/-- Die Probezeit des § 35 ist dieselbe Spanne wie die der Diversion nach § 203 StPO im Modell. -/
theorem probezeit_wie_stpo (m : Nat) : probezeitOk m = StPO.Diversion.probezeitZulaessig m := rfl

/-- Ein Antrag des Beschuldigten setzt das Verfahren immer fort (§ 38 Abs 1 Z 3). -/
theorem antrag_setzt_fort (v : Verlauf) (h : v.antragBeschuldigter = true) :
    fortsetzung v = .fortsetzen := by
  unfold fortsetzung
  simp [h]

/-- Endgültig zurückgetreten wird nur nach Ablauf der Probezeit und Erfüllung der Pflichten. -/
theorem endgueltig_nur_nach_probezeit (v : Verlauf) (h : fortsetzung v = .endgueltigerRuecktritt) :
    v.probezeitAbgelaufen = true ∧ v.pflichtenErfuellt = true := by
  unfold fortsetzung at h
  revert h
  cases v.entziehtSichUndGeboten <;> cases v.antragBeschuldigter <;>
    cases v.strafantragWeitereTat <;> cases v.weitereTatOhneSchuldspruch <;>
    cases v.probezeitAbgelaufen <;> cases v.pflichtenErfuellt <;> simp

/-- Eine Tat, die nach `deliktVon` in den Fall des Abs 1 fällt, ist mit höchstens einem Jahr
    Freiheitsstrafe bedroht, also nie mit mehr als fünf Jahren (§ 198 Abs 2 Z 1 StPO). -/
theorem eigengebrauch_unter_fuenf_jahren (t : Suchtgift.Tat)
    (h : deliktVon t = some .s27Abs1Oder2) :
    ∃ d, Suchtgift.ergebnis t = .strafbar .s27 d ∧ Suchtgift.hoechstMonate d ≤ 12 ∧
      StPO.Diversion.hoechstmassUeber d 60 = false := by
  unfold deliktVon at h
  cases he : Suchtgift.ergebnis t with
  | nichtVorschriftswidrig => simp [he] at h
  | strafbar n d =>
    cases n with
    | s28 => simp [he] at h
    | s28a => simp [he] at h
    | s27 =>
      simp only [he] at h
      refine ⟨d, rfl, ?_⟩
      have hd : d = Suchtgift.drohung27 t := by
        unfold Suchtgift.ergebnis at he
        split at he <;> (try split at he) <;> (try split at he) <;> simp_all
      subst hd
      revert h
      unfold Suchtgift.drohung27
      cases t.abs4Z1 <;> cases t.gewerbsmaessig <;> cases t.kriminelleVereinigung <;>
        cases t.abs2a <;> cases t.persoenlicherGebrauch <;>
        cases t.gewoehntBeschaffung <;>
        simp [Suchtgift.hoechstMonate, StPO.Diversion.hoechstmassUeber]

/-- Der Grundfall des Eigengebrauchs (§ 27 Abs 2 SMG, kleine Menge, keine Qualifikation) ist der Fall
    des Abs 1 (RS0131952: beide Kriterien werden gleich verstanden). -/
theorem eigengebrauch_ist_abs1_fall (t : Suchtgift.Tat)
    (hv : t.vorschriftswidrig = true) (hm : t.menge.uebersteigt = false)
    (hg : t.gewerbsmaessig = false) (hk : t.kriminelleVereinigung = false)
    (he : t.abs2a = false) (hn : t.ermoeglichtMinderjaehrigem = none) :
    deliktVon t = some .s27Abs1Oder2 := by
  have h27 := Suchtgift.unter_grenzmenge_nur_27 t hv hm
  obtain ⟨d, hd⟩ := h27
  unfold deliktVon
  rw [hd]
  simp [Suchtgift.Tat.abs4Z1, hg, hk, he, hn]

/-! ## Beispiele -/

/-- Alle vier Ausgänge von `ergebnis`: Abs 1 (geboten), Abs 2 (Ermessen), Stellungnahme fehlt, kein
    Rücktritt (schwere Schuld, sonstige Tat). -/
theorem beispiele_ergebnis :
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true,
               stellungnahmeEingeholt := true } = .ruecktrittGeboten ∧
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true } = .stellungnahmeFehlt ∧
    ergebnis { delikt := .andere27, stellungnahmeEingeholt := true } = .ruecktrittImErmessen ∧
    ergebnis { delikt := .andere27, stellungnahmeEingeholt := true, schwereSchuld := true }
      = .keinRuecktritt ∧
    ergebnis { delikt := .s28Oder28a, stellungnahmeEingeholt := true } = .keinRuecktritt ∧
    ergebnis { delikt := .s28Oder28a, gewoehnt := true, stellungnahmeEingeholt := true }
      = .ruecktrittImErmessen ∧
    ergebnis { delikt := .sonstige, persoenlichOhneVorteil := true } = .keinRuecktritt := by
  decide

/-- Abs 4 und Abs 6, § 37, Probezeit und § 38 mit allen Ausgängen. -/
theorem beispiele_rest :
    -- Abs 4: Cannabis ohne Vorverfahren, keine Stellungnahme nötig
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true,
               nurCannabisPilzePsychotrop := true } = .ruecktrittGeboten ∧
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true,
               nurCannabisPilzePsychotrop := true, vorverfahren5Jahre := true } = .stellungnahmeFehlt ∧
    bedingung false true = .keine ∧ bedingung true true = .gesundheitsbezogeneMassnahme ∧
    bedingung true false = .weisungen ∧
    zustaendig false = .staatsanwaltschaft ∧ zustaendig true = .gericht ∧
    probezeitOk 11 = false ∧ probezeitOk 12 = true ∧ probezeitOk 24 = true ∧ probezeitOk 25 = false ∧
    fortsetzung { strafantragWeitereTat := true } = .fortsetzen ∧
    fortsetzung { strafantragWeitereTat := true, weitereTatOhneSchuldspruch := true }
      = .neuerlicherRuecktritt ∧
    fortsetzung { probezeitAbgelaufen := true } = .endgueltigerRuecktritt ∧
    fortsetzung { probezeitAbgelaufen := true, pflichtenErfuellt := false } = .offen ∧
    fortsetzung {} = .offen := by
  decide

end AustrianLawLean.SMG.Ruecktritt
