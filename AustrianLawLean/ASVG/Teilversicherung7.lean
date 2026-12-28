import AustrianLawLean.ASVG.Inland3
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Teilversicherung (§§ 7 und 8 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 7 (`NOR40276428`), § 8
(`NOR40276429`).

Je Personengruppe des § 7 und des § 8 Abs 1 eine Zeile, mit den Versicherungen, in denen sie teilversichert ist, und den
Ausschlüssen der Abs 1a bis 6. Die Bedingungen der Ziffern, die von Rechtsbegriffen abhängen, sind Eingaben.

Zitate:
* **§ 8 Abs 1 Z 1 ASVG, Schlussteil:** „die unter lit. a, b und d genannten Personen jedoch nur, wenn und solange sie sich
  ständig im Inland aufhalten;“
* **§ 8 Abs 1a ASVG:** „Abs. 1 Z 2 lit. d, e und g ist nicht auf Personen in einem pensionsversicherungsfreien
  Dienstverhältnis (§ 308 Abs. 2) anzuwenden“
* **§ 8 Abs 1b ASVG:** „Abs. 1 Z 1 lit. g und Z 2 lit. k ist nicht auf Personen anzuwenden, deren Pflichtversicherung nach
  § 11 Abs. 3 lit. b weiter besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Die Verordnungsfassung des § 8 ist nach BGBl. I Nr. 14/2026 gelesen: § 8 Abs 1 Z 1 lit b ist aufgehoben, deshalb gibt es
  dafür keine Zeile.

## Nicht modelliert

@nicht-modelliert p9/t1/satz1: Verordnungsermächtigung
@nicht-modelliert p9/t1/satz2: Zustimmung des Hauptausschusses zur Verordnung
@nicht-modelliert p8/abs1/z3/s1: Anmerkung über die aufgehobene lit b
@nicht-modelliert p8/abs1/z3/s2: Anmerkung über die aufgehobene lit f

## Annahmen

* Antworten gelten ab dem 1. Jänner 2026 (Stand der gelesenen Fassung); davor `offen`. Für die Grenze nach § 5 Abs 2 (§ 7
  Z 4) gibt es Beträge für 2026 und 2027; ab 2028 `offen`.
* „Nur in den nachstehend angeführten Versicherungen“ gilt je Beschäftigung oder Tatbestand; mehrere Gruppen einer Person
  werden getrennt geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 ASVG | `asvg_selbstaendige_nur_unfall`, `asvg_kindererziehung_48_monate`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Teilversicherung7

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)
open AustrianLawLean.ASVG.Inland3 (Versicherung)
open AustrianLawLean.ASVG.Pflichtversicherung (grenze2026)

/-- Die Gruppen des § 7 Z 1 (Kranken- und Unfallversicherung).
    @key p7/z1/satz1, p7/z1/lita, p7/z1/litb, p7/z1/litc, p7/z1/litd, p7/z1/lite, p7/z1/s1, p7/z1/litg -/
inductive KrankenUnfallGruppe where
  | tabakwerke
  | staatsdruckerei
  | postProvision
  | bundesforsteForstarbeiter
  /-- Rechtsanwaltsanwärter und angestellte Rechtsanwälte, ohne Gesellschafter-Geschäftsführer einer RA-GmbH und ohne
      Rechtsanwälte (nicht Anwärter) in einer Versorgungseinrichtung nach § 50 Abs 4 RAO. -/
  | rechtsanwaltschaft (gesellschafterGeschaeftsfuehrer versorgungseinrichtung : Bool)
  | ziviltechnikerGeschaeftsfuehrer
  deriving DecidableEq, Repr

/-- Die Gruppen der Unfall- und Pensionsversicherung (§ 7 Z 2) und der Unfallversicherung (§ 7 Z 3).
    @key p7/z2/satz1, p7/z2/litb, p7/z2/litc, p7/z3/satz1, p7/z3/lita, p7/z3/s1, p7/z3/litc, p7/z3/s2 -/
