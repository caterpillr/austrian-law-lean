import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landeswappengesetz 1989: Führung und Verwendung, Verleihung, Erlöschen und Widerruf, Untersagung, Strafen (§§ 2 bis 7, Art. 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 2. Jänner 2027 (Gesetzesnummer `10000590`): § 2 (`LSB12006566`), § 3 (`LSB40022477`), § 4 (`LSB40019249`), § 5 (`LSB40022478`), § 6 (`LSB12006570`), § 7 (`LSB40019250`).
Gelesene Vorfassungen: § 3 (`LSB40019248`, 1. März 2017 bis 17. Mai 2019), § 4 (`LSB12006568`, bis 28. Februar 2017), § 7 (`LSB12006571`, bis 28. Februar 2017).

## Geltungsbeginn

* § 3 Abs 1 (Voraussetzung der Verleihung; seit 18. Mai 2019 mit dem Satz über Auskünfte, der das Ergebnis nicht ändert) und § 7 (Strafbestimmungen) gelten in der Fassung ab 1. März 2017; davor gibt das Modell `none` aus. Die ältere
  Fassung von § 7 verweist auf das Landespolizeistrafgesetz, das nicht mehr gilt; die ältere Fassung von § 3 Abs 2 hat einen anderen Inhalt.
* § 4 gilt seit 1. März 2017 ohne den Erlöschensgrund der Sitzverlegung; bis 28. Februar 2017 gilt er, und das Modell rechnet beide Fassungen nach dem Stichtag.
* § 5 gilt in der Fassung ab 18. Mai 2019 (LGBl. Nr. 33/2019); davor gibt das Modell `none` aus, weil die ältere Fassung nicht gelesen ist.
* § 2 und § 6 haben nach der RIS-Liste keine Vorfassung; § 4 Abs 2 ist gegenüber der Vorfassung bis 28. Februar 2017 unverändert.
* Art. 5 Abs 4 Satz 1 (Drucksorten, Siegel und Stempel mit abweichender Darstellung bis 31. Dezember 1991) ist abgelaufen; Satz 2 bis 4 gelten weiter und sind nicht modelliert (siehe unten). Art. 5 Abs 3 (Bewilligungen von 1954 gelten als Verleihung) gilt weiter und ist nicht modelliert: das Modell nimmt die Verleihung als Eingabe.

## Annahmen

* Die Fakten (Tod, Wahlausschluss, Konkurs, Untergang, Sitzverlegung, Verleihungsgrund, Eindruck einer öffentlichen Berechtigung) sind Eingaben.
  Das Modell stellt sie nicht fest.
* Wertungen (Leistung, Eindruck, Ansehen, Weggefallen der Voraussetzungen, Missbrauch) sind `Wertung`. Fehlt die Feststellung, bleibt das Ergebnis `offen`.
* Eine Befugnis („darf“, „kann“) ergibt `ja` oder `offen`, nie `nein`: sie verbietet nichts und schließt andere Gründe nicht aus.
* Die Strafe nach § 7 Abs 1 ist ein Verweis auf § 32 Salzburger Landessicherheitsgesetz (LGBl. Nr. 57/2009). Dieses Gesetz ist nicht gelesen;
  das Modell sagt nur, ob das Land nach § 7 Abs 1 zu bestrafen ist, nicht, mit welcher Strafe.

## Nicht modelliert

* § 1 (Aussehen des Landeswappens nach Art. 8 Abs 1 Landes-Verfassungsgesetz 1999 und der Anlage): Gestaltung.
* § 2 Abs 1 und 2 (Kreis der Landesstellen, anderes Landesgesetz): Aufzählung. Das Modell nimmt die Berechtigung als Eingabe.
* § 2 Abs 4 (Darstellung nach der Anlage, Vereinfachungen; Satz 3: verliehene Führung nicht herabsetzend): Gestaltung. Ein Verstoß gegen Satz 1 ist als Eingabe im Tatbild des § 7 Abs 2 lit a erfasst; Satz 3 ist über lit c erfasst.
* § 3 Abs 2 bis 4 (Vorschläge, Rundsiegel, Urkunde): Verfahren und Form. Ein Rundsiegel ist unzulässig; ohne Rechnung.
* § 4 Abs 1 Satz 1 (das Recht ist nicht übertragbar): ohne Rechnung. Die Salzburger Tourismus-Auszeichnungsverordnung (20000912) ist nicht gelesen.
* § 5 lit a bis c (Abzeichen, Fahnen, Kennzeichentafeln): Beispiele zu § 5, ohne eigene Rechnung.
* § 6 Abs 2 (Vorlage von Unterlagen): Verfahren; nicht gerechnet. § 6 Abs 3 macht Abs 1 auch für verwechselbar ähnliche Darstellungen anwendbar: die Funktion `untersagungPflicht` gilt dann, wenn der Aufrufer die Darstellung als Landeswappen behandelt.
* § 7a (Verarbeitung personenbezogener Daten): Datenschutz, keine Rechtsfolge mit Zahl.
* § 8 (Inkrafttreten): nur für die Stichtage oben.
* Art. 5 Abs 4 Satz 2 bis 4: Bei Inkrafttreten bei der Landesregierung vorhandene Schilder, Tafeln, Ehrenzeichen, Medaillen, Ausweisdrucksorten und Dienstabzeichen mit abweichender Darstellung dürfen weiter ausgegeben und verwendet werden, Sinngemäßes gilt für Verwaltungsabgabenmarken, ältere bildhauerische Darstellungen bleiben unberührt. Das Modell kennt diese Ausnahme nicht: Wer einen solchen Gegenstand verwendet, darf nicht als Verstoß nach § 7 Abs 2 eingegeben werden.
* Anl. 1 (Abbildung des Landeswappens): nicht darstellbar.

## Rechtsprechung

Im RIS nach „Salzburger Landeswappengesetz“ und „Landeswappen“ bei OGH, VwGH, VfGH und LVwG gesucht: kein Treffer.

## Befunde

* **Sitzverlegung nur bis 28. Februar 2017 (`sitz_verlegung_nur_bis_2017_sbg`)**: Bis dahin beendete die Sitzverlegung einer juristischen Person das Recht;
  seitdem nicht mehr.
* **Schlussteil nur für lit c und d (`schlussteil_nur_c_und_d_sbg`)**: Ein Vergehen nach § 248 StGB schließt die Bestrafung nur bei herabsetzender Führung und bei
  Führung trotz Untersagung aus, nicht bei der Führung ohne vorgeschriebene Weise.
* **Gestattete Verwendung ist nie „nein“ (`verwendung_nie_nein_sbg`)**: § 5 erlaubt nur; ein Fall ohne Gestattung ist `offen`.

-/

-- Modultabelle: Sbg. Landeswappen §§ 2 Abs 2 und 3, 3 Abs 1, 4, 5, 6, 7 (Führung, Verleihung, Erlöschen, Widerruf, Untersagung, Strafen mit Schlussteil zu § 248 StGB) | `fuehrungVerstossFestgestellt`, `erloschen`, `widerrufPflicht`, `verwaltungsuebertretungAbs2`

namespace AustrianLawLean.SbgWappen.Landeswappen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Befugnis („darf“, „kann“): `ja`, wenn die Voraussetzungen feststehen, sonst `offen`. Nie `nein`: die Vorschrift verbietet nichts.

    @key p5 -/
def befugnis (w : Wertung) : Wertung :=
  match w with
  | .ja => .ja
  | _ => .offen

/-- Eine Befugnis ist nie ein Verbot (Satz für jede Befugnis). -/
theorem befugnis_nie_nein_sbg (w : Wertung) : befugnis w ≠ .nein := by
  cases w <;> simp [befugnis]

/-- Art der berechtigten Person: natürlich oder juristisch (§ 4 Abs 1). -/
inductive Art where
  | natuerlich
  | juristisch
  deriving DecidableEq, Repr

/-- Tatsachen zum Erlöschen des Rechts nach § 4 Abs 1. Felder, die zur anderen Art gehören, haben keine Wirkung.
    `sitzVerlegt` ist nur bis 28. Februar 2017 ein Erlöschensgrund. -/
structure Berechtigter where
  art : Art
  tot : Bool
  wahlausschluss : Bool
  bestehtNicht : Bool
  sitzVerlegt : Bool
  konkursOderAusgleich : Bool
  deriving Repr

/-- Erlöschen nach § 4 Abs 1 in der Fassung ab 1. März 2017 (`LSB40019249`): natürliche Person durch Tod oder Wahlausschluss,
    juristische Person durch Aufhören zu bestehen; für beide durch Konkurs- oder Ausgleichsverfahren oder Abweisung mangels Vermögens.

    @key p4/abs1 -/
def erloschenAb2017 (b : Berechtigter) : Bool :=
  match b.art with
  | .natuerlich => b.tot || b.wahlausschluss || b.konkursOderAusgleich
  | .juristisch => b.bestehtNicht || b.konkursOderAusgleich

/-- Erlöschen nach § 4 Abs 1 bis 28. Februar 2017 (`LSB12006568`): wie heute, zusätzlich erlischt das Recht einer juristischen Person
    bei Sitzverlegung in ein anderes Bundesland oder ins Ausland.

    @key p4/abs1 -/
def erloschenBis2017 (b : Berechtigter) : Bool :=
  erloschenAb2017 b ||
    (match b.art with
      | .juristisch => b.sitzVerlegt
      | .natuerlich => false)

/-- Erlöschen zum Stichtag: die Fassung, die an diesem Tag galt. `stichtag` ist der Tag des Ereignisses (etwa der Sitzverlegung), nicht der Tag der Prüfung.

    @key p4/abs1 -/
def erloschen (stichtag : Datum) (b : Berechtigter) : Bool :=
  if Datum.le ⟨2017, 3, 1⟩ stichtag then erloschenAb2017 b else erloschenBis2017 b

/-- § 3 Abs 1 (Fassung ab 1. März 2017): Die Verleihung setzt hervorragende Leistungen im besonderen Interesse des Landes voraus, oder zu erwartende
    solche. `leistung` ist die Wertung dafür. Es gibt keinen Rechtsanspruch: das Ergebnis ist eine Voraussetzung, nie ein Anspruch.
    Vor dem 1. März 2017 gibt das Modell `none` aus.

    @key p3/abs1
    @nicht-modelliert 10000590/p3/abs2: Vorschläge durch jede Person, Verfahren ohne Ergebnis
    @nicht-modelliert 10000590/p3/abs3: Rundsiegel unzulässig, Form ohne Rechnung
    @nicht-modelliert 10000590/p3/abs4: Darstellung und Urkunde, Verfahren -/
def verleihungVoraussetzung (stichtag : Datum) (leistung : Wertung) : Option Wertung :=
  if Datum.le ⟨2017, 3, 1⟩ stichtag then some leistung else none

/-- § 2 Abs 1 bis 3: Das Landeswappen darf nur führen, wer nach Abs 1 zu den Landesstellen gehört, nach einem anderen Landesgesetz berechtigt ist
    oder das Recht verliehen bekommen hat (Abs 2). Abs 3 erlaubt das Wappen zusätzlich auf Ehrenzeichen und Medaillen (lit a), auf Rettungshubschraubern
    (lit b) und von der Salzburger Land Tourismus Gesellschaft (lit c). `berechtigt` fasst Abs 1 und 2 zusammen, `abs3` sagt, ob einer der drei Fälle zutrifft.
    Ergebnis `true`: ohne Berechtigung und ohne Abs 3 ist die Führung ein Verstoß.

    @key p2/abs2
    @key p2/abs3
    @nicht-modelliert 10000590/p2/abs1: Kreis der Landesstellen, Aufzählung ohne Rechnung; die Berechtigung ist Eingabe
    @nicht-modelliert 10000590/p2/abs4: Darstellung nach der Anlage und Vereinfachungen, Gestaltung; Verstoß nur als Tatbild § 7 Abs 2 lit a -/
def fuehrungVerstossFestgestellt (berechtigt abs3 : Bool) : Bool :=
  !berechtigt && !abs3

/-- § 2 Abs 5 und § 5 (Fassung ab 18. Mai 2019): Führung ist eine Verwendung, die den Eindruck einer öffentlichen Berechtigung, Stellung oder Auszeichnung
    erweckt (`eindruck`; die Beispiele „insbesondere … auf Schildern …“ sind Fälle dieses Eindrucks, keine eigene Regel). Jede andere Verwendung ist gestattet,
    solange das Ansehen des Landeswappens nicht herabgesetzt wird (`herabgesetzt`). Ist das Ansehen herabgesetzt, gestattet § 5 nicht, und § 6 Abs 1 verlangt die
    Untersagung; das Modell gibt dann `offen` aus, weil § 5 nur erlaubt und kein Verbot ausspricht. Das Ergebnis ist `ja` oder `offen`, nie `nein`;
    vor dem 18. Mai 2019 gibt das Modell `none` aus.

    @key p5
    @key p2/abs5 -/
def verwendungGestattet (stichtag : Datum) (eindruck herabgesetzt : Wertung) : Option Wertung :=
  if Datum.le ⟨2019, 5, 18⟩ stichtag then
    some (befugnis (Wertung.und (Wertung.nicht eindruck) (Wertung.nicht herabgesetzt)))
  else none

/-- § 4 Abs 2 (gegenüber der Vorfassung bis 28. Februar 2017 unverändert): Die Landesregierung ist verpflichtet zu widerrufen, wenn a) die Voraussetzungen der Verleihung
    weggefallen sind (`weggefallen`; insbesondere, wenn dem Berechtigten die Befugnis zur Tätigkeit der Verleihung entzogen wurde), b) mit Grund ein Missbrauch zu befürchten ist (`missbrauch`), oder c) die Führung nach einmaliger Untersagung entgegen der Berechtigung
    oder herabsetzend weitergeht (`nachUntersagung` ist die Tatsache, `entgegen` und `herabgesetzt` sind Wertungen).
    Eine Pflicht: `ja`, sobald ein Grund feststeht; `offen`, solange kein Grund feststeht, aber einer offen ist.

    @key p4/abs2 -/
