import AustrianLawLean.Grundlagen.Wertung

/-!
# Hygiene, sichere Geräte und Personalplanung im Spital (§§ 8a, 8b, 8d KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 8a (`NOR40211923`), § 8b (`NOR40010393`), § 8d (`NOR40120527`).

* **Hygiene:** Jede Krankenanstalt braucht einen Arzt, der für die Hygiene zuständig ist, ein Zahnambulatorium kann dafür auch einen Zahnarzt bestellen. Spitäler mit Betten brauchen zusätzlich eine Hygienefachkraft aus der Pflege und ein Hygieneteam.
* **Infektionen im Spital:** Jede Krankenanstalt muss laufend elektronisch aufzeichnen, welche Infektionen im Haus entstehen (nosokomiale Infektionen). Die Leitung muss daraus Maßnahmen ableiten und umgehend umsetzen lassen.
* **Daten:** Für diese Überwachung darf das Spital Daten von Patienten pseudonymisiert verarbeiten und anonymisiert weitergeben.
* **Geräte:** Ein Technischer Sicherheitsbeauftragter prüft regelmäßig Geräte und Anlagen. Seine Bestellung ist dem Land anzuzeigen.
* **Personal:** Spitäler mit Betten müssen regelmäßig ihren Personalbedarf ermitteln und dem Land jährlich berichten.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 8a gilt in dieser Fassung seit 16. Jänner 2019, § 8b seit 9. August 2000, § 8d seit 19. August 2010. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §8a`, `§8b` und `§8d`. Kein Treffer.

## Zweifel

* **Ärztlicher Leiter als Hygienebeauftragter:** Abs 5 erlaubt das ausdrücklich nur in selbständigen Ambulatorien. Für andere Häuser sagt das Gesetz nichts, das Ergebnis ist `offen`.
* **Daten in anderer Form:** § 8a Abs 4a gibt dafür keine Erlaubnis. Ob eine andere Vorschrift sie gibt, ist nicht geprüft. Das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p8a/abs1/satz3: Umfang der Beschäftigung nach Größe und Angebot, keine Zahl.
* @nicht-modelliert 10010285/p8a/abs2/satz2: Hygienefachkraft hauptberuflich, wenn die Größe es erfordert, keine Zahl.
* @nicht-modelliert 10010285/p8a/abs4/satz1: Beschreibung der Aufgaben des Hygieneteams.
* @nicht-modelliert 10010285/p8a/abs4/satz3: fachliche Begleitung der Überwachung.
* @nicht-modelliert 10010285/p8a/abs4/satz4: Überwachung nach dem Stand der Wissenschaft.
* @nicht-modelliert 10010285/p8b/abs2/satz1: Prüfung „regelmäßig“, ohne Zeitabstand.
* @nicht-modelliert 10010285/p8b/abs2/satz2: Behebung von Mängeln, ohne Frist.
* @nicht-modelliert 10010285/p8b/abs3: Zusammenarbeit mit Strahlenschutz und Arbeitsmedizin.
* @nicht-modelliert 10010285/p8b/abs4/satz1: Beratung der Leitung.
* @nicht-modelliert 10010285/p8d/t1/satz2: Personalplanung durch „fachlich geeignete“ Personen, kein Maßstab.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8a, 8b, 8d KAKuG: Hygienebeauftragter und Hygieneteam, Infektionen im Spital, Technischer Sicherheitsbeauftragter, Personalbedarf | `hygieneteam_nur_mit_betten`, `hygienearzt_nach_haus`, `infektionsdaten`

namespace AustrianLawLean.KAKuG.HygieneUndTechnik

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was ein Spital für Hygiene, Technik und Personal haben oder tun muss. -/
inductive Baustein where
  /-- Krankenhaushygieniker oder Hygienebeauftragter. -/
  | hygienearzt
  /-- Hygienefachkraft aus dem gehobenen Dienst für Gesundheits- und Krankenpflege. -/
  | hygienefachkraft
  | hygieneteam
  /-- Hygieneplan, den das Hygieneteam erstellt. -/
  | hygieneplan
  /-- Laufende elektronische Aufzeichnungen über Infektionen, die im Spital entstehen. -/
  | infektionenAufzeichnen
  /-- Infektionen bewerten und Maßnahmen umgehend umsetzen. -/
  | infektionenBewerten
  /-- Teilnahme an der österreichweiten Erfassung. -/
  | infektionenMelden
  | technischerSicherheitsbeauftragter
  /-- Personalbedarf regelmäßig ermitteln. -/
  | personalbedarf
  deriving DecidableEq, Repr

/-- §§ 8a, 8b und 8d: Verlangt das KAKuG diesen Baustein? `betten`: Es ist eine bettenführende Krankenanstalt. `nein` heißt nur, dass diese Paragrafen es nicht verlangen.
    * @key 10010285/p8a/abs2/satz1
    * @key 10010285/p8a/abs3
    * @key 10010285/p8a/abs4/satz2
    * @key 10010285/p8a/abs6
    * @key 10010285/p8a/abs7
    * @key 10010285/p8b/abs1/satz1
    * @key 10010285/p8d/t1/satz1 -/
def verlangt (betten : Bool) : Baustein → Bool
  | .hygienefachkraft | .hygieneteam | .hygieneplan | .personalbedarf => betten
  | .hygienearzt | .infektionenAufzeichnen | .infektionenBewerten | .infektionenMelden | .technischerSicherheitsbeauftragter => true

/-- **Mit und ohne Betten:** Hygienefachkraft, Hygieneteam, Hygieneplan und Personalbericht verlangt das Gesetz nur von Spitälern mit Betten, den Rest von jedem Ambulatorium. -/
theorem hygieneteam_nur_mit_betten :
    [Baustein.hygienefachkraft, .hygieneteam, .hygieneplan, .personalbedarf].all (fun b => verlangt true b && !verlangt false b) = true ∧
    [Baustein.hygienearzt, .infektionenAufzeichnen, .infektionenBewerten, .infektionenMelden, .technischerSicherheitsbeauftragter].all (fun b => verlangt true b && verlangt false b) = true := by decide

/-- Person, die für die Hygiene zuständig sein soll. -/
inductive Person where
  /-- Facharzt für Hygiene und Mikrobiologie (Krankenhaushygieniker). -/
  | facharztHygiene
  /-- Anderer Arzt, der selbständig arbeiten darf. -/
  | arzt (fachlichGeeignet : Wertung)
  /-- Zahnarzt, der selbständig arbeiten darf. -/
  | zahnarzt (fachlichGeeignet : Wertung)
  /-- Facharzt für Mund-, Kiefer- und Gesichtschirurgie. -/
  | facharztKiefer (fachlichGeeignet : Wertung)
  | keinArzt
  deriving DecidableEq, Repr

/-- § 8a Abs 1: Darf diese Person für die Hygiene bestellt werden?
    * @key 10010285/p8a/abs1/satz1
    * @key 10010285/p8a/abs1/satz2 -/
def hygienearztBestellbar (zahnambulatorium : Bool) : Person → Wertung
  | .facharztHygiene => .ja
  | .arzt geeignet => if zahnambulatorium then .nein else geeignet
  | .zahnarzt geeignet => if zahnambulatorium then geeignet else .nein
  | .facharztKiefer geeignet => geeignet
  | .keinArzt => .nein

/-- **Wer für die Hygiene zuständig sein darf:** im Spital ein geeigneter Arzt, im Zahnambulatorium ein geeigneter Zahnarzt oder Kieferchirurg. Ein Facharzt für Hygiene darf es überall. -/
theorem hygienearzt_nach_haus :
    hygienearztBestellbar false (.arzt .ja) = .ja ∧ hygienearztBestellbar false (.zahnarzt .ja) = .nein ∧
    hygienearztBestellbar true (.arzt .ja) = .nein ∧ hygienearztBestellbar true (.zahnarzt .ja) = .ja ∧
    [true, false].all (fun z => hygienearztBestellbar z .facharztHygiene == .ja && hygienearztBestellbar z (.facharztKiefer .ja) == .ja && hygienearztBestellbar z (.facharztKiefer .nein) == .nein && hygienearztBestellbar z .keinArzt == .nein) = true := by decide

/-- § 8a Abs 5 Satz 1: Darf der ärztliche Leiter die Hygiene selbst übernehmen?
    * @key 10010285/p8a/abs5/satz1 -/
def leiterUebernimmtHygiene (selbstaendigesAmbulatorium : Bool) (fachlichGeeignet : Wertung) : Wertung :=
  if selbstaendigesAmbulatorium then fachlichGeeignet else .offen

/-- **Kleines Ambulatorium:** Der ärztliche Leiter darf die Hygiene selbst übernehmen, wenn er dafür geeignet ist. -/
theorem leiter_als_hygienebeauftragter :
    leiterUebernimmtHygiene true .ja = .ja ∧ leiterUebernimmtHygiene true .nein = .nein ∧ leiterUebernimmtHygiene false .ja = .offen := by decide

/-- Vorhaben, bei dem Fachleute mitreden. -/
inductive Vorhaben where
  /-- Planung eines Neu-, Zu- oder Umbaus. -/
  | bau
  /-- Anschaffung eines medizinisch-technischen Geräts oder einer technischen Einrichtung. `infektionsgefahr`: Dadurch kann eine Infektionsgefahr entstehen. -/
  | geraet (infektionsgefahr : Wertung)
  /-- Anschaffung anderer Güter. -/
  | andereGueter (infektionsgefahr : Wertung)
  deriving DecidableEq, Repr

/-- § 8a Abs 4 Satz 5 und Abs 5 Satz 2: Muss die Hygiene beigezogen werden? In Spitälern mit Betten ist das das Hygieneteam, in Ambulatorien der Hygienearzt. `nein` heißt nur, dass Satz 5 es nicht verlangt. Alle wichtigen Fragen der Hygiene muss das Team nach Satz 6 ohnehin beraten.
    * @key 10010285/p8a/abs4/satz5
    * @key 10010285/p8a/abs5/satz2 -/
def hygieneBeiziehen : Vorhaben → Wertung
  | .bau => .ja
  | .geraet gefahr | .andereGueter gefahr => gefahr

/-- § 8b Abs 4 Satz 2: Muss der Technische Sicherheitsbeauftragte beigezogen werden? Für andere Güter sagt das Gesetz nichts.
    * @key 10010285/p8b/abs4/satz2 -/
def technikBeiziehen : Vorhaben → Wertung
  | .bau | .geraet _ => .ja
  | .andereGueter _ => .offen

/-- **Bauen und Einkaufen:** Bei jedem Umbau müssen Hygiene und Technik mitreden. Bei Geräten muss die Technik immer mitreden. Die Hygiene muss es nach § 8a Abs 4 Satz 5, wenn eine Infektionsgefahr entstehen kann. -/
theorem umbau_mit_hygiene_und_technik :
    hygieneBeiziehen .bau = .ja ∧ technikBeiziehen .bau = .ja ∧ hygieneBeiziehen (.geraet .nein) = .nein ∧ technikBeiziehen (.geraet .nein) = .ja ∧
    hygieneBeiziehen (.andereGueter .ja) = .ja ∧ technikBeiziehen (.andereGueter .ja) = .offen := by decide

/-- Form der Daten von Patienten. -/
inductive Datenform where
  | namentlich
  | pseudonymisiert
  | anonymisiert
  deriving DecidableEq, Repr

/-- § 8a Abs 4a: Darf das Spital die Daten zur Überwachung von Infektionen verwenden? `weitergeben`: Es geht um die Weitergabe, sonst um die Verarbeitung im Haus.
    * @key 10010285/p8a/abs4a -/
def datenErlaubt (weitergeben : Bool) : Datenform → Wertung
  | .namentlich => .offen
  | .pseudonymisiert => if weitergeben then .offen else .ja
  | .anonymisiert => .ja

/-- **Daten über Infektionen:** Im Haus darf das Spital sie pseudonymisiert verarbeiten, weitergeben darf es sie anonymisiert. Zu anderen Formen sagt § 8a nichts. -/
theorem infektionsdaten :
    datenErlaubt false .pseudonymisiert = .ja ∧ datenErlaubt true .pseudonymisiert = .offen ∧ datenErlaubt true .anonymisiert = .ja ∧ datenErlaubt false .anonymisiert = .ja ∧ datenErlaubt false .namentlich = .offen := by decide

/-- Was jemand mitzuteilen hat. -/
inductive Mitteilung where
  /-- Bestellung des Technischen Sicherheitsbeauftragten. -/
  | bestellungTechnik
  /-- Ergebnis einer technischen Prüfung, ein Mangel oder seine Behebung. -/
  | technischePruefung
  /-- Beschlossene Vorschläge des Hygieneteams. -/
  | hygienevorschlag
  /-- Anonyme Daten über Infektionen im Spital. -/
  | infektionsdaten
  /-- Ergebnis der Personalplanung. -/
  | personalplanung
  deriving DecidableEq, Repr

/-- Wer eine Mitteilung bekommt. -/
inductive Empfaenger where
  | landesregierung
  | gesundheitsministerium
  | aerztlicherLeiter
  | verwalter
  /-- Die Verantwortlichen für die Umsetzung im Spital. -/
  | umsetzung
  deriving DecidableEq, Repr

/-- Wann mitzuteilen ist. -/
inductive Zeitpunkt where
  | unverzueglich
  | jaehrlich
  /-- Das Gesetz nennt keinen Zeitpunkt. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- §§ 8a, 8b und 8d: Wer bekommt die Mitteilung, und wann?
    * @key 10010285/p8a/abs4/satz6
    * @key 10010285/p8a/abs4/satz7
    * @key 10010285/p8a/abs8
    * @key 10010285/p8b/abs1/satz2
    * @key 10010285/p8b/abs2/satz3
    * @key 10010285/p8d/t1/satz3 -/
def mitteilen : Mitteilung → List Empfaenger × Zeitpunkt
  | .bestellungTechnik => ([.landesregierung], .nichtGenannt)
  | .technischePruefung => ([.aerztlicherLeiter, .verwalter], .unverzueglich)
  | .hygienevorschlag => ([.umsetzung], .nichtGenannt)
  | .infektionsdaten => ([.gesundheitsministerium], .jaehrlich)
  | .personalplanung => ([.landesregierung], .jaehrlich)

/-- **Berichte:** Technische Mängel gehen unverzüglich an den ärztlichen Leiter und den Verwalter, Infektionsdaten jährlich an das Ministerium, die Personalplanung jährlich an das Land. -/
theorem berichte_an_wen :
    mitteilen .technischePruefung = ([.aerztlicherLeiter, .verwalter], .unverzueglich) ∧ mitteilen .infektionsdaten = ([.gesundheitsministerium], .jaehrlich) ∧
    mitteilen .personalplanung = ([.landesregierung], .jaehrlich) ∧ mitteilen .bestellungTechnik = ([.landesregierung], .nichtGenannt) ∧ mitteilen .hygienevorschlag = ([.umsetzung], .nichtGenannt) := by decide

end AustrianLawLean.KAKuG.HygieneUndTechnik