inductive UnfallGruppe where
  /-- Z 2 lit b: Zwischenmeister (§ 5 Abs 1 Z 10). -/
  | zwischenmeister
  /-- Z 2 lit c: betriebliche Gesundheitseinrichtung (§ 5 Abs 1 Z 9). -/
  | betrieblicheGesundheitseinrichtung
  /-- Z 3 lit a: geringfügig Beschäftigte (§ 5 Abs 1 Z 2). -/
  | geringfuegig
  /-- Z 3 lit c: öffentliche Verwalter, die unmittelbar davor ausschließlich selbständig waren. -/
  | oeffentlicherVerwalter (vorherNurSelbstaendig : Bool)
  deriving DecidableEq, Repr

/-- Die Beschäftigungsverhältnisse des § 7 Z 4 (Pensionsversicherung, wenn das Entgelt die Grenze nach § 5 Abs 2
    übersteigt).
    @key p7/z4/satz1, p7/z4/lita, p7/z4/s1, p7/z4/litc/satz1, p7/z4/litc/litaa, p7/z4/litc/litbb, p7/z4/litc/litcc
    @key p7/z4/litd, p7/z4/lite, p7/z4/litf, p7/z4/litg, p7/z4/lith, p7/z4/liti, p7/z4/litj, p7/z4/litk, p7/z4/litl
    @key p7/z4/litm, p7/z4/litn, p7/z4/lito, p7/z4/litp -/
inductive PensionGruppe where
  /-- lit a: Vertragsbedienstete des Bundes; `begruendet`: Beginn des Dienstverhältnisses. -/
  | vertragsbedienstetBund (begruendet : Datum)
  /-- lit c: Bedienstete der Länder, Gemeindeverbände und Gemeinden; `begruendet`: Beginn (aa, cc); `wie136b`: öffentlich-
      rechtlich, aber nach Vertragsbediensteten-Vorschriften behandelt (bb). -/
  | landesGemeindeBedienstet (begruendet : Datum) (wie136b : Bool)
  | bvaebBedienstet
  | universitaet
  /-- lit f: öffentlich Bedienstete mit Krankenversicherung öffentlich Bediensteter oder gleichwertiger Fürsorge und ohne
      gleichwertige Anwartschaft auf Ruhe- und Versorgungsgenüsse (im Sinne des § 5 Abs 1 Z 3 lit b und des § 6);
      ausgenommen unkündbare Bedienstete der BVAEB und Mitglieder eines Landesverwaltungsgerichts nach § 5 Abs 1 Z 12.
      Gelesen als (Krankenschutz öffentlich Bediensteter oder gleichwertige Fürsorge) und keine Anwartschaft. -/
  | oeffentlichMitKrankenschutz (krankenschutz anwartschaft unkuendbarBvaeb lvwgMitgliedZ12 : Bool)
  | eisenbahn
  | schlafUndSpeisewagen
  | eisenbahnBeteiligung
  | oebbStichtag2003
  | knappschaftlich
  | knappschaftlichAbs4
  | pengg
  | wienerLinien
  | freiBkuvg
  | gsag
  deriving DecidableEq, Repr

/-- § 7 Z 1 bis 3: In welchen Versicherungen ist die Gruppe am Tag `tag` (ab 2026) teilversichert? `[]`: die Bedingung der
    Ziffer fehlt.
    @key p7/t1/satz1 -/
def zweigeKrankenUnfall (tag : Datum) (g : KrankenUnfallGruppe) : Option (List Versicherung) :=
  abStichtag ⟨2026, 1, 1⟩ tag
    (match g with
     | .rechtsanwaltschaft gesellschafter versorgung =>
         if gesellschafter || versorgung then [] else [.kranken, .unfall]
     | _ => [.kranken, .unfall])

/-- § 7 Z 2 und 3. -/
def zweigeUnfall (tag : Datum) : UnfallGruppe → Option (List Versicherung)
  | .zwischenmeister => abStichtag ⟨2026, 1, 1⟩ tag [.unfall, .pension]
  | .betrieblicheGesundheitseinrichtung => abStichtag ⟨2026, 1, 1⟩ tag [.unfall, .pension]
  | .geringfuegig => abStichtag ⟨2026, 1, 1⟩ tag [.unfall]
  | .oeffentlicherVerwalter v => abStichtag ⟨2026, 1, 1⟩ tag (if v then [.unfall] else [])

/-- § 7 Z 4: Pensionsversicherung, wenn das Entgelt im Kalendermonat die Grenze nach § 5 Abs 2 übersteigt. `entgelt` in
    Cent (Summe aus allen Beschäftigungen der lit a bis p). Ab 2028 ist die Grenze offen.
    @key p7/z4/satz1 -/
