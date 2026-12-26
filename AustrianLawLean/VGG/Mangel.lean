import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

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
* **OGH RS0018547** (ECLI:AT:OGH0002:1990:RS0018547, Normen laut RIS: ABGB § 922, VGG § 4, VGG § 6): »Eine Leistung ist nur dann
  mangelhaft im Sinne des § 922 ABGB, wenn sie qualitativ oder quantitativ hinter dem Geschuldeten, das heißt dem Vertragsinhalt,
  zurückbleibt.« Lesart des Modells (nicht Inhalt des Rechtssatzes): Das passt zu § 6 Abs 1 VGG, der die objektiv erforderlichen
  Eigenschaften „zusätzlich zu den vertraglich vereinbarten“ nennt (`Objektiv`, `befund`); der Rechtssatz ändert am Modell nichts.
* **OGH RS0018070** (ECLI:AT:OGH0002:1980:RS0018070, Normen laut RIS: ABGB § 914, § 923, VGG § 6 Abs 1): »Die Zusage des Verkäufers, die
  verkaufte Heizung funktioniere, umfaßt nach redlicher Verkehrsübung auch deren vorschriftsgemäßen Zustand, also neben der
  technischen auch die rechtliche Mängelfreiheit, somit, daß die Anlage betriebssicher und kommissioniert ist.« Das betrifft die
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

## Wertungen objektiver Eigenschaften (AP 177)

Die vier wertungsabhängigen Merkmale der objektiv erforderlichen Eigenschaften (§ 6 Abs 2 VGG) sind
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit Voreinstellung `offen` (früher `Bool := true`):
`ueblicherZweck` (Z 1), `probeEntspricht` (Z 2 und 3), `zubehoerVollstaendig` (Z 4) und `uebrigeMerkmale` (Z 5).
`Objektiv.erfuelltW` verknüpft sie nach Kleene (`Wertung.und`) mit den öffentlichen Erklärungen (`Objektiv.erklaerungOk`,
Tatsachenparameter zu Z 5 und Abs 3; eine Bool-Funktion „objektiv erfüllt“, die bei `offen` `false` wäre, gibt es nicht).
Steht schon ein Merkmal als verfehlt fest (`nein` oder verfehlte öffentliche Erklärung ohne Ausnahme nach Abs 3,
`erklaerungOk = false`), ist `Objektiv.erfuelltW`
bereits `nein` und bleibt es bei jeder Verfeinerung der offenen Wertungen (`erfuelltW_bestimmt_bleibt`,
`ueblicherZweck_bestimmt_bleibt`, `probeEntspricht_bestimmt_bleibt`, `zubehoerVollstaendig_bestimmt_bleibt`,
`uebrigeMerkmale_bestimmt_bleibt`).

In `befund` verdeckt ein offenes objektives Merkmal (`erfuelltW = .offen`) keinen feststehenden Aktualisierungsmangel (§ 7):
Fehlt die geschuldete Aktualisierung (`aktualisiertWieGeschuldet = false`), liefert `befund` auch bei `erfuelltW = .offen`
den Ausgang `aktualisierungsMangel` (`befund_aktualisierungsmangel_nicht_verdeckt`), und erst wenn die Aktualisierung in
Ordnung ist, `objektiverMangelOffen` (`befund_offen_nie_mangelfrei`). Unabhängig von den objektiven Merkmalen bleibt
bei erfüllten vertraglichen Eigenschaften fehlende Aktualisierung immer ein Mangel (`befund_ohne_aktualisierung_immer_mangel`), und unter jeder Verfeinerung eines
offenen `Objektiv` bleibt der Fall ein Mangel (`befund_offen_aktualisierung_bleibt_mangel`; ein Wechsel zu `objektiverMangel`
tritt nur ohne wirksame Zustimmung ein, wenn mindestens eine zuvor offene objektive Wertung zu `nein` entschieden wird).

## Nicht modelliert

* Die vertraglich vereinbarten Eigenschaften (§ 5) und ihre Auslegung (Eingabe `vereinbartErfuellt : Bool`); der Inhalt der
  Merkmale der Abs 2 und die Frage, was der Verbraucher „vernünftigerweise erwarten kann“: Eingaben (die vier Wertungen
  von `Objektiv`, siehe oben). Ob die Aktualisierung „wie geschuldet“ erfolgt ist (`aktualisiertWieGeschuldet : Bool`,
  ohne Voreinstellung), ist selbst eine Wertung (notwendig, rechtzeitig, § 7 Abs 1) und steht als Tatsache der Eingabe;
  `aktualisierungsMangel` heißt daher „Mangel, wenn die Eingabe stimmt“. Die Zustimmung (`Zustimmung`) gilt im Modell nur
  für § 6; eine Zustimmung zur Abweichung von der Aktualisierungspflicht (§ 7 Abs 1 Satz 2) unterscheidet `befund` nicht.
