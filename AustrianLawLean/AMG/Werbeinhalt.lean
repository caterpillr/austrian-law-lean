import AustrianLawLean.Grundlagen.Wertung

/-!
# Was Arzneimittelwerbung nicht enthalten darf (§ 50a Abs 2 bis 4, § 52 Abs 1, § 53 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 50a (`NOR40256824`), § 52 (`NOR40143540`), § 53 (`NOR40256825`).

* **Alle Werbung:** „Werbung für Arzneimittel muss die Eigenschaften der Arzneispezialität objektiv und ohne Übertreibung darstellen“ (§ 50a Abs 3). Homöopathische: nur Angaben nach § 17a (Abs 2).
* **Laien:** „Laienwerbung darf keine Aussagen enthalten, die über die Kennzeichnung, Gebrauchs- oder Fachinformation (Zusammenfassung der Produkteigenschaften – SmPC) hinausgehen.“
  (§ 50a Abs 4 Satz 1); Verbotsliste des § 53 Abs 1; keine Muster, Proben oder Gutscheine und keine Gewinnspiele im Zusammenhang mit der Abgabe (§ 53 Abs 3).
* **Fachkreise:** dürfen ergänzende Aussagen enthalten, wenn sie nicht widersprechen, sondern bestätigen oder vereinbar präzisieren, „ohne sie zu verfälschen“ (§ 50a Abs 4 Satz 2).

## Zeitliche Geltung

§ 53 Abs 1 Z 12 und § 50a Abs 5 in der heutigen Fassung seit 1. Jänner 2024 (§ 95 Abs 22, BGBl. I Nr. 186/2023); ältere Werbung beantwortet das Modul nicht.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu §§ 50a und 53:

* RS0121785 (OGH, ECLI:AT:OGH0002:2007:RS0121785): »Bei Beurteilung der Irreführungseignung einer Arzneimittelwerbung ist auch dann ein strenger Maßstab anzulegen, wenn sie sich an Fachleute richtet.«
* RS0122128 (OGH, ECLI:AT:OGH0002:2007:RS0122128): »mit guten Gründen vertretbar«, dass Werbeaussagen nicht positiv von der Fachinformation gedeckt sein müssen; verboten sind Angaben, die mit ihr im engeren Sinn unvereinbar sind.
* RS0122129 (OGH, ECLI:AT:OGH0002:2007:RS0122129): Werbung mit einer höheren Dosierung als in der Fachinformation verstößt gegen § 50a Abs 3 Z 3.
* RS0122840 (OGH, ECLI:AT:OGH0002:2007:RS0122840): Auf den Wahrheitsgehalt kommt es bei § 50a Abs 3 Z 3 nicht an.

Ob ein Merkmal vorliegt, ist Eingabe (`liegtVor`, auch „offen“).

## Spannungen

Keine gefunden.

## Annahmen

* **Wertungen:** „objektiv“, „übertrieben“, „nahelegen“, „in missbräuchlicher, besorgniserregender oder irreführender Weise“ sind Wertungen je Merkmal; der Aufrufer stellt sie fest.
* **§ 53 Abs 3:** Die Vorschrift steht im Abschnitt über die Laienwerbung; Muster an Ärzte regelt § 58.
* **Ergebnis:** `keinGeprueftesVerbot` heißt nicht zulässig. Weiter gelten §§ 50a Abs 1, 51, 52 Abs 2 bis 4 und das Wettbewerbsrecht.

## Nicht modelliert

* @nicht-modelliert p53/abs2: Erlaubt den Hinweis auf die Zulassung oder Registrierung unter Bedingungen; sein Fehlen der Bedingungen ist als Merkmal `zulassungshinweisIrrefuehrend` gerechnet. Siehe dort.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50a Abs 2–4, 52 Abs 1, 53 AMG: verbotene Werbeinhalte an Laien und Fachkreise | `amg_laienwerbung_verbote`, `amg_fachwerbung_darf_ergaenzen`

namespace AustrianLawLean.AMG.Werbeinhalt

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- An wen sich die Werbung richtet. -/
inductive Publikum where
  /-- Verbraucher (Laienwerbung). -/
  | laien
  /-- Zur Verschreibung oder Abgabe Befugte (Fachwerbung). -/
  | fachkreise
  deriving DecidableEq, Repr

