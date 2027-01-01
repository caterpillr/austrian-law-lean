import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Chargenfreigabe, Einfuhranalyse, Register (§§ 26, 26a, 27 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 26 (`NOR40256820`), § 26a (`NOR40143533`), § 27 (`NOR40256821`).

* **Wer unterliegt:** Arzneispezialitäten aus menschlichem Blut oder Plasma und bestimmte immunologische (Lebendimpfstoffe, Primärimmunisierung, öffentliche Programme, neue) Arzneispezialitäten (§ 26 Abs 1).
* **Abgabe:** Sie dürfen im Inland nur abgegeben werden, „wenn durch ein durch Verordnung des Bundesministers für Gesundheit und Frauen benanntes Prüfinstitut festgestellt wurde, dass die Charge“ den Spezifikationen entspricht (Abs 2).
* **Fristen:** 60 Tage für das Prüfinstitut; kommt keine positive Stellungnahme, binnen 14 Tagen Antrag beim Bundesamt, das binnen 30 Tagen entscheidet.

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **VwGH 92/10/0101, 28. 9. 1992** (zu § 26 Abs 3 in der damaligen Fassung): Die Nichtvorlage bestimmter Studien kann nur dann die Abweisung der Chargenfreigabe begründen, wenn ohne sie eine Beurteilung nicht möglich ist. Das Modell rechnet die Abweisungsgründe nicht.

## Spannungen

### § 26a Abs 3 nennt einen Genehmigungsantrag gemäß § 40

* **Art:** Wortlaut.
* **Wortlaut:** Die Prüfpräparate müssen die Qualität gemäß „den dem ordnungsgemäßen Genehmigungsantrag gemäß § 40 zu Grunde gelegten Informationen“ gewährleisten. § 40 regelt heute die Versicherung; der Antrag auf Genehmigung einer klinischen Prüfung richtet sich nach der Verordnung (EU) Nr. 536/2014 (§ 31).
* **Rechtsprechung:** keine gefunden.
* **Modell:** Der Maßstab ist keine Eingabe der Rechnung.

## Annahmen

* **60, 14 und 30 Tage:** Fristen nach §§ 32, 33 AVG. Ob die 14 Tage erst nach einem verschobenen Ende der 60 Tage beginnen, ist offen. Die Veröffentlichungsfristen des § 27 rechnet das Modell ebenso.

## Nicht modelliert

* @nicht-modelliert p26/abs2/satz3: Mitteilung der Entscheidung an den Antragsteller.
* @nicht-modelliert p26/abs4/satz1: Einleitung der Beurteilungsgrundsätze.
* @nicht-modelliert p26/abs4/z1: Prüfung ohne zusätzliche Analytik, Ermessen des Instituts.
* @nicht-modelliert p26/abs4/z2/satz1: Durchführung der analytischen Prüfung anhand der Proben.
* @nicht-modelliert p26/abs4/z2/satz2: Sicherstellung der Spezifikationen durch das Institut.
* @nicht-modelliert p26/abs4/z3/satz1: Weiterleitung des Prüfberichts.
* @nicht-modelliert p26/abs6: Verordnungsermächtigung.
* @nicht-modelliert p26/abs7/satz1: Verordnungsermächtigung zu Klebeetiketten.
* @nicht-modelliert p26/abs7/satz2: Inhalt der Verordnung.
* @nicht-modelliert p26/abs1/z2/litd/satz2: Dauer oder Chargenzahl der Chargenfreigabe bei neuen Mitteln legt das Bundesamt durch Bescheid fest (Schlussteil).
* @nicht-modelliert p27/abs1/satz1: Führung des Registers und Eintragungspflicht der Behörde.
* @nicht-modelliert p27/abs1/z1-4: Wer in das Register einzutragen ist; Registerführung der Behörde.
* @nicht-modelliert p27/abs1/s1/satz1: Fortlaufende Nummer.
* @nicht-modelliert p27/abs1/s1/satz2: Nummer bei Parallelimport.
* @nicht-modelliert p27/abs1/s1/satz3: Hinweis auf den Parallelimport.
* @nicht-modelliert p27/abs2: Eintragung von Änderungen.
* @nicht-modelliert p27/abs3: Verordnungsermächtigung.
* @nicht-modelliert p27/abs4/satz1: Internetportal der Behörde.
* @nicht-modelliert p27/abs4/satz2: Zweck und Verlinkung des Portals.
* @nicht-modelliert p27/abs5/satz2: Veröffentlichung von Fachinformation, Gebrauchsinformation und Auflagen.
* @nicht-modelliert p27/abs5/satz3: Anhörung vor der Veröffentlichung.
* @nicht-modelliert p27/abs6/satz2: Zusammenfassung des Beurteilungsberichts.
* @nicht-modelliert p27/abs6/satz3: Anhörung vor der Veröffentlichung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 26a, 27 AMG: Chargenfreigabe mit Ausnahmen und Fristen, Einfuhranalyse, Veröffentlichung | `amg_ohne_feststellung_keine_abgabe`, `amg_charge_antrag_fenster`

namespace AustrianLawLean.AMG.Charge

open AustrianLawLean.AVG.Fristen (Tag Kalender verschiebe maxVerschiebung tagNr kalender2026)
open AustrianLawLean.Grundlagen (Datum)
open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 26 Abs 1: Wer unterliegt der Chargenfreigabe -/

/-- Angaben zur Arzneispezialität für § 26 Abs 1. -/
structure Mittel where
  /-- Für die Anwendung am oder im Menschen bestimmt. -/
  humananwendung : Bool
  /-- Unter Verwendung von menschlichem Blut oder Plasma als Ausgangsstoff hergestellt (Z 1). -/
  ausBlut : Bool
  /-- Immunologisch: Impfstoff, Toxin, Serum oder Allergen (Z 2). -/
  immunologisch : Bool
  /-- Z 2 lit a. -/
  lebendimpfstoff : Bool
  /-- Z 2 lit b. -/
  primaerimmunisierungRisikogruppe : Bool
  /-- Z 2 lit c. -/
  oeffentlichesImpfprogramm : Bool
  /-- Z 2 lit d: neu zugelassen, neuartige Technik oder für den Hersteller neu, und der vom Bundesamt festgelegte Übergangszeitraum (oder die Zahl der Chargen) läuft noch. -/
  neu : Bool

/-- § 26 Abs 1: Unterliegt das Mittel der Chargenfreigabe?
    * @key p26/abs1/satz1
    * @key p26/abs1/z1
    * @key p26/abs1/z2/satz1
    * @key p26/abs1/z2/lita
    * @key p26/abs1/z2/litb
    * @key p26/abs1/z2/litc
    * @key p26/abs1/z2/litd/satz1
    * @key p26/abs1/s1 -/
def unterliegt (m : Mittel) : Wertung :=
  ofBool (m.humananwendung && (m.ausBlut || (m.immunologisch && (m.lebendimpfstoff || m.primaerimmunisierungRisikogruppe || m.oeffentlichesImpfprogramm || m.neu))))

/-! ## § 26 Abs 2 und 3: Abgabe und Ausnahmen -/

/-- Die Ausnahmen des § 26 Abs 3. -/
structure Ausnahme where
  /-- Satz 1: das Bundesamt hat auf Antrag eine Ausnahme verfügt. -/
  verfuegt : Bool
  /-- Satz 3: ausländische Arzneispezialität, eingeführt für einen Zweck nach § 11 Abs 1 Z 6 bis 10 oder 12 bis 14 AWEG. -/
  einfuhrzweckAWEG : Bool
  /-- Satz 4: von der staatlichen Prüfstelle eines anderen EWR-Staats geprüft und mit der österreichischen Spezifikation konform. -/
  ewrGeprueft : Bool

/-- Keine Ausnahme. -/
def keineAusnahme : Ausnahme := ⟨false, false, false⟩

/-- § 26 Abs 3 Satz 1, 3 und 4: Ist das Mittel von der Chargenfreigabe ausgenommen?
    * @key p26/abs3/satz3
    * @key p26/abs3/satz4 -/
def ausgenommen (a : Ausnahme) : Bool := a.verfuegt || a.einfuhrzweckAWEG || a.ewrGeprueft

/-- § 26 Abs 3 Satz 1: Kann bzw. muss das Bundesamt die Ausnahme verfügen? Auf Antrag, wenn Beschaffenheit, Art der Anwendung oder Anwendungsgebiet sie ohne Beeinträchtigung der Arzneimittelsicherheit rechtfertigen.
    * @key p26/abs3/satz1 -/
def ausnahmeZuVerfuegen (antrag : Bool) (gerechtfertigtOhneBeeintraechtigung : Wertung) : Wertung := und (ofBool antrag) gerechtfertigtOhneBeeintraechtigung

/-- § 26 Abs 3 Satz 2: Ist die Ausnahme zu widerrufen?
    * @key p26/abs3/satz2 -/
def ausnahmeWiderrufen (verfuegt : Bool) (voraussetzungenLiegenVor : Wertung) : Wertung := und (ofBool verfuegt) voraussetzungenLiegenVor.nicht

/-- § 26 Abs 2 Satz 1: Darf die Arzneispezialität abgegeben werden, was die Charge betrifft? `nein`: Sie unterliegt der Chargenfreigabe, ist nicht ausgenommen und die Charge wurde nicht festgestellt. `offen`: Aus diesem Absatz steht nichts entgegen (Zulassung und anderes prüft er nicht). `bestaetigt`: das benannte Institut hat die Übereinstimmung festgestellt.
    * @key p26/abs2/satz1 -/
def abgabeNachCharge (m : Mittel) (a : Ausnahme) (bestaetigt : Bool) : Wertung :=
  if unterliegt m == .nein || ausgenommen a || bestaetigt then .offen else .nein

/-! ## § 26 Abs 2 bis 4: Fristen -/

/-- § 26 Abs 2 Satz 2: Letzter Tag der Entscheidung des Prüfinstituts, 60 Tage nach Einreichung des Antrags mit den Unterlagen.
    * @key p26/abs2/satz2 -/
def instituteEntscheidungBis (k : Kalender) (einreichung : Datum) : Tag := verschiebe k maxVerschiebung (einreichung.toTag + 60)

/-- Was das Prüfinstitut bis zum Antrag entschieden hat. -/
inductive Stellungnahme where
  | positiv
  | negativ
  | keine
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Satz 4: Ist ein Antrag auf Entscheidung durch das Bundesamt am Tag `antrag` rechtzeitig, wenn bis dahin keine positive Stellungnahme kam? Binnen 14 Tagen nach Ablauf der 60 Tage. Vorher nicht; hat das Institut schon negativ entschieden, sagt der Satz nicht, ob der Ablauf abzuwarten ist (`offen`).
    * @key p26/abs2/satz4 -/
def bundesamtAntragRechtzeitig (k : Kalender) (einreichung antrag : Datum) (s : Stellungnahme) : Wertung :=
  let roh := einreichung.toTag + 60
  let ende60 := verschiebe k maxVerschiebung roh
  if s = .positiv then .nein
  else if antrag.toTag ≤ roh then (if s = .negativ then .offen else .nein)
  else if antrag.toTag ≤ ende60 then .offen
  else if antrag.toTag ≤ verschiebe k maxVerschiebung (roh + 14) then .ja
  else if antrag.toTag ≤ verschiebe k maxVerschiebung (ende60 + 14) then .offen
  else .nein

/-- § 26 Abs 4 Z 3 Satz 2 und 3: Das Bundesamt entscheidet binnen 30 Tagen nach Einlangen durch Bescheid, nach Anhörung; die Frist ist für die Dauer einer zusätzlichen analytischen Prüfung gehemmt.
    * @key p26/abs4/z3/satz2
    * @key p26/abs4/z3/satz3 -/
def bundesamtEntscheidungBis (k : Kalender) (einlangen : Datum) (gehemmteTage : Nat) : Tag := verschiebe k maxVerschiebung (einlangen.toTag + 30 + gehemmteTage)

/-- § 26 Abs 5: Darf ein Mittel ausgeführt werden, für das keine Chargenprüfung beantragt wurde? Nur, wenn die Behörde des Bestimmungslands informiert wurde und den Umstand nachweislich zur Kenntnis nimmt.
    * @key p26/abs5 -/
def ausfuhrOhnePruefung (pruefungBeantragt informiert zurKenntnisGenommen : Bool) : Wertung :=
  if pruefungBeantragt then .offen else if informiert && zurKenntnisGenommen then .offen else .nein

/-! ## § 26a: Einfuhranalyse -/

/-- Was von außerhalb des EWR eingeführt wird. -/
inductive Einfuhrgut where
  /-- In Österreich zugelassene Arzneispezialität (Abs 1). -/
  | zugelassene
  /-- Bulkware oder Zwischenprodukt dafür (Abs 2). -/
  | bulk
  /-- Prüfpräparat (Abs 3 Satz 1). -/
  | pruefpraeparat
  /-- Vergleichspräparat, in einem Nicht-EWR-Land hergestellt und dort verkehrsfähig (Abs 3 Satz 2). `unterlagenGleichwertig`: Unterlagen über Standards mindestens gleich den europäischen. -/
  | vergleichspraeparat (unterlagenGleichwertig : Bool)
  deriving DecidableEq, Repr

/-- § 26a Abs 1 bis 5: Muss der pharmazeutische Unternehmer jede Charge selbst analysieren? `geprueftImEwr`: in einem anderen EWR-Staat geprüft und der von der sachkundigen Person unterschriebene Kontrollbericht liegt bei (Abs 4). `abkommenMitKontrolle`: Abkommen der EU mit dem Ausfuhrland und Kontrollen dort durchgeführt (Abs 5).
    * @key p26a/abs1
    * @key p26a/abs2
    * @key p26a/abs3/satz1
    * @key p26a/abs3/satz2
    * @key p26a/abs4
    * @key p26a/abs5 -/
def einfuhranalyseNoetig (g : Einfuhrgut) (vonAusserhalbEwr geprueftImEwr abkommenMitKontrolle : Bool) : Bool :=
  vonAusserhalbEwr && !geprueftImEwr && !abkommenMitKontrolle &&
    (match g with | .vergleichspraeparat u => !u | .zugelassene => true | .bulk => true | .pruefpraeparat => true)

/-! ## § 27 Abs 5 und 6: Veröffentlichung -/

/-- § 27 Abs 5 Satz 1: Spätester Tag der Veröffentlichung einer Zulassung, Registrierung, Genehmigung oder Änderung im Internetportal: zwei Monate nach Erlassung.
    * @key p27/abs5/satz1 -/
def veroeffentlichungBis (k : Kalender) (erlassen : Datum) : Tag := verschiebe k maxVerschiebung (Datum.plusMonate erlassen 2).toTag

/-- § 27 Abs 6 Satz 1: Spätester Tag für den Beurteilungsbericht: drei Monate nach Erlassung des Bescheids.
    * @key p27/abs6/satz1 -/
def berichtBis (k : Kalender) (erlassen : Datum) : Tag := verschiebe k maxVerschiebung (Datum.plusMonate erlassen 3).toTag

/-! ## Sätze -/

/-- Ein Blutprodukt zur Anwendung am Menschen. -/
def blutprodukt : Mittel := ⟨true, true, false, false, false, false, false⟩

/-- **Ohne Feststellung keine Abgabe:** Ein Blutprodukt ohne Feststellung der Charge darf nicht abgegeben werden; mit Feststellung oder Ausnahme steht dieser Absatz nicht entgegen. -/
theorem amg_ohne_feststellung_keine_abgabe :
    abgabeNachCharge blutprodukt keineAusnahme false = .nein ∧ abgabeNachCharge blutprodukt keineAusnahme true = .offen ∧
    abgabeNachCharge blutprodukt ⟨true, false, false⟩ false = .offen ∧ abgabeNachCharge blutprodukt ⟨false, true, false⟩ false = .offen ∧
    abgabeNachCharge blutprodukt ⟨false, false, true⟩ false = .offen ∧ abgabeNachCharge ⟨false, true, false, false, false, false, false⟩ keineAusnahme false = .offen := by
  decide

/-- Wer unterliegt: Blut, Lebendimpfstoff, Risikogruppen, öffentliches Programm, neu; sonstige immunologische und andere nicht. -/
theorem amg_unterliegt_beispiele :
    unterliegt blutprodukt = .ja ∧ unterliegt ⟨false, true, true, true, true, true, true⟩ = .nein ∧
    unterliegt ⟨true, false, true, true, false, false, false⟩ = .ja ∧ unterliegt ⟨true, false, true, false, true, false, false⟩ = .ja ∧
    unterliegt ⟨true, false, true, false, false, true, false⟩ = .ja ∧ unterliegt ⟨true, false, true, false, false, false, true⟩ = .ja ∧
    unterliegt ⟨true, false, true, false, false, false, false⟩ = .nein ∧ unterliegt ⟨true, false, false, true, true, true, true⟩ = .nein ∧
    ausnahmeZuVerfuegen true .ja = .ja ∧ ausnahmeZuVerfuegen false .ja = .nein ∧ ausnahmeZuVerfuegen true .nein = .nein ∧
    ausnahmeWiderrufen true .nein = .ja ∧ ausnahmeWiderrufen true .ja = .nein ∧ ausnahmeWiderrufen false .nein = .nein ∧
    ausfuhrOhnePruefung false true true = .offen ∧ ausfuhrOhnePruefung false false true = .nein ∧ ausfuhrOhnePruefung false true false = .nein ∧
    ausfuhrOhnePruefung true false false = .offen := by
  decide

/-- **Antrag beim Bundesamt:** Einreichung am 4. Jänner 2027, die 60 Tage enden am 5. März (Freitag): Bis dahin kein Antrag, dann 14 Tage bis 19. März. -/
theorem amg_charge_antrag_fenster :
    instituteEntscheidungBis kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 3 5 ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .keine = .nein ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ .negativ = .offen ∧ bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 3, 8⟩ .negativ = .ja ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 3, 6⟩ .keine = .ja ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 3, 19⟩ .keine = .ja ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 3, 20⟩ .keine = .nein ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 4⟩ ⟨2027, 3, 10⟩ .positiv = .nein ∧
    instituteEntscheidungBis kalender2026 ⟨2027, 1, 5⟩ = tagNr 2027 3 8 ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 5⟩ ⟨2027, 3, 7⟩ .keine = .offen ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 5⟩ ⟨2027, 3, 6⟩ .keine = .nein ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 5⟩ ⟨2027, 3, 9⟩ .keine = .ja ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 5⟩ ⟨2027, 3, 22⟩ .keine = .ja ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 1, 5⟩ ⟨2027, 3, 23⟩ .keine = .nein := by
  decide

/-- Entscheidung des Bundesamts, Einfuhranalyse und Veröffentlichungsfristen. -/
theorem amg_charge_weitere_beispiele :
    bundesamtEntscheidungBis kalender2026 ⟨2027, 3, 8⟩ 0 = tagNr 2027 4 7 ∧ bundesamtEntscheidungBis kalender2026 ⟨2027, 3, 8⟩ 3 = tagNr 2027 4 12 ∧
    einfuhranalyseNoetig .zugelassene true false false = true ∧ einfuhranalyseNoetig .bulk true false false = true ∧
    einfuhranalyseNoetig .pruefpraeparat true false false = true ∧ einfuhranalyseNoetig (.vergleichspraeparat false) true false false = true ∧
    einfuhranalyseNoetig (.vergleichspraeparat true) true false false = false ∧ einfuhranalyseNoetig .zugelassene false false false = false ∧
    einfuhranalyseNoetig .zugelassene true true false = false ∧ einfuhranalyseNoetig .zugelassene true false true = false ∧
    veroeffentlichungBis kalender2026 ⟨2027, 3, 8⟩ = tagNr 2027 5 10 ∧ berichtBis kalender2026 ⟨2027, 3, 8⟩ = tagNr 2027 6 8 := by
  decide

/-- Fällt der sechzigste Tag auf den Nationalfeiertag (26. Oktober 2027), liegen die Grenzen einen Tag auseinander: Antrag am 27. Oktober offen, bis 9. November rechtzeitig, am 10. November offen, danach nicht mehr. -/
theorem amg_charge_antrag_feiertag :
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 8, 27⟩ ⟨2027, 10, 27⟩ .keine = .offen ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 8, 27⟩ ⟨2027, 11, 9⟩ .keine = .ja ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 8, 27⟩ ⟨2027, 11, 10⟩ .keine = .offen ∧
    bundesamtAntragRechtzeitig kalender2026 ⟨2027, 8, 27⟩ ⟨2027, 11, 11⟩ .keine = .nein := by
  decide +kernel

end AustrianLawLean.AMG.Charge