def zweigePension (tag : Datum) (g : PensionGruppe) (entgelt : Nat) : Option (List Versicherung) :=
  if tag.lt ⟨2026, 1, 1⟩ || !tag.lt ⟨2028, 1, 1⟩ then none
  else
    some
      (match g with
       | .vertragsbedienstetBund b => if Datum.lt ⟨1998, 12, 31⟩ b && decide (grenze2026 < entgelt) then [.pension] else []
       | .landesGemeindeBedienstet b wie136b =>
           if (Datum.lt ⟨2000, 12, 31⟩ b || wie136b) && decide (grenze2026 < entgelt) then [.pension] else []
       | .oeffentlichMitKrankenschutz schutz anwartschaft bvaeb lvwg =>
           if schutz && !anwartschaft && !bvaeb && !lvwg && decide (grenze2026 < entgelt) then [.pension] else []
       | _ => if grenze2026 < entgelt then [.pension] else [])

/-- § 7 Z 5: Lehrlinge mit Krankenversicherung öffentlich Bediensteter sind überdies pensionsversichert.
    @key p7/z5 -/
def lehrlingPension (tag : Datum) (oeffentlichKrankenversichert : Bool) : Option (List Versicherung) :=
  abStichtag ⟨2026, 1, 1⟩ tag (if oeffentlichKrankenversichert then [.pension] else [])

/-- § 8 Abs 1 Z 1: Die Gruppen der Krankenversicherung.
    @key p8/abs1/z1/satz1, p8/abs1/z1/lita/satz1, p8/abs1/z1/lita/litaa, p8/abs1/z1/lita/litbb, p8/abs1/z1/lita/litcc
    @key p8/abs1/z1/s1, p8/abs1/z1/litc, p8/abs1/z1/litd, p8/abs1/z1/lite, p8/abs1/z1/litf, p8/abs1/z1/litg
    @key p8/abs1/z1/lith -/
inductive KrankenGruppe where
  /-- lit a: Pensionisten; `ausgenommenBkuvg`: aa oder bb, `betrieblicheEinrichtung`: cc. -/
  | pensionist (ausgenommenBkuvg betrieblicheEinrichtung : Bool)
  /-- lit a: Bezieher von Übergangsgeld nach § 306; `pensionNichtAngefallen`: nach § 86 Abs 3 Z 2 letzter Satz,
      `versichertNachZ8`: nach § 4 Abs 1 Z 8 versichert. -/
  | uebergangsgeld (pensionNichtAngefallen versichertNachZ8 ausgenommenBkuvg betrieblicheEinrichtung : Bool)
  /-- lit c: Präsenz- oder Ausbildungsdienst, soweit nicht sonst krankenversichert. -/
  | wehrdienst (sonstKrankenversichert : Bool)
  /-- lit d: Rehabilitationsgeld, ohne B-KUVG-Versicherte. -/
  | rehabilitationsgeld (bkuvgPerson : Bool)
  /-- lit e: Ausbildungsdienst ab dem 13. Monat. -/
  | ausbildungsdienstAb13
  /-- lit f: Kinderbetreuungsgeld, ASVG-Träger zuständig. -/
  | kinderbetreuungsgeld (asvgTraeger : Bool)
  /-- lit g: Familienzeitbonus, ASVG-Träger zuständig, keine weiter bestehende Pflichtversicherung nach § 11 Abs 3 lit b
      (Abs 1b). -/
  | familienzeitbonus (asvgTraeger weiterNach11 : Bool)
  /-- lit h: Sonderwochengeld, ÖGK zuständig. -/
  | sonderwochengeld (oegkZustaendig : Bool)
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 1 mit Abs 1b: Ist die Person krankenversichert? `inland`: Aufenthalt ständig im Inland (für lit a, b und d).
    Die Versagung nach § 307b (Abs 3: die Versicherung nach lit a bleibt) ändert das Ergebnis nicht; die Bedingung des
    ständigen Aufenthalts im Inland gilt auch dann.
    @key p8/abs1/satz1, p8/abs1/z1/s2, p8/abs3 -/
