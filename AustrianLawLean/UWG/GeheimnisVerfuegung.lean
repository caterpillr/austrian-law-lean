import AustrianLawLean.UWG.VerfahrenUndVeroeffentlichung
import AustrianLawLean.UWG.Geschaeftsgeheimnis
import AustrianLawLean.EO.Verfuegungsbewilligung391

/-!
# Geschäftsgeheimnis: sofort stoppen mit einstweiliger Verfügung (§§ 26i und 26j UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 26i (`NOR40212415`), § 26j (`NOR40212416`).

* **Wem ein Geschäftsgeheimnis gestohlen wurde,** kann vor dem Urteil ein vorläufiges Verbot bekommen.
* **Er muss drei Dinge glaubhaft machen:** Es ist ein Geheimnis, es gehört ihm, und es wurde verletzt oder das droht. Zahlt er stattdessen eine Sicherheit, reicht das nicht.
* **Auch Beweise** kann er so sichern lassen, zum Beispiel E-Mails auf einem Server.
* **Statt des Verbots** kann das Gericht dem Gegner erlauben, das Wissen gegen eine Sicherheit weiter zu nutzen, aber nie, es weiterzuerzählen.
* **Wer zu Unrecht eine Verfügung erwirkt hat,** muss den Schaden ersetzen.

## Rechtsprechung

Abfrage am 25. Dezember 2026: nach Norm zu §§ 26i und 26j keine Rechtssätze (Justiz, VwGH, VfGH); im Volltext vier Entscheidungen zu ‚§ 26i UWG‘. Dazu kommt 4 Ob 182/20y, die der Suchbegriff nicht findet. Die vier sind gelesen (rechtliche Beurteilung), von 4 Ob 182/20y die Rn 29.

* **OGH 4 Ob 182/20y,** Rn 29: »Einer Gefährdungsbescheinigung bedarf es nicht (§ 26i Abs 1 iVm § 24 UWG).«
* **OGH 4 Ob 195/24s** (Antrag auf Beweissicherung), Rn 11: Der Inhaber trägt »die Behauptungs- und Beweislast, dass er die erforderlichen Maßnahmen gesetzt hat«. Rn 13: Scheidet ein Mitarbeiter aus, muss sein Zugang zum IT-System »unverzüglich gesperrt werden«. Dort konnte eine frühere Mitarbeiterin noch Monate später unbeschränkt zugreifen und wurde auch nicht an die Verschwiegenheit erinnert (Rn 16). Das Geheimnis war nicht angemessen geschützt, der Antrag blieb ohne Erfolg.
* **LG Feldkirch 4 R 64/25x** (zweite Instanz): Sollen Beweise gesichert werden, muss der Antragsteller glaubhaft machen, dass »eine konkrete Gefahr der Vernichtung, Beeinträchtigung oder Verheimlichung von Beweismitteln« besteht. Dass man Daten immer leicht löschen kann, genügt nicht. Eine Entscheidung des OGH dazu ist nicht gefunden.
* **OLG Wien 7 Ra 68/26k** (zweite Instanz): Ohne Bescheinigung der Gefahr geht es nur bei Ansprüchen nach dem UWG. Wer sich auf den Vertrag stützt, etwa auf eine Klausel über Verschwiegenheit, muss die Gefahr nach § 381 EO bescheinigen.
* **OGH RS0005834, RS0078908** (zu § 396 EO): Ein bloßes Verbot ist schon mit der Zustellung an den Gegner vollzogen. Die Frist von einem Monat zählt daher nur, wenn der Antragsteller für den Vollzug zuerst etwas leisten muss, etwa eine Sicherheit. Das rechnet `EO.Verfuegungsbewilligung391`.
* **OGH 9 ObA 7/20z:** Ein zu ungenauer Antrag wird nach ständiger Rechtsprechung nicht verbessert. Ob das bei § 26i anders ist, lässt der OGH offen.

**Materialien** (Auslegungshilfe): ErläutRV 375 BlgNR XXVI. GP zu § 26i: § 24 ‚ist zu beachten‘; eine Verfügung geht auch ohne Gefahr nach § 381 EO. Für die Sicherung von Beweisen sagen sie dazu nichts. Abs 2 weicht bewusst von § 396 EO ab, weil die Richtlinie die Frist von einem Monat nicht kennt.

