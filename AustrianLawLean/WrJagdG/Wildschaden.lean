import AustrianLawLean.Flurverfassung.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Jagdgesetz: Ersatz von Jagd- und Wildschäden (§§ 95 bis 97, 99 bis 101, 105 bis 107, 110, 112)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Wiener Jagdgesetz (Gesetzesnummer 20000437), alle
Bestimmungen ab 1. Jänner 2014: § 95 (`LWI40008281`), § 96 (`LWI40008282`), § 97 (`LWI40008283`), § 99 (`LWI40008285`),
§ 100 (`LWI40008286`), § 101 (`LWI40008287`), § 105 (`LWI40008291`), § 106 (`LWI40008292`), § 107 (`LWI40008293`), § 110 (`LWI40008296`),
§ 112 (`LWI40008298`).

Zitate:
* **§ 96:** „Als Jagdschaden ist jeder bei Ausübung der Jagd von den Jagdausübenden, Treibern und Jagdhunden an Grund und
  Boden oder an dessen noch nicht eingebrachten Erzeugnissen verursachte Schaden zu verstehen.“
* **§ 99 Abs 1 Satz 2:** „sind aber nur insoweit zu ersetzen, als erwiesen ist, daß der Geschädigte vergeblich solche
  Vorkehrungen getroffen hat“.
* **§ 101 Abs 3:** „Wildschaden an erntereifen oder schon geernteten, aber noch nicht eingebrachten Erzeugnissen ist nicht zu
  ersetzen, wenn zur Zeit, als der Schaden erfolgte, die Einbringung der Erzeugnisse bei ordentlicher Wirtschaftsführung
  bereits hätte geschehen können oder sollen“.
* **§ 106 Abs 1 Satz 2:** „Dieser hat sich hierüber binnen einer Woche nach Erhalt der Mitteilung zu erklären.“
* **§ 106 Abs 2:** „Unterläßt der Geschädigte die rechtzeitige Anmeldung seines Anspruches beim Vorsitzenden der Kommission,
  so erlischt sein Entschädigungsanspruch“.
* **§ 107 Abs 1:** „Der Vorsitzende hat binnen zwei Wochen nach Anmeldung des Schadens die Verhandlung (§ 109) unter
  nachweislicher Verständigung der Parteien (ihrer Vertreter) auszuschreiben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung gilt seit 1. Jänner 2014 (Fassungsdatum im RIS; LGBl Nr 34/2013 und 46/2013). `ersatz` gibt für frühere Schäden `none`; auch
die Funktionen mit Datum beantworten Vorgänge davor nicht.

## Annahmen

* Die Anmeldung beim Vorsitzenden der Kommission hat keine Frist in Tagen, sondern muss erfolgen, solange der Schaden noch
  wahrgenommen und beurteilt werden kann. Ob das zutraf, gibt der Aufrufer als Wertung an.
* § 97 Abs 2 erlaubt eine Verordnung, die das Verzeichnis der Wildarten ändert. Gesucht wurde am 25. Dezember 2026 im RIS
  (Landesrecht Wien, geltende Fassung, Suchworte ‚Wildschaden‘, ‚§ 97 Abs. 2 Jagdgesetz‘, ‚Wildtruthühner‘): keine Verordnung
  nach § 97 Abs 2. Gefunden wurde nur eine Verordnung nach § 3 Abs 2 zum Verzeichnis der jagdbaren Tiere (LGBl Nr 32/2025),
  die das Verzeichnis des § 97 Abs 1 nicht ändert. Das Modell nimmt daher das Verzeichnis des Gesetzes; eine später erlassene
  Verordnung ist nicht erfasst.
* Fällt das Ende einer Frist auf Samstag, Sonntag oder Feiertag, endet sie mit dem nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb,
  **Lesart**). Im Frühjahr 2020 (COVID-19) liegt das Ende zwischen dem ungehemmten und dem ab 1. Mai 2020 neu berechneten
  (`Flurverfassung.Fristen.mitCovid2020`); dazwischen ist die Antwort `offen`. Die COVID-19-Gesetze selbst sind nicht gelesen.
