import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Beschwerdefrist und aufschiebende Wirkung (§§ 16, 18 BFA-VG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. BFA-Verfahrensgesetz (BFA-VG) § 16 (`NOR40278188`) und § 18 (`NOR40278189`); Verwaltungsgerichtsverfahrensgesetz (VwGVG)
§ 7 (`NOR40235305`). Eine Abfrage mit `--datum 2030-01-01` liefert für §§ 16 und 18 BFA-VG dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen stammen
aus dem Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026).

Zitate:
* **§ 16 Abs 1 BFA-VG:** „Abweichend von § 7 Abs. 4 des Verwaltungsgerichtsverfahrensgesetzes (VwGVG), BGBl. I Nr. 33/2013, beträgt die Frist zur Erhebung einer Beschwerde gegen einen Bescheid des Bundesamtes in den Fällen des Art. 67 Abs. 7 lit. a der
  Verfahrensverordnung zehn Tage; dies gilt auch für eine Beschwerde gegen die mit dem Bescheid allenfalls verbundenen Spruchpunkte.“
* **§ 16 Abs 2 BFA-VG:** „Die Frist zur Erhebung einer Beschwerde gegen 1. einen Bescheid, mit dem ein Antrag auf internationalen Schutz, zu dessen Prüfung Österreich nicht zuständig ist, gemäß § 5 Abs. 1 Z 1 AsylG 2005 oder wegen entschiedener
  Sache gemäß § 68 AVG zurückgewiesen wird, 2. einen Bescheid über den Entzug der Flüchtlingseigenschaft in den Fällen des § 7 Abs. 1 AsylG 2005, 3. eine Überstellungsentscheidung gemäß Art. 42 der Asyl- und Migrationsmanagementverordnung (§ 5 Abs. 1 Z 2 AsylG 2005) und 4. die mit diesen Entscheidungen
  allenfalls verbundenen Spruchpunkte beträgt abweichend von § 7 Abs. 4 VwGVG zwei Wochen, wenn die Entscheidung in den Fällen der Z 1 und 2 jeweils mit einer aufenthaltsbeendenden Maßnahme verbunden ist. Z 1 gilt auch, wenn von der Verbindung mit einer aufenthaltsbeendenden Maßnahme auf Grund
  des § 59 Abs. 3 FPG abgesehen wurde. Kürzere Beschwerdefristen gemäß Abs. 1 bleiben unberührt.“
* **§ 7 Abs 4 Satz 1 VwGVG:** „Die Frist zur Erhebung einer Beschwerde gegen den Bescheid einer Behörde gemäß Art. 130 Abs. 1 Z 1 B-VG oder wegen Rechtswidrigkeit des Verhaltens einer Behörde in Vollziehung der Gesetze gemäß Art. 130 Abs. 2 Z 1 B-VG beträgt vier Wochen.“
* **§ 18 Abs 1 Satz 1 BFA-VG:** „Eine Beschwerde gegen eine Entscheidung des Bundesamtes hat in den Fällen, in denen der Beschwerdeführer nicht zum Verbleib berechtigt ist (Art. 68 Abs. 3 der Verfahrensverordnung), keine aufschiebende Wirkung.“
* **§ 18 Abs 2 Satz 3 BFA-VG:** „Das Bundesverwaltungsgericht hat über den Antrag auf Verbleib binnen zehn Tagen ab Einlangen mit Beschluss zu entscheiden.“
* **§ 18 Abs 4 BFA-VG:** „Die aufschiebende Wirkung einer Beschwerde gegen eine nicht unter Abs. 1 fallende Rückkehrentscheidung ist vom Bundesamt abzuerkennen, wenn 1. die sofortige Ausreise des Drittstaatsangehörigen im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich ist,
  2. der Drittstaatsangehörige einem Einreiseverbot zuwider in das Bundesgebiet zurückgekehrt ist oder 3. Fluchtgefahr besteht.“
