import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KAKuG.BlutUndMuttermilch

/-!
# Kontrolle von Spitälern und Kuranstalten: Zutritt, Mängel, Schließung, Strafen (§§ 42, 59b, 60 bis 62, 62c KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 42 (`NOR40060886`), § 59b (`NOR40060895`), § 60 (`NOR40143489`), § 61 (`NOR40029746`), § 62 (`NOR40179639`), § 62c (`NOR40179645`).

* **Kontrolle:** Die Bezirksverwaltungsbehörde darf unangemeldet kommen, in ein Spital mit Betten jederzeit, in Ambulatorien und Kuranstalten während der Betriebszeit.
* **Ausnahme:** Ambulatorien, die sich regelmäßig von einer anerkannten Stelle prüfen lassen, sind davon ausgenommen.
* **Mängel:** Der Landeshauptmann muss anordnen, sie ehestens zu beseitigen. Bei Wiederholung oder schweren Mängeln darf er den Betrieb ganz oder teilweise untersagen.
* **Strafen:** Wer die Kontrolle behindert, riskiert bis zu 7 000 Euro, ebenso, wer außerhalb der erlaubten Spitäler eine Sammelstelle für Muttermilch betreibt.
* **Bundesrecht:** §§ 59b bis 62c gelten unmittelbar in ganz Österreich. § 42 steht bei den Grundsätzen für die Länder.
* **Seit wann:** § 42 gilt in dieser Fassung seit 31. Dezember 2004, § 59b seit 1. Jänner 2005, § 60 seit 14. Dezember 2012, § 61 seit 20. April 2002, §§ 62 und 62c seit 24. Februar 2016. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §42`, `§59b` bis `§62` und `§62c`, dazu die Texte von VwGH und Landesverwaltungsgerichten im Volltext.

* **VwGH 4. 5. 2023, Ra 2022/11/0207:** Zu den sanitären Vorschriften zählt auch, dass ärztliche Hilfe jederzeit sofort erreichbar ist. Der Landeshauptmann kann Mängel abstellen lassen, auch wenn der Betrieb rechtskräftig bewilligt ist.
* **VwGH 26. 3. 2015, Ro 2014/11/0011:** Die Kontrolle umfasst alle Vorschriften, die Schäden an der Gesundheit verhüten sollen, auch die des Medizinproduktegesetzes.
* **VwGH 21. 9. 2010, 2007/11/0030:** Anordnungen nach § 61 setzen voraus, dass das Haus in Betrieb ist. Bei einer freiwilligen Pause sind sie nicht möglich.

## Zweifel

* **Gefahr im geprüften Ambulatorium:** § 60 Abs 4 nimmt es vom Zutritt nach Abs 2 aus. Abs 5 verlangt bei Gefahr für Patienten aber eine Kontrolle „gemäß Abs. 2“, ohne Ausnahme. Das Modell liest es so, dass die Behörde dann hineindarf. So auch die Erläuterungen (RV 779 der Beilagen XXIV. GP): »Diese anlassbezogene Überprüfung gilt selbstverständlich auch weiterhin für Krankenanstalten in der Betriebsform selbständiger Ambulatorien.«
* **Versuch bei der Muttermilch:** § 62 Abs 2 nennt nur den Versuch, eine Kontrolle zu behindern. § 62c nennt ihn nicht.

## Nicht modelliert

* @nicht-modelliert 10010285/p42/t1/satz1: Meldung von Bewilligungen an den Landeshauptmann, nur unter Behörden.
* @nicht-modelliert 10010285/p42/t1/satz2: Meldung an die Bundesgesundheitsagentur, nur unter Behörden.
* @nicht-modelliert 10010285/p60/abs1: Zuständigkeit der Bezirksverwaltungsbehörde mit ihren Amtsärzten.
* @nicht-modelliert 10010285/p60/abs3/satz1: Kontrollen sind möglichst mit anderen zusammenzulegen, reine Leitlinie.
* @nicht-modelliert 10010285/p60/abs3/satz2: Vorhandene Befunde sind möglichst zu berücksichtigen, reine Leitlinie.
* @nicht-modelliert 10010285/p60/abs4/s1: Das Ambulatorium muss die Prüfung durch die andere Stelle melden und die Berichte übermitteln, Pflicht ohne Frist. Geprüft wird auch der Arzneivorrat.
* @nicht-modelliert 10010285/p60/abs6: Teilnahme des Ministeriums an Kontrollen, nur unter Behörden.
* @nicht-modelliert 10010285/p60/abs7/satz1: Zusammenarbeit mit ausländischen Behörden.
* @nicht-modelliert 10010285/p60/abs7/satz2: Ersuchen an ausländische Behörden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 59b, 60 bis 62, 62c KAKuG: Kontrolle ohne Anmeldung, Mängel beheben, Betrieb untersagen, Strafen, Sammelstellen für Muttermilch, VwGH Ra 2022/11/0207 | `kontrolle_ohne_anmeldung`, `maengel_und_schliessung`, `strafe_bei_behinderung`

namespace AustrianLawLean.KAKuG.SanitaereAufsicht

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Kontrolle (§§ 59b, 60) -/

/-- Welches Haus kontrolliert wird. -/
inductive Haus where
  | spitalMitBetten
  /-- Selbständiges Ambulatorium. `extern`: Eine andere Stelle prüft es nach § 60 Abs 4 (`externePruefungGenuegt`). -/
  | ambulatorium (extern : Wertung)
  | kuranstalt
  deriving DecidableEq, Repr

/-- Prüfung eines Ambulatoriums durch eine andere Stelle. -/
structure ExternePruefung where
  regelmaessig : Bool
  /-- Durch die ÖQMed, eine gleichwertige akkreditierte Stelle oder bei Zahnambulatorien die Einrichtung der Zahnärztekammer. -/
  anerkannteStelle : Bool
  /-- Z 1: Sie bezieht sich auf die sanitären Vorschriften. -/
  sanitaereVorschriften : Wertung
  /-- Z 2: Sie beachtet Richtlinien und Leitlinien nach dem Gesundheitsqualitätsgesetz. -/
  richtlinien : Wertung
  /-- Z 3: Sie entspricht den Empfehlungen nach § 118b Abs 8 Ärztegesetz oder bei Zahnambulatorien der Qualitätssicherungsverordnung. -/
  empfehlungen : Wertung
  deriving DecidableEq, Repr

/-- § 60 Abs 4: Nimmt diese Prüfung das Ambulatorium von den Kontrollen nach Abs 2 aus?
    * @key 10010285/p60/abs4/satz1
    * @key 10010285/p60/abs4/z1
    * @key 10010285/p60/abs4/z2
    * @key 10010285/p60/abs4/z3 -/
def externePruefungGenuegt (e : ExternePruefung) : Wertung :=
  und (ofBool (e.regelmaessig && e.anerkannteStelle)) (und e.sanitaereVorschriften (und e.richtlinien e.empfehlungen))

/-- **Prüfung durch eine andere Stelle:** Sie muss regelmäßig sein, von einer anerkannten Stelle kommen und alle drei Anforderungen erfüllen. -/
theorem externe_pruefung_genuegt :
    externePruefungGenuegt ⟨true, true, .ja, .ja, .ja⟩ = .ja ∧
    [ExternePruefung.mk false true .ja .ja .ja, ⟨true, false, .ja, .ja, .ja⟩, ⟨true, true, .nein, .ja, .ja⟩, ⟨true, true, .ja, .nein, .ja⟩, ⟨true, true, .ja, .ja, .nein⟩].all (fun e => externePruefungGenuegt e == .nein) = true := by decide

/-- Was die Behörde verlangt. -/
inductive Verlangen where
  /-- Zutritt zu allen Räumen, Geräten und Anlagen, auch unangemeldet. -/
  | zutritt
  /-- Einsicht in Unterlagen samt kostenlosen Kopien. `betrifftBetrieb`: Die Unterlage betrifft den Betrieb. -/
  | unterlagen (betrifftBetrieb : Wertung)
  deriving DecidableEq, Repr

/-- § 60 Abs 2: Muss das Haus der Bezirksverwaltungsbehörde das gewähren? `betriebszeit`: Es hat gerade geöffnet, das zählt nur bei Ambulatorien und Kuranstalten. `gefahr`: Nach dem, was die Behörde weiß, ist mit einer Gefahr für Leben oder Gesundheit von Patienten oder Kurgästen zu rechnen (Abs 5). `nein` heißt nur, dass § 60 es nicht verlangt.
    * @key 10010285/p60/abs2/satz1
    * @key 10010285/p60/abs2/satz2
    * @key 10010285/p60/abs2/satz3 -/
def mussGewaehren (h : Haus) (betriebszeit : Bool) (gefahr : Wertung) (v : Verlangen) : Wertung :=
  let kontrolle := match h with
    | .ambulatorium extern => oder extern.nicht gefahr
    | .spitalMitBetten | .kuranstalt => .ja
  und kontrolle (match v with
    | .zutritt => ofBool (h == .spitalMitBetten || betriebszeit)
    | .unterlagen betrifftBetrieb => betrifftBetrieb)

/-- **Kontrolle ohne Anmeldung:** Im Spital mit Betten auch nachts, in Ambulatorien und Kuranstalten nur während der Betriebszeit. Ein Ambulatorium, das eine andere Stelle prüft, muss die Behörde nur bei Gefahr für Patienten hineinlassen. -/
theorem kontrolle_ohne_anmeldung :
    mussGewaehren .spitalMitBetten false .nein .zutritt = .ja ∧
    [Haus.ambulatorium .nein, .kuranstalt].all (fun h => mussGewaehren h true .nein .zutritt == .ja && mussGewaehren h false .nein .zutritt == .nein) = true ∧
    mussGewaehren (.ambulatorium .ja) true .nein .zutritt = .nein ∧ mussGewaehren (.ambulatorium .ja) true .ja .zutritt = .ja ∧
    mussGewaehren .spitalMitBetten false .nein (.unterlagen .ja) = .ja ∧ mussGewaehren .spitalMitBetten true .nein (.unterlagen .nein) = .nein := by decide

/-- § 59b: Darf jemand für den Bund oder die Bundesgesundheitsagentur Krankengeschichten und Betriebsunterlagen einsehen und den Betrieb erheben? `beauftragt`: Er ist Organ des Bundes oder Beauftragter der Agentur. `erforderlich`: Es ist für deren Aufgaben nötig. `nein` heißt nur, dass § 59b es nicht erlaubt.
    * @key 10010285/p59b/t1 -/
def bundDarfEinsehen (fondsspital beauftragt : Bool) (erforderlich : Wertung) : Wertung := und (ofBool (fondsspital && beauftragt)) erforderlich

/-- **Einsicht des Bundes in Krankengeschichten:** nur in Spitälern, die der Landesgesundheitsfonds finanziert, und nur, soweit es nötig ist. -/
theorem bund_sieht_krankengeschichten :
    bundDarfEinsehen true true .ja = .ja ∧ bundDarfEinsehen false true .ja = .nein ∧ bundDarfEinsehen true false .ja = .nein ∧ bundDarfEinsehen true true .nein = .nein := by decide

/-! ## Folgen von Mängeln (§§ 60 Abs 5, 61) -/

/-- Was die Behörden bei Mängeln tun. -/
inductive Schritt where
  /-- Die Bezirksverwaltungsbehörde informiert unverzüglich den Landeshauptmann. -/
  | melden
  /-- Sie kontrolliert unverzüglich und berichtet ihm. Dafür genügt, dass mit einer Gefahr zu rechnen ist. -/
  | kontrollieren
  /-- Der Landeshauptmann ordnet mit Bescheid an, die Mängel ehestens zu beseitigen. -/
  | beseitigungAnordnen
  /-- Er untersagt den Betrieb ganz oder teilweise. -/
  | betriebUntersagen
  deriving DecidableEq, Repr

/-- Lage in einem Spital oder einer Kuranstalt. -/
structure Lage where
  /-- Das Haus ist in Betrieb (VwGH 2007/11/0030). -/
  inBetrieb : Bool
  /-- Sanitäre Vorschriften sind verletzt. -/
  verletzt : Wertung
  /-- Mit einer Gefahr für Leben oder Gesundheit von Patienten oder Kurgästen ist zu rechnen. -/
  gefahr : Wertung
  wiederholt : Bool
  /-- Das Haus genügt wegen Mängeln, die anders nicht zu beheben sind, den Anforderungen der Gesundheitspflege nicht mehr. -/
  andersNichtBehebbar : Wertung
  deriving DecidableEq, Repr

/-- § 60 Abs 5 und § 61: Muss die Behörde diesen Schritt setzen? Beim Untersagen heißt `ja`, dass der Landeshauptmann es darf. Einmal bewilligt zu sein, schützt nicht davor (VwGH Ra 2022/11/0207).
    * @key 10010285/p60/abs5/satz1
    * @key 10010285/p60/abs5/satz2
    * @key 10010285/p61/t1/satz1
    * @key 10010285/p61/t1/satz2 -/
def schritt (l : Lage) (s : Schritt) : Wertung :=
  let mangel := und (ofBool l.inBetrieb) l.verletzt
  match s with
  | .melden => l.verletzt
  | .kontrollieren => l.gefahr
  | .beseitigungAnordnen => mangel
  | .betriebUntersagen => und mangel (oder (ofBool l.wiederholt) l.andersNichtBehebbar)

/-- **Mängel und Schließung:** Bei jeder Verletzung sanitärer Vorschriften muss der Landeshauptmann die Beseitigung anordnen. Untersagen darf er den Betrieb erst bei Wiederholung oder wenn schwere Mängel anders nicht zu beheben sind. -/
theorem maengel_und_schliessung :
    [Schritt.melden, .beseitigungAnordnen].all (fun s => schritt ⟨true, .ja, .nein, false, .nein⟩ s == .ja) = true ∧ [Schritt.kontrollieren, .betriebUntersagen].all (fun s => schritt ⟨true, .ja, .nein, false, .nein⟩ s == .nein) = true ∧
    schritt ⟨true, .ja, .ja, false, .nein⟩ .kontrollieren = .ja ∧ schritt ⟨true, .ja, .nein, true, .nein⟩ .betriebUntersagen = .ja ∧ schritt ⟨true, .ja, .nein, false, .ja⟩ .betriebUntersagen = .ja ∧
    [Schritt.melden, .beseitigungAnordnen, .betriebUntersagen].all (fun s => schritt ⟨true, .nein, .ja, true, .ja⟩ s == .nein) = true ∧ schritt ⟨true, .nein, .ja, false, .nein⟩ .kontrollieren = .ja ∧
    [Schritt.beseitigungAnordnen, .betriebUntersagen].all (fun s => schritt ⟨false, .ja, .ja, true, .ja⟩ s == .nein) = true := by decide

/-! ## Strafen (§§ 62, 62c) -/

/-- § 62c Abs 1: Darf dieses Haus eine Sammelstelle für Muttermilch haben? Erlaubt ist sie nur den Spitälern des § 8g.
    * @key 10010285/p62c/abs1 -/
def sammelstelleErlaubt (s : BlutUndMuttermilch.Spital) : Bool := BlutUndMuttermilch.muttermilchstelle s == .ja

/-- Was jemand getan hat. -/
inductive Tat where
  /-- Eine Kontrolle nach § 60 Abs 2 verhindert oder beeinträchtigt. `nurVersucht`: Es blieb beim Versuch. -/
  | kontrolleBehindert (nurVersucht : Bool)
  /-- Eine Sammelstelle für Muttermilch eingerichtet oder betrieben. -/
  | sammelstelle (ort : BlutUndMuttermilch.Spital)
  deriving DecidableEq, Repr

/-- §§ 62 und 62c Abs 2: Höchste Geldstrafe in Euro. `gerichtlichStrafbar`: Die Tat ist auch gerichtlich strafbar, dann entfällt diese Strafe. `none`: Diese Paragrafen sehen keine vor. Schon der Versuch, eine Kontrolle zu behindern, ist strafbar.
    * @key 10010285/p62/abs1
    * @key 10010285/p62/abs2
    * @key 10010285/p62c/abs2 -/
def hoechststrafe (gerichtlichStrafbar : Bool) (t : Tat) : Option Nat :=
  if gerichtlichStrafbar then none else match t with
    | .kontrolleBehindert _ => some 7000
    | .sammelstelle ort => if sammelstelleErlaubt ort then none else some 7000

/-- **Strafe:** Wer eine Kontrolle behindert oder es versucht, zahlt bis zu 7 000 Euro. Dasselbe gilt für Sammelstellen für Muttermilch außerhalb von Spitälern mit Geburtshilfe. -/
theorem strafe_bei_behinderung :
    [true, false].all (fun versuch => hoechststrafe false (.kontrolleBehindert versuch) == some 7000 && hoechststrafe true (.kontrolleBehindert versuch) == none) = true ∧
    [BlutUndMuttermilch.Spital.allgemein false, .sonder false, .andere].all (fun s => hoechststrafe false (.sammelstelle s) == some 7000) = true ∧
    [BlutUndMuttermilch.Spital.allgemein true, .sonder true].all (fun s => hoechststrafe false (.sammelstelle s) == none) = true := by decide

end AustrianLawLean.KAKuG.SanitaereAufsicht
