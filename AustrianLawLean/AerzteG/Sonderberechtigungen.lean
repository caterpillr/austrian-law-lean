import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ärztegesetz 1998: Umfang der Berechtigung, Sonderfach und Sonderberechtigungen (§§ 31, 34 bis 36b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 31 (`NOR40279706`), § 34 (`NOR40165455`), § 35 (`NOR40225252`), § 36 (`NOR40250631`), § 36a (`NOR40106867`), § 36b (`NOR40253679`); ergänzend § 254c Abs 1 (`NOR40279723`). § 31 Abs 1 bis 3
in der Fassung des BGBl. I Nr. 65/2026 gilt rückwirkend seit dem 1. Juni 2026; die Fassung davor ist nicht gelesen.

Zitate:
* **§ 31 Abs 3 ÄrzteG** (Auszug): „Fachärztinnen/Fachärzte gemäß Abs. 2 haben ihre fachärztliche Berufstätigkeit auf
  ihr Sonderfach zu beschränken. Dies gilt nicht für“ […] „6. die Durchführung von Impfungen.“
* **§ 35 Abs 1:** „Ärzte, die nicht gemäß § 4 zur ärztlichen Berufsausübung berechtigt sind oder deren medizinische
  Doktorate nicht den Erfordernissen des § 4 Abs. 3 Z 1 entsprechen, dürfen eine ärztliche Tätigkeit nur in
  unselbstständiger Stellung und nur zu Studienzwecken ausüben.“
* **§ 35 Abs 3:** „Eine Verlängerung einer Bewilligung gemäß Abs. 2 kann durch den Klinik- bzw. Institutsvorstand oder
  durch die Österreichische Ärztekammer nur bis zur Dauer eines Jahres oder bis zum Abschluss einer wissenschaftlichen
  Arbeit, längstens aber bis zur Dauer von drei Jahren, erfolgen. Die Erteilung einer Bewilligung ist frühestens nach
  Ablauf von fünf Jahren, gerechnet vom Ablauf einer vorangegangenen Bewilligung, möglich.“
* **§ 36a Abs 1** (Auszug): „Die Anmeldung zur Eintragung in die Ärzteliste hat spätestens innerhalb von vier Wochen ab
  dem Tag der Aufnahme der Ausübung des ärztlichen Berufes zu erfolgen.“

## Rechtsprechung

* **OGH RS0121415** (7Ob136/06k, 4Ob40/24x): »Wenn nicht besondere Umstände vorliegen, ist also davon auszugehen, dass
  sich der meist konkludent zustandegekommene Behandlungsvertrag nur auf das Fachgebiet des Arztes bezieht.« […]
  »Wenn es notwendig ist, hat er den Patienten an einen Arzt eines anderen Fachgebietes zu überweisen.«
* **OGH RS0111592** (10ObS340/98t): »Fachärzten klinischer und nichtklinischer Sonderfächer ist es verwehrt, zusätzlich
  zu einer Tätigkeit als Facharzt noch weitere Tätigkeiten außerhalb des jeweiligen Sonderfaches auszuüben.« (Damalige
  Zählung § 31 Abs 3 und 5; heutige Ausnahmen Z 1 bis 6 nicht betroffen.)
* **OGH RS0125833** (8Ob115/09h): Die Abgrenzung richtet sich nach den Ausbildungsordnungen; ob sie den Patienten
  schützt, ist für Unfallchirurgie und Orthopädie bei der Hüftprothese verneint worden.
* **VwGH Ra 2016/11/0128** (`ECLI:AT:VWGH:2016:RA2016110128.L04`, Stammrechtssatz 2002/10/0026): »Anders als Fachärzte,
  die sich im Allgemeinen auf ihr Sonderfach zu beschränken haben […], sind Ärzte für Allgemeinmedizin gemäß § 31 Abs. 1
  ÄrzteG 1998 zur Ausübung einer "allgemeinärztlichen Berufsausübung" berechtigt, wobei unter "allgemeinärztlicher
  Berufstätigkeit" die ärztliche Berufstätigkeit auf allen Fachgebieten der medizinischen Wissenschaft zu verstehen
  ist«.

## Spannungen

### Verweis auf § 2 in § 35 Abs 5

**Art:** Wortlaut. **Wortlaut:** „Eine Bewilligung gemäß § 2 oder eine Verlängerung gemäß Abs. 3 ist zu versagen“;
§ 2 regelt keine Bewilligung, Satz 2 desselben Absatzes nennt „Abs. 2“. **Modell:** Die Versagung gilt für die
Bewilligung nach Abs 2.

### Die drei Jahre der Verlängerung

**Art:** Wortlaut. **Wortlaut:** § 35 Abs 3 erlaubt die Verlängerung „längstens aber bis zur Dauer von drei Jahren“. Ob
die drei Jahre die gesamte Tätigkeit oder nur die Verlängerungen messen, steht nicht da. **Modell:** Eine Verlängerung,
die in beiden Lesarten passt, ist zulässig, eine, die in keiner passt, unzulässig, dazwischen offen.

## Annahmen

* Die Tätigkeit außerhalb des Sonderfachs ist auch dort erlaubt, wo § 48 die Erste Hilfe bei drohender Lebensgefahr
  verlangt.
* Die drei Monate des § 34 laufen ab der Eintragung; am Wochenende ist der folgende Werktag offen.
* Die vier Wochen des § 36a sind 28 Tage.

## Nicht modelliert

* Die Fristenunterbrechung 2020 (COVID-19-Begleitgesetze) ist bei `anmeldung36aRechtzeitig` nicht berücksichtigt; sie betrifft nur Fristen des Jahres 2020.

Die Nostrifizierungswirkung und der Umfang der Lehrbefugnis (§ 34 Satz 1 bis 3), die Eignung der Krankenanstalten und
die Disziplinarordnung.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p34/t1/satz1: die ausländischen Doktorate der berufenen Professoren gelten als nostrifiziert; Folge für § 4`
* `@nicht-modelliert 10011138/p34/t1/satz2: Festlegung und Meldung des Umfangs durch die Universität`
* `@nicht-modelliert 10011138/p34/t1/satz5: Auflagen und Bedingungen bei der Entscheidung`
* `@nicht-modelliert 10011138/p35/abs5/satz1: ob die Ausbildung österreichischer oder EWR-Turnusärzte gefährdet wird, beurteilt die bewilligende Stelle`
* `@nicht-modelliert 10011138/p35/abs7: entsprechende Anwendung der §§ 27 und 59 auf Bewilligungsinhaber`
* `@nicht-modelliert 10011138/p36/abs3/satz1: Geltung der Berufspflichten und des Disziplinarrechts; die Pflichten stehen bei ihren Paragraphen`
* `@nicht-modelliert 10011138/p36b/abs3/satz1: Geltung der Berufspflichten und des Disziplinarrechts wie bei § 36 Abs 3`
* `@nicht-modelliert 10011138/p35/abs5/satz2: Mitteilung der Bewilligungen an Behörden`
* `@nicht-modelliert 10011138/p36/abs3/satz2: Unterrichtung der Herkunftsbehörde bei Verstößen`
* `@nicht-modelliert 10011138/p36a/abs2/satz2: Bindung an Kammerbeschlüsse`
* `@nicht-modelliert 10011138/p36b/abs1/satz2: Rückwirkung der Verordnung`
* `@nicht-modelliert 10011138/p31/abs4/satz3: Anmerkung im RIS, Abs 5 aufgehoben`
* `@nicht-modelliert 10011138/p36b/abs3/satz3: Anmerkung im RIS, Abs 4 aufgehoben`
* `@nicht-modelliert 10011138/p36b/abs3/satz2: Unterrichtung der Herkunftsbehörde bei Verstößen`
-/

-- Modultabelle: §§ 31, 34 bis 36b ÄrzteG (Sonderfach, Professoren, Studienzwecke, Auslandsärzte, Krise) | `aerzteg_facharzt_grenze_sonderfach`, `aerzteg_allgemeinmedizin_alle_gebiete`, `aerzteg_professor_fiktion_nach_drei_monaten`, `aerzteg_studienbewilligung_fuenf_jahre_pause`

namespace AustrianLawLean.AerzteG.Sonderberechtigungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Umfang der Berechtigung (§ 31) -/

/-- Ab diesem Tag gilt § 31 Abs 1 bis 3 in der gelesenen Fassung (§ 254c Abs 1). -/
def fassung31 : Datum := ⟨2026, 6, 1⟩

/-- Die Berufsberechtigung. -/
inductive Berechtigung where
  /-- Ärztin oder Arzt für Allgemeinmedizin, approbiert (§ 31 Abs 1 Z 1). -/
  | allgemeinmedizin
  /-- Fachärztin für Allgemeinmedizin und Familienmedizin (§ 31 Abs 1 Z 2). -/
  | facharztAllgemeinFamilien
  /-- Fachärztin für ein anderes Sonderfach (§ 31 Abs 2). -/
  | facharztAnderes
  /-- Partieller Berufszugang (§ 31 Abs 4). -/
  | partiell
  deriving DecidableEq, Repr

/-- Warum eine Tätigkeit außerhalb des Sonderfachs erfolgt (§ 31 Abs 3 Z 1 bis 6). -/
inductive Ausnahme where
  /-- Z 1: als Arbeitsmediziner nach dem ASchG. -/
  | arbeitsmedizin
  /-- Z 2: fächerübergreifend in organisierten Notarztdiensten unter den Voraussetzungen des § 40. -/
  | notarztdienst (voraussetzungen40 : Bool)
  /-- Z 3: sofortige notfallmedizinische Versorgung; `fachgruppe` sagt, ob das Sonderfach chirurgisch, internistisch,
      Anästhesie und Intensivmedizin, Orthopädie und Traumatologie oder Unfallchirurgie ist. -/
  | akutversorgung (fachgruppe organisationsvorschrift notaerztlicheQualifikation : Bool)
  /-- Z 4: Facharzt in Ausbildung in einem Additivfach an einer für ein anderes Sonderfach anerkannten Stätte. -/
  | additivfach (andereStaetteAuchFuerAdditivfachAnerkannt : Bool)
  /-- Z 5: epidemiologische Situation mit befristeter Verordnung des Ministers. -/
  | epidemie (verordnungGilt : Bool)
  /-- Z 6: Durchführung von Impfungen. -/
  | impfung
  deriving DecidableEq, Repr

/-- @key 10011138/p31/abs3/satz2, 10011138/p31/abs3/z1-6
    § 31 Abs 3: Greift eine Ausnahme von der Beschränkung auf das Sonderfach? -/
def ausnahmeGreift : Ausnahme → Bool
  | .arbeitsmedizin => true
  | .notarztdienst v => v
  | .akutversorgung g o n => g && o && n
  | .additivfach a => a
  | .epidemie v => v
  | .impfung => true

/-- @key 10011138/p31/abs1/satz1, 10011138/p31/abs1/z1-2, 10011138/p31/abs1/s1, 10011138/p31/abs2, 10011138/p31/abs3/satz1
    § 31 Abs 1 bis 3: Darf die Ärztin die Tätigkeit ausüben, gleich ob freiberuflich oder angestellt? `imGebiet` sagt,
    ob die Tätigkeit im eigenen Gebiet liegt (für Allgemeinmedizin ist das jedes medizinische Fachgebiet, VwGH). Für
    andere Fachärztinnen außerhalb des Sonderfachs nur bei einer Ausnahme oder der Ersten Hilfe bei drohender
    Lebensgefahr (§ 48). Vor dem 1. Juni 2026 offen. Für den partiellen Berufszugang siehe `partiellDarf`. -/
def taetigkeitErlaubt (heute : Datum) (b : Berechtigung) (imGebiet : Bool) (ausnahme : Option Ausnahme)
    (drohendeLebensgefahr : Bool) : Wertung :=
  if Datum.lt heute fassung31 then .offen
  else match b with
    | .allgemeinmedizin | .facharztAllgemeinFamilien => .ja
    | .facharztAnderes =>
      Wertung.ofBool (imGebiet || drohendeLebensgefahr || (ausnahme.map ausnahmeGreift).getD false)
    | .partiell => .offen

/-- @key 10011138/p31/abs4/satz1, 10011138/p31/abs4/satz2
    § 31 Abs 4: Beim partiellen Berufszugang nur Tätigkeiten, die in der Ausbildung im Herkunftsstaat erworben wurden
    und zu denen dort berechtigt ist; Erste Hilfe bei drohender Lebensgefahr bleibt. -/
def partiellDarf (imHerkunftsstaatErworben imHerkunftsstaatBerechtigt drohendeLebensgefahr : Bool) : Bool :=
  (imHerkunftsstaatErworben && imHerkunftsstaatBerechtigt) || drohendeLebensgefahr

/-! ## Berufene Professorinnen und Professoren (§ 34) -/

/-- Die Lage des Berufenen. -/
inductive ProfessorStand where
  /-- Die Kammer hat entschieden; ihre Entscheidung gilt. -/
  | entschieden
  /-- Noch keine Entscheidung: selbständig nur in den Einrichtungen der Universität. -/
  | nurUniversitaet
  /-- Drei Monate ohne Bescheid: Der von der Universität festgehaltene Umfang gilt als erteilt. -/
  | fiktivErteilt
  /-- Offen (etwa Fristende auf einem freien Tag oder Stichtag vor der Eintragung). -/
  | offen
  deriving DecidableEq, Repr

/-- @key 10011138/p34/t1/satz3, 10011138/p34/t1/satz4, 10011138/p34/t1/satz6
    § 34: Entscheidet die Ärztekammer nicht innerhalb von drei Monaten ab Eintragung mit Bescheid, gilt der von der
    Universität festgehaltene Umfang als erteilt; bis dahin selbständig nur an der Universität. -/
def professorStand (eintragung heute : Datum) (bescheid : Option Datum) : ProfessorStand :=
  if Datum.lt heute eintragung then .offen
  else
    let imZeitraum (d : Datum) := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate eintragung 3) d
    match bescheid with
    | some b => if Datum.le b heute && imZeitraum b == .ja then .entschieden else
      match imZeitraum heute with
      | .ja => .nurUniversitaet
      | .nein => if Datum.le b heute && imZeitraum b == .offen then .offen else .fiktivErteilt
      | .offen => .offen
    | none => match imZeitraum heute with
      | .ja => .nurUniversitaet
      | .nein => .fiktivErteilt
      | .offen => .offen

/-! ## Tätigkeit zu Studienzwecken (§ 35) -/

/-- @key 10011138/p35/abs1, 10011138/p35/abs4/satz1, 10011138/p35/abs4/satz2
    § 35 Abs 1 und 4: Wer nicht nach § 4 berechtigt ist, darf nur unselbständig und zu Studienzwecken tätig werden;
    gleichgestellte Absolventen ausländischer Studien weisen die Berechtigung im Erwerbsstaat nach. -/
def studienzweckTaetigkeitZulaessig (unselbstaendig zuStudienzwecken bewilligt ausland4Abs4
    berechtigtImErwerbsstaat : Bool) : Bool :=
  unselbstaendig && zuStudienzwecken && bewilligt && (!ausland4Abs4 || berechtigtImErwerbsstaat)

/-- Wer bewilligt (§ 35 Abs 2). -/
inductive Einsatzort where
  /-- Z 1: Universitätsklinik oder Organisationseinheit einer Medizinischen Universität. -/
  | universitaet
  /-- Z 2: andere Krankenanstalt oder wissenschaftliche Anstalt, die Ausbildungsstätte ist. -/
  | ausbildungsstaette
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer die Bewilligung erteilt. -/
inductive Bewilliger where
  /-- Leiter der Organisationseinheit. -/
  | leiter
  /-- Österreichische Ärztekammer. -/
  | aerztekammer
  /-- Keine Bewilligung möglich. -/
  | niemand
  deriving DecidableEq, Repr

/-- @key 10011138/p35/abs2/satz1, 10011138/p35/abs2/z1-2
    § 35 Abs 2: An der Universität bewilligt der Leiter, an anderen Ausbildungsstätten die Ärztekammer; sonst gibt es
    keine Bewilligung. Jeweils bis zu einem Jahr. -/
def bewilliger : Einsatzort → Bewilliger
  | .universitaet => .leiter
  | .ausbildungsstaette => .aerztekammer
  | .andere => .niemand

/-- @key 10011138/p35/abs3/satz1
    § 35 Abs 3: Eine Verlängerung um höchstens ein Jahr oder bis zum Abschluss einer wissenschaftlichen Arbeit ist in
    jeder Lesart zulässig, wenn die gesamte Tätigkeit drei Jahre nicht übersteigt, und unzulässig, wenn schon die
    Verlängerungen zusammen mehr als drei Jahre sind; dazwischen offen. `monateNeu` ist die Dauer dieser
    Verlängerung, `verlaengertBisher` die Monate früherer Verlängerungen, `urspruenglich` die der Bewilligung. -/
def verlaengerungZulaessig (urspruenglich verlaengertBisher monateNeu : Nat) (bisAbschlussArbeit : Bool) : Wertung :=
  if 12 < monateNeu && !bisAbschlussArbeit then .nein
  else if urspruenglich + verlaengertBisher + monateNeu ≤ 36 then .ja
  else if 36 < verlaengertBisher + monateNeu then .nein
  else .offen

/-- @key 10011138/p35/abs3/satz2
    § 35 Abs 3: Eine neue Bewilligung kann frühestens nach Ablauf von fünf Jahren seit dem letzten Tag der früheren erteilt
    werden, also ab dem Tag danach. Gemessen wird der Tag der Erteilung, nicht der des Antrags. -/
def neueBewilligungMoeglich (ablaufFrueher erteilung : Datum) : Bool :=
  Datum.lt (Datum.plusJahre ablaufFrueher 5) erteilung

/-- @key 10011138/p35/abs6
    § 35 Abs 6: Außerhalb der Einrichtung oder über die zugewiesenen Obliegenheiten hinaus ist nichts erlaubt; innerhalb
    davon entscheidet diese Bestimmung nicht (offen). -/
def ausserhalbDerEinrichtungErlaubt (inEinrichtung imRahmenDerObliegenheiten : Bool) : Wertung :=
  if inEinrichtung && imRahmenDerObliegenheiten then .offen else .nein

/-- @key 10011138/p35/abs8
    § 35 Abs 8: Zeiten zu Studienzwecken werden nicht auf die Ausbildung angerechnet; für andere Zeiten sagt die
    Bestimmung nichts. -/
def studienzeitAnrechenbar (zuStudienzwecken : Bool) : Wertung :=
  if zuStudienzwecken then .nein else .offen

/-! ## Ärztinnen mit Sitz im Ausland (§§ 36 bis 36b) -/

/-- Der Anlass eines Auslandsarztes nach § 36 Abs 1. -/
inductive Anlass where
  /-- Z 1: Konsilium oder zugehörige Behandlung einzelner Fälle, mit einem berechtigten Inlandsarzt. -/
  | konsilium (mitInlandsarzt : Bool)
  /-- Z 2: zwischenstaatliche Übereinkommen. -/
  | uebereinkommen
  /-- Z 3: vorübergehend zur Fortbildung in Österreich oder für Lehre und Forschung. -/
  | fortbildungLehreForschung
  /-- Z 4: grenzüberschreitende Einsätze von Notarzt-, Not- und Bereitschaftsdiensten. -/
  | notarzteinsatz
  /-- Sonst. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 36 Abs 1. -/
inductive Auslandsarzt where
  /-- § 36 Abs 1 erlaubt die Tätigkeit; § 37 ist nicht anzuwenden. -/
  | nach36Erlaubt
  /-- Diese Ausnahme hilft nicht; in Betracht kommen § 36a, § 36b, § 37 oder die Eintragung nach § 4. -/
  | dieseAusnahmeHilftNicht
  deriving DecidableEq, Repr

/-- @key 10011138/p36/abs1/satz1, 10011138/p36/abs1/z1-4, 10011138/p36/abs1/s1
    § 36 Abs 1: Ein Arzt mit Sitz im Ausland darf trotz fehlender Erfordernisse des § 4 nur aus diesen Anlässen tätig
    werden. -/
def auslandsarzt36 (sitzImAusland : Bool) : Anlass → Auslandsarzt
  | .konsilium m => if sitzImAusland && m then .nach36Erlaubt else .dieseAusnahmeHilftNicht
  | .uebereinkommen | .fortbildungLehreForschung | .notarzteinsatz =>
    if sitzImAusland then .nach36Erlaubt else .dieseAusnahmeHilftNicht
  | .sonstiger => .dieseAusnahmeHilftNicht

/-- @key 10011138/p36/abs2, 10011138/p36b/abs2
    § 36 Abs 2 und § 36b Abs 2: Die Tätigkeit ist der Ärztekammer zu melden; bei § 36b vor der Aufnahme. -/
def auslandsMeldungOrdnungsgemaess (gemeldet : Bool) (krise36b vorAufnahme : Bool) : Bool :=
  gemeldet && (!krise36b || vorAufnahme)

/-- @key 10011138/p36a/abs1/satz1
    § 36a Abs 1: Ärzte mit Sitz, Dienstort oder Hauptwohnsitz im Ausland dürfen, sofern nicht § 37 gilt, in
    österreichischen Krankenanstalten in einer grenzüberschreitenden dislozierten Führung von Abteilungen tätig
    werden. Nachgesehen werden nur § 4 Abs 2 Z 5 und die besonderen Erfordernisse; `uebrigeErfordernisse`: die allgemeinen
    des § 4 Abs 2 Z 1 bis 4 sind erfüllt. Fehlt etwas, hilft diese Ausnahme nicht (offen: §§ 36, 36b, 37 oder § 4). -/
def dislozierteFuehrungErlaubt (sitzImAusland paragraph37Anwendbar inKrankenanstalt dislozierteAbteilung
    uebrigeErfordernisse : Bool) : Wertung :=
  if sitzImAusland && !paragraph37Anwendbar && inKrankenanstalt && dislozierteAbteilung && uebrigeErfordernisse then .ja
  else .offen

/-- @key 10011138/p36a/abs1/satz2, 10011138/p36a/abs1/satz3
    § 36a Abs 1: Die Anmeldung zur Ärzteliste ist spätestens vier Wochen ab Aufnahme der Tätigkeit zu erstatten. -/
def anmeldung36aRechtzeitig (aufnahme anmeldung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (aufnahme.plusTage 28) anmeldung

/-- @key 10011138/p36a/abs2/satz1
    § 36a Abs 2: Sie sind ab der Aufnahme ordentliche Kammermitglieder. -/
def kammermitgliedschaft36a (aufnahme heute : Datum) : Bool := Datum.le aufnahme heute

/-- @key 10011138/p36b/abs1/satz1
    § 36b Abs 1: In einer epidemiologischen oder sonstigen Krise sind Ausnahmen nur durch befristete Verordnung
    vorgesehen, nicht von den allgemeinen Erfordernissen des § 4 Abs 2 Z 1 bis 3, und nur in Zusammenarbeit mit
    berechtigten Inlandsärzten, soweit und solange erforderlich. Ohne Verordnung hilft die Stelle nicht (offen). -/
def krisenTaetigkeitErlaubt (verordnungGilt zusammenarbeit handlungsfaehig vertrauenswuerdig geeignet
    erforderlich : Bool) : Wertung :=
  if !verordnungGilt then .offen
  else Wertung.ofBool (zusammenarbeit && handlungsfaehig && vertrauenswuerdig && geeignet && erforderlich)

/-! ## Befunde -/

/-- Eine Fachärztin für ein anderes Sonderfach darf außerhalb des Sonderfachs nur mit Ausnahme (etwa Impfen) oder
    bei drohender Lebensgefahr; vor dem 1. Juni 2026 offen. -/
theorem aerzteg_facharzt_grenze_sonderfach :
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .facharztAnderes false none false = .nein ∧
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .facharztAnderes false (some .impfung) false = .ja ∧
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .facharztAnderes false none true = .ja ∧
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .facharztAnderes true none false = .ja ∧
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .facharztAnderes false (some (.epidemie false)) false = .nein ∧
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .partiell true none false = .offen ∧
    taetigkeitErlaubt ⟨2026, 6, 1⟩ .facharztAnderes true none false = .ja ∧
    taetigkeitErlaubt ⟨2026, 5, 31⟩ .facharztAnderes true none false = .offen := by
  decide +kernel

/-- Wer für Allgemeinmedizin berechtigt ist, ist auf kein Fachgebiet beschränkt. -/
theorem aerzteg_allgemeinmedizin_alle_gebiete :
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .allgemeinmedizin false none false = .ja ∧
    taetigkeitErlaubt ⟨2027, 1, 1⟩ .facharztAllgemeinFamilien false none false = .ja := by
  decide +kernel

/-- Eintragung 2. März 2027: bis 2. Juni nur an der Universität, ab 3. Juni ohne Bescheid fiktiv erteilt; ein
    Bescheid bis dahin entscheidet. -/
theorem aerzteg_professor_fiktion_nach_drei_monaten :
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 6, 2⟩ none = .nurUniversitaet ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 6, 3⟩ none = .fiktivErteilt ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ none = .offen ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ none = .nurUniversitaet ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 5, 1⟩) = .entschieden ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 5, 1⟩ (some ⟨2027, 5, 1⟩) = .entschieden ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 1⟩) = .nurUniversitaet ∧
    professorStand ⟨2027, 3, 2⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 6, 20⟩) = .fiktivErteilt ∧
    professorStand ⟨2027, 3, 5⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 6, 7⟩) = .offen := by
  decide +kernel

/-- Neue Studienbewilligung frühestens fünf Jahre nach Ablauf der früheren; Verlängerung nur im Rahmen der drei
    Jahre. -/
theorem aerzteg_studienbewilligung_fuenf_jahre_pause :
    neueBewilligungMoeglich ⟨2027, 3, 2⟩ ⟨2032, 3, 3⟩ = true ∧
    neueBewilligungMoeglich ⟨2027, 3, 2⟩ ⟨2032, 3, 2⟩ = false ∧
    verlaengerungZulaessig 12 0 12 false = .ja ∧ verlaengerungZulaessig 12 12 12 false = .ja ∧
    verlaengerungZulaessig 12 24 12 false = .offen ∧ verlaengerungZulaessig 12 25 12 false = .nein ∧
    verlaengerungZulaessig 12 0 13 false = .nein ∧ verlaengerungZulaessig 12 0 13 true = .ja ∧
    verlaengerungZulaessig 13 12 12 false = .offen := by
  decide +kernel

example :
    ausnahmeGreift .arbeitsmedizin = true ∧ ausnahmeGreift (.notarztdienst false) = false ∧
    ausnahmeGreift (.notarztdienst true) = true ∧ ausnahmeGreift (.akutversorgung true true true) = true ∧
    ausnahmeGreift (.akutversorgung false true true) = false ∧ ausnahmeGreift (.akutversorgung true false true) = false ∧
    ausnahmeGreift (.akutversorgung true true false) = false ∧ ausnahmeGreift (.additivfach true) = true ∧
    ausnahmeGreift (.additivfach false) = false ∧ ausnahmeGreift (.epidemie true) = true ∧
    partiellDarf true true false = true ∧ partiellDarf true false false = false ∧
    partiellDarf false true false = false ∧ partiellDarf false false true = true ∧
    studienzweckTaetigkeitZulaessig true true true false false = true ∧
    studienzweckTaetigkeitZulaessig false true true false false = false ∧
    studienzweckTaetigkeitZulaessig true false true false false = false ∧
    studienzweckTaetigkeitZulaessig true true false false false = false ∧
    studienzweckTaetigkeitZulaessig true true true true false = false ∧
    studienzweckTaetigkeitZulaessig true true true true true = true ∧
    bewilliger .universitaet = .leiter ∧ bewilliger .ausbildungsstaette = .aerztekammer ∧
    bewilliger .andere = .niemand ∧
    ausserhalbDerEinrichtungErlaubt true true = .offen ∧ ausserhalbDerEinrichtungErlaubt false true = .nein ∧
    ausserhalbDerEinrichtungErlaubt true false = .nein ∧
    studienzeitAnrechenbar true = .nein ∧ studienzeitAnrechenbar false = .offen := by
  decide

example :
    auslandsarzt36 true (.konsilium true) = .nach36Erlaubt ∧
    auslandsarzt36 true (.konsilium false) = .dieseAusnahmeHilftNicht ∧
    auslandsarzt36 false (.konsilium true) = .dieseAusnahmeHilftNicht ∧
    auslandsarzt36 true .uebereinkommen = .nach36Erlaubt ∧
    auslandsarzt36 true .fortbildungLehreForschung = .nach36Erlaubt ∧
    auslandsarzt36 true .notarzteinsatz = .nach36Erlaubt ∧
    auslandsarzt36 false .notarzteinsatz = .dieseAusnahmeHilftNicht ∧
    auslandsarzt36 true .sonstiger = .dieseAusnahmeHilftNicht ∧
    auslandsMeldungOrdnungsgemaess true false false = true ∧ auslandsMeldungOrdnungsgemaess true true false = false ∧
    auslandsMeldungOrdnungsgemaess true true true = true ∧ auslandsMeldungOrdnungsgemaess false false true = false ∧
    dislozierteFuehrungErlaubt true false true true true = .ja ∧
    dislozierteFuehrungErlaubt false false true true true = .offen ∧
    dislozierteFuehrungErlaubt true true true true true = .offen ∧
    dislozierteFuehrungErlaubt true false false true true = .offen ∧
    dislozierteFuehrungErlaubt true false true false true = .offen ∧
    dislozierteFuehrungErlaubt true false true true false = .offen ∧
    krisenTaetigkeitErlaubt false true true true true true = .offen ∧
    krisenTaetigkeitErlaubt true true true true true true = .ja ∧
    krisenTaetigkeitErlaubt true false true true true true = .nein ∧
    krisenTaetigkeitErlaubt true true false true true true = .nein ∧
    krisenTaetigkeitErlaubt true true true false true true = .nein ∧
    krisenTaetigkeitErlaubt true true true true false true = .nein ∧
    krisenTaetigkeitErlaubt true true true true true false = .nein := by
  decide

/-- Beispiele (§ 36a): Aufnahme am 2. März 2027, Anmeldung bis 30. März. -/
example :
    anmeldung36aRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧ anmeldung36aRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein ∧
    anmeldung36aRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧
    kammermitgliedschaft36a ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = true ∧ kammermitgliedschaft36a ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false := by
  decide +kernel

end AustrianLawLean.AerzteG.Sonderberechtigungen
