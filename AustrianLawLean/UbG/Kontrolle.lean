import AustrianLawLean.UbG.Voraussetzungen

/-!
# Gerichtliche Kontrolle der Unterbringung: Anhörung, Verhandlung, Beschluss und Rekurs (§§ 19, 20, 26, 28 UbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unterbringungsgesetz (UbG, Gesetzesnummer 10002936):
§ 19 (`NOR40254146`), § 20 (`NOR40245857`), § 26 (`NOR40245862`), § 28 (`NOR40245864`). Alle vier lauten auch in der Fassung vom
1. Jänner 2030 gleich (`--datum 2030-01-01`); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 19 Abs 1 Satz 1 UbG:** „Das Gericht hat sich binnen vier Tagen ab Kenntnis von der Unterbringung einen persönlichen Eindruck vom Patienten in der psychiatrischen
  Abteilung zu verschaffen.“
* **§ 20 Abs 1 UbG:** „Gelangt das Gericht bei der Anhörung zum Ergebnis, dass die Voraussetzungen der Unterbringung vorliegen, so hat es diese vorläufig bis zur Entscheidung
  nach § 26 Abs. 1 für zulässig zu erklären und eine mündliche Verhandlung anzuberaumen, die spätestens innerhalb von 14 Tagen nach der Anhörung stattzufinden hat.“
  **Abs 2:** „Gelangt das Gericht hingegen zum Ergebnis, dass die Voraussetzungen der Unterbringung nicht vorliegen, so hat es diese für unzulässig zu erklären. In diesem Fall ist
  die Unterbringung sogleich aufzuheben, es sei denn, der Abteilungsleiter erklärt, dass er gegen den Beschluss Rekurs erhebt, und das Gericht erkennt diesem Rekurs sogleich
  aufschiebende Wirkung zu. Die Verweigerung der aufschiebenden Wirkung lässt das Rekursrecht unberührt. Der Rekurs ist jedenfalls innerhalb von drei Tagen auszuführen.“
  **Abs 3:** „Abgesehen von dem in Abs. 2 vorgesehenen Rekurs ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 26 Abs 2 UbG:** „Erklärt das Gericht die Unterbringung für zulässig, so hat es hiefür zugleich eine Frist festzusetzen; diese darf drei Monate ab Beginn der Unterbringung nicht
  übersteigen.“ **Abs 3:** „Erklärt das Gericht die Unterbringung für unzulässig, so ist diese sogleich aufzuheben, es sei denn, der Abteilungsleiter erklärt, dass er gegen den
  Beschluss Rekurs erhebt und das Gericht erkennt diesem Rekurs sogleich aufschiebende Wirkung zu. Die Verweigerung der aufschiebenden Wirkung lässt das Rekursrecht unberührt.“
* **§ 28 Abs 1 UbG:** „Gegen den Beschluss, mit dem die Unterbringung für zulässig erklärt wird, können der Patient und sein Vertreter innerhalb von 14 Tagen ab Zustellung Rekurs
  erheben.“ **Abs 2 Satz 1:** „Gegen den Beschluss, mit dem die Unterbringung für unzulässig erklärt wird, kann der Abteilungsleiter innerhalb von sieben Tagen Rekurs erheben.“
  **Abs 3:** „Das Recht zur Rekursbeantwortung kommt nur dem Patienten und seinem Vertreter gegen Rechtsmittel des Leiters der Einrichtung zu. Die Rekursbeantwortung ist innerhalb von
  sieben Tagen ab Zustellung des Rechtsmittels einzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UbG §19" --gericht Justiz --text` (10 Treffer, alle gelesen) und `"UbG §30"` (4 Treffer).
* **OGH RS0131695** (ECLI:AT:OGH0002:2017:RS0131695): »§ 19 UbG ist dahin zu verstehen, dass eine Kenntnisnahme des Gerichts von einem nach Ende der Amtsstunden eingelangten und nicht sogleich
  geschäftsordnungsgemäß behandelten Schriftstück erst am nächstfolgenden Werktag eintritt, an dem die geschäftsordnungsgemäße Behandlung stattzufinden hat.« Das Modell folgt dem
  (`kenntnisTag`); es ist ein Rechtsprechungssatz, der über den Wortlaut „ab Kenntnis“ hinausgeht.
