/-!
# Unternehmer nach dem UGB (§§ 1 bis 4 UGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UGB § 1 (`NOR40069773`), § 2
(`NOR40069774`), § 3 (`NOR40069775`), § 4 (`NOR40069776`).

Zitate:
* **§ 1 Abs 1 und 2 UGB:** „Unternehmer ist, wer ein Unternehmen betreibt.“ und „Ein Unternehmen ist
  jede auf Dauer angelegte Organisation selbständiger wirtschaftlicher Tätigkeit, mag sie auch nicht
  auf Gewinn gerichtet sein.“
* **§ 2 UGB:** „Aktiengesellschaften, Gesellschaften mit beschränkter Haftung, Erwerbs- und
  Wirtschaftsgenossenschaften, Versicherungsvereine auf Gegenseitigkeit, Sparkassen, Europäische
  wirtschaftliche Interessenvereinigungen (EWIV), Europäische Gesellschaften (SE) und Europäische
  Genossenschaften (SCE) sind Unternehmer kraft Rechtsform.“
* **§ 3 UGB:** „Personen, die zu Unrecht ins Firmenbuch eingetragen sind und unter ihrer Firma
  handeln, gelten als Unternehmer kraft Eintragung.“
* **§ 4 Abs 1 UGB:** „Das Erste Buch ist auf Unternehmer im Sinn der §§ 1 bis 3 anzuwenden.“
* **§ 4 Abs 2 UGB:** „Angehörige der freien Berufe sind von der Anwendung der folgenden Abschnitte
  des Ersten Buches ausgenommen. Sie können sich jedoch durch Eintragung in das Firmenbuch freiwillig
  dem Ersten Buch unterstellen, sofern dem keine berufsrechtlichen Sonderbestimmungen entgegenstehen.“
* **§ 4 Abs 3 UGB:** „Auch Land- und Forstwirte sind von der Anwendung der folgenden Abschnitte des
  Ersten Buches ausgenommen. Sie können sich mit ihrem Unternehmen oder mit einem zu ihrer Land- oder
  Forstwirtschaft zählenden Nebengewerbe in das Firmenbuch eintragen lassen und damit ebenfalls
  freiwillig dem Ersten Buch unterstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UGB §1" --gericht Justiz` (11 Treffer). Im Wortlaut des Rechtssatzes
RS0065317 (OGH, zu KSchG § 1 Abs 1 Z 1 und UGB § 1 Abs 2) wird § 1 Abs 2 UGB für den
Unternehmensbegriff herangezogen; der Inhalt wird hier nicht weitergehend verwendet. Die Einordnung,
ob eine Tätigkeit eine „auf Dauer angelegte Organisation“ ist, bleibt ein Parameter.

## Befunde

* **Kapitalgesellschaften sind immer Unternehmer (`kraftRechtsform_ist_unternehmer`).**
* **Freiberufler und Landwirte brauchen den Firmenbucheintrag (`freiberufler_ohne_eintrag`,
  `freiberufler_mit_eintrag`):** Wer freiberuflich tätig ist, wird vom Ersten Buch nur erfasst, wenn
  er sich freiwillig eintragen lässt (§ 4 Abs 2) und kein Berufsrecht entgegensteht; steht Berufsrecht
  entgegen, bleibt der freie Beruf ausgenommen, auch bei behaupteter Eintragung
  (`berufsrecht_geht_vor`). Wer gar kein Unternehmen betreibt, ist kein Unternehmer und fällt nicht
  unter das Erste Buch, auch wenn er freiberuflich tätig ist.
* **Gewerbetreibende nebenberuflich:** Wer eine auf Dauer angelegte Organisation selbständiger
  wirtschaftlicher Tätigkeit betreibt, ist Unternehmer, auch ohne Gewinnabsicht
  (`dauerhaft_selbstaendig_ist_unternehmer`); wie viel Organisation „Dauer“ und „Organisation“
  verlangen, ist nicht modelliert.

## Nicht modelliert

