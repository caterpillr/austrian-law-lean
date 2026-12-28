import AustrianLawLean.KAKuG.Krankengeschichte
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ethikkommission im Spital (§ 8c KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 8c (`NOR40179630`).

* **Neue Methoden:** Bevor ein Spital eine neue medizinische Methode anwendet, muss der Leiter der Abteilung die Ethikkommission befassen.
* **Forschung und Pflege:** Bei angewandter Forschung, Pflegeforschung und neuen Konzepten in Pflege und Behandlung kann die Kommission befasst werden. Eine Pflicht ist das hier nicht.
* **Studien mit Arzneimitteln und Medizinprodukten:** Auch sie beurteilt die Kommission. Wann das nötig ist, regeln andere Gesetze.
* **Mitglieder:** Mindestens zehn Rollen müssen vertreten sein, darunter Medizin, Pflege, Recht, Patientenvertretung, eine Behindertenorganisation und Senioren.
* **Unabhängig:** Mitglieder müssen Beziehungen zur Industrie offenlegen und sich enthalten, wenn diese Zweifel an ihrer Unbefangenheit wecken können. Weisungen sind ausgeschlossen.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 8c gilt in dieser Fassung seit 24. Februar 2016. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §8c`.

* **VwGH 23. 10. 2012, 2009/10/0254:** Die Beurteilung durch eine Ethikkommission ist ein Gutachten von Sachverständigen, keine verbindliche Entscheidung. Das betraf eine Kommission nach dem Arzneimittelgesetz, der VwGH nennt Kommissionen nach § 8c ausdrücklich mit.

## Zweifel

* **„kann“ und „zu erfolgen“ in Abs 3a:** Satz 1 stellt die Befassung frei, Satz 2 sagt, wer sie vornimmt. Das Modell liest daraus keine Pflicht.
* **Nicht-interventionelle Studien:** Abs 1 nennt sie als Aufgabe der Kommission, Abs 3 und 3a regeln aber nicht, ob sie befasst werden muss. Das Ergebnis ist `offen`.
* **Befassen heißt nicht zustimmen:** Abs 3 verlangt vor einer neuen Methode nur die „Befassung“ der Kommission. Ob das Spital ihre Beurteilung abwarten muss, sagt das KAKuG nicht, und es nennt auch keine Frist dafür.
* **Eine Person in zwei Rollen:** Nur Z 9 verlangt ausdrücklich eine weitere Person. Das Modell zählt Rollen, nicht Personen.

## Nicht modelliert

* @nicht-modelliert 10010285/p8c/abs1/z4/satz3: Personal und Sachmittel für die Kommission, ohne Maß.
* @nicht-modelliert 10010285/p8c/abs1/z4/satz4: Kostenbeitrag nach Erfahrungswerten, kein Betrag.
* @nicht-modelliert 10010285/p8c/abs2: Inhalt der Beurteilung, „insbesondere“.
* Abs 4 Satz 1, „in einem ausgewogenen Verhältnis aus Frauen und Männern“: Das Gesetz nennt keine Zahl und keine Folge. `stammrollen` prüft das nicht.
* @nicht-modelliert 10010285/p8c/abs4/s1: gleich qualifizierter Vertreter für jedes Mitglied.
* @nicht-modelliert 10010285/p8c/abs5/satz3: weitere Experten „erforderlichenfalls“.
* @nicht-modelliert 10010285/p8c/abs6/satz1: Geschäftsordnung mit Genehmigung der Landesregierung, ohne nähere Regel zum Inhalt.
* @nicht-modelliert 10010285/p8c/abs6/satz2: Auftrag an die Länder, Weisungen auszuschließen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8c KAKuG: Ethikkommission bei neuen Methoden, Forschung und Pflege, Mitglieder, Befangenheit, Protokolle | `neue_methode_nur_mit_kommission`, `mitglieder_der_kommission`, `beziehungen_zur_industrie`

namespace AustrianLawLean.KAKuG.Ethikkommission

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Wann und durch wen (Abs 1, 3, 3a, 8) -/

/-- Was die Ethikkommission beurteilt. -/
inductive Vorhaben where
  /-- Klinische Prüfung eines Arzneimittels. `multizentrisch`: an mehreren Orten. -/
  | arzneimittelpruefung (multizentrisch : Bool)
  /-- Klinische Prüfung eines Medizinprodukts. -/
  | medizinproduktpruefung
  | neueMedizinischeMethode
  | nichtInterventionelleStudie
  | angewandteForschung
  /-- Pflegeforschung mit Experiment oder Intervention. -/
  | pflegeforschung
  /-- Neues Pflegekonzept oder neue Pflegemethode. -/
  | neuePflege
  /-- Neues Behandlungskonzept oder neue Behandlungsmethode, die keine neue medizinische Methode nach Abs 3 ist. -/
  | neueBehandlung
  deriving DecidableEq, Repr

/-- § 8c Abs 1, 3 und 3a: Muss die Ethikkommission nach dem KAKuG vorher befasst werden? `nein` heißt: Sie kann befasst werden. `offen` heißt: Das KAKuG regelt es nicht, bei klinischen Prüfungen gelten andere Gesetze.
    * @key 10010285/p8c/abs1/satz1
    * @key 10010285/p8c/abs1/z1
    * @key 10010285/p8c/abs1/z2
    * @key 10010285/p8c/abs1/z3
    * @key 10010285/p8c/abs1/z4/satz1
    * @key 10010285/p8c/abs3/satz2
    * @key 10010285/p8c/abs3a/satz1 -/
def befassungNoetig : Vorhaben → Wertung
  | .neueMedizinischeMethode => .ja
  | .angewandteForschung | .pflegeforschung | .neuePflege | .neueBehandlung => .nein
  | .arzneimittelpruefung _ | .medizinproduktpruefung | .nichtInterventionelleStudie => .offen

/-- Wer die Kommission befasst. -/
inductive Antragsteller where
  /-- Leiter der Abteilung oder anderen Organisationseinheit. -/
  | leiterDerEinheit
  | leiterDesPflegedienstes
  deriving DecidableEq, Repr

/-- § 8c Abs 3 Satz 2 und Abs 3a Satz 2: Wer befasst die Kommission? `none`: Das KAKuG sagt es nicht.
    * @key 10010285/p8c/abs3a/satz2 -/
def werBefasst : Vorhaben → Option Antragsteller
  | .neueMedizinischeMethode | .angewandteForschung | .neueBehandlung => some .leiterDerEinheit
  | .pflegeforschung | .neuePflege => some .leiterDesPflegedienstes
  | .arzneimittelpruefung _ | .medizinproduktpruefung | .nichtInterventionelleStudie => none

/-- **Neue Methode:** Nur hier verlangt das KAKuG die Ethikkommission. Der Leiter der Abteilung muss sie vorher befassen. -/
theorem neue_methode_nur_mit_kommission :
    befassungNoetig .neueMedizinischeMethode = .ja ∧ werBefasst .neueMedizinischeMethode = some .leiterDerEinheit ∧
    [Vorhaben.angewandteForschung, .pflegeforschung, .neuePflege, .neueBehandlung].all (fun v => befassungNoetig v == .nein) = true ∧
    [Vorhaben.arzneimittelpruefung true, .arzneimittelpruefung false, .medizinproduktpruefung, .nichtInterventionelleStudie].all (fun v => befassungNoetig v == .offen && werBefasst v == none) = true := by decide

/-- **Pflege und Behandlung:** Für die Pflege ist der Leiter des Pflegedienstes zuständig, für Forschung und Behandlung der Leiter der Abteilung. -/
theorem pflegedienst_befasst_selbst :
    [Vorhaben.pflegeforschung, .neuePflege].all (fun v => werBefasst v == some .leiterDesPflegedienstes) = true ∧
    [Vorhaben.angewandteForschung, .neueBehandlung].all (fun v => werBefasst v == some .leiterDerEinheit) = true := by decide

/-- § 8c Abs 3 Satz 1: Ist es eine neue medizinische Methode? `verbesserungZuErwarten`: Forschung und Erfahrung sprechen dafür.
    * @key 10010285/p8c/abs3/satz1 -/
def istNeueMethode (verbesserungZuErwarten : Wertung) (inOesterreichAngewendet : Bool) (ueberpruefungNoetig : Wertung) : Wertung :=
  und (ofBool (!inOesterreichAngewendet)) (und verbesserungZuErwarten ueberpruefungNoetig)

/-- **Was „neu“ heißt:** Eine Methode, die in Österreich schon angewendet wird, ist nicht neu. Dass sie im Ausland üblich ist, genügt nicht. -/
theorem neu_heisst_neu_in_oesterreich :
    istNeueMethode .ja false .ja = .ja ∧ istNeueMethode .ja true .ja = .nein ∧ istNeueMethode .nein false .ja = .nein ∧ istNeueMethode .ja false .nein = .nein := by decide

/-- § 8c Abs 1 und 8: Braucht das Spital eine eigene Ethikkommission? `gemeinsameDesLandes`: Das Land sieht eine gemeinsame Kommission für mehrere Spitäler vor, und sie ist auch für dieses Spital eingerichtet. `universitaet`: Es dient ganz oder teilweise der Forschung und Lehre einer medizinischen Universität oder Fakultät. `gleichwertig`: Dort gibt es eine gleichwertige Kommission, die diese Aufgaben übernimmt.
    * @key 10010285/p8c/abs1/z4/satz2
    * @key 10010285/p8c/abs8 -/
def eigeneKommissionNoetig (gemeinsameDesLandes universitaet : Bool) (gleichwertig : Wertung) : Wertung :=
  if gemeinsameDesLandes then .nein else if universitaet then gleichwertig.nicht else .ja

/-- **Ohne eigene Kommission:** Ein Spital braucht keine eigene, wenn das Land eine gemeinsame für mehrere Spitäler vorsieht. Für ein Unispital genügt auch eine gleichwertige Kommission der Universität. -/
theorem spital_ohne_eigene_kommission :
    eigeneKommissionNoetig true false .nein = .nein ∧ eigeneKommissionNoetig true true .nein = .nein ∧
    eigeneKommissionNoetig false true .ja = .nein ∧ eigeneKommissionNoetig false true .nein = .ja ∧ eigeneKommissionNoetig false false .ja = .ja := by decide

/-! ## Mitglieder (Abs 4, 4a, 5, 5a) -/

/-- Rolle in der Kommission. -/
inductive Rolle where
  /-- Arzt nach Z 1, siehe `arztGeeignet`. -/
  | arzt
  /-- Facharzt des betroffenen Fachs oder gegebenenfalls ein Zahnarzt, jeweils nicht Prüfer, bei Bedarf dazu ein anderer Gesundheitsberuf. -/
  | facharztDesFachs
  | pflege
  | jurist
  | pharmazeut
  | patientenvertreter
  | biometrie
  | behindertenorganisation
  | senioren
  /-- Seelsorge im Spital oder andere ethische Kompetenz. -/
  | ethik
  | qualitativeForschung
  | pharmakologie
  /-- Technischer Sicherheitsbeauftragter. Er ist beizuziehen. -/
  | technischerSicherheitsbeauftragter
  deriving DecidableEq, Repr

/-- § 8c Abs 4: Rollen, die immer vertreten sein müssen. Das ausgewogene Verhältnis von Frauen und Männern nach Satz 1 ist hier nicht geprüft.
    * @key 10010285/p8c/abs4/satz1
    * @key 10010285/p8c/abs4/z2
    * @key 10010285/p8c/abs4/z3
    * @key 10010285/p8c/abs4/z4
    * @key 10010285/p8c/abs4/z5
    * @key 10010285/p8c/abs4/z6
    * @key 10010285/p8c/abs4/z7
    * @key 10010285/p8c/abs4/z8
    * @key 10010285/p8c/abs4/z9 -/
def stammrollen : List Rolle :=
  [.arzt, .facharztDesFachs, .pflege, .jurist, .pharmazeut, .patientenvertreter, .biometrie, .behindertenorganisation, .senioren, .ethik]

/-- § 8c Abs 4a und 5: Rollen, die je nach Vorhaben dazukommen.
    * @key 10010285/p8c/abs4a
    * @key 10010285/p8c/abs5/satz1
    * @key 10010285/p8c/abs5/satz2 -/
def zusatzrollen : Vorhaben → List Rolle
  | .pflegeforschung | .neuePflege | .neueBehandlung => [.qualitativeForschung]
  | .medizinproduktpruefung => [.technischerSicherheitsbeauftragter]
  | .arzneimittelpruefung true => [.pharmakologie]
  | .arzneimittelpruefung false | .neueMedizinischeMethode | .nichtInterventionelleStudie | .angewandteForschung => []

/-- § 8c Abs 4, 4a und 5: Rollen, die für dieses Vorhaben noch fehlen. -/
def fehlt (v : Vorhaben) (besetzt : List Rolle) : List Rolle := (stammrollen ++ zusatzrollen v).filter (!besetzt.contains ·)

/-- **Mitglieder:** Zehn Rollen sind immer nötig. Bei Pflegeforschung kommt qualitative Forschung dazu, bei Medizinprodukten der Technische Sicherheitsbeauftragte, bei Arzneimittelstudien an mehreren Orten die Pharmakologie. -/
theorem mitglieder_der_kommission :
    stammrollen.length = 10 ∧ fehlt .neueMedizinischeMethode stammrollen = [] ∧ fehlt .angewandteForschung (stammrollen.erase .patientenvertreter) = [.patientenvertreter] ∧
    [Vorhaben.pflegeforschung, .neuePflege, .neueBehandlung].all (fun v => fehlt v stammrollen == [.qualitativeForschung]) = true ∧
    fehlt .medizinproduktpruefung stammrollen = [.technischerSicherheitsbeauftragter] ∧ fehlt (.arzneimittelpruefung true) stammrollen = [.pharmakologie] ∧ fehlt (.arzneimittelpruefung false) stammrollen = [] ∧
    fehlt .neueMedizinischeMethode [] = [.arzt, .facharztDesFachs, .pflege, .jurist, .pharmazeut, .patientenvertreter, .biometrie, .behindertenorganisation, .senioren, .ethik] := by decide

/-- § 8c Abs 4 Z 1: Darf dieser Arzt die Rolle nach Z 1 übernehmen?
    * @key 10010285/p8c/abs4/z1 -/
def arztGeeignet (selbstaendigImInland aerztlicherLeiter pruefer : Bool) : Bool := selbstaendigImInland && !aerztlicherLeiter && !pruefer

/-- **Nicht in eigener Sache:** Der ärztliche Leiter und der Prüfer der Studie scheiden für die Rolle nach Z 1 aus. -/
theorem leiter_und_pruefer_ausgeschlossen :
    arztGeeignet true false false = true ∧ arztGeeignet true true false = false ∧ arztGeeignet true false true = false ∧ arztGeeignet false false false = false := by decide

/-- Beziehung eines Mitglieds zur Pharma- oder Medizinprodukteindustrie. -/
inductive Beziehung where
  | keine
  /-- `weckt`: Sie kann in dieser Sache Zweifel an der vollen Unbefangenheit wecken. -/
  | vorhanden (weckt : Wertung)
  deriving DecidableEq, Repr

/-- § 8c Abs 5a Satz 1: Muss das Mitglied dem Träger etwas offenlegen?
    * @key 10010285/p8c/abs5a/satz1 -/
def offenlegen (b : Beziehung) : Bool := b != .keine

/-- § 8c Abs 5a Satz 2: Muss sich das Mitglied in dieser Sache enthalten? `andererGrund`: Es ist aus einem anderen Grund befangen.
    * @key 10010285/p8c/abs5a/satz2 -/
def enthalten (b : Beziehung) (andererGrund : Wertung) : Wertung :=
  match b with
  | .keine => andererGrund
  | .vorhanden weckt => weckt.oder andererGrund

/-- **Beziehungen zur Industrie:** Offenzulegen ist jede. Enthalten muss sich das Mitglied nur, wenn sie Zweifel an der Unbefangenheit wecken kann oder ein anderer Grund besteht. -/
theorem beziehungen_zur_industrie :
    offenlegen .keine = false ∧ offenlegen (.vorhanden .nein) = true ∧ enthalten (.vorhanden .nein) .nein = .nein ∧ enthalten (.vorhanden .ja) .nein = .ja ∧
    enthalten (.vorhanden .nein) .ja = .ja ∧ enthalten .keine .ja = .ja ∧ enthalten .keine .nein = .nein := by decide

/-! ## Sitzung und Protokoll (Abs 6a, 7) -/

/-- § 8c Abs 6a: Darf der Leiter der betroffenen Organisationseinheit in der Sitzung Stellung nehmen? Für andere Vorhaben sagt das Gesetz nichts.
    * @key 10010285/p8c/abs6a -/
def leiterNimmtStellung : Vorhaben → Wertung
  | .pflegeforschung | .neuePflege => .ja
  | _ => .offen

/-- Wer das Protokoll bekommt. -/
inductive Empfaenger where
  | aerztlicherLeiter
  | pruefer
  | leiterDerEinheit
  | leiterDesPflegedienstes
  /-- Ärztliche Leiter der betroffenen Organisationseinheiten. -/
  | aerztlicheLeiterDerEinheiten
  deriving DecidableEq, Repr

/-- § 8c Abs 7 Satz 1 und 2: Über jede Sitzung gibt es ein Protokoll. Wer bekommt es?
    * @key 10010285/p8c/abs7/satz1
    * @key 10010285/p8c/abs7/satz2 -/
def protokollAn : Vorhaben → List Empfaenger
  | .arzneimittelpruefung _ | .medizinproduktpruefung => [.aerztlicherLeiter, .pruefer]
  | .neueMedizinischeMethode | .angewandteForschung | .neueBehandlung => [.aerztlicherLeiter, .leiterDerEinheit]
  | .pflegeforschung | .neuePflege => [.aerztlicherLeiter, .leiterDesPflegedienstes, .aerztlicheLeiterDerEinheiten]
  | .nichtInterventionelleStudie => [.aerztlicherLeiter]

/-- **Protokoll:** Der ärztliche Leiter bekommt es immer, dazu die Person, die das Vorhaben führt. Bei der Pflege dürfen die Abteilungsleiter auch in der Sitzung Stellung nehmen. -/
theorem protokoll_der_sitzung :
    protokollAn (.arzneimittelpruefung true) = [.aerztlicherLeiter, .pruefer] ∧ protokollAn .medizinproduktpruefung = [.aerztlicherLeiter, .pruefer] ∧
    [Vorhaben.neueMedizinischeMethode, .angewandteForschung, .neueBehandlung].all (fun v => protokollAn v == [.aerztlicherLeiter, .leiterDerEinheit] && leiterNimmtStellung v == .offen) = true ∧
    [Vorhaben.pflegeforschung, .neuePflege].all (fun v => protokollAn v == [.aerztlicherLeiter, .leiterDesPflegedienstes, .aerztlicheLeiterDerEinheiten] && leiterNimmtStellung v == .ja) = true ∧
    protokollAn .nichtInterventionelleStudie = [.aerztlicherLeiter] := by decide

/-- **Protokolle aufheben:** Für sie gilt dieselbe Regel wie für Krankengeschichten, also mindestens 30 Jahre (`Krankengeschichte.fristZulaessig`).
    * @key 10010285/p8c/abs7/satz3 -/
theorem protokolle_30_jahre :
    Krankengeschichte.fristZulaessig .krankengeschichte 30 = true ∧ Krankengeschichte.fristZulaessig .krankengeschichte 29 = false := by decide

end AustrianLawLean.KAKuG.Ethikkommission
