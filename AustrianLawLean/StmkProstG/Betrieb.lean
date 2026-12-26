import AustrianLawLean.StmkProstG.Querschnitt
import AustrianLawLean.StmkProstG.Verfahren

/-!
# Steiermärkisches Prostitutionsgesetz – Orte, Werbung, Räume, Standort, Überprüfung und Verordnung

Fassung: RIS, Landesrecht konsolidiert Steiermark, „Fassung vom 26.12.2026“; Gesetzesnummer 20000301. Dokumentnummern:
§ 3 LST40033176, § 4 LST40021366, § 5 LST40004761, § 6 LST40033177, § 7 LST40004763, § 10 LST40033178, § 13 LST40011229.
Abgefragt am 26. Dezember 2026.

§ 3 Abs 2 Z 2 Stmk ProstG: „in Wohnungen (Zimmern) von Personen, die die Dienste einer die Prostitution ausübenden Person
ausschließlich für sich in Anspruch nehmen („Hausbesuche“), sofern sich in solchen Wohnungen (Zimmern) Kinder oder Jugendliche
nicht aufhalten.“

§ 3 Abs 4 Z 3 Stmk ProstG: „jegliche Art der Werbung für Bordelle und bordellähnliche Einrichtungen auf Plakat- und Werbeflächen,
in Radio und Fernsehen sowie im Rahmen öffentlicher Veranstaltungen.“

§ 5 Abs 4 Stmk ProstG: „Die Behörde (§ 12 Abs. 1) hat in Abständen von längstens drei Jahren, beginnend mit dem Eintritt der
Rechtskraft der Bewilligung, das Vorliegen der persönlichen und sachlichen Voraussetzungen zu überprüfen.“

§ 7 Z 3 Stmk ProstG: „im Hinblick auf die Lage zu erwarten ist, daß durch den Betrieb a) eine über das ortsübliche Ausmaß
hinausgehende Belästigung der Nachbarschaft nicht entsteht oder b) das örtliche Gemeinschaftsleben oder sonstige öffentliche
Interessen (wie Gesundheit, Jugendschutz, Fremdenverkehr) nicht verletzt werden,“

§ 13 Abs 2 Stmk ProstG: „die Anbahnung der Prostitution für einen Zeitraum von jeweils drei Jahren durch Verordnung ausdrücklich für
zulässig erklären.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* LVwG Steiermark, 2. 5. 2024, LVwG 30.33-547/2024 (Rechtssatz): Ein Verstoß gegen § 3 Abs 4 Z 3 ist keine Verletzung der Pflichten
  des § 10; das Verbot kann »von „Jedermann“,« verletzt werden (`werbungVerboten` hat deshalb keine Eingabe zur Rolle).
* LVwG Steiermark, 3. 6. 2025, LVwG 30.9-3918/2024 (Rechtssatz): Ein Plakat eines Bordells, das zur Bewerbung als
  Mitarbeitende aufruft, ist »keinesfalls eine Stellenausschreibung«, sondern verbotene Werbung im Sinn des § 3 Abs 4 Z 3
  (`werbungVerboten`: der Inhalt der Werbung ist keine Eingabe).
* VwGH 4. 9. 2006, 2003/09/0143 (`ECLI:AT:VWGH:2006:2003090143.X03`): Zu § 7 Z 3 ist zu begründen, warum »eine Belästigung der
  Nachbarschaft oder eine Verletzung des örtlichen Gemeinschaftslebens zu erwarten sei und daher der Versagungsgrund« gegeben sei.
* VwGH 19. 10. 2005, 2002/09/0141 (Rechtssatz): Kinderspielplatz im Sinn des § 7 Z 1; der öffentliche Verkehr ist keine Einrichtung
  der Z 1. VwGH 22. 4. 2010, 2008/09/0358, betrifft vor allem Z 1 (siehe `StmkProstG.Querschnitt`).
* VwGH 2010, 2007/09/0299 und 2007/09/0334 (Parteistellung; höchstpersönliche Bewilligung). Zu § 13 kein Rechtssatz gefunden (Suche
  nach Stichwort und Normen §§ 3, 6, 7, 10, 26. 12. 2026).

## Geltungsbeginn

