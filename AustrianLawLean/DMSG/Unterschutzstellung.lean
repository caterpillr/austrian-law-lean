/-!
# Denkmal, öffentliches Interesse und Unterschutzstellung (§§ 1 bis 3 DMSG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Denkmalschutzgesetz in der Fassung BGBl. I Nr. 41/2024).
DMSG § 1 (`NOR40261011`), § 2 (`NOR40261012`), § 2a (`NOR40261013`), § 3 (`NOR40261014`). Eine Abfrage mit
`--datum 2030-01-01` liefert für die zitierten Paragraphen dieselben Dokumentnummern wie heute; eine
angekündigte Änderung gibt es im RIS nicht.

Zitate:
* **§ 1 Abs 1 Satz 1 DMSG:** „Denkmale im Sinne dieses Bundesgesetzes sind von Menschen geschaffene
  unbewegliche und bewegliche Gegenstände (einschließlich Überreste und Spuren gestaltender menschlicher
  Bearbeitung sowie künstlich errichteter oder gestalteter Bodenformationen) von geschichtlicher,
  künstlerischer oder sonstiger kultureller Bedeutung.“
* **§ 1 Abs 2 DMSG:** „Ist zu vermuten oder wurde durch Bescheid festgestellt, dass die Erhaltung eines
  Denkmals im öffentlichen Interesse liegt, steht das Denkmal unter Schutz und unterliegt den
  Beschränkungen dieses Bundesgesetzes.“
* **§ 1 Abs 3 DMSG:** „Ist das öffentliche Interesse an der Erhaltung eines Denkmals nicht auf Grund
  dieses Bundesgesetzes oder aufgrund einer Verordnung zu vermuten (§§ 2 und 2a), entscheidet das
  Bundesdenkmalamt durch Bescheid, ob die Erhaltung im öffentlichen Interesse gelegen ist.“
* **§ 1 Abs 4 Satz 1 DMSG:** „Die Erhaltung eines Denkmals liegt im öffentlichen Interesse, wenn die
  geschichtliche, künstlerische oder sonstige kulturelle Bedeutung des Denkmals bzw. des Ensembles oder der
  Sammlung zumindest aus regionaler oder lokaler Sicht zur Qualität, Vielzahl, Vielfalt und Verteilung des
  österreichischen Kulturgutbestandes in seiner Gesamtsicht beiträgt.“
* **§ 1 Abs 8 DMSG:** „Die Erhaltung kann nicht im öffentlichen Interesse gelegen sein, wenn sich das
  Denkmal im Zeitpunkt der Unterschutzstellung in einem derartigen statischen oder sonstigen substanziellen
  (physischen) Zustand befindet, dass eine Instandsetzung entweder überhaupt nicht mehr möglich ist oder mit
  so großen Veränderungen in der Substanz verbunden wäre, dass dem Denkmal nach seiner Instandsetzung
  Dokumentationswert und damit Bedeutung als Denkmal nicht mehr in ausreichendem Maße zugesprochen werden
  könnte. Ausgenommen sind Denkmale, denen auch als Ruinen Bedeutung im obigen Sinn zukommt.“
* **§ 2 Abs 1 DMSG:** „Bei Denkmalen, die sich im alleinigen oder überwiegenden Eigentum des Bundes, eines
  Landes oder von anderen öffentlich-rechtlichen Körperschaften, Anstalten, Fonds sowie von gesetzlich
  anerkannten Kirchen oder Religionsgesellschaften einschließlich ihrer Einrichtungen befinden oder von
  diesen ohne Bewilligung gemäß § 6 Abs. 1 veräußert wurden, ist das öffentliche Interesse an ihrer
  Erhaltung zu vermuten.“
* **§ 2 Abs 2 DMSG:** „Die gesetzliche Vermutung des öffentlichen Interesses an der Erhaltung gilt nicht für
  1. unbewegliche Denkmale, die das Bundesdenkmalamt nicht in einer Verordnung gemäß § 2a aufgenommen hat
  sowie 2. bewegliche Denkmale, die als Gebrauchsgegenstände in größerer Menge industriell oder handwerklich
  hergestellt wurden und weniger als 100 Jahre alt sind und keine mitgeschützten Bestandteile oder Zubehör im
  Sinne des § 1 Abs. 5 sind.“