* Bei ruhender Jagd sagt `ersatz` `nein`: nach diesem Abschnitt ist nichts zu ersetzen (§ 95 Abs 1); ob nach anderem Recht
  etwas zusteht, ist nicht gesagt.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Wr §106"`: 1 LVwG-Treffer, Justiz und VwGH 0; `"JagdG Wr §99"`: 0),
25. Dezember 2026.

* **LVwG Wien VGW-101/014/6465/2020, 1. Juli 2020** (ECLI:AT:LVWGWI:2020:VGW.101.014.6465.2020, zu § 106 Wiener
  Jagdgesetz): Die Kommission kann nur der Geschädigte anrufen; die Weiterleitung eines an den Jagdausübungsberechtigten
  gerichteten Anspruchs ist keine Anrufung, und ohne rechtzeitige Anmeldung beim Vorsitzenden erlischt der Anspruch.

## Befunde

* **Enger Kreis der Wildarten (`andere_arten_nie`):** Wildschaden ersetzt das Gesetz nur für die in § 97 Abs 1 genannten Arten,
  solange keine Verordnung nach § 97 Abs 2 das Verzeichnis ergänzt (keine gefunden).
* **Ohne Betrag keine Anmeldung (`ohne_betrag_nie`):** Die Kommission kann nur mit genau beziffertem Anspruch angerufen
  werden.

## Nicht modelliert

* Wie viel Schaden nach § 101 Abs 1, 2, 4 und 5 zu ersetzen ist, die Vorkehrungen des Pächters (§ 100 Abs 1) und die
  Befugnis zum Fernhalten (§ 99 Abs 3 bis 5).
* § 99 Abs 2 Satz 2: die Pflicht, bei bedrohlichem Anwachsen der Schneehöhe aufmerksam zu machen (Rechtsfolge nennt der Text
  nicht).
* Die Haftung mehrerer zur ungeteilten Hand und der Rückgriff (§ 95 Abs 4 und 5).
* Das Verfahren vor der Kommission (§§ 102 bis 104, 109 bis 111, 113, 114), die Beschwerde an das Verwaltungsgericht Wien
  (§ 115) und § 119.
