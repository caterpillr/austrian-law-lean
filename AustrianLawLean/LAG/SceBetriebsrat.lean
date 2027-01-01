import AustrianLawLean.LAG.SceVerhandlung
import AustrianLawLean.ArbVG.SeBefugnisse235
import AustrianLawLean.ArbVG.SeBetriebsrat232

/-!
# Landarbeitsgesetz 2021: SCE-Betriebsrat kraft Gesetzes (§§ 394 bis 405 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 394 (`NOR40233013`), § 395 (`NOR40233014`), § 396 (`NOR40233015`), § 397 (`NOR40233016`), § 398 (`NOR40233017`), § 399 (`NOR40233018`), § 400 (`NOR40233019`), § 401 (`NOR40233020`), § 402 (`NOR40233021`), § 403 (`NOR40233022`), § 404 (`NOR40233023`), § 405 (`NOR40233024`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 399 Abs 1 Satz 1:** „Die Tätigkeitsdauer des SCE-Betriebsrates beträgt fünf Jahre.“
* **§ 399 Abs 6:** „In den Fällen des Abs. 5 Z 2 bis 5 ist § 385 Abs. 3 anzuwenden.“

## Rechtsprechung

Wie bei den §§ 370 bis 381: keine Treffer in der RIS-Justiz, abgerufen am 2027-01-01. VwGH und VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

§§ 394 bis 405 folgen den §§ 232 bis 243 ArbVG; dort wird gerechnet. Abweichend: § 396 Abs 1 verweist auf § 295 Abs 4 LAG (dort § 53 Abs 4 ArbVG); § 399 Abs 6 verweist richtig auf Abs 5 (§ 237 Abs 6 ArbVG nennt Abs 4); § 402 Abs 3 nennt die Generalversammlung statt der Hauptversammlung.

## Nicht modelliert

* `@nicht-modelliert 20011524/p395/abs1/satz2: Anwendung des § 377 Abs 3 bis 5 auf den Betriebsrat`
* `@nicht-modelliert 20011524/p397/abs1/satz4: Unterrichtung ‚unverzüglich‘; die Strafe dafür ist in LAG.Behoerden gerechnet`
* `@nicht-modelliert 20011524/p397/abs2/satz2: Beauftragung anderer Mitglieder, ohne Bedingung`
* `@nicht-modelliert 20011524/p397/abs3/satz2: möglicher Inhalt der Geschäftsordnung`
* `@nicht-modelliert 20011524/p397/abs3/z1: möglicher Inhalt der Geschäftsordnung`
* `@nicht-modelliert 20011524/p397/abs3/z2: möglicher Inhalt der Geschäftsordnung`
* `@nicht-modelliert 20011524/p397/abs3/z3: möglicher Inhalt der Geschäftsordnung`
* `@nicht-modelliert 20011524/p397/abs4/satz1: Recht auf eine vorbereitende Sitzung, ohne Bedingung`
* `@nicht-modelliert 20011524/p397/abs4/satz2: Recht auf Sachverständige, ohne Bedingung`
* `@nicht-modelliert 20011524/p402/abs1/satz2: Mitteilung an die örtlichen Geschäftsleitungen`
* `@nicht-modelliert 20011524/p403/abs1/satz3: Vorrechte des Organs bleiben unberührt`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 394 bis 405 LAG (SCE-Betriebsrat kraft Gesetzes, engerer Ausschuss, Unterrichtung und Anhörung) | `lag_sceBr_kraftGesetzes`, `lag_sceBr_dauer`, `lag_sceBr_sondersitzung`

namespace AustrianLawLean.LAG.SceBetriebsrat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.SeBetriebsrat232 (SeBrKandidat Dauerende BrEnde BrMitgliedEnde Verhandler seBrKraftGesetzes seHauptstueckGilt seBrSitze seBrNeuZusammensetzen
  seEntsendbar234 seBrDauerJahre seBrBeginn seBrEnde seBrEndetVorzeitig seBrNeuBilden seBrMitgliedAb seBrNachbesetzung seUeberpruefungstag seBeschlussFaellig
  seVerhandlerNachBeschluss seGesetzGiltWeiter)
