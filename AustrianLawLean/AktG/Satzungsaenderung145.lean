import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.AktG.Gruendungshaftung39
import AustrianLawLean.AktG.GruenderFirma
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Aktiengesellschaft: Satzungsänderung und Eintragung (§§ 145, 147, 148 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 145 (`NOR40109266`), § 147 (`NOR40109268`), § 148 (`NOR40194645`). Geltungsbeginn: §§ 145 und 147 1. August 2009, § 148 3. Jänner 2018. Die Vorfassung des § 148 ohne Abs 2a wurde nicht gerechnet. § 146 steht in `AktG.Grundzuege`.

Zitate:
* **§ 145 AktG:**
  * § 145 Abs 1 Satz 1: „Jede Satzungsänderung bedarf eines Beschlusses der Hauptversammlung.“
  * § 145 Abs 1 Satz 2: „Die Befugnis zu Änderungen, die nur die Fassung betreffen, kann durch die Satzung oder durch einen Beschluss der Hauptversammlung dem Aufsichtsrat übertragen werden.“
  * § 145 Abs 3: „Die rechtswirksam getroffenen Festsetzungen über Sondervorteile, Gründungsaufwand, Sacheinlagen und Sachübernahmen (§§ 19, 20) können erst nach Ablauf der Verjährungsfrist des § 44 geändert werden.“
* **§ 147 AktG:**
  * § 147: „Ein Beschluß, der Aktionären Nebenverpflichtungen (§ 50) auferlegt, bedarf zu seiner Wirksamkeit der Zustimmung aller betroffenen Aktionäre.“
* **§ 148 AktG:**
  * § 148 Abs 1 Satz 1: „Der Vorstand hat die Satzungsänderung zur Eintragung in das Firmenbuch anzumelden.“
  * § 148 Abs 1 Satz 2: „Der Anmeldung ist der vollständige Wortlaut der Satzung beizufügen; er muß mit der Beurkundung eines Notars versehen sein, daß die geänderten Bestimmungen der Satzung mit dem Beschluß über die Satzungsänderung und die unveränderten Bestimmungen mit dem zuletzt zum Firmenbuch eingereichten vollständigen Wortlaut der Satzung übereinstimmen.“
  * § 148 Abs 1 Satz 3: „Bedarf die Satzungsänderung behördlicher Genehmigung, so ist der Anmeldung die Genehmigungsurkunde beizufügen.“
  * § 148 Abs 2 Satz 1: „Soweit nicht die Änderung Angaben nach § 32 betrifft, genügt bei der Eintragung die Bezugnahme auf die beim Gericht eingereichten Urkunden.“
  * § 148 Abs 2 Satz 2: „Betrifft eine Änderung Bestimmungen, die ihrem Inhalt nach zu veröffentlichen sind, so ist auch die Änderung ihrem Inhalt nach zu veröffentlichen.“
  * § 148 Abs 2a Satz 1: „Eine Satzungsänderung, die zur Beendigung einer Börsenotierung der Gesellschaft im Inland führt, darf erst zur Eintragung angemeldet werden, nachdem unter Hinweis auf die geplante Satzungsänderung innerhalb der letzten sechs Monate vor der Anmeldung oder unter Hinweis auf den gefassten Beschluss der Hauptversammlung (§ 146) eine Angebotsunterlage nach dem 5. Teil des ÜbG veröffentlicht wurde.“
  * § 148 Abs 2a Satz 2: „Ein solches Angebot ist jedoch dann nicht erforderlich, wenn die Zulassung und der Handel der Beteiligungspapiere an zumindest einem geregelten Markt in einem EWR-Vertragsstaat weiterhin gewährleistet sind, an dem für einen Widerruf der Zulassung zum Handel an diesem Markt mit § 38 Abs. 6 bis 8 BörseG 2018 gleichwertige Voraussetzungen gelten.“
  * § 148 Abs 3: „Die Änderung hat keine Wirkung, bevor sie in das Firmenbuch des Sitzes der Gesellschaft eingetragen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: § 145 (3, alle gelesen), § 147 (1), § 148 (2). VwGH und VfGH: nicht abgefragt.

* § 145 Abs 1, OGH **RS0115720** (`ECLI:AT:OGH0002:2001:RS0115720`, 6Ob221/01w): »Der Aufsichtsrat kann zu sprachlichen Umformulierungen, zur Eliminierung überholt gewordener Satzungsbestimmungen und zur Richtigstellung der Grundkapitalsziffer entsprechend einer eingetragenen Kapitalerhöhung oder Kapitalherabsetzung ermächtigt werden, keinesfalls aber zu inhaltlichen Abänderungen des in sachlicher Hinsicht unverändert bleibenden Verbandsstatuts.« Einordnung: gerechnet (`zustaendig145`); welche Änderung nur die Fassung betrifft, bleibt Wertung.
* §§ 145, 147, OGH **RS0049351** (`ECLI:AT:OGH0002:1967:RS0049351`, 1Ob38/67), zum AktG 1965: »bedarf der Zustimmung aller betroffenen Aktionäre.« Einordnung: nachträgliche Vinkulierung oder Vereinigung von Aktien; nicht gerechnet, § 147 ist auf Nebenverpflichtungen beschränkt.
* § 148 Abs 1, OGH **RS0126529** (`ECLI:AT:OGH0002:2010:RS0126529`, 6Ob166/10w): »Die Vorlage einer separaten Urkunde gemäß § 39 Abs 3 PSG, § 51 Abs 1 GmbHG, § 148 Abs 1 AktG ist nicht erforderlich, wenn ohnehin mittels Notariatsakts die einzutragende Stiftungsurkunde beziehungsweise Satzung der Gesellschaft völlig neu gefasst wurde.« Einordnung: nicht gerechnet, `fehlendeBeilagen148` verlangt Wortlaut und Beurkundung als Angaben des Falls.
* § 148, OGH **RS0006914** (`ECLI:AT:OGH0002:1959:RS0006914`, 3Ob99/59): »Der einzelen Aktionär ist nicht legitimiert, einen Antrag auf Ablehnung der Eintragung der Umstellungsbeschlüsse zu stellen.« Einordnung: Verfahrensrecht, nicht gerechnet. (Schreibung ‚einzelen‘ wie im RIS.)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 148 Abs 2a:** Die Sechs-Monats-Grenze steht nach dem Wortlaut beim Hinweis auf die geplante Änderung; ob sie auch für den Hinweis auf den gefassten Beschluss gilt, ist eine Frage der Auslegung. `angebotGenuegt148` wendet sie nur auf die erste Variante an.

## Befunde

* **Wer die Satzung ändert (`zustaendigkeit_ag145`):** Die Hauptversammlung. Dem Aufsichtsrat kann sie Änderungen übertragen, die nur die Fassung betreffen, nicht den Inhalt.
* **Gründungsfestsetzungen (`festsetzung_beispiel_ag145`):** Festsetzungen über Sondervorteile, Gründungsaufwand, Sacheinlagen und Sachübernahmen dürfen erst nach Ablauf der fünfjährigen Verjährung geändert werden.
* **Börsenrückzug (`boersenabgang_ag148`):** Eine Änderung, die die Börsennotierung beendet, darf erst nach einem Übernahmeangebot angemeldet werden, außer die Aktien bleiben an einem anderen geregelten Markt mit gleichwertigen Regeln.
* **Wirkung erst mit Eintragung (`eintragung_ag148`):** Vor der Eintragung in das Firmenbuch wirkt die Änderung nicht.

**Annahmen:** (1) ‚Nur die Fassung‘ und Gleichwertigkeit des ausländischen Markts sind Wertungen. (2) ‚Innerhalb der letzten sechs Monate‘ rechnet zurück vom Tag der Anmeldung. (3) Am Tag der Eintragung ist die Reihenfolge nicht bekannt.

## Nicht modelliert

* @nicht-modelliert p145/abs1/satz3: Kein Regelungsgehalt: Die Stelle ist nur die Anmerkung des RIS, dass Abs 2 aufgehoben ist (BGBl. I Nr. 71/2009).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 145, 147, 148 AktG | `zustaendigkeit_ag145`, `festsetzung_beispiel_ag145`, `nebenpflicht_alle_ag147`

namespace AustrianLawLean.AktG.Satzungsaenderung145

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)

