import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.RelKEG.Kindererziehung

/-!
# Religionsunterricht als Pflichtgegenstand und Abmeldung (§ 1 RUG)

Das Religionsunterrichtsgesetz macht den Religionsunterricht für die Schüler einer gesetzlich anerkannten Kirche oder Religionsgesellschaft zum
Pflichtgegenstand und lässt die Abmeldung zu: bis zur Vollendung des 14. Lebensjahres durch die Eltern, danach durch den Schüler selbst. Das Modul
rechnet, ob der Religionsunterricht Pflichtgegenstand ist, wer abmelden kann und ob eine Abmeldung wirksam ist. Die Zustimmung des anderen Elternteils
nach § 2 Abs 2 RelKEG schließt es an (`RelKEG/Kindererziehung.lean`). Der Abmeldung geht kein Anspruch auf einen anderen Unterricht voraus oder nach.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Religionsunterrichtsgesetz, BGBl. Nr. 190/1949 (Gesetzesnummer 10009217, 18 Bestimmungen), § 1
(`NOR40138480`); § 2 (`NOR12118062`) nur im Überblick.

Zitate:
* **§ 1 Abs 1 RUG (Anfang):** „Für alle Schüler, die einer gesetzlich anerkannten Kirche oder Religionsgesellschaft angehören, ist der
  Religionsunterricht ihres Bekenntnisses Pflichtgegenstand an den öffentlichen und den mit dem Öffentlichkeitsrecht ausgestatteten“ Schulen der Liste
  lit a bis g (Volks- und Hauptschulen, Neue Mittelschulen und Sonderschulen; Polytechnische Schulen; allgemeinbildende höhere Schulen; berufsbildende mittlere und höhere
  Schulen; Berufsschulen in Tirol und Vorarlberg sowie land- und forstwirtschaftliche Berufsschulen im gesamten Bundesgebiet; Akademien für Sozialarbeit; Anstalten der
  Lehrer- und Erzieherbildung).
* **§ 1 Abs 2 RUG:** „Schüler, die das 14. Lebensjahr noch nicht vollendet haben, können jedoch von ihren Eltern zu Beginn eines jeden Schuljahres von der
  Teilnahme am Religionsunterricht schriftlich abgemeldet werden; Schüler über 14 Jahren können eine solche schriftliche Abmeldung selbst vornehmen.“
* **§ 1 Abs 3 RUG:** „An den öffentlichen und mit dem Öffentlichkeitsrecht ausgestatteten Berufsschulen, soweit sie nicht unter Abs. 1 lit. e fallen, ist für alle
  Schüler, die einer gesetzlich anerkannten Kirche oder Religionsgesellschaft angehören, der Religionsunterricht ihres Bekenntnisses als Freigegenstand zu führen.“
* **§ 2 Abs 1 RUG (Satz 1):** „Der Religionsunterricht wird durch die betreffende gesetzlich anerkannte Kirche oder Religionsgemeinschaft besorgt, geleitet und
  unmittelbar beaufsichtigt.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine. Abfragen im RIS (11. 12. 2026) nach „Religionsunterrichtsgesetz §1“, „ReligionsunterrichtsG §1“ und „RUG §1“ bei Justiz, VfGH und VwGH sowie nach „Religionsunterricht
Abmeldung“ bei VfGH und VwGH ergaben keinen Treffer; das heißt nur „nicht gefunden“, nicht, dass es keine Entscheidung gibt. Zur Zustimmung des anderen Elternteils zur Abmeldung
vom Religionsunterricht gilt § 2 Abs 2 RelKEG (Rechtssätze dort: `RelKEG/Kindererziehung.lean`).

## Befunde

* **Pflichtgegenstand und Freigegenstand (`teilnahme`):** Pflichtgegenstand ist der Religionsunterricht für Schüler einer gesetzlich anerkannten Kirche oder Religionsgesellschaft an den Schulen
  nach Abs 1; an den übrigen Berufsschulen ist er Freigegenstand (Abs 3). Ob der Schüler einer anerkannten Kirche angehört, ist eine Wertung mit der Voreinstellung `offen`.