## Befunde

* **Ohne Bescheinigung keine Verfügung, auch nicht gegen Geld** (`uwg_verfuegung_geheimnis`): Bei anderen Ansprüchen kann eine Sicherheit das ersetzen (§ 390 EO).
* **Für das Verbot braucht es keine besondere Gefahr, für Beweise nach der einzigen Entscheidung schon** (`uwg_verfuegung_beweise`).
* **Weiter nutzen ja, weitergeben nein** (`uwg_sicherheit_statt_verbot`).
* **Die Monatsfrist des § 396 EO gilt hier nie** (`uwg_verfuegung_vollziehen`): Sonst kann sie nach der Rechtsprechung nur schaden, wenn der Antragsteller zuerst etwas leisten muss, etwa eine Sicherheit. Ein bloßes Verbot verfällt auch sonst nicht.
* **Wird das Geheimnis bekannt, fällt die Verfügung** (`uwg_verfuegung_aufheben`), aber nicht, wenn der Gegner es selbst ausgeplaudert hat.
* **Schadenersatz ohne Schuld** (`uwg_verfuegung_ersatz`): Der Text verlangt kein Verschulden des Antragstellers.

## Auslegung

* **„kann … gesichert werden“** (§ 26i Abs 1): `besteht` heißt, das Gericht darf die Verfügung erlassen. Welches Mittel passt, entscheidet es nach § 26j Abs 2.
* **§ 26j Abs 2:** Ist die Verfügung unverhältnismäßig, ist sie `ausgeschlossen`.
* **Beweise sichern ohne konkrete Gefahr:** § 26i verweist auf § 24, und der gilt für Unterlassung. Das LG Feldkirch verlangt daher die Gefahr. Weil der OGH das nicht entschieden hat, antwortet das Modell `offen`.
* **§ 26j Abs 5 „hinfällig“:** Es genügt eine Handlung oder Unterlassung des Antragstellers. Ob er daran schuld ist, ist gleich.

## Zeitlicher Bereich

* §§ 26i und 26j gelten seit 29. Jänner 2019. Für Tage davor sagen sie nichts; damals galt nur § 24.

## Nicht modelliert

* @nicht-modelliert p26i/abs1/s1/satz1: Verweis auf §§ 379 bis 402 EO; diese rechnen die Module unter `EO`.
* @nicht-modelliert p26i/abs1/s1/satz3: Vertraulichkeit im Verfahren, siehe `GeheimnisAnsprueche.Aktenteil.einsicht`.
* @nicht-modelliert p26i/abs1/z1-3: Welches Mittel das Gericht wählt (Verbot der Nutzung, Verbot der Produkte, Beschlagnahme); die Liste ist nur beispielhaft.
* Höhe der Sicherheit und des Ersatzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26i, 26j UWG, OGH 4 Ob 195/24s, LG Feldkirch 4 R 64/25x (einstweilige Verfügung bei Geschäftsgeheimnissen: Bescheinigung, Sicherheit statt Verbot, Vollziehung nach mehr als einem Monat, Aufhebung, Ersatz) | `uwg_verfuegung_geheimnis`, `uwg_verfuegung_beweise`, `uwg_sicherheit_statt_verbot`, `uwg_verfuegung_vollziehen`, `uwg_verfuegung_aufheben`, `uwg_verfuegung_ersatz`

namespace AustrianLawLean.UWG.GeheimnisVerfuegung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.EO.Verfuegungsbewilligung391 (Beginn396 vollzug396)

/-! ## Voraussetzungen (§ 26i Abs 1 und 3, § 26j Abs 1 bis 3) -/

/-- Was der Antragsteller glaubhaft gemacht hat (§ 26j Abs 1). -/
structure Bescheinigung where
  /-- Z 1: Es ist ein Geschäftsgeheimnis (`Geschaeftsgeheimnis.Offenlegung.istGeschaeftsgeheimnis`). -/
  geheimnis : Wertung
  /-- Z 2: Er ist der Inhaber. -/
  inhaber : Wertung
  /-- Z 3: Es wurde rechtswidrig erworben, genutzt oder offengelegt, oder das droht. -/
  verletzung : Wertung
  deriving DecidableEq, Repr