* Mehrere Mängel nebeneinander: `befund` liefert einen Mangel je Prüfung, den ersten in der Reihenfolge vertraglich,
  objektiv, Aktualisierung; bei `erfuelltW = nein` und fehlender Aktualisierung steht `objektiverMangel`, der
  Aktualisierungsmangel ist dann nicht eigens ausgewiesen.
* Die Montage, Installation und Integration (§ 8).
* Abs 4 (neueste Version bei digitalen Leistungen) und Abs 2 Z 2 bis 4 einzeln: sie sind in `Objektiv` zusammengefasst.
* Die Dauer, die der Verbraucher bei einmaliger Bereitstellung „vernünftigerweise erwarten kann“ (Abs 2 Z 1): Parameter
  erwartbareMonate.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 VGG (objektive Eigenschaften, Zustimmung zur Abweichung, Aktualisierungspflicht; § 6 in zwei Fassungen) | `zustimmung_braucht_alle_merkmale`, `objektive_abweichung_ohne_zustimmung`, `warenmitdigitalem_mindestens_zwei_jahre`, `ohne_information_haftet_unternehmer`, `erfuelltW_bestimmt_bleibt`, `befund_aktualisierungsmangel_nicht_verdeckt`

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
  /-- Z 2 und 3: entspricht der vorgelegten Probe, dem Muster, der Testversion oder Vorschau (`ja`, wenn es keine
      gab). Wertung; `Wertung`, Voreinstellung `offen` (früher `Bool := true`). -/
  probeEntspricht : Grundlagen.Wertung.Wertung := .offen
  /-- Z 4: mit dem erwartbaren Zubehör einschließlich Verpackung und Anleitungen ausgestattet. Wertung; `Wertung`,
      Voreinstellung `offen` (früher `Bool := true`). -/
  zubehoerVollstaendig : Grundlagen.Wertung.Wertung := .offen
  /-- Z 5: übliche Menge, Qualität, Haltbarkeit, Reparierbarkeit usw. (ohne öffentliche Erklärungen). Die
      „Reparierbarkeit“ nennt § 6 Abs 2 Z 5 erst in der Fassung für Verträge nach dem 30. September 2026
      (§ 29 Abs 4); bei älteren Verträgen fällt sie unter „sonstige Merkmale“. Das Modell unterscheidet die Fassungen
      nicht. Wertung; `Wertung`, Voreinstellung `offen` (früher `Bool := true`). -/
  uebrigeMerkmale : Grundlagen.Wertung.Wertung := .offen
  /-- Z 5: Eine öffentliche Erklärung des Unternehmers oder seiner Vormänner wird nicht erfüllt. -/
  erklaerungVerfehlt : Bool := false
  /-- Abs 3: Der Unternehmer beweist einen der drei Gründe (nicht gekannt, berichtigt, nicht beeinflusst). -/
  erklaerungBeweisausnahme : Bool := false
  deriving DecidableEq, Repr

/-- Z 5 und Abs 3 (öffentliche Erklärungen, Tatsachenparameter): Eine verfehlte öffentliche Erklärung zählt nur, wenn
    der Unternehmer keine Ausnahme nach Abs 3 beweist. -/
def Objektiv.erklaerungOk (o : Objektiv) : Bool :=
  !o.erklaerungVerfehlt || o.erklaerungBeweisausnahme

/-- Sind die objektiv erforderlichen Eigenschaften erfüllt, als `Wertung`: Kleene-„und“ der vier Wertungen
    (`ueblicherZweck`, `probeEntspricht`, `zubehoerVollstaendig`, `uebrigeMerkmale`) und der öffentlichen Erklärung
    (`erklaerungOk`). Ist mindestens ein Merkmal verfehlt (`nein` oder verfehlte öffentliche Erklärung ohne Ausnahme
    nach Abs 3, `erklaerungOk = false`), ist das Ergebnis `nein`; sind alle vier `ja` und die Erklärung in Ordnung,
    ist es `ja`; sonst `offen`. -/
