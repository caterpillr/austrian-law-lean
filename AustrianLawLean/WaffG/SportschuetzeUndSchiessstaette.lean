import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Sportschütze und Schießstätte (§§ 11b, 14 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 11b (`NOR40211240`) in Kraft ab 1. Jänner 2019. § 14 (`NOR40271902`) in Kraft ab 28. April 2026.

* **Sportschütze** ist, wer ordentliches Mitglied eines Sportschützenvereins ist und nach Bestätigung des Vereins regelmäßig schießt oder an Wettbewerben teilnimmt.
* **Regelmäßig** heißt: mindestens zwölf Monate lang im Schnitt einmal im Monat, oder drei Wettbewerbe in den letzten zwölf Monaten.
* **Auf genehmigten Schießstätten** gelten die Regeln über Überlassen, Besitz und Führen von Schusswaffen nicht. Ein Waffenverbot gilt auch dort.
* **Jagdausbildung:** Dieselbe Ausnahme gilt in anerkannten Kursen. Scharf geschossen wird nur auf genehmigten Schießstätten.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 11b und 14 WaffG.

* **VwGH Ra 2024/03/0112** (`ECLI:AT:VWGH:2025:RA2024030112.L07`): Für die drei Wettbewerbe in zwölf Monaten kommt es »auf den Zeitpunkt der Entscheidung der Behörde« an, nach einer Beschwerde auf den der Entscheidung des Gerichts.
* **VwGH Ro 2020/03/0001** (`ECLI:AT:VWGH:2020:RO2020030001.J05`): § 11b zählt nur, wo das Gesetz »ausdrücklich auf die Ausübung des Schießsports im Sinne des § 11b WaffG 1996 oder auf den Begriff des Sportschützen Bezug nimmt«. Wer mehr Waffen will, muss auch zeigen, dass er sie für den Sport braucht.
* **VwGH Ra 2024/03/0036** (`ECLI:AT:VWGH:2025:RA2024030036.L05`): Abs 4 wurde für halbautomatische Schusswaffen mit großem Magazin geschaffen.
* **VwGH 2008/03/0061** (Dokumentnummer `JWR_2008030061_20110908X02`): Wer eine Waffenbesitzkarte hat und außerhalb genehmigter Schießstätten üben will, muss selbst für die sichere Verwahrung sorgen.

## Befunde

* **Auch nach drei Monaten möglich** (`waffg_sportschuetze`): Mit drei Wettbewerben braucht es kein volles Jahr.
* **Kleine Vereine** (`waffg_sportverein`): Mit 34 Mitgliedern reicht es nur über den Landesschützenverband.
* **Schießen ohne Waffenbesitzkarte** (`waffg_schiessstaette`) ist auf einer genehmigten Schießstätte erlaubt, auch unter 18. Hinter dem eigenen Haus nicht.
* **Für Jugendliche** sind am Schießstand die Eltern oder sonst der gesetzliche Vertreter für die Verwahrung verantwortlich, außer ein berechtigter Erwachsener übernimmt das (`waffg_verantwortung_schiessstaette`).

## Auslegung

* **Durchschnitt:** Das Gesetz sagt nicht, ob der Durchschnitt über die ganze Mitgliedschaft oder über die letzten zwölf Monate zu rechnen ist. Das Modell rechnet beides. Führt es zu verschiedenen Ergebnissen, etwa nach einer langen Pause, antwortet es `offen`.
* **Genehmigung:** Nach der Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) genügt eine gewerbe-, veranstaltungs- oder baurechtliche Genehmigung der Schießstätte.
* **Besitz von Munition:** § 14 nennt bei Munition nur Überlassen und Erwerb. Wer Munition übernimmt, erwirbt und besitzt sie zugleich; das Modell trennt das nicht.
* **Drittstaatsangehörige:** § 14 lässt auf Schießstätten nur die Waffenverbote nach §§ 12 und 13 ausdrücklich weiter gelten, § 11a nennt er nicht. Das spricht dafür, dass § 11a beim Schießen dort nicht gilt. Dagegen spricht, dass auch § 11a Waffen verbietet. Entscheidungen dazu wurden nicht gefunden, das Modell antwortet `offen` (`Rahmen.verbot11a`).
* **Verantwortung:** Nach dem Ausschussbericht (AB 204 BlgNR XXVIII. GP) kann sie auch der Betreiber der Schießstätte übernehmen, wenn er selbst Waffenbesitzkarte, Waffenpass oder Jagdkarte hat.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 11b gilt seit 1. Jänner 2019. § 14 gilt so seit 28. April 2026; neu sind Abs 2 und 3. In Abs 1 war bis dahin nur Munition für Faustfeuerwaffen ausgenommen.