* **OGH RS0075790** (ECLI:AT:OGH0002:1992:RS0075790): »Das Verfahren zur Überprüfung der Zulässigkeit der Unterbringung ist von Amts wegen einzuleiten, unabhängig davon, von wem das Gericht von einer
  Unterbringung erfahren hat (EvBl 1992/101).«
* **OGH RS0075954** (ECLI:AT:OGH0002:1995:RS0075954): »Keine Beschwer des Abteilungsleiters nach Aufhebung der Unterbringung auch im Falle einer Rekurserhebung gemäß § 20 Abs 2 UbG.« Im Modell
  ist der Rekurs des Abteilungsleiters nur gegen einen Beschluss möglich, der die Unterbringung für unzulässig erklärt; ob die Unterbringung schon aufgehoben ist, kennt es nicht.

## Befunde

* **Vier Tage ab Kenntnis, nicht ab Aufnahme (`kenntnis_nach_amtsende_spaeter`):** Die Frist des § 19 Abs 1 beginnt mit der Kenntnis des Gerichts. Geht die Verständigung nach Ende der Amtsstunden ein,
  tritt die Kenntnis erst am nächsten Werktag ein (RS0131695); die vier Tage laufen dann später (`anhoerung_beispiele`). Das Fristende ist nach dem Modell der rechnerische Endtag, bei einem Samstag,
  Sonntag oder Feiertag der nächste andere Tag (`UbG.Fristen`, § 126 Abs 2 ZPO); ohne diese Verschiebung wäre es ein Samstag.
* **Aufhebung ist die Regel, Aufschub die Ausnahme (`aufschub_nur_mit_beiden`):** Erklärt das Gericht die Unterbringung für unzulässig, ist sie sogleich aufzuheben; sie bleibt nur dann bis zur
  Entscheidung über den Rekurs bestehen, wenn der Abteilungsleiter Rekurs erhebt und das Gericht dem Rekurs aufschiebende Wirkung zuerkennt (§ 20 Abs 2, § 26 Abs 3).
* **Die erste Genehmigung reicht höchstens drei Monate ab Beginn (`beschluss_hoechstens_drei_monate`):** Die gerichtlich festgesetzte Frist darf drei Monate ab dem Beginn der Unterbringung nicht übersteigen
  (§ 26 Abs 2); sie läuft vom Beginn der Unterbringung, nicht vom Beschluss (`UbG.Fortdauer` für weitere Fristen).
* **Der Abteilungsleiter hat die kürzere Rekursfrist (`abteilungsleiter_frist_kuerzer`):** Sieben Tage gegen vierzehn Tage des Patienten, bei gleichem Zustelltag.

**Annahmen und Lesarten:**
* Die Fristen sind nach § 125 und § 126 ZPO gerechnet (`UbG.Fristen`; § 12 Abs 2 UbG erklärt das Außerstreitgesetz für anwendbar, § 23 Abs 1 AußStrG die Fristregeln der ZPO sinngemäß): Der Ereignistag zählt nicht mit; fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste andere
  Tag der letzte Tag. Lesart ist nur das „sinngemäß“ für die einzelne Frist. Tage sind Tageszahlen (`Grundlagen.Datum.toTag`).
* Die Frist des Abteilungsleiters nach § 28 Abs 2 („innerhalb von sieben Tagen“) nennt keinen Beginn; das Modell rechnet ab Zustellung, wie es § 16 Abs 2 HeimAufG ausdrücklich sagt (Lesart, Issue-Kandidat).
* „Werktag“ ist für den Eingang nach Amtsende Montag bis Freitag ohne gesetzliche Feiertage (`UbG.Fristen.keinWerktag`); RS0131695 sagt „nächstfolgender Werktag“ ohne Definition.
* Die Höchstfrist der ersten Genehmigung (drei Monate ab Beginn) wird nach § 125 Abs 2 ZPO als derselbe Tag drei Monate später gerechnet (mit Klemmung am Monatsende) und nicht verschoben, denn sie ist eine
  Höchstdauer, keine Frist für eine Handlung (Lesart).
* Die Voraussetzungen der Unterbringung (§ 3) als Prüfmaßstab des Gerichts sind `UbG.Voraussetzungen.pruefe`; ihre Beurteilung ist ein Parameter.

## Nicht modelliert