def Objektiv.erfuelltW (o : Objektiv) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und o.ueblicherZweck
    (Grundlagen.Wertung.Wertung.und o.probeEntspricht
      (Grundlagen.Wertung.Wertung.und o.zubehoerVollstaendig
        (Grundlagen.Wertung.Wertung.und o.uebrigeMerkmale
          (Grundlagen.Wertung.Wertung.ofBool o.erklaerungOk))))

/-- Informationsordnung auf `Objektiv`: `o'` verfeinert `o`, wenn jede der vier Wertungen verfeinert wird und die
    Tatsachenfelder zur öffentlichen Erklärung gleich bleiben. -/
def Objektiv.Verfeinert (o o' : Objektiv) : Prop :=
  Grundlagen.Wertung.Wertung.Verfeinert o.ueblicherZweck o'.ueblicherZweck ∧
  Grundlagen.Wertung.Wertung.Verfeinert o.probeEntspricht o'.probeEntspricht ∧
  Grundlagen.Wertung.Wertung.Verfeinert o.zubehoerVollstaendig o'.zubehoerVollstaendig ∧
  Grundlagen.Wertung.Wertung.Verfeinert o.uebrigeMerkmale o'.uebrigeMerkmale ∧
  o.erklaerungVerfehlt = o'.erklaerungVerfehlt ∧
  o.erklaerungBeweisausnahme = o'.erklaerungBeweisausnahme

/-- **Satz (Monotonie von `Objektiv.erfuelltW`, AP 177):** Werden offene Wertungen von `Objektiv` entschieden, verfeinert
    sich das Ergebnis `erfuelltW`. -/
theorem erfuelltW_mono {o o' : Objektiv} (h : o.Verfeinert o') :
    Grundlagen.Wertung.Wertung.Verfeinert o.erfuelltW o'.erfuelltW := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  unfold Objektiv.erfuelltW
  have he : o.erklaerungOk = o'.erklaerungOk := by simp [Objektiv.erklaerungOk, h5, h6]
  rw [he]
  exact Grundlagen.Wertung.Wertung.und_mono h1
    (Grundlagen.Wertung.Wertung.und_mono h2
      (Grundlagen.Wertung.Wertung.und_mono h3
        (Grundlagen.Wertung.Wertung.und_mono h4 (Grundlagen.Wertung.Wertung.verfeinert_refl _))))

/-- **Satz (bestimmt bleibt bestimmt, allgemein, AP 177):** Steht `Objektiv.erfuelltW` bei `o` schon fest (`≠ .offen`),
    bleibt es bei jeder Verfeinerung `o'` der offenen Wertungen gleich. -/
theorem erfuelltW_bestimmt_bleibt {o o' : Objektiv} (h : o.Verfeinert o') (hb : o.erfuelltW ≠ .offen) :
    o'.erfuelltW = o.erfuelltW :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (erfuelltW_mono h) hb).symm

/-- **Satz (bestimmt bleibt bestimmt, AP 177):** Ist schon bei offenem üblichem Zweck ein anderes Merkmal verfehlt
    (`erfuelltW = nein`), bleibt es bei jeder Entscheidung der Wertung dabei. -/
theorem erfuelltW_nein_bleibt (o : Objektiv) (w : Grundlagen.Wertung.Wertung) (h : o.ueblicherZweck = .offen)
    (hn : o.erfuelltW = .nein) : ({ o with ueblicherZweck := w } : Objektiv).erfuelltW = .nein := by
  have hv : o.Verfeinert { o with ueblicherZweck := w } := by
    refine ⟨?_, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl⟩
    rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w
  rw [erfuelltW_bestimmt_bleibt hv (by simp [hn]), hn]

/-- **Satz (bestimmt bleibt bestimmt, `ueblicherZweck`, AP 177):** Ist `ueblicherZweck` offen und `erfuelltW` schon
    entschieden, ändert jede Entscheidung von `ueblicherZweck` das Ergebnis nicht. -/
theorem ueblicherZweck_bestimmt_bleibt (o : Objektiv) (w : Grundlagen.Wertung.Wertung)
    (h : o.ueblicherZweck = .offen) (hb : o.erfuelltW ≠ .offen) :
    ({ o with ueblicherZweck := w } : Objektiv).erfuelltW = o.erfuelltW := by
  apply erfuelltW_bestimmt_bleibt _ hb
  refine ⟨?_, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl⟩
  rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w

/-- **Satz (bestimmt bleibt bestimmt, `probeEntspricht`, AP 177):** Ist `probeEntspricht` offen und `erfuelltW` schon
    entschieden, ändert jede Entscheidung von `probeEntspricht` das Ergebnis nicht. -/
theorem probeEntspricht_bestimmt_bleibt (o : Objektiv) (w : Grundlagen.Wertung.Wertung)
    (h : o.probeEntspricht = .offen) (hb : o.erfuelltW ≠ .offen) :
    ({ o with probeEntspricht := w } : Objektiv).erfuelltW = o.erfuelltW := by
  apply erfuelltW_bestimmt_bleibt _ hb
  refine ⟨Grundlagen.Wertung.Wertung.verfeinert_refl _, ?_, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl⟩
  rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w

/-- **Satz (bestimmt bleibt bestimmt, `zubehoerVollstaendig`, AP 177):** Ist `zubehoerVollstaendig` offen und `erfuelltW`
    schon entschieden, ändert jede Entscheidung von `zubehoerVollstaendig` das Ergebnis nicht. -/
theorem zubehoerVollstaendig_bestimmt_bleibt (o : Objektiv) (w : Grundlagen.Wertung.Wertung)
    (h : o.zubehoerVollstaendig = .offen) (hb : o.erfuelltW ≠ .offen) :
    ({ o with zubehoerVollstaendig := w } : Objektiv).erfuelltW = o.erfuelltW := by
  apply erfuelltW_bestimmt_bleibt _ hb
  refine ⟨Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, ?_,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl⟩
  rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w

/-- **Satz (bestimmt bleibt bestimmt, `uebrigeMerkmale`, AP 177):** Ist `uebrigeMerkmale` offen und `erfuelltW` schon
    entschieden, ändert jede Entscheidung von `uebrigeMerkmale` das Ergebnis nicht. -/
theorem uebrigeMerkmale_bestimmt_bleibt (o : Objektiv) (w : Grundlagen.Wertung.Wertung)
    (h : o.uebrigeMerkmale = .offen) (hb : o.erfuelltW ≠ .offen) :
    ({ o with uebrigeMerkmale := w } : Objektiv).erfuelltW = o.erfuelltW := by
  apply erfuelltW_bestimmt_bleibt _ hb
  refine ⟨Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
    Grundlagen.Wertung.Wertung.verfeinert_refl _, ?_, rfl, rfl⟩
  rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert w

/-- Mangelbefund nach §§ 4 bis 7 VGG (soweit modelliert). -/
inductive Mangelbefund where
  /-- Kein Mangel. -/
  | mangelfrei
  /-- Mangel: vertraglich vereinbarte Eigenschaft fehlt (§ 5, als Eingabe). -/
  | vertraglicherMangel
  /-- Mangel: objektiv erforderliche Eigenschaft fehlt (§ 6). -/
  | objektiverMangel
  /-- Mangel: Aktualisierungspflicht verletzt (§ 7); ohne wirksame Zustimmung nach § 6 Abs 1 Satz 2 sind
      die objektiven Eigenschaften dabei erfüllt oder offen (`erfuelltW ≠ nein`). -/
  | aktualisierungsMangel
  /-- Die vertraglichen Eigenschaften und die Aktualisierungspflicht sind erfüllt und keine wirksame Zustimmung liegt vor,
      aber ob ein objektiver Mangel vorliegt, hängt an mindestens einer nicht entschiedenen Wertung in `Objektiv`
      (`ueblicherZweck`, `probeEntspricht`, `zubehoerVollstaendig` oder `uebrigeMerkmale`; AP 177): weder mangelfrei
      noch Mangel festgestellt. -/
  | objektiverMangelOffen
  deriving DecidableEq, Repr

/-- Befund zu einer Ware oder digitalen Leistung: Prüfung zuerst der vertraglichen, dann der objektiven Eigenschaften
    (§ 6 Abs 1) mit Zustimmung zur Abweichung, zuletzt der Aktualisierungen (§ 7). Ist `o.erfuelltW` offen, verdeckt das
    einen feststehenden Aktualisierungsmangel nicht: fehlt die Aktualisierung (`aktualisiertWieGeschuldet = false`),
    kommt `aktualisierungsMangel`, erst sonst `objektiverMangelOffen`. -/
def befund (vereinbartErfuellt : Bool) (o : Objektiv) (abweichungZugestimmt : Option Zustimmung)
    (aktualisiertWieGeschuldet : Bool) : Mangelbefund :=
  if !vereinbartErfuellt then .vertraglicherMangel
  else if (abweichungZugestimmt.map Zustimmung.wirksam).getD false then
    (if !aktualisiertWieGeschuldet then .aktualisierungsMangel else .mangelfrei)
  else match o.erfuelltW with
    | .nein => .objektiverMangel
    | .offen => if !aktualisiertWieGeschuldet then .aktualisierungsMangel else .objektiverMangelOffen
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

/-- Besteht die Aktualisierungspflicht noch am `tag`, gerechnet ab der `uebergabe` oder Bereitstellung? Das Ende der
    Frist gehört noch dazu (Monatsrechnung nach § 902 Abs 2 ABGB); ein bloßer Zeitablauf rückt an einem freien Tag
    nicht. -/
def aktualisierungspflichtNoch (ware : Bool) (b : Bereitstellung) (uebergabe tag : AustrianLawLean.Grundlagen.Datum) : Bool :=
  match aktualisierungMonate ware b with
  | some n => AustrianLawLean.Grundlagen.Datum.le tag (AustrianLawLean.Grundlagen.Datum.plusMonate uebergabe n)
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
    Zustimmung vor (`none`), gibt es bei offener objektiver Eigenschaft (`erfuelltW = offen`) nie „mangelfrei“: Fehlt die
    Aktualisierung (`a = false`), steht `aktualisierungsMangel` fest (die offene Wertung verdeckt ihn nicht); ist aktualisiert
    (`a = true`), ist das Ergebnis `objektiverMangelOffen`. Steht schon ein objektives Merkmal als verfehlt fest
    (`erfuelltW = nein`), ist das Ergebnis `objektiverMangel`. -/
theorem befund_offen_nie_mangelfrei (o : Objektiv) (a : Bool) :
    (o.erfuelltW = .offen → befund true o none a ≠ .mangelfrei) ∧
    (o.erfuelltW = .offen → a = true → befund true o none a = .objektiverMangelOffen) ∧
    (o.erfuelltW = .offen → a = false → befund true o none a = .aktualisierungsMangel) ∧
    (o.erfuelltW = .nein → befund true o none a = .objektiverMangel) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h; cases a <;> simp [befund, h]
  · intro h ha; simp [befund, h, ha]
  · intro h ha; simp [befund, h, ha]
  · intro h; simp [befund, h]

/-- **Satz (kein Verdecken von `aktualisierungsMangel`, AP 177):** Ist `o.erfuelltW` offen, aber die geschuldete
    Aktualisierung fehlt (`aktualisiertWieGeschuldet = false`), liefert `befund` unabhängig von einer Zustimmung zur
    Abweichung von § 6 stets `aktualisierungsMangel` und nicht `objektiverMangelOffen`. -/
theorem befund_aktualisierungsmangel_nicht_verdeckt (o : Objektiv) (z : Option Zustimmung)
    (h : o.erfuelltW = .offen) :
    befund true o z false = .aktualisierungsMangel := by
  unfold befund
  cases hw : (z.map Zustimmung.wirksam).getD false <;> simp [h]

/-- **Satz (fehlende Aktualisierung ist stets ein Mangel, AP 177):** Fehlt die geschuldete Aktualisierung
    (`aktualisiertWieGeschuldet = false`), meldet `befund` bei erfüllten vertraglichen Eigenschaften unabhängig von den
    objektiven Merkmalen stets einen Mangel (nie `mangelfrei`, nie `objektiverMangelOffen`): bei `o.erfuelltW ≠ nein`
    oder wirksamer Zustimmung `aktualisierungsMangel`, bei `o.erfuelltW = nein` ohne wirksame Zustimmung vorrangig
    `objektiverMangel`. -/
theorem befund_ohne_aktualisierung_immer_mangel (o : Objektiv) (z : Option Zustimmung) :
    befund true o z false ≠ .mangelfrei ∧
    befund true o z false ≠ .objektiverMangelOffen ∧
    (o.erfuelltW ≠ .nein → befund true o z false = .aktualisierungsMangel) ∧
    (o.erfuelltW = .nein → (z.map Zustimmung.wirksam).getD false = false →
      befund true o z false = .objektiverMangel) ∧
    ((z.map Zustimmung.wirksam).getD false = true →
      befund true o z false = .aktualisierungsMangel) := by
  unfold befund
  cases hw : (z.map Zustimmung.wirksam).getD false <;> cases ho : o.erfuelltW <;> simp

private theorem und_eq_nein_iff (a b : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung.und a b = .nein ↔ a = .nein ∨ b = .nein := by
  cases a <;> cases b <;> simp [Grundlagen.Wertung.Wertung.und]

private theorem verfeinert_offen_of_nein {a b : Grundlagen.Wertung.Wertung}
    (hv : Grundlagen.Wertung.Wertung.Verfeinert a b) (ha : a ≠ .nein) (hb : b = .nein) :
    a = .offen := by
  cases hv with
  | inl h => exact h
  | inr h => exact absurd (h.trans hb) ha

/-- **Satz (Aktualisierungsmangel bleibt Mangel unter Verfeinerung, AP 177):** Ist `o.erfuelltW = offen` und fehlt die
    Aktualisierung (`false`), steht schon `aktualisierungsMangel` fest; bei jeder Verfeinerung `o'` bleibt ein Mangel
    bestehen (nie `mangelfrei`, nie `objektiverMangelOffen`). Bleibt `o'.erfuelltW` offen oder wird `ja`, bleibt es
    `aktualisierungsMangel`; wird `o'.erfuelltW = nein` ohne wirksame Zustimmung, meldet `befund` vorrangig
    `objektiverMangel`, und unter der Verfeinerung `o.Verfeinert o'` kann das nur geschehen, weil mindestens eine zuvor
    offene objektive Wertung zu `nein` entschieden wurde (öffentliche Erklärungen bleiben unverändert erfüllt). -/
theorem befund_offen_aktualisierung_bleibt_mangel (o o' : Objektiv) (z : Option Zustimmung)
    (hv : o.Verfeinert o') (h : o.erfuelltW = .offen) :
    befund true o z false = .aktualisierungsMangel ∧
    befund true o' z false ≠ .mangelfrei ∧
    befund true o' z false ≠ .objektiverMangelOffen ∧
    (o'.erfuelltW ≠ .nein → befund true o' z false = .aktualisierungsMangel) ∧
    (o'.erfuelltW = .nein → (z.map Zustimmung.wirksam).getD false = false →
      befund true o' z false = .objektiverMangel) ∧
    (befund true o' z false = .objektiverMangel →
      (o.ueblicherZweck = .offen ∧ o'.ueblicherZweck = .nein) ∨
      (o.probeEntspricht = .offen ∧ o'.probeEntspricht = .nein) ∨
      (o.zubehoerVollstaendig = .offen ∧ o'.zubehoerVollstaendig = .nein) ∨
      (o.uebrigeMerkmale = .offen ∧ o'.uebrigeMerkmale = .nein)) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hv
  have hbase := befund_ohne_aktualisierung_immer_mangel o' z
  refine ⟨befund_aktualisierungsmangel_nicht_verdeckt o z h, hbase.1, hbase.2.1, hbase.2.2.1, hbase.2.2.2.1, ?_⟩
  intro hobj
  have ho'_nein : o'.erfuelltW = .nein := by
    unfold befund at hobj
    cases hw : (z.map Zustimmung.wirksam).getD false <;> cases ho' : o'.erfuelltW <;> simp_all
  have he : o.erklaerungOk = o'.erklaerungOk := by simp [Objektiv.erklaerungOk, h5, h6]
  have hne : ¬ (o.erfuelltW = .nein) := by rw [h]; decide
  unfold Objektiv.erfuelltW at hne ho'_nein
  rw [he] at hne
  simp only [und_eq_nein_iff, not_or] at hne
  simp only [und_eq_nein_iff] at ho'_nein
  rcases ho'_nein with h' | h' | h' | h' | h'
  · exact Or.inl ⟨verfeinert_offen_of_nein h1 hne.1 h', h'⟩
  · exact Or.inr (Or.inl ⟨verfeinert_offen_of_nein h2 hne.2.1 h', h'⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨verfeinert_offen_of_nein h3 hne.2.2.1 h', h'⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨verfeinert_offen_of_nein h4 hne.2.2.2.1 h', h'⟩))
  · exact absurd h' hne.2.2.2.2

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

/-- Ein Objekt, dessen vier Wertungen zu § 6 Abs 2 (`ueblicherZweck`, `probeEntspricht`, `zubehoerVollstaendig`,
    `uebrigeMerkmale`) ausdrücklich mit `ja` entschieden sind; öffentliche Erklärungen sind nicht verfehlt. -/
def objektivOk : Objektiv :=
  { ueblicherZweck := .ja, probeEntspricht := .ja, zubehoerVollstaendig := .ja, uebrigeMerkmale := .ja }

/-- Jeder Konstruktor von `Mangelbefund` kommt vor. Angenommen (Wertungen in `objektivOk`): alle vier objektiven
    Merkmale des § 6 Abs 2 sind mit `ja` entschieden. Ein Staubsauger, der in der Werbung ‚5 Jahre Garantie auf den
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

/-- **Beispiel (offene Wertung `ueblicherZweck`, AP 177):** Angenommen: die übrigen drei Wertungen in `objektivOk`
    (`probeEntspricht`, `zubehoerVollstaendig`, `uebrigeMerkmale`) sind mit `ja` entschieden, nur `ueblicherZweck` ist
    offen: Das Ergebnis ist `objektiverMangelOffen` (mit `ja` mangelfrei, mit `nein` objektiver Mangel); mit wirksamer
    Zustimmung zur Abweichung ist die Wertung bedeutungslos (`mangelfrei`). Was bei offener Wertung feststeht: Ist ein
    anderes Merkmal verfehlt (hier die öffentliche Erklärung), ist der objektive Mangel schon festgestellt und bleibt es
    bei jeder Entscheidung der Wertung (`erfuelltW_nein_bleibt`). -/
theorem beispiele_ueblicher_zweck_offen :
    befund true {} none true = .objektiverMangelOffen ∧
    befund true { objektivOk with ueblicherZweck := .offen } none true = .objektiverMangelOffen ∧
    befund true objektivOk none true = .mangelfrei ∧
    befund true { objektivOk with ueblicherZweck := .nein } none true = .objektiverMangel ∧
    befund true {} (some volleZustimmung) true = .mangelfrei ∧
    befund true { erklaerungVerfehlt := true } none true = .objektiverMangel ∧
    befund true { erklaerungVerfehlt := true, ueblicherZweck := .ja } none true = .objektiverMangel ∧
    befund true { erklaerungVerfehlt := true, ueblicherZweck := .nein } none true = .objektiverMangel ∧
    ({ erklaerungVerfehlt := true } : Objektiv).erfuelltW = .nein := by
  decide

/-- **Beispiel (weitere objektive Wertungen und Aktualisierungsmangel, AP 177):** Jede der drei weiteren Wertungen
    (`probeEntspricht`, `zubehoerVollstaendig`, `uebrigeMerkmale`) führt für sich allein (wenn die übrigen drei mit `ja`
    angenommen sind) bei `offen` zu `objektiverMangelOffen` und bei `nein` zu `objektiverMangel`. Fehlt dagegen die
    geschuldete Aktualisierung (`false`), verdeckt das offene objektive Merkmal den `aktualisierungsMangel` nicht. -/
theorem beispiele_weitere_wertungen_offen :
    befund true { objektivOk with probeEntspricht := .offen } none true = .objektiverMangelOffen ∧
    befund true { objektivOk with probeEntspricht := .nein } none true = .objektiverMangel ∧
    befund true { objektivOk with zubehoerVollstaendig := .offen } none true = .objektiverMangelOffen ∧
    befund true { objektivOk with zubehoerVollstaendig := .nein } none true = .objektiverMangel ∧
    befund true { objektivOk with uebrigeMerkmale := .offen } none true = .objektiverMangelOffen ∧
    befund true { objektivOk with uebrigeMerkmale := .nein } none true = .objektiverMangel ∧
    befund true {} none false = .aktualisierungsMangel ∧
    befund true { objektivOk with probeEntspricht := .offen } none false = .aktualisierungsMangel := by
  decide

/-- `erfuelltW_bestimmt_bleibt` angewendet (Nicht-Leerheit: mehrere Wertungen offen, `erklaerungVerfehlt = true` bestimmt `nein`). -/
example : ({ objektivOk with erklaerungVerfehlt := true } : Objektiv).erfuelltW =
    ({ erklaerungVerfehlt := true } : Objektiv).erfuelltW :=
  erfuelltW_bestimmt_bleibt
    ⟨Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl⟩
    (by decide)

/-- `erfuelltW_nein_bleibt` angewendet (Nicht-Leerheit der Annahmen: Wertung offen, Ergebnis schon `nein`). -/
example : ({ erklaerungVerfehlt := true, ueblicherZweck := .ja } : Objektiv).erfuelltW = .nein :=
  erfuelltW_nein_bleibt { erklaerungVerfehlt := true } .ja rfl (by decide)

/-- `ueblicherZweck_bestimmt_bleibt` angewendet (Nicht-Leerheit: `ueblicherZweck` offen, `probeEntspricht = nein`). -/
example : ({ probeEntspricht := .nein, ueblicherZweck := .ja } : Objektiv).erfuelltW =
    ({ probeEntspricht := .nein } : Objektiv).erfuelltW :=
  ueblicherZweck_bestimmt_bleibt { probeEntspricht := .nein } .ja rfl (by decide)

/-- `probeEntspricht_bestimmt_bleibt` angewendet (Nicht-Leerheit: `probeEntspricht` offen, `erklaerungVerfehlt = true`). -/
example : ({ erklaerungVerfehlt := true, probeEntspricht := .ja } : Objektiv).erfuelltW =
    ({ erklaerungVerfehlt := true } : Objektiv).erfuelltW :=
  probeEntspricht_bestimmt_bleibt { erklaerungVerfehlt := true } .ja rfl (by decide)

/-- `zubehoerVollstaendig_bestimmt_bleibt` angewendet (Nicht-Leerheit: `zubehoerVollstaendig` offen, `uebrigeMerkmale = nein`). -/
example : ({ uebrigeMerkmale := .nein, zubehoerVollstaendig := .ja } : Objektiv).erfuelltW =
    ({ uebrigeMerkmale := .nein } : Objektiv).erfuelltW :=
  zubehoerVollstaendig_bestimmt_bleibt { uebrigeMerkmale := .nein } .ja rfl (by decide)

/-- `uebrigeMerkmale_bestimmt_bleibt` angewendet (Nicht-Leerheit: `uebrigeMerkmale` offen, `ueblicherZweck = nein`). -/
example : ({ ueblicherZweck := .nein, uebrigeMerkmale := .ja } : Objektiv).erfuelltW =
    ({ ueblicherZweck := .nein } : Objektiv).erfuelltW :=
  uebrigeMerkmale_bestimmt_bleibt { ueblicherZweck := .nein } .ja rfl (by decide)

/-- `befund_aktualisierungsmangel_nicht_verdeckt` angewendet (Nicht-Leerheit: `erfuelltW = offen`, fehlende Aktualisierung). -/
example : befund true {} none false = .aktualisierungsMangel :=
  befund_aktualisierungsmangel_nicht_verdeckt {} none (by decide)

/-- `befund_offen_aktualisierung_bleibt_mangel` angewendet (Nicht-Leerheit: echte Verfeinerung auf `objektivOk`
    bleibt `aktualisierungsMangel`; echte Verfeinerung mit `ueblicherZweck := .nein` wechselt zu `objektiverMangel`). -/
example :
    befund true { objektivOk with ueblicherZweck := .offen } none false = .aktualisierungsMangel ∧
    befund true objektivOk none false = .aktualisierungsMangel ∧
    befund true { objektivOk with ueblicherZweck := .nein } none false = .objektiverMangel := by
  have h1 := befund_offen_aktualisierung_bleibt_mangel { objektivOk with ueblicherZweck := .offen } objektivOk none
    ⟨Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl⟩
    (by decide)
  have h2 := befund_offen_aktualisierung_bleibt_mangel { objektivOk with ueblicherZweck := .offen }
    { objektivOk with ueblicherZweck := .nein } none
    ⟨Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl⟩
    (by decide)
  exact ⟨h1.1, h1.2.2.2.1 (by decide), h2.2.2.2.2.1 (by decide) rfl⟩

/-- Aktualisierung: Ein Kopfhörer mit App (Cloud nur 12 Monate bereitzustellen) wird 24 Monate lang aktualisiert;
    ein Abo über 12 Monate 12 Monate; ein Abo ohne Ende ohne Grenze. -/
theorem beispiele_aktualisierung :
    aktualisierungspflichtNoch true (.fortlaufendBefristet 12) ⟨2027, 3, 10⟩ ⟨2029, 3, 10⟩ = true ∧
    aktualisierungspflichtNoch true (.fortlaufendBefristet 12) ⟨2027, 3, 10⟩ ⟨2029, 3, 11⟩ = false ∧
    aktualisierungspflichtNoch false (.fortlaufendBefristet 12) ⟨2027, 3, 10⟩ ⟨2028, 3, 11⟩ = false ∧
    aktualisierungspflichtNoch false .fortlaufendUnbestimmt ⟨2027, 3, 10⟩ ⟨2090, 1, 1⟩ = true ∧
    aktualisierungspflichtNoch true (.einzeln 36) ⟨2027, 3, 10⟩ ⟨2030, 3, 10⟩ = true ∧
    haftetFuerUnterlasseneAktualisierung true true false = false ∧
    haftetFuerUnterlasseneAktualisierung true true true = true := by
  decide

end AustrianLawLean.VGG.Mangel