* **Wer abmeldet (`abmelder`):** Bis zur Vollendung des 14. Lebensjahres die Eltern, danach der Schüler. Der Wortlaut sagt „das 14. Lebensjahr noch nicht vollendet“ und „über 14 Jahren“:
  Am 14. Geburtstag selbst ist das 14. Lebensjahr nach der Konvention des Repositories (Beginn des Geburtstags, § 903 Satz 1 ABGB) vollendet, der Schüler aber noch nicht „über 14 Jahre“ alt. Das
  Modell lässt diesen einen Tag **offen** (`abmelder_am_geburtstag_offen`). Das ist eine **Lesart** des Wortlauts, zu § 1 RUG ist keine Rechtsprechung gefunden. Den Tag davor melden die Eltern ab, den Tag danach
  der Schüler. Die Lücke hängt an der Konvention des Repositories (`vollendetAmAnfang`): Nach VwGH 84/03/0354 tritt ein „an die Vollendung des
  Geburtsjahres anknüpfender Rechtsverlust“ erst mit dem Ende des Geburtstags ein (siehe `Grundlagen/Lebensalter.lean`, Abschnitt „Spannungen“: ob das für
  Pflichten und Rechte „bis zur Vollendung“ gilt, bleibt dort offen). Läse man das Recht der Eltern, abzumelden, so, endete es erst mit dem Geburtstag,
  und der Schüler meldete ab dem Tag danach selbst ab: Es gäbe keine Lücke. Auch dass „über 14 Jahren“ erst mit dem Tag nach dem Geburtstag beginnt
  (`vollendetNachAblauf`), ist eine Setzung des Modells.
* **Wirksamkeit (`Abmeldung.wirksam`):** Schriftlich, zu Beginn eines Schuljahres, durch die berechtigte Person. Die Wendung „zu Beginn eines jeden Schuljahres“ hat im Wortlaut keine Frist: Das Modell setzt
  die Wertung `offen` (Voreinstellung) und rechnet keine Frist. Meldet während bestehender Ehe ein Elternteil ohne Zustimmung des anderen ab, steht § 2 Abs 2 RelKEG entgegen
  (`ohneZustimmungUnzulaessig`): Das Modell behandelt die Abmeldung dann als nicht wirksam (Anschluss an `RelKEG.Kindererziehung.zustimmung`). Das ist ein **Schluss**:
  § 2 Abs 2 sagt, dass ein Elternteil die Abmeldung ohne Zustimmung nicht „bestimmen“ kann; wie die Schule eine solche Abmeldung behandelt, regelt das RUG nicht, und eine Entscheidung dazu wurde nicht gefunden
  (RS0048788 betrifft nur die Missachtung von § 2 Abs 2 bei der Zuteilung der Obsorge).
* **„Nicht erfasst“ ist kein Anspruch (`nichtErfasst`):** Gehört der Schüler keiner anerkannten Kirche an oder besucht er eine Schule außerhalb der Liste, ist § 1 nicht einschlägig; das Modell
  sagt dann weder, er habe Anspruch auf Religionsunterricht, noch, er sei dazu verpflichtet.
* **Ein Schüler, dessen Abmeldung unwirksam ist, bleibt im Pflichtgegenstand (`unwirksame_abmeldung_bleibt_pflicht`)**; steht die Wirksamkeit nicht fest, bleibt das Ergebnis `offen`.

## Nicht modelliert

* Schulen außerhalb der Liste, die Abmeldung im laufenden Schuljahr, Ersatz- und Ethikunterricht (nicht im RUG), das Verfahren und die Schulorganisation (§ 2 und folgende), die Mindestzahlen (§ 7a),
  Lehrpläne und Aufsicht des Bundes (§ 2 Abs 1 Satz 2 und Abs 2) sowie die Frage, wer als „einer gesetzlich anerkannten Kirche oder Religionsgesellschaft“ angehört (`StGG/Religionsgemeinschaften.lean`,
  Parameter `anerkannt`).
* Die Religionsmündigkeit selbst (§ 5 RelKEG, ab 14) und das Kopftuchverbot im Schulrecht (AP 196 Lauf B, SchUG § 43a) sowie der Religionsunterricht im SchUG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RUG.Religionsunterricht

open AustrianLawLean.Grundlagen Grundlagen.Wertung RelKEG.Kindererziehung

/-- Die Schulen, soweit sie für § 1 unterschieden werden. -/
inductive Schulart where
  /-- Eine öffentliche oder mit Öffentlichkeitsrecht ausgestattete Schule nach der Liste in § 1 Abs 1 lit a bis g. -/
  | abs1
  /-- Eine Berufsschule außerhalb von Abs 1 lit e (§ 1 Abs 3: Freigegenstand). -/
  | berufsschuleAbs3
  /-- Eine Schule, die § 1 nicht nennt. -/
  | nichtGenannt
  /-- Nicht entschieden, ob die Schule unter § 1 fällt. -/
  | offen
  deriving DecidableEq, Repr