* Bei Minderjährigen: Selbständig vor Gericht handeln können nach § 40b Abs 1 nur Mündige (`UbG.Minderjaehrige.handeltSelbstaendig`); für Unmündige sagt das Gesetz nichts. Der Rekurs ‚Patient‘ ist hier ohne Alter gerechnet.
* Die Anhörung im Einzelnen (§ 19 Abs 2 bis 4), die mündliche Verhandlung (§§ 22 bis 25: Sachverständige, Ladung, Öffentlichkeit), die schriftliche Ausfertigung und Zustellung des Beschlusses
  (§ 27: sieben Tage, wenn die Unterbringung noch andauert), das Rekursverfahren (§ 29: 14 Tage für das Gericht zweiter Instanz) und der Revisionsrekurs (§ 29a), die Ausführungsfrist von drei Tagen (§ 20 Abs 2 letzter Satz).
* Die weitere Unterbringung (§ 30, siehe `UbG.Fortdauer`), die Aufhebung vor Ablauf der Fristen auf Antrag (§ 31), die nachträgliche Überprüfung (§ 38a).
* Uhrzeiten (Ende der Amtsstunden als Zeitpunkt), Wiedereinsetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20, 26, 28 UbG (Anhörung binnen vier Tagen, Verhandlung, Beschluss bis drei Monate, Rekurs), OGH RS0131695 | `kenntnis_nach_amtsende_spaeter`, `anhoerung_nie_vor_kenntnis`, `aufschub_nur_mit_beiden`, `beschluss_hoechstens_drei_monate`, `ohne_voraussetzungen_nie_zulaessig`, `rekurs_nur_gegen_beschwerenden_beschluss`, `abteilungsleiter_frist_kuerzer`

namespace AustrianLawLean.UbG.Kontrolle

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UbG.Fristen (fristendeTage naechsterWerktag)
open AustrianLawLean.UbG.Voraussetzungen (Sachverhalt pruefe Voraussetzung)

/-! ## Anhörung binnen vier Tagen (§ 19 Abs 1) -/

/-- Der Tag, an dem das Gericht Kenntnis von der Unterbringung hat: der Tag des Eingangs der Verständigung, nach Ende der Amtsstunden (und ohne sofortige geschäftsordnungsgemäße
    Behandlung) erst der nächste Werktag (OGH RS0131695). -/
def kenntnisTag (eingelangt : Nat) (nachAmtsende : Bool) : Nat :=
  if nachAmtsende = true then naechsterWerktag eingelangt else eingelangt

/-- § 19 Abs 1 Satz 1 UbG: Spätestens an diesem Tag hat sich das Gericht einen persönlichen Eindruck vom Patienten zu verschaffen: vier Tage ab Kenntnis (Ereignistag nicht mitgezählt,
    Verschiebung bei freiem Tag, siehe `UbG.Fristen`). -/
def anhoerungSpaetestens (kenntnis : Nat) : Nat := fristendeTage kenntnis 4

/-- § 20 Abs 1 UbG: Spätestens an diesem Tag hat die mündliche Verhandlung stattzufinden: 14 Tage nach der Anhörung. -/
def verhandlungSpaetestens (anhoerung : Nat) : Nat := fristendeTage anhoerung 14

/-- Nach Amtsende eingelangt heißt: später Kenntnis (der nächste Werktag liegt nach dem Eingang); sonst fällt Kenntnis und Eingang zusammen. -/
theorem kenntnis_nach_amtsende_spaeter (eingelangt : Nat) :
    eingelangt < kenntnisTag eingelangt true ∧ kenntnisTag eingelangt false = eingelangt := by
  exact ⟨UbG.Fristen.naechsterWerktag_gt eingelangt, by simp [kenntnisTag]⟩

/-- Das Ende der Vier-Tages-Frist liegt nie vor dem rechnerischen Endtag (Kenntnis plus vier Tage): Die Verschiebung nach § 126 Abs 2 ZPO verkürzt die Frist nie. -/
theorem anhoerung_nie_vor_kenntnis (kenntnis : Nat) : kenntnis + 4 ≤ anhoerungSpaetestens kenntnis :=
  UbG.Fristen.fristende_nie_frueher kenntnis 4

/-! ## Erste Entscheidung nach der Anhörung (§ 20) und Beschluss (§ 26) -/