open AustrianLawLean.ArbVG.SeBefugnisse235 (Vertreter Vorbereitung Thema Treffen seDarfEinladen seBrVorsitzGewaehlt seVertreter seGeschaeftsordnung seBrBeschluss
  seAusschussFehlerhaft seTeilnehmer seBrKosten seAnhoerungsrecht seJahressitzungOffen seThemaUmfasst seUnterrichtungAussergewoehnlich seSondersitzung seTreffendesGremium
  seWeiteresTreffen seBelegschaftInformieren)
open AustrianLawLean.ArbVG.SeBeschluesse221 (Kosten)
open AustrianLawLean.ArbVG.SeSitze215 (Staatenzahlen)
open AustrianLawLean.LAG.SceGeltung (lag_sceAb)

/-! ## Errichtung, Zusammensetzung, Entsendung (§§ 394 bis 396) -/

/-- § 394 Abs 1: Ist ein SCE-Betriebsrat kraft Gesetzes zu errichten? Bei Vereinbarung, oder wenn die Frist ohne Vereinbarung und ohne Abbruchbeschluss abläuft.
    @key 20011524/p394/abs1/satz1, 20011524/p394/abs1/z1, 20011524/p394/abs1/z2, 20011524/p394/abs1/s1 -/
def lag_sceBrKraftGesetzes (vereinbart fristOhneVereinbarung abbruchbeschluss wiederaufnahmeGescheitert : Bool) : Bool :=
  seBrKraftGesetzes vereinbart fristOhneVereinbarung abbruchbeschluss wiederaufnahmeGescheitert

/-- § 394 Abs 2: Gelten die Bestimmungen des Unterabschnitts? Bei einer Vereinbarung nur, wenn sie das anordnet.
    @key 20011524/p394/abs2 -/
def lag_sceBrUnterabschnittGilt (vereinbarungBesteht vereinbarungOrdnetAn : Bool) : Bool := seHauptstueckGilt vereinbarungBesteht vereinbarungOrdnetAn

/-- § 395 Abs 1: Sitze je Staat, je angefangene 10 % einer.
    @key 20011524/p395/abs1/satz1 -/
def lag_sceBrSitze (jeStaat : List Nat) : List Nat := seBrSitze jeStaat

/-- § 395 Abs 2: Neu zusammensetzen, wenn sich die Sitze ändern.
    @key 20011524/p395/abs2/satz1, 20011524/p395/abs2/satz2 -/
def lag_sceBrNeuZusammensetzen (bisher neu : Staatenzahlen) : Bool := seBrNeuZusammensetzen bisher neu

/-- § 396 Abs 1: Kann die Person entsandt werden? Gewerkschaftsvertreter nur als Betriebsratsmitglied nach § 295 Abs 4.
    @key 20011524/p396/abs1 -/
def lag_sceBrEntsendbar (unterabschnittGilt : Wertung) (ohneBetriebsrat : Bool) (p : SeBrKandidat) : Wertung := seEntsendbar234 unterabschnittGilt ohneBetriebsrat p

/-- § 396 Abs 2: Wem ist das benannte Mitglied bekanntzugeben? Dem Organ der Genossenschaft, beim Verhandlungsgremium den beteiligten juristischen Personen.
    @key 20011524/p396/abs2 -/
def lag_sceBrBekanntgabeAn (sceBetriebsrat : Bool) : AustrianLawLean.ArbVG.SeBetriebsrat232.Empfaenger :=
  AustrianLawLean.ArbVG.SeBetriebsrat232.seBekanntgabeAn sceBetriebsrat

/-! ## Konstituierung und Geschäftsführung (§§ 397, 398) -/

/-- § 397 Abs 1: Wer darf zur konstituierenden Sitzung einladen? Das Organ, bei Säumnis jedes Mitglied.
    @key 20011524/p397/abs1/satz1, 20011524/p397/abs1/satz2 -/
def lag_sceBrDarfEinladen (istOrgan istMitglied : Bool) (organSaeumig : Wertung) : Wertung := seDarfEinladen istOrgan istMitglied organSaeumig

/-- § 397 Abs 1 Satz 3: Vorsitzende Person und mindestens eine Stellvertretung.
    @key 20011524/p397/abs1/satz3 -/
