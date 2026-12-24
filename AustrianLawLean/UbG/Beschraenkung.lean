import AustrianLawLean.UbG.Voraussetzungen

/-!
# Beschränkung der Bewegungsfreiheit während der Unterbringung (§ 33 UbG, § 2 Abs 3 Z 12 UbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unterbringungsgesetz (UbG, Gesetzesnummer 10002936): § 33 (`NOR40245870`), § 2 (`NOR40245841`). Beide lauten auch in der Fassung vom
1. Jänner 2030 gleich (`--datum 2030-01-01`); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 33 Abs 1 UbG:** „Beschränkungen des Patienten in seiner Bewegungsfreiheit sind nach Art, Umfang und Dauer nur insoweit zulässig, als sie im Einzelfall zur Abwehr einer Gefahr im Sinn des § 3 Z 1 sowie zur
  medizinischen Behandlung oder Betreuung unerlässlich sind und zu ihrem Zweck nicht außer Verhältnis stehen.“
* **§ 33 Abs 2 UbG:** „Im Allgemeinen darf die Bewegungsfreiheit des Patienten nur auf mehrere Räume oder auf bestimmte räumliche Bereiche beschränkt werden.“
* **§ 33 Abs 3 UbG:** „Beschränkungen der Bewegungsfreiheit auf einen Raum oder innerhalb eines Raumes sind vom behandelnden Arzt jeweils besonders anzuordnen, in der Krankengeschichte unter Angabe des Grundes zu
  dokumentieren und unverzüglich dem Vertreter des Patienten mitzuteilen. Auf Verlangen des Patienten, seines Vertreters oder des Abteilungsleiters hat das Gericht über die Zulässigkeit einer solchen Beschränkung
  unverzüglich zu entscheiden.“
* **§ 2 Abs 3 Z 12 UbG:** „Vertreter: Patientenanwalt, gewählter Vertreter und gesetzlicher Vertreter;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UbG §3" --gericht Justiz --text` (die ersten zehn Rechtssätze, davon sind die folgenden zu § 33 einschlägig) und `"HeimAufG §4"` (5 Treffer).
* **OGH RS0105728** (ECLI:AT:OGH0002:1996:RS0105728): »Wenngleich der allgemeine Bewegungsspielraum nach § 33 Abs 2 UbG in Anwendung der Kriterien des § 33 Abs 1 UbG individuell festzulegen ist, unterliegen lediglich weitergehende
  Beschränkungen im Sinne des § 33 Abs 3 UbG einer gerichtlichen Überprüfung.«
* **OGH RS0105729** (ECLI:AT:OGH0002:1996:RS0105729): »Die allgemeinen Bewegungsbeschränkungen des § 33 Abs 2 UbG (auf mehrere Räume oder auf bestimmte räumliche Bereiche) konstituieren den freiheitsentziehenden Charakter der Unterbringung, sie bedürfen daher - weil der Unterbringung begrifflich immanent - weder einer besonderen Anordnung noch unterliegen sie besonderen Zulässigkeitsbedingungen. Ihr Rechtstitel ist die Unterbringung selbst.« (Dort heißt es vorher: »Für die Beschränkung der Bewegungsfreiheit gelten die Prinzipien der Unerläßlichkeit und der Verhältnismäßigkeit.«) Das Modell folgt dem für die besondere Anordnung (`bereich_ohne_abs3_pflichten`); das Gebot der Unerlässlichkeit und Verhältnismäßigkeit gilt nach RS0105729 aber auch hier.
* **OGH RS0102782** (ECLI:AT:OGH0002:1996:RS0102782): Zur Fesselung einer Patientin an Händen und Füßen, um das Rauchen im Bett zu verhindern: Das Betreuungspersonal soll und muss sich »für eine weniger in die Freiheitsrechte und Bewegungsrechte eingreifende Abwehrmethode entscheiden«; dass »eine solche etwa mit der Personallage nicht leicht zu bewältigen wäre«, ändere daran nichts. Das Modell hat dafür den Parameter „unerlässlich“; die Wertung ist Sache des Gerichts.

