import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Religiöse Kindererziehung: Einigung der Eltern, Zustimmung, Anhörung und Religionsmündigkeit (RelKEG)

Das Bundesgesetz über die religiöse Kindererziehung 1985 (im RIS: „Religiöse Kindererziehung“; Kurzbezeichnung RelKEG nach der
Normenzeile der Rechtsprechung, `PLAN.md` schreibt „RKEG“) sagt, wer über das religiöse Bekenntnis eines Kindes bestimmt und ab welchem Alter das
Kind selbst entscheidet. Das Modell rechnet die Altersgrenzen (10, 12, 14) und bestimmt, wer entscheidet. Es verpflichtet
niemanden, ein Kind religiös zu erziehen: Das Gesetz sagt nur, **wer bestimmt**, nicht, dass bestimmt werden muss.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Bundesgesetz über die religiöse Kindererziehung 1985, BGBl. Nr. 155/1985
(Gesetzesnummer 10009571): § 1 (`NOR12121507`), § 2 (`NOR12121494`), § 3 (`NOR12121495`), § 4 (`NOR12121496`), § 5
(`NOR12121497`), § 6 (`NOR12121498`), § 7 (`NOR12121499`); der Titel steht in § 0 (`NOR11009762`).

Zitate:
* **§ 1 RelKEG:** „Über die religiöse Erziehung eines Kindes bestimmt die freie Einigung der Eltern, soweit ihnen die Pflege und
  Erziehung zustehen. Die Einigung ist jederzeit widerruflich und wird durch den Tod eines Ehegatten gelöst.“
* **§ 2 Abs 1 RelKEG:** „Besteht eine solche Einigung nicht oder nicht mehr, so gelten auch für die religiöse Erziehung die
  Vorschriften des ABGB über die Pflege und Erziehung.“
* **§ 2 Abs 2 RelKEG:** „Es kann jedoch während bestehender Ehe von keinem Elternteil ohne die Zustimmung des anderen
  bestimmt werden, daß das Kind in einem anderen als dem zur Zeit der Eheschließung gemeinsamen Bekenntnis oder in einem anderen
  Bekenntnis als bisher erzogen, oder daß ein Kind vom Religionsunterricht abgemeldet werden soll.“
* **§ 2 Abs 3 RelKEG (Satz 1, 2 und 4):** „Wird die Zustimmung nicht erteilt, so kann die Vermittlung oder Entscheidung des
  Vormundschaftsgerichts beantragt werden. Für die Entscheidung sind, auch soweit ein Fall des § 176 ABGB nicht vorliegt, die
  Zwecke der Erziehung maßgebend. […] Das Kind ist zu hören, wenn es das zehnte Jahr vollendet hat.“
* **§ 3 Abs 1 RelKEG:** „Stehen dem Vater oder der Mutter die Pflege und Erziehung neben einem dem Kind bestellten Vormund oder
  Sachwalter zu, so geht bei einer Meinungsverschiedenheit über die Bestimmung des religiösen Bekenntnisses, in dem das Kind
  erzogen werden soll, die Meinung des Vaters oder der Mutter vor, es sei denn, daß dem Vater oder der Mutter das Recht der
  religiösen Erziehung auf Grund des § 176 ABGB entzogen ist.“
* **§ 3 Abs 2 RelKEG (Satz 1, 2, 4 und 5):** „Stehen die Pflege und Erziehung eines Kindes einem Vormund oder Sachwalter allein
  zu, so hat dieser auch über die religiöse Erziehung des Kindes zu bestimmen. Er bedarf dazu der Genehmigung des
  Vormundschaftsgerichts. […] Auch ist das Kind zu hören, wenn es das zehnte Lebensjahr vollendet hat. Weder der Vormund noch
  der Sachwalter können eine schon erfolgte Bestimmung über die religiöse Erziehung ändern.“