/-- Erster Tag der gelesenen Fassung des § 148 (BGBl. I Nr. 107/2017). -/
def ab148 : Datum := ⟨2018, 1, 3⟩

/-! ## Wer ändert (§ 145) -/

/-- Wer die Satzung ändert. -/
inductive Organ145 where
  | hauptversammlung
  | aufsichtsrat
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 145 Abs 1:** Darf dieses Organ die Änderung beschließen? Die Hauptversammlung ist zuständig. Der Aufsichtsrat nur bei Änderungen, die nur die
    Fassung betreffen, wenn die Satzung oder ein Hauptversammlungsbeschluss ihm die Befugnis übertragen hat (RS0115720: keine inhaltlichen
    Änderungen), oder bis 31. Juli 2010 ohne Übertragung, soweit die Änderung zur Anpassung der Satzung an das Aktienrechts-Änderungsgesetz 2009
    erforderlich ist (§ 262 Abs 17, Wertung `anpassungErforderlich`). Andere Organe nicht.
    * @key p145/abs1/satz1
    * @key p145/abs1/satz2
    * @key p262/abs17 -/
def zustaendig145 (tag : Datum) (o : Organ145) (nurFassung : Wertung) (uebertragen : Bool) (anpassungErforderlich : Wertung) : Option Ausgang :=
  seit fassung2009 tag (match o with
    | .hauptversammlung => .besteht
    | .aufsichtsrat =>
        (match Wertung.und nurFassung (Wertung.oder (Wertung.ofBool uebertragen)
            (if Datum.le tag ⟨2010, 7, 31⟩ then anpassungErforderlich else .nein)) with
          | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)
    | .sonstiges => .ausgeschlossen)