def krankenVersichert (tag : Datum) (g : KrankenGruppe) (inland _versagung307b : Bool) : Option Bool :=
  abStichtag ⟨2026, 1, 1⟩ tag
    (match g with
     | .pensionist bkuvg betrieb => !bkuvg && !betrieb && inland
     | .uebergangsgeld nichtAngefallen z8 bkuvg betrieb => nichtAngefallen && !z8 && !bkuvg && !betrieb && inland
     | .wehrdienst sonst => !sonst
     | .rehabilitationsgeld bkuvg => !bkuvg && inland
     | .ausbildungsdienstAb13 => true
     | .kinderbetreuungsgeld traeger => traeger
     | .familienzeitbonus traeger weiter => traeger && !weiter
     | .sonderwochengeld oegk => oegk)

/-- § 8 Abs 1 Z 2: Die Gruppen der Pensionsversicherung.
    @key p8/abs1/z2/satz1, p8/abs1/z2/lita, p8/abs1/z2/litb, p8/abs1/z2/litc, p8/abs1/z2/litd/satz1
    @key p8/abs1/z2/litd/litaa, p8/abs1/z2/litd/litbb, p8/abs1/z2/litd/s1, p8/abs1/z2/lite, p8/abs1/z2/litf
    @key p8/abs1/z2/litg, p8/abs1/z2/lith, p8/abs1/z2/liti, p8/abs1/z2/litj, p8/abs1/z2/litk -/
inductive PensionsBezug where
  | wochengeld
  /-- lit b: Geldleistung nach AlVG, SUG, ÜHG, AMSG (oder ruhender Anspruch wie dort beschrieben), nicht bei § 4 Abs 1 Z 8. -/
  | arbeitslosenleistung (versichertNachZ8 : Bool)
  | krankengeld
  /-- lit d aa/bb: Präsenz- oder Ausbildungsdienst. -/
  | wehrdienst
  | zivildienst
  /-- lit f: Übergangsgeld, nicht bei § 4 Abs 1 Z 8. -/
  | uebergangsgeld (versichertNachZ8 : Bool)
  /-- lit g: Kindererziehung im Inland, `monatNachGeburt` ab 1, `mehrling`: Mehrlingsgeburt. -/
  | kindererziehung (monatNachGeburt : Nat) (mehrling tatsaechlichUeberwiegendImInland : Bool)
  | wissenschaftlicheMitarbeiter
  | fremdsprachenassistenz
  /-- lit j: aliquotes Pflegekarenzgeld bei Pflichtversicherung aus dem Dienstverhältnis. -/
  | pflegekarenzgeld (dienstverhaeltnisPvPflichtig : Bool)
  /-- lit k: Familienzeitbonus, keine weiter bestehende Pflichtversicherung nach § 11 Abs 3 lit b (Abs 1b). -/
  | familienzeitbonus (weiterNach11 : Bool)
  deriving DecidableEq, Repr

/-- § 8 Abs 1a: Ein pensionsversicherungsfreies Dienstverhältnis (§ 308 Abs 2), bei dem lit d, e und g nicht gelten. -/
structure PensionsfreiesDienstverhaeltnis where
  geburt : Datum
  aufnahme : Datum
  /-- Aufnahme nach § 136b BDG 1979. -/
  nach136b : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 1a Z 1 und 2.
    @key p8/abs1a/satz1, p8/abs1a/z1, p8/abs1a/z2 -/
def abs1aGreift (d : PensionsfreiesDienstverhaeltnis) : Bool :=
  (Datum.lt ⟨1954, 12, 31⟩ d.geburt && d.aufnahme.lt ⟨2005, 1, 1⟩) || Datum.lt ⟨2004, 12, 31⟩ d.aufnahme || d.nach136b

/-- § 8 Abs 1 Z 2 mit Abs 1a, 1b: Ist die Person pensionsversichert? `zuletztHier`: zuletzt nach dem ASVG pensionsversichert
    oder noch nie (lit d, e, g, k).
    @key p8/abs1a/satz1, p8/abs1b -/
