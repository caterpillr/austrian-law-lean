import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.IO.WirkungEroeffnung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Inventar und Schätzung, Sachen bei Dritten, Erbschaften (§§ 96 bis 98 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 96 (`NOR40236944`), § 97 (`NOR40236945`), § 98 (`NOR40236946`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 2 (`NOR40236873`, gerechnet in `IO.WirkungEroeffnung`), § 190 (`NOR40236980`).

* **§ 96 Abs 1:** Der Verwalter hat über die Masse „unverzüglich ein Inventar zu errichten“, wenn möglich mit dem Schuldner. Das Gericht kann ein Vollstreckungsorgan damit betrauen, „sofern voraussichtlich Gegenstände zur Masse gehören, die nach Abs. 2 von diesem geschätzt werden können“.
* **§ 96 Abs 2 und 3:** In der Regel wird zugleich geschätzt, durch einen Sachverständigen. Er kann entfallen, „wenn Mitglieder des Gläubigerausschusses die Bewertung mit Genehmigung des Insolvenzgerichts selbst vornehmen“. „Wohnungseinrichtungsstücke und sonstige Gegenstände minderen und allgemein bekannten Werts“ kann das Vollstreckungsorgan schätzen. Für Liegenschaften gilt die Exekutionsordnung sinngemäß.
* **§ 97 Abs 1:** Sachen, „von denen es zweifelhaft ist, ob sie in die Masse gehören, sind in das Inventar aufzunehmen“; Ansprüche Dritter „sind anzumerken“.
* **§ 97 Abs 2:** Wer eine Sache der Masse bei sich hat, muss das dem Verwalter anzeigen, „sobald er von der Eröffnung des Insolvenzverfahrens Kenntnis erlangt“, und sie verzeichnen und schätzen lassen; sonst haftet er für den verschuldeten Schaden.
* **§ 97 Abs 3 und 4:** Wer „im letzten Jahre vor der Eröffnung“ Buchforderungen des Schuldners erworben hat, muss dem Verwalter auf Verlangen ein Verzeichnis und Abrechnungen geben. Das Gericht kann die „erforderlichen Anordnungen treffen“.
* **§ 98:** Eine noch nicht eingeantwortete Erbschaft kommt nur mit dem ins Inventar, „was dem Schuldner nach dem Ergebnisse der Verlassenschaftsabhandlung zukommt“, auch wenn sie erst während des Verfahrens anfällt.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 96 0/4, § 97 1/6, § 98 0/0; VwGH: § 97 2 zur IO (nicht ausgewertet), sonst 0; VfGH zur IO: je 0. Alle Rechtssätze der Justiz sind gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 55/18y.

* **OGH 8 Ob 55/18y** (2018): § 97 Abs 3 enthält »eine spezifische Auskunftspflicht des Zessionars, die mit Anordnungen des Insolvenzgerichts nach § 97 Abs 4 IO durchgesetzt wird«.
* **OGH RS0035110** (zur KO, zuletzt 2024): Die Auskunftspflicht des Dritten ist »eine Verpflichtung des öffentlichen Rechts, weshalb auf ihre Erfüllung nicht geklagt werden kann«. Das gilt nur, soweit nicht schon der Schuldner selbst ein Recht auf die Auskunft hatte.
* **OGH RS0065400** (zur KO, 1967): Das Inventar hat »weder rechtsbegründende noch rechtsvernichtende Kraft«. Wer Eigentümer einer Sache ist, kann sich deshalb nicht gegen ihre Aufnahme beschweren.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP zu § 98 Abs 2: nur ein ‚Redaktionsversehen‘.

## Befunde

* **Auch die geborgte Maschine steht zuerst im Inventar** (`io_inventar_aufnahme`), wenn unklar ist, wem sie gehört. Sie gehört dadurch nicht der Masse.
* **Wer eine Sache des Schuldners bei sich hat, muss sich selbst melden** (`io_gewahrsam_anzeige`), auch ohne Aufforderung.
* **Diese Auskunft kann der Verwalter nicht einklagen; das Gericht ordnet sie an** (`io_auskunft_dritter`).

## Auslegung

* **Unbewegliche Sachen, geschätzt von Mitgliedern des Ausschusses:** Abs 2 erlaubt es allgemein, Abs 3 verweist auf die Exekutionsordnung: `offen`.
* **Verwalter schätzt selbst:** § 96 sagt dazu nichts.
* **„im letzten Jahre vor der Eröffnung“** (§ 97 Abs 3): zurückgerechnet vom Tag, an dem die Eröffnung wirkt (§ 2). Der Tag, der nur vom Tag der Bekanntmachung aus im letzten Jahr liegt, ist `offen`.
* **Vollstreckungsorgan ohne Verwalter:** Ist im Schuldenregulierungsverfahren kein Verwalter bestellt, geht das ohne die Voraussetzung des § 96 Abs 1 (§ 190 Abs 3).

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung mit im Kern gleichen Bestimmungen. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Verfahren der Schätzung nach der Exekutionsordnung, Durchsetzung eines eigenen Rechts an der Sache (§§ 10 und 44, in `IO.Absonderung` und `IO.AussonderungSondermasse`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96 bis 98 IO (Inventar, Schätzung, Sachen bei Dritten, Buchforderungen, Erbschaften), OGH 8 Ob 55/18y | `io_inventar_schaetzung`, `io_inventar_vollstreckungsorgan`, `io_inventar_aufnahme`, `io_gewahrsam_anzeige`, `io_buchforderungen_verzeichnis`, `io_auskunft_dritter`, `io_inventar_erbschaft`

namespace AustrianLawLean.IO.Inventar

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.WirkungEroeffnung (nachEroeffnung wirkungsbeginn)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Schätzung (§ 96) -/

/-- Was geschätzt wird. -/
inductive Sache where
  /-- Liegenschaft. -/
  | liegenschaft
  /-- Wohnungseinrichtung oder andere Sachen von geringerem und allgemein bekanntem Wert. -/
  | geringwertig
  /-- Andere bewegliche Sache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Wer schätzt. -/
inductive Schaetzer where
  /-- Ein Sachverständiger. -/
  | sachverstaendiger
  /-- Mitglieder des Gläubigerausschusses. `genehmigt`: vom Insolvenzgericht. -/
  | ausschussmitglieder (genehmigt : Bool)
  /-- Das mit dem Inventar betraute Vollstreckungsorgan. -/
  | vollstreckungsorgan
  deriving DecidableEq, Repr

/-- § 96 Abs 2 und 3: Genügt diese Schätzung?
    * @key p96/abs2/satz2
    * @key p96/abs2/satz3
    * @key p96/abs3
    * @nicht-modelliert p96/abs2/satz1: Aufschub der Schätzung aus Zweckmäßigkeit. -/
def schaetzungGenuegt : Sache → Schaetzer → Ausgang
  | _, .sachverstaendiger => .besteht
  | _, .ausschussmitglieder false => .ausgeschlossen
  | .liegenschaft, .ausschussmitglieder true => .offen
  | _, .ausschussmitglieder true => .besteht
  | .geringwertig, .vollstreckungsorgan => .besteht
  | _, .vollstreckungsorgan => .ausgeschlossen

/-- Der Sachverständige genügt immer, das Vollstreckungsorgan nur für Hausrat und Ähnliches. -/
theorem io_inventar_schaetzung :
    schaetzungGenuegt .liegenschaft .sachverstaendiger = .besteht ∧ schaetzungGenuegt .sonstige .sachverstaendiger = .besteht ∧ schaetzungGenuegt .geringwertig .sachverstaendiger = .besteht ∧ schaetzungGenuegt .geringwertig (.ausschussmitglieder false) = .ausgeschlossen ∧ schaetzungGenuegt .geringwertig .vollstreckungsorgan = .besteht ∧ schaetzungGenuegt .sonstige .vollstreckungsorgan = .ausgeschlossen ∧ schaetzungGenuegt .liegenschaft .vollstreckungsorgan = .ausgeschlossen ∧
    schaetzungGenuegt .sonstige (.ausschussmitglieder true) = .besteht ∧ schaetzungGenuegt .geringwertig (.ausschussmitglieder true) = .besteht ∧ schaetzungGenuegt .sonstige (.ausschussmitglieder false) = .ausgeschlossen ∧ schaetzungGenuegt .liegenschaft (.ausschussmitglieder true) = .offen ∧ schaetzungGenuegt .liegenschaft (.ausschussmitglieder false) = .ausgeschlossen := by
  decide

/-- § 96 Abs 1 Satz 2 mit § 190 Abs 3: Kann das Gericht ein Vollstreckungsorgan mit dem Inventar betrauen? `geringwertiges`: Voraussichtlich gehören Sachen zur Masse, die es schätzen darf. `ohneVerwalter`: Im Schuldenregulierungsverfahren ist kein Verwalter bestellt.
    * @key p96/abs1/satz2
    * @nicht-modelliert p96/abs1/satz1: Pflicht des Verwalters, unverzüglich ein Inventar zu errichten. -/
def vollstreckungsorganBetrauen (geringwertiges : Wertung) (ohneVerwalter : Bool) : Ausgang :=
  if ohneVerwalter then .besteht else match geringwertiges with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Nur, wenn es etwas zu schätzen hat; ohne Verwalter immer. -/
theorem io_inventar_vollstreckungsorgan :
    vollstreckungsorganBetrauen .ja false = .besteht ∧ vollstreckungsorganBetrauen .nein false = .ausgeschlossen ∧ vollstreckungsorganBetrauen .offen false = .offen ∧ vollstreckungsorganBetrauen .nein true = .besteht := by
  decide

/-! ## Fremde Sachen und Sachen bei Dritten (§ 97) -/

/-- Wie eine Sache im Inventar steht. -/
inductive Eintrag where
  /-- Gar nicht. -/
  | keiner
  /-- Ohne Vermerk. -/
  | aufgenommen
  /-- Mit dem Vermerk, dass jemand anderer sie beansprucht. -/
  | mitVermerk
  deriving DecidableEq, Repr

/-- § 97 Abs 1: Wie ist die Sache einzutragen? `gehoertZurMasse`: `offen` heißt zweifelhaft. `beansprucht`: Ein Dritter erhebt Anspruch.
    * @key p97/abs1 -/
def eintrag (gehoertZurMasse : Wertung) (beansprucht : Bool) : Eintrag :=
  if gehoertZurMasse = .nein then .keiner else if beansprucht then .mitVermerk else .aufgenommen

/-- Zweifelhafte Sachen kommen hinein, mit Vermerk, wenn sie jemand beansprucht. -/
theorem io_inventar_aufnahme :
    eintrag .offen true = .mitVermerk ∧ eintrag .offen false = .aufgenommen ∧ eintrag .ja false = .aufgenommen ∧ eintrag .ja true = .mitVermerk ∧ eintrag .nein true = .keiner := by
  decide

/-- § 97 Abs 2: Muss, wer die Sache bei sich hat, sie dem Verwalter melden? `kenntnis`: Er weiß von der Eröffnung.
    * @key p97/abs2 -/
def anzeigepflicht (gehoertZurMasse kenntnis : Wertung) : Ausgang := folgeWenn (gehoertZurMasse.und kenntnis)

/-- § 97 Abs 2: Haftet er, weil er eine dieser Pflichten verletzt hat? `angezeigt`: Er hat die Sache gemeldet, sobald er von der Eröffnung wusste; eine verspätete Meldung ist `nein`. `gestattet`: Er hat sie verzeichnen und schätzen lassen; `ja` auch, wenn das niemand verlangt hat. `schuldhaft`: Dadurch ist ein Schaden entstanden, den er verschuldet hat.
    * @key p97/abs2 -/
def haftung (pflicht : Ausgang) (angezeigt gestattet schuldhaft : Wertung) : Ausgang :=
  let folge := (angezeigt.und gestattet).nicht.und schuldhaft
  match pflicht with
  | .besteht => folgeWenn folge
  | .offen => folgeWenn (Wertung.offen.und folge)
  | _ => .nichtGeregelt

/-- Die Pflicht beginnt mit der Kenntnis. Wer zu spät meldet oder die Schätzung verweigert, haftet wie jemand, der schweigt, aber nur für verschuldeten Schaden. -/
theorem io_gewahrsam_anzeige :
    anzeigepflicht .ja .ja = .besteht ∧ anzeigepflicht .ja .nein = .nichtGeregelt ∧ anzeigepflicht .nein .ja = .nichtGeregelt ∧ anzeigepflicht .offen .ja = .offen ∧
    haftung .besteht .nein .ja .ja = .besteht ∧ haftung .besteht .ja .nein .ja = .besteht ∧ haftung .besteht .nein .ja .nein = .nichtGeregelt ∧ haftung .besteht .ja .ja .ja = .nichtGeregelt ∧ haftung .besteht .offen .ja .ja = .offen ∧
    haftung .offen .nein .ja .ja = .offen ∧ haftung .offen .nein .ja .nein = .nichtGeregelt ∧ haftung .nichtGeregelt .nein .ja .ja = .nichtGeregelt := by
  decide

/-- § 97 Abs 3: Muss, wer an diesem Tag Buchforderungen des Schuldners erworben hat, auf Verlangen des Verwalters ein Verzeichnis und Abrechnungen geben?
    * @key p97/abs3 -/
def verzeichnisPflicht (bekanntmachung erwerb : Datum) : Ausgang :=
  if nachEroeffnung bekanntmachung erwerb then .nichtGeregelt
  else if Datum.le (monateZurueck (wirkungsbeginn bekanntmachung) 12) erwerb then .besteht
  else if Datum.le (monateZurueck bekanntmachung 12) erwerb then .offen else .nichtGeregelt

/-- Eröffnung am 1. März 2027 bekannt gemacht: Erwerb ab 2. März 2026 ist erfasst, am 1. März 2026 offen, davor nicht. -/
theorem io_buchforderungen_verzeichnis :
    let v := verzeichnisPflicht ⟨2027, 3, 1⟩
    v ⟨2026, 3, 2⟩ = .besteht ∧ v ⟨2026, 3, 1⟩ = .offen ∧ v ⟨2026, 2, 28⟩ = .nichtGeregelt ∧ v ⟨2027, 3, 1⟩ = .besteht ∧ v ⟨2027, 3, 2⟩ = .nichtGeregelt := by
  decide

/-- Wie der Verwalter gegen einen Dritten vorgeht, der nichts sagt. -/
inductive Weg where
  /-- Klage. `eigenesRecht`: Schon der Schuldner hatte ein Recht auf die Auskunft, etwa aus Vertrag. -/
  | klage (eigenesRecht : Bool)
  /-- Anordnung des Insolvenzgerichts. -/
  | anordnung
  deriving DecidableEq, Repr

/-- § 97 Abs 4 mit RS0035110: Steht dieser Weg offen?
    * @key p97/abs4 -/
def wegOffen : Weg → Ausgang
  | .anordnung => .besteht
  | .klage eigenesRecht => if eigenesRecht then .nichtGeregelt else .ausgeschlossen

/-- Das Gericht kann es anordnen; eine Klage allein aus § 97 gibt es nicht. -/
theorem io_auskunft_dritter : wegOffen .anordnung = .besteht ∧ wegOffen (.klage false) = .ausgeschlossen ∧ wegOffen (.klage true) = .nichtGeregelt := by
  decide

/-! ## Erbschaften (§ 98) -/

/-- Wie eine Erbschaft ins Inventar kommt. -/
inductive Erbeintrag where
  /-- Nur mit dem, was nach der Abhandlung bleibt. -/
  | nurErgebnis
  /-- § 98 sagt nichts; die Sachen gehören schon dem Schuldner. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 98 Abs 1 und 3: `eingeantwortet`: Tag der Einantwortung, `none`, wenn sie noch aussteht. Ob die Erbschaft vor oder nach der Eröffnung angefallen ist, macht keinen Unterschied.
    * @key p98/abs1
    * @key p98/abs3
    * @nicht-modelliert p98/abs2: Eigenes Insolvenzverfahren über die Erbschaft. -/
def erbeintrag (bekanntmachung : Datum) (eingeantwortet : Option Datum) : Erbeintrag :=
  if eingeantwortet.any fun d => !nachEroeffnung bekanntmachung d then .nichtGeregelt else .nurErgebnis

/-- Vor der Eröffnung eingeantwortet: keine Sonderregel. Sonst zählt nur, was übrig bleibt. -/
theorem io_inventar_erbschaft :
    erbeintrag ⟨2027, 3, 1⟩ none = .nurErgebnis ∧ erbeintrag ⟨2027, 3, 1⟩ (some ⟨2027, 6, 1⟩) = .nurErgebnis ∧ erbeintrag ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) = .nichtGeregelt ∧ erbeintrag ⟨2027, 3, 1⟩ (some ⟨2027, 3, 2⟩) = .nurErgebnis := by
  decide

end AustrianLawLean.IO.Inventar