/-- Wer nach § 1 Abs 2 RUG abmelden kann. -/
inductive Abmelder where
  /-- Die Eltern (der Schüler hat das 14. Lebensjahr noch nicht vollendet). -/
  | eltern
  /-- Der Schüler selbst („über 14 Jahren“). -/
  | schueler
  /-- Nicht entschieden: der Tag des 14. Geburtstags, den der Wortlaut nicht eindeutig deckt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 2 RUG: Wer kann abmelden? Die Eltern, solange der Schüler das 14. Lebensjahr noch nicht vollendet hat; der Schüler, wenn er „über 14 Jahre“ alt ist. Am 14. Geburtstag selbst ist das 14. Lebensjahr
    nach der Konvention des Repositories (`Datum.vollendetAmAnfang`) vollendet, der Schüler aber noch nicht über 14 Jahre alt (`Datum.vollendetNachAblauf`): der Ausgang ist `offen`
    (Lesart des Wortlauts, keine Rechtsprechung zu § 1 RUG gefunden; nach VwGH 84/03/0354 endete ein Recht erst mit dem Ende des Geburtstags,
    siehe den Befund oben: In dieser Lesart gäbe es keine Lücke). -/
def abmelder (geb stichtag : Datum) : Abmelder :=
  if !Datum.vollendetAmAnfang geb stichtag 14 then .eltern
  else if Datum.vollendetNachAblauf geb stichtag 14 then .schueler
  else .offen

/-- Grenzen beidseitig (Geburtstag am 15. Juni 2012): den Tag vor dem 14. Geburtstag melden die Eltern ab, am 14. Geburtstag ist es offen, am Tag danach meldet der Schüler ab. -/
theorem abmelder_am_geburtstag_offen :
    abmelder ⟨2012, 6, 15⟩ ⟨2026, 6, 14⟩ = .eltern ∧ abmelder ⟨2012, 6, 15⟩ ⟨2026, 6, 15⟩ = .offen ∧
    abmelder ⟨2012, 6, 15⟩ ⟨2026, 6, 16⟩ = .schueler := by
  decide

/-- Wer wirksam abmeldet: die Eltern oder der Schüler. -/
inductive Person where
  | eltern
  | schueler
  deriving DecidableEq, Repr

/-- Eine Abmeldung nach § 1 Abs 2 RUG. -/
structure Abmeldung where
  /-- Wer hat abgemeldet? -/
  von : Person
  /-- War die Abmeldung schriftlich (Tatsache)? -/
  schriftlich : Bool
  /-- War sie „zu Beginn eines jeden Schuljahres“? Der Wortlaut nennt keine Frist: Wertung, Voreinstellung `offen`. -/
  zuBeginnDesSchuljahres : Wertung := .offen
  /-- Zustimmung des anderen Elternteils nach § 2 Abs 2 RelKEG (nur wenn die Eltern abmelden). Die Voreinstellung `nichtErfasst` bedeutet:
      § 2 Abs 2 spielt keine Rolle (keine bestehende Ehe, eine andere Maßnahme). Sie ist eine **Annahme**, kein „offen“: Wer die Ehe nicht kennt,
      muss das Feld ausdrücklich setzen (`Zustimmung` hat keinen Ausgang „unbekannt“). -/
  zustimmung : Zustimmung := .nichtErfasst

/-- Ist die Abmeldung wirksam? Schriftlich, zu Beginn eines Schuljahres, durch die berechtigte Person und (bei den Eltern) nicht gegen § 2 Abs 2 RelKEG (Kleene-`und`: ein `nein` entscheidet). -/
def Abmeldung.wirksam (a : Abmeldung) (berechtigt : Abmelder) : Wertung :=
  let person : Wertung :=
    match berechtigt, a.von with
    | .eltern, .eltern => .ja
    | .schueler, .schueler => .ja
    | .offen, _ => .offen
    | _, _ => .nein
  let zust : Wertung :=
    match a.von, a.zustimmung with
    | .eltern, .ohneZustimmungUnzulaessig => .nein
    | _, _ => .ja
  Wertung.und (Wertung.ofBool a.schriftlich) (Wertung.und a.zuBeginnDesSchuljahres (Wertung.und person zust))