def pensionsVersichert (tag : Datum) (b : PensionsBezug) (zuletztHier : Bool)
    (frei : Option PensionsfreiesDienstverhaeltnis) : Option Bool :=
  let ausgeschlossen := match frei with | some d => abs1aGreift d | none => false
  abStichtag ⟨2026, 1, 1⟩ tag
    (match b with
     | .wochengeld => true
     | .arbeitslosenleistung z8 => !z8
     | .krankengeld => true
     | .wehrdienst => zuletztHier && !ausgeschlossen
     | .zivildienst => zuletztHier && !ausgeschlossen
     | .uebergangsgeld z8 => !z8
     | .kindererziehung monat mehrling inland =>
         inland && zuletztHier && !ausgeschlossen && decide (1 ≤ monat) && decide (monat ≤ if mehrling then 60 else 48)
     | .wissenschaftlicheMitarbeiter => true
     | .fremdsprachenassistenz => true
     | .pflegekarenzgeld pv => pv
     | .familienzeitbonus weiter => zuletztHier && !weiter)

/-- § 8 Abs 1 Z 3: Die Gruppen der Unfallversicherung.
    @key p8/abs1/z3/satz1, p8/abs1/z3/lita/satz1, p8/abs1/z3/lita/strich1, p8/abs1/z3/lita/strich2, p8/abs1/z3/lita/strich3, p8/abs1/z3/lita/s1, p8/abs1/z3/litc, p8/abs1/z3/litd, p8/abs1/z3/lite, p8/abs1/z3/litg
    @key p8/abs1/z3/lith, p8/abs1/z3/liti, p8/abs1/z3/litj, p8/abs1/z3/litk, p8/abs1/z3/litl, p8/abs1/z3/litm -/
inductive UnfallTaetigkeit where
  /-- lit a: selbständig Erwerbstätige (Kammermitglied, GSVG-versichert, Gesellschafter wie dort beschrieben). -/
  | selbstaendig
  /-- lit c: Teilnehmer an Ausbildungslehrgängen; die Schulung im Rahmen eines Dienst- oder Lehrverhältnisses zählt nicht. -/
  | lehrgangsteilnehmer (imDienstOderLehrverhaeltnis : Bool)
  /-- lit c: Lehrende, Volontäre und Untergebrachte in Rehabilitationseinrichtungen (Abs 4: ohne Volontäre in einem
      EU-Mobilitätsprogramm). -/
  | lehrendeVolontaerRehab (volontaerEuProgramm : Bool)
  | ordenslandwirtschaft
  /-- lit e: Vertreter in den Verwaltungskörpern, ausgenommen die der BVAEB. -/
  | sozialversicherungsorgan (verwaltungskoerperBvaeb : Bool)
  | interessenvertretungsorgan (landesUnfallfuersorge : Bool)
  | schueler (berufsbildendSchonVersichert : Bool)
  | student
  | kommissionsmitglied (sonstUnfallversichert : Bool)
  | laienrichter
  /-- lit l: Kinder im letzten Jahr vor der Schulpflicht in einer institutionellen Betreuung. -/
  | kindergarten (letztesJahrVorSchulpflicht : Bool) (stundenProWoche : Nat)
  | beschaeftigungstherapie
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Ausnahmen der lit a. -/
structure SelbstaendigAusnahmen where
  /-- lit a: Zwischenmeister, deren Kammermitgliedschaft nur darauf beruht. -/
  zwischenmeisterNurDaher : Bool
  /-- lit c: Verpächter für die Dauer der Verpachtung oder angezeigtes Ruhen des Gewerbes. -/
  verpachtetOderRuhend : Bool
  /-- lit d: 15. Lebensjahr noch nicht vollendet. -/
  unter15 : Bool
  /-- lit e: aus derselben Tätigkeit schon unfallversichert (§ 4 Abs 1 Z 1 oder § 7 Z 3 lit a). -/
  schonUnfallversichert : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 3 mit Abs 2, 4 und 6: Ist die Tätigkeit unfallversichert?
    @key p8/abs2/satz1, p8/abs2/lita, p8/abs2/litc, p8/abs2/litd, p8/abs2/lite, p8/abs4, p8/abs6 -/
def unfallVersichert (tag : Datum) (t : UnfallTaetigkeit) (a : SelbstaendigAusnahmen) : Option Bool :=
  abStichtag ⟨2026, 1, 1⟩ tag
    (match t with
     | .selbstaendig => !a.zwischenmeisterNurDaher && !a.verpachtetOderRuhend && !a.unter15 && !a.schonUnfallversichert
     | .lehrgangsteilnehmer dienst => !dienst
     | .lehrendeVolontaerRehab eu => !eu
     | .sozialversicherungsorgan bvaeb => !bvaeb
     | .interessenvertretungsorgan fuersorge => !fuersorge
     | .schueler schon => !schon
     | .kommissionsmitglied sonst => !sonst
     | .kindergarten letztes stunden => letztes && decide (16 ≤ stunden)
     | _ => true)