* **§ 2a Abs 1 DMSG:** „Im Hinblick auf folgende Denkmale stellt das Bundesdenkmalamt durch Verordnung fest,
  dass das öffentliche Interesse an der Erhaltung zu vermuten ist: 1. unbewegliche Denkmale gemäß § 2 Abs. 1
  im Zeitpunkt der Erlassung; 2. mehrere unbewegliche Denkmale, die wegen ihres geschichtlichen,
  künstlerischen oder sonstigen kulturellen Zusammenhangs ein Ensemble bilden oder in den gemäß dem
  Übereinkommen zum Schutz des Kultur- und Naturerbes der Welt, BGBl. Nr. 60/1993 (UNESCO-Welterbekonvention),
  in der jeweils geltenden Fassung ausgewiesenen Grenzen einer österreichischen Welterbestätte liegen.“
* **§ 2a Abs 5 Satz 1 DMSG:** „Nach Erlassung der Verordnung können die Parteien gemäß § 26 Abs. 2 den
  Antrag stellen, dass das Bundesdenkmalamt über das Vorliegen des öffentlichen Interesses mit Bescheid
  gemäß § 3 Abs. 1 entscheidet.“
* **§ 3 Abs 1 DMSG:** „Das Bundesdenkmalamt stellt von Amts wegen oder, wenn das öffentliche Interesse an
  der Erhaltung vermutet wird, auch auf Antrag durch Bescheid fest, dass die Erhaltung von Denkmalen im
  öffentlichen Interesse gelegen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DMSG §1"`, `"DMSG §3"` und `"DMSG §5"` beim VwGH. Die Rechtssätze stammen
teils aus der Zeit vor der Neufassung von 2024 (BGBl. I Nr. 41/2024); ob sie zur heutigen Fassung noch
passen, ist nicht geprüft.
* **VwGH Ra 2023/09/0125** (ECLI:AT:VWGH:2023:RA2023090125.L02, Norm §§ 1, 3, 5 DMSG; wortgleich
  Ra 2023/09/0024, ECLI:AT:VWGH:2023:RA2023090024.L03): „In einem Verfahren betreffend die
  Unterschutzstellung nach den §§ 1 und 3 DMSG ist die im öffentlichen Interesse bestehende
  Erhaltungswürdigkeit ausschließlich nach den Kriterien der geschichtlichen, künstlerischen oder sonstigen
  kulturellen Bedeutung des Objekts zu prüfen und sind etwa Fragen der Wirtschaftlichkeit in diesem
  Verfahren unbeachtlich“. Wirtschaftliche Gesichtspunkte seien „jedoch für eine Entscheidung im Verfahren
  gemäß § 5 DMSG relevant“. Im Modell: `erhaltungImInteresse` hat keinen Wirtschaftlichkeitsparameter
  (`wirtschaftlichkeit_unbeachtlich`).
* **VwGH Ra 2025/09/0024** (ECLI:AT:VWGH:2025:RA2025090024.L05): „Der in den §§ 4 und 5 DMSG enthaltene
  Gesetzesbefehl, die Zerstörung oder Veränderung von Denkmalen zu unterlassen, richtet sich ausschließlich
  gegen den Eigentümer oder Besitzer eines solchen Denkmals“; behandelt in `Veraenderung.lean`.

## Befunde

Annahme für alle Befunde: Bedeutung (§ 1 Abs 1), Beitrag zum Kulturgutbestand (§ 1 Abs 4) und der Zustand
(§ 1 Abs 8) sind Parameter des Aufrufers; sie sind Sachverständigenfragen des Bundesdenkmalamtes.
* **Privates Gebäude ohne Bescheid steht nicht unter Schutz (`privat_ohne_bescheid_ungeschuetzt`):** Ein
  unbewegliches Denkmal im Eigentum einer Privatperson, das weder Ensemble noch Welterbe ist und keinen
  Bescheid hat, genießt keinen Schutz. Das Bundesdenkmalamt kann ihn aber durch Bescheid herstellen
  (§ 1 Abs 3). Die Lesart, dass die Verordnung nach § 2a Abs 1 Z 1 nur Denkmale der öffentlichen Hand
  erfasst, ist eine Annahme des Modells (der Wortlaut verweist auf § 2 Abs 1).
