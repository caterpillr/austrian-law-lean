import AustrianLawLean.HeimAufG.Gericht
import AustrianLawLean.HeimAufG.Verhandlung
import AustrianLawLean.HeimAufG.Geltung

/-!
# Rekurs- und Revisionsrekursverfahren (§§ 17, 17a HeimAufG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Heimaufenthaltsgesetz (HeimAufG, Gesetzesnummer `20003231`): § 17 (`NOR40254167`) seit 14. Juli 2023, § 17a (`NOR40116540`). Vorfassungen von § 17: `NOR40116537` (2010 bis 2023, ohne Abs 2 Satz 3),
`NOR40050331` (2005 bis 30. Juni 2010; Abs 3 alt: „Erklärt das Rekursgericht die Freiheitsbeschränkung für unzulässig, so ist diese sofort aufzuheben.“). § 17a gibt es seit dem 1. Juli 2010.

Zitate:
* **§ 17 Abs 1 HeimAufG:** „Das Rekursgericht hat, wenn die Freiheitsbeschränkung noch andauert, innerhalb von 14 Tagen ab dem Einlangen der Akten zu entscheiden.“
* **§ 17 Abs 2 HeimAufG:** „Das Rekursgericht hat das Verfahren selbst zu ergänzen oder neu durchzuführen, soweit es dies für erforderlich hält. Es kann sich auch durch ein einzelnes Mitglied des Senats einen persönlichen Eindruck vom Bewohner verschaffen. § 14 Abs. 4 gilt entsprechend.“
* **§ 17 Abs 3 HeimAufG:** „Beschließt das Rekursgericht, die Freiheitsbeschränkung für unzulässig zu erklären, so hat es, sofern diese noch aufrecht ist, unverzüglich den Leiter der Einrichtung sowie den Bewohnervertreter (§ 8 Abs. 2) zu verständigen. Die Freiheitsbeschränkung ist in diesem Fall sogleich aufzuheben.“
* **§ 17a HeimAufG:** „Im Revisionsrekursverfahren gelten § 16 Abs. 3 und § 17 Abs. 3 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `HeimAufG §17` (4 Treffer), `HeimAufG §17a` (1 Treffer), mit Text; Rechtssätze zu § 14 (2 Treffer, beide zum Rekursverfahren). VwGH und VfGH: je 0 Rechtssätze zum HeimAufG.
* **OGH RS0123868** (2 Ob 77/08z, `ECLI:AT:OGH0002:2008:RS0123868`): »Bei einer Ergänzung oder neuen Durchführung des Verfahrens hat das Rekursgericht sinngemäß nach den für das erstinstanzliche Verfahren geltenden Bestimmungen vorzugehen.«
* **OGH RS0123869** (2 Ob 77/08z, `ECLI:AT:OGH0002:2008:RS0123869`): »Das Rekursgericht hat nicht in jedem Fall der Verfahrensergänzung die nach §14 HeimAufG durchzuführende mündliche Verhandlung obligatorisch zu wiederholen.« Dient das ergänzende Gutachten nur der Verdeutlichung oder Erläuterung des in erster Instanz Erörterten, darf es nach demselben Rechtssatz schriftlich bleiben.
* **OGH RS0123870** (2 Ob 77/08z, `ECLI:AT:OGH0002:2008:RS0123870`): »Wurde das den Parteien in §14 Abs3 letzter Satz HeimAufG eingeräumte Recht, an den Sachverständigen Fragen zu stellen, in der erstinstanzlichen mündlichen Verhandlung bereits ausreichend gewahrt, so ist es grundsätzlich nicht erforderlich, den Parteien im Rekursverfahren ein nochmaliges Fragerecht zu einem schriftlichen Ergänzungsgutachten zu gewähren.«
  Derselbe Rechtssatz nennt als Ausnahme Abweichungen zu entscheidungswesentlichen Umständen oder neue Aspekte.
* **OGH RS0123871** (2 Ob 77/08z, `ECLI:AT:OGH0002:2008:RS0123871`): »Zwecks Wahrung des rechtlichen Gehörs ist es jedenfalls geboten, den am Rechtsmittelverfahren beteiligten Parteien vom Inhalt eines im Rahmen der Verfahrensergänzung gemäß § 17 Abs 2 HeimAufG eingeholten des ergänzenden Gutachtens so rechtzeitig Kenntnis zu verschaffen, dass für sie noch vor der Sachentscheidung die Möglichkeit zu einer (schriftlichen) Äußerung besteht.«
* **OGH RS0128572** (7 Ob 194/12y, `ECLI:AT:OGH0002:2012:RS0128572`): »Entsprechend den Wertungen der §§ 17a, 16 HeimAufG ist das Rechtsmittelrecht des Einrichtungsleiters auf jene Fälle eingeschränkt, in denen eine Freiheitsbeschränkung für unzulässig erklärt wird.«