/-- **§ 145 Abs 3:** Können die Festsetzungen über Sondervorteile, Gründungsaufwand, Sacheinlagen und Sachübernahmen (§§ 19, 20) am Tag `aenderung`
    geändert werden? Erst wenn die Verjährungsfrist des § 44 abgelaufen ist (fünf Jahre seit der Eintragung, `Gruendungshaftung39.klageRechtzeitig44`).
    * @key p145/abs3 -/
def festsetzungAenderbar145 (k : Fristkalender) (eintragung aenderung : Datum) : Option Wertung :=
  ((AustrianLawLean.AktG.Gruendungshaftung39.klageRechtzeitig44 k eintragung aenderung).map Wertung.nicht).bind (fun w =>
    seit fassung2009 aenderung w)

/-! ## Nebenverpflichtungen (§ 147) -/

/-- **§ 147:** Ein Beschluss, der Aktionären Nebenverpflichtungen (§ 50) auferlegt, braucht die Zustimmung aller betroffenen. `zugestimmt` darf nicht
    über `betroffene` liegen; sonst `none`.
    * @key p147/t1 -/
def nebenpflichtBeschluss147 (tag : Datum) (auferlegtNebenpflichten : Bool) (betroffene zugestimmt : Nat) : Option Ausgang :=
  if betroffene < zugestimmt then none
  else seit fassung2009 tag
    (if !auferlegtNebenpflichten then .nichtGeregelt else notwendigeBedingung (Wertung.ofBool (decide (zugestimmt = betroffene))))

/-! ## Anmeldung und Eintragung (§ 148) -/

/-- Was der Anmeldung beizufügen ist. -/
inductive Beilage148 where
  /-- Der vollständige Wortlaut der Satzung. -/
  | wortlaut
  /-- Die Beurkundung des Notars. -/
  | notar
  /-- Die Genehmigungsurkunde, wenn die Änderung behördlicher Genehmigung bedarf. -/
  | genehmigung
  deriving DecidableEq, Repr