* **§ 18 Abs 5 BFA-VG:** „Bei EWR-Bürgern, Schweizer Bürgern und begünstigten Drittstaatsangehörigen kann die aufschiebende Wirkung einer Beschwerde gegen ein Aufenthaltsverbot aberkannt werden, wenn deren sofortige Ausreise oder die sofortige Durchsetzbarkeit im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich ist.“
* **§ 18 Abs 6 BFA-VG:** „Der Beschwerde gegen eine Ausweisung gemäß § 66 FPG darf die aufschiebende Wirkung nicht aberkannt werden.“
* **§ 18 Abs 7 BFA-VG:** „Der Beschwerde gegen eine Aberkennungsentscheidung gemäß Abs. 4 oder 5 ist trotz Vorliegens einer dafür maßgeblichen Voraussetzung stattzugeben, wenn anzunehmen ist, dass die Abschiebung gegen § 50 Abs. 1 oder 2 FPG oder Art. 8 EMRK verstoßen würde. Mit der Abschiebung ist bis zum Ablauf der Beschwerdefrist, wird gegen die
  Aberkennungsentscheidung rechtzeitig Beschwerde erhoben, bis zur Entscheidung des Bundesverwaltungsgerichtes über die Beschwerde zuzuwarten. Das Bundesverwaltungsgericht hat über eine solche Beschwerde binnen zehn Tagen zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BFA-VG 2014 §18" --gericht Vwgh --text` (die ersten zehn Rechtssätze). Die Rechtssätze dazu (etwa Ra 2025/20/0578, Ro 2025/20/0003) betreffen die Fassung vor dem 12. Juni 2026, in der die Aberkennung des Abs 1 im Ermessen lag und die Absätze anders gezählt waren;
sie sind auf die geltende Fassung nicht ohne Weiteres übertragbar und werden hier nicht als Rechtssätze zur geltenden Fassung verwendet. Zu §§ 16 und 18 BFA-VG in der Fassung des Migrationspakt-Anpassungsgesetzes wurde keine Rechtsprechungsstelle gefunden.

## Modellannahmen (Lesart)

* **Fristrechnung nach §§ 32, 33 AVG.** Fristen vor dem Verwaltungsgericht rechnet das Modell nach §§ 32 und 33 AVG (§ 17 VwGVG; die Anwendung auf die Beschwerdefrist ist Lesart, siehe den Dateikopf von `VwGVG.Beschwerde`): der Tag der Zustellung zählt nicht mit, Wochenenden und Feiertage verschieben das Ende (`Grundlagen.Fristende.werktagAvg`: Feiertage jedes Jahres nach § 7 Abs 2 ARG, dazu Karfreitag und 24. Dezember).
* **Die Fälle der Verfahrensverordnung sind Parameter.** Was „Fälle des Art. 67 Abs. 7 lit. a der Verfahrensverordnung“ (`Entscheidung.artikel67Abs7a`) sind, steht nicht im BFA-VG, und das Modell prüft die Verordnung nicht. Ebenso ob der Beschwerdeführer zum Verbleib berechtigt ist (`Lage.keinRechtAufVerbleib`).
* Mit dem Bescheid verbundene Spruchpunkte (Abs 2 Z 4, Abs 1 letzter Halbsatz) teilen die Frist der Entscheidung, mit der sie verbunden sind; sie sind keine eigene Fallgruppe. Eine Rückkehrentscheidung allein (ohne Zusammenhang mit Antrag auf internationalen Schutz) hat die Frist des VwGVG: vier Wochen.
* **Aberkennung:** Abs 4 sagt „ist … abzuerkennen“ (keine Ermessensübung), Abs 5 „kann … aberkannt werden“. Das Modell unterscheidet `abzuerkennen` und `aberkennbar`. Ob die Aberkennung tatsächlich ausgesprochen wurde, ist ein weiterer Schritt (Abs 7 setzt ihn voraus), und das Modell setzt ihn nicht voraus: `wirkungNachBVwG` fragt nach der Wirkung, wenn die Beschwerde gegen eine Aberkennung stattgegeben wird.

## Befunde