## Befunde

* **Sagt der OGH in dritter Instanz ‚unzulässig‘, wird ebenso sofort aufgehoben und verständigt (`heimaufg_revisionsrekurs_unzulaessig_sofort`).**
* **Weicht das Ergänzungsgutachten wesentlich ab, nennt der OGH den Fall, in dem die Parteien den Sachverständigen noch einmal fragen dürfen (`nochmaligesFragerecht`).**
* **14 Tage nur bei andauernder Beschränkung (`heimaufg_rekursfrist_nur_andauernd`).**
* **In der zweiten Instanz kein Aufschub (`heimaufg_rekurs_unzulaessig_sofort`):** Die erste Instanz kann den Rekurs der Leitung mit aufschiebender Wirkung versehen (`Gericht.ersteEntscheidung`, `Gericht.beschluss`); erklärt das Rekursgericht die Beschränkung für unzulässig, ist sie sogleich aufzuheben.
* **Die Rekursbeantwortung gilt sinngemäß (`heimaufg_revisionsrekursbeantwortung_wie_rekurs`).** Sie folgt `Gericht.beantwortung`: Bewohner, Vertretung und Vertrauensperson, sieben Tage.

**Annahmen und Lesarten:** Die 14 Tage rechnen wie die Fristen in `HeimAufG.Gericht` (Ereignistag nicht mitgezählt, Ende auf freiem Tag verschoben). „in diesem Fall“ wird auf die noch aufrechte Beschränkung bezogen. § 17a ist auf das Verfahren der nachträglichen Überprüfung nach § 19a nicht anzuwenden (7 Ob 199/16i: dort gilt das allgemeine Außerstreitverfahren).

## Nicht modelliert

* @nicht-modelliert 20003231/p17/abs2/satz2: Befugnis des Senats ohne Voraussetzung, sich durch ein Mitglied einen Eindruck zu verschaffen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 17a HeimAufG (Entscheidungsfrist, Verfahrensergänzung, Aufhebung, Revisionsrekurs), OGH RS0123868 bis RS0123871, RS0128572 | `heimaufg_rekursfrist_nur_andauernd`, `heimaufg_rekurs_unzulaessig_sofort`, `heimaufg_revisionsrekurs_unzulaessig_sofort`, `heimaufg_revisionsrekursbeantwortung_wie_rekurs`

namespace AustrianLawLean.HeimAufG.Rechtsmittel

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Fristen (fristendeTage)
open AustrianLawLean.UbG.Kontrolle (Inhalt Recht)
open AustrianLawLean.HeimAufG.Geltung (ab2010 neuerUnzulaessigBeschluss inkrafttreten)

/-! ## Entscheidungsfrist (§ 17 Abs 1) -/

/-- **§ 17 Abs 1:** Spätestens an diesem Tag hat das Rekursgericht zu entscheiden, wenn die Beschränkung noch andauert; sonst nennt die Bestimmung keine Frist.
    * @key 20003231/p17/abs1 -/
def entscheidungSpaetestens (dauertAn : Bool) (aktenEingelangt : Nat) : Option Nat :=
  if dauertAn then some (fristendeTage aktenEingelangt 14) else none

/-! ## Verfahrensergänzung (§ 17 Abs 2) -/

/-- Ergebnis zur Wiederholung der Verhandlung oder des Fragerechts. -/
inductive Wiederholung where
  /-- Nicht erforderlich. -/
  | nichtErforderlich
  /-- Von den Rechtssätzen nicht entschieden. -/
  | nichtGeregelt
  /-- Der Rechtssatz sieht die Notwendigkeit eines Fragerechts nur in diesem Fall: er ist gegeben. -/
  | kommtInBetracht
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **RS0123869:** Muss die mündliche Verhandlung für ein ergänzendes Gutachten wiederholt werden? Nicht, wenn es nur verdeutlicht oder erläutert; für andere Fälle sagt der Rechtssatz nichts. -/
def verhandlungWiederholen (nurVerdeutlichendOderErlaeuternd : Wertung) : Wiederholung :=
  match nurVerdeutlichendOderErlaeuternd with
  | .ja => .nichtErforderlich
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **RS0123870:** Muss ein nochmaliges Fragerecht zum schriftlichen Ergänzungsgutachten gewährt werden? Grundsätzlich nicht, wenn es in erster Instanz ausreichend gewahrt war (Wertung). ‚Die Notwendigkeit dazu würde sich nur dann ergeben‘, wenn das Ergänzungsgutachten zu entscheidungswesentlichen Umständen abweicht oder neue Aspekte enthält (Wertung): Dann ist die Bedingung erfüllt (`kommtInBetracht`); dass das Fragerecht dann stets zu gewähren ist, sagt der Wortlaut nicht ausdrücklich. War das Recht nicht gewahrt, sagt der Rechtssatz nichts. -/
def nochmaligesFragerecht (inErsterInstanzGewahrt weichtAbOderNeueAspekte : Wertung) : Wiederholung :=
  match inErsterInstanzGewahrt with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja => match weichtAbOderNeueAspekte with
    | .nein => .nichtErforderlich
    | .ja => .kommtInBetracht
    | .offen => .offen