/-- Folge einer Entscheidung, mit der die Unterbringung für unzulässig erklärt wird (§ 20 Abs 2, § 26 Abs 3). -/
inductive Folge where
  /-- Die Unterbringung ist sogleich aufzuheben. -/
  | sogleichAufheben
  /-- Die Unterbringung bleibt bis zur Entscheidung über den Rekurs bestehen: Der Abteilungsleiter hat Rekurs erklärt und das Gericht hat ihm sogleich aufschiebende Wirkung zuerkannt. -/
  | bleibtBisRekursentscheidung
  deriving DecidableEq, Repr

/-- § 20 Abs 2, § 26 Abs 3 UbG: Folge der Unzulässigerklärung. Aufschiebende Wirkung braucht beides: die Erklärung des Rekurses und die Zuerkennung durch das Gericht. -/
def folgeUnzulaessig (abteilungsleiterErklaertRekurs gerichtErkenntAufschiebendeWirkungZu : Bool) : Folge :=
  if abteilungsleiterErklaertRekurs = true ∧ gerichtErkenntAufschiebendeWirkungZu = true then .bleibtBisRekursentscheidung
  else .sogleichAufheben

/-- § 20 Abs 2, § 26 Abs 3: Die Unterbringung bleibt nur dann, wenn der Abteilungsleiter Rekurs erklärt und das Gericht aufschiebende Wirkung zuerkennt (ausgewiesen: entfaltet `folgeUnzulaessig`). -/
theorem aufschub_nur_mit_beiden (a g : Bool) :
    folgeUnzulaessig a g = .bleibtBisRekursentscheidung ↔ a = true ∧ g = true := by
  cases a <;> cases g <;> simp [folgeUnzulaessig]

/-- Ergebnis der Entscheidung nach der Anhörung. -/
inductive ErsteEntscheidung where
  /-- § 20 Abs 1: Vorläufig bis zur Entscheidung nach § 26 Abs 1 für zulässig erklärt; die mündliche Verhandlung hat spätestens an diesem Tag stattzufinden. -/
  | vorlaeufigZulaessig (verhandlungSpaetestens : Nat)
  /-- § 20 Abs 2: Für unzulässig erklärt, mit der Folge. -/
  | unzulaessig (folge : Folge)
  deriving DecidableEq, Repr

/-- § 20 UbG: Entscheidung nach der Anhörung am Tag `anhoerung`; die Voraussetzungen beurteilt das Gericht (`pruefe`), Rekurs und aufschiebende Wirkung sind Parameter. -/
def ersteEntscheidung (anhoerung : Nat) (s : Sachverhalt) (rekurs aufschub : Bool) : ErsteEntscheidung :=
  if pruefe s = .erfuellt then .vorlaeufigZulaessig (verhandlungSpaetestens anhoerung)
  else .unzulaessig (folgeUnzulaessig rekurs aufschub)

/-- § 26 Abs 2: Das äußerste Ende der ersten Genehmigung: drei Monate ab Beginn der Unterbringung (derselbe Tag drei Monate später, Klemmung am Monatsende, ohne Verschiebung). -/
def hoechstesEnde (beginn : Datum) : Nat := (Datum.plusMonate beginn 3).toTag

/-- Ergebnis des Beschlusses am Schluss der mündlichen Verhandlung. -/
inductive Beschluss where
  /-- Für zulässig erklärt, mit einer Frist bis zu diesem Tag (höchstens drei Monate ab Beginn). -/
  | zulaessigBis (ende : Nat)
  /-- Die festgesetzte Frist würde drei Monate ab Beginn übersteigen (§ 26 Abs 2): Im Modell kein zulässiger Beschluss. -/
  | fristZuLang
  /-- Für unzulässig erklärt, mit der Folge. -/
  | unzulaessig (folge : Folge)
  deriving DecidableEq, Repr

/-- § 26 UbG: Beschluss am Schluss der mündlichen Verhandlung: bei Voraussetzungen zulässig mit Frist festgesetztBis (höchstens drei Monate ab Beginn), sonst unzulässig. -/
def beschluss (s : Sachverhalt) (beginn : Datum) (festgesetztBis : Nat) (rekurs aufschub : Bool) : Beschluss :=
  if pruefe s = .erfuellt then
    if festgesetztBis ≤ hoechstesEnde beginn then .zulaessigBis festgesetztBis else .fristZuLang
  else .unzulaessig (folgeUnzulaessig rekurs aufschub)

