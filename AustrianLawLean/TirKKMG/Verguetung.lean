import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Krisen- und Katastrophenmanagementgesetz 2025: Vergütung und Antragsfristen (§ 26)

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20001011, Krisen- und
Katastrophenmanagementgesetz 2025, Tiroler; geltend seit 1. Mai 2025 laut RIS-Index, § 33 Abs 1). § 26 in der Fassung LTI40052607 seit
1. September 2025 (frühere Fassung LTI40052139 vom 1. Mai bis 31. August 2025). Dokumentnummern in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 26 Abs 1 lit a und b** (`LTI40052607`, gekürzt): „Die Gemeinde hat: a) den Mitgliedern der Gemeinde-Einsatzleitung, den Mitgliedern von Organisationen nach § 17 Abs. 1 lit. b sowie den nach § 17 Abs. 1 lit. d zur unentgeltlichen Hilfeleistung herangezogenen Personen den bei der Durchführung der Abwehr und der Bekämpfung von örtlichen Katastrophen entstandenen Verdienstentgang zu vergüten, b) die durch Anordnungen nach § 18 Abs. 2 lit. c und f bei der Durchführung der Abwehr und der Bekämpfung von örtlichen Katastrophen verursachten Vermögensnachteile und entstandenen Schäden zu vergüten, […]“
* **§ 26 Abs 1 lit c** (`LTI40052607`, gekürzt): „den Trägern der Feuerwehren und Organisationen nach § 17 Abs. 1 lit. b die bei der Durchführung der Abwehr und der Bekämpfung von örtlichen Katastrophen entstandenen Schäden an Fahrzeugen, Geräten, Werkzeugen und Ausrüstungsgegenständen zu vergüten.“
* **§ 26 Abs 3** (`LTI40052607`, gekürzt): „Das Land Tirol hat: a) den Mitgliedern der Bezirks-Einsatzleitung und der Landes-Einsatzleitung, den Mitgliedern von Organisationen nach § 17 Abs. 1 lit. b sowie den nach § 17 Abs. 1 lit. d zur unentgeltlichen Hilfeleistung herangezogenen Personen den bei der Durchführung der Abwehr und der Bekämpfung von gemeindeüberschreitenden oder bezirksüberschreitenden Katastrophen entstandenen Verdienstentgang zu vergüten, b) die durch Anordnungen nach § 18 Abs. 2 lit. c und f […] verursachten Vermögensnachteile und entstandenen Schäden zu vergüten.“
* **§ 26 Abs 2** (`LTI40052607`): „Die Mitglieder der Lawinenkommission haben gegenüber der Gemeinde a) Anspruch auf Ersatz der notwendigen Barauslagen einschließlich der Fahrtkosten sowie auf eine im Verhältnis zum Zeitaufwand angemessene Vergütung für ihre Mühewaltung und b) im Fall der Teilnahme an Schulungen nach § 15 Anspruch auf Ersatz des entgangenen Verdienstes und der notwendigen Barauslagen einschließlich der Fahrtkosten, es sei denn, dass die Tätigkeit als Mitglied der Lawinenkommission im Rahmen eines Dienstverhältnisses zur Gemeinde oder zu einem Unternehmen im Eigentum der Gemeinde erfolgt.“
* **§ 26 Abs 4** (`LTI40052607`): „Eine Vergütung nach den Abs. 1, 2 und 3 gebührt nur auf Antrag. Anträge nach Abs. 1 und 3 sind bei sonstigem Verlust des Anspruches binnen acht Wochen nach der Beendigung des Einsatzes bei der für die Durchführung der Abwehr und der Bekämpfung der Katastrophe zuständigen Behörde einzubringen. Anträge nach Abs. 2 sind bei sonstigem Verlust des Anspruches längstens innerhalb eines Jahres nach dem Eintritt des Verdienstentganges bzw. dem Entstehen der Barauslagen einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. 12. 2026 beim RIS nach der Norm ‚Krisen- und Katastrophenmanagementgesetz‘ (Rechtssätze bei VwGH und
Landesverwaltungsgerichten, Entscheidungstexte bei VwGH und Landesverwaltungsgerichten): keine Treffer. Das Modul stützt sich auf keine
Entscheidung.