/-- § 8 Abs 1 Z 4, 4a und 5.
    @key p8/abs1/z4, p8/abs1/z4a, p8/abs1/z5 -/
inductive SonstigeGruppe where
  | zivildienstleistende
  /-- Z 4a: Freiwilliges Integrationsjahr; `sonstKrankenversichert`: Krankenversicherung aus anderem Grund. -/
  | integrationsjahr (sonstKrankenversichert : Bool)
  | ueberbrueckungsgeld
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 4, 4a, 5: Die Versicherungen der Gruppe. -/
def zweigeSonstige (tag : Datum) : SonstigeGruppe → Option (List Versicherung)
  | .zivildienstleistende => abStichtag ⟨2026, 1, 1⟩ tag [.kranken, .unfall]
  | .integrationsjahr sonst => abStichtag ⟨2026, 1, 1⟩ tag (if sonst then [.unfall] else [.kranken, .unfall])
  | .ueberbrueckungsgeld => abStichtag ⟨2026, 1, 1⟩ tag [.kranken, .pension]

/-- Befund: Unselbstbeschäftigte Selbständige nach § 8 Abs 1 Z 3 lit a sind nur unfallversichert; wer unter 15 ist, gar nicht. -/
theorem asvg_selbstaendige_nur_unfall (z v s : Bool) :
    unfallVersichert ⟨2026, 6, 1⟩ .selbstaendig ⟨z, v, false, s⟩ = some (!z && !v && !s) ∧
    unfallVersichert ⟨2026, 6, 1⟩ .selbstaendig ⟨z, v, true, s⟩ = some false := by
  cases z <;> cases v <;> cases s <;> decide

/-- Befund: Die Versagung nach § 307b hebt die Bedingung des Aufenthalts im Inland nicht auf und ändert auch sonst
    nichts an der Antwort. -/
theorem asvg_versagung_307b_aendert_nichts (tag : Datum) (g : KrankenGruppe) (inland v : Bool) :
    krankenVersichert tag g inland v = krankenVersichert tag g inland false := rfl

/-- Befund (Frage ‚Pensionszeiten bei Kindererziehung‘): 48 Monate, bei Mehrlingen 60. -/
theorem asvg_kindererziehung_48_monate :
    pensionsVersichert ⟨2026, 6, 1⟩ (.kindererziehung 48 false true) true none = some true ∧
    pensionsVersichert ⟨2026, 6, 1⟩ (.kindererziehung 49 false true) true none = some false ∧
    pensionsVersichert ⟨2026, 6, 1⟩ (.kindererziehung 49 true true) true none = some true ∧
    pensionsVersichert ⟨2026, 6, 1⟩ (.kindererziehung 61 true true) true none = some false := by
  decide

/-- Befund: § 8 Abs 1a schließt Zeiten für pensionsfreie Dienstverhältnisse aus, außer bei früher Aufnahme und Geburt bis 1954. -/
theorem asvg_pensionsfrei_abs1a :
    abs1aGreift ⟨⟨1954, 12, 31⟩, ⟨2004, 12, 31⟩, false⟩ = false ∧
    abs1aGreift ⟨⟨1955, 1, 1⟩, ⟨2004, 12, 31⟩, false⟩ = true ∧
    abs1aGreift ⟨⟨1950, 1, 1⟩, ⟨2005, 1, 1⟩, false⟩ = true := by
  decide

