import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verfahren in Verwaltungssachen und Versicherungszuordnung (§§ 409 bis 416 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 409 (`NOR40151858`), § 410 (`NOR40151859`), § 411 (`NOR40151860`), § 412 (`NOR40151861`), § 412a (`NOR40211138`), § 412b (`NOR40211139`), § 412c (`NOR40218983`), § 412d (`NOR40211141`), § 412e (`NOR40196130`), § 413 (`NOR40211142`), § 414 (`NOR40167645`), § 415 (`NOR40151864`), § 416 (`NOR40151865`).

Zitate:
* **§ 410 Abs 1 Z 7 ASVG:** „wenn der Versicherte oder der Dienstgeber die Bescheiderteilung zur Feststellung der sich für ihn aus diesem Gesetz ergebenden Rechte und Pflichten verlangt“
* **§ 412c Abs 2 ASVG:** „so hat der Krankenversicherungsträger die Pflichtversicherung nach diesem Bundesgesetz mit Bescheid festzustellen.“
* **§ 412c Abs 5 ASVG:** „Die Bindungswirkung nach den Abs. 1 und 2 gilt nicht, wenn eine Änderung des für die Beurteilung der Pflichtversicherung maßgeblichen Sachverhaltes eingetreten ist.“
* **§ 414 Abs 1 ASVG:** „kann Beschwerde an das Bundesverwaltungsgericht erhoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz; § 409: 1 Treffer, § 410: 4, § 412: 1, § 413: 6, § 414: 1, alle gelesen; §§ 411, 412a bis 412e, 415, 416: 0 unter
der Norm; VwGH und VfGH nicht abgefragt).
* OGH RS0106849 (`ECLI:AT:OGH0002:1996:RS0106849`): Wer eine Mitteilung für unrichtig hält, verlangt den Bescheid nach § 410 Abs 1 Z 7.
* OGH RS0000211 (`ECLI:AT:OGH0002:1965:RS0000211`): Einwendungen gegen einen Rückstandsausweis können als Antrag nach § 410 Z 7 behandelt werden.
* Die Rechtssätze zu § 413 (RS0083755, RS0085609, RS0042015 und weitere) betreffen die frühere Zuständigkeit des Landeshauptmanns und werden nicht angewendet.

## Befunde

* **Im Zuordnungsverfahren bindet der rechtskräftige Bescheid der Krankenkasse (`asvg_zuordnung_bindend`):** Stellt sie gegen die Sozialversicherungsanstalt der Selbständigen die Versicherung nach dem ASVG mit Bescheid fest (Beschwerde möglich), bindet der rechtskräftige Bescheid die Behörden, solange sich der Sachverhalt nicht ändert; sind sich beide einig, ergeht kein Bescheid.

## Annahmen und Lesarten

* Die Entscheidungsfrist in Verwaltungssachen richtet sich nach dem AVG und dem VwGVG; § 360b schließt § 73 AVG nur in Leistungssachen aus. Gerechnet ist sie
  hier nicht.
* Aufschiebende Wirkung der Beschwerde regelt der Abschnitt nicht; § 413 Abs 2 sagt nur, dass Zahlungspflichten nicht gehemmt werden.
* Die vier Wochen des § 414 Abs 2 enden nach § 33 Abs 2 AVG am nächsten Werktag.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Geltung

Gerechnet ist die geltende Fassung. Laut RIS gilt: §§ 409 bis 412, 415, 416 seit 1. Jänner 2014, §§ 412a bis 412d und 413 seit 1. Jänner 2020 (§ 412c seit 1. Jänner 2021), § 412e seit 1. Juli 2017, § 414 seit 1. Jänner 2015. Frühere Fassungen sind nicht gelesen. `wirktKv`, `senatsantragRechtzeitig` und `giltAlsBeitragszeit` antworten vor dem Stand der Norm offen; die Funktionen ohne Datum rechnen die geltende Fassung.