* **§ 4 RelKEG:** „Verträge über die religiöse Erziehung eines Kindes sind ohne bürgerliche Wirkung.“
* **§ 5 RelKEG:** „Nach der Vollendung des vierzehnten Lebensjahrs steht dem Kind die Entscheidung darüber zu, zu welchem
  religiösen Bekenntnis es sich halten will. Hat das Kind das zwölfte Lebensjahr vollendet, so kann es nicht gegen seinen Willen
  in einem anderen Bekenntnis als bisher erzogen werden.“
* **§ 6 RelKEG:** „Die vorstehenden Bestimmungen sind auf die Erziehung der Kinder in einer nicht bekenntnismäßigen
  Weltanschauung entsprechend anzuwenden.“
* **§ 7 RelKEG:** „Für Streitigkeiten aus diesem Gesetz ist das Vormundschaftsgericht zuständig. Ein Einschreiten von Amts wegen
  findet dabei nicht statt, es sei denn, daß die Voraussetzungen der §§ 176 und 177 ABGB vorliegen.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (Abfrage `ris.py judikatur "RelKEG" --gericht Justiz`, zehn Rechtssätze; **RS0048112** steht nicht in
dieser Liste, weil seine Normenzeile „Gesetz über die religiöse Kindererziehung BGBl 1985/1955 §5“ lautet, sondern kam über eine
Volltextsuche: `ris.py judikatur --suchworte "religionsmündigen Kindern Religionsfrage gesetzliche Vertretung"`).

* **Religionsmündige Kinder, keine Vertretung.** OGH RS0048112 (7Ob543/86; 5Ob175/12i,
  `ECLI:AT:OGH0002:1986:RS0048112`, zu § 5): „Bei religionsmündigen Kindern gibt es in der Religionsfrage keine gesetzliche
  Vertretung mehr.“
* **Mitnahme zu religiösen Veranstaltungen.** OGH RS0048000 (7Ob543/86; 5Ob175/12i, `ECLI:AT:OGH0002:1986:RS0048000`, zu § 5): „In
  einem Besuchsrechtstitel kann dem Besuchsberechtigten verboten werden, das religionsmündige Kind gegen dessen Willen zu
  religiösen Veranstaltungen mitzunehmen.“
* **Lex specialis; Religionsfreiheit auch des unmündigen Kindes.** OGH 6Ob177/20b (22. 10. 2020, RS0133346, zu § 3 Abs 2): „Das
  Gesetz über die religiöse Kindererziehung ist lex specialis zu den Bestimmungen des ABGB über die gerichtliche Genehmigung von
  wichtigen, die Person des Kindes betreffenden Angelegenheiten.“ RS0133347 (`ECLI:AT:OGH0002:2020:RS0133347`): „Aus grundrechtlichen
  Überlegungen ist die Religionsfreiheit (auch) eines unmündigen Kindes zu schützen, gegebenenfalls auch gegenüber sonstigen
  Erziehungsberechtigten, also auch gegenüber dem KJHT; den Maßstab hiefür bieten die Bestimmungen des Gesetzes über die
  religiöse Kindererziehung.“
* **Missachtung von § 2 Abs 2.** OGH RS0048788 (3Ob521/93, 12. 5. 1993): „Die Mißachtung der Bestimmung des § 2 Abs 2 RelKEG läßt
  erkennen, daß der Elternteil nicht gewillt ist, bei der Erziehung des Kindes gesetzeskonform vorzugehen“ (Erstzuteilung
  der Obsorge).

Zur Vollendung des Lebensjahres im RelKEG wurde im RIS keine Entscheidung gefunden (Abfrage der Rechtssätze zu `RelKEG`, 11. 12. 2026);
das heißt nur „nicht gefunden“.

## Befunde

* **Wer entscheidet (`entscheider`):** Ab dem vollendeten 14. Lebensjahr das Kind (§ 5 Satz 1; RS0048112: keine gesetzliche Vertretung
  mehr in der Religionsfrage); davor die Eltern nach ihrer freien Einigung (§ 1) und, wenn es keine Einigung gibt oder sie nicht
  mehr besteht, die Vorschriften des ABGB (§ 2 Abs 1; nicht modelliert). Ob eine „freie“ Einigung vorliegt, ist eine Wertung.