## Befunde

* **Feuerwehrschäden bei überschreitenden Katastrophen: nicht geregelt (`Anspruch.besteht`, Beispiel)**: § 26 Abs 1 lit c nennt die Gemeinde als Zahlerin, Abs 3 nur die Verdienstentgänge und Anordnungsschäden (lit a und b). Das Gesetz schweigt für gemeindeüberschreitende Katastrophen. Das Modell antwortet dort `offen`, nicht `nein`: Schweigen ist keine Verneinung.
* **Der Verdienstentgang nach lit a ist nur für die aufgezählten Personen (`anspruch_verdienstentgang`)**: Abs 1 lit a und Abs 3 lit a sind abschließende Aufzählungen. Wer nicht dazugehört, hat keinen Anspruch nach diesem Satz, `nein`. Bei einer Beschlagnahme umfasst die Vergütung nach Abs 6 Satz 3 außerdem den Verdienstentgang durch den Entzug der Benützung; das ist ein Anordnungsschaden, nicht lit a.
* **Achtwöchige Antragsfrist (`antragAchtWochenRechtzeitig`)**: Die Frist nach Abs 4 Satz 2 rechnet das Modell mit 56 Tagen ab dem Tag der Beendigung des Einsatzes (`Datum.plusTage`, Lesart: der Beendigungstag zählt nicht mit). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, rückt es auf den nächsten Werktag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb, VwGH 95/18/0786, gleich; am 24. Dezember und am Karfreitag `offen`). Eingabe ist der Tag des Einlangens. Die Jahresfrist des Abs 4 Satz 3 rechnet `antragJahrRechtzeitig`.
* **Lawinenkommission (`kommission_dienstverhaeltnis`, `antrag_jahr_grenze`)**: Der Ausschluss bei einem Dienstverhältnis (Abs 2 Schlussteil) gilt für alle vier Posten; der Antrag ist innerhalb eines Jahres ab Entstehen zu stellen. Abs 2 stand schon in der Fassung seit 1. Mai 2025 (LTI40052139); neu seit 1. September 2025 (LTI40052607) sind das Antragserfordernis für Abs 2 und die Jahresfrist. Für die Vergütung für Mühewaltung nennt Abs 4 keinen Fristbeginn: Nach Ablauf eines Jahres bleibt das Ergebnis dort `offen`.
* **Vor dem 1. September 2025 (`antragAchtWochenRechtzeitig`)**: Für Einsätze, die vor dem 1. September 2025 endeten, gilt die frühere Fassung. Das Modell antwortet dort `offen`.

## Geltungsbeginn

§ 26 gilt in der Fassung LTI40052607 seit 1. September 2025 (Stichtag `stichtag`; RIS-Index: frühere Fassung LTI40052139 vom 1. Mai bis 31. August 2025). Für Einsätze, die bis 31. August 2025 endeten, antwortet das Modell `offen` (`antragAchtWochenRechtzeitig`). Gelesen: § 17, § 18, § 26, § 28, § 33 im RIS-Volltext.

## Nicht modelliert

* Wer die Vergütung festsetzt (Abs 5, Bescheid der zuständigen Behörde) und die Zuständigkeit der Bezirks- und Landes-Einsatzleitung im Einzelnen.
* Die Höhe: der Verdienstentgang „durch entsprechende Belege nachgewiesen“ (Abs 6), die Wertminderung bei Beschlagnahme und die Instandsetzungskosten; keine Rechnung.
* Abs 2: die Höhe der angemessenen Vergütung und der Barauslagen.
* Der Begriff „Einsatz“ (Beginn und Beendigung) und „örtlich“ (Gemeinde-, Bezirks- oder Landesebene): als Eingabe angenommen (`Ebene`, `Ende des Einsatzes`).
* § 17 Abs 1 lit b und d (wer zu Organisationen oder zur Hilfeleistung herangezogen ist): als Eingabe „berechtigt“.
* Die Frist des § 26 Abs 4 Satz 2 bei Anordnungen, die erst nach dem Einsatz bekannt werden: nicht geprüft.
* § 32 gilt ab 1. Jänner 2027 in anderer Fassung (angekündigt im RIS-Index); er ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 26 Tiroler Krisen- und Katastrophenmanagementgesetz 2025 | `anspruch_verdienstentgang`, `antrag_grenze_tirKKMG`, `antrag_jahr_grenze`