/-- Ergebnis zur Ergänzung des Verfahrens durch das Rekursgericht. -/
inductive Ergaenzung where
  /-- Das Rekursgericht hat das Verfahren selbst zu ergänzen oder neu durchzuführen. -/
  | selbstVornehmen
  /-- Die Bestimmung verlangt keine Ergänzung. -/
  | nichtGeboten
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 17 Abs 2 Satz 1:** Muss das Rekursgericht, das am Tag `tag` entscheidet, das Verfahren selbst ergänzen oder neu durchführen? Soweit es dies für erforderlich hält (Wertung), hat es das selbst zu tun. Vor dem 1. Juli 2005 `none`.
    * @key 20003231/p17/abs2/satz1 -/
def verfahrensergaenzung (tag : Datum) (haeltFuerErforderlich : Wertung) : Option Ergaenzung :=
  if tag.lt inkrafttreten then none else
  some (match haeltFuerErforderlich with
    | .ja => .selbstVornehmen
    | .nein => .nichtGeboten
    | .offen => .offen)

/-- **RS0123871:** Können die Parteien sich noch vor der Sachentscheidung zum ergänzenden Gutachten äußern, wenn ihnen der Inhalt am Tag `kenntnis` verschafft wurde und am Tag `entscheidung` entschieden wird? Nach dem Rechtssatz muss Zeit für eine schriftliche Äußerung bleiben (Wertung); nach der Entscheidung bleibt keine. -/
def gehoerGewahrt (kenntnis entscheidung : Nat) (zeitAusreichend : Wertung) : Wertung :=
  if entscheidung < kenntnis then .nein else zeitAusreichend

/-! ## Unzulässigerklärung in der Rechtsmittelinstanz (§ 17 Abs 3, § 17a) -/

/-- Eine Folge der Unzulässigerklärung. -/
inductive Folge17 where
  /-- Die Leitung der Einrichtung verständigen. -/
  | leiterVerstaendigen
  /-- Den Bewohnervertreter (§ 8 Abs 2) verständigen. -/
  | bewohnervertreterVerstaendigen
  /-- Sogleich (alt: sofort) aufheben. -/
  | aufheben
  deriving DecidableEq, Repr

/-- Welche Instanz die Beschränkung für unzulässig erklärt. -/
inductive Instanz where
  /-- Das Rekursgericht (§ 17 Abs 3). -/
  | rekursgericht
  /-- Der Oberste Gerichtshof im Revisionsrekursverfahren (§ 17a zweiter Fall). -/
  | revisionsrekursgericht
  deriving DecidableEq, Repr

/-- **§ 17 Abs 3 und § 17a zweiter Fall:** Was folgt, wenn die Instanz am Tag `beschluss` die Beschränkung für unzulässig erklärt? Ab einem Beschluss nach dem 30. Juni 2010 (§ 22 Abs 2 Satz 3): ist sie noch aufrecht, Leitung und Bewohnervertreter unverzüglich verständigen und aufheben. Davor gilt für das Rekursgericht die alte Fassung (sofort aufheben, ohne Verständigungsregel), § 17a gab es noch nicht (`none`). Vor dem 1. Juli 2005 `none`. Ohne aufrechte Beschränkung nichts.
    * @key 20003231/p17/abs3/satz1
    * @key 20003231/p17/abs3/satz2
    * @key 20003231/p17a/t1 -/