§§ 3, 6 und 10 gelten in der Fassung LGBl. Nr. 97/2024 seit 21. September 2024 (§ 18 Abs 8), § 4 in der Fassung LGBl. Nr. 79/2017
seit 1. September 2017, §§ 5 und 7 seit 1. März 1998, § 13 seit 1. Jänner 2014. Frühere Fassungen sind nicht gelesen. Die Funktionen
zu §§ 3, 6 und 10 geben vor dem 21. September 2024 `none`, die zu § 4 vor dem 1. September 2017, die übrigen vor dem 1. Jänner 2014.

## Befunde

* **Werbung für Bordelle ist auf Plakat- und Werbeflächen, in Radio und Fernsehen und bei öffentlichen Veranstaltungen verboten,
  und zwar für jedermann** (§ 3 Abs 4 Z 3; LVwG Steiermark). Ob eine echte Stellenausschreibung eines Bordells Werbung ist, ist
  nicht entschieden; das LVwG hat nur ein bestimmtes Plakat nicht als Stellenausschreibung gelten lassen.
* **Ein Gebäude mit anderen Zwecken braucht den getrennten Zugang oder nur Unterkünfte der Beteiligten** (§ 7 Z 4): Eine
  schriftliche Zustimmung der übrigen Nutzer, wie in Oberösterreich, genügt nicht (`andere_nutzung`).

## Spannungen

### Bei § 7 Z 3 genügt jede der beiden Befürchtungen, obwohl der Text „oder“ sagt
**Art:** Höchstgericht

**Wortlaut:** § 7 Z 3 Stmk ProstG verbindet die Erwartung, dass keine Belästigung der Nachbarschaft entsteht (lit a), und dass öffentliche
Interessen nicht verletzt werden (lit b), mit „oder“ (LST40004763). Wörtlich genügte eine der beiden Erwartungen.

**Rechtsprechung:** VwGH 2003/09/0143, 4. 9. 2006: »eine Belästigung der Nachbarschaft oder eine Verletzung des örtlichen
Gemeinschaftslebens zu erwarten sei und daher der Versagungsgrund«.

**Modell:** folgt dem Verständnis des VwGH, beide Erwartungen müssen zutreffen (`lageZulaessig`); `lage_wortlaut_und_vwgh` zeigt den
Unterschied. Der Rechtssatz betrifft die Begründungspflicht der Behörde und setzt dieses Verständnis voraus, er entscheidet die Frage nicht eigens.

## Nicht modelliert

* § 4 Abs 3 und 4 (Antragsinhalt), Abs 5 außer der Strafregisterbescheinigung.
* § 5 Abs 1 bis 3 (Verhandlung, Stellungnahme, Befristung), § 6 Z 3 (siehe `StmkProstG.Verfahren.verlaesslich`), § 9, § 11a.
* § 10 Abs 2 bis 6 (Pflichten; Zutritt siehe `StmkProstG.Verfahren`), § 11 Abs 3 und 4, § 13 Abs 1.
* § 16c, § 17, § 18.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 6, 7, 10 und 13 Stmk ProstG (Orte, Werbung, Standort, Überprüfung) | `lage_wortlaut_und_vwgh`, `andere_nutzung`

namespace AustrianLawLean.StmkProstG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge bisFristende)
open AustrianLawLean.StmkProstG.Verfahren (ab2024)

/-- § 4 in der Fassung LGBl. Nr. 79/2017 (seit 1. September 2017). -/
def ab2017 (t : Datum) : Bool := zeitfolge ⟨2017, 9, 1⟩ t

/-- §§ 5, 7 und 13: gelten in der geprüften Fassung ab 1. Jänner 2014. -/
def ab2014 (t : Datum) : Bool := zeitfolge ⟨2014, 1, 1⟩ t

/-! ## Wo ausgeübt und angebahnt werden darf (§ 3 Abs 2 und 3) -/

/-- Orte nach § 3 Abs 2 und 3. -/
inductive Ort where
  /-- Behördlich bewilligtes Bordell. -/
  | bordell
  /-- Behördlich bewilligte bordellähnliche Einrichtung (§ 2 Abs 5: dort wird angebahnt). -/
  | aehnlicheEinrichtung
  /-- Wohnung oder Zimmer; `nurFuerSich`: Inanspruchnahme ausschließlich für sich, `kinder`: Kinder oder Jugendliche halten sich auf. -/
  | wohnung (nurFuerSich kinder : Bool)
  /-- Örtlichkeit im Freien, für die eine Verordnung nach § 13 Abs 2 die Anbahnung an diesem Ort und zu dieser Zeit erlaubt. -/
  | verordneteOertlichkeit
  | sonst

