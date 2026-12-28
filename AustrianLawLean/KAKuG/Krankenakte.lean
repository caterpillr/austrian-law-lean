import AustrianLawLean.KAKuG.Krankengeschichte
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Krankenakte im Spital: wer schweigen muss, wer Kopien bekommt (§§ 9, 9a, 10 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 9 (`NOR40271164`), § 9a (`NOR40203843`), § 10 (`NOR40203841`).

* **Schweigepflicht:** Sie gilt für alle Beschäftigten des Spitals und seines Trägers, auch für Mitglieder der Ausbildungs- und der Ethikkommission. Geschützt sind Gesundheit und persönliche Verhältnisse der Patienten.
* **Eigene Akte:** Patienten dürfen ihre Krankengeschichte einsehen und Kopien bekommen. Die erste Kopie ist kostenlos (Art 15 Abs 3 DSGVO, `DSGVO/Betroffenenrechte.lean`).
* **Andere Stellen:** Auch sie bekommen Kopien kostenlos. Das gilt für Ärzte und Spitäler, die einweisen oder weiterbehandeln. Gerichte und Behörden bekommen sie, wenn der Gesundheitszustand für eine Entscheidung im öffentlichen Interesse von Bedeutung ist, Sozialversicherung und Landesgesundheitsfonds, soweit sie sie für ihre Aufgaben brauchen.
* **Was in die Akte muss:** Auch eine Patientenverfügung, ein Widerspruch gegen die Organspende und der Grund, warum jemand nicht aufgenommen wurde, sind zu dokumentieren.
* **Was nicht hinein darf:** Geheimnisse, die Psychologen, Psychotherapeuten oder ihren Hilfspersonen im Beruf anvertraut oder bekannt geworden sind. Dass es eine solche Betreuung gab, ist dagegen zu dokumentieren.
* **Aufheben:** Krankengeschichten mindestens 30 Jahre. Kürzere Fristen kann das Land nur in wenigen Fällen vorsehen (`Krankengeschichte.fristZulaessig`).
* **Grundsatzgesetz:** Der Bund verpflichtet hier die Länder, den Spitälern diese Pflichten aufzuerlegen. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 9 gilt in dieser Fassung seit 1. September 2025, §§ 9a und 10 seit 25. Mai 2018. Frühere Zeiten sind nicht geprüft.

Den Inhalt der Krankengeschichte und die Ausnahmen von der Schweigepflicht rechnet `KAKuG/Krankengeschichte.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §9`, `§9a` und `§10`. Ein Treffer.

* **OGH RS0119345** (1 Ob 139/04d, 7 Ob 235/11a): Jeder Arzt muss dokumentieren, nicht nur Ärzte in Spitälern.

Im Volltext gelesen:

* **OGH 25. 5. 2000, 1 Ob 341/99z:** Der OGH gibt dort seine Entscheidung SZ 57/98 so wieder: »Auch die Erben oder nahen Angehörigen des Verstorbenen seien zur Einsicht berechtigt, wenn sie ein berechtigtes Interesse haben und der Persönlichkeitsschutz des Verstorbenen nicht entgegensteht.« Der Patient selbst hat das Recht auf Einsicht auch aus dem Behandlungsvertrag, »sofern therapeutische Gründe nicht entgegenstehen«. Die Entscheidung ist älter als die Datenschutz-Grundverordnung und als der heutige Wortlaut der Z 4a.

## Zweifel

* **Angehörige und private Versicherungen:** § 10 Abs 1 nennt sie nicht. Das Ergebnis ist `offen`, daneben gelten die Schweigepflicht und andere Gesetze, etwa zur Vollmacht oder zum Versicherungsvertrag. Nach dem Tod des Patienten können nahe Angehörige und Erben nach der Rechtsprechung ein Recht auf Einsicht haben (OGH 1 Ob 341/99z). Das rechnet das Modell nicht.
* **Weitergabe durch einen Dienstleister:** Sie ist „nur an Ärzte, Zahnärzte oder Krankenanstalten zulässig“, bei denen der Patient in Behandlung ist. Auch dann müssen andere Regeln erfüllt sein, das Ergebnis ist `offen`.
* **Beginn der 30 Jahre in § 9a:** Das Gesetz nennt ihn nicht. Das Modell rechnet ab dem Tag, den man eingibt.

## Nicht modelliert

* @nicht-modelliert 10010285/p9/abs3: Auftrag an die Länder, Strafen vorzusehen.
* @nicht-modelliert 10010285/p10/abs1/satz1: Einleitung, Auftrag an die Länder.
* @nicht-modelliert 10010285/p10/abs1/z5: Meldungen an Gesundheitsbehörden. Welche nötig sind, sagen andere Gesetze und Verträge zwischen Staaten.
* @nicht-modelliert 10010285/p10/abs2: Gutachten bleiben unberührt, keine eigene Regel.
* @nicht-modelliert 10010285/p10/abs5/satz2: Die Übertragung kann auch elektronische Verarbeitung umfassen, Klarstellung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9, 9a, 10 KAKuG: Schweigepflicht im Spital, Einsicht und Kopien der Krankengeschichte, Patientenverfügung, Datenschutz | `wer_schweigen_muss`, `kopien_der_krankengeschichte`, `therapiegeheimnis_nicht_in_die_akte`

namespace AustrianLawLean.KAKuG.Krankenakte

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Schweigepflicht (§ 9) -/

/-- Wer etwas über einen Patienten weiß. -/
inductive Person where
  /-- Beschäftigt im Spital oder beim Träger des Spitals. -/
  | beschaeftigt
  /-- Mitglied der Ausbildungskommission der Ärztekammer. -/
  | ausbildungskommission
  /-- Mitglied der Ethikkommission. -/
  | ethikkommission
  /-- Andere Person, etwa ein Besucher oder ein anderer Patient. -/
  | andere
  deriving DecidableEq, Repr

/-- Was die Person erfahren hat. -/
inductive Umstand where
  | gesundheit
  /-- Persönliche, wirtschaftliche oder sonstige Verhältnisse. -/
  | verhaeltnisse
  /-- Wer bei einer Organentnahme Spender oder Empfänger ist. -/
  | organspenderOderEmpfaenger
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Besteht nach dem Gesetz eine Schweigepflicht? Gilt sie schon nach einer anderen Vorschrift, bleibt es bei dieser. Für andere Personen sagt § 9 nichts. Ausnahmen prüft `Krankengeschichte.geheimhaltung`.
    * @key 10010285/p9/abs1/satz1
    * @key 10010285/p9/abs1/satz2 -/
def mussSchweigen (p : Person) (beruflichErfahren : Bool) : Umstand → Wertung
  | .gesundheit | .verhaeltnisse | .organspenderOderEmpfaenger => if beruflichErfahren && p != .andere then .ja else .offen

/-- **Wer schweigen muss:** alle Beschäftigten und die Mitglieder der zwei Kommissionen, zur Gesundheit und zu den persönlichen Verhältnissen. -/
theorem wer_schweigen_muss :
    [Person.beschaeftigt, .ausbildungskommission, .ethikkommission].all (fun p => [Umstand.gesundheit, .verhaeltnisse, .organspenderOderEmpfaenger].all (fun u => mussSchweigen p true u == .ja && mussSchweigen p false u == .offen)) = true ∧
    mussSchweigen .andere true .gesundheit = .offen := by decide

/-- **Ausnahmen:** Die Pflicht entfällt nach den Berufsregeln oder wenn ein öffentliches Interesse die Mitteilung rechtfertigt (`Krankengeschichte.geheimhaltung`).
    * @key 10010285/p9/abs2/satz1
    * @key 10010285/p9/abs2/satz2 -/
theorem ausnahmen_von_der_schweigepflicht :
    Krankengeschichte.geheimhaltung false false = .gilt ∧ Krankengeschichte.geheimhaltung true false = .durchbrochen ∧ Krankengeschichte.geheimhaltung false true = .durchbrochen := by decide

/-! ## Datenschutz (§ 9a) -/

/-- Recht nach der Datenschutz-Grundverordnung. -/
inductive Datenschutzrecht where
  /-- Information bei der Erhebung (Art 13 und 14). -/
  | information
  /-- Auskunft und Kopie (Art 15). -/
  | auskunft
  /-- Berichtigung (Art 16). -/
  | berichtigung
  /-- Einschränkung der Verarbeitung (Art 18). -/
  | einschraenkung
  /-- Widerspruch (Art 21). -/
  | widerspruch
  deriving DecidableEq, Repr

/-- § 9a Abs 1 und 2 Satz 1: Schließt das KAKuG dieses Recht aus? `dokumentationOderAbrechnung`: Das Spital verarbeitet die nötigen Daten für Krankengeschichte, Auskünfte oder Abrechnung. Dazu ist es ermächtigt. `nein` heißt nur, dass § 9a das Recht nicht ausschließt.
    * @key 10010285/p9a/abs1
    * @key 10010285/p9a/abs2/satz1 -/
def rechtAusgeschlossen (dokumentationOderAbrechnung : Bool) : Datenschutzrecht → Wertung
  | .information | .einschraenkung | .widerspruch => ofBool dokumentationOderAbrechnung
  | .auskunft | .berichtigung => .nein

/-- **Datenschutz im Spital:** Einen Widerspruch gegen die Krankengeschichte schließt das Gesetz aus. Auskunft und Berichtigung bleiben möglich. -/
theorem datenschutz_im_spital :
    [Datenschutzrecht.information, .einschraenkung, .widerspruch].all (fun r => rechtAusgeschlossen true r == .ja && rechtAusgeschlossen false r == .nein) = true ∧
    rechtAusgeschlossen true .auskunft = .nein ∧ rechtAusgeschlossen true .berichtigung = .nein := by decide

/-- § 9a Abs 2 Satz 2: Darf das Spital Daten, die es für Rechtsansprüche braucht, an diesem Tag noch speichern? `ab`: Tag, ab dem man rechnet.
    * @key 10010285/p9a/abs2/satz2 -/
def darfSpeichern (ab heute : Datum) : Wertung := if heute.le (ab.plusJahre 30) then .ja else .offen

/-- **Daten für Rechtsansprüche:** jedenfalls 30 Jahre. Danach sagt § 9a nichts. -/
theorem daten_fuer_rechtsansprueche :
    darfSpeichern ⟨2026, 3, 10⟩ ⟨2056, 3, 10⟩ = .ja ∧ darfSpeichern ⟨2026, 3, 10⟩ ⟨2056, 3, 11⟩ = .offen := by decide

/-! ## Krankengeschichte (§ 10) -/

/-- Was in die Aufzeichnungen des Spitals gehören könnte. -/
inductive Eintrag where
  | aufnahmeUndEntlassung
  /-- Grund, warum jemand nicht aufgenommen wurde. -/
  | grundDerAblehnung
  /-- Grund für eine Aufnahme nach § 22 Abs 1 letzter Satz. -/
  | grundDerAufnahme
  | patientenverfuegung
  /-- Widerspruch gegen eine Organentnahme. -/
  | widerspruchOrganspende
  /-- Niederschrift über eine Entnahme von Organen oder Gewebe. -/
  | entnahme
  /-- Geheimnis, das in der Psychologie oder Psychotherapie anvertraut oder bekannt wurde, auch einer Hilfsperson. -/
  | anvertrautInDerTherapie
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 1, 6, 7 und 8, Abs 4: Muss das Spital das aufzeichnen? `nein` beim anvertrauten Geheimnis heißt: Es darf es nicht.
    * @key 10010285/p10/abs1/z1
    * @key 10010285/p10/abs1/z6
    * @key 10010285/p10/abs1/z7
    * @key 10010285/p10/abs1/z8
    * @key 10010285/p10/abs4 -/
def aufzeichnen : Eintrag → Wertung
  | .aufnahmeUndEntlassung | .grundDerAblehnung | .grundDerAufnahme | .patientenverfuegung | .widerspruchOrganspende | .entnahme => .ja
  | .anvertrautInDerTherapie => .nein

/-- **Geheimnisse aus der Therapie:** Sie dürfen nicht in die Krankengeschichte. Patientenverfügung, Widerspruch und Ablehnungsgrund müssen dokumentiert werden. -/
theorem therapiegeheimnis_nicht_in_die_akte :
    aufzeichnen .anvertrautInDerTherapie = .nein ∧ [Eintrag.aufnahmeUndEntlassung, .grundDerAblehnung, .grundDerAufnahme, .patientenverfuegung, .widerspruchOrganspende, .entnahme].all (fun e => aufzeichnen e == .ja) = true := by decide

/-- Wer eine Kopie der Krankengeschichte will. -/
inductive Empfaenger where
  /-- Der Patient selbst. -/
  | patient
  /-- Arzt, Zahnarzt oder Krankenanstalt. `behandelt`: Sie weisen ein oder behandeln weiter. -/
  | arztOderSpital (behandelt : Bool)
  /-- Gericht oder Verwaltungsbehörde. `bedeutsam`: Der Gesundheitszustand ist für eine Entscheidung im öffentlichen Interesse von Bedeutung. -/
  | gerichtOderBehoerde (bedeutsam : Wertung)
  /-- Sozialversicherung oder Landesgesundheitsfonds, auch durch beauftragte Sachverständige. `erforderlich`: Sie brauchen es für ihre Aufgaben. -/
  | sozialversicherungOderFonds (erforderlich : Wertung)
  /-- Angehörige, private Versicherungen und andere. -/
  | andere
  deriving DecidableEq, Repr

/-- Nur ein klares Ja begründet hier die Pflicht. Sonst sagt § 10 Abs 1 nichts, ob das Spital die Kopie geben darf. -/
def jaOderOffen (w : Wertung) : Wertung := if w = .ja then .ja else .offen

/-- § 10 Abs 1 Z 4 und 4a: Muss das Spital die Kopie geben?
    * @key 10010285/p10/abs1/z4
    * @key 10010285/p10/abs1/z4a -/
def kopieGeben : Empfaenger → Wertung
  | .patient => .ja
  | .arztOderSpital behandelt => if behandelt then .ja else .offen
  | .gerichtOderBehoerde w | .sozialversicherungOderFonds w => jaOderOffen w
  | .andere => .offen

/-- **Kopien der Krankengeschichte:** Das Spital muss sie Patienten und behandelnden Ärzten geben. Gerichte und Behörden bekommen sie, wenn der Gesundheitszustand für eine Entscheidung im öffentlichen Interesse von Bedeutung ist, die Sozialversicherung, wenn sie sie für ihre Aufgaben braucht. Angehörige nennt das Gesetz nicht. -/
theorem kopien_der_krankengeschichte :
    kopieGeben .patient = .ja ∧ kopieGeben (.arztOderSpital true) = .ja ∧ kopieGeben (.arztOderSpital false) = .offen ∧
    kopieGeben (.gerichtOderBehoerde .ja) = .ja ∧ kopieGeben (.gerichtOderBehoerde .nein) = .offen ∧ kopieGeben (.sozialversicherungOderFonds .ja) = .ja ∧ kopieGeben (.sozialversicherungOderFonds .offen) = .offen ∧ kopieGeben .andere = .offen := by decide

/-- Wer einen Teil der Krankengeschichte führen muss. -/
inductive Verantwortlich where
  | behandelnderArzt
  /-- Wer für die Leistung verantwortlich ist, etwa in der Pflege. -/
  | leistungserbringer
  deriving DecidableEq, Repr

/-- § 10 Abs 3: Wer führt diesen Teil der Krankengeschichte? `none`: Für die Patientenverfügung sagt Abs 3 es nicht.
    * @key 10010285/p10/abs3 -/
def werFuehrt : Krankengeschichte.Pflichtinhalt → Option Verantwortlich
  | .anamnese | .statusPraesens | .krankheitsverlauf | .angeordneteMassnahmen | .aerztlicheLeistungenMitMedikation | .aufklaerung => some .behandelnderArzt
  | .sonstigeLeistungenWieMedizinischTechnische => some .leistungserbringer
  | .patientenverfuegung => none

/-- **Inhalt der Krankengeschichte:** Den ärztlichen Teil samt Aufklärung führt der behandelnde Arzt, Pflege und andere Leistungen die dafür Verantwortlichen.
    * @key 10010285/p10/abs1/z2 -/
theorem wer_die_krankengeschichte_fuehrt :
    Krankengeschichte.Pflichtinhalt.alle.map werFuehrt = [some .behandelnderArzt, some .behandelnderArzt, some .behandelnderArzt, some .behandelnderArzt, some .behandelnderArzt, some .behandelnderArzt, some .leistungserbringer, none] := by decide

/-- **Aufheben:** 30 Jahre. Bei ambulanter Behandlung kann das Land weniger vorsehen, aber nie unter zehn Jahren.
    * @key 10010285/p10/abs1/z3 -/
theorem krankengeschichte_dreissig_oder_zehn :
    Krankengeschichte.fristZulaessig .krankengeschichte 29 = false ∧ Krankengeschichte.fristZulaessig .krankengeschichte 30 = true ∧
    Krankengeschichte.fristZulaessig .ambulanteBehandlung 10 = true ∧ Krankengeschichte.fristZulaessig .ambulanteBehandlung 9 = false := by decide

/-- § 10 Abs 5 Satz 1: Darf ein anderer Rechtsträger die Krankengeschichten für das Spital speichern? `landErlaubt`: Das Landesgesetz ermächtigt dazu. `verschwiegen`: Für ihn und sein Personal gilt eine gesetzliche Schweigepflicht.
    * @key 10010285/p10/abs5/satz1 -/
def auslagern (landErlaubt verschwiegen : Bool) : Bool := landErlaubt && verschwiegen

/-- § 10 Abs 5 Satz 3: Darf das Spital Daten über diesen Dienstleister an jemanden weitergeben? `inBehandlung`: Der Patient ist dort in Behandlung.
    * @key 10010285/p10/abs5/satz3 -/
def weitergabeUeberDienstleister (arztOderKrankenanstalt inBehandlung : Bool) : Wertung := if arztOderKrankenanstalt && inBehandlung then .offen else .nein

/-- **Akte beim Dienstleister:** Er darf sie nur speichern, wenn das Landesgesetz es erlaubt und er schweigen muss. Weitergeben darf man über ihn höchstens an Ärzte und Spitäler, bei denen der Patient in Behandlung ist. -/
theorem akte_beim_dienstleister :
    auslagern true true = true ∧ auslagern false true = false ∧ auslagern true false = false ∧ weitergabeUeberDienstleister true true = .offen ∧ weitergabeUeberDienstleister true false = .nein ∧ weitergabeUeberDienstleister false true = .nein := by decide

end AustrianLawLean.KAKuG.Krankenakte