/-- Ein Merkmal der Werbung, das das Gesetz verbietet. -/
inductive Merkmal where
  /-- § 50a Abs 3 Satz 1: nicht objektiv oder übertrieben. -/
  | unsachlichOderUebertrieben
  /-- § 50a Abs 3 Z 1: Wirkung über die tatsächliche hinaus. -/
  | uebermaessigeWirkung
  /-- § 50a Abs 3 Z 2: fälschlich regelmäßiger Erfolg. -/
  | erfolgsgarantie
  /-- § 50a Abs 3 Z 3: nicht vereinbar mit Kennzeichnung, Gebrauchs- oder Fachinformation. -/
  | unvereinbarMitFachinformation
  /-- § 50a Abs 2: bei registrierten homöopathischen Arzneispezialitäten Angaben, die nicht in § 17a stehen. -/
  | homoeopathischAndereAngaben
  /-- § 50a Abs 4 Satz 1: Aussagen über Kennzeichnung, Gebrauchs- oder Fachinformation hinaus. -/
  | ueberFachinformationHinaus
  /-- § 50a Abs 4 Satz 2: ergänzende Aussagen, die widersprechen oder verfälschen (nicht bestätigen oder vereinbar präzisieren). -/
  | ergaenzungVerfaelscht
  /-- § 52 Abs 1: Werbecharakter oder Arzneimittel nicht deutlich erkennbar. -/
  | werbecharakterUndeutlich
  /-- § 52 Abs 1 Satz 2: Werbung und redaktioneller Beitrag nicht deutlich getrennt. -/
  | redaktionNichtGetrennt
  /-- § 53 Abs 1 Z 1: Bilder mit Angehörigen der Heilberufe oder Einrichtungen des Gesundheitswesens. -/
  | heilberufeAbgebildet
  /-- Z 2: ärztliche Untersuchung oder Eingriff als überflüssig. -/
  | arztUeberfluessig
  /-- Z 3: Wirkung ohne Nebenwirkungen garantiert oder gleich oder überlegen. -/
  | ohneNebenwirkungOderUeberlegen
  /-- Z 4: normale gute Gesundheit könnte verbessert werden. -/
  | gesundheitVerbessern
  /-- Z 5: normale gute Gesundheit könnte bei Nichtanwendung leiden. -/
  | gesundheitBeeintraechtigt
  /-- Z 6: ausschließlich oder hauptsächlich für Kinder. -/
  | fuerKinder
  /-- Z 7: Empfehlung von Wissenschaftlern, Gesundheitsberufen oder Bekannten. -/
  | prominentenEmpfehlung
  /-- Z 8: Gleichsetzung mit Lebensmittel, Kosmetik oder Gebrauchsgut. -/
  | gleichsetzungLebensmittel
  /-- Z 9: Sicherheit oder Wirkung wegen „Naturprodukt“. -/
  | naturprodukt
  /-- Z 10: Anamnese verleitet zu falscher Selbstdiagnose. -/
  | falscheSelbstdiagnose
  /-- Z 11: Genesungsbescheinigungen missbräuchlich, besorgniserregend oder irreführend. -/
  | genesungsbescheinigungen
  /-- Z 12: Darstellungen des Körpers missbräuchlich, besorgniserregend oder irreführend. -/
  | koerperdarstellungen
  /-- Z 13: wirkt darauf hin, Rezeptpflichtiges im Fernabsatz zu beziehen. -/
  | rezeptpflichtigImFernabsatz
  /-- Abs 2: Hinweis auf Zulassung oder Registrierung, der mehr als die Tatsache sagt oder eine falsche Vorstellung von Sicherheit oder Wirksamkeit wecken kann. -/
  | zulassungshinweisIrrefuehrend
  /-- § 53 Abs 3 Satz 1: Abgabe von Mustern, Proben oder Gutscheinen dafür. -/
  | musterOderGutschein
  /-- § 53 Abs 3 Satz 2: Gewinnspiel im Zusammenhang mit der Abgabe von Arzneimitteln. -/
  | gewinnspiel
  deriving DecidableEq, Repr

/-- Alle Merkmale, in der Reihenfolge des Gesetzes. -/
def alleMerkmale : List Merkmal :=
  [.unsachlichOderUebertrieben, .uebermaessigeWirkung, .erfolgsgarantie, .unvereinbarMitFachinformation, .homoeopathischAndereAngaben, .ueberFachinformationHinaus,
   .ergaenzungVerfaelscht, .werbecharakterUndeutlich, .redaktionNichtGetrennt, .heilberufeAbgebildet, .arztUeberfluessig, .ohneNebenwirkungOderUeberlegen, .gesundheitVerbessern,
   .gesundheitBeeintraechtigt, .fuerKinder, .prominentenEmpfehlung, .gleichsetzungLebensmittel, .naturprodukt, .falscheSelbstdiagnose, .genesungsbescheinigungen,
   .koerperdarstellungen, .rezeptpflichtigImFernabsatz, .zulassungshinweisIrrefuehrend, .musterOderGutschein, .gewinnspiel]

