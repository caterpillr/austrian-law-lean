import AustrianLawLean.Flurverfassung.Abfindung
import AustrianLawLean.Flurverfassung.Fristen
import AustrianLawLean.KtnFLG.Verfahren
import AustrianLawLean.Flurverfassung.Zustimmung

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979: Abfindung, vorläufige Übernahme, Anträge, Schadenersatz und Pacht

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer 10000074), Gesamtfassung abgerufen am
24. Dezember 2026. Dokumentnummern: § 19 `LKT40009030`, § 25 `LKT12000573`, § 28a `LKT40009034`, § 31 `LKT40009035`,
§ 32 `LKT12000581`, § 35 `LKT40009036`.

Wortlaut (Auszug):

* § 19 Abs 3 Satz 2: „Anträge der Parteien auf Neubewertung infolge von Elementarereignissen können noch binnen zwei Monaten
  nach Übernahme der Grundabfindung gestellt werden.“
* § 25 Abs 2 letzter Satz: „Grundabfindungen, die eine vollständige Umstellung des Wirtschaftsbetriebes zur Folge hätten, dürfen
  der Partei nur mit ihrer Zustimmung zugeteilt werden.“
* § 25 Abs 3: „Mit Zustimmung der Partei kann der Abfindungsanspruch ganz oder hinsichtlich bestimmter Grundstücke durch eine
  Geldabfindung abgegolten werden, wenn die Personen, denen an den Grundstücken, für die eine Geldabfindung gewährt werden soll,
  Rechte aus persönlichen Dienstbarkeiten, Ausgedings-, verbücherte Vorkaufs- oder Wiederkaufsrechte zustehen, gleichfalls damit
  einverstanden sind.“
* § 25 Abs 6 Satz 1: „Der Abfindungsanspruch von Miteigentümern ist im Verhältnis der Eigentumsanteile ganz oder teilweise
  aufzuteilen, wenn es dem Zweck des Verfahrens dient und von mindestens einem Miteigentümer beantragt wird.“
* § 25 Abs 8 Satz 1: „Der Unterschied zwischen dem nach Abs. 7 errechneten Abfindungsanspruch und dem Wert der Grundabfindung
  darf nicht mehr als 5 v. H. des Wertes des nach Abs. 7 ermittelten Abfindungsanspruches betragen und ist in Geld
  auszugleichen.“
* § 25 Abs 9 letzter Satz: „Unvermeidliche Abweichungen sind bis einschließlich 20 v. H. dieses Verhältnisses zulässig.“
* § 28a Abs 1: „War die einer Partei übergebene Abfindung gesetzwidrig, so kann diese Partei den Ersatz eines dadurch
  entstandenen Schadens innerhalb von vier Wochen ab Eintritt der Rechtskraft des Zusammenlegungsplanes mit Beschwerde an das
  Landesverwaltungsgericht begehren.“
* § 31 Abs 1 Z 5: „mindestens zwei Drittel der Parteien, die Grundabfindungen übernehmen sollen, der vorläufigen Übernahme
  zugestimmt haben; wer keine Erklärung abgibt, hat als zustimmend zu gelten.“
* § 32 Abs 1 Satz 1: „Wurde der Wert eines der Zusammenlegung unterzogenen Grundstückes oder eines der abgesonderten Bewertung
  vorbehaltenen Gegenstandes vor der Übergabe an den neuen Eigentümer durch ein wenn auch zufälliges Ereignis dauernd vermindet,
  so kann der neue Eigentümer binnen zwei Monaten nach der Übernahme von dem früheren Eigentümer eine nachträgliche
  Wertausgleichung begehren.“ (So im RIS: „vermindet“.)
* § 35 Abs 2 Satz 1 und 2: „Der Pächter kann binnen drei Monaten nach Eintritt der Rechtskraft einer Entscheidung im Sinne des
  Abs. 1 das Pachtverhältnis kündigen. Das Pachtverhältnis endet in diesem Fall, wenn nicht anderes vereinbart ist, mit dem
  laufenden Pachtjahr, jedoch frühestens drei Monate nach Kündigung.“

## Geltungsbeginn

