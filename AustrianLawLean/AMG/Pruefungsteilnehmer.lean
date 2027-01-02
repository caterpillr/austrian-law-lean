import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Klinische Prüfungen: Schutz der Teilnehmerinnen und Teilnehmer (§§ 39 bis 42, 46 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 39 (`NOR40241763`), § 40 (`NOR40241764`), § 41 (`NOR40241765`), § 42 (`NOR40241766`), § 46 (`NOR40241770`). § 95 Abs 15 als Übergangsregel.

Ergänzend gelesen, Verordnung (EU) Nr. 536/2014 (CELLAR, 1. Jänner 2027): Art 28 Abs 1 (Einwilligung der Person oder ihres gesetzlichen Vertreters), Art 35 (Einwilligung in Notfällen nachträglich), Art 28 Abs 3 (Abbruch ‚jederzeit durch Widerruf … ohne dass ihm daraus ein Nachteil entsteht und ohne dass er dies in irgendeiner Weise begründen müsste‘), Art 31 Abs 1 (nicht einwilligungsfähige Teilnehmer) und Art 32 Abs 1 (Minderjährige). Diese Verordnung wird hier nur so weit gerechnet, wie das AMG auf ihr aufbaut; ihre übrigen Voraussetzungen prüft das Modell nicht.

* **Minderjährige:** Wer entscheidungsfähig ist, muss selbst eingewilligt haben, „zusätzlich zu den in Art. 32 … genannten Anforderungen“ (§ 39 Abs 1).
* **Verbote:** Keine Prüfung an Personen im Präsenzdienst (§ 39 Abs 3) und an Angehaltenen oder Untergebrachten (Abs 4).
* **Versicherung:** Der Sponsor muss eine Personenschadenversicherung ohne Rücksicht auf Verschulden abschließen (§ 40 Abs 1). Eine Summe nennt das Gesetz nicht, nur einen angemessenen Umfang.
* **Daten:** Vor der Einwilligung in die Datenverarbeitung ist schriftlich und ausdrücklich aufzuklären; das Recht auf Löschung und auf Datenübertragung ist ausgeschlossen (§ 41).
* **Kosten:** „Dem Prüfungsteilnehmer dürfen durch die Teilnahme an einer klinischen Prüfung jedenfalls keine Kosten erwachsen.“ (§ 46 Abs 3).
* **Seit wann:** In der Fassung BGBl. I Nr. 8/2022 seit 31. Jänner 2022; zum Übergang `AMG.Pruefungsgenehmigung.neuesPruefungsrecht`.

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **OGH 6 Ob 238/99i, 20. 1. 2000** (RS0113153; zur damaligen Fassung, § 43 alt): »Die klinische Prüfung von Medikamenten an Untergebrachten ist unzulässig, wenn keine Zustimmung des Sachwalters vorliegt.« Nicht übernommen: Der geltende § 39 Abs 4 verbietet die Prüfung an Untergebrachten ohne diesen Vorbehalt.
* Zu den §§ 39 bis 42 und 46 in der geltenden Fassung keine Treffer; die Treffer zu § 40 und § 42 betreffen die frühere Rechtslage.

## Spannungen

### § 46 Abs 2 Z 3 und Schlussteil

* **Art:** Wortlaut.
* **Wortlaut:** Die Aufzählung verlangt in Z 3, dass dem Dachverband Informationen zugänglich gemacht wurden; der Schlussteil erlaubt die Zustimmung, „wenn die Voraussetzungen nach Z 1 und 2 vorliegen“.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Ohne Informationen (Z 3) ist das Ergebnis `offen`, mit allen drei Punkten kann der Dachverband zustimmen.

## Annahmen

* **Zivildienst:** § 39 Abs 3 nennt nur den Präsenzdienst. Ob Zivildienstleistende gleichstehen, ist `offen`.
* **Nicht genannte Gruppen** (etwa Schwangere) regelt das AMG nicht; für sie gilt die Verordnung.

## Nicht modelliert

* @nicht-modelliert p40/abs2/satz1: Einleitung der Grundsätze der Versicherung.
* @nicht-modelliert p40/abs2/z3/satz2: Umstände, die beim Umfang zu berücksichtigen sind.
* @nicht-modelliert p41/abs2/satz3: Aufklärung über den Ausschluss der Rechte bei der Einholung; Inhalt der Aufklärung.
* @nicht-modelliert p41/abs4: Verweis auf das Forschungsorganisationsgesetz.
* @nicht-modelliert p42/t1: Pflicht des Sponsors, eine Kontaktstelle zur Verfügung zu stellen; ohne eigene Bedingung.
* @nicht-modelliert p46/abs2/satz1: Einleitung der Voraussetzungen der Kostenübernahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39 bis 42, 46 AMG: Verbote und Einwilligungen bei klinischen Prüfungen, Versicherung, Daten, Kosten | `amg_pruefung_verboten_bei_praesenzdienst_und_haft`, `amg_versicherung_ohne_verschulden`

namespace AustrianLawLean.AMG.Pruefungsteilnehmer

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 39: Besondere Personengruppen -/

/-- Wehr- oder Zivildienst der Person. -/
inductive Dienst where
  | praesenzdienst
  | zivildienst
  | keiner
  deriving DecidableEq, Repr

/-- Angaben zur Person für § 39. -/
structure Person where
  minderjaehrig : Bool
  /-- Entscheidungsfähig in Bezug auf die Prüfung. -/
  entscheidungsfaehig : Bool
  /-- Hat selbst eingewilligt. -/
  selbstEingewilligt : Bool
  /-- Der gesetzliche Vertreter hat nach Aufklärung eingewilligt. -/
  vertreterEingewilligt : Bool
  dienst : Dienst
  /-- Auf gerichtliche oder behördliche Anordnung angehalten oder nach dem Unterbringungsgesetz untergebracht. -/
  angehaltenOderUntergebracht : Bool
  /-- Die Voraussetzungen des Art 35 Abs 1 der Verordnung liegen vor (plötzlicher Notfall, weder die Person noch der Vertreter kann rechtzeitig einwilligen). -/
  notfallArt35 : Bool

/-- § 39 Abs 1, 3 und 4 mit Art 28 Abs 1 lit c, Art 31 Abs 1 lit a, Art 32 Abs 1 lit a und Art 35 der Verordnung: Darf die Prüfung an dieser Person durchgeführt werden? `nein`: Ein Verbot oder eine fehlende Einwilligung steht entgegen. Wer entscheidungsfähig ist, muss selbst einwilligen; bei Minderjährigen und nicht Entscheidungsfähigen auch der gesetzliche Vertreter, außer im Notfall nach Art 35, in dem die Einwilligung nachgeholt wird. `offen`: Diese Absätze stehen nicht entgegen, die Verordnung hat weitere Voraussetzungen. Nie `ja`.
    * @key p39/abs1
    * @key p39/abs3
    * @key p39/abs4 -/
def teilnahmeZulaessig (p : Person) : Wertung :=
  if p.dienst = .praesenzdienst || p.angehaltenOderUntergebracht then .nein
  else if p.entscheidungsfaehig && !p.selbstEingewilligt then .nein
  else if (p.minderjaehrig || !p.entscheidungsfaehig) && !p.vertreterEingewilligt && !p.notfallArt35 then .nein
  else .offen

/-- § 39 Abs 2: Darf eine Prüfung nach Art 31 Abs 1 lit g Ziffer ii (Nutzen nur für die Gruppe) an der nicht entscheidungsfähigen Person durchgeführt werden? Nicht, wenn Anhaltspunkte bestehen, dass sie vor Verlust der Entscheidungsfähigkeit abgelehnt hat.
    * @key p39/abs2 -/
def gruppennutzenZulaessig (anhaltspunkteAblehnung : Bool) : Wertung := if anhaltspunkteAblehnung then .nein else .offen

/-- § 39 Abs 5: Muss der Sponsor das Prüfpräparat weiter zur Verfügung stellen, wenn die Prüfung für diese Person wegen Abs 3 oder 4 zu beenden ist? Soweit sofortiges Absetzen gesundheitlich schaden würde.
    * @key p39/abs5/satz1
    * @key p39/abs5/satz2 -/
def weiterversorgen (verbotEingetreten : Bool) (sofortigesAbsetzenSchadet : Wertung) : Wertung := und (ofBool verbotEingetreten) sofortigesAbsetzenSchadet

/-- Wer die Teilnahme beendet. -/
inductive Wer where
  | teilnehmer
  | vertreter
  deriving DecidableEq, Repr

/-- Art 28 Abs 3 Verordnung (EU) Nr. 536/2014 (unmittelbar geltendes Unionsrecht, kein Satz des AMG): Kann die Teilnahme durch Widerruf der Einwilligung beendet werden? Die Person selbst, wenn sie einwilligungsfähig ist; sonst der gesetzliche Vertreter. Bei Minderjährigen kann es auch der Vertreter, weil seine Einwilligung stets Voraussetzung ist (Art 32 Abs 1 lit a), und der entscheidungsfähige Minderjährige, weil ohne seine nicht geprüft werden darf (§ 39 Abs 1; Lesart). Für den Wunsch einer nicht einwilligungsfähigen Person ist es `offen` (Art 31 Abs 1 lit c: der Prüfer beachtet ihn, wenn sie sich eine Meinung bilden kann). -/
def widerrufMoeglich (wer : Wer) (minderjaehrig einwilligungsfaehig : Bool) : Wertung :=
  match wer, einwilligungsfaehig with
  | .teilnehmer, true => .ja
  | .teilnehmer, false => .offen
  | .vertreter, false => .ja
  | .vertreter, true => ofBool minderjaehrig

/-! ## § 40: Versicherung -/

/-- Art des Schadens. -/
structure Schaden where
  /-- Schaden an Leben oder Gesundheit (Personenschaden). -/
  personenschaden : Bool
  /-- Durch die an der Person durchgeführten Maßnahmen der Prüfung verursacht. -/
  durchPruefungsmassnahmen : Wertung
  /-- Veränderung des Erbmaterials in Zellen der Keimbahn. -/
  keimbahn : Bool

/-- § 40 Abs 1: Muss die Pflichtversicherung diesen Schaden decken? Unabhängig vom Verschulden.
    * @key p40/abs1 -/
def versicherungDeckungspflicht (s : Schaden) : Wertung := und (ofBool (s.personenschaden && !s.keimbahn)) s.durchPruefungsmassnahmen

/-- Merkmale der abgeschlossenen Versicherung nach § 40 Abs 2. -/
structure Versicherung where
  /-- Z 1: Sponsor Versicherungsnehmer. -/
  sponsorVersicherungsnehmer : Bool
  /-- Z 1: Teilnehmer selbständig anspruchsberechtigt. -/
  teilnehmerAnspruchsberechtigt : Bool
  /-- Z 2: bei einem im EWR zugelassenen Versicherer. -/
  versichererImEwr : Bool
  /-- Z 2: am allgemeinen Gerichtsstand des Teilnehmers (§ 66 JN) einklagbar. -/
  klagbarAmGerichtsstandTeilnehmer : Bool
  /-- Z 3: Umfang in angemessenem Verhältnis zu den Risiken. -/
  umfangAngemessen : Wertung

/-- § 40 Abs 2: Entspricht die Versicherung den Grundsätzen? Alle Punkte.
    * @key p40/abs2/z1
    * @key p40/abs2/z2/satz1
    * @key p40/abs2/z2/satz2
    * @key p40/abs2/z3/satz1 -/
def versicherungOrdnungsgemaess (v : Versicherung) : Wertung :=
  und (ofBool (v.sponsorVersicherungsnehmer && v.teilnehmerAnspruchsberechtigt && v.versichererImEwr && v.klagbarAmGerichtsstandTeilnehmer)) v.umfangAngemessen

/-- § 40 Abs 3: Müssen die Teilnehmer und gegebenenfalls ihre Vertreter über die Versicherung informiert worden sein? Ist die Pflicht erfüllt?
    * @key p40/abs3 -/
def informationErfuellt (teilnehmerInformiert vertreterNoetig vertreterInformiert : Bool) : Bool := teilnehmerInformiert && (!vertreterNoetig || vertreterInformiert)

/-- § 40 Abs 4: Muss der Sponsor die Mehrkosten des Prüfers für eigene Versicherungen ersetzen oder selbst eine Versicherung für ihn abschließen? Wenn der Sponsor nicht der Prüfer ist und die Gefahrenerhöhung Mehrkosten bringt.
    * @key p40/abs4/satz1
    * @key p40/abs4/satz2 -/
def prueferAbsichern (sponsorIstPruefer : Bool) (ausreichendeVersicherung mehrkostenDurchPruefung : Wertung) : Wertung :=
  if sponsorIstPruefer then .nein else oder ausreichendeVersicherung.nicht mehrkostenDurchPruefung

/-! ## § 41: Datenschutz -/

/-- § 41 Abs 1: Ist die Einwilligung in die Datenverarbeitung wirksam erteilt? Durch die Person, wenn sie entscheidungsfähig ist, sonst durch den gesetzlichen Vertreter, jeweils nach schriftlicher und ausdrücklicher Aufklärung über Zweck und Umfang. Einwilligungen vor dem 25. Mai 2018 müssen nicht erneuert werden (§ 95 Abs 15).
    * @key p41/abs1 -/
def dateneinwilligungWirksam (erteiltAm : Datum) (entscheidungsfaehig selbstEingewilligt vertreterEingewilligt aufgeklaertSchriftlich : Bool) : Wertung :=
  if Datum.lt erteiltAm ⟨2018, 5, 25⟩ then .offen
  else ofBool (aufgeklaertSchriftlich && (if entscheidungsfaehig then selbstEingewilligt else vertreterEingewilligt))

/-- Rechte, die nach § 41 Abs 2 in Frage stehen können. -/
inductive Recht where
  /-- Art 17: Löschung. -/
  | loeschung
  /-- Art 20: Datenübertragbarkeit. -/
  | uebertragung
  /-- Jedes andere Recht, etwa Auskunft. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 41 Abs 2 Satz 2: Ist das Recht ausgeschlossen? Für Löschung und Datenübertragung ja; über andere Rechte sagt der Satz nichts.
    * @key p41/abs2/satz2 -/
def rechtAusgeschlossen : Recht → Wertung
  | .loeschung => .ja
  | .uebertragung => .ja
  | .anderes => .offen

/-- § 41 Abs 2 Satz 1: Bleiben Tätigkeiten und Daten nach einem Widerruf berührt? Was vor dem Widerruf auf Grund der Einwilligung getan oder erhoben wurde, bleibt.
    * @key p41/abs2/satz1 -/
def widerrufWirktZurueck (vorDemWiderruf : Bool) : Wertung := if vorDemWiderruf then .nein else .offen

/-- § 41 Abs 3: Dürfen die Daten und Obduktionsergebnisse verwendet werden, wenn die Prüfung in einer Notfallsituation (Art 35 der Verordnung) endet oder die Person stirbt, bevor die Einwilligung eingeholt wurde?
    * @key p41/abs3 -/
def notfallDatenVerwendbar (notfallpruefungArt35 beendetOderVerstorben vorEinwilligung : Bool) : Wertung :=
  if notfallpruefungArt35 && beendetOderVerstorben && vorEinwilligung then .ja else .offen

/-- Art der Studie für § 41 Abs 5. -/
inductive Studienart where
  | klinischePruefung
  | nichtinterventionell
  deriving DecidableEq, Repr

/-- § 41 Abs 5: Welche Absätze des § 41 gelten? Für nichtinterventionelle Studien Abs 1, 2 und 4, nicht Abs 3.
    * @key p41/abs5 -/
def absatzGilt (s : Studienart) (absatz : Nat) : Wertung :=
  match s with
  | .klinischePruefung => ofBool (decide (1 ≤ absatz ∧ absatz ≤ 4))
  | .nichtinterventionell => ofBool (absatz = 1 || absatz = 2 || absatz = 4)

/-! ## § 46: Kosten -/

/-- § 46 Abs 3: Darf dem Teilnehmer durch die Teilnahme dieser Betrag (in Cent) als Kosten entstehen?
    * @key p46/abs3 -/
def kostenTeilnehmerZulaessig (cent : Nat) : Wertung := if cent = 0 then .ja else .nein

/-- § 46 Abs 1: Muss der Sponsor die Kosten der Prüfpräparate tragen? Nicht, wenn einer Kostenübernahme zugestimmt wurde; bei akademischen Prüfungen auch nicht, soweit Dritte sie tragen.
    * @key p46/abs1/satz1
    * @key p46/abs1/satz2 -/
def sponsorTraegtPraeparat (kostenuebernahmeZugestimmt akademisch dritteTragen : Bool) : Bool :=
  !kostenuebernahmeZugestimmt && !(akademisch && dritteTragen)

/-- § 46 Abs 2: Kann der Dachverband der Sozialversicherungsträger einem Ansuchen auf Kostenübernahme zustimmen?
    * @key p46/abs2/z1
    * @key p46/abs2/z2
    * @key p46/abs2/z3
    * @key p46/abs2/s1 -/
def kostenuebernahmeMoeglich (inOesterreichZugelassen dringendNutzen informationZugaenglich : Bool) : Wertung :=
  if !(inOesterreichZugelassen && dringendNutzen) then .nein else if informationZugaenglich then .ja else .offen

/-! ## Sätze -/

/-- Eine volljährige, entscheidungsfähige Person, die zugestimmt hat. -/
def erwachsen : Person := ⟨false, true, true, false, .keiner, false, false⟩

/-- Ein entscheidungsfähiges Kind mit beiden Einwilligungen. -/
def kind : Person := ⟨true, true, true, true, .keiner, false, false⟩

/-- **Verbote:** Im Präsenzdienst und in Haft oder Unterbringung ist die Prüfung verboten; für Zivildienstleistende sagt das Gesetz nichts. -/
theorem amg_pruefung_verboten_bei_praesenzdienst_und_haft :
    teilnahmeZulaessig { erwachsen with dienst := .praesenzdienst } = .nein ∧
    teilnahmeZulaessig { erwachsen with angehaltenOderUntergebracht := true } = .nein ∧
    teilnahmeZulaessig { erwachsen with dienst := .zivildienst } = .offen ∧ teilnahmeZulaessig erwachsen = .offen ∧
    teilnahmeZulaessig kind = .offen ∧ teilnahmeZulaessig { kind with selbstEingewilligt := false } = .nein ∧
    teilnahmeZulaessig { kind with vertreterEingewilligt := false } = .nein ∧
    teilnahmeZulaessig { kind with entscheidungsfaehig := false, selbstEingewilligt := false } = .offen ∧
    teilnahmeZulaessig { erwachsen with selbstEingewilligt := false } = .nein ∧ teilnahmeZulaessig { erwachsen with selbstEingewilligt := false, vertreterEingewilligt := true } = .nein ∧
    teilnahmeZulaessig { erwachsen with entscheidungsfaehig := false, selbstEingewilligt := false } = .nein ∧
    teilnahmeZulaessig { erwachsen with entscheidungsfaehig := false, selbstEingewilligt := false, vertreterEingewilligt := true } = .offen ∧
    teilnahmeZulaessig { erwachsen with entscheidungsfaehig := false, selbstEingewilligt := false, notfallArt35 := true } = .offen ∧
    teilnahmeZulaessig { erwachsen with selbstEingewilligt := false, notfallArt35 := true } = .nein ∧
    gruppennutzenZulaessig true = .nein ∧ gruppennutzenZulaessig false = .offen ∧
    weiterversorgen true .ja = .ja ∧ weiterversorgen true .nein = .nein ∧ weiterversorgen false .ja = .nein ∧
    widerrufMoeglich .teilnehmer false true = .ja ∧ widerrufMoeglich .teilnehmer true true = .ja ∧ widerrufMoeglich .teilnehmer false false = .offen ∧ widerrufMoeglich .vertreter false false = .ja ∧
    widerrufMoeglich .vertreter false true = .nein ∧ widerrufMoeglich .vertreter true true = .ja := by
  decide

/-- Muster einer ordnungsgemäßen Versicherung. -/
def gute : Versicherung := ⟨true, true, true, true, .ja⟩

/-- **Ohne Verschulden versichert:** Personenschäden durch die Prüfung sind zu decken, Keimbahnveränderungen und Sachschäden nicht. -/
theorem amg_versicherung_ohne_verschulden :
    versicherungDeckungspflicht ⟨true, .ja, false⟩ = .ja ∧ versicherungDeckungspflicht ⟨true, .ja, true⟩ = .nein ∧
    versicherungDeckungspflicht ⟨false, .ja, false⟩ = .nein ∧ versicherungDeckungspflicht ⟨true, .nein, false⟩ = .nein ∧
    versicherungDeckungspflicht ⟨true, .offen, false⟩ = .offen ∧ versicherungOrdnungsgemaess gute = .ja ∧
    versicherungOrdnungsgemaess { gute with sponsorVersicherungsnehmer := false } = .nein ∧ versicherungOrdnungsgemaess { gute with teilnehmerAnspruchsberechtigt := false } = .nein ∧
    versicherungOrdnungsgemaess { gute with versichererImEwr := false } = .nein ∧ versicherungOrdnungsgemaess { gute with klagbarAmGerichtsstandTeilnehmer := false } = .nein ∧
    versicherungOrdnungsgemaess { gute with umfangAngemessen := .nein } = .nein ∧ versicherungOrdnungsgemaess { gute with umfangAngemessen := .offen } = .offen ∧
    informationErfuellt true false false = true ∧ informationErfuellt true true false = false ∧ informationErfuellt true true true = true ∧ informationErfuellt false false false = false ∧
    prueferAbsichern true .nein .ja = .nein ∧ prueferAbsichern false .nein .nein = .ja ∧ prueferAbsichern false .ja .nein = .nein ∧ prueferAbsichern false .ja .ja = .ja := by
  decide

/-- Daten, Rechte und Kosten. -/
theorem amg_daten_und_kosten :
    dateneinwilligungWirksam ⟨2027, 1, 1⟩ true true false true = .ja ∧ dateneinwilligungWirksam ⟨2027, 1, 1⟩ true false true true = .nein ∧
    dateneinwilligungWirksam ⟨2027, 1, 1⟩ false false true true = .ja ∧ dateneinwilligungWirksam ⟨2027, 1, 1⟩ false true false true = .nein ∧
    dateneinwilligungWirksam ⟨2027, 1, 1⟩ true true true false = .nein ∧ dateneinwilligungWirksam ⟨2018, 5, 24⟩ true true false true = .offen ∧
    dateneinwilligungWirksam ⟨2018, 5, 25⟩ true true false true = .ja ∧
    rechtAusgeschlossen .loeschung = .ja ∧ rechtAusgeschlossen .uebertragung = .ja ∧ rechtAusgeschlossen .anderes = .offen ∧
    widerrufWirktZurueck true = .nein ∧ widerrufWirktZurueck false = .offen  ∧
    notfallDatenVerwendbar true true true = .ja ∧ notfallDatenVerwendbar false true true = .offen ∧ notfallDatenVerwendbar true false true = .offen ∧
    notfallDatenVerwendbar true true false = .offen ∧
    absatzGilt .nichtinterventionell 1 = .ja ∧ absatzGilt .nichtinterventionell 2 = .ja ∧ absatzGilt .nichtinterventionell 3 = .nein ∧ absatzGilt .nichtinterventionell 4 = .ja ∧
    absatzGilt .klinischePruefung 1 = .ja ∧ absatzGilt .klinischePruefung 4 = .ja ∧ absatzGilt .klinischePruefung 3 = .ja ∧ absatzGilt .klinischePruefung 5 = .nein ∧ absatzGilt .klinischePruefung 0 = .nein ∧
    kostenTeilnehmerZulaessig 0 = .ja ∧ kostenTeilnehmerZulaessig 1 = .nein ∧ sponsorTraegtPraeparat false false false = true ∧ sponsorTraegtPraeparat true false false = false ∧ sponsorTraegtPraeparat false true true = false ∧ sponsorTraegtPraeparat false false true = true ∧ sponsorTraegtPraeparat false true false = true ∧
    kostenuebernahmeMoeglich true true true = .ja ∧ kostenuebernahmeMoeglich true true false = .offen ∧
    kostenuebernahmeMoeglich false true true = .nein ∧ kostenuebernahmeMoeglich true false true = .nein := by
  decide

end AustrianLawLean.AMG.Pruefungsteilnehmer