* **Unbewegliche öffentliche Denkmale brauchen die Verordnung (`oeffentliches_gebaeude_braucht_verordnung`):**
  Bei Bund, Ländern, Kirchen gilt die Vermutung für ein Gebäude nur, wenn es in einer Verordnung nach § 2a
  steht (§ 2 Abs 2 Z 1); für bewegliche Denkmale genügt das öffentliche Eigentum.
* **Der Bescheid geht vor (`bescheid_geht_vor`):** Hat das Bundesdenkmalamt durch Bescheid entschieden, gilt
  das Ergebnis des Bescheids, die Vermutung ist dann ohne Bedeutung (Anwendung von § 1 Abs 3 und § 2a Abs 5:
  der Bescheid ersetzt die Vermutung; ein Bescheid, der kein öffentliches Interesse feststellt, hebt sie
  auf).
* **Wirtschaftlichkeit zählt hier nicht (`wirtschaftlichkeit_unbeachtlich`):** Das Interesse an der
  Erhaltung hängt nur von Bedeutung, Beitrag und Zustand ab, nicht vom Ertrag; der Ertrag kommt erst bei der
  Bewilligung (§ 4 Abs 1, § 5) ins Spiel (VwGH Ra 2023/09/0125).
* **Ruine (`ruine_ohne_bedeutung_kein_interesse`):** Ist das Denkmal nicht mehr instandsetzbar und hat auch
  als Ruine keine Bedeutung, kann die Erhaltung nicht im öffentlichen Interesse liegen (§ 1 Abs 8).

## Nicht modelliert

* Die Bedeutung selbst (Gutachten, Qualität, Vielzahl, Vielfalt, Verteilung), Ensembles und Sammlungen im
  Einzelnen (§ 1 Abs 1 Satz 2), Umfang des Schutzes (§ 1 Abs 5 bis 7), Zeitpunkt der Beurteilung (§ 1 Abs 6).
* Park- und Gartenanlagen (§ 1 Abs 12, § 3 Abs 4 und 5), Grundbuchsersichtlichmachung (§ 2a Abs 6, § 3
  Abs 2), Veröffentlichung der Liste (§ 3 Abs 3), Begutachtungsverfahren der Verordnung (§ 2a Abs 3),
  Verfahren und Parteistellung (§ 26), Aufhebung des Denkmalschutzes (§ 5 Abs 7; siehe `Veraenderung.lean`).
* Übergangsrecht zur Fassung BGBl. I Nr. 41/2024 (§ 43) und frühere Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DMSG.Unterschutzstellung

/-- Ergebnis der Einordnung nach §§ 1 bis 3. `nichtGeschuetzt` heißt: derzeit nicht unter Schutz; es ist
    keine Aussage, dass die Erhaltung nie im öffentlichen Interesse liegen könnte (das Bundesdenkmalamt kann
    nach § 1 Abs 3 durch Bescheid entscheiden). -/
inductive Schutzstatus where
  /-- § 1 Abs 2, § 3 Abs 1: Das öffentliche Interesse an der Erhaltung ist durch Bescheid festgestellt. -/
  | durchBescheid
  /-- § 1 Abs 2, §§ 2, 2a: Das öffentliche Interesse an der Erhaltung wird gesetzlich oder durch
      Verordnung vermutet (vorläufige Unterschutzstellung). -/
  | kraftVermutung
  /-- Weder Bescheid noch Vermutung (oder der Bescheid stellt kein öffentliches Interesse fest). -/
  | nichtGeschuetzt
  deriving DecidableEq, Repr