* **Zehn Tage, zwei Wochen, vier Wochen (`beschwerdefrist_beispiele`):** Je nach Entscheidung beträgt die Beschwerdefrist zehn Tage (Fälle des Art 67 Abs 7 lit a Verfahrensverordnung), zwei Wochen (unzulässiger Antrag oder Entzug der Flüchtlingseigenschaft jeweils mit aufenthaltsbeendender Maßnahme, Überstellungsentscheidung) oder vier Wochen; die kürzere Frist endet nie
  nach der längeren, wenn beide am selben Tag beginnen (`zehn_tage_nie_nach_vier_wochen`, `zwei_wochen_nie_nach_vier_wochen`).
* **Ein Antrag auf internationalen Schutz ohne aufenthaltsbeendende Maßnahme hat vier Wochen (`unzulaessiger_antrag_ohne_massnahme_vier_wochen`):** Die zwei Wochen gelten nur, wenn die Entscheidung mit einer aufenthaltsbeendenden Maßnahme verbunden ist (oder deren Verbindung nach § 59 Abs 3 FPG unterblieben ist).
* **Die Ausweisung eines EWR-Bürgers kann die aufschiebende Wirkung nie verlieren (`ausweisung_nie_aberkennbar`):** Abs 6; beim Aufenthaltsverbot nur bei erforderlicher sofortiger Ausreise (`aufenthaltsverbot_aberkennbar_nur_bei_sofortiger_ausreise`).
* **Die Beschwerde gegen eine Rückkehrentscheidung hat die aufschiebende Wirkung, solange kein Aberkennungsgrund vorliegt (`rueckkehr_ohne_grund_hat_wirkung`).** Mit Grund ist sie abzuerkennen (`abzuerkennen_nur_bei_grund`); das Bundesverwaltungsgericht gibt der Beschwerde dagegen statt, wenn die Abschiebung gegen § 50 Abs 1 oder 2 FPG oder Art 8 EMRK verstieße (`abs7_stellt_wirkung_her`).

## Nicht modelliert