def lag_sceBrVorsitzGewaehlt (vorsitzende stellvertreter : Nat) : Bool := seBrVorsitzGewaehlt vorsitzende stellvertreter

/-- § 397 Abs 2 Satz 1: Wer vertritt den Betriebsrat nach außen?
    @key 20011524/p397/abs2/satz1 -/
def lag_sceBrVertreter (goBestimmtAnderes vorsitzVerhindert : Bool) : Vertreter := seVertreter goBestimmtAnderes vorsitzVerhindert

/-- § 397 Abs 3 Satz 1: Geschäftsordnung mit der Mehrheit der Mitglieder. `none`: unmögliche Zahlen.
    @key 20011524/p397/abs3/satz1 -/
def lag_sceBrGeschaeftsordnung (dafuer mitglieder : Nat) : Option Bool := seGeschaeftsordnung dafuer mitglieder

/-- § 397 Abs 4 Satz 3 und 4: Beschlussfähig mit der Hälfte, Beschluss mit einfacher Mehrheit der abgegebenen Stimmen.
    @key 20011524/p397/abs4/satz3, 20011524/p397/abs4/satz4 -/
def lag_sceBrBeschluss (mitglieder anwesend dafuer abgegeben : Nat) : Option Bool := seBrBeschluss mitglieder anwesend dafuer abgegeben

/-- § 398: Engerer Ausschuss: eine vorsitzende und höchstens zwei weitere Personen, wenn die Mitgliederzahl es rechtfertigt.
    @key 20011524/p398/t1/satz1
    @nicht-modelliert 20011524/p398/t1/satz2: Aufgaben des Ausschusses; seine Beschlüsse rechnet `lag_sceBrBeschluss` -/
def lag_sceBrAusschussFehlerhaft (rechtfertigt : Wertung) (gewaehlt : Bool) (weitere : Nat) : Wertung := seAusschussFehlerhaft rechtfertigt gewaehlt weitere

/-! ## Tätigkeitsdauer (§ 399) -/

/-- § 399 Abs 1: Tätigkeitsdauer in Jahren (fünf). `none`: Konstituierung vor dem 1. Juli 2021.
    @key 20011524/p399/abs1/satz1 -/
def lag_sceBrDauerJahre (konstituiert : Datum) : Option Nat := if Datum.lt konstituiert lag_sceAb then none else seBrDauerJahre konstituiert

/-- § 399 Abs 1 Satz 2: Beginn mit der Konstituierung oder mit Ablauf des früheren Betriebsrats.
    @key 20011524/p399/abs1/satz2 -/
def lag_sceBrBeginn (konstituiert : Datum) (frueheresEnde : Option Datum) : Datum := seBrBeginn konstituiert frueheresEnde

/-- § 399 Abs 2 und 3: Endet die Dauer vorzeitig? `none`: unmögliche Stimmenzahlen.
    @key 20011524/p399/abs2/satz1, 20011524/p399/abs2/z1, 20011524/p399/abs2/z2, 20011524/p399/abs2/z3, 20011524/p399/abs2/z4 -/
def lag_sceBrEndetVorzeitig (e : BrEnde) : Option Bool := seBrEndetVorzeitig e

/-- § 399 Abs 3: Ist ein neuer Betriebsrat zu bilden? Nach Rücktritt oder Ungültigerklärung.
    @key 20011524/p399/abs3 -/
def lag_sceBrNeuBilden (e : BrEnde) : Option Bool := seBrNeuBilden e

/-- § 399 Abs 4: Mitgliedschaft ab Bekanntgabe des Entsendungsbeschlusses.
    @key 20011524/p399/abs4 -/
def lag_sceBrMitgliedAb (bekanntgabe tag : Datum) : Bool := seBrMitgliedAb bekanntgabe tag

/-- § 399 Abs 5 und 6: Ist nachzubesetzen? Bei den Gründen Z 2 bis 5.
    @key 20011524/p399/abs5/satz1, 20011524/p399/abs5/z1, 20011524/p399/abs5/z2, 20011524/p399/abs5/z3, 20011524/p399/abs5/z4, 20011524/p399/abs5/z5, 20011524/p399/abs6 -/
