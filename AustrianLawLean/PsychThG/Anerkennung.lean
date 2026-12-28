import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.PsychThG.Eintragung

/-!
# Anerkennung ausländischer Qualifikationen (§§ 28 bis 33, 35 PThG 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 28 `NOR40261799`, § 29 `NOR40261800`, § 30 `NOR40261801`, § 31 `NOR40261802`, § 32 `NOR40261803`, § 33 `NOR40261804`,
§ 35 `NOR40261806`, § 67 `NOR40271125`.

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 28 Abs 3 PThG 2024:** „innerhalb eines Monats den Empfang der Unterlagen zu bestätigen“; „Die Entscheidung über die
  Anerkennung hat innerhalb von vier Monaten ab Einlangen der vollständigen erforderlichen Dokumente“ zu erfolgen.
* **§ 28 Abs 5 PThG 2024:** „Bei einer Aussetzung des Verfahrens von länger als sechs Monaten sind bei Antragstellung auf
  Fortsetzung des Verfahrens“ neue Nachweise vorzulegen; „Unterbleibt ein Antrag auf Fortsetzung des Verfahrens, ist das
  Anerkennungsverfahren nach Ablauf von zwei Jahren ab Einbringung des Aussetzungsantrags formlos einzustellen.“
* **§ 28 Abs 6 PThG 2024:** „Die Berechtigung zur Berufsausübung der Psychotherapie entsteht erst mit Eintragung in die
  Berufsliste (Psychotherapie).“
* **§ 29 Abs 2 PThG 2024:** „Ein Anpassungslehrgang bedarf der schriftlichen Zustimmung der jeweiligen Ausbildungseinrichtung“.
* **§ 31 Abs 1 PThG 2024:** „Ein Anpassungslehrgang oder eine Eignungsprüfung, die mit „nicht bestanden“ beurteilt wird, darf
  höchstens zweimal wiederholt werden.“
* **§ 32 Abs 2 PThG 2024:** „Der Nachweis der Sprachkenntnisse kann entfallen, wenn eine der folgenden Voraussetzungen erfüllt ist“.
* **§ 33 Abs 1 Z 3 PThG 2024:** „Dem partiellen Zugang stehen keine zwingenden Gründe des Allgemeininteresses entgegen.“
* **§ 35 Abs 3 PThG 2024:** „wenn die Gleichwertigkeit der Urkunde mit dem dritten Ausbildungsabschnitt von einer
  Psychotherapeutischen Fachgesellschaft anerkannt wurde und allfällig vorgeschriebene Bedingungen erfüllt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

Seit 1. Jänner 2025 (§ 67 Abs 1), Stammfassung. Die Funktionen rechnen das geltende Recht; frühere Verfahren nach dem
Psychotherapiegesetz BGBl. Nr. 361/1990 sind nicht modelliert. `bestaetigungRechtzeitig`, `entscheidungRechtzeitig` und `zugangAm`
geben vor 2025 `none`; die übrigen Funktionen rechnen das geltende Recht ohne diese Prüfung. Vorausgesetzt ist ein ab 2025
gestellter Antrag: Am 1. Jänner 2025 anhängige Verfahren sind nach § 63 Abs 1 nach den bisherigen Bestimmungen fortzuführen (mit den
dort genannten Ausnahmen; zur Günstigkeit Abs 2); das prüft keine Funktion.

## Lesarten

* **Monats- und Viermonatsfrist der Behörde:** Ob ein Ende an einem freien Tag verschoben wird, ist `offen` (§ 33 Abs 2 AVG).
* **Aussetzung „länger als sechs Monate“:** vom Tag des Aussetzungsantrags bis zum Antrag auf Fortsetzung. Der Tag, an dem sich
  die sechs Monate vollenden, ist nicht länger.
* **Einstellung nach zwei Jahren (§ 28 Abs 5):** Wird am letzten Tag des Zeitraums noch die Fortsetzung beantragt, ist es
  rechtzeitig; eine Verschiebung eines freien letzten Tages ist `offen`.
* **Sprachnachweis (§ 32 Abs 2):** Der Nachweis „kann entfallen“; ob die Behörde dann darauf verzichten muss, ist offen. Anders
  als § 24 Abs 5 (`PsychThG.Eintragung`), wo die Sprachkenntnisse als nachgewiesen gelten.