/-- § 3 Abs 2: Ist die Ausübung an diesem Ort zulässig? Nur in bewilligten Bordellen und bei Hausbesuchen. -/
def ausuebungOertlichZulaessig (stichtag : Datum) (o : Ort) : Option Bool :=
  if ab2024 stichtag then
    some (match o with | .bordell => true | .wohnung n k => n && !k | _ => false)
  else none

/-- § 3 Abs 3: Ist die Anbahnung an diesem Ort zulässig? In bewilligten bordellähnlichen Einrichtungen, bewilligten Bordellen und
an den verordneten Örtlichkeiten (ein Hausbesuch ist dort nicht genannt). -/
def anbahnungOertlichZulaessig (stichtag : Datum) (o : Ort) : Option Bool :=
  if ab2024 stichtag then
    some (match o with | .bordell | .aehnlicheEinrichtung | .verordneteOertlichkeit => true | _ => false)
  else none

/-- Ausübung und Anbahnung fallen auseinander: In der bordellähnlichen Einrichtung darf angebahnt, aber nicht ausgeübt werden; beim
Hausbesuch ohne Kinder umgekehrt. -/
theorem ausuebung_anbahnung_getrennt :
    ausuebungOertlichZulaessig ⟨2026, 1, 1⟩ .aehnlicheEinrichtung = some false ∧
    anbahnungOertlichZulaessig ⟨2026, 1, 1⟩ .aehnlicheEinrichtung = some true ∧
    ausuebungOertlichZulaessig ⟨2026, 1, 1⟩ (.wohnung true false) = some true ∧
    anbahnungOertlichZulaessig ⟨2026, 1, 1⟩ (.wohnung true false) = some false ∧
    ausuebungOertlichZulaessig ⟨2026, 1, 1⟩ (.wohnung true true) = some false ∧
    anbahnungOertlichZulaessig ⟨2026, 1, 1⟩ .verordneteOertlichkeit = some true ∧
    ausuebungOertlichZulaessig ⟨2024, 9, 20⟩ .bordell = none := by decide

/-! ## Wohnungsprostitution, Kennzeichnung und Werbung (§ 3 Abs 4) -/

/-- Ein Werbeträger für Bordelle oder bordellähnliche Einrichtungen. -/
inductive Traeger where
  | plakatOderWerbeflaeche | radioOderFernsehen | oeffentlicheVeranstaltung
  /-- Alles andere, etwa eine eigene Internetseite: § 3 Abs 4 Z 3 nennt es nicht. -/
  | anderer

/-- § 3 Abs 4 Z 3: Ist die Werbung an diesem Träger verboten? Der Inhalt und die werbende Person sind keine Eingaben. Bei anderen
Trägern sagt Z 3 nichts (`offen`). `none`: Stichtag vor dem 21. September 2024. -/
def werbungVerboten (stichtag : Datum) (t : Traeger) : Option Wertung :=
  if ab2024 stichtag then
    some (match t with | .anderer => .offen | _ => .ja)
  else none

/-- Auf Plakaten, in Radio und Fernsehen und bei öffentlichen Veranstaltungen verboten; bei anderen Trägern sagt Z 3 nichts
(`offen`, etwa die aufdringliche Kennzeichnung nach Z 2). -/
theorem werbung_drei_orte :
    werbungVerboten ⟨2026, 1, 1⟩ .plakatOderWerbeflaeche = some .ja ∧ werbungVerboten ⟨2026, 1, 1⟩ .radioOderFernsehen = some .ja ∧
    werbungVerboten ⟨2026, 1, 1⟩ .oeffentlicheVeranstaltung = some .ja ∧ werbungVerboten ⟨2026, 1, 1⟩ .anderer = some .offen ∧
    werbungVerboten ⟨2024, 9, 20⟩ .plakatOderWerbeflaeche = none := by decide

/-- § 3 Abs 4 Z 1: Ist die Schaffung der Gelegenheit zur Anbahnung oder Ausübung (etwa durch Überlassung einer Wohnung) verboten? In
bewilligten Bordellen und Einrichtungen nein, sonst ja. Für die eigene Wohnung beim erlaubten Hausbesuch (§ 3 Abs 2 Z 2) sagt der
Text nicht, ob die Person, die die Dienste in Anspruch nimmt, damit verboten Gelegenheit schafft: `offen`. -/
def gelegenheitVerboten (stichtag : Datum) (inBewilligterStaette erlaubterHausbesuch : Bool) : Option Wertung :=
  if ab2024 stichtag then
    some (if inBewilligterStaette then .nein else if erlaubterHausbesuch then .offen else .ja)
  else none