/-- Ergebnis eines Bescheides nach § 1 Abs 3 und § 3 Abs 1 (§ 2a Abs 5). -/
inductive Bescheid where
  /-- Es gibt keinen Bescheid. -/
  | keiner
  /-- § 3 Abs 1: Festgestellt, dass die Erhaltung im öffentlichen Interesse gelegen ist. -/
  | erhaltungImInteresse
  /-- § 1 Abs 3, § 2a Abs 5: Festgestellt, dass die Erhaltung nicht im öffentlichen Interesse gelegen ist. -/
  | keinInteresse
  deriving DecidableEq, Repr

/-- Der Gegenstand, dessen Schutz zu beurteilen ist. Die Bewertungen (Bedeutung, Beitrag, Zustand) sind
    Parameter. -/
structure Gegenstand where
  /-- § 1 Abs 1: unbeweglich (sonst beweglich). -/
  unbeweglich : Bool
  /-- § 1 Abs 1 Satz 1: von geschichtlicher, künstlerischer oder sonstiger kultureller Bedeutung. -/
  bedeutung : Bool
  /-- § 1 Abs 4 Satz 1: Die Bedeutung trägt zumindest aus regionaler oder lokaler Sicht zum
      österreichischen Kulturgutbestand bei. -/
  beitragZumKulturgut : Bool
  /-- § 1 Abs 8 Satz 1: Instandsetzung nicht mehr möglich oder nur mit so großen Veränderungen, dass der
      Dokumentationswert fehlte. -/
  nichtInstandsetzbar : Bool := false
  /-- § 1 Abs 8 Satz 2: Dem Denkmal kommt auch als Ruine Bedeutung zu. -/
  ruineHatBedeutung : Bool := false
  /-- § 2 Abs 1: alleiniges oder überwiegendes Eigentum von Bund, Land, anderen öffentlich-rechtlichen
      Körperschaften, Anstalten, Fonds oder gesetzlich anerkannten Kirchen und Religionsgesellschaften. -/
  oeffentlichesEigentum : Bool := false
  /-- § 2 Abs 1 letzter Teil: von diesen ohne Bewilligung nach § 6 Abs 1 veräußert. -/
  ohneBewilligungVeraeussert : Bool := false
  /-- § 2 Abs 2 Z 1 und § 2a Abs 1: in einer Verordnung des Bundesdenkmalamtes erfasst. -/
  inVerordnung : Bool := false
  /-- § 2a Abs 1 Z 2: Teil eines Ensembles oder in den Grenzen einer Welterbestätte (nur für die
      Verordnung; das Modell nimmt an, dass die Verordnung dann auch privates Eigentum erfasst). -/
  ensembleOderWelterbe : Bool := false
  /-- § 2 Abs 2 Z 2: bewegliche Massenware, weniger als 100 Jahre alt. -/
  massenwareUnter100 : Bool := false
  /-- § 2 Abs 2 Z 2 letzter Teil: mitgeschützter Bestandteil oder Zubehör im Sinn des § 1 Abs 5. -/
  mitgeschuetzterBestandteil : Bool := false
  /-- Ein Bescheid nach § 1 Abs 3 oder § 3 Abs 1 liegt vor (Ergebnis). -/
  bescheid : Bescheid := .keiner
  deriving DecidableEq, Repr

/-- § 1 Abs 1, 4 und 8: Die Erhaltung liegt im öffentlichen Interesse, wenn das Denkmal bedeutend ist und
    zum Kulturgutbestand beiträgt, und nicht nach § 1 Abs 8 ausgeschlossen ist (Ruine ohne Bedeutung).
    Wirtschaftlichkeit kommt nicht vor (VwGH Ra 2023/09/0125). -/
def erhaltungImInteresse (g : Gegenstand) : Bool :=
  g.bedeutung && g.beitragZumKulturgut && !(g.nichtInstandsetzbar && !g.ruineHatBedeutung)