/-- Beispiele (Nicht-Leerheit) zu allen Zeilen. -/
example :
    zweigeKrankenUnfall ⟨2026, 1, 1⟩ .tabakwerke = some [.kranken, .unfall] ∧
    zweigeKrankenUnfall ⟨2025, 12, 31⟩ .tabakwerke = none ∧
    zweigeKrankenUnfall ⟨2026, 1, 1⟩ (.rechtsanwaltschaft false false) = some [.kranken, .unfall] ∧
    zweigeKrankenUnfall ⟨2026, 1, 1⟩ (.rechtsanwaltschaft true false) = some [] ∧
    zweigeKrankenUnfall ⟨2026, 1, 1⟩ (.rechtsanwaltschaft false true) = some [] ∧
    zweigeUnfall ⟨2026, 1, 1⟩ .zwischenmeister = some [.unfall, .pension] ∧
    zweigeUnfall ⟨2026, 1, 1⟩ .betrieblicheGesundheitseinrichtung = some [.unfall, .pension] ∧
    zweigeUnfall ⟨2026, 1, 1⟩ .geringfuegig = some [.unfall] ∧
    zweigeUnfall ⟨2026, 1, 1⟩ (.oeffentlicherVerwalter false) = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ .eisenbahn 55111 = some [.pension] := by
  decide

example :
    zweigePension ⟨2026, 1, 1⟩ .eisenbahn 55110 = some [] ∧
    zweigePension ⟨2027, 12, 31⟩ .eisenbahn 55111 = some [.pension] ∧
    zweigePension ⟨2028, 1, 1⟩ .eisenbahn 55111 = none ∧
    zweigePension ⟨2025, 12, 31⟩ .eisenbahn 55111 = none ∧
    zweigePension ⟨2026, 1, 1⟩ (.oeffentlichMitKrankenschutz true false false false) 100000 = some [.pension] ∧
    zweigePension ⟨2026, 1, 1⟩ (.oeffentlichMitKrankenschutz true false true false) 100000 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.oeffentlichMitKrankenschutz true false false true) 100000 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.vertragsbedienstetBund ⟨1998, 12, 31⟩) 100000 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.vertragsbedienstetBund ⟨1999, 1, 1⟩) 100000 = some [.pension] ∧
    zweigePension ⟨2026, 1, 1⟩ (.vertragsbedienstetBund ⟨1999, 1, 1⟩) 55110 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.landesGemeindeBedienstet ⟨2000, 12, 31⟩ false) 100000 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.landesGemeindeBedienstet ⟨2001, 1, 1⟩ false) 100000 = some [.pension] ∧
    zweigePension ⟨2026, 1, 1⟩ (.landesGemeindeBedienstet ⟨1990, 1, 1⟩ true) 100000 = some [.pension] ∧
    zweigePension ⟨2026, 1, 1⟩ (.landesGemeindeBedienstet ⟨2001, 1, 1⟩ false) 55110 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.oeffentlichMitKrankenschutz true true false false) 100000 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.oeffentlichMitKrankenschutz false false false false) 100000 = some [] ∧
    zweigePension ⟨2026, 1, 1⟩ (.oeffentlichMitKrankenschutz true false false false) 55110 = some [] ∧
    lehrlingPension ⟨2026, 1, 1⟩ true = some [.pension] ∧
    lehrlingPension ⟨2026, 1, 1⟩ false = some [] := by
  decide

example :
    krankenVersichert ⟨2026, 1, 1⟩ (.pensionist false false) true false = some true ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.pensionist false false) false false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.pensionist false false) false true = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld true false false false) true false = some true ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld false false false false) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld true true false false) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld true false true false) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld true false false true) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld true false false false) false true = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.pensionist true false) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.pensionist false true) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.wehrdienst false) false false = some true ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.wehrdienst true) false false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.rehabilitationsgeld false) true false = some true ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.rehabilitationsgeld false) false false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ .ausbildungsdienstAb13 false false = some true := by
  decide

example :
    krankenVersichert ⟨2026, 1, 1⟩ (.kinderbetreuungsgeld false) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.familienzeitbonus true false) true false = some true ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.familienzeitbonus true true) true false = some false ∧
    krankenVersichert ⟨2026, 1, 1⟩ (.sonderwochengeld true) false false = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .wochengeld false none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.arbeitslosenleistung true) false none = some false ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .krankengeld false none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .wehrdienst true none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .wehrdienst false none = some false ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .zivildienst true (some ⟨⟨1990, 1, 1⟩, ⟨2010, 1, 1⟩, false⟩) = some false := by
  decide