example : gelegenheitVerboten ⟨2026, 1, 1⟩ false false = some .ja ∧ gelegenheitVerboten ⟨2026, 1, 1⟩ true false = some .nein ∧
    gelegenheitVerboten ⟨2026, 1, 1⟩ false true = some .offen := by decide

/-! ## Überlassung der Räume (§ 3 Abs 5, § 10 Abs 1) -/

/-- Der Ausweis nach § 10 Abs 1 Z 2 mit seinem Inhalt. -/
structure Ausweis where
  vorhanden : Bool
  /-- lit a: frei von Geschlechtskrankheiten nach dem Untersuchungsvermerk. -/
  ohneGeschlechtskrankheit : Bool
  /-- lit b: keine HIV-Infektion nach der Untersuchung nach § 4 AIDS-Gesetz 1993. -/
  ohneHiv : Bool

/-- § 10 Abs 1: Dürfen die Räume eines Bordells oder einer bordellähnlichen Einrichtung der Person überlassen werden? Nicht, wenn
das Verbot des § 3 Abs 1 sie erfasst (Alter, pflegschaftsbehördliche Bedenken) oder ein Merkmal des Ausweises fehlt.
`none`: Stichtag vor dem 21. September 2024, unmögliche Zeitfolge. -/
def ueberlassungZulaessig (geburt stichtag : Datum) (bedenken : Bool) (a : Ausweis) : Option Bool :=
  if ab2024 stichtag then
    if bedenken || !(a.vorhanden && a.ohneGeschlechtskrankheit && a.ohneHiv) then some false
    else (AustrianLawLean.StmkProstG.ausuebungVerboten geburt stichtag bedenken).map (!·)
  else none

/-- Ein gültiger Ausweis. -/
def beispielAusweis : Ausweis := { vorhanden := true, ohneGeschlechtskrankheit := true, ohneHiv := true }

example : ueberlassungZulaessig ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ false beispielAusweis = some true ∧
    ueberlassungZulaessig ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ false { beispielAusweis with ohneHiv := false } = some false ∧
    ueberlassungZulaessig ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ true beispielAusweis = some false ∧
    ueberlassungZulaessig ⟨2009, 1, 1⟩ ⟨2026, 1, 1⟩ false beispielAusweis = some false ∧
    ueberlassungZulaessig ⟨2000, 1, 1⟩ ⟨2024, 9, 20⟩ false beispielAusweis = none := by decide +kernel

/-! ## Antrag und persönliche Voraussetzungen (§ 4 Abs 5 Z 7, § 6 Z 1 und 2) -/

/-- § 4 Abs 5 Z 7: Die Strafregisterbescheinigung darf höchstens zwei Monate vor Einbringung des Antrags ausgestellt sein. -/
def strafregisterAktuell (ausgestellt antrag : Datum) : Option Bool :=
  if ab2017 antrag && zeitfolge ausgestellt antrag then some (Datum.le antrag (Datum.plusMonate ausgestellt 2)) else none

/-- Ausgestellt am 2. März 2026: am 2. Mai 2026 noch gültig, am 3. Mai nicht. -/
theorem strafregister_zwei_monate :
    strafregisterAktuell ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some true ∧
    strafregisterAktuell ⟨2026, 3, 2⟩ ⟨2026, 5, 3⟩ = some false := by decide +kernel

/-- § 6 Z 1 bis 3: Die Bordellbewilligung nur an natürliche Personen, die eigenberechtigt sind, die Staatsangehörigkeit der Z 2
haben und verlässlich sind (`verlaesslich`: siehe `StmkProstG.Verfahren.verlaesslich`). -/
def persoenlichGeeignet (stichtag : Datum) (natuerlich eigenberechtigt staatsangehoerigkeit : Bool) (verlaesslich : Wertung) :
    Option Wertung :=
  if ab2024 stichtag then
    some (Wertung.und (Wertung.ofBool (natuerlich && eigenberechtigt && staatsangehoerigkeit)) verlaesslich)
  else none