Nach RIS „ab“: § 25 und § 32 seit 8. August 1979; § 19, § 28a, § 31 und § 35 seit 1. Jänner 2014. Für einen Stichtag davor
geben die Funktionen `offen` oder `none`; frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Am 25. Dezember 2026 gesucht: `FlVfLG Krnt 1979 §25` beim Verwaltungsgerichtshof, 16 Treffer in den Rechtssätzen, die zehn
neuesten gelesen, keiner widerspricht den Rechnungen. Der Rechtssatz zu VwGH 2012/07/0228 (27. Juni 2013) knüpft den
Abfindungsanspruch allein an das Eigentum. `FlVfLG Krnt 1979 §35`: kein Treffer. Zu §§ 19, 28a, 31 und 32 ist keine eigene
Abfrage gemacht.

## Lesarten

* **Geldabfindung ist Ermessen** („kann“); die Zustimmungen sind notwendig, nicht hinreichend.
* **Rechtsnatur des Begehrens nach § 32:** Ob es als Antrag bei der Behörde läuft oder als Anspruch zwischen den Parteien, sagt
  der Wortlaut nicht; das Ende ist am Wochenende oder Feiertag daher nach beiden Regeln gerechnet.
* **Vollständige Umstellung:** Ob eine Grundabfindung eine vollständige Umstellung zur Folge hätte, ist eine Wertung.
* **Beschwerde vor Rechtskraft:** Sie gibt `offen`.

* **COVID-19 2020 (Lesart):** Berührt eine Frist die Zeit vom 22. März bis 30. April 2020, rechnet das Modell zwei Enden
  (ungehemmt und neu ab 1. Mai 2020) und antwortet dazwischen `offen` (Grundlagen im Kopf von `Flurverfassung.Fristen`).

## Befunde

* **Schweigen ist Zustimmung (`uebernahme_nur_schweigende_ktn`):** Wie im Burgenland genügt Schweigen für die zwei Drittel.
* **Umstellung des Betriebes (`umstellung_nur_mit_zustimmung`):** Eine Grundabfindung, die den Betrieb ganz umstellt, braucht die
  Zustimmung der Partei, sonst darf sie nicht zugeteilt werden.

## Nicht modelliert

* Fristen für Anträge, Begehren und Kündigungen, die vor dem Jahr 2000 beginnen (`Flurverfassung.Fristen.zaehlbar`): Die
  Funktionen antworten dann `none` oder `offen`.
* § 25 Abs 1, 4, 5 und 6 Satz 2 bis 5 außer der Vereinigung (Anspruch auf gleiche Beschaffenheit, Verwendung des Grundes,
  Niederschrift, Gebäude, Notariatsakt); § 25 Abs 2 Satz 1 bis 3 (Form, Erschließung, unzumutbare Flächen, Betriebserfolg): Wertungen.
* § 26 bis § 28, § 29, § 30, § 33 und § 34 (besonderer Wert, Nachbewertung, Anpassung der Geldausgleiche, Zusammenlegungsplan,
  Ausgleichungen, Rechtsbeziehungen zu Dritten, Belastungen); § 28a Abs 2 und 3; § 31 Abs 2 bis 4.
* § 38 bis § 46 (Waldzusammenlegung und Flurbereinigung), darunter § 43 Abs 2: Das Flächenausmaß des Wirtschaftswaldes darf
  nur mit Zustimmung der Partei um mehr als 50 vH geändert werden.
* § 35 Abs 1 und 3 (Feststellung der Ersatzgrundstücke, Verträge nach § 1103 ABGB).
* Übergangsbestimmungen: die der UVP-Novelle betreffen §§ 20a und 20b, nicht diese Bestimmungen; weitere sind nicht untersucht.
-/

-- Modultabelle: §§ 19, 25, 28a, 31, 32 und 35 K-FLG (Abfindung, vorläufige Übernahme, Anträge, Schadenersatz, Pacht) | `umstellung_nur_mit_zustimmung`, `uebernahme_nur_schweigende_ktn`

namespace AustrianLawLean.KtnFLG.Abfindung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Abfindung AustrianLawLean.Flurverfassung.Fristen

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-! ## § 25: Abfindung -/

/-- § 25 Abs 2 letzter Satz: Eine Grundabfindung, die eine vollständige Umstellung des Betriebes zur Folge hätte, darf nur mit
Zustimmung zugeteilt werden. `ja` heißt: die Zuteilung ist nach diesem Satz nicht ausgeschlossen. -/
def zuteilbar (stichtag : Datum) (vollstaendigeUmstellung : Wertung) (zustimmung : Bool) : Wertung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then (vollstaendigeUmstellung.nicht).oder (.ofBool zustimmung) else .offen