## Befunde

* **Allgemeine Beschränkung ohne Formalien, Beschränkung auf einen Raum mit (`bereich_ohne_abs3_pflichten`, `raum_ohne_anordnung_nicht_zulaessig`):** Eine Beschränkung auf mehrere Räume oder bestimmte räumliche Bereiche ist, wenn sie unerlässlich und verhältnismäßig ist, ohne besondere Anordnung
  zulässig; eine Beschränkung auf einen Raum oder innerhalb eines Raumes (der Wortlaut nennt Fixierung nicht; sie ist eine Beschränkung innerhalb eines Raumes, Lesart) braucht die besondere Anordnung des behandelnden Arztes, die Dokumentation mit Grund und die unverzügliche Mitteilung an den Vertreter
  (das ist auch der Patientenanwalt, § 2 Abs 3 Z 12). Fehlt eine dieser Pflichten, ist sie nicht erfüllt (`Pruefung.pflichtNichtErfuellt`); ob die Beschränkung dann unzulässig ist, sagt § 33 nicht ausdrücklich.
* **Unerlässlichkeit geht vor (`unerlaesslichkeit_geht_vor`):** Ist die Beschränkung nicht unerlässlich, ist sie nicht zulässig, auch wenn sie ordnungsgemäß angeordnet, dokumentiert und mitgeteilt wurde.
* **Minderjährige (`minderjaehrig_bereich_nicht_gerechnet`):** § 40e nimmt alterstypische Maßnahmen, die nicht auf einen Raum oder innerhalb eines Raumes beschränken, aus den Beschränkungen aus; für sie gibt dieses Modul keine Antwort, `UbG.MinderjaehrigeBehandlung.bewegungsbeschraenkung` rechnet sie.
* **Gerichtliche Entscheidung nur bei Beschränkung auf einen Raum oder innerhalb eines Raumes (`gerichtskontrolle_nur_im_raum`):** Nur für diese weitergehenden Beschränkungen hat das Gericht auf Verlangen des Patienten, seines Vertreters oder des Abteilungsleiters unverzüglich zu entscheiden (§ 33 Abs 3 Satz 2, RS0105728).

**Annahmen und Lesarten:** Die Voraussetzungen („unerlässlich“, „nicht außer Verhältnis“, Anordnung, Dokumentation, Mitteilung) sind Parameter, jeweils Ja oder Nein: ob eine Beschränkung unerlässlich oder verhältnismäßig ist, beurteilt der Arzt und im Streit das Gericht (RS0102782). Das Modell prüft Unerlässlichkeit vor
Verhältnismäßigkeit vor den Pflichten des Abs 3; die Reihenfolge ist keine Rechtsfolge. Fixierung ist als Beschränkung innerhalb eines Raumes aufgenommen (`Umfang.imRaum`); das nennt der Wortlaut nicht, es folgt aus dem Begriff.

## Nicht modelliert