namespace AustrianLawLean.TirKKMG.Verguetung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Wer die Vergütung schuldet: die Gemeinde bei örtlichen Katastrophen (Abs 1), das Land bei gemeindeüberschreitenden oder
    bezirksüberschreitenden (Abs 3). Tatsache, Eingabe. -/
inductive Ebene where
  /-- Örtliche Katastrophe: die Gemeinde zahlt (Abs 1). -/
  | ortlich
  /-- Gemeinde- oder bezirksüberschreitende Katastrophe: das Land zahlt (Abs 3). -/
  | ueberschreitend
  deriving DecidableEq, Repr

/-- Die Gruppen, für die § 26 einen Anspruch nennt. -/
inductive Kategorie where
  /-- Verdienstentgang der aufgezählten Personen (Abs 1 lit a, Abs 3 lit a). -/
  | verdienstentgang
  /-- Vermögensnachteile und Schäden durch Anordnungen nach § 18 Abs 2 lit c und f (Abs 1 lit b, Abs 3 lit b). -/
  | anordnungsschaden
  /-- Schäden an Fahrzeugen und Geräten der Feuerwehren und Organisationen (Abs 1 lit c). -/
  | feuerwehrschaden
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Anspruch nach § 26. Alle Felder sind Pflichtangaben, ohne Voreinstellung. -/
structure Anspruch where
  ebene : Ebene
  kategorie : Kategorie
  /-- Die Person gehört zu der Gruppe, die der Text für diese Kategorie und Ebene nennt (Mitglied der Einsatzleitung, Organisation nach § 17 Abs 1 lit b,
      nach § 17 Abs 1 lit d herangezogen, Träger der Feuerwehr). -/
  berechtigt : Bool
  /-- Der Schaden beruht auf einer Anordnung nach § 18 Abs 2 lit c oder f (nur für `anordnungsschaden` bedeutsam). -/
  anordnung : Bool

/-- Ob der Anspruch dem Grunde nach besteht (§ 26 Abs 1 und 3). `ja` heißt nur „dem Grunde nach“, die Höhe rechnet das Modell nicht.
    Die Aufzählungen sind abschließend: wer nicht dazugehört, hat den Anspruch nach diesem Satz nicht (`nein`). Für Feuerwehrschäden bei
    gemeindeüberschreitenden Katastrophen schweigt das Gesetz; das Ergebnis ist `offen`. -/
def Anspruch.besteht (a : Anspruch) : Wertung :=
  match a.kategorie, a.ebene with
  | .verdienstentgang, _ => if a.berechtigt then .ja else .nein
  | .anordnungsschaden, _ => if a.anordnung then .ja else .nein
  | .feuerwehrschaden, .ortlich => if a.berechtigt then .ja else .nein
  | .feuerwehrschaden, .ueberschreitend => if a.berechtigt then .offen else .nein

/-- Ausgewiesen (Entfaltung). § 26 Abs 1 lit a und Abs 3 lit a: Verdienstentgang bei gemeindeüberschreitenden Katastrophen nur für die aufgezählten Personen. -/
theorem anspruch_verdienstentgang (e : Ebene) (anord : Bool) :
    Anspruch.besteht ⟨e, .verdienstentgang, false, anord⟩ = .nein := by
  cases e <;> rfl