/-- § 25 Abs 3: Geldabfindung statt Grund (Ermessen). **Annahme:** Die Zustimmung deckt nach § 25 Abs 5 auch die Höhe und ist in
einer Niederschrift festgehalten. -/
def geldabfindungKtn (stichtag : Datum) (partei rechtsinhaber : Bool) : Option Geldabfindung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then some (geldabfindung false partei rechtsinhaber) else none

/-- § 25 Abs 6 Satz 1: Aufzuteilen, wenn es dem Zweck dient und mindestens ein Miteigentümer es beantragt. -/
def aufzuteilen (stichtag : Datum) (dientZweck : Wertung) (antraege : Nat) : Wertung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then dientZweck.und (.ofBool (decide (0 < antraege))) else .offen

/-- § 25 Abs 6 Satz 2: Zu vereinigen, wenn es dem Zweck dient und alle betroffenen Parteien es begehren. -/
def zuVereinigen (stichtag : Datum) (dientZweck : Wertung) (alleBegehren : Bool) : Wertung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then dientZweck.und (.ofBool alleBegehren) else .offen

/-- § 25 Abs 8: höchstens fünf Prozent Unterschied; `offen` vor dem 8. August 1979. `anspruch` ist der Abfindungsanspruch nach Abzug der Geldabfindung und der Grundaufbringung (§ 25 Abs 7), nicht der volle Anspruch. -/
def unterschiedOk (stichtag : Datum) (anspruch wert : Nat) : Wertung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then .ofBool (unterschiedZulaessig anspruch wert) else .offen

/-- § 25 Abs 9: Verhältnis von Fläche zu Wert mit dem Fünftel. -/
def verhaeltnisOk (stichtag : Datum) (flaecheAlt wertAlt flaecheNeu wertNeu : Nat) (unvermeidlich : Wertung) : Option Wertung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then verhaeltnis flaecheAlt wertAlt flaecheNeu wertNeu unvermeidlich else none

/-! ## § 31: vorläufige Übernahme -/

/-- Voraussetzungen der vorläufigen Übernahme nach § 31 Abs 1 Z 1 bis 4 und das Zustimmungsergebnis. -/
structure Uebernahme where
  /-- Einleitungssatz: Der Plan der gemeinsamen Anlagen ist erlassen. -/
  planErlassen : Bool
  /-- Einleitungssatz: Der Zusammenlegungsplan ist noch nicht in Rechtskraft. -/
  vorRechtskraftDesPlanes : Bool
  /-- Z 1: zur zweckmäßigen Bewirtschaftung erforderlich. -/
  erforderlich : Wertung := .offen
  /-- Z 2: Besitzstandsausweis und Bewertungsplan sind in Rechtskraft. -/
  ausweisUndPlanRechtskraeftig : Bool
  /-- Z 3: Bewirtschaftung ohne besondere Aufwendungen möglich. -/
  ohneBesondereAufwendungen : Wertung := .offen
  /-- Z 4: abgesteckt, erläutert, auf Verlangen vorgezeigt, Gelegenheit zur Stellungnahme. -/
  abgestecktUndGehoert : Bool
  /-- Z 5: Zustimmende. -/
  zustimmend : Nat
  /-- Z 5: Ablehnende. -/
  ablehnend : Nat
  /-- Z 5: ohne Erklärung. -/
  schweigend : Nat

/-- § 31 Abs 1: Die Agrarbehörde kann die vorläufige Übernahme anordnen (`ja` heißt: sie darf). `offen` vor dem 1. Jänner 2014. -/
def uebernahmeZulaessig (stichtag : Datum) (u : Uebernahme) : Wertung :=
  if gilt ⟨2014, 1, 1⟩ stichtag then
    (Wertung.ofBool (u.planErlassen && u.vorRechtskraftDesPlanes)).und (u.erforderlich.und ((Wertung.ofBool u.ausweisUndPlanRechtskraeftig).und (u.ohneBesondereAufwendungen.und
      ((Wertung.ofBool u.abgestecktUndGehoert).und
        (.ofBool (AustrianLawLean.Flurverfassung.Zustimmung.zweiDrittelZustimmung u.zustimmend u.ablehnend u.schweigend))))))
  else .offen

/-- Muster: alle Voraussetzungen erfüllt, drei Parteien ohne ausdrückliche Zustimmung. -/
def musterUebernahme : Uebernahme :=
  { planErlassen := true, vorRechtskraftDesPlanes := true, erforderlich := .ja, ausweisUndPlanRechtskraeftig := true, ohneBesondereAufwendungen := .ja, abgestecktUndGehoert := true,
    zustimmend := 0, ablehnend := 0, schweigend := 3 }