* **Partieller Zugang:** Die Voraussetzungen der Z 1 bis 3 sind Wertungen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 beim OGH und beim VwGH mit ‚PThG 2024 §28‘, ‚§29‘, ‚§32‘, ‚§33‘ und ‚§35‘: keine Treffer. Die Judikatur zum
Vorgängergesetz wurde nur zu § 13 (Titel) im Modul `PsychThG.Berechtigung` herangezogen.

## Befunde

* **Berechtigt erst mit Eintragung (`berechtigt_erst_mit_eintragung`):** Weder die Anerkennung noch die bestandene
  Ausgleichsmaßnahme berechtigt.
* **Höchstens drei Versuche (`hoechstens_drei_versuche`):** Ein Antritt und zwei Wiederholungen; die Approbationsprüfung erlaubt
  dagegen drei Wiederholungen (§ 18 Abs 5, `PsychThG.Ausbildung`).

## Nicht modelliert

* Ob und welche Ausgleichsmaßnahmen vorzuschreiben sind (§ 27 Abs 4, `PsychThG.Eintragung`), die Inhalte der
  Eignungsprüfung (§ 30) und des Anpassungslehrgangs.
* @nicht-modelliert 20012578/p28/abs2: elektronische Einbringung, beglaubigte Kopien.
* @nicht-modelliert 20012578/p28/abs4: Verfahren über den einheitlichen Ansprechpartner.
* @nicht-modelliert 20012578/p28/abs7: Meldung gefälschter Nachweise an andere Staaten binnen drei Tagen.
* @nicht-modelliert 20012578/p28/abs8: Amtshilfe.
* @nicht-modelliert 20012578/p29/abs1: Gestalt des Anpassungslehrgangs, Bewertung.
* @nicht-modelliert 20012578/p30/abs1: Begriff der Eignungsprüfung.
* @nicht-modelliert 20012578/p30/abs2: Sachgebiete.
* @nicht-modelliert 20012578/p31/abs2: Bestätigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 29, 31, 32, 33, 35 PThG 2024 | `berechtigt_erst_mit_eintragung`, `hoechstens_drei_versuche`, `aussetzung_sechs_monate`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.PsychThG.Eintragung (nichtAelterAlsDreiMonate)

namespace AustrianLawLean.PsychThG.Anerkennung