/-- § 26 Abs 2: Ein zulässiger Beschluss setzt nie eine Frist über drei Monate ab Beginn fest. -/
theorem beschluss_hoechstens_drei_monate (s : Sachverhalt) (beginn : Datum) (f : Nat) (r a : Bool) (e : Nat)
    (h : beschluss s beginn f r a = .zulaessigBis e) : e ≤ hoechstesEnde beginn := by
  unfold beschluss at h
  split at h
  · split at h
    · cases h; assumption
    · cases h
  · cases h

/-- Sind die Voraussetzungen nicht erfüllt, kann der Beschluss nie „zulässig“ lauten (ausgewiesen: entfaltet `beschluss`). -/
theorem ohne_voraussetzungen_nie_zulaessig (s : Sachverhalt) (hs : pruefe s ≠ .erfuellt) (beginn : Datum) (f : Nat) (r a : Bool) (e : Nat) :
    beschluss s beginn f r a ≠ .zulaessigBis e := by
  simp [beschluss, hs]

/-! ## Rekurs (§ 28) -/

/-- Wer Rekurs erheben oder beantworten kann. -/
inductive Beteiligter where
  /-- Der Patient. -/
  | patient
  /-- Der Vertreter des Patienten. -/
  | vertreter
  /-- Der Abteilungsleiter. -/
  | abteilungsleiter
  deriving DecidableEq, Repr

/-- Inhalt des Beschlusses, der angefochten werden soll. -/
inductive Inhalt where
  /-- Die Unterbringung wurde für zulässig erklärt. -/
  | zulaessig
  /-- Die Unterbringung wurde für unzulässig erklärt. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- Ob und bis wann jemand ein Rechtsmittel einbringen kann. -/
inductive Recht where
  /-- Das Recht besteht; letzter Tag der Frist. -/
  | bis (letzterTag : Nat)
  /-- § 28 gibt diesem Beteiligten gegen diesen Beschluss kein Rekursrecht. -/
  | keinRecht
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2 UbG: Das Rekursrecht und seine Frist, wenn der Beschluss am Tag `zustellung` zugestellt wurde (Patient und Vertreter 14 Tage gegen „zulässig“, der Abteilungsleiter sieben Tage gegen
    „unzulässig“). -/
def rekurs (wer : Beteiligter) (inhalt : Inhalt) (zustellung : Nat) : Recht :=
  match inhalt, wer with
  | .zulaessig, .patient => .bis (fristendeTage zustellung 14)
  | .zulaessig, .vertreter => .bis (fristendeTage zustellung 14)
  | .unzulaessig, .abteilungsleiter => .bis (fristendeTage zustellung 7)
  | _, _ => .keinRecht

/-- § 28 Abs 3 UbG: Das Recht zur Rekursbeantwortung hat nur der Patient und sein Vertreter gegen den Rekurs des Abteilungsleiters, binnen sieben Tagen ab Zustellung des Rechtsmittels. -/
def beantwortung (wer : Beteiligter) (zustellungDesRekurses : Nat) : Recht :=
  match wer with
  | .patient => .bis (fristendeTage zustellungDesRekurses 7)
  | .vertreter => .bis (fristendeTage zustellungDesRekurses 7)
  | .abteilungsleiter => .keinRecht

/-- Der Patient hat gegen einen Beschluss, mit dem die Unterbringung für unzulässig erklärt wird, kein Rekursrecht (er ist nicht beschwert), der Abteilungsleiter keines gegen „zulässig“ (ausgewiesen: entfaltet `rekurs`). -/
theorem rekurs_nur_gegen_beschwerenden_beschluss (z : Nat) :
    rekurs .patient .unzulaessig z = .keinRecht ∧ rekurs .abteilungsleiter .zulaessig z = .keinRecht := by
  simp [rekurs]

/-- Bei gleichem Zustelltag endet die Frist des Abteilungsleiters (sieben Tage) nie nach der des Patienten (14 Tage). -/
theorem abteilungsleiter_frist_kuerzer (z : Nat) :
    ∃ a b, rekurs .abteilungsleiter .unzulaessig z = .bis a ∧ rekurs .patient .zulaessig z = .bis b ∧ a ≤ b :=
  ⟨_, _, rfl, rfl, UbG.Fristen.fristende_tage_mono z (by decide)⟩