* **Keine Pflicht, kein Verbot (`keine_pflicht`):** Das Gesetz regelt, wer bestimmt. Es kennt keine Pflicht, ein Kind religiös zu
  erziehen, und kein Verbot, es nicht religiös zu erziehen; das Modell enthält deshalb keine Funktion „muss religiös erziehen“.
* **Grenzen beidseitig (`grenzen_beidseitig`, `grenzen_nach_datum`):** 9 und 10 (Anhörung, im gerichtlichen Verfahren nach § 2 Abs 3 und
  vor der Genehmigung nach § 3 Abs 2), 11 und 12 (kein Umerziehen gegen den Willen),
  13 und 14 (Religionsmündigkeit); mit Geburtsdatum nach `Grundlagen.Lebensalter` (**Lesart:** das Lebensjahr ist mit Beginn des
  Geburtstags vollendet, § 903 Satz 1 ABGB, Konvention des Repositories); in dieser Lesart ist ein Kind am 14. Geburtstag religionsmündig.
* **Zustimmung des anderen Elternteils (`zustimmung`):** Nur „während bestehender Ehe“ und nur für die drei genannten Maßnahmen. Ohne
  bestehende Ehe oder für eine andere Maßnahme ist § 2 Abs 2 nicht erfasst (`nichtErfasst`), das heißt nicht „erlaubt“.
* **Verträge (`buergerlicheWirkung`):** Ein Vertrag über die religiöse Erziehung hat keine bürgerliche Wirkung; die Einigung nach § 1
  ist davon als frei widerrufliche Bestimmung zu unterscheiden (**Auslegung des Modells**, ohne Rechtssatz dazu).
* **Mitnahme (`mitnahmeVerbietbar`):** Bei einem religionsmündigen Kind kann nach RS0048000 verboten werden, es gegen seinen Willen
  zu religiösen Veranstaltungen mitzunehmen (`ja`); in jedem anderen Fall, auch beim religionsmündigen Kind ohne entgegenstehenden Willen,
  sagt der Rechtssatz nichts (`offen`, nie `nein`), obwohl RS0133347 auch die Religionsfreiheit des jüngeren Kindes schützt
  (**Schluss**: kein Rechtssatz entscheidet das für das jüngere Kind).

## Nicht modelliert

* § 2 Abs 1 (die ABGB-Vorschriften über Pflege und Erziehung), § 2 Abs 3 Satz 2 und 3 (Maßstab „Zwecke der Erziehung“, Anhörung der
  Ehegatten und Verwandten), das gerichtliche Verfahren und § 7 (Zuständigkeit; der Wortlaut nennt noch das „Vormundschaftsgericht“
  und die §§ 176, 177 ABGB, wie sie heute zu lesen sind, wurde nicht untersucht).
* Der Tod eines Elternteils, der nicht Ehegatte war (der Wortlaut von § 1 nennt nur den Ehegatten), und die Frage, was „soweit ihnen
  die Pflege und Erziehung zustehen“ im Einzelnen trägt (Bool im Modell).