/-- Inkrafttreten (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Die sechs Nachweise des § 28 Abs 1. -/
structure Unterlagen where
  staatsangehoerigkeit : Bool
  qualifikation : Bool
  gesundheit : Bool
  vertrauenswuerdigkeit : Bool
  keineUntersagung : Bool
  wohnsitzOderZustellungsbevollmaechtigter : Bool

/-- § 28 Abs 1: alle vorgelegt.
    @key 20012578/p28/abs1 -/
def vollstaendig (u : Unterlagen) : Bool :=
  u.staatsangehoerigkeit && u.qualifikation && u.gesundheit && u.vertrauenswuerdigkeit && u.keineUntersagung &&
    u.wohnsitzOderZustellungsbevollmaechtigter

/-- § 28 Abs 3 Satz 1: Empfangsbestätigung binnen eines Monats. `none` vor 2025.
    @key 20012578/p28/abs3/satz1 -/
def bestaetigungRechtzeitig (eingang bestaetigt : Datum) : Option Wertung :=
  if Datum.lt eingang inkraft then none
  else some (rechtzeitigMitOderOhneVerschiebung (eingang.plusMonate 1) bestaetigt)

/-- § 28 Abs 3 Satz 2: Entscheidung innerhalb von vier Monaten ab Einlangen der vollständigen Unterlagen.
    @key 20012578/p28/abs3/satz2 -/
def entscheidungRechtzeitig (vollstaendigEingelangt entschieden : Datum) : Option Wertung :=
  if Datum.lt vollstaendigEingelangt inkraft then none
  else some (rechtzeitigMitOderOhneVerschiebung (vollstaendigEingelangt.plusMonate 4) entschieden)

/-- § 28 Abs 5: Sind bei der Fortsetzung neue Nachweise nach Abs 1 Z 3 bis 5 vorzulegen (und bei Änderungen Z 1 und 6)?
    Nur bei einer Aussetzung von länger als sechs Monaten.
    @key 20012578/p28/abs5 -/
def neueNachweiseNoetig (aussetzungsantrag fortsetzungsantrag : Datum) : Bool :=
  Datum.lt (aussetzungsantrag.plusMonate 6) fortsetzungsantrag

/-- § 28 Abs 5 letzter Satz: Ist das Verfahren am Tag `tag` einzustellen? Ja, wenn die zwei Jahre abgelaufen sind und kein
    rechtzeitiger Fortsetzungsantrag vorliegt; ein verspäteter Antrag hindert die Einstellung nicht. `antrag` ist der Tag des
    Fortsetzungsantrags, `none`: keiner gestellt; ein Antrag nach dem Prüftag zählt am Prüftag noch nicht.
    @key 20012578/p28/abs5/s1 -/
def einzustellen (aussetzungsantrag tag : Datum) (antrag : Option Datum) : Wertung :=
  let ende := aussetzungsantrag.plusJahre 2
  match antrag with
  | some a => Wertung.nicht (rechtzeitigMitOderOhneVerschiebung ende (if Datum.lt tag a then tag else a))
  | none => Wertung.nicht (rechtzeitigMitOderOhneVerschiebung ende tag)

/-- § 28 Abs 6: Berechtigt ist erst, wer eingetragen ist; die erfüllte Ausgleichsmaßnahme eröffnet nur den Antrag.
    @key 20012578/p28/abs6 -/
def berechtigtZurAusuebung (_ausgleichErfuellt eingetragen : Bool) : Bool := eingetragen

/-- § 28 Abs 6: Antrag auf Eintragung möglich: ohne Ausgleichsmaßnahme ohnehin, sonst nach ihrer Erfüllung. -/
def antragNachAusgleichMoeglich (ausgleichVorgeschrieben erfuellt : Bool) : Bool := !ausgleichVorgeschrieben || erfuellt

/-! ## Anpassungslehrgang und Eignungsprüfung (§§ 29, 31) -/

/-- § 29 Abs 3: Die Zustimmung ist zu erteilen, sofern beide Voraussetzungen vorliegen.
    @key 20012578/p29/abs3 -/
def zustimmungZuErteilen (kompetenzenVermittelt anleitungGeeignet : Wertung) : Wertung :=
  Wertung.und kompetenzenVermittelt anleitungGeeignet

/-- § 29 Abs 2: Ist das Erfordernis der schriftlichen Zustimmung erfüllt? Notwendige, nicht hinreichende Voraussetzung des Lehrgangs.
    @key 20012578/p29/abs2 -/
def zustimmungErfuellt (zustimmung schriftlich : Bool) : Bool := zustimmung && schriftlich

/-- § 29 Abs 4: Nur Tätigkeiten in unmittelbarem Zusammenhang mit den zu erlernenden Kompetenzen. Die Bedingung ist notwendig:
    ohne Zusammenhang `nein`, mit Zusammenhang noch `offen` (Abs 1 und 5 sind nicht geprüft).
    @key 20012578/p29/abs4/satz1 -/
def taetigkeitImLehrgang (unmittelbarerZusammenhang : Wertung) : Wertung := Wertung.und unmittelbarerZusammenhang .offen

/-- § 29 Abs 4 Z 1, 2: Aufzeichnungen abgezeichnet (mit Kurzbeurteilung) und der Einrichtung vorgelegt.
    @key 20012578/p29/abs4 -/
def aufzeichnungenGenuegen (gefuehrt abgezeichnetMitKurzbeurteilung vorgelegt : Bool) : Bool :=
  gefuehrt && abgezeichnetMitKurzbeurteilung && vorgelegt

/-- § 29 Abs 5: nur unselbständig unter Anleitung und Aufsicht, mit eindeutigem Hinweis.
    @key 20012578/p29/abs5 -/
def ausuebungImLehrgang (unselbstaendig unterAufsicht hingewiesen : Bool) : Bool := unselbstaendig && unterAufsicht && hingewiesen

/-- § 31 Abs 1: Darf nochmals angetreten werden? `fehlversuche` ist die Zahl der mit „nicht bestanden“ beurteilten Antritte.
    @key 20012578/p31/abs1 -/
def nochEinAntritt (fehlversuche : Nat) : Bool := fehlversuche ≤ 2

/-! ## Gesundheit, Vertrauenswürdigkeit, Sprache (§ 32) -/

/-- § 32 Abs 1: ärztliches Zeugnis und Strafregisterbescheinigung dürfen bei Vorlage nicht älter als drei Monate sein. Dieselbe
    Frist wie § 24 (`Eintragung.nichtAelterAlsDreiMonate`).
    @key 20012578/p32/abs1 -/
def nachweiseFrisch (zeugnis register vorlage : Datum) : Wertung :=
  Wertung.und (nichtAelterAlsDreiMonate zeugnis vorlage) (nichtAelterAlsDreiMonate register vorlage)

/-- Die Sprachlage nach § 32 Abs 2. -/
structure Sprache where
  /-- Zertifikat B2 in Deutsch oder einer Charta-Sprache. -/
  zertifikatB2 : Bool
  /-- Die Sprachkenntnisse ergeben sich nachweislich aus den Personal- und Ausbildungsnachweisen. -/
  ausNachweisen : Wertung := .offen
  /-- psychotherapeutische Ausbildung, Studium oder Matura in einer dieser Sprachen (Z 1 bis 4). -/
  ausbildungOderSchuleInSprache : Bool

/-- § 32 Abs 2: Sind die Sprachkenntnisse nachgewiesen? Bei Z 1 bis 4 „kann“ der Nachweis entfallen (`offen`).
    @key 20012578/p32/abs2 -/
def sprachkenntnisseNachgewiesen (s : Sprache) : Wertung :=
  Wertung.oder (Wertung.ofBool s.zertifikatB2)
    (Wertung.oder s.ausNachweisen (if s.ausbildungOderSchuleInSprache then .offen else .nein))

/-! ## Partieller Berufszugang (§ 33) -/

/-- § 33 Abs 1 und 2: Die Behörde „hat“ zu gewähren, wenn alle Voraussetzungen erfüllt sind. Nach Abs 2 gelten die §§ 27 bis 31,
    daher auch die vollständigen Unterlagen des § 28 Abs 1.
    @key 20012578/p33/abs1
    @key 20012578/p33/abs2 -/
def partiellerZugang (u : Unterlagen) (teilQualifikationVollDort : Bool)
    (ausgleichWaereVolleAusbildung taetigkeitenTrennbar keineAllgemeininteressen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (vollstaendig u && teilQualifikationVollDort))
    (Wertung.und ausgleichWaereVolleAusbildung (Wertung.und taetigkeitenTrennbar keineAllgemeininteressen))

/-- § 33 Abs 3: unter der Bezeichnung des Herkunftsstaats mit Hinweis, gegebenenfalls zusätzlich der deutschen Bezeichnung laut
    Bescheid, und Information über den Umfang.
    @key 20012578/p33/abs3 -/
def partiellPflichtenErfuellt (herkunftsbezeichnung hinweisAufPartiell deutscheErforderlich deutscheGefuehrt umfangInformiert : Bool) :
    Bool :=
  herkunftsbezeichnung && hinweisAufPartiell && (!deutscheErforderlich || deutscheGefuehrt) && umfangInformiert

/-! ## Abschlüsse aus Drittstaaten (§ 35) -/

/-- Der ausländische Abschluss (nicht unter §§ 27 oder 33). -/
inductive Abschluss where
  | bachelorPsychotherapie
  | masterPsychotherapie
  | postgradualeFachausbildung
  deriving DecidableEq

/-- Zugang zu welchem Ausbildungsabschnitt? -/
inductive Abschnitt where
  | zweiter
  | dritter
  deriving DecidableEq

/-- § 35: `anerkannt` ist bei Studien die Anerkennung nach § 78 UG oder die Nostrifizierung nach § 90 UG, bei der Fachausbildung
    die Anerkennung der Gleichwertigkeit durch eine Fachgesellschaft samt erfüllten Bedingungen. `none`: kein Zugang nach § 35.
    @key 20012578/p35/abs1
    @key 20012578/p35/abs2
    @key 20012578/p35/abs3 -/
def zugang (a : Abschluss) (anerkannt : Bool) : Option Abschnitt :=
  if !anerkannt then none
  else match a with
    | .bachelorPsychotherapie => some .zweiter
    | .masterPsychotherapie | .postgradualeFachausbildung => some .dritter

/-- `zugang` für den Zugang am Tag `stichtag`; außen `none` vor dem Inkrafttreten. -/
def zugangAm (stichtag : Datum) (a : Abschluss) (anerkannt : Bool) : Option (Option Abschnitt) :=
  if Datum.lt stichtag inkraft then none else some (zugang a anerkannt)

example : zugangAm ⟨2024, 12, 31⟩ .masterPsychotherapie true = none ∧
    zugangAm ⟨2025, 1, 1⟩ .masterPsychotherapie true = some (some .dritter) := by decide

/-! ## Sätze -/

/-- Berechtigt ist, wer eingetragen ist, gleich was sonst erfüllt ist (entfaltet nur die Definition). -/
theorem berechtigt_erst_mit_eintragung (a : Bool) :
    berechtigtZurAusuebung a false = false ∧ berechtigtZurAusuebung a true = true := ⟨rfl, rfl⟩

/-- Ein Antritt und zwei Wiederholungen. -/
theorem hoechstens_drei_versuche : nochEinAntritt 0 = true ∧ nochEinAntritt 2 = true ∧ nochEinAntritt 3 = false := by
  decide

/-- Aussetzung: bis zum Ablauf der sechs Monate keine neuen Nachweise, am Tag danach schon. -/
theorem aussetzung_sechs_monate :
    neueNachweiseNoetig ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = false ∧ neueNachweiseNoetig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = true := by
  decide +kernel

/-- Zwei Jahre ab dem Aussetzungsantrag (15. Jänner 2027 bis 15. Jänner 2029, einem Montag). -/
theorem einstellung_zwei_jahre :
    einzustellen ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ none = .nein ∧ einzustellen ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ none = .ja ∧
    einzustellen ⟨2027, 1, 15⟩ ⟨2030, 1, 1⟩ (some ⟨2029, 1, 15⟩) = .nein ∧
    einzustellen ⟨2027, 1, 15⟩ ⟨2030, 1, 1⟩ (some ⟨2029, 1, 16⟩) = .ja := by decide +kernel

/-- Vier Monate ab den vollständigen Unterlagen: 1. März bis 1. Juli 2027. -/
theorem vier_monate :
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    entscheidungRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 7, 1⟩ = none := by decide +kernel

example : bestaetigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein := by decide +kernel

example : vollstaendig ⟨true, true, true, true, true, true⟩ = true ∧ vollstaendig ⟨true, true, true, true, true, false⟩ = false := by
  decide

example : nachweiseFrisch ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 2⟩ = .ja ∧
    nachweiseFrisch ⟨2027, 1, 4⟩ ⟨2026, 12, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

example : sprachkenntnisseNachgewiesen ⟨true, .nein, false⟩ = .ja ∧ sprachkenntnisseNachgewiesen ⟨false, .nein, true⟩ = .offen ∧
    sprachkenntnisseNachgewiesen ⟨false, .nein, false⟩ = .nein := by decide

example : partiellerZugang ⟨true, true, true, true, true, true⟩ true .ja .ja .ja = .ja ∧ partiellerZugang ⟨true, true, true, true, true, true⟩ true .ja .nein .ja = .nein ∧
    partiellerZugang ⟨true, true, true, true, true, true⟩ false .ja .ja .ja = .nein ∧
    partiellerZugang ⟨true, true, false, true, true, true⟩ true .ja .ja .ja = .nein := by decide
example : partiellPflichtenErfuellt true true false false true = true ∧ partiellPflichtenErfuellt true true true false true = false := by
  decide

example : zugang .bachelorPsychotherapie true = some .zweiter ∧ zugang .masterPsychotherapie true = some .dritter ∧
    zugang .postgradualeFachausbildung true = some .dritter ∧ zugang .masterPsychotherapie false = none := by decide

example : zustimmungZuErteilen .ja .ja = .ja ∧ zustimmungErfuellt true false = false ∧
    taetigkeitImLehrgang .nein = .nein ∧ taetigkeitImLehrgang .ja = .offen ∧ aufzeichnungenGenuegen true true false = false ∧
    ausuebungImLehrgang true true false = false ∧ antragNachAusgleichMoeglich true false = false := by decide

end AustrianLawLean.PsychThG.Anerkennung