/-! ## Beispiele (jeder Ausgang) -/

/-- Ein Fall mit den Voraussetzungen des § 3 und einer ohne psychische Krankheit. -/
def voll : Sachverhalt := ⟨true, true, false⟩

/-- Eine Verständigung des Gerichts am Montag 11. Jänner 2027 nach Amtsende: Kenntnis am Dienstag 12. Jänner, vier Tage rechnerisch Samstag 16. Jänner, also Montag 18. Jänner (mit Verschiebung);
    vor Amtsende gälte der Freitag 15. Jänner. Anhörung am Donnerstag 14. Jänner: Verhandlung spätestens Donnerstag 28. Jänner. -/
theorem anhoerung_beispiele :
    kenntnisTag (tagNr 2027 1 11) true = tagNr 2027 1 12 ∧
    kenntnisTag (tagNr 2027 1 11) false = tagNr 2027 1 11 ∧
    anhoerungSpaetestens (kenntnisTag (tagNr 2027 1 11) true) = tagNr 2027 1 18 ∧
    anhoerungSpaetestens (kenntnisTag (tagNr 2027 1 11) false) = tagNr 2027 1 15 ∧
    verhandlungSpaetestens (tagNr 2027 1 14) = tagNr 2027 1 28 := by
  decide

/-- Alle Ausgänge der ersten Entscheidung: vorläufig zulässig, unzulässig mit sofortiger Aufhebung, unzulässig mit Aufschub. -/
theorem ersteEntscheidung_beispiele :
    ersteEntscheidung (tagNr 2027 1 14) voll false false = .vorlaeufigZulaessig (tagNr 2027 1 28) ∧
    ersteEntscheidung (tagNr 2027 1 14) ⟨false, true, false⟩ false false = .unzulaessig .sogleichAufheben ∧
    ersteEntscheidung (tagNr 2027 1 14) ⟨false, true, false⟩ true true = .unzulaessig .bleibtBisRekursentscheidung := by
  decide

/-- Alle Ausgänge des Beschlusses. Beginn der Unterbringung Montag 11. Jänner 2027: Höchstes Ende Sonntag 11. April 2027. Eine Frist bis Freitag 9. April ist zulässig, bis Montag 12. April zu lang. -/
theorem beschluss_beispiele :
    hoechstesEnde ⟨2027, 1, 11⟩ = tagNr 2027 4 11 ∧
    beschluss voll ⟨2027, 1, 11⟩ (tagNr 2027 4 9) false false = .zulaessigBis (tagNr 2027 4 9) ∧
    beschluss voll ⟨2027, 1, 11⟩ (tagNr 2027 4 12) false false = .fristZuLang ∧
    beschluss ⟨false, true, false⟩ ⟨2027, 1, 11⟩ (tagNr 2027 4 9) false false = .unzulaessig .sogleichAufheben ∧
    beschluss ⟨false, true, false⟩ ⟨2027, 1, 11⟩ (tagNr 2027 4 9) true true = .unzulaessig .bleibtBisRekursentscheidung := by
  decide

/-- Rekurs: Zustellung am Montag 1. Februar 2027: Der Patient kann bis Montag 15. Februar Rekurs erheben, der Abteilungsleiter nur gegen „unzulässig“ bis Montag 8. Februar; die Beantwortung des Rekurses
    des Abteilungsleiters (zugestellt Dienstag 9. Februar) bis Dienstag 16. Februar; der Abteilungsleiter hat kein Beantwortungsrecht. -/
theorem rekurs_beispiele :
    rekurs .patient .zulaessig (tagNr 2027 2 1) = .bis (tagNr 2027 2 15) ∧
    rekurs .vertreter .zulaessig (tagNr 2027 2 1) = .bis (tagNr 2027 2 15) ∧
    rekurs .abteilungsleiter .unzulaessig (tagNr 2027 2 1) = .bis (tagNr 2027 2 8) ∧
    rekurs .abteilungsleiter .zulaessig (tagNr 2027 2 1) = .keinRecht ∧
    beantwortung .patient (tagNr 2027 2 9) = .bis (tagNr 2027 2 16) ∧
    beantwortung .abteilungsleiter (tagNr 2027 2 9) = .keinRecht := by
  decide

end AustrianLawLean.UbG.Kontrolle
