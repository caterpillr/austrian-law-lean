import AustrianLawLean.IFG.Pflicht

/-!
# Recht auf Zugang zu Informationen auf Antrag (Art 22a Abs 2 und 3 B-VG; §§ 7, 9, 10, 13 Abs 4, 16 IFG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. B-VG Art 22a (`NOR40260260`), IFG § 7
(`NOR40260541`), § 9 (`NOR40260543`), § 10 (`NOR40260544`), § 13 (`NOR40260547`), § 16
(`NOR40260550`).

Zitate:
* **Art 22a Abs 2 B-VG** (Auszug): „Jedermann hat gegenüber den mit der Besorgung von Geschäften der
  Bundesverwaltung oder der Landesverwaltung betrauten Organen das Recht auf Zugang zu Informationen.
  Dies gilt nicht, soweit deren Geheimhaltung […] erforderlich und gesetzlich nicht anderes bestimmt
  ist. Die sonstigen Selbstverwaltungskörper (Art. 120a) sind in Bezug auf Angelegenheiten des eigenen
  Wirkungsbereiches nur gegenüber ihren Mitgliedern informationspflichtig.“
* **§ 7 Abs 1 IFG:** „Der Zugang zu Informationen kann schriftlich, mündlich oder telefonisch, in
  jeder technisch möglichen und vorgesehenen Form, beantragt werden.“
* **§ 7 Abs 2 IFG:** „Die Information ist möglichst präzise zu bezeichnen. Dem Antragsteller kann die
  schriftliche Ausführung eines mündlich oder telefonisch angebrachten Antrages aufgetragen werden, wenn
  aus dem Antrag der Inhalt oder der Umfang der beantragten Information nicht ausreichend klar
  hervorgeht.“
* **§ 7 Abs 3 IFG:** „Langt bei einem Organ ein Antrag ein, zu dessen Behandlung es nicht zuständig
  ist, hat es den Antrag ohne unnötigen Aufschub an die zuständige Stelle weiterzuleiten oder den
  Antragsteller an diese zu weisen.“
* **§ 9 Abs 1 IFG:** „Die Information ist nach Möglichkeit in der begehrten, ansonsten in tunlicher
  Form möglichst direkt zugänglich zu machen; jedenfalls ist eine Information im Gegenstand zu
  erteilen. Die Verweisung auf bereits veröffentlichte oder auf anderem Weg einfacher zugängliche
  Informationen ist zulässig.“
* **§ 9 Abs 2 und 3 IFG:** siehe `Geheimhaltung.lean`.
* **§ 10 Abs 1 IFG:** „Greift die Erteilung der Information in die Rechte eines anderen (§ 6 Abs. 1
  Z 7) ein, hat das zuständige Organ diesen vor der Erteilung der Information nach Möglichkeit zu
  hören. Hat sich die betroffene Person gegen die Erteilung der Information ausgesprochen oder wurde sie
  nicht gehört und wird die Information dennoch erteilt, ist sie davon nach Möglichkeit schriftlich zu
  verständigen.“
* **§ 10 Abs 2 IFG:** „Geht aus dem Antrag (§ 7) hervor, dass er nicht nur die Privatinteressen des
  Antragstellers betrifft, sondern damit ein Recht auf Zugang zu Informationen gemäß Art. 10 der
  Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, oder des Art. 11
  der Charta der Grundrechte der Europäischen Union, ABl. Nr. C 83 vom 30.03.2010 S. 389, geltend
  gemacht wird, hat die Anhörung bzw. die Verständigung der betroffenen Person zu unterbleiben, soweit
  dies auf Grund dieser Bestimmungen geboten ist.“
* **§ 13 Abs 4 IFG:** „Der Antrag auf Information ist schriftlich einzubringen und als Antrag gemäß
  diesem Bundesgesetz zu bezeichnen. Im Antrag ist die begehrte Information zu bezeichnen. Die
  Identität des Antragstellers ist in geeigneter Form glaubhaft zu machen.“