* Die Auslegung von „auf Dauer angelegte Organisation“ (Parameter) und von „selbständig“.
* Die berufsrechtlichen Sonderbestimmungen (Rechtsanwälte, Ärzte usw.), die den Eintrag verbieten.
* Die Folgen der Unternehmereigenschaft im Einzelnen (Firma, Prokura, Handelsgeschäfte §§ 343 ff UGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.Unternehmer

/-- Rechtsformen aus § 2 UGB (Unternehmer kraft Rechtsform). -/
inductive Rechtsform where
  /-- Eine der in § 2 UGB genannten Formen: AG, GmbH, Genossenschaft, VVaG, Sparkasse, EWIV, SE, SCE. -/
  | kapitalgesellschaftOderAehnlich
  /-- Einzelperson, offene Gesellschaft, Kommanditgesellschaft, Verein usw. (nicht in § 2 genannt). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Person oder Gesellschaft. -/
structure Sachverhalt where
  rechtsform : Rechtsform := .sonstige
  /-- § 1 Abs 2: Es besteht eine auf Dauer angelegte Organisation selbständiger wirtschaftlicher
      Tätigkeit (Gewinnabsicht ist nicht nötig). -/
  dauerhafteOrganisation : Bool := false
  /-- § 3: zu Unrecht im Firmenbuch eingetragen und handelt unter der Firma. -/
  zuUnrechtEingetragenUndHandeltUnterFirma : Bool := false
  /-- § 4 Abs 2: Angehöriger eines freien Berufs. -/
  freierBeruf : Bool := false
  /-- § 4 Abs 3: Land- oder Forstwirt. -/
  landUndForstwirt : Bool := false
  /-- § 4 Abs 2 und 3: Freiwillige Eintragung im Firmenbuch. -/
  freiwilligEingetragen : Bool := false
  /-- § 4 Abs 2: Berufsrechtliche Sonderbestimmungen stehen der Eintragung entgegen. -/
  berufsrechtVerbietetEintrag : Bool := false
  deriving DecidableEq, Repr

/-- Woraus die Unternehmereigenschaft folgt. -/
inductive Grund where
  /-- § 1 UGB: betreibt ein Unternehmen. -/
  | betriebUnternehmen
  /-- § 2 UGB: kraft Rechtsform. -/
  | kraftRechtsform
  /-- § 3 UGB: kraft Eintragung. -/
  | kraftEintragung
  /-- Nicht Unternehmer nach §§ 1 bis 3 UGB. -/
  | keinUnternehmer
  deriving DecidableEq, Repr

/-- §§ 1 bis 3 UGB: Unternehmer sind, wer ein Unternehmen betreibt (§ 1), die Rechtsformen des § 2
    und zu Unrecht Eingetragene, die unter ihrer Firma handeln (§ 3). Die Rechtsform geht vor. -/
def grund (s : Sachverhalt) : Grund :=
  if s.rechtsform = .kapitalgesellschaftOderAehnlich then .kraftRechtsform
  else if s.dauerhafteOrganisation then .betriebUnternehmen
  else if s.zuUnrechtEingetragenUndHandeltUnterFirma then .kraftEintragung
  else .keinUnternehmer

/-- Unternehmer im Sinn der §§ 1 bis 3 UGB. -/
def istUnternehmer (s : Sachverhalt) : Bool := grund s != .keinUnternehmer

/-- Ob das Erste Buch angewendet wird. -/
inductive ErstesBuch where
  /-- § 4 Abs 1: anwendbar. -/
  | anwendbar
  /-- § 4 Abs 2 und 3: ausgenommen, aber Eintragung ins Firmenbuch möglich. -/
  | ausgenommenEintragMoeglich
  /-- § 4 Abs 2: ausgenommen, und Berufsrecht verbietet die Eintragung. -/
  | ausgenommenEintragVerboten
  /-- Nicht Unternehmer: § 4 Abs 1 erfasst nur Unternehmer. -/
  | nichtUnternehmer
  deriving DecidableEq, Repr

/-- § 4 UGB: Das Erste Buch gilt für Unternehmer (Abs 1). Freie Berufe und Land- und Forstwirte
    sind von den folgenden Abschnitten ausgenommen (Abs 2, 3), außer sie tragen sich freiwillig
    ein. Der Eintrag eines freien Berufs scheitert, wenn Berufsrecht entgegensteht (Abs 2: „sofern
    dem keine berufsrechtlichen Sonderbestimmungen entgegenstehen“); eine trotzdem behauptete
    freiwillige Eintragung unterstellt ihn dann nicht dem Ersten Buch. Wer kein Unternehmer ist
    (§§ 1 bis 3), fällt gar nicht unter Abs 1, auch wenn er freiberuflich oder land- und
    forstwirtschaftlich tätig ist. -/
def erstesBuch (s : Sachverhalt) : ErstesBuch :=
  if !istUnternehmer s then .nichtUnternehmer
  else if s.freierBeruf && s.berufsrechtVerbietetEintrag then .ausgenommenEintragVerboten
  else if (s.freierBeruf || s.landUndForstwirt) && !s.freiwilligEingetragen then
    .ausgenommenEintragMoeglich
  else .anwendbar

/-- Kapitalgesellschaften und die übrigen Formen des § 2 sind immer Unternehmer. -/
theorem kraftRechtsform_ist_unternehmer (s : Sachverhalt)
    (h : s.rechtsform = .kapitalgesellschaftOderAehnlich) : istUnternehmer s = true := by
  simp [istUnternehmer, grund, h]

/-- Wer eine auf Dauer angelegte Organisation selbständiger wirtschaftlicher Tätigkeit betreibt, ist
    Unternehmer, gleichgültig ob die Tätigkeit auf Gewinn gerichtet ist und ob das Hauptberuf ist. -/
theorem dauerhaft_selbstaendig_ist_unternehmer (s : Sachverhalt) (h : s.dauerhafteOrganisation = true) :
    istUnternehmer s = true := by
  unfold istUnternehmer grund; split <;> simp_all

/-- Kein Unternehmer ohne Rechtsform, Organisation und Eintragung. -/
theorem ohne_alles_kein_unternehmer : istUnternehmer {} = false := by decide

/-- Freiberufler ohne Firmenbucheintrag: das Erste Buch gilt nicht, die Eintragung wäre möglich. -/
theorem freiberufler_ohne_eintrag :
    erstesBuch { dauerhafteOrganisation := true, freierBeruf := true } = .ausgenommenEintragMoeglich := by
  decide

/-- Freiberufler mit freiwilliger Eintragung: das Erste Buch gilt. -/
theorem freiberufler_mit_eintrag :
    erstesBuch { dauerhafteOrganisation := true, freierBeruf := true, freiwilligEingetragen := true }
      = .anwendbar := by
  decide

/-- Freiberufler, denen das Berufsrecht den Eintrag verbietet. -/
theorem freiberufler_eintrag_verboten :
    erstesBuch { dauerhafteOrganisation := true, freierBeruf := true, berufsrechtVerbietetEintrag := true }
      = .ausgenommenEintragVerboten := by
  decide

/-- Behauptete Eintragung hilft nicht, wenn das Berufsrecht sie verbietet; ein freier Beruf ohne
    Unternehmen ist gar kein Unternehmer. -/
theorem berufsrecht_geht_vor :
    erstesBuch { dauerhafteOrganisation := true, freierBeruf := true, freiwilligEingetragen := true,
                 berufsrechtVerbietetEintrag := true } = .ausgenommenEintragVerboten ∧
    erstesBuch { freierBeruf := true } = .nichtUnternehmer ∧
    erstesBuch { landUndForstwirt := true, freiwilligEingetragen := true } = .nichtUnternehmer := by
  decide

/-- Eine GmbH: Erstes Buch anwendbar. -/
theorem gmbh_erstes_buch :
    erstesBuch { rechtsform := .kapitalgesellschaftOderAehnlich } = .anwendbar := by decide

/-- Ein Gewerbetreibender (Einzelunternehmer): Erstes Buch anwendbar. -/
theorem gewerbetreibender_erstes_buch :
    erstesBuch { dauerhafteOrganisation := true } = .anwendbar := by decide

/-- Zu Unrecht Eingetragener, der unter seiner Firma handelt: Unternehmer kraft Eintragung. -/
theorem kraft_eintragung :
    grund { zuUnrechtEingetragenUndHandeltUnterFirma := true } = .kraftEintragung := by decide

/-- Eine Privatperson ohne Organisation: kein Unternehmer, Erstes Buch nicht anwendbar. -/
theorem privatperson : erstesBuch {} = .nichtUnternehmer := by decide

/-- Ein Landwirt ohne Eintrag: ausgenommen, Eintrag möglich. -/
theorem landwirt_ohne_eintrag :
    erstesBuch { dauerhafteOrganisation := true, landUndForstwirt := true } = .ausgenommenEintragMoeglich := by
  decide

end AustrianLawLean.UGB.Unternehmer