def folgenUnzulaessig (instanz : Instanz) (beschluss : Datum) (nochAufrecht : Bool) : Option (List Folge17) :=
  if beschluss.lt inkrafttreten then none
  else if instanz = .revisionsrekursgericht ∧ neuerUnzulaessigBeschluss beschluss = false then none
  else some (if nochAufrecht = false then []
    else if neuerUnzulaessigBeschluss beschluss then [.leiterVerstaendigen, .bewohnervertreterVerstaendigen, .aufheben]
    else [.aufheben])

/-- **§ 17 Abs 2 Satz 3:** § 14 Abs 4 (Videoverhandlung) gilt entsprechend: Die Antwort ist die des § 14 Abs 4 zum Tag der Verhandlung.
    * @key 20003231/p17/abs2/satz3 -/
def videoImRekurs (tag : Datum) (v : Verhandlung.Video) : Option ZPO.Prozessfaehigkeit.Ausgang := Verhandlung.videoVerhandlung tag v

/-! ## Revisionsrekurs (§ 17a) -/

/-- **§ 17a erster Fall mit § 16 Abs 3:** Rekursbeantwortung im Revisionsrekursverfahren, sinngemäß: Bewohner, Vertreter, Vertrauensperson gegen ein Rechtsmittel der Leitung, sieben Tage ab Zustellung. Vor dem 1. Juli 2010 `none`; für die nachträgliche Überprüfung (§ 19a) gilt nicht § 17a, dort rechnet `HeimAufG.Nachpruefung.beantwortung19a`.
    * @key 20003231/p17a/t1 -/
def revisionsrekursBeantwortung (tag : Datum) (nachtraeglichePruefung : Bool) (wer : Gericht.Beteiligter) (zustellung : Nat) : Option Recht :=
  if ab2010 tag = false ∨ nachtraeglichePruefung = true then none else some (Gericht.beantwortung wer zustellung)

/-- Ergebnis zur Beschwer der Leitung im Revisionsrekurs. -/
inductive Beschwer where
  /-- Kein Rechtsmittel: Die Leitung ist nicht beschwert. -/
  | keine
  /-- Die Zulässigkeit richtet sich nach den allgemeinen Regeln, die das Modell hier nicht rechnet. -/
  | nachAllgemeinenRegeln
  deriving DecidableEq, Repr

/-- **RS0128572:** Ist die Leitung gegen den Beschluss des Rekursgerichts im Revisionsrekurs beschwert? Gegen „zulässig“ nie; gegen „unzulässig“ nicht durch diesen Rechtssatz ausgeschlossen. -/
def leiterBeschwer : Inhalt → Beschwer
  | .zulaessig => .keine
  | .unzulaessig => .nachAllgemeinenRegeln

/-! ## Sätze und Beispiele -/

/-- Ohne andauernde Beschränkung keine Entscheidungsfrist. -/
theorem heimaufg_rekursfrist_nur_andauernd (e : Nat) : entscheidungSpaetestens false e = none := by
  simp [entscheidungSpaetestens]

/-- Ist die Beschränkung noch aufrecht, steht am Ende jeder Unzulässigerklärung des Rekursgerichts die Aufhebung; ein Aufschub kommt nicht vor. -/
theorem heimaufg_rekurs_unzulaessig_sofort (d : Datum) (h : d.lt inkrafttreten = false) :
    ∃ l, folgenUnzulaessig .rekursgericht d true = some l ∧ Folge17.aufheben ∈ l := by
  simp only [folgenUnzulaessig, h]
  cases neuerUnzulaessigBeschluss d <;> simp

/-- Ab einem Beschluss nach dem 30. Juni 2010 folgt in dritter Instanz dasselbe wie in zweiter (§ 17a zweiter Fall). -/
theorem heimaufg_revisionsrekurs_unzulaessig_sofort (d : Datum) (h : neuerUnzulaessigBeschluss d = true) (a : Bool) :
    folgenUnzulaessig .revisionsrekursgericht d a = folgenUnzulaessig .rekursgericht d a := by
  simp [folgenUnzulaessig, h]

/-- Die Revisionsrekursbeantwortung hat denselben Inhalt wie die Rekursbeantwortung. -/
theorem heimaufg_revisionsrekursbeantwortung_wie_rekurs (t : Datum) (h : ab2010 t = true) (w : Gericht.Beteiligter) (z : Nat) :
    revisionsrekursBeantwortung t false w z = some (Gericht.beantwortung w z) := by
  simp [revisionsrekursBeantwortung, h]