example :
    pensionsVersichert ⟨2026, 1, 1⟩ (.uebergangsgeld false) false none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 1 false false) true none = some false ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 0 false true) true none = some false ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .wissenschaftlicheMitarbeiter false none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .fremdsprachenassistenz false none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.pflegekarenzgeld false) false none = some false ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.familienzeitbonus false) true none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.familienzeitbonus true) true none = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.lehrgangsteilnehmer true) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.lehrgangsteilnehmer false) ⟨false, false, false, false⟩ = some true ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.lehrendeVolontaerRehab true) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.lehrendeVolontaerRehab false) ⟨false, false, false, false⟩ = some true ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.sozialversicherungsorgan true) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.sozialversicherungsorgan false) ⟨false, false, false, false⟩ = some true := by
  decide

example :
    unfallVersichert ⟨2026, 1, 1⟩ (.interessenvertretungsorgan true) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.schueler true) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.kommissionsmitglied true) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.kindergarten true 16) ⟨false, false, false, false⟩ = some true ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.kindergarten true 15) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ (.kindergarten false 40) ⟨false, false, false, false⟩ = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ .laienrichter ⟨false, false, false, false⟩ = some true ∧
    zweigeSonstige ⟨2026, 1, 1⟩ .zivildienstleistende = some [.kranken, .unfall] ∧
    zweigeSonstige ⟨2026, 1, 1⟩ (.integrationsjahr true) = some [.unfall] ∧
    zweigeSonstige ⟨2026, 1, 1⟩ (.integrationsjahr false) = some [.kranken, .unfall] ∧
    zweigeSonstige ⟨2026, 1, 1⟩ .ueberbrueckungsgeld = some [.kranken, .pension] := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    zweigeUnfall ⟨2026, 1, 1⟩ .zwischenmeister = some [.unfall, .pension] ∧
    zweigeUnfall ⟨2025, 12, 31⟩ .zwischenmeister = none ∧
    zweigeUnfall ⟨2026, 1, 1⟩ .betrieblicheGesundheitseinrichtung = some [.unfall, .pension] ∧
    zweigeUnfall ⟨2025, 12, 31⟩ .betrieblicheGesundheitseinrichtung = none ∧
    zweigeUnfall ⟨2026, 1, 1⟩ .geringfuegig = some [.unfall] ∧
    zweigeUnfall ⟨2025, 12, 31⟩ .geringfuegig = none ∧
    zweigeUnfall ⟨2026, 1, 1⟩ (.oeffentlicherVerwalter true) = some [.unfall] ∧
    zweigeUnfall ⟨2025, 12, 31⟩ (.oeffentlicherVerwalter true) = none := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    lehrlingPension ⟨2026, 1, 1⟩ true = some [.pension] ∧
    lehrlingPension ⟨2025, 12, 31⟩ true = none ∧
    krankenVersichert ⟨2026, 1, 1⟩ .ausbildungsdienstAb13 true false = some true ∧
    krankenVersichert ⟨2025, 12, 31⟩ .ausbildungsdienstAb13 true false = none ∧
    krankenVersichert ⟨2027, 1, 1⟩ .ausbildungsdienstAb13 true false = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .wochengeld true none = some true ∧
    pensionsVersichert ⟨2025, 12, 31⟩ .wochengeld true none = none ∧
    pensionsVersichert ⟨2026, 1, 1⟩ .zivildienst false none = some false := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 1 false true) true none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 48 false true) true none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 49 false true) true none = some false ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 60 true true) true none = some true ∧
    pensionsVersichert ⟨2026, 1, 1⟩ (.kindererziehung 61 true true) true none = some false ∧
    unfallVersichert ⟨2026, 1, 1⟩ .laienrichter ⟨false, false, false, false⟩ = some true ∧
    unfallVersichert ⟨2025, 12, 31⟩ .laienrichter ⟨false, false, false, false⟩ = none ∧
    zweigeSonstige ⟨2026, 1, 1⟩ .zivildienstleistende = some [.kranken, .unfall] := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    zweigeSonstige ⟨2025, 12, 31⟩ .zivildienstleistende = none ∧
    zweigeSonstige ⟨2026, 1, 1⟩ (.integrationsjahr true) = some [.unfall] ∧
    zweigeSonstige ⟨2025, 12, 31⟩ (.integrationsjahr true) = none ∧
    zweigeSonstige ⟨2026, 1, 1⟩ .ueberbrueckungsgeld = some [.kranken, .pension] ∧
    zweigeSonstige ⟨2025, 12, 31⟩ .ueberbrueckungsgeld = none := by
  decide

end AustrianLawLean.ASVG.Teilversicherung7