## Nicht modelliert

* Wie viele Waffen ein Sportschütze haben darf (§ 23, siehe `WaffG.AnzahlStufen`) und die Ausnahmebewilligung für verbotene Waffen (§ 17 Abs 3).
* Wie eine Schießstätte genehmigt wird und was ihre Ordnung verlangt.
* Mieten einer Waffe außerhalb der Schießstätte und der Weg dorthin; siehe `WaffG.BesitzUndFuehren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11b, 14 WaffG, VwGH Ra 2024/03/0112, Ra 2024/03/0036, Ro 2020/03/0001, 2008/03/0061 | `waffg_sportverein`, `waffg_sportschuetze`, `waffg_sportschuetze_kategorie_a`, `waffg_schiessstaette`, `waffg_waffenverbot_ueberall`, `waffg_jagdausbildung`, `waffg_verantwortung_schiessstaette`

namespace AustrianLawLean.WaffG.SportschuetzeUndSchiessstaette

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Sportschütze (§ 11b) -/

/-- Ein Verein. -/
structure Verein where
  /-- Verein nach dem Vereinsgesetz 2002. -/
  nachVereinsgesetz : Bool
  /-- Mitglied im Landesschützenverband des Bundeslandes, in dem er seinen Sitz hat. -/
  imLandesschuetzenverband : Bool
  ordentlicheMitglieder : Nat
  /-- Mitglieder nehmen mindestens einmal im Jahr an einem internationalen Wettbewerb teil oder an einem nationalen über mindestens fünf Bundesländer. -/
  jaehrlichGrosserWettbewerb : Bool
  deriving DecidableEq, Repr

/-- § 11b Abs 2: Ist es ein Sportschützenverein?
    * @key p11b/abs2 -/
def Verein.sportschuetzenverein (v : Verein) : Bool :=
  v.nachVereinsgesetz && (v.imLandesschuetzenverband || (decide (35 ≤ v.ordentlicheMitglieder) && v.jaehrlichGrosserWettbewerb))

/-- Ein Mitglied und sein Sport. -/
structure Schuetze where
  verein : Verein
  ordentlichesMitglied : Bool
  /-- Der Vereinsvorstand oder wer den Verein sonst vertritt, bestätigt die Regelmäßigkeit. -/
  vereinBestaetigt : Bool
  /-- Volle Monate, seit denen er als Mitglied schießt. -/
  monate : Nat
  /-- Schießtermine in dieser ganzen Zeit. -/
  termine : Nat
  /-- Davon in den letzten zwölf Monaten. -/
  termineLetztesJahr : Nat
  /-- Teilnahmen an Schießwettbewerben in den letzten zwölf Monaten. -/
  wettbewerbe : Nat
  deriving DecidableEq, Repr

/-- § 11b Abs 3: Schießt er regelmäßig? Im Durchschnitt einmal im Monat über mindestens zwölf Monate, oder drei Wettbewerbe in zwölf Monaten.
    `offen`, wenn der Durchschnitt über die ganze Zeit und der über das letzte Jahr verschieden ausgehen.
    * @key p11b/abs3 -/
def Schuetze.regelmaessig (s : Schuetze) : Wertung :=
  if 3 ≤ s.wettbewerbe then ja
  else if s.monate < 12 then nein
  else
    let ganzeZeit := decide (s.monate ≤ s.termine)
    let letztesJahr := decide (12 ≤ s.termineLetztesJahr)
    if ganzeZeit && letztesJahr then ja else if ganzeZeit || letztesJahr then offen else nein

/-- § 11b Abs 1: Ist er Sportschütze im Sinn des Gesetzes?
    * @key p11b/abs1 -/
def Schuetze.sportschuetze (s : Schuetze) : Wertung := und (ofBool (s.verein.sportschuetzenverein && s.ordentlichesMitglied && s.vereinBestaetigt)) s.regelmaessig

/-- § 11b Abs 4: Gilt das auch mit einer Waffe der Kategorie A? Dafür muss ein österreichischer Verband, der international vertreten ist, bestätigen, dass eine anerkannte Disziplin sie braucht.
    * @key p11b/abs4 -/
def Schuetze.sportschuetzeKategorieA (s : Schuetze) (verbandBestaetigt : Bool) : Wertung := und (ofBool verbandBestaetigt) s.sportschuetze

/-! ### Schießstätte (§ 14) -/

/-- Wo geschossen oder mit der Waffe geübt wird. -/
inductive Rahmen where
  /-- Schießstätte. `genehmigt`: von einer Behörde, auch gewerbe-, bau- oder veranstaltungsrechtlich. -/
  | schiessstaette (genehmigt : Bool)
  /-- Jagdausbildung außerhalb einer genehmigten Schießstätte. `anerkannt`: vom Landesjagdverband oder von der Jagdbehörde abgehalten oder anerkannt. -/
  | jagdausbildung (anerkannt : Bool)
  /-- Privates Grundstück, Wald, Steinbruch. -/
  | sonst
  deriving DecidableEq, Repr

/-- Eine Regel des Waffengesetzes. -/
inductive Regel where
  /-- Überlassen, Besitz und Führen von Schusswaffen, etwa die Pflicht zur Waffenbesitzkarte oder das Verbot unter 18. -/
  | schusswaffen
  /-- Überlassen und Erwerb von Munition. -/
  | munition
  /-- Waffenverbot (§§ 12 und 13). -/
  | waffenverbot
  /-- Sichere Verwahrung (§ 15). -/
  | verwahrung
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 3: Ist man hier beim Schießen oder Üben von den Regeln für den Besitz befreit? -/
def Rahmen.befreit : Rahmen → Bool
  | .schiessstaette genehmigt => genehmigt
  | .jagdausbildung anerkannt => anerkannt
  | .sonst => false

/-- § 14 Abs 1 und 3: Gilt die Regel hier?
    * @key p14/abs1
    * @key p14/abs3 -/
def Regel.gilt (r : Regel) (ort : Rahmen) : Bool :=
  match r with
  | .schusswaffen | .munition => !ort.befreit
  | .waffenverbot | .verwahrung => true

/-- § 14 Abs 1 und 3: Gilt das Verbot für bestimmte Drittstaatsangehörige (§ 11a) hier auch beim Schießen? Auf genehmigten Schießstätten ist das nicht geklärt. -/
def Rahmen.verbot11a (ort : Rahmen) : Wertung := if ort.befreit then offen else ja

/-- § 14 Abs 3: Darf in der Jagdausbildung hier scharf geschossen werden? Nur auf einer genehmigten Schießstätte. -/
def Rahmen.scharferSchussInAusbildung : Rahmen → Bool
  | .schiessstaette genehmigt => genehmigt
  | _ => false

/-- Wer für die sichere Verwahrung sorgt, wenn Jugendliche schießen. -/
inductive Verantwortlich where
  | gesetzlicherVertreter
  | andererErwachsener
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Wer trägt die Verantwortung? `uebernimmt`: Ein anderer Erwachsener übernimmt sie. `berechtigt`: Er hat Waffenbesitzkarte, Waffenpass oder gültige Jagdkarte.
    * @key p14/abs2 -/
def verantwortlich (uebernimmt berechtigt : Bool) : Verantwortlich := if uebernimmt && berechtigt then .andererErwachsener else .gesetzlicherVertreter

/-! ### Sätze -/

/-- Kleiner Verein ohne Verband, 34 Mitglieder. -/
def kleinerVerein : Verein := { nachVereinsgesetz := true, imLandesschuetzenverband := false, ordentlicheMitglieder := 34, jaehrlichGrosserWettbewerb := true }

/-- Seit einem Jahr Mitglied, zwölf Termine, keine Wettbewerbe. -/
def einJahrDabei : Schuetze := { verein := { kleinerVerein with ordentlicheMitglieder := 35 }, ordentlichesMitglied := true, vereinBestaetigt := true, monate := 12, termine := 12, termineLetztesJahr := 12, wettbewerbe := 0 }

/-- Befund: Ohne Landesschützenverband braucht ein Verein 35 ordentliche Mitglieder und jedes Jahr einen großen Wettbewerb. -/
theorem waffg_sportverein :
    kleinerVerein.sportschuetzenverein = false ∧ { kleinerVerein with ordentlicheMitglieder := 35 }.sportschuetzenverein = true ∧ { kleinerVerein with imLandesschuetzenverband := true }.sportschuetzenverein = true ∧
    { kleinerVerein with ordentlicheMitglieder := 35, jaehrlichGrosserWettbewerb := false }.sportschuetzenverein = false ∧ { kleinerVerein with imLandesschuetzenverband := true, nachVereinsgesetz := false }.sportschuetzenverein = false := by
  decide

/-- Befund: Zwölf Termine in zwölf Monaten reichen, elf nicht. Mit drei Wettbewerben braucht es das Jahr nicht. Wer früher viel und im letzten Jahr kaum geschossen hat, bekommt keine klare Antwort. -/
theorem waffg_sportschuetze :
    einJahrDabei.sportschuetze = ja ∧ { einJahrDabei with termine := 11, termineLetztesJahr := 11 }.sportschuetze = nein ∧ { einJahrDabei with monate := 11 }.sportschuetze = nein ∧
    { einJahrDabei with monate := 36, termine := 36, termineLetztesJahr := 0 }.sportschuetze = offen ∧ { einJahrDabei with monate := 24, termine := 23, termineLetztesJahr := 12 }.sportschuetze = offen ∧ { einJahrDabei with monate := 24, termine := 23, termineLetztesJahr := 11 }.sportschuetze = nein ∧
    { einJahrDabei with monate := 2, termine := 2, termineLetztesJahr := 2, wettbewerbe := 3 }.sportschuetze = ja ∧ { einJahrDabei with monate := 2, termine := 2, termineLetztesJahr := 2, wettbewerbe := 2 }.sportschuetze = nein ∧
    { einJahrDabei with vereinBestaetigt := false }.sportschuetze = nein ∧ { einJahrDabei with ordentlichesMitglied := false }.sportschuetze = nein ∧ { einJahrDabei with verein := kleinerVerein }.sportschuetze = nein := by
  decide

/-- Für Kategorie A braucht es zusätzlich die Bestätigung eines Verbandes. -/
theorem waffg_sportschuetze_kategorie_a (s : Schuetze) : s.sportschuetzeKategorieA true = s.sportschuetze ∧ s.sportschuetzeKategorieA false = nein := by
  simp only [Schuetze.sportschuetzeKategorieA]
  cases s.sportschuetze <;> decide

/-- Befund: Auf einer genehmigten Schießstätte darf man ohne Waffenbesitzkarte schießen. Ein Waffenverbot gilt auch dort. Ob das Verbot nach § 11a dort gilt, ist offen. Hinter dem eigenen Haus gelten alle Regeln. -/
theorem waffg_schiessstaette :
    Regel.schusswaffen.gilt (.schiessstaette true) = false ∧ Regel.munition.gilt (.schiessstaette true) = false ∧ Regel.waffenverbot.gilt (.schiessstaette true) = true ∧ Regel.verwahrung.gilt (.schiessstaette true) = true ∧
    Regel.schusswaffen.gilt (.schiessstaette false) = true ∧ Regel.schusswaffen.gilt .sonst = true ∧ Regel.munition.gilt .sonst = true ∧
    (Rahmen.schiessstaette true).verbot11a = offen ∧ Rahmen.sonst.verbot11a = ja := by
  decide

/-- Ein Waffenverbot gilt überall. -/
theorem waffg_waffenverbot_ueberall (ort : Rahmen) : Regel.waffenverbot.gilt ort = true := rfl

/-- Befund: Im Jagdkurs darf man die Waffe auch im Kursraum halten, scharf schießen aber nur auf einer genehmigten Schießstätte. -/
theorem waffg_jagdausbildung :
    Regel.schusswaffen.gilt (.jagdausbildung true) = false ∧ Regel.schusswaffen.gilt (.jagdausbildung false) = true ∧ (Rahmen.jagdausbildung true).scharferSchussInAusbildung = false ∧
    (Rahmen.schiessstaette true).scharferSchussInAusbildung = true ∧ (Rahmen.schiessstaette false).scharferSchussInAusbildung = false ∧ Rahmen.sonst.scharferSchussInAusbildung = false := by
  decide

/-- Befund: Für Jugendliche sind die Eltern oder sonst der gesetzliche Vertreter für die Verwahrung verantwortlich, außer ein Erwachsener mit Waffendokument oder Jagdkarte übernimmt das. -/
theorem waffg_verantwortung_schiessstaette :
    verantwortlich true true = .andererErwachsener ∧ verantwortlich true false = .gesetzlicherVertreter ∧ verantwortlich false true = .gesetzlicherVertreter := by
  decide

end AustrianLawLean.WaffG.SportschuetzeUndSchiessstaette
