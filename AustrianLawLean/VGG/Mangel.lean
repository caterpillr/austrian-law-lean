import AustrianLawLean.Grundlagen.Wertung

/-!
# Verbrauchergewährleistung: objektive Eigenschaften und Aktualisierungspflicht (§§ 6, 7 VGG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Verbrauchergewährleistungsgesetz (VGG,
Gesetzesnummer `20011654`) § 6 (`NOR40279638`, in Kraft seit 1. Oktober 2026) und § 7 (`NOR40237868`, seit
1. Jänner 2022). § 6 hatte bis 30. September 2026 die Fassung `NOR40237867`, die sich nur in einem Wort unterscheidet:
Abs 2 Z 5 nennt seit 1. Oktober 2026 auch die „Reparierbarkeit“ unter den Merkmalen, die der Verbraucher
vernünftigerweise erwarten kann. Die neue Fassung gilt nach § 29 Abs 4 VGG (`NOR40279642`) für Verträge, die nach dem
30. September 2026 geschlossen werden. Eine kundgemachte künftige Fassung gibt es nicht (Stichtag 1. Jänner 2028).

Zitate:
* **§ 6 Abs 1 VGG:** „Der Unternehmer haftet überdies dafür, dass die Ware oder die digitale Leistung zusätzlich zu
  den vertraglich vereinbarten Eigenschaften die objektiv erforderlichen Eigenschaften (Abs. 2, 3 und 4) hat. Das
  gilt nicht, soweit der Verbraucher bei Vertragsabschluss der Abweichung eines bestimmten Merkmals von den
  objektiv erforderlichen Eigenschaften ausdrücklich und gesondert zustimmt, nachdem er von dieser Abweichung
  eigens in Kenntnis gesetzt wurde.“
* **§ 6 Abs 2 VGG (Auszug):** „Die Ware oder die digitale Leistung muss 1. für die Zwecke geeignet sein, für die
  derartige Waren oder digitale Leistungen üblicherweise verwendet werden […] 5. die Menge, Qualität, Haltbarkeit,
  Reparierbarkeit, Funktionalität, Kompatibilität, Zugänglichkeit, Kontinuität, Sicherheit und sonstigen Merkmale
  aufweisen, die bei derartigen Waren oder digitalen Leistungen üblich sind und die der Verbraucher aufgrund der Art
  der Ware oder der digitalen Leistung und unter Berücksichtigung von öffentlichen Erklärungen, die vom Unternehmer
  oder einem seiner Vormänner oder in deren Auftrag, insbesondere in der Werbung oder auf dem Etikett, abgegeben
  wurden, vernünftigerweise erwarten kann.“
* **§ 6 Abs 3 VGG:** „Eine öffentliche Erklärung (Abs. 2 Z 5) ist nicht zu berücksichtigen, wenn der Unternehmer
  beweist, dass 1. er sie nicht kannte und vernünftigerweise nicht kennen konnte, 2. sie bis Vertragsabschluss in
  derselben Weise wie jener, in der sie abgegeben wurde, oder in einer vergleichbaren Weise berichtigt wurde oder
  3. sie die Entscheidung über den Erwerb der Ware oder der digitalen Leistung nicht beeinflussen konnte.“
* **§ 7 Abs 1 VGG:** „Bei Waren mit digitalen Elementen sowie bei digitalen Leistungen haftet der Unternehmer auch
  dafür, dass dem Verbraucher während der in Abs. 2 bestimmten Zeiträume – nach vorheriger Information – jene
  Aktualisierungen zur Verfügung gestellt werden, die notwendig sind, damit die Ware oder die digitale Leistung
  weiterhin dem Vertrag entspricht. Das gilt nicht, soweit der Verbraucher bei Vertragsabschluss einer Abweichung von
  der Aktualisierungspflicht ausdrücklich und gesondert zustimmt, nachdem er von dieser Abweichung eigens in Kenntnis
  gesetzt wurde.“