def widerrufPflicht (weggefallen missbrauch : Wertung) (nachUntersagung : Bool) (entgegen herabgesetzt : Wertung) : Wertung :=
  Wertung.oder weggefallen
    (Wertung.oder missbrauch
      (Wertung.und (Wertung.ofBool nachUntersagung) (Wertung.oder entgegen herabgesetzt)))

/-- § 6 Abs 1 (keine Vorfassung nach der RIS-Liste): Die Landesregierung hat die Führung oder Verwendung unabhängig von einer Bestrafung zu untersagen, wenn das Ansehen
    des Landeswappens herabgesetzt wird (`herabgesetzt`) oder die Führung der verliehenen Berechtigung nicht entspricht (`abweichend`, Tatsache).
    Eine Pflicht: `ja`, sobald ein Grund feststeht.

    @key p6/abs1
    @nicht-modelliert 10000590/p6/abs2: Vorlage von Unterlagen, Verfahren
    @nicht-modelliert 10000590/p6/abs3: verwechselbar ähnliche Darstellungen, nur durch Verweis auf Abs 1 und 2 -/
def untersagungPflicht (herabgesetzt : Wertung) (abweichend : Bool) : Wertung :=
  Wertung.oder herabgesetzt (Wertung.ofBool abweichend)

/-- § 7 Abs 1 (Fassung ab 1. März 2017): Die unbefugte Führung oder Verwendung wird nach § 32 Salzburger Landessicherheitsgesetz bestraft, außer wenn die unbefugte
    **Führung** im geschäftlichen Verkehr erfolgt ist, deren verwaltungsbehördliche Strafbarkeit beim Bund liegt (`geschaeftlicheFuehrung`, Tatsache; für eine bloße
    Verwendung ist sie `false`). `unbefugt` ist die Wertung dafür. Das Ergebnis sagt nur,
    ob das Land nach § 7 Abs 1 bestraft; Tatbestand und Strafe nach § 32 LSG sind nicht gelesen. Vor dem 1. März 2017: `none`.

    @key p7/abs1 -/