/-- Juristischen Personen kann keine Bewilligung erteilt werden (§ 6 erlaubt sie nur natürlichen Personen). -/
theorem keine_juristische_person (e s : Bool) (w : Wertung) :
    persoenlichGeeignet ⟨2026, 1, 1⟩ false e s w = some .nein := by
  cases w <;> simp [persoenlichGeeignet] <;> decide

example : persoenlichGeeignet ⟨2026, 1, 1⟩ true true true .ja = some .ja ∧
    persoenlichGeeignet ⟨2026, 1, 1⟩ true false true .offen = some .nein ∧
    persoenlichGeeignet ⟨2026, 1, 1⟩ true true true .offen = some .offen := by decide

/-! ## Sachliche Voraussetzungen (§ 7 Z 2 bis 6) -/

/-- § 7 Z 4: In einem Gebäude, das auch anderen Zwecken dient, ist der Betrieb nur mit baulich getrenntem Zugang zu einer
öffentlichen Verkehrsfläche oder dann möglich, wenn sich dort ausschließlich Unterkünfte der Ausübenden, Betreibenden oder
verantwortlichen Vertreter befinden. -/
def gebaeudeZulaessig (stichtag : Datum) (dientAuchAnderemZweck getrennterZugang nurUnterkuenfteBeteiligter : Bool) : Option Bool :=
  if ab2014 stichtag then some (!dientAuchAnderemZweck || getrennterZugang || nurUnterkuenfteBeteiligter) else none

/-- Eine schriftliche Zustimmung der übrigen Nutzer hilft nicht: Ein gemischt genutztes Gebäude ohne getrennten Zugang scheidet aus. -/
theorem andere_nutzung :
    gebaeudeZulaessig ⟨2026, 1, 1⟩ true false false = some false ∧ gebaeudeZulaessig ⟨2026, 1, 1⟩ true true false = some true ∧
    gebaeudeZulaessig ⟨2026, 1, 1⟩ true false true = some true ∧ gebaeudeZulaessig ⟨2026, 1, 1⟩ false false false = some true := by
  decide

/-- § 7 Z 3 in der Lesart des VwGH (2003/09/0143): Ist die Belästigung der Nachbarschaft (lit a) oder die Verletzung öffentlicher
Interessen (lit b) zu erwarten, ist zu versagen; beide Erwartungen müssen also zutreffen. -/
def lageZulaessig (keineBelaestigung keineVerletzung : Wertung) : Wertung :=
  Wertung.und keineBelaestigung keineVerletzung

/-- Nur eine der beiden Erwartungen erfüllt: nach dem VwGH `nein`, nach dem bloßen „oder“ des Wortlauts wäre es `ja`. -/
theorem lage_wortlaut_und_vwgh :
    lageZulaessig .ja .nein = .nein ∧ Wertung.oder .ja .nein = .ja ∧ lageZulaessig .nein .ja = .nein ∧
    lageZulaessig .ja .ja = .ja ∧ lageZulaessig .offen .ja = .offen := by decide

/-- § 7 Z 1, 2, 4, 5 und 6 mit Z 3: Sind alle sachlichen Voraussetzungen erfüllt? Der Standort nach Z 1 ist `standortFrei` aus
`StmkProstG.Querschnitt`; hygiene (Z 5) und sicherheit (Z 6) sind Wertungen. Z 2: nicht auf Schiffen, in Wohnwagen, Wohnmobilen,
Mobilheimen, Zelten und ähnlichem. -/
structure Standort where
  standortFrei : Wertung
  mobil : Bool
  lage : Wertung
  gebaeude : Bool
  hygiene : Wertung
  sicherheit : Wertung

/-- § 7: Ein feststehender Ausschluss (mobil, Gebäudenutzung) ergibt `nein`, auch bei offenen Wertungen. -/
def standortErfuellt (stichtag : Datum) (s : Standort) : Option Wertung :=
  if ab2014 stichtag then
    some (Wertung.und (Wertung.ofBool (!s.mobil && s.gebaeude))
      (Wertung.und s.standortFrei (Wertung.und s.lage (Wertung.und s.hygiene s.sicherheit))))
  else none

/-- Ein Standort, der alles erfüllt. -/
def beispielStandort : Standort :=
  { standortFrei := .ja, mobil := false, lage := .ja, gebaeude := true, hygiene := .ja, sicherheit := .ja }