/-- Was die Verfügung sichern soll. -/
inductive Ziel where
  /-- Der Gegner soll das Geheimnis nicht erwerben, nutzen oder offenlegen. -/
  | unterlassung
  /-- Beweise sollen nicht verschwinden. `gefahr`: Es ist bescheinigt, dass das konkret droht. -/
  | beweise (gefahr : Wertung)
  deriving DecidableEq, Repr

/-- § 26i Abs 1 und § 26j Abs 1 bis 3: Kann das Gericht die Verfügung erlassen? `verhaeltnismaessig`: nach den besonderen Umständen. `unumkehrbar`: Was sie anordnet, lässt sich nicht rückgängig machen. Für die Unterlassung ist keine Gefahr nach § 381 EO nötig (`VerfahrenUndVeroeffentlichung.verfuegungMoeglich`). Fehlt die Bescheinigung, ist die Verfügung `ausgeschlossen` (§ 26j Abs 1 „hat zu bescheinigen“). Eine angebotene Sicherheit ersetzt sie nicht; sie ist daher keine Eingabe.
    * @key p26i/abs1/satz1, p26i/abs1/s1/satz2
    * @key p26j/abs1-3 -/
def Bescheinigung.verfuegung (b : Bescheinigung) (ziel : Ziel) (verhaeltnismaessig unumkehrbar : Wertung) : Ausgang :=
  let bescheinigt := und b.geheimnis (und b.inhaber b.verletzung)
  let ohneZiel := if bescheinigt = .nein then Ausgang.ausgeschlossen else match verhaeltnismaessig, VerfahrenUndVeroeffentlichung.verfuegungMoeglich true bescheinigt EO.Verfuegung378.musterOhneGefahr381 unumkehrbar with
    | .nein, _ => Ausgang.ausgeschlossen
    | .offen, .besteht => .offen
    | _, a => a
  match ziel with
  | .unterlassung | .beweise .ja => ohneZiel
  | .beweise _ => if ohneZiel = .besteht then .offen else ohneZiel

/-- Der frühere Angestellte nutzt die Kundenliste. Alle drei Punkte sind bescheinigt. -/
def kundenliste : Bescheinigung := ⟨.ja, .ja, .ja⟩

/-- Sind alle drei Punkte bescheinigt, ist die Verfügung möglich. Hat der Betrieb die Liste nicht angemessen geschützt, ist sie kein Geschäftsgeheimnis, und es gibt keine Verfügung. Bei anderen Ansprüchen könnte eine Sicherheit die fehlende Bescheinigung ersetzen. -/
theorem uwg_verfuegung_geheimnis :
    let ohneSchutz := { kundenliste with geheimnis := Geschaeftsgeheimnis.Offenlegung.istGeschaeftsgeheimnis { Geschaeftsgeheimnis.Offenlegung.vollstaendig with geheimhaltungsmassnahmen := .nein } }
    kundenliste.verfuegung .unterlassung .ja .nein = .besteht ∧ ohneSchutz.verfuegung .unterlassung .ja .nein = .ausgeschlossen ∧ { kundenliste with inhaber := .nein }.verfuegung .unterlassung .ja .nein = .ausgeschlossen ∧ { kundenliste with verletzung := .nein }.verfuegung .unterlassung .ja .nein = .ausgeschlossen ∧
    kundenliste.verfuegung .unterlassung .nein .nein = .ausgeschlossen ∧ kundenliste.verfuegung .unterlassung .offen .nein = .offen ∧ kundenliste.verfuegung .unterlassung .offen .ja = .ausgeschlossen ∧ kundenliste.verfuegung .unterlassung .ja .ja = .ausgeschlossen ∧ { kundenliste with verletzung := .offen }.verfuegung .unterlassung .ja .nein = .offen := by
  decide