def landesstrafeAbs1 (stichtag : Datum) (unbefugt : Wertung) (geschaeftlicheFuehrung : Bool) : Option Wertung :=
  if Datum.le ⟨2017, 3, 1⟩ stichtag then some (if geschaeftlicheFuehrung then Wertung.nein else unbefugt) else none

/-- Tatbilder des § 7 Abs 2 in der Fassung ab 1. März 2017: lit a (nicht in der nach § 2 Abs 4 vorgeschriebenen Weise), lit c (herabsetzend),
    lit d (trotz Untersagung nach § 6 Abs 1 weiter geführt oder verwendet). -/
inductive Tatbild where
  | nichtVorgeschrieben
  | herabsetzend
  | trotzUntersagung
  deriving DecidableEq, Repr

/-- § 7 Abs 2 mit dem Schlussteil: Verwaltungsübertretung durch das Tatbild. Für lit c und d (herabsetzend, trotz Untersagung) wird nicht bestraft, wenn
    die Tat ein Vergehen nach § 248 StGB bildet (`vergehen248`, Tatsache). Für lit a gilt der Schlussteil nicht. `tatbestand` ist die Wertung, dass das
    Tatbild erfüllt ist; für lit d übergibt der Aufrufer die Tatsache als `ofBool`. Vor dem 1. März 2017: `none`.

    @key p7/abs2 -/