def lag_sceBrNachbesetzung (e : BrMitgliedEnde) : Bool := seBrNachbesetzung e

/-! ## Kosten und Befugnisse (§§ 400 bis 404) -/

/-- § 400: Trägt die Genossenschaft die Kosten des Betriebsrats und des Ausschusses (wie § 386)?
    @key 20011524/p400/t1 -/
def lag_sceBrKosten (k : Kosten) (erforderlich : Wertung) : Wertung := seBrKosten k erforderlich

/-- § 401: Recht auf Unterrichtung und Anhörung zu Interessen der Beschäftigten.
    @key 20011524/p401/t1 -/
def lag_sceBrAnhoerungsrecht (interessen : Wertung) (betrifftSceOderAnderswo uebersteigtBefugnisse : Bool) : Wertung :=
  seAnhoerungsrecht interessen betrifftSceOderAnderswo uebersteigtBefugnisse

/-- § 402 Abs 1: Ist die jährliche Sitzung noch offen? Bei abweichender Vereinbarung entscheidet diese.
    @key 20011524/p402/abs1/satz1 -/
def lag_sceBrJahressitzungOffen (abweichendeVereinbarung : Bool) (sitzungenImJahr : Nat) : Wertung := seJahressitzungOffen abweichendeVereinbarung sitzungenImJahr

/-- § 402 Abs 2: Ist das Thema erfasst?
    @key 20011524/p402/abs2 -/
def lag_sceBrThemaUmfasst (t : Thema) : Wertung := seThemaUmfasst t

/-- Unterlagen des § 402 Abs 3. -/
inductive Unterlage where
  | tagesordnungOrgan
  /-- Unterlage, die der Generalversammlung vorgelegt wird. -/
  | generalversammlung
  | sonstige
  deriving DecidableEq, Repr

/-- § 402 Abs 3: Ist die Unterlage zu übermitteln? Bei anderen Unterlagen ordnet der Absatz nichts an.
    @key 20011524/p402/abs3 -/
def lag_sceBrUnterlage : Unterlage → Wertung
  | .tagesordnungOrgan => ja
  | .generalversammlung => ja
  | .sonstige => offen

/-- § 403 Abs 1 Satz 1: Unterrichtung ehest möglich bei außergewöhnlichen Umständen mit erheblichen Auswirkungen.
    @key 20011524/p403/abs1/satz1 -/
def lag_sceBrUnterrichtungAussergewoehnlich (umstaende auswirkungen : Wertung) : Wertung := seUnterrichtungAussergewoehnlich umstaende auswirkungen

/-- § 403 Abs 1 Satz 2: Anspruch auf Sondersitzung nur auf Antrag.
    @key 20011524/p403/abs1/satz2 -/
def lag_sceBrSondersitzung (umstaende auswirkungen : Wertung) (antrag : Bool) : Wertung := seSondersitzung umstaende auswirkungen antrag

/-- § 403 Abs 1 und 2: Welches Gremium trifft sich? Der engere Ausschuss nur, wenn der Betriebsrat das beschließt; betroffene Mitglieder dürfen teilnehmen. `none`: unmögliche Zahlen.
    @key 20011524/p403/abs2 -/
def lag_sceBrTeilnehmer (v : Vorbereitung) (aussergewoehnlicheUmstaende : Bool) : Option Nat := seTeilnehmer v aussergewoehnlicheUmstaende

/-- § 403 Abs 1 Satz 2: Ausschuss oder Betriebsrat. -/
def lag_sceBrTreffendesGremium (ausschussBeschlossen : Bool) : Treffen := seTreffendesGremium ausschussBeschlossen

/-- § 403 Abs 3: Weiteres Treffen, wenn das Organ nicht im Einklang mit der Stellungnahme handeln will.
    @key 20011524/p403/abs3 -/
def lag_sceBrWeiteresTreffen (organHandeltImEinklang : Bool) : Bool := seWeiteresTreffen organHandeltImEinklang

/-- § 404: Informieren die Mitglieder die örtlichen Vertretungen? Unbeschadet der Verschwiegenheitspflicht.
    @key 20011524/p404/t1 -/