/-- Nicht-Leerheit: Feuerwehrschaden bei gemeindeüberschreitender Katastrophe: schweigt der Text, ist es `offen` (kein `nein`). -/
example : Anspruch.besteht ⟨.ueberschreitend, .feuerwehrschaden, true, false⟩ = .offen := by decide

/-- Nicht-Leerheit: Verdienstentgang eines Mitglieds der Gemeinde-Einsatzleitung bei örtlicher Katastrophe: `ja`; ohne die Eigenschaft: `nein`. -/
example : Anspruch.besteht ⟨.ortlich, .verdienstentgang, true, false⟩ = .ja ∧
    Anspruch.besteht ⟨.ortlich, .verdienstentgang, false, false⟩ = .nein := by decide

/-! ## § 26 Abs 4: Antragsfristen -/

/-- Stichtag der Fassung LTI40052607 (§ 26 seit 1. September 2025). Einsätze, die früher endeten, sind `offen`. -/
def stichtag : Datum := ⟨2025, 9, 1⟩

/-- Ob der Antrag nach § 26 Abs 4 Satz 2 („binnen acht Wochen nach der Beendigung des Einsatzes“) rechtzeitig ist. Rechnerisches Ende: 56 Tage
    nach dem Tag der Beendigung (`Datum.plusTage`); ein freier Endtag rückt auf den nächsten Werktag (§ 33 Abs 2 AVG oder Art 5 EuFrÜb).
    Einsätze, die vor dem Stichtag endeten, gibt das Modell `offen`. -/
def antragAchtWochenRechtzeitig (einsatzEnde antrag : Datum) : Wertung :=
  if Datum.lt einsatzEnde stichtag then .offen
  else rechtzeitigAvgOderArt5 (einsatzEnde.plusTage 56) antrag

/-- Grenze: Einsatzende am 1. März 2027, acht Wochen sind 56 Tage, das Ende ist der 26. April 2027 (Montag). Am 26. April rechtzeitig, am 27. April nicht. -/
theorem antrag_grenze_tirKKMG :
    antragAchtWochenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    antragAchtWochenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

/-- Freier letzter Tag: Einsatzende am 6. März 2027, das rechnerische Ende (1. Mai 2027) ist ein Samstag und Feiertag; am Montag, 3. Mai 2027, noch rechtzeitig. -/
example : antragAchtWochenRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 5, 3⟩ = .ja ∧
    antragAchtWochenRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 5, 4⟩ = .nein := by decide +kernel

/-- Nicht-Leerheit: ein Einsatz, der vor dem 1. September 2025 endete, bleibt `offen`, auch bei einem frühen Antrag. -/
example : antragAchtWochenRechtzeitig ⟨2025, 8, 31⟩ ⟨2025, 8, 31⟩ = .offen := by decide +kernel

/-- Ein Einsatzende genau am 1. September 2025 ist schon erfasst. -/
example : antragAchtWochenRechtzeitig ⟨2025, 9, 1⟩ ⟨2025, 9, 1⟩ = .ja := by decide +kernel

/-! ## § 26 Abs 2 und Abs 4 Satz 3: Lawinenkommission -/

/-- Was ein Mitglied der Lawinenkommission nach Abs 2 verlangen kann. -/
inductive KommissionPosten where
  /-- Abs 2 lit a: notwendige Barauslagen einschließlich Fahrtkosten. -/
  | barauslagen
  /-- Abs 2 lit a: angemessene Vergütung für die Mühewaltung. -/
  | muehewaltung
  /-- Abs 2 lit b: entgangener Verdienst bei Teilnahme an Schulungen nach § 15. -/
  | schulungsverdienst
  /-- Abs 2 lit b: Barauslagen bei Teilnahme an Schulungen nach § 15. -/
  | schulungsauslagen
  deriving DecidableEq, Repr

/-- Die Fassung seit 1. Mai 2025 (§ 33 Abs 1; LTI40052139) enthält Abs 2 schon. -/
def inkrafttreten : Datum := ⟨2025, 5, 1⟩