def verwaltungsuebertretungAbs2 (stichtag : Datum) (t : Tatbild) (tatbestand : Wertung) (vergehen248 : Bool) : Option Wertung :=
  if Datum.le ⟨2017, 3, 1⟩ stichtag then
    some (match t with
      | .nichtVorgeschrieben => tatbestand
      | .herabsetzend => if vergehen248 then Wertung.nein else tatbestand
      | .trotzUntersagung => if vergehen248 then Wertung.nein else tatbestand)
  else none

/-! ## Sätze und Beispiele -/

/-- Beispiel: juristische Person, deren Sitz in ein anderes Bundesland verlegt wird, ohne weiteren Grund. -/
def beispielSitzverlegung : Berechtigter :=
  { art := .juristisch, tot := false, wahlausschluss := false, bestehtNicht := false,
    sitzVerlegt := true, konkursOderAusgleich := false }

/-- Die Sitzverlegung einer juristischen Person beendet das Recht nur bis zum 28. Februar 2017. -/
theorem sitz_verlegung_nur_bis_2017_sbg :
    erloschen ⟨2017, 2, 28⟩ beispielSitzverlegung = true ∧ erloschen ⟨2017, 3, 1⟩ beispielSitzverlegung = false := by
  decide

/-- Beispiel: natürliche Person, die vom Wahlrecht zum Salzburger Landtag ausgeschlossen ist. Das Recht erlischt. -/
def beispielWahlausschluss : Berechtigter :=
  { art := .natuerlich, tot := false, wahlausschluss := true, bestehtNicht := false,
    sitzVerlegt := false, konkursOderAusgleich := false }

