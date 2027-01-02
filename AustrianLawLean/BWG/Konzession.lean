import AustrianLawLean.BWG.Ausnahmen
import AustrianLawLean.BWG.Kreditinstitut

/-!
# Wann braucht man eine Bankkonzession, und was gehört in den Antrag (§ 4 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 4 (`NOR40281342`).

Zitate:
* **§ 4 Abs 1:** „Der Betrieb der in § 1 Abs. 1 genannten Geschäfte bedarf der Konzession der Finanzmarktaufsichtsbehörde (FMA).
  Sofern der Betrieb dieser Geschäfte durch eine Konzession gemäß § 3 WAG 2018 abgedeckt wird, ist die Erteilung einer
  Konzession gemäß dem ersten Satz jedoch nicht zulässig, es sei denn, das Unternehmen erfüllt die Voraussetzungen gemäß
  Art. 4 Abs. 1 Nr. 1 Buchstabe b der Verordnung (EU) Nr. 575/2013.“
* **§ 4 Abs 2:** „Die Konzession ist bei sonstiger Nichtigkeit schriftlich zu erteilen; […]“.

Nicht wörtlich zitiert: Nach § 103 Z 5 (Übergang zu § 4 Abs 1) braucht keine Konzession, wer beim Inkrafttreten des Gesetzes nach
den früheren Bestimmungen Bankgeschäfte betreiben durfte, soweit die Berechtigung reicht.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** Kein Übergangsrecht zu § 4 durch BGBl. I Nr. 93/2026 (§ 107 Abs 123): Die neuen Abs 1 bis 1d und 5a
gelten seit 30. Oktober 2026.

## Rechtsprechung

OGH RS0121132 (6Ob110/06d): »Ob ein (grenzüberschreitendes) Bankgeschäft eines ausländischen Kreditinstituts in Österreich vorliegt, ist anhand von Anknüpfungskriterien im Einzelfall zu beurteilen.« Deshalb ist der Inlandsbezug hier eine Wertung.

VwGH 2014/02/0012 (ECLI:AT:VWGH:2014:2014020012.X02) zu Abs 7: Anlass ist gegeben, wenn jemand solche Bankgeschäfte anbietet, betreibt oder zu betreiben beabsichtigt, keine Konzession hat und die Information erforderlich ist. VwGH 2014/02/0004
(ECLI:AT:VWGH:2014:2014020004.X01): Das Einlagengeschäft ohne Konzession ist ein Dauerdelikt. VwGH 2008/17/0034
(ECLI:AT:VWGH:2008:2008170034.X07): Aus dem Schweigen der Behörde auf eine Anfrage folgt nicht, dass die Tätigkeit ohne Konzession zulässig ist.

Abgefragt: Justiz „BWG §4“ (1 Treffer), VwGH „BWG §4“ (13 Treffer, alle gelesen), VfGH „BWG §4“ (1 Treffer: G 224/2021 zum
Ausschluss der Amtshaftung im FMABG, nicht zum Inhalt des § 4, nicht übernommen). Die übrigen VwGH-Treffer betreffen
Unkenntnis des Gesetzes (§ 5 Abs 2 VStG), Vorlagefragen zu Vorsorgekassen, Genussrechte und Parteifähigkeit im Konzessionsverfahren
nach dem WAG 1997 und sind nicht übernommen.

## Spannungen

### Förder-Kreditinstitute: Ist eine Konzession erforderlich?

**Art:** Wortlaut

**Wortlaut:** § 3 Abs 1 Z 11 lit b zählt auf, welche Bestimmungen auf diese Kreditinstitute Anwendung finden, darunter § 5
  Abs 1 (Voraussetzungen der Konzession), nicht aber § 4 (Konzessionspflicht).
**Rechtsprechung:** Keine gefunden.

**Modell:** `konzessionErforderlich` ergibt für diesen Fall `offen`.

## Befunde

* Wer in Österreich Bankgeschäfte als Unternehmen aus einem anderen EWR-Staat über den EU-Pass erbringt, braucht keine
  österreichische Konzession (`bwg_konzession_wege`).

**Annahmen:** Die Reihenfolge der Wege ist ohne Bedeutung für das Ergebnis „nicht erforderlich“; die Ergebnisse nennen den Grund.

## Nicht modelliert