* Minderjährige bei alterstypischen Maßnahmen (§ 40e), die Dauer („Art, Umfang und Dauer“, Abs 1), Einschränkung der Kontakte zur Außenwelt (§ 34), Beschränkung sonstiger Rechte (§ 34a), die medizinische Behandlung und die Einwilligung (§§ 35 bis 37a), das Verfahren des Gerichts (§ 38: Tagsatzung an Ort und Stelle, Rekurs) und die nachträgliche Überprüfung (§ 38a).
* Bewegungsbeschränkung durch Sicherheitsdienste (OGH RS0129749, zu § 33 und HeimAufG § 5 Abs 1), die Rechtsfolge einer Verletzung der Pflichten des Abs 3, Schadenersatz und Amtshaftung (`AHG.Haftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33, § 2 Abs 3 Z 12 UbG (Beschränkung der Bewegungsfreiheit, Gerichtskontrolle), OGH RS0075790, RS0075954 | `unerlaesslichkeit_geht_vor`, `bereich_ohne_abs3_pflichten`, `raum_ohne_anordnung_nicht_zulaessig`, `raum_zulaessig_iff`, `minderjaehrig_bereich_nicht_gerechnet`, `gerichtskontrolle_nur_im_raum`

namespace AustrianLawLean.UbG.Beschraenkung

/-- Wie weit die Beschränkung der Bewegungsfreiheit reicht. -/
inductive Umfang where
  /-- Beschränkung auf mehrere Räume oder auf bestimmte räumliche Bereiche (Abs 2): im Allgemeinen. -/
  | mehrereRaeume
  /-- Beschränkung auf einen Raum (Abs 3). -/
  | einRaum
  /-- Beschränkung innerhalb eines Raumes (Abs 3), etwa Fixierung am Bett (Lesart). -/
  | imRaum
  deriving DecidableEq, Repr

/-- Eine Beschränkung der Bewegungsfreiheit eines untergebrachten Patienten. Alle Wertungen sind Parameter, die Felder haben keine Voreinstellung. -/
structure Beschraenkung where
  /-- Wie weit sie reicht. -/
  umfang : Umfang
  /-- Sie ist im Einzelfall zur Abwehr einer Gefahr im Sinn des § 3 Z 1 sowie zur medizinischen Behandlung oder Betreuung unerlässlich (Abs 1). -/
  unerlaesslich : Bool
  /-- Sie steht zu ihrem Zweck nicht außer Verhältnis (Abs 1). -/
  verhaeltnismaessig : Bool
  /-- Der behandelnde Arzt hat sie besonders angeordnet (Abs 3 Satz 1). -/
  aerztlichAngeordnet : Bool
  /-- Sie ist in der Krankengeschichte unter Angabe des Grundes dokumentiert (Abs 3 Satz 1). -/
  begruendetDokumentiert : Bool
  /-- Sie ist dem Vertreter des Patienten unverzüglich mitgeteilt worden (Abs 3 Satz 1; Vertreter sind der Patientenanwalt, der gewählte und der gesetzliche Vertreter, § 2 Abs 3 Z 12). -/
  vertreterVerstaendigt : Bool
  /-- Die Person ist volljährig (§ 40e: bei Minderjährigen sind alterstypische Maßnahmen außerhalb eines Raumes keine Beschränkung). -/
  volljaehrig : Bool
  deriving DecidableEq, Repr

/-- Die Pflichten des Abs 3 bei einer Beschränkung auf einen Raum oder innerhalb eines Raumes. -/
inductive Pflicht where
  /-- Besondere Anordnung durch den behandelnden Arzt. -/
  | anordnung
  /-- Dokumentation in der Krankengeschichte mit Grund. -/
  | dokumentation
  /-- Unverzügliche Mitteilung an den Vertreter. -/
  | mitteilung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Beschränkung. -/
inductive Pruefung where
  /-- Die Voraussetzungen des Abs 1 liegen vor und die Pflichten des Abs 3 sind, soweit sie gelten, erfüllt. -/
  | zulaessig
  /-- Abs 1: nicht unerlässlich. -/
  | nichtUnerlaesslich
  /-- Abs 1: außer Verhältnis zum Zweck. -/
  | ausserVerhaeltnis
  /-- Abs 3: Eine Pflicht ist nicht erfüllt. Ob die Beschränkung deshalb unzulässig ist, sagt der Paragraph nicht ausdrücklich. -/
  | pflichtNichtErfuellt (pflicht : Pflicht)
  /-- Minderjährige, Beschränkung auf mehrere Räume oder Bereiche: § 40e, hier nicht gerechnet. -/
  | paragraf40ff
  deriving DecidableEq, Repr

/-- Ob die Pflichten des Abs 3 gelten: nur bei einer Beschränkung auf einen Raum oder innerhalb eines Raumes. -/
def abs3Gilt : Umfang → Bool
  | .mehrereRaeume => false
  | .einRaum => true
  | .imRaum => true

/-- § 33 Abs 1 bis 3 UbG: Prüfung einer Beschränkung. Bei Minderjährigen nimmt § 40e alterstypische Maßnahmen aus, die nicht auf einen Raum
    oder innerhalb eines Raumes beschränken; ob eine Maßnahme alterstypisch ist, wird nicht gerechnet. -/
def pruefe (b : Beschraenkung) : Pruefung :=
  if b.volljaehrig = false ∧ abs3Gilt b.umfang = false then .paragraf40ff
  else if b.unerlaesslich = false then .nichtUnerlaesslich
  else if b.verhaeltnismaessig = false then .ausserVerhaeltnis
  else if abs3Gilt b.umfang = true then
    if b.aerztlichAngeordnet = false then .pflichtNichtErfuellt .anordnung
    else if b.begruendetDokumentiert = false then .pflichtNichtErfuellt .dokumentation
    else if b.vertreterVerstaendigt = false then .pflichtNichtErfuellt .mitteilung
    else .zulaessig
  else .zulaessig

/-- § 33 Abs 1: Ist die Beschränkung einer volljährigen Person nicht unerlässlich, ist sie nie zulässig, auch bei Anordnung, Dokumentation und
    Mitteilung (ausgewiesen: entfaltet `pruefe`). -/
theorem unerlaesslichkeit_geht_vor (b : Beschraenkung) (h : b.unerlaesslich = false) (hv : b.volljaehrig = true) :
    pruefe b = .nichtUnerlaesslich := by
  simp [pruefe, h, hv]

/-- § 33 Abs 2 mit OGH RS0105729: Eine unerlässliche und verhältnismäßige Beschränkung auf mehrere Räume oder bestimmte Bereiche ist zulässig, gleichgültig, ob angeordnet, dokumentiert und mitgeteilt wurde (ausgewiesen: entfaltet `pruefe`). -/
theorem bereich_ohne_abs3_pflichten (a d m : Bool) :
    pruefe ⟨.mehrereRaeume, true, true, a, d, m, true⟩ = .zulaessig := by
  simp [pruefe, abs3Gilt]

/-- § 33 Abs 3: Eine unerlässliche und verhältnismäßige Beschränkung auf einen Raum oder innerhalb eines Raumes ohne ärztliche Anordnung hat die Pflicht zur Anordnung nicht erfüllt (ausgewiesen: entfaltet `pruefe`). -/
theorem raum_ohne_anordnung_nicht_zulaessig (u : Umfang) (hu : u ≠ .mehrereRaeume) (d m v : Bool) :
    pruefe ⟨u, true, true, false, d, m, v⟩ = .pflichtNichtErfuellt .anordnung := by
  cases u <;> cases v <;> simp_all [pruefe, abs3Gilt]

/-- § 33 Abs 3: Eine Beschränkung auf einen Raum oder innerhalb eines Raumes ist genau dann zulässig, wenn sie unerlässlich und verhältnismäßig ist und angeordnet, dokumentiert und mitgeteilt wurde (ausgewiesen: entfaltet `pruefe`). -/
theorem raum_zulaessig_iff (u : Umfang) (hu : u ≠ .mehrereRaeume) (un v a d m j : Bool) :
    pruefe ⟨u, un, v, a, d, m, j⟩ = .zulaessig ↔ un = true ∧ v = true ∧ a = true ∧ d = true ∧ m = true := by
  cases u <;> cases un <;> cases v <;> cases a <;> cases d <;> cases m <;> cases j <;> simp_all [pruefe, abs3Gilt]

/-- § 40e: Bei Minderjährigen gibt das Modell für die Beschränkung auf mehrere Räume oder Bereiche keine Antwort; für Räume gilt § 33 wie bei
    Volljährigen. -/
theorem minderjaehrig_bereich_nicht_gerechnet (un v a d m : Bool) :
    pruefe ⟨.mehrereRaeume, un, v, a, d, m, false⟩ = .paragraf40ff ∧
    pruefe ⟨.imRaum, un, v, a, d, m, false⟩ = pruefe ⟨.imRaum, un, v, a, d, m, true⟩ ∧
    pruefe ⟨.einRaum, un, v, a, d, m, false⟩ = pruefe ⟨.einRaum, un, v, a, d, m, true⟩ := by
  refine ⟨rfl, ?_, ?_⟩ <;> simp [pruefe, abs3Gilt]

/-- Ob das Gericht auf Verlangen unverzüglich über die Zulässigkeit zu entscheiden hat. -/
inductive Gerichtskontrolle where
  /-- Auf Verlangen des Patienten, seines Vertreters oder des Abteilungsleiters unverzüglich (§ 33 Abs 3 Satz 2). -/
  | aufVerlangenUnverzueglich
  /-- Keine eigene Überprüfung nach § 33 Abs 3; der Bewegungsspielraum ist Teil der Unterbringung (OGH RS0105728, RS0105729). -/
  | keineEigeneUeberpruefung
  deriving DecidableEq, Repr

/-- § 33 Abs 3 Satz 2 mit OGH RS0105728: die gerichtliche Überprüfung nach dem Umfang der Beschränkung. -/
def gerichtskontrolle : Umfang → Gerichtskontrolle
  | .mehrereRaeume => .keineEigeneUeberpruefung
  | .einRaum => .aufVerlangenUnverzueglich
  | .imRaum => .aufVerlangenUnverzueglich

/-- Die Pflichten des Abs 3 und die gerichtliche Überprüfung gelten für genau dieselben Beschränkungen (ausgewiesen: entfaltet `gerichtskontrolle` und `abs3Gilt`). -/
theorem gerichtskontrolle_nur_im_raum (u : Umfang) :
    gerichtskontrolle u = .aufVerlangenUnverzueglich ↔ abs3Gilt u = true := by
  cases u <;> simp [gerichtskontrolle, abs3Gilt]

/-! ## Beispiele (jeder Ausgang) -/

/-- Alle Ausgänge von § 33: zulässig (Bereich ohne Formalien, Raum mit allen Pflichten), nicht unerlässlich, außer Verhältnis, jede Pflicht
    fehlt, und die Grenze bei Minderjährigen. -/
theorem pruefe_beispiele :
    pruefe ⟨.mehrereRaeume, true, true, false, false, false, true⟩ = .zulaessig ∧
    pruefe ⟨.imRaum, true, true, true, true, true, true⟩ = .zulaessig ∧
    pruefe ⟨.einRaum, false, true, true, true, true, true⟩ = .nichtUnerlaesslich ∧
    pruefe ⟨.einRaum, true, false, true, true, true, true⟩ = .ausserVerhaeltnis ∧
    pruefe ⟨.imRaum, true, true, false, true, true, true⟩ = .pflichtNichtErfuellt .anordnung ∧
    pruefe ⟨.imRaum, true, true, true, false, true, true⟩ = .pflichtNichtErfuellt .dokumentation ∧
    pruefe ⟨.imRaum, true, true, true, true, false, true⟩ = .pflichtNichtErfuellt .mitteilung ∧
    pruefe ⟨.mehrereRaeume, true, true, true, true, true, false⟩ = .paragraf40ff ∧
    pruefe ⟨.imRaum, true, true, true, true, true, false⟩ = .zulaessig := by
  decide

/-- Beide Ausgänge der gerichtlichen Überprüfung. -/
theorem gerichtskontrolle_beispiele :
    gerichtskontrolle .mehrereRaeume = .keineEigeneUeberpruefung ∧ gerichtskontrolle .imRaum = .aufVerlangenUnverzueglich := by
  decide

end AustrianLawLean.UbG.Beschraenkung