def lag_sceBrBelegschaftInformieren (verschwiegenheitspflicht : Bool) : Wertung := seBelegschaftInformieren verschwiegenheitspflicht

/-! ## Beschluss über neue Verhandlungen (§ 405) -/

/-- § 405 Abs 1: Ist der Beschluss fällig? Fünf Jahre nach der Konstituierung oder unverzüglich bei wesentlicher Änderung.
    @key 20011524/p405/abs1/satz1, 20011524/p405/abs1/z1, 20011524/p405/abs1/z2, 20011524/p405/abs1/s1 -/
def lag_sceBrBeschlussFaellig (konstituiert tag : Datum) (wesentlicheAenderung : Wertung) : Wertung :=
  if Datum.lt konstituiert lag_sceAb then offen else seBeschlussFaellig konstituiert tag wesentlicheAenderung

/-- § 405 Abs 2 Satz 1: Wer verhandelt nach dem Beschluss?
    @key 20011524/p405/abs2/satz1 -/
def lag_sceBrVerhandler (verhandelnBeschlossen : Bool) : Verhandler := seVerhandlerNachBeschluss verhandelnBeschlossen

/-- § 405 Abs 2 Satz 2: Gelten die Bestimmungen weiter? Ohne Beschluss oder ohne Vereinbarung.
    @key 20011524/p405/abs2/satz2 -/
def lag_sceBrGesetzGiltWeiter (verhandelnBeschlossen vereinbarungZustande : Bool) : Bool := seGesetzGiltWeiter verhandelnBeschlossen vereinbarungZustande

/-! ## Sätze -/

/-- Ohne Vereinbarung und Abbruchbeschluss gibt es den SCE-Betriebsrat; eine Vereinbarung verdrängt den Unterabschnitt. -/
theorem lag_sceBr_kraftGesetzes :
    lag_sceBrKraftGesetzes false true false false = true ∧ lag_sceBrKraftGesetzes false true true false = false ∧
    lag_sceBrUnterabschnittGilt true false = false := by decide

/-- Fünf Jahre; vor dem 1. Juli 2021 keine Antwort. -/
theorem lag_sceBr_dauer :
    lag_sceBrDauerJahre ⟨2027, 3, 1⟩ = some 5 ∧ lag_sceBrDauerJahre ⟨2021, 6, 30⟩ = none ∧ lag_sceBrDauerJahre ⟨2021, 7, 1⟩ = some 5 := by decide +kernel

/-- Beschluss fünf Jahre nach der Konstituierung: Am Vortag ist er noch nicht fällig. -/
theorem lag_sceBr_beschluss :
    lag_sceBrBeschlussFaellig ⟨2022, 3, 1⟩ ⟨2027, 2, 28⟩ nein = nein ∧ lag_sceBrBeschlussFaellig ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ nein = ja ∧
    lag_sceBrBeschlussFaellig ⟨2021, 6, 30⟩ ⟨2027, 3, 1⟩ nein = offen := by decide +kernel

/-- Eine Sondersitzung braucht den Antrag; Unterlagen der Generalversammlung sind zu übermitteln. -/
theorem lag_sceBr_sondersitzung :
    lag_sceBrSondersitzung ja ja true = ja ∧ lag_sceBrSondersitzung ja ja false = nein ∧ lag_sceBrUnterlage .generalversammlung = ja ∧
    lag_sceBrUnterlage .sonstige = offen ∧ lag_sceBrBeschluss 9 5 3 5 = some true ∧ lag_sceBrBeschluss 9 4 3 4 = some false := by decide