/-- § 2 Abs 1 und 2, § 2a: Das öffentliche Interesse wird vermutet. Unbewegliche Denkmale nur, wenn sie
    in einer Verordnung nach § 2a erfasst sind (§ 2 Abs 2 Z 1), und dann bei öffentlichem Eigentum
    (§ 2a Abs 1 Z 1) oder bei einem Ensemble oder Welterbe (Z 2); bewegliche bei öffentlichem Eigentum oder
    unbewilligter Veräußerung, nicht bei Massenware unter 100 Jahren ohne mitgeschützten Bestandteil
    (§ 2 Abs 2 Z 2). Es braucht stets ein Denkmal im Sinn des § 1 Abs 1 (Bedeutung). -/
def vermutung (g : Gegenstand) : Bool :=
  g.bedeutung &&
  (if g.unbeweglich then
     g.inVerordnung && (g.oeffentlichesEigentum || g.ensembleOderWelterbe)
   else
     (g.oeffentlichesEigentum || g.ohneBewilligungVeraeussert) &&
       !(g.massenwareUnter100 && !g.mitgeschuetzterBestandteil))

/-- § 1 Abs 2 bis 3: Ein Bescheid geht vor (Anwendung, siehe Dateikopf); ohne Bescheid entscheidet die
    Vermutung. -/
def status (g : Gegenstand) : Schutzstatus :=
  match g.bescheid with
  | .erhaltungImInteresse => .durchBescheid
  | .keinInteresse => .nichtGeschuetzt
  | .keiner => if vermutung g then .kraftVermutung else .nichtGeschuetzt

/-- § 1 Abs 2: Steht das Denkmal unter Schutz und unterliegt es damit den Beschränkungen? -/
def untersSchutz (g : Gegenstand) : Bool :=
  match status g with
  | .nichtGeschuetzt => false
  | _ => true

/-- Das Bauernhaus der Privatperson: unbeweglich, bedeutend, Beitrag zum Kulturgut, privates Eigentum. -/
def bauernhaus : Gegenstand :=
  { unbeweglich := true, bedeutung := true, beitragZumKulturgut := true }

/-- Befund (§ 2 Abs 2 Z 1, § 2a Abs 1, § 1 Abs 3): Ein unbewegliches Denkmal in Privateigentum, das weder
    Ensemble noch Welterbe ist und keinen Bescheid hat, steht nicht unter Schutz, auch wenn eine Verordnung
    es erfasste (Annahme des Modells: § 2a Abs 1 Z 1 gilt nur für Denkmale nach § 2 Abs 1). -/
theorem privat_ohne_bescheid_ungeschuetzt (g : Gegenstand) (hu : g.unbeweglich = true)
    (hp : g.oeffentlichesEigentum = false) (he : g.ensembleOderWelterbe = false)
    (hb : g.bescheid = .keiner) : status g = .nichtGeschuetzt := by
  simp [status, vermutung, hb, hu, hp, he]

/-- Befund (§ 2 Abs 2 Z 1): Ein unbewegliches Denkmal der öffentlichen Hand genießt ohne Verordnung nach
    § 2a (und ohne Bescheid) keinen Schutz kraft Vermutung. -/
theorem oeffentliches_gebaeude_braucht_verordnung (g : Gegenstand) (hu : g.unbeweglich = true)
    (hv : g.inVerordnung = false) (hb : g.bescheid = .keiner) : status g = .nichtGeschuetzt := by
  simp [status, vermutung, hb, hu, hv]

/-- Befund (§ 2 Abs 1): Bewegliche Denkmale im öffentlichen Eigentum stehen ohne Verordnung unter Schutz,
    außer es ist Massenware unter 100 Jahren ohne mitgeschützten Bestandteil. -/
theorem bewegliches_oeffentliches_stueck (g : Gegenstand) (hu : g.unbeweglich = false)
    (hb : g.bedeutung = true) (ho : g.oeffentlichesEigentum = true) (hm : g.massenwareUnter100 = false)
    (hbe : g.bescheid = .keiner) : status g = .kraftVermutung := by
  simp [status, vermutung, hbe, hu, hb, ho, hm]