/-- **§ 148 Abs 1:** Was der Anmeldung zum Firmenbuch fehlt. Der Vorstand meldet an.
    * @key p148/abs1/satz1
    * @key p148/abs1/satz2
    * @key p148/abs1/satz3 -/
def fehlendeBeilagen148 (tag : Datum) (vomVorstand wortlaut notar genehmigungNoetig genehmigung : Bool) : Option (Bool × List Beilage148) :=
  seit ab148 tag (vomVorstand, (if wortlaut then [] else [.wortlaut]) ++ (if notar then [] else [.notar]) ++
    (if genehmigungNoetig && !genehmigung then [.genehmigung] else []))

/-- **§ 148 Abs 2 Satz 1:** Genügt bei der Eintragung die Bezugnahme auf die eingereichten Urkunden? Ja, soweit die Änderung keine Angaben nach § 32
    betrifft; für die betreffenden sagt der Satz nichts.
    * @key p148/abs2/satz1 -/
def bezugnahmeGenuegt148 (tag : Datum) (betrifftParagraph32 : Bool) : Option Ausgang :=
  seit ab148 tag (folgeWenn (Wertung.ofBool (!betrifftParagraph32)))

/-- **§ 148 Abs 2 Satz 2:** Betrifft die Änderung Bestimmungen, die ihrem Inhalt nach zu veröffentlichen sind, ist auch sie ihrem Inhalt nach zu
    veröffentlichen.
    * @key p148/abs2/satz2 -/
def inhaltZuVeroeffentlichen148 (tag : Datum) (betrifftZuVeroeffentlichendes : Bool) : Option Ausgang :=
  seit ab148 tag (folgeWenn (Wertung.ofBool betrifftZuVeroeffentlichendes))

/-- Die veröffentlichte Angebotsunterlage nach dem 5. Teil des ÜbG. -/
structure Angebot148 where
  /-- Tag der Veröffentlichung. -/
  veroeffentlicht : Datum
  /-- Unter Hinweis auf die geplante Satzungsänderung. -/
  hinweisGeplant : Bool
  /-- Unter Hinweis auf den gefassten Beschluss der Hauptversammlung. -/
  hinweisBeschluss : Bool
  deriving DecidableEq, Repr

/-- Genügt das Angebot für eine Anmeldung am Tag `anmeldung`? Veröffentlicht vor der Anmeldung: entweder unter Hinweis auf die geplante Änderung innerhalb
    der letzten sechs Monate vor der Anmeldung oder unter Hinweis auf den gefassten Beschluss (dafür nennt der Text keine Frist). -/
def angebotGenuegt148 (a : Angebot148) (anmeldung : Datum) : Bool :=
  Datum.le a.veroeffentlicht anmeldung &&
    ((a.hinweisGeplant && Datum.le (monateZurueck anmeldung 6) a.veroeffentlicht) || a.hinweisBeschluss)

/-- **§ 148 Abs 2a:** Darf eine Satzungsänderung, die die Börsenotierung im Inland beendet, angemeldet werden? Nur nach einem Angebot (`angebotGenuegt148`),
    außer die Zulassung und der Handel an einem anderen geregelten Markt eines EWR-Staats bleiben gewährleistet, dessen Widerruf gleichwertig geregelt ist
    (§ 38 Abs 6 bis 8 BörseG 2018). Ohne Beendigung sagt Abs 2a nichts.
    * @key p148/abs2a/satz1
    * @key p148/abs2a/satz2 -/
def anmeldbar148 (anmeldung : Datum) (beendetNotierung : Bool) (angebot : Option Angebot148) (andererMarktGewaehrleistet : Bool)
    (gleichwertig : Wertung) : Option Ausgang :=
  seit ab148 anmeldung
    (if !beendetNotierung then .nichtGeregelt
     else notwendigeBedingung (Wertung.oder
       (Wertung.ofBool (match angebot with | some a => angebotGenuegt148 a anmeldung | none => false))
       (Wertung.und (Wertung.ofBool andererMarktGewaehrleistet) gleichwertig)))