* @nicht-modelliert p4/abs1a/s1/satz2: Feststellung der FMA aus den Meldungen nach § 112 Abs 3 WAG 2018 samt Unterrichtung; Behördenverfahren.
* @nicht-modelliert p4/abs1a/s1/satz3: Verfahren ab dem Tag der Unterrichtung eingeleitet; Behördenverfahren.
* @nicht-modelliert p4/abs1b/satz2: Unterrichtung der EBA über den Antrag.
* @nicht-modelliert p4/abs1d/satz1: Mitteilung der Entscheidung an Antragsteller und EBA, Begründung bei Abweichung.
* @nicht-modelliert p4/abs1c/z1: Abwägung der FMA beim Antrag auf Ausnahme (Ermessen).
* @nicht-modelliert p4/abs1c/z2: wie z1.
* @nicht-modelliert p4/abs1c/z3: wie z1.
* @nicht-modelliert p4/abs1c/satz1: Einleitung der Abwägungselemente.
* @nicht-modelliert p4/abs1d/satz2: Überprüfung der Ausnahme alle drei Jahre, Behördenpflicht.
* @nicht-modelliert p4/abs5/s1: Stellungnahme der anderen Behörde, „gegebenenfalls“, Behördenkooperation.
* @nicht-modelliert p4/abs5a: Abstimmung mit der konsolidierenden Aufsichtsbehörde.
* @nicht-modelliert p4/abs7/satz2: Die Veröffentlichungswege dürfen kumuliert werden, ohne weitere Folge.
* @nicht-modelliert p4/abs7/satz3: Angaben in der Veröffentlichung, Datenschutz.
* @nicht-modelliert p4/abs7/satz5: Bekanntmachung der Einleitung des Überprüfungsverfahrens.
* @nicht-modelliert p4/abs8: Auskunft der FMA und Datenbank zum Konzessionsumfang (Informationsrecht, abfragbar über das Internet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 BWG: Konzessionspflicht mit allen Wegen, Wertpapierfirmen, Antragsunterlagen, Anhörungen, Warnung | `bwg_konzession_wege`, `bwg_wag_und_bankkonzession`, `bwg_unterlagen_bedingt`

namespace AustrianLawLean.BWG.Konzession

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Bankgeschaefte Kreditinstitut

/-- Worauf jemand sonst gestützt Bankgeschäfte in Österreich betreiben kann. -/
inductive Weg where
  /-- Inländisches Unternehmen oder Drittlandsunternehmen ohne besondere Berechtigung. -/
  | keiner
  /-- CRR-Kreditinstitut eines Mitgliedstaats, Zulassung deckt die Tätigkeit: Zweigstelle oder Dienstleistung nach § 9. -/
  | euPass
  /-- CRR-Finanzinstitut eines Mitgliedstaats nach §§ 11, 13 (Voraussetzungen dort). -/
  | finanzinstitutPass
  /-- Bestandsberechtigung nach § 103 Z 5. -/
  | bestand103
  /-- Besondere bundesgesetzliche Regelung. -/
  | besonderesBundesgesetz
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung, ob eine Konzession nach § 4 Abs 1 nötig ist. -/
inductive Erforderlich where
  /-- Kein Bankgeschäft (nicht im Katalog, ausgenommener Vorgang oder nicht gewerblich). -/
  | keinBankgeschaeft
  /-- Durch § 3 ausgenommen. -/
  | ausgenommen
  /-- Durch den Weg (EU-Pass, Bestand, Bundesgesetz) ohne österreichische Konzession zulässig, soweit dessen Voraussetzungen vorliegen. -/
  | andererWeg (w : Weg)
  /-- Konzession der FMA erforderlich. -/
  | konzessionNoetig
  /-- Das Gesetz lässt es offen (Förder-Kreditinstitute). -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 1 mit §§ 1, 3, 9 und 103 Z 5: Braucht der Vorgang eine österreichische Konzession? `ausnahme` ist das Ergebnis des
    § 3 für gerade diesen Betrieb.
    * @key p4/abs1/satz1 -/
def konzessionErforderlich (bankgeschaeft : Bool) (ausnahme : Ausnahmen.Umfang) (weg : Weg) : Erforderlich :=
  if !bankgeschaeft then .keinBankgeschaeft
  else match ausnahme with
    | .ganz => .ausgenommen
    | .ganzAusserUebertrageneAufgaben => .ausgenommen
    | .insoweitEigentuemlich => .ausgenommen
    | .insoweitMitGegenausnahmen => .ausgenommen
    | .teilweise .foerderdarlehen => .ausgenommen
    | .teilweise .foerderKreditinstitut => .offen
    | .teilweise .oekbAusfuhr => wegErgebnis weg
    | .teilweise .wechselstube => wegErgebnis weg
    | .teilweise .kstgInstitut => wegErgebnis weg
    | .teilweise .bankartigeNebendienstleistung => wegErgebnis weg
    | .teilweise .liquiditaet => wegErgebnis weg
    | .teilweise .liquiditaetUndVerschuldung => wegErgebnis weg
    | .teilweise .ohneCrrGleichstellungUndPuffer => wegErgebnis weg
    | .teilweise .notarielleTreuhand => wegErgebnis weg
    | .teilweise .immobilienfonds => wegErgebnis weg
    | .teilweise .vorsorgekasse => wegErgebnis weg
    | .keine => wegErgebnis weg
where
  /-- Ohne Ausnahme entscheidet der Weg. -/
  wegErgebnis : Weg → Erforderlich
    | .keiner => .konzessionNoetig
    | .euPass => .andererWeg .euPass
    | .finanzinstitutPass => .andererWeg .finanzinstitutPass
    | .bestand103 => .andererWeg .bestand103
    | .besonderesBundesgesetz => .andererWeg .besonderesBundesgesetz

/-- **Alle Wege:** Nur wer weder ausgenommen ist noch einen anderen Weg hat, braucht die Konzession; der EU-Pass, die
    Bestandsberechtigung und Bundesgesetze tragen ohne sie; Teilausnahmen wie die des Wechselstubengeschäfts befreien nicht. -/
theorem bwg_konzession_wege :
    konzessionErforderlich true .keine .keiner = .konzessionNoetig ∧
    konzessionErforderlich true .keine .euPass = .andererWeg .euPass ∧
    konzessionErforderlich true .keine .bestand103 = .andererWeg .bestand103 ∧
    konzessionErforderlich true .keine .besonderesBundesgesetz = .andererWeg .besonderesBundesgesetz ∧
    konzessionErforderlich true .keine .finanzinstitutPass = .andererWeg .finanzinstitutPass ∧
    konzessionErforderlich false .keine .keiner = .keinBankgeschaeft ∧
    konzessionErforderlich true (.teilweise .wechselstube) .keiner = .konzessionNoetig ∧
    konzessionErforderlich true (.teilweise .foerderKreditinstitut) .keiner = .offen ∧
    konzessionErforderlich true (.teilweise .foerderdarlehen) .keiner = .ausgenommen ∧
    konzessionErforderlich true .ganz .keiner = .ausgenommen := by
  decide

/-- § 4 Abs 1 Satz 2: Ist eine Bankkonzession neben einer Konzession nach § 3 WAG 2018 zulässig? Sind die Geschäfte durch die
    WAG-Konzession abgedeckt, nein, außer das Unternehmen erfüllt Art 4 Abs 1 Nr 1 lit b CRR.
    * @key p4/abs1/satz2 -/
def bankkonzessionZulaessig (durchWagAbgedeckt grosseWertpapierfirmaNachLitB : Bool) : Bool :=
  !durchWagAbgedeckt || grosseWertpapierfirmaNachLitB

/-- **WAG schließt aus:** Nur große Wertpapierfirmen dürfen trotz WAG-Abdeckung eine Bankkonzession bekommen. -/
theorem bwg_wag_und_bankkonzession :
    bankkonzessionZulaessig true false = false ∧ bankkonzessionZulaessig true true = true ∧
    bankkonzessionZulaessig false false = true := by
  decide

/-- § 4 Abs 1a Schlussteil: Eine große Wertpapierfirma mit WAG-Konzession darf beim Überschreiten der Grenze ihre
    Wertpapiergeschäfte fortsetzen, bis die FMA über den Antrag rechtskräftig entschieden hat.
    * @key p4/abs1a/s1/satz1 -/
def wertpapiergeschaefteFortsetzen (warWagKonzessioniert rechtskraeftigEntschieden : Bool) : Bool :=
  warWagKonzessioniert && !rechtskraeftigEntschieden

/-- § 4 Abs 1b: Die FMA **kann** auf Antrag ein Unternehmen nach Art 4 Abs 1 Nr 1 lit b CRR von der Bankkonzession
    ausnehmen; ohne Antrag oder ohne die Eigenschaft nicht.
    * @key p4/abs1b/satz1 -/
def ausnahmeMoeglich (antrag erfuelltLitB : Bool) : Bool := antrag && erfuelltLitB

/-- **Wertpapierfirmen:** Fortsetzen nur mit WAG-Konzession und nur bis zur Entscheidung; Ausnahme nur auf Antrag. -/
theorem bwg_wertpapierfirma_uebergang :
    wertpapiergeschaefteFortsetzen true false = true ∧ wertpapiergeschaefteFortsetzen true true = false ∧
    wertpapiergeschaefteFortsetzen false false = false ∧ ausnahmeMoeglich true true = true ∧
    ausnahmeMoeglich false true = false ∧ ausnahmeMoeglich true false = false := by
  decide

/-- § 4 Abs 2: Ist die Konzession nichtig? Ja, wenn sie nicht schriftlich erteilt ist. Bedingungen, Auflagen und die
    Beschränkung auf einzelne Geschäfte oder Teile davon stehen im Bescheid und sind hier nicht gerechnet.
    * @key p4/abs2 -/
def konzessionNichtig (schriftlich : Bool) : Bool := !schriftlich

/-- **Schriftform:** mündlich erteilt ist nichtig. -/
theorem bwg_konzession_schriftlich :
    konzessionNichtig false = true ∧ konzessionNichtig true = false := by
  decide

/-! ## Antragsunterlagen -/

/-- Die Unterlagen nach § 4 Abs 3, je `true`, wenn beigeschlossen. -/
structure Antragsunterlagen where
  /-- Z 1: Sitz und Rechtsform. -/
  sitzUndRechtsform : Bool
  /-- Z 2: Satzung. -/
  satzung : Bool
  /-- Z 3: Geschäftsplan mit Art der Geschäfte, Aufbau, Strategien und Verfahren. -/
  geschaeftsplan : Bool
  /-- Z 3 lit a: Budgetrechnung für drei Jahre. -/
  budget : Bool
  /-- Z 3 lit b: Prognose der gedeckten Einlagen für drei Jahre. -/
  einlagenprognose : Bool
  /-- Z 4: Höhe des verfügbaren Anfangskapitals. -/
  anfangskapital : Bool
  /-- Z 5: Identität und Beteiligungen der qualifiziert Beteiligten mit Zuverlässigkeitsangaben. -/
  qualifizierteEigentuemer : Bool
  /-- Z 5a: die zwanzig größten Aktionäre oder Gesellschafter. -/
  zwanzigGroesste : Bool
  /-- Z 6: Namen und Qualifikation der vorgesehenen Geschäftsleiter. -/
  geschaeftsleiter : Bool
  /-- Z 7: Identität und Adresse der Agenten beim Finanztransfer. -/
  agenten : Bool
  deriving DecidableEq, Repr

/-- Alles beigeschlossen. -/
def musterUnterlagen : Antragsunterlagen := ⟨true, true, true, true, true, true, true, true, true, true⟩

/-- § 4 Abs 3: Sind die Unterlagen vollständig? Z 3 lit b nur bei Einlagengeschäft, Z 5 bei qualifizierten Beteiligungen,
    sonst Z 5a; Z 7 nur, wenn beim Finanztransfer Agenten eingesetzt werden.
    * @key p4/abs3/satz1
    * @key p4/abs3/z1
    * @key p4/abs3/z2
    * @key p4/abs3/z3/satz1
    * @key p4/abs3/z3/lita
    * @key p4/abs3/z3/litb
    * @key p4/abs3/z3/s1
    * @key p4/abs3/z4
    * @key p4/abs3/z5
    * @key p4/abs3/z5a
    * @key p4/abs3/z6
    * @key p4/abs3/z7 -/
def unterlagenVollstaendig (u : Antragsunterlagen) (einlagen qualifiziertBeteiligte agentenEingesetzt : Bool) : Bool :=
  u.sitzUndRechtsform && u.satzung && u.geschaeftsplan && u.budget && (!einlagen || u.einlagenprognose) &&
  u.anfangskapital && (if qualifiziertBeteiligte then u.qualifizierteEigentuemer else u.zwanzigGroesste) &&
  u.geschaeftsleiter && (!agentenEingesetzt || u.agenten)

/-- **Bedingte Unterlagen:** Einlagenprognose nur bei Einlagen, die größten Aktionäre nur ohne qualifizierte Beteiligte,
    Agentenliste nur bei Agenten. -/
theorem bwg_unterlagen_bedingt :
    unterlagenVollstaendig { musterUnterlagen with einlagenprognose := false } true true true = false ∧
    unterlagenVollstaendig { musterUnterlagen with einlagenprognose := false } false true true = true ∧
    unterlagenVollstaendig { musterUnterlagen with zwanzigGroesste := false } true true false = true ∧
    unterlagenVollstaendig { musterUnterlagen with zwanzigGroesste := false } true false false = false ∧
    unterlagenVollstaendig { musterUnterlagen with qualifizierteEigentuemer := false } true false false = true ∧
    unterlagenVollstaendig { musterUnterlagen with agenten := false } true true false = true ∧
    unterlagenVollstaendig { musterUnterlagen with agenten := false } true true true = false ∧
    unterlagenVollstaendig { musterUnterlagen with budget := false } false true false = false := by
  decide

/-- Die zusätzlichen Unterlagen des ausländischen Kreditinstituts für die Zweigstelle (§ 4 Abs 4). -/
structure Zweigstellenunterlagen where
  /-- Z 1: die letzten drei Jahresabschlüsse. -/
  jahresabschluesse : Bool
  /-- Z 2: betriebene Geschäfte und Standorte. -/
  geschaefteUndStandorte : Bool
  /-- Z 3: Anfangsdotation in Euro. -/
  anfangsdotation : Bool
  /-- Z 4: Entscheidungsbefugnisse der Zweigstellenleitung. -/
  entscheidungsbefugnisse : Bool
  /-- Z 5: Erklärung der Heimataufsicht ohne Bedenken. -/
  erklaerungAufsicht : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 4: zusätzlich zu Abs 3 Z 1 bis 3, 5 und 6. Zu Z 3 gehören die Budgetrechnung (lit a) und, wenn der Antrag Einlagen
    umfasst, die Einlagenprognose (lit b).
    * @key p4/abs4/satz1
    * @key p4/abs4/z1
    * @key p4/abs4/z2
    * @key p4/abs4/z3
    * @key p4/abs4/z4
    * @key p4/abs4/z5 -/
def zweigstelleVollstaendig (u : Antragsunterlagen) (z : Zweigstellenunterlagen) (einlagen qualifiziertBeteiligte : Bool) : Bool :=
  u.sitzUndRechtsform && u.satzung && u.geschaeftsplan && u.budget && (!einlagen || u.einlagenprognose) &&
  (if qualifiziertBeteiligte then u.qualifizierteEigentuemer else true) &&
  u.geschaeftsleiter && z.jahresabschluesse && z.geschaefteUndStandorte && z.anfangsdotation && z.entscheidungsbefugnisse &&
  z.erklaerungAufsicht

/-- **Zweigstelle:** Ohne Erklärung der Heimataufsicht oder ohne Budgetrechnung unvollständig, ohne Einlagenprognose nur bei
    Einlagen; Anfangskapital nach Abs 3 Z 4 ist dort nicht verlangt. -/
theorem bwg_zweigstelle_unterlagen :
    zweigstelleVollstaendig musterUnterlagen ⟨true, true, true, true, true⟩ true true = true ∧
    zweigstelleVollstaendig { musterUnterlagen with budget := false } ⟨true, true, true, true, true⟩ false false = false ∧
    zweigstelleVollstaendig { musterUnterlagen with einlagenprognose := false } ⟨true, true, true, true, true⟩ true true = false ∧
    zweigstelleVollstaendig { musterUnterlagen with einlagenprognose := false } ⟨true, true, true, true, true⟩ false true = true ∧
    zweigstelleVollstaendig musterUnterlagen ⟨true, true, true, true, false⟩ true true = false ∧
    zweigstelleVollstaendig { musterUnterlagen with anfangskapital := false } ⟨true, true, true, true, true⟩ true true = true := by
  decide

/-- **Ausnahmen und Eigentümer:** Jede Vollausnahme des § 3 befreit von der Konzessionspflicht; bei qualifiziert Beteiligten
    gehören auch deren Angaben zu den Unterlagen der Zweigstelle, sonst nicht. -/
theorem bwg_ausnahmen_befreien :
    konzessionErforderlich true .ganzAusserUebertrageneAufgaben .keiner = .ausgenommen ∧
    konzessionErforderlich true .insoweitEigentuemlich .keiner = .ausgenommen ∧
    konzessionErforderlich true .insoweitMitGegenausnahmen .keiner = .ausgenommen ∧
    zweigstelleVollstaendig { musterUnterlagen with qualifizierteEigentuemer := false } ⟨true, true, true, true, true⟩ true true = false ∧
    zweigstelleVollstaendig { musterUnterlagen with qualifizierteEigentuemer := false } ⟨true, true, true, true, true⟩ true false = true := by
  decide

/-! ## Anhörungen, Information, Warnung -/

/-- § 4 Abs 5: Muss die FMA vorher die Behörde des Herkunftmitgliedstaats informieren? Wenn einer der Z 1 bis 3 erfüllt ist.
    * @key p4/abs5/satz1
    * @key p4/abs5/z1
    * @key p4/abs5/z2
    * @key p4/abs5/z3 -/
def herkunftsbehoerdeInformieren (tochterEinesInstituts tochterDesMutterunternehmens gleicherKontrollierender : Bool) : Bool :=
  tochterEinesInstituts || tochterDesMutterunternehmens || gleicherKontrollierender

/-- § 4 Abs 6: Wen die FMA vor der Erteilung anhören muss: immer die OeNB; die Sicherungseinrichtungen, wenn erstattungsfähige
    Einlagen oder sicherungspflichtige Wertpapierdienstleistungen umfasst sind. Ergebnis: ob auch die Sicherungseinrichtungen
    anzuhören sind. * @key p4/abs6/satz1
    * @key p4/abs6/satz2 -/
def sicherungseinrichtungAnhoeren (einlagen wertpapierdienste : Bool) : Bool := einlagen || wertpapierdienste

/-- **Informationen:** jede der drei Beziehungen genügt; ohne Einlagen und Wertpapierdienste keine Anhörung der
    Sicherungseinrichtung. -/
theorem bwg_anhoerungen :
    herkunftsbehoerdeInformieren false false true = true ∧ herkunftsbehoerdeInformieren false true false = true ∧
    herkunftsbehoerdeInformieren false false false = false ∧ sicherungseinrichtungAnhoeren false true = true ∧
    sicherungseinrichtungAnhoeren false false = false := by
  decide

/-- § 4 Abs 7: Darf die FMA öffentlich warnen, dass eine Person bestimmte Bankgeschäfte nicht darf? Nur mit Anlass
    (anbieten, betreiben, beabsichtigen) und wenn die Information erforderlich und verhältnismäßig ist; `ja` heißt „kann“.
    * @key p4/abs7/satz1 -/
def warnungZulaessig (anlass nichtBerechtigt : Bool) (erforderlich verhaeltnismaessig : Wertung) : Wertung :=
  if !anlass || !nichtBerechtigt then .nein else erforderlich.und verhaeltnismaessig

/-- § 4 Abs 7 Satz 4 und 6: Der Betroffene kann die Überprüfung beantragen; ist die Veröffentlichung rechtswidrig, stellt die
    FMA sie richtig oder widerruft oder entfernt sie auf seinen Antrag.
    * @key p4/abs7/satz4
    * @key p4/abs7/satz6 -/
inductive FolgeRechtswidrig where
  /-- Richtigstellung durch die FMA. -/
  | richtigstellen
  /-- Widerruf oder Entfernung auf Antrag. -/
  | widerrufOderEntfernung
  /-- Nichts zu veranlassen. -/
  | keine
  deriving DecidableEq, Repr

/-- Was folgt aus dem Ergebnis des Überprüfungsverfahrens? -/
def folgeDerUeberpruefung (rechtswidrig antragAufWiderruf : Bool) : FolgeRechtswidrig :=
  if !rechtswidrig then .keine else if antragAufWiderruf then .widerrufOderEntfernung else .richtigstellen

/-- **Warnung:** ohne Anlass nein, mit Anlass offen, solange die Abwägung offen ist; rechtswidrige Warnungen werden
    richtiggestellt oder auf Antrag widerrufen. -/
theorem bwg_warnung :
    warnungZulaessig false true .ja .ja = .nein ∧ warnungZulaessig true false .ja .ja = .nein ∧
    warnungZulaessig true true .ja .ja = .ja ∧ warnungZulaessig true true .offen .ja = .offen ∧
    warnungZulaessig true true .ja .nein = .nein ∧ folgeDerUeberpruefung true false = .richtigstellen ∧
    folgeDerUeberpruefung true true = .widerrufOderEntfernung ∧ folgeDerUeberpruefung false true = .keine := by
  decide

end AustrianLawLean.BWG.Konzession