* **§ 7 Abs 2 VGG:** „Die Aktualisierungspflicht besteht, 1. wenn die digitale Leistung nach dem Vertrag einmal oder
  mehrmals einzeln bereitzustellen ist, während des Zeitraums, den der Verbraucher aufgrund der Art und des Zwecks der
  Ware und deren digitaler Elemente beziehungsweise der digitalen Leistung und unter Berücksichtigung der Umstände
  und der Art des Vertrags vernünftigerweise erwarten kann, oder 2. wenn die digitale Leistung nach dem Vertrag
  fortlaufend über einen bestimmten oder unbestimmten Zeitraum bereitzustellen ist, während der gesamten Dauer dieser
  Bereitstellungspflicht, bei Waren mit digitalen Elementen jedoch mindestens für zwei Jahre nach deren Übergabe.“
* **§ 7 Abs 3 VGG:** „Wenn der Verbraucher eine Aktualisierung, die ihm gemäß Abs. 1 zur Verfügung gestellt wurde, nicht
  innerhalb einer angemessenen Frist installiert, haftet der Unternehmer nicht für einen etwaigen Mangel, der allein
  auf das Unterbleiben dieser Aktualisierung zurückzuführen ist, sofern 1. der Unternehmer den Verbraucher über die
  Verfügbarkeit der Aktualisierung und über die Folgen eines Unterbleibens ihrer Installation informiert hat und 2.
  das Unterbleiben oder die nicht sachgemäße Durchführung der Installation durch den Verbraucher nicht auf eine
  mangelhafte Installationsanleitung zurückzuführen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "VGG §6" --gericht Justiz` und `"VGG §5"`: kein Treffer. Zu § 7 liegt keine
Rechtsprechung vor. Zur Parallele im ABGB (§ 922 Abs 2, öffentliche Äußerungen) wurde nicht gesucht.

Am 10. Dezember 2026 meldete der RIS-Abgleich zwei Rechtssätze des OGH unter „VGG §6“ (Abfrage `ris.py judikatur "VGG §6" --gericht
Justiz`, 2 Treffer). Beide sind alte Rechtssätze zum ABGB (1980 und 1990), denen das RIS die Entscheidung 8Ob29/26m (2026) als jüngste zuordnet; der
Entscheidungstext war am 10. Dezember 2026 im RIS nicht abrufbar, ob diese Entscheidung das VGG anwendet, ist daher nicht geprüft.
Als Auslegung des VGG sind die Rechtssätze damit nicht belegt:
* **OGH RS0018547** (ECLI:AT:OGH0002:1990:RS0018547, Normen laut RIS: ABGB § 922, VGG § 4, VGG § 6): „Eine Leistung ist nur dann
  mangelhaft im Sinne des § 922 ABGB, wenn sie qualitativ oder quantitativ hinter dem Geschuldeten, das heißt dem Vertragsinhalt,
  zurückbleibt.“ Lesart des Modells (nicht Inhalt des Rechtssatzes): Das passt zu § 6 Abs 1 VGG, der die objektiv erforderlichen
  Eigenschaften „zusätzlich zu den vertraglich vereinbarten“ nennt (`Objektiv`, `befund`); der Rechtssatz ändert am Modell nichts.
* **OGH RS0018070** (ECLI:AT:OGH0002:1980:RS0018070, Normen laut RIS: ABGB § 914, § 923, VGG § 6 Abs 1): „Die Zusage des Verkäufers, die
  verkaufte Heizung funktioniere, umfaßt nach redlicher Verkehrsübung auch deren vorschriftsgemäßen Zustand, also neben der
  technischen auch die rechtliche Mängelfreiheit, somit, daß die Anlage betriebssicher und kommissioniert ist.“ Das betrifft die
  Auslegung einer Zusage, also die vertraglich vereinbarten Eigenschaften (§ 5 VGG), die das Modell nicht abbildet (siehe „Nicht
  modelliert“); die objektiven Merkmale des § 6 bleiben Eingaben.

## Befunde

* **Wer die Abweichung nicht ausdrücklich, gesondert und nach eigener Aufklärung akzeptiert, kann nicht
  abbedungen haben (`zustimmung_braucht_alle_merkmale`):** Fehlt auch nur eines der vier Merkmale der
  Zustimmung (ausdrücklich, gesondert, vorab aufgeklärt, bei Vertragsabschluss), gilt die objektive Eigenschaft
  weiter. Ein Hinweis im Kleingedruckten genügt nicht.
* **Bei Waren mit digitalen Elementen beträgt die Aktualisierungsdauer mindestens zwei Jahre, auch bei kurzer
  Vertragsdauer (`warenmitdigitalem_mindestens_zwei_jahre`):** Ein Kopfhörer mit App, dessen Cloud-Dienst nur 12 Monate
  vertraglich bereitzustellen ist, muss trotzdem 24 Monate lang aktualisiert werden; bei einem reinen Abo gilt das nicht.
* **Der Verbraucher, der ein angebotenes Update nicht installiert, verliert nur dann den Anspruch, wenn er vorab
  informiert wurde (`ohne_information_haftet_unternehmer`).**
* **Ausgewiesen:** `zustimmung_braucht_alle_merkmale`, `objektive_abweichung_ohne_zustimmung`,
  `warenmitdigitalem_mindestens_zwei_jahre` und `ohne_information_haftet_unternehmer` entfalten nur die Definitionen
  (`Zustimmung.wirksam`, `befund`, `aktualisierungMonate`, `haftetFuerUnterlasseneAktualisierung`); die Rechtsaussage
  steckt in ihnen. Die Fassungen des § 6 (vor und ab 1. Oktober 2026) unterscheidet das Modell nicht (nur ein Wort).

## Wertung üblicher Zweck (AP 177)

Ob die Ware oder digitale Leistung „für die üblichen Zwecke geeignet“ ist (§ 6 Abs 2 Z 1), ist seit AP 177 eine
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := true`; die Voreinstellung ist `offen`. `Objektiv.erfuelltW`
verknüpft sie nach Kleene mit den übrigen Merkmalen (eine Bool-Funktion „erfüllt“, die bei `offen` `false` wäre, gibt es nicht mehr). Bei offener Wertung
(und ohne wirksame Zustimmung) liefert `befund` den Ausgang `objektiverMangelOffen`; steht schon ein anderes Merkmal als
verfehlt fest, ist der objektive Mangel auch ohne die Wertung entschieden (`erfuelltW_nein_bleibt`). Die Merkmale
`probeEntspricht`, `zubehoerVollstaendig` und `uebrigeMerkmale` sind weiterhin `Bool := true` (ebenfalls Wertungen, Kandidaten für
eine spätere Umstellung).