* **§ 16 IFG:** „Soweit in anderen Bundes- oder Landesgesetzen besondere Informationszugangsregelungen
  bestehen oder besondere öffentliche elektronische Register eingerichtet sind, ist dieses Bundesgesetz
  nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"IFG §6"`, `"IFG §11"`, `"IFG §4"` bei VwGH und VfGH, `"B-VG Art22a"` beim VfGH, `"IFG §6"` beim BVwG.
* **VwGH Ro 2026/09/0007** (ECLI:AT:VWGH:2026:RO2026090007.J01), Rechtssatz: „Ein ‚Recht auf
  Akteneinsicht‘ gewähren weder das Informationsfreiheitsgesetz (ungeachtet dessen § 16 IFG) noch das
  NÖ Kinder- und Jugendhilfegesetz. § 7 IFG behandelt den Antrag auf ‚Zugang zu Informationen‘
  (Informationsbegehren); und ist ein solcher ‚Zugang zur Information‘ nach § 8 IFG zu gewähren.“ Das
  Modell kennt kein Recht auf Akteneinsicht: Es modelliert nur das Informationsbegehren.
* **VwGH Ra 2026/09/0019** (ECLI:AT:VWGH:2026:RA2026090019.L06): ohne § 6-Tatbestand keine
  Informationsverweigerung (siehe `Geheimhaltung.lean`; hier `ohne_tatbestand_voller_zugang`).
* **VfGH G136/2025** (ECLI:AT:VFGH:2026:G136.2025), Rechtssatz: „Ein Recht auf Zugang zu Informationen
  besteht nach dieser grundsätzlichen Entscheidung des Verfassungsgesetzgebers sohin nur gegenüber diesen
  mit der Besorgung von Geschäften der Bundesverwaltung oder der Landesverwaltung betrauten Organen bzw
  gegenüber bestimmten Stiftungen, Fonds, Anstalten und Unternehmungen, nicht aber gegenüber Organen der
  Gerichtsbarkeit.“ Das Modell setzt das als `keinRechtGerichtsbarkeit` um. Die Entscheidung betraf die Akteneinsicht eines
  Journalisten in ein VfGH-Verfahren (Rechtsprechung); die Justizverwaltung behandelt sie nicht (siehe
  Materialien unten). Ihr Satz ist allgemein gefasst („nicht aber gegenüber Organen der Gerichtsbarkeit“);
  die Materialien zählen die monokratische Justizverwaltung dagegen zur „Bundesverwaltung“. Das ist eine
  Spannung im Wortlaut, keine Entscheidung gegen die Materialien.
* **Materialien zu Art 22a Abs 1 und 2 B-VG** (ErläutRV 2238 BlgNR XXVII. GP, zu Art 1 Z 2; Ausschussbericht
  2420 BlgNR XXVII. GP, https://www.parlament.gv.at/dokument/XXVII/I/2238/fname_1587266.pdf): „Die Begriffe
  „Bundesverwaltung“ und „Landesverwaltung“ sind in einem funktionellen Sinn zu verstehen; so sind etwa
  auch die Angelegenheiten der Justizverwaltung, die nicht nach Vorschrift des Gesetzes durch Senate oder
  Kommissionen zu erledigen sind (monokratische Justizverwaltung), und die der Parlamentsverwaltung (vgl.
  dazu VfSlg. 20.446/2021) davon umfasst.“ (Der Ausschussbericht sagt ähnlich: „[…] so sind etwa auch
  Selbstverwaltungskörper sowie die Justizverwaltungssachen, die nicht nach Vorschrift des Gesetzes durch
  Senat oder Kommissionen zu erledigen sind (monokratische Justizverwaltung), davon umfasst.“) Daraus folgt
  im Modell: Ein Gericht, das Geschäfte der monokratischen Justizverwaltung besorgt (Gebäude, Personal,
  Vergaben durch den Behördenleiter), ist eine `Stelle.verwaltung none` (`justizverwaltung_wie_verwaltung`);
  `Stelle.gericht` steht für die Rechtsprechung und, nach dem Umkehrschluss der Materialien, für Geschäfte,
  die Senate oder Kommissionen erledigen. Materialien binden kein Gericht; eine Entscheidung zur
  Justizverwaltung gibt es im RIS nicht.
* **VwGH Ra 2026/09/0032** (ECLI:AT:VWGH:2026:RA2026090032.L01), Rechtssatz: „Ein öffentliches Interesse
  an der abgefragten Information ist nach dem gemäß Art. 22a Abs. 2 B-VG jedermann eingeräumten Recht
  auf Zugang zu Informationen (Informationsbegehren nach §§ 7 ff IFG) grundsätzlich nicht
  vorausgesetzt.“ Das Modell verlangt für den Antrag kein allgemeines Interesse (anders als für die
  proaktive Veröffentlichung in `Pflicht.lean`).
* **VfGH E305/2026** (ECLI:AT:VFGH:2026:E305.2026): Die Abwägung nach § 6 Abs 1 und § 13 Abs 2 IFG ist
  Sache des Verwaltungsgerichts, der VfGH prüft sie nur am Maßstab der Verfassung (Anwendung: die Abwägung
  bleibt im Modell Parameter).

## Befunde

* **Ohne Tatbestand voller Zugang (`ohne_tatbestand_voller_zugang`):** Hat das zuständige Organ nur
  den Zugang zu prüfen und liegt weder ein § 6-Tatbestand noch Missbrauch oder wesentliche
  Beeinträchtigung vor, gibt es vollen Zugang.
* **Behörden sind formfrei, Private nicht (`behoerde_formfrei`, `privat_formmangel`):** Gegenüber
  Verwaltungsorganen gilt § 7 Abs 1 (jede Form); für Stiftungen, Fonds, Anstalten und Unternehmungen
  muss der Antrag schriftlich sein, als Antrag nach dem IFG bezeichnet und die Identität
  glaubhaft gemacht werden (§ 13 Abs 4).
* **Börsennotierte und Gerichte (`boersennotierte_kein_zugang`, `gericht_kein_zugang`):** Gegen
  börsennotierte Unternehmungen gibt es keinen Anspruch; gegen Organe der Gerichtsbarkeit auch nicht
  (VfGH G136/2025, entschieden für ein Verfahren vor dem VfGH), sie sind nur zur proaktiven Veröffentlichung verpflichtet.
* **Selbstverwaltungskörper (`selbstverwaltung_nur_mitglieder`):** In ihrem eigenen Wirkungsbereich
  nur gegenüber Mitgliedern.
* **Anhörung (`anhoerung_unterbleibt_nur_bei_grundrecht`):** Eine betroffene Person ist zu hören, wenn
  in ihre Rechte eingegriffen wird, außer der Antrag macht ein Grundrecht auf Zugang geltend und das
  gebietet das Unterbleiben (§ 10 Abs 2).
* **Weiterleiten statt entscheiden (`unzustaendig_wird_weitergeleitet`):** Ein unzuständiges Organ
  entscheidet nie in der Sache, sofern ein Recht besteht (§ 7 Abs 3).
* **Offene Datenschutz-Wertung (`entscheide_monoton`, `entscheide_bestimmt_bleibt`, `entscheide_exakt`):**
  Bleibt die Geheimhaltungsprüfung nach § 6 Abs 1 Z 7 lit a IFG iVm § 1 Abs 1 DSG offen
  (`Geheimhaltung.Ergebnis.offen`), gibt `entscheide` den eigenen Offen-Ausgang `Ausgang.offenGeheimhaltung`
  zurück, nie `Ausgang.voll`.
* **Offene Abwägung und offener Wettbewerbsschutz (AP 208, Issue #750):** Die Abwägung (`Z7.ueberwiegt`), die
  Erforderlichkeit (`Lage.erforderlichUndVerhaeltnismaessig`) und für Private der Wettbewerbsschutz
  (`Begehren.wettbewerb`, § 13 Abs 2) sind dreiwertige Wertungen mit der Voreinstellung `Wertung.offen`. Ist eine davon offen und
  nichts anderes entschieden, liefert `entscheide` `Ausgang.offenGeheimhaltung`, nie `Ausgang.voll`; bei `ja` und `nein`
  rechnet das Modell wie mit dem früheren `true` und `false`. Beispiele: `beispiele_entscheide`, `beispiele_privat`.

**Annahmen:** § 9 Abs 3 (Missbrauch, wesentliche Beeinträchtigung) wird als ganze Verweigerung
modelliert. Ob eine Teilauskunft möglich ist und einen unverhältnismäßig hohen Aufwand verursacht, ist ein
Parameter. Die Reihenfolge der Prüfung ist keine gesetzliche Vorgabe. Die Geheimhaltungsprüfung übernimmt
die dreiwertige Datenschutz-Wertung aus `IFG.Geheimhaltung`.

## Nicht modelliert

* Die Form der Information (§ 9 Abs 1), die Verweisung auf bereits Veröffentlichtes, die Abgrenzung
  Gemeinden und sonstige Selbstverwaltung bei § 3 Abs 3, die Zuständigkeit im Einzelfall (§ 3 Abs 2).
* Die Verbesserung eines unklaren Antrags über die Auftragsmöglichkeit hinaus (nur der Tatbestand
  `schriftlicheAusfuehrungAuftragbar`).
* Was „besondere Informationszugangsregelungen“ nach § 16 sind (Parameter `sonderregelung`); die VwGH-
  Rechtsprechung zum Verhältnis zu Auskunftspflichtgesetzen und zur Akteneinsicht (etwa nach AVG § 17).
* Die Justizverwaltung (Geschäfte der Bundesverwaltung bei Gerichten, etwa Gebäude, Personal, Vergaben): Nach
  den Materialien ist die monokratische Justizverwaltung „Bundesverwaltung“ (siehe Rechtsprechung und
  Materialien oben); das Modell bildet sie als `Stelle.verwaltung none` ab, eine eigene `Stelle` gibt es
  nicht. Nicht entschieden ist die Abgrenzung zwischen monokratischer und kollegialer Justizverwaltung im
  Einzelfall (Senate, Kommissionen) und die Frage, ob die Spannung zum weit gefassten Satz des VfGH
  (G136/2025) zu Gunsten der Materialien aufgelöst wird.
* Organe der Gesetzgebung: Art 22a Abs 2 B-VG nennt nur Organe der Bundes- und Landesverwaltung. Das BVwG hat
  eine Säumnisbeschwerde gegen den Rechnungshof, soweit er Aufgaben nach § 3a Unv-Transparenz-G als Organ der
  Gesetzgebung wahrnimmt, zurückgewiesen (BVwG W227 2342039-1/3E vom 30. 9. 2026, Revision zulässig; nur den
  Spruch und die Normenliste im RIS gelesen, nicht die Begründung ausgewertet). Im Modell gibt es dafür keine
  `Stelle`; jede Stelle ist Verwaltung, Gericht oder Selbstverwaltung.
* Die Frist (siehe `Verfahren.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IFG.Zugang