/-- Ergebnis zu § 1 RUG: Nimmt der Schüler am Religionsunterricht teil? -/
inductive Teilnahme where
  /-- Der Religionsunterricht ist Pflichtgegenstand (§ 1 Abs 1) und nicht abgemeldet. -/
  | pflichtgegenstand
  /-- Er ist Freigegenstand (§ 1 Abs 3). -/
  | freigegenstand
  /-- Der Schüler ist wirksam abgemeldet (§ 1 Abs 2). -/
  | abgemeldet
  /-- § 1 erfasst den Fall nicht. Das ist weder „Anspruch“ noch „verpflichtet“. -/
  | nichtErfasst
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 RUG: Pflichtgegenstand für Schüler einer gesetzlich anerkannten Kirche oder Religionsgesellschaft an den Schulen nach Abs 1, Freigegenstand an Berufsschulen nach Abs 3;
    die Abmeldung nach Abs 2 nimmt den Schüler aus dem Pflichtgegenstand. `angehoerig`: Gehört der Schüler einer gesetzlich anerkannten Kirche oder Religionsgesellschaft an (Wertung,
    Voreinstellung `offen`)? -/
def teilnahme (schulart : Schulart) (angehoerig : Wertung := .offen) (abmeldung : Option Abmeldung := none)
    (berechtigt : Abmelder := .offen) : Teilnahme :=
  match angehoerig, schulart with
  | .nein, _ => .nichtErfasst
  | _, .nichtGenannt => .nichtErfasst
  | .offen, _ => .offen
  | _, .offen => .offen
  | .ja, .berufsschuleAbs3 => .freigegenstand
  | .ja, .abs1 =>
    match abmeldung with
    | none => .pflichtgegenstand
    | some a =>
      match a.wirksam berechtigt with
      | .ja => .abgemeldet
      | .nein => .pflichtgegenstand
      | .offen => .offen

/-- Eine wirksame Abmeldung durch die Eltern eines 13-Jährigen: schriftlich, zu Beginn des Schuljahres, ohne Gegenstimme (nicht verheiratet: § 2 Abs 2 RelKEG nicht erfasst). -/
def beispielAbmeldungEltern : Abmeldung := { von := .eltern, schriftlich := true, zuBeginnDesSchuljahres := .ja }

/-- Alle fünf Ausgänge am Beispiel (Nicht-Leerheit): Pflichtgegenstand, Freigegenstand, abgemeldet, nicht erfasst, offen. -/
theorem teilnahme_ausgaenge :
    teilnahme .abs1 .ja none = .pflichtgegenstand ∧
    teilnahme .berufsschuleAbs3 .ja none = .freigegenstand ∧
    teilnahme .abs1 .ja (some beispielAbmeldungEltern) .eltern = .abgemeldet ∧
    teilnahme .abs1 .nein none = .nichtErfasst ∧
    teilnahme .abs1 .ja (some { von := .eltern, schriftlich := true }) .eltern = .offen := by
  decide

/-- Eine unwirksame Abmeldung (der Schüler meldet ab, aber die Eltern wären berechtigt) lässt den Schüler im Pflichtgegenstand. -/
theorem unwirksame_abmeldung_bleibt_pflicht :
    teilnahme .abs1 .ja (some { von := .schueler, schriftlich := true, zuBeginnDesSchuljahres := .ja }) .eltern = .pflichtgegenstand := by
  decide

/-- Ohne Frist im Wortlaut: Ist offen, ob die Abmeldung „zu Beginn des Schuljahres“ lag, ist das Ergebnis `offen`, nie `abgemeldet`. -/
theorem abmeldung_beginn_offen_nie_abgemeldet :
    teilnahme .abs1 .ja (some { von := .eltern, schriftlich := true }) .eltern ≠ .abgemeldet := by
  decide

/-- Fehlt die Schriftform, ist die Abmeldung unwirksam (feststehender Mangel schlägt offen). -/
theorem ohne_schriftform_pflicht :
    teilnahme .abs1 .ja (some { von := .eltern, schriftlich := false }) .eltern = .pflichtgegenstand := by
  decide

/-- Meldet ein Elternteil während bestehender Ehe ohne Zustimmung des anderen ab, ist die Abmeldung nicht wirksam (§ 2 Abs 2 RelKEG). -/
theorem ohne_zustimmung_pflicht :
    teilnahme .abs1 .ja
      (some { von := .eltern, schriftlich := true, zuBeginnDesSchuljahres := .ja,
              zustimmung := zustimmung true .abmeldungReligionsunterricht false }) .eltern = .pflichtgegenstand := by
  decide

/-- Mit Zustimmung des anderen Elternteils steht § 2 Abs 2 RelKEG der Abmeldung nicht entgegen. -/
theorem mit_zustimmung_abgemeldet :
    teilnahme .abs1 .ja
      (some { von := .eltern, schriftlich := true, zuBeginnDesSchuljahres := .ja,
              zustimmung := zustimmung true .abmeldungReligionsunterricht true }) .eltern = .abgemeldet := by
  decide

end AustrianLawLean.RUG.Religionsunterricht