/-- Der Betrieb will die E-Mails des Konkurrenten sichern lassen. Ist bescheinigt, dass dieser sie gerade löscht, geht das. Sonst ist es offen. Ohne Geheimnis geht es nie. -/
theorem uwg_verfuegung_beweise :
    kundenliste.verfuegung (.beweise .ja) .ja .nein = .besteht ∧ kundenliste.verfuegung (.beweise .nein) .ja .nein = .offen ∧ kundenliste.verfuegung (.beweise .offen) .ja .nein = .offen ∧ { kundenliste with geheimnis := .nein }.verfuegung (.beweise .nein) .ja .nein = .ausgeschlossen ∧ kundenliste.verfuegung (.beweise .nein) .nein .nein = .ausgeschlossen := by
  decide

/-- Was der Gegner weiter tun möchte. -/
inductive Fortsetzung where
  /-- Das Geheimnis im eigenen Betrieb nutzen. -/
  | nutzen
  /-- Es anderen offenlegen. -/
  | offenlegen
  deriving DecidableEq, Repr

/-- § 26i Abs 3: Darf ihm das Gericht das gegen eine Sicherheit erlauben, statt es zu verbieten? `verfuegung`: Ergebnis von `Bescheinigung.verfuegung`; ohne sie stellt sich die Frage nicht.
    * @key p26i/abs3 -/
def Fortsetzung.gegenSicherheit (f : Fortsetzung) (verfuegung : Ausgang) : Ausgang :=
  match f with
  | .offenlegen => .ausgeschlossen
  | .nutzen => if verfuegung = .besteht || verfuegung = .offen then verfuegung else .nichtGeregelt

/-- Der Konkurrent darf mit dem Rezept gegen Sicherheit weiter produzieren, wenn das Gericht es erlaubt. Veröffentlichen darf er es nie. -/
theorem uwg_sicherheit_statt_verbot :
    Fortsetzung.nutzen.gegenSicherheit (kundenliste.verfuegung .unterlassung .ja .nein) = .besteht ∧ Fortsetzung.offenlegen.gegenSicherheit (kundenliste.verfuegung .unterlassung .ja .nein) = .ausgeschlossen ∧ Fortsetzung.nutzen.gegenSicherheit .nichtGeregelt = .nichtGeregelt ∧ Fortsetzung.nutzen.gegenSicherheit .ausgeschlossen = .nichtGeregelt ∧ Fortsetzung.nutzen.gegenSicherheit .offen = .offen := by
  decide

/-! ## Vollziehung, Aufhebung, Ersatz (§§ 26i Abs 2, 26j Abs 4 und 5) -/

/-- § 26i Abs 2: Darf man die Verfügung an diesem Tag noch vollziehen? Bei einem Geschäftsgeheimnis immer (`besteht`). Sonst gilt § 396 EO (`EO.Verfuegungsbewilligung391.vollzug396`): `nichtGeregelt`, solange die Monatsfrist nicht entgegensteht, sonst `ausgeschlossen`. `s`: nach dem Wortlaut des § 396 EO oder nach der Rechtsprechung. `beginn`: Verkündung oder Zustellung der Bewilligung. `vorleistungNoetig`: Der Antragsteller muss zuerst eine Sicherheit oder einen Vorschuss leisten. `none`: Der Tag liegt vor dem Beginn. `k`: die Feiertage des Jahres.
    * @key p26i/abs2 -/
def vollziehung (s : Sicht5b) (k : Fristkalender) (beginn : Beginn396) (geheimnis vorleistungNoetig : Bool) (tag : KalenderTag) : Option Ausgang :=
  (vollzug396 s k beginn false vorleistungNoetig false tag).map fun nach396 => if geheimnis then .besteht else nach396

/-- Zugestellt am 6. Oktober 2026. Ein gewöhnliches Verbot ohne Sicherheit verfällt nach der Rechtsprechung auch am 7. November nicht. Muss der Antragsteller zuerst eine Sicherheit erlegen, geht es nur bis 6. November. Bei einem Geschäftsgeheimnis geht es auch dann noch. -/
theorem uwg_verfuegung_vollziehen :
    let ab : Beginn396 := .zugestellt (kt 2026 10 6)
    let r := vollziehung .rechtsprechung kalender2026 ab
    r false false (kt 2026 11 7) = some .nichtGeregelt ∧ r false true (kt 2026 11 6) = some .nichtGeregelt ∧ r false true (kt 2026 11 7) = some .ausgeschlossen ∧ vollziehung .wortlaut kalender2026 ab false false (kt 2026 11 7) = some .ausgeschlossen ∧
    r true true (kt 2026 11 7) = some .besteht ∧ r true false (kt 2026 11 7) = some .besteht ∧ vollziehung .wortlaut kalender2026 ab true true (kt 2026 11 7) = some .besteht ∧ r true true (kt 2026 10 6) = some .besteht ∧ r true true (kt 2026 10 5) = none := by
  decide