/-- Ein Wahlausschluss beendet das Recht einer natürlichen Person. -/
theorem wahlausschluss_erlischt_sbg :
    erloschen ⟨2027, 1, 2⟩ beispielWahlausschluss = true ∧
    erloschen ⟨2027, 1, 2⟩ { beispielWahlausschluss with wahlausschluss := false } = false := by
  decide

/-- Ehrenzeichen: das Wappen auf einem Ehrenzeichen verstößt nicht, auch ohne Berechtigung nach Abs 1 und 2. -/
theorem ehrenzeichen_kein_verstoss_sbg :
    fuehrungVerstossFestgestellt false true = false ∧ fuehrungVerstossFestgestellt false false = true := by
  decide

/-- Der Schlussteil des § 7 Abs 2 gilt nur für lit c und d: ein Vergehen nach § 248 StGB schließt die Bestrafung dort aus, bei lit a nicht. -/
theorem schlussteil_nur_c_und_d_sbg :
    verwaltungsuebertretungAbs2 ⟨2027, 1, 2⟩ .nichtVorgeschrieben .ja true = some .ja ∧
    verwaltungsuebertretungAbs2 ⟨2027, 1, 2⟩ .herabsetzend .ja true = some .nein ∧
    verwaltungsuebertretungAbs2 ⟨2027, 1, 2⟩ .trotzUntersagung .ja true = some .nein := by
  decide