/-- Gilt das Verbot für dieses Publikum? Für alle: § 50a Abs 2 und 3. Nur für Fachkreise: die Grenze ergänzender Aussagen (Abs 4 Satz 2). Alle übrigen nur für Laien (§§ 50a Abs 4 Satz 1, 52, 53).
    * @key p50a/abs2
    * @key p50a/abs3/satz1
    * @key p50a/abs3/z1
    * @key p50a/abs3/z2
    * @key p50a/abs3/z3
    * @key p50a/abs4/satz1
    * @key p50a/abs4/satz2
    * @key p52/abs1/satz1
    * @key p52/abs1/satz2
    * @key p53/abs1/satz1
    * @key p53/abs1/z1
    * @key p53/abs1/z2
    * @key p53/abs1/z3
    * @key p53/abs1/z4
    * @key p53/abs1/z5
    * @key p53/abs1/z6
    * @key p53/abs1/z7
    * @key p53/abs1/z8
    * @key p53/abs1/z9
    * @key p53/abs1/z10
    * @key p53/abs1/z11
    * @key p53/abs1/z12
    * @key p53/abs1/z13
    * @key p53/abs3/satz1
    * @key p53/abs3/satz2 -/
def verboten (p : Publikum) : Merkmal → Bool
  | .unsachlichOderUebertrieben | .uebermaessigeWirkung | .erfolgsgarantie | .unvereinbarMitFachinformation | .homoeopathischAndereAngaben => true
  | .ergaenzungVerfaelscht => p = .fachkreise
  | _ => p = .laien

/-- Ergebnis der Inhaltsprüfung. -/
inductive Inhaltsergebnis where
  /-- Ein verbotenes Merkmal liegt fest vor. -/
  | verstoss
  /-- Keines liegt fest vor, aber eines ist offen. -/
  | offen
  /-- Keines der geprüften Verbote greift (das macht die Werbung nicht zulässig). -/
  | keinGeprueftesVerbot
  deriving DecidableEq, Repr

/-- Prüft die Werbung: `liegtVor m` sagt, ob das Merkmal zutrifft. Homöopathisches zählt nur bei registrierten homöopathischen Arzneispezialitäten (`homoeopathisch`). -/
def pruefeInhalt (p : Publikum) (homoeopathisch : Bool) (liegtVor : Merkmal → Wertung) : Inhaltsergebnis :=
  let rel := alleMerkmale.filter (fun m => verboten p m && (m != .homoeopathischAndereAngaben || homoeopathisch))
  if rel.any (fun m => liegtVor m == .ja) then .verstoss
  else if rel.any (fun m => liegtVor m == .offen) then .offen
  else .keinGeprueftesVerbot

/-- Nur das genannte Merkmal liegt mit dem Wert `w` vor, alles andere nicht. -/
def nur (m : Merkmal) (w : Wertung) : Merkmal → Wertung := fun m' => if m' = m then w else .nein

/-- Laienwerbung: jede Ziffer des § 53 Abs 1, die Muster und Gewinnspiele sind Verstöße; dieselben Merkmale sind für Fachkreise kein Verstoß nach diesen Bestimmungen. -/
theorem amg_laienwerbung_verbote :
    (alleMerkmale.filter (verboten .laien)).length = 24 ∧ (alleMerkmale.filter (verboten .fachkreise)).length = 6 ∧
    pruefeInhalt .laien false (nur .heilberufeAbgebildet .ja) = .verstoss ∧ pruefeInhalt .fachkreise false (nur .heilberufeAbgebildet .ja) = .keinGeprueftesVerbot ∧
    pruefeInhalt .laien false (nur .gewinnspiel .ja) = .verstoss ∧ pruefeInhalt .laien false (nur .musterOderGutschein .ja) = .verstoss ∧
    pruefeInhalt .laien false (nur .naturprodukt .offen) = .offen ∧ pruefeInhalt .laien false (fun _ => .nein) = .keinGeprueftesVerbot ∧
    pruefeInhalt .fachkreise false (nur .erfolgsgarantie .ja) = .verstoss ∧ pruefeInhalt .laien false (nur .homoeopathischAndereAngaben .ja) = .keinGeprueftesVerbot ∧
    pruefeInhalt .laien true (nur .homoeopathischAndereAngaben .ja) = .verstoss ∧ pruefeInhalt .fachkreise true (nur .homoeopathischAndereAngaben .ja) = .verstoss := by
  decide

/-- Fachwerbung darf die Fachinformation ergänzen, solange nichts verfälscht wird; Laienwerbung darf nicht darüber hinausgehen. -/
theorem amg_fachwerbung_darf_ergaenzen :
    pruefeInhalt .fachkreise false (nur .ueberFachinformationHinaus .ja) = .keinGeprueftesVerbot ∧
    pruefeInhalt .laien false (nur .ueberFachinformationHinaus .ja) = .verstoss ∧
    pruefeInhalt .fachkreise false (nur .ergaenzungVerfaelscht .ja) = .verstoss ∧
    pruefeInhalt .laien false (nur .ergaenzungVerfaelscht .ja) = .keinGeprueftesVerbot := by
  decide

/-- Die Prüfliste enthält jedes Merkmal. -/
theorem amg_alle_merkmale_geprueft (m : Merkmal) : m ∈ alleMerkmale := by
  cases m <;> decide

end AustrianLawLean.AMG.Werbeinhalt