/-! ## § 19 Abs 3, § 32: Anträge und Begehren -/

/-- § 19 Abs 3: Antrag auf Neubewertung binnen zwei Monaten nach der Übernahme (bei der Agrarbehörde). -/
def neubewertungRechtzeitig (uebernahme antrag : Datum) : Option Wertung :=
  if gilt ⟨2014, 1, 1⟩ uebernahme then antragRechtzeitig uebernahme antrag else none

/-- § 32 Abs 1 und 2: Begehren an den früheren Eigentümer binnen zwei Monaten (Wertausgleichung wegen Wertverminderung oder
Vergütung wegen Nichterfüllung der Übergangsverfügungen). -/
def begehrenFrist (uebernahme tag : Datum) : Option Wertung :=
  if gilt ⟨1979, 8, 8⟩ uebernahme then
    some (begehrenRechtzeitig uebernahme tag) else none

/-! ## § 28a: Schadenersatz -/

/-- § 28a Abs 1: Schadenersatz bei gesetzwidriger Abfindung, Beschwerde innerhalb von vier Wochen ab Rechtskraft. -/
def schadenersatz (gesetzwidrig : Wertung) (rechtskraft beschwerde : Datum) : Option Wertung :=
  if !gilt ⟨2014, 1, 1⟩ rechtskraft then none
  else if gesetzwidrig == .nein then some .nein
  else some (gesetzwidrig.und (if Datum.lt beschwerde rechtskraft then .offen else vierWochenRechtzeitig rechtskraft beschwerde))

/-! ## § 35: Pacht und Miete -/

/-- § 35 Abs 2 und 4: Frist zur Kündigung ab Rechtskraft (Pacht drei Monate, Miete ein Monat). -/
def kuendigungsfrist (miete : Bool) (rechtskraft kuendigung : Datum) : Option Wertung :=
  if gilt ⟨2014, 1, 1⟩ rechtskraft then
    some (if Datum.lt kuendigung rechtskraft then .offen
      else kuendigungRechtzeitig (if miete then 1 else 3) rechtskraft kuendigung) else none

/-- § 35 Abs 2 und 4: Ende des Vertrages nach der Kündigung (setzt eine fristgerechte Kündigung voraus, siehe
`kuendigungsfrist`; die Funktion prüft das nicht). -/
def vertragsende (miete : Bool) (kuendigung laufendEnde : Datum) (vereinbart : Option Datum) : Option Ende :=
  if gilt ⟨2014, 1, 1⟩ kuendigung then vertragsEnde (if miete then 1 else 3) kuendigung laufendEnde vereinbart else none

/-! ## Sätze und Beispiele -/

/-- Voraussetzungen der Übernahme: ohne Plan der gemeinsamen Anlagen und nach Rechtskraft des Zusammenlegungsplanes nicht. -/
example : uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with planErlassen := false } = .nein ∧
    uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with vorRechtskraftDesPlanes := false } = .nein := by decide

/-- Rechtskraft 21. 12. 2019: das Ende rückt in die Aussetzung 2020; ob der 24. März noch reicht, ist offen. -/
example : kuendigungsfrist false ⟨2019, 12, 21⟩ ⟨2020, 3, 24⟩ = some .offen := by decide +kernel


/-- Eine vollständige Umstellung braucht die Zustimmung; ohne Umstellung ist die Zuteilung nach diesem Satz frei; bei offener
Wertung ohne Zustimmung offen. -/
theorem umstellung_nur_mit_zustimmung :
    zuteilbar ⟨2026, 12, 25⟩ .ja false = .nein ∧ zuteilbar ⟨2026, 12, 25⟩ .ja true = .ja ∧
      zuteilbar ⟨2026, 12, 25⟩ .nein false = .ja ∧ zuteilbar ⟨2026, 12, 25⟩ .offen false = .offen ∧
      zuteilbar ⟨1979, 8, 7⟩ .nein true = .offen := by decide

/-- Schweigen allein genügt (§ 31 Abs 1 Z 5); ohne Rechtskraft des Bewertungsplans nicht. -/
theorem uebernahme_nur_schweigende_ktn :
    uebernahmeZulaessig ⟨2026, 12, 25⟩ musterUebernahme = .ja ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with ausweisUndPlanRechtskraeftig := false } = .nein ∧
      uebernahmeZulaessig ⟨2013, 12, 31⟩ musterUebernahme = .offen := by decide