* Die Wirkung eines versäumten Vertreters (§ 105 Abs 2) und die Fristen der Wiedereinsetzung.
* § 112 Abs 1 Satz 1 (Parteikosten: jede Partei selbst) und das Ermessen bei Abs 2 lit c (`amtskostenTraeger` gibt dort
  `none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95 bis 97, 99 bis 101, 105 bis 107, 110, 112 Wiener Jagdgesetz | `andere_arten_nie`

namespace AustrianLawLean.WrJagdG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)
open AustrianLawLean.Flurverfassung.Fristen (mitCovid2020)

/-- Beginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2014, 1, 1⟩

/-! ## Haftung (§§ 95 bis 101) -/

/-- Wildarten: die in § 97 Abs 1 genannten und alle anderen. -/
inductive Wildart where
  | hochwild | damwild | sikawild | rehwild | muffelwild | schwarzwild | dachs | feldhase | wildkaninchen | fasan
  | wildtruthuhn
  /-- Ein anderes jagdbares Tier. -/
  | andere
  deriving DecidableEq, Repr

/-- § 97 Abs 1: Ist der Schaden dieser Art ein Wildschaden? -/
def gelisteteArt : Wildart → Bool
  | .andere => false
  | _ => true

/-- Wer den Schaden verursacht hat. -/
inductive Verursacher where
  /-- § 96: Jagdausübende, Treiber oder Jagdhunde. -/
  | jagd
  /-- Wild. -/
  | wild (art : Wildart)
  deriving DecidableEq, Repr

/-- Was beschädigt wurde. -/
inductive Gegenstand where
  /-- Grund und Boden oder noch nicht eingebrachte Erzeugnisse, ohne die Fälle unten. -/
  | grundOderErzeugnis
  /-- § 99 Abs 1 Satz 2: Obst-, Gemüse-, Ziergärten, Baumschulen, gartenmäßig bewirtschaftete Grundstücke, einzelne Bäume. -/
  | garten
  /-- Etwas anderes, etwa Haustiere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Art der Einfriedung bei Gartenpflanzen (§ 99 Abs 2). -/
inductive Pflanzen where
  /-- Einjährige Pflanzen: Zaun mindestens 80 cm. -/
  | einjaehrig
  /-- Mehrjährige Pflanzen: Zaun mindestens 120 cm. -/
  | mehrjaehrig
  deriving DecidableEq, Repr

/-- § 99 Abs 2: Mindesthöhe des hasensicheren Zauns in Zentimetern. -/
def mindestZaunCm : Pflanzen → Nat
  | .einjaehrig => 80
  | .mehrjaehrig => 120

/-- Der Sachverhalt. -/
structure Schaden where
  /-- Wer ihn verursacht hat. -/
  verursacher : Verursacher
  /-- Beschädigter Gegenstand. -/
  gegenstand : Gegenstand
  /-- Grundstück des Eigenjagdgebiets selbst (nicht Abrundung oder Jagdeinschluss, § 95 Abs 3): Rechtsverhältnis. -/
  eigenjagd : Bool
  /-- § 101 Abs 3: erntereife oder geerntete, noch nicht eingebrachte Erzeugnisse. -/
  erntereif : Bool
  /-- § 100: Der Pächter hat Vorkehrungen gegen Wildschäden getroffen. -/
  paechterVorkehrungen : Bool
  /-- Grundstück, auf dem die Jagd ruht. -/
  jagdRuht : Bool
  /-- Ein- oder mehrjährige Pflanzen (nur bei Gärten). -/
  pflanzen : Pflanzen
  /-- Höhe des hasensicheren Zauns in Zentimetern, `0` ohne. -/
  zaunCm : Nat
  /-- Andere Vorkehrungen, wie sie ein ordentlicher Landwirt trifft (§ 99 Abs 1 und 2, etwa Baumkörbe). -/
  sonstigeVorkehrung : Wertung := .offen
  /-- § 101 Abs 3: Die Erzeugnisse hätten bei ordentlicher Wirtschaftsführung schon eingebracht sein können oder sollen. -/
  einbringungFaellig : Wertung := .offen
  /-- § 101 Abs 3: Die üblichen Vorkehrungen für im Freien aufbewahrte Erzeugnisse fehlten. -/
  lagerungUngeschuetzt : Wertung := .offen
  /-- § 100 Abs 2: Der Verpflichtete beweist, dass der Geschädigte den Zweck der Vorkehrungen des Pächters schuldhaft vereitelt
      hat. -/
  vereitelt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 99 Abs 1 und 2: Hat der Geschädigte Vorkehrungen getroffen? Ein hinreichend hoher hasensicherer Zaun genügt jedenfalls. -/
def geschuetzt (s : Schaden) : Wertung := if mindestZaunCm s.pflanzen ≤ s.zaunCm then .ja else s.sonstigeVorkehrung

/-- §§ 95 bis 101: Ist der Schaden nach dem Jagdgesetz zu ersetzen? `none` vor 2014 und im Eigenjagdgebiet (§ 95 Abs 3). Auf
    Grundstücken, auf denen die Jagd ruht, ist nach diesem Abschnitt nichts zu ersetzen (§ 95 Abs 1): `nein` heißt nur das. -/
def ersatz (tag : Datum) (s : Schaden) : Option Wertung :=
  if Datum.lt tag geltungsbeginn || s.eigenjagd then none
  else if s.jagdRuht || s.gegenstand == .sonstiges then some .nein
  else
    match s.verursacher with
    | .jagd => some .ja
    | .wild art =>
      if !gelisteteArt art then some .nein
      else
        let paechter := if s.paechterVorkehrungen then s.vereitelt.nicht else .ja
        let garten := if s.gegenstand == .garten then geschuetzt s else .ja
        let ernte := if s.erntereif then (s.einbringungFaellig.nicht).und s.lagerungUngeschuetzt.nicht else .ja
        some ((paechter.und garten).und ernte)

/-- § 95 Abs 1 bis 3: Wer den Schaden an einem Jagdgebiet ersetzen muss. -/
inductive Haftender where
  /-- Der Pächter der Gemeindejagd. -/
  | paechter
  /-- Die Stadt (bestellte Gemeindejagdverwalter). -/
  | stadt
  /-- Eigenjagdberechtigter oder Pächter der Eigenjagd (Abrundung oder Jagdeinschluss). -/
  | eigenjagd
  deriving DecidableEq, Repr

/-- § 95 Abs 2: Gemeindejagd. -/
def gemeindejagd (jagdverwalter : Bool) : Haftender := if jagdverwalter then .stadt else .paechter

/-- § 95 Abs 3: Bei Eigenjagdgrundstücken richtet sich die Ersatzpflicht nach den Rechtsverhältnissen (`none`, ordentlicher
    Rechtsweg); für als Abrundung oder Jagdeinschluss angeschlossene Grundstücke gilt Abschnitt VI. -/
def eigenjagd (angeschlossen : Bool) : Option Haftender := if angeschlossen then some .eigenjagd else none

/-! ## Anmeldung (§§ 105 bis 107) -/

/-- Liegt `tag` in der Frist von `tage` Tagen ab `beginn` (mit Verschiebung nach § 903 ABGB, **Lesart**, und im Frühjahr 2020
    zwischen frühestem und spätestem Ende `offen`)? -/
def inFrist (beginn : Datum) (tage : Nat) (tag : Datum) : Wertung :=
  (mitCovid2020 beginn fun b => Fristfunktion.zivilrecht.ende argKalender (b.plusTage tage).toTag).rechtzeitig tag.toTag

/-- § 106 Abs 1 Satz 2: Erklärung des Jagdausübungsberechtigten binnen einer Woche nach Erhalt der Mitteilung. `none` bei
    Mitteilung vor 2014 und bei Erklärung vor der Mitteilung. -/
def erklaerungRechtzeitig (mitgeteilt erklaert : Datum) : Option Wertung :=
  if Datum.lt mitgeteilt geltungsbeginn || Datum.lt erklaert mitgeteilt then none else some (inFrist mitgeteilt 7 erklaert)

/-- Voraussetzungen, unter denen die Kommission angerufen werden kann (§ 106 Abs 1). -/
structure Anmeldung where
  /-- Dem Jagdausübungsberechtigten wurde der Anspruch mitgeteilt. -/
  mitgeteilt : Bool
  /-- Die Woche ist ohne Erklärung verstrichen oder eine gültige Vereinbarung kam nicht zustande. -/
  keineEinigung : Bool
  /-- Die Wahrnehmung oder Beurteilung des Schadens wäre bei Zuwarten gefährdet. -/
  gefaehrdet : Wertung := .offen
  /-- Der Schadenersatzanspruch ist genau beziffert. -/
  beziffert : Bool
  /-- Der Geschädigte selbst hat den Anspruch beim Vorsitzenden geltend gemacht; eine Weiterleitung durch den
      Jagdausübungsberechtigten genügt nicht (LVwG Wien VGW-101/014/6465/2020). -/
  vomGeschaedigten : Bool
  /-- Bei der Anmeldung konnte der Schaden noch wahrgenommen und beurteilt werden. -/
  wahrnehmbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 106 Abs 1: Darf die Kommission angerufen werden und ist der Anspruch rechtzeitig angemeldet? Ohne Mitteilung, aber bei
    gefährdeter Beurteilung, sagt der letzte Satz nicht, ob die Mitteilung nachgeholt werden kann: höchstens `offen`. -/
def anmeldungZulaessig (a : Anmeldung) : Wertung :=
  if !a.beziffert || !a.vomGeschaedigten then .nein
  else if !a.mitgeteilt then a.wahrnehmbar.und (a.gefaehrdet.und .offen)
  else a.wahrnehmbar.und ((Wertung.ofBool a.keineEinigung).oder a.gefaehrdet)

/-- § 106 Abs 2: Ist der Anspruch gewahrt? Es kommt nur auf die rechtzeitige Anmeldung beim Vorsitzenden an (durch den
    Geschädigten, beziffert, solange der Schaden beurteilbar ist), oder auf ein unverschuldetes unvorhergesehenes oder
    unabwendbares Ereignis (vom Geschädigten nachzuweisen). Eine versäumte Mitteilung hat hier keine Folge, nur bei den Kosten
    (§ 112 Abs 2 lit b). -/
def gewahrt (a : Anmeldung) (entschuldigt : Wertung := .offen) : Wertung :=
  (a.wahrnehmbar.und (Wertung.ofBool (a.beziffert && a.vomGeschaedigten))).oder entschuldigt

/-- § 110 Abs 1: Ist die neuerliche Verhandlung nach dem Ausspruch der Kommission noch vor Beginn der Ernte beantragt? Am Tag
    des Erntebeginns selbst bleibt es offen. `none` bei Antrag vor 2014. -/
def ansuchenRechtzeitig (erntebeginn angesucht : Datum) : Option Wertung :=
  if Datum.lt angesucht geltungsbeginn then none
  else some (if Datum.lt angesucht erntebeginn then .ja else if Datum.lt erntebeginn angesucht then .nein else .offen)

/-- § 110 Abs 3 mit § 106 Abs 2: Bei nicht rechtzeitigem Ansuchen erlischt der Anspruch, außer bei Entschuldigung. -/
def neuerlichGewahrt (erntebeginn angesucht : Datum) (entschuldigt : Wertung := .offen) : Option Wertung :=
  (ansuchenRechtzeitig erntebeginn angesucht).map (·.oder entschuldigt)

/-- § 107 Abs 1: Der Vorsitzende schreibt die Verhandlung binnen zwei Wochen nach der Anmeldung aus. `none` bei Anmeldung vor 2014
    und bei Ausschreibung vor der Anmeldung. -/
def ausschreibungRechtzeitig (angemeldet ausgeschrieben : Datum) : Option Wertung :=
  if Datum.lt angemeldet geltungsbeginn || Datum.lt ausgeschrieben angemeldet then none
  else some (inFrist angemeldet 14 ausgeschrieben)

/-- § 105 Abs 1: Wer nicht in Wien wohnt, bestellt binnen vier Wochen nach Erlangung der Berechtigung einen Vertreter. `none`
    bei Erlangung vor 2014 und bei Bestellung vor der Erlangung. -/
def vertreterRechtzeitig (wohnsitzInWien : Bool) (erlangt bestellt : Datum) : Option Wertung :=
  if Datum.lt erlangt geltungsbeginn then none
  else if wohnsitzInWien then some .ja
  else if Datum.lt bestellt erlangt then none else some (inFrist erlangt 28 bestellt)

/-! ## Kosten (§ 112) -/

/-- Ausgang vor der Kommission. -/
inductive Ergebnis where
  /-- Das Begehren wurde gänzlich abgewiesen. -/
  | abgewiesen
  /-- Der Antrag wurde zurückgezogen. -/
  | zurueckgezogen
  /-- Ein Ersatz wurde zuerkannt, in Cent. -/
  | zuerkannt (betrag : Nat)
  deriving DecidableEq, Repr

/-- Die für die Kosten maßgeblichen Umstände. -/
structure Ausgang where
  /-- Der Versuch einer gütlichen Vereinbarung wurde unterlassen (§ 106 Abs 1). -/
  keinEinigungsversuch : Bool
  /-- Wie das Verfahren ausgegangen ist. -/
  ergebnis : Ergebnis
  /-- Vergeblich angebotener Betrag in Cent. -/
  angeboten : Option Nat
  /-- § 112 Abs 2 lit b: Der Gegner stimmt einer anderen Kostenentscheidung zu. -/
  gegnerStimmtAndererZu : Bool
  deriving DecidableEq, Repr

/-- § 112 Abs 2 lit a und b: Wer die Amtskosten trägt (`some true`: der den Anspruch Erhebende). `none`: nach lit b von der
    Zustimmung des Gegners zu anderem abhängig; nach lit c vom Verlangen des Gegners und vom Ermessen; und wenn ein Antrag
    zurückgezogen wurde oder nichts zuerkannt ist, ohne gänzlich abzuweisen (lit a setzt eine Verpflichtung zum Ersatz
    voraus). -/
def amtskostenTraeger (a : Ausgang) : Option Bool :=
  if a.keinEinigungsversuch || a.ergebnis == .abgewiesen then (if a.gegnerStimmtAndererZu then none else some true)
  else match a.ergebnis with
    | .zuerkannt betrag =>
      if betrag = 0 then none
      else match a.angeboten with
        | some angebot => if betrag ≤ angebot then none else some false
        | none => some false
    | _ => none

/-! ## Sätze -/

/-- § 97 Abs 1: Für dort nicht genannte Arten besteht nach dem Gesetzestext kein Ersatzanspruch (ohne eine Verordnung nach
    § 97 Abs 2). -/
theorem andere_arten_nie (tag : Datum) (s : Schaden) (h : s.verursacher = .wild .andere) (w : Wertung)
    (hw : ersatz tag s = some w) : w = .nein := by
  unfold ersatz at hw
  split at hw
  · cases hw
  · split at hw
    · exact (Option.some.inj hw).symm
    · rw [h] at hw
      exact (Option.some.inj hw).symm

/-- § 106 Abs 1: Ohne genaue Bezifferung ist die Anmeldung nie zulässig. -/
theorem ohne_betrag_nie (a : Anmeldung) (h : a.beziffert = false) : anmeldungZulaessig a = .nein := by
  unfold anmeldungZulaessig
  rw [h]
  cases a.mitgeteilt <;> rfl

/-! ## Beispiele -/

/-- Verbiss an einem Acker durch Rehwild. -/
def musterSchaden : Schaden :=
  { verursacher := .wild .rehwild, gegenstand := .grundOderErzeugnis, jagdRuht := false, pflanzen := .einjaehrig,
    zaunCm := 0, eigenjagd := false, erntereif := false, paechterVorkehrungen := false }

/-- Gartenschaden hinter einem Zaun von `cm` Zentimetern. -/
def musterGarten (p : Pflanzen) (cm : Nat) : Schaden :=
  { musterSchaden with gegenstand := .garten, pflanzen := p, zaunCm := cm, sonstigeVorkehrung := .nein }

/-- Geerntete, noch nicht eingebrachte Erzeugnisse, rechtzeitig und geschützt gelagert. -/
def musterErnte : Schaden :=
  { musterSchaden with erntereif := true, einbringungFaellig := .nein, lagerungUngeschuetzt := .nein }

example :
    ersatz ⟨2026, 6, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2014, 1, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2013, 12, 31⟩ musterSchaden = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with jagdRuht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .sonstiges } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .wild .andere } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ (musterGarten .einjaehrig 80) = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ (musterGarten .einjaehrig 79) = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ (musterGarten .mehrjaehrig 120) = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ (musterGarten .mehrjaehrig 119) = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with paechterVorkehrungen := true, vereitelt := .ja } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with paechterVorkehrungen := true } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereitelt := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with eigenjagd := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, einbringungFaellig := .ja } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ musterErnte = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true } = some .offen := by
  decide

/-- Mitteilung am Montag, 1. Juni 2026: Die Woche endet am Montag, 8. Juni, zwei Wochen am Montag, 15. Juni, vier Wochen am
    Montag, 29. Juni. -/
example :
    erklaerungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = some .ja ∧ erklaerungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = some .nein ∧
    erklaerungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ = none ∧ erklaerungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none ∧
    ausschreibungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .nein ∧
    ausschreibungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ = none ∧ ausschreibungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none ∧
    vertreterRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧
    vertreterRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
    vertreterRechtzeitig true ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ = some .ja ∧
    vertreterRechtzeitig false ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ = none ∧ vertreterRechtzeitig true ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none := by
  decide +kernel

/-- Mitteilung am Montag, 23. März 2020: Die Woche wäre am 30. März abgelaufen; neu ab 1. Mai berechnet endet sie am Freitag,
    8. Mai. Dazwischen ist es offen. -/
example :
    erklaerungRechtzeitig ⟨2020, 3, 23⟩ ⟨2020, 3, 30⟩ = some .ja ∧
    erklaerungRechtzeitig ⟨2020, 3, 23⟩ ⟨2020, 3, 31⟩ = some .offen ∧
    erklaerungRechtzeitig ⟨2020, 3, 23⟩ ⟨2020, 5, 8⟩ = some .offen ∧
    erklaerungRechtzeitig ⟨2020, 3, 23⟩ ⟨2020, 5, 9⟩ = some .nein := by
  decide +kernel

/-- Ohne Erklärung binnen der Woche, mit Betrag, solange der Schaden beurteilbar ist. -/
def musterAnmeldung : Anmeldung :=
  { mitgeteilt := true, keineEinigung := true, beziffert := true, vomGeschaedigten := true, wahrnehmbar := .ja }

example :
    anmeldungZulaessig musterAnmeldung = .ja ∧
    anmeldungZulaessig { musterAnmeldung with mitgeteilt := false, gefaehrdet := .nein } = .nein ∧
    anmeldungZulaessig { musterAnmeldung with mitgeteilt := false, gefaehrdet := .ja } = .offen ∧
    anmeldungZulaessig { musterAnmeldung with beziffert := false } = .nein ∧
    anmeldungZulaessig { musterAnmeldung with keineEinigung := false, gefaehrdet := .nein } = .nein ∧
    anmeldungZulaessig { musterAnmeldung with keineEinigung := false, gefaehrdet := .ja } = .ja ∧
    anmeldungZulaessig { musterAnmeldung with wahrnehmbar := .nein } = .nein ∧
    gewahrt { musterAnmeldung with wahrnehmbar := .nein } .nein = .nein ∧
    gewahrt { musterAnmeldung with wahrnehmbar := .nein } .ja = .ja ∧
    gewahrt { musterAnmeldung with mitgeteilt := false } .nein = .ja ∧
    gewahrt { musterAnmeldung with vomGeschaedigten := false } .nein = .nein ∧
    anmeldungZulaessig { musterAnmeldung with vomGeschaedigten := false } = .nein := by
  decide

example :
    ansuchenRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ = some .ja ∧ ansuchenRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = some .offen ∧
    ansuchenRechtzeitig ⟨2026, 7, 1⟩ ⟨2013, 12, 31⟩ = none ∧
    neuerlichGewahrt ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ .nein = some .nein ∧
    neuerlichGewahrt ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ .ja = some .ja := by
  decide +kernel

/-- Mitteilung am Samstag, 2. Mai 2026: Die Woche endet rechnerisch am Samstag, 9. Mai, verschoben am Montag, 11. Mai. -/
example :
    erklaerungRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 11⟩ = some .ja ∧
    erklaerungRechtzeitig ⟨2026, 5, 2⟩ ⟨2026, 5, 12⟩ = some .nein := by
  decide +kernel

example : anmeldungZulaessig { musterAnmeldung with beziffert := false } = .nein := ohne_betrag_nie _ rfl

example : gemeindejagd true = .stadt ∧ gemeindejagd false = .paechter ∧ eigenjagd true = some .eigenjagd ∧
    eigenjagd false = none := by decide

example :
    amtskostenTraeger ⟨false, .abgewiesen, none, false⟩ = some true ∧
    amtskostenTraeger ⟨true, .zuerkannt 100, none, false⟩ = some true ∧
    amtskostenTraeger ⟨false, .zuerkannt 50000, some 50000, false⟩ = none ∧
    amtskostenTraeger ⟨false, .zuerkannt 50001, some 50000, false⟩ = some false ∧
    amtskostenTraeger ⟨false, .zuerkannt 50000, none, false⟩ = some false ∧
    amtskostenTraeger ⟨false, .zuerkannt 0, none, false⟩ = none ∧
    amtskostenTraeger ⟨false, .zurueckgezogen, none, false⟩ = none ∧
    amtskostenTraeger ⟨true, .zurueckgezogen, none, false⟩ = some true ∧
    amtskostenTraeger ⟨false, .abgewiesen, none, true⟩ = none := by
  decide

/-- Am ersten Tag der Fassung mit gleichen Daten, am letzten Fristtag und ohne Angabe zur Entschuldigung. -/
example :
    erklaerungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧
    ansuchenRechtzeitig ⟨2014, 7, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 16⟩ = some .ja ∧
    vertreterRechtzeitig false ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧
    vertreterRechtzeitig false ⟨2026, 6, 2⟩ ⟨2026, 6, 30⟩ = some .ja ∧
    gewahrt { musterAnmeldung with wahrnehmbar := .nein } = .offen ∧
    neuerlichGewahrt ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.WrJagdG.Wildschaden