example : standortErfuellt ⟨2026, 1, 1⟩ beispielStandort = some .ja ∧
    standortErfuellt ⟨2026, 1, 1⟩ { beispielStandort with mobil := true, lage := .offen } = some .nein ∧
    standortErfuellt ⟨2026, 1, 1⟩ { beispielStandort with lage := lageZulaessig .ja .offen } = some .offen ∧
    standortErfuellt ⟨2013, 12, 31⟩ beispielStandort = none := by decide

/-! ## Überprüfung und Verordnung (§ 5 Abs 4, § 13 Abs 2) -/

/-- § 5 Abs 4: Ist die Überprüfung überfällig? Abstände von längstens drei Jahren, beginnend mit der Rechtskraft. `letzte` ist die
letzte Überprüfung (`none`: keine seit der Rechtskraft). Drei Jahre sind sechsunddreißig Monate (`Datum.plusMonate`), ob das Ende
auf einen Werktag rückt, ist offen. -/
def pruefungUeberfaellig (rechtskraft : Datum) (letzte : Option Datum) (stichtag : Datum) : Option Wertung :=
  let seit := letzte.getD rechtskraft
  if ab2014 stichtag && zeitfolge rechtskraft seit && zeitfolge seit stichtag then
    some (Wertung.nicht (bisFristende (Datum.plusMonate seit 36) stichtag))
  else none

/-- Rechtskraft am 2. März 2026, noch nie geprüft: am 2. März 2029 nicht überfällig, am 6. März 2029 überfällig. -/
theorem pruefung_drei_jahre :
    pruefungUeberfaellig ⟨2026, 3, 2⟩ none ⟨2029, 3, 2⟩ = some .nein ∧
    pruefungUeberfaellig ⟨2026, 3, 2⟩ none ⟨2029, 3, 6⟩ = some .ja ∧
    pruefungUeberfaellig ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) ⟨2029, 3, 6⟩ = some .nein := by decide +kernel

/-- § 13 Abs 2: Gilt eine Verordnung, die die Anbahnung im Freien erlaubt, am Stichtag noch? Sie erklärt sie „für einen Zeitraum von
jeweils drei Jahren“ für zulässig; `beginn` ist der erste Tag dieses Zeitraums, der also am Tag vor dem dritten Jahrestag endet
(Lesart). Ein freier Tag verschiebt den bloßen Zeitablauf nicht (Lesart). Angenommen ist, dass die Verordnung weder aufgehoben
noch kürzer befristet wurde. -/
def verordnungGilt (beginn stichtag : Datum) : Option Bool :=
  if ab2014 beginn && zeitfolge beginn stichtag then some (Datum.lt stichtag (Datum.plusMonate beginn 36))
  else none

/-- Verordnung ab 1. April 2024: am 31. März 2027 gilt sie, am 1. April 2027 nicht mehr. -/
theorem verordnung_drei_jahre :
    verordnungGilt ⟨2024, 4, 1⟩ ⟨2027, 3, 31⟩ = some true ∧ verordnungGilt ⟨2024, 4, 1⟩ ⟨2027, 4, 1⟩ = some false := by
  decide +kernel

/-- § 13 Abs 2 Z 1 bis 3: Was die Verordnung über die Anbahnung bestimmen muss. Aufdringlich (Z 1) und über das zumutbare Ausmaß
(Z 2) sind Wertungen; Z 3 verbietet die Anbahnung in unmittelbarer Nähe der dort genannten Einrichtungen (Tatsache `inDerNaehe`,
die Nähe selbst ist eine Wertung des Gesetzes). -/
def anbahnungInVerordnungZulaessig (stichtag : Datum) (aufdringlich unzumutbar inDerNaehe : Wertung) : Option Wertung :=
  if ab2014 stichtag then
    some (Wertung.und (Wertung.nicht aufdringlich) (Wertung.und (Wertung.nicht unzumutbar) (Wertung.nicht inDerNaehe)))
  else none

example : anbahnungInVerordnungZulaessig ⟨2026, 1, 1⟩ .nein .nein .nein = some .ja ∧
    anbahnungInVerordnungZulaessig ⟨2026, 1, 1⟩ .offen .ja .nein = some .nein ∧
    anbahnungInVerordnungZulaessig ⟨2026, 1, 1⟩ .nein .offen .nein = some .offen := by decide

end AustrianLawLean.StmkProstG.Betrieb