/-- Befund (Anwendung von § 1 Abs 3, § 2a Abs 5): Der Bescheid entscheidet, unabhängig von der Vermutung. -/
theorem bescheid_geht_vor (g : Gegenstand) :
    (g.bescheid = .erhaltungImInteresse → status g = .durchBescheid) ∧
    (g.bescheid = .keinInteresse → status g = .nichtGeschuetzt) := by
  constructor <;> intro h <;> simp [status, h]

/-- Befund (VwGH Ra 2023/09/0125): Das Interesse an der Erhaltung hängt nicht vom Ertrag ab. Die Funktion
    `erhaltungImInteresse` liest nur Bedeutung, Beitrag und Zustand: Gegenstände, die in diesen Angaben
    übereinstimmen, werden gleich beurteilt, auch wenn sie sich in Eigentum, Verordnung und Bescheid
    unterscheiden. -/
theorem wirtschaftlichkeit_unbeachtlich (g h : Gegenstand) (h1 : g.bedeutung = h.bedeutung)
    (h2 : g.beitragZumKulturgut = h.beitragZumKulturgut) (h3 : g.nichtInstandsetzbar = h.nichtInstandsetzbar)
    (h4 : g.ruineHatBedeutung = h.ruineHatBedeutung) :
    erhaltungImInteresse g = erhaltungImInteresse h := by
  simp [erhaltungImInteresse, h1, h2, h3, h4]

/-- Befund (§ 1 Abs 8): Nicht instandsetzbar und auch als Ruine ohne Bedeutung: kein öffentliches
    Interesse an der Erhaltung. -/
theorem ruine_ohne_bedeutung_kein_interesse (g : Gegenstand) (h : g.nichtInstandsetzbar = true)
    (hr : g.ruineHatBedeutung = false) : erhaltungImInteresse g = false := by
  simp [erhaltungImInteresse, h, hr]

/-- Befund (§ 1 Abs 1): Was keine Bedeutung hat, ist kein Denkmal: kein Schutz kraft Vermutung. -/
theorem ohne_bedeutung_keine_vermutung (g : Gegenstand) (h : g.bedeutung = false) :
    vermutung g = false := by
  simp [vermutung, h]

/-- Beispiele: das private Bauernhaus ohne Bescheid (nicht geschützt), mit Bescheid (durch Bescheid), in der
    Verordnung als Ensemble (kraft Vermutung); das Gemeindehaus in der Verordnung (kraft Vermutung), ein
    bewegliches Kirchenstück ohne Verordnung (kraft Vermutung); der Bescheid „kein Interesse“ hebt die
    Vermutung auf; eine Ruine ohne Bedeutung hat kein Erhaltungsinteresse, das Bauernhaus schon. -/
theorem schutz_beispiele :
    status bauernhaus = .nichtGeschuetzt ∧
    status { bauernhaus with bescheid := .erhaltungImInteresse } = .durchBescheid ∧
    status { bauernhaus with inVerordnung := true, ensembleOderWelterbe := true } = .kraftVermutung ∧
    status { bauernhaus with oeffentlichesEigentum := true, inVerordnung := true } = .kraftVermutung ∧
    status { bauernhaus with oeffentlichesEigentum := true, inVerordnung := true,
                             bescheid := .keinInteresse } = .nichtGeschuetzt ∧
    status { bauernhaus with unbeweglich := false, oeffentlichesEigentum := true } = .kraftVermutung ∧
    status { bauernhaus with unbeweglich := false, oeffentlichesEigentum := true,
                             massenwareUnter100 := true } = .nichtGeschuetzt ∧
    erhaltungImInteresse bauernhaus = true ∧
    erhaltungImInteresse { bauernhaus with nichtInstandsetzbar := true } = false ∧
    erhaltungImInteresse { bauernhaus with nichtInstandsetzbar := true, ruineHatBedeutung := true }
      = true ∧
    untersSchutz bauernhaus = false ∧
    untersSchutz { bauernhaus with bescheid := .erhaltungImInteresse } = true := by
  decide

end AustrianLawLean.DMSG.Unterschutzstellung