example : geldabfindungKtn ⟨2026, 12, 25⟩ true true = some .ermessen ∧ geldabfindungKtn ⟨1979, 8, 7⟩ true true = none ∧
    aufzuteilen ⟨2026, 12, 25⟩ .ja 1 = .ja ∧ aufzuteilen ⟨2026, 12, 25⟩ .ja 0 = .nein ∧
    zuVereinigen ⟨2026, 12, 25⟩ .ja false = .nein := by decide

example : unterschiedOk ⟨2026, 12, 25⟩ 800000 840000 = .ja ∧ unterschiedOk ⟨2026, 12, 25⟩ 800000 759999 = .nein ∧
    verhaeltnisOk ⟨2026, 12, 25⟩ 2000 500 2400 500 .offen = some .offen ∧
    verhaeltnisOk ⟨2026, 12, 25⟩ 2000 500 2401 500 .ja = some .nein := by decide

/-- Zwei Monate nach dem 5. Juli 2026 enden rechnerisch am Samstag: am Montag ist es nach beiden Regeln noch rechtzeitig. -/
example : begehrenFrist ⟨2026, 7, 5⟩ ⟨2026, 9, 7⟩ = some .ja ∧ begehrenFrist ⟨2026, 7, 5⟩ ⟨2026, 9, 8⟩ = some .nein ∧
    neubewertungRechtzeitig ⟨2026, 7, 5⟩ ⟨2026, 9, 7⟩ = some .ja := by decide +kernel

example : schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧ schadenersatz .offen ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .offen ∧
    schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧ kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by decide +kernel

/-- Kündigt man am 1. Oktober 2026 bei Pachtjahr bis 30. Juni 2027, endet die Pacht mit dem 30. Juni 2027. -/
example : vertragsende false ⟨2026, 10, 1⟩ ⟨2027, 6, 30⟩ none = some (.am (Datum.toTag ⟨2027, 6, 30⟩)) := by decide +kernel
/-- Fristen, die in die Aussetzung 2020 fallen, werden nur dazwischen offengelassen. -/
example : schadenersatz .ja ⟨2020, 3, 2⟩ ⟨2020, 4, 30⟩ = some .offen ∧ schadenersatz .ja ⟨2020, 3, 2⟩ ⟨2020, 3, 30⟩ = some .ja ∧
    schadenersatz .ja ⟨2020, 3, 2⟩ ⟨2021, 3, 1⟩ = some .nein ∧ neubewertungRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 2, 10⟩ = some .ja ∧
    neubewertungRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 4, 30⟩ = some .offen ∧ begehrenFrist ⟨2020, 3, 2⟩ ⟨2020, 4, 30⟩ = some .ja ∧
    begehrenFrist ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩ = some .offen ∧ kuendigungsfrist false ⟨2020, 2, 3⟩ ⟨2020, 3, 3⟩ = some .ja ∧
    neubewertungRechtzeitig ⟨2020, 5, 4⟩ ⟨2020, 7, 6⟩ = some .ja := by decide +kernel

/-! Grenztage und Zweige. -/

example : aufzuteilen ⟨1979, 8, 8⟩ .ja 1 = .ja ∧ aufzuteilen ⟨1979, 8, 7⟩ .ja 1 = .offen := by decide
example :
    uebernahmeZulaessig ⟨2014, 1, 1⟩ musterUebernahme = .ja ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with abgestecktUndGehoert := false } = .nein ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with ohneBesondereAufwendungen := .nein } = .nein ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with erforderlich := .nein } = .nein := by decide
example : neubewertungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = some .ja ∧ neubewertungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none := by
  decide +kernel
example : begehrenFrist ⟨1979, 8, 8⟩ ⟨1979, 8, 8⟩ = some .offen ∧ begehrenFrist ⟨1979, 8, 7⟩ ⟨1979, 8, 8⟩ = none := by decide +kernel

example :
    schadenersatz .ja ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧ schadenersatz .ja ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none ∧
      schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 5, 29⟩ = some .offen ∧ schadenersatz .nein ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .nein ∧
      schadenersatz .offen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .offen := by decide +kernel

example :
    kuendigungsfrist false ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧ kuendigungsfrist false ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ = none ∧
      kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧ kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 2, 27⟩ = some .offen ∧
      kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by decide +kernel

end AustrianLawLean.KtnFLG.Abfindung