/-- **§ 148 Abs 3:** Wirkt die Änderung schon? Vor der Eintragung in das Firmenbuch des Sitzes nicht; am Tag der Eintragung ist offen, ob eine Handlung
    davor oder danach liegt; später folgt aus Abs 3 nichts.
    * @key p148/abs3 -/
def wirktNochNicht148 (tag : Datum) (eingetragen : Option Datum) : Option Ausgang :=
  seit ab148 tag (match eingetragen with
    | none => .ausgeschlossen
    | some e => if Datum.lt tag e then .ausgeschlossen else if tag = e then .offen else .nichtGeregelt)

/-! ## Sätze -/

/-- § 145 Abs 1: Der Aufsichtsrat braucht beides, Fassungsfrage und Übertragung. -/
theorem zustaendigkeit_ag145 :
    zustaendig145 ⟨2027, 1, 1⟩ .hauptversammlung .nein false .offen = some .besteht ∧
      zustaendig145 ⟨2027, 1, 1⟩ .aufsichtsrat .ja true .offen = some .besteht ∧
      zustaendig145 ⟨2027, 1, 1⟩ .aufsichtsrat .ja false .offen = some .ausgeschlossen ∧
      zustaendig145 ⟨2027, 1, 1⟩ .aufsichtsrat .nein true .offen = some .ausgeschlossen ∧
      zustaendig145 ⟨2027, 1, 1⟩ .aufsichtsrat .offen true .offen = some .offen ∧
      zustaendig145 ⟨2027, 1, 1⟩ .sonstiges .ja true .offen = some .ausgeschlossen := by
  decide

/-- § 145 Abs 3: Eintragung am 15. März 2019; die fünf Jahre des § 44 enden rechnerisch am 15. März 2024, die 40 Tage vom 22. März bis 30. April 2020 sind aber nicht eingerechnet (§ 2 1. COVID-19-JuBG,
    die Verjährungsfrist war gehemmt): Ende Mittwoch, 24. April 2024. Am 24. noch nicht, am 25. ja. -/
theorem festsetzung_beispiel_ag145 :
    festsetzungAenderbar145 (argKalender .offen) ⟨2019, 3, 15⟩ ⟨2024, 4, 24⟩ = some .nein ∧
      festsetzungAenderbar145 (argKalender .offen) ⟨2019, 3, 15⟩ ⟨2024, 4, 25⟩ = some .ja := by
  decide +kernel

/-- § 147: Alle betroffenen müssen zustimmen. -/
theorem nebenpflicht_alle_ag147 :
    nebenpflichtBeschluss147 ⟨2027, 1, 1⟩ true 3 3 = some .nichtGeregelt ∧ nebenpflichtBeschluss147 ⟨2027, 1, 1⟩ true 3 2 = some .ausgeschlossen ∧
      nebenpflichtBeschluss147 ⟨2027, 1, 1⟩ false 3 0 = some .nichtGeregelt ∧ nebenpflichtBeschluss147 ⟨2027, 1, 1⟩ true 3 4 = none := by
  decide

/-- § 148 Abs 2a: Angebot mit Hinweis auf die Planung nur sechs Monate zurück (Anmeldung 15. September 2027: ab 15. März); mit Hinweis auf den
    Beschluss ohne Frist; nach der Anmeldung nie; der andere Markt nur mit gleichwertigen Widerrufsregeln. -/
theorem boersenabgang_ag148 :
    anmeldbar148 ⟨2027, 9, 15⟩ true (some ⟨⟨2027, 3, 15⟩, true, false⟩) false .nein = some .nichtGeregelt ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true (some ⟨⟨2027, 3, 14⟩, true, false⟩) false .nein = some .ausgeschlossen ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true (some ⟨⟨2026, 1, 1⟩, false, true⟩) false .nein = some .nichtGeregelt ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true (some ⟨⟨2027, 9, 16⟩, false, true⟩) false .nein = some .ausgeschlossen ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true none false .nein = some .ausgeschlossen ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true none true .ja = some .nichtGeregelt ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true none true .offen = some .offen ∧
      anmeldbar148 ⟨2027, 9, 15⟩ true none true .nein = some .ausgeschlossen ∧
      anmeldbar148 ⟨2027, 9, 15⟩ false none false .nein = some .nichtGeregelt := by
  decide

