import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltung, Pflegeleitung und Kontrolle von Spitälern (§§ 11 bis 13 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 11 (`NOR40060868`), § 11a (`NOR40080196`), § 11b (`NOR12130359`), § 11c (`NOR12130360`), § 11d (`NOR40010399`), § 11e (`NOR12130362`), § 12 (`NOR40150351`), § 13 (`NOR12130364`).

* **Leitung:** Jede Krankenanstalt braucht einen Verwaltungsleiter. Mit Stationen braucht sie auch eine Leitung des Pflegedienstes aus dem gehobenen Dienst.
* **Patientenvertretung:** Jedes Land muss für unabhängige Stellen sorgen, die Beschwerden prüfen und Patienten vertreten.
* **Öffentliches Geld:** Spitäler, die Geld vom Land oder vom Landesgesundheitsfonds bekommen, werden vom Land und vom Rechnungshof kontrolliert.
* **Bewilligung verlieren:** Fehlt eine Voraussetzung, muss die Behörde die Bewilligung ändern oder zurücknehmen. Bei anderen schweren Mängeln kann sie das, wenn eine Frist zur Behebung verstrichen ist.
* **Werbung:** Unwahre und unsachliche Informationen sind verboten, auch über Dritte.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 11 gilt in dieser Fassung seit 31. Dezember 2004, § 11a seit 27. Juli 2006, §§ 11b, 11c, 11e und 13 seit 27. November 1993, § 11d seit 9. August 2000, § 12 seit 24. Mai 2013. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §11` bis `§13` samt `§11a` bis `§11e`. Weitere Treffer betreffen andere Fragen.

* **VwGH 13. 12. 2023, Ra 2020/11/0117:** Eine Bewilligung wird von Amts wegen zurückgenommen. Ein Mitbewerber hat kein Recht darauf.
* **VwGH 4. 5. 2023, Ra 2022/11/0207:** Auch wenn die Bewilligung rechtskräftig ist, kann die Aufsicht Maßnahmen gegen sanitäre Missstände anordnen.
* **OGH RS0116130** (zuletzt 4 Ob 176/11b): Für die Werbung eines Zahnambulatoriums, die nicht auf bestimmte Ärzte hinweist, gilt das Krankenanstaltenrecht und nicht das Ärztegesetz.

## Zweifel

* **Beginn der Frist für die Genehmigung von Verträgen:** § 11 Abs 5 nennt ihn nicht ausdrücklich. Das Modell rechnet ab dem Tag der Vorlage.
* **Spitäler ohne öffentliches Geld:** § 11 Abs 2 regelt nur die anderen. Für sie ist die wirtschaftliche Aufsicht `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p11/abs3/satz1: Auftrag an die Länder, Buchführung.
* @nicht-modelliert 10010285/p11/abs5/satz1: Die Frist zur Vorlage setzt das Land fest, das KAKuG nennt keine.
* @nicht-modelliert 10010285/p11a/abs2: hauptberufliche Leitung, wenn die Größe es erfordert, keine Zahl.
* @nicht-modelliert 10010285/p11a/abs3: Anteil von Leihpersonal in der Pflege, die Zahlen stehen im Gesundheits- und Krankenpflegegesetz.
* @nicht-modelliert 10010285/p11c/t1/satz2: „fachlich qualifizierte Personen“, kein Maßstab.
* @nicht-modelliert 10010285/p12/abs4: Die Länder können Fristen zur Behebung vorsehen, reine Möglichkeit.
* @nicht-modelliert 10010285/p13/abs2: Auftrag an die Länder, Strafen vorzusehen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11 bis 13 KAKuG: Verwaltungsleiter, Pflegeleitung, Patientenvertretung, wirtschaftliche Aufsicht, Verlust der Bewilligung, Werbung | `leitung_von_verwaltung_und_pflege`, `bewilligung_verlieren`, `werbung_von_spitaelern`

namespace AustrianLawLean.KAKuG.VerwaltungUndKontrolle

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Leitung und Angebote (§§ 11 bis 11e) -/

/-- Leitende Person neben dem ärztlichen Leiter. -/
inductive Leitung where
  /-- Leitung der wirtschaftlichen, administrativen und technischen Angelegenheiten. -/
  | verwaltung
  | pflegedienst
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 1, § 11a Abs 1 Satz 1: Verlangt das Gesetz diese Leitung? `stationen`: Das Haus hat bettenführende Abteilungen.
    * @key 10010285/p11/abs1/satz1 -/
def leitungVerlangt (stationen : Bool) : Leitung → Bool
  | .verwaltung => true
  | .pflegedienst => stationen

/-- § 11a Abs 1: Darf diese Person den Pflegedienst leiten oder die Leitung vertreten?
    * @key 10010285/p11a/abs1/satz1
    * @key 10010285/p11a/abs1/satz2 -/
def pflegeleitung (gehobenerDienst : Bool) (geeignet : Wertung) : Wertung := und (ofBool gehobenerDienst) geeignet

/-- **Leitung:** Einen Verwaltungsleiter braucht jedes Haus, eine Pflegeleitung nur eines mit Stationen. Sie kommt aus dem gehobenen Dienst für Gesundheits- und Krankenpflege. -/
theorem leitung_von_verwaltung_und_pflege :
    leitungVerlangt true .verwaltung = true ∧ leitungVerlangt false .verwaltung = true ∧ leitungVerlangt true .pflegedienst = true ∧ leitungVerlangt false .pflegedienst = false ∧
    pflegeleitung true .ja = .ja ∧ pflegeleitung false .ja = .nein ∧ pflegeleitung true .nein = .nein := by decide

/-- Was es für Patienten und Personal geben soll. -/
inductive Angebot where
  /-- Klinisch-psychologische und gesundheitspsychologische Betreuung, Psychotherapie. -/
  | psychologieUndPsychotherapie
  /-- Supervision in der Dienstzeit. `belastet`: Die Person ist einer entsprechenden Belastung ausgesetzt. -/
  | supervision (belastet : Wertung)
  /-- Fortbildung für Pflege, medizinisch-technische Dienste und anderes nichtärztliches Personal. -/
  | fortbildung
  /-- Aus- und Weiterbildung in der Verwaltung und Leitung von Krankenanstalten. -/
  | ausbildungInDerVerwaltung
  /-- Unabhängige Patientenvertretung, etwa eine Patientenanwaltschaft. -/
  | patientenvertretung
  deriving DecidableEq, Repr

/-- §§ 11 bis 11e: Muss es dieses Angebot geben? `inBetracht`: Zweck und Leistungsangebot des Spitals sprechen dafür. Das zählt nur bei Psychotherapie und Supervision. `nein` heißt nur, dass diese Paragrafen es nicht verlangen.
    * @key 10010285/p11/abs1/satz2
    * @key 10010285/p11b
    * @key 10010285/p11c/t1/satz1
    * @key 10010285/p11d
    * @key 10010285/p11e -/
def angebotVerlangt (inBetracht : Wertung) : Angebot → Wertung
  | .psychologieUndPsychotherapie => inBetracht
  | .supervision belastet => und inBetracht belastet
  | .fortbildung | .ausbildungInDerVerwaltung | .patientenvertretung => .ja

/-- **Patientenvertretung:** Es muss sie immer geben. Psychotherapie und Supervision verlangt das Gesetz nur in Spitälern, für die sie nach dem Angebot in Betracht kommen. -/
theorem patientenvertretung_immer :
    [Angebot.patientenvertretung, .fortbildung, .ausbildungInDerVerwaltung].all (fun a => angebotVerlangt .nein a == .ja) = true ∧
    angebotVerlangt .ja .psychologieUndPsychotherapie = .ja ∧ angebotVerlangt .nein .psychologieUndPsychotherapie = .nein ∧
    angebotVerlangt .ja (.supervision .ja) = .ja ∧ angebotVerlangt .ja (.supervision .nein) = .nein ∧ angebotVerlangt .nein (.supervision .ja) = .nein := by decide

/-! ## Kontrolle und Verträge (§ 11 Abs 2 bis 5) -/

/-- § 11 Abs 2 Satz 1 und Abs 3 Satz 2: Wird das Spital wirtschaftlich vom Land und vom Rechnungshof kontrolliert, und muss es jedes Jahr Voranschlag, Rechnungsabschluss und Dienstpostenplan genehmigen lassen?
    * @key 10010285/p11/abs2/satz1
    * @key 10010285/p11/abs3/satz2 -/
def wirtschaftlichKontrolliert (beitraegeZuAbgangOderErrichtung geldVomLandesgesundheitsfonds : Bool) : Wertung :=
  if beitraegeZuAbgangOderErrichtung || geldVomLandesgesundheitsfonds then .ja else .offen

/-- Wer die wirtschaftliche Aufsicht führt. -/
inductive Aufsicht where
  | landesregierung
  | landesgesundheitsfonds
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2: Wer führt die wirtschaftliche Aufsicht? `landesgesetzUebertraegt`: Das Landesgesetz überträgt sie dem Fonds.
    * @key 10010285/p11/abs2/satz2 -/
def aufsichtDurch (landesgesetzUebertraegt : Bool) : Aufsicht := if landesgesetzUebertraegt then .landesgesundheitsfonds else .landesregierung

/-- **Öffentliches Geld, öffentliche Kontrolle:** Schon eine der beiden Geldquellen genügt. -/
theorem oeffentliches_geld_wird_kontrolliert :
    wirtschaftlichKontrolliert true false = .ja ∧ wirtschaftlichKontrolliert false true = .ja ∧ wirtschaftlichKontrolliert false false = .offen ∧
    aufsichtDurch true = .landesgesundheitsfonds ∧ aufsichtDurch false = .landesregierung := by decide

/-- § 11 Abs 4 und Abs 5 Satz 2: Wirkt ein Vertrag nach § 148 Z 10 ASVG (Spital und Sozialversicherung) an diesem Tag? `fristMonate`: die Frist des Landes, höchstens zwei Monate. `none`: Eine längere Frist darf das Land nicht vorsehen. `genehmigt`: Die Landesregierung hat ausdrücklich zugestimmt. `versagtAm`: Tag der schriftlichen Ablehnung.
    * @key 10010285/p11/abs4
    * @key 10010285/p11/abs5/satz2 -/
def vertragWirksam (spitalDesLandes genehmigt : Bool) (vorgelegt : Datum) (fristMonate : Nat) (versagtAm : Option Datum) (heute : Datum) : Option Bool :=
  if 2 < fristMonate then none
  else
    let ende := vorgelegt.plusMonate fristMonate
    some (spitalDesLandes || genehmigt || (ende.lt heute && !versagtAm.any (fun d => d.le ende)))

/-- **Schweigen gilt als Zustimmung:** Lehnt das Land nicht innerhalb der Frist schriftlich ab, gilt der Vertrag als genehmigt. Eine spätere Ablehnung ändert daran nichts. -/
theorem schweigen_gilt_als_genehmigung :
    vertragWirksam false false ⟨2026, 3, 10⟩ 2 none ⟨2026, 5, 10⟩ = some false ∧ vertragWirksam false false ⟨2026, 3, 10⟩ 2 none ⟨2026, 5, 11⟩ = some true ∧
    vertragWirksam false false ⟨2026, 3, 10⟩ 2 (some ⟨2026, 5, 10⟩) ⟨2026, 5, 11⟩ = some false ∧ vertragWirksam false false ⟨2026, 3, 10⟩ 2 (some ⟨2026, 5, 11⟩) ⟨2026, 5, 12⟩ = some true ∧
    vertragWirksam false true ⟨2026, 3, 10⟩ 2 none ⟨2026, 3, 11⟩ = some true ∧ vertragWirksam true false ⟨2026, 3, 10⟩ 2 none ⟨2026, 3, 11⟩ = some true ∧ vertragWirksam true true ⟨2026, 3, 10⟩ 3 none ⟨2026, 7, 1⟩ = none := by decide

/-! ## Verlust der Bewilligung (§ 12) -/

/-- Bewilligung, um die es geht. -/
inductive Bewilligung where
  | errichtung
  | betrieb
  deriving DecidableEq, Repr

/-- Was passiert ist. -/
inductive Anlass where
  | voraussetzungWeggefallen
  /-- Ein Mangel, der von Anfang an bestand und jetzt hervorkommt. -/
  | alterMangel (bestehtNoch : Bool)
  /-- Betrieb gegen § 35 unterbrochen oder Haus aufgelassen. -/
  | unterbrochenOderAufgelassen
  /-- Sonstiger schwerer Mangel. `trotzFristNichtBehoben`: Die Behörde hat eine Frist gesetzt, sie ist ohne Behebung verstrichen. -/
  | schwererMangel (trotzFristNichtBehoben : Bool)
  deriving DecidableEq, Repr

/-- Was die Behörde tun muss oder kann. -/
inductive Folge where
  /-- Bewilligung abändern oder zurücknehmen. -/
  | muss
  /-- Bewilligung zurücknehmen, wenn sie es für richtig hält. -/
  | kann
  /-- § 12 sieht nichts vor. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- § 12 Abs 1 bis 3: Verliert das Haus die Bewilligung? Das Land kann vorher eine Frist zur Behebung vorsehen (Abs 4).
    * @key 10010285/p12/abs1
    * @key 10010285/p12/abs2
    * @key 10010285/p12/abs3 -/
def folge : Bewilligung → Anlass → Folge
  | _, .voraussetzungWeggefallen => .muss
  | _, .alterMangel bestehtNoch => if bestehtNoch then .muss else .nichtVorgesehen
  | .betrieb, .unterbrochenOderAufgelassen => .muss
  | .betrieb, .schwererMangel nichtBehoben => if nichtBehoben then .kann else .nichtVorgesehen
  | .errichtung, .unterbrochenOderAufgelassen | .errichtung, .schwererMangel _ => .nichtVorgesehen

/-- **Bewilligung verlieren:** Fehlt eine Voraussetzung, muss die Behörde handeln. Bei sonstigen schweren Mängeln kann sie die Betriebsbewilligung erst nach einer erfolglosen Frist zurücknehmen. -/
theorem bewilligung_verlieren :
    [Bewilligung.errichtung, .betrieb].all (fun b => folge b .voraussetzungWeggefallen == .muss && folge b (.alterMangel true) == .muss && folge b (.alterMangel false) == .nichtVorgesehen && folge b (.schwererMangel false) == .nichtVorgesehen) = true ∧
    folge .betrieb .unterbrochenOderAufgelassen = .muss ∧ folge .errichtung .unterbrochenOderAufgelassen = .nichtVorgesehen ∧ folge .betrieb (.schwererMangel true) = .kann ∧ folge .errichtung (.schwererMangel true) = .nichtVorgesehen := by decide

/-! ## Werbung (§ 13) -/

/-- § 13 Abs 1: Ist diese Information über das Spital verboten? Es macht keinen Unterschied, ob der Träger sie selbst gibt oder durch andere.
    * @key 10010285/p13/abs1 -/
def informationVerboten (unwahr unsachlich : Wertung) : Wertung := oder unwahr unsachlich

/-- **Werbung:** Auch eine wahre Information ist verboten, wenn sie unsachlich ist. -/
theorem werbung_von_spitaelern :
    informationVerboten .nein .ja = .ja ∧ informationVerboten .ja .nein = .ja ∧ informationVerboten .nein .nein = .nein ∧ informationVerboten .nein .offen = .offen := by decide

end AustrianLawLean.KAKuG.VerwaltungUndKontrolle