Die Fristenunterbrechung 2020 (COVID-19) ist beim Senatsantrag nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10008147/p412/abs4/satz1: Übertragung der vorläufigen Durchführung und Leistungen durch den Bundesminister, ohne eigene Rechnung.
* @nicht-modelliert 10008147/p412/abs4/satz2: Bedachtnahme auf die voraussichtliche Höhe der vorläufigen Leistung.
* @nicht-modelliert 10008147/p412/abs5: sinngemäße Geltung für Sonderversicherungen, ohne neue Rechtsfolge.
* @nicht-modelliert 10008147/p412b/abs1/satz2: Inhalt der Verständigung.
* @nicht-modelliert 10008147/p412b/abs2: Zuständigkeit für die weiteren Ermittlungen.
* @nicht-modelliert 10008147/p412c/abs3: Begründungsinhalt des Bescheids.
* @nicht-modelliert 10008147/p412d/z2: Übermittlung der Unterlagen.
* @nicht-modelliert 10008147/p414/abs2/satz2: Besetzung des Senats.
* @nicht-modelliert 10008147/p414/abs3/satz1: Vorschlagsrechte für die Laienrichter.
* @nicht-modelliert 10008147/p414/abs3/satz2: Auswahl der Laienrichter bei Fragen zum BSVG.
* @nicht-modelliert 10008147/p414/abs3/satz3: Auswahl bei Dienstgebern der Landwirtschaftskammer.
* @nicht-modelliert 10008147/p414/abs3/satz4: Qualifikation der Laienrichter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 409 bis 416 ASVG, OGH RS0106849, RS0000211 | `asvg_zuordnung_bindend`, `asvg_bescheid_auf_verlangen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Verwaltungsverfahren410

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## §§ 409, 410 -/

/-- Was die Verwaltungssache betrifft. -/
inductive Sache409 where
  /-- Versicherungspflicht, Beginn und Ende von Voll- und bestimmten Teilversicherten (§§ 7 Z 1, Z 2, Z 3 lit a, 8 Abs 1 Z 4). -/
  | pflichtVersicherung
  /-- Beiträge für diese Versicherten; `kvHebtEin`: die Einhebung obliegt den Krankenversicherungsträgern. -/
  | beitraege (kvHebtEin : Bool)
  /-- Versicherungsberechtigung, Beginn und Ende von Selbstversicherten nach § 19a. -/
  | selbstversicherung19a
  /-- Sonstige Verwaltungssache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Welcher Träger behandelt die Sache. -/
inductive Traeger409 where
  | krankenversicherungstraeger
  | nachZustaendigkeit
  deriving DecidableEq, Repr

/-- § 409: Die Träger sind im Rahmen ihrer Zuständigkeit berufen; in den genannten Sachen die Krankenversicherungsträger (unbeschadet § 411).
    @key 10008147/p409/t1/satz1
    @key 10008147/p409/t1/satz2
    @key 10008147/p409/t1/satz3 -/
def zustaendig : Sache409 → Traeger409
  | .pflichtVersicherung | .selbstversicherung19a => .krankenversicherungstraeger
  | .beitraege k => if k then .krankenversicherungstraeger else .nachZustaendigkeit
  | .sonstige => .nachZustaendigkeit

/-- Anlässe des § 410 Abs 1 Z 1 bis 9, dazu die bloße Mitteilung ohne Verlangen. -/
inductive Anlass where
  /-- Z 1: Anmeldung oder Abmeldung abgelehnt oder mit anderem Tag durchgeführt. -/
  | anmeldungAbgelehnt
  /-- Z 2: Aufnahme oder Ausscheiden ohne ordnungsgemäße Meldung. -/
  | ohneMeldung
  /-- Z 3: Entgegennahme von Beiträgen abgelehnt. -/
  | beitraegeAbgelehnt
  /-- Z 4: Haftung nach § 67 ausgesprochen. -/
  | haftung67
  /-- Z 5: Beitragszuschlag nach § 113. -/
  | beitragszuschlag
  /-- Z 6: Zustimmung zur Übertragung eines Leistungsanspruchs (§ 98 Abs 2) ganz oder teilweise abgelehnt. -/
  | uebertragungAbgelehnt
  /-- Z 7: Versicherter oder Dienstgeber verlangt die Bescheiderteilung. -/
  | verlangt
  /-- Z 8: Versicherungspflicht nach § 4 Abs 4 entgegen einer bestehenden nach § 2 Abs 1 Z 4 GSVG. -/
  | doppelteTaetigkeit
  /-- Z 9: Teilgutschrift nach § 14 APG übertragen. -/
  | teilgutschrift
  /-- Keiner dieser Fälle. -/
  | ohneVerlangen
  deriving DecidableEq, Repr

/-- § 410 Abs 1: Ist ein Bescheid zu erlassen? In den Fällen der Z 1 bis 9, außer wenn das Bescheidrecht ausgeschlossen ist; ohne einen solchen Fall
    bleibt es nach dem allgemeinen Satz offen.
    @key 10008147/p410/abs1/satz1
    @key 10008147/p410/abs1/satz2
    @key 10008147/p410/abs1/z1
    @key 10008147/p410/abs1/z2
    @key 10008147/p410/abs1/z3
    @key 10008147/p410/abs1/z4
    @key 10008147/p410/abs1/z5
    @key 10008147/p410/abs1/z6
    @key 10008147/p410/abs1/z7
    @key 10008147/p410/abs1/z8
    @key 10008147/p410/abs1/z9 -/
def bescheidPflicht (a : Anlass) (bescheidrechtAusgeschlossen : Bool) : Wertung :=
  if bescheidrechtAusgeschlossen then nein else
  match a with
  | .ohneVerlangen => offen
  | _ => ja

/-! ## §§ 411 bis 412 -/

/-- Welche Versicherung ein Bescheid der Krankenversicherung betrifft. -/
inductive Betroffen where
  | unfall
  | pension
  | arbeitslos
  | nurKranken
  deriving DecidableEq, Repr

/-- § 411: Wer hat im Verfahren über einen Bescheid des Krankenversicherungsträgers Parteistellung? Der Träger der beteiligten Versicherung, bei der
    Arbeitslosenversicherung die Landesgeschäftsstelle; betrifft er nur die Krankenversicherung, nennt der Paragraph niemanden.
    @key 10008147/p411/t1 -/
def parteistellung : Betroffen → Option String
  | .unfall => some "Unfallversicherungsträger"
  | .pension => some "Pensionsversicherungsträger"
  | .arbeitslos => some "Landesgeschäftsstelle des Arbeitsmarktservice"
  | .nurKranken => none

/-- § 412 Abs 1: Entscheidet der Bundesminister? Auf Antrag eines Trägers, einer Partei oder eines Gerichts bei Zweifel oder Streit über
    Zugehörigkeit oder Zuständigkeit.
    @key 10008147/p412/abs1 -/
def ministerEntscheidet (antrag zweifelOderStreit : Bool) : Bool := antrag && zweifelOderStreit

/-- § 412 Abs 6: Einvernehmen mit dem Gesundheitsminister, wenn Kranken- oder Unfallversicherung berührt sind.
    @key 10008147/p412/abs6 -/
def einvernehmenNoetig (kranken unfall : Bool) : Bool := kranken || unfall

/-- § 412 Abs 2: Die rechtskräftige Entscheidung über die Zuständigkeit wirkt in der Krankenversicherung nur für künftig fällige Beiträge und
    künftig eintretende Versicherungsfälle. Offen bei Rechtskraft vor dem 1. Jänner 2014.
    @key 10008147/p412/abs2 -/
def wirktKv (rechtskraft faelligOderEingetreten : Datum) : Wertung :=
  if rechtskraft.lt ⟨2014, 1, 1⟩ then offen else ofBool (rechtskraft.lt faelligOderEingetreten)

/-- § 412 Abs 3: Im Leistungsverfahren wird über Zugehörigkeit oder Zuständigkeit nicht als Vorfrage entschieden; das Verfahren ist auszusetzen und
    die Einleitung beim Minister anzuregen. Gegen die Unterbrechung hat ein Rekurs keine aufschiebende Wirkung.
    @key 10008147/p412/abs3/satz1
    @key 10008147/p412/abs3/satz2
    @key 10008147/p412/abs3/satz3 -/
def aussetzenImLeistungsverfahren (leistungssache strittig : Bool) : Bool := leistungssache && strittig

/-- § 412 Abs 4 Satz 3: Bei anhängigem Gerichtsverfahren ist auch der Träger, dem die vorläufige Durchführung übertragen wurde, Beklagter.
    @key 10008147/p412/abs4/satz3 -/
def vorlaeufigerTraegerBeklagt (gerichtsverfahrenAnhaengig uebertragen : Bool) : Bool := gerichtsverfahrenAnhaengig && uebertragen

/-- § 412 Abs 4 Satz 4 und 5: Vorläufige Beiträge und Leistungen werden angerechnet; abgerechnet wird binnen drei Monaten nach Rechtskraft.
    @key 10008147/p412/abs4/satz4
    @key 10008147/p412/abs4/satz5 -/
def abrechnungBis (rechtskraft : Datum) : Datum := fristendeAvg33 (rechtskraft.plusMonate 3)

/-- Die Anrechnung: Was nach Abzug der vorläufigen Zahlung in Cent noch zu leisten ist. -/
def nachAnrechnung (endgueltigCent vorlaeufigCent : Nat) : Nat := endgueltigCent - vorlaeufigCent

/-! ## §§ 412a bis 412e: Versicherungszuordnung -/

/-- Womit das Zuordnungsverfahren beginnt. -/
inductive Einleitung where
  /-- § 412a Z 1: amtswegige Sachverhaltsfeststellung bei der Prüfung (§§ 412b, 412c). -/
  | pruefung (anlassFuerNeuzuordnung versichertNachGsvgOderBsvg : Bool)
  /-- Z 2: Anmeldung zur Pflichtversicherung nach den genannten Bestimmungen (§ 412d). -/
  | anmeldung
  /-- Z 3: Antrag der versicherten Person oder ihres Auftraggebers (§ 412e); `gsvgOderBsvg`: Pflichtversicherung nach § 2 GSVG oder § 2 Abs 1 Z 1 BSVG. -/
  | antrag (gsvgOderBsvg : Bool)
  deriving DecidableEq, Repr

/-- §§ 412a, 412b Abs 1, 412d Z 1 und 412e: Wird das Verfahren zur Zuordnung eingeleitet? Bei der Prüfung nur bei Anlass zu weiteren Erhebungen für eine
    nach GSVG oder BSVG versicherte Person; dann ist die Sozialversicherungsanstalt der Selbständigen zu verständigen.
    @key 10008147/p412a/t1/satz1
    @key 10008147/p412a/t1/satz2
    @key 10008147/p412a/z1
    @key 10008147/p412a/z2/satz1
    @key 10008147/p412a/z2/lita
    @key 10008147/p412a/z2/litb
    @key 10008147/p412a/z2/litc
    @key 10008147/p412a/z3
    @key 10008147/p412b/abs1/satz1
    @key 10008147/p412d/t1/satz1
    @key 10008147/p412d/z1
    @key 10008147/p412d/z3
    @key 10008147/p412e/t1/satz1
    @key 10008147/p412e/t1/satz2 -/
def eingeleitet : Einleitung → Bool
  | .pruefung a v => a && v
  | .anmeldung => true
  | .antrag g => g

/-- Das Ergebnis der Prüfungen nach § 412b. -/
inductive Ergebnis where
  /-- Krankenversicherungsträger und Dienstgeber bejahen die Pflichtversicherung nach dem ASVG. -/
  | asvgDienstgeber
  /-- Krankenversicherungsträger und Selbständigenanstalt bejahen dasselbe Gesetz. -/
  | einigTraeger
  /-- Die Kasse bejaht ASVG, die Selbständigenanstalt GSVG oder BSVG; `bescheidRechtskraeftig`: der Bescheid der Kasse ist rechtskräftig. -/
  | streit (bescheidRechtskraeftig : Bool)
  deriving DecidableEq, Repr

/-- § 412c Abs 1, 2 und 5: Sind die Träger (und das Finanzamt bzw die Behörden) an die Beurteilung gebunden? Bei Einigkeit ja, bei Streit erst mit
    Rechtskraft des Bescheides der Kasse; nie nach einer Änderung des maßgeblichen Sachverhalts.
    @key 10008147/p412c/abs1/satz1
    @key 10008147/p412c/abs1/z1
    @key 10008147/p412c/abs1/z2
    @key 10008147/p412c/abs1/s1
    @key 10008147/p412c/abs2/satz2
    @key 10008147/p412c/abs5 -/
def gebunden (e : Ergebnis) (sachverhaltGeaendert : Bool) : Bool :=
  !sachverhaltGeaendert &&
    (match e with
      | .asvgDienstgeber | .einigTraeger => true
      | .streit r => r)

/-- § 412c Abs 2 Satz 1: Im Streitfall stellt der Krankenversicherungsträger die Pflichtversicherung nach dem ASVG mit Bescheid fest.
    @key 10008147/p412c/abs2/satz1 -/
def bescheidDerKasseNoetig : Ergebnis → Bool
  | .streit _ => true
  | _ => false

/-- § 412c Abs 4: Wem ist der Bescheid zuzustellen?
    @key 10008147/p412c/abs4 -/
def zustellempfaenger : List String :=
  ["versicherte Person", "Dienstgeber", "Sozialversicherungsanstalt der Selbständigen", "Finanzamt"]

/-! ## §§ 413 bis 416: Rechtsschutz -/

/-- § 413 Abs 1: Über welchen Streit entscheidet die Bundesministerin? Zwischen Trägern in Verwaltungssachen, außer nach § 412 Abs 1, und zwischen Dachverband
    und Trägern.
    @key 10008147/p413/abs1 -/
def ministerinUeberStreit (beteiligtDachverband verwaltungssache zuordnungsstreit412 : Bool) : Bool :=
  beteiligtDachverband || (verwaltungssache && !zuordnungsstreit412)

/-- § 413 Abs 2: Zahlungsverpflichtungen werden durch das Verfahren nicht gehemmt.
    @key 10008147/p413/abs2 -/
def zahlungGehemmtDurch413 : Wertung := nein

/-- § 414 Abs 1: Kann gegen die Sache Beschwerde an das Bundesverwaltungsgericht erhoben werden? Gegen Bescheide und gegen die Verletzung der
    Entscheidungspflicht in Verwaltungssachen.
    @key 10008147/p414/abs1 -/
def beschwerdeBvwg (verwaltungssache bescheidOderEntscheidungspflicht : Bool) : Bool := verwaltungssache && bescheidOderEntscheidungspflicht

/-- § 414 Abs 2: Entscheidet das Bundesverwaltungsgericht durch einen Senat? In den Angelegenheiten des § 410 Abs 1 Z 1, 2 und 6 bis 9 (auch als
    Vorfrage), aber nur auf Antrag.
    @key 10008147/p414/abs2/satz1 -/
def senat (angelegenheitZ1Z2Oder6Bis9 antragEinerPartei : Bool) : Bool := angelegenheitZ1Z2Oder6Bis9 && antragEinerPartei

/-- § 414 Abs 2 Satz 3: Rechtzeitig mit Beschwerde oder Vorlageantrag, oder binnen vier Wochen ab Zustellung der Beschwerde. Offen bei einem Antrag
    vor dem 1. Jänner 2015.
    @key 10008147/p414/abs2/satz3 -/
def senatsantragRechtzeitig (mitBeschwerdeOderVorlageantrag : Bool) (zustellungBeschwerde : Option Datum) (antrag : Datum) : Wertung :=
  if antrag.lt ⟨2015, 1, 1⟩ then offen else
  if mitBeschwerdeOderVorlageantrag then ja else
  match zustellungBeschwerde with
  | none => offen
  | some z => ofBool (antrag.le (fristendeAvg33 (z.plusTage 28)))

/-- § 414 Abs 4: Sind Barauslagen nach § 76 AVG von der beschwerdeführenden Person zu tragen? Nur im Verfahren gegen Bescheide der
    Versicherungsträger: nicht in Sachen der Selbstversicherung nach §§ 18a und 18b und der Nachtschwerarbeit; sonst bleibt es beim AVG.
    @key 10008147/p414/abs4/satz1
    @key 10008147/p414/abs4/z1
    @key 10008147/p414/abs4/z2 -/
def barauslagenVonPartei (gegenBescheidEinesTraegers selbstversicherung18a18b nachtschwerarbeit : Bool) : Wertung :=
  if gegenBescheidEinesTraegers && (selbstversicherung18a18b || nachtschwerarbeit) then nein else offen

/-- Die Ressorts, in deren Wirkungsbereich die Angelegenheit fällt. -/
inductive Ressort where
  | sozial
  /-- Angelegenheit der Kranken- oder Unfallversicherung. -/
  | gesundheit
  | beide
  deriving DecidableEq, Repr

/-- § 415: Welcher Bundesminister kann Revision erheben? Gegen Entscheidungen über die Versicherungspflicht (außer § 11 Abs 2 Satz 1) oder die
    Berechtigung zur Weiter- oder Selbstversicherung; bei Kranken- oder Unfallversicherung der Gesundheitsminister, bei beiden Wirkungsbereichen der
    Sozialminister im Einvernehmen. `none` heißt nur, dass keine Ministerrevision nach § 415 besteht.
    @key 10008147/p415/t1/satz1
    @key 10008147/p415/t1/satz2
    @key 10008147/p415/t1/satz3 -/
def revisionMinister (versicherungspflichtOderBerechtigung fall11Abs2 : Bool) (r : Ressort) : Option String :=
  if versicherungspflichtOderBerechtigung && !fall11Abs2 then
    some (match r with
      | .sozial => "Sozialminister"
      | .gesundheit => "Gesundheitsminister"
      | .beide => "Sozialminister im Einvernehmen mit dem Gesundheitsminister")
  else none

/-- Worin ein Bescheid widerspricht (§ 416 Abs 1). -/
inductive Widersprochen where
  | versicherungspflicht
  | weiterOderSelbstversicherung
  | zugehoerigkeitOderZustaendigkeit
  | andere
  deriving DecidableEq, Repr

/-- § 416 Abs 1: Kann der Bescheid nach § 68 Abs 4 Z 4 AVG für nichtig erklärt werden? Bei Widerspruch zu den genannten Bestimmungen; das „kann“ ist
    Ermessen, ohne Anspruch.
    @key 10008147/p416/abs1/satz1
    @key 10008147/p416/abs1/satz2
    @key 10008147/p416/abs1/satz3 -/
def nichtigerklaerungMoeglich : Widersprochen → Wertung
  | .andere => offen
  | _ => ja

/-- § 416 Abs 2: Nach der Nichtigerklärung keine Nachzahlung und kein Rückersatz; Zeiten mit Beiträgen zur Pensionsversicherung bis zur Zustellung gelten
    als Beitragszeiten. Offen bei Zustellung vor dem 1. Jänner 2014.
    @key 10008147/p416/abs2/satz1
    @key 10008147/p416/abs2/satz2 -/
def giltAlsBeitragszeit (zeit zustellung : Datum) (pensionsbeitragGeleistet : Bool) : Wertung :=
  if zustellung.lt ⟨2014, 1, 1⟩ then offen else ofBool (pensionsbeitragGeleistet && zeit.le zustellung)

/-! ## Sätze -/

/-- Die Kasse entscheidet im Streit mit der Anstalt der Selbständigen; bindend erst mit Rechtskraft, nicht nach Änderung des Sachverhalts. -/
theorem asvg_zuordnung_bindend :
    bescheidDerKasseNoetig (.streit false) = true ∧ gebunden (.streit false) false = false ∧ gebunden (.streit true) false = true ∧
    gebunden (.streit true) true = false ∧ gebunden .asvgDienstgeber false = true ∧ gebunden .einigTraeger false = true ∧
    gebunden .einigTraeger true = false ∧ bescheidDerKasseNoetig .einigTraeger = false ∧ bescheidDerKasseNoetig .asvgDienstgeber = false := by
  decide

/-- Wer den Bescheid verlangt, bekommt ihn; ohne Anlass bleibt es offen, ein Ausschluss des Bescheidrechts geht vor. -/
theorem asvg_bescheid_auf_verlangen :
    bescheidPflicht .verlangt false = ja ∧ bescheidPflicht .haftung67 false = ja ∧ bescheidPflicht .ohneVerlangen false = offen ∧
    bescheidPflicht .verlangt true = nein ∧ zustaendig .pflichtVersicherung = .krankenversicherungstraeger ∧
    zustaendig .selbstversicherung19a = .krankenversicherungstraeger ∧ zustaendig (.beitraege true) = .krankenversicherungstraeger ∧
    zustaendig (.beitraege false) = .nachZustaendigkeit ∧ zustaendig .sonstige = .nachZustaendigkeit := by decide

theorem asvg_zuordnung_einleitung :
    eingeleitet (.pruefung true true) = true ∧ eingeleitet (.pruefung true false) = false ∧ eingeleitet (.pruefung false true) = false ∧
    eingeleitet .anmeldung = true ∧ eingeleitet (.antrag true) = true ∧ eingeleitet (.antrag false) = false ∧
    zustellempfaenger.length = 4 := by decide

theorem asvg_zustaendigkeitsstreit :
    ministerEntscheidet true true = true ∧ ministerEntscheidet true false = false ∧ ministerEntscheidet false true = false ∧
    parteistellung .unfall = some "Unfallversicherungsträger" ∧ parteistellung .pension = some "Pensionsversicherungsträger" ∧
    parteistellung .arbeitslos = some "Landesgeschäftsstelle des Arbeitsmarktservice" ∧ parteistellung .nurKranken = none ∧
    einvernehmenNoetig true false = true ∧ einvernehmenNoetig false true = true ∧ einvernehmenNoetig false false = false ∧
    wirktKv ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = ja ∧ wirktKv ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = nein ∧
    wirktKv ⟨2013, 12, 31⟩ ⟨2027, 3, 1⟩ = offen ∧ wirktKv ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = ja ∧
    aussetzenImLeistungsverfahren true true = true ∧ aussetzenImLeistungsverfahren true false = false ∧
    aussetzenImLeistungsverfahren false true = false ∧ vorlaeufigerTraegerBeklagt true true = true ∧
    vorlaeufigerTraegerBeklagt false true = false ∧ vorlaeufigerTraegerBeklagt true false = false ∧
    abrechnungBis ⟨2027, 3, 1⟩ = ⟨2027, 6, 1⟩ ∧ nachAnrechnung 100000 30000 = 70000 := by decide +kernel

theorem asvg_rechtsschutz_verwaltung :
    ministerinUeberStreit true false false = true ∧ ministerinUeberStreit false true false = true ∧
    ministerinUeberStreit false true true = false ∧ ministerinUeberStreit false false false = false ∧ zahlungGehemmtDurch413 = nein ∧
    beschwerdeBvwg true true = true ∧ beschwerdeBvwg false true = false ∧ beschwerdeBvwg true false = false ∧ senat true true = true ∧
    senat true false = false ∧ senat false true = false ∧ senatsantragRechtzeitig true none ⟨2027, 3, 1⟩ = ja ∧
    senatsantragRechtzeitig false none ⟨2027, 3, 1⟩ = offen ∧ senatsantragRechtzeitig true none ⟨2014, 12, 31⟩ = offen ∧
    senatsantragRechtzeitig true none ⟨2015, 1, 1⟩ = ja ∧
    senatsantragRechtzeitig false (some ⟨2027, 3, 1⟩) ⟨2027, 3, 30⟩ = ja ∧
    senatsantragRechtzeitig false (some ⟨2027, 3, 1⟩) ⟨2027, 3, 31⟩ = nein ∧
    senatsantragRechtzeitig false (some ⟨2027, 4, 1⟩) ⟨2027, 4, 29⟩ = ja ∧
    senatsantragRechtzeitig false (some ⟨2027, 4, 1⟩) ⟨2027, 4, 30⟩ = nein ∧
    barauslagenVonPartei true true false = nein ∧ barauslagenVonPartei true false true = nein ∧ barauslagenVonPartei true false false = offen ∧
    barauslagenVonPartei false true true = offen ∧
    revisionMinister true false .gesundheit = some "Gesundheitsminister" ∧ revisionMinister true false .sozial = some "Sozialminister" ∧
    revisionMinister true false .beide = some "Sozialminister im Einvernehmen mit dem Gesundheitsminister" ∧
    revisionMinister true true .gesundheit = none ∧ revisionMinister false false .gesundheit = none ∧ nichtigerklaerungMoeglich .versicherungspflicht = ja ∧
    nichtigerklaerungMoeglich .weiterOderSelbstversicherung = ja ∧ nichtigerklaerungMoeglich .zugehoerigkeitOderZustaendigkeit = ja ∧
    nichtigerklaerungMoeglich .andere = offen ∧ giltAlsBeitragszeit ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ true = ja ∧
    giltAlsBeitragszeit ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ true = nein ∧ giltAlsBeitragszeit ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false = nein ∧
    giltAlsBeitragszeit ⟨2013, 1, 1⟩ ⟨2013, 12, 31⟩ true = offen ∧ giltAlsBeitragszeit ⟨2013, 1, 1⟩ ⟨2014, 1, 1⟩ true = ja := by
  decide +kernel

end AustrianLawLean.ASVG.Verwaltungsverfahren410