* Der Inhalt der Verfahrensverordnung und der Asyl- und Migrationsmanagementverordnung (Art 67, 68), der Antrag auf Verbleib im Einzelnen (Abs 2), der Antrag auf Aussetzung der Überstellung (Abs 3), die Wartepflicht und das Vorbringen neuer Tatsachen (§ 20), Fristverlängerung und Wiedereinsetzung (§ 33 VwGVG, siehe `VwGVG.Beschwerde`), die Folgen der Aberkennung für die
  Ausreisefrist (siehe `FPG.Ausreisefrist`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 18 BFA-VG, § 7 VwGVG (Beschwerdefrist, aufschiebende Wirkung) | `zehn_tage_nie_kuerzer`, `unzulaessiger_antrag_ohne_massnahme_vier_wochen`, `ausweisung_nie_aberkennbar`, `abzuerkennen_nur_bei_grund`, `abs7_stellt_wirkung_her`

namespace AustrianLawLean.BFAVG.Beschwerde

open AustrianLawLean.AVG.Fristen

/-- Die Entscheidung des Bundesamtes, gegen die Beschwerde erhoben wird, soweit § 16 BFA-VG nach ihr unterscheidet. -/
inductive Entscheidung where
  /-- Fälle des Art 67 Abs 7 lit a der Verfahrensverordnung (§ 16 Abs 1). -/
  | artikel67Abs7a
  /-- Zurückweisung eines Antrags auf internationalen Schutz nach § 5 Abs 1 Z 1 AsylG oder § 68 AVG (§ 16 Abs 2 Z 1); `verbunden`: mit einer aufenthaltsbeendenden Maßnahme verbunden oder deren Verbindung nach § 59 Abs 3 FPG unterblieben. -/
  | unzulaessigerAntrag (verbunden : Bool)
  /-- Entzug der Flüchtlingseigenschaft in den Fällen des § 7 Abs 1 AsylG (§ 16 Abs 2 Z 2); `verbunden`: mit einer aufenthaltsbeendenden Maßnahme verbunden. -/
  | entzugFluechtlingseigenschaft (verbunden : Bool)
  /-- Überstellungsentscheidung nach Art 42 der Asyl- und Migrationsmanagementverordnung (§ 16 Abs 2 Z 3). -/
  | ueberstellungsentscheidung
  /-- Jeder andere Bescheid des Bundesamtes (etwa eine Rückkehrentscheidung nach § 52 FPG ohne Zusammenhang mit einem Antrag auf internationalen Schutz): Frist des VwGVG. -/
  | sonstigerBescheid
  deriving DecidableEq, Repr

/-- Die Länge einer Beschwerdefrist: nach Tagen (Abs 1) oder nach Wochen (Abs 2 und VwGVG). -/
inductive Dauer where
  | tage (n : Nat)
  | wochen (n : Nat)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2 BFA-VG, § 7 Abs 4 VwGVG: zehn Tage, zwei Wochen oder (sonst) vier Wochen. Die vier Wochen kommen aus `VwGVG.Beschwerde.beschwerdefristWochen`. -/
def beschwerdefrist : Entscheidung → Dauer
  | .artikel67Abs7a => .tage 10
  | .unzulaessigerAntrag v => if v then .wochen 2 else .wochen (VwGVG.Beschwerde.beschwerdefristWochen .bescheid)
  | .entzugFluechtlingseigenschaft v => if v then .wochen 2 else .wochen (VwGVG.Beschwerde.beschwerdefristWochen .bescheid)
  | .ueberstellungsentscheidung => .wochen 2
  | .sonstigerBescheid => .wochen (VwGVG.Beschwerde.beschwerdefristWochen .bescheid)

/-- Das Ende der Frist, wenn der Bescheid am Tag `zustellung` zugestellt wurde (§ 32 AVG: der Zustelltag zählt nicht mit; § 33 Abs 2 AVG: Verschiebung auf einen Werktag, `Grundlagen.Fristende.werktagAvg`, für jedes Jahr). -/
def fristende (d : Dauer) (zustellung : Tag) : Tag :=
  match d with
  | .tage n => AustrianLawLean.Grundlagen.Fristende.werktagAvg (zustellung + n)
  | .wochen n => AustrianLawLean.Grundlagen.Fristende.werktagAvg (zustellung + 7 * n)

/-- Die Beschwerde ist rechtzeitig, wenn sie spätestens am Endtag dem Zustelldienst übergeben wurde (§ 33 Abs 3 AVG, `AVG.Fristen.rechtzeitigMitPostlauf`). -/
def rechtzeitig (e : Entscheidung) (zustellung uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (fristende (beschwerdefrist e) zustellung) uebergabe

/-- § 18 Abs 2 Satz 3 und Abs 7 Satz 3: Das Bundesverwaltungsgericht entscheidet binnen zehn Tagen ab Einlangen; Fristende nach §§ 32, 33 AVG (Lesart wie oben). -/
def entscheidungSpaetestens (einlangen : Tag) : Tag := fristende (.tage 10) einlangen

/-- Die kürzere Frist endet nie nach der längeren: zehn Tage enden nie nach vier Wochen (beide ab demselben Zustelltag). -/
theorem zehn_tage_nie_nach_vier_wochen (z : Tag) : fristende (.tage 10) z ≤ fristende (.wochen 4) z := by
  show AustrianLawLean.Grundlagen.Fristende.werktagAvg (z + 10) ≤ AustrianLawLean.Grundlagen.Fristende.werktagAvg (z + 7 * 4)
  exact AustrianLawLean.Grundlagen.Fristende.werktagAvg_mono _ _ (Nat.add_le_add_left (by decide) z)

/-- Zwei Wochen enden nie nach vier Wochen. -/
theorem zwei_wochen_nie_nach_vier_wochen (z : Tag) : fristende (.wochen 2) z ≤ fristende (.wochen 4) z := by
  show AustrianLawLean.Grundlagen.Fristende.werktagAvg (z + 7 * 2) ≤ AustrianLawLean.Grundlagen.Fristende.werktagAvg (z + 7 * 4)
  exact AustrianLawLean.Grundlagen.Fristende.werktagAvg_mono _ _ (Nat.add_le_add_left (by decide) z)

/-- Ohne Verbindung mit einer aufenthaltsbeendenden Maßnahme gilt für einen unzulässigen Antrag und für den Entzug der Flüchtlingseigenschaft die Frist des VwGVG: vier Wochen. -/
theorem unzulaessiger_antrag_ohne_massnahme_vier_wochen :
    beschwerdefrist (.unzulaessigerAntrag false) = .wochen 4 ∧
    beschwerdefrist (.entzugFluechtlingseigenschaft false) = .wochen 4 := by
  decide

/-- Eine Beschwerde, die binnen zehn Tagen ab Zustellung eingebracht wird, ist in keinem Fall zu spät: Die Frist ist nie kürzer als zehn Tage nach dem Zustelltag. -/
theorem zehn_tage_nie_kuerzer (z : Tag) : z + 10 ≤ fristende (.tage 10) z :=
  AustrianLawLean.Grundlagen.Fristende.werktagAvg_nie_frueher _

/-- Beispiele: Zustellung Montag, 21. Dezember 2026: zehn Tage bis Donnerstag, 31. Dezember 2026; Zustellung Dienstag, 22. Dezember: zehn Tage bis Freitag, 1. Jänner 2027 (Feiertag), also Montag, 4. Jänner 2027;
    Zustellung Mittwoch, 16. Dezember 2026: zwei Wochen bis Mittwoch, 30. Dezember, vier Wochen bis Mittwoch, 13. Jänner 2027; Entscheidungsfrist des Gerichts nach Einlangen am Montag, 4. Jänner 2027: Donnerstag, 14. Jänner. -/
theorem beschwerdefrist_beispiele :
    beschwerdefrist .artikel67Abs7a = .tage 10 ∧
    beschwerdefrist (.unzulaessigerAntrag true) = .wochen 2 ∧
    beschwerdefrist .ueberstellungsentscheidung = .wochen 2 ∧
    beschwerdefrist .sonstigerBescheid = .wochen 4 ∧
    fristende (beschwerdefrist .artikel67Abs7a) (tagNr 2026 12 21) = tagNr 2026 12 31 ∧
    fristende (beschwerdefrist .artikel67Abs7a) (tagNr 2026 12 22) = tagNr 2027 1 4 ∧
    fristende (beschwerdefrist (.unzulaessigerAntrag true)) (tagNr 2026 12 16) = tagNr 2026 12 30 ∧
    fristende (beschwerdefrist .sonstigerBescheid) (tagNr 2026 12 16) = tagNr 2027 1 13 ∧
    entscheidungSpaetestens (tagNr 2027 1 4) = tagNr 2027 1 14 ∧
    rechtzeitig .sonstigerBescheid (tagNr 2026 12 16) (tagNr 2027 1 13) = true ∧
    rechtzeitig .sonstigerBescheid (tagNr 2026 12 16) (tagNr 2027 1 14) = false := by
  decide

/-! ## Aufschiebende Wirkung (§ 18 BFA-VG) -/

/-- Die Maßnahme, gegen die sich die Beschwerde richtet. -/
inductive Massnahme where
  /-- Rückkehrentscheidung gegen einen Drittstaatsangehörigen (§ 52 FPG). -/
  | rueckkehrentscheidung
  /-- Aufenthaltsverbot gegen EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige (§ 67 FPG, Abs 5). -/
  | aufenthaltsverbotEWR
  /-- Ausweisung nach § 66 FPG (Abs 6). -/
  | ausweisungEWR
  deriving DecidableEq, Repr

/-- Der Sachverhalt für die aufschiebende Wirkung. Die Wertungen sind Parameter. -/
structure Lage where
  massnahme : Massnahme
  /-- Abs 1: Der Beschwerdeführer ist nicht zum Verbleib berechtigt (Art 68 Abs 3 der Verfahrensverordnung); nur bei Entscheidungen im Zusammenhang mit einem Antrag auf internationalen Schutz. -/
  keinRechtAufVerbleib : Bool
  /-- Abs 4 Z 1: Die sofortige Ausreise ist im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich. -/
  oeffentlicheOrdnung : Bool
  /-- Abs 4 Z 2: Der Drittstaatsangehörige ist einem Einreiseverbot zuwider zurückgekehrt. -/
  einreiseverbotMissachtet : Bool
  /-- Abs 4 Z 3: Fluchtgefahr. -/
  fluchtgefahr : Bool
  /-- Abs 5: Die sofortige Ausreise oder sofortige Durchsetzbarkeit ist im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich. -/
  sofortigeAusreise : Bool
  deriving DecidableEq, Repr

/-- Die Wirkung der Beschwerde, wie das Gesetz sie ordnet. Nichts davon heißt „Abschiebung zulässig“. -/
inductive Wirkung where
  /-- Abs 1: Die Beschwerde hat keine aufschiebende Wirkung kraft Gesetzes (der Antrag auf Verbleib bleibt möglich). -/
  | keineKraftGesetz
  /-- Abs 4: Die aufschiebende Wirkung ist vom Bundesamt abzuerkennen. -/
  | abzuerkennen
  /-- Abs 5: Die aufschiebende Wirkung kann aberkannt werden. -/
  | aberkennbar
  /-- Kein Aberkennungsgrund: Die Beschwerde hat die aufschiebende Wirkung (§ 13 Abs 1 VwGVG; Aussage nur für diesen Fall). -/
  | hatWirkung
  /-- Abs 6: Die aufschiebende Wirkung darf nicht aberkannt werden. -/
  | hatWirkungUnaberkennbar
  deriving DecidableEq, Repr

/-- § 18 Abs 1, 4, 5, 6: die Wirkung je Maßnahme. -/
def wirkung (l : Lage) : Wirkung :=
  match l.massnahme with
  | .ausweisungEWR => .hatWirkungUnaberkennbar
  | .aufenthaltsverbotEWR => if l.sofortigeAusreise then .aberkennbar else .hatWirkung
  | .rueckkehrentscheidung =>
    if l.keinRechtAufVerbleib then .keineKraftGesetz
    else if l.oeffentlicheOrdnung || l.einreiseverbotMissachtet || l.fluchtgefahr then .abzuerkennen
    else .hatWirkung

/-- § 18 Abs 7 Satz 1: Gegen eine Aberkennungsentscheidung ist der Beschwerde stattzugeben, wenn anzunehmen ist, dass die Abschiebung gegen § 50 Abs 1 oder 2 FPG oder Art 8 EMRK verstoßen würde: Die Wirkung ist dann wieder die einer Beschwerde ohne Aberkennung. -/
def wirkungNachBVwG (w : Wirkung) (abschiebungVerletztRechte : Bool) : Wirkung :=
  match w with
  | .abzuerkennen => if abschiebungVerletztRechte then .hatWirkung else .abzuerkennen
  | .aberkennbar => if abschiebungVerletztRechte then .hatWirkung else .aberkennbar
  | w => w

/-- Abs 6: Die Ausweisung nach § 66 FPG behält die aufschiebende Wirkung, was auch sonst vorliegt. -/
theorem ausweisung_nie_aberkennbar (l : Lage) (h : l.massnahme = .ausweisungEWR) : wirkung l = .hatWirkungUnaberkennbar := by
  simp [wirkung, h]

/-- Abs 5: Beim Aufenthaltsverbot kommt die Aberkennung nur bei erforderlicher sofortiger Ausreise in Betracht. -/
theorem aufenthaltsverbot_aberkennbar_nur_bei_sofortiger_ausreise (l : Lage) (h : l.massnahme = .aufenthaltsverbotEWR)
    (hw : wirkung l = .aberkennbar) : l.sofortigeAusreise = true := by
  cases hs : l.sofortigeAusreise <;> simp [wirkung, h, hs] at hw ⊢

/-- Abs 4: Ohne Verbleibsrecht-Fall und ohne einen der drei Gründe hat die Beschwerde gegen die Rückkehrentscheidung die aufschiebende Wirkung. -/
theorem rueckkehr_ohne_grund_hat_wirkung (l : Lage) (h : l.massnahme = .rueckkehrentscheidung) (h1 : l.keinRechtAufVerbleib = false)
    (h2 : l.oeffentlicheOrdnung = false) (h3 : l.einreiseverbotMissachtet = false) (h4 : l.fluchtgefahr = false) : wirkung l = .hatWirkung := by
  simp [wirkung, h, h1, h2, h3, h4]

/-- Abs 4: Die Aberkennung kommt nur bei einem der drei Gründe vor, und nur bei einer Rückkehrentscheidung. -/
theorem abzuerkennen_nur_bei_grund (l : Lage) (h : wirkung l = .abzuerkennen) :
    l.massnahme = .rueckkehrentscheidung ∧ (l.oeffentlicheOrdnung = true ∨ l.einreiseverbotMissachtet = true ∨ l.fluchtgefahr = true) := by
  obtain ⟨m, a, b, c, d, e⟩ := l
  cases m <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all [wirkung]

/-- Abs 7: Verstieße die Abschiebung gegen § 50 Abs 1 oder 2 FPG oder Art 8 EMRK, so hat die Beschwerde trotz Aberkennungsgrund die Wirkung ohne Aberkennung. -/
theorem abs7_stellt_wirkung_her (l : Lage) (h : wirkung l = .abzuerkennen ∨ wirkung l = .aberkennbar) :
    wirkungNachBVwG (wirkung l) true = .hatWirkung := by
  rcases h with h | h <;> simp [wirkungNachBVwG, h]

/-- Beispiele für alle Ausgänge von `wirkung`: Rückkehrentscheidung mit Verbleibsrecht-Mangel (keine Wirkung kraft Gesetzes), mit Fluchtgefahr (abzuerkennen), ohne Grund (hat Wirkung); Aufenthaltsverbot mit und ohne sofortige Ausreise; Ausweisung. -/
theorem wirkung_beispiele :
    wirkung ⟨.rueckkehrentscheidung, true, false, false, false, false⟩ = .keineKraftGesetz ∧
    wirkung ⟨.rueckkehrentscheidung, false, false, false, true, false⟩ = .abzuerkennen ∧
    wirkung ⟨.rueckkehrentscheidung, false, false, false, false, false⟩ = .hatWirkung ∧
    wirkung ⟨.aufenthaltsverbotEWR, false, false, false, false, true⟩ = .aberkennbar ∧
    wirkung ⟨.aufenthaltsverbotEWR, false, false, false, false, false⟩ = .hatWirkung ∧
    wirkung ⟨.ausweisungEWR, false, true, true, true, true⟩ = .hatWirkungUnaberkennbar ∧
    wirkungNachBVwG .abzuerkennen true = .hatWirkung ∧
    wirkungNachBVwG .abzuerkennen false = .abzuerkennen ∧
    wirkungNachBVwG .aberkennbar true = .hatWirkung ∧
    wirkungNachBVwG .keineKraftGesetz true = .keineKraftGesetz := by
  decide

/-- Auch nach 2027 zählen die Feiertage: Zustellung am 3. April 2028, vier Wochen; der 1. Mai 2028 ist ein Feiertag, das Ende ist der 2. Mai. -/
example : fristende (.wochen 4) (tagNr 2028 4 3) = tagNr 2028 5 2 := by decide

/-- Der 24. Dezember ist nach § 33 Abs 2 AVG frei, auch 2029: Zustellung am 14. Dezember 2029, zehn Tage, Ende am 27. Dezember. -/
example : fristende (.tage 10) (tagNr 2029 12 14) = tagNr 2029 12 27 := by decide

end AustrianLawLean.BFAVG.Beschwerde