* Was ein „Bekenntnis“, eine „Weltanschauung“ oder der „Religionsunterricht“ ist; die Abmeldung selbst steht im Religionsunterrichtsgesetz
  (`RUG/Religionsunterricht.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RelKEG.Kindererziehung

open AustrianLawLean.Grundlagen Grundlagen.Wertung

/-! ## Altersgrenzen (§ 2 Abs 3, § 3 Abs 2, § 5) -/

/-- § 2 Abs 3 Satz 4, § 3 Abs 2 Satz 4 RelKEG: Das Kind ist zu hören, wenn es das zehnte Jahr (Lebensjahr) vollendet hat
    (Setzung: ab 10). Die Anhörung steht im Wortlaut **im gerichtlichen Verfahren**: vor der Entscheidung des Gerichts, wenn der andere
    Elternteil die Zustimmung nicht erteilt (§ 2 Abs 3), und vor der Genehmigung der Bestimmung durch den Vormund oder Sachwalter
    (§ 3 Abs 2); eine allgemeine Pflicht der Eltern, das Kind zu hören, steht dort nicht. -/
def anzuhoeren (alter : Nat) : Bool := decide (10 ≤ alter)

/-- § 5 Satz 2 RelKEG: Hat das Kind das zwölfte Lebensjahr vollendet, kann es nicht gegen seinen Willen in einem anderen
    Bekenntnis als bisher erzogen werden (Setzung: ab 12). -/
def umerziehungNurMitWillen (alter : Nat) : Bool := decide (12 ≤ alter)

/-- § 5 Satz 1 RelKEG: Nach der Vollendung des vierzehnten Lebensjahrs steht dem Kind die Entscheidung zu (Religionsmündigkeit;
    Setzung: ab 14). -/
def religionsmuendig (alter : Nat) : Bool := decide (14 ≤ alter)

/-- Anhörung nach dem Geburtsdatum (Lesart: das Lebensjahr ist mit Beginn des Geburtstags vollendet, § 903 Satz 1 ABGB). -/
def anzuhoerenAm (geb stichtag : Datum) : Bool := Datum.vollendetAmAnfang geb stichtag 10

/-- Umerziehungsschutz nach dem Geburtsdatum (§ 5 Satz 2; dieselbe Lesart). -/
def umerziehungNurMitWillenAm (geb stichtag : Datum) : Bool := Datum.vollendetAmAnfang geb stichtag 12

/-- Religionsmündigkeit nach dem Geburtsdatum (§ 5 Satz 1; dieselbe Lesart: am 14. Geburtstag ist das Kind religionsmündig). -/
def religionsmuendigAm (geb stichtag : Datum) : Bool := Datum.vollendetAmAnfang geb stichtag 14

/-- Das Datum-Modell stimmt mit dem ganzzahligen Alter überein: religionsmündig ist, wer nach `Datum.lebensalter` mindestens 14 ist
    (für ein gültiges Geburtsdatum nicht nach dem Stichtag). -/
theorem religionsmuendigAm_iff (geb stichtag : Datum) (hgeb : geb.gueltig = true) (hle : Datum.le geb stichtag = true) :
    religionsmuendigAm geb stichtag = true ↔ religionsmuendig (Datum.lebensalter geb stichtag) = true := by
  unfold religionsmuendigAm religionsmuendig
  rw [Datum.lebensalter_charakterisierung geb stichtag 14 hgeb hle]
  simp

/-- Grenzen beidseitig, ganzzahlig: der letzte Wert, der noch nicht passt, und der erste, der passt (9 und 10, 11 und 12, 13 und 14). -/
theorem grenzen_beidseitig :
    anzuhoeren 9 = false ∧ anzuhoeren 10 = true ∧
    umerziehungNurMitWillen 11 = false ∧ umerziehungNurMitWillen 12 = true ∧
    religionsmuendig 13 = false ∧ religionsmuendig 14 = true := by
  decide

/-- Grenzen mit Geburtsdatum (Geburtstag am 15. Juni 2012): am Tag vor dem 14. Geburtstag noch nicht religionsmündig, am
    14. Geburtstag ja; ebenso für 12 (15. Juni 2024) und 10 (15. Juni 2022). -/
theorem grenzen_nach_datum :
    religionsmuendigAm ⟨2012, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧ religionsmuendigAm ⟨2012, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧
    umerziehungNurMitWillenAm ⟨2012, 6, 15⟩ ⟨2024, 6, 14⟩ = false ∧ umerziehungNurMitWillenAm ⟨2012, 6, 15⟩ ⟨2024, 6, 15⟩ = true ∧
    anzuhoerenAm ⟨2012, 6, 15⟩ ⟨2022, 6, 14⟩ = false ∧ anzuhoerenAm ⟨2012, 6, 15⟩ ⟨2022, 6, 15⟩ = true := by
  decide

/-- Wer religionsmündig ist, ist auch ab dem Umerziehungsschutz (12) und anzuhören (10): die Grenzen sind verschachtelt. -/
theorem religionsmuendig_impliziert_schutz (alter : Nat) (h : religionsmuendig alter = true) :
    umerziehungNurMitWillen alter = true ∧ anzuhoeren alter = true := by
  simp only [religionsmuendig, umerziehungNurMitWillen, anzuhoeren, decide_eq_true_eq] at *
  omega

/-! ## Wer bestimmt? (§ 1, § 2 Abs 1, § 5 Satz 1) -/

/-- Die Einigung der Eltern über die religiöse Erziehung (§ 1 RelKEG). -/
structure Einigung where
  /-- Liegt eine freie Einigung der Eltern vor? „Frei“ ist eine Auslegungsfrage: Wertung, Voreinstellung `offen`. -/
  frei : Wertung := .offen
  /-- Stehen den Eltern die Pflege und Erziehung zu („soweit“, § 1 Satz 1)? Im Modell eine Tatsache (Bool); die Voreinstellung `true` ist
      eine **Annahme** (die Eltern haben die Obsorge), die der Aufrufer bei einem anderen Sachverhalt überschreiben muss. -/
  pflegeUndErziehung : Bool := true
  /-- Wurde die Einigung widerrufen (§ 1 Satz 2: jederzeit widerruflich)? -/
  widerrufen : Bool := false
  /-- Ist ein Ehegatte gestorben (§ 1 Satz 2: Die Einigung wird durch den Tod eines Ehegatten gelöst)? -/
  ehegatteGestorben : Bool := false

/-- Bestimmt die Einigung die religiöse Erziehung? Nach Widerruf, nach dem Tod eines Ehegatten oder ohne Pflege und Erziehung: `nein`;
    sonst gilt die Wertung zur Freiheit der Einigung. -/
def Einigung.bestimmt (e : Einigung) : Wertung :=
  if e.widerrufen || e.ehegatteGestorben || !e.pflegeUndErziehung then .nein else e.frei

/-- Wer über das religiöse Bekenntnis bestimmt. -/
inductive Entscheider where
  /-- Das Kind selbst (§ 5 Satz 1, ab 14). -/
  | kind
  /-- Die Eltern nach ihrer freien Einigung (§ 1). -/
  | eltern
  /-- Ohne bestehende Einigung gelten die Vorschriften des ABGB über Pflege und Erziehung (§ 2 Abs 1; nicht modelliert). -/
  | abgbRegeln
  /-- Nicht entschieden: Ob eine freie Einigung besteht, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Wer über das religiöse Bekenntnis bestimmt: ab dem vollendeten 14. Lebensjahr das Kind (§ 5 Satz 1), davor nach § 1 die Eltern,
    wenn eine freie Einigung besteht, und nach § 2 Abs 1 die ABGB-Regeln, wenn nicht. -/
def entscheider (alter : Nat) (e : Einigung) : Entscheider :=
  if religionsmuendig alter then .kind
  else match e.bestimmt with
    | .ja => .eltern
    | .nein => .abgbRegeln
    | .offen => .offen

/-- **Keine Pflicht (Befund):** Es gibt keinen Ausgang „muss religiös erziehen“: Jeder Ausgang nennt nur, wer bestimmt. Ausgewiesen
    als Aufzählung der Ausgänge. -/
theorem keine_pflicht (a : Nat) (e : Einigung) :
    entscheider a e = .kind ∨ entscheider a e = .eltern ∨ entscheider a e = .abgbRegeln ∨ entscheider a e = .offen := by
  unfold entscheider
  cases hm : religionsmuendig a <;> simp
  cases e.bestimmt <;> simp

/-- Ab 14 entscheidet das Kind, gleich wie die Einigung der Eltern steht. -/
theorem religionsmuendig_entscheidet (alter : Nat) (e : Einigung) (h : religionsmuendig alter = true) :
    entscheider alter e = .kind := by
  simp [entscheider, h]

/-- Eine widerrufene Einigung bestimmt nichts mehr (§ 1 Satz 2), davor Entscheidung des Kindes ausgenommen. -/
theorem widerruf_loest (alter : Nat) (e : Einigung) (hw : e.widerrufen = true) (h : religionsmuendig alter = false) :
    entscheider alter e = .abgbRegeln := by
  simp [entscheider, h, Einigung.bestimmt, hw]

/-- Alle vier Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem entscheider_beispiele :
    entscheider 14 { frei := .ja } = .kind ∧ entscheider 13 { frei := .ja } = .eltern ∧
    entscheider 13 { frei := .ja, widerrufen := true } = .abgbRegeln ∧ entscheider 13 {} = .offen := by
  decide

/-- Der Tod eines Ehegatten löst die Einigung (§ 1 Satz 2). -/
example : entscheider 8 { frei := .ja, ehegatteGestorben := true } = .abgbRegeln := by decide

/-! ## Zustimmung des anderen Elternteils (§ 2 Abs 2) -/

/-- Die Maßnahmen, die § 2 Abs 2 RelKEG nennt, und alle anderen. -/
inductive Massnahme where
  /-- Das Kind soll in einem anderen als dem zur Zeit der Eheschließung gemeinsamen Bekenntnis erzogen werden. -/
  | andererBekenntnisAlsBeiEheschliessung
  /-- Das Kind soll in einem anderen Bekenntnis als bisher erzogen werden. -/
  | andererBekenntnisAlsBisher
  /-- Das Kind soll vom Religionsunterricht abgemeldet werden. -/
  | abmeldungReligionsunterricht
  /-- Jede andere Bestimmung (von § 2 Abs 2 nicht erfasst). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis zu § 2 Abs 2. -/
inductive Zustimmung where
  /-- Ohne die Zustimmung des anderen Elternteils kann die Maßnahme nicht bestimmt werden. -/
  | ohneZustimmungUnzulaessig
  /-- Die Zustimmung liegt vor: § 2 Abs 2 steht nicht entgegen (andere Grenzen, etwa § 5, bleiben). -/
  | stehtNichtEntgegen
  /-- § 2 Abs 2 erfasst den Fall nicht (keine bestehende Ehe oder andere Maßnahme). Das heißt nicht „erlaubt“. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 2 Abs 2 RelKEG: Während bestehender Ehe kann von keinem Elternteil ohne die Zustimmung des anderen bestimmt werden, dass das
    Kind in einem anderen Bekenntnis erzogen oder vom Religionsunterricht abgemeldet werden soll. -/
def zustimmung (bestehendeEhe : Bool) (m : Massnahme) (zugestimmt : Bool) : Zustimmung :=
  if !bestehendeEhe || m == .sonstige then .nichtErfasst
  else if zugestimmt then .stehtNichtEntgegen
  else .ohneZustimmungUnzulaessig

/-- Alle drei Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem zustimmung_beispiele :
    zustimmung true .abmeldungReligionsunterricht false = .ohneZustimmungUnzulaessig ∧
    zustimmung true .abmeldungReligionsunterricht true = .stehtNichtEntgegen ∧
    zustimmung false .abmeldungReligionsunterricht false = .nichtErfasst ∧
    zustimmung true .sonstige false = .nichtErfasst := by
  decide

/-- Während bestehender Ehe braucht jede der drei Maßnahmen die Zustimmung (gleich wie sie steht ist kein Fall „erlaubt ohne Zustimmung“). -/
theorem ehe_ohne_zustimmung_nie_erlaubt (m : Massnahme) (h : m ≠ .sonstige) :
    zustimmung true m false = .ohneZustimmungUnzulaessig := by
  cases m <;> simp_all [zustimmung]

/-! ## Vormund neben den Eltern (§ 3) -/

/-- Wessen Meinung bei einer Meinungsverschiedenheit vorgeht (§ 3 Abs 1). -/
inductive Vorrang where
  /-- Die Meinung des Vaters oder der Mutter geht vor. -/
  | elternteil
  /-- Das Recht der religiösen Erziehung ist dem Elternteil entzogen: kein Vorrang des Elternteils. -/
  | keinVorrangDesElternteils
  /-- Ob das Recht entzogen ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 RelKEG: Bei Meinungsverschiedenheit zwischen einem Elternteil und dem Vormund oder Sachwalter geht die Meinung des
    Elternteils vor, es sei denn, ihm ist das Recht der religiösen Erziehung entzogen (`entzogen`: Wertung). -/
def vorrang (entzogen : Wertung) : Vorrang :=
  match entzogen with
  | .nein => .elternteil
  | .ja => .keinVorrangDesElternteils
  | .offen => .offen

/-- § 3 Abs 2 RelKEG: Bestimmt der Vormund oder Sachwalter allein, braucht er die Genehmigung des Gerichts, und er kann eine schon
    erfolgte Bestimmung nicht ändern (Setzung). -/
def vormundBestimmungWirksam (genehmigt aenderungEinerBestimmung : Bool) : Bool :=
  genehmigt && !aenderungEinerBestimmung

/-- Alle drei Ausgänge von § 3 Abs 1 und beide von Abs 2 (Nicht-Leerheit). -/
theorem vormund_beispiele :
    vorrang .nein = .elternteil ∧ vorrang .ja = .keinVorrangDesElternteils ∧ vorrang .offen = .offen ∧
    vormundBestimmungWirksam true false = true ∧ vormundBestimmungWirksam true true = false ∧
    vormundBestimmungWirksam false false = false := by
  decide

/-! ## Verträge (§ 4), Weltanschauung (§ 6) und Rechtsprechung -/

/-- § 4 RelKEG: Verträge über die religiöse Erziehung eines Kindes sind ohne bürgerliche Wirkung (`nein`). Für alles andere sagt
    die Vorschrift nichts: `offen`. -/
def buergerlicheWirkung (vertragUeberReligioeseErziehung : Bool) : Wertung :=
  if vertragUeberReligioeseErziehung then .nein else .offen

/-- § 6 RelKEG: Die Bestimmungen gelten entsprechend für die Erziehung in einer nicht bekenntnismäßigen Weltanschauung. Das Gesetz ist
    anwendbar, wenn es um ein Bekenntnis oder um eine nicht bekenntnismäßige Weltanschauung geht (beides Wertungen). -/
def anwendbar (bekenntnis nichtBekenntnismaessigeWeltanschauung : Wertung) : Wertung :=
  Wertung.oder bekenntnis nichtBekenntnismaessigeWeltanschauung

/-- Ausgänge von § 4 und § 6 (Nicht-Leerheit). -/
theorem vertrag_weltanschauung_beispiele :
    buergerlicheWirkung true = .nein ∧ buergerlicheWirkung false = .offen ∧
    anwendbar .nein .ja = .ja ∧ anwendbar .nein .nein = .nein ∧ anwendbar .offen .nein = .offen := by
  decide

/-- Mitnahme zu religiösen Veranstaltungen gegen den Willen des Kindes: Bei einem religionsmündigen Kind kann das nach RS0048000
    im Besuchsrechtstitel verboten werden, wenn die Mitnahme gegen dessen Willen geschähe (`gegenWillen`: Wertung). Das ist alles,
    was der Rechtssatz sagt: Beim jüngeren Kind und bei einem religionsmündigen Kind, dessen Wille nicht entgegensteht oder offen ist,
    sagt er nichts (`offen`, **nicht** `nein`: ein Umkehrschluss „ohne Widerspruch nicht verbietbar“ steht nicht im Rechtssatz). -/
def mitnahmeVerbietbar (alter : Nat) (gegenWillen : Wertung) : Wertung :=
  match religionsmuendig alter, gegenWillen with
  | true, .ja => .ja
  | _, _ => .offen

/-- Beispiele zur Mitnahme: 13 offen, 14 gegen den Willen `ja`, 14 ohne Widerspruch oder mit offenem Willen `offen` (nicht `nein`). -/
theorem mitnahme_beispiele :
    mitnahmeVerbietbar 13 .ja = .offen ∧ mitnahmeVerbietbar 14 .ja = .ja ∧ mitnahmeVerbietbar 14 .nein = .offen ∧
    mitnahmeVerbietbar 14 .offen = .offen := by
  decide

end AustrianLawLean.RelKEG.Kindererziehung