open Pflicht Geheimhaltung
open AustrianLawLean.DSG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Informationsbegehren und seine Umstände. -/
structure Begehren where
  /-- § 16: Es besteht eine besondere Informationszugangsregelung in einem anderen Gesetz oder ein
      besonderes öffentliches elektronisches Register; das IFG ist nicht anzuwenden. -/
  sonderregelung : Bool := false
  /-- Art 22a Abs 2 Satz 3 B-VG: Es geht um den eigenen Wirkungsbereich eines sonstigen
      Selbstverwaltungskörpers. -/
  eigenerWirkungsbereich : Bool := false
  /-- Der Antragsteller ist Mitglied des Selbstverwaltungskörpers. -/
  antragstellerMitglied : Bool := false
  /-- § 7 Abs 3: Das angerufene Organ ist zuständig. -/
  zustaendig : Bool := true
  /-- § 13 Abs 4: Antrag schriftlich eingebracht. -/
  schriftlich : Bool := true
  /-- § 13 Abs 4: Als Antrag gemäß dem IFG bezeichnet. -/
  alsIfgAntragBezeichnet : Bool := true
  /-- § 13 Abs 4: Identität in geeigneter Form glaubhaft gemacht. -/
  identitaetGlaubhaft : Bool := true
  /-- § 9 Abs 3: Der Antrag erfolgt offenbar missbräuchlich. -/
  missbraeuchlich : Bool := false
  /-- § 9 Abs 3: Die Erteilung würde die sonstige Tätigkeit des Organs wesentlich und unverhältnismäßig
      beeinträchtigen. -/
  beeintraechtigt : Bool := false
  /-- § 9 Abs 2: Eine Teilauskunft ist möglich und ohne unverhältnismäßigen Aufwand. -/
  teilauskunftMoeglich : Bool := true
  /-- § 13 Abs 2: Geheimhaltung zur Abwehr einer Beeinträchtigung der Wettbewerbsfähigkeit (nur für
      Private). Wertung (unbestimmter Rechtsbegriff), Voreinstellung `Wertung.offen` (AP 208, Issue #750; vorher `Bool := false`). -/
  wettbewerb : Wertung := .offen
  /-- Lage nach § 6 IFG. -/
  geheim : Lage := {}
  deriving DecidableEq, Repr

/-- Besteht ein Recht auf Zugang? -/
inductive Recht where
  /-- Das Recht besteht (vorbehaltlich der Geheimhaltung). -/
  | besteht
  /-- Selbstverwaltungskörper im eigenen Wirkungsbereich gegenüber Nichtmitgliedern: kein Recht
      (Art 22a Abs 2 Satz 3 B-VG). -/
  | keinRechtNurMitglieder
  /-- Der private Rechtsträger ist nicht informationspflichtig (nicht unter Rechnungshofkontrolle,
      keine Beteiligung ab 50 vH, börsennotiert usw., § 1 Z 4 und 5, § 13 Abs 3). -/
  | keinRechtNichtInformationspflichtig
  /-- Besondere Zugangsregelung in anderem Gesetz: das IFG ist nicht anzuwenden (§ 16). -/
  | andereRegelung
  /-- Gegenüber Organen der Gerichtsbarkeit besteht kein Recht auf Zugang nach Art 22a B-VG
      (VfGH G136/2025, zur Rechtsprechung; die Justizverwaltung ist damit nicht entschieden). -/
  | keinRechtGerichtsbarkeit
  deriving DecidableEq, Repr

/-- Art 22a Abs 2 und 3 B-VG; §§ 1, 13 Abs 3, 16 IFG: Besteht ein Recht auf Zugang gegenüber der
    Stelle? § 16 geht vor. -/
def recht (s : Stelle) (b : Begehren) : Recht :=
  if b.sonderregelung then .andereRegelung
  else match s with
    | .verwaltung _ => .besteht
    | .gericht => .keinRechtGerichtsbarkeit
    | .selbstverwaltung =>
        if b.eigenerWirkungsbereich && !b.antragstellerMitglied then .keinRechtNurMitglieder
        else .besteht
    | .privat p => if p.informationspflichtig then .besteht else .keinRechtNichtInformationspflichtig

/-- Der Ausgang eines Informationsbegehrens, soweit das Gesetz ihn bindet. -/
inductive Ausgang where
  /-- Kein Anspruch (siehe `Recht`). -/
  | keinRecht (r : Recht)
  /-- Das Organ ist unzuständig und hat den Antrag weiterzuleiten oder den Antragsteller an die
      zuständige Stelle zu weisen (§ 7 Abs 3). -/
  | weiterleiten
  /-- Private: der Antrag erfüllt die Form des § 13 Abs 4 nicht. -/
  | formmangelPrivat
  /-- Zugang ist zu gewähren, voll (§ 8 Abs 1 Satz 1; Art 22a Abs 2 B-VG). -/
  | voll
  /-- Zugang nur zum nicht geheimen Teil (§ 6 Abs 2, § 9 Abs 2). -/
  | teilweise
  /-- Nur ein Teil ist geheim, aber die Teilauskunft ist nicht möglich oder nur mit unverhältnismäßigem
      Aufwand (§ 9 Abs 2): das Gesetz schreibt dann keine Teilauskunft vor; ob ganz verweigert wird,
      sagt § 9 Abs 2 nicht ausdrücklich. -/
  | teilauskunftNichtGeschuldet
  /-- Der Zugang ist nicht zu gewähren: Geheimhaltung (§ 6; Mitteilung nach § 8 Abs 1 Satz 2). -/
  | verweigertGeheimhaltung
  /-- Die Geheimhaltungsprüfung nach § 6 Abs 1 Z 7 lit a IFG iVm § 1 Abs 1 DSG ist offen; weder voller
      Zugang noch Verweigerung steht fest. -/
  | offenGeheimhaltung
  /-- Der Zugang ist nicht zu gewähren: offenbarer Missbrauch oder wesentliche und unverhältnismäßige
      Beeinträchtigung (§ 9 Abs 3). -/
  | verweigertAbs3
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ausgang`: `offenGeheimhaltung` wird durch jeden bestimmten Ausgang verfeinert. -/
def Ausgang.Verfeinert (a b : Ausgang) : Prop :=
  a = .offenGeheimhaltung ∨ a = b

/-- Informationsordnung auf `Begehren`: verfeinert `geheim` über `Geheimhaltung.Lage.Verfeinert` und
    lässt die übrigen Felder gleich. -/
def Begehren.Verfeinert (b b' : Begehren) : Prop :=
  b.sonderregelung = b'.sonderregelung ∧
  b.eigenerWirkungsbereich = b'.eigenerWirkungsbereich ∧
  b.antragstellerMitglied = b'.antragstellerMitglied ∧
  b.zustaendig = b'.zustaendig ∧
  b.schriftlich = b'.schriftlich ∧
  b.alsIfgAntragBezeichnet = b'.alsIfgAntragBezeichnet ∧
  b.identitaetGlaubhaft = b'.identitaetGlaubhaft ∧
  b.missbraeuchlich = b'.missbraeuchlich ∧
  b.beeintraechtigt = b'.beeintraechtigt ∧
  b.teilauskunftMoeglich = b'.teilauskunftMoeglich ∧
  Wertung.Verfeinert b.wettbewerb b'.wettbewerb ∧
  b.geheim.Verfeinert b'.geheim

/-- Alle Wertungsfelder eines `Begehren` (im Feld `geheim` und `wettbewerb`) sind entschieden. -/
def Begehren.entschieden (b : Begehren) : Prop := b.geheim.entschieden ∧ b.wettbewerb ≠ .offen

/-- § 13 Abs 4 IFG: Die Form des Antrags an einen privaten Informationspflichtigen. -/
def privatFormErfuellt (b : Begehren) : Bool :=
  b.schriftlich && b.alsIfgAntragBezeichnet && b.identitaetGlaubhaft

/-- Ausgang des Begehrens: Recht (Art 22a, § 16), Zuständigkeit (§ 7 Abs 3), Form bei Privaten (§ 13
    Abs 4), Missbrauch und Beeinträchtigung (§ 9 Abs 3), Geheimhaltung (§ 6, bei Privaten § 13 Abs 2),
    Teilauskunft (§ 9 Abs 2). -/
def entscheide (s : Stelle) (b : Begehren) : Ausgang :=
  match recht s b with
  | .besteht =>
    if !b.zustaendig then .weiterleiten
    else if (match s with | .privat _ => !privatFormErfuellt b | _ => false) then .formmangelPrivat
    else if b.missbraeuchlich || b.beeintraechtigt then .verweigertAbs3
    else
      let g := match s with
        | .privat _ => geheimPrivat b.geheim b.wettbewerb
        | _ => geheim b.geheim
      match g with
      | .frei => .voll
      | .geheim => .verweigertGeheimhaltung
      | .teilweise => if b.teilauskunftMoeglich then .teilweise else .teilauskunftNichtGeschuldet
      | .offen => .offenGeheimhaltung
  | r => .keinRecht r

/-- Befund (VwGH Ra 2026/09/0019): Ohne § 6-Tatbestand (`grundVorhanden = Wertung.nein`) und ohne § 9 Abs 3
    gibt es vollen Zugang, sofern das Organ zuständig ist und kein Sonderrecht gilt. -/
theorem ohne_tatbestand_voller_zugang (g : Option Nat) (b : Begehren)
    (h1 : b.sonderregelung = false) (h2 : b.zustaendig = true) (h3 : b.missbraeuchlich = false)
    (h4 : b.beeintraechtigt = false) (h5 : b.geheim.grundVorhanden = .nein) :
    entscheide (.verwaltung g) b = .voll := by
  simp [entscheide, recht, h1, h2, h3, h4, ohne_grund_keine_geheimhaltung b.geheim h5]

private theorem entscheide_kern_monoton (z f mb tm : Bool) {g g' : Ergebnis} :
    Ergebnis.Verfeinert g g' →
    Ausgang.Verfeinert
      (if !z then .weiterleiten
       else if f then .formmangelPrivat
       else if mb then .verweigertAbs3
       else match g with
         | .frei => .voll
         | .geheim => .verweigertGeheimhaltung
         | .teilweise => if tm then .teilweise else .teilauskunftNichtGeschuldet
         | .offen => .offenGeheimhaltung)
      (if !z then .weiterleiten
       else if f then .formmangelPrivat
       else if mb then .verweigertAbs3
       else match g' with
         | .frei => .voll
         | .geheim => .verweigertGeheimhaltung
         | .teilweise => if tm then .teilweise else .teilauskunftNichtGeschuldet
         | .offen => .offenGeheimhaltung) := by
  intro hg
  cases z <;> cases f <;> cases mb <;> cases g <;> cases g' <;>
    simp_all [Ausgang.Verfeinert, Ergebnis.Verfeinert]

/-- **Satz (Monotonie, `entscheide`):** Verfeinerung der DSG-Wertung in `b.geheim` verfeinert das Ergebnis
    von `entscheide`. -/
theorem entscheide_monoton (s : Stelle) {b b' : Begehren} (h : b.Verfeinert b') :
    Ausgang.Verfeinert (entscheide s b) (entscheide s b') := by
  obtain ⟨hs, hew, ham, hz, hsch, hbez, hid, hm, hbe, htm, hw, hge⟩ := h
  have hrecht : recht s b' = recht s b := by
    unfold recht
    cases s <;> simp [hs, hew, ham]
  have hpf : privatFormErfuellt b' = privatFormErfuellt b := by
    simp [privatFormErfuellt, hsch, hbez, hid]
  cases s with
  | privat p =>
      unfold entscheide
      rw [hrecht, ← hz, hpf, ← hm, ← hbe, ← htm]
      cases recht (.privat p) b with
      | besteht => dsimp only; exact entscheide_kern_monoton _ _ _ _ (geheimPrivat_monoton hge hw)
      | _ => exact Or.inr rfl
  | verwaltung n =>
      unfold entscheide
      rw [hrecht, ← hz, ← hm, ← hbe, ← htm]
      cases recht (.verwaltung n) b with
      | besteht => dsimp only; exact entscheide_kern_monoton _ _ _ _ (geheim_monoton hge)
      | _ => exact Or.inr rfl
  | gericht =>
      unfold entscheide
      rw [hrecht, ← hz, ← hm, ← hbe, ← htm]
      cases recht .gericht b with
      | besteht => dsimp only; exact entscheide_kern_monoton _ _ _ _ (geheim_monoton hge)
      | _ => exact Or.inr rfl
  | selbstverwaltung =>
      unfold entscheide
      rw [hrecht, ← hz, ← hm, ← hbe, ← htm]
      cases recht .selbstverwaltung b with
      | besteht => dsimp only; exact entscheide_kern_monoton _ _ _ _ (geheim_monoton hge)
      | _ => exact Or.inr rfl

/-- **Satz (bestimmt bleibt bestimmt, `entscheide`).** -/
theorem entscheide_bestimmt_bleibt (s : Stelle) {b b' : Begehren} (h : b.Verfeinert b')
    (hb : entscheide s b ≠ .offenGeheimhaltung) : entscheide s b' = entscheide s b := by
  rcases entscheide_monoton s h with ho | heq
  · exact absurd ho hb
  · exact heq.symm

private theorem entscheide_kern_eq_offen (z f mb tm : Bool) (g : Ergebnis)
    (h : (if !z then Ausgang.weiterleiten
          else if f then .formmangelPrivat
          else if mb then .verweigertAbs3
          else match g with
            | .frei => .voll
            | .geheim => .verweigertGeheimhaltung
            | .teilweise => if tm then .teilweise else .teilauskunftNichtGeschuldet
            | .offen => .offenGeheimhaltung) = .offenGeheimhaltung) :
    z = true ∧ f = false ∧ mb = false ∧ g = .offen := by
  cases z <;> cases f <;> cases mb <;> cases g <;> cases tm <;> simp_all

/-- **Satz (Exaktheit, `entscheide`):** Liefert `entscheide s b` den Ausgang `Ausgang.offenGeheimhaltung`,
    existieren zwei entschiedene Verfeinerungen `b1` und `b2` mit verschiedenen bestimmten Ergebnissen
    (Verweigerung/Teilauskunft einerseits und `voll` andererseits). -/
theorem entscheide_exakt (s : Stelle) (b : Begehren) (ho : entscheide s b = .offenGeheimhaltung) :
    ∃ b1 b2 : Begehren, b.Verfeinert b1 ∧ b.Verfeinert b2 ∧ b1.entschieden ∧ b2.entschieden ∧
      entscheide s b1 ≠ entscheide s b2 := by
  cases s with
  | privat p =>
      unfold entscheide at ho
      cases hr : recht (.privat p) b with
      | besteht =>
          rw [hr] at ho
          obtain ⟨hz, hfm, hmb, hgo⟩ := entscheide_kern_eq_offen _ _ _ _ _ ho
          obtain ⟨g1, g2, w1, w2, hg1, hg2, hw1, hw2, he1, he2, hn1, hn2, hres1, hres2⟩ :=
            geheimPrivat_exakt b.geheim b.wettbewerb hgo
          let b1 : Begehren := { b with geheim := g1, wettbewerb := w1 }
          let b2 : Begehren := { b with geheim := g2, wettbewerb := w2 }
          refine ⟨b1, b2,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hw1, hg1⟩,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hw2, hg2⟩,
            ⟨he1, hn1⟩, ⟨he2, hn2⟩, ?_⟩
          have hr1 : recht (.privat p) b1 = .besteht := hr
          have hr2 : recht (.privat p) b2 = .besteht := hr
          have hfm1 : (!privatFormErfuellt b1) = false := hfm
          have hfm2 : (!privatFormErfuellt b2) = false := hfm
          unfold entscheide
          rw [hr1, hr2, hfm1, hfm2]
          simp only [b1, b2, hz, hmb, hres1, hres2, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          cases b.geheim.nurTeil <;> cases b.teilauskunftMoeglich <;> decide
      | _ => rw [hr] at ho; cases ho
  | verwaltung n =>
      unfold entscheide at ho
      cases hr : recht (.verwaltung n) b with
      | besteht =>
          rw [hr] at ho
          obtain ⟨hz, _, hmb, hgo⟩ := entscheide_kern_eq_offen _ _ _ _ _ ho
          obtain ⟨g1, g2, hg1, hg2, he1, he2, hres1, hres2⟩ := geheim_exakt b.geheim hgo
          let b1 : Begehren := { b with geheim := g1, wettbewerb := Grundrecht.entscheideWertung b.wettbewerb .nein }
          let b2 : Begehren := { b with geheim := g2, wettbewerb := Grundrecht.entscheideWertung b.wettbewerb .nein }
          refine ⟨b1, b2,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundrecht.entscheideWertung_verfeinert _ _, hg1⟩,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundrecht.entscheideWertung_verfeinert _ _, hg2⟩,
            ⟨he1, Grundrecht.entscheideWertung_ne_offen _ _ (by decide)⟩,
            ⟨he2, Grundrecht.entscheideWertung_ne_offen _ _ (by decide)⟩, ?_⟩
          have hr1 : recht (.verwaltung n) b1 = .besteht := hr
          have hr2 : recht (.verwaltung n) b2 = .besteht := hr
          unfold entscheide
          rw [hr1, hr2]
          simp only [b1, b2, hz, hmb, hres1, hres2, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          cases b.geheim.nurTeil <;> cases b.teilauskunftMoeglich <;> decide
      | _ => rw [hr] at ho; cases ho
  | gericht =>
      unfold entscheide at ho
      cases hr : recht .gericht b with
      | besteht =>
          rw [hr] at ho
          obtain ⟨hz, _, hmb, hgo⟩ := entscheide_kern_eq_offen _ _ _ _ _ ho
          obtain ⟨g1, g2, hg1, hg2, he1, he2, hres1, hres2⟩ := geheim_exakt b.geheim hgo
          let b1 : Begehren := { b with geheim := g1, wettbewerb := Grundrecht.entscheideWertung b.wettbewerb .nein }
          let b2 : Begehren := { b with geheim := g2, wettbewerb := Grundrecht.entscheideWertung b.wettbewerb .nein }
          refine ⟨b1, b2,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundrecht.entscheideWertung_verfeinert _ _, hg1⟩,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundrecht.entscheideWertung_verfeinert _ _, hg2⟩,
            ⟨he1, Grundrecht.entscheideWertung_ne_offen _ _ (by decide)⟩,
            ⟨he2, Grundrecht.entscheideWertung_ne_offen _ _ (by decide)⟩, ?_⟩
          have hr1 : recht .gericht b1 = .besteht := hr
          have hr2 : recht .gericht b2 = .besteht := hr
          unfold entscheide
          rw [hr1, hr2]
          simp only [b1, b2, hz, hmb, hres1, hres2, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          cases b.geheim.nurTeil <;> cases b.teilauskunftMoeglich <;> decide
      | _ => rw [hr] at ho; cases ho
  | selbstverwaltung =>
      unfold entscheide at ho
      cases hr : recht .selbstverwaltung b with
      | besteht =>
          rw [hr] at ho
          obtain ⟨hz, _, hmb, hgo⟩ := entscheide_kern_eq_offen _ _ _ _ _ ho
          obtain ⟨g1, g2, hg1, hg2, he1, he2, hres1, hres2⟩ := geheim_exakt b.geheim hgo
          let b1 : Begehren := { b with geheim := g1, wettbewerb := Grundrecht.entscheideWertung b.wettbewerb .nein }
          let b2 : Begehren := { b with geheim := g2, wettbewerb := Grundrecht.entscheideWertung b.wettbewerb .nein }
          refine ⟨b1, b2,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundrecht.entscheideWertung_verfeinert _ _, hg1⟩,
            ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, Grundrecht.entscheideWertung_verfeinert _ _, hg2⟩,
            ⟨he1, Grundrecht.entscheideWertung_ne_offen _ _ (by decide)⟩,
            ⟨he2, Grundrecht.entscheideWertung_ne_offen _ _ (by decide)⟩, ?_⟩
          have hr1 : recht .selbstverwaltung b1 = .besteht := hr
          have hr2 : recht .selbstverwaltung b2 = .besteht := hr
          unfold entscheide
          rw [hr1, hr2]
          simp only [b1, b2, hz, hmb, hres1, hres2, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          cases b.geheim.nurTeil <;> cases b.teilauskunftMoeglich <;> decide
      | _ => rw [hr] at ho; cases ho

/-- Befund (§ 7 Abs 1): Gegenüber einem Verwaltungsorgan ist der Ausgang von den Formvoraussetzungen
    des § 13 Abs 4 unabhängig. -/
theorem behoerde_formfrei (g : Option Nat) (b : Begehren) (s i : Bool) :
    entscheide (.verwaltung g) b =
      entscheide (.verwaltung g)
        { b with schriftlich := s, identitaetGlaubhaft := i, alsIfgAntragBezeichnet := true } := by
  simp [entscheide, recht]

/-- Befund (§ 13 Abs 4): Ein privater Informationspflichtiger muss auf einen formlosen Antrag nicht
    antworten: Der Antrag ist formmangelhaft, soweit ein Recht besteht und das Organ zuständig ist. -/
theorem privat_formmangel (p : Privat) (b : Begehren) (hp : p.informationspflichtig = true)
    (h1 : b.sonderregelung = false) (h2 : b.zustaendig = true) (h3 : b.schriftlich = false) :
    entscheide (.privat p) b = .formmangelPrivat := by
  simp [entscheide, recht, hp, h1, h2, privatFormErfuellt, h3]

/-- Befund: Gegen börsennotierte (und abhängige) Unternehmungen gibt es keinen Anspruch. -/
theorem boersennotierte_kein_zugang (p : Privat) (b : Begehren) (hp : p.boersennotiertOderAbhaengig = true)
    (h1 : b.sonderregelung = false) :
    entscheide (.privat p) b = .keinRecht .keinRechtNichtInformationspflichtig := by
  have : p.informationspflichtig = false := boersennotiert_nie_informationspflichtig p hp
  simp [entscheide, recht, this, h1]

/-- Befund (VfGH G136/2025): Gegenüber Organen der Gerichtsbarkeit (Rechtsprechung) besteht kein Recht auf
    Zugang. `Stelle.gericht` steht im Modell für diese Organe, nicht für Geschäfte der monokratischen
    Justizverwaltung (dafür `Stelle.verwaltung none`, siehe `justizverwaltung_wie_verwaltung`). -/
theorem gericht_kein_zugang (b : Begehren) (h1 : b.sonderregelung = false) :
    entscheide .gericht b = .keinRecht .keinRechtGerichtsbarkeit := by
  simp [entscheide, recht, h1]

/-- Befund (ErläutRV 2238 BlgNR XXVII. GP zu Art 22a Abs 2 B-VG): Die monokratische Justizverwaltung ist
    „Bundesverwaltung“ im funktionellen Sinn. Ein Landesgericht, das Geschäfte der Justizverwaltung besorgt
    (etwa die Vergabe eines Reinigungsauftrags), ist im Modell `Stelle.verwaltung none`: Ohne § 6-Tatbestand
    und ohne Sonderregelung gibt es vollen Zugang, anders als bei der Rechtsprechung (`gericht_kein_zugang`). -/
theorem justizverwaltung_wie_verwaltung :
    entscheide (Stelle.verwaltung none) {} = .voll ∧
    entscheide .gericht {} = .keinRecht .keinRechtGerichtsbarkeit := by
  decide

/-- Befund (Art 22a Abs 2 Satz 3): Sonstige Selbstverwaltungskörper sind in ihrem eigenen
    Wirkungsbereich nur gegenüber Mitgliedern informationspflichtig. -/
theorem selbstverwaltung_nur_mitglieder (b : Begehren) (h1 : b.sonderregelung = false)
    (h2 : b.eigenerWirkungsbereich = true) (h3 : b.antragstellerMitglied = false) :
    entscheide .selbstverwaltung b = .keinRecht .keinRechtNurMitglieder := by
  simp [entscheide, recht, h1, h2, h3]

/-- Befund (§ 7 Abs 3): Ein unzuständiges Organ entscheidet nie in der Sache, wenn ein Recht besteht. -/
theorem unzustaendig_wird_weitergeleitet (s : Stelle) (b : Begehren) (h : b.zustaendig = false)
    (hr : recht s b = .besteht) : entscheide s b = .weiterleiten := by
  simp [entscheide, hr, h]

/-- § 16 geht vor: Bei einer besonderen Zugangsregelung ist das IFG nicht anzuwenden. -/
theorem sonderregelung_geht_vor (s : Stelle) (b : Begehren) (h : b.sonderregelung = true) :
    entscheide s b = .keinRecht .andereRegelung := by
  simp [entscheide, recht, h]

/-! ### Beispiele (alle Ausgänge von `entscheide`) -/

/-- Ein Geschäftsgeheimnis, das überwiegt, mit Erforderlichkeit. -/
def geheimLage : Lage :=
  { z7 := { geschaeftsgeheimnis := true, ueberwiegt := .ja }, erforderlichUndVerhaeltnismaessig := .ja }

/-- Beispiele für alle Ausgänge (einschließlich `offenGeheimhaltung`) bei einem Verwaltungsorgan (hier eine
    Gemeinde mit 4 200 Einwohnern; die Einwohnergrenze betrifft nur die Veröffentlichung, nicht den Antrag).
    Bei offenem `DSG.Grundrecht.Datum` (`some {}`) oder offenem `schutzwuerdigesInteresse` (sonst `nein`)
    liefert `entscheide` ehrlich `offenGeheimhaltung`, nie `voll`. -/
theorem beispiele_entscheide :
    let g := Stelle.verwaltung (some 4200)
    let offenDatum : AustrianLawLean.DSG.Grundrecht.Datum :=
      { schutzwuerdigesInteresse := .offen, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }
    entscheide g {} = .voll ∧
    entscheide g { geheim := geheimLage } = .verweigertGeheimhaltung ∧
    entscheide g { geheim := { geheimLage with nurTeil := true } } = .teilweise ∧
    entscheide g { geheim := { geheimLage with nurTeil := true }, teilauskunftMoeglich := false }
      = .teilauskunftNichtGeschuldet ∧
    entscheide g { geheim := { z7 := { personenbezogen := some {}, ueberwiegt := .ja },
                               erforderlichUndVerhaeltnismaessig := .ja } } = .offenGeheimhaltung ∧
    entscheide g { geheim := { z7 := { personenbezogen := some offenDatum, ueberwiegt := .ja },
                               erforderlichUndVerhaeltnismaessig := .ja } } = .offenGeheimhaltung ∧
    entscheide g { missbraeuchlich := true } = .verweigertAbs3 ∧
    entscheide g { beeintraechtigt := true } = .verweigertAbs3 ∧
    entscheide g { zustaendig := false } = .weiterleiten ∧
    entscheide g { sonderregelung := true } = .keinRecht .andereRegelung := by
  decide

/-- Beispiele für Private: eine Landes-GmbH (100 vH, Rechnungshofkontrolle) mit formgerechtem Antrag,
    ohne Schriftform, mit Wettbewerbsschutz; eine börsennotierte; ein Kammer-Selbstverwaltungskörper. -/
theorem beispiele_privat :
    let gmbh : Stelle := .privat { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
                                    beteiligungVH := 100 }
    let boerse : Stelle := .privat { stiftungFondsAnstalt := false, rechnungshofKontrolle := true,
                                      beteiligungVH := 100, boersennotiertOderAbhaengig := true }
    entscheide gmbh { wettbewerb := .nein } = .voll ∧
    entscheide gmbh {} = .offenGeheimhaltung ∧
    entscheide gmbh { schriftlich := false, wettbewerb := .nein } = .formmangelPrivat ∧
    entscheide gmbh { wettbewerb := .ja } = .verweigertGeheimhaltung ∧
    entscheide boerse {} = .keinRecht .keinRechtNichtInformationspflichtig ∧
    entscheide .selbstverwaltung { eigenerWirkungsbereich := true } = .keinRecht .keinRechtNurMitglieder ∧
    entscheide .selbstverwaltung { eigenerWirkungsbereich := true, antragstellerMitglied := true } = .voll ∧
    entscheide .gericht {} = .keinRecht .keinRechtGerichtsbarkeit := by
  decide

/-! ## Antrag und betroffene Personen (§ 7 Abs 2, § 10) -/

/-- § 7 Abs 2 Satz 2 IFG: Die schriftliche Ausführung kann aufgetragen werden, wenn der Antrag mündlich
    oder telefonisch gestellt wurde und Inhalt oder Umfang nicht ausreichend klar sind. -/
def schriftlicheAusfuehrungAuftragbar (muendlichOderTelefonisch unklar : Bool) : Bool :=
  muendlichOderTelefonisch && unklar

/-- Ausgang der Anhörung betroffener Personen (§ 10). -/
inductive Anhoerung where
  /-- Kein Eingriff in Rechte anderer (§ 6 Abs 1 Z 7): nichts zu tun. -/
  | nichtBetroffen
  /-- Die betroffene Person ist nach Möglichkeit zu hören (§ 10 Abs 1 Satz 1). -/
  | zuHoeren
  /-- Anhörung und Verständigung unterbleiben, soweit das auf Grund von Art 10 EMRK oder Art 11 GRC
      geboten ist (§ 10 Abs 2). -/
  | unterbleibt
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 2 IFG. `eingriff`: Die Erteilung greift in Rechte eines anderen ein;
    `grundrechtlich`: Der Antrag macht nicht nur Privatinteressen, sondern ein Recht nach Art 10 EMRK
    oder Art 11 GRC geltend; `geboten`: Das Unterbleiben ist auf Grund dieser Bestimmungen geboten
    (Wertung, Parameter). -/
def anhoerung (eingriff grundrechtlich geboten : Bool) : Anhoerung :=
  if !eingriff then .nichtBetroffen
  else if grundrechtlich && geboten then .unterbleibt
  else .zuHoeren

/-- Befund (§ 10 Abs 2): Die Anhörung unterbleibt nur, wenn ein Grundrecht geltend gemacht wird und das
    Unterbleiben geboten ist. -/
theorem anhoerung_unterbleibt_nur_bei_grundrecht (e g b : Bool) (h : anhoerung e g b = .unterbleibt) :
    e = true ∧ g = true ∧ b = true := by
  cases e <;> cases g <;> cases b <;> simp_all [anhoerung]

/-- § 10 Abs 1 Satz 2 IFG: Die betroffene Person ist nach Möglichkeit schriftlich zu verständigen, wenn
    sie sich gegen die Erteilung ausgesprochen hat oder nicht gehört wurde und die Information dennoch
    erteilt wird (unter dem Vorbehalt von Abs 2: `anhoerung ≠ .unterbleibt`). -/
def verstaendigung (a : Anhoerung) (ausgesprochenGegen nichtGehoert erteilt : Bool) : Bool :=
  decide (a ≠ .unterbleibt) && erteilt && (ausgesprochenGegen || nichtGehoert)

/-- Beispiele (alle Ausgänge): Ein Vertrag mit Namen eines Dritten: zu hören; wenn der Antrag eine
    Recherche der Presse zu einer Frage von öffentlichem Interesse ist und das Unterbleiben geboten ist:
    unterbleibt; ohne Eingriff: nichtBetroffen; die Verständigung nach Erteilung gegen den Willen. -/
theorem beispiele_anhoerung :
    anhoerung true false false = .zuHoeren ∧ anhoerung true true true = .unterbleibt ∧
    anhoerung true true false = .zuHoeren ∧ anhoerung false true true = .nichtBetroffen ∧
    verstaendigung .zuHoeren true false true = true ∧
    verstaendigung .zuHoeren false false true = false ∧
    verstaendigung .zuHoeren false true false = false ∧
    verstaendigung .unterbleibt true false true = false ∧
    schriftlicheAusfuehrungAuftragbar true true = true ∧
    schriftlicheAusfuehrungAuftragbar true false = false ∧
    schriftlicheAusfuehrungAuftragbar false true = false := by
  decide

end AustrianLawLean.IFG.Zugang