## Nicht modelliert

* Die vertraglich vereinbarten Eigenschaften (§ 5) und ihre Auslegung; der Inhalt der Merkmale der Abs 2 und die
  Frage, was der Verbraucher „vernünftigerweise erwarten kann“: Eingaben als Wahrheitswerte.
* Die Montage, Installation und Integration (§ 8).
* Abs 4 (neueste Version bei digitalen Leistungen) und Abs 2 Z 2 bis 4 einzeln: sie sind in `Objektiv` zusammengefasst.
* Die Dauer, die der Verbraucher bei einmaliger Bereitstellung „vernünftigerweise erwarten kann“ (Abs 2 Z 1): Parameter
  erwartbareMonate.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VGG.Mangel

/-- Zustimmung des Verbrauchers zu einer Abweichung (§ 6 Abs 1 Satz 2, § 7 Abs 1 Satz 2 VGG). -/
structure Zustimmung where
  /-- Die Zustimmung ist ausdrücklich erklärt. -/
  ausdruecklich : Bool
  /-- Die Zustimmung ist gesondert erklärt (nicht in den allgemeinen Vertragstext eingebettet). -/
  gesondert : Bool
  /-- Der Verbraucher wurde von der Abweichung eigens in Kenntnis gesetzt. -/
  inKenntnisGesetzt : Bool
  /-- Die Zustimmung wurde bei Vertragsabschluss erklärt. -/
  beiVertragsabschluss : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Satz 2, § 7 Abs 1 Satz 2: Die Zustimmung wirkt nur, wenn sie ausdrücklich und gesondert ist, nach
    eigener Inkenntnissetzung erfolgt und bei Vertragsabschluss erklärt wird. -/