/-- Übernommene Regeln der §§ 395 bis 399 an unterscheidenden Eingaben. -/
theorem lag_sceBr_organisation_faelle :
    lag_sceBrNeuZusammensetzen [("AT", 500), ("DE", 500)] [("AT", 510), ("DE", 500)] = true ∧
    lag_sceBrNeuZusammensetzen [("AT", 500), ("DE", 500)] [("AT", 501), ("DE", 501)] = false ∧
    lag_sceBrEntsendbar ja false .betriebsratsmitglied = ja ∧ lag_sceBrEntsendbar ja true .betriebsratsmitglied = offen ∧
    lag_sceBrEntsendbar ja false .sonstige = nein ∧ lag_sceBrEntsendbar nein false .sonstige = offen ∧
    lag_sceBrBekanntgabeAn true ≠ lag_sceBrBekanntgabeAn false ∧
    lag_sceBrDarfEinladen true false nein = ja ∧ lag_sceBrDarfEinladen false true offen = offen ∧ lag_sceBrDarfEinladen false false ja = nein ∧
    lag_sceBrVorsitzGewaehlt 1 2 = true ∧ lag_sceBrVorsitzGewaehlt 2 1 = false ∧
    lag_sceBrVertreter false false = .vorsitzender ∧ lag_sceBrVertreter false true = .stellvertreter ∧ lag_sceBrVertreter true false = .nachGeschaeftsordnung ∧
    lag_sceBrGeschaeftsordnung 5 9 = some true ∧ lag_sceBrGeschaeftsordnung 4 9 = some false ∧
    lag_sceBrAusschussFehlerhaft ja true 2 = nein ∧ lag_sceBrAusschussFehlerhaft nein true 3 = ja ∧ lag_sceBrAusschussFehlerhaft nein false 3 = nein ∧
    lag_sceBrMitgliedAb ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ lag_sceBrMitgliedAb ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by decide +kernel

/-- Übernommene Regeln der §§ 400 bis 405 an unterscheidenden Eingaben. -/
theorem lag_sceBr_befugnisse_faelle :
    lag_sceBrAnhoerungsrecht ja true false = ja ∧ lag_sceBrAnhoerungsrecht nein false true = ja ∧ lag_sceBrAnhoerungsrecht ja false false = nein ∧
    lag_sceBrAnhoerungsrecht nein true false = nein ∧
    lag_sceBrJahressitzungOffen false 0 = ja ∧ lag_sceBrJahressitzungOffen false 1 = nein ∧ lag_sceBrJahressitzungOffen true 0 = offen ∧
    lag_sceBrUnterlage .generalversammlung = ja ∧ lag_sceBrUnterlage .sonstige = offen ∧
    lag_sceBrUnterrichtungAussergewoehnlich ja ja = ja ∧ lag_sceBrUnterrichtungAussergewoehnlich ja nein = nein ∧
    lag_sceBrUnterrichtungAussergewoehnlich nein ja = nein ∧
    lag_sceBrTeilnehmer ⟨3, 4, 2⟩ true = some 5 ∧ lag_sceBrTeilnehmer ⟨3, 4, 0⟩ false = some 3 ∧
    lag_sceBrTreffendesGremium true = .engererAusschuss ∧ lag_sceBrTreffendesGremium false = .seBetriebsrat ∧
    lag_sceBrWeiteresTreffen false = true ∧ lag_sceBrWeiteresTreffen true = false ∧
    lag_sceBrBelegschaftInformieren false = ja ∧ lag_sceBrBelegschaftInformieren true = offen ∧
    lag_sceBrBeschlussFaellig ⟨2024, 3, 1⟩ ⟨2029, 3, 1⟩ nein = ja ∧ lag_sceBrBeschlussFaellig ⟨2024, 3, 1⟩ ⟨2029, 2, 28⟩ nein = nein ∧
    lag_sceBrBeschlussFaellig ⟨2021, 6, 30⟩ ⟨2029, 3, 1⟩ ja = offen ∧
    lag_sceBrVerhandler true = .seBetriebsrat ∧ lag_sceBrVerhandler false = .keiner ∧
    lag_sceBrGesetzGiltWeiter false true = true ∧ lag_sceBrGesetzGiltWeiter true false = true ∧ lag_sceBrGesetzGiltWeiter true true = false := by
  decide +kernel

/-- Erster Tag, Tagesordnung und Empfänger der Bekanntgabe. -/
theorem lag_sceBr_erster_tag :
    lag_sceBrBeschlussFaellig ⟨2021, 7, 1⟩ ⟨2026, 7, 2⟩ nein = ja ∧ lag_sceBrUnterlage .tagesordnungOrgan = ja ∧
    lag_sceBrBekanntgabeAn true = .organDerSe ∧ lag_sceBrBekanntgabeAn false = .beteiligteGesellschaften := by decide +kernel

end AustrianLawLean.LAG.SceBetriebsrat