/-- Fristen: Akten eingelangt am Montag, 4. Jänner 2027: 14 Tage, Montag 18. Jänner. Am Freitag, 11. Dezember 2026: rechnerisch 25. Dezember, verschoben auf Montag 28. Dezember. -/
theorem heimaufg_rekursfrist_beispiele :
    entscheidungSpaetestens true (tagNr 2027 1 4) = some (tagNr 2027 1 18) ∧
    entscheidungSpaetestens true (tagNr 2026 12 11) = some (tagNr 2026 12 28) ∧
    entscheidungSpaetestens false (tagNr 2027 1 4) = none := by decide

/-- Alle Ausgänge der Folgen, mit den Grenztagen 1. Juli 2005 und 1. Juli 2010, je Instanz. -/
theorem heimaufg_rekursfolgen_beispiele :
    folgenUnzulaessig .rekursgericht ⟨2005, 6, 30⟩ true = none ∧ folgenUnzulaessig .rekursgericht ⟨2005, 7, 1⟩ true = some [.aufheben] ∧
    folgenUnzulaessig .rekursgericht ⟨2010, 6, 30⟩ true = some [.aufheben] ∧
    folgenUnzulaessig .rekursgericht ⟨2010, 7, 1⟩ true = some [.leiterVerstaendigen, .bewohnervertreterVerstaendigen, .aufheben] ∧
    folgenUnzulaessig .revisionsrekursgericht ⟨2010, 6, 30⟩ true = none ∧
    folgenUnzulaessig .revisionsrekursgericht ⟨2010, 7, 1⟩ true = some [.leiterVerstaendigen, .bewohnervertreterVerstaendigen, .aufheben] ∧
    folgenUnzulaessig .rekursgericht ⟨2026, 1, 5⟩ false = some [] ∧ folgenUnzulaessig .revisionsrekursgericht ⟨2026, 1, 5⟩ false = some [] := by decide

/-- Wiederholung, Fragerecht, Ergänzung, Gehör: je Ausgang; Grenztag 1. Juli 2005. -/
theorem heimaufg_rekursverfahren_beispiele :
    verhandlungWiederholen .ja = .nichtErforderlich ∧ verhandlungWiederholen .nein = .nichtGeregelt ∧ verhandlungWiederholen .offen = .offen ∧
    nochmaligesFragerecht .ja .nein = .nichtErforderlich ∧ nochmaligesFragerecht .ja .ja = .kommtInBetracht ∧
    nochmaligesFragerecht .nein .nein = .nichtGeregelt ∧ nochmaligesFragerecht .nein .ja = .nichtGeregelt ∧
    nochmaligesFragerecht .ja .offen = .offen ∧ nochmaligesFragerecht .offen .nein = .offen ∧
    verfahrensergaenzung ⟨2005, 6, 30⟩ .ja = none ∧ verfahrensergaenzung ⟨2005, 7, 1⟩ .ja = some .selbstVornehmen ∧
    verfahrensergaenzung ⟨2026, 3, 2⟩ .nein = some .nichtGeboten ∧ verfahrensergaenzung ⟨2026, 3, 2⟩ .offen = some .offen ∧
    gehoerGewahrt 10 9 .ja = .nein ∧ gehoerGewahrt 10 10 .ja = .ja ∧ gehoerGewahrt 10 20 .offen = .offen ∧ gehoerGewahrt 10 20 .nein = .nein ∧
    videoImRekurs ⟨2023, 7, 13⟩ ⟨.ja, .ja, .ja, .ja⟩ = none ∧ videoImRekurs ⟨2023, 7, 14⟩ ⟨.ja, .ja, .ja, .ja⟩ = some .besteht := by decide

/-- Revisionsrekurs: Beantwortung nur gegen Rechtsmittel der Leitung; Vorfassung und § 19a ohne Antwort; die Leitung ist gegen „zulässig“ nicht beschwert. -/
theorem heimaufg_revisionsrekurs_beispiele :
    revisionsrekursBeantwortung ⟨2026, 2, 3⟩ false .bewohner (tagNr 2027 2 11) = some (.bis (tagNr 2027 2 18)) ∧
    revisionsrekursBeantwortung ⟨2026, 2, 3⟩ false .leiter (tagNr 2027 2 11) = some .keinRecht ∧
    revisionsrekursBeantwortung ⟨2026, 2, 3⟩ true .bewohner (tagNr 2027 2 11) = none ∧
    revisionsrekursBeantwortung ⟨2010, 6, 30⟩ false .bewohner (tagNr 2027 2 11) = none ∧
    leiterBeschwer .zulaessig = .keine ∧ leiterBeschwer .unzulaessig = .nachAllgemeinenRegeln := by decide

end AustrianLawLean.HeimAufG.Rechtsmittel