/-- § 148 Abs 1 bis 3: Beilagen, Bezugnahme, Veröffentlichung und Wirkung erst mit der Eintragung. -/
theorem eintragung_ag148 :
    fehlendeBeilagen148 ⟨2027, 1, 1⟩ true false false true false = some (true, [.wortlaut, .notar, .genehmigung]) ∧
      fehlendeBeilagen148 ⟨2027, 1, 1⟩ false true true false false = some (false, []) ∧
      bezugnahmeGenuegt148 ⟨2027, 1, 1⟩ false = some .besteht ∧ bezugnahmeGenuegt148 ⟨2027, 1, 1⟩ true = some .nichtGeregelt ∧
      inhaltZuVeroeffentlichen148 ⟨2027, 1, 1⟩ true = some .besteht ∧
      wirktNochNicht148 ⟨2027, 1, 1⟩ none = some .ausgeschlossen ∧
      wirktNochNicht148 ⟨2027, 1, 1⟩ (some ⟨2027, 1, 2⟩) = some .ausgeschlossen ∧
      wirktNochNicht148 ⟨2027, 1, 2⟩ (some ⟨2027, 1, 2⟩) = some .offen ∧
      wirktNochNicht148 ⟨2027, 1, 3⟩ (some ⟨2027, 1, 2⟩) = some .nichtGeregelt := by
  decide

/-- § 148 gilt in der gelesenen Fassung ab 3. Jänner 2018, §§ 145 und 147 ab 1. August 2009. -/
theorem geltungstage_ag145 :
    wirktNochNicht148 ⟨2018, 1, 2⟩ none = none ∧ wirktNochNicht148 ⟨2018, 1, 3⟩ none = some .ausgeschlossen ∧
      zustaendig145 ⟨2009, 7, 31⟩ .hauptversammlung .ja true .offen = none ∧ zustaendig145 ⟨2009, 8, 1⟩ .hauptversammlung .ja true .offen = some .besteht ∧
      nebenpflichtBeschluss147 ⟨2009, 7, 31⟩ true 1 1 = none := by
  decide

/-- § 262 Abs 17: Bis 31. Juli 2010 darf der nicht ermächtigte Aufsichtsrat eine Fassungsänderung beschließen, soweit sie zur Anpassung erforderlich ist;
    danach nicht mehr. -/
theorem uebergang_ag145 :
    zustaendig145 ⟨2010, 7, 31⟩ .aufsichtsrat .ja false .ja = some .besteht ∧
      zustaendig145 ⟨2010, 7, 31⟩ .aufsichtsrat .ja false .nein = some .ausgeschlossen ∧
      zustaendig145 ⟨2010, 7, 31⟩ .aufsichtsrat .ja false .offen = some .offen ∧
      zustaendig145 ⟨2010, 8, 1⟩ .aufsichtsrat .ja false .ja = some .ausgeschlossen ∧
      zustaendig145 ⟨2010, 7, 31⟩ .aufsichtsrat .nein false .ja = some .ausgeschlossen ∧
      zustaendig145 ⟨2010, 7, 31⟩ .aufsichtsrat .ja true .nein = some .besteht ∧
      zustaendig145 ⟨2009, 7, 31⟩ .aufsichtsrat .ja false .ja = none := by
  decide

/-- § 148 Abs 2a: Ein am Tag der Anmeldung veröffentlichtes Angebot genügt. -/
theorem angebot_am_anmeldetag_ag148 : angebotGenuegt148 ⟨⟨2027, 9, 15⟩, true, false⟩ ⟨2027, 9, 15⟩ = true := by
  decide

end AustrianLawLean.AktG.Satzungsaenderung145