/-- Der Widerruf bleibt offen, solange ein Grund offen ist und keiner feststeht: er wird nicht „nein“. -/
theorem widerruf_offen_bleibt_sbg :
    widerrufPflicht .offen .nein false .nein .nein = .offen ∧
    widerrufPflicht .nein .nein true .nein .ja = .ja ∧
    widerrufPflicht .nein .nein true .nein .nein = .nein := by
  decide

/-- Die Gestattung nach § 5 ist nie ein Verbot: Ergebnis `ja` oder `offen` (ein herabgesetztes Ansehen macht sie nicht zu „nein“, sondern zu „nicht gestattet“). -/
theorem verwendung_nie_nein_sbg (s : Datum) (e h : Wertung) :
    verwendungGestattet s e h ≠ some .nein := by
  unfold verwendungGestattet
  split <;> simp [befugnis_nie_nein_sbg]

/-- Eine Bestrafung durch das Land nach § 7 Abs 1 entfällt bei der Führung im geschäftlichen Verkehr; sonst bleibt es bei der unbefugten Führung oder Verwendung. -/
theorem geschaeftlich_keine_landesstrafe_sbg :
    landesstrafeAbs1 ⟨2027, 1, 2⟩ .ja true = some .nein ∧
    landesstrafeAbs1 ⟨2027, 1, 2⟩ .ja false = some .ja ∧
    landesstrafeAbs1 ⟨2016, 12, 31⟩ .ja false = none := by
  decide

-- Vor dem 1. März 2017 gibt es keine Aussage dieses Modells: das Ergebnis ist `none`.
example : landesstrafeAbs1 ⟨2016, 12, 31⟩ .ja false = none := by decide

-- Nicht-Leerheit: Fall der Führung ohne Berechtigung ohne Ehrenzeichen.
example : fuehrungVerstossFestgestellt false false = true := by decide

-- Nicht-Leerheit: Tatsachen, bei denen das Recht bestehen bleibt.
example : erloschen ⟨2027, 1, 2⟩ { beispielWahlausschluss with wahlausschluss := false } = false := by decide

-- Nicht-Leerheit: Verwendung gestattet und offen.
example : verwendungGestattet ⟨2027, 1, 2⟩ .nein .nein = some .ja := by decide
example : verwendungGestattet ⟨2027, 1, 2⟩ .offen .nein = some .offen := by decide

-- Nicht-Leerheit: Untersagung bei herabgesetztem Ansehen.
example : untersagungPflicht .ja false = .ja := by decide

-- Nicht-Leerheit: Voraussetzung der Verleihung ab 1. März 2017, davor `none`.
example : verleihungVoraussetzung ⟨2027, 1, 2⟩ .ja = some .ja ∧ verleihungVoraussetzung ⟨2017, 2, 28⟩ .ja = none := by decide +kernel

example : befugnis .ja ≠ .nein := befugnis_nie_nein_sbg .ja
example : verwendungGestattet ⟨2026, 3, 2⟩ .ja .nein ≠ some .nein := verwendung_nie_nein_sbg ⟨2026, 3, 2⟩ .ja .nein

end AustrianLawLean.SbgWappen.Landeswappen