/-- § 26j Abs 4: Muss das Gericht die Verfügung aufheben? `keinGeheimnisMehr`: Die Information erfüllt § 26b Abs 1 nicht mehr, etwa weil sie bekannt ist. `wegenGegner`: Das ist dem Gegner zuzurechnen.
    * @key p26j/abs4 -/
def aufhebung (antragGegner : Bool) (keinGeheimnisMehr wegenGegner : Wertung) : Ausgang := folgeWenn (und (ofBool antragGegner) (und keinGeheimnisMehr (nicht wegenGegner)))

/-- Steht das Rezept inzwischen in einem Fachbuch, ist die Verfügung aufzuheben. Hat es der Gegner selbst ins Netz gestellt, nicht. -/
theorem uwg_verfuegung_aufheben :
    aufhebung true .ja .nein = .besteht ∧ aufhebung true .ja .ja = .nichtGeregelt ∧ aufhebung false .ja .nein = .nichtGeregelt ∧ aufhebung true .nein .nein = .nichtGeregelt := by
  decide

/-- Warum die Verfügung zu Unrecht bestand (§ 26j Abs 5). -/
inductive Mangel where
  /-- Sie wurde nach § 391 Abs 2 EO aufgehoben, weil die Klage nicht rechtzeitig kam. -/
  | klageVersaeumt
  /-- Sie wurde hinfällig, weil der Antragsteller etwas getan oder unterlassen hat. -/
  | hinfaellig
  /-- Später steht fest: Es gab keine Verletzung. `drohte`: Eine solche hat aber gedroht. -/
  | keineVerletzung (drohte : Wertung)
  deriving DecidableEq, Repr

/-- Wer den Ersatz beantragt. -/
inductive Antrag where
  /-- Der Gegner, gegen den die Verfügung ging. -/
  | gegner
  /-- Ein Dritter. `unmittelbar`: Er ist unmittelbar geschädigt. -/
  | dritter (unmittelbar : Wertung)
  /-- Niemand. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 26j Abs 5: Muss der Antragsteller Ersatz leisten? `schaden`: Durch die Verfügung ist ein Schaden entstanden. Ein Verschulden verlangt der Text nicht.
    * @key p26j/abs5 -/
def Mangel.ersatz (m : Mangel) (a : Antrag) (schaden : Wertung) : Ausgang :=
  let grund : Wertung := match m with | .klageVersaeumt | .hinfaellig => .ja | .keineVerletzung d => nicht d
  let berechtigt : Wertung := match a with | .gegner => .ja | .dritter u => u | .keiner => .nein
  folgeWenn (und grund (und berechtigt schaden))

/-- Der Konkurrent musste die Produktion einstellen. Stellt sich heraus, dass er das Geheimnis nie hatte und nichts drohte, bekommt er Ersatz. Drohte eine Verletzung, nicht. Auch sein Händler bekommt Ersatz, wenn er unmittelbar geschädigt ist. -/
theorem uwg_verfuegung_ersatz :
    (Mangel.keineVerletzung .nein).ersatz .gegner .ja = .besteht ∧ (Mangel.keineVerletzung .ja).ersatz .gegner .ja = .nichtGeregelt ∧ Mangel.klageVersaeumt.ersatz .gegner .ja = .besteht ∧ Mangel.hinfaellig.ersatz (.dritter .ja) .ja = .besteht ∧ Mangel.hinfaellig.ersatz (.dritter .nein) .ja = .nichtGeregelt ∧ Mangel.hinfaellig.ersatz .keiner .ja = .nichtGeregelt ∧ Mangel.klageVersaeumt.ersatz .gegner .nein = .nichtGeregelt ∧ Mangel.klageVersaeumt.ersatz .gegner .offen = .offen := by
  decide

end AustrianLawLean.UWG.GeheimnisVerfuegung