/-- Abs 2 lit b: die Posten, die es nur bei Teilnahme an Schulungen nach § 15 gibt. -/
def KommissionPosten.schulung : KommissionPosten → Bool
  | .schulungsverdienst | .schulungsauslagen => true
  | _ => false

/-- § 26 Abs 2: Besteht der Anspruch gegen die Gemeinde dem Grunde nach? Lit b verlangt die Teilnahme an Schulungen nach § 15; der
    Schlussteil nimmt die Tätigkeit im Rahmen eines Dienstverhältnisses zur Gemeinde oder zu einem Unternehmen in ihrem Eigentum für alle
    Punkte aus (Lesart: er steht nach lit b, bezieht sich aber auf beide). Vor dem 1. Mai 2025 `offen`. -/
def kommissionAnspruch (tag : Datum) (posten : KommissionPosten) (schulungsteilnahme imDienstverhaeltnis : Bool) : Wertung :=
  if Datum.lt tag inkrafttreten then .offen
  else if imDienstverhaeltnis || (posten.schulung && !schulungsteilnahme) then .nein
  else .ja

/-- § 26 Abs 2 Schlussteil: Im Dienstverhältnis gibt es für keinen der vier Posten einen Anspruch; sonst mit Schulungsteilnahme für jeden. -/
theorem kommission_dienstverhaeltnis (p : KommissionPosten) :
    kommissionAnspruch ⟨2026, 1, 1⟩ p true true = .nein ∧ kommissionAnspruch ⟨2026, 1, 1⟩ p true false = .ja := by
  cases p <;> decide +kernel

/-- § 26 Abs 2 lit b und der Beginn: ohne Schulung kein Schulungsverdienst; der Anspruch besteht schon am 1. Mai 2025. -/
example : kommissionAnspruch ⟨2026, 1, 1⟩ .schulungsverdienst false false = .nein ∧
    kommissionAnspruch ⟨2026, 1, 1⟩ .muehewaltung false false = .ja ∧
    kommissionAnspruch ⟨2025, 4, 30⟩ .barauslagen false false = .offen ∧
    kommissionAnspruch ⟨2025, 5, 1⟩ .barauslagen false false = .ja := by decide +kernel

/-- § 26 Abs 4 Satz 3: Anträge nach Abs 2 längstens innerhalb eines Jahres nach dem Eintritt des Verdienstentganges bzw. dem Entstehen
    der Barauslagen. Ein freier Endtag rückt wie bei Abs 4 Satz 2; vor dem 1. September 2025 `offen`. Für die Vergütung für Mühewaltung
    nennt der Satz keinen Fristbeginn: binnen eines Jahres sicher rechtzeitig, danach `offen`. -/
def antragJahrRechtzeitig (posten : KommissionPosten) (entstehen antrag : Datum) : Wertung :=
  if Datum.lt entstehen stichtag then .offen
  else
    let w := rechtzeitigAvgOderArt5 (Datum.plusJahre entstehen 1) antrag
    if posten = .muehewaltung then (match w with | .ja => .ja | _ => .offen) else w

/-- § 26 Abs 4 Satz 3: Entstehen am 1. März 2027: der 1. März 2028 (Mittwoch) ist rechtzeitig, der 2. nicht; Entstehen am 29. Februar 2028
    endet am 28. Februar 2029 (Klemmregel); für die Mühewaltung wird daraus kein ‚zu spät‘. -/
theorem antrag_jahr_grenze :
    antragJahrRechtzeitig .barauslagen ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    antragJahrRechtzeitig .barauslagen ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧
    antragJahrRechtzeitig .schulungsverdienst ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = .ja ∧
    antragJahrRechtzeitig .schulungsverdienst ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = .nein ∧
    antragJahrRechtzeitig .muehewaltung ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    antragJahrRechtzeitig .muehewaltung ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .offen ∧
    antragJahrRechtzeitig .barauslagen ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.TirKKMG.Verguetung