def Zustimmung.wirksam (z : Zustimmung) : Bool :=
  z.ausdruecklich && z.gesondert && z.inKenntnisGesetzt && z.beiVertragsabschluss

/-- Prüfergebnis zu den objektiv erforderlichen Eigenschaften (§ 6 Abs 2 und 3 VGG). -/
structure Objektiv where
  /-- Z 1: für die üblichen Zwecke geeignet (mit technischen Normen). Wertung; seit AP 177 `Wertung`, Voreinstellung `offen`
      (früher `Bool := true`). -/
  ueblicherZweck : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2 und 3: entspricht der vorgelegten Probe, dem Muster, der Testversion oder Vorschau (`true`, wenn es keine
      gab). -/
  probeEntspricht : Bool := true
  /-- Z 4: mit dem erwartbaren Zubehör einschließlich Verpackung und Anleitungen ausgestattet. -/
  zubehoerVollstaendig : Bool := true
  /-- Z 5: übliche Menge, Qualität, Haltbarkeit, Reparierbarkeit usw. (ohne öffentliche Erklärungen). Die
      „Reparierbarkeit“ nennt § 6 Abs 2 Z 5 erst in der Fassung für Verträge nach dem 30. September 2026
      (§ 29 Abs 4); bei älteren Verträgen fällt sie unter „sonstige Merkmale“. Das Modell unterscheidet die Fassungen
      nicht. -/
  uebrigeMerkmale : Bool := true
  /-- Z 5: Eine öffentliche Erklärung des Unternehmers oder seiner Vormänner wird nicht erfüllt. -/
  erklaerungVerfehlt : Bool := false
  /-- Abs 3: Der Unternehmer beweist einen der drei Gründe (nicht gekannt, berichtigt, nicht beeinflusst). -/
  erklaerungBeweisausnahme : Bool := false
  deriving DecidableEq, Repr

/-- Die Merkmale Z 2 bis 5 samt öffentlicher Erklärung (Tatsachenparameter): Eine verfehlte öffentliche Erklärung zählt nur, wenn
    der Unternehmer keine Ausnahme nach Abs 3 beweist. -/
def Objektiv.uebrigeErfuellt (o : Objektiv) : Bool :=
  o.probeEntspricht && o.zubehoerVollstaendig && o.uebrigeMerkmale && (!o.erklaerungVerfehlt || o.erklaerungBeweisausnahme)

/-- Sind die objektiv erforderlichen Eigenschaften erfüllt, als `Wertung`: Kleene-„und“ der Wertung `ueblicherZweck` (Z 1) und der
    übrigen Merkmale. `offen`, wenn alle übrigen erfüllt sind und der übliche Zweck nicht entschieden ist. -/
def Objektiv.erfuelltW (o : Objektiv) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und o.ueblicherZweck (Grundlagen.Wertung.Wertung.ofBool o.uebrigeErfuellt)

/-- **Satz (bestimmt bleibt bestimmt, AP 177):** Ist schon bei offenem üblichem Zweck ein anderes Merkmal verfehlt
    (`erfuelltW = nein`), bleibt es bei jeder Entscheidung der Wertung dabei. -/
