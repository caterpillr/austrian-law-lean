import AustrianLawLean.Grundlagen.Wertung

/-!
# Staplerschein, Kranschein und andere Nachweise (§§ 62, 63 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 62 (`NOR40196058`), § 63 (`NOR40139199`).

Dazu aus der Fachkenntnisnachweis-Verordnung (BGBl. II Nr. 13/2007): § 2 (`NOR40086266`), § 3 (`NOR40086267`), § 4 (`NOR40086268`), § 16 (`NOR40271525`). Aus der Sprengarbeitenverordnung (BGBl. II Nr. 358/2004): § 2 (`NOR40257564`), § 3 (`NOR40257565`).

* **Zeugnis nötig:** für Stapler, die meisten Krane, Sprengarbeiten, Gasrettung und Taucharbeiten. Auch wer Arbeiten unter Hochspannung vorbereitet, braucht eines.
* **Ohne Zeugnis:** Stapler mit Deichsel, handbetriebene Krane und kleine flurgesteuerte Krane bis 50 Kilonewton Tragfähigkeit. Auch wer bei Sprengarbeiten nur hilft, braucht keines, muss aber geeignet und verlässlich sein.
* **Das Zeugnis allein genügt nicht:** Die Person muss auch geistig und körperlich geeignet sein und genug Berufserfahrung haben. Für Sprengarbeiten muss sie außerdem verlässlich sein. Für die Vorbereitung von Arbeiten unter Hochspannung verlangt das Gesetz keine Berufserfahrung.
* **Auch der Chef selbst** braucht den Nachweis, soweit er sonst Beschäftigte gefährden würde.
* **Entzug:** Wer nicht mehr geeignet ist oder nach einem Vorfall nicht mehr sicher arbeitet, verliert den Nachweis. Erfährt der Betrieb von solchen Umständen, muss er sie dem Arbeitsinspektorat melden.
* **Seit wann:** § 62 gilt in dieser Fassung seit 1. August 2017, § 63 seit 1. September 2012. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §62` und `§63`. Treffer gibt es nur beim VwGH zu § 63.

* **VwGH 20. 12. 2002, 2002/02/0090:** Für den Entzug nach einem Vorfall braucht es keine grobe Fahrlässigkeit und keinen besonders schweren Unfall. Früheres Wohlverhalten wiegt das Fehlverhalten nicht auf.

## Zweifel

* **Andere gefährliche Arbeiten:** § 62 Abs 2 erfasst auch „sonstige Arbeiten mit vergleichbarem Risiko“. Die Verordnung nennt dafür keine Nachweise. Das Ergebnis ist `offen`.
* **Entsandte aus dem Ausland:** Bis vier Wochen im Kalenderjahr genügt eine Bestätigung des Arbeitgebers über die Nachweise aus dem anderen Staat. Eignung und Erfahrung sind trotzdem nötig.

* **Arbeiten, die von der Zeugnispflicht ausgenommen sind:** Die Verordnung nimmt sie nur vom Zeugnis aus. § 62 Abs 2 erfasst aber nur „bestimmte“ Krane und Stapler. Ob Eignung und Erfahrung nach § 62 auch für die ausgenommenen nötig sind, ist `offen`. Die allgemeine Pflicht, auf die Eignung zu achten (§ 6 ASchG), gilt immer.
* **Taucher aus der Zeit vor 2008:** Wer vor dem 1. Jänner 2008 mindestens zwei Jahre nachweislich „mit der Durchführung von Taucharbeiten (Tätigkeit als Signalperson)“ beschäftigt war, braucht dafür kein Zeugnis (§ 16 Abs 3 der Verordnung). Wegen der Klammer ist sicher nur die Signalperson erfasst. Ob das auch für das Tauchen selbst gilt, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p62/abs4/satz1: allgemeine Regel für Organisation und Vorbereitung gefährlicher Arbeiten.
* @nicht-modelliert 10008910/p63/abs2: Ermächtigung der Ausbildungseinrichtung.
* @nicht-modelliert 10008910/p63/abs3: Verlässlichkeit vor dem Sprengkurs.
* @nicht-modelliert 10008910/p63/abs4/satz3: wer vom Entzug erfährt.
* @nicht-modelliert 10008910/p63/abs5/satz1: Mitteilung des Arbeitsinspektorats an die Behörde.
* @nicht-modelliert 10008910/p63/abs6: Mitteilung der Sicherheitsbehörden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 62, 63 ASchG: Staplerschein, Kranschein, Sprengen, Tauchen, Aufsicht, Entzug des Nachweises | `stapler_nur_mit_schein`, `kleine_krane_ohne_schein`, `zeugnis_allein_genuegt_nicht`, `sprenggehilfe_muss_verlaesslich_sein`, `entzug_ohne_grobes_verschulden`

namespace AustrianLawLean.ASchG.Fachkenntnisse

open Grundlagen.Wertung (Wertung)

/-- Bauart eines Krans (§ 3 Abs 1 der Fachkenntnisnachweis-Verordnung). Tragfähigkeit in Kilonewton, 10 Kilonewton sind rund eine Tonne. -/
inductive Kran where
  | handbetrieben
  /-- Vom Boden aus gesteuert. -/
  | flurgesteuert (kN : Nat)
  /-- Fahrzeug- oder Ladekran mit Lastmoment in Kilonewtonmeter. -/
  | fahrzeugOderLadekran (kN kNm : Nat)
  /-- Hebeeinrichtung als Teil einer Maschine, die nur diese beschickt. -/
  | teilEinerMaschine
  | anderer
  deriving DecidableEq, Repr

/-- Arbeiten, für die ein Nachweis in Betracht kommt. -/
inductive Arbeit where
  | kran (k : Kran)
  /-- `deichselOderRadbasis`: wird mit einer Deichsel geführt oder nimmt die Last nur innerhalb der Radbasis auf. -/
  | stapler (deichselOderRadbasis : Bool)
  /-- `nurGehilfe`: hilft nur mit Tätigkeiten nach § 3 Abs 4 der Sprengarbeitenverordnung, etwa Transport, Laden oder Besetzen. Auch das sind Sprengarbeiten (§ 2 Abs 1 dieser Verordnung). -/
  | sprengen (nurGehilfe : Bool)
  /-- Ohne Grubenrettung und Gasschutz nach dem Bergrecht. -/
  | gasrettung
  /-- `signalperson`: Die Person taucht nicht selbst, sondern sichert als Signalperson. -/
  | tauchen (signalperson : Bool)
  /-- Vorbereitung und Organisation von Arbeiten über 1 kV Wechsel- oder 1,5 kV Gleichspannung. `ausgenommen`: Die Arbeit steht in der Liste des § 3 Abs 2 der Verordnung. -/
  | hochspannungVorbereiten (ausgenommen : Bool)
  /-- `vergleichbaresRisiko`: Das Risiko ist mit den genannten Arbeiten vergleichbar. -/
  | andere (vergleichbaresRisiko : Wertung)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1, 2 und 5 der Fachkenntnisnachweis-Verordnung: Braucht man für diesen Kran einen Nachweis? -/
def kranschein : Kran → Bool
  | .handbetrieben | .teilEinerMaschine => false
  | .flurgesteuert kN => kN > 50
  | .fahrzeugOderLadekran kN kNm => kN > 50 || kNm > 100
  | .anderer => true

/-- § 62 Abs 1 Z 2, Abs 2 und 4 mit §§ 2 und 3 der Verordnung: Ist ein Nachweis der Fachkenntnisse nötig?
    * @key 10008910/p62/abs2
    * @key 10008910/p62/abs4/satz2 -/
def nachweisNoetig : Arbeit → Wertung
  | .kran k => Wertung.ofBool (kranschein k)
  | .stapler ausgenommen | .sprengen ausgenommen | .hochspannungVorbereiten ausgenommen => Wertung.ofBool !ausgenommen
  | .gasrettung | .tauchen _ => .ja
  | .andere r => Wertung.und r .offen

/-- § 62 Abs 1 bis 4: Gelten die übrigen Voraussetzungen wie Eignung, Erfahrung und Verlässlichkeit für diese Arbeit? Die Ausnahmen in § 3 der Verordnung betreffen nur das Zeugnis. -/
def eignungNoetig : Arbeit → Wertung
  | .kran k => if kranschein k then .ja else .offen
  | .stapler ausgenommen | .hochspannungVorbereiten ausgenommen => if ausgenommen then .offen else .ja
  | .sprengen _ | .gasrettung | .tauchen _ => .ja
  | .andere r => r

/-- Wer die Arbeit macht. -/
inductive Wer where
  | beschaeftigte
  /-- Der Arbeitgeber selbst. `gefaehrdetBeschaeftigte`: Das ist zur Vermeidung einer Gefahr für Beschäftigte von Bedeutung. -/
  | arbeitgeber (gefaehrdetBeschaeftigte : Wertung)
  deriving DecidableEq, Repr

/-- Nachweis, den die Person hat. -/
inductive Nachweis where
  | keiner
  /-- Zeugnis einer Unterrichtsanstalt oder ermächtigten Einrichtung für genau diese Arbeit, auch ein altes nach § 16 Abs 1 der Verordnung. -/
  | zeugnis
  /-- Entsandt aus dem Ausland. `tage`: Beschäftigung in Österreich in diesem Kalenderjahr. `bestaetigung`: Der Arbeitgeber hat eine Bestätigung über die nötigen Nachweise aus dem Entsendestaat. `zweiJahreErfahrung`: nachweislich in den letzten zehn Jahren, nur für Sprengarbeiten wichtig. -/
  | entsandt (tage : Nat) (bestaetigung zweiJahreErfahrung : Bool)
  /-- Vor dem 1. Jänner 2008 mindestens zwei Jahre nachweislich mit solchen Taucharbeiten beschäftigt. -/
  | tauchenVor2008
  deriving DecidableEq, Repr

/-- § 63 Abs 1 mit § 3 Abs 3, § 4 und § 16 Abs 3 der Verordnung: Genügt der Nachweis für diese Arbeit?
    * @key 10008910/p63/abs1 -/
def nachweisGenuegt (a : Arbeit) : Nachweis → Wertung
  | .keiner => .nein
  | .zeugnis => .ja
  | .entsandt tage bestaetigung erfahrung => Wertung.ofBool (tage ≤ 28 && bestaetigung && (match a with | .sprengen _ => erfahrung | _ => true))
  | .tauchenVor2008 => match a with | .tauchen signalperson => if signalperson then .ja else .offen | _ => .nein

/-- Die Person, die eine besonders gefährliche Arbeit machen soll. -/
structure Person where
  nachweis : Nachweis
  /-- Geistig und körperlich geeignet. -/
  geeignet : Wertung
  /-- Hat die erforderliche Berufserfahrung. Zählt nicht bei der Vorbereitung von Arbeiten unter Hochspannung. -/
  erfahren : Wertung
  /-- Verlässlich, zählt nur bei Sprengarbeiten. -/
  verlaesslich : Wertung
  deriving DecidableEq, Repr

/-- § 62 Abs 1, 3, 4 und 6: Ist es verboten, dass diese Person die Arbeit macht? Braucht die Arbeit kein Zeugnis, können Eignung, Erfahrung und Verlässlichkeit trotzdem nötig sein. `nein` heißt nur, dass dieses Verbot nicht greift. Andere Regeln, etwa über die Unterweisung oder das Alter, gelten weiter.
    * @key 10008910/p62/abs1
    * @key 10008910/p62/abs3
    * @key 10008910/p62/abs6/satz1 -/
def verboten (a : Arbeit) (w : Wer) (p : Person) : Wertung :=
  let erfahren := match a with | .hochspannungVorbereiten _ => .ja | _ => p.erfahren
  let verlaesslich := match a with | .sprengen _ => p.verlaesslich | _ => .ja
  let zeugnisFehlt := Wertung.und (nachweisNoetig a) (nachweisGenuegt a p.nachweis).nicht
  let personFehlt := Wertung.und (eignungNoetig a) (Wertung.und p.geeignet (Wertung.und erfahren verlaesslich)).nicht
  let betroffen := match w with | .beschaeftigte => .ja | .arbeitgeber g => g
  Wertung.und betroffen (Wertung.oder zeugnisFehlt personFehlt)

/-- § 62 Abs 5: Ist eine Aufsicht durch eine geeignete Person nötig? `vergleichbar`: bestimmte Bauarbeiten oder Arbeiten mit vergleichbaren Gefahren. `wegenGefahrNoetig`: Die Gefahren oder die Bedingungen der Arbeit machen sie sonst erforderlich.
    * @key 10008910/p62/abs5 -/
def aufsichtNoetig (a : Arbeit) (vergleichbar wegenGefahrNoetig : Wertung) : Wertung :=
  match a with
  | .tauchen _ => .ja
  | _ => Wertung.oder vergleichbar wegenGefahrNoetig

/-- § 63 Abs 4 und 5: Muss die Behörde den Nachweis entziehen? `sicherNachVorfall`: Nach einem besonderen Vorfall, etwa einem Unfall durch Fehlverhalten, ist eine sichere Arbeit weiter gewährleistet. `none`: kein solcher Vorfall.
    * @key 10008910/p63/abs4/satz1
    * @key 10008910/p63/abs4/satz2 -/
def entziehen (nochGeeignet : Wertung) (sicherNachVorfall : Option Wertung) : Wertung :=
  Wertung.oder nochGeeignet.nicht ((sicherNachVorfall.getD .ja).nicht)

/-- § 63 Abs 5 Satz 2: Muss der Arbeitgeber dem Arbeitsinspektorat Umstände melden? `koenntenZumEntzugFuehren`: Es genügt, dass ein Entzug möglich ist.
    * @key 10008910/p63/abs5/satz2 -/
def melden (bekannt : Bool) (koenntenZumEntzugFuehren : Wertung) : Wertung := Wertung.und (Wertung.ofBool bekannt) koenntenZumEntzugFuehren

/-- Geeignete und erfahrene Person mit Zeugnis. -/
def mitSchein : Person := ⟨.zeugnis, .ja, .ja, .ja⟩

/-- **Stapler:** ohne Staplerschein verboten. Für Geräte mit Deichsel braucht es keinen. -/
theorem stapler_nur_mit_schein :
    verboten (.stapler false) .beschaeftigte { mitSchein with nachweis := .keiner } = .ja ∧ verboten (.stapler false) .beschaeftigte mitSchein = .nein ∧ verboten (.stapler true) .beschaeftigte { mitSchein with nachweis := .keiner } = .nein := by decide

/-- **Kleine Krane:** Bis 50 Kilonewton geht es bei Steuerung vom Boden aus ohne Schein, beim Ladekran nur bis zu einem Lastmoment von 100 Kilonewtonmeter. -/
theorem kleine_krane_ohne_schein :
    kranschein (.flurgesteuert 50) = false ∧ kranschein (.flurgesteuert 51) = true ∧ kranschein (.fahrzeugOderLadekran 50 100) = false ∧ kranschein (.fahrzeugOderLadekran 50 101) = true ∧ kranschein (.fahrzeugOderLadekran 51 100) = true ∧
    kranschein .handbetrieben = false ∧ kranschein .teilEinerMaschine = false ∧ kranschein .anderer = true := by decide

/-- **Wofür es ein Zeugnis braucht:** auch für Sprengen, Tauchen, Gasrettung und die Vorbereitung von Arbeiten unter Hochspannung. -/
theorem weitere_arbeiten_mit_nachweis :
    nachweisNoetig (.kran .anderer) = .ja ∧ nachweisNoetig (.sprengen false) = .ja ∧ nachweisNoetig (.sprengen true) = .nein ∧ nachweisNoetig (.tauchen false) = .ja ∧ nachweisNoetig (.tauchen true) = .ja ∧ nachweisNoetig .gasrettung = .ja ∧
    nachweisNoetig (.hochspannungVorbereiten false) = .ja ∧ nachweisNoetig (.hochspannungVorbereiten true) = .nein ∧ nachweisNoetig (.andere .ja) = .offen ∧ nachweisNoetig (.andere .nein) = .nein := by decide

/-- **Schein allein genügt nicht:** Ohne Eignung oder Erfahrung bleibt die Arbeit verboten. Beim Sprengen zählt auch die Verlässlichkeit, beim Stapler nicht. -/
theorem zeugnis_allein_genuegt_nicht :
    verboten (.stapler false) .beschaeftigte { mitSchein with geeignet := .nein } = .ja ∧ verboten (.stapler false) .beschaeftigte { mitSchein with erfahren := .nein } = .ja ∧
    verboten (.sprengen false) .beschaeftigte mitSchein = .nein ∧ verboten (.sprengen false) .beschaeftigte { mitSchein with verlaesslich := .nein } = .ja ∧ verboten (.stapler false) .beschaeftigte { mitSchein with verlaesslich := .nein } = .nein := by decide

/-- **Beim Sprengen nur helfen:** Dafür braucht es kein Zeugnis. Wer nicht geeignet, nicht erfahren genug oder nicht verlässlich ist, darf auch nicht helfen. -/
theorem sprenggehilfe_muss_verlaesslich_sein :
    verboten (.sprengen true) .beschaeftigte ⟨.keiner, .ja, .ja, .ja⟩ = .nein ∧ verboten (.sprengen true) .beschaeftigte ⟨.keiner, .nein, .nein, .nein⟩ = .ja ∧ verboten (.sprengen true) .beschaeftigte ⟨.keiner, .ja, .ja, .nein⟩ = .ja ∧
    verboten (.sprengen true) .beschaeftigte ⟨.keiner, .nein, .ja, .ja⟩ = .ja ∧ verboten (.sprengen true) .beschaeftigte ⟨.keiner, .ja, .nein, .ja⟩ = .ja ∧ verboten (.sprengen false) .beschaeftigte ⟨.keiner, .ja, .ja, .ja⟩ = .ja := by decide

/-- **Hochspannung vorbereiten:** Zeugnis und Eignung sind nötig, Berufserfahrung verlangt § 62 Abs 4 nicht. -/
theorem hochspannung_ohne_berufserfahrung :
    verboten (.hochspannungVorbereiten false) .beschaeftigte { mitSchein with erfahren := .nein } = .nein ∧ verboten (.hochspannungVorbereiten false) .beschaeftigte { mitSchein with geeignet := .nein } = .ja ∧
    verboten (.hochspannungVorbereiten false) .beschaeftigte { mitSchein with nachweis := .keiner } = .ja ∧ verboten .gasrettung .beschaeftigte { mitSchein with erfahren := .nein } = .ja := by decide

/-- **Ausnahme vom Zeugnis:** Ob § 62 bei ausgenommenen Arbeiten trotzdem eine geeignete Person verlangt, ist offen. Bei anderen Arbeiten mit vergleichbarem Risiko ist es verboten. -/
theorem ohne_eignung_nicht_sicher_erlaubt :
    verboten (.stapler true) .beschaeftigte ⟨.keiner, .nein, .ja, .ja⟩ = .offen ∧ verboten (.kran .handbetrieben) .beschaeftigte ⟨.keiner, .nein, .ja, .ja⟩ = .offen ∧ verboten (.hochspannungVorbereiten true) .beschaeftigte ⟨.keiner, .nein, .ja, .ja⟩ = .offen ∧
    verboten (.kran .anderer) .beschaeftigte { mitSchein with geeignet := .nein } = .ja ∧ verboten (.andere .ja) .beschaeftigte ⟨.keiner, .nein, .ja, .ja⟩ = .ja ∧ verboten (.andere .ja) .beschaeftigte ⟨.keiner, .ja, .ja, .ja⟩ = .offen ∧ verboten (.andere .nein) .beschaeftigte ⟨.keiner, .nein, .ja, .ja⟩ = .nein := by decide

/-- **Schon vor 2008 bei Taucharbeiten:** Signalpersonen mit mindestens zwei Jahren brauchen kein Zeugnis. Für das Tauchen selbst ist es offen. -/
theorem tauchen_vor_2008 :
    verboten (.tauchen true) .beschaeftigte { mitSchein with nachweis := .tauchenVor2008 } = .nein ∧ verboten (.tauchen false) .beschaeftigte { mitSchein with nachweis := .tauchenVor2008 } = .offen ∧
    verboten (.tauchen false) .beschaeftigte { mitSchein with nachweis := .keiner } = .ja ∧ verboten (.tauchen true) .beschaeftigte ⟨.tauchenVor2008, .nein, .ja, .ja⟩ = .ja ∧ verboten (.stapler false) .beschaeftigte { mitSchein with nachweis := .tauchenVor2008 } = .ja := by decide

/-- **Der Chef am Stapler:** Er braucht den Schein, wenn er sonst Beschäftigte gefährdet. -/
theorem chef_braucht_auch_schein :
    verboten (.stapler false) (.arbeitgeber .ja) { mitSchein with nachweis := .keiner } = .ja ∧ verboten (.stapler false) (.arbeitgeber .nein) { mitSchein with nachweis := .keiner } = .nein ∧ verboten (.stapler false) (.arbeitgeber .offen) { mitSchein with nachweis := .keiner } = .offen := by decide

/-- **Entsandt aus dem Ausland:** Vier Wochen im Jahr geht es mit einer Bestätigung. Für Sprengarbeiten braucht es zusätzlich zwei Jahre Erfahrung. -/
theorem entsandt_vier_wochen :
    nachweisGenuegt (.stapler false) (.entsandt 28 true false) = .ja ∧ nachweisGenuegt (.stapler false) (.entsandt 29 true true) = .nein ∧ nachweisGenuegt (.stapler false) (.entsandt 10 false true) = .nein ∧
    nachweisGenuegt (.sprengen false) (.entsandt 10 true false) = .nein ∧ nachweisGenuegt (.sprengen false) (.entsandt 10 true true) = .ja := by decide

/-- **Aufsicht:** Beim Tauchen immer, sonst wenn die Gefahr es verlangt. -/
theorem aufsicht_beim_tauchen :
    aufsichtNoetig (.tauchen false) .nein .nein = .ja ∧ aufsichtNoetig (.stapler false) .nein .nein = .nein ∧ aufsichtNoetig (.andere .ja) .ja .nein = .ja ∧ aufsichtNoetig (.andere .nein) .nein .ja = .ja := by decide

/-- **Schein weg:** wenn die Person nicht mehr geeignet ist oder nach einem Vorfall die Sicherheit fehlt. -/
theorem entzug_ohne_grobes_verschulden :
    entziehen .nein none = .ja ∧ entziehen .ja (some .nein) = .ja ∧ entziehen .ja (some .ja) = .nein ∧ entziehen .ja none = .nein ∧ entziehen .offen none = .offen := by decide

/-- **Meldung:** Weiß der Betrieb von Umständen, die zum Entzug führen könnten, muss er sie dem Arbeitsinspektorat melden. -/
theorem betrieb_muss_melden : melden true .ja = .ja ∧ melden false .ja = .nein ∧ melden true .nein = .nein := by decide

end AustrianLawLean.ASchG.Fachkenntnisse