theorem erfuelltW_nein_bleibt (o : Objektiv) (w : Grundlagen.Wertung.Wertung) (h : o.ueblicherZweck = .offen)
    (hn : o.erfuelltW = .nein) : ({ o with ueblicherZweck := w } : Objektiv).erfuelltW = .nein := by
  unfold Objektiv.erfuelltW at hn ⊢
  have e : ({ o with ueblicherZweck := w } : Objektiv).uebrigeErfuellt = o.uebrigeErfuellt := rfl
  simp only [e] at ⊢
  simp only [h] at hn
  cases hu : o.uebrigeErfuellt <;> cases w <;>
    simp_all [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Mangelbefund nach §§ 4 bis 7 VGG (soweit modelliert). -/
inductive Mangelbefund where
  /-- Kein Mangel. -/
  | mangelfrei
  /-- Mangel: vertraglich vereinbarte Eigenschaft fehlt (§ 5, als Eingabe). -/
  | vertraglicherMangel
  /-- Mangel: objektiv erforderliche Eigenschaft fehlt (§ 6). -/
  | objektiverMangel
  /-- Mangel: Aktualisierungspflicht verletzt (§ 7). -/
  | aktualisierungsMangel
  /-- Die vertraglichen Eigenschaften sind erfüllt und keine wirksame Zustimmung liegt vor, aber ob ein objektiver Mangel vorliegt,
      hängt an der nicht entschiedenen Wertung `ueblicherZweck` (AP 177): weder mangelfrei noch Mangel festgestellt. -/
  | objektiverMangelOffen
  deriving DecidableEq, Repr

/-- Befund zu einer Ware oder digitalen Leistung: Prüfung zuerst der vertraglichen, dann der objektiven Eigenschaften
    (§ 6 Abs 1) mit Zustimmung zur Abweichung, zuletzt der Aktualisierungen (§ 7). -/
def befund (vereinbartErfuellt : Bool) (o : Objektiv) (abweichungZugestimmt : Option Zustimmung)
    (aktualisiertWieGeschuldet : Bool) : Mangelbefund :=
  if !vereinbartErfuellt then .vertraglicherMangel
  else if (abweichungZugestimmt.map Zustimmung.wirksam).getD false then
    (if !aktualisiertWieGeschuldet then .aktualisierungsMangel else .mangelfrei)
  else match o.erfuelltW with
    | .nein => .objektiverMangel
    | .offen => .objektiverMangelOffen
    | .ja => if !aktualisiertWieGeschuldet then .aktualisierungsMangel else .mangelfrei

/-- Art der Bereitstellung der digitalen Leistung (§ 7 Abs 2 VGG). -/
inductive Bereitstellung where
  /-- Einmal oder mehrmals einzeln bereitzustellen; Parameter: Monate, die der Verbraucher vernünftigerweise
      erwarten kann (Abs 2 Z 1). -/
  | einzeln (erwartbareMonate : Nat)
  /-- Fortlaufend über einen bestimmten Zeitraum von so vielen Monaten (Abs 2 Z 2). -/
  | fortlaufendBefristet (monate : Nat)
  /-- Fortlaufend über einen unbestimmten Zeitraum (Abs 2 Z 2). -/
  | fortlaufendUnbestimmt
  deriving DecidableEq, Repr

/-- Dauer der Aktualisierungspflicht in Monaten ab Übergabe oder Bereitstellung (§ 7 Abs 2); `none`: für die
    gesamte Dauer der Bereitstellung, ohne feste Grenze. Bei Waren mit digitalen Elementen beträgt sie bei
    fortlaufender Bereitstellung mindestens 24 Monate (Z 2 Satzteil nach „jedoch“). Bei einmaliger Bereitstellung
    zählt die vernünftige Erwartung (Z 1), auch bei Waren. -/
def aktualisierungMonate (ware : Bool) : Bereitstellung → Option Nat
  | .einzeln n => some n
  | .fortlaufendBefristet n => some (if ware then max n 24 else n)
  | .fortlaufendUnbestimmt => none

/-- Besteht die Aktualisierungspflicht noch `m` Monate nach Übergabe oder Bereitstellung? Das Ende der Frist gehört
    noch dazu (Monatsrechnung nach § 902 Abs 2 ABGB). -/
def aktualisierungspflichtNoch (ware : Bool) (b : Bereitstellung) (m : Nat) : Bool :=
  match aktualisierungMonate ware b with
  | some n => decide (m ≤ n)
  | none => true

/-- § 7 Abs 3: Haftet der Unternehmer für einen Mangel, der auf das Unterbleiben einer angebotenen Aktualisierung
    zurückgeht? Nein nur, wenn der Verbraucher sie nicht binnen angemessener Frist installiert hat, der
    Unternehmer vorab über Verfügbarkeit und Folgen informiert hat und die Installationsanleitung nicht mangelhaft
    war. -/
def haftetFuerUnterlasseneAktualisierung (nichtInnerhalbAngemessenerFristInstalliert : Bool)
    (vorabInformiert : Bool) (anleitungMangelhaft : Bool) : Bool :=
  !(nichtInnerhalbAngemessenerFristInstalliert && vorabInformiert && !anleitungMangelhaft)

/-- Befund (§ 6 Abs 1 Satz 2, § 7 Abs 1 Satz 2): Fehlt eines der vier Merkmale, wirkt die Zustimmung nicht. -/
theorem zustimmung_braucht_alle_merkmale (z : Zustimmung) :
    z.wirksam = true ↔
      (z.ausdruecklich = true ∧ z.gesondert = true ∧ z.inKenntnisGesetzt = true ∧ z.beiVertragsabschluss = true) := by
  simp [Zustimmung.wirksam, Bool.and_eq_true, and_assoc]

/-- Befund (§ 6 Abs 1): Ohne wirksame Zustimmung ist eine verfehlte objektive Eigenschaft ein Mangel, sofern die
    vertraglichen Eigenschaften erfüllt sind. -/
theorem objektive_abweichung_ohne_zustimmung (o : Objektiv) (h : o.erfuelltW = .nein) :
    befund true o none true = .objektiverMangel := by
  simp [befund, h]

/-- **Satz (offene Wertung, AP 177):** Sind die vertraglichen Eigenschaften erfüllt (`vereinbartErfuellt = true`) und liegt keine
    Zustimmung vor (`none`), gibt es bei offenem üblichem Zweck nie „mangelfrei“: Das Ergebnis ist `objektiverMangelOffen`, wenn alle
    übrigen Merkmale erfüllt sind, sonst `objektiverMangel` (festgestellt, gleich wie die Wertung ausfällt). -/
theorem befund_offen_nie_mangelfrei (o : Objektiv) (h : o.ueblicherZweck = .offen) (a : Bool) :
    befund true o none a ≠ .mangelfrei ∧
    (o.uebrigeErfuellt = true → befund true o none a = .objektiverMangelOffen) ∧
    (o.uebrigeErfuellt = false → befund true o none a = .objektiverMangel) := by
  unfold befund
  cases hu : o.uebrigeErfuellt <;> simp [Objektiv.erfuelltW, h, hu, Grundlagen.Wertung.Wertung.und,
    Grundlagen.Wertung.Wertung.ofBool]

/-- Befund (§ 7 Abs 2 Z 2): Bei Waren mit digitalen Elementen und fortlaufender, befristeter Bereitstellung gilt
    die Aktualisierungspflicht mindestens 24 Monate; bei einer reinen digitalen Leistung nicht. -/
theorem warenmitdigitalem_mindestens_zwei_jahre (n : Nat) :
    24 ≤ (aktualisierungMonate true (.fortlaufendBefristet n)).getD 0 ∧
    aktualisierungMonate false (.fortlaufendBefristet n) = some n := by
  simp [aktualisierungMonate]
  omega

/-- Befund (§ 7 Abs 3 Z 1): Hat der Unternehmer nicht vorab informiert, haftet er auch bei unterlassener
    Installation. -/
theorem ohne_information_haftet_unternehmer (a b : Bool) :
    haftetFuerUnterlasseneAktualisierung a false b = true := by
  simp [haftetFuerUnterlasseneAktualisierung]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Zustimmung, die alle vier Merkmale hat. -/
def volleZustimmung : Zustimmung :=
  { ausdruecklich := true, gesondert := true, inKenntnisGesetzt := true, beiVertragsabschluss := true }

/-- Ein Objekt, dessen üblicher Zweck (Wertung) mit `ja` entschieden ist; sonst gelten die Voreinstellungen. -/
def objektivOk : Objektiv := { ueblicherZweck := .ja }

/-- Jeder Konstruktor von `Mangelbefund` kommt vor. Ein Staubsauger, der in der Werbung ‚5 Jahre Garantie auf den
    Motor‘ verspricht, den Motor aber früher verliert, hat einen objektiven Mangel (öffentliche Erklärung); mit
    voller Zustimmung zur Abweichung nicht. -/
theorem beispiele_befund :
    befund true objektivOk none true = .mangelfrei ∧
    befund false objektivOk none true = .vertraglicherMangel ∧
    befund true { objektivOk with erklaerungVerfehlt := true } none true = .objektiverMangel ∧
    befund true { objektivOk with erklaerungVerfehlt := true } (some volleZustimmung) true = .mangelfrei ∧
    befund true { objektivOk with erklaerungVerfehlt := true } (some { volleZustimmung with gesondert := false }) true =
      .objektiverMangel ∧
    befund true { objektivOk with erklaerungVerfehlt := true, erklaerungBeweisausnahme := true } none true = .mangelfrei ∧
    befund true objektivOk none false = .aktualisierungsMangel ∧
    befund true {} none true = .objektiverMangelOffen := by
  decide

/-- **Beispiel (offene Wertung, AP 177):** Ob der Staubsauger „für die üblichen Zwecke geeignet“ ist, ist nicht entschieden: Das
    Ergebnis ist `objektiverMangelOffen` (mit `ja` mangelfrei, mit `nein` objektiver Mangel); mit wirksamer Zustimmung zur Abweichung
    ist die Wertung bedeutungslos (`mangelfrei`). Was bei offener Wertung feststeht: Ist ein anderes Merkmal verfehlt (hier die
    öffentliche Erklärung), ist der objektive Mangel schon festgestellt und bleibt es bei jeder Entscheidung der Wertung
    (`erfuelltW_nein_bleibt`). -/
theorem beispiele_ueblicher_zweck_offen :
    befund true {} none true = .objektiverMangelOffen ∧
    befund true { ueblicherZweck := .ja } none true = .mangelfrei ∧
    befund true { ueblicherZweck := .nein } none true = .objektiverMangel ∧
    befund true {} (some volleZustimmung) true = .mangelfrei ∧
    befund true { erklaerungVerfehlt := true } none true = .objektiverMangel ∧
    befund true { erklaerungVerfehlt := true, ueblicherZweck := .ja } none true = .objektiverMangel ∧
    befund true { erklaerungVerfehlt := true, ueblicherZweck := .nein } none true = .objektiverMangel ∧
    ({ erklaerungVerfehlt := true } : Objektiv).erfuelltW = .nein := by
  decide

/-- `erfuelltW_nein_bleibt` angewendet (Nicht-Leerheit der Annahmen: Wertung offen, Ergebnis schon `nein`). -/
example : ({ erklaerungVerfehlt := true, ueblicherZweck := .ja } : Objektiv).erfuelltW = .nein :=
  erfuelltW_nein_bleibt { erklaerungVerfehlt := true } .ja rfl (by decide)

/-- Aktualisierung: Ein Kopfhörer mit App (Cloud nur 12 Monate bereitzustellen) wird 24 Monate lang aktualisiert;
    ein Abo über 12 Monate 12 Monate; ein Abo ohne Ende ohne Grenze. -/
theorem beispiele_aktualisierung :
    aktualisierungspflichtNoch true (.fortlaufendBefristet 12) 24 = true ∧
    aktualisierungspflichtNoch true (.fortlaufendBefristet 12) 25 = false ∧
    aktualisierungspflichtNoch false (.fortlaufendBefristet 12) 13 = false ∧
    aktualisierungspflichtNoch false .fortlaufendUnbestimmt 1000 = true ∧
    aktualisierungspflichtNoch true (.einzeln 36) 36 = true ∧
    haftetFuerUnterlasseneAktualisierung true true false = false ∧
    haftetFuerUnterlasseneAktualisierung true true true = true := by
  decide

end AustrianLawLean.VGG.Mangel
